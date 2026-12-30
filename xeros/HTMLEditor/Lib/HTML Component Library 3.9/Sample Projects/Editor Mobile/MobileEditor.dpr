program MobileEditor;

uses
  System.StartUpCopy,
  FMX.Forms,
  htcanvas,
  fmx.htcanvasfmx,
  {$IFDEF ANDROID}
  fmx.htcanvasandroid,
  {$ENDIF}
  Unit1 in 'Unit1.pas' {Form7};

{$R *.res}

begin
  Application.Initialize;
  HtFMXDefaultCanvasClass := THTCanvasAndroid;
  Application.CreateForm(TForm7, Form7);
  Application.Run;
end.
