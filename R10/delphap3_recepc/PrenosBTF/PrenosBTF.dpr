program PrenosBTF;

uses
  Forms,
  FormPrenosPartner in 'FormPrenosPartner.pas' {frmPrenosPartner},
  AppGlob in '..\lib\Appglob.pas',
  PrenosPartnerji in 'PrenosPartnerji.pas',
  dataBTF in 'dataBTF.pas' {dmBTF: TDataModule},
  DataPrenos in '..\Skupni\DataPrenos.pas' {dmPrenos: TDataModule},
  FormPrenosGost in 'FormPrenosGost.pas' {frmPrenosGost},
  FormPrenosBTF in 'FormPrenosBTF.pas' {frmPrenosBTF},
  BazeROS in '..\Skupni\BazeROS.pas' {dmBazeROS: TDataModule},
  DataAIOsnovaSeq in '..\Skupni\DataAIOsnovaSeq.pas' {dmAIOsnovaSeq: TDataModule},
  DataAIOsnovaSeqRCP in '..\Skupni\DataAIOsnovaSeqRCP.pas' {dmAIOsnovaSeqRCP: TDataModule},
  DataSQL in '..\lib\DataSQL.pas' {dmSQL: TDataModule};

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TdmBazeROS, dmBazeROS);
  Application.CreateForm(TdmAIOsnovaSeq, dmAIOsnovaSeq);
  Application.CreateForm(TdmAIOsnovaSeqRCP, dmAIOsnovaSeqRCP);
  Application.CreateForm(TdmSQL, dmSQL);
  Application.CreateForm(TdmBTF, dmBTF);
  Application.CreateForm(TdmPrenos, dmPrenos);
  Application.CreateForm(TfrmPrenosBTF, frmPrenosBTF);
  Application.CreateForm(TfrmPrenosPartner, frmPrenosPartner);
  Application.CreateForm(TfrmPrenosGost, frmPrenosGost);
  Application.Run;
end.
