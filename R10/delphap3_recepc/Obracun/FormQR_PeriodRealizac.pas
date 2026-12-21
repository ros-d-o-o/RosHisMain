{ QuickReport list template }

unit FormQR_PeriodRealizac;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, Qrctrls, quickrpt, DB, ExtCtrls, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, QRExport, QRNewXLSXFilt, QRPDFFilt;

type
  TQR_PeriodRealizac = class(TQuickRep)
    DetailBand1: TQRBand;
    PageFooterBand1: TQRBand;
    PageHeaderBand1: TQRBand;
    QRDateTime: TQRSysData;
    PageNumber: TQRSysData;
    Naslov: TQRLabel;
    QRLabel9: TQRLabel;
    Naziv_obrate: TQRLabel;
    QRShape1: TQRShape;
    QRLabel3: TQRLabel;
    Datum_od: TQRLabel;
    QRLabel12: TQRLabel;
    Datum_do: TQRLabel;
    sqlPeriodReal: TFDQuery;
    QRBand1: TQRBand;
    Group_Obrat: TQRGroup;
    SkupajObrat: TQRBand;
    QRDBText5: TQRDBText;
    QRShape3: TQRShape;
    QRLabel7: TQRLabel;
    sqlPeriodRealNAZIV: TStringField;
    sqlPeriodRealDAVEK_PROC: TFloatField;
    sqlPeriodRealKOLICINA: TFloatField;
    sqlPeriodRealZNESEK: TFloatField;
    sqlPeriodRealOBRAT_ID: TFloatField;
    sqlPeriodRealNAZIVOBRATA: TStringField;
    sqlPeriodRealCena: TFloatField;
    sqlPeriodRealOsnova: TFloatField;
    sqlPeriodRealDavek: TFloatField;
    QRDBText2: TQRDBText;
    QRDBText11: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText1: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText10: TQRDBText;
    QRLabel1: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel23: TQRLabel;
    QRLabel24: TQRLabel;
    QRLabel8: TQRLabel;
    QRExpr2: TQRExpr;
    QRExpr3: TQRExpr;
    QRExpr4: TQRExpr;
    Sk_stor: TQRExpr;
    QRExpr5: TQRExpr;
    QRExpr6: TQRExpr;
    QRLabel6: TQRLabel;
    QRDBText6: TQRDBText;
    sqlPeriodRealSTR_MESTO_ID: TStringField;
    sqlPR_obrat: TFDQuery;
    sqlPR_kat: TFDQuery;
    sqlPeriodRealKATEGORIJA_ID: TFloatField;
    Group_kat: TQRGroup;
    QRLabel10: TQRLabel;
    SkupajKat: TQRBand;
    QRLabel11: TQRLabel;
    QRExpr1: TQRExpr;
    QRExpr7: TQRExpr;
    QRExpr8: TQRExpr;
    sqlPR_obratMS: TFDQuery;
    sqlPR_katMS: TFDQuery;
    sqlPeriodRealPOPUST: TFloatField;
    sqlPeriodRealPromet: TFloatField;
    QRLabel19: TQRLabel;
    QRLabel26: TQRLabel;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRExpr9: TQRExpr;
    QRExpr10: TQRExpr;
    QRExpr11: TQRExpr;
    QRExpr12: TQRExpr;
    QRExpr13: TQRExpr;
    QRExpr14: TQRExpr;
    QRExcelFilter1: TQRExcelFilter;
    QRPDFFilter1: TQRPDFFilter;
    procedure Datum_odPrint(sender: TObject; var Value: String);
    procedure Datum_doPrint(sender: TObject; var Value: String);
    procedure Naziv_obratePrint(sender: TObject; var Value: String);
    procedure sqlPeriodRealCalcFields(DataSet: TDataSet);
    procedure QRLabel10Print(sender: TObject; var Value: String);
  private
    { Private declarations }
    OdObrata,DoObrata : LongInt;
  public
    { Public declarations }
  end;

var
  QR_PeriodRealizac: TQR_PeriodRealizac;

  procedure TiskajPeriodnoRealizacijo(ID,Da_Ne : byte);

implementation

uses
  DataObracun, UnitKonvertSQL, StrFunc, AppGlob, Global_params;

{$R *.DFM}

procedure TiskajPeriodnoRealizacijo(ID,Da_Ne : byte);
var
  Stavek : string;
