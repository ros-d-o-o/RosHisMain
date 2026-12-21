unit FormQR_SintImpulzi;

interface

uses Windows, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, Quickrpt, QRCtrls, FormSintImpulzi;

type
  TQR_SintImpulzi = class(TQuickRep)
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
    QRShape1: TQRShape;
    QRDBText4: TQRDBText;
    QRLabel3: TQRLabel;
    QRLabel6: TQRLabel;
    QRBand1: TQRBand;
    QRExpr1: TQRExpr;
    QRShape2: TQRShape;
    QRLabel8: TQRLabel;
    QRExpr2: TQRExpr;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRLabel5: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel10: TQRLabel;
    QRExpr3: TQRExpr;
    QRExpr4: TQRExpr;
    QRExpr5: TQRExpr;
    QRExpr6: TQRExpr;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
  private

  public

  end;

var
  QR_SintImpulzi: TQR_SintImpulzi;


  procedure TiskajSintImpulze;

implementation

uses Global_params;


{$R *.DFM}

procedure TiskajSintImpulze;
begin
  with QR_SintImpulzi do begin
    try
      if OutputBin_Izp_prm <> 0 then
        QR_SintImpulzi.PrinterSettings.OutputBin :=  PodajOutputBin(OutputBin_Izp_prm);

      Preview;

    except
      QRPrinter.Free;
      QRPrinter := nil;
    end;
  end;
end;

end.
