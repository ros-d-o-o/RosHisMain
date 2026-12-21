program Recepcija;

uses
  Forms,
  DataStoritveOsnova in 'DataStoritveOsnova.pas' {dmStoritveOsnova: TDataModule},
  FormStoritveOsnova in 'FormStoritveOsnova.pas' {frmStoritveOsnova},
  DialogStoritveOsnova in 'DialogStoritveOsnova.pas' {dlgStoritveOsnova},
  DataStoritve in 'DataStoritve.pas' {dmStoritve: TDataModule},
  DataImena in 'DataImena.pas' {dmImena: TDataModule},
  FormIzbiraVrste in 'FormIzbiraVrste.pas' {frmIzbiraVrste},
  DataStoritveZaIzbiro in 'DataStoritveZaIzbiro.pas' {dmStoritveZaIzbiro: TDataModule},
  DataCenikOsnova in 'DataCenikOsnova.pas' {dmCenikOsnova: TDataModule},
  DataCenik in 'DataCenik.pas' {dmCenik: TDataModule},
  FormCenikOsnova in 'FormCenikOsnova.pas' {frmCenikOsnova},
  FormIzbiraCenika in 'FormIzbiraCenika.pas' {frmIzbiraCenika},
  FormCitanjeDatuma in 'FormCitanjeDatuma.pas' {frmCitanjeDatuma},
  DataCenikZaIzbiro in 'DataCenikZaIzbiro.pas' {dmCenikZaIzbiro: TDataModule},
  DataAIOsnova in '..\skupni\DataAIOsnova.pas' {dmAIOsnova: TDataModule},
  DataNaziviOsnova in 'DataNaziviOsnova.pas' {dmNaziviOsnova: TDataModule},
  DataNazivi in 'DataNazivi.pas' {dmNazivi: TDataModule},
  FormStoritveZaIzbiro in 'FormStoritveZaIzbiro.pas' {frmStoritveZaIzbiro},
  DataCeneOsnova in 'DataCeneOsnova.pas' {dmCeneOsnova: TDataModule},
  DataCeneCenika in 'DataCeneCenika.pas' {dmCeneCenika: TDataModule},
  DataCeneSestave in 'DataCeneSestave.pas' {dmCeneSestave: TDataModule},
  DialogStoritve in 'DialogStoritve.pas' {dlgStoritve},
  DataSestavaOsnova in 'DataSestavaOsnova.pas' {dmSestavaOsnova: TDataModule},
  DataSestava in 'DataSestava.pas' {dmSestava: TDataModule},
  DataCeneEnostavneStoritve in 'DataCeneEnostavneStoritve.pas' {dmCeneEnostavneStoritve: TDataModule},
  FormCenikSestava in 'FormCenikSestava.pas' {frmCenikSestava},
  FormCeneEnostavneStoritve in 'FormCeneEnostavneStoritve.pas' {frmCeneEnostavneStoritve},
  Ceniki in 'Ceniki.pas',
  DataCeneSestavljeneStoritve in 'DataCeneSestavljeneStoritve.pas' {dmCeneSestavljeneStoritve: TDataModule},
  FormCeneSestavljeneStoritve in 'FormCeneSestavljeneStoritve.pas' {frmCeneSestavljeneStoritve},
  FormPogodbeniCenik in 'FormPogodbeniCenik.pas' {frmPogodbeniCenik},
  DialogPogodbenaStoritev in 'DialogPogodbenaStoritev.pas' {dlgPogodbenaStoritev},
  DataJezikovneSkupine in 'DataJezikovneSkupine.pas' {dmJS: TDataModule},
  FormNazivi in 'FormNazivi.pas' {frmNazivi},
  FormTujNaziv in 'FormTujNaziv.pas' {frmTujNaziv},
  FormRezervacije in 'FormRezervacije.pas' {frmRezervacije},
  DialogRezervacije in 'DialogRezervacije.pas' {dlgRezervacije},
  DataTipiProstorov in 'DataTipiProstorov.pas' {dmTipiProstorov: TDataModule},
  DataSobeRezervacije in 'DataSobeRezervacije.pas' {dmSobeRezervacije: TDataModule},
  FormProstoriRez in '..\roseis\FormProstoriRez.pas' {frmProstoriRez},
  DataStoritveRezervacije in 'DataStoritveRezervacije.pas' {dmStoritveRezervacije: TDataModule},
  Dfvizitk in 'Dfvizitk.pas' {frmVizitka},
  FormIzbiraCenikaZaKopiranje in 'FormIzbiraCenikaZaKopiranje.pas' {frmIzbiraCenikaZaKopiranje},
  DialogCarovnik in 'DialogCarovnik.pas' {dlgCarovnik},
  DataOsnova in '..\lib\DataOsnova.pas' {dmOsnova: TDataModule},
  DIALOGOSNOVA in '..\lib\DIALOGOSNOVA.PAS' {dlgOsnova},
  Appglob in '..\lib\Appglob.pas',
  DialogSobeRezervacije in 'DialogSobeRezervacije.pas' {dlgSobeRezervacije},
  FormDelam in 'FormDelam.pas' {frmDelam},
  FrmPartnerOracle in '..\skupni\FrmPartnerOracle.pas' {FrmPartnerSQL},
  IzbiraStoritve in 'IzbiraStoritve.pas',
  BazeROS in '..\skupni\BazeROS.pas' {dmBazeROS: TDataModule},
  DataValuteOsnova in '..\skupni\DataValuteOsnova.pas' {dmValuteOsnova: TDataModule},
  DataValute in '..\skupni\DataValute.pas' {dmValute: TDataModule},
  DialogValute in '..\skupni\DialogValute.pas' {dlgValute},
  FormValute in '..\skupni\FormValute.pas' {frmValute},
  DataAICeniki in 'DataAICeniki.pas' {dmAICeniki: TDataModule},
  DataAIRezervacije in 'DataAIRezervacije.pas' {dmAIRezervacije: TDataModule},
  DataAIPogodbe in 'DataAIPogodbe.pas' {dmAIPogodbe: TDataModule},
  RecpWord in 'RecpWord.pas',
  Rezervacije in 'Rezervacije.pas',
  DataDolocilaOsnova in 'DataDolocilaOsnova.pas' {dmDolocilaOsnova: TDataModule},
  DataDolocila in 'DataDolocila.pas' {dmDolocila: TDataModule},
  DialogDolocila in 'DialogDolocila.pas' {dlgDolocila},
  RecpGlob in 'RecpGlob.pas' {dmRecpGlob: TDataModule},
  FormHitraStoritev in 'FormHitraStoritev.pas' {frmHitraStoritev},
  FormIzbiraDokumenta in 'FormIzbiraDokumenta.pas' {frmIzbiraDokumenta},
  DataZakupiOsnova in 'DataZakupiOsnova.pas' {dmZakupiOsnova: TDataModule},
  DataZakupi in 'DataZakupi.pas' {dmZakupi: TDataModule},
  DialogOcenaAlotma in 'DialogOcenaAlotma.pas' {dlgOcenaAlotma},
  FORMIZPISSIFRANTOV in '..\lib\FORMIZPISSIFRANTOV.PAS' {frmIzpisSifrantov},
  FormIzbiraProcenta in 'FormIzbiraProcenta.pas' {frmIzbiraProcenta},
  FormIzbiraSpremebeCene in 'FormIzbiraSpremebeCene.pas' {frmIzbiraSpremembeCene},
  DataSQL in '..\lib\DataSQL.pas' {dmSQL: TDataModule},
  DialogKriterijRezervacije in 'DialogKriterijRezervacije.pas' {dlgKriterijRezervacije},
  DataGostiIzbira in 'DataGostiIzbira.pas' {dmGostiIzbira: TDataModule},
  OdjavaGlob in '..\Recp_skupni\OdjavaGlob.pas',
  FormCenikEnostavnaSestava in 'FormCenikEnostavnaSestava.pas' {frmCenikEnostavnaSestava},
  DataGosti in '..\Skupni\DataGosti.pas' {dmGosti: TDataModule},
  DataAIGosti in '..\Skupni\DataAIGosti.pas' {dmAIGosti: TDataModule},
  Globals in '..\Skupni\Globals.pas',
  DataAIOsnovaSeq in '..\Skupni\DataAIOsnovaSeq.pas' {dmAIOsnovaSeq: TDataModule},
  DataAIOsnovaSeqRCP in '..\Skupni\DataAIOsnovaSeqRCP.pas' {dmAIOsnovaSeqRCP: TDataModule},
  FormIzpisPogodba in 'FormIzpisPogodba.pas' {frmQRIzpisPogodba},
  DialogGosti in '..\Skupni\DialogGosti.pas' {dlgGosti},
  UnitListeREC in '..\Skupni\UnitListeREC.pas',
  DataKronologija in '..\Skupni\DataKronologija.pas' {dmKronologija: TDataModule},
  Global_params in '..\Recp_skupni\Global_params.pas',
  KasaTiskalnik in '..\Odjava\KasaTiskalnik.pas',
  DataStor_Cenik in '..\Recp_skupni\DataStor_Cenik.pas' {dmStor_Cenik: TDataModule},
  UnitKonvertSQL in '..\lib\UnitKonvertSQL.pas',
  FormQR_Zdravljenje in 'FormQR_Zdravljenje.pas' {QRZdravljenje},
  FormQR_Napotnice in 'FormQR_Napotnice.pas' {QRNapotnice},
  FormPogojiOsnova in '..\lib\FormPogojiOsnova.pas' {frmPogojiOsnova},
  DataPartner in '..\Recp_skupni\DataPartner.pas' {dmPartner: TDataModule},
  FormDodajPartner in '..\Odjava\FormDodajPartner.pas' {frmDodajPartner},
  FormZaPrikaz in '..\roseis\FormZaPrikaz.pas' {frmZaPrikaz},
  FormPogoji in '..\roseis\FormPogoji.pas' {frmPogoji},
  FormZakupi in 'FormZakupi.pas' {frmZakupi},
  DialogZakupi in 'DialogZakupi.pas' {dlgZakupi},
  FormPogPopust in 'FormPogPopust.pas' {frmPogPopust},
  FormIzpisStoritev in 'FormIzpisStoritev.pas' {frmQRIzpisStoritev},
  DataPrevod in '..\Recp_skupni\DataPrevod.pas' {dmPrevod: TDataModule},
  UnitPrevod in '..\Recp_skupni\UnitPrevod.pas',
  DataNapotnice in 'DataNapotnice.pas' {dmNapotnice: TDataModule},
  FormDodajNapotnico in 'FormDodajNapotnico.pas' {frmDodajNapotnico},
  DataAINapotnice in 'DataAINapotnice.pas' {dmAINapotnice: TDataModule},
  FormQR_NapotniceRez in '..\Recepc_Main\FormQR_NapotniceRez.pas' {frmQR_NapotniceRez},
  DataAutoincBlokirane in 'DataAutoincBlokirane.pas' {dmAIBlokirane: TDataModule},
  DataBlokirane in 'DataBlokirane.pas' {dmBlokirane: TDataModule},
  FormVrsteCenikov in 'FormVrsteCenikov.pas' {frmVrsteCenikov},
  DataTecaji in '..\Recp_skupni\DataTecaji.pas' {dmTecaji: TDataModule},
  DataProstori in '..\Recp_skupni\DataProstori.pas' {dmProstori: TDataModule},
  DataValutaIzbira in 'DataValutaIzbira.pas' {dmValutaIzbira: TDataModule},
  DataPlacilaRez in 'DataPlacilaRez.pas' {dmPlacilaRez: TDataModule},
  FormPlacilaRez in 'FormPlacilaRez.pas' {frmPlacilaRez},
  FormTerminiZdravnik in 'FormTerminiZdravnik.pas' {frmTerminiZdravnik},
  FormNapotnice in 'FormNapotnice.pas' {frmNapotnice},
  FormAvansiTRR in 'FormAvansiTRR.pas' {frmAvansiTRR},
  FormIzpisCenik in 'FormIzpisCenik.pas' {frmQRIzpisCenik},
  FormListaRezAvans in 'FormListaRezAvans.pas' {frmListaRezAvans},
  DataAI_Rac in '..\Odjava\DataAI_Rac.pas' {dmAI_Rac: TDataModule},
  FormIzpisAvRacuna in 'FormIzpisAvRacuna.pas' {frmIzpisAvRacuna},
  FormQR_Delfin_poloznica_upn in 'FormQR_Delfin_poloznica_upn.pas' {QR_Delfin_Poloznica_upn: TQuickRep},
  FormPog_Pavsali in 'FormPog_Pavsali.pas' {frmPog_Pavsali},
  FormRoomingRez in 'FormRoomingRez.pas' {frmRoomingRez},
  FormIzpisRezervacij in 'FormIzpisRezervacij.pas' {frmIzpisRezervacij},
  FormIzpisPogodb in 'FormIzpisPogodb.pas' {frmIzpisPogodb},
  FormIzbiraProstora in 'FormIzbiraProstora.pas' {frmIzbiraProstora},
  UnitPrivilegiji in '..\Recp_skupni\UnitPrivilegiji.pas',
  DialogPrioritete_Sifrant in '..\Recp_skupni\DialogPrioritete_Sifrant.pas' {Prioritete},
  FormPrioritete_Sifrant in '..\Recp_skupni\FormPrioritete_Sifrant.pas' {FrmPrioritete_Sifrant},
  FormRezervAvans in 'FormRezervAvans.pas' {frmAvans},
  DialogRezerv_obroki in 'DialogRezerv_obroki.pas' {dlgRezerv_obroki},
  FormSpremeniGeslo in '..\Skupni\FormSpremeniGeslo.pas' {frmSpremeniGeslo},
  FormCitanjeOsebe in '..\Skupni\FormCitanjeOsebe.pas' {FrmCitanjeOsebe},
  DataRezervacije in 'DataRezervacije.pas' {dmGlaveRezervacij: TDataModule},
  FormOpombeCrmGost in '..\Recepc_Main\FormOpombeCrmGost.pas' {frmOpombeCRMGost},
  FormIzpisNapotnic in 'FormIzpisNapotnic.pas' {frmIzpisNapotnic},
  FormQR_DatumZdravnik in 'FormQR_DatumZdravnik.pas' {frmQR_DatumZdravnik: TQuickRep},
  FormQR_Delfin_poloznica in 'FormQR_Delfin_poloznica.pas' {QR_Delfin_Poloznica: TQuickRep},
  FormCitanjeOsebeAd in '..\Skupni\FormCitanjeOsebeAd.pas' {FrmCitanjeOsebeAd},
  StrFunc in '..\lib\StrFunc.pas',
  TMDataM in '..\lib\TMDataM.pas' {MDataModule: TDataModule},
  FormSQL in '..\lib\FormSQL.pas',
  FormPrazna in '..\lib\FormPrazna.pas' {frmPrazna},
  FormPrevodi in 'FormPrevodi.pas' {frmPrevodi},
  FormPrevodiMemo in 'FormPrevodiMemo.pas' {frmPrevodiMemo},
  MAIN in 'MAIN.PAS' {MainForm},
  FormStoritveKriteriji in 'FormStoritveKriteriji.pas' {frmStoritveKriteriji},
  DialogStoritveKriterij in 'DialogStoritveKriterij.pas' {dlgStoritveKriterij},
  FormDodajTP_Stor in 'FormDodajTP_Stor.pas' {frmDodajTP_Stor},
  FormTP_Stor in 'FormTP_Stor.pas' {frmTP_Stor},
  DataStor_kriterij in 'DataStor_kriterij.pas' {dmStor_kriterij: TDataModule},
  FormStor_kriterij in 'FormStor_kriterij.pas' {frmStor_kriterij},
  qr4const_SLO in '..\QrPrev\qr4const_SLO.pas',
  qrprev in '..\QrPrev\qrprev.pas' {QRStandardPreview},
  FormIzbiraCenikOdbitek in 'FormIzbiraCenikOdbitek.pas' {frmIzbiraCenikOdbitek},
  DataCenikOdbitek in 'DataCenikOdbitek.pas' {dmCenikOdbitek: TDataModule},
  FormCeneOdbitek in 'FormCeneOdbitek.pas' {frmCeneOdbitek},
  FormIzbiraCenikOdbitekKopiranje in 'FormIzbiraCenikOdbitekKopiranje.pas' {frmIzbiraCenikOdbitekKopiranje},
  FormCenikOdbitek in 'FormCenikOdbitek.pas' {frmCenikOdbitek},
  FormEmpty in '..\lib\FormEmpty.pas' {frmEmpty},
  FormOsnova in '..\lib\FormOsnova.pas' {frmOsnova},
  DataOpombe in '..\Opombe\DataOpombe.pas' {dmOpombe: TDataModule},
  DialogOpombe in '..\Opombe\DialogOpombe.pas' {dlgOpombe},
  DataPogodbe in 'DataPogodbe.pas' {dmPogodbe: TDataModule},
  Facility1_wsdl in '..\Facility\Facility1_wsdl.pas',
  UnitGost in '..\IskanjeGostov\UnitGost.pas',
  DataIskanjeGostov in '..\IskanjeGostov\DataIskanjeGostov.pas' {dmIskanjeGostov: TDataModule},
  FormIskanjeGostov in '..\IskanjeGostov\FormIskanjeGostov.pas' {frmIskanjeGostov},
  FormZdruzevanjeGostov in '..\IskanjeGostov\FormZdruzevanjeGostov.pas' {frmZdruzevanjeGostov},
  SALTOConnector in '..\salto\SALTOConnector.pas' {modulSALTO},
  DialogPogodba_rec in 'DialogPogodba_rec.pas' {dlgPogodba};

