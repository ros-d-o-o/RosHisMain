unit DataOdjava;

interface

uses
  SysUtils, Windows, Classes, Graphics, Controls, Forms, Dialogs, DB, Wwtable, 
  wwidlg, Wwdatsrc, Wwquery, wwDialog, FireDAC.Stan.Intf, FireDAC.Stan.Option, 
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, 
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, 
  FireDAC.Comp.Client;

type
  TdmOdjava = class(TDataModule)
    tblRacuni_storRACUN_ID: TFloatField;
    tblRacuni_storRACUN_ZAP: TFloatField;
    tblRacuni_storSTATUS: TFloatField;
    tblRacuni_storVRSTA_STORITVE: TFloatField;
    tblRacuni_storSTORITEV_ID: TFloatField;
    tblRacuni_storKOLICINA: TFloatField;
    tblRacuni_storVALUTA_ID: TFloatField;
    tblRacuni_storCENA_TAKSE: TFloatField;
    tblRacuni_storOBRAT_ID: TFloatField;
    tblRacuniRACUN_ID: TFloatField;
    tblRacuniRACUN_ZAP: TFloatField;
    tblRacuniSTATUS: TFloatField;
    tblRacuniPRIJAVA_ID: TFloatField;
    tblRacuniOBRAT_ID: TFloatField;
    tblRacuniDATUM_OD: TDateTimeField;
    tblRacuniDATUM_DO: TDateTimeField;
    tblRacuniDATUM_RACUNA: TDateTimeField;
    tblRacuniPOPUST_ID_1: TFloatField;
    tblRacuniPROC_POPUST_1: TFloatField;
    tblRacuniVR_PROC_POPUST_1: TFloatField;
    tblRacuniZNESEK_POPUST_1: TFloatField;
    tblRacuniPOPUST_ID_2: TFloatField;
    tblRacuniPROC_POPUST_2: TFloatField;
    tblRacuniVR_PROC_POPUST_2: TFloatField;
    tblRacuniZNESEK_POPUST_2: TFloatField;
    tblRacuniPOPUST_ID_3: TFloatField;
    tblRacuniPROC_POPUST_3: TFloatField;
    tblRacuniVR_PROC_POPUST_3: TFloatField;
    tblRacuniZNESEK_POPUST_3: TFloatField;
    tblRacuniPOPUST_ID_4: TFloatField;
    tblRacuniPROC_POPUST_4: TFloatField;
    tblRacuniVR_PROC_POPUST_4: TFloatField;
    tblRacuniZNESEK_POPUST_4: TFloatField;
    tblRacuniVRED_DAJATEV: TFloatField;
    tblRacuniSTARI_DOLG: TFloatField;
    tblRacuniDOLG_RACUNA: TFloatField;
    tblRacuniZNESEK_RACUNA: TFloatField;
    tblRacuni: TFDTable;
    tblRacuni_stor: TFDTable;
    dsRacuni_stor: TDataSource;
    tblRacuni_storPOZICIJA: TFloatField;
    tblRacuniSkupajStoritve: TFloatField;
    tblRacuniVmesZn_Pop_1: TFloatField;
    tblRacuniVmesZn_Pop_2: TFloatField;
    tblRacuniVmesZn_Pop_3: TFloatField;
    tblRacuniVmesZn_Pop_4: TFloatField;
    tblRacuni_pom: TFDTable;
    tblRacuni_pomRACUN_ID: TFloatField;
    tblRacuni_pomRACUN_ZAP: TFloatField;
    tblRacuni_pomSTATUS: TFloatField;
    tblRacuni_pomPRIJAVA_ID: TFloatField;
    tblRacuni_pomOBRAT_ID: TFloatField;
    tblRacuni_pomDATUM_OD: TDateTimeField;
    tblRacuni_pomDATUM_DO: TDateTimeField;
    tblRacuni_pomDATUM_RACUNA: TDateTimeField;
    tblRacuni_pomPOPUST_ID_1: TFloatField;
    tblRacuni_pomPROC_POPUST_1: TFloatField;
    tblRacuni_pomVR_PROC_POPUST_1: TFloatField;
    tblRacuni_pomZNESEK_POPUST_1: TFloatField;
    tblRacuni_pomPOPUST_ID_2: TFloatField;
    tblRacuni_pomPROC_POPUST_2: TFloatField;
    tblRacuni_pomVR_PROC_POPUST_2: TFloatField;
    tblRacuni_pomZNESEK_POPUST_2: TFloatField;
    tblRacuni_pomPOPUST_ID_3: TFloatField;
    tblRacuni_pomPROC_POPUST_3: TFloatField;
    tblRacuni_pomVR_PROC_POPUST_3: TFloatField;
    tblRacuni_pomZNESEK_POPUST_3: TFloatField;
    tblRacuni_pomPOPUST_ID_4: TFloatField;
    tblRacuni_pomPROC_POPUST_4: TFloatField;
    tblRacuni_pomVR_PROC_POPUST_4: TFloatField;
    tblRacuni_pomZNESEK_POPUST_4: TFloatField;
    tblRacuni_pomVRED_DAJATEV: TFloatField;
    tblRacuni_pomSTARI_DOLG: TFloatField;
    tblRacuni_pomDOLG_RACUNA: TFloatField;
    tblRacuni_pomZNESEK_RACUNA: TFloatField;
    tblRacuniGOST_ID: TFloatField;
    tblRacuni_pomGOST_ID: TFloatField;
    tblRacuniOSEBA_ID: TFloatField;
    tblRacuni_pomOSEBA_ID: TFloatField;
    tblRacuni_storTIP_PLACILO_ID: TFloatField;
    tblRacuni_plac: TFDTable;
    dsRacuni_plac: TDataSource;
    tblRacuniPlacano: TFloatField;
    tblPrijave: TFDTable;
    tblPrijave_gib: TFDTable;
    tblPrijaveOBRAT_ID: TFloatField;
    tblPrijavePRIJAVA_ID: TFloatField;
    tblPrijaveGOST_ID: TFloatField;
    tblPrijaveSKUPINA_ID: TFloatField;
    tblPrijaveTIP_GOST_ID: TFloatField;
    tblPrijaveREZERVACIJA_ID: TFloatField;
    tblPrijavePOSTAVKA_ID: TFloatField;
    tblPrijaveDAT_PRI: TDateTimeField;
    tblPrijaveDAT_ODH: TDateTimeField;
    tblPrijaveTIP_OBROK_P: TStringField;
    tblPrijaveTIP_OBROK_O: TStringField;
    tblPrijaveALI_ZASEDA_LEZ: TStringField;
    tblPrijaveOSEBA_ID: TFloatField;
    tblPrijavePRIJAVLJEN: TStringField;
    tblRacuni_storCENA_SIT: TFloatField;
    tblRacuni_storCENA_VLT: TFloatField;
    tblRacuniSobaGosta: TFloatField;
    tblRacuniHOTEL_PROST: TFloatField;
    tblRacuni_pomHOTEL_PROST: TFloatField;
    tblPrijave_gibPRIJAVA_ID: TFloatField;
    tblPrijave_gibPREMESTITEV_ID: TFloatField;
    tblPrijave_gibOBRAT_ID: TFloatField;
    tblPrijave_gibVRSTA_PROSTORA: TFloatField;
    tblPrijave_gibTIP_PROSTOR_ID: TFloatField;
    tblPrijave_gibPROSTOR_ID: TFloatField;
    tblPrijave_gibSTATUS: TStringField;
    tblPrijave_gibDAT_ZAC: TDateTimeField;
    tblPrijave_gibDAT_KON: TDateTimeField;
    tblPrijave_gibVRSTA_STORITVE: TFloatField;
    tblPrijave_gibSTORITEV_ID: TFloatField;
    tblPrijave_gibCENIK_AI: TFloatField;
    tblPrijave_gibCENA_SIT: TFloatField;
    tblPrijave_gibCENA_VLT: TFloatField;
    tblPrijave_gibJEZIKOVNA_SKUPINA: TFloatField;
    tblPrijave_gibVALUTA_ID: TFloatField;
    tblPrijave_gibPOPUST_ID: TFloatField;
    tblPrijave_gibPOPUST_ODS: TFloatField;
    tblPrijave_gibAG_POPUST_ID: TFloatField;
    tblPrijave_gibAG_POPUST_ODS: TFloatField;
    tblPrijave_gibDAT_PLACILO: TDateTimeField;
    tblPrijave_gibPRIJAVLJEN: TStringField;
    tblPrijave_gibKOLICINA: TFloatField;
    tblPrijave_gibIZPIS_DANE: TFloatField;
    tblPrijave_gibNAC_OBR_STORITEV: TFloatField;
    tblPrijave_gibRACUN_ID_PLACILO: TFloatField;
    tblPrijave_gibRACUN_ZAP_PLACILO: TFloatField;
    tblPrijave_gibPOGODBA_ID: TFloatField;
    wstblGosti: TwwTable;
    wstblGostiPrijavaGosta: TStringField;
    wstblGostiSkupinaGosta: TStringField;
    wstblGostiObratGosta: TStringField;
    wstblProstori: TwwTable;
    wstblProstoriOBRAT_ID: TFloatField;
    wstblProstoriVRSTA_PROSTORA: TFloatField;
    wstblProstoriPROSTOR_ID: TFloatField;
    wstblProstoriTIP_PROSTOR_ID: TFloatField;
    wstblProstoriSTATUS_PROSTOR: TFloatField;
    wstblProstoriNADSTROPJE: TFloatField;
    wstblProstoriOPIS_LEGE: TStringField;
    wstblProstoriOPREMA: TStringField;
    wstblProstoriBIVANJE: TFloatField;
    wstblProstoriTEL: TFloatField;
    wstblProstoriKAPACITETA: TFloatField;
    wstblProstoriNazivTipa: TStringField;
    wstblProstoriStevGostov: TIntegerField;
    wstblProstoriImeGosta: TStringField;
    wstblProstoriImeSkupine: TStringField;
    wstblPartner: TwwTable;
    wstblPartnerPARTNER_ID: TFloatField;
    wstblPartnerOCE_PARTNER_ID: TFloatField;
    wstblPartnerTIP_PARTNER: TFloatField;
    wstblPartnerNAZIV: TStringField;
    wstblPartnerNAS_ULICA: TStringField;
    wstblPartnerPOSTA_ID: TStringField;
    wstblPartnerNAZIVPOSTA: TStringField;
    wstblPartnerDAVCNASTEVILKA: TFloatField;
    wstblPartnerDRZAVA_ID: TFloatField;
    wstblPartnerOBCINA_ID: TFloatField;
    wstblPartnerZZZS_OE_IZP: TStringField;
    wstblPartnerTEL: TStringField;
    wstblPartnerFAX: TStringField;
    wstblPartnerKON_OSEBA: TStringField;
    wstblPartnerZIRO: TStringField;
    wstblPartnerSKLIC: TStringField;
    wstblPartnerRABAT: TFloatField;
    wstblPartnerNAC_OBRACUN: TFloatField;
    wstblPartnerPROVIZIJA: TFloatField;
    wstblPartnerKLAVZULA: TFloatField;
    wstblPartnerKONTO_DOB: TStringField;
    wstblPartnerKONTO_KUP: TStringField;
    wstblPartnerVRS_PROMET_DOB: TFloatField;
    wstblPartnerVRS_PROMET_KUP: TFloatField;
    wstblPartnerDOB_ROK_PLA: TFloatField;
    wstblPartnerKATEGORIJA_ID: TFloatField;
    wstblPartnerEMAIL: TStringField;
    wstblPartnerOPOMBA: TStringField;
    wstblPartnerNAZIVMEMO: TStringField;
    ListaRacunov: TwwLookupDialog;
    ListaGostov: TwwLookupDialog;
    ListaZasedenihSob: TwwLookupDialog;
    ListaPartner: TwwLookupDialog;
    tblRacuni_placRACUN_ID: TFloatField;
    tblRacuni_placRACUN_ZAP: TFloatField;
    tblRacuni_placPOZICIJA: TFloatField;
    tblRacuni_placTIP_PLACILO_ID: TFloatField;
    tblRacuni_placPARTNER_ID: TFloatField;
    tblRacuni_placSTEVILKA: TStringField;
    tblRacuni_placZNESEK: TFloatField;
    tblRacuni_placNETO_ZNESEK: TFloatField;
    tblRacuni_placPROVIZIJA: TFloatField;
    tblRacuni_placSTATUS: TFloatField;
    tblRacuni_placDATUM_PLAC: TDateTimeField;
    tblRacuni_placOBRAT_ID: TFloatField;
    tblRacuni_placOSEBA_ID: TFloatField;
    tblRacuni_placREZERVACIJA_ID: TFloatField;
    tblRacuni_placDEVIZNI_ZNESEK: TFloatField;
    tblRacuni_placVALUTA_ID: TFloatField;
    tblRacuniNazivPopusta_1: TStringField;
    tblRacuniNazivPopusta_2: TStringField;
    tblRacuniNazivPopusta_3: TStringField;
    tblRacuniNazivPopusta_4: TStringField;
    tblRacuniImeGosta: TStringField;
    tblRacuniBivaOd: TDateTimeField;
    tblRacuniBivaDo: TDateTimeField;
    wtblPopusti: TwwTable;
    dsRacuni: TDataSource;
    tblRacuni_storNazivStoritve: TStringField;
    tblRacuni_storZnesekStoritve: TFloatField;
    tblRacuni_placNazivPlacila: TStringField;
    wtblTip_placil: TwwTable;
    tblRacuni_placNazivPartnerja: TStringField;
    tblPrijave_gibOSEBA_ID: TFloatField;
    sqlPovezane_prij: TFDQuery;
    sqlPrijave_v_sobi: TFDQuery;
    sqlPrijave_v_sobiPRIJAVA_ID: TFloatField;
    wstblGostiGOST_ID: TFloatField;
    wstblGostiTIP_GOST: TStringField;
    wstblGostiSTALNOST: TStringField;
    wstblGostiNAZIV: TStringField;
    wstblGostiSPOL: TStringField;
    wstblGostiDAT_ROJSTVA: TDateTimeField;
    wstblGostiEMSO: TStringField;
    wstblGostiKRAJ_ROJSTVA: TStringField;
    wstblGostiNAS_ULICA: TStringField;
    wstblGostiNAS_POSTA: TStringField;
    wstblGostiNAS_KRAJ: TStringField;
    wstblGostiOBCINA_ID: TFloatField;
    wstblGostiDRZAVA_ID: TFloatField;
    wstblGostiPODJETJE: TStringField;
    wstblGostiPOKLIC_ID: TStringField;
    wstblGostiDEJAVNOST_ID: TStringField;
    wstblGostiSTOPNJA_IZOB: TFloatField;
    wstblGostiSTAN: TFloatField;
    wstblGostiTIP_OS_DOK: TStringField;
    wstblGostiID_OS_DOK: TStringField;
    wstblGostiIZD_OS_DOK: TStringField;
    wstblGostiDAT_IZD_OS_DOK: TDateTimeField;
    wstblGostiDAT_VELJ_OS_DOK: TDateTimeField;
    wstblGostiSPOROCILA: TStringField;
    wstblGostiINTERES: TFloatField;
    wstblGostiOPOMBA: TStringField;
    wstblGostiOznakaDrzave: TStringField;
    sqlStorVRacunu: TFDQuery;
    sqlStorVRacunuVRSTA_STORITVE: TFloatField;
    sqlStorVRacunuSTORITEV_ID: TFloatField;
    sqlStorVRacunuKOLICINA: TFloatField;
    sqlStorVRacunuCENA_SIT: TFloatField;
    sqlPrijave_v_skupini: TFDQuery;
    sqlPrijave_v_skupiniPRIJAVA_ID: TFloatField;
    dsPartner: TwwDataSource;
    wsqlRacuni: TFDQuery;
    wsqlRacuniRACUN_ID: TFloatField;
    wsqlRacuniRACUN_ZAP: TFloatField;
    wsqlRacuniPRIJAVA_ID: TFloatField;
    wsqlRacuniDATUM_RACUNA: TDateTimeField;
    wsqlRacuniSTATUS: TFloatField;
    wsqlRacuniHOTEL_PROST: TFloatField;
    wsqlRacuniOpis_zapored: TStringField;
    wsqlRacuniImeGosta: TStringField;
    wsqlRacuniOpis_status: TStringField;
    wsqlRacuniOpis_vrsta: TStringField;
    wsqlRacuniGOST_ID: TFloatField;
    tblRacuniJezikovnaSkupina: TIntegerField;
    tblRacuniValutaObracuna: TIntegerField;
    tblRacuni_placOznakaValute: TStringField;
    tblRacuni_storTARIFA_ID: TFloatField;
    tblRacuni_storDAVEK_PROC: TFloatField;
    tblRacuni_storVREDNOST_POPUSTA: TFloatField;
    sqlStorRacuna: TFDQuery;
    sqlStorRacunaVRSTA_STORITVE: TFloatField;
    sqlStorRacunaSTORITEV_ID: TFloatField;
    sqlStorRacunaKOLICINA: TFloatField;
    sqlStorRacunaCENA_SIT: TFloatField;
    sqlStorRacunaCENA_TAKSE: TFloatField;
    sqlStorRacunaPOZICIJA: TFloatField;
    tblRacuni_storCENIK_AI: TFloatField;
    tblRacuniTIP_PLACILO_ID: TFloatField;
    tblRacuniOpisRac_Dob: TStringField;
    tblRacuni_pomTIP_PLACILO_ID: TFloatField;
    tblRacuniStatusPopusta_1: TIntegerField;
    tblRacuniStatusPopusta_2: TIntegerField;
    tblRacuniStatusPopusta_3: TIntegerField;
    tblRacuniStatusPopusta_4: TIntegerField;
    tblRacuni_storDATUM: TDateTimeField;
    procedure DataModuleCreate(Sender: TObject);
    procedure tblRacuni_storCalcFields(DataSet: TDataSet);
    procedure tblRacuniCalcFields(DataSet: TDataSet);
    procedure wstblGostiCalcFields(DataSet: TDataSet);
    procedure wstblProstoriCalcFields(DataSet: TDataSet);
    procedure ListaRacunovInitDialog(Dialog: TwwLookupDlg);
    procedure ListaZasedenihSobInitDialog(Dialog: TwwLookupDlg);
    procedure ListaPartnerInitDialog(Dialog: TwwLookupDlg);
    procedure IzracunajSkupajStoritve;
    procedure IzracunajSkupajPlacila;
    procedure IzracunVrednostiPopusta;
    procedure DolociZnesekSkupajRacuna;
    procedure tblRacuni_placCalcFields(DataSet: TDataSet);
    procedure tblRacuniPostError(DataSet: TDataSet; E: EDatabaseError;
      var Action: TDataAction);
    procedure tblRacuniNewRecord(DataSet: TDataSet);
    procedure ListaGostovInitDialog(Dialog: TwwLookupDlg);
    procedure wsqlRacuniCalcFields(DataSet: TDataSet);
    procedure ListaGostovUserButton1Click(Sender: TObject;
      LookupTable: TDataSet);
    procedure ListaGostovUserButton2Click(Sender: TObject;
      LookupTable: TDataSet);
  private
    { private declarations }
    FTekociObrat : Integer;
    Oblika : integer;

  public
    { public declarations }
    TekocaOseba : LongInt;
    ImeTekoceOsebe : String;
    SeznamObratov : TStringList;

    Hotelski_prosti : LongInt;  { 0-hotelski racun; 1-prosti racun; 2-zunanji }
    PrviRacun : boolean;
    Predplacilo : boolean;
    ZaporedniRacun,TipRacuna : LongInt;
    Sostanovalci : boolean;
    StSkupine,StRezerv,Dni_gostov : LongInt;

    OdjaviGosta : boolean;
    Prijava_id_odjavi : LongInt;

    Deljeni : boolean;
    StRacuna_1,StRacuna_2 : LongInt;
    Bookmark_1,Bookmark_2 : TBookmarkStr;
    ImeGosta_1,ImeGosta_2 : String;

    SkupajStoritve,SkupajDajatve,SkupajPlacila : Double;

    DeviznaCena : boolean;
    Valuta_id : integer;
    OznakaValute : string;
    Tecaj : Double;
    {CurrZavezanec : integer;}

    KolikoPTT,VredPTT : Double;

    property TekociObrat:Integer read FTekociObrat write FTekociObrat;
    procedure KreirajSeznamObratov;
    function PozicijaObrata(Obrat:Integer):Integer;
    function SifraObrataIzPozicije(Pozicija:Integer):Integer;

    function IzberiRacun(ID : LongInt; var Racun,Zapored : LongInt;
                                       var Hotel_prost : LongInt) : boolean;
    function IzberiPartnerja(Tip : LongInt; var Partner : LongInt) : boolean;
    function H_P_Racuna(Racun : LongInt) : LongInt;
    function StatusRacuna(Racun,Zapored : LongInt) : LongInt;
    function PrijavaJePovezana(Prijava : LongInt) : boolean;
    function PrijavaJeNosilec(Prijava : LongInt) : boolean;
    procedure VpisiPovezavo(Racun,Prijava : LongInt);
    function NovaPozicija_gib(Prijava : Integer)  : Integer;
    function NovaPozicija(Racun,Zapored:Integer):Integer;
    procedure VpisiStoritevPrijavi(Vrsta,Stor_id,Cen_AI : LongInt;
                                   Kolicina,Cena : Double;
                                   R_id,R_zap : LongInt);
    procedure BrisiStoritevPrijave(Prijava, Vrsta, Storitev : LongInt;
                                   Kolicina,Cena : Double);
    procedure PostaviStoritvePrijaveVRacun(Prijava : LongInt; Prvi_vpis,Up_down : boolean);
    function StatusPopustaOK(VrstaStor,StatPop : integer) : boolean;
  end;

