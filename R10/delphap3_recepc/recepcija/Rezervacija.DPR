program Rezervacija;

uses
  Forms,
  MAIN_rez in 'MAIN_rez.PAS' {MainForm},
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
  DataPogodbeOsnova in 'DataPogodbeOsnova.pas' {dmPogodbeOsnova: TDataModule},
  DataPogodbe in 'DataPogodbe.pas' {dmPogodbe: TDataModule},
  DialogPogodba in 'DialogPogodba.pas' {dlgPogodba},
  DialogPogodbenaStoritev in 'DialogPogodbenaStoritev.pas' {dlgPogodbenaStoritev},
  DataJezikovneSkupine in 'DataJezikovneSkupine.pas' {dmJS: TDataModule},
  FormNazivi in 'FormNazivi.pas' {frmNazivi},
  FormTujNaziv in 'FormTujNaziv.pas' {frmTujNaziv},
  FormRezervacije in 'FormRezervacije.pas' {frmRezervacije},
  DialogRezervacije in 'DialogRezervacije.pas' {dlgRezervacije},
  DataTipiProstorov in 'DataTipiProstorov.pas' {dmTipiProstorov: TDataModule},
  DataSobeRezervacije in 'DataSobeRezervacije.pas' {dmSobeRezervacije: TDataModule},
  FormIzbiraProstora in 'FormIzbiraProstora.pas' {frmIzbiraProstora},
  DataStoritveRezervacije in 'DataStoritveRezervacije.pas' {dmStoritveRezervacije: TDataModule},
  DataGlaveRezervacijOsnova in 'DataGlaveRezervacijOsnova.pas' {dmGlaveRezervacijOsnova: TDataModule},
  DataGlaveRezervacij in 'DataGlaveRezervacij.pas' {dmGlaveRezervacij: TDataModule},
  DfVizitk in 'Dfvizitk.pas' {frmVizitka},
  DataPrijavaOsnova in '..\skupni\DataPrijavaOsnova.pas' {dmPrijavaOsnova: TDataModule},
  FormSpremembaGesla in '..\skupni\FormSpremembaGesla.pas' {frmSpremembaGesla},
  FormPrijava in '..\skupni\FormPrijava.pas' {frmPrijava},
  DataPrijava in '..\skupni\DataPrijava.pas' {dmPrijava: TDataModule},
  FormIzbiraCenikaZaKopiranje in 'FormIzbiraCenikaZaKopiranje.pas' {frmIzbiraCenikaZaKopiranje},
  DialogCarovnik in 'DialogCarovnik.pas' {dlgCarovnik},
  DataOsnova in '..\lib\DATAOSNOVA.PAS' {dmOsnova: TDataModule},
  DialogOsnova in '..\lib\DIALOGOSNOVA.PAS' {dlgOsnova},
  FormOsnova in '..\lib\FORMOSNOVA.PAS' {frmOsnova},
  AppGlob in '..\lib\Appglob.pas',
  DialogSobeRezervacije in 'DialogSobeRezervacije.pas' {dlgSobeRezervacije},
  FormDelam in 'FormDelam.pas' {frmDelam},
  FrmPartnerOracle in '..\skupni\FrmPartnerOracle.pas' {FrmPartnerSQL},
  DataPosteOsnova in '..\skupni\DataPosteOsnova.pas' {dmPosteOsnova: TDataModule},
  DataPoste in '..\skupni\DataPoste.pas' {dmPoste: TDataModule},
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
  DataKategorijeOsnova in 'DataKategorijeOsnova.pas' {dmKategorijeOsnova: TDataModule},
  FormHitraStoritev in 'FormHitraStoritev.pas' {frmHitraStoritev},
  FormIzbiraDokumenta in 'FormIzbiraDokumenta.pas' {frmIzbiraDokumenta},
  DataZakupiOsnova in 'DataZakupiOsnova.pas' {dmZakupiOsnova: TDataModule},
  DataZakupi in 'DataZakupi.pas' {dmZakupi: TDataModule},
  DialogZakupi in 'DialogZakupi.pas' {dlgZakupi},
  FormZakupi in 'FormZakupi.pas' {frmZakupi},
  FormIzpisSifrantov in '..\lib\FORMIZPISSIFRANTOV.PAS' {frmIzpisSifrantov},
  FormIzbiraProcenta in 'FormIzbiraProcenta.pas' {frmIzbiraProcenta},
  FormIzbiraSpremebeCene in 'FormIzbiraSpremebeCene.pas' {frmIzbiraSpremembeCene},
  DataSQL in '..\lib\DataSQL.pas' {dmSQL: TDataModule},
  DialogKriterijRezervacije in 'DialogKriterijRezervacije.pas' {dlgKriterijRezervacije},
  DataGostiIzbira in 'DataGostiIzbira.pas' {dmGostiIzbira: TDataModule},
  DataProstori in '..\Recp_skupni\DataProstori.pas' {dmProstori: TDataModule},
  OdjavaGlob in '..\Recp_skupni\OdjavaGlob.pas',
  FormCenikEnostavnaSestava in 'FormCenikEnostavnaSestava.pas' {frmCenikEnostavnaSestava},
  DataGosti in '..\Skupni\DataGosti.pas' {dmGosti: TDataModule},
  DataAIGosti in '..\Skupni\DataAIGosti.pas' {dmAIGosti: TDataModule},
  Globals in '..\Skupni\Globals.pas',
  DataAIOsnovaSeq in '..\Skupni\DataAIOsnovaSeq.pas' {dmAIOsnovaSeq: TDataModule},
  DataAIOsnovaSeqRCP in '..\Skupni\DataAIOsnovaSeqRCP.pas' {dmAIOsnovaSeqRCP: TDataModule},
  FormIzpisCenik in 'FormIzpisCenik.pas' {frmQRIzpisCenik},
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
  DataPlahtaOsnova in '..\roseis\DataPlahtaOsnova.pas' {dmPlahtaOsnova: TDataModule},
  DataPlahta in '..\roseis\DataPlahta.pas' {dmPlahta: TDataModule},
  DataObdelavaPlahte in '..\roseis\DataObdelavaPlahte.pas' {dmObdelavaPlahte: TDataModule},
  FormZaPrikaz in '..\roseis\FormZaPrikaz.pas' {frmZaPrikaz},
  FormPogoji in '..\roseis\FormPogoji.pas' {frmPogoji},
  FormPlahta in 'FormPlahta.pas' {frmPlahta},
  DataRec_init in '..\Recp_skupni\DataRec_init.pas' {dmRec_init: TDataModule},
  FormPogPopust in 'FormPogPopust.pas' {frmPogPopust},
  UnitPrevod in '..\Recp_skupni\UnitPrevod.pas',
  DataPrevod in '..\Recp_skupni\DataPrevod.pas' {dmPrevod: TDataModule},
  FormBlokirane in 'FormBlokirane.pas' {frmBlokirane},
  DataBlokirane in 'DataBlokirane.pas' {dmBlokirane: TDataModule},
  FormDodajBlokirano in 'FormDodajBlokirano.pas' {frmDodajBlokirano},
  DataAutoincBlokirane in 'DataAutoincBlokirane.pas' {dmAIBlokirane: TDataModule},
  FormQR_Blokirane in 'FormQR_Blokirane.pas' {QRBlokirane},
  DataValutaIzbira in 'DataValutaIzbira.pas' {dmValutaIzbira: TDataModule},
  DataPlacilaRez in 'DataPlacilaRez.pas' {dmPlacilaRez: TDataModule},
  FormPlacilaRez in 'FormPlacilaRez.pas' {frmPlacilaRez},
  DataTecaji in '..\Recp_skupni\DataTecaji.pas' {dmTecaji: TDataModule};

