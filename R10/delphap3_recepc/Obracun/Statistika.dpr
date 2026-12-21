program Statistika;

uses
  Forms,
  DataObracun in 'DataObracun.pas' {dmObracun: TDataModule},
  FormIzbiraOdDoDatuma in 'FormIzbiraOdDoDatuma.pas' {frmOdDoDatum},
  FormIzpisObracuna in 'FormIzpisObracuna.pas' {QRDnevniObrac},
  FormQR_BlagDnev in 'FormQR_BlagDnev.pas' {QR_BlagDnev},
  FormIztrzekReceptor in 'FormIztrzekReceptor.pas' {frmIztrzekReceptor},
  FormStatistika in 'FormStatistika.pas' {frmStatistika},
  FormIztrzek in 'FormIztrzek.pas' {frmIztrzek},
  FormQR_Statistika in 'FormQR_Statistika.pas' {QRStatistika},
  FormQR_IztrReceptor in 'FormQR_IztrReceptor.pas' {QRIztrzekReceptor},
  FormQR_SintetPlacaneStor in 'FormQR_SintetPlacaneStor.pas' {QRSintetPlacaneStor},
  FormIzbiraDatuma in 'FormIzbiraDatuma.pas' {frmDatumObr},
  FormQR_PeriodObrac in 'FormQR_PeriodObrac.pas' {QRPeriodObrac},
  FormAvansi in 'FormAvansi.pas' {frmAvansi},
  FormStanjeGostov in 'FormStanjeGostov.pas' {frmStanjeGostov},
  FormQR_StanjeGostov in 'FormQR_StanjeGostov.pas' {QRStanjeGostov},
  FormBonus_posredniki in 'FormBonus_posredniki.pas' {frmBonus_posredniki},
  FormQR_Statist_SURS in 'FormQR_Statist_SURS.pas' {frmQRStat_SURS},
  FormKronolog in 'FormKronolog.pas' {frmKronologija},
  FormZasedenost_noci in 'FormZasedenost_noci.pas' {frmZasedenost_N},
  FormQR_Zasedenost_noci in 'FormQR_Zasedenost_noci.pas' {QRZasedenost_noci},
  FormZasedenost_sobe in 'FormZasedenost_sobe.pas' {frmZasedenost_S},
  FormQR_Zasedenost_sobe in 'FormQR_Zasedenost_sobe.pas' {QRZasedenost_sobe},
  FormQR_IztrzekReceptorjev in 'FormQR_IztrzekReceptorjev.pas' {QRIztrzekReceprotjev},
  FormQR_ZbirnikRacZZZS in 'FormQR_ZbirnikRacZZZS.pas' {frmQR_ZbirnikRacZZZS},
  OdjavaGlob in '..\Recp_skupni\OdjavaGlob.pas',
  DataSQL in '..\lib\DataSQL.pas' {dmSQL: TDataModule},
  DataRec_init in '..\Recp_skupni\DataRec_init.pas' {dmRec_init: TDataModule},
  DataProstori in '..\Recp_skupni\DataProstori.pas' {dmProstori: TDataModule},
  DataStor_Cenik in '..\Recp_skupni\DataStor_Cenik.pas' {dmStor_Cenik: TDataModule},
  FormStatistikaMain in 'FormStatistikaMain.pas' {frmStatistikaMain},
  FormQR_PeriodObracApart in 'FormQR_PeriodObracApart.pas' {QR_PeriodObrApart: TQuickRep},
  FormAnaliticniRacuni in 'FormAnaliticniRacuni.pas' {frmAnaliticniRacuni},
  FormQR_AnaliticniRacuni in 'FormQR_AnaliticniRacuni.pas' {frmQR_AnaliticniRacuni},
  DataTecaji in '..\Recp_skupni\DataTecaji.pas' {dmTecaji: TDataModule},
  Appglob in '..\lib\Appglob.pas',
  FormQR_ZbirKred in 'FormQR_ZbirKred.pas' {QRZbirKred},
  FormStat_gosti in 'FormStat_gosti.pas' {frmStat_gosti},
  FormQR_Prijava_popusti in 'FormQR_Prijava_popusti.pas' {QR_Prijava_popusti: TQuickRep},
  FormStat_rezerv in 'FormStat_rezerv.pas' {frmStat_rezerv},
  FormStat_ProstoriStoritve in 'FormStat_ProstoriStoritve.pas' {frmStat_ProstoriStoritve},
  FormPromet_tipi_gostov in 'FormPromet_tipi_gostov.pas' {frmPromet_tipi_gostov},
  UnitListeREC in '..\Skupni\UnitListeREC.pas',
  FormQR_PlacaneStor in 'FormQR_PlacaneStor.pas' {QRPlacaneStor},
  FormGosti_kreditor in 'FormGosti_kreditor.pas' {frmGosti_kreditor},
  FormAnaliza_kreditor in 'FormAnaliza_kreditor.pas' {frmAnaliza_kreditor},
  FormQR_Stat_Gosti in 'FormQR_Stat_Gosti.pas' {QR_Stat_gosti: TQuickRep},
  Global_params in '..\Recp_skupni\Global_params.pas',
  UnitKonvertSQL in '..\lib\UnitKonvertSQL.pas',
  FormQR_Realizacija_kreditor in 'FormQR_Realizacija_kreditor.pas' {QR_Realizacija_kreditor: TQuickRep},
  FormNocitve_tukaj in 'FormNocitve_tukaj.pas' {frmNocitve_tukaj},
  FormQR_Stat_TG_TP in 'FormQR_Stat_TG_TP.pas' {QR_Stat_tipi_TG_TP: TQuickRep},
  FormQR_ZbirnikRac in 'FormQR_ZbirnikRac.pas' {frmQR_ZbirnikRac},
  InitStatistika in 'InitStatistika.pas',
  FormDelamPozor in '..\Recp_skupni\FormDelamPozor.pas' {frmDelamPozor},
  AsciiStandard in '..\Recp_skupni\AsciiStandard.pas',
  FormQR_FinPromet in 'FormQR_FinPromet.pas' {QR_FinPromet: TQuickRep},
  FormPrijave_Rezerv in 'FormPrijave_Rezerv.pas' {frmPrijave_Rezerv},
  FormProm_kreditor in 'FormProm_kreditor.pas' {frmProm_kreditor},
  FormRealizacija_kreditor in 'FormRealizacija_kreditor.pas' {frmRealizacija_kreditor},
  FormQR_Prom_tipi_gostov in 'FormQR_Prom_tipi_gostov.pas' {QR_Prom_tipi_gostov: TQuickRep},
  FormQR_PlacStorPoPlacilih in 'FormQR_PlacStorPoPlacilih.pas' {QRPlacStorPoPlacilih},
  FormQRPrijave_Rezerv in 'FormQRPrijave_Rezerv.pas' {QRPrijave_Rezerv: TQuickRep},
  FormQR_Analiza_kreditor in 'FormQR_Analiza_kreditor.pas' {QR_Analiza_kreditor: TQuickRep},
  FormQR_AnalizaSob in 'FormQR_AnalizaSob.pas' {QR_AnalizaSob: TQuickRep},
  FormStat_starost_skup in 'FormStat_starost_skup.pas' {frmStat_starost_skupine},
  FormStat_TG_TP in 'FormStat_TG_TP.pas' {frmStat_TG_TP},
  FormQR_Stat_starost_skup in 'FormQR_Stat_starost_skup.pas' {QR_Stat_starost_skup: TQuickRep},
  FormQR_ObracunApart in 'FormQR_ObracunApart.pas' {QRObracunApart},
  FormQR_ZbirKartic in 'FormQR_ZbirKartic.pas' {QRZbirKartic},
  FormQR_Avansi in 'FormQR_Avansi.pas' {frmIzpisAvansov},
  FormQR_RacuniStorno in 'FormQR_RacuniStorno.pas' {QR_RacuniStorno: TQuickRep},
  FormNeplacStor in 'FormNeplacStor.pas' {frmNeplacStor},
  FormQR_Nocitve_tukaj in 'FormQR_Nocitve_tukaj.pas' {QR_Nocitve_tukaj: TQuickRep},
  FormQR_Racuni_popusti in 'FormQR_Racuni_popusti.pas' {QR_Racuni_popusti: TQuickRep},
  FormQR_Prom_kreditor in 'FormQR_Prom_kreditor.pas' {QR_Prom_kreditor: TQuickRep},
  FormQR_AnalitPlacaneStor in 'FormQR_AnalitPlacaneStor.pas' {QRAnalitPlacaneStor},
  FormQR_ObracPenzObr in 'FormQR_ObracPenzObr.pas' {QR_ObracPenzObr: TQuickRep},
  FormQR_AnalizaSalda in 'FormQR_AnalizaSalda.pas' {QR_AnalizaSalda: TQuickRep},
  FormQR_PeriodObracKat in 'FormQR_PeriodObracKat.pas' {QR_PeriodObrKat: TQuickRep},
  DataPrevod in '..\Recp_skupni\DataPrevod.pas' {dmPrevod: TDataModule},
  UnitPrevod in '..\Recp_skupni\UnitPrevod.pas',
  FormIzpisIztrzka in 'FormIzpisIztrzka.pas' {QRIztrzek},
  FormQR_NeplacStor in 'FormQR_NeplacStor.pas' {frmIzpisNeplacStor},
  FormQR_ObracunGast in 'FormQR_ObracunGast.pas' {QR_ObracunGast},
  FormStat_tipi_gostov in 'FormStat_tipi_gostov.pas' {frmStat_tipi_gostov},
  FormQR_Stat_tipi_gostov in 'FormQR_Stat_tipi_gostov.pas' {QR_Stat_tipi_gostov: TQuickRep},
  FormQR_Gosti_kreditor in '..\Odjava\FormQR_Gosti_kreditor.pas' {QR_Gosti_kreditor: TQuickRep},
  FormQR_PeriodRealizac in 'FormQR_PeriodRealizac.pas' {QR_PeriodRealizac: TQuickRep},
  FormAnalizaSob in 'FormAnalizaSob.pas' {frmAnalizaSob},
  FormQR_Stat_rezerv in 'FormQR_Stat_rezerv.pas' {QR_Stat_rezerv: TQuickRep},
  FormPromet_osebje in 'FormPromet_osebje.pas' {frmPrometOsebje},
  FormQR_Promet_osebje in 'FormQR_Promet_osebje.pas' {QR_Promet_osebje: TQuickRep},
  FormQR_Bonus_posredniki in 'FormQR_Bonus_posredniki.pas' {QR_Bonus_posredniki: TQuickRep},
  FormPromet_gosti in 'FormPromet_gosti.pas' {frmPrometGosti},
  FormQR_Promet_gosti in 'FormQR_Promet_gosti.pas' {QR_Promet_gosti: TQuickRep},
  FormQR_PeriodTaks in 'FormQR_PeriodTaks.pas' {QRPeriodTaks: TQuickRep},
  FormSestavljenIzpis in 'FormSestavljenIzpis.pas' {frmSestavljenIzpis},
  FormQRSestavljen in 'FormQRSestavljen.pas' {QRSestavljen: TQuickRep},
  FormQR_ZbirWebPlacil in 'FormQR_ZbirWebPlacil.pas' {QRZbirWebPlacil},
  RecpGlob in '..\recepcija\RecpGlob.pas' {dmRecpGlob: TDataModule},
  FormQR_RacuniMirovanje in 'FormQR_RacuniMirovanje.pas' {QR_RacuniMirovanje: TQuickRep},
  FormAvansniRacuni in 'FormAvansniRacuni.pas' {frmAvansniRacuni},
  FormQR_ObracunApartSobe in 'FormQR_ObracunApartSobe.pas' {QRObracunApartSobe},
  FormRezerv_kreditor in 'FormRezerv_kreditor.pas' {frmRezerv_kreditor},
  FormNocitve_tukaj_TG_TP in 'FormNocitve_tukaj_TG_TP.pas' {frmNuc_tukaj_TG_TP},
  FormQR_Nocitve_tukaj_TG_TP in 'FormQR_Nocitve_tukaj_TG_TP.pas' {QR_Noc_tukaj_TG_TP: TQuickRep},
  FormQR_Statist_SURS_obrati in 'FormQR_Statist_SURS_obrati.pas' {frmQRStat_SURS_obr},
  FormQR_Racuni_DZ in 'FormQR_Racuni_DZ.pas' {QR_Racuni_DZ: TQuickRep},
  FormPlacAnalizaSob in 'FormPlacAnalizaSob.pas' {frmPlacAnalizaSob},
  FormQR_AnalizaPlacSob in 'FormQR_AnalizaPlacSob.pas' {QR_AnalizaPlacSob: TQuickRep},
  FormPromet_TG_TP in 'FormPromet_TG_TP.pas' {frmPromet_TG_TP},
  FormQR_Promet_TG_TP in 'FormQR_Promet_TG_TP.pas' {QR_Promet_TG_TP: TQuickRep},
  FormQR_Racuni_Reprezent in 'FormQR_Racuni_Reprezent.pas' {QR_Racuni_Reprezent: TQuickRep},
  FormInternaReal in 'FormInternaReal.pas' {frmInternaReal},
  FormQR_InternaReal in 'FormQR_InternaReal.pas' {frmQR_InternaReal},
  FormDelovniNalogi in 'FormDelovniNalogi.pas' {frmDelovniNalogi},
  FormQR_DelovniNalog in 'FormQR_DelovniNalog.pas' {frmQR_DerlovniNalog},
  FormPromet_vrsta_plac in 'FormPromet_vrsta_plac.pas' {frmPromet_vrsta_plac},
  FormQR_Prom_vrsta_plac in 'FormQR_Prom_vrsta_plac.pas' {QR_Prom_vrsta_plac: TQuickRep},
  DataGosti in '..\Skupni\DataGosti.pas' {dmGosti: TDataModule},
  DialogGosti in '..\Skupni\DialogGosti.pas' {dlgGosti},
  DialogDodatneStoritve in '..\prijava\DialogDodatneStoritve.pas' {DlgDodatneStoritve},
  DataOsnova in '..\lib\DataOsnova.pas' {dmOsnova: TDataModule},
  DialogDodajStoritev in '..\prijava\DialogDodajStoritev.pas' {DlgDodajStoritev},
  DataPremestitve in '..\prijava\DataPremestitve.pas' {dmPremestitve: TDataModule},
  DataKartPrij in '..\KartPrij\DataKartPrij.pas' {dmKartPrij: TDataModule},
  RecpWord in '..\recepcija\RecpWord.pas',
  MailSlotUtils in '..\Telefon\MailSlotUtils.pas',
  FormQR_RacuniDolg in 'FormQR_RacuniDolg.pas' {QR_RacuniDolg: TQuickRep},
  FormDinamika_noc in 'FormDinamika_noc.pas' {frmDinamika_noc},
  FormCitanjeOsebe in '..\Skupni\FormCitanjeOsebe.pas' {FrmCitanjeOsebe},
  DecisionCubeBugWorkaround in '..\lib\DecisionCubeBugWorkaround.pas',
  FormAnalizaProdSob in 'FormAnalizaProdSob.pas' {frmAnalizaProdSob},
  FormQR_AnalizaProdSob in 'FormQR_AnalizaProdSob.pas' {QR_AnalizaProdSob: TQuickRep},
  FormOpombeCrmGost in '..\Recepc_Main\FormOpombeCrmGost.pas' {frmOpombeCRMGost},
  FormPrazna in '..\lib\FormPrazna.pas' {frmPrazna},
  FormSQL in '..\lib\FormSQL.pas' {frmSQL},
  FormCitanjeOsebeAd in '..\Skupni\FormCitanjeOsebeAd.pas' {FrmCitanjeOsebeAd},
  FormQR_RacuniStorno_Vred in 'FormQR_RacuniStorno_Vred.pas' {QR_RacuniStorno_Vred: TQuickRep},
  UnitPrivilegiji in '..\Recp_skupni\UnitPrivilegiji.pas',
  StrFunc in '..\lib\StrFunc.pas',
  TMDataM in '..\lib\TMDataM.pas' {MDataModule: TDataModule},
  KasaTiskalnik in '..\Odjava\KasaTiskalnik.pas',
  UnitGost in '..\IskanjeGostov\UnitGost.pas',
  DataIskanjeGostov in '..\IskanjeGostov\DataIskanjeGostov.pas' {dmIskanjeGostov: TDataModule},
  FormIskanjeGostov in '..\IskanjeGostov\FormIskanjeGostov.pas' {frmIskanjeGostov},
  SALTOConnector in '..\salto\SALTOConnector.pas' {modulSALTO},
  BazeROS in '..\skupniNew\BazeROS.pas' {dmBazeRos: TDataModule},
  DataNapotnice in '..\recepcija\DataNapotnice.pas' {dmNapotnice: TDataModule},
  Dfvizitk in '..\Recepc_Main\Dfvizitk.pas' {frmVizitka},
  ROS_Interceptor_TCategoryPanel in '..\Recepc_Main\ROS_Controls\ROS_Interceptor_TCategoryPanel.pas',
  Globals in '..\Skupni\Globals.pas',
  FORMIZPISSIFRANTOV in '..\lib\FORMIZPISSIFRANTOV.PAS' {frmIzpisSifrantov},
  DataROpomba in 'C:\xeros\Opombe\DataROpomba.pas' {dmROpombe: TDataModule},
  DialogROSifrant in 'C:\xeros\Opombe\DialogROSifrant.pas' {dlgROSifrant},
  DialogRONabor in 'C:\xeros\Opombe\DialogRONabor.pas' {dlgRONabor},
  DialogROpombe in 'C:\xeros\Opombe\DialogROpombe.pas' {dlgROpombe},
  FormROpombe in 'C:\xeros\Opombe\FormROpombe.pas' {frmROpombe},
  FormStylesRcp in '..\lib\FormStylesRcp.pas' {frmStylesRcp},
  SMTP in 'C:\xeros\EMail\SMTP.pas',
  DataRezervDokumenti in '..\recepcija\DataRezervDokumenti.pas' {dmRezervDokumenti: TDataModule},
  DialogRezerv_dok in '..\recepcija\DialogRezerv_dok.pas' {dlgRezerv_dok},
  DialogRezerv_dokNast in '..\recepcija\DialogRezerv_dokNast.pas' {dlgRezerv_dokNast},
  FormAddImage in 'C:\xeros\HTMLEditor\FormAddImage.pas' {frmAddImage},
  FormHtmlEditor in 'C:\xeros\HTMLEditor\FormHtmlEditor.pas' {frmHtmlEditor},
  FormHtmlEditorHtmlEdit in 'C:\xeros\HTMLEditor\FormHtmlEditorHtmlEdit.pas' {frmHtmlEdit},
  qrprev in '..\QrPrev102\qrprev.pas' {QRStandardPreview},
  uPalisada in '..\Rampe\uPalisada.pas',
  DialogPalisada in '..\Rampe\DialogPalisada.pas' {dlgPalisada},
  uSixPayment in '..\SixPay\uSixPayment.pas',
  FormSixTrans in '..\SixPay\FormSixTrans.pas' {frmSixTrans},
  DataAIOsnovaSeq in '..\Skupni\DataAIOsnovaSeq.pas' {dmAIOsnovaSeq: TDataModule},
  DataKronologija in '..\Skupni\DataKronologija.pas' {dmKronologija: TDataModule},
  uIrooms2ApiNet in '..\AdriaElectronics\uIrooms2ApiNet.pas',
  ICE5500EcrMain in '..\EcrPayten\ICE5500EcrMain.pas',
  FormIceVcl in '..\EcrPayten\FormIceVcl.pas' {FrmIceVcl},
  ICE5500Ecr in '..\EcrPayten\ICE5500Ecr.pas' {$R *.RES},
  RFISK in '..\lib\RFISK.pas',
  uServiceProvider in '..\lib\uServiceProvider.pas',
  uSoapManager in '..\lib\uSoapManager.pas',
  service1 in '..\lib\service1.pas',
  TimApi in '..\SixPay\TimApi.pas',
  TimLogic in '..\SixPay\TimLogic.pas',
  uEcrConsts in '..\EcrPayten\uEcrConsts.pas',
  uEcrPaymentController in '..\EcrPayten\uEcrPaymentController.pas',
  uEcrPaymentDlgVcl in '..\EcrPayten\uEcrPaymentDlgVcl.pas' {frmEcrPaymentVcl},
  uEcrProtocol in '..\EcrPayten\uEcrProtocol.pas',
  uEcrTransport in '..\EcrPayten\uEcrTransport.pas',
  uEmvUtils in '..\EcrPayten\uEmvUtils.pas';

