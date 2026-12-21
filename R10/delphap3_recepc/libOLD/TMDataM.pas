unit TMDataM;

interface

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
}uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, DB, 
  DBClient, Variants, FireDAC.Stan.Intf, FireDAC.Stan.Option, 
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, 
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, 
  FireDAC.Comp.Client;nts;

type
  TDataSetType = (dstNone,dstTable,dstQuery,dstClientDataSet);

  TMTable = class
  private
    function GetDataSetState:TDataSetState;
  protected
    FDataSet : TDataSet;
    Fnovi:Boolean;
    FDataSetType : TDataSetType;

    FSortInfo  : string;
    FRangeInfo : Variant;

    procedure SetAsDataSet(Value:TDataSet);virtual;
    procedure SetNovi(Value:Boolean);virtual;
    procedure SetSortInfo(Value:string);virtual;
    procedure SetRangeInfo(Value:Variant);virtual;
    procedure ParseSortInfo;virtual;abstract;
    procedure InternalSetRangeAndSort;virtual;abstract;
  public
    constructor Create(DataSet:TDataSet);
    destructor Destroy;override;

    { splosne metode tabele }
    function Bof:Boolean;virtual;
    function Eof:Boolean;virtual;
    function Prazno:Boolean;virtual;
    function Edit:Boolean;virtual;
    function Insert:Boolean;virtual;
    function Post:Boolean;virtual;
    function Cancel:Boolean;virtual;
    function Delete:Boolean;virtual;
    function Open:Boolean;virtual;
    function Active:Boolean;virtual;
    function Close:Boolean;virtual;
    function ApplyUpdates:Boolean;virtual;
    function ApplyMD(master,client:TDataSet):Boolean;virtual;
    procedure Refresh;virtual;
    procedure Odpri;virtual;

    procedure SetRangeAndSort(SortInfo:string;RangeInfo:Variant);
    function  Search(const SearchStr:string):Boolean;virtual;
    function  IsNumericSort:Boolean;virtual;

    property AsDataSet:TDataSet read FDataSet write SetAsDataSet;
    property DataSetType : TDataSetType read FDataSetType;
    property State : TDataSetState read GetDataSetState;

    property Novi : Boolean read Fnovi write Setnovi;
    property SortInfo  : string read FSortInfo write SetSortInfo;
    property RangeInfo : Variant read FRangeInfo write SetRangeInfo;
  end;

  TMTableT = class(TMTable)
  protected
    FRangeIsSet : Boolean;
    FSortIsNumeric : Boolean;
    FIndexInfo  : string;

    procedure SetKeyForRange;
    procedure ParseSortInfo;override;
    procedure InternalSetRangeAndSort;override;
  public
    function  Search(const SearchStr:string):Boolean;override;
    function  IsNumericSort:Boolean;override;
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

  TMTableCDS = class(TMTable)
  protected
    FRangeIsSet : Boolean;
    FSortIsNumeric : Boolean;
    FIndexInfo  : string;

    procedure SetKeyForRange;
    procedure ParseSortInfo;override;
    procedure InternalSetRangeAndSort;override;
  public
    function  Search(const SearchStr:string):Boolean;override;
    function  IsNumericSort:Boolean;override;
  end;

  TMDataModule = class(TDataModule)
    procedure MDataModuleCreate(Sender: TObject);
  private
    { Private declarations }
    function GetTabela:TMTable;
    function GetOsnovnaTabela:TDataSet;
    function GetDataSource:TDataSource;
    function GetSorti:TStringList;
    procedure SetSorti(Value:TStringList);
  protected
    FOsnovnaTabela  : TDataSet;    { osnovna tabela }
    FTabela         : TMtable;     { tabela za formo in grid }
    FDataSource     : TDataSource; { datasource za formo in grid }

    { podatki o prikazu in sortih }
    FRazlicniSortiZaPrikaze : Boolean; { sorti med prikazi se razlikujejo }
    FTekociPrikaz         : Variant; { tekoci pogoj za range }
    FTekociSort           : Integer; { stevilka tekocega sorta }
    FSorti                : TStringList;   { seznam podatkov o sortih }

    function DolociOsnovnoTabelo:TDataSet;virtual;
    function DolociTabelo:TMTable;virtual;
    function DolociDataSource:TDataSource;virtual;

    { metode za krmiljenje prikaza in sorta }
    procedure PostaviRangeInKljuc;virtual;
    { GLAVNA METODA ! Glede na prikaz in sort postavi range in kljuc }
    function GetSortInfo:string;virtual;
    { vrne informacijo o sortu za tabelo }
    function GetRangeInfo:Variant;virtual;
    { vrne informacijo o rangu za tabelo }

    procedure SetTabela(Value:TMTable);

    procedure SetTekociPrikaz(Value:Variant);virtual;
    { sprememba prikaza }
    procedure SetTekociSort(Value:Integer);virtual;
    { sprememba sorta }

    procedure InitMultiLanguage;virtual;
    { Inicializacija vecjezicnosti }

    { metode, ki jih je portebno povoziti }
    procedure GetImenaSortov(Prikaz:Variant;Seznam:TStringList);virtual;
    { napolni seznam z imeni sortov in pripadajocih kljucev v obliki:
      'naziv=podatki o sortu' }
    procedure InicializacijaParametrov;virtual;
    { povozimo za dodatne nastavitve parametrov }
  public
    { Public declarations }
    { -- metode potrebne v dialogu }
    procedure PripraviZapis(VrstaOperacije:Integer);virtual;
    { Metoda, ki postavi bazo v ustrezno stanje glede na vrsto operacije }
    { Za inicializacijo posameznih spremenljivk uporabi OnNewRecord !!! }

    { -- metode potrebne v Formi }
    procedure SpremembaSorta;virtual;
    { preklop na naslednji mozni sort }
    function  SteviloSortov:Integer;virtual;
    function  ImeTekocegaSorta:string;virtual;
    function  IsValidSearchKey(Key:Char):Boolean;virtual;
    { Kontrola tipk pri iskjanju v search polju }
    function Search(const SearchStr:string):Boolean;virtual;
    { funkcija za iskanje. Postavi se na najblizji podatek.
      Alfanumericne sifre naj bodo podane z YU_UPPER. }
    { - metode, ki dovoljujejo izvedbo posameznih operacij nad podatki }
    {   Ce je JaviNapako=True, potem naj javi tudi razlog zakaj dolocene
        operacije ni mozno izvesti ! }
    function  LahkoEditiramoTekociZapis(JaviNapako:Boolean):Boolean;virtual;
    function  LahkoBrisemoTekociZapis(JaviNapako:Boolean):Boolean;virtual;
    function  LahkoDodajamoNovZapis(JaviNapako:Boolean):Boolean;virtual;

    { -- splosna metoda za delo z dialogom }
    function IzvediOperacijoDialoga(VrstaOperacije:Integer):Boolean;virtual;
    function Dodajanje:Boolean;virtual;
    function Spreminjanje:Boolean;virtual;
    function Vpogled:Boolean;virtual;

    { -- propertija za trenutni izbrani prikaz in sort }
    property TekociPrikaz:Variant read FTekociPrikaz write SetTekociPrikaz;
    property TekociSort:Integer read FTekociSort write SetTekociSort;
    property Sorti : TStringList read GetSorti write SetSorti;

    property OsnovnaTabela : TDataSet read GetOsnovnaTabela write FOsnovnaTabela;  { osnovna tabela }
    property Tabela : TMtable read GetTabela write SetTabela;  { tabela za formo in grid }
    property DataSource : TDataSource read GetDataSource write FDataSource; { datasource za formo in grid }
  end;

