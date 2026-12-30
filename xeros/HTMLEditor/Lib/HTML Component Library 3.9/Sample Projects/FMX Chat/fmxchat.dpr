program fmxchat;

uses
  System.StartUpCopy,
  FMX.Forms,
  htcanvas,
  {$IFDEF ANDROID}
  fmx.htcanvasandroid,
  {$ENDIF}
  Unit1 in 'Unit1.pas' {ChatForm};

{$R *.res}

begin
  Application.Initialize;
  {$IFDEF ANDROID}
  //HtFMXDefaultCanvasClass := THtCanvasAndroid;
  {$ENDIF}
  Application.CreateForm(TChatForm, ChatForm);
  Application.Run;
end.
