program VingCardVision;

uses
  Forms,
  VCVmain in 'VCVmain.pas' {Form1},
  VingCard in 'VingCard.pas',
  Unit1 in 'Unit1.pas' {DataModule1: TDataModule};

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TForm1, Form1);
  Application.CreateForm(TDataModule1, DataModule1);
  Application.Run;
end.
