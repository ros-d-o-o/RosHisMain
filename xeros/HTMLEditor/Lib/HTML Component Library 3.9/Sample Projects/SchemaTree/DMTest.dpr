program DMTest;

uses
  Vcl.Forms,
  htcanvas,
  htcanvasgdi,
  Unit1 in 'Unit1.pas' {MainForm};

{$R *.res}

begin
  Application.Initialize;
  HtDefaultCanvasClass := THtCanvasGDI;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TMainForm, MainForm);
  Application.Run;
end.
