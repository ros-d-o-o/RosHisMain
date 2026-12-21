unit FormQR_Kuhinja_obr;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls, StdCtrls, quickrpt, Qrctrls;

type
  TQRKuhinja_obr = class(TForm)
    QRLabel15: TQRLabel;
    QRLabel16: TQRLabel;
    PageHeader: TQRBand;
    PageNumber: TQRSysData;
    Naslov: TQRLabel;
    QRShape1: TQRShape;
    QRLabel2: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel3: TQRLabel;
    Datum_odhoda: TQRLabel;
    QRLabel9: TQRLabel;
    Naziv_obrate: TQRLabel;
    QRLabel10: TQRLabel;
    PageFooter: TQRBand;
    QRDateTime: TQRSysData;
    NogaObroki_Z: TQRBand;
    QRShape2: TQRShape;
    QuickReport: TQuickRep;
    GlavaObroki_K: TQRBand;
    QRLabel1: TQRLabel;
    QRLabel5: TQRLabel;
    GlavaObroki_Z: TQRBand;
    QRLabel6: TQRLabel;
    NogaObroki_K: TQRBand;
    QRShape3: TQRShape;
    QRLabel7: TQRLabel;
    GlavaObroki_V: TQRBand;
    QRLabel8: TQRLabel;
    NogaObroki_V: TQRBand;
    QRShape4: TQRShape;
    QRLabel11: TQRLabel;
    Sifra_Z: TQRDBText;
    Naziv_Z: TQRDBText;
    Kolicina_Z: TQRDBText;
    QRExpr1: TQRExpr;
    Sifra_K: TQRDBText;
    Naziv_K: TQRDBText;
    Kolicina_K: TQRDBText;
    QRExpr2: TQRExpr;
    SubDetail_Vecerje: TQRSubDetail;
    Sifra_V: TQRDBText;
    Naziv_V: TQRDBText;
    Kolicina_V: TQRDBText;
    QRExpr3: TQRExpr;
    procedure Naziv_obratePrint(sender: TObject; var Value: string);
    procedure Datum_odhodaPrint(sender: TObject; var Value: string);
    procedure QuickReportBeforePrint(Sender: TQuickRep;
      var PrintReport: Boolean);
    procedure QuickReportNeedData(Sender: TObject; var MoreData: Boolean);
  private
    { Private declarations }
    FPrvic : Boolean;
  public
    { Public declarations }
  end;

var
  QRKuhinja_obr: TQRKuhinja_obr;

  procedure TiskajPorociloKuhinji_Obroki;

implementation

uses DataListe;

{$R *.DFM}

procedure TiskajPorociloKuhinji_Obroki;
begin
  with QRKuhinja_obr do begin
    try
      QuickReport.Preview;
      {QuickReport.Print;}

    except
      QuickReport.QRPrinter.Free;
      QuickReport.QRPrinter := nil;
    end;
  end;
end;

procedure TQRKuhinja_obr.Naziv_obratePrint(sender: TObject;
  var Value: string);
begin
  with dmListe do
    Value := NazivObrata(TekociObrat);
end;

procedure TQRKuhinja_obr.Datum_odhodaPrint(sender: TObject;
  var Value: string);
begin
  with dmListe do
    Value := DateToStr(DatumDo);
end;

procedure TQRKuhinja_obr.QuickReportBeforePrint(Sender: TQuickRep;
  var PrintReport: Boolean);
begin
  FPrvic := true;
end;

procedure TQRKuhinja_obr.QuickReportNeedData(Sender: TObject;
  var MoreData: Boolean);
begin
  MoreData := FPrvic;
  FPrvic := False;
end;

end.
