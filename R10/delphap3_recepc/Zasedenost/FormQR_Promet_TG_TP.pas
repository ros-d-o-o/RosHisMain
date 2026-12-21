unit FormQR_Promet_TG_TP;

interface

uses Windows, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, Quickrpt, QRCtrls;

type
  TQR_Promet_TG_TP = class(TQuickRep)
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
    QRDBText15: TQRDBText;
    QRExpr30: TQRExpr;
    QRExpr31: TQRExpr;
    QRExpr32: TQRExpr;
    QRExpr33: TQRExpr;
    QRExpr34: TQRExpr;
    QRLabel10: TQRLabel;
    Naziv_obrate: TQRLabel;
    QRDBText16: TQRDBText;
    QRDBText17: TQRDBText;
    QRDBText18: TQRDBText;
    QRDBText14: TQRDBText;
    QRDBText12: TQRDBText;
    QRDBText13: TQRDBText;
    QRExpr35: TQRExpr;
    QRExpr36: TQRExpr;
    QRExpr37: TQRExpr;
    QRExpr38: TQRExpr;
    QRExpr39: TQRExpr;
    QRLabel15: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel23: TQRLabel;
    QRLabel24: TQRLabel;
    QRLabel25: TQRLabel;
    QRLabel26: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel20: TQRLabel;
    QRLabel18: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel27: TQRLabel;
    QRLabel28: TQRLabel;
    QRLabel29: TQRLabel;
    QRDBText19: TQRDBText;
    SkupKat: TQRBand;
    QRDBText20: TQRDBText;
    QRExpr40: TQRExpr;
    QRExpr41: TQRExpr;
    QRExpr42: TQRExpr;
    QRExpr43: TQRExpr;
    QRExpr44: TQRExpr;
    QRExpr45: TQRExpr;
    QRExpr46: TQRExpr;
    QRExpr47: TQRExpr;
    QRLabel30: TQRLabel;
    QRLabel31: TQRLabel;
    GroupObrat: TQRGroup;
    GroupTG: TQRGroup;
    GroupTP: TQRGroup;
    GroupPK: TQRGroup;
    GroupKat: TQRGroup;
    QRLabel32: TQRLabel;
    QRLabel2: TQRLabel;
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
    procedure QRBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure SkupKatBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure GroupKatBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
  private

  public

  end;

var
  QR_Promet_TG_TP: TQR_Promet_TG_TP;

  procedure TiskajPromet_TG_TP;


implementation

uses DataObracun, DataZased, Global_params, FormPromet_TG_TP;


{$R *.DFM}

procedure TiskajPromet_TG_TP;
begin
  with QR_Promet_TG_TP do begin

    GroupObrat.Enabled := frmPromet_TG_TP.cbVsiObrati.Checked AND frmPromet_TG_TP.cb_Obrat.Checked;
    SkupStrMesto.Enabled := frmPromet_TG_TP.cbVsiObrati.Checked AND frmPromet_TG_TP.cb_Obrat.Checked;

    GroupKat.Enabled := frmPromet_TG_TP.cb_Kat.Checked;
    SkupKat.Enabled := frmPromet_TG_TP.cb_Kat.Checked;

    GroupTG.Enabled := frmPromet_TG_TP.cb_TG.Checked;
    SkupTG.Enabled := frmPromet_TG_TP.cb_TG.Checked;

    GroupTP.Enabled := frmPromet_TG_TP.cb_TP.Checked;
    SkupTP.Enabled := frmPromet_TG_TP.cb_TP.Checked;

    GroupPK.Enabled := frmPromet_TG_TP.cb_PK.Checked;
    SkupPK.Enabled := frmPromet_TG_TP.cb_PK.Checked;

    DetailBand1.Enabled := frmPromet_TG_TP.cb_Drz.Checked;

    QRLabel2.Enabled := DetailBand1.Enabled;

    if not DetailBand1.Enabled then begin
      SkupPK.Font.Style := [];

      QRLabel4.Enabled := DetailBand1.Enabled;
      QRDBText13.Enabled := not DetailBand1.Enabled;

      if not GroupPK.Enabled then begin
        SkupTP.Font.Style := [];

        QRLabel21.Enabled := GroupPK.Enabled;
        QRDBText12.Enabled := not GroupPK.Enabled;

        if not GroupTP.Enabled then begin
          SkupTG.Font.Style := [];

          QRLabel16.Enabled := GroupTP.Enabled;
          QRDBText14.Enabled := not GroupTP.Enabled;

          if not GroupTG.Enabled then begin
            SkupKat.Font.Style := [];

            QRLabel32.Enabled := GroupTG.Enabled;
            QRDBText20.Enabled := not GroupTG.Enabled;
          end;

        end;
      end;
    end;


    if OutputBin_Izp_prm <> 0 then
      QR_Promet_TG_TP.PrinterSettings.OutputBin :=  PodajOutputBin(OutputBin_Izp_prm);


    try
      Preview;

    except
      QRPrinter.Free;
      QRPrinter := nil;
    end;
  end;
