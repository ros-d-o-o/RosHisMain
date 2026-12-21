unit InitOdjava;

interface

procedure Inicializacija;
procedure ZazeniOdjava;

implementation
uses
  Classes,
  Forms,
  BazeROS,
  DataRec_init,
  DataSQL,
  DataKronologija,
  DataAI_Rac,
  DataStor_Cenik,
  DataProstori,
  DataOdjava,
  DataPartner,
  FormOdjava,
  FormDodajStoritev,
  FormPlacila,
  FormDodaj_Placilo,
  FormIzpisRac_U,
  FormIzpisDeliRac_U,
  FormGostjeVSobi,
  FrmPartnerOracle,
  FormNosilec,
  FormDelitev,
  FormPovezave,
  FormIzbiraRacuna,
  FormListaRacunov,
  AppGlob,
  OdjavaGlob,
  Global_params,
  DataAITelPrij,
  DataCheckPTT,
  DataTecaji,
  FormImpulzi,
  MailSlotUtils,
  FormDodajPartner,
  UnitListeREC,
  FormIzbiraBox,
  DataOsnova,
  DataGosti,
  DialogOsnova,
  DialogGosti,
  DialogGostiHitro,
  DataAIOsnovaSeq,
  DataAIGosti,
  Globals,
  DataAIOsnovaSeqRCP,
  FormIzbiraStoritev,
  FormOpomba,
  KasaTiskalnik;

procedure Inicializacija;

  procedure CreateForm(FormClass: TComponentClass; var Reference);
  begin
    if not Assigned(TComponent(Reference)) then
      Application.CreateForm(FormClass, Reference);
  end;

begin
  CreateForm(TdmBazeROS, dmBazeROS);
  CreateForm(TdmRec_init, dmRec_init);
  CreateForm(TdmSQL, dmSQL);
  CreateForm(TdmAI_Rac, dmAI_Rac);
  CreateForm(TdmKronologija, dmKronologija);
  CreateForm(TdmStor_Cenik, dmStor_Cenik);
  CreateForm(TdmProstori, dmProstori);
  CreateForm(TdmOdjava, dmOdjava);
  CreateForm(TdmPartner, dmPartner);
  CreateForm(TdmAITelPrij, dmAITelPrij);
  CreateForm(TdmCheckPTT, dmCheckPTT);
  CreateForm(TfrmOdjava, frmOdjava);
  CreateForm(TfrmDodajStor, frmDodajStor);
  CreateForm(TfrmPlacila, frmPlacila);
  CreateForm(TfrmDodaj_Placilo, frmDodaj_Placilo);
  CreateForm(TQRListForm, QRListForm);
  CreateForm(TQRDeliRacForm, QRDeliRacForm);
  CreateForm(TfrmGostjeVSobi, frmGostjeVSobi);
  CreateForm(TfrmNosilec, frmNosilec);
  CreateForm(TfrmDelitev, frmDelitev);
  CreateForm(TfrmPovezave, frmPovezave);
  CreateForm(TfrmRacuni, frmRacuni);
  CreateForm(TfrmListaRacunov, frmListaRacunov);
  CreateForm(TFrmPartnerSQL, FrmPartnerSQL);
  CreateForm(TdmTecaji, dmTecaji);
  CreateForm(TfrmImpulzi, frmImpulzi);
  CreateForm(TfrmIzbiraBox, frmIzbiraBox);
  CreateForm(TdmAIOsnovaSeq, dmAIOsnovaSeq);
  CreateForm(TdmAIOsnovaSeqRCP, dmAIOsnovaSeqRCP);
  CreateForm(TdmAIGosti, dmAIGosti);
  CreateForm(TdmGosti, dmGosti);
  CreateForm(TdlgOsnova, dlgOsnova);
  CreateForm(TdlgGosti, dlgGosti);
  CreateForm(TdlgGostiHitro, dlgGostiHitro);
  CreateForm(TfrmIzbiraStoritev, frmIzbiraStoritev);
  CreateForm(TfrmOpomba, frmOpomba);
end;

procedure ZazeniOdjava;
begin
  frmOdjava.ShowModal;
end;

end.
