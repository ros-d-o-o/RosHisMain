unit FormQR_ZasedPoTipi;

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
  TQRZasedTipi = class(TForm)
    PageHeader: TQRBand;
    PageNumber: TQRSysData;
    Naslov: TQRLabel;
    QRLabel3: TQRLabel;
    Datum_od: TQRLabel;
    QRLabel9: TQRLabel;
    Naziv_obrate: TQRLabel;
    lblTip1: TQRLabel;
    Detail: TQRBand;
    PageFooter: TQRBand;
    QRDateTime: TQRSysData;
    QuickReport: TQuickRep;
    TIP1: TQRDBText;
    TIP2: TQRDBText;
    TIP3: TQRDBText;
    TIP4: TQRDBText;
    TIP5: TQRDBText;
    Datum: TQRDBText;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    Datum_do: TQRLabel;
    sqlZasedTipi: TFDQuery;
    SKUP: TQRDBText;
    QRBand1: TQRBand;
    QRLabel8: TQRLabel;
    TIP6: TQRDBText;
    TIP7: TQRDBText;
    TIP8: TQRDBText;
    lblTip2: TQRLabel;
    lblTip3: TQRLabel;
    lblTip4: TQRLabel;
    lblTip5: TQRLabel;
    lblTip6: TQRLabel;
    lblTip7: TQRLabel;
    lblTip8: TQRLabel;
    QRLabel16: TQRLabel;
    lblKap1: TQRLabel;
    lblKap2: TQRLabel;
    lblKap3: TQRLabel;
    lblKap4: TQRLabel;
    lblKap5: TQRLabel;
    lblKap6: TQRLabel;
    lblKap7: TQRLabel;
    lblKap8: TQRLabel;
    lblKapSum: TQRLabel;
    QRLabel28: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel25: TQRLabel;
    QRLabel26: TQRLabel;
    QRLabel29: TQRLabel;
    QRLabel30: TQRLabel;
    QRLabel31: TQRLabel;
    QRLabel33: TQRLabel;
    QRLabel32: TQRLabel;
    QRLabel34: TQRLabel;
    QRLabel35: TQRLabel;
    sql_osn: TFDQuery;
    sqlZasedTipiDATUM: TDateTimeField;
    sqlZasedTipiTIP1: TStringField;
    sqlZasedTipiTIP2: TStringField;
    sqlZasedTipiTIP3: TStringField;
    sqlZasedTipiTIP4: TStringField;
    sqlZasedTipiTIP5: TStringField;
    sqlZasedTipiTIP6: TStringField;
    sqlZasedTipiTIP7: TStringField;
    sqlZasedTipiTIP8: TStringField;
    sqlZasedTipiSKUPAJ: TStringField;
    sql_osnZ: TFDQuery;
    procedure Datum_odPrint(sender: TObject; var Value: string);
    procedure Naziv_obratePrint(sender: TObject; var Value: string);
    procedure Datum_doPrint(sender: TObject; var Value: string);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  QRZasedTipi: TQRZasedTipi;

  procedure TiskajZasedenostTipi;


implementation

uses
  FormPogoji, DataSQL, AppGlob, UnitKonvertSQL, Global_params, FormZpoTipih;


{$R *.DFM}

procedure TiskajZasedenostTipi;
var
  K,I,KapSum : Integer;
  Stavek : string;
