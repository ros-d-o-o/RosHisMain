unit FormRecpMainHotel;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, StdCtrls, ComCtrls, Menus, ExtCtrls, Buttons, messaging;


type
  TfrmRecpMain = class(TForm)
    StatusBar1: TStatusBar;
    btnPrijava: TButton;
    btnOdjava: TButton;
    btnRezervac: TButton;
    btnObracun: TButton;
    btnRecListe: TButton;
    MainMenu: TMainMenu;
    miPrijava: TMenuItem;
    miOdjava: TMenuItem;
    pnlReceptor: TPanel;
    Receptor: TLabel;
    btnStatistika: TButton;
    btnBelezke: TButton;
    btnHotel: TBitBtn;
    btnPlahta: TBitBtn;
    SpeedButton2: TSpeedButton;
    Pomo1: TMenuItem;
    Spremembagesla1: TMenuItem;
    Button1: TButton;
    btnPlahta_kred: TBitBtn;
    SpeedButton1: TSpeedButton;
    procedure btnOdjavaClick(Sender: TObject);
    procedure btnObracunClick(Sender: TObject);
    procedure btnRecListeClick(Sender: TObject);
    procedure btnPrijavaClick(Sender: TObject);
    procedure miPrijavaClick(Sender: TObject);
    procedure miOdjavaClick(Sender: TObject);
    procedure UpostevajUporabnika;
    procedure FormShow(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure btnRezervacClick(Sender: TObject);
    procedure btnStatistikaClick(Sender: TObject);
    procedure btnBelezkeClick(Sender: TObject);
    procedure btnHotelClick(Sender: TObject);
    procedure btnPlahtaClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure FormCreate(Sender: TObject);
    procedure SpeedButton2Click(Sender: TObject);
    procedure Spremembagesla1Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure btnPlahta_kredClick(Sender: TObject);
    procedure SpeedButton1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmRecpMain: TfrmRecpMain;
  msg: TfrmMessaging;

implementation

uses
  IniFiles, {InitOdjava, InitObracun, InitStatistika, InitPrijava, InitRec_liste, InitBelezke,}
  Rezervacije, MenuRezv, UnitKonvertSQL, DialogHotel, Global_params, 
  DialogPlahta, FormOdjava, FormObracun, FormStatistikaMain, FormRecListe, Main, 
  FormBelezke, Onity, lcc_enc_test_d3_main, BazeROS, AppGlob, UnitListeREC, 
  UnitPrivilegiji, DataKartPrij, UnitPrevod, FormCitanjeOsebe, 
  FormCitanjeOsebeAd, FireDAC.Comp.Client;

{$R *.DFM}

procedure TfrmRecpMain.btnOdjavaClick(Sender: TObject);
begin
  frmOdjava.ShowModal;
  {ZazeniOdjava;}
end;

procedure TfrmRecpMain.btnObracunClick(Sender: TObject);
begin
  frmObracun.ShowModal;
  {ZazeniObracun;}
end;

procedure TfrmRecpMain.btnStatistikaClick(Sender: TObject);
begin
  frmStatistikaMain.ShowModal;
  {ZazeniStatistiko;}
end;

procedure TfrmRecpMain.btnRecListeClick(Sender: TObject);
begin
  frmRecListe.ShowModal;
  {ZazeniRec_liste;}
end;

procedure TfrmRecpMain.btnPrijavaClick(Sender: TObject);
begin
  mainform.showmodal;
  {ZazeniPrijavo;}
end;

procedure TfrmRecpMain.btnRezervacClick(Sender: TObject);
begin
  frmMenuRcp.ShowModal;
end;

procedure TfrmRecpMain.btnBelezkeClick(Sender: TObject);
begin
  frmBelezke.ShowModal;
  {ZazeniBelezke;}
end;

procedure TfrmRecpMain.UpostevajUporabnika;
var
  Vidno : Boolean;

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

  function PrivilegijXX_OK : boolean;
  begin
    Result := false;

    if AppGlob.Privilegiji <> '' then
      Result := (AppGlob.Privilegiji[1] = 'X') AND (AppGlob.Privilegiji[2] = 'X');
  end;

  procedure NastaviGumbe;
  var
    i : integer;
  begin
    for i := 0 to frmRecpMain.ComponentCount - 1 do begin

      if (frmRecpMain.Components[i] is TButton) AND
         (frmRecpMain.Components[i] as TButton).Visible then
        (frmRecpMain.Components[i] as TButton).Enabled := privilegiji.dovoljeno(false,(frmRecpMain.Components[i] as TButton).Caption);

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

  btnPrijava.Enabled := Vidno;
  btnOdjava.Enabled := Vidno;
  btnRezervac.Enabled := Vidno;
  btnObracun.Enabled := Vidno;
  btnRecListe.Enabled := Vidno;
  btnStatistika.Enabled := Vidno and PrivilegijOK;
  btnBelezke.Enabled := Vidno;
  btnHotel.Enabled := Vidno;
  btnPlahta.Enabled := Vidno;
  btnPlahta_kred.Enabled := Vidno;


  if dlgHotel.Visible then
    dlgHotel.Close;
  if dlgPlahta.Visible then
    dlgPlahta.Close;

  if not Plahta_Main_prm then
    btnPlahta.Visible := PrivilegijXX_OK;

  btnPlahta_kred.Visible := btnPlahta.Visible AND Plahta_kred_prm AND Plahta_kred_Main_prm;

  if PisiMetra_prm AND Metra_ocx_prm AND (not MetraXML_prm) then begin
    SpeedButton2.Visible := Vidno;  {AND (UpperCase(AppGlob.UporabniskoIme) = 'ROS');}
  end;
  if PisiKonica_prm then begin
    SpeedButton1.Visible := Vidno;
  end;


  Glob_DeleteGost := false;
  Glob_ZamenjajGosta := false;
  Glob_SpremembaBivRac := false;
  Glob_NeuporabnaSoba := true;
  Glob_BrezhibnaSoba := true;
  Glob_KnjigaGostov := true;
  Glob_StatusSobe := true;
  Glob_KK_Gost := false;
  Glob_PopustGost := true;

  Glob_PremestitevGosta := true;
  Glob_SpremembeNazaj := true;

  Glob_Napaka_insert := true;
  Glob_Napaka_delete := false;
  Glob_Pozabi_delete := true;
  Glob_Blokirana_delete := true;
  Glob_Blokirana_update := true;

  Glob_PrebukiranjeRez := true;
  Glob_PrijavaCenaNic := true;

  Glob_PlacilaRezerv := true;
  Glob_ShowAgPopust := false;

  Glob_BlokadaMinus := true;

  Glob_Partner_insert := false;
  Glob_Partner_update := false;

  Glob_ListekPremestitev := false;

  Glob_rezervacija_Edit := true;

  try
    if PrioriteteDaNe {AND (Recepcija_prm='KRKA_ZDR')} then
      privilegiji.Nastavi_Menije(true,MainMenu,AppGlob.Uporabnik,61)
    else
      privilegiji.Nastavi_Menije(true,MainMenu,AppGlob.Uporabnik,60);
    Glob_DeleteGost      := privilegiji.dovoljeno(False,'Brisanje_gosta');
    Glob_ZamenjajGosta   := privilegiji.dovoljeno(False,'Zamenjava_gosta');
    Glob_SpremembaBivRac := privilegiji.dovoljeno(False,'Sprememba_bivanja_racun');
    Glob_KK_Gost         := privilegiji.dovoljeno(False,'Kreditna_kartica_gosta');
    Glob_Napaka_insert   := privilegiji.dovoljeno(False,'Napaka_sobe_nova');
    Glob_Napaka_delete   := privilegiji.dovoljeno(False,'Napaka_sobe_bisi');
    Glob_Pozabi_delete   := privilegiji.dovoljeno(False,'Pozabljeni_predmeti_bisi');
    Glob_PrijavaCenaNic  := privilegiji.dovoljeno(False,'Prijava_gosta_cena_nic');

    if Prior_PremestitevGosta_prm then
      Glob_PremestitevGosta:= privilegiji.dovoljeno(False,'Premestitev_gosta');

    if Prior_Prebukiran_prm then
      Glob_PrebukiranjeRez := privilegiji.dovoljeno(False,'Prebukiranje_rezervacij');

    if Prior_PlacilaRezerv_prm then
      Glob_PlacilaRezerv := privilegiji.dovoljeno(False,'Placila_na_rezervaciji');

    Glob_ShowAgPopust := privilegiji.dovoljeno(False,'Prikazi_popust_cene_rezervacije');

    if Prioriteta_prm OR BlokadaMinus_prm then
      Glob_BlokadaMinus := not privilegiji.dovoljeno(False,'Knjizenje_minus_vrednosti');


    if Prior_BlokSob_prm then begin
      Glob_Blokirana_delete:= privilegiji.dovoljeno(False,'Blokirane_sobe_bisi');
      Glob_Blokirana_update:= privilegiji.dovoljeno(False,'Blokirane_sobe_spremeni');
    end;

    if (Recepcija_prm='HIT') and (not Prevedi_prm) then begin
      Glob_NeuporabnaSoba := privilegiji.dovoljeno(False,'Postavitev_sobe_neuporabna');
      Glob_BrezhibnaSoba := privilegiji.dovoljeno(False,'Postavitev_sobe_brezhibna');
    end;

    if (Recepcija_prm='HIT') and (Prevedi_prm) then begin
      Glob_KnjigaGostov := privilegiji.dovoljeno(False,'Knjiga_gostov');
    end;

    {if (Recepcija_prm='HIT') and (not Prevedi_prm) then begin
      Glob_rezervacija_Edit := privilegiji.dovoljeno(False,'Rezervacija_spreminjanje');
    end;}

    if (Recepcija_prm='PALACE') and (not Prevedi_prm) and (not PrevediAll_prm) then begin
      Glob_NeuporabnaSoba := privilegiji.dovoljeno(False,'Postavitev_sobe_neuporabna');
      Glob_StatusSobe := privilegiji.dovoljeno(False,'Postavitev_statusa_sobe');

      Glob_SpremembeNazaj := privilegiji.dovoljeno(False,'Spremembe_za_nazaj');
      Glob_PopustGost := privilegiji.dovoljeno(False,'Popust_gosta');
    end;

    if (Recepcija_prm='KRKA_ZDR') then begin
      Glob_PopustGost := privilegiji.dovoljeno(False,'Popust_gosta');
    end;


    if NoviKreditor_prm then begin
      Glob_Partner_insert := privilegiji.dovoljeno(False,'Partner_novi');
      Glob_Partner_update := privilegiji.dovoljeno(False,'Partner_spremeni');
    end;

    if TiskajListke_prm then
      Glob_ListekPremestitev := privilegiji.dovoljeno(False,'Tiskanja_listkov_v_premestitvi');

    if Bally_prm then
      Glob_BallyRocniVpisG_id := privilegiji.dovoljeno(False,'Rocni_vpis_sifra_Bally_placnika');

    if FiskalDLL_prm AND FiskalSI_prm then
      Glob_VKR := privilegiji.dovoljeno(False,'Vezana_knjiga_racunov');

// modul opombe
    if g_ModulOpombe then begin
      g_prio_UrejanjeOpomb := privilegiji.Dovoljeno(False,'Modul Opombe - Urejanje Opomb');
      g_prio_BrisanjeOpomb := privilegiji.Dovoljeno(False,'Modul Opombe - Brisanje Opomb');
    end;
// modul opombe


    if PrioriteteDaNe {AND RecListeLogIn_prm} then
      NastaviGumbe;

    if Prioriteta_prm then
      Glob_PremestitevGosta := true;

  except
  end;

  miPrijava.Enabled := true;
  miOdjava.Enabled := true;
  Pomo1.Enabled := Vidno;
  Spremembagesla1.Enabled := Vidno;

end;

procedure TfrmRecpMain.miPrijavaClick(Sender: TObject);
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

procedure TfrmRecpMain.miOdjavaClick(Sender: TObject);
begin
  OdjavaUporabnika;
  UpostevajUporabnika;
end;

procedure TfrmRecpMain.FormShow(Sender: TObject);
begin
  with TIniFile.Create(IniFileName) do begin
    if PrenosEuro_prm AND (VodilnaValuta_prm=705) AND (Now > EuroDatum_prm+EncodeTime(BlokadaMejUre_prm,0,0,0)) AND
       Je_v_EvroObdobju(TekociObratPTT,Now) then begin
      VodilnaValuta_prm := 978;
      TekocaValuta      := VodilnaValuta_prm;
      EuroAktiven_prm   := true;
      SIT_str           := 'EUR';
      DevizniPrikaz_prm := false;
      UpostevajVLT_CPT_prm := false;

      WriteInteger('PARAMETRI','VODILNA VALUTA', VodilnaValuta_prm);
      WriteBool('PARAMETRI','EuroAktiven',EuroAktiven_prm);
      WriteString('PARAMETRI','OZNAKA VALUTE',SIT_str);

      WriteBool('PARAMETRI','DEVIZNI PRIKAZ RACUNA',DevizniPrikaz_prm);
      WriteBool('PARAMETRI','UPOSTEVAJ TUJO VALUTO',UpostevajVLT_CPT_prm);
    end;
  end;

  if AppTitle_prm<>'' then begin
    Application.Title := Application.Title + ' ' + AppTitle_prm;
    frmRecpMain.Caption := frmRecpMain.Caption + ' ' + AppTitle_prm;
  end;

  if (AppIcon_prm<>'') AND (FileExists(ExeFilePath + AppIcon_prm)) then
    Application.Icon.LoadFromFile(ExeFilePath + AppIcon_prm);

//  OdjavaUporabnika;
//  UpostevajUporabnika;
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

//KonvertSQL.Zapisi_SQL_Stavke;   // !!!!!



  if PisiMetra_prm AND Metra_ocx_prm AND (not MetraXML_prm) then begin
    try
      Form_Main:=TForm_Main.create(self);

      Form_Main.Inicializiraj;

    except
    end;
  end;

  RegistrirajVCV;

  DolociOsnovnePodatkeProjekta;

  Opozorilo_PotekelCenik;
end;

procedure TfrmRecpMain.FormActivate(Sender: TObject);
begin
  Screen.Cursor := crArrow;
end;

procedure TfrmRecpMain.btnHotelClick(Sender: TObject);
begin
  dlgHotel.Show;
end;

procedure TfrmRecpMain.btnPlahtaClick(Sender: TObject);
begin
  dlgPlahta.Oblika_rec_rez := 1;
  dlgPlahta.Oblika_kred := 1;
  dlgPlahta.Show;
end;

procedure TfrmRecpMain.btnPlahta_kredClick(Sender: TObject);
begin
  dlgPlahta.Oblika_rec_rez := 2;
  dlgPlahta.Oblika_kred := 2;
  dlgPlahta.Show;
end;

procedure TfrmRecpMain.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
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
     dmBazeros.dbrecepcija.CloseDatasets;
     dmBazeros.dbrecepcija.connected:=false;
    except
  end;
end;
  
end;

procedure TfrmRecpMain.FormCreate(Sender: TObject);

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


  if BujenjePozor_prm then begin
    msg:= TfrmMessaging.Create(self);
    msg.Defaults(); // nastavi default vrednosti za vse parametre razen Port
    msg.Port:= 4411;
    msg.Init();
    msg.Show:= true;
    msg.Sound:= true;
    msg.Ring:= true;
    msg.RingStartTime:= strToTime('20:00:00');
    msg.RingStopTime:= strToTime('5:00:00');

  //  msg.Show:= True;
  end;

end;

procedure TfrmRecpMain.SpeedButton2Click(Sender: TObject);
begin
  Form_Main.PowerUser := UpperCase(AppGlob.UporabniskoIme) = 'ROS';
  Form_Main.show;
end;

procedure TfrmRecpMain.Spremembagesla1Click(Sender: TObject);
begin
  if not FDprijava then
    frmCitanjeOsebe.SpremeniGesloUporabniku;
end;

procedure TfrmRecpMain.Button1Click(Sender: TObject);
begin

  RegistrirajVCV;
end;

procedure TfrmRecpMain.SpeedButton1Click(Sender: TObject);
begin
  CitajInPrikaziKartico;
end;

end.
