unit FormQR_ObracTT;

interface

uses Windows,Variants, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, Quickrpt, QRCtrls, QRExport, QRPDFFilt;

type
  TQR_ObracunTT = class(TQuickRep)
    QRBand1: TQRBand;
    QRLabel10: TQRLabel;
    DatumOd: TQRLabel;
    QRLabel13: TQRLabel;
    DatumDo: TQRLabel;
    Naslov: TQRLabel;
    QRLabel9: TQRLabel;
    Naziv_obrate: TQRLabel;
    QRLabel1: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    PageNumber: TQRSysData;
    QRShape1: TQRShape;
    QRBand2: TQRBand;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRBand5: TQRBand;
    QRExpr3: TQRExpr;
    QRExpr4: TQRExpr;
    QRLabel2: TQRLabel;
    QRBand4: TQRBand;
    QRDateTime: TQRSysData;
    QRLabel3: TQRLabel;
    QRExpr6: TQRExpr;
    QRPDFFilter1: TQRPDFFilter;
    QRExcelFilter1: TQRExcelFilter;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRLabel4: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel11: TQRLabel;
    QRShape2: TQRShape;
    QRShape3: TQRShape;
    QRShape4: TQRShape;
    QRDBText9: TQRDBText;
    QRShape5: TQRShape;
    QRShape6: TQRShape;
    QRLabel12: TQRLabel;
    QRShape7: TQRShape;
    QRExpr2: TQRExpr;
    QRExpr1: TQRExpr;
    QRShape8: TQRShape;
    QRDBText6: TQRDBText;
    QRLabel14: TQRLabel;
    QRGroup1: TQRGroup;
    QRBand3: TQRBand;
    QRShape9: TQRShape;
    QRShape10: TQRShape;
    QRExpr5: TQRExpr;
    QRExpr7: TQRExpr;
    QRExpr8: TQRExpr;
    QRExpr9: TQRExpr;
    QRExpr10: TQRExpr;
    QRDBText1: TQRDBText;
    procedure DatumOdPrint(sender: TObject; var Value: String);
    procedure DatumDoPrint(sender: TObject; var Value: String);
    procedure NaslovPrint(sender: TObject; var Value: string);
    procedure Naziv_obratePrint(sender: TObject; var Value: String);
  private

  public

  end;

var
  QR_ObracunTT: TQR_ObracunTT;

  procedure TiskajObracunTT;

implementation

uses FormKnjigaGostov, DataListe, Global_params;

{$R *.DFM}

procedure TiskajObracunTT;
begin
  with QR_ObracunTT do begin

    if OutputBin_Izp_prm <> 0 then
      QR_ObracunTT.PrinterSettings.OutputBin :=  PodajOutputBin(OutputBin_Izp_prm);

    try
      QR_ObracunTT.Preview;
      {QuickReport.Print;}

    except
      QR_ObracunTT.QRPrinter.Free;
      QR_ObracunTT.QRPrinter := nil;
    end;
  end;
end;



procedure TQR_ObracunTT.DatumOdPrint(sender: TObject; var Value: String);
begin
  with dmListe do
    Value := DateToStr(DatumOd);
end;

procedure TQR_ObracunTT.DatumDoPrint(sender: TObject; var Value: String);
begin
  with dmListe do
    Value := DateToStr(DatumDo);
end;

procedure TQR_ObracunTT.NaslovPrint(sender: TObject; var Value: string);
begin
  Value := 'POROÈILO O TURISTIÈNI TAKSI - Ajpes';

  if frmKnjigaGostov.rgTip_gostov.ItemIndex = 2 then
    Value := Value + ' / tuji'
  else if frmKnjigaGostov.rgTip_gostov.ItemIndex = 1 then
    Value := Value + ' / domaèi';
end;

procedure TQR_ObracunTT.Naziv_obratePrint(sender: TObject;
  var Value: String);
begin
  with dmListe do
    Value := NazivObrata(TekociObrat);
end;

end.
