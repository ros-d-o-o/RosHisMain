unit FormRezervacMain;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls, Menus, ExtCtrls, Buttons, System.Actions, Vcl.ActnList,
  System.ImageList, Vcl.ImgList, Vcl.Imaging.pngimage, Vcl.CategoryButtons, Soap.XSBuiltIns, Service1,
  Vcl.WinXCtrls;

type
  TfrmRezervacMain = class(TForm)
    StatusBar1: TStatusBar;
    pnlReceptor: TPanel;
    Receptor: TLabel;
    MainMenu: TMainMenu;
    miRezervacije: TMenuItem;
    Novarezervacija1: TMenuItem;
    miHitraRezervacija: TMenuItem;
    Seznam2: TMenuItem;
    miOdjava: TMenuItem;
    miPrijava: TMenuItem;
    cbObrat: TComboBox;
    Gosti1: TMenuItem;
    Podatkiogostih1: TMenuItem;
    Zgodovinagostov1: TMenuItem;
    Liste1: TMenuItem;
    Zasedenostpotipih1: TMenuItem;
    Listaprostihsob1: TMenuItem;
    Listaprihodov1: TMenuItem;
    Statistika1: TMenuItem;
    Napotnice1: TMenuItem;
    Novanapotnica1: TMenuItem;
    Seznamnapotnic1: TMenuItem;
    N1: TMenuItem;
    Zbirniknapotnic1: TMenuItem;
    Zdravilikozdravljenje1: TMenuItem;
    Nainzdravljenja1: TMenuItem;
    Gibanjezasedenosti1: TMenuItem;
    N2: TMenuItem;
    PregledavansovTRR1: TMenuItem;
    Napovedzakuhinjo1: TMenuItem;
    Kongresi1: TMenuItem;
    Statusgostov1: TMenuItem;
    Pomo1: TMenuItem;
    Spremembagesla1: TMenuItem;
    Akcije1: TMenuItem;
    N3: TMenuItem;
    Seznamgostov1: TMenuItem;
    Serial1: TMenuItem;
    Poroilosobarici1: TMenuItem;
    imgMenu: TImage;
    ActionList1: TActionList;
    actRezervacije: TAction;
    actHitraRezervacija: TAction;
    actNavadnarezervacija: TAction;
    actSeznamKongresov: TAction;
    actPonudbe: TAction;
    SV: TSplitView;
    catMenuItems: TCategoryButtons;
    pnlMain: TPanel;
    actPlahta: TAction;
    ActPlahtaKred: TAction;
    btnClose: TButton;
    actClose: TAction;
    imlIcons: TImageList;
    btnPlahta: TButton;
    btnPlahta_kred: TButton;
    btnPonudbe: TButton;
    actAvansiTRR: TAction;
    btnPlahtaMICE: TButton;
    actPlahtaMICE: TAction;
    Zasedenost1: TMenuItem;
    procedure actCloseExecute(Sender: TObject);
    procedure actHitraRezervacijaExecute(Sender: TObject);
    procedure actNavadnarezervacijaExecute(Sender: TObject);
    procedure actPlahtaExecute(Sender: TObject);
    procedure ActPlahtaKredExecute(Sender: TObject);
    procedure actPonudbeExecute(Sender: TObject);
    procedure actRezervacijeExecute(Sender: TObject);
    procedure actSeznamKongresovExecute(Sender: TObject);
    procedure miPrijavaClick(Sender: TObject);
    procedure miOdjavaClick(Sender: TObject);
    procedure Sprozi_GetOsebaToken;
    procedure UpostevajUporabnika;
    procedure FormShow(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure btnPlahtaClick(Sender: TObject);
    procedure Novarezervacija1Click(Sender: TObject);
    procedure cbObratChange(Sender: TObject);
    procedure miHitraRezervacijaClick(Sender: TObject);
    procedure Seznam2Click(Sender: TObject);
    procedure Statistika1Click(Sender: TObject);
    procedure Zasedenostpotipih1Click(Sender: TObject);
    procedure Listaprihodov1Click(Sender: TObject);
    procedure Listaprostihsob1Click(Sender: TObject);
    procedure Podatkiogostih1Click(Sender: TObject);
    procedure Zgodovinagostov1Click(Sender: TObject);
    procedure Gibanjezasedenosti1Click(Sender: TObject);
    procedure PregledavansovTRR1Click(Sender: TObject);
    procedure Napovedzakuhinjo1Click(Sender: TObject);
    procedure Kongresi1Click(Sender: TObject);
    procedure Statusgostov1Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure Spremembagesla1Click(Sender: TObject);
    procedure Akcije1Click(Sender: TObject);
    procedure Seznamgostov1Click(Sender: TObject);
    procedure Serial1Click(Sender: TObject);
    procedure btnPlahta_kredClick(Sender: TObject);
    procedure Poroilosobarici1Click(Sender: TObject);
    procedure btnPonudbeClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure imgMenuClick(Sender: TObject);
    procedure actAvansiTRRExecute(Sender: TObject);
    procedure actPlahtaMICEExecute(Sender: TObject);
    procedure Zasedenost1Click(Sender: TObject);
  private
    { Private declarations }
    procedure FormoVpanelo(Sender:Tform);
    procedure FormoIzpanele(Sender:Tform);
    Procedure PripraviBMformo(pforma : Tform);
    procedure PostaviBurgerMenu(const pvidno,NEupostevajprivilegije:boolean);
    Function VrniMenuName(const pAction : Taction):string;

  public
    { Public declarations }
  end;

var
  frmRezervacMain: TfrmRezervacMain;

implementation

uses
  InitStatistika, InitPrijava, InitRec_liste, Rezervacije, MenuRezv, 
  DialogPlahta, RecpGlob, Globals, UnitListeREC, Global_params, DataSQL, 
  AppGlob, StrFunc, DataPrijava, FormSeznamRez, DataListe, FormZasedTipi, 
  FormGibanjeZased, FormProsteSobe, FormListaRezerv, FormNapovedKuhinji,
  FormSobarice, FormStatusiGostov, UnitKonvertSQL, DialogGosti, DataGosti,
  DialogDodatneStoritve, DialogStatSobe, FormAvansiTRR, FormListaRezAvans, 
  FormGostiABC, FormListaGostov, UnitPrivilegiji, FormCitanjeOsebe, 
  FormCitanjeOsebeAd, FormPonudbe, FireDAC.Comp.Client, FormPogodbeniCenik,
  FormRezervacije, MenuRezvSV, BazeROS, UnitPrevod, FormStatistikaMain,
  DataKronologija, FormKuhinja_Napoved,
  DataMICE, DialogMicePlahta, DialogMiceVr, DialogMiceGl, uServiceProvider,
  FormZasedenost;

{$R *.DFM}

procedure TfrmRezervacMain.Sprozi_GetOsebaToken;
var
 danura:txsdatetime;
 odg:OsebaTokenRsTp;
 Tekst:string;
begin
  if defurl.ToLower.Contains('https') then Begin // Marjan za fiskalizacijo
    try
      danura:=txsdatetime.create;
      danura.asdatetime:=now;
      odg := uServiceProvider.ClientSvc.Service.GetOsebaToken(
        global_upime,
        global_upgeslo,
        danura,
        '',
        'R');
      if odg.fault='' then
        global_token:=odg.token;
    except
      on e:exception do begin
        Tekst := e.message;

        Tekst := 'Napaka pri prijavi! Preverite geslo uporabniškega imena!' + #13#10+#13#10 + Tekst;

        ShowMessage(Tekst);
      end;
    end;
  End;
end;

procedure TfrmRezervacMain.UpostevajUporabnika;
var
  Vidno,Plahta_ok : Boolean;
  Projekt_id : integer;

  function PrivilegijOK : boolean;
  begin
    Result := true;

    if CheckUporabnik_prm then begin
      Result := false;

      if AppGlob.Privilegiji <> '' then
        Result := AppGlob.Privilegiji[1] = 'X'
    end
    else if Prioriteta_prm then begin
      Result := false;

      if AppGlob.Privilegiji <> '' then
        Result := (AppGlob.Privilegiji[1] = 'X') OR
                  (AppGlob.Privilegiji[1] = 'L') OR
                  (AppGlob.Privilegiji[1] = 'M');
    end;
  end;

  procedure NastaviGumbe;
  var
    i : integer;
  begin
    for i := 0 to frmRezervacMain.ComponentCount - 1 do begin

      if (frmRezervacMain.Components[i] is TButton) AND
         (frmRezervacMain.Components[i] as TButton).Visible then
        (frmRezervacMain.Components[i] as TButton).Enabled := privilegiji.dovoljeno(false,(frmRezervacMain.Components[i] as TButton).Caption);

    end;
    btnClose.Enabled := true;
  end;

begin
  Vidno := AppGlob.Uporabnik>0;

  if Vidno then
    Receptor.Caption := AppGlob.UporabnikovNaziv
  else
    Receptor.Caption := '';

  {miPrijava.Visible := not Vidno;}

  miRezervacije.Enabled := Vidno;
  Liste1.Enabled := Vidno;
  Gosti1.Enabled := Vidno;
  Statistika1.Enabled := Vidno and PrivilegijOK;
  btnPlahta.Enabled := Vidno;
  actPlahta.Enabled := Vidno;
  btnPlahtaMICE.Enabled := Vidno;
  actPlahtaMICE.Enabled := Vidno;
  btnPlahta_kred.Enabled := Vidno;
  actPlahtakred.Enabled := Vidno;

  if dlgPlahta.Visible then
    dlgPlahta.Close;

  btnPlahta_kred.Visible := btnPlahta.Visible AND Plahta_kred_prm;
  actPlahtakred.Enabled := btnPlahta.Visible AND Plahta_kred_prm;
  btnPonudbe.Visible := PonudbeInRezerv_prm;
  actPonudbe.Enabled := PonudbeInRezerv_prm;


  PregledavansovTRR1.Visible := PrenosAvans_prm;
  N2.Visible := PrenosAvans_prm;

  Glob_DeleteGost := false;
  Glob_KK_Gost := false;
  Glob_PopustGost := true;
  Glob_NeuporabnaSoba := true;
  Glob_StatusSobe := true;
  Glob_Blokirana_delete := true;
  Glob_Blokirana_update := true;
  Glob_PrebukiranjeRez := true;
  Glob_PlacilaRezerv := true;
  Glob_PlacilaRezerv_delete := false;
  Glob_KoristiRezerv := false;
  Glob_ShowAgPopust := false;

  Glob_Partner_insert := false;
  Glob_Partner_update := false;

  Glob_rezervacija_Edit := true;
  Glob_RezDokument_Edit := false;

  Glob_ponudbe := true;

  try
    if (Recepcija_prm = 'KRKA_ZDR') OR (Recepcija_prm = 'BLED_GHT') then
      Projekt_id := 65
    else
      Projekt_id := 60;

    privilegiji.Nastavi_Menije(true,MainMenu,AppGlob.Uporabnik, Projekt_id);
    Glob_DeleteGost      := privilegiji.dovoljeno(False,'Brisanje_gosta');
    Glob_KK_Gost         := privilegiji.dovoljeno(False,'Kreditna_kartica_gosta');

    if Prior_Prebukiran_prm then
      Glob_PrebukiranjeRez := privilegiji.dovoljeno(False,'Prebukiranje_rezervacij');

    if Prior_PlacilaRezerv_prm then
      Glob_PlacilaRezerv := privilegiji.dovoljeno(False,'Placila_na_rezervaciji');
    Glob_PlacilaRezerv_delete := privilegiji.dovoljeno(False,'Placila_na_rezervaciji_brisi');

    Glob_KoristiRezerv := privilegiji.dovoljeno(False,'Spremeni_koristi_rezervacije');

// Igor 27.11.2013>>
    Glob_ShowAgPopust := privilegiji.dovoljeno(False,'Prikazi_popust_cene_rezervacije');
// Igor 27.11.2013<<

    if Prior_BlokSob_prm then begin
      Glob_Blokirana_delete:= privilegiji.dovoljeno(False,'Blokirane_sobe_bisi');
      Glob_Blokirana_update:= privilegiji.dovoljeno(False,'Blokirane_sobe_spremeni');
    end;

    if (Recepcija_prm='HIT') and (not Prevedi_prm) then begin
      Glob_NeuporabnaSoba := privilegiji.dovoljeno(False,'Postavitev_sobe_neuporabna');
      Glob_BrezhibnaSoba := privilegiji.dovoljeno(False,'Postavitev_sobe_brezhibna');
    end;

    if (Recepcija_prm='PALACE') and (not Prevedi_prm) and (not PrevediAll_prm) then begin
      Glob_NeuporabnaSoba := privilegiji.dovoljeno(False,'Postavitev_sobe_neuporabna');
      Glob_StatusSobe := privilegiji.dovoljeno(False,'Postavitev_statusa_sobe');
      Glob_PopustGost := privilegiji.dovoljeno(False,'Popust_gosta');
    end;

    if NoviKreditor_prm then begin
      Glob_Partner_insert := privilegiji.dovoljeno(False,'Partner_novi');
      Glob_Partner_update := privilegiji.dovoljeno(False,'Partner_spremeni');
    end;

    Glob_RezDokument_Edit := privilegiji.dovoljeno(False,'Rezervacija_dokumenti_edit');
    Glob_PlacilaRezerv_vracilo := privilegiji.dovoljeno(False,'Placila_na_rezervaciji_vracilo');


    if PrioriteteDaNe AND PonudbeInRezerv_prm then
      Glob_ponudbe := privilegiji.dovoljeno(False,'Ponudbe');

    if RCG_prm then
      Glob_CallCenter := privilegiji.dovoljeno(False,'Call_center');


    // modul opombe
    if g_ModulOpombe then begin
      g_prio_UrejanjeOpomb := privilegiji.Dovoljeno(False,'Modul Opombe - Urejanje Opomb');
      g_prio_BrisanjeOpomb := privilegiji.Dovoljeno(False,'Modul Opombe - Brisanje Opomb');
      g_prio_UrejanjeVsehOpomb := privilegiji.Dovoljeno(False,'Modul Opombe - Urejanje vseh Opomb');
    end;
// modul opombe

    if PrioriteteDaNe {AND RecListeLogIn_prm} then
      frmRezervacMain.PostaviBurgerMenu(vidno,false)
    else
      frmRezervacMain.PostaviBurgerMenu(vidno,true);
    if PrioriteteDaNe then
      NastaviGumbe;

  except
  end;

  miPrijava.Enabled := true;
  miOdjava.Enabled := true;
  Pomo1.Enabled := Vidno;
  Spremembagesla1.Enabled := Vidno;

  if not PrioriteteDaNe then begin
    miRezervacije.Enabled := Vidno;
    Liste1.Enabled := Vidno;
    Gosti1.Enabled := Vidno;
    Statistika1.Enabled := Vidno and PrivilegijOK;

    Novarezervacija1.Enabled := Vidno;
    miHitraRezervacija.Enabled := Vidno;
    Seznam2.Enabled := Vidno;
    Kongresi1.Enabled := Vidno;
    Akcije1.Enabled := Vidno;
    PregledavansovTRR1.Enabled := Vidno;

    Zasedenostpotipih1.Enabled := Vidno;
    Gibanjezasedenosti1.Enabled := Vidno;
    Listaprihodov1.Enabled := Vidno;
    Listaprostihsob1.Enabled := Vidno;
    Napovedzakuhinjo1.Enabled := Vidno;
    Statusgostov1.Enabled := Vidno;

    Podatkiogostih1.Enabled := Vidno;
    Zgodovinagostov1.Enabled := Vidno;

  end;
end;

procedure TfrmRezervacMain.miPrijavaClick(Sender: TObject);
begin
  if FDprijava then Begin
    if frmcitanjeosebeAD.PrecitajOsebo(appglob.Uporabnik) then begin
      dmKronologija.VpisiKronologijo(TekociObrat,  AppGlob.Uporabnik,now,'PRIJAVA V APLIKACIJO '+UpperCase(Application.Title)+' ŠIFRA OSEBE: '+ AppGlob.Uporabnik.ToString + ' ' + AppGlob.UporabnikovNaziv);
      UpostevajUporabnika;
    end;
  end
  else begin
    if frmCitanjeOsebe.PrecitajOsebo(appglob.Uporabnik,Preverigeslo_prm) then begin
      dmKronologija.VpisiKronologijo(TekociObrat,  AppGlob.Uporabnik,now,'PRIJAVA V APLIKACIJO '+UpperCase(Application.Title)+' ŠIFRA OSEBE: '+ AppGlob.Uporabnik.ToString + ' ' + AppGlob.UporabnikovNaziv);
      UpostevajUporabnika;
    end;
  end;

  Sprozi_GetOsebaToken;

end;

procedure TfrmRezervacMain.miOdjavaClick(Sender: TObject);
begin
  OdjavaUporabnika;
  UpostevajUporabnika;
end;

procedure TfrmRezervacMain.FormShow(Sender: TObject);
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

  Sprozi_GetOsebaToken;

  dmKronologija.VpisiKronologijo(TekociObrat,  AppGlob.Uporabnik,now,'PRIJAVA V APLIKACIJO '+UpperCase(Application.Title)+' ŠIFRA OSEBE: '+ AppGlob.Uporabnik.ToString + ' ' + AppGlob.UporabnikovNaziv);

  Receptor.Caption := AppGlob.UporabnikovNaziv;
  UpostevajUporabnika;

  KonvertSQL.debug := false;
  KonvertSQL.Zapisi_SQL_Stavke_v_objekte('');
end;

function PozicijaObrata(Obrat:Integer):Integer;
var
  I : integer;
begin
  Result := -1;
  for I:=0 to SeznamObratov.Count-1 do
    if Integer(SeznamObratov.Objects[I])=Obrat then
      begin
        Result := I;
        Exit;
      end;
end;

function SifraObrataIzPozicije(Pozicija:Integer):Integer;
begin
  if (Pozicija<0) or (Pozicija>=SeznamObratov.Count) then
    Pozicija := 0;
  if SeznamObratov.Count=0 then
    Result := 0
  else
    Result := Integer(SeznamObratov.Objects[Pozicija]);
end;

procedure TfrmRezervacMain.actAvansiTRRExecute(Sender: TObject);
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

procedure TfrmRezervacMain.actCloseExecute(Sender: TObject);
begin
 frmRezervacMain.Close;
end;

procedure TfrmRezervacMain.actHitraRezervacijaExecute(Sender: TObject);
begin
  Rezervacije.HitraRezervacija(TekociObrat);
end;

procedure TfrmRezervacMain.actNavadnarezervacijaExecute(Sender: TObject);
begin
  Rezervacije.PocasnaRezervacija(TekociObrat);
end;

procedure TfrmRezervacMain.actPlahtaExecute(Sender: TObject);
begin
try
  if dlgPlahta=nil then
      Application.CreateForm(TdlgPlahta, dlgPlahta);
  dlgPlahta.Oblika_rec_rez := 2;
  dlgPlahta.Oblika_kred := 1;
//  PripraviBMformo(dlgPlahta);
  dlgPlahta.WindowState:=wsMaximized;
  dlgPlahta.Show;
except
 dlgPlahta.Free;
 dlgPlahta:=nil;
end;
end;

procedure TfrmRezervacMain.ActPlahtaKredExecute(Sender: TObject);
begin
try
  if dlgPlahta=nil then
      Application.CreateForm(TdlgPlahta, dlgPlahta);
  dlgPlahta.Oblika_rec_rez := 2;
  dlgPlahta.Oblika_kred := 2;
//  PripraviBMformo(dlgPlahta);
  dlgPlahta.WindowState:=wsMaximized;
  dlgPlahta.Show;
except
 dlgPlahta.Free;
 dlgPlahta:=nil;
end;
end;

procedure TfrmRezervacMain.actPlahtaMICEExecute(Sender: TObject);
begin
  dlgMicePlahta.Prikaz;
end;

procedure TfrmRezervacMain.actPonudbeExecute(Sender: TObject);
begin
  try
    if frmPonudbe = nil then begin
      frmPonudbe:=TfrmPonudbe.create(self);
    end;
    PripraviBMformo(frmPonudbe);
    frmPonudbe.WindowState:=wsMaximized;
    if frmPonudbe.Visible then
      frmPonudbe.Show
    else
      frmPonudbe.PrikaziPonudbe;
  except
  end;
end;

procedure TfrmRezervacMain.actRezervacijeExecute(Sender: TObject);
begin

  PripraviBMformo(frmRezervacije);
  frmRezervacije.WindowState:=wsMaximized;
  Rezervacije.SeznamRezervacij(TekociObratF);

//  frmMenuRezvSV.VrstaZagona:=1;
//  PripraviBMformo(frmMenuRezvSV);
//  frmMenuRezvSV.showmodal;

//  frmRezervacMain.FormoVpanelo(frmRezervacije);
//  frmRezervacije.Show;
//  if SV.Opened then
//    SV.Close;
//  Rezervacije.SeznamRezervacij(TekociObrat);
//  frmRezervacije.btnClose.Enabled:=False;

end;

procedure TfrmRezervacMain.actSeznamKongresovExecute(Sender: TObject);
begin
  PripraviBMformo(frmPogodbeniCenik);
  frmPogodbeniCenik.WindowState:=wsMaximized;
//  frmRezervacMain.FormoVpanelo(frmPogodbeniCenik);
//  frmPogodbeniCenik.Show;
//  if SV.Opened then
//    SV.Close;
  Rezervacije.SeznamKongresov;
end;

procedure TfrmRezervacMain.FormActivate(Sender: TObject);
begin
  Screen.Cursor := crArrow;

  with cbObrat do begin
    Items.Assign(SeznamObratov);
    cbObrat.ItemIndex := PozicijaObrata(TekociObrat);
    TekociNazivObrata := dmsql.lookup('SELECT NAZIV FROM STR_MESTO WHERE STR_MESTO_ID='+IntToStr(TekociObrat),'DBRECEPC');
  end;
end;

procedure TfrmRezervacMain.cbObratChange(Sender: TObject);
begin
  Globals.TekociObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
  dmListe.TekociObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
  RecpGlob.TekociObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
  TekociNazivObrata := dmsql.lookup('SELECT NAZIV FROM STR_MESTO WHERE STR_MESTO_ID='+IntToStr(TekociObrat),'DBRECEPC');
end;

procedure TfrmRezervacMain.btnPonudbeClick(Sender: TObject);
begin
  try
    if frmPonudbe = nil then begin
      frmPonudbe:=TfrmPonudbe.create(self);
    end;

    if frmPonudbe.Visible then
      frmPonudbe.Show
    else
      frmPonudbe.PrikaziPonudbe;
  except
  end;
end;

procedure TfrmRezervacMain.btnPlahtaClick(Sender: TObject);
begin
  dlgPlahta.Oblika_rec_rez := 2;
  dlgPlahta.Oblika_kred := 1;
  dlgPlahta.Show;
end;

procedure TfrmRezervacMain.btnPlahta_kredClick(Sender: TObject);
begin
  dlgPlahta.Oblika_rec_rez := 2;
  dlgPlahta.Oblika_kred := 2;
  dlgPlahta.Show;
end;

procedure TfrmRezervacMain.Novarezervacija1Click(Sender: TObject);
begin
  Rezervacije.PocasnaRezervacija(TekociObrat);
end;

procedure TfrmRezervacMain.miHitraRezervacijaClick(Sender: TObject);
begin
  Rezervacije.HitraRezervacija(TekociObrat);
end;

procedure TfrmRezervacMain.Seznam2Click(Sender: TObject);
begin
  Rezervacije.SeznamRezervacij(TekociObrat);
end;

procedure TfrmRezervacMain.Statistika1Click(Sender: TObject);
begin
  PripraviBMformo(frmStatistikaMain);
  ZazeniStatistiko;
end;

procedure TfrmRezervacMain.Zasedenost1Click(Sender: TObject);
begin
  try
    if frmZasedenost = nil then begin
      frmZasedenost:=TfrmZasedenost.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmZasedenost');
      Prevedi_formo(16, frmZasedenost);
    end;

    frmZasedenost.ObdelajZasedenost;

  finally
    frmZasedenost.Free;
    frmZasedenost:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmRezervacMain.Zasedenostpotipih1Click(Sender: TObject);
begin
  try
    if frmZasedTipi = nil then begin
      frmZasedTipi:=TfrmZasedTipi.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmZasedTipi');
      Prevedi_formo(16, frmZasedTipi);
    end;

    frmZasedTipi.ObdelajZasedenostTipov(Date);
  finally
    frmZasedTipi.Free;
    frmZasedTipi:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmRezervacMain.Gibanjezasedenosti1Click(Sender: TObject);
begin
  try
    if frmGibanjeZased = nil then begin
      frmGibanjeZased:=TfrmGibanjeZased.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmGibanjeZased');
      Prevedi_formo(16, frmGibanjeZased);
    end;

    frmGibanjeZased.ObdelajGibanjeZasedenosti;
  finally
    frmGibanjeZased.Free;
    frmGibanjeZased:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmRezervacMain.Listaprihodov1Click(Sender: TObject);
begin
  try
    if frmListaRezerv = nil then begin
      frmListaRezerv:=TfrmListaRezerv.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmListaRezerv');
      Prevedi_formo(16, frmListaRezerv);
    end;

    frmListaRezerv.ObdelajListoRezervacij;
  finally
    frmListaRezerv.Free;
    frmListaRezerv:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmRezervacMain.Listaprostihsob1Click(Sender: TObject);
begin
  try
    if frmProsteSobe = nil then begin
      frmProsteSobe:=TfrmProsteSobe.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmProsteSobe');
      Prevedi_formo(16, frmProsteSobe);
    end;

    frmProsteSobe.ObdelajListoProstihSob;
  finally
    frmProsteSobe.Free;
    frmProsteSobe:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmRezervacMain.Podatkiogostih1Click(Sender: TObject);
var st_gosta : double;
    drzava:integer;
    naziv,naslov,kraj,rojen,opomba,spol:string;
begin
  try
    if frmListaGostov = nil then begin
       frmListaGostov:=TfrmListaGostov.create(self);
       Prevedi_formo(11, frmListaGostov);
    end;

    frmListaGostov.ListaGostovPrikaz(st_gosta,naziv,naslov,kraj,rojen,opomba,drzava,spol);

  finally
    frmListaGostov.Free;
    frmListaGostov:=Nil;
  end;


  { if ListaVsehGostov(st_gosta,naziv,naslov,kraj,rojen,opomba,drzava,spol) then begin
     dmGosti.aktivengost:=st_gosta;
     dmGosti.tblgosti.Close;
     dmGosti.tblgosti.Open;
     DlgGosti.Spreminjanje;
   end;}
end;

procedure TfrmRezervacMain.Zgodovinagostov1Click(Sender: TObject);
var Obrat_save,Obrat,drzava:integer;
    st_gosta : double;
    naziv,naslov,kraj,rojen,opomba,spol:string;
begin
  try
  if DlgDodatneStoritve = nil then begin
     DlgDodatneStoritve:=TDlgDodatneStoritve.create(self);
     Prevedi_formo(11, DlgDodatneStoritve);
  end;

  if ListaVsehGostov(st_gosta,naziv,naslov,kraj,rojen,opomba,drzava,spol) then begin
     Obrat_save := TekociObrat;
     if Recepcija_prm='HIT' then
       Obrat := TekociObrat
     else
       Obrat := 0;
     if ListaPrijavGosta(Obrat,st_gosta,Tekocaprijava,TekociObrat) then begin
       {dmPrijave.tblPrijave.Locate('Prijava_ID',TekocaPrijava,[]);}
       TekocaValuta:=705;
       DatumCenika  := DatumAktualnegaCenika(TekociObrat);
       DlgDodatneStoritve.IzpisDodatnih:=False;
       DlgDodatneStoritve.Showmodal;
     end;
     TekociObrat := Obrat_save;
  end;
  finally
    DlgDodatneStoritve.Free;
    DlgDodatneStoritve:=Nil;
  end;
end;

procedure TfrmRezervacMain.PregledavansovTRR1Click(Sender: TObject);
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

procedure TfrmRezervacMain.Napovedzakuhinjo1Click(Sender: TObject);
begin
  if Kuhinja_NOVO_prm then begin
    try
      if frmKuhinja_Napoved = nil then begin
        frmKuhinja_Napoved:=TfrmKuhinja_Napoved.create(self);
  //      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmNapovedKuhinji');
        Prevedi_formo(16, frmKuhinja_Napoved);
      end;

      frmKuhinja_Napoved.ObdelajNapovedKuhinji;
    finally
      frmKuhinja_Napoved.Free;
      frmKuhinja_Napoved:=Nil;
    end;
  end
  else begin
    try
      if frmNapovedKuhinji = nil then begin
        frmNapovedKuhinji:=TfrmNapovedKuhinji.create(self);
  //      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmNapovedKuhinji');
        Prevedi_formo(16, frmNapovedKuhinji);
      end;

      frmNapovedKuhinji.ObdelajNapovedKuhinji;
    finally
      frmNapovedKuhinji.Free;
      frmNapovedKuhinji:=Nil;
    end;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmRezervacMain.Poroilosobarici1Click(Sender: TObject);
begin
  try
    if frmSobarice = nil then begin
      frmSobarice:=TfrmSobarice.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmSobarice');
      Prevedi_formo(16, frmSobarice);
    end;

    frmSobarice.ObdelajListoZaSobarice;
  finally
    frmSobarice.Free;
    frmSobarice:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmRezervacMain.Kongresi1Click(Sender: TObject);
begin
  Rezervacije.SeznamKongresov;
end;

procedure TfrmRezervacMain.Akcije1Click(Sender: TObject);
begin
  frmPogodbeniCenik.WindowState:=wsMaximized;
  Rezervacije.SeznamAkcij;
end;

procedure TfrmRezervacMain.FormCloseQuery(Sender: TObject; var CanClose:
    Boolean);
var
  Tekst : string;
begin
  if Prevedi_prm then
    Tekst := 'POTVRDI PREKID PROGRAMA?'
  else
    Tekst := 'POTRDI PREKINITEV PROGRAMA?';
  CanClose := MessageDlg(PrevedenTekst(Tekst),mtConfirmation,[mbYes,mbNo],0)=mrYes;

  if canclose then Begin
    try
     if  dmBazeros.dbrecepcija.intransaction then
         dmBazeros.dbrecepcija.commit;
    except
    end;
    try
     //dmBazeros.dbrecepcija.CloseDatasets;
     dmBazeros.dbrecepcija.connected:=false;
    except
    end;
  end;
end;

procedure TfrmRezervacMain.Serial1Click(Sender: TObject);
begin
  frmPogodbeniCenik.WindowState:=wsMaximized;
  Rezervacije.SeznamSerial;
end;

procedure TfrmRezervacMain.Seznamgostov1Click(Sender: TObject);
begin
  try
    if frmGostiABC = nil then begin
      frmGostiABC:=TfrmGostiABC.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmGostiABC');
      Prevedi_formo(16, frmGostiABC);
    end;

    frmGostiABC.ObdelajListoGostovABC;
  finally
    frmGostiABC.Free;
    frmGostiABC:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmRezervacMain.Statusgostov1Click(Sender: TObject);
begin
  try
    if frmStatusiGostov = nil then begin
      frmStatusiGostov:=TfrmStatusiGostov.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmStatusiGostov');
      Prevedi_formo(16, frmStatusiGostov);
    end;

    frmStatusiGostov.ObdelajStatuseGostov;
  finally
    frmStatusiGostov.Free;
    frmStatusiGostov:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmRezervacMain.FormCreate(Sender: TObject);

  function GetEnvVarValue(const VarName: string): string;
  var
    BufSize: Integer;  // buffer size required for value
  begin
    // Get required buffer size (inc. terminal #0)
    BufSize := GetEnvironmentVariable(PChar(VarName), nil, 0);
    if BufSize > 0 then
    begin
      // Read env var value into result string
      SetLength(Result, BufSize - 1);
      GetEnvironmentVariable(PChar(VarName),
        PChar(Result), BufSize);
    end
    else
      // No such environment variable
      Result := '';
  end;

begin
  InicializirajGlobalneParametre;


  if PdoxUsrs_prm <> '' then begin
    if Pos('TEMP',PdoxUsrs_prm) <> 0  then begin
      //Session.NetFileDir := GetEnvVarValue('TEMP');
//      ShowMessage(FDManager.NetFileDir);
    end
    else
      //FDManager.NetFileDir := PdoxUsrs_prm;
;
  end;

  if (Recepcija_prm='KRKA_ZDR') then begin
    btnPlahta.Caption := 'Plahta 1';
    btnPlahta_kred.Caption := 'Plahta 2';
  end;
  SV.CloseStyle := TSplitViewCloseStyle(1);

  if Maximized_Prog_prm then
    WindowState:=wsMaximized;
end;

procedure TfrmRezervacMain.imgMenuClick(Sender: TObject);
begin
  if SV.Opened then
    SV.Close
  else
    SV.Open;
end;

procedure TfrmRezervacMain.Spremembagesla1Click(Sender: TObject);
var
  lUporabnik : integer;
begin
  lUporabnik := appglob.Uporabnik;
  if not FDprijava then
    frmCitanjeOsebe.SpremeniGesloUporabniku(lUporabnik);
end;

procedure TfrmRezervacMain.FormoVpanelo(Sender:Tform);
begin
  Sender.parent:=pnlMain;
  Sender.Align := alclient;
  Sender.BorderIcons := [];
  Sender.BorderStyle := bsNone;
end;

procedure TfrmRezervacMain.FormoIzPanele(Sender:Tform);
begin
  Sender.parent:=nil;
  Sender.Align := alclient;
  Sender.BorderIcons := [];
  Sender.BorderStyle := bsSizeable;
  Sender.close;
end;

Procedure TfrmRezervacMain.PripraviBMformo(pforma : Tform);
Begin
  pforma.Position:=poDesigned;
  pforma.Top:=frmRezervacMain.Top+pnlReceptor.Height+49; // 10 za border height   (31)
  pforma.left:=frmRezervacMain.Left+sv.width;
  pforma.width:=pnlmain.width+10;
  pforma.height:=pnlmain.height+10;
  pforma.WindowState:=wsNormal;
End;

Function TfrmRezervacMain.VrniMenuName(const pAction : Taction):string;
var i,j,k,z : Integer;
Begin
    For j := 0 To mainmenu.Items.Count -1 Do Begin
      If mainmenu.Items[j].Visible Then
       Begin
        for k:=0 to  mainmenu.Items[j].Count-1 do Begin
          If mainmenu.Items[j].Items[k].Action<>Nil then  begin
            If mainmenu.Items[j].Items[k].Action.Name = pAction.Name Then
               Result:=mainmenu.Items[j].Items[k].name;
         End;
        End;
       end;
    End;
End;


procedure TfrmRezervacMain.PostaviBurgerMenu(const pvidno,NEupostevajprivilegije:boolean);
var i : Integer;

begin
 i:=0;
 catMenuItems.Categories[0].items.Clear;
 catMenuItems.Categories[0].Items.Add;
 catMenuItems.Categories[0].Items[i].Action:=actClose;


if privilegiji.dovoljeno(false,frmRezervacMain.VrniMenuName(actRezervacije)) or NEupostevajprivilegije then Begin
//if privilegiji.dovoljeno(false,actRezervacije.Caption) or NEupostevajprivilegije then Begin
  inc(i);
  catMenuItems.Categories[0].Items.Add;
  catMenuItems.Categories[0].Items[i].Action:=actRezervacije;
End;
if privilegiji.dovoljeno(false,frmRezervacMain.VrniMenuName(actHitraRezervacija)) or NEupostevajprivilegije then Begin
 inc(i);
 catMenuItems.Categories[0].Items.Add;
 catMenuItems.Categories[0].Items[i].Action:=actHitraRezervacija;
End;
if privilegiji.dovoljeno(false,frmRezervacMain.VrniMenuName(actNavadnarezervacija)) or NEupostevajprivilegije then Begin
 inc(i);
 catMenuItems.Categories[0].Items.Add;
 catMenuItems.Categories[0].Items[i].Action:=actNavadnarezervacija;
End;
if privilegiji.dovoljeno(false,frmRezervacMain.VrniMenuName(actSeznamKongresov)) or NEupostevajprivilegije then Begin
 inc(i);
 catMenuItems.Categories[0].Items.Add;
 catMenuItems.Categories[0].Items[i].Action:=actSeznamKongresov;
End;
//if privilegiji.dovoljeno(false,frmRezervacMain.VrniMenuName(actAvansiTRR)) or NEupostevajprivilegije then Begin
////if (pvidno AND PrenosAvans_prm) or NEupostevajprivilegije then begin
// inc(i);
// catMenuItems.Categories[0].Items.Add;
// catMenuItems.Categories[0].Items[i].Action:=actAvansiTRR;
//End;
if PonudbeInRezerv_prm or NEupostevajprivilegije then Begin
 inc(i);
 catMenuItems.Categories[0].Items.Add;
 catMenuItems.Categories[0].Items[i].Action:=actPonudbe;
End;
if pvidno or NEupostevajprivilegije then Begin
 inc(i);
 catMenuItems.Categories[0].Items.Add;
 catMenuItems.Categories[0].Items[i].Action:=actPlahta;
End;
if pvidno or NEupostevajprivilegije then Begin
 inc(i);
 catMenuItems.Categories[0].Items.Add;
 catMenuItems.Categories[0].Items[i].Action:=ActPlahtaKred;
End;

end;

end.