var
  dmOdjava : TdmOdjava;
  ReadOnly : boolean;
  Preracunaj : boolean;

procedure IzvediPreracun(OK : boolean);
function NazivGosta_prijava(Prijava : LongInt) : string;
function StevilkaSobeGosta(Prijava : LongInt) : LongInt;
function Tolarska_Cena(Cena_VLT : Double; Valuta : LongInt) : Double;
function Devizna_Cena(Cena_SIT : Double; Valuta : LongInt) : Double;

implementation

uses
  IniFiles, AppGlob, DataStor_Cenik, DataProstori, DataSQL, OdjavaGlob, 
  Global_params, FormOdjava, DataTecaji, DialogGosti, DataGosti;

{$R *.DFM}

procedure TdmOdjava.KreirajSeznamObratov;
var
  TipSTRM,OceObrat : Integer;
begin
  TekociObrat := 1;
  OceObrat := 1;
  TipSTRM := 14;

  if IniFileName<>'' then
    with TIniFile.Create(IniFileName) do
      begin
        TekociObrat := ReadInteger('PARAMETRI','TekociObrat',1);
        OceObrat    := ReadInteger('PARAMETRI','OceObrat',1);
        TipSTRM     := ReadInteger('PARAMETRI','TipSTRM',14);
        Free;
      end;

  SeznamObratov := TStringList.Create;
  SeznamObratov.Clear;
  dmSQL.Query('select STR_MESTO_ID,NAZIV from STR_MESTO ' +
               'where TIP_STR_MESTO='+IntToStr(TipSTRM) +
                ' and OCE_STR_MESTO_ID='+IntToStr(OceObrat), 'dbRecepc');

  while not dmSQL.SQL.EOF do
    begin
      SeznamObratov.AddObject(dmSQL.SQL.FieldByName('NAZIV').AsString,
                              Pointer(dmSQL.SQL.FieldByName('STR_MESTO_ID').AsInteger));
      dmSQL.SQL.Next;
    end;
