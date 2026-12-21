unit DataRezervacije;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, Db, Wwdatsrc, Wwquery, FireDAC.Stan.Intf, FireDAC.Stan.Option, 
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, 
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, 
  FireDAC.Comp.Client;

const
  CrkeStatusa : string = 'NPAIUOZ';   { crke statusa rezervacij }

type
  TdmGlaveRezervacij = class(TDataModule)
    tblGlaveRezervacij: TFDQuery;
    tblGlaveRezervacijREZERVACIJA_ID: TFloatField;
    tblGlaveRezervacijOBRAT_ID: TFloatField;
    tblGlaveRezervacijSTATUS: TStringField;
    tblGlaveRezervacijDAT_REZERVACIJA: TDateTimeField;
    tblGlaveRezervacijDAT_OPCIJA: TDateTimeField;
    tblGlaveRezervacijPARTNER_ID: TFloatField;
    tblGlaveRezervacijPOGODBA_ID: TFloatField;
    tblGlaveRezervacijNAZIV_OSEBA: TStringField;
    tblGlaveRezervacijNAS_ULICA: TStringField;
    tblGlaveRezervacijPOSTA_ID: TStringField;
    tblGlaveRezervacijNAS_POSTA: TStringField;
    tblGlaveRezervacijSPOL: TStringField;
    tblGlaveRezervacijOSEBA_ID: TFloatField;
    tblGlaveRezervacijOPOMBA: TMemoField;
    tblGlaveRezervacijNAC_OBRAC_PRO: TStringField;
    tblGlaveRezervacijZNE_PROVIZIJA1: TFloatField;
    tblGlaveRezervacijZNE_PROVIZIJA2: TFloatField;
    tblGlaveRezervacijDATUM_UPDATE: TDateTimeField;
    tblGlaveRezervacijTEL: TStringField;
    tblGlaveRezervacijFAX: TStringField;
    tblGlaveRezervacijEMAIL: TStringField;
    tblGlaveRezervacijZZZS_ZDRAV: TStringField;
    tblGlaveRezervacijSTAT_ZDRAV: TStringField;
    tblGlaveRezervacijOPIS_ZDRAV: TStringField;
    tblGlaveRezervacijPARTICIPAC: TStringField;
    tblGlaveRezervacijSTEVILO_DNI: TStringField;
    tblGlaveRezervacijDEL_FAKT_1: TStringField;
    tblGlaveRezervacijDEL_FAKT_2: TStringField;
    tblGlaveRezervacijDEL_FAKT_3: TStringField;
    tblGlaveRezervacijKONC_FAKT: TStringField;
    tblGlaveRezervacijDRZAVA_ID: TFloatField;
    tblGlaveRezervacijDOKUMENT: TStringField;
    tblGlaveRezervacijPLACILO_ID: TFloatField;
    tblGlaveRezervacijNAS_ZNAK: TStringField;
    tblGlaveRezervacijPROC_AVANS: TFloatField;
    tblGlaveRezervacijDAVCNASTEVILKA: TStringField;
    tblGlaveRezervacijDAT_ZDRAVNIK: TDateTimeField;
    tblGlaveRezervacijNOSILEC_ID: TFloatField;
    tblGlaveRezervacijZNES_AVANS: TFloatField;
    tblGlaveRezervacijNAR_PARTNER_ID: TFloatField;
    tblGlaveRezervacijBARVA: TFloatField;
    dsGlaveRezervacij: TwwDataSource;
    sqlGlaveRezervacij: TFDQuery;
    sqlGlaveRezervacijREZERVACIJA_ID: TFloatField;
    sqlGlaveRezervacijDOLOCILO_ID: TFloatField;
    sqlGlaveRezervacijStat_Rez: TStringField;
    sqlGlaveRezervacijSTATUS: TStringField;
    sqlGlaveRezervacijDAT_REZERVACIJA: TDateTimeField;
    sqlGlaveRezervacijDAT_OPCIJA: TDateTimeField;
    sqlGlaveRezervacijDATUM_ZAC: TDateTimeField;
    sqlGlaveRezervacijDATUM_KON: TDateTimeField;
    sqlGlaveRezervacijNAZIV_OSEBA: TStringField;
    sqlGlaveRezervacijPARTNER_ID: TFloatField;
    sqlGlaveRezervacijNAZIV: TStringField;
    sqlGlaveRezervacijObrat: TStringField;
    sqlGlaveRezervacijTIP_PROSTORA: TFloatField;
    sqlGlaveRezervacijNAZIVTIPA: TStringField;
    sqlGlaveRezervacijKOLIKO_SOB: TFloatField;
    sqlGlaveRezervacijKOLIKO_OSEB: TFloatField;
    sqlGlaveRezervacijKOLIKO_OTROK: TFloatField;
    sqlGlaveRezervacijSteviloOseb: TStringField;
    sqlGlaveRezervacijFizicnaSoba: TIntegerField;
    sqlGlaveRezervacijPOGODBA_ID: TFloatField;
    sqlGlaveRezervacijOpisPogodbe: TStringField;
    sqlGlaveRezervacijPlacnik: TStringField;
    sqlGlaveRezervacijZadnjasprememba: TStringField;
    sqlGlaveRezervacijDATUM_UPDATE: TDateTimeField;
    sqlGlaveRezervacijPrviVpis: TStringField;
    sqlGlaveRezervacijNosilecPogodbe: TStringField;
    sqlGlaveRezervacijOPOMBA: TStringField;
    sqlGlaveRezervacijNAZIV_TG: TStringField;
    sqlGlaveRezervacijTIP_OBROK_P: TStringField;
    sqlGlaveRezervacijTIP_OBROK_O: TStringField;
    sqlGlaveRezervacijPostrezba: TStringField;
    sqlGlaveRezervacijTIP_GOST_ID: TFloatField;
    sqlGlaveRezervacijTIP_PROGRAM_ID: TFloatField;
    sqlGlaveRezervacijNAS_ZNAK: TStringField;
    sqlGlaveRezervacijOSEBA_ID_R: TFloatField;
    sqlGlaveRezervacijZnesekAk: TFloatField;
    sqlGlaveRezervacijRacunAk: TStringField;
    sqlGlaveRezervacijDatumAk: TDateField;
    sqlGlaveRezervacijNAR_PARTNER_ID: TFloatField;
    sqlGlaveRezervacijOBROKI: TStringField;
    sqlGlaveRezervacijSTATUS_R: TStringField;
    sqlGlaveRezervacijOBRAT_ID: TFloatField;
    sqlGlaveRezervacijOSEBA_ID: TFloatField;
    sqlGlaveRezervacijKORISTI_OSEB: TFloatField;
    sqlGlaveRezervacijNOSILEC_ID: TFloatField;
    dsGlaveRezervacijSQL: TDataSource;
    SaveExcel: TSaveDialog;
    sqlGlaveRezervacijKOLIKO_OTROK_1: TFloatField;
    sqlGlaveRezervacijPOPUST_PROC_1: TFloatField;
    sqlGlaveRezervacijKOLIKO_OTROK_2: TFloatField;
    sqlGlaveRezervacijPOPUST_PROC_2: TFloatField;
    sqlGlaveRezervacijKOLIKO_OTROK_3: TFloatField;
    sqlGlaveRezervacijPOPUST_PROC_3: TFloatField;
    tblGlaveRezervacijPODATKI: TMemoField;
    sqlRezerv_stor: TFDQuery;
    sqlRezerv_storVRSTA_STORITVE: TFloatField;
    sqlRezerv_storSTORITEV_ID: TFloatField;
    sqlRezerv_storPOGODBA_ID: TFloatField;
    sqlRezerv_storVALUTA_ID: TFloatField;
    sqlRezerv_storCENA: TFloatField;
    sqlRezerv_storCENIK_AI: TFloatField;
    sqlRezerv_storOBLIKA_STORITVE: TFloatField;
    sqlRezerv_storKOLICINA: TFloatField;
    sqlRezerv_storCENA_NA_SOBO: TFloatField;
    sqlRezerv_storCENA_DAN: TFloatField;
    sqlRezerv_pop: TFDQuery;
    sqlRezerv_popREZERVACIJA_ID: TFloatField;
    sqlRezerv_popPOPUST: TFloatField;
    sqlGlaveRezervacijPromet: TFloatField;
    sqlGlaveRezervacijPOGODBA_CEN: TFloatField;
    sqlGlaveRezervacijNaziv_cenika: TStringField;
    sqlGlaveRezervacijGOST_ID: TFloatField;
    sqlGlaveRezervacijJeCRM: TIntegerField;
    sqlGlaveRezervacijCRMstatus: TStringField;
    tblGlaveRezervacijAMBULANTA: TStringField;
    tblGlaveRezervacijTUJA_SIFRA: TStringField;
    sqlGlaveRezervacijIME_GOSTA: TStringField;
    sqlGlaveRezervacijNASLOV: TStringField;
    sqlGlaveRezervacijKRAJ: TStringField;
    tblGlaveRezervacijPOT_DOKUMENT_1: TStringField;
    tblGlaveRezervacijPOT_DOKUMENT_2: TStringField;
    tblGlaveRezervacijPOT_DOKUMENT_3: TStringField;
    OpenDoc: TOpenDialog;
    tblGlaveRezervacijKK_1: TStringField;
    tblGlaveRezervacijKK_2: TStringField;
    tblGlaveRezervacijKK_VELJ: TStringField;
    tblGlaveRezervacijVABILO: TStringField;
    tblGlaveRezervacijJEZIK_SK: TFloatField;
    sqlGlaveRezervacijEMAIL: TStringField;
    sqlGlaveRezervacijVABILO: TStringField;
    sqlGlaveRezervacijDRZAVA: TStringField;
    sqlGlaveRezervacijJEZIKOVNA_SKUPINA: TStringField;
    tblGlaveRezervacijSPOROCILA: TStringField;
    sqlGlaveRezervacijTUJA_SIFRA: TStringField;
    tblGlaveRezervacijSPOROCILA_PREK: TStringField;
    tblGlaveRezervacijAGENT_ID: TFloatField;
    sqlGlaveRezervacijAKONTACIJA: TFloatField;
    tblGlaveRezervacijTEL_GSM: TStringField;
    tblGlaveRezervacijPOT_DOKUMENT_4: TStringField;
    tblGlaveRezervacijPOT_DOKUMENT_5: TStringField;
    tblGlaveRezervacijPOT_DOKUMENT_6: TStringField;
    tblGlaveRezervacijSkrbnik: TStringField;
    tblGlaveRezervacijRELACIJA: TStringField;
    procedure tblGlaveRezervacijNewRecord(DataSet: TDataSet);
    procedure tblGlaveRezervacijBeforeCancel(DataSet: TDataSet);
    procedure tblGlaveRezervacijBeforeDelete(DataSet: TDataSet);
    procedure tblGlaveRezervacijBeforeOpen(DataSet: TDataSet);
    procedure tblGlaveRezervacijBeforeEdit(DataSet: TDataSet);
    procedure tblGlaveRezervacijBeforeInsert(DataSet: TDataSet);
    procedure tblGlaveRezervacijBeforePost(DataSet: TDataSet);
    procedure sqlGlaveRezervacijCalcFields(DataSet: TDataSet);
    procedure tblGlaveRezervacijPARTNER_IDChange(Sender: TField);
    procedure tblGlaveRezervacijPOSTA_IDChange(Sender: TField);
    procedure dmGlaveRezervacijCreate(Sender: TObject);
    procedure tblGlaveRezervacijAfterPost(DataSet: TDataSet);
    procedure tblGlaveRezervacijCalcFields(DataSet: TDataSet);
  private
    { Private declarations }
    FTekociSort  : Integer;
    FTekociObrat : Integer;
    FTekocaPogodba : Integer;
    FIzPogodbe   : Boolean;
    FTekociStatus : string;
    FUpostevajOpcijo : Boolean;
    FDatumOd,FDatumDo : TDateTime;
    FFilter : string;
    FVsi : Boolean;

    FPrejStatus : string;
    FPrejPotrjena : Boolean; { ali je bila rezervacija na zacetku potrjena }
    FPog_id,FPart_id : LongInt;

    procedure SetTekociSort(Value:Integer);
    procedure SetTekociObrat(Value:Integer);
    procedure SetTekocaPogodba(Value:Integer);
    procedure SetIzPogodbe(Value:Boolean);
    procedure SetTekociStatus(Value:string);
    procedure SetUpostevajOpcijo(Value:Boolean);
    procedure SetDatumOd(Value:TDateTime);
    procedure SetDatumDo(Value:TDateTime);
    procedure SetVsi(Value:Boolean);
    procedure PostaviFilter;
    procedure PobrisiFilter;
    procedure PoazurirajPodatkePartnerja;
  public
    { Public declarations }
    RacunajPromet : boolean;
    AktivnaRezerv : integer;

    SifraGosta : double;
    JeNapotnica : boolean;
    IzNapotnice : boolean;
    JeIzPonudbe : boolean;
    JeKongres : boolean;

    procedure PobrisiRezervacijo(Rezervacija:Integer);
    function NiPonudba:Boolean;
    function JePonudba(Stat:string):Boolean;

    function Search(Niz:string):Boolean;
    function SearchSQL(Niz:string;Sort:Integer):Boolean;
    function PreveriPodatke:Boolean;
    function PreveriOsebo : boolean;
    function PreveriNosilca : boolean;
    function PreveriAgenta : boolean;
    function PreveriVabilo : boolean;
    function PreveriPartnerja:Boolean;
    function PreveriPlacnika:Boolean;
    function PreveriDrzavo:Boolean;
    function PreveriSeznam:Boolean;

    procedure RefreshSQL;
    procedure RefreshSQLDol;
    function  SinhronizirajTabelo:Boolean;
    function  SinhronizirajSQL:Boolean;
    function  SinhronizirajSQLDol:Boolean;
    procedure PostaviRangeIzPogodbe;

    function NovaRezervacija:Integer;
    { Kreira novo prazno rezervacijo in vrne njeno sifro }
    function  DolociloJeStorniranoSQL:Boolean;

    function  RezervacijaPotrjena:Boolean;
    procedure DolociKoliko(Koliko:LongInt;var KolikoR,KolikoP:LongInt);

    property TekociSort : Integer read FTekociSort write SetTekociSort;
    property TekociObrat : Integer read FTekociObrat write SetTekociObrat;
    property TekocaPogodba : Integer read FTekocaPogodba write SetTekocaPogodba;
    property IzPogodbe : Boolean read FIzPogodbe write SetIzPogodbe;
    property TekociStatus : string read FTekociStatus write SetTekociStatus;
    property UpostevajOpcijo : Boolean read FUpostevajOpcijo write SetUpostevajOpcijo;
    property DatumOd : TDateTime read FDatumOd write SetDatumOd;
    property DatumDo : TDateTime read FDatumDo write SetDatumDo;
    property Vsi : Boolean read FVsi write SetVsi;
    function PodajImeExcel(IniDir,IniFileName : string; var ImeDat : string) : boolean;
    function PodajImeDoc(Ime : string; var ImeDat : string) : boolean;
    function GostIzSifranta : boolean;
    function Privilegij_LastnikRez : boolean;
    function Privilegij_LastnikRezSQL : boolean;
  end;

