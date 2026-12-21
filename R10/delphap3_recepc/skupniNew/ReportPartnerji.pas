unit ReportPartnerji;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ReportOsnova, quickrpt, Qrctrls, ExtCtrls;

type
  TQRpartnerji = class(TQRosnova)
    QRDBText1: TQRDBText;
    QRSysData3: TQRSysData;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRShape1: TQRShape;
    QRShape2: TQRShape;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRDBText6: TQRDBText;
    QRLabel6: TQRLabel;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRLabel7: TQRLabel;
    procedure QRDBText4Print(sender: TObject; var Value: String);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  QRpartnerji: TQRpartnerji;

implementation

uses DataPartnerji;

{$R *.DFM}

procedure TQRpartnerji.QRDBText4Print(sender: TObject; var Value: String);
begin
  inherited;
  if dmPartnerji.tblPartnerjiNAZIVPOSTA.AsString='' then
     Value:=dmPartnerji.tblPartnerjiNazivPoste.AsString;
end;

end.
