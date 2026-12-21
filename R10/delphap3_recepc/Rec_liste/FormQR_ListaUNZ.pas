unit FormQR_ListaUNZ;

// QuickReport simple list 
// - Connect a datasource to the QuickReport component
// - Put QRDBText components on the Detail band

interface

uses
  Windows,Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ExtCtrls, quickrpt, Qrctrls, QRExport, QRPDFFilt;

type
  TQRListaUNZ = class(TForm)
    PageHeader: TQRBand;
    PageNumber: TQRSysData;
    Naslov: TQRLabel;
    QRShape1: TQRShape;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel3: TQRLabel;
    Datum_odhoda: TQRLabel;
    QRLabel9: TQRLabel;
    Naziv_obrate: TQRLabel;
    Detail: TQRBand;
    ImeGosta: TQRDBText;
    DatumRojstva: TQRDBText;
    KrajRojstva: TQRDBText;
    Datum_prih: TQRDBText;
    Datum_odh: TQRDBText;
    DrzavaGosta: TQRDBText;
    PageFooter: TQRBand;
    QRDateTime: TQRSysData;
    QuickReport: TQuickRep;
    QRPDFFilter1: TQRPDFFilter;
    QRExcelFilter1: TQRExcelFilter;
    procedure Naziv_obratePrint(sender: TObject; var Value: string);
    procedure Datum_odhodaPrint(sender: TObject; var Value: string);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  QRListaUNZ: TQRListaUNZ;

  procedure TiskajListoZaUNZ;

implementation

uses DataListe, Global_params;

{$R *.DFM}

procedure TiskajListoZaUNZ;
begin
  with QRListaUNZ do begin

    if Recepcija_prm = 'GARNI' then
      Naslov.Caption := 'POROÈILO ZA PU MARIBOR';

    if OutputBin_Izp_prm <> 0 then
      QuickReport.PrinterSettings.OutputBin :=  PodajOutputBin(OutputBin_Izp_prm);

    try
      QuickReport.Preview;
      {QuickReport.Print;}

    except
      QuickReport.QRPrinter.Free;
      QuickReport.QRPrinter := nil;
    end;
  end;
end;

procedure TQRListaUNZ.Naziv_obratePrint(sender: TObject;
  var Value: string);
begin
  with dmListe do
    Value := NazivObrata(OceObrat {TekociObrat});
end;

procedure TQRListaUNZ.Datum_odhodaPrint(sender: TObject;
  var Value: string);
begin
  with dmListe do
    Value := DateToStr(DatumDo);
end;

end.
