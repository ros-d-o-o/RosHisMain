program Belezke;

uses
  Forms,
  FormBelezke in 'FormBelezke.pas' {frmBelezke},
  FormBujenje in 'FormBujenje.pas' {frmBujenje},
  DataBelezke in 'DataBelezke.pas' {dmBelezke: TDataModule},
  DataSQL in '..\lib\DataSQL.pas' {dmSQL: TDataModule},
  DataAIOsnovaSeq in '..\Skupni\DataAIOsnovaSeq.pas' {dmAIOsnovaSeq: TDataModule},
  DataAutoincBuj in 'DataAutoincBuj.pas' {dmAIBujenje: TDataModule},
  FormDodajBujenje in 'FormDodajBujenje.pas' {frmDodajBujenje},
  FormGostjeVSobi in '..\Odjava\FormGostjeVSobi.pas' {frmGostjeVSobi},
  OdjavaGlob in '..\Recp_skupni\OdjavaGlob.pas',
  FormQR_ListaBujenja in 'FormQR_ListaBujenja.pas' {QR_ListaBujenja: TQuickRep},
  DataRec_init in '..\Recp_skupni\DataRec_init.pas' {dmRec_init: TDataModule},
  MailSlotUtils in '..\Telefon\MailSlotUtils.pas',
  DataCheckPTT in '..\Recp_skupni\DataCheckPTT.pas' {dmCheckPTT: TDataModule},
  Global_params in '..\Recp_skupni\Global_params.pas',
  DataAutoincPozab in 'DataAutoincPozab.pas' {dmAIPozab: TDataModule},
  FormPozabljeni in 'FormPozabljeni.pas' {frmPozabljeni},
  FormDodajPozabljeni in 'FormDodajPozabljeni.pas' {frmDodajPozabljeni},
  DataAutoincSporoc in 'DataAutoincSporoc.pas' {dmAISporoc: TDataModule},
  FormSporocila in 'FormSporocila.pas' {frmSporocila},
  FormDodajSporocila in 'FormDodajSporocila.pas' {frmDodajSporocila},
  FormQR_Sporocila in 'FormQR_Sporocila.pas' {QR_Sporocila: TQuickRep},
  DataAutoincDepo in 'DataAutoincDepo.pas' {dmAIDepo: TDataModule},
  FormDepo in 'FormDepo.pas' {frmDepo},
  FormDodajDepo in 'FormDodajDepo.pas' {frmDodajDepo},
  FormQR_Depo in 'FormQR_Depo.pas' {QR_Depo: TQuickRep},
  Appglob in '..\lib\Appglob.pas',
  KasaTiskalnik in '..\Odjava\KasaTiskalnik.pas',
  InitBelezke in 'InitBelezke.pas',
  DataPrevod in '..\Recp_skupni\DataPrevod.pas' {dmPrevod: TDataModule},
  UnitPrevod in '..\Recp_skupni\UnitPrevod.pas',
  UnitListeREC in '..\Skupni\UnitListeREC.pas',
  DataAITelPrij in '..\Recp_skupni\DataAITelPrij.pas' {dmAITelPrij: TDataModule},
  RecpGlob in '..\recepcija\RecpGlob.pas' {dmRecpGlob: TDataModule},
  FormDodajNapakeSob in 'FormDodajNapakeSob.pas' {frmDodajNapakeSob},
  FormNapakeSob in 'FormNapakeSob.pas' {frmNapakeSob},
  FormQR_NapakeSob in 'FormQR_NapakeSob.pas' {QRNapakeSob},
  FormSporocilaPyTV in 'FormSporocilaPyTV.pas' {frmSporocilaPyTV},
  FormCitanjeOsebe in '..\Skupni\FormCitanjeOsebe.pas' {FrmCitanjeOsebe},
  FormCitanjeOsebeAd in '..\Skupni\FormCitanjeOsebeAd.pas' {FrmCitanjeOsebeAd},
  UnitPrivilegiji in '..\Recp_skupni\UnitPrivilegiji.pas',
  qr4const_SLO in '..\QrPrev\qr4const_SLO.pas',
  qrprev in '..\QrPrev\qrprev.pas' {QRStandardPreview},
  UnitGost in '..\IskanjeGostov\UnitGost.pas',
  DataIskanjeGostov in '..\IskanjeGostov\DataIskanjeGostov.pas' {dmIskanjeGostov: TDataModule},
  FormIskanjeGostov in '..\IskanjeGostov\FormIskanjeGostov.pas' {frmIskanjeGostov},
  BazeROS in '..\skupniNew\BazeROS.pas' {dmBazeRos: TDataModule},
  Facility1_wsdl in '..\Facility\Facility1_wsdl.pas',
  FormOpombeCrmGost in '..\Recepc_Main\FormOpombeCrmGost.pas' {frmOpombeCRMGost},
  FormZgodovinaGosta in '..\Recepc_Main\FormZgodovinaGosta.pas' {frmZgodovinaGosta},
  DialogDodatneStoritve in '..\prijava\DialogDodatneStoritve.pas' {DlgDodatneStoritve},
  FormQR_Obrazec_Sava in '..\prijava\FormQR_Obrazec_Sava.pas' {QR_Obrazec_Sava: TQuickRep},
  FormGostPonudbe in '..\prijava\FormGostPonudbe.pas' {frmGostPonudbe},
  FormQR_Obrazec_Morje in '..\prijava\FormQR_Obrazec_Morje.pas' {QR_Obrazec_Morje: TQuickRep},
  RecpWord in '..\recepcija\RecpWord.pas',
  FormImpulziDS in '..\prijava\FormImpulziDS.pas' {frmImpulziDS},
  FormQR_ImpulziDS in '..\prijava\FormQR_ImpulziDS.pas' {QR_ImpulziDS: TQuickRep},
  FormPrenosNPL in '..\prijava\FormPrenosNPL.pas' {frmPrenos},
  DataPremestitve in '..\prijava\DataPremestitve.pas' {dmPremestitve: TDataModule},
  DialogDodajStoritev in '..\prijava\DialogDodajStoritev.pas' {DlgDodajStoritev},
  DataKartPrij in '..\KartPrij\DataKartPrij.pas' {dmKartPrij: TDataModule},
  lcc_web_xxxx0007_TLB in '..\KartPrij\lcc_web_xxxx0007_TLB.pas',
  FormKomunikacija in '..\KartPrij\FormKomunikacija.pas' {frmKomunikacija},
  SALTOConnector in '..\salto\SALTOConnector.pas' {modulSALTO},
  Lock in '..\KartPrij\Lock.pas',
  lcc_enc_test_d3_main in '..\KartPrij\lcc_enc_test_d3_main.pas' {Form_Main},
  lcc_enc_TLB in '..\KartPrij\lcc_enc_TLB.pas',
  DataAutoincKP in '..\KartPrij\DataAutoincKP.pas' {dmAIKartPrij: TDataModule},
  FormQR_Potrdilo in '..\prijava\FormQR_Potrdilo.pas' {QR_Potrdilo: TQuickRep},
  Rezervacije in '..\recepcija\Rezervacije.pas',
  FormRoomingRez in '..\recepcija\FormRoomingRez.pas' {frmRoomingRez},
  DialogRezervacijeNovo in '..\Rezervacije2017\DialogRezervacijeNovo.pas' {dlgRezervacijeNovo},
  UnitRezervacija in '..\Rezervacije2017\UnitRezervacija.pas',
  ROS_Interceptor_TCategoryPanel in '..\Recepc_Main\ROS_Controls\ROS_Interceptor_TCategoryPanel.pas',
  DataOsnova in '..\lib\DataOsnova.pas' {dmOsnova: TDataModule},
  DataDolocilaOsnova in '..\recepcija\DataDolocilaOsnova.pas' {dmDolocilaOsnova: TDataModule},
  DataDolocila in '..\recepcija\DataDolocila.pas' {dmDolocila: TDataModule},
  DataTipiProstorov in '..\recepcija\DataTipiProstorov.pas' {dmTipiProstorov: TDataModule},
  FormEmpty in '..\lib\FormEmpty.pas' {frmEmpty},
  DIALOGOSNOVA in '..\lib\DIALOGOSNOVA.PAS' {dlgOsnova},
  DialogDolocila in '..\recepcija\DialogDolocila.pas' {dlgDolocila},
  FormQR_Delfin_poloznica_upn in '..\recepcija\FormQR_Delfin_poloznica_upn.pas' {QR_Delfin_Poloznica_upn: TQuickRep},
  DialogRezerv_obroki in '..\recepcija\DialogRezerv_obroki.pas' {dlgRezerv_obroki},
  DialogRezervacije in '..\recepcija\DialogRezervacije.pas' {dlgRezervacije},
  FormTerminiDragon in '..\recepcija\FormTerminiDragon.pas' {frmTerminiDragon},
  DataRezervacije in '..\recepcija\DataRezervacije.pas' {dmGlaveRezervacij: TDataModule},
  DialogKriterijRezervacije in '..\recepcija\DialogKriterijRezervacije.pas' {dlgKriterijRezervacije},
  DataPogodbe in '..\recepcija\DataPogodbe.pas' {dmPogodbe: TDataModule},
  FinGlob in '..\recepcija\FinGlob.pas',
  FormPogPopust in '..\recepcija\FormPogPopust.pas' {frmPogPopust},
  DataValutaIzbira in '..\recepcija\DataValutaIzbira.pas' {dmValutaIzbira: TDataModule},
  DataAIOsnova in '..\Skupni\DataAIOsnova.pas' {dmAIOsnova: TDataModule},
  DataAIPogodbe in '..\recepcija\DataAIPogodbe.pas' {dmAIPogodbe: TDataModule},
  DialogPogodba_rec in '..\recepcija\DialogPogodba_rec.pas' {dlgPogodba},
  DataAIRezervacije in '..\recepcija\DataAIRezervacije.pas' {dmAIRezervacije: TDataModule},
  FormPog_Pavsali in '..\recepcija\FormPog_Pavsali.pas' {frmPog_Pavsali},
  FormRezervAvans in '..\recepcija\FormRezervAvans.pas' {frmAvans},
  FormPlacilaRez in '..\recepcija\FormPlacilaRez.pas' {frmPlacilaRez},
  FormIzpisAvRacuna in '..\recepcija\FormIzpisAvRacuna.pas' {frmIzpisAvRacuna},
  DataPlacilaRez in '..\recepcija\DataPlacilaRez.pas' {dmPlacilaRez: TDataModule},
  recerror in '..\lib\recerror.pas' {ReconcileErrorForm},
  DataSobeRezervacije in '..\recepcija\DataSobeRezervacije.pas' {dmSobeRezervacije: TDataModule},
  DataGosti in '..\Skupni\DataGosti.pas' {dmGosti: TDataModule};

