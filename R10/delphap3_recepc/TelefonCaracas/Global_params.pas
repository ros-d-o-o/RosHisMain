unit Global_params;

interface
uses
  SysUtils,Classes;

const
  Koncni_str : string = 'konèni';
  Vmesni_str : string = '. vmesni';
  Prosti_str : string = 'prosti';
  Prosti_rac_str : string = 'Prosti raèun';
  Prosto_kap_str : string = 'PROSTO';

  Prosta_Stat_str : string = 'Prosta';
  Zased_Stat_str : string = 'ZASEDENA';
  Odhod_Stat_str : string = 'odhod';
  Neocis_Stat_str : string = 'Neoèišèena';
  Neupor_Stat_str : string = 'Neuporabna';

  OpisDrzava_str : string = 'Slovenija';
  SIT_str : string = 'SIT';
  Stor_kolic_str : string = 'kolièinska';
  Stor_traja_str : string = 'trajajoèa';

  CRLF: string = #$0d+#$0a;

var
  Priimek__Ime_prm : boolean;
  ZahtevaDajatve_prm : boolean;
  ZahtevaDajatve2_prm : boolean;
  OproscenJeTG_TP_prm : integer;
  SifraDajatve2_prm : integer;
  SifPrijavnina_prm : integer;
  ValutaDajatveSIT_prm : boolean;
  DefValuta_prm : integer;
  NoviKreditor_prm : boolean;
  NosilecKreditor_prm : boolean;
  ZacetniObrok_prm : string;
  DefaultZaseda_prm : string;
  PrikazTP_MZ_prm : boolean;
  PisiVingCard_prm : boolean;
  PisiMetra_prm : boolean;
  MetraObrat_prm : boolean;
  ModTisoc_prm : boolean;
  DrugiInput_prm : boolean;
  ACCESS : INTEGER = 111; // METRA ŠIFRA STORITVE
  PotLCC_prm : string;
  PotMetra_prm : string;
  PotGosti_prm : string;
  RazbijP_I_prm : boolean;
  Recepcija_prm : string;
  VecObratov_prm : boolean;
  VecKategorij_prm : boolean;
  ZDR_Cenik_prm : integer;
  SifPlacSam_prm : integer;
  SifPlacAgen_prm : integer;
  KontrolaStor_ZDR_prm : boolean;
  CheckUporabnik_prm : boolean;
  BlokadaStatGost_prm : boolean;
  TekstOpisRacuna_prm : string;
  StatusSobeOdjava_prm : integer;
  TipKreditor_prm : integer;
  StKopijRac_prm : integer;
  StKopijDob_prm : integer;
  OutputBin_Rac_prm,
  OutputBin_Izp_prm : integer;
  PreviewRacun_prm : boolean;
  PreviewInfRac_prm : boolean;
  PrekiniNPL_Prosti_prm : boolean;
  KoncniRezime_prm : boolean;
  PrivzetiDNZ_DZ_prm : boolean;
  Dokument_id_prm : boolean;
  GlokadaGosta_prm : boolean;
  OhraniGosta_prm : boolean;
  ProvizijaMenj_prm : Double;
  SrednjiTecaj_prm,PlacilniTecaj_prm : integer;
  JezikovnaSkupina_prm : boolean;
  TipPrograma_prm : boolean;
  DeviznaPlacila_prm : boolean;
  DDV_prm,Kriterij_prm : boolean;
  Mirovanje_prm,IzpisMirovanje_prm : boolean;
  F10_F11_prm : boolean;
  Rekreacija_prm : boolean;
  AnalitRacun_prm : boolean;
  ZnesPopustPrej_prm : boolean;
  IzpisKart_prm,IzpisKartPotr_prm : boolean;
  PotKarte_prm : string;
  TarifaTakse_prm : integer;
  PlaciloPrenos_prm : integer;
  PlacZZZS_prm : integer;
  KontrolaZZZS_prm : boolean;

  Obrac_PoPlacilih_prm : boolean;
  AnalitikaObr_prm : boolean;
  BlokadaMejUre_prm : Integer;

  GastroNaziv_prm : boolean;
  Recepc_Zdrav_prm : string;
  Rec_Zdr_prm : Integer;
  SkrijPogCene_prm : boolean;
  KontrolaTG_prm : boolean;
  SifraPopravek_prm : Integer;
  Auto_TT_prm : boolean;
  Auto_Agenc_prm : boolean;
  Placilo_Voucher_prm : Integer;

  SortDrzava_def_prm : Integer;
  OmejitevIskanja_prm : Integer;
  AutoSearch_prm : boolean;
  HitraPrijava_prm : boolean;
  TipiInvert_prm : Integer;

  LomiCenik_prm : boolean;
  Status_otrok_prm : integer;
  Kuhinj_otrok_prm : integer;

  ImePrijava_dat_prm : string;
  StrM_IzlociUNZ_prm : integer;
  CheckUNZ_termini_prm : boolean;
  ObdelajZakup_prm : boolean;
  TP_najem_prm : integer;

  Storitev_KD_prm,
  Storitev_KS_prm,
  Storitev_VD_prm,
  Storitev_VS_prm : integer;

  CheckPTT_prm : boolean;
  ImePTTracunalnik_prm : string;
  TekociObratPTT : Integer;
  SifraPTT_prm : Integer;
  Kabina_1_prm : Integer;
  Kabina_2_prm : Integer;
  Kabina_3_prm : Integer;
  Kabina_4_prm : Integer;
  VsiTelefoni_prm : boolean;

  TopMargin_prm,
  LeftMargin_prm,
  BottomMargin_prm : Integer;

  Frm_H_prm,
  Frm_W_prm,
  Frm_L_prm,
  Frm_T_prm,
  Cel_H_prm,
  Cel_W_prm,
  Cel_Max_prm : Integer;

  Prevedi_prm : boolean;

  { osnovni direktorij za word dokumente }
  FPotZaWord : string;

  {parametri za CARACAS}
  potDoCaracas_prm: String;
  citajCaracas_prm: String;
  pisiImpulze_prm: String;
  newCkInCkOutRecord_prm: String;

  {parametri za PyTVVDA}
  potPyTVVDA_prm: String;
  citajPyTVVDA_prm: String;
  posljiRoomBill_prm: String;
  CNSVDA_prm: String;
  VDAmapRoom_prm: Boolean;
  vdaSrbToCro_prm: Boolean;
  napolniImePriimekVDA_prm: Boolean;
  VDAPayTVRoomMapFile_prm: String;
  VDADiv_prm: Integer;
  VDALog_prm: String;

  {parametri za CNS}
  citajCNS_prm: String;
  rezUraOdCNS_prm: TDateTime;
  rezUraDoCNS_prm: TDateTime;
  rezIntervalCNS_prm: Integer;
  intervalZahtGost_prm: Integer;
  Stat_CheckIn_prm,
  Stat_CheckOut_prm,
  Stat_Rezerv_prm : Integer;

  {parametri za POSE}
  potDoPOSEZahtevki_prm, potDoPOSEOdgovori_prm, zaBranjePOSE_prm, citajPOSE_prm, poseObrat_prm : String;
  poseInterval_prm: Integer;
  poseLogirajVse_prm: Boolean;
  poseBrisiNepravilenObrat: Boolean;

  {parametri za MEN PayTV}
  potPyTVMEN_prm: String;
  intervalPyTVMEN_prm: Integer;
  citajPyTVMEN_prm: String;
  vic_prm, vco_prm, enableVideo_prm: String;
  pisiVBazo_prm, obratIzSobe_prm, vecSistemov_prm: String;

  {skupni parametri}
  intervalBranja_prm: Integer;
  workPath_prm: String;
  SifraPyTV_prm: Integer;
  SifraPyBar_prm: Integer;
  SifraInternet_prm: Integer;
  valutaPayTV_prm: Integer;
  vodilnaValuta_prm: Integer;
  preklopValute_prm: Boolean;
  casPreklopaValute_prm: String;
  mrtviCasPreklopaValute_prm: String;
  novaValuta_prm: Integer;
  ZnesekPTT_prm: Boolean;
  neBrisiPayTV_prm: Boolean;

  {PyTVeona}
  citajPyTVEona_prm: String;
  eonaServerPort_prm: Integer;
  eonaLogLevel_prm: Integer;
  eonaValuta_prm: Integer;
  eonaStoritevId_prm: Integer;
  eonaResyncDb_prm: Boolean;
  eonaLAInterval_prm: Integer;

  {BBSM}
  citajBBSM_prm: String;
  BBSMServerPort_prm: Integer;
  BBSMLogLevel_prm: Integer;
  BBSMValuta_prm: Integer;
  BBSMStoritevId_prm: Integer;
  BBSMResyncDb_prm: Boolean;

  {AHL}
  citajAHL_prm: String;
  AHLLogLevel_prm: Integer;
  AHLServerIP_prm: String;
  AHLServerPort_prm: String;
  AHLReconnectInterval_prm: Integer;
  AHLIdleInterval_prm: Integer;
  AHLResendRecord_prm: Integer;
  AHLACKTimeOut_prm: Integer;
  AHLRacunaj_prm: Boolean;

  {INHOVA}
  citajINHOVA_prm: String;
  INHOVALogLevel_prm: Integer;
  INHOVAServerIP_prm: String;
  INHOVAServerPort_prm: String;
  INHOVAReconnectInterval_prm: Integer;
  INHOVAIdleInterval_prm: Integer;
  INHOVAResendRecord_prm: Integer;
  INHOVAACKTimeOut_prm: Integer;
  INHOVARacunaj_prm: Boolean;

  {PCTC}
  citajPCTC_prm: String;
  comPortPCTC_prm: Integer;
  baudPCTC_prm: Integer;

  {Eclipse}
  citajEclipse_prm: String;
  comPortEclipse_prm: Integer;
  baudEclipse_prm: Integer;
  reSendEclipse_prm: Integer;
  eclipseZaracunavaj_prm: Boolean;
  eclipseValuta_prm: Integer;
  eclipseTraceLines_prm: Integer;
  eclipseReSendInterval_prm: Integer;
  eclipseCheckInBuffInterval_prm: Integer;
  eclipseCheckOutBuffInterval_prm: Integer;
  eclipseLogLevel_prm: Integer;
  itemLength_prm: Integer;
  balanceLength_prm: Integer;

