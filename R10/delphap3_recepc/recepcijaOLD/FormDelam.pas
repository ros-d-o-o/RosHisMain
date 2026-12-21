unit FormDelam;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ComCtrls;

type
  TfrmDelam = class(TForm)
    lblSporocilo: TLabel;
    StatusBar1: TStatusBar;
    btnZapri: TBitBtn;
    procedure btnZapriClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure Prikaz(const Spor:string);
    procedure Zapri;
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

procedure TfrmDelam.Zapri;
begin
  if Visible then
    Close;
end;

procedure TfrmDelam.btnZapriClick(Sender: TObject);
begin
  Close;
end;

end.