{$R *.RES}

begin
  Application.Initialize;
  Application.Title := 'VZDRŽEVANJE';
  Application.CreateForm(TdmBazeROS, dmBazeROS);
  Application.CreateForm(TdmRec_init, dmRec_init);
  Application.CreateForm(TdmSQL, dmSQL);
  Application.CreateForm(TdmAIOsnovaSeq, dmAIOsnovaSeq);
  Application.CreateForm(TdmAIBujenje, dmAIBujenje);
  Application.CreateForm(TdmAIPozab, dmAIPozab);
  Application.CreateForm(TdmAISporoc, dmAISporoc);
  Application.CreateForm(TdmAIDepo, dmAIDepo);
  Application.CreateForm(TdmCheckPTT, dmCheckPTT);
  Application.CreateForm(TdmBelezke, dmBelezke);
  Application.CreateForm(TfrmBelezke, frmBelezke);
  Application.CreateForm(TfrmGostjeVSobi, frmGostjeVSobi);
  Application.CreateForm(TdmPrevod, dmPrevod);
  Application.CreateForm(TdmAITelPrij, dmAITelPrij);
  Application.CreateForm(TdmRecpGlob, dmRecpGlob);
  Application.CreateForm(TFrmCitanjeOsebe, FrmCitanjeOsebe);
  Application.CreateForm(TFrmCitanjeOsebeAd, FrmCitanjeOsebeAd);
  Application.CreateForm(TdmIskanjeGostov, dmIskanjeGostov);
  Application.CreateForm(TfrmIskanjeGostov, frmIskanjeGostov);
  Application.Run;
end.
