unit FMX.ButtonDecorator;

interface

uses
    FMX.ControlDecorator
  , FMX.StdCtrls
  , FMX.Controls
  ;

type
  TFindStyleRootDirection = FMX.ControlDecorator.TFindStyleRootDirection;

  TButtonDecorator = class (TControlDecorator)
  strict private
  public
    constructor Create(
      const AOwner: TButton;
      const AFindStyleRootDirection: TFindStyleRootDirection = fsdForward); reintroduce;
  public
    class function Decorate(
      const AControl: TButton): TButtonDecorator;
    class function GetDecorator(
      const AControl: TButton): TButtonDecorator;
    class procedure TryGetDecorator(
      const AControl: TButton; var ADecorator: TButtonDecorator);
  end;

implementation

uses
    System.SysUtils
  , FMX.Styles.Objects
  , FMX.Types
  ;

{ TButtonDecorator }

class function TButtonDecorator.Decorate(
  const AControl: TButton): TButtonDecorator;
var
  Decorator: TButtonDecorator;
begin
  if not Assigned(AControl) then
    raise Exception.Create('AControl is nil');

  TryGetDecorator(AControl, Decorator);
  if Assigned(Decorator) then
    Exit(Decorator);

  Decorator := TButtonDecorator.Create(AControl);
  AControl.AddObject(Decorator);

  Result := Decorator;
end;

class function TButtonDecorator.GetDecorator(
  const AControl: TButton): TButtonDecorator;
begin
  TryGetDecorator(AControl, Result);

  if not Assigned(Result) then
    raise Exception.Create('AControl does not have a decorator');
end;

class procedure TButtonDecorator.TryGetDecorator(
  const AControl: TButton; var ADecorator: TButtonDecorator);
var
  Child: TFmxObject;
begin
  ADecorator := nil;

  if AControl.ChildrenCount > 0 then
  begin
    for Child in AControl.Children do
    begin
      if Child is TButtonDecorator then
      begin
        ADecorator := TButtonDecorator(Child);

        Exit;
      end;
    end;
  end;
end;

constructor TButtonDecorator.Create(
  const AOwner: TButton;
  const AFindStyleRootDirection: TFindStyleRootDirection = fsdForward);
begin
  inherited Create(AOwner, AFindStyleRootDirection);

  (BackgroundStyleObject as TButtonStyleObject).FocusedLink.Clear;
  (BackgroundStyleObject as TButtonStyleObject).HotLink.Clear;
  (BackgroundStyleObject as TButtonStyleObject).NormalLink.Clear;
  (BackgroundStyleObject as TButtonStyleObject).PressedLink.Clear;
end;

end.
