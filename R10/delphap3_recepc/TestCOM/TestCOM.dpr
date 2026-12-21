program TestCOM;

uses
  Forms,
  Test_com in 'Test_com.pas' {Form1};

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TForm1, Form1);
  Application.Run;
end.
