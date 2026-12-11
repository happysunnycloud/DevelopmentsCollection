unit ImageFrameUnit;

interface

uses
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Variants, 
  FMX.Types, FMX.Graphics, FMX.Controls, FMX.Forms, FMX.Dialogs, FMX.StdCtrls,
  BaseFrameUnit, FMX.Layouts, FMX.Controls.Presentation, FMX.Objects,
  FilePackerUnit, BinFileTypes
  ;

const
  FILE_CONTENT_VERSION: TBinFileVer = (
    Major: 0;
    Minor: 0;
  );

type
  TImageFrame = class(TBaseFrame)
    Image: TImage;
    ImageBackgroundRectangle: TRectangle;
    JPGRadioButton: TRadioButton;
    PNGRadioButton: TRadioButton;
    AllRadioButton: TRadioButton;
    ExtentionLabel: TLabel;
    procedure CloseButtonClick(Sender: TObject);
  private
  protected
    procedure ExtractContent(const AFileName: String); override; final;
    procedure LabelOnClickHandler(Sender: TObject); override; final;

    function GetContentSignature: TBinFileSign; override; final;
    function GetContentVersion: TBinFileVer; override; final;
    function GetFileExt: String; override; final;
  public
    constructor Create(AOwner: TComponent); reintroduce;
  end;

var
  ImageFrame: TImageFrame;

implementation

{$R *.fmx}

uses
    FMX.ImageExtractorUnit
  , FMX.ControlDecorator
  ;

constructor TImageFrame.Create(AOwner: TComponent);
begin
  inherited;

  // Откладываем выполнение, так как на момент вызова Create
  // так как стили еще не созданы и
  // Background := FOwner.FindStyleResource('background');
  // выдаст nil
  TThread.ForceQueue(nil,
    procedure
    var
      ButtonDecorator: TControlDecorator;
      Button: TButton;
    begin
      for Button in [PackButton, OpenButton, CloseButton] do
      begin
        ButtonDecorator := TControlDecorator.Decorate(Button);
        ButtonDecorator.NormalBackgroundColor := $FF00C466;
        ButtonDecorator.FocusedBackgroundColor := $FF00AD5A;
      end;
    end);
end;

procedure TImageFrame.CloseButtonClick(Sender: TObject);
begin
  inherited CloseFile;

  Image.Bitmap.Clear(0);
end;

procedure TImageFrame.ExtractContent(const AFileName: String);
begin
  if not Assigned(FilePacker) then
    Exit;

  TImageExtractor.ExtractToBitmap(FilePacker, AFileName, Image.Bitmap);
end;

procedure TImageFrame.LabelOnClickHandler(Sender: TObject);
var
  FileName: String;
begin
  FileName := TLabel(Sender).Text;

  ExtractContent(FileName);
end;

function TImageFrame.GetContentSignature: TBinFileSign;
begin
  Result := IMG_FILE_CONTENT_SIGNATURE;
end;

function TImageFrame.GetContentVersion: TBinFileVer;
begin
  Result := FILE_CONTENT_VERSION;
end;

function TImageFrame.GetFileExt: String;
begin
  if PNGRadioButton.IsChecked then
    Result := 'png'
  else
  if JPGRadioButton.IsChecked then
    Result := 'jpg'
  else
  if AllRadioButton.IsChecked then
    Result := '*';
end;

end.
