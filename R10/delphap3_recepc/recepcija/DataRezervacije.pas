unit DataRezervacije;

interface

uses
  Windows, Variants, Messages, Math, SysUtils, Classes, Graphics, Controls, Forms,
  Dialogs, Db, Wwdatsrc, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, dxmdaset, FormROpombe;

var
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
    sqlGlaveRezervacijKOLIKO_SOB: TFloatField;
    sqlGlaveRezervacijKOLIKO_OSEB: TFloatField;
    sqlGlaveRezervacijKOLIKO_OTROK: TFloatField;
    sqlGlaveRezervacijSteviloOseb: TStringField;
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
    sqlGlaveRezervacijTEL: TStringField;
    sqlGlaveRezervacijTEL_GSM: TStringField;
    sqlGlaveRezervacijFAX: TStringField;
    sqlGlaveRezervacijNAZIV_TP: TStringField;
    sqlGlaveRezervacijTIP_PK_ID: TFloatField;
    sqlGlaveRezervacijNAZIV_PK: TStringField;
    tblGlaveRezervacijOPOMBA: TStringField;
    tblGlaveRezervacijPODATKI: TStringField;
    sqlGlaveRezervacijSPOROCILA: TStringField;
    sqlGlaveRezervacijSPOROCILA_PREK: TStringField;
    sqlRez_osnova: TFDQuery;
    sqlGlaveRezervacijNOSILECIZREZ: TStringField;
    sqlGlaveRezervacijNOSILECIZPOG: TStringField;
    sqlGlaveRezervacijNAZIVTIPA: TStringField;
    sqlGlaveRezervacijCRM: TFloatField;
    sqlGlaveRezervacijFIZICNASOBA: TFloatField;
    sqlRezerv_alarmi: TFDQuery;
    dsRezerv_alarmi: TDataSource;
    sqlRezerv_alarmiREZERVACIJA_ID: TFloatField;
    sqlRezerv_alarmiDATUM: TDateTimeField;
    sqlRezerv_alarmiOSEBA_ID: TFloatField;
    sqlRezerv_alarmiPREJEMNIK: TStringField;
    sqlRezerv_alarmiOBVESTILO: TStringField;
    sqlRezerv_alarmiVpisnik: TStringField;
    sqlRezerv_alarmiSTATUS: TStringField;
    sqlRezerv_alarmiPOSLAN: TFloatField;
    sqlRezerv_alarmiALARM_AI: TFloatField;
    sqlRezerv_alarmiDATUM_ALARM: TDateTimeField;
    sqlRez_osnova_old: TFDQuery;
    tblGlaveRezervacijOpombaPog: TStringField;
    tblGlaveRezervacijOpisPog: TStringField;
    sqlGlaveRezervacijCENA: TFloatField;
    tblGlaveRezervacijRCG_ID: TFloatField;
    sqlGlaveRezervacijRCG_ID: TFloatField;
    sqlGlaveRezervacijNOSILEC_ID_POG: TFloatField;
    sqlGlaveRezervacijPROSTOR_ID: TFloatField;
    sqlGlaveRezervacijPROSTOR_AUTOCREATE: TFloatField;
    tblGlaveRezervacijPROSTOR_ID: TFloatField;
    tblGlaveRezervacijPROSTOR_AUTOCREATE: TFloatField;
    sqlGlaveRezervacijStNoci: TIntegerField;
    sqlGlaveRezervacijStNocitev: TIntegerField;
    tblGlaveRezervacijRGUID: TStringField;
    sqlRezerv_gosti: TFDQuery;
    dsRezerv_gosti: TDataSource;
    sqlRezerv_gostiREZERV_GOSTI_AI: TFloatField;
    sqlRezerv_gostiREZERVACIJA_ID: TFloatField;
    sqlRezerv_gostiDOLOCILO_ID: TFloatField;
    sqlRezerv_gostiGOST_ID: TFloatField;
    sqlRezerv_gostiPRIIMEK: TStringField;
    sqlRezerv_gostiIME: TStringField;
    sqlRezerv_gostiSPOL: TStringField;
    sqlRezerv_gostiDAT_ROJSTVA: TDateTimeField;
    sqlRezerv_gostiDRZAVA_ID: TFloatField;
    sqlRezerv_gostiTIP_OS_DOK: TStringField;
    sqlRezerv_gostiID_OS_DOK: TStringField;
    sqlRezerv_gostiOSEBA_ID: TFloatField;
    sqlRezerv_gostiREZERV_PROSTORI_AI: TFloatField;
    sqlRezerv_rooming: TFDQuery;
    dsRezerv_rooming: TDataSource;
    sqlRezerv_roomingPROSTOR_ID: TFloatField;
    sqlRezerv_roomingTIP_PROSTOR_ID: TFloatField;
    sqlRezerv_roomingTIP_PROSTORA: TStringField;
    sqlRezerv_roomingNAZIV_OSEBA: TStringField;
    sqlRezerv_roomingDATUM_ZAC: TDateTimeField;
    sqlRezerv_roomingDATUM_KON: TDateTimeField;
    sqlRezerv_roomingKOLIKO_SOB: TFloatField;
    sqlRezerv_roomingSOB: TFloatField;
    sqlRezerv_roomingKOLIKO_OSEB: TFloatField;
    sqlRezerv_roomingOSEB: TFloatField;
    sqlRezerv_roomingST_OSEB_SOBE: TFloatField;
    sqlRezerv_roomingST_GOSTOV_SOBE: TFloatField;
    sqlRezerv_roomingFIKSIRANA: TFloatField;
    sqlRezerv_roomingREZERV_PROSTORI_AI: TFloatField;
    sqlRezerv_roomingDOLOCILO_ID: TFloatField;
    sqlRezerv_gostiProstor_id: TIntegerField;
    sqlRezervGostiProstorUpdate: TFDQuery;
    memSpol: TdxMemData;
    memSpolOznaka: TStringField;
    memSpolSpol: TStringField;
    dsMemSpol: TDataSource;
    sqlGlaveRezervacijZNESEK: TFloatField;
    sqlGlaveRezervacijZNESEK_O: TFloatField;
    sqlGlaveRezervacijPOMEMBNOST: TStringField;
    sqlGlaveRezervacijNAZIV_STORITVE: TStringField;
    tblGlaveRezervacijPREVOZ: TFloatField;
    sqlGlaveRezervacijPREVOZ: TFloatField;
    sqlGlaveRezervacijAVANS_PARTNER_ID: TFloatField;
    tblGlaveRezervacijAVANS_PARTNER_ID: TFloatField;
    sqlGlaveRezervacijPROMO_KODA: TStringField;
    sqlRezerv_gostiDATUM_VPISA: TDateTimeField;
    sqlRezerv_gostiKART_AI: TFloatField;
    tblGlaveRezervacijPRTLJAGA: TFloatField;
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
    procedure sqlRezerv_alarmiCalcFields(DataSet: TDataSet);
    procedure tblGlaveRezervacijAfterPost(DataSet: TDataSet);
    procedure tblGlaveRezervacijCalcFields(DataSet: TDataSet);
    procedure tblGlaveRezervacijAfterOpen(DataSet: TDataSet);
    procedure tblGlaveRezervacijAfterDelete(DataSet: TDataSet);
    procedure sqlRezerv_gostiNewRecord(DataSet: TDataSet);
    procedure sqlRezerv_gostiCalcFields(DataSet: TDataSet);
    procedure sqlRezerv_gostiBeforePost(DataSet: TDataSet);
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

    FPrejStatus, FEmail : string;
    FPrejPotrjena : Boolean; { ali je bila rezervacija na zacetku potrjena }
    FPog_id,FPart_id, FNosilec_id,FAgent_id, FRCG_ID : LongInt;

    statusRezLoad : string;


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
    procedure ObdelajProfilGosta;
  public
    { Public declarations }
    RacunajPromet : boolean;
    AktivnaRezerv : integer;

    SifraGosta : double;
    JeNapotnica : boolean;
    IzNapotnice : boolean;
    JeIzPonudbe : boolean;
    JeKongres : boolean;

    JeUpdateStatNivoDolocil : boolean;


    var frmOpombeRezervacije: TfrmROpombe;

    procedure PobrisiRezervacijo(Rezervacija:Integer);
    function NiPonudba:Boolean;
    function JePonudba(Stat:string):Boolean;

    function Search(Niz:string):Boolean;
    function SearchSQL(Niz:string;Sort:Integer):Boolean;
    function PreveriPodatke:Boolean;
    function PreveriStatus : boolean;
    function PreveriOsebo : boolean;
    function PreveriNosilca : boolean;
    function PreveriAgenta : boolean;
    function PreveriVabilo : boolean;
    function PreveriSpol : boolean;
    function PreveriPartnerja:Boolean;
    function PreveriPlacnika:Boolean;
    function PreveriDrzavo:Boolean;
    function PreveriSeznam:Boolean;

    procedure RefreshSQL;
    procedure RefreshSQLDol;
    function  SinhronizirajTabelo(pRezId:Integer):Boolean;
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