end;

function TdmOdjava.PozicijaObrata(Obrat:Integer):Integer;
var
  I : integer;
begin
  Result := -1;
  for I:=0 to SeznamObratov.Count-1 do
    if Integer(SeznamObratov.Objects[I])=Obrat then
      begin
        Result := I;
        Exit;
      end;
end;

function TdmOdjava.SifraObrataIzPozicije(Pozicija:Integer):Integer;
begin
  if (Pozicija<0) or (Pozicija>=SeznamObratov.Count) then
    Pozicija := 0;
  if SeznamObratov.Count=0 then
    Result := 0
  else
    Result := Integer(SeznamObratov.Objects[Pozicija]);
end;

procedure TdmOdjava.DataModuleCreate(Sender: TObject);
begin
  wtblPopusti.Open;

  tblPrijave.Open;
  tblPrijave_gib.Open;

  tblRacuni.Open;
  tblRacuni_pom.Open;
  tblRacuni_stor.Open;
  wtblTip_placil.Open;
  tblRacuni_plac.Open;

  wstblGosti.Open;
  wstblProstori.Open;
  wstblPartner.Open;

  KreirajSeznamObratov;
end;

procedure IzvediPreracun(OK : boolean);
begin
  {Preracunaj := true;}
  Preracunaj := OK;
  dmOdjava.tblRacuni.AutoCalcFields := OK;
  dmOdjava.tblRacuni_stor.AutoCalcFields := OK;
  dmOdjava.tblRacuni_plac.AutoCalcFields := OK;
end;

function NazivGosta(Sifra : LongInt) : string;
begin
  Result := '';
  try
    dmSQL.Query('select NAZIV from GOST where GOST_ID='+IntToStr(Sifra), 'dbRecepc');
    if not dmSQL.Prazno then
      Result := dmSQL.SQL.FieldByName('NAZIV').AsString;
  except
  end;
end;

function NazivGosta_prijava(Prijava : LongInt) : string;
begin
  Result := '';
  with dmOdjava do
    try
      dmSQL.Query('select GOST.NAZIV from PRIJAVA,GOST where PRIJAVA.GOST_ID=GOST.GOST_ID and PRIJAVA.OBRAT_ID='+
                   IntToStr(TekociObrat)+' and PRIJAVA.PRIJAVA_ID='+IntToStr(Prijava), 'dbRecepc');
      if not dmSQL.Prazno then
        Result := dmSQL.SQL.FieldByName('NAZIV').AsString;
    except
    end;
end;

function OznakaDrzave(Sifra : LongInt) : string;
begin
  Result := '';
  try
    dmSQL.Query('select OZNAKA from DRZAVA where DRZAVA_ID='+IntToStr(Sifra), 'dbRecepc');
    if not dmSQL.Prazno then
      Result := dmSQL.SQL.FieldByName('OZNAKA').AsString;
  except
  end;
end;

function NazivParterja(Sifra : LongInt) : string;
begin
  Result := '';
  try
    dmSQL.Query('select NAZIV from PARTNER where PARTNER_ID='+IntToStr(Sifra), 'dbRecepc');
    if not dmSQL.Prazno then
      Result := dmSQL.SQL.FieldByName('NAZIV').AsString;
  except
  end;
end;

function NazivPopusta(Sifra : LongInt; var Stat : LongInt) : string;
begin
  Result := '';
  Stat := 0;
  try
    dmSQL.Query('select NAZIV,STATUS from POPUST where POPUST_ID='+IntToStr(Sifra), 'dbRecepc');
    if not dmSQL.Prazno then begin
      Result := dmSQL.SQL.FieldByName('NAZIV').AsString;
      Stat :=   dmSQL.SQL.FieldByName('STATUS').AsInteger;
    end;
  except
  end;
end;

function NazivPlacila(Sifra : LongInt) : string;
begin
  Result := '';
  try
    dmSQL.Query('select TIP_PLACILO from PLACILO where TIP_PLACILO_ID='+IntToStr(Sifra), 'dbRecepc');
    if not dmSQL.Prazno then
      Result := dmSQL.SQL.FieldByName('TIP_PLACILO').AsString;
  except
  end;
end;

function NazivObrata(Sifra : LongInt) : string;
begin
  Result := '';
  try
    dmSQL.Query('select NAZIV from STR_MESTO where STR_MESTO_ID='+IntToStr(Sifra), 'dbRecepc');
    if not dmSQL.Prazno then
      Result := dmSQL.SQL.FieldByName('NAZIV').AsString;
  except
  end;
end;

function StevilkaSobeGosta(Prijava : LongInt) : LongInt;
begin
  Result := 0;
  try
    dmSQL.Query('select PROSTOR_ID from PREMESTITEV where STATUS='+#39+'A'+#39+
                ' and VRSTA_STORITVE=3 and PRIJAVA_ID='+IntToStr(Prijava), 'dbRecepc');
    if not dmSQL.Prazno then
      Result := dmSQL.SQL.FieldByName('PROSTOR_ID').AsInteger;
  except
  end;
end;

procedure DolociSobo_JS_Vauto(Prijava : LongInt; var Soba,JS,Valuta : LongInt);
begin
  Soba := 0;
  JS := 0;
  Valuta := 0;

  try
    dmSQL.Query('select PROSTOR_ID,JEZIKOVNA_SKUPINA,VALUTA_ID from PREMESTITEV ' +
                ' where STATUS='+#39+'A'+#39+
                  ' and VRSTA_STORITVE=3 and PRIJAVA_ID='+IntToStr(Prijava), 'dbRecepc');
    if not dmSQL.Prazno then begin
      Soba   := dmSQL.SQL.FieldByName('PROSTOR_ID').AsInteger;
      JS     := dmSQL.SQL.FieldByName('JEZIKOVNA_SKUPINA').AsInteger;
      Valuta := dmSQL.SQL.FieldByName('VALUTA_ID').AsInteger;
    end;
  except
  end;
end;

procedure DolociObdobjeBivanja(Prijava : LongInt;
                               var BivaOd,BivaDo : TDateTime);
begin
  BivaOd := 0;
  BivaDo := 0;
  with dmOdjava do
    try
      dmSQL.Query('select DAT_PRI,DAT_ODH from PRIJAVA where OBRAT_ID='+
                   IntToStr(TekociObrat)+' and PRIJAVA_ID='+IntToStr(Prijava), 'dbRecepc');
      if not dmSQL.Prazno then begin
        BivaOd := dmSQL.SQL.FieldByName('DAT_PRI').AsDateTime;
        BivaDo := dmSQL.SQL.FieldByName('DAT_ODH').AsDateTime;
      end;
    except
    end;
end;

function Tolarska_Cena(Cena_VLT : Double; Valuta : LongInt) : Double;
begin
  Result := 0;
  with dmOdjava do
    try
      if Valuta = Valuta_id then
        Result := Cena_VLT * Tecaj
      else
        Result := Cena_VLT * dmTecaji.VrniTec(Date,1, Valuta);
    except
    end;
end;

function Devizna_Cena(Cena_SIT : Double; Valuta : LongInt) : Double;
var
  Tec : Double;
begin
  Result := 0;
  with dmOdjava do
    try
      if Valuta = Valuta_id then
        Tec := Tecaj
      else
        Tec := dmTecaji.VrniTec(Date,1, Valuta);

      if Tec <> 0 then
        Result := Cena_SIT / Tec;
    except
    end;
end;
{--------------------------------------------------------------}

function TdmOdjava.StatusPopustaOK(VrstaStor,StatPop : integer) : boolean;
begin
  Result := VrstaStor = StatPop;
end;


procedure ZnesekProcPopusta(var znesP1,znesP2,znesP3,znesP4 : Double);
var
  Znesek, Z_P1,Z_P2,Z_P3,Z_P4 : Double;
