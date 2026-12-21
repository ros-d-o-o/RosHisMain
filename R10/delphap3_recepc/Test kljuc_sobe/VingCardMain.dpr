program VingCardMain;

uses
  Forms,
  FormVingCardMain in 'FormVingCardMain.pas' {frmKartPrijMain},
  DataAIOsnovaSeq in '..\Skupni\DataAIOsnovaSeq.pas' {dmAIOsnovaSeq: TDataModule},
  DataAutoincKP in 'DataAutoincKP.pas' {dmAIKartPrij: TDataModule},
  DataKartPrij in 'DataKartPrij.pas' {dmKartPrij: TDataModule},
  FormKartPrij in 'FormKartPrij.pas' {frmKartPrij_soba},
  BazeROS in '..\Skupni\BazeROS.pas' {dmBazeROS: TDataModule},
  DataSQL in '..\lib\DataSQL.pas' {dmSQL: TDataModule},
  Global_params in '..\Recp_skupni\Global_params.pas',
  AppGlob in '..\lib\Appglob.pas',
  FormDelamPozor in '..\Recp_skupni\FormDelamPozor.pas' {frmDelamPozor},
  FormVingPremesti in 'FormVingPremesti.pas' {frmVingPremesti},
  FormPripravaKartPrij in 'FormPripravaKartPrij.pas' {frmPripravaKartPrij},
  OdjavaGlob in '..\Recp_skupni\OdjavaGlob.pas',
  FormDodajPripravaKartPrij in 'FormDodajPripravaKartPrij.pas' {frmDodajPripravo},
  UnitListeREC in '..\Skupni\UnitListeREC.pas',
  lcc_tool_API in '..\kljuc_sobe\lcc_tool_API.pas';

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TdmBazeROS, dmBazeROS);
  Application.CreateForm(TdmSQL, dmSQL);
  Application.CreateForm(TdmAIOsnovaSeq, dmAIOsnovaSeq);
  Application.CreateForm(TdmAIKartPrij, dmAIKartPrij);
  Application.CreateForm(TdmKartPrij, dmKartPrij);
  Application.CreateForm(TfrmKartPrijMain, frmKartPrijMain);
  Application.CreateForm(TfrmKartPrij_soba, frmKartPrij_soba);
  Application.CreateForm(TfrmDelamPozor, frmDelamPozor);
  Application.CreateForm(TfrmVingPremesti, frmVingPremesti);
  Application.CreateForm(TfrmPripravaKartPrij, frmPripravaKartPrij);
  Application.CreateForm(TfrmDodajPripravo, frmDodajPripravo);
  Application.Run;
end.
