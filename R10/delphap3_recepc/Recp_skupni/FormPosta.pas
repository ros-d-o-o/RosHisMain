unit FormPosta;

interface

uses
  Windows,Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls;

type
  TfrmPosta = class(TForm)
    pnlGlava: TPanel;
    pnlButtons: TPanel;
    btnOk: TBitBtn;
    btnCancel: TBitBtn;
    Label1: TLabel;
    Label2: TLabel;
    edSifra: TEdit;
    edNaziv: TEdit;
    procedure edSifraExit(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
    Novi : boolean;
  public
    { Public declarations }
    function DodajPosto(var Sif,Naz : string) : boolean;
  end;

var
  frmPosta: TfrmPosta;

implementation

uses UnitListeREC, DataSQL;

{$R *.DFM}

function TfrmPosta.DodajPosto(var Sif,Naz : string) : boolean;
begin
  edSifra.Text := '';
  edNaziv.Text := '';
  ActiveControl := edSifra;

  Result := ShowModal = mrOK;

  if Result then begin
    Sif := edSifra.Text;
    Naz := edNaziv.Text;
    if Novi then begin
      DmSql.exec('INSERT INTO POSTA (POSTA_ID, NAZIVPOSTA)'+
                 ' VALUES ('+#39+edSifra.Text+#39+','+#39+edNaziv.Text+#39+')','DBRECEPC');
    end
    else begin
      DmSql.exec('UPDATE POSTA SET NAZIVPOSTA = '+#39+edNaziv.Text+#39+
                 ' WHERE POSTA_ID = '+#39+edSifra.Text+#39,'DBRECEPC');
    end;
  end;
end;

procedure TfrmPosta.edSifraExit(Sender: TObject);
var
  Naziv : string;
begin
  Naziv := NazivPoste(edSifra.text);

  Novi := Naziv = '';

  if not Novi then
    edNaziv.Text := Naziv
  else
    edNaziv.Text := '';
end;

procedure TfrmPosta.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if (Key = #13) then begin           { if it's an enter key }
    Key := #0;                                   { eat enter key }
    Perform(WM_NEXTDLGCTL, 0, 0);                { move to next control }
  end;
end;

end.