begin
  dmOdjava.SkupajDajatve := 0;
  znesP1:=0;  znesP2:=0;  znesP3:=0;  znesP4:=0;

  with dmOdjava do
    try
      dmSQL.Query('select VRSTA_STORITVE,KOLICINA,CENA_SIT,CENA_TAKSE from RACUN_STORITVE ' +
                   'where RACUN_ID='+IntToStr(tblRacuniRACUN_ID.AsInteger)+
                    ' and RACUN_ZAP='+IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                    ' and VRSTA_STORITVE>='+IntToStr(Bivanje), 'dbRecepc');
                    {' and (VRSTA_STORITVE='+IntToStr(Bivanje)+
                     ' or  VRSTA_STORITVE='+IntToStr(Dajatve)+')', 'dbRecepc');}

      while not dmSQL.SQL.Eof do begin
        if dmSQL.SQL.FieldByName('VRSTA_STORITVE').AsInteger = Bivanje then
          SkupajDajatve := SkupajDajatve + (dmSQL.SQL.FieldByName('CENA_TAKSE').AsFloat *
                                            dmSQL.SQL.FieldByName('KOLICINA').AsFloat)
        else if dmSQL.SQL.FieldByName('VRSTA_STORITVE').AsInteger = Dajatve then
          SkupajDajatve := SkupajDajatve + (dmSQL.SQL.FieldByName('CENA_SIT').AsFloat *
                                            dmSQL.SQL.FieldByName('KOLICINA').AsFloat);


        if dmSQL.SQL.FieldByName('VRSTA_STORITVE').AsInteger <> Dajatve then begin
          Znesek := (dmSQL.SQL.FieldByName('CENA_SIT').AsFloat - dmSQL.SQL.FieldByName('CENA_TAKSE').AsFloat) *
                    dmSQL.SQL.FieldByName('KOLICINA').AsFloat;

          if StatusPopustaOK(dmSQL.SQL.FieldByName('VRSTA_STORITVE').AsInteger,
                             tblRacuniStatusPopusta_1.AsInteger) then
            Z_P1 := Znesek / 100 * tblRacuniPROC_POPUST_1.AsFloat
          else
            Z_P1 := 0;

          Znesek := Znesek - Z_P1;
          if StatusPopustaOK(dmSQL.SQL.FieldByName('VRSTA_STORITVE').AsInteger,
                             tblRacuniStatusPopusta_2.AsInteger) then
            Z_P2 := Znesek / 100 * tblRacuniPROC_POPUST_2.AsFloat
          else
            Z_P2 := 0;

          Znesek := Znesek - Z_P2;
          if StatusPopustaOK(dmSQL.SQL.FieldByName('VRSTA_STORITVE').AsInteger,
                             tblRacuniStatusPopusta_3.AsInteger) then
            Z_P3 := Znesek / 100 * tblRacuniPROC_POPUST_3.AsFloat
          else
            Z_P3 := 0;

          Znesek := Znesek - Z_P3;
          if StatusPopustaOK(dmSQL.SQL.FieldByName('VRSTA_STORITVE').AsInteger,
                             tblRacuniStatusPopusta_4.AsInteger) then
            Z_P4 := Znesek / 100 * tblRacuniPROC_POPUST_4.AsFloat
          else
            Z_P4 := 0;

          znesP1 := znesP1 + ZaokroziSIT(Z_P1);
          znesP2 := znesP2 + ZaokroziSIT(Z_P2);
          znesP3 := znesP3 + ZaokroziSIT(Z_P3);
          znesP4 := znesP4 + ZaokroziSIT(Z_P4);
        end;

        dmSQL.SQL.Next;
      end;

      {ZnesP1 := ZaokroziSIT(znesP1);
      znesP2 := ZaokroziSIT(znesP2);
      znesP3 := ZaokroziSIT(znesP3);
      znesP4 := ZaokroziSIT(znesP4);}
    except
    end;
end;

procedure TdmOdjava.IzracunVrednostiPopusta;
var
  Z_P1,Z_P2,Z_P3,Z_P4 : Double;
begin
  ZnesekProcPopusta(Z_P1,Z_P2,Z_P3,Z_P4);

  tblRacuniVRED_DAJATEV.AsFloat := SkupajDajatve;

  tblRacuniVR_PROC_POPUST_1.AsFloat := Z_P1;
  tblRacuniVR_PROC_POPUST_2.AsFloat := Z_P2;
  tblRacuniVR_PROC_POPUST_3.AsFloat := Z_P3;
  IzvediPreracun(true);
  tblRacuniVR_PROC_POPUST_4.AsFloat := Z_P4;
end;

procedure TdmOdjava.DolociZnesekSkupajRacuna;
begin
  if (tblRacuni.State = dsEdit) then begin
    IzvediPreracun(false);
    IzracunVrednostiPopusta;

    IzvediPreracun(false);
    tblRacuniZNESEK_RACUNA.Value := tblRacuniVmesZn_Pop_4.AsFloat +
                                    tblRacuniSTARI_DOLG.AsFloat;
    IzvediPreracun(true);
    tblRacuniDOLG_RACUNA.Value := tblRacuniZNESEK_RACUNA.AsFloat -
                                  tblRacuniPlacano.AsFloat;
    tblRacuniZNESEK_RACUNA.Value := tblRacuniVmesZn_Pop_4.AsFloat +
                                    tblRacuniSTARI_DOLG.AsFloat;
  end;
end;

{--------------------------------------------------------------}

procedure TdmOdjava.IzracunajSkupajStoritve;
begin
  SkupajStoritve := 0;
  try
    dmSQL.Query('select SUM(KOLICINA*CENA_SIT) as ZNESEK from RACUN_STORITVE where RACUN_ID='+
                 IntToStr(tblRacuniRACUN_ID.AsInteger)+' and RACUN_ZAP='+
                 IntToStr(tblRacuniRACUN_ZAP.AsInteger), 'dbRecepc');
    if not dmSQL.Prazno then
      SkupajStoritve := ZaokroziSIT(dmSQL.SQL.FieldByName('ZNESEK').AsFloat);
  except
  end;
end;

procedure TdmOdjava.IzracunajSkupajPlacila;
begin
  SkupajPlacila := 0;
  try
    dmSQL.Query('select SUM(ZNESEK) as ZNESEK from RACUNI_PLACILA where RACUN_ID='+
                 IntToStr(tblRacuniRACUN_ID.AsInteger)+' and RACUN_ZAP='+
                 IntToStr(tblRacuniRACUN_ZAP.AsInteger), 'dbRecepc');
    if not dmSQL.Prazno then
      SkupajPlacila := dmSQL.SQL.FieldByName('ZNESEK').AsFloat;
  except
  end;
end;

procedure TdmOdjava.tblRacuniCalcFields(DataSet: TDataSet);
var
  B_Od,B_Do : TDateTime;
  Soba,JS,Valuta,Stat : LongInt;
begin
  if Preracunaj then begin
    if tblRacuni['TIP_PLACILO_ID']=1 then
      tblRacuni['OpisRac_Dob'] := 'DOBAVNICA'
    else if tblRacuni['TIP_PLACILO_ID']=0 then
      tblRacuni['OpisRac_Dob'] := '    RAÈUN'
    else
      tblRacuni['OpisRac_Dob'] := '';

    if tblRacuniGOST_ID.Value <> 0 then
      tblRacuni['ImeGosta'] := NazivGosta(tblRacuni['GOST_ID']);

    if tblRacuni.State in [dsInsert,dsBrowse,dsCalcFields] then begin
      if tblRacuniPRIJAVA_ID.Value <> 0 then begin
        DolociSobo_JS_Vauto(tblRacuni['PRIJAVA_ID'], Soba,JS,Valuta);
        tblRacuni['SobaGosta'] := Soba;
        tblRacuni['JezikovnaSkupina'] := JS;
        tblRacuni['ValutaObracuna'] := Valuta;

        {tblRacuni['SobaGosta'] := StevilkaSobeGosta(tblRacuni['PRIJAVA_ID']);}
      end;
      if tblRacuniPRIJAVA_ID.Value <> 0 then begin
        DolociObdobjeBivanja(tblRacuni['PRIJAVA_ID'], B_Od,B_Do);
        tblRacuniBivaOd.Value := B_Od;
        tblRacuniBivaDo.Value := B_Do;
      end
      else begin
        tblRacuniBivaOd.Value := tblRacuniDATUM_OD.Value;
        tblRacuniBivaDo.Value := tblRacuniDATUM_OD.Value;
      end
    end;

    if tblRacuni.State in [dsEdit,dsBrowse,dsCalcFields] then begin
      if tblRacuniPOPUST_ID_1.Value <> 0 then begin
        tblRacuni['NazivPopusta_1'] := NazivPopusta(tblRacuni['POPUST_ID_1'],Stat);
        tblRacuni['StatusPopusta_1']:= Stat;
      end;
      if tblRacuniPOPUST_ID_2.Value <> 0 then begin
        tblRacuni['NazivPopusta_2'] := NazivPopusta(tblRacuni['POPUST_ID_2'],Stat);
        tblRacuni['StatusPopusta_2']:= Stat;
      end;
      if tblRacuniPOPUST_ID_3.Value <> 0 then begin
        tblRacuni['NazivPopusta_3'] := NazivPopusta(tblRacuni['POPUST_ID_3'],Stat);
        tblRacuni['StatusPopusta_3']:= Stat;
      end;
      if tblRacuniPOPUST_ID_4.Value <> 0 then begin
        tblRacuni['NazivPopusta_4'] := NazivPopusta(tblRacuni['POPUST_ID_4'],Stat);
        tblRacuni['StatusPopusta_4']:= Stat;
      end;


      tblRacuniSkupajStoritve.AsFloat:= SkupajStoritve;

      tblRacuniVmesZn_Pop_1.Value := tblRacuniSkupajStoritve.AsFloat -
                                     tblRacuniVR_PROC_POPUST_1.AsFloat -
                                     tblRacuniZNESEK_POPUST_1.AsFloat;
      tblRacuniVmesZn_Pop_2.Value := tblRacuniVmesZn_Pop_1.AsFloat -
                                     tblRacuniVR_PROC_POPUST_2.AsFloat -
                                     tblRacuniZNESEK_POPUST_2.AsFloat;
      tblRacuniVmesZn_Pop_3.Value := tblRacuniVmesZn_Pop_2.AsFloat -
                                     tblRacuniVR_PROC_POPUST_3.AsFloat -
                                     tblRacuniZNESEK_POPUST_3.AsFloat;
      tblRacuniVmesZn_Pop_4.Value := tblRacuniVmesZn_Pop_3.AsFloat -
                                     tblRacuniVR_PROC_POPUST_4.AsFloat -
                                     tblRacuniZNESEK_POPUST_4.AsFloat;

      tblRacuniPlacano.AsFloat:= SkupajPlacila;

    end;
  end;
end;

procedure TdmOdjava.tblRacuni_storCalcFields(DataSet: TDataSet);
begin
  if Preracunaj then begin
    tblRacuni_stor['NazivStoritve'] := NazivStoritve(tblRacuni_storVRSTA_STORITVE.AsInteger,
                                                     tblRacuni_storSTORITEV_ID.AsInteger);

    tblRacuni_stor['ZnesekStoritve'] := ZaokroziSIT(tblRacuni_stor['KOLICINA'] *
                                                    tblRacuni_stor['CENA_SIT']);
  end;
end;

