unit FormSpremeniGeslo;

interface

uses
  Windows,Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls, Buttons, ExtCtrls;

type
  TfrmSpremeniGeslo = class(TForm)
    Panel1: TPanel;
    btnOk: TBitBtn;
    BitBtn2: TBitBtn;
    StatusBar1: TStatusBar;
    edStaroGeslo: TEdit;
    edNovoGeslo: TEdit;
    edKontrola: TEdit;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    procedure btnOkClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure edNovoGesloChange(Sender: TObject);
  private
    { Private declarations }
    FLahkoEnako: Boolean;
    FLahkoPrazno: Boolean;
  public
    { Public declarations }
    tekociuporabnik:Integer;
    function SpremembaGesla( Uporabnik:Integer;LahkoEnako, LahkoPrazno: Boolean): Boolean;

  end;

implementation

uses  unitprevod, globals, FormCitanjeOsebe;

{$R *.DFM}

function TfrmSpremeniGeslo.SpremembaGesla(Uporabnik:Integer;LahkoEnako, LahkoPrazno: Boolean): Boolean;
begin
  tekociuporabnik:=Uporabnik;
  edStaroGeslo.Text := '';
  edNovoGeslo.Text := '';
  edKontrola.Text := '';
  FLahkoEnako := LahkoEnako;
  FLahkoPrazno := LahkoPrazno;
  ActiveControl := edStaroGeslo;
  Result := ShowModal = mrOk;
end;

procedure TfrmSpremeniGeslo.btnOkClick(Sender: TObject);
var
  Staro, Novo1, Novo2: string;
begin
  Staro := Trim(edStaroGeslo.Text);
  Novo1 := Trim(edNovoGeslo.Text);
  Novo2 := Trim(edKontrola.Text);
  if not frmcitanjeosebe.GesliEnaki(Novo1, Novo2, True, True) then
  begin
    MessageBeep(0);
    ShowMessage('Error : input password !');
    edNovoGeslo.Text := '';
    edKontrola.Text := '';
    ActiveControl := edNovoGeslo;
    ModalResult := mrNone;
    Exit;
  end;
  if frmcitanjeosebe.GesliEnaki(Staro, Novo1, True, True) and not FLahkoEnako then { vneseno je geslo enako staremu }
  begin
    MessageBeep(0);
    ShowMessage('Error : New password=Old password  !');
    edNovoGeslo.Text := '';
    edKontrola.Text := '';
    ActiveControl := edNovoGeslo;
    ModalResult := mrNone;
    Exit;
  end;
  if (Novo1 = '') and not FLahkoPrazno then
  begin
    MessageBeep(0);
    ShowMessage('Error : Empty password !');
    edNovoGeslo.Text := '';
    edKontrola.Text := '';
    ActiveControl := edNovoGeslo;
    ModalResult := mrNone;
    Exit;
  end;
  if (Novo1 = '') and (Staro <> '') and FLahkoPrazno then
  begin
    if Application.MessageBox('Empty password ? ', 'Warning',
      MB_ICONINFORMATION + MB_YESNO) <> IDYES then
    begin
      ActiveControl := edNovoGeslo;
      ModalResult := mrNone;
      Exit;
    end;
  end;
  if FrmCitanjeOsebe.SpremeniGeslo(tekociuporabnik,Staro, Novo1) <> 0 then
  begin
    MessageBeep(0);
    ShowMessage('Wrong Password !');
    edStaroGeslo.Text := '';
    edNovoGeslo.Text := '';
    edKontrola.Text := '';
    ModalResult := mrNone;
    ActiveControl := edStaroGeslo;
  end;
end;

procedure TfrmSpremeniGeslo.FormShow(Sender: TObject);
begin
(*
  if nislovenija then
    PrevediFormo(self);
    *)
end;

procedure TfrmSpremeniGeslo.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin                        { if it's an enter key }
    Key := #0;                                   { eat enter key }
    Perform(WM_NEXTDLGCTL, 0, 0);                { move to next control }
  end;
end;

procedure TfrmSpremeniGeslo.edNovoGesloChange(Sender: TObject);
begin
  if Length(edNovoGeslo.text)>= 1 then
    if edNovoGeslo.text[1] in ['B','b'] then begin
      ShowMessage('èrka B ali b ni dovoljena na prvem mestu !');
      edNovoGeslo.text:='';
    end;
end;

end.

