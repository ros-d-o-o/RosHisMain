program Prijava;

uses
  Forms,
  Main in 'MAIN.PAS' {MainForm},
  AppGlob in '..\lib\Appglob.pas',
  DataOsnova in '..\lib\DataOsnova.pas' {dmOsnova: TDataModule},
  DialogOsnova in '..\lib\DialogOsnova.pas' {dlgOsnova},
  FormOsnova in '..\lib\FormOsnova.pas' {frmOsnova},
  DataPrijaveOsnova in 'DataPrijaveOsnova.pas' {dmPrijaveOsnova: TDataModule},
  BazeROS in '..\Skupni\BazeROS.pas' {dmBazeROS: TDataModule},
  DataPrijave in 'DataPrijave.pas' {dmPrijave: TDataModule},
  FormIzpisSifrantov in '..\lib\FORMIZPISSIFRANTOV.PAS' {frmIzpisSifrantov},
  DialogPrijave in 'DialogPrijave.pas' {dlgPrijave},
  DialogSpoli in '..\Skupni\DialogSpoli.pas' {DlgSpoli},
  DataSQL in '..\lib\DataSQL.pas' {dmSQL: TDataModule},
  UnitListeREC in '..\Skupni\UnitListeREC.pas',
  DataProstori in '..\Recp_skupni\DataProstori.pas' {dmProstori: TDataModule},
  OdjavaGlob in '..\Recp_skupni\OdjavaGlob.pas',
  DataStor_Cenik in '..\Recp_skupni\DataStor_Cenik.pas' {dmStor_Cenik: TDataModule},
  DataKronologija in '..\Skupni\DataKronologija.pas' {dmKronologija: TDataModule},
  DataAIOsnovaSeq in '..\Skupni\DataAIOsnovaSeq.pas' {dmAIOsnovaSeq: TDataModule},
  DialogDodatneStoritve in 'DialogDodatneStoritve.pas' {DlgDodatneStoritve},
  DialogDodajStoritev in 'DialogDodajStoritev.pas' {DlgDodajStoritev},
  DataPrijavaOsnova in '..\Skupni\DataPrijavaOsnova.pas' {dmPrijavaOsnova: TDataModule},
  DataPrijava in '..\Skupni\DataPrijava.pas' {dmPrijava: TDataModule},
  DataRec_init in '..\Recp_skupni\DataRec_init.pas' {dmRec_init: TDataModule},
  DialogObroki in 'DialogObroki.pas' {DlgObroki},
  Global_params in '..\Recp_skupni\Global_params.pas',
  DataKartPrij in '..\KartPrij\DataKartPrij.pas' {dmKartPrij: TDataModule},
  DataAutoincKP in '..\KartPrij\DataAutoincKP.pas' {dmAIKartPrij: TDataModule},
  DataAIOsnovaSeqRCP in '..\Skupni\DataAIOsnovaSeqRCP.pas' {dmAIOsnovaSeqRCP: TDataModule},
  FormDelamPozor in '..\Recp_skupni\FormDelamPozor.pas' {frmDelamPozor},
  DataCheckPTT in '..\Recp_skupni\DataCheckPTT.pas' {dmCheckPTT: TDataModule},
  MailSlotUtils in '..\Telefon\MailSlotUtils.pas',
  KasaTiskalnik in '..\Odjava\KasaTiskalnik.pas',
  UnitKonvertSQL in '..\lib\UnitKonvertSQL.pas',
  FormPrazna in '..\lib\FormPrazna.pas' {frmPrazna},
  FormSQL in '..\lib\FormSQL.pas' {frmSQL},
  initprijava in 'initprijava.pas',
  DataPartner in '..\Recp_skupni\DataPartner.pas' {dmPartner: TDataModule},
  FormDodajPartner in '..\Odjava\FormDodajPartner.pas' {frmDodajPartner},
  FormSeznamRez in 'FormSeznamRez.pas' {frmSeznamRez},
  FormRooming in 'FormRooming.pas' {frmRooming},
  Globals in '..\Skupni\Globals.pas',
  FormPrenosREZ in 'FormPrenosREZ.pas' {frmPrenosREZ},
  DialogPrijavaDogodka in 'DialogPrijavaDogodka.pas' {dlgPrijavaDogodka},
  DataTecaji in '..\Recp_skupni\DataTecaji.pas' {dmTecaji: TDataModule},
  FormPrijavaTipi in 'FormPrijavaTipi.pas' {frmPrijavaTipi},
  DataGosti in '..\Skupni\DataGosti.pas' {dmGosti: TDataModule},
  DialogGosti in '..\Skupni\DialogGosti.pas' {dlgGosti},
  UnitPrevod in '..\Recp_skupni\UnitPrevod.pas',
  FormImpulziDS in 'FormImpulziDS.pas' {frmImpulziDS},
  FormQR_PripravaKartPrij in 'FormQR_PripravaKartPrij.pas' {QR_PripravaKartPrij: TQuickRep},
  FormPripravaKartPrij in '..\KartPrij\FormPripravaKartPrij.pas' {frmPripravaKartPrij},
  FormDodajPripravaKartPrij in '..\KartPrij\FormDodajPripravaKartPrij.pas' {frmDodajPripravo},
  FormQR_ImpulziDS in 'FormQR_ImpulziDS.pas' {QR_ImpulziDS: TQuickRep},
  FormPrenosNPL in 'FormPrenosNPL.pas' {frmPrenos},
  DataPremestitve in 'DataPremestitve.pas' {dmPremestitve: TDataModule},
  FormQR_Potrdilo in 'FormQR_Potrdilo.pas' {QR_Potrdilo: TQuickRep},
  DataAITelPrij in '..\Recp_skupni\DataAITelPrij.pas' {dmAITelPrij: TDataModule},
  FormPosta in '..\Recp_skupni\FormPosta.pas' {frmPosta},
  DialogSelitevObrata in 'DialogSelitevObrata.pas' {dlgSelitevObrata};

