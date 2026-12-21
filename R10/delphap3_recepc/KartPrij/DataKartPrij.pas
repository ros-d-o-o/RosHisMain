unit DataKartPrij;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms,
  Dialogs, Db, wwidlg, wwDialog, VingCard, Inhova, ExtCtrls,
  lcc_web_xxxx0007_TLB, XSBuiltIns, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, 
  FireDAC.Comp.Client,global_params,AppGlob,FormDelamPozor,IniFiles,ComObj;
//branko preveri

  function BlockInput(fBlockInput: Boolean): DWORD; stdcall; external 'user32.DLL';

  function berikarto(DRIVER,SERVER,USER,PASS: string;port: Integer;datumod:WideString;datumdo:WideString; vrsta: Integer): boolean; stdcall;external 'konica.dll';
  function beriID(port: Integer): Widestring;stdcall;external 'konica.dll';

//  function Kodiraj(ValidFrom:TDateTime;ValidTo:TDateTime;Building:integer;RoomNo:integer;RoomAdd:integer;CustomerNo:integer):double; external 'OrbitaCode.dll';

//{$DEFINE MERTA_LCC}

Const
TekociObratTmp=1;

{type
  TInsert = function(Card: Integer): WordBool;
  TDelete = function(Card: Integer): WordBool;
  TSet_Server = procedure(const Value: WideString);}


// DATAPAN
type
  Tpisisobo=function  (gost_id:ShortString; V_od,V_do:TDateTime):ShortString ;
  Tdodajsobo = function(soba: ShortString): Boolean;
  Tinit = function(SERVER, UserName, PASS, DBCATALOG, BEPI_INI_PATH: ShortString): boolean;
  Tbrisisobo_kartica=function (kartica_id: String): Boolean;
  Tbrisisobo_gost=function  (gost_id:Integer):Boolean;
  Tbrisisobo=function(soba_id: ShortString): Boolean;
  Tdeinit=function:boolean;

// GANTNER
type
  Tgetcardnumber = function: ShortString;
  Tgetcardstatus = function: ShortString;
  Twritecard = function(STKARTICE,SERVICEID,MID:Shortstring;datum_od,datm_do:TDateTime): Boolean;
  Tclearcard = function: boolean;
  Tgetlockernumber = function: ShortString;
  Tsetcarddata = function(STKARTICE,NAZIV, DATA: ShortString): Boolean;
  Tgetcarddata = function(STKARTICE,NAZIV:ShortString;var DATA:ShortString):Boolean ;
  Tgetexcesslist = function:ShortString;
  Tgetdebt = function:ShortString;
  TinitG = procedure(N_IP,N_PORT:String);

// METRA XML
  type TKartica= class(TObject)
    rezultat:Integer;
    Stevlka:ShortString;
    napaka:boolean;
    napaka_opis:ShortString;
  end;

  type TIIrezultat=class(TObject)
    rezultat:Integer;
    userdata:ShortString;
    napaka:boolean;
    napaka_opis:ShortString;
  end;

type
  TMinit = function(link:ShortString;port:Integer):boolean;
  TMdeinit = procedure;
  TMGetCard = function(pos,device,Timeout,IssueCount:Integer):Tkartica;
  TMItemIssue=function(pos,user:Integer;item,card,userdata,uid,description:ShortString;datefrom,dateto:TdateTime):TIIrezultat;
  TTicketErase=function(st_kartice,UserData:ShortString):boolean;


type
  TdmKartPrij = class(TDataModule)
    sqlKartPrij: TFDQuery;
    dsKartPrij: TDataSource;
    sqlKartPrijKART_AI: TFloatField;
    sqlKartPrijTIP_KART: TStringField;
    sqlKartPrijOBRAT_ID: TFloatField;
    sqlKartPrijPRIJAVA_ID: TFloatField;
    sqlKartPrijPLACNIK_ID: TFloatField;
    sqlKartPrijIMEGOSTA: TStringField;
    sqlKartPrijPROSTOR_ID: TFloatField;
    sqlKartPrijST_KARTICE: TStringField;
    sqlKartPrijDAT_PRI: TDateTimeField;
    sqlKartPrijDAT_ODH: TDateTimeField;
    sqlKartPrijNAZIVSTORITVE: TStringField;
    sqlKartPrijCENIK_AI: TFloatField;
    sqlKartPrijNazivObrata: TStringField;
    ListaGostovKartPrij: TwwLookupDialog;
    sqlKartPrij_gosti: TFDQuery;
    sqlKartPrij_gostiKART_AI: TFloatField;
    sqlKartPrij_gostiTIP_KART: TStringField;
    sqlKartPrij_gostiOBRAT_ID: TFloatField;
    sqlKartPrij_gostiPRIJAVA_ID: TFloatField;
    sqlKartPrij_gostiPLACNIK_ID: TFloatField;
    sqlKartPrij_gostiIMEGOSTA: TStringField;
    sqlKartPrij_gostiPROSTOR_ID: TFloatField;
    sqlKartPrij_gostiST_KARTICE: TStringField;
    sqlKartPrij_gostiDAT_PRI: TDateTimeField;
    sqlKartPrij_gostiDAT_ODH: TDateTimeField;
    sqlKartPrij_gostiNAZIVSTORITVE: TStringField;
    sqlKartPrij_gostiCENIK_AI: TFloatField;
    sqlKartPrij_gostiNazivObrata: TStringField;
    SQL: TFDQuery;
    sqlPripravaKP: TFDQuery;
    dsPripravaKP: TDataSource;
    sqlPripravaKPKART_AI: TFloatField;
    sqlPripravaKPTIP_KART: TStringField;
    sqlPripravaKPOBRAT_ID: TFloatField;
    sqlPripravaKPPRIJAVA_ID: TFloatField;
    sqlPripravaKPPLACNIK_ID: TFloatField;
    sqlPripravaKPIMEGOSTA: TStringField;
    sqlPripravaKPPROSTOR_ID: TFloatField;
    sqlPripravaKPST_KARTICE: TStringField;
    sqlPripravaKPDAT_PRI: TDateTimeField;
    sqlPripravaKPDAT_ODH: TDateTimeField;
    sqlPripravaKPNAZIVSTORITVE: TStringField;
    sqlPripravaKPCENIK_AI: TFloatField;
    sqlPripravaKPZAC_SALDO: TFloatField;
    sqlPripravaKPSALDO: TFloatField;
    sqlPripravaKPNazivObrata: TStringField;
    sqlPripravaKPNazivPartnerja: TStringField;
    wwLookupDialog1: TwwLookupDialog;
    sqlPripravaKPREZERVACIJA_ID: TFloatField;
    sqlPripravaKPDOLOCILO_ID: TFloatField;
    sqlKartPrij_gostiREZERVACIJA_ID: TFloatField;
    sqlKartPrij_gostiDOLOCILO_ID: TFloatField;
    sqlKartPrij_gostiNazivPartnerja: TStringField;
    sqlPripravaKPStatusSobe: TStringField;
    sqlPripravaKPSTEV_KARTICE: TStringField;
    procedure sqlKartPrijCalcFields(DataSet: TDataSet);
    procedure sqlKartPrij_gostiCalcFields(DataSet: TDataSet);
    procedure dmKartPrijCreate(Sender: TObject);
    procedure sqlPripravaKPCalcFields(DataSet: TDataSet);
    procedure sqlPripravaKPNewRecord(DataSet: TDataSet);
    procedure sqlPripravaKPAfterPost(DataSet: TDataSet);
    procedure sqlPripravaKPBeforePost(DataSet: TDataSet);
    procedure dmKartPrijDestroy(Sender: TObject);
    procedure TCtimeout(Sender:Tobject);
    procedure ListaGostovKartPrijInitDialog(Dialog: TwwLookupDlg);
    procedure sqlPripravaKPBeforeDelete(DataSet: TDataSet);
  private
    { Private declarations }
    JeInsert : boolean;
    st:string;
    procedure Exec(const SQLStavek,DBName:string);
    { Query brez rezultata }
    procedure Query(const SQLStavek,DBName:string);
    { Query z rezultatom }
    function Prazno:Boolean;
    { Vrne true, ce je rezultat querya prazen }
    function PodajAccessIzRez(Obrat,Soba, Rez,Dol : LongInt;
                                       var H_OK,A_OK : boolean;
                                       var Access : Integer;
                                       var A_UraDo : TDateTime) : boolean;
    function PodajAccessStoritve(Obrat,Soba, S_Ai,P_Id : LongInt;
                                       var H_OK,A_OK : boolean;
                                       var Access : Integer;
                                       var A_UraDo : TDateTime) : boolean;
  public
    { Public declarations }
    StKartice : string;
    Kart_ai : LongInt;
    VingCard : Variant;
    SaltoCancel : boolean;

    Function InsertKartica(Tip:String;Znesek:Double;Vo:Integer):Boolean;
    {Tip - tip kartice "I", Znesek = saldo in zac_saldo, Vo : 1-Write pisalec}
    Function UpdateSaldoKartica(Stevilka:String;Zac_saldo:Double;Znesek:Double):Boolean;
    Function DeleteKartica(Stevilka:String):Boolean;
    Function CheckKartica(Stevilka:String):Double;

    Function RazveljaviKartico(ID:integer; Stevilka:String):Boolean;
  end;

var
  dmKartPrij: TdmKartPrij;
  VC: TVingCard;
  INH: TInhova;
  LCCxxxx00071: LCCxxxx0007;
  timeout : boolean; //timeout za branje wingcard


  procedure KreirajVCV;
  procedure RegistrirajVCV;

  procedure ObdelajVingCard(ID, Komanda : byte; Priseli : boolean;
                            Soba_old,Soba_new : word; Prijava : LongInt; ImeGosta : string;
                            DatumOd,DatumDo : TDateTime; StCard : LongInt);

  function ObdelajVCVision(ID : byte; KartAI : LongInt;
                            ObratId, Soba_old,Soba_new : LongInt; Prijava : LongInt; ImeGosta : string;
                            DatumOd,DatumDo : TDateTime; StCard : string) : boolean;

  function ObdelajSALTO(ID : byte; KartAI : LongInt;
                            ObratId, Soba_old,Soba_new : LongInt; Prijava : LongInt; ImeGosta : string;
                            DatumOd,DatumDo : TDateTime; StCard : string) : boolean;

  function ObdelajRFID(ID : byte; KartAI : LongInt;
                            ObratId, Soba_old,Soba_new : LongInt; Prijava : LongInt; ImeGosta : string;
                            DatumOd,DatumDo : TDateTime; StCard : string) : boolean;

  procedure ObdelajDATAPAN(ID : byte; KartAI : LongInt;
                           ObratId,Soba_old,Soba_new : LongInt; Prijava : Double; GostID,ImeGosta : string;
                           DatumOd,DatumDo : TDateTime; StCard : String);

  function ObdelajProTrade(ID : byte; KartAI : LongInt;
                            ObratId, Soba_old,Soba_new : LongInt; Prijava : LongInt; ImeGosta : string;
                            DatumOd,DatumDo : TDateTime; StCard : string) : boolean;

  procedure ObdelajInhova(ID : byte; KartAI : LongInt;
                          ObratId, Soba_old,Soba_new : LongInt; Prijava : LongInt; ImeGosta : string;
                          DatumOd,DatumDo : TDateTime; StCard : string);


  procedure PrenosStKart_metra(KartAI : LongInt;
                               Obrat, Soba, Prijava : LongInt;
                               ImeG : string;
                               StK : string;
                               DatumOd,DatumDo : TDateTime;
                               Access : LongInt;
                               InvalidVhod : boolean;
                               M_A_UraDo : TDateTime;
                               Nova : boolean);

  procedure ObdelajMETRA(Komanda : byte; Priseli : boolean;
                         Ident, Soba : LongInt;
                         ImeGosta : string;
                         DatumOd,DatumDo : TDateTime);

  Procedure PisiMETRA(ID : byte; KartAI : LongInt; {Handle : String; Priseli_M : boolean;}
                           Access, Obrat_M, Soba_M : LongInt;
                           Prijava_M : Double;
                           GostID_M, ImeGosta_M : string;
                           DatumOd_M,DatumDo_M : TDateTime);
  Procedure PisiMETRA_OCX(ID : byte; KartAI : LongInt; {Handle : String; Priseli_M : boolean;}
                           Access, Obrat_M, Soba_M : LongInt;
                           Prijava_M : Double;
                           GostID_M, ImeGosta_M : string;
                           DatumOd_M,DatumDo_M : TDateTime;
                           M_H_OK,M_A_OK : boolean; M_A_UraDo : TDateTime;
                           InvalidVhod : boolean;
                           Soba_zapest : byte);
  function GetMetraKartica : string;



  procedure CitajInPrikaziKartico;

  procedure ObdelajOrbitaLock(ID : byte; KartAI : LongInt;
                              Access, ObratId, Soba_old,Soba_new : LongInt; Prijava : LongInt; ImeGosta : string;
                              DatumOd,DatumDo : TDateTime);
                        
  procedure ObdelajKonica(ID : byte; KartAI : LongInt;
                        Access, ObratId, Soba_old,Soba_new : LongInt; Prijava : LongInt; ImeGosta : string;
                        DatumOd,DatumDo : TDateTime);

  procedure ObdelajGANTNER(ID : byte; KartAI : LongInt;
                           Access, ObratId,Soba_old,Soba_new : LongInt; Prijava : Double; GostID,ImeGosta : string;
                           DatumOd,DatumDo : TDateTime;
                           M_H_OK,M_A_OK : boolean; M_A_UraDo : TDateTime;
                           StCard : String);



  procedure StornoMETRA_kartice;
  procedure CrnaListaMETRA_kartice(St_K, Obrat : integer);
  procedure CrnaListaMETRA_kartice_delete(St_K, Obrat : integer);

  procedure OdjavaKartice(Prijava : LongInt);
  procedure OdjavaSobe_Kartice(Obrat, Soba : LongInt);

  Procedure PisiOnity( ID : byte; KartAI : LongInt;
                       Access, Obrat_M, Soba_M : LongInt;
                       Prijava_M : Double;
                       GostID_M, ImeGosta_M : string;
                       DatumOd_M,DatumDo_M : TDateTime; St_Card : String);
  {Procedure PrecitajMetra;}
  function IzbiraPrijavePrekoGosta(var Prijava_id,Obrat_id : LongInt) : boolean;
  function IzbiraPredpripravePrekoGosta(Obr_id,R_id,D_id,S_id : LongInt;
                                        var K_ai : integer;
                                        var Gost_id : double;
                                        var ImeGosta : string;
                                        var Skupina_id,Prostor_id : LongInt;
                                        var Dat_pri,Dat_odh : TDateTime;
                                        var Rez,Dol : LongInt) : boolean;

  function VpisStoritveGostuOK(Prijava,Obrat,Vrsta,Storitev : LongInt;
                               CenaStor : Double;
                               Racun,Izvor : LongInt) : boolean;

  function VpisGostaKartPrijOK(Obrat,PrijavaKP : LongInt; Gost_id : double; Placnik,SobaKP,CenikAi : LongInt;
                               {Tip_K,}ImeGosta,ImeStor : string;
                               DatumOd,DatumDo : TDateTime; TipGost,Garancija : Integer;
                               var K1, K2 : boolean) : boolean;
  function VpisGostaIzPredpripraveKartPrijOK(K_ai,Obrat,Prijava : LongInt; Gost_id : double; Placnik,Soba,CenikAi : LongInt;
                                             {Tip_K,}ImeGosta,ImeStor : string;
                                             DatumOd,DatumDo : TDateTime; TipGost,Garancija : Integer) : boolean;
  function SpremeniGostaKartPrijOK(Obrat,Prijava : LongInt; Gost_id : double; Placnik,Soba_old,Soba_new,CenikAi : LongInt;
                                   {Tip_K,}ImeGosta,ImeStor : string;
                                   DatumOd,DatumDo : TDateTime; TipGost,Garancija : Integer;
                                   var K1, K2 : boolean) : boolean;
  function SpremeniGostaTipKartPrijOK(Prijava : LongInt; Tip_K : string) : boolean;

  procedure ProgramirajKartoMetra(Obrat, Prijava, Access_DS : LongInt; M_A_UraDo_DS : TDateTime);

  procedure ProgramirajDnevnoKartoMetra(Obrat, Prijava, Access : LongInt;
                                        DatumOd,DatumDo : TDateTime;
                                        M_H_OK,M_A_OK : boolean; M_A_UraDo : TDateTime);

  function BrisiGostaKartPrijOK(Prijava : LongInt) : boolean;



implementation

uses
  DataAutoincKP, {$IFDEF MERTA_LCC}
  lcc_tool_API, {$ENDIF}
  DataSQL, StrFunc, DataGosti, DataAIOsnovaSeqRCP, DataKronologija, Globals,
  UnitListeREC, Onity, lcc_enc_TLB, lcc_enc_test_d3_main, FormPotrdiBox,
  MetraTCPIP, UnitPrevod, fidKeyCard, Lock, SALTOConnector, FormKomunikacija,
  RecpGlob, uMetraClient, Service1, uServiceProvider;

{$R *.DFM}

procedure TdmKartPrij.Exec(const SQLStavek,DBName:string);
{ Query brez rezultata }
begin
  SQL.SQL.Text := SQLStavek;  { zapre in uprepare }
  SQL.ConnectionName := DBName;
  SQL.UpdateOptions.RequestLive := False;
  SQL.ExecSQL;
end;

procedure TdmKartPrij.Query(const SQLStavek,DBName:string);
{ Query z rezultatom }
begin
  SQL.SQL.Text := SQLStavek;  { zapre in uprepare }
  SQL.ConnectionName := DBName;
  SQL.UpdateOptions.RequestLive := False;
  SQL.Open;
end;

function TdmKartPrij.Prazno:Boolean;
{ Vrne true, ce je rezultat querya prazen }
begin
  Result := SQL.EOF and SQL.BOF;
end;



function NazivObrata(Sifra : LongInt) : string;
begin
  Result := '';
  try
    dmKartPrij.Query('select NAZIV from STR_MESTO where STR_MESTO_ID='+IntToStr(Sifra), 'DBRECEPC');
    if not dmKartPrij.Prazno then
      Result := dmKartPrij.SQL.FieldByName('NAZIV').AsString;
  except
  end;
end;

function NazivParterja(Sifra : LongInt) : string;
begin
  Result := '';
  try
    dmKartPrij.Query('select NAZIV from PARTNER where PARTNER_ID='+IntToStr(Sifra), 'dbRecepc');
    if not dmKartPrij.Prazno then
      Result := dmKartPrij.SQL.FieldByName('NAZIV').AsString;
  except
  end;
end;

function KartSistem(Soba : integer) : integer;
begin
  Result := 0;
  try
    dmKartPrij.Query('select SISTEM from PROSTOR where PROSTOR_ID='+IntToStr(Soba), 'dbRecepc');
    if not dmKartPrij.Prazno then
      Result := dmKartPrij.SQL.FieldByName('SISTEM').AsInteger;
  except
  end;
end;

procedure TdmKartPrij.sqlKartPrijCalcFields(DataSet: TDataSet);
begin
  sqlKartPrij['NazivObrata'] := NazivObrata(sqlKartPrijOBRAT_ID.AsInteger);
end;

procedure TdmKartPrij.sqlKartPrij_gostiCalcFields(DataSet: TDataSet);
begin
  sqlKartPrij_gosti['NazivObrata'] := NazivObrata(sqlKartPrij_gostiOBRAT_ID.AsInteger);
  if sqlKartPrij_gostiPLACNIK_ID.AsInteger <> 0 then
    sqlKartPrij_gosti['NazivPartnerja'] := NazivParterja(sqlKartPrij_gostiPLACNIK_ID.AsInteger);
end;

function TdmKartPrij.PodajAccessIzRez(Obrat,Soba, Rez,Dol : LongInt;
                                      var H_OK,A_OK : boolean;
                                      var Access : Integer;
                                      var A_UraDo : TDateTime) : boolean;
begin
  Result := true;
  H_OK := true;
  A_OK := true;
  Access := 0;
  A_UraDo := 0;

  if sqlPripravaKPREZERVACIJA_ID.AsInteger <> 0 then begin
    try
      dmKartPrij.Query('select STORITEV.M_HOTEL_OK, STORITEV.M_ACCESS_OK, '+
                              'CENIK.M_ACCESS as M_ACCESS_C, STORITEV.M_ACCESS, STORITEV.M_ACCESS_VELJA_DO '+
                       ' from REZERV_STORITVE, CENIK, STORITEV '+
                       'where REZERV_STORITVE.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE '+
                        ' and REZERV_STORITVE.STORITEV_ID = STORITEV.STORITEV_ID '+
                        ' and REZERV_STORITVE.CENIK_AI = CENIK.CENIK_AI '+
                        ' and REZERV_STORITVE.VRSTA_STORITVE = 3 '+
                        ' and REZERV_STORITVE.REZERVACIJA_ID = '+IntToStr(Rez) +
                        ' and REZERV_STORITVE.DOLOCILO_ID = '+IntToStr(Dol), 'dbRecepc');
      if not dmKartPrij.Prazno then begin
        H_OK := dmKartPrij.SQL.FieldByName('M_HOTEL_OK').AsInteger = 1;
        A_OK := dmKartPrij.SQL.FieldByName('M_ACCESS_OK').AsInteger = 1;
        if dmKartPrij.SQL.FieldByName('M_ACCESS_C').AsInteger <> 0 then
          Access := dmKartPrij.SQL.FieldByName('M_ACCESS_C').AsInteger
        else
          Access := dmKartPrij.SQL.FieldByName('M_ACCESS').AsInteger;
        A_UraDo := dmKartPrij.SQL.FieldByName('M_ACCESS_VELJA_DO').AsDateTime;
        Result := H_OK OR A_OK;
      end;
    except
    end;
  end;

  if A_OK AND (Access=0) then
    try
      if Recepcija_prm='BLED_GHT' then
        dmKartPrij.Query('select nvl(KAT_OBRAT.M_ACCESS,TIP_PROSTOR.M_ACCESS) as M_ACCESS '+
                           'from PROSTOR,TIP_PROSTOR, '+
                                '(select KATEGORIJA_ID, M_HOTEL, M_ACCESS from KATEGORIJA_OBRAT where KATEGORIJA_OBRAT.OBRAT_ID='+IntToStr(Obrat)+') KAT_OBRAT '+
                           'where TIP_PROSTOR.KATEGORIJA_ID = KAT_OBRAT.KATEGORIJA_ID(+) '+
                            ' and PROSTOR.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID '+
                            ' and PROSTOR.OBRAT_ID = '+IntToStr(Obrat)+
                            ' and PROSTOR.PROSTOR_ID = '+IntToStr(Soba) , 'DBRECEPC')
      else
        dmKartPrij.Query('select TIP_PROSTOR.M_ACCESS '+
                           'from PROSTOR,TIP_PROSTOR '+
                           'where PROSTOR.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID '+
                            ' and PROSTOR.OBRAT_ID = '+IntToStr(Obrat)+
                            ' and PROSTOR.PROSTOR_ID = '+IntToStr(Soba) , 'DBRECEPC');

      if (not dmKartPrij.SQL.Eof) AND
         (dmKartPrij.SQL.FieldByName('M_ACCESS').AsInteger<>0) then

        Access := dmKartPrij.SQL.FieldByName('M_ACCESS').AsInteger;

    except
    end;

end;

function TdmKartPrij.PodajAccessStoritve(Obrat,Soba, S_Ai,P_Id : LongInt;
                                         var H_OK,A_OK : boolean;
                                         var Access : Integer;
                                         var A_UraDo : TDateTime) : boolean;
begin
  Result := false;
  H_OK := false;
  A_OK := false;
  Access := 0;
  A_UraDo := 0;
  try
    dmKartPrij.Query('select STORITEV.M_HOTEL_OK, STORITEV.M_ACCESS_OK, '+
                            'CENIK.M_ACCESS as M_ACCESS_C, STORITEV.M_ACCESS, STORITEV.M_ACCESS_VELJA_DO '+
                     ' from CENIK, STORITEV '+
                     'where CENIK.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE '+
                      ' and CENIK.STORITEV_ID = STORITEV.STORITEV_ID '+
                      ' and CENIK.CENIK_AI = '+IntToStr(S_Ai), 'dbRecepc');

    if not dmKartPrij.Prazno then begin
      H_OK := dmKartPrij.SQL.FieldByName('M_HOTEL_OK').AsInteger = 1;
      A_OK := dmKartPrij.SQL.FieldByName('M_ACCESS_OK').AsInteger = 1;
      if dmKartPrij.SQL.FieldByName('M_ACCESS_C').AsInteger <> 0 then
        Access := dmKartPrij.SQL.FieldByName('M_ACCESS_C').AsInteger
      else
        Access := dmKartPrij.SQL.FieldByName('M_ACCESS').AsInteger;
      A_UraDo := dmKartPrij.SQL.FieldByName('M_ACCESS_VELJA_DO').AsDateTime;

      if ((not MetraXML_prm) OR PisiMetraOCX_XML_prm) AND (not Metra_MultiAccess_prm) then begin
        dmKartPrij.Query('select coalesce(CENIK.M_ACCESS,STORITEV.M_ACCESS) M_ACCESS, M_ACCESS_VELJA_DO '+
                         ' from PREMESTITEV, STORITEV, CENIK '+
                         'where PREMESTITEV.CENIK_AI = CENIK.CENIK_AI '+
                          ' and STORITEV.M_ACCESS_OK = 1 '+
                          ' and coalesce(CENIK.M_ACCESS,STORITEV.M_ACCESS,0) <> 0 '+
                          ' and PREMESTITEV.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE '+
                          ' and PREMESTITEV.STORITEV_ID = STORITEV.STORITEV_ID '+
                          ' and (PREMESTITEV.STATUS = ''A'' or PREMESTITEV.DAT_KON >= '+FormatSQLDate(Date)+') '+
                          ' and (PREMESTITEV.OBLIKA_STORITVE = 1 OR (PREMESTITEV.OBLIKA_STORITVE = 0 and PREMESTITEV.DAT_ZAC >= '+FormatSQLDate(Date)+')) '+
//                          ' and PREMESTITEV.OBLIKA_STORITVE = 1 '+
                          ' and PREMESTITEV.VRSTA_STORITVE > 4 '+
                          ' and PREMESTITEV.PRIJAVA_ID = '+IntToStr(P_Id)+
                        ' order by PREMESTITEV.PREMESTITEV_ID desc', 'dbRecepc');
        if not dmKartPrij.Prazno then begin
          A_OK := true;
          Access := dmKartPrij.SQL.FieldByName('M_ACCESS').AsInteger;
          A_UraDo := dmKartPrij.SQL.FieldByName('M_ACCESS_VELJA_DO').AsDateTime;
        end;
      end;

      Result := H_OK OR A_OK;
    end;
  except
  end;

  if A_OK AND (Access=0) then
    try
      if Recepcija_prm='BLED_GHT' then
        dmKartPrij.Query('select nvl(KAT_OBRAT.M_ACCESS,TIP_PROSTOR.M_ACCESS) as M_ACCESS '+
                           'from PROSTOR,TIP_PROSTOR, '+
                                '(select KATEGORIJA_ID, M_HOTEL, M_ACCESS from KATEGORIJA_OBRAT where KATEGORIJA_OBRAT.OBRAT_ID='+IntToStr(Obrat)+') KAT_OBRAT '+
                           'where TIP_PROSTOR.KATEGORIJA_ID = KAT_OBRAT.KATEGORIJA_ID(+) '+
                            ' and PROSTOR.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID '+
                            ' and PROSTOR.OBRAT_ID = '+IntToStr(Obrat)+
                            ' and PROSTOR.PROSTOR_ID = '+IntToStr(Soba) , 'DBRECEPC')
      else
        dmKartPrij.Query('select TIP_PROSTOR.M_ACCESS '+
                           'from PROSTOR,TIP_PROSTOR '+
                           'where PROSTOR.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID '+
                            ' and PROSTOR.OBRAT_ID = '+IntToStr(Obrat)+
                            ' and PROSTOR.PROSTOR_ID = '+IntToStr(Soba) , 'DBRECEPC');

      if (not dmKartPrij.SQL.Eof) AND
         (dmKartPrij.SQL.FieldByName('M_ACCESS').AsInteger<>0) then

        Access := dmKartPrij.SQL.FieldByName('M_ACCESS').AsInteger;

    except
    end;
end;


{-----------------------------------------------------------------}

procedure TdmKartPrij.sqlPripravaKPCalcFields(DataSet: TDataSet);
begin
  sqlPripravaKP['NazivObrata'] := NazivObrata(sqlPripravaKPOBRAT_ID.AsInteger);
  if sqlPripravaKPPLACNIK_ID.AsInteger <> 0 then
    sqlPripravaKP['NazivPartnerja'] := NazivParterja(sqlPripravaKPPLACNIK_ID.AsInteger);

  case StatusSobe(sqlPripravaKPOBRAT_ID.AsInteger,0,sqlPripravaKPPROSTOR_ID.AsInteger) of
    0 : sqlPripravaKPStatusSobe.AsString := Prosta_Stat_str;
    1 : sqlPripravaKPStatusSobe.AsString := Zased_Stat_str;
    2 : sqlPripravaKPStatusSobe.AsString := Neocis_Stat_str;
    3 : sqlPripravaKPStatusSobe.AsString := Neupor_Stat_str;
    else sqlPripravaKPStatusSobe.AsString := '---';
  end;
end;

procedure TdmKartPrij.sqlPripravaKPNewRecord(DataSet: TDataSet);
begin
  sqlPripravaKP['KART_AI'] := dmAIKartPrij.NovaSifra('KART_AI');
  {sqlPripravaKP['ST_KARTICE'] := sqlPripravaKPKART_AI.AsString;}
  sqlPripravaKP['TIP_KART'] := 'P';
  sqlPripravaKP['OBRAT_ID'] := Globals.TekociObrat;
  sqlPripravaKP['DAT_PRI'] := Date;
  sqlPripravaKP['DAT_ODH'] := Date+1;
end;

function PostaviZaporedni(P_id,S_id,O_id : LongInt; D1 : TDateTime) : Integer;
var
  I : integer;
begin
  Result := 0;

  if PisiVCVision_prm then begin
    I := 1;


    dmKartPrij.Query('select PRIJAVA_ID,IMEGOSTA,DAT_PRI,DAT_ODH,ZAC_SALDO from KARTPRIJ' +
                     ' where PROSTOR_ID='+IntToStr(S_id)+
                       ' and OBRAT_ID='+IntToStr(O_id)+
  //                       ' and PRIJAVA_ID<>'+FloatToStr(P_id)+
                       ' and DAT_ODH > ' + FormatSQLDate(D1)+
                       ' and (TIP_KART='+#39'R'+#39+' OR TIP_KART='+#39'S'+#39+' OR TIP_KART='+#39'Q'+#39+' OR TIP_KART='+#39'P'+#39+' OR TIP_KART='+#39'O'+#39+' OR TIP_KART='+#39'Y'+#39+')'+
                       ' order by ZAC_SALDO,KART_AI', 'DBRECEPC');

    while (not dmKartPrij.SQL.Eof) do begin

      if (dmKartPrij.SQL.FieldByName('ZAC_SALDO').AsInteger=I) then begin
        Inc(I);
        dmKartPrij.SQL.Next;
      end
      else
        Break;
    end;

    Result := I;
  end;
end;

procedure TdmKartPrij.sqlPripravaKPBeforePost(DataSet: TDataSet);
var
  Gost_id : double;
  DomTuj,PriimekInIme,Priimek,Ime,Titula:string;