function EqualVar(X,Y:Variant):Boolean;
function CloneDataSet(Original:TDataSet):TDataSet;
procedure CopyEvents(SDS,DDS:TDataSet);
function CreateMTable(DS:TDataSet):TMTable;

function ParseStringItems(Niz:string;Delim:Char;MinStSekcij:Integer):TStringList;

implementation

uses
  AppGlob;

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


{$R *.DFM}

function EqualVar(X,Y:Variant):Boolean;
var
  I, Dim : Integer;
begin
  Result := VarType(X)=VarType(Y);
  if Result then
    begin
      if VarIsArray(X) then
        begin
          Dim := VarArrayHighBound(X,1);
          Result := VarArrayHighBound(Y,1)=Dim;
          I := 0;
          while (I<=Dim) and Result do
            begin
              Result := X[I]=Y[I];
              Inc(I);
            end;
        end
      else
        Result := X=Y;
    end;
end;

function CloneDataSet(Original:TDataSet):TDataSet;
begin
  if Original is TFDTable then
    begin
      Result := TFDTable.Create(Original.Owner);
      with Result as TFDTable do
        begin
          ConnectionName := (Original as TFDTable).ConnectionName;
          TableName := (Original as TFDTable).TableName;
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
        end;
    end
  else if Original is TClientDataSet then
    begin
      Result := TClientDataSet.Create(Original.Owner);
      (Result as TClientDataSet).CloneCursor(Original as TClientDataSet,False);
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
//        OnServerYield  := (SDS as TFDRDBMSDataSet).OnServerYield;
        OnUpdateError  := (SDS as TFDRDBMSDataSet).OnUpdateError;
        OnUpdateRecord := (SDS as TFDRDBMSDataSet).OnUpdateRecord;
      end
  else if DDS is TClientDataSet then
    (DDS as TClientDataSet).OnReconcileError := (SDS as TClientDataSet).OnReconcileError;
