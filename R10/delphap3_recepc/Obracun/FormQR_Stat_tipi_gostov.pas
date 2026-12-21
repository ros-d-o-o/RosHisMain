unit FormQR_Stat_tipi_gostov;

interface

uses Windows,Variants, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, Quickrpt, QRCtrls, QRExport, QRPDFFilt;

type
  TQR_Stat_tipi_gostov = class(TQuickRep)
    DetailBand1: TQRBand;
    QRDBText2: TQRDBText;
    PageFooterBand1: TQRBand;
    QRDateTime: TQRSysData;
    PageHeaderBand1: TQRBand;
    PageNumber: TQRSysData;
    Naslov: TQRLabel;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel4: TQRLabel;
    QRShape1: TQRShape;
    QRLabel8: TQRLabel;
    DatumOd: TQRLabel;
    QRLabel13: TQRLabel;
    DatumDo: TQRLabel;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    GroupPartner: TQRGroup;
    SkupPartner: TQRBand;
    K_Gostov: TQRExpr;
    QRBand1: TQRBand;
    QRLabel7: TQRLabel;
    QRDBText1: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText10: TQRDBText;
    QRExpr1: TQRExpr;
    QRExpr2: TQRExpr;
    QRExpr3: TQRExpr;
    QRExpr4: TQRExpr;
    QRExpr5: TQRExpr;
    QRExpr6: TQRExpr;
    QRExpr7: TQRExpr;
    QRExpr8: TQRExpr;
    QRExpr9: TQRExpr;
    QRExpr10: TQRExpr;
    QRExpr11: TQRExpr;
    QRDBText11: TQRDBText;
    QRLabel9: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel16: TQRLabel;
    QRShape2: TQRShape;
    QRLabel17: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel18: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel20: TQRLabel;
    QRDBText12: TQRDBText;
    QRLabel21: TQRLabel;
    QRLabel22: TQRLabel;
    GrupKat: TQRGroup;
    QRDBText13: TQRDBText;
    SkupKat: TQRBand;
    QRExpr12: TQRExpr;
    QRExpr13: TQRExpr;
    QRLabel23: TQRLabel;
    QRExpr14: TQRExpr;
    QRExpr15: TQRExpr;
    QRLabel24: TQRLabel;
    QRExpr16: TQRExpr;
    QRExpr17: TQRExpr;
    QRLabel25: TQRLabel;
    QRLabel27: TQRLabel;
    QRPDFFilter1: TQRPDFFilter;
    QRExcelFilter1: TQRExcelFilter;
    procedure DatumOdPrint(sender: TObject; var Value: String);
    procedure DatumDoPrint(sender: TObject; var Value: String);
    procedure SkupPartnerBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QRBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure SkupKatBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
  private

  public

  end;

var
  QR_Stat_tipi_gostov: TQR_Stat_tipi_gostov;

  procedure TiskajStatistikoTipovGostov(ID : byte);


implementation

uses DataObracun, FormStat_tipi_gostov, Global_params, UnitPrevod;


{$R *.DFM}

procedure TiskajStatistikoTipovGostov(ID : byte);
begin
  with QR_Stat_tipi_gostov do begin

    SkupPartner.Enabled := frmStat_tipi_gostov.cbVsiObrati.Checked;

    GrupKat.Enabled := frmStat_tipi_gostov.cbKat.Checked;
    SkupKat.Enabled := frmStat_tipi_gostov.cbKat.Checked;

    case ID of
      1 : begin
            Naslov.Caption := PrevedenTekst('STATISTIKA PO TIPIH GOSTOV');
            QRLabel2.Caption := PrevedenTekst('Tip gosta');
          end;
      2 : begin
            Naslov.Caption := PrevedenTekst('STATISTIKA PO TIPIH PROGRAMOV');
            QRLabel2.Caption := PrevedenTekst('Tip programa');
          end;
    end;

    if OutputBin_Izp_prm <> 0 then
      QR_Stat_tipi_gostov.PrinterSettings.OutputBin :=  PodajOutputBin(OutputBin_Izp_prm);

    try
      Preview;

    except
      QRPrinter.Free;
      QRPrinter := nil;
    end;
  end;
end;

procedure TQR_Stat_tipi_gostov.DatumOdPrint(sender: TObject;
  var Value: String);
begin
  with dmObracun do
    Value := DateToStr(DatumOd);
end;

procedure TQR_Stat_tipi_gostov.DatumDoPrint(sender: TObject;
  var Value: String);
begin
  with dmObracun do
    Value := DateToStr(DatumDo);
end;

procedure TQR_Stat_tipi_gostov.SkupPartnerBeforePrint(
  Sender: TQRCustomBand; var PrintBand: Boolean);
begin
  if K_Gostov.Value.dblResult<>0 then
    QRLabel9.Caption := FormatFloat('###,###,##0.00',QRExpr1.Value.dblResult / K_Gostov.Value.dblResult)
  else
    QRLabel9.Caption := '';

  if QRExpr2.Value.dblResult<>0 then
    QRLabel10.Caption := FormatFloat('###,###,##0.00',QRExpr3.Value.dblResult / QRExpr2.Value.dblResult)
  else
    QRLabel10.Caption := '';

  if QRExpr4.Value.dblResult<>0 then
    QRLabel11.Caption := FormatFloat('###,###,##0.00',QRExpr5.Value.dblResult / QRExpr4.Value.dblResult)
  else
    QRLabel11.Caption := '';
end;

procedure TQR_Stat_tipi_gostov.QRBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  if QRExpr6.Value.dblResult<>0 then
    QRLabel12.Caption := FormatFloat('###,###,##0.00',QRExpr7.Value.dblResult / QRExpr6.Value.dblResult)
  else
    QRLabel12.Caption := '';

  if QRExpr8.Value.dblResult<>0 then
    QRLabel14.Caption := FormatFloat('###,###,##0.00',QRExpr9.Value.dblResult / QRExpr8.Value.dblResult)
  else
    QRLabel14.Caption := '';

  if QRExpr10.Value.dblResult<>0 then
    QRLabel15.Caption := FormatFloat('###,###,##0.00',QRExpr11.Value.dblResult / QRExpr10.Value.dblResult)
  else
    QRLabel15.Caption := '';
end;

procedure TQR_Stat_tipi_gostov.SkupKatBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  if QRExpr12.Value.dblResult<>0 then
    QRLabel23.Caption := FormatFloat('###,###,##0.00',QRExpr13.Value.dblResult / QRExpr12.Value.dblResult)
  else
    QRLabel23.Caption := '';

  if QRExpr14.Value.dblResult<>0 then
    QRLabel24.Caption := FormatFloat('###,###,##0.00',QRExpr15.Value.dblResult / QRExpr14.Value.dblResult)
  else
    QRLabel24.Caption := '';

  if QRExpr16.Value.dblResult<>0 then
    QRLabel25.Caption := FormatFloat('###,###,##0.00',QRExpr17.Value.dblResult / QRExpr16.Value.dblResult)
  else
    QRLabel25.Caption := '';
end;

end.
