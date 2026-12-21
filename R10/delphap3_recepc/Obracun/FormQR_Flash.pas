unit FormQR_Flash;

interface

uses
  Windows, Variants, SysUtils, Messages, Classes, Graphics, Controls, StdCtrls, 
  ExtCtrls, Forms, Quickrpt, QRCtrls, Db, QRExport, QRPDFFilt;

type
  TQR_Flash = class(TQuickRep)
    DetailBand1: TQRBand;
    PageFooterBand1: TQRBand;
    QRDateTime: TQRSysData;
    PageHeaderBand1: TQRBand;
    PageNumber: TQRSysData;
    Naslov: TQRLabel;
    QRShape1: TQRShape;
    QRLabel8: TQRLabel;
    DatumOd: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel1: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel14: TQRLabel;
    QRDBText7: TQRDBText;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    Naziv_obrate: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRPDFFilter1: TQRPDFFilter;
    QRExcelFilter1: TQRExcelFilter;
    procedure DatumOdPrint(sender: TObject; var Value: String);
    procedure Naziv_obratePrint(sender: TObject; var Value: String);
  private
    ID_oper : byte;
  public

  end;

var
  QR_Flash: TQR_Flash;

  procedure TiskajFlash(Obrat : string);


implementation

uses
  DataObracun, Global_params, FormFlash;


{$R *.DFM}

procedure TiskajFlash(Obrat : string);
begin
  with QR_Flash do begin

    if OutputBin_Izp_prm <> 0 then
      QR_Flash.PrinterSettings.OutputBin :=  PodajOutputBin(OutputBin_Izp_prm);


//    QRLabel4.Enabled := not frmFlash.cbVsiObrati.Checked;
//    Naziv_obrate.Enabled := not frmFlash.cbVsiObrati.Checked;
    Naziv_obrate.Caption := Obrat;

    try
      Preview;

    except
      QRPrinter.Free;
      QRPrinter := nil;
    end;
  end;
end;

procedure TQR_Flash.DatumOdPrint(sender: TObject;
  var Value: String);
begin
  with dmObracun do
    Value := DateToStr(DatumOd);
end;

procedure TQR_Flash.Naziv_obratePrint(sender: TObject; var Value: String);
begin
//  with dmObracun do
//    Value := NazivObrata(TekociObrat);
end;

end.
