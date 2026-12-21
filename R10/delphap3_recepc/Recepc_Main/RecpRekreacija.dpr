program RecpRekreacija;

{$R *.dres}

uses
  FMX.Forms,
  Vcl.Forms,
  Dfvizitk in 'Dfvizitk.pas' {frmVizitka},
  messagingHis in '..\Recp_skupni\messagingHis.pas' {frmMessaging},
  InitOdjava in '..\Odjava\InitOdjava.pas',
  InitObracun in '..\Obracun\InitObracun.pas',
  InitStatistika in '..\Obracun\InitStatistika.pas',
  InitRec_liste in '..\Rec_liste\InitRec_liste.pas',
  InitBelezke in '..\Belezke\InitBelezke.pas',
  MailSlotUtils in '..\Telefon\MailSlotUtils.pas',
  initprijava in '..\prijava\initprijava.pas',
  UnitKonvertSQL in '..\lib\UnitKonvertSQL.pas',
  UnitPrevod in '..\Recp_skupni\UnitPrevod.pas',
  DataPrevod in '..\Recp_skupni\DataPrevod.pas' {dmPrevod: TDataModule},
  Global_params in '..\Recp_skupni\Global_params.pas',
  DataReta in '..\lib\DataReta.pas' {dmReta: TDataModule},
  UnitPrivilegiji in '..\Recp_skupni\UnitPrivilegiji.pas',
  DialogPrioritete_Sifrant in '..\Recp_skupni\DialogPrioritete_Sifrant.pas' {Prioritete},
  FormPrioritete_Sifrant in '..\Recp_skupni\FormPrioritete_Sifrant.pas' {FrmPrioritete_Sifrant},
  FormCitanjeOsebe in '..\Skupni\FormCitanjeOsebe.pas' {FrmCitanjeOsebe},
  Appglob in '..\lib\Appglob.pas',
  FormDodajPartnerPopusti in '..\recp_base\FormDodajPartnerPopusti.pas' {frmDodajPartner_P},
  FormPartnerPopusti in '..\recp_base\FormPartnerPopusti.pas' {frmPartnerPopusti},
  FormQRPartnerPopusti in '..\recp_base\FormQRPartnerPopusti.pas' {QRPartnerPopust},
  FormCitanjeOsebeAd in '..\Skupni\FormCitanjeOsebeAd.pas' {FrmCitanjeOsebeAd},
  FormDodajProstor_telefon in '..\recp_base\FormDodajProstor_telefon.pas' {frmDodajSoba_tel},
  FormRecpRekeacija in 'FormRecpRekeacija.pas' {frmRecpRekr},
  FormIskanjeGostov in '..\IskanjeGostov\FormIskanjeGostov.pas' {frmIskanjeGostov},
  UnitGost in '..\IskanjeGostov\UnitGost.pas',
  DataIskanjeGostov in '..\IskanjeGostov\DataIskanjeGostov.pas' {dmIskanjeGostov: TDataModule},
  FormZdruzevanjeGostov in '..\IskanjeGostov\FormZdruzevanjeGostov.pas' {frmZdruzevanjeGostov},
  RecpGlob in '..\recepcija\RecpGlob.pas' {dmRecpGlob: TDataModule},
  DataSQL in '..\lib\DataSQL.pas' {dmSQL: TDataModule},
  SALTOConnector in '..\salto\SALTOConnector.pas' {modulSALTO},
  BazeROS in '..\skupniNew\BazeROS.pas' {dmBazeRos: TDataModule},
  ROS_Interceptor_TCategoryPanel in 'ROS_Controls\ROS_Interceptor_TCategoryPanel.pas',
  DataRezervacije in '..\recepcija\DataRezervacije.pas' {dmGlaveRezervacij: TDataModule},
  FormTerminiDragon in '..\recepcija\FormTerminiDragon.pas' {frmTerminiDragon},
  DataOsnova in '..\lib\DataOsnova.pas' {dmOsnova: TDataModule},
  DataDolocilaOsnova in '..\recepcija\DataDolocilaOsnova.pas' {dmDolocilaOsnova: TDataModule},
  DataDolocila in '..\recepcija\DataDolocila.pas' {dmDolocila: TDataModule},
  DataTipiProstorov in '..\recepcija\DataTipiProstorov.pas' {dmTipiProstorov: TDataModule},
  DataPlacilaRez in '..\recepcija\DataPlacilaRez.pas' {dmPlacilaRez: TDataModule},
  FormPogPopust in '..\recepcija\FormPogPopust.pas' {frmPogPopust},
  DataGosti in '..\Skupni\DataGosti.pas' {dmGosti: TDataModule},
  DataValutaIzbira in '..\recepcija\DataValutaIzbira.pas' {dmValutaIzbira: TDataModule},
  FormPrazna in '..\lib\FormPrazna.pas' {frmPrazna},
  FormOsnova in '..\lib\FormOsnova.pas' {frmOsnova},
  DIALOGOSNOVA in '..\lib\DIALOGOSNOVA.PAS' {dlgOsnova},
  FormEmpty in '..\lib\FormEmpty.pas' {frmEmpty},
  FormSQL in '..\lib\FormSQL.pas' {frmSQL},
  MenuRezv in 'MenuRezv.pas' {frmMenuRcp},
  DialogPrijavaDogodka in '..\prijava\DialogPrijavaDogodka.pas' {dlgPrijavaDogodka},
  DataROpomba in 'C:\xeros\Opombe\DataROpomba.pas' {dmROpombe: TDataModule},
  FormROpombe in 'C:\xeros\Opombe\FormROpombe.pas' {frmROpombe},
  DialogROpombe in 'C:\xeros\Opombe\DialogROpombe.pas' {dlgROpombe},
  DialogROSifrant in 'C:\xeros\Opombe\DialogROSifrant.pas' {dlgROSifrant},
  DialogRONabor in 'C:\xeros\Opombe\DialogRONabor.pas' {dlgRONabor},
  SMTP in 'C:\xeros\EMail\SMTP.pas',
  FormAddImage in 'C:\xeros\HTMLEditor\FormAddImage.pas' {frmAddImage},
  FormHtmlEditor in 'C:\xeros\HTMLEditor\FormHtmlEditor.pas' {frmHtmlEditor},
  FormHtmlEditorHtmlEdit in 'C:\xeros\HTMLEditor\FormHtmlEditorHtmlEdit.pas' {frmHtmlEdit},
  uSixPayment in '..\SixPay\uSixPayment.pas',
  FormSixTrans in '..\SixPay\FormSixTrans.pas' {frmSixTrans},
  qrprev in '..\QrPrev102\qrprev.pas' {QRStandardPreview},
  uPalisada in '..\Rampe\uPalisada.pas',
  DialogPalisada in '..\Rampe\DialogPalisada.pas' {dlgPalisada},
  uMetraClient in '..\MetraXML\uMetraClient.pas',
  ICE5500EcrMain in '..\EcrPayten\ICE5500EcrMain.pas',
  FormIceVcl in '..\EcrPayten\FormIceVcl.pas' {FrmIceVcl},
  ICE5500Ecr in '..\EcrPayten\ICE5500Ecr.pas',
  uIrooms2APInet in '..\AdriaElectronics\uIrooms2APInet.pas',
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
  uEcrConsts in '..\EcrPayten\uEcrConsts.pas',
  uEcrPaymentController in '..\EcrPayten\uEcrPaymentController.pas',
  uEcrPaymentDlgVcl in '..\EcrPayten\uEcrPaymentDlgVcl.pas' {frmEcrPaymentVcl},
  uEcrProtocol in '..\EcrPayten\uEcrProtocol.pas',
  uEcrTransport in '..\EcrPayten\uEcrTransport.pas',
  uEmvUtils in '..\EcrPayten\uEmvUtils.pas';