end;

procedure TQR_Promet_TG_TP.DatumOdPrint(sender: TObject;
  var Value: String);
begin
  with dmZased do
    Value := DateToStr(DatumOd);
end;

procedure TQR_Promet_TG_TP.DatumDoPrint(sender: TObject;
  var Value: String);
begin
  with dmZased do
    Value := DateToStr(DatumDo);
end;

procedure TQR_Promet_TG_TP.GroupPKBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  PrintBand := DetailBand1.Enabled;
end;

procedure TQR_Promet_TG_TP.GroupTPBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  PrintBand := DetailBand1.Enabled OR GroupPK.Enabled;
end;

procedure TQR_Promet_TG_TP.GroupTGBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  PrintBand := DetailBand1.Enabled OR GroupPK.Enabled OR GroupTP.Enabled;
end;

procedure TQR_Promet_TG_TP.Naziv_obratePrint(sender: TObject;
  var Value: String);
begin
  with dmZased do
    if frmPromet_TG_TP.cbVsiObrati.Checked then
      Value := NazivObrata(OceObrat)
    else
      Value := NazivObrata(TekociObrat);
end;

procedure TQR_Promet_TG_TP.SkupPKBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
var
  Znesek,ZnesRac,Dajatve,
  Popust,ProcPop,PovpProm : Double;
  Noci : Double;
begin
  ZnesRac := QRExpr29.Value.dblResult;
  Popust  := QRExpr35.Value.dblResult;
  Dajatve := QRExpr28.Value.dblResult;
  Noci    := QRExpr24.Value.dblResult;

  Znesek := ZnesRac + Popust;

  if (Znesek - Dajatve) <> 0 then
    ProcPop := Popust * 100 / (Znesek - Dajatve)
  else
    ProcPop := 0;

  QRLabel15.Caption := FormatFloat('###,###,##0.00',ProcPop);


  if Noci <> 0 then
    PovpProm := (ZnesRac - Dajatve) / Noci
  else
    PovpProm := 0;

  QRLabel17.Caption := FormatFloat('###,###,##0.00',PovpProm);
end;

procedure TQR_Promet_TG_TP.SkupTPBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
var
  Znesek,ZnesRac,Dajatve,
  Popust,ProcPop,PovpProm : Double;
  Noci : Double;
begin
  ZnesRac := QRExpr17.Value.dblResult;
  Popust  := QRExpr36.Value.dblResult;
  Dajatve := QRExpr16.Value.dblResult;
  Noci    := QRExpr12.Value.dblResult;

  Znesek := ZnesRac + Popust;

  if (Znesek - Dajatve) <> 0 then
    ProcPop := Popust * 100 / (Znesek - Dajatve)
  else
    ProcPop := 0;

  QRLabel11.Caption := FormatFloat('###,###,##0.00',ProcPop);


  if Noci <> 0 then
    PovpProm := (ZnesRac - Dajatve) / Noci
  else
    PovpProm := 0;

  QRLabel12.Caption := FormatFloat('###,###,##0.00',PovpProm);
