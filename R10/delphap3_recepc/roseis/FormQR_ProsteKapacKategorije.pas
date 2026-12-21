unit FormQR_ProsteKapacKategorije;

// QuickReport simple list
// - Connect a datasource to the QuickReport component
// - Put QRDBText components on the Detail band

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  Grids, MipsComp, StdCtrls, ExtCtrls, quickrpt, Qrctrls, Db, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TQRProsteKapacKategor = class(TForm)
    PageHeader: TQRBand;
    PageNumber: TQRSysData;
    Naslov: TQRLabel;
    QRLabel3: TQRLabel;
    Datum_od: TQRLabel;
    lblTip1: TQRLabel;
    Detail: TQRBand;
    PageFooter: TQRBand;
    QRDateTime: TQRSysData;
    QuickReport: TQuickRep;
    TIP1: TQRDBText;
    TIP2: TQRDBText;
    TIP3: TQRDBText;
    TIP4: TQRDBText;
    Datum: TQRDBText;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    Datum_do: TQRLabel;
    sqlZasedTipi: TFDQuery;
    SKUP: TQRDBText;
    QRBand1: TQRBand;
    QRLabel8: TQRLabel;
    lblTip2: TQRLabel;
    lblTip3: TQRLabel;
    lblTip4: TQRLabel;
    QRLabel16: TQRLabel;
    lblKap1: TQRLabel;
    lblKap2: TQRLabel;
    lblKap3: TQRLabel;
    lblKap4: TQRLabel;
    lblKapSum: TQRLabel;
    QRLabel28: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel25: TQRLabel;
    QRLabel33: TQRLabel;
    QRLabel32: TQRLabel;
    QRLabel34: TQRLabel;
    QRLabel35: TQRLabel;
    sql_osn: TFDQuery;
    sql_osn_O: TFDQuery;
    sqlZasedTipiDATUM: TDateTimeField;
    sqlZasedTipiOBR1: TStringField;
    sqlZasedTipiOBR2: TStringField;
    sqlZasedTipiOBR3: TStringField;
    sqlZasedTipiOBR4: TStringField;
    sqlZasedTipiSKUPAJ: TStringField;
    procedure Datum_odPrint(sender: TObject; var Value: string);
    procedure Datum_doPrint(sender: TObject; var Value: string);
    procedure QRBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  QRProsteKapacKategor: TQRProsteKapacKategor;

  procedure TiskajKapacitetePoObratihInKategorijah;


implementation

uses
  FormPogoji, DataSQL, AppGlob, UnitKonvertSQL, RecpGlob, Global_params;


{$R *.DFM}

procedure TiskajKapacitetePoObratihInKategorijah;
var
  K,I,KapSum : Integer;
  OdObr,DoObr : Integer;
begin
  OdObr := Integer(SeznamObratov.Objects[0]);
  DoObr := Integer(SeznamObratov.Objects[SeznamObratov.Count-1]);

  with QRProsteKapacKategor do begin
    lblTip1.Caption := '';
    lblKap1.Caption := '';
    lblTip2.Caption := '';
    lblKap2.Caption := '';
    lblTip3.Caption := '';
    lblKap3.Caption := '';
    lblTip4.Caption := '';
    lblKap4.Caption := '';

    sqlZasedTipi.close;
    sqlZasedTipi.sql.Text := 'SELECT DATUM ';

