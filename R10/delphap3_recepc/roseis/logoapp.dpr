program LogoApp;

uses
  Forms,
  LogoMain in 'LogoMain.pas' {LogoAppForm},
  About in 'ABOUT.PAS' {AboutBox},
  DataDQ in 'DataDQ.pas' {dmDQ: TDataModule},
  FormDQ in 'FormDQ.pas' {frmHotel},
  FormDQ2 in 'FormDQ2.pas' {frmHotel2},
  FormDQ3graph in 'FormDQ3graph.pas' {frmHotel3},
  FormZasedi in 'FormZasedi.pas' {frmZasedi},
  FormDQ4Graph in 'FormDQ4Graph.pas' {frmHotel4},
  DataStoritve in 'DataStoritve.pas' {dmStoritve: TDataModule},
  FormDQStoritve in 'FormDQStoritve.pas' {frmStoritve},
  FormDQStoritve1 in 'FormDQStoritve1.pas' {frmStoritve1},
  DataDQPopusti in 'DataDQPopusti.pas' {dmPopusti: TDataModule},
  DataDQPlacila in 'DataDQPlacila.pas' {dmPlacila: TDataModule},
  FormDQPopusti in 'FormDQPopusti.pas' {frmPopusti},
  FormDQPlacila in 'FormDQPlacila.pas' {frmPlacila},
  DataDQgosti in 'DataDQgosti.pas' {dmGosti: TDataModule},
  DataDQsobe in 'DataDQsobe.pas' {dmSobe: TDataModule},
  FormDQgosti in 'FormDQgosti.pas' {frmGosti},
  FormDQsobe in 'FormDQsobe.pas' {frmSobe},
  DataPlahta in 'DataPlahta.pas' {dmPlahta: TDataModule},
  FormPlahta in 'FormPlahta.pas' {frmPlahta},
  FormPlahtaTipi in 'FormPlahtaTipi.pas' {frmPlahtaTipi},
  DataPremestitev in 'DataPremestitev.pas' {dmPremestitve: TDataModule},
  DialogGost in 'DialogGost.pas' {dlgGosti},
  FormTestSQL in 'FormTestSQL.pas' {Form1};

{$R *.RES}
{$R LOGOSTRS.RES}

begin
  Application.CreateForm(TLogoAppForm, LogoAppForm);
  Application.CreateForm(TAboutBox, AboutBox);
  Application.CreateForm(TdmDQ, dmDQ);
  Application.CreateForm(TfrmHotel, frmHotel);
  Application.CreateForm(TfrmHotel2, frmHotel2);
  Application.CreateForm(TfrmHotel3, frmHotel3);
  Application.CreateForm(TfrmZasedi, frmZasedi);
  Application.CreateForm(TfrmHotel4, frmHotel4);
  Application.CreateForm(TdmStoritve, dmStoritve);
  Application.CreateForm(TfrmStoritve, frmStoritve);
  Application.CreateForm(TfrmStoritve1, frmStoritve1);
  Application.CreateForm(TdmPopusti, dmPopusti);
  Application.CreateForm(TdmPlacila, dmPlacila);
  Application.CreateForm(TfrmPopusti, frmPopusti);
  Application.CreateForm(TfrmPlacila, frmPlacila);
  Application.CreateForm(TdmGosti, dmGosti);
  Application.CreateForm(TdmSobe, dmSobe);
  Application.CreateForm(TfrmGosti, frmGosti);
  Application.CreateForm(TfrmSobe, frmSobe);
  Application.CreateForm(TdmPlahta, dmPlahta);
  Application.CreateForm(TfrmPlahta, frmPlahta);
  Application.CreateForm(TfrmPlahtaTipi, frmPlahtaTipi);
  Application.CreateForm(TdmPremestitve, dmPremestitve);
  Application.CreateForm(TdlgGosti, dlgGosti);
  Application.CreateForm(TForm1, Form1);
  Application.Run;
end.
 