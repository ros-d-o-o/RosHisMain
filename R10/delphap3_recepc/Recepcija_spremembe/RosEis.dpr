program RosEis;

uses
  Forms,
  Main in 'Main.pas' {MainForm},
  About in 'ABOUT.PAS' {AboutBox},
  DataDQ in 'DataDQ.pas' {dmDQ: TDataModule},
  FormDQ in 'FormDQ.pas' {frmHotel},
  FormDQ2 in 'FormDQ2.pas' {frmHotel2},
  FormDQ3graph in 'FormDQ3graph.pas' {frmHotel3},
  FormZasedi in 'FormZasedi.pas' {frmZasedi},
  FormDQ4Graph in 'FormDQ4Graph.pas' {frmHotel4},
  DataStoritve in 'DataStoritve.pas' {dmStoritve: TDataModule},
  FormDQStoritve in 'FormDQStoritve.pas' {frmStoritve},
  FormLetoZased_sobe in 'FormLetoZased_sobe.pas' {frmLetoZased_sobe},
  DataDQPopusti in 'DataDQPopusti.pas' {dmPopusti: TDataModule},
  DataDQPlacila in 'DataDQPlacila.pas' {dmPlacila: TDataModule},
  FormDQPopusti in 'FormDQPopusti.pas' {frmPopusti},
  FormDQPlacila in 'FormDQPlacila.pas' {frmPlacila},
  DataDQgosti in 'DataDQgosti.pas' {dmGosti: TDataModule},
  DataDQsobe in 'DataDQsobe.pas' {dmSobe: TDataModule},
  FormStatistRacuni in 'FormStatistRacuni.pas' {frmStatistRacuni},
  FormDQnocitve in 'FormDQnocitve.pas' {frmNocitve},
  DataPlahta in 'DataPlahta.pas' {dmPlahta: TDataModule},
  FormPlahta in 'FormPlahta.pas' {frmPlahta},
  FormPlahtaTipi in 'FormPlahtaTipi.pas' {frmPlahtaTipi},
  DataPremestitev in 'DataPremestitev.pas' {dmPremestitve: TDataModule},
  DialogGost in 'DialogGost.pas' {dlgGosti},
  FormProsteKapacKategorije in 'FormProsteKapacKategorije.pas' {frmProsteKapacKategor},
  DataDQInverti in 'DataDQInverti.pas' {dmDQInverti: TDataModule},
  FormZpoTipihLeto in 'FormZpoTipihLeto.pas' {FrmZpoTipihLeto},
  DataOsnova in '..\lib\DataOsnova.pas' {dmOsnova: TDataModule},
  AppGlob in '..\lib\Appglob.pas',
  DataTipiProstorovOsnova in 'DataTipiProstorovOsnova.pas',
  BazeROS in '..\Skupni\BazeROS.pas' {dmBazeROS: TDataModule},
  DialogOsnova in '..\lib\DialogOsnova.pas' {dlgOsnova},
  DataPlahtaOsnova in 'DataPlahtaOsnova.pas' {dmPlahtaOsnova: TDataModule},
  DataObdelavaPlahte in 'DataObdelavaPlahte.pas' {dmObdelavaPlahte: TDataModule},
  FormZaPrikaz in 'FormZaPrikaz.pas' {frmZaPrikaz},
  FormPogojiOsnova in '..\lib\FormPogojiOsnova.pas' {frmPogojiOsnova},
  FormPogoji in 'FormPogoji.pas' {frmPogoji},
  FormPogojiTip in 'FormPogojiTip.pas' {frmPogojiTip},
  FormZpoTipu in 'FormZpoTipu.pas' {frmZpoTipu},
  FormPregeldPoTipu in 'FormPregeldPoTipu.pas' {frmPregledPoTipu},
  DfVizitk in 'Dfvizitk.pas' {frmVizitka},
  FormPrikazZakupov in 'FormPrikazZakupov.pas' {frmPrikazZakupov},
  FormPrikazUporabe in 'FormPrikazUporabe.pas' {frmPrikazUporabe},
  FormGrafKreditor in '..\recepcija\FormGrafKreditor.pas' {frmGrafKreditor},
  FormPrintPlahtaKreditor in 'FormPrintPlahtaKreditor.pas' {FrmPrintPlahtaKreditor},
  DataGrafZasedenosti in 'DataGrafZasedenosti.pas' {dmGrafZasedenosti: TDataModule},
  FormPlahtaKreditor in 'FormPlahtaKreditor.pas' {frmPlahtaKreditor},
  UnitKonvertSQL in '..\lib\UnitKonvertSQL.pas',
  DataSQL in '..\lib\DataSQL.pas' {dmSQL: TDataModule},
  FormGrafZasedenosti in 'FormGrafZasedenosti.pas' {frmGrafZasedenosti},
  FormDQStoritve1 in 'FormDQStoritve1.pas' {frmStoritve1},
  FormLetoIndeksi in 'FormLetoIndeksi.pas' {frmLetoIndeksi},
  StrFunc in '..\lib\StrFunc.pas',
  FormQR_LetoIndeksi in 'FormQR_LetoIndeksi.pas' {frmQR_LetoIndeksi},
  FormQR_ProsteKapacKategorije in 'FormQR_ProsteKapacKategorije.pas' {QRProsteKapacKategor},
  FormZpoTipih in 'FormZpoTipih.pas' {FrmZpoTipih},
  FormPrintZasedPoTipih in 'FormPrintZasedPoTipih.pas' {FrmPrintZasedPoTipih},
  FormDQsobe in 'FormDQsobe.pas' {frmSobe},
  FormLetoPrimerjava in 'FormLetoPrimerjava.pas' {frmLetoPrimerjava},
  FormLetoZased_noci in 'FormLetoZased_noci.pas' {frmLetoZased_noci},
  FormDQgosti in 'FormDQgosti.pas' {frmGosti},
  OdjavaGlob in '..\Recp_skupni\OdjavaGlob.pas',
  FormQR_ZasedPoTipi in 'FormQR_ZasedPoTipi.pas' {QRZasedTipi},
  UnitListeREC in '..\Skupni\UnitListeREC.pas',
  Global_params in '..\Recp_skupni\Global_params.pas',
  KasaTiskalnik in '..\Odjava\KasaTiskalnik.pas',
  DataPrevod in '..\Recp_skupni\DataPrevod.pas' {dmPrevod: TDataModule},
  UnitPrevod in '..\Recp_skupni\UnitPrevod.pas',
  FormPrintPlahta in 'FormPrintPlahta.pas' {FrmPrintPlahta},
  DataListe in '..\Rec_liste\DataListe.pas' {dmListe: TDataModule},
  FormGibanjeZased in '..\Rec_liste\FormGibanjeZased.pas' {frmGibanjeZased},
  FormQR_GibanjeZased in '..\Rec_liste\FormQR_GibanjeZased.pas' {QRGibanjeZased},
  RecpGlob in '..\recepcija\RecpGlob.pas' {dmRecpGlob: TDataModule},
  FormProsteKapacitete in 'FormProsteKapacitete.pas' {frmProsteKapacitete},
  FormQR_ProsteKapacitete in 'FormQR_ProsteKapacitete.pas' {QRProsteKapacitete},
  DecisionCubeBugWorkaround in '..\lib\DecisionCubeBugWorkaround.pas',
  Globals in '..\Skupni\Globals.pas',
  FormOpombeCrmGost in '..\Recepc_Main\FormOpombeCrmGost.pas' {frmOpombeCRMGost},
  FormCitanjeOsebe in '..\Skupni\FormCitanjeOsebe.pas' {FrmCitanjeOsebe},
  FormCitanjeOsebeAd in '..\Skupni\FormCitanjeOsebeAd.pas' {FrmCitanjeOsebeAd},
  UnitPrivilegiji in '..\Recp_skupni\UnitPrivilegiji.pas';

