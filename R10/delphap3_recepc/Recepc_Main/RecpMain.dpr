program RecpMain;



{$R *.dres}

uses
  Windows,
  Forms,
  FormRecpMainHotel in 'FormRecpMainHotel.pas' {frmRecpMain},
  About in 'About.pas' {AboutBox},
  MenuRezv in 'MenuRezv.pas' {frmMenuRcp},
  MailSlotUtils in '..\Telefon\MailSlotUtils.pas',
  UnitKonvertSQL in '..\lib\UnitKonvertSQL.pas',
  DIALOGOSNOVA in '..\lib\DIALOGOSNOVA.PAS' {dlgOsnova},
  DialogStatSobe in 'DialogStatSobe.pas' {dlgStatSobe},
  FormSaldoSobe in 'FormSaldoSobe.pas' {frmPodatkiSobe},
  UnitPrevod in '..\Recp_skupni\UnitPrevod.pas',
  DataPrevod in '..\Recp_skupni\DataPrevod.pas' {dmPrevod: TDataModule},
  Global_params in '..\Recp_skupni\Global_params.pas',
  FormQR_StoritveGostov in 'FormQR_StoritveGostov.pas' {QRStoritveGostov},
  FormIzpisPlahta in 'FormIzpisPlahta.pas' {FrmIzpisPlahta},
  FormStatSobe in 'FormStatSobe.pas' {frmStatSobe},
  FormCNS in 'FormCNS.pas' {frmCNS},
  FormMailToPayTV in 'FormMailToPayTV.pas' {frmMailToPayTV},
  FormZasedenostSobe in 'FormZasedenostSobe.pas' {frmZasedenostSobe},
  FormDodajProstor_telefon in '..\recp_base\FormDodajProstor_telefon.pas' {frmDodajSoba_tel},
  FormProstor_telefon in '..\recp_base\FormProstor_telefon.pas' {frmProstor_telefon},
  DataOdjava in '..\Odjava\DataOdjava.pas' {dmOdjava: TDataModule},
  FormOdjava in '..\Odjava\FormOdjava.pas' {frmOdjava},
  FormDodajStoritev in '..\Odjava\FormDodajStoritev.pas' {frmDodajStor},
  FormPlacila in '..\Odjava\FormPlacila.pas' {frmPlacila},
  DataAI_Rac in '..\Odjava\DataAI_Rac.pas' {dmAI_Rac: TDataModule},
  FormIzpisDeliRac_U in '..\Odjava\FormIzpisDeliRac_U.pas' {QRDeliRacForm},
  FormGostjeVSobi in '..\Odjava\FormGostjeVSobi.pas' {frmGostjeVSobi},
  FormNosilec in '..\Odjava\FormNosilec.pas' {frmNosilec},
  FormDelitev in '..\Odjava\FormDelitev.pas' {frmDelitev},
  FormIzpisRac_IT in '..\Odjava\FormIzpisRac_IT.pas' {QRListFormIT},
  FormPovezave in '..\Odjava\FormPovezave.pas' {frmPovezave},
  FormIzbiraRacuna in '..\Odjava\FormIzbiraRacuna.pas' {frmRacuni},
  DataProstori in '..\Recp_skupni\DataProstori.pas' {dmProstori: TDataModule},
  DataSQL in '..\lib\DataSQL.pas' {dmSQL: TDataModule},
  DataStor_Cenik in '..\Recp_skupni\DataStor_Cenik.pas' {dmStor_Cenik: TDataModule},
  FrmPartnerOracle in '..\Skupni\FrmPartnerOracle.pas' {FrmPartnerSQL},
  DataKronologija in '..\Skupni\DataKronologija.pas' {dmKronologija: TDataModule},
  Appglob in '..\lib\Appglob.pas',
  OdjavaGlob in '..\Recp_skupni\OdjavaGlob.pas',
  DataCheckPTT in '..\Recp_skupni\DataCheckPTT.pas' {dmCheckPTT: TDataModule},
  DataTecaji in '..\Recp_skupni\DataTecaji.pas' {dmTecaji: TDataModule},
  FormImpulzi in '..\Odjava\FormImpulzi.pas' {frmImpulzi},
  FormDodajPartner in '..\Odjava\FormDodajPartner.pas' {frmDodajPartner},
  UnitListeREC in '..\Skupni\UnitListeREC.pas',
  FormPotrdiBox in '..\Recp_skupni\FormPotrdiBox.pas' {frmPotrdiBox},
  DataGosti in '..\Skupni\DataGosti.pas' {dmGosti: TDataModule},
  DialogGostiHitro in '..\Skupni\DialogGostiHitro.pas' {dlgGostiHitro},
  DataAIOsnovaSeq in '..\Skupni\DataAIOsnovaSeq.pas' {dmAIOsnovaSeq: TDataModule},
  DataAIGosti in '..\Skupni\DataAIGosti.pas' {dmAIGosti: TDataModule},
  DataAIOsnovaSeqRCP in '..\Skupni\DataAIOsnovaSeqRCP.pas' {dmAIOsnovaSeqRCP: TDataModule},
  KasaTiskalnik in '..\Odjava\KasaTiskalnik.pas',
  recerror in '..\lib\recerror.pas' {ReconcileErrorForm},
  StrFunc in '..\lib\StrFunc.pas',
  DataPartner in '..\Recp_skupni\DataPartner.pas' {dmPartner: TDataModule},
  DialogGosti in '..\Skupni\DialogGosti.pas' {dlgGosti},
  Globals in '..\Skupni\Globals.pas',
  FormIzbiraStoritev in '..\Odjava\FormIzbiraStoritev.pas' {frmIzbiraStoritev},
  FormQR_Impulzi in '..\Odjava\FormQR_Impulzi.pas' {QR_Impulzi: TQuickRep},
  DataAITelPrij in '..\Recp_skupni\DataAITelPrij.pas' {dmAITelPrij: TDataModule},
  MAIN in '..\prijava\MAIN.PAS' {MainForm},
  FormOsnova in '..\lib\FormOsnova.pas' {frmOsnova},
  FORMIZPISSIFRANTOV in '..\lib\FORMIZPISSIFRANTOV.PAS' {frmIzpisSifrantov},
  DialogPrijave in '..\prijava\DialogPrijave.pas' {dlgPrijave},
  DialogSpoli in '..\Skupni\DialogSpoli.pas' {DlgSpoli},
  DialogDodatneStoritve in '..\prijava\DialogDodatneStoritve.pas' {DlgDodatneStoritve},
  DialogDodajStoritev in '..\prijava\DialogDodajStoritev.pas' {DlgDodajStoritev},
  DialogObroki in '..\prijava\DialogObroki.pas' {DlgObroki},
  DataKartPrij in '..\KartPrij\DataKartPrij.pas' {dmKartPrij: TDataModule},
  DataAutoincKP in '..\KartPrij\DataAutoincKP.pas' {dmAIKartPrij: TDataModule},
  FormDelamPozor in '..\Recp_skupni\FormDelamPozor.pas' {frmDelamPozor},
  FormPrazna in '..\lib\FormPrazna.pas' {frmPrazna},
  FormSQL in '..\lib\FormSQL.pas' {frmSQL},
  FormSeznamRez in '..\prijava\FormSeznamRez.pas' {frmSeznamRez},
  FormPrenosREZ in '..\prijava\FormPrenosREZ.pas' {frmPrenosREZ},
  DialogPrijavaDogodka in '..\prijava\DialogPrijavaDogodka.pas' {dlgPrijavaDogodka},
  FormGostPonudbe in '..\prijava\FormGostPonudbe.pas' {frmGostPonudbe},
  FormMiniBar in '..\Recp_skupni\FormMiniBar.pas' {frmMiniBar},
  FormQR_PripravaKartPrij in '..\prijava\FormQR_PripravaKartPrij.pas' {QR_PripravaKartPrij: TQuickRep},
  FormPripravaKartPrij in '..\KartPrij\FormPripravaKartPrij.pas' {frmPripravaKartPrij},
  FormDodajPripravaKartPrij in '..\KartPrij\FormDodajPripravaKartPrij.pas' {frmDodajPripravo},
  FormQR_ImpulziDS in '..\prijava\FormQR_ImpulziDS.pas' {QR_ImpulziDS: TQuickRep},
  FormPrenosNPL in '..\prijava\FormPrenosNPL.pas' {frmPrenos},
  DataPremestitve in '..\prijava\DataPremestitve.pas' {dmPremestitve: TDataModule},
  FormQR_Potrdilo in '..\prijava\FormQR_Potrdilo.pas' {QR_Potrdilo: TQuickRep},
  FormPosta in '..\Recp_skupni\FormPosta.pas' {frmPosta},
  DialogSelitevObrata in '..\prijava\DialogSelitevObrata.pas' {dlgSelitevObrata},
  FormObracun in '..\Obracun\FormObracun.pas' {frmObracun},
  DataObracun in '..\Obracun\DataObracun.pas' {dmObracun: TDataModule},
  FormIzbiraOdDoDatuma in '..\Obracun\FormIzbiraOdDoDatuma.pas' {frmOdDoDatum},
  FormIzpisObracuna in '..\Obracun\FormIzpisObracuna.pas' {QRDnevniObrac},
  FormIzpisIztrzka in '..\Obracun\FormIzpisIztrzka.pas' {QRIztrzek},
  FormIztrzekReceptor in '..\Obracun\FormIztrzekReceptor.pas' {frmIztrzekReceptor},
  FormIztrzek in '..\Obracun\FormIztrzek.pas' {frmIztrzek},
  FormQR_IztrReceptor in '..\Obracun\FormQR_IztrReceptor.pas' {QRIztrzekReceptor},
  FormIzbiraDatuma in '..\Obracun\FormIzbiraDatuma.pas' {frmDatumObr},
  FormQR_IztrzekReceptorjev in '..\Obracun\FormQR_IztrzekReceptorjev.pas' {QRIztrzekReceprotjev},
  FormQR_ZbirnikRac in '..\Obracun\FormQR_ZbirnikRac.pas' {frmQR_ZbirnikRac},
  FormQR_PlacaneStor in '..\Obracun\FormQR_PlacaneStor.pas' {QRPlacaneStor},
  FormQR_BlagDnev in '..\Obracun\FormQR_BlagDnev.pas' {QR_BlagDnev},
  FormStatistika in '..\Obracun\FormStatistika.pas' {frmStatistika},
  FormQR_Statistika in '..\Obracun\FormQR_Statistika.pas' {QRStatistika},
  FormQR_SintetPlacaneStor in '..\Obracun\FormQR_SintetPlacaneStor.pas' {QRSintetPlacaneStor},
  FormQR_PeriodObrac in '..\Obracun\FormQR_PeriodObrac.pas' {QRPeriodObrac},
  FormAvansniRacuni in '..\Obracun\FormAvansniRacuni.pas' {frmAvansniRacuni},
  FormStanjeGostov in '..\Obracun\FormStanjeGostov.pas' {frmStanjeGostov},
  FormQR_StanjeGostov in '..\Obracun\FormQR_StanjeGostov.pas' {QRStanjeGostov},
  FormBonus_posredniki in '..\Obracun\FormBonus_posredniki.pas' {frmBonus_posredniki},
  FormQR_Statist_SURS_obrati in '..\Obracun\FormQR_Statist_SURS_obrati.pas' {frmQRStat_SURS_obr},
  FormKronolog in '..\Obracun\FormKronolog.pas' {frmKronologija},
  FormZasedenost_noci in '..\Obracun\FormZasedenost_noci.pas' {frmZasedenost_N},
  FormQR_Zasedenost_noci in '..\Obracun\FormQR_Zasedenost_noci.pas' {QRZasedenost_noci},
  FormZasedenost_sobe in '..\Obracun\FormZasedenost_sobe.pas' {frmZasedenost_S},
  FormQR_Zasedenost_sobe in '..\Obracun\FormQR_Zasedenost_sobe.pas' {QRZasedenost_sobe},
  FormQR_ZbirnikRacZZZS in '..\Obracun\FormQR_ZbirnikRacZZZS.pas' {frmQR_ZbirnikRacZZZS},
  FormStatistikaMain in '..\Obracun\FormStatistikaMain.pas' {frmStatistikaMain},
  FormQR_PeriodObracApart in '..\Obracun\FormQR_PeriodObracApart.pas' {QR_PeriodObrApart: TQuickRep},
  FormAnaliticniRacuni in '..\Obracun\FormAnaliticniRacuni.pas' {frmAnaliticniRacuni},
  FormQR_AnaliticniRacuni in '..\Obracun\FormQR_AnaliticniRacuni.pas' {frmQR_AnaliticniRacuni},
  FormQR_ZbirKred in '..\Obracun\FormQR_ZbirKred.pas' {QRZbirKred},
  FormStat_gosti in '..\Obracun\FormStat_gosti.pas' {frmStat_gosti},
  FormQR_Prijava_popusti in '..\Obracun\FormQR_Prijava_popusti.pas' {QR_Prijava_popusti: TQuickRep},
  FormDinamika_noc in '..\Obracun\FormDinamika_noc.pas' {frmDinamika_noc},
  FormStat_ProstoriStoritve in '..\Obracun\FormStat_ProstoriStoritve.pas' {frmStat_ProstoriStoritve},
  FormPromet_vrsta_plac in '..\Obracun\FormPromet_vrsta_plac.pas' {frmPromet_vrsta_plac},
  FormAnaliza_kreditor in '..\Obracun\FormAnaliza_kreditor.pas' {frmAnaliza_kreditor},
  FormQR_Stat_Gosti in '..\Obracun\FormQR_Stat_Gosti.pas' {QR_Stat_gosti: TQuickRep},
  FormQR_Realizacija_kreditor in '..\Obracun\FormQR_Realizacija_kreditor.pas' {QR_Realizacija_kreditor: TQuickRep},
  FormNocitve_tukaj in '..\Obracun\FormNocitve_tukaj.pas' {frmNocitve_tukaj},
  AsciiStandard in '..\Recp_skupni\AsciiStandard.pas',
  FormQR_FinPromet in '..\Obracun\FormQR_FinPromet.pas' {QR_FinPromet: TQuickRep},
  FormPrijave_Rezerv in '..\Obracun\FormPrijave_Rezerv.pas' {frmPrijave_Rezerv},
  FormProm_PZDU in '..\Obracun\FormProm_PZDU.pas' {frmProm_PZDU},
  FormRealizacija_kreditor in '..\Obracun\FormRealizacija_kreditor.pas' {frmRealizacija_kreditor},
  FormQR_Prom_vrsta_plac in '..\Obracun\FormQR_Prom_vrsta_plac.pas' {QR_Prom_vrsta_plac: TQuickRep},
  FormQR_PlacStorPoPlacilih in '..\Obracun\FormQR_PlacStorPoPlacilih.pas' {QRPlacStorPoPlacilih},
  FormQRPrijave_Rezerv in '..\Obracun\FormQRPrijave_Rezerv.pas' {QRPrijave_Rezerv: TQuickRep},
  FormQR_Analiza_kreditor in '..\Obracun\FormQR_Analiza_kreditor.pas' {QR_Analiza_kreditor: TQuickRep},
  FormQR_AnalizaProdSob in '..\Obracun\FormQR_AnalizaProdSob.pas' {QR_AnalizaProdSob: TQuickRep},
  FormStat_starost_skup in '..\Obracun\FormStat_starost_skup.pas' {frmStat_starost_skupine},
  FormQR_Stat_starost_skup in '..\Obracun\FormQR_Stat_starost_skup.pas' {QR_Stat_starost_skup: TQuickRep},
  FormQR_ObracunApart in '..\Obracun\FormQR_ObracunApart.pas' {QRObracunApart},
  FormQR_ZbirWebPlacil in '..\Obracun\FormQR_ZbirWebPlacil.pas' {QRZbirWebPlacil},
  FormQR_AvansniRacuni in '..\Obracun\FormQR_AvansniRacuni.pas' {frmQR_AvansniRacuni},
  FormQR_ZapadlostCekov in '..\Obracun\FormQR_ZapadlostCekov.pas' {QR_ZapadlostCekov: TQuickRep},
  FormNeplacStor in '..\Obracun\FormNeplacStor.pas' {frmNeplacStor},
  FormQR_Povezave in '..\Odjava\FormQR_Povezave.pas' {QR_Povezave: TQuickRep},
  FormQR_Racuni_popusti_skupine in '..\Obracun\FormQR_Racuni_popusti_skupine.pas' {QR_Racuni_popusti_skupine: TQuickRep},
  FormQR_Prom_PZDU in '..\Obracun\FormQR_Prom_PZDU.pas' {QR_Prom_PZDU: TQuickRep},
  FormQR_AnalitPlacaneStor in '..\Obracun\FormQR_AnalitPlacaneStor.pas' {QRAnalitPlacaneStor},
  FormQR_ObracPenzObr in '..\Obracun\FormQR_ObracPenzObr.pas' {QR_ObracPenzObr: TQuickRep},
  FormQR_AnalizaSalda in '..\Obracun\FormQR_AnalizaSalda.pas' {QR_AnalizaSalda: TQuickRep},
  FormQR_PeriodObracKat in '..\Obracun\FormQR_PeriodObracKat.pas' {QR_PeriodObrKat: TQuickRep},
  FormQR_NeplacStor in '..\Obracun\FormQR_NeplacStor.pas' {frmIzpisNeplacStor},
  FormQR_ObracunGast in '..\Obracun\FormQR_ObracunGast.pas' {QR_ObracunGast},
  FormStat_tipi_gostov in '..\Obracun\FormStat_tipi_gostov.pas' {frmStat_tipi_gostov},
  FormQR_Stat_tipi_gostov in '..\Obracun\FormQR_Stat_tipi_gostov.pas' {QR_Stat_tipi_gostov: TQuickRep},
  FormQR_Flash in '..\Obracun\FormQR_Flash.pas' {QR_Flash: TQuickRep},
  FormQR_PeriodRealizac in '..\Obracun\FormQR_PeriodRealizac.pas' {QR_PeriodRealizac: TQuickRep},
  FormAnalizaProdSob in '..\Obracun\FormAnalizaProdSob.pas' {frmAnalizaProdSob},
  FormQR_Stat_rezerv in '..\Obracun\FormQR_Stat_rezerv.pas' {QR_Stat_rezerv: TQuickRep},
  FormPromet_osebje in '..\Obracun\FormPromet_osebje.pas' {frmPrometOsebje},
  FormQR_Promet_osebje in '..\Obracun\FormQR_Promet_osebje.pas' {QR_Promet_osebje: TQuickRep},
  FormQR_Bonus_posredniki in '..\Obracun\FormQR_Bonus_posredniki.pas' {QR_Bonus_posredniki: TQuickRep},
  FormPromet_gosti in '..\Obracun\FormPromet_gosti.pas' {frmPrometGosti},
  FormQR_Promet_gosti in '..\Obracun\FormQR_Promet_gosti.pas' {QR_Promet_gosti: TQuickRep},
  DataListe in '..\Rec_liste\DataListe.pas' {dmListe: TDataModule},
  FormPredcasniOdh in '..\Rec_liste\FormPredcasniOdh.pas' {frmPredcasniOdh},
  FormQR_OdhodiSaldo in '..\Rec_liste\FormQR_OdhodiSaldo.pas' {QROdhodiSaldo},
  FormUNZ in '..\Rec_liste\FormUNZ.pas' {frmUNZ},
  FormQR_SeznamProstih in '..\Rec_liste\FormQR_SeznamProstih.pas' {QRSeznamProstih},
  FormSobarice in '..\Rec_liste\FormSobarice.pas' {frmSobarice},
  FormKuhinja_Dan in '..\Rec_liste\FormKuhinja_Dan.pas' {frmKuhinjaDan},
  FormQR_Kuhinja_Dan_ZKV in '..\Rec_liste\FormQR_Kuhinja_Dan_ZKV.pas' {QRKuhinjaDan_ZKV},
  FormListaRezerv in '..\Rec_liste\FormListaRezerv.pas' {frmListaRezerv},
  FormQR_ListaRezerv in '..\Rec_liste\FormQR_ListaRezerv.pas' {QRListRezerv},
  FormQR_Sobarice in '..\Rec_liste\FormQR_Sobarice.pas' {QRSobarice},
  FormGostiABC in '..\Rec_liste\FormGostiABC.pas' {frmGostiABC},
  FormQR_KnjigaGostov_obrTT in '..\Rec_liste\FormQR_KnjigaGostov_obrTT.pas' {QRKnjigaGostov_obrTT},
  FormZasedTipi in '..\Rec_liste\FormZasedTipi.pas' {frmZasedTipi},
  FormQR_ZasedTipi in '..\Rec_liste\FormQR_ZasedTipi.pas' {QRZasedTipi},
  FormProsteSobe in '..\Rec_liste\FormProsteSobe.pas' {frmProsteSobe},
  FormQR_ProsteSobe in '..\Rec_liste\FormQR_ProsteSobe.pas' {QRListProsteSobe},
  FormKnjigaGostov in '..\Rec_liste\FormKnjigaGostov.pas' {frmKnjigaGostov},
  FormQR_SeznamSob in '..\Rec_liste\FormQR_SeznamSob.pas' {QR_SeznamSob},
  FormQR_Kuhinja_obr in '..\Rec_liste\FormQR_Kuhinja_obr.pas' {QRKuhinja_obr},
  FormOdhodiSaldo in '..\Rec_liste\FormOdhodiSaldo.pas' {frmOdhodiSaldo},
  FormAktivneRezervacije in '..\Rec_liste\FormAktivneRezervacije.pas' {frmAktivneRezervacije},
  FormQR_aktivneRezrevacije in '..\Rec_liste\FormQR_aktivneRezrevacije.pas' {frmQR_aktivneRezervacije},
  FormRecListe in '..\Rec_liste\FormRecListe.pas' {frmRecListe},
  IzvozPodatkov in '..\Recp_skupni\IzvozPodatkov.pas',
  FormListaStoritve in '..\Rec_liste\FormListaStoritve.pas' {frmListaStoritve},
  FormQR_PregledSob in '..\Rec_liste\FormQR_PregledSob.pas' {QRPregledSob},
  FormQR_Kuhinja_Napoved in '..\Rec_liste\FormQR_Kuhinja_Napoved.pas' {QRKuhinja_Napoved},
  FormQR_NapovedKuhinji in '..\Rec_liste\FormQR_NapovedKuhinji.pas' {QRNapovedKuh},
  FormOdhodi in '..\Rec_liste\FormOdhodi.pas' {frmOdhodi},
  FormQR_ListaStoritve in '..\Rec_liste\FormQR_ListaStoritve.pas' {QRListaStoritve},
  FormQR_Odhodi in '..\Rec_liste\FormQR_Odhodi.pas' {QROdhodi},
  FormNapovedKuhinji in '..\Rec_liste\FormNapovedKuhinji.pas' {frmNapovedKuhinji},
  FormKuhinja_Napoved in '..\Rec_liste\FormKuhinja_Napoved.pas' {frmKuhinja_Napoved},
  FormQR_GostiABC in '..\Rec_liste\FormQR_GostiABC.pas' {QRGostiABC},
  FormQR_Kuhinja_DanPregled in '..\Rec_liste\FormQR_Kuhinja_DanPregled.pas' {QRKuhinjaDanPregled},
  FormQR_PredcasniOdh in '..\Rec_liste\FormQR_PredcasniOdh.pas' {QRPredcasniOdh},
  FormListaPrispeli in '..\Rec_liste\FormListaPrispeli.pas' {frmListaPrispeli},
  FormQR_ListaPrispeli in '..\Rec_liste\FormQR_ListaPrispeli.pas' {QRListaPrispeli},
  FormOdhodiRezervacije in '..\Rec_liste\FormOdhodiRezervacije.pas' {frmOdhodiRezervacije},
  FormQR_OdhodiRezervacije in '..\Rec_liste\FormQR_OdhodiRezervacije.pas' {QROdhodiRezervacije},
  FormGibanjeZased in '..\Rec_liste\FormGibanjeZased.pas' {frmGibanjeZased},
  FormQR_ListaUNZ in '..\Rec_liste\FormQR_ListaUNZ.pas' {QRListaUNZ},
  FormGosti_KK in '..\Rec_liste\FormGosti_KK.pas' {frmGosti_KK},
  FormQR_NapakeSob in '..\Belezke\FormQR_NapakeSob.pas' {QRNapakeSob},
  FormQR_Kuhinja_dan_Stolpic in '..\Rec_liste\FormQR_Kuhinja_dan_Stolpic.pas' {QRKuhinjaDan_stolpic},
  FormBelezke in '..\Belezke\FormBelezke.pas' {frmBelezke},
  FormScanDokumenti in '..\prijava\FormScanDokumenti.pas' {frmScanDokumenti},
  DataBelezke in '..\Belezke\DataBelezke.pas' {dmBelezke: TDataModule},
  DataAutoincBuj in '..\Belezke\DataAutoincBuj.pas' {dmAIBujenje: TDataModule},
  FormDodajBujenje in '..\Belezke\FormDodajBujenje.pas' {frmDodajBujenje},
  FormQR_ListaBujenja in '..\Belezke\FormQR_ListaBujenja.pas' {QR_ListaBujenja: TQuickRep},
  DataAutoincPozab in '..\Belezke\DataAutoincPozab.pas' {dmAIPozab: TDataModule},
  FormNapakeSob in '..\Belezke\FormNapakeSob.pas' {frmNapakeSob},
  FormDodajPozabljeni in '..\Belezke\FormDodajPozabljeni.pas' {frmDodajPozabljeni},
  DataAutoincSporoc in '..\Belezke\DataAutoincSporoc.pas' {dmAISporoc: TDataModule},
  FormSporocila in '..\Belezke\FormSporocila.pas' {frmSporocila},
  FormDodajNapakeSob in '..\Belezke\FormDodajNapakeSob.pas' {frmDodajNapakeSob},
  FormQR_Pozabljeni in '..\Belezke\FormQR_Pozabljeni.pas' {QR_Pozabljeni: TQuickRep},
  DataAutoincDepo in '..\Belezke\DataAutoincDepo.pas' {dmAIDepo: TDataModule},
  FormDepo in '..\Belezke\FormDepo.pas' {frmDepo},
  FormDodajDepo in '..\Belezke\FormDodajDepo.pas' {frmDodajDepo},
  FormQR_Depo in '..\Belezke\FormQR_Depo.pas' {QR_Depo: TQuickRep},
  DataImena in '..\recepcija\DataImena.pas' {dmImena: TDataModule},
  FormPogodbeniCenik in '..\recepcija\FormPogodbeniCenik.pas' {frmPogodbeniCenik},
  FormRezervacije in '..\recepcija\FormRezervacije.pas' {frmRezervacije},
  DialogRezervacije in '..\recepcija\DialogRezervacije.pas' {dlgRezervacije},
  DataTipiProstorov in '..\recepcija\DataTipiProstorov.pas' {dmTipiProstorov: TDataModule},
  DataSobeRezervacije in '..\recepcija\DataSobeRezervacije.pas' {dmSobeRezervacije: TDataModule},
  FormIzbiraProstora in '..\recepcija\FormIzbiraProstora.pas' {frmIzbiraProstora},
  DataStoritveRezervacije in '..\recepcija\DataStoritveRezervacije.pas' {dmStoritveRezervacije: TDataModule},
  DialogSobeRezervacije in '..\recepcija\DialogSobeRezervacije.pas' {dlgSobeRezervacije},
  DataAIRezervacije in '..\recepcija\DataAIRezervacije.pas' {dmAIRezervacije: TDataModule},
  DataAIPogodbe in '..\recepcija\DataAIPogodbe.pas' {dmAIPogodbe: TDataModule},
  RecpWord in '..\recepcija\RecpWord.pas',
  Rezervacije in '..\recepcija\Rezervacije.pas',
  DataDolocilaOsnova in '..\recepcija\DataDolocilaOsnova.pas' {dmDolocilaOsnova: TDataModule},
  DataDolocila in '..\recepcija\DataDolocila.pas' {dmDolocila: TDataModule},
  DialogDolocila in '..\recepcija\DialogDolocila.pas' {dlgDolocila},
  RecpGlob in '..\recepcija\RecpGlob.pas' {dmRecpGlob: TDataModule},
  FormHitraStoritev in '..\recepcija\FormHitraStoritev.pas' {frmHitraStoritev},
  FormIzbiraDokumenta in '..\recepcija\FormIzbiraDokumenta.pas' {frmIzbiraDokumenta},
  DataGostiIzbira in '..\recepcija\DataGostiIzbira.pas' {dmGostiIzbira: TDataModule},
  FormPogPopust in '..\recepcija\FormPogPopust.pas' {frmPogPopust},
  FormBlokirane in '..\recepcija\FormBlokirane.pas' {frmBlokirane},
  DataBlokirane in '..\recepcija\DataBlokirane.pas' {dmBlokirane: TDataModule},
  FormDodajBlokirano in '..\recepcija\FormDodajBlokirano.pas' {frmDodajBlokirano},
  DataAutoincBlokirane in '..\recepcija\DataAutoincBlokirane.pas' {dmAIBlokirane: TDataModule},
  DataValutaIzbira in '..\recepcija\DataValutaIzbira.pas' {dmValutaIzbira: TDataModule},
  DataPlacilaRez in '..\recepcija\DataPlacilaRez.pas' {dmPlacilaRez: TDataModule},
  FormPlacilaRez in '..\recepcija\FormPlacilaRez.pas' {frmPlacilaRez},
  FormQR_KnjigaGostovH in '..\Rec_liste\FormQR_KnjigaGostovH.pas' {QRKnjigaGostovH},
  EmaConst in '..\lib\EmaConst.pas',
  FormQR_PeriodTaks in '..\Obracun\FormQR_PeriodTaks.pas' {QRPeriodTaks: TQuickRep},
  FormSestavljenIzpis in '..\Obracun\FormSestavljenIzpis.pas' {frmSestavljenIzpis},
  FormQRSestavljen in '..\Obracun\FormQRSestavljen.pas' {QRSestavljen: TQuickRep},
  FormTermini_GF in '..\Odjava\FormTermini_GF.pas' {frmTermini_GF},
  DataReta in '..\lib\DataReta.pas' {dmReta: TDataModule},
  FormQR_Obrazec_Sava in '..\prijava\FormQR_Obrazec_Sava.pas' {QR_Obrazec_Sava: TQuickRep},
  FormZnekPopust in '..\Odjava\FormZnekPopust.pas' {frmZnekPopust},
  FormQR_SaldoSobe in 'FormQR_SaldoSobe.pas' {QRSaldoSobe},
  FormObroki in '..\Odjava\FormObroki.pas' {frmObroki},
  FormAvansi in '..\Obracun\FormAvansi.pas' {frmAvansi},
  FormQR_DelovniNalog in '..\Obracun\FormQR_DelovniNalog.pas' {frmQR_DerlovniNalog},
  FormQR_RacuniMirovanje in '..\Obracun\FormQR_RacuniMirovanje.pas' {QR_RacuniMirovanje: TQuickRep},
  FormRacunToReta in '..\Odjava\FormRacunToReta.pas' {frmRacunToReta},
  Onity in '..\Recp_skupni\Onity.pas' {Onity_connect},
  FormQR_Kuhinja_Dan in '..\Rec_liste\FormQR_Kuhinja_Dan.pas' {QRKuhinjaDan},
  lcc_enc_TLB in '..\KartPrij\lcc_enc_TLB.pas',
  lcc_enc_test_d3_main in '..\KartPrij\lcc_enc_test_d3_main.pas' {Form_Main},
  FormQR_ZbirKartic in '..\Obracun\FormQR_ZbirKartic.pas' {QRZbirKartic},
  FormSprememba in 'FormSprememba.pas' {frmSprememba},
  FormQR_Sporocila in '..\Belezke\FormQR_Sporocila.pas' {QR_Sporocila: TQuickRep},
  FormQR_StatusiGostov in '..\Rec_liste\FormQR_StatusiGostov.pas' {QRStatusiGostov},
  FormStatusiGostov in '..\Rec_liste\FormStatusiGostov.pas' {frmStatusiGostov},
  FormQR_GibanjeZased in '..\Rec_liste\FormQR_GibanjeZased.pas' {QRGibanjeZased},
  FormIzbiraBox in '..\Recp_skupni\FormIzbiraBox.pas' {frmIzbiraBox},
  DialogBarve in 'DialogBarve.pas' {dlgBarveTabela},
  FormQR_Nocitve_tukaj in '..\Obracun\FormQR_Nocitve_tukaj.pas' {QR_Nocitve_tukaj: TQuickRep},
  FormPromet_TG_TP in '..\Obracun\FormPromet_TG_TP.pas' {frmPromet_TG_TP},
  FormQR_Promet_TG_TP in '..\Obracun\FormQR_Promet_TG_TP.pas' {QR_Promet_TG_TP: TQuickRep},
  FormQR_Statist_SURS in '..\Obracun\FormQR_Statist_SURS.pas' {frmQRStat_SURS},
  FormQR_Racuni_Reprezent in '..\Obracun\FormQR_Racuni_Reprezent.pas' {QR_Racuni_Reprezent: TQuickRep},
  FormListaGostov in '..\prijava\FormListaGostov.pas' {frmListaGostov},
  UnitPrivilegiji in '..\Recp_skupni\UnitPrivilegiji.pas',
  DialogPrioritete_Sifrant in '..\Recp_skupni\DialogPrioritete_Sifrant.pas' {Prioritete},
  FormPrioritete_Sifrant in '..\Recp_skupni\FormPrioritete_Sifrant.pas' {FrmPrioritete_Sifrant},
  FormStat_TG_TP in '..\Obracun\FormStat_TG_TP.pas' {frmStat_TG_TP},
  FormQR_Stat_TG_TP in '..\Obracun\FormQR_Stat_TG_TP.pas' {QR_Stat_tipi_TG_TP: TQuickRep},
  FormPlacAnalizaSob in '..\Obracun\FormPlacAnalizaSob.pas' {frmPlacAnalizaSob},
  FormQR_AnalizaPlacSob in '..\Obracun\FormQR_AnalizaPlacSob.pas' {QR_AnalizaPlacSob: TQuickRep},
  DialogPlahta_DP in 'DialogPlahta_DP.pas' {dlgPlahta_DP},
  VingCard in '..\Recp_skupni\VingCard.pas',
  MetraTCPIP in '..\Recp_skupni\MetraTCPIP.pas',
  FormIzpisRac_U in '..\Odjava\FormIzpisRac_U.pas' {QRListForm},
  inhova in '..\Recp_skupni\inhova.pas',
  FormQR_Racuni_DZ in '..\Obracun\FormQR_Racuni_DZ.pas' {QR_Racuni_DZ: TQuickRep},
  FormDelovniNalogi in '..\Obracun\FormDelovniNalogi.pas' {frmDelovniNalogi},
  FormQR_Avansi in '..\Obracun\FormQR_Avansi.pas' {frmIzpisAvansov},
  FormInternaReal in '..\Obracun\FormInternaReal.pas' {frmInternaReal},
  FormQR_InternaReal in '..\Obracun\FormQR_InternaReal.pas' {frmQR_InternaReal},
  FormBujenje in '..\Belezke\FormBujenje.pas' {frmBujenje},
  FormPrijavaTipi in '..\prijava\FormPrijavaTipi.pas' {frmPrijavaTipi},
  FormListaRacunov in '..\Odjava\FormListaRacunov.pas' {frmListaRacunov},
  FormPromet_tipi_gostov in '..\Obracun\FormPromet_tipi_gostov.pas' {frmPromet_tipi_gostov},
  FormQR_Prom_tipi_gostov in '..\Obracun\FormQR_Prom_tipi_gostov.pas' {QR_Prom_tipi_gostov: TQuickRep},
  FormPozabljeni in '..\Belezke\FormPozabljeni.pas' {frmPozabljeni},
  lcc_web_xxxx0007_TLB in '..\KartPrij\lcc_web_xxxx0007_TLB.pas',
  FormSporocilaPyTV in '..\Belezke\FormSporocilaPyTV.pas' {frmSporocilaPyTV},
  FormDodajSporocila in '..\Belezke\FormDodajSporocila.pas' {frmDodajSporocila},
  FormQR_BlokiraneSobe in '..\Rec_liste\FormQR_BlokiraneSobe.pas' {QRBlokiraneSobe},
  FormQR_RacuniStorno_Vred in '..\Obracun\FormQR_RacuniStorno_Vred.pas' {QR_RacuniStorno_Vred: TQuickRep},
  FormQR_RacuniDolg in '..\Obracun\FormQR_RacuniDolg.pas' {QR_RacuniDolg: TQuickRep},
  FormStat_rezerv in '..\Obracun\FormStat_rezerv.pas' {frmStat_rezerv},
  DialogRezerv_obroki in '..\recepcija\DialogRezerv_obroki.pas' {dlgRezerv_obroki},
  FormSpremeniGeslo in '..\Skupni\FormSpremeniGeslo.pas' {frmSpremeniGeslo},
  FormSobe_tukaj_TG_TP in '..\Obracun\FormSobe_tukaj_TG_TP.pas' {frmSobe_tukaj_TG_TP},
  FormQR_Sobe_tukaj_TG_TP in '..\Obracun\FormQR_Sobe_tukaj_TG_TP.pas' {QR_Sobe_tukaj_TG_TP: TQuickRep},
  DataRezervacije in '..\recepcija\DataRezervacije.pas' {dmGlaveRezervacij: TDataModule},
  DataPrijava in '..\prijava\DataPrijava.pas' {dmPrijave: TDataModule},
  fidKeyCard in '..\Recp_skupni\fidKeyCard.pas' {frmFidKC},
  FormQR_Obrazec_Morje in '..\prijava\FormQR_Obrazec_Morje.pas' {QR_Obrazec_Morje: TQuickRep},
  DialogPlahta in 'DialogPlahta.pas' {dlgPlahta},
  FormGosti_kreditor in '..\Obracun\FormGosti_kreditor.pas' {frmGosti_kreditor},
  FormAnalizaSob in '..\Obracun\FormAnalizaSob.pas' {frmAnalizaSob},
  FormQR_AnalizaSob in '..\Obracun\FormQR_AnalizaSob.pas' {QR_AnalizaSob: TQuickRep},
  FormOpombeCrmGost in 'FormOpombeCrmGost.pas' {frmOpombeCRMGost},
  FormPrenosCrm in 'FormPrenosCrm.pas' {frmPrenosCRM},
  FormNocitve_tukaj_TG_TP in '..\Obracun\FormNocitve_tukaj_TG_TP.pas' {frmNuc_tukaj_TG_TP},
  FormQR_Nocitve_tukaj_TG_TP in '..\Obracun\FormQR_Nocitve_tukaj_TG_TP.pas' {QR_Noc_tukaj_TG_TP: TQuickRep},
  FormDodajPartnerPopusti in '..\recp_base\FormDodajPartnerPopusti.pas' {frmDodajPartner_P},
  FormPartnerPopusti in '..\recp_base\FormPartnerPopusti.pas' {frmPartnerPopusti},
  FormQRPartnerPopusti in '..\recp_base\FormQRPartnerPopusti.pas' {QRPartnerPopust},
  FormQR_ObracTT in '..\Rec_liste\FormQR_ObracTT.pas' {QR_ObracunTT: TQuickRep},
  FormQR_KnjigaGostov in '..\Rec_liste\FormQR_KnjigaGostov.pas' {QRKnjigaGostov},
  FormRezerv_kreditor in '..\Obracun\FormRezerv_kreditor.pas' {frmRezerv_kreditor},
  FormPonudbe in 'FormPonudbe.pas' {frmPonudbe},
  FormQR_Racuni_popusti in '..\Obracun\FormQR_Racuni_popusti.pas' {QR_Racuni_popusti: TQuickRep},
  FormCitanjeOsebe in '..\Skupni\FormCitanjeOsebe.pas' {FrmCitanjeOsebe},
  FormCitanjeOsebeAd in '..\Skupni\FormCitanjeOsebeAd.pas' {FrmCitanjeOsebeAd},
  FormQR_RacuniStorno in '..\Obracun\FormQR_RacuniStorno.pas' {QR_RacuniStorno: TQuickRep},
  FormOpomba in '..\Odjava\FormOpomba.pas' {frmOpomba},
  FormFlash in '..\Obracun\FormFlash.pas' {frmFlash},
  FormQR_Rezerv_kreditor in '..\Obracun\FormQR_Rezerv_kreditor.pas' {QR_Rezerv_kreditor: TQuickRep},
  FormProm_kreditor in '..\Obracun\FormProm_kreditor.pas' {frmProm_kreditor},
  FormQR_Prom_kreditor in '..\Obracun\FormQR_Prom_kreditor.pas' {QR_Prom_kreditor: TQuickRep},
  DataAIOsnova in '..\Skupni\DataAIOsnova.pas' {dmAIOsnova: TDataModule},
  FormDodaj_Placilo in '..\Odjava\FormDodaj_Placilo.pas' {frmDodaj_Placilo},
  FormBallyGost in '..\Odjava\FormBallyGost.pas' {frmBallyGost},
  FormQR_mBill in '..\Odjava\FormQR_mBill.pas' {frmQR_mBill},
  FormWIFI_kupon in '..\Recp_skupni\FormWIFI_kupon.pas' {frmWIFI_kupon},
  TMDataM in '..\lib\TMDataM.pas' {MDataModule: TDataModule},
  FormIzpisAvRacuna in '..\recepcija\FormIzpisAvRacuna.pas' {frmIzpisAvRacuna},
  FormIzpisRezervacij in '..\recepcija\FormIzpisRezervacij.pas' {frmIzpisRezervacij},
  DataWIFI in '..\Recp_skupni\DataWIFI.pas' {dmWIFI: TDataModule},
  FormHIToseba_nalepka in '..\Recp_skupni\FormHIToseba_nalepka.pas' {frmHIToseba_nalepka},
  FormQR_CrmIzjava in '..\prijava\FormQR_CrmIzjava.pas' {frmCrmIzjava},
  DataZasedenost in 'DataZasedenost.pas' {dmZasedenost: TDataModule},
  FormBlokiraneSobe in '..\Rec_liste\FormBlokiraneSobe.pas' {frmBlokiraneSobe},
  unittiskalnik in '..\Odjava\unittiskalnik.pas',
  FormOpraviTiskanje in '..\Odjava\FormOpraviTiskanje.pas' {frmOpraviTiskanje},
  FormInfoBon in 'FormInfoBon.pas' {frmInfoBon},
  FormSobeRajoni in 'FormSobeRajoni.pas' {frmSobeRajoni},
  FormVoucher in '..\Recp_skupni\FormVoucher.pas' {frmVocher},
  FormZgodovinaGosta in 'FormZgodovinaGosta.pas' {frmZgodovinaGosta},
  DelphiZXIngQRCode in '..\Skupni\DelphiZXIngQRCode.pas',
  FormListek in '..\Recp_skupni\FormListek.pas' {frmListek},
  FormEmpty in '..\lib\FormEmpty.pas' {frmEmpty},
  AppConsts in '..\lib\AppConsts.pas',
  FormRooming in '..\prijava\FormRooming.pas' {frmRooming},
  DataPogodbe in '..\recepcija\DataPogodbe.pas' {dmPogodbe: TDataModule},
  DataIskanjeGostov in '..\IskanjeGostov\DataIskanjeGostov.pas' {dmIskanjeGostov: TDataModule},
  FormIskanjeGostov in '..\IskanjeGostov\FormIskanjeGostov.pas' {frmIskanjeGostov},
  UnitGost in '..\IskanjeGostov\UnitGost.pas',
  FormZdruzevanjeGostov in '..\IskanjeGostov\FormZdruzevanjeGostov.pas' {frmZdruzevanjeGostov},
  FormImpulziDS in '..\prijava\FormImpulziDS.pas' {frmImpulziDS},
  FormZasedenost in 'FormZasedenost.pas' {frmZasedenost},
  SALTOConnector in '..\salto\SALTOConnector.pas' {modulSALTO},
  DialogPogodba_rec in '..\recepcija\DialogPogodba_rec.pas' {dlgPogodba},
  FormRoomingRez in '..\recepcija\FormRoomingRez.pas' {frmRoomingRez},
  FinGlob in '..\recepcija\FinGlob.pas',
  FormPog_Pavsali in '..\recepcija\FormPog_Pavsali.pas' {frmPog_Pavsali},
  FormRezervAvans in '..\recepcija\FormRezervAvans.pas' {frmAvans},
  FormIzpisPogodba in '..\recepcija\FormIzpisPogodba.pas' {frmQRIzpisPogodba},
  FormQR_Delfin_poloznica_UPN_QR in '..\recepcija\FormQR_Delfin_poloznica_UPN_QR.pas' {QR_Delfin_Poloznica_upn_qr: TQuickRep},
  FormQR_Delfin_poloznica in '..\recepcija\FormQR_Delfin_poloznica.pas' {QR_Delfin_Poloznica: TQuickRep},
  DataNapotnice in '..\recepcija\DataNapotnice.pas' {dmNapotnice: TDataModule},
  DataAINapotnice in '..\recepcija\DataAINapotnice.pas' {dmAINapotnice: TDataModule},
  FormIzpisPogodb in '..\recepcija\FormIzpisPogodb.pas' {frmIzpisPogodb},
  FormQR_Blokirane in '..\recepcija\FormQR_Blokirane.pas' {QRBlokirane},
  FormIzpisNapotnic in '..\recepcija\FormIzpisNapotnic.pas' {frmIzpisNapotnic},
  FormNapotnice in '..\recepcija\FormNapotnice.pas' {frmNapotnice},
  FormDodajNapotnico in '..\recepcija\FormDodajNapotnico.pas' {frmDodajNapotnico},
  BazeROS in '..\skupniNew\BazeROS.pas' {dmBazeRos: TDataModule},
  DataOsnova in '..\lib\DataOsnova.pas' {dmOsnova: TDataModule},
  FormTerminiDragon in '..\recepcija\FormTerminiDragon.pas' {frmTerminiDragon},
  Vcl.Themes,
  Vcl.Styles,
  FormKomunikacija in '..\KartPrij\FormKomunikacija.pas' {frmKomunikacija},
  ROS_Interceptor_TCategoryPanel in 'ROS_Controls\ROS_Interceptor_TCategoryPanel.pas',
  FormGostObvescanja in '..\Skupni\FormGostObvescanja.pas' {frmGostObvescanja},
  FormNeplacaneDS in '..\Odjava\FormNeplacaneDS.pas' {frmNeplacDS},
  messagingHis in '..\Recp_skupni\messagingHis.pas' {frmMessaging},
  Bcrypt in '..\Skupni\Bcrypt.pas',
  FormQR_Delfin_poloznica_upn in '..\recepcija\FormQR_Delfin_poloznica_upn.pas' {QR_Delfin_Poloznica_upn: TQuickRep},
  MenuRezvSV in 'MenuRezvSV.pas' {frmMenuRezvSV},
  qrprev in '..\QrPrev102\qrprev.pas' {QRStandardPreview},
  DialogRezerv_alarmi in '..\recepcija\DialogRezerv_alarmi.pas' {dlgRezerv_alarmi},
  DialogHotel in 'DialogHotel.pas' {dlgHotel},
  FormStopBooking in '..\recepcija\FormStopBooking.pas' {frmStopBooking},
  FormRezerv_poloznica in '..\recepcija\FormRezerv_poloznica.pas' {frmRezerv_poloznica},
  UmBills in '..\Odjava\UmBills.pas',
  FormQR_Slip in '..\Odjava\FormQR_Slip.pas' {frmQR_Slip},
  DialogPlahtaKreditor in 'DialogPlahtaKreditor.pas' {frmPlahtaKreditor},
  FormPristopnica in '..\Skupni\FormPristopnica.pas' {frmPristopnica},
  FormNapaka in 'FormNapaka.pas' {frmNapaka},
  FormKuhinja in '..\Rec_liste\FormKuhinja.pas' {frmKuhinja},
  FormQR_Kuhinja in '..\Rec_liste\FormQR_Kuhinja.pas' {QRKuhinja},
  FormQR_Kuhinja_ZKV in '..\Rec_liste\FormQR_Kuhinja_ZKV.pas' {QRKuhinja_ZKV},
  FormRCG_case in '..\recepcija\FormRCG_case.pas' {frmRCG_case},
  DataROpomba in 'C:\xeros\Opombe\DataROpomba.pas' {dmROpombe: TDataModule},
  FormROpombe in 'C:\xeros\Opombe\FormROpombe.pas' {frmROpombe},
  DialogROpombe in 'C:\xeros\Opombe\DialogROpombe.pas' {dlgROpombe},
  FormTerminiZdravnik in '..\recepcija\FormTerminiZdravnik.pas' {frmTerminiZdravnik},
  UnitRezervacijaPosebnegaProstora in '..\Recp_skupni\UnitRezervacijaPosebnegaProstora.pas',
  U_TB in '..\Odjava\U_TB.pas',
  FormTerminiObrokov in '..\prijava\FormTerminiObrokov.pas' {frmTerminiObrokov},
  FormTB in '..\Odjava\FormTB.pas' {frmTB},
  FormStylesRcp in '..\lib\FormStylesRcp.pas' {frmStylesRcp},
  FormRez_TB in 'FormRez_TB.pas' {frmRez_TB},
  FormT_BON in '..\Obracun\FormT_BON.pas' {frmT_BON},
  DataDrzaveSkupni in '..\Skupni\DataDrzaveSkupni.pas' {dmDrzaveSkupni: TDataModule},
  DataOsebniDokumenti in '..\Skupni\DataOsebniDokumenti.pas' {dmOsebniDokumenti: TDataModule},
  FormRooming_Key in '..\prijava\FormRooming_Key.pas' {frmRooming_Key},
  DialogROSifrant in 'C:\xeros\Opombe\DialogROSifrant.pas' {dlgROSifrant},
  DialogRONabor in 'C:\xeros\Opombe\DialogRONabor.pas' {dlgRONabor},
  FormRK in 'FormRK.pas' {frmRK},
  uMetraClient in '..\MetraXML\uMetraClient.pas',
  uPalisada in '..\Rampe\uPalisada.pas',
  DialogPalisada in '..\Rampe\DialogPalisada.pas' {dlgPalisada},
  SMTP in 'C:\xeros\EMail\SMTP.pas',
  DataRezervDokumenti in '..\recepcija\DataRezervDokumenti.pas' {dmRezervDokumenti: TDataModule},
  DialogRezerv_dok in '..\recepcija\DialogRezerv_dok.pas' {dlgRezerv_dok},
  DialogRezerv_dokNast in '..\recepcija\DialogRezerv_dokNast.pas' {dlgRezerv_dokNast},
  FormAddImage in 'C:\xeros\HTMLEditor\FormAddImage.pas' {frmAddImage},
  FormHtmlEditor in 'C:\xeros\HTMLEditor\FormHtmlEditor.pas' {frmHtmlEditor},
  FormHtmlEditorHtmlEdit in 'C:\xeros\HTMLEditor\FormHtmlEditorHtmlEdit.pas' {frmHtmlEdit},
  uSixPayment in '..\SixPay\uSixPayment.pas',
  FormSixTrans in '..\SixPay\FormSixTrans.pas' {frmSixTrans},
  FormBallyPriloga in '..\Odjava\FormBallyPriloga.pas' {frmQR_BallyPriloga},
  FormReportToEmail in '..\Skupni\FormReportToEmail.pas' {frmReportToEmail},
  FormRez_KK in 'FormRez_KK.pas' {frmRez_KK},
  FormDodajRez_KK in 'FormDodajRez_KK.pas' {frmDodajRez_KK},
  FormTipiProstorov_S in '..\Obracun\FormTipiProstorov_S.pas' {frmTipiProstorov_S},
  FormProstori_S in '..\Obracun\FormProstori_S.pas' {frmProstori_S},
  DialogObrokiPrem in '..\prijava\DialogObrokiPrem.pas' {DlgObrokiPrem},
  FormQR_KuhinjaPregled in '..\Rec_liste\FormQR_KuhinjaPregled.pas' {QRKuhinjaPregled},
  FormUvozGosti in '..\recepcija\FormUvozGosti.pas' {frmUvozGosti},
  FormQR_Kuh_Stolpic in '..\Rec_liste\FormQR_Kuh_Stolpic.pas' {QRKuh_stolpic},
  UnitPosiljDok in '..\recepcija\UnitPosiljDok.pas',
  DialogKiosk in '..\prijava\DialogKiosk.pas' {dlgKiosk},
  FormNapitnina in '..\Odjava\FormNapitnina.pas' {frmNapitnina},
  FormIceVcl in '..\EcrPayten\FormIceVcl.pas',
  ICE5500Ecr in '..\EcrPayten\ICE5500Ecr.pas',
  ICE5500EcrMain in '..\EcrPayten\ICE5500EcrMain.pas',
  uIrooms2APInet in '..\AdriaElectronics\uIrooms2APInet.pas',
  DataMICE in '..\MICE\DataMICE.pas',
  DialogMiceGl in '..\MICE\DialogMiceGl.pas' {dlgMiceGl},
  DialogMicePlahta in '..\MICE\DialogMicePlahta.pas' {dlgMicePlahta},
  DialogMiceVr in '..\MICE\DialogMiceVr.pas' {dlgMiceVr},
  FormRacunWS in '..\Odjava\FormRacunWS.pas' {frmRacunWS},
  Html2Pdf in 'C:\DelphiComponents\Htm2Pdf\Html2Pdf.pas',
  mORMotReport in 'C:\DelphiComponents\SynPDF\mORMotReport.pas',
  SynCommons in 'C:\DelphiComponents\SynPDF\SynCommons.pas',
  SynCrypto in 'C:\DelphiComponents\SynPDF\SynCrypto.pas',
  SynGdiPlus in 'C:\DelphiComponents\SynPDF\SynGdiPlus.pas',
  SynLZ in 'C:\DelphiComponents\SynPDF\SynLZ.pas',
  SynPdf in 'C:\DelphiComponents\SynPDF\SynPdf.pas',
  SynTable in 'C:\DelphiComponents\SynPDF\SynTable.pas',
  SynZip in 'C:\DelphiComponents\SynPDF\SynZip.pas',
  AlphaBlendUn in 'C:\DelphiComponents\HtmlViewer11.10\source\AlphaBlendUn.pas',
  BegaHtmlPrintPreviewForm in 'C:\DelphiComponents\HtmlViewer11.10\source\BegaHtmlPrintPreviewForm.pas',
  BegaMetaFilePrinter in 'C:\DelphiComponents\HtmlViewer11.10\source\BegaMetaFilePrinter.pas',
  BegaPreview in 'C:\DelphiComponents\HtmlViewer11.10\source\BegaPreview.pas' {BegaCustomPreviewFrame: TFrame},
  BegaPreviewForm in 'C:\DelphiComponents\HtmlViewer11.10\source\BegaPreviewForm.pas' {BegaCustomPrintPreviewForm},
  BegaPreviewPanel in 'C:\DelphiComponents\HtmlViewer11.10\source\BegaPreviewPanel.pas',
  BegaScrollBox in 'C:\DelphiComponents\HtmlViewer11.10\source\BegaScrollBox.pas',
  BegaZoom in 'C:\DelphiComponents\HtmlViewer11.10\source\BegaZoom.pas',
  BuffConv in 'C:\DelphiComponents\HtmlViewer11.10\source\BuffConv.pas',
  BuffConvArrays in 'C:\DelphiComponents\HtmlViewer11.10\source\BuffConvArrays.pas',
  DitherUnit in 'C:\DelphiComponents\HtmlViewer11.10\source\DitherUnit.pas',
  FramBrwz in 'C:\DelphiComponents\HtmlViewer11.10\source\FramBrwz.pas',
  FrameViewerReg in 'C:\DelphiComponents\HtmlViewer11.10\source\FrameViewerReg.pas',
  framview in 'C:\DelphiComponents\HtmlViewer11.10\source\framview.pas',
  GDIPL2A in 'C:\DelphiComponents\HtmlViewer11.10\source\GDIPL2A.pas',
  HSLUtils in 'C:\DelphiComponents\HtmlViewer11.10\source\HSLUtils.pas',
  HtmlBuffer in 'C:\DelphiComponents\HtmlViewer11.10\source\HtmlBuffer.pas',
  HtmlCaches in 'C:\DelphiComponents\HtmlViewer11.10\source\HtmlCaches.pas',
  HtmlFonts in 'C:\DelphiComponents\HtmlViewer11.10\source\HtmlFonts.pas',
  htmlgif1 in 'C:\DelphiComponents\HtmlViewer11.10\source\htmlgif1.pas',
  HTMLGif2 in 'C:\DelphiComponents\HtmlViewer11.10\source\HTMLGif2.pas',
  HtmlGlobals in 'C:\DelphiComponents\HtmlViewer11.10\source\HtmlGlobals.pas',
  HtmlImages in 'C:\DelphiComponents\HtmlViewer11.10\source\HtmlImages.pas',
  Htmlsbs1 in 'C:\DelphiComponents\HtmlViewer11.10\source\Htmlsbs1.pas',
  HTMLSubs in 'C:\DelphiComponents\HtmlViewer11.10\source\HTMLSubs.pas',
  HtmlSymb in 'C:\DelphiComponents\HtmlViewer11.10\source\HtmlSymb.pas',
  HTMLUn2 in 'C:\DelphiComponents\HtmlViewer11.10\source\HTMLUn2.pas',
  htmlview in 'C:\DelphiComponents\HtmlViewer11.10\source\htmlview.pas',
  MetaFilePrinter in 'C:\DelphiComponents\HtmlViewer11.10\source\MetaFilePrinter.pas',
  msimg32 in 'C:\DelphiComponents\HtmlViewer11.10\source\msimg32.pas',
  ReadHTML in 'C:\DelphiComponents\HtmlViewer11.10\source\ReadHTML.pas',
  StylePars in 'C:\DelphiComponents\HtmlViewer11.10\source\StylePars.pas',
  StyleTypes in 'C:\DelphiComponents\HtmlViewer11.10\source\StyleTypes.pas',
  StyleUn in 'C:\DelphiComponents\HtmlViewer11.10\source\StyleUn.pas',
  UrlConn in 'C:\DelphiComponents\HtmlViewer11.10\source\UrlConn.pas',
  URLSubs in 'C:\DelphiComponents\HtmlViewer11.10\source\URLSubs.pas',
  vwPrint in 'C:\DelphiComponents\HtmlViewer11.10\source\vwPrint.pas',
  HtmlPrinter in 'C:\DelphiComponents\HtmlViewer11.10\source\HtmlPrinter.pas',
  FormOpombaKK in 'FormOpombaKK.pas' {frmOpombaKK},
  RFISK in '..\lib\RFISK.pas',
  uServiceProvider in '..\lib\uServiceProvider.pas',
  uSoapManager in '..\lib\uSoapManager.pas',
  service1 in '..\lib\service1.pas',
  TimApi in '..\SixPay\TimApi.pas',
  TimLogic in '..\SixPay\TimLogic.pas',
  uEcrPaymentController in '..\EcrPayten\uEcrPaymentController.pas',
  uEcrPaymentDlgVcl in '..\EcrPayten\uEcrPaymentDlgVcl.pas' {frmEcrPaymentVcl},
  uEcrProtocol in '..\EcrPayten\uEcrProtocol.pas',
  uEcrTransport in '..\EcrPayten\uEcrTransport.pas',
  uEmvUtils in '..\EcrPayten\uEmvUtils.pas',
  uEcrConsts in '..\EcrPayten\uEcrConsts.pas';

