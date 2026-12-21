program Rec_utils;

uses
  Forms,
  FormRec_utils in 'FormRec_utils.pas' {frmRec_utils},
  BazeROS in '..\Skupni\BazeROS.pas' {dmBazeROS: TDataModule},
  AppGlob in '..\lib\Appglob.pas',
  DataRec_init in '..\Recp_skupni\DataRec_init.pas' {dmRec_init: TDataModule},
  DataSQL in '..\lib\DataSQL.pas' {dmSQL: TDataModule},
  Global_params in '..\Recp_skupni\Global_params.pas',
  OdjavaGlob in '..\Recp_skupni\OdjavaGlob.pas',
  DataRec_utils in 'DataRec_utils.pas' {dmRec_utils: TDataModule},
  FormEditSint_statist in 'FormEditSint_statist.pas' {frmEditSint_statist},
  FormIzbiraOdDoDatuma in 'FormIzbiraOdDoDatuma.pas' {frmOdDoDatum},
  FormQR_FinPromet in 'FormQR_FinPromet.pas' {QR_FinPromet: TQuickRep},
  KasaTiskalnik in '..\Odjava\KasaTiskalnik.pas',
  FormSint_placila in 'FormSint_placila.pas' {frmSint_placila},
  FormSint_statist in 'FormSint_statist.pas' {frmSint_statist},
  FormEditSint_placila in 'FormEditSint_placila.pas' {frmEditSint_placila};

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TdmBazeROS, dmBazeROS);
  Application.CreateForm(TdmRec_init, dmRec_init);
  Application.CreateForm(TdmSQL, dmSQL);
  Application.CreateForm(TdmRec_utils, dmRec_utils);
  Application.CreateForm(TfrmRec_utils, frmRec_utils);
  Application.CreateForm(TfrmEditSint_statist, frmEditSint_statist);
  Application.CreateForm(TfrmOdDoDatum, frmOdDoDatum);
  Application.CreateForm(TQR_FinPromet, QR_FinPromet);
  Application.CreateForm(TfrmSint_placila, frmSint_placila);
  Application.CreateForm(TfrmSint_statist, frmSint_statist);
  Application.CreateForm(TfrmEditSint_placila, frmEditSint_placila);
  Application.Run;
end.
