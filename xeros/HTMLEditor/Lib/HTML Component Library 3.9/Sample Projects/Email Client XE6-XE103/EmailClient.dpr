program EmailClient;

uses
  Forms,
  htcanvas,
  htcanvasgdi,
  UnitMain in 'UnitMain.pas' {MainForm},
  UnitAccount in 'UnitAccount.pas' {AccountForm};

{$R *.res}

begin
  Application.Initialize;
  HtDefaultCanvasClass := THtCanvasGDI;
  Application.MainFormOnTaskbar := True;
  Application.Title := 'Email Client Demo';
  Application.CreateForm(TMainForm, MainForm);
  Application.Run;
end.