{    if KontrolaOce_prm then
      dmSQL.Query('select DISTINCT INVERTI.OBRAT_ID, STR_MESTO.NAZIV, SUM(INVERTI.KAPACITETA) KAPACITETA '+
                  'from INVERTI,STR_MESTO '+
                  'where STR_MESTO.TIP_STR_MESTO=14 and STR_MESTO.OCE_STR_MESTO_ID='+IntToStr(frmPogoji.OceObrat)+
                   ' and INVERTI.OBRAT_ID = STR_MESTO.STR_MESTO_ID '+
                   ' and PROSTOR_ID = 0 '+
                   ' and DATUM = '+FormatSQLDate(frmPogoji.DatumOd)+
                  ' group by INVERTI.OBRAT_ID, STR_MESTO.NAZIV '+
                  ' order by INVERTI.OBRAT_ID', 'dbRecepc')
    else }

    dmSQL.Query('select DISTINCT INVERTI.OBRAT_ID, STR_MESTO.NAZIV, SUM(INVERTI.KAPACITETA) KAPACITETA '+
                'from INVERTI,STR_MESTO '+
                'where INVERTI.OBRAT_ID = STR_MESTO.STR_MESTO_ID '+
                 ' and PROSTOR_ID = 0 '+
                 ' and INVERTI.OBRAT_ID >= '+IntToStr(OdObr) +
                 ' and INVERTI.OBRAT_ID <= '+IntToStr(DoObr) +
                 ' and DATUM = '+FormatSQLDate(frmPogoji.DatumOd)+
                ' group by INVERTI.OBRAT_ID, STR_MESTO.NAZIV '+
                ' order by INVERTI.OBRAT_ID', 'dbRecepc');

    I := 1;
    KapSum := 0;
    while not dmSQL.SQL.EOF do begin

      case I of
        1 : begin
              lblTip1.Caption := dmSQL.SQL.FieldByName('NAZIV').AsString;
              lblKap1.Caption := IntToStr(dmSQL.SQL.FieldByName('KAPACITETA').AsInteger);

              if MSSql then
                sqlZasedTipi.sql.Text := sqlZasedTipi.sql.Text +
                  ',MAX(CASE OBRAT_ID WHEN '+IntToStr(dmSQL.SQL.FieldByName('OBRAT_ID').AsInteger)+' THEN  STR(KAT1,4,0)+'' /''+STR(KAT2,4,0)+'' /''+STR(KAT3,4,0) ELSE NULL END) AS OBR1'
              else
                sqlZasedTipi.sql.Text := sqlZasedTipi.sql.Text +
                  ',MAX(DECODE(OBRAT_ID,'+IntToStr(dmSQL.SQL.FieldByName('OBRAT_ID').AsInteger)+', TO_CHAR(KAT1,''999'')||'' /''||TO_CHAR(KAT2,''999'')||'' /''||TO_CHAR(KAT3,''999''),NULL)) AS OBR1';
            end;
        2 : begin
              lblTip2.Caption := dmSQL.SQL.FieldByName('NAZIV').AsString;
              lblKap2.Caption := IntToStr(dmSQL.SQL.FieldByName('KAPACITETA').AsInteger);

              if MSSql then
                sqlZasedTipi.sql.Text := sqlZasedTipi.sql.Text +
                  ',MAX(CASE OBRAT_ID WHEN '+IntToStr(dmSQL.SQL.FieldByName('OBRAT_ID').AsInteger)+' THEN  STR(KAT1,4,0)+'' /''+STR(KAT2,4,0)+'' /''+STR(KAT3,4,0) ELSE NULL END) AS OBR2'
              else
                sqlZasedTipi.sql.Text := sqlZasedTipi.sql.Text +
                  ',MAX(DECODE(OBRAT_ID,'+IntToStr(dmSQL.SQL.FieldByName('OBRAT_ID').AsInteger)+', TO_CHAR(KAT1,''999'')||'' /''||TO_CHAR(KAT2,''999'')||'' /''||TO_CHAR(KAT3,''999''),NULL)) AS OBR2';
            end;
        3 : begin
              lblTip3.Caption := dmSQL.SQL.FieldByName('NAZIV').AsString;
              lblKap3.Caption := IntToStr(dmSQL.SQL.FieldByName('KAPACITETA').AsInteger);

              if MSSql then
                sqlZasedTipi.sql.Text := sqlZasedTipi.sql.Text +
                  ',MAX(CASE OBRAT_ID WHEN '+IntToStr(dmSQL.SQL.FieldByName('OBRAT_ID').AsInteger)+' THEN  STR(KAT1,4,0)+'' /''+STR(KAT2,4,0)+'' /''+STR(KAT3,4,0) ELSE NULL END) AS OBR3'
              else
                sqlZasedTipi.sql.Text := sqlZasedTipi.sql.Text +
                  ',MAX(DECODE(OBRAT_ID,'+IntToStr(dmSQL.SQL.FieldByName('OBRAT_ID').AsInteger)+', TO_CHAR(KAT1,''999'')||'' /''||TO_CHAR(KAT2,''999'')||'' /''||TO_CHAR(KAT3,''999''),NULL)) AS OBR3';
            end;
        4 : begin
              lblTip4.Caption := dmSQL.SQL.FieldByName('NAZIV').AsString;
              lblKap4.Caption := IntToStr(dmSQL.SQL.FieldByName('KAPACITETA').AsInteger);

              if MSSql then
                sqlZasedTipi.sql.Text := sqlZasedTipi.sql.Text +
                  ',MAX(CASE OBRAT_ID WHEN '+IntToStr(dmSQL.SQL.FieldByName('OBRAT_ID').AsInteger)+' THEN  STR(KAT1,4,0)+'' /''+STR(KAT2,4,0)+'' /''+STR(KAT3,4,0) ELSE NULL END) AS OBR4'
              else
                sqlZasedTipi.sql.Text := sqlZasedTipi.sql.Text +
                  ',MAX(DECODE(OBRAT_ID,'+IntToStr(dmSQL.SQL.FieldByName('OBRAT_ID').AsInteger)+', TO_CHAR(KAT1,''999'')||'' /''||TO_CHAR(KAT2,''999'')||'' /''||TO_CHAR(KAT3,''999''),NULL)) AS OBR4';
            end;
      end;

      KapSum := KapSum + dmSQL.SQL.FieldByName('KAPACITETA').AsInteger;

      Inc(I);
      dmSQL.SQL.Next;
    end;

    lblKapSum.Caption := IntToStr(KapSum);

    for K := I to 4 do begin
      if MSSql then
        sqlZasedTipi.sql.Text := sqlZasedTipi.sql.Text +
          ',MAX(CASE OBRAT_ID WHEN '+IntToStr(0)+' THEN  STR(KAT1,4,0)+'' /''+STR(KAT2,4,0)+'' /''+STR(KAT3,4,0) ELSE NULL END) AS OBR'+IntToStr(K)
      else
        sqlZasedTipi.sql.Text := sqlZasedTipi.sql.Text +
          ',MAX(DECODE(OBRAT_ID,'+IntToStr(0)+', TO_CHAR(KAT1,''999'')||'' /''||TO_CHAR(KAT2,''999'')||'' /''||TO_CHAR(KAT3,''999''),NULL)) AS OBR'+IntToStr(K);
    end;

    if MSSql then
      sqlZasedTipi.sql.Text := sqlZasedTipi.sql.Text +
        ',(STR(SUM(KAT1),4,0)+'' /''+STR(SUM(KAT2),4,0)+'' /''+STR(SUM(KAT3),4,0)) AS SKUPAJ'
    else
      sqlZasedTipi.sql.Text := sqlZasedTipi.sql.Text +
        ',(TO_CHAR(SUM(KAT1),''999'')||'' /''||TO_CHAR(SUM(KAT2),''999'')||'' /''||TO_CHAR(SUM(KAT3),''999'')) AS SKUPAJ';

    {if KontrolaOce_prm then
      sqlZasedTipi.sql.Text := sqlZasedTipi.sql.Text + sql_osn_O.sql.Text
    else}

    sqlZasedTipi.sql.Text := sqlZasedTipi.sql.Text + sql_osn.sql.Text;

    {if KontrolaOce_prm then
      sqlZasedTipi.ParamByName('OceObrat').AsInteger := frmPogoji.OceObrat;}

    sqlZasedTipi.ParamByName('ObrOd').AsInteger := OdObr;
    sqlZasedTipi.ParamByName('ObrDo').AsInteger := DoObr;
    sqlZasedTipi.ParamByName('D_od').AsDateTime := frmPogoji.DatumOd;
    sqlZasedTipi.ParamByName('D_do').AsDateTime := frmPogoji.DatumDo;
    sqlZasedTipi.open;

    if FormatDatum_prm<>'' then
      sqlZasedTipiDATUM.DisplayFormat := FormatDatum_prm;

    try
      QuickReport.Preview;
      {QuickReport.Print;}

    except
      QuickReport.QRPrinter.Free;
      QuickReport.QRPrinter := nil;
    end;
  end;
