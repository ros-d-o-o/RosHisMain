unit FormNapitnina;

interface

uses
  Windows,Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, DBCtrls, Vcl.Mask, vcl.Wwdbedit, vcl.Wwdotdot,
  vcl.Wwdbcomb;

type
  TfrmNapitnina = class(TForm)
    Panel1: TPanel;
    BtnOK: TBitBtn;
    BtnCancel: TBitBtn;
    Panel2: TPanel;
    Label14: TLabel;
    edNapitnina: TDBEdit;
    Label1: TLabel;
    TIP_Placila: TwwDBComboBox;
    Label2: TLabel;
    procedure FormShow(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
  public
    { Public declarations }
    function ObdelajNapitnino : boolean;
  end;

var
  frmNapitnina: TfrmNapitnina;

implementation

uses FormOdjava, UnitPrevod, DataOdjava;

{$R *.DFM}


function TfrmNapitnina.ObdelajNapitnino : boolean;
begin
  if (dmOdjava.tblRacuniN_ZNESEK.AsFloat = 0) and (dmOdjava.tblRacuniN_POTRDITEV.AsString = '') and (dmOdjava.tblRacuniSTATUS.AsInteger <> 3) and
     (dmOdjava.tblRacuniF_OZNAKA_DU.AsString <> '') and (dmOdjava.tblRacuniDATUM_RACUNA.AsDateTime >= Now - 2) then begin

    dmOdjava.tblRacuni.Edit;

    BtnOK.Enabled := true;
  end
  else begin
    BtnOK.Enabled := false;
  end;

  Result := ShowModal = mrOK;

  if Result {and (MessageDlg(PrevedenTekst('Potrdi vpis vrednosti napitnine?'),mtConfirmation,[mbYes,mbNo],0)=mrYes)} then begin
    if (dmOdjava.tblRacuniN_DATUMURA.AsString = '30.12.1899') OR
       (dmOdjava.tblRacuniN_DATUMURA.AsString = '')then
      dmOdjava.tblRacuniN_DATUMURA.AsDateTime := Now;
    dmOdjava.tblRacuni.Post;
  end
  else
    dmOdjava.tblRacuni.Cancel;
end;

procedure TfrmNapitnina.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin                        { if it's an enter key }
    Key := #0;                                   { eat enter key }
    Perform(WM_NEXTDLGCTL, 0, 0);                { move to next control }
  end;
end;

procedure TfrmNapitnina.FormShow(Sender: TObject);
begin
  frmNapitnina.Top := frmOdjava.ScrolVsebina.Top + 40;
  dmOdjava.OpombaStorno := '';

  ActiveControl := edNapitnina;
end;

procedure TfrmNapitnina.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
begin
  CanClose := not ((ModalResult = mrOk) and ((dmOdjava.tblRacuniN_ZNESEK.AsFloat = 0) or (dmOdjava.tblRacuniN_PLACILO.AsString = '')));

  if CanClose and (ModalResult = mrOk) then
    CanClose := (MessageDlg(PrevedenTekst('Potrdi vpis vrednosti napitnine?'),mtConfirmation,[mbYes,mbNo],0)=mrYes);

end;

end.
