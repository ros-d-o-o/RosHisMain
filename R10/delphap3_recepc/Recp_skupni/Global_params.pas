unit Global_params;

interface
uses
  SysUtils,Classes, QRPrntr;

var

// Marjan
  WSToken:Boolean=False;
  global_upime, global_upgeslo:string;
  global_token:string;
  F_LINK1,F_LINK2:string;

// Marjan
  F_POT_DLL : string;

  WinMinimize_prm, WinMinimizePlahta_prm,
  ShowTheme : boolean;
  DefaultTheme : string;

  Koncni_str : string = 'konèni';
  Vmesni_str : string = '. vmesni';
  Hotelski_str : string = 'hotelski';
  Prosti_str : string = 'prosti';
  Zunanji_str : string = 'zunanji';

  Odprt_str : string = 'odprt';
  Izpisan_str : string = 'izpisan';
  Zakljucen_str : string = 'zakljuèen';
  Storno_str : string = 'storno';
  Mirovanje_str : string = 'MIROVANJE';

  Hotelski_rac_str : string = 'Hotelski raèun';
  Prosti_rac_str : string = 'Prosti raèun';
  Racun_str : string = 'RAÈUN';
  Dobavnica_str : string = 'DOBAVNICA';
  IdSt_str : string = 'IDŠT: ';

  Prosto_kap_str : string = 'PROSTO';

  Prosta_Stat_str : string = 'Prosta';
  Zased_Stat_str : string = 'ZASEDENA';
  Odhod_Stat_str : string = 'odhod';
  Prihod_Stat_str : string = 'prihod';
  Neocis_Stat_str : string = 'Neoèišèena';
  Neupor_Stat_str : string = 'Neuporabna';

  OpisDrzava_str : string = 'Slovenija';
  SIT_str : string = 'EUR';
  Stor_kolic_str : string = 'kolièinska';
  Stor_traja_str : string = 'trajajoèa';
  Paketi : integer = 0;
  MAX_POG_CENIK : integer = 999000;

const
  IND_CENIK = 999999;     { posebne sifre cenikov }
  SKU_CENIK = 999998;






Var Tiskalnik_Za_RAcune,Tiskalnik_Za_LR  : String;
    CPTiskalnik_Za_RAcune,CPTiskalnik_Za_LR: Integer;
    EscR,EscLR  : String;
    ComputerName : string;
    User_GAST : string;
    Oracle10_prm : boolean;


var
// Marjan begin ecr
  EcrPay_prm:Boolean;
  EcrPay262_prm:Boolean;  // 23.06.2026 novo ! ecr gre preko novega vmesnika
  EcrPay_ZABA_prm:Boolean;
  EcrPay_IP_prm:string;
  EcrPay_port_prm:Integer;
  EcrPay_print_prm:Boolean=True;
  EcrPay_terminal_prm:string='1';
  EcrPay_Storno_prm:Boolean;
  EcrPay_Refund_prm:Boolean;
  EcrPay_Rrnmesto_prm:Integer=34;
//  KKartica_PartnerId_prm:Integer; // za fiksnega partnerja pri plaèilu  ecr pay in ???
  EcrPayZadnjePotrdilo:String; // zadnja številka potrdila za  EcrStornoZadnji V RACPLACI.M_REF DODAJ PREDPONO "ECR" + ŠTTEVILAK POTRDILA NPR. 00016
  EcrPayResult:Boolean;
// Marjan end ecr

// Marjan begin adriaelectronics
  AdriaIR2_prm:Boolean;
  AdriaIR2_url_prm:string;
  AdriaIR2_apikey_prm:string;
  AdriaIR2_HotelId_prm:string;
  AdriaIR2_WorkStationId_prm:string;
  AdriaIR2_KeyCoderId_prm:string;
  AdriaIR2_KeyOptions_prm:string;
  AdriaIR2_KeyType_prm:string='N';
  AdriaIR2_modify_prm:boolean;

// Marjan end adriaelectronics

  MejniDatum_prm, DigitInvert_prm,ModInvert_prm : integer;
  TP_TRI_Invert_prm, NoviTP_prm : boolean;
  Priimek__Ime_prm,
  IskanjeGostovNOVI_prm, PolnoIskanjeGostov_prm : boolean;

  DrzavaDomaci_prm : integer;

  Drzava_SifrantPost_prm : boolean;
  Pripadnost_prm, ShowPripadnost_prm, ShowNeMoti_prm : boolean;
  ShowPrometGost_prm, ShowEMSOGost_prm : boolean;
  ScanDokument_prm, MobilScanDokument_prm, AvtoScan_prm, EditScanGosta_prm : boolean;
  ScanDriver_prm,
  ScanPrikazi_prm : integer;
  ScanTip_prm,
  Scan_port_prm, Scan_IP_prm : string;
  DrzISO_prm : string;

  OS_Dokumenti_prm : boolean;
  GostDrzavljansvo_prm, GostKredKard_prm,Rez_KredKard_prm : boolean;
  StartKK_prm,StopKK_prm,StartStKK_prm,StopVljKK_prm : string;
  GostPonudba_prm, GostSMS_posiljanja_prm, StatGosti_sporocila_prm : boolean;
  ZahtevaDajatve_prm : boolean;
  ZahtevaDajatve2_prm : boolean;
  ObracunTT_prm : integer;
  OproscenJeTG_TP_prm : integer;
  Odbitek_prm,OdbitekPovCena_prm, ObracStorPoDnevih_prm,FaktorNaBivanje_prm : boolean;
  OdbitekVikend : integer;
  ZdrPrviDan_prm : boolean;
  PrijavaDodatno_prm,PrijavaDodatnoOhrani_prm : boolean;
  Prijava_prikaz_DS_z_rezervacije_prm : boolean;
  Prijava_BlokiranaSoba_prm : boolean;
  Cena_na_sobo_enotna_storitev_prm : boolean;
  SifraDajatve1_prm, SifraDajatve2_prm,SifraDajatve22_prm,SifraDajatve23_prm : integer;
  TT_NaRez_prm, CenaNaSobo_NaOsebo_prm : boolean;

  CenaPrijavnina_old_prm : Double;
  DatumPrijavnina_old_prm : TDateTime;

  SifPrijavnina_prm,SifPrijavnina2_prm,DefoltPrijavnina_prm,PrijavninaNaRez_prm,PrijavninaStarost_prm, UraPrijavnina_prm,
  SifChipKart_prm,SifChipKart2_prm,
  SifKavcija1_prm,SifKavcija2_prm,
  Sif_SU_prm,Sif_SU_0_prm,
  Sif_Doplacilo_prm,Sif_Stor_Doplac_prm,Sif_TP_NeDoplac_prm  : integer;
  SifKopalniPlasc_prm : integer;
  DoplacTP_NaOsebo_prm : boolean;
  KampStopnica_prm : integer;
  ValutaDajatveSIT_prm : boolean;
  DefValuta_prm : integer;

  DefCenik_Obrat_prm,
  PrikazCenikov_prm,IzbiraDS_cenika_prm,CenikTG_TP_PK_prm,CenikKategorija_prm,CheckWEB_prm : boolean;
  CenikPoTipih_prm : boolean;

  DnevneCene_prm : boolean;
  LomiCenik_prm : boolean;

  FilterCenika_prm : string;
  CheckCenik_prm : string;
  ChechCenikDni_prm : integer;
//  KontrolaMinCena_prm : boolean;

  PredponaNazivCenikov_prm,PredponaNazivCenikovRacun_prm : boolean;
  NoviKreditor_prm, BlokadaPartnerPozor_prm : boolean;
  NosilecKreditor_prm : boolean;
  MaxStevDolocila_prm : integer;
  Vpogled_rez_prm, Vpogled_rez_obrat0_prm : boolean;
  SatusRezTabela_prm,SatusRezTabelaObrat_prm,  StatusRezervDolocilo_prm : boolean;
  Kontingent_ponudbe_prm : boolean;
  DefStatusRezNull_prm : boolean;
  DefStatusRez_prm,StatusRezAvans_prm,
  ZacetniObrok_prm,KoncniObrok_prm, ZacetniObrok_nap_prm,KoncniObrok_nap_prm : string;
  TerminiObrokov_prm, TerminiObrokovObvezni_prm : boolean;
  BlokadaNedolovljenObrok_prm : boolean;
  DefDrzavaNullRez_prm, DolociloRez_Tel_prm, DolociloRez_Placnik_prm : boolean;
  ObrokiIzVsehStoritev_prm : boolean;
  PotDokumentiWord_prm, OdpriProgramHTML_prm : string;
  BrisiDokumenti_prm : boolean;
  DokumentiWordCnt_prm : integer;
  DefTG_prij_prm, DefTP_prij_prm, DefPK_prij_prm : integer;
  DefTG_rez_prm, DefTP_rez_prm, DefPK_rez_prm : integer;
  DefTG_nap_prm, DefTP_nap_prm, DefPK_nap_prm : integer;
  DefProdajnik_nap_prm : integer;

  RCG_prm, RCG_SetRosId_prm : boolean;

  SalesForce_prm        : boolean;
  SalesForceDomena_prm  : string;
  SalesForcePovezava_prm: string;
  ShowTujaSifraGost_prm : boolean;
  Deaktivacija_prm : boolean;

  RezervAlarmi_prm : boolean;
  Rezerv_gosti_prm : boolean;

  PromoKoda_prm, PrenosTT_RezPrij_prm,
  ShowRez_naRacunu_prm,
  ShowTujaSifraRez_prm, ShowRelacija_prm, ShowPrtljaga_prm, ShowPodatkiRez_prm, DokumentiWord_prm,
  RezZacJeDanes_prm, RezOtrok_prm, RezOtrokPopust_prm,RezAvtoOtrokPopust_prm, RezOtrokPopustSamoRez_prm,
  RezObroki_prm, KontrolaKoristiStor_prm,
  BrisiVseSobe_prm, RezStatusGosta_prm,
  RezObveznaCena_prm, EksaktnaCenaIzRez_prm, BlokadaHitraRez_prm, EditPotekleRez_prm : boolean;

  RezObvezniKontakti_prm : integer;
  PrenosGost_id_v_rezerv_prm : boolean;
  RezObveznaCenaStatusi_prm,RezOpcijaMinDniStatusi_prm : string;
  PlusDni_prm, DefOpcija_prm, OpcijaDni_prm, OpcijaMinDni_prm : Integer;
  DefCenaRez_prm : Integer;
  AutoStornoRez_prm : boolean;
  AutoUpdateStatGost_prm : boolean;
  CakalnaVrsta_prm : boolean;
  SobeStolpic_prm : boolean;
  StatusAutoStornoRez_prm : string;
  DefaultZaseda_prm : string;
  PrikazTP_MZ_prm,ZasedTP_Blok_prm : boolean;
  Tip_prostor_sort_prm : boolean;
  KapacSobePomLez_prm,PlahtaKapacSobePomLez_prm : boolean;
  PisiVingCard_prm : boolean;
  PisiOnity_prm, OnityLog_prm, OnityDebug_prm, OnityChechCardId_prm, OnityStorno_prm, OnityStornoSoba_prm : boolean;
  Onity_port_prm : string;
  Onity_IP_prm : string;
  Onity_encod_prm : integer;
  OnitySeparator_prm : string;
  PisiInhova_prm  : boolean;
  PisiVCVision_prm, ChechCardId_prm, PisiVCV_Metra_prm, MetraZapestnicaRFID_prm, MetraAccess_IzListe_prm : boolean;
  VCV_VezanaSoba_prm, VCV_StornoSoba_prm, VCV_FirstStorno_prm : boolean;

  VisionOnline_prm, VisionArraySob_prm : boolean;
  pApiId:string; // testni klient ima vrednost 'ros'; // INI
  vision_encoder:string; // INI
  vision_format:string='rfid48'; // INI

  DecToHexVCV_Metra_prm : boolean;
  PrefixVCV_Metra_prm : string;
  //DolzinaVCV_Metra_prm : integer;
  UserVCV_Metra_prm : integer;
  IniDat_VCVision_prm : string;

  PisiProTrade_prm : boolean;
  ProTrade_IP_prm : string;
  ProTrade_PORT_prm : integer;
  ProTrade_Kodirnik_prm,ProTrade_DelovnaPostaja_prm : String;

  SqlMonitor : integer;

  ProTradeConnectionTimeout_prm,
  ProTradeAnswerTimeout_prm,
  ProTradeConnectionTime_prm,
  ProTradeFormTime_prm : integer;

  PisiDataPan_prm, KartDvojniSistem_prm : boolean;
  DataPanSERVER_prm,DataPanUSER_prm,DataPanPASS_prm,DataPanDbCat_prm, BEPI_INI_prm : string;

  PisiOrbitaLock_prm : boolean;
  OrbitaLockSERVER_prm,OrbitaLockUSER_prm, OrbitaLockCommonDoors : string;
  Building_prm : integer;

  PisiKonica_prm : boolean;
  KonicaDRIVER_prm,KonicaSERVER_prm,KonicaUSER_prm,KonicaPASS_prm : string;
  KonicaPORT_prm : integer;

  PisiGantner_prm : boolean;
  GantnerSERVER_prm,GantnerPORT_prm,GantnerMID_prm : string;

  VCV_Skupina1_prm , VCV_TipKarte1_prm,
  VCV_Skupina2_prm , VCV_TipKarte2_prm,
  VCV_Skupina3_prm , VCV_TipKarte3_prm : string;
  PisiMetra_prm,Metra_ocx_prm, MetraLog_prm, MetraXML_prm, MetraXML_ZaSobo_prm, PisiMetraOCX_XML_prm, MetraDnevna_prm,
  PisiMetra_STEV_KARTICE_prm : boolean;

  UstrznaKartica_prm : boolean;

  MetraXML_link_prm : string;
  MetraXML_port_prm,
  MetraXML_pos_prm, MetraXML_device_prm, MetraXML_user_prm, MetraXML_Timeout_prm  : integer;



  StornoMetraKart_prm,Pisi_FirstStorno_prm, Metra_MultiAccess_prm : boolean;
  MetraServer_prm : string;
  ObvezenGost_prm : boolean;
  HIT_GOST_prm : boolean;
  OracleSchema_prm,OracleDB_prm : string;
  TiskajNalepko_prm,TiskajListke_prm,TiskajVoucher_prm, TiskajAkcija_prm : boolean;

  Rampe_prm, Rampe_SamoPrijava_prm,Rampe_ProstiVstop_prm : boolean;
  Rampe_OmejitevProstiVstop_prm : integer;
  RampeModel_prm,RampeCaption_prm : string;
  RampeStor_id_prm : string;

  PrijavaRegOznaka_prm : boolean;

  PreviewVoucher_prm : boolean;
  NalepkaTekst1_prm, NalepkaTekst2_prm, NalepkaTekst3_prm, NalepkaTekst4_prm : string;
  NalepkaDolzina_prm : integer;
  ListekJS_prm : integer;
  ListekGlava_prm, ListekOpis1_prm,ListekOpis2_prm : string;
  BarKodaTiskalnik_prm : string;
  MetraObrat_prm : boolean;
  ModTisoc_prm : boolean;
  MetraPrefiksSoba_prm : integer;
  DrugiInput_prm : boolean;
  MINI_LCC_prm : boolean;
  MetraStartUra,  MetraStopUra,MetraStopMin,
  MetraXMLStartUra, MetraXMLStopUra,
  MetraPPStartUra,  MetraPPStartMin : integer;
  MetraCheckInTakoj : boolean;
  ACCESS_prm,ACCESS_Invalid_prm,MLokacija1_prm,MLokacija2_prm : LongInt; // METRA ŠIFRA STORITVE
  MetraHotel_prm,MetraHotelDP_prm : LongInt;
  Handle_prm : string;
  PotLCC_prm : string;
  PotMetra_prm : string;

  Obdelaj_SixPay_prm, Rezerviraj_SixPay_prm : boolean;
  SixTerminalIdIP,SixPosId : string;
  SixUserId : integer;
  Six2Active_prm:Boolean;
  SixNapitnine:Boolean=False;
  SixCdll: Boolean = False;
  SixCdllPath:String;
  SixCdllPathInit:string;


  Obdelaj_EMA_prm, Obdelaj_ICE_prm, ICE_PrintSlip_prm, ICE_Log_prm, StornoSlip_prm, AliStornoSlip_prm : boolean;
  KredKartica_KupecID_prm : integer;
  IniDat_ICE_prm : string;
  IzbiraPoti_prm : boolean;
  PotSestavIzisi_prm, PotGosti_prm,PotKnjGosti_prm,PotGostiMUP_prm,PotGostiTZ_prm,PotGostiETURIST_prm : string;
  RazbijP_I_prm : boolean;
  Recepcija_prm : string;
  VecObratov_prm, ObdelajOdDoObrat_prm,VezaniObrati_prm : boolean;
  VezaniObratiGibanje_prm : string;
  SeznamRezVsiObrati_prm : boolean;
  VecKategorij_prm, CheckKategorija_prm : boolean;
  SestavljeniKat_prm : boolean;
  ZDR_Cenik_prm,ZDR_Cenik2_prm : integer;
  ZDR_CenikIme_prm,ZDR_Cenik2Ime_prm : string;
  SifPlacSam_prm : integer;
  SifPlacAgen_prm : integer;
  KontrolaStor_ZDR_prm : boolean;

  AvtoLogOut_prm : integer;
  PreveriGeslo_prm : boolean;
  FDprijava : Boolean;

  RecListeLogIn_prm : boolean;

  CheckUporabnik_prm, Prioriteta_prm, PrioriteteDaNe, BlokadaMinus_prm,BlokadaMinusVrRac_prm,RacunDobropis_prm, Prior_BlokSob_prm : boolean;
  AnalizaSalda_prm,AnalizaSaldaDnevno_prm,AnalizaSaldaAnalit_prm,SaldoNaDan_prm,
  AnalizaSalda_Stor_prm,AnalizaSalda_NPL_prm : boolean;
  ZacetniDatum_prm : TDateTime;
  BlokadaStatGost_prm : boolean;
  TekstOpisRacuna_prm : string;
  StatusSobeOdjava_prm : integer;
  Zasedena_StatusSobe_prm, Prosta_StatusSobe_prm : boolean;
  TipKreditor_prm : integer;
  KontrolaReprezentac_prm,ReprezentancaNaTT_prm : boolean;
  PonovniIzpisOK_prm : boolean;
  StKopijIzPlacil_prm : boolean;
  StKopijRac_prm : integer;
  StKopijDob_prm : integer;
  StKopijStornoRac_prm : integer;
  StKopijAvansRac_prm : integer;
  OutputBin_Rac_prm,
  OutputBin_Izp_prm : integer;
  E_Racun_prm : boolean;
  PartnerV_GDPR_prm : boolean;
  TB_prm : boolean;
  Defolt_placilo_prm,Got_prm,NeGot_prm, NarocilnicaUJP_prm, PlaciloCek_prm, PlaciloTB_prm,PlaciloTB21_prm,
  PlaciloIntV_prm, PlaciloKlubK_prm, PlaciloBonU_prm, PopustBonU_prm, PlaciloTrgB_prm,
  TipG_IntV_prm,PlaciloDolg_prm,
  AvansDNZ_prm,AvansDZ_prm,AvansDB_prm,AvansREC_prm,AvansREC_DZ_prm,AvansWEB_prm : integer;
  AvansKotZePlacano_prm : boolean;
  MaxVr_Cek_prm,MaxVr_Gotovina_prm : double;
  DelovniNalog_prm, DelovniNalogVsaPlacila_prm, KontrolaDelovniNalog_prm : boolean;
  PlacRezPanel_prm : boolean;
  PlacilaZaAvans_prm : string;
  WebPlacila_prm : boolean;
  Pavsal_prm,Stacionar_prm : boolean;
  Placilo_Pavsal_prm : Integer;
  Intervl_Letni_prm, Intervl_Polletni1_prm, Intervl_Polletni2_prm,
  Intervl_Kvartal1_prm, Intervl_Kvartal2_prm, Intervl_Kvartal3_prm, Intervl_Kvartal4_prm : integer;
  IntervlS_Letni_prm, IntervlS_Polletni1_prm, IntervlS_Polletni2_prm,
  IntervlS_Kvartal1_prm, IntervlS_Kvartal2_prm, IntervlS_Kvartal3_prm, IntervlS_Kvartal4_prm : integer;
  ObdelajPrejemek_prm, AvansDnevnaBlokada_prm, UpdateAvansOseba_prm : boolean;
  AvansJeRacun_prm,AvansJePlacilo_prm,AvansniRacunKotPlacilo_prm : boolean;
  AvansToleranca_prm : string;
  VrstaStor_avans_prm,
  StorId_avans_prm,StorId_Kavans_prm : integer;
  Kuponi_prm, Bon_kartica_prm,Bon_kartica_DelnoPlac_prm : boolean;
  mBillsAktiven_prm : boolean;
  Dobroimetje_prm : boolean;
  DarilniBonDLL_prm,DarilniBonBrezDLL_prm, DBonVarnostnaKoda_prm : boolean;
  DBonVarnostnaKodaModel_prm : integer;
  DBonPonovniIzpis_prm : boolean;
  DBon_Stev_dolzina_prm,DBon_VrK_dolzina_prm,DBon_Min_dolzina_prm : integer;
  BonVelja_prm : integer;
  DBonServer_prm, DBonUser_prm, DBonPassw_prm : string;
  StorId_BonDZ_prm,StorId_BonDNZ_prm,StorId_BonWEB_prm ,StorId_NonShow_prm, StorId_Akontac_prm,StorId_AkontacG_prm,StorId_AkontacW_prm : integer;
  Racun_Avansi_prm : boolean;
  AvansNaDan_prm : Double;
  ZnesekAvansa_prm, ProcentAvansa_prm  : boolean;
  DefProcentAvansa_prm : integer;
  PrenosAvansLogirajIskanjeIzSklicaPot_prm: string;
  PrenosAvans_prm,PrenosAvansAvtomatski_prm, AvansPogodba_prm, PrenosAvansLogirajIskanjeIzSklica_prm : boolean;
  PrenosAvans_DniNazaj_prm : integer;
  PreplaciloAvans_prm : boolean;
  PriponaSlikca_prm : string;
  SufixSklicaZaRezervacijo_prm, SufixSklicaZaMice_prm, SufixSklicaZaRezervacijoPhobs_prm: string;
  SklicZaRezervacijoSufix_prm, SklicZaMiceSufix_prm: string;
  Toleranca_prm : Double;
  PrikazProdajnik_prm,PrikazAgent_prm, ObvezenProdajnik_prm, ObvezenProdajnikRez_prm, PrikazInspektor_prm : boolean;
  Lyoness_prm : boolean;
  PrometNosilec_pog_prm : boolean;
  ID_Prodajnik_prm, ID_Agent_prm, ID_Nosilec_prm, ID_Servis_prm, ID_Inspektor_prm, ID_Rezervator_prm, ID_Prejemnik_prm : string;
  TG_ProstiRac_prm, TP_ProstiRac_prm, PK_ProstiRac_prm, Kat_ProstiRac_prm : integer;
  PopustObrat_prm, PopustGosta_racun_prm : boolean;
  TG_TP_popust_prm : integer;
  OmejiNaMaxPopust_prm,
  Popust_placila_prm : boolean;
  SkrijPaket_prm,SestejPoPaketu_prm, SkrijPaketInDavek_prm,SkrijPaketIzpis_prm, RazbijZDR_Paket_prm,DS_SestavaCene_prm : boolean;
  TipGostBlokada_prm : integer;
  PreviewRacun_prm : boolean;
  RacunNaEmail_prm : boolean;
  PreviewInfRac_prm : boolean;
  InfoRac_precrtaj_prm : boolean;
  PrekiniNPL_Prosti_prm : boolean;
  BlokadaNPL_Vmesni_prm : boolean;
  KoncniRezime_prm : boolean;
  PrivzetiDNZ_DZ_prm : boolean;
  DobavnicaJeFakt_prm, NetoIzpis_prm, NetoProvizija_prm, DodatniPodpisnik_prm : boolean;
  Uprava_1_prm,Uprava_2_prm,Uprava_3_prm,Uprava_4_prm,
  KrajIzdaje_prm,Klavzula1_prm,Klavzula2_prm,Podpisnik_prm,
  Banka1_prm,Banka1TRR_prm,Banka1IBAN_prm,
  Banka2_prm,Banka2TRR_prm,Banka2IBAN_prm,
  Banka3_prm,Banka3TRR_prm,Banka3IBAN_prm : string;
  RacunDZ_prm : boolean;
  Dokument_id_prm, Dokument_id_leto_prm : boolean;
  DelitevRacuna_prm : boolean;
  ProcentDelitev_prm : boolean;
  NultaPostavka_prm : boolean;
  DevizniPrikaz_prm : boolean;
  AutoEuroPrikaz_prm : boolean;
  PrnOznakaSobe_prm : boolean;
  BivanjeProstiRac_prm,BivanjeTTProstiRac_prm, ProstiRac_Vmesni_prm : boolean;
  GlokadaGosta_prm,GlokadaKrajRoj_prm,GlokadaKrajRojHitri_prm : boolean;
  SkrijGostKrajRoj_prm,SkrijGostFax_prm,SkrijGostPopust_prm : boolean;

  ZapisiDolznika_prm : boolean;
  StatusDolznik : integer;

  Filter_EmailGosta_prm : string;

  OhraniImeGostaIzRezerv_prm,
  OhraniGosta_prm,OhraniRezervGosta_prm,DrzavaRezervGosta_prm : boolean;
  BonusSistem_prm : boolean;
  BonusPopust_prm : integer;
  BonusProcent_prm : Double;

  CRM_prm,CRM_HIS_prm : boolean;
  CRM_PopId_H_prm,CRM_PopId_Z_prm,CRM_PopId_G_prm : integer;

  CheckClanKluba_prm : boolean;

  PrintObrazec_prm,ObrazecWord_prm, AliIzpisiObrazec_prm : boolean;
  Kiosk_prm : boolean;
  KioskZaslonUrl_prm, KioskZaslonIme_prm, Kiosk_Vzorec_prm,Kiosk_Obrazec_prm : string;
  ImeObrazecWord_prm, GDPR_Obrazec_prm, ImeObrazecD_prm, ImeObrazecT_prm : string;
  SlikaObrazecD_prm,SlikaObrazecT_prm : string;
  FormSpremembe_prm, Soba_Gost_status_prm, BlokadaGis_prm : boolean;
  ShowRacuniSobe_prm, CheckRacuniSobe_prm, CheckRacuniZDR_prm : boolean;
  GastPlacId_prm : integer;
  SkrijHR_skup_prm : boolean;

  ProvizijaMenj_prm : Double;
  SrednjiTecaj_prm,PlacilniTecaj_prm : integer;
  DvojniTecaj_prm : boolean;
  JezikovnaSkupina_prm : boolean;
  JS_Slo_prm, JS_ruscina_prm : integer;
  TipPrograma_prm,TipProdKanal_prm, OmejiTG_TP_PK_prm,OmejiTabetaTG_TP_PK_prm,Omeji_TP_PK_prm, OmejiTG_Drz_prm : boolean;
  Sort_Placil_ID_prm : boolean;
  OmejitevTG_prm,OmejitevTP_prm,OmejitevPK_prm : string;
  OmejitevKK_prm, OmejitevPlacil_prm, OmejitevPlacil_KK_prm, OmejitevPlacilREZ_prm, OmejitevPlacilBD_prm : string;
  OmejitevPlacilIztrzek_prm, IztrzekTudiGotovina_prm : boolean;
  DeviznaPlacila_prm : boolean;
  DDV_prm,PP_prm ,Kriterij_prm,KriterijPoObr_prm,PrenosSmKritStor_prm,SM_PrvoStor_Krit_prm,PrikaziSM_stor_prm : boolean;
  Mirovanje_prm,IzpisMirovanje_prm : boolean;
  IzpisiPrazenRac_prm : boolean;
  SpremembaPlacila_prm : boolean;
  F10_F11_prm : boolean;
  Rekreacija_prm : boolean;
  AnalitRacun_prm,RacunStor_PrijID_prm : boolean;
  SinhroOdhod_prm : boolean;
  ZnesPopustPrej_prm,ZnesPopustProcent_prm,ZnPop_Dni_gost_prm, PaketPopustBiv_prm, OmejitevPopustProc_Znesek_prm : boolean;
  IzpisKart_prm,IzpisKartPotr_prm, IzpisWLAN_Potr_prm, WLAN_Alternet_prm,WLAN_DLL_prm, WLAN_HotSpot_prm : boolean;
  HotSpotTiskalnik_prm, HotSpotSeparator_prm : string;
  NaslovPotrdila_prm, OpisPotrdila_prm, TekstPotrdila_prm,TekstPotrdila2_prm,TekstPotrdila3_prm, WLAN_ServisLoc_prm, WLAN_ServisGeslo_prm : string;
  PotKarte_prm : string;
  TarifaNocitev_prm, TarifaTakse_prm : integer;
  PlaciloPrenos_prm : integer;
  PlacZZZS_prm : integer;
  KontrolaZZZS_prm : boolean;
  Napotnice_prm,NapotniceMain_prm : boolean;

  Obrac_PoPlacilih_prm, Obrac_StSob_prm, Obrac_PoKateg_prm, BrisiNic_PS_prm : boolean;
  PlacilaAnaliticno_prm, PlacilaFiskalna_prm : string;
  PozorGosti_prm : boolean;
  AnalitikaObr_prm : boolean;
  AvtomatskiObracun_prm, AvtomatskiObracunLogin_prm, AutoIzpisObrac_prm,IzpisObracPdf_prm,SkrijSaldo_prm : boolean;
  SinhroInverti_prm, SinhroSob_prm, SinhroPhobs_prm : boolean;
  Proporc_Izravnava_prm,Zneskovno_Proporc_Izravnava_prm,PopustNaNocitev_prm : boolean;
  TT_racuni_prm,ObracunTT_KnjG_prm,PovezavaBiv_Dajatev_prm : boolean;
  Kriterij_TT_prm : string;
  BlokadaMejUre_prm : Integer;

  GastroNaziv_prm : boolean;
  Recepc_Zdrav_prm : string;
  Rec_Zdr_prm : Integer;
  SkrijPogCene_prm : boolean;
  SkrijAgPopust_prm : boolean;
  PopustDS_prm : boolean;
  KontrolaTG_prm : boolean;
  SifraPopravek_prm,SifraPopravekO_prm,SifraPopravekT1_prm,SifraPopravekT2_prm : Integer;
  SifraIzravnavaDDV_prm : Integer;
  Auto_TT_prm,CheckVkljucenaTT_prm,CheckVkljucenaTT_R_prm : boolean;
  Def_VkljucTT_prm : Integer;
  SifraTT_Vkljuc_prm : Integer;
  Auto_Agenc_prm,PrikazPlacnik_prm : boolean;
  Prij_Dokument_prm : boolean;

  Placilo_Voucher_prm : Integer;

  SortDrzava_def_prm : Integer;
  DrzavaPlusRegija_prm : boolean;
  OmejitevIskanja_prm, OmejitevIskanjaR_prm, OmejitevDniNazaj_prm : Integer;
  AutoSearch_prm : boolean;
  HitraPrijava_prm,PrijavaShowRD_prm,ObvezenRojen_prm,ObvezenTelefon_prm : boolean;
  TipiInvert_prm : Integer;
  PrenosOpombeRez_prm,PrenosOpombeRac_prm,PrenosOpombePog_prm : boolean;
  KopiOpombeRec_G_prm,KopiOpombeRec_Z_prm : boolean;
  OpombaWellness_prm : boolean;

  Kuhinja_NOVO_prm,Kuhinja_VIEW_prm,Kuhinja_opombe_prm,  Kuhinja_KontrolaFirma_prm, ObrokiPrem_prm : boolean;

  Status_otrok_prm : integer;
  Kuhinj_otrok_prm : integer;
  Kuhinj_obroki_prm : boolean;

  ObdelajDiete_prm,
  DieteSifrant_prm,
  ObdelajFlambe_prm,ObdelajFlambeRez_prm : boolean;
  NazivDiete_prm,NazivFlambe_prm : string;
  KuhinjaDodatniObr_prm : boolean;
  ObrokiPrikazZaNazaj_prm: Boolean;

  SobaricaPozorCistiNaDan_prm : integer;
  SobaricaPreoblacenje_prm : boolean;

  ImePrijava_dat_prm,PotPrijava_dat_prm, POLICIJA_TXT_prm : string;
  StrM_IzlociUNZ_prm, BrezUNZ_prm : string;
  CheckUNZ_termini_prm : boolean;
  UNZ_PoObratih_prm : boolean;
  AutoObracunUNZ_prm : boolean;
  UNZ_Excel_prm : boolean;
  PolicijaWeb_prm,eTurizem_prm, eTurizemObvezni_prm, eTurizemStopDolgoBivanje_prm, eTurizemStopSpremembe_prm, eTurizemShowErr_prm : boolean;
  eTurizemInterval_prm : integer;
  PrepovedDrzav_prm : string;
  NeznanaDrzav_prm : integer;
  HotelMreza_prm, ChechSaldoHotel_prm,ObdelajZakupHotel_prm : boolean;
  ObdelajZakup_prm,ZakupChecked_prm, StopPrebukiranZakup_prm, ObdelajZakupBrezChechTP_prm, ObdelajZakupTipGosta_prm,
  PlahtaMreza_prm, MrezaRepaint_prm, CrnaPlahta_prm, Plahta_Main_prm, Plahta_kred_prm, Plahta_kred_Main_prm,
  PlahtaPosebProstori_prm, PlahtaPosebP_VsiObrati_prm, PlahtaKapacitaVsehObr_prm,Plahta1KapacitaVsehObr_prm,Plahta_ObracunskiDanes_prm,
  CheckPrebukiran_prm,PlahtaDirektRez_prm, PlahtaNavig_prm,PlahtaProdaja_prm, NerazporejenoVseDni_prm,
  PlahtaShowNeociscena_prm : boolean;
  PlahtaVsehObr_OmejiStrM_prm : string;
  PonudbeInRezerv_prm : boolean;
  CallC_prm,Call_C_Log_prm : boolean;
  CallC_File_prm, CallC_Pot_File_prm : string;
  Prior_PremestitevGosta_prm,
  Prior_PlacilaRezerv_prm,
  Prior_Prebukiran_prm, ProsteKapaciteteObrat_prm : boolean;
  StopPrebukiranRez_prm : integer;
  PlahtaRowHeight,PlahtaColWidth, PlahtaCol_0_Width : integer;
  PlahtaNeuporabneManjsaVisina_prm : boolean;
  TG_Individual_prm : integer;
  TG_Skupina_prm : string;
  PlahtaOznakaTip_prm,PlahtaSort_prm,PlahtaMesecev_prm : Integer;
  Event_prm,ZapisiDef_prm, DefaultPrikaziPosebni_prm : boolean;
  DefTipProstorEvent_prm,DefStorEvent_prm,DefDajat1Event_prm,DefDajat2Event_prm,DefTGEvent_prm,DefTPEvent_prm,DefPKEvent_prm : integer;
  Ticketing_prm : boolean;
  TicketCenik_prm : Integer;
  TP_najem_prm,Kap_sob_prm,Kap_lez_prm : integer;
  FormatDatum_prm : string;
  ZasedPoTP_DatTP_prm : boolean;
  GibanjePromet_prm : boolean;
  ObracunNajem_prm : boolean;

  StopDelete_prm,StopMinusCena_prm : boolean;

  Storitev_ZD_prm,
  Storitev_ZS_prm,
  Storitev_KD_prm,
  Storitev_KS_prm,
  Storitev_VD_prm,
  Storitev_VS_prm : integer;

  CheckPTT_prm,CheckCNS_prm,CheckPYTV_prm : Integer;
  rezUraOdCNS_prm: TDateTime;
  rezUraDoCNS_prm: TDateTime;

  PyTV_LG_prm, CheckPyTVsoba_prm, PyTV_SamoPrviGost_prm,PyTV_ChOutVsiGosti_prm,
  PYTVStatusSobe, BujenjePozor_prm : boolean;
  NeBrisiPYTV_msg_prm, TitulaPYTV_IzGosta_prm : boolean;
  BlokadaPYTV_otrok_prm,PYTV_OtrokStar_prm : integer;
  BlokadaOtrokStr_prm,BlokadaPornoStr_prm : string;

  BarvajPrisotnost_prm,BarvajKljuci_prm : boolean;
  ImePTTracunalnik_prm : string;
  TekociObratPTT : Integer;
  SifraPTT_prm : Integer;
  ZnesekPTT_prm : boolean;
  Separator_prm : string;
  FaktorValutaPTT_prm : integer;
  LetnicaPTT_prm : string;
  FilePripona_prm : string;
  Pripona_prm,FiksnaPripona_prm : Integer;
  Kabina_1_prm : Integer;
  Kabina_2_prm : Integer;
  Kabina_3_prm : Integer;
  Kabina_4_prm : Integer;
  Kabina_5_prm : Integer;
  Kabina_6_prm : Integer;
  Kabina_7_prm : Integer;
  Kabina_8_prm : Integer;
  Kabina_1_N_prm : String;
  Kabina_2_N_prm : String;
  Kabina_3_N_prm : String;
  Kabina_4_N_prm : String;
  Kabina_5_N_prm : String;
  Kabina_6_N_prm : String;
  Kabina_7_N_prm : String;
  Kabina_8_N_prm : String;
  Hotel_PTT_prm,VsiTelefoni_prm,BrisiAvtoDS_prm, BrisiDnevneDS_prm, ObveznaOpombaDS_prm,
  SkrijCenoDS_Racun_prm,SkrijCenoGIS_Racun_prm,SkrijKolicGIS_Racun_prm,
  StornoHotelKredit_prm : boolean;
  NE_STRM1 : Integer;
  NE_STRM2 : Integer;

  Racun_IT_prm : boolean;

  OpisGlava_prm : boolean;
  OpisGlava_1_prm,OpisGlava_2_prm,OpisGlava_3_prm,OpisGlava_4_prm : string;
  TRR_prm,IDST_prm,EMAIL_prm : string;

  TopMargin_prm,
  LeftMargin_prm,
  BottomMargin_prm : Integer;

  TopMarginDepo_prm,
  LeftMarginDepo_prm,
  RightMarginDepo_prm,
  BottomMarginDepo_prm : Integer;


  GSlikaZaGlavo,GSlikaZaRacun,GSlikaZaRacun2 : String;
  GSlikaRacTop,GSlikaRacLevo,GSlikaRacWidth,GSlikaRacHeight : Integer;
  GSlikaRacTop2,GSlikaRacLevo2,GSlikaRacWidth2,GSlikaRacHeight2 : Integer;
  GSlikaRacTop_upn,GSlikaRacLevo_upn : integer;

  TT_klavzula_prm : string;

  extrafoot_prm: Boolean;
  AlignmentFoot_prm,VisinaFoot_prm:Integer;
  foot1_prm: string;
  foot2_prm: string;
  foot3_prm: string;
  foot4_prm: string;
  foot5_prm: string;
  foot6_prm: string;
  foot7_prm: string;
  foot8_prm: string;
  FontNameFoot_prm : string;
  FontSizeFoot_prm,FontSizeMaliFoot_prm:Integer;

  FaktorQR_prm : integer;
  Poloznica_prm,Poloznica_upn_prm,PreviewPoloznica_prm,PoloznicaObroki_prm : boolean;
  Poloznica_Font_size,Poloznica_left,Poloznica_top, Poloznica_UPN_Height,
  PoloznicaZN_left,PoloznicaVP_left,
  PoloznicaT1_left,PoloznicaT2_left,PoloznicaT3_left,PoloznicaT4_left,
  PoloznicaRF_left,PoloznicaSK_left : Integer;
  Poloznica_Firma_prm, Poloznica_Naslov_prm, Poloznica_Kraj_prm,Poloznica_Racun_prm : string;

  Frm_H_prm,
  Frm_W_prm,
  Frm_L_prm,
  Frm_T_prm,
  Cel_H_prm,
  Cel_W_prm,
  Cel_Max_prm, Cel_FontSize_prm,CelM_FontSize_prm : Integer;
  TimerH_prm,
  TimerP_prm : Integer;

  Prevedi_prm,PrevediAll_prm : boolean;
  Fiskal_prm,Fiskal_OnLine_prm : boolean;
  FiskalFP550_prm : boolean;
  ErrorHalt_prm, ErrorHaltCenik_prm, FiskalShowLista_prm, FiskalQrKoda_prm, F_CROQRKODA : boolean;
  Fiskal_StevilcenjeDOB_prm : boolean;

  FiskalDLL_prm, FiskalSI_prm, DnevniStorno_prm, DnevniStornoIzpis_prm, DnevniStornoOpomba_prm, StornoZakljuceneFakture_prm : boolean;
  FiskalPOS_ID_prm,Fiskal_PoslP_ID_prm : integer;
  FiskalDatum_prm : TDateTime;

    Furs_Fiskal : boolean;
    Furs_DS : string;
    Fiskal_PoslP_ID : integer;

  Napitnina_prm : boolean;


  { osnovni direktorij za word dokumente }
  FPotZaWord,FPotZaPDF,TipDokumenta_prm, EmailTipDokumenta_prm, PDF_Tiskalnik_prm,
  EmailIme_prm,EmailNaslov_prm, EmailZadeva_prm,
  EmailTelo1_prm,EmailTelo2_prm,EmailTelo3_prm : string;
  Rezerv_posilj_dok_v2_prm: string;
  Email_Posiljatelj_prioriteta_prm: string;
  Email_ReplayTo_prioriteta_prm: string;
  Email_bcc_prioriteta_prm: string;
  Email_poslji_bcc_na_mail_prm: string;
  Priprava_dokumentov_pogled_zavihkov_prm: Integer;
  Priprava_dokumentov_dovoli_urejanje_poslanih_prm: Boolean;
  Priprava_dokumentov_dovoli_posiljanje_starih_prm: Boolean;
  Priprava_posiljanje_dokumentov_pogled_zavihkov_prm: Integer;
  Priprava_dokumentov_privzeta_js_za_OSTALO_prm: Integer;
  PotZaStareDokumente_prm: string;


  EmailObvestiloZadeva_prm,EmailObvestiloTelo_prm : string;
  EmailEncoding_prm: string;

  EmailTipSMTP_prm, EmailPosiljatelj, SMTP_UseSSL_prm : boolean;
  SMTP_host_prm, SMTP_user_prm, SMTP_pass_prm, SMTP_SSL_VER_prm : String;
  SMTP_port_prm, AUTHm_prm : Integer;
  HTMLEditorUseEdgeBrowser_prm : boolean;

  OsnovniPdfFile_prm,EmailNaslov_Porocilo_prm,EmailPrejemnik_Porocilo_prm : string;

  VerzijaDok_prm : boolean;
  PotrdiDolocilo_prm : boolean;
  PonudbaVzorec_prm,PotrdiloVzorec_prm,StornoVzorec_prm : boolean;
  PredponaPOT_prm,
  PredponaOPO_prm,
  PredponaBLG_prm,
  PredponaPON_prm,
  PredponaSTO_prm,
  PredponaNAP_prm : string;

  ModelSAP_prm : boolean;

  Transaction_prm,TransactionSelitev_prm,SqlHint_prm : boolean;

  P_od_prm,P_do_prm : Integer;
  TipStrM_prm,OmejiStrM_prm : String;
  TrgBlago_prm : String;

  AppTitle_prm,AppIcon_prm, PdoxUsrs_prm : string;

  PrintCPT_prm,UpostevajVLT_CPT_prm,SestaviText_CPT_prm : boolean;
  CPT_Valuta_prm,CPT_string_prm : string;
  CPT_tecaj_prm : Double;

  SifraHIT_Tocke_prm : integer;
  OpisHIT_Tock_prm : string;
  Bally_prm, Bally_MinusTocke_prm,BallyShowStanje_prm,BallyOhraniPlacnika_prm, BallyGost_id_Check_prm,
  BallyBarkodaRac_prm, BallyIzpisPlacKK_prm,BallyIzpisNoveT_prm, BallyIzpisPriloge_prm : boolean;
  BallyLokacija_prm,BallyGameCode_prm : string;
  Bally_KK_ok_prm,Bally_BU_ok_prm,Bally_PP_ok_prm,Bally_NT_ok_prm : boolean;


  SAVA_Tocka_prm, AutoCRM_opombe_prm, StanjeCRM_racun_prm : boolean;
  BlokadaPetSob_prm, BlokadaEnaNocitev_prm, BlokadaHB_prm : boolean;
  KoristiCRM_id_prm,PopustCRM_id_prm, PrenosCRM_S_id_prm,PrenosCRM_odbitek_id_prm, FizicnaKartCRM_S_id_prm : integer;
  PrenosCRM_odbitek_prm, FizicnaKartCRM_odbitek_prm : double;
  Rec_sort_prm,C_in_sort_prm,C_out_sort_prm,Sobar_sort_prm : string;
  PristopnicaIni_prm : string;
  CRMpristopnicaDLL_prm : boolean;

  TekocaValuta,
  VodilnaValuta_prm : integer;

  EuroAktiven_prm,PrenosEuro_prm : boolean;
  EuroDatum_prm : TDateTime;
  SifraPrenosEuro_prm : integer;

  KronProjektID_prm : integer;

  Racun_Ozek_prm,
  QRKODA_ESC_prm : boolean;
  ImeOzekTiskalnik_prm,
  Odrezi_prm,Bold_Start_prm,Bold_End_prm,Wide_Start_prm,Wide_End_prm,Italic_Start_prm,Italic_End_prm,Escape_code_prm : string;
  Kodna_Tabela_prm : word;

  Facility, Razsirjen_ReservationId_prm, FacilityPrenosOpomb_prm, FacilityBlokirane_prm, FacilitySkrijNaziv_prm : boolean;
  defURL, svcURL_rez_prm : string;

  Dragon_prm : boolean;
  Dragon_org_prm, Dragon_svc_prm, Dragon_svcevent_prm, Dragon_client_prm : integer;

  InicializacijaRezHIT_prm : boolean;

  ManagerFlash_prm : boolean;
  RezervacijeNovaForma_prm : boolean;

  Maximized_Prog_prm, Maximized_Rez_prm : boolean;
  GostZanimaMeVir_prm: Integer;
  GostZanimaMeUrejanje_prm: Boolean;

  Prenos_avansov_v_NAV_prm, VPoljeStevikaZapisiBesedilo_prm: Boolean;
  SifraEnkratniKupecDomac_prm, SifraEnkratniKupecTuj_prm : integer;

  PisiSALTO_prm, SaltoLog_prm : boolean;
  prm_SALTO_ACK_TIMEOUT : integer;
  prm_SALTO_MESSAGE_TIMEOUT : integer;
  prm_SALTO_CONNECT_TIMEOUT : integer;
  prm_SALTO_IP : string;
  prm_SALTO_PORT : integer;
  prm_SALTO_ENCODER : string;
  prm_SALTO_StornoSoba : boolean;

  PisiRFID_prm : boolean;

  Glob_KnjigaGostov,
  Glob_NeuporabnaSoba, Glob_BrezhibnaSoba,
  Glob_StatusSobe, Glob_OpisLegaSobe,
  Glob_Napaka_insert, Glob_Napaka_delete,
  Glob_Pozabi_delete,
  Glob_Blokirana_delete, Glob_Blokirana_update,
  Glob_DeleteGost,
  Glob_ZamenjajGosta,
  Glob_DeaktivacijaGosta,
  Glob_KK_Gost, Glob_PopustGost,
  Glob_UpdateZZZS_podatkeGosta,
  Glob_UpdateAjpes_podatkeGosta,
  Glob_UpdateCRM_podatkeGosta,

  Glob_PremestitevGosta,
  Glob_SpremembeNazaj,
  Glob_StornoHotelKredit,
  Glob_SpremembaBivRac,
  Glob_InsertDSRac : boolean;

  Glob_PlacaneStor,
  Glob_PrebukiranjeRez : boolean;
  Glob_PlacilaRezerv : boolean;
  Glob_PlacilaRezerv_delete : boolean;
  Glob_PlacilaRezerv_vracilo: Boolean;
  Glob_KoristiRezerv : boolean;

  Glob_ShowAgPopust : boolean;
  Glob_PrijavaCenaNic : boolean;

  Glob_BlokadaMinus : boolean;

  Glob_servis : boolean;

  Glob_Partner_insert,
  Glob_Partner_update,
  Glob_ListekPremestitev,

  Glob_BallyRocniVpisG_id,

  Glob_VKR,

  Glob_RocniAvans,

  Glob_Facility,
  Glob_ZdruzevanjeGostov,

  Glob_cenik_Prikaz,
  Glob_cenik_Kopi,
  Glob_cenik_Print,
  Glob_cenik_Novi,
  Glob_cenik_Bris,
  Glob_RazbijTermine,

  Glob_CallCenter,

  Glob_ponudbe,
  Glob_pogodba_Edit,
  Glob_rezervacija_Edit,
  Glob_RezDokument_Edit : boolean;
  Glob_RezDokument_Nastavitve : boolean;
  Glob_UrejanjeObrokov: Boolean;

