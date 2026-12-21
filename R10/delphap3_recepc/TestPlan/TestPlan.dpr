program TestPlan;

uses
  Forms,
  FormPlan in 'FormPlan.pas' {frmPlan},
  BazeROS in '..\Skupni\BazeROS.pas' {dmBazeROS: TDataModule},
  Global_params in '..\Recp_skupni\Global_params.pas';

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TfrmPlan, frmPlan);
  Application.CreateForm(TdmBazeROS, dmBazeROS);
  Application.Run;
end.
