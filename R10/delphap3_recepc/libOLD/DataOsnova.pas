unit DataOsnova;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, DB, Midaslib, FireDAC.Stan.Intf, FireDAC.Stan.Option, 
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, 
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, 
  FireDAC.Comp.Client;

type
  TdmOsnova = class(TDataModule)
    procedure dmOsnovaCreate(Sender: TObject);
    procedure dmOsnovaDestroy(Sender: TObject);
  private
    { Private declarations }
    FRangeJePostavljen : Boolean;
    FCurrentSortIsNumeric : Boolean;

    { za delo z SQL }
    FOldAfterPost   : TDataSetNotifyEvent;
    FOldAfterDelete : TDataSetNotifyEvent;
    FOldOnPostError : TDataSetErrorEvent;

    procedure SetTekociPrikaz(Value:Variant);
    procedure SetTekociSort(Value:Integer);
    function GetSteviloSortov:Integer;
  
    procedure CommitAfterPost(DataSet: TDataSet);
    procedure CommitAfterDelete(DataSet: TDataSet);
    procedure TabelaPostError(DataSet: TDataSet;
      E: EDatabaseError; var Action: TDataAction);
  protected
    { dodatne spremenljivke za nadzor delovanja }
    FUporabiImeKotAlias : Boolean;     { ali se osnovno ime lahko uporabi kot alias }
    FRazlicniSortiZaPrikaze : Boolean; { sorti med prikazi se razlikujejo }

    FTabela        : TFDTable;
//***    FTabela        : TFDRDBMSDataSet;
    FDataSource    : TDataSource;

    FSorti         : TStringList;

    FTekociPrikaz  : Variant;
    FTekociSort    : Integer;
    FDodatniSegmentiPrikaza : Integer; { dodatni segmenti za vrsto prikaza }

    FBaznoIme      : string;    { bazno ime objekta brez predpone in pripone }
    FNacinUnicenja : Integer;   { na kasen nacin se unici, ce je kreiran dinamicno }

    FOsnovniDM     : TdmOsnova; { kazalec na modul dmXXXXOsnova - lahko je Self }
    FOsnovnaTabela : TFDTable;    { tabela iz dmXXXXOsnova }
//***    FOsnovnaTabela : TFDRDBMSDataSet;    { tabela iz dmXXXXOsnova }

    function  GetImeTekocegaSorta:string;virtual;
    procedure PripraviPrikaz;virtual;
    procedure PripraviSort;virtual;
    procedure PostaviKljucGledeNaPrikaz;virtual;
    function  PreveriSort:Boolean;
    { Vrne True, ce se mora ob spremembi prikaza spremeniti tudi kljuc. }

    procedure PostaviRangeInKljuc;virtual;
    { GLAVNA METODA ! Glede na prikaz in sort postavi range in kljuc }
    function  GetIndexFields:string;virtual;
    { Vrne IndexFieldNames za tekoci prikaz in sort }
    procedure PostaviRange;virtual;
    { Glede na prikaz postavi range }

    procedure InicializacijaParametrov;virtual;
    { dodatne nastavitve parametrov }

    { -- metode, ki jih je potrebno povoziti pri uporabi prikazov in sorta }

    procedure GetImenaSortov(Prikaz:Variant;Seznam:TStringList);virtual;
    { napolni seznam z imeni sortov in pripadajocih kljucev v obliki:
      'naziv=seznam polj za kljuc' }
    procedure InitMultiLanguage;virtual;
    { Inicializacija vecjezicnosti }
  public
    { Public declarations }

    procedure PripraviZapis(VrstaOperacije:Integer);virtual;
    { Metoda, ki postavi bazo v ustrezno stanje glede na vrsto operacije }
    { Za inicializacijo posameznih spremenljivk uporabi OnNewRecord !!! }

    { -- metode povezane na iskanje }
    procedure SpremembaSorta;virtual;
    { preklop na naslednji mozni sort }
    function  IsNumericSort(Prikaz:Variant;Sort:Integer):Boolean;virtual;
    { vrne True, ce je podani sort v prikazu numericen }
    function IsValidSearchKey(Key:Char):Boolean;virtual;
    { Kontrola tipk pri iskjanju v search polju }
    function  Search(const SearchStr:string):Boolean;virtual;
    { funkcija za iskanje. Postavi se na najblizji podatek.
      Alfanumericne sifre naj bodo podane z YU_UPPER. }

    { -- metode, ki dovoljujejo izvedbo posameznih operacij nad podatki }
    {    Ce je JaviNapako=True, potem naj javi tudi razlog zakaj dolocene
         operacije ni mozno izvesti ! }

    function  LahkoEditiramoTekociZapis(JaviNapako:Boolean):Boolean;virtual;
    function  LahkoBrisemoTekociZapis(JaviNapako:Boolean):Boolean;virtual;
    function  LahkoDodajamoNovZapis(JaviNapako:Boolean):Boolean;virtual;

    { -- utility procedure in funkcije }
    function  LocateInteger(const SearchFields,ResultField:string;
                            Key:Variant;Default:Integer):Integer;
    { Poisce podatek po kljucu v osnovni tabeli in vrne rezultat. Ce podatka
      ni, vrne Default. }
    function  LocateString(const SearchFields,ResultField:string;
                            Key:Variant;const Default:string):string;
    { Poisce podatek po kljucu v osnovni tabeli in vrne rezultat. Ce podatka
      ni, vrne Default. }
    function DolociNovoSifro(const ResultField:string;Default:Integer):Integer;
    { Poisce novo sifro glede na zadnji podatek v osnovni tabeli. Ce podatka ni,
      vrne Default. Ce osnovna tabela ni definirana, vrne 0. }

    { -- propertija za povezavo navzven }
    property BaznoIme : string read FBaznoIme; { bazno ime objekta }
    property NacinUnicenja : Integer read FNacinUnicenja;
        { na kasen nacin se unici, ce je kreiran dinamicno }
    property Tabela : TFDTable read FTabela write FTabela;