uses DataAIRezervacije, FormPogPopust, DataDolocila, DataPlacilaRez,
  RecpGlob, Global_params, AppGlob, DataPogodbe, DataSQL, DataKronologija,
  DialogDolocila, DataPartner, UnitListeREC, UnitPrevod, UnitKonvertSQL,
  {DialogKriterijRezervacije,} DataTecaji, DataStor_Cenik, DataDolocilaOsnova,
  DataGosti, DataAIOsnovaSeqRCP, StrFunc, FormRezervacije, DialogRezervacije,
  FormRCG_case;

{$R *.DFM}

procedure TdmGlaveRezervacij.tblGlaveRezervacijNewRecord(DataSet: TDataSet);
var
g:Tguid;
koda:string;

  function Podaj_TekociObrat : integer;
  begin
    if TekociObrat=0 then
      Result := Max(RecpGlob.TekociObrat,dmGlaveRezervacij.TekociObrat)
    else
      Result := TekociObrat;



    try
      dmSQL.Query('select P.POGODBA_ID, coalesce(min(C.OBRAT_ID),min(SM.STR_MESTO_ID)) OBRAT_ID '+
                   ' from POGODBA P '+
                        ' left outer join DESTINACIJE D on D.DESTINACIJA_ID = P.OCE_STRM_ID '+
                        ' left outer join STR_MESTO SM on SM.FIRMA = D.FIRMA '+
                                                    ' and SM.TIP_STR_MESTO = 14 '+
                        ' left outer join CENIK_GL_HIS C on C.POGODBA_ID = P.POGODBA_ID '+
                                                      ' and C.DAT_VELJ_DO >= P.DAT_VELJ_OD '+
                   ' where P.POGODBA_ID = ' + IntToStr(TekocaPogodba)+
                   ' group by P.POGODBA_ID ', 'dbRecepc');
      if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('POGODBA_ID').AsInteger = TekocaPogodba) and
                                (dmSQL.SQL.FieldByName('OBRAT_ID').AsInteger<>0) then
        Result := dmSQL.SQL.FieldByName('OBRAT_ID').AsInteger;
    except
    end;
  end;

begin
  tblGlaveRezervacij['REZERVACIJA_ID'] := dmAIRezervacije.NovaSifra('REZERVACIJA_ID');
  AktivnaRezerv := tblGlaveRezervacijREZERVACIJA_ID.AsInteger;
  if (Recepcija_prm = 'TERME_MB') OR (Recepcija_prm = 'KRKA_ZDR') OR (Recepcija_prm = 'HIT') OR
     (Recepcija_prm = 'LARIX') OR (Recepcija_prm = 'OLIMJE') OR (DefStatusRez_prm='P') then
    tblGlaveRezervacij['STATUS'] := 'P'
  else
    tblGlaveRezervacij['STATUS'] := DefStatusRez_prm;

  if (not HitraR) AND DefStatusRezNull_prm then
    tblGlaveRezervacij['STATUS'] := ' ';


  if Recepcija_prm='CATEZ' then
    tblGlaveRezervacij['SPOL'] := ' '
  else if (Recepcija_prm='BLED_GHT') AND (not HitraR) then
    tblGlaveRezervacij['SPOL'] := 'X'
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
    tblGlaveRezervacij['OBRAT_ID'] := Podaj_TekociObrat;
    tblGlaveRezervacij['PARTNER_ID'] := dmPogodbe.tblPogodbePOG_PARTNER_ID.AsInteger;
    PoazurirajPodatkePartnerja;
    if (dmPogodbe.tblPogodbeOSEBA_ID.AsInteger<>0) AND (PrometNosilec_pog_prm OR (Recepcija_prm='KRKA_ZDR')) then
      tblGlaveRezervacij['NOSILEC_ID'] := dmPogodbe.tblPogodbeOSEBA_ID.AsInteger;

//
//        tblGlaveRezervacij['PARTNER_ID'] := dmPogodbe.tblPogodbe['POG_PARTNER_ID'];
//        tblGlaveRezervacij['NAC_OBRAC_PRO'] := dmPogodbe.tblPogodbe['NAC_OBRAC_PRO'];
//        tblGlaveRezervacij['ZNE_PROVIZIJA1'] := dmPogodbe.tblPogodbe['ZNE_PROVIZIJA1'];
//        tblGlaveRezervacij['ZNE_PROVIZIJA2'] := dmPogodbe.tblPogodbe['ZNE_PROVIZIJA2'];
//        if (dmPogodbe.tblPogodbeOSEBA_ID.AsInteger<>0) AND (PrometNosilec_pog_prm OR (Recepcija_prm='KRKA_ZDR')) then
//          tblGlaveRezervacij['NOSILEC_ID'] := dmPogodbe.tblPogodbeOSEBA_ID.AsInteger;
//
  end
  else begin
    tblGlaveRezervacij['POGODBA_ID'] := Null;
    if TekociObrat=0 then
      tblGlaveRezervacij['OBRAT_ID'] := Max(RecpGlob.TekociObrat,dmGlaveRezervacij.TekociObrat)
    else
      tblGlaveRezervacij['OBRAT_ID'] := TekociObrat;
  end;

  if (Recepcija_prm = 'HIT') AND (not JeDirekt) AND (not JeIzPlahte) AND (frmRezervacije.VsiObrati) then
    tblGlaveRezervacij['OBRAT_ID'] := RecpGlob.TekociObratIzINI;

  tblGlaveRezervacij['SPOROCILA'] := 'N';

  FPrejStatus := tblGlaveRezervacijSTATUS.AsString;
  SifraGosta := 0;
  if RecpGlob.JeIzRCG then begin
    tblGlaveRezervacijRCG_ID.AsInteger := frmRCG_case.pRCG_ID;
    tblGlaveRezervacijNAZIV_OSEBA.AsString := frmRCG_case.pNaziv;
    tblGlaveRezervacijTEL.AsString := frmRCG_case.pTelefon;
    tblGlaveRezervacijEMAIL.AsString := frmRCG_case.pE_mail;
    if frmRCG_case.pDrzavaId <> 0 then
      tblGlaveRezervacijDRZAVA_ID.AsInteger := frmRCG_case.pDrzavaId;
  end;

  g := Tguid.Empty;
  koda:=g.NewGuid.ToString;
  Koda:=koda.Replace('-','');
  Koda:=koda.Replace('{','');
  Koda:=koda.Replace('}','');
  tblGlaveRezervacijRGUID.AsString := Koda;

end;

procedure TdmGlaveRezervacij.tblGlaveRezervacijBeforeCancel(DataSet: TDataSet);
begin
  if DataSet.State=dsInsert then begin
    frmPogPopust.PobrisiPopusteRezervacije(tblGlaveRezervacijREZERVACIJA_ID.AsInteger);

    if g_ModulOpombe then
      frmOpombeRezervacije.BrisanjeVsehOpomb(3,tblGlaveRezervacijREZERVACIJA_ID.AsInteger,0);

    RecpGlob.JeIzRCG := false;

    dmAIRezervacije.VrniSifro('REZERVACIJA_ID',tblGlaveRezervacijREZERVACIJA_ID.AsInteger);
  end;
end;

procedure TdmGlaveRezervacij.tblGlaveRezervacijBeforeDelete(DataSet: TDataSet);
begin
  dmDolocila.PobrisiDolocilaRezervacije(tblGlaveRezervacijREZERVACIJA_ID.AsInteger);
  dmPlacilaRez.PobrisiPlacilaRezervacije(tblGlaveRezervacijREZERVACIJA_ID.AsInteger);
  frmPogPopust.PobrisiPopusteRezervacije(tblGlaveRezervacijREZERVACIJA_ID.AsInteger);

  try
  if g_ModulOpombe then
    frmOpombeRezervacije.BrisanjeVsehOpomb(3,tblGlaveRezervacijREZERVACIJA_ID.AsInteger,0);
  except
  end;

  if IzNapotnice then begin
    dmsql.Exec('update NAPOTNICA set STATUS='+#39+'0'+#39+
               ' where NAPOTNICA_ID='+IntToStr(tblGlaveRezervacijNAS_ZNAK.AsInteger), 'dbRecepc');
  end;

  dmAIRezervacije.VrniSifro('REZERVACIJA_ID',tblGlaveRezervacijREZERVACIJA_ID.AsInteger);