{$R *.RES}

begin
  Vizitka := TfrmVizitka.Create(Application);
  Vizitka.Label2.Caption := 'Rezervacije';
  Vizitka.Show;
  Vizitka.Update;
  Application.Title := 'Rezervacije';
  Application.CreateForm(TdmBazeROS, dmBazeROS);
  Application.CreateForm(TdmSQL, dmSQL);
  Application.CreateForm(TMainForm, MainForm);
  Application.CreateForm(TdmRecpGlob, dmRecpGlob);
  Application.CreateForm(TdmAIRezervacije, dmAIRezervacije);
  Application.CreateForm(TdmValuteOsnova, dmValuteOsnova);
  Application.CreateForm(TdmImena, dmImena);
  Application.CreateForm(TdmGostiIzbira, dmGostiIzbira);
  Application.CreateForm(TdmStoritveOsnova, dmStoritveOsnova);
  Application.CreateForm(TdmStoritve, dmStoritve);
  Application.CreateForm(TdmStoritveZaIzbiro, dmStoritveZaIzbiro);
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
  Application.CreateForm(TfrmStoritveZaIzbiro, frmStoritveZaIzbiro);
  Application.CreateForm(TdlgStoritve, dlgStoritve);
  Application.CreateForm(TdmCeneEnostavneStoritve, dmCeneEnostavneStoritve);
  Application.CreateForm(TfrmCenikSestava, frmCenikSestava);
  Application.CreateForm(TfrmCeneEnostavneStoritve, frmCeneEnostavneStoritve);
  Application.CreateForm(TdmCeneSestavljeneStoritve, dmCeneSestavljeneStoritve);
  Application.CreateForm(TfrmCeneSestavljeneStoritve, frmCeneSestavljeneStoritve);
  Application.CreateForm(TfrmPogodbeniCenik, frmPogodbeniCenik);
  Application.CreateForm(TdmPogodbeOsnova, dmPogodbeOsnova);
  Application.CreateForm(TdmPogodbe, dmPogodbe);
  Application.CreateForm(TdlgPogodba, dlgPogodba);
  Application.CreateForm(TdlgPogodbenaStoritev, dlgPogodbenaStoritev);
  Application.CreateForm(TfrmNazivi, frmNazivi);
  Application.CreateForm(TfrmTujNaziv, frmTujNaziv);
  Application.CreateForm(TfrmStoritveOsnova, frmStoritveOsnova);
  Application.CreateForm(TdmTipiProstorov, dmTipiProstorov);
  Application.CreateForm(TdmProstori, dmProstori);
  Application.CreateForm(TdmStoritveRezervacije, dmStoritveRezervacije);
  Application.CreateForm(TdmPrijavaOsnova, dmPrijavaOsnova);
  Application.CreateForm(TdmPrijava, dmPrijava);
  Application.CreateForm(TdmKronologija, dmKronologija);
  Application.CreateForm(TfrmPogPopust, frmPogPopust);
  Application.CreateForm(TdmDolocilaOsnova, dmDolocilaOsnova);
  Application.CreateForm(TdmDolocila, dmDolocila);
  Application.CreateForm(TdlgDolocila, dlgDolocila);
  Application.CreateForm(TdmGlaveRezervacijOsnova, dmGlaveRezervacijOsnova);
  Application.CreateForm(TdmGlaveRezervacij, dmGlaveRezervacij);
  Application.CreateForm(TdmSobeRezervacije, dmSobeRezervacije);
  Application.CreateForm(TfrmRezervacije, frmRezervacije);
  Application.CreateForm(TdlgRezervacije, dlgRezervacije);
  Application.CreateForm(TfrmIzbiraProstora, frmIzbiraProstora);
  Application.CreateForm(TfrmIzbiraCenikaZaKopiranje, frmIzbiraCenikaZaKopiranje);
  Application.CreateForm(TdmValutaIzbira, dmValutaIzbira);
  Application.CreateForm(TdlgCarovnik, dlgCarovnik);
  Application.CreateForm(TdlgSobeRezervacije, dlgSobeRezervacije);
  Application.CreateForm(TfrmDelam, frmDelam);
  Application.CreateForm(TFrmPartnerSQL, FrmPartnerSQL);
  Application.CreateForm(TdmPosteOsnova, dmPosteOsnova);
  Application.CreateForm(TdmPoste, dmPoste);
  Application.CreateForm(TdmValute, dmValute);
  Application.CreateForm(TdlgValute, dlgValute);
  Application.CreateForm(TfrmValute, frmValute);
  Application.CreateForm(TdmAICeniki, dmAICeniki);
  Application.CreateForm(TdmAIRezervacije, dmAIRezervacije);
  Application.CreateForm(TdmAIPogodbe, dmAIPogodbe);
  Application.CreateForm(TdmKategorijeOsnova, dmKategorijeOsnova);
  Application.CreateForm(TfrmHitraStoritev, frmHitraStoritev);
  Application.CreateForm(TdmZakupiOsnova, dmZakupiOsnova);
  Application.CreateForm(TdmZakupi, dmZakupi);
  Application.CreateForm(TdlgZakupi, dlgZakupi);
  Application.CreateForm(TfrmZakupi, frmZakupi);
  Application.CreateForm(TfrmIzbiraProcenta, frmIzbiraProcenta);
  Application.CreateForm(TfrmIzbiraSpremembeCene, frmIzbiraSpremembeCene);
  Application.CreateForm(TdlgKriterijRezervacije, dlgKriterijRezervacije);
  Application.CreateForm(TfrmCenikEnostavnaSestava, frmCenikEnostavnaSestava);
  Application.CreateForm(TdmGosti, dmGosti);
  Application.CreateForm(TdmAIGosti, dmAIGosti);
  Application.CreateForm(TdmAIOsnovaSeq, dmAIOsnovaSeq);
  Application.CreateForm(TdmAIOsnovaSeqRCP, dmAIOsnovaSeqRCP);
  Application.CreateForm(TfrmQRIzpisCenik, frmQRIzpisCenik);
  Application.CreateForm(TdlgGosti, dlgGosti);
  Application.CreateForm(TdmStor_Cenik, dmStor_Cenik);
  Application.CreateForm(TQRZdravljenje, QRZdravljenje);
  Application.CreateForm(TQRNapotnice, QRNapotnice);
  Application.CreateForm(TfrmPogojiOsnova, frmPogojiOsnova);
  Application.CreateForm(TdmPartner, dmPartner);
  Application.CreateForm(TdmPlahtaOsnova, dmPlahtaOsnova);
  Application.CreateForm(TdmPlahta, dmPlahta);
  Application.CreateForm(TdmObdelavaPlahte, dmObdelavaPlahte);
  Application.CreateForm(TfrmZaPrikaz, frmZaPrikaz);
  Application.CreateForm(TfrmPogoji, frmPogoji);
  Application.CreateForm(TfrmPlahta, frmPlahta);
  Application.CreateForm(TdmTecaji, dmTecaji);
  Application.CreateForm(TdmRec_init, dmRec_init);
  Application.CreateForm(TdmPrevod, dmPrevod);
  Application.CreateForm(TdmBlokirane, dmBlokirane);
  Application.CreateForm(TdmAIBlokirane, dmAIBlokirane);
  Application.CreateForm(TdmPlacilaRez, dmPlacilaRez);
  Application.CreateForm(TfrmPlacilaRez, frmPlacilaRez);
  Vizitka.Hide;
  Vizitka.Free;
  Vizitka := nil;
  if not dmPrijava.Prijava then
    Application.Terminate
  else
    Application.Run;
end.