{$R *.RES}
{$R LOGOSTRS.RES}

begin
  Vizitka := TfrmVizitka.Create(Application);
  Vizitka.Show;
  Vizitka.Update;
  Application.Title := 'Zasedenost';
  Application.CreateForm(TdmBazeROS, dmBazeROS);
  Application.CreateForm(TdmDQ, dmDQ);
  Application.CreateForm(TdmPlahtaOsnova, dmPlahtaOsnova);
  Application.CreateForm(TdmPopusti, dmPopusti);
  Application.CreateForm(TdmPlacila, dmPlacila);
  Application.CreateForm(TdmGosti, dmGosti);
  Application.CreateForm(TdmSobe, dmSobe);
  Application.CreateForm(TdmTipiProstorovOsnova, dmTipiProstorovOsnova);
  Application.CreateForm(TdmStoritve, dmStoritve);
  Application.CreateForm(TdmPlahta, dmPlahta);
  Application.CreateForm(TdmDQInverti, dmDQInverti);
  Application.CreateForm(TdmSQL, dmSQL);
  Application.CreateForm(TdmPremestitve, dmPremestitve);
  Application.CreateForm(TdmRecpGlob, dmRecpGlob);
  Application.CreateForm(TMainForm, MainForm);
  Application.CreateForm(TdmObdelavaPlahte, dmObdelavaPlahte);
  Application.CreateForm(TfrmZaPrikaz, frmZaPrikaz);
  Application.CreateForm(TfrmPogoji, frmPogoji);
  Application.CreateForm(TfrmPogojiTip, frmPogojiTip);
  Application.CreateForm(TdmGrafZasedenosti, dmGrafZasedenosti);
  Application.CreateForm(TfrmPlahtaKreditor, frmPlahtaKreditor);
  Application.CreateForm(TdmPrevod, dmPrevod);
  Application.CreateForm(TdmListe, dmListe);
  Application.CreateForm(TFrmCitanjeOsebe, FrmCitanjeOsebe);
  Application.CreateForm(TFrmCitanjeOsebeAd, FrmCitanjeOsebeAd);
  Vizitka.Hide;
  Vizitka.Free;
  Vizitka := nil;

  if FDprijava then Begin
    if not frmcitanjeosebeAD.PrecitajOsebo(appglob.Uporabnik) then
      Application.Terminate
    else begin
      Application.Run;
    end;
  end
  else begin
    if not frmCitanjeOsebe.PrecitajOsebo(appglob.Uporabnik,Preverigeslo_prm) then
      Application.Terminate
    else begin
      Application.Run;
    end;
  end;
end.