begin
  with QRZasedTipi do begin
    lblTip1.Caption := '';
    lblKap1.Caption := '';
    lblTip2.Caption := '';
    lblKap2.Caption := '';
    lblTip3.Caption := '';
    lblKap3.Caption := '';
    lblTip4.Caption := '';
    lblKap4.Caption := '';
    lblTip5.Caption := '';
    lblKap5.Caption := '';
    lblTip6.Caption := '';
    lblKap6.Caption := '';
    lblTip7.Caption := '';
    lblKap7.Caption := '';
    lblTip8.Caption := '';
    lblKap8.Caption := '';

    sqlZasedTipi.close;
    sqlZasedTipi.sql.Text := 'SELECT DATUM ';


    Stavek := 'select DISTINCT INVERTI.TIP_PROSTOR_ID, TIP_PROSTOR.KATEGORIJA_ID,TIP_PROSTOR.SORT_ID, TIP_PROSTOR.NAZIV, INVERTI.KAPACITETA '+
                'from INVERTI,TIP_PROSTOR '+
               'where INVERTI.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID '+
                ' and TIP_PROSTOR.VRSTA_PROSTORA = 0 '+
                ' and PROSTOR_ID = 0 '+
                ' and DATUM = '+FormatSQLDate(frmPogoji.DatumOd)+
                ' and OBRAT_ID = '+IntToStr(frmPogoji.Obrat);

    if Tip_prostor_sort_prm then
      Stavek := Stavek + ' order by TIP_PROSTOR.SORT_ID'
    else
      Stavek := Stavek + ' order by TIP_PROSTOR.KATEGORIJA_ID,INVERTI.TIP_PROSTOR_ID';

    dmSQL.Query(Stavek, 'dbRecepc');

    I := 1;
    KapSum := 0;
    while not dmSQL.SQL.EOF do begin

      case I of
        1 : begin
              lblTip1.Caption := dmSQL.SQL.FieldByName('NAZIV').AsString;
              lblKap1.Caption := IntToStr(dmSQL.SQL.FieldByName('KAPACITETA').AsInteger);

              if MSSql then
                sqlZasedTipi.sql.Text := sqlZasedTipi.sql.Text +
                  ',MAX(CASE TIP_PROSTOR_ID WHEN '+IntToStr(dmSQL.SQL.FieldByName('TIP_PROSTOR_ID').AsInteger)+' THEN  STR(ZASED,4,0)+'' /''+STR(REZERV,4,0)+'' /''+STR(PROSTO,4,0) ELSE NULL END) AS TIP1'
              else
                sqlZasedTipi.sql.Text := sqlZasedTipi.sql.Text +
                  ',MAX(DECODE(TIP_PROSTOR_ID,'+IntToStr(dmSQL.SQL.FieldByName('TIP_PROSTOR_ID').AsInteger)+', TO_CHAR(ZASED,''999'')||'' /''||TO_CHAR(REZERV,''999'')||'' /''||TO_CHAR(PROSTO,''999''),NULL)) AS TIP1';
            end;
        2 : begin
              lblTip2.Caption := dmSQL.SQL.FieldByName('NAZIV').AsString;
              lblKap2.Caption := IntToStr(dmSQL.SQL.FieldByName('KAPACITETA').AsInteger);

              if MSSql then
                sqlZasedTipi.sql.Text := sqlZasedTipi.sql.Text +
                  ',MAX(CASE TIP_PROSTOR_ID WHEN '+IntToStr(dmSQL.SQL.FieldByName('TIP_PROSTOR_ID').AsInteger)+' THEN  STR(ZASED,4,0)+'' /''+STR(REZERV,4,0)+'' /''+STR(PROSTO,4,0) ELSE NULL END) AS TIP2'
              else
                sqlZasedTipi.sql.Text := sqlZasedTipi.sql.Text +
                  ',MAX(DECODE(TIP_PROSTOR_ID,'+IntToStr(dmSQL.SQL.FieldByName('TIP_PROSTOR_ID').AsInteger)+', TO_CHAR(ZASED,''999'')||'' /''||TO_CHAR(REZERV,''999'')||'' /''||TO_CHAR(PROSTO,''999''),NULL)) AS TIP2';
            end;
        3 : begin
              lblTip3.Caption := dmSQL.SQL.FieldByName('NAZIV').AsString;
              lblKap3.Caption := IntToStr(dmSQL.SQL.FieldByName('KAPACITETA').AsInteger);

              if MSSql then
                sqlZasedTipi.sql.Text := sqlZasedTipi.sql.Text +
                  ',MAX(CASE TIP_PROSTOR_ID WHEN '+IntToStr(dmSQL.SQL.FieldByName('TIP_PROSTOR_ID').AsInteger)+' THEN  STR(ZASED,4,0)+'' /''+STR(REZERV,4,0)+'' /''+STR(PROSTO,4,0) ELSE NULL END) AS TIP3'
              else
                sqlZasedTipi.sql.Text := sqlZasedTipi.sql.Text +
                  ',MAX(DECODE(TIP_PROSTOR_ID,'+IntToStr(dmSQL.SQL.FieldByName('TIP_PROSTOR_ID').AsInteger)+', TO_CHAR(ZASED,''999'')||'' /''||TO_CHAR(REZERV,''999'')||'' /''||TO_CHAR(PROSTO,''999''),NULL)) AS TIP3';
            end;
        4 : begin
              lblTip4.Caption := dmSQL.SQL.FieldByName('NAZIV').AsString;
              lblKap4.Caption := IntToStr(dmSQL.SQL.FieldByName('KAPACITETA').AsInteger);

              if MSSql then
                sqlZasedTipi.sql.Text := sqlZasedTipi.sql.Text +
                  ',MAX(CASE TIP_PROSTOR_ID WHEN '+IntToStr(dmSQL.SQL.FieldByName('TIP_PROSTOR_ID').AsInteger)+' THEN  STR(ZASED,4,0)+'' /''+STR(REZERV,4,0)+'' /''+STR(PROSTO,4,0) ELSE NULL END) AS TIP4'
              else
                sqlZasedTipi.sql.Text := sqlZasedTipi.sql.Text +
                  ',MAX(DECODE(TIP_PROSTOR_ID,'+IntToStr(dmSQL.SQL.FieldByName('TIP_PROSTOR_ID').AsInteger)+', TO_CHAR(ZASED,''999'')||'' /''||TO_CHAR(REZERV,''999'')||'' /''||TO_CHAR(PROSTO,''999''),NULL)) AS TIP4';
            end;
        5 : begin
              lblTip5.Caption := dmSQL.SQL.FieldByName('NAZIV').AsString;
              lblKap5.Caption := IntToStr(dmSQL.SQL.FieldByName('KAPACITETA').AsInteger);

              if MSSql then
                sqlZasedTipi.sql.Text := sqlZasedTipi.sql.Text +
                  ',MAX(CASE TIP_PROSTOR_ID WHEN '+IntToStr(dmSQL.SQL.FieldByName('TIP_PROSTOR_ID').AsInteger)+' THEN  STR(ZASED,4,0)+'' /''+STR(REZERV,4,0)+'' /''+STR(PROSTO,4,0) ELSE NULL END) AS TIP5'
              else
                sqlZasedTipi.sql.Text := sqlZasedTipi.sql.Text +
                  ',MAX(DECODE(TIP_PROSTOR_ID,'+IntToStr(dmSQL.SQL.FieldByName('TIP_PROSTOR_ID').AsInteger)+', TO_CHAR(ZASED,''999'')||'' /''||TO_CHAR(REZERV,''999'')||'' /''||TO_CHAR(PROSTO,''999''),NULL)) AS TIP5';
            end;
        6 : begin
              lblTip6.Caption := dmSQL.SQL.FieldByName('NAZIV').AsString;
              lblKap6.Caption := IntToStr(dmSQL.SQL.FieldByName('KAPACITETA').AsInteger);

              if MSSql then
                sqlZasedTipi.sql.Text := sqlZasedTipi.sql.Text +
                  ',MAX(CASE TIP_PROSTOR_ID WHEN '+IntToStr(dmSQL.SQL.FieldByName('TIP_PROSTOR_ID').AsInteger)+' THEN  STR(ZASED,4,0)+'' /''+STR(REZERV,4,0)+'' /''+STR(PROSTO,4,0) ELSE NULL END) AS TIP6'
              else
                sqlZasedTipi.sql.Text := sqlZasedTipi.sql.Text +
                  ',MAX(DECODE(TIP_PROSTOR_ID,'+IntToStr(dmSQL.SQL.FieldByName('TIP_PROSTOR_ID').AsInteger)+', TO_CHAR(ZASED,''999'')||'' /''||TO_CHAR(REZERV,''999'')||'' /''||TO_CHAR(PROSTO,''999''),NULL)) AS TIP6';
            end;
        7 : begin
              lblTip7.Caption := dmSQL.SQL.FieldByName('NAZIV').AsString;
              lblKap7.Caption := IntToStr(dmSQL.SQL.FieldByName('KAPACITETA').AsInteger);

              if MSSql then
                sqlZasedTipi.sql.Text := sqlZasedTipi.sql.Text +
                  ',MAX(CASE TIP_PROSTOR_ID WHEN '+IntToStr(dmSQL.SQL.FieldByName('TIP_PROSTOR_ID').AsInteger)+' THEN  STR(ZASED,4,0)+'' /''+STR(REZERV,4,0)+'' /''+STR(PROSTO,4,0) ELSE NULL END) AS TIP7'
              else
                sqlZasedTipi.sql.Text := sqlZasedTipi.sql.Text +
                  ',MAX(DECODE(TIP_PROSTOR_ID,'+IntToStr(dmSQL.SQL.FieldByName('TIP_PROSTOR_ID').AsInteger)+', TO_CHAR(ZASED,''999'')||'' /''||TO_CHAR(REZERV,''999'')||'' /''||TO_CHAR(PROSTO,''999''),NULL)) AS TIP7';
            end;
        8 : begin
              lblTip8.Caption := dmSQL.SQL.FieldByName('NAZIV').AsString;
              lblKap8.Caption := IntToStr(dmSQL.SQL.FieldByName('KAPACITETA').AsInteger);

              if MSSql then
                sqlZasedTipi.sql.Text := sqlZasedTipi.sql.Text +
                  ',MAX(CASE TIP_PROSTOR_ID WHEN '+IntToStr(dmSQL.SQL.FieldByName('TIP_PROSTOR_ID').AsInteger)+' THEN  STR(ZASED,4,0)+'' /''+STR(REZERV,4,0)+'' /''+STR(PROSTO,4,0) ELSE NULL END) AS TIP8'
              else
                sqlZasedTipi.sql.Text := sqlZasedTipi.sql.Text +
                  ',MAX(DECODE(TIP_PROSTOR_ID,'+IntToStr(dmSQL.SQL.FieldByName('TIP_PROSTOR_ID').AsInteger)+', TO_CHAR(ZASED,''999'')||'' /''||TO_CHAR(REZERV,''999'')||'' /''||TO_CHAR(PROSTO,''999''),NULL)) AS TIP8';
            end;
      end;

      KapSum := KapSum + dmSQL.SQL.FieldByName('KAPACITETA').AsInteger;

      Inc(I);
      dmSQL.SQL.Next;
    end;

    lblKapSum.Caption := IntToStr(KapSum);

    for K := I to 8 do begin
      if MSSql then
        sqlZasedTipi.sql.Text := sqlZasedTipi.sql.Text +
          ',MAX(CASE TIP_PROSTOR_ID WHEN '+IntToStr(0)+' THEN STR(ZASED,4,0)+'' /''+STR(REZERV,4,0)+'' /''+STR(PROSTO,4,0) ELSE NULL END) AS TIP'+IntToStr(K)
      else
        sqlZasedTipi.sql.Text := sqlZasedTipi.sql.Text +
          ',MAX(DECODE(TIP_PROSTOR_ID,'+IntToStr(0)+', TO_CHAR(ZASED,''999'')||'' /''||TO_CHAR(REZERV,''999'')||'' /''||TO_CHAR(PROSTO,''999''),NULL)) AS TIP'+IntToStr(K);
    end;


    if MSSql then
      sqlZasedTipi.sql.Text := sqlZasedTipi.sql.Text +
        ',(STR(SUM(ZASED),4,0)+'' /''+STR(SUM(REZERV),4,0)+'' /''+STR(SUM(PROSTO),4,0)) AS SKUPAJ'
    else
      sqlZasedTipi.sql.Text := sqlZasedTipi.sql.Text +
        ',(TO_CHAR(SUM(ZASED),''999'')||'' /''||TO_CHAR(SUM(REZERV),''999'')||'' /''||TO_CHAR(SUM(PROSTO),''999'')) AS SKUPAJ';


    if frmZpoTipih.cbZakup.Checked then
      sqlZasedTipi.sql.Text := sqlZasedTipi.sql.Text + sql_osnZ.sql.Text
    else
      sqlZasedTipi.sql.Text := sqlZasedTipi.sql.Text + sql_osn.sql.Text;

    sqlZasedTipi.ParamByName('D_od').AsDateTime := frmPogoji.DatumOd;
    sqlZasedTipi.ParamByName('D_do').AsDateTime := frmPogoji.DatumDo;
    sqlZasedTipi.ParamByName('obr').AsInteger := frmPogoji.Obrat;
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