{$R *.RES}

begin
  Vizitka := TfrmVizitka.Create(Application);
  Vizitka.Label2.Caption := 'Prodaja';
  Vizitka.Show;
  Vizitka.Update;
  Application.Title := 'Prodaja';
  Application.CreateForm(TdmBazeROS, dmBazeROS);
  Application.CreateForm(TMainForm, MainForm);
  Application.CreateForm(TdmSQL, dmSQL);
  Application.CreateForm(TdmRecpGlob, dmRecpGlob);
  Application.CreateForm(TdmAIRezervacije, dmAIRezervacije);
  Application.CreateForm(TdmValuteOsnova, dmValuteOsnova);
  Application.CreateForm(TdmImena, dmImena);
  Application.CreateForm(TdmPrevod, dmPrevod);
  Application.CreateForm(TdmGostiIzbira, dmGostiIzbira);
  Application.CreateForm(TdmStoritveOsnova, dmStoritveOsnova);
  Application.CreateForm(TdmStoritve, dmStoritve);
  Application.CreateForm(TdmStoritveZaIzbiro, dmStoritveZaIzbiro);
  Application.CreateForm(TdmStor_Cenik, dmStor_Cenik);
  Application.CreateForm(TdmCeneOsnova, dmCeneOsnova);
  Application.CreateForm(TdmCeneSestave, dmCeneSestave);
  Application.CreateForm(TdmCeneCenika, dmCeneCenika);
  Application.CreateForm(TfrmIzbiraVrste, frmIzbiraVrste);
  Application.CreateForm(TfrmIzbiraCenika, frmIzbiraCenika);
  Application.CreateForm(TdmCenikOsnova, dmCenikOsnova);
  Application.CreateForm(TdmCenik, dmCenik);
  Application.CreateForm(TdmSestavaOsnova, dmSestavaOsnova);
  Application.CreateForm(TdmSestava, dmSestava);
  Application.CreateForm(TdmCenikZaIzbiro, dmCenikZaIzbiro);
  Application.CreateForm(TfrmCenikOsnova, frmCenikOsnova);
  Application.CreateForm(TfrmCitanjeDatuma, frmCitanjeDatuma);
  Application.CreateForm(TdmAIOsnova, dmAIOsnova);
  Application.CreateForm(TdmJS, dmJS);
  Application.CreateForm(TdmNaziviOsnova, dmNaziviOsnova);
  Application.CreateForm(TdmNazivi, dmNazivi);
  Application.CreateForm(TdmTecaji, dmTecaji);
  Application.CreateForm(TfrmStoritveZaIzbiro, frmStoritveZaIzbiro);
  Application.CreateForm(TdlgStoritve, dlgStoritve);
  Application.CreateForm(TdmCeneEnostavneStoritve, dmCeneEnostavneStoritve);
  Application.CreateForm(TfrmCenikSestava, frmCenikSestava);
  Application.CreateForm(TfrmCeneEnostavneStoritve, frmCeneEnostavneStoritve);
  Application.CreateForm(TdmCeneSestavljeneStoritve, dmCeneSestavljeneStoritve);
  Application.CreateForm(TfrmCeneSestavljeneStoritve, frmCeneSestavljeneStoritve);
  Application.CreateForm(TfrmPogPopust, frmPogPopust);
  Application.CreateForm(TfrmPogodbeniCenik, frmPogodbeniCenik);
  Application.CreateForm(TfrmNazivi, frmNazivi);
  Application.CreateForm(TfrmTujNaziv, frmTujNaziv);
  Application.CreateForm(TfrmStoritveOsnova, frmStoritveOsnova);
  Application.CreateForm(TdmTipiProstorov, dmTipiProstorov);
  Application.CreateForm(TdmValute, dmValute);
  Application.CreateForm(TdmValutaIzbira, dmValutaIzbira);
  Application.CreateForm(TdlgValute, dlgValute);
  Application.CreateForm(TdmStoritveRezervacije, dmStoritveRezervacije);
  Application.CreateForm(TdmProstori, dmProstori);
  Application.CreateForm(TdmKronologija, dmKronologija);
  Application.CreateForm(TdmDolocilaOsnova, dmDolocilaOsnova);
  Application.CreateForm(TdmDolocila, dmDolocila);
  Application.CreateForm(TdlgDolocila, dlgDolocila);
  Application.CreateForm(TdmGlaveRezervacij, dmGlaveRezervacij);
  Application.CreateForm(TdmSobeRezervacije, dmSobeRezervacije);
  Application.CreateForm(TfrmRezervacije, frmRezervacije);
  Application.CreateForm(TdlgRezervacije, dlgRezervacije);
  Application.CreateForm(TdmPogodbe, dmPogodbe);
  Application.CreateForm(TdlgPogodbenaStoritev, dlgPogodbenaStoritev);
  Application.CreateForm(TfrmIzbiraProstora, frmIzbiraProstora);
  Application.CreateForm(TfrmProstoriRez, frmProstoriRez);
  Application.CreateForm(TfrmIzbiraCenikaZaKopiranje, frmIzbiraCenikaZaKopiranje);
  Application.CreateForm(TdlgCarovnik, dlgCarovnik);
  Application.CreateForm(TdlgSobeRezervacije, dlgSobeRezervacije);
  Application.CreateForm(TfrmDelam, frmDelam);
  Application.CreateForm(TfrmValute, frmValute);
  Application.CreateForm(TdmAICeniki, dmAICeniki);
  Application.CreateForm(TdmAIRezervacije, dmAIRezervacije);
  Application.CreateForm(TdmAIPogodbe, dmAIPogodbe);
  Application.CreateForm(TfrmHitraStoritev, frmHitraStoritev);
  Application.CreateForm(TdmZakupiOsnova, dmZakupiOsnova);
  Application.CreateForm(TdmZakupi, dmZakupi);
  Application.CreateForm(TdlgOcenaAlotma, dlgOcenaAlotma);
  Application.CreateForm(TfrmIzbiraProcenta, frmIzbiraProcenta);
  Application.CreateForm(TfrmIzbiraSpremembeCene, frmIzbiraSpremembeCene);
  Application.CreateForm(TdlgKriterijRezervacije, dlgKriterijRezervacije);
  Application.CreateForm(TfrmCenikEnostavnaSestava, frmCenikEnostavnaSestava);
  Application.CreateForm(TdmGosti, dmGosti);
  Application.CreateForm(TQRZdravljenje, QRZdravljenje);
  Application.CreateForm(TdmAIGosti, dmAIGosti);
  Application.CreateForm(TdmAIOsnovaSeq, dmAIOsnovaSeq);
  Application.CreateForm(TdmAIOsnovaSeqRCP, dmAIOsnovaSeqRCP);
  Application.CreateForm(TfrmQRIzpisPogodba, frmQRIzpisPogodba);
  Application.CreateForm(TdlgGosti, dlgGosti);
  Application.CreateForm(TQRNapotnice, QRNapotnice);
  Application.CreateForm(TfrmPogojiOsnova, frmPogojiOsnova);
  Application.CreateForm(TdmPartner, dmPartner);
  Application.CreateForm(TfrmZaPrikaz, frmZaPrikaz);
  Application.CreateForm(TfrmPogoji, frmPogoji);
  Application.CreateForm(TfrmZakupi, frmZakupi);
  Application.CreateForm(TdlgZakupi, dlgZakupi);
  Application.CreateForm(TfrmQRIzpisStoritev, frmQRIzpisStoritev);
  Application.CreateForm(TdmNapotnice, dmNapotnice);
  Application.CreateForm(TfrmNapotnice, frmNapotnice);
  Application.CreateForm(TfrmDodajNapotnico, frmDodajNapotnico);
  Application.CreateForm(TdmAINapotnice, dmAINapotnice);
  Application.CreateForm(TdmAIBlokirane, dmAIBlokirane);
  Application.CreateForm(TdmBlokirane, dmBlokirane);
  Application.CreateForm(TdmStor_kriterij, dmStor_kriterij);
  Application.CreateForm(TdmPlacilaRez, dmPlacilaRez);
  Application.CreateForm(TfrmPlacilaRez, frmPlacilaRez);
  Application.CreateForm(TfrmTerminiZdravnik, frmTerminiZdravnik);
  Application.CreateForm(TfrmQRIzpisCenik, frmQRIzpisCenik);
  Application.CreateForm(TdmAI_Rac, dmAI_Rac);
  Application.CreateForm(TfrmIzpisAvRacuna, frmIzpisAvRacuna);
  Application.CreateForm(TFrmCitanjeOsebe, FrmCitanjeOsebe);
  Application.CreateForm(TFrmCitanjeOsebeAd, FrmCitanjeOsebeAd);
  Application.CreateForm(TdmCenikOdbitek, dmCenikOdbitek);
  Application.CreateForm(TdmOpombe, dmOpombe);
  Application.CreateForm(TdlgOpombe, dlgOpombe);
  Application.CreateForm(TdmIskanjeGostov, dmIskanjeGostov);
  Application.CreateForm(TfrmIskanjeGostov, frmIskanjeGostov);
  Application.CreateForm(TdlgPogodba, dlgPogodba);
  if PisiSALTO_prm then
    Application.CreateForm(TmodulSALTO, modulSALTO);
  Prevedi_vse_forme(14);

  Vizitka.Hide;
  Vizitka.Free;
  Vizitka := nil;

  Application.Run;

  {if FDprijava then Begin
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
 { if not dmPrijava.Prijava then
    Application.Terminate
  else
    Application.Run;  }
end.
