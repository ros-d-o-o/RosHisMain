{ QuickReport list template }

unit FormQR_Sporocila;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, Qrctrls, quickrpt, DB, ExtCtrls, QRPDFFilt;

type
  TQR_Sporocila = class(TQuickRep)
    DetailBand1: TQRBand;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    SobaGosta: TQRDBText;
    PageHeaderBand1: TQRBand;
    Naslov: TQRLabel;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel3: TQRLabel;
    QRMemo1: TQRMemo;
    QRDateTime: TQRSysData;
    QRPDFFilter1: TQRPDFFilter;
    procedure QR_SporocilaBeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure QR_SporocilaNeedData(Sender: TObject; var MoreData: Boolean);
    procedure DetailBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
  private
    { Private declarations }
    FPrvic : Boolean;
  public
    { Public declarations }
  end;

var
  QR_Sporocila: TQR_Sporocila;

  procedure TiskajSporocilo;

implementation

uses
  DataBelezke;

{$R *.DFM}

procedure TiskajSporocilo;
begin
  with QR_Sporocila do begin
    try
      Preview;

    except
      QRPrinter.Free;
      QRPrinter := nil;
    end;
  end;
end;

procedure TQR_Sporocila.QR_SporocilaBeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
  FPrvic := true;
end;

procedure TQR_Sporocila.QR_SporocilaNeedData(Sender: TObject;
  var MoreData: Boolean);
begin
  MoreData := FPrvic;
  FPrvic := False;
end;

procedure TQR_Sporocila.DetailBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  if dmBelezke.sqlSporocila['OPIS']<>null then
    QRMemo1.Lines.Text := dmBelezke.sqlSporocila['OPIS']
  else
    QRMemo1.Lines.Text := '';
end;

end.