end;


procedure TdmGlaveRezervacij.dmGlaveRezervacijCreate(Sender: TObject);
begin
//  tblGlaveRezervacij.AfterPost := dmRecpGlob.CommitAfterPost; { doda Commit za vsaki post }
  AktivnaRezerv := 0;
  RacunajPromet := false;
  tblGlaveRezervacij.Open;
  {
  if UporabiDrugoTabeloZaAI then
    begin
      tblGlaveRezervacij.Last;
      if not tblGlaveRezervacij.BOF then
        dmAIRezervacije.PreveriSifro('REZERVACIJA_ID',tblGlaveRezervacijREZERVACIJA_ID.AsInteger);
    end;
  }
  if SatusRezTabela_prm then
    CrkeStatusa := dmRecpGlob.NapolniSatusRez;

  if not SatusRezTabela_prm then begin
    if (Recepcija_prm='LARIX') then
      CrkeStatusa := 'NPRAIUO'   { crke statusa rezervacij }
  //    CrkeStatusa := 'NPAIUOZ'   { crke statusa rezervacij }
    else if (Recepcija_prm='PALACE') then begin
// Igor 02.08.2018
      if Prevedi_prm then
        CrkeStatusa := 'NPAIUVZ'   { crke statusa rezervacij }
      else
        CrkeStatusa := 'PTIUVLYX';   { crke statusa rezervacij }
    end
  // Igor 23.05.2013 >>
  //  else if (Recepcija_prm='BLED_GHT') then
  //    CrkeStatusa := 'NPTIUVWZ'   { crke statusa rezervacij }
    else if (Recepcija_prm='BLED_GHT') then
      CrkeStatusa := 'PTIUVWX'   { crke statusa rezervacij }
  // Igor 23.05.2013 <<
    else if (Recepcija_prm='HIT') then
      CrkeStatusa := 'NPAMRSI'   { crke statusa rezervacij }
  //  CrkeStatusa := 'NPAIZ'   { crke statusa rezervacij }
  //  CrkeStatusa := 'NPAITZ'   { crke statusa rezervacij }
    else if (Recepcija_prm='KRKA_ZDR') then
      CrkeStatusa := 'NPARIUZ'   { crke statusa rezervacij }
    else
      CrkeStatusa := 'NPAIUZ';   { crke statusa rezervacij }
  end;

  FDatumOd := Date;
  FDatumDo := Date;

  if PrikazInspektor_prm then
    sqlGlaveRezervacijNosilecPogodbe.DisplayLabel := 'Gostitelj';

  if MSSQL then
  begin
    sqlRezerv_rooming.SQL.Text := StringReplace(sqlRezerv_rooming.SQL.Text, 'RP_C.SOB,', 'CAST(RP_C.SOB AS FLOAT) AS SOB,', [rfReplaceAll, rfIgnoreCase]);
    sqlRezerv_rooming.SQL.Text := StringReplace(sqlRezerv_rooming.SQL.Text, 'RG_C.OSEB as ST_GOSTOV_SOBE,', 'CAST(RG_C.OSEB AS FLOAT) AS ST_GOSTOV_SOBE,', [rfReplaceAll, rfIgnoreCase]);

  end;
end;


function TdmGlaveRezervacij.NiPonudba:Boolean;
begin
  Result := (tblGlaveRezervacijSTATUS.AsString<>'U') AND
            (tblGlaveRezervacijSTATUS.AsString<>'V') AND
            (tblGlaveRezervacijSTATUS.AsString<>'W') AND
            (tblGlaveRezervacijSTATUS.AsString<>'X') AND
            (tblGlaveRezervacijSTATUS.AsString<>'L') AND
            (tblGlaveRezervacijSTATUS.AsString<>'Y');
end;

function TdmGlaveRezervacij.JePonudba(Stat:string):Boolean;
begin
  Result := (stat='U') OR (stat='V') OR (stat='W') OR (stat='X') OR (stat='L') OR (stat='Y');
end;

function TdmGlaveRezervacij.RezervacijaPotrjena:Boolean;
begin
  if StatusRezervDolocilo_prm then
    Result := dmRecpGlob.StatusRezPotrjena(dmDolocila.tblDolocilaSTATUS_D.AsString)
  else
    Result := dmRecpGlob.StatusRezPotrjena(tblGlaveRezervacijSTATUS.AsString)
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

procedure TdmGlaveRezervacij.tblGlaveRezervacijAfterDelete(DataSet: TDataSet);
begin
  dmDolocila.RefreshDolocilo;
end;

procedure TdmGlaveRezervacij.tblGlaveRezervacijAfterOpen(DataSet: TDataSet);
begin
  dmDolocila.RefreshDolocilo;

  statusRezLoad := tblGlaveRezervacijSTATUS.AsString;
end;

procedure TdmGlaveRezervacij.tblGlaveRezervacijAfterPost(
  DataSet: TDataSet);
var
  St1 : string;
begin
  St1 := FPrejStatus;

  tblGlaveRezervacij.Close;
  tblGlaveRezervacij.Open;


  if (not Kontingent_ponudbe_prm) and     { se sproži v primeru, ko ponudbe ne vspreminjajo kontingent informativne rezervacije }
     (JePonudba(St1) <> JePonudba(tblGlaveRezervacijSTATUS.AsString)) then begin { sprememba }
    if tblGlaveRezervacijPOGODBA_ID.AsInteger <> 0 then begin
      dmSQL.Query('select STATUS from POGODBA where POGODBA_ID='+IntToStr(tblGlaveRezervacijPOGODBA_ID.AsInteger), 'dbRecepc');
      if (not dmSQL.Prazno) AND JePosebnaPogodba(dmSQL.SQL.FieldByName('STATUS').AsString) then begin
        if JePonudba(St1) then   // U --> P
          dmDolocila.SpremembaStatusaRezervacije_Kontingent(1)
         else                   // P --> U
           dmDolocila.SpremembaStatusaRezervacije_Kontingent(-1);
      end;
    end;
  end;

  if JeUpdateStatNivoDolocil then begin
    dmSQL.Query('select TIP_GOST_ID,TIP_PROGRAM_ID,TIP_PK_ID from POGODBA where POGODBA_ID='+IntToStr(tblGlaveRezervacijPOGODBA_ID.AsInteger), 'dbRecepc');
    if (not dmSQL.Prazno) then
      dmsql.exec('update REZERV_DOLOCILA set TIP_GOST_ID = '+IntToStr(dmSQL.SQL.FieldByName('TIP_GOST_ID').AsInteger)+
                                      ', TIP_PROGRAM_ID = '+IntToStr(dmSQL.SQL.FieldByName('TIP_PROGRAM_ID').AsInteger)+
                                      ', TIP_PK_ID = '+IntToStr(dmSQL.SQL.FieldByName('TIP_PK_ID').AsInteger)+
             ' where REZERV_DOLOCILA.REZERVACIJA_ID = '+IntToStr(dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger), 'dbRecepc');
    JeUpdateStatNivoDolocil := false;
  end;
end;

procedure TdmGlaveRezervacij.tblGlaveRezervacijBeforeEdit(DataSet: TDataSet);
begin
  FPrejPotrjena := RezervacijaPotrjena;
  FPrejStatus := tblGlaveRezervacijSTATUS.AsString;
  FPog_id := tblGlaveRezervacijPOGODBA_ID.AsInteger;
  FPart_id := tblGlaveRezervacijPARTNER_ID.AsInteger;
  FNosilec_id := tblGlaveRezervacijNOSILEC_ID.AsInteger;
  FAgent_id := tblGlaveRezervacijAGENT_ID.AsInteger;
  FEmail := tblGlaveRezervacijEMAIL.AsString;
  FRCG_ID := tblGlaveRezervacijRCG_ID.AsInteger;

  if RecpGlob.JeIzRCG AND (tblGlaveRezervacijRCG_ID.AsInteger <> frmRCG_case.pRCG_ID) then begin
    tblGlaveRezervacijRCG_ID.AsInteger := frmRCG_case.pRCG_ID;
  end;
end;

procedure TdmGlaveRezervacij.tblGlaveRezervacijBeforeInsert(DataSet: TDataSet);
begin
  FPog_id := 0;
  FPart_id := 0;
  FNosilec_id := 0;
  FAgent_id := 0;
  FEmail := '';
  FRCG_ID := 0;

  if (Recepcija_prm = 'TERME_MB') OR (Recepcija_prm = 'KRKA_ZDR') OR (Recepcija_prm = 'HIT') OR
     (Recepcija_prm = 'LARIX') OR (Recepcija_prm = 'OLIMJE') OR (DefStatusRez_prm='P') then
    FPrejPotrjena := true
  else
    FPrejPotrjena := False; { rezervacija na zacetku ni bila potrjena }
