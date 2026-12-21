unit FormQR_Prom_tipi_gostov;

interface

uses
  Windows, Variants, SysUtils, Messages, Classes, Graphics, Controls, StdCtrls, 
  ExtCtrls, Forms, Quickrpt, QRCtrls, Db, QRExport, QRPDFFilt;

type
  TQR_Prom_tipi_gostov = class(TQuickRep)
    DetailBand1: TQRBand;
    PageFooterBand1: TQRBand;
    QRDateTime: TQRSysData;
    PageHeaderBand1: TQRBand;
    PageNumber: TQRSysData;
    Naslov: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRShape1: TQRShape;
    QRLabel3: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel8: TQRLabel;
    DatumOd: TQRLabel;
    QRLabel13: TQRLabel;
    DatumDo: TQRLabel;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    GroupPartner: TQRGroup;
    QRBand1: TQRBand;
    QRLabel7: TQRLabel;
    QRLabel10: TQRLabel;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText10: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText11: TQRDBText;
    QRBand2: TQRBand;
    QRLabel9: TQRLabel;
    QRExpr1: TQRExpr;
    QRExpr2: TQRExpr;
    QRExpr3: TQRExpr;
    QRExpr4: TQRExpr;
    QRExpr5: TQRExpr;
    QRExpr6: TQRExpr;
    QRExpr7: TQRExpr;
    QRLabel1: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel14: TQRLabel;
    QRExpr8: TQRExpr;
    QRExpr9: TQRExpr;
    QRExpr10: TQRExpr;
    QRExpr11: TQRExpr;
    QRExpr12: TQRExpr;
    QRExpr13: TQRExpr;
    QRExpr14: TQRExpr;
    QRLabel15: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel18: TQRLabel;
    QRLabel19: TQRLabel;
    Naziv_obrate: TQRLabel;
    QRDBText12: TQRDBText;
    QRExpr15: TQRExpr;
    QRExpr16: TQRExpr;
    QRLabel20: TQRLabel;
    QRPDFFilter1: TQRPDFFilter;
    QRExcelFilter1: TQRExcelFilter;
    procedure DatumOdPrint(sender: TObject; var Value: String);
    procedure DatumDoPrint(sender: TObject; var Value: String);
    procedure QRLabel16Print(sender: TObject; var Value: String);
    procedure QRLabel18Print(sender: TObject; var Value: String);
    procedure QRBand2BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure Naziv_obratePrint(sender: TObject; var Value: String);
  private
    ID_oper : byte;
  public

  end;

var
  QR_Prom_tipi_gostov: TQR_Prom_tipi_gostov;

  procedure TiskajPromet_tipi_gostov(ID : byte);


implementation

uses
  DataObracun, FormPromet_tipi_gostov, Global_params, UnitPrevod;


{$R *.DFM}

procedure TiskajPromet_tipi_gostov(ID : byte);
begin
  with QR_Prom_tipi_gostov do begin

    if ID=0 then
      Naslov.Caption := PrevedenTekst('PROMET PO TIPIH GOSTOV')
    else
      Naslov.Caption := PrevedenTekst('PROMET PO TIPIH PROGRAMOV');

    if frmPromet_tipi_gostov.rgOblika.ItemIndex = 0 then begin
      QRLabel10.Enabled := false;
      QRDBText3.Enabled := false;
      QRBand2.Enabled := false;
    end
    else begin
      QRLabel10.Enabled := true;
      QRDBText3.Enabled := true;
      QRBand2.Enabled := true;
    end;

    if OutputBin_Izp_prm <> 0 then
      QR_Prom_tipi_gostov.PrinterSettings.OutputBin :=  PodajOutputBin(OutputBin_Izp_prm);

    try
      Preview;

    except
      QRPrinter.Free;
      QRPrinter := nil;
    end;
  end;
end;

procedure TQR_Prom_tipi_gostov.DatumOdPrint(sender: TObject;
  var Value: String);
begin
  with dmObracun do
    Value := DateToStr(DatumOd);
end;

procedure TQR_Prom_tipi_gostov.DatumDoPrint(sender: TObject;
  var Value: String);
begin
  with dmObracun do
    Value := DateToStr(DatumDo);
end;

procedure TQR_Prom_tipi_gostov.QRLabel16Print(sender: TObject;
  var Value: String);
var
  Znesek,ZnesRac,Dajatve,
  Popust,ProcPop : Double;
begin
  ZnesRac := QRExpr14.Value.dblResult;
  Popust  := QRExpr13.Value.dblResult;
  Dajatve := QRExpr12.Value.dblResult;
  Znesek := ZnesRac + Popust;

  if (Znesek - Dajatve) <> 0 then
    ProcPop := Popust * 100 / (Znesek - Dajatve)
  else
    ProcPop := 0;

  Value := FormatFloat('###,###,##0.00',ProcPop);
end;

procedure TQR_Prom_tipi_gostov.QRLabel18Print(sender: TObject;
  var Value: String);
var
  PovpProm,ZnesRac,Dajatve : Double;
  Noci : Double;
begin
  ZnesRac := QRExpr14.Value.dblResult;
  Dajatve := QRExpr12.Value.dblResult;
  Noci    := QRExpr9.Value.dblResult;

  if Noci <> 0 then
    PovpProm := (ZnesRac - Dajatve) / Noci
  else
    PovpProm := 0;

  Value := FormatFloat('###,###,##0.00',PovpProm);
end;

procedure TQR_Prom_tipi_gostov.QRBand2BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
var
  Znesek,ZnesRac,Dajatve,
  Popust,ProcPop,PovpProm : Double;
  Noci : Double;
begin
  ZnesRac := QRExpr7.Value.dblResult;
  Popust  := QRExpr6.Value.dblResult;
  Dajatve := QRExpr5.Value.dblResult;
  Noci    := QRExpr3.Value.dblResult;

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

procedure TQR_Prom_tipi_gostov.Naziv_obratePrint(sender: TObject;
  var Value: String);
begin
  with dmObracun do
    Value := NazivObrata(TekociObrat);
end;

end.
