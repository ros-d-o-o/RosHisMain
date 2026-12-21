unit Main;

interface

uses
  SysUtils, Windows, Messages, Classes, Graphics, Controls,
  Forms, Dialogs, StdCtrls, Buttons, ExtCtrls, Menus, ComCtrls, wwdblook;

type
  TMainForm = class(TForm)
    MainMenu: TMainMenu;
    HelpContentsItem: TMenuItem;
    HelpHowToUseItem: TMenuItem;
    HelpAboutItem: TMenuItem;
    StatusLine: TStatusBar;
    SpeedBar: TPanel;  { &Arrange All }
    SpeedButton4: TSpeedButton;  { &Contents }
    SpeedButton5: TSpeedButton;
    miStoritve: TMenuItem;
    miCeniki: TMenuItem;
    miGosti: TMenuItem;
    Tipigostov1: TMenuItem;
    Vrstepopustov1: TMenuItem;
    miProstori: TMenuItem;
    Tipiprostorov1: TMenuItem;
    Prostori2: TMenuItem;
    miObrati: TMenuItem;
    miOsebje: TMenuItem;
    miValute: TMenuItem;
    miRezervacije: TMenuItem;
    Individualni1: TMenuItem;
    Skupinski1: TMenuItem;
    Pogodbeni1: TMenuItem;
    Spremembagesla1: TMenuItem;
    miOdjava: TMenuItem;
    miPrijava: TMenuItem;
    miOrodja: TMenuItem;
    miObnoviNazive: TMenuItem;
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
    Seznamnapotnic1: TMenuItem;
    N2: TMenuItem;
    N4: TMenuItem;
    Vrstecenikov1: TMenuItem;
    PregledavansovTRR1: TMenuItem;
    N5: TMenuItem;
    Kongresi1: TMenuItem;
    Akcije1: TMenuItem;
    N6: TMenuItem;
    Pavalisti1: TMenuItem;
    Serial1: TMenuItem;
    Stacionar1: TMenuItem;
    Izpisnapotnic1: TMenuItem;
    Izpisnapotnic2: TMenuItem;
    N7: TMenuItem;
    Izpispoobiskuprizdravniku1: TMenuItem;
    Prevodi1: TMenuItem;
    Vnosinspreminjanjestoritev1: TMenuItem;
    N8: TMenuItem;
    Doloitevkriterijevstoritvam1: TMenuItem;
    Zdruitvenikriteriji1: TMenuItem;
    N9: TMenuItem;
    PovezavatipprostorastoritveWEB1: TMenuItem;
    N10: TMenuItem;
    Cenikodbitkov1: TMenuItem;  {  }
    procedure FormCreate(Sender: TObject);
    procedure ShowHint(Sender: TObject);
    procedure WindowTile(Sender: TObject);
    procedure WindowCascade(Sender: TObject);
    procedure WindowArrange(Sender: TObject);
    procedure HelpContents(Sender: TObject);
    procedure HelpSearch(Sender: TObject);
    procedure HelpHowToUse(Sender: TObject);
    procedure HelpAbout(Sender: TObject);
    procedure Tipigostov1Click(Sender: TObject);
    procedure Vrstepopustov1Click(Sender: TObject);
    procedure Tipiprostorov1Click(Sender: TObject);
    procedure Prostori2Click(Sender: TObject);
    procedure miObratiClick(Sender: TObject);
    procedure miOsebjeClick(Sender: TObject);
    procedure miValuteClick(Sender: TObject);
    procedure cbObratChange(Sender: TObject);
    procedure Individualni1Click(Sender: TObject);
    procedure Skupinski1Click(Sender: TObject);
    procedure Pogodbeni1Click(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure Spremembagesla1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure UpostevajUporabnika;
    procedure miOdjavaClick(Sender: TObject);
    procedure miPrijavaClick(Sender: TObject);
    procedure miObnoviNaziveClick(Sender: TObject);
    procedure Novarezervacija1Click(Sender: TObject);
    procedure miHitraRezervacijaClick(Sender: TObject);
    procedure miPregledClick(Sender: TObject);
    procedure Seznam2Click(Sender: TObject);
    procedure miNovanapotnica1Click(Sender: TObject);
    procedure miSeznamnapotnic1Click(Sender: TObject);
    procedure Zbirniknapotnic1Click(Sender: TObject);
    procedure Zdravilikozdravljenje1Click(Sender: TObject);
    procedure Nainzdravljenja1Click(Sender: TObject);
    procedure Seznamnapotnic1Click(Sender: TObject);
    procedure Vrstecenikov1Click(Sender: TObject);
    procedure PregledavansovTRR1Click(Sender: TObject);
    procedure Kongresi1Click(Sender: TObject);
    procedure Akcije1Click(Sender: TObject);
    procedure Pavalisti1Click(Sender: TObject);
    procedure Serial1Click(Sender: TObject);
    procedure Stacionar1Click(Sender: TObject);
    procedure Izpisnapotnic1Click(Sender: TObject);
    procedure Izpisnapotnic2Click(Sender: TObject);
    procedure Izpispoobiskuprizdravniku1Click(Sender: TObject);
    procedure Prevodi1Click(Sender: TObject);
    procedure Vnosinspreminjanjestoritev1Click(Sender: TObject);
    procedure Doloitevkriterijevstoritvam1Click(Sender: TObject);
    procedure Zdruitvenikriteriji1Click(Sender: TObject);
    procedure PovezavatipprostorastoritveWEB1Click(Sender: TObject);
    procedure Cenikodbitkov1Click(Sender: TObject);
  end;

var
  MainForm: TMainForm;

implementation

uses
  DataImena, DataStoritve, FormIzbiraCenika,
  FormStoritveOsnova, FormValute, FormCenikOsnova,
  DataCenikOsnova, DialogStoritveOsnova, DataStoritveOsnova,
  FormPogodbeniCenik, FormRezervacije, 
  DataDolocila, DialogDolocila,
  DataRezervacije, DialogRezervacije, BazeROS, RecpGlob, UnitKonvertSQL,
  Global_params, FormQR_Napotnice, FormQR_Zdravljenje, 
  FormNapotnice, FormVrsteCenikov, FormAvansiTRR, FormListaRezAvans,
  UnitListeREC, AppGlob, UnitPrivilegiji, FormCitanjeOsebe,
  FormQR_NapotniceRez, FormQR_DatumZdravnik, FormCitanjeOsebeAd
  {,FormTipiGostov, FormPopusti, FormTipiProstorov, DataTipiProstorov,
  FormProstori, FormStrMesta, FormOsebje, FormValute, FormDrzave},
  FormPogojiOsnova, FormPrevodi, FormPrevodiMemo, FormStoritveKriteriji,
  DialogStoritveKriterij, FormStor_kriterij, FormTP_Stor, FormDodajTP_Stor,
  FormIzbiraCenikOdbitek, FormCeneOdbitek, FormIzbiraCenikOdbitekKopiranje,
  FormCenikOdbitek;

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

procedure TMainForm.Tipigostov1Click(Sender: TObject);
begin
{  frmTipiGostov.Show;}
end;

procedure TMainForm.Vrstepopustov1Click(Sender: TObject);
begin
{  frmPopusti.Show;}
end;

procedure TMainForm.Tipiprostorov1Click(Sender: TObject);
begin
{  frmTipiProstorov.Show;}
end;

procedure TMainForm.Prostori2Click(Sender: TObject);
begin
{  with dmTipiProstorov do
    tblProstori.setRange([TekociObrat],[TekociObrat]);
  frmProstori.Show;}
end;

procedure TMainForm.miObratiClick(Sender: TObject);
begin
{  frmStrMesta.Show;}
end;

procedure TMainForm.miOsebjeClick(Sender: TObject);
begin
{  frmOsebje.Show;}
end;

procedure TMainForm.miValuteClick(Sender: TObject);
begin
  frmValute.Prikaz;
end;

procedure TMainForm.cbObratChange(Sender: TObject);
begin
{  dmTipiProstorov.TekociObrat := cbObrat.ItemIndex+1;}
end;

procedure TMainForm.Cenikodbitkov1Click(Sender: TObject);
begin
  try
    if frmIzbiraCenikOdbitek = nil then begin
      frmIzbiraCenikOdbitek:=TfrmIzbiraCenikOdbitek.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmIzbiraCenikOdbitek');
      Prevedi_formo(14, frmIzbiraCenikOdbitek);
    end;

    if frmCeneOdbitek = nil then begin
      frmCeneOdbitek:=TfrmCeneOdbitek.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmCeneOdbitek');
      Prevedi_formo(14, frmCeneOdbitek);
    end;

    if frmIzbiraCenikOdbitekKopiranje = nil then begin
      frmIzbiraCenikOdbitekKopiranje:=TfrmIzbiraCenikOdbitekKopiranje.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmIzbiraCenikOdbitekKopiranje');
      Prevedi_formo(14, frmIzbiraCenikOdbitekKopiranje);
    end;

    if frmCenikOdbitek = nil then begin
      frmCenikOdbitek:=TfrmCenikOdbitek.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmCenikOdbitek');
      Prevedi_formo(14, frmCenikOdbitek);
    end;

    frmIzbiraCenikOdbitek.VnosCenika(RecpGlob.TekociObrat,True);

  finally
    frmIzbiraCenikOdbitek.Free;
    frmIzbiraCenikOdbitek:=Nil;

    frmCeneOdbitek.Free;
    frmCeneOdbitek:=Nil;

    frmIzbiraCenikOdbitekKopiranje.Free;
    frmIzbiraCenikOdbitekKopiranje:=Nil;

    frmCenikOdbitek.Free;
    frmCenikOdbitek:=Nil;
  end;
end;

procedure TMainForm.Doloitevkriterijevstoritvam1Click(Sender: TObject);
begin
  try
    if frmStoritveKriteriji = nil then begin
      frmStoritveKriteriji:=TfrmStoritveKriteriji.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmStoritveKriteriji');
      Prevedi_formo(14, frmStoritveKriteriji);
    end;

    if dlgStoritveKriterij = nil then begin
      dlgStoritveKriterij:=TdlgStoritveKriterij.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('dlgStoritveKriterij');
      Prevedi_formo(14, dlgStoritveKriterij);
    end;

    frmStoritveKriteriji.Prikaz([0..VSE_VRSTE]);
  finally
    frmStoritveKriteriji.Free;
    frmStoritveKriteriji:=Nil;

    dlgStoritveKriterij.Free;
    dlgStoritveKriterij:=Nil;
  end;
end;

procedure TMainForm.Individualni1Click(Sender: TObject);
begin
  frmIzbiraCenika.VnosCenika(IND_CENIK,{1}RecpGlob.TekociObrat,True);
end;

procedure TMainForm.Skupinski1Click(Sender: TObject);
begin
  frmIzbiraCenika.VnosCenika(SKU_CENIK,{1}RecpGlob.TekociObrat,True{False});
end;

procedure TMainForm.Pogodbeni1Click(Sender: TObject);
begin
  JeProdaja := true;
  frmPogodbeniCenik.PrikazPogodb;
end;

procedure TMainForm.PovezavatipprostorastoritveWEB1Click(Sender: TObject);
begin
  try
    if frmTP_Stor = nil then begin
      frmTP_Stor:=TfrmTP_Stor.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmTP_Stor');
      Prevedi_formo(14, frmTP_Stor);
    end;

    if frmDodajTP_Stor = nil then begin
      frmDodajTP_Stor:=TfrmDodajTP_Stor.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmDodajTP_Stor');
      Prevedi_formo(14, frmDodajTP_Stor);
    end;

    frmTP_Stor.Prikaz;
  finally
    frmTP_Stor.Free;
    frmTP_Stor:=Nil;

    frmDodajTP_Stor.Free;
    frmDodajTP_Stor:=Nil;
  end;
end;

procedure TMainForm.FormActivate(Sender: TObject);
begin
//  if appglob.Uporabnik<0 then
//    if not frmPrijava.Prijava then
//      Close;
end;

procedure TMainForm.Spremembagesla1Click(Sender: TObject);
begin
  if not FDprijava then
    frmCitanjeOsebe.SpremeniGesloUporabniku;
end;

procedure TMainForm.UpostevajUporabnika;
var
  Vidno : Boolean;

  function PrivilegijOK : boolean;
  begin
    if AppGlob.Privilegiji <> '' then begin
      if copy(AppGlob.Privilegiji,1,1) = 'X' then
        Result := true
      else
        Result := false;
    end
    else
      Result := false;
  end;

  function PrivilegijXX_OK : boolean;
  begin
    Result := true;
    if Recepcija_prm = 'PALACE' then begin
      if AppGlob.Privilegiji <> '' then begin
        if copy(AppGlob.Privilegiji,1,2) = 'XX' then
          Result := true
        else
          Result := false;
      end
      else
        Result := false;
    end;
  end;

begin
  Vidno := AppGlob.Uporabnik>0;
  miPrijava.Visible := not Vidno;

  miOdjava.Visible := Vidno;

  miGosti.Visible := false {Vidno};
  miProstori.Visible := false {Vidno};
//  miStoritve.Visible := Vidno;
//  miCeniki.Visible := Vidno;
  miObrati.Visible := false {Vidno};
  miOsebje.Visible := false {Vidno};
  miValute.Visible := false {Vidno};
//  miRezervacije.Visible := Vidno;
//  miOrodja.Visible := Vidno;

  Cenikodbitkov1.Visible := Odbitek_prm;
  N4.Visible := Odbitek_prm;


  Glob_cenik_Prikaz := true;
  Glob_cenik_Kopi   := true;
  Glob_cenik_Print  := true;
  Glob_cenik_Novi   := true;
  Glob_cenik_Bris   := true;

  Glob_pogodba_Edit := true;
  Glob_rezervacija_Edit := true;
  Glob_RazbijTermine := false;

  Glob_DeleteGost := false;
  Glob_KK_Gost := false;
  Glob_PopustGost := true;

  Glob_PrebukiranjeRez := true;

  Glob_PlacilaRezerv := true;
  Glob_ShowAgPopust := false;

  if PrioriteteDaNe then begin
    privilegiji.Nastavi_Menije(true,MainMenu,AppGlob.Uporabnik,62);

    Glob_cenik_Prikaz := privilegiji.dovoljeno(False,'Cenik_prikaz');
    Glob_cenik_Kopi   := privilegiji.dovoljeno(False,'Cenik_kopiranje');
    Glob_cenik_Print  := privilegiji.dovoljeno(False,'Cenik_tiskanje');
    Glob_cenik_Novi   := privilegiji.dovoljeno(False,'Cenik_novi');
    Glob_cenik_Bris   := privilegiji.dovoljeno(False,'Cenik_brisanje');


    if Recepcija_prm = 'BLED_GHT' then begin
      Glob_pogodba_Edit := privilegiji.dovoljeno(False,'Pogodba_spreminjanje');
      Glob_RazbijTermine := privilegiji.dovoljeno(False,'Rezdeli_cenik_po_terminih');
    end;

    if Prior_Prebukiran_prm then
      Glob_PrebukiranjeRez := privilegiji.dovoljeno(False,'Prebukiranje_rezervacij');

    if Prior_PlacilaRezerv_prm then
      Glob_PlacilaRezerv := privilegiji.dovoljeno(False,'Placila_na_rezervaciji');

    if Prior_BlokSob_prm then begin
      Glob_Blokirana_delete:= privilegiji.dovoljeno(False,'Blokirane_sobe_bisi');
      Glob_Blokirana_update:= privilegiji.dovoljeno(False,'Blokirane_sobe_spremeni');
    end;

    if (Recepcija_prm='HIT') and (not Prevedi_prm) then
      Glob_NeuporabnaSoba := privilegiji.dovoljeno(False,'Postavitev_sobe_neuporabna');

    Glob_ShowAgPopust := privilegiji.dovoljeno(False,'Prikazi_popust_cene_rezervacije');

    Glob_KK_Gost         := privilegiji.dovoljeno(False,'Kreditna_kartica_gosta');


// modul opombe
    if g_ModulOpombe then begin
      g_prio_UrejanjeOpomb := privilegiji.Dovoljeno(False,'Modul Opombe - Urejanje Opomb');
      g_prio_BrisanjeOpomb := privilegiji.Dovoljeno(False,'Modul Opombe - Brisanje Opomb');
    end;
// modul opombe

  end
  else begin
    try
      privilegiji.Nastavi_Menije(true,MainMenu,AppGlob.Uporabnik,60);

      Glob_KK_Gost         := privilegiji.dovoljeno(False,'Kreditna_kartica_gosta');

      if Prior_Prebukiran_prm then
        Glob_PrebukiranjeRez := privilegiji.dovoljeno(False,'Prebukiranje_rezervacij');

      if Prior_PlacilaRezerv_prm then
        Glob_PlacilaRezerv := privilegiji.dovoljeno(False,'Placila_na_rezervaciji');

      if Prior_BlokSob_prm then begin
        Glob_Blokirana_delete:= privilegiji.dovoljeno(False,'Blokirane_sobe_bisi');
        Glob_Blokirana_update:= privilegiji.dovoljeno(False,'Blokirane_sobe_spremeni');
      end;

      if (Recepcija_prm='HIT') and (not Prevedi_prm) then begin
        Glob_NeuporabnaSoba := privilegiji.dovoljeno(False,'Postavitev_sobe_neuporabna');

        //Glob_pogodba_Edit := privilegiji.dovoljeno(False,'Pogodba_spreminjanje');
        //Glob_rezervacija_Edit := privilegiji.dovoljeno(False,'Rezervacija_spreminjanje');
      end;


      if (Recepcija_prm='PALACE') and (not Prevedi_prm) and (not PrevediAll_prm) then begin
        Glob_NeuporabnaSoba := privilegiji.dovoljeno(False,'Postavitev_sobe_neuporabna');
        Glob_StatusSobe := privilegiji.dovoljeno(False,'Postavitev_statusa_sobe');

        Glob_PopustGost := privilegiji.dovoljeno(False,'Popust_gosta');
      end;

// modul opombe
    if g_ModulOpombe then begin
      g_prio_UrejanjeOpomb := privilegiji.Dovoljeno(False,'Modul Opombe - Urejanje Opomb');
      g_prio_BrisanjeOpomb := privilegiji.Dovoljeno(False,'Modul Opombe - Brisanje Opomb');
    end;
// modul opombe

    except
    end;

    miStoritve.Enabled := Vidno;
    miCeniki.Enabled := Vidno;
    Individualni1.Enabled := Vidno;
    Skupinski1.Enabled := Vidno;
    Pogodbeni1.Enabled := Vidno;
    Vrstecenikov1.Enabled := Vidno;
    miRezervacije.Enabled := Vidno;
    Novarezervacija1.Enabled := Vidno;
    miHitraRezervacija.Enabled := Vidno;
    Seznam2.Enabled := Vidno;
    miPregled.Enabled := Vidno;
    Kongresi1.Enabled := Vidno;
    Akcije1.Enabled := Vidno;
    Serial1.Enabled := Vidno;
    Pavalisti1.Enabled := Vidno;
    PregledavansovTRR1.Enabled := Vidno;
    miNapotnice1.Enabled := Vidno;
    Seznamnapotnic1.Enabled := Vidno;
    miNovanapotnica1.Enabled := Vidno;
    miSeznamnapotnic1.Enabled := Vidno;
    Izpisnapotnic1.Enabled := Vidno;
    Izpisnapotnic2.Enabled := Vidno;
    Izpispoobiskuprizdravniku1.Enabled := Vidno;
    Zbirniknapotnic1.Enabled := Vidno;
    Zdravilikozdravljenje1.Enabled := Vidno;
    Nainzdravljenja1.Enabled := Vidno;
    miOdjava.Enabled := Vidno;
    miPrijava.Enabled := Vidno;
    miOrodja.Enabled := Vidno;
    miObnoviNazive.Enabled := Vidno;

    Prevodi1.Enabled := Vidno;
    Vnosinspreminjanjestoritev1.Enabled := Vidno;
    Doloitevkriterijevstoritvam1.Enabled := Vidno;
    Zdruitvenikriteriji1.Enabled := Vidno;
    PovezavatipprostorastoritveWEB1.Enabled := Vidno;
    Cenikodbitkov1.Enabled := Vidno;

 //   miStoritve.Enabled := Vidno and PrivilegijXX_OK;

    if PrivilegijOK then begin
      Vrstecenikov1.Visible := true;
      N4.Visible := true;
    end
    else begin
      Vrstecenikov1.Visible := false;
      N4.Visible := false;
    end;
  end;

  miPrijava.Enabled := not Vidno;

end;

procedure TMainForm.FormShow(Sender: TObject);
begin
  if AppTitle_prm<>'' then
    Application.Title := Application.Title + ' ' + AppTitle_prm;

  if (AppIcon_prm<>'') AND (FileExists(ExeFilePath + AppIcon_prm)) then
    Application.Icon.LoadFromFile(ExeFilePath + AppIcon_prm);

  if FDprijava then Begin
    if not frmcitanjeosebeAD.PrecitajOsebo(appglob.Uporabnik) then begin
      Application.Terminate;
      Exit;
    end;
  end
  else begin
    if not frmCitanjeOsebe.PrecitajOsebo(appglob.Uporabnik,Preverigeslo_prm) then begin
      Application.Terminate;
      Exit;
    end;
  end;

  UpostevajUporabnika;
  {dmBazeROS.PreveriTabele;}

  KonvertSQL.debug := false;
  KonvertSQL.Zapisi_SQL_Stavke_v_objekte('');
//KonvertSQL.Zapisi_SQL_Stavke;   // !!!!!

  Opozorilo_PotekelCenik;
end;

procedure TMainForm.miOdjavaClick(Sender: TObject);
begin
  OdjavaUporabnika;
  UpostevajUporabnika;
end;

procedure TMainForm.miPrijavaClick(Sender: TObject);
begin
  if FDprijava then Begin
    if frmcitanjeosebeAD.PrecitajOsebo(appglob.Uporabnik) then
      UpostevajUporabnika;
  end
  else begin
    if frmCitanjeOsebe.PrecitajOsebo(AppGlob.Uporabnik,Preverigeslo_prm) then
      UpostevajUporabnika;
  end;
end;

procedure TMainForm.miObnoviNaziveClick(Sender: TObject);
begin
  with dmCenikOsnova do
    ObnoviNaziveVCeniku;
end;

procedure TMainForm.Novarezervacija1Click(Sender: TObject);
begin
  if not AppGlob.PrivilegijGlob_S_krka_OK then
    Exit;

  with dmGlaveRezervacij do
    begin
      IzPogodbe := False;
      IzNapotnice := False;
      TekociObrat := RecpGlob.TekociObrat;
      TekociStatus := '';
    end;
  dlgRezervacije.Dodajanje;
end;

procedure TMainForm.miHitraRezervacijaClick(Sender: TObject);
begin
  if not AppGlob.PrivilegijGlob_S_krka_OK then
    Exit;

  with dmGlaveRezervacij do
    begin
      IzPogodbe := False;
      IzNapotnice := False;
      TekociObrat := RecpGlob.TekociObrat;
      TekociStatus := '';
    end;
  if BlokadaHitraRez_prm then
    dlgRezervacije.Dodajanje
  else
    dlgDolocila.HitraRezervacija;
end;

procedure TMainForm.miPregledClick(Sender: TObject);
begin
  dmGlaveRezervacij.IzNapotnice := false;
  dmGlaveRezervacij.UpostevajOpcijo := True;
  dmGlaveRezervacij.TekociStatus := 'N';
  frmRezervacije.VnosRezervacij(RecpGlob.TekociObrat,True,True,1);
end;

procedure TMainForm.Seznam2Click(Sender: TObject);
begin
  dmGlaveRezervacij.IzNapotnice := false;
  dmGlaveRezervacij.UpostevajOpcijo := False;
  dmGlaveRezervacij.TekociStatus := '';
  frmRezervacije.VnosRezervacij(RecpGlob.TekociObrat,True,True,1);
end;

procedure TMainForm.miNovanapotnica1Click(Sender: TObject);
begin
  with dmGlaveRezervacij do
    begin
      IzPogodbe := False;
      IzNapotnice := False;
      TekociObrat := RecpGlob.TekociObrat;
      TekociStatus := 'Z';
    end;
  dlgRezervacije.Dodajanje;
end;

procedure TMainForm.miSeznamnapotnic1Click(Sender: TObject);
begin
  dmGlaveRezervacij.IzNapotnice := false;
  dmGlaveRezervacij.UpostevajOpcijo := False;
  dmGlaveRezervacij.TekociStatus := 'Z';
  frmRezervacije.VnosRezervacij(RecpGlob.TekociObrat,True,False,1);
end;

procedure TMainForm.Seznamnapotnic1Click(Sender: TObject);
begin
  frmNapotnice.Prikaz;
end;

procedure TMainForm.Vnosinspreminjanjestoritev1Click(Sender: TObject);
begin
  frmStoritveOsnova.Prikaz([0..VSE_VRSTE]);
end;

procedure TMainForm.Vrstecenikov1Click(Sender: TObject);
begin
  try
    if frmVrsteCenikov = nil then begin
      frmVrsteCenikov:=TfrmVrsteCenikov.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmVrsteCenikov');
      Prevedi_formo(14, frmVrsteCenikov);
    end;

    frmVrsteCenikov.Prikaz;
  finally
    frmVrsteCenikov.Free;
    frmVrsteCenikov:=Nil;
  end;
end;

procedure TMainForm.PregledavansovTRR1Click(Sender: TObject);
begin
  try
    if frmAvansiTRR = nil then begin
      frmAvansiTRR:=TfrmAvansiTRR.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmAvansiTRR');
      Prevedi_formo(14, frmAvansiTRR);
    end;

    if frmListaRezAvans = nil then begin
      frmListaRezAvans:=TfrmListaRezAvans.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmListaRezAvans');
      Prevedi_formo(14, frmListaRezAvans);
    end;

    frmAvansiTRR.Prikaz;
  finally
    frmAvansiTRR.Free;
    frmAvansiTRR:=Nil;

    frmListaRezAvans.Free;
    frmListaRezAvans:=Nil;
  end;
end;

procedure TMainForm.Prevodi1Click(Sender: TObject);
begin
  try
    if frmPrevodi = nil then begin
      frmPrevodi:=TfrmPrevodi.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmPrevodi');
      Prevedi_formo(14, frmPrevodi);
    end;

    if frmPrevodiMemo = nil then begin
      frmPrevodiMemo:=TfrmPrevodiMemo.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmPrevodiMemo');
      Prevedi_formo(14, frmPrevodiMemo);
    end;

    frmPrevodi.Prikaz;
  finally
    frmPrevodi.Free;
    frmPrevodi:=Nil;

    frmPrevodiMemo.Free;
    frmPrevodiMemo:=Nil;
  end;
end;

procedure TMainForm.Kongresi1Click(Sender: TObject);
begin
  JeProdaja := true;
  frmPogodbeniCenik.PrikazKongresov;
end;

procedure TMainForm.Akcije1Click(Sender: TObject);
begin
  JeProdaja := true;
  frmPogodbeniCenik.PrikazAkcij;
end;

procedure TMainForm.Pavalisti1Click(Sender: TObject);
begin
  JeProdaja := true;
  frmPogodbeniCenik.PrikazPavsalistov;
end;

procedure TMainForm.Serial1Click(Sender: TObject);
begin
  JeProdaja := true;
  frmPogodbeniCenik.PrikazSerial;
end;

procedure TMainForm.Stacionar1Click(Sender: TObject);
begin
  JeProdaja := true;
  frmPogodbeniCenik.PrikazStacionar;
end;

procedure TMainForm.Izpisnapotnic1Click(Sender: TObject);
begin
  frmPogojiOsnova.DatumOd := Date;
  frmPogojiOsnova.DatumDo := Date;
  if frmPogojiOsnova.Izbira then
    try
      if frmQR_NapotniceRez = nil then begin
        frmQR_NapotniceRez:=TfrmQR_NapotniceRez.create(self);
        KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmQR_NapotniceRez');
        Prevedi_formo(14, frmQR_NapotniceRez);
      end;

      TiskajNapotnice(1);
    finally
      frmQR_NapotniceRez.Free;
      frmQR_NapotniceRez:=Nil;
    end;
end;

procedure TMainForm.Izpisnapotnic2Click(Sender: TObject);
begin
  frmPogojiOsnova.DatumOd := Date;
  frmPogojiOsnova.DatumDo := Date;
  if frmPogojiOsnova.Izbira then
    try
      if frmQR_NapotniceRez = nil then begin
        frmQR_NapotniceRez:=TfrmQR_NapotniceRez.create(self);
        KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmQR_NapotniceRez');
        Prevedi_formo(14, frmQR_NapotniceRez);
      end;

      TiskajNapotnice(2);
    finally
      frmQR_NapotniceRez.Free;
      frmQR_NapotniceRez:=Nil;
    end;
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

procedure TMainForm.Zdruitvenikriteriji1Click(Sender: TObject);
begin
  try
    if frmStor_kriterij = nil then begin
      frmStor_kriterij:=TfrmStor_kriterij.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmStor_kriterij');
      Prevedi_formo(14, frmStor_kriterij);
    end;

    frmStor_kriterij.Prikaz;
  finally
    frmStor_kriterij.Free;
    frmStor_kriterij:=Nil;
  end;
end;

procedure TMainForm.Nainzdravljenja1Click(Sender: TObject);
begin
  frmPogojiOsnova.DatumOd := Date;
  frmPogojiOsnova.DatumDo := Date;
  if frmPogojiOsnova.Izbira then
    QRZdravljenje.TiskajZdravljenje;
end;

procedure TMainForm.Izpispoobiskuprizdravniku1Click(Sender: TObject);
begin
  frmPogojiOsnova.DatumOd := Date;
  frmPogojiOsnova.DatumDo := Date;
  if frmPogojiOsnova.Izbira then
    try
      if frmQR_DatumZdravnik = nil then begin
        frmQR_DatumZdravnik:=TfrmQR_DatumZdravnik.create(self);
        KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmQR_DatumZdravnik');
        Prevedi_formo(14, frmQR_DatumZdravnik);
      end;

      TiskajDatumZdravnik;
    finally
      frmQR_DatumZdravnik.Free;
      frmQR_DatumZdravnik:=Nil;
    end;

end;

end.