end;

function CreateMTable(DS:TDataSet):TMTable;
begin
  if DS is TFDTable then
    Result := TMTableT.Create(DS)
  else if DS is TFDQuery then
    Result := TMTableQ.Create(DS)
  else if DS is TClientDataSet then
    Result := TMTableCDS.Create(DS)
  else
    Result := nil;
end;


{ TMTable }

constructor TMTable.Create(DataSet:TDataSet);
begin
  SetAsDataSet(DataSet);
end;

destructor TMTable.Destroy;
begin
  FDataSet.Free;
  inherited Destroy;
end;


function TMTable.Bof:Boolean;
begin
  Result := True;
  try
    if FDataSet.Bof then
       Result := True
    else
       Result := False
  except
    Result := False;
  end;
end;

function TMTable.Prazno:Boolean;
begin
  Result := True;
  try
    if FDataSet.Bof and FDataSet.Eof then
       Result := True
    else
       Result := False
  except
    Result := False;
  end;
end;

function TMTable.Eof:Boolean;
begin
  Result := True;
  try
    if FDataSet.Eof then
       Result := True
    else
       Result := False
  except
    Result := False;
  end;
end;


function TMTable.Edit:Boolean;
begin
  Result := True;
  FNovi:=False;
  try
    FDataSet.Edit;
  except
    Result := False;
  end;
end;

function TMTable.Insert:Boolean;
begin
  Result := True;
  FNovi:=True;
  try
//    FDataSet.Insert;
    FDataSet.Append;
  except
    Result := False;
  end;
end;

function TMTable.Post:Boolean;
begin
  Result := True;
  try
    FDataSet.Post;
  except
    Result := False;
  end;
end;

function TMTable.Cancel:Boolean;
begin
  Result := True;
  try
    FDataSet.Cancel;
  except
    Result := False;
  end;
end;

function TMTable.Delete:Boolean;
begin
  Result := True;
  try
    FDataSet.Delete;
  except
    Result := False;
  end;
end;

function TMTable.Open:Boolean;
begin
  Result := True;
  try
    FDataSet.Open;
  except
    Result := False;
  end;
end;

function TMTable.Active:Boolean;
begin
  Result := True;
  try
    if FDataSet.active then
       Result := True;
  except
    Result := False;
  end;
end;

function TMTable.Close:Boolean;
begin
  Result := True;
  try
    FDataSet.Close;
  except
    Result := False;
  end;
end;

function TMTable.ApplyUpdates:Boolean;
var chg : Boolean;
    strecorda : LongInt;
begin
  Result := True;
  strecorda:=FDataSet.Recno;
  chg:=false;
  try
    if FDataSet is TClientDataset then
       if (FdataSet as TClientDataSet).ChangeCount > 0 then
           chg:=True;
          if (FdataSet as TClientDataSet).ApplyUpdates(-1) = 0 then
//         if Novi or Fapply then begin
//           if Novi then begin
             (FdataSet as TClientDataSet).refresh;
             FNovi:=False;
//           end;
  except
    Result := False;
  end;
end;

function TMTable.ApplyMD(master,client:Tdataset):Boolean;
var clientEdit, MasterEdit,clientchg,masterchg :Boolean;
    stmaster,stclient : LongInt;
