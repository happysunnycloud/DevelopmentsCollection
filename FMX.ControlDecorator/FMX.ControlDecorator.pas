unit FMX.ControlDecorator;

interface

uses
    System.Classes
  , System.UITypes
  , FMX.Objects
  , FMX.Types
  , FMX.StdCtrls
  , FMX.Controls.Presentation
  , FMX.Controls
  ;

const
  NORMAL_BACKGOUND_COLOR = $FFE1E1E1;
  FOCUSED_BACKGOUND_COLOR = $FFE5F1FB;
  NORMAL_FRAME_COLOR = $FFADADAD;
  FOCUSED_FRAME_COLOR = $FF0078D7;
  STYLE_NAME = 'runtime_background';
  FOCUS_FRAME_THINCKNESS = 1;
  FOCUSED_FOCUS_FRAME_THINCKNESS = 2;

type
  TFindStyleRootDirection = (fsdForward, fsdBackward);

  /// <summary>
  ///   Класс - обертка над контролом,
  ///   добавляет Background и свойства для его изменения.
  ///   На текущий момент используется для декорирования
  ///   TButton, TEdit
  /// </summary>
  TControlDecorator = class (TFmxObject)
  strict private
//    FOwner: TStyledControl;
    FBackgroundStyleObject: TFmxObject;
    FBackgroundRectangle: TRectangle;

    FNormalBackgroundColor: TAlphaColor;
    FFocusedBackgroundColor: TAlphaColor;
    FNormalFrameColor: TAlphaColor;
    FFocusedFrameColor: TAlphaColor;

    FOnEnter: TNotifyEvent;
    FOnExit: TNotifyEvent;
    FOnMouseEnter: TNotifyEvent;
    FOnMouseLeave: TNotifyEvent;

    procedure DoEnter(Sender: TObject);
    procedure DoExit(Sender: TObject);

    procedure DoMouseEnter(Sender: TObject);
    procedure DoMouseLeave(Sender: TObject);

    procedure SetNormalBackgroundColor(const ANormalBackgroundColor: TAlphaColor);
    procedure SetFocusedBackgroundColor(const AFocusedBackgroundColor: TAlphaColor);
    procedure SetNormalFrameColor(const ANormalFrameColor: TAlphaColor);
    procedure SetFocusedFrameColor(const AFocusedFrameColor: TAlphaColor);

    procedure SetCornerXRadius(const AXRadius: Single);
    procedure SetCornerYRadius(const AYRadius: Single);
  protected
    property BackgroundStyleObject: TFmxObject read FBackgroundStyleObject;
  public
    class function Decorate(const AControl: TStyledControl): TControlDecorator;
    class function GetDecorator(const AControl: TStyledControl): TControlDecorator;
    class procedure TryGetDecorator(
      const AControl: TStyledControl; var ADecorator: TControlDecorator);
  public
    constructor Create(
      const AOwner: TStyledControl;
      const AFindStyleRootDirection: TFindStyleRootDirection = fsdForward); reintroduce;

    property NormalBackgroundColor: TAlphaColor
      read FNormalBackgroundColor write SetNormalBackgroundColor;
    property FocusedBackgroundColor: TAlphaColor
      read FFocusedBackgroundColor write SetFocusedBackgroundColor;
    property NormalFrameColor: TAlphaColor
      read FNormalFrameColor write SetNormalFrameColor;
    property FocusedFrameColor: TAlphaColor
      read FFocusedFrameColor write SetFocusedFrameColor;
    property BackgroundRectangle: TRectangle read FBackgroundRectangle;

    /// <summary>
    ///   Закругление угла по X
    /// </summary>
    property CornerXRadius: Single write SetCornerXRadius;
    /// <summary>
    ///   Закругление угла по Y
    /// </summary>
    property CornerYRadius: Single write SetCornerYRadius;

    procedure Apply;
  end;

implementation

uses
    System.SysUtils
  , FMX.Graphics
  , FMX.Styles
  , FMX.Styles.Objects
  , FMX.ControlToolsUnit
  ;

{ TControlDecorator }

class function TControlDecorator.Decorate(
  const AControl: TStyledControl): TControlDecorator;
