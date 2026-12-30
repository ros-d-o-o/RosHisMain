program CSSTransforms;

uses
  Vcl.Forms,
  htcanvas,
  htcanvasdx,
  htcanvasgdip,
  htcanvasgdi,
  UnitMain in 'UnitMain.pas' {Form1};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TForm1, Form1);
  Application.Run;
end.
