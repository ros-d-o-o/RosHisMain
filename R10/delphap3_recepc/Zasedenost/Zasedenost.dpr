program Zasedenost;

uses
  Forms,
  BazeROS in '..\Skupni\BazeROS.pas' {dmBazeROS: TDataModule},
  FormZasedenost in 'FormZasedenost.pas' {frmZasedenost},
  FormGibanjeZased in 'FormGibanjeZased.pas' {frmGibanjeZased},
  FormListaRezerv in 'FormListaRezerv.pas' {frmListaRezerv},
  FormZasedTipi in 'FormZasedTipi.pas' {frmZasedTipi},
  DataZased in 'DataZased.pas' {DmZased: TDataModule},
  AppGlob in '..\lib\Appglob.pas',
  DataSQL in '..\lib\DataSQL.pas' {dmSQL: TDataModule},
  FormQR_ListaRezerv in 'FormQR_ListaRezerv.pas' {QRListRezerv},
  FormQR_ZasedTipi in 'FormQR_ZasedTipi.pas' {QRZasedTipi},
  FormQR_GibanjeZased in 'FormQR_GibanjeZased.pas' {QRGibanjeZased},
  DfVizitk in 'Dfvizitk.pas' {frmVizitka},
  UnitKonvertSQL in '..\lib\UnitKonvertSQL.pas',
  DataStor_Cenik in '..\Recp_skupni\DataStor_Cenik.pas' {dmStor_Cenik: TDataModule},
  DataTecaji in '..\Recp_skupni\DataTecaji.pas' {dmTecaji: TDataModule},
  FormZasedenost_noci in 'FormZasedenost_noci.pas' {frmZasedenost_N},
  FormZasedenost_sobe in 'FormZasedenost_sobe.pas' {frmZasedenost_S},
  FormQR_Zasedenost_noci in 'FormQR_Zasedenost_noci.pas' {QRZasedenost_noci},
  FormQR_Zasedenost_sobe in 'FormQR_Zasedenost_sobe.pas' {QRZasedenost_sobe},
  FormQR_Statist_SURS in 'FormQR_Statist_SURS.pas' {frmQRStat_SURS},
  FormIzbiraOdDoDatuma in 'FormIzbiraOdDoDatuma.pas' {frmOdDoDatum},
  FormQR_Stat_tipi_gostov in 'FormQR_Stat_tipi_gostov.pas' {QR_Stat_tipi_gostov: TQuickRep},
  FormStat_tipi_gostov in 'FormStat_tipi_gostov.pas' {frmStat_tipi_gostov},
  FormPogojiProstor in 'FormPogojiProstor.pas' {frmPogojiProstor},
  ReportEventProstor in 'ReportEventProstor.pas' {QREventProstor: TQuickRep},
  FormPogojiPrireditev in 'FormPogojiPrireditev.pas' {frmPogojiPrireditev},
  UnitListeREC in '..\Skupni\UnitListeREC.pas',
  ReportPPrireditev in 'ReportPPrireditev.pas' {QRPrireditev: TQuickRep},
  FormAnaliza_kreditor in 'FormAnaliza_kreditor.pas' {frmAnaliza_kreditor},
  FormQR_Analiza_kreditor in 'FormQR_Analiza_kreditor.pas' {QR_Analiza_kreditor: TQuickRep},
  DataObracun in 'DataObracun.pas' {dmObracun: TDataModule},
  FormRealizacija_kreditor in 'FormRealizacija_kreditor.pas' {frmRealizacija_kreditor},
  FormQR_Realizacija_kreditor in 'FormQR_Realizacija_kreditor.pas' {QR_Realizacija_kreditor: TQuickRep},
  FormSestavljenIzpis in 'FormSestavljenIzpis.pas' {frmSestavljenIzpis},
  FormQRSestavljen in 'FormQRSestavljen.pas' {QRSestavljen: TQuickRep},
  FormQR_Stat_TG_TP in 'FormQR_Stat_TG_TP.pas' {QR_Stat_tipi_TG_TP: TQuickRep},
  FormStat_TG_TP in 'FormStat_TG_TP.pas' {frmStat_TG_TP},
  FormQR_TG in 'FormQR_TG.pas' {QR_TipiGostov},
  FormQR_ProdKanal in 'FormQR_ProdKanal.pas' {QR_ProdKanal},
  FormQR_Popust in 'FormQR_Popust.pas' {QR_Popust},
  FormQR_GostPopust in 'FormQR_GostPopust.pas' {QR_GostPopust},
  FormPromet_TG_TP in 'FormPromet_TG_TP.pas' {frmPromet_TG_TP},
  FormQR_Promet_TG_TP in 'FormQR_Promet_TG_TP.pas' {QR_Promet_TG_TP: TQuickRep},
  FormQR_PeriodObrac in 'FormQR_PeriodObrac.pas' {QRPeriodObrac},
  FormDodajTP_Stor in '..\recepcija\FormDodajTP_Stor.pas' {frmDodajTP_Stor},
  FormStoritveZaIzbiro in '..\recepcija\FormStoritveZaIzbiro.pas' {frmStoritveZaIzbiro},
  DataImena in '..\recepcija\DataImena.pas' {dmImena: TDataModule},
  DataStoritveOsnova in '..\recepcija\DataStoritveOsnova.pas' {dmStoritveOsnova: TDataModule},
  DataJezikovneSkupine in '..\recepcija\DataJezikovneSkupine.pas' {dmJS: TDataModule},
  FormStoritveOsnova in '..\recepcija\FormStoritveOsnova.pas' {frmStoritveOsnova},
  DataPrevod in '..\Recp_skupni\DataPrevod.pas' {dmPrevod: TDataModule},
  UnitPrevod in '..\Recp_skupni\UnitPrevod.pas',
  Global_params in '..\Recp_skupni\Global_params.pas',
  DataCenikOsnova in '..\recepcija\DataCenikOsnova.pas' {dmCenikOsnova: TDataModule},
  DataCeneCenika in '..\recepcija\DataCeneCenika.pas',
  DataCeneOsnova in '..\recepcija\DataCeneOsnova.pas' {dmCeneOsnova: TDataModule},
  DataCenik in '..\recepcija\DataCenik.pas' {dmCenik: TDataModule},
  RecpGlob in '..\recepcija\RecpGlob.pas' {dmRecpGlob: TDataModule},
  DataAICeniki in '..\recepcija\DataAICeniki.pas',
  Ceniki in '..\recepcija\Ceniki.pas',
  DataAIOsnova in '..\Skupni\DataAIOsnova.pas' {dmAIOsnova: TDataModule},
  DataStoritve in '..\recepcija\DataStoritve.pas' {dmStoritve: TDataModule},
  DataStoritveZaIzbiro in '..\recepcija\DataStoritveZaIzbiro.pas' {dmStoritveZaIzbiro: TDataModule},
  FormIzbiraCenika in 'FormIzbiraCenika.pas' {frmIzbiraCenika},
  FormTP_Stor in 'FormTP_Stor.pas' {frmTP_Stor},
  FormSQL in '..\lib\FormSQL.pas',
  FormPrazna in '..\lib\FormPrazna.pas' {frmPrazna},
  FormIzpisSifrantov in '..\lib\FORMIZPISSIFRANTOV.PAS' {frmIzpisSifrantov},
  FormQR_TipProstor in 'FormQR_TipProstor.pas' {QR_TipProstor},
  FormQR_Prostor in 'FormQR_Prostor.pas' {QR_Prostor},
  StrFunc in '..\lib\StrFunc.pas',
  FormCitanjeOsebe in '..\Skupni\FormCitanjeOsebe.pas' {FrmCitanjeOsebe},
  FormQR_StatGosta in 'FormQR_StatGosta.pas' {QR_StatGosta},
  FormCitanjeOsebeAd in '..\Skupni\FormCitanjeOsebeAd.pas' {FrmCitanjeOsebeAd};

