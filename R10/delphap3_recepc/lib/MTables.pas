unit MTables;

interface
uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, DB, 
  DBClient, AppGlob, FormEmpty, Variants, Globals, midaslib, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

{ Opis sorta

  TFDQuery :
    Ime=SELECT stavek;WHERE in ORDER BY stavek;WHERE in ORDER BY za iskanje
        #Polja za PL#Polja za Dialog
    za razlicne prikaze se lahko uporabijo parametri znotraj SQL-a
       $1, $2, ..., ki ustrezajo poljem znotraj Prikaza
       za SearchStr je oznaka samo $ brez cifre
  TFDTable, TClientDataSet :
    Ime=IndexFieldNames#Polja za PL#Polja za Dialog

  Polja za PL in Polja za Dialog so opcija:
  OpisPolja;OpisPolja;... ali prazno za vse (polja se precitajo iz DataSeta)

  Opis polja:
  FieldName ali FieldName:DisplayName
}

const
  { konstante za krmilenje avtomatskega sprošèanja: }
  nuDSOnDestroy  = 1;              { ------1 - ob Destroy unièi DataSet }
  nuFrmOnDestroy = 2;              { -----1- - ob Destroy unièi Formo }
  nuDlgOnDestroy = 4;              { ----1-- - ob Destroy unièi Dialog }
  nuFrmOnClose   = 8;              { ---1--- - unièi Formo ob zaprtju }
  nuDlgOnClose   = 16;             { --1---- - unièi Dialog ob zaprtju }

type
  TDataSetType = (dstNone,dstTable,dstQuery,dstClientDataSet);
  TDataSetDriver = (dsdUnknown,dsdDefault,dsdBtrieve,dsdOracle,dsdMSSQL);
  TSQLStatus = (ssUnknown,ssSQLTable,ssSQLQuery,ssNotSQL);

  MTableException = class(Exception);

  TMTable = class;

  TGetImenaSortovEvent = procedure({  Sender:TMTable; }Prikaz:Variant;Seznam:TStringList) of object;
  TMTableEvent = procedure(Sender:TMTable) of object;
  TDolociDovoljenjeEvent = procedure(Sender:TMTable;VrstaOperacije:Integer;JaviNapako:Boolean;var Dovoljeno:Boolean);

  TMTable = class(TComponent)
  private
    FOnGetImenaSortov : TGetImenaSortovEvent;
//    FOnSpremembaPrikaza : TMTableEvent; //andrej..prestavil v public
    FOnDolociDovoljenjeOperacije : TDolociDovoljenjeEvent;
    FDoExcecBeforeApply : Boolean;
    FNapakaZapisVbazo:MTableException;
    function GetDataSetState:TDataSetState;
    function GetFieldValue(const FieldName: string): Variant;
    procedure SetFieldValue(const FieldName: string; const Value: Variant);
    function GetDataSetDriver: TDataSetDriver;
    function GetIsSQLBased: Boolean;
    function GetActive: Boolean;
    procedure SetActive(const Value: Boolean);
    function GetDataBaseName: string;
    function GetTableName: string;
    function GetSQLStatus: TSQLStatus;
    procedure SetIndexFieldNames(const Value: string);virtual;
    function GetIndexFieldNames:string;virtual;
    function GetIndexDefs: TIndexDefs;virtual;
    procedure SetIndexDefs(const Value: TIndexDefs);virtual;
    procedure SetDataBaseName(const Value: string);
    procedure SetTableName(const Value: string);
    function GetIndexFields(Index: Integer): TField;virtual;
    procedure SetIndexFields(Index: Integer; const Value: TField);virtual;
    function GetIndexFieldCount: Integer;virtual;
    function GetKeyFieldCount: Integer;virtual;
    procedure SetKeyFieldCount(const Value: Integer);virtual;
    function GetBOF: Boolean;
    function GetEOF: Boolean;
    function GetSorti:TStringList;
    procedure SetSorti(Value:TStringList);
    function GetDataSource: TDataSource;
    procedure SetDataSource(const Value: TDataSource);
    function GetDialog: TfrmEmpty;
    function GetForma: TfrmEmpty;
    procedure DolociDialog;
    procedure DolociFormo;
    procedure SetDialog(const Value: TfrmEmpty);
    procedure SetForma(const Value: TfrmEmpty);

//    Procedure NapakaCDS(DataSet: TDataSet; E: EDatabaseError; var Action: TDataAction);
  protected
    FBaznoIme : string;            { bazno ime tabele }
    FCaption  : string;            { uporabniško ime tabele - caption }

    FDataSet : TDataSet;           { osnovni DataSet }
    FDataSetType : TDataSetType;   { vrsta DataSeta }
    FDataSource : TDataSource;     { osnovni DataSource }
    FNacinUnicenja : Integer;      { krmilenje avtomatskega sprošèanja: nuXXX }
    FAutoRefresh: Boolean;         { ali se po ApplydataSet avtomatsko izvede Refresh }
    FSamoVpogled: Boolean;         { pove, da je v tekoèi tabeli dovoljen samo vpogled }

    { polja povezana z DB }
    FTableName : string;
    FDataBaseName : string;
    FDataSetDriver : TDataSetDriver;
    FSQLStatus : TSQLStatus;
    FIsSQLBased : Boolean;
    FDBInfoUpdated : Boolean; { ali smo ze poazurirali polja povezana z DB }

    { podatki o prikazu in sortih }
    FRazlicniSortiZaPrikaze : Boolean; { sorti med prikazi se razlikujejo } //andrej dodal inicializacijo v CreateMTable.create
    FSorti         : TStringList;   { seznam podatkov o trenutnih sortih }
    FTekociPrikaz  : Variant; { tekoci pogoj za range }
    FTekociSort    : Integer; { stevilka tekocega sorta }
    FSortInfo      : string;  { dekodirana informacija o tekoèem sortu }
    FRangeInfo     : Variant; { dekodirana informacija o trenutnem rangu }

    { forma in dialog  }
    FForma  : TfrmEmpty;
    FDialog : TfrmEmpty;

    { funkcije povezane na prikaze in sorte }
    procedure SetTekociPrikaz(Value:Variant);virtual;
    { sprememba prikaza }
    procedure SetTekociSort(Value:Integer);virtual;
    { sprememba sorta }
    function GetSortInfo:string;virtual;
    { vrne informacijo o sortu za tabelo }
    function GetRangeInfo:Variant;virtual;
    { vrne informacijo o rangu za tabelo }

    procedure SetAsDataSet(Value:TDataSet);virtual;

    { abstraktne metode, ki so odvisne od implementacije DataSeta }
    procedure SetSortInfo(Value:string);virtual;
    procedure SetRangeInfo(Value:Variant);virtual;
    procedure ParseSortInfo;virtual;abstract;
    procedure InternalSetRangeAndSort;virtual;abstract;
    function ExtractTableNameForSQL:string;virtual;
  public
    FOnSpremembaPrikaza : TMTableEvent;
    constructor Create(AOwner: TComponent;DataSet:TDataSet;BaznoIme:string='';
                       Sorti:TStringList=nil;
                       Forma:TfrmEmpty=nil;Dialog:TfrmEmpty=nil;
                       NacinUnicenja:Integer=0;AutoRefresh:Boolean=True;
                       Registriraj:Boolean=True;
                       DodajEvente:Boolean=True);reintroduce;
    destructor Destroy;override;


    { dodatna metoda za TClinetDataSet }
    procedure cdsAfterPost(DataSet: TDataSet);

    { splosne metode tabele }
    function Edit:Boolean;virtual;
    function Insert:Boolean;virtual;
    function Post:Boolean;virtual;
    function Cancel:Boolean;virtual;
    function Delete:Boolean;virtual;
    function Open:Boolean;virtual;
    function Close:Boolean;virtual;
    procedure Refresh;virtual;
    function Locate(const KeyFields: string; const KeyValues: Variant;
                    Options: TLocateOptions): Boolean; virtual;
    function Lookup(const KeyFields: string; const KeyValues: Variant;
                    const ResultFields: string): Variant;
    procedure SetRange(const StartValues, EndValues: array of Variant);overload;virtual;
    procedure SetRange(const StartValues, EndValues:Variant);overload;virtual;
    procedure CancelRange;virtual;
    procedure First;
    procedure Last;
    procedure Next;
    procedure Prior;
    procedure SetKey;virtual;
    procedure GotoNearest;virtual;

    { utility za delo s tabelo }
    function FormatForSQL(Value:Variant):string;virtual;
//    function PerformSimpleSetRange(const RangeFields: string;
//                  const RangeValues: Variant;Live:Boolean = False):string;
    procedure AfterPerformSetRange(const SavedValue:string);
    { Vrne stari IndexFieldNames ali SQL.Text }
