program TestRecp;

uses
  Forms,
  Main in 'Main.pas' {FrmMain},
  Rezervacije in '..\recepcija\Rezervacije.pas',
  DataOsnova in '..\LIB\DATAOSNOVA.PAS' {dmOsnova: TDataModule},
  DialogOsnova in '..\LIB\DialogOsnova.pas' {dlgOsnova},
  DfVizitk in 'Dfvizitk.pas' {frmVizitka},
  UnitPrevod in '..\Recp_skupni\UnitPrevod.pas',
  AppGlob in '..\lib\Appglob.pas';

{$R *.RES}

begin
  Vizitka := TfrmVizitka.Create(Application);
  Vizitka.Show;
  Vizitka.Update;
  Application.Initialize;
  Application.CreateForm(TFrmMain, FrmMain);
  Rezervacije.Inicializacija;

  Vizitka.Hide;
  Vizitka.Free;
  Vizitka := nil;

  Application.Run;
end.
