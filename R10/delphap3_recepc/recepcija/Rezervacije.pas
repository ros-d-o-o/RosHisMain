unit Rezervacije;

interface

{ osnovne metode }
procedure Inicializacija;
procedure InicializacijaHIT;
procedure ObdelajNapotnice;
procedure OdpriNapotnico(St : integer);
procedure HitraRezervacija(Obrat:Integer);
procedure PocasnaRezervacija(Obrat:Integer);
procedure SeznamRezervacij(Obrat:Integer);
procedure SeznamRezervacijDirekt(Obrat,Vrsta,St_id : Integer; storno:boolean);
procedure SeznamRezervacijSV(Obrat:Integer);
procedure SeznamKongresov;
procedure SeznamAkcij;
procedure SeznamSerial;
procedure DirektnaRezervacija(Obrat,Tip:Integer;Datum1,Datum2:TDateTime);
procedure DirektnaRezervacijaHitra(Obrat,Tip:Integer;Datum1,Datum2:TDateTime);
procedure VsebinaRez_Dolocila(R_id,D_id : LongInt);
procedure VsebinaRezervacije(R_id : LongInt);
procedure VsebinaRezervacijeIzPonudbe(R_id : LongInt);
{procedure ObdelajPlahto;}
function  TekociObratF:Integer;

implementation
uses
  Classes,Forms,Variants,SysUtils,
  AppGlob,
  FormRezervacije      {frmRezervacije},
  DialogRezervacije    {dlgRezervacije},
  DataGosti,
  DataAIGosti,
  Globals,
  DataAIOsnovaSeq,
  DataAIOsnovaSeqRCP,
  DataTipiProstorov    {dmTipiProstorov: TDataModule},
//  DataStoritveOsnova   {dmStoritveOsnova: TDataModule},
//  DataStoritve         {dmStoritve: TDataModule},
  DataSobeRezervacije  {dmSobeRezervacije: TDataModule},
  FormIzbiraProstora   {frmIzbiraProstora},
  FormProstoriRez      {frmProstoriRez},
  DataStoritveRezervacije {dmStoritveRezervacije: TDataModule},
//  DataGlaveRezervacijOsnova {dmGlaveRezervacijOsnova: TDataModule},
//  DataGlaveRezervacij  {dmGlaveRezervacij: TDataModule},
  DataRezervacije      {dmGlaveRezervacij: TDataModule},
  DataProstori         {dmProstori: TDataModule},
  DataPlacilaRez       {dmPlacilaRez: TDataModule},
  FormPlacilaRez        {frmPlacilaRez},
  DialogSobeRezervacije {dlgSobeRezervacije},
  FrmPartnerOracle     {FrmPartnerSQL},
  BazeROS              {dmBazeROS: TDataModule},
  DataValutaIzbira     {dmValutaIzbira: TDataModule},
//  DataAICeniki         {dmAICeniki: TDataModule},
  DataAIRezervacije    {dmAIRezervacije: TDataModule},
  DataAIPogodbe        {dmAIPogodbe: TDataModule},
  FormCitanjeOsebe     {FrmCitanjeOsebe},
  FormSpremeniGeslo    {frmSpremeniGeslo},
  RecpWord,
  DataDolocilaOsnova   {dmDolocilaOsnova: TDataModule},
  DataDolocila         {dmDolocila: TDataModule},
  DialogDolocila       {dlgDolocila},
//  FormStoritveOsnova   {frmStoritveOsnova},
//  DialogStoritveOsnova {dlgStoritveOsnova},
  DataImena            {dmImena: TDataModule},
//  DataStoritveZaIzbiro {dmStoritveZaIzbiro: TDataModule},
//  DataNaziviOsnova     {dmNaziviOsnova: TDataModule},
  RecpGlob             {dmRecpGlob: TDataModule},
//  FormStoritveZaIzbiro {frmStoritveZaIzbiro},
  DataTecaji,
  FormHitraStoritev    {frmHitraStoritev},
  FormIzbiraDokumenta  {frmIzbiraDokumenta},
  DataSQL              {dmSQL: TDataModule},
//  DialogKriterijRezervacije  {dlgKriterijRezervacije},
  DataGostiIzbira  {dmGostiIzbira: TDataModule},
  DialogGosti  {dlgGosti},
  UnitListeREC,
  Global_params,
  DataKronologija, {dmKronologija: TDataModule}
  DataStor_Cenik,   {dmStor_Cenik: TDataModule}
  FormPogodbeniCenik,
  DataPogodbe,
  DataPartner,      {dmPartner: TDataModule}
