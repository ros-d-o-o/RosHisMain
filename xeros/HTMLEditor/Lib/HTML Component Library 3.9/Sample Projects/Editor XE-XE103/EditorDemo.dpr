program EditorDemo;

uses
  Windows,
  Forms,
  Types,
  htcanvas,
  htcanvasgdi,
  htcanvasGDIP,
  Unit1 in 'Unit1.pas' {Form1},
  uAddImage in 'uAddImage.pas' {AddImageForm},
  Themes
  {$IFDEF DXEUP},Styles{$ENDIF};

{$R *.res}

begin
  Application.Initialize;
  ReportMemoryLeaksOnShutdown := true;
  {$IFDEF DXEUP}
  Application.MainFormOnTaskbar := True;
  {$ENDIF}
  HtDefaultCanvasClass := THtCanvasGDI;
  Application.CreateForm(TForm1, Form1);
  Application.Run;
end.