// modul opombe

  { doloèa èe bo vnaprej limitiran izbor izvorov opomb v datasetu za dodajanje / spreminjanje opomb }
//  g_IzvoriOpomb : String; // NABOR IZVOROV OPOMB
  { doloèa èe bo vnaprej limitiran izbor tipov opomb v datasetu za dodajanje / spreminjanje opomb }
//  g_TipiOpomb : String; // NABOR TIPOV OPOMB


  { doloèa èe se modul opombe aktivira 0/1 true/false }
  g_ModulOpombe : boolean; // MODUL OPOMBE

  g_Opombe_Rezervacije: Boolean;
  g_Opombe_Dolocila: Boolean;
//  g_danes_minus_dni_prm: Integer;

  { doloèa order v dialogu - èe sortira po pravili tabele ali po defaultu }
//  g_ModulOpombe_SortirajPoHISOpombe : boolean; //ORDER BY ZA MODUL OPOMBE

  g_prio_UrejanjeOpomb : boolean;
  g_prio_BrisanjeOpomb : boolean;
  g_prio_UrejanjeVsehOpomb : boolean;

  // KOngresna storitev
//  MICE_TipStoritveZaProstor_prm: Integer;
//  MICE_TipStoritveZaGastro_prm: Integer;
  UrejanjeSamoDolocenihDestinacijSeznam_prm: string;

  // Vraèilo plaèila v rezervaciji
  Placila_za_vracilo_list_prm: string;
  Placila_za_vracilo_array: TStringList;
  Racun_preko_webservisa_prm: Boolean;
  Racun_preko_webservisa_tuj_gost_pribzeto_tuj_racun_prm: Boolean;
  Racun_preko_webservisa_ne_dovoli_samo_tuj_racun_prm: Boolean;
  Racun_preko_webservisa_oblika_prm: string;
  Racun_preko_webservisa_email_exclude_domains_prm: string;
  Racun_preko_webservisa_print_pdf_as_image_prm: Boolean;
  Racun_preko_webservisa_init_with_qr_prm: Boolean;

  // MICE
  MICE_funkcija: Boolean;
  MICE_skrij_stornirane_na_plahti: Boolean;
  MICE_dovoli_nastavi_za_fakt : Boolean;

  Vnos_stanja_sob_prm: Boolean;



procedure InicializirajGlobalneParametre;
Function  Beseda_V_Stevila(Beseda : String):Variant;
Function  Beseda(Stavek: STring; katera : Integer): String;
function PodajOutputBin(ID : integer) : TQRBin;

procedure Prevedi_vse_forme(profil : Integer);
procedure Prevedi_formo(profil : Integer; forma:TComponent);

//function OpisStatusRezervacije(ID : integer; S : string) : string;


implementation
uses
  IniFiles, Windows,Variants, AppGlob, UnitPrevod,Globals;

procedure InicializirajGlobalneParametre;
var
  tmp_prm : string;

  procedure ImeRacunalnika;
  //    sz:Integer;
  //    cn: PChar;
  //    //cnb: array[0..255] of Char;
  var
    buffer : array[0..MAX_PATH] of Char;
    Size: DWORD;
  begin
    Size := sizeof(buffer);
    GetComputerName(buffer, Size);
    SetString(ComputerName, buffer, lstrlen(buffer));
  //   // cn := cnb;
  //    sz := 255;
  //    GetComputerName(cn, sz);
  //    ComputerName := copy(cn,0,sz); //String(cn); //copy(cn,0,sz);// }
  end;

begin
  appglob.RegionalSettings;
  DigitInvert_prm      := 1;
  ModInvert_prm        := 10;
  Priimek__Ime_prm     := false;
  Pripadnost_prm       := false;
  GostKredKard_prm     := false;
  ZahtevaDajatve_prm   := false;
  ZahtevaDajatve2_prm  := false;
  ObracunTT_prm        := 0;
  Odbitek_prm          := false;
  OdbitekPovCena_prm   := true;
  OdbitekVikend        := 1;
  ZdrPrviDan_prm       := false;
  OproscenJeTG_TP_prm  := 0;
  SifraDajatve2_prm    := 2;
  SifPrijavnina_prm    := 0;
  SifChipKart_prm      := 0;
  Sif_SU_prm           := 0;
  Sif_SU_0_prm         := 0;
  KampStopnica_prm     := 0;
  Sif_Doplacilo_prm    := 0;
  Sif_TP_NeDoplac_prm  := 0;
  Sif_Stor_Doplac_prm  := 0;
  ValutaDajatveSIT_prm := false;
  DefValuta_prm        := 0;
  PrikazCenikov_prm    := false;
  NoviKreditor_prm     := false;
  NosilecKreditor_prm  := false;
  ZacetniObrok_prm     := 'K';
  KoncniObrok_prm      := 'Z';
  PlusDni_prm          := 7;
  DefOpcija_prm        := 7;
  OpcijaDni_prm        := 0;
  AutoStornoRez_prm    := false;
  StatusAutoStornoRez_prm := 'S';
  DefaultZaseda_prm    := 'N';
  PrikazTP_MZ_prm      := false;
  PisiVingCard_prm     := false;
  PisiOnity_prm        := false;
  Onity_port_prm       := '';
  Onity_IP_prm         := '';
  PisiInhova_prm       := false;
  PisiVCVision_prm     := false;
  PisiMetra_prm        := false;
  Metra_ocx_prm        := false;
  StornoMetraKart_prm  := true;
  ObvezenGost_prm      := false;
  HIT_GOST_prm         := false;
  TiskajNalepko_prm    := true;
  BarKodaTiskalnik_prm := 'Datamax Allegro';
  ACCESS_prm           := 111;
  MetraHotel_prm       := 1;
  MetraHotelDP_prm     := 2;
  Handle_prm           := 'Sihot';
  MetraObrat_prm       := false;
  ModTisoc_prm         := false;
  DrugiInput_prm       := false;
  MINI_LCC_prm         := false;
  PotLCC_prm           := '';
  PotMetra_prm         := '';
  Obdelaj_EMA_prm      := false;
  Obdelaj_ICE_prm      := false;
  PotGosti_prm         := 'c:\delphap3\programi\';
  RazbijP_I_prm        := true;
  Recepcija_prm        := '';
  VecObratov_prm       := false;
  VecKategorij_prm     := true;
  SestavljeniKat_prm   := false;
  ZDR_Cenik_prm        := 0;
  SifPlacSam_prm       := 51;
  SifPlacAgen_prm      := 65;
  KontrolaStor_ZDR_prm := false;
  CheckUporabnik_prm   := true;
  Prioriteta_prm       := false;
  AnalizaSalda_prm     := false;
  SaldoNaDan_prm       := true;
  ZacetniDatum_prm     := 0;
  BlokadaStatGost_prm  := false;
  TekstOpisRacuna_prm  := 'NOÈITEV Z ZAJTRKOM';
  StatusSobeOdjava_prm := 0;
  TipKreditor_prm      := 3;
  StKopijRac_prm       := 2;
  StKopijDob_prm       := 1;
  OutputBin_Rac_prm    := 0;
  OutputBin_Izp_prm    := 0;
  Defolt_placilo_prm   := 1;
  PlaciloCek_prm       := 0;
  WebPlacila_prm       := false;
  AvansDNZ_prm         := 0;
  AvansDZ_prm          := 0;
  AvansDB_prm          := 0;
  AvansNaDan_prm       := 0;
  ZnesekAvansa_prm     := false;
  PrenosAvans_prm      := false;
  Toleranca_prm        := 0;
  PrikazProdajnik_prm  := false;
  TG_ProstiRac_prm     := 0;
  TP_ProstiRac_prm     := 0;
  PreviewRacun_prm     := false;
  RacunNaEmail_prm     := false;
  PreviewInfRac_prm    := false;
  PrekiniNPL_Prosti_prm:= false;
  BlokadaNPL_Vmesni_prm:= false;
  KoncniRezime_prm     := true;
  PrivzetiDNZ_DZ_prm   := true;
  RacunDZ_prm          := false;
  Dokument_id_prm      := false;
  DelitevRacuna_prm    := false;
  NultaPostavka_prm    := false;
  DevizniPrikaz_prm    := false; 

  GlokadaGosta_prm     := false;
  OhraniGosta_prm      := false;
  BonusSistem_prm      := false;
  BonusPopust_prm      := 0;
  BonusProcent_prm     := 0;
  PrintObrazec_prm     := false;

  JezikovnaSkupina_prm := false;
  TipPrograma_prm      := false;
  TipProdKanal_prm     := false;
  ProvizijaMenj_prm := 0;
  SrednjiTecaj_prm     := 0;
  PlacilniTecaj_prm    := 0;
  DeviznaPlacila_prm   := false;
  DDV_prm              := false;
  Kriterij_prm         := false;
  KriterijPoObr_prm    := false;
  PrenosSmKritStor_prm := false;
  Mirovanje_prm        := false;
  SpremembaPlacila_prm := true;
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
  Napotnice_prm        := false;
  NapotniceMain_prm    := false;
  AnalitikaObr_prm     := true;
  AutoIzpisObrac_prm   := false;
  Proporc_Izravnava_prm:= true;
  Obrac_PoPlacilih_prm := false;
  Obrac_PoKateg_prm    := false;
  GastroNaziv_prm      := false;
  Recepc_Zdrav_prm     := 'X';
  SkrijPogCene_prm     := false;
  SkrijAgPopust_prm    := true;
  PopustDS_prm         := false;
  CenikPoTipih_prm     := false;
  KontrolaTG_prm       := false;
  SifraPopravek_prm    := 0;
  SifraPopravekO_prm   := 0;
  SifraPopravekT1_prm  := 0;
  SifraPopravekT2_prm  := 0;
  Auto_TT_prm          := false;
  CheckVkljucenaTT_prm := false;
  CheckVkljucenaTT_R_prm := false;
  Def_VkljucTT_prm     := 0;
  SifraTT_Vkljuc_prm   := 0;
  Auto_Agenc_prm       := false;
  Placilo_Voucher_prm  := 0;
  BlokadaMejUre_prm    := 0;
  SortDrzava_def_prm   := 0;
  OmejitevIskanja_prm  := 0;
  OmejitevIskanjaR_prm := 0;
  AutoSearch_prm       := true;
  HitraPrijava_prm     := true;
  TipiInvert_prm       := 0;
  PrenosOpombeRez_prm  := false;

  LomiCenik_prm        := false;
  Status_otrok_prm     := 3;
  Kuhinj_otrok_prm     := 12;
  Kuhinj_obroki_prm    := false;

  ObdelajDiete_prm     := false;
  DieteSifrant_prm     := false;
  ObdelajFlambe_prm    := false;
  NazivFlambe_prm      := 'Flambe Foundi';

  ImePrijava_dat_prm   := 'PRIJAVA.DAT';
  PotPrijava_dat_prm   := 'c:\zveza\oddaja\';
  StrM_IzlociUNZ_prm   := '0';
  CheckUNZ_termini_prm := true;
  UNZ_PoObratih_prm    := false;
  AutoObracunUNZ_prm   := false;
  UNZ_Excel_prm        := false;
  PolicijaWeb_prm      := false;
  ObdelajZakup_prm     := false;
  Event_prm            := false;
  DefStorEvent_prm     := 0;
  DefTGEvent_prm       := 0;
  DefTPEvent_prm       := 0;
  TP_najem_prm         := 0;
  Kap_sob_prm          := 0;
  Kap_lez_prm          := 0;

  Storitev_KD_prm      := 100;
  Storitev_KS_prm      := 101;
  Storitev_VD_prm      := 102;
  Storitev_VS_prm      := 103;

  CheckPTT_prm         := 0;
  CheckCNS_prm         := 0;
  BarvajPrisotnost_prm := true;
  CheckPYTV_prm        := 0;
  ImePTTracunalnik_prm := '';
  SifraPTT_prm         := 1;
  ZnesekPTT_prm        := false;
  FaktorValutaPTT_prm  := 0;
  LetnicaPTT_prm       := 'YYYY';
  FilePripona_prm      := '';
  Pripona_prm          := 0;
  Kabina_1_prm         := 0;
  Kabina_2_prm         := 0;
  Kabina_3_prm         := 0;
  Kabina_4_prm         := 0;
  Kabina_5_prm         := 0;
  Kabina_6_prm         := 0;
  Kabina_7_prm         := 0;
  Kabina_8_prm         := 0;
  Kabina_1_N_prm       := '';
  Kabina_2_N_prm       := '';
  Kabina_3_N_prm       := '';
  Kabina_4_N_prm       := '';
  Kabina_5_N_prm       := '';
  Kabina_6_N_prm       := '';
  Kabina_7_N_prm       := '';
  Kabina_8_N_prm       := '';
  Hotel_PTT_prm        := false;
  VsiTelefoni_prm      := false;
  BrisiAvtoDS_prm      := true;
  BrisiDnevneDS_prm    := true;

  Racun_IT_prm         := false; 

  OpisGlava_prm        := false;
  TopMargin_prm        := 0;
  LeftMargin_prm       := 0;
  BottomMargin_prm     := 0;

  TopMarginDepo_prm    := 40;
  LeftMarginDepo_prm   := 40;
  RightMarginDepo_prm  := 35;
  BottomMarginDepo_prm := 10;



  GSlikaZaGlavo := '';
  GSlikaZaRacun := '';
  GSlikaRacTop  := 1;
  GSlikaRacLevo := 100;


  Frm_H_prm            := 720;
  Frm_W_prm            := 1024;
  Frm_L_prm            := 2;
  Frm_T_prm            := 0;
  Cel_H_prm            := 26;
  Cel_W_prm            := 58;
  Cel_Max_prm          := 12;
  Cel_FontSize_prm     := 8;
  TimerH_prm           := 0;
  TimerP_prm           := 0;

  Prevedi_prm          := false;
  PrevediAll_prm       := false; 
  Fiskal_prm           := false;
  Fiskal_OnLine_prm    := false;

  CommitAfter_prm      := true;
  Transaction_prm      := false;

  TipStrM_prm          := '99';


  if IniFileName<>'' then
    begin
      with TIniFile.Create(IniFileName) do
        begin
          Recepcija_prm        := ReadString('PARAMETRI','RECEPCIJA','XX');

