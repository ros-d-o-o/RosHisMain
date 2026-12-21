unit InitBelezke;

interface

procedure Inicializacija;
procedure ZazeniBelezke;

implementation
uses
  Classes,
  Forms,
  FormBelezke,
  BazeROS,
  FormBujenje,
  DataBelezke,
  DataSQL,
  DataAIOsnovaSeq,
  DataAutoincBuj,
  DataAITelPrij,
  FormDodajBujenje,
  FormGostjeVSobi,
  OdjavaGlob,
  FormQR_ListaBujenja,
  DataRec_init,
  MailSlotUtils,
  DataCheckPTT,
  Global_params,
  DataAutoincPozab,
  FormPozabljeni,
  FormDodajPozabljeni,
  FormNapakeSob,
  FormDodajNapakeSob,
  DataAutoincSporoc,
  FormSporocila,
  FormDodajSporocila,
  FormQR_Sporocila,
  DataAutoincDepo,
  FormDepo,
  FormDodajDepo,
  FormQR_Depo,
  AppGlob;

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
  CreateForm(TdmAIOsnovaSeq, dmAIOsnovaSeq);
  CreateForm(TdmAIBujenje, dmAIBujenje);
  CreateForm(TdmAIPozab, dmAIPozab);
  CreateForm(TdmAISporoc, dmAISporoc);
  CreateForm(TdmAIDepo, dmAIDepo);
  CreateForm(TdmAITelPrij, dmAITelPrij);
  CreateForm(TdmCheckPTT, dmCheckPTT);
  CreateForm(TdmBelezke, dmBelezke);
  CreateForm(TfrmBelezke, frmBelezke);
  CreateForm(TfrmGostjeVSobi, frmGostjeVSobi);
end;

procedure ZazeniBelezke;
begin
  frmBelezke.ShowModal;
end;

end.