{$R *.RES}

begin
  Vizitka := TfrmVizitka.Create(Application);
  Vizitka.Label2.Caption := 'Statistika';
  Vizitka.Verzija.Caption := 'Razlièica 1.0';
  Vizitka.Show;
  Vizitka.Update;
  Application.Initialize;
  Application.CreateForm(TdmBazeRos, dmBazeRos);
  Application.CreateForm(TdmRec_init, dmRec_init);
  Application.CreateForm(TdmSQL, dmSQL);
  Application.CreateForm(TdmKartPrij, dmKartPrij);
  Application.CreateForm(TdmProstori, dmProstori);
  Application.CreateForm(TdmStor_Cenik, dmStor_Cenik);
  Application.CreateForm(TdmRecpGlob, dmRecpGlob);
  Application.CreateForm(TdmObracun, dmObracun);
  Application.CreateForm(TdmTecaji, dmTecaji);
  Application.CreateForm(TfrmStatistikaMain, frmStatistikaMain);
  Application.CreateForm(TfrmDatumObr, frmDatumObr);
  Application.CreateForm(TfrmOdDoDatum, frmOdDoDatum);
  Application.CreateForm(TfrmDelamPozor, frmDelamPozor);
  Application.CreateForm(TdmPrevod, dmPrevod);
  Application.CreateForm(TdmGosti, dmGosti);
  Application.CreateForm(TdlgGosti, dlgGosti);
  Application.CreateForm(TdmPremestitve, dmPremestitve);
  Application.CreateForm(TFrmCitanjeOsebe, FrmCitanjeOsebe);
  Application.CreateForm(TfrmSQL, frmSQL);
  Application.CreateForm(TFrmCitanjeOsebeAd, FrmCitanjeOsebeAd);
  Application.CreateForm(TdmIskanjeGostov, dmIskanjeGostov);
  Application.CreateForm(TfrmIskanjeGostov, frmIskanjeGostov);
  Application.CreateForm(TdmNapotnice, dmNapotnice);
  Application.CreateForm(TdmROpombe, dmROpombe);
  Application.CreateForm(TdlgROSifrant, dlgROSifrant);
  Application.CreateForm(TfrmStylesRcp, frmStylesRcp);
  Application.CreateForm(TdmAIOsnovaSeq, dmAIOsnovaSeq);
  Application.CreateForm(TdmKronologija, dmKronologija);
  Application.CreateForm(TFrmIceVcl, FrmIceVcl);
  if PisiSALTO_prm then
    Application.CreateForm(TmodulSALTO, modulSALTO);
  Prevedi_vse_forme(19);

  Vizitka.Hide;
  Vizitka.Free;
  Vizitka := nil;
  Application.Run;

end.