var
  dmGlaveRezervacij: TdmGlaveRezervacij;
  UporabiSQL : Boolean = True;

implementation

uses
  DataAIRezervacije, FormPogPopust, DataDolocila, DataPlacilaRez, RecpGlob, 
  Global_params, AppGlob, DataPogodbe, DataSQL, DataKronologija, DialogDolocila, 
  DataPartner, UnitListeREC, UnitPrevod, UnitKonvertSQL, 
  DialogKriterijRezervacije, DataTecaji, DataStor_Cenik;

{$R *.DFM}

procedure TdmGlaveRezervacij.tblGlaveRezervacijNewRecord(DataSet: TDataSet);
begin
  tblGlaveRezervacij['REZERVACIJA_ID'] := dmAIRezervacije.NovaSifra('REZERVACIJA_ID');
  AktivnaRezerv := tblGlaveRezervacij['REZERVACIJA_ID'];
  if (Recepcija_prm = 'TERME_MB') OR (Recepcija_prm = 'KRKA_ZDR') OR (Recepcija_prm = 'HIT') OR
     (Recepcija_prm = 'LARIX') OR (Recepcija_prm = 'OLIMJE') OR (DefStatusRez_prm='P') then
    tblGlaveRezervacij['STATUS'] := 'P'
  else
    tblGlaveRezervacij['STATUS'] := 'N';

  if Recepcija_prm='CATEZ' then
    tblGlaveRezervacij['SPOL'] := ' '
  else
    tblGlaveRezervacij['SPOL'] := 'M';

  if (Recepcija_prm<>'CATEZ') AND (Recepcija_prm<>'BLED_GHT') AND (not DefDrzavaNullRez_prm)then
    tblGlaveRezervacij['DRZAVA_ID'] := DrzavaDomaci_prm;

//  tblGlaveRezervacij['PARTNER_ID'] := 0;
  tblGlaveRezervacij['DAT_REZERVACIJA'] := Date;
  tblGlaveRezervacij['NAC_OBRAC_PRO'] := '0';
  tblGlaveRezervacij['OSEBA_ID'] := AppGlob.Uporabnik;