{$R *.RES}

begin
  Vizitka := TfrmVizitka.Create(Application);
  Vizitka.Show;
  Vizitka.Update;
  Application.Initialize;
  Application.CreateForm(TdmBazeROS, dmBazeROS);
  Application.CreateForm(TdmSQL, dmSQL);
  Application.CreateForm(TDmZased, DmZased);
  Application.CreateForm(TdmStor_Cenik, dmStor_Cenik);
  Application.CreateForm(TdmTecaji, dmTecaji);
  Application.CreateForm(TdmObracun, dmObracun);
  Application.CreateForm(TfrmZasedenost, frmZasedenost);
  Application.CreateForm(TfrmPogojiProstor, frmPogojiProstor);
  Application.CreateForm(TfrmOdDoDatum, frmOdDoDatum);
  Application.CreateForm(TfrmPogojiPrireditev, frmPogojiPrireditev);
  Application.CreateForm(TQREventProstor, QREventProstor);
  Application.CreateForm(TQR_GostPopust, QR_GostPopust);
  Application.CreateForm(TdmImena, dmImena);
  Application.CreateForm(TdmStoritveOsnova, dmStoritveOsnova);
  Application.CreateForm(TdmJS, dmJS);
  Application.CreateForm(TdmPrevod, dmPrevod);
  Application.CreateForm(TfrmDodajTP_Stor, frmDodajTP_Stor);
  Application.CreateForm(TdmCenikOsnova, dmCenikOsnova);
  Application.CreateForm(TdmCeneOsnova, dmCeneOsnova);
  Application.CreateForm(TdmCenik, dmCenik);
  Application.CreateForm(TdmRecpGlob, dmRecpGlob);
  Application.CreateForm(TdmAIOsnova, dmAIOsnova);
  Application.CreateForm(TdmStoritve, dmStoritve);
  Application.CreateForm(TdmStoritveZaIzbiro, dmStoritveZaIzbiro);
  Application.CreateForm(TfrmStoritveZaIzbiro, frmStoritveZaIzbiro);
  Application.CreateForm(TfrmStoritveOsnova, frmStoritveOsnova);
  Application.CreateForm(TfrmIzbiraCenika, frmIzbiraCenika);
  Application.CreateForm(TfrmTP_Stor, frmTP_Stor);
  Application.CreateForm(TfrmIzpisSifrantov, frmIzpisSifrantov);
  Application.CreateForm(TQR_TipProstor, QR_TipProstor);
  Application.CreateForm(TQR_Prostor, QR_Prostor);
  Application.CreateForm(TFrmCitanjeOsebe, FrmCitanjeOsebe);
  Application.CreateForm(TFrmCitanjeOsebeAd, FrmCitanjeOsebeAd);
  Prevedi_vse_forme(13);
  Vizitka.Hide;
  Vizitka.Free;
  Vizitka := nil;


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
end.
