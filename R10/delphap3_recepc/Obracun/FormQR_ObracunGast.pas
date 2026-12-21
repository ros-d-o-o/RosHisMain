unit FormQR_ObracunGast;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, StdCtrls, ExtCtrls, quickrpt, Qrctrls, Db, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, QRExport, QRPDFFilt;

type
  TQR_ObracunGast = class(TForm)
    PageHeader: TQRBand;
    PageNumber: TQRSysData;
    Naslov: TQRLabel;
    QRShape1: TQRShape;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel9: TQRLabel;
    Naziv_obrate: TQRLabel;
    QRLabel3: TQRLabel;
    Detail: TQRBand;
    Racun: TQRDBText;
    PageFooter: TQRBand;
    QRDateTime: TQRSysData;
    QuickReport: TQuickRep;
    QRLabel5: TQRLabel;
    QRDBText2: TQRDBText;
    QRLabel6: TQRLabel;
    QRBand2: TQRBand;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRLabel8: TQRLabel;
    QRLabel13: TQRLabel;
    sqlObracGast: TFDQuery;
    sqlObracGastOSEBA_ID: TFloatField;
    sqlObracGastVRSTA_STORITVE: TFloatField;
    sqlObracGastSTORITEV_ID: TFloatField;
    sqlObracGastKOL_PLAC: TFloatField;
    sqlObracGastVR_PLAC: TFloatField;
    sqlObracGastKOL_KORPLAC: TFloatField;
    sqlObracGastVR_KORPLAC: TFloatField;
    sqlObracGastKOL_KOR: TFloatField;
    sqlObracGastVR_KOR: TFloatField;
    sqlObracGastVALUTA_ID: TFloatField;
    QRDBText1: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    sqlObracGastNAZIV: TStringField;
    QRGroup1: TQRGroup;
    SkupStrM: TQRBand;
    QRDBText10: TQRDBText;
    QRExpr2: TQRExpr;
    QRExpr3: TQRExpr;
    QRExpr1: TQRExpr;
    QRExpr4: TQRExpr;
    QRExpr5: TQRExpr;
    QRExpr6: TQRExpr;
    QRShape2: TQRShape;
    QRExpr7: TQRExpr;
    QRExpr8: TQRExpr;
    QRExpr9: TQRExpr;
    QRExpr10: TQRExpr;
    QRExpr11: TQRExpr;
    QRExpr12: TQRExpr;
    QRLabel7: TQRLabel;
    DatumUraOd: TQRLabel;
    QRLabel10: TQRLabel;
    DatumUraDo: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel18: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel20: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel33: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel23: TQRLabel;
    QRLabel24: TQRLabel;
    sqlObracGastCena_plac: TFloatField;
    sqlObracGastCena_korplac: TFloatField;
    sqlObracGastCena_kor: TFloatField;
    sql_bruto: TFDQuery;
    sql_neto: TFDQuery;
    sql_B_MsSql: TFDQuery;
    sql_N_MsSql: TFDQuery;
    QRPDFFilter1: TQRPDFFilter;
    QRExcelFilter1: TQRExcelFilter;
    procedure Naziv_obratePrint(sender: TObject; var Value: string);
    procedure DatumUraOdPrint(sender: TObject; var Value: String);
    procedure DatumUraDoPrint(sender: TObject; var Value: String);
    procedure QRLabel11Print(sender: TObject; var Value: String);
    procedure QRLabel33Print(sender: TObject; var Value: String);
    procedure QRLabel22Print(sender: TObject; var Value: String);
    procedure QRLabel24Print(sender: TObject; var Value: String);
    procedure sqlObracGastCalcFields(DataSet: TDataSet);
    procedure NaslovPrint(sender: TObject; var Value: String);
  private
    { Private declarations }
    ID_oper : byte;
  public
    { Public declarations }
    procedure TiskajObracunGastro(ID : byte);
  end;