//  DialogPogodba,
//  {$IFDEF REC_PRODAJA} DialogPogodba, {$ENDIF}
  DialogPogodba_rec,
  FormDodajPartner,  {frmDodajPartner}

  {DataPlahtaOsnova,    {dmPlahtaOsnova: TDataModule}
  {DataPlahta,          {dmPlahta: TDataModule}
  {DataObdelavaPlahte,  {dmObdelavaPlahte: TDataModule}
  {FormZaPrikaz,        {frmZaPrikaz}
  {FormPogoji,          {frmPogoji}
  {FormPlahta,          {frmPlahta}
  FormPogPopust,        {frmPogPopust}
  FormIzpisRezervacij,  {frmIzpisRezervacij}
  DataAutoincBlokirane,
  DataBlokirane,
  FormTerminiZdravnik,
//  DialogRezervacijeNovo,
  DataNapotnice,
  FormNapotnice,
  FormDodajNapotnico,
  DataAINapotnice,
  FormIzpisNapotnic,
  {FormAvansiTRR,}
  FormRoomingRez,
  {FormListaRezAvans,}
  DataAI_Rac,
  DataPrevod,
  DataDrzaveSkupni,
  DataOsebniDokumenti;

var
  InicializacijaIzvedena : Boolean = False;

procedure Inicializacija;

  procedure CreateForm(FormClass: TComponentClass; var Reference);
  begin
    if not Assigned(TComponent(Reference)) then
      Application.CreateForm(FormClass, Reference);
  end;

begin
  if not Assigned(dmBazeROS) then
    CreateForm(TdmBazeROS, dmBazeROS);
  CreateForm(TdmPrevod, dmPrevod);
  CreateForm(TdmSQL, dmSQL);
  CreateForm(TdmRecpGlob, dmRecpGlob);
  CreateForm(TdmAIRezervacije, dmAIRezervacije);
  CreateForm(TdmGostiIzbira, dmGostiIzbira);
  CreateForm(TdmImena, dmImena);

//  CreateForm(TdmStoritveOsnova, dmStoritveOsnova);
//  CreateForm(TdmStoritve, dmStoritve);
//  CreateForm(TdmStoritveZaIzbiro, dmStoritveZaIzbiro);
//  CreateForm(TdmNaziviOsnova, dmNaziviOsnova);
//  CreateForm(TfrmStoritveZaIzbiro, frmStoritveZaIzbiro);
//  CreateForm(TfrmStoritveOsnova, frmStoritveOsnova);
  CreateForm(TdmTecaji, dmTecaji);
  CreateForm(TdmTipiProstorov, dmTipiProstorov);
  CreateForm(TFrmCitanjeOsebe, FrmCitanjeOsebe);
  CreateForm(TdmProstori, dmProstori);
  CreateForm(TdmStoritveRezervacije, dmStoritveRezervacije);
  CreateForm(TdmGosti, dmGosti);
  CreateForm(TdmAIGosti, dmAIGosti);
  CreateForm(TdmAIOsnovaSeq, dmAIOsnovaSeq);
  CreateForm(TdmAIOsnovaSeqRCP, dmAIOsnovaSeqRCP);
  CreateForm(TdmKronologija, dmKronologija);
  CreateForm(TdmValutaIzbira, dmValutaIzbira);
  CreateForm(TfrmPogPopust, frmPogPopust);
  CreateForm(TdmDolocilaOsnova, dmDolocilaOsnova);
  CreateForm(TdmDolocila, dmDolocila);
  CreateForm(TdlgDolocila, dlgDolocila);
//  CreateForm(TdmGlaveRezervacijOsnova, dmGlaveRezervacijOsnova);
//  CreateForm(TdmGlaveRezervacij, dmGlaveRezervacij);
  CreateForm(TdmGlaveRezervacij, dmGlaveRezervacij);
  CreateForm(TdmSobeRezervacije, dmSobeRezervacije);
  CreateForm(TfrmRezervacije, frmRezervacije);
  CreateForm(TdmDrzaveSkupni, dmDrzaveSkupni);
  CreateForm(TdmOsebniDokumenti, dmOsebniDokumenti);
  CreateForm(TdlgRezervacije, dlgRezervacije);
//  if(RezervacijeNovaForma_prm) then
//    Application.CreateForm(TdlgRezervacijeNovo, dlgRezervacijeNovo);
  CreateForm(TfrmIzbiraProstora, frmIzbiraProstora);
  CreateForm(TfrmProstoriRez, frmProstoriRez);
  CreateForm(TdmPlacilaRez, dmPlacilaRez);
  CreateForm(TfrmPlacilaRez, frmPlacilaRez);
  CreateForm(TdlgSobeRezervacije, dlgSobeRezervacije);
  CreateForm(TfrmHitraStoritev, frmHitraStoritev);
//  CreateForm(TfrmIzbiraDokumenta, frmIzbiraDokumenta);
//  CreateForm(TdlgKriterijRezervacije, dlgKriterijRezervacije);
  CreateForm(TdlgGosti, dlgGosti);
  CreateForm(TdmStor_Cenik, dmStor_Cenik);
  CreateForm(TfrmPogodbeniCenik, frmPogodbeniCenik);
  CreateForm(TdmPogodbe, dmPogodbe);
  CreateForm(TdlgPogodba, dlgPogodba);
  CreateForm(TdmPartner, dmPartner);

//  CreateForm(TdmPlahtaOsnova, dmPlahtaOsnova);
//  CreateForm(TdmPlahta, dmPlahta);
//  CreateForm(TdmObdelavaPlahte, dmObdelavaPlahte);
//  CreateForm(TfrmZaPrikaz, frmZaPrikaz);
//  CreateForm(TfrmPogoji, frmPogoji);
//  CreateForm(TfrmPlahta, frmPlahta);
  CreateForm(TdmAIBlokirane, dmAIBlokirane);
  CreateForm(TdmBlokirane, dmBlokirane);
  CreateForm(TfrmTerminiZdravnik, frmTerminiZdravnik);

  CreateForm(TdmNapotnice, dmNapotnice);
  CreateForm(TfrmNapotnice, frmNapotnice);
  CreateForm(TfrmDodajNapotnico, frmDodajNapotnico);
  CreateForm(TdmAINapotnice, dmAINapotnice);
  CreateForm(TdmAI_Rac, dmAI_Rac);


  InicializacijaIzvedena := True;
end;

procedure InicializacijaHIT;

  procedure CreateForm(FormClass: TComponentClass; var Reference);
  begin
    if not Assigned(TComponent(Reference)) then
      Application.CreateForm(FormClass, Reference);
  end;

begin
  if not Assigned(dmBazeROS) then
    CreateForm(TdmBazeROS, dmBazeROS);
  CreateForm(TdmSQL, dmSQL);
  CreateForm(TdmRecpGlob, dmRecpGlob);
  CreateForm(TdmAIRezervacije, dmAIRezervacije);
  CreateForm(TdmGostiIzbira, dmGostiIzbira);
  CreateForm(TdmImena, dmImena);

  CreateForm(TdmTipiProstorov, dmTipiProstorov);
  CreateForm(TFrmCitanjeOsebe, FrmCitanjeOsebe);
  CreateForm(TdmProstori, dmProstori);
//    CreateForm(TdmStoritveRezervacije, dmStoritveRezervacije);
  CreateForm(TdmGosti, dmGosti);
  CreateForm(TdmKronologija, dmKronologija);
  CreateForm(TdmValutaIzbira, dmValutaIzbira);
//    CreateForm(TfrmPogPopust, frmPogPopust);
//    CreateForm(TdmDolocilaOsnova, dmDolocilaOsnova);
//    CreateForm(TdmDolocila, dmDolocila);
//    CreateForm(TdlgDolocila, dlgDolocila);
//    CreateForm(TdmGlaveRezervacijOsnova, dmGlaveRezervacijOsnova);
//    CreateForm(TdmGlaveRezervacij, dmGlaveRezervacij);
//    CreateForm(TdmSobeRezervacije, dmSobeRezervacije);
//    CreateForm(TfrmRezervacije, frmRezervacije);
//    CreateForm(TdlgRezervacije, dlgRezervacije);
//    CreateForm(TfrmIzbiraProstora, frmIzbiraProstora);
//    CreateForm(TdlgSobeRezervacije, dlgSobeRezervacije);
//    CreateForm(TfrmHitraStoritev, frmHitraStoritev);
//    CreateForm(TdlgKriterijRezervacije, dlgKriterijRezervacije);
  CreateForm(TdlgGosti, dlgGosti);
  CreateForm(TdmStor_Cenik, dmStor_Cenik);
//    CreateForm(TfrmPogodbeniCenik, frmPogodbeniCenik);
//    CreateForm(TdmPogodbe, dmPogodbe);
  CreateForm(TdmPartner, dmPartner);

//    CreateForm(TdmPlahtaOsnova, dmPlahtaOsnova);
//    CreateForm(TdmPlahta, dmPlahta);
//    CreateForm(TdmObdelavaPlahte, dmObdelavaPlahte);
//    CreateForm(TfrmZaPrikaz, frmZaPrikaz);
//    CreateForm(TfrmPogoji, frmPogoji);
//    CreateForm(TfrmPlahta, frmPlahta);
  CreateForm(TdmAIBlokirane, dmAIBlokirane);
  CreateForm(TdmBlokirane, dmBlokirane);

//    CreateForm(TdmNapotnice, dmNapotnice);
//    CreateForm(TfrmNapotnice, frmNapotnice);
//    CreateForm(TfrmDodajNapotnico, frmDodajNapotnico);
//    CreateForm(TdmAINapotnice, dmAINapotnice);
end;

{procedure InicializacijaPlahta;

  procedure CreateForm(FormClass: TComponentClass; var Reference);
  begin
    if not Assigned(TComponent(Reference)) then
      Application.CreateForm(FormClass, Reference);
  end;

begin
  CreateForm(TdmPlahtaOsnova, dmPlahtaOsnova);
  CreateForm(TdmPlahta, dmPlahta);
  CreateForm(TdmObdelavaPlahte, dmObdelavaPlahte);
  CreateForm(TfrmZaPrikaz, frmZaPrikaz);
  CreateForm(TfrmPogoji, frmPogoji);
  CreateForm(TfrmPlahta, frmPlahta);
end;}

procedure ObdelajNapotnice;
begin
  Inicializacija;
  frmNapotnice.Prikaz;
end;

procedure OdpriNapotnico(St : integer);
begin
  Inicializacija;
  frmNapotnice.VpogledNapotnico(St);
end;


procedure HitraRezervacija(Obrat:Integer);
var
  ok : boolean;
begin
  if not AppGlob.PrivilegijGlob_S_krka_OK then
    Exit;

  Inicializacija;
  with dmGlaveRezervacij do
    begin
      IzPogodbe := False;
      IzNapotnice := false;
      TekociObrat := Obrat;
      TekociStatus := '';
    end;

  if BlokadaHitraRez_prm then
//    if(RezervacijeNovaForma_prm)
//      then ok := dlgRezervacijeNovo.Dodajanje
//      else
      ok := dlgRezervacije.Dodajanje
  else
    ok := dlgDolocila.HitraRezervacija;

  if ok then begin
    if not UporabiSQL then
      dmGlaveRezervacij.tblGlaveRezervacij.Refresh
    else
      dmGlaveRezervacij.RefreshSQLDol;
  end;

  JeIzPlahte := false;
  RecpGlob.JeIzRCG := false;
end;

procedure PocasnaRezervacija(Obrat:Integer);
begin
  if not AppGlob.PrivilegijGlob_S_krka_OK then
    Exit;

  Inicializacija;
  with dmGlaveRezervacij do
    begin
      IzPogodbe := False;
      IzNapotnice := false;
      TekociObrat := Obrat;
      TekociStatus := '';
    end;

//  if(RezervacijeNovaForma_prm) then
//  begin
//    if dlgRezervacijeNovo.Dodajanje then
//      if not UporabiSQL then
//        dmGlaveRezervacij.tblGlaveRezervacij.Refresh
//      else
//        dmGlaveRezervacij.RefreshSQL
//  end
//  else
//  begin
    if dlgRezervacije.Dodajanje then
      if not UporabiSQL then
        dmGlaveRezervacij.tblGlaveRezervacij.Refresh
      else
        dmGlaveRezervacij.RefreshSQL;
//  end;

  JeIzPlahte := false;
  RecpGlob.JeIzRCG := false;
end;

procedure SeznamRezervacij(Obrat:Integer);
begin
  Inicializacija;
  dmGlaveRezervacij.IzNapotnice := false;
  dmGlaveRezervacij.UpostevajOpcijo := False;
  dmGlaveRezervacij.TekociStatus := '';
  frmRezervacije.VnosRezervacij(Obrat,True,True,2); // marjan default datum
  frmRezervacije.ShowModal;
end;

procedure SeznamRezervacijDirekt(Obrat,Vrsta,St_id : Integer; storno:boolean);
begin
  Inicializacija;
  dmGlaveRezervacij.IzNapotnice := false;
  dmGlaveRezervacij.UpostevajOpcijo := False;
  dmGlaveRezervacij.TekociStatus := '';

  frmRezervacije.VnosRezervacij(Obrat,True,True,Vrsta); // marjan default datum

  frmRezervacije.edRezervacijaOd.Text := IntToStr(St_id);
  frmRezervacije.edRezervacijaDo.Text := IntToStr(0);
  frmRezervacije.cbVsiObrati.Checked := true;

  if storno then begin
    frmRezervacije.cbStorno.Checked := true;
    frmRezervacije.Storno := true;
  end;


  frmRezervacije.Vrsta := Vrsta;
  frmRezervacije.btnF4Click(frmRezervacije);
  frmRezervacije.grdEnter(frmRezervacije);

//  frmRezervacije.UpostevajVrsto;
  frmRezervacije.ShowModal;
end;

procedure SeznamRezervacijSV(Obrat:Integer);
begin
  Inicializacija;
  dmGlaveRezervacij.IzNapotnice := false;
  dmGlaveRezervacij.UpostevajOpcijo := False;
  dmGlaveRezervacij.TekociStatus := '';
  frmRezervacije.VnosRezervacij(Obrat,True,True,2); // marjan default datum
  frmRezervacije.Show;
end;

procedure SeznamKongresov;
begin
  Inicializacija;
  JeProdaja := false;
  frmPogodbeniCenik.PrikazKongresov;
//  frmPogodbeniCenik.Show;
end;

procedure SeznamAkcij;
begin
  Inicializacija;
  JeProdaja := false;
  frmPogodbeniCenik.PrikazAkcij;
end;

procedure SeznamSerial;
begin
  Inicializacija;
  JeProdaja := false;
  frmPogodbeniCenik.PrikazSerial;
end;

procedure DirektnaRezervacija(Obrat,Tip:Integer;Datum1,Datum2:TDateTime);
begin
  if not AppGlob.PrivilegijGlob_S_krka_OK then
    Exit;

  Inicializacija;
  with dmGlaveRezervacij do
    begin
      IzPogodbe := False;
      IzNapotnice := false;
      TekociObrat := Obrat;
      TekociStatus := '';
    end;
  with dmDolocila do begin
    JeDirekt := true;
    DatumZac_direkt := Datum1;
    DatumKon_direkt := Datum2;
    TipProstor_direkt := Tip;
  end;

//  if(RezervacijeNovaForma_prm) then
//  begin
//    if dlgRezervacijeNovo.Dodajanje then
//    if not UporabiSQL then
//      dmGlaveRezervacij.tblGlaveRezervacij.Refresh
//    else
//      dmGlaveRezervacij.RefreshSQL;
//  end
//  else
//  begin
    if dlgRezervacije.Dodajanje then
      if not UporabiSQL then
        dmGlaveRezervacij.tblGlaveRezervacij.Refresh
      else
        dmGlaveRezervacij.RefreshSQL;
//  end;

  with dmDolocila do
    JeDirekt := false;

  JeIzPlahte := false;
  RecpGlob.JeIzRCG := false;
end;

procedure DirektnaRezervacijaHitra(Obrat,Tip:Integer;Datum1,Datum2:TDateTime);
var
  ok : boolean;
begin
  if not AppGlob.PrivilegijGlob_S_krka_OK then
    Exit;

  Inicializacija;
  with dmGlaveRezervacij do
    begin
      IzPogodbe := False;
      IzNapotnice := false;
      TekociObrat := Obrat;
      TekociStatus := '';
    end;
  with dmDolocila do begin
    JeDirekt := true;
    DatumZac_direkt := Datum1;
    DatumKon_direkt := Datum2;
    TipProstor_direkt := Tip;
  end;

  if BlokadaHitraRez_prm then
//    if(RezervacijeNovaForma_prm)
//    then ok := dlgRezervacijeNovo.Dodajanje
//    else
    ok := dlgRezervacije.Dodajanje
  else
    ok := dlgDolocila.HitraRezervacija;

  if ok then begin
    if not UporabiSQL then
      dmGlaveRezervacij.tblGlaveRezervacij.Refresh
    else
      dmGlaveRezervacij.RefreshSQLDol;
  end;

  with dmDolocila do
    JeDirekt := false;

  JeIzPlahte := false;
  RecpGlob.JeIzRCG := false;
end;

procedure VsebinaRez_Dolocila(R_id,D_id : LongInt);
var
  OK : boolean;
begin
//  if AppGlob.PrivilegijGlob_S_OK OR (Recepcija_prm='KRKA_ZDR') then begin
    Inicializacija;
    with dmGlaveRezervacij,dmDolocila do begin
      AktivnaRezerv := R_id;
      tblGlaveRezervacij.Close;
      tblGlaveRezervacij.Open;
      tblDolocila.Refresh;
      if tblGlaveRezervacijREZERVACIJA_ID.AsInteger=R_id then begin
        {tblDolocila.Filtered := true;}
//        tblDolocila.CancelRange;
        {tblDolocila.Refresh;}
// Igor 01.10.2013 >>
        OK := tblDolocila.Locate('REZERVACIJA_ID;DOLOCILO_ID',VarArrayOf([R_id,D_id]),[]);

        if not OK then begin
          tblDolocila.Filtered := false;
          OK := tblDolocila.Locate('REZERVACIJA_ID;DOLOCILO_ID',VarArrayOf([R_id,D_id]),[]);
        end;

        if OK then begin
          if dmDolocila.DolociloJeStornirano OR (not AppGlob.PrivilegijGlob_S_OK) OR (not dmGlaveRezervacij.Privilegij_LastnikRez) then
// Igor 01.10.2013 <<
            dlgDolocila.Vpogled
          else
            dlgDolocila.Spreminjanje;

        end;
      end;
    end;
//  end;
end;

procedure VsebinaRezervacije(R_id : LongInt);
begin
//  if AppGlob.PrivilegijGlob_S_OK OR (Recepcija_prm='KRKA_ZDR') OR (Recepcija_prm='BLED_GHT') then begin
    Inicializacija;
    with dmGlaveRezervacij,dmDolocila do begin
      tblGlaveRezervacij.Close;
      AktivnaRezerv := R_id;
      tblGlaveRezervacij.Open;
      tblDolocila.Refresh;
      if tblGlaveRezervacijREZERVACIJA_ID.AsInteger=R_id then begin
        {tblDolocila.CancelRange;}
// Igor 01.10.2013 >>
        tblDolocila.Filtered := true;
        if dmDolocila.VsaDolociloSoStornirana(R_id) then
          tblDolocila.Filtered := false;
// Igor 01.10.2013 <<

//        if(RezervacijeNovaForma_prm)
//        then dlgRezervacijeNovo.Spreminjanje
//        else
        dlgRezervacije.Spreminjanje;

      end;
    end;
//  end;
end;

procedure VsebinaRezervacijeIzPonudbe(R_id : LongInt);
begin
//  if AppGlob.PrivilegijGlob_S_OK OR (Recepcija_prm='KRKA_ZDR') then begin
    Inicializacija;
    with dmGlaveRezervacij,dmDolocila do begin

      IzPogodbe := False;
      IzNapotnice := false;

      AktivnaRezerv := R_id;
      tblGlaveRezervacij.Close;
      tblGlaveRezervacij.Open;
      tblDolocila.Refresh;
      if tblGlaveRezervacijREZERVACIJA_ID.AsInteger=R_id then begin
        {tblDolocila.CancelRange;}
// Igor 01.10.2013 >>
        tblDolocila.Filtered := true;
        if dmDolocila.VsaDolociloSoStornirana(R_id) then
          tblDolocila.Filtered := false;
// Igor 01.10.2013 <<

//        if(RezervacijeNovaForma_prm)
//        then dlgRezervacijeNovo.SpreminjanjeIzPonudbe
//        else
        dlgRezervacije.SpreminjanjeIzPonudbe;

      end;
    end;
//  end;
end;


{procedure ObdelajPlahto;
begin
  Inicializacija;
  InicializacijaPlahta;
  with frmPogoji,dmObdelavaPlahte do
    if Izbira then
      if dmPlahtaOsnova.OdpriTabelo then begin
        ObdelajPodatkeZaPlahto(1,Obrat,DatumOd,DatumDo,0);
        frmPlahta.show;
        dmPlahtaOsnova.ZapriTabelo;
      end;
end;}

function  TekociObratF:Integer;
begin
  Result := RecpGlob.TekociObrat;
end;

end.


