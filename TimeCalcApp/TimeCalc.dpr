program TimeCalc;

uses
  System.StartUpCopy,
  FMX.Forms,
  TimeCalcUnit in 'TimeCalcUnit.pas' {MainForm},
  TimeCalcTools in 'TimeCalcTools.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TMainForm, MainForm);
  Application.Run;
end.
