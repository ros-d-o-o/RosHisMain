unit FormQR_ProsteKapacitete;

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
  TQRProsteKapacitete = class(TForm)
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
    TIP6: TQRDBText;
    TIP5: TQRDBText;
    lblKap6: TQRLabel;
    lblKap5: TQRLabel;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    lblTip6: TQRLabel;
    lblTip5: TQRLabel;
    sql_osnZ: TFDQuery;
    sql_osnZ_O: TFDQuery;
    QRLabel4: TQRLabel;
    sqlZasedTipiDATUM: TDateTimeField;
    sqlZasedTipiOBR1: TStringField;
    sqlZasedTipiOBR2: TStringField;
    sqlZasedTipiOBR3: TStringField;
    sqlZasedTipiOBR4: TStringField;
    sqlZasedTipiOBR5: TStringField;
    sqlZasedTipiOBR6: TStringField;
    sqlZasedTipiSKUPAJ: TStringField;
    procedure Datum_odPrint(sender: TObject; var Value: string);
    procedure Datum_doPrint(sender: TObject; var Value: string);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  QRProsteKapacitete: TQRProsteKapacitete;

  procedure TiskajKapacitetePoObratih(ID : byte);


implementation

uses
  FormPogoji, DataSQL, AppGlob, UnitKonvertSQL, RecpGlob, FormProsteKapacitete, 
  Global_params, UnitPrevod;


{$R *.DFM}

procedure TiskajKapacitetePoObratih(ID : byte);
var
  K,I,KapSum : Integer;

  function Vrednosti_str(Iti:integer) : string;
  begin
    if ID=0 then begin
      if MSSql then
        Result := ' THEN STR(ZASED,4,0)+'' /''+STR(POTRJENO+REZERV,4,0)+'' /''+STR(PROSTO,4,0) ELSE NULL END) AS OBR'+IntToStr(Iti)
      else
        Result := ', TO_CHAR(ZASED,''999'')||'' /''||TO_CHAR(POTRJENO+REZERV,''999'')||'' /''||TO_CHAR(PROSTO,''999''),NULL)) AS OBR'+IntToStr(Iti);
    end
    else begin
      if MSSql then
        Result := ' THEN STR(ZASED,4,0)+'' /''+STR(POTRJENO,4,0)+'' /''+STR(REZERV,4,0)+'' /''+STR(PROSTO,4,0) ELSE NULL END) AS OBR'+IntToStr(Iti)
      else
        Result := ', TO_CHAR(ZASED,''999'')||'' /''||TO_CHAR(POTRJENO,''999'')||'' /''||TO_CHAR(REZERV,''999'')||'' /''||TO_CHAR(PROSTO,''999''),NULL)) AS OBR'+IntToStr(Iti);
    end;
  end;

begin
  with QRProsteKapacitete do begin
    if ID=0 then begin
      QRLabel28.Caption := '      Z     R     P';
      QRLabel14.Caption := '      Z     R     P';
      QRLabel15.Caption := '      Z     R     P';
      QRLabel25.Caption := '      Z     R     P';
      QRLabel1.Caption  := '      Z     R     P';
      QRLabel2.Caption  := '      Z     R     P';
      QRLabel33.Caption := '      Z     R     P';

      QRLabel34.Caption := PrevedenTekst('R --- rezervirano');
      QRLabel35.Caption := PrevedenTekst('P --- prosto');
      QRLabel4.Enabled := false;
    end
    else begin
      QRLabel28.Caption := '   Z    P    R    Pr';
      QRLabel14.Caption := '   Z    P    R    Pr';
      QRLabel15.Caption := '   Z    P    R    Pr';
      QRLabel25.Caption := '   Z    P    R    Pr';
      QRLabel1.Caption  := '   Z    P    R    Pr';
      QRLabel2.Caption  := '   Z    P    R    Pr';
      QRLabel33.Caption := '   Z    P    R    Pr';

      QRLabel34.Caption := PrevedenTekst('P --- potrjeno');
      QRLabel35.Caption := PrevedenTekst('R --- rezervirano');
      QRLabel4.Enabled := true;

      sqlZasedTipiOBR1.Size := 22;
      sqlZasedTipiOBR1.DisplayWidth := 22;
      sqlZasedTipiOBR2.Size := 22;
      sqlZasedTipiOBR2.DisplayWidth := 22;
      sqlZasedTipiOBR3.Size := 22;
      sqlZasedTipiOBR3.DisplayWidth := 22;
      sqlZasedTipiOBR4.Size := 22;
      sqlZasedTipiOBR4.DisplayWidth := 22;
      sqlZasedTipiOBR5.Size := 22;
      sqlZasedTipiOBR5.DisplayWidth := 22;
      sqlZasedTipiOBR6.Size := 22;
      sqlZasedTipiOBR6.DisplayWidth := 22;
      sqlZasedTipiSKUPAJ.Size := 22;
      sqlZasedTipiSKUPAJ.DisplayWidth := 22;

    end;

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

    sqlZasedTipi.close;
    if MSSql then
      sqlZasedTipi.sql.Text := 'SELECT DATUM '
    else
      sqlZasedTipi.sql.Text := 'SELECT /*+ cursor_sharing_exact */ DATUM ';

