unit FormIzbiraBox;

interface

uses
  Windows,Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls;

type
  TfrmIzbiraBox = class(TForm)
    lblSporocilo: TLabel;
    btnAll: TBitBtn;
    btnCancel: TBitBtn;
    btnDeli: TBitBtn;
    Image1: TImage;
    btnRac: TBitBtn;
    btnDob: TBitBtn;
    btnB: TBitBtn;
    btnT: TBitBtn;
    btnD: TBitBtn;
  private
    { Private declarations }
  public
    { Public declarations }
    function Prenos_Izbira : integer;
    function Racun_Dobavnica_Izbira : integer;
    function VrstaSroritve_Izbira : integer;
  end;

var
  frmIzbiraBox: TfrmIzbiraBox;

implementation

uses Global_params, UnitPrevod;

{$R *.DFM}

function TfrmIzbiraBox.Prenos_Izbira : integer;
var
  Izhod : Integer;
begin
  Result := 0;
  if Prevedi_prm then
    lblSporocilo.Caption := PrevedenTekst('Prebacijanje usluge v drugi raèun?')
  else
    lblSporocilo.Caption := PrevedenTekst('Prenos storitve v drugi deljeni raèun?');

  btnB.Visible := false;
  btnT.Visible := false;
  btnD.Visible := false;
  btnB.Enabled := false;
  btnT.Enabled := false;
  btnD.Enabled := false;

  btnAll.Visible := true;
  btnDeli.Visible := true;
  btnAll.Enabled := true;
  btnDeli.Enabled := true;

  btnRac.Visible := false;
  btnDob.Visible := false;
  btnRac.Enabled := false;
  btnDob.Enabled := false;

  Izhod := ShowModal;
  case Izhod of
    mrAll   : Result := 1;
    mrRetry : Result := 2;
    else      Result := 0;
  end;
end;

function TfrmIzbiraBox.Racun_Dobavnica_Izbira : integer;
var
  Izhod : Integer;
begin
  Result := 0;
  lblSporocilo.Caption := PrevedenTekst('Oblika plaèila na raèunu ni definirana. PODAJ!');

  btnB.Visible := false;
  btnT.Visible := false;
  btnD.Visible := false;
  btnB.Enabled := false;
  btnT.Enabled := false;
  btnD.Enabled := false;

  btnAll.Visible := false;
  btnDeli.Visible := false;
  btnAll.Enabled := false;
  btnDeli.Enabled := false;

  btnRac.Visible := true;
  btnDob.Visible := true;
  btnRac.Enabled := true;
  btnDob.Enabled := true;

  Izhod := ShowModal;
  case Izhod of
    mrAll   : Result := 1;
    mrRetry : Result := 2;
    else      Result := 0;
  end;
end;

function TfrmIzbiraBox.VrstaSroritve_Izbira : integer;
var
  Izhod : Integer;
begin
  Result := 0;
  lblSporocilo.Caption := PrevedenTekst('Izbira vrste storitve. PODAJ!');

  btnB.Visible := true;
  btnT.Visible := true;
  btnD.Visible := true;
  btnB.Enabled := true;
  btnT.Enabled := true;
  btnD.Enabled := true;

  btnAll.Visible := false;
  btnDeli.Visible := false;
  btnAll.Enabled := false;
  btnDeli.Enabled := false;

  btnRac.Visible := false;
  btnDob.Visible := false;
  btnRac.Enabled := false;
  btnDob.Enabled := false;

  ActiveControl := btnCancel;

  Izhod := ShowModal;
  case Izhod of
    mrAll   : Result := 1;
    mrRetry : Result := 2;
    mrIgnore: Result := 3;
    else      Result := 0;
  end;
end;

end.