begin
  Result := True;
  MasterEdit:=False;
  clientEdit:=False;
  masterchg:=False;
  clientchg:=False;
  stmaster:=master.Recno;
  stclient:=client.Recno;
  try
    if client is TClientDataset then Begin
       if (client as TClientDataSet).state in [dsEdit,dsInsert] then Begin
          (client as TClientDataSet).post;
           clientEdit:=True;
       end;
       if (client as TClientDataSet).ChangeCount > 0 then
           clientchg:=True;
       if  clientchg then
           if (client as TClientDataSet).ApplyUpdates(-1) = 0 then Begin
              (client as TClientDataSet).refresh;
//              if client.recno <> stclient then
//                 ShowMessage('Izhod ! nismo na pravem zapisu vrstice ! ');
           end;
    end;
    if master is TClientDataset then Begin
       if (master as TClientDataSet).state in [dsEdit,dsInsert] then Begin
          MasterEdit:=True;
          (master as TClientDataSet).post;
       end;
       if (master as TClientDataSet).ChangeCount > 0 then
           masterchg:=True;
       if  masterchg then
           if (master as TClientDataSet).ApplyUpdates(-1) = 0 then Begin
              (master as TClientDataSet).refresh;
//              if master.recno <> stmaster then
//                 ShowMessage('Izhod ! nismo na pravem zapisu glave! ');
       end;
   end;
//   if masterchg and fapply then Begin
//     (master as TClientDataSet).refresh;
//   end;
//   if clientchg and fapply then Begin
//     (client as TClientDataSet).refresh;
//   end;
   if MasterEdit then
      (master as TClientDataSet).edit;
   if clientEdit then
      (client as TClientDataSet).edit;
  except
    Result := False;
  end;
end;

procedure TMTable.Refresh;
begin
  try
     FDataSet.Refresh;
  except
     FDataSet.Close;
     FDataSet.Open;
  end;
end;

procedure TMTable.Odpri;
begin
  if FDataSet.Active then Begin
    if FDataSet is TClientDataset then
       if (FdataSet as TClientDataSet).ApplyUpdates(-1) = 0 then
           FDataSet.Active:=False;
  end;
  try
    FDataSet.Active:=True;
  except
  end;  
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

procedure TMTable.Setnovi(Value:Boolean);
begin
  if Fnovi<>Value then
    begin
      Fnovi := Value;
    end;
end;

procedure TMTable.SetRangeInfo(Value:Variant);
begin
  if not EqualVar(FRangeInfo,Value) then
    begin
      FRangeInfo := Value;
      InternalSetRangeAndSort;
    end;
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
  if not EqualVar(FRangeInfo,RangeInfo) then
    begin
      FRangeInfo := RangeInfo;
      Modified := True;
    end;
  if Modified then
    InternalSetRangeAndSort;
end;

function TMTable.Search(const SearchStr:string):Boolean;
begin
  Result := False;
end;

function TMTable.IsNumericSort:Boolean;
begin
  Result := False;
end;

{ TMTableT }

function GetFirstSection(const SortInfo:string;Delim:Char):string;
var
  I1,I2 : Integer;
begin
//  I1 := Pos('=',SortInfo);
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

procedure TMTableT.SetKeyForRange;
{ Postavi polja kljuca glede na trenutno vrednost prikaza }
var
  D,I : Integer;
begin
  with FDataSet as TFDTable do
    if not VarIsNull(FRangeInfo) then
      begin
        if VarIsArray(FRangeInfo) then
          begin
            D := VarArrayHighBound(FRangeInfo,1);
            for I:=0 to D do
              IndexFields[I].Value := FRangeInfo[I];
            KeyFieldCount := D+1;
          end
        else
          begin
            IndexFields[0].Value := FRangeInfo;
            KeyFieldCount := 1;
          end;
      end
    else
      KeyFieldCount := 0;
end;

procedure TMTableT.InternalSetRangeAndSort;

  function IsNumericSort:Boolean;
  var
    I : Integer;
  begin
    with FDataSet as TFDTable do
      begin
        Result := IndexFieldCount>0;
        if Result then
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
            if I>=IndexFieldCount then
              Result := False
            else
              Result := IndexFields[I].DataType<>ftString;
          end;
      end;
  end;

begin
  with FDataSet as TFDTable do
    begin
      if (IndexFieldNames<>FIndexInfo) and (FIndexInfo<>'') then
        begin
          FRangeIsSet := False;
          IndexFieldNames := FIndexInfo;
        end;
      if not VarIsNull(FRangeInfo) then
        begin
          SetRangeStart;
          SetKeyForRange;
          SetRangeEnd;
          SetKeyForRange;
          ApplyRange;
          FRangeIsSet := True;
        end
      else if FRangeIsSet then
        begin
          CancelRange;
          FRangeIsSet := False;
        end;
    end;
  FSortIsNumeric := IsNumericSort;
