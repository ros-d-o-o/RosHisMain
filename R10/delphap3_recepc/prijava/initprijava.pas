unit initprijava;

interface
  procedure Inicializacija;
  procedure ZazeniPrijavo;

implementation

uses
  Classes,
  Forms,
  Main,
  AppGlob,
  DataOsnova,
  DialogOsnova,
  FormOsnova,
  BazeROS,
  DataPrijava,
  Globals,
  FormIzpisSifrantov,
  DialogPrijave,
  DataPremestitve,
  DataGosti,
  DialogGosti,
  DialogSpoli,
  DataSQL,
  UnitListeREC,
  DataProstori,
  OdjavaGlob,
  DataStor_Cenik,
  DataKronologija,
  DataAIOsnovaSeq,
  DialogDodatneStoritve,
  DialogDodajStoritev,
  DataRec_init,
  DialogObroki,
  Global_params,
  DataKartPrij,
  DataAutoincKP,
  DataAIOsnovaSeqRCP,
  FormDelamPozor,
  DataPartner,
  FormDodajPartner,
  DataAITelPrij,
  DataCheckPTT,
  FormPrenosNPL,
  FormPrenosREZ,
  DataTecaji,
  FormPrijavaTipi,
  FormListaGostov,
  DialogSelitevObrata;

procedure ZazeniPrijavo;
begin
  mainform.showmodal;
end;

procedure Inicializacija;

  procedure CreateForm(FormClass: TComponentClass; var Reference);
  begin
    if not Assigned(TComponent(Reference)) then
      Application.CreateForm(FormClass, Reference);
  end;

BEGIN
  CreateForm(TdmBazeROS, dmBazeROS);
  CreateForm(TdmAIOsnovaSeq, dmAIOsnovaSeq);
  CreateForm(TdmAIOsnovaSeqRCP, dmAIOsnovaSeqRCP);
  CreateForm(TdmSQL, dmSQL);
  CreateForm(TdmRec_init, dmRec_init);
  CreateForm(TdmPrijave, dmPrijave);
  CreateForm(TdmPremestitve, dmPremestitve);
  CreateForm(TdmAIKartPrij, dmAIKartPrij);
  CreateForm(TdmKartPrij, dmKartPrij);
  CreateForm(TdmAITelPrij, dmAITelPrij);
  CreateForm(TdmCheckPTT, dmCheckPTT);
  CreateForm(TMainForm, MainForm);
  CreateForm(TdlgPrijave, dlgPrijave);
  CreateForm(TdmGosti, dmGosti);
  CreateForm(TdmTecaji, dmTecaji);
  CreateForm(TdlgGosti, dlgGosti);
  CreateForm(TDlgSpoli, DlgSpoli);
  CreateForm(TdmProstori, dmProstori);
  CreateForm(TdmStor_Cenik, dmStor_Cenik);
  CreateForm(TdmKronologija, dmKronologija);
  CreateForm(TfrmDelamPozor, frmDelamPozor);
  CreateForm(TdmPartner, dmPartner);
  CreateForm(TfrmPrenos, frmPrenos);
  CreateForm(TfrmPrenosREZ, frmPrenosREZ);
  CreateForm(TdlgSelitevObrata, dlgSelitevObrata);
  CreateForm(TfrmPrijavaTipi, frmPrijavaTipi);
END;

end.
