program InportExport;

uses
  Forms,
  MainForm in 'MainForm.pas' {frmInportExport},
  ImpExp in 'ImpExp.pas';

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TfrmInportExport, frmInportExport);
  Application.Run;
end.