// Igor 16.10.2013 >>
  if ObvezenProdajnik_prm OR PrikazInspektor_prm OR ObvezenProdajnikRez_prm then
// Igor 16.10.2013 <<
    tblGlaveRezervacij['NOSILEC_ID'] := 0
  else
    tblGlaveRezervacij['NOSILEC_ID'] := tblGlaveRezervacijOSEBA_ID.AsInteger;

  tblGlaveRezervacij['AGENT_ID'] := tblGlaveRezervacijOSEBA_ID.AsInteger;

  if Recepcija_prm = 'CATEZ' then
    tblGlaveRezervacijPROC_AVANS.AsFloat := 20
  else if DefProcentAvansa_prm<>0 then
    tblGlaveRezervacijPROC_AVANS.AsFloat := DefProcentAvansa_prm;


  if FIzPogodbe then begin
    tblGlaveRezervacij['POGODBA_ID'] := TekocaPogodba;
    tblGlaveRezervacij['OBRAT_ID'] := TekociObrat;
    tblGlaveRezervacij['PARTNER_ID'] := dmPogodbe.tblPogodbePOG_PARTNER_ID.AsInteger;
    PoazurirajPodatkePartnerja;
    if (dmPogodbe.tblPogodbeOSEBA_ID.AsInteger<>0) AND (PrometNosilec_pog_prm OR (Recepcija_prm='KRKA_ZDR')) then
      tblGlaveRezervacij['NOSILEC_ID'] := dmPogodbe.tblPogodbeOSEBA_ID.AsInteger;
  end
  else begin
    tblGlaveRezervacij['POGODBA_ID'] := Null;
    tblGlaveRezervacij['OBRAT_ID'] := TekociObrat;
  end;

  if (Recepcija_prm = 'HIT') AND (not dmDolocila.JeDirekt) AND (not JeIzPlahte) AND (dlgKriterijRezervacije.VsiObrati) then
    tblGlaveRezervacij['OBRAT_ID'] := RecpGlob.TekociObratIzINI;

  tblGlaveRezervacij['SPOROCILA'] := 'N';

  FPrejStatus := tblGlaveRezervacijSTATUS.AsString;
  SifraGosta := 0;
end;

procedure TdmGlaveRezervacij.tblGlaveRezervacijBeforeCancel(DataSet: TDataSet);
begin
  if DataSet.State=dsInsert then begin
    dmAIRezervacije.VrniSifro('REZERVACIJA_ID',tblGlaveRezervacij['REZERVACIJA_ID']);
    frmPogPopust.PobrisiPopusteRezervacije(tblGlaveRezervacij['REZERVACIJA_ID']);
  end;
end;

procedure TdmGlaveRezervacij.tblGlaveRezervacijBeforeDelete(DataSet: TDataSet);
begin
  dmAIRezervacije.VrniSifro('REZERVACIJA_ID',tblGlaveRezervacij['REZERVACIJA_ID']);
  dmDolocila.PobrisiDolocilaRezervacije(tblGlaveRezervacij['REZERVACIJA_ID']);
  dmPlacilaRez.PobrisiPlacilaRezervacije(tblGlaveRezervacij['REZERVACIJA_ID']);
  frmPogPopust.PobrisiPopusteRezervacije(tblGlaveRezervacij['REZERVACIJA_ID']);

  if IzNapotnice then begin
    dmsql.Exec('update NAPOTNICA set STATUS='+#39+'0'+#39+
               ' where NAPOTNICA_ID='+IntToStr(tblGlaveRezervacijNAS_ZNAK.AsInteger), 'dbRecepc');
  end;
end;


procedure TdmGlaveRezervacij.dmGlaveRezervacijCreate(Sender: TObject);
begin
//  tblGlaveRezervacij.AfterPost := dmRecpGlob.CommitAfterPost; { doda Commit za vsaki post }
  AktivnaRezerv := 0;
  RacunajPromet := false;
  tblGlaveRezervacij.Open;
  if UporabiDrugoTabeloZaAI then
    begin
      tblGlaveRezervacij.Last;
      if not tblGlaveRezervacij.BOF then
        dmAIRezervacije.PreveriSifro('REZERVACIJA_ID',tblGlaveRezervacij['REZERVACIJA_ID']);
    end;

  if (Recepcija_prm='LARIX') then
    CrkeStatusa := 'NPRAIUO'   { crke statusa rezervacij }
//    CrkeStatusa := 'NPAIUOZ'   { crke statusa rezervacij }
  else if (Recepcija_prm='PALACE') then
    CrkeStatusa := 'NPAIUVZ'   { crke statusa rezervacij }
// Igor 23.05.2013 >>
//  else if (Recepcija_prm='BLED_GHT') then
//    CrkeStatusa := 'NPTIUVWZ'   { crke statusa rezervacij }
  else if (Recepcija_prm='BLED_GHT') then
    CrkeStatusa := 'PTIUVWX'   { crke statusa rezervacij }
// Igor 23.05.2013 <<
  else if (Recepcija_prm='HIT') then
    CrkeStatusa := 'NPAIZ'   { crke statusa rezervacij }
//    CrkeStatusa := 'NPAITZ'   { crke statusa rezervacij }
  else if (Recepcija_prm='KRKA_ZDR') then
    CrkeStatusa := 'NPAIZ'   { crke statusa rezervacij }
  else
    CrkeStatusa := 'NPAIUZ';   { crke statusa rezervacij }

  FDatumOd := Date;
  FDatumDo := Date;
end;


function TdmGlaveRezervacij.NiPonudba:Boolean;
begin
  Result := (tblGlaveRezervacijSTATUS.AsString<>'U') AND
            (tblGlaveRezervacijSTATUS.AsString<>'V') AND
            (tblGlaveRezervacijSTATUS.AsString<>'W') AND
            (tblGlaveRezervacijSTATUS.AsString<>'X');
end;

function TdmGlaveRezervacij.JePonudba(Stat:string):Boolean;
begin
  Result := (stat='U') OR (stat='V') OR (stat='W') OR (stat='X');
end;

procedure TdmGlaveRezervacij.PobrisiRezervacijo(Rezervacija:Integer);
begin
  AktivnaRezerv := Rezervacija;
  tblGlaveRezervacij.Close;
  tblGlaveRezervacij.Open;

  if tblGlaveRezervacijREZERVACIJA_ID.AsInteger = Rezervacija then
    tblGlaveRezervacij.Delete;

  tblGlaveRezervacij.Refresh;
end;

procedure TdmGlaveRezervacij.tblGlaveRezervacijBeforeOpen(DataSet: TDataSet);
begin
  tblGlaveRezervacij.ParamByName('TekocaRez').AsInteger := AktivnaRezerv;
end;

procedure TdmGlaveRezervacij.tblGlaveRezervacijAfterPost(
  DataSet: TDataSet);
begin
  tblGlaveRezervacij.Close;
  tblGlaveRezervacij.Open;
end;

procedure TdmGlaveRezervacij.tblGlaveRezervacijBeforeEdit(DataSet: TDataSet);
begin
  FPrejPotrjena := RezervacijaPotrjena;
  FPrejStatus := tblGlaveRezervacijSTATUS.AsString;
  FPog_id := tblGlaveRezervacijPOGODBA_ID.AsInteger;
  FPart_id := tblGlaveRezervacijPARTNER_ID.AsInteger;
end;

procedure TdmGlaveRezervacij.tblGlaveRezervacijBeforeInsert(DataSet: TDataSet);
begin
  FPog_id := 0;
  FPart_id := 0;

  if (Recepcija_prm = 'TERME_MB') OR (Recepcija_prm = 'KRKA_ZDR') OR (Recepcija_prm = 'HIT') OR
     (Recepcija_prm = 'LARIX') OR (Recepcija_prm = 'OLIMJE') OR (DefStatusRez_prm='P') then
    FPrejPotrjena := true
  else
    FPrejPotrjena := False; { rezervacija na zacetku ni bila potrjena }
end;

procedure TdmGlaveRezervacij.tblGlaveRezervacijBeforePost(DataSet: TDataSet);
begin
  if not PreveriPodatke then
    Abort;

  { preverimo ali se je spremenil status rezervacije }
