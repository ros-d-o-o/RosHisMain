unit FormDelam;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons;

type
  TfrmDelam = class(TForm)
    lblSporocilo: TLabel;
    BitBtn1: TBitBtn;
  private
    { Private declarations }
  public
    { Public declarations }
    procedure Prikaz(const Spor:string);
  end;

var
  frmDelam: TfrmDelam;

implementation

{$R *.DFM}

procedure TfrmDelam.Prikaz(const Spor:string);
begin
  lblSporocilo.Caption :=  Spor+' - prosim poèakajte !';
  Show;
  Repaint;
end;

end.
