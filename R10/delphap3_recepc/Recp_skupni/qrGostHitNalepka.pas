unit qrGostHitNalepka;

interface

uses
  Windows, SysUtils, Messages, Classes, Graphics, Controls, StdCtrls, ExtCtrls, 
  Forms, Quickrpt, QRCtrls, EanDBQr, EanQR, Db, Dialogs;

type
  TqrNalepka = class(TQuickRep)
    Veljavnost: TQRLabel;
    Soba: TQRLabel;
    Storitev: TQRLabel;
    Lnaziv: TQRLabel;
    Barkoda: TQrEan;
    lVeljavnost: TQRLabel;
    lStoritev: TQRLabel;
    lSoba: TQRLabel;
    Lime: TQRLabel;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    procedure qrNalepkaBeforePrint(Sender: TQuickRep;
      var PrintReport: Boolean);
  private

  public

  end;

var
  qrNalepka: TqrNalepka;

implementation

uses
  FormSQL;


{$R *.DFM}

procedure TqrNalepka.qrNalepkaBeforePrint(Sender: TQuickRep;
  var PrintReport: Boolean);
begin
(*
  lsoba.caption:='Soba št.:  1104';
  lstoritev.caption:='Storitev : Polpenzion 2pp';
  lVeljavnost.caption:='Veljavnost od: '+DateToStr(date)+'  do: '+DateToStr(date+7);
  ls2.caption:='Storitev : Polpenzion 2pp';
*)
  QRLabel1.Caption := ' ';

end;

end.
