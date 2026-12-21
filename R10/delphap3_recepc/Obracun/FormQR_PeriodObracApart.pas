{ QuickReport list template }

unit FormQR_PeriodObracApart;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, Qrctrls, quickrpt, DB, ExtCtrls, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, QRPDFFilt, QRExport;

type
  TQR_PeriodObrApart = class(TQuickRep)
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
    sqlPeriodRealKATEGORIJA_ID: TFloatField;
    sqlPeriodRealVRSTA_STORITVE: TFloatField;
    sqlPeriodRealSTORITEV_ID: TFloatField;
    sqlPeriodRealNAZIV: TStringField;
    sqlPeriodRealDAVEK_PROC: TFloatField;
    QRLabel13: TQRLabel;
    QRShape3: TQRShape;
    QRExcelFilter1: TQRExcelFilter;
    QRPDFFilter1: TQRPDFFilter;
    procedure Datum_odPrint(sender: TObject; var Value: String);
    procedure Datum_doPrint(sender: TObject; var Value: String);
    procedure Naziv_obratePrint(sender: TObject; var Value: String);
    procedure sqlPeriodRealCalcFields(DataSet: TDataSet);
    procedure QRLabel13Print(sender: TObject; var Value: String);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  QR_PeriodObrApart: TQR_PeriodObrApart;

  procedure TiskajPeriodniObracunApartmajev;

implementation

uses
  DataObracun, UnitKonvertSQL, StrFunc, AppGlob, Global_params, DataStor_Cenik, 
  DataSQL;

{$R *.DFM}

procedure TiskajPeriodniObracunApartmajev;
var
  Stavek : string;
begin
  with QR_PeriodObrApart,dmObracun do begin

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
      QR_PeriodObrApart.PrinterSettings.OutputBin :=  PodajOutputBin(OutputBin_Izp_prm);

    try
      Preview;

    except
      QRPrinter.Free;
      QRPrinter := nil;
    end;
  end;
end;

procedure TQR_PeriodObrApart.Datum_odPrint(sender: TObject;
  var Value: String);
begin
  with dmObracun do
    Value := DateToStr(DatumOd);
end;

procedure TQR_PeriodObrApart.Datum_doPrint(sender: TObject;
  var Value: String);
begin
  with dmObracun do
    Value := DateToStr(DatumDo);
end;

procedure TQR_PeriodObrApart.Naziv_obratePrint(sender: TObject;
  var Value: String);
begin
  with dmObracun do
    Value := NazivObrata(TekociObrat);
end;

procedure TQR_PeriodObrApart.sqlPeriodRealCalcFields(DataSet: TDataSet);
begin
  if sqlPeriodRealKOLICINA.AsFloat<>0 then
    sqlPeriodReal['Cena'] := sqlPeriodRealZNESEK.AsFloat /
                             sqlPeriodRealKOLICINA.AsFloat
  else
    sqlPeriodReal['Cena'] := 0;

  sqlPeriodReal['Osnova'] := sqlPeriodRealZNESEK.AsFloat / (100 + sqlPeriodRealDAVEK_PROC.AsFloat) * 100;

  sqlPeriodReal['Davek'] := sqlPeriodRealZNESEK.AsFloat - sqlPeriodRealOsnova.AsFloat;
end;

procedure TQR_PeriodObrApart.QRLabel13Print(sender: TObject;
  var Value: String);
begin
  with dmObracun do
    Value := NazivKategorije(sqlPeriodRealKATEGORIJA_ID.AsInteger);
end;

end.
