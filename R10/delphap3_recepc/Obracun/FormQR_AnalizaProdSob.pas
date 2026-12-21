unit FormQR_AnalizaProdSob;

interface

uses
  Windows, Variants, SysUtils, Messages, Classes, Graphics, Controls, StdCtrls, 
  ExtCtrls, Forms, Quickrpt, QRCtrls, Db, DBCGrids, Mask, DBCtrls, ComCtrls,
  QRExport, QRPDFFilt;


type
  TQR_AnalizaProdSob = class(TQuickRep)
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
    GroupDatum: TQRGroup;
    QRDBText11: TQRDBText;
    QRDBText2: TQRDBText;
    QRLabel9: TQRLabel;
    QRLabel1: TQRLabel;
    QRLabel11: TQRLabel;
    QRDBText7: TQRDBText;
    QRBand2: TQRBand;
    QRExpr8: TQRExpr;
    QRLabel15: TQRLabel;
    QRShape2: TQRShape;
    QRShape3: TQRShape;
    QRLabel10: TQRLabel;
    Naziv_obrate: TQRLabel;
    QRLabel5: TQRLabel;
    QRDBText8: TQRDBText;
    QRLabel3: TQRLabel;
    QRLabel6: TQRLabel;
    QRDBText4: TQRDBText;
    QRDBText9: TQRDBText;
    QRExpr1: TQRExpr;
    QRExpr5: TQRExpr;
    QRExpr7: TQRExpr;
    QRExpr9: TQRExpr;
    QRExpr10: TQRExpr;
    QRBand1: TQRBand;
    QRLabel7: TQRLabel;
    QRLabel12: TQRLabel;
    QRExpr3: TQRExpr;
    QRExpr4: TQRExpr;
    QRExpr6: TQRExpr;
    QRExpr11: TQRExpr;
    QRExpr12: TQRExpr;
    QRLabel14: TQRLabel;
    QRPDFFilter1: TQRPDFFilter;
    QRExcelFilter1: TQRExcelFilter;
    procedure DatumOdPrint(sender: TObject; var Value: String);
    procedure DatumDoPrint(sender: TObject; var Value: String);
    procedure Naziv_obratePrint(sender: TObject; var Value: String);
    procedure QRBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
  private
    ID_oper : byte;
  public

  end;

var
  QR_AnalizaProdSob: TQR_AnalizaProdSob;

  procedure TiskajAnalizoProdSob;


implementation

uses
  DataObracun, Global_params, UnitPrevod, FormAnalizaProdSob;


{$R *.DFM}

procedure TiskajAnalizoProdSob;
begin
  with QR_AnalizaProdSob,dmObracun,frmAnalizaProdSob do begin

    GroupDatum.Enabled := cbDnevi.Checked AND cbSobe.Checked;
    QRBand2.Enabled := cbDnevi.Checked AND cbSobe.Checked;

    QRDBText7.Enabled := cbDnevi.Checked AND (not cbSobe.Checked);
    QRLabel9.Enabled := cbDnevi.Checked AND (not cbSobe.Checked);
    QRDBText8.Enabled := cbSobe.Checked;
    QRLabel2.Enabled := cbSobe.Checked;
    QRDBText5.Enabled := cbDnevi.Checked;
    QRLabel1.Enabled := cbDnevi.Checked;


    if OutputBin_Izp_prm <> 0 then
      QR_AnalizaProdSob.PrinterSettings.OutputBin :=  PodajOutputBin(OutputBin_Izp_prm);

    try
      Preview;

    except
      QRPrinter.Free;
      QRPrinter := nil;
    end;
  end;
end;

procedure TQR_AnalizaProdSob.DatumOdPrint(sender: TObject;
  var Value: String);
begin
  with dmObracun do
    Value := DateToStr(DatumOd);
end;

procedure TQR_AnalizaProdSob.DatumDoPrint(sender: TObject;
  var Value: String);
begin
  with dmObracun do
    Value := DateToStr(DatumDo);
end;

procedure TQR_AnalizaProdSob.Naziv_obratePrint(sender: TObject;
  var Value: String);
begin
  with dmObracun do
    Value := NazivObrata(TekociObrat);
end;

procedure TQR_AnalizaProdSob.QRBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  QRLabel12.Caption := frmAnalizaProdSob.ZasedS.Text;
end;

end.