{$SetPEFlags IMAGE_FILE_REMOVABLE_RUN_FROM_SWAP}
{$R *.RES}

begin
  AboutBox := TAboutBox.Create(Application);
  Application.Title := 'RECEPCIJA';
  Application.Initialize;
  AboutBox.Show;
  AboutBox.Update;
  AboutBox.pr.max:=8;
  AboutBox.pr.StepBy(1);
  Application.CreateForm(TfrmRecpMain, frmRecpMain);
  Application.CreateForm(TdmBazeRos, dmBazeRos);
  Application.CreateForm(TdmAIGosti, dmAIGosti);
  Application.CreateForm(TdmGosti, dmGosti);
  Application.CreateForm(TfrmStopBooking, frmStopBooking);
  Application.CreateForm(TfrmRezerv_poloznica, frmRezerv_poloznica);
  Application.CreateForm(TfrmPlahtaKreditor, frmPlahtaKreditor);
  Application.CreateForm(TfrmNapaka, frmNapaka);
  Application.CreateForm(TfrmRCG_case, frmRCG_case);
  Application.CreateForm(TfrmTB, frmTB);
  Application.CreateForm(TfrmStylesRcp, frmStylesRcp);
  Application.CreateForm(TfrmRez_TB, frmRez_TB);
  Application.CreateForm(TdmDrzaveSkupni, dmDrzaveSkupni);
  Application.CreateForm(TdmOsebniDokumenti, dmOsebniDokumenti);
  Application.CreateForm(TfrmRooming_Key, frmRooming_Key);
  Application.CreateForm(TdlgROSifrant, dlgROSifrant);
  Application.CreateForm(TdlgRONabor, dlgRONabor);
  Application.CreateForm(TfrmRK, frmRK);
  Application.CreateForm(TdlgPalisada, dlgPalisada);
  Application.CreateForm(TdmRezervDokumenti, dmRezervDokumenti);
  Application.CreateForm(TdlgRezerv_dok, dlgRezerv_dok);
  Application.CreateForm(TfrmAddImage, frmAddImage);
  Application.CreateForm(TfrmHtmlEditor, frmHtmlEditor);
  Application.CreateForm(TfrmHtmlEdit, frmHtmlEdit);
  Application.CreateForm(TfrmReportToEmail, frmReportToEmail);
  Application.CreateForm(TfrmTipiProstorov_S, frmTipiProstorov_S);
  Application.CreateForm(TfrmProstori_S, frmProstori_S);
  Application.CreateForm(TDlgObrokiPrem, DlgObrokiPrem);
  Application.CreateForm(TfrmNapitnina, frmNapitnina);
  Application.CreateForm(TfrmRacunWS, frmRacunWS);
  Application.CreateForm(TfrmOpombaKK, frmOpombaKK);
  //Application.CreateForm(TfrmUvozGosti, frmUvozGosti);
  //Application.CreateForm(TdlgRezerv_dokNast, dlgRezerv_dokNast);
  AboutBox.pr.StepBy(1);
  Application.CreateForm(TdmPrevod, dmPrevod);
  Application.CreateForm(TdmSQL, dmSQL);
  Application.CreateForm(TdlgOsnova, dlgOsnova);
  Application.CreateForm(TDlgBarveTabela, DlgBarveTabela);
  Application.CreateForm(TfrmPodatkiSobe, frmPodatkiSobe);
  Application.CreateForm(TdlgPlahta, dlgPlahta);
  Application.CreateForm(TfrmZasedenostSobe, frmZasedenostSobe);
  Application.CreateForm(TdmCheckPTT, dmCheckPTT);
  Application.CreateForm(TdmAI_Rac, dmAI_Rac);
  AboutBox.pr.StepBy(1);
  Application.CreateForm(TdmRecpGlob, dmRecpGlob);
  Application.CreateForm(TfrmMenuRezvSV, frmMenuRezvSV);
  TStyleManager.TrySetStyle(DefaultTheme);
  Application.CreateForm(TdmKronologija, dmKronologija);
  Application.CreateForm(TdmStor_Cenik, dmStor_Cenik);
  Application.CreateForm(TdmProstori, dmProstori);
  Application.CreateForm(TdmReta, dmReta);
  Application.CreateForm(TdmOdjava, dmOdjava);
  Application.CreateForm(TdmPartner, dmPartner);
  Application.CreateForm(TfrmOdjava, frmOdjava);
  Application.CreateForm(TfrmDodajStor, frmDodajStor);
  AboutBox.pr.StepBy(1);
  Application.CreateForm(TfrmPlacila, frmPlacila);
  Application.CreateForm(TQRListForm, QRListForm);
  Application.CreateForm(TQRListFormIT, QRListFormIT);
  Application.CreateForm(TQRDeliRacForm, QRDeliRacForm);
  Application.CreateForm(TfrmGostjeVSobi, frmGostjeVSobi);
  Application.CreateForm(TfrmNosilec, frmNosilec);
  Application.CreateForm(TfrmDelitev, frmDelitev);
  Application.CreateForm(TfrmPovezave, frmPovezave);
  Application.CreateForm(TfrmRacuni, frmRacuni);
  AboutBox.pr.StepBy(1);
  Application.CreateForm(TdmTecaji, dmTecaji);
  Application.CreateForm(TfrmPotrdiBox, frmPotrdiBox);
  Application.CreateForm(TdmAIOsnovaSeq, dmAIOsnovaSeq);
  Application.CreateForm(TdmAIOsnovaSeqRCP, dmAIOsnovaSeqRCP);
