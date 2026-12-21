unit FormQR_Realizacija_kreditor;

interface

uses
  Windows, Variants, SysUtils, Messages, Classes, Graphics, Controls, StdCtrls, 
  ExtCtrls, Forms, Quickrpt, QRCtrls, Db, QRExport, QRPDFFilt;

type
  TQR_Realizacija_kreditor = class(TQuickRep)
    DetailBand1: TQRBand;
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
    QRLabel3: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel8: TQRLabel;
    DatumOd: TQRLabel;
    QRLabel13: TQRLabel;
    DatumDo: TQRLabel;
    GroupPartner: TQRGroup;
    SkupPartner: TQRBand;
    K_Gostov: TQRExpr;
    QRBand1: TQRBand;
    QRLabel7: TQRLabel;
    QRDBText11: TQRDBText;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    QRDBText7: TQRDBText;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText10: TQRDBText;
    QRDBText12: TQRDBText;
    QRLabel9: TQRLabel;
    QRExpr1: TQRExpr;
    QRExpr2: TQRExpr;
    QRExpr3: TQRExpr;
    QRExpr4: TQRExpr;
    QRExpr5: TQRExpr;
    grpVrsta: TQRGroup;
    SkupStoritev: TQRBand;
    QRDBText9: TQRDBText;
    QRDBText13: TQRDBText;
    QRDBText14: TQRDBText;
    QRExpr6: TQRExpr;
    QRExpr7: TQRExpr;
    QRExpr8: TQRExpr;
    QRExpr9: TQRExpr;
    lblCena: TQRLabel;
    grpStoritev: TQRGroup;
    SkupVrsta: TQRBand;
    QRDBText15: TQRDBText;
    QRExpr10: TQRExpr;
    QRExpr11: TQRExpr;
    QRExpr12: TQRExpr;
    QRLabel12: TQRLabel;
    QRExpr13: TQRExpr;
    QRPDFFilter1: TQRPDFFilter;
    QRExcelFilter1: TQRExcelFilter;
    procedure DatumOdPrint(sender: TObject; var Value: String);
    procedure DatumDoPrint(sender: TObject; var Value: String);
    procedure DetailBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure SkupStoritevBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
  private
    ID_oper : byte;
  public

  end;

var
  QR_Realizacija_kreditor: TQR_Realizacija_kreditor;

  procedure TiskajRealizacijoKreditorjev;


implementation

uses
  DataObracun, FormRealizacija_kreditor, Global_params;


{$R *.DFM}

procedure TiskajRealizacijoKreditorjev;
begin
  with QR_Realizacija_kreditor do begin

    if OutputBin_Izp_prm <> 0 then
      QR_Realizacija_kreditor.PrinterSettings.OutputBin :=  PodajOutputBin(OutputBin_Izp_prm);

    DetailBand1.Enabled := false;
    try
      Preview;

    except
      QRPrinter.Free;
      QRPrinter := nil;
    end;
  end;
end;

procedure TQR_Realizacija_kreditor.DatumOdPrint(sender: TObject;
  var Value: String);
begin
  with dmObracun do
    Value := DateToStr(DatumOd);
end;

procedure TQR_Realizacija_kreditor.DatumDoPrint(sender: TObject;
  var Value: String);
begin
  with dmObracun do
    Value := DateToStr(DatumDo);
end;

procedure TQR_Realizacija_kreditor.DetailBand1BeforePrint(
  Sender: TQRCustomBand; var PrintBand: Boolean);
begin
//  PrintBand := false;
end;

procedure TQR_Realizacija_kreditor.SkupStoritevBeforePrint(
  Sender: TQRCustomBand; var PrintBand: Boolean);
var
  Z,K,C : Double;
begin
  K := QRExpr9.Value.dblResult;
  Z := QRExpr6.Value.dblResult;

  if K <>0 then
    C := Z / K
  else
    C := 0;
    
  lblCena.Caption := FormatFloat('##,###,##0.00', C);
end;

end.
