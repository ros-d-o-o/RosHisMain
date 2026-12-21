unit FormQRPartnerPopusti;

// QuickReport simple list
// - Connect a datasource to the QuickReport component
// - Put QRDBText components on the Detail band

interface

uses
  Windows,Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ExtCtrls, quickrpt, Qrctrls;

type
  TQRPartnerPopust = class(TForm)
    PageHeader: TQRBand;
    PageNumber: TQRSysData;
    Naslov: TQRLabel;
    QRShape1: TQRShape;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel4: TQRLabel;
    Detail: TQRBand;
    ImeGosta: TQRDBText;
    DatumRojstva: TQRDBText;
    KrajRojstva: TQRDBText;
    PageFooter: TQRBand;
    QRDateTime: TQRSysData;
    QuickReport: TQuickRep;
    QRDBText1: TQRDBText;
    QRGroup1: TQRGroup;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRBand1: TQRBand;
    QRLabel3: TQRLabel;
    QRShape2: TQRShape;
    QRDBText5: TQRDBText;
    QRLabel5: TQRLabel;
    QRDBText6: TQRDBText;
    QRLabel6: TQRLabel;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  QRPartnerPopust: TQRPartnerPopust;

  procedure TiskajPartnerPopust;

implementation

uses UnitPrevod, FormDodajPartnerPopusti;

{$R *.DFM}

procedure TiskajPartnerPopust;
begin
  with QRPartnerPopust do begin

    if frmDodajPartner_P.ID_oper=0 then
      Naslov.Caption := PrevedenTekst('POVEZAVA PARTNER - POPUST')
    else
      Naslov.Caption := PrevedenTekst('POVEZAVA GOST - POPUST');


    try
      QuickReport.Preview;
      {QuickReport.Print;}

    except
      QuickReport.QRPrinter.Free;
      QuickReport.QRPrinter := nil;
    end;
  end;
end;

end.
