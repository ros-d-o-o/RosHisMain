unit InitStatistika;

interface

procedure Inicializacija;
procedure ZazeniStatistiko;

implementation
uses
  Classes,
  Forms,
  DataObracun,
  FormIzbiraOdDoDatuma,
  FormIzpisObracuna,
  FormIzpisIztrzka,
  FormIztrzekReceptor,
  FormStatistika,
  FormIztrzek,
  FormQR_Statistika,
  FormQR_IztrReceptor,
  FormIzbiraDatuma,
  FormQR_PeriodObrac,
  FormAvansi,
  FormStanjeGostov,
  FormQR_StanjeGostov,
  FormNeplacStor,
  FormQR_Statist_SURS,
  FormKronolog,
  FormZasedenost_noci,
  FormQR_Zasedenost_noci,
  FormZasedenost_sobe,
  FormQR_Zasedenost_sobe,
  FormQR_Avansi,
  FormQR_IztrzekReceptorjev,
  FormQR_ZbirnikRac,
  OdjavaGlob,
  DataSQL,
  DataRec_init,
  DataProstori,
  DataStor_Cenik,
  FormStatistikaMain,
  BazeROS,
  FormQR_FinPromet,
  FormAnaliticniRacuni,
  FormQR_AnaliticniRacuni,
  DataTecaji,
  FormQR_ZbirKred,
  FormStat_gosti,
  FormQR_Stat_Gosti,
  FormStat_rezerv,
  FormStat_ProstoriStoritve,
  FormProm_kreditor,
  FormQR_Prom_kreditor,
  UnitListeREC,
  FormQR_AnalitPlacaneStor,
  FormRezerv_kreditor,
  FormPrijave_Rezerv,
  FormStat_tipi_gostov,
  FormPromet_tipi_gostov,
  FormQR_PlacaneStor,
  FormQR_Stat_tipi_gostov,
  FormNocitve_tukaj,
  FormQR_Nocitve_tukaj,
  FormQR_RacuniMirovanje,
  FormQR_ZbirnikRacZZZS,
  FormNocitve_tukaj_TG_TP,
  FormQR_Statist_SURS_obrati,
  FormQR_Racuni_DZ,
  FormPlacAnalizaSob,
  FormQR_AnalizaPlacSob,
  FormPromet_TG_TP,
  FormQR_Promet_TG_TP,
  FormDelamPozor;

procedure Inicializacija;

  procedure CreateForm(FormClass: TComponentClass; var Reference);
  begin
    if not Assigned(TComponent(Reference)) then
      Application.CreateForm(FormClass, Reference);
  end;

begin
  CreateForm(TdmBazeROS, dmBazeROS);
  CreateForm(TdmRec_init, dmRec_init);
  CreateForm(TdmSQL, dmSQL);
  CreateForm(TdmProstori, dmProstori);
  CreateForm(TdmStor_Cenik, dmStor_Cenik);
  CreateForm(TdmObracun, dmObracun);
  CreateForm(TdmTecaji, dmTecaji);
  CreateForm(TfrmStatistikaMain, frmStatistikaMain);
  CreateForm(TfrmDatumObr, frmDatumObr);
  CreateForm(TfrmOdDoDatum, frmOdDoDatum);
  CreateForm(TfrmDelamPozor, frmDelamPozor);
end;

procedure ZazeniStatistiko;
begin
  frmStatistikaMain.ShowModal;
end;

end.