{    if KontrolaOce_prm then
      dmSQL.Query('select DISTINCT INVERTI.OBRAT_ID, STR_MESTO.NAZIV, SUM(INVERTI.KAPACITETA) KAPACITETA '+
                  'from INVERTI,STR_MESTO '+
                  'where STR_MESTO.TIP_STR_MESTO=14 and STR_MESTO.OCE_STR_MESTO_ID='+IntToStr(frmPogoji.OceObrat)+
                   ' and INVERTI.OBRAT_ID = STR_MESTO.STR_MESTO_ID '+
                   ' and PROSTOR_ID = 0 '+
                   ' and DATUM = '+FormatSQLDate(frmPogoji.DatumOd)+
                  ' group by INVERTI.OBRAT_ID, STR_MESTO.NAZIV '+
                  ' order by INVERTI.OBRAT_ID', 'dbRecepc')
    else  }

    dmSQL.Query('select DISTINCT INVERTI.OBRAT_ID, STR_MESTO.NAZIV, SUM(INVERTI.KAPACITETA) KAPACITETA '+
                'from INVERTI,STR_MESTO '+
                'where INVERTI.OBRAT_ID = STR_MESTO.STR_MESTO_ID '+
                 ' and PROSTOR_ID = 0 '+
                 ' and INVERTI.OBRAT_ID >= '+IntToStr(frmProsteKapacitete.OdObr) +
                 ' and INVERTI.OBRAT_ID <= '+IntToStr(frmProsteKapacitete.DoObr) +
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
                  ',MAX(CASE OBRAT_ID WHEN '+IntToStr(dmSQL.SQL.FieldByName('OBRAT_ID').AsInteger) + Vrednosti_str(I)
              else
                sqlZasedTipi.sql.Text := sqlZasedTipi.sql.Text +
                  ',MAX(DECODE(OBRAT_ID,'+IntToStr(dmSQL.SQL.FieldByName('OBRAT_ID').AsInteger) + Vrednosti_str(I);
            end;
        2 : begin
              lblTip2.Caption := dmSQL.SQL.FieldByName('NAZIV').AsString;
              lblKap2.Caption := IntToStr(dmSQL.SQL.FieldByName('KAPACITETA').AsInteger);

              if MSSql then
                sqlZasedTipi.sql.Text := sqlZasedTipi.sql.Text +
                  ',MAX(CASE OBRAT_ID WHEN '+IntToStr(dmSQL.SQL.FieldByName('OBRAT_ID').AsInteger) + Vrednosti_str(I)
              else
                sqlZasedTipi.sql.Text := sqlZasedTipi.sql.Text +
                  ',MAX(DECODE(OBRAT_ID,'+IntToStr(dmSQL.SQL.FieldByName('OBRAT_ID').AsInteger) + Vrednosti_str(I);
            end;
        3 : begin
              lblTip3.Caption := dmSQL.SQL.FieldByName('NAZIV').AsString;
              lblKap3.Caption := IntToStr(dmSQL.SQL.FieldByName('KAPACITETA').AsInteger);

              if MSSql then
                sqlZasedTipi.sql.Text := sqlZasedTipi.sql.Text +
                  ',MAX(CASE OBRAT_ID WHEN '+IntToStr(dmSQL.SQL.FieldByName('OBRAT_ID').AsInteger) + Vrednosti_str(I)
              else
                sqlZasedTipi.sql.Text := sqlZasedTipi.sql.Text +
                  ',MAX(DECODE(OBRAT_ID,'+IntToStr(dmSQL.SQL.FieldByName('OBRAT_ID').AsInteger) + Vrednosti_str(I);
            end;
        4 : begin
              lblTip4.Caption := dmSQL.SQL.FieldByName('NAZIV').AsString;
              lblKap4.Caption := IntToStr(dmSQL.SQL.FieldByName('KAPACITETA').AsInteger);

              if MSSql then
                sqlZasedTipi.sql.Text := sqlZasedTipi.sql.Text +
                  ',MAX(CASE OBRAT_ID WHEN '+IntToStr(dmSQL.SQL.FieldByName('OBRAT_ID').AsInteger) + Vrednosti_str(I)
              else
                sqlZasedTipi.sql.Text := sqlZasedTipi.sql.Text +
                  ',MAX(DECODE(OBRAT_ID,'+IntToStr(dmSQL.SQL.FieldByName('OBRAT_ID').AsInteger) + Vrednosti_str(I);
            end;
        5 : begin
              lblTip5.Caption := dmSQL.SQL.FieldByName('NAZIV').AsString;
              lblKap5.Caption := IntToStr(dmSQL.SQL.FieldByName('KAPACITETA').AsInteger);

              if MSSql then
                sqlZasedTipi.sql.Text := sqlZasedTipi.sql.Text +
                  ',MAX(CASE OBRAT_ID WHEN '+IntToStr(dmSQL.SQL.FieldByName('OBRAT_ID').AsInteger) + Vrednosti_str(I)
              else
                sqlZasedTipi.sql.Text := sqlZasedTipi.sql.Text +
                  ',MAX(DECODE(OBRAT_ID,'+IntToStr(dmSQL.SQL.FieldByName('OBRAT_ID').AsInteger) + Vrednosti_str(I);
            end;
        6 : begin
              lblTip6.Caption := dmSQL.SQL.FieldByName('NAZIV').AsString;
              lblKap6.Caption := IntToStr(dmSQL.SQL.FieldByName('KAPACITETA').AsInteger);

              if MSSql then
                sqlZasedTipi.sql.Text := sqlZasedTipi.sql.Text +
                  ',MAX(CASE OBRAT_ID WHEN '+IntToStr(dmSQL.SQL.FieldByName('OBRAT_ID').AsInteger) + Vrednosti_str(I)
              else
                sqlZasedTipi.sql.Text := sqlZasedTipi.sql.Text +
                  ',MAX(DECODE(OBRAT_ID,'+IntToStr(dmSQL.SQL.FieldByName('OBRAT_ID').AsInteger) + Vrednosti_str(I);
            end;

      end;

      KapSum := KapSum + dmSQL.SQL.FieldByName('KAPACITETA').AsInteger;

      Inc(I);
      dmSQL.SQL.Next;
    end;

    lblKapSum.Caption := IntToStr(KapSum);

    for K := I to 6 do begin
      if MSSql then
        sqlZasedTipi.sql.Text := sqlZasedTipi.sql.Text +
          ',MAX(CASE OBRAT_ID WHEN '+IntToStr(0) + Vrednosti_str(K)
      else
        sqlZasedTipi.sql.Text := sqlZasedTipi.sql.Text +
          ',MAX(DECODE(OBRAT_ID,'+IntToStr(0)+ Vrednosti_str(K);
    end;

    if ID=0 then begin
      if MSSql then
        sqlZasedTipi.sql.Text := sqlZasedTipi.sql.Text +
          ',(STR(SUM(ZASED),4,0)+'' /''+STR(SUM(POTRJENO+REZERV),4,0)+'' /''+STR(SUM(PROSTO),4,0)) AS SKUPAJ'
      else
        sqlZasedTipi.sql.Text := sqlZasedTipi.sql.Text +
          ',(TO_CHAR(SUM(ZASED),''999'')||'' /''||TO_CHAR(SUM(POTRJENO+REZERV),''999'')||'' /''||TO_CHAR(SUM(PROSTO),''999'')) AS SKUPAJ';
    end
    else begin
      if MSSql then
        sqlZasedTipi.sql.Text := sqlZasedTipi.sql.Text +
          ',(STR(SUM(ZASED),4,0)+'' /''+STR(SUM(POTRJENO),4,0)+'' /''+STR(SUM(REZERV),4,0)+'' /''+STR(SUM(PROSTO),4,0)) AS SKUPAJ'
      else
        sqlZasedTipi.sql.Text := sqlZasedTipi.sql.Text +
          ',(TO_CHAR(SUM(ZASED),''999'')||'' /''||TO_CHAR(SUM(POTRJENO),''999'')||'' /''||TO_CHAR(SUM(REZERV),''999'')||'' /''||TO_CHAR(SUM(PROSTO),''999'')) AS SKUPAJ';
    end;

    if frmProsteKapacitete.cbZakup.Checked then begin
      {if KontrolaOce_prm then
        sqlZasedTipi.sql.Text := sqlZasedTipi.sql.Text + sql_osnZ_O.sql.Text
      else}
        sqlZasedTipi.sql.Text := sqlZasedTipi.sql.Text + sql_osnZ.sql.Text;
    end
    else begin
      {if KontrolaOce_prm then
        sqlZasedTipi.sql.Text := sqlZasedTipi.sql.Text + sql_osn_O.sql.Text
      else}
        sqlZasedTipi.sql.Text := sqlZasedTipi.sql.Text + sql_osn.sql.Text;
    end;

    {if KontrolaOce_prm then
      sqlZasedTipi.ParamByName('OceObrat').AsInteger := frmPogoji.OceObrat;}

    sqlZasedTipi.ParamByName('ObrOd').AsInteger := frmProsteKapacitete.OdObr;
    sqlZasedTipi.ParamByName('ObrDo').AsInteger := frmProsteKapacitete.DoObr;

{    if ZakupChecked_prm then begin
      sqlZasedTipi.ParamByName('OBRAT').AsInteger := frmPogoji.Obrat;
      sqlZasedTipi.ParamByName('TIP').AsInteger := frmProsteKapacitete.TipProstora;
    end; }

    sqlZasedTipi.ParamByName('DatOd').AsDateTime := frmPogoji.DatumOd;
    sqlZasedTipi.ParamByName('DatDo').AsDateTime := frmPogoji.DatumDo;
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

procedure TQRProsteKapacitete.Datum_odPrint(sender: TObject;
  var Value: string);
begin
  Value := DateToStr(frmPogoji.DatumOd);
end;

procedure TQRProsteKapacitete.Datum_doPrint(sender: TObject; var Value: string);
begin
  Value := DateToStr(frmPogoji.DatumDo);
end;


{
SELECT
  DATUM
  ,MAX(DECODE(TIP_PROSTOR_ID,1, TO_CHAR(ZASED,'99')||'/'||TO_CHAR(REZERV,'99')||'/'||TO_CHAR(PROSTO,'99'),NULL)) AS NAJIN1
  ,MAX(DECODE(TIP_PROSTOR_ID,2, TO_CHAR(ZASED,'99')||'/'||TO_CHAR(REZERV,'99')||'/'||TO_CHAR(PROSTO,'99'),NULL)) AS NAJIN2
  ,MAX(DECODE(TIP_PROSTOR_ID,3, TO_CHAR(ZASED,'99')||'/'||TO_CHAR(REZERV,'99')||'/'||TO_CHAR(PROSTO,'99'),NULL)) AS NAJIN3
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
