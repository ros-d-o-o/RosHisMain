program Project1;

uses
  Forms,
  Unit1 in 'Unit1.pas' {Form1},
  ms in 'ms.pas' {frmMSender},
  AppGlob in 'Appglob.pas';

{$R *.RES}

begin
  Application.Initialize;
  Application.Title := 'MessageSender';
  Application.CreateForm(TForm1, Form1);
  Application.Run;
end.
