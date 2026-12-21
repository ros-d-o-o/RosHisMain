program Rec_test;

uses
  Forms,
  Forma_1 in 'Forma_1.pas' {Form1};

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TForm1, Form1);
  Application.Run;
end.