//  if JePonudba(FPrejStatus) AND (not JePonudba(tblGlaveRezervacijSTATUS.AsString)) then begin
//    if not PreveriProsteKapacitete then   !!!!!
//      Abort;
//  end;

  if (JePonudba(FPrejStatus) <> JePonudba(tblGlaveRezervacijSTATUS.AsString) ) OR
     (FPrejPotrjena <> RezervacijaPotrjena) then  { sprememba }
    dmDolocila.SpremembaStatusaDolocilRezervacije(FPrejStatus,tblGlaveRezervacijSTATUS.AsString,
                                                  RezervacijaPotrjena);

  { preverimo ali se je spremenila pogodba ali partner }
  if (tblGlaveRezervacij.State = dsEdit) AND
     ((FPog_id <> tblGlaveRezervacijPOGODBA_ID.AsInteger) OR
      (FPart_id <> tblGlaveRezervacijPARTNER_ID.AsInteger)) then  { sprememba }
    dmDolocila.SpremembaPogodbeDolocilRezervacije(tblGlaveRezervacijREZERVACIJA_ID.AsInteger,
                                                  tblGlaveRezervacijPOGODBA_ID.AsInteger,
                                                  tblGlaveRezervacijPARTNER_ID.AsInteger, 99);


  if (tblGlaveRezervacij.State = dsEdit) AND
     (FPrejStatus<>tblGlaveRezervacijSTATUS.AsString) then begin
    dmKronologija.VpisiKronologijo(tblGlaveRezervacijOBRAT_ID.AsInteger,AppGlob.Uporabnik,Now,
                     'SPREMEMBA STATUSA REZERVACIJE - REZ:'+
                     IntToStr(tblGlaveRezervacijREZERVACIJA_ID.AsInteger)+
                     ' - '     + tblGlaveRezervacijNAZIV_OSEBA.AsString+
                     ' status: '+ tblGlaveRezervacijSTATUS.AsString);
  end;
end;

procedure TdmGlaveRezervacij.tblGlaveRezervacijCalcFields(DataSet: TDataSet);
begin
  DataSet['Skrbnik'] := '';
  if (Recepcija_prm='KRKA_ZDR') AND (tblGlaveRezervacijPOGODBA_ID.AsInteger<>0)then
    try
      dmSQL.Query('SELECT POGODBA.OSEBA_ID, OSEBJE.NAZIV FROM POGODBA, OSEBJE '+
                  'WHERE POGODBA.OSEBA_ID = OSEBJE.OSEBA_ID '+
                   ' and POGODBA.POGODBA_ID='+IntToStr(tblGlaveRezervacijPOGODBA_ID.AsInteger), 'dbRecepc');

      if not dmSQL.Prazno then
        DataSet['Skrbnik'] := dmSQL.SQL.FieldByName('NAZIV').AsString;
    except
    end;
end;

procedure TdmGlaveRezervacij.sqlGlaveRezervacijCalcFields(DataSet: TDataSet);
var
  Partner : Integer;
  Promet,CurrPromet,Cena : Double;

  function Tolarska_Cena(Cena_SIT,Cena_VLT : Double; Valuta : LongInt; Datum : TDateTime) : Double;
  begin
    Result := Cena_SIT;

    if (Cena_SIT = 0) AND (Cena_VLT <> 0) then begin
      try
        Result := Cena_VLT * dmTecaji.VrniTec(Datum,1, Valuta);
      except
      end;
    end;
  end;

begin
  inherited;
  Partner := sqlGlaveRezervacijPARTNER_ID.AsInteger;
  if Partner>0 then
    sqlGlaveRezervacijNAZIV.AsString := NazivPartnerja(Partner);

  try
    dmSQL.Query('select PROSTOR_ID from REZERV_PROSTORI '+
                'where REZERVACIJA_ID='+IntToStr(sqlGlaveRezervacijREZERVACIJA_ID.AsInteger)+
                 ' AND DOLOCILO_ID='+IntToStr(sqlGlaveRezervacijDOLOCILO_ID.AsInteger), 'dbRecepc');
    if not dmSQL.Prazno then
      DataSet['FizicnaSoba'] := dmSQL.SQL.FieldByName('PROSTOR_ID').AsInteger;
  except
  end;

  DataSet['Stat_Rez'] := OpisStatusRezervacije(1,sqlGlaveRezervacijSTATUS_R.AsString);

  if (sqlGlaveRezervacijGOST_ID.Value <> 0) AND SAVA_Tocka_prm then begin
    dmsql.query('SELECT CRM, NIVO_CLANSTVA FROM GOST WHERE GOST_ID='+FloatToStr(sqlGlaveRezervacijGOST_ID.Value),'dbRecepc');
    if (not dmSQL.Prazno) then begin
      if (dmSQL.SQL.FieldByName('CRM').AsInteger=1) then begin
        sqlGlaveRezervacij['JeCRM'] := 1;
        sqlGlaveRezervacij['CRMstatus'] := NazivCRM_razreda(dmSQL.SQL.FieldByName('NIVO_CLANSTVA').AsInteger);
      end;
    end;
  end;


  sqlGlaveRezervacijObrat.AsString := NazivObrata(sqlGlaveRezervacijOBRAT_ID.AsInteger);

  sqlGlaveRezervacijSteviloOseb.AsString := IntToStr(sqlGlaveRezervacijKOLIKO_OSEB.AsInteger);
  if (sqlGlaveRezervacijKOLIKO_OTROK.AsInteger <> 0) AND (RezOtrok_prm OR RezOtrokPopust_prm) then
    sqlGlaveRezervacijSteviloOseb.AsString := sqlGlaveRezervacijSteviloOseb.AsString +
                                           ' (' +IntToStr(sqlGlaveRezervacijKOLIKO_OTROK.AsInteger)+')';

