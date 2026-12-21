program Telefonija;

uses
  Forms,
  frmMain in 'frmMain.pas' {Form1},
  BazeROS in 'BazeROS.pas' {dmBazeROS: TDataModule},
  AppGlob in '..\lib\Appglob.pas',
  TMDataM in '..\lib\TMDataM.pas' {MDataModule: TDataModule},
  DataSQL in '..\lib\DataSQL.pas' {dmSQL: TDataModule},
  Global_params in 'Global_params.pas',
  UnitPrevod in '..\Recp_skupni\UnitPrevod.pas',
  DataPrevod in '..\Recp_skupni\DataPrevod.pas' {dmPrevod: TDataModule},
  DataPyTVToRec in 'DataPyTVToRec.pas' {dmPyTVToRec: TDataModule},
  Caracas in 'Caracas.pas',
  DataAIOsnovaSeq in '..\Skupni\DataAIOsnovaSeq.pas' {dmAIOsnovaSeq: TDataModule},
  DataAutoincPTT in 'DataAutoincPTT.pas' {dmAIPTT: TDataModule},
  DataTecaji in '..\Recp_skupni\DataTecaji.pas' {dmTecaji: TDataModule},
  DataAITelPrij in '..\Recp_skupni\DataAITelPrij.pas' {dmAITelPrij: TDataModule},
  StrFunc in 'StrFunc.pas',
  fidelioServerInterface in 'fidelioServerInterface.pas' {FidelioServer: TDataModule},
  fidelioServerInterface1 in 'fidelioServerInterface1.pas' {FidelioServer1: TDataModule},
  pctcInterface in 'PCTC\pctcInterface.pas' {frmPCTC},
  EclipseInterface in 'Eclipse\EclipseInterface.pas' {frmEclipse},
  ahlServer in 'AHL\ahlServer.pas' {ahlServer: TDataModule},
  inhova in 'INHOVA\inhova.pas' {inhovaClient: TDataModule};

{$R *.RES}

begin
  Application.Initialize;
  Application.Title := 'ROS Anywhere';
  Application.CreateForm(TdmBazeROS, dmBazeROS);
  Application.CreateForm(TdmSQL, dmSQL);
  Application.CreateForm(TdmPrevod, dmPrevod);
  Application.CreateForm(TdmPyTVToRec, dmPyTVToRec);
  Application.CreateForm(TdmAIOsnovaSeq, dmAIOsnovaSeq);
  Application.CreateForm(TdmAIPTT, dmAIPTT);
  Application.CreateForm(TdmTecaji, dmTecaji);
  Application.CreateForm(TdmAITelPrij, dmAITelPrij);
  Application.CreateForm(TForm1, Form1);
  Application.Run;
end.