end;

function TMTableT.Search(const SearchStr:string):Boolean;

  procedure InternalFind(SV:Variant);
  var
    I : Integer;
  begin
    with FDataSet as TFDTable do
      begin
        SetKey;
        SetKeyForrange;
        I := KeyFieldCount;
        IndexFields[I].Value := SV;
        KeyFieldCount := I+1;
        GotoNearest;
      end;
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
  else
    InternalFind(SearchStr);
end;

function TMTableT.IsNumericSort:Boolean;
begin
  Result := FSortIsNumeric;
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

procedure TMTableCDS.ParseSortInfo;
begin
  FIndexInfo := GetFirstSection(FSortInfo,'#');
end;

procedure TMTableCDS.SetKeyForRange;
{ Postavi polja kljuca glede na trenutno vrednost prikaza }
var
  D,I : Integer;
begin
  with FDataSet as TClientDataSet do
    if not VarIsNull(FRangeInfo) then
      begin
        if VarIsArray(FRangeInfo) then
          begin
            D := VarArrayHighBound(FRangeInfo,1);
            for I:=0 to D do
              IndexFields[I].Value := FRangeInfo[I];
            KeyFieldCount := D+1;
          end
        else
          begin
            IndexFields[0].Value := FRangeInfo;
            KeyFieldCount := 1;
          end;
      end
    else
      KeyFieldCount := 0;
end;

procedure TMTableCDS.InternalSetRangeAndSort;

  function IsNumericSort:Boolean;
  var
    I : Integer;
  begin
    with FDataSet as TClientDataSet do
      begin
        Result := IndexFieldCount>0;
        if Result then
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
            if I>=IndexFieldCount then
              Result := False
            else
              Result := IndexFields[I].DataType<>ftString;
          end;
      end;
  end;

begin
  with FDataSet as TClientDataSet do
    begin
      if (IndexFieldNames<>FIndexInfo) and (FIndexInfo<>'') then
        begin
          FRangeIsSet := False;
          IndexFieldNames := FIndexInfo;
        end;
      if not VarIsNull(FRangeInfo) then
        begin
          SetRangeStart;
          SetKeyForRange;
          SetRangeEnd;
          SetKeyForRange;
          ApplyRange;
          FRangeIsSet := True;
        end
      else if FRangeIsSet then
        begin
          CancelRange;
          FRangeIsSet := False;
        end;
    end;
  FSortIsNumeric := IsNumericSort;
end;

function TMTableCDS.Search(const SearchStr:string):Boolean;

  procedure InternalFind(SV:Variant);
  var
    I : Integer;
  begin
    with FDataSet as TClientDataSet do
      begin
        SetKey;
        SetKeyForRange;
        I := KeyFieldCount;
        IndexFields[I].Value := SV;
        KeyFieldCount := I+1;
        GotoNearest;
      end;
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
  else
    InternalFind(SearchStr);
end;

function TMTableCDS.IsNumericSort:Boolean;
begin
  Result := FSortIsNumeric;
end;

{ TMDataModule }

procedure TMDataModule.MDataModuleCreate(Sender: TObject);
begin
  InitMultiLanguage;
  Application.ProcessMessages;
end;

procedure TMDataModule.PripraviZapis(VrstaOperacije:Integer);
{ Metoda, ki postavi bazo v ustrezno stanje glede na vrsto operacije }
{ Za inicializacijo posameznih spremenljivk uporabi OnNewRecord !!! }
begin
  case VrstaOperacije of
  voDodajanje    : Tabela.Insert;
  voSpreminjanje : Tabela.Edit;
  end;
end;

function TMDataModule.SteviloSortov:Integer;
begin
  Result := 0;
end;

function TMDataModule.ImeTekocegaSorta:string;
begin
  Result := '';
end;

function TMDataModule.IsValidSearchKey(Key:Char):Boolean;
begin
  Result := True;
end;

function TMDataModule.Search(const SearchStr:string):Boolean;
begin
  Result := False;
end;

function TMDataModule.GetTabela:TMTable;
begin
  if FTabela=nil then
    FTabela := DolociTabelo;
  Result := FTabela;
