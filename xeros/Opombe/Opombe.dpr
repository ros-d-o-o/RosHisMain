program Opombe;



uses
  Vcl.Forms,
  FormMain in 'FormMain.pas' {frmMain},
  DataROpomba in 'DataROpomba.pas' {dmROpombe: TDataModule},
  DialogROpombe in 'DialogROpombe.pas' {dlgROpombe},
  FormROpombe in 'FormROpombe.pas' {frmROpombe},
  FormTest in 'FormTest.pas' {frmTestSplitter},
  BazeRos in 'BazeRos.pas' {dmBazeRos: TDataModule},
  Appglob in 'Utils\NewLib\Appglob.pas',
  DialogRONabor in 'DialogRONabor.pas',
  DialogROSifrant in 'DialogROSifrant.pas' {dlgROSifrant},
  StrFunc in 'Utils\StrFunc.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TdmBazeRos, dmBazeRos);
  Application.CreateForm(TfrmMain, frmMain);
  Application.CreateForm(TdmROpombe, dmROpombe);
  Application.CreateForm(TdlgROSifrant, dlgROSifrant);
  //  Application.CreateForm(TdmAIOsnovaSeq, dmAIOsnovaSeq);
  Application.CreateForm(TfrmROpombe, frmROpombe);
//  Application.CreateForm(TfrmStyles, frmStyles);
  Application.CreateForm(TfrmTestSplitter, frmTestSplitter);
  //Application.CreateForm(TfrmUrejanjeOpombe, frmUrejanjeOpombe);
  //  Application.CreateForm(TdmPcrmPartnerji, dmPcrmPartnerji);
//  Application.CreateForm(TdmPcrmInterAkcija, dmPcrmInterAkcija);
//  Application.CreateForm(TdmPcrmKontakti, dmPcrmKontakti);
//  Application.CreateForm(TdmPcrmRealizacija, dmPcrmRealizacija);
  //  Application.CreateForm(TfrmPcrmPartnerji, frmPcrmPartnerji);
  Application.Run;
end.
