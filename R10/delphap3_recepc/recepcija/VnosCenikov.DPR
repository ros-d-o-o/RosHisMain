program VnosCenikov;

uses
  Forms,
  MainVnosCenikov in 'MainVnosCenikov.PAS' {MainForm},
  DataStoritveOsnova in 'DataStoritveOsnova.pas' {dmStoritveOsnova: TDataModule},
  FormStoritveKriteriji in 'FormStoritveKriteriji.pas' {frmStoritveKriteriji},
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
  DataJezikovneSkupine in 'DataJezikovneSkupine.pas' {dmJS: TDataModule},
  FormNazivi in 'FormNazivi.pas' {frmNazivi},
  FormTujNaziv in 'FormTujNaziv.pas' {frmTujNaziv},
  DfvizitkaCeniki in 'DfvizitkaCeniki.pas' {frmVizitka},
  FormIzbiraCenikaZaKopiranje in 'FormIzbiraCenikaZaKopiranje.pas' {frmIzbiraCenikaZaKopiranje},
  DialogCarovnik in 'DialogCarovnik.pas' {dlgCarovnik},
  DataOsnova in '..\lib\DATAOSNOVA.PAS' {dmOsnova: TDataModule},
  DialogOsnova in '..\lib\DIALOGOSNOVA.PAS' {dlgOsnova},
  FormOsnova in '..\lib\FORMOSNOVA.PAS' {frmOsnova},
  AppGlob in '..\lib\Appglob.pas',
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
  RecpGlob in 'RecpGlob.pas' {dmRecpGlob: TDataModule},
  DataKategorijeOsnova in 'DataKategorijeOsnova.pas' {dmKategorijeOsnova: TDataModule},
  FormIzbiraDokumenta in 'FormIzbiraDokumenta.pas' {frmIzbiraDokumenta},
  FormIzpisSifrantov in '..\lib\FORMIZPISSIFRANTOV.PAS' {frmIzpisSifrantov},
  FormIzbiraProcenta in 'FormIzbiraProcenta.pas' {frmIzbiraProcenta},
  FormIzbiraSpremebeCene in 'FormIzbiraSpremebeCene.pas' {frmIzbiraSpremembeCene},
  DataSQL in '..\lib\DataSQL.pas' {dmSQL: TDataModule},
  FormCenikEnostavnaSestava in 'FormCenikEnostavnaSestava.pas' {frmCenikEnostavnaSestava},
  FormIzpisStoritev in 'FormIzpisStoritev.pas' {frmQRIzpisStoritev},
  UnitKonvertSQL in '..\lib\UnitKonvertSQL.pas',
  DataStor_Cenik in '..\Recp_skupni\DataStor_Cenik.pas' {dmStor_Cenik: TDataModule},
  OdjavaGlob in '..\Recp_skupni\OdjavaGlob.pas',
  Global_params in '..\Recp_skupni\Global_params.pas',
  FormIzpisCenik in 'FormIzpisCenik.pas' {frmQRIzpisCenik},
  FormVrsteCenikov in 'FormVrsteCenikov.pas' {frmVrsteCenikov},
  DataStor_kriterij in 'DataStor_kriterij.pas' {dmStor_kriterij: TDataModule},
  FormStoritveOsnova in 'FormStoritveOsnova.pas' {frmStoritveOsnova},
  DialogStoritveKriterij in 'DialogStoritveKriterij.pas' {dlgStoritveKriterij},
  DataPrevod in '..\Recp_skupni\DataPrevod.pas' {dmPrevod: TDataModule},
  UnitPrevod in '..\Recp_skupni\UnitPrevod.pas',
  FormStor_kriterij in 'FormStor_kriterij.pas' {frmStor_kriterij},
  DataCenikOdbitek in 'DataCenikOdbitek.pas' {dmCenikOdbitek: TDataModule},
  FormCenikOdbitek in 'FormCenikOdbitek.pas' {frmCenikOdbitek},
  FormCeneOdbitek in 'FormCeneOdbitek.pas' {frmCeneOdbitek},
  FormIzbiraCenikOdbitek in 'FormIzbiraCenikOdbitek.pas' {frmIzbiraCenikOdbitek},
  FormIzbiraCenikOdbitekKopiranje in 'FormIzbiraCenikOdbitekKopiranje.pas' {frmIzbiraCenikOdbitekKopiranje},
  FormPrevodi in 'FormPrevodi.pas' {frmPrevodi},
  FormTP_Stor in 'FormTP_Stor.pas' {frmTP_Stor},
  FormDodajTP_Stor in 'FormDodajTP_Stor.pas' {frmDodajTP_Stor},
  UnitListeREC in '..\Skupni\UnitListeREC.pas',
  FormDiete in 'FormDiete.pas' {frmDiete},
  UnitPrivilegiji in '..\Recp_skupni\UnitPrivilegiji.pas',
  FormPrioritete_Sifrant in '..\Recp_skupni\FormPrioritete_Sifrant.pas' {FrmPrioritete_Sifrant},
  DialogPrioritete_Sifrant in '..\Recp_skupni\DialogPrioritete_Sifrant.pas' {Prioritete},
  FormCenikNovi in 'FormCenikNovi.pas' {frmCenikNovi},
  FormCitanjeOsebe in '..\Skupni\FormCitanjeOsebe.pas' {FrmCitanjeOsebe},
  FormSpremeniGeslo in '..\Skupni\FormSpremeniGeslo.pas' {frmSpremeniGeslo},
  Globals in '..\Skupni\Globals.pas',
  FormCitanjeOsebeAd in '..\Skupni\FormCitanjeOsebeAd.pas' {FrmCitanjeOsebeAd},
  FormPrevodiMemo in 'FormPrevodiMemo.pas' {frmPrevodiMemo},
  DataAIOsnovaSeq in '..\Skupni\DataAIOsnovaSeq.pas' {dmAIOsnovaSeq: TDataModule},
  DataKronologija in '..\Skupni\DataKronologija.pas' {dmKronologija: TDataModule};

