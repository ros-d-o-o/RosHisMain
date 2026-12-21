program TestKartPrij;

uses
  Forms,
  FormTestKartPrij in 'FormTestKartPrij.pas' {frmTestKartPrij},
  FormKartPrij in 'FormKartPrij.pas' {frmKartPrij_soba},
  DataKartPrij in 'DataKartPrij.pas' {dmKartPrij: TDataModule},
  BazeROS in '..\Skupni\BazeROS.pas' {dmBazeROS: TDataModule},
  DataAIOsnovaSeq in '..\Skupni\DataAIOsnovaSeq.pas' {dmAIOsnovaSeq: TDataModule},
  DataAutoincKP in 'DataAutoincKP.pas' {dmAIKartPrij: TDataModule},
  DataSQL in '..\lib\DataSQL.pas' {dmSQL: TDataModule},
  VingCard in '..\ComPort\Vingcard.pas',
  SerijskaKomunikacija in '..\ComPort\SerijskaKomunikacija.pas' {SK: TDataModule},
  KodDekodKartice in '..\KDEAuto\KodDekodKartice.pas';

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TdmBazeROS, dmBazeROS);
  Application.CreateForm(TdmSQL, dmSQL);
  Application.CreateForm(TdmAIKartPrij, dmAIKartPrij);
  Application.CreateForm(TdmKartPrij, dmKartPrij);
  Application.CreateForm(TfrmTestKartPrij, frmTestKartPrij);
  Application.CreateForm(TfrmKartPrij_soba, frmKartPrij_soba);
  Application.CreateForm(TSK, SK);
  Application.Run;
end.
