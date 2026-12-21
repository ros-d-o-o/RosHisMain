program MipsApp;

uses
  Forms,
  Main in 'MAIN.PAS' {MainForm},
  DataOsnova in 'DataOsnova.pas' {dmOsnova: TDataModule},
  AppGlob in 'AppGlob.pas',
  FormOsnova in 'FormOsnova.pas' {frmOsnova},
  DialogOsnova in 'DialogOsnova.pas' {dlgOsnova};

{$R *.RES}

begin
  Application.CreateForm(TMainForm, MainForm);
  Application.CreateForm(TdmOsnova, dmOsnova);
  Application.CreateForm(TfrmOsnova, frmOsnova);
  Application.CreateForm(TdlgOsnova, dlgOsnova);
  Application.Run;
end.
