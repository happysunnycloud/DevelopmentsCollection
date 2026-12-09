unit Android.Display.Tools;

interface

type
  TAndroidDisplayTools = class
  public
    class procedure EnableDisplayCutout;
  end;

implementation

uses
  System.SysUtils,
  Androidapi.JNI.App,
  Androidapi.Helpers,
  Androidapi.JNI.JavaTypes,
  Androidapi.JNI.GraphicsContentViewText,
  Androidapi.JNI.Os;


{ TAndroidDisplayTools }

class procedure TAndroidDisplayTools.EnableDisplayCutout;
const
  LAYOUT_IN_DISPLAY_CUTOUT_MODE_ALWAYS = 3;
var
  Window: JWindow;
  Params: JWindowManager_LayoutParams;
begin
  if TJBuild_VERSION.JavaClass.SDK_INT < 30 then
    Exit;

  Window := TAndroidHelper.Activity.getWindow;

  // Разрешаем окну занимать всю область экрана,
  // включая область выреза камеры.
  Params := Window.getAttributes;
  Params.layoutInDisplayCutoutMode := LAYOUT_IN_DISPLAY_CUTOUT_MODE_ALWAYS;
  Window.setAttributes(Params);

  // Отключаем автоматическое ограничение содержимого
  // системными отступами.
  Window.setDecorFitsSystemWindows(False);
end;

end.
