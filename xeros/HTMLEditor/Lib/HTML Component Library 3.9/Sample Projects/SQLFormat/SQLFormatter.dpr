program SQLFormatter;

uses
  Vcl.Forms,
  Htcanvas,
  htcanvasgdi,
  Unit1 in 'Unit1.pas' {SQLDemoForm};

{$R *.res}

begin
  Application.Initialize;
  HtDefaultCanvasClass := THtCanvasGdi;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TSQLDemoForm, SQLDemoForm);
  Application.Run;
end.
