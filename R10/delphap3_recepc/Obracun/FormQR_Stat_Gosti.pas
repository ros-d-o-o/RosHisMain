unit FormQR_Stat_Gosti;

interface

uses Windows,Variants, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, Quickrpt, QRCtrls, Printers, QRExport, QRPDFFilt;

type
  TQR_Stat_gosti = class(TQuickRep)
    DetailBand1: TQRBand;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    SobaGosta: TQRDBText;
    QRDBText3: TQRDBText;
    PageFooterBand1: TQRBand;
    QRDateTime: TQRSysData;
    PageHeaderBand1: TQRBand;
    PageNumber: TQRSysData;
    Naslov: TQRLabel;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRShape1: TQRShape;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRLabel3: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRDBText7: TQRDBText;
    QRLabel9: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel14: TQRLabel;
    QRDBText14: TQRDBText;
    QRDBText15: TQRDBText;
    QRDBText16: TQRDBText;
    QRDBText17: TQRDBText;
    QRDBText18: TQRDBText;
    QRDBText19: TQRDBText;
    QRLabel15: TQRLabel;
    Naziv_obrate: TQRLabel;
    QRPDFFilter1: TQRPDFFilter;
    QRExcelFilter1: TQRExcelFilter;
    procedure QR_Stat_gostiBeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure Naziv_obratePrint(sender: TObject; var Value: String);
  private

  public

  end;

var
  QR_Stat_gosti: TQR_Stat_gosti;

  procedure TiskajStatistikoGostov;


implementation

uses FormStat_gosti, Global_params, DataObracun;

{$R *.DFM}

procedure TiskajStatistikoGostov;
begin
  with QR_Stat_gosti do begin

    if OutputBin_Izp_prm <> 0 then
      QR_Stat_gosti.PrinterSettings.OutputBin :=  PodajOutputBin(OutputBin_Izp_prm);

    try
      Preview;

    except
      QRPrinter.Free;
      QRPrinter := nil;
    end;
  end;
end;

procedure TQR_Stat_gosti.QR_Stat_gostiBeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
  if frmStat_gosti.rgPromet.ItemIndex = 0 then
    Sender.Page.Orientation := poPortrait
  else
    Sender.Page.Orientation := poLandscape;

  if frmStat_gosti.rgPromet.ItemIndex = 0 then
    QRShape1.Width := 718
  else
    QRShape1.Width := 1047;

  QRLabel9.Enabled := frmStat_gosti.rgPromet.ItemIndex = 1;
  QRLabel10.Enabled := frmStat_gosti.rgPromet.ItemIndex = 1;
  QRLabel11.Enabled := frmStat_gosti.rgPromet.ItemIndex = 1;
  QRLabel12.Enabled := frmStat_gosti.rgPromet.ItemIndex = 1;
  QRLabel13.Enabled := frmStat_gosti.rgPromet.ItemIndex = 1;
  QRLabel14.Enabled := frmStat_gosti.rgPromet.ItemIndex = 1;

  QRDBText14.Enabled := frmStat_gosti.rgPromet.ItemIndex = 1;
  QRDBText15.Enabled := frmStat_gosti.rgPromet.ItemIndex = 1;
  QRDBText16.Enabled := frmStat_gosti.rgPromet.ItemIndex = 1;
  QRDBText17.Enabled := frmStat_gosti.rgPromet.ItemIndex = 1;
  QRDBText18.Enabled := frmStat_gosti.rgPromet.ItemIndex = 1;
  QRDBText19.Enabled := frmStat_gosti.rgPromet.ItemIndex = 1;
end;

procedure TQR_Stat_gosti.Naziv_obratePrint(sender: TObject;
  var Value: String);
begin
  with dmObracun do
    if frmStat_gosti.rgObrat.ItemIndex = 0 then
      Value := NazivObrata(OceObrat)
    else
      Value := NazivObrata(TekociObrat);
end;

end.