var
  Decorator: TControlDecorator;
begin
  if not Assigned(AControl) then
    raise Exception.Create('AControl is nil');

  TryGetDecorator(AControl, Decorator);
  if Assigned(Decorator) then
    Exit(Decorator);

  Decorator := TControlDecorator.Create(AControl);
  AControl.AddObject(Decorator);

  Result := Decorator;
end;

class function TControlDecorator.GetDecorator(
  const AControl: TStyledControl): TControlDecorator;
begin
  TryGetDecorator(AControl, Result);

  if not Assigned(Result) then
    raise Exception.Create('AControl does not have a decorator');
end;

class procedure TControlDecorator.TryGetDecorator(
  const AControl: TStyledControl; var ADecorator: TControlDecorator);
var
  Child: TFmxObject;
begin
  ADecorator := nil;

  if AControl.ChildrenCount > 0 then
  begin
    for Child in AControl.Children do
    begin
      if Child is TControlDecorator then
      begin
        ADecorator := TControlDecorator(Child);

        Exit;
      end;
    end;
  end;
end;

procedure TControlDecorator.SetNormalBackgroundColor(
  const ANormalBackgroundColor: TAlphaColor);
begin
  FNormalBackgroundColor := ANormalBackgroundColor;

  Apply;
end;

procedure TControlDecorator.SetFocusedBackgroundColor(
  const AFocusedBackgroundColor: TAlphaColor);
begin
  FFocusedBackgroundColor := AFocusedBackgroundColor;

  Apply;
end;

procedure TControlDecorator.SetNormalFrameColor(
  const ANormalFrameColor: TAlphaColor);
begin
  FNormalFrameColor := ANormalFrameColor;

  Apply;
end;

procedure TControlDecorator.SetFocusedFrameColor(
  const AFocusedFrameColor: TAlphaColor);
begin
  FFocusedFrameColor := AFocusedFrameColor;

  Apply;
end;

procedure TControlDecorator.DoEnter(Sender: TObject);
begin
  FBackgroundRectangle.Stroke.Thickness := FOCUSED_FOCUS_FRAME_THINCKNESS;
  FBackgroundRectangle.Stroke.Color := FFocusedFrameColor;

  if Assigned(FOnEnter) then
    FOnEnter(Sender);
end;

procedure TControlDecorator.DoExit(Sender: TObject);
begin
  FBackgroundRectangle.Stroke.Thickness := FOCUS_FRAME_THINCKNESS;
  FBackgroundRectangle.Stroke.Color := FNormalFrameColor;

  if Assigned(FOnExit) then
    FOnExit(Sender);
end;

procedure TControlDecorator.DoMouseEnter(Sender: TObject);
begin
  FBackgroundRectangle.Fill.Color := FFocusedBackgroundColor;
  FBackgroundRectangle.Stroke.Thickness := FOCUS_FRAME_THINCKNESS;
  FBackgroundRectangle.Stroke.Color := FFocusedFrameColor;

  if Assigned(FOnMouseEnter) then
    FOnMouseEnter(Sender);
end;

procedure TControlDecorator.DoMouseLeave(Sender: TObject);
begin
  FBackgroundRectangle.Fill.Color := FNormalBackgroundColor;
  FBackgroundRectangle.Stroke.Thickness := 1;
  FBackgroundRectangle.Stroke.Color := FNormalFrameColor;

  if (Owner as TStyledControl).IsFocused then
  begin
    FBackgroundRectangle.Stroke.Thickness := FOCUSED_FOCUS_FRAME_THINCKNESS;
    FBackgroundRectangle.Stroke.Color := FFocusedFrameColor;
  end;

  if Assigned(FOnMouseLeave) then
    FOnMouseLeave(Sender);
end;

constructor TControlDecorator.Create(
  const AOwner: TStyledControl;
  const AFindStyleRootDirection: TFindStyleRootDirection = fsdForward);
var
  StyleRoot: TFmxObject;
  Owner: TStyledControl;
