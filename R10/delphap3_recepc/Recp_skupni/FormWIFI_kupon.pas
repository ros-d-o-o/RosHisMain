unit FormWIFI_kupon;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, QuickRpt, QRCtrls, psReportQuick ;

type
  TfrmWIFI_kupon = class(TForm)
    qrNalepka: TQuickRep;
    PageHeaderBand1: TQRBand;
    Lnaziv: TQRLabel;
    Lime: TQRLabel;
    Soba: TQRLabel;
    Storitev: TQRLabel;
    Veljavnost: TQRLabel;
    lUN: TQRLabel;
    lPW: TQRLabel;
    lVeljavnost: TQRLabel;
    QRLabel1: TQRLabel;
    lDate: TQRLabel;
    lPrice: TQRLabel;
    LImeG: TQRLabel;
    Opomba1: TQRLabel;
    Opomba2: TQRLabel;
    Opomba3: TQRLabel;
    procedure qrNalepkaBeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmWIFI_kupon: TfrmWIFI_kupon;

implementation

{$R *.dfm}

procedure TfrmWIFI_kupon.qrNalepkaBeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
{  qrNalepka.Page.Width := 84.93;
  qrNalepka.Page.Length := 169.86;
  qrNalepka.Page.Orientation :=}
end;

end.
