program Rec_liste;

uses
  Forms,
  DataListe in 'DataListe.pas' {dmListe: TDataModule},
  FormStatusiGostov in 'FormStatusiGostov.pas' {frmStatusiGostov},
  FormQR_OdhodiSaldo in 'FormQR_OdhodiSaldo.pas' {QROdhodiSaldo},
  FormUNZ in 'FormUNZ.pas' {frmUNZ},
  FormQR_SeznamProstih in 'FormQR_SeznamProstih.pas' {QRSeznamProstih},
  FormSobarice in 'FormSobarice.pas' {frmSobarice},
  Dfvizitk in 'Dfvizitk.pas' {frmVizitka},
  FormKuhinja in 'FormKuhinja.pas' {frmKuhinja},
  FormQR_Kuhinja_ZKV in 'FormQR_Kuhinja_ZKV.pas' {QRKuhinja_ZKV},
  FormListaRezerv in 'FormListaRezerv.pas' {frmListaRezerv},
  FormQR_ListaRezerv in 'FormQR_ListaRezerv.pas' {QRListRezerv},
  FormQR_Sobarice in 'FormQR_Sobarice.pas' {QRSobarice},
  FormGostiABC in 'FormGostiABC.pas' {frmGostiABC},
  FormQR_KnjigaGostov in 'FormQR_KnjigaGostov.pas' {QRKnjigaGostov},
  FormZasedTipi in 'FormZasedTipi.pas' {frmZasedTipi},
  FormQR_ZasedTipi in 'FormQR_ZasedTipi.pas' {QRZasedTipi},
  FormProsteSobe in 'FormProsteSobe.pas' {frmProsteSobe},
  FormQR_ProsteSobe in 'FormQR_ProsteSobe.pas' {QRListProsteSobe},
  FormKnjigaGostov in 'FormKnjigaGostov.pas' {frmKnjigaGostov},
  FormQR_SeznamSob in 'FormQR_SeznamSob.pas' {QR_SeznamSob},
  FormQR_Kuhinja_obr in 'FormQR_Kuhinja_obr.pas' {QRKuhinja_obr},
  FormOdhodiSaldo in 'FormOdhodiSaldo.pas' {frmOdhodiSaldo},
  FormAktivneRezervacije in 'FormAktivneRezervacije.pas' {frmAktivneRezervacije},
  FormQR_aktivneRezrevacije in 'FormQR_aktivneRezrevacije.pas' {frmQR_aktivneRezervacije},
  OdjavaGlob in '..\Recp_skupni\OdjavaGlob.pas',
  DataRec_init in '..\Recp_skupni\DataRec_init.pas' {dmRec_init: TDataModule},
  DataStor_Cenik in '..\Recp_skupni\DataStor_Cenik.pas' {dmStor_Cenik: TDataModule},
  DataSQL in '..\lib\DataSQL.pas' {dmSQL: TDataModule},
  FormRecListe in 'FormRecListe.pas' {frmRecListe},
  IzvozPodatkov in '..\Recp_skupni\IzvozPodatkov.pas',
  FormListaStoritve in 'FormListaStoritve.pas' {frmListaStoritve},
  FormQR_PregledSob in 'FormQR_PregledSob.pas' {QRPregledSob},
  Global_params in '..\Recp_skupni\Global_params.pas',
  FormQR_NapovedKuhinji in 'FormQR_NapovedKuhinji.pas' {QRNapovedKuh},
  DataTecaji in '..\Recp_skupni\DataTecaji.pas' {dmTecaji: TDataModule},
  FormQR_GibanjeZased in 'FormQR_GibanjeZased.pas' {QRGibanjeZased},
  KasaTiskalnik in '..\Odjava\KasaTiskalnik.pas',
  UnitKonvertSQL in '..\lib\UnitKonvertSQL.pas',
  FormOdhodi in 'FormOdhodi.pas' {frmOdhodi},
  FormQR_ListaStoritve in 'FormQR_ListaStoritve.pas' {QRListaStoritve},
  FormQR_Odhodi in 'FormQR_Odhodi.pas' {QROdhodi},
  FormNapovedKuhinji in 'FormNapovedKuhinji.pas' {frmNapovedKuhinji},
  UnitListeREC in '..\Skupni\UnitListeREC.pas',
  FormQR_GostiABC in 'FormQR_GostiABC.pas' {QRGostiABC},
  InitRec_liste in 'InitRec_liste.pas',
  Rezervacije in '..\recepcija\Rezervacije.pas',
  Appglob in '..\lib\Appglob.pas',
  FormQR_KuhinjaPregled in 'FormQR_KuhinjaPregled.pas' {QRKuhinjaPregled},
  FormListaPrispeli in 'FormListaPrispeli.pas' {frmListaPrispeli},
  FormQR_ListaPrispeli in 'FormQR_ListaPrispeli.pas' {QRListaPrispeli},
  FormOdhodiRezervacije in 'FormOdhodiRezervacije.pas' {frmOdhodiRezervacije},
  FormQR_OdhodiRezervacije in 'FormQR_OdhodiRezervacije.pas' {QROdhodiRezervacije},
  FormGibanjeZased in 'FormGibanjeZased.pas' {frmGibanjeZased},
  FormQR_ListaUNZ in 'FormQR_ListaUNZ.pas' {QRListaUNZ},
  DataPrevod in '..\Recp_skupni\DataPrevod.pas' {dmPrevod: TDataModule},
  UnitPrevod in '..\Recp_skupni\UnitPrevod.pas',
  FormBlokiraneSobe in 'FormBlokiraneSobe.pas' {frmBlokiraneSobe},
  FormQR_BlokiraneSobe in 'FormQR_BlokiraneSobe.pas' {QRBlokiraneSobe},
  StrFunc in '..\lib\StrFunc.pas',
  DataAIOsnovaSeq in '..\Skupni\DataAIOsnovaSeq.pas' {dmAIOsnovaSeq: TDataModule},
  DataKronologija in '..\Skupni\DataKronologija.pas' {dmKronologija: TDataModule},
  FormQR_Kuhinja in 'FormQR_Kuhinja.pas' {QRKuhinja},
  DataGosti in '..\Skupni\DataGosti.pas' {dmGosti: TDataModule},
  FormPosta in '..\recp_skupni\FormPosta.pas' {frmPosta},
  DialogGosti in '..\Skupni\DialogGosti.pas' {dlgGosti},
  FormPredcasniOdh in 'FormPredcasniOdh.pas' {frmPredcasniOdh},
  FormQR_PredcasniOdh in 'FormQR_PredcasniOdh.pas' {QRPredcasniOdh},
  FormQR_StatusiGostov in 'FormQR_StatusiGostov.pas' {QRStatusiGostov},
  DataKartPrij in '..\KartPrij\DataKartPrij.pas' {dmKartPrij: TDataModule},
  DataAutoincKP in '..\KartPrij\DataAutoincKP.pas' {dmAIKartPrij: TDataModule},
  FormOpombeCrmGost in '..\Recepc_Main\FormOpombeCrmGost.pas' {frmOpombeCRMGost},
  FormQR_ObracTT in 'FormQR_ObracTT.pas' {QR_ObracunTT: TQuickRep},
  FormCitanjeOsebe in '..\Skupni\FormCitanjeOsebe.pas' {FrmCitanjeOsebe},
  FormCitanjeOsebeAd in '..\Skupni\FormCitanjeOsebeAd.pas' {FrmCitanjeOsebeAd},
  UnitPrivilegiji in '..\Recp_skupni\UnitPrivilegiji.pas',
  TMDataM in '..\lib\TMDataM.pas' {MDataModule: TDataModule},
  UnitGost in '..\IskanjeGostov\UnitGost.pas',
  DataIskanjeGostov in '..\IskanjeGostov\DataIskanjeGostov.pas' {dmIskanjeGostov: TDataModule},
  FormIskanjeGostov in '..\IskanjeGostov\FormIskanjeGostov.pas' {frmIskanjeGostov},
  SALTOConnector in '..\salto\SALTOConnector.pas' {modulSALTO},
  BazeROS in '..\skupniNew\BazeROS.pas' {dmBazeRos: TDataModule},
  ROS_Interceptor_TCategoryPanel in '..\Recepc_Main\ROS_Controls\ROS_Interceptor_TCategoryPanel.pas',
  DataRezervacije in '..\recepcija\DataRezervacije.pas' {dmGlaveRezervacij: TDataModule},
  FormEmpty in '..\lib\FormEmpty.pas' {frmEmpty},
  FormOsnova in '..\lib\FormOsnova.pas' {frmOsnova},
  FormPrazna in '..\lib\FormPrazna.pas' {frmPrazna},
  FormSQL in '..\lib\FormSQL.pas' {frmSQL},
  qrprev in '..\QrPrev102\qrprev.pas' {QRStandardPreview},
  RecpGlob in '..\recepcija\RecpGlob.pas' {dmRecpGlob: TDataModule},
  DataROpomba in 'C:\xeros\Opombe\DataROpomba.pas' {dmROpombe: TDataModule},
  DialogROpombe in 'C:\xeros\Opombe\DialogROpombe.pas' {dlgROpombe},
  FormROpombe in 'C:\xeros\Opombe\FormROpombe.pas' {frmROpombe},
  DialogROSifrant in 'C:\xeros\Opombe\DialogROSifrant.pas' {dlgROSifrant},
  DialogRONabor in 'C:\xeros\Opombe\DialogRONabor.pas' {dlgRONabor},
  uMetraClient in '..\MetraXML\uMetraClient.pas' {$R *.RES},
  SMTP in 'C:\xeros\EMail\SMTP.pas',
  DataRezervDokumenti in '..\recepcija\DataRezervDokumenti.pas' {dmRezervDokumenti: TDataModule},
  DialogRezerv_dok in '..\recepcija\DialogRezerv_dok.pas' {dlgRezerv_dok},
  DialogRezerv_dokNast in '..\recepcija\DialogRezerv_dokNast.pas' {dlgRezerv_dokNast},
  FormAddImage in 'C:\xeros\HTMLEditor\FormAddImage.pas' {frmAddImage},
  FormHtmlEditor in 'C:\xeros\HTMLEditor\FormHtmlEditor.pas' {frmHtmlEditor},
  FormHtmlEditorHtmlEdit in 'C:\xeros\HTMLEditor\FormHtmlEditorHtmlEdit.pas' {frmHtmlEdit},
  uPalisada in '..\Rampe\uPalisada.pas',
  DialogPalisada in '..\Rampe\DialogPalisada.pas' {dlgPalisada},
  uSixPayment in '..\SixPay\uSixPayment.pas',
  FormSixTrans in '..\SixPay\FormSixTrans.pas' {frmSixTrans},
  DataOsnova in '..\lib\DataOsnova.pas' {dmOsnova: TDataModule},
  DataDolocilaOsnova in '..\recepcija\DataDolocilaOsnova.pas' {dmDolocilaOsnova: TDataModule},
  DataDolocila in '..\recepcija\DataDolocila.pas' {dmDolocila: TDataModule},
  DataTipiProstorov in '..\recepcija\DataTipiProstorov.pas' {dmTipiProstorov: TDataModule},
  uIrooms2ApiNet in '..\AdriaElectronics\uIrooms2ApiNet.pas',
  about in '..\Recepc_Main\about.pas' {AboutBox},
  FormIceVcl in '..\EcrPayten\FormIceVcl.pas' {FrmIceVcl},
  ICE5500Ecr in '..\EcrPayten\ICE5500Ecr.pas',
  ICE5500EcrMain in '..\EcrPayten\ICE5500EcrMain.pas' {$R *.RES},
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
  uEmvUtils in '..\EcrPayten\uEmvUtils.pas',
  DataZasedenost in '..\Recepc_Main\DataZasedenost.pas' {dmZasedenost: TDataModule},
  FormZasedenost in '..\Recepc_Main\FormZasedenost.pas' {frmZasedenost};