//          MejniDatum_prm       := ReadInteger('PARAMETRI','MEJNI DATUM', 1990);
          MejniDatum_prm       := ReadInteger('PARAMETRI','MEJNI DATUM', 2010);
          DigitInvert_prm      := ReadInteger('PARAMETRI','DIGIT INVER', 1);
          ModInvert_prm        := ReadInteger('PARAMETRI','MOD INVER', 10);
          TP_TRI_Invert_prm    := ReadString('PARAMETRI','TIP PROSTOR TRI CIFRE','0') = '1';
          NoviTP_prm           := ReadString('PARAMETRI','SAVA NOVI TP','0') = '1';

          Priimek__Ime_prm     := ReadString('PARAMETRI','LOCENI PRIIMEK IME','1') = '1';
          IskanjeGostovNOVI_prm:= ReadString('PARAMETRI','ISKANJE GOSTOV NOVI','0') = '1';
          PolnoIskanjeGostov_prm := ReadBool('PARAMETRI','POLNO ISKANJE GOSTOV', false);

          EcrPay_prm := ReadBool('PARAMETRI','EcrPay', false);
          EcrPay262_prm := ReadBool('PARAMETRI','EcrPay262', false);
          EcrPay_ZABA_prm := ReadBool('PARAMETRI','EcrPay_ZABA', false);
          EcrPay_IP_prm:= ReadString('PARAMETRI','EcrPay_IP','');
          EcrPay_port_prm     := ReadInteger('PARAMETRI','EcrPay_port', 0);
          EcrPay_print_prm := ReadBool('PARAMETRI','EcrPay_print', true);
          EcrPay_terminal_prm:= ReadString('PARAMETRI','EcrPay_terminal','1');
          EcrPay_Storno_prm := ReadBool('PARAMETRI','EcrPay_Storno', true);
          EcrPay_Refund_prm := ReadBool('PARAMETRI','EcrPay_Refund', true);
          EcrPay_Rrnmesto_prm     := ReadInteger('PARAMETRI','EcrPay_Rrnmesto', 34);


          DrzavaDomaci_prm     := ReadInteger('PARAMETRI','SIFRA DRZAVE DOMACI', 1);
          Drzava_SifrantPost_prm := ReadString('PARAMETRI','DRZAVA SIFRANT POST','0') = '1';
          Pripadnost_prm       := ReadString('PARAMETRI','PRIPADNOST','0') = '1';
          ShowPripadnost_prm   := ReadString('PARAMETRI','PRIKAZI PRIPADNOST','0') = '1';
          ShowPrometGost_prm   := ReadString('PARAMETRI','PRIKAZI PROMET GOSTA','0') = '1';
          ShowEMSOGost_prm     := ReadString('PARAMETRI','PRIKAZI EMSO GOSTA','1') = '1';

          ShowNeMoti_prm       := ReadString('PARAMETRI','PRIKAZI OPOMBA_RK','0') = '1';

          MobilScanDokument_prm:= ReadString('PARAMETRI','MOBIL SCAN DOKUMENT','0') = '1';
          AvtoScan_prm         := ReadString('PARAMETRI','AVTOMATSKI SCAN','0') = '1';
          EditScanGosta_prm    := ReadString('PARAMETRI','EDIT SCAN GOSTA','1') = '1';
          ScanDokument_prm     := ReadString('PARAMETRI','SCAN DOKUMENT','0') = '1';
          ScanTip_prm          := ReadString('PARAMETRI','SCAN TIP','ICAR');
          ScanDriver_prm       := ReadInteger('PARAMETRI','SCAN DRIVER', 5);
          ScanPrikazi_prm      := ReadInteger('PARAMETRI','SCAN CAS PRIKAZI', 0);
          Scan_port_prm        := ReadString('PARAMETRI','SCAN PORT','0');
          Scan_IP_prm          := ReadString('PARAMETRI','SCAN IP','0');
          DrzISO_prm           := ReadString('PARAMETRI','SCAN ISO DRZAVA','ISO_A2');

          OS_Dokumenti_prm     := ReadString('PARAMETRI','OSEBNI DOKUMENTI','0') = '1';
          GostDrzavljansvo_prm := ReadString('PARAMETRI','GOST PRIKAZI DRZAVLJANSTVO','0') = '1';
          GostKredKard_prm     := ReadString('PARAMETRI','GOST KREDITNA KARTICA','0') = '1';
          Rez_KredKard_prm     := ReadString('PARAMETRI','REZERV/PRIJAVA KREDITNA KARTICA','0') = '1';
          StartKK_prm          := ReadString('PARAMETRI','START KK','^');
          StopKK_prm           := ReadString('PARAMETRI','STOP KK','f');
          StartStKK_prm        := ReadString('PARAMETRI','START STEV KK','b');
          StopVljKK_prm        := ReadString('PARAMETRI','STOP VELJ KK','=');

          GostPonudba_prm      := ReadString('PARAMETRI','GOST POSEBNA PONUDBA','0') = '1';
          GostSMS_posiljanja_prm := ReadString('PARAMETRI','GOST SMS POSILJANJA','0') = '1';
          StatGosti_sporocila_prm:= ReadString('PARAMETRI','STAT GOSTI POSILJANJE SPOROCIL','0') = '1';
          ZahtevaDajatve_prm   := ReadString('PARAMETRI','ZAHTEVA DAJATVE','0') = '1';
          ZahtevaDajatve2_prm  := ReadString('PARAMETRI','ZAHTEVA DAJATVE2','0') = '1';
          ObracunTT_prm        := ReadInteger('PARAMETRI','OBRACUN DAJATVE HOTELSKI_PROSTI', 0);
          Odbitek_prm          := ReadString('PARAMETRI','ODBITEK','0') = '1';
          OdbitekPovCena_prm   := ReadString('PARAMETRI','ODBITEK POVPRECNA CENA','1') = '1';
          ObracStorPoDnevih_prm:= ReadString('PARAMETRI','OBRACUN STORITEV PO DNEVIH','0') = '1';
          FaktorNaBivanje_prm  := ReadString('PARAMETRI','FAKTOR NA BIVANJE','1') = '1';
          OdbitekVikend        := ReadInteger('PARAMETRI','ODBITEK VIKEND', 1);
          ZdrPrviDan_prm       := ReadString('PARAMETRI','ZDR PAKET PRVI DAN','0') = '1';
          OproscenJeTG_TP_prm  := ReadInteger('PARAMETRI','OPROSCEN TG_TP', 0);
          PrijavaDodatno_prm   := ReadString('PARAMETRI','PRIJAVA - DODATNE STORITVE','0') = '1';
          PrijavaDodatnoOhrani_prm := ReadString('PARAMETRI','PRIJAVA - DODATNE STORITVE OHRANI','1') = '1';
          Prijava_BlokiranaSoba_prm := ReadString('PARAMETRI','PRIJAVA - BLOKIRANA SOBA','0') = '1';

          if Recepcija_prm='BLED_GHT' then
            Prijava_prikaz_DS_z_rezervacije_prm:= ReadString('PARAMETRI','PRIJAVA PRIKAZ DS Z REZERVACIJE', '0') = '1'
          else
            Prijava_prikaz_DS_z_rezervacije_prm:= ReadString('PARAMETRI','PRIJAVA PRIKAZ DS Z REZERVACIJE', '1') = '1';


          Cena_na_sobo_enotna_storitev_prm := ReadString('PARAMETRI','CENA NA SOBA - ENOTA STORITEV ZA VSE OSEBE','0') = '1';

          if Recepcija_prm = 'BLED_GHT' then
            SifraDajatve1_prm    := ReadInteger('PARAMETRI','SIFRA DAJATVE1', 11)
          else
            SifraDajatve1_prm    := ReadInteger('PARAMETRI','SIFRA DAJATVE1', 1);

          SifraDajatve2_prm    := ReadInteger('PARAMETRI','SIFRA DAJATVE2', 2);
          SifraDajatve22_prm   := ReadInteger('PARAMETRI','SIFRA DAJATVE2-2', 0);
          SifraDajatve23_prm   := ReadInteger('PARAMETRI','SIFRA DAJATVE2-3', 0);
          SifPrijavnina_prm    := ReadInteger('PARAMETRI','SIFRA PRIJAVNINE', 0);
          SifPrijavnina2_prm   := ReadInteger('PARAMETRI','SIFRA PRIJAVNINE2', 0);
          DefoltPrijavnina_prm := ReadInteger('PARAMETRI','PRIVZETO PRIJAVNINA', 0);

          try
            CenaPrijavnina_old_prm := StrToFloat(ReadString('PARAMETRI','CENA PRIJAVNINE OLD','0'));
          except
          end;

//          if ReadString('PARAMETRI','DATUM PRIJAVNINE OLD','')  then
          if not TryStrToDate(ReadString('PARAMETRI','DATUM PRIJAVNINE OLD',''), DatumPrijavnina_old_prm) then
            DatumPrijavnina_old_prm :=  VarToDateTime(ReadInteger('PARAMETRI','DATUM PRIJAVNINE OLD',0));

//          try
//            DatumPrijavnina_old_prm   := StrToDate(ReadString('PARAMETRI','DATUM PRIJAVNINE OLD','0'));
//          except
//            DatumPrijavnina_old_prm   := VarToDateTime(ReadInteger('PARAMETRI','DATUM PRIJAVNINE OLD',0));
//          end;


          CenaNaSobo_NaOsebo_prm := ReadString('PARAMETRI','POTRDITEV REZERVACIJE CenaNaSobo NaOsebo', '0') = '1';
          if Recepcija_prm = 'UNIOR' then
            TT_NaRez_prm         := ReadString('PARAMETRI','TT NA POTRDITEV REZERVACIJE', '0') = '1'
          else
            TT_NaRez_prm         := ReadString('PARAMETRI','TT NA POTRDITEV REZERVACIJE', '1') = '1';

          if Recepcija_prm = 'BLED_GHT' then
            PrijavninaNaRez_prm  := ReadInteger('PARAMETRI','PRIJAVNINA NA POTRDITEV REZERVACIJE', 1)
          else
            PrijavninaNaRez_prm  := ReadInteger('PARAMETRI','PRIJAVNINA NA POTRDITEV REZERVACIJE', 0);

          PrijavninaStarost_prm:= ReadInteger('PARAMETRI','PRIJAVNINA STAROST OTROK', 0);
          UraPrijavnina_prm    := ReadInteger('PARAMETRI','MEJNA URA PRIJAVNINE', 0);
          SifChipKart_prm      := ReadInteger('PARAMETRI','SIFRA CHIP KARTICA', 0);
          SifChipKart2_prm     := ReadInteger('PARAMETRI','SIFRA CHIP KARTICA 2', 0);

          SifKavcija1_prm      := ReadInteger('PARAMETRI','SIFRA KAVCIJA 1', 0);
          SifKavcija2_prm      := ReadInteger('PARAMETRI','SIFRA KAVCIJA 2', 0);

          SifKopalniPlasc_prm  := ReadInteger('PARAMETRI','SIFRA KOPALNI PLASC', 0);

          Sif_SU_prm           := ReadInteger('PARAMETRI','SIFRA SU', 0);
          Sif_SU_0_prm         := ReadInteger('PARAMETRI','SIFRA SU DDV0', 0);
{--- nadstandard ---}
          Sif_Doplacilo_prm    := ReadInteger('PARAMETRI','SIFRA DOPLACILO NADSTANDARD', 0);
          Sif_TP_NeDoplac_prm  := ReadInteger('PARAMETRI','SIFRA TP OMEJITEV DOPLACILO', 0);
          Sif_Stor_Doplac_prm  := ReadInteger('PARAMETRI','SIFRA BIVAJNA DOPLACILO', 0);
{-------------------}
          DoplacTP_NaOsebo_prm := ReadString('PARAMETRI','DOPLACILO TIP SOBE NA OSEBO','0') = '1';
          KampStopnica_prm     := ReadInteger('PARAMETRI','KAMP STOPNICA', 0);
          DefValuta_prm        := ReadInteger('PARAMETRI','DEF VALUTA', 0);

          if Recepcija_prm='BLED_GHT' then
            DefCenik_Obrat_prm   := ReadString('PARAMETRI','DEFAULT CENIKOV PO OBRATIH','1') = '1'
          else
            DefCenik_Obrat_prm   := ReadString('PARAMETRI','DEFAULT CENIKOV PO OBRATIH','0') = '1';
          PrikazCenikov_prm    := ReadString('PARAMETRI','PRIKAZ CENIKOV','1') = '1';
          FilterCenika_prm     := ReadString('PARAMETRI','FILTER CENIKOV','');
          CenikTG_TP_PK_prm    := ReadString('PARAMETRI','PRIKAZ CENIKOV - TG TP PK','0') = '1';
          CenikKategorija_prm  := ReadString('PARAMETRI','PRIKAZ CENIKOV - KATEGORIJA','0') = '1';
          CheckWEB_prm         := ReadString('PARAMETRI','PRIKAZ CHECK WEB','0') = '1';
          CheckCenik_prm       := ReadString('PARAMETRI','KONTROLA POTEKLI CENIK','');
          ChechCenikDni_prm    := ReadInteger('PARAMETRI','KONTROLA POTEKLI CENIK DNI', 120);
//          if Recepcija_prm='BLED_GHT' then
//            KontrolaMinCena_prm:= ReadString('PARAMETRI','KONTROLA MINIMALNA CENA','1') = '1'
//          else
//            KontrolaMinCena_prm:= ReadString('PARAMETRI','KONTROLA MINIMALNA CENA','0') = '1';

          DnevneCene_prm       := ReadString('PARAMETRI','OBDELAJ DNEVNE CENE','1') = '1';
          LomiCenik_prm        := ReadString('PARAMETRI','ODJAVA KONTROLA CENIKA','1') = '1';

          CenikPoTipih_prm     := ReadString('PARAMETRI','CENIK PO TIPIH','0') = '1';

          IzbiraDS_cenika_prm  := ReadString('PARAMETRI','IZBIRA CENIKA DOD.STOR.','0') = '1';

          if Recepcija_prm='BLED_GHT' then begin
            PredponaNazivCenikov_prm      := ReadString('PARAMETRI','PREDPONA STORITVE NAZIV CENIKA','1') = '1';
            PredponaNazivCenikovRacun_prm := ReadString('PARAMETRI','PREDPONA STORITVE NAZIV CENIKA - RACUN','0') = '1';
          end
          else begin
            PredponaNazivCenikov_prm := ReadString('PARAMETRI','PREDPONA STORITVE NAZIV CENIKA','0') = '1';
            if PredponaNazivCenikov_prm then
              PredponaNazivCenikovRacun_prm  := ReadString('PARAMETRI','PREDPONA STORITVE NAZIV CENIKA - RACUN','1') = '1'
            else
              PredponaNazivCenikovRacun_prm  := ReadString('PARAMETRI','PREDPONA STORITVE NAZIV CENIKA - RACUN','0') = '1';
          end;


          Zaokrozi             := ReadString('PARAMETRI','ZAOKROZI','1') = '1';
          ZaokroziNaEna        := ReadString('PARAMETRI','ZAOKROZI NA ENA','1') = '1';
          ValutaDajatveSIT_prm := ReadString('PARAMETRI','VALUTA DAJATVE SIT','0') = '1';
          NoviKreditor_prm     := ReadString('PARAMETRI','NOVI KREDITOR','0') = '1';
          BlokadaPartnerPozor_prm := ReadString('PARAMETRI','BLOKADA PARTNER POZOR','0') = '1';
          NosilecKreditor_prm  := ReadString('PARAMETRI','PRENOS NOSILCA','0') = '1';
          ZacetniObrok_prm     := ReadString('PARAMETRI','ZACETNI OBROK','K');
          KoncniObrok_prm      := ReadString('PARAMETRI','KONCNI OBROK','Z');
          ZacetniObrok_nap_prm := ReadString('PARAMETRI','ZACETNI OBROK NAPOTNICE','K');
          KoncniObrok_nap_prm  := ReadString('PARAMETRI','KONCNI OBROK NAPOTNICE','Z');
          TerminiObrokov_prm   := ReadString('PARAMETRI','TERMINI OBROKOV','0') = '1';
          TerminiObrokovObvezni_prm := ReadString('PARAMETRI','TERMINI OBROKOV OBVEZNI','1') = '1';

          if Recepcija_prm = 'KRKA_ZDR' then
            BlokadaNedolovljenObrok_prm := ReadString('PARAMETRI','BLOKADA NEDOVOLJENI OBROKI','0') = '1'
          else
            BlokadaNedolovljenObrok_prm := ReadString('PARAMETRI','BLOKADA NEDOVOLJENI OBROKI','1') = '1';

          StatusRezervDolocilo_prm := ReadString('PARAMETRI','STATUS REZERVACIJE NA DOLOCILU','0') = '1';


          if Recepcija_prm = 'KRKA_ZDR' then
            MaxStevDolocila_prm  := ReadInteger('PARAMETRI','MAX STEVILO DOLOCIL', 31)
          else
            MaxStevDolocila_prm  := ReadInteger('PARAMETRI','MAX STEVILO DOLOCIL', 0);

          if Recepcija_prm = 'BLED_GHT' then begin
            Vpogled_rez_prm      := ReadString('PARAMETRI','VPOGLED V REZERVACIJE','1') = '1';
            Vpogled_rez_obrat0_prm := ReadString('PARAMETRI','VPOGLED V REZERVACIJE KRONOLOGIJA OBRAT 0','0') = '1';
          end
          else begin
            Vpogled_rez_prm      := ReadString('PARAMETRI','VPOGLED V REZERVACIJE','0') = '1';
            Vpogled_rez_obrat0_prm := ReadString('PARAMETRI','VPOGLED V REZERVACIJE KRONOLOGIJA OBRAT 0','0') = '1';
          end;


// Igor 23.07.2018 >>
          if Recepcija_prm = 'BLED_GHT' then begin
            SatusRezTabela_prm      := ReadString('PARAMETRI','STATUS REZERVACIJE IZ TABELE STATUS_REZ','1') = '1';
            SatusRezTabelaObrat_prm := ReadString('PARAMETRI','STATUS REZERVACIJE IZ TABELE STATUS_REZ_OBRAT','1') = '1';

            Kontingent_ponudbe_prm  := ReadString('PARAMETRI','POPRAVI KONTINGENT ZA PONUDBE','1') = '1';
          end
          else begin
            SatusRezTabela_prm      := ReadString('PARAMETRI','STATUS REZERVACIJE IZ TABELE STATUS_REZ','0') = '1';
            SatusRezTabelaObrat_prm := ReadString('PARAMETRI','STATUS REZERVACIJE IZ TABELE STATUS_REZ_OBRAT','0') = '1';

            Kontingent_ponudbe_prm  := ReadString('PARAMETRI','POPRAVI KONTINGENT ZA PONUDBE','0') = '1';
          end;
