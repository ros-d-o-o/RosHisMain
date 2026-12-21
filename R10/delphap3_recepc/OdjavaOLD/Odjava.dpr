program Odjava;

uses
  Forms,
  DataOdjava in 'DataOdjava.pas' {dmOdjava: TDataModule},
  FormOdjava in 'FormOdjava.pas' {frmOdjava},
  FormDodajStoritev in 'FormDodajStoritev.pas' {frmDodajStor},
  FormPlacila in 'FormPlacila.pas' {frmPlacila},
  FormDodajPlacilo in 'FormDodajPlacilo.pas' {frmDodajPlacilo},
  DataAI_Rac in 'DataAI_Rac.pas' {dmAI_Rac: TDataModule},
  FormIzpisDeliRac_U in 'FormIzpisDeliRac_U.pas' {QRDeliRacForm},
  FormGostjeVSobi in 'FormGostjeVSobi.pas' {frmGostjeVSobi},
  DfVizitk in 'Dfvizitk.pas' {frmVizitka},
  FormNosilec in 'FormNosilec.pas' {frmNosilec},
  FormDelitev in 'FormDelitev.pas' {frmDelitev},
  FormIzpisRac_U in 'FormIzpisRac_U.pas' {QRListForm},
  FormPovezave in 'FormPovezave.pas' {frmPovezave},
  FormIzbiraRacuna in 'FormIzbiraRacuna.pas' {frmRacuni},
  DataPrijavaOsnova in '..\Skupni\DataPrijavaOsnova.pas' {dmPrijavaOsnova: TDataModule},
  DataPrijava in '..\Skupni\DataPrijava.pas' {dmPrijava: TDataModule},
  DataProstori in '..\Recp_skupni\DataProstori.pas' {dmProstori: TDataModule},
  DataRec_init in '..\Recp_skupni\DataRec_init.pas' {dmRec_init: TDataModule},
  DataSQL in '..\lib\DataSQL.pas' {dmSQL: TDataModule},
  DataStor_Cenik in '..\Recp_skupni\DataStor_Cenik.pas' {dmStor_Cenik: TDataModule},
  FrmPartnerOracle in '..\Skupni\FrmPartnerOracle.pas' {FrmPartnerSQL},
  DataKronologija in '..\Skupni\DataKronologija.pas' {dmKronologija: TDataModule},
  BazeROS in '..\Skupni\BazeROS.pas' {dmBazeROS: TDataModule},
  AppGlob in '..\lib\Appglob.pas',
  OdjavaGlob in '..\Recp_skupni\OdjavaGlob.pas',
  Global_params in '..\Recp_skupni\Global_params.pas',
  DataCheckPTT in '..\Recp_skupni\DataCheckPTT.pas' {dmCheckPTT: TDataModule},
  DataTecaji in '..\Recp_skupni\DataTecaji.pas' {dmTecaji: TDataModule},
  FormImpulzi in 'FormImpulzi.pas' {frmImpulzi},
  MailSlotUtils in '..\Telefon\MailSlotUtils.pas',
  FormDodajPartner in 'FormDodajPartner.pas' {frmDodajPartner},
  UnitListeREC in '..\Skupni\UnitListeREC.pas',
  FormIzbiraBox in '..\Recp_skupni\FormIzbiraBox.pas' {frmIzbiraBox},
  DataOsnova in '..\lib\DataOsnova.pas' {dmOsnova: TDataModule},
  DataGosti in '..\Skupni\DataGosti.pas' {dmGosti: TDataModule},
  DialogOsnova in '..\lib\DIALOGOSNOVA.PAS' {dlgOsnova},
  DialogGostiHitro in '..\Skupni\DialogGostiHitro.pas' {dlgGostiHitro},
  DataAIOsnovaSeq in '..\Skupni\DataAIOsnovaSeq.pas' {dmAIOsnovaSeq: TDataModule},
  DataAIGosti in '..\Skupni\DataAIGosti.pas' {dmAIGosti: TDataModule},
  DataAIOsnovaSeqRCP in '..\Skupni\DataAIOsnovaSeqRCP.pas' {dmAIOsnovaSeqRCP: TDataModule},
  KasaTiskalnik in 'KasaTiskalnik.pas',
  UnitKonvertSQL in '..\lib\UnitKonvertSQL.pas',
  RecError in '..\lib\recerror.pas' {ReconcileErrorForm},
  StrFunc in '..\lib\StrFunc.pas',
  InitOdjava in 'InitOdjava.pas',
  DataPartner in '..\Recp_skupni\DataPartner.pas' {dmPartner: TDataModule},
  DialogGosti in '..\Skupni\DialogGosti.pas' {dlgGosti},
  Globals in '..\Skupni\Globals.pas',
  FormIzbiraStoritev in 'FormIzbiraStoritev.pas' {frmIzbiraStoritev},
  FormQR_Impulzi in 'FormQR_Impulzi.pas' {QR_Impulzi: TQuickRep},
  DataAITelPrij in '..\Recp_skupni\DataAITelPrij.pas' {dmAITelPrij: TDataModule},
  FormTermini_GF in 'FormTermini_GF.pas' {frmTermini_GF},
  FormQR_Obrazec_Morje in '..\prijava\FormQR_Obrazec_Morje.pas' {QR_Obrazec_Morje: TQuickRep};

