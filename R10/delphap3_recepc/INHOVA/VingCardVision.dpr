program VingCardVision;

uses
  Forms,
  inhova in 'inhova.pas',
  VCVmain in 'VCVmain.pas' {Form1};

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TForm1, Form1);
  Application.Run;
end.
