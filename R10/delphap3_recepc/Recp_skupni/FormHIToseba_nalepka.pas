unit FormHIToseba_nalepka;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, QuickRpt, QRCtrls, psReportQuick ;

type
  TfrmHIToseba_nalepka = class(TForm)
    qrNalepka: TQuickRep;
    PageHeaderBand1: TQRBand;
    Lnaziv: TQRLabel;
    Lime: TQRLabel;
    Soba: TQRLabel;
    Storitev: TQRLabel;
    Veljavnost: TQRLabel;
    lSoba: TQRLabel;
    lStoritev: TQRLabel;
    lVeljavnost: TQRLabel;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    Barkoda: TpsQrBarcode;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    procedure qrNalepkaBeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmHIToseba_nalepka: TfrmHIToseba_nalepka;

implementation

{$R *.dfm}

procedure TfrmHIToseba_nalepka.qrNalepkaBeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
  QRLabel1.Caption := ' ';
end;

end.