procedure TdmOdjava.tblRacuni_placCalcFields(DataSet: TDataSet);
begin
  if Preracunaj then begin
    if tblRacuni_plac['TIP_PLACILO_ID'] <> NULL then
      tblRacuni_plac['NazivPlacila'] := NazivPlacila(tblRacuni_plac['TIP_PLACILO_ID']);
    {if tblRacuni_plac['PARTNER_ID'] <> NULL then}
    if tblRacuni_placPARTNER_ID.AsInteger <> 0 then
      tblRacuni_plac['NazivPartnerja'] := NazivParterja(tblRacuni_plac['PARTNER_ID']);

    if (tblRacuni_placVALUTA_ID.AsInteger = 0) OR
       (tblRacuni_placVALUTA_ID.AsInteger = SifraTolar) then
      tblRacuni_placOznakaValute.AsString := 'SIT'
    else
      tblRacuni_placOznakaValute.AsString := dmTecaji.VrniOznakoValute(tblRacuni_placVALUTA_ID.AsInteger);
  end;
end;

{------------------ Lista gostov ----------------------------}
procedure TdmOdjava.wstblGostiCalcFields(DataSet: TDataSet);
var
  Partner,Obrat : string;
  Prijava_id,Obrat_id,Partner_id : LongInt;
begin
  if (wstblGosti.State in [dsEdit,dsBrowse,dsCalcFields]) then begin

    wstblGosti['OznakaDrzave'] := OznakaDrzave(wstblGostiDRZAVA_ID.AsInteger);

    dmSQL.Query('select PRIJAVA_ID,OBRAT_ID,SKUPINA_ID from PRIJAVA where PRIJAVLJEN='+#39+'D'+#39+
                ' and GOST_ID='+IntToStr(wstblGosti['GOST_ID']), 'dbRecepc');

    if (not dmSQL.Prazno) then begin
      Prijava_id := dmSQL.SQL.FieldByName('PRIJAVA_ID').AsInteger;
      Obrat_id   := dmSQL.SQL.FieldByName('OBRAT_ID').AsInteger;
      Partner_id := dmSQL.SQL.FieldByName('SKUPINA_ID').AsInteger;

      if Partner_id <> 0 then
        Partner := NazivParterja(Partner_id)
      else
        Partner := '';

      if Obrat_id <> TekociObrat then
        Obrat := NazivObrata(Obrat_id)
      else
        Obrat := '';

      wstblGosti['PrijavaGosta'] := 'da  ' + IntToStr(StevilkaSobeGosta(Prijava_id));
      wstblGosti['SkupinaGosta'] := Partner;
      wstblGosti['ObratGosta'] := Obrat;
    end
    else begin
      wstblGosti['PrijavaGosta'] := 'ne';
      wstblGosti['SkupinaGosta'] := '';
      wstblGosti['ObratGosta'] := '';
    end;
  end;
end;

{------------------ Lista zasedenih sob ----------------------------}
procedure TdmOdjava.ListaZasedenihSobInitDialog(Dialog: TwwLookupDlg);
begin
  Dialog.wwDBGrid1.Font.Size:=10;
  Dialog.wwDBGrid1.Font.Style:=[];

  Dialog.wwDBGrid1.TitleFont.Size:=10;
  Dialog.wwDBGrid1.TitleFont.Style:=[];

  Dialog.wwIncrementalSearch1.Font.Size:=10;
  Dialog.wwIncrementalSearch1.Font.Style:=[];

  Dialog.SearchCharacterLabel.Font.Size:=10;
  Dialog.SearchCharacterLabel.Font.Style:=[];

  wstblProstori.IndexFieldNames := 'OBRAT_ID;VRSTA_PROSTORA;STATUS_PROSTOR;PROSTOR_ID';
  wstblProstori.SetRange([TekociObrat,0,1],[TekociObrat,0,1]);
end;

procedure TdmOdjava.wstblProstoriCalcFields(DataSet: TDataSet);
var
  Partner : string;
  StG : LongInt;
  Gost_id,Partner_id : LongInt;
begin
  if (wstblProstori.State in [dsEdit,dsBrowse,dsCalcFields]) then begin

    StG := 0;
    wstblProstori['NazivTipa'] := NazivTipaProstora(TekociObrat,
                                                    wstblProstoriVRSTA_PROSTORA.AsInteger,
                                                    wstblProstoriTIP_PROSTOR_ID.AsInteger);
    wstblProstori['StevGostov'] := StG;
    wstblProstori['ImeGosta'] := '';
    wstblProstori['ImeSkupine'] := '';

    sqlPrijave_v_sobi.Close;
    sqlPrijave_v_sobi.paramByName('Obrat').AsInteger:=TekociObrat;
    sqlPrijave_v_sobi.paramByName('Soba').AsInteger:=wstblProstori['PROSTOR_ID'];
    sqlPrijave_v_sobi.Open;

    while not sqlPrijave_v_sobi.EOF do begin
      Inc(StG);

      if StG = 1 then begin
        dmSQL.Query('select GOST_ID,SKUPINA_ID from PRIJAVA where OBRAT_ID='+IntToStr(TekociObrat)+
                    ' and PRIJAVA_ID='+IntToStr(sqlPrijave_v_sobiPRIJAVA_ID.AsInteger), 'dbRecepc');
        if (not dmSQL.Prazno) then begin
          Gost_id    := dmSQL.SQL.FieldByName('GOST_ID').AsInteger;
          Partner_id := dmSQL.SQL.FieldByName('SKUPINA_ID').AsInteger;

          if Partner_id <> 0 then
            Partner := NazivParterja(Partner_id)
          else
            Partner := '';

          wstblProstori['ImeGosta'] := NazivGosta(Gost_id);
          wstblProstori['ImeSkupine'] := Partner;
        end;
      end;

      sqlPrijave_v_sobi.Next;
    end;

    wstblProstori['StevGostov'] := StG;
  end;
end;

{------------------ Lista racunov ----------------------------}
procedure TdmOdjava.wsqlRacuniCalcFields(DataSet: TDataSet);
begin
  if wsqlRacuniGOST_ID.AsInteger <> 0 then
    wsqlRacuni['ImeGosta'] := NazivGosta(wsqlRacuniGOST_ID.AsInteger);

  case wsqlRacuniRACUN_ZAP.AsInteger of
    0 :  wsqlRacuni['Opis_zapored'] := 'konèni'
    else wsqlRacuni['Opis_zapored'] := IntToStr(wsqlRacuni['RACUN_ZAP']) + '. vmesni';
  end;

  case wsqlRacuniSTATUS.AsInteger of
    0 : wsqlRacuni['Opis_status'] := 'odprt';
    1 : wsqlRacuni['Opis_status'] := 'izpisan';
    2 : wsqlRacuni['Opis_status'] := 'zakljuèen';
    3 : wsqlRacuni['Opis_status'] := 'storno';
    4 : wsqlRacuni['Opis_status'] := 'MIROVANJE';
  end;

  case wsqlRacuniHOTEL_PROST.AsInteger of
    0 : wsqlRacuni['Opis_vrsta'] := 'hotelski';
    1 : wsqlRacuni['Opis_vrsta'] := 'prosti';
    2 : wsqlRacuni['Opis_vrsta'] := 'zunanji';
  end;
end;

function TdmOdjava.IzberiRacun(ID : LongInt;
                               var Racun,Zapored : LongInt;
                               var Hotel_prost : LongInt) : boolean;
var
  {DatumUraStr : string;}
  DatumUra : TDateTime;
begin
  DatumUra := Date+EncodeTime(5,0,0,0);
  {DateTimeToString(DatumUraStr, 'dd.mm.yyyy hh:nn:ss' , Date+EncodeTime(5,0,0,0));}

  with ListaRacunov do begin
    Oblika := ID;

    wsqlRacuni.Close;
    {wsqlRacuni.paramByName('Obrat').AsInteger:=TekociObrat;}
    wsqlRacuni.SQL.Clear;
    case Oblika of
      1 : wsqlRacuni.SQL.Add('select RACUN_ID, RACUN_ZAP, GOST_ID, PRIJAVA_ID, '+
                                    'DATUM_RACUNA, STATUS, HOTEL_PROST'+
                              ' from RACUNI '+
                             ' where OBRAT_ID = '+IntToStr(TekociObrat) +
                               ' and ((STATUS = 1) or '+
                                     '((STATUS = 4) and '+
                                      '(DATUM_RACUNA>='+FormatSQLDateTime(DatumUra) + ')))'+
                             ' order by RACUN_ID');
      2 : wsqlRacuni.SQL.Add('select RACUN_ID, RACUN_ZAP, GOST_ID, PRIJAVA_ID, '+
                                    'DATUM_RACUNA, STATUS, HOTEL_PROST'+
                              ' from RACUNI '+
                             ' where OBRAT_ID = ' + IntToStr(TekociObrat) +
                             ' order by RACUN_ID');
      4 : wsqlRacuni.SQL.Add('select RACUN_ID, RACUN_ZAP, GOST_ID, PRIJAVA_ID, '+
                                    'DATUM_RACUNA, STATUS, HOTEL_PROST'+
                              ' from RACUNI '+
                             ' where OBRAT_ID = '+IntToStr(TekociObrat) +
                               ' and STATUS = 4'+
                             ' order by RACUN_ID');
    end;
    wsqlRacuni.Open;


    if Execute AND (wsqlRacuniRACUN_ID.Value <> 0) then begin
      Racun := wsqlRacuni['RACUN_ID'];
      Zapored := wsqlRacuni['RACUN_ZAP'];
      Hotel_prost := wsqlRacuni['HOTEL_PROST'];
      Result := true;
    end
    else begin
      Racun := 0;
      Zapored := 0;
      Hotel_prost := 0;
      Result := false;
    end;
  end;
end;

procedure TdmOdjava.ListaRacunovInitDialog(Dialog: TwwLookupDlg);
begin
  Dialog.wwDBGrid1.Font.Size:=10;
  Dialog.wwDBGrid1.Font.Style:=[];

  Dialog.wwDBGrid1.TitleFont.Size:=10;
  Dialog.wwDBGrid1.TitleFont.Style:=[];

  Dialog.wwIncrementalSearch1.Font.Size:=10;
  Dialog.wwIncrementalSearch1.Font.Style:=[];

  Dialog.SearchCharacterLabel.Font.Size:=10;
  Dialog.SearchCharacterLabel.Font.Style:=[];

  case Oblika of
    1 : begin
          Dialog.Caption := 'Storniranje raèuna';
        end;
    2 : begin
          Dialog.Caption := 'Pregled raèunov';
        end;
    4 : begin
          Dialog.Caption := 'Pregled raèunov v mirovanju';
        end;
  end;
end;

{------------------ Lista partnerjev ----------------------------}
function TdmOdjava.IzberiPartnerja(Tip : LongInt; var Partner : LongInt) : boolean;
begin
  with ListaPartner do begin
    Oblika := Tip;

    if Oblika = TipKreditor_prm then begin
      wstblPartner.IndexFieldNames := 'TIP_PARTNER;NAZIV';
      wstblPartner.SetRange([Oblika],[Oblika]);
    end
    else
      wstblPartner.IndexFieldNames := 'NAZIV';

    wstblPartner.Refresh;
    if Execute AND (wstblPartnerPARTNER_ID.Value <> 0) then begin
      Partner := wstblPartner['PARTNER_ID'];
      Result := true;
    end
    else begin
      Partner := 0;
      Result := false;
    end;

    {wstblPartner.CancelRange;}
  end;
