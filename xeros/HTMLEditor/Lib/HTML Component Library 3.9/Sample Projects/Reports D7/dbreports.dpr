program dbreports;

uses
  Forms,
  Unit1 in 'Unit1.pas' {Form1},
  Themes,
  htcanvas,
  htcanvasgdi,
  htcanvasgdip,
  udbselect in 'udbselect.pas' {DBSelectForm};


{$R *.res}

begin
  Application.Initialize;
  HtDefaultCanvasClass:=THtCanvasGDI;
  Application.CreateForm(TForm1, Form1);
  Application.CreateForm(TDBSelectForm, DBSelectForm);
  System.IsMultiThread:=true;
  Application.Run;
end.
