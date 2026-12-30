program DXSpellDemo;

uses
  Vcl.Forms,
  htcanvas,
  htcanvasdx,
  Unit29 in 'Unit29.pas' {DXSpellForm};

{$R *.res}

begin
  Application.Initialize;
  HtDefaultCanvasClass := THtCanvasDX;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TDXSpellForm, DXSpellForm);
  Application.Run;
end.
