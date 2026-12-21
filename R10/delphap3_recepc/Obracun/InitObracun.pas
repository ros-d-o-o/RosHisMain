unit InitObracun;

interface

procedure Inicializacija;
procedure ZazeniObracun;

implementation
uses
  Classes,
  Forms,
  FormObracun,
  DataObracun,
  FormIzbiraOdDoDatuma,
  FormIzpisObracuna,
  FormIzpisIztrzka,
  FormIztrzekReceptor,
  FormIztrzek,
  FormQR_IztrReceptor,
  FormIzbiraDatuma,
  FormQR_IztrzekReceptorjev,
  FormQR_ZbirnikRac,
  OdjavaGlob,
  DataSQL,
  DataRec_init,
  DataProstori,
  DataStor_Cenik,
  BazeROS,
  DataTecaji,
  FormQR_PlacaneStor,
  FormDelamPozor,
  Global_params;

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
  CreateForm(TfrmObracun, frmObracun);
  CreateForm(TfrmDatumObr, frmDatumObr);
  CreateForm(TfrmOdDoDatum, frmOdDoDatum);
  CreateForm(TfrmDelamPozor, frmDelamPozor);
end;

procedure ZazeniObracun;
begin
  frmObracun.ShowModal;
end;

end.
