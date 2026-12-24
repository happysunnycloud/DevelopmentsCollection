unit SQLTemplatesUnit;

interface

uses
    System.Classes
  , System.SyncObjs
  , System.Generics.Collections
  , FilePackerUnit
  ;

type
  TTemplatesKind = (tkNone = -1, tkPath = 1, tkPack = 2);

  TSQLTemplate = class
  strict private
    FIdent: String;
    FSQL: String;
  private
    property Ident: String read FIdent;
    property SQL: String read FSQL;
  public
    constructor Create(const aIdent, aSQL: String);
    destructor Destroy; override;
  end;

  TTemplateList = TThreadList<TSQLTemplate>;

  TSQLTEmplates = class
  strict private
    FTemplateList: TTemplateList;
    FFilePacker: TFilePacker;

    procedure InitFromPath(const APath: String);
    procedure InitFromPack(const APath: String);
  public
    constructor Create(
      const APath: String;
      const ATemplatesKind: TTemplatesKind = tkPath);
    destructor Destroy; override;

    function GetTemplate(const aIdent: String): String;
  end;

implementation

uses
    System.SysUtils
  , FileToolsUnit
  , TextExtractorUnit
  ;

constructor TSQLTemplate.Create(const aIdent, aSQL: String);
begin
  FIdent := aIdent;
  FSQL := aSQL;
end;

destructor TSQLTemplate.Destroy;
begin
  inherited;
end;

procedure TSQLTEmplates.InitFromPath(const APath: String);
var
  FileNameList: TStringList;
  FileName: String;
  Template: String;
  TemplateFile: TextFile;
  ReadedLine: String;
  Ident: String;
begin
  if not DirectoryExists(APath) then
    raise Exception.CreateFmt('Path "%s" not exists', [APath]);

  FileNameList := TStringList.Create;
  try
    try
      TFileTools.GetFileNameList(APath, [], FileNameList);
      if FileNameList.Count > 0 then
      begin
        for FileName in FileNameList do
        begin
          Template := '';
          AssignFile(TemplateFile, FileName);
          Reset(TemplateFile);
          while not Eof(TemplateFile) do
          begin
            ReadLn(TemplateFile, ReadedLine);
            Template := Concat(Template, ReadedLine, #10);
          end;

          Ident := ExtractFileName(FileName).Replace('.sql', '');
          FTemplateList.Add(TSQLTemplate.Create(Ident, Template));

          CloseFile(TemplateFile);
        end;
      end;
    except
      raise;
    end;
  finally
    FreeAndNil(FileNameList);
  end;
end;

procedure TSQLTEmplates.InitFromPack(const APath: String);
var
  FileNameList: TStringList;
  FileName: String;
  Ident: String;
  Template: String;
begin
  if not FileExists(APath) then
    raise Exception.CreateFmt('TSQLTEmplates.Create -> Path "%s" not exists', [APath]);

  FFilePacker := TFilePacker.Create(APath, fmOpenRead);

  FileNameList := TStringList.Create;
  try
    FFilePacker.GetFileList(FileNameList);
    for FileName in FileNameList do
    begin
      Ident := ExtractFileName(FileName).Replace('.sql', '');
      Template := TTextExtractor.ExtractToString(FFilePacker, FileName);
      FTemplateList.Add(TSQLTemplate.Create(Ident, Template));
    end;
  finally
    FreeAndNil(FileNameList);
  end;
end;

constructor TSQLTEmplates.Create(
  const APath: String;
  const ATemplatesKind: TTemplatesKind = tkPath);
begin
  FTemplateList := TTemplateList.Create;
  try
    if ATemplatesKind = tkPath then
      InitFromPath(APath)
    else
    if ATemplatesKind = tkPack then
      InitFromPack(APath)
    else
      raise Exception.Create('TSQLTEmplates.Create -> TTemplatesKind not defined');
  except
    raise;
  end;
end;

destructor TSQLTEmplates.Destroy;
var
  Template: TSQLTEmplate;
  TemplateList: TList<TSQLTemplate>;
begin
  if Assigned(FTemplateList) then
  begin
    TemplateList := FTemplateList.LockList;
    try
      for Template in TemplateList do
        Template.Free;
    finally
      FTemplateList.UnlockList;
    end;
  end;

  FreeAndNil(FTemplateList);
  FreeAndNil(FFilePacker);

  inherited;
end;

function TSQLTEmplates.GetTemplate(const aIdent: String): String;
var
  Template: TSQLTemplate;
  TemplateList: TList<TSQLTemplate>;
begin
  Result := '';

  TemplateList := FTemplateList.LockList;
  try
    for Template in TemplateList do
    begin
      if Template.Ident = aIdent then
        Result := Template.SQL;
    end;
  finally
    FTemplateList.UnlockList;
  end;

  if Length(Trim(Result)) = 0 then
    raise Exception.
      Create(Format('SQL template "%s" not found or empty', [aIdent]));
end;

end.
