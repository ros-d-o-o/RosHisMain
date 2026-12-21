unit FormCheckInOut;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ComCtrls, ExtCtrls;

type
  TfrmCheckInOut = class(TForm)
    pnlGlava: TPanel;
    pnlGumbi: TPanel;
    StatusBar1: TStatusBar;
    Label2: TLabel;
    EditTelefon: TEdit;
    btnCheckIn: TSpeedButton;
    btnCheckOut: TSpeedButton;
    BitBtn1: TBitBtn;
    btnKab_1: TSpeedButton;
    btnKab_2: TSpeedButton;
    btnKab_3: TSpeedButton;
    btnKab_4: TSpeedButton;
    btnKab_5: TSpeedButton;
    btnKab_6: TSpeedButton;
    btnKab_7: TSpeedButton;
    btnKab_8: TSpeedButton;
    Label1: TLabel;
    EditIme: TEdit;
    procedure btnKab_1Click(Sender: TObject);
    procedure btnKab_2Click(Sender: TObject);
    procedure btnKab_3Click(Sender: TObject);
    procedure btnKab_4Click(Sender: TObject);
    procedure btnKab_5Click(Sender: TObject);
    procedure btnKab_6Click(Sender: TObject);
    procedure btnKab_7Click(Sender: TObject);
    procedure btnKab_8Click(Sender: TObject);
    procedure btnCheckInClick(Sender: TObject);
    procedure btnCheckOutClick(Sender: TObject);
    procedure EditTlefonChange(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure EditImeChange(Sender: TObject);
  private
    { Private declarations }
    Telefon : LongInt;
    ImeG : string;
  public
    { Public declarations }
  end;

var
  frmCheckInOut: TfrmCheckInOut;

implementation

uses DataCheckPTT, Global_params, OdjavaGlob;

{$R *.DFM}

procedure TfrmCheckInOut.btnKab_1Click(Sender: TObject);
begin
  Telefon := Kabina_1_prm;
  EditTelefon.Text := IntToStr(Kabina_1_prm);
end;

procedure TfrmCheckInOut.btnKab_2Click(Sender: TObject);
begin
  Telefon := Kabina_2_prm;
  EditTelefon.Text := IntToStr(Kabina_2_prm);
end;

procedure TfrmCheckInOut.btnKab_3Click(Sender: TObject);
begin
  Telefon := Kabina_3_prm;
  EditTelefon.Text := IntToStr(Kabina_3_prm);
end;

procedure TfrmCheckInOut.btnKab_4Click(Sender: TObject);
begin
  Telefon := Kabina_4_prm;
  EditTelefon.Text := IntToStr(Kabina_4_prm);
end;

procedure TfrmCheckInOut.btnKab_5Click(Sender: TObject);
begin
  Telefon := Kabina_5_prm;
  EditTelefon.Text := IntToStr(Kabina_5_prm);
end;

procedure TfrmCheckInOut.btnKab_6Click(Sender: TObject);
begin
  Telefon := Kabina_6_prm;
  EditTelefon.Text := IntToStr(Kabina_6_prm);
end;

procedure TfrmCheckInOut.btnKab_7Click(Sender: TObject);
begin
  Telefon := Kabina_7_prm;
  EditTelefon.Text := IntToStr(Kabina_7_prm);
end;

procedure TfrmCheckInOut.btnKab_8Click(Sender: TObject);
begin
  Telefon := Kabina_8_prm;
  EditTelefon.Text := IntToStr(Kabina_8_prm);
end;

procedure TfrmCheckInOut.btnCheckInClick(Sender: TObject);
begin
  if SporociloPotrdi('Potrdi vklop izbranega telefona!') then
    dmCheckPTT.SprostiTelefonskoStevilko(Telefon,ImeG);
end;

procedure TfrmCheckInOut.btnCheckOutClick(Sender: TObject);
begin
  if SporociloPotrdi('Potrdi izklop izbranega telefona!') then
    dmCheckPTT.ZakleniTelefonskoStevilko(Telefon,'');
end;

procedure TfrmCheckInOut.EditTlefonChange(Sender: TObject);
begin
  Telefon := StrToInt(EditTelefon.Text);
end;

procedure TfrmCheckInOut.EditImeChange(Sender: TObject);
begin
  ImeG := EditIme.Text;
end;

procedure TfrmCheckInOut.FormShow(Sender: TObject);
begin
  EditTelefon.Text := '0';
  EditIme.Text := '';
  ActiveControl := EditTelefon;
end;

procedure TfrmCheckInOut.FormCreate(Sender: TObject);
begin
  btnKab_1.Visible := Kabina_1_prm <> 0;
  btnKab_1.Enabled := Kabina_1_prm <> 0;
  btnKab_2.Visible := Kabina_2_prm <> 0;
  btnKab_2.Enabled := Kabina_2_prm <> 0;
  btnKab_3.Visible := Kabina_3_prm <> 0;
  btnKab_3.Enabled := Kabina_3_prm <> 0;
  btnKab_4.Visible := Kabina_4_prm <> 0;
  btnKab_4.Enabled := Kabina_4_prm <> 0;
  btnKab_5.Visible := Kabina_5_prm <> 0;
  btnKab_5.Enabled := Kabina_5_prm <> 0;
  btnKab_6.Visible := Kabina_6_prm <> 0;
  btnKab_6.Enabled := Kabina_6_prm <> 0;
  btnKab_7.Visible := Kabina_7_prm <> 0;
  btnKab_7.Enabled := Kabina_7_prm <> 0;
  btnKab_8.Visible := Kabina_8_prm <> 0;
  btnKab_8.Enabled := Kabina_8_prm <> 0;

  if (btnKab_1.Visible) AND (Kabina_1_N_prm<>'') then
    btnKab_1.Caption := Kabina_1_N_prm;
  if (btnKab_2.Visible) AND (Kabina_2_N_prm<>'') then
    btnKab_2.Caption := Kabina_2_N_prm;
  if (btnKab_3.Visible) AND (Kabina_3_N_prm<>'') then
    btnKab_3.Caption := Kabina_3_N_prm;
  if (btnKab_4.Visible) AND (Kabina_4_N_prm<>'') then
    btnKab_4.Caption := Kabina_4_N_prm;
  if (btnKab_5.Visible) AND (Kabina_5_N_prm<>'') then
    btnKab_5.Caption := Kabina_5_N_prm;
  if (btnKab_6.Visible) AND (Kabina_6_N_prm<>'') then
    btnKab_6.Caption := Kabina_6_N_prm;
  if (btnKab_7.Visible) AND (Kabina_7_N_prm<>'') then
    btnKab_7.Caption := Kabina_7_N_prm;
  if (btnKab_8.Visible) AND (Kabina_8_N_prm<>'') then
    btnKab_8.Caption := Kabina_8_N_prm;
end;

end.