//***    property Tabela : TFDRDBMSDataSet read FTabela write FTabela;
    property DataSource : TDataSource read FDataSource write FDataSource;

    property OsnovniDM : TdmOsnova read FOsnovniDM write FOsnovniDM;
    property OsnovnaTabela : TFDTable read FOsnovnaTabela write FOsnovnaTabela;
//***    property OsnovnaTabela : TFDRDBMSDataSet read FOsnovnaTabela write FOsnovnaTabela;

    { -- propertija za trenutni izbrani prikaz in sort }
    property TekociPrikaz:Variant read FTekociPrikaz write SetTekociPrikaz;
    property TekociSort:Integer read FTekociSort write SetTekociSort;

    { -- propertiji za informacije o sortih }
    property SteviloSortov:Integer read GetSteviloSortov;
    property ImeTekocegaSorta:string read GetImeTekocegaSorta;
    property Sorti : TStringList read FSorti;
  end;

function PoveziDM(var FDataModule:TdmOsnova;const BaznoIme:string;Own:TComponent):Boolean;
{ Poveze in po potrebi kreira DM. Vrne True, ce je bil kreiran dinamicno. }

var
  DefaultUporabiImeKotAlias : Boolean = False;     { ali se osnovno ime lahko uporabi kot alias }

implementation

uses
  //  BtrAlias, //  BtrAlias, //  BtrAlias, //  BtrAlias,
  AppGlob{, AppMultiLang};

{$R *.DFM}

function PoveziDM(var FDataModule:TdmOsnova;const BaznoIme:string;Own:TComponent):Boolean;
{ Poveze in po potrebi kreira DM. Vrne True, ce je bil kreiran dinamicno. }
{ Glede na nacin unicenja, postavi Ownerja.                               }
var
  Razred   : TComponentClass;
begin
  Result := False; { ni bil dinamicno skreiran }
  if FDataModule<>nil then Exit;  { je ze skreirano }
  { najprej preverimo ali je bil modul kreiran kje drugje }
  FDataModule := PoisciPodatkovniModul('dm'+BaznoIme) as TdmOsnova;
  if not Assigned(FDataModule) then { modula nismo nasli - poskusamo ga kreirati }
    begin
      Razred := TComponentClass(GetClass('Tdm'+BaznoIme));
      if Razred=nil then
        raise Exception.Create('Za '+Own.Name+' ne najdem razreda za dm'+
                               BaznoIme+' !')
      else
        begin
          TObject(FDataModule) := Razred.NewInstance;
          try
            FDataModule.Create(nil);
            case FDataModule.NacinUnicenja of
              nuNeUnici : Application.InsertComponent(FDataModule);
              nuUniciZFormo : Own.InsertComponent(FDataModule);
            end;
          except
            FDataModule.Free;
            FDataModule := nil;
            raise Exception.Create('Za '+Own.Name+
                     ' ne morem kreirati povezave na DM !')
          end;
        end;
      Result := True;
    end
