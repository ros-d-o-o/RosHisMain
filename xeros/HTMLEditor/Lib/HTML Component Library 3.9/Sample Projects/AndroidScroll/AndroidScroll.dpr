program AndroidScroll;

uses
  System.StartUpCopy,
  FMX.Forms,
  htcanvas,
  {$IFDEF ANDROID}
  fmx.htcanvasandroid,
  {$ENDIF }
  Unit1 in 'Unit1.pas' {Form1};

{$R *.res}

begin
  Application.Initialize;
  ReportMemoryLeaksOnShutdown := true;
  {$IFDEF ANDROID}
  HtFMXDefaultCanvasClass := THtCanvasAndroid;
  {$ENDIF}
  Application.CreateForm(TForm1, Form1);
  Application.Run;
end.
