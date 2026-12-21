program PTT;

uses
  Forms,
  FormPTTmain in 'FormPTTmain.pas' {frmPTTmain},
  DataAIOsnovaSeq in '..\Skupni\DataAIOsnovaSeq.pas' {dmAIOsnovaSeq: TDataModule},
  DataAutoincPTT in 'DataAutoincPTT.pas' {dmAIPTT: TDataModule},
  DataPTT in 'DataPTT.pas' {dmPTT: TDataModule},
  DataSQL in '..\lib\DataSQL.pas' {dmSQL: TDataModule},
  AppGlob in '..\lib\Appglob.pas',
  Global_params in '..\Recp_skupni\Global_params.pas',
  BazeROS in '..\Skupni\BazeROS.pas' {dmBazeROS: TDataModule},
  CaracasUtils in 'CaracasUtils.pas',
  PTT_TLB in 'PTT_TLB.pas',
  PTTA in 'PTTA.pas' {PTTAuto: CoClass},
  SerijskaKomunikacija in '..\ComPort\SerijskaKomunikacija.pas' {SK: TDataModule},
  DataAlcatel in 'DataAlcatel.pas' {dmAlcatel: TDataModule},
  DataPrevod in '..\Recp_skupni\DataPrevod.pas' {dmPrevod: TDataModule},
  UnitPrevod in '..\Recp_skupni\UnitPrevod.pas';

{$R *.TLB}

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TdmBazeROS, dmBazeROS);
  Application.CreateForm(TdmSQL, dmSQL);
  Application.CreateForm(TdmAIOsnovaSeq, dmAIOsnovaSeq);
  Application.CreateForm(TdmAIPTT, dmAIPTT);
  Application.CreateForm(TdmPTT, dmPTT);
  Application.CreateForm(TfrmPTTmain, frmPTTmain);
  Application.CreateForm(TSK, SK);
  Application.CreateForm(TdmPrevod, dmPrevod);
  Application.Run;
end.
