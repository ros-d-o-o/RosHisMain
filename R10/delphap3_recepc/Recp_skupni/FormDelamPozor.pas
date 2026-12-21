unit FormDelamPozor;

interface

uses
  Windows,Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons;

type
  TfrmDelamPozor = class(TForm)
    lblSporocilo: TLabel;
    btnDelam: TBitBtn;
  private
    { Private declarations }
  public
    { Public declarations }
    procedure PrikazDelam(const Spor:string);
    procedure PrikazOpozorilo(const Spor,Delam:string);
  end;

var
  frmDelamPozor: TfrmDelamPozor;

implementation

uses UnitPrevod;

{$R *.DFM}

procedure TfrmDelamPozor.PrikazDelam(const Spor:string);
begin
  lblSporocilo.Caption :=  PrevedenTekst(Spor)+' - '+PrevedenTekst('prosim poèakajte !');
  Show;
  Repaint;
end;

procedure TfrmDelamPozor.PrikazOpozorilo(const Spor,Delam:string);
begin
  lblSporocilo.Caption :=  PrevedenTekst(Spor);
  btnDelam.Caption := PrevedenTekst(Delam);
  Show;
  Repaint;
end;

end.