end;

// Igor 19.05.2017 >>
procedure TdmGlaveRezervacij.ObdelajProfilGosta;

  procedure ObdelajObstojecegaGosta;
  var
    R_Nas_ulica,R_Nas_posta,R_Nas_kraj,R_TEL,R_TEL_GSM,R_FAX,R_EMAIL,R_Sporocila,R_Sporocila_prek : string;
    G_Nas_ulica,G_Nas_posta,G_Nas_kraj,G_TEL,G_TEL_GSM,G_FAX,G_EMAIL,G_Sporocila,G_Sporocila_prek : string;
  begin

    R_Nas_ulica  := tblGlaveRezervacijNAS_ULICA.AsString;
    R_Nas_posta  := tblGlaveRezervacijPOSTA_ID.AsString;
    R_Nas_kraj   := tblGlaveRezervacijNAS_POSTA.AsString;
    R_TEL        := tblGlaveRezervacijTEL.AsString;
    R_TEL_GSM    := tblGlaveRezervacijTEL_GSM.AsString;
    R_FAX        := tblGlaveRezervacijFAX.AsString;
    R_EMAIL      := tblGlaveRezervacijEMAIL.AsString;
    R_Sporocila  := tblGlaveRezervacijSPOROCILA.AsString;
    R_Sporocila_prek  := tblGlaveRezervacijSPOROCILA_PREK.AsString;


    dmSQL.Query('select NAS_ULICA, NAS_POSTA POSTA_ID, NAS_KRAJ NAS_POSTA, TEL, TEL_GSM, FAX, EMAIL, SPOROCILA, SPOROCILA_PREK, ZZZSSTEV, '+
                       'CRM, CRM_ID, SPREJET_OBRAZEC, DATUM_PREKLIC '+
                 ' from GOST where GOST_ID='+FloatToStr(SifraGosta), 'DBRECEPC');


    if (not dmSQL.Prazno) {AND
       (dmSQL.SQL.FieldByName('ZZZSSTEV').AsString = '') AND
       (dmSQL.SQL.FieldByName('CRM').AsInteger <> 1) AND
       (dmSQL.SQL.FieldByName('SPREJET_OBRAZEC').AsString <> 'D')} then begin

      G_Nas_ulica  := dmSQL.SQL.FieldByName('NAS_ULICA').AsString;
      G_Nas_posta  := dmSQL.SQL.FieldByName('POSTA_ID').AsString;
      G_Nas_kraj   := dmSQL.SQL.FieldByName('NAS_POSTA').AsString;
      G_TEL        := dmSQL.SQL.FieldByName('TEL').AsString;
      G_TEL_GSM    := dmSQL.SQL.FieldByName('TEL_GSM').AsString;
      G_FAX        := dmSQL.SQL.FieldByName('FAX').AsString;
      G_EMAIL      := dmSQL.SQL.FieldByName('EMAIL').AsString;
      G_Sporocila  := dmSQL.SQL.FieldByName('SPOROCILA').AsString;
      G_Sporocila_prek  := dmSQL.SQL.FieldByName('SPOROCILA_PREK').AsString;


      if (R_Nas_ulica <> G_Nas_ulica) OR
         (R_Nas_posta <> G_Nas_posta) OR
         (R_Nas_kraj  <> G_Nas_kraj) OR
         (R_TEL       <> G_TEL) OR
         (R_TEL_GSM   <> G_TEL_GSM) OR
         (R_FAX       <> G_FAX) OR
         (R_EMAIL     <> G_EMAIL) OR
         (R_Sporocila <> G_Sporocila) OR
         (R_Sporocila_prek <> G_Sporocila_prek) then begin


        if dmSQL.SQL.FieldByName('CRM').AsInteger = 1 then
          MessageDlg('Podatki rezervacije se razlikujejo s podatki gostove kartoteke. '+#13#10+#13#10+
                     'Za PZ goste prepis podatkov z rezervacije ni dovoljeno!',mtWarning,[mbOk],0)

        else if dmSQL.SQL.FieldByName('SPREJET_OBRAZEC').AsString = 'D' then
          MessageDlg('Podatki rezervacije se razlikujejo s podatki gostove kartoteke. '+#13#10+#13#10+
                     'Gost je podpisal obrazec in prepis podatkov z rezervacije ni dovoljeno!',mtWarning,[mbOk],0)

        else if dmSQL.SQL.FieldByName('ZZZSSTEV').AsString <> '' then
          MessageDlg('Podatki rezervacije se razlikujejo s podatki gostove kartoteke. '+#13#10+#13#10+
                     'Za ZZZS goste prepis podatkov z rezervacije ni dovoljeno!',mtWarning,[mbOk],0)


        else if MessageDlg('Podatki rezervacije se razlikujejo s podatki gostove kartoteke. '+#13#10+#13#10+
                      'Želiš prepis podatkov z rezervacije?'+#13#10+
                      'Prekinem?',mtConfirmation,[mbYes,mbNo],0)=mrNo then begin

          dmGosti.aktivengost:=SifraGosta;
          dmGosti.tblgosti.Close;
          dmGosti.tblgosti.Open;
          dmGosti.tblgosti.Edit;
          if (R_Nas_ulica <> G_Nas_ulica) then
            dmGosti.tblgostiNAS_ULICA.AsString := R_Nas_ulica;
          if (R_Nas_posta <> G_Nas_posta) then
            dmGosti.tblgostiNAS_POSTA.AsString := R_Nas_posta;
          if (R_Nas_kraj  <> G_Nas_kraj) then
            dmGosti.tblgostiNAS_KRAJ.AsString := R_Nas_kraj;
          if (R_TEL       <> G_TEL) then
            dmGosti.tblgostiTEL.AsString := R_TEL;
          if (R_TEL_GSM   <> G_TEL_GSM) then
            dmGosti.tblgostiTEL_GSM.AsString := R_TEL_GSM;
          if (R_FAX       <> G_FAX) then
            dmGosti.tblgostiFAX.AsString := R_FAX;
          if (R_EMAIL     <> G_EMAIL) then
            dmGosti.tblgostiEMAIL.AsString := dmGosti.Check_Filter_EmailGosta_prm(R_EMAIL);
          if (R_Sporocila <> G_Sporocila) then
            dmGosti.tblgostiSPOROCILA.AsString := R_Sporocila;
          if (R_Sporocila_prek <> G_Sporocila_prek) then
            dmGosti.tblgostiSPOROCILA_PREK.AsString := R_Sporocila_prek;

          dmGosti.tblgosti.Post;
          dmKronologija.VpisiKronologijo(TekociObrat,AppGlob.Uporabnik,now,'SPREMINJANJE GOSTA  -G:'+FloatToStr(SifraGosta)+' -'+dmGosti.tblgostiNAZIV.AsString+
                                                                                           ' - REZ:'+IntToStr(tblGlaveRezervacijREZERVACIJA_ID.AsInteger));
          dmKronologija.gdpr_gost(AppGlob.Uporabnik, dmGosti.aktivengost, 1, 'HIS', c_gdrp_gost);
        end;

      end;
    end;

  end;

  procedure VpisiNovegaGosta;
  var
    PriimekInIme,Priimek,Ime,Titula, Status,DomTuj : string;
    Nas_ulica,Nas_posta,Nas_kraj,TEL,TEL_GSM,FAX,EMAIL,Sporocila,Sporocila_prek : string;
  begin
    PriimekInIme := DvaApostrofa(tblGlaveRezervacijNAZIV_OSEBA.AsString);
    dmGosti.RazbijPiimekImeGosta(PriimekInIme, Priimek,Ime);

    if (tblGlaveRezervacijDRZAVA_ID.AsInteger=DrzavaDomaci_prm) OR
       ((not Prevedi_prm) AND (not PrevediAll_prm) AND (tblGlaveRezervacijDRZAVA_ID.AsInteger=705)) then
      DomTuj := 'D'
    else
      DomTuj := 'T';

    Status := '1';
    Nas_ulica  := DvaApostrofa(tblGlaveRezervacijNAS_ULICA.AsString);
    Nas_posta  := DvaApostrofa(tblGlaveRezervacijPOSTA_ID.AsString);
    Nas_kraj   := DvaApostrofa(tblGlaveRezervacijNAS_POSTA.AsString);
    TEL        := tblGlaveRezervacijTEL.AsString;
    TEL_GSM    := tblGlaveRezervacijTEL_GSM.AsString;
    FAX        := tblGlaveRezervacijFAX.AsString;
    EMAIL      := tblGlaveRezervacijEMAIL.AsString;
    Sporocila  := tblGlaveRezervacijSPOROCILA.AsString;
    Sporocila_prek  := tblGlaveRezervacijSPOROCILA_PREK.AsString;

    SifraGosta := dmAIOsnovaSeqRCP.NovaSifra('GOST_ID');
    DmSql.exec('INSERT INTO GOST (GOST_ID,TIP_GOST,STALNOST,'+
                                 'NAZIV,PRIIMEK,IME,'+
                                 'SPOL,DRZAVA_ID,DRZAVLJAN_ID,SPOROCILA,SPOROCILA_PREK,'+
                                // 'DAT_ROJSTVA,KRAJ_ROJSTVA,TITULA,'+
                                 'NAS_ULICA, NAS_POSTA, NAS_KRAJ, '+
                                 'TEL, TEL_GSM, FAX, EMAIL, '+
                                 'DATUM_SPREMEMBE, OSEBA_ID_SPREMEMBE)'+
               ' VALUES ('+FloatToStr(SifraGosta)+','+#39+DomTuj+#39+','+#39+Status+#39+','+
                         #39+DvaApostrofa(PriimekInIme)+#39+','+#39+DvaApostrofa(Priimek)+#39+','+#39+DvaApostrofa(Ime)+#39+','+
                         #39+tblGlaveRezervacijSPOL.AsString+#39+','+IntToStr(tblGlaveRezervacijDRZAVA_ID.AsInteger)+','+IntToStr(tblGlaveRezervacijDRZAVA_ID.AsInteger)+','+
                         #39+Sporocila+#39+','+#39+Sporocila_prek+#39+','+
                         //FormatSQLDate(DatRojen)+','+#39+DvaApostrofa(KrajRojen)+#39+','+#39+Titula+#39+','+
                         #39+Nas_ulica+#39+','+#39+Nas_posta+#39+','+#39+Nas_kraj+#39+','+
                         #39+TEL+#39+','+#39+TEL_GSM+#39+','+#39+FAX+#39+','+#39+EMAIL+#39+','+
                         FormatSQLDateTime(Now)+','+IntToStr(AppGlob.Uporabnik)+')','DBRECEPC');
    dmKronologija.VpisiKronologijo(TekociObrat,AppGlob.Uporabnik,now,'HITRI VPIS GOSTA    -G:'+FloatToStr(SifraGosta)+' -'+PriimekInIme+
                                                                                     ' - REZ:'+IntToStr(tblGlaveRezervacijREZERVACIJA_ID.AsInteger));
    dmKronologija.gdpr_gost(AppGlob.Uporabnik, dmGosti.aktivengost, 1, 'HIS', c_gdrp_gost);
    if dmGlaveRezervacij.JeIzPonudbe then begin
      dmDolocila.tblDolocila.Edit;
      dmDolocila.tblDolocilaGOST_ID.AsFloat := SifraGosta;
    end;
  end;