//    procedure PerformDelete(const RangeFields:string;RangeValues:Variant);
    function IsEmpty:Boolean;

    { metode tabele visjega nivoja }
    procedure SetRangeAndSort(SortInfo:string;RangeInfo:Variant);
    function  Search(const SearchStr:string):Boolean;virtual;
    function  IsNumericSort:Boolean;virtual;
    function  IsValidSearchKey(Key:Char):Boolean;virtual;
    procedure UpdateDBInfo;{ poazurira vrednosti polj povezanih z DB }

    { metode za krmiljenje prikaza in sorta }
    procedure PostaviRangeInKljuc;virtual;
    { GLAVNA METODA ! Glede na prikaz in sort postavi range in kljuc }
    procedure GetImenaSortov(Prikaz:Variant;Seznam:TStringList);virtual;
    { napolni seznam z imeni sortov in pripadajocih kljucev v obliki:
      'naziv=podatki o sortu' }
    function  SteviloSortov:Integer;virtual;
    function  ImeTekocegaSorta:string;virtual;
    procedure SpremembaSorta;virtual;
    { preklop na naslednji mozni sort }

    { metode, ki dovoljujejo izvedbo posameznih operacij nad podatki }
    { Ce je JaviNapako=True, potem naj javi tudi razlog zakaj dolocene
      operacije ni mozno izvesti ! }
    function DolociDovoljenjeZaOperacijo(VrstaOperacije:Integer;JaviNapako:Boolean):Boolean;virtual;
    function LahkoEditiramoTekociZapis(JaviNapako:Boolean):Boolean;
    function LahkoBrisemoTekociZapis(JaviNapako:Boolean):Boolean;
    function LahkoDodajamoNovZapis(JaviNapako:Boolean):Boolean;

    { metode za dialog in formo }
    function IzvediOperacijoDialoga(VrstaOperacijeDialoga:Integer):Boolean;virtual;
    function Dodajanje:Boolean;
    function Spreminjanje:Boolean;
    function Vpogled:Boolean;
    function Kopiranje:Boolean;
    function IzvediOperacijoForme(VrstaOperacijeForme:Integer):Boolean;virtual;
    procedure Prikaz;
    { vnos podatkov s formo in dialogom }
    function Izbira:Boolean;
    { izbira podatka - vrne True, ce je izbran OK }
    function IzbiraSSpreminjanjem:Boolean;
    { izbira podatka - vrne True, ce je izbran OK. Omogoca spreminjanje podatkov. }

    { splosne lastnosti tabele }
    property Active:Boolean read GetActive write SetActive;
    property State : TDataSetState read GetDataSetState;
    property TableName : string read GetTableName write SetTableName;
    property ConnectionName : string read GetDataBaseName write SetDataBaseName;
    property FieldValues[const FieldName: string]: Variant read GetFieldValue write SetFieldValue; default;
    property IndexDefs:TIndexDefs read GetIndexDefs write SetIndexDefs;
    property IndexFieldNames:string read GetIndexFieldNames write SetIndexFieldNames;
    property IndexFields[Index: Integer]: TField read GetIndexFields write SetIndexFields;
    property IndexFieldCount : Integer read GetIndexFieldCount;
    property KeyFieldCount : Integer read GetKeyFieldCount write SetKeyFieldCount;
    property BOF:Boolean read GetBOF;
    property EOF:Boolean read GetEOF;

    { posebne lastnosti }
    property BaznoIme : string read FBaznoIme; { bazno ime objekta }
    property Caption : string read FCaption write FCaption; { uporabniško ime tabele - caption }
    property AsDataSet:TDataSet read FDataSet write SetAsDataSet;
    property DataSetType : TDataSetType read FDataSetType;
    property DataSetDriver : TDataSetDriver read GetDataSetDriver write FDataSetDriver;
    property IsSQLBased : Boolean read GetIsSQLBased;
    property SQLStatus : TSQLStatus read GetSQLStatus write FSQLStatus;
    property DataSource : TDataSource read GetDataSource write SetDataSource;
    property NacinUnicenja : Integer read FNacinUnicenja write FNacinUnicenja;
    property SamoVpogled : Boolean read FSamoVpogled write FSamoVpogled;  { pove, da je v tekoèi tabeli dovoljen samo vpogled }

    { -- propertija za trenutni izbrani prikaz in sort }
    property TekociPrikaz:Variant read FTekociPrikaz write SetTekociPrikaz;
    property TekociSort:Integer read FTekociSort write SetTekociSort;
    property Sorti : TStringList read GetSorti write SetSorti;
    property RazlicniSortiZaPrikaze : Boolean read FRazlicniSortiZaPrikaze write FRazlicniSortiZaPrikaze;
    { ali se sorti med prikazi razlikujejo }
    property OnGetImenaSortov : TGetImenaSortovEvent read FOnGetImenaSortov write FOnGetImenaSortov;
    property OnSpremembaPrikaza : TMTableEvent read FOnSpremembaPrikaza write FOnSpremembaPrikaza;
    property OnDolociDovoljenjeOperacije : TDolociDovoljenjeEvent read FOnDolociDovoljenjeOperacije write FOnDolociDovoljenjeOperacije;

    { lastnosti za funkcije visjega nivoja }
    property SortInfo  : string read FSortInfo write SetSortInfo;
    property RangeInfo : Variant read FRangeInfo write SetRangeInfo;

    { forma in dialog }
    property Forma : TfrmEmpty read GetForma write SetForma;
    property Dialog : TfrmEmpty read GetDialog write SetDialog;

    property  DoExcecBeforeApply : Boolean read FDoExcecBeforeApply write FDoExcecBeforeApply;
  end;

  TMTableT = class(TMTable)
  private
    procedure SetIndexFieldNames(const Value: string);override;
    function GetIndexFieldNames:string;override;
    function GetIndexDefs: TIndexDefs;override;
    procedure SetIndexDefs(const Value: TIndexDefs);override;
    function GetIndexFields(Index: Integer): TField;override;
    procedure SetIndexFields(Index: Integer; const Value: TField);override;
    function GetIndexFieldCount: Integer;override;
    function GetKeyFieldCount: Integer;override;
    procedure SetKeyFieldCount(const Value: Integer);override;
  protected
    FRangeIsSet : Boolean;
    FSortIsNumeric : Boolean;
    FSortIsDate : Boolean;
    FIndexInfo  : string;

    procedure SetKeyValues(const KeyValues:Variant);overload;virtual;
    procedure SetKeyValues(const KeyValues:array of Variant);overload;virtual;
    procedure ParseSortInfo;override;
    procedure InternalSetRangeAndSort;override;
  public
    procedure SetRange(const StartValues, EndValues: array of Variant);overload;override;
    procedure SetRange(const StartValues, EndValues:Variant);overload;override;
    procedure SetKey;override;
    procedure GotoNearest;override;
    procedure CancelRange;override;

    function  Search(const SearchStr:string):Boolean;override;
    function  IsNumericSort:Boolean;override;
  end;

  TMTableCDS = class(TMTableT)
  private
    { Pobrano iz D7 }
    FOldBeforePost : TDataSetNotifyEvent;
    FOldBeforedelete : TDataSetNotifyEvent;
    FOldAfterOpen : TDataSetNotifyEvent;
    FSkupinaPodatkov : string;
    FImeObjekta : string;

    procedure SetIndexFieldNames(const Value: string);override;
    function GetIndexFieldNames:string;override;
    function GetIndexDefs: TIndexDefs;override;
    procedure SetIndexDefs(const Value: TIndexDefs);override;
    function GetIndexFields(Index: Integer): TField;override;
    procedure SetIndexFields(Index: Integer; const Value: TField);override;
    function GetIndexFieldCount: Integer;override;
    function GetKeyFieldCount: Integer;override;
    procedure SetKeyFieldCount(const Value: Integer);override;
    function Post:Boolean;override;//andrej
  protected
    procedure InternalSetRangeAndSort;override;
  public

    procedure Refresh;override;
    procedure SetRange(const StartValues, EndValues: array of Variant);overload;override;
    procedure SetRange(const StartValues, EndValues:Variant);overload;override;
    procedure CancelRange;override;
    procedure SetKey;override;
    procedure GotoNearest;override;
    { Pobrano iz D7 }
    procedure CDSBeforeDeleteADS(DataSet: TDataSet);
    procedure CDSBeforePostADS(DataSet: TDataSet);
    procedure CDSBeforeDeleteASP(DataSet: TDataSet);
    procedure CDSBeforePostASP(DataSet: TDataSet);
    procedure CDSAfterOpen(DataSet: TDataSet);

    property SkupinaPodatkov : string read FSkupinaPodatkov write FSkupinaPodatkov;
    property ImeObjekta : string read FImeObjekta write FImeObjekta;
  end;

  TMTableQ = class(TMTable)
  protected
    FSelectPart : string;
    FWherePart  : string;
    FWhereSearchPart : string;

    procedure SetSQLForRange(var S:string;const SearchStr:string);
    procedure ParseSortInfo;override;
    procedure InternalSetRangeAndSort;override;
  public
    function  Search(const SearchStr:string):Boolean;override;
  end;

function CloneDataSet(Original:TDataSet;SetActive:Boolean=True):TDataSet;
procedure CopyEvents(SDS,DDS:TDataSet);
function CreateMTable(
                      DS:TDataSet;AOwner:TComponent=nil;
                      Sorti:TStringList=nil;
                      Forma:TfrmEmpty=nil;Dialog:TfrmEmpty=nil;
                      NacinUnicenja:Integer=0;
                      const BaznoIme:string='';
                      AutoRefresh:Boolean=True;
                      const Caption:string='';
                      Registriraj:Boolean=True;
                      DodajEvente:Boolean=True):TMTable;
procedure AzuriranjeTabele(DS:TDataSet;AOwner:TComponent=nil;
                      Sorti:TStringList=nil;
                      Forma:TfrmEmpty=nil;Dialog:TfrmEmpty=nil;
                      NacinUnicenja:Integer=0;
                      AutoRefresh:Boolean=True;
                      const BaznoIme:string='');

function ParseStringItems(Niz:string;Delim:Char;MinStSekcij:Integer):TStringList;
procedure RegisterMTable(const TableName:string;MTable:TMTable);
procedure UnRegisterMTable(const TableName:string);
function FindMTable(const TableName:string):TMTable;

