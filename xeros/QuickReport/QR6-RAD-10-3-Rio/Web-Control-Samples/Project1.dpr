program Project1;

uses
  Vcl.Forms,
  mainu in 'mainu.pas' {Form1},
  WebContTest in 'WebContTest.pas' {Form2},
  standWebPreview in 'standWebPreview.pas' {standPrevFrm},
  QRWebPreviewAu in 'QRWebPreviewAu.pas' {WebPreviewfrmA},
  webIntroForm in 'webIntroForm.pas' {frmWebIntro},
  webtabunit in 'webtabunit.pas' {WebTabrep},
  introRepUnit in 'introRepUnit.pas' {IntRepForm};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TForm1, Form1);
  Application.CreateForm(TForm2, Form2);
  Application.CreateForm(TstandPrevFrm, standPrevFrm);
  Application.CreateForm(TWebPreviewfrmA, WebPreviewfrmA);
  Application.CreateForm(TfrmWebIntro, frmWebIntro);
  Application.CreateForm(TWebTabrep, WebTabrep);
  Application.CreateForm(TIntRepForm, IntRepForm);
  Application.Run;
end.
