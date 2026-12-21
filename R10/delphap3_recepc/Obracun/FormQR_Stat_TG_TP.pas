unit FormQR_Stat_TG_TP;

interface

uses Windows,Variants, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, Quickrpt, QRCtrls, QRExport, QRPDFFilt;


type
  TQR_Stat_tipi_TG_TP = class(TQuickRep)
    DetailBand1: TQRBand;
    PageFooterBand1: TQRBand;
    QRDateTime: TQRSysData;
    PageHeaderBand1: TQRBand;
    PageNumber: TQRSysData;
    Naslov: TQRLabel;
    QRShape1: TQRShape;
    QRLabel8: TQRLabel;
    DatumOd: TQRLabel;
    QRLabel13: TQRLabel;
    DatumDo: TQRLabel;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    GroupObrat: TQRGroup;
    GroupTG: TQRGroup;
    GroupTP: TQRGroup;
    GroupPK: TQRGroup;
    GroupMesec: TQRGroup;
    SkupTG: TQRBand;
    K_Gostov: TQRExpr;
    QRBand1: TQRBand;
    QRLabel7: TQRLabel;
    QRDBText1: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRExpr1: TQRExpr;
    QRExpr2: TQRExpr;
    QRExpr3: TQRExpr;
    QRExpr4: TQRExpr;
    QRExpr5: TQRExpr;
    QRDBText11: TQRDBText;
    QRLabel16: TQRLabel;
    QRShape2: TQRShape;
    QRLabel3: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel18: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel20: TQRLabel;
    QRDBText2: TQRDBText;
    QRDBText9: TQRDBText;
    SkupTP: TQRBand;
    QRLabel21: TQRLabel;
    QRExpr12: TQRExpr;
    QRExpr13: TQRExpr;
    QRExpr14: TQRExpr;
    QRExpr15: TQRExpr;
    QRExpr16: TQRExpr;
    QRExpr17: TQRExpr;
    QRExpr6: TQRExpr;
    QRExpr7: TQRExpr;
    QRExpr8: TQRExpr;
    QRExpr9: TQRExpr;
    QRExpr10: TQRExpr;
    QRExpr11: TQRExpr;
    SkupStrMesto: TQRBand;
    QRLabel1: TQRLabel;
    QRExpr18: TQRExpr;
    QRExpr19: TQRExpr;
    QRExpr20: TQRExpr;
    QRExpr21: TQRExpr;
    QRExpr22: TQRExpr;
    QRExpr23: TQRExpr;
    QRDBText10: TQRDBText;
    SkupPK: TQRBand;
    QRLabel4: TQRLabel;
    QRExpr24: TQRExpr;
    QRExpr25: TQRExpr;
    QRExpr26: TQRExpr;
    QRExpr27: TQRExpr;
    QRExpr28: TQRExpr;
    QRExpr29: TQRExpr;
    QRDBText12: TQRDBText;
    QRDBText13: TQRDBText;
    QRDBText14: TQRDBText;
    QRLabel9: TQRLabel;
    QRDBText15: TQRDBText;
    QRExpr30: TQRExpr;
    QRExpr31: TQRExpr;
    QRExpr32: TQRExpr;
    QRExpr33: TQRExpr;
    QRExpr34: TQRExpr;
    QRLabel10: TQRLabel;
    Naziv_obrate: TQRLabel;
    QRLabel2: TQRLabel;
    QRDBText16: TQRDBText;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel22: TQRLabel;
    SkupMesec: TQRBand;
    QRDBText17: TQRDBText;
    QRLabel23: TQRLabel;
    QRDBText18: TQRDBText;
    QRExpr35: TQRExpr;
    QRExpr36: TQRExpr;
    QRLabel24: TQRLabel;
    QRExpr37: TQRExpr;
    QRExpr38: TQRExpr;
    QRExpr39: TQRExpr;
    QRExpr40: TQRExpr;
    QRExpr41: TQRExpr;
    QRPDFFilter1: TQRPDFFilter;
    QRExcelFilter1: TQRExcelFilter;
    procedure DatumOdPrint(sender: TObject; var Value: String);
    procedure DatumDoPrint(sender: TObject; var Value: String);
    procedure GroupTPBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure GroupPKBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure GroupTGBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure Naziv_obratePrint(sender: TObject; var Value: String);
    procedure SkupPKBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure SkupTPBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure SkupTGBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure SkupStrMestoBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure SkupMesecBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure GroupMesecBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
  private

  public

  end;

var
  QR_Stat_tipi_TG_TP: TQR_Stat_tipi_TG_TP;

  procedure TiskajStatistiko_TG_TP;


implementation

uses DataObracun, Global_params, FormStat_TG_TP;


{$R *.DFM}

