program RecpSobaMain;

{$R *.dres}

uses
  Forms,
  Dfvizitk in 'Dfvizitk.pas' {frmVizitka},
  InitRec_liste in '..\Rec_liste\InitRec_liste.pas',
  MailSlotUtils in '..\Telefon\MailSlotUtils.pas',
  InitBelezke in '..\Belezke\InitBelezke.pas',
  UnitKonvertSQL in '..\lib\UnitKonvertSQL.pas',
  DIALOGOSNOVA in '..\lib\DIALOGOSNOVA.PAS' {dlgOsnova},
  DialogHotel in 'DialogHotel.pas' {dlgHotel},
  DialogStatSobe in 'DialogStatSobe.pas' {dlgStatSobe},
  UnitPrevod in '..\Recp_skupni\UnitPrevod.pas',
  DataPrevod in '..\Recp_skupni\DataPrevod.pas' {dmPrevod: TDataModule},
  Global_params in '..\Recp_skupni\Global_params.pas',
  FormSobaMain in 'FormSobaMain.pas' {frmRecpSobMain},
  FormDodajProstor_telefon in '..\recp_base\FormDodajProstor_telefon.pas' {frmDodajSoba_tel},
  FormProstor_telefon in '..\recp_base\FormProstor_telefon.pas' {frmProstor_telefon},
  FormStatSobe in 'FormStatSobe.pas' {frmStatSobe},
  UnitPrivilegiji in '..\Recp_skupni\UnitPrivilegiji.pas',
  FormCitanjeOsebe in '..\Skupni\FormCitanjeOsebe.pas' {FrmCitanjeOsebe},
  Appglob in '..\lib\Appglob.pas',
  FormCitanjeOsebeAd in '..\Skupni\FormCitanjeOsebeAd.pas' {FrmCitanjeOsebeAd},
  DataProstori in '..\recp_skupni\DataProstori.pas' {dmProstori: TDataModule},
  StrFunc in '..\lib\StrFunc.pas',
  UnitGost in '..\IskanjeGostov\UnitGost.pas',
  DataImena in '..\recepcija\DataImena.pas' {dmImena: TDataModule},
  FormPogodbeniCenik in '..\recepcija\FormPogodbeniCenik.pas' {frmPogodbeniCenik},
  FormRezervacije in '..\recepcija\FormRezervacije.pas' {frmRezervacije},
  DialogRezervacije in '..\recepcija\DialogRezervacije.pas' {dlgRezervacije},
  DataTipiProstorov in '..\recepcija\DataTipiProstorov.pas' {dmTipiProstorov: TDataModule},
  DataSobeRezervacije in '..\recepcija\DataSobeRezervacije.pas' {dmSobeRezervacije: TDataModule},
  FormIzbiraProstora in '..\recepcija\FormIzbiraProstora.pas' {frmIzbiraProstora},
  DataStoritveRezervacije in '..\recepcija\DataStoritveRezervacije.pas' {dmStoritveRezervacije: TDataModule},
  DialogSobeRezervacije in '..\recepcija\DialogSobeRezervacije.pas' {dlgSobeRezervacije},
  DataAIRezervacije in '..\recepcija\DataAIRezervacije.pas' {dmAIRezervacije: TDataModule},
  DataAIPogodbe in '..\recepcija\DataAIPogodbe.pas' {dmAIPogodbe: TDataModule},
  RecpWord in '..\recepcija\RecpWord.pas',
  Rezervacije in '..\recepcija\Rezervacije.pas',
  DataDolocilaOsnova in '..\recepcija\DataDolocilaOsnova.pas' {dmDolocilaOsnova: TDataModule},
  DataDolocila in '..\recepcija\DataDolocila.pas' {dmDolocila: TDataModule},
  DialogDolocila in '..\recepcija\DialogDolocila.pas' {dlgDolocila},
  RecpGlob in '..\recepcija\RecpGlob.pas' {dmRecpGlob: TDataModule},
  FormHitraStoritev in '..\recepcija\FormHitraStoritev.pas' {frmHitraStoritev},
  FormIzbiraDokumenta in '..\recepcija\FormIzbiraDokumenta.pas' {frmIzbiraDokumenta},
  DataGostiIzbira in '..\recepcija\DataGostiIzbira.pas' {dmGostiIzbira: TDataModule},
  FormPogPopust in '..\recepcija\FormPogPopust.pas' {frmPogPopust},
  FormBlokirane in '..\recepcija\FormBlokirane.pas' {frmBlokirane},
  DataBlokirane in '..\recepcija\DataBlokirane.pas' {dmBlokirane: TDataModule},
  FormDodajBlokirano in '..\recepcija\FormDodajBlokirano.pas' {frmDodajBlokirano},
  DataAutoincBlokirane in '..\recepcija\DataAutoincBlokirane.pas' {dmAIBlokirane: TDataModule},
  DataValutaIzbira in '..\recepcija\DataValutaIzbira.pas' {dmValutaIzbira: TDataModule},
  DataPlacilaRez in '..\recepcija\DataPlacilaRez.pas' {dmPlacilaRez: TDataModule},
  FormPlacilaRez in '..\recepcija\FormPlacilaRez.pas' {frmPlacilaRez},
  DialogRezerv_obroki in '..\recepcija\DialogRezerv_obroki.pas' {dlgRezerv_obroki},
  DataRezervacije in '..\recepcija\DataRezervacije.pas' {dmGlaveRezervacij: TDataModule},
  FormIzpisAvRacuna in '..\recepcija\FormIzpisAvRacuna.pas' {frmIzpisAvRacuna},
  FormIzpisRezervacij in '..\recepcija\FormIzpisRezervacij.pas' {frmIzpisRezervacij},
  DataPogodbe in '..\recepcija\DataPogodbe.pas' {dmPogodbe: TDataModule},
  DialogPogodba_rec in '..\recepcija\DialogPogodba_rec.pas' {dlgPogodba},
  FormRoomingRez in '..\recepcija\FormRoomingRez.pas' {frmRoomingRez},
  FinGlob in '..\recepcija\FinGlob.pas',
  FormPog_Pavsali in '..\recepcija\FormPog_Pavsali.pas' {frmPog_Pavsali},
  FormRezervAvans in '..\recepcija\FormRezervAvans.pas' {frmAvans},
  FormIzpisPogodba in '..\recepcija\FormIzpisPogodba.pas' {frmQRIzpisPogodba},
  FormQR_Delfin_poloznica_UPN_QR in '..\recepcija\FormQR_Delfin_poloznica_UPN_QR.pas' {QR_Delfin_Poloznica_upn_qr: TQuickRep},
  FormQR_Delfin_poloznica in '..\recepcija\FormQR_Delfin_poloznica.pas' {QR_Delfin_Poloznica: TQuickRep},
  DataNapotnice in '..\recepcija\DataNapotnice.pas' {dmNapotnice: TDataModule},
  DataAINapotnice in '..\recepcija\DataAINapotnice.pas' {dmAINapotnice: TDataModule},
  FormIzpisPogodb in '..\recepcija\FormIzpisPogodb.pas' {frmIzpisPogodb},
  FormQR_Blokirane in '..\recepcija\FormQR_Blokirane.pas' {QRBlokirane},
  FormIzpisNapotnic in '..\recepcija\FormIzpisNapotnic.pas' {frmIzpisNapotnic},
  FormNapotnice in '..\recepcija\FormNapotnice.pas' {frmNapotnice},
  FormDodajNapotnico in '..\recepcija\FormDodajNapotnico.pas' {frmDodajNapotnico},
  FormTerminiDragon in '..\recepcija\FormTerminiDragon.pas' {frmTerminiDragon},
  FormQR_Delfin_poloznica_upn in '..\recepcija\FormQR_Delfin_poloznica_upn.pas' {QR_Delfin_Poloznica_upn: TQuickRep},
  DialogRezerv_alarmi in '..\recepcija\DialogRezerv_alarmi.pas' {dlgRezerv_alarmi},
  FormStopBooking in '..\recepcija\FormStopBooking.pas' {frmStopBooking},
  FormRezerv_poloznica in '..\recepcija\FormRezerv_poloznica.pas' {frmRezerv_poloznica},
  FormRCG_case in '..\recepcija\FormRCG_case.pas' {frmRCG_case},
  FormTerminiZdravnik in '..\recepcija\FormTerminiZdravnik.pas' {frmTerminiZdravnik},
  DataIskanjeGostov in '..\IskanjeGostov\DataIskanjeGostov.pas' {dmIskanjeGostov: TDataModule},
  FormIskanjeGostov in '..\IskanjeGostov\FormIskanjeGostov.pas' {frmIskanjeGostov},
  SALTOConnector in '..\salto\SALTOConnector.pas' {modulSALTO},
  FormPrazna in '..\lib\FormPrazna.pas' {frmPrazna},
  FormEmpty in '..\lib\FormEmpty.pas' {frmEmpty},
  FormSQL in '..\lib\FormSQL.pas' {frmSQL},
  FormZdruzevanjeGostov in '..\IskanjeGostov\FormZdruzevanjeGostov.pas' {frmZdruzevanjeGostov},
  FormOsnova in '..\lib\FormOsnova.pas' {frmOsnova},
  BazeROS in '..\skupniNew\BazeROS.pas' {dmBazeRos: TDataModule},
  ROS_Interceptor_TCategoryPanel in 'ROS_Controls\ROS_Interceptor_TCategoryPanel.pas',
  DataOsnova in '..\lib\DataOsnova.pas' {dmOsnova: TDataModule},
  DataGosti in '..\Skupni\DataGosti.pas' {dmGosti: TDataModule},
  DataSQL in '..\lib\DataSQL.pas' {dmSQL: TDataModule},
  DataROpomba in 'C:\xeros\Opombe\DataROpomba.pas' {dmROpombe: TDataModule},
  DialogROpombe in 'C:\xeros\Opombe\DialogROpombe.pas' {dlgROpombe},
  FormROpombe in 'C:\xeros\Opombe\FormROpombe.pas' {frmROpombe},
  DialogROSifrant in 'C:\xeros\Opombe\DialogROSifrant.pas' {dlgROSifrant},
  DialogRONabor in 'C:\xeros\Opombe\DialogRONabor.pas' {dlgRONabor},
  qrprev in '..\QrPrev102\qrprev.pas' {QRStandardPreview},
  U_TB in '..\Odjava\U_TB.pas',
  FormTB in '..\Odjava\FormTB.pas' {frmTB},
  FormStylesRcp in '..\lib\FormStylesRcp.pas' {frmStylesRcp},
  FormRez_TB in 'FormRez_TB.pas' {frmRez_TB},
  FormT_BON in '..\Obracun\FormT_BON.pas' {frmT_BON},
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
  uSixPayment in '..\SixPay\uSixPayment.pas',
  FormSixTrans in '..\SixPay\FormSixTrans.pas' {frmSixTrans},
  uIrooms2ApiNet in '..\AdriaElectronics\uIrooms2ApiNet.pas',
  DataMICE in '..\MICE\DataMICE.pas',
  DialogMiceGl in '..\MICE\DialogMiceGl.pas' {dlgMiceGl},
  DialogMicePlahta in '..\MICE\DialogMicePlahta.pas' {dlgMicePlahta},
  DialogMiceVr in '..\MICE\DialogMiceVr.pas' {dlgMiceVr},
  RFISK in '..\lib\RFISK.pas',
  uServiceProvider in '..\lib\uServiceProvider.pas',
  uSoapManager in '..\lib\uSoapManager.pas',
  service1 in '..\lib\service1.pas',
  TimApi in '..\SixPay\TimApi.pas',
  TimLogic in '..\SixPay\TimLogic.pas',
  DataAIOsnova in '..\Skupni\DataAIOsnova.pas' {dmAIOsnova: TDataModule},
  DataAIOsnovaSeq in '..\Skupni\DataAIOsnovaSeq.pas' {dmAIOsnovaSeq: TDataModule},
  DataKronologija in '..\Skupni\DataKronologija.pas' {dmKronologija: TDataModule};

