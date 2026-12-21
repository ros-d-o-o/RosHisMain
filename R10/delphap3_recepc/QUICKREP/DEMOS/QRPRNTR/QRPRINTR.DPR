program qrprintr;

uses
  Forms,
  fileprnt in 'fileprnt.pas' {DemoForm};

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TDemoForm, DemoForm);
  Application.Run;
end.