procedure TiskajStatistiko_TG_TP;
begin
  with QR_Stat_tipi_TG_TP do begin

    GroupObrat.Enabled := frmStat_TG_TP.cbVsiObrati.Checked AND frmStat_TG_TP.cb_Obrat.Checked;
    SkupStrMesto.Enabled := frmStat_TG_TP.cbVsiObrati.Checked AND frmStat_TG_TP.cb_Obrat.Checked;

    GroupMesec.Enabled := frmStat_TG_TP.cbMeseci.Checked;
    SkupMesec.Enabled := frmStat_TG_TP.cbMeseci.Checked;

    GroupTG.Enabled := frmStat_TG_TP.cb_TG.Checked;
    SkupTG.Enabled := frmStat_TG_TP.cb_TG.Checked;

    GroupTP.Enabled := frmStat_TG_TP.cb_TP.Checked;
    SkupTP.Enabled := frmStat_TG_TP.cb_TP.Checked;

    GroupPK.Enabled := frmStat_TG_TP.cb_PK.Checked;
    SkupPK.Enabled := frmStat_TG_TP.cb_PK.Checked;

    DetailBand1.Enabled := frmStat_TG_TP.cb_Drz.Checked;

    QRLabel2.Enabled := DetailBand1.Enabled;

    if not DetailBand1.Enabled then begin
      SkupPK.Font.Style := [];

      QRLabel4.Enabled := DetailBand1.Enabled;
      QRDBText12.Enabled := not DetailBand1.Enabled;

      if not GroupPK.Enabled then begin
        SkupTP.Font.Style := [];

        QRLabel21.Enabled := GroupPK.Enabled;
        QRDBText13.Enabled := not GroupPK.Enabled;

        if not GroupTP.Enabled then begin
          SkupTG.Font.Style := [];

          QRLabel16.Enabled := GroupTP.Enabled;
          QRDBText14.Enabled := not GroupTP.Enabled;

          if not GroupTG.Enabled then begin
            SkupMesec.Font.Style := [];

            QRLabel23.Enabled := GroupTG.Enabled;
            QRDBText18.Enabled := not GroupTG.Enabled;
          end;
        end;
      end;
    end;

    if OutputBin_Izp_prm <> 0 then
      QR_Stat_tipi_TG_TP.PrinterSettings.OutputBin :=  PodajOutputBin(OutputBin_Izp_prm);


    try
      Preview;

    except
      QRPrinter.Free;
      QRPrinter := nil;
    end;
  end;
end;

procedure TQR_Stat_tipi_TG_TP.DatumOdPrint(sender: TObject;
  var Value: String);
begin
  with dmObracun do
    Value := DateToStr(DatumOd);
end;

procedure TQR_Stat_tipi_TG_TP.DatumDoPrint(sender: TObject;
  var Value: String);
begin
  with dmObracun do
    Value := DateToStr(DatumDo);
end;

procedure TQR_Stat_tipi_TG_TP.GroupPKBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  PrintBand := DetailBand1.Enabled;
end;

procedure TQR_Stat_tipi_TG_TP.GroupTPBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  PrintBand := DetailBand1.Enabled OR GroupPK.Enabled;
end;

procedure TQR_Stat_tipi_TG_TP.GroupTGBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  PrintBand := DetailBand1.Enabled OR GroupPK.Enabled OR GroupTP.Enabled;
end;

procedure TQR_Stat_tipi_TG_TP.GroupMesecBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  PrintBand := DetailBand1.Enabled OR GroupPK.Enabled OR GroupTP.Enabled OR GroupTG.Enabled;
end;

procedure TQR_Stat_tipi_TG_TP.Naziv_obratePrint(sender: TObject;
  var Value: String);
begin
  with dmObracun do
    if frmStat_TG_TP.cbVsiObrati.Checked then
      Value := NazivObrata(OceObrat)
    else
      Value := NazivObrata(TekociObrat);
end;

procedure TQR_Stat_tipi_TG_TP.SkupPKBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  if dmObracun.Sum_Noci <> 0 then
    QRLabel14.Caption := FormatFloat('###,###,##0.00', QRExpr24.Value.dblResult * 100 / dmObracun.Sum_Noci);
end;

procedure TQR_Stat_tipi_TG_TP.SkupTPBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  if dmObracun.Sum_Noci <> 0 then
    QRLabel15.Caption := FormatFloat('###,###,##0.00', QRExpr12.Value.dblResult * 100 / dmObracun.Sum_Noci);
end;

procedure TQR_Stat_tipi_TG_TP.SkupTGBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  if dmObracun.Sum_Noci <> 0 then
    QRLabel17.Caption := FormatFloat('###,###,##0.00', K_Gostov.Value.dblResult * 100 / dmObracun.Sum_Noci);
end;

procedure TQR_Stat_tipi_TG_TP.SkupStrMestoBeforePrint(
  Sender: TQRCustomBand; var PrintBand: Boolean);
begin
  if dmObracun.Sum_Noci <> 0 then
    QRLabel22.Caption := FormatFloat('###,###,##0.00', QRExpr18.Value.dblResult * 100 / dmObracun.Sum_Noci);
end;

procedure TQR_Stat_tipi_TG_TP.SkupMesecBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  if dmObracun.Sum_Noci <> 0 then
    QRLabel24.Caption := FormatFloat('###,###,##0.00', QRExpr36.Value.dblResult * 100 / dmObracun.Sum_Noci);
end;

end.