//  Application.CreateForm(TdmAIGosti, dmAIGosti);
//  Application.CreateForm(TdmGosti, dmGosti);
  Application.CreateForm(TdlgGostiHitro, dlgGostiHitro);
  Application.CreateForm(TdlgGosti, dlgGosti);
  Application.CreateForm(TfrmIzbiraStoritev, frmIzbiraStoritev);
  AboutBox.pr.StepBy(1);
  Application.CreateForm(TdmAITelPrij, dmAITelPrij);
  Application.CreateForm(TdmPrijave, dmPrijave);
  Application.CreateForm(TdmPremestitve, dmPremestitve);
  Application.CreateForm(TdmAIKartPrij, dmAIKartPrij);
  Application.CreateForm(TfrmFidKC, frmFidKC);
  Application.CreateForm(TdmKartPrij, dmKartPrij);
  Application.CreateForm(TMainForm, MainForm);
  Application.CreateForm(TdlgPrijave, dlgPrijave);
  Application.CreateForm(TDlgSpoli, DlgSpoli);
  Application.CreateForm(TfrmDelamPozor, frmDelamPozor);
  Application.CreateForm(TfrmSQL, frmSQL);
  Application.CreateForm(TfrmPrenos, frmPrenos);
  Application.CreateForm(TfrmPrenosREZ, frmPrenosREZ);
  AboutBox.pr.StepBy(1);
  Application.CreateForm(TdlgSelitevObrata, dlgSelitevObrata);
  Application.CreateForm(TfrmPrijavaTipi, frmPrijavaTipi);
  Application.CreateForm(TdmObracun, dmObracun);
  Application.CreateForm(TfrmObracun, frmObracun);
  Application.CreateForm(TfrmDatumObr, frmDatumObr);
  Application.CreateForm(TfrmOdDoDatum, frmOdDoDatum);
  Application.CreateForm(TfrmStatistikaMain, frmStatistikaMain);
  Application.CreateForm(TdmListe, dmListe);
  Application.CreateForm(TfrmRecListe, frmRecListe);
  AboutBox.pr.StepBy(1);
  Application.CreateForm(TdmAIBujenje, dmAIBujenje);
  Application.CreateForm(TdmAIPozab, dmAIPozab);
  Application.CreateForm(TdmAISporoc, dmAISporoc);
  Application.CreateForm(TdmAIDepo, dmAIDepo);
  Application.CreateForm(TdmBelezke, dmBelezke);
  Application.CreateForm(TfrmBelezke, frmBelezke);
  Application.CreateForm(TfrmMenuRcp, frmMenuRcp);
  AboutBox.pr.StepBy(1);
  Application.CreateForm(TOnity_connect, Onity_connect);
  Application.CreateForm(TfrmIzbiraBox, frmIzbiraBox);
  Application.CreateForm(TfrmListaRacunov, frmListaRacunov);
  Application.CreateForm(TQR_ObracunTT, QR_ObracunTT);
  Application.CreateForm(TFrmCitanjeOsebe, FrmCitanjeOsebe);
  Application.CreateForm(TFrmCitanjeOsebeAd, FrmCitanjeOsebeAd);
  Application.CreateForm(TfrmOpomba, frmOpomba);
  Application.CreateForm(TdmAIOsnova, dmAIOsnova);
  AboutBox.pr.StepBy(1);
  Application.CreateForm(TfrmDodaj_Placilo, frmDodaj_Placilo);
  Application.CreateForm(TfrmBallyGost, frmBallyGost);
  Application.CreateForm(TdmWIFI, dmWIFI);
  Application.CreateForm(TdmZasedenost, dmZasedenost);
  Application.CreateForm(TfrmOpraviTiskanje, frmOpraviTiskanje);
