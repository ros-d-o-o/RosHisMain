program RezervacMain;

{$R *.dres}

uses
  Forms,
  FormRezervacMain in 'FormRezervacMain.pas' {frmRezervacMain},
  About in 'About.pas' {AboutBox},
  Rezervacije in '..\recepcija\Rezervacije.pas',
  MenuRezv in 'MenuRezv.pas' {frmMenuRcp},
  InitStatistika in '..\Obracun\InitStatistika.pas',
  InitRec_liste in '..\Rec_liste\InitRec_liste.pas',
  initprijava in '..\prijava\initprijava.pas',
  MailSlotUtils in '..\Telefon\MailSlotUtils.pas',
  UnitKonvertSQL in '..\lib\UnitKonvertSQL.pas',
  DIALOGOSNOVA in '..\lib\DIALOGOSNOVA.PAS' {dlgOsnova},
  DialogPlahta in 'DialogPlahta.pas' {dlgPlahta},
  FormZasedenostSobe in 'FormZasedenostSobe.pas' {frmZasedenostSobe},
  DialogBarve in 'DialogBarve.pas' {dlgBarveTabela},
  Global_params in '..\Recp_skupni\Global_params.pas',
  UnitPrevod in '..\Recp_skupni\UnitPrevod.pas',
  DataPrevod in '..\Recp_skupni\DataPrevod.pas' {dmPrevod: TDataModule},
  UnitPrivilegiji in '..\Recp_skupni\UnitPrivilegiji.pas',
  DialogPrioritete_Sifrant in '..\Recp_skupni\DialogPrioritete_Sifrant.pas' {Prioritete},
  FormPrioritete_Sifrant in '..\Recp_skupni\FormPrioritete_Sifrant.pas' {FrmPrioritete_Sifrant},
  DialogPlahta_DP in 'DialogPlahta_DP.pas' {dlgPlahta_DP},
  FormCitanjeOsebe in '..\Skupni\FormCitanjeOsebe.pas' {FrmCitanjeOsebe},
  Appglob in '..\lib\Appglob.pas',
  DecisionCubeBugWorkaround in '..\lib\DecisionCubeBugWorkaround.pas',
  FormDodajPartnerPopusti in '..\recp_base\FormDodajPartnerPopusti.pas' {frmDodajPartner_P},
  FormPartnerPopusti in '..\recp_base\FormPartnerPopusti.pas' {frmPartnerPopusti},
  FormQRPartnerPopusti in '..\recp_base\FormQRPartnerPopusti.pas' {QRPartnerPopust},
  FormCitanjeOsebeAd in '..\Skupni\FormCitanjeOsebeAd.pas' {FrmCitanjeOsebeAd},
  FormPrazna in '..\lib\FormPrazna.pas' {frmPrazna},
  UnitListeREC in '..\Skupni\UnitListeREC.pas',
  FormSQL in '..\lib\FormSQL.pas' {frmSQL},
  FormPonudbe in 'FormPonudbe.pas' {frmPonudbe},
  DataZasedenost in 'DataZasedenost.pas' {dmZasedenost: TDataModule},
  FormInfoBon in 'FormInfoBon.pas' {frmInfoBon},
  FormEmpty in '..\lib\FormEmpty.pas' {frmEmpty},
  FormOsnova in '..\lib\FormOsnova.pas' {frmOsnova},
  UnitGost in '..\IskanjeGostov\UnitGost.pas',
  DataIskanjeGostov in '..\IskanjeGostov\DataIskanjeGostov.pas' {dmIskanjeGostov: TDataModule},
  FormIskanjeGostov in '..\IskanjeGostov\FormIskanjeGostov.pas' {frmIskanjeGostov},
  FormZdruzevanjeGostov in '..\IskanjeGostov\FormZdruzevanjeGostov.pas' {frmZdruzevanjeGostov},
  SALTOConnector in '..\salto\SALTOConnector.pas' {modulSALTO},
  BazeROS in '..\skupniNew\BazeROS.pas' {dmBazeRos: TDataModule},
  FormHIToseba_nalepka in '..\Recp_skupni\FormHIToseba_nalepka.pas' {frmHIToseba_nalepka},
  DataSQL in '..\lib\DataSQL.pas' {dmSQL: TDataModule},
  RecpGlob in '..\recepcija\RecpGlob.pas' {dmRecpGlob: TDataModule},
  DataAIRezervacije in '..\recepcija\DataAIRezervacije.pas',
  DataAIOsnova in '..\Skupni\DataAIOsnova.pas' {dmAIOsnova: TDataModule},
  DataAIOsnovaSeq in '..\Skupni\DataAIOsnovaSeq.pas' {dmAIOsnovaSeq: TDataModule},
  DataAIOsnovaSeqRCP in '..\Skupni\DataAIOsnovaSeqRCP.pas' {dmAIOsnovaSeqRCP: TDataModule},
  DataGostiIzbira in '..\recepcija\DataGostiIzbira.pas' {dmGostiIzbira: TDataModule},
  DataImena in '..\recepcija\DataImena.pas' {dmImena: TDataModule},
  DataTecaji in '..\Recp_skupni\DataTecaji.pas' {dmTecaji: TDataModule},
  DataTipiProstorov in '..\recepcija\DataTipiProstorov.pas' {dmTipiProstorov: TDataModule},
  DataProstori in '..\Recp_skupni\DataProstori.pas' {dmProstori: TDataModule},
  DataOsnova in '..\lib\DataOsnova.pas' {dmOsnova: TDataModule},
  DataDolocilaOsnova in '..\recepcija\DataDolocilaOsnova.pas' {dmDolocilaOsnova: TDataModule},
  DataDolocila in '..\recepcija\DataDolocila.pas' {dmDolocila: TDataModule},
  DataStoritveRezervacije in '..\recepcija\DataStoritveRezervacije.pas' {dmStoritveRezervacije: TDataModule},
  DataGosti in '..\Skupni\DataGosti.pas' {dmGosti: TDataModule},
  DataAIGosti in '..\Skupni\DataAIGosti.pas' {dmAIGosti: TDataModule},
  DataKronologija in '..\Skupni\DataKronologija.pas' {dmKronologija: TDataModule},
  DataRezervacije in '..\recepcija\DataRezervacije.pas' {dmGlaveRezervacij: TDataModule},
  DataSobeRezervacije in '..\recepcija\DataSobeRezervacije.pas' {dmSobeRezervacije: TDataModule},
  FormRezervacije in '..\recepcija\FormRezervacije.pas' {frmRezervacije},
  DialogRezervacije in '..\recepcija\DialogRezervacije.pas' {dlgRezervacije},
  FormIzbiraProstora in '..\recepcija\FormIzbiraProstora.pas' {frmIzbiraProstora},
  FormProstoriRez in '..\roseis\FormProstoriRez.pas' {frmProstoriRez},
  DialogSobeRezervacije in '..\recepcija\DialogSobeRezervacije.pas' {dlgSobeRezervacije},
  FormHitraStoritev in '..\recepcija\FormHitraStoritev.pas' {frmHitraStoritev},
  DialogGosti in '..\Skupni\DialogGosti.pas' {dlgGosti},
  DataStor_Cenik in '..\Recp_skupni\DataStor_Cenik.pas' {dmStor_Cenik: TDataModule},
  DataPogodbe in '..\recepcija\DataPogodbe.pas' {dmPogodbe: TDataModule},
  FormPogodbeniCenik in '..\recepcija\FormPogodbeniCenik.pas' {frmPogodbeniCenik},
  DialogPogodba_rec in '..\recepcija\DialogPogodba_rec.pas' {dlgPogodba},
  DataPartner in '..\Recp_skupni\DataPartner.pas' {dmPartner: TDataModule},
  DataAINapotnice in '..\recepcija\DataAINapotnice.pas' {dmAINapotnice: TDataModule},
  DataAutoincBlokirane in '..\recepcija\DataAutoincBlokirane.pas' {dmAIBlokirane: TDataModule},
  DataBlokirane in '..\recepcija\DataBlokirane.pas' {dmBlokirane: TDataModule},
  DataNapotnice in '..\recepcija\DataNapotnice.pas' {dmNapotnice: TDataModule},
  FormNapotnice in '..\recepcija\FormNapotnice.pas' {frmNapotnice},
  FormDodajNapotnico in '..\recepcija\FormDodajNapotnico.pas' {frmDodajNapotnico},
  DataValutaIzbira in '..\recepcija\DataValutaIzbira.pas' {dmValutaIzbira: TDataModule},
  DataPlacilaRez in '..\recepcija\DataPlacilaRez.pas' {dmPlacilaRez: TDataModule},
  DialogDolocila in '..\recepcija\DialogDolocila.pas' {dlgDolocila},
  ROS_Interceptor_TCategoryPanel in 'ROS_Controls\ROS_Interceptor_TCategoryPanel.pas',
  FormPogPopust in '..\recepcija\FormPogPopust.pas' {frmPogPopust},
  RecpWord in '..\recepcija\RecpWord.pas',
  FinGlob in '..\recepcija\FinGlob.pas',
  FormIzbiraDokumenta in '..\recepcija\FormIzbiraDokumenta.pas' {frmIzbiraDokumenta},
  FormIzpisAvRacuna in '..\recepcija\FormIzpisAvRacuna.pas' {frmIzpisAvRacuna},
  FormRoomingRez in '..\recepcija\FormRoomingRez.pas' {frmRoomingRez},
  FormQR_Delfin_poloznica_upn in '..\recepcija\FormQR_Delfin_poloznica_upn.pas' {QR_Delfin_Poloznica_upn: TQuickRep},
  DialogRezerv_obroki in '..\recepcija\DialogRezerv_obroki.pas' {dlgRezerv_obroki},
  FormRezervAvans in '..\recepcija\FormRezervAvans.pas' {frmAvans},
  FormPlacilaRez in '..\recepcija\FormPlacilaRez.pas' {frmPlacilaRez},
  FormTerminiZdravnik in '..\recepcija\FormTerminiZdravnik.pas' {frmTerminiZdravnik},
  FormIzpisPogodb in '..\recepcija\FormIzpisPogodb.pas' {frmIzpisPogodb},
  FormIzpisRezervacij in '..\recepcija\FormIzpisRezervacij.pas' {frmIzpisRezervacij},
  FormPog_Pavsali in '..\recepcija\FormPog_Pavsali.pas' {frmPog_Pavsali},
  FormIzpisPogodba in '..\recepcija\FormIzpisPogodba.pas' {frmQRIzpisPogodba},
  FormQR_Delfin_poloznica in '..\recepcija\FormQR_Delfin_poloznica.pas' {QR_Delfin_Poloznica: TQuickRep},
  DataAIPogodbe in '..\recepcija\DataAIPogodbe.pas' {dmAIPogodbe: TDataModule},
  FormBlokirane in '..\recepcija\FormBlokirane.pas' {frmBlokirane},
  FormQR_Blokirane in '..\recepcija\FormQR_Blokirane.pas' {QRBlokirane},
  FormDodajBlokirano in '..\recepcija\FormDodajBlokirano.pas' {frmDodajBlokirano},
  FormIzpisNapotnic in '..\recepcija\FormIzpisNapotnic.pas' {frmIzpisNapotnic},
  FormAvansiTRR in '..\recepcija\FormAvansiTRR.pas' {frmAvansiTRR},
  FormListaRezAvans in '..\recepcija\FormListaRezAvans.pas' {frmListaRezAvans},
  qrprev in '..\QrPrev102\qrprev.pas' {QRStandardPreview},
  FormTerminiDragon in '..\recepcija\FormTerminiDragon.pas' {frmTerminiDragon},
  MenuRezvSV in 'MenuRezvSV.pas' {frmMenuRezvSV},
  DialogRezerv_alarmi in '..\recepcija\DialogRezerv_alarmi.pas' {dlgRezerv_alarmi},
  FormQR_Delfin_poloznica_UPN_QR in '..\recepcija\FormQR_Delfin_poloznica_UPN_QR.pas' {QR_Delfin_Poloznica_upn_qr: TQuickRep},
  FormRezerv_poloznica in '..\recepcija\FormRezerv_poloznica.pas' {frmRezerv_poloznica},
  FormPristopnica in '..\Skupni\FormPristopnica.pas' {frmPristopnica},
  FormRCG_case in '..\recepcija\FormRCG_case.pas' {frmRCG_case},
  DataROpomba in 'C:\xeros\Opombe\DataROpomba.pas' {dmROpombe: TDataModule},
  DialogROpombe in 'C:\xeros\Opombe\DialogROpombe.pas' {dlgROpombe},
  FormROpombe in 'C:\xeros\Opombe\FormROpombe.pas' {frmROpombe},
  UnitRezervacijaPosebnegaProstora in '..\Recp_skupni\UnitRezervacijaPosebnegaProstora.pas',
  FormStylesRcp in '..\lib\FormStylesRcp.pas' {frmStylesRcp},
  FormZasedenost in 'FormZasedenost.pas' {frmZasedenost},
  FormT_BON in '..\Obracun\FormT_BON.pas' {frmT_BON},
  DataDrzaveSkupni in '..\Skupni\DataDrzaveSkupni.pas' {dmDrzaveSkupni: TDataModule},
  DataOsebniDokumenti in '..\Skupni\DataOsebniDokumenti.pas' {dmOsebniDokumenti: TDataModule},
  DialogROSifrant in 'C:\xeros\Opombe\DialogROSifrant.pas' {dlgROSifrant},
  DialogRONabor in 'C:\xeros\Opombe\DialogRONabor.pas' {dlgRONabor},
  uMetraClient in '..\MetraXML\uMetraClient.pas',
  uPalisada in '..\Rampe\uPalisada.pas',
  DialogPalisada in '..\Rampe\DialogPalisada.pas' {dlgPalisada},
  SMTP in 'C:\xeros\EMail\SMTP.pas',
  DataRezervDokumenti in '..\recepcija\DataRezervDokumenti.pas' {dmRezervDokumenti: TDataModule},
  DialogRezerv_dok in '..\recepcija\DialogRezerv_dok.pas' {dlgRezerv_dok},
  DialogRezerv_dokNast in '..\recepcija\DialogRezerv_dokNast.pas' {dlgRezerv_dokNast},
  FormAddImage in 'C:\xeros\HTMLEditor\FormAddImage.pas' {frmAddImage},
  FormHtmlEditor in 'C:\xeros\HTMLEditor\FormHtmlEditor.pas' {frmHtmlEditor},
  FormHtmlEditorHtmlEdit in 'C:\xeros\HTMLEditor\FormHtmlEditorHtmlEdit.pas' {frmHtmlEdit},
  FormSixTrans in '..\SixPay\FormSixTrans.pas' {frmSixTrans},
  uSixPayment in '..\SixPay\uSixPayment.pas',
  FormIceVcl in '..\EcrPayten\FormIceVcl.pas',
  ICE5500Ecr in '..\EcrPayten\ICE5500Ecr.pas',
  ICE5500EcrMain in '..\EcrPayten\ICE5500EcrMain.pas',
  uIrooms2ApiNet in '..\AdriaElectronics\uIrooms2ApiNet.pas',
  DataMICE in '..\MICE\DataMICE.pas' {dmMICE: TDataModule},
  DialogMiceGl in '..\MICE\DialogMiceGl.pas' {dlgMiceGl},
  DialogMicePlahta in '..\MICE\DialogMicePlahta.pas' {dlgMicePlahta},
  DialogMiceVr in '..\MICE\DialogMiceVr.pas' {dlgMiceVr},
  mORMotReport in 'C:\DelphiComponents\SynPDF\mORMotReport.pas',
  SynCommons in 'C:\DelphiComponents\SynPDF\SynCommons.pas',
  SynCrypto in 'C:\DelphiComponents\SynPDF\SynCrypto.pas',
  SynGdiPlus in 'C:\DelphiComponents\SynPDF\SynGdiPlus.pas',
  SynLZ in 'C:\DelphiComponents\SynPDF\SynLZ.pas',
  SynPdf in 'C:\DelphiComponents\SynPDF\SynPdf.pas',
  SynTable in 'C:\DelphiComponents\SynPDF\SynTable.pas',
  SynZip in 'C:\DelphiComponents\SynPDF\SynZip.pas',
  Html2Pdf in 'C:\DelphiComponents\Htm2Pdf\Html2Pdf.pas',
  AlphaBlendUn in 'C:\DelphiComponents\HtmlViewer11.10\source\AlphaBlendUn.pas',
  BegaHtmlPrintPreviewForm in 'C:\DelphiComponents\HtmlViewer11.10\source\BegaHtmlPrintPreviewForm.pas',
  BegaMetaFilePrinter in 'C:\DelphiComponents\HtmlViewer11.10\source\BegaMetaFilePrinter.pas',
  BegaPreview in 'C:\DelphiComponents\HtmlViewer11.10\source\BegaPreview.pas' {BegaCustomPreviewFrame: TFrame},
  BegaPreviewForm in 'C:\DelphiComponents\HtmlViewer11.10\source\BegaPreviewForm.pas' {BegaCustomPrintPreviewForm},
  BegaPreviewPanel in 'C:\DelphiComponents\HtmlViewer11.10\source\BegaPreviewPanel.pas',
  BegaScrollBox in 'C:\DelphiComponents\HtmlViewer11.10\source\BegaScrollBox.pas',
  BegaZoom in 'C:\DelphiComponents\HtmlViewer11.10\source\BegaZoom.pas',
  BuffConv in 'C:\DelphiComponents\HtmlViewer11.10\source\BuffConv.pas',
  BuffConvArrays in 'C:\DelphiComponents\HtmlViewer11.10\source\BuffConvArrays.pas',
  DitherUnit in 'C:\DelphiComponents\HtmlViewer11.10\source\DitherUnit.pas',
  FramBrwz in 'C:\DelphiComponents\HtmlViewer11.10\source\FramBrwz.pas',
  FrameViewerReg in 'C:\DelphiComponents\HtmlViewer11.10\source\FrameViewerReg.pas',
  framview in 'C:\DelphiComponents\HtmlViewer11.10\source\framview.pas',
  GDIPL2A in 'C:\DelphiComponents\HtmlViewer11.10\source\GDIPL2A.pas',
  HSLUtils in 'C:\DelphiComponents\HtmlViewer11.10\source\HSLUtils.pas',
  HtmlBuffer in 'C:\DelphiComponents\HtmlViewer11.10\source\HtmlBuffer.pas',
  HtmlCaches in 'C:\DelphiComponents\HtmlViewer11.10\source\HtmlCaches.pas',
  HtmlFonts in 'C:\DelphiComponents\HtmlViewer11.10\source\HtmlFonts.pas',
  htmlgif1 in 'C:\DelphiComponents\HtmlViewer11.10\source\htmlgif1.pas',
  HTMLGif2 in 'C:\DelphiComponents\HtmlViewer11.10\source\HTMLGif2.pas',
  HtmlGlobals in 'C:\DelphiComponents\HtmlViewer11.10\source\HtmlGlobals.pas',
  HtmlImages in 'C:\DelphiComponents\HtmlViewer11.10\source\HtmlImages.pas',
  HtmlPrinter in 'C:\DelphiComponents\HtmlViewer11.10\source\HtmlPrinter.pas',
  Htmlsbs1 in 'C:\DelphiComponents\HtmlViewer11.10\source\Htmlsbs1.pas',
  HTMLSubs in 'C:\DelphiComponents\HtmlViewer11.10\source\HTMLSubs.pas',
  HtmlSymb in 'C:\DelphiComponents\HtmlViewer11.10\source\HtmlSymb.pas',
  HTMLUn2 in 'C:\DelphiComponents\HtmlViewer11.10\source\HTMLUn2.pas',
  htmlview in 'C:\DelphiComponents\HtmlViewer11.10\source\htmlview.pas',
  MetaFilePrinter in 'C:\DelphiComponents\HtmlViewer11.10\source\MetaFilePrinter.pas',
  msimg32 in 'C:\DelphiComponents\HtmlViewer11.10\source\msimg32.pas',
  ReadHTML in 'C:\DelphiComponents\HtmlViewer11.10\source\ReadHTML.pas',
  StylePars in 'C:\DelphiComponents\HtmlViewer11.10\source\StylePars.pas',
  StyleTypes in 'C:\DelphiComponents\HtmlViewer11.10\source\StyleTypes.pas',
  StyleUn in 'C:\DelphiComponents\HtmlViewer11.10\source\StyleUn.pas',
  UrlConn in 'C:\DelphiComponents\HtmlViewer11.10\source\UrlConn.pas',
  URLSubs in 'C:\DelphiComponents\HtmlViewer11.10\source\URLSubs.pas',
  vwPrint in 'C:\DelphiComponents\HtmlViewer11.10\source\vwPrint.pas',
  FormOpombaKK in 'FormOpombaKK.pas' {frmOpombaKK},
  service1 in '..\lib\service1.pas',
  uServiceProvider in '..\lib\uServiceProvider.pas',
  RFISK in '..\lib\RFISK.pas',
  uSoapManager in '..\lib\uSoapManager.pas',
  TimApi in '..\SixPay\TimApi.pas',
  TimLogic in '..\SixPay\TimLogic.pas',
  uEcrConsts in '..\EcrPayten\uEcrConsts.pas',
  uEcrPaymentController in '..\EcrPayten\uEcrPaymentController.pas',
  uEcrPaymentDlgVcl in '..\EcrPayten\uEcrPaymentDlgVcl.pas' {frmEcrPaymentVcl},
  uEcrProtocol in '..\EcrPayten\uEcrProtocol.pas',
  uEcrTransport in '..\EcrPayten\uEcrTransport.pas',
  uEmvUtils in '..\EcrPayten\uEmvUtils.pas';

