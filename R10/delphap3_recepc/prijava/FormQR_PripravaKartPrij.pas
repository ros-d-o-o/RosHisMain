unit FormQR_PripravaKartPrij;

interface

uses Windows,Variants, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, Quickrpt, QRCtrls;

type
  TQR_PripravaKartPrij = class(TQuickRep)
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
    QRLabel3: TQRLabel;
    QRLabel6: TQRLabel;
  private

  public

  end;

var
  QR_PripravaKartPrij: TQR_PripravaKartPrij;


  procedure TiskajPripravoKartPrij;

implementation

uses Global_params, DataKartPrij;


{$R *.DFM}

procedure TiskajPripravoKartPrij;
begin
  with QR_PripravaKartPrij do begin
    try
      if OutputBin_Izp_prm <> 0 then
        QR_PripravaKartPrij.PrinterSettings.OutputBin :=  PodajOutputBin(OutputBin_Izp_prm);

      Preview;

    except
      QRPrinter.Free;
      QRPrinter := nil;
    end;
  end;
end;

end.
