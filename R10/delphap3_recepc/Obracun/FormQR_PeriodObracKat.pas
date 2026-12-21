{ QuickReport list template }

unit FormQR_PeriodObracKat;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, Qrctrls, quickrpt, DB, ExtCtrls, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, QRExport, QRPDFFilt;

type
  TQR_PeriodObrKat = class(TQuickRep)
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
    SkupajObrat: TQRBand;
    QRLabel7: TQRLabel;
    sqlPeriodRealKOLICINA: TFloatField;
    sqlPeriodRealZNESEK: TFloatField;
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
    SkupajKat: TQRBand;
    QRLabel11: TQRLabel;
    QRExpr1: TQRExpr;
    QRExpr7: TQRExpr;
    QRExpr8: TQRExpr;
    sqlPeriodRealKATEGORIJA_ID: TFloatField;
    sqlPeriodRealVRSTA_STORITVE: TFloatField;
    sqlPeriodRealSTORITEV_ID: TFloatField;
    sqlPeriodRealNAZIV: TStringField;
    sqlPeriodRealDAVEK_PROC: TFloatField;
    QRLabel13: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel15: TQRLabel;
    ZacetSaldo: TQRLabel;
    QRLabel18: TQRLabel;
    KoncSaldo: TQRLabel;
    QRShape3: TQRShape;
    QRPDFFilter1: TQRPDFFilter;
    QRExcelFilter1: TQRExcelFilter;
    procedure Datum_odPrint(sender: TObject; var Value: String);
    procedure Datum_doPrint(sender: TObject; var Value: String);
    procedure Naziv_obratePrint(sender: TObject; var Value: String);
    procedure sqlPeriodRealCalcFields(DataSet: TDataSet);
    procedure QRLabel14Print(sender: TObject; var Value: String);
    procedure QRLabel13Print(sender: TObject; var Value: String);
    procedure SkupajObratBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
  private
    { Private declarations }
    OdObrata,DoObrata : LongInt;
    ZacetniSaldo,KoncniSaldo,
    ZacetniDolg,KoncniDolg,
    ZacetniProc,KoncniProc : double;
    DatumOd_MinusEna : TDateTime;
  public
    { Public declarations }
  end;

var
  QR_PeriodObrKat: TQR_PeriodObrKat;

  procedure TiskajPeriodniObracunKategorij;

implementation

uses
  DataObracun, UnitKonvertSQL, StrFunc, AppGlob, Global_params, DataStor_Cenik, 
  DataSQL;

{$R *.DFM}

procedure TiskajPeriodniObracunKategorij;
var
  Stavek : string;
begin
  with QR_PeriodObrKat,dmObracun do begin
    ZacetniSaldo := 0;
    KoncniSaldo := 0;
    ZacetniDolg := 0;
    KoncniDolg := 0;
    ZacetniProc := 0;
    KoncniProc := 0;

    try
      DatumOd_MinusEna := DatumOd;

      dmSQL.Query('select OBRACUN.DATUM from OBRACUN '+
                  'where OBRACUN.DATUM_URA_DO = (select OBRACUN.DATUM_URA_OD '+
                                                'from OBRACUN '+
                                                'where OBRACUN.DATUM = '+FormatSQLDate(DatumOd)+')', 'dbRecepc');
      if (not dmSQL.Prazno) then
        DatumOd_MinusEna := dmSQL.SQL.FieldByName('DATUM').AsDateTime;


      dmSQL.Query('select ZACETNI_SALDO from OBRACUN'+
                  ' where OBRAT_ID='+IntToStr(TekociObrat)+
                    ' and DATUM='+FormatSQLDate(DatumOd), 'dbRecepc');
      if (not dmSQL.Prazno) then
        ZacetniSaldo := dmSQL.SQL.FieldByName('ZACETNI_SALDO').AsFloat;

      dmSQL.Query('select KONCNI_SALDO from OBRACUN'+
                  ' where OBRAT_ID='+IntToStr(TekociObrat)+
                    ' and DATUM='+FormatSQLDate(DatumDo), 'dbRecepc');
      if (not dmSQL.Prazno) then
        KoncniSaldo := dmSQL.SQL.FieldByName('KONCNI_SALDO').AsFloat;


      dmSQL.Query('select sum(dolg) as DOLG from sint_prijave'+
                  ' where OBRAT_ID='+IntToStr(TekociObrat)+
                    ' and DATUM='+FormatSQLDate(DatumOd_MinusEna), 'dbRecepc');
      if (not dmSQL.Prazno) then
        ZacetniDolg := dmSQL.SQL.FieldByName('DOLG').AsFloat;

      dmSQL.Query('select sum(dolg) as DOLG from sint_prijave'+
                  ' where OBRAT_ID='+IntToStr(TekociObrat)+
                    ' and DATUM='+FormatSQLDate(DatumDo), 'dbRecepc');
      if (not dmSQL.Prazno) then
        KoncniDolg := dmSQL.SQL.FieldByName('DOLG').AsFloat;


      if ZacetniSaldo <> 0 then
        ZacetniProc := ZacetniDolg * 100 / ZacetniSaldo;

      if KoncniSaldo <> 0 then
        KoncniProc := KoncniDolg * 100 / KoncniSaldo;
    except
    end;


    Prevedi_SQL(sqlPeriodReal);

    sqlPeriodReal.Close;
    sqlPeriodReal.ParamByName('OBRAT').AsInteger := TekociObrat;
    sqlPeriodReal.ParamByName('DATUMOD').AsDateTime := DatumOd;
    sqlPeriodReal.ParamByName('DATUMDO').AsDateTime:= DatumDo;
    sqlPeriodReal.ParamByName('KATOD').AsInteger := KategorijaOd;
    sqlPeriodReal.ParamByName('KATDO').AsInteger := KategorijaDo;
    sqlPeriodReal.Prepare;
    sqlPeriodReal.Open;

    if OutputBin_Izp_prm <> 0 then
      QR_PeriodObrKat.PrinterSettings.OutputBin :=  PodajOutputBin(OutputBin_Izp_prm);

    try
      Preview;

    except
      QRPrinter.Free;
      QRPrinter := nil;
    end;
  end;