begin
  JeInsert := sqlPripravaKP.State = dsInsert;

  if ObvezenGost_prm AND (sqlPripravaKPPRIJAVA_ID.Value=0) then begin
    PriimekInIme := Trim(sqlPripravaKPIMEGOSTA.AsString);
    dmGosti.RazbijPiimekImeGosta(PriimekInIme, Priimek,Ime);

    Gost_id := dmAIOsnovaSeqRCP.NovaSifra('GOST_ID');

    dmKartPrij.sqlPripravaKP['PRIJAVA_ID'] := Gost_id;
    dmKartPrij.sqlPripravaKP['ST_KARTICE'] := FloatToStr(Gost_id);

    if (DrzavaId=DrzavaDomaci_prm) OR
       ((not Prevedi_prm) AND (not PrevediAll_prm) AND (DrzavaId=705)) then
      DomTuj := 'D'
    else
      DomTuj := 'T';

    Titula := TilulaIzDrzave(DrzavaId,TekociSpol);

    DmSql.exec('INSERT INTO GOST (GOST_ID,TIP_GOST,STALNOST,NAZIV,PRIIMEK,IME,SPOL,DRZAVA_ID,SPOROCILA,DAT_ROJSTVA,KRAJ_ROJSTVA,TITULA)'+
               ' VALUES ('+FloatToStr(Gost_id)+','+#39+DomTuj+#39+','+#39+'1'+#39+','+
                         #39+PriimekInIme+#39+','+#39+Priimek+#39+','+#39+Ime+#39+','+#39+TekociSpol+#39+','+
                         IntToStr(DrzavaId)+','+#39+'N'+#39+','+FormatSQLDate(DatRojen)+','+#39+''+#39+','+#39+Titula+#39+')','DBRECEPC');
    dmKronologija.VpisiKronologijo(Globals.TekociObrat,TekocaOseba,now,'HITRI VPIS GOSTA    -G:'+FloatToStr(TekociGost)+' -'+PriimekInIme);
  end
  else if (not ObvezenGost_prm) AND (sqlPripravaKPPRIJAVA_ID.Value=0) then begin
    dmKartPrij.sqlPripravaKP['PRIJAVA_ID'] := dmKartPrij.sqlPripravaKP['KART_AI'];
  end;

  if PisiVCVision_prm then
    sqlPripravaKP['ZAC_SALDO'] := PostaviZaporedni(sqlPripravaKPPRIJAVA_ID.AsInteger,
                                                   sqlPripravaKPPROSTOR_ID.AsInteger,
                                                   sqlPripravaKPOBRAT_ID.AsInteger,
                                                   sqlPripravaKPDAT_PRI.AsDateTime);

  if not ObvezenGost_prm then
    dmKartPrij.sqlPripravaKP['ST_KARTICE'] := dmKartPrij.sqlPripravaKPKART_AI.AsString;
end;

procedure TdmKartPrij.sqlPripravaKPAfterPost(DataSet: TDataSet);
var
  Tekst : string;
  M_Access : Integer;
  M_H_OK,M_A_OK, Invalid,Bazen, OK, OK1,OK2,OK3,OK4 : boolean;
  M_A_UraDo : TDateTime;
  ObdelajSistem_0_1 : integer;
begin
  OK := true;
  Bazen := true;


  OK1 := false;
  OK2 := false;
  OK3 := false;
  OK4 := false;

  if KartDvojniSistem_prm then
    ObdelajSistem_0_1 := KartSistem(sqlPripravaKPPROSTOR_ID.AsInteger)
  else
    ObdelajSistem_0_1 := -1;


  if PisiVingCard_prm {OR PisiOrbitaLock_prm} then begin
    if Prevedi_prm then
      Tekst := PrevedenTekst('Želite napraviti karticu (kljuè sobe)')+#13#13+
                   PrevedenTekst('  Gost    : ')+sqlPripravaKPIMEGOSTA.AsString+#13+
                   PrevedenTekst('  Soba    : ')+IntToStr(sqlPripravaKPPROSTOR_ID.AsInteger)+#13
    else
      Tekst := PrevedenTekst('Potrditev programiranja kartice (kljuè sobe)?')+#13#13+
                   PrevedenTekst('  Gost    : ')+sqlPripravaKPIMEGOSTA.AsString+#13+
                   PrevedenTekst('  Soba    : ')+IntToStr(sqlPripravaKPPROSTOR_ID.AsInteger)+#13;

    if MessageDlg(Tekst,mtConfirmation,[mbYes,mbNo],0)=mrYes then begin
      if PisiOrbitaLock_prm then
        ObdelajOrbitaLock(0, sqlPripravaKPKART_AI.AsInteger, 0{M_Access},
                         sqlPripravaKPOBRAT_ID.AsInteger,
                         sqlPripravaKPPROSTOR_ID.AsInteger, 0,
                         sqlPripravaKPPRIJAVA_ID.AsInteger,
                         sqlPripravaKPIMEGOSTA.AsString,
                         sqlPripravaKPDAT_PRI.AsDateTime,
                         sqlPripravaKPDAT_ODH.AsDateTime)
      else
        ObdelajVingCard(0, 1{2},false, sqlPripravaKPPROSTOR_ID.AsInteger,0,
                                    sqlPripravaKPPRIJAVA_ID.AsInteger,
                                    sqlPripravaKPIMEGOSTA.AsString,
                                    sqlPripravaKPDAT_PRI.AsDateTime,
                                    sqlPripravaKPDAT_ODH.AsDateTime,
                                    sqlPripravaKPST_KARTICE.AsInteger);
      OK1 := true;
    end;
  end;




  if (PisiVCVision_prm OR PisiSALTO_prm OR PisiRFID_prm OR PisiInhova_prm OR PisiDataPan_prm OR PisiProTrade_prm OR PisiKonica_prm OR PisiOnity_prm OR PisiOrbitaLock_prm) AND
     ((ObdelajSistem_0_1=-1) OR (ObdelajSistem_0_1=1)) then begin

    if PisiOnity_prm then begin
      if Prevedi_prm then
        Tekst := PrevedenTekst('Želite napraviti karticu Onity (kljuè sobe)')+#13#13+
                     PrevedenTekst('  Gost    : ')+sqlPripravaKPIMEGOSTA.AsString+#13+
                     PrevedenTekst('  Soba    : ')+IntToStr(sqlPripravaKPPROSTOR_ID.AsInteger)+#13
      else
        Tekst := PrevedenTekst('Potrditev programiranja kartice Onity (kljuè sobe)?')+#13#13+
                     PrevedenTekst('  Gost    : ')+sqlPripravaKPIMEGOSTA.AsString+#13+
                     PrevedenTekst('  Soba    : ')+IntToStr(sqlPripravaKPPROSTOR_ID.AsInteger)+#13;
    end
    else begin
      if Prevedi_prm then
        Tekst := PrevedenTekst('Želite napraviti karticu (kljuè sobe)')+#13#13+
                     PrevedenTekst('  Gost    : ')+sqlPripravaKPIMEGOSTA.AsString+#13+
                     PrevedenTekst('  Soba    : ')+IntToStr(sqlPripravaKPPROSTOR_ID.AsInteger)+#13
      else
        Tekst := PrevedenTekst('Potrditev programiranja kartice (kljuè sobe)?')+#13#13+
                     PrevedenTekst('  Gost    : ')+sqlPripravaKPIMEGOSTA.AsString+#13+
                     PrevedenTekst('  Soba    : ')+IntToStr(sqlPripravaKPPROSTOR_ID.AsInteger)+#13;
    end;


    if PisiMetra_prm OR PisiVCV_Metra_prm OR PisiSALTO_prm then
      OK := frmPotrdiBox.PotrdiIzbiro(2,Tekst, Invalid, Bazen)
    else
      OK := MessageDlg(Tekst,mtConfirmation,[mbYes,mbNo],0)=mrYes;
    if OK then begin
      if PisiVCVision_prm then
        OK := ObdelajVCVision(0, sqlPripravaKPKART_AI.AsInteger,
                             sqlPripravaKPOBRAT_ID.AsInteger,
                             sqlPripravaKPPROSTOR_ID.AsInteger, 0,
                             sqlPripravaKPPRIJAVA_ID.AsInteger,
                             sqlPripravaKPIMEGOSTA.AsString,
                             sqlPripravaKPDAT_PRI.AsDateTime,
                             sqlPripravaKPDAT_ODH.AsDateTime,
                             sqlPripravaKPST_KARTICE.AsString)
      else if PisiSALTO_prm  then begin
        OK := ObdelajSALTO(0, sqlPripravaKPKART_AI.AsInteger,
                           sqlPripravaKPOBRAT_ID.AsInteger,
                           sqlPripravaKPPROSTOR_ID.AsInteger, 0,
                           sqlPripravaKPPRIJAVA_ID.AsInteger,
                           sqlPripravaKPIMEGOSTA.AsString,
                           sqlPripravaKPDAT_PRI.AsDateTime,
                           sqlPripravaKPDAT_ODH.AsDateTime,
                           sqlPripravaKPST_KARTICE.AsString);

      end
      else if PisiRFID_prm then begin
        OK := ObdelajRFID(0, sqlPripravaKPKART_AI.AsInteger,
                           sqlPripravaKPOBRAT_ID.AsInteger,
                           sqlPripravaKPPROSTOR_ID.AsInteger, 0,
                           sqlPripravaKPPRIJAVA_ID.AsInteger,
                           sqlPripravaKPIMEGOSTA.AsString,
                           sqlPripravaKPDAT_PRI.AsDateTime,
                           sqlPripravaKPDAT_ODH.AsDateTime,
                           sqlPripravaKPST_KARTICE.AsString);
      end
      else if PisiDataPan_prm then begin
        ObdelajDATAPAN(0, sqlPripravaKPKART_AI.AsInteger,
                           sqlPripravaKPOBRAT_ID.AsInteger,
                           sqlPripravaKPPROSTOR_ID.AsInteger, 0,
                           sqlPripravaKPPRIJAVA_ID.Value,
                           sqlPripravaKPPRIJAVA_ID.AsString,
                           sqlPripravaKPIMEGOSTA.AsString,
                           sqlPripravaKPDAT_PRI.AsDateTime,
                           sqlPripravaKPDAT_ODH.AsDateTime,
                           sqlPripravaKPST_KARTICE.AsString);
        ObdelajSistem_0_1 := 2;
      end
      else if PisiProTrade_prm then
        OK := ObdelajProTrade(0, sqlPripravaKPKART_AI.AsInteger,
                             sqlPripravaKPOBRAT_ID.AsInteger,
                             sqlPripravaKPPROSTOR_ID.AsInteger, 0,
                             sqlPripravaKPPRIJAVA_ID.AsInteger,
                             sqlPripravaKPIMEGOSTA.AsString,
                             sqlPripravaKPDAT_PRI.AsDateTime,
                             sqlPripravaKPDAT_ODH.AsDateTime,
                             sqlPripravaKPST_KARTICE.AsString)
      else if PisiKonica_prm then
        ObdelajKonica(0, sqlPripravaKPKART_AI.AsInteger, 0{M_Access},
                         sqlPripravaKPOBRAT_ID.AsInteger,
                         sqlPripravaKPPROSTOR_ID.AsInteger, 0,
                         sqlPripravaKPPRIJAVA_ID.AsInteger,
                         sqlPripravaKPIMEGOSTA.AsString,
                         sqlPripravaKPDAT_PRI.AsDateTime,
                         sqlPripravaKPDAT_ODH.AsDateTime)
      else if PisiOnity_prm then
        PisiOnity(0, sqlPripravaKPKART_AI.AsInteger, 0,
                     sqlPripravaKPOBRAT_ID.AsInteger,
                     sqlPripravaKPPROSTOR_ID.AsInteger,
                     sqlPripravaKPPRIJAVA_ID.Value,
                     sqlPripravaKPST_KARTICE.AsString,
                     sqlPripravaKPIMEGOSTA.AsString,
                     sqlPripravaKPDAT_PRI.AsDateTime,
                     sqlPripravaKPDAT_ODH.AsDateTime,
                     sqlPripravaKPST_KARTICE.AsString)
      else if PisiOrbitaLock_prm then
        ObdelajOrbitaLock(0, sqlPripravaKPKART_AI.AsInteger, 0{M_Access},
                         sqlPripravaKPOBRAT_ID.AsInteger,
                         sqlPripravaKPPROSTOR_ID.AsInteger, 0,
                         sqlPripravaKPPRIJAVA_ID.AsInteger,
                         sqlPripravaKPIMEGOSTA.AsString,
                         sqlPripravaKPDAT_PRI.AsDateTime,
                         sqlPripravaKPDAT_ODH.AsDateTime)

      else
        ObdelajInhova(0, sqlPripravaKPKART_AI.AsInteger,
                           sqlPripravaKPOBRAT_ID.AsInteger,
                           sqlPripravaKPPROSTOR_ID.AsInteger, 0,
                           sqlPripravaKPPRIJAVA_ID.AsInteger,
                           sqlPripravaKPIMEGOSTA.AsString,
                           sqlPripravaKPDAT_PRI.AsDateTime,
                           sqlPripravaKPDAT_ODH.AsDateTime,
                           sqlPripravaKPST_KARTICE.AsString);

      if OK AND PisiVCV_Metra_prm AND Bazen then
        PrenosStKart_metra(sqlPripravaKPKART_AI.AsInteger,
                           sqlPripravaKPOBRAT_ID.AsInteger,
                           sqlPripravaKPPROSTOR_ID.AsInteger,
                           sqlPripravaKPPRIJAVA_ID.AsInteger,
                           sqlPripravaKPIMEGOSTA.AsString,
                           '',
                           sqlPripravaKPDAT_PRI.AsDateTime,
                           sqlPripravaKPDAT_ODH.AsDateTime,
                           0{ACCESS_prm},Invalid, 0, true);

      OK2 := OK;
    end;
  end;

  if PisiMetra_prm AND PisiMetraOCX_XML_prm AND MetraXML_prm then begin
    Tekst := PrevedenTekst('Potrditev programiranja kartice (kljuè sobe)?')+#13#13+
                 PrevedenTekst('  Gost    : ')+sqlPripravaKPIMEGOSTA.AsString+#13+
                 PrevedenTekst('  Soba    : ')+IntToStr(sqlPripravaKPPROSTOR_ID.AsInteger)+#13;
    OK := frmPotrdiBox.PotrdiIzbiro(1,Tekst, Invalid,Bazen);
    if OK then begin
      M_H_OK := true;
      M_A_OK := true;
      M_A_UraDo := 0;

      if not PodajAccessIzRez(sqlPripravaKPOBRAT_ID.AsInteger, sqlPripravaKPPROSTOR_ID.AsInteger,
                              sqlPripravaKPREZERVACIJA_ID.AsInteger,sqlPripravaKPDOLOCILO_ID.AsInteger,
                              M_H_OK,M_A_OK, M_Access, M_A_UraDo) then begin
        MessageDlg(PrevedenTekst('Za izbrano rezervacijo ni dovoljeno programiranje kartce!') , mtError , [ mbOK ] , 0 );
        Exit;
      end;

      if M_Access = 0 then
        M_Access := ACCESS_prm;
      PisiMETRA_OCX(0, sqlPripravaKPKART_AI.AsInteger,  {'ROS',false,} M_Access,
                               sqlPripravaKPOBRAT_ID.AsInteger,
                               sqlPripravaKPPROSTOR_ID.AsInteger,
                               sqlPripravaKPPRIJAVA_ID.Value,
                               sqlPripravaKPST_KARTICE.AsString,
                               sqlPripravaKPIMEGOSTA.AsString,
                               sqlPripravaKPDAT_PRI.AsDateTime,
                               sqlPripravaKPDAT_ODH.AsDateTime,
                               M_H_OK,M_A_OK, M_A_UraDo, Invalid, 1);
      OK3 := OK;
    end;

    Tekst := PrevedenTekst('Potrditev programiranja kartice - zapestnica?')+#13#13+
                 PrevedenTekst('  Gost    : ')+sqlPripravaKPIMEGOSTA.AsString+#13+
                 PrevedenTekst('  Soba    : ')+IntToStr(sqlPripravaKPPROSTOR_ID.AsInteger)+#13;
    OK := frmPotrdiBox.PotrdiIzbiro(1,Tekst, Invalid, Bazen);
    if OK then begin
      M_H_OK := true;
      M_A_OK := true;
      M_A_UraDo := 0;

      if not PodajAccessIzRez(sqlPripravaKPOBRAT_ID.AsInteger, sqlPripravaKPPROSTOR_ID.AsInteger,
                              sqlPripravaKPREZERVACIJA_ID.AsInteger,sqlPripravaKPDOLOCILO_ID.AsInteger,
                              M_H_OK,M_A_OK, M_Access, M_A_UraDo) then begin
        MessageDlg(PrevedenTekst('Za izbrano rezervacijo ni dovoljeno programiranje kartce!') , mtError , [ mbOK ] , 0 );
        Exit;
      end;

      if M_Access = 0 then
        M_Access := ACCESS_prm;
      PisiMETRA_OCX(0, sqlPripravaKPKART_AI.AsInteger,  {'ROS',false,} M_Access,
                               sqlPripravaKPOBRAT_ID.AsInteger,
                               sqlPripravaKPPROSTOR_ID.AsInteger,
                               sqlPripravaKPPRIJAVA_ID.Value,
                               sqlPripravaKPST_KARTICE.AsString,
                               sqlPripravaKPIMEGOSTA.AsString,
                               sqlPripravaKPDAT_PRI.AsDateTime,
                               sqlPripravaKPDAT_ODH.AsDateTime,
                               M_H_OK,M_A_OK, M_A_UraDo, Invalid, 2);
      OK4 := OK;
    end;
  end

  else if (PisiMetra_prm OR PisiGantner_prm {OR PisiOnity_prm}) AND ((ObdelajSistem_0_1=-1) OR (ObdelajSistem_0_1=0) OR (ObdelajSistem_0_1=2)) then begin
    if PisiVCV_Metra_prm then begin
      if Prevedi_prm then
        Tekst := PrevedenTekst('Želite napraviti karticu')+#13#13+
                     PrevedenTekst('  Gost    : ')+sqlPripravaKPIMEGOSTA.AsString+#13+
                     PrevedenTekst('  Soba    : ')+IntToStr(sqlPripravaKPPROSTOR_ID.AsInteger)+#13
      else
        Tekst := PrevedenTekst('Potrditev programiranja kartice - zapestnica?')+#13#13+
                     PrevedenTekst('  Gost    : ')+sqlPripravaKPIMEGOSTA.AsString+#13+
                     PrevedenTekst('  Soba    : ')+IntToStr(sqlPripravaKPPROSTOR_ID.AsInteger)+#13;
    end
    else if PisiGantner_prm then begin
      if Prevedi_prm then
        Tekst := PrevedenTekst('Potrditev programiranja kartice - zapestnica?')+#13#13+
                     PrevedenTekst('  Gost    : ')+sqlPripravaKPIMEGOSTA.AsString+#13+
                     PrevedenTekst('  Soba    : ')+IntToStr(sqlPripravaKPPROSTOR_ID.AsInteger)+#13
      else
        Tekst := PrevedenTekst('Potrditev programiranja kartice - zapestnica?')+#13#13+
                     PrevedenTekst('  Gost    : ')+sqlPripravaKPIMEGOSTA.AsString+#13+
                     PrevedenTekst('  Soba    : ')+IntToStr(sqlPripravaKPPROSTOR_ID.AsInteger)+#13;
    end
    else begin
      if MetraXML_prm then
        Tekst := PrevedenTekst('Potrditev programiranja kartice - zapestnica?')+#13#13+
                     PrevedenTekst('  Gost    : ')+sqlPripravaKPIMEGOSTA.AsString+#13+
                     PrevedenTekst('  Soba    : ')+IntToStr(sqlPripravaKPPROSTOR_ID.AsInteger)+#13
      else if Prevedi_prm then
        Tekst := PrevedenTekst('Želite napraviti karticu (kljuè sobe)')+#13#13+
                     PrevedenTekst('  Gost    : ')+sqlPripravaKPIMEGOSTA.AsString+#13+
                     PrevedenTekst('  Soba    : ')+IntToStr(sqlPripravaKPPROSTOR_ID.AsInteger)+#13
      else
        Tekst := PrevedenTekst('Potrditev programiranja kartice (kljuè sobe)?')+#13#13+
                     PrevedenTekst('  Gost    : ')+sqlPripravaKPIMEGOSTA.AsString+#13+
                     PrevedenTekst('  Soba    : ')+IntToStr(sqlPripravaKPPROSTOR_ID.AsInteger)+#13;
    end;

    if PisiGantner_prm {or PisiOnity_prm} then
      OK := MessageDlg(PrevedenTekst(Tekst),mtConfirmation,[mbYes,mbNo],0)=mrYes
    else
      OK := frmPotrdiBox.PotrdiIzbiro(1,Tekst, Invalid,Bazen);
    if OK then begin
      M_H_OK := true;
      M_A_OK := true;
      M_A_UraDo := 0;

      {if sqlPripravaKPREZERVACIJA_ID.AsInteger <> 0 then begin}
        if not PodajAccessIzRez(sqlPripravaKPOBRAT_ID.AsInteger, sqlPripravaKPPROSTOR_ID.AsInteger,
                                sqlPripravaKPREZERVACIJA_ID.AsInteger,sqlPripravaKPDOLOCILO_ID.AsInteger,
                                M_H_OK,M_A_OK, M_Access, M_A_UraDo) then begin
          MessageDlg(PrevedenTekst('Za izbrano rezervacijo ni dovoljeno programiranje kartce!') , mtError , [ mbOK ] , 0 );
          Exit;
        end;

        if M_Access = 0 then
          M_Access := ACCESS_prm;
      {end
      else
        M_Access := ACCESS_prm;}

      if PisiGantner_prm then
        ObdelajGANTNER(3, sqlPripravaKPKART_AI.AsInteger, M_Access,
                          sqlPripravaKPOBRAT_ID.AsInteger, sqlPripravaKPPROSTOR_ID.AsInteger, 0,
                          sqlPripravaKPPRIJAVA_ID.Value,
                          sqlPripravaKPST_KARTICE.AsString,
                          sqlPripravaKPIMEGOSTA.AsString,
                          sqlPripravaKPDAT_PRI.AsDateTime,
                          sqlPripravaKPDAT_ODH.AsDateTime,
                          M_H_OK,M_A_OK, M_A_UraDo, '')
// Igor 25.11.2013 >>
      {else if PisiOnity_prm then
        PisiOnity(0, sqlPripravaKPKART_AI.AsInteger, M_Access,
                     sqlPripravaKPOBRAT_ID.AsInteger,
                     sqlPripravaKPPROSTOR_ID.AsInteger,
                     sqlPripravaKPPRIJAVA_ID.Value,
                     sqlPripravaKPST_KARTICE.AsString,
                     sqlPripravaKPIMEGOSTA.AsString,
                     sqlPripravaKPDAT_PRI.AsDateTime,
                     sqlPripravaKPDAT_ODH.AsDateTime,
                     sqlPripravaKPST_KARTICE.AsString)}
// Igor 25.11.2013 <<
      else if Metra_ocx_prm then
        PisiMETRA_OCX(0, sqlPripravaKPKART_AI.AsInteger,  {'ROS',false,} M_Access,
                                 sqlPripravaKPOBRAT_ID.AsInteger,
                                 sqlPripravaKPPROSTOR_ID.AsInteger,
                                 sqlPripravaKPPRIJAVA_ID.Value,
                                 sqlPripravaKPST_KARTICE.AsString,
                                 sqlPripravaKPIMEGOSTA.AsString,
                                 sqlPripravaKPDAT_PRI.AsDateTime,
                                 sqlPripravaKPDAT_ODH.AsDateTime,
                                 M_H_OK,M_A_OK, M_A_UraDo, Invalid, 0)
      else
        PisiMETRA(0, sqlPripravaKPKART_AI.AsInteger,   {'ROS',false,} M_Access,
                                 sqlPripravaKPOBRAT_ID.AsInteger,
                                 sqlPripravaKPPROSTOR_ID.AsInteger,
                                 sqlPripravaKPPRIJAVA_ID.Value,
                                 sqlPripravaKPST_KARTICE.AsString,
                                 sqlPripravaKPIMEGOSTA.AsString,
                                 sqlPripravaKPDAT_PRI.AsDateTime,
                                 sqlPripravaKPDAT_ODH.AsDateTime);
      OK3 := OK;
    end;
  end;

  if JeInsert AND (not OK1) AND (not OK2) AND (not OK3) AND (not OK4) then
    sqlPripravaKP.Delete;


end;

procedure TdmKartPrij.sqlPripravaKPBeforeDelete(DataSet: TDataSet);
begin
// brisanje predpripave
  if PisiDataPan_prm then begin

    if (not KartDvojniSistem_prm) OR (KartSistem(sqlPripravaKPPROSTOR_ID.AsInteger)=1) then
      ObdelajDATAPAN(5, sqlPripravaKPKART_AI.AsInteger,
                        sqlPripravaKPOBRAT_ID.AsInteger,
                        sqlPripravaKPPROSTOR_ID.AsInteger, 0,
                        sqlPripravaKPPRIJAVA_ID.Value,
                        sqlPripravaKPPRIJAVA_ID.AsString,
                        sqlPripravaKPIMEGOSTA.AsString,
                        sqlPripravaKPDAT_PRI.AsDateTime,
                        sqlPripravaKPDAT_ODH.AsDateTime,
                        sqlPripravaKPSTEV_KARTICE.AsString);

  end

  else if PisiProTrade_prm then begin
    ObdelajProTrade(4, sqlPripravaKPKART_AI.AsInteger,
                       sqlPripravaKPOBRAT_ID.AsInteger,
                       sqlPripravaKPPROSTOR_ID.AsInteger, 0,
                       sqlPripravaKPPRIJAVA_ID.AsInteger,
                       sqlPripravaKPIMEGOSTA.AsString,
                       sqlPripravaKPDAT_PRI.AsDateTime,
                       sqlPripravaKPDAT_ODH.AsDateTime,
                       sqlPripravaKPST_KARTICE.AsString);
  end

  else if PisiOnity_prm AND (not OnityStornoSoba_prm) then begin
    PisiOnity(4, sqlPripravaKPKART_AI.AsInteger, 0,
                 sqlPripravaKPOBRAT_ID.AsInteger,
                 sqlPripravaKPPROSTOR_ID.AsInteger,
                 sqlPripravaKPPRIJAVA_ID.AsInteger, '',
                 sqlPripravaKPIMEGOSTA.AsString,
                 sqlPripravaKPDAT_PRI.AsDateTime,
                 sqlPripravaKPDAT_ODH.AsDateTime,
                 sqlPripravaKPST_KARTICE.AsString);
  end

  else if PisiMetra_prm AND StornoMetraKart_prm  then begin
    try
      if sqlPripravaKPKART_AI.AsInteger <> StrToInt(sqlPripravaKPST_KARTICE.AsString) then
        CrnaListaMETRA_kartice(StrToInt(sqlPripravaKPST_KARTICE.AsString),sqlPripravaKPOBRAT_ID.AsInteger);
    except
    end;
  end;

end;



{-----------------------------------------------------------------}

function IzbiraPrijavePrekoGosta(var Prijava_id,Obrat_id : LongInt) : boolean;
begin
  Result := false;
  Prijava_id := 0;
  Obrat_id := 0;

  with dmKartPrij do begin
    sqlKartPrij_gosti.Close;
    sqlKartPrij_gosti.SQL.Text := 'select * from KARTPRIJ '+
                                  ' where TIP_KART=:TipK '+
                                  ' order by PROSTOR_ID,IMEGOSTA';
    sqlKartPrij_gosti.paramByName('TipK').AsString:='R';
    sqlKartPrij_gosti.Open;

    if ListaGostovKartPrij.Execute AND (sqlKartPrij_gostiPRIJAVA_ID.AsInteger<>0) then begin
      Result := true;
      Prijava_id := sqlKartPrij_gostiPRIJAVA_ID.AsInteger;
      Obrat_id := sqlKartPrij_gostiOBRAT_ID.AsInteger;
    end;
    sqlKartPrij_gosti.Close;
  end;
end;

function IzbiraPredpripravePrekoGosta(Obr_id,R_id,D_id,S_id : LongInt;
                                      var K_ai : LongInt;
                                      var Gost_id : double;
                                      var ImeGosta : string;
                                      var Skupina_id,Prostor_id : LongInt;
                                      var Dat_pri,Dat_odh : TDateTime;
                                      var Rez,Dol : LongInt) : boolean;
begin
  Result := false;
  K_ai := 0;
  Gost_id := 0;
  ImeGosta := '';
  Skupina_id := 0;
  Prostor_id := 0;
  Dat_pri := 0;
  Dat_odh := 0;

  with dmKartPrij do begin
    sqlKartPrij_gosti.Close;
    if (R_id<>0) AND (S_id>0) then
      sqlKartPrij_gosti.SQL.Text := 'select * from KARTPRIJ '+
                                    ' where TIP_KART=:TipK '+
                                      ' and OBRAT_ID='+IntToStr(Obr_id)+
                                      ' and REZERVACIJA_ID = '+IntToStr(R_id)+
                                      ' and DOLOCILO_ID = '+IntToStr(D_id)+
                                      ' and PROSTOR_ID = '+IntToStr(S_id)+
                                    ' order by PROSTOR_ID,IMEGOSTA'
    else if R_id<>0 then
      sqlKartPrij_gosti.SQL.Text := 'select * from KARTPRIJ '+
                                    ' where TIP_KART=:TipK '+
                                      ' and OBRAT_ID='+IntToStr(Obr_id)+
                                      ' and REZERVACIJA_ID = '+IntToStr(R_id)+
                                      ' and DOLOCILO_ID = '+IntToStr(D_id)+
                                    ' order by PROSTOR_ID,IMEGOSTA'
    else
      sqlKartPrij_gosti.SQL.Text := 'select * from KARTPRIJ '+
                                    ' where TIP_KART=:TipK '+
                                      ' and OBRAT_ID='+IntToStr(Obr_id)+
                                    ' order by PROSTOR_ID,IMEGOSTA';

    sqlKartPrij_gosti.paramByName('TipK').AsString:='P';
    sqlKartPrij_gosti.Open;

    if ListaGostovKartPrij.Execute AND (sqlKartPrij_gostiKART_AI.AsInteger<>0) then begin
      Result := true;
      K_ai := sqlKartPrij_gostiKART_AI.AsInteger;
      Gost_id := sqlKartPrij_gostiPRIJAVA_ID.Value;  {!! sqlKartPrij_gostiST_KARTICE.AsInteger !!}
      ImeGosta := sqlKartPrij_gostiIMEGOSTA.AsString;
      Skupina_id := sqlKartPrij_gostiPLACNIK_ID.AsInteger;
      Prostor_id := sqlKartPrij_gostiPROSTOR_ID.AsInteger;
      Dat_pri := sqlKartPrij_gostiDAT_PRI.AsDateTime;
      Dat_odh := sqlKartPrij_gostiDAT_ODH.AsDateTime;
      Rez := sqlKartPrij_gostiREZERVACIJA_ID.AsInteger;
      Dol := sqlKartPrij_gostiDOLOCILO_ID.AsInteger;
    end;
    sqlKartPrij_gosti.Close;
  end;
end;

{-----------------------------------------------------------------}

function VpisStoritveGostuOK(Prijava,Obrat,Vrsta,Storitev : LongInt;
                             CenaStor : Double;
                             Racun,Izvor : LongInt) : boolean;
var
  Pozicija,ObracStor : LongInt;
  Sedaj : TDateTime;
  CenaStor_str : string;

  function NovaPozicija  : Integer;
  begin
    Result := 1;
    dmKartPrij.Query('select Max(PREMESTITEV_ID) as POZICIJA from PREMESTITEV'+
                ' where PRIJAVA_ID='+IntToStr(Prijava), 'DBRECEPC');

    if (not dmKartPrij.Prazno) AND
       (dmKartPrij.SQL.FieldByName('POZICIJA').AsInteger<>0) then
      Result := dmKartPrij.SQL.FieldByName('POZICIJA').AsInteger + 1;
  end;

  function NacinObracunaStoritve : LongInt;
  begin
    Result := 0;
    dmKartPrij.Query('select TIP_GOST.NAC_OBR_STORITEV from TIP_GOST,PRIJAVA'+
                ' where TIP_GOST.TIP_GOST_ID = PRIJAVA.TIP_GOST_ID'+
                  ' and PRIJAVA.OBRAT_ID = '+IntToStr(Obrat)+
                  ' and PRIJAVA.PRIJAVA_ID = '+IntToStr(Prijava), 'DBRECEPC');

    if (not dmKartPrij.Prazno) then
      Result := dmKartPrij.SQL.FieldByName('NAC_OBR_STORITEV').AsInteger;
  end;

begin
  Result := false;

  try
    Sedaj := Now;
    str(CenaStor:16:5,CenaStor_str);
    ObracStor := NacinObracunaStoritve;
    Pozicija := NovaPozicija;

    dmKartPrij.Exec('insert into PREMESTITEV '+
               '(PRIJAVA_ID,PREMESTITEV_ID,OBRAT_ID,STATUS,PRIJAVLJEN,IZPIS_DANE,NAC_OBR_STORITEV,'+
                'DAT_ZAC,DAT_KON,VRSTA_PROSTORA,VRSTA_STORITVE,STORITEV_ID,CENIK_AI,'+
                'KOLICINA,VALUTA_ID,CENA_SIT,CENA_VLT,POGODBA_ID,OSEBA_ID) '+
               'values ('+IntToStr(Prijava)+','+
                          IntToStr(Pozicija)+','+
                          IntToStr(Obrat)+','+
                          #39+'N'+#39+',' + #39+'D'+#39+',' + '0' +','+
                          IntToStr(ObracStor)+','+
                          FormatSQLDateTime(Sedaj)+','+
                          FormatSQLDateTime(Sedaj)+','+
                         '0' +','+
                          IntToStr(Vrsta)+','+
                          IntToStr(Storitev)+','+
                         '0' +','+
                         '1' +','+
                          IntToStr(VodilnaValuta_prm) +','+
                          CenaStor_str+','+
                         '0' +','+
                          IntToStr(Racun)+','+
                          IntToStr(Izvor)+')', 'DBRECEPC');
    Result := true;
  except
  end;
end;
(* marjan 07.05.98

manjka :
1.autoinc - sequence   ok
2.tvorjenje številke kartice iz sekvence ok
3. funkcije pisanja in èitanja kartic wingcard
4. funkcije pisanja in èitanja kartic int.plaè.sredstvo ok


Drop Table KartPrij;


/* ---------------------------------------------------- */
/*                        K A R T P R I J		*/
/* ---------------------------------------------------- */


Create Table KartPrij
 ( Kart_ai			number( 7 )			not null,
   Tip_kart			varchar2( 1 )			null,
   Obrat_Id			number( 7 )			null,
   Prijava_Id			number( 7 )			null,
   Placnik_id			number( 7 )			null,
   ImeGosta 			varchar2( 50 )			null,
   Prostor_id			number( 7 )			null,
   St_kartice			varchar2( 20 )			null,
   Dat_pri			date				null,
   Dat_odh			date				null,
   NazivStoritve		varchar2( 30 )			null,
   Cenik_ai			number( 7 )			null,
   Zac_saldo                    number( 14,2 )			null,
   Saldo			number( 14,2 )			null) tablespace &tabele;


create unique index IN00_KartPrij on KartPrij
 ( Kart_ai ) tablespace &indeksi;

create index IN01_KartPrij on KartPrij
 ( Tip_kart, Prostor_id ) tablespace &indeksi;

create index IN02_KartPrij on KartPrij
 ( Tip_kart, ImeGosta ) tablespace &indeksi;

create index IN03_KartPrij on KartPrij
 ( St_kartice ) tablespace &indeksi;

create index IN04_KartPrij on KartPrij
 ( Prijava_id ) tablespace &indeksi;

*)
{-----------------------------------------------------------------}

function VpisGostaKartPrijOK(Obrat,PrijavaKP : LongInt; Gost_id : double; Placnik,SobaKP,CenikAi : LongInt;
                             {Tip_K,}ImeGosta,ImeStor : string;
                             DatumOd,DatumDo : TDateTime; TipGost,Garancija : Integer;
                             var K1, K2 : boolean) : boolean;
var
  Gost_id_Str,Tekst,Tip_K : string;
  M_Access : Integer;
  M_H_OK,M_A_OK, Invalid,Bazen, OK : boolean;
  M_A_UraDo : TDateTime;
  Zaporedni : LongInt;
  ObdelajSistem_0_1 : integer;

  procedure ZapisiKronologijo_prekinitev;
  var
    Opis : string;
  begin
    Opis := 'KARTICA - PREKINITEV PRIJAVE' {+ ' -K:'+StK{StCard}+' P:'+FloatToStr(PrijavaKP)+' -'+copy(ImeGosta,1,30) +
                    ' -Soba:'+IntToStr(SobaKP)+' '+FormatDateTime('dd.mm',DatumOd)+
                                               '-'+FormatDateTime('dd.mm',DatumDo);
    dmKronologija.VpisiKronologijo(Obrat,TekocaOseba,now,Opis);
  end;


begin
  Result := false;
  Bazen := true;

  K1 := false; K2 := false;
  try
    dmKartPrij.Kart_ai:= dmAIKartPrij.NovaSifra('KART_AI');
    dmKartPrij.StKartice:= IntToStr(dmKartPrij.Kart_ai);

    if ObvezenGost_prm then
      Gost_id_Str := FloatToStr(Gost_id)
    else
      Gost_id_Str := dmKartPrij.StKartice;

    Tip_K := 'R';
    if (Recepcija_prm='HIT') then begin
      if Prij_Dokument_prm AND (Garancija=0) then
        Tip_K := 'Y'
      else if (TipGost=TipGostBlokada_prm) then
        Tip_K := 'Q';
    end;

    Zaporedni := PostaviZaporedni(PrijavaKP,SobaKP,Obrat,DatumOd);

    dmKartPrij.Exec('insert into KARTPRIJ '+
               '(KART_AI,TIP_KART,OBRAT_ID,PRIJAVA_ID,PLACNIK_ID,IMEGOSTA,PROSTOR_ID,'+
                'ST_KARTICE,DAT_PRI,DAT_ODH,NAZIVSTORITVE,CENIK_AI,ZAC_SALDO,SALDO) '+
               'values ('+IntToStr(dmKartPrij.Kart_ai)+','+#39+Tip_K{'R'}+#39+','+
                          IntToStr(Obrat)+','+
                          IntToStr(PrijavaKP)+','+
                          IntToStr(Placnik)+','+
                          #39+DvaApostrofa(ImeGosta)+#39+','+
                          IntToStr(SobaKP)+','+
                          #39+Gost_id_Str+#39+','+
                          {#39+dmKartPrij.StKartice+#39+','+}
                          FormatSQLDate(DatumOd)+','+
                          FormatSQLDate(DatumDo)+','+
                          #39+DvaApostrofa(ImeStor)+#39+','+
                          IntToStr(CenikAi)+','+IntToStr(Zaporedni)+','+'0'+')', 'DBRECEPC');


    if KartDvojniSistem_prm then
      ObdelajSistem_0_1 := KartSistem(SobaKP)
    else
      ObdelajSistem_0_1 := -1;


    if PisiVingCard_prm OR PisiOrbitaLock_prm then begin
      if MessageDlg(PrevedenTekst('Potrditev programiranja kartice (kljuè sobe)? ' {'Ali vpišem podatke na VingCard kartico?'}),mtConfirmation,[mbYes,mbNo],0)=mrYes then begin
        if PisiOrbitaLock_prm then
          ObdelajOrbitaLock(1, dmKartPrij.Kart_ai, 0{M_Access},
                           Obrat, SobaKP, 0,
                           PrijavaKP,
                           ImeGosta, DatumOd, DatumDo)
        else
          ObdelajVingCard(1, 1{2},false, SobaKP,0, PrijavaKP,
                          ImeGosta, DatumOd, DatumDo, dmKartPrij.Kart_ai);

        Result := true;
        K1 := true;
      end;
    end;

// Igor 25.11.2013 >>
    if (PisiVCVision_prm OR PisiSALTO_prm OR PisiRFID_prm OR PisiInhova_prm OR PisiDataPan_prm OR PisiProTrade_prm OR PisiKonica_prm OR PisiOnity_prm ) AND
       ((ObdelajSistem_0_1=-1) OR (ObdelajSistem_0_1=1)) then begin
// Igor 25.11.2013 >>

      if PisiOnity_prm then begin
        if Prevedi_prm then
          Tekst := PrevedenTekst('Želite napraviti karticu Onity (kljuè sobe)')+#13#13+
                     PrevedenTekst('  Gost    : ')+ImeGosta+#13+
                     PrevedenTekst('  Soba    : ')+IntToStr(SobaKP)+#13
        else
          Tekst := PrevedenTekst('Potrditev programiranja kartice Onity (kljuè sobe)?')+#13#13+
                     PrevedenTekst('  Gost    : ')+ImeGosta+#13+
                     PrevedenTekst('  Soba    : ')+IntToStr(SobaKP)+#13;
      end
      else begin
        if Prevedi_prm then
          Tekst := PrevedenTekst('Želite napraviti karticu (kljuè sobe)')+#13#13+
                     PrevedenTekst('  Gost    : ')+ImeGosta+#13+
                     PrevedenTekst('  Soba    : ')+IntToStr(SobaKP)+#13
        else
          Tekst := PrevedenTekst('Potrditev programiranja kartice (kljuè sobe)?')+#13#13+
                     PrevedenTekst('  Gost    : ')+ImeGosta+#13+
                     PrevedenTekst('  Soba    : ')+IntToStr(SobaKP)+#13;
      end;

      if PisiMetra_prm OR PisiVCV_Metra_prm OR PisiSALTO_prm then
        OK := frmPotrdiBox.PotrdiIzbiro(2,Tekst, Invalid,Bazen)
      else
        OK := MessageDlg(Tekst,mtConfirmation,[mbYes,mbNo],0)=mrYes;

      if OK then begin
        if PisiVCVision_prm then
          OK := ObdelajVCVision(1, dmKartPrij.Kart_ai,
                               Obrat, SobaKP, 0,
                               PrijavaKP,
                               ImeGosta, DatumOd, DatumDo, Gost_id_Str)
        else if PisiSALTO_prm then
          OK := ObdelajSALTO(1, dmKartPrij.Kart_ai,
                             Obrat, SobaKP, 0,
                             PrijavaKP,
                             ImeGosta, DatumOd, DatumDo, Gost_id_Str)

        else if PisiRFID_prm then
          OK := ObdelajRFID(1, dmKartPrij.Kart_ai,
                             Obrat, SobaKP, 0,
                             PrijavaKP,
                             ImeGosta, DatumOd, DatumDo, Gost_id_Str)

        else if PisiDataPan_prm then begin
          ObdelajDATAPAN(1, dmKartPrij.Kart_ai,
                             Obrat, SobaKP, 0,
                             PrijavaKP, FloatToStr(Gost_id),
                             ImeGosta, DatumOd, DatumDo, Gost_id_Str);
          ObdelajSistem_0_1 := 2;
        end
        else if PisiProTrade_prm then
          OK := ObdelajProTrade(1, dmKartPrij.Kart_ai,
                               Obrat, SobaKP, 0,
                               PrijavaKP,
                               ImeGosta, DatumOd, DatumDo, Gost_id_Str)
        else if PisiKonica_prm then
          ObdelajKonica(1, dmKartPrij.Kart_ai, 0{M_Access},
                           Obrat, SobaKP, 0,
                           PrijavaKP,
                           ImeGosta, DatumOd, DatumDo)
        else if PisiOnity_prm then
          PisiOnity(1, dmKartPrij.Kart_ai, 0, Obrat, SobaKP, PrijavaKP, Gost_id_Str, ImeGosta, DatumOd, DatumDo, Gost_id_Str)
        else
          ObdelajInhova(1, dmKartPrij.Kart_ai,
                             Obrat, SobaKP, 0,
                             PrijavaKP,
                             ImeGosta, DatumOd, DatumDo, Gost_id_Str);

        if OK then begin
          Result := true;
          K1 := true;
        end
        else begin
          ZapisiKronologijo_prekinitev;
        end;
      end
      else begin
        ZapisiKronologijo_prekinitev;
      end;
    end;


    if PisiMetra_prm AND PisiMetraOCX_XML_prm AND MetraXML_prm then begin
      if dmKartPrij.PodajAccessStoritve(Obrat,SobaKP, CenikAi,PrijavaKP, M_H_OK,M_A_OK, M_Access, M_A_UraDo) then begin

        if M_Access = 0 then
          M_Access := ACCESS_prm;

        Tekst := PrevedenTekst('Želite napraviti karticu (kljuè sobe)')+#13#13+
                   PrevedenTekst('  Gost    : ')+ImeGosta+#13+
                   PrevedenTekst('  Soba    : ')+IntToStr(SobaKP)+#13;
        OK := frmPotrdiBox.PotrdiIzbiro(1,Tekst, Invalid,Bazen);
        if OK then begin
          PisiMETRA_OCX(1, dmKartPrij.Kart_ai, {'ROS',false,} M_Access, Obrat, SobaKP, PrijavaKP, Gost_id_Str, ImeGosta, DatumOd, DatumDo, M_H_OK,M_A_OK, M_A_UraDo, Invalid, 1);
          K1 := true;
          Result := true;
        end;

        Tekst := PrevedenTekst('Potrditev programiranja kartice - zapestnica?')+#13#13+
                 PrevedenTekst('  Gost    : ')+ImeGosta+#13+
                 PrevedenTekst('  Soba    : ')+IntToStr(SobaKP)+#13;
        OK := frmPotrdiBox.PotrdiIzbiro(1,Tekst, Invalid,Bazen);
        if OK then begin
          PisiMETRA_OCX(1, dmKartPrij.Kart_ai, {'ROS',false,} M_Access, Obrat, SobaKP, PrijavaKP, Gost_id_Str, ImeGosta, DatumOd, DatumDo, M_H_OK,M_A_OK, M_A_UraDo, Invalid, 2);
          K2 := true;
          Result := true;
        end;
      end;
    end

    else if (PisiMetra_prm OR PisiVCV_Metra_prm OR PisiGantner_prm {OR PisiOnity_prm}) AND ((ObdelajSistem_0_1=-1) OR (ObdelajSistem_0_1=0) OR (ObdelajSistem_0_1=2)) then begin

      if dmKartPrij.PodajAccessStoritve(Obrat,SobaKP, CenikAi,PrijavaKP, M_H_OK,M_A_OK, M_Access, M_A_UraDo) then begin

        if M_Access = 0 then
          M_Access := ACCESS_prm;

        if PisiVCV_Metra_prm then begin
          if Result AND Bazen then
            PrenosStKart_metra(dmKartPrij.Kart_ai,Obrat,SobaKP, PrijavaKP,ImeGosta, '', DatumOd, DatumDo, M_Access,Invalid, M_A_UraDo, true);

          if Prevedi_prm then
            Tekst := PrevedenTekst('Želite napraviti karticu')+#13#13+
                       PrevedenTekst('  Gost    : ')+ImeGosta+#13+
                       PrevedenTekst('  Soba    : ')+IntToStr(SobaKP)+#13
          else
            Tekst := PrevedenTekst('Potrditev programiranja kartice - zapestnica?')+#13#13+
                       PrevedenTekst('  Gost    : ')+ImeGosta+#13+
                       PrevedenTekst('  Soba    : ')+IntToStr(SobaKP)+#13;
          K2 := true;
        end
        else if PisiGantner_prm then begin
          if Prevedi_prm then
            Tekst := PrevedenTekst('Potrditev programiranja kartice - zapestnica?')+#13#13+
                     PrevedenTekst('  Gost    : ')+ImeGosta+#13+
                     PrevedenTekst('  Soba    : ')+IntToStr(SobaKP)+#13
          else
            Tekst := PrevedenTekst('Potrditev programiranja kartice - zapestnica?')+#13#13+
                     PrevedenTekst('  Gost    : ')+ImeGosta+#13+
                     PrevedenTekst('  Soba    : ')+IntToStr(SobaKP)+#13;
          K2 := true;
        end
        else begin
          if MetraXML_prm then begin
            Tekst := PrevedenTekst('Potrditev programiranja kartice - zapestnica?')+#13#13+
                     PrevedenTekst('  Gost    : ')+ImeGosta+#13+
                     PrevedenTekst('  Soba    : ')+IntToStr(SobaKP)+#13;
            K2 := true;
          end
          else if Prevedi_prm then
            Tekst := PrevedenTekst('Želite napraviti karticu (kljuè sobe)')+#13#13+
                       PrevedenTekst('  Gost    : ')+ImeGosta+#13+
                       PrevedenTekst('  Soba    : ')+IntToStr(SobaKP)+#13
          else
            Tekst := PrevedenTekst('Potrditev programiranja kartice?')+#13#13+
                       PrevedenTekst('  Gost    : ')+ImeGosta+#13+
                       PrevedenTekst('  Soba    : ')+IntToStr(SobaKP)+#13;
          K1 := true;
        end;

        if PisiGantner_prm {OR PisiOnity_prm} then
          OK := MessageDlg(PrevedenTekst(Tekst),mtConfirmation,[mbYes,mbNo],0)=mrYes
        else if PisiMetra_prm then
          OK := frmPotrdiBox.PotrdiIzbiro(1,Tekst, Invalid,Bazen)
        else
          OK := false;

        if OK then begin

          if PisiGantner_prm then
            ObdelajGANTNER(3, dmKartPrij.Kart_ai, M_Access, Obrat, SobaKP, 0, PrijavaKP, Gost_id_Str, ImeGosta, DatumOd, DatumDo, M_H_OK,M_A_OK, M_A_UraDo, '')
          {else if PisiOnity_prm then
            PisiOnity(1, dmKartPrij.Kart_ai, M_Access, Obrat, SobaKP, PrijavaKP, Gost_id_Str, ImeGosta, DatumOd, DatumDo, '')}
          else if Metra_ocx_prm then
            PisiMETRA_OCX(1, dmKartPrij.Kart_ai, {'ROS',false,} M_Access, Obrat, SobaKP, PrijavaKP, Gost_id_Str, ImeGosta, DatumOd, DatumDo, M_H_OK,M_A_OK, M_A_UraDo, Invalid, 0)
          else
            PisiMETRA(1, dmKartPrij.Kart_ai, {'ROS',false,} M_Access, Obrat, SobaKP, PrijavaKP, Gost_id_Str, ImeGosta, DatumOd, DatumDo);

          Result := true;
        end
        else
          K2 := false;

      end;
    end;

  except
  end;
end;

function VpisGostaIzPredpripraveKartPrijOK(K_ai,Obrat,Prijava : LongInt; Gost_id : double; Placnik,Soba,CenikAi : LongInt;
                                           {Tip_K,}ImeGosta,ImeStor : string;
                                           DatumOd,DatumDo : TDateTime; TipGost,Garancija : Integer) : boolean;
var
  Tip_K,StKart : string;
begin
  Result := false;
  try
    Tip_K := 'R';
    if (Recepcija_prm='HIT') then begin
      if Prij_Dokument_prm AND (Garancija=0) then
        Tip_K := 'Y'
      else if (TipGost=TipGostBlokada_prm) then
        Tip_K := 'Q';
    end;

    StKart := '';
    dmKartPrij.Query('select ST_KARTICE from KARTPRIJ'+
                      ' where KART_AI = ' + IntToStr(K_ai),'DBRECEPC');
    if (not dmKartPrij.Prazno) then
      StKart := dmKartPrij.SQL.FieldByName('ST_KARTICE').AsString;


    if ObvezenGost_prm then
      dmKartPrij.Exec('update KARTPRIJ set '+
                             'TIP_KART='+#39+Tip_K{'R'}+#39+', '+
                             'OBRAT_ID = ' + IntToStr(Obrat)+', '+
                             'PRIJAVA_ID = ' + IntToStr(Prijava)+', '+
                             {'ST_KARTICE = ' + #39+IntToStr(Gost_id)+#39+', '+}
                             'IMEGOSTA = ' + apo2(ImeGosta) +', '+
                             'PLACNIK_ID = ' + IntToStr(Placnik)+', '+
                             'PROSTOR_ID = ' + IntToStr(Soba)+', '+
                             'DAT_PRI = ' + FormatSQLDate(DatumOd)+', '+
                             'DAT_ODH = ' + FormatSQLDate(DatumDo)+', '+
                             'NAZIVSTORITVE = ' + #39+ImeStor+#39+', '+
                             'CENIK_AI = ' + IntToStr(CenikAi)+
                      ' where KART_AI = ' + IntToStr(K_ai),'DBRECEPC')
    else
      dmKartPrij.Exec('update KARTPRIJ set '+
                             'TIP_KART='+#39+Tip_K{'R'}+#39+', '+
                             'OBRAT_ID = ' + IntToStr(Obrat)+', '+
                             'PRIJAVA_ID = ' + IntToStr(Prijava)+', '+
                             {'ST_KARTICE = ' + #39+IntToStr(Gost_id)+#39+', '+}
                             'IMEGOSTA = ' + apo2(ImeGosta) +', '+
                             'PLACNIK_ID = ' + IntToStr(Placnik)+', '+
                             'PROSTOR_ID = ' + IntToStr(Soba)+', '+
                             'DAT_PRI = ' + FormatSQLDate(DatumOd)+', '+
                             'DAT_ODH = ' + FormatSQLDate(DatumDo)+', '+
                             'NAZIVSTORITVE = ' + #39+ImeStor+#39+', '+
                             'CENIK_AI = ' + IntToStr(CenikAi)+
                      ' where KART_AI = ' + IntToStr(K_ai),'DBRECEPC');

    if dmKartPrij.SQL.RowsAffected > 0 then begin
      Result := true;
      dmKronologija.VpisiKronologijo(Obrat,TekocaOseba,now,'KARTICA - AKTIVIRANJE PRIJAVE'+
                                     ' -K:'+StKart+' P:'+IntToStr(Prijava)+' -'+copy(ImeGosta,1,30) +
                                     ' -Soba:'+IntToStr(Soba)+' '+FormatDateTime('dd.mm',DatumOd)+
                                                              '-'+FormatDateTime('dd.mm',DatumDo));
    end;
  except
  end;
end;

function SpremeniGostaKartPrijOK(Obrat,Prijava : LongInt; Gost_id : double; Placnik,Soba_old,Soba_new,CenikAi : LongInt;
                                 {Tip_K,}ImeGosta,ImeStor : string;
                                 DatumOd,DatumDo : TDateTime; TipGost,Garancija : Integer;
                                 var K1, K2 : boolean) : boolean;
var
  StCard : LongInt;
  Gost_idKP,ImeGostaKP : string;
  Gost_id_Str,Tekst,Tip_K, Stev_kart : string;
  M_Access : Integer;
  M_H_OK,M_A_OK, Invalid,Bazen, OK : boolean;
  M_A_UraDo : TDateTime;
  Zaporedni : LongInt;
  ObdelajSistem_0_1 : integer;
begin
  Result := false;
  K1 := false; K2 := false;
  ImeGostaKP := ImeGosta;
  Bazen := true;
  try
    Tip_K := 'R';
    if (Recepcija_prm='HIT') then begin
      if Prij_Dokument_prm AND (Garancija=0) then
        Tip_K := 'Y'
      else if (TipGost=TipGostBlokada_prm) then
        Tip_K := 'Q';
    end;

    if PisiVCVision_prm AND (Soba_old <> Soba_new) then begin
      Zaporedni := PostaviZaporedni(Prijava,Soba_new,Obrat,DatumOd);

      dmKartPrij.Exec('update KARTPRIJ set '+
                             'TIP_KART = coalesce(TIP_KART_STOP,'+#39+Tip_K{'R'}+#39+'), '+
                             'OBRAT_ID = ' + IntToStr(Obrat)+', '+
                             'IMEGOSTA = ' + apo2(ImeGosta) +', '+
                             'PLACNIK_ID = ' + IntToStr(Placnik)+', '+
                             'PROSTOR_ID = ' + IntToStr(Soba_new)+', '+
                             'DAT_PRI = ' + FormatSQLDate(DatumOd)+', '+
                             'DAT_ODH = ' + FormatSQLDate(DatumDo)+', '+
                             'NAZIVSTORITVE = ' + #39+ImeStor+#39+', '+
                             'CENIK_AI = ' + IntToStr(CenikAi)+', '+
                             'ZAC_SALDO = ' + IntToStr(Zaporedni)+
                      ' where TIP_KART<>'+#39+'X'+#39+
                      '   and PRIJAVA_ID = ' + IntToStr(Prijava),'DBRECEPC');
    end
(*    else if ObvezenGost_prm then begin
      Gost_id_Str := FloatToStr(Gost_id);
      dmKartPrij.Exec('update KARTPRIJ set '+
                             'TIP_KART = '+#39+Tip_K{'R'}+#39+', '+
                             'ST_KARTICE = ' + #39+Gost_id_Str+#39+', '+
                             'OBRAT_ID = ' + IntToStr(Obrat)+', '+
                             'IMEGOSTA = ' + apo2(ImeGosta) +', '+
                             'PLACNIK_ID = ' + IntToStr(Placnik)+', '+
                             'PROSTOR_ID = ' + IntToStr(Soba_new)+', '+
                             'DAT_PRI = ' + FormatSQLDate(DatumOd)+', '+
                             'DAT_ODH = ' + FormatSQLDate(DatumDo)+', '+
                             'NAZIVSTORITVE = ' + #39+ImeStor+#39+', '+
                             'CENIK_AI = ' + IntToStr(CenikAi)+
                      ' where PRIJAVA_ID = ' + IntToStr(Prijava),'DBRECEPC');
    end  *)
    else
      dmKartPrij.Exec('update KARTPRIJ set '+
                             'TIP_KART = coalesce(TIP_KART_STOP,'+#39+Tip_K{'R'}+#39+'), '+
                             'OBRAT_ID = ' + IntToStr(Obrat)+', '+
                             'IMEGOSTA = ' + apo2(ImeGosta) +', '+
                             'PLACNIK_ID = ' + IntToStr(Placnik)+', '+
                             'PROSTOR_ID = ' + IntToStr(Soba_new)+', '+
                             'DAT_PRI = ' + FormatSQLDate(DatumOd)+', '+
                             'DAT_ODH = ' + FormatSQLDate(DatumDo)+', '+
                             'NAZIVSTORITVE = ' + #39+ImeStor+#39+', '+
                             'CENIK_AI = ' + IntToStr(CenikAi)+
                      ' where TIP_KART<>'+#39+'X'+#39+
                      '   and PRIJAVA_ID = ' + IntToStr(Prijava),'DBRECEPC');

    if dmKartPrij.SQL.RowsAffected = 0 then begin
      dmKartPrij.Kart_ai:= dmAIKartPrij.NovaSifra('KART_AI');
      dmKartPrij.StKartice:= IntToStr(dmKartPrij.Kart_ai);

      if ObvezenGost_prm then
        Gost_id_Str := FloatToStr(Gost_id)
      else
        Gost_id_Str := dmKartPrij.StKartice;

      Zaporedni := PostaviZaporedni(Prijava,Soba_new,Obrat,DatumOd);

      dmKartPrij.Exec('insert into KARTPRIJ '+
                 '(KART_AI,TIP_KART,OBRAT_ID,PRIJAVA_ID,PLACNIK_ID,IMEGOSTA,PROSTOR_ID,'+
                  'ST_KARTICE,DAT_PRI,DAT_ODH,NAZIVSTORITVE,CENIK_AI,ZAC_SALDO,SALDO) '+
                 'values ('+IntToStr(dmKartPrij.Kart_ai)+','+#39+Tip_K{'R'}+#39+','+
                            IntToStr(Obrat)+','+
                            IntToStr(Prijava)+','+
                            IntToStr(Placnik)+','+
                            #39+DvaApostrofa(ImeGosta)+#39+','+
                            IntToStr(Soba_new)+','+
                            #39+Gost_id_Str+#39+','+
                            {#39+dmKartPrij.StKartice+#39+','+}
                            FormatSQLDate(DatumOd)+','+
                            FormatSQLDate(DatumDo)+','+
                            #39+DvaApostrofa(ImeStor)+#39+','+
                            IntToStr(CenikAi)+','+IntToStr(Zaporedni)+','+'0'+')', 'DBRECEPC');
    end;

    if dmKartPrij.SQL.RowsAffected > 0 then begin

      if KartDvojniSistem_prm then begin
        ObdelajSistem_0_1 := KartSistem(Soba_new);

        if (Soba_old <> Soba_new) AND (ObdelajSistem_0_1 = 0) AND (KartSistem(Soba_old)=1) then begin
       //   Brisi Old
          dmKartPrij.Query('select ST_KARTICE,KART_AI,IMEGOSTA,STEV_KARTICE from KARTPRIJ where PRIJAVA_ID='+IntToStr(Prijava),'DBRECEPC');
          if not dmKartPrij.Prazno then begin
            StCard := dmKartPrij.SQL.FieldByName('KART_AI').AsInteger;
            Gost_idKP := dmKartPrij.SQL.FieldByName('ST_KARTICE').AsString;
            ImeGostaKP := dmKartPrij.SQL.FieldByName('IMEGOSTA').AsString;
            Stev_kart := dmKartPrij.SQL.FieldByName('STEV_KARTICE').AsString;
          end;
          ObdelajDATAPAN(4, StCard,
                            Obrat, Soba_old, 0,
                            Prijava, FloatToStr(Gost_id),
                            ImeGostaKP, DatumOd, DatumDo, Stev_kart);

     {     if ObvezenGost_prm then begin
            Gost_id_Str := FloatToStr(Gost_id);
            dmKartPrij.Exec('update KARTPRIJ set ST_KARTICE = ' + #39+Gost_id_Str+#39+
                            ' where PRIJAVA_ID = ' + IntToStr(Prijava),'DBRECEPC');
          end;   }
        end;

      end
      else
        ObdelajSistem_0_1 := -1;


      if PisiVingCard_prm OR PisiOrbitaLock_prm then begin
        if MessageDlg(PrevedenTekst('Potrditev programiranja kartice (kljuè sobe)?'{'Ali vpišem podatke na VingCard kartico?'}),mtConfirmation,[mbYes,mbNo],0)=mrYes then begin
          dmKartPrij.Query('select ST_KARTICE,KART_AI,IMEGOSTA from KARTPRIJ where PRIJAVA_ID='+IntToStr(Prijava),'DBRECEPC');
          if not dmKartPrij.Prazno then begin
            StCard := dmKartPrij.SQL.FieldByName('KART_AI').AsInteger;
            ImeGostaKP := dmKartPrij.SQL.FieldByName('IMEGOSTA').AsString;
          end
          else begin
            StCard := 0;
            ImeGostaKP := ImeGosta;
          end;


          if PisiOrbitaLock_prm then
            ObdelajOrbitaLock(2, StCard, 0{M_Access},
                              Obrat, Soba_old, Soba_new,
                              Prijava,
                              ImeGostaKP, DatumOd, DatumDo)
          else
            ObdelajVingCard(2, 3,false, Soba_old,Soba_new, Prijava,
                            ImeGostaKP, DatumOd, DatumDo, StCard);

          Result := true;
          K1 := true;
        end;
      end;

// Igor 25.11.2013 >>
      if (PisiVCVision_prm OR PisiSALTO_prm OR PisiRFID_prm OR PisiInhova_prm OR PisiDataPan_prm OR PisiProTrade_prm OR PisiKonica_prm OR PisiOnity_prm ) AND
         ((ObdelajSistem_0_1=-1) OR (ObdelajSistem_0_1=1)) then begin
// Igor 25.11.2013 <<

        if PisiOnity_prm then begin
          if Prevedi_prm then
            Tekst := PrevedenTekst('Želite napraviti karticu Onity (kljuè sobe)')+#13#13+
                     PrevedenTekst('  Gost    : ')+ImeGosta+#13+
                     PrevedenTekst('  Soba    : ')+IntToStr(Soba_new)+#13
          else
            Tekst := PrevedenTekst('Potrditev programiranja kartice Onity (kljuè sobe)?')+#13#13+
                     PrevedenTekst('  Gost    : ')+ImeGosta+#13+
                     PrevedenTekst('  Soba    : ')+IntToStr(Soba_new)+#13;
        end
        else begin
          if Prevedi_prm then
            Tekst := PrevedenTekst('Želite napraviti karticu (kljuè sobe)')+#13#13+
                     PrevedenTekst('  Gost    : ')+ImeGosta+#13+
                     PrevedenTekst('  Soba    : ')+IntToStr(Soba_new)+#13
          else
            Tekst := PrevedenTekst('Potrditev programiranja kartice (kljuè sobe)?')+#13#13+
                     PrevedenTekst('  Gost    : ')+ImeGosta+#13+
                     PrevedenTekst('  Soba    : ')+IntToStr(Soba_new)+#13;
        end;

        if PisiMetra_prm OR PisiVCV_Metra_prm OR PisiSALTO_prm then
          OK := frmPotrdiBox.PotrdiIzbiro(2,Tekst, Invalid,Bazen)
        else
          OK := MessageDlg(Tekst,mtConfirmation,[mbYes,mbNo],0)=mrYes;

        if OK then begin
          dmKartPrij.Query('select ST_KARTICE,KART_AI,IMEGOSTA,STEV_KARTICE from KARTPRIJ where PRIJAVA_ID='+IntToStr(Prijava),'DBRECEPC');
          if not dmKartPrij.Prazno then begin
            StCard := dmKartPrij.SQL.FieldByName('KART_AI').AsInteger;
            Gost_idKP := dmKartPrij.SQL.FieldByName('ST_KARTICE').AsString;
            ImeGostaKP := dmKartPrij.SQL.FieldByName('IMEGOSTA').AsString;
            Stev_kart := dmKartPrij.SQL.FieldByName('STEV_KARTICE').AsString;
          end
          else begin
            StCard := 0;
            Gost_idKP := FloatToStr(Gost_id);
            ImeGostaKP := ImeGosta;
            Stev_kart := FloatToStr(Gost_id); {??}
          end;

          if PisiVCVision_prm then
            OK := ObdelajVCVision(2, StCard,
                                 Obrat, Soba_old, Soba_new,
                                 Prijava,
                                 ImeGostaKP, DatumOd, DatumDo, IntToStr(StCard)) //Gost_idKP)
          else if PisiSALTO_prm then
            OK := ObdelajSALTO(2, StCard,
                               Obrat, Soba_old, Soba_new,
                               Prijava,
                               ImeGostaKP, DatumOd, DatumDo, Gost_idKP)

          else if PisiRFID_prm then
            OK := ObdelajRFID(2, StCard,
                               Obrat, Soba_old, Soba_new,
                               Prijava,
                               ImeGostaKP, DatumOd, DatumDo, Gost_idKP)

          else if PisiDataPan_prm then begin
            ObdelajDATAPAN(2, StCard,
                           Obrat, Soba_old, Soba_new,
                           Prijava, FloatToStr(Gost_id),
                           ImeGostaKP, DatumOd, DatumDo, Stev_kart);
            ObdelajSistem_0_1 := 2;
          end
          else if PisiProTrade_prm then
            OK := ObdelajProTrade(2, StCard,
                                  Obrat, Soba_old, Soba_new,
                                  Prijava,
                                  ImeGostaKP, DatumOd, DatumDo, Gost_idKP)
          else if PisiKonica_prm then
            ObdelajKonica(2, StCard, 0{M_Access},
                             Obrat, Soba_old, Soba_new,
                             Prijava,
                             ImeGostaKP, DatumOd, DatumDo)
          else if PisiOnity_prm then
            PisiOnity(2, StCard, 0, Obrat, Soba_new, Prijava, Gost_idKP, ImeGostaKP, DatumOd, DatumDo, Gost_idKP)
          else
            ObdelajInhova(2, StCard,
                               Obrat, Soba_old, Soba_new,
                               Prijava,
                               ImeGostaKP, DatumOd, DatumDo, Gost_idKP);

          if OK then begin
            Result := true;
            K1 := true;
          end;
        end;
      end;

      if PisiMetra_prm AND PisiMetraOCX_XML_prm AND MetraXML_prm then begin
        if dmKartPrij.PodajAccessStoritve(Obrat,Soba_new, CenikAi,Prijava, M_H_OK,M_A_OK, M_Access, M_A_UraDo) then begin

          if M_Access = 0 then
            M_Access := ACCESS_prm;

          dmKartPrij.Query('select ST_KARTICE,KART_AI,IMEGOSTA from KARTPRIJ where PRIJAVA_ID='+IntToStr(Prijava),'DBRECEPC');
          if not dmKartPrij.Prazno then begin
            StCard := dmKartPrij.SQL.FieldByName('KART_AI').AsInteger;
            Gost_idKP := dmKartPrij.SQL.FieldByName('ST_KARTICE').AsString;
            ImeGostaKP := dmKartPrij.SQL.FieldByName('IMEGOSTA').AsString;
          end
          else begin
            StCard := 0;
            Gost_idKP := FloatToStr(Gost_id);
            ImeGostaKP := ImeGosta;
          end;

          Tekst := PrevedenTekst('Želite napraviti karticu (kljuè sobe)')+#13#13+
                     PrevedenTekst('  Gost    : ')+ImeGosta+#13+
                     PrevedenTekst('  Soba    : ')+IntToStr(Soba_new)+#13;
          OK := frmPotrdiBox.PotrdiIzbiro(1,Tekst, Invalid,Bazen);
          if OK then begin
            PisiMETRA_OCX(2, StCard, {'ROS',false,} M_Access, Obrat, Soba_new, Prijava, Gost_idKP, ImeGostaKP, DatumOd, DatumDo, M_H_OK,M_A_OK, M_A_UraDo, Invalid, 1);
            K1 := true;
            Result := true;
          end;

          Tekst := PrevedenTekst('Potrditev programiranja kartice - zapestnica?')+#13#13+
                   PrevedenTekst('  Gost    : ')+ImeGosta+#13+
                   PrevedenTekst('  Soba    : ')+IntToStr(Soba_new)+#13;
          OK := frmPotrdiBox.PotrdiIzbiro(1,Tekst, Invalid,Bazen);
          if OK then begin
            PisiMETRA_OCX(2, StCard, {'ROS',false,} M_Access, Obrat, Soba_new, Prijava, Gost_idKP, ImeGostaKP, DatumOd, DatumDo, M_H_OK,M_A_OK, M_A_UraDo, Invalid, 2);
            K2 := true;
            Result := true;
          end;
        end;
      end

      else if (PisiMetra_prm OR PisiVCV_Metra_prm OR PisiGantner_prm {OR PisiOnity_prm}) AND ((ObdelajSistem_0_1=-1) OR (ObdelajSistem_0_1=0) OR (ObdelajSistem_0_1=2)) then begin
        if dmKartPrij.PodajAccessStoritve(Obrat,Soba_new, CenikAi,Prijava, M_H_OK,M_A_OK, M_Access, M_A_UraDo) then begin

          if M_Access = 0 then
            M_Access := ACCESS_prm;

          if PisiVCV_Metra_prm then begin
            if (Result or MetraZapestnicaRFID_prm) AND Bazen then
              PrenosStKart_metra(StCard, Obrat, Soba_new, Prijava,ImeGosta, '', DatumOd, DatumDo, M_Access,Invalid, M_A_UraDo, true);

            if Prevedi_prm then
              Tekst := PrevedenTekst('Želite napraviti karticu')+#13#13+
                       PrevedenTekst('  Gost    : ')+ImeGosta+#13+
                       PrevedenTekst('  Soba    : ')+IntToStr(Soba_new)+#13
            else
              Tekst := PrevedenTekst('Potrditev programiranja kartice - zapestnica?')+#13#13+
                       PrevedenTekst('  Gost    : ')+ImeGosta+#13+
                       PrevedenTekst('  Soba    : ')+IntToStr(Soba_new)+#13;
            K2 := true;
          end
          else if PisiGantner_prm then begin
            if Prevedi_prm then
              Tekst := PrevedenTekst('Potrditev programiranja kartice - zapestnica?')+#13#13+
                       PrevedenTekst('  Gost    : ')+ImeGosta+#13+
                       PrevedenTekst('  Soba    : ')+IntToStr(Soba_new)+#13
            else
              Tekst := PrevedenTekst('Potrditev programiranja kartice - zapestnica?')+#13#13+
                       PrevedenTekst('  Gost    : ')+ImeGosta+#13+
                       PrevedenTekst('  Soba    : ')+IntToStr(Soba_new)+#13;
            K2 := true;
          end
          else begin
            if MetraXML_prm then begin
              Tekst := PrevedenTekst('Potrditev programiranja kartice - zapestnica?')+#13#13+
                       PrevedenTekst('  Gost    : ')+ImeGosta+#13+
                       PrevedenTekst('  Soba    : ')+IntToStr(Soba_new)+#13;
              K2 := true;
            end
            else if Prevedi_prm then
              Tekst := PrevedenTekst('Želite napraviti karticu (kljuè sobe)')+#13#13+
                       PrevedenTekst('  Gost    : ')+ImeGosta+#13+
                       PrevedenTekst('  Soba    : ')+IntToStr(Soba_new)+#13
            else
              Tekst := PrevedenTekst('Potrditev programiranja kartice (kljuè sobe)?')+#13#13+
                       PrevedenTekst('  Gost    : ')+ImeGosta+#13+
                       PrevedenTekst('  Soba    : ')+IntToStr(Soba_new)+#13;
            K1 := true;
          end;

          if PisiGantner_prm {OR PisiOnity_prm} then
            OK := MessageDlg(PrevedenTekst(Tekst),mtConfirmation,[mbYes,mbNo],0)=mrYes
          else if PisiMetra_prm then
            OK := frmPotrdiBox.PotrdiIzbiro(1,Tekst, Invalid,Bazen)
          else
            OK := false;

          if OK then begin
            dmKartPrij.Query('select ST_KARTICE,KART_AI,IMEGOSTA from KARTPRIJ where PRIJAVA_ID='+IntToStr(Prijava),'DBRECEPC');
            if not dmKartPrij.Prazno then begin
              StCard := dmKartPrij.SQL.FieldByName('KART_AI').AsInteger;
              Gost_idKP := dmKartPrij.SQL.FieldByName('ST_KARTICE').AsString;
              ImeGostaKP := dmKartPrij.SQL.FieldByName('IMEGOSTA').AsString;
            end
            else begin
              StCard := 0;
              Gost_idKP := FloatToStr(Gost_id);
              ImeGostaKP := ImeGosta;
            end;

            if PisiGantner_prm then
              ObdelajGANTNER(3, StCard, M_Access, Obrat, Soba_new, 0, Prijava, Gost_idKP, ImeGostaKP, DatumOd, DatumDo, M_H_OK,M_A_OK, M_A_UraDo, '')
            {else if PisiOnity_prm then
              PisiOnity(2, StCard, M_Access, Obrat, Soba_new, Prijava, Gost_idKP, ImeGostaKP, DatumOd, DatumDo, Gost_idKP)}
            else if Metra_ocx_prm then
              PisiMETRA_OCX(2, StCard, {'ROS',false,} M_Access, Obrat, Soba_new, Prijava, Gost_idKP, ImeGostaKP, DatumOd, DatumDo, M_H_OK,M_A_OK, M_A_UraDo, Invalid, 0)
            else
              PisiMETRA(2, StCard, {'ROS',false,} M_Access, Obrat, Soba_new, Prijava, Gost_idKP, ImeGostaKP, DatumOd, DatumDo);

            Result := true;
          end
          else
            K2 := false;
        end;
      end;

    end;
  except
  end;
end;

procedure ProgramirajKartoMetra(Obrat, Prijava, Access_DS : LongInt; M_A_UraDo_DS : TDateTime);
var
  StCard,CenikAi,Soba : LongInt;
  DatumOd,DatumDo : TDateTime;
  Gost_idKP,ImeGostaKP, Tekst : string;
  M_Access : Integer;
  M_H_OK,M_A_OK, Invalid,Bazen : boolean;
  M_A_UraDo : TDateTime;
begin
  Bazen := true;

  try
// Igor 25.11.2013 >>
  if PisiMetra_prm OR PisiVCV_Metra_prm OR PisiSALTO_prm OR PisiGantner_prm {OR PisiOnity_prm} then begin
// Igor 25.11.2013 <<
    dmKartPrij.Query('select ST_KARTICE,KART_AI,IMEGOSTA,CENIK_AI,PROSTOR_ID,DAT_PRI,DAT_ODH '+
                      ' from KARTPRIJ where PRIJAVA_ID='+IntToStr(Prijava),'DBRECEPC');
    if not dmKartPrij.Prazno then begin
      StCard := dmKartPrij.SQL.FieldByName('KART_AI').AsInteger;
      Gost_idKP := dmKartPrij.SQL.FieldByName('ST_KARTICE').AsString;
      ImeGostaKP := dmKartPrij.SQL.FieldByName('IMEGOSTA').AsString;
      CenikAi := dmKartPrij.SQL.FieldByName('CENIK_AI').AsInteger;
      Soba := dmKartPrij.SQL.FieldByName('PROSTOR_ID').AsInteger;
      DatumOd := dmKartPrij.SQL.FieldByName('DAT_PRI').AsDateTime;
      DatumDo := dmKartPrij.SQL.FieldByName('DAT_ODH').AsDateTime;

      if dmKartPrij.PodajAccessStoritve(Obrat,Soba, CenikAi,Prijava, M_H_OK,M_A_OK, M_Access, M_A_UraDo) then begin

        if M_Access = 0 then
          M_Access := ACCESS_prm;

        if PisiVCV_Metra_prm then begin
          PrenosStKart_metra(StCard, Obrat,Soba, Prijava,ImeGostaKP, '', DatumOd, DatumDo, Access_DS {M_Access},Invalid, M_A_UraDo_DS {M_A_UraDo}, false);

          if Prevedi_prm then
            Tekst := PrevedenTekst('Želite napraviti karticu')+#13#13+
                     PrevedenTekst('  Gost    : ')+ImeGostaKP+#13+
                     PrevedenTekst('  Soba    : ')+IntToStr(Soba)+#13
          else
            Tekst := PrevedenTekst('Potrditev programiranja kartice - zapestnica?')+#13#13+
                     PrevedenTekst('  Gost    : ')+ImeGostaKP+#13+
                     PrevedenTekst('  Soba    : ')+IntToStr(Soba)+#13;
        end
        else if PisiGantner_prm then begin
          if Prevedi_prm then
            Tekst := PrevedenTekst('Potrditev programiranja kartice - zapestnica?')+#13#13+
                     PrevedenTekst('  Gost    : ')+ImeGostaKP+#13+
                     PrevedenTekst('  Soba    : ')+IntToStr(Soba)+#13
          else
            Tekst := PrevedenTekst('Potrditev programiranja kartice - zapestnica?')+#13#13+
                     PrevedenTekst('  Gost    : ')+ImeGostaKP+#13+
                     PrevedenTekst('  Soba    : ')+IntToStr(Soba)+#13;
        end
        else begin
          if MetraXML_prm then
            Tekst := PrevedenTekst('Potrditev programiranja kartice - zapestnica?')+#13#13+
                     PrevedenTekst('  Gost    : ')+ImeGostaKP+#13+
                     PrevedenTekst('  Soba    : ')+IntToStr(Soba)+#13
          else if Prevedi_prm then
            Tekst := PrevedenTekst('Želite napraviti karticu (kljuè sobe)')+#13#13+
                     PrevedenTekst('  Gost    : ')+ImeGostaKP+#13+
                     PrevedenTekst('  Soba    : ')+IntToStr(Soba)+#13
          else
            Tekst := PrevedenTekst('Potrditev programiranja kartice (kljuè sobe)?')+#13#13+
                     PrevedenTekst('  Gost    : ')+ImeGostaKP+#13+
                     PrevedenTekst('  Soba    : ')+IntToStr(Soba)+#13;
        end;


        if PisiGantner_prm then begin
          if MessageDlg(PrevedenTekst(Tekst),mtConfirmation,[mbYes,mbNo],0)=mrYes then
            ObdelajGANTNER(3, StCard, M_Access, Obrat, Soba, 0, Prijava, Gost_idKP, ImeGostaKP, DatumOd, DatumDo, M_H_OK,M_A_OK, M_A_UraDo, '');

        end
// Igor 25.11.2013 >>
        {else if PisiOnity_prm then begin
          if MessageDlg(PrevedenTekst(Tekst),mtConfirmation,[mbYes,mbNo],0)=mrYes then
            PisiOnity(3, StCard, M_Access, Obrat, Soba, Prijava, Gost_idKP, ImeGostaKP, DatumOd, DatumDo, Gost_idKP)
        end}
// Igor 25.11.2013 >>

        else if PisiMetra_prm AND PisiMetraOCX_XML_prm AND MetraXML_prm then begin

          Tekst := PrevedenTekst('Želite napraviti karticu (kljuè sobe)')+#13#13+
                     PrevedenTekst('  Gost    : ')+ImeGostaKP+#13+
                     PrevedenTekst('  Soba    : ')+IntToStr(Soba)+#13;
          if frmPotrdiBox.PotrdiIzbiro(1,Tekst, Invalid,Bazen) then
            PisiMETRA_OCX(2, StCard, {'ROS',false,} M_Access, Obrat, Soba, Prijava, Gost_idKP, ImeGostaKP, DatumOd, DatumDo, M_H_OK,M_A_OK, M_A_UraDo, Invalid, 1);

          Tekst := PrevedenTekst('Potrditev programiranja kartice - zapestnica?')+#13#13+
                   PrevedenTekst('  Gost    : ')+ImeGostaKP+#13+
                   PrevedenTekst('  Soba    : ')+IntToStr(Soba)+#13;
          if frmPotrdiBox.PotrdiIzbiro(1,Tekst, Invalid,Bazen) then
            PisiMETRA_OCX(2, StCard, {'ROS',false,} M_Access, Obrat, Soba, Prijava, Gost_idKP, ImeGostaKP, DatumOd, DatumDo, M_H_OK,M_A_OK, M_A_UraDo, Invalid, 2);
        end

        else if (not PisiSALTO_prm) AND (not PisiVCV_Metra_prm) then begin
          if frmPotrdiBox.PotrdiIzbiro(1,Tekst, Invalid,Bazen) then begin

            if Metra_ocx_prm then
              PisiMETRA_OCX(2, StCard, {'ROS',false,} M_Access, Obrat, Soba, Prijava, Gost_idKP, ImeGostaKP, DatumOd, DatumDo, M_H_OK,M_A_OK, M_A_UraDo, Invalid, 2)
            else
              PisiMETRA(2, StCard, {'ROS',false,} M_Access, Obrat, Soba, Prijava, Gost_idKP, ImeGostaKP, DatumOd, DatumDo);

          end;
        end;


      end;
    end;
  end;
  except
  end;
end;

procedure ProgramirajDnevnoKartoMetra(Obrat,Prijava, Access : LongInt;
                                      DatumOd,DatumDo : TDateTime;
                                      M_H_OK,M_A_OK : boolean; M_A_UraDo : TDateTime);


  procedure ObdelajSALTO_Metra;
  var
    StCard : string;

    function CitajKartico : boolean;
    var msg,rezultat : TSALTOMsg_LT;
    begin
      result := false;

      msg := TSALTOMsg_LT.Create(prm_SALTO_ENCODER,'R');
      rezultat := TSALTOMsg_LT(modulSALTO.PosljiSaltoCommand(msg));

      if(rezultat <> nil) then
      begin
        if(rezultat.Odgovor <> nil) then
        begin
          if(rezultat.Odgovor.IsError) then
          begin
            ShowMessage(rezultat.Odgovor.ErrorMsg);
          end
          else begin
            StCard := rezultat.Odgovor.SerijskaStevilkaKartice;
            result := true;
          end;
        end;
      end;
    end;

  begin
    if (Prijava<>0) AND
       (MessageDlg(PrevedenTekst('Uporaba obstojeèe gostove kartice?'),mtConfirmation,[mbYes,mbNo],0)=mrYes) then

      PrenosStKart_metra(0, Obrat, 0, Prijava,'', '', DatumOd, DatumDo, Access,false, M_A_UraDo, false)

    else begin

      if CitajKartico then
        PrenosStKart_metra(0, Obrat, 0, 0,'', StCard, DatumOd, DatumDo, Access,false, M_A_UraDo, false);

    end;
  end;



begin
  if PisiSALTO_prm AND PisiVCV_Metra_prm then begin

    ObdelajSALTO_Metra;

  end
  else if MetraZapestnicaRFID_prm AND PisiVCV_Metra_prm then begin

    if (Prijava<>0) AND
       (MessageDlg(PrevedenTekst('Uporaba obstojeèe gostove kartice?'),mtConfirmation,[mbYes,mbNo],0)=mrYes) then

      PrenosStKart_metra(0, Obrat, 0, Prijava,'', '', DatumOd, DatumDo, Access,false, M_A_UraDo, false)
    else
      PrenosStKart_metra(0, Obrat, 0, 0,'', '', DatumOd, DatumDo, Access,false, M_A_UraDo, false);

  end
  else if Recepcija_prm='DELFIN' then begin

      if (Prijava<>0) AND PisiVCV_Metra_prm AND
         (MessageDlg(PrevedenTekst('Uporaba obstojeèe gostove kartice?'),mtConfirmation,[mbYes,mbNo],0)=mrYes) then

        PrenosStKart_metra(0, Obrat, 0, Prijava,'', '', DatumOd, DatumDo, Access,false, M_A_UraDo, false)

      else begin
        if PisiMetra_prm OR MetraDnevna_prm then begin

            if Metra_ocx_prm then
              PisiMETRA_OCX(3, 0, {'ROS',false,} Access, Obrat, 0, 0, '0', 'Dnevni gost', DatumOd, DatumDo, M_H_OK,M_A_OK, M_A_UraDo, false, 0)
            else
              PisiMETRA(3, 0, {'ROS',false,} Access, Obrat, 0, 0, '0', '', DatumOd, DatumDo);

          end
      end;

  end
  else if (Prijava<>0) AND PisiVCV_Metra_prm then begin

    PrenosStKart_metra(0, Obrat, 0, Prijava,'', '', DatumOd, DatumDo, Access,false, M_A_UraDo, false)

  end
  else if PisiMetra_prm OR MetraDnevna_prm then begin

    if Metra_ocx_prm then
      PisiMETRA_OCX(3, 0, {'ROS',false,} Access, Obrat, 0, 0, '0', 'Dnevni gost', DatumOd, DatumDo, M_H_OK,M_A_OK, M_A_UraDo, false, 0)
    else
      PisiMETRA(3, 0, {'ROS',false,} Access, Obrat, 0, 0, '0', '', DatumOd, DatumDo);

  end
  else if PisiKonica_prm then begin
    ObdelajKonica(3, 0, Access, Obrat, 0, 0, 0, '', DatumOd, DatumDo);
  end
  else if PisiGantner_prm then begin
    ObdelajGANTNER(3, 0, Access, Obrat, 0, 0, 0, '0', '', DatumOd, DatumDo, M_H_OK,M_A_OK, M_A_UraDo, '');
  end;
end;



function SpremeniGostaTipKartPrijOK(Prijava : LongInt; Tip_K : string) : boolean;
begin
  Result := false;
  try
    if Tip_K='X' then
      dmKartPrij.Exec('update KARTPRIJ set TIP_KART='+#39+Tip_K+#39+
                      ' where TIP_KART<>'+#39+'X'+#39+
                      '   and PRIJAVA_ID='+IntToStr(Prijava),'DBRECEPC')
    else
      dmKartPrij.Exec('update KARTPRIJ set TIP_KART=coalesce(TIP_KART_STOP,'+#39+Tip_K+#39+')'+
                      ' where TIP_KART<>'+#39+'X'+#39+
                      '   and PRIJAVA_ID='+IntToStr(Prijava),'DBRECEPC');

    Result := true;
  except
  end;

  if (PisiDataPan_prm OR PisiProTrade_prm OR PisiOnity_prm) AND (Tip_K='X') then begin
// storno prijave
    OdjavaKartice(Prijava);
  end;
end;

function BrisiGostaKartPrijOK(Prijava : LongInt) : boolean;
begin
  Result := false;
  try
    dmKartPrij.Exec('delete KARTPRIJ where PRIJAVA_ID='+IntToStr(Prijava),'DBRECEPC');
    Result := true;
  except
  end;
end;

{-----------------------------------------------------------------}

procedure TdmKartPrij.TCtimeout(Sender:Tobject);
begin
  timeout := true;
end;

function KarticaNiOK(K : string) : boolean;
begin
  Result := false;

  Result := UstrznaKartica_prm and (copy(K,1,2) = '08');
end;

function ObdelajVCVision(ID : byte; KartAI : LongInt;
                          ObratId,Soba_old,Soba_new : LongInt; Prijava : LongInt; ImeGosta : string;
                          DatumOd,DatumDo : TDateTime; StCard : String) : boolean;
var
  Duplikat, DnevPocitek, OK : boolean;
  Iti_gost : integer;
  Priimek,Ime, StK, VCV_TipKarte : string;
  Soba : word;
  Sobe : ArrayOfString;
  TC : TTimer;


  function ObstajaVecGostovVSobi : boolean;
  var
    N,I,Z : integer;
  begin
    Result := false;
    N := 0;
    I := 0;
    Z := 0;

    if VisionOnline_prm then begin

      dmKartPrij.Query('select PRIJAVA_ID,IMEGOSTA,DAT_PRI,DAT_ODH from KARTPRIJ' +
                       ' where PROSTOR_ID='+IntToStr(Soba)+
                         ' and OBRAT_ID='+IntToStr(ObratId)+
                         ' and PRIJAVA_ID<>'+FloatToStr(Prijava)+
                         ' and (TIP_KART='+#39'R'+#39+' OR TIP_KART='+#39'S'+#39+' OR TIP_KART='+#39'Q'+#39+' OR TIP_KART='+#39'P'+#39+' OR TIP_KART='+#39'O'+#39+' OR TIP_KART='+#39'Y'+#39+')', 'DBRECEPC');

      while (not dmKartPrij.SQL.Eof) AND
            {(dmKartPrij.SQL.FieldByName('PRIJAVA_ID').AsInteger=Prijava) AND}
            (dmKartPrij.SQL.FieldByName('DAT_ODH').AsDateTime<=Int(DatumOd)) do
        dmKartPrij.SQL.Next;

      if (not dmKartPrij.SQL.Eof) AND
         {(dmKartPrij.SQL.FieldByName('PRIJAVA_ID').AsInteger<>Prijava) AND}
         (dmKartPrij.SQL.FieldByName('DAT_ODH').AsDateTime>Int(DatumOd)) then
        Result := true;

    end
    else begin

      dmKartPrij.Query('select PRIJAVA_ID,IMEGOSTA,DAT_PRI,DAT_ODH,ZAC_SALDO from KARTPRIJ' +
                       ' where PROSTOR_ID='+IntToStr(Soba)+
                         ' and OBRAT_ID='+IntToStr(ObratId)+
  //                       ' and PRIJAVA_ID<>'+FloatToStr(Prijava)+
                         ' and DAT_ODH > ' + FormatSQLDate(DatumOd)+
                         ' and DAT_ODH >= ' + FormatSQLDate(DatumDo)+
                         ' and (TIP_KART='+#39'R'+#39+' OR TIP_KART='+#39'S'+#39+' OR TIP_KART='+#39'Q'+#39+' OR TIP_KART='+#39'P'+#39+' OR TIP_KART='+#39'O'+#39+' OR TIP_KART='+#39'Y'+#39+')'+
                         ' order by KART_AI', 'DBRECEPC');

      while (not dmKartPrij.SQL.Eof) do begin

        Inc(N);
        if (dmKartPrij.SQL.FieldByName('PRIJAVA_ID').AsInteger=Prijava) then begin
          I := N;
          Z := dmKartPrij.SQL.FieldByName('ZAC_SALDO').AsInteger;
        end;

        dmKartPrij.SQL.Next;
      end;

      if (not VisionOnline_prm) AND (VCV_Skupina2_prm <> '') then begin
        if (Z=0) OR (Z>3) then begin
          Iti_gost := 1;
          Result := true;
        end
        else begin
          Iti_gost := Z;
          Result := false;
        end;

      end
      else begin
        Iti_gost := 1;
        Result := N>1;
      end;
    end;

  end;

  function JeVezanaSoba : boolean;
  begin
    Result := false;

    if VCV_VezanaSoba_prm then begin

      dmKartPrij.Query('select PROSTOR_ID, VEZANA from PROSTOR ' +
                       ' where PROSTOR_ID='+IntToStr(Soba)+
                         ' and OBRAT_ID='+IntToStr(ObratId), 'DBRECEPC');
      if (not dmKartPrij.Prazno) AND
         (dmKartPrij.SQL.FieldByName('PROSTOR_ID').AsInteger = Soba) AND
         (dmKartPrij.SQL.FieldByName('VEZANA').AsInteger = 1) then
        Result := true;
    end;

  end;

  procedure ZapisiKronologijo;
  var
    Opis,Kartica : string;
  begin
    try
      case ID of
        0 : Opis := 'KARTICA - PREDPRIJAVA';
        1 : Opis := 'KARTICA - PRIJAVA';
        2 : Opis := 'KARTICA - PONOVNA PRIJAVA';
        3 : Opis := 'KARTICA - DNEVNA';
        4 : Opis := 'KARTICA - STORNO';
      end;

      if StK<>'' then
        Kartica := ' -K:'+StK
      else
        Kartica := ' -Ni poslana številka kartice';

      Opis := Opis + Kartica {' -K:'+StK{StCard}+' P:'+FloatToStr(Prijava)+' -'+copy(ImeGosta,1,30) +
                     ' -Soba:'+IntToStr(Soba)+' '+FormatDateTime('dd.mm',DatumOd)+
                                               '-'+FormatDateTime('dd.mm',DatumDo);
      dmKronologija.VpisiKronologijo(ObratId,TekocaOseba,now,Opis);
    except
    end;
  end;

  procedure CheckOut_stariGosti;
  begin
    dmKartPrij.Query('select KART_AI, PRIJAVA_ID, IMEGOSTA, DAT_PRI, DAT_ODH, ZAC_SALDO from KARTPRIJ' +
                       ' where PROSTOR_ID='+IntToStr(Soba)+
                         ' and OBRAT_ID='+IntToStr(ObratId)+
  //                       ' and PRIJAVA_ID<>'+FloatToStr(Prijava)+
                         ' and DAT_PRI <= ' + FormatSQLDate(DatumOd)+
                         ' and DAT_ODH > ' + FormatSQLDate(DatumOd)+
                         ' and DAT_ODH < ' + FormatSQLDate(DatumDo)+
                         ' and (TIP_KART='+#39'R'+#39+' OR TIP_KART='+#39'S'+#39+' OR TIP_KART='+#39'Q'+#39+' OR TIP_KART='+#39'P'+#39+' OR TIP_KART='+#39'O'+#39+' OR TIP_KART='+#39'Y'+#39+')'+
                         ' order by KART_AI', 'DBRECEPC');

    while (not dmKartPrij.SQL.Eof) do begin

      VC.CheckOut(IntToStr(Soba), IntToStr(dmKartPrij.SQL.FieldByName('KART_AI').AsInteger));

      dmKartPrij.SQL.Next;
    end;
  end;

  procedure ZapisiSobeArray(NizSob : string);
  var
    Soba : string;
    I : integer;
  begin
    I := 0;
    repeat
      if Pos(',',NizSob)<>0 then
        Soba := Copy(NizSob,1,Pos(',',NizSob)-1)
      else
        Soba := NizSob;

      Inc(I);
      SetLength(Sobe,I);
      Sobe[I-1] := Soba;

      if Pos(',',NizSob)<>0 then
        NizSob := Copy(NizSob,Pos(',',NizSob)+1, Length(NizSob))
      else
        NizSob := '';
    until NizSob='';
  end;

begin
  Result := false;

  if ID=2 then  { premestitev }
    Soba := Soba_new
  else
    Soba := Soba_old;

  VCV_TipKarte := '';
  if JeVezanaSoba then begin
    repeat
      VCV_TipKarte := ListaSkupin_VezanaSoba(Soba,ObratId);
    until VCV_TipKarte<>'';

    ZapisiSobeArray(VCV_TipKarte);

//    SetLength(Sobe,2);
//    Sobe[0] := IntToStr(Soba);
//    Sobe[1] := IntToStr(Soba);

  end
  else begin
    VCV_TipKarte := VCV_TipKarte1_prm;

    SetLength(Sobe,1);
    Sobe[0] := IntToStr(Soba);
  end;


  Duplikat := ObstajaVecGostovVSobi;

  DnevPocitek := false;
  if (Frac(DatumOd)<>0) AND (Frac(DatumDo)<>0) then begin
    DnevPocitek := true;
  end
  else begin
    if (Int(DatumOd) > Date) OR
       ((ID in [0,1]) AND (not MetraCheckInTakoj)) then
      DatumOd := Int(DatumOd) + EncodeTime(MetraStartUra, 0, 0, 0)
    else
      DatumOd := Int(DatumOd) + Frac(Time);  {EncodeTime(13, 0, 0, 0);}
    DatumDo := Int(DatumDo) + EncodeTime(MetraStopUra, MetraStopMin, 0, 0);
  end;


  dmGosti.RazbijPiimekImeGosta(ImeGosta, Priimek,Ime);
  if Priimek='' then
    Priimek:=' ';
  if Ime='' then
    Ime:=' ';

  Priimek:=Copy(Priimek,1,15);
  Ime:=Copy(Ime,1,15);

  {if ObvezenGost_prm then
    M_Gost := lGostID_M
  else
    M_Gost := lImeGosta_M;}

  try
    OK := false;

    if VisionOnline_prm then begin

      repeat
        if VisionArraySob_prm then
          OK := frmKomunikacija.PisiVISION2(ID, Sobe, Duplikat, DatumOd, DatumDo, StK)
        else
          OK := frmKomunikacija.PisiVISION(ID, Soba, Duplikat, DatumOd, DatumDo, StK);

        if OK then begin

          if (ID<>4) then begin

            if (StK<>'') AND KarticaNiOK(StK) then begin
              SplosnaNapaka('Neustrezna kartica, izloèite jo iz uporabe!');
              OK := false;
              Result := false;
            end
            else if (StK<>'') then begin
              dmKartprij.RazveljaviKartico(1, StK);
              dmKartPrij.Exec('update KARTPRIJ set ST_KARTICE = ' + #39+StK+#39+
                              ' where KART_AI = ' + IntToStr(KartAI),'DBRECEPC');
              Result := true;
            end
            else begin
              SplosnaNapaka('Postaja ni poslala številke kartice. Preveri napako!');
              OK := false;
              Result := false;
            end;
          end
          else
            Result := true;

        end
        else
          Result := false;

        {if MetraLog_prm then
          ZapisiV_LOG;}
        if OK then
          ZapisiKronologijo

        else if not OK then
          OK := MessageDlg(PrevedenTekst('Pri programiranju kartice je prišlo do napake ! ')+#13#13+
                           PrevedenTekst('Ali ponovim postopek programiranja kartice?'),mtWarning,[mbYes,mbNo],0)=mrNo;

      until OK;
    end

    else begin
      repeat

        VC.data.generic:='generic';
        VC.data.track1:= '';
        VC.data.track2:= '';
        case Iti_gost of
          1 : begin
                VC.skupina:= VCV_Skupina1_prm;
                VC.tipKarte:= VCV_TipKarte;  //VCV_TipKarte1_prm;
              end;
          2 : begin
                VC.skupina:= VCV_Skupina2_prm;
                VC.tipKarte:= VCV_TipKarte2_prm;
              end;
          3 : begin
                VC.skupina:= VCV_Skupina3_prm;
                VC.tipKarte:= VCV_TipKarte3_prm;
              end;
        end;


        if VCV_FirstStorno_prm AND
           ( ((ID = 0)) OR
             ((ID = 1) AND ((DatumOd > Now))) ) then
          CheckOut_stariGosti;
        {if VCV_FirstStorno_prm AND
           ( ((ID = 0)) OR
             ((ID = 1) AND ((DatumOd > Now) OR Duplikat)) OR
             ((ID = 2) AND Duplikat) ) then
          CheckOut_stariGosti;}

        VC.VC_KONEC := false;
        case ID of
          0 : {if Duplikat then
                OK := VC.AddGuest(IntToStr(Soba), DatumOd, DatumDo, Ime, Priimek, StCard)
              else}
              OK := VC.PreCheckIn(IntToStr(Soba), DatumOd, DatumDo, Ime, Priimek, StCard);
          1 : begin
                if DatumOd > Now{Date} then
                  OK := VC.PreCheckIn(IntToStr(Soba), DatumOd, DatumDo, Ime, Priimek, StCard)

                else if Duplikat then
                  OK := VC.AddGuest(IntToStr(Soba), DatumOd, DatumDo, Ime, Priimek, StCard)
                else
                  OK := VC.CheckIn(IntToStr(Soba), DatumOd, DatumDo, Ime, Priimek, StCard);
              end;
         { 2 : if Soba_old<>Soba_new then begin
                if Duplikat then
                  OK := VC.AddGuest(IntToStr(Soba), DatumOd, DatumDo, Ime, Priimek, StCard)
                else
                  OK := VC.CheckIn(IntToStr(Soba), DatumDo, Ime, Priimek, StCard);
              end
              else begin
                OK := VC.ChangeGuestStatus(IntToStr(Soba), DatumOd, DatumDo, Ime, Priimek, StCard);
              end;}
          2 : begin
  //              OK := VC.CheckOut(IntToStr(Soba_old), StCard);
                OK := true;
                if OK then begin
                  if Duplikat then
                    OK := VC.AddGuest(IntToStr(Soba), DatumOd, DatumDo, Ime, Priimek, StCard)
                  else
                    OK := VC.CheckIn(IntToStr(Soba), DatumOd, DatumDo, Ime, Priimek, StCard);
                end;
              end;
          4 : OK := VC.CheckOut(IntToStr(Soba), '');
          //4 : OK := VC.CheckOut(IntToStr(Soba), StCard);
        end;

        if OK then begin

          StK := '';
          if (not ObvezenGost_prm) AND ChechCardId_prm AND (ID<>4) then begin

            OK := false;
            frmDelamPozor.PrikazOpozorilo('  Èakam na številko kartice ','Èakam...');
            timeout := false;
            TC := Ttimer.create(Application);
            TC.Interval := 20000;
            TC.OnTimer := dmKartPrij.TCtimeout;
            TC.Enabled := true;

            while (VC.VC_KONEC=false) AND (not timeout) do begin
              Application.ProcessMessages;
              Sleep(100);
            end;

  // Igor 16.05.2017 >>
            if VC.VC_KONEC then
  // Igor 16.05.2017 <<
              StK := VC.CardId;
  {          while (length(StK)=0) and (not timeout) do begin
              Application.ProcessMessages;
              Sleep(100);
              StK := VC.CardId;
            end; }
            TC.Free;
            frmDelamPozor.Close;


            if (StK<>'') AND KarticaNiOK(StK) then begin
              SplosnaNapaka('Neustrezna kartica, izloèite jo iz uporabe!');
              OK := false;
              Result := false;
            end
            else if (not ObvezenGost_prm) AND (StK<>'') then begin
              try
                dmKartprij.RazveljaviKartico(1, StK);
                dmKartPrij.Exec('update KARTPRIJ set ST_KARTICE = ' + #39+StK+#39+
                                ' where KART_AI = ' + IntToStr(KartAI),'DBRECEPC');
                OK := true;
                Result := true;
              except
                on E:exception do begin
                  OK := false;
                  Result := false;
                  showmessage('NAPAKA ' + E.message);
                  dmKronologija.VpisiKronologijo(ObratId,TekocaOseba,now,
                                'NAPAKA VCV ' + ' -K:'+StK{StCard}+' P:'+FloatToStr(Prijava)+' -'+copy(ImeGosta,1,30) +
                                                ' -Soba:'+IntToStr(Soba)+' '+FormatDateTime('dd.mm',DatumOd)+
                                                '-'+FormatDateTime('dd.mm',DatumDo)+ ' - ' + E.message);
                end;
              end;
            end
            else begin
              SplosnaNapaka('VingCard postaja ni poslala številke kartice. Preveri napako!');
              OK := false;
              Result := false;
            end;
          end
          else
            Result := true;

  //        if OK then
            ZapisiKronologijo;

        end
        else
          Result := false;


        {if MetraLog_prm then
          ZapisiV_LOG;}

        if not OK then
          {OK := MessageDlg('Pri programiranju kartice je prišlo do napake (koda: '+IntToStr(Status)+' )! '+#13#13+}
          OK := MessageDlg(PrevedenTekst('Pri programiranju kartice je prišlo do napake ! ')+#13#13+
                           PrevedenTekst('Ali ponovim postopek programiranja kartice?'),mtWarning,[mbYes,mbNo],0)=mrNo;

      until OK;
    end;

  except
  end;
end;

function ObdelajSALTO(ID : byte; KartAI : LongInt;
                          ObratId,Soba_old,Soba_new : LongInt; Prijava : LongInt; ImeGosta : string;
                          DatumOd,DatumDo : TDateTime; StCard : String) : boolean;
var
  Duplikat, DnevPocitek, OK : boolean;
  Priimek,Ime, StK : string;
  Soba : word;
  OznakaSobe : string;

  function ObstajaVecGostovVSobi : boolean;
  begin
    Result := false;


    dmKartPrij.Query('select PRIJAVA_ID,IMEGOSTA,DAT_PRI,DAT_ODH from KARTPRIJ' +
                     ' where PROSTOR_ID='+IntToStr(Soba)+
                       ' and OBRAT_ID='+IntToStr(ObratId)+
                       ' and PRIJAVA_ID<>'+FloatToStr(Prijava)+
                       ' and (TIP_KART='+#39'R'+#39+' OR TIP_KART='+#39'S'+#39+' OR TIP_KART='+#39'Q'+#39+' OR TIP_KART='+#39'P'+#39+' OR TIP_KART='+#39'O'+#39+' OR TIP_KART='+#39'Y'+#39+')', 'DBRECEPC');

    while (not dmKartPrij.SQL.Eof) AND
          {(dmKartPrij.SQL.FieldByName('PRIJAVA_ID').AsInteger=Prijava) AND}
          (dmKartPrij.SQL.FieldByName('DAT_ODH').AsDateTime<=Int(DatumOd)) do
      dmKartPrij.SQL.Next;

    if (not dmKartPrij.SQL.Eof) AND
       {(dmKartPrij.SQL.FieldByName('PRIJAVA_ID').AsInteger<>Prijava) AND}
       (dmKartPrij.SQL.FieldByName('DAT_ODH').AsDateTime>Int(DatumOd)) then
      Result := true;

  end;

  function JeVezanaSoba : boolean;
  begin
    Result := false;

    if VCV_VezanaSoba_prm then begin

      dmKartPrij.Query('select PROSTOR_ID, VEZANA from PROSTOR ' +
                       ' where PROSTOR_ID='+IntToStr(Soba)+
                         ' and OBRAT_ID='+IntToStr(ObratId), 'DBRECEPC');
      if (not dmKartPrij.Prazno) AND
         (dmKartPrij.SQL.FieldByName('PROSTOR_ID').AsInteger = Soba) AND
         (dmKartPrij.SQL.FieldByName('VEZANA').AsInteger = 1) then
        Result := true;
    end;

  end;

  procedure ZapisiKronologijo;
  var
    Opis : string;
  begin
    try
      case ID of
        0 : Opis := 'KARTICA - PREDPRIJAVA';
        1 : Opis := 'KARTICA - PRIJAVA';
        2 : Opis := 'KARTICA - PONOVNA PRIJAVA';
        3 : Opis := 'KARTICA - DNEVNA';
        4 : Opis := 'KARTICA - STORNO';
      end;

      Opis := Opis + ' -K:'+StK{StCard}+' P:'+FloatToStr(Prijava)+' -'+copy(ImeGosta,1,30) +
                     ' -Soba:'+IntToStr(Soba)+' '+FormatDateTime('dd.mm',DatumOd)+
                                               '-'+FormatDateTime('dd.mm',DatumDo);
      dmKronologija.VpisiKronologijo(ObratId,TekocaOseba,now,Opis);
    except
    end;
  end;

(*  function OznakaHotel : string;
  var
    Params : array[0..0] of Variant;
  begin
    Result := '';
    Params[0] := Globals.TekociObrat;
    dmSQL.QueryPrm('select Replace(POD_NAZIV,'' '',''_'') NAZIV from STR_MESTO where STR_MESTO_ID=:Obrat ', 'dbRecepc', Params);
    if not dmSQL.Prazno then
      Result := dmSQL.SQL.FieldByName('NAZIV').AsString;
  end;

  function OznakaSobe : string;
  begin
//  'HGOLF_101'  2101_HOTEL_AJDA

    Result := OznakaHotel+'_'+IntToStr(Soba);
//    Result := IntToStr(Soba)+'_'+OznakaHotel;
  end;  *)

  function Oznaka_Sobe(S_id,O_id : integer) : string;
  var
    Params : array[0..1] of Variant;
  begin
    Result := '';
    Params[0] := O_id;
    Params[1] := S_id;
    dmSQL.QueryPrm('select OZNAKA_KLJUC from PROSTOR WHERE OBRAT_ID=:Obrat and PROSTOR_ID=:Soba ', 'dbRecepc', Params);
    if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('OZNAKA_KLJUC').AsString<>'') then
      Result := dmSQL.SQL.FieldByName('OZNAKA_KLJUC').AsString
    else
      Result := IntToStr(S_id);
  end;

  function CheckIn : boolean;
  var msg,rezultat : TSALTOMsg_CN;
  begin
    result := false;

    msg := TSALTOMsg_CN.Create(prm_SALTO_ENCODER,'E',OznakaSobe);
//    msg.SecondRoom := ed_cn_room2.Text;
//    msg.ThirdRoom := ed_cn_room3.Text;
//    msg.FourthRoom := ed_cn_room4.Text;
//    msg.AuthorisationsGranted := ed_cn_authgranted.Text;
//    msg.AuthorisationsDenied := ed_cn_authdenied.Text;
    if DatumOd < DatumDo then begin
      msg.Card_Start := DatumOd;
      msg.Card_End := DatumDo;
    end;
//    msg.OperatorData := ed_cn_Operator.Text;
//    msg.Track1Data := ed_cn_Track1Data.Text;
//    msg.Track2Data := ed_cn_Track2Data.Text;
//    msg.Track3Data := ed_cn_Track3Data.Text;
//    msg.NumCopies := StrToInt(cn_ed_NumCopies.Text);
    msg.ReturnCardSerialNumber := 1;

    rezultat := TSALTOMsg_CN(modulSALTO.PosljiSaltoCommand(msg));

    if(rezultat <> nil) then
    begin
      if(rezultat.Odgovor <> nil) then
      begin
        if(rezultat.Odgovor.IsError) then
        begin
          ShowMessage(rezultat.Odgovor.ErrorMsg);
        end
        else begin
          StK := rezultat.Odgovor.SerijskaStevilkaKartice;
          Result := true;
        end;
      end;
    end;
  end;

  function AbortTask : boolean;
  var msg,rezultat : TSALTOMsg_EX;
  begin
    result := false;

    msg := TSALTOMsg_EX.Create(prm_SALTO_Encoder);
    rezultat := TSALTOMsg_EX(modulSALTO.PosljiSaltoCommand(msg));

     if(rezultat <> nil) then
    begin
      if(rezultat.Odgovor <> nil) then
      begin
        if(rezultat.Odgovor.IsError) then
        begin
          ShowMessage(rezultat.Odgovor.ErrorMsg);
        end
        else
          Result := true;
      end;
    end;
  end;

  function AddGuest : boolean;
  var msg,rezultat : TSALTOMsg_CC;
  begin
    result := false;

    msg := TSALTOMsg_CC.Create(prm_SALTO_ENCODER,'E',OznakaSobe);
//    msg.SecondRoom := ed_cn_room2.Text;
//    msg.ThirdRoom := ed_cn_room3.Text;
//    msg.FourthRoom := ed_cn_room4.Text;
//    msg.AuthorisationsGranted := ed_cn_authgranted.Text;
//    msg.AuthorisationsDenied := ed_cn_authdenied.Text;
    if DatumOd < DatumDo then begin
      msg.Card_Start := DatumOd;
      msg.Card_End := DatumDo;
    end;
//    msg.OperatorData := ed_cn_Operator.Text;
//    msg.Track1Data := ed_cn_Track1Data.Text;
//    msg.Track2Data := ed_cn_Track2Data.Text;
//    msg.Track3Data := ed_cn_Track3Data.Text;
//    msg.NumCopies := StrToInt(cn_ed_NumCopies.Text);
    msg.ReturnCardSerialNumber := 1;

    rezultat := TSALTOMsg_CC(modulSALTO.PosljiSaltoCommand(msg));

    if(rezultat <> nil) then
    begin
      if(rezultat.Odgovor <> nil) then
      begin
        if(rezultat.Odgovor.IsError) then
        begin
          ShowMessage(rezultat.Odgovor.ErrorMsg);
        end
        else begin
          StK := rezultat.Odgovor.SerijskaStevilkaKartice;
          Result := true;
        end;
      end;
    end;
  end;

  function CheckOut : boolean;
  var msg,rezultat : TSALTOMsg_CO;
  begin
    result := false;

    msg := TSALTOMsg_CO.Create(OznakaSobe);
    rezultat := TSALTOMsg_CO(modulSALTO.PosljiSaltoCommand(msg));

    if(rezultat <> nil) then
    begin
      if(rezultat.Odgovor <> nil) then
      begin
        if(rezultat.Odgovor.IsError) then
        begin
          ShowMessage(rezultat.Odgovor.ErrorMsg);
        end
        else
          Result := true;

      end;
    end;
  end;

begin
  Result := false;

  if ID=2 then  { premestitev }
    Soba := Soba_new
  else
    Soba := Soba_old;

  if JeVezanaSoba then begin
    repeat
      OznakaSobe := ListaSkupin_VezanaSoba(Soba,ObratId);
    until OznakaSobe<>'';
  end
  else
    OznakaSobe := Oznaka_Sobe(Soba,ObratId);


  Duplikat := ObstajaVecGostovVSobi;

  DnevPocitek := false;
  if (Frac(DatumOd)<>0) AND (Frac(DatumDo)<>0) then begin
    DnevPocitek := true;
  end
  else begin
    if (Int(DatumOd) > Date) OR
       ((ID in [0,1]) AND (not MetraCheckInTakoj)) then
      DatumOd := Int(DatumOd) + EncodeTime(MetraStartUra, 0, 0, 0)
    else
      DatumOd := Int(DatumOd) + Frac(Time);  {EncodeTime(13, 0, 0, 0);}
    DatumDo := Int(DatumDo) + EncodeTime(MetraStopUra, MetraStopMin, 0, 0);
  end;


  dmGosti.RazbijPiimekImeGosta(ImeGosta, Priimek,Ime);
  if Priimek='' then
    Priimek:=' ';
  if Ime='' then
    Ime:=' ';

  Priimek:=Copy(Priimek,1,15);
  Ime:=Copy(Ime,1,15);

  {if ObvezenGost_prm then
    M_Gost := lGostID_M
  else
    M_Gost := lImeGosta_M;}

  try
    OK := true;

    repeat

{      frmDelamPozor.PrikazOpozorilo('  Približaj kartico programatorju ','Èakam...');
      case ID of
        0 : begin
              if Duplikat then
                OK := AddGuest
              else
                OK := CheckIn;
            end;
        1 : begin
              if Duplikat then
                OK := AddGuest
              else
                OK := CheckIn;
            end;
        2 : begin
              if Duplikat then
                OK := AddGuest
              else
                OK := CheckIn;
            end;
        4 : OK := CheckOut;
      end;
      BlockInput(false);
      frmDelamPozor.Close;  }

      if (ID=2) and (dmKartPrij.SaltoCancel) and
         (MessageDlg('Ali se naj zbrišejo predhodni kljuèi sobe?'+#13#13+
                     'S potrditvijo se bodo pobrisali vsi kljuèi sobe!', mtConfirmation,[mbYes,mbNo],0)=mrYes) then begin
        OK := frmKomunikacija.PisiSALTO(3, OznakaSobe, Duplikat, DatumOd, DatumDo, StK);
        Duplikat := false;
      end;

      if OK then
        OK := frmKomunikacija.PisiSALTO(ID, OznakaSobe, Duplikat, DatumOd, DatumDo, StK);

      if OK then begin

        if (ID<>4) then begin

          if (StK<>'') AND KarticaNiOK(StK) then begin
            SplosnaNapaka('Neustrezna kartica, izloèite jo iz uporabe!');
            OK := false;
            Result := false;
          end
          else if (StK<>'') then begin
            dmKartprij.RazveljaviKartico(1, StK);
            dmKartPrij.Exec('update KARTPRIJ set ST_KARTICE = ' + #39+StK+#39+
                            ' where KART_AI = ' + IntToStr(KartAI),'DBRECEPC');
            Result := true;
          end
          else begin
            SplosnaNapaka('Postaja ni poslala številke kartice. Preveri napako!');
            OK := false;
            Result := false;
          end;
        end
        else
          Result := true;

      end
      else
        Result := false;

      {if MetraLog_prm then
        ZapisiV_LOG;}
      if OK then
        ZapisiKronologijo

      else if not OK then
        OK := MessageDlg(PrevedenTekst('Pri programiranju kartice je prišlo do napake ! ')+#13#13+
                         PrevedenTekst('Ali ponovim postopek programiranja kartice?'),mtWarning,[mbYes,mbNo],0)=mrNo;

    until OK;

  except
  end;
end;

function ObdelajRFID(ID : byte; KartAI : LongInt;
                          ObratId,Soba_old,Soba_new : LongInt; Prijava : LongInt; ImeGosta : string;
                          DatumOd,DatumDo : TDateTime; StCard : String) : boolean;
var
  Duplikat, DnevPocitek, OK : boolean;
  Priimek,Ime, StK : string;
  Soba : word;
  OznakaSobe : string;

  procedure ZapisiKronologijo;
  var
    Opis : string;
  begin
    try
      case ID of
        0 : Opis := 'KARTICA - PREDPRIJAVA';
        1 : Opis := 'KARTICA - PRIJAVA';
        2 : Opis := 'KARTICA - PONOVNA PRIJAVA';
        3 : Opis := 'KARTICA - DNEVNA';
        4 : Opis := 'KARTICA - STORNO';
      end;

      Opis := Opis + ' -K:'+StK{StCard}+' P:'+FloatToStr(Prijava)+' -'+copy(ImeGosta,1,30) +
                     ' -Soba:'+IntToStr(Soba)+' '+FormatDateTime('dd.mm',DatumOd)+
                                               '-'+FormatDateTime('dd.mm',DatumDo);
      dmKronologija.VpisiKronologijo(ObratId,TekocaOseba,now,Opis);
    except
    end;
  end;


begin
  Result := false;

  if ID=2 then  { premestitev }
    Soba := Soba_new
  else
    Soba := Soba_old;



  DnevPocitek := false;
  if (Frac(DatumOd)<>0) AND (Frac(DatumDo)<>0) then begin
    DnevPocitek := true;
  end
  else begin
    if (Int(DatumOd) > Date) OR
       ((ID in [0,1]) AND (not MetraCheckInTakoj)) then
      DatumOd := Int(DatumOd) + EncodeTime(MetraStartUra, 0, 0, 0)
    else
      DatumOd := Int(DatumOd) + Frac(Time);  {EncodeTime(13, 0, 0, 0);}
    DatumDo := Int(DatumDo) + EncodeTime(MetraStopUra, MetraStopMin, 0, 0);
  end;


  dmGosti.RazbijPiimekImeGosta(ImeGosta, Priimek,Ime);
  if Priimek='' then
    Priimek:=' ';
  if Ime='' then
    Ime:=' ';

  Priimek:=Copy(Priimek,1,15);
  Ime:=Copy(Ime,1,15);


  try
    OK := false;

    repeat


      OK := frmKomunikacija.PisiRFID(ID, StK);

      if OK then begin

        if (ID<>4) then begin

          if (StK<>'') AND KarticaNiOK(StK) then begin
            SplosnaNapaka('Neustrezna kartica, izloèite jo iz uporabe!');
            OK := false;
            Result := false;
          end
          else if (StK<>'') then begin
            dmKartprij.RazveljaviKartico(1, StK);
            dmKartPrij.Exec('update KARTPRIJ set ST_KARTICE = ' + #39+StK+#39+
                            ' where KART_AI = ' + IntToStr(KartAI),'DBRECEPC');
            Result := true;
          end
          else begin
            SplosnaNapaka('Postaja ni poslala številke kartice. Preveri napako!');
            OK := false;
            Result := false;
          end;
        end
        else
          Result := true;

      end
      else
        Result := false;

      {if MetraLog_prm then
        ZapisiV_LOG;}
      if OK then
        ZapisiKronologijo

      else if not OK then
        OK := MessageDlg(PrevedenTekst('Pri programiranju kartice je prišlo do napake ! ')+#13#13+
                         PrevedenTekst('Ali ponovim postopek programiranja kartice?'),mtWarning,[mbYes,mbNo],0)=mrNo;

    until OK;

  except
  end;
end;



procedure ObdelajDATAPAN(ID : byte; KartAI : LongInt;
                          ObratId,Soba_old,Soba_new : LongInt; Prijava : Double; GostID,ImeGosta : string;
                          DatumOd,DatumDo : TDateTime; StCard : String);
var pisi:Tpisisobo;
var dodajsobo:Tdodajsobo;
var brisikartica:Tbrisisobo_kartica;
var init:Tinit;
var deinit:Tdeinit;
var nit: Thandle;

var
  DnevPocitek, OK : boolean;
  Priimek,Ime, StK : string;
  Soba : word;

  procedure ZapisiKronologijo(oper:byte; StKart:string);
  var
    Opis : string;
  begin
    try
      case oper of
        0 : Opis := 'KARTICA - PREDPRIJAVA';
        1 : Opis := 'KARTICA - PRIJAVA';
        2 : Opis := 'KARTICA - PONOVNA PRIJAVA';
        3 : Opis := 'KARTICA - DNEVNA';
        4 : Opis := 'KARTICA - ODJAVA';
        5 : Opis := 'KARTICA - BRISANJE';
      end;

      Opis := Opis + ' -K:'+StKart+' P:'+FloatToStr(Prijava)+' -'+copy(ImeGosta,1,30) +
                     ' -Soba:'+IntToStr(Soba)+' '+FormatDateTime('dd.mm',DatumOd)+
                                               '-'+FormatDateTime('dd.mm',DatumDo);
      dmKronologija.VpisiKronologijo(ObratId,TekocaOseba,now,Opis);
    except
    end;
  end;

begin

  nit := LoadLibrary(PCHAR(ExtractFilePath(Application.exename) + 'datapan_kl.dll'));
  if nit > 0 then begin
    @init:=GetProcAddress(nit,'init');
    @pisi:=GetProcAddress(nit,'pisisobo');
    @dodajsobo := GetProcAddress(nit, 'dodajsobo');
    @brisikartica:=GetProcAddress(nit,'brisisobo_kartica');
    @deinit:=GetProcAddress(nit,'deinit');
    //@getid:=GetProcAddress(nit,'getid');
  end;


  if ID=2 then  { premestitev }
    Soba := Soba_new
  else
    Soba := Soba_old;

  DnevPocitek := false;
  if (Frac(DatumOd)<>0) AND (Frac(DatumDo)<>0) then begin
    DnevPocitek := true;
  end
  else begin
    if (Int(DatumOd) > Date) OR
       ((ID in [0,1]) AND (not MetraCheckInTakoj)) then
      DatumOd := Int(DatumOd) + EncodeTime(MetraStartUra, 0, 0, 0)
    else
      DatumOd := Int(DatumOd) + Frac(Time);  {EncodeTime(13, 0, 0, 0);}
    DatumDo := Int(DatumDo) + EncodeTime(MetraStopUra, MetraStopMin, 0, 0);
  end;


  dmGosti.RazbijPiimekImeGosta(ImeGosta, Priimek,Ime);
  if Priimek='' then
    Priimek:=' ';
  if Ime='' then
    Ime:=' ';

  try
    OK := false;
    StK := '';
    repeat

      if init(DataPanSERVER_prm,DataPanUSER_prm,DataPanPASS_prm,DataPanDbCat_prm,BEPI_INI_prm) then begin

        case ID of
          0,1 : begin
                  dodajsobo(IntToStr(Soba));

                  dmKartPrij.Query('select PROSTOR.PROSTOR_ID, KARTICA_DOSTOP.DOSTOP from PROSTOR, KARTICA_DOSTOP ' +
                                   ' where PROSTOR.M_ACCESS = KARTICA_DOSTOP.M_ACCESS ' +
                                     ' and PROSTOR.PROSTOR_ID = '+IntToStr(Soba), 'DBRECEPC');

                  while (not dmKartPrij.SQL.Eof) do begin
                    dodajsobo(dmKartPrij.SQL.FieldByName('DOSTOP').AsString);
                    dmKartPrij.SQL.Next;
                  end;

                  StK := pisi(GostID,DatumOd,DatumDo);
                  OK := (StK <> '') and (StK <> '000000000000');
                end;
          2 :   begin
                  dodajsobo(IntToStr(Soba));

                  dmKartPrij.Query('select PROSTOR.PROSTOR_ID, KARTICA_DOSTOP.DOSTOP from PROSTOR, KARTICA_DOSTOP ' +
                                   ' where PROSTOR.M_ACCESS = KARTICA_DOSTOP.M_ACCESS ' +
                                     ' and PROSTOR.PROSTOR_ID = '+IntToStr(Soba), 'DBRECEPC');

                  while (not dmKartPrij.SQL.Eof) do begin
                    dodajsobo(dmKartPrij.SQL.FieldByName('DOSTOP').AsString);
                    dmKartPrij.SQL.Next;
                  end;

                  StK := pisi(GostID,DatumOd,DatumDo);
                  OK := (StK <> '') and (StK <> '000000000000');

                  if OK AND (StK <> StCard) then begin
                    brisikartica(StCard);
                    ZapisiKronologijo(4,StCard);
                  end;
                end;
          4,5 : begin
                  OK := brisikartica(StCard);
                  if OK then
                    ZapisiKronologijo(ID,StCard);
                end;
        end;

        deinit;
      end;

      if OK then begin

        if ID=4 then
          dmKartPrij.Exec('update KARTPRIJ set STEV_KARTICE = '+#39+'xx'+#39+'||STEV_KARTICE '+
                          ' where KART_AI = ' + IntToStr(KartAI),'DBRECEPC')
        else if (ID<>5) AND {(not ObvezenGost_prm) AND} (StK<>'') then begin
          dmKartPrij.Exec('update KARTPRIJ set STEV_KARTICE = ' + #39+StK+#39+
                          ' where KART_AI = ' + IntToStr(KartAI),'DBRECEPC');
//          dmKartPrij.Exec('update KARTPRIJ set ST_KARTICE = ' + #39+StK+#39+
//                          ' where KART_AI = ' + IntToStr(KartAI),'DBRECEPC');
        end;

        if ID in [0,1,2] then
          ZapisiKronologijo(ID,StK);

      end;

      {if MetraLog_prm then
        ZapisiV_LOG;}

      if not OK then
        OK := MessageDlg(PrevedenTekst('Pri programiranju kartice je prišlo do napake ! ')+#13#13+
                         PrevedenTekst('Ali ponovim postopek programiranja kartice?'),mtWarning,[mbYes,mbNo],0)=mrNo;

    until OK;

  except
  end;

  FreeLibrary(nit);
end;


function ObdelajProTrade(ID : byte; KartAI : LongInt;
                          ObratId, Soba_old,Soba_new : LongInt; Prijava : LongInt; ImeGosta : string;
                          DatumOd,DatumDo : TDateTime; StCard : string) : boolean;
var
  Duplikat, DnevPocitek, OK : boolean;
  Priimek,Ime, StK : string;
  Soba : word;


  function ObstajaVecGostovVSobi : boolean;
  begin
    Result := false;

    dmKartPrij.Query('select PRIJAVA_ID,IMEGOSTA,DAT_PRI,DAT_ODH from KARTPRIJ' +
                     ' where PROSTOR_ID='+IntToStr(Soba)+
                       ' and OBRAT_ID='+IntToStr(ObratId)+
                       ' and PRIJAVA_ID<>'+FloatToStr(Prijava)+
                       ' and (TIP_KART='+#39'R'+#39+' OR TIP_KART='+#39'S'+#39+' OR TIP_KART='+#39'Q'+#39+' OR TIP_KART='+#39'P'+#39+' OR TIP_KART='+#39'O'+#39+' OR TIP_KART='+#39'Y'+#39+')', 'DBRECEPC');

    while (not dmKartPrij.SQL.Eof) AND
          {(dmKartPrij.SQL.FieldByName('PRIJAVA_ID').AsInteger=Prijava) AND}
          (dmKartPrij.SQL.FieldByName('DAT_ODH').AsDateTime<=Int(DatumOd)) do
      dmKartPrij.SQL.Next;

    if (not dmKartPrij.SQL.Eof) AND
       {(dmKartPrij.SQL.FieldByName('PRIJAVA_ID').AsInteger<>Prijava) AND}
       (dmKartPrij.SQL.FieldByName('DAT_ODH').AsDateTime>Int(DatumOd)) then
      Result := true;

  end;

  procedure ZapisiKronologijo;
  var
    Opis : string;
  begin
    try
      case ID of
        0 : Opis := 'KARTICA - PREDPRIJAVA';
        1 : Opis := 'KARTICA - PRIJAVA';
        2 : Opis := 'KARTICA - PONOVNA PRIJAVA';
        3 : Opis := 'KARTICA - DNEVNA';
      end;

      Opis := Opis + ' -K:'+StK{StCard}+' P:'+FloatToStr(Prijava)+' -'+copy(ImeGosta,1,30) +
                     ' -Soba:'+IntToStr(Soba)+' '+FormatDateTime('dd.mm',DatumOd)+
                                               '-'+FormatDateTime('dd.mm',DatumDo);
      dmKronologija.VpisiKronologijo(ObratId,TekocaOseba,now,Opis);
    except
    end;
  end;

begin
  Result := false;

  if ID=2 then  { premestitev }
    Soba := Soba_new
  else
    Soba := Soba_old;

  Duplikat := ObstajaVecGostovVSobi;

  DnevPocitek := false;
  if (Frac(DatumOd)<>0) AND (Frac(DatumDo)<>0) then begin
    DnevPocitek := true;
  end
  else begin
    if (Int(DatumOd) > Date) OR
       ((ID in [0,1]) AND (not MetraCheckInTakoj)) then
      DatumOd := Int(DatumOd) + EncodeTime(MetraStartUra, 0, 0, 0)
    else
      DatumOd := Int(DatumOd) + Frac(Time);  {EncodeTime(13, 0, 0, 0);}
    DatumDo := Int(DatumDo) + EncodeTime(MetraStopUra, MetraStopMin, 0, 0);
  end;


  dmGosti.RazbijPiimekImeGosta(ImeGosta, Priimek,Ime);
  if Priimek='' then
    Priimek:=' ';
  if Ime='' then
    Ime:=' ';

  {if ObvezenGost_prm then
    M_Gost := lGostID_M
  else
    M_Gost := lImeGosta_M;}

  try
    OK := false;
    repeat

      if AdriaIR2_prm then begin

        if (not AdriaIR2_modify_prm) AND (ID=2) then begin
          OK := frmKomunikacija.PisiAdriaI2(4, ObratId, Soba_old, KartAI, Duplikat, DatumOd, DatumDo, StK);
          ID:=1;  // vedno make
        end;

        OK := frmKomunikacija.PisiAdriaI2(ID, ObratId, Soba, KartAI, Duplikat, DatumOd, DatumDo, StK);

        if OK then begin

          if ID in [0,1] {(ID<>4)} then begin

            if (StK<>'') AND KarticaNiOK(StK) then begin
              SplosnaNapaka('Neustrezna kartica, izloèite jo iz uporabe!');
              OK := false;
              Result := false;
            end
            else if (StK<>'') then begin
              dmKartprij.RazveljaviKartico(1, StK);
              dmKartPrij.Exec('update KARTPRIJ set ST_KARTICE = ' + #39+StK+#39+
                              ' where KART_AI = ' + IntToStr(KartAI),'DBRECEPC');
              Result := true;
            end
            else begin
              SplosnaNapaka('Postaja ni poslala številke kartice. Preveri napako!');
              OK := false;
              Result := false;
            end;
          end
          else
            Result := true;

        end
        else
          Result := false;

      end
      else begin

//      INH.ConnectToServer;

        case ID of
          0,
          1,
          2 : begin
                if (ID=2) AND (Soba<>Soba_old) then begin
                  frmFidKc.soba:= IntToStr(Soba_old);
                  frmFidKc.stGosta:= IntToStr(Prijava);
                  frmFidKc.kodirnik:= AnsiChar(ProTrade_Kodirnik_prm[1]);
                  frmFidKc.delovnaPostaja:= ProTrade_DelovnaPostaja_prm;
                  OK := frmFidKC.CheckOut;
                end;

                if Duplikat then begin
                  frmFidKc.imeGosta:= ImeGosta;
                  frmFidKc.soba:= IntToStr(Soba);
                  frmFidKc.stGosta:= IntToStr(Prijava);
                  frmFidKc.stKartic:= '1';
                  frmFidKc.duplikat:= 'D';
                  frmFidKc.kodirnik:= AnsiChar(ProTrade_Kodirnik_prm[1]);
                  frmFidKc.delovnaPostaja:= ProTrade_DelovnaPostaja_prm;
                  frmFidKc.datumPrihoda := DatumOd;
                  frmFidKc.datumOdhoda := DatumDo;
                  frmFidKc.opcijaKartice := '';


                  OK := frmFidKC.CheckIn;
                end
                else begin
                  frmFidKc.imeGosta:= ImeGosta;
                  frmFidKc.soba:= IntToStr(Soba);
                  frmFidKc.stGosta:= IntToStr(Prijava);
                  frmFidKc.stKartic:= '1';
                  frmFidKc.duplikat:= 'N';
                  frmFidKc.kodirnik:= AnsiChar(ProTrade_Kodirnik_prm[1]);
                  frmFidKc.delovnaPostaja:= ProTrade_DelovnaPostaja_prm;
                  frmFidKc.datumPrihoda := DatumOd;
                  frmFidKc.datumOdhoda := DatumDo;
                  frmFidKc.opcijaKartice := '';

                  OK := frmFidKC.CheckIn;
                end;
              end;
          4 : begin
                frmFidKc.soba:= IntToStr(Soba);
                frmFidKc.stGosta:= IntToStr(Prijava);
                frmFidKc.kodirnik:= AnsiChar(ProTrade_Kodirnik_prm[1]);
                frmFidKc.delovnaPostaja:= ProTrade_DelovnaPostaja_prm;
                OK := frmFidKC.CheckOut;
              end;
        end;

  //      INH.DisconnectFromServer;
        if OK then begin

          dmKartPrij.Query('select ST_KARTICE '+
                          ' from KARTPRIJ where KART_AI = ' + IntToStr(KartAI),'DBRECEPC');
          if not dmKartPrij.Prazno then begin
            StK := dmKartPrij.SQL.FieldByName('ST_KARTICE').AsString;
            if (StK<>'') AND KarticaNiOK(StK) then begin
              SplosnaNapaka('Neustrezna kartica, izloèite jo iz uporabe!');
              OK := false;
            end;
          end;
          Result := true;

         { if (not ObvezenGost_prm) AND (StK<>'') then begin
            dmKartPrij.Exec('update KARTPRIJ set ST_KARTICE = ' + #39+StK+#39+
                            ' where KART_AI = ' + IntToStr(KartAI),'DBRECEPC');
          end;  }

        end;


      end;


      {if MetraLog_prm then
        ZapisiV_LOG;}
      if OK then
        ZapisiKronologijo;

      if not OK then
        {OK := MessageDlg('Pri programiranju kartice je prišlo do napake (koda: '+IntToStr(Status)+' )! '+#13#13+}
        OK := MessageDlg(PrevedenTekst('Pri programiranju kartice je prišlo do napake ! ')+#13#13+
                         PrevedenTekst('Ali ponovim postopek programiranja kartice?'),mtWarning,[mbYes,mbNo],0)=mrNo;

    until OK;

  except
  end;
end;




procedure ObdelajInhova(ID : byte; KartAI : LongInt;
                        ObratId, Soba_old,Soba_new : LongInt; Prijava : LongInt; ImeGosta : string;
                        DatumOd,DatumDo : TDateTime; StCard : string);
var
  Duplikat, DnevPocitek, OK : boolean;
  Priimek,Ime, StK : string;
  Soba : word;


  function ObstajaVecGostovVSobi : boolean;
  begin
    Result := false;

    dmKartPrij.Query('select PRIJAVA_ID,IMEGOSTA,DAT_PRI,DAT_ODH from KARTPRIJ' +
                     ' where PROSTOR_ID='+IntToStr(Soba)+
                       ' and OBRAT_ID='+IntToStr(ObratId)+
                       ' and PRIJAVA_ID<>'+FloatToStr(Prijava)+
                       ' and (TIP_KART='+#39'R'+#39+' OR TIP_KART='+#39'S'+#39+' OR TIP_KART='+#39'Q'+#39+' OR TIP_KART='+#39'P'+#39+' OR TIP_KART='+#39'O'+#39+' OR TIP_KART='+#39'Y'+#39+')', 'DBRECEPC');

    while (not dmKartPrij.SQL.Eof) AND
          {(dmKartPrij.SQL.FieldByName('PRIJAVA_ID').AsInteger=Prijava) AND}
          (dmKartPrij.SQL.FieldByName('DAT_ODH').AsDateTime<=Int(DatumOd)) do
      dmKartPrij.SQL.Next;

    if (not dmKartPrij.SQL.Eof) AND
       {(dmKartPrij.SQL.FieldByName('PRIJAVA_ID').AsInteger<>Prijava) AND}
       (dmKartPrij.SQL.FieldByName('DAT_ODH').AsDateTime>Int(DatumOd)) then
      Result := true;

  end;

  procedure ZapisiKronologijo;
  var
    Opis : string;
  begin
    try
      case ID of
        0 : Opis := 'KARTICA - PREDPRIJAVA';
        1 : Opis := 'KARTICA - PRIJAVA';
        2 : Opis := 'KARTICA - PONOVNA PRIJAVA';
        3 : Opis := 'KARTICA - DNEVNA';
      end;

      Opis := Opis + ' -K:'+StCard+' P:'+FloatToStr(Prijava)+' -'+copy(ImeGosta,1,30) +
                     ' -Soba:'+IntToStr(Soba)+' '+FormatDateTime('dd.mm',DatumOd)+
                                               '-'+FormatDateTime('dd.mm',DatumDo);
      dmKronologija.VpisiKronologijo(ObratId,TekocaOseba,now,Opis);
    except
    end;
  end;

begin

  if ID=2 then  { premestitev }
    Soba := Soba_new
  else
    Soba := Soba_old;

  Duplikat := ObstajaVecGostovVSobi;

  DnevPocitek := false;
  if (Frac(DatumOd)<>0) AND (Frac(DatumDo)<>0) then begin
    DnevPocitek := true;
  end
  else begin
    if (Int(DatumOd) > Date) OR
       ((ID in [0,1]) AND (not MetraCheckInTakoj)) then
      DatumOd := Int(DatumOd) + EncodeTime(MetraStartUra, 0, 0, 0)
    else
      DatumOd := Int(DatumOd) + Frac(Time);  {EncodeTime(13, 0, 0, 0);}
    DatumDo := Int(DatumDo) + EncodeTime(MetraStopUra, MetraStopMin, 0, 0);
  end;


  dmGosti.RazbijPiimekImeGosta(ImeGosta, Priimek,Ime);
  if Priimek='' then
    Priimek:=' ';
  if Ime='' then
    Ime:=' ';

  {if ObvezenGost_prm then
    M_Gost := lGostID_M
  else
    M_Gost := lImeGosta_M;}

  try
    OK := false;
    repeat

//      INH.ConnectToServer;

      case ID of
        0,
        1,
        2 : if Duplikat then
              OK := INH.CopyCard(IntToStr(Soba),  DatumDo,  1)
            else
              OK := INH.CheckIn(IntToStr(Soba),  DatumDo,  1);
      end;

//      INH.DisconnectFromServer;


      if OK then begin

       { if (not ObvezenGost_prm) AND (StK<>'') then begin
          dmKartPrij.Exec('update KARTPRIJ set ST_KARTICE = ' + #39+StK+#39+
                          ' where KART_AI = ' + IntToStr(KartAI),'DBRECEPC');
        end;  }

        ZapisiKronologijo;

      end;

      {if MetraLog_prm then
        ZapisiV_LOG;}

      if not OK then
        {OK := MessageDlg('Pri programiranju kartice je prišlo do napake (koda: '+IntToStr(Status)+' )! '+#13#13+}
        OK := MessageDlg(PrevedenTekst('Pri programiranju kartice je prišlo do napake ! ')+#13#13+
                         PrevedenTekst('Ali ponovim postopek programiranja kartice?'),mtWarning,[mbYes,mbNo],0)=mrNo;

    until OK;

  except
  end;
end;





procedure PrenosStKart_metra(KartAI : LongInt;
                             Obrat, Soba, Prijava : LongInt;
                             ImeG : string;
                             StK : string;
                             DatumOd,DatumDo : TDateTime;
                             Access : LongInt;
                             InvalidVhod : boolean;
                             M_A_UraDo : TDateTime;
                             Nova : boolean);
var
  StKart, Tekst : string;
  bazen : boolean;
  M_Hotel, AccessInvalid : Integer;
  MetraPrefiksSoba : LongInt;
  A_UraDo : TDateTime;

  procedure Poisci_M_Hotel_TipProstor;
  begin
    try
      if Recepcija_prm='BLED_GHT' then
        dmKartPrij.Query('select nvl(KAT_OBRAT.M_HOTEL,TIP_PROSTOR.M_HOTEL) as M_HOTEL, '+
                                'nvl(KAT_OBRAT.M_ACCESS,TIP_PROSTOR.M_ACCESS) as M_ACCESS, '+
                                'nvl(KAT_OBRAT.M_ACCESS_INVALID,0) as M_ACCESS_INVALID, '+
                                'nvl(KAT_OBRAT.M_PREFIKS_SOBA,0) as M_PREFIKS_SOBA '+
                           'from PROSTOR,TIP_PROSTOR, '+
                                '(select KATEGORIJA_ID, M_HOTEL, M_ACCESS, M_ACCESS_INVALID, M_PREFIKS_SOBA from KATEGORIJA_OBRAT where KATEGORIJA_OBRAT.OBRAT_ID='+IntToStr(Obrat)+') KAT_OBRAT '+
                           'where TIP_PROSTOR.KATEGORIJA_ID = KAT_OBRAT.KATEGORIJA_ID(+) '+
                            ' and PROSTOR.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID '+
                            ' and PROSTOR.OBRAT_ID = '+IntToStr(Obrat)+
                            ' and PROSTOR.PROSTOR_ID = '+IntToStr(Soba) , 'DBRECEPC')
      else
        dmKartPrij.Query('select TIP_PROSTOR.M_HOTEL, TIP_PROSTOR.M_ACCESS, 0.0 M_ACCESS_INVALID, 0.0 M_PREFIKS_SOBA '+
                           'from PROSTOR,TIP_PROSTOR '+
                           'where PROSTOR.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID '+
                            ' and PROSTOR.OBRAT_ID = '+IntToStr(Obrat)+
                            ' and PROSTOR.PROSTOR_ID = '+IntToStr(Soba) , 'DBRECEPC');

      if (not dmKartPrij.SQL.Eof) then begin

        if dmKartPrij.SQL.FieldByName('M_HOTEL').AsInteger <> 0 then
          M_Hotel := dmKartPrij.SQL.FieldByName('M_HOTEL').AsInteger;

        if Access=0 then begin
          if dmKartPrij.SQL.FieldByName('M_ACCESS').AsInteger <> 0 then
            Access := dmKartPrij.SQL.FieldByName('M_ACCESS').AsInteger
          else
            Access := ACCESS_prm;
        end;


        if dmKartPrij.SQL.FieldByName('M_ACCESS_INVALID').AsInteger <> 0 then
          AccessInvalid := dmKartPrij.SQL.FieldByName('M_ACCESS_INVALID').AsInteger;

        if dmKartPrij.SQL.FieldByName('M_PREFIKS_SOBA').AsInteger <> 0 then
          MetraPrefiksSoba := dmKartPrij.SQL.FieldByName('M_PREFIKS_SOBA').AsInteger;

      end;

    except
    end;
  end;


  procedure ZapisiKronologijo;
  var
    Opis : string;
  begin
    try
      Opis := 'KARTICA - PRENOS ';

      Opis := Opis + ' -K:'+StKart+' P:'+FloatToStr(Prijava)+
                     ' -Soba:'+IntToStr(Soba)+' '+FormatDateTime('dd.mm',DatumOd)+
                                              '-'+FormatDateTime('dd.mm hh:nn',M_A_UraDo)+
                     ' -Access:'+IntToStr(Access);
      dmKronologija.VpisiKronologijo(Obrat,TekocaOseba,now,Opis);
    except
    end;
  end;



//  procedure MetraNovaKarticaXML_DLL;
//  var
//    dllnit:Thandle;
//    init:TMinit;
//    deinit:TMdeinit;
//    GetCard:TMgetCard;
//    ItemIssue:TMitemIssue;
//    ticketErase:TTicketErase;
//
//    r:TKartica;
//    rr:TIIrezultat;
//
//
//    procedure ZapisiV_LOG;
//    var
//      AsciiFile:TextFile;
//      FileName,Vrstica,koda : string;
//    begin
//      try
//        FileName := ExeFilePath + 'METRA_LOG_'+IntToStr(Globals.TekociObrat)+'.TXT';
//
//        if not FileExists(FileName) then begin
//          AssignFile(AsciiFile,FileName);
//          Rewrite(AsciiFile);
//          system.Reset(AsciiFile);
//          system.Append(AsciiFile);
//          Write(AsciiFile,'[PRIJAVA]');
//          Flush(AsciiFile);
//          CloseFile(AsciiFile);
//        end;
//
//        Vrstica := 'Prenos st. card '+
//                   Pad(FloatToStr(Prijava),10) +
//                   Pad(DateTimeToStr(DatumOd),22)+
//                   Pad(DateTimeToStr(M_A_UraDo),22)+
//                   Pad(IntToStr(Access),10) +
//                   StKart;
//
//        if rr.napaka then
//          koda := ' NAPAKA - '+rr.napaka_opis
//        else
//          koda := ' OK';
//
//        with TIniFile.Create(FileName) do begin
//          WriteString('PRIJAVA', Pad(DateTimeToStr(Now),22)+Vrstica,koda);
//          Free;
//        end;
//
//      except
//      end;
//    end;
//
//
//  var
//    StDec : Int64;
//    StHex : string;
//  begin
//    dllnit:=LoadLibrary('METRA.dll');
//    if dllnit>0 then begin
//      @init:=GetProcAddress(dllnit,'init');
//      @deinit:=GetProcAddress(dllnit,'deinit');
//      @GetCard:=GetProcAddress(dllnit,'GetCard');
//      @ItemIssue:=GetProcAddress(dllnit,'ItemIssue');
//      @ticketErase:=GetProcAddress(dllnit,'TicketErase');
//
//      init(MetraXML_link_prm, MetraXML_port_prm);
//
//      if DecToHexVCV_Metra_prm then begin
//        // 1276868621 DEC => 4C1B780D HEX
//        StDec:=StrToInt64(StKart);
//        StHex:=IntToHex(StDEC,0);
//        StKart := StHex;
//        StKart := LeftPadChr(StKart,8,'0');
//      end;
//
//
//   {   if DolzinaVCV_Metra_prm<>0 then
//        StKart := Copy(StKart,1,DolzinaVCV_Metra_prm);
//
//      if PrefixVCV_Metra_prm <> '' then
//        StKart := PrefixVCV_Metra_prm + StKart
//      else
//        StKart := '0009000000000000000000' + StKart;
//      //StKart := '0009000000000000004D00000000' + StKart;
//    }
//
//       if DecToHexVCV_Metra_prm OR
//          (Length(StKart) = 8) OR
//          ((Length(StKart) = 14) AND (Copy(StKart,9,6)='000000')) then
//         StKart := '0009000000000000004D00000000' + Copy(StKart,1,8)
//       else
//         StKart := '0009000000000000000000' + StKart;
//
//{       if (Length(StKart) = 4) OR
//          ((Length(StKart) = 7) AND (Copy(StKart,5,3)='000')) then
//         StKart := '0009000000000000004D00000000' + Copy(StKart,1,4)
//       else
//         StKart := '0009000000000000000000' + StKart;}
//
//
//      if Nova AND Pisi_FirstStorno_prm then
//        ticketErase(StKart,IntToStr(TekocaOseba));
//
//      if InvalidVhod AND (AccessInvalid<>0) then
//        rr:= ItemIssue(MetraXML_pos_prm,MetraXML_user_prm,IntToStr(AccessInvalid),StKart,IntToStr(TekocaOseba),FloatToStr(Prijava),'Gost',DatumOd,M_A_UraDo)
//      else
//        rr:= ItemIssue(MetraXML_pos_prm,MetraXML_user_prm,IntToStr(Access),StKart,IntToStr(TekocaOseba),FloatToStr(Prijava),'Gost',DatumOd,M_A_UraDo);
//
//      if (KartAI<>0) AND (not rr.napaka) then
//        dmKartPrij.Exec('update KARTPRIJ set STEV_KARTICE = ' + #39+StKart+#39+
//                        ' where KART_AI = ' + IntToStr(KartAI),'DBRECEPC');
//
//      ZapisiKronologijo;
//
//      if MetraLog_prm then
//        ZapisiV_LOG;
//
//{
//           ItemIssue(pos,                                 -- ini parameter
//                     user:Integer;                        -- ini parameter
//                     item,                                -- Access = koda, ki definira prehode v metra sistemu; vrednost je ini parameter ali podana na storitvi, tipu prostora...
//                     card ,                               -- številka kartice
//                     userdata,                            -- oseba_id iz osebja
//                     uid,                                 -- številka prijave gosta
//                     description:ShortString;             -- ime gosta
//                     datefrom,                            -- veljavnost
//                     dateto:TdateTime):TIIrezultat;
//}
////      ShowMessage(rr.userdata);
//
//      if rr.napaka then begin
//        MessageDlg(PrevedenTekst('Pri programiranju metra kartice je prišlo do napake (napaka: '+rr.napaka_opis+' )! ') , mtError , [ mbOK ] , 0 );
//      end
//      else begin
//      end;
//
//      deinit;
//      FreeLibrary(dllnit);
//    end;
//  end;

  procedure MetraNovaKarticaXML;
  var
    rezultat : string;

    procedure ZapisiV_LOG;
    var
      AsciiFile:TextFile;
      FileName,Vrstica,koda : string;
    begin
      try
        FileName := ExeFilePath + 'METRA_LOG_'+IntToStr(Globals.TekociObrat)+'.TXT';

        if not FileExists(FileName) then begin
          AssignFile(AsciiFile,FileName);
          Rewrite(AsciiFile);
          system.Reset(AsciiFile);
          system.Append(AsciiFile);
          Write(AsciiFile,'[PRIJAVA]');
          Flush(AsciiFile);
          CloseFile(AsciiFile);
        end;

        Vrstica := 'Prenos st. card '+
                   Pad(FloatToStr(Prijava),10) +
                   Pad(DateTimeToStr(DatumOd),22)+
                   Pad(DateTimeToStr(M_A_UraDo),22)+
                   Pad(IntToStr(Access),10) +
                   StKart;

        if rezultat <> 'OK' then
          koda := ' NAPAKA - '+rezultat
        else
          koda := ' OK';

        with TIniFile.Create(FileName) do begin
          WriteString('PRIJAVA', Pad(DateTimeToStr(Now),22)+Vrstica,koda);
          Free;
        end;

      except
      end;
    end;

    procedure ObdelajKartico(Acc : LongInt; D_Od, UraDo : TDateTime);
    begin
      rezultat := BrisiPisiKartico(METRAURL,IntToStr(MetraXML_pos_prm),IntToStr(MetraXML_user_prm),IntToStr(Acc), StKart, IntToStr(TekocaOseba),D_Od,UraDo);

      if (KartAI<>0) AND (rezultat = 'OK') then begin

        dmKartPrij.Exec('update KARTPRIJ set STEV_KARTICE = ' + #39+StKart+#39+
                        ' where KART_AI = ' + IntToStr(KartAI),'DBRECEPC');

      end;

      ZapisiKronologijo;

      if MetraLog_prm then
        ZapisiV_LOG;


      if rezultat <> 'OK' then begin
        MessageDlg(PrevedenTekst('Pri programiranju metra kartice je prišlo do napake (napaka: '+rezultat+' )! ') , mtError , [ mbOK ] , 0 );
      end
      else begin
      end;

    end;


  var
    StDec : Int64;
    StHex : string;
  begin

    METRAURL := MetraXML_link_prm + ':' + IntToStr(MetraXML_port_prm) + '/';

    if not (MetraZapestnicaRFID_prm and (not Nova)) then begin

      if DecToHexVCV_Metra_prm then begin
        // 1276868621 DEC => 4C1B780D HEX
        StDec:=StrToInt64(StKart);
        StHex:=IntToHex(StDEC,0);
        StKart := StHex;
        StKart := LeftPadChr(StKart,8,'0');
      end;

     {   if DolzinaVCV_Metra_prm<>0 then
          StKart := Copy(StKart,1,DolzinaVCV_Metra_prm);

        if PrefixVCV_Metra_prm <> '' then
          StKart := PrefixVCV_Metra_prm + StKart
        else
          StKart := '0009000000000000000000' + StKart;
        //StKart := '0009000000000000004D00000000' + StKart;
      }

      if DecToHexVCV_Metra_prm OR
         (Length(StKart) = 8) OR
         ((Length(StKart) = 14) AND (Copy(StKart,9,6)='000000')) then
        StKart := '0009000000000000004D00000000' + Copy(StKart,1,8)
      else
        StKart := '0009000000000000000000' + StKart;
    end;

{       if (Length(StKart) = 4) OR
          ((Length(StKart) = 7) AND (Copy(StKart,5,3)='000')) then
         StKart := '0009000000000000004D00000000' + Copy(StKart,1,4)
       else
         StKart := '0009000000000000000000' + StKart;}



//---------
//      if Nova AND Pisi_FirstStorno_prm then begin
//        ticketErase(StKart,IntToStr(TekocaOseba),METRAURL);
//        Sleep(100);
//      end;
//
//      if InvalidVhod AND (AccessInvalid<>0) then
////        rr:= ItemIssue(MetraXML_pos_prm,MetraXML_user_prm,IntToStr(AccessInvalid),StKart,IntToStr(TekocaOseba),FloatToStr(Prijava),'Gost',DatumOd,M_A_UraDo)
//        rezultat := BrisiPisiKartico(METRAURL,IntToStr(MetraXML_pos_prm),IntToStr(MetraXML_user_prm),IntToStr(AccessInvalid),StKart,IntToStr(TekocaOseba),DatumOd,M_A_UraDo)
//      else
//        rezultat := BrisiPisiKartico(METRAURL,IntToStr(MetraXML_pos_prm),IntToStr(MetraXML_user_prm),IntToStr(Access),       StKart,IntToStr(TekocaOseba),DatumOd,M_A_UraDo);
////        BrisiPisiKartico(METRAURL,METRAPOS,METRAUSER,METRAITEM,'1234567',METRAUSERDATA,date,date+1);
//
//      if (KartAI<>0) AND (rezultat = 'OK') then begin
//
////         if DecToHexVCV_Metra_prm OR
////            (Length(StKart) = 8) OR
////            ((Length(StKart) = 14) AND (Copy(StKart,9,6)='000000')) then
////           StKart := '0009000000000000004D00000000' + Copy(StKart,1,8)
////         else
////           StKart := '0009000000000000000000' + StKart;
//
//        dmKartPrij.Exec('update KARTPRIJ set STEV_KARTICE = ' + #39+StKart+#39+
//                        ' where KART_AI = ' + IntToStr(KartAI),'DBRECEPC');
//
//      end;
//
//      ZapisiKronologijo;
//
//      if MetraLog_prm then
//        ZapisiV_LOG;
//
//
//      if rezultat <> 'OK' then begin
//        MessageDlg(PrevedenTekst('Pri programiranju metra kartice je prišlo do napake (napaka: '+rezultat+' )! ') , mtError , [ mbOK ] , 0 );
//      end
//      else begin
//      end;
//------


    if Nova and Metra_MultiAccess_prm then begin

      ticketErase(StKart,IntToStr(TekocaOseba),METRAURL);
      Sleep(100);

      if InvalidVhod AND (AccessInvalid<>0) then
        ObdelajKartico(AccessInvalid, DatumOd, M_A_UraDo)
      else
        ObdelajKartico(Access, DatumOd, M_A_UraDo);


      dmKartPrij.Query('select coalesce(CENIK.M_ACCESS,STORITEV.M_ACCESS) M_ACCESS, M_ACCESS_VELJA_DO '+
                       ' from PREMESTITEV, STORITEV, CENIK '+
                       'where PREMESTITEV.CENIK_AI = CENIK.CENIK_AI '+
                        ' and STORITEV.M_ACCESS_OK = 1 '+
                        ' and coalesce(CENIK.M_ACCESS,STORITEV.M_ACCESS,0) <> 0 '+
                        ' and PREMESTITEV.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE '+
                        ' and PREMESTITEV.STORITEV_ID = STORITEV.STORITEV_ID '+
                        ' and (PREMESTITEV.STATUS = ''A'' or PREMESTITEV.DAT_KON >= '+FormatSQLDate(Date)+') '+
                        ' and (PREMESTITEV.OBLIKA_STORITVE = 1 OR (PREMESTITEV.OBLIKA_STORITVE = 0 and PREMESTITEV.DAT_ZAC >= '+FormatSQLDate(Date)+')) '+
//                        ' and PREMESTITEV.OBLIKA_STORITVE = 1 '+
                        ' and PREMESTITEV.VRSTA_STORITVE > 4 '+
                        ' and PREMESTITEV.PRIJAVA_ID = '+IntToStr(Prijava)+
                      ' order by PREMESTITEV.PREMESTITEV_ID desc', 'dbRecepc');

      while (not dmKartPrij.SQL.Eof) do begin

        Access := dmKartPrij.SQL.FieldByName('M_ACCESS').AsInteger;

        if dmKartPrij.SQL.FieldByName('M_ACCESS_VELJA_DO').Value <> NULL then
          A_UraDo := dmKartPrij.SQL.FieldByName('M_ACCESS_VELJA_DO').AsDateTime
        else
          A_UraDo := M_A_UraDo;

        ObdelajKartico(Access, DatumOd, A_UraDo);


        dmKartPrij.SQL.Next;
      end;
    end

    else begin
      if MetraAccess_IzListe_prm then
        ObdelajKartico(Access, DatumOd, M_A_UraDo)
      else if InvalidVhod AND (AccessInvalid<>0) then
        ObdelajKartico(AccessInvalid, DatumOd, M_A_UraDo)
      else
        ObdelajKartico(Access, DatumOd, M_A_UraDo);
    end;
  end;


  function Read_RFID(ID : integer; var StK : string) : boolean;
  var
    OK : boolean;
  begin
    OK := false;
    repeat

      OK := frmKomunikacija.PisiRFID(ID, StK);

      if OK then begin

        if (ID<>4) then begin

          if (StK<>'') AND KarticaNiOK(StK) then begin
            SplosnaNapaka('Neustrezna kartica, izloèite jo iz uporabe!');
            OK := false;
            Result := false;
          end
          else if (StK<>'') then begin
            dmKartprij.RazveljaviKartico(2, StK);
            Result := true;
          end
          else begin
            SplosnaNapaka('Postaja ni poslala številke kartice. Preveri napako!');
            OK := false;
            Result := false;
          end;
        end
        else
          Result := true;

      end
      else
        Result := false;

      {if MetraLog_prm then
        ZapisiV_LOG;}
      if OK then
        ZapisiKronologijo

      else if not OK then
        OK := MessageDlg(PrevedenTekst('Pri programiranju kartice je prišlo do napake ! ')+#13#13+
                         PrevedenTekst('Ali ponovim postopek programiranja kartice?'),mtWarning,[mbYes,mbNo],0)=mrNo;

    until OK;
  end;


begin
  try
    if MetraZapestnicaRFID_prm then begin

      if KartAI<>0 then begin
        dmKartPrij.Query('select STEV_KARTICE '+
                          ' from KARTPRIJ '+
                         ' where STEV_KARTICE <> rtrim(cast(KART_AI as char(80))) '+
                           ' and KART_AI = ' + IntToStr(KartAI),'DBRECEPC');
        if not dmKartPrij.Prazno then
          StKart := dmKartPrij.SQL.FieldByName('STEV_KARTICE').AsString
        else
          StKart := '';
      end
      else if StK = '' then begin
        dmKartPrij.Query('select STEV_KARTICE '+
                          ' from KARTPRIJ '+
                         ' where STEV_KARTICE <> rtrim(cast(KART_AI as char(80))) '+
                           ' and PRIJAVA_ID='+IntToStr(Prijava),'DBRECEPC');
        if not dmKartPrij.Prazno then
          StKart := dmKartPrij.SQL.FieldByName('STEV_KARTICE').AsString
        else
          StKart := '';
      end
      else
        StKart := StK;

      if Nova or (StKart='') then begin
        Nova := true;

        Tekst := PrevedenTekst('Potrditev programiranja kartice - zapestnica?')+#13#13+
                     PrevedenTekst('  Gost    : ')+ImeG+#13+
                     PrevedenTekst('  Soba    : ')+IntToStr(Soba)+#13;
        if frmPotrdiBox.PotrdiIzbiro(1,Tekst, InvalidVhod, Bazen) then begin
          if not Read_RFID(0, StKart) then
            StKart := '';
        end;
      end;

    end
    else begin
      if KartAI<>0 then begin
        dmKartPrij.Query('select ST_KARTICE '+
                          ' from KARTPRIJ '+
                         ' where ST_KARTICE <> rtrim(cast(KART_AI as char(80))) '+
                           ' and KART_AI = ' + IntToStr(KartAI),'DBRECEPC');
        if not dmKartPrij.Prazno then
          StKart := dmKartPrij.SQL.FieldByName('ST_KARTICE').AsString
        else
          StKart := '';
      end
      else if StK = '' then begin
        dmKartPrij.Query('select ST_KARTICE '+
                          ' from KARTPRIJ '+
                         ' where ST_KARTICE <> rtrim(cast(KART_AI as char(80))) '+
                           ' and PRIJAVA_ID='+IntToStr(Prijava),'DBRECEPC');
        if not dmKartPrij.Prazno then
          StKart := dmKartPrij.SQL.FieldByName('ST_KARTICE').AsString
        else
          StKart := '';
      end
      else
        StKart := StK;
    end;

    if StKart <> '' then begin

      if Int(DatumOd) <= Date then
        DatumOd := Now
      else
        DatumOd := Int(DatumOd) + EncodeTime(0, 1, 0, 0);
        //DatumOd := Int(DatumOd) + EncodeTime(MetraStartUra, 0, 0, 0);


      if (M_A_UraDo = 0) AND (Frac(DatumDo)=0) then
        M_A_UraDo := Int(DatumDo) + EncodeTime(23, 59, 0, 0)
      else if (M_A_UraDo = 0) OR (Frac(M_A_UraDo) < Frac(DatumDo)) then
        M_A_UraDo := DatumDo
      else
        M_A_UraDo := Int(DatumDo) + Frac(M_A_UraDo);

      AccessInvalid := ACCESS_Invalid_prm;
      Poisci_M_Hotel_TipProstor;

      if MetraAccess_IzListe_prm then begin
        repeat
          Access := ListaMETRA_ACCESS(Obrat);
        until Access<>0;
      end;


      MetraNovaKarticaXML;

    end;
  except
  end;
end;


procedure ObdelajVingCard(ID, Komanda : byte; Priseli : boolean;
                          Soba_old,Soba_new : word; Prijava : LongInt; ImeGosta : string;
                          DatumOd,DatumDo : TDateTime; StCard : LongInt);
const
  MaxPoskus = 3;
var
  Tip_K : string;
  Ime1,Ime2,Room : WideString;
  D_Od,D_Do : Double;

  Poskus,Koda : Integer;
  OK : boolean;
  BackData : WordBool;

  procedure ProkaziPodatkeKartice;
  begin
    if D_od=0 then
      ShowMessage('     Kartica je prazna       ')
    else
      ShowMessage('       PODATKI O GOSTU'+#13#13+
                  '   Ime gosta  : '+Ime1+' '+Ime2+#13+
                  '   Soba       : '+Room+#13+
                  '   Prihod     : '+FormatDateTime('dd.mm.yyyy hh:nn',D_Od)+#13+
                  '   Odhod      : '+FormatDateTime('dd.mm.yyyy hh:nn',D_Do));
  end;

  procedure KontrolaPoskusa;
  begin
    Inc(poskus);
    if poskus>MaxPoskus then begin
      SplosnaNapaka('Napaka komunikacije');
      OK := true;
    end;
  end;

  procedure KontrolaKode;
  begin
    OK := true;
    case Koda of
      0    : begin
               {ShowMessage('Operacija uspešno zakljuèena');}
             end;
      -1   : begin
               OK := false;
               SplosnaNapaka('Zapis na kartico preko VingCard sistema ni mogoè. Preveri napako!');
               {SplosnaNapaka('Napaka komande');}
             end;
      -2   : SplosnaNapaka('Napaka komunikacije z VingCard sistemom');
      -3   : SplosnaNapaka('Neprepoznavno sporoèilo iz VingCard sistema');
      -5   : begin
               OK := false;
               SplosnaNapaka('VingCard postaja je zasedena. Preveri napako!');
             end;
      -8   : begin
               OK := false;
               SplosnaNapaka('Zapis na kartico preko VingCard sistema ni mogoè. Preveri napako!');
             end;
      else   begin
               SplosnaNapaka(PrevedenTekst('Napaka med podatki - koda : ')+IntToStr(Koda));
             end;
    end;
  end;

  function ObstajaVecGostovVSobi : boolean;
  begin
    Result := false;

    dmKartPrij.Query('select PRIJAVA_ID,IMEGOSTA,DAT_PRI,DAT_ODH from KARTPRIJ' +
                     ' where PROSTOR_ID='+IntToStr(Soba_old)+
                       ' and TIP_KART='+#39{'R'}+Tip_K+#39, 'DBRECEPC');

    while (not dmKartPrij.SQL.Eof) AND
          (dmKartPrij.SQL.FieldByName('PRIJAVA_ID').AsInteger=Prijava) AND
          (dmKartPrij.SQL.FieldByName('DAT_ODH').AsDateTime<=Int(DatumOd)) do
      dmKartPrij.SQL.Next;

    if (not dmKartPrij.SQL.Eof) AND
       (dmKartPrij.SQL.FieldByName('PRIJAVA_ID').AsInteger<>Prijava) AND
       (dmKartPrij.SQL.FieldByName('DAT_ODH').AsDateTime>Int(DatumOd)) then
      Result := MessageDlg(PrevedenTekst('POTRDI PRISELITEV GOSTA!')+#13#13+
                           PrevedenTekst('V sobi biva ')+
                           dmKartPrij.SQL.FieldByName('IMEGOSTA').AsString+' : '+
                           FormatDateTime('dd.mm.yyyy',dmKartPrij.SQL.FieldByName('DAT_PRI').AsDateTime)+' - '+
                           FormatDateTime('dd.mm.yyyy',dmKartPrij.SQL.FieldByName('DAT_ODH').AsDateTime),mtConfirmation,[mbYes,mbNo],0)=mrYes;
  end;

  procedure ZapisiKronologijo;
  var
    Opis : string;
  begin
    try
      case ID of
        0 : Opis := 'KARTICA - PREDPRIJAVA';
        1 : Opis := 'KARTICA - PRIJAVA';
        2 : Opis := 'KARTICA - PONOVNA PRIJAVA';
        3 : Opis := 'KARTICA - DNEVNA';
      end;

      Opis := Opis + ' -K:'+IntToStr(StCard)+' P:'+IntToStr(Prijava)+' -'+copy(ImeGosta,1,30) +
                     ' -Soba:'+IntToStr(Soba_new)+' '+FormatDateTime('dd.mm',DatumOd)+
                                                  '-'+FormatDateTime('dd.mm',DatumDo);
      dmKronologija.VpisiKronologijo(Globals.TekociObrat,TekocaOseba,now,Opis);
    except
    end;
  end;

begin
  if PisiVingCard_prm then begin
    BackData := Komanda = 6;
    OK := false;
    Poskus := 1;

    if Priseli then
      Tip_K := 'P'     { predpriprava }
    else
      Tip_K := 'R';

    if Komanda = 1 then
      Priseli := ObstajaVecGostovVSobi;

    frmDelamPozor.PrikazOpozorilo('  Vstavi kartico v VingCard sistem ','Èakam...');
    repeat
      Koda := dmKartPrij.VingCard.ObdelajGosta(Komanda,Priseli, Soba_old,Soba_new, Prijava,
                                        ImeGosta, DatumOd, DatumDo, StCard);
      if Koda = 0 then begin
        frmDelamPozor.PrikazOpozorilo('  Èitam rezultat iz VingCard sistema ','Èakam...');
        Koda := dmKartPrij.VingCard.CitajRezultat(BackData,Ime1,Ime2,Room,D_Od,D_Do);

        KontrolaKode;

        if not OK then begin
          KontrolaPoskusa;
          if not OK then
            frmDelamPozor.PrikazOpozorilo('  Ponovno pošiljanje podatkov v VingCard sistem ','Èakam...');
        end

        else if (Koda=0) AND BackData then
          ProkaziPodatkeKartice

        else
          ZapisiKronologijo;

      end
      else begin
        frmDelamPozor.PrikazOpozorilo('  Napaka v komunikaciji z VingCard sistemom ','Èakam...');
        KontrolaKode;
      end;

    until OK;
    frmDelamPozor.Close;
  end;
end;

{-----------------------------------------------------------------}
(*Procedure PrecitajMetra;
label
99;
var
  ini : TIniFile;
  filename : String;
  filenamepom : array[ 0 .. MAX_PATH + 1 ] of Char;
  size : Integer;

begin
try
  if filename='' then Begin
  size := MAX_PATH;
  if LCC_DEI_GetFileName( filenamepom , size ) = 0
    then filename := StrPas( filenamepom )
    else MessageDlg( 'Error!' , mtError , [ mbOK ] , 0 );
  end
  else
   filename:=PotLCC_prm + 'LCC.DEI';
   DeleteFile( filename );
   ini := TIniFile.Create( filename );
   // write Main section
   ini.WriteString( 'Main' , 'Signature' , 'Info' );
   ini.WriteString( 'Main' , 'Handle' , 'Sihot' );
   ini.WriteString( 'Main' , 'State' , '1' );
   ini.free;

   if LCC_DEI_InfoAndDone <> 0 then
    MessageDlg( 'Error!' , mtError , [ mbOK ] , 0 );

  ini := TIniFile.Create( filename );
  case ini.ReadInteger( 'Main' , 'State' , 0 ) of
    1 :  MessageDlg( 'File is created.' , mtInformation , [ mbOK ] , 0 );
    2 :  MessageDlg( 'File is in process.' , mtInformation , [ mbOK ] , 0 );
    3 :  MessageDlg( Format( 'File is processed. Card number = "%s"' , [ ini.ReadString( 'Info' , 'Card' , '' ) ] ) , mtInformation , [ mbOK ] , 0 );
    else MessageDlg( 'Error!' , mtError , [ mbOK ] , 0 );
  end;
   99:
  ini.Free;
except
end;
end; *)


Procedure PisiMETRA(ID : byte; KartAI : LongInt; {Handle : String; Priseli_M : boolean;}
                         Access, Obrat_M, Soba_M : LongInt;
                         Prijava_M : Double;
                         GostID_M, ImeGosta_M : string;
                         DatumOd_M,DatumDo_M : TDateTime);

label
99;
var
  ini : TIniFile;
  {Handle,}filename : String;
  filenamepom : array[ 0 .. MAX_PATH + 1 ] of Char;
  M_Hotel, MObrat, Duplikat, size : Integer;

  {lHandle : String;}
  lPriseli_M : boolean;
  lAccess, lSoba_M : LongInt;
  lPrijava_M : Double;
  lGostID_M, lImeGosta_M : string;
  lDatumOd_M,lDatumDo_M : TDateTime;
  DnevPocitek : boolean;

  St_card : string;

  function ObstajaVecGostovVSobi : boolean;
  begin
    Result := false;

    dmKartPrij.Query('select PRIJAVA_ID,IMEGOSTA,DAT_PRI,DAT_ODH from KARTPRIJ' +
                     ' where PROSTOR_ID='+IntToStr(lSoba_M)+
                       ' and OBRAT_ID='+IntToStr(Obrat_M)+
                       ' and PRIJAVA_ID<>'+FloatToStr(lPrijava_M)+
                       ' and (TIP_KART='+#39'R'+#39+' OR TIP_KART='+#39'S'+#39+' OR TIP_KART='+#39'Q'+#39+' OR TIP_KART='+#39'P'+#39+' OR TIP_KART='+#39'O'+#39+' OR TIP_KART='+#39'Y'+#39+')', 'DBRECEPC');

    while (not dmKartPrij.SQL.Eof) AND
          {(dmKartPrij.SQL.FieldByName('PRIJAVA_ID').AsInteger=Prijava) AND}
          (dmKartPrij.SQL.FieldByName('DAT_ODH').AsDateTime<=Int(lDatumOd_M)) do
      dmKartPrij.SQL.Next;

    if (not dmKartPrij.SQL.Eof) AND
       {(dmKartPrij.SQL.FieldByName('PRIJAVA_ID').AsInteger<>Prijava) AND}
       (dmKartPrij.SQL.FieldByName('DAT_ODH').AsDateTime>Int(lDatumOd_M)) then
      Result := true;

    {if Result then
      MessageDlg('POTRDI PRISELITEV GOSTA!'+#13#13+
                 'V sobi biva '+
                 dmKartPrij.SQL.FieldByName('IMEGOSTA').AsString+' : '+
                 FormatDateTime('dd.mm.yyyy',dmKartPrij.SQL.FieldByName('DAT_PRI').AsDateTime)+' - '+
                 FormatDateTime('dd.mm.yyyy',dmKartPrij.SQL.FieldByName('DAT_ODH').AsDateTime),mtConfirmation,[mbYes,mbNo],0);}
  end;

  procedure Poisci_M_Hotel_TipProstor;
  begin
    try
      dmKartPrij.Query('select TIP_PROSTOR.M_HOTEL '+
                         'from PROSTOR,TIP_PROSTOR '+
                         'where PROSTOR.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID '+
                          ' and PROSTOR.OBRAT_ID = '+IntToStr(Obrat_M)+
                          ' and PROSTOR.PROSTOR_ID = '+IntToStr(Soba_M) , 'DBRECEPC');

      if (not dmKartPrij.SQL.Eof) AND (dmKartPrij.SQL.FieldByName('M_HOTEL').Value <> NULL) then
         {(dmKartPrij.SQL.FieldByName('M_HOTEL').AsInteger<>0) then}

        M_Hotel := dmKartPrij.SQL.FieldByName('M_HOTEL').AsInteger;

    except
    end;
  end;

  procedure ZapisiKronologijo;
  var
    Opis : string;
  begin
    try
      case ID of
        0 : Opis := 'KARTICA - PREDPRIJAVA';
        1 : Opis := 'KARTICA - PRIJAVA';
        2 : Opis := 'KARTICA - PONOVNA PRIJAVA';
        3 : Opis := 'KARTICA - DNEVNA';
      end;

      Opis := Opis + ' -K:'+St_card+' P:'+FloatToStr(lPrijava_M)+' -'+copy(lImeGosta_M,1,30) +
                     ' -Soba:'+IntToStr(lSoba_M)+' '+FormatDateTime('dd.mm',lDatumOd_M)+
                                                 '-'+FormatDateTime('dd.mm',lDatumDo_M);
      dmKronologija.VpisiKronologijo(Obrat_M,TekocaOseba,now,Opis);
    except
    end;
  end;

begin

{$IFDEF MERTA_LCC}

  //Handle := 'ROS';
  //Handle := 'Sihot';
  {lHandle := Handle;}
  {lPriseli_M := Priseli_M;}
  lAccess := Access;
  lSoba_M := Soba_M;
  lPrijava_M := Prijava_M;
  lGostID_M := GostID_M;
  lImeGosta_M := ImeGosta_M;
  lDatumOd_M := DatumOd_M;
  lDatumDo_M := DatumDo_M;



try
//  ACCESS:=9007; //ŠIFRA STORITVE V METRA SISTEMU !!!!

  if ObstajaVecGostovVSobi then
    Duplikat := 2
  else
    Duplikat := 1;

  if MetraObrat_prm then
    MObrat := lSoba_M div 1000;

  if ModTisoc_prm then
    lSoba_M := lSoba_M mod 1000;

  if MetraPrefiksSoba_prm <> 0 then
    lSoba_M := lSoba_M + MetraPrefiksSoba_prm;

  {lGostID_M := LPadS(lGostID_M,20,'0');}

  DnevPocitek := false;
  if (Frac(lDatumOd_M)<>0) AND (Frac(lDatumDo_M)<>0) then begin
    DnevPocitek := true;
  end;

  if filename='' then Begin
    size := MAX_PATH;
    if LCC_DEI_GetFileName( filenamepom , size ) = 0 then
      filename := StrPas( filenamepom )
    else
      MessageDlg( 'Error!' , mtError , [ mbOK ] , 0 );
    end
  else
    filename:=PotLCC_prm + 'LCC.DEI';


    DeleteFile( filename );
    ini := TIniFile.Create( filename );
   // 1 korak
      // write Main section
      ini.WriteString( 'Main' , 'Signature' , 'Sale' );
      ini.WriteString( 'Main' , 'Handle' , Handle_prm );
      ini.WriteString( 'Main' , 'State' , '1' );

      // enumerate Inputs - one card

      if MINI_LCC_prm then begin
        ini.WriteString( 'Input' , '1' , 'Input 1' );
        ini.WriteString( 'Input 1' , 'Type' , '2' );
        ini.WriteString( 'Input 1' , 'Access' , IntToStr(lAccess) );
        ini.WriteString( 'Input 1' , 'Access Data' , 'Input 1 A' );

        ini.WriteString( 'Input 1 A' , 'IntEdit_Days' , IntToStr(Trunc(lDatumDo_M) - Trunc(lDatumOd_M) + 1));
      end

      else if DrugiInput_prm then begin
        ini.WriteString( 'Input' , '1' , 'Input 1' );
        ini.WriteString( 'Input' , '2' , 'Input 2' );

        ini.WriteString( 'Input 1' , 'Type' , '2' );
        ini.WriteString( 'Input 1' , 'Hotel' , IntToStr(MetraHotel_prm) );
        ini.WriteString( 'Input 1' , 'Hotel Data' , 'Hotel data 1' );
        if ObvezenGost_prm then
          ini.WriteString( 'Input 1' , 'Name' , lGostID_M );
  //      ini.WriteString( 'Input 1' , 'Name' , lImeGosta_M );
  //      ini.WriteString( 'Input 1' , 'Name' , 'ID HIT (123456..11)' );

        ini.WriteString( 'Hotel data 1' , 'Type' , '2' );
        {if MetraObrat_prm then
          ini.WriteString( 'Hotel data 1' , 'IntEdit_K1' , InTtoStr(MObrat) );}
        ini.WriteString( 'Hotel data 1' , 'IntEdit_K1' , InTtoStr(lSoba_M) );
        ini.WriteString( 'Hotel data 1' , 'Duplicate' , IntToStr(Duplikat) );
        ini.WriteString( 'Hotel data 1' , 'MaskEdit_AbsoluteDate_From' , FormatDateTime('yyyymmdd',lDatumOd_M));
        ini.WriteString( 'Hotel data 1' , 'MaskEdit_AbsoluteDate_To' , FormatDateTime('yyyymmdd',lDatumDo_M));


        // set Input 2 - card data
        ini.WriteString( 'Input 2' , 'Type' , '2' );
        ini.WriteString( 'Input 2' , 'Access' , IntToStr(lAccess) );
        ini.WriteString( 'Input 2' , 'Access Data' , 'Access Data 2' );


        ini.WriteString( 'Access Data 2' , 'MaskEdit_AbsoluteDate_From' , FormatDateTime('yyyymmdd',lDatumOd_M));
        ini.WriteString( 'Access Data 2' , 'MaskEdit_AbsoluteDate_To' ,  FormatDateTime('yyyymmdd',lDatumDo_M));
      end

      else begin
        ini.WriteString( 'Input' , '1' , 'Input 1' );

        // set Input 1 - card data
        ini.WriteString( 'Input 1' , 'Type' , '2' );


        if DnevPocitek then
          M_Hotel := MetraHotelDP_prm
        else begin
          if (Recepcija_prm='HIT') AND (lSoba_M >= 3101) AND (lSoba_M <= 3318) then
            M_Hotel := 3   {maestral}
          else
            M_Hotel := MetraHotel_prm;
        end;

        Poisci_M_Hotel_TipProstor;

        ini.WriteString( 'Input 1' , 'Hotel' , IntToStr(M_Hotel) );


        ini.WriteString( 'Input 1' , 'Hotel Data' , 'Hotel data 1' );

        if Access<>0 then
          ini.WriteString( 'Input 1' , 'Access' , IntToStr(Access) );

        ini.WriteString( 'Input 1' , 'Access Data' , 'Access Data 1' );
        if ObvezenGost_prm then   {HIT Gost_id}
          ini.WriteString( 'Input 1' , 'Name' , lGostID_M );
  //      ini.WriteString( 'Input 1' , 'Name' , ImeGosta );
  //      ini.WriteString( 'Input 1' , 'Name' , 'ID HIT (123456..11)' );

        ini.WriteString( 'Hotel data 1' , 'Type' , '2' );
        {if MetraObrat_prm then
          ini.WriteString( 'Hotel data 1' , 'IntEdit_K1' , InTtoStr(MObrat) );}
        ini.WriteString( 'Hotel data 1' , 'IntEdit_K1' , InTtoStr(lSoba_M) );
        ini.WriteString( 'Hotel data 1' , 'Duplicate' , IntToStr(Duplikat) );
        ini.WriteString( 'Hotel data 1' , 'MaskEdit_AbsoluteDate_From' , FormatDateTime('yyyymmdd',lDatumOd_M));
        ini.WriteString( 'Hotel data 1' , 'MaskEdit_AbsoluteDate_To' , FormatDateTime('yyyymmdd',lDatumDo_M));

        if DnevPocitek then begin
          ini.WriteString( 'Hotel data 1' , 'MaskEdit_Time_From' , FormatDateTime('yyyymmddhhnn',lDatumOd_M));
          ini.WriteString( 'Hotel data 1' , 'MaskEdit_Time_To' , FormatDateTime('yyyymmddhhnn',lDatumDo_M));
        end;


        ini.WriteString( 'Access Data 1' , 'MaskEdit_AbsoluteDate_From' , FormatDateTime('yyyymmdd',lDatumOd_M));
        ini.WriteString( 'Access Data 1' , 'MaskEdit_AbsoluteDate_To' ,  FormatDateTime('yyyymmdd',lDatumDo_M));

        if DnevPocitek then begin
          ini.WriteString( 'Access Data 1' , 'MaskEdit_Time_From' , FormatDateTime('yyyymmddhhnn',lDatumOd_M));
          ini.WriteString( 'Access Data 1' , 'MaskEdit_Time_To' , FormatDateTime('yyyymmddhhnn',lDatumDo_M));
        end;
      end;


      ini.Free;

// 2 korak
  if LCC_DEI_SaleAndBill <> 0 then
    MessageDlg( 'Error!' , mtError , [ mbOK ] , 0 );
 // 3 korak
  ini := TIniFile.Create( filename );

  if (not ObvezenGost_prm) AND (not PisiVCV_Metra_prm ) then begin  {ni HIT Gost_id}
    case ini.ReadInteger( 'Main' , 'State' , 0 ) of
      {1 :  MessageDlg( 'File is created.' , mtInformation , [ mbOK ] , 0 );
       2 :  MessageDlg( 'File is in process.' , mtInformation , [ mbOK ] , 0 );}
      3 :  begin
             St_card := ini.ReadString( 'Card' , '1' , '' );

             dmKartprij.RazveljaviKartico(1, St_card);
             dmKartPrij.Exec('update KARTPRIJ set ST_KARTICE = ' + #39+St_card+#39+
                             ' where KART_AI = ' + IntToStr(KartAI),'DBRECEPC');
                             {' where PRIJAVA_ID = ' + FloatToStr(lPrijava_M) +
                               ' and TIP_KART = ' + #39+TipK+#39,'DBRECEPC');}
           end;
      else MessageDlg(PrevedenTekst('Error! - Napaka pri programiranju karte!') , mtError , [ mbOK ] , 0 );
    end;
  end;

  ZapisiKronologijo;

99:
  ini.Free;
except
end;
{$ENDIF}
end;


Procedure PisiMETRA_OCX(ID : byte; KartAI : LongInt; {Handle : String; Priseli_M : boolean;}
                         Access, Obrat_M, Soba_M : LongInt;
                         Prijava_M : Double;
                         GostID_M, ImeGosta_M : string;
                         DatumOd_M,DatumDo_M : TDateTime;
                         M_H_OK,M_A_OK : boolean; M_A_UraDo : TDateTime;
                         InvalidVhod : boolean;
                         Soba_zapest : byte);

var
  MObrat, size, M_Hotel, AccessInvalid : Integer;
  Duplikat : boolean;

  lPriseli_M, OK : boolean;
  lAccess, lSoba_M, MetraPrefiksSoba : LongInt;
  lPrijava_M : Double;
  lGostID_M, lImeGosta_M : string;
  lDatumOd_M,lDatumDo_M : TDateTime;
  DnevPocitek : boolean;
  Status : integer;
  StatusOpis : string;
  M_gost, St_card : string;

  function ObstajaVecGostovVSobi : boolean;
  begin
    Result := false;

    dmKartPrij.Query('select PRIJAVA_ID,IMEGOSTA,DAT_PRI,DAT_ODH from KARTPRIJ' +
                     ' where PROSTOR_ID='+IntToStr(lSoba_M)+
                       ' and OBRAT_ID='+IntToStr(Obrat_M)+
                       ' and PRIJAVA_ID<>'+FloatToStr(lPrijava_M)+
                       ' and (TIP_KART='+#39'R'+#39+' OR TIP_KART='+#39'S'+#39+' OR TIP_KART='+#39'Q'+#39+' OR TIP_KART='+#39'P'+#39+' OR TIP_KART='+#39'O'+#39+' OR TIP_KART='+#39'Y'+#39+')', 'DBRECEPC');

    while (not dmKartPrij.SQL.Eof) AND
          {(dmKartPrij.SQL.FieldByName('PRIJAVA_ID').AsInteger=Prijava) AND}
          (dmKartPrij.SQL.FieldByName('DAT_ODH').AsDateTime<=Int(lDatumOd_M)) do
      dmKartPrij.SQL.Next;

    if (not dmKartPrij.SQL.Eof) AND
       {(dmKartPrij.SQL.FieldByName('PRIJAVA_ID').AsInteger<>Prijava) AND}
       (dmKartPrij.SQL.FieldByName('DAT_ODH').AsDateTime>Int(lDatumOd_M)) then
      Result := true;

    {if Result then
      MessageDlg('POTRDI PRISELITEV GOSTA!'+#13#13+
                 'V sobi biva '+
                 dmKartPrij.SQL.FieldByName('IMEGOSTA').AsString+' : '+
                 FormatDateTime('dd.mm.yyyy',dmKartPrij.SQL.FieldByName('DAT_PRI').AsDateTime)+' - '+
                 FormatDateTime('dd.mm.yyyy',dmKartPrij.SQL.FieldByName('DAT_ODH').AsDateTime),mtConfirmation,[mbYes,mbNo],0);}
  end;

  procedure Poisci_M_Hotel_TipProstor;
  begin
    try
      if Recepcija_prm='BLED_GHT' then
        dmKartPrij.Query('select nvl(KAT_OBRAT.M_HOTEL,TIP_PROSTOR.M_HOTEL) as M_HOTEL, '+
                                'nvl(KAT_OBRAT.M_ACCESS_INVALID,0) as M_ACCESS_INVALID, '+
                                'nvl(KAT_OBRAT.M_PREFIKS_SOBA,0) as M_PREFIKS_SOBA '+
                           'from PROSTOR,TIP_PROSTOR, '+
                                '(select KATEGORIJA_ID, M_HOTEL, M_ACCESS, M_ACCESS_INVALID, M_PREFIKS_SOBA from KATEGORIJA_OBRAT where KATEGORIJA_OBRAT.OBRAT_ID='+IntToStr(Obrat_M)+') KAT_OBRAT '+
                           'where TIP_PROSTOR.KATEGORIJA_ID = KAT_OBRAT.KATEGORIJA_ID(+) '+
                            ' and PROSTOR.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID '+
                            ' and PROSTOR.OBRAT_ID = '+IntToStr(Obrat_M)+
                            ' and PROSTOR.PROSTOR_ID = '+IntToStr(Soba_M) , 'DBRECEPC')
      else
        dmKartPrij.Query('select TIP_PROSTOR.M_HOTEL, 0.0 M_ACCESS_INVALID, 0.0 M_PREFIKS_SOBA '+
                           'from PROSTOR,TIP_PROSTOR '+
                           'where PROSTOR.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID '+
                            ' and PROSTOR.OBRAT_ID = '+IntToStr(Obrat_M)+
                            ' and PROSTOR.PROSTOR_ID = '+IntToStr(Soba_M) , 'DBRECEPC');

      if (not dmKartPrij.SQL.Eof) then begin

        if dmKartPrij.SQL.FieldByName('M_HOTEL').AsInteger <> 0 then
          M_Hotel := dmKartPrij.SQL.FieldByName('M_HOTEL').AsInteger;

        if dmKartPrij.SQL.FieldByName('M_ACCESS_INVALID').AsInteger <> 0 then
          AccessInvalid := dmKartPrij.SQL.FieldByName('M_ACCESS_INVALID').AsInteger;

        if dmKartPrij.SQL.FieldByName('M_PREFIKS_SOBA').AsInteger <> 0 then
          MetraPrefiksSoba := dmKartPrij.SQL.FieldByName('M_PREFIKS_SOBA').AsInteger;

      end;

    except
    end;
  end;

  procedure ZapisiV_LOG;
  var
    AsciiFile:TextFile;
    FileName : string;
  begin
    try
      FileName := ExeFilePath + 'METRA_LOG_'+IntToStr(Obrat_M)+'.TXT';

      if not FileExists(FileName) then begin
        AssignFile(AsciiFile,FileName);
        Rewrite(AsciiFile);
        system.Reset(AsciiFile);
        system.Append(AsciiFile);
        Write(AsciiFile,'[PRIJAVA]');
        Flush(AsciiFile);
        CloseFile(AsciiFile);
      end;

      with TIniFile.Create(FileName) do begin
        WriteString('PRIJAVA', Pad(FloatToStr(lPrijava_M),10) +
                               Pad(Copy(M_Gost,1,29),30) +
                               Pad(IntToStr(lSoba_M),10) +
                               Pad(DateTimeToStr(Now),22)+
                               Pad(DateTimeToStr(lDatumOd_M),22)+
                               Pad(DateTimeToStr(lDatumDo_M),22)+
                               Pad(IntToStr(M_Hotel),10) +
                               Pad(IntToStr(lAccess),10) +
                               IntToStr(Ord(Duplikat)),
                               IntToStr(Status)+','+St_card);
        Free;
      end;

(*
LCC_ENC_OK = 0; izdelno OK
LCC_ENC_ErrorParam = - 1; parametrov za zapis ni možno prebrati oz. receptor nima pravice za izdelavo kartice
LCC_ENC_NotUserCard = - 2; interna uporaba
LCC_ENC_NotCompatibleCard = - 3; interna uporaba
LCC_ENC_CardValid = - 4; veljavne/neuporabljene kartice ni možno prepisati
LCC_ENC_ErrorReadWrite = - 5; interna napaka kodirnika...
LCC_ENC_ErrorComm = - 6; napaka na COM portu, zaseden itd...
LCC_ENC_NoCard = - 7; v primeru, da receptor pritsne Cancel v oknu za izdajo kartice
*)

    except
    end;
    {lPrijava_M,M_Gost,lSoba_M,lDatumOd_M,lDatumDo_M,Duplikat,M_Hotel,lAccess}
  end;

  procedure ZapisiKronologijo;
  var
    Opis : string;
  begin
    try
      case ID of
        0 : Opis := 'KARTICA - PREDPRIJAVA';
        1 : Opis := 'KARTICA - PRIJAVA';
        2 : Opis := 'KARTICA - PONOVNA PRIJAVA';
        3 : Opis := 'KARTICA - DNEVNA';
      end;

      Opis := Opis + ' -K:'+St_card+' P:'+FloatToStr(lPrijava_M)+' -'+copy(M_Gost,1,30) +
                     ' -Soba:'+IntToStr(lSoba_M)+' '+FormatDateTime('dd.mm',lDatumOd_M)+
                                                 '-'+FormatDateTime('dd.mm',lDatumDo_M)+
                     ' -Access:'+IntToStr(lAccess);
      dmKronologija.VpisiKronologijo(Obrat_M,TekocaOseba,now,Opis);
    except
    end;
  end;

  function PisiMetra_XML(Hotel,Access,Soba : Integer;
                         DatumOd,DatumDo : TDateTime;
                         Duplikat,InvalidVhod : boolean; Gost : string;
                         H_OK,A_OK : boolean; A_DatumDo : TDateTime;
                         var StCard : string; var St : string) : boolean;
  var
    dllnit:Thandle;
    init:TMinit;
    deinit:TMdeinit;
    GetCard:TMgetCard;
    ItemIssue:TMitemIssue;
    ticketErase:TTicketErase;

    r:TKartica;
    rr:TIIrezultat;
    StK : string;
  begin
    dllnit:=LoadLibrary('METRA.dll');
    if dllnit>0 then begin
      @init:=GetProcAddress(dllnit,'init');
      @deinit:=GetProcAddress(dllnit,'deinit');
      @GetCard:=GetProcAddress(dllnit,'GetCard');
      @ItemIssue:=GetProcAddress(dllnit,'ItemIssue');
      @ticketErase:=GetProcAddress(dllnit,'TicketErase');

      init(MetraXML_link_prm, MetraXML_port_prm);

      StCard := '';
      StK := '';

      frmDelamPozor.PrikazOpozorilo('  Približaj kartico programatorju ','Èakam...');

      r:= GEtcard(MetraXML_pos_prm,MetraXML_device_prm,MetraXML_Timeout_prm,0);
//      ShowMessage(r.Stevlka);
      StK := r.Stevlka;
      StCard := r.Stevlka;//StK;

      Result := StCard <> '';

      if Result then begin

        frmDelamPozor.PrikazOpozorilo('  Priprana podatkov za sistem METRA ','Èakam...');

        if Pisi_FirstStorno_prm then
         ticketErase(StK,IntToStr(TekocaOseba));

        if MetraXML_ZaSobo_prm then
          rr:= ItemIssue(MetraXML_pos_prm,MetraXML_user_prm,IntToStr(Soba),StK,IntToStr(TekocaOseba),FloatToStr(lPrijava_M),W1250ToEU(Gost),DatumOd,A_DatumDo)
        else begin
          if InvalidVhod AND (AccessInvalid<>0) then
            rr:= ItemIssue(MetraXML_pos_prm,MetraXML_user_prm,IntToStr(AccessInvalid),StK,IntToStr(TekocaOseba),FloatToStr(lPrijava_M),W1250ToEU(Gost),DatumOd,A_DatumDo)
          else
            rr:= ItemIssue(MetraXML_pos_prm,MetraXML_user_prm,IntToStr(Access),StK,IntToStr(TekocaOseba),FloatToStr(lPrijava_M),W1250ToEU(Gost),DatumOd,A_DatumDo);
        end;

  {
             ItemIssue(pos,                                 -- ini parameter
                       user:Integer;                        -- ini parameter
                       item,                                -- Access = koda, ki definira prehode v metra sistemu; vrednost je ini parameter ali podana na storitvi, tipu prostora...
                       card ,                               -- številka kartice
                       userdata,                            -- oseba_id iz osebja
                       uid,                                 -- številka prijave gosta
                       description:ShortString;             -- ime gosta
                       datefrom,                            -- veljavnost
                       dateto:TdateTime):TIIrezultat;
  }
  //      ShowMessage(rr.userdata);

        if rr.napaka then begin
          Result := false;
          St := rr.napaka_opis;
        end
        else begin
          Result := true;
          St := '';
        end;
      end
      else
        St := 'Postaja ni poslala številke kartice. Preveri napako!';

      frmDelamPozor.Close;

      deinit;
      FreeLibrary(dllnit);
    end;
  end;

begin

  lAccess := Access;
  lSoba_M := Soba_M;
  lPrijava_M := Prijava_M;
  lGostID_M := GostID_M;
  lImeGosta_M := ImeGosta_M;
  lDatumOd_M := DatumOd_M;
  lDatumDo_M := DatumDo_M;

  Status := 0;
  StatusOpis := '';


try

  Duplikat := ObstajaVecGostovVSobi;

  if MetraObrat_prm then
    MObrat := lSoba_M div 1000;

  if ModTisoc_prm then
    lSoba_M := lSoba_M mod 1000;

  MetraPrefiksSoba := 0;
  {if MetraPrefiksSoba_prm <> 0 then
    lSoba_M := lSoba_M + MetraPrefiksSoba_prm;}

  {lGostID_M := LPadS(lGostID_M,20,'0');}

  DnevPocitek := false;
  if (Frac(lDatumOd_M)<>0) AND (Frac(lDatumDo_M)<>0) then begin
    DnevPocitek := true;
  end
  else begin

    if (PisiMetraOCX_XML_prm AND (Soba_zapest=2)) OR ((not PisiMetraOCX_XML_prm) AND MetraXML_prm) then begin
      if (ID = 0) AND (MetraXMLStartUra <> 0) then
        lDatumOd_M := Int(lDatumOd_M) + EncodeTime(MetraXMLStartUra, 0, 0, 0)

      else if (Int(lDatumOd_M) > Date) then
        lDatumOd_M := Int(lDatumOd_M) + EncodeTime(MetraXMLStartUra, 0, 0, 0)

      else
        lDatumOd_M := Int(lDatumOd_M) + Frac(Time);  {EncodeTime(13, 0, 0, 0);}


      lDatumDo_M := Int(lDatumDo_M) + EncodeTime(MetraXMLStopUra, 0, 0, 0);

      M_A_UraDo := lDatumDo_M;
    end
    else begin
      if (ID = 0) AND (MetraPPStartUra <> 0) then
        lDatumOd_M := Int(lDatumOd_M) + EncodeTime(MetraPPStartUra, MetraPPStartMin, 0, 0)

      else if (Int(lDatumOd_M) > Date) OR
         ((ID in [0,1]) AND (not MetraCheckInTakoj)) then
        lDatumOd_M := Int(lDatumOd_M) + EncodeTime(MetraStartUra, 0, 0, 0)

      else
        lDatumOd_M := Int(lDatumOd_M) + Frac(Time);  {EncodeTime(13, 0, 0, 0);}


      lDatumDo_M := Int(lDatumDo_M) + EncodeTime(MetraStopUra, MetraStopMin, 0, 0);

      if (M_A_UraDo = 0) OR (Frac(M_A_UraDo) < Frac(lDatumDo_M)) then
        M_A_UraDo := lDatumDo_M
      else
        M_A_UraDo := Int(lDatumDo_M) + Frac(M_A_UraDo);
    end;

  end;

  {if ((PisiMetraOCX_XML_prm AND (Soba_zapest=2)) OR ((not PisiMetraOCX_XML_prm) AND MetraXML_prm)) AND (M_A_UraDo = 0) then
    M_A_UraDo := Int(lDatumDo_M) + EncodeTime(23, 59, 0, 0)
  else if (M_A_UraDo = 0) OR (Frac(M_A_UraDo) < Frac(lDatumDo_M)) then
    M_A_UraDo := lDatumDo_M
  else
    M_A_UraDo := Int(lDatumDo_M) + Frac(M_A_UraDo);}


  AccessInvalid := ACCESS_Invalid_prm;

  if DnevPocitek then
    M_Hotel := MetraHotelDP_prm
  else begin
    if (Recepcija_prm='HIT') AND (lSoba_M >= 3101) AND (lSoba_M <= 3318) then
      M_Hotel := 3   {maestral}
    else
      M_Hotel := MetraHotel_prm;
  end;

  if M_H_OK then
    Poisci_M_Hotel_TipProstor
  else
    M_Hotel := 0;

  if MetraPrefiksSoba <> 0 then
    lSoba_M := lSoba_M + MetraPrefiksSoba
  else if MetraPrefiksSoba_prm <> 0 then
    lSoba_M := lSoba_M + MetraPrefiksSoba_prm;


  if ObvezenGost_prm then   {HIT Gost_id}
    M_Gost := lGostID_M
  else
    M_Gost := lImeGosta_M;


  OK := false;
  repeat

    if (PisiMetraOCX_XML_prm AND (Soba_zapest=2)) OR ((not PisiMetraOCX_XML_prm) AND MetraXML_prm) then
      OK := frmKomunikacija.PisiMETRA_XML(M_Hotel,lAccess,lSoba_M,lDatumOd_M,lDatumDo_M,Duplikat,InvalidVhod,AccessInvalid,lPrijava_M,M_Gost,
                               M_H_OK,M_A_OK, M_A_UraDo,
                               St_card, StatusOpis)
     { OK := PisiMETRA_XML(M_Hotel,lAccess,lSoba_M,lDatumOd_M,lDatumDo_M,Duplikat,InvalidVhod,M_Gost,
                               M_H_OK,M_A_OK, M_A_UraDo,
                               St_card, StatusOpis)  }
    else
      OK := Form_Main.PisiMETRA_ENC(M_Hotel,lAccess,lSoba_M,lDatumOd_M,lDatumDo_M,Duplikat,InvalidVhod,M_Gost,
                               M_H_OK,M_A_OK, M_A_UraDo,
                               St_card, Status);

    if OK then begin

      if (not ObvezenGost_prm) {AND (not PisiVCV_Metra_prm )} then begin  {ni HIT Gost_id}

        if (PisiMetraOCX_XML_prm AND (Soba_zapest=2)) OR ((not PisiMetraOCX_XML_prm) AND MetraXML_prm) OR PisiVCV_Metra_prm then begin
          if PisiMetra_STEV_KARTICE_prm then begin
            dmKartprij.RazveljaviKartico(2, St_card);
            dmKartPrij.Exec('update KARTPRIJ set STEV_KARTICE = ' + #39+St_card+#39+
                            ' where KART_AI = ' + IntToStr(KartAI),'DBRECEPC');
          end;
        end
        else begin
          dmKartprij.RazveljaviKartico(1, St_card);
          dmKartPrij.Exec('update KARTPRIJ set ST_KARTICE = ' + #39+St_card+#39+
                          ' where KART_AI = ' + IntToStr(KartAI),'DBRECEPC');
                        {' where PRIJAVA_ID = ' + FloatToStr(lPrijava_M) +
                          ' and TIP_KART = ' + #39+TipK+#39,'DBRECEPC');}
        end;
      end;

      ZapisiKronologijo;

      try
        CrnaListaMETRA_kartice_delete(StrToInt(St_card), Obrat_M);
      except
      end;
    end;

    if MetraLog_prm then
      ZapisiV_LOG;


    if not OK then begin
      if not MetraXML_prm then begin
        StatusOpis := '';
        case Status of
          0   : StatusOpis := IntToStr(Status)+' - izdelno OK';
          - 1 : StatusOpis := IntToStr(Status)+' - parametrov za zapis ni možno prebrati oz. receptor nima pravice za izdelavo kartice';
          - 2 : StatusOpis := IntToStr(Status)+' - interna uporaba';
          - 3 : StatusOpis := IntToStr(Status)+' - interna uporaba';
          - 4 : StatusOpis := IntToStr(Status)+' - veljavne/neuporabljene kartice ni možno prepisati';
          - 5 : StatusOpis := IntToStr(Status)+' - interna napaka kodirnika...';
          - 6 : StatusOpis := IntToStr(Status)+' - napaka na COM portu, zaseden itd...';
          - 7 : StatusOpis := IntToStr(Status)+' - v primeru, da receptor pritsne Cancel v oknu za izdajo kartice';
        end;
      end;

      OK := MessageDlg(PrevedenTekst('Pri programiranju kartice je prišlo do napake (koda: ')+StatusOpis+' )! '+#13#13+
                       PrevedenTekst('Ali ponovim postopek programiranja kartice?'),mtWarning,[mbYes,mbNo],0)=mrNo;
    end;

  until OK;


except
end;
end;

function GetMetraKartica : string;
var
  dllnit:Thandle;
  init:TMinit;
  deinit:TMdeinit;
  GetCard:TMgetCard;
  r:TKartica;
  StK : string;
begin
  dllnit:=LoadLibrary('METRA.dll');
  if dllnit>0 then begin
    @init:=GetProcAddress(dllnit,'init');
    @deinit:=GetProcAddress(dllnit,'deinit');
    @GetCard:=GetProcAddress(dllnit,'GetCard');

    init(MetraXML_link_prm, MetraXML_port_prm);

    r:= GEtcard(MetraXML_pos_prm,MetraXML_device_prm,MetraXML_Timeout_prm,0);
//      ShowMessage(r.Stevlka);
    StK := r.Stevlka;

    if StK<>'' then
      Result := StK
    else
      Result := '';

    deinit;
    FreeLibrary(dllnit);
  end;
end;


procedure CitajInPrikaziKartico;
var
  StCard, Tekst : string;
  OK : boolean;

  procedure CitajKonica;
  begin
    repeat

      StCard := beriID(KonicaPORT_prm);

      if  (StCard<>'')  then begin
        OK := true;

        dmKartPrij.Query('select KARTPRIJ.IMEGOSTA, KARTPRIJ.PROSTOR_ID, KARTPRIJ.DAT_PRI, KARTPRIJ.DAT_ODH, '+
                                'STR_MESTO.NAZIV, KARTPRIJ.OBRAT_ID, '+
                                'KARTPRIJ.REZERVACIJA_ID,KARTPRIJ.PRIJAVA_ID '+
                          ' from KARTPRIJ, STR_MESTO '+
                         ' where KARTPRIJ.OBRAT_ID = STR_MESTO.STR_MESTO_ID '+
                           ' and KARTPRIJ.TIP_KART in ('+#39+'R'+#39+','+#39+'S'+#39+','+#39+'P'+#39+','+ #39+'Q'+#39+','+#39+'Y'+#39+')'+
                           ' and KARTPRIJ.ST_KARTICE LIKE '+#39+StCard+#39, 'dbRecepc');

        if (not dmKartPrij.Prazno) AND (dmKartPrij.SQL.FieldByName('IMEGOSTA').AsString <> '') then
          Tekst := 'Gost: ' + dmKartPrij.SQL.FieldByName('IMEGOSTA').AsString +#13#13+
                   'Soba: ' + IntToStr(dmKartPrij.SQL.FieldByName('PROSTOR_ID').AsInteger) + '  '+
                                 dmKartPrij.SQL.FieldByName('NAZIV').AsString + ' - '+
                                 ' od '+FormatDateTime('dd.mm.yyyy',dmKartPrij.SQL.FieldByName('DAT_PRI').AsDateTime) +
                                 ' do '+FormatDateTime('dd.mm.yyyy',dmKartPrij.SQL.FieldByName('DAT_ODH').AsDateTime)
        else
          Tekst := ' Podatki o gostu niso poznani! ';


        MessageDlg(Tekst , mtInformation , [ mbOK ] , 0 );

      end;


      if not OK then
        OK := MessageDlg(PrevedenTekst('Pri èitanju kartice je prišlo do napake ! ')+#13#13+
                         PrevedenTekst('Ali ponovim postopek èitanja kartice?'),mtWarning,[mbYes,mbNo],0)=mrNo;

    until OK;
  end;

  procedure CitajSALTO;
  var
    Soba,Soba2 : string;
    D_od, D_do : TDateTime;

    function CitajKartico : boolean;
    var msg,rezultat : TSALTOMsg_LT;
    begin
      result := false;

      msg := TSALTOMsg_LT.Create(prm_SALTO_ENCODER,'R');
      rezultat := TSALTOMsg_LT(modulSALTO.PosljiSaltoCommand(msg));

      if(rezultat <> nil) then
      begin
        if(rezultat.Odgovor <> nil) then
        begin
          if(rezultat.Odgovor.IsError) then
          begin
            ShowMessage(rezultat.Odgovor.ErrorMsg);
          end
          else begin
            Soba := rezultat.Odgovor.PrebranaKartica.FirstRoom;

            Soba2:= rezultat.Odgovor.PrebranaKartica.SecondRoom;
            if (Soba2<>'') and (Soba<>Soba2) then
              Soba := Soba + ', ' + Soba2;

            D_od := rezultat.Odgovor.PrebranaKartica.Card_Start;
            D_do := rezultat.Odgovor.PrebranaKartica.Card_End;
            StCard := rezultat.Odgovor.SerijskaStevilkaKartice;
            result := true;
          end;
        end;
      end;
    end;


  begin
    repeat

      //StCard := CitajKartico;

      //if  (StCard<>'')  then begin
      if CitajKartico then begin

        OK := true;

        Tekst :=   'Kartica: ' +  StCard +#13#13+
                   'Soba: ' + Soba + '  '+
                                 ' od '+FormatDateTime('dd.mm.yyyy hh:nn',D_od) +
                                 ' do '+FormatDateTime('dd.mm.yyyy hh:nn',D_do) +#13#13;

        dmKartPrij.Query('select KARTPRIJ.IMEGOSTA, KARTPRIJ.PROSTOR_ID, KARTPRIJ.DAT_PRI, KARTPRIJ.DAT_ODH, '+
                                'STR_MESTO.NAZIV, KARTPRIJ.OBRAT_ID, '+
                                'KARTPRIJ.REZERVACIJA_ID,KARTPRIJ.PRIJAVA_ID '+
                          ' from KARTPRIJ, STR_MESTO '+
                         ' where KARTPRIJ.OBRAT_ID = STR_MESTO.STR_MESTO_ID '+
                           ' and KARTPRIJ.TIP_KART in ('+#39+'R'+#39+','+#39+'S'+#39+','+#39+'P'+#39+','+ #39+'Q'+#39+','+#39+'Y'+#39+')'+
                           ' and KARTPRIJ.ST_KARTICE LIKE '+#39+StCard+#39, 'dbRecepc');

        if (not dmKartPrij.Prazno) AND (dmKartPrij.SQL.FieldByName('IMEGOSTA').AsString <> '') then
          Tekst := Tekst +
                   'Gost: ' + dmKartPrij.SQL.FieldByName('IMEGOSTA').AsString +#13#13+
                   'Soba: ' + IntToStr(dmKartPrij.SQL.FieldByName('PROSTOR_ID').AsInteger) + '  '+
                                 dmKartPrij.SQL.FieldByName('NAZIV').AsString + ' - '+
                                 ' od '+FormatDateTime('dd.mm.yyyy',dmKartPrij.SQL.FieldByName('DAT_PRI').AsDateTime) +
                                 ' do '+FormatDateTime('dd.mm.yyyy',dmKartPrij.SQL.FieldByName('DAT_ODH').AsDateTime)
        else
          Tekst := Tekst + ' Podatki o gostu niso poznani! ';


        MessageDlg(Tekst , mtInformation , [ mbOK ] , 0 );

      end;


      if not OK then
        OK := MessageDlg(PrevedenTekst('Pri èitanju kartice je prišlo do napake ! ')+#13#13+
                         PrevedenTekst('Ali ponovim postopek èitanja kartice?'),mtWarning,[mbYes,mbNo],0)=mrNo;

    until OK;
  end;

begin
  OK := false;
  if MessageDlg('Potrdi èitanje kartice in prikaz podakov o gostu?',mtConfirmation,[mbYes,mbNo],0)=mrYes then

    if PisiKonica_prm then
      CitajKonica
    else if PisiSALTO_prm then
      CitajSALTO
    else if PisiRFID_prm then
//      CitajRFID;


end;

procedure ObdelajOrbitaLock(ID : byte; KartAI : LongInt;
                            Access, ObratId, Soba_old,Soba_new : LongInt; Prijava : LongInt; ImeGosta : string;
                            DatumOd,DatumDo : TDateTime);

//  function Kodiraj(ValidFrom:TDateTime;ValidTo:TDateTime;Building:integer;RoomNo:integer;RoomAdd:integer;CustomerNo:integer):double; external 'OrbitaCode.dll';

type
  TKodiraj = function(ValidFrom:TDateTime;ValidTo:TDateTime;Building:integer;RoomNo:integer;RoomAdd:integer;CustomerNo:integer):double;
var
  nit: THandle;
  Kodiraj: TKodiraj;

var
  Duplikat, DnevPocitek, OK : boolean;
  Priimek,Ime, StCard : string;
  Soba : word;
  StevCard : double;
{
var
  dev: IOrbitaSdkWrapper;
var
  con: Connect;
var
  conres: ConnectResponse;
var
  dcon: Disconnect;
var
  dconres: DisconnectResponse;

var
  init: Initialize;
var
  initresp: InitializeResponse;

var wcard:WriteCard;
var wcardres:WriteCardResponse;
    D1,D2:TXSDateTime;
}

  function ObstajaVecGostovVSobi : boolean;
  begin
    Result := false;

    dmKartPrij.Query('select PRIJAVA_ID,IMEGOSTA,DAT_PRI,DAT_ODH from KARTPRIJ' +
                     ' where PROSTOR_ID='+IntToStr(Soba)+
                       ' and OBRAT_ID='+IntToStr(ObratId)+
                       ' and PRIJAVA_ID<>'+FloatToStr(Prijava)+
                       ' and (TIP_KART='+#39'R'+#39+' OR TIP_KART='+#39'S'+#39+' OR TIP_KART='+#39'Q'+#39+' OR TIP_KART='+#39'P'+#39+' OR TIP_KART='+#39'O'+#39+' OR TIP_KART='+#39'Y'+#39+')', 'DBRECEPC');

    while (not dmKartPrij.SQL.Eof) AND
          {(dmKartPrij.SQL.FieldByName('PRIJAVA_ID').AsInteger=Prijava) AND}
          (dmKartPrij.SQL.FieldByName('DAT_ODH').AsDateTime<=Int(DatumOd)) do
      dmKartPrij.SQL.Next;

    if (not dmKartPrij.SQL.Eof) AND
       {(dmKartPrij.SQL.FieldByName('PRIJAVA_ID').AsInteger<>Prijava) AND}
       (dmKartPrij.SQL.FieldByName('DAT_ODH').AsDateTime>Int(DatumOd)) then
      Result := true;

  end;

  procedure ZapisiKronologijo;
  var
    Opis : string;
  begin
    try
      case ID of
        0 : Opis := 'KARTICA - PREDPRIJAVA';
        1 : Opis := 'KARTICA - PRIJAVA';
        2 : Opis := 'KARTICA - PONOVNA PRIJAVA';
        3 : Opis := 'KARTICA - DNEVNA';
      end;

      Opis := Opis + ' -K:'+StCard+' P:'+FloatToStr(Prijava)+' -'+copy(ImeGosta,1,30) +
                     ' -Soba:'+IntToStr(Soba)+' '+FormatDateTime('dd.mm',DatumOd)+
                                               '-'+FormatDateTime('dd.mm',DatumDo);
      dmKronologija.VpisiKronologijo(ObratId,TekocaOseba,now,Opis);
    except
    end;
  end;

  function KarticaOK : boolean;
  var
    Tekst : string;
  begin
    Result := StCard<>'';
    if Result then begin

      dmKartPrij.Query('select KARTPRIJ.IMEGOSTA, KARTPRIJ.PROSTOR_ID, KARTPRIJ.DAT_PRI, KARTPRIJ.DAT_ODH, '+
                              'STR_MESTO.NAZIV, KARTPRIJ.OBRAT_ID, '+
                              'KARTPRIJ.REZERVACIJA_ID,KARTPRIJ.PRIJAVA_ID '+
                        ' from KARTPRIJ, STR_MESTO '+
                       ' where KARTPRIJ.OBRAT_ID = STR_MESTO.STR_MESTO_ID '+
                         ' and KARTPRIJ.TIP_KART in ('+#39+'R'+#39+','+#39+'S'+#39+','+#39+'P'+#39+','+ #39+'Q'+#39+','+#39+'Y'+#39+')'+
                         ' and KARTPRIJ.ST_KARTICE LIKE '+#39+StCard+#39, 'dbRecepc');

      if (not dmKartPrij.Prazno) AND (dmKartPrij.SQL.FieldByName('IMEGOSTA').AsString <> '') AND
         (dmKartPrij.SQL.FieldByName('PRIJAVA_ID').AsInteger <> Prijava) then begin
        Tekst := 'KARTICA JE ŽE UPORABLJENE! PROGRAMIRANJE NI DOVOLJENO!'+#13#13+
                 'Kartico uporablje:'+#13#13+
                 'Gost: ' + dmKartPrij.SQL.FieldByName('IMEGOSTA').AsString +#13#13+
                 'Soba: ' + IntToStr(dmKartPrij.SQL.FieldByName('PROSTOR_ID').AsInteger) + '  '+
                               dmKartPrij.SQL.FieldByName('NAZIV').AsString + ' - '+
                               ' od '+FormatDateTime('dd.mm.yyyy',dmKartPrij.SQL.FieldByName('DAT_PRI').AsDateTime) +
                               ' do '+FormatDateTime('dd.mm.yyyy',dmKartPrij.SQL.FieldByName('DAT_ODH').AsDateTime);

        MessageDlg(Tekst , mtError , [ mbOK ] , 0 );
        Result := false;
      end;
    end;
  end;

begin
  StCard := '';


  nit := LoadLibrary(PCHAR(ExtractFilePath(Application.exename) + 'OrbitaCode.dll'));
  if nit > 0 then begin
    @Kodiraj := GetprocAddress(nit, 'Kodiraj');
  end;


  if ID=2 then  { premestitev }
    Soba := Soba_new
  else
    Soba := Soba_old;

  Duplikat := false;
  if ID<>3 then
    Duplikat := ObstajaVecGostovVSobi;

  DnevPocitek := false;
  if (Frac(DatumOd)<>0) AND (Frac(DatumDo)<>0) then begin
    DnevPocitek := true;
  end
  else begin
    if (Int(DatumOd) > Date) OR
       ((ID in [0,1]) AND (not MetraCheckInTakoj)) then
      DatumOd := Int(DatumOd) + EncodeTime(MetraStartUra, 0, 0, 0)
    else
      DatumOd := Int(DatumOd) + Frac(Time);  {EncodeTime(13, 0, 0, 0);}
    DatumDo := Int(DatumDo) + EncodeTime(MetraStopUra, MetraStopMin, 0, 0);
  end;


  dmGosti.RazbijPiimekImeGosta(ImeGosta, Priimek,Ime);
  if Priimek='' then
    Priimek:=' ';
  if Ime='' then
    Ime:=' ';


  try
    OK := false;
    repeat


     (* dev := GetIOrbitaSdkWrapper(false, OrbitaLockSERVER_prm, nil);
      con := Connect.Create;
      dcon := Disconnect.Create;
      conres := dev.Connect(con);
      if conres.ConnectResult = 0 then begin
        init := Initialize.Create;
        init.authCode := OrbitaLockUSER_prm;
        dev.Initialize(init);
        wcard:=WriteCard.Create;
        wcard.roomNumber := IntToStr(Soba);
        wcard.commonDoors:= OrbitaLockCommonDoors;


        D1:=TXSDateTime.Create;
        D1.AsDateTime:=DatumOd;
        D2:=TXSDateTime.Create;
        D2.AsDateTime:=DatumDo;
        wcard.arrivalDate:=D1;
        wcard.departureDate:=D2;
        wcard.guestName := ImeGosta;
        wcard.createCardDuplicate := Duplikat;
        wcardres:=dev.WriteCard(wcard);

        OK := wcardres.WriteCardResult >= 0;

        dconres := dev.Disconnect(dcon);
      end; *)

      StevCard := Kodiraj(DatumOd, DatumDo, Building_prm, Soba, 1, Prijava);

      OK := StevCard>0;
      if OK then begin
        StCard := FloatToStr(StevCard);
        if (StCard<>'') AND KarticaOK then begin
          dmKartprij.RazveljaviKartico(1, StCard);
          dmKartPrij.Exec('update KARTPRIJ set ST_KARTICE = ' + #39+StCard+#39+
                          ' where KART_AI = ' + IntToStr(KartAI),'DBRECEPC');
          OK := true;
        end
        else
          OK := false;
      end;

      if OK then
        ZapisiKronologijo;

      {if MetraLog_prm then
        ZapisiV_LOG;}

      if not OK then
        OK := MessageDlg(PrevedenTekst('Pri programiranju kartice je prišlo do napake ! ')+#13#13+
                         PrevedenTekst('Ali ponovim postopek programiranja kartice?'),mtWarning,[mbYes,mbNo],0)=mrNo;

    until OK;

  except
  end;

  if nit > 0 then
    freelibrary(nit);
end;

procedure ObdelajKonica(ID : byte; KartAI : LongInt;
                        Access, ObratId, Soba_old,Soba_new : LongInt; Prijava : LongInt; ImeGosta : string;
                        DatumOd,DatumDo : TDateTime);
var
  Duplikat, DnevPocitek, OK : boolean;
  Priimek,Ime : string;
  StCard : string;
  Soba : word;

  function ObstajaVecGostovVSobi : boolean;
  begin
    Result := false;

    dmKartPrij.Query('select PRIJAVA_ID,IMEGOSTA,DAT_PRI,DAT_ODH from KARTPRIJ' +
                     ' where PROSTOR_ID='+IntToStr(Soba)+
                       ' and OBRAT_ID='+IntToStr(ObratId)+
                       ' and PRIJAVA_ID<>'+FloatToStr(Prijava)+
                       ' and (TIP_KART='+#39'R'+#39+' OR TIP_KART='+#39'S'+#39+' OR TIP_KART='+#39'Q'+#39+' OR TIP_KART='+#39'P'+#39+' OR TIP_KART='+#39'O'+#39+' OR TIP_KART='+#39'Y'+#39+')', 'DBRECEPC');

    while (not dmKartPrij.SQL.Eof) AND
          {(dmKartPrij.SQL.FieldByName('PRIJAVA_ID').AsInteger=Prijava) AND}
          (dmKartPrij.SQL.FieldByName('DAT_ODH').AsDateTime<=Int(DatumOd)) do
      dmKartPrij.SQL.Next;

    if (not dmKartPrij.SQL.Eof) AND
       {(dmKartPrij.SQL.FieldByName('PRIJAVA_ID').AsInteger<>Prijava) AND}
       (dmKartPrij.SQL.FieldByName('DAT_ODH').AsDateTime>Int(DatumOd)) then
      Result := true;

  end;

  procedure ZapisiKronologijo;
  var
    Opis : string;
  begin
    try
      case ID of
        0 : Opis := 'KARTICA - PREDPRIJAVA';
        1 : Opis := 'KARTICA - PRIJAVA';
        2 : Opis := 'KARTICA - PONOVNA PRIJAVA';
        3 : Opis := 'KARTICA - DNEVNA';
      end;

      Opis := Opis + ' -K:'+StCard+' P:'+FloatToStr(Prijava)+' -'+copy(ImeGosta,1,30) +
                     ' -Soba:'+IntToStr(Soba)+' '+FormatDateTime('dd.mm',DatumOd)+
                                               '-'+FormatDateTime('dd.mm',DatumDo);
      dmKronologija.VpisiKronologijo(ObratId,TekocaOseba,now,Opis);
    except
    end;
  end;

  function KarticaOK : boolean;
  var
    Tekst : string;
  begin
    Result := StCard<>'';
    if Result then begin

      dmKartPrij.Query('select KARTPRIJ.IMEGOSTA, KARTPRIJ.PROSTOR_ID, KARTPRIJ.DAT_PRI, KARTPRIJ.DAT_ODH, '+
                              'STR_MESTO.NAZIV, KARTPRIJ.OBRAT_ID, '+
                              'KARTPRIJ.REZERVACIJA_ID,KARTPRIJ.PRIJAVA_ID '+
                        ' from KARTPRIJ, STR_MESTO '+
                       ' where KARTPRIJ.OBRAT_ID = STR_MESTO.STR_MESTO_ID '+
                         ' and KARTPRIJ.TIP_KART in ('+#39+'R'+#39+','+#39+'S'+#39+','+#39+'P'+#39+','+ #39+'Q'+#39+','+#39+'Y'+#39+')'+
                         ' and KARTPRIJ.ST_KARTICE LIKE '+#39+StCard+#39, 'dbRecepc');

      if (not dmKartPrij.Prazno) AND (dmKartPrij.SQL.FieldByName('IMEGOSTA').AsString <> '') AND
         (dmKartPrij.SQL.FieldByName('PRIJAVA_ID').AsInteger <> Prijava) then begin
        Tekst := 'KARTICA JE ŽE UPORABLJENE! PROGRAMIRANJE NI DOVOLJENO!'+#13#13+
                 'Kartico uporablje:'+#13#13+
                 'Gost: ' + dmKartPrij.SQL.FieldByName('IMEGOSTA').AsString +#13#13+
                 'Soba: ' + IntToStr(dmKartPrij.SQL.FieldByName('PROSTOR_ID').AsInteger) + '  '+
                               dmKartPrij.SQL.FieldByName('NAZIV').AsString + ' - '+
                               ' od '+FormatDateTime('dd.mm.yyyy',dmKartPrij.SQL.FieldByName('DAT_PRI').AsDateTime) +
                               ' do '+FormatDateTime('dd.mm.yyyy',dmKartPrij.SQL.FieldByName('DAT_ODH').AsDateTime);

        MessageDlg(Tekst , mtError , [ mbOK ] , 0 );
        Result := false;
      end;
    end;
  end;

begin

  if ID=2 then  { premestitev }
    Soba := Soba_new
  else
    Soba := Soba_old;

  Duplikat := false;
  if ID<>3 then
    Duplikat := ObstajaVecGostovVSobi;

  DnevPocitek := false;
  if (Frac(DatumOd)<>0) AND (Frac(DatumDo)<>0) then begin
    DnevPocitek := true;
  end
  else begin
    if (Int(DatumOd) > Date) OR
       ((ID in [0,1]) AND (not MetraCheckInTakoj)) then
      DatumOd := Int(DatumOd) + EncodeTime(MetraStartUra, 0, 0, 0)
    else
      DatumOd := Int(DatumOd) + Frac(Time);  {EncodeTime(13, 0, 0, 0);}
    DatumDo := Int(DatumDo) + EncodeTime(MetraStopUra, MetraStopMin, 0, 0);
  end;


  dmGosti.RazbijPiimekImeGosta(ImeGosta, Priimek,Ime);
  if Priimek='' then
    Priimek:=' ';
  if Ime='' then
    Ime:=' ';

  try
    OK := false;
    repeat

      if ID=3 then
        OK := berikarto(KonicaDRIVER_prm,KonicaSERVER_prm,KonicaUSER_prm,KonicaPASS_prm,KonicaPORT_prm,
                        DateToStr(date),DateToStr(DatumDo), Access)
      else
        OK := true;

      if OK then begin
        StCard := beriID(KonicaPORT_prm);

        if {(not ObvezenGost_prm) AND} (StCard<>'') AND (Length(StCard)<=30) AND KarticaOK then begin
          dmKartprij.RazveljaviKartico(1, StCard);
          dmKartPrij.Exec('update KARTPRIJ set ST_KARTICE = ' + #39+StCard+#39+
                          ' where KART_AI = ' + IntToStr(KartAI),'DBRECEPC');
          OK := true;
        end
        else
          OK := false;
      end;

      if OK then
        ZapisiKronologijo;

      {if MetraLog_prm then
        ZapisiV_LOG;}

      if not OK then
        OK := MessageDlg(PrevedenTekst('Pri programiranju kartice je prišlo do napake ! ')+#13#13+
                         PrevedenTekst('Ali ponovim postopek programiranja kartice?'),mtWarning,[mbYes,mbNo],0)=mrNo;

    until OK;

  except
  end;
end;

procedure StornoMETRA_kartice;
begin
  if Metra_ocx_prm then
    Form_Main.StornoMETRA_ENC;
end;

procedure ZapisiV_LOG_CrnaLista(ID,err, St_card, Obrat : integer);
var
  AsciiFile:TextFile;
  FileName,Vrstica,koda : string;
begin
  try
    FileName := ExeFilePath + 'METRA_LOG_'+IntToStr(Obrat)+'.TXT';

    if not FileExists(FileName) then begin
      AssignFile(AsciiFile,FileName);
      Rewrite(AsciiFile);
      system.Reset(AsciiFile);
      system.Append(AsciiFile);
      Write(AsciiFile,'[PRIJAVA]');
      Flush(AsciiFile);
      CloseFile(AsciiFile);
    end;

    case ID of
      1 : Vrstica := 'Vpis v crno listo - card '+IntToStr(St_card);
      2 : Vrstica := 'Brisanje crne liste - card '+IntToStr(St_card);
    end;

    case err of
      0 : koda := ' OK';
      1 : koda := ' NAPAKA';
    end;

    with TIniFile.Create(FileName) do begin
      WriteString('PRIJAVA', Pad(DateTimeToStr(Now),22)+Vrstica,koda);
      Free;
    end;

  except
  end;
end;

(*procedure CrnaListaMETRA_kartice(St_K, Obrat : integer);
var
  nit: Thandle;
  Insert: TInsert;
  Set_Server: TSet_Server;
begin
  if Metra_ocx_prm then begin

    nit := LoadLibrary('lcc_web_xxxx0007.dll');
    if nit > 0 then begin
      @Insert := GetprocAddress(nit, 'Insert');
      @Set_Server := GetprocAddress(nit, 'Set_Server');

      try
        Set_Server(MetraServer_prm);
        Insert(St_K);

        if MetraLog_prm then
          ZapisiV_LOG_CrnaLista(1,0, St_k, Obrat);
      except
        if MetraLog_prm then
          ZapisiV_LOG_CrnaLista(1,1, St_k, Obrat);
      end;
    end;
  end;
end;

{
        on E:exception do begin
          showmessage(E.message);
}

procedure CrnaListaMETRA_kartice_delete(St_K, Obrat : integer);
var
  nit: Thandle;
  Delete: TDelete;
  Set_Server: TSet_Server;
begin
  if Metra_ocx_prm then begin

    nit := LoadLibrary('lcc_web_xxxx0007.dll');
    if nit > 0 then begin
      @Delete := GetprocAddress(nit, 'Delete');
      @Set_Server := GetprocAddress(nit, 'Set_Server');

      try
        Set_Server(MetraServer_prm);
        Delete(St_K);

        if MetraLog_prm then
          ZapisiV_LOG_CrnaLista(2,0, St_k, Obrat);
      except
        if MetraLog_prm then
          ZapisiV_LOG_CrnaLista(2,1, St_k, Obrat);
      end;
    end;
  end;
end;  *)


procedure CrnaListaMETRA_kartice(St_K, Obrat : integer);
begin
  if Metra_ocx_prm then begin

    try
      LCCxxxx00071:=CoLCCxxxx0007.Create;
      LCCxxxx00071.Server:= MetraServer_prm;
      LCCxxxx00071.Insert(St_K);

      if MetraLog_prm then
        ZapisiV_LOG_CrnaLista(1,0, St_k, Obrat);
    except
      if MetraLog_prm then
        ZapisiV_LOG_CrnaLista(1,1, St_k, Obrat);
    end;
  end;
end;

procedure CrnaListaMETRA_kartice_delete(St_K, Obrat : integer);
begin
  if Metra_ocx_prm then begin

    try
      LCCxxxx00071:=CoLCCxxxx0007.Create;
      LCCxxxx00071.Server:= MetraServer_prm;
      LCCxxxx00071.Delete(St_K);

      if MetraLog_prm then
        ZapisiV_LOG_CrnaLista(2,0, St_k, Obrat);
    except
      if MetraLog_prm then
        ZapisiV_LOG_CrnaLista(2,1, St_k, Obrat);
    end;
  end;
end;

procedure OdjavaKartice(Prijava : LongInt);
var
  OK : boolean;
begin
  dmKartPrij.Query('select KP.ST_KARTICE,KP.STEV_KARTICE,KP.KART_AI,KP.IMEGOSTA,KP.OBRAT_ID,KP.PROSTOR_ID,KP.DAT_PRI,KP.DAT_ODH, P.SISTEM '+
                    ' from KARTPRIJ KP, PROSTOR P '+
                   ' where KP.PROSTOR_ID = P.PROSTOR_ID '+
                     ' and KP.PRIJAVA_ID='+IntToStr(Prijava),'DBRECEPC');
  if not dmKartPrij.Prazno then begin

    if PisiDataPan_prm then begin
      if KartDvojniSistem_prm then
        OK := dmKartPrij.SQL.FieldByName('SISTEM').AsInteger = 1
      else
        OK := true;

      if OK then
        ObdelajDATAPAN(4, dmKartPrij.SQL.FieldByName('KART_AI').AsInteger,
                          dmKartPrij.SQL.FieldByName('OBRAT_ID').AsInteger,
                          dmKartPrij.SQL.FieldByName('PROSTOR_ID').AsInteger, 0,
                          Prijava, '',
                          dmKartPrij.SQL.FieldByName('IMEGOSTA').AsString,
                          dmKartPrij.SQL.FieldByName('DAT_PRI').AsDateTime,
                          dmKartPrij.SQL.FieldByName('DAT_ODH').AsDateTime,
                          dmKartPrij.SQL.FieldByName('STEV_KARTICE').AsString);
    end

    else if PisiProTrade_prm then begin
      ObdelajProTrade(4, dmKartPrij.SQL.FieldByName('KART_AI').AsInteger,
                         dmKartPrij.SQL.FieldByName('OBRAT_ID').AsInteger,
                         dmKartPrij.SQL.FieldByName('PROSTOR_ID').AsInteger, 0,
                         Prijava,
                         dmKartPrij.SQL.FieldByName('IMEGOSTA').AsString,
                         dmKartPrij.SQL.FieldByName('DAT_PRI').AsDateTime,
                         dmKartPrij.SQL.FieldByName('DAT_ODH').AsDateTime,
                         dmKartPrij.SQL.FieldByName('ST_KARTICE').AsString);
    end
    else if PisiOnity_prm  AND (not OnityStornoSoba_prm) then begin
      PisiOnity(4, dmKartPrij.SQL.FieldByName('KART_AI').AsInteger, 0,
                   dmKartPrij.SQL.FieldByName('OBRAT_ID').AsInteger,
                   dmKartPrij.SQL.FieldByName('PROSTOR_ID').AsInteger,
                   Prijava, '',
                   dmKartPrij.SQL.FieldByName('IMEGOSTA').AsString,
                   dmKartPrij.SQL.FieldByName('DAT_PRI').AsDateTime,
                   dmKartPrij.SQL.FieldByName('DAT_ODH').AsDateTime,
                   dmKartPrij.SQL.FieldByName('ST_KARTICE').AsString);
    end;
  end;
end;

{-----------------------------------------------------------------}
procedure ObdelajMETRA(Komanda : byte; Priseli : boolean;
                       Ident, Soba : LongInt;
                       ImeGosta : string;
                       DatumOd,DatumDo : TDateTime);
var
  ImeIni,StKartice,element : string;
  OK : boolean;
  Tekst : string;

  procedure BrisiLCC_DEI;
  var
    FDat : Text;
  begin
    try
      Assign(FDat,ImeIni);
      Rewrite(FDat);
      Close(FDat);
    except
    end;
  end;

  procedure ObdelajLCC_DEI;
  begin
    with TIniFile.Create(ImeIni) do
      begin
        WriteString('MAIN', 'Signature','Sale');
        WriteString('MAIN', 'Handle',IntToStr(Ident));
        WriteInteger('MAIN', 'State', 1);

        element := IntToStr(Ident)+'-1';
        WriteString('INPUT', element, 'I '+element);

        WriteInteger('I '+element, 'Type', 2);
        WriteString('I '+element, 'Name', ImeGosta);
        WriteInteger('I '+element, 'Hotel', 4);
        WriteString('I '+element, 'Hotel data', 'I '+element+' H');

        WriteInteger('I '+element+' H', 'IntEdit_NumberOfDays', Trunc(DatumDo-DatumOd));
        WriteInteger('I '+element+' H', 'IntEdit_K1', Soba);
        Free;
      end;
  end;

  function PrecitajLCC_DEI : boolean;
  begin
    Result := false;
    StKartice := '';

    with TIniFile.Create(ImeIni) do
      begin
        StKartice := ReadString('Card',element,'');

        Free;
      end;

    Result := StKartice <> '';
  end;

  procedure PostaviStKartico;
  begin
    dmKartPrij.Exec('update KARTPRIJ set ST_KARTICE='+#39+StKartice+#39 +
                    ' where KART_AI = ' + IntToStr(Ident),'DBRECEPC');
  end;

begin
  if PisiMetra_prm then begin
    {if Komanda = 1 then
      Priseli := ObstajaVecGostovVSobi;}

    frmDelamPozor.PrikazOpozorilo('  Priprana podatkov za sistem METRA ','Èakam...');

    ImeIni := PotLCC_prm + 'LCC.DEI';
    BrisiLCC_DEI;

    ObdelajLCC_DEI;

    frmDelamPozor.Close;

    OK := false;
    repeat

      if MessageDlg(PrevedenTekst('Potrdi èitanje podatkov iz sistema METRA?'),mtConfirmation,[mbYes,mbNo],0)=mrYes then begin

        OK := PrecitajLCC_DEI;

        if OK then
          PostaviStKartico
        else
          OK := MessageDlg(PrevedenTekst('Podatki niso pripravljeni! Ponovitev èitanja podatkov iz sistema METRA?'),mtWarning,[mbYes,mbNo],0)=mrNo;

      end
      else
        OK := true;

    until OK;

  end;
end;

{-----------------------------------------------------------------}

function TdmKartPrij.InsertKartica(Tip:String;Znesek:Double;Vo:Integer):Boolean;
var
 imegosta, imestor, Znesek_str : String;
 DatumOd, DatumDo : TdateTime;
begin
  imegosta:='ZUNANJI';
  imestor:='INTERNA KARTICA';
  DatumOd:=Date;
  DatumDo:=Date;
  try
    dmKartPrij.Kart_ai:= dmAIKartPrij.NovaSifra('KART_AI');
    // dodaj kodiranje + leading and trailing 000000
    StKartice := IntToStr(dmKartPrij.Kart_ai);

    str(Znesek:13:2,Znesek_str);

    if Vo = 1 then Begin // Programiranje kartice
  {
       if not CardWriter.Zapis(StKartice) then Begin
          Result:=False;
          Abort;
       end;
  }
    end;
    st:='Insert into KARTPRIJ '+
                 '(KART_AI,TIP_KART,OBRAT_ID,IMEGOSTA,'+
                  'ST_KARTICE,DAT_PRI,DAT_ODH,NAZIVSTORITVE, ZAC_SALDO, SALDO) '+
                 'values ('+IntToStr(dmKartPrij.Kart_ai)+','+#39+Tip+#39+','+
                            IntToStr(TekociObratTmp)+','+
                            #39+DvaApostrofa(ImeGosta)+#39+','+
                            #39+StKartice+#39+','+
                            FormatSQLDate(DatumOd)+','+
                            FormatSQLDate(DatumDo)+','+
                            #39+DvaApostrofa(ImeStor)+#39+','+
                            Znesek_str+','+
                            Znesek_str+')';
    dmKartPrij.EXEC(ST,'DBRECEPC');
    Result := true;
  except
    Result := False;
  end;
end; // InsertKartica


function TdmKartPrij.UpdateSaldoKartica(Stevilka:String;Zac_saldo:Double;Znesek:Double):Boolean;
begin
  try
    st:='UPDATE KARTPRIJ SET ZAC_SALDO = ZAC_SALDO+'+FloatToStr(Zac_saldo)+', SALDO = SALDO+'+FloatToStr(ZNESEK)+' WHERE ST_KARTICE= '+#39+Stevilka+#39;
    dmKartPrij.Exec(st,'DBRECEPC');
    if dmKartPrij.SQL.RowsAffected > 0 then
       Result:=True
    else
       Result:=False;
  except
       Result:=False;
  end;
end;

function TdmKartPrij.RazveljaviKartico(ID:integer; Stevilka:String):Boolean;
var
  Stavek : string;
begin
  Result := false;
  try
    if MsSql then begin
      if ID=1 then
        Stavek := 'update KARTPRIJ set ST_KARTICE = '+#39+'xx'+#39+'+ST_KARTICE '+
                               ' where ST_KARTICE = '+#39+Stevilka+#39
      else
        Stavek := 'update KARTPRIJ set STEV_KARTICE = '+#39+'xx'+#39+'+STEV_KARTICE '+
                               ' where STEV_KARTICE = '+#39+Stevilka+#39;
    end
    else begin
      if ID=1 then
        Stavek := 'update KARTPRIJ set ST_KARTICE = '+#39+'xx'+#39+'||ST_KARTICE '+
                               ' where ST_KARTICE = '+#39+Stevilka+#39
      else
        Stavek := 'update KARTPRIJ set STEV_KARTICE = '+#39+'xx'+#39+'||STEV_KARTICE '+
                               ' where STEV_KARTICE = '+#39+Stevilka+#39;
    end;
    if KontrolaFirma_prm then
     Stavek := Stavek + ' and OBRAT_ID in (select STR_MESTO_ID from STR_MESTO where FIRMA = '+ IntToStr(RecpGlob.FirmaObrat)+')';

    dmKartPrij.Exec(Stavek,'DBRECEPC');
    Result := true;
  except
  end;
end;


function TdmKartPrij.DeleteKartica(Stevilka:String):Boolean;
begin
  Result := false;
  try
    dmKartPrij.Exec('DELETE KARTPRIJ WHERE ST_KARTICE= '+#39+Stevilka+#39,'DBRECEPC');
    Result := true;
  except
  end;
end;


function TdmKartPrij.CheckKartica(Stevilka:String):Double;
begin
  Result:=-1;
  try
    st:='SELECT ST_KARTICE, SALDO FROM KARTPRIJ WHERE ST_KARTICE= '+#39+Stevilka+#39;
    dmKartPrij.Query(st,'DBRECEPC');
    if not dmKartPrij.prazno then
       Result:=dmKartPrij.sql.FieldByName('SALDO').AsFloat
    else
       Result:=-1;
  except
  end;
end;

procedure TdmKartPrij.dmKartPrijCreate(Sender: TObject);
begin
  InicializirajGlobalneParametre;

  if PisiProTrade_prm and (not AdriaIR2_prm) then begin
    frmFidKC.TCPPort:= ProTrade_PORT_prm;
    frmFidKc.TCPAddress:= ProTrade_IP_prm;
//    frmFidKc.TCPAddress:= '192.168.2.46';
    frmFidKc.ConnectionTimeout:=ProTradeConnectionTimeout_prm; // time to wait for connection in 0,1s
    frmFidKc.AnswerTimeout:=ProTradeConnectionTimeout_prm; // time to wait for answer in 0,1s
    frmFidKc.ConnectionTime:=ProTradeConnectionTime_prm; //time to stay connected in ms
    frmFidKc.ShowForm:= true;
    frmFidKc.FormTime:= ProTradeFormTime_prm; //time to show the form
  end;

  if PisiVingCard_prm then begin
    Vingcard := CreateOleObject('VingcardAuto.AutoVingCard');
  end;

  if PisiVCVision_prm and (not VisionOnline_prm) then begin
    VC:= TVingCard.AutoCreate(IniDat_VCVision_prm);
//    VC.RegisterToVision;
  end;

  if PisiInhova_prm then begin
    INH:= TInhova.AutoCreate;
  end;

  if PisiMetra_prm AND (PotMetra_prm <> '') then begin
    WinExecAndWait32(PotMetra_prm,1);
  end;

{  try
    dmSql.Query('SELECT REZERVACIJA_ID FROM KARTPRIJ','DBRECEPC');
    if not dmSQL.PRAZNO then begin
      EXIT;
    end;
  except
  end;

  TRY
    if oracle then
      dmsql.exec('ALTER TABLE KARTPRIJ ADD (REZERVACIJA_ID NUMBER(7) null, DOLOCILO_ID NUMBER(7) null)','DBRECEPC');
    if MSSQL then
      dmsql.exec('ALTER TABLE KARTPRIJ ADD REZERVACIJA_ID FLOAT null, DOLOCILO_ID FLOAT null','DBRECEPC');
  except
  end;  }
end;

procedure KreirajVCV;
begin
  VC:= TVingCard.AutoCreate(IniDat_VCVision_prm);
end;

procedure RegistrirajVCV;
begin
{  while (not VC.socket.Active) and (not vc.koncan) do begin
    Application.ProcessMessages;
    sleep(1);
  end;

  VC.RegisterToVision;}
end;

procedure TdmKartPrij.dmKartPrijDestroy(Sender: TObject);
begin
  if PisiVCVision_prm and (not VisionOnline_prm) then begin
    VC.AutoDestroy;
  end;

  if PisiInhova_prm then begin
    INH.AutoDestroy;
  end;
end;


//--------------------------------------------------------------------

procedure OdjavaSobe_Kartice(Obrat, Soba : LongInt);
begin
  if PisiOnity_prm AND OnityStornoSoba_prm then
    PisiOnity(4, 0, 0, Obrat, Soba, 0, '0', '', Date, Date, '')
  else if PisiVCVision_prm AND VCV_StornoSoba_prm then
    ObdelajVCVision(4, 0, Obrat, Soba, Soba, 0,'', Date, Date, '')
  else if PisiSALTO_prm AND prm_SALTO_StornoSoba then
    ObdelajSALTO(4, 0, Obrat, Soba, Soba, 0,'', Date, Date, '');
end;

Procedure PisiONITY(ID : byte; KartAI : LongInt;
                     Access, Obrat_M, Soba_M : LongInt;
                     Prijava_M : Double;
                     GostID_M, ImeGosta_M : string;
                     DatumOd_M,DatumDo_M : TDateTime; St_Card : String);
type
  Tinit = function(SERVER, PORT: ShortString): boolean;
  Tposlji_onity = function(sendstr: ShortString): boolean;
  Tgetkartica = function: ShortString;
var
  nit: THandle;
  ini: Tinit;
  po:  Tposlji_onity;
  gk:  Tgetkartica;

var
  {Handle,}filename : String;
  filenamepom : array[ 0 .. MAX_PATH + 1 ] of Char;
  MObrat, M_Hotel, Duplikat, size : Integer;

  {lHandle : String;}
  lPriseli_M : boolean;
  lSoba : LongInt;
  lSoba2, lSoba3, lSoba4 : String;
  lPrijava : Double;
  lGostID, lImeGosta : string;
  lDatumOd,lDatumDo : TDateTime;
  DatumOd, DatumDo: String;
  DnevPocitek : boolean;
  Onity_param : String;
  lNovaKartica, lPriselitev, lCheckOut, lStKartic, lEjection : String;
  lAuthAssigned, lAuthDenied, lReceptor, lMsg1, lMsg2 : String;
  StCard : string;
  Hotel_str, Access_str : string;
  OK : boolean;
  TC : TTimer;

  procedure Poisci_M_Hotel_TipProstor;
  begin
    try
      dmKartPrij.Query('select TIP_PROSTOR.M_HOTEL '+
                         'from PROSTOR,TIP_PROSTOR '+
                         'where PROSTOR.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID '+
                          ' and PROSTOR.OBRAT_ID = '+IntToStr(Obrat_M)+
                          ' and PROSTOR.PROSTOR_ID = '+IntToStr(Soba_M) , 'DBRECEPC');

      if (not dmKartPrij.SQL.Eof) AND (dmKartPrij.SQL.FieldByName('M_HOTEL').Value <> NULL) then
        M_Hotel := dmKartPrij.SQL.FieldByName('M_HOTEL').AsInteger;


      dmKartPrij.Query('select coalesce(CENIK.M_ACCESS,STORITEV.M_ACCESS) M_ACCESS, M_ACCESS_VELJA_DO '+
                       ' from PREMESTITEV, STORITEV, CENIK '+
                       'where PREMESTITEV.CENIK_AI = CENIK.CENIK_AI '+
                        ' and STORITEV.M_ACCESS_OK = 1 '+
                        ' and coalesce(CENIK.M_ACCESS,STORITEV.M_ACCESS,0) <> 0 '+
                        ' and PREMESTITEV.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE '+
                        ' and PREMESTITEV.STORITEV_ID = STORITEV.STORITEV_ID '+
                        ' and (PREMESTITEV.STATUS = ''A'' or PREMESTITEV.DAT_KON >= '+FormatSQLDate(Date)+') '+
                        ' and (PREMESTITEV.OBLIKA_STORITVE = 1 OR (PREMESTITEV.OBLIKA_STORITVE = 0 and PREMESTITEV.DAT_ZAC >= '+FormatSQLDate(Date)+')) '+
//                        ' and PREMESTITEV.OBLIKA_STORITVE = 1 '+
                        ' and PREMESTITEV.VRSTA_STORITVE > 4 '+
                        ' and PREMESTITEV.PRIJAVA_ID = '+FloatToStr(lPrijava)+
                      ' order by PREMESTITEV.PREMESTITEV_ID desc', 'dbRecepc');
      if (not dmKartPrij.Prazno) AND (dmKartPrij.SQL.FieldByName('M_ACCESS').AsInteger=1) then
        Access := dmKartPrij.SQL.FieldByName('M_ACCESS').AsInteger;

    except
    end;
  end;


  function ObstajaVecGostovVSobi : boolean;
  begin
    Result := false;

    dmKartPrij.Query('select PRIJAVA_ID,IMEGOSTA,DAT_PRI,DAT_ODH from KARTPRIJ' +
                     ' where PROSTOR_ID='+IntToStr(lSoba)+
                       ' and OBRAT_ID='+IntToStr(Obrat_M)+
                       ' and PRIJAVA_ID<>'+FloatToStr(lPrijava)+
                       ' and (TIP_KART='+#39'R'+#39+' OR TIP_KART='+#39'S'+#39+' OR TIP_KART='+#39'Q'+#39+' OR TIP_KART='+#39'P'+#39+' OR TIP_KART='+#39'O'+#39+' OR TIP_KART='+#39'Y'+#39+')', 'DBRECEPC');

    while (not dmKartPrij.SQL.Eof) AND
          {(dmKartPrij.SQL.FieldByName('PRIJAVA_ID').AsInteger=Prijava) AND}
          (dmKartPrij.SQL.FieldByName('DAT_ODH').AsDateTime<=Int(lDatumOd)) do
      dmKartPrij.SQL.Next;

    if (not dmKartPrij.SQL.Eof) AND
       {(dmKartPrij.SQL.FieldByName('PRIJAVA_ID').AsInteger<>Prijava) AND}
       (dmKartPrij.SQL.FieldByName('DAT_ODH').AsDateTime>Int(lDatumOd)) then
      Result := true;

  end;

  procedure ZapisiKronologijo;
  var
    Opis : string;
  begin
    try
      if (ID=4) AND (Recepcija_prm='CATEZ') then begin
        Opis := 'KARTICA - BRISANJE SOBE';
        Opis := Opis + ' -Soba:'+IntToStr(lSoba);
        dmKronologija.VpisiKronologijo(Obrat_M,TekocaOseba,now,Opis);
      end
      else begin
        case ID of
          0 : Opis := 'KARTICA - PREDPRIJAVA';
          1 : Opis := 'KARTICA - PRIJAVA';
          2 : Opis := 'KARTICA - PONOVNA PRIJAVA';
          3 : Opis := 'KARTICA - DNEVNA';
          4 : Opis := 'KARTICA - BRISANJE';
        end;

        Opis := Opis + ' -K:'+StCard+' P:'+FloatToStr(lPrijava)+' -'+copy(lImeGosta,1,30) +
                       ' -Soba:'+IntToStr(lSoba)+' '+FormatDateTime('dd.mm',DatumOd_M)+
                                                 '-'+FormatDateTime('dd.mm',DatumDo_M);
        dmKronologija.VpisiKronologijo(Obrat_M,TekocaOseba,now,Opis);
      end;
    except
    end;
  end;

  function KarticaOK : boolean;
  var
    Tekst : string;
  begin
    Result := StCard<>'';
    if Result then begin

      dmKartPrij.Query('select KARTPRIJ.IMEGOSTA, KARTPRIJ.PROSTOR_ID, KARTPRIJ.DAT_PRI, KARTPRIJ.DAT_ODH, '+
                              'STR_MESTO.NAZIV, KARTPRIJ.OBRAT_ID, '+
                              'KARTPRIJ.REZERVACIJA_ID,KARTPRIJ.PRIJAVA_ID '+
                        ' from KARTPRIJ, STR_MESTO '+
                       ' where KARTPRIJ.OBRAT_ID = STR_MESTO.STR_MESTO_ID '+
                         ' and KARTPRIJ.TIP_KART in ('+#39+'R'+#39+','+#39+'S'+#39+','+#39+'P'+#39+','+ #39+'Q'+#39+','+#39+'Y'+#39+')'+
                         ' and KARTPRIJ.ST_KARTICE LIKE '+#39+StCard+#39, 'dbRecepc');

      if (not dmKartPrij.Prazno) AND (dmKartPrij.SQL.FieldByName('IMEGOSTA').AsString <> '') AND
         (dmKartPrij.SQL.FieldByName('PRIJAVA_ID').AsInteger <> lPrijava) then begin
        Tekst := 'KARTICA JE ŽE UPORABLJENE! PROGRAMIRANJE NI DOVOLJENO!'+#13#13+
                 'Kartico uporablje:'+#13#13+
                 'Gost: ' + dmKartPrij.SQL.FieldByName('IMEGOSTA').AsString +#13#13+
                 'Soba: ' + IntToStr(dmKartPrij.SQL.FieldByName('PROSTOR_ID').AsInteger) + '  '+
                               dmKartPrij.SQL.FieldByName('NAZIV').AsString + ' - '+
                               ' od '+FormatDateTime('dd.mm.yyyy',dmKartPrij.SQL.FieldByName('DAT_PRI').AsDateTime) +
                               ' do '+FormatDateTime('dd.mm.yyyy',dmKartPrij.SQL.FieldByName('DAT_ODH').AsDateTime);

        MessageDlg(Tekst , mtError , [ mbOK ] , 0 );
        Result := false;
      end;
    end;
  end;

  procedure ZapisiV_LOG;
  var
    AsciiFile:TextFile;
    FileName : string;
  begin
    try
      FileName := ExeFilePath + 'ONITY_LOG_'+IntToStr(Obrat_M)+'.TXT';

      if not FileExists(FileName) then begin
        AssignFile(AsciiFile,FileName);
        Rewrite(AsciiFile);
        system.Reset(AsciiFile);
        system.Append(AsciiFile);
        Write(AsciiFile,'[PRIJAVA]');
        Flush(AsciiFile);
        CloseFile(AsciiFile);
      end;

      with TIniFile.Create(FileName) do begin
        WriteString('PRIJAVA', Pad(FloatToStr(lPrijava),10) +
                               Pad(Copy(lImeGosta,1,29),30) +
                               Pad(IntToStr(lSoba),10) +
                               Pad(DateTimeToStr(Now),22)+
                               Pad(DateTimeToStr(DatumOd_M),22)+
                               Pad(DateTimeToStr(DatumDo_M),22)+
                               Pad(IntToStr(Ord(Duplikat)),3)+
                               Onity_param,
                               IntToStr(1)+','+StCard);
        Free;
      end;
    except
    end;
  end;

  function DecToBinStr(N: Integer): string;
  var
    S: string;
    i: Integer;
    Negative: Boolean;
  begin
    Negative := false;
    if N<0 then Negative:=True;
    N:=Abs(N);
    for i:=1 to SizeOf(N)*8 do
    begin
      if N<0 then S:=S+'1'
      else S:=S+'0';
      N:=N shl 1;
    end;
    Delete(S,1,Pos('1',S)-1);
    if Negative then S:='-'+S;
    Result:=LeftPadChr(S,16,'0');
  end;


begin
  if (ID=4) AND (not OnityStorno_prm) then
    Exit;

  if Recepcija_prm='CATEZ' then begin
    nit := LoadLibrary(PCHAR(ExtractFilePath(Application.exename) + 'ONITY.dll'));
    if nit > 0 then begin
      @ini := GetprocAddress(nit, 'init');
      @po  := GetProcAddress(nit, 'poslji_onity');
      @gk  := GetProcAddress(nit, 'getkartica');
    end;
  end;


  lNovaKartica := 'CN';
  lPriselitev := 'CC';
  lCheckOut := 'CO';

  lStKartic := IntToStr(Onity_encod_prm); // številka programatorja
  lEjection := 'E';
  lSoba := Soba_M;
  lSoba2 := ' ';
  lSoba3 := ' ';
  lSoba4 := ' ';
  lPrijava := Prijava_M;
  lGostID := GostID_M;
  lImeGosta := ImeGosta_M;

  DnevPocitek := false;
  if (Frac(DatumOd_M)<>0) AND (Frac(DatumDo_M)<>0) then begin
    DnevPocitek := true;
  end
  else begin
    DatumOd_M := Int(DatumOd_M) + Frac(Time);
    DatumDo_M := Int(DatumDo_M) + EncodeTime(12, 0, 0, 0);
  end;
  DatumOd := FormatDateTime('hhddmmyy',DatumOd_M);
  DatumDo := FormatDateTime('hhddmmyy',DatumDo_M);

  lAuthAssigned := ' ';
  lAuthDenied := ' ';
  lReceptor := 'Receptor';


// Igor 03.12.2013 >>
  if Recepcija_prm<>'CATEZ' then begin
    Poisci_M_Hotel_TipProstor;
    Hotel_str := DecToBinStr(M_Hotel);

    if Access=1 then
      Hotel_str[10] := '1';
    {Access_str := DecToBinStr(Access);}

    lAuthAssigned := Hotel_str;
  end;
// Igor 03.12.2013 <<



  if Recepcija_prm='CATEZ' then begin
    lMsg1 := 'GOST';
    lMsg2 := '301';
  end
  else begin
    lMsg1 := FloatToStr(lPrijava);
    lMsg2 := ImeGosta_M;
  end;


  try

    if ID=4 then begin
      if Recepcija_prm='CATEZ' then
        Onity_param := OnitySeparator_prm + lCheckOut +
                       OnitySeparator_prm + '0' +
                       OnitySeparator_prm + IntToStr(lSoba) +
                       OnitySeparator_prm
      else
        Onity_param := OnitySeparator_prm + lCheckOut +
                       OnitySeparator_prm + '0' +
                       OnitySeparator_prm + IntToStr(lSoba) +
                       OnitySeparator_prm + FloatToStr(lPrijava) +
                       OnitySeparator_prm;
    end

    else if ObstajaVecGostovVSobi then
      Onity_param := OnitySeparator_prm + lPriselitev +
                     OnitySeparator_prm + lStKartic +
                     OnitySeparator_prm + lEjection +
                     OnitySeparator_prm + IntToStr(lSoba) +
                     OnitySeparator_prm + lSoba2 +
                     OnitySeparator_prm + lSoba3 +
                     OnitySeparator_prm + lSoba4 +
                     OnitySeparator_prm + lAuthAssigned +
                     OnitySeparator_prm + lAuthDenied +
                     OnitySeparator_prm + DatumOd +
                     OnitySeparator_prm + DatumDo +
                     OnitySeparator_prm + lReceptor +
                     OnitySeparator_prm + lMsg1 +
                     OnitySeparator_prm + lMsg2 +
                     OnitySeparator_prm
    else
      Onity_param := OnitySeparator_prm + lNovaKartica +
                     OnitySeparator_prm + lStKartic +
                     OnitySeparator_prm + lEjection +
                     OnitySeparator_prm + IntToStr(lSoba) +
                     OnitySeparator_prm + lSoba2 +
                     OnitySeparator_prm + lSoba3 +
                     OnitySeparator_prm + lSoba4 +
                     OnitySeparator_prm + lAuthAssigned +
                     OnitySeparator_prm + lAuthDenied +
                     OnitySeparator_prm + DatumOd +
                     OnitySeparator_prm + DatumDo +
                     OnitySeparator_prm + lReceptor +
                     OnitySeparator_prm + lMsg1 +
                     OnitySeparator_prm + lMsg2 +
                     OnitySeparator_prm;

    //-------- Onity TEST Data ------------------------------
//    Onity_param := '|CN1|1|E|101||||||00010223|12020223||||';
    //-------------------------------------------------------

    OK := false;



    if Recepcija_prm='CATEZ' then begin

      repeat

        if Assigned(ini) then begin
          if ini(Onity_IP_prm, Onity_port_prm) then begin

            OK := po(Onity_param);

            if OK AND (ID<>4) AND OnityChechCardId_prm then begin
              StCard :=  gk;
              OK := false;
              if (StCard<>'') AND KarticaOK then begin
                dmKartprij.RazveljaviKartico(1, StCard);
                dmKartPrij.Exec('update KARTPRIJ set ST_KARTICE = ' + #39+StCard+#39+
                                ' where KART_AI = ' + IntToStr(KartAI),'DBRECEPC');
                OK := true;
              end;
            end;
          end;

          if OK then
            ZapisiKronologijo;

          if OnityLog_prm then
            ZapisiV_LOG;

          if not OK then
            OK := MessageDlg(PrevedenTekst('Pri programiranju kartice je prišlo do napake ! ')+#13#13+
                             PrevedenTekst('Ali ponovim postopek programiranja kartice?'),mtWarning,[mbYes,mbNo],0)=mrNo;
        end;

      until OK;

    end
    else begin
  //--------------
      repeat

        Onity_connect.ONITY_KONEC:=false;
        Onity_connect.Poslji_Onity(Onity_param);

        if (ID<>4) then begin

          frmDelamPozor.PrikazOpozorilo('  Èakam na kartico ','Èakam...');
          timeout := false;
          TC := Ttimer.create(Application);
          TC.Interval := 20000;
          TC.OnTimer := dmKartPrij.TCtimeout;
          TC.Enabled := true;

          while (Onity_connect.ONITY_KONEC=false) AND (not timeout) do begin
            Application.ProcessMessages;
            Sleep(100);
          end;

          TC.Free;
          frmDelamPozor.Close;

          if OnityChechCardId_prm then begin
            StCard :=  Onity_connect.StKartice_Onity; //beriID(KonicaPORT_prm);

            if (StCard<>'') AND KarticaOK then begin
              dmKartprij.RazveljaviKartico(1, StCard);
              dmKartPrij.Exec('update KARTPRIJ set ST_KARTICE = ' + #39+StCard+#39+
                              ' where KART_AI = ' + IntToStr(KartAI),'DBRECEPC');
              OK := true;
            end
            else
              OK := false;
          end
          else
            OK := Onity_connect.ONITY_OK;
        end
        else
          OK := true;

        if OK then
          ZapisiKronologijo;

        if OnityLog_prm then
          ZapisiV_LOG;

        if not OK then
          OK := MessageDlg(PrevedenTekst('Pri programiranju kartice je prišlo do napake ! ')+#13#13+
                           PrevedenTekst('Ali ponovim postopek programiranja kartice?'),mtWarning,[mbYes,mbNo],0)=mrNo;

      until OK;
    end;

  except
  end;

  if Recepcija_prm='CATEZ' then
    freelibrary(nit);
end;

//--------------------------------------------------------------------

procedure ObdelajGANTNER(ID : byte; KartAI : LongInt;
                         Access, ObratId,Soba_old,Soba_new : LongInt; Prijava : Double; GostID,ImeGosta : string;
                         DatumOd,DatumDo : TDateTime;
                         M_H_OK,M_A_OK : boolean; M_A_UraDo : TDateTime;
                         StCard : String);
var
  nit: THandle;
  getcardnumber: Tgetcardnumber;
  getcardstatus:Tgetcardstatus;
  writecard:Twritecard ;
  clearcard:Tclearcard;
  getlockernumber:Tgetlockernumber;
  writecarddata:Tsetcarddata;
  getcarddata:Tgetcarddata ;
  init:TinitG;

var
  DnevPocitek, OK : boolean;
  Priimek,Ime, StK : string;
  Soba : word;

  procedure ZapisiKronologijo(oper:byte; StKart:string);
  var
    Opis : string;
  begin
    try
      case oper of
        0 : Opis := 'KARTICA - PREDPRIJAVA';
        1 : Opis := 'KARTICA - PRIJAVA';
        2 : Opis := 'KARTICA - PONOVNA PRIJAVA';
        3 : Opis := 'KARTICA - DNEVNA';
        4 : Opis := 'KARTICA - BRISANJE';
      end;

      Opis := Opis + ' -K:'+StKart+' P:'+FloatToStr(Prijava)+' -'+copy(ImeGosta,1,30) +
                     ' -Soba:'+IntToStr(Soba)+' '+FormatDateTime('dd.mm',DatumOd)+
                                               '-'+FormatDateTime('dd.mm',DatumDo);
      dmKronologija.VpisiKronologijo(ObratId,TekocaOseba,now,Opis);
    except
    end;
  end;

begin

  nit := LoadLibrary(PCHAR(ExtractFilePath(Application.exename) + 'GANTNER_IP.dll'));
  if nit > 0 then begin

    @getcardnumber := GetProcAddress(nit, 'getcardnumber');
    @getcardstatus:=GetProcAddress(nit, 'getcardstatus');
    @writecard:=GetProcAddress(nit, 'writecard') ;
    @clearcard:=GetProcAddress(nit, 'clearcard');
    @getlockernumber:=GetProcAddress(nit, 'getlockernumber');
    @writecarddata:=GetProcAddress(nit, 'setcarddata');
    @getcarddata:=GetProcAddress(nit, 'getcarddata') ;
    @init:=GetProcAddress(nit,'init') ;
  end;


  if ID=2 then  { premestitev }
    Soba := Soba_new
  else
    Soba := Soba_old;

  DnevPocitek := false;
  if (Frac(DatumOd)<>0) AND (Frac(DatumDo)<>0) then begin
    DnevPocitek := true;
  end
  else begin
    if (Int(DatumOd) > Date) OR
       ((ID in [0,1]) AND (not MetraCheckInTakoj)) then
      DatumOd := Int(DatumOd) + EncodeTime(MetraStartUra, 0, 0, 0)
    else
      DatumOd := Int(DatumOd) + Frac(Time);  {EncodeTime(13, 0, 0, 0);}
    DatumDo := Int(DatumDo) + EncodeTime(MetraStopUra, MetraStopMin, 0, 0);
  end;


  dmGosti.RazbijPiimekImeGosta(ImeGosta, Priimek,Ime);
  if Priimek='' then
    Priimek:=' ';
  if Ime='' then
    Ime:=' ';

  try
    OK := false;
    StK := '';
    repeat

      init(GantnerSERVER_prm,GantnerPORT_prm);

      StK := getcardnumber;

//      Twritecard(d1,d2)
//      Tsetcarddata(35)

        case ID of
          0,1 : begin

{                  dodajsobo(IntToStr(Soba));

                  dmKartPrij.Query('select PROSTOR.PROSTOR_ID, KARTICA_DOSTOP.DOSTOP from PROSTOR, KARTICA_DOSTOP ' +
                                   ' where PROSTOR.M_ACCESS = KARTICA_DOSTOP.M_ACCESS ' +
                                     ' and PROSTOR.PROSTOR_ID = '+IntToStr(Soba), 'DBRECEPC');

                  while (not dmKartPrij.SQL.Eof) do begin
                    dodajsobo(dmKartPrij.SQL.FieldByName('DOSTOP').AsString);
                    dmKartPrij.SQL.Next;
                  end;

                  StK := pisi(GostID,DatumOd,DatumDo);
                  OK := (StK <> '') and (StK <> '000000000000');}
                end;
          2 :   begin
{                  dodajsobo(IntToStr(Soba));

                  dmKartPrij.Query('select PROSTOR.PROSTOR_ID, KARTICA_DOSTOP.DOSTOP from PROSTOR, KARTICA_DOSTOP ' +
                                   ' where PROSTOR.M_ACCESS = KARTICA_DOSTOP.M_ACCESS ' +
                                     ' and PROSTOR.PROSTOR_ID = '+IntToStr(Soba), 'DBRECEPC');

                  while (not dmKartPrij.SQL.Eof) do begin
                    dodajsobo(dmKartPrij.SQL.FieldByName('DOSTOP').AsString);
                    dmKartPrij.SQL.Next;
                  end;

                  StK := pisi(GostID,DatumOd,DatumDo);
                  OK := (StK <> '') and (StK <> '000000000000');

                  if OK then begin
                    brisikartica(StCard);
                    ZapisiKronologijo(4,StCard);
                  end;  }
                end;
          3 :   begin
                  clearcard;
                  OK := writecard(StK,IntToStr(Access),GantnerMID_prm,DatumOd,DatumDo);
                  writecarddata(StK,'NAME',ImeGosta);
                  writecarddata(StK,'ROOM_ID',IntToStr(Soba));

                end;
          4 :   begin
{                  OK := brisikartica(StCard);
                  if OK then
                    ZapisiKronologijo(4,StCard);}
                end;
        end;


      if OK then begin

        if ID=4 then
          dmKartPrij.Exec('update KARTPRIJ set STEV_KARTICE = '+#39+'xx'+#39+'||STEV_KARTICE '+
                          ' where KART_AI = ' + IntToStr(KartAI),'DBRECEPC')
        else if {(not ObvezenGost_prm) AND} (StK<>'') then begin
          dmKartPrij.Exec('update KARTPRIJ set STEV_KARTICE = ' + #39+StK+#39+
                          ' where KART_AI = ' + IntToStr(KartAI),'DBRECEPC');
//          dmKartPrij.Exec('update KARTPRIJ set ST_KARTICE = ' + #39+StK+#39+
//                          ' where KART_AI = ' + IntToStr(KartAI),'DBRECEPC');
        end;

        if ID in [0,1,2,3] then
          ZapisiKronologijo(ID,StK);

      end;

      {if MetraLog_prm then
        ZapisiV_LOG;}

      if not OK then
        OK := MessageDlg(PrevedenTekst('Pri programiranju kartice je prišlo do napake ! ')+#13#13+
                         PrevedenTekst('Ali ponovim postopek programiranja kartice?'),mtWarning,[mbYes,mbNo],0)=mrNo;

    until OK;

  except
  end;

  FreeLibrary(nit);
end;




procedure TdmKartPrij.ListaGostovKartPrijInitDialog(Dialog: TwwLookupDlg);
begin
  Dialog.Caption := PrevedenTekst('Predpriprava prijave gosta  -   KLJUÈI SOBE');
end;

end.


