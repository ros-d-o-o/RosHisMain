program Project1;

uses
  Forms,
  Unit1 in 'Unit1.pas' {Form1},
  lcc_enc_TLB in 'lcc_enc_TLB.pas';

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TForm1, Form1);
  Application.Run;
end.
