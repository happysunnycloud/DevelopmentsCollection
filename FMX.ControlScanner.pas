unit FMX.ControlScanner;

interface

uses
    FMX.Forms
  , FMX.Controls
  ;

type
  TPropName = class
  const
    Text = 'Text';
  end;

  TCallBackProc = reference to
    procedure (const AControl: TControl; const APath: String);

  TControlScanner = class
  public
    class function GetControlsWithProp(
      const APropName: String;
      const AForm: TCommonCustomForm;
      const ACallBackProc: TCallBackProc = nil): TArray<String>;
  public
    class procedure SetControlText(
      const AControl: TControl; const AText: String);
  end;


implementation

uses
    System.Generics.Collections
  , System.TypInfo
  , FMX.Types
  ;

{ TControlScanner }

class function TControlScanner.GetControlsWithProp(
  const APropName: String;
  const AForm: TCommonCustomForm;
  const ACallBackProc: TCallBackProc = nil): TArray<String>;

  procedure ScanObject(
    const AObject: TFmxObject;
    const APath: String;
    const AItems: TList<String>);
  var
    Control: TControl;
    Child: TFmxObject;
    PropInfo: PPropInfo;
    Path: String;
    ChildIndex: Integer;
  begin
    if AObject = nil then
      Exit;

    Path := APath;

    if AObject is TControl then
    begin
      Control := TControl(AObject);

      if Control.Name <> '' then
      begin
        if Path <> '' then
          Path := Path + '.';

        Path := Path + Control.Name;
      end;

      PropInfo := GetPropInfo(
        Control.ClassInfo,
        APropName,
        [tkString, tkLString, tkWString, tkUString]
      );

      if Assigned(PropInfo) and (Path <> '') then
      begin
        AItems.Add(Path);

        if Assigned(ACallBackProc) then
          ACallBackProc(Control, Path);
      end;
    end;

    for ChildIndex := 0 to AObject.ChildrenCount - 1 do
    begin
      Child := AObject.Children[ChildIndex];
      ScanObject(Child, Path, AItems);
    end;
  end;

var
  Items: TList<String>;
  ChildIndex: Integer;
begin
  Items := TList<String>.Create;
  try
    if Assigned(AForm) then
      for ChildIndex := 0 to AForm.ChildrenCount - 1 do
        ScanObject(AForm.Children[ChildIndex], '', Items);

    Result := Items.ToArray;
  finally
    Items.Free;
  end;
end;

class procedure TControlScanner.SetControlText(
  const AControl: TControl;
  const AText: String);
var
  PropInfo: PPropInfo;
begin
  if AControl = nil then
    Exit;

  PropInfo := GetPropInfo(AControl.ClassInfo, 'Text');

  if (PropInfo <> nil) and (PropInfo^.PropType^ = TypeInfo(String)) then
    SetStrProp(AControl, PropInfo, AText);
end;

end.