procedure TQRZasedTipi.Datum_odPrint(sender: TObject;
  var Value: string);
begin
  Value := DateToStr(frmPogoji.DatumOd);
end;

procedure TQRZasedTipi.Naziv_obratePrint(sender: TObject;
  var Value: string);
begin
  Value := frmPogoji.NazivObrata(frmPogoji.Obrat);
end;

procedure TQRZasedTipi.Datum_doPrint(sender: TObject; var Value: string);
begin
  Value := DateToStr(frmPogoji.DatumDo);
end;


{
SELECT
  DATUM
  ,MAX(DECODE(TIP_PROSTOR_ID,1, TO_CHAR(ZASED,'99')||'/'||TO_CHAR(REZERV,'99')||'/'||TO_CHAR(PROSTO,'99'),NULL)) AS NAJIN1
  ,MAX(DECODE(TIP_PROSTOR_ID,2, TO_CHAR(ZASED,'99')||'/'||TO_CHAR(REZERV,'99')||'/'||TO_CHAR(PROSTO,'99'),NULL)) AS NAJIN2
  ,MAX(DECODE(TIP_PROSTOR_ID,4, TO_CHAR(ZASED,'99')||'/'||TO_CHAR(REZERV,'99')||'/'||TO_CHAR(PROSTO,'99'),NULL)) AS NAJIN3
FROM
(
SELECT INVERTI.DATUM, INVERTI.TIP_PROSTOR_ID,
--INVERTI.KAPACITETA,
       (INVERTI.ZASEDENO + ((INVERTI.ZASEDENO_M + INVERTI.ZASEDENO_Z) / INVERTI.KAPACITETA_L)) AS Zased,
       ((INVERTI.REZERVIRANO + ((INVERTI.REZERVIRANO_M + INVERTI.REZERVIRANO_Z) / INVERTI.KAPACITETA_L)) +
        (INVERTI.POTRJENO + ((INVERTI.POTRJENO_M + INVERTI.POTRJENO_Z) / INVERTI.KAPACITETA_L))) AS Rezerv,
       (INVERTI.KAPACITETA -
        ((INVERTI.ZASEDENO + ((INVERTI.ZASEDENO_M + INVERTI.ZASEDENO_Z) / INVERTI.KAPACITETA_L)) +
         (INVERTI.REZERVIRANO + ((INVERTI.REZERVIRANO_M + INVERTI.REZERVIRANO_Z) / INVERTI.KAPACITETA_L)) +
         (INVERTI.POTRJENO + ((INVERTI.POTRJENO_M + INVERTI.POTRJENO_Z) / INVERTI.KAPACITETA_L)))) AS Prosto
FROM INVERTI
WHERE  PROSTOR_ID = 0 AND
       DATUM >= Trunc(SysDate) AND DATUM <= Trunc(SysDate)+10 AND OBRAT_ID = 2101011
)
GROUP BY DATUM
}
end.
