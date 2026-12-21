program VDAMRM;

uses
  Forms,
  main in 'main.pas' {Form1},
  mrm in 'mrm.pas' {frmMRM};

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TForm1, Form1);
  Application.Run;
end.
