unit MenuRezv;

interface

uses
  Windows,Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ComCtrls, ExtCtrls;

type
  TfrmMenuRcp = class(TForm)
    Button1: TButton;
    Button2: TButton;
    Button3: TButton;
    BitBtn1: TBitBtn;
    StatusBar1: TStatusBar;
    pnlGlava: TPanel;
    cbObrat: TComboBox;
    Button4: TButton;
    Button5: TButton;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure cbObratChange(Sender: TObject);
    procedure Button4Click(Sender: TObject);
    procedure Button5Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmMenuRcp: TfrmMenuRcp;

implementation

uses Rezervacije, RecpGlob, DataSQL,Global_params;

{$R *.DFM}

procedure TfrmMenuRcp.Button1Click(Sender: TObject);
begin
  Rezervacije.HitraRezervacija(TekociObratF);
end;

procedure TfrmMenuRcp.Button2Click(Sender: TObject);
begin
  Rezervacije.PocasnaRezervacija(TekociObratF);
end;

procedure TfrmMenuRcp.Button3Click(Sender: TObject);
begin
  Rezervacije.SeznamRezervacij(TekociObratF);
end;

procedure TfrmMenuRcp.FormCreate(Sender: TObject);
begin
  InicializirajGlobalneParametre;

  if WinMinimize_prm then begin
    Self.BorderIcons := [biSystemMenu,biMaximize];
  end;

  if InicializacijaRezHIT_prm then
    Rezervacije.InicializacijaHIT
  else
    Rezervacije.Inicializacija;

  {if (Recepcija_prm <> 'HIT') OR (prevedi_prm) then
    Rezervacije.Inicializacija
  else begin
    Rezervacije.InicializacijaHIT;
  end;}

  with cbObrat do
    begin
      Items.Assign(SeznamObratov);
      cbObrat.ItemIndex := PozicijaObrata(RecpGlob.TekociObrat);
    end;

  if NapotniceMain_prm then begin
    frmMenuRcp.Height := 350;
    BitBtn1.Top := 258;
    Button4.Visible := true;
  end
  else begin
    frmMenuRcp.Height := 314;
    BitBtn1.Top := 222;
    Button4.Visible := false;
  end;

//  btnHotel.Visible := (Recepcija_prm <> 'HIT') AND (Recepcija_prm <> 'CATEZ') AND (Recepcija_prm <> 'DELFIN') AND (Recepcija_prm <> 'FDRIA');
end;

procedure TfrmMenuRcp.cbObratChange(Sender: TObject);
begin
  try
    RecpGlob.TekociObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
  except
  end;
end;

procedure TfrmMenuRcp.Button4Click(Sender: TObject);
begin
  Rezervacije.ObdelajNapotnice;
end;

procedure TfrmMenuRcp.Button5Click(Sender: TObject);
begin
  Rezervacije.SeznamKongresov;
end;

end.

