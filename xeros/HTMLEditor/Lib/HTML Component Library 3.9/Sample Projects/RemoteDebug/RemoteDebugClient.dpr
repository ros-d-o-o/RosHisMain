program RemoteDebugClient;

uses
  Vcl.Forms,
  uMain in 'uMain.pas' {Form42};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TForm42, Form42);
  Application.Run;
end.