var
  QR_ObracunGast: TQR_ObracunGast;



implementation

uses
  DataObracun, Global_params, UnitKonvertSQL, AppGlob;

{$R *.DFM}

(*
select VRED.OSEBA_ID,VRED.VRSTA_STORITVE,VRED.STORITEV_ID, STORITEV.NAZIV,
       sum(decode(VRED.STATUS, 0, VRED.KOLICINA, 0)) as KOL_PLAC,
       sum(decode(VRED.STATUS, 0, VRED.VREDNOST, 0)) as VR_PLAC,
       sum(decode(VRED.STATUS, 1, VRED.KOLICINA, 0)) as KOL_KORPLAC,
       sum(decode(VRED.STATUS, 1, VRED.VREDNOST, 0)) as VR_KORPLAC,
       sum(decode(VRED.STATUS, 2, VRED.KOLICINA, 0)) as KOL_KOR,
       sum(decode(VRED.STATUS, 2, VRED.VREDNOST, 0)) as VR_KOR,
       VRED.VALUTA_ID
from (
select PRIJAVA_ID, VRSTA_STORITVE,STORITEV_ID,
       decode(sign(DAT_ZAC - to_date(:DatumOd)),-1, 0,
                decode(nvl(RACUN_ID_PLACILO,0),0, 2,
                          decode(sign(DAT_PLACILO-to_date(:DanOd)),-1, 2,
                                decode(sign(to_date(:DanDo)-DAT_PLACILO),-1, 2, 1) ) ) ) as STATUS,
       KOLICINA, (KOLICINA*decode(CENA_SIT,0,CENA_VLT,CENA_SIT)) as VREDNOST,
       decode(CENA_SIT,0,VALUTA_ID,705) as VALUTA_ID,
       DAT_ZAC,DAT_KON, RACUN_ID_PLACILO,DAT_PLACILO,OSEBA_ID,POGODBA_ID, OBLIKA_STORITVE
from PREMESTITEV
where OBRAT_ID = :Obrat
  and PRIJAVLJEN<>'S'
  and ( (VRSTA_STORITVE = 8) OR
        ((VRSTA_STORITVE = 7) and (STORITEV_ID < 1000))
       )
  and ( (DAT_ZAC >= :DatumOd AND DAT_ZAC <= :DatumDo)
        OR
        (DAT_PLACILO >= :DanOd AND DAT_PLACILO <= :DanDo)
       )
) VRED, STORITEV
where VRED.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE
  AND VRED.STORITEV_ID = STORITEV.STORITEV_ID
group by VRED.OSEBA_ID,VRED.VRSTA_STORITVE,VRED.STORITEV_ID,STORITEV.NAZIV,VRED.VALUTA_ID
order by VRED.OSEBA_ID,VRED.VRSTA_STORITVE,VRED.STORITEV_ID
*)