// Igor 23.07.2018 <<

          DefStatusRez_prm     := ReadString('PARAMETRI','STATUS REZERVACIJE','N');

          if Recepcija_prm = 'LARIX' then
            StatusRezAvans_prm     := ReadString('PARAMETRI','STATUS REZERVACIJE AVANS','R')
          else if Recepcija_prm = 'ADRIA' then
            StatusRezAvans_prm     := ReadString('PARAMETRI','STATUS REZERVACIJE AVANS','G')
          else
            StatusRezAvans_prm     := ReadString('PARAMETRI','STATUS REZERVACIJE AVANS','P');

          if Recepcija_prm = 'BLED_GHT' then
            DefStatusRezNull_prm := ReadString('PARAMETRI','STATUS REZERVACIJE NULL','1') = '1'
          else
            DefStatusRezNull_prm := ReadString('PARAMETRI','STATUS REZERVACIJE NULL','0') = '1';
          DefDrzavaNullRez_prm := ReadString('PARAMETRI','NOVA REZERVACIJA DRZAVA NULL','0') = '1';
          DolociloRez_Tel_prm  := ReadString('PARAMETRI','DOLOCILO REZERVACIJE TELEFON','0') = '1';
          ObrokiIzVsehStoritev_prm := ReadString('PARAMETRI','UPOSTEVAJ OBROKE IZ VSEH STORITEV','0') = '1';
          RezZacJeDanes_prm    := ReadString('PARAMETRI','REZERVACIJA NOVA - PRIVZETO JE DANES','1') = '1';
          PromoKoda_prm        := ReadString('PARAMETRI','PROMO KODA','0') = '1';

          if Recepcija_prm='ADRIA' then
            ShowRez_naRacunu_prm := ReadString('PARAMETRI','REZERVACIJA PRIKAZI NA RACUNU','1') = '1'
          else
            ShowRez_naRacunu_prm := ReadString('PARAMETRI','REZERVACIJA PRIKAZI NA RACUNU','0') = '1';

          ShowTujaSifraRez_prm := ReadString('PARAMETRI','REZERVACIJA PRIKAZI TUJO SIFRO','0') = '1';
          ShowPodatkiRez_prm   := ReadString('PARAMETRI','REZERVACIJA PRIKAZI KODIRANE PODATKE','0') = '1';
          if Recepcija_prm='HIT' then
            ShowRelacija_prm   := ReadString('PARAMETRI','REZERVACIJA PRIKAZI RELACIJA','1') = '1'
          else
            ShowRelacija_prm   := ReadString('PARAMETRI','REZERVACIJA PRIKAZI RELACIJA','0') = '1';

          if Recepcija_prm = 'BLED_GHT' then
            ShowPrtljaga_prm   := ReadString('PARAMETRI','REZERVACIJA PRIKAZI PRTLJAGA','1') = '1'
          else
            ShowPrtljaga_prm   := ReadString('PARAMETRI','REZERVACIJA PRIKAZI PRTLJAGA','0') = '1';

          DokumentiWord_prm    := ReadString('PARAMETRI','REZERVACIJA PRIKAZI DOKUMENTE','0') = '1';
          if Recepcija_prm='HIT' then
            DokumentiWordCnt_prm := ReadInteger('PARAMETRI','REZERVACIJA PRIKAZI DOKUMENTE CNT',6)
          else
            DokumentiWordCnt_prm := ReadInteger('PARAMETRI','REZERVACIJA PRIKAZI DOKUMENTE CNT',3);

          if Recepcija_prm='BLED_GHT' then
            DolociloRez_Placnik_prm  := ReadString('PARAMETRI','DOLOCILO REZERVACIJE PRIKAZI PLACNIK','1') = '1'
          else
            DolociloRez_Placnik_prm  := ReadString('PARAMETRI','DOLOCILO REZERVACIJE PRIKAZI PLACNIK','0') = '1';


          RezervAlarmi_prm      := ReadString('PARAMETRI','REZERVACIJA ALARMI','0') = '1';
          Rezerv_gosti_prm      := ReadString('PARAMETRI','REZERVACIJA SEZNAM GOSTOV','0') = '1';

          if Recepcija_prm='BLED_GHT' then
            BrisiDokumenti_prm   := ReadString('PARAMETRI','BRISI IZVORNE DOKUMENTE','0') = '1'
          else
            BrisiDokumenti_prm   := ReadString('PARAMETRI','BRISI IZVORNE DOKUMENTE','1') = '1';

          PotDokumentiWord_prm := ReadString('PARAMETRI','POT ZA DOKUMENTE','');
          OdpriProgramHTML_prm := ReadString('PARAMETRI','ODPIRANJE HTML DATOTEK','');

          DefTG_prij_prm        := ReadInteger('PARAMETRI','SIFRA T_G PRIJAVA',0);
          DefTP_prij_prm        := ReadInteger('PARAMETRI','SIFRA T_P PRIJAVA',0);
          DefPK_prij_prm        := ReadInteger('PARAMETRI','SIFRA P_K PRIJAVA',0);

          DefTG_rez_prm        := ReadInteger('PARAMETRI','SIFRA T_G REZERVACIJA',0);
          DefTP_rez_prm        := ReadInteger('PARAMETRI','SIFRA T_P REZERVACIJA',0);
          DefPK_rez_prm        := ReadInteger('PARAMETRI','SIFRA P_K REZERVACIJA',0);

          DefTG_nap_prm        := ReadInteger('PARAMETRI','SIFRA T_G REZERVACIJA IZ NAPOTNICE',0);
          DefTP_nap_prm        := ReadInteger('PARAMETRI','SIFRA T_P REZERVACIJA IZ NAPOTNICE',0);
          DefPK_nap_prm        := ReadInteger('PARAMETRI','SIFRA P_K REZERVACIJA IZ NAPOTNICE',0);
          DefProdajnik_nap_prm := ReadInteger('PARAMETRI','SIFRA PRODAJNIK REZERVACIJA IZ NAPOTNICE',0);

          PrenosTT_RezPrij_prm := ReadString('PARAMETRI','PRENOS TT REZERVACIJA - PRIJAVA','0') = '1';

          RezOtrok_prm         := ReadString('PARAMETRI','REZERVACIJA PRIKAZ OTROK','0') = '1';
          RezOtrokPopust_prm   := ReadString('PARAMETRI','REZERVACIJA PRIKAZ OTROK - POPUSTI','0') = '1';
          RezOtrokPopustSamoRez_prm := ReadString('PARAMETRI','REZERVACIJA PRIKAZ OTROK - POPUSTI - PRIJAVA SAMO REZERVACIJSKI','1') = '1';
          RezAvtoOtrokPopust_prm := ReadString('PARAMETRI','REZERVACIJA AVTOMATSKI OTROK - POPUSTI','0') = '1';
          RezObroki_prm        := ReadString('PARAMETRI','REZERVACIJA PRIKAZ OBROKOV','0') = '1';


          if (Recepcija_prm='BLED_GHT') OR (Recepcija_prm='KRKA_ZDR') then
            RezStatusGosta_prm   := ReadString('PARAMETRI','REZERVACIJA PRIKAZ STATUS GOSTA','1') = '1'
          else
            RezStatusGosta_prm   := ReadString('PARAMETRI','REZERVACIJA PRIKAZ STATUS GOSTA','0') = '1';

          RezObveznaCena_prm   := ReadString('PARAMETRI','REZERVACIJA OBVEZNA CENA','0') = '1';
          RezObveznaCenaStatusi_prm:= ReadString('PARAMETRI','REZERVACIJA OBVEZNA CENA STATUSI','PTUVWX');
          EditPotekleRez_prm    := ReadString('PARAMETRI','DOVOLJENO SPREMINJANJE POTEKLE REZERVACIJE', '0') = '1';
          RezObvezniKontakti_prm:= ReadInteger('PARAMETRI','REZERVACIJA OBVEZNI KONTAKTI GOSTA',0); //1 = update gosta; 2 = update + insert gosta
          if Recepcija_prm='BLED_GHT' then
            PrenosGost_id_v_rezerv_prm:= ReadString('PARAMETRI','PRENOS GOST_ID PRIJAVA V REZERV_DOLOCILA', '1') = '1'
          else
            PrenosGost_id_v_rezerv_prm:= ReadString('PARAMETRI','PRENOS GOST_ID PRIJAVA V REZERV_DOLOCILA', '0') = '1';

          BlokadaHitraRez_prm  := ReadString('PARAMETRI','BLOKADA HITRE REZERVACIJE','0') = '1';
          EksaktnaCenaIzRez_prm:= ReadString('PARAMETRI','PRIJAVA NATANCNA CENA IZ REZERVACIJE','1') = '1';
          BrisiVseSobe_prm     := ReadString('PARAMETRI','REZERVACIJA BRISI VSE SOBE','0') = '1';
          KontrolaKoristiStor_prm := ReadString('PARAMETRI','KONTROLA KORISTI STORITEV REZERVACIJE','1') = '1';
          PlusDni_prm          := ReadInteger('PARAMETRI','DANES PLUS DNI', 7);
          DefOpcija_prm        := ReadInteger('PARAMETRI','OPCIJA PRIVZETO DNI', 7);
          OpcijaDni_prm        := ReadInteger('PARAMETRI','OPCIJA DNI DO PRIHODA', 0);
          AutoStornoRez_prm    := ReadString('PARAMETRI','STORNO OPCIJE REZERVACIJE','0') = '1';

          OpcijaMinDni_prm     := ReadInteger('PARAMETRI','OPCIJA MIN DNI DO PRIHODA', 0);
          RezOpcijaMinDniStatusi_prm:= ReadString('PARAMETRI','OPCIJA MIN DNI DO PRIHODA STATUSI','UVWX');

          StatusAutoStornoRez_prm := ReadString('PARAMETRI','STATUS STORNO OPCIJE REZERVACIJE','S');
          DefCenaRez_prm       := ReadInteger('PARAMETRI','PLAN CENA REZERVACIJE', 0);
          CakalnaVrsta_prm     := ReadString('PARAMETRI','OBDELAJ CAKALNO VRSTO','0') = '1';
          KapacSobePomLez_prm  := ReadString('PARAMETRI','KAPACITETA SOBE ST_LEZISC+ST_POM_LEZISC','1') = '1';
          if Recepcija_prm='KRKA_ZDR' then
            PlahtaKapacSobePomLez_prm := ReadString('PARAMETRI','PLAHTA KAPACITETA SOBE ST_LEZISC+ST_POM_LEZISC','1') = '1'
          else
            PlahtaKapacSobePomLez_prm := ReadString('PARAMETRI','PLAHTA KAPACITETA SOBE ST_LEZISC+ST_POM_LEZISC','0') = '1';

          SobeStolpic_prm      := ReadString('PARAMETRI','SOBE V STOLPIC','0') = '1';
          DefaultZaseda_prm    := ReadString('PARAMETRI','ZASEDA LEZISCE','N');
          PrikazTP_MZ_prm      := ReadString('PARAMETRI','ZASEDENOST TIPI MZ','0') = '1';
          ZasedTP_Blok_prm     := ReadString('PARAMETRI','ZASEDENOST TIPI BLOKIRANE SOBE','0') = '1';

          Tip_prostor_sort_prm := ReadString('PARAMETRI','TIP PROSTOR SORT','0') = '1';
          PisiVingCard_prm     := ReadString('PARAMETRI','PISI VINGCARD','0') = '1';

          HIT_GOST_prm         := ReadString('PARAMETRI','HIT GOST','0') = '1';
          OracleSchema_prm     := ReadString('PARAMETRI','OracleSchema', 'IR');
          OracleDB_prm         := ReadString('PARAMETRI','OracleDB', 'test');
          TiskajNalepko_prm    := ReadString('PARAMETRI','TISKAJ NALEPKO','1') = '1';
          NalepkaTekst1_prm    := ReadString('PARAMETRI','NALEPKA TEKST 1', '');
          NalepkaTekst2_prm    := ReadString('PARAMETRI','NALEPKA TEKST 2', '');
          NalepkaTekst3_prm    := ReadString('PARAMETRI','NALEPKA TEKST 3', '');
          NalepkaTekst4_prm    := ReadString('PARAMETRI','NALEPKA TEKST 4', '');
          NalepkaDolzina_prm   := ReadInteger('PARAMETRI','NALEPKA DOLZINA', 0);
          BarKodaTiskalnik_prm := ReadString('PARAMETRI','BARKODNI TISKALNIK', 'Datamax Allegro');
          TiskajListke_prm     := ReadString('PARAMETRI','TISKAJ LISTEK','0') = '1';
          TiskajVoucher_prm    := ReadString('PARAMETRI','TISKAJ VOUCHER','0') = '1';
          PreviewVoucher_prm   := ReadString('PARAMETRI','PREDOGLED VOUCHER','0') = '1';

          TiskajAkcija_prm     := ReadString('PARAMETRI','TISKAJ AKCIJA KUPONI','0') = '1';

          Rampe_prm            := ReadString('PARAMETRI','PALISADA RAMPE','0') = '1';
          if Recepcija_prm='BLED_GHT' then begin
            Rampe_SamoPrijava_prm:= ReadString('PARAMETRI','RAMPE SAMO OB PRIJAVI','1') = '1';
            Rampe_ProstiVstop_prm:= ReadString('PARAMETRI','RAMPE PROSTI VSTOP','1') = '1';
          end
          else begin
            Rampe_SamoPrijava_prm:= ReadString('PARAMETRI','RAMPE SAMO OB PRIJAVI','0') = '1';
            Rampe_ProstiVstop_prm:= ReadString('PARAMETRI','RAMPE PROSTI VSTOP','0') = '1';
          end;
          Rampe_OmejitevProstiVstop_prm := ReadInteger('PARAMETRI','RAMPE PROSTI VSTOP OMEJITEV MINUT',30);

          RampeModel_prm       := ReadString('PARAMETRI','PALISADA RAMPE MODEL','PALISADA');
          RampeCaption_prm     := ReadString('PARAMETRI','PALISADA RAMPE OPIS','Palisada');
          RampeStor_id_prm     := ReadString('PARAMETRI','PALISADA RAMPE STORITEV ID','');

          if Recepcija_prm='KRKA_ZDR' then
            PrijavaRegOznaka_prm := ReadString('PARAMETRI','PRIJAVA REG OZNAKA','1') = '1'
          else
            PrijavaRegOznaka_prm := ReadString('PARAMETRI','PRIJAVA REG OZNAKA','0') = '1';

          ListekJS_prm         := ReadInteger('PARAMETRI','LISTEK JEZIKOVNA SKUPINA',0);
          ListekGlava_prm      := ReadString('PARAMETRI','LISTEK GLAVA', 'Hotel&Casino Perla');
          ListekOpis1_prm      := ReadString('PARAMETRI','LISTEK OPIS 1', '');
          ListekOpis2_prm      := ReadString('PARAMETRI','LISTEK OPIS 2', '');

          PisiOnity_prm        := ReadString('PARAMETRI','PISI ONITY','0') = '1';
          Onity_port_prm       := ReadString('PARAMETRI','ONITY PORT','0');
          Onity_IP_prm         := ReadString('PARAMETRI','ONITY IP','0');
          Onity_encod_prm      := ReadInteger('PARAMETRI','ONITY PROGRAMATOR',1);
          OnitySeparator_prm   := ReadString('PARAMETRI','ONITY SEPARATOR','³');
          OnityDebug_prm       := ReadString('PARAMETRI','ONITY DEBUG','0') = '1';
          OnityChechCardId_prm := ReadString('PARAMETRI','ONITY CITAJ ST KARTICE','0') = '1';
          OnityLog_prm         := ReadString('PARAMETRI','ONITY LOG FILE','0') = '1';
          OnityStorno_prm      := ReadString('PARAMETRI','ONITY CHECK OUT','1') = '1';
          OnityStornoSoba_prm  := ReadString('PARAMETRI','ONITY STORNO SOBA','1') = '1';

          PisiInhova_prm       := ReadString('PARAMETRI','PISI INHOVA','0') = '1';

          PisiVCVision_prm     := ReadString('PARAMETRI','PISI VCVISION','0') = '1';
          ChechCardId_prm      := ReadString('PARAMETRI','VCV CITAJ ST KARTICE','1') = '1';
          if Drugi_ini = '' then
            IniDat_VCVision_prm  := ReadString('PARAMETRI','INI VCVISION','Vision.ini')
          else
            IniDat_VCVision_prm  := Drugi_ini;

          VisionOnline_prm       := ReadString('PARAMETRI','VISION ONLINE','0') = '1';
          VisionArraySob_prm     := ReadString('PARAMETRI','VISION ArraySob','0') = '1';
          pApiId                 := ReadString('PARAMETRI','VISION ApiId','ros');
//          vision_encoder         := ReadString('PARAMETRI','VISION ENCODER','');
          vision_format          := ReadString('PARAMETRI','VISION FORMAT','rfid48');

          VCV_VezanaSoba_prm   := ReadString('PARAMETRI','VCV VEZANE SOBE','0') = '1';
          VCV_StornoSoba_prm  := ReadString('PARAMETRI','VCV STORNO SOBA','0') = '1';
          VCV_FirstStorno_prm := ReadString('PARAMETRI','VCV CHECK OUT','0') = '1';

          VCV_Skupina1_prm     := ReadString('PARAMETRI','VCV SKUPINA', 'Regular Guest');
          VCV_TipKarte1_prm    := ReadString('PARAMETRI','VCV TIP KARTE', 'Single Room');
          VCV_Skupina2_prm     := ReadString('PARAMETRI','VCV SKUPINA 2', '');
          VCV_TipKarte2_prm    := ReadString('PARAMETRI','VCV TIP KARTE 2', '');
          VCV_Skupina3_prm     := ReadString('PARAMETRI','VCV SKUPINA 3', '');
          VCV_TipKarte3_prm    := ReadString('PARAMETRI','VCV TIP KARTE 3', '');

          PisiVCV_Metra_prm    := ReadString('PARAMETRI','PISI VCV_METRA','0') = '1';
          MetraZapestnicaRFID_prm := ReadString('PARAMETRI','METRA ZAPESTNICA RFID','0') = '1';
          MetraAccess_IzListe_prm := ReadString('PARAMETRI','METRA ACCESS IZ SIFRANTA METRA_ACCESS','0') = '1';

          DecToHexVCV_Metra_prm:= ReadString('PARAMETRI','DEC2HEX VCV_METRA','0') = '1';
          PrefixVCV_Metra_prm  := ReadString('PARAMETRI','PREFIX STEV VCV_METRA','');
          //DolzinaVCV_Metra_prm := ReadInteger('PARAMETRI','DOLZINA STEV VCV_METRA', 0);
          UserVCV_Metra_prm    := ReadInteger('PARAMETRI','USER VCV_METRA', 0);

          PisiProTrade_prm     := ReadString('PARAMETRI','PISI PROTRADE','0') = '1';
          ProTrade_IP_prm      := ReadString('PARAMETRI','PROTRADE IP','127.0.0.1');
          ProTrade_PORT_prm    := ReadInteger('PARAMETRI','PROTRADE PORT', 5021);
          ProTrade_Kodirnik_prm       := ReadString('PARAMETRI','PROTRADE KODIRNIK','1');
          ProTrade_DelovnaPostaja_prm := ReadString('PARAMETRI','PROTRADE DELOVNA POSTAJA','RCP1');

          ProTradeConnectionTimeout_prm := ReadInteger('PARAMETRI','PROTRADE ConnectionTimeout', 50);
          ProTradeAnswerTimeout_prm     := ReadInteger('PARAMETRI','PROTRADE AnswerTimeout', 50);
          ProTradeConnectionTime_prm    := ReadInteger('PARAMETRI','PROTRADE ConnectionTime', 1000);
          ProTradeFormTime_prm          := ReadInteger('PARAMETRI','PROTRADE FormTime', 1000);

          AdriaIR2_prm:= ReadBool('PARAMETRI','AdriaIR2',False);
          AdriaIR2_url_prm:= ReadString('PARAMETRI','AdriaIR2_url','');
          AdriaIR2_apikey_prm:= ReadString('PARAMETRI','AdriaIR2_apikey','');
          AdriaIR2_HotelId_prm:= ReadString('PARAMETRI','AdriaIR2_HotelId','');
          AdriaIR2_WorkStationId_prm:= ReadString('PARAMETRI','AdriaIR2_WorkStationId','');
          AdriaIR2_KeyCoderId_prm:= ReadString('PARAMETRI','AdriaIR2_KeyCoderId','');
          AdriaIR2_KeyOptions_prm:= ReadString('PARAMETRI','AdriaIR2_KeyOptions','');
          AdriaIR2_KeyType_prm:= ReadString('PARAMETRI','AdriaIR2_KeyType','');
          AdriaIR2_modify_prm:= ReadBool('PARAMETRI','AdriaIR2 modify',False);

          PisiDataPan_prm      := ReadString('PARAMETRI','PISI DATAPAN','0') = '1';
          DataPanSERVER_prm    := ReadString('PARAMETRI','DATAPAN SERVER', '');
          DataPanUSER_prm      := ReadString('PARAMETRI','DATAPAN USERNAME', '');
          DataPanPASS_prm      := ReadString('PARAMETRI','DATAPAN PASSWORD', '');
          DataPanDbCat_prm     := ReadString('PARAMETRI','DATAPAN DBCATALOG', '');
          BEPI_INI_prm         := ReadString('PARAMETRI','BEPI_INI','bepi.ini');

          KartDvojniSistem_prm := ReadString('PARAMETRI','PISI KARTICA DVOJNI SISTEM','0') = '1';

          PisiOrbitaLock_prm   := ReadString('PARAMETRI','PISI ORBITA LOCK','0') = '1';
          OrbitaLockSERVER_prm := ReadString('PARAMETRI','ORBITA LOCK SERVER', '');
          OrbitaLockUSER_prm   := ReadString('PARAMETRI','ORBITA LOCK USER', '');
          OrbitaLockCommonDoors:= ReadString('PARAMETRI','ORBITA LOCK COMMON DOORS', '00');
          Building_prm         := ReadInteger('PARAMETRI','ORBITA BUILDING', 1);


          PisiKonica_prm       := ReadString('PARAMETRI','PISI KONICA','0') = '1';
          KonicaDRIVER_prm     := ReadString('PARAMETRI','KONICA DRIVER', 'ORACLE');
          KonicaSERVER_prm     := ReadString('PARAMETRI','KONICA SERVER', 'KONICANT');
          KonicaUSER_prm       := ReadString('PARAMETRI','KONICA USER', 'system');
          KonicaPASS_prm       := ReadString('PARAMETRI','KONICA PASS', 'KONI1234');
          KonicaPORT_prm       := ReadInteger('PARAMETRI','KONICA PORT', 1);

          PisiGantner_prm      := ReadString('PARAMETRI','PISI GANTNER','0') = '1';
          GantnerSERVER_prm    := ReadString('PARAMETRI','GANTNER SERVER', '');
          GantnerPORT_prm      := ReadString('PARAMETRI','GANTNER PORT', '');
          GantnerMID_prm       := ReadString('PARAMETRI','GANTNER MID', 'MID');


          PisiMetra_prm        := ReadString('PARAMETRI','PISI METRA','0') = '1';
          Metra_ocx_prm        := ReadString('PARAMETRI','METRA OCX','0') = '1';
          MetraLog_prm         := ReadString('PARAMETRI','METRA LOG FILE','0') = '1';
          StornoMetraKart_prm  := ReadString('PARAMETRI','STORNO METRA KARTICE','1') = '1';
          MetraServer_prm      := ReadString('PARAMETRI','METRA SERVER','');
          Pisi_FirstStorno_prm := ReadString('PARAMETRI','PISI METRA - STORNO','1') = '1';
          Pisi_FirstStorno_prm := true;
          Metra_MultiAccess_prm:= ReadString('PARAMETRI','METRA MULTI ACCESS','1') = '1';
          ObvezenGost_prm      := ReadString('PARAMETRI','OBVEZEN GOST','0') = '1';
          PotLCC_prm           := ReadString('PARAMETRI','POT LCC','');
          MetraObrat_prm       := ReadString('PARAMETRI','METRA OBRAT','0') = '1';
          ModTisoc_prm         := ReadString('PARAMETRI','SOBA 4-3 CIFRE','0') = '1';
          MetraPrefiksSoba_prm := ReadInteger('PARAMETRI','METRA PREFIKS SOBA', 0);
          DrugiInput_prm       := ReadString('PARAMETRI','DRUGI INPUT','0') = '1';
          MINI_LCC_prm         := ReadString('PARAMETRI','MINI LCC','0') = '1';
          ACCESS_prm           := ReadInteger('PARAMETRI','METRA ACCESS', 111);
          ACCESS_Invalid_prm   := ReadInteger('PARAMETRI','METRA ACCESS INVALID', 0);
          MLokacija1_prm       := ReadInteger('PARAMETRI','METRA LOKACIJA INVALID 1', 1);
          MLokacija2_prm       := ReadInteger('PARAMETRI','METRA LOKACIJA INVALID 2', 0);
          MetraHotel_prm       := ReadInteger('PARAMETRI','METRA HOTEL', 1);
          MetraHotelDP_prm     := ReadInteger('PARAMETRI','METRA HOTEL DP', 2);
          Handle_prm           := ReadString('PARAMETRI','METRA HANDLE', 'Sihot');
          PotMetra_prm         := ReadString('PARAMETRI','POT IN IME METRA','');
          MetraStartUra        := ReadInteger('PARAMETRI','METRA START URA', 13);
          MetraStopUra         := ReadInteger('PARAMETRI','METRA STOP URA', 11);
          MetraStopMin         := ReadInteger('PARAMETRI','METRA STOP MIN', 0);
          MetraCheckInTakoj    := ReadString('PARAMETRI','METRA CHECK IN TAKOJ','1') = '1';

          MetraXMLStartUra     := ReadInteger('PARAMETRI','METRA XML START URA', 01);
          MetraXMLStopUra      := ReadInteger('PARAMETRI','METRA XML STOP URA', 23);

          MetraPPStartUra      := ReadInteger('PARAMETRI','METRA PREDPRIPRAVA START URA', 0);
          MetraPPStartMin      := ReadInteger('PARAMETRI','METRA PREDPRIPRAVA START MIN', 0);

          MetraDnevna_prm      := ReadString('PARAMETRI','METRA DNEVNA KARTA','0') = '1';

          PisiMetraOCX_XML_prm := ReadString('PARAMETRI','PISI METRA OCX IN XML','0') = '1';

          MetraXML_prm         := ReadString('PARAMETRI','METRA XML','0') = '1';
          MetraXML_link_prm    := ReadString('PARAMETRI','METRA XML LINK','');
          MetraXML_port_prm    := ReadInteger('PARAMETRI','METRA XML PORT', 0);
//          MetraXML_link_prm := MetraXML_link_prm + ':' + IntToStr(MetraXML_port_prm) + '/';

          if XML_POS_prm<>0 then
            MetraXML_pos_prm     := XML_POS_prm
          else
            MetraXML_pos_prm     := ReadInteger('PARAMETRI','METRA XML POS', 0);

          MetraXML_device_prm  := ReadInteger('PARAMETRI','METRA XML DEVICE', 0);
          MetraXML_user_prm    := ReadInteger('PARAMETRI','METRA XML USER', 0);
          MetraXML_Timeout_prm := ReadInteger('PARAMETRI','METRA XML TIME OUT', 5000);

          MetraXML_ZaSobo_prm  := ReadString('PARAMETRI','METRA XML ZA SOBO','0') = '1';

          PisiMetra_STEV_KARTICE_prm := ReadString('PARAMETRI','METRA PISI STEV_KARTICE','1') = '1';

          if Recepcija_prm='BLED_GHT' then
            UstrznaKartica_prm := ReadString('PARAMETRI','KONTROLA USTREZNE KARTICE','1') = '1'
          else
            UstrznaKartica_prm := ReadString('PARAMETRI','KONTROLA USTREZNE KARTICE','0') = '1';

          Six2Active_prm   := ReadBool('PARAMETRI','Six2Active',False);
          SixNapitnine   := ReadBool('PARAMETRI','SixNapitnine',False);
          SixCdll   := ReadBool('PARAMETRI','SixCdll',False);
          SixCdllPath   := ReadString('PARAMETRI','SixCdllPath','');
