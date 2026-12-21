program TelefonUtil;

uses
  Forms,
  FormTeleUtil in 'FormTeleUtil.pas' {frmTeleUtil},
  MailSlotUtils in '..\Telefon\MailSlotUtils.pas',
  DataCheckPTT in '..\Recp_skupni\DataCheckPTT.pas' {dmCheckPTT: TDataModule},
  FormCheckInOut in 'FormCheckInOut.pas' {frmCheckInOut},
  Global_params in '..\Recp_skupni\Global_params.pas',
  OdjavaGlob in '..\Recp_skupni\OdjavaGlob.pas',
  FormSintImpulzi in 'FormSintImpulzi.pas' {frmSintImpulzi},
  FormQR_SintImpulzi in 'FormQR_SintImpulzi.pas' {QR_SintImpulzi: TQuickRep},
  DataPrevod in '..\Recp_skupni\DataPrevod.pas' {dmPrevod: TDataModule},
  UnitPrevod in '..\Recp_skupni\UnitPrevod.pas',
  Appglob in '..\lib\Appglob.pas',
  Form_Impulzi in 'Form_Impulzi.pas' {frm_Impulzi},
  FormQR_Impulzi in 'FormQR_Impulzi.pas' {QR_Impulzi: TQuickRep},
  UnitKonvertSQL in '..\lib\UnitKonvertSQL.pas',
  DataAIOsnovaSeq in '..\Skupni\DataAIOsnovaSeq.pas' {dmAIOsnovaSeq: TDataModule},
  DataAITelPrij in '..\Recp_skupni\DataAITelPrij.pas' {dmAITelPrij: TDataModule},
  FormCitanjeOsebe in '..\Skupni\FormCitanjeOsebe.pas' {FrmCitanjeOsebe},
  RecpGlob in '..\recepcija\RecpGlob.pas' {dmRecpGlob: TDataModule},
  DataSQL in '..\lib\DataSQL.pas' {dmSQL: TDataModule},
  FormCitanjeOsebeAd in '..\Skupni\FormCitanjeOsebeAd.pas' {FrmCitanjeOsebeAd},
  DataProstori in '..\Recp_skupni\DataProstori.pas' {dmProstori: TDataModule},
  UnitPrivilegiji in '..\Recp_skupni\UnitPrivilegiji.pas',
  BazeROS in '..\skupniNew\BazeROS.pas' {dmBazeRos: TDataModule},
  Facility1_wsdl in '..\Facility\Facility1_wsdl.pas';

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TdmBazeRos, dmBazeRos);
  Application.CreateForm(TdmSQL, dmSQL);
  Application.CreateForm(TdmCheckPTT, dmCheckPTT);
  Application.CreateForm(TfrmTeleUtil, frmTeleUtil);
  Application.CreateForm(TfrmCheckInOut, frmCheckInOut);
  Application.CreateForm(Tfrm_Impulzi, frm_Impulzi);
  Application.CreateForm(TfrmSintImpulzi, frmSintImpulzi);
  Application.CreateForm(TQR_Impulzi, QR_Impulzi);
  Application.CreateForm(TQR_SintImpulzi, QR_SintImpulzi);
  Application.CreateForm(TdmPrevod, dmPrevod);
  Application.CreateForm(TdmAIOsnovaSeq, dmAIOsnovaSeq);
  Application.CreateForm(TdmAITelPrij, dmAITelPrij);
  Application.CreateForm(TFrmCitanjeOsebe, FrmCitanjeOsebe);
  Application.CreateForm(TdmRecpGlob, dmRecpGlob);
  Application.CreateForm(TFrmCitanjeOsebeAd, FrmCitanjeOsebeAd);
  Application.CreateForm(TdmProstori, dmProstori);
  if FDprijava then Begin
    if not frmcitanjeosebeAD.PrecitajOsebo(appglob.Uporabnik) then
      Application.Terminate
    else
      Application.Run;
  end
  else begin
    if not frmCitanjeOsebe.PrecitajOsebo(appglob.Uporabnik,Preverigeslo_prm) then
       Application.Terminate
    else
      Application.Run;
  end;
end.