end;

function TMDataModule.GetOsnovnaTabela:TDataSet;
begin
  if FOsnovnaTabela=nil then
    FOsnovnaTabela := DolociOsnovnoTabelo;
  Result := FOsnovnaTabela;
end;

function TMDataModule.GetDataSource:TDataSource;
begin
  if FDataSource=nil then
    FDataSource := DolociDataSource;
  Result := FDataSource;
end;

procedure TMDataModule.SetTabela(Value:TMTable);
begin
  FTabela := Value;
end;

procedure TMDataModule.InitMultiLanguage;
begin
  BindMultiLanguage(Self);
end;

function TMDataModule.LahkoEditiramoTekociZapis(JaviNapako:Boolean):Boolean;
begin
  Result := True;
end;

function TMDataModule.LahkoBrisemoTekociZapis(JaviNapako:Boolean):Boolean;
begin
  Result := True;
end;

function TMDataModule.LahkoDodajamoNovZapis(JaviNapako:Boolean):Boolean;
begin
  Result := True;
end;

function TMDataModule.Dodajanje:Boolean;
begin
  Result := IzvediOperacijoDialoga(voDodajanje);
end;

function TMDataModule.Spreminjanje:Boolean;
begin
  Result := IzvediOperacijoDialoga(voSpreminjanje);
end;

function TMDataModule.Vpogled:Boolean;
begin
  Result := IzvediOperacijoDialoga(voVpogled);
end;

function TMDataModule.DolociOsnovnoTabelo:TDataSet;
begin
  Result := nil;
end;

function TMDataModule.DolociTabelo:TMTable;
begin
  Result := nil;
end;

function TMDataModule.DolociDataSource:TDataSource;
begin
  Result := TDataSource.Create(Self);
  if Tabela<>nil then { po potrebi poisce tabelo }
    Result.DataSet := Tabela.AsDataSet;
end;

function TMDataModule.IzvediOperacijoDialoga(VrstaOperacije:Integer):Boolean;
begin
  Result := False;
end;

function TMDataModule.GetSorti:TStringList;
begin
  if FSorti=nil then
    begin
      FSorti := TStringList.Create;
      GetImenaSortov(FTekociPrikaz,FSorti);
      PostaviRangeInKljuc;
    end;
  Result := FSorti;
end;

procedure TMDataModule.SetSorti(Value:TStringList);
begin
  if FSorti<>nil then
    FSorti.Free;
  FSorti := Value;
end;

procedure TMDataModule.GetImenaSortov(Prikaz:Variant;Seznam:TStringList);
{ napolni seznam z imeni sortov in pripadajocih kljucev v obliki:
  'naziv=podatki o sortu' }
begin
end;

procedure TMDataModule.InicializacijaParametrov;
{ dodatne nastavitve parametrov }
begin
end;

procedure TMDataModule.SetTekociSort(Value:Integer);
begin
  if FTekociSort<>Value then
    begin
      FTekociSort := Value;
      PostaviRangeInKljuc;
    end;
end;

procedure TMDataModule.SetTekociPrikaz(Value:Variant);
begin
  if not EqualVar(FTekociPrikaz,Value) then
    begin
      FTekociPrikaz := Value;
      if FRazlicniSortiZaPrikaze then { sorti med prikazi se razlikujejo }
        begin
          FSorti.Clear;
          GetImenaSortov(FTekociPrikaz,FSorti);
          if FTekociSort>=FSorti.Count then
            FTekociSort := 0;
        end;
      PostaviRangeInKljuc;
    end;
end;

procedure TMDataModule.SpremembaSorta;
begin
  if Sorti.Count>1 then
    begin
      Inc(FTekociSort);
      if FTekociSort>=FSorti.Count then
        FTekociSort := 0;
      PostaviRangeInKljuc;
    end;
end;

procedure TMDataModule.PostaviRangeInKljuc;
var
  SortInfo : string;
  RangeInfo : Variant;
begin
  SortInfo := GetSortInfo;
  RangeInfo := GetRangeInfo;
  Tabela.SetRangeAndSort(SortInfo,RangeInfo);
end;

function TMDataModule.GetSortInfo:string;
{ vrne informacijo o sortu za tabelo }
begin
  Result := '';
end;

function TMDataModule.GetRangeInfo:Variant;
begin
  Result := FTekociPrikaz;
end;

end.
