unit Main;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ComCtrls, ExtCtrls;

type
  TFrmMain = class(TForm)
    Button1: TButton;
    Button2: TButton;
    Button3: TButton;
    BitBtn1: TBitBtn;
    StatusBar1: TStatusBar;
    pnlGlava: TPanel;
    cbObrat: TComboBox;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cbObratChange(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmMain: TFrmMain;

implementation

uses Rezervacije, RecpGlob, Global_params, AppGlob, FormCitanjeOsebe{, PrikazParametrov};

{$R *.DFM}

procedure TFrmMain.Button1Click(Sender: TObject);
begin
  Rezervacije.HitraRezervacija(TekociObrat);
end;

procedure TFrmMain.Button2Click(Sender: TObject);
begin
  Rezervacije.PocasnaRezervacija(TekociObrat);
end;

procedure TFrmMain.Button3Click(Sender: TObject);
begin
  Rezervacije.SeznamRezervacij(TekociObrat);
end;

procedure TFrmMain.FormShow(Sender: TObject);

  function PrivilegijOK : boolean;
  begin
    Result := true;

    if AppGlob.Privilegiji <> '' then
      Result := AppGlob.Privilegiji[1] <> 'S';
  end;

begin
  Rezervacije.Inicializacija;

//  Form2.ShowModal;
  if not frmCitanjeOsebe.PrecitajOsebo(appglob.Uporabnik,Preverigeslo_prm) then
    Application.Terminate
  else begin
    Button1.Enabled := PrivilegijOK;
    Button2.Enabled := PrivilegijOK;

    Glob_PopustGost := true;
    Glob_PrebukiranjeRez := true;
    Glob_PlacilaRezerv := true;
  end;

//  Form2.ShowModal;

  with cbObrat do
    begin
      Items.Assign(SeznamObratov);
      cbObrat.ItemIndex := PozicijaObrata(RecpGlob.TekociObrat);
    end;
end;

procedure TFrmMain.cbObratChange(Sender: TObject);
begin
  RecpGlob.TekociObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
end;

procedure TFrmMain.FormCreate(Sender: TObject);
begin
  InicializirajGlobalneParametre;
end;

end.