end;

procedure TQR_Promet_TG_TP.SkupTGBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
var
  Znesek,ZnesRac,Dajatve,
  Popust,ProcPop,PovpProm : Double;
  Noci : Double;
begin
  ZnesRac := QRExpr5.Value.dblResult;
  Popust  := QRExpr37.Value.dblResult;
  Dajatve := QRExpr4.Value.dblResult;
  Noci    := K_Gostov.Value.dblResult;

  Znesek := ZnesRac + Popust;

  if (Znesek - Dajatve) <> 0 then
    ProcPop := Popust * 100 / (Znesek - Dajatve)
  else
    ProcPop := 0;

  QRLabel14.Caption := FormatFloat('###,###,##0.00',ProcPop);


  if Noci <> 0 then
    PovpProm := (ZnesRac - Dajatve) / Noci
  else
    PovpProm := 0;

  QRLabel22.Caption := FormatFloat('###,###,##0.00',PovpProm);
end;

procedure TQR_Promet_TG_TP.SkupStrMestoBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
var
  Znesek,ZnesRac,Dajatve,
  Popust,ProcPop,PovpProm : Double;
  Noci : Double;
begin
  ZnesRac := QRExpr23.Value.dblResult;
  Popust  := QRExpr38.Value.dblResult;
  Dajatve := QRExpr22.Value.dblResult;
  Noci    := QRExpr18.Value.dblResult;

  Znesek := ZnesRac + Popust;

  if (Znesek - Dajatve) <> 0 then
    ProcPop := Popust * 100 / (Znesek - Dajatve)
  else
    ProcPop := 0;

  QRLabel23.Caption := FormatFloat('###,###,##0.00',ProcPop);


  if Noci <> 0 then
    PovpProm := (ZnesRac - Dajatve) / Noci
  else
    PovpProm := 0;

  QRLabel24.Caption := FormatFloat('###,###,##0.00',PovpProm);
end;

procedure TQR_Promet_TG_TP.QRBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
var
  Znesek,ZnesRac,Dajatve,
  Popust,ProcPop,PovpProm : Double;
  Noci : Double;
begin
  ZnesRac := QRExpr11.Value.dblResult;
  Popust  := QRExpr39.Value.dblResult;
  Dajatve := QRExpr10.Value.dblResult;
  Noci    := QRExpr6.Value.dblResult;

  Znesek := ZnesRac + Popust;

  if (Znesek - Dajatve) <> 0 then
    ProcPop := Popust * 100 / (Znesek - Dajatve)
  else
    ProcPop := 0;

  QRLabel25.Caption := FormatFloat('###,###,##0.00',ProcPop);


  if Noci <> 0 then
    PovpProm := (ZnesRac - Dajatve) / Noci
  else
    PovpProm := 0;

  QRLabel26.Caption := FormatFloat('###,###,##0.00',PovpProm);
end;

procedure TQR_Promet_TG_TP.SkupKatBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
var
  Znesek,ZnesRac,Dajatve,
  Popust,ProcPop,PovpProm : Double;
  Noci : Double;
begin
  ZnesRac := QRExpr47.Value.dblResult;
  Popust  := QRExpr46.Value.dblResult;
  Dajatve := QRExpr45.Value.dblResult;
  Noci    := QRExpr41.Value.dblResult;

  Znesek := ZnesRac + Popust;

  if (Znesek - Dajatve) <> 0 then
    ProcPop := Popust * 100 / (Znesek - Dajatve)
  else
    ProcPop := 0;

  QRLabel30.Caption := FormatFloat('###,###,##0.00',ProcPop);


  if Noci <> 0 then
    PovpProm := (ZnesRac - Dajatve) / Noci
  else
    PovpProm := 0;

  QRLabel31.Caption := FormatFloat('###,###,##0.00',PovpProm);
end;

procedure TQR_Promet_TG_TP.GroupKatBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  PrintBand := DetailBand1.Enabled OR GroupTG.Enabled OR GroupPK.Enabled OR GroupTP.Enabled;
end;

end.