begin
  if (tblGlaveRezervacij.State = dsInsert) OR dmGlaveRezervacij.JeIzPonudbe then begin
    if (SifraGosta=0) then begin
      if (RezObvezniKontakti_prm=2) AND
         (MessageDlg('Potrdi prepis podatkov z rezervacije na gostove kartoteke?',mtConfirmation,[mbYes,mbNo],0)=mrYes) then
        VpisiNovegaGosta;
    end
    else
      ObdelajObstojecegaGosta;
  end;
end;
// Igor 19.05.2017 <<

procedure TdmGlaveRezervacij.tblGlaveRezervacijBeforePost(DataSet: TDataSet);
var
  Tekst, stat : string;
begin
  if not PreveriPodatke then
    Abort;

  { preverimo ali se je spremenil status rezervacije }
//  if JePonudba(FPrejStatus) AND (not JePonudba(tblGlaveRezervacijSTATUS.AsString)) then begin
//    if not PreveriProsteKapacitete then   !!!!!
//      Abort;
//  end;

// Igor 19.05.2017 >>
  if (RezObvezniKontakti_prm<>0) AND (tblGlaveRezervacijPARTNER_ID.AsInteger=0) AND (not HitraR)  then
    ObdelajProfilGosta;
// Igor 19.05.2017 <<


  if (tblGlaveRezervacij.State = dsEdit) then begin

    // Pred postom naredimo kontrolo, èe se med tem ko je bilo okno odprto ni spremenil status rezeravcije (recimo med knjiženjem avansov) ZL-13.3.2025
    stat := '';
    dmSQL.Query('SELECT REZERVACIJA.STATUS, STATUS_REZ.OPIS_1, STATUS_REZ.OPIS_2 FROM REZERVACIJA ' +
                'LEFT JOIN STATUS_REZ ON REZERVACIJA.STATUS = STATUS_REZ.STATUS WHERE REZERVACIJA_ID = ' + IntToStr(tblGlaveRezervacijREZERVACIJA_ID.AsInteger),'dbRecepc');
    if not dmSQL.Prazno then stat := dmSQL.SQL.FieldByName('STATUS').AsString;
    if stat <> '' then
    begin
      if (stat <> statusRezLoad) and (stat <> tblGlaveRezervacijSTATUS.AsString) then // dmGlaveRezervacij.tblGlaveRezervacijSTATUS.AsString then
      begin
        MessageDlg('Med tem ko ste odprli rezervacijo se je spremenil status rezervacije na ' + dmSQL.SQL.FieldByName('STATUS').AsString +
                      ' - ' + dmSQL.SQL.FieldByName('OPIS_2').AsString + sLineBreak + SLineBreak, mtWarning, [mbOK], 0);
          // Nastavimo status, ki je bil vnešen drugje
        dmGlaveRezervacij.tblGlaveRezervacijSTATUS.AsString := stat;

        FPrejStatus := tblGlaveRezervacijSTATUS.AsString;
        FPrejPotrjena := RezervacijaPotrjena;

        dlgRezervacije.cbStatus.ItemIndex := Pos(tblGlaveRezervacijSTATUS.AsString,CrkeStatusa)-1;

      end;
    end;

  end;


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
                                                  tblGlaveRezervacijPARTNER_ID.AsInteger, 99, 99);

//---------------
  if (tblGlaveRezervacij.State = dsInsert) then begin
    Tekst := 'VPIS GLAVE REZERVACIJE - REZ:'+
             IntToStr(tblGlaveRezervacijREZERVACIJA_ID.AsInteger)+
             ' - '     + tblGlaveRezervacijNAZIV_OSEBA.AsString+
             ' status: '+ tblGlaveRezervacijSTATUS.AsString;
    if (Recepcija_prm = 'KRKA_ZDR') OR PrikazProdajnik_prm OR PrikazInspektor_prm then
      Tekst := Tekst + ' Nosilec: '+IntToStr(tblGlaveRezervacijNOSILEC_ID.AsInteger);
    if PrikazAgent_prm then
      Tekst := Tekst + ' Agent: '+IntToStr(tblGlaveRezervacijAGENT_ID.AsInteger);

    dmKronologija.VpisiKronologijo(tblGlaveRezervacijOBRAT_ID.AsInteger,AppGlob.Uporabnik,Now, Tekst);
  end;

  if (tblGlaveRezervacij.State = dsEdit) AND
     ((FNosilec_id <> tblGlaveRezervacijNOSILEC_ID.AsInteger) OR
      (FAgent_id <> tblGlaveRezervacijAGENT_ID.AsInteger) ) then begin
    Tekst := 'SPREMEMBA NOSILCA REZERVACIJE - REZ:'+
             IntToStr(tblGlaveRezervacijREZERVACIJA_ID.AsInteger)+
             ' - '     + tblGlaveRezervacijNAZIV_OSEBA.AsString;
    if (Recepcija_prm = 'KRKA_ZDR') OR PrikazProdajnik_prm OR PrikazInspektor_prm then
      Tekst := Tekst + ' Nosilec: '+IntToStr(tblGlaveRezervacijNOSILEC_ID.AsInteger);
    if PrikazAgent_prm then
      Tekst := Tekst + ' Agent: '+IntToStr(tblGlaveRezervacijAGENT_ID.AsInteger);

    dmKronologija.VpisiKronologijo(tblGlaveRezervacijOBRAT_ID.AsInteger,AppGlob.Uporabnik,Now, Tekst);
  end;

  if (tblGlaveRezervacij.State = dsEdit) AND
     (FEmail<>tblGlaveRezervacijEMAIL.AsString) then begin
    dmKronologija.VpisiKronologijo(tblGlaveRezervacijOBRAT_ID.AsInteger,AppGlob.Uporabnik,Now,
                     'SPREMEMBA GLAVE REZERVACIJE - REZ:'+
                     IntToStr(tblGlaveRezervacijREZERVACIJA_ID.AsInteger)+
                     ' - '     + tblGlaveRezervacijNAZIV_OSEBA.AsString+
                     ' email: '+ tblGlaveRezervacijEMAIL.AsString);
  end;


  if (tblGlaveRezervacij.State = dsEdit) AND
     (FPrejStatus<>tblGlaveRezervacijSTATUS.AsString) then begin
    dmKronologija.VpisiKronologijo(tblGlaveRezervacijOBRAT_ID.AsInteger,AppGlob.Uporabnik,Now,
                     'SPREMEMBA STATUSA REZERVACIJE - REZ:'+
                     IntToStr(tblGlaveRezervacijREZERVACIJA_ID.AsInteger)+
                     ' - '     + tblGlaveRezervacijNAZIV_OSEBA.AsString+
                     ' status: '+ tblGlaveRezervacijSTATUS.AsString);
  end;

  if (tblGlaveRezervacij.State = dsEdit) AND
     ((FPrejStatus<>tblGlaveRezervacijSTATUS.AsString) OR
      (FPog_id <> tblGlaveRezervacijPOGODBA_ID.AsInteger) OR
      (FPart_id <> tblGlaveRezervacijPARTNER_ID.AsInteger) OR
      (FNosilec_id <> tblGlaveRezervacijNOSILEC_ID.AsInteger) OR
      (FAgent_id <> tblGlaveRezervacijAGENT_ID.AsInteger) ) then  { sprememba }
    dmGlaveRezervacij.tblGlaveRezervacijDATUM_UPDATE.AsDateTime := Now;


  if RCG_prm AND (FRCG_ID <> tblGlaveRezervacijRCG_ID.AsInteger)then begin
    frmRCG_case.PosljiRCG(tblGlaveRezervacijRCG_ID.AsInteger, tblGlaveRezervacijREZERVACIJA_ID.AsInteger);
  end
