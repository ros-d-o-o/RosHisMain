program HunspellDemo;

uses
  Vcl.Forms,
  htcanvas,
  htcanvasdx,
  Unit1 in 'Unit1.pas' {Form40};

{$R *.res}

begin
  Application.Initialize;
  HtDefaultCanvasClass := THTCanvasDX;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TForm40, Form40);
  Application.Run;
end.
