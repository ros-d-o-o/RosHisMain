program DButil;

uses
  Forms,
  Main in 'MAIN.PAS' {MainForm},
  DlgDButil in 'DlgDButil.pas' {DBdlg},
  ImpExp in 'ImpExp.pas';

{$R *.RES}

begin
  Application.Title := 'DButil';
  Application.CreateForm(TMainForm, MainForm);
  Application.CreateForm(TDBdlg, DBdlg);
  Application.Run;
end.