end;

procedure TdmOsnova.dmOsnovaCreate(Sender: TObject);
var
  I: Integer;
  DatPath : string;
begin
  FUporabiImeKotAlias := DefaultUporabiImeKotAlias;     { ali se osnovno ime lahko uporabi kot alias }
  { bazno ime objekta brez predpone in pripone }
  FBaznoIme := DolociBaznoIme(Name,'dm','Osnova');
  { tabelo in data source poskusamo vedno poiskati najprej direktno }
  FTabela := FindComponent('tbl'+BaznoIme) as TFDTable;
  FDataSource := FindComponent('ds'+BaznoIme) as TDataSource;
  I := 0;
  while ((FTabela=nil) or (FDataSource=nil)) and (I<=ComponentCount - 1) do
  begin
    if Components[I] is TFDTable then
    begin
      if FTabela=nil then
        FTabela := TFDTable(Components[I]);
    end
    else if Components[I] is TDataSource then
    begin
      if (FDataSource=nil) then
        FDataSource := TDataSource(Components[I]);
    end;
    Inc(I);
  end;

  if FTabela=nil then
    raise Exception.Create('Data modul '+Name+' nima tabele !');

  InicializacijaParametrov; { dodatne nastavitve parametrov }

  { Preverimo ali obstaja alias z istim imenom, kot je osnovno ime }
  { Ce obstaja, povozimo defolt nastavljene vrednosti }
//  if FUporabiImeKotAlias and
//     BtrAliasList.GetBtrieveAliasPath(UpperCase(FBaznoIme),DatPath) then
  if FUporabiImeKotAlias then
  begin
    FTabela.Active := False; { za vsak primer }
    FTabela.ConnectionName := UpperCase(FBaznoIme);
  end;

  FOsnovniDM     := TdmOsnova(Application.FindComponent(Name+'Osnova'));
  if FOsnovniDM=nil then
    FOsnovniDM := Self;
  FOsnovnaTabela := FOsnovniDM.FTabela;

  FTabela.Active := True;
  FSorti        := TStringList.Create;
  FTekociPrikaz := Null;
  FTekociSort   := 0;
  GetImenaSortov(Null,FSorti);
  PripraviSort;
  FNacinUnicenja := PrivzetiNacinUnicenja;
  { dodatne obdelave za SQL }
  if FTabela.DataBase.IsSQLBased then
    begin
      FOldAfterPost   := FTabela.AfterPost;
      FOldAfterDelete := FTabela.AfterDelete;
      FOldOnPostError := FTabela.OnPostError;
      FTabela.AfterPost   := CommitAfterPost;
      FTabela.AfterDelete := CommitAfterDelete;
//      FTabela.AfterPost   := CommitAfterDelete;
//      FTabela.AfterDelete := CommitAfterPost;
      FTabela.OnPostError := TabelaPostError;
    end;
  InitMultiLanguage;
end;

procedure TdmOsnova.dmOsnovaDestroy(Sender: TObject);
begin
  FSorti.Free;
  UnBindMultiLanguage(Self);
end;

procedure TdmOsnova.InicializacijaParametrov;
{ dodatne nastavitve parametrov }
begin
end;

procedure TdmOsnova.InitMultiLanguage;
begin
  BindMultiLanguage(Self);
end;

procedure TdmOsnova.PripraviZapis(VrstaOperacije:Integer);
begin
  case VrstaOperacije of
  voDodajanje    : FTabela.Insert;
  voSpreminjanje : FTabela.Edit;
  end;
end;

function TdmOsnova.LahkoEditiramoTekociZapis(JaviNapako:Boolean):Boolean;
begin
  Result := True;
end;

function TdmOsnova.LahkoBrisemoTekociZapis(JaviNapako:Boolean):Boolean;
begin
  Result := True;
end;

function TdmOsnova.LahkoDodajamoNovZapis(JaviNapako:Boolean):Boolean;
begin
  Result := True;
end;

procedure TdmOsnova.GetImenaSortov(Prikaz:Variant;Seznam:TStringList);
begin
end;

function TdmOsnova.GetIndexFields:string;
{ Vrne IndexFieldNames za tekoci prikaz in sort }
begin
  if FSorti.Count>0 then
    Result := FSorti.Values[ImeTekocegaSorta]
  else
    Result := '';
end;

procedure TdmOsnova.PostaviRangeInKljuc;
{ Glede na prikaz in sort postavi range in kljuc }
var
  IndexFields : string;