end;

procedure TdmGlaveRezervacij.tblGlaveRezervacijCalcFields(DataSet: TDataSet);
begin
  DataSet['Skrbnik'] := '';
  DataSet['OpisPog'] := '';
  DataSet['OpombaPog'] := '';
  if (tblGlaveRezervacijPOGODBA_ID.AsInteger<>0) then
    try
      dmSQL.Query(KonvertSQL.Prevedi_SQL(
                  'SELECT POGODBA.KON_OSEBA as OPIS, POGODBA.OPOMBE || POGODBA.OPOMBA2 as OPOMBA_POG, POGODBA.OSEBA_ID, OSEBJE.NAZIV '+
                   ' FROM POGODBA left outer join OSEBJE on POGODBA.OSEBA_ID = OSEBJE.OSEBA_ID '+
                  ' WHERE POGODBA.POGODBA_ID='+IntToStr(tblGlaveRezervacijPOGODBA_ID.AsInteger)), 'dbRecepc');

      if not dmSQL.Prazno then begin
        DataSet['Skrbnik'] := dmSQL.SQL.FieldByName('NAZIV').AsString;
        DataSet['OpisPog'] := dmSQL.SQL.FieldByName('OPIS').AsString;

        DataSet['OpombaPog'] := PrevedenTekst('•  POGODBA: ') + IntToStr(tblGlaveRezervacijPOGODBA_ID.AsInteger) +
                      '  ' + dmSQL.SQL.FieldByName('OPIS').AsString +
                      #13#10#13#10;

        if TrimS(dmSQL.SQL.FieldByName('OPOMBA_POG').AsString,#13#10) <> '' then
          DataSet['OpombaPog'] := DataSet['OpombaPog'] +
                                  TrimS(dmSQL.SQL.FieldByName('OPOMBA_POG').AsString,#13#10) +
                                  #13#10;

      end;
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
//I  Partner := sqlGlaveRezervacijPARTNER_ID.AsInteger;
//I  if Partner>0 then
//I    sqlGlaveRezervacijNAZIV.AsString := NazivPartnerja(Partner);

//I  try
//I    dmSQL.Query('select PROSTOR_ID from REZERV_PROSTORI '+
//I                'where REZERVACIJA_ID='+IntToStr(sqlGlaveRezervacijREZERVACIJA_ID.AsInteger)+
//I                 ' AND DOLOCILO_ID='+IntToStr(sqlGlaveRezervacijDOLOCILO_ID.AsInteger), 'dbRecepc');
//I    if not dmSQL.Prazno then
//I      DataSet['FizicnaSoba'] := dmSQL.SQL.FieldByName('PROSTOR_ID').AsInteger;
//I  except
//I  end;

  DataSet['Stat_Rez'] := dmRecpGlob.OpisStatusRezervacije(1,sqlGlaveRezervacijSTATUS_R.AsString);

  if sqlGlaveRezervacijCRM.AsInteger=1 then
    sqlGlaveRezervacij['JeCRM'] := 1;

//I  if (sqlGlaveRezervacijGOST_ID.Value <> 0) AND SAVA_Tocka_prm then begin
//I    dmsql.query('SELECT CRM, NIVO_CLANSTVA FROM GOST WHERE GOST_ID='+FloatToStr(sqlGlaveRezervacijGOST_ID.Value),'dbRecepc');
//I    if (not dmSQL.Prazno) then begin
//I      if (dmSQL.SQL.FieldByName('CRM').AsInteger=1) then begin
//I        sqlGlaveRezervacij['JeCRM'] := 1;
//I        sqlGlaveRezervacij['CRMstatus'] := NazivCRM_razreda(dmSQL.SQL.FieldByName('NIVO_CLANSTVA').AsInteger);
//I      end;
//I    end;
//I  end;


//I  sqlGlaveRezervacijObrat.AsString := NazivObrata(sqlGlaveRezervacijOBRAT_ID.AsInteger);

  sqlGlaveRezervacijStNoci.AsInteger := Trunc(sqlGlaveRezervacij['DATUM_KON'])-Trunc(sqlGlaveRezervacij['DATUM_ZAC']);
  sqlGlaveRezervacijStNocitev.AsInteger := (Trunc(sqlGlaveRezervacij['DATUM_KON'])-Trunc(sqlGlaveRezervacij['DATUM_ZAC'])) *
                                           sqlGlaveRezervacijKOLIKO_OSEB.AsInteger;


  sqlGlaveRezervacijSteviloOseb.AsString := IntToStr(sqlGlaveRezervacijKOLIKO_OSEB.AsInteger);
  if (sqlGlaveRezervacijKOLIKO_OTROK.AsInteger <> 0) AND (RezOtrok_prm OR RezOtrokPopust_prm) then
    sqlGlaveRezervacijSteviloOseb.AsString := sqlGlaveRezervacijSteviloOseb.AsString +
                                           ' (' +IntToStr(sqlGlaveRezervacijKOLIKO_OTROK.AsInteger)+')';

{  if VarIsNull(DataSet['OSEBA_ID']) or
     not dmPrijava.tblPrijava.Locate('OSEBA_ID',DataSet['OSEBA_ID'],[]) then
    DataSet['Zadnja sprememba'] := ''
  else
    DataSet['Zadnja sprememba'] := dmPrijava.tblPrijava['NAZIV'];}

//I  if sqlGlaveRezervacijOSEBA_ID.AsInteger <> 0 then
//I    sqlGlaveRezervacij['Zadnja sprememba'] := NazivOsebja(sqlGlaveRezervacijOSEBA_ID.AsInteger);

//I  if sqlGlaveRezervacijOSEBA_ID_R.AsInteger <> 0 then
//I    sqlGlaveRezervacij['PrviVpis'] := NazivOsebja(sqlGlaveRezervacijOSEBA_ID_R.AsInteger);

    if (PrometNosilec_pog_prm OR (Recepcija_prm='BLED_GHT')) AND (sqlGlaveRezervacijNOSILECIZPOG.AsString<>'') then
      sqlGlaveRezervacij['NosilecPogodbe'] := sqlGlaveRezervacijNOSILECIZPOG.AsString
    else
      sqlGlaveRezervacij['NosilecPogodbe'] := sqlGlaveRezervacijNOSILECIZREZ.AsString;


//I  if sqlGlaveRezervacijPOGODBA_ID.AsInteger <> 0 then begin
//I    if (not PrometNosilec_pog_prm) AND (sqlGlaveRezervacijNOSILEC_ID.AsInteger <> 0) then
//I      sqlGlaveRezervacij['NosilecPogodbe'] := NazivOsebja(sqlGlaveRezervacijNOSILEC_ID.AsInteger)
//I    else
//I      sqlGlaveRezervacij['NosilecPogodbe'] := NazivNosilcaPogodbe(sqlGlaveRezervacijPOGODBA_ID.AsInteger);
//I    sqlGlaveRezervacijOpisPogodbe.AsString := OpisIzPogodbe(sqlGlaveRezervacijPOGODBA_ID.AsInteger);
//I  end
//I  else if sqlGlaveRezervacijNOSILEC_ID.AsInteger <> 0 then
//I    sqlGlaveRezervacij['NosilecPogodbe'] := NazivOsebja(sqlGlaveRezervacijNOSILEC_ID.AsInteger);

//I  if sqlGlaveRezervacijNAR_PARTNER_ID.AsInteger <> 0 then
//I    sqlGlaveRezervacijPlacnik.AsString := NazivPartnerja(sqlGlaveRezervacijNAR_PARTNER_ID.AsInteger);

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

//I  if (not IzPogodbe) AND (dlgKriterijRezervacije.rgCenik.ItemIndex=1) OR (Recepcija_prm='BLED_GHT') then
//I    sqlGlaveRezervacijNAZIV_CENIKA.AsString := NazivCenika(sqlGlaveRezervacijPOGODBA_CEN.AsInteger);


  sqlGlaveRezervacijPromet.AsFloat := 0;
  Promet := 0;
  if RacunajPromet AND
    ((sqlGlaveRezervacij['STATUS'] <> 'S') OR (frmRezervacije.SamoStorno)) then begin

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
{      sqlGlaveRezervacij.SQL.Text :=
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
      'REZERV_DOLOCILA.TIP_GOST_ID, TIP_GOST.NAZIV as Naziv_TG,'#13+
      'REZERV_DOLOCILA.TIP_PROGRAM_ID, TIP_PROGRAM.NAZIV as Naziv_TP,'#13+
      'REZERV_DOLOCILA.TIP_PK_ID, TIP_PRODKANAL.NAZIV as Naziv_PK,'#13+
      'REZERVACIJA.STATUS as STATUS_R, REZERVACIJA.DAT_REZERVACIJA, REZERVACIJA.POGODBA_ID, '#13+
      'REZERV_DOLOCILA.STATUS, REZERVACIJA.PARTNER_ID, REZERVACIJA.NAR_PARTNER_ID, REZERV_DOLOCILA.TIP_PROSTORA,'#13+
      'REZERV_DOLOCILA.OSEBA_ID, REZERV_DOLOCILA.DATUM_UPDATE, REZERVACIJA."OSEBA_ID" as OSEBA_ID_R,REZERVACIJA.NOSILEC_ID,'+
      'REZERV_DOLOCILA.OPOMBA, REZERV_DOLOCILA.POGODBA_ID as POGODBA_CEN, REZERV_DOLOCILA.GOST_ID, REZERV_DOLOCILA.AKONTACIJA,'#13+
      'REZERVACIJA.NAZIV_OSEBA as IME_GOSTA, REZERVACIJA.NAS_ULICA as NASLOV, REZERVACIJA.POSTA_ID||'' ''||REZERVACIJA.NAS_POSTA as KRAJ, '#13+
      'REZERVACIJA.EMAIL, REZERVACIJA.VABILO,DRZAVA.OZNAKA as DRZAVA, JEZIKOVNA_SKUPINA.NAZIV as JEZIKOVNA_SKUPINA, REZERVACIJA.TUJA_SIFRA, '#13+
      'REZERVACIJA.TEL, REZERVACIJA.TEL_GSM, REZERVACIJA.FAX, REZERVACIJA.SPOROCILA, REZERVACIJA.SPOROCILA_PREK '#13+
      'FROM REZERV_DOLOCILA left outer join TIP_GOST on REZERV_DOLOCILA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID '#13+
                          ' left outer join TIP_PROGRAM on REZERV_DOLOCILA.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID '#13+
                          ' left outer join TIP_PRODKANAL on REZERV_DOLOCILA.TIP_PK_ID = TIP_PRODKANAL.TIP_PK_ID '#13+
         ', REZERVACIJA left outer join DRZAVA on REZERVACIJA.DRZAVA_ID = DRZAVA.DRZAVA_ID '#13+
                      ' left outer join JEZIKOVNA_SKUPINA on REZERVACIJA.JEZIK_SK = JEZIKOVNA_SKUPINA.JEZIKOVNA_SKUPINA '#13+
      'WHERE'#13+
      '( REZERVACIJA.REZERVACIJA_ID = REZERV_DOLOCILA.REZERVACIJA_ID )'#13+
      'AND'#13+
      '( REZERVACIJA.POGODBA_ID = :TEKOCI )'#13;
 }
      sqlGlaveRezervacij.SQL.Text := sqlRez_osnova.SQL.Text + ' WHERE REZERVACIJA.POGODBA_ID = :TEKOCI '#13;

      if not dmPogodbe.PrikaziVseRez then begin
        sqlGlaveRezervacij.SQL.Text := sqlGlaveRezervacij.SQL.Text +
                                       ' AND (REZERV_DOLOCILA.DATUM_ZAC >= '+FormatSQLDate(dmPogodbe.DatumOd)+')';
        if dmPogodbe.DatumDo  <> 0 then
          sqlGlaveRezervacij.SQL.Text := sqlGlaveRezervacij.SQL.Text +
                                         ' AND (REZERV_DOLOCILA.DATUM_ZAC <= '+FormatSQLDate(dmPogodbe.DatumDo)+')';
      end;

      if not dmPogodbe.PrikaziStorno then
        sqlGlaveRezervacij.SQL.Text := sqlGlaveRezervacij.SQL.Text + ' AND (coalesce(REZERV_DOLOCILA.STATUS,'''+' '+''')<>'''+'S'+''')';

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

function TdmGlaveRezervacij.SinhronizirajTabelo(pRezId:Integer):Boolean;
begin
  Result := True;
  if UporabiSQL then
    begin
      AktivnaRezerv := pRezId;
//      AktivnaRezerv := sqlGlaveRezervacijREZERVACIJA_ID.AsInteger;
      tblGlaveRezervacij.Close;
      tblGlaveRezervacij.Open;

//      Result := tblGlaveRezervacijREZERVACIJA_ID.AsInteger = sqlGlaveRezervacijREZERVACIJA_ID.AsInteger;
      Result := tblGlaveRezervacijREZERVACIJA_ID.AsInteger = pRezId;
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
  Result := PreveriStatus and PreveriPartnerja and PreveriPlacnika and PreveriDrzavo and PreveriOsebo and PreveriNosilca and PreveriAgenta and PreveriVabilo and PreveriSpol;
end;

function TdmGlaveRezervacij.PreveriSeznam:Boolean;
begin
  with dmDolocila do
    Result := not (tblDolocila.EOF and tblDolocila.BOF);
  if not Result then
    SplosnaNapaka('Seznam doloèil ne sme biti prazen !');
end;

function TdmGlaveRezervacij.PreveriStatus : boolean;
begin
  Result := true;
  if (Trim(tblGlaveRezervacijSTATUS.AsString) = '') then begin
    Result := false;
    SplosnaNapaka('Status rezervacije ni podan !');

    if dlgRezervacije.cbStatus.CanFocus then
       dlgRezervacije.cbStatus.setfocus;
  end;

end;

function TdmGlaveRezervacij.PreveriOsebo : boolean;
begin
  Result := true;
// Igor 19.05.2017 >>
  if (not HitraR) AND
     ( (tblGlaveRezervacij.State = dsInsert) OR dmGlaveRezervacij.JeIzPonudbe) then begin

    if (Recepcija_prm='BLED_GHT') OR (Recepcija_prm='KRKA_ZDR') OR (RezObvezniKontakti_prm<>0) then
      Result := tblGlaveRezervacijNAZIV_OSEBA.AsString <> '';

    if not Result then begin
      SplosnaNapaka('Naziv gosta v rezervaciji ni podan !');
      tblGlaveRezervacijNAZIV_OSEBA.FocusControl;
    end
    else if (RezObvezniKontakti_prm<>0) AND (tblGlaveRezervacijSTATUS.AsString <> 'I') then begin
      Result :=   ( (tblGlaveRezervacijNAS_ULICA.AsString <> '') AND
                    ((tblGlaveRezervacijPOSTA_ID.AsString <> '') OR (tblGlaveRezervacijNAS_POSTA.AsString <> '')) )
                  OR
                  ( (tblGlaveRezervacijTEL.AsString <> '') OR (tblGlaveRezervacijTEL_GSM.AsString <> '') )
                  OR
                  ( tblGlaveRezervacijFAX.AsString <> '' )
                  OR
                  ( tblGlaveRezervacijEMAIL.AsString <> '' );

      if not Result then begin
        SplosnaNapaka('Kontaktni podatki gosta v rezervaciji niso podani !');
        tblGlaveRezervacijNAS_ULICA.FocusControl;
      end;

    end;

  end;
// Igor 19.05.2017 <<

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

function TdmGlaveRezervacij.PreveriSpol : boolean;
begin
  Result := true;
  if (Recepcija_prm='BLED_GHT') AND (not HitraR) AND (tblGlaveRezervacijSPOL.AsString = 'X') then begin

     Result := false;
     SplosnaNapaka('Podatek o spolu ni podan !');
     tblGlaveRezervacijSPOL.FocusControl;

     if dlgRezervacije.edSpol.CanFocus then
       dlgRezervacije.edSpol.setfocus;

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
// Igor 06.06.2017 >>
    Result := ((RezObvezniKontakti_prm=0) AND (not DefDrzavaNullRez_prm)) OR HitraR;
    if not Result then begin
      if Prevedi_prm then
        SplosnaNapaka('Drzava nije upisana !')
      else
        SplosnaNapaka('Država ni doloèena !');
      tblGlaveRezervacijDRZAVA_ID.FocusControl;
    end;
// Igor 06.06.2017 <<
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
      if (tblGlaveRezervacij.State in [dsBrowse,dsInactive]) OR IzNapotnice OR //(tblGlaveRezervacijRCG_ID.AsInteger<>0) OR
         ((tblGlaveRezervacij.State in [dsEdit]) AND (tblGlaveRezervacijNAZIV_OSEBA.AsString<>'')) then Exit;

      if PartnerObstaja(tblGlaveRezervacijPARTNER_ID.AsInteger, pozor) then begin

        if tblGlaveRezervacijRCG_ID.AsInteger<>0 then begin
          tblGlaveRezervacij['NAS_ULICA;POSTA_ID;NAS_POSTA;DRZAVA_ID'] :=
                wstblPartner['NAS_ULICA;POSTA_ID;NAZIVPOSTA;DRZAVA_ID'];
          if tblGlaveRezervacijTEL.AsString = '' then
            tblGlaveRezervacijTEL.AsString := wstblPartnerTEL.AsString;
          if tblGlaveRezervacijFAX.AsString = '' then
            tblGlaveRezervacijFAX.AsString := wstblPartnerFAX.AsString;
          if tblGlaveRezervacijEMAIL.AsString = '' then
            tblGlaveRezervacijEMAIL.AsString := wstblPartnerEMAIL.AsString;
        end
        else
          tblGlaveRezervacij['NAZIV_OSEBA;NAS_ULICA;POSTA_ID;NAS_POSTA;TEL;FAX;EMAIL;DRZAVA_ID'] :=
                wstblPartner['KON_OSEBA;NAS_ULICA;POSTA_ID;NAZIVPOSTA;TEL;FAX;EMAIL;DRZAVA_ID'];

        if tblGlaveRezervacij['DRZAVA_ID'] = null then
          tblGlaveRezervacij['DRZAVA_ID'] := DrzavaDomaci_prm;
      end;
    end;
end;

function TdmGlaveRezervacij.NovaRezervacija:Integer;
{ Kreira novo prazno rezervacijo in vrne njeno sifro }
begin
  tblGlaveRezervacij.Insert;
  tblGlaveRezervacij['PROSTOR_AUTOCREATE'] := 0;
  Result := tblGlaveRezervacijREZERVACIJA_ID.AsInteger;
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
//      if CopyFile(Pchar(OpenDoc.FileName), Pchar(NewName), false) then begin
      //if RenameFile(OpenDoc.FileName, NewName) then begin

      if BrisiDokumenti_prm then
        Ok := RenameFile(OpenDoc.FileName, NewName)
      else
        Ok := CopyFile(Pchar(OpenDoc.FileName), Pchar(NewName), false);

      if Ok then begin
        ImeDat := NewName;
        IdiVen := true;
        Result := True;
      end
      else begin
        Retry := true;
        IdiVen := MessageDlg(PrevedenTekst('Pri prenosu dokumenta je prišlo do napake! Preveri ali je izvorni dokument odprt.'+#13#10+#13#10+
                                           '                                       PONOVIM POSTOPEK?'),mtConfirmation, [mbYes, mbNo], 0) <> mrYes;
        Result := False;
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

procedure TdmGlaveRezervacij.sqlRezerv_alarmiCalcFields(DataSet: TDataSet);
begin
  sqlRezerv_alarmiVpisnik.AsString := NazivOsebja(sqlRezerv_alarmiOSEBA_ID.AsInteger);
end;

procedure TdmGlaveRezervacij.sqlRezerv_gostiBeforePost(DataSet: TDataSet);
  function IsEmptyOrNull(const Value: Variant): Boolean;
  begin
    Result := VarIsClear(Value) or VarIsEmpty(Value) or VarIsNull(Value) or (VarCompareValue(Value, Unassigned) = vrEqual);
    if (not Result) and VarIsStr(Value) then
      Result := Value = '';
  end;
begin

//  if IsEmptyOrNull(DataSet.FieldByName('PRIIMEK').AsVariant) then
//  begin
//    ShowMessage('Priimek je obvezen podatek!');
////    DataSet.FieldByName('PRIIMEK').FocusControl;
//    Abort;
//  end;
//  if IsEmptyOrNull(DataSet.FieldByName('IME').AsVariant) then
//  begin
//    ShowMessage('Ime je obvezen podatek!');
////    DataSet.FieldByName('IME').FocusControl;
//    Abort;
//  end;
//  if IsEmptyOrNull(DataSet.FieldByName('SPOL').AsVariant) then
//  begin
//    ShowMessage('Spol je obvezen podatek!');
////    DataSet.FieldByName('SPOL').FocusControl;
//    Abort;
//  end;
//  if IsEmptyOrNull(DataSet.FieldByName('TIP_OS_DOK').AsVariant) then
//  begin
//    ShowMessage('Tip osebnega dokumenta je obvezen podatek!');
////    DataSet.FieldByName('TIP_OS_DOK').FocusControl;
//    Abort;
//  end;
//  if IsEmptyOrNull(DataSet.FieldByName('ID_OS_DOK').AsVariant) then
//  begin
//    ShowMessage('Številka osebnega dokumenta je obvezen podatek!');
////    DataSet.FieldByName('ID_OS_DOK').FocusControl;
//    Abort;
//  end;
//  if (DataSet.FieldByName('DAT_ROJSTVA').AsDateTime = NullDate) then
//  begin
//    ShowMessage('Datum rojstva je obvezen podatek!');
////    DataSet.FieldByName('DAT_ROJSTVA').FocusControl;
//    Abort;
//  end;
//  if IsEmptyOrNull(DataSet.FieldByName('DRZAVA_ID').AsVariant) then
//  begin
//    ShowMessage('Država gosta je obvezen podatek!');
////    DataSet.FieldByName('DRZAVA_ID').FocusControl;
//    Abort;
//  end;
end;

procedure TdmGlaveRezervacij.sqlRezerv_gostiCalcFields(DataSet: TDataSet);
begin
  if sqlRezerv_gostiREZERV_PROSTORI_AI.AsInteger <> 0 then begin

    dmSQL.Query('select PROSTOR_ID from REZERV_PROSTORI where REZERV_PROSTORI_AI = ' + IntToStr(sqlRezerv_gostiREZERV_PROSTORI_AI.AsInteger), 'dbRecepc');
    if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('PROSTOR_ID').AsInteger <> 0) then
      sqlRezerv_gostiPROSTOR_ID.AsInteger := dmSQL.SQL.FieldByName('PROSTOR_ID').AsInteger;

  end;
end;

procedure TdmGlaveRezervacij.sqlRezerv_gostiNewRecord(DataSet: TDataSet);
begin
  sqlRezerv_gostiREZERV_GOSTI_AI.AsInteger := dmAiOsnovaSeqRCP.NovaSifra('REZERV_GOSTI_AI');
  sqlRezerv_gostiREZERVACIJA_ID.AsInteger := dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger;
  sqlRezerv_gostiDATUM_VPISA.AsDateTime := Now;
  sqlRezerv_gostiOSEBA_ID.AsInteger := AppGlob.Uporabnik;
end;

end.