{  if VarIsNull(DataSet['OSEBA_ID']) or
     not dmPrijava.tblPrijava.Locate('OSEBA_ID',DataSet['OSEBA_ID'],[]) then
    DataSet['Zadnja sprememba'] := ''
  else
    DataSet['Zadnja sprememba'] := dmPrijava.tblPrijava['NAZIV'];}

  if sqlGlaveRezervacijOSEBA_ID.AsInteger <> 0 then
    sqlGlaveRezervacij['Zadnja sprememba'] := NazivOsebja(sqlGlaveRezervacijOSEBA_ID.AsInteger);

  if sqlGlaveRezervacijOSEBA_ID_R.AsInteger <> 0 then
    sqlGlaveRezervacij['PrviVpis'] := NazivOsebja(sqlGlaveRezervacijOSEBA_ID_R.AsInteger);

  if sqlGlaveRezervacijPOGODBA_ID.AsInteger <> 0 then begin
    if (not PrometNosilec_pog_prm) AND (sqlGlaveRezervacijNOSILEC_ID.AsInteger <> 0) then
      sqlGlaveRezervacij['NosilecPogodbe'] := NazivOsebja(sqlGlaveRezervacijNOSILEC_ID.AsInteger)
    else
      sqlGlaveRezervacij['NosilecPogodbe'] := NazivNosilcaPogodbe(sqlGlaveRezervacijPOGODBA_ID.AsInteger);
    sqlGlaveRezervacijOpisPogodbe.AsString := OpisIzPogodbe(sqlGlaveRezervacijPOGODBA_ID.AsInteger);
  end
  else if sqlGlaveRezervacijNOSILEC_ID.AsInteger <> 0 then
    sqlGlaveRezervacij['NosilecPogodbe'] := NazivOsebja(sqlGlaveRezervacijNOSILEC_ID.AsInteger);

  if sqlGlaveRezervacijNAR_PARTNER_ID.AsInteger <> 0 then
    sqlGlaveRezervacijPlacnik.AsString := NazivPartnerja(sqlGlaveRezervacijNAR_PARTNER_ID.AsInteger);

  sqlGlaveRezervacij['Postrezba'] := dlgDolocila.cbObroki.Items.Strings[dmDolocila.IndeksOdObrokov(sqlGlaveRezervacijOBROKI.AsString)];

  if Recepcija_prm = 'DELFIN' then begin
    try
      dmSQL.Query('select RACUNI_PLACILA.ZNESEK, RACUNI.DOKUMENT_ID as RACUN,'+
                         'trunc(RACUNI.DATUM_RACUNA) as DATUM '+
                   'from RACUNI,RACUNI_PLACILA '+
                  'where RACUNI.RACUN_ID = RACUNI_PLACILA.RACUN_ID '+
                   ' and RACUNI.RACUN_ZAP = RACUNI_PLACILA.RACUN_ZAP '+
                   ' and RACUNI.VRSTA = 1 '+
                   ' and RACUNI.STATUS <> 3 '+
                   ' and nvl(RACUNI_PLACILA.STATUS,0) <> 3 '+
                   ' and RACUNI_PLACILA.REZERVACIJA_ID = '+IntToStr(sqlGlaveRezervacijREZERVACIJA_ID.AsInteger), 'dbRecepc');

      if not dmSQL.Prazno then begin
        sqlGlaveRezervacijZnesekAk.AsFloat := dmSQL.SQL.FieldByName('ZNESEK').AsFloat;
        sqlGlaveRezervacijRacunAk.AsString := dmSQL.SQL.FieldByName('RACUN').AsString;
        sqlGlaveRezervacijDatumAk.AsDateTime := dmSQL.SQL.FieldByName('DATUM').AsDateTime;
      end;
    except
    end;
  end;

  if (not IzPogodbe) AND (dlgKriterijRezervacije.rgCenik.ItemIndex=1) OR (Recepcija_prm='BLED_GHT') then
    sqlGlaveRezervacijNAZIV_CENIKA.AsString := NazivCenika(sqlGlaveRezervacijPOGODBA_CEN.AsInteger);


  sqlGlaveRezervacijPromet.AsFloat := 0;
  Promet := 0;
  if RacunajPromet AND
    ((sqlGlaveRezervacij['STATUS'] <> 'S') OR (dlgKriterijRezervacije.SamoStorno)) then begin

    { dolocitev ag.popustov rezervacije }
    sqlRezerv_pop.Close;
    sqlRezerv_pop.paramByName('Rez').AsInteger:= sqlGlaveRezervacijREZERVACIJA_ID.AsInteger;
    sqlRezerv_pop.Open;

    { dolocitev osnovne storitve }
    sqlRezerv_stor.Close;
    sqlRezerv_stor.paramByName('Rezervacija').AsInteger:= sqlGlaveRezervacijREZERVACIJA_ID.AsInteger;
    sqlRezerv_stor.paramByName('Dolocilo').AsInteger:= sqlGlaveRezervacijDOLOCILO_ID.AsInteger;
    sqlRezerv_stor.Open;

    while not sqlRezerv_stor.EOF do begin


      if sqlRezerv_storVALUTA_ID.AsInteger = VodilnaValuta_prm then
        Cena := sqlRezerv_storCENA_DAN.AsFloat
      else
        Cena := Tolarska_Cena(0, sqlRezerv_storCENA_DAN.AsFloat,
                                 sqlRezerv_storVALUTA_ID.AsInteger,
                                 Date);

      if (sqlRezerv_storVRSTA_STORITVE.AsInteger in [3,4]) OR
         (sqlRezerv_storOBLIKA_STORITVE.AsInteger = 1) then begin

        CurrPromet := 0;

        if sqlRezerv_storCENA_NA_SOBO.AsInteger = 1 then begin  { cena sa sobo }
          CurrPromet :=        ( (Trunc(sqlGlaveRezervacij['DATUM_KON'])-Trunc(sqlGlaveRezervacij['DATUM_ZAC']))
                                 * Cena * sqlGlaveRezervacij['KOLIKO_SOB'] );
        end
        else begin
          if RezOtrokPopust_prm then

            CurrPromet :=      (( (Trunc(sqlGlaveRezervacij['DATUM_KON'])-Trunc(sqlGlaveRezervacij['DATUM_ZAC']))
                                  * Cena * (sqlGlaveRezervacij['KOLIKO_OSEB'] - sqlGlaveRezervacij['KOLIKO_OTROK']) ) +
                                ( (Trunc(sqlGlaveRezervacij['DATUM_KON'])-Trunc(sqlGlaveRezervacij['DATUM_ZAC']))
                                  * Cena * (sqlGlaveRezervacijKOLIKO_OTROK_1.AsInteger * (100 - sqlGlaveRezervacijPOPUST_PROC_1.AsFloat) / 100) ) +
                                ( (Trunc(sqlGlaveRezervacij['DATUM_KON'])-Trunc(sqlGlaveRezervacij['DATUM_ZAC']))
                                  * Cena * (sqlGlaveRezervacijKOLIKO_OTROK_2.AsInteger * (100 - sqlGlaveRezervacijPOPUST_PROC_2.AsFloat) / 100) ) +
                                ( (Trunc(sqlGlaveRezervacij['DATUM_KON'])-Trunc(sqlGlaveRezervacij['DATUM_ZAC']))
                                  * Cena * (sqlGlaveRezervacijKOLIKO_OTROK_3.AsInteger * (100 - sqlGlaveRezervacijPOPUST_PROC_3.AsFloat) / 100) )
                                )

          else
            CurrPromet :=      (( (Trunc(sqlGlaveRezervacij['DATUM_KON'])-Trunc(sqlGlaveRezervacij['DATUM_ZAC']))
                                  * Cena * sqlGlaveRezervacij['KOLIKO_OSEB'] ) -
                                ( (Trunc(sqlGlaveRezervacij['DATUM_KON'])-Trunc(sqlGlaveRezervacij['DATUM_ZAC']))
                                  * Cena * sqlGlaveRezervacij['KOLIKO_OTROK'] * 0.5 )
                                );
        end;

        if (sqlRezerv_storVRSTA_STORITVE.AsInteger=3) and
           (sqlRezerv_popREZERVACIJA_ID.AsInteger=sqlGlaveRezervacijREZERVACIJA_ID.AsInteger) and
           (sqlRezerv_popPOPUST.AsFloat <> 0) then
          CurrPromet := CurrPromet * (100 - sqlRezerv_popPOPUST.AsFloat) / 100;


        Promet := Promet + CurrPromet;
      end
      else
        Promet := Promet + (sqlRezerv_storKOLICINA.AsFloat * Cena);

      sqlRezerv_stor.Next;
    end;

    sqlGlaveRezervacijPromet.AsFloat := Promet;
  end;
end;

procedure TdmGlaveRezervacij.tblGlaveRezervacijPARTNER_IDChange(
  Sender: TField);
begin
  PoazurirajPodatkePartnerja;
end;

procedure TdmGlaveRezervacij.tblGlaveRezervacijPOSTA_IDChange(Sender: TField);
begin
  tblGlaveRezervacijNAS_POSTA.AsString := NazivPoste(tblGlaveRezervacijPOSTA_ID.AsString);
end;

procedure TdmGlaveRezervacij.SetIzPogodbe(Value:Boolean);
begin
  if Value<>FIzPogodbe then
    FIzPogodbe := Value;
end;

