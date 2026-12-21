program SALTO;

uses
  Vcl.Forms,
  SALTOTester in 'SALTOTester.pas' {Form1},
  SALTOConnector in 'SALTOConnector.pas' {modulSALTO},
  Globals in 'Globals.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TForm1, Form1);
  BeriIniFile();
  Application.CreateForm(TmodulSALTO, modulSALTO);
  Application.Run;
end.
