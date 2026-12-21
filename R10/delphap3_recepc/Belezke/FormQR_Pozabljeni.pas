{ QuickReport list template }

unit FormQR_Pozabljeni;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, Qrctrls, quickrpt, DB, ExtCtrls, QRPDFFilt;

type
  TQR_Pozabljeni = class(TQuickRep)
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
    NaslovGosta: TQRLabel;
    KrajGosta: TQRLabel;
    QRLabel5: TQRLabel;
    QRDBText3: TQRDBText;
    QRLabel6: TQRLabel;
    QRDBText4: TQRDBText;
    QRLabel7: TQRLabel;
    QRDBText5: TQRDBText;
    QRLabel8: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel10: TQRLabel;
    Naziv_obrate: TQRLabel;
    QRPDFFilter1: TQRPDFFilter;
    procedure QR_SporocilaBeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure QR_SporocilaNeedData(Sender: TObject; var MoreData: Boolean);
    procedure DetailBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure Naziv_obratePrint(sender: TObject; var Value: String);
  private
    { Private declarations }
    FPrvic : Boolean;
  public
    { Public declarations }
  end;

var
  QR_Pozabljeni: TQR_Pozabljeni;

  procedure TiskajPozabljene;

implementation

uses
  DataBelezke, UnitListeREC;

{$R *.DFM}

procedure TiskajPozabljene;
begin
  with QR_Pozabljeni do begin
    try
      Preview;

    except
      QRPrinter.Free;
      QRPrinter := nil;
    end;
  end;
end;

procedure TQR_Pozabljeni.QR_SporocilaBeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
  FPrvic := true;
end;

procedure TQR_Pozabljeni.QR_SporocilaNeedData(Sender: TObject;
  var MoreData: Boolean);
begin
  MoreData := FPrvic;
  FPrvic := False;
end;

procedure TQR_Pozabljeni.DetailBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
var
  Naziv,Priimek,Ime,naslov,kraj,rojen,opomba:string;
  drzava:integer;
  Spol,Dokum:string;
begin
  NaslovGosta.Caption := '';
  KrajGosta.Caption := '';

  if dmBelezke.sqlPozabljeniGOST_ID.AsFloat <> 0 then
    if PodatkiGosta(dmBelezke.sqlPozabljeniGOST_ID.AsFloat,
                    Naziv,Priimek,Ime,naslov,kraj,rojen,opomba, drzava, Spol,Dokum) then begin
      NaslovGosta.Caption := naslov;
      KrajGosta.Caption := kraj;
    end;

  if dmBelezke.sqlPozabljeni['OPOMBA']<>null then
    QRMemo1.Lines.Text := dmBelezke.sqlPozabljeni['OPOMBA']
  else
    QRMemo1.Lines.Text := '';

  if dmBelezke.sqlPozabljeni['OPIS']<>null then
    QRMemo1.Lines.Text := QRMemo1.Lines.Text + dmBelezke.sqlPozabljeni['OPIS'];
end;

procedure TQR_Pozabljeni.Naziv_obratePrint(sender: TObject;
  var Value: String);
begin
  with dmBelezke do
    Value := NazivObrata(TekociObrat);
end;

end.