procedure TdmGlaveRezervacij.PostaviRangeIzPogodbe;
begin
  if FIzPogodbe then
    begin
      sqlGlaveRezervacij.Close;
      sqlGlaveRezervacij.SQL.Text :=
      'SELECT REZERV_DOLOCILA.REZERVACIJA_ID ,'#13+
      'REZERV_DOLOCILA.DOLOCILO_ID ,'#13+
      'REZERV_DOLOCILA.DATUM_ZAC ,'#13+
      'REZERV_DOLOCILA.DATUM_KON ,REZERVACIJA.DAT_OPCIJA, REZERVACIJA.NAS_ZNAK,'#13+
      'REZERV_DOLOCILA.NAZIV_OSEBA,REZERV_DOLOCILA.OBRAT_ID,REZERV_DOLOCILA.KOLIKO_SOB,'#13+
      'REZERV_DOLOCILA.KOLIKO_OSEB, REZERV_DOLOCILA.KORISTI_OSEB, '#13+
      'nvl(REZERV_DOLOCILA.KOLIKO_OTROK,0) + nvl(REZERV_DOLOCILA.KOLIKO_OTROK_1,0) + nvl(REZERV_DOLOCILA.KOLIKO_OTROK_2,0) as KOLIKO_OTROK,'#13+
      'REZERV_DOLOCILA.KOLIKO_OTROK as KOLIKO_OTROK_1, POPUST_PROC as POPUST_PROC_1, '#13+
      'REZERV_DOLOCILA.KOLIKO_OTROK_1 as KOLIKO_OTROK_2, POPUST_PROC_1 as POPUST_PROC_2, '#13+
      'REZERV_DOLOCILA.KOLIKO_OTROK_2 as KOLIKO_OTROK_3, POPUST_PROC_2 as POPUST_PROC_3 , '#13+
      'REZERV_DOLOCILA.TIP_OBROK_P, REZERV_DOLOCILA.TIP_OBROK_O, REZERV_DOLOCILA.OBROKI,'#13+
      'REZERV_DOLOCILA.TIP_GOST_ID, TIP_GOST.NAZIV as Naziv_TG, REZERV_DOLOCILA.TIP_PROGRAM_ID,'#13+
      'REZERVACIJA.STATUS as STATUS_R, REZERVACIJA.DAT_REZERVACIJA, REZERVACIJA.POGODBA_ID, '#13+
      'REZERV_DOLOCILA.STATUS, REZERVACIJA.PARTNER_ID, REZERVACIJA.NAR_PARTNER_ID, REZERV_DOLOCILA.TIP_PROSTORA,'#13+
      'REZERV_DOLOCILA.OSEBA_ID, REZERV_DOLOCILA.DATUM_UPDATE, REZERVACIJA."OSEBA_ID" as OSEBA_ID_R,REZERVACIJA.NOSILEC_ID,'+
      'REZERV_DOLOCILA.OPOMBA, REZERV_DOLOCILA.POGODBA_ID as POGODBA_CEN, REZERV_DOLOCILA.GOST_ID, REZERV_DOLOCILA.AKONTACIJA,'#13+
      'REZERVACIJA.NAZIV_OSEBA as IME_GOSTA, REZERVACIJA.NAS_ULICA as NASLOV, REZERVACIJA.POSTA_ID||'' ''||REZERVACIJA.NAS_POSTA as KRAJ, '#13+
      'REZERVACIJA.EMAIL, REZERVACIJA.VABILO,DRZAVA.OZNAKA as DRZAVA, JEZIKOVNA_SKUPINA.NAZIV as JEZIKOVNA_SKUPINA, REZERVACIJA.TUJA_SIFRA '#13+
      'FROM REZERV_DOLOCILA, '#13+
           'REZERVACIJA left outer join DRZAVA on REZERVACIJA.DRZAVA_ID = DRZAVA.DRZAVA_ID '#13+
                      ' left outer join JEZIKOVNA_SKUPINA on REZERVACIJA.JEZIK_SK = JEZIKOVNA_SKUPINA.JEZIKOVNA_SKUPINA '#13+
          ',TIP_GOST '#13+
      'WHERE'#13+
      '( REZERVACIJA.REZERVACIJA_ID = REZERV_DOLOCILA.REZERVACIJA_ID )'#13+
      'AND( REZERV_DOLOCILA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID )'#13+
      'AND'#13+
      '( REZERVACIJA.POGODBA_ID = :TEKOCI )'#13;


      if not dmPogodbe.PrikaziVseRez then begin
        sqlGlaveRezervacij.SQL.Text := sqlGlaveRezervacij.SQL.Text +
                                       ' AND (REZERV_DOLOCILA.DATUM_ZAC >= '+FormatSQLDate(dmPogodbe.DatumOd)+')';
        if dmPogodbe.DatumDo  <> 0 then
          sqlGlaveRezervacij.SQL.Text := sqlGlaveRezervacij.SQL.Text +
                                         ' AND (REZERV_DOLOCILA.DATUM_ZAC <= '+FormatSQLDate(dmPogodbe.DatumDo)+')';
      end;

      if not dmPogodbe.PrikaziStorno then
        sqlGlaveRezervacij.SQL.Text := sqlGlaveRezervacij.SQL.Text + ' AND (nvl(REZERV_DOLOCILA.STATUS,'''+' '+''')<>'''+'S'+''')';

      if JePosebnaPogodba(dmPogodbe.StatusPogodbe) then
        sqlGlaveRezervacij.SQL.Text := sqlGlaveRezervacij.SQL.Text +
        ' ORDER BY REZERVACIJA.STATUS, REZERV_DOLOCILA.NAZIV_OSEBA,REZERV_DOLOCILA.REZERVACIJA_ID, REZERV_DOLOCILA.DOLOCILO_ID'
      else
        sqlGlaveRezervacij.SQL.Text := sqlGlaveRezervacij.SQL.Text +
        ' ORDER BY REZERV_DOLOCILA.REZERVACIJA_ID, REZERV_DOLOCILA.DOLOCILO_ID';

      sqlGlaveRezervacij.SQL.Text := KonvertSQL.Prevedi_SQL(sqlGlaveRezervacij.SQL.Text);
      sqlGlaveRezervacij.ParamByName('TEKOCI').AsInteger := TekocaPogodba;
      sqlGlaveRezervacij.Open;
    end;
end;

procedure TdmGlaveRezervacij.RefreshSQL;
begin
  sqlGlaveRezervacij.Close;
  sqlGlaveRezervacij.Open;
  SinhronizirajSQL;
end;

procedure TdmGlaveRezervacij.RefreshSQLDol;
begin
  sqlGlaveRezervacij.Close;
  sqlGlaveRezervacij.Open;
  SinhronizirajSQLDol;
end;

function TdmGlaveRezervacij.SinhronizirajTabelo:Boolean;
begin
  Result := True;
  if UporabiSQL then
    begin
      AktivnaRezerv := sqlGlaveRezervacij['REZERVACIJA_ID'];
      tblGlaveRezervacij.Close;
      tblGlaveRezervacij.Open;

      Result := tblGlaveRezervacij['REZERVACIJA_ID'] = sqlGlaveRezervacij['REZERVACIJA_ID'];
      if not Result then
        SplosnaNapaka('Napaka pri sinhronizaciji zapisov !');
    end;
end;

function TdmGlaveRezervacij.SinhronizirajSQL:Boolean;
begin
  Result := True;
  if UporabiSQL {and not FIzPogodbe} then
    begin
      Result := sqlGlaveRezervacij.Locate('REZERVACIJA_ID',
                                  tblGlaveRezervacij['REZERVACIJA_ID'],[]);
      if not Result then
        sqlGlaveRezervacij.First;
//        SplosnaNapaka('Napaka pri sinhronizaciji zapisov !');
    end;
end;

function TdmGlaveRezervacij.SinhronizirajSQLDol:Boolean;
begin
  Result := True;
  if UporabiSQL then
    begin
      with dmDolocila do
        Result := sqlGlaveRezervacij.Locate('REZERVACIJA_ID;DOLOCILO_ID',
                  VarArrayOf([tblDolocila['REZERVACIJA_ID'],tblDolocila['DOLOCILO_ID']]),[]);
      if not Result then
        sqlGlaveRezervacij.First;
//        SplosnaNapaka('Napaka pri sinhronizaciji zapisov !');
    end;
end;

procedure TdmGlaveRezervacij.SetTekociSort(Value:Integer);
begin
  if Value<>FTekociSort then
    begin
      FTekociSort := Value;
    end;
end;

procedure TdmGlaveRezervacij.SetTekociObrat(Value:Integer);
begin
  if Value<>FTekociObrat then
    FTekociObrat := Value;
end;

procedure TdmGlaveRezervacij.SetTekociStatus(Value:string);
begin
  if Value<>FTekociStatus then
    begin
      FTekociStatus := Value;
      JeNapotnica := Value = 'Z';
    end;
end;

procedure TdmGlaveRezervacij.SetUpostevajOpcijo(Value:Boolean);
begin
  if Value<>FUpostevajOpcijo then
    FUpostevajOpcijo := Value;
end;

procedure TdmGlaveRezervacij.SetDatumOd(Value:TDateTime);
begin
  if Value<>FDatumOd then
    FDatumOd := Value;
end;

procedure TdmGlaveRezervacij.SetDatumDo(Value:TDateTime);
begin
  if Value<>FDatumDo then
    FDatumDo := Value;
end;

procedure TdmGlaveRezervacij.SetVsi(Value:Boolean);
begin
  if Value<>FVsi then
    FVsi := Value;
end;


function TdmGlaveRezervacij.Search(Niz:string):Boolean;
begin
  Result := True;
  if Niz<>'' then
    begin
      if UporabiSQL then
        if FIzPogodbe then
          sqlGlaveRezervacij.Locate('POGODBA_ID;REZERVACIJA_ID',
                                    VarArrayOf([TekocaPogodba,StrToInt(Niz)]),[])
        else
          sqlGlaveRezervacij.Locate('OBRAT_ID;REZERVACIJA_ID',
                                      VarArrayOf([TekociObrat,StrToInt(Niz)]),[])
      else
        if FIzPogodbe then
          tblGlaveRezervacij.Locate('POGODBA_ID;REZERVACIJA_ID',
                                    VarArrayOf([TekocaPogodba,StrToInt(Niz)]),[])
        else
          tblGlaveRezervacij.Locate('OBRAT_ID;REZERVACIJA_ID',
                                    VarArrayOf([TekociObrat,StrToInt(Niz)]),[]);
    end;
end;

function TdmGlaveRezervacij.SearchSQL(Niz:string;Sort:Integer):Boolean;
var
  Datum : TDateTime;

{function UstrezaDatumu(const Niz:string):Boolean;
var
  I : Integer;
  Crka : Char;
begin
  Result := Length(Niz)<=8;
  if not Result then Exit;
  I:=1;
  while Result and (I<=Length(Niz)) do
    begin
      Crka := Niz[I];
      case I of
      1,2,4,5,7,8 : Result := Crka in ['0'..'9'];
      3,6 : Result := Crka = '.';
      end;
      Inc(I);
    end;
end; }

begin
  Result := True;
  if Niz='' then Exit;

  if IsNumber(Niz) and (Length(Niz)<8) then begin
    if not sqlGlaveRezervacij.Locate('REZERVACIJA_ID',StrToInt(Niz),[]) then
      sqlGlaveRezervacij.Locate('TUJA_SIFRA',{AnsiUpperCase}(Niz),[loCaseInsensitive,loPartialKey]);
  end
  else begin
    if not sqlGlaveRezervacij.Locate('NAZIV_OSEBA',AnsiUpperCase(Niz),[loPartialKey]) then
      sqlGlaveRezervacij.Locate('TUJA_SIFRA',{AnsiUpperCase}(Niz),[loCaseInsensitive,loPartialKey]);
  end;


//  if IsNumber(Niz) then
//    {Result := }sqlGlaveRezervacij.Locate('REZERVACIJA_ID',StrToInt(Niz),[])
//  else
//    Result := sqlGlaveRezervacij.Locate('NAZIV_OSEBA',AnsiUpperCase(Niz),[loPartialKey]);

 { case Sort of
  0 : begin
        Result := IsNumber(Niz);
        if not Result then Exit;
        sqlGlaveRezervacij.Locate('OBRAT_ID;REZERVACIJA_ID',VarArrayOf([TekociObrat,StrToInt(Niz)]),[])
      end;
  1 : begin
        Result := sqlGlaveRezervacij.Locate('OBRAT_ID;NAZIV_OSEBA',VarArrayOf([TekociObrat,AnsiUpperCase(Niz)]),[loPartialKey]);
      end;
  2 : begin
        Result := UstrezaDatumu(Niz);
        if not Result or (Length(Niz)<>8) then Exit;
        try
          Datum := StrToDate(Niz);
        except
          Result := False;
          Datum := 0;
        end;
        if not Result then Exit;
        Result := sqlGlaveRezervacij.Locate('OBRAT_ID;DATUM_ZAC',VarArrayOf([TekociObrat,Datum]),[]);
      end;
  end; }
end;

procedure TdmGlaveRezervacij.SetTekocaPogodba(Value:Integer);
begin
  if Value<>FTekocaPogodba then
    FTekocaPogodba := Value;
end;

function TdmGlaveRezervacij.RezervacijaPotrjena:Boolean;
begin
// Igor 27.05.2013 >>
  if StatusRezervDolocilo_prm then
    Result := (dmDolocila.tblDolocilaSTATUS_D.AsString = 'P') OR
              (dmDolocila.tblDolocilaSTATUS_D.AsString = 'A') OR
              (dmDolocila.tblDolocilaSTATUS_D.AsString = 'R')
  else
// Igor 27.05.2013 <<
    Result := (tblGlaveRezervacijSTATUS.AsString = 'P') OR
              (tblGlaveRezervacijSTATUS.AsString = 'A') OR
              (tblGlaveRezervacijSTATUS.AsString = 'R'); {OR
              (tblGlaveRezervacijSTATUS.AsString = 'Z');   { ??? napotnice v potrjeno }
end;

procedure TdmGlaveRezervacij.DolociKoliko(Koliko:LongInt;var KolikoR,KolikoP:LongInt);
begin
  if RezervacijaPotrjena then
    begin
      KolikoR := 0;
      KolikoP := Koliko;
    end
  else
    begin
      KolikoR := Koliko;
      KolikoP := 0;
    end;
end;

function TdmGlaveRezervacij.PreveriPodatke:Boolean;
begin
  Result := PreveriPartnerja and PreveriPlacnika and PreveriDrzavo and PreveriOsebo and PreveriNosilca and PreveriAgenta and PreveriVabilo;
end;

function TdmGlaveRezervacij.PreveriSeznam:Boolean;
begin
  with dmDolocila do
    Result := not (tblDolocila.EOF and tblDolocila.BOF);
  if not Result then
    SplosnaNapaka('Seznam doloèil ne sme biti prazen !');
end;

function TdmGlaveRezervacij.PreveriOsebo : boolean;
begin
  Result := true;
  if (not HitraR) AND (tblGlaveRezervacij.State = dsInsert) AND
     ((Recepcija_prm='BLED_GHT') OR (Recepcija_prm='KRKA_ZDR')) then
    Result := tblGlaveRezervacijNAZIV_OSEBA.AsString <> '';

  if not Result then begin
    SplosnaNapaka('Naziv gosta v rezervaciji ni podan !');
    tblGlaveRezervacijNAZIV_OSEBA.FocusControl;
  end;
end;

function TdmGlaveRezervacij.PreveriNosilca : boolean;
begin
  Result := true;
  if (ObvezenProdajnik_prm OR ObvezenProdajnikRez_prm) AND (not HitraR) {AND (tblGlaveRezervacij.State = dsInsert)} then begin

    if tblGlaveRezervacijNOSILEC_ID.AsInteger = 0 then
      Result := false
    else begin
      dmSQL.Query('SELECT OSEBA_ID FROM OSEBJE '+
                  'WHERE FUNKCIJA in ('+ID_Prodajnik_prm+')'+
                   ' and OSEBA_ID='+IntToStr(tblGlaveRezervacijNOSILEC_ID.AsInteger), 'dbRecepc');
      if dmSQL.Prazno then
        Result := false;
    end;

    if not Result then begin
      if Prevedi_prm then
        SplosnaNapaka('Oseba ne postoji !')
      else
        SplosnaNapaka('Napaèna številka nosilca !');

      tblGlaveRezervacijNOSILEC_ID.FocusControl;
    end;
  end;
end;

function TdmGlaveRezervacij.PreveriAgenta : boolean;
begin
  Result := true;
  if PrikazAgent_prm AND (not HitraR) {AND (tblGlaveRezervacij.State = dsInsert)} then begin

    if tblGlaveRezervacijAGENT_ID.AsInteger = 0 then
      Result := false
    else begin
      dmSQL.Query('SELECT OSEBA_ID FROM OSEBJE '+
                  'WHERE OSEBA_ID='+IntToStr(tblGlaveRezervacijAGENT_ID.AsInteger), 'dbRecepc');
      if dmSQL.Prazno then
        Result := false;
    end;

    if not Result then begin
      if Prevedi_prm then
        SplosnaNapaka('Oseba ne postoji !')
      else
        SplosnaNapaka('Napaèna številka agenta !');

      tblGlaveRezervacijAGENT_ID.FocusControl;
    end;
  end;
end;

function TdmGlaveRezervacij.PreveriVabilo : boolean;
begin
  Result := true;
  if (Recepcija_prm='KRKA_ZDR') AND (not HitraR) {AND (tblGlaveRezervacij.State = dsInsert)} then begin

    if tblGlaveRezervacijEMAIL.AsString <> '' then begin

      if (tblGlaveRezervacijVABILO.AsString <> 'D') and (tblGlaveRezervacijVABILO.AsString <> 'N') then begin
        Result := false;
        SplosnaNapaka('Izbira za pošiljanje vabil ni podana !');
        tblGlaveRezervacijVABILO.FocusControl;
      end
      else if (tblGlaveRezervacijVABILO.AsString = 'D') AND (tblGlaveRezervacijJEZIK_SK.AsInteger = 0) then begin
        Result := false;
        SplosnaNapaka('Jezikovna skupina ni podana !');
        tblGlaveRezervacijJEZIK_SK.FocusControl;
      end;

    end;
  end;
end;

function TdmGlaveRezervacij.PreveriPartnerja:Boolean;
var
  pozor : boolean;
begin
  Result := tblGlaveRezervacijPARTNER_ID.AsInteger>0;
  if not Result then
    begin
      { partnerj je lahko prazen }
      Result := True;
    end
  else
    begin
      Result := dmPartner.PartnerObstaja(tblGlaveRezervacijPARTNER_ID.AsInteger, pozor);
      if not Result then begin
        if Prevedi_prm then
          SplosnaNapaka('Agencija ili grupa ne postoji !')
        else
          SplosnaNapaka('Napaèna številka partnerja !');
        tblGlaveRezervacijPARTNER_ID.FocusControl;
      end
      else if BlokadaPartnerPozor_prm AND pozor and (tblGlaveRezervacij.State=dsInsert) then begin
        SplosnaNapaka('Partner je oznaèen z opozorilom. Izbira ni dovoljena !');
        tblGlaveRezervacijPARTNER_ID.FocusControl;
        Result := false;
      end;
    end;
end;

function TdmGlaveRezervacij.PreveriPlacnika:Boolean;
var
  pozor : boolean;
begin
  Result := tblGlaveRezervacijNAR_PARTNER_ID.AsInteger>0;
  if not Result then
    begin
      { partnerj je lahko prazen }
      Result := True;
    end
  else
    begin
      Result := dmPartner.PartnerObstaja(tblGlaveRezervacijNAR_PARTNER_ID.AsInteger, pozor);
      if not Result then begin
        if Prevedi_prm then
          SplosnaNapaka('Agencija ili grupa ne postoji !')
        else
          SplosnaNapaka('Napaèna številka partnerja !');
        tblGlaveRezervacijNAR_PARTNER_ID.FocusControl;
      end
    end;
end;

function TdmGlaveRezervacij.PreveriDrzavo:Boolean;
begin
  Result := tblGlaveRezervacijDRZAVA_ID.AsInteger>0;
  if not Result then begin
    Result := True;
{    if Prevedi_prm then
      SplosnaNapaka('Drzava nije upisana !')
    else
      SplosnaNapaka('Država ni doloèena !');
    tblGlaveRezervacijDRZAVA_ID.FocusControl;}
  end
  else begin
    dmSQL.Query('SELECT DRZAVA_ID FROM DRZAVA '+
                'WHERE DRZAVA_ID='+IntToStr(tblGlaveRezervacijDRZAVA_ID.AsInteger), 'dbRecepc');
    if dmSQL.Prazno then begin
      Result := false;
      if Prevedi_prm then
        SplosnaNapaka('Država ne postoji !')
      else
        SplosnaNapaka('Napaèna številka države !');
      tblGlaveRezervacijDRZAVA_ID.FocusControl;
    end;
  end;
end;

procedure TdmGlaveRezervacij.PoazurirajPodatkePartnerja;
var
  pozor : boolean;
begin
  with dmPartner do
    begin
      if (tblGlaveRezervacij.State in [dsBrowse,dsInactive]) OR IzNapotnice then Exit;

      if PartnerObstaja(tblGlaveRezervacijPARTNER_ID.AsInteger, pozor) then begin
        tblGlaveRezervacij['NAZIV_OSEBA;NAS_ULICA;POSTA_ID;NAS_POSTA;TEL;FAX;EMAIL;DRZAVA_ID'] :=
          wstblPartner['KON_OSEBA;NAS_ULICA;POSTA_ID;NAZIVPOSTA;TEL;FAX;EMAIL;DRZAVA_ID'];
      {if tblPartnerji.Locate('PARTNER_ID',tblGlaveRezervacijPARTNER_ID.AsInteger,[]) then begin
        tblGlaveRezervacij['NAZIV_OSEBA;NAS_ULICA;POSTA_ID;NAS_POSTA;TEL;FAX;EMAIL;DRZAVA_ID'] :=
          tblPartnerji['KON_OSEBA;NAS_ULICA;POSTA_ID;NAZIVPOSTA;TEL;FAX;EMAIL;DRZAVA_ID'];}
        if tblGlaveRezervacij['DRZAVA_ID'] = null then
          tblGlaveRezervacij['DRZAVA_ID'] := DrzavaDomaci_prm;
      end;
    end;
end;

function TdmGlaveRezervacij.NovaRezervacija:Integer;
{ Kreira novo prazno rezervacijo in vrne njeno sifro }
begin
  tblGlaveRezervacij.Insert;
  Result := tblGlaveRezervacij['REZERVACIJA_ID'];
  tblGlaveRezervacij.Post;
end;

function TdmGlaveRezervacij.DolociloJeStorniranoSQL:Boolean;
begin
  if UporabiSQL then
    Result := not VarIsNull(sqlGlaveRezervacij['STATUS']) and
              (sqlGlaveRezervacij['STATUS']='S')
  else
    Result := False;
end;

procedure TdmGlaveRezervacij.PostaviFilter;

begin
  FFilter := '';
  if FTekociStatus<>'' then
    FFilter := ' AND REZERVACIJA."STATUS"='''+FTekociStatus+'''';
  if FUpostevajOpcijo then
    begin
      if DatumOd<>0 then
        FFilter := FFilter+' AND REZERVACIJA."DAT_OPCIJA" >= '+FormatSQLDate(FDatumOd);
      if DatumDo<>0 then
        FFilter := FFilter+' AND REZERVACIJA."DAT_OPCIJA" <= '+FormatSQLDate(FDatumDo);
    end;
  if not FVsi then
    FFilter := FFilter + ' AND ( REZERV_DOLOCILA."DATUM_KON" >'+FormatSQLDate(Date)+')';
end;

procedure TdmGlaveRezervacij.PobrisiFilter;
begin
  FFilter := '';
end;

function TdmGlaveRezervacij.PodajImeExcel(IniDir,IniFileName : string; var ImeDat : string) : boolean;
begin
//  SaveExcel.Filter:='*.csv';
  SaveExcel.InitialDir := IniDir;
  SaveExcel.FileName := IniFileName;
  ImeDat := IniFileName;

  Result := SaveExcel.Execute AND (Length(SaveExcel.FileName)<>0);

  if Result then
    ImeDat := SaveExcel.FileName;

end;

function TdmGlaveRezervacij.PodajImeDoc(Ime : string; var ImeDat : string) : boolean;
var
  ImeOrg : string;
  NewName: string;
  Ok, Retry, IdiVen : boolean;
begin
//  OpenDoc.InitialDir := PotDokumentiWord_prm;
//  OpenDoc.FileName := ImeDat;

  ImeOrg := ImeDat;
  if ImeOrg<>'' then begin
//    OpenDoc.InitialDir := ExtractFilePath(ImeDat);
    OpenDoc.FileName := ImeDat;
  end;

  Result := OpenDoc.Execute AND (Length(OpenDoc.FileName)<>0);

  if Result then begin
// Igor 19.09.2013 >>

//      NewName := PotDokumentiWord_prm+Ime+ExtractFileExt(OpenDoc.FileName);
    NewName := PotDokumentiWord_prm+Copy(ExtractFileName(OpenDoc.FileName),1,Pos('.',ExtractFileName(OpenDoc.FileName))-1)+
               '_'+Ime+ExtractFileExt(OpenDoc.FileName);

    if (ImeOrg<>'') AND (ImeOrg<>NewName) then
      MessageDlg(PrevedenTekst('Povezava do prvotnega dokumenta bo izgubljena!'),mtWarning,[mbOk],0);

    if FileExists(NewName) then begin
      RenameFile(NewName,
                 PotDokumentiWord_prm+Copy(ExtractFileName(OpenDoc.FileName),1,Pos('.',ExtractFileName(OpenDoc.FileName))-1)+
                 '_'+Ime+'_'+FormatDateTime('dd-mm-yyyy-hh-nn-ss',Now)+ExtractFileExt(OpenDoc.FileName));
    end;

    Retry := false;
    IdiVen := false;
    Ok := false;

    repeat

//      if MoveFile(OpenDoc.FileName, NewName) then begin
      if RenameFile(OpenDoc.FileName, NewName) then begin
        ImeDat := NewName;
        Ok := true;
        IdiVen := true;
      end
      else begin
        Retry := true;
        IdiVen := MessageDlg(PrevedenTekst('Pri prenosu dokumenta je prišlo do napake! Preveri ali je izvorni dokument odprt.'+#13#10+#13#10+
                                           '                                       PONOVIM POSTOPEK?'),mtConfirmation, [mbYes, mbNo], 0) <> mrYes;
      end;
//        ImeDat := OpenDoc.FileName;

    until IdiVen;

    if Retry AND Ok then
      MessageDlg(PrevedenTekst('Postopek je zkljuèen'),mtWarning,[mbOk],0);

// Igor 19.09.2013 <<

  end;
end;

function TdmGlaveRezervacij.GostIzSifranta : boolean;
begin
  with dmGlaveRezervacij do begin
    Result := SifraGosta <> 0;

    if not Result then begin
      try
        dmSQL.Query(KonvertSQL.Prevedi_SQL(
                    'SELECT GOST_ID,NAZIV_OSEBA  ' +
                      'FROM REZERV_DOLOCILA '+
                     'WHERE nvl(STATUS,'''+' '+''')<>'''+'S''' +
                      ' and REZERVACIJA_ID = '+IntToStr(tblGlaveRezervacijREZERVACIJA_ID.AsInteger)),'dbRecepc');
        if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('GOST_ID').AsInteger<>0) AND
                                  (Trim(dmSQL.SQL.FieldByName('NAZIV_OSEBA').AsString)=Trim(tblGlaveRezervacijNAZIV_OSEBA.AsString)) then begin

          Result := true;
          SifraGosta := dmSQL.SQL.FieldByName('GOST_ID').AsInteger;
        end;
      except
      end;
    end;
  end;
end;

function TdmGlaveRezervacij.Privilegij_LastnikRez : boolean;
begin
  Result := Glob_rezervacija_Edit OR
           (dmGlaveRezervacij.tblGlaveRezervacijOSEBA_ID.AsInteger = AppGlob.Uporabnik) OR
           (dmGlaveRezervacij.tblGlaveRezervacijNOSILEC_ID.AsInteger = AppGlob.Uporabnik);
end;

function TdmGlaveRezervacij.Privilegij_LastnikRezSQL : boolean;
begin
  Result := Glob_rezervacija_Edit OR
           (dmGlaveRezervacij.sqlGlaveRezervacijOSEBA_ID_R.AsInteger = AppGlob.Uporabnik) OR
           (dmGlaveRezervacij.sqlGlaveRezervacijNOSILEC_ID.AsInteger = AppGlob.Uporabnik);
end;


end.
