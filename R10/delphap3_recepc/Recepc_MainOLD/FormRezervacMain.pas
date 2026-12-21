unit FormRezervacMain;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  StdCtrls, ComCtrls, Menus, ExtCtrls, Buttons;

type
  TfrmRezervacMain = class(TForm)
    StatusBar1: TStatusBar;
    pnlReceptor: TPanel;
    Receptor: TLabel;
    btnPlahta: TBitBtn;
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
    btnPlahta_kred: TBitBtn;
    Poroilosobarici1: TMenuItem;
    BitBtn1: TBitBtn;
    procedure miPrijavaClick(Sender: TObject);
    procedure miOdjavaClick(Sender: TObject);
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
    procedure BitBtn1Click(Sender: TObject);
  private
    { Private declarations }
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
  FormCitanjeOsebeAd, FormPonudbe, FireDAC.Comp.Client;

{$R *.DFM}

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
  btnPlahta_kred.Enabled := Vidno;

  if dlgPlahta.Visible then
    dlgPlahta.Close;

  btnPlahta_kred.Visible := btnPlahta.Visible AND Plahta_kred_prm;
  BitBtn1.Visible := PonudbeInRezerv_prm;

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
  Glob_ShowAgPopust := false;

  Glob_Partner_insert := false;
  Glob_Partner_update := false;

  Glob_rezervacija_Edit := true;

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
    if frmcitanjeosebeAD.PrecitajOsebo(appglob.Uporabnik) then
      UpostevajUporabnika;
  end
  else begin
    if frmCitanjeOsebe.PrecitajOsebo(appglob.Uporabnik,Preverigeslo_prm) then
      UpostevajUporabnika;
  end;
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
  TekociObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
  dmListe.TekociObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
  RecpGlob.TekociObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
  TekociNazivObrata := dmsql.lookup('SELECT NAZIV FROM STR_MESTO WHERE STR_MESTO_ID='+IntToStr(TekociObrat),'DBRECEPC');
end;

procedure TfrmRezervacMain.BitBtn1Click(Sender: TObject);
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
  ZazeniStatistiko;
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
  Rezervacije.SeznamAkcij;
end;

procedure TfrmRezervacMain.Serial1Click(Sender: TObject);
begin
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
      FDManager.NetFileDir := GetEnvVarValue('TEMP');
//      ShowMessage(FDManager.NetFileDir);
    end
    else
      FDManager.NetFileDir := PdoxUsrs_prm;
;
  end;

  if (Recepcija_prm='KRKA_ZDR') then begin
    btnPlahta.Caption := 'Plahta 1';
    btnPlahta_kred.Caption := 'Plahta 2';
  end;

end;

procedure TfrmRezervacMain.Spremembagesla1Click(Sender: TObject);
begin
  if not FDprijava then
    frmCitanjeOsebe.SpremeniGesloUporabniku;
end;

end.
