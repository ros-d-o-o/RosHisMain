unit FormRecpMainHotel;

interface

uses
  Windows, Variants,messagingHis,  SysUtils, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ComCtrls, Menus, ExtCtrls, Buttons, vcl.Themes,
  System.ImageList, Vcl.ImgList, System.Actions, Vcl.ActnList, Soap.XSBuiltIns,Service1,
  Vcl.CategoryButtons, Vcl.WinXCtrls, Vcl.Imaging.pngimage,winspool,printers, dxBarBuiltInMenu, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxPC, dxSkinsCore, dxSkinOffice2010Blue, dxSkinOffice2010Silver;


type
  TfrmRecpMain = class(TForm)
    StatusBar1: TStatusBar;
    Button1: TButton;
    Button2: TButton;
    pnlReceptor: TPanel;
    lblTitle: TLabel;
    SV: TSplitView;
    catMenuItems: TCategoryButtons;
    ActionList1: TActionList;
    actRezervacije: TAction;
    actPrijava: TAction;
    actOdjava: TAction;
    actRecListe: TAction;
    actBelezke: TAction;
    imlIcons: TImageList;
    ActDnevniObracun: TAction;
    ActStatistika: TAction;
    ActHotel: TAction;
    ActPlahta: TAction;
    ActPlahtaKred: TAction;
    ActKartica: TAction;
    ActMetra: TAction;
    pnlMain: TPanel;
    ActLogin: TAction;
    ActLogout: TAction;
    actClose: TAction;
    actZamenjajGeslo: TAction;
    GPMainForm: TGridPanel;
    btnClose: TButton;
    cbxVclStyles: TComboBox;
    btnMetra: TSpeedButton;
    btnKartica: TSpeedButton;
    btnPlahta_kred: TButton;
    btnPlahta: TButton;
    btnHotel: TButton;
    imgMenu: TImage;
    Receptor: TLabel;
    TimerAjpes: TTimer;
    Label1: TLabel;
    TimerLogOut: TTimer;
    fp: TcxPageControl;
    btnPlahtaMICE: TButton;
    actPlahtaMICE: TAction;
    procedure actBelezkeExecute(Sender: TObject);
    procedure actCloseExecute(Sender: TObject);
    procedure ActDnevniObracunExecute(Sender: TObject);
    procedure ActHotelExecute(Sender: TObject);
    procedure ActKarticaExecute(Sender: TObject);
    procedure ActLoginExecute(Sender: TObject);
    procedure ActLogoutExecute(Sender: TObject);
    procedure ActMetraExecute(Sender: TObject);
    procedure actOdjavaExecute(Sender: TObject);
    procedure ActPlahtaExecute(Sender: TObject);
    procedure ActPlahtaKredExecute(Sender: TObject);
    procedure actPrijavaExecute(Sender: TObject);
    procedure actRecListeExecute(Sender: TObject);
    procedure actRezervacijeExecute(Sender: TObject);
    procedure ActStatistikaExecute(Sender: TObject);
    procedure actZamenjajGesloExecute(Sender: TObject);
    procedure Sprozi_GetOsebaToken;
    procedure UpostevajUporabnika;
    procedure FormShow(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure btnHotelClick(Sender: TObject);
    procedure btnPlahtaClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure FormCreate(Sender: TObject);
    procedure btnMetraClick(Sender: TObject);
    procedure Spremembagesla1Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure btnPlahta_kredClick(Sender: TObject);
    procedure btnKarticaClick(Sender: TObject);
    procedure cbxVclStylesChange(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure imgMenuClick(Sender: TObject);
    procedure TimerAjpesTimer(Sender: TObject);
    procedure TimerLogOutTimer(Sender: TObject);
    procedure fpCanCloseEx(Sender: TObject; ATabIndex: Integer; var ACanClose: Boolean);
    procedure fpUnDock(Sender: TObject; Client: TControl; NewTarget: TWinControl; var Allow: Boolean);
    procedure actPlahtaMICEExecute(Sender: TObject);
  private
    { Private declarations }
    procedure PostaviBurgerMenu(const pvidno,NEupostevajprivilegije:boolean);
    Procedure PripraviBMformo(pforma : Tform);
    procedure FormoVpanelo(Sender:Tform);
    procedure FormoIzpanele(Sender:Tform);
  public
    { Public declarations }
    function getTabIndex(forma: TForm):Integer;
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
  FormCitanjeOsebeAd, FireDAC.Comp.Client, MenuRezvSV, Globals, DataSQL,
  DataMICE, DialogMiceGl, DialogMiceVr, DialogMicePlahta, //DialogSifrant,
  FormNapaka, DataKronologija, uServiceProvider;

{$R *.DFM}

procedure TfrmRecpMain.actBelezkeExecute(Sender: TObject);
begin

  PripraviBMformo(frmBelezke);
  frmBelezke.ShowModal;

//  FormoVpanelo(frmBelezke);
//  frmBelezke.Show;

end;

function TfrmRecpMain.getTabIndex(forma: TForm):Integer;
var i:Integer;
begin
  Result:=0;
  for i := 0 to fp.DockClientCount - 1 do
    if fp.DockClients[i] = forma then
      Result := i;
end;

procedure TfrmRecpMain.actCloseExecute(Sender: TObject);
begin
  self.Close;
end;

procedure TfrmRecpMain.ActDnevniObracunExecute(Sender: TObject);
begin
  PripraviBMformo(frmObracun);
  frmObracun.ShowModal;
end;

procedure TfrmRecpMain.ActHotelExecute(Sender: TObject);
begin

  PripraviBMformo(dlgHotel);
//  dlgHotel.WindowState:=wsMaximized;
  dlgHotel.Show;
//  dlgHotel.Prikaz;
end;

procedure TfrmRecpMain.ActKarticaExecute(Sender: TObject);
begin
  CitajInPrikaziKartico;
end;

procedure TfrmRecpMain.ActLoginExecute(Sender: TObject);
begin
  if FDprijava then Begin
    if frmcitanjeosebeAD.PrecitajOsebo(appglob.Uporabnik) then begin
      dmKronologija.VpisiKronologijo(TekociObrat,  AppGlob.Uporabnik,now,'PRIJAVA V APLIKACIJO '+UpperCase(Application.Title)+' ŠIFRA OSEBE: '+ AppGlob.Uporabnik.ToString + ' ' + AppGlob.UporabnikovNaziv);
      UpostevajUporabnika;
      TimerLogOut.Enabled := AvtoLogOut_prm<>0;

      Sprozi_GetOsebaToken;
    end;
  end
  else begin
    if frmCitanjeOsebe.PrecitajOsebo(appglob.Uporabnik,Preverigeslo_prm) then begin
      dmKronologija.VpisiKronologijo(TekociObrat,  AppGlob.Uporabnik,now,'PRIJAVA V APLIKACIJO '+UpperCase(Application.Title)+' ŠIFRA OSEBE: '+ AppGlob.Uporabnik.ToString + ' ' + AppGlob.UporabnikovNaziv);
      UpostevajUporabnika;
      TimerLogOut.Enabled := AvtoLogOut_prm<>0;

      Sprozi_GetOsebaToken;
    end;
  end;
end;

procedure TfrmRecpMain.ActLogoutExecute(Sender: TObject);
begin
  OdjavaUporabnika;
  UpostevajUporabnika;
  TimerLogOut.Enabled := false;
end;

procedure TfrmRecpMain.ActMetraExecute(Sender: TObject);
begin
  Form_Main.PowerUser := UpperCase(AppGlob.UporabniskoIme) = 'ROS';
  Form_Main.show;
end;

procedure TfrmRecpMain.actOdjavaExecute(Sender: TObject);
begin

//  FormoVpanelo(frmOdjava);
//  frmOdjava.show;

  PripraviBMformo(frmOdjava);
  frmOdjava.ShowModal;

//  frmRecpMain.FormoVpanelo(frmOdjava);
//  frmOdjava.Show;
//  if SV.Opened then
//    SV.Close;
end;

procedure TfrmRecpMain.ActPlahtaExecute(Sender: TObject);
begin
try
  if dlgPlahta=nil then
      Application.CreateForm(TdlgPlahta, dlgPlahta);
  dlgPlahta.Oblika_rec_rez := 1;
  dlgPlahta.Oblika_kred := 1;
  if PlahtaMreza_prm then
    dlgPlahta.Mreza.DefaultColWidth := 32
  else
    dlgPlahta.Mreza.DefaultColWidth := 42;

  PripraviBMformo(dlgPlahta);
  dlgPlahta.WindowState:=wsMaximized;
  dlgPlahta.Show;
except
 dlgPlahta.Free;
 dlgPlahta:=nil;
end;
end;

procedure TfrmRecpMain.ActPlahtaKredExecute(Sender: TObject);
begin
try

  if dlgPlahta=nil then
      Application.CreateForm(TdlgPlahta, dlgPlahta);
  dlgPlahta.Oblika_rec_rez := 2;
  dlgPlahta.Oblika_kred := 2;
  dlgPlahta.Mreza.DefaultColWidth := 48{32};
  PripraviBMformo(dlgPlahta);
  dlgPlahta.WindowState:=wsMaximized;
  dlgPlahta.Show;

except
 dlgPlahta.Free;
 dlgPlahta:=nil;
end;
end;

procedure TfrmRecpMain.actPlahtaMICEExecute(Sender: TObject);
begin
  if MICE_funkcija then
  begin
    if not Assigned(dmMICE) then dmMICE := TdmMICE.Create(Self);
    if not Assigned(dlgMiceGl) then dlgMiceGl := TdlgMiceGl.Create(Self);
    if not Assigned(dlgMiceVr) then dlgMiceVr := TdlgMiceVr.Create(Self);
    if not Assigned(dlgMicePlahta) then dlgMicePlahta := TdlgMicePlahta.Create(Self);

    dlgMicePlahta.Prikaz;
  end;
end;

procedure TfrmRecpMain.actPrijavaExecute(Sender: TObject);
begin
//  FormoVpanelo(mainform);
//  mainform.show;
  PripraviBMformo(mainform);
  mainform.showmodal;
end;

procedure TfrmRecpMain.actRecListeExecute(Sender: TObject);
begin
//  if frmRecListe=nil then

//  FormoVpanelo(frmRecListe);
//  frmRecListe.show;

  PripraviBMformo(frmRecListe);
  frmRecListe.ShowModal;
//23.08
end;

procedure TfrmRecpMain.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if frmRecListe<>nil then Begin
    frmRecListe.Close;
//    frmRecListe.Free;
//    frmRecListe:=Nil;
  End;
end;

procedure TfrmRecpMain.actRezervacijeExecute(Sender: TObject);
begin

//  FormoVpanelo(frmMenuRezvSV);
//  frmMenuRezvSV.show;

  PripraviBMformo(frmMenuRezvSV);
  frmMenuRezvSV.VrstaZagona:=1;
  frmMenuRezvSV.showmodal;


end;

procedure TfrmRecpMain.ActStatistikaExecute(Sender: TObject);
begin
  PripraviBMformo(frmStatistikaMain);
  frmStatistikaMain.ShowModal;
end;

procedure TfrmRecpMain.actZamenjajGesloExecute(Sender: TObject);
var
  lUporabnik : integer;
begin
  lUporabnik := appglob.Uporabnik;
  if not FDprijava then
    frmCitanjeOsebe.SpremeniGesloUporabniku(lUporabnik);
end;


procedure TfrmRecpMain.Sprozi_GetOsebaToken;
var
 danura:txsdatetime;
 odg:OsebaTokenRsTp;
 Tekst:string;
begin
  if defurl.ToLower.Contains('https') then Begin // Marjan za fiskalizacijo
    try

      // Èe uporabnik nima gesla predlagamo spremembo gesla
      if global_upgeslo = '' then
      begin
        if MessageDlg('Uporabniško ime ' + global_upime + ' nima nastavljenega gesla!' + sLineBreak +
            'Uporabnik brez gesla nima dostopa do ROS servisnih storitev.'  + sLineBreak + sLineBreak +
            'Ali želite nastaviti geslo sedaj?', mtWarning,[mbYes,mbNo],0) = mrYes then
        begin
          actZamenjajGeslo.Execute;
        end;
      end;

      if global_upgeslo <> '' then
      begin
        danura:=txsdatetime.create;
        danura.asdatetime:=now;
        odg := uServiceProvider.ClientSvc.Service.GetOsebaToken(
          global_upime,
          global_upgeslo,
          danura,
          '',
          'R');
        if odg.fault='' then
          global_token:=odg.token
        else begin
          global_token:='';
          raise Exception.Create('Prijava na ROS servisne storitve je bila neuspešna: prazen token.');
        end;
      end else
      begin
        global_token := '';
        raise Exception.Create('Prijava na ROS servisne storitve je bila neuspešna: prazen token.');
      end;
    except
      on e:exception do begin
        Tekst := e.message;

        Tekst := 'Napaka pri prijavi! Preverite geslo uporabniškega imena!' + #13#10+#13#10 + Tekst;

        ShowMessage(Tekst);
      end;
    end;
  End;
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
    btnClose.Enabled := true;
  end;

begin
  Vidno := AppGlob.Uporabnik>0;
  Globals.TekocaOseba:=AppGlob.Uporabnik; // marjan 11.09.2018
  if Vidno then begin
    Receptor.Caption := AppGlob.UporabnikovNaziv;
    UporabnikDS := DavcaStOsebja(AppGlob.Uporabnik);
  end
  else begin
    Receptor.Caption := '';
    UporabnikDS := '';
  end;

  {miPrijava.Visible := not Vidno;}

  actStatistika.Enabled := Vidno and PrivilegijOK;
  btnHotel.Enabled := Vidno;
  btnPlahta.Enabled := Vidno;
  btnPlahta_kred.Enabled := Vidno;
  btnPlahtaMICE.Enabled := Vidno;

  if dlgHotel.Visible then
    dlgHotel.Close;
  if dlgPlahta.Visible then
    dlgPlahta.Close;

  if not Plahta_Main_prm then
    btnPlahta.Visible := PrivilegijXX_OK;

  btnPlahta_kred.Visible := btnPlahta.Visible AND Plahta_kred_prm AND Plahta_kred_Main_prm;

  if PisiMetra_prm AND Metra_ocx_prm {AND (not MetraXML_prm)} then begin
    btnMetra.Visible := Vidno;  {AND (UpperCase(AppGlob.UporabniskoIme) = 'ROS');}
  end;
  if PisiKonica_prm OR PisiSALTO_prm OR PisiRFID_prm then begin
    btnKartica.Visible := Vidno;
  end;


  Glob_DeleteGost := false;
  Glob_ZamenjajGosta := false;
  Glob_SpremembaBivRac := false;
  Glob_InsertDSRac := false;
  Glob_NeuporabnaSoba := true;
  Glob_BrezhibnaSoba := true;
  Glob_KnjigaGostov := true;
  Glob_StatusSobe := true;
  Glob_OpisLegaSobe := false;
  Glob_KK_Gost := false;
  Glob_PopustGost := true;
  Glob_DeaktivacijaGosta := false;
  Glob_UpdateZZZS_podatkeGosta := false;
  Glob_UpdateAjpes_podatkeGosta := false;
  Glob_UpdateCRM_podatkeGosta := false;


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
  Glob_PlacilaRezerv_delete := false;
  Glob_KoristiRezerv := false;
  Glob_ShowAgPopust := false;

  Glob_BlokadaMinus := true;

  Glob_Partner_insert := false;
  Glob_Partner_update := false;

  Glob_ListekPremestitev := false;

  Glob_rezervacija_Edit := true;
  Glob_RezDokument_Edit := false;
  Glob_RezDokument_Nastavitve := False;

  Glob_ponudbe := true;

  Glob_ZdruzevanjeGostov := false;

  Glob_CallCenter := false;

  Glob_UrejanjeObrokov := False;


  try
    if PrioriteteDaNe {AND (Recepcija_prm='KRKA_ZDR')} then
      privilegiji.Nastavi_Menije(true,nil,AppGlob.Uporabnik,61)
    else
      privilegiji.Nastavi_Menije(true,nil,AppGlob.Uporabnik,60);
    Glob_DeleteGost      := privilegiji.dovoljeno(False,'Brisanje_gosta');
    Glob_ZamenjajGosta   := privilegiji.dovoljeno(False,'Zamenjava_gosta');
    Glob_DeaktivacijaGosta:= privilegiji.dovoljeno(False,'Deaktivacija_gosta');
    Glob_UpdateZZZS_podatkeGosta:= privilegiji.dovoljeno(False,'Lahko_Spreminja_Podatke_Gosta_z_ZZZS_St');
    Glob_UpdateAjpes_podatkeGosta:= privilegiji.dovoljeno(False,'Lahko_Spreminja_Osebne_Podatke_Gosta_Ajpes');
    Glob_UpdateCRM_podatkeGosta:= privilegiji.dovoljeno(False,'Lahko_Spreminja_Osebne_Podatke_Gosta_CRM');
    Glob_StornoHotelKredit:= privilegiji.dovoljeno(False,'Protivpis_hotel_kredit');
    Glob_SpremembaBivRac := privilegiji.dovoljeno(False,'Sprememba_bivanja_racun');
    if (Recepcija_prm='BLED_GHT') then
      Glob_InsertDSRac := privilegiji.dovoljeno(False,'Vpis_dodatne_storitve_hotelski_racun');

    Glob_KK_Gost         := privilegiji.dovoljeno(False,'Kreditna_kartica_gosta');
    Glob_Napaka_insert   := privilegiji.dovoljeno(False,'Napaka_sobe_nova');
    Glob_Napaka_delete   := privilegiji.dovoljeno(False,'Napaka_sobe_bisi');
    Glob_Pozabi_delete   := privilegiji.dovoljeno(False,'Pozabljeni_predmeti_bisi');
    Glob_PrijavaCenaNic  := privilegiji.dovoljeno(False,'Prijava_gosta_cena_nic');
    Glob_PlacaneStor     := privilegiji.dovoljeno(False,'Polnjenje analitike plaèanih storitev');

    if Prior_PremestitevGosta_prm then
      Glob_PremestitevGosta:= privilegiji.dovoljeno(False,'Premestitev_gosta');

    if Prior_Prebukiran_prm then
      Glob_PrebukiranjeRez := privilegiji.dovoljeno(False,'Prebukiranje_rezervacij');

    if Prior_PlacilaRezerv_prm then
      Glob_PlacilaRezerv := privilegiji.dovoljeno(False,'Placila_na_rezervaciji');
    Glob_PlacilaRezerv_delete := privilegiji.dovoljeno(False,'Placila_na_rezervaciji_brisi');
    Glob_PlacilaRezerv_vracilo := privilegiji.dovoljeno(False,'Placila_na_rezervaciji_vracilo');

    if not Assigned(Placila_za_vracilo_array)
      then Placila_za_vracilo_array := TStringList.Create
      else Placila_za_vracilo_array.Clear;
    if Placila_za_vracilo_list_prm <> '' then
    begin
      Placila_za_vracilo_array := TStringList.Create;
      Placila_za_vracilo_array.Delimiter := ',';
      Placila_za_vracilo_array.DelimitedText := Placila_za_vracilo_list_prm;
    end;

    Glob_KoristiRezerv := privilegiji.dovoljeno(False,'Spremeni_koristi_rezervacije');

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

    Glob_OpisLegaSobe := privilegiji.dovoljeno(False,'Sprememba_opis_lege_sobe');

    if (Recepcija_prm='HIT') and (Prevedi_prm) then begin
      Glob_KnjigaGostov := privilegiji.dovoljeno(False,'Knjiga_gostov');
    end;

    {if (Recepcija_prm='HIT') and (not Prevedi_prm) then begin
      Glob_rezervacija_Edit := privilegiji.dovoljeno(False,'Rezervacija_spreminjanje');
    end;}
    Glob_RezDokument_Edit := privilegiji.dovoljeno(False,'Rezervacija_dokumenti_edit');
    Glob_RezDokument_Nastavitve := privilegiji.dovoljeno(False,'Rezervacija_dokumenti_nastavitve');

    Glob_StatusSobe := privilegiji.dovoljeno(False,'Postavitev_statusa_sobe');

    if (Recepcija_prm='PALACE') and (not Prevedi_prm) and (not PrevediAll_prm) then begin
      Glob_NeuporabnaSoba := privilegiji.dovoljeno(False,'Postavitev_sobe_neuporabna');
//      Glob_StatusSobe := privilegiji.dovoljeno(False,'Postavitev_statusa_sobe');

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

    if AvansJeRacun_prm then
      Glob_RocniAvans := privilegiji.dovoljeno(False,'Rocni_vpis_koriscenja_avansega_racuna');

    if Facility then
      Glob_Facility := privilegiji.dovoljeno(False,'Facility_sinhronizacija');

    if IskanjeGostovNOVI_prm then
      Glob_ZdruzevanjeGostov := privilegiji.dovoljeno(False,'Zdruzevanje_Gostov');

    if PrioriteteDaNe AND PonudbeInRezerv_prm then
      Glob_ponudbe := privilegiji.dovoljeno(False,'Ponudbe');

    if RCG_prm then
      Glob_CallCenter := privilegiji.dovoljeno(False,'Call_center');

    if Kuhinja_NOVO_prm and ObrokiPrem_prm then
      Glob_UrejanjeObrokov := privilegiji.dovoljeno(False,'Urejanje obrokov');

// modul opombe
    if g_ModulOpombe then begin
      g_prio_UrejanjeOpomb := privilegiji.Dovoljeno(False,'Modul Opombe - Urejanje Opomb');
      g_prio_BrisanjeOpomb := privilegiji.Dovoljeno(False,'Modul Opombe - Brisanje Opomb');
      g_prio_UrejanjeVsehOpomb := privilegiji.Dovoljeno(False,'Modul Opombe - Urejanje vseh Opomb');
    end;
// modul opombe
// marjan 01.09.2018 - ne deluje privilegiji ?!
    if PrioriteteDaNe {AND RecListeLogIn_prm} then
      frmRecpMain.PostaviBurgerMenu(vidno,false)
    else
      frmRecpMain.PostaviBurgerMenu(vidno,true);

    NastaviGumbe;

    if Prioriteta_prm then
      Glob_PremestitevGosta := true;

  except
  end;


//  miPrijava.Enabled := true;
//  miOdjava.Enabled := true;
//  Pomo1.Enabled := Vidno;
//  Spremembagesla1.Enabled := Vidno;

end;

procedure TfrmRecpMain.FormShow(Sender: TObject);
var
 StyleName: string;

  Function CheckPrinter:Boolean;
  var i : integer;
    hPrinter: THandle;
    Device : array[0..255] of char;
    Driver : array[0..255] of char;
    Port   : array[0..255] of char;
    hDeviceMode: THandle;
  begin
    Printer.PrinterIndex := -1;
    Printer.GetPrinter(Device, Driver, Port, hDeviceMode);
    if not WinSpool.OpenPrinter(@Device, hPrinter, nil) then Begin
      ShowMessage('Tiskalnik napaka - ni default tiskalnika ! ');
      Result:=False;
    End
    else begin
      WinSpool.ClosePrinter(hPrinter);
      Result:=True;
    end;
  End;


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

  cbxVclStyles.Visible := ShowTheme;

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

  Sprozi_GetOsebaToken;

  dmKronologija.VpisiKronologijo(TekociObrat,  AppGlob.Uporabnik,now,'PRIJAVA V APLIKACIJO '+UpperCase(Application.Title)+' ŠIFRA OSEBE: '+ AppGlob.Uporabnik.ToString + ' ' + AppGlob.UporabnikovNaziv);
  TimerLogOut.Enabled := AvtoLogOut_prm<>0;

  Receptor.Caption := AppGlob.UporabnikovNaziv;
  UpostevajUporabnika;

  KonvertSQL.debug := false;
  KonvertSQL.Zapisi_SQL_Stavke_v_objekte('');

//KonvertSQL.Zapisi_SQL_Stavke;   // !!!!!



  if PisiMetra_prm AND Metra_ocx_prm {AND (not MetraXML_prm)} then begin
    try
      Form_Main:=TForm_Main.create(self);

      Form_Main.Inicializiraj;

    except
    end;
  end;

  RegistrirajVCV;

  DolociOsnovnePodatkeProjekta;

  Opozorilo_PotekelCenik;

  CheckPrinter;
end;

procedure TfrmRecpMain.fpCanCloseEx(Sender: TObject; ATabIndex: Integer; var ACanClose: Boolean);
var f : TForm;
begin
  f := TForm(fp.DockClients[ATabIndex]); //fp.ActivePageIndex
  f.ManualFloat(rect(0, 0, f.Width, f.Height));
  f.Close;
  frmRecpMain.fp.SelectNextPage(False, true);
  ACanClose := False;
end;

procedure TfrmRecpMain.fpUnDock(Sender: TObject; Client: TControl; NewTarget: TWinControl; var Allow: Boolean);
begin
  Allow := False;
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
try
  if dlgPlahta=nil then
      Application.CreateForm(TdlgPlahta, dlgPlahta);
  dlgPlahta.Oblika_rec_rez := 1;
  dlgPlahta.Oblika_kred := 1;
  dlgPlahta.Show;
except
 dlgPlahta.Free;
 dlgPlahta:=nil;
end;
end;

procedure TfrmRecpMain.btnPlahta_kredClick(Sender: TObject);
begin
try
  if dlgPlahta=nil then
      Application.CreateForm(TdlgPlahta, dlgPlahta);
  dlgPlahta.Oblika_rec_rez := 2;
  dlgPlahta.Oblika_kred := 2;
  dlgPlahta.Show;
except
 dlgPlahta.Free;
 dlgPlahta:=nil;
end;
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
     //dmBazeros.dbrecepcija.CloseDatasets;
     dmBazeros.dbrecepcija.connected:=false;
    except
  end;
end;
  
end;

procedure TfrmRecpMain.FormCreate(Sender: TObject);
var
   StyleName: string;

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
  SV.CloseStyle := TSplitViewCloseStyle(1);
  //STYLE MANAGEMENT
  for StyleName in TStyleManager.StyleNames do
    cbxVclStyles.Items.Add(StyleName);
  cbxVclStyles.ItemIndex := cbxVclStyles.Items.IndexOf(TStyleManager.ActiveStyle.Name);


  {
  if PdoxUsrs_prm <> '' then begin
    if Pos('TEMP',PdoxUsrs_prm) <> 0  then begin
      FDManager.NetFileDir := GetEnvVarValue('TEMP');
//      ShowMessage(FDManager.NetFileDir);
    end
    else
      FDManager.NetFileDir := PdoxUsrs_prm;
;
  end;
  }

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

  TimerAjpes.Enabled := eTurizem_prm AND eTurizemShowErr_prm;
  TimerAjpes.Interval := eTurizemInterval_prm;

  TimerLogOut.Enabled := false;
  TimerLogOut.Interval := AvtoLogOut_prm;

  if Maximized_Prog_prm then
    WindowState:=wsMaximized;
end;

procedure TfrmRecpMain.btnMetraClick(Sender: TObject);
begin
  Form_Main.PowerUser := UpperCase(AppGlob.UporabniskoIme) = 'ROS';
  Form_Main.show;
end;

procedure TfrmRecpMain.Spremembagesla1Click(Sender: TObject);
var
  lUporabnik : integer;
begin
  lUporabnik := appglob.Uporabnik;
  if not FDprijava then
    frmCitanjeOsebe.SpremeniGesloUporabniku(lUporabnik);
end;

procedure TfrmRecpMain.Button1Click(Sender: TObject);
begin
  RegistrirajVCV;
end;

procedure TfrmRecpMain.Button2Click(Sender: TObject);
var ID_g : Double;
    P,I,KR,Sp,D : string;
    DatRoj : TDateTime;
begin
//  ID_g := 0;
//  HITosebe_API.PrijaviHIT_Gosta(ID_g,P,I,KR,Sp,D,DatRoj);
end;

procedure TfrmRecpMain.cbxVclStylesChange(Sender: TObject);
begin
  TStyleManager.SetStyle(cbxVclStyles.Text);
end;



procedure TfrmRecpMain.imgMenuClick(Sender: TObject);
begin
  if SV.Opened then
    SV.Close
  else
    SV.Open;
end;

procedure TfrmRecpMain.btnKarticaClick(Sender: TObject);
begin
  CitajInPrikaziKartico;
end;


procedure TfrmRecpMain.FormoVpanelo(Sender:Tform);
begin
  Sender.parent:=pnlMain;
  Sender.Align := alclient;
  Sender.BorderIcons := [];
  Sender.BorderStyle := bsNone;
  if SV.Opened then
    SV.Close
end;

procedure TfrmRecpMain.FormoIzPanele(Sender:Tform);
begin
  Sender.parent:=nil;
  Sender.Align := alclient;
  Sender.BorderIcons := [];
  Sender.BorderStyle := bsSizeable;
  Sender.close;
end;

Procedure TfrmRecpMain.PripraviBMformo(pforma : Tform);
Begin
//pforma.WindowState:=wsMaximized;
  pforma.BorderIcons:=pforma.BorderIcons- [biMinimize];

  pforma.Top:=frmrecpMain.Top+pnlReceptor.Height+31; // 10 za border height
  pforma.left:=frmrecpMain.Left+sv.width;
  pforma.Position:=poDesigned;
  pforma.WindowState:=wsNormal;

// verzija 1
//  if SV.Opened then
//    SV.Close;
//  pforma.Position:=poDesigned;
//  pforma.Top:=frmrecpMain.Top+pnlReceptor.Height+31; // 10 za border height
//  pforma.left:=frmrecpMain.Left+sv.width;
//  pforma.width:=pnlmain.žwidth+10;
//  pforma.height:=pnlmain.height+10;
//  pforma.WindowState:=wsNormal;
End;

procedure TfrmRecpMain.PostaviBurgerMenu(const pvidno,NEupostevajprivilegije:boolean);
var i : Integer;
begin
 i:=0;
 catMenuItems.Categories[0].items.Clear;
 if pvidno then begin
 catMenuItems.Categories[0].Items.Add;
 catMenuItems.Categories[0].Items[i].Action:=actClose;
//
if privilegiji.dovoljeno(false,actprijava.Caption.ToUpper) or NEupostevajprivilegije then Begin
  inc(i);
  catMenuItems.Categories[0].Items.Add;
  catMenuItems.Categories[0].Items[i].Action:=actprijava;
End;
if privilegiji.dovoljeno(false,actOdjava.Caption.ToUpper) or NEupostevajprivilegije then Begin
 inc(i);
 catMenuItems.Categories[0].Items.Add;
 catMenuItems.Categories[0].Items[i].Action:=actOdjava;
End;
if privilegiji.dovoljeno(false,actRecListe.Caption.ToUpper) or NEupostevajprivilegije then Begin
 inc(i);
 catMenuItems.Categories[0].Items.Add;
 catMenuItems.Categories[0].Items[i].Action:=actRecListe;
End;
if privilegiji.dovoljeno(false,actRezervacije.Caption.ToUpper) or NEupostevajprivilegije then Begin
 inc(i);
 catMenuItems.Categories[0].Items.Add;
 catMenuItems.Categories[0].Items[i].Action:=actRezervacije;
End;
if privilegiji.dovoljeno(false,actBelezke.Caption.ToUpper) or NEupostevajprivilegije then Begin
 inc(i);
 catMenuItems.Categories[0].Items.Add;
 catMenuItems.Categories[0].Items[i].Action:=actBelezke;
End;
if privilegiji.dovoljeno(false,actDnevniObracun.Caption.ToUpper) or NEupostevajprivilegije then Begin
 inc(i);
 catMenuItems.Categories[0].Items.Add;
 catMenuItems.Categories[0].Items[i].Action:=actDnevniObracun;
End;
if privilegiji.dovoljeno(false,actStatistika.Caption.ToUpper) or NEupostevajprivilegije then Begin
 inc(i);
 catMenuItems.Categories[0].Items.Add;
 catMenuItems.Categories[0].Items[i].Action:=actStatistika;
End;

if privilegiji.dovoljeno(false,actHotel.Caption) or NEupostevajprivilegije then Begin
 inc(i);
 catMenuItems.Categories[0].Items.Add;
 catMenuItems.Categories[0].Items[i].Action:=actHotel;
End;

// if btnPlahta.Visible then begin
if btnPlahta.Visible and (privilegiji.dovoljeno(false,actPlahta.Caption) or NEupostevajprivilegije) then Begin
 inc(i);
 catMenuItems.Categories[0].Items.Add;
 catMenuItems.Categories[0].Items[i].Action:=actPlahta;
end;

// if btnPlahta_kred.Visible then begin
if btnPlahta_kred.Visible and (privilegiji.dovoljeno(false,actPlahtaKred.Caption) or NEupostevajprivilegije) then Begin
 inc(i);
 catMenuItems.Categories[0].Items.Add;
 catMenuItems.Categories[0].Items[i].Action:=actPlahtaKred;
end;
 if PisiKonica_prm OR PisiSALTO_prm OR PisiRFID_prm then begin
   inc(i);
   catMenuItems.Categories[0].Items.Add;
   catMenuItems.Categories[0].Items[i].Action:=actKartica;
 end;
 if PisiMetra_prm AND Metra_ocx_prm {AND (not MetraXML_prm)} then begin
   inc(i);
   catMenuItems.Categories[0].Items.Add;
   catMenuItems.Categories[0].Items[i].Action:=actMetra;
 end;
 end;
 if i<>0 then // ko ni logina
   inc(i);
 catMenuItems.Categories[0].Items.Add;
 catMenuItems.Categories[0].Items[i].Action:=actLogin;
 inc(i);
 catMenuItems.Categories[0].Items.Add;
 catMenuItems.Categories[0].Items[i].Action:=actLogout;
 if pvidno or NEupostevajprivilegije then begin
   inc(i);
   catMenuItems.Categories[0].Items.Add;
   catMenuItems.Categories[0].Items[i].Action:=actZamenjajGeslo;
 end;
end;

function IdleTime: DWord;
var
  LastInput: TLastInputInfo;
begin
  LastInput.cbSize := SizeOf(TLastInputInfo);
  GetLastInputInfo(LastInput);
  Result := (GetTickCount - LastInput.dwTime) DIV 1000;
end;

procedure TfrmRecpMain.TimerLogOutTimer(Sender: TObject);
begin
  Label1.Caption := Format('System idle time: %d s', [IdleTime]);

  if (AvtoLogOut_prm<>0) and (IdleTime > AvtoLogOut_prm) then begin
    ActLogoutExecute(Sender);
    ActLoginExecute(Sender);
  end;
end;

procedure TfrmRecpMain.TimerAjpesTimer(Sender: TObject);
begin
  if eTurizem_prm AND eTurizemShowErr_prm then begin
    frmNapaka.Open_sqlNapaka;
    if not (frmNapaka.sqlNapaka.Eof AND frmNapaka.sqlNapaka.Bof) then begin

      TimerAjpes.Enabled := false;

      frmNapaka.ShowModal;

      TimerAjpes.Enabled := true;

    end;
    frmNapaka.sqlNapaka.Close;
  end;
end;

//marjan test edit
//marjan test edit 2

//igor test edit 1

end.
