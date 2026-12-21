program Project1;

uses
  Forms,
  main in 'main.pas' {frmMain},
  messaging in 'messaging.pas' {frmMessaging},
  AppGlob in 'Appglob.pas';

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TfrmMain, frmMain);
  Application.Run;
end.