begin
  with QR_PeriodRealizac,dmObracun do begin

    {if cbVsiObrati.Checked then begin}
    if VecObratov_prm then begin
      OdObrata := Integer(SeznamObratov.Objects[0]);
      DoObrata := Integer(SeznamObratov.Objects[SeznamObratov.Count-1]);
    end
    else begin
      OdObrata := TekociObrat;
      DoObrata := TekociObrat;
    end;

    if ID=2 then begin
      if MsSql then
        sqlPeriodReal.SQL.Text := sqlPR_katMS.SQL.Text
      else
        sqlPeriodReal.SQL.Text := sqlPR_kat.SQL.Text;
      Group_kat.Enabled := true;
      SkupajKat.Enabled := true;
    end
    else begin
      if MsSql then
        sqlPeriodReal.SQL.Text := sqlPR_obratMS.SQL.Text
      else
        sqlPeriodReal.SQL.Text := sqlPR_obrat.SQL.Text;
      Group_kat.Enabled := false;
      SkupajKat.Enabled := false;
    end;

    Prevedi_SQL(sqlPeriodReal);

 {   if MsSql then begin
      Stavek := sqlPeriodReal.SQL.Text;
      ReplaceS(Stavek, 'STR_MESTO_ID END )', 'STR_MESTO_ID) END ');
      sqlPeriodReal.SQL.Text := Stavek;
    end;  }

    sqlPeriodReal.Close;
    sqlPeriodReal.ParamByName('OBRATOD').AsInteger := OdObrata;
    sqlPeriodReal.ParamByName('OBRATDO').AsInteger := DoObrata;
    sqlPeriodReal.ParamByName('DATUMOD').AsDateTime := DatumOd;
    sqlPeriodReal.ParamByName('DATUMDO').AsDateTime:= DatumDo;
    if Da_Ne = 1 then { samo promet DA --> <> 'N' }
      sqlPeriodReal.ParamByName('DaNe').AsString := 'N'
    else              { ves promet DA --> <> 'X' }
      sqlPeriodReal.ParamByName('DaNe').AsString := 'X';

    if ID=2 then begin
      sqlPeriodReal.ParamByName('KATOD').AsInteger := KategorijaOd;
      sqlPeriodReal.ParamByName('KATDO').AsInteger := KategorijaDo;
    end;
    sqlPeriodReal.Prepare;
    sqlPeriodReal.Open;

    if OutputBin_Izp_prm <> 0 then
      QR_PeriodRealizac.PrinterSettings.OutputBin :=  PodajOutputBin(OutputBin_Izp_prm);

    try
      Preview;

    except
      QRPrinter.Free;
      QRPrinter := nil;
    end;
  end;
end;

(*
select OBRAT_ID, NazivObrata, KATEGORIJA_ID, NAZIV, STR_MESTO_ID, DAVEK_PROC,
       sum(Kolicina) as Kolicina, sum(Znesek) as Znesek, sum(Popust) Popust
from (
SELECT SINT_STORITVE.OBRAT_ID,STR_MESTO.NAZIV as NazivObrata,
       SINT_STORITVE.KATEGORIJA_ID, STORITEV_KRITERIJ.KRITERIJ_ID, STORITEV_KRITERIJ.NAZIV,
       decode(STORITEV_KRITERIJ.STR_MESTO_ID,null,STR_MESTO.KNJIG_SIFRA,TO_CHAR(STORITEV_KRITERIJ.STR_MESTO_ID)) as STR_MESTO_ID,
       SINT_STORITVE.DAVEK_PROC,
       sum(SINT_STORITVE.KOLICINA) as Kolicina,
       sum(SINT_STORITVE.ZNESEK) as Znesek,
	   0 as POPUST
FROM STR_MESTO, SINT_STORITVE, STORITEV, STORITEV_KRITERIJ
WHERE SINT_STORITVE.OBRAT_ID=STR_MESTO.STR_MESTO_ID and
      SINT_STORITVE.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+) and
      SINT_STORITVE.STORITEV_ID = STORITEV.STORITEV_ID(+) and
      NVL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1 and
      NVL(STORITEV_KRITERIJ.PROMET_DA_NE,'D') <> :1 and
      (NVL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITERIJ.OBRAT_ID=SINT_STORITVE.OBRAT_ID) and
      STORITEV.KRITERIJ_ID_1 = STORITEV_KRITERIJ.KRITERIJ_ID(+) and
      SINT_STORITVE.OBRAT_ID >= 1001011 and
      SINT_STORITVE.OBRAT_ID <= 1001011 and
      SINT_STORITVE.DATUM >=to_date('09.08.2006','dd.mm.yyyy') and
      SINT_STORITVE.DATUM <=to_date('09.08.2006','dd.mm.yyyy')
GROUP BY
      SINT_STORITVE.OBRAT_ID,STR_MESTO.NAZIV,
	  SINT_STORITVE.KATEGORIJA_ID, STORITEV_KRITERIJ.KRITERIJ_ID, STORITEV_KRITERIJ.NAZIV,
      decode(STORITEV_KRITERIJ.STR_MESTO_ID,null,STR_MESTO.KNJIG_SIFRA,TO_CHAR(STORITEV_KRITERIJ.STR_MESTO_ID)),
      SINT_STORITVE.DAVEK_PROC
union all
select PLACANE_STOR.OBRAT_ID,STR_MESTO.NAZIV as NazivObrata,
       PLACANE_STOR.KATEGORIJA KATEGORIJA_ID, STORITEV_KRITERIJ.KRITERIJ_ID, STORITEV_KRITERIJ.NAZIV,
       decode(STORITEV_KRITERIJ.STR_MESTO_ID,null,STR_MESTO.KNJIG_SIFRA,TO_CHAR(STORITEV_KRITERIJ.STR_MESTO_ID)) as STR_MESTO_ID,
       PLACANE_STOR.DAVEK,
	   0 as KOLICINA,
       0 as ZNESEK,
       sum (PLACANE_STOR.POPUST) as POPUST
    from PLACANE_STOR, STORITEV, STORITEV_KRITERIJ, STR_MESTO
   where PLACANE_STOR.OBRAT_ID = STR_MESTO.STR_MESTO_ID(+)
     and NVL (STORITEV_KRITERIJ.SKUPINA_ID, 1) = 1
     and NVL (STORITEV_KRITERIJ.PROMET_DA_NE, 'D') = 'D'
     and (   NVL (STORITEV_KRITERIJ.OBRAT_ID, 0) = 0
          or STORITEV_KRITERIJ.OBRAT_ID = PLACANE_STOR.OBRAT_ID
         )
     and STORITEV.KRITERIJ_ID_1 = STORITEV_KRITERIJ.KRITERIJ_ID(+)
     and PLACANE_STOR.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+)
     and PLACANE_STOR.STORITEV_ID = STORITEV.STORITEV_ID(+)
     and PLACANE_STOR.OBRAT_ID = 1001011
     and PLACANE_STOR.DATUM >= to_date('09.08.2006','dd.mm.yyyy')
     and PLACANE_STOR.DATUM <= to_date('09.08.2006','dd.mm.yyyy')
