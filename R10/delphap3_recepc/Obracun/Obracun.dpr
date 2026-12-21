program Obracun;



uses
  Forms,
  SysUtils,
  FormObracun in 'FormObracun.pas' {frmObracun},
  DataObracun in 'DataObracun.pas' {dmObracun: TDataModule},
  FormIzbiraOdDoDatuma in 'FormIzbiraOdDoDatuma.pas' {frmOdDoDatum},
  FormIzpisObracuna in 'FormIzpisObracuna.pas' {QRDnevniObrac},
  FormIzpisIztrzka in 'FormIzpisIztrzka.pas' {QRIztrzek},
  FormIztrzekReceptor in 'FormIztrzekReceptor.pas' {frmIztrzekReceptor},
  FormIztrzek in 'FormIztrzek.pas' {frmIztrzek},
  FormQR_IztrReceptor in 'FormQR_IztrReceptor.pas' {QRIztrzekReceptor},
  FormIzbiraDatuma in 'FormIzbiraDatuma.pas' {frmDatumObr},
  FormQR_IztrzekReceptorjev in 'FormQR_IztrzekReceptorjev.pas' {QRIztrzekReceprotjev},
  FormQR_ZbirnikRac in 'FormQR_ZbirnikRac.pas' {frmQR_ZbirnikRac},
  OdjavaGlob in '..\Recp_skupni\OdjavaGlob.pas',
  DataSQL in '..\lib\DataSQL.pas' {dmSQL: TDataModule},
  DataRec_init in '..\Recp_skupni\DataRec_init.pas' {dmRec_init: TDataModule},
  DataProstori in '..\Recp_skupni\DataProstori.pas' {dmProstori: TDataModule},
  DataStor_Cenik in '..\Recp_skupni\DataStor_Cenik.pas' {dmStor_Cenik: TDataModule},
  DataTecaji in '..\Recp_skupni\DataTecaji.pas' {dmTecaji: TDataModule},
  Appglob in '..\lib\Appglob.pas',
  FormDelamPozor in '..\Recp_skupni\FormDelamPozor.pas' {frmDelamPozor},
  KasaTiskalnik in '..\Odjava\KasaTiskalnik.pas',
  FormQR_PlacaneStor in 'FormQR_PlacaneStor.pas' {QRPlacaneStor},
  Global_params in '..\Recp_skupni\Global_params.pas',
  InitObracun in 'InitObracun.pas',
  UnitKonvertSQL in '..\lib\UnitKonvertSQL.pas',
  UnitListeREC in '..\Skupni\UnitListeREC.pas',
  DataAIOsnovaSeq in '..\Skupni\DataAIOsnovaSeq.pas' {dmAIOsnovaSeq: TDataModule},
  DataKronologija in '..\Skupni\DataKronologija.pas' {dmKronologija: TDataModule},
  FormCitanjeOsebe in '..\Skupni\FormCitanjeOsebe.pas' {FrmCitanjeOsebe},
  FormCitanjeOsebeAd in '..\Skupni\FormCitanjeOsebeAd.pas' {FrmCitanjeOsebeAd},
  UnitPrevod in '..\Recp_skupni\UnitPrevod.pas',
  DataCheckPTT in '..\Recp_skupni\DataCheckPTT.pas' {dmCheckPTT: TDataModule},
  DataPrevod in '..\Recp_skupni\DataPrevod.pas' {dmPrevod: TDataModule},
  SALTOConnector in '..\salto\SALTOConnector.pas' {modulSALTO},
  BazeROS in '..\skupniNew\BazeROS.pas' {dmBazeRos: TDataModule},
  FormQR_ListaRezerv in '..\Rec_liste\FormQR_ListaRezerv.pas' {QRListRezerv},
  DataListe in '..\Rec_liste\DataListe.pas' {dmListe: TDataModule},
  Dfvizitk in '..\Recepc_Main\Dfvizitk.pas' {frmVizitka},
  qrprev in '..\QrPrev102\qrprev.pas' {QRStandardPreview},
  RecpGlob in '..\recepcija\RecpGlob.pas' {dmRecpGlob: TDataModule},
  DataOsnova in '..\lib\DataOsnova.pas' {dmOsnova: TDataModule},
  RecpWord in '..\recepcija\RecpWord.pas',
  KasaQuickReport in '..\Odjava\KasaQuickReport.pas' {KasaQReport: TQuickRep},
  DataOdjava in '..\Odjava\DataOdjava.pas' {dmOdjava: TDataModule},
  FormGosti_KK in '..\Rec_liste\FormGosti_KK.pas' {frmGosti_KK},
  FormListaRezerv in '..\Rec_liste\FormListaRezerv.pas' {frmListaRezerv},
  ROS_Interceptor_TCategoryPanel in '..\Recepc_Main\ROS_Controls\ROS_Interceptor_TCategoryPanel.pas',
  FormQR_ListaUNZ in '..\Rec_liste\FormQR_ListaUNZ.pas' {QRListaUNZ},
  FormUNZ in '..\Rec_liste\FormUNZ.pas' {frmUNZ},
  DataGosti in '..\Skupni\DataGosti.pas' {dmGosti: TDataModule},
  DataKartPrij in '..\KartPrij\DataKartPrij.pas' {dmKartPrij: TDataModule},
  recerror in '..\lib\recerror.pas' {ReconcileErrorForm},
  DataROpomba in 'C:\xeros\Opombe\DataROpomba.pas' {dmROpombe: TDataModule},
  FormROpombe in 'C:\xeros\Opombe\FormROpombe.pas' {frmROpombe},
  DialogROpombe in 'C:\xeros\Opombe\DialogROpombe.pas' {dlgROpombe},
  FormStylesRcp in '..\lib\FormStylesRcp.pas' {frmStylesRcp},
  DialogROSifrant in 'C:\xeros\Opombe\DialogROSifrant.pas' {dlgROSifrant},
  DialogRONabor in 'C:\xeros\Opombe\DialogRONabor.pas' {dlgRONabor},
  DataPremestitve in '..\prijava\DataPremestitve.pas' {dmPremestitve: TDataModule},
  uMetraClient in '..\MetraXML\uMetraClient.pas',
  SMTP in 'C:\xeros\EMail\SMTP.pas',
  DataRezervDokumenti in '..\recepcija\DataRezervDokumenti.pas' {dmRezervDokumenti: TDataModule},
  DialogRezerv_dok in '..\recepcija\DialogRezerv_dok.pas' {dlgRezerv_dok},
  DialogRezerv_dokNast in '..\recepcija\DialogRezerv_dokNast.pas' {dlgRezerv_dokNast},
  FormAddImage in 'C:\xeros\HTMLEditor\FormAddImage.pas' {frmAddImage},
  FormHtmlEditor in 'C:\xeros\HTMLEditor\FormHtmlEditor.pas' {frmHtmlEditor},
  FormHtmlEditorHtmlEdit in 'C:\xeros\HTMLEditor\FormHtmlEditorHtmlEdit.pas' {frmHtmlEdit},
  uPalisada in '..\Rampe\uPalisada.pas',
  DialogPalisada in '..\Rampe\DialogPalisada.pas' {dlgPalisada},
  uIrooms2ApiNet in '..\AdriaElectronics\uIrooms2ApiNet.pas',
  ICE5500Ecr in '..\EcrPayten\ICE5500Ecr.pas',
  FormIceVcl in '..\EcrPayten\FormIceVcl.pas' {FrmIceVcl},
  ICE5500EcrMain in '..\EcrPayten\ICE5500EcrMain.pas' {$R *.RES},
  RFISK in '..\lib\RFISK.pas',
  uServiceProvider in '..\lib\uServiceProvider.pas',
  uSoapManager in '..\lib\uSoapManager.pas',
  service1 in '..\lib\service1.pas',
  uEcrConsts in '..\EcrPayten\uEcrConsts.pas',
  uEcrPaymentController in '..\EcrPayten\uEcrPaymentController.pas',
  uEcrPaymentDlgVcl in '..\EcrPayten\uEcrPaymentDlgVcl.pas' {frmEcrPaymentVcl},
  uEcrProtocol in '..\EcrPayten\uEcrProtocol.pas',
  uEcrTransport in '..\EcrPayten\uEcrTransport.pas',
  uEmvUtils in '..\EcrPayten\uEmvUtils.pas';

