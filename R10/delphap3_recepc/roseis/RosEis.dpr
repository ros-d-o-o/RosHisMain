program RosEis;

uses
  Forms,
  Main in 'Main.pas' {MainForm},
  ABOUT in 'ABOUT.PAS' {AboutBox},
  DataStoritveDQ in 'DataStoritveDQ.pas' {dmDQStoritve: TDataModule},
  FormDQStoritve in 'FormDQStoritve.pas' {frmDQStoritve},
  FormLetoZased_sobe in 'FormLetoZased_sobe.pas' {frmLetoZased_sobe},
  DataDQPopusti in 'DataDQPopusti.pas' {dmPopusti: TDataModule},
  DataDQPlacila in 'DataDQPlacila.pas' {dmPlacila: TDataModule},
  FormDQPopusti in 'FormDQPopusti.pas' {frmPopusti},
  FormDQPlacila in 'FormDQPlacila.pas' {frmDQPlacila},
  DataDQgosti in 'DataDQgosti.pas' {dmDQGosti: TDataModule},
  DataDQsobe in 'DataDQsobe.pas' {dmSobe: TDataModule},
  FormStatistRacuni in 'FormStatistRacuni.pas' {frmStatistRacuni},
  FormDQnocitve in 'FormDQnocitve.pas' {frmNocitve},
  FormPlahtaTipi in 'FormPlahtaTipi.pas' {frmPlahtaTipi},
  FormProsteKapacKategorije in 'FormProsteKapacKategorije.pas' {frmProsteKapacKategor},
  DataDQInverti in 'DataDQInverti.pas' {dmDQInverti: TDataModule},
  FormZpoTipihLeto in 'FormZpoTipihLeto.pas' {FrmZpoTipihLeto},
  DataOsnova in '..\lib\DataOsnova.pas' {dmOsnova: TDataModule},
  Appglob in '..\lib\Appglob.pas',
  DataTipiProstorovOsnova in 'DataTipiProstorovOsnova.pas',
  BazeROS in '..\Skupni\BazeROS.pas' {dmBazeROS: TDataModule},
  DIALOGOSNOVA in '..\lib\DIALOGOSNOVA.PAS' {dlgOsnova},
  FormZaPrikaz in 'FormZaPrikaz.pas' {frmZaPrikaz},
  FormPogojiOsnova in '..\lib\FormPogojiOsnova.pas' {frmPogojiOsnova},
  FormPogoji in 'FormPogoji.pas' {frmPogoji},
  FormPogojiTip in 'FormPogojiTip.pas' {frmPogojiTip},
  FormZpoTipu in 'FormZpoTipu.pas' {frmZpoTipu},
  FormPregeldPoTipu in 'FormPregeldPoTipu.pas' {frmPregledPoTipu},
  Dfvizitk in 'Dfvizitk.pas' {frmVizitka},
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
  UnitPrivilegiji in '..\Recp_skupni\UnitPrivilegiji.pas',
  qrprev in '..\QrPrev\qrprev.pas' {QRStandardPreview},
  qr4const_SLO in '..\QrPrev\qr4const_SLO.pas',
  TMDataM in '..\lib\TMDataM.pas' {MDataModule: TDataModule},
  DataKartPrij in '..\KartPrij\DataKartPrij.pas' {dmKartPrij: TDataModule},
  UnitGost in '..\IskanjeGostov\UnitGost.pas',
  DataIskanjeGostov in '..\IskanjeGostov\DataIskanjeGostov.pas' {dmIskanjeGostov: TDataModule},
  FormIskanjeGostov in '..\IskanjeGostov\FormIskanjeGostov.pas' {frmIskanjeGostov},
  DialogOpombe in '..\Opombe\DialogOpombe.pas',
  DataOpombe in '..\Opombe\DataOpombe.pas' {dmOpombe: TDataModule},
  Facility1_wsdl in '..\Facility\Facility1_wsdl.pas',
  FormCitanjeOsebeAd in '..\Skupni\FormCitanjeOsebeAd.pas' {FrmCitanjeOsebeAd},
  FormCitanjeOsebe in '..\Skupni\FormCitanjeOsebe.pas' {FrmCitanjeOsebe},
  DataKronologija in '..\Skupni\DataKronologija.pas',
  DataAIOsnovaSeq in '..\Skupni\DataAIOsnovaSeq.pas' {dmAIOsnovaSeq: TDataModule},
  AsciiStandard in '..\Recp_skupni\AsciiStandard.pas',
  DataStor_Cenik in '..\Recp_skupni\DataStor_Cenik.pas' {dmStor_Cenik: TDataModule},
  DataTecaji in '..\Recp_skupni\DataTecaji.pas' {dmTecaji: TDataModule},
  FormZgodovinaGosta in '..\Recepc_Main\FormZgodovinaGosta.pas' {frmZgodovinaGosta},
  Rezervacije in '..\recepcija\Rezervacije.pas',
  DialogDodatneStoritve in '..\prijava\DialogDodatneStoritve.pas' {DlgDodatneStoritve},
  DataProstori in '..\Recp_skupni\DataProstori.pas' {dmProstori: TDataModule},
  DataAIOsnovaSeqRCP in '..\Skupni\DataAIOsnovaSeqRCP.pas' {dmAIOsnovaSeqRCP: TDataModule},
  FormZasedenost in '..\Recepc_Main\FormZasedenost.pas' {frmZasedenost},
  DataZasedenost in '..\Recepc_Main\DataZasedenost.pas' {dmZasedenost: TDataModule},
  SALTOConnector in '..\salto\SALTOConnector.pas' {modulSALTO};

