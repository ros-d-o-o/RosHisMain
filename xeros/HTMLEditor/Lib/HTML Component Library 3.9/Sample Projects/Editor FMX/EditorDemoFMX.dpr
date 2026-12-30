program EditorDemoFMX;

uses
  System.StartUpCopy,
  FMX.Forms,
  FMX.Types,
  htcanvas,
  {$IFDEF OSX}
  fmx.htcanvasOSX,
  {$ENDIF}
  Unit1 in 'Unit1.pas' {MainForm},
  FMXDirect2DFix in 'FMXDirect2DFix.pas',
  fmx.uAddImage in 'fmx.uAddImage.pas' {AddImageForm};

{$R *.res}

begin
  FMXDirect2DFix.TryUseDirect2D;
  Application.Initialize;
  {$IFDEF OSX}
  HtFMXDefaultCanvasClass := THtCanvasOSX;
  {$ENDIF}
  Application.CreateForm(TMainForm, MainForm);
  Application.CreateForm(TAddImageForm, AddImageForm);
  Application.Run;
end.