{$R *.RES}

begin
  Application.CreateForm(TdmBazeROS, dmBazeROS);
  Application.CreateForm(TdmAIOsnovaSeq, dmAIOsnovaSeq);
  Application.CreateForm(TdmAIOsnovaSeqRCP, dmAIOsnovaSeqRCP);
  Application.CreateForm(TdmSQL, dmSQL);
  Application.CreateForm(TdmRec_init, dmRec_init);
  Application.CreateForm(TdmPrijavaOsnova, dmPrijavaOsnova);
  Application.CreateForm(TdmPrijava, dmPrijava);
  Application.CreateForm(TdmGosti, dmGosti);
  Application.CreateForm(TdmPrijaveOsnova, dmPrijaveOsnova);
  Application.CreateForm(TdmPrijave, dmPrijave);
  Application.CreateForm(TdmPremestitve, dmPremestitve);
  Application.CreateForm(TdmAIKartPrij, dmAIKartPrij);
  Application.CreateForm(TdmKartPrij, dmKartPrij);
  Application.CreateForm(TdmCheckPTT, dmCheckPTT);
  Application.CreateForm(TMainForm, MainForm);
  Application.CreateForm(TdlgPrijave, dlgPrijave);
  Application.CreateForm(TdmTecaji, dmTecaji);
  Application.CreateForm(TDlgSpoli, DlgSpoli);
  Application.CreateForm(TdmProstori, dmProstori);
  Application.CreateForm(TdmStor_Cenik, dmStor_Cenik);
  Application.CreateForm(TdmKronologija, dmKronologija);
  Application.CreateForm(TfrmDelamPozor, frmDelamPozor);
  Application.CreateForm(TfrmSQL, frmSQL);
  Application.CreateForm(TdmPartner, dmPartner);
  Application.CreateForm(TfrmPrenos, frmPrenos);
  Application.CreateForm(TfrmPrenosREZ, frmPrenosREZ);
  Application.CreateForm(TdlgSelitevObrata, dlgSelitevObrata);
  Application.CreateForm(TfrmPrijavaTipi, frmPrijavaTipi);
  Application.CreateForm(TdlgGosti, dlgGosti);
  Application.CreateForm(TdmAITelPrij, dmAITelPrij);
  if not dmPrijava.Prijava then
     Application.Terminate
  else
    Application.Run;
end.
