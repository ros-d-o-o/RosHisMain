unit InitRec_liste;

interface

procedure Inicializacija;
procedure ZazeniRec_liste;

implementation
uses
  Classes,
  Forms,
  DataListe,
  FormOdhodi,
  FormQR_Odhodi,
  FormUNZ,
  FormQR_ListaUNZ,
  FormSobarice,
  FormKuhinja,
  FormQR_Kuhinja,
  FormListaRezerv,
  FormQR_ListaRezerv,
  FormQR_Sobarice,
  FormGostiABC,
  FormQR_GostiABC,
  FormZasedTipi,
  FormQR_ZasedTipi,
  FormProsteSobe,
  FormQR_ProsteSobe,
  FormKnjigaGostov,
  FormQR_SeznamSob,
  FormQR_Kuhinja_obr,
  FormOdhodiSaldo,
  FormAktivneRezervacije,
  FormQR_aktivneRezrevacije,
  OdjavaGlob,
  Global_params,
  DataRec_init,
  DataStor_Cenik,
  DataSQL,
  FormRecListe,
  BazeROS,
  FormListaStoritve,
  FormQR_PregledSob,
  FormQR_KnjigaGostov,
  DataTecaji,
  FormQR_OdhodiSaldo,
  FormOdhodiRezervacije,
  FormQR_OdhodiRezervacije,
  FormQR_ListaStoritve,
  FormListaPrispeli,
  FormQR_ListaPrispeli,
  FormStatusiGostov,
  FormQR_StatusiGostov,
  UnitListeREC;


procedure Inicializacija;

  procedure CreateForm(FormClass: TComponentClass; var Reference);
  begin
    if not Assigned(TComponent(Reference)) then
      Application.CreateForm(FormClass, Reference);
  end;

begin
  CreateForm(TdmBazeROS, dmBazeROS);
  CreateForm(TdmSQL, dmSQL);
  CreateForm(TdmRec_init, dmRec_init);
  CreateForm(TdmStor_Cenik, dmStor_Cenik);
  CreateForm(TdmListe, dmListe);
  CreateForm(TdmTecaji, dmTecaji);
  CreateForm(TfrmRecListe, frmRecListe);
end;

procedure ZazeniRec_liste;
begin
  frmRecListe.ShowModal;
end;


end.