{$R *.RES}

begin
  Vizitka := TfrmVizitka.Create(Application);
  Vizitka.Show;
  Vizitka.Update;
  Application.Initialize;
  Application.Title := 'GOSPODINJA';
  Application.CreateForm(TdmBazeRos, dmBazeRos);
  Application.CreateForm(TdmSQL, dmSQL);
  Application.CreateForm(TdmRecpGlob, dmRecpGlob);
  Application.CreateForm(TdmTipiProstorov, dmTipiProstorov);
  Application.CreateForm(TdmDolocilaOsnova, dmDolocilaOsnova);
  Application.CreateForm(TdmDolocila, dmDolocila);
  Application.CreateForm(TdmValutaIzbira, dmValutaIzbira);
  Application.CreateForm(TdmPlacilaRez, dmPlacilaRez);
  Application.CreateForm(TdmProstori, dmProstori);
  Application.CreateForm(TdmGosti, dmGosti);
  Application.CreateForm(TdmGlaveRezervacij, dmGlaveRezervacij);
  Application.CreateForm(TfrmRecpSobMain, frmRecpSobMain);
  Application.CreateForm(TdlgOsnova, dlgOsnova);
  Application.CreateForm(TdmPrevod, dmPrevod);
  Application.CreateForm(TfrmStatSobe, frmStatSobe);
  Application.CreateForm(TFrmCitanjeOsebe, FrmCitanjeOsebe);
  Application.CreateForm(TFrmCitanjeOsebeAd, FrmCitanjeOsebeAd);
  Application.CreateForm(TfrmPogPopust, frmPogPopust);
  Application.CreateForm(TdmROpombe, dmROpombe);
  Application.CreateForm(TdlgROpombe, dlgROpombe);
  Application.CreateForm(TfrmROpombe, frmROpombe);
  Application.CreateForm(TfrmPlacilaRez, frmPlacilaRez);
  Application.CreateForm(TdmIskanjeGostov, dmIskanjeGostov);
  Application.CreateForm(TfrmIskanjeGostov, frmIskanjeGostov);
  Application.CreateForm(TfrmSQL, frmSQL);
  Application.CreateForm(TdmAIOsnova, dmAIOsnova);
  Application.CreateForm(TdmAIOsnovaSeq, dmAIOsnovaSeq);
  Application.CreateForm(TdmKronologija, dmKronologija);
  Application.CreateForm(TfrmStylesRcp, frmStylesRcp);
  if PisiSALTO_prm then
    Application.CreateForm(TmodulSALTO, modulSALTO);
  InitRec_liste.Inicializacija;
  InitBelezke.Inicializacija;
  Application.CreateForm(TdmRecpGlob, dmRecpGlob);
  Application.CreateForm(TdlgHotel, dlgHotel);


  Prevedi_vse_forme(18);

  Vizitka.Hide;
  Vizitka.Free;
  Vizitka := nil;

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
