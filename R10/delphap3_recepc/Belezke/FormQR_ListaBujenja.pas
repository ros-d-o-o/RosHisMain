{ QuickReport list template }

unit FormQR_ListaBujenja;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, Qrctrls, quickrpt, DB, ExtCtrls, QRExport, QRPDFFilt;

type
  TQR_ListaBujenja = class(TQuickRep)
    DetailBand1: TQRBand;
    PageFooterBand1: TQRBand;
    PageHeaderBand1: TQRBand;
    QRDateTime: TQRSysData;
    PageNumber: TQRSysData;
    Naslov: TQRLabel;
    QRLabel9: TQRLabel;
    Naziv_obrate: TQRLabel;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    SobaGosta: TQRDBText;
    QRDBText3: TQRDBText;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRShape1: TQRShape;
    QRLabel3: TQRLabel;
    Datum_od: TQRLabel;
    QRLabel12: TQRLabel;
    Datum_do: TQRLabel;
    QRDBText4: TQRDBText;
    QRLabel6: TQRLabel;
    QRPDFFilter1: TQRPDFFilter;
    QRExcelFilter1: TQRExcelFilter;
    procedure Datum_odPrint(sender: TObject; var Value: String);
    procedure Datum_doPrint(sender: TObject; var Value: String);
    procedure Naziv_obratePrint(sender: TObject; var Value: String);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  QR_ListaBujenja: TQR_ListaBujenja;

  procedure TiskajListoBujenja;

implementation

uses
  DataBelezke;

{$R *.DFM}

procedure TiskajListoBujenja;
begin
  with QR_ListaBujenja do begin
    try
      Preview;

    except
      QRPrinter.Free;
      QRPrinter := nil;
    end;
  end;
end;

procedure TQR_ListaBujenja.Datum_odPrint(sender: TObject;
  var Value: String);
begin
  with dmBelezke do
    Value := DateToStr(DatumOd);
end;

procedure TQR_ListaBujenja.Datum_doPrint(sender: TObject;
  var Value: String);
begin
  with dmBelezke do
    Value := DateToStr(DatumDo);
end;

procedure TQR_ListaBujenja.Naziv_obratePrint(sender: TObject;
  var Value: String);
begin
  with dmBelezke do
    Value := NazivObrata(TekociObrat);
end;

end.
