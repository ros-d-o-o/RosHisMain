unit FormKronolog;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, DB, Mask, StdCtrls, Grids, DBGrids, Buttons, ExtCtrls, ComCtrls, 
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
    BitBtn1: TBitBtn;
    cbDatum: TCheckBox;
    cbVsiObrati: TCheckBox;
    Label9: TLabel;
    CBIskanjeOsebe: TCheckBox;
    Label10: TLabel;
    EdtIskanaOseba: TEdit;
    Label12: TComboBox;
    edtIskaniNiz2: TEdit;
    Panel4: TPanel;
    procedure PostaviPregled(Sender: TObject);
    procedure EditDatumExit(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure btnTiskajClick(Sender: TObject);
    procedure cbVsiObratiClick(Sender: TObject);
    procedure CBIskanjeOsebeClick(Sender: TObject);
    procedure cbIskanjeNizaClick(Sender: TObject);
  private
    { Private declarations }
    OdObrata,DoObrata : LongInt;
  public
    { Public declarations }
    procedure ObdelajPregledKronologije;
  end;

var
  frmKronologija: TfrmKronologija;

implementation

uses
  DataObracun, UnitKonvertSQL, AsciiStandard, AppGlob, Global_params, 
  OdjavaGlob, FormIzpisSifrantov, FormStylesRcp;

{$R *.DFM}

procedure TfrmKronologija.ObdelajPregledKronologije;
var
  D1,T1,D2,T2 : TDateTime;
begin
  with dmObracun do begin
    if VecObratov_prm then begin
      cbVsiObrati.Visible := true;
      cbVsiObrati.Checked := false;
    end
    else begin
      cbVsiObrati.Visible := false;
      cbVsiObrati.Checked := false;
    end;
    EditObrat.Text := NazivObrata(TekociObrat);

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
    cbDatum.Visible := false;
    Label8.Visible := false;
    edtIskaniNiz2.Visible := false;
    Label12.Visible := false;

    cbIskanjeOsebe.Checked := false;


    DatumOd := Int(D1) + Frac(T1);
    DatumDo := Int(D2) + Frac(T2);

    PostaviPregled(Self);

    ShowModal;

  end;
end;

procedure TfrmKronologija.PostaviPregled(Sender: TObject);
var
  Stavek : String;
  OsebaPogoj : String;
begin
  with dmObracun do begin
    sqlKronolog.Close;

    if cbVsiObrati.Checked then begin
      OdObrata := Integer(SeznamObratov.Objects[0]);
      DoObrata := Integer(SeznamObratov.Objects[SeznamObratov.Count-1]);
    end
    else begin
      OdObrata := TekociObrat;
      DoObrata := TekociObrat;
    end;
    {sqlKronolog.paramByName('Obrat').AsInteger:=TekociObrat;
     sqlKronolog.paramByName('OdDatum').AsDateTime:=DatumOd;
     sqlKronolog.paramByName('DoDatum').AsDateTime:=DatumDo;}

    {DateTimeToString(Datum_1, 'dd.mm.yyyy hh:nn:ss' , DatumOd);
     DateTimeToString(Datum_2, 'dd.mm.yyyy hh:nn:ss' , DatumDo);}

    if CBIskanjeOsebe.Checked and (Trim(EdtIskanaOseba.Text) <> '' ) then
      OsebaPogoj := 'OSEBJE.NAZIV LIKE '+#39+'%'+EdtIskanaOseba.TEXT+'%'+#39 +' AND '
    else
      OsebaPogoj := '';

    if not cbIskanjeNiza.Checked then
      Stavek := 'select KRONOLOGIJA.OBRAT_ID, KRONOLOGIJA.DATUM_URA, KRONOLOGIJA.OPIS_OPERACIJE,KRONOLOGIJA.OSEBA_ID, OSEBJE.NAZIV ' +
                'from KRONOLOGIJA,OSEBJE ' +
                'where KRONOLOGIJA.OSEBA_ID = OSEBJE.OSEBA_ID(+) AND ' +
                       OsebaPogoj+
                      'KRONOLOGIJA.OBRAT_ID >= '+IntToStr(OdObrata)+ ' AND ' +
                      'KRONOLOGIJA.OBRAT_ID <= '+IntToStr(DoObrata)+ ' AND ' +
                      'KRONOLOGIJA.DATUM_URA >= '+FormatSQLDateTime(DatumOd) + ' AND ' +
                      'KRONOLOGIJA.DATUM_URA <  '+FormatSQLDateTime(DatumDo) + ' ' +
                'order by KRONOLOGIJA.DATUM_URA'
    else if cbDatum.Checked then
      Stavek := 'select KRONOLOGIJA.OBRAT_ID, KRONOLOGIJA.DATUM_URA, KRONOLOGIJA.OPIS_OPERACIJE,KRONOLOGIJA.OSEBA_ID, OSEBJE.NAZIV ' +
                'from KRONOLOGIJA,OSEBJE ' +
                'where KRONOLOGIJA.OSEBA_ID = OSEBJE.OSEBA_ID(+) AND ' +
                       OsebaPogoj+
                      'KRONOLOGIJA.OBRAT_ID >= '+IntToStr(OdObrata)+ ' AND ' +
                      'KRONOLOGIJA.OBRAT_ID <= '+IntToStr(DoObrata)+ ' AND ' +
                      'KRONOLOGIJA.DATUM_URA >= '+FormatSQLDateTime(DatumOd) + ' AND ' +
                      'KRONOLOGIJA.DATUM_URA <  '+FormatSQLDateTime(DatumDo) + ' AND ' +
                      '(' +
                      '(KRONOLOGIJA.OPIS_OPERACIJE LIKE '+#39+'%'+edtIskaniNiz.TEXT+'%'+#39 +')'+
                      Label12.Text+
                      '(KRONOLOGIJA.OPIS_OPERACIJE LIKE '+#39+'%'+edtIskaniNiz2.TEXT+'%'+#39 +')'+
                      ')'+
                'order by KRONOLOGIJA.DATUM_URA'
    else
      Stavek := 'select KRONOLOGIJA.OBRAT_ID, KRONOLOGIJA.DATUM_URA, KRONOLOGIJA.OPIS_OPERACIJE,KRONOLOGIJA.OSEBA_ID, OSEBJE.NAZIV ' +
                'from KRONOLOGIJA,OSEBJE ' +
                'where KRONOLOGIJA.OSEBA_ID = OSEBJE.OSEBA_ID(+) AND ' +
                       OsebaPogoj+
                      'KRONOLOGIJA.OBRAT_ID >= '+IntToStr(OdObrata)+ ' AND ' +
                      'KRONOLOGIJA.OBRAT_ID <= '+IntToStr(DoObrata)+ ' AND ' +
                      '(' +
                      '(KRONOLOGIJA.OPIS_OPERACIJE LIKE '+#39+'%'+edtIskaniNiz.TEXT+'%'+#39 +')'+
                      Label12.Text+
                      '(KRONOLOGIJA.OPIS_OPERACIJE LIKE '+#39+'%'+edtIskaniNiz2.TEXT+'%'+#39 +')'+
                      ')'+
                'order by KRONOLOGIJA.DATUM_URA';

    sqlKronolog.SQL.CLEAR;
    sqlKronolog.SQL.ADD(KonvertSQL.Prevedi_SQL(Stavek));
    sqlKronolog.Open;
  end;
end;

procedure TfrmKronologija.EditDatumExit(Sender: TObject);
begin
  with dmObracun do begin
    DatumOd := Int(StrToDate(EditDatumOd.Text)) +
               Frac(StrToTime(EditUraOd.Text));
    DatumDo := Int(StrToDate(EditDatumDo.Text)) +
               Frac(StrToTime(EditUraDo.Text));
  end;

//  PostaviPregled(Self);
end;

procedure TfrmKronologija.BitBtn1Click(Sender: TObject);
var
  ImeDat : string;
begin
  try
    if IzbiraPoti_prm then begin
      if dmObracun.PodajImeExcel(PotGosti_prm, 'KRONOLOGIJA', ImeDat) then begin
        SaveToAscii(sqlKronolog,ImeDat,true,true);
        SplosnoSporocilo('Postopek je zakljuèen');
      end;
    end
    else begin
      SaveToAscii(sqlKronolog,PotGosti_prm+'KRONOLOGIJA.CSV',true,true);
      SplosnoSporocilo('Postopek je zakljuèen');
    end;

  except
  end;
end;

procedure TfrmKronologija.btnTiskajClick(Sender: TObject);
var
  Izpis : TFrmIzpisSifrantov;
begin
  Izpis := TFrmIzpisSifrantov.Create(Self);
  try
    Izpis.PripravaIzGrida(grdKronolog,'Kronologija');
    Visible := False;
    Izpis.Preview;
    Visible := True;
  finally
    Izpis.Release;
  end;
end;

procedure TfrmKronologija.cbVsiObratiClick(Sender: TObject);
begin
  with dmObracun do
    if cbVsiObrati.Checked then begin
      EditObrat.Text := NazivObrata(OceObrat);
    end
    else begin
      EditObrat.Text := NazivObrata(TekociObrat);
    end;
end;

procedure TfrmKronologija.CBIskanjeOsebeClick(Sender: TObject);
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

procedure TfrmKronologija.cbIskanjeNizaClick(Sender: TObject);
begin
  if cbIskanjeNiza.Checked then begin
    edtIskaniNiz.Visible := true;
    Label8.Visible := true;
    cbDatum.Visible := true;
    edtIskaniNiz2.Visible := true;
    Label12.Visible := true;
    ActiveControl := edtIskaniNiz;
  end
  else begin
    edtIskaniNiz.Visible := false;
    Label8.Visible := false;
    cbDatum.Visible := false;
    edtIskaniNiz2.Visible := false;
    Label12.Visible := false;
    edtIskaniNiz.Text := '';
  end;
end;

end.
