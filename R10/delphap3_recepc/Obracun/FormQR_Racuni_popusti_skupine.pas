unit FormQR_Racuni_popusti_skupine;

interface

uses
  Windows, Variants, SysUtils, Messages, Classes, Graphics, Controls, StdCtrls, 
  ExtCtrls, Forms, Quickrpt, QRCtrls, Db, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, QRExport, QRPDFFilt;

type
  TQR_Racuni_popusti_skupine = class(TQuickRep)
    DetailBand1: TQRBand;
    PageFooterBand1: TQRBand;
    QRDateTime: TQRSysData;
    PageHeaderBand1: TQRBand;
    PageNumber: TQRSysData;
    Naslov: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel5: TQRLabel;
    QRShape1: TQRShape;
    QRLabel3: TQRLabel;
    QRBand1: TQRBand;
    QRShape2: TQRShape;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel9: TQRLabel;
    Naziv_obrate: TQRLabel;
    sqlRacuni_popusti: TFDQuery;
    QRLabel8: TQRLabel;
    DatumUraOd: TQRLabel;
    QRLabel13: TQRLabel;
    DatumUraDo: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel15: TQRLabel;
    QRGroup1: TQRGroup;
    QRDBText19: TQRDBText;
    QRDBText20: TQRDBText;
    QRDBText21: TQRDBText;
    QRDBText22: TQRDBText;
    QRDBText29: TQRDBText;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText11: TQRDBText;
    QRBand2: TQRBand;
    QRShape4: TQRShape;
    sqlRacuni_popustiSKUPINA_ID: TFloatField;
    sqlRacuni_popustiNAZIV_SKUPINE: TStringField;
    sqlRacuni_popustiPLACNIK_ID: TFloatField;
    sqlRacuni_popustiNAZIV_PLACIKA: TStringField;
    sqlRacuni_popustiZNESEK_RACUNA: TFloatField;
    sqlRacuni_popustiPOPUST_ID: TFloatField;
    sqlRacuni_popustiNAZIV_POPUST: TStringField;
    sqlRacuni_popustiPROC_POPUST: TFloatField;
    sqlRacuni_popustiVR_PROC_POPUST: TFloatField;
    sqlRacuni_popustiZNESEK_POPUST: TFloatField;
    sqlRacuni_popustiSkup_pop: TFloatField;
    QRExpr4: TQRExpr;
    QRExpr5: TQRExpr;
    QRExpr6: TQRExpr;
    QRExpr1: TQRExpr;
    QRExpr2: TQRExpr;
    QRExpr3: TQRExpr;
    QRPDFFilter1: TQRPDFFilter;
    QRExcelFilter1: TQRExcelFilter;
    procedure Naziv_obratePrint(sender: TObject; var Value: String);
    procedure sqlRacuni_popustiCalcFields(DataSet: TDataSet);
    procedure DatumUraOdPrint(sender: TObject; var Value: String);
    procedure DatumUraDoPrint(sender: TObject; var Value: String);
  private

  public

  end;

var
  QR_Racuni_popusti_skupine: TQR_Racuni_popusti_skupine;

  procedure TiskajRacuni_popusti_skupine;


implementation

uses
  DataObracun, Global_params, UnitKonvertSQL;


{$R *.DFM}

procedure TiskajRacuni_popusti_skupine;
begin
  with dmObracun,QR_Racuni_popusti_skupine do begin
    sqlRacuni_popusti.Close;
    sqlRacuni_popusti.SQL.Text := KonvertSQL.Prevedi_SQL(sqlRacuni_popusti.SQL.Text);
    sqlRacuni_popusti.ParamByName('Obr').AsInteger := TekociObrat;
    sqlRacuni_popusti.ParamByName('DatOd').AsDateTime := DatumOd;
    sqlRacuni_popusti.ParamByName('DatDo').AsDateTime := DatumDo;
    sqlRacuni_popusti.Open;

    if OutputBin_Izp_prm <> 0 then
      QR_Racuni_popusti_skupine.PrinterSettings.OutputBin :=  PodajOutputBin(OutputBin_Izp_prm);

    try
      Preview;

    except
      QRPrinter.Free;
      QRPrinter := nil;
    end;
  end;
end;

procedure TQR_Racuni_popusti_skupine.Naziv_obratePrint(sender: TObject;
  var Value: String);
begin
  with dmObracun do
    Value := NazivObrata(TekociObrat);
end;

procedure TQR_Racuni_popusti_skupine.sqlRacuni_popustiCalcFields(
  DataSet: TDataSet);
begin
  with dmObracun do begin

    sqlRacuni_popustiSkup_Pop.AsFloat := sqlRacuni_popustiVR_PROC_POPUST.AsFloat +
                                           sqlRacuni_popustiZNESEK_POPUST.AsFloat;
  end;
end;

procedure TQR_Racuni_popusti_skupine.DatumUraOdPrint(sender: TObject;
  var Value: String);
begin
  with dmObracun do
    Value := DateToStr(Int(DatumGlavaOd));
end;

procedure TQR_Racuni_popusti_skupine.DatumUraDoPrint(sender: TObject;
  var Value: String);
begin
  with dmObracun do
    Value := DateToStr(Int(DatumGlavaDo));
end;

end.
