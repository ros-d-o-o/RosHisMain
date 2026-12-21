unit Unit2;

interface

uses
  Windows, SysUtils, Messages, Classes, Graphics, Controls, StdCtrls, ExtCtrls, 
  Forms, Quickrpt, QRCtrls, EanDBQr, EanQR, Db, Dialogs;

type
  TqrNalepka = class(TQuickRep)
    lStoritev: TQRLabel;
    lVeljavnost: TQRLabel;
    lSoba: TQRLabel;
    ls2: TQRLabel;
    Lnaziv: TQRLabel;
    Barkoda: TQrEan;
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
end;

end.
