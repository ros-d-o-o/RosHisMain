program Project1;

uses
  Forms,
  Unit1 in 'Unit1.pas' {Form1},
  KasaQuickReport in 'KasaQuickReport.pas' {KasaQReport: TQuickRep},
  KasaTiskalnik in 'KasaTiskalnik.pas',
  KasaVariable in 'KasaVariable.pas';

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TForm1, Form1);
  Application.CreateForm(TKasaQReport, KasaQReport);
  Application.Run;
end.