//          SixCdllPath   := ReadString('PARAMETRI','SixCdllPath:String;','');
          SixCdllPathInit:=SixCdllPath;
          Obdelaj_SixPay_prm   := ReadString('PARAMETRI','OBDELAJ SIXPAY','0') = '1';
          Rezerviraj_SixPay_prm:= ReadString('PARAMETRI','REZERVACIJA SIXPAY','0') = '1';
          SixTerminalIdIP      := ReadString('PARAMETRI','SIXPAY IP','');
          SixPosId             := ReadString('PARAMETRI','SIXPAY POS','');
          SixUserId            := ReadInteger('PARAMETRI','SIXPAY USER ID', 0); //ReadString('PARAMETRI','SIXPAY USER ID','');

          Obdelaj_EMA_prm      := ReadString('PARAMETRI','OBDELAJ EMA','0') = '1';
          Obdelaj_ICE_prm      := ReadString('PARAMETRI','OBDELAJ ICE','0') = '1';
          ICE_PrintSlip_prm    := ReadString('PARAMETRI','ICE PRINT SLIP','0') = '1';

          KredKartica_KupecID_prm := ReadInteger('PARAMETRI','MOBINI KREDKARTICA_KUPECID', 0);


          if DrugiICE_ini='' then
            IniDat_ICE_prm       := ReadString('PARAMETRI','INI ICE','ice5500.ini')
          else
            IniDat_ICE_prm       := DrugiICE_ini;

          ICE_Log_prm          := ReadString('PARAMETRI','ICE LOG FILE','0') = '1';
          StornoSlip_prm       := ReadString('PARAMETRI','STORNO SLIP','0') = '1';
          AliStornoSlip_prm    := ReadString('PARAMETRI','IZBIRA STORNO RACUN STORNO SLIP','0') = '1';

          IzbiraPoti_prm       := ReadString('PARAMETRI','IZBIRA POTI','0') = '1';
          PotSestavIzisi_prm   := ReadString('PARAMETRI','POT SESTAVLJENI IZPISI ZA PREDLOGE','');
          PotGosti_prm         := ReadString('PARAMETRI','POT GOSTI','c:\delphap3\programi\');
          PotKnjGosti_prm      := ReadString('PARAMETRI','POT KNJIGA GOSTI','c:\zveza\oddaja\');
          PotGostiMUP_prm      := ReadString('PARAMETRI','POT GOSTI MUP','');
          if PotGostiMUP_prm = '' then
            PotGostiMUP_prm := PotGosti_prm;
          PotGostiTZ_prm       := ReadString('PARAMETRI','POT GOSTI TZ','');
          PotGostiETURIST_prm  := ReadString('PARAMETRI','POT GOSTI EVISITOR','');
          if PotGostiETURIST_prm = '' then
            PotGostiETURIST_prm := PotGostiTZ_prm;


          RazbijP_I_prm        := ReadString('PARAMETRI','RAZBIJ PRIIMEK IME','1') = '1';
          VecObratov_prm       := ReadString('PARAMETRI','VEC OBRATOV','0') = '1';
          SeznamRezVsiObrati_prm := ReadString('PARAMETRI','SEZNAM REZERVACIJ VSI OBRATI','0') = '1';
          ObdelajOdDoObrat_prm := ReadString('PARAMETRI','OBDELAJ OD DO OBRATA','0') = '1';
          VezaniObrati_prm     := ReadString('PARAMETRI','OBDELAJ VEZANI OBRATI','0') = '1';
          VezaniObratiGibanje_prm := ReadString('PARAMETRI','OBDELAJ VEZANI OBRATI GIBANJE','');
          VecKategorij_prm     := ReadString('PARAMETRI','VEC KATEGORIJ','0') = '1';
          CheckKategorija_prm  := ReadString('PARAMETRI','PLAHTA IZBIRA KATEGORIJ','0') = '1';
          SestavljeniKat_prm   := ReadString('PARAMETRI','SESTAVLJENI KATEGORIJE','0') = '1';
          ZDR_Cenik_prm        := ReadInteger('PARAMETRI','OBRAT ZDR CENIK', 0);
          ZDR_Cenik2_prm       := ReadInteger('PARAMETRI','OBRAT ZDR CENIK2', 0);
          ZDR_CenikIme_prm     := ReadString('PARAMETRI','IME ZDR CENIK','CENIK 1');
          ZDR_Cenik2Ime_prm    := ReadString('PARAMETRI','IME ZDR CENIK2','CENIK 2');
          SifPlacSam_prm       := ReadInteger('PARAMETRI','PLACNIK - SAMOPLACNIK', 51);
          SifPlacAgen_prm      := ReadInteger('PARAMETRI','PLACNIK - AGENCIJA', 65);
          KontrolaStor_ZDR_prm := ReadString('PARAMETRI','KONTROLA ZDRAVSTVO','0') = '1';

          AvtoLogOut_prm       := ReadInteger('PARAMETRI','AVTOMATSKI LOGOUT',0);

          PreveriGeslo_prm     := ReadString('PARAMETRI','PREVERI GESLO','1') = '1';
          FDprijava            := ReadString('PARAMETRI','ADprijava','0') = '1';
          ADnaziv              := ReadString('PARAMETRI','ADnaziv','');

          geslomix              := ReadBool('PARAMETRI', 'geslomix', false);
          geslodolzina          := ReadInteger('PARAMETRI', 'geslodolzina', 6);
          geslozgodovina        := ReadBool('PARAMETRI', 'geslozgodovina', False);
// marjan 23.05.2018
//          geslomix              := ReadBool('PARAMETRI', 'geslomix', true);
//          geslodolzina          := ReadInteger('PARAMETRI', 'geslodolzina', 8);
          DefaultVeljavnostGesla:= ReadInteger('PARAMETRI', 'gesloveljavnost', 60);


          RecListeLogIn_prm    := ReadString('PARAMETRI','Rec_liste LogIn','1') = '1';

          CheckUporabnik_prm   := ReadString('PARAMETRI','UPOSTAVAJ PRIORITETO','1') = '1';
          Prioriteta_prm       := ReadString('PARAMETRI','KONTROLIRAJ PRIORITETO','0') = '1';
          PrioriteteDaNe       := ReadString('PARAMETRI','UPORABIM PRIORITETE','0') = '1';
          Prior_BlokSob_prm    := ReadString('PARAMETRI','PRIORITETE BLOKIRANIH SOB','0') = '1';

          AnalizaSalda_prm     := ReadString('PARAMETRI','ANALIZA SALDA','0') = '1';
          AnalizaSaldaDnevno_prm := ReadString('PARAMETRI','ANALIZA SALDA DNEVNO','0') = '1';
          if Recepcija_prm='KRKA_ZDR' then
            AnalizaSaldaAnalit_prm := ReadString('PARAMETRI','ANALIZA SALDA ANALITICNO','0') = '1'
          else
            AnalizaSaldaAnalit_prm := ReadString('PARAMETRI','ANALIZA SALDA ANALITICNO','1') = '1';
          AnalizaSalda_Stor_prm:= ReadString('PARAMETRI','ANALIZA SALDA IZPIS ANALITICNO','0') = '1';
          AnalizaSalda_NPL_prm := ReadString('PARAMETRI','ANALIZA SALDA UPOSTEVAJ NEPLAC DOD STOR','0') = '1';
          SaldoNaDan_prm       := ReadString('PARAMETRI','SALDO NA DAN','1') = '1';

          if not TryStrToDate(ReadString('PARAMETRI','ZACETNI DATUM',''), ZacetniDatum_prm) then
            ZacetniDatum_prm :=  VarToDateTime(ReadInteger('PARAMETRI','ZACETNI DATUM',0));
//          try
//            ZacetniDatum_prm   := StrToDate(ReadString('PARAMETRI','ZACETNI DATUM','0'));
//          except
//            ZacetniDatum_prm   := VarToDateTime(ReadInteger('PARAMETRI','ZACETNI DATUM',0));
//          end;
          BlokadaStatGost_prm  := ReadString('PARAMETRI','BLOKADA STATISTIKE GOSTOV','0') = '1';
          TekstOpisRacuna_prm  := ReadString('PARAMETRI','OPIS DELITVE','NOÈITEV Z ZAJTRKOM');
          StatusSobeOdjava_prm := ReadInteger('PARAMETRI','STATUS SOBE OB ODJAVI', 0);
          Zasedena_StatusSobe_prm := ReadString('PARAMETRI','ZASEDENA DRUGI STATUS SOBE','0') = '1';
          Prosta_StatusSobe_prm := ReadString('PARAMETRI','PROSTA DRUGI STATUS SOBE','0') = '1';
          TipKreditor_prm      := ReadInteger('PARAMETRI','TIP KREDITOR', 3);
          KontrolaReprezentac_prm := ReadString('PARAMETRI','KONTROLA REPREZENTANCA FIRMA','0') = '1';

          if Recepcija_prm='BLED_GHT' then
            ReprezentancaNaTT_prm := ReadString('PARAMETRI','REPREZENTANCA NA TT','0') = '1'
          else
            ReprezentancaNaTT_prm := ReadString('PARAMETRI','REPREZENTANCA NA TT','1') = '1';


          PonovniIzpisOK_prm   := ReadString('PARAMETRI','PONOVNI IZPIS RACUNA','1') = '1';

          StKopijIzPlacil_prm  := ReadString('PARAMETRI','KOPIJE IZ SIFRANTA PLACIL','0') = '1';
          StKopijRac_prm       := ReadInteger('PARAMETRI','KOPIJE RACUNA', 2);
          StKopijDob_prm       := ReadInteger('PARAMETRI','KOPIJE DOBAVNIC', 1);
          StKopijStornoRac_prm := ReadInteger('PARAMETRI','KOPIJE STORNO RACUNA', 1);
          StKopijAvansRac_prm  := ReadInteger('PARAMETRI','KOPIJE AVANS RACUNA', 2);
          OutputBin_Rac_prm    := ReadInteger('PARAMETRI','PREDAL RACUN',0);
          OutputBin_Izp_prm    := ReadInteger('PARAMETRI','PREDAL IZPIS',0);

          Defolt_placilo_prm   := ReadInteger('PARAMETRI','PRIVZETO PLACILO', 1);
          Got_prm              := ReadInteger('PARAMETRI','PLACILO GOTOVINA', 1);
          NeGot_prm            := ReadInteger('PARAMETRI','PLACILO NEGOTOVINA', 23);
          NarocilnicaUJP_prm   := ReadInteger('PARAMETRI','PLACILO NAROCILNICA UJP', 0);
          PartnerV_GDPR_prm    := ReadString('PARAMETRI','PARTNER V GDPR', '1') = '1';

          E_Racun_prm          := ReadString('PARAMETRI','E-RACUN','0') = '1';

          PlacRezPanel_prm     := ReadString('PARAMETRI','PANELA PLACILO REZERVACIJA','0') = '1';
          PlacilaZaAvans_prm   := ReadString('PARAMETRI','SIFRE PLACILO REZERVACIJA','');
          PlaciloCek_prm       := ReadInteger('PARAMETRI','PLACILO CEK', 0);
          try
            MaxVr_Cek_prm      := StrToFloat(ReadString('PARAMETRI','MAX VREDNOST CEK','130'));
          except
          end;
          try
            MaxVr_Gotovina_prm := StrToFloat(ReadString('PARAMETRI','MAX VREDNOST GOTOVINA','0'));
          except
          end;



          DelovniNalog_prm     := ReadString('PARAMETRI','DELOVNI NALOG','0') = '1';
          DelovniNalogVsaPlacila_prm := ReadString('PARAMETRI','DELOVNI NALOG VSA PLACILA','0') = '1';
          KontrolaDelovniNalog_prm   := ReadString('PARAMETRI','KONTROLA DELOVNI NALOG','0') = '1';
          PlaciloIntV_prm      := ReadInteger('PARAMETRI','PLACILO INTERNI VOUCHER', 0);
          PlaciloKlubK_prm     := ReadInteger('PARAMETRI','PLACILO KLUBSKA_KARTICA', 0);
          PlaciloBonU_prm      := ReadInteger('PARAMETRI','PLACILO BON UGODNOSTI', 0);
          PlaciloTrgB_prm      := ReadInteger('PARAMETRI','PLACILO TRGOVSKO BLAGO', 0);
          PlaciloDolg_prm      := ReadInteger('PARAMETRI','PLACILO DOLG', 0);
          TipG_IntV_prm        := ReadInteger('PARAMETRI','TP INTERNI VOUCHER', 0);
          WebPlacila_prm       := ReadString('PARAMETRI','WEB PLACILA','0') = '1';
          AvansDNZ_prm         := ReadInteger('PARAMETRI','AVANS DNZ', 0);
          AvansDZ_prm          := ReadInteger('PARAMETRI','AVANS DZ', 0);
          AvansDB_prm          := ReadInteger('PARAMETRI','AVANS DARILNI BON', 0);
          AvansWEB_prm         := ReadInteger('PARAMETRI','AVANS ONLINE', 0);
          AvansREC_prm         := ReadInteger('PARAMETRI','AVANS RECEPCIJA', 0);
          AvansREC_DZ_prm      := ReadInteger('PARAMETRI','AVANS RECEPCIJA DZ', AvansREC_prm);
          AvansKotZePlacano_prm:= ReadString('PARAMETRI','AVANS NA RACUNU KOT ZE PLACANO','1') = '1';
          ObdelajPrejemek_prm  := ReadString('PARAMETRI','OBDELAJ PREJEMEK','0') = '1';
          AvansDnevnaBlokada_prm  := ReadString('PARAMETRI','AVANS DNEVNA BLOKADA','0') = '1';
          UpdateAvansOseba_prm := ReadString('PARAMETRI','UPDATE OSEBA AVANS RACUN','0') = '1';
          AvansJeRacun_prm     := ReadString('PARAMETRI','AVANS JE RACUN','0') = '1';
          AvansJePlacilo_prm   := ReadString('PARAMETRI','AVANS JE PLACILO','0') = '1';   // Garden village
          AvansniRacunKotPlacilo_prm := ReadString('PARAMETRI','AVANS JE RACUN KORISCENJE KOT PLACILO','0') = '1';
          AvansToleranca_prm   := ReadString('PARAMETRI','TOLERANCA AVANSNIH RACUNOV','0.04');

          VrstaStor_avans_prm  := ReadInteger('PARAMETRI','VRSTA STORITVE AVANS', 9);
          StorId_avans_prm     := ReadInteger('PARAMETRI','STORITEV ID AVANS PREJETI', 1);
          StorId_Kavans_prm    := ReadInteger('PARAMETRI','STORITEV ID AVANS KORISCEN', 2);

          Paketi               := ReadInteger('PARAMETRI','VRSTA STORITVE PAKETI', 0);

          Kuponi_prm           := ReadString('PARAMETRI','KUPONI','0') = '1';
          Bon_kartica_prm      := ReadString('PARAMETRI','BON KARTICA','0') = '1';
          Bon_kartica_DelnoPlac_prm := ReadString('PARAMETRI','BON KARTICA DELNO PLACILO','0') = '1';

          mBillsAktiven_prm    := ReadBool('PARAMETRI','MBILLS',false);

          Dobroimetje_prm      := ReadString('PARAMETRI','DOBROIMETJE','0') = '1';

          DarilniBonDLL_prm    := ReadString('PARAMETRI','DARILNI BON DLL','0') = '1';
          DarilniBonBrezDLL_prm    := ReadString('PARAMETRI','DARILNI BON BREZ DLL','0') = '1';
          DBonVarnostnaKoda_prm:= ReadString('PARAMETRI','DARILNI BON VARNOSTNA KODA','0') = '1';
          DBonVarnostnaKodaModel_prm:= ReadInteger('PARAMETRI','DARILNI BON VARNOSTNA KODA MODEL',0);    //0=KRKA, 2=SAVA

          DBonPonovniIzpis_prm := ReadString('PARAMETRI','DARILNI BON DOVOLJEN PONOVNI IZPIS','0') = '1';
          DBon_Stev_dolzina_prm:= ReadInteger('PARAMETRI','DARILNI BON DOLZINA STEVILKE', 0);
          DBon_VrK_dolzina_prm := ReadInteger('PARAMETRI','DARILNI BON DOLZINA VARNOSTNA KODA', 0);
          DBon_Min_dolzina_prm := ReadInteger('PARAMETRI','DARILNI BON MIN DOLZINA RAZBIJ ST_VK', 0);
          if (DBon_VrK_dolzina_prm<>0) AND (DBon_Min_dolzina_prm=0) then
            DBon_Min_dolzina_prm := DBon_VrK_dolzina_prm+1;

          DBonServer_prm       := ReadString('PARAMETRI','DARILNI BON SERVER NAME','');
          DBonUser_prm         := ReadString('PARAMETRI','DARILNI BON USER NAME','');
          DBonPassw_prm        := ReadString('PARAMETRI','DARILNI BON PASSWORD','');
          BonVelja_prm         := ReadInteger('PARAMETRI','DARILNI BON VELJA', 365);

          StorId_BonDZ_prm     := ReadInteger('PARAMETRI','STORITEV ID BON DZ', 0);
          StorId_BonDNZ_prm    := ReadInteger('PARAMETRI','STORITEV ID BON DNZ', 0);
          StorId_BonWEB_prm    := ReadInteger('PARAMETRI','STORITEV ID BON WEB', 0);
          StorId_NonShow_prm   := ReadInteger('PARAMETRI','STORITEV ID NONSHOW', 0);
          StorId_Akontac_prm   := ReadInteger('PARAMETRI','STORITEV ID AKONTAC', 0);
          StorId_AkontacG_prm  := ReadInteger('PARAMETRI','STORITEV ID AKONTAC GIS', 0);
          StorId_AkontacW_prm  := ReadInteger('PARAMETRI','STORITEV ID AKONTAC WEL', 0);

          Racun_Avansi_prm     := ReadString('PARAMETRI','RACUN AVANSI','0') = '1';

          try
            AvansNaDan_prm     := StrToFloat(ReadString('PARAMETRI','VREDNOS AVANSA NA DAN','10'));
          except
          end;
          ZnesekAvansa_prm     := ReadString('PARAMETRI','PRIKAZ ZNESKA AVANSA','0') = '1';
          ProcentAvansa_prm    := ReadString('PARAMETRI','PRIKAZ PROCENTA AVANSA','0') = '1';
          DefProcentAvansa_prm := ReadInteger('PARAMETRI','PRIVZETI PROCENT AVANSA',0);

          PrenosAvans_prm      := ReadString('PARAMETRI','PRENOS AVANSOV','0') = '1';
          PrenosAvansAvtomatski_prm := ReadString('PARAMETRI','PRENOS AVANSOV AVTOMATSKI','1') = '1';
          PrenosAvans_DniNazaj_prm := ReadInteger('PARAMETRI','PRENOS AVANSOV ZA DNI NAZAJ', 0);
          PrenosAvansLogirajIskanjeIzSklica_prm := ReadString('PARAMETRI','PRENOS AVANSOV LOG ISKANJA IZ SKLICA','0') = '1';
          PrenosAvansLogirajIskanjeIzSklicaPot_prm := ReadString('PARAMETRI','PRENOS AVANSOV LOG ISKANJA IZ SKLICA POT','');
          // Za oblikovanje sklica - doda se na konec sklica
          if Recepcija_prm = 'DELFIN' then
            SklicZaRezervacijoSufix_prm := ReadString('PARAMETRI','SKLIC ZA REZERVACIJO SUFIX', '')
          else if Recepcija_prm = 'BLED_GHT' then
            SklicZaRezervacijoSufix_prm := ReadString('PARAMETRI','SKLIC ZA REZERVACIJO SUFIX', '-03')
          else if Recepcija_prm = 'KRKA_ZDR' then
            SklicZaRezervacijoSufix_prm := ReadString('PARAMETRI','SKLIC ZA REZERVACIJO SUFIX', '-10')
          else
            SklicZaRezervacijoSufix_prm := ReadString('PARAMETRI','SKLIC ZA REZERVACIJO SUFIX', '-03');
          SklicZaMiceSufix_prm := ReadString('PARAMETRI','SKLIC ZA MICE SUFIX', '-04');

          // To se upošteva v avansTRR le èe je SufixSklicaZaRezervacijo_prm ali SufixSklicaZaMice_prm prazen
          PriponaSlikca_prm    := ReadString('PARAMETRI','PRIPONA SKLICA', '9');
          // Našteto vse kar se lahko uporabi ko beremo sklic avansa za rezervacijo
          SufixSklicaZaRezervacijo_prm    := ReadString('PARAMETRI','SUFIX SKLICA ZA REZERVACIJO', '');
          SufixSklicaZaRezervacijoPhobs_prm  := ReadString('PARAMETRI','SUFIX SKLICA ZA REZERVACIJO PHOBS', '');
          // Našteto vse kar se lahko uporabi ko beremo sklic avansa za  mice plaèilo
          SufixSklicaZaMice_prm    := ReadString('PARAMETRI','SUFIX SKLICA ZA MICE', '');
          PreplaciloAvans_prm  := ReadString('PARAMETRI','KONTROLA ZNESKA AVANSA PREPLACILO','0') = '1';
          try
            Toleranca_prm      := StrToFloat(ReadString('PARAMETRI','TOLERANCA AVANSOV','0'));
          except
          end;
          AvansPogodba_prm     := ReadString('PARAMETRI','AVANS NA POGODBO','0') = '1';

          Pavsal_prm           := ReadString('PARAMETRI','OBDELAVA PAVSALOV','0') = '1';
          Placilo_Pavsal_prm   := ReadInteger('PARAMETRI','PLACILO PAVSAL', 0);
          Intervl_Letni_prm    := ReadInteger('PARAMETRI','INTERVAL LETNI',3);
          Intervl_Polletni1_prm:= ReadInteger('PARAMETRI','INTERVAL POLLETNI 1',3);
          Intervl_Polletni2_prm:= ReadInteger('PARAMETRI','INTERVAL POLLETNI 2',6);
          Intervl_Kvartal1_prm := ReadInteger('PARAMETRI','INTERVAL KVARTAL 1',3);
          Intervl_Kvartal2_prm := ReadInteger('PARAMETRI','INTERVAL KVARTAL 2',6);
          Intervl_Kvartal3_prm := ReadInteger('PARAMETRI','INTERVAL KVARTAL 3',9);
          Intervl_Kvartal4_prm := ReadInteger('PARAMETRI','INTERVAL KVARTAL 4',12);

          Stacionar_prm         := ReadString('PARAMETRI','OBDELAVA STACIONAR','0') = '1';
          IntervlS_Letni_prm    := ReadInteger('PARAMETRI','INTERVAL S LETNI',3);
          IntervlS_Polletni1_prm:= ReadInteger('PARAMETRI','INTERVAL S POLLETNI 1',7);
          IntervlS_Polletni2_prm:= ReadInteger('PARAMETRI','INTERVAL S POLLETNI 2',1);
          IntervlS_Kvartal1_prm := ReadInteger('PARAMETRI','INTERVAL S KVARTAL 1',4);
          IntervlS_Kvartal2_prm := ReadInteger('PARAMETRI','INTERVAL S KVARTAL 2',7);
          IntervlS_Kvartal3_prm := ReadInteger('PARAMETRI','INTERVAL S KVARTAL 3',10);
          IntervlS_Kvartal4_prm := ReadInteger('PARAMETRI','INTERVAL S KVARTAL 4',1);

          PrometNosilec_pog_prm:= ReadString('PARAMETRI','PROMET OSEBJA NOSILEC POGODBA','1') = '1';
          PrikazProdajnik_prm  := ReadString('PARAMETRI','PRIKAZ PRODAJNIKA','0') = '1';
          ObvezenProdajnik_prm := ReadString('PARAMETRI','PRODAJNIK OBVEZNI PODATEK','0') = '1';
          ObvezenProdajnikRez_prm := ReadString('PARAMETRI','REZERVACIJA PRODAJNIK OBVEZNI PODATEK','0') = '1';
          PrikazAgent_prm      := ReadString('PARAMETRI','PRIKAZ AGENTA','0') = '1';

          PrikazInspektor_prm  := ReadString('PARAMETRI','PRIKAZ INSPEKTOR','0') = '1';

          Lyoness_prm          := ReadString('PARAMETRI','LYONESS','0') = '1';

          ID_Prodajnik_prm     := ReadString('PARAMETRI','FUNKCIJA PRODAJNIK', '42');
          ID_Agent_prm         := ReadString('PARAMETRI','FUNKCIJA AGENT', '43');
          ID_Nosilec_prm       := ReadString('PARAMETRI','FUNKCIJA LIKVIDATOR', '12');
          ID_Servis_prm        := ReadString('PARAMETRI','FUNKCIJA SERVIS', '12');
          ID_Inspektor_prm     := ReadString('PARAMETRI','FUNKCIJA INSPEKTOR', '12');
          ID_Rezervator_prm    := ReadString('PARAMETRI','FUNKCIJA REZERVATOR', '12,42');
          ID_Prejemnik_prm     := ReadString('PARAMETRI','FUNKCIJA PREJEMNIK ALARMA', '12,42');

          TG_ProstiRac_prm     := ReadInteger('PARAMETRI','TG PROSTI RACUNA', 0);
          TP_ProstiRac_prm     := ReadInteger('PARAMETRI','TP PROSTI RACUNA', 1);
          PK_ProstiRac_prm     := ReadInteger('PARAMETRI','PK PROSTI RACUNA', 0);
          Kat_ProstiRac_prm    := ReadInteger('PARAMETRI','KATEGORIJA PROSTI RACUNA', 1);

          PopustObrat_prm      := ReadString('PARAMETRI','POPUST OBRAT','0') = '1';
          PopustGosta_racun_prm:= ReadString('PARAMETRI','POPUST GOSTA NA RACUNU','1') = '1';
          TG_TP_popust_prm     := ReadInteger('PARAMETRI','TG/TP POPUST', 0);
          OmejiNaMaxPopust_prm := ReadString('PARAMETRI','OMEJITEV NA MAX POPUST','0') = '1';
          Popust_placila_prm   := ReadString('PARAMETRI','OBDELAJ PLACILA POPUST','0') = '1';
          SkrijPaket_prm       := ReadString('PARAMETRI','SESTAVI PAKET NA RACUNU','0') = '1';
          if Recepcija_prm='BLED_GHT' then
            SestejPoPaketu_prm       := ReadString('PARAMETRI','SESTAVI PAKET IN SESTEJ PO PAKETU','1') = '1'
          else
            SestejPoPaketu_prm       := ReadString('PARAMETRI','SESTAVI PAKET IN SESTEJ PO PAKETU','0') = '1';

          SkrijPaketIzpis_prm  := ReadString('PARAMETRI','SESTAVI PAKET NA RACUNU SAMO IZPIS','0') = '1';
          SkrijPaketInDavek_prm:= ReadString('PARAMETRI','SESTAVI PAKET IN DAVEK NA RACUNU','0') = '1';
          RazbijZDR_Paket_prm  := ReadString('PARAMETRI','RAZBIJ ZDR PAKET NA RACUNU','1') = '1';
          DS_SestavaCene_prm   := ReadString('PARAMETRI','SESTAVA S CENAMI ZA DODATNE STORITVE','1') = '1';

          TipGostBlokada_prm   := ReadInteger('PARAMETRI','TG GASTRO BLOKADA', 0);

          PreviewRacun_prm     := ReadString('PARAMETRI','PREDOGLED RACUNA','0') = '1';
          RacunNaEmail_prm     := ReadString('PARAMETRI','RACUN NA EMAIL','0') = '1';
          PreviewInfRac_prm    := ReadString('PARAMETRI','PREDOGLED INFO RACUNA','0') = '1';
          InfoRac_precrtaj_prm := ReadString('PARAMETRI','INFO RACUN PRECRTAJ','0') = '1';
          PrekiniNPL_Prosti_prm:= ReadString('PARAMETRI','BLOKADA NEPLACAN PROSTI','0') = '1';
          BlokadaNPL_Vmesni_prm:= ReadString('PARAMETRI','BLOKADA NEPLACAN VMESNI','1') = '1';
          KoncniRezime_prm     := ReadString('PARAMETRI','KONCNI JE REZIME','1') = '1';
          PrivzetiDNZ_DZ_prm   := ReadString('PARAMETRI','PRIVZETI DNZ_DZ','1') = '1';
          DobavnicaJeFakt_prm  := ReadString('PARAMETRI','DOBAVNICA JE FAKTURA','0') = '1';
          NetoIzpis_prm        := ReadString('PARAMETRI','NETO IZPIS STORITVE','1') = '1';
          NetoProvizija_prm    := ReadString('PARAMETRI','NETO PROVIZIJA','0') = '1';
          KrajIzdaje_prm       := ReadString('PARAMETRI','KRAJ IZDAJE','MARIBOR');
          Klavzula1_prm        := ReadString('PARAMETRI','KLAVZULA1','PLAÈILO RAÈUNA NA DATUM VALUTE.');
          Klavzula2_prm        := ReadString('PARAMETRI','KLAVZULA2','V PRIMERU ZAMUDE VAM ZARAÈUNAVAMO ZAKONITE ZAMUDNE OBRESTI.');
          Uprava_1_prm         := ReadString('PARAMETRI','UPRAVA 1','');
          Uprava_2_prm         := ReadString('PARAMETRI','UPRAVA 2','');
          Uprava_3_prm         := ReadString('PARAMETRI','UPRAVA 3','');
          Uprava_4_prm         := ReadString('PARAMETRI','UPRAVA 4','');
          Podpisnik_prm        := ReadString('PARAMETRI','PODPISNIK','');
          Banka1_prm           := ReadString('PARAMETRI','BANKA 1','');
          Banka1TRR_prm        := ReadString('PARAMETRI','BANKA 1 TRR','');
          Banka1IBAN_prm       := ReadString('PARAMETRI','BANKA 1 IBAN','');
          Banka2_prm           := ReadString('PARAMETRI','BANKA 2','');
          Banka2TRR_prm        := ReadString('PARAMETRI','BANKA 2 TRR','');
          Banka2IBAN_prm       := ReadString('PARAMETRI','BANKA 2 IBAN','');
          Banka3_prm           := ReadString('PARAMETRI','BANKA 3','');
          Banka3TRR_prm        := ReadString('PARAMETRI','BANKA 3 TRR','');
          Banka3IBAN_prm       := ReadString('PARAMETRI','BANKA 3 IBAN','');
          DodatniPodpisnik_prm := ReadString('PARAMETRI','DOBAVNICA DODATNI PODPISNIK','0') = '1';
          RacunDZ_prm          := ReadString('PARAMETRI','RACUN DZ','0') = '1';
          Dokument_id_prm      := ReadString('PARAMETRI','DOKUMENT_ID','0') = '1';
          Dokument_id_leto_prm := ReadString('PARAMETRI','DOKUMENT_ID LETO','0') = '1';
          DelitevRacuna_prm    := ReadString('PARAMETRI','DELITEV RACUNA','0') = '1';
          ProcentDelitev_prm   := ReadString('PARAMETRI','PROCENTUALNA DELITEV STORITVE','0') = '1';
          NultaPostavka_prm    := ReadString('PARAMETRI','SKRIJ ZNESEK NIC','0') = '1';
          DevizniPrikaz_prm    := ReadString('PARAMETRI','DEVIZNI PRIKAZ RACUNA','0') = '1';
          AutoEuroPrikaz_prm   := ReadString('PARAMETRI','EURO PRIKAZ RACUNA','0') = '1';
          PrnOznakaSobe_prm    := ReadString('PARAMETRI','PRIKAZ OZNAKE SOBE','0') = '1';
          BivanjeProstiRac_prm := ReadString('PARAMETRI','BIVANJE PROSTI RACUN','0') = '1';
          BivanjeTTProstiRac_prm := ReadString('PARAMETRI','BIVANJE+TT PROSTI RACUN','0') = '1';

          if Recepcija_prm='BLED_GHT' then
            ProstiRac_Vmesni_prm := ReadString('PARAMETRI','PROSTI RACUN VMESNI','0') = '1'
          else
            ProstiRac_Vmesni_prm := ReadString('PARAMETRI','PROSTI RACUN VMESNI','1') = '1';


          SqlMonitor:=ReadInteger('PARAMETRI', 'SqlMonitor', 0);

          ZapisiDolznika_prm   := ReadString('PARAMETRI','ZAPISI DOLZNIKA IZ MIROVANJA','0') = '1';
          StatusDolznik        := ReadInteger('PARAMETRI','STATUS GOSTA DOLZNIK', 0);

          GlokadaGosta_prm     := ReadString('PARAMETRI','BLOKADA PODATKOV GOSTA','0') = '1';
          GlokadaKrajRoj_prm   := ReadString('PARAMETRI','BLOKADA KRAJ ROJSTVA','0') = '1';
          GlokadaKrajRojHitri_prm := ReadString('PARAMETRI','BLOKADA KRAJ ROJSTVA HITRI','0') = '1';

          if Recepcija_prm='KRKA_ZDR' then begin
            SkrijGostKrajRoj_prm := ReadString('PARAMETRI','SKRIJ KRAJ ROJSTVA','1') = '1';
            SkrijGostFax_prm     := ReadString('PARAMETRI','SKRIJ FAX','1') = '1';
            SkrijGostPopust_prm  := ReadString('PARAMETRI','SKRIJ POPUST','1') = '1';
          end
          else if Recepcija_prm='BLED_GHT' then begin
            SkrijGostKrajRoj_prm := ReadString('PARAMETRI','SKRIJ KRAJ ROJSTVA','0') = '1';
            SkrijGostFax_prm     := ReadString('PARAMETRI','SKRIJ FAX','1') = '1';
            SkrijGostPopust_prm  := ReadString('PARAMETRI','SKRIJ POPUST','0') = '1';
          end
          else begin
            SkrijGostKrajRoj_prm := ReadString('PARAMETRI','SKRIJ KRAJ ROJSTVA','0') = '1';
            SkrijGostFax_prm     := ReadString('PARAMETRI','SKRIJ FAX','0') = '1';
            SkrijGostPopust_prm  := ReadString('PARAMETRI','SKRIJ POPUST','0') = '1';
          end;

          if Recepcija_prm='KRKA_ZDR' then
            OhraniImeGostaIzRezerv_prm := ReadString('PARAMETRI','OHRANI IME GOSTA REZERVACIJE','0') = '1'
          else
            OhraniImeGostaIzRezerv_prm := ReadString('PARAMETRI','OHRANI IME GOSTA REZERVACIJE','1') = '1';

          OhraniGosta_prm      := ReadString('PARAMETRI','OHRANI PODATKE GOSTA','0') = '1';
          OhraniRezervGosta_prm:= ReadString('PARAMETRI','PRENOS PODATKOV Z REZERVACIJE NA GOSTA','1') = '1';
          if Recepcija_prm='CATEZ' then
            DrzavaRezervGosta_prm:= ReadString('PARAMETRI','PRENOS DRZAVE Z REZERVACIJE NA GOSTA','0') = '1'
          else
            DrzavaRezervGosta_prm:= ReadString('PARAMETRI','PRENOS DRZAVE Z REZERVACIJE NA GOSTA','1') = '1';

          Filter_EmailGosta_prm := ReadString('PARAMETRI','FILTER EMAIL GOSTA','');

          HitraPrijava_prm     := ReadString('PARAMETRI','HITRA PRIJAVA','1') = '1';
          PrijavaShowRD_prm    := ReadString('PARAMETRI','PRIJAVA OPOZORI ROJSTNI DAN','0') = '1';
          ObvezenRojen_prm     := ReadString('PARAMETRI','OBVEZNI ROJSTNI PODATKI','1') = '1';
          if Recepcija_prm='KRKA_ZDR' then
            ObvezenTelefon_prm   := ReadString('PARAMETRI','OBVEZNI TELEFON','1') = '1'
          else
            ObvezenTelefon_prm   := ReadString('PARAMETRI','OBVEZNI TELEFON','0') = '1';
          BonusSistem_prm      := ReadString('PARAMETRI','BONUS SISTEM','0') = '1';
          BonusPopust_prm      := ReadInteger('PARAMETRI','BONUS POPUST_ID', 0);
          try
            BonusProcent_prm   := StrToFloat(ReadString('PARAMETRI','BONUS PROCENT','10'));
          except
          end;

          CRM_prm              := ReadString('PARAMETRI','CRM SISTEM','0') = '1';
          CRM_HIS_prm          := ReadString('PARAMETRI','CRM SAMO HIS','1') = '1';
          CRM_PopId_H_prm      := ReadInteger('PARAMETRI','CRM POPUST_ID - H', 0);
          CRM_PopId_Z_prm      := ReadInteger('PARAMETRI','CRM POPUST_ID - Z', 0);
          CRM_PopId_G_prm      := ReadInteger('PARAMETRI','CRM POPUST_ID - G', 0);

          CheckClanKluba_prm   := ReadString('PARAMETRI','OPOZORILO CLAN KLUBA','0') = '1';

          PrintObrazec_prm     := ReadString('PARAMETRI','PRINT OBRAZEC','0') = '1';
          if Recepcija_prm='UNIOR' then
            AliIzpisiObrazec_prm := ReadString('PARAMETRI','PRINT OBRAZEC POTRDI OB PRIJAVI','1') = '1'
          else
            AliIzpisiObrazec_prm := ReadString('PARAMETRI','PRINT OBRAZEC POTRDI OB PRIJAVI','0') = '1';

          Kiosk_prm            := ReadString('PARAMETRI','PRINT OBRAZEC - KIOSK','0') = '1';
   	      KioskZaslonUrl_prm   := ReadString('PARAMETRI','KIOSK ZASLON URL','https://web.ros.si/ora/r16s/kiosk/?zaslon=igor@debug=1');
          KioskZaslonIme_prm   := ReadString('PARAMETRI','KIOSK ZASLON IME','igor');
          Kiosk_Vzorec_prm     := ReadString('PARAMETRI','KIOSK VZOREC IME','GDPR_');
          Kiosk_Obrazec_prm    := ReadString('PARAMETRI','KIOSK OBRAZEC IME','OBRAZEC_PRIVOLITVE_');

          ObrazecWord_prm      := ReadString('PARAMETRI','PRINT OBRAZEC WORD','0') = '1';
          ImeObrazecWord_prm   := ReadString('PARAMETRI','IME OBRAZEC WORD','');
          GDPR_Obrazec_prm     := ReadString('PARAMETRI','IME GDPR OBRAZEC','');
          ImeObrazecD_prm      := ReadString('PARAMETRI','IME OBRAZEC - DOM','');  //Prijavni obrazec SLO-ANG
          ImeObrazecT_prm      := ReadString('PARAMETRI','IME OBRAZEC - TUJ','');  //Prijavni obrazec DE-ITL
          SlikaObrazecD_prm    := ReadString('PARAMETRI','SLIKA OBRAZEC - DOM','');  //Prijavni obrazec SLO-ANG
          SlikaObrazecT_prm    := ReadString('PARAMETRI','SLIKA OBRAZEC - TUJ','');  //Prijavni obrazec DE-ITL

          FormSpremembe_prm    := ReadString('PARAMETRI','FORM SPREMEMBE STORITEV','0') = '1';
          Soba_Gost_status_prm := ReadString('PARAMETRI','FORM SOBA - STATUS GOSTA','1') = '1';
          ShowRacuniSobe_prm   := ReadString('PARAMETRI','PRIKAZI RACUNI SOBE GASTRO','0') = '1';
          CheckRacuniSobe_prm  := ReadString('PARAMETRI','KONTROLA RACUNI SOBE GASTRO','0') = '1';
          CheckRacuniZDR_prm   := ReadString('PARAMETRI','KONTROLA RACUNI SOBE ZDR','0') = '1';
          GastPlacId_prm       := ReadInteger('PARAMETRI','GAST PLACILO PAKET', 0);
          SkrijHR_skup_prm     := ReadString('PARAMETRI','SKRIJ HOTEL RACUN SKUPINA','0') = '1';

          if Recepcija_prm='BLED_GHT' then
            BlokadaGis_prm       := ReadString('PARAMETRI','BLOKADA GIS','1') = '1'
          else
            BlokadaGis_prm       := ReadString('PARAMETRI','BLOKADA GIS','0') = '1';

          JezikovnaSkupina_prm := ReadString('PARAMETRI','JEZIKOVNA SKUPINA','0') = '1';
          if Recepcija_prm='BLED_GHT' then
            JS_Slo_prm           := ReadInteger('PARAMETRI','JEZIKOVNA SKUPINA SLO', 2)
          else
            JS_Slo_prm           := ReadInteger('PARAMETRI','JEZIKOVNA SKUPINA SLO', 0);
          JS_ruscina_prm       := ReadInteger('PARAMETRI','JEZIKOVNA SKUPINA RUSCINA', 0);
          TipPrograma_prm      := ReadString('PARAMETRI','TIP PROGRAMA','0') = '1';
          OmejitevTG_prm       := ReadString('PARAMETRI','OMEJITEV TIP GOSTA','');
          OmejitevTP_prm       := ReadString('PARAMETRI','OMEJITEV TIP PROGRAMA','');
          OmejitevPK_prm       := ReadString('PARAMETRI','OMEJITEV PRODAJNI KANAL','');
          OmejitevKK_prm       := ReadString('PARAMETRI','OMEJITEV KREDITNIH KARTIC','');
          OmejitevPlacil_prm   := ReadString('PARAMETRI','OMEJITEV PLACIL','');

          if Recepcija_prm = 'UNIOR' then
            Sort_Placil_ID_prm   := ReadString('PARAMETRI','SORT PLACIL ID','1') = '1'
          else
            Sort_Placil_ID_prm   := ReadString('PARAMETRI','SORT PLACIL ID','0') = '1';

          OmejitevPlacil_KK_prm:= ReadString('PARAMETRI','OMEJITEV PLACIL ZBIRNIK KK','');
          OmejitevPlacilBD_prm := ReadString('PARAMETRI','OMEJITEV PLACIL BLAGAJNISKI DNEVNIK','');
          OmejitevPlacilREZ_prm:= ReadString('PARAMETRI','REZERVACIJA OMEJITEV PLACIL','');
          if (OmejitevPlacilREZ_prm='') AND (OmejitevPlacil_prm<>'') then
            OmejitevPlacilREZ_prm := OmejitevPlacil_prm;

          OmejitevPlacilIztrzek_prm := ReadString('PARAMETRI','IZTRZEK OMEJITEV PLACIL','0') = '1';
          IztrzekTudiGotovina_prm := ReadString('PARAMETRI','IZTRZEK PRIKAZI GOTOVINO','1') = '1';
          TipProdKanal_prm     := ReadString('PARAMETRI','TIP PRODAJNEGA KANALA','0') = '1';
          OmejiTG_TP_PK_prm    := ReadString('PARAMETRI','OMEJI TG TP PK','0') = '1';
          if Recepcija_prm = 'BLED_GHT' then begin
            OmejiTabetaTG_TP_PK_prm := ReadString('PARAMETRI','OMEJI TIP_GOST_PROGRAM_KANAL','1') = '1';
            Omeji_TP_PK_prm         := ReadString('PARAMETRI','OMEJI TP PK','0') = '1';
          end
          else begin
            OmejiTabetaTG_TP_PK_prm := ReadString('PARAMETRI','OMEJI TIP_GOST_PROGRAM_KANAL','0') = '1';
            Omeji_TP_PK_prm         := ReadString('PARAMETRI','OMEJI TP PK','0') = '1';
          end;
          OmejiTG_Drz_prm      := ReadString('PARAMETRI','OMEJI TG DRZAVA','0') = '1';
          SrednjiTecaj_prm     := ReadInteger('PARAMETRI','SREDNJI TECAJ', 0);
          PlacilniTecaj_prm    := ReadInteger('PARAMETRI','PLACILNI TECAJ', 0);
          DvojniTecaj_prm      := ReadString('PARAMETRI','DVOJNI TECAJ','0') = '1';
          DeviznaPlacila_prm   := ReadString('PARAMETRI','DEVIZNA PLACILA','0') = '1';
          DDV_prm              := ReadString('PARAMETRI','DDV','0') = '1';
          PP_prm               := ReadString('PARAMETRI','PP','0') = '1';
          Kriterij_prm         := ReadString('PARAMETRI','ZDRUZITVENI KRITERIJI','0') = '1';
          KriterijPoObr_prm    := ReadString('PARAMETRI','ZDRUZITVENI KRITERIJI PO OBRATIH','0') = '1';
          PrenosSmKritStor_prm := ReadString('PARAMETRI','PRENOS SM KRITERIJI V STORITEV','1') = '1';
          if Recepcija_prm = 'ADRIA' then
            SM_PrvoStor_Krit_prm := ReadString('PARAMETRI','PRENOS SM KRITERIJI V STORITEV - 1 STOR 2 KRITERIJ','0') = '1'
          else
            SM_PrvoStor_Krit_prm := ReadString('PARAMETRI','PRENOS SM KRITERIJI V STORITEV - 1 STOR 2 KRITERIJ','1') = '1';

          PrikaziSM_stor_prm   := ReadString('PARAMETRI','PRIKAZI SM STORITVE','0') = '1';
          Mirovanje_prm        := ReadString('PARAMETRI','MIROVANJE','0') = '1';
          IzpisMirovanje_prm   := ReadString('PARAMETRI','IZPIS MIROVANJE','0') = '1';
          IzpisiPrazenRac_prm  := ReadString('PARAMETRI','IZPIS PRAZEN RACUN','0') = '1';
          SpremembaPlacila_prm := ReadString('PARAMETRI','SPREMEMBA PLACILA','1') = '1';
          F10_F11_prm          := ReadString('PARAMETRI','F10_F11','0') = '1';
          Rekreacija_prm       := ReadString('PARAMETRI','REKREACIJA','0') = '1';
          AnalitRacun_prm      := ReadString('PARAMETRI','ANALITICNI RACUN','0') = '1';
          RacunStor_PrijID_prm := ReadString('PARAMETRI','RACUN_STORITVE PRIJAVA_ID','1') = '1';
          SinhroOdhod_prm      := ReadString('PARAMETRI','SINHRONIZACIJA ODHODA VMESNI RACUN','0') = '1';
          ZnesPopustPrej_prm   := ReadString('PARAMETRI','ZNESKOVNI POPUST PREJ','0') = '1';
          ZnesPopustProcent_prm:= ReadString('PARAMETRI','ZNESKOVNI POPUST PROCENTUALNA DELITEV','0') = '1';
          ZnPop_Dni_gost_prm   := ReadString('PARAMETRI','ZNESKOVNI POPUST REZ GOST-NOCI','0') = '1';

          if Recepcija_prm = 'KRKA_ZDR' then
            OmejitevPopustProc_Znesek_prm := ReadString('PARAMETRI','OMEJITEV POPUSTA PROCENT IN ZNESEK','1') = '1'
          else
            OmejitevPopustProc_Znesek_prm := ReadString('PARAMETRI','OMEJITEV POPUSTA PROCENT IN ZNESEK','0') = '1';

          PaketPopustBiv_prm   := ReadString('PARAMETRI','DODATNE STOR PAKETA POPUST BIVANJE','1') = '1';

          TarifaNocitev_prm    := ReadInteger('PARAMETRI','TARIFA NOCITEV', 0);
          TarifaTakse_prm      := ReadInteger('PARAMETRI','TARIFA TAKSE', 0);

          CheckCNS_prm         := ReadInteger('PARAMETRI','CHECK CNS',0);
          rezUraOdCNS_prm      := StrToTime(ReadString('PARAMETRI','OD URE','08:00:00'));
          rezUraDoCNS_prm      := StrToTime(ReadString('PARAMETRI','DO URE','16:00:00'));

          BarvajPrisotnost_prm := ReadString('PARAMETRI','BARVAJ PRISOTNOST','1') = '1';
          BarvajKljuci_prm     := ReadString('PARAMETRI','BARVAJ PREDPRIPRAVO KLJUCEV','0') = '1'; 

          CheckPYTV_prm        := ReadInteger('PARAMETRI','CHECK PYTV',0);
          CheckPyTVsoba_prm    := ReadString('PARAMETRI','CHECK PYTV SOBA','0') = '1';
          PyTV_LG_prm          := ReadString('PARAMETRI','PYTV - LGTV','0') = '1';
          PyTV_SamoPrviGost_prm  := ReadString('PARAMETRI','PYTV - MiTV','0') = '1';
          PyTV_ChOutVsiGosti_prm := ReadString('PARAMETRI','PYTV CHECK OUT ZA VSE GOSTE','0') = '1';
          BlokadaPYTV_otrok_prm:= ReadInteger('PARAMETRI','BLOKADA PYTV OTROK',0);  {0-ni auto blokade; 1-vsi; 2-porno}
          PYTV_OtrokStar_prm   := ReadInteger('PARAMETRI','PYTV OTROK STAR', 18);
          BlokadaOtrokStr_prm  := ReadString('PARAMETRI','PYTV OTROK OZNAKA','B');
          BlokadaPornoStr_prm  := ReadString('PARAMETRI','PYTV PORNO OZNAKA','BP');
          NeBrisiPYTV_msg_prm  := ReadString('PARAMETRI','NE BRISI PAYTV','0') = '1';
          TitulaPYTV_IzGosta_prm:= ReadString('PARAMETRI','TITULA PAYTV IZ GOSTA','0') = '1';

          PYTVStatusSobe       := ReadString('PARAMETRI','PYTV STATUS SOBE - BUJENJE','0') = '1';
          BujenjePozor_prm     := ReadString('PARAMETRI','BUJENJE POZOR','0') = '1';

          CheckPTT_prm         := ReadInteger('PARAMETRI','CHECK PTT',0);

          ImePTTracunalnik_prm := ReadString('PARAMETRI','IME PTT RACUNALNIK','ZDRAVSTVO1');
          TekociObratPTT       := ReadInteger('PARAMETRI','TekociObrat', 1);
          SifraPTT_prm         := ReadInteger('PARAMETRI','SIFRA PTT', 1);
          ZnesekPTT_prm        := ReadString('ALCATEL','UPOSTEVAJ ZNESEK PTT','0') = '1';
          FaktorValutaPTT_prm  := ReadInteger('ALCATEL','FAKTOR VALUTA PTT', 0);
          Separator_prm        := ReadString('ALCATEL','SEPARATOR PTT','');

          LetnicaPTT_prm       := ReadString('ALCATEL','LETNICA PTT','YYYY');
          FilePripona_prm      := ReadString('ALCATEL','ALTDATA PRIPONA','');
          Pripona_prm          := ReadInteger('ALCATEL','PRIPONA', 0);
          FiksnaPripona_prm    := ReadInteger('ALCATEL','FIKSNA PRIPONA', 0);
          Kabina_1_prm         := ReadInteger('PARAMETRI','KABINA_1', 0);
          Kabina_2_prm         := ReadInteger('PARAMETRI','KABINA_2', 0);
          Kabina_3_prm         := ReadInteger('PARAMETRI','KABINA_3', 0);
          Kabina_4_prm         := ReadInteger('PARAMETRI','KABINA_4', 0);
          Kabina_5_prm         := ReadInteger('PARAMETRI','KABINA_5', 0);
          Kabina_6_prm         := ReadInteger('PARAMETRI','KABINA_6', 0);
          Kabina_7_prm         := ReadInteger('PARAMETRI','KABINA_7', 0);
          Kabina_8_prm         := ReadInteger('PARAMETRI','KABINA_8', 0);
          Kabina_1_N_prm       := ReadString('PARAMETRI','KABINA_1 NAZIV','');
          Kabina_2_N_prm       := ReadString('PARAMETRI','KABINA_2 NAZIV','');
          Kabina_3_N_prm       := ReadString('PARAMETRI','KABINA_3 NAZIV','');
          Kabina_4_N_prm       := ReadString('PARAMETRI','KABINA_4 NAZIV','');
          Kabina_5_N_prm       := ReadString('PARAMETRI','KABINA_5 NAZIV','');
          Kabina_6_N_prm       := ReadString('PARAMETRI','KABINA_6 NAZIV','');
          Kabina_7_N_prm       := ReadString('PARAMETRI','KABINA_7 NAZIV','');
          Kabina_8_N_prm       := ReadString('PARAMETRI','KABINA_8 NAZIV','');
          Hotel_PTT_prm        := ReadString('PARAMETRI','PROSTOR PTT HOTEL','0') = '1';
          VsiTelefoni_prm      := ReadString('PARAMETRI','VSI TELEFONI','0') = '1';
          BrisiAvtoDS_prm      := ReadString('PARAMETRI','BRISI AVTO DOD_STOR','0') = '1';
          BrisiDnevneDS_prm    := ReadString('PARAMETRI','BRISI DNEVNE DOD_STOR','1') = '1';

          if Recepcija_prm='BLED_GHT' then
            ObveznaOpombaDS_prm  := ReadString('PARAMETRI','OBVEZNI VPIS OPOMBE PROTIVPISA DOD_STOR','1') = '1'
          else
            ObveznaOpombaDS_prm  := ReadString('PARAMETRI','OBVEZNI VPIS OPOMBE PROTIVPISA DOD_STOR','0') = '1';


          tmp_prm := ReadString('PARAMETRI','SKRIJ CENO DOD_STOR RACUN','');
          if tmp_prm = '' then
            SkrijCenoDS_Racun_prm := Recepcija_prm = 'BLED_GHT'
          else
            SkrijCenoDS_Racun_prm := tmp_prm = '1';

          SkrijCenoGIS_Racun_prm := ReadString('PARAMETRI','SKRIJ CENO GIS_STOR RACUN','1') = '1';
          SkrijKolicGIS_Racun_prm:= ReadString('PARAMETRI','SKRIJ KOLICINO GIS_STOR RACUN','0') = '1';

          StornoHotelKredit_prm:= ReadString('PARAMETRI','PROTIVPIS HOTEL KREDIT','0') = '1';
          PlaciloPrenos_prm    := ReadInteger('PARAMETRI','SIFRA PLACILA PRENOS OBRATI', 99);
          PlacZZZS_prm         := ReadInteger('PARAMETRI','SIFRA PLACILA ZZZS', 0);
          KontrolaZZZS_prm     := ReadString('PARAMETRI','KONTROLA ZZZS','0') = '1';
          Napotnice_prm        := ReadString('PARAMETRI','NAPOTNICE','0') = '1';
          NapotniceMain_prm    := ReadString('PARAMETRI','NAPOTNICE MAIN','0') = '1';
          PozorGosti_prm       := ReadString('PARAMETRI','OBRACUN POZOR ODHODI','0') = '1';
          AnalitikaObr_prm     := ReadString('PARAMETRI','ANALITIKA OBRACUNA','1') = '1';
          AutoIzpisObrac_prm   := ReadString('PARAMETRI','IZPIS OBRACUNA','1') = '1';
          AvtomatskiObracun_prm      := ReadString('PARAMETRI','AVTOMATSKI OBRACUN','0') = '1';
          AvtomatskiObracunLogin_prm := ReadString('PARAMETRI','AVTOMATSKI OBRACUN LOGIN','0') = '1';
          SkrijSaldo_prm       := ReadString('PARAMETRI','OBRACUN SKRIJ SALDO','0') = '1';

          IzpisObracPdf_prm    := ReadString('PARAMETRI','IZPIS OBRACUNA PDF','0') = '1';
          FPotZaWord           := ReadString('PARAMETRI','POT ZA WORD',FPotZaWord);
          OsnovniPdfFile_prm   := ReadString('PARAMETRI','IME DATOTEKE PDF','.PDF');
          PDF_Tiskalnik_prm    := ReadString('PARAMETRI','PDF TISKALNIK', 'PDFCreator');
          EmailNaslov_Porocilo_prm    := ReadString('PARAMETRI','E_MAIL NASLOV OBRACUNA','');
          EmailPrejemnik_Porocilo_prm := ReadString('PARAMETRI','E_MAIL PREJEMNIK OBRACUNA','');
          EmailEncoding_prm := ReadString('PARAMETRI','E_MAIL KODIRANJE','UTF-8');
          Rezerv_posilj_dok_v2_prm    := ReadString('PARAMETRI','REZERVACIJE POSILJANJE DOKUMENTACIJE V2','0');
          Priprava_dokumentov_pogled_zavihkov_prm := ReadInteger('PARAMETRI','PRIPRAVA DOKUMENTOV VIDNOST ZAVIHKOV',0);
          Priprava_posiljanje_dokumentov_pogled_zavihkov_prm := ReadInteger('PARAMETRI','PRIPRAVA POSILJANJA DOKUMENTOV VIDNOST ZAVIHKOV',0);
          Email_poslji_bcc_na_mail_prm := ReadString('PARAMETRI','E_MAIL POSLJI BCC NA NASLOV','');
          Priprava_dokumentov_dovoli_urejanje_poslanih_prm := ReadString('PARAMETRI','PRIPRAVA DOKUMENTOV DOVOLI UREJANJE POSLANIH','0') = '1';
          Priprava_dokumentov_dovoli_posiljanje_starih_prm := ReadString('PARAMETRI','PRIPRAVA DOKUMENTOV DOVOLI POSILJANJE STARIH','0') = '1';
          Priprava_dokumentov_privzeta_js_za_OSTALO_prm := ReadInteger('PARAMETRI','PRIPRAVA DOKUMENTOV PRIVZETA JS ZA OSTALE DOKUMENTE',0);
          PotZaStareDokumente_prm := ReadString('PARAMETRI','POT ZA WORD ARHIV','');

          HTMLEditorUseEdgeBrowser_prm := ReadString('PARAMETRI','HTML EDITOR UPORABI EDGE BROWSER','0') = '1';

          SMTP_host_prm    := ReadString('PARAMETRI','SMTP HOST','');
          SMTP_user_prm    := ReadString('PARAMETRI','SMTP USER','');
          SMTP_pass_prm    := ReadString('PARAMETRI','SMTP PASS','');
          SMTP_SSL_VER_prm := ReadString('PARAMETRI','SMTP SSL VER','1');
          SMTP_port_prm    := ReadInteger('PARAMETRI','SMTP PORT',25);
          SMTP_UseSSL_prm   := ReadString('PARAMETRI','SMTP USE SSL','0') = '1';
          AUTHm_prm        := ReadInteger('PARAMETRI','SMTP AUTHM',2);

          SinhroInverti_prm    := ReadString('PARAMETRI','SINHRONIZACIJA ZASEDENOSTI','1') = '1';
          SinhroPhobs_prm      := ReadString('PARAMETRI','SINHRONIZACIJA ZASEDENOSTI PHOBS','0') = '1';
          SinhroSob_prm        := ReadString('PARAMETRI','SINHRONIZACIJA SOB','1') = '1';
          TT_racuni_prm        := ReadString('PARAMETRI','OBRACUN TT - RACUNI','0') = '1';
          ObracunTT_KnjG_prm   := ReadString('PARAMETRI','OBRACUN TT - KNJIGA GOSTOV','1') = '1';
          Kriterij_TT_prm      := ReadString('PARAMETRI','KRITERIJ ZA TT','0');
          PovezavaBiv_Dajatev_prm:= ReadString('PARAMETRI','POVEZAVA BIVANJE DAJATEV','0') = '1';
          if Recepcija_prm='BLED_GHT' then
            Proporc_Izravnava_prm:= ReadString('PARAMETRI','PROPORCIONALNA IZRAVNAVA','0') = '1'
          else
            Proporc_Izravnava_prm:= ReadString('PARAMETRI','PROPORCIONALNA IZRAVNAVA','0') = '1';
          PopustNaNocitev_prm  := ReadString('PARAMETRI','POPUST NA NOCITEV','0') = '1';
          Zneskovno_Proporc_Izravnava_prm:= ReadString('PARAMETRI','ZNESKOVNO PROPORCIONALNA IZRAVNAVA','0') = '1';

          Obrac_PoPlacilih_prm := ReadString('PARAMETRI','OBRACUN PO PLACILIH','1') = '1';
          PlacilaAnaliticno_prm:= ReadString('PARAMETRI','SIFRE PLACIL ANALITICNO','');
          if Recepcija_prm='BLED_GHT' then
            PlacilaFiskalna_prm:= ReadString('PARAMETRI','IZTRZEK SIFRE PLACIL FISKALNO','16,19')
          else
            PlacilaFiskalna_prm:= ReadString('PARAMETRI','IZTRZEK SIFRE PLACIL FISKALNO','');

          Obrac_PoKateg_prm    := ReadString('PARAMETRI','OBRACUN PO KATEGORIJAH','0') = '1';
          Obrac_StSob_prm      := ReadString('PARAMETRI','OBRACUN STEV SOB','1') = '1';
          BrisiNic_PS_prm      := ReadString('PARAMETRI','OBRACUN PS BRISI NIC','0') = '1';
          GastroNaziv_prm      := ReadString('PARAMETRI','GASTRO NAZIV','0') = '1';
          Recepc_Zdrav_prm     := ReadString('PARAMETRI','RECEPC_ZDRAVSTVO','X');
          SkrijPogCene_prm     := ReadString('PARAMETRI','SKRIJ POGODBENE CENE','0') = '1';
          SkrijAgPopust_prm    := ReadString('PARAMETRI','SKRIJ AGENCIJSKI POPUST','1') = '1';
          PopustDS_prm         := ReadString('PARAMETRI','POPUST DODATNE STORITVE','0') = '1';
          KontrolaTG_prm       := ReadString('PARAMETRI','KONTROLA TG ZA SKUPINO','0') = '1';
          SifraIzravnavaDDV_prm:= ReadInteger('PARAMETRI','SIFRA IZRAVNAVA DDV', 0);
          SifraPopravek_prm    := ReadInteger('PARAMETRI','SIFRA POPRAVEK', 0);
          SifraPopravekO_prm   := ReadInteger('PARAMETRI','SIFRA POPRAVEK OBROKI', 0);
          SifraPopravekT1_prm  := ReadInteger('PARAMETRI','SIFRA POPRAVEK DAJATEV1', 0);
          SifraPopravekT2_prm  := ReadInteger('PARAMETRI','SIFRA POPRAVEK DAJATEV2', 0);
          Auto_TT_prm          := ReadString('PARAMETRI','AUTO OBRACUN TAKSE','0') = '1';
          CheckVkljucenaTT_prm := ReadString('PARAMETRI','KONTROLA VKLJUCENA TAKSA','0') = '1';
          CheckVkljucenaTT_R_prm := ReadString('PARAMETRI','KONTROLA VKLJUCENA TAKSA RACUN','0') = '1';
          Def_VkljucTT_prm     := ReadInteger('PARAMETRI','PRIVZETO VKLJUCENA TAKSA',0);
          SifraTT_Vkljuc_prm   := ReadInteger('PARAMETRI','SIFRA TAKSA VKLJUCENA', 0);
          Auto_Agenc_prm       := ReadString('PARAMETRI','AUTO ODJAVA AGENCIJ','0') = '1';
          Prij_Dokument_prm    := ReadString('PARAMETRI','PRIJAVA DOKUMENT','0') = '1';
          PrikazPlacnik_prm    := ReadString('PARAMETRI','PRIKAZ PLACNIKA','1') = '1';
          Placilo_Voucher_prm  := ReadInteger('PARAMETRI','PLACILO VOUCHER', 0);
          SortDrzava_def_prm   := ReadInteger('PARAMETRI','SORT DRZAVA', 0);
          DrzavaPlusRegija_prm := ReadString('PARAMETRI','PRIKAZ DRZAVA + REGIJA', '0') = '1';
          OmejitevIskanja_prm  := ReadInteger('PARAMETRI','OMEJITEV ISKANJA', 0);
          OmejitevIskanjaR_prm := ReadInteger('PARAMETRI','OMEJITEV ISKANJA RACUN', 0);
          OmejitevDniNazaj_prm := ReadInteger('PARAMETRI','OMEJITEV PRIKAZA RACUNOU ZA DNI NAZAJ', 3);
          AutoSearch_prm       := ReadString('PARAMETRI','AUTO ISKANJE','1') = '1';
          TipiInvert_prm       := ReadInteger('PARAMETRI','TIPI IZ INVERTOV', 0);
          PrenosOpombeRez_prm  := ReadString('PARAMETRI','PRENOS OPOMBE REZ-PRIJ','0') = '1';
          PrenosOpombeRac_prm  := ReadString('PARAMETRI','PRENOS OPOMBE PRIJ-RAC','0') = '1';
          PrenosOpombePog_prm  := ReadString('PARAMETRI','PRENOS OPOMBE POG-REZ','0') = '1';
          KopiOpombeRec_G_prm  := ReadString('PARAMETRI','KOPIJA OPOMBE REC-GOS','0') = '1';
          KopiOpombeRec_Z_prm  := ReadString('PARAMETRI','KOPIJA OPOMBE REC-WEL','0') = '1';
          OpombaWellness_prm   := ReadString('PARAMETRI','PRIKAZ OPOMBE WELLNESS','0') = '1';
          NE_STRM1             := ReadInteger('PARAMETRI','NE STRM1', 0);
          NE_STRM2             := ReadInteger('PARAMETRI','NE STRM2', 0);

          ImePrijava_dat_prm   := ReadString('PARAMETRI','IME PRIJAVA_DAT','PRIJAVA.DAT');
          PotPrijava_dat_prm   := ReadString('PARAMETRI','POT PRIJAVA_DAT','c:\zveza\oddaja\');
          StrM_IzlociUNZ_prm   := ReadString('PARAMETRI','STRM IZLOCI UNZ','0');
          BrezUNZ_prm          := ReadString('PARAMETRI','STATUS BREZ PRIJAVE NA UNZ','Brez prijave na UNZ');
          CheckUNZ_termini_prm := ReadString('PARAMETRI','AUTO UNZ TERMINI','1') = '1';
          POLICIJA_TXT_prm     := ReadString('PARAMETRI','POLICIJA LOG FILE','POLICIJA.TXT');
          if Pos('\',POLICIJA_TXT_prm) = 0  then
            POLICIJA_TXT_prm := ExeFilePath+POLICIJA_TXT_prm;

          UNZ_PoObratih_prm    := ReadString('PARAMETRI','UNZ PO OBRATIH','0') = '1';
          AutoObracunUNZ_prm   := ReadString('PARAMETRI','AUTO UNZ PO OBRACUNU','0') = '1';
          UNZ_Excel_prm        := ReadString('PARAMETRI','UNZ V EXCEL','0') = '1';
          PolicijaWeb_prm      := ReadString('PARAMETRI','EGOST','0') = '1';
          eTurizem_prm         := ReadString('PARAMETRI','ETURIZEM','1') = '1';
          eTurizemObvezni_prm  := ReadString('PARAMETRI','ETURIZEM OBVEZNI PODATKI','1') = '1';
          eTurizemStopDolgoBivanje_prm := ReadString('PARAMETRI','ETURIZEM STOP DOLGO BIVANJE','1') = '1';
          eTurizemStopSpremembe_prm := ReadString('PARAMETRI','ETURIZEM STOP SPREMEMBE','1') = '1';
          eTurizemShowErr_prm  := ReadString('PARAMETRI','ETURIZEM POZOR NAPAKA','1') = '1';
          eTurizemInterval_prm := ReadInteger('PARAMETRI','ETURIZEM POZOR NAPAKA INTERVAL',600000);

          PrepovedDrzav_prm    := ReadString('PARAMETRI','PREPOVEDANE DRZAVE','509');
          NeznanaDrzav_prm    := ReadInteger('PARAMETRI','NEZNANA DRZAVA',509);


          AutoUpdateStatGost_prm := ReadString('PARAMETRI','AUTO OBDELAVA STATUS GOSTA','0') = '1';

          HotelMreza_prm       := ReadString('PARAMETRI','HOTEL MREZA','0') = '1';
          ChechSaldoHotel_prm  := ReadString('PARAMETRI','HOTEL KONTROLA SALDA','1') = '1';
          ObdelajZakupHotel_prm:= ReadString('PARAMETRI','OBDELAVA ZAKUPA HOTEL','0') = '1';

          ObdelajZakup_prm     := ReadString('PARAMETRI','OBDELAVA ZAKUPA PLAHTA','0') = '1';
          ObdelajZakupBrezChechTP_prm := ReadString('PARAMETRI','OBDELAVA ZAKUPA BREZ KONTROLE TIPA PROSTORA','0') = '1';
          if Recepcija_prm='BLED_GHT' then
            ObdelajZakupTipGosta_prm  := ReadString('PARAMETRI','OBDELAVA ZAKUPA TIP GOSTA','0') = '1'
          else
            ObdelajZakupTipGosta_prm  := ReadString('PARAMETRI','OBDELAVA ZAKUPA TIP GOSTA','0') = '1';
          ZakupChecked_prm     := ReadString('PARAMETRI','OBDELAVA ZAKUPA PLAHTA - CHECKED','0') = '1';
          StopPrebukiranZakup_prm := ReadString('PARAMETRI','STOP PREBUKIRANJE ZAKUPA','0') = '1';
          StopPrebukiranRez_prm := ReadInteger('PARAMETRI','STOP PREBUKIRANJE REZERVACIJ', 0);
          if Recepcija_prm='BLED_GHT' then
            ProsteKapaciteteObrat_prm := ReadString('PARAMETRI','OMEJITEV PREBUKIRANJA NA OBRAT','1') = '1'
          else
            ProsteKapaciteteObrat_prm := ReadString('PARAMETRI','OMEJITEV PREBUKIRANJA NA OBRAT','0') = '1';

          Prior_Prebukiran_prm := ReadString('PARAMETRI','PRIORITETE PREBUKIRANJA','0') = '1';
          Prior_PremestitevGosta_prm := ReadString('PARAMETRI','PRIORITETE PREMESTITEV GOSTA','0') = '1';
          Prior_PlacilaRezerv_prm := ReadString('PARAMETRI','PRIORITETE PLACILA NA REZERVACIJI','0') = '1';
          PlahtaOznakaTip_prm  := ReadInteger('PARAMETRI','PLAHTA PRIKAZ TIPA', 0);
          PlahtaMesecev_prm    := ReadInteger('PARAMETRI','PLAHTA STEVILO MESECEV', 1);
          PlahtaSort_prm       := ReadInteger('PARAMETRI','PLAHTA SORT', 1);
          PlahtaMreza_prm      := ReadString('PARAMETRI','PLAHTA MREZA','0') = '1';
          CrnaPlahta_prm       := ReadString('PARAMETRI','PLAHTA CRNA','0') = '1';
          MrezaRepaint_prm     := ReadString('PARAMETRI','PLAHTA REPAINT','0') = '1';
          Plahta_Main_prm      := ReadString('PARAMETRI','PLAHTA MAIN','1') = '1';
          Plahta_kred_prm      := ReadString('PARAMETRI','PLAHTA KREDITOR','0') = '1';
          Plahta_kred_Main_prm := ReadString('PARAMETRI','PLAHTA KREDITOR MAIN','0') = '1';
          PlahtaDirektRez_prm  := ReadString('PARAMETRI','PLAHTA DIREKTNA REZERVACIJA','1') = '1';
          PlahtaNavig_prm      := ReadString('PARAMETRI','PLAHTA GUMBI NAVIGACIJA','0') = '1';
          CheckPrebukiran_prm  := ReadString('PARAMETRI','PLAHTA KONTROLA PREBUKIRAN','0') = '1';
          PlahtaProdaja_prm    := ReadString('PARAMETRI','PLAHTA PRODAJA','0') = '1';
          PlahtaRowHeight      := ReadInteger('PARAMETRI','PLAHTA VISINA VRSTICE', 0);
          PlahtaColWidth       := ReadInteger('PARAMETRI','PLAHTA SIRINA KOLONE', 0);
          if PlahtaOznakaTip_prm > 0 then
            PlahtaCol_0_Width    := ReadInteger('PARAMETRI','PLAHTA SIRINA KOLONE 0', 95)
          else
            PlahtaCol_0_Width    := ReadInteger('PARAMETRI','PLAHTA SIRINA KOLONE 0', 64);

          if Recepcija_prm = 'KRKA_ZDR' then
            PlahtaNeuporabneManjsaVisina_prm := ReadString('PARAMETRI','PLAHTA ZMANJSANA VISINA ZA NEUPORNE SOBE','1') = '1'
          else
            PlahtaNeuporabneManjsaVisina_prm := ReadString('PARAMETRI','PLAHTA ZMANJSANA VISINA ZA NEUPORNE SOBE','0') = '1';

          PlahtaPosebProstori_prm := ReadString('PARAMETRI','PLAHTA POSEBNI PROSTORI','0') = '1';
          PlahtaPosebP_VsiObrati_prm := ReadString('PARAMETRI','PLAHTA POSEBNI PROSTORI - VSI OBRATI','1') = '1';
          PlahtaKapacitaVsehObr_prm := ReadString('PARAMETRI','PLAHTA KAPACITETE VSI OBRATI','0') = '1';
          Plahta1KapacitaVsehObr_prm := ReadString('PARAMETRI','PLAHTA 1 KAPACITETE VSI OBRATI','0') = '1';
          PlahtaVsehObr_OmejiStrM_prm := ReadString('PARAMETRI','PLAHTA VSI OBRATI OMEJITEV STR_MESTO_ID','');

          Plahta_ObracunskiDanes_prm := ReadString('PARAMETRI','PLAHTA REZERVCIJE VECJE OD OBRACUNSKI DANES','0') = '1';

          TG_Individual_prm    := ReadInteger('PARAMETRI','TG INDIVIDUALNI',1);
          TG_Skupina_prm       := ReadString('PARAMETRI','TG SKUPINA','2');
          NerazporejenoVseDni_prm := ReadString('PARAMETRI','PLAHTA NERAZPOREJENO VSE DNI','0') = '1';
          PlahtaShowNeociscena_prm:= ReadString('PARAMETRI','PLAHTA PRIKAZ NEOCISCENE','0') = '1';



          PonudbeInRezerv_prm  := ReadString('PARAMETRI','PONUDBE IN REZERVACIJE','0') = '1';
          CallC_prm            := ReadString('PARAMETRI','CALL CENTER','0') = '1';
          Call_C_Log_prm       := ReadString('PARAMETRI','CALL CENTER LOG','0') = '1';
          CallC_File_prm       := ReadString('PARAMETRI','CALL CENTER FILE NAME','');
          CallC_Pot_File_prm   := ReadString('PARAMETRI','CALL CENTER POT FILE NAME','');

          TP_najem_prm         := ReadInteger('PARAMETRI','TIP PROSTOR NAJEM', 0);
          ObracunNajem_prm     := ReadString('PARAMETRI','OBRACUN NAJEM','0') = '1';
          Kap_sob_prm          := ReadInteger('PARAMETRI','KAPACITETA SOB', 0);
          Kap_lez_prm          := ReadInteger('PARAMETRI','KAPACITETA LEZISC', 0);
          GibanjePromet_prm    := ReadString('PARAMETRI','GIBANJE ZASEDENOSTI PROMET','1') = '1';
          FormatDatum_prm      := ReadString('PARAMETRI','FORMAT DATUM','');

          if Recepcija_prm = 'UNIOR' then
            ZasedPoTP_DatTP_prm  := ReadString('PARAMETRI','ZASEDENOST DATUM TIP PROSTOR','0') = '1'
          else
            ZasedPoTP_DatTP_prm  := ReadString('PARAMETRI','ZASEDENOST DATUM TIP PROSTOR','1') = '1';

          Event_prm            := ReadString('PARAMETRI','OBDELAVA EVENTOV','0') = '1';
          DefTipProstorEvent_prm := ReadInteger('PARAMETRI','SIFRA TIP PROSTORA EVENTOV',0);
          DefStorEvent_prm     := ReadInteger('PARAMETRI','SIFRA BIVANJA EVENTOV',0);
          DefDajat1Event_prm   := ReadInteger('PARAMETRI','SIFRA TT EVENTOV',0);
          DefDajat2Event_prm   := ReadInteger('PARAMETRI','SIFRA ZAV EVENTOV',0);
          DefTGEvent_prm       := ReadInteger('PARAMETRI','SIFRA T_G EVENTOV',0);
          DefTPEvent_prm       := ReadInteger('PARAMETRI','SIFRA T_P EVENTOV',0);
          DefPKEvent_prm       := ReadInteger('PARAMETRI','SIFRA P_K EVENTOV',0);
          ZapisiDef_prm        := ReadString('PARAMETRI','ZAPISI PRIVZETO','0') = '1';
          DefaultPrikaziPosebni_prm := ReadString('PARAMETRI','PRIKAZI PRIVZETO EVENTOV','0') = '1';

          Ticketing_prm        := ReadString('PARAMETRI','TICKETING','0') = '1';
          TicketCenik_prm      := ReadInteger('PARAMETRI','TICKET CENIK SM',0);

          if Recepcija_prm = 'BLED_GHT' then begin
            Kuhinja_NOVO_prm := ReadString('PARAMETRI','KUHINJA NOVO','1') = '1';
            Kuhinja_VIEW_prm := ReadString('PARAMETRI','KUHINJA VIEW','1') = '1';
          end
          else begin
            Kuhinja_NOVO_prm := ReadString('PARAMETRI','KUHINJA NOVO','0') = '1';
            Kuhinja_VIEW_prm := ReadString('PARAMETRI','KUHINJA VIEW','0') = '1';
          end;


          ObrokiPrem_prm     := ReadString('PARAMETRI','KUHINJA NOVO OBROKI PREMESTITVE','0') = '1';

          if Recepcija_prm = 'ADRIA' then begin
            Kuhinja_KontrolaFirma_prm := ReadString('PARAMETRI','KUHINJA KONTROLA FIRMA','0') = '1';
            Kuhinja_opombe_prm  := ReadString('PARAMETRI','KUHINJA OPOMBE','1') = '1'
          end
          else begin
            Kuhinja_KontrolaFirma_prm := ReadString('PARAMETRI','KUHINJA KONTROLA FIRMA','1') = '1';
            Kuhinja_opombe_prm  := ReadString('PARAMETRI','KUHINJA OPOMBE','0') = '1'
          end;



          Status_otrok_prm     := ReadInteger('PARAMETRI','STATUS OTROK STAR', 3);
          Kuhinj_otrok_prm     := ReadInteger('PARAMETRI','KUHINJ OTROK STAR', 12);
          Kuhinj_obroki_prm    := ReadString('PARAMETRI','KUHINJA OBROKI','0') = '1';

          ObdelajDiete_prm     := ReadString('PARAMETRI','OBDELAVA DIETE','0') = '1';
          DieteSifrant_prm     := ReadString('PARAMETRI','SIFRANT DIET','0') = '1';
          NazivDiete_prm       := ReadString('PARAMETRI','NAZIV DIET','Dieta');
          ObdelajFlambe_prm    := ReadString('PARAMETRI','OBDELAVA FLAMBE','0') = '1';
          ObdelajFlambeRez_prm := ReadString('PARAMETRI','OBDELAVA FLAMBE REZ','0') = '1';
          NazivFlambe_prm      := ReadString('PARAMETRI','NAZIV FLAMBE','Flambe Foundi');

          if (Recepcija_prm='LARIX') or (Recepcija_prm='DELFIN') or (Recepcija_prm = 'KRKA_ZDR') then
            ObrokiPrikazZaNazaj_prm := ReadString('PARAMETRI','OBROKI PRIKAZ ZA NAZAJ','1') = '1'
          else
            ObrokiPrikazZaNazaj_prm := ReadString('PARAMETRI','OBROKI PRIKAZ ZA NAZAJ','0') = '1';

          KuhinjaDodatniObr_prm:= ReadString('PARAMETRI','KUHINJA DODATNI OBROKI','0') = '1';

          Storitev_KD_prm      := ReadInteger('PARAMETRI','KOSILO DODATNO', 100);
          Storitev_KS_prm      := ReadInteger('PARAMETRI','KOSILO STORNO', 101);
          Storitev_VD_prm      := ReadInteger('PARAMETRI','VECERJA DODATNO', 102);
          Storitev_VS_prm      := ReadInteger('PARAMETRI','VECERJA STORNO', 103);
          Storitev_ZD_prm      := ReadInteger('PARAMETRI','ZAJTRK DODATNO', 0);
          Storitev_ZS_prm      := ReadInteger('PARAMETRI','ZAJTRK STORNO', 0);

          Racun_IT_prm         := ReadString('PARAMETRI','OBLIKA RACUNA IT','0') = '1';

          TopMargin_prm        := ReadInteger('PARAMETRI','TOP MARGIN RACUN', 0);
          LeftMargin_prm       := ReadInteger('PARAMETRI','LEFT MARGIN RACUN', 0);
          BottomMargin_prm     := ReadInteger('PARAMETRI','BOTTOM MARGIN RACUN', 0);

          OpisGlava_prm        := ReadString('PARAMETRI','OPIS GLAVE RACUN','0') = '1';

          OpisGlava_1_prm      := ReadString('PARAMETRI','OPIS GLAVE 1','');
          OpisGlava_2_prm      := ReadString('PARAMETRI','OPIS GLAVE 2','');
          OpisGlava_3_prm      := ReadString('PARAMETRI','OPIS GLAVE 3','');
          OpisGlava_4_prm      := ReadString('PARAMETRI','OPIS GLAVE 4','');

          TRR_prm              := ReadString('PARAMETRI','GLAVA RACUNA TRR','');
          IDST_prm             := ReadString('PARAMETRI','GLAVA RACUNA IDST','');
          EMAIL_prm            := ReadString('PARAMETRI','GLAVA RACUNA EMAIL','');

          TopMarginDepo_prm    := ReadInteger('PARAMETRI','TOP MARGIN DEPO', 40);
          LeftMarginDepo_prm   := ReadInteger('PARAMETRI','LEFT MARGIN DEPO', 40);
          RightMarginDepo_prm  := ReadInteger('PARAMETRI','RIGHT MARGIN DEPO', 35);
          BottomMarginDepo_prm := ReadInteger('PARAMETRI','BOTTOM MARGIN DEPO', 10);


          GSlikaZaGlavo        := ReadString('PARAMETRI','SlikaZaGlavo','');
          GSlikaZaRacun        := ReadString('PARAMETRI','SlikaZaRacun','');
          GSlikaZaRacun2       := ReadString('PARAMETRI','SlikaZaRacun 2','');
          GSlikaRacTop         := ReadInteger('PARAMETRI','SlikaRacTop',1);
          GSlikaRacLevo        := ReadInteger('PARAMETRI','SlikaRacLevo',100);
          GSlikaRacWidth       := ReadInteger('PARAMETRI','SlikaRacSirina',794);
          GSlikaRacHeight      := ReadInteger('PARAMETRI','SlikaRacVisina',210);
          GSlikaRacTop2        := ReadInteger('PARAMETRI','SlikaRacTop 2',913);
          GSlikaRacLevo2       := ReadInteger('PARAMETRI','SlikaRacLevo 2',0);
          GSlikaRacWidth2      := ReadInteger('PARAMETRI','SlikaRacSirina 2',794);
          GSlikaRacHeight2     := ReadInteger('PARAMETRI','SlikaRacVisina 2',210);

          GSlikaRacTop_upn     := ReadInteger('PARAMETRI','SlikaRacTop upn',0);
          GSlikaRacLevo_upn    := ReadInteger('PARAMETRI','SlikaRacLevo upn',0);

          TT_klavzula_prm      := ReadString('PARAMETRI','TAKSA KLAVZULA','');

          Extrafoot_prm        := ReadString('PARAMETRI','Extrafoot','0') = '1';
          foot1_prm            := ReadString('PARAMETRI','foot1','');
          foot2_prm            := ReadString('PARAMETRI','foot2','');
          foot3_prm            := ReadString('PARAMETRI','foot3','');
          foot4_prm            := ReadString('PARAMETRI','foot4','');
          foot5_prm            := ReadString('PARAMETRI','foot5','');
          foot6_prm            := ReadString('PARAMETRI','foot6','');
          foot7_prm            := ReadString('PARAMETRI','foot7','');
          foot8_prm            := ReadString('PARAMETRI','foot8','');
          AlignmentFoot_prm    := ReadInteger('PARAMETRI','PoravnavaFoot',0);
          VisinaFoot_prm       := ReadInteger('PARAMETRI','VisinaFoot',0);
          FontSizeFoot_prm     := ReadInteger('PARAMETRI','FontSizeFoot',8);
          FontSizeMaliFoot_prm := ReadInteger('PARAMETRI','FontSizeMaliFoot',6);
          FontNameFoot_prm     := ReadString('PARAMETRI','FontNameFoot','Arial Narrow CE');

          FaktorQR_prm         := ReadInteger('PARAMETRI','QRKODA FAKTOR',1);

          Poloznica_prm        := ReadString('PARAMETRI','IZPIS POLOZNIC','0') = '1';
          PoloznicaObroki_prm  := ReadString('PARAMETRI','POLOZNICA NA OBROKE','0') = '1';
          Poloznica_Firma_prm  := ReadString('PARAMETRI','POLOZNICA FIRMA NAZIV','');
          Poloznica_Naslov_prm := ReadString('PARAMETRI','POLOZNICA FIRMA NASLOV','');
          Poloznica_Kraj_prm   := ReadString('PARAMETRI','POLOZNICA FIRMA KRAJ','');
          Poloznica_Racun_prm  := ReadString('PARAMETRI','POLOZNICA FIRMA RACUN','');

          Poloznica_upn_prm    := ReadString('PARAMETRI','POLOZNICA UPN','0') = '1';
          PreviewPoloznica_prm := ReadString('PARAMETRI','PREDOGLED POLOZNIC','0') = '1';
          Poloznica_Font_size  := ReadInteger('PARAMETRI','POLOZNICA FONT SIZE',10);
          Poloznica_left       := ReadInteger('PARAMETRI','POLOZNICA LEFT',10);
          Poloznica_top        := ReadInteger('PARAMETRI','POLOZNICA TOP',10);
          Poloznica_UPN_Height := ReadInteger('PARAMETRI','POLOZNICA UNP VISINA',384);
          PoloznicaZN_left     := ReadInteger('PARAMETRI','POLOZNICA ZN LEFT',0);
          PoloznicaVP_left     := ReadInteger('PARAMETRI','POLOZNICA VP LEFT',0);
          PoloznicaT1_left     := ReadInteger('PARAMETRI','POLOZNICA T1 LEFT',0);
          PoloznicaT2_left     := ReadInteger('PARAMETRI','POLOZNICA T2 LEFT',0);
          PoloznicaT3_left     := ReadInteger('PARAMETRI','POLOZNICA T3 LEFT',0);
          PoloznicaT4_left     := ReadInteger('PARAMETRI','POLOZNICA T4 LEFT',0);
          PoloznicaRF_left     := ReadInteger('PARAMETRI','POLOZNICA RF LEFT',0);
          PoloznicaSK_left     := ReadInteger('PARAMETRI','POLOZNICA SK LEFT',0);

          Frm_H_prm            := ReadInteger('PARAMETRI','Frm_H', 720);
          Frm_W_prm            := ReadInteger('PARAMETRI','Frm_W', 1024);
          Frm_L_prm            := ReadInteger('PARAMETRI','Frm_L', 2);
          Frm_T_prm            := ReadInteger('PARAMETRI','Frm_T', 0);
          Cel_H_prm            := ReadInteger('PARAMETRI','Cel_H', 26);
          Cel_W_prm            := ReadInteger('PARAMETRI','Cel_W', 58);
          Cel_Max_prm          := ReadInteger('PARAMETRI','Cel_Max', 12);
          Cel_FontSize_prm     := ReadInteger('PARAMETRI','Cel_FONT_SIZE', 8);
          CelM_FontSize_prm    := ReadInteger('PARAMETRI','Cel_M_FONT_SIZE', 6);
          TimerH_prm           := ReadInteger('PARAMETRI','TIMER HOTEL', 0);
          TimerP_prm           := ReadInteger('PARAMETRI','TIMER PLAHTA', 0);

          IzpisKart_prm        := ReadString('PARAMETRI','IZPIS KARTE','0') = '1';
          IzpisKartPotr_prm    := ReadString('PARAMETRI','IZPIS KARTE POTRDILO','0') = '1';
          IzpisWLAN_Potr_prm   := ReadString('PARAMETRI','IZPIS WLAN POTRDILO','0') = '1';
          NaslovPotrdila_prm   := ReadString('PARAMETRI','NASLOV WLAN POTRDILO','');
          OpisPotrdila_prm     := ReadString('PARAMETRI','OPIS WLAN POTRDILO','');
          TekstPotrdila_prm    := ReadString('PARAMETRI','TEKST WLAN POTRDILO','');
          TekstPotrdila2_prm   := ReadString('PARAMETRI','TEKST WLAN POTRDILO2','');
          TekstPotrdila3_prm   := ReadString('PARAMETRI','TEKST WLAN POTRDILO3','');
// Igor 30.05. >>
          WLAN_Alternet_prm    := ReadString('PARAMETRI','WLAN POTRDILO ALTERNET','0') = '1';
// Igor 30.05. <<
          WLAN_DLL_prm         := ReadString('PARAMETRI','WLAN POTRDILO DLL','0') = '1';
          WLAN_ServisLoc_prm   := ReadString('PARAMETRI','WLAN SERVIS LOC','');
          WLAN_ServisGeslo_prm := ReadString('PARAMETRI','WLAN SERVIS GESLO','');
          WLAN_HotSpot_prm     := ReadString('PARAMETRI','WLAN HOT SPOT','0') = '1';
          HotSpotTiskalnik_prm := ReadString('PARAMETRI','HOT SPOT TISKALNIK', 'Datamax Allegro');
          HotSpotSeparator_prm := ReadString('PARAMETRI','HOT SPOT SEPARATOR', '_');


          PotKarte_prm         := ReadString('PARAMETRI','POT KARTE','');
          Tiskalnik_Za_Racune  := ReadString('PARAMETRI','TISKALNIK ZA RACUNE','');
          CPTiskalnik_Za_RAcune:= ReadInteger('PARAMETRI','KODNA STRAN', 0);
          EscR                 := ReadString('PARAMETRI','ESCAPE CODE','1-1-1');

          Tiskalnik_Za_LR      := ReadString('PARAMETRI','Tiskalnik za lep raèun','');
          CPTiskalnik_Za_LR    := ReadInteger('PARAMETRI','Kodna stran za lep raèun',0);
          EscLR                := ReadString('Escape kode','Tiskalnik za lepe raèune','');

          Fiskal_prm           := ReadString('PARAMETRI','FISKALIZACIJA','0') = '1';
          Fiskal_OnLine_prm    := ReadString('PARAMETRI','FISKALIZACIJA ONLINE','0') = '1';
          FiskalFP550_prm      := ReadString('PARAMETRI','FISKALIZACIJA FP550','0') = '1';

          Napitnina_prm := false;

          FiskalDLL_prm := false;
          FiskalSI_prm := false;
          if ReadString('PARAMETRI','FISKALIZACIJA SI','0') = '1' then begin
            FiskalDLL_prm := true;
            FiskalSI_prm := true;
          end
          else if ReadString('PARAMETRI','FISKALIZACIJA CRO','0') = '1' then begin
            FiskalDLL_prm := true;
            FiskalSI_prm := false;

            Napitnina_prm := true;
          end;
          FiskalPOS_ID_prm     := ReadInteger('PARAMETRI','F_POS_ID',0);
          Fiskal_PoslP_ID_prm  := ReadInteger('PARAMETRI','F_POSLOVNI_PROSTOR_ID',0);

          Fiskal_StevilcenjeDOB_prm := ReadString('PARAMETRI','FISKALNO ŠTEVILÈIM DOBAVNICE','1') = '0';
          // 1 - FISKALNO ŠTEVILÈIM DOBAVNICE --> dobavnice se številèijo enako kot raèuni RACUN_DOKUMENT_AI.VRSTA=0  --> Fiskal_StevilcenjeDOB_prm = false
          // 0 - FISKALNO ŠTEVILÈIM DOBAVNICE --> dobavnice se številèijo loèeno od raèunov RACUN_DOKUMENT_AI.VRSTA=2 --> Fiskal_StevilcenjeDOB_prm = true
          Fiskal_StevilcenjeDOB_prm := true;

          if Fiskal_prm then begin
            ErrorHalt_prm        := ReadString('PARAMETRI','FISKALIZACIJA ERROR HALT PROGRAM','0') = '1';
            ErrorHaltCenik_prm   := ReadString('PARAMETRI','FISKALIZACIJA ERROR CENIK HALT PROGRAM','0') = '1';
          end
          else begin
            ErrorHalt_prm        := ReadString('PARAMETRI','FISKALIZACIJA ERROR HALT PROGRAM','0') = '1';
            ErrorHaltCenik_prm   := ReadString('PARAMETRI','FISKALIZACIJA ERROR CENIK HALT PROGRAM','0') = '1';
          end;

          FiskalShowLista_prm  := ReadString('PARAMETRI','FISKALIZACIJA POZOR NEPRENESENIH RACUNOV','1') = '1';
          FiskalQrKoda_prm     := ReadString('PARAMETRI','TISKAM QRKODO','1') = '1';
          if FiskalSI_prm then
            F_CROQRKODA        := false
          else
            F_CROQRKODA        := ReadString('PARAMETRI','TISKAM CRO QRKODO','1') = '1';

          F_LINK1              := ReadString('PARAMETRI', 'LINK', 'NEZNANO');
          F_LINK2              := ReadString('PARAMETRI', 'LINK1', 'NEZNANO');

          F_POT_DLL            := ReadString('PARAMETRI','POT DO RFISK','');

          TB_prm               := ReadString('PARAMETRI','TURISTICNI BONI','0') = '1';
          PlaciloTB_prm        := ReadInteger('PARAMETRI','PLACILO TURISTICNI BONI', 0);
          PlaciloTB21_prm      := ReadInteger('PARAMETRI','PLACILO TURISTICNI BONI 2021', 0);


          BlokadaMinus_prm     := ReadString('PARAMETRI','BLOKADA MINUS KNJIZB','0') = '1';
          RacunDobropis_prm    := ReadString('PARAMETRI','MINUS ZNESKA RACUNA JE DOBROPIS','0') = '1';

          if FiskalDLL_prm AND FiskalSI_prm then begin
            BlokadaMinusVrRac_prm := ReadString('PARAMETRI','BLOKADA MINUS ZNESKA RACUNA','1') = '1';
            DnevniStorno_prm     := ReadString('PARAMETRI','DNEVNI STORNO PROTIKNJIZBA RACUNA','1') = '1';
            DnevniStornoIzpis_prm:= ReadString('PARAMETRI','DNEVNI STORNO IZPISI STORNO RACUN','1') = '1';
            DnevniStornoOpomba_prm:= ReadString('PARAMETRI','DNEVNI STORNO ZAHTEVANA OPOMBA','1') = '1';
          end
          else begin
            BlokadaMinusVrRac_prm := ReadString('PARAMETRI','BLOKADA MINUS ZNESKA RACUNA','0') = '1';
            DnevniStorno_prm     := ReadString('PARAMETRI','DNEVNI STORNO PROTIKNJIZBA RACUNA','0') = '1';
            DnevniStornoIzpis_prm:= ReadString('PARAMETRI','DNEVNI STORNO IZPISI STORNO RACUN','0') = '1';
            DnevniStornoOpomba_prm:= ReadString('PARAMETRI','DNEVNI STORNO ZAHTEVANA OPOMBA','0') = '1';
          end;

          if Recepcija_prm = 'BLED_GHT' then
            StornoZakljuceneFakture_prm := ReadString('PARAMETRI','STORNO ZAKLJUCENEGA RACUNA - FAKTURA','1') = '1'
          else
            StornoZakljuceneFakture_prm := ReadString('PARAMETRI','STORNO ZAKLJUCENEGA RACUNA - FAKTURA','0') = '1';

          if not TryStrToDate(ReadString('PARAMETRI','FISKALIZACIJA DATUM',''), FiskalDatum_prm) then
            FiskalDatum_prm := 0; //  VarToDateTime(ReadInteger('PARAMETRI','FISKALIZACIJA DATUM',0));

//          try
//            FiskalDatum_prm    := StrToDate(ReadString('PARAMETRI','FISKALIZACIJA DATUM','0'));
//          except
//            FiskalDatum_prm    := 0;
//          end;


          CommitAfter_prm      := ReadString('PARAMETRI','COMMIT AFTER','0') = '1';
          Transaction_prm      := ReadString('PARAMETRI','TRANSACTION','0') = '1';
          TransactionSelitev_prm:= ReadString('PARAMETRI','TRANSACTION SELITEV','1') = '1';
          SqlHint_prm          := ReadString('PARAMETRI','SQL HINT SOB','0') = '1';
          Oracle10_prm         := ReadString('PARAMETRI','ORACLE 10','1') = '1';

          StopDelete_prm       := ReadString('PARAMETRI','CENIK STOP DELETE','1') = '1';
          StopMinusCena_prm    := ReadString('PARAMETRI','CENIK STOP MINUS CENA','1') = '1';

          ModelSAP_prm         := ReadString('PARAMETRI','ModelSAP','0') = '1';

          P_od_prm             := ReadInteger('PARAMETRI','OD SOBE', 0);
          P_do_prm             := ReadInteger('PARAMETRI','DO SOBE', 999999);

          TipStrM_prm          := ReadString('PARAMETRI','IZLOCI TIP STRM','99');
          OmejiStrM_prm        := ReadString('PARAMETRI','OMEJITEV STR_MESTO_ID','');
          TrgBlago_prm         := ReadString('PARAMETRI','TRGOVSKO BLAGO','');

          ProvizijaMenj_prm := 0;
          try
            ProvizijaMenj_prm := StrToFloat(ReadString('PARAMETRI','PROVIZIJA MENJALNICE','0'));
          except
          end;

          AppTitle_prm         := ReadString('PARAMETRI','PROGRAM TITLE','');
          AppIcon_prm          := ReadString('PARAMETRI','PROGRAM ICON','');

          PdoxUsrs_prm         := ReadString('PARAMETRI','POT PDOXUSRS','');


          Prevedi_prm          := ReadString('PARAMETRI','PREVEDI FORME','0') = '1';
          PrevediAll_prm       := ReadString('PARAMETRI','PREVEDI KOMPONENTE','0') = '1';

          IskalniNiz           := ReadString('PARAMETRI','SQL NIZ','');


          PrintCPT_prm         := ReadString('PARAMETRI','PRINT_CPT','0') = '1';
          UpostevajVLT_CPT_prm := ReadString('PARAMETRI','UPOSTEVAJ TUJO VALUTO','0') = '1';
          SestaviText_CPT_prm  := ReadString('PARAMETRI','SESTAVI TEKST','1') = '1';
          CPT_Valuta_prm       := ReadString('PARAMETRI','CPT_VALUTA','EUR');
          CPT_string_prm       := ReadString('PARAMETRI','CPT_STRING','Znesek raèuna po centralnem paritetnem teèaju');
          try
            CPT_tecaj_prm := StrToFloat(ReadString('PARAMETRI','CPT_TECAJ','239,640'));
          except
            CPT_tecaj_prm       := 239.640;
          end;

          if Prevedi_prm then
            VodilnaValuta_prm    := ReadInteger('PARAMETRI','VODILNA VALUTA', 978)
          else
            VodilnaValuta_prm    := ReadInteger('PARAMETRI','VODILNA VALUTA', 978);
          TekocaValuta         := VodilnaValuta_prm;

          BlokadaMejUre_prm    := ReadInteger('PARAMETRI','BLOKADA URE OBRACUNA', 0);

          SIT_str              := ReadString('PARAMETRI','OZNAKA VALUTE','EUR');
          SifraPrenosEuro_prm  := ReadInteger('PARAMETRI','SIFRA PRENOS EURO', 0);


          EuroAktiven_prm      := ReadBool('PARAMETRI','EuroAktiven',true);
          PrenosEuro_prm       := ReadBool('PARAMETRI','PrenosEuro',false);
//          try
//            EuroDatum_prm      := StrToDate(ReadString('PARAMETRI','EuroDatum',EncodeDate(2007, 01, 01)));
//          except
            EuroDatum_prm      := EncodeDate(2007, 01, 01); // StrToDate('01.01.2007');  // Ne sme biti kot string zaradi sistemskega formata ZL - 10.04.25
//          end;

//          HIT_Tocka_prm        := ReadString('PARAMETRI','OBDELAJ HIT TOCKE','0') = '1';
          SifraHIT_Tocke_prm   := ReadInteger('PARAMETRI','SIFRA HIT TOCKE', 0);
          OpisHIT_Tock_prm     := ReadString('PARAMETRI','OPIS HIT TOCKE','Število porabljenih toèk');
          Bally_prm            := ReadString('PARAMETRI','BALLY','0') = '1';
          BallyLokacija_prm    := ReadString('PARAMETRI','BALLY LOKACIJA','AHREC');
          BallyGameCode_prm    := ReadString('PARAMETRI','BALLY GAME CODE','HIS');
          Bally_MinusTocke_prm := ReadString('PARAMETRI','BALLY NEGATIVNE TOCKE','1') = '1';
          BallyShowStanje_prm  := ReadString('PARAMETRI','BALLY PRIKAZI TOCKE','0') = '1';
          BallyOhraniPlacnika_prm := ReadString('PARAMETRI','BALLY OHRANI PLACNIKA','0') = '1';
          BallyGost_id_Check_prm := ReadString('PARAMETRI','BALLY AVTOMATICNA IZBIRA PLACNIKA','0') = '1';
          BallyBarkodaRac_prm  := ReadString('PARAMETRI','BALLY BARKODA RACUN','0') = '1';
          BallyIzpisPlacKK_prm  := ReadString('PARAMETRI','BALLY PRIKAZI PLACILA S KK','1') = '1';
          BallyIzpisNoveT_prm  := ReadString('PARAMETRI','BALLY PRIKAZI NABIRANJE TOCK','1') = '1';

          BallyIzpisPriloge_prm:= ReadString('PARAMETRI','BALLY LOCENI IZPIS PRILOGE','0') = '1';

          Bally_KK_ok_prm      := ReadString('PARAMETRI','BALLY - KLUBSKA KARTICA','1') = '1';
          Bally_BU_ok_prm      := ReadString('PARAMETRI','BALLY - BON UGODNOST','1') = '1';
          Bally_PP_ok_prm      := ReadString('PARAMETRI','BALLY - PRIVILEGE POPUSTI','1') = '1';
          Bally_NT_ok_prm      := ReadString('PARAMETRI','BALLY - NABIRANJE TOCK','1') = '1';


          SAVA_Tocka_prm       := ReadString('PARAMETRI','OBDELAJ SAVA TOCKE','0') = '1';
          StanjeCRM_racun_prm  := ReadString('PARAMETRI','CRM STANJE Z RACUNA','1') = '1';

          BlokadaPetSob_prm    := ReadString('PARAMETRI','CRM BLOKADA PET SOB','0') = '1';
          BlokadaEnaNocitev_prm:= ReadString('PARAMETRI','CRM BLOKADA ENA NOCITEV','0') = '1';
          BlokadaHB_prm        := ReadString('PARAMETRI','CRM BLOKADA HB','1') = '1';

          KoristiCRM_id_prm    := ReadInteger('PARAMETRI','SIFRA VALUTE KORISTI CRM', 0);
          PopustCRM_id_prm     := ReadInteger('PARAMETRI','SIFRA POPUST KORISTI CRM', 0);

          PrenosCRM_S_id_prm   := ReadInteger('PARAMETRI','SIFRA STOR PRENOS CRM', 0);

          PrenosCRM_odbitek_id_prm := ReadInteger('PARAMETRI','SIFRA STOR ODBITEK CRM', 0);
          if PrenosCRM_odbitek_id_prm = 0 then
            PrenosCRM_odbitek_id_prm := PrenosCRM_S_id_prm;

          PrenosCRM_odbitek_prm    := ReadInteger('PARAMETRI','PRENOS CRM VREDNOST ODBITKA', 0);

          FizicnaKartCRM_S_id_prm     := ReadInteger('PARAMETRI','SIFRA STOR FIZICNA KARTICA CRM', 0);
          FizicnaKartCRM_odbitek_prm  := ReadFloat('PARAMETRI','FIZICNA KARTICA CRM VREDNOST ODBITKA', PrenosCRM_odbitek_prm);


          AutoCRM_opombe_prm   := ReadString('PARAMETRI','AUTO CRM OPOMBE','0') = '1';
          Rec_sort_prm         := ReadString('PARAMETRI','SORT RECEPCIJA','ID');
          C_in_sort_prm        := ReadString('PARAMETRI','SORT CHECK IN','ID');
          C_out_sort_prm       := ReadString('PARAMETRI','SORT CHECK OUT','ID');
          Sobar_sort_prm       := ReadString('PARAMETRI','SORT SOBARICA','ID');
          PristopnicaIni_prm   := ReadString('PARAMETRI','PRISTOPNICA INI','CRM.ini');

          CRMpristopnicaDLL_prm:= ReadString('PARAMETRI','PRISTOPNICA DLL','0') = '1';

          User_GAST            := ReadString('PARAMETRI','USER GAST','GAST0');

          EmailZadeva_prm  := ReadString('PARAMETRI','E_MAIL ZADEVA','Potrdite rezervacije');
          EmailTelo1_prm   := ReadString('PARAMETRI','E_MAIL TELO1','Spoštovani');
          EmailTelo2_prm   := ReadString('PARAMETRI','E_MAIL TELO2','Potrdite rezervacije');
          EmailTelo3_prm   := ReadString('PARAMETRI','E_MAIL TELO3','Lep pozdrav');

          EmailObvestiloZadeva_prm := ReadString('PARAMETRI','E_MAIL OBVESTILO ZADEVA','Zadeva');
          EmailObvestiloTelo_prm   := ReadString('PARAMETRI','E_MAIL OBVESTILO TELO','Telo');

          KronProjektID_prm := ReadInteger('PARAMETRI','KRONOLOGIJA PROJEKT ID', 61);

          Racun_Ozek_prm       := ReadString('PARAMETRI','OZEK RACUN','0') = '1';
          ImeOzekTiskalnik_prm := ReadString('PARAMETRI','OZEK RACUN IME TISKALNIKA','');
          Odrezi_prm           := ReadString('PARAMETRI','OZEK RACUN ODREZI','27-100-4-29-86-1');
          Bold_Start_prm       := ReadString('PARAMETRI','OZEK RACUN BOLD START','27-33-8');
          Bold_End_prm         := ReadString('PARAMETRI','OZEK RACUN BOLD END','27-33-0');
          Wide_Start_prm       := ReadString('PARAMETRI','OZEK RACUN WIDE START','27-33-32');
          Wide_End_prm         := ReadString('PARAMETRI','OZEK RACUN WIDE END','27-33-0');
          Italic_Start_prm     := ReadString('PARAMETRI','OZEK RACUN ITALIC START','');
          Italic_End_prm       := ReadString('PARAMETRI','OZEK RACUN ITALIC END','');
          Escape_code_prm      := ReadString('PARAMETRI','OZEK RACUN ESCAPE CODE','27-64-27-99-48-2-27-33-0');
          Kodna_Tabela_prm     := ReadInteger('PARAMETRI','OZEK RACUN KODNA TABELA', 0);
          QRKODA_ESC_prm       := ReadString('PARAMETRI','OZEK RACUN QRKODA ESC','1') = '1';

          Facility             := ReadString('PARAMETRI','FACILITY','0') = '1';
          Razsirjen_ReservationId_prm := ReadString('PARAMETRI','RAZSIRJEN RESERVATIONID','0') = '1';
          FacilityPrenosOpomb_prm := ReadString('PARAMETRI','FACILITY OPOMBE','0') = '1';
          FacilityBlokirane_prm := ReadString('PARAMETRI','FACILITY BLOKIRANE SOBE','0') = '1';
          FacilitySkrijNaziv_prm := ReadString('PARAMETRI','FACILITY SKRIJ NAZIV','1') = '1';

          defURL               := ReadString('PARAMETRI','defURL','http://web.ros.si/MS/R16S/ros/SvcROS.svc');
          if defURL.ToLower.Contains('https') then
             WSToken:=True;

          svcURL_rez_prm       := ReadString('PARAMETRI','svcURL REZERVACIJA','');

          Dragon_prm           := ReadString('PARAMETRI','DRAGON','0') = '1';
          Dragon_org_prm       := ReadInteger('PARAMETRI','DRAGON ORGANIZATION', 90);
          Dragon_svc_prm       := ReadInteger('PARAMETRI','DRAGON SVC', 2);
          Dragon_svcevent_prm  := ReadInteger('PARAMETRI','DRAGON SVCENENT', 1);
          Dragon_client_prm    := ReadInteger('PARAMETRI','DRAGON CLIENT', 12);

          InicializacijaRezHIT_prm := ReadString('PARAMETRI','INICIALIZACIJA REZ HIT','0') = '1';

// modul opombe
          g_ModulOpombe                     := ReadBool('PARAMETRI','MODUL OPOMBE', false);
//          g_IzvoriOpomb                     := ReadString('PARAMETRI','NABOR IZVOROV OPOMB','');
//          g_TipiOpomb                       := ReadString('PARAMETRI','NABOR TIPOV OPOMB','');
//          g_ModulOpombe_SortirajPoHISOpombe := ReadBool('PARAMETRI','SORTIRAJ OPOMBE PO TABELI HIS_DOSTOP_OPOMBE',false);
          g_Opombe_Rezervacije              := ReadBool('PARAMETRI','OPOMBE_REZERVACIJE', true);
          g_Opombe_Dolocila                 := ReadBool('PARAMETRI','OPOMBE_DOLOCILA', true);

//          g_danes_minus_dni_prm  := ReadInteger('PARAMETRI','OPOMBE_PRIKAZ_DANES_MINUS_DNI', 365);
// modul opombe

          ManagerFlash_prm     := ReadString('PARAMETRI','MANAGER FLASH','0') = '1';
          RezervacijeNovaForma_prm := ReadBool('PARAMETRI','NOVA FORMA ZA REZERVACIJE', false);

          RCG_prm                := ReadString('PARAMETRI','RCG','0') = '1';
          RCG_SetRosId_prm       := ReadString('PARAMETRI','RCG SetRosId','1') = '1';

          SalesForce_prm         := ReadString('PARAMETRI','SALESFORCE','0') = '1';
          SalesForceDomena_prm   := ReadString('PARAMETRI','SALESFORCE DOMENA','@corp.krka.biz');
          SalesForcePovezava_prm := ReadString('PARAMETRI','SALESFORCE SPLETNA POVEZAVA','https://termekrka.my.salesforce.com/');
          ShowTujaSifraGost_prm  := ReadString('PARAMETRI','GOST PRIKAZI TUJO SIFRO','0') = '1';

          Prenos_avansov_v_NAV_prm := ReadString('PARAMETRI','PRENOS AVANSOV V NAVISION','0') = '1';
          SifraEnkratniKupecDomac_prm := ReadInteger('PARAMETRI','SIFRA ENKRATNI KUPEC DOMAC', 0);
          SifraEnkratniKupecTuj_prm := ReadInteger('PARAMETRI','SIFRA ENKRATNI KUPEC TUJ', 0);
          VPoljeStevikaZapisiBesedilo_prm := ReadInteger('PARAMETRI','PRENOS AVANSOV V POLJE STEVILKA ZAPISI BESEDILO', 0) = 1;

          if SalesForce_prm then
            Deaktivacija_prm := ReadString('PARAMETRI','DEAKTIVACIJA GOSTA','1') = '1'
          else
            Deaktivacija_prm := ReadString('PARAMETRI','DEAKTIVACIJA GOSTA','0') = '1';


          if Recepcija_prm = 'CATEZ' then
            SobaricaPozorCistiNaDan_prm := ReadInteger('PARAMETRI','SOBARICA POZOR CISCENJE NA DAN', 6)
          else
            SobaricaPozorCistiNaDan_prm := ReadInteger('PARAMETRI','SOBARICA POZOR CISCENJE NA DAN', 0);

          SobaricaPreoblacenje_prm  := ReadString('PARAMETRI','SOBARICA POZOR PREOBLACENJE', '0') = '1';


          if Recepcija_prm = 'BLED_GHT' then begin
            GostZanimaMeVir_prm         := ReadInteger('PARAMETRI','GOST ZANIMA ME VIR', 1);
            GostZanimaMeUrejanje_prm    := ReadString('PARAMETRI','GOST ZANIMA ME UREJANJE','0') = '1';
          end
          else begin
            GostZanimaMeVir_prm         := ReadInteger('PARAMETRI','GOST ZANIMA ME VIR', 2);
            GostZanimaMeUrejanje_prm    := ReadString('PARAMETRI','GOST ZANIMA ME UREJANJE','1') = '1';
          end;


        (*  if PrenosEuro_prm AND (Date > EuroDatum_prm) {BlokadaMejUre_prm} then begin
            VodilnaValuta_prm := 978;
            TekocaValuta      := VodilnaValuta_prm;

            EuroAktiven_prm   := true;
            SIT_str           := 'EUR';
          end;  *)


{  tecej

..dmTecaji _ sqlTecaji
..dmTecaji _ sqlVrniTecaj
..dmObracun _ sql_AnalPlacStor
QR_AnalizaSalda _ sqlAS_dnev_obrat
QR_AnalizaSalda _ sqlAS_dnev_vsi
QR_AnalizaSalda _ sqlAS_dnev_kat
QR_AnalizaSalda _ sqlAS_MS
frmGibanjeZased _ sqlGibZased


}

          if (FiskalDatum_prm <> 0) AND (not FiskalDLL_prm) AND (Date>=FiskalDatum_prm) then begin
            FiskalDLL_prm := true;
            WriteBool('PARAMETRI','FISKALIZACIJA SI',FiskalDLL_prm);
            {SkrijPaketInDavek_prm := true;
            WriteBool('PARAMETRI','SESTAVI PAKET IN DAVEK NA RACUNU',SkrijPaketInDavek_prm);}
          end;

          PisiRFID_prm      := ReadString('PARAMETRI','PISI RFID','0') = '1';

          PisiSALTO_prm     := ReadString('SALTO','PISI SALTO','0') = '1';
          SaltoLog_prm         := ReadString('SALTO','SALTO LOG FILE','0') = '1';
          prm_SALTO_ACK_TIMEOUT := ReadInteger('SALTO','ACK TIMEOUT',2000);
          prm_SALTO_MESSAGE_TIMEOUT := ReadInteger('SALTO','MESSAGE RECIEVE TIMEOUT',50000);
          prm_SALTO_CONNECT_TIMEOUT := ReadInteger('SALTO','CONNECT TIMEOUT',5000);
          prm_SALTO_IP := ReadString('SALTO','IP','127.0.0.1');
          prm_SALTO_PORT := ReadInteger('SALTO','PORT',8200);
          prm_SALTO_StornoSoba  := ReadString('SALTO','SALTO STORNO SOBA','0') = '1';

          ShowTheme       := ReadString('PARAMETRI','ShowTheme','0') = '1';
          DefaultTheme    := ReadString('PARAMETRI','DefaultTheme','Windows');

          WinMinimize_prm := ReadString('PARAMETRI','WinMinimize','0') = '1';

          if Recepcija_prm = 'ADRIA' then
            WinMinimizePlahta_prm := ReadString('PARAMETRI','WinMinimize Hotel Plahta','0') = '1'
          else
            WinMinimizePlahta_prm := ReadString('PARAMETRI','WinMinimize Hotel Plahta','1') = '1';

          Maximized_Prog_prm := ReadString('PARAMETRI','Maximized MAIN','1') = '1';
          Maximized_Rez_prm  := ReadString('PARAMETRI','Maximized REZ','1') = '1';

//          MICE_TipStoritveZaProstor_prm := ReadInteger('PARAMETRI','MICE TIP ID ZA PROSTOR',1);
//          MICE_TipStoritveZaGastro_prm := ReadInteger('PARAMETRI','MICE TIP ID ZA GASTRO',2);
          // To uporablja Prodaja za MICE
          UrejanjeSamoDolocenihDestinacijSeznam_prm := ReadString('PARAMETRI','UREJANJE SAMO DOLOCENIH DESTINACIJ SEZNAM','');

          Placila_za_vracilo_list_prm := ReadString('PARAMETRI','REZERVACIJE PLACILA ZA VRACILO SEZNAM','');

          Racun_preko_webservisa_prm := ReadString('PARAMETRI','RACUN_PREKO_WS','0') = '1';
          Racun_preko_webservisa_tuj_gost_pribzeto_tuj_racun_prm := ReadString('PARAMETRI','RACUN_PREKO_WS_TUJ_GOST_PRIVZETO_TUJ_RACUN','0') = '1';
          Racun_preko_webservisa_ne_dovoli_samo_tuj_racun_prm := ReadString('PARAMETRI','RACUN_PREKO_WS_NE_DOVOLI_SAMO_TUJ_RACUN','0') = '1';
          Racun_preko_webservisa_oblika_prm := ReadString('PARAMETRI','RACUN_PREKO_WS_OBLIKA','pdf'); //Samo pdf. Preveè je težav z HTML predogledom  ZL 30.10.2025
          if Racun_preko_webservisa_oblika_prm <> 'pdf' then Racun_preko_webservisa_oblika_prm := 'pdf';
          Racun_preko_webservisa_email_exclude_domains_prm := ReadString('PARAMETRI','RACUN_PREKO_WS_EMAIL_NE_POSILJAJ_NA_DOMENE_SEZNAM','');
          Racun_preko_webservisa_print_pdf_as_image_prm := ReadString('PARAMETRI','RACUN_PREKO_WS_PRINT_PDF_KOT_SLIKA','0') = '1';
          Racun_preko_webservisa_init_with_qr_prm := ReadString('PARAMETRI','RACUN_PREKO_WS_INIT_QR','0') = '1';


          MICE_skrij_stornirane_na_plahti := ReadString('PARAMETRI','MICE SKRIJ STORNIRANE NA PLAHTI','0') = '1';
          MICE_dovoli_nastavi_za_fakt := ReadString('PARAMETRI','MICE DOVOLI NASTAVI ZA FAKTURIRANJE','0') = '1';
          MICE_funkcija := ReadString('PARAMETRI','MICE FUNKCIJA','0') = '1';

          Vnos_stanja_sob_prm := ReadString('PARAMETRI','VNOS STANJA SOB','0') = '1';

          Free;
        end;
    end;


//  if CheckVkljucenaTT_R_prm then
//    Proporc_Izravnava_prm := false;

  if Prevedi_prm then begin
    Koncni_str := 'konaèni';
    Vmesni_str := '. meðuraèun';
    Prosti_str := 'odvojeni';
    Prosti_rac_str := 'Odvojeni raèun';
    Dobavnica_str := 'DOSTAVNICA';
    IdSt_str := 'OIB: ';

    Prosto_kap_str := 'SLOBODNO';
    Prosta_Stat_str := 'Slobodna';
    Zased_Stat_str := 'ZAUZETA';
    Odhod_Stat_str := 'odlazak';
    Neocis_Stat_str := 'Neoèišèena';
    Neupor_Stat_str := 'Neopotrebljiva';

    if SIT_str='SIT' then
      SIT_str := 'EUR';
    Zaokrozi := false;

    if (SIT_str='KN') OR (SIT_str='HRK') then
      OpisDrzava_str := 'Hrvatska'
    else
      OpisDrzava_str := 'Hrvatska';

    Stor_kolic_str := 'kolièina  ';
    Stor_traja_str := 'period    ';

    if Recepcija_prm = 'HIT' then begin
//      GlokadaGosta_prm := true;
      PrenosOpombeRez_prm := true;
    end;
  end;

  if DobavnicaJeFakt_prm  then
    Dobavnica_str := 'FAKTURA';
  {else if FiskalDLL_prm AND FiskalSI_prm then
    Dobavnica_str := 'INT.RAÈUN';}

  if Recepcija_prm = 'HIT' then begin
    Obrac_PoPlacilih_prm := true;
    Dokument_id_prm := true;

    PrenosOpombeRac_prm := true;
    ZapisiDolznika_prm := true;

    ShowPrometGost_prm := true;
  end;

  if Recepcija_prm = 'BLED_GHT' then begin
    KontrolaReprezentac_prm := true;
    KapacSobePomLez_prm := false;
  end;

  if Recepcija_prm='KRKA_ZDR' then
    DrzavaDomaci_prm := 705;

  if FiskalDLL_prm AND (not FiskalSI_prm) then
    SpremembaPlacila_prm := false;



  if FiskalDLL_prm AND FiskalSI_prm then begin
    Dokument_id_prm := true;
  end;

  if eTurizem_prm then
    TT_racuni_prm := false;


  ImeRacunalnika;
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


function PodajOutputBin(ID : integer) : TQRBin;
var
  I : TQRBin;
begin
  Result := First;

  for I := First to Last do begin
    if Ord(I) = ID then begin
      Result := I;
      exit;
    end;
  end;
end;

procedure PrevediKonstante;
begin
  Koncni_str := PrevedenTekst(Koncni_str);
  Vmesni_str := PrevedenTekst(Vmesni_str);
  Hotelski_str := PrevedenTekst(Hotelski_str);
  Prosti_str := PrevedenTekst(Prosti_str);
  Zunanji_str := PrevedenTekst(Zunanji_str);

  Odprt_str := PrevedenTekst(Odprt_str);
  Izpisan_str := PrevedenTekst(Izpisan_str);
  Zakljucen_str := PrevedenTekst(Zakljucen_str);
  Storno_str := PrevedenTekst(Storno_str);
  Mirovanje_str := PrevedenTekst(Mirovanje_str);

  Hotelski_rac_str := PrevedenTekst(Hotelski_rac_str);
  Prosti_rac_str := PrevedenTekst(Prosti_rac_str);
  Racun_str := PrevedenTekst(Racun_str);
  Dobavnica_str := PrevedenTekst(Dobavnica_str);
  IdSt_str := PrevedenTekst(IdSt_str);

  Prosto_kap_str := PrevedenTekst(Prosto_kap_str);

  Prosta_Stat_str := PrevedenTekst(Prosta_Stat_str);
  Zased_Stat_str := PrevedenTekst(Zased_Stat_str);
  Odhod_Stat_str := PrevedenTekst(Odhod_Stat_str);
  Neocis_Stat_str := PrevedenTekst(Neocis_Stat_str);
  Neupor_Stat_str := PrevedenTekst(Neupor_Stat_str);

  OpisDrzava_str := PrevedenTekst(OpisDrzava_str);
  SIT_str := PrevedenTekst(SIT_str);
  Stor_kolic_str := PrevedenTekst(Stor_kolic_str);
  Stor_traja_str := PrevedenTekst(Stor_traja_str);
end;

procedure Prevedi_vse_forme(profil : Integer);
begin
  if Prevedi_prm OR PrevediAll_prm then begin
    VklopiShowMessage;
    UnitPrevod.PostaviProfilID(profil);
    UnitPrevod.PrevediVse;
    PrevediKonstante;
  end
  else
    IzklopiShowMessage;
end;

procedure Prevedi_formo(profil : Integer; forma:TComponent);
begin
  if Prevedi_prm OR PrevediAll_prm then begin
    UnitPrevod.PostaviProfilID(profil);
    UnitPrevod.PrevediFormo(forma);
  end;
end;

//function OpisStatusRezervacije(ID : integer; S : string) : string;
//begin
//  Result := S;
//
//  if S = 'N' then
//    case ID of
//      1 : Result := PrevedenTekst('Nepot');
//      2 : Result := PrevedenTekst('Nepotrjena');
//    end
//
//  else if S = 'P' then
//    case ID of
//      1 : Result := PrevedenTekst('Pot');
//      2 : Result := PrevedenTekst('Potrjena');
//    end
//
//  else if S = 'A' then begin
//    if Recepcija_prm='LARIX' then
//      case ID of
//        1 : Result := PrevedenTekst('Sem');
//        2 : Result := PrevedenTekst('Seminar');
//      end
//    else if Recepcija_prm='HIT' then
//      case ID of
//        1 : Result := PrevedenTekst('Non ref.');
//        2 : Result := PrevedenTekst('Non refundable');
//      end
//    else if Recepcija_prm='KRKA_ZDR' then
//      case ID of
//        1 : Result := PrevedenTekst('Alotma');
//        2 : Result := PrevedenTekst('Alotmanska');
//      end
//    else
//      case ID of
//        1 : Result := PrevedenTekst('Pog');
//        2 : Result := PrevedenTekst('Pogodbena');
//      end
//  end
//
//  else if S = 'R' then begin
//    if Recepcija_prm='KRKA_ZDR' then
//      case ID of
//        1 : Result := PrevedenTekst('RWL');
//        2 : Result := PrevedenTekst('RLW rooming list waiting');
//      end
//    else
//      Result := PrevedenTekst('Avans')
//  end
//
//  else if S = 'S' then
//    Result := PrevedenTekst('Seminar')
//
//  else if S = 'M' then
//    case ID of
//      1 : Result := PrevedenTekst('Pot.nepl');
//      2 : Result := PrevedenTekst('Pot. neplaèana ');
//    end
//
//  else if S = 'T' then begin
//    if Recepcija_prm='HIT' then
//      Result := PrevedenTekst('Skupina')
//    else
//      Result := PrevedenTekst('V teku');
//  end
//
//  else if S = 'I' then begin
//    if Recepcija_prm='KRKA_ZDR' then
//      case ID of
//        1 : Result := PrevedenTekst('Avans');
//        2 : Result := PrevedenTekst('Avansna');
//      end
//    else
//      case ID of
//        1 : Result := PrevedenTekst('Info');
//        2 : Result := PrevedenTekst('Informativna');
//      end
//  end
//
//  else if S = 'O' then
//    Result := PrevedenTekst('Opcija')
//
//  else if S = 'U' then
//    case ID of
//      1 : Result := PrevedenTekst('PONUD');
//      2 : Result := PrevedenTekst('Ponudba');
//    end
//
//  else if S = 'V' then begin
//    if Recepcija_prm='BLED_GHT' then
//      case ID of
//        1 : Result := PrevedenTekst('S_opcija');
//        2 : Result := PrevedenTekst('Potekla opcija');
//      end
//    else
//      case ID of
//        1 : Result := PrevedenTekst('S-Ponud');
//        2 : Result := PrevedenTekst('Sprejeta ponudba');
//      end
//  end
//
//  else if S = 'W' then
//    case ID of
//      1 : Result := PrevedenTekst('N_PONUD');
//      2 : Result := PrevedenTekst('Neobvez. ponudba');
//    end
//
//  else if S = 'X' then
//    case ID of
//      1 : Result := PrevedenTekst('X_Povp');
//      2 : Result := PrevedenTekst('Zavrn. povpraševanje');
//    end
//
//  else if S = 'Z' then
//    case ID of
//      1 : Result := PrevedenTekst('NAPOT');
//      2 : Result := PrevedenTekst('Napotnica');
//    end
//  else
//    Result := S;
//
//end;



end.


