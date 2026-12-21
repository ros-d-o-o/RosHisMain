program decisonq1;

uses
  Forms,
  formdq1 in 'formdq1.pas' {Form1};

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TForm1, Form1);
  Application.Run;
end.