{$R *.RES}

begin
  Vizitka := TfrmVizitka.Create(nil);
  Vizitka.Label2.Caption := 'Obraèun';
  Vizitka.Verzija.Caption := 'Razlièica 1.0';
  Vizitka.Show;
  Vizitka.Update;
  Application.Initialize;
  Application.CreateForm(TdmBazeRos, dmBazeRos);
  Application.CreateForm(TdmRec_init, dmRec_init);
  Application.CreateForm(TdmSQL, dmSQL);
  Application.CreateForm(TdmProstori, dmProstori);
  Application.CreateForm(TdmStor_Cenik, dmStor_Cenik);
  Application.CreateForm(TdmTecaji, dmTecaji);
  Application.CreateForm(TdmRecpGlob, dmRecpGlob);
  Application.CreateForm(TdmObracun, dmObracun);
  Application.CreateForm(TfrmObracun, frmObracun);
  Application.CreateForm(TfrmDatumObr, frmDatumObr);
  Application.CreateForm(TfrmOdDoDatum, frmOdDoDatum);
  Application.CreateForm(TfrmDelamPozor, frmDelamPozor);
  Application.CreateForm(TdmAIOsnovaSeq, dmAIOsnovaSeq);
  Application.CreateForm(TdmKronologija, dmKronologija);
  Application.CreateForm(TFrmCitanjeOsebe, FrmCitanjeOsebe);
  Application.CreateForm(TFrmCitanjeOsebeAd, FrmCitanjeOsebeAd);
  Application.CreateForm(TdmCheckPTT, dmCheckPTT);
  Application.CreateForm(TdmPrevod, dmPrevod);
  Application.CreateForm(TdmListe, dmListe);
  Application.CreateForm(TKasaQReport, KasaQReport);
  Application.CreateForm(TdmOdjava, dmOdjava);
  Application.CreateForm(TfrmGosti_KK, frmGosti_KK);
  Application.CreateForm(TQRListaUNZ, QRListaUNZ);
  Application.CreateForm(TdmGosti, dmGosti);
  Application.CreateForm(TdmKartPrij, dmKartPrij);
  Application.CreateForm(TdmROpombe, dmROpombe);
  Application.CreateForm(TfrmStylesRcp, frmStylesRcp);
  Application.CreateForm(TdmPremestitve, dmPremestitve);
  Application.CreateForm(TfrmHtmlEditor, frmHtmlEditor);
  Application.CreateForm(TdlgPalisada, dlgPalisada);
  if PisiSALTO_prm then
    Application.CreateForm(TmodulSALTO, modulSALTO);
  Vizitka.Hide;
  Vizitka.Free;
  Vizitka := nil;

  Application.Run;

end.
