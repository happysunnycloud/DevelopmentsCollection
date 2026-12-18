unit TimeCalcUnit;

interface

uses
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Variants,
  FMX.Types, FMX.Controls, FMX.Forms, FMX.Graphics, FMX.Dialogs, FMX.Edit,
  FMX.Controls.Presentation, FMX.StdCtrls, FMX.Memo.Types, FMX.ScrollBox,
  FMX.Memo;

type
  TMainForm = class(TForm)
    Label1: TLabel;
    BaseHHEdit: TEdit;
    BaseHLEdit: TEdit;
    Label2: TLabel;
    BaseMHEdit: TEdit;
    BaseMLEdit: TEdit;
    ValueTimeLabel: TLabel;
    PartHHEdit: TEdit;
    PartHLEdit: TEdit;
    Label3: TLabel;
    PartMHEdit: TEdit;
    PartMLEdit: TEdit;
    ResultMemo: TMemo;
    PlusOperatorButton: TButton;
    MinusOperatorButton: TButton;
    CurrentHHEdit: TEdit;
    CurrentHLEdit: TEdit;
    Label4: TLabel;
    CurrentMLEdit: TEdit;
    CurrentMHEdit: TEdit;
    Label5: TLabel;
    Button1: TButton;
    procedure BaseHHEditMouseWheel(Sender: TObject; Shift: TShiftState;
      WheelDelta: Integer; var Handled: Boolean);
    procedure BaseHLEditMouseWheel(Sender: TObject; Shift: TShiftState;
      WheelDelta: Integer; var Handled: Boolean);
    procedure BaseMHEditMouseWheel(Sender: TObject; Shift: TShiftState;
      WheelDelta: Integer; var Handled: Boolean);
    procedure BaseMLEditMouseWheel(Sender: TObject; Shift: TShiftState;
      WheelDelta: Integer; var Handled: Boolean);
    procedure PlusOperatorButtonClick(Sender: TObject);
    procedure PartMLEditMouseWheel(Sender: TObject; Shift: TShiftState;
      WheelDelta: Integer; var Handled: Boolean);
    procedure PartMHEditMouseWheel(Sender: TObject; Shift: TShiftState;
      WheelDelta: Integer; var Handled: Boolean);
    procedure PartHLEditMouseWheel(Sender: TObject; Shift: TShiftState;
      WheelDelta: Integer; var Handled: Boolean);
    procedure PartHHEditMouseWheel(Sender: TObject; Shift: TShiftState;
      WheelDelta: Integer; var Handled: Boolean);
    procedure CurrentHHEditMouseWheel(Sender: TObject; Shift: TShiftState;
      WheelDelta: Integer; var Handled: Boolean);
    procedure CurrentHLEditMouseWheel(Sender: TObject; Shift: TShiftState;
      WheelDelta: Integer; var Handled: Boolean);
    procedure CurrentMHEditMouseWheel(Sender: TObject; Shift: TShiftState;
      WheelDelta: Integer; var Handled: Boolean);
    procedure CurrentMLEditMouseWheel(Sender: TObject; Shift: TShiftState;
      WheelDelta: Integer; var Handled: Boolean);
    procedure Button1Click(Sender: TObject);
    procedure MinusOperatorButtonClick(Sender: TObject);
  private
    procedure GetTimes(out ACurrentTime: TTime; out APartTime: TTime);
    procedure SetResult(const AResultTime: TTime);
  public
    { Public declarations }
  end;

var
  MainForm: TMainForm;

implementation

{$R *.fmx}

uses
    System.Math
  , TimeCalcTools
  ;

//function IfThen(
//  const ACondition: Boolean;
//  const AResultIfTrue: Integer;
//  const AResultIfFalse: Integer): Integer;
//begin
//  if ACondition then
//    Result := AResultIfTrue
//  else
//    Result := AResultIfFalse;
//end;

function ChangeValIf(
  const AVal: Integer;
  const ADirection: Boolean;
  const ABorderVal: Integer;
  const ADefVal: Integer): Integer;
var
  Val: Integer;
begin
  if ADirection then
  begin
    Val := AVal + 1;
    Result := IfThen(Val > ABorderVal, ADefVal, Val);
  end
  else
  begin
    Val := AVal - 1;
    Result := IfThen(Val < ABorderVal, ADefVal, Val);
  end;
end;

procedure ChangeVal(
  const AEditControl: TEdit;
  const AWheelDelta: Integer;
  const AMinVal: Integer;
  const AMaxVal: Integer);
var
  Val: Integer;
begin
  Val := AEditControl.Text.ToInteger;

  if AWheelDelta < 0 then
    Val := ChangeValIf(Val, true, AMaxVal, AMinVal)
  else
    Val := ChangeValIf(Val, false, AMinVal, AMaxVal);

  AEditControl.Text := Val.ToString;
end;

procedure TMainForm.BaseHHEditMouseWheel(Sender: TObject; Shift: TShiftState;
  WheelDelta: Integer; var Handled: Boolean);
begin
  ChangeVal(Sender as TEdit, WheelDelta, 0, 2);

  Handled := true;
end;

procedure TMainForm.BaseHLEditMouseWheel(Sender: TObject; Shift: TShiftState;
  WheelDelta: Integer; var Handled: Boolean);
begin
  ChangeVal(Sender as TEdit, WheelDelta, 0, 9);

  Handled := true;
end;

