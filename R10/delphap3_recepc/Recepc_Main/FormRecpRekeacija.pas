unit FormRecpRekeacija;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls, Menus, ExtCtrls;

type
  TfrmRecpRekr = class(TForm)
    StatusBar1: TStatusBar;
    btnOdjava: TButton;
    btnObracun: TButton;
    MainMenu: TMainMenu;
    miPrijava: TMenuItem;
    miOdjava: TMenuItem;
    pnlReceptor: TPanel;
    Receptor: TLabel;
    btnStatistika: TButton;
    btnBelezke: TButton;
    btnDodStor: TButton;
    cbObrat: TComboBox;
    btnListaStor: TButton;
    procedure btnOdjavaClick(Sender: TObject);
    procedure btnObracunClick(Sender: TObject);
    procedure miPrijavaClick(Sender: TObject);
    procedure miOdjavaClick(Sender: TObject);
    procedure UpostevajUporabnika;
    procedure FormShow(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure btnStatistikaClick(Sender: TObject);
    procedure btnBelezkeClick(Sender: TObject);
    procedure btnDodStorClick(Sender: TObject);
    procedure cbObratChange(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure btnListaStorClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
  private
    { Private declarations }
    Obrat_id : Integer;
    procedure DodatneStoritve;
    procedure ListaStoritev;
  public
    { Public declarations }
  end;

var
  frmRecpRekr: TfrmRecpRekr;

implementation

uses InitOdjava, InitObracun, InitStatistika,
     InitPrijava, InitRec_liste, Rezervacije, MenuRezv, InitBelezke,

     Globals,UnitListeREC, Global_params, DataSQL, AppGlob, StrFunc,
     DataPrijava,DialogDodatneStoritve,DialogDodajStoritev, FormListaStoritve,
     DataOdjava, DataListe, DataObracun, DataBelezke, UnitKonvertSQL,
  FormCitanjeOsebe, FormCitanjeOsebeAd, UnitPrivilegiji, RecpGlob;



{$R *.DFM}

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

procedure TfrmRecpRekr.btnOdjavaClick(Sender: TObject);
begin
  cbObrat.ItemIndex := PozicijaObrata(Obrat_id);
  TekociObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
  dmOdjava.TekociObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
  dmListe.TekociObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
  dmObracun.TekociObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
  dmBelezke.TekociObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
  TekociNazivObrata := dmsql.lookup('SELECT NAZIV FROM STR_MESTO WHERE STR_MESTO_ID='+IntToStr(TekociObrat),'DBRECEPC');

  ZazeniOdjava;
end;

procedure TfrmRecpRekr.btnObracunClick(Sender: TObject);
begin
  cbObrat.ItemIndex := PozicijaObrata(Obrat_id);
  TekociObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
  dmOdjava.TekociObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
  dmListe.TekociObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
  dmObracun.TekociObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
  dmBelezke.TekociObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
  TekociNazivObrata := dmsql.lookup('SELECT NAZIV FROM STR_MESTO WHERE STR_MESTO_ID='+IntToStr(TekociObrat),'DBRECEPC');

  ZazeniObracun;
end;

procedure TfrmRecpRekr.btnStatistikaClick(Sender: TObject);
begin
  cbObrat.ItemIndex := PozicijaObrata(Obrat_id);
  TekociObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
  dmOdjava.TekociObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
  dmListe.TekociObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
  dmObracun.TekociObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
  dmBelezke.TekociObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
  TekociNazivObrata := dmsql.lookup('SELECT NAZIV FROM STR_MESTO WHERE STR_MESTO_ID='+IntToStr(TekociObrat),'DBRECEPC');

  ZazeniStatistiko;
end;

procedure TfrmRecpRekr.btnBelezkeClick(Sender: TObject);
begin
  cbObrat.ItemIndex := PozicijaObrata(Obrat_id);
  TekociObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
  dmOdjava.TekociObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
  dmListe.TekociObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
  dmObracun.TekociObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
  dmBelezke.TekociObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
  TekociNazivObrata := dmsql.lookup('SELECT NAZIV FROM STR_MESTO WHERE STR_MESTO_ID='+IntToStr(TekociObrat),'DBRECEPC');

  ZazeniBelezke;
end;

procedure TfrmRecpRekr.UpostevajUporabnika;
var
  Vidno : Boolean;

  function PrivilegijOK : boolean;
  begin
    Result := true;

    if CheckUporabnik_prm then begin
      Result := false;

      if AppGlob.Privilegiji <> '' then
        Result := AppGlob.Privilegiji[1] = 'X'
    end;
  end;

  procedure NastaviGumbe;
  var
    i : integer;
  begin
    for i := 0 to frmRecpRekr.ComponentCount - 1 do begin

      if (frmRecpRekr.Components[i] is TButton) AND
         (frmRecpRekr.Components[i] as TButton).Visible then
        (frmRecpRekr.Components[i] as TButton).Enabled := privilegiji.dovoljeno(false,(frmRecpRekr.Components[i] as TButton).Caption);

    end;
  end;

begin
  Vidno := AppGlob.Uporabnik>0;

  if Vidno then begin
    Receptor.Caption := AppGlob.UporabnikovNaziv;
    UporabnikDS := DavcaStOsebja(AppGlob.Uporabnik);
  end
  else begin
    Receptor.Caption := '';
    UporabnikDS := '';
  end;


  {miPrijava.Visible := not Vidno;}

  btnOdjava.Enabled := Vidno;
  btnDodStor.Enabled := Vidno;
  btnListaStor.Enabled := Vidno;
  btnObracun.Enabled := Vidno;
  btnStatistika.Enabled := Vidno and PrivilegijOK;
  btnBelezke.Enabled := Vidno;

  Glob_Napaka_insert := true;
  Glob_Napaka_delete := false;
  Glob_Pozabi_delete := true;
  Glob_Blokirana_delete := true;
  Glob_Blokirana_update := true;



  try
    if PrioriteteDaNe then
      privilegiji.Nastavi_Menije(true,MainMenu,AppGlob.Uporabnik,70)
    else
      privilegiji.Nastavi_Menije(true,MainMenu,AppGlob.Uporabnik,60);
    Glob_DeleteGost      := privilegiji.dovoljeno(False,'Brisanje_gosta');
    Glob_ZamenjajGosta   := privilegiji.dovoljeno(False,'Zamenjava_gosta');
    Glob_SpremembaBivRac := privilegiji.dovoljeno(False,'Sprememba_bivanja_racun');
    Glob_KK_Gost         := privilegiji.dovoljeno(False,'Kreditna_kartica_gosta');
    Glob_Napaka_insert   := privilegiji.dovoljeno(False,'Napaka_sobe_nova');
    Glob_Napaka_delete   := privilegiji.dovoljeno(False,'Napaka_sobe_bisi');
    Glob_Pozabi_delete   := privilegiji.dovoljeno(False,'Pozabljeni_predmeti_bisi');

    if FiskalDLL_prm AND FiskalSI_prm then
      Glob_VKR := privilegiji.dovoljeno(False,'Vezana_knjiga_racunov');

    if PrioriteteDaNe then
      NastaviGumbe;

  except
  end;

  miPrijava.Enabled := true;
//  miOdjava.Enabled := true;
end;

procedure TfrmRecpRekr.miPrijavaClick(Sender: TObject);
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

procedure TfrmRecpRekr.miOdjavaClick(Sender: TObject);
begin
  OdjavaUporabnika;
  UpostevajUporabnika;
end;

procedure TfrmRecpRekr.FormShow(Sender: TObject);
begin
  TekocaOseba:=AppGlob.Uporabnik;
  Receptor.Caption := AppGlob.UporabnikovNaziv;

  with cbObrat do begin
    Items.Assign(SeznamObratov);
    Obrat_id := TekociObrat;
    cbObrat.ItemIndex := PozicijaObrata(TekociObrat);
    TekociNazivObrata := dmsql.lookup('SELECT NAZIV FROM STR_MESTO WHERE STR_MESTO_ID='+IntToStr(TekociObrat),'DBRECEPC');
  end;

  UpostevajUporabnika;

  KonvertSQL.debug := false;
  KonvertSQL.Zapisi_SQL_Stavke_v_objekte('');

  DolociOsnovnePodatkeProjekta;

end;

procedure TfrmRecpRekr.FormActivate(Sender: TObject);
begin
  Screen.Cursor := crArrow;
end;

procedure TfrmRecpRekr.DodatneStoritve;
var
  st_gosta:Double;
  naziv,naslov,kraj,rojen,opomba:string;
  Soba,Tip:integer;
begin
  {if ListaGostovSobe(TekociObrat,Soba,st_gosta,naziv,naslov,kraj,rojen,opomba,TekocaPrijava) then begin
    TekocaValuta:=705;
    DatumCenika := DatumAktualnegaCenika(TekociObrat);
    dlgPrijave.NovaPrijava:=False;}

    try
      if DlgDodatneStoritve = nil then begin
         DlgDodatneStoritve:=TDlgDodatneStoritve.create(self);
         Prevedi_formo(11, DlgDodatneStoritve);
      end;
      if DlgDodajStoritev = nil then begin
         DlgDodajStoritev:=TDlgDodajStoritev.create(self);
         Prevedi_formo(11, DlgDodajStoritev);
      end;

      if Recepcija_prm='GOLF' then begin
        if ListaPrijavljenihGostov(TekociObrat,st_gosta,naziv,naslov,kraj,rojen,opomba,TekocaPrijava) then begin
          TekocaValuta:=VodilnaValuta_prm;
          DatumCenika  := DatumAktualnegaCenika(TekociObrat);
          DlgDodatneStoritve.IzpisDodatnih:=True;
          DlgDodatneStoritve.Showmodal;
        end;
      end
      else begin
        if ListaZasedenihSob(TekociObrat,9,Soba,Tip) then begin
          if ListaGostovSobe(TekociObrat,Soba,st_gosta,naziv,naslov,kraj,rojen,opomba,TekocaPrijava) then begin
            TekocaValuta:=VodilnaValuta_prm;
            DatumCenika := DatumAktualnegaCenika(TekociObrat);
            DlgDodatneStoritve.IzpisDodatnih:=True;
            DlgDodatneStoritve.Showmodal;
          end;
        end;
      end;

    finally
      DlgDodatneStoritve.Free;
      DlgDodatneStoritve:=Nil;
      DlgDodajStoritev.Free;
      DlgDodajStoritev:=Nil;
    end;
  {end;}
end;

procedure TfrmRecpRekr.ListaStoritev;
begin
  try
    if frmListaStoritve = nil then begin
      frmListaStoritve:=TfrmListaStoritve.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmListaStoritve');
      Prevedi_formo(16, frmListaStoritve);
    end;

    frmListaStoritve.ObdelajListoStoritve;
  finally
    frmListaStoritve.Free;
    frmListaStoritve:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmRecpRekr.btnDodStorClick(Sender: TObject);
begin
  DodatneStoritve;

  cbObrat.ItemIndex := PozicijaObrata(Obrat_id);
  TekociObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
  dmOdjava.TekociObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
  dmListe.TekociObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
  dmObracun.TekociObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
  dmBelezke.TekociObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
  TekociNazivObrata := dmsql.lookup('SELECT NAZIV FROM STR_MESTO WHERE STR_MESTO_ID='+IntToStr(TekociObrat),'DBRECEPC');
end;

procedure TfrmRecpRekr.btnListaStorClick(Sender: TObject);
begin
  if Recepcija_prm='GOLF' then begin
    cbObrat.ItemIndex := PozicijaObrata(Obrat_id);
    TekociObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
    dmOdjava.TekociObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
    dmListe.TekociObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
    dmObracun.TekociObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
    dmBelezke.TekociObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
    TekociNazivObrata := dmsql.lookup('SELECT NAZIV FROM STR_MESTO WHERE STR_MESTO_ID='+IntToStr(TekociObrat),'DBRECEPC');
  end;

  ListaStoritev;

  cbObrat.ItemIndex := PozicijaObrata(Obrat_id);
  TekociObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
  dmOdjava.TekociObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
  dmListe.TekociObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
  dmObracun.TekociObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
  dmBelezke.TekociObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
  TekociNazivObrata := dmsql.lookup('SELECT NAZIV FROM STR_MESTO WHERE STR_MESTO_ID='+IntToStr(TekociObrat),'DBRECEPC');
end;

procedure TfrmRecpRekr.cbObratChange(Sender: TObject);
begin
  TekociObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
  dmListe.TekociObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
  TekociNazivObrata := dmsql.lookup('SELECT NAZIV FROM STR_MESTO WHERE STR_MESTO_ID='+IntToStr(TekociObrat),'DBRECEPC');
end;

procedure TfrmRecpRekr.FormCreate(Sender: TObject);
begin
  InicializirajGlobalneParametre;
end;

procedure TfrmRecpRekr.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
var
  Tekst : string;
begin
  if Prevedi_prm then
    Tekst := 'POTVRDI PREKID PROGRAMA?'
  else
    Tekst := 'POTRDI PREKINITEV PROGRAMA?';

  CanClose := MessageDlg(Tekst,mtConfirmation,[mbYes,mbNo],0)=mrYes;
end;

end.