begin
  IndexFields := GetIndexFields;
  if (Tabela.IndexFieldNames<>IndexFields) and (IndexFields<>'') then
    begin
      FRangeJePostavljen := False;
      Tabela.IndexFieldNames := IndexFields;
    end;

  PostaviRange;
end;

procedure TdmOsnova.PostaviRange;
{ Glede na prikaz postavi range }
begin
  if not VarIsNull(FTekociPrikaz) then
    begin
      Tabela.SetRangeStart;
      PostaviKljucGledeNaPrikaz;
      Tabela.SetRangeEnd;
      PostaviKljucGledeNaPrikaz;
      Tabela.ApplyRange;
      FRangeJePostavljen := True;
    end
  else if FRangeJePostavljen then
    begin
      Tabela.CancelRange;
      FRangeJePostavljen := False;
    end;
  FCurrentSortIsNumeric := IsNumericSort(FTekociPrikaz,FTekociSort);
end;

procedure TdmOsnova.PostaviKljucGledeNaPrikaz;
{ Postavi polja kljuca glede na trenutno vrednost prikaza }
var
  D,I : Integer;
begin
  if not VarIsNull(FTekociPrikaz) then
    begin
      if VarIsArray(FTekociPrikaz) then
        begin
          D := VarArrayHighBound(FTekociPrikaz,1);
          for I:=FDodatniSegmentiPrikaza to D do
            Tabela.IndexFields[I-FDodatniSegmentiPrikaza].Value := FTekociPrikaz[I];
          Tabela.KeyFieldCount := D+1;
        end
      else
        begin
          if FDodatniSegmentiPrikaza=0 then
            begin
              Tabela.IndexFields[0].Value := FTekociPrikaz;
              Tabela.KeyFieldCount := 1;
            end
          else
            Tabela.KeyFieldCount := 0;
        end;
    end
  else
    Tabela.KeyFieldCount := 0;
end;

procedure TdmOsnova.SetTekociSort(Value:Integer);
begin
  if FTekociSort<>Value then
    begin
      FTekociSort := Value;
      PripraviSort;
    end;
end;

procedure TdmOsnova.PripraviSort;
begin
  PostaviRangeInKljuc;
  FTabela.Refresh;
end;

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

procedure TdmOsnova.SetTekociPrikaz(Value:Variant);
begin
  if not EqualVar(FTekociPrikaz,Value) then
    begin
      FTekociPrikaz := Value;
      PripraviPrikaz;
    end;
end;

procedure TdmOsnova.PripraviPrikaz;
begin
  if PreveriSort then  { ali je potrebno popraviti kljuc }
    PostaviRangeInKljuc
  else
    PostaviRange;
end;

function TdmOsnova.PreveriSort:Boolean;
{ Vrne True, ce se mora ob spremembi prikaza spremeniti tudi kljuc. }
begin
  if FRazlicniSortiZaPrikaze then { sorti med prikazi se razlikujejo }
    begin
      FSorti.Clear;
      GetImenaSortov(FTekociPrikaz,FSorti);
      Result := True;
    end
  else
    Result := False;
end;

procedure TdmOsnova.SpremembaSorta;
begin
  if FSorti.Count>1 then
    begin
      Inc(FTekociSort);
      if FTekociSort>=FSorti.Count then
        FTekociSort := 0;
      PripraviSort;
    end;
end;

function TdmOsnova.GetSteviloSortov:Integer;
begin
  Result := FSorti.Count;
end;

function TdmOsnova.GetImeTekocegaSorta:string;
begin
  if FSorti.Count>0 then
    Result := FSorti.Names[FTekociSort]
  else
    Result := '';
end;

