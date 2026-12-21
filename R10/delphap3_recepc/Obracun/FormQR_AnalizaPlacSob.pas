unit FormQR_AnalizaPlacSob;

interface

uses
  Windows, Variants, SysUtils, Messages, Classes, Graphics, Controls, StdCtrls, 
  ExtCtrls, Forms, Quickrpt, QRCtrls, Db, DBCGrids, Mask, DBCtrls, ComCtrls,
  QRExport, QRPDFFilt;


type
  TQR_AnalizaPlacSob = class(TQuickRep)
    DetailBand1: TQRBand;
    PageFooterBand1: TQRBand;
    QRDateTime: TQRSysData;
    PageHeaderBand1: TQRBand;
    PageNumber: TQRSysData;
    Naslov: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel4: TQRLabel;
    QRShape1: TQRShape;
    QRLabel8: TQRLabel;
    DatumOd: TQRLabel;
    QRLabel13: TQRLabel;
    DatumDo: TQRLabel;
    QRDBText3: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    GroupSoba: TQRGroup;
    QRBand1: TQRBand;
    QRDBText11: TQRDBText;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRLabel1: TQRLabel;
    QRLabel11: TQRLabel;
    QRBand2: TQRBand;
    QRLabel15: TQRLabel;
    QRLabel3: TQRLabel;
    QRShape2: TQRShape;
    QRDBText10: TQRDBText;
    QRShape3: TQRShape;
    QRLabel10: TQRLabel;
    Naziv_obrate: TQRLabel;
    QRLabel5: TQRLabel;
    QRDBText8: TQRDBText;
    QRExpr1: TQRExpr;
    QRExpr4: TQRExpr;
    QRLabel6: TQRLabel;
    QRDBText4: TQRDBText;
    QRDBText7: TQRDBText;
    QRLabel7: TQRLabel;
    QRLabel9: TQRLabel;
    QRDBText9: TQRDBText;
    QRDBText12: TQRDBText;
    QRLabel12: TQRLabel;
    QRPDFFilter1: TQRPDFFilter;
    QRExcelFilter1: TQRExcelFilter;
    procedure DatumOdPrint(sender: TObject; var Value: String);
    procedure DatumDoPrint(sender: TObject; var Value: String);
    procedure Naziv_obratePrint(sender: TObject; var Value: String);
  private
    ID_oper : byte;
  public

  end;

var
  QR_AnalizaPlacSob: TQR_AnalizaPlacSob;

  procedure TiskajAnalizoPlacSob;


implementation

uses
  DataObracun, Global_params, FormAnalizaSob, FormPlacAnalizaSob;


{$R *.DFM}

procedure TiskajAnalizoPlacSob;
begin
  with QR_AnalizaPlacSob,dmObracun,frmPlacAnalizaSob do begin

    if OutputBin_Izp_prm <> 0 then
      QR_AnalizaPlacSob.PrinterSettings.OutputBin :=  PodajOutputBin(OutputBin_Izp_prm);

    try
      Preview;

    except
      QRPrinter.Free;
      QRPrinter := nil;
    end;
  end;
end;

procedure TQR_AnalizaPlacSob.DatumOdPrint(sender: TObject;
  var Value: String);
begin
  with dmObracun do
    Value := DateToStr(DatumOd);
end;

procedure TQR_AnalizaPlacSob.DatumDoPrint(sender: TObject;
  var Value: String);
begin
  with dmObracun do
    Value := DateToStr(DatumDo);
end;

procedure TQR_AnalizaPlacSob.Naziv_obratePrint(sender: TObject;
  var Value: String);
begin
  with dmObracun do
    Value := NazivObrata(TekociObrat);
end;

end.