procedure InicializirajGlobalneParametre;
function ZapisiVodilnoValuto(valuta: Integer): Boolean;
function IzklopiPreklopValute: Boolean;
Function  Beseda_V_Stevila(Beseda : String):Variant;
Function  Beseda(Stavek: STring; katera : Integer): String;

procedure Prevedi_vse_forme(profil : Integer);
procedure Prevedi_formo(profil : Integer; forma:TComponent);


implementation
uses
  IniFiles, AppGlob, UnitPrevod;

procedure InicializirajGlobalneParametre;
begin
  Priimek__Ime_prm     := false;
  ZahtevaDajatve_prm   := false;
  ZahtevaDajatve2_prm  := false;
  OproscenJeTG_TP_prm  := 0;
  SifraDajatve2_prm    := 2;
  SifPrijavnina_prm    := 0;
  ValutaDajatveSIT_prm := false;
  DefValuta_prm        := 0;
  NoviKreditor_prm     := false;
  NosilecKreditor_prm  := false;
  ZacetniObrok_prm     := 'K';
  DefaultZaseda_prm    := 'N';
  PrikazTP_MZ_prm      := false;
  PisiVingCard_prm     := false;
  PisiMetra_prm        := false;
  MetraObrat_prm       := false;
  ModTisoc_prm         := false;
  DrugiInput_prm       := false;
  PotLCC_prm           := '';
  PotMetra_prm         := '';
  PotGosti_prm         := 'c:\delphap3\programi\';
  RazbijP_I_prm        := true;
  Recepcija_prm        := '';
  VecObratov_prm       := false;
  VecKategorij_prm     := true;
  ZDR_Cenik_prm        := 0;
  SifPlacSam_prm       := 51;
  SifPlacAgen_prm      := 65;
  KontrolaStor_ZDR_prm := false;
  CheckUporabnik_prm   := true;
  BlokadaStatGost_prm  := false;
  TekstOpisRacuna_prm  := 'NOÈITEV Z ZAJTRKOM';
  StatusSobeOdjava_prm := 0;
  TipKreditor_prm      := 3;
  StKopijRac_prm       := 2;
  StKopijDob_prm       := 1;
  OutputBin_Rac_prm    := 0;
  OutputBin_Izp_prm    := 0;
  PreviewRacun_prm     := false;
  PreviewInfRac_prm    := false;
  PrekiniNPL_Prosti_prm:= false;
  KoncniRezime_prm     := true;
  PrivzetiDNZ_DZ_prm   := true;
  Dokument_id_prm      := false;

  GlokadaGosta_prm     := false;
  OhraniGosta_prm      := false;

  JezikovnaSkupina_prm := false;
  TipPrograma_prm      := false;
  ProvizijaMenj_prm := 0;
  SrednjiTecaj_prm     := 0;
  SrednjiTecaj_prm     := 0;
  DeviznaPlacila_prm   := false;
  DDV_prm              := false;
  Kriterij_prm         := false;
  Mirovanje_prm        := false;
  IzpisMirovanje_prm   := false;
  F10_F11_prm          := false;
  Rekreacija_prm       := false;
  AnalitRacun_prm      := false;
  ZnesPopustPrej_prm   := false;
  IzpisKart_prm        := false;
  IzpisKartPotr_prm    := false;
  PotKarte_prm         := '';
  TarifaTakse_prm      := 0;
  PlaciloPrenos_prm    := 99;
  PlacZZZS_prm         := 0;
  KontrolaZZZS_prm     := false;
  AnalitikaObr_prm     := true;
  Obrac_PoPlacilih_prm := false;
  GastroNaziv_prm      := false;
  Recepc_Zdrav_prm     := 'X';
  SkrijPogCene_prm     := false;
  KontrolaTG_prm       := false;
  SifraPopravek_prm    := 0;
  Auto_TT_prm          := false;
  Auto_Agenc_prm       := false;
  Placilo_Voucher_prm  := 0;
  BlokadaMejUre_prm    := 0;
  SortDrzava_def_prm   := 0;
  OmejitevIskanja_prm  := 0;
  AutoSearch_prm       := true;
  HitraPrijava_prm     := true;
  TipiInvert_prm       := 0;

  LomiCenik_prm        := false;
  Status_otrok_prm     := 3;
  Kuhinj_otrok_prm     := 12;

  ImePrijava_dat_prm   := 'PRIJAVA.DAT';
  StrM_IzlociUNZ_prm   := 0;
  CheckUNZ_termini_prm := true;
  ObdelajZakup_prm     := false;
  TP_najem_prm         := 0;

  Storitev_KD_prm      := 100;
  Storitev_KS_prm      := 101;
  Storitev_VD_prm      := 102;
  Storitev_VS_prm      := 103;

  CheckPTT_prm         := false;
  ImePTTracunalnik_prm := '';
  SifraPTT_prm         := 1;
  Kabina_1_prm         := 0;
  Kabina_2_prm         := 0;
  Kabina_3_prm         := 0;
  Kabina_4_prm         := 0;
  VsiTelefoni_prm      := false;

  TopMargin_prm        := 0;
  LeftMargin_prm       := 0;
  BottomMargin_prm     := 0;

  Frm_H_prm            := 600;
  Frm_W_prm            := 796;
  Frm_L_prm            := 2;
  Frm_T_prm            := 0;
  Cel_H_prm            := 26;
  Cel_W_prm            := 58;
  Cel_Max_prm          := 12;

  Stat_CheckIn_prm := 1;
  Stat_CheckOut_prm := 0;
  Stat_Rezerv_prm := 1;

  Prevedi_prm          := false;


  if IniFileName<>'' then
    begin
      with TIniFile.Create(IniFileName) do
        begin
          Priimek__Ime_prm     := ReadString('PARAMETRI','LOCENI PRIIMEK IME','0') = '1';
          ZahtevaDajatve_prm   := ReadString('PARAMETRI','ZAHTEVA DAJATVE','0') = '1';
          ZahtevaDajatve2_prm  := ReadString('PARAMETRI','ZAHTEVA DAJATVE2','0') = '1';
          OproscenJeTG_TP_prm  := ReadInteger('PARAMETRI','OPROSCEN TG_TP', 0);
          SifraDajatve2_prm    := ReadInteger('PARAMETRI','SIFRA DAJATVE2', 2);
          SifPrijavnina_prm    := ReadInteger('PARAMETRI','SIFRA PRIJAVNINE', 0);
          DefValuta_prm        := ReadInteger('PARAMETRI','DEF VALUTA', 0);
          Zaokrozi             := ReadString('PARAMETRI','ZAOKROZI','1') = '1';
          ValutaDajatveSIT_prm := ReadString('PARAMETRI','VALUTA DAJATVE SIT','0') = '1';
          NoviKreditor_prm     := ReadString('PARAMETRI','NOVI KREDITOR','0') = '1';
          NosilecKreditor_prm  := ReadString('PARAMETRI','PRENOS NOSILCA','0') = '1';
          ZacetniObrok_prm     := ReadString('PARAMETRI','ZACETNI OBROK','K');
          DefaultZaseda_prm    := ReadString('PARAMETRI','ZASEDA LEZISCE','N');
          PrikazTP_MZ_prm      := ReadString('PARAMETRI','ZASEDENOST TIPI MZ','0') = '1';
          PisiVingCard_prm     := ReadString('PARAMETRI','PISI VINGCARD','0') = '1';

          PisiMetra_prm        := ReadString('PARAMETRI','PISI METRA','0') = '1';
          PotLCC_prm           := ReadString('PARAMETRI','POT LCC','');
          MetraObrat_prm       := ReadString('PARAMETRI','METRA OBRAT','0') = '1';
          ModTisoc_prm         := ReadString('PARAMETRI','SOBA 4-3 CIFRE','0') = '1';
          DrugiInput_prm       := ReadString('PARAMETRI','DRUGI INPUT','0') = '1';
          ACCESS               := ReadInteger('PARAMETRI','METRA ACCESS', 111);
          PotMetra_prm         := ReadString('PARAMETRI','POT IN IME METRA','');

          PotGosti_prm         := ReadString('PARAMETRI','POT GOSTI','c:\delphap3\programi\');
          RazbijP_I_prm        := ReadString('PARAMETRI','RAZBIJ PRIIMEK IME','1') = '1';
          Recepcija_prm        := ReadString('PARAMETRI','RECEPCIJA','XX');
          VecObratov_prm       := ReadString('PARAMETRI','VEC OBRATOV','0') = '1';
          VecKategorij_prm     := ReadString('PARAMETRI','VEC KATEGORIJ','0') = '1';
          ZDR_Cenik_prm        := ReadInteger('PARAMETRI','OBRAT ZDR CENIK', 0);
          SifPlacSam_prm       := ReadInteger('PARAMETRI','PLACNIK - SAMOPLACNIK', 51);
          SifPlacAgen_prm      := ReadInteger('PARAMETRI','PLACNIK - AGENCIJA', 65);
          KontrolaStor_ZDR_prm := ReadString('PARAMETRI','KONTROLA ZDRAVSTVO','0') = '1';
          CheckUporabnik_prm   := ReadString('PARAMETRI','UPOSTAVAJ PRIORITETO','1') = '1';
          BlokadaStatGost_prm  := ReadString('PARAMETRI','BLOKADA STATISTIKE GOSTOV','0') = '1';
          TekstOpisRacuna_prm  := ReadString('PARAMETRI','OPIS DELITVE','NOÈITEV Z ZAJTRKOM');
          StatusSobeOdjava_prm := ReadInteger('PARAMETRI','STATUS SOBE OB ODJAVI', 0);
          TipKreditor_prm      := ReadInteger('PARAMETRI','TIP KREDITOR', 3);

          StKopijRac_prm       := ReadInteger('PARAMETRI','KOPIJE RACUNA', 2);
          StKopijDob_prm       := ReadInteger('PARAMETRI','KOPIJE DOBAVNIC', 1);
          OutputBin_Rac_prm    := ReadInteger('PARAMETRI','PREDAL RACUN',0);
          OutputBin_Izp_prm    := ReadInteger('PARAMETRI','PREDAL IZPIS',0);

          LomiCenik_prm        := ReadString('PARAMETRI','ODJAVA KONTROLA CENIKA','0') = '1';
          PreviewRacun_prm     := ReadString('PARAMETRI','PREDOGLED RACUNA','0') = '1';
          PreviewInfRac_prm    := ReadString('PARAMETRI','PREDOGLED INFO RACUNA','0') = '1';
          PrekiniNPL_Prosti_prm:= ReadString('PARAMETRI','BLOKADA NEPLACAN PROSTI','0') = '1';
          KoncniRezime_prm     := ReadString('PARAMETRI','KONCNI JE REZIME','1') = '1';
          PrivzetiDNZ_DZ_prm   := ReadString('PARAMETRI','PRIVZETI DNZ_DZ','1') = '1';
          Dokument_id_prm      := ReadString('PARAMETRI','DOKUMENT_ID','0') = '1';

          GlokadaGosta_prm     := ReadString('PARAMETRI','BLOKADA PODATKOV GOSTA','0') = '1';
          OhraniGosta_prm      := ReadString('PARAMETRI','OHRANI PODATKE GOSTA','0') = '1';

          JezikovnaSkupina_prm := ReadString('PARAMETRI','JEZIKOVNA SKUPINA','0') = '1';
          TipPrograma_prm      := ReadString('PARAMETRI','TIP PROGRAMA','0') = '1';
          SrednjiTecaj_prm     := ReadInteger('PARAMETRI','SREDNJI TECAJ', 0);
          PlacilniTecaj_prm    := ReadInteger('PARAMETRI','PLACILNI TECAJ', 0);
          DeviznaPlacila_prm   := ReadString('PARAMETRI','DEVIZNA PLACILA','0') = '1';
          DDV_prm              := ReadString('PARAMETRI','DDV','0') = '1';
          Kriterij_prm         := ReadString('PARAMETRI','ZDRUZITVENI KRITERIJI','0') = '1';
          Mirovanje_prm        := ReadString('PARAMETRI','MIROVANJE','0') = '1';
          IzpisMirovanje_prm   := ReadString('PARAMETRI','IZPIS MIROVANJE','0') = '1';
          F10_F11_prm          := ReadString('PARAMETRI','F10_F11','0') = '1';
          Rekreacija_prm       := ReadString('PARAMETRI','REKREACIJA','0') = '1';
          AnalitRacun_prm      := ReadString('PARAMETRI','ANALITICNI RACUN','0') = '1';
          ZnesPopustPrej_prm   := ReadString('PARAMETRI','ZNESKOVNI POPUST PREJ','0') = '1';
          TarifaTakse_prm      := ReadInteger('PARAMETRI','TARIFA TAKSE', 0);
          CheckPTT_prm         := ReadString('PARAMETRI','CHECK PTT','0') = '1';
          ImePTTracunalnik_prm := ReadString('PARAMETRI','IME PTT RACUNALNIK','ZDRAVSTVO1');
          TekociObratPTT       := ReadInteger('PARAMETRI','TekociObrat', 1);
          SifraPTT_prm         := ReadInteger('PARAMETRI','SIFRA PTT', 1);
          Kabina_1_prm         := ReadInteger('PARAMETRI','KABINA_1', 0);
          Kabina_2_prm         := ReadInteger('PARAMETRI','KABINA_2', 0);
          Kabina_3_prm         := ReadInteger('PARAMETRI','KABINA_3', 0);
          Kabina_4_prm         := ReadInteger('PARAMETRI','KABINA_4', 0);
          VsiTelefoni_prm      := ReadString('PARAMETRI','VSI TELEFONI','0') = '1';
          PlaciloPrenos_prm    := ReadInteger('PARAMETRI','SIFRA PLACILA PRENOS OBRATI', 99);
          PlacZZZS_prm         := ReadInteger('PARAMETRI','SIFRA PLACILA ZZZS', 0);
          KontrolaZZZS_prm     := ReadString('PARAMETRI','KONTROLA ZZZS','0') = '1';
          AnalitikaObr_prm     := ReadString('PARAMETRI','ANALITIKA OBRACUNA','1') = '1';
          Obrac_PoPlacilih_prm := ReadString('PARAMETRI','OBRACUN PO PLACILIH','0') = '1';
          GastroNaziv_prm      := ReadString('PARAMETRI','GASTRO NAZIV','0') = '1';
          Recepc_Zdrav_prm     := ReadString('PARAMETRI','RECEPC_ZDRAVSTVO','X');
          SkrijPogCene_prm     := ReadString('PARAMETRI','SKRIJ POGODBENE CENE','0') = '1';
          KontrolaTG_prm       := ReadString('PARAMETRI','KONTROLA TG ZA SKUPINO','0') = '1';
          SifraPopravek_prm    := ReadInteger('PARAMETRI','SIFRA POPRAVEK', 0);
          Auto_TT_prm          := ReadString('PARAMETRI','AUTO OBRACUN TAKSE','0') = '1';
          Auto_Agenc_prm       := ReadString('PARAMETRI','AUTO ODJAVA AGENCIJ','0') = '1';
          Placilo_Voucher_prm  := ReadInteger('PARAMETRI','PLACILO VOUCHER', 0);
          BlokadaMejUre_prm    := ReadInteger('PARAMETRI','BLOKADA URE OBRACUNA', 0);
          SortDrzava_def_prm   := ReadInteger('PARAMETRI','SORT DRZAVA', 0);
          OmejitevIskanja_prm  := ReadInteger('PARAMETRI','OMEJITEV ISKANJA', 0);
          AutoSearch_prm       := ReadString('PARAMETRI','AUTO ISKANJE','1') = '1';
          TipiInvert_prm       := ReadInteger('PARAMETRI','TIPI IZ INVERTOV', 0);
          HitraPrijava_prm     := ReadString('PARAMETRI','HITRA PRIJAVA','1') = '1';

          ImePrijava_dat_prm   := ReadString('PARAMETRI','IME PRIJAVA_DAT','PRIJAVA.DAT');
          StrM_IzlociUNZ_prm   := ReadInteger('PARAMETRI','STRM IZLOCI UNZ', 0);
          CheckUNZ_termini_prm := ReadString('PARAMETRI','AUTO UNZ TERMINI','1') = '1';
          ObdelajZakup_prm     := ReadString('PARAMETRI','OBDELAVA ZAKUPA PLAHTA','0') = '1';
          TP_najem_prm         := ReadInteger('PARAMETRI','TIP PROSTOR NAJEM', 0);

          Status_otrok_prm     := ReadInteger('PARAMETRI','STATUS OTROK STAR', 3);
          Kuhinj_otrok_prm     := ReadInteger('PARAMETRI','KUHINJ OTROK STAR', 12);

          Storitev_KD_prm      := ReadInteger('PARAMETRI','KOSILO DODATNO', 100);
          Storitev_KS_prm      := ReadInteger('PARAMETRI','KOSILO STORNO', 101);
          Storitev_VD_prm      := ReadInteger('PARAMETRI','VECERJA DODATNO', 102);
          Storitev_VS_prm      := ReadInteger('PARAMETRI','VECERJA STORNO', 103);

          TopMargin_prm        := ReadInteger('PARAMETRI','TOP MARGIN RACUN', 0);
          LeftMargin_prm       := ReadInteger('PARAMETRI','LEFT MARGIN RACUN', 0);
          BottomMargin_prm     := ReadInteger('PARAMETRI','BOTTOM MARGIN RACUN', 0);

          Frm_H_prm            := ReadInteger('PARAMETRI','Frm_H', 600);
          Frm_W_prm            := ReadInteger('PARAMETRI','Frm_W', 796);
          Frm_L_prm            := ReadInteger('PARAMETRI','Frm_L', 2);
          Frm_T_prm            := ReadInteger('PARAMETRI','Frm_T', 0);
          Cel_H_prm            := ReadInteger('PARAMETRI','Cel_H', 26);
          Cel_W_prm            := ReadInteger('PARAMETRI','Cel_W', 58);
          Cel_Max_prm          := ReadInteger('PARAMETRI','Cel_Max', 12);

          IzpisKart_prm        := ReadString('PARAMETRI','IZPIS KARTE','0') = '1';
          IzpisKartPotr_prm    := ReadString('PARAMETRI','IZPIS KARTE POTRDILO','0') = '1';
          PotKarte_prm         := ReadString('PARAMETRI','POT KARTE','');

          Prevedi_prm          := ReadString('PARAMETRI','PREVEDI FORME','0') = '1';
          {CARACAS}
          potDoCaracas_prm     := ReadString('PARAMETRI','POT DO CARACAS','');
          citajCaracas_prm     := ReadString('PARAMETRI','BERI CARACAS','0');
          pisiImpulze_prm     := ReadString('PARAMETRI','PISI IMPULZE V BAZO','1');
          newCkInCkOutRecord_prm     := ReadString('PARAMETRI','NOV RECORD ZA CHECKIN CHECKOUT','0');

          {PyTVVDA}
          potPyTVVDA_prm       := ReadString('PARAMETRI','POT DO PAYTV VDA','');
          citajPyTVVDA_prm     := ReadString('PARAMETRI','BERI PAYTV VDA','0');
          intervalZahtGost_prm := ReadInteger('PARAMETRI','INTERVAL ZAHTEVE GOSTA',500);
          posljiRoomBill_prm   := ReadString('PARAMETRI','POSLJI ROOMBILL','0');
          obratIzSobe_prm      := ReadString('PARAMETRI','DOLOCI OBRAT IZ SOBE','0');
          CNSVDA_prm     := ReadString('PARAMETRI','UPRAVLJAJ VDA CNS','0');
          VDAmapRoom_prm := ReadBool('PARAMETRI', 'MAPIRAJ VDA', false);
          vdaSrbToCro_prm := ReadBool('PARAMETRI', 'SRBVCRO', false);
          napolniImePriimekVDA_prm := ReadBool('PARAMETRI', 'PRIIMEK2X', false);
          VDAPayTVRoomMapFile_prm := ReadString('PARAMETRI','DATOTEKA ZA MAPIRANJE','VDAPayTVRoomMap.txt');
          VDADiv_prm := ReadInteger('PARAMETRI','DIVIDER',100);
          VDALog_prm := ReadString('PARAMETRI','VDA LOG FILE','');

          {PyTVeona}
          citajPyTVEona_prm      := ReadString('EONA','BERI','0');
          eonaServerPort_prm   := ReadInteger('EONA','PORT', 5001);
          eonaLogLevel_prm   := ReadInteger('EONA','LOG LEVEL', 1);
          eonaValuta_prm     := ReadInteger('EONA','VALUTA', 978);
          eonaStoritevId_prm     := ReadInteger('EONA','STORITEV', 121);
          eonaResyncDb_prm    := ReadBool('EONA','RESYNC DB', false);
          eonaLAInterval_prm     := ReadInteger('EONA','LINK ALIVE INTERVAL', 600);

          {PCTC}
          citajPCTC_prm := ReadString('PCTC','BERI', '0');
          comPortPCTC_prm := ReadInteger('PCTC','PORT', 1);
          baudPCTC_prm := ReadInteger('PCTC','BAUD', 9600);

          {Eclipse}
          citajEclipse_prm := ReadString('ECLIPSE','BERI', '0');
          comPortEclipse_prm := ReadInteger('ECLIPSE','PORT', 1);
          baudEclipse_prm := ReadInteger('ECLIPSE','BAUD', 9600);
          reSendEclipse_prm := ReadInteger('ECLIPSE','RESEND', 3);
          eclipseZaracunavaj_prm := ReadBool('ECLIPSE','ZARACUNAVAJ', false);
          eclipseValuta_prm := ReadInteger ('ECLIPSE', 'VALUTA', 978);
          eclipseTraceLines_prm := ReadInteger ('ECLIPSE', 'TRACELINES', 100);
          eclipseReSendInterval_prm := ReadInteger ('ECLIPSE', 'RESEND INTERVAL', 500);
          eclipseCheckInBuffInterval_prm := ReadInteger ('ECLIPSE', 'CHECK INBUFF INTERVAL', 1000);
          eclipseCheckOutBuffInterval_prm := ReadInteger ('ECLIPSE', 'CHECK OUTBUFF INTERVAL', 1000);
          eclipseLogLevel_prm := ReadInteger('ECLIPSE','LOG LEVEL', 1);
          itemLength_prm := ReadInteger('ECLIPSE','ITEM LENGTH', 8);
          balanceLength_prm := ReadInteger('ECLIPSE','BALANCE LENGTH', 8);

          {bbsm}
          citajBBSM_prm      := ReadString('BBSM','BERI','0');
          BBSMServerPort_prm   := ReadInteger('BBSM','PORT', 6001);
          BBSMLogLevel_prm   := ReadInteger('BBSM','LOG LEVEL', 1);
          BBSMValuta_prm     := ReadInteger('BBSM','VALUTA', 978);
          BBSMStoritevId_prm     := ReadInteger('BBSM','STORITEV', 126);
          BBSMResyncDb_prm    := ReadBool('BBSM','RESYNC DB', false);

          {AHL}
          citajAHL_prm      := ReadString('AHL','BERI','0');
          AHLLogLevel_prm   := ReadInteger('AHL','LOG LEVEL', 1);
          AHLServerIP_prm:= ReadString('AHL','SERVER IP','localhost');
          AHLServerPort_prm:= ReadString('AHL','SERVER PORT','12221');
          AHLReconnectInterval_prm:= ReadInteger('AHL','RECONNECT INTERVAL',5000);
          AHLIdleInterval_prm:= ReadInteger('AHL','IDLE INTERVAL',5000);
          AHLResendRecord_prm:= ReadInteger('AHL','RESEND RECORD',5);
          AHLACKTimeOut_prm:= ReadInteger('AHL','RECORD ACKNOWLEDEGE TIMEOUT',500);
          AHLRacunaj_prm:= ReadBool('AHL','RACUNAJ', true);

          {INHOVA}
          citajINHOVA_prm      := ReadString('INHOVA','BERI','0');
          INHOVALogLevel_prm   := ReadInteger('INHOVA','LOG LEVEL', 1);
          INHOVAServerIP_prm:= ReadString('INHOVA','SERVER IP','localhost');
          INHOVAServerPort_prm:= ReadString('INHOVA','SERVER PORT','12221');
          INHOVAReconnectInterval_prm:= ReadInteger('INHOVA','RECONNECT INTERVAL',5000);
          INHOVAIdleInterval_prm:= ReadInteger('INHOVA','IDLE INTERVAL',5000);
          INHOVAResendRecord_prm:= ReadInteger('INHOVA','RESEND RECORD',5);
          INHOVAACKTimeOut_prm:= ReadInteger('INHOVA','RECORD ACKNOWLEDEGE TIMEOUT',500);
          INHOVARacunaj_prm:= ReadBool('INHOVA','RACUNAJ', true);

          {CNS}
          citajCNS_prm         :=ReadString('PARAMETRI','UPRAVLJAJ CNS','0');
          rezUraOdCNS_prm      :=StrToTime(ReadString('PARAMETRI','OD URE','08:00:00'));
          rezUraDoCNS_prm      :=StrToTime(ReadString('PARAMETRI','DO URE','16:00:00'));
          rezIntervalCNS_prm   :=ReadInteger('PARAMETRI','INTERVAL',7200)*1000;
          Stat_CheckIn_prm     := ReadInteger('PARAMETRI','STATUS CHECK IN', 1);
          Stat_CheckOut_prm    := ReadInteger('PARAMETRI','STATUS CHECK OUT', 0);
          Stat_Rezerv_prm      := ReadInteger('PARAMETRI','STATUS REZERVAC', 1);

          {POSE}
          potDoPOSEZahtevki_prm:= ReadString('PARAMETRI','POT DO POSE ZAHTEVKI','');
          potDoPOSEOdgovori_prm:= ReadString('PARAMETRI','POT DO POSE ODGOVORI','');
          zaBranjePOSE_prm     := ReadString('PARAMETRI','POSE BLAGAJNE ZA BRATI','');
          citajPOSE_prm        := ReadString('PARAMETRI','BERI POSE','0'); //noramlno 0
          poseInterval_prm     := ReadInteger('PARAMETRI','INTERVAL BRANJA POSE', 500);
          poseObrat_prm        := ReadString('PARAMETRI','POSE OBRAT','');
          poseLogirajVse_prm   := ReadBool('PARAMETRI','POSE LOGIRAJ VSE', false);
          poseBrisiNepravilenObrat := ReadBool('PARAMETRI','POSE BRISI NEPRAVILEN OBRAT', false);


          {MEN}
          potPyTVMEN_prm       := ReadString('PARAMETRI','POT DO MEN PAYTV','');
          intervalPyTVMEN_prm  := ReadInteger('PARAMETRI','INTERVAL BRANJA MEN', 500);
          citajPyTVMEN_prm     := ReadString('PARAMETRI','BERI MEN','0');
          vic_prm              := ReadString('PARAMETRI','PRIKAZI RACUN','0');
          vco_prm              := ReadString('PARAMETRI','CHKOUT ZA GOSTA','0');
          enableVideo_prm      := ReadString('PARAMETRI','POSLJI ENABLEVIDEO PRED CHKIN','0');
          pisiVBazo_prm        := ReadString('PARAMETRI','PISI UPORABO V BAZO','1');
          vecSistemov_prm      := ReadString('PARAMETRI','VEC SISTEMOV','0');

          {skupno}
          intervalBranja_prm  :=ReadInteger('PARAMETRI','INTERVAL BRANJA',60)*1000;
          workPath_prm        := ReadString('PARAMETRI','DELOVNI DIREKTORIJ',exeFilePath);
          ProvizijaMenj_prm   := 0;
          SifraPyTV_prm       := ReadInteger('PARAMETRI','SIFRA PyTV', 121);
          SifraPyBar_prm      := ReadInteger('PARAMETRI','SIFRA PyBAR', 121);
          SifraInternet_prm   := ReadInteger('PARAMETRI','SIFRA INTERNET', 121);
          valutaPayTV_prm := ReadInteger('PARAMETRI', 'PayTV VALUTA', 705);
          vodilnaValuta_prm := ReadInteger('PARAMETRI', 'VODILNA VALUTA', 705);
          preklopValute_prm := ReadBool('PARAMETRI', 'PREKLOP VALUTE', false);
          casPreklopaValute_prm := ReadString('PARAMETRI', 'CAS PREKLOPA VALUTE', '1.1.2007');
          mrtviCasPreklopaValute_prm := ReadString('PARAMETRI', 'MRTVI CAS PREKLOPA VALUTE', '9:00');
          novaValuta_prm := ReadInteger('PARAMETRI', 'NOVA VODILNA VALUTA', 705);
          ZnesekPTT_prm:= ReadBool('PARAMETRI', 'PTT VHOD JE VREDNOST', false);
          neBrisiPayTV_prm   := ReadBool('PARAMETRI','NE BRISI PAYTV', false);


          try
            ProvizijaMenj_prm := StrToFloat(ReadString('PARAMETRI','PROVIZIJA MENJALNICE','0'));
          except
          end;

          Free;
        end;
    end;

  if Prevedi_prm then begin
    Koncni_str := 'konaèni';
    Vmesni_str := '. meðuraèun';
    Prosti_str := 'odvojeni';
    Prosti_rac_str := 'Odvojeni raèun';

    Prosto_kap_str := 'SLOBODNO';
    Prosta_Stat_str := 'Slobodna';
    Zased_Stat_str := 'ZAUZETA';
    Odhod_Stat_str := 'odlazak';
    Neocis_Stat_str := 'Neoèišèena';
    Neupor_Stat_str := 'Neopotrebljiva';

    OpisDrzava_str := 'S. republika Jugoslavija';

    SIT_str := 'EUR';
    Zaokrozi := false;

    Stor_kolic_str := 'kolièina  ';
    Stor_traja_str := 'period    ';

    GlokadaGosta_prm := true;
  end;

  if Recepcija_prm = 'HIT' then begin
    Obrac_PoPlacilih_prm := true;
    Dokument_id_prm := true;
  end;
end;

Function Beseda_V_Stevila(Beseda : String):Variant;
 Var I,J, St : Integer;
     R : Variant;
 Begin
  J := 0;
  R := VarArrayCreate([0, J], varInteger);
  Beseda := Trim(Beseda);
    If Beseda = '' Then
     Begin
      R[J] := 0;
      Result := R;
      Exit;
     End;

  For I := 1 To Length(Beseda) Do
   Begin
    If Beseda[I] = '-' Then
     Begin
      R[J] := St;
      St := 0;
      Inc(J);
      VarArrayRedim(R,J);
     End Else
     Begin
      St := St*10+Ord(Beseda[I])-48;
     End;
   End;
    R[J] := St;
    Result := R;
  {-48}

 End;

Function Beseda(Stavek: STring; katera : Integer): String;
 Var I, J, K : Integer;
 Begin
  Stavek := Trim(Stavek)+' ';
  J := 1;
  K := 1;
  For I := 1 To Length(Stavek) Do
   Begin
    If (Stavek[I] = ' ')And(Stavek[I+1] <> ' ')Then
     Begin
      If K = Katera Then
      Begin
       Result := Trim(Copy(Stavek,J,I-J));
       Exit;
      End;
      Inc(K);
      J := I ;
     End;
   End;
  Result := '';
 End;



procedure Prevedi_vse_forme(profil : Integer);
begin
  if Prevedi_prm then begin
    UnitPrevod.PostaviProfilID(profil);
    UnitPrevod.PrevediVse;
  end;
end;

procedure Prevedi_formo(profil : Integer; forma:TComponent);
begin
  if Prevedi_prm then begin
    UnitPrevod.PostaviProfilID(profil);
    UnitPrevod.PrevediFormo(forma);
  end;
end;

function ZapisiVodilnoValuto(valuta: Integer): Boolean;
begin
   with TIniFile.Create(IniFileName) do
   begin
     WriteInteger('PARAMETRI', 'VODILNA VALUTA', valuta);
   end;

end;

function IzklopiPreklopValute: Boolean;
begin
  with TIniFile.Create(IniFileName) do
   begin
     WriteBool('PARAMETRI', 'PREKLOP VALUTE', false);
   end;

end;

end.