procedure TQR_ObracunGast.TiskajObracunGastro(ID : byte);
begin
  ID_oper := ID;
  if OutputBin_Izp_prm <> 0 then
    QuickReport.PrinterSettings.OutputBin :=  PodajOutputBin(OutputBin_Izp_prm);

  with dmObracun do begin
    sqlObracGast.Close;
    if MsSql then begin
      if ID_oper=1 then
        sqlObracGast.SQL.Text := sql_N_MsSql.SQL.Text
      else
        sqlObracGast.SQL.Text := sql_B_MsSql.SQL.Text;
    end
    else begin
      if ID_oper=1 then
        sqlObracGast.SQL.Text := sql_neto.SQL.Text
      else
        sqlObracGast.SQL.Text := sql_bruto.SQL.Text;
    end;

    sqlObracGast.ParamByName('Obrat').AsInteger := TekociObrat;
    sqlObracGast.ParamByName('VValuta').AsInteger := VodilnaValuta_prm;
    sqlObracGast.ParamByName('DatumOd').AsString := FormatDateTime('dd.mm.yyyy hh:nn:ss',DatumOd);
    sqlObracGast.ParamByName('DatumDo').AsString:= FormatDateTime('dd.mm.yyyy hh:nn:ss',DatumDo);
    sqlObracGast.ParamByName('DanOd').AsString := FormatDateTime('dd.mm.yyyy',DatumGlavaOd);
    sqlObracGast.ParamByName('DanDo').AsString:= FormatDateTime('dd.mm.yyyy',DatumGlavaDo);
{    sqlObracGast.ParamByName('DatumOd').AsDateTime := DatumOd;
    sqlObracGast.ParamByName('DatumDo').AsDateTime:= DatumDo;
    sqlObracGast.ParamByName('DanOd').AsDateTime := DatumGlavaOd;
    sqlObracGast.ParamByName('DanDo').AsDateTime:= DatumGlavaDo;}

    sqlObracGast.Open;
  end;

  try
    QuickReport.Preview;
    {QuickReport.Print;}

  except
    QuickReport.QRPrinter.Free;
    QuickReport.QRPrinter := nil;
  end;
end;

procedure TQR_ObracunGast.Naziv_obratePrint(sender: TObject;
  var Value: string);
begin
  with dmObracun do
    Value := NazivObrata(TekociObrat);
end;

procedure TQR_ObracunGast.DatumUraOdPrint(sender: TObject;
  var Value: String);
begin
  with dmObracun do
    Value := DateTimeToStr(Int(DatumGlavaOd));
end;

procedure TQR_ObracunGast.DatumUraDoPrint(sender: TObject;
  var Value: String);
begin
  with dmObracun do
    Value := DateTimeToStr(Int(DatumGlavaDo));
end;

procedure TQR_ObracunGast.QRLabel11Print(sender: TObject;
  var Value: String);
begin
  Value := NazivObrata(sqlObracGastOSEBA_ID.AsInteger);
end;

procedure TQR_ObracunGast.QRLabel33Print(sender: TObject;
  var Value: String);
begin
  Value := FormatFloat('##,###,##0.00', QRExpr8.Value.dblResult + QRExpr10.Value.dblResult);
end;

procedure TQR_ObracunGast.QRLabel22Print(sender: TObject;
  var Value: String);
begin
  Value := FormatFloat('##,###,##0.00', QRExpr12.Value.dblResult);
end;

procedure TQR_ObracunGast.QRLabel24Print(sender: TObject;
  var Value: String);
begin
  Value := FormatFloat('##,###,##0.00', QRExpr10.Value.dblResult + QRExpr12.Value.dblResult);
end;

procedure TQR_ObracunGast.sqlObracGastCalcFields(DataSet: TDataSet);
begin
  if sqlObracGastKOL_PLAC.AsFloat<>0 then
    sqlObracGast['Cena_plac'] := sqlObracGastVR_PLAC.AsFloat /
                                 sqlObracGastKOL_PLAC.AsFloat
  else
    sqlObracGast['Cena_plac'] := 0;

  if sqlObracGastKOL_KOR.AsFloat<>0 then
    sqlObracGast['Cena_kor'] := sqlObracGastVR_KOR.AsFloat /
                                sqlObracGastKOL_KOR.AsFloat
  else
    sqlObracGast['Cena_kor'] := 0;

  if sqlObracGastKOL_KORPLAC.AsFloat<>0 then
    sqlObracGast['Cena_korplac'] := sqlObracGastVR_KORPLAC.AsFloat /
                                    sqlObracGastKOL_KORPLAC.AsFloat
  else
    sqlObracGast['Cena_korplac'] := 0;
end;

procedure TQR_ObracunGast.NaslovPrint(sender: TObject; var Value: String);
begin
  if ID_oper=1 then
    Value := 'NETO '+Value
  else
    Value := 'BRUTO '+Value;
end;

end.