{$R *.RES}

begin
  Vizitka := TfrmVizitka.Create(Application);
  Vizitka.Show;
  Vizitka.Update;
  Application.Title := 'Storitve, ceniki';
  Application.CreateForm(TdmBazeROS, dmBazeROS);
  Application.CreateForm(TMainForm, MainForm);
  Application.CreateForm(TdmSQL, dmSQL);
  Application.CreateForm(TdmRecpGlob, dmRecpGlob);
  Application.CreateForm(TdmValuteOsnova, dmValuteOsnova);
  Application.CreateForm(TdmImena, dmImena);
  Application.CreateForm(TdmStoritveOsnova, dmStoritveOsnova);
  Application.CreateForm(TdmStoritve, dmStoritve);
  Application.CreateForm(TdmStoritveZaIzbiro, dmStoritveZaIzbiro);
  Application.CreateForm(TdmStor_Cenik, dmStor_Cenik);
  Application.CreateForm(TdmAIOsnovaSeq, dmAIOsnovaSeq);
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
  Application.CreateForm(TdmStor_kriterij, dmStor_kriterij);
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
  Application.CreateForm(TfrmNazivi, frmNazivi);
  Application.CreateForm(TfrmTujNaziv, frmTujNaziv);
  Application.CreateForm(TfrmStoritveKriteriji, frmStoritveKriteriji);
  Application.CreateForm(TfrmIzbiraCenikaZaKopiranje, frmIzbiraCenikaZaKopiranje);
  Application.CreateForm(TdlgCarovnik, dlgCarovnik);
  Application.CreateForm(TfrmDelam, frmDelam);
  Application.CreateForm(TFrmPartnerSQL, FrmPartnerSQL);
  Application.CreateForm(TdmPosteOsnova, dmPosteOsnova);
  Application.CreateForm(TdmPoste, dmPoste);
  Application.CreateForm(TdmValute, dmValute);
  Application.CreateForm(TdlgValute, dlgValute);
  Application.CreateForm(TfrmValute, frmValute);
  Application.CreateForm(TdmAICeniki, dmAICeniki);
  Application.CreateForm(TdmKategorijeOsnova, dmKategorijeOsnova);
  Application.CreateForm(TfrmIzbiraProcenta, frmIzbiraProcenta);
  Application.CreateForm(TfrmIzbiraSpremembeCene, frmIzbiraSpremembeCene);
  Application.CreateForm(TfrmCenikEnostavnaSestava, frmCenikEnostavnaSestava);
  Application.CreateForm(TfrmQRIzpisStoritev, frmQRIzpisStoritev);
  Application.CreateForm(TfrmQRIzpisCenik, frmQRIzpisCenik);
  Application.CreateForm(TfrmStoritveOsnova, frmStoritveOsnova);
  Application.CreateForm(TdlgStoritveKriterij, dlgStoritveKriterij);
  Application.CreateForm(TdmPrevod, dmPrevod);
  Application.CreateForm(TfrmStor_kriterij, frmStor_kriterij);
  Application.CreateForm(TdmCenikOdbitek, dmCenikOdbitek);
  Application.CreateForm(TfrmCenikOdbitek, frmCenikOdbitek);
  Application.CreateForm(TfrmCeneOdbitek, frmCeneOdbitek);
  Application.CreateForm(TfrmIzbiraCenikOdbitek, frmIzbiraCenikOdbitek);
  Application.CreateForm(TfrmIzbiraCenikOdbitekKopiranje, frmIzbiraCenikOdbitekKopiranje);
  Application.CreateForm(TfrmPrevodi, frmPrevodi);
  Application.CreateForm(TfrmTP_Stor, frmTP_Stor);
  Application.CreateForm(TfrmDodajTP_Stor, frmDodajTP_Stor);
  Application.CreateForm(TfrmDiete, frmDiete);
  Application.CreateForm(TfrmCenikNovi, frmCenikNovi);
  Application.CreateForm(TFrmCitanjeOsebe, FrmCitanjeOsebe);
  Application.CreateForm(TFrmCitanjeOsebeAd, FrmCitanjeOsebeAd);
  Application.CreateForm(TfrmPrevodiMemo, frmPrevodiMemo);
  Application.CreateForm(TdmKronologija, dmKronologija);
  Prevedi_vse_forme(13);

  Vizitka.Hide;
  Vizitka.Free;
  Vizitka := nil;

  if FDprijava then Begin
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
    Application.Run; *)
end.
