program VingCardVision;

uses
  Forms,
  VCVmain in 'VCVmain.pas' {Form1},
  VCVision in 'VCVision.pas';

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TForm1, Form1);
  Application.Run;
end.