{$R *.RES}

begin
  AboutBox := TAboutBox.Create(Application);
  AboutBox.Show;
  AboutBox.Update;
  AboutBox.pr.max:=8;
//  Vizitka.Label2.Caption := 'Rezervacije';
//  Vizitka.Show;
//  Vizitka.Update;
  Application.Initialize;
  AboutBox.pr.StepBy(1);
  Application.Title := 'Rezervacije';
  Application.CreateForm(TdmBazeRos, dmBazeRos);
  Application.CreateForm(TfrmRezervacMain, frmRezervacMain);
  Application.CreateForm(TdmPrevod, dmPrevod);
  Application.CreateForm(TdmDrzaveSkupni, dmDrzaveSkupni);
  Application.CreateForm(TdmOsebniDokumenti, dmOsebniDokumenti);
  Application.CreateForm(TfrmMenuRcp, frmMenuRcp);
  Application.CreateForm(TdlgBarveTabela, dlgBarveTabela);
  Application.CreateForm(TdlgPlahta, dlgPlahta);
  Application.CreateForm(TfrmZasedenostSobe, frmZasedenostSobe);
  Application.CreateForm(TdlgPlahta_DP, dlgPlahta_DP);
  Application.CreateForm(TdlgRezerv_alarmi, dlgRezerv_alarmi);
  Application.CreateForm(TfrmRezerv_poloznica, frmRezerv_poloznica);
  Application.CreateForm(TfrmPristopnica, frmPristopnica);
  Application.CreateForm(TfrmRCG_case, frmRCG_case);
  Application.CreateForm(TfrmStylesRcp, frmStylesRcp);
  Application.CreateForm(TdlgROSifrant, dlgROSifrant);
  Application.CreateForm(TdlgRONabor, dlgRONabor);
  Application.CreateForm(TdlgPalisada, dlgPalisada);
  Application.CreateForm(TdmRezervDokumenti, dmRezervDokumenti);
  Application.CreateForm(TdlgRezerv_dok, dlgRezerv_dok);
  Application.CreateForm(TfrmAddImage, frmAddImage);
  Application.CreateForm(TfrmHtmlEditor, frmHtmlEditor);
  Application.CreateForm(TfrmHtmlEdit, frmHtmlEdit);
  Application.CreateForm(TfrmOpombaKK, frmOpombaKK);
  //Application.CreateForm(TdlgRezerv_dokNast, dlgRezerv_dokNast);
  AboutBox.pr.StepBy(1);
  Application.CreateForm(TFrmCitanjeOsebe, FrmCitanjeOsebe);
  Application.CreateForm(TFrmCitanjeOsebeAd, FrmCitanjeOsebeAd);
  Application.CreateForm(TfrmSQL, frmSQL);
  Application.CreateForm(TdmZasedenost, dmZasedenost);
