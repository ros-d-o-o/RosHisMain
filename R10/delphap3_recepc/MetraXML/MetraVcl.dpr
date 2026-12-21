program MetraVcl;

uses
  Vcl.Forms,
  UMetraVcl1 in 'UMetraVcl1.pas' {Form1},
  uMetraClient in 'uMetraClient.pas',
  Globals in 'Globals.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TForm1, Form1);
  Application.Run;
end.