{ Logika pobrana iz D7 }
function SpakirajPodatkeDS(DS:TDataSet):OleVariant;
function SpakirajPodatkeSP(DS:TDataSet):OleVariant;
procedure SpakirajEnoPoljeSP(F:TField;I:Integer;var Data:OleVariant);overload;
procedure SpakirajEnoPoljeSP(const Ime,Vrednost:OleVariant;DataType:TFieldType;I:Integer;var Data:OleVariant);overload;
procedure SpakirajPoljaSP(Fields:array of TField;Indeks:Integer;var Data:OleVariant);overload;
procedure SpakirajPoljaSP(DS:TDataSet;const FieldNames:string;Indeks:Integer;var Data:OleVariant);overload;

procedure PripraviZaADS(T:TMTable;PovoziOriginalneDogodke:Boolean=False);overload;
procedure PripraviZaADS(const Seznam:array of TMTable;PovoziOriginalneDogodke:Boolean=False);overload;
procedure PripraviZaASP(T:TMTable;PovoziOriginalneDogodke:Boolean=False);overload;
procedure PripraviZaASP(const Seznam:array of TMTable;PovoziOriginalneDogodke:Boolean=False);overload;

var
  RegisteredMTables : TStringList;
  CheckConnected    : procedure = nil;
  Disconnect        : procedure = nil;
  Reconnect         : procedure = nil;

implementation

uses
  DialogOsnova, FormOsnova, AppConsts;

function ParseStringItems(Niz:string;Delim:Char;MinStSekcij:Integer):TStringList;
var
  I : Integer;
begin
  Result := TStringList.Create;
  if Niz <> '' then
    repeat
      I := Pos(Delim,Niz);
      if I=0 then
        begin
          if Niz<>'' then
            Result.Add(Trim(Niz))
        end
      else
        begin
          Result.Add(Trim(System.Copy(Niz,1,I-1)));
          System.Delete(Niz,1,I);
        end;
    until I=0;
  { dopolnimo do minimalnega stevila vrstic }
  for I:=Result.Count to MinStSekcij do
    Result.Add('');
end;


procedure RegisterMTable(const TableName:string;MTable:TMTable);
begin
    RegisteredMTables.AddObject(TableName,MTable);
end;

procedure UnRegisterMTable(const TableName:string);
var
  I : Integer;
begin
  I := RegisteredMTables.IndexOf(TableName);
  if I>=0 then
    RegisteredMTables.Delete(I);
end;

function FindMTable(const TableName:string):TMTable;
var
  I : Integer;
begin
  I := RegisteredMTables.IndexOf(TableName);
  if I>=0 then
    Result := RegisteredMTables.Objects[I] as TMTable
  else
    Result := nil;
end;

function CloneDataSet(Original:TDataSet;SetActive:Boolean=True):TDataSet;
begin
  if Original is TFDTable then
    begin
      Result := TFDTable.Create(Original.Owner);
      with Result as TFDTable do
        begin
          ConnectionName := (Original as TFDTable).ConnectionName;
          TableName := (Original as TFDTable).TableName;
          IndexFieldNames := (Original as TFDTable).IndexFieldNames;
          if SetActive then
            Open;
        end;
    end
  else if Original is TFDQuery then
    begin
      Result := TFDQuery.Create(Original.Owner);
      with Result as TFDQuery do
        begin
          ConnectionName := (Original as TFDQuery).ConnectionName;
          SQL.Text := (Original as TFDQuery).SQL.Text;
          Params.Assign((Original as TFDQuery).Params);
          if SetActive then
            Open;
        end;
    end
  else if Original is TClientDataSet then
    begin
      Result := TClientDataSet.Create(Original.Owner);
      with Result as TClientDataSet do
        begin
          CloneCursor(Original as TClientDataSet,False);
          if SetActive then
            Open;
        end;
    end
  else
    Result := nil;
end;

procedure CopyEvents(SDS,DDS:TDataSet);
begin
  DDS.AfterCancel    := SDS.AfterCancel;
  DDS.AfterClose     := SDS.AfterClose;
  DDS.AfterDelete    := SDS.AfterDelete;
  DDS.AfterEdit      := SDS.AfterEdit;
  DDS.AfterInsert    := SDS.AfterInsert;
  DDS.AfterOpen      := SDS.AfterOpen;
  DDS.AfterPost      := SDS.AfterPost;
  DDS.AfterScroll    := SDS.AfterScroll;
  DDS.BeforeCancel   := SDS.BeforeCancel;
  DDS.BeforeClose    := SDS.BeforeClose;
  DDS.BeforeDelete   := SDS.BeforeDelete;
  DDS.BeforeEdit     := SDS.BeforeEdit;
  DDS.BeforeInsert   := SDS.BeforeInsert;
  DDS.BeforeOpen     := SDS.BeforeOpen;
  DDS.BeforePost     := SDS.BeforePost;
  DDS.BeforeScroll   := SDS.BeforeScroll;
  DDS.OnCalcFields   := SDS.OnCalcFields;
  DDS.OnDeleteError  := SDS.OnDeleteError;
  DDS.OnEditError    := SDS.OnEditError;
  DDS.OnFilterRecord := SDS.OnFilterRecord;
  DDS.OnNewRecord    := SDS.OnNewRecord;
  DDS.OnPostError    := SDS.OnPostError;
  if DDS is TFDRDBMSDataSet then
    with DDS as TFDRDBMSDataSet do
      begin
        OnUpdateError  := (SDS as TFDRDBMSDataSet).OnUpdateError;
        OnUpdateRecord := (SDS as TFDRDBMSDataSet).OnUpdateRecord;
      end
  else if DDS is TClientDataSet then
    (DDS as TClientDataSet).OnReconcileError := (SDS as TClientDataSet).OnReconcileError;
end;

function CreateMTable(
                      DS:TDataSet;AOwner:TComponent=nil;
                      Sorti:TStringList=nil;
                      Forma:TfrmEmpty=nil;Dialog:TfrmEmpty=nil;
                      NacinUnicenja:Integer=0;
                      const BaznoIme:string='';
                      AutoRefresh:Boolean=True;
                      const Caption:string='';
                      Registriraj:Boolean=True;
                      DodajEvente:Boolean=True):TMTable;
begin

  if DS is TFDTable then
    Result := TMTableT.Create(nil,DS,BaznoIme,Sorti,Forma,Dialog,NacinUnicenja,AutoRefresh,Registriraj)
  else if DS is TFDQuery then
    Result := TMTableQ.Create(nil,DS,BaznoIme,Sorti,Forma,Dialog,NacinUnicenja,AutoRefresh,Registriraj)
  else if DS is TClientDataSet then
    Result := TMTableCDS.Create(nil,DS,BaznoIme,Sorti,Forma,Dialog,NacinUnicenja,AutoRefresh,Registriraj,DodajEvente)
  else
    Result := nil;
  if (Result<>nil) and (Caption<>'') then
  begin
    Result.Caption := Caption;
  end;



end;

procedure AzuriranjeTabele(DS:TDataSet;AOwner:TComponent=nil;
                      Sorti:TStringList=nil;
                      Forma:TfrmEmpty=nil;Dialog:TfrmEmpty=nil;
                      NacinUnicenja:Integer=0;
                      AutoRefresh:Boolean=True;
                      const BaznoIme:string='');
var
  Tabela : TMTable;
begin
  DS.Open;
  Tabela := CreateMTable(DS,AOwner,Sorti,Forma,Dialog,NacinUnicenja,BaznoIme,AutoRefresh);
  if DS is TClientDataSet then
    Tabela.FDoExcecBeforeApply := True;
  Tabela.Prikaz;
  Tabela.Free;
end;

{ Logika pobrana iz D7 }

procedure SpakirajEnoPoljeSP(F:TField;I:Integer;var Data:OleVariant);
var
  Ime,Vrednost : OleVariant;
begin
  Ime := F.FieldName;
  Vrednost := F.Value;
  Data[I,0]  := Ime;
  Data[I,1]  := Vrednost;
  Data[I,2]  := F.DataType;
end;

procedure SpakirajPoljaSP(Fields:array of TField;Indeks:Integer;var Data:OleVariant);
var
  I : Integer;
begin
  for I:=Low(Fields) to High(Fields) do
    begin
      SpakirajEnoPoljeSP(Fields[I],Indeks,Data);
      Inc(Indeks);
    end;
end;

procedure SpakirajPoljaSP(DS:TDataSet;const FieldNames:string;Indeks:Integer;var Data:OleVariant);
var
  I : Integer;
  Fields : TList;
begin
  Fields := TList.Create;
  DS.GetFieldList(Fields,FieldNames);
  for I:=0 to Fields.Count-1 do
    begin
      SpakirajEnoPoljeSP(TField(Fields[I]),Indeks,Data);
      Inc(Indeks);
    end;
end;

procedure SpakirajEnoPoljeSP(const Ime,Vrednost:OleVariant;DataType:TFieldType;I:Integer;var Data:OleVariant);
begin
  Data[I,0]  := Ime;
  Data[I,1]  := Vrednost;
  Data[I,2]  := DataType;
end;

function SpakirajPodatkeSP(DS:TDataSet):OleVariant;

var
  I,FCount : Integer;
begin
  //Upostevamo samo fkData polja in polja, ki nimajo '_' pred imenom
  FCount := 0;
  for I:=0 to DS.FieldCount-1 do begin
    if (DS.Fields[I].FieldKind = fkData) and not (Copy(DS.Fields[I].FieldName,1,1) = '_') then
      FCount := FCount + 1;
  end;
  Result := VarArrayCreate([0,FCount-1,0,2],varVariant);
  FCount := 0;
  for I:=0 to DS.FieldCount-1 do
    if (DS.Fields[I].FieldKind = fkData) and not (Copy(DS.Fields[I].FieldName,1,1) = '_') then begin
      SpakirajEnoPoljeSP(DS.Fields[I],FCount,Result);
      Inc(FCount);
    end;