group by PLACANE_STOR.OBRAT_ID,STR_MESTO.NAZIV,
         PLACANE_STOR.KATEGORIJA, STORITEV_KRITERIJ.KRITERIJ_ID, STORITEV_KRITERIJ.NAZIV,
         decode(STORITEV_KRITERIJ.STR_MESTO_ID,null,STR_MESTO.KNJIG_SIFRA,TO_CHAR(STORITEV_KRITERIJ.STR_MESTO_ID)),
         PLACANE_STOR.DAVEK
)
group by OBRAT_ID, NazivObrata, KATEGORIJA_ID, KRITERIJ_ID, NAZIV, STR_MESTO_ID, DAVEK_PROC
order by OBRAT_ID, NazivObrata, KATEGORIJA_ID, KRITERIJ_ID, STR_MESTO_ID, DAVEK_PROC
*)

procedure TQR_PeriodRealizac.Datum_odPrint(sender: TObject;
  var Value: String);
begin
  with dmObracun do
    Value := DateToStr(DatumOd);
end;

procedure TQR_PeriodRealizac.Datum_doPrint(sender: TObject;
  var Value: String);
begin
  with dmObracun do
    Value := DateToStr(DatumDo);
end;

procedure TQR_PeriodRealizac.Naziv_obratePrint(sender: TObject;
  var Value: String);
begin
  with dmObracun do
    Value := NazivObrata(OceObrat);
    {Value := NazivObrata(TekociObrat);}
end;

procedure TQR_PeriodRealizac.sqlPeriodRealCalcFields(DataSet: TDataSet);
begin
  if sqlPeriodRealKOLICINA.AsFloat<>0 then
    sqlPeriodReal['Cena'] := sqlPeriodRealZNESEK.AsFloat /
                             sqlPeriodRealKOLICINA.AsFloat
  else
    sqlPeriodReal['Cena'] := 0;

  sqlPeriodReal['Promet'] := sqlPeriodRealZNESEK.AsFloat - sqlPeriodRealPOPUST.AsFloat;

  sqlPeriodReal['Osnova'] := sqlPeriodRealPromet.AsFloat / (100 + sqlPeriodRealDAVEK_PROC.AsFloat) * 100;

  sqlPeriodReal['Davek'] := sqlPeriodRealPromet.AsFloat - sqlPeriodRealOsnova.AsFloat;

 { sqlPeriodReal['Osnova'] := sqlPeriodRealZNESEK.AsFloat / (100 + sqlPeriodRealDAVEK_PROC.AsFloat) * 100;

  sqlPeriodReal['Davek'] := sqlPeriodRealZNESEK.AsFloat - sqlPeriodRealOsnova.AsFloat; }
end;

procedure TQR_PeriodRealizac.QRLabel10Print(sender: TObject;
  var Value: String);
begin
  with dmObracun do
    Value := NazivKategorije(sqlPeriodRealKATEGORIJA_ID.AsInteger);
end;

end.
