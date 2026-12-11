unit BinFileTypes;

interface

uses
  System.StrUtils;

type
  TBinFileSign = array[0..9] of AnsiChar;

  TBinFileVer = packed record
    Major: Word;
    Minor: Word;

    procedure Create(
      const AMajor: Word;
      const AMinor: Word);
  end;

  TBinFileHeader = packed record
    Signature: TBinFileSign;
    Version: TBinFileVer;
    ContentSignature: TBinFileSign;
    ContentVersion: TBinFileVer;

    class function IsSignExists(const ASign: TBinFileSign): Boolean; static;
  end;

const
  NONE_SIGN_FILE_SIGNATURE: TBinFileSign = 'NONESIGN';
  // При добавлении новой сигнатуры добавить в проверку IsSignExists
  // Пак-файл - бинарный контейнер для любых файлов
  PACK_FILE_SIGNATURE: TBinFileSign = 'PACKFILE';
  // Файл хранения параметров класса TParamsExt
  PARAMS_FILE_SIGNATURE: TBinFileSign = 'PARAMSFILE';
  // Файл хранения параметров класса TTheme
  THEME_FILE_SIGNATURE: TBinFileSign = 'THEMEFILE';

  // Пак-файл с img - картинки
  IMG_FILE_CONTENT_SIGNATURE: TBinFileSign = 'IMGPACK';
  // Пак-файл с txt - обычный текст
  TXT_FILE_CONTENT_SIGNATURE: TBinFileSign = 'TXTPACK';
  // Пак-файл с пак-файлами
  ADD_FILE_CONTENT_SIGNATURE: TBinFileSign = 'ADDPACK';

implementation

uses
    System.Math
  ;

{ TBinFileVer }
procedure TBinFileVer.Create(
  const AMajor: Word;
  const AMinor: Word);
begin
  Self.Major := AMajor;
  Self.Minor := AMinor;
end;

{ TBinFileHeader }

class function TBinFileHeader.IsSignExists(const ASign: TBinFileSign): Boolean;
begin
  Result := false;

  if MatchText(String(ASign), [
    String(PACK_FILE_SIGNATURE),
    String(PARAMS_FILE_SIGNATURE),
    String(THEME_FILE_SIGNATURE),
    String(IMG_FILE_CONTENT_SIGNATURE),
    String(TXT_FILE_CONTENT_SIGNATURE),
    String(ADD_FILE_CONTENT_SIGNATURE)
    ]) then
  begin
    Result := true;
  end;
end;

end.