end;


procedure TdmOdjava.ListaPartnerInitDialog(Dialog: TwwLookupDlg);
begin
  Dialog.wwDBGrid1.Font.Size:=10;
  Dialog.wwDBGrid1.Font.Style:=[];

  Dialog.wwDBGrid1.TitleFont.Size:=10;
  Dialog.wwDBGrid1.TitleFont.Style:=[];

  Dialog.wwIncrementalSearch1.Font.Size:=10;
  Dialog.wwIncrementalSearch1.Font.Style:=[];

  Dialog.SearchCharacterLabel.Font.Size:=10;
  Dialog.SearchCharacterLabel.Font.Style:=[];

  {wstblPartner.IndexFieldNames := 'NAZIV';}
end;


procedure TdmOdjava.tblRacuniPostError(DataSet: TDataSet;
  E: EDatabaseError; var Action: TDataAction);
begin
  if (E is EFDDBEngineException) then
    if (E as EFDDBEngineException).Errors[0].ErrorCode = 9729 then
      DataSet.Cancel;
end;

procedure TdmOdjava.tblRacuniNewRecord(DataSet: TDataSet);
begin
  tblRacuni['RACUN_ID'] := 0;
  tblRacuni['RACUN_ZAP'] := 0;
end;

procedure TdmOdjava.ListaGostovInitDialog(Dialog: TwwLookupDlg);
begin
  Dialog.wwDBGrid1.Font.Size:=10;
  Dialog.wwDBGrid1.Font.Style:=[];

  Dialog.wwDBGrid1.TitleFont.Size:=10;
  Dialog.wwDBGrid1.TitleFont.Style:=[];

  Dialog.wwIncrementalSearch1.Font.Size:=10;
  Dialog.wwIncrementalSearch1.Font.Style:=[];

  Dialog.SearchCharacterLabel.Font.Size:=10;
  Dialog.SearchCharacterLabel.Font.Style:=[];
end;

procedure TdmOdjava.ListaGostovUserButton1Click(Sender: TObject;
  LookupTable: TDataSet);
var Gost : String;
begin
  { novi gost}
  if dlgGosti.dodajanje then begin
    Gost := dmGosti.tblGostiNAZIV.AsString;
    wstblGosti.Refresh;
    {wstblGosti.Locate('NAZIV',Gost,[]);}
    wstblGosti.wwFindKey([Gost]);
  end;
end;

procedure TdmOdjava.ListaGostovUserButton2Click(Sender: TObject;
  LookupTable: TDataSet);
var GostID : LongInt;
    Gost : String;
begin
  { spreminjanje gost}
  GostID := wstblGostiGOST_ID.AsInteger;
  dmGosti.tblGosti.Locate('GOST_ID',GostID,[]);

  if dlgGosti.spreminjanje then begin
    Gost := dmGosti.tblGostiNAZIV.AsString;
    wstblGosti.Refresh;
    wstblGosti.wwFindKey([Gost]);
  end;
end;

{-----------------------------------------------------------------}

function TdmOdjava.H_P_Racuna(Racun : LongInt) : LongInt;
begin
  Result := 0;

  dmSQL.Query('select HOTEL_PROST from RACUNI where RACUN_ID='+IntToStr(Racun), 'dbRecepc');

  if (not dmSQL.Prazno) then
    Result := dmSQL.SQL.FieldByName('HOTEL_PROST').AsInteger;
end;

function H_P_Zapored_RacunaOK(Racun : LongInt) : boolean;
begin
  Result := false;

  dmSQL.Query('select RACUN_ZAP from RACUNI where RACUN_ID='+IntToStr(Racun) +
                ' and HOTEL_PROST=1 order by RACUN_ZAP', 'dbRecepc');

  if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('RACUN_ZAP').AsInteger <> 0) then
    Result := true;
end;

function TdmOdjava.StatusRacuna(Racun,Zapored : LongInt) : LongInt;
begin
  Result := -1;

  dmSQL.Query('select STATUS from RACUNI ' +
               'where RACUN_ID='+IntToStr(Racun) +
                ' AND RACUN_ZAP='+IntToStr(Zapored), 'dbRecepc');

  if (not dmSQL.Prazno) then
    Result := dmSQL.SQL.FieldByName('STATUS').AsInteger;
end;

function TdmOdjava.PrijavaJePovezana(Prijava : LongInt) : boolean;
begin
  Result :=false;

  sqlPovezane_prij.Close;
  sqlPovezane_prij.SQL.Clear;
  sqlPovezane_prij.SQL.Add('select RACUN_ID, PRIJAVA_ID, PRISTOP_ZAP, STATUS ' +
                           'from RACUN_PRIJAVE ' +
                           'where PRIJAVA_ID = ' + IntToStr(Prijava) +
                           'AND STATUS<>3');
  sqlPovezane_prij.Open;

  repeat
    if (not sqlPovezane_prij.EOF) AND (sqlPovezane_prij['STATUS']<>3) AND
       ( ((Hotelski_prosti=0) AND (H_P_Racuna(sqlPovezane_prij['RACUN_ID'])=0)) OR
         ((Hotelski_prosti=1) AND H_P_Zapored_RacunaOK(sqlPovezane_prij['RACUN_ID'])) ) then
       {(Hotelski_prosti = H_P_Racuna(sqlPovezane_prij['RACUN_ID'])) then}
      Result := true;

    if not Result then
      sqlPovezane_prij.Next;

  until sqlPovezane_prij.EOF OR Result;
end;

function TdmOdjava.PrijavaJeNosilec(Prijava : LongInt) : boolean;
begin
  dmSQL.Query('select RACUN_ID from RACUNI where '+
                     'HOTEL_PROST='+IntToStr(dmOdjava.Hotelski_prosti)+' and '+
                     'PRIJAVA_ID='+IntToStr(Prijava)+' and '+
                     'STATUS<>3', 'dbRecepc');

  Result := (not dmSQL.Prazno) AND
            (dmSQL.SQL.FieldByName('RACUN_ID').AsInteger<>0);
end;

procedure TdmOdjava.VpisiPovezavo(Racun,Prijava : LongInt);
begin
  try
    dmSQL.Exec('insert into RACUN_PRIJAVE '+
               '(RACUN_ID,PRIJAVA_ID,PRISTOP_ZAP,STATUS) '+
               'values ('+IntToStr(Racun)+','+
                          IntToStr(Prijava)+','+
                          IntToStr(99)+','+
                          IntToStr(0)+')', 'dbRecepc');
  except
    SplosnaNapaka('Napaka pri povezavi gosta!');
  end;
end;


function TdmOdjava.NovaPozicija_gib(Prijava : Integer)  : Integer;
begin
  Result := 1;
  dmSQL.Query('select Max(PREMESTITEV_ID) as POZICIJA from PREMESTITEV'+
              ' where PRIJAVA_ID='+IntToStr(Prijava), 'dbRecepc');

  if (not dmSQL.Prazno) AND
     (dmSQL.SQL.FieldByName('POZICIJA').AsInteger<>0) then
    Result := dmSQL.SQL.FieldByName('POZICIJA').AsInteger + 1;
end;

function TdmOdjava.NovaPozicija(Racun,Zapored:Integer):Integer;
begin
  Result := 1;
  dmSQL.Query('select Max(POZICIJA) as POZICIJA from RACUN_STORITVE'+
              ' where RACUN_ID='+IntToStr(Racun)+
                ' and RACUN_ZAP='+IntToStr(Zapored), 'dbRecepc');

  if (not dmSQL.Prazno) AND
     (dmSQL.SQL.FieldByName('POZICIJA').AsInteger<>0) then
    Result := dmSQL.SQL.FieldByName('POZICIJA').AsInteger + 1;
end;

procedure TdmOdjava.VpisiStoritevPrijavi(Vrsta,Stor_id,Cen_AI : LongInt;
                                         Kolicina,Cena : Double;
                                         R_id,R_zap : LongInt);
var
  Pozic : Integer;
  DatumUraStr,DatumStr,Cena_str,Kolic_str : string;
  Sedaj,Danes : TDateTime;
