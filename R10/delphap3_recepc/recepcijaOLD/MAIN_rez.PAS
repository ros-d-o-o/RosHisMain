unit MAIN_rez;

interface

uses
  SysUtils, Windows, Messages, Classes, Graphics, Controls,
  Forms, Dialogs, StdCtrls, Buttons, ExtCtrls, Menus, ComCtrls, wwdblook;

type
  TMainForm = class(TForm)
    MainMenu: TMainMenu;
    StatusLine: TStatusBar;
    SpeedBar: TPanel;  { &Arrange All }
    SpeedButton4: TSpeedButton;  { &Contents }
    SpeedButton5: TSpeedButton;
    miRezervacije: TMenuItem;
    miOdjava: TMenuItem;
    miPrijava: TMenuItem;
    Novarezervacija1: TMenuItem;
    Seznam2: TMenuItem;
    miHitraRezervacija: TMenuItem;
    miPregled: TMenuItem;
    miNapotnice1: TMenuItem;
    miNovanapotnica1: TMenuItem;
    miSeznamnapotnic1: TMenuItem;
    N1: TMenuItem;
    Zbirniknapotnic1: TMenuItem;
    Zdravilikozdravljenje1: TMenuItem;
    Nainzdravljenja1: TMenuItem;
    PLAHTA1: TMenuItem;
    Blokiranjesob1: TMenuItem;  {  }
    procedure FormCreate(Sender: TObject);
    procedure ShowHint(Sender: TObject);
    procedure WindowTile(Sender: TObject);
    procedure WindowCascade(Sender: TObject);
    procedure WindowArrange(Sender: TObject);
    procedure HelpContents(Sender: TObject);
    procedure HelpSearch(Sender: TObject);
    procedure HelpHowToUse(Sender: TObject);
    procedure HelpAbout(Sender: TObject);
    procedure cbObratChange(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure UpostevajUporabnika;
    procedure miOdjavaClick(Sender: TObject);
    procedure miPrijavaClick(Sender: TObject);
    procedure Novarezervacija1Click(Sender: TObject);
    procedure miHitraRezervacijaClick(Sender: TObject);
    procedure miPregledClick(Sender: TObject);
    procedure Seznam2Click(Sender: TObject);
    procedure miNovanapotnica1Click(Sender: TObject);
    procedure miSeznamnapotnic1Click(Sender: TObject);
    procedure Zbirniknapotnic1Click(Sender: TObject);
    procedure Zdravilikozdravljenje1Click(Sender: TObject);
    procedure Nainzdravljenja1Click(Sender: TObject);
    procedure PLAHTA1Click(Sender: TObject);
    procedure Blokiranjesob1Click(Sender: TObject);
  end;

var
  MainForm: TMainForm;

implementation

uses
  DataImena, DataStoritve, FormIzbiraCenika,
  FormStoritveOsnova, FormValute, FormCenikOsnova,
  DataCenikOsnova, DialogStoritveOsnova, DataStoritveOsnova,
  FormPogodbeniCenik, FormRezervacije, DataPrijava, FormPrijava,
  FormSpremembaGesla, DataDolocila, DialogDolocila,
  DataGlaveRezervacij, DialogRezervacije, BazeROS, RecpGlob, UnitKonvertSQL,
  Global_params, FormQR_Napotnice, FormQR_Zdravljenje, FormPogojiOsnova,
  FormPogoji, DataPlahtaOsnova, FormPlahta, DataObdelavaPlahte,
  FormBlokirane, FormDodajBlokirano
  {,FormTipiGostov, FormPopusti, FormTipiProstorov, DataTipiProstorov,
  FormProstori, FormStrMesta, FormOsebje, FormValute, FormDrzave};

{$R *.DFM}

procedure TMainForm.FormCreate(Sender: TObject);
(*
  function PripraviMenuItem(Indeks:Integer;const Ime:string):TmenuItem;
  begin
    Result := TMenuItem.Create(Self);
    Result.Caption := '&'+Ime;
    Result.Tag := Indeks;
    Result.OnClick := mnStoritvePodmenuClick;
  end;
*)
begin
  InicializirajGlobalneParametre;
  Application.OnHint := ShowHint;
(*
  with cbObrat,dmTipiProstorov do
    begin
      Items.Clear;
      tblStrMesta.First;
      while not tblStrMesta.EOF do
        begin
          Items.Add(tblStrMesta['NAZIV']);
          tblStrMesta.Next;
        end;
      ItemIndex := 0;
      TekociObrat := 1;
    end;
*)
end;

procedure TMainForm.ShowHint(Sender: TObject);
begin
  StatusLine.SimpleText := Application.Hint;
end;

procedure TMainForm.WindowTile(Sender: TObject);
begin
  Tile;
end;

procedure TMainForm.WindowCascade(Sender: TObject);
begin
  Cascade;
end;

procedure TMainForm.WindowArrange(Sender: TObject);
begin
  ArrangeIcons;
end;

procedure TMainForm.HelpContents(Sender: TObject);
begin
  Application.HelpCommand(HELP_CONTENTS, 0);
end;

procedure TMainForm.HelpSearch(Sender: TObject);
const
  EmptyString: PChar = '';
begin
  Application.HelpCommand(HELP_PARTIALKEY, Longint(EmptyString));
end;

procedure TMainForm.HelpHowToUse(Sender: TObject);
begin
  Application.HelpCommand(HELP_HELPONHELP, 0);
end;

procedure TMainForm.HelpAbout(Sender: TObject);
begin
  { Add code to show program's About Box }
end;

procedure TMainForm.cbObratChange(Sender: TObject);
begin
{  dmTipiProstorov.TekociObrat := cbObrat.ItemIndex+1;}
end;

procedure TMainForm.FormActivate(Sender: TObject);
begin
//  if dmPrijava.Uporabnik<0 then
//    if not frmPrijava.Prijava then
//      Close;
end;

procedure TMainForm.UpostevajUporabnika;
var
  Vidno : Boolean;

  function PrivilegijOK : boolean;
  begin
    Result := false;

    if dmPrijava.Privilegiji <> '' then
      Result := (dmPrijava.Privilegiji[1] = 'X');
  end;

begin
  Vidno := dmPrijava.Uporabnik>0;
  miPrijava.Visible := not Vidno;
  miOdjava.Visible := Vidno;
  miRezervacije.Visible := Vidno;
  if Napotnice_prm AND PrivilegijOK then
    miNapotnice1.Visible := Vidno
  else
    miNapotnice1.Visible := false;

  PLAHTA1.Visible := Recepcija_prm <> 'HIT';
end;

procedure TMainForm.FormShow(Sender: TObject);
begin
  UpostevajUporabnika;
  {dmBazeROS.PreveriTabele;}

  KonvertSQL.debug := false;
  KonvertSQL.Zapisi_SQL_Stavke_v_objekte('');
end;

procedure TMainForm.miOdjavaClick(Sender: TObject);
begin
  dmPrijava.Odjava;
  UpostevajUporabnika;
end;

procedure TMainForm.miPrijavaClick(Sender: TObject);
begin
  if dmPrijava.Prijava then
    UpostevajUporabnika;
end;

procedure TMainForm.Novarezervacija1Click(Sender: TObject);
begin
  with dmGlaveRezervacij do
    begin
      IzPogodbe := False;
      TekociObrat := RecpGlob.TekociObrat;
      TekociStatus := '';
    end;
  dlgRezervacije.Dodajanje;
end;

procedure TMainForm.miHitraRezervacijaClick(Sender: TObject);
begin
  with dmGlaveRezervacij do
    begin
      IzPogodbe := False;
      TekociObrat := RecpGlob.TekociObrat;
      TekociStatus := '';
    end;
  dlgDolocila.HitraRezervacija;
end;

procedure TMainForm.miPregledClick(Sender: TObject);
begin
  dmGlaveRezervacij.UpostevajOpcijo := True;
  dmGlaveRezervacij.TekociStatus := 'N';
  frmRezervacije.VnosRezervacij(RecpGlob.TekociObrat,True,True,1);
end;

procedure TMainForm.Seznam2Click(Sender: TObject);
begin
  dmGlaveRezervacij.UpostevajOpcijo := False;
  dmGlaveRezervacij.TekociStatus := '';
  frmRezervacije.VnosRezervacij(RecpGlob.TekociObrat,True,True,1);
end;

procedure TMainForm.miNovanapotnica1Click(Sender: TObject);
begin
  with dmGlaveRezervacij do
    begin
      IzPogodbe := False;
      TekociObrat := RecpGlob.TekociObrat;
      TekociStatus := 'Z';
    end;
  dlgRezervacije.Dodajanje;
end;

procedure TMainForm.miSeznamnapotnic1Click(Sender: TObject);
begin
  dmGlaveRezervacij.UpostevajOpcijo := False;
  dmGlaveRezervacij.TekociStatus := 'Z';
  frmRezervacije.VnosRezervacij(RecpGlob.TekociObrat,True,False,1);
end;

procedure TMainForm.Zbirniknapotnic1Click(Sender: TObject);
begin
  frmPogojiOsnova.DatumOd := Date;
  frmPogojiOsnova.DatumDo := Date;
  if frmPogojiOsnova.Izbira then
    QRNapotnice.TiskajKnjigoNapotnic(1);
end;

procedure TMainForm.Zdravilikozdravljenje1Click(Sender: TObject);
begin
  frmPogojiOsnova.DatumOd := Date;
  frmPogojiOsnova.DatumDo := Date;
  if frmPogojiOsnova.Izbira then
    QRNapotnice.TiskajKnjigoNapotnic(2);
end;

procedure TMainForm.Nainzdravljenja1Click(Sender: TObject);
begin
  frmPogojiOsnova.DatumOd := Date;
  frmPogojiOsnova.DatumDo := Date;
  if frmPogojiOsnova.Izbira then
    QRZdravljenje.TiskajZdravljenje;
end;

procedure TMainForm.PLAHTA1Click(Sender: TObject);
begin
  with frmPogoji,dmObdelavaPlahte do
    if Izbira then
      if dmPlahtaOsnova.OdpriTabelo then begin
        ObdelajPodatkeZaPlahto(1,Obrat,DatumOd,DatumDo,0);
        frmPlahta.show;
        dmPlahtaOsnova.ZapriTabelo;
      end;
end;

procedure TMainForm.Blokiranjesob1Click(Sender: TObject);
begin
  try
    if frmBlokirane = nil then begin
      frmBlokirane:=TfrmBlokirane.create(self);
      Prevedi_formo(16, frmBlokirane);
    end;
    if frmDodajBlokirano = nil then begin
      frmDodajBlokirano:=TfrmDodajBlokirano.create(self);
      Prevedi_formo(16, frmDodajBlokirano);
    end;

    frmBlokirane.Prikaz;
  finally
    frmBlokirane.Free;
    frmBlokirane:=Nil;
    frmDodajBlokirano.Free;
    frmDodajBlokirano:=Nil;
  end;
end;

end.
