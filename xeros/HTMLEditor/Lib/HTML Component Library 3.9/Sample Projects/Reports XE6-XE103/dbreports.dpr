program dbreports;

uses
  Vcl.Forms,
  Unit1 in 'Unit1.pas' {Form1},
  Vcl.Themes,
  Vcl.Styles,
  htcanvas,
  htcanvasgdi,
  htcanvasgdip,
  udbselect in 'udbselect.pas' {DBSelectForm};


{$R *.res}

begin
  Application.Initialize;
  HtDefaultCanvasClass:=THtCanvasGDI;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TForm1, Form1);
  Application.CreateForm(TDBSelectForm, DBSelectForm);
  System.IsMultiThread:=true;
  System.NeverSleepOnMMThreadContention:=true;
  Application.Run;
end.
