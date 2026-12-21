unit FormQR_ImpulziDS;

interface

uses Windows,Variants, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, Quickrpt, QRCtrls;

type
  TQR_ImpulziDS = class(TQuickRep)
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
    QRBand1: TQRBand;
    QRExpr1: TQRExpr;
    QRShape2: TQRShape;
    QRLabel8: TQRLabel;
    QRExpr2: TQRExpr;
  private

  public

  end;

var
  QR_ImpulziDS: TQR_ImpulziDS;


  procedure TiskajImpulze;

implementation

uses Global_params;


{$R *.DFM}

procedure TiskajImpulze;
begin
  with QR_ImpulziDS do begin
    try
      if OutputBin_Izp_prm <> 0 then
        QR_ImpulziDS.PrinterSettings.OutputBin :=  PodajOutputBin(OutputBin_Izp_prm);
    
      Preview;

    except
      QRPrinter.Free;
      QRPrinter := nil;
    end;
  end;
end;

end.