end;

procedure TQR_PeriodObrKat.Datum_odPrint(sender: TObject;
  var Value: String);
begin
  with dmObracun do
    Value := DateToStr(DatumOd);
end;

procedure TQR_PeriodObrKat.Datum_doPrint(sender: TObject;
  var Value: String);
begin
  with dmObracun do
    Value := DateToStr(DatumDo);
end;

procedure TQR_PeriodObrKat.Naziv_obratePrint(sender: TObject;
  var Value: String);
begin
  with dmObracun do
    Value := NazivObrata(TekociObrat);
end;

procedure TQR_PeriodObrKat.sqlPeriodRealCalcFields(DataSet: TDataSet);
begin
  if sqlPeriodRealKOLICINA.AsFloat<>0 then
    sqlPeriodReal['Cena'] := sqlPeriodRealZNESEK.AsFloat /
                             sqlPeriodRealKOLICINA.AsFloat
  else
    sqlPeriodReal['Cena'] := 0;

  sqlPeriodReal['Osnova'] := sqlPeriodRealZNESEK.AsFloat / (100 + sqlPeriodRealDAVEK_PROC.AsFloat) * 100;

  sqlPeriodReal['Davek'] := sqlPeriodRealZNESEK.AsFloat - sqlPeriodRealOsnova.AsFloat;
end;

procedure TQR_PeriodObrKat.QRLabel14Print(sender: TObject;
  var Value: String);
begin
  Value := NazivVrsteStoritve(sqlPeriodRealVRSTA_STORITVE.AsInteger);
end;

procedure TQR_PeriodObrKat.QRLabel13Print(sender: TObject;
  var Value: String);
begin
  with dmObracun do
    Value := NazivKategorije(sqlPeriodRealKATEGORIJA_ID.AsInteger);
end;

procedure TQR_PeriodObrKat.SkupajObratBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
var
  ZacetniSaldoKat,KoncniSaldoKat,
  ZacetniDolgKat,KoncniDolgKat : double;
begin
  ZacetniSaldoKat := 0;
  KoncniSaldoKat := 0;
  ZacetniDolgKat := 0;
  KoncniDolgKat := 0;

  with dmObracun do
    try
      dmSQL.Query('select sum(sint_prijave.dolg) as DOLG '+
                  'from sint_prijave, prostor, tip_prostor '+
                  'where sint_prijave.PROSTOR_ID = prostor.PROSTOR_ID '+
                   ' and sint_prijave.OBRAT_ID = prostor.OBRAT_ID '+
                   ' and prostor.TIP_PROSTOR_ID = tip_prostor.TIP_PROSTOR_ID '+
                   ' and prostor.VRSTA_PROSTORA = tip_prostor.VRSTA_PROSTORA '+
                   ' and tip_prostor.KATEGORIJA_ID='+IntToStr(sqlPeriodRealKATEGORIJA_ID.AsInteger)+
                   ' and sint_prijave.OBRAT_ID='+IntToStr(TekociObrat)+
                   ' and sint_prijave.DATUM='+FormatSQLDate(DatumOd_MinusEna), 'dbRecepc');
      if (not dmSQL.Prazno) then
        ZacetniDolgKat := dmSQL.SQL.FieldByName('DOLG').AsFloat;

      dmSQL.Query('select sum(sint_prijave.dolg) as DOLG '+
                  'from sint_prijave, prostor, tip_prostor '+
                  'where sint_prijave.PROSTOR_ID = prostor.PROSTOR_ID '+
                   ' and sint_prijave.OBRAT_ID = prostor.OBRAT_ID '+
                   ' and prostor.TIP_PROSTOR_ID = tip_prostor.TIP_PROSTOR_ID '+
                   ' and prostor.VRSTA_PROSTORA = tip_prostor.VRSTA_PROSTORA '+
                   ' and tip_prostor.KATEGORIJA_ID='+IntToStr(sqlPeriodRealKATEGORIJA_ID.AsInteger)+
                   ' and sint_prijave.OBRAT_ID='+IntToStr(TekociObrat)+
                   ' and sint_prijave.DATUM='+FormatSQLDate(DatumDo), 'dbRecepc');
      if (not dmSQL.Prazno) then
        KoncniDolgKat := dmSQL.SQL.FieldByName('DOLG').AsFloat;


      if ZacetniProc <> 0 then
        ZacetniSaldoKat :=  ZacetniDolgKat * 100 / ZacetniProc;

      if KoncniProc <> 0 then
        KoncniSaldoKat :=  KoncniDolgKat * 100 / KoncniProc;

    except
    end;

  ZacetSaldo.Caption := FormatFloat('##,###,##0.00', ZacetniSaldoKat);
  KoncSaldo.Caption := FormatFloat('##,###,##0.00', KoncniSaldoKat);

end;

end.