begin
  Pozic := NovaPozicija_gib(tblRacuni['PRIJAVA_ID']);
  Sedaj := Now;
  Danes := Date;
  {DateTimeToString(DatumUraStr, 'dd.mm.yyyy hh:nn:ss' , Now);}
  str(Cena:13:2,Cena_str);
  str(Kolicina:13:2,Kolic_str);


  {tblPrijave_gib.Insert;

  tblPrijave_gib['PRIJAVA_ID'] := tblRacuni['PRIJAVA_ID'];
  tblPrijave_gib['PREMESTITEV_ID'] := NovaPozicija_gib(tblRacuni['PRIJAVA_ID']);
  tblPrijave_gib['OBRAT_ID'] := tblRacuni['OBRAT_ID'];
  tblPrijave_gib['STATUS'] := 'N';
  tblPrijave_gib['PRIJAVLJEN'] := 'D';
  tblPrijave_gib['IZPIS_DANE'] := 0;
  tblPrijave_gib['NAC_OBR_STORITEV'] := Hotelski_prosti;

  tblPrijave_gib['DAT_ZAC'] := Now;
  tblPrijave_gib['DAT_KON'] := tblPrijave_gib['DAT_ZAC'];

  tblPrijave_gib['VRSTA_PROSTORA'] := 0;
  tblPrijave_gib['VRSTA_STORITVE'] := Vrsta;
  tblPrijave_gib['STORITEV_ID'] := Stor_ID;
  tblPrijave_gib['CENIK_AI'] := Cen_AI;
  tblPrijave_gib['KOLICINA'] := Kolicina;

  tblPrijave_gib['VALUTA_ID'] := SifraTolar;
  tblPrijave_gib['CENA_SIT'] := Cena;
  tblPrijave_gib['CENA_VLT'] := 0;

  tblPrijave_gib['DAT_PLACILO'] := Null;
  tblPrijave_gib['RACUN_ID_PLACILO'] := Null;
  tblPrijave_gib['RACUN_ZAP_PLACILO'] := Null;
  tblPrijave_gib['OSEBA_ID'] := TekocaOseba;

  tblPrijave_gib.Post;}

  if R_id<>0 then    {odjavljen gost}
    dmSQL.Exec('insert into PREMESTITEV '+
                 '(PRIJAVA_ID,PREMESTITEV_ID,OBRAT_ID,STATUS,PRIJAVLJEN,IZPIS_DANE,NAC_OBR_STORITEV,'+
                  'DAT_ZAC,DAT_KON,VRSTA_PROSTORA,VRSTA_STORITVE,STORITEV_ID,CENIK_AI,'+
                  'KOLICINA,VALUTA_ID,CENA_SIT,CENA_VLT,OSEBA_ID,'+
                  'RACUN_ID_PLACILO,RACUN_ZAP_PLACILO,DAT_PLACILO) '+
                 'values ('+IntToStr(tblRacuni['PRIJAVA_ID'])+','+
                            IntToStr(Pozic)+','+
                            IntToStr(tblRacuni['OBRAT_ID'])+','+
                            #39+'N'+#39+',' + #39+'N'+#39+',' + '0' +','+
                            IntToStr(Hotelski_prosti)+','+
                            FormatSQLDateTime(Sedaj)+','+
                            FormatSQLDateTime(Sedaj)+','+
                           '0' +','+
                            IntToStr(Vrsta)+','+
                            IntToStr(Stor_ID)+','+
                            IntToStr(Cen_AI)+','+
                            Kolic_str+','+
                            IntToStr(SifraTolar)+','+
                            Cena_str+','+
                           '0' +','+
                            IntToStr(TekocaOseba)+','+
                            IntToStr(R_id)+','+
                            IntToStr(R_zap)+','+
                            FormatSQLDate(Danes)+')', 'DBRECEPC')
  else
    dmSQL.Exec('insert into PREMESTITEV '+
                 '(PRIJAVA_ID,PREMESTITEV_ID,OBRAT_ID,STATUS,PRIJAVLJEN,IZPIS_DANE,NAC_OBR_STORITEV,'+
                  'DAT_ZAC,DAT_KON,VRSTA_PROSTORA,VRSTA_STORITVE,STORITEV_ID,CENIK_AI,'+
                  'KOLICINA,VALUTA_ID,CENA_SIT,CENA_VLT,OSEBA_ID) '+
                 'values ('+IntToStr(tblRacuni['PRIJAVA_ID'])+','+
                            IntToStr(Pozic)+','+
                            IntToStr(tblRacuni['OBRAT_ID'])+','+
                            #39+'N'+#39+',' + #39+'D'+#39+',' + '0' +','+
                            IntToStr(Hotelski_prosti)+','+
                            FormatSQLDateTime(Sedaj)+','+
                            FormatSQLDateTime(Sedaj)+','+
                           '0' +','+
                            IntToStr(Vrsta)+','+
                            IntToStr(Stor_ID)+','+
                            IntToStr(Cen_AI)+','+
                            Kolic_str+','+
                            IntToStr(SifraTolar)+','+
                            Cena_str+','+
                           '0' +','+
                            IntToStr(TekocaOseba)+')', 'DBRECEPC');
end;

procedure TdmOdjava.BrisiStoritevPrijave(Prijava, Vrsta, Storitev : LongInt;
                               Kolicina,Cena : Double);
var
  kol,cen : string;
begin
  str(Kolicina:13:2,kol);
  str(Cena:13:2,cen);

  dmSQL.Exec('delete PREMESTITEV where KOLICINA='+kol+
                                 ' and CENA_SIT='+cen+
                                 ' and VRSTA_STORITVE='+IntToStr(Vrsta)+
                                 ' and STORITEV_ID='+IntToStr(Storitev)+
                                 ' and PRIJAVA_ID='+IntToStr(Prijava)+
                                 ' and PREMESTITEV_ID='+
                                    '(select Max(PREMESTITEV_ID) from PREMESTITEV '+
                                      'where KOLICINA='+kol+
                                       ' and CENA_SIT='+cen+
                                       ' and VRSTA_STORITVE='+IntToStr(Vrsta)+
                                       ' and STORITEV_ID='+IntToStr(Storitev)+
                                       ' and PRIJAVA_ID='+IntToStr(Prijava)+')', 'dbRecepc');
end;


