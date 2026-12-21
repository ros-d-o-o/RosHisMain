program lcc_enc_test_d3;

uses
  Forms,
  lcc_enc_test_d3_main in 'lcc_enc_test_d3_main.pas' {Form_Main},
  lcc_enc_TLB in 'lcc_enc_TLB.pas';

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TForm_Main, Form_Main);
  Application.Run;
end.