procedure TMainForm.BaseMHEditMouseWheel(Sender: TObject; Shift: TShiftState;
  WheelDelta: Integer; var Handled: Boolean);
begin
  ChangeVal(Sender as TEdit, WheelDelta, 0, 5);

  Handled := true;
end;

procedure TMainForm.BaseMLEditMouseWheel(Sender: TObject; Shift: TShiftState;
  WheelDelta: Integer; var Handled: Boolean);
begin
  ChangeVal(Sender as TEdit, WheelDelta, 0, 9);

  Handled := true;
end;

procedure TMainForm.Button1Click(Sender: TObject);
begin
  CurrentHHEdit.Text := BaseHHEdit.Text;
  CurrentHLEdit.Text := BaseHLEdit.Text;
  CurrentMHEdit.Text := BaseMHEdit.Text;
  CurrentMLEdit.Text := BaseMLEdit.Text;
end;

procedure TMainForm.CurrentHHEditMouseWheel(Sender: TObject; Shift: TShiftState;
  WheelDelta: Integer; var Handled: Boolean);
begin
  ChangeVal(Sender as TEdit, WheelDelta, 0, 2);

  Handled := true;
end;

procedure TMainForm.CurrentHLEditMouseWheel(Sender: TObject; Shift: TShiftState;
  WheelDelta: Integer; var Handled: Boolean);
begin
  ChangeVal(Sender as TEdit, WheelDelta, 0, 9);

  Handled := true;
end;

procedure TMainForm.CurrentMHEditMouseWheel(Sender: TObject; Shift: TShiftState;
  WheelDelta: Integer; var Handled: Boolean);
begin
  ChangeVal(Sender as TEdit, WheelDelta, 0, 5);

  Handled := true;
end;

procedure TMainForm.CurrentMLEditMouseWheel(Sender: TObject; Shift: TShiftState;
  WheelDelta: Integer; var Handled: Boolean);
begin
  ChangeVal(Sender as TEdit, WheelDelta, 0, 9);

  Handled := true;
end;

procedure TMainForm.PartHHEditMouseWheel(Sender: TObject; Shift: TShiftState;
  WheelDelta: Integer; var Handled: Boolean);
begin
  ChangeVal(Sender as TEdit, WheelDelta, 0, 2);

  Handled := true;
end;

procedure TMainForm.PartHLEditMouseWheel(Sender: TObject; Shift: TShiftState;
  WheelDelta: Integer; var Handled: Boolean);
begin
  ChangeVal(Sender as TEdit, WheelDelta, 0, 9);

  Handled := true;
end;

procedure TMainForm.PartMHEditMouseWheel(Sender: TObject; Shift: TShiftState;
  WheelDelta: Integer; var Handled: Boolean);
begin
  ChangeVal(Sender as TEdit, WheelDelta, 0, 5);

  Handled := true;
end;

procedure TMainForm.PartMLEditMouseWheel(Sender: TObject; Shift: TShiftState;
  WheelDelta: Integer; var Handled: Boolean);
begin
  ChangeVal(Sender as TEdit, WheelDelta, 0, 9);

  Handled := true;
end;

procedure TMainForm.GetTimes(out ACurrentTime: TTime; out APartTime: TTime);
var
  StringCurrentTime: String;
  StringPartTime: String;
begin
  StringCurrentTime := Concat(
    CurrentHHEdit.Text,
    CurrentHLEdit.Text,
    ':',
    CurrentMHEdit.Text,
    CurrentMLEdit.Text);

  StringPartTime := Concat(
    PartHHEdit.Text,
    PartHLEdit.Text,
    ':',
    PartMHEdit.Text,
    PartMLEdit.Text);

  ACurrentTime := StrToTime(StringCurrentTime);
  APartTime := StrToTime(StringPartTime);
end;

procedure TMainForm.SetResult(const AResultTime: TTime);
var
  Hour, Min, Sec, MSec: Word;
  DivResult: Double;
  HH, HL, MH, ML: Integer;
begin
  ResultMemo.Lines.Insert(0, FormatDateTime('hh:nn', AResultTime));
  ResultMemo.ScrollBy(0, 0);

  DecodeTime(AResultTime, Hour, Min, Sec, MSec);

  DivResult := Hour / 10;
  HH := Trunc(DivResult);
  HL := Trunc(Frac(DivResult) * 10);

  DivResult := Min / 10;
  MH := Trunc(DivResult);
  ML := Trunc(Frac(DivResult) * 10);

  CurrentHHEdit.Text := HH.ToString;
  CurrentHLEdit.Text := HL.ToString;

  CurrentMHEdit.Text := MH.ToString;
  CurrentMLEdit.Text := ML.ToString;
end;

procedure TMainForm.PlusOperatorButtonClick(Sender: TObject);
var
  CurrentTime: TTime;
  PartTime: TTime;
  ResultTime: TTime;
begin
  GetTimes(CurrentTime, PartTime);

  ResultTime := TTimeCalcTools.CalcTime(CurrentTime, PartTime, true);

  SetResult(ResultTime);
end;

procedure TMainForm.MinusOperatorButtonClick(Sender: TObject);
var
  CurrentTime: TTime;
  PartTime: TTime;
  ResultTime: TTime;
begin
  GetTimes(CurrentTime, PartTime);

  ResultTime := TTimeCalcTools.CalcTime(CurrentTime, PartTime, false);

  SetResult(ResultTime);
end;


end.