//  Application.CreateForm(TdlgOpombe, dlgOpombe);
  Application.CreateForm(TdmIskanjeGostov, dmIskanjeGostov);
  Application.CreateForm(TfrmIskanjeGostov, frmIskanjeGostov);
  AboutBox.pr.StepBy(1);
  Application.CreateForm(TdmSQL, dmSQL);
  Application.CreateForm(TdmRecpGlob, dmRecpGlob);
  Application.CreateForm(TdmAIOsnova, dmAIOsnova);
  Application.CreateForm(TdmAIOsnovaSeq, dmAIOsnovaSeq);
  Application.CreateForm(TdmAIOsnovaSeqRCP, dmAIOsnovaSeqRCP);
  Application.CreateForm(TfrmTerminiDragon, frmTerminiDragon);
  Application.CreateForm(TfrmMenuRezvSV, frmMenuRezvSV);
  AboutBox.pr.StepBy(1);
  if PisiSALTO_prm then
    Application.CreateForm(TmodulSALTO, modulSALTO);
  if MICE_funkcija then
  begin
    Application.CreateForm(TdmMICE, dmMICE);
    Application.CreateForm(TdlgMiceGl, dlgMiceGl);
    Application.CreateForm(TdlgMicePlahta, dlgMicePlahta);
    Application.CreateForm(TdlgMiceVr, dlgMiceVr);
  end;
  InitStatistika.Inicializacija;
  AboutBox.pr.StepBy(1);
  InitRec_liste.Inicializacija;
  AboutBox.pr.StepBy(1);
  InitPrijava.Inicializacija;
  AboutBox.pr.StepBy(1);
  Rezervacije.Inicializacija;
  AboutBox.pr.StepBy(1);
  Prevedi_vse_forme(18);

  AboutBox.Hide;

  Application.Run;

  {if FDprijava then Begin
    if not frmcitanjeosebeAD.PrecitajOsebo(appglob.Uporabnik) then
      Application.Terminate
    else
      Application.Run;
  end
  else begin
    if not frmCitanjeOsebe.PrecitajOsebo(appglob.Uporabnik,Preverigeslo_prm) then
      Application.Terminate
    else
      Application.Run;
  end;}
end.
