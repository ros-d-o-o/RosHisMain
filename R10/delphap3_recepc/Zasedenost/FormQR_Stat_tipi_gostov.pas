unit FormQR_Stat_tipi_gostov;

interface

uses Windows, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, Quickrpt, QRCtrls;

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
    procedure DatumOdPrint(sender: TObject; var Value: String);
    procedure DatumDoPrint(sender: TObject; var Value: String);
    procedure SkupPartnerBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QRBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
  private

  public

  end;

var
  QR_Stat_tipi_gostov: TQR_Stat_tipi_gostov;

  procedure TiskajStatistikoTipovGostov(ID : byte);


implementation

uses DataZased, FormStat_tipi_gostov, Global_params;


{$R *.DFM}

procedure TiskajStatistikoTipovGostov(ID : byte);
begin
  with QR_Stat_tipi_gostov do begin

    if frmStat_tipi_gostov.cbVsiObrati.Checked then
      SkupPartner.Enabled := true
    else
      SkupPartner.Enabled := false;

    case ID of
      1 : begin
            Naslov.Caption := 'STATISTIKA PO TIPIH GOSTOV';
            QRLabel2.Caption := 'Tip gosta';
          end;
      2 : begin
            Naslov.Caption := 'STATISTIKA PO TIPIH PROGRAMOV';
            QRLabel2.Caption := 'Tip programa';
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
  with dmZased do
    Value := DateToStr(DatumOd);
end;

procedure TQR_Stat_tipi_gostov.DatumDoPrint(sender: TObject;
  var Value: String);
begin
  with dmZased do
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

end.
