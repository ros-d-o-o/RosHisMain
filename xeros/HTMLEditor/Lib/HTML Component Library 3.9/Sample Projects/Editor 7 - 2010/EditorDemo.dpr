program EditorDemo;

uses
  Forms,
  htcanvas,
  htcanvasgdi,
  htcanvasgdip,
  htcanvasdx,
  Unit1 in 'Unit1.pas' {Form1};

{$R *.res}

begin
  Application.Initialize;
  HtDefaultCanvasClass := THtCanvasDX;
  Application.CreateForm(TForm1, Form1);
  Application.Run;
end.
