unit FormQR_aktivneRezrevacije;

interface

uses
  Windows,Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ExtCtrls, quickrpt, Qrctrls, QRExport, QRPDFFilt;

type
  TfrmQR_aktivneRezervacije = class(TForm)
    PageHeader: TQRBand;
    PageNumber: TQRSysData;
    Naslov: TQRLabel;
    QRShape1: TQRShape;
    QRLabel1: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel3: TQRLabel;
    Od_datuma: TQRLabel;
    QRLabel9: TQRLabel;
    Naziv_obrate: TQRLabel;
    QRLabel10: TQRLabel;
    Do_datuma: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    Detail: TQRBand;
    ZaOsebo: TQRDBText;
    ImeSkupine: TQRDBText;
    Datum_prih: TQRDBText;
    Datum_odh: TQRDBText;
    St_sob: TQRDBText;
    TipProstora: TQRDBText;
    St_oseb: TQRDBText;
    StRez: TQRLabel;
    PageFooter: TQRBand;
    QRDateTime: TQRSysData;
    QuickReport: TQuickRep;
    Koristi: TQRDBText;
    QRLabel7: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel14: TQRLabel;
    StatusR: TQRDBText;
    StatusD: TQRDBText;
    QRLabel20: TQRLabel;
    Avans: TQRLabel;
    QRPDFFilter1: TQRPDFFilter;
    QRExcelFilter1: TQRExcelFilter;
    procedure Od_datumaPrint(sender: TObject; var Value: string);
    procedure Do_datumaPrint(sender: TObject; var Value: string);
    procedure Naziv_obratePrint(sender: TObject; var Value: string);
    procedure StRezPrint(sender: TObject; var Value: string);
    procedure DetailBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmQR_aktivneRezervacije: TfrmQR_aktivneRezervacije;

  procedure TiskajAktivneRezervacije;

implementation

uses DataListe, Global_params;

{$R *.DFM}

procedure TiskajAktivneRezervacije;
begin
  with frmQR_aktivneRezervacije do begin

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

procedure TfrmQR_aktivneRezervacije.Od_datumaPrint(sender: TObject;
  var Value: string);
begin
  with dmListe do
    Value := DateToStr(DatumOd);
end;

procedure TfrmQR_aktivneRezervacije.Do_datumaPrint(sender: TObject;
  var Value: string);
begin
  with dmListe do
    Value := DateToStr(DatumDo);
end;

procedure TfrmQR_aktivneRezervacije.Naziv_obratePrint(sender: TObject;
  var Value: string);
begin
  with dmListe do
    Value := NazivObrata(TekociObrat);
end;

procedure TfrmQR_aktivneRezervacije.StRezPrint(sender: TObject;
  var Value: string);
begin
  with dmListe do
    Value := IntToStr(sqlAktivRezREZERVACIJA_ID.AsInteger) + '/' +
             IntToStr(sqlAktivRezDOLOCILO_ID.AsInteger);
end;

procedure TfrmQR_aktivneRezervacije.DetailBeforePrint(
  Sender: TQRCustomBand; var PrintBand: Boolean);
begin
  with dmListe do
    if sqlAktivRezZnesekAvansa.Value <> 0 then begin
      Avans.Caption := FormatFloat('##,###,##0.00', sqlAktivRez['ZnesekAvansa']);
    end
    else
      Avans.Caption := '';
end;

end.