//  Application.CreateForm(TdmOpombe, dmOpombe);
//  Application.CreateForm(TdlgOpombe, dlgOpombe);
  Application.CreateForm(TdmIskanjeGostov, dmIskanjeGostov);
  Application.CreateForm(TfrmIskanjeGostov, frmIskanjeGostov);
  Application.CreateForm(TfrmZasedenost, frmZasedenost);
  Application.CreateForm(TdlgPogodba, dlgPogodba);
  AboutBox.pr.StepBy(1);
  Application.CreateForm(TfrmRoomingRez, frmRoomingRez);
  Application.CreateForm(TfrmPog_Pavsali, frmPog_Pavsali);
  Application.CreateForm(TfrmAvans, frmAvans);
  Application.CreateForm(TfrmQRIzpisPogodba, frmQRIzpisPogodba);
  Application.CreateForm(TfrmTerminiZdravnik, frmTerminiZdravnik);
  Application.CreateForm(TdmAINapotnice, dmAINapotnice);
  Application.CreateForm(TfrmIzpisPogodb, frmIzpisPogodb);
  Application.CreateForm(TQRBlokirane, QRBlokirane);
  Application.CreateForm(TfrmTerminiDragon, frmTerminiDragon);
  Application.CreateForm(TfrmKomunikacija, frmKomunikacija);
  Application.CreateForm(TfrmGostObvescanja, frmGostObvescanja);
  Application.CreateForm(TfrmNeplacDS, frmNeplacDS);
  Application.CreateForm(TdlgRezerv_alarmi, dlgRezerv_alarmi);
  AboutBox.pr.StepBy(1);
  Application.CreateForm(TdlgPlahta_DP, dlgPlahta_DP);
  Application.CreateForm(TdlgHotel, dlgHotel);
  Application.CreateForm(TfrmNeplacDS, frmNeplacDS);
  Application.CreateForm(TfrmStopBooking, frmStopBooking);
  if PisiSALTO_prm then
    Application.CreateForm(TmodulSALTO, modulSALTO);

  if MICE_funkcija then
  begin
    Application.CreateForm(TdmMICE, dmMICE);
    Application.CreateForm(TdlgMiceGl, dlgMiceGl);
    Application.CreateForm(TdlgMicePlahta, dlgMicePlahta);
    Application.CreateForm(TdlgMiceVr, dlgMiceVr);

//    if not Assigned(dmMICE) then dmMICE := TdmMICE.Create(Self);
//    if not Assigned(dlgMiceGl) then dlgMiceGl := TdlgMiceGl.Create(Self);
//    if not Assigned(dlgMiceVr) then dlgMiceVr := TdlgMiceVr.Create(Self);
//    if not Assigned(dlgMicePlahta) then dlgMicePlahta := TdlgMicePlahta.Create(Self);
  end;

  Prevedi_vse_forme(18);

  AboutBox.Hide;
  Application.Run;

(*  if FDprijava then Begin
    if not frmcitanjeosebeAD.PrecitajOsebo(appglob.Uporabnik) then
      Application.Terminate
    else
      Application.Run;
  end
  else begin
    if not frmCitanjeOsebe.PrecitajOsebo(appglob.Uporabnik,Preverigeslo_prm) then
      Application.Terminate
    else
      Application.Run;
  end;
(*
  if not dmPrijava.Prijava then
     Application.Terminate
  else
    Application.Run;
    *)
end.

