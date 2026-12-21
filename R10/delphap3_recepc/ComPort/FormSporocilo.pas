unit FormSporocilo;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls;

type
  TfrmSporocilo = class(TForm)
    lblSporocilo: TLabel;
  private
    { Private declarations }
  public
    { Public declarations }
    procedure Sporocilo(const Spor:string);
  end;

var
  frmSporocilo: TfrmSporocilo;

implementation

{$R *.DFM}

procedure TfrmSporocilo.Sporocilo(const Spor:string);
begin
  lblSporocilo.Caption := Spor;
  Show;
end;

end.