{$R *.RES}

begin
  Vizitka := TfrmVizitka.Create(Application);
  Vizitka.Show;
  Vizitka.Update;
  Application.Initialize;
  Application.CreateForm(TdmBazeRos, dmBazeRos);
  Application.CreateForm(TfrmRecpRekr, frmRecpRekr);
  Application.CreateForm(TdmPrevod, dmPrevod);
  Application.CreateForm(TdmReta, dmReta);
  Application.CreateForm(TdmTipiProstorov, dmTipiProstorov);
  Application.CreateForm(TdmDolocilaOsnova, dmDolocilaOsnova);
  Application.CreateForm(TdmDolocila, dmDolocila);
  Application.CreateForm(TdmGlaveRezervacij, dmGlaveRezervacij);
  Application.CreateForm(TdlgOsnova, dlgOsnova);
  Application.CreateForm(TPrioritete, Prioritete);
  Application.CreateForm(TFrmPrioritete_Sifrant, FrmPrioritete_Sifrant);
  Application.CreateForm(TFrmCitanjeOsebe, FrmCitanjeOsebe);
  Application.CreateForm(TFrmCitanjeOsebeAd, FrmCitanjeOsebeAd);
  Application.CreateForm(TfrmDodajSoba_tel, frmDodajSoba_tel);
  Application.CreateForm(TfrmIskanjeGostov, frmIskanjeGostov);
  Application.CreateForm(TdmIskanjeGostov, dmIskanjeGostov);
  Application.CreateForm(TdmSQL, dmSQL);
  Application.CreateForm(TdmRecpGlob, dmRecpGlob);
  Application.CreateForm(TfrmTerminiDragon, frmTerminiDragon);
  Application.CreateForm(TdmPlacilaRez, dmPlacilaRez);
  Application.CreateForm(TfrmPogPopust, frmPogPopust);
  Application.CreateForm(TdmGosti, dmGosti);
  Application.CreateForm(TdmValutaIzbira, dmValutaIzbira);
  Application.CreateForm(TfrmSQL, frmSQL);
  Application.CreateForm(TfrmMenuRcp, frmMenuRcp);
  Application.CreateForm(TdlgPrijavaDogodka, dlgPrijavaDogodka);
  Application.CreateForm(TdlgPalisada, dlgPalisada);
  Application.CreateForm(TFrmIceVcl, FrmIceVcl);
  if PisiSALTO_prm then
    Application.CreateForm(TmodulSALTO, modulSALTO);
  InitOdjava.Inicializacija;
  InitObracun.Inicializacija;
  initprijava.Inicializacija;
  InitStatistika.Inicializacija;
  InitRec_liste.Inicializacija;
  InitBelezke.Inicializacija;
  Prevedi_vse_forme(18);

  Vizitka.Hide;
  Vizitka.Free;
  Vizitka := nil;

  if FDprijava then Begin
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
  end;
end.
