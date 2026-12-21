unit DialogPlahta_DP;

interface

uses
  Windows,Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ExtCtrls, Buttons, ComCtrls, checklst;

type
  TdlgPlahta_DP = class(TForm)
    pnlGumbi: TPanel;
    BitBtn1: TBitBtn;
    Panel1: TPanel;
    Label1: TLabel;
    cb_P: TCheckBox;
    cb_R: TCheckBox;
    cb_RF: TCheckBox;
    cb_Z: TCheckBox;
    cb_B: TCheckBox;
    cb_N: TCheckBox;
    Panel2: TPanel;
    rgSkup: TRadioGroup;
    Label2: TLabel;
    BitBtn2: TBitBtn;
    Panel3: TPanel;
    Panel4: TPanel;
    edVisina: TEdit;
    udVisina: TUpDown;
    Label3: TLabel;
    btn_min: TSpeedButton;
    btn_max: TSpeedButton;
    rgKat: TRadioGroup;
    Label4: TLabel;
    Label5: TLabel;
    btn_minC: TSpeedButton;
    edSirina: TEdit;
    udSirina: TUpDown;
    btn_maxC: TSpeedButton;
    Panel5: TPanel;
    Label6: TLabel;
    cbStatusiRez: TCheckListBox;
    cbBarve: TCheckBox;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btn_maxClick(Sender: TObject);
    procedure btn_minClick(Sender: TObject);
    procedure rgKatClick(Sender: TObject);
    procedure edVisinaChange(Sender: TObject);
    procedure btn_minCClick(Sender: TObject);
    procedure btn_maxCClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dlgPlahta_DP: TdlgPlahta_DP;

implementation

uses DialogPlahta, DialogKriterijRezervacije, Global_params;

{$R *.DFM}

procedure TdlgPlahta_DP.FormShow(Sender: TObject);
begin
  dlgPlahta_DP.Left := dlgPlahta.Left + dlgPlahta.Panel18.Left;
  dlgPlahta_DP.Top := dlgPlahta.Top + 100;

  cb_P.Checked := dlgPlahta.ShowPrijave;
  cb_R.Checked := dlgPlahta.ShowRezerv;
  cb_RF.Checked := dlgPlahta.ShowRezervF;
  cb_Z.Checked := dlgPlahta.ShowZakup;
  cb_B.Checked := dlgPlahta.ShowBlok;
  cb_N.Checked := dlgPlahta.ShowNeupor;
  cbBarve.Checked := dlgPlahta.ShowBarve;

  if dlgPlahta.ShowOnlySkup then
    rgSkup.ItemIndex := 1
  else
    rgSkup.ItemIndex := 0;

  rgKat.ItemIndex := dlgPlahta.PoKategorijah;

  udVisina.Position := dlgPlahta.mreza.DefaultRowHeight;
  udSirina.Position := dlgPlahta.mreza.DefaultColWidth;

  ActiveControl := cb_P;

end;

procedure TdlgPlahta_DP.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if dlgPlahta_DP.ModalResult = mrOk then begin
    dlgPlahta.ShowPrijave := cb_P.Checked;
    dlgPlahta.ShowRezerv := cb_R.Checked;
    dlgPlahta.ShowRezervF := cb_RF.Checked;
    dlgPlahta.ShowZakup := cb_Z.Checked;
    dlgPlahta.ShowBlok := cb_B.Checked;
    dlgPlahta.ShowNeupor := cb_N.Checked;

    dlgPlahta.ShowBarve := cbBarve.Checked;

    dlgPlahta.ShowOnlySkup := rgSkup.ItemIndex = 1;

    dlgPlahta.PoKategorijah := rgKat.ItemIndex;

    dlgPlahta.mreza.DefaultRowHeight := udVisina.Position;
    dlgPlahta.mreza.DefaultColWidth := udSirina.Position;

  end;
end;

procedure TdlgPlahta_DP.btn_maxClick(Sender: TObject);
begin
  udVisina.Position := udVisina.Max;
end;

procedure TdlgPlahta_DP.btn_minClick(Sender: TObject);
begin
  udVisina.Position := udVisina.Min;
end;

procedure TdlgPlahta_DP.rgKatClick(Sender: TObject);
begin
  if (rgKat.ItemIndex = 0) AND (udVisina.Position < 10) then
    udVisina.Position := 10;
end;

procedure TdlgPlahta_DP.edVisinaChange(Sender: TObject);
begin
  if (rgKat.ItemIndex = 0) AND (udVisina.Position < 10) then
    udVisina.Position := 10;
end;

procedure TdlgPlahta_DP.btn_minCClick(Sender: TObject);
begin
  udSirina.Position := udSirina.Min;
end;

procedure TdlgPlahta_DP.btn_maxCClick(Sender: TObject);
begin
  udSirina.Position := udSirina.Max;
end;

procedure TdlgPlahta_DP.FormCreate(Sender: TObject);
var
  I : integer;
begin
  cbStatusiRez.Clear;

  for I:=0 to dlgKriterijRezervacije.cbStatus.Items.Count-2 do begin

    cbStatusiRez.Items.Add(dlgKriterijRezervacije.cbStatus.Items.Strings[I]);
    cbStatusiRez.Checked[I] := true;
  end;

  if Recepcija_prm = 'BLED_GHT' then begin
    cbStatusiRez.Checked[5] := false; // - W : neobvezna ponudba
    cbStatusiRez.Checked[6] := false; // - X : Zavrn. povpraševanje
  end;

end;

end.
