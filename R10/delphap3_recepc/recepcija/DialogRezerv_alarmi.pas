unit DialogRezerv_alarmi;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls,
  vcl.Wwdbdatetimepicker,  cxCalc, Vcl.Buttons, Vcl.ExtCtrls, Vcl.DBCtrls,
  Vcl.Mask, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit, dxTokenEdit, dxDBTokenEdit;

type
  TdlgRezerv_alarmi = class(TForm)
    Panel1: TPanel;
    BitBtn1: TBitBtn;
    btnCancel: TBitBtn;
    Label1: TLabel;
    cxDBTextEdit1: TDBEdit;
    Label4: TLabel;
    Label5: TLabel;
    edObdobjeOd: TwwDBDateTimePicker;
    cxDBMemo1: TDBMemo;
    cxDBMemo2: TDBMemo;
    btnOsebje: TSpeedButton;
    Label2: TLabel;
    wwDBDateTimePicker1: TwwDBDateTimePicker;
    procedure btnOsebjeClick(Sender: TObject);
    procedure cxDBMemo1KeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    function PodatkiOK : boolean;
    function PocistiEmail(email : string; var Ok : boolean) : string;
  public
    { Public declarations }
  end;

var
  dlgRezerv_alarmi: TdlgRezerv_alarmi;

implementation

{$R *.dfm}

uses DataRezervacije, DIALOGOSNOVA, UnitListeREC, Global_params, StrFunc,
  UnitPrevod, FormStylesRcp;

procedure TdlgRezerv_alarmi.btnOsebjeClick(Sender: TObject);
var
  Niz : string;
begin
  if ListaOsebjaEmail(ID_Prejemnik_prm, Niz) then begin
    if dmGlaveRezervacij.sqlRezerv_alarmiPREJEMNIK.AsString='' then
      dmGlaveRezervacij.sqlRezerv_alarmiPREJEMNIK.AsString := Niz
    else
      dmGlaveRezervacij.sqlRezerv_alarmiPREJEMNIK.AsString := RTrimS(dmGlaveRezervacij.sqlRezerv_alarmiPREJEMNIK.AsString,';') + '; ' + Niz;
  end;
end;

procedure TdlgRezerv_alarmi.cxDBMemo1KeyDown(Sender: TObject; var Key: Word;
    Shift: TShiftState);
begin
  if Key = VK_F2 then
    begin
      btnOsebjeClick(Self);
      Key := 0;
    end;
end;


function TdlgRezerv_alarmi.PocistiEmail(email : string; var Ok : boolean) : string;
var
  S : string;
  I,L : integer;
begin
  Ok := true;

  if email <> '' then begin
    S := Trim(email);
    S := Replace(S,'è','c',false);
    S := Replace(S,'š','s',false);
    S := Replace(S,'ž','z',false);
    S := Replace(S,'È','C',false);
    S := Replace(S,'Š','S',false);
    S := Replace(S,'Ž','Z',false);

    S := Replace(S, #$0D#$0A,' ',false);
    S := Replace(S, #$0D,' ',false);
    S := Replace(S, #$0A,' ',false);


    while Pos('@.',S)>0 do

      S := Replace(S,'@.','',false);

    while Pos('.@',S)>0 do
      S := Replace(S,'.@','',false);

    while Pos('..',S)>0 do
      S := Replace(S,'..','.',false);

    while Pos('@@',S)>0 do
      S := Replace(S,'@@','@',false);

    while Pos('  ',S)>0 do
      S := Replace(S,'  ',' ',false);

    S := TrimS(S,'@');
    S := TrimS(S,'.');

    Result := S;

    L := Length(S);
    for I:=1 to L do begin
//      if S[I] in ['Ä','Á','É','Í','Ö','Ó','Õ','Ü','Ú','Û','È','Æ','Ð','Š','Ž', 'ä','á','é','í','ö','ó','õ','ü','ú','û','è','æ','ð','š','ž'] then
      if not (S[I] in ['0'..'9','A'..'Z','a'..'z',' ','.',';','_','-','@']) then
        Ok := false;
    end;

    if not Ok then begin
      MessageDlg(PrevedenTekst('Uporabljeni so napaèni znaki!'),mtError,[mbOk],0);
      Exit;
    end;

    if Pos('@',S)=0 then begin
      MessageDlg(PrevedenTekst('Znak "@" ni zapisan!'),mtError,[mbOk],0);
      Ok := false;
      Exit;
    end
    else begin
//      S := copy(S, Pos('@',S)+1, Length(S));

//      if Pos('@',S)>0 then begin
//        MessageDlg(PrevedenTekst('Znak "@" je veèkrat zapisan!'),mtError,[mbOk],0);
//        Ok := false;
//        Exit;
//      end
//      else
      if Pos('.',S)=0 then begin
        MessageDlg(PrevedenTekst('Znak "." ni zapisan!'),mtError,[mbOk],0);
        Ok := false;
        Exit;
      end;
    end;

  end;
end;

function TdlgRezerv_alarmi.PodatkiOK : boolean;
var
  ok : boolean;
begin
  Result := (dmGlaveRezervacij.sqlRezerv_alarmiDATUM_ALARM.AsDateTime >= Now {Date+1}) and
            (dmGlaveRezervacij.sqlRezerv_alarmiDATUM_ALARM.AsDateTime <= Date+750);
  if not Result then
    if wwDBDateTimePicker1.CanFocus then
      wwDBDateTimePicker1.SetFocus;


  if Result then begin
    Result := dmGlaveRezervacij.sqlRezerv_alarmiPREJEMNIK.AsString<>'';
    if not Result then
      if cxDBMemo1.CanFocus then
        cxDBMemo1.SetFocus;
  end;

  if Result then begin
    dmGlaveRezervacij.sqlRezerv_alarmiPREJEMNIK.AsString := PocistiEmail(dmGlaveRezervacij.sqlRezerv_alarmiPREJEMNIK.AsString, ok);
    Result := ok;
    if not Result then
      if cxDBMemo1.CanFocus then
        cxDBMemo1.SetFocus;
  end;


  if Result then begin
    Result := dmGlaveRezervacij.sqlRezerv_alarmiOBVESTILO.AsString<>'';
    if not Result then
      if cxDBMemo2.CanFocus then
        cxDBMemo2.SetFocus;
  end;

end;

procedure TdlgRezerv_alarmi.FormCloseQuery(Sender: TObject; var CanClose:
    Boolean);
begin
  if ModalResult=mrOk then
    CanClose := PodatkiOK;
end;

procedure TdlgRezerv_alarmi.FormCreate(Sender: TObject);
begin
  OnKeyPress := dlgOsnova.FormKeyPress;
end;

procedure TdlgRezerv_alarmi.FormShow(Sender: TObject);
begin
  wwDBDateTimePicker1.SetFocus;
//  cxDBMemo1.SetFocus;
end;

end.