function TdmOsnova.IsValidSearchKey(Key:Char):Boolean;
begin
  if FCurrentSortIsNumeric then
    Result := Key in ['0'..'9']
  else
    Result := Key in [' '..#126,'Š','š','Ž','ž','È','è','Æ','æ','Ð','ð','ä','Ä','ö','Ö','ü','Ü'];
end;

function TdmOsnova.Search(const SearchStr:string):Boolean;

procedure InternalFind(SV:Variant);
var
  I : Integer;
begin
  FTabela.SetKey;
  PostaviKljucGledeNaPrikaz;
  I := FTabela.KeyFieldCount;
  FTabela.IndexFields[I].Value := SV;
  FTabela.KeyFieldCount := I+1;
  FTabela.GotoNearest;
end;

begin
  Result := True;
  if SearchStr = '' then Exit;
  if FCurrentSortIsNumeric then
    begin
      if not IsNumber(Trim(SearchStr)) then
        Result := False
      else
        begin
//          FTabela.FindNearest([StrToInt(Trim(SearchStr))]);
          InternalFind(StrToInt(Trim(SearchStr)));
        end;
    end
  else
    InternalFind(SearchStr);
end;

function TdmOsnova.IsNumericSort(Prikaz:Variant;Sort:Integer):Boolean;
var
  I : Integer;
begin
  Result := (Tabela.IndexFieldCount>0);
  if Result then
    begin
      if VarIsNull(FTekociPrikaz) then
        I := 0
      else
        begin
          if not VarIsArray(FTekociPrikaz) then
            I := 1
          else
            I := VarArrayHighBound(FTekociPrikaz,1)+1;
          if I>FDodatniSegmentiPrikaza then
            I := I-FDodatniSegmentiPrikaza
          else
            I := 0;
        end;
      if I>=Tabela.IndexFieldCount then
        Result := False
      else
        Result := Tabela.IndexFields[I].DataType<>ftString;
    end;
end;

{ -- utility procedure in funkcije }

function TdmOsnova.LocateInteger(const SearchFields,ResultField:string;
                                 Key:Variant;Default:Integer):Integer;
{ Poisce podatek po kljucu v osnovni tabeli in vrne rezultat. Ce podatka
  ni, vrne Default. }
begin
  if (FOsnovnaTabela=nil) or not FOsnovnaTabela.Locate(SearchFields,Key,[]) then
    Result := Default
  else
    Result := FOsnovnaTabela[ResultField];
end;

function TdmOsnova.LocateString(const SearchFields,ResultField:string;
                                Key:Variant;const Default:string):string;
{ Poisce podatek po kljucu v osnovni tabeli in vrne rezultat. Ce podatka
  ni, vrne Default. }
begin
  if (FOsnovnaTabela=nil) or not FOsnovnaTabela.Locate(SearchFields,Key,[]) then
    Result := Default
  else
    Result := FOsnovnaTabela[ResultField];
end;

function TdmOsnova.DolociNovoSifro(const ResultField:string;Default:Integer):Integer;
{ Poisce novo sifro glede na zadnji podatek v osnovni tabeli. Ce podatka ni,
  vrne Default. Ce osnovna tabela ni definirana, vrne 0. }
begin
  if FOsnovnaTabela=nil then
    Result := 0
  else
    begin
      FOsnovnaTabela.Last;
      if FOsnovnaTabela.BOF then { Prazna tabela (EOF je po Last vedno True) }
        Result := Default
      else
        Result := FOsnovnaTabela[ResultField]+1;
    end;
end;

{ dodano za SQL - po Marjanu }

procedure TdmOsnova.CommitAfterPost(DataSet: TDataSet);
begin
try
  if Assigned(FOldAfterPost) then
    FOldAfterPost(DataSet)
  else
    with DataSet as TFDTable do
      begin
        if (not Database.IsSQLBased) OR MSSQL OR (not CommitAfter_prm) then Exit; { ni ORACLE  }
        if Database.InTransaction then
          Database.Commit;
        Database.StartTransaction;
        try
          Database.Commit;
        except
          Database.RollBack
        end;
        Dataset.EnableControls;
      end;
except
end;
end;

procedure TdmOsnova.CommitAfterDelete(DataSet: TDataSet);
begin
try
  if Assigned(FOldAfterDelete) then
    FOldAfterDelete(DataSet)
  else
    with DataSet as TFDTable do
      begin
        if (not Database.IsSQLBased) OR MSSQL OR (not CommitAfter_prm) then Exit; { ni ORACLE  }
        if Database.InTransaction then
          Database.Commit;
        Database.StartTransaction;
        try
          Database.Commit;
        except
          Database.RollBack
        end;
        Dataset.EnableControls;
      end;
except
end;
end;

procedure TdmOsnova.TabelaPostError(DataSet: TDataSet;
  E: EDatabaseError; var Action: TDataAction);
begin
  if Assigned(FOldOnPostError) then
    FOldOnPostError(DataSet,E,Action)
  else
    if (E is EFDDBEngineException) then
       if (E as EFDDBEngineException).Errors[0].ErrorCode = 9729 then DataSet.Cancel
       else  DataSet.Cancel;
end;

end.