procedure TdmOdjava.PostaviStoritvePrijaveVRacun(Prijava : LongInt; Prvi_vpis,Up_down : boolean);
var
  Celoten,Negativ : boolean;
  Datum_odhoda,DatumR_Od,DatumR_Do : TDateTime;


  procedure VpisiStoritevVRacun(Cen_AI,Vrsta,Sifra : Integer;
                                Cena_SIT,Cena_VLT,Cena_Dajatev : Double;
                                Valuta : integer; Koliko : Double; Datum : TDateTime);
  var
    Racun : LongInt;
    KolOld : Double;

    function ZapisObstaja(var KolOld : Double) : boolean;
    var
      c_sit,c_vlt : string;
    begin
      if AnalitRacun_prm AND (Vrsta>Dajatve) then
        Result := false

      else begin
        str(Cena_SIT:13:2,c_sit);
        str(Cena_VLT:13:2,c_vlt);
        Result := false;
        KolOld := 0;

        with dmOdjava do begin
          dmSQL.Query('select POZICIJA,KOLICINA from RACUN_STORITVE'+
                      ' where RACUN_ID='+IntToStr(Racun)+
                        ' and RACUN_ZAP='+IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                        ' and VRSTA_STORITVE='+IntToStr(Vrsta)+
                        ' and STORITEV_ID='+IntToStr(Sifra)+
                        ' and CENA_SIT='+c_sit+
                        ' and CENA_VLT='+c_vlt+
                        ' and VALUTA_ID='+IntToStr(Valuta), 'dbRecepc');

          Result := (not dmSQL.Prazno) AND
                    (dmSQL.SQL.FieldByName('POZICIJA').AsInteger<>0);
          if Result then
            KolOld := dmSQL.SQL.FieldByName('KOLICINA').AsFloat;
        end;
      end;
    end;

    procedure PobrisiZapis;
    var
      c_sit,c_vlt,kol : string;
    begin
      str(Cena_SIT:13:2,c_sit);
      str(Cena_VLT:13:2,c_vlt);

      with dmOdjava do begin
        dmSQL.Exec('delete RACUN_STORITVE '+
                   ' where RACUN_ID='+IntToStr(Racun)+
                     ' and RACUN_ZAP='+IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                     ' and VRSTA_STORITVE='+IntToStr(Vrsta)+
                     ' and STORITEV_ID='+IntToStr(Sifra)+
                     ' and CENA_SIT='+c_sit+
                     ' and CENA_VLT='+c_vlt+
                     ' and VALUTA_ID='+IntToStr(Valuta), 'dbRecepc');
      end;
    end;

    procedure PopraviVrednosti;
    var
      c_sit,c_vlt,kol : string;
    begin
      str(Cena_SIT:13:2,c_sit);
      str(Cena_VLT:13:2,c_vlt);
      str(Koliko:13:2,kol);

      with dmOdjava do begin
        dmSQL.Exec('update RACUN_STORITVE set KOLICINA = KOLICINA +'+kol+
                   ' where RACUN_ID='+IntToStr(Racun)+
                     ' and RACUN_ZAP='+IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                     ' and VRSTA_STORITVE='+IntToStr(Vrsta)+
                     ' and STORITEV_ID='+IntToStr(Sifra)+
                     ' and CENA_SIT='+c_sit+
                     ' and CENA_VLT='+c_vlt+
                     ' and VALUTA_ID='+IntToStr(Valuta), 'dbRecepc');
      end;
    end;

    procedure VstaviNoviZapis;
    var
      Pozic : Integer;
      c_sit,c_vlt,c_taks,kol,proc : string;
      Tarifa : integer;
      Procent : Double;
    begin
      PodajTarifoInProcentStoritve(Vrsta,Sifra, Tarifa, Procent);

      str(Cena_SIT:13:2,c_sit);
      str(Cena_VLT:13:2,c_vlt);
      str(Cena_Dajatev:13:2,c_taks);
      str(Koliko:13:2,kol);
      str(Procent:13:2,proc);

      with dmOdjava do begin
        Pozic := NovaPozicija(Racun,tblRacuni['RACUN_ZAP']);

        dmSQL.Exec('insert into RACUN_STORITVE '+
                   '(RACUN_ID,RACUN_ZAP,POZICIJA,VRSTA_STORITVE,STORITEV_ID,CENA_SIT,CENA_VLT,CENA_TAKSE,KOLICINA,VALUTA_ID,OBRAT_ID,STATUS,TARIFA_ID,DAVEK_PROC,CENIK_AI,DATUM) '+
                   'values ('+IntToStr(Racun)+','+
                              IntToStr(tblRacuniRACUN_ZAP.AsInteger)+','+
                              IntToStr(Pozic)+','+
                              IntToStr(Vrsta)+','+
                              IntToStr(Sifra)+','+
                              c_sit+','+
                              c_vlt+','+
                              c_taks+','+
                              kol+','+
                              IntToStr(Valuta)+','+
                              IntToStr(tblRacuniOBRAT_ID.AsInteger)+','+
                              IntToStr(tblRacuniSTATUS.AsInteger)+','+
                              IntToStr(Tarifa)+','+
                              proc+','+
                              IntToStr(Cen_AI)+','+
                              FormatSQLDate(Datum)+')', 'DBRECEPC');
      end;
    end;

    procedure ObdelajDevizneZneske;
    begin
      if (not DeviznaCena) AND (tblRacuniValutaObracuna.AsInteger<>0) AND
                               (tblRacuniValutaObracuna.AsInteger<>SifraTolar) then begin
        DeviznaCena := true;
        frmOdjava.DeviznaVrednost.Visible := true;
        Valuta_id := tblRacuniValutaObracuna.AsInteger;
        Tecaj := dmTecaji.VrniTec(Date,1, Valuta_id);
        OznakaValute := dmTecaji.VrniOznakoValute(Valuta_id);
      end;

      { postavitev tolarske cene }
      if (Cena_SIT = 0) AND (Cena_VLT <> 0) then
        Cena_SIT := Tolarska_Cena(Cena_VLT,Valuta);

      { postavitev ustrezne devizne cene }
      if DeviznaCena AND (Cena_SIT <> 0) AND
         ((Cena_VLT = 0) OR (Valuta <> Valuta_id)) then begin
        Cena_VLT := Devizna_Cena(Cena_SIT,Valuta_id);
        Valuta := Valuta_id;
      end;
    end;

  begin     { VpisiStoritevVRacun }
    ObdelajDevizneZneske;

    if Deljeni AND (Vrsta >= Dodatne) AND (Vrsta <> Zdr_stor) then
      Racun := StRacuna_2
    else
      Racun := StRacuna_1;

    if not Up_down then
      Koliko:= -Koliko;

    if ZapisObstaja(KolOld) then
      if (Koliko + KolOld) = 0 then
        PobrisiZapis
      else
        PopraviVrednosti
    else
      VstaviNoviZapis;
  end;


  procedure ObdelajPaketInPovpCene(Stor ,Koliko : LongInt;
                                   BivOd, BivDo : TDateTime;
                                   var C_SIT,C_VLT : Double);
  var ZnesSIT,ZnesVLT : extended;

    function StoritveOK : boolean;
    var
      DatumStor : TDateTime;
    begin
      with dmOdjava,dmStor_Cenik do begin
        DatumStor := Int(dmSQL.SQL.FieldByName('DAT_ZAC').AsDateTime);

        Result :=
          (dmSQL.SQL.FieldByName('VRSTA_STORITVE').AsInteger = sqlCenik_ses.FieldByName('VRSTA_STORITVE').AsInteger) AND
          (dmSQL.SQL.FieldByName('STORITEV_ID').AsInteger = sqlCenik_ses.FieldByName('STORITEV_ID').AsInteger) AND
          (dmSQL.SQL.FieldByName('IZPIS_DANE').AsInteger = 1) AND
          (DatumStor > DatumR_Od) AND (DatumStor <= DatumR_Do) AND
          (DatumStor > BivOd) AND (DatumStor <= BivDo);     {!! Preveri !!}

        { (((Negativ)     AND (DatumStor <= DatumR_Od)) OR
           ((not Negativ) AND (DatumStor <= DatumR_Do)) AND
           ((DatumStor > BivOd) AND (DatumStor <= BivDo)));     {!! Preveri !!}
      end;
    end;

    procedure ObdelajSestavinoMedDodStor;
    begin
      with dmOdjava,dmStor_Cenik do begin
        dmSQL.Query('select VRSTA_STORITVE,STORITEV_ID,CENA_SIT,CENA_VLT,KOLICINA,DAT_ZAC,IZPIS_DANE from PREMESTITEV '+
                    'where PRIJAVA_ID='+IntToStr(Prijava)+
                     ' and VRSTA_STORITVE='+IntToStr(sqlCenik_ses.FieldByName('VRSTA_STORITVE').AsInteger), 'dbRecepc');

        while not dmSQL.SQL.EOF do begin

          if StoritveOK then begin
            ZnesSIT := ZnesSIT + (dmSQL.SQL.FieldByName('CENA_SIT').AsFloat *
                                  dmSQL.SQL.FieldByName('KOLICINA').AsFloat);
            ZnesVLT := ZnesVLT + (dmSQL.SQL.FieldByName('CENA_VLT').AsFloat *
                                  dmSQL.SQL.FieldByName('KOLICINA').AsFloat);
          end;

          dmSQL.SQL.Next;
        end;
      end;
    end;

  begin
    with dmOdjava,dmStor_Cenik do begin
      ZnesSIT := C_SIT * ABS(Koliko);
      ZnesVLT := C_VLT * ABS(Koliko);

      sqlCenik_ses.Close;
      sqlCenik_ses.paramByName('CenikAi').AsInteger:=Stor;
      sqlCenik_ses.paramByName('OdVrste').AsInteger:=Dodatne;
      sqlCenik_ses.paramByName('DoVrste').AsInteger:=99;
      sqlCenik_ses.Open;

      while not sqlCenik_ses.EOF do begin

        if (sqlCenik_ses.FieldByName('VRSTA_STORITVE').AsInteger >= Dodatne) AND
           (sqlCenik_ses.FieldByName('IZPIS_DANE').AsInteger = 1) then begin

          ObdelajSestavinoMedDodStor;

        end;

        sqlCenik_ses.Next;
      end;

      C_SIT := ZnesSIT / ABS(Koliko);
      C_VLT := ZnesVLT / ABS(Koliko);
    end;
  end;

  procedure ObdelajCenoTakseIzBivanja(Stor : LongInt; var C_Daj : Double);
  var C_D : Double;
  begin
    C_D := OsnovnaCenaDajatevIzBivanja(Stor,705);
    C_Daj := C_D;
  end;

  procedure TestNegativ;
  begin
    with dmOdjava do
      if tblRacuni['DATUM_OD'] > tblRacuni['DATUM_DO'] then begin
        Negativ := true;
        DatumR_Od := tblRacuni['DATUM_DO'];
        DatumR_Do := tblRacuni['DATUM_OD'];
      end
      else begin
        Negativ := false;
        DatumR_Od := tblRacuni['DATUM_OD'];
        DatumR_Do := tblRacuni['DATUM_DO'];
      end
  end;

  function KolicinaStoritve : LongInt;
  var
    DatumPrijOd,DatumPrijDo, DatumOd,DatumDo : TDateTime;
  begin
    with dmOdjava do begin
      DatumPrijOd := Int(tblPrijave_gib['DAT_ZAC']);
      DatumPrijDo := Int(tblPrijave_gib['DAT_KON']);

      if DatumPrijOd < DatumR_Od then begin
        if Celoten then
          DatumOd := DatumPrijOd
        else
          DatumOd := DatumR_Od;
      end
      else begin
        if Celoten AND Negativ then
          DatumOd := DatumR_Od
        else begin
          if DatumPrijOd > DatumR_Do then
            DatumOd := DatumR_Do
          else
            DatumOd := DatumPrijOd;
        end;
      end;


      if ((tblPrijave_gib['STATUS'] = 'A') OR
          (tblPrijave_gib['STATUS'] = 'B')) AND
         (DatumPrijDo >= Datum_odhoda) then begin
        if Celoten AND Negativ then
          DatumDo := DatumR_Od
        else
          DatumDo := DatumR_Do;
      end
      else begin
        if DatumPrijDo < DatumR_Od then begin
          if Celoten then
            DatumDo := DatumPrijDo
          else
            DatumDo := DatumR_Od;
        end
        else begin
          if Celoten AND Negativ then
            DatumDo := DatumR_Od
          else begin
            if DatumPrijDo > DatumR_Do then
              DatumDo := DatumR_Do
            else
              DatumDo := DatumPrijDo;
          end;
        end;
      end;

      Result := Trunc(DatumDo - DatumOd);

      if Negativ AND (not Celoten) then
        Result := -Result;
    end;
  end;

  procedure ObdelajHotelskeStoritve;
  var
    Koliko : LongInt;
    C_biv_SIT,C_biv_VLT,C_Dajatev : Double;
  begin
    Koliko := KolicinaStoritve;
    if Koliko<>0 then
      with dmOdjava do begin
        if tblPrijave_gib['VRSTA_STORITVE'] = Bivanje then begin
          if Up_down then
            Dni_gostov := Dni_gostov + Koliko
          else
            Dni_gostov := Dni_gostov - Koliko;
        end;

        C_biv_SIT := tblPrijave_gibCENA_SIT.Value;
        C_biv_VLT := tblPrijave_gibCENA_VLT.Value;

        if tblPrijave_gib['VRSTA_STORITVE'] = Bivanje then begin
          ObdelajPaketInPovpCene(tblPrijave_gib['CENIK_AI'],Koliko,
                                 Int(tblPrijave_gib['DAT_ZAC']),Int(tblPrijave_gib['DAT_KON']),
                                 C_biv_SIT,C_biv_VLT);

          ObdelajCenoTakseIzBivanja(tblPrijave_gib['CENIK_AI'], C_Dajatev);
        end;

        VpisiStoritevVRacun(tblPrijave_gib['CENIK_AI'],
                            tblPrijave_gib['VRSTA_STORITVE'],
                            tblPrijave_gib['STORITEV_ID'],
                            C_biv_SIT, C_biv_VLT,C_Dajatev,
                            tblPrijave_gibVALUTA_ID.AsInteger,
                            Koliko, Date);
      end;
  end;

  procedure ObdelajDodatneStoritve;
  var
    DatumStor : TDateTime;
  begin
    with dmOdjava do begin
      DatumStor := Int(tblPrijave_gib['DAT_ZAC']);

      if (tblPrijave_gib['IZPIS_DANE'] = 0) AND          { storitev se izpiše }
         (tblPrijave_gib['NAC_OBR_STORITEV'] = Hotelski_prosti) then begin

        if (tblPrijave_gib['RACUN_ZAP_PLACILO'] = Null) AND { ni placano }
           (((Negativ)     AND (DatumStor <= DatumR_Od)) OR     { !!! PREVERI !!!}
            ((not Negativ) AND (DatumStor <= DatumR_Do)))    then

          VpisiStoritevVRacun(tblPrijave_gib['CENIK_AI'],
                              tblPrijave_gib['VRSTA_STORITVE'],
                              tblPrijave_gib['STORITEV_ID'],
                              tblPrijave_gibCENA_SIT.Value,
                              tblPrijave_gibCENA_VLT.Value, 0,
                              tblPrijave_gibVALUTA_ID.AsInteger,
                              tblPrijave_gibKOLICINA.Value,
                              Int(tblPrijave_gibDAT_ZAC.AsDateTime))

        else if (tblPrijave_gib['RACUN_ZAP_PLACILO'] <> Null) AND { placano }
                (Negativ) AND
                (DatumStor > DatumR_Od) AND (DatumStor <= DatumR_Do) then

          VpisiStoritevVRacun(tblPrijave_gib['CENIK_AI'],
                              tblPrijave_gib['VRSTA_STORITVE'],
                              tblPrijave_gib['STORITEV_ID'],
                              tblPrijave_gibCENA_SIT.Value,
                              tblPrijave_gibCENA_VLT.Value, 0,
                              tblPrijave_gibVALUTA_ID.AsInteger,
                              -tblPrijave_gibKOLICINA.Value,
                              Int(tblPrijave_gibDAT_ZAC.AsDateTime));

      end;
    end;
  end;

begin    { PostaviStoritvePrijave }
  Celoten := PrviRacun OR Prvi_vpis;

  TestNegativ;

  with dmOdjava do begin
    dmSQL.Query('select DAT_ODH from PRIJAVA where OBRAT_ID='+IntToStr(TekociObrat)+
                ' and PRIJAVA_ID='+IntToStr(Prijava), 'dbRecepc');
    if (not dmSQL.Prazno) then
      Datum_odhoda := Int(dmSQL.SQL.FieldByName('DAT_ODH').AsDateTime)
    else
      Datum_odhoda := DatumR_Do;

    tblPrijave_gib.IndexFieldNames := 'PRIJAVA_ID;PREMESTITEV_ID';
    tblPrijave_gib.SetRange([Prijava],[Prijava]);
    tblPrijave_gib.First;

    if (not tblPrijave_gib.EOF) AND
       ((tblPrijave_gib['PRIJAVLJEN'] = 'D') OR                 { gost je prijavljen }
        ((tblPrijave_gib['PRIJAVLJEN']<>'D') AND Celoten) OR    { odjava in prenos salda }
        (Hotelski_prosti = 1))                            then

      while not tblPrijave_gib.EOF do begin

        if (tblPrijave_gib['VRSTA_STORITVE'] = Bivanje) OR
           (tblPrijave_gib['VRSTA_STORITVE'] = Dajatve) then begin
          if Hotelski_prosti = 0 then
            ObdelajHotelskeStoritve
        end
        else
          ObdelajDodatneStoritve;

        tblPrijave_gib.Next;
      end;
  end;
end;

end.
