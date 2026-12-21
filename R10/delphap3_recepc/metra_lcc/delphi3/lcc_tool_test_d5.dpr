program lcc_tool_test_d5;

uses
  Forms,
  main in 'main.pas' {Form_Main},
  lcc_tool_API in '..\lcc_tool_API.pas';

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TForm_Main, Form_Main);
  Application.Run;
end.
