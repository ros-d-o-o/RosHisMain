unit FormKronologBist;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, DB, 
  Mask, StdCtrls, Grids, DBGrids, Buttons, ExtCtrls, ComCtrls, 
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmKronologija = class(TForm)
    StatusBar1: TStatusBar;
    pnlGumbi: TPanel;
    btnCancel: TBitBtn;
    btnTiskaj: TBitBtn;
    grdKronolog: TDBGrid;
    pnlGlava: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    EditObrat: TEdit;
    dsKronolog: TDataSource;
    sqlKronolog: TFDQuery;
    Label3: TLabel;
    EditDatumOd: TMaskEdit;
    Label5: TLabel;
    EditUraOd: TMaskEdit;
    Label4: TLabel;
    EditDatumDo: TMaskEdit;
    Label6: TLabel;
    EditUraDo: TMaskEdit;
    Label7: TLabel;
    cbIskanjeNiza: TCheckBox;
    Label8: TLabel;
    edtIskaniNiz: TEdit;
    Label9: TLabel;
    CBIskanjeOsebe: TCheckBox;
    Label10: TLabel;
    EdtIskanaOseba: TEdit;
    Label11: TLabel;
    UpDown1: TUpDown;
    edtIskaniNiz2: TEdit;
    Label12: TComboBox;
    SpeedButton1: TSpeedButton;
    CBStrm: TCheckBox;
    procedure PostaviPregled(Sender: TObject);
    procedure EditDatumExit(Sender: TObject);
    procedure cbIskanjeNizaExit(Sender: TObject);
    procedure CBIskanjeOsebeExit(Sender: TObject);
    procedure UpDown1MouseUp(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure UpDown1Exit(Sender: TObject);
    procedure UpDown1Click(Sender: TObject; Button: TUDBtnType);
    procedure SpeedButton1Click(Sender: TObject);
    procedure btnTiskajClick(Sender: TObject);
    procedure CBStrmMouseUp(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
  private
    { Private declarations }
    DatumOd,DatumDo : TDateTime;
    FTekociObrat:Integer;
  public
    { Public declarations }
    procedure ObdelajPregledKronologije(NazivObrata : string);
    property TekociObrat : Integer read FTekociObrat write FTekociObrat;
  end;

var
  frmKronologija: TfrmKronologija;

implementation

uses
  UnitKonvertSQL, Liste, KasaVariable, QReportKronologija, Main, /;//, QReportKronologija;


{$R *.DFM}

procedure TfrmKronologija.ObdelajPregledKronologije(NazivObrata : string);
var
  D1,T1,D2,T2 : TDateTime;
begin
  EditObrat.Text := NazivObrata;
  D1 := Date;
  T1 := EncodeTime(0,0,0,0);
  D2 := Date;
  T2 := EncodeTime(23,59,59,0);
  EditDatumOd.Text := DateToStr(D1);
  EditUraOd.Text := TimeToStr(T1);
  EditDatumDo.Text := DateToStr(D2);
  EditUraDo.Text := TimeToStr(T2);

  ActiveControl := EditDatumOd;
  cbIskanjeNiza.Checked := false;
  edtIskaniNiz.Visible := false;
  Label8.Visible := false;
  edtIskaniNiz2.Visible := false;
  Label12.Visible := false;

  DatumOd := Int(D1) + Frac(T1);
  DatumDo := Int(D2) + Frac(T2);

  PostaviPregled(Self);

  ShowModal;

end;

procedure TfrmKronologija.PostaviPregled(Sender: TObject);
var
  Stavek : String;
  Datum_1,Datum_2 : String;
  OsebaPogoj : String;
  Obrat_Pogoj : String;
begin
  sqlKronolog.Close;

  DateTimeToString(Datum_1, 'dd.mm.yyyy hh:nn:ss' , DatumOd);
  DateTimeToString(Datum_2, 'dd.mm.yyyy hh:nn:ss' , DatumDo);

  If Not(CBStrm.Checked) Then
   Begin
    Obrat_Pogoj := ' KRONOLOGIJA.OBRAT_ID = '+IntToStr(TekociObrat)+ ' AND ';
   End Else Obrat_Pogoj := '';
  If CBIskanjeOsebe.Checked And (Trim(EdtIskanaOseba.Text) <> '' ) Then
   Begin
    OsebaPogoj := ' AND OSEBJE.NAZIV LIKE '+#39+'%'+EdtIskanaOseba.TEXT+'%'+#39 +' ';
   End Else OsebaPogoj := '';

  if not cbIskanjeNiza.Checked then
    Stavek := 'select KRONOLOGIJA.OBRAT_ID, KRONOLOGIJA.DATUM_URA, KRONOLOGIJA.OPIS_OPERACIJE,KRONOLOGIJA.OSEBA_ID, OSEBJE.NAZIV ' +
              'from KRONOLOGIJA,OSEBJE ' +
              'where KRONOLOGIJA.OSEBA_ID = OSEBJE.OSEBA_ID AND ' +
                    Obrat_Pogoj+
                    'KRONOLOGIJA.DATUM_URA >= To_Date('+#39 +Datum_1+ #39+','+#39+'DD.MM.YYYY HH24:MI:SS'+#39+') AND ' +
                    'KRONOLOGIJA.DATUM_URA <  To_Date('+#39 +Datum_2+ #39+','+#39+'DD.MM.YYYY HH24:MI:SS'+#39+') ' +
                    OsebaPogoj+
              'order by KRONOLOGIJA.DATUM_URA'
  else
    Stavek := 'select KRONOLOGIJA.OBRAT_ID, KRONOLOGIJA.DATUM_URA, KRONOLOGIJA.OPIS_OPERACIJE,KRONOLOGIJA.OSEBA_ID, OSEBJE.NAZIV ' +
              'from KRONOLOGIJA,OSEBJE ' +
              'where KRONOLOGIJA.OSEBA_ID = OSEBJE.OSEBA_ID AND ' +
                    Obrat_Pogoj+
                    'KRONOLOGIJA.DATUM_URA >= To_Date('+#39 +Datum_1+ #39+','+#39+'DD.MM.YYYY HH24:MI:SS'+#39+') AND ' +
                    'KRONOLOGIJA.DATUM_URA <  To_Date('+#39 +Datum_2+ #39+','+#39+'DD.MM.YYYY HH24:MI:SS'+#39+') AND ' +
                    '(' +
                    '(KRONOLOGIJA.OPIS_OPERACIJE LIKE '+#39+'%'+edtIskaniNiz.TEXT+'%'+#39 +')'+
                    Label12.Text+
                    '(KRONOLOGIJA.OPIS_OPERACIJE LIKE '+#39+'%'+edtIskaniNiz2.TEXT+'%'+#39 +')'+
                    ')'+
                    OsebaPogoj+
              'order by KRONOLOGIJA.DATUM_URA';

  Stavek := Prevedi_SQL_Text(Stavek);
  sqlKronolog.SQL.CLEAR;
  sqlKronolog.SQL.ADD(Stavek);
  sqlKronolog.Open;
end;

procedure TfrmKronologija.EditDatumExit(Sender: TObject);
begin
  DatumOd := Int(StrToDate(EditDatumOd.Text)) +
             Frac(StrToTime(EditUraOd.Text));
  DatumDo := Int(StrToDate(EditDatumDo.Text)) +
             Frac(StrToTime(EditUraDo.Text));

  PostaviPregled(Self);
end;

procedure TfrmKronologija.cbIskanjeNizaExit(Sender: TObject);
begin
  if cbIskanjeNiza.Checked then begin
    edtIskaniNiz.Visible := true;
    Label8.Visible := true;
    edtIskaniNiz2.Visible := True;
    Label12.Visible := True;
    ActiveControl := edtIskaniNiz;
  end
  else begin
    edtIskaniNiz.Visible := false;
    Label8.Visible := false;
    edtIskaniNiz2.Visible := False;
    Label12.Visible := False;
    edtIskaniNiz.Text := '';
    edtIskaniNiz2.Text := '';
  end;
end;

procedure TfrmKronologija.CBIskanjeOsebeExit(Sender: TObject);
begin
  if cbIskanjeOsebe.Checked then begin
    EdtIskanaOseba.Visible := true;
    Label10.Visible := true;
    ActiveControl := EdtIskanaOseba;
  end
  else begin
    EdtIskanaOseba.Visible := false;
    Label10.Visible := false;
    EdtIskanaOseba.Text := '';
  end;

end;

procedure TfrmKronologija.UpDown1MouseUp(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
 grdKronolog.Font.Size := UpDown1.Position;
end;

procedure TfrmKronologija.UpDown1Exit(Sender: TObject);
begin
 grdKronolog.Font.Size := UpDown1.Position;

end;

procedure TfrmKronologija.UpDown1Click(Sender: TObject;
  Button: TUDBtnType);
begin
 grdKronolog.Font.Size := UpDown1.Position;

end;

procedure TfrmKronologija.SpeedButton1Click(Sender: TObject);
var sifra:integer;
    naziv:string;
begin
 If ListaStrm(Obrat_ID,Sifra,Naziv,11) Then
  Begin
   EditObrat.Text := NazivStrm(Sifra);
   TekociObrat    := Sifra;
   CBStrm.Checked := False;
   PostaviPregled(Self);
  End;

end;

procedure TfrmKronologija.btnTiskajClick(Sender: TObject);
begin
  QRKronologija :=  TQRKronologija.Create(self);
  MainFOrm.NapolniGlavo(QRKronologija);
  QRKronologija.DataSet := sqlKronolog;
  QRKronologija.QRDodText.Caption := EditObrat.text+' : '+ EditDatumOd.Text+' '+EditUraOd.Text+' - '+EditDatumDo.Text+' '+EditUraDo.Text;
  QRKronologija.Preview;

Try
  QRKronologija.Free;
  QRKronologija := Nil;
Except
End;


end;

procedure TfrmKronologija.CBStrmMouseUp(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
 PostaviPregled(Self);
end;

end.
