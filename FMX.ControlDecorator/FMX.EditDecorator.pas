unit FMX.EditDecorator;

interface

uses
    FMX.ControlDecorator
  , FMX.Edit
  , FMX.Controls
  ;

type
  TFindStyleRootDirection = FMX.ControlDecorator.TFindStyleRootDirection;

  TEditDecorator = class (TControlDecorator)
  strict private
  public
    constructor Create(
      const AOwner: TEdit;
      const AFindStyleRootDirection: TFindStyleRootDirection = fsdForward); reintroduce;
  public
    class function Decorate(
      const AControl: TEdit): TEditDecorator;
    class function GetDecorator(
      const AControl: TEdit): TEditDecorator;
    class procedure TryGetDecorator(
      const AControl: TEdit; var ADecorator: TEditDecorator);
  end;

implementation

uses
    System.SysUtils
  , FMX.Styles.Objects
  , FMX.Types
  ;

{ TEditDecorator  }

class function TEditDecorator .Decorate(
  const AControl: TEdit): TEditDecorator ;
var
  Decorator: TEditDecorator ;
begin
  if not Assigned(AControl) then
    raise Exception.Create('AControl is nil');

  TryGetDecorator(AControl, Decorator);
  if Assigned(Decorator) then
    Exit(Decorator);

  Decorator := TEditDecorator .Create(AControl);
  AControl.AddObject(Decorator);

  Result := Decorator;
end;

class function TEditDecorator .GetDecorator(
  const AControl: TEdit): TEditDecorator;
begin
  TryGetDecorator(AControl, Result);

  if not Assigned(Result) then
    raise Exception.Create('AControl does not have a decorator');
end;

class procedure TEditDecorator .TryGetDecorator(
  const AControl: TEdit; var ADecorator: TEditDecorator );
var
  Child: TFmxObject;
begin
  ADecorator := nil;

  if AControl.ChildrenCount > 0 then
  begin
    for Child in AControl.Children do
    begin
      if Child is TEditDecorator  then
      begin
        ADecorator := TEditDecorator (Child);

        Exit;
      end;
    end;
  end;
end;

constructor TEditDecorator .Create(
  const AOwner: TEdit;
  const AFindStyleRootDirection: TFindStyleRootDirection = fsdForward);
begin
  inherited Create(AOwner, AFindStyleRootDirection);

  (BackgroundStyleObject as TActiveStyleObject).ActiveLink.Clear;
  (BackgroundStyleObject as TActiveStyleObject).SourceLink.Clear;
end;

end.