end;

procedure TQRProsteKapacKategor.Datum_odPrint(sender: TObject;
  var Value: string);
begin
  Value := DateToStr(frmPogoji.DatumOd);
end;

procedure TQRProsteKapacKategor.Datum_doPrint(sender: TObject; var Value: string);
begin
  Value := DateToStr(frmPogoji.DatumDo);
end;

procedure TQRProsteKapacKategor.QRBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  QRLabel32.Caption := '1 - ';
  QRLabel34.Caption := '2 - ';
  QRLabel35.Caption := '3 - ';

  dmSQL.Query('SELECT NAZIV FROM KATEGORIJA WHERE KATEGORIJA_ID='+IntToStr(1), 'dbRecepc');
  if not dmSQL.Prazno then
    QRLabel32.Caption := QRLabel32.Caption + dmSQL.SQL.FieldByName('NAZIV').AsString;

  dmSQL.Query('SELECT NAZIV FROM KATEGORIJA WHERE KATEGORIJA_ID='+IntToStr(2), 'dbRecepc');
  if not dmSQL.Prazno then
    QRLabel34.Caption := QRLabel34.Caption + dmSQL.SQL.FieldByName('NAZIV').AsString;

  dmSQL.Query('SELECT NAZIV FROM KATEGORIJA WHERE KATEGORIJA_ID='+IntToStr(3), 'dbRecepc');
  if not dmSQL.Prazno then
    QRLabel35.Caption := QRLabel35.Caption + dmSQL.SQL.FieldByName('NAZIV').AsString;
end;

end.