end;

function SpakirajPodatkeDS(DS:TDataSet):OleVariant;

procedure SpakirajPolje(I,FCount:Integer;var Data:OleVariant);
var
  F : TField;
  Ime,Vrednost : OleVariant;
begin
  F := DS.Fields[I];
  Ime := F.FieldName;
  Vrednost := F.Value;
  Result[FCount,0]  := Ime;
  Result[FCount,1]  := Vrednost;
end;

var
  I, FCount : Integer;
begin
  //Upostevamo samo fkData polja in polja, ki nimajo '_' pred imenom
  FCount := 0;
  for I:=0 to DS.FieldCount-1 do begin
    if (DS.Fields[I].FieldKind = fkData) and not (Copy(DS.Fields[I].FieldName,1,1) = '_') then
      FCount := FCount + 1;
  end;
  Result := VarArrayCreate([0,FCount-1,0,1],varVariant);
  FCount := 0;
  for I:=0 to DS.FieldCount-1 do begin
    if (DS.Fields[I].FieldKind = fkData) and not (Copy(DS.Fields[I].FieldName,1,1) = '_') then begin
      SpakirajPolje(I,FCount,Result);
      FCount := FCount + 1;
    end;
  end;
end;

procedure PripraviZaADS(T:TMTable;PovoziOriginalneDogodke:Boolean=False);
begin
  with T as TMTableCDS do
    with AsDataSet do
      begin
        if PovoziOriginalneDogodke then
          begin
            BeforePost := nil;
            Beforedelete := nil;
            AfterOpen := nil;
          end;
        FImeObjekta := FBaznoIme;
        FOldBeforePost := BeforePost;
        FOldBeforeDelete := BeforeDelete;
        FOldAfterOpen := AfterOpen;
        BeforePost := CDSBeforePostADS;
        BeforeDelete := CDSBeforeDeleteADS;
        AfterOpen := CDSAfterOpen;
      end;
end;

procedure PripraviZaADS(const Seznam:array of TMTable;PovoziOriginalneDogodke:Boolean=False);
var
  I : Integer;
begin
  for I:=0 to High(Seznam) do
    PripraviZaADS(Seznam[I],PovoziOriginalneDogodke);
end;

procedure PripraviZaASP(T:TMTable;PovoziOriginalneDogodke:Boolean=False);
begin
  with T as TMTableCDS do
    with AsDataSet do
      begin
        if PovoziOriginalneDogodke then
          begin
            BeforePost := nil;
            Beforedelete := nil;
            AfterOpen := nil;
          end;
        FImeObjekta := FBaznoIme;
        FOldBeforePost := BeforePost;
        FOldBeforeDelete := BeforeDelete;
        FOldAfterOpen := AfterOpen;
        BeforePost := CDSBeforePostASP;
        BeforeDelete := CDSBeforeDeleteASP;
        AfterOpen := CDSAfterOpen;
      end;
end;

procedure PripraviZaASP(const Seznam:array of TMTable;PovoziOriginalneDogodke:Boolean=False);
var
  I : Integer;
begin
  for I:=0 to High(Seznam) do
    PripraviZaASP(Seznam[I],PovoziOriginalneDogodke);
end;

{ TMTable }

constructor TMTable.Create(AOwner: TComponent;DataSet:TDataSet;BaznoIme:string='';
                           Sorti:TStringList=nil;
                           Forma:TfrmEmpty=nil;Dialog:TfrmEmpty=nil;
                           NacinUnicenja:Integer=0;AutoRefresh:Boolean=True;
                           Registriraj:Boolean=True;
                           DodajEvente:Boolean=True);
begin
  inherited Create(AOwner);
  if BaznoIme='' then
    begin
      FBaznoIme := DataSet.Name;
      if (CompareText(Copy(FBaznoIme,1,3),'tbl')=0) or (CompareText(Copy(FBaznoIme,1,3),'cds')=0) or
         (CompareText(Copy(FBaznoIme,1,3),'sql')=0) then
        FBaznoIme := Copy(FBaznoIme,4,99);
    end
  else
    FBaznoIme := BaznoIme;
  FAutoRefresh := AutoRefresh;
  FCaption := FBaznoIme;
  SetAsDataSet(DataSet);
  FRazlicniSortiZaPrikaze:=true;
  FTekociPrikaz := Null;
  FTekociSort   := 0;
  FSorti        := Sorti;
 // PostaviRangeInKljuc;//andrej. odstranil ker na tem mestu še ni ONGetImenasortov in postavil klic te funkcije v Povezidatasete
  SetForma(Forma);
  SetDialog(Dialog);
  FNacinUnicenja := NacinUnicenja;

  { dodamo Evente za AfterPost in AfterDelete }
  if DodajEvente and (FDataSetType = dstClientDataSet) then
    begin
      if not Assigned(DataSet.AfterDelete) then
        DataSet.AfterDelete := cdsAfterPost;
      if not Assigned(DataSet.AfterPost) then
        DataSet.AfterPost := cdsAfterPost;
    end;
  if Registriraj then
  //RegisterMTable(FBaznoIme,Self);
    RegisterMTable(DataSet.Name,Self);         //andrej. tako registrira pravilno ime tabele
end;

destructor TMTable.Destroy;
begin
  UnRegisterMTable(FBaznoIme);
  if (FNacinUnicenja and nuDSOnDestroy)<>0 then
    FDataSet.Free
  else if FDataSetType = dstClientDataSet then { razveljavimo dodane evente }
    begin
      if @FDataSet.AfterDelete=@TMTable.cdsAfterPost then
        FDataSet.AfterDelete := nil;
      if @FDataSet.AfterPost=@TMTable.cdsAfterPost then
        FDataSet.AfterPost := nil;
    end;
  FSorti.Free;
  if (FForma<>nil) and ((FNacinUnicenja and nuFrmOnDestroy)<>0) then
    FForma.Release;
  if (FDialog<>nil) and ((FNacinUnicenja and nuDlgOnDestroy)<>0) then
    FDialog.Release;
  if (FNacinUnicenja and (nuDlgOnDestroy+nuFrmOnDestroy)<>0) then
    Application.ProcessMessages;
  inherited Destroy;
end;

procedure TMTable.cdsAfterPost(DataSet: TDataSet);
begin
  if TClientDataSet(DataSet).DataSetField<>nil then
    DataSet := TClientDataSet(DataSet).DataSetField.DataSet;
  with DataSet as TClientDataSet do
    begin
      if FDoExcecBeforeApply then
        Execute;
      if ApplyUpdates(0)<>0 then
        begin
//          CancelUpdates;
          raise MTableException.Create(SNapakaPriZapisu);
        end;
      Refresh;
    end;
end;

function TMTable.Edit:Boolean;
begin
  Result := True;
  try
    FDataSet.Edit;
  except
    on E:Exception do
         begin
            Result := False;
            Application.ShowException(E);
         end;
  end;
end;

function TMTable.Insert:Boolean;
begin
  Result := True;
  try
    FDataSet.Insert;
  except
    on E:Exception do
         begin
            Result := False;
            Application.ShowException(E);
         end;
  end;
end;

function TMTable.Post:Boolean;
begin
  Result := True;
  try
    FDataSet.Post;
  except
    on E:Exception do
         begin
            Result := False;
            //FDataSet.Cancel;   èe gre za insert ali edit, potem cancel zbriše rekord, zato izklkuèeno! andrej 04-sep-06

{10.09.2010 zakomentiral, ker so napake obdelane in javljene prej
            MessageDlg('Napaka pri vnosu v polje:'+#13+
                        E.Message,mtError,[mbOK],0);
}                        

         end;
  end;
end;

function TMTable.Cancel:Boolean;
begin
  Result := True;
  try
    FDataSet.Cancel;
  except
    on E:Exception do
         begin
            Result := False;
            Application.ShowException(E);
         end;
  end;
end;

function TMTable.Delete:Boolean;
begin
  Result := True;
  try
    FDataSet.Delete;
  except
    on E:Exception do
         begin
            Result := False;
            Application.ShowException(E);
         end;
  end;
end;

function TMTable.Open:Boolean;

begin
  Result := True;
  try
    FDataSet.Open;
  except
    on E:Exception do
         begin
            Result := False;
            Application.ShowException(E);
         end;
  end;
end;

function TMTable.Close:Boolean;
begin
  Result := True;
  try
    FDataSet.Close;
  except
    on E:Exception do
         begin
            Result := False;
            Application.ShowException(E);
         end;
  end;
end;

procedure TMTable.Refresh;
begin
  FDataSet.Refresh;
end;

function TMTable.GetDataSetState:TDataSetState;
begin
  if FDataSetType=dstNone then
    Result := dsInactive
  else
    Result := FDataSet.State;
end;

procedure TMTable.SetAsDataSet(Value:TDataSet);

begin
  FDataSet := Value;
  FSQLStatus := ssUnknown;
  FDataSetDriver := dsdUnknown;
  FDBInfoUpdated := False;
  if Value=nil then
    FDataSetType := dstNone
  else if Value is TFDTable then
    FDataSetType := dstTable
  else if Value is TFDQuery then
    FDataSetType := dstQuery
  else if Value is TClientDataSet then
    FDataSetType := dstClientDataSet
  else
    FDataSetType := dstNone;
end;