{$R *.RES}

begin
  AboutBox := TAboutBox.Create(Application);
  AboutBox.Show;
  AboutBox.Update;
  AboutBox.pr.max:=8;
  AboutBox.pr.StepBy(1);
//  Vizitka := TfrmVizitka.Create(Application);
//  Vizitka.Show;
//  Vizitka.Update;
  Application.Initialize;
  Application.CreateForm(TdmBazeRos, dmBazeRos);
  Application.CreateForm(TdmSQL, dmSQL);
  Application.CreateForm(TdmRecpGlob, dmRecpGlob);
  Application.CreateForm(TdmRec_init, dmRec_init);
  Application.CreateForm(TdmKartPrij, dmKartPrij);
  Application.CreateForm(TdmStor_Cenik, dmStor_Cenik);
  Application.CreateForm(TdmListe, dmListe);
  Application.CreateForm(TdmTecaji, dmTecaji);
  Application.CreateForm(TfrmRecListe, frmRecListe);
  Application.CreateForm(TdmPrevod, dmPrevod);
  Application.CreateForm(TdmAIOsnovaSeq, dmAIOsnovaSeq);
  Application.CreateForm(TdmKronologija, dmKronologija);
  Application.CreateForm(TdmZasedenost, dmZasedenost);
  AboutBox.pr.StepBy(1);
  Application.CreateForm(TdmGosti, dmGosti);
  Application.CreateForm(TfrmPosta, frmPosta);
  Application.CreateForm(TdlgGosti, dlgGosti);
  Application.CreateForm(TdmAIKartPrij, dmAIKartPrij);
  Application.CreateForm(TQR_ObracunTT, QR_ObracunTT);
  Application.CreateForm(TFrmCitanjeOsebe, FrmCitanjeOsebe);
  Application.CreateForm(TFrmCitanjeOsebeAd, FrmCitanjeOsebeAd);
  Application.CreateForm(TdmIskanjeGostov, dmIskanjeGostov);
  Application.CreateForm(TfrmIskanjeGostov, frmIskanjeGostov);
  AboutBox.pr.StepBy(1);
  Application.CreateForm(TfrmSQL, frmSQL);
  Application.CreateForm(TdmROpombe, dmROpombe);
  Application.CreateForm(TdlgROpombe, dlgROpombe);
  Application.CreateForm(TfrmROpombe, frmROpombe);
  Application.CreateForm(TdlgROSifrant, dlgROSifrant);
  Application.CreateForm(TdlgRONabor, dlgRONabor);
  Application.CreateForm(TdlgPalisada, dlgPalisada);
  Application.CreateForm(TdmTipiProstorov, dmTipiProstorov);
  AboutBox.pr.StepBy(1);
  Application.CreateForm(TdmDolocilaOsnova, dmDolocilaOsnova);
  Application.CreateForm(TdmDolocila, dmDolocila);
  if PisiSALTO_prm then
    Application.CreateForm(TmodulSALTO, modulSALTO);
  Prevedi_vse_forme(16);

//  Vizitka.Hide;
//  Vizitka.Free;
//  Vizitka := nil;
  AboutBox.Hide;
  AboutBox.Free;
  AboutBox := nil;

  if RecListeLogIn_prm then begin
    if FDprijava then Begin
      if not frmcitanjeosebeAD.PrecitajOsebo(appglob.Uporabnik) then
        Application.Terminate
      else begin
        KonvertSQL.debug := false;
        KonvertSQL.Zapisi_SQL_Stavke_v_objekte('');
        Application.Run;
      end;
    end
    else begin
      if not frmCitanjeOsebe.PrecitajOsebo(appglob.Uporabnik,Preverigeslo_prm) then
        Application.Terminate
      else begin
        KonvertSQL.debug := false;
        KonvertSQL.Zapisi_SQL_Stavke_v_objekte('');
        Application.Run;
      end;
    end;
  end
  else begin
    KonvertSQL.debug := false;
    KonvertSQL.Zapisi_SQL_Stavke_v_objekte('');
    Application.Run;
  end;
end.