begin
  Owner := AOwner;

  inherited Create(AOwner);

  FNormalBackgroundColor := NORMAL_BACKGOUND_COLOR;
  FFocusedBackgroundColor := FOCUSED_BACKGOUND_COLOR;
  FNormalFrameColor := NORMAL_FRAME_COLOR;
  FFocusedFrameColor := FOCUSED_FRAME_COLOR;

  Owner.ApplyStyleLookup;

  // Поиск фонового объекта в ресурсах применённого стиля.
  FBackgroundStyleObject := Owner.FindStyleResource('background');

  if not Assigned(FBackgroundStyleObject) then
    raise Exception.Create('"Background" style not exists');

  if AFindStyleRootDirection = fsdForward then
  begin
    // Поиск корневого элемента применённого стиля.
    // Предполагается, что корневой элемент стиля находится среди Children владельца.
    // Проверяем наличие дочерних элементов и тип первого элемента.
    StyleRoot := nil;
    if (Owner.ChildrenCount > 0) and
       (Owner.Children[0] is TControl)
    then
      StyleRoot := TControl(Owner.Children[0]);
  end
  else
  if AFindStyleRootDirection = fsdBackward then
  begin
    StyleRoot := FBackgroundStyleObject.Parent;
  end
  else
    raise Exception.Create('Unknown find style root direction');

  // Если корневой элемент стиля не найден, дальнейшая работа невозможна.
  if not Assigned(StyleRoot) then
    raise Exception.Create('Applied StyleRoot not found');

  (FBackgroundStyleObject as TCustomStyleObject).Visible := False;

//  (Background as TButtonStyleObject).FocusedLink.Clear;
//  (Background as TButtonStyleObject).HotLink.Clear;
//  (Background as TButtonStyleObject).NormalLink.Clear;
//  (Background as TButtonStyleObject).PressedLink.Clear;

  FBackgroundRectangle := TRectangle.Create(StyleRoot);
  FBackgroundRectangle.Parent := StyleRoot;
  FBackgroundRectangle.StyleName := STYLE_NAME;
  FBackgroundRectangle.Align := TAlignLayout.Contents;
  FBackgroundRectangle.Fill.Color := TAlphaColorRec.Black;
  FBackgroundRectangle.HitTest := False;
  FBackgroundRectangle.Stroke.Kind := TBrushKind.Solid;
  FBackgroundRectangle.Stroke.Thickness := FOCUS_FRAME_THINCKNESS;
  FBackgroundRectangle.Stroke.Color := FNormalFrameColor;
  FBackgroundRectangle.SendToBack;

  FOnEnter := AOwner.OnEnter;
  FOnExit := AOwner.OnExit;
  FOnMouseEnter := AOwner.OnMouseEnter;
  FOnMouseLeave := AOwner.OnMouseLeave;

  AOwner.OnEnter := DoEnter;
  AOwner.OnExit := DoExit;
  AOwner.OnMouseEnter := DoMouseEnter;
  AOwner.OnMouseLeave := DoMouseLeave;

  AOwner.DisableFocusEffect := true;
end;

procedure TControlDecorator.SetCornerXRadius(const AXRadius: Single);
begin
  if AXRadius > 0 then
  begin
    FBackgroundRectangle.Corners := [
      TCorner.TopLeft,
      TCorner.TopRight,
      TCorner.BottomLeft,
      TCorner.BottomRight];
    FBackgroundRectangle.XRadius := AXRadius;
  end
  else
  begin
    FBackgroundRectangle.Corners := [];
    FBackgroundRectangle.XRadius := 0;
  end;

  FBackgroundRectangle.CornerType := TCornerType.Round;
end;

procedure TControlDecorator.SetCornerYRadius(const AYRadius: Single);
begin
  if AYRadius > 0 then
  begin
    FBackgroundRectangle.Corners := [
      TCorner.TopLeft,
      TCorner.TopRight,
      TCorner.BottomLeft,
      TCorner.BottomRight];

    FBackgroundRectangle.YRadius := AYRadius;
  end
  else
  begin
    FBackgroundRectangle.Corners := [];
    FBackgroundRectangle.YRadius := 0;
  end;

  FBackgroundRectangle.CornerType := TCornerType.Round;
end;

procedure TControlDecorator.Apply;
begin
  DoMouseLeave(Owner);
end;

end.