procedure TMTable.SetSortInfo(Value:string);
begin
  if FSortInfo<>Value then
    begin
      FSortInfo := Value;
      ParseSortInfo;
      InternalSetRangeAndSort;
    end;
end;

procedure TMTable.SetRangeInfo(Value:Variant);
begin
  FRangeInfo := Value;
  InternalSetRangeAndSort;
end;

procedure TMTable.SetRangeAndSort(SortInfo:string;RangeInfo:Variant);
var
  Modified : Boolean;
begin
  Modified := False;
  if SortInfo<>FSortInfo then
    begin
      FSortInfo := SortInfo;
      ParseSortInfo;
      Modified := True;
    end;
  FRangeInfo := RangeInfo;
  Modified := True;
  if Modified then
    InternalSetRangeAndSort;
end;

function TMTable.Search(const SearchStr:string):Boolean;
begin
  Result := False;
end;

function TMTable.IsValidSearchKey(Key: Char): Boolean;
begin
  if IsNumericSort then
    Result := Key in ['0'..'9']
  else
    Result := Key in [' '..#126,'Š','š','È','è','Æ','æ','Ð','ð','ž','Ž'];
end;

function TMTable.IsNumericSort:Boolean;
begin
  Result := False;
end;

function TMTable.Locate(const KeyFields: string; const KeyValues: Variant;
  Options: TLocateOptions): Boolean;
begin
  Result := FDataSet.Locate(KeyFields,KeyValues,Options);
end;

function TMTable.Lookup(const KeyFields: string; const KeyValues: Variant;
  const ResultFields: string): Variant;
begin
  Result := FDataSet.Lookup(KeyFields,KeyValues,ResultFields);
end;

function TMTable.GetFieldValue(const FieldName: string): Variant;
begin
  Result := FDataSet[FieldName];
end;

procedure TMTable.SetFieldValue(const FieldName: string;
  const Value: Variant);
begin
  FDataSet[FieldName] := Value;
end;

function TMTable.IsEmpty: Boolean;
begin
  Result := FDataSet.EOF and FDataSet.BOF;
end;

type
  MyTDBDataSet = class(TFDRDBMSDataSet);

function TMTable.GetDataSetDriver: TDataSetDriver;
begin
  if not FDBInfoUpdated then
    UpdateDBInfo;
  Result := FDataSetDriver;
end;

function TMTable.GetActive: Boolean;
begin
  Result := FDataSet.Active;
end;

procedure TMTable.SetActive(const Value: Boolean);
begin
  FDataSet.Active := Value;
end;

function TMTable.GetDataBaseName: string;
begin
  if not FDBInfoUpdated then
    UpdateDBInfo;
  Result := FDataBaseName;
end;

function TMTable.GetTableName: string;
begin
  if not FDBInfoUpdated then
    UpdateDBInfo;
  Result := FTableName;
end;

procedure TMTable.SetDataBaseName(const Value: string);
begin
  if FDatabaseName<>Value then
    begin
      FDatabaseName := Value;
      FDBInfoUpdated := False;
      if DataSetType in [dstTable,dstQuery] then
        (FDataSet as TFDRDBMSDataSet).ConnectionName := Value
      else
        raise Exception.Create('Interna napaka ! ConnectionName ni implementiran !');
    end;
end;

procedure TMTable.SetTableName(const Value: string);
begin
  if FTableName<>Value then
    begin
      FTableName := Value;
      FDBInfoUpdated := False;
      if DataSetType = dstTable then
        (FDataSet as TFDTable).TableName := Value
      else
        raise Exception.Create('Interna napaka ! TableName ni implementiran !');
    end;
end;

function TMTable.GetSQLStatus: TSQLStatus;
begin
  if not FDBInfoUpdated then
    UpdateDBInfo;
  Result := FSQLStatus;
end;

function TMTable.GetIsSQLBased: Boolean;
begin
  if not FDBInfoUpdated then
    UpdateDBInfo;
  Result := FIsSQLBased;
end;

function TMTable.ExtractTableNameForSQL:string;

const
  ValidSQLTableNameChars = ['a'..'z','A'..'Z','0'..'9','^','$'];

function ExtractFromSQLStmt(const SQLStmt:string):string;
var
  I,L,B : Integer;
begin
  Result := '';
  I := Pos('FROM',UpperCase(SQLStmt));
  if I>1 then
    begin
      L := Length(SQLStmt);
      I := I+4;
      while (I<=L) and not (SQLStmt[I] in ValidSQLTableNameChars) do
        Inc(I);
      B := I;
      Inc(I);
      if I<=L then
        begin
          while (I<=L) and (SQLStmt[I] in ValidSQLTableNameChars) do
            Inc(I);
          Result := System.Copy(SQLStmt,B,I-B);
        end;
    end;
end;

begin
  Result := ExtractFromSQLStmt((FDataSet as TFDQuery).SQL.Text);
  if Result = '' then
    Result := ExtractFromSQLStmt(FSortInfo);
end;

procedure TMTable.UpdateDBInfo;

var
  DName : string;
  FDb   : Boolean;
begin
  if FDataSet=nil then
    begin
      FDataSetDriver := dsdUnknown;
      FSQLStatus := ssUnknown;
      FTableName := '';
      FDatabaseName := '';
      FIsSQLBased := False;
    end
  else if FDataSet is TFDRDBMSDataSet then
    with MyTDBDataSet(FDataSet) do
      begin
        //FDb := SetDBFlag(dbfDatabase, True);
        try
          //DName := Database.DriverName;
          if FDataSet is TFDTable then
            with FDataSet as TFDTable do
              begin
                FDatabaseName := ConnectionName;
                FTableName := TableName;
                {
                if Database.IsSQLBased then
                  FSQLStatus := ssSQLTable
                else
                  FSQLStatus := ssNotSQL;
                  }
              end
          else { FDataSet is TFDQuery }
            with FDataSet as TFDQuery do
              begin
                FDatabaseName := ConnectionName;
                FTableName := ExtractTableNameForSQL;
                FSQLStatus := ssSQLQuery
              end;
        finally
          //SetDBFlag(dbfDatabase, FDb);
        end;
        if DName='BTRIEVE' then
          FDataSetDriver := dsdBtrieve
        else if DName='MSSQL' then
          FDataSetDriver := dsdMSSQL
        else if DName='ORACLE' then
          FDataSetDriver := dsdOracle
        else
          FDataSetDriver := dsdDefault;
      end
    else { FDataSet is TClientDataSet }
      begin
        FDataSetDriver := dsdDefault;
        FSQLStatus := ssNotSQL;
        FTableName := '';
        FDatabaseName := '';
        FIsSQLBased := False;
      end;
  FIsSQLBased := FSQLStatus in [ssSQLTable,ssSQLQuery];
end;

function TMTable.FormatForSQL(Value:Variant):string;
begin
  {if DataSetDriver=dsdOracle then}
  if VarType(Value)=varDate then
    Result := 'TO_DATE('''+FormatDateTime('ddmmyyyy',Value)+''',''DDMMYYYY'')'
  else if VarType(Value)=varString then
    Result := ''''+VarToStr(Value)+''''
  else
    Result := VarToStr(Value);
end;

(*
procedure TMTable.PerformDelete(const RangeFields: string;RangeValues:Variant);
var
  IndFields,OldIndexFieldNames : string;
begin
  if IsSQLBased then
    PerformSQLDelete(Self,RangeFields,'',RangeValues)
  else
    begin
      IndFields := IndexDefs.FindIndexForFields(RangeFields).Fields;
      OldIndexFieldNames := IndexFieldNames;
      PerformSimpleSetRange(RangeFields,RangeValues);
      while not EOF do
        Delete;
      CancelRange;
      AfterPerformSetRange(OldIndexFieldNames);
    end;
end;
*)
(*
function TMTable.PerformSimpleSetRange(const RangeFields: string;
              const RangeValues:Variant;Live:Boolean = False):string;
{ Vrne stari IndexFieldNames ali SQL.Text }
var
  IndFields: string;
begin
  if FDataSetType=dstNone then
    raise Exception.Create('Interna napaka ! DataSet ni definiran !')
  else if FDataSetType=dstQuery then
    begin
      Result := (FDataSet as TFDQuery).SQL.Text;
      PerformSQLSimpleSetRange(Self,RangeFields,RangeValues,Live)
    end
  else
    begin
      IndFields := IndexDefs.FindIndexForFields(RangeFields).Fields;
      Result := IndexFieldNames;
      IndexFieldNames := IndFields;
      SetRange(RangeValues,RangeValues);
    end;
end;
*)
procedure TMTable.AfterPerformSetRange(const SavedValue: string);
begin
  if FDataSetType=dstNone then
    raise Exception.Create('Interna napaka ! DataSet ni definiran !')
  else if FDataSetType=dstQuery then
    begin
      (FDataSet as TFDQuery).SQL.Text := SavedValue;
    end
  else
    begin
      IndexFieldNames := SavedValue;
      CancelRange;
    end;
end;

procedure TMTable.SetRange(const StartValues, EndValues: array of Variant);
begin
  raise Exception.Create('Interna napaka ! SetRange ni implementiran !');
end;

procedure TMTable.SetRange(const StartValues, EndValues: Variant);
begin
  raise Exception.Create('Interna napaka ! SetRange ni implementiran !');
end;

procedure TMTable.CancelRange;
begin
  raise Exception.Create('Interna napaka ! CancelRange ni implementiran !');
end;

procedure TMTable.SetIndexFieldNames(const Value: string);
begin
  raise Exception.Create('Interna napaka ! IndexFieldNames ni implementiran !');
end;

function TMTable.GetIndexFieldNames: string;
begin
  raise Exception.Create('Interna napaka ! IndexFieldNames ni implementiran !');
end;

function TMTable.GetIndexDefs: TIndexDefs;
begin
  raise Exception.Create('Interna napaka ! IndexDefs ni implementiran !');
end;

procedure TMTable.SetIndexDefs(const Value: TIndexDefs);
begin
  raise Exception.Create('Interna napaka ! IndexDefs ni implementiran !');
end;

function TMTable.GetIndexFields(Index: Integer): TField;
begin
  raise Exception.Create('Interna napaka ! IndexFields ni implementiran !');
end;

procedure TMTable.SetIndexFields(Index: Integer; const Value: TField);
begin
  raise Exception.Create('Interna napaka ! IndexFields ni implementiran !');
end;

function TMTable.GetIndexFieldCount: Integer;
begin
  raise Exception.Create('Interna napaka ! IndexFieldCount ni implementiran !');
end;

function TMTable.GetKeyFieldCount: Integer;
begin
  raise Exception.Create('Interna napaka ! KeyFieldCount ni implementiran !');
end;

procedure TMTable.SetKeyFieldCount(const Value: Integer);
begin
  raise Exception.Create('Interna napaka ! KeyFieldCount ni implementiran !');
end;

procedure TMTable.GotoNearest;
begin
  raise Exception.Create('Interna napaka ! GotoNearest ni implementiran !');
end;

procedure TMTable.SetKey;
begin
  raise Exception.Create('Interna napaka ! GotoNearest ni implementiran !');
end;

procedure TMTable.First;
begin
  FDataSet.First;
end;

procedure TMTable.Last;
begin
  FDataSet.Last;
end;

procedure TMTable.Next;
begin
  FDataSet.Next;
end;

procedure TMTable.Prior;
begin
  FDataSet.Prior;
end;

function TMTable.GetBOF: Boolean;
begin
  Result := FDataSet.BOF;
end;

function TMTable.GetEOF: Boolean;
begin
  Result := FDataSet.EOF;
end;

function TMTable.GetSorti:TStringList;
begin
  if FSorti=nil then
    begin
      FSorti := TStringList.Create;
      GetImenaSortov(FTekociPrikaz,FSorti);
      PostaviRangeInKljuc;
    end;
  Result := FSorti;
end;

procedure TMTable.SetSorti(Value:TStringList);
begin
  if FSorti<>nil then
    FSorti.Free;
  FSorti := Value;
  PostaviRangeInKljuc;
end;

procedure TMTable.GetImenaSortov(Prikaz:Variant;Seznam:TStringList);
{ napolni seznam z imeni sortov in pripadajocih kljucev v obliki:
  'naziv=podatki o sortu' }
begin
  if Assigned(OnGetImenaSortov) then
    OnGetImenaSortov({ Self, }Prikaz,Seznam);
end;

procedure TMTable.PostaviRangeInKljuc;
begin
  SetRangeAndSort(GetSortInfo,GetRangeInfo);
  if Assigned(FOnSpremembaPrikaza) then
    FOnSpremembaPrikaza(Self);
end;

function TMTable.GetSortInfo:string;
{ vrne informacijo o sortu za tabelo }
begin

  if Sorti.Count>0 then
    Result := FSorti.Values[ImeTekocegaSorta]
  else
    Result := '';
end;

function TMTable.GetRangeInfo:Variant;
begin
  Result := FTekociPrikaz;
end;

procedure TMTable.SetTekociSort(Value:Integer);
begin
  if FTekociSort<>Value then
    begin
      FTekociSort := Value;
      PostaviRangeInKljuc;
    end;
end;

procedure TMTable.SetTekociPrikaz(Value:Variant);
begin
  FTekociPrikaz := Value;
  if FRazlicniSortiZaPrikaze then { sorti med prikazi se razlikujejo }
    begin
      Sorti.Clear;
      GetImenaSortov(FTekociPrikaz,FSorti);
      if FTekociSort>=FSorti.Count then
        FTekociSort := 0;
    end;
  PostaviRangeInKljuc;
end;

procedure TMTable.SpremembaSorta;
begin
  if Sorti.Count>1 then
    begin
      Inc(FTekociSort);
      if FTekociSort>=FSorti.Count then
        FTekociSort := 0;
      PostaviRangeInKljuc;
    end;
end;

function TMTable.SteviloSortov:Integer;
begin
  Result := Sorti.Count;
end;

function TMTable.ImeTekocegaSorta:string;
begin

  if Sorti.Count>0 then
    Result := FSorti.Names[FTekociSort]
  else
    Result := '';
end;

function TMTable.GetDataSource: TDataSource;
begin
  if FDataSource=nil then
    begin
      FDataSource := TDataSource.Create(Application);
      FDataSource.Tag := 314; { oznaèimo, da gre za dinamièno kreiran data source }
      FDataSource.DataSet := FDataSet;
    end;
  Result := FDataSource;
end;

procedure TMTable.SetDataSource(const Value: TDataSource);
begin
  if (FDataSource<>nil) and (FDataSource.Tag=314) then
    FDataSource.Free;
  FDataSource := Value;
end;

function TMTable.LahkoBrisemoTekociZapis(JaviNapako: Boolean): Boolean;
begin
  Result := DolociDovoljenjeZaOperacijo(voBrisanje,JaviNapako);
end;

function TMTable.LahkoDodajamoNovZapis(JaviNapako: Boolean): Boolean;
begin
  Result := DolociDovoljenjeZaOperacijo(voDodajanje,JaviNapako);
end;

function TMTable.LahkoEditiramoTekociZapis(JaviNapako: Boolean): Boolean;
begin
  Result := DolociDovoljenjeZaOperacijo(voSpreminjanje,JaviNapako);
end;

function TMTable.GetDialog: TfrmEmpty;
begin
  if FDialog=nil then
    begin
      DolociDialog;
      if (FDialog<>nil) and (FDialog is TdlgOsnova) then
        //TdlgOsnova(FDialog).DataModule.Tabela := Self;
    end;
  Result := FDialog;
end;

procedure TMTable.SetDialog(const Value: TfrmEmpty);
begin
  FDialog := Value;
  if (FDialog<>nil) and (FDialog is TdlgOsnova) then
    //TdlgOsnova(FDialog).DataModule.Tabela := Self;
end;

function TMTable.GetForma: TfrmEmpty;
begin
  if FForma=nil then
    begin
      DolociFormo;
      if (FForma<>nil) and (FForma is TfrmOsnova) then
        TfrmOsnova(FForma).Tabela := Self;
    end;
  Result := FForma;
end;

procedure TMTable.SetForma(const Value: TfrmEmpty);
begin
  FForma := Value;
  if (FForma<>nil) and (FForma is TfrmOsnova) then
    TfrmOsnova(FForma).Tabela := Self;
end;

procedure TMTable.DolociFormo;
var
  Razred   : TComponentClass;
begin
  FForma := PoisciFormo('frm'+BaznoIme) as TfrmEmpty;
  if not Assigned(FForma) then { modula nismo nasli - poskusamo ga kreirati }
    begin
      Razred := TComponentClass(GetClass('Tfrm'+BaznoIme));
      if Razred<>nil then
        begin
          TObject(FForma) := Razred.NewInstance;
          try
            FForma.Create(nil);
            if FCaption<>'' then
              FForma.Caption := FCaption;
            case FForma.NacinUnicenja of
              nuNeUnici : Application.InsertComponent(FForma);
              nuUniciZFormo : Self.InsertComponent(FForma);
              nuUniciTakoj : begin
                               FForma.FreeOnClose := True;
                               FForma.Creator := @FForma;
                             end;
            end;
          except
            FForma.Free;
            FForma := nil;
          end;
        end;
      if FForma=nil then
        FForma := KreirajFRMO(Self,Caption,Self);
    end;
end;

procedure TMTable.DolociDialog;
var
  Razred   : TComponentClass;
begin
  FDialog := PoisciFormo('dlg'+BaznoIme) as TfrmEmpty;
  if not Assigned(FDialog) then { modula nismo nasli - poskusamo ga kreirati }
    begin
      Razred := TComponentClass(GetClass('Tdlg'+BaznoIme));
      if Razred<>nil then
        begin
          TObject(FDialog) := Razred.NewInstance;
          try
            FDialog.Create(nil);
            case FDialog.NacinUnicenja of
              nuNeUnici : Application.InsertComponent(FDialog);
              nuUniciZFormo : Self.InsertComponent(FDialog);
              nuUniciTakoj : begin
                               FDialog.FreeOnClose := True;
                               FDialog.Creator := @FDialog;
                             end;
            end;
          except
            FDialog.Free;
            FDialog := nil;
          end;
        end;
      if FDialog=nil then
        FDialog := KreirajDLGO(Self,AsDataSet);
    end;
end;

function TMTable.IzvediOperacijoDialoga(VrstaOperacijeDialoga: Integer): Boolean;
begin
  if Dialog<>nil then
    begin
      if FDialog is TdlgOsnova then
        begin
          Result := TdlgOsnova(FDialog).IzvediOperacijo(VrstaOperacijeDialoga);
          if ((FNacinUnicenja and nuDlgOnClose)<>0) and (FDialog<>nil) then
            begin
              TdlgOsnova(FDialog).Release;
              FDialog := nil;
            end;
        end
      else
        begin
          raise Exception.Create('Dialog ni dlgOsnova');
        end;
    end
  else
    Result := False;
end;

function TMTable.IzvediOperacijoForme(VrstaOperacijeForme: Integer): Boolean;
begin
  if Forma<>nil then
    begin
      if FForma is TfrmOsnova then
        begin
          Result := TfrmOsnova(FForma).IzvediOperacijo(VrstaOperacijeForme);
          if ((FNacinUnicenja and nuFrmOnClose)<>0) and (FForma<>nil) then
            begin
              TfrmOsnova(FForma).Release;
              FForma := nil;
            end;
        end
      else
        begin
          raise Exception.Create('Forma ni frmOsnova');
        end;
    end
  else
    Result := False;
end;

function TMTable.Izbira: Boolean;
begin
  Result := IzvediOperacijoForme(1);
end;

function TMTable.IzbiraSSpreminjanjem: Boolean;
begin
  Result := IzvediOperacijoForme(2);
end;

procedure TMTable.Prikaz;
begin
  IzvediOperacijoForme(0);
end;

function TMTable.DolociDovoljenjeZaOperacijo(VrstaOperacije: Integer;
  JaviNapako: Boolean): Boolean;
begin
  Result := True;
  if Assigned(FOnDolociDovoljenjeOperacije) then
    FOnDolociDovoljenjeOperacije(Self,VrstaOperacije,JaviNapako,Result);
end;

function TMTable.Dodajanje: Boolean;
begin
  Result := IzvediOperacijoDialoga(voDodajanje);
end;

function TMTable.Spreminjanje: Boolean;
begin
  Result := IzvediOperacijoDialoga(voSpreminjanje);
end;

function TMTable.Vpogled: Boolean;
begin
  Result := IzvediOperacijoDialoga(voVpogled);
end;

function TMTable.Kopiranje: Boolean;
begin
  Result := IzvediOperacijoDialoga(4);
end;




{ TMTableT }

function GetFirstSection(const SortInfo:string;Delim:Char):string;
var
  I1,I2 : Integer;
begin
  I1 := 0;
  I2 := Pos(Delim,SortInfo);
  if I2=0 then
    I2 := Length(SortInfo)+1;
  Result := Copy(SortInfo,I1+1,I2-I1-1);
end;

procedure TMTableT.ParseSortInfo;
begin
  FIndexInfo := GetFirstSection(FSortInfo,'#');
end;

procedure TMTableT.SetKeyValues(const KeyValues: Variant);
var
  D,I : Integer;
begin
  if not VarIsNull(KeyValues) then
    begin
      if VarIsArray(KeyValues) then
        begin
          D := VarArrayHighBound(KeyValues,1);
          for I:=0 to D do
            IndexFields[I].Value := KeyValues[I];
          KeyFieldCount := D+1;
        end
      else
        begin
          IndexFields[0].Value := KeyValues;
          KeyFieldCount := 1;
        end;
    end
  else
    KeyFieldCount := 0;
end;

procedure TMTableT.SetKeyValues(const KeyValues: array of Variant);
var
  I : Integer;
begin
  for I:=0 to High(KeyValues) do
    IndexFields[I].Value := KeyValues[I];
  KeyFieldCount := High(KeyValues)+1;
end;

procedure TMTableT.InternalSetRangeAndSort;

procedure CheckSort;
var
  I,IFC : Integer;
begin
  FSortIsNumeric := False;
  FSortIsDate := False;
  IFC := IndexFieldCount;
  if IFC>0 then
    begin
      if VarIsNull(FRangeInfo) then
        I := 0
      else
        begin
          if not VarIsArray(FRangeInfo) then
            I := 1
          else
            I := VarArrayHighBound(FRangeInfo,1)+1;
        end;
      if I<IFC then
        begin
          if (IndexFields[I].DataType=ftDate) or (IndexFields[I].DataType=ftDateTime) then
            FSortIsDate := True
          else
            FSortIsNumeric := IndexFields[I].DataType<>ftString;
        end;
    end;
end;

begin
  if (IndexFieldNames<>FIndexInfo) and (FIndexInfo<>'') then
    begin
      FRangeIsSet := False;
      IndexFieldNames := FIndexInfo;
    end;
  if not VarIsNull(FRangeInfo) then
    begin
      SetRange(FRangeInfo,FRangeInfo);
      FRangeIsSet := True;
    end
  else if FRangeIsSet then
    begin
      CancelRange;
      FRangeIsSet := False;
    end;
  CheckSort;
end;


function TMTableT.Search(const SearchStr:string):Boolean;
var
  D : TDateTime;

function DopolniDatum(Tekst:string):TDateTime; //MD
var
  DLe,DMe,DDa : Word;
  Le,Me,Da : Word;
  StPik : Byte;
  TempStr : string;
begin
  Result := EncodeDate(1900,1,1);
  DecodeDate(Now,DLe,DMe,DDa);

  TempStr := Tekst;
  StPik := 0;
  while Pos('.',TempStr)>0 do
    begin
      Inc(StPik);
      System.Delete(TempStr,Pos('.',TempStr),1);
    end;

  if StPik<>2 then
    Exit;

  Da := StrToIntDef(Copy(Tekst,1,Pos('.',Tekst)-1),DDa);
  System.Delete(Tekst,1,Pos('.',Tekst));
  if Da > 31 then
    Exit;

  Me := StrToIntDef(Copy(Tekst,1,Pos('.',Tekst)-1),DMe);
  System.Delete(Tekst,1,Pos('.',Tekst));
  if Me > 12 then
    Exit;

  Le := StrToIntDef(Tekst,DLe);

  try
    Result := EncodeDate(Le,Me,Da);
  except
      on E: Exception do if ExceptionShow then  Application.HandleException(Application)
  end;
end;


procedure InternalFind(SV:Variant);
var
  I : Integer;
begin
  SetKey;
  SetKeyValues(FRangeInfo);
  I := KeyFieldCount;
  IndexFields[I].Value := SV;
  KeyFieldCount := I+1;
  GotoNearest;
end;

begin
  Result := True;
  if SearchStr = '' then Exit;
  if FSortIsNumeric then
    begin
      if not IsNumber(Trim(SearchStr)) then
        Result := False
      else
        InternalFind(StrToInt(Trim(SearchStr)));
    end
  else if FSortIsDate then
    try
      D := DopolniDatum(Trim(SearchStr));  //MD
    //      D := StrToDate(Trim(SearchStr)); MD
      InternalFind(D);
    except
      Result := False;
    end
  else
    InternalFind(SearchStr);
end;

function TMTableT.IsNumericSort:Boolean;
begin
  Result := FSortIsNumeric;
end;

procedure TMTableT.SetRange(const StartValues,EndValues: array of Variant);
begin
  with FDataSet as TFDTable do
    begin
      SetRangeStart;
      SetKeyValues(StartValues);
      SetRangeEnd;
      SetKeyValues(EndValues);
      ApplyRange;
    end;
end;

procedure TMTableT.SetRange(const StartValues, EndValues: Variant);
begin
  with FDataSet as TFDTable do
    begin
      SetRangeStart;
      SetKeyValues(StartValues);
      SetRangeEnd;
      SetKeyValues(EndValues);
      ApplyRange;
    end;
end;

procedure TMTableT.CancelRange;
begin
  with FDataSet as TFDTable do
    CancelRange;
end;

function TMTableT.GetIndexFieldNames: string;
begin
  Result := (FDataSet as TFDTable).IndexFieldNames;
end;

procedure TMTableT.SetIndexFieldNames(const Value: string);
begin
  (FDataSet as TFDTable).IndexFieldNames := Value;
end;

function TMTableT.GetIndexDefs: TIndexDefs;
begin
  Result := (FDataSet as TFDTable).IndexDefs;
end;

procedure TMTableT.SetIndexDefs(const Value: TIndexDefs);
begin
  (FDataSet as TFDTable).IndexDefs := Value;
end;

function TMTableT.GetIndexFields(Index: Integer): TField;
begin
  Result := (FDataSet as TFDTable).IndexFields[Index];
end;

procedure TMTableT.SetIndexFields(Index: Integer; const Value: TField);
begin
  //(FDataSet as TFDTable).IndexFields[Index] := Value;
end;

function TMTableT.GetIndexFieldCount: Integer;
begin
  Result := (FDataSet as TFDTable).IndexFieldCount;
end;

function TMTableT.GetKeyFieldCount: Integer;
begin
  Result := (FDataSet as TFDTable).KeyFieldCount;
end;

procedure TMTableT.SetKeyFieldCount(const Value: Integer);
begin
 (FDataSet as TFDTable).KeyFieldCount := Value;
end;

procedure TMTableT.GotoNearest;
begin
  (FDataSet as TFDTable).GotoNearest;
end;

procedure TMTableT.SetKey;
begin
  (FDataSet as TFDTable).SetKey;
end;

{ TMTableQ }

procedure TMTableQ.ParseSortInfo;
var
  S : string;
  Sez : TStringList;
begin
  S := GetFirstSection(FSortInfo,'#');
  Sez := ParseStringItems(S,';',3);
  FSelectPart := Sez[0];
  FWherePart  := Sez[1];
  FWhereSearchPart := Sez[2];
  Sez.Free;
end;

procedure TMTableQ.SetSQLForRange(var S:string;const SearchStr:string);
var
  RIsArray : Boolean;
  I,D : Integer;

  function Param(X:Integer):string;
  begin
    Result := '';
    if VarIsNull(FRangeInfo) then
      { nic }
    else if RIsArray then
      begin
        if X<=D then
          Result := FRangeInfo[X];
      end
    else if X=0 then
      Result := FRangeInfo;
  end;

begin
  RIsArray := VarIsArray(FRangeInfo);
  if RIsArray then
    D := VarArrayHighBound(FRangeInfo,1);
  I := Pos('$',S);
  while I>0 do
    begin
      if (I=Length(S)) or not (S[I+1] in ['1'..'9']) then
        begin
          System.Delete(S,I,1);
          System.Insert(SearchStr,S,I);
        end
      else
        begin
          System.Delete(S,I,2);
          System.Insert(Param(Ord(S[I+1])-48-1),S,I);
        end;
      I := Pos('$',S);
    end;
end;

procedure TMTableQ.InternalSetRangeAndSort;
var
  S : string;
begin
  S := FSelectPart+' '+FWherePart;
  SetSQLForRange(S,'');
  with FDataSet as TFDQuery do
    begin
      SQL.Text := S;
      UpdateOptions.RequestLive := True;
      Active := True;
    end;
end;

function TMTableQ.Search(const SearchStr:string):Boolean;
var
  S : string;
begin
  if SearchStr='' then
    begin
      S := FSelectPart+' '+FWherePart;
      SetSQLForRange(S,'');
    end
  else
    begin
      S := FSelectPart+' '+FWhereSearchPart;
      SetSQLForRange(S,SearchStr);
    end;
  with FDataSet as TFDQuery do
    begin
      SQL.Text := S;
      Active := True;
      Result := not (FdataSet.BOF and FdataSet.EOF);
    end;
end;

{ TMTableCDS }

procedure TMTableCDS.CancelRange;
begin
  with FDataSet as TClientDataSet do
    Cancelrange;
end;

function TMTableCDS.GetIndexFieldNames: string;
begin
  Result := (FDataSet as TClientDataSet).IndexFieldNames;
end;

procedure TMTableCDS.SetIndexFieldNames(const Value: string);
begin
  (FDataSet as TClientDataSet).IndexFieldNames := Value;
end;

function TMTableCDS.GetIndexDefs: TIndexDefs;
begin
  Result := (FDataSet as TClientDataSet).IndexDefs;
end;

procedure TMTableCDS.SetIndexDefs(const Value: TIndexDefs);
begin
  (FDataSet as TClientDataSet).IndexDefs := Value;
end;

function TMTableCDS.GetIndexFields(Index: Integer): TField;
begin
  Result := TClientDataSet(FDataSet).IndexFields[Index];
end;

procedure TMTableCDS.SetIndexFields(Index: Integer; const Value: TField);
begin
  (FDataSet as TClientDataSet).IndexFields[Index] := Value;
end;

function TMTableCDS.GetIndexFieldCount: Integer;
begin
  Result := (FDataSet as TClientDataSet).IndexFieldCount;
end;

function TMTableCDS.GetKeyFieldCount: Integer;
begin
  Result := (FDataSet as TClientDataSet).KeyFieldCount;
end;

procedure TMTableCDS.SetKeyFieldCount(const Value: Integer);
begin
  (FDataSet as TClientDataSet).KeyFieldCount := Value;
end;

procedure TMTableCDS.GotoNearest;
begin
  (FDataSet as TClientDataSet).GotoNearest;
end;

procedure TMTableCDS.SetKey;
begin
  (FDataSet as TClientDataSet).SetKey;
end;

procedure TMTableCDS.SetRange(const StartValues,EndValues: array of Variant);
begin
  with FDataSet as TClientDataSet do
    begin
      SetRangeStart;
      SetKeyValues(StartValues);
      SetRangeEnd;
      SetKeyValues(EndValues);
      ApplyRange;
    end;
end;

procedure TMTableCDS.SetRange(const StartValues, EndValues: Variant);
begin
  with FDataSet as TClientDataSet do
    begin
      SetRangeStart;
      SetKeyValues(StartValues);
      SetRangeEnd;
      SetKeyValues(EndValues);
      ApplyRange;
    end;
end;

procedure TMTableCDS.InternalSetRangeAndSort;

procedure CheckSort;
var
  I,IFC : Integer;
begin
  FSortIsNumeric := False;
  FSortIsDate := False;
  if IndexFieldNames='' then Exit;
  IFC := IndexFieldCount;
  if IFC>0 then
    begin
      if VarIsNull(FRangeInfo) then
        I := 0
      else
        begin
          if not VarIsArray(FRangeInfo) then
            I := 1
          else
            I := VarArrayHighBound(FRangeInfo,1)+1;
        end;
      if I<IFC then
        begin
          if IndexFields[I].DataType in [ftDateTime,ftDate] then //MD 16.10.2001
            FSortIsDate := True
          else
            FSortIsNumeric := IndexFields[I].DataType<>ftString;
        end;
    end;
end;

begin
  if (IndexFieldNames<>FIndexInfo) and (FIndexInfo<>'') then
    begin
      FRangeIsSet := False;
      IndexFieldNames := FIndexInfo;
    end;
  if not VarIsNull(FRangeInfo) then
    begin
      SetRange(FRangeInfo,FRangeInfo);
      FRangeIsSet := True;
    end
  else if FRangeIsSet then
    begin
      CancelRange;
      FRangeIsSet := False;
    end;
  CheckSort;
end;

procedure TMTableCDS.Refresh;
begin
  TClientDataSet(FDataSet).Execute;
  inherited;
end;

procedure EmptyConnProc;
begin
end;

function GetAppServer(DataSet:TDataSet):Variant;
begin
  Result := (DataSet as TClientDataSet).RemoteServer.GetServer;
end;

procedure TMTableCDS.CDSBeforeDeleteADS(DataSet: TDataSet);
begin
  if Assigned(FOldBeforeDelete) then
    FOldBeforeDelete(DataSet);
  try
    GetAppServer(DataSet).AzurirajPodatkeDS(-1,3,FSkupinaPodatkov,FSkupinaPodatkov+FImeObjekta,SpakirajPodatkeDS(DataSet));
  except
    on E:Exception do
      begin
        SplosnaNapaka('Napaka '+E.Message);
        Abort;
      end;
  end;
end;

procedure TMTableCDS.CDSBeforePostADS(DataSet: TDataSet);
var
  Akcija,NoviID : Integer;
begin
  if Assigned(FOldBeforePost) then
    FOldBeforePost(DataSet);
  NoviID := -1;
//  Akcija := IIF(DataSet.State=dsInsert,1,2);
  IF DataSet.State=dsInsert then
    Akcija:=1
  else
    Akcija := 2;
  try
    NoviID := GetAppServer(DataSet).AzurirajPodatkeDS(-1,Akcija,FSkupinaPodatkov,FSkupinaPodatkov+FImeObjekta,SpakirajPodatkeDS(DataSet));
  except
    on E:Exception do
      begin
        SplosnaNapaka('Napaka '+E.Message);
        Abort;
      end;
  end;
  if Akcija=1 then
    DataSet.Fields[0].AsInteger := NoviID;
end;

procedure TMTableCDS.CDSBeforeDeleteASP(DataSet: TDataSet);
begin
  if Assigned(FOldBeforeDelete) then
    FOldBeforeDelete(DataSet);
  try
    GetAppServer(DataSet).AzurirajPodatkeSP(-1,3,FSkupinaPodatkov,FSkupinaPodatkov+'Azuriraj'+FImeObjekta,SpakirajPodatkeSP(DataSet));
  except
    on E:Exception do
      begin
        SplosnaNapaka('Napaka '+E.Message);
        Abort;
      end;
  end;
end;

procedure TMTableCDS.CDSBeforePostASP(DataSet: TDataSet);
var
  Akcija,NoviID : Integer;
begin
  if Assigned(FOldBeforePost) then
    FOldBeforePost(DataSet);
  NoviID := -1;
  IF DataSet.State=dsInsert then
    Akcija:=1
  else
    Akcija := 2;
  try
    NoviID := GetAppServer(DataSet).AzurirajPodatkeSP(-1,Akcija,FSkupinaPodatkov,FSkupinaPodatkov+'Azuriraj'+FImeObjekta,SpakirajPodatkeSP(DataSet));
  except
    on E:Exception do
      begin
        SplosnaNapaka('Napaka '+E.Message);
        Abort;
      end;
  end;
  if Akcija=1 then
    DataSet.Fields[0].AsInteger := NoviID;
end;

procedure TMTableCDS.CDSAfterOpen(DataSet: TDataSet);
begin
  if Assigned(FOldAfterOpen) then
    FOldAfterOpen(DataSet);
  (DataSet as TClientDataSet).LogChanges := False;
end;


function TMTableCDS.Post: Boolean;
var
  liNapak:Integer;
  FOldDataSetState:TDataSetState;
  lvNapake:Variant;
begin
  Result := True;
  FOldDataSetState:=FDataSet.State;
  try
    TClientDataSet(FDataSet).Post;

    with TClientDataSet(FDataSet) do
    case FOldDataSetState of
      dsBrowse:;
      dsEdit:    cdsAfterPost(FDataSet);
      dsInsert:  cdsAfterPost(FDataSet);
    end;

  except
    on E:Exception do
         begin
           with TClientDataSet(FDataSet) do
           case FOldDataSetState of
             dsBrowse:CancelUpdates;
             dsEdit:RevertRecord;
             dsInsert:begin CancelUpdates; FDataSet.Insert end;
           end;


            Result := False;
            MessageDlg(E.Message,mtError,[mbOK],0);

         end;
  end;
end;


initialization
  RegisteredMTables := TStringList.Create;
  CheckConnected    := @EmptyConnProc;
  Disconnect        := @EmptyConnProc;
  Reconnect         := @EmptyConnProc;

finalization
  try
    while RegisteredMTables.Count>0 do
      begin
       try RegisteredMTables.Objects[RegisteredMTables.Count-1].Free; except end;
       try RegisteredMTables.Delete(RegisteredMTables.Count-1); except end;
      end;
  except
  end;    
end.