{$R *.RES}
{$R LOGOSTRS.RES}

begin
  Vizitka := TfrmVizitka.Create(Application);
  Vizitka.Show;
  Vizitka.Update;
  Application.Title := 'Zasedenost';
  Application.CreateForm(TdmBazeROS, dmBazeROS);
  Application.CreateForm(TdmPopusti, dmPopusti);
  Application.CreateForm(TdmPlacila, dmPlacila);
  Application.CreateForm(TdmDQGosti, dmDQGosti);
  Application.CreateForm(TdmSobe, dmSobe);
  Application.CreateForm(TdmTipiProstorovOsnova, dmTipiProstorovOsnova);
  Application.CreateForm(TdmDQStoritve, dmDQStoritve);
  Application.CreateForm(TdmDQInverti, dmDQInverti);
  Application.CreateForm(TdmSQL, dmSQL);
  Application.CreateForm(TdmRecpGlob, dmRecpGlob);
  Application.CreateForm(TMainForm, MainForm);
  Application.CreateForm(TfrmZaPrikaz, frmZaPrikaz);
  Application.CreateForm(TfrmPogoji, frmPogoji);
  Application.CreateForm(TfrmPogojiTip, frmPogojiTip);
  Application.CreateForm(TdmGrafZasedenosti, dmGrafZasedenosti);
  Application.CreateForm(TfrmPlahtaKreditor, frmPlahtaKreditor);
  Application.CreateForm(TdmPrevod, dmPrevod);
  Application.CreateForm(TdmListe, dmListe);
  Application.CreateForm(TFrmCitanjeOsebe, FrmCitanjeOsebe);
  Application.CreateForm(TFrmCitanjeOsebeAd, FrmCitanjeOsebeAd);
  Application.CreateForm(TdmKartPrij, dmKartPrij);
  Application.CreateForm(TdmIskanjeGostov, dmIskanjeGostov);
  Application.CreateForm(TfrmIskanjeGostov, frmIskanjeGostov);
  Application.CreateForm(TdmOpombe, dmOpombe);
  Application.CreateForm(TFrmCitanjeOsebeAd, FrmCitanjeOsebeAd);
  Application.CreateForm(TFrmCitanjeOsebe, FrmCitanjeOsebe);
  Application.CreateForm(TdmAIOsnovaSeq, dmAIOsnovaSeq);
  Application.CreateForm(TdmStor_Cenik, dmStor_Cenik);
  Application.CreateForm(TdmTecaji, dmTecaji);
  Application.CreateForm(TfrmZgodovinaGosta, frmZgodovinaGosta);
  Application.CreateForm(TDlgDodatneStoritve, DlgDodatneStoritve);
  Application.CreateForm(TdmProstori, dmProstori);
  Application.CreateForm(TdmAIOsnovaSeqRCP, dmAIOsnovaSeqRCP);
  Application.CreateForm(TfrmZasedenost, frmZasedenost);
  Application.CreateForm(TdmZasedenost, dmZasedenost);
  if PisiSALTO_prm then
    Application.CreateForm(TmodulSALTO, modulSALTO);
  Vizitka.Hide;
  Vizitka.Free;
  Vizitka := nil;

  Application.Run;

end.
