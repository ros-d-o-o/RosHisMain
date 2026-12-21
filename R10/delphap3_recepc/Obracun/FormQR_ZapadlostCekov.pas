unit FormQR_ZapadlostCekov;

interface

uses
  Windows, Variants, SysUtils, Messages, Classes, Graphics, Controls, StdCtrls, 
  ExtCtrls, Forms, Quickrpt, QRCtrls, Db, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, QRExport, QRPDFFilt;

type
  TQR_ZapadlostCekov = class(TQuickRep)
    DetailBand1: TQRBand;
    QRDBText2: TQRDBText;
    SobaGosta: TQRDBText;
    PageFooterBand1: TQRBand;
    QRDateTime: TQRSysData;
    PageHeaderBand1: TQRBand;
    PageNumber: TQRSysData;
    Naslov: TQRLabel;
    QRDBText1: TQRDBText;
    QRBand1: TQRBand;
    QRShape2: TQRShape;
    QRExpr2: TQRExpr;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRLabel9: TQRLabel;
    Naziv_obrate: TQRLabel;
    sqlCeki: TFDQuery;
    sqlCekiPARTNER_ID: TFloatField;
    sqlCekiNAZIV: TStringField;
    sqlCekiDOKUMENT_ID: TStringField;
    sqlCekiRACUN_ID: TFloatField;
    sqlCekiRACUN_ZAP: TFloatField;
    sqlCekiSTEVILKA: TStringField;
    sqlCekiIME_GOSTA: TStringField;
    sqlCekiZNESEK: TFloatField;
    sqlCekiDATUM_PLAC: TDateTimeField;
    sqlCekiDATUM_UPDATE: TDateTimeField;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRGroup1: TQRGroup;
    QRDBText4: TQRDBText;
    QRBand2: TQRBand;
    QRExpr1: TQRExpr;
    sqlCekiOpis_zapored: TStringField;
    QRLabel8: TQRLabel;
    QRExpr3: TQRExpr;
    QRLabel10: TQRLabel;
    QRExpr4: TQRExpr;
    sqlCekiNAS_ULICA: TStringField;
    sqlCekiPOSTA_ID: TStringField;
    sqlCekiNAZIVPOSTA: TStringField;
    sqlCekiPosta: TStringField;
    QRLabel11: TQRLabel;
    QRShape3: TQRShape;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRDBText3: TQRDBText;
    QRDBText10: TQRDBText;
    QRLabel14: TQRLabel;
    DatumOd: TQRLabel;
    QRLabel15: TQRLabel;
    DatumDo: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel18: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel1: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel3: TQRLabel;
    QRShape1: TQRShape;
    QRLabel20: TQRLabel;
    QRPDFFilter1: TQRPDFFilter;
    QRExcelFilter1: TQRExcelFilter;
    procedure Naziv_obratePrint(sender: TObject; var Value: String);
    procedure sqlCekiCalcFields(DataSet: TDataSet);
    procedure QR_ZapadlostCekovBeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure DatumOdPrint(sender: TObject; var Value: String);
    procedure DatumDoPrint(sender: TObject; var Value: String);
  private

  public

  end;

var
  QR_ZapadlostCekov: TQR_ZapadlostCekov;

  procedure TiskajZapadlostCekov;


implementation

uses
  DataObracun, Global_params;


{$R *.DFM}

procedure TiskajZapadlostCekov;
begin
  with QR_ZapadlostCekov,dmObracun do begin
    sqlCeki.Close;
    sqlCeki.ParamByName('Tip').AsInteger := PlaciloCek_prm;
    sqlCeki.ParamByName('OdDat').AsDateTime := Int(DatumOd);
    sqlCeki.ParamByName('DoDat').AsDateTime:= Int(DatumDo);
    sqlCeki.Open;

    if OutputBin_Izp_prm <> 0 then
      QR_ZapadlostCekov.PrinterSettings.OutputBin :=  PodajOutputBin(OutputBin_Izp_prm);

    try
      Preview;

    except
      QRPrinter.Free;
      QRPrinter := nil;
    end;
  end;
end;

procedure TQR_ZapadlostCekov.Naziv_obratePrint(sender: TObject;
  var Value: String);
begin
  with dmObracun do
    Value := NazivObrata(TekociObrat);
end;

procedure TQR_ZapadlostCekov.sqlCekiCalcFields(DataSet: TDataSet);
begin
  case sqlCekiRACUN_ZAP.AsInteger of
    0 :  sqlCeki['Opis_zapored'] := Koncni_str
    else sqlCeki['Opis_zapored'] := IntToStr(sqlCeki['RACUN_ZAP']) + Vmesni_str;
  end;

  sqlCeki['Posta'] := Trim(sqlCekiPOSTA_ID.AsString + ' ' + sqlCekiNAZIVPOSTA.AsString);

end;

procedure TQR_ZapadlostCekov.QR_ZapadlostCekovBeforePrint(
  Sender: TCustomQuickRep; var PrintReport: Boolean);
begin
  if Dokument_id_prm then begin
    QRDBText8.Enabled := true;
    QRLabel2.Enabled := true;

    QRDBText8.Left := 54;

    QRLabel2.Enabled := false;
    QRDBText1.Enabled := false;
    QRDBText7.Enabled := false;
  end
  else begin
    QRDBText8.Enabled := false;
    QRLabel2.Enabled := false;
  end;
end;

procedure TQR_ZapadlostCekov.DatumOdPrint(sender: TObject;
  var Value: String);
begin
  with dmObracun do
    Value := DateToStr(DatumOd);
end;

procedure TQR_ZapadlostCekov.DatumDoPrint(sender: TObject;
  var Value: String);
begin
  with dmObracun do
    Value := DateToStr(DatumDo);
end;

end.
