unit FormQR_Gosti_kreditor;

interface

uses
  Windows, SysUtils, Messages, Classes, Graphics, Controls, StdCtrls, ExtCtrls, 
  Forms, Quickrpt, QRCtrls, Db;

type
  TQR_Gosti_kreditor = class(TQuickRep)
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
    QRExpr1: TQRExpr;
    QRExpr2: TQRExpr;
    QRExpr3: TQRExpr;
    QRExpr4: TQRExpr;
    QRDBText10: TQRDBText;
    QRDBText11: TQRDBText;
    QRLabel10: TQRLabel;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText12: TQRDBText;
    QRDBText13: TQRDBText;
    QRDBText14: TQRDBText;
    QRLabel9: TQRLabel;
    QRLabel1: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel14: TQRLabel;
    QRExpr5: TQRExpr;
    QRBand2: TQRBand;
    QRExpr6: TQRExpr;
    QRExpr7: TQRExpr;
    QRExpr8: TQRExpr;
    QRExpr9: TQRExpr;
    QRExpr10: TQRExpr;
    QRLabel15: TQRLabel;
    QRDBText7: TQRDBText;
    QRDBText15: TQRDBText;
    QRDBText16: TQRDBText;
    QRLabel16: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel18: TQRLabel;
    QRDBText17: TQRDBText;
    QRLabel19: TQRLabel;
    procedure DatumOdPrint(sender: TObject; var Value: String);
    procedure DatumDoPrint(sender: TObject; var Value: String);
  private
    ID_oper : byte;
  public

  end;

var
  QR_Gosti_kreditor: TQR_Gosti_kreditor;

  procedure TiskajSeznamGostiKreditorjev;


implementation

uses
  DataObracun, Global_params, FormGosti_kreditor;


{$R *.DFM}

procedure TiskajSeznamGostiKreditorjev;
begin
  with QR_Gosti_kreditor do begin

    if OutputBin_Izp_prm <> 0 then
      QR_Gosti_kreditor.PrinterSettings.OutputBin :=  PodajOutputBin(OutputBin_Izp_prm);

    try
      Preview;

    except
      QRPrinter.Free;
      QRPrinter := nil;
    end;
  end;
end;

procedure TQR_Gosti_kreditor.DatumOdPrint(sender: TObject;
  var Value: String);
begin
  with dmObracun do
    Value := DateToStr(DatumOd);
end;

procedure TQR_Gosti_kreditor.DatumDoPrint(sender: TObject;
  var Value: String);
begin
  with dmObracun do
    Value := DateToStr(DatumDo);
end;

end.
