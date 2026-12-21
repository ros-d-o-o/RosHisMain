unit FormQR_Prom_vrsta_plac;

interface

uses
  Windows, Variants, SysUtils, Messages, Classes, Graphics, Controls, StdCtrls, 
  ExtCtrls, Forms, Quickrpt, QRCtrls, Db, QRExport, QRPDFFilt;

type
  TQR_Prom_vrsta_plac = class(TQuickRep)
    DetailBand1: TQRBand;
    PageFooterBand1: TQRBand;
    QRDateTime: TQRSysData;
    PageHeaderBand1: TQRBand;
    PageNumber: TQRSysData;
    Naslov: TQRLabel;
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
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRBand1: TQRBand;
    QRLabel7: TQRLabel;
    QRLabel10: TQRLabel;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText8: TQRDBText;
    QRLabel1: TQRLabel;
    QRLabel11: TQRLabel;
    QRExpr9: TQRExpr;
    QRExpr10: TQRExpr;
    QRExpr11: TQRExpr;
    QRExpr12: TQRExpr;
    QRLabel19: TQRLabel;
    Naziv_obrate: TQRLabel;
    QRDBText12: TQRDBText;
    QRExpr16: TQRExpr;
    QRLabel20: TQRLabel;
    QRDBText4: TQRDBText;
    QRLabel16: TQRLabel;
    QRLabel2: TQRLabel;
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
  QR_Prom_vrsta_plac: TQR_Prom_vrsta_plac;

  procedure TiskajPromet_vrsta_plac;


implementation

uses
  DataObracun, Global_params, UnitPrevod, FormPromet_vrsta_plac;


{$R *.DFM}

procedure TiskajPromet_vrsta_plac;
begin
  with QR_Prom_vrsta_plac do begin

    if OutputBin_Izp_prm <> 0 then
      QR_Prom_vrsta_plac.PrinterSettings.OutputBin :=  PodajOutputBin(OutputBin_Izp_prm);

    try
      Preview;

    except
      QRPrinter.Free;
      QRPrinter := nil;
    end;
  end;
end;

procedure TQR_Prom_vrsta_plac.DatumOdPrint(sender: TObject;
  var Value: String);
begin
  with dmObracun do
    Value := DateToStr(DatumOd);
end;

procedure TQR_Prom_vrsta_plac.DatumDoPrint(sender: TObject;
  var Value: String);
begin
  with dmObracun do
    Value := DateToStr(DatumDo);
end;

procedure TQR_Prom_vrsta_plac.Naziv_obratePrint(sender: TObject;
  var Value: String);
begin
  with dmObracun do
    Value := NazivObrata(TekociObrat);
end;

procedure TQR_Prom_vrsta_plac.QRBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
var
  Sob,Noci,Prom, C_S,C_N : Double;
begin
  Sob    := QRExpr9.Value.dblResult;
  Noci   := QRExpr10.Value.dblResult;
  Prom   := QRExpr12.Value.dblResult;

  if Sob <> 0 then
    C_S := Prom / Sob
  else
    C_S := 0;

  if Noci <> 0 then
    C_N := Prom / Noci
  else
    C_N := 0;

  QRLabel16.Caption := FormatFloat('###,###,##0.00',C_S);
  QRLabel2.Caption := FormatFloat('###,###,##0.00',C_N);
end;

end.