{$R *.RES}

begin
  Vizitka := TfrmVizitka.Create(Application);
  Vizitka.Show;
  Vizitka.Update;
  Application.Initialize;
  Application.CreateForm(TdmBazeROS, dmBazeROS);
  Application.CreateForm(TdmRec_init, dmRec_init);
  Application.CreateForm(TdmSQL, dmSQL);
  Application.CreateForm(TdmPrijavaOsnova, dmPrijavaOsnova);
  Application.CreateForm(TdmPrijava, dmPrijava);
  Application.CreateForm(TdmAI_Rac, dmAI_Rac);
  Application.CreateForm(TdmKronologija, dmKronologija);
  Application.CreateForm(TdmStor_Cenik, dmStor_Cenik);
  Application.CreateForm(TdmProstori, dmProstori);
  Application.CreateForm(TdmOdjava, dmOdjava);
  Application.CreateForm(TdmPartner, dmPartner);
  Application.CreateForm(TfrmOdjava, frmOdjava);
  Application.CreateForm(TdmCheckPTT, dmCheckPTT);
  Application.CreateForm(TfrmDodajStor, frmDodajStor);
  Application.CreateForm(TfrmPlacila, frmPlacila);
  Application.CreateForm(TfrmDodajPlacilo, frmDodajPlacilo);
  Application.CreateForm(TQRListForm, QRListForm);
  Application.CreateForm(TQRDeliRacForm, QRDeliRacForm);
  Application.CreateForm(TfrmGostjeVSobi, frmGostjeVSobi);
  Application.CreateForm(TfrmNosilec, frmNosilec);
  Application.CreateForm(TfrmDelitev, frmDelitev);
  Application.CreateForm(TfrmPovezave, frmPovezave);
  Application.CreateForm(TfrmRacuni, frmRacuni);
  Application.CreateForm(TFrmPartnerSQL, FrmPartnerSQL);
  Application.CreateForm(TdmTecaji, dmTecaji);
  Application.CreateForm(TfrmImpulzi, frmImpulzi);
  Application.CreateForm(TfrmIzbiraBox, frmIzbiraBox);
  Application.CreateForm(TdmAIOsnovaSeq, dmAIOsnovaSeq);
  Application.CreateForm(TdmAIOsnovaSeqRCP, dmAIOsnovaSeqRCP);
  Application.CreateForm(TdmAIGosti, dmAIGosti);
  Application.CreateForm(TdmGosti, dmGosti);
  Application.CreateForm(TdlgOsnova, dlgOsnova);
  Application.CreateForm(TdlgGostiHitro, dlgGostiHitro);
  Application.CreateForm(TdlgGosti, dlgGosti);
  Application.CreateForm(TfrmIzbiraStoritev, frmIzbiraStoritev);
  Application.CreateForm(TdmAITelPrij, dmAITelPrij);
  Application.CreateForm(TQR_Obrazec_Morje, QR_Obrazec_Morje);
  Vizitka.Hide;
  Vizitka.Free;
  Vizitka := nil;
  if not dmPrijava.Prijava then
    Application.Terminate
  else
    Application.Run;
end.
