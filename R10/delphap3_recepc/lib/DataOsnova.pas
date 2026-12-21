unit DataOsnova;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, DB,
  variants, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  Datasnap.DBClient,MTables;




type
  TdmOsnova = class(TDataModule)
    procedure dmOsnovaCreate(Sender: TObject);
    procedure dmOsnovaDestroy(Sender: TObject);virtual;
  private
    { Private declarations }

    { za delo z SQL }
    FOldAfterPost   : TDataSetNotifyEvent;
    FOldAfterDelete : TDataSetNotifyEvent;
    FOldOnPostError : TDataSetErrorEvent;

    procedure SetTekociPrikaz(Value:Variant);
    procedure SetTekociSort(Value:Integer);
    function GetSteviloSortov:Integer;

    procedure CommitAfterPost(DataSet: TDataSet);
    procedure CommitAfterDelete(DataSet: TDataSet);

    procedure TabelaPostError(DataSet: TDataSet;E: EDatabaseError; var Action: TDataAction);
    function GetTekociPrikaz: Variant;
    function GetTekociSort: Integer;


  protected
    { dodatne spremenljivke za nadzor delovanja }
    FUporabiImeKotAlias : Boolean;     { ali se osnovno ime lahko uporabi kot alias }

    FTabela        : TMTable;
    FDataSource    : TDataSource;

    FBaznoIme      : string;    { bazno ime objekta brez predpone in pripone }
    FNacinUnicenja : Integer;   { na kasen nacin se unici, ce je kreiran dinamicno }

    FOsnovniDM     : TdmOsnova; { kazalec na modul dmXXXXOsnova - lahko je Self }
    FOsnovnaTabela : TMTable;   { tabela iz dmXXXXOsnova }

    function  GetImeTekocegaSorta:string;virtual;
    { Vrne True, ce se mora ob spremembi prikaza spremeniti tudi kljuc. }

    procedure PostaviRangeInKljuc;virtual;
    { GLAVNA METODA ! Glede na prikaz in sort postavi range in kljuc }
    function  GetIndexFields:string;virtual;
    { Vrne IndexFieldNames za tekoci prikaz in sort }

    procedure InicalizacijaParametrov(Sender:TMTable);virtual;
    { povozimo za dodatne nastavitve parametrov }

    { -- metode, ki jih je potrebno povoziti pri uporabi prikazov in sorta }

    procedure GetImenaSortov(Prikaz:Variant;Seznam:TStringList);virtual;

    { napolni seznam z imeni sortov in pripadajocih kljucev v obliki:
      'naziv=seznam polj za kljuc' }
    procedure InitMultiLanguage;virtual;
    { Inicializacija vecjezicnosti }
    procedure PoveziDataSete;//virtual;
    { Poišèe vse prisotne data sete in data source in iz njih naredi MTabele }
  public
    { Public declarations }
	  function DolociTabelo: TMTable;  // marajan 07.08.2017
    function SplosnoBrisanje(DataSet : TDataset;const Sporocilo:string):Boolean;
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

{19.03.2007 v komentar
    function  LahkoEditiramoTekociZapis(JaviNapako:Boolean):Boolean;virtual;
    function  LahkoBrisemoTekociZapis(JaviNapako:Boolean):Boolean;virtual;
    function  LahkoDodajamoNovZapis(JaviNapako:Boolean):Boolean;virtual;
}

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
    property Tabela : TMTable read FTabela write FTabela;
//***    property Tabela : TDBDataSet read FTabela write FTabela;
    property DataSource : TDataSource read FDataSource write FDataSource;

    property OsnovniDM : TdmOsnova read FOsnovniDM write FOsnovniDM;
    property OsnovnaTabela : TMTable read FOsnovnaTabela write FOsnovnaTabela;
//***    property OsnovnaTabela : TDBDataSet read FOsnovnaTabela write FOsnovnaTabela;

    { -- propertija za trenutni izbrani prikaz in sort }
    property TekociPrikaz:Variant read GetTekociPrikaz write SetTekociPrikaz;
    property TekociSort:Integer read GetTekociSort write SetTekociSort;

    { -- propertiji za informacije o sortih }
    property SteviloSortov:Integer read GetSteviloSortov;
    property ImeTekocegaSorta:string read GetImeTekocegaSorta;
//    property Sorti : TStringList read FSorti;
  end;

function PoveziDM(var FDataModule:TdmOsnova;const BaznoIme:string;Own:TComponent):Boolean;
{ Poveze in po potrebi kreira DM. Vrne True, ce je bil kreiran dinamicno. }

var
  DefaultUporabiImeKotAlias : Boolean = False;     { ali se osnovno ime lahko uporabi kot alias }

{ Odpre tabelo z morebitnim upostevanjem imena kot Aliasa }



implementation



uses AppGlob;



{$R *.DFM}

function PoveziDM(var FDataModule:TdmOsnova;const BaznoIme:string;Own:TComponent):Boolean;
{ Poveze in po potrebi kreira DM. Vrne True, ce je bil kreiran dinamicno. }
{ Glede na nacin unicenja, postavi Ownerja.                               }
var
  Razred   : TComponentClass;
begin
try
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
except
  Result := False;
end;
end;

var
  AliasNames : TStringList=nil;

function TdmOsnova.DolociTabelo: TMTable;
var
  DS: TDataSet;
begin
  DS := FindComponent('tbl' + BaznoIme) as TDataSet;
  if DS = nil then
  begin
    if OsnovnaTabela <> nil then { po potrebi poisce osnovno tabelo }
    begin
      DS := CloneDataSet(OsnovnaTabela.AsDataSet);
      CopyEvents(OsnovnaTabela.AsDataSet, DS);
    end;
  end;
  if DS <> nil then
    Result := CreateMTable(DS)
  else
    Result := nil;
end;

procedure TdmOsnova.dmOsnovaCreate(Sender: TObject);
begin

  FBaznoIme := DolociBaznoIme(Name,'dm','');
  FUporabiImeKotAlias := DefaultUporabiImeKotAlias;     { ali se osnovno ime lahko uporabi kot alias }
  FNacinUnicenja := PrivzetiNacinUnicenja;
  PoveziDataSete;
  FOsnovniDM     := TdmOsnova(Application.FindComponent(Name+'Osnova'));
  if FOsnovniDM=nil then
    FOsnovniDM := Self;
  FOsnovnaTabela := FOsnovniDM.FTabela;
  { dodatne obdelave za SQL }

  InitMultiLanguage;

  if FTabela.AsDataSet <>nil then//is TTable then
     FTabela.AsDataSet.Active:=true;

end;

procedure TdmOsnova.dmOsnovaDestroy(Sender: TObject);
begin
try
  UnBindMultiLanguage(Self);
except
  on E: Exception do if ExceptionShow then  Application.HandleException(Application)
end;

end;

procedure TdmOsnova.InitMultiLanguage;
begin
try
  BindMultiLanguage(Self);
except
    on E: Exception do if ExceptionShow then  Application.HandleException(Application)
end;

end;

procedure TdmOsnova.PripraviZapis(VrstaOperacije:Integer);
begin
try
  case VrstaOperacije of
  voDodajanje    : FTabela.Insert;
  voSpreminjanje : FTabela.Edit;
  end;
except
  on E: Exception do if ExceptionShow then  Application.HandleException(Application)
end;

end;
{ 19.03.2007 komentar, ker ni veè v uporabi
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
}

procedure TdmOsnova.GetImenaSortov(Prikaz:Variant;Seznam:TStringList);
begin

end;

function TdmOsnova.GetIndexFields:string;
{ Vrne IndexFieldNames za tekoci prikaz in sort }
begin
try
  if (FTabela<>nil) and (FTabela.Sorti.Count>0) then
    Result := FTabela.Sorti.Values[FTabela.ImeTekocegaSorta]
  else
    Result := '';
except
    on E: Exception do if ExceptionShow then  Application.HandleException(Application)
end;
end;

procedure TdmOsnova.PostaviRangeInKljuc;
{ Glede na prikaz in sort postavi range in kljuc }
begin
try
  FTabela.PostaviRangeInKljuc;
except
    on E: Exception do if ExceptionShow then  Application.HandleException(Application)
end;
end;

procedure TdmOsnova.SetTekociSort(Value:Integer);
begin
try
  FTabela.TekociSort := Value;
except
    on E: Exception do if ExceptionShow then  Application.HandleException(Application)
end;
end;

procedure TdmOsnova.SetTekociPrikaz(Value:Variant);
begin
try
  FTabela.TekociPrikaz := Value;
except
    on E: Exception do if ExceptionShow then  Application.HandleException(Application)
end;

end;

procedure TdmOsnova.SpremembaSorta;
begin
try
  FTabela.SpremembaSorta;
except
    on E: Exception do if ExceptionShow then  Application.HandleException(Application)
end;

end;

function TdmOsnova.GetSteviloSortov:Integer;
begin
  Result := FTabela.Sorti.Count;
end;

function TdmOsnova.GetImeTekocegaSorta:string;
begin
try
  if FTabela.Sorti.Count>0 then
    Result := FTabela.Sorti.Names[FTabela.TekociSort]
  else
    Result := '';
except
    on E: Exception do if ExceptionShow then  Application.HandleException(Application)
end;

end;

function TdmOsnova.IsValidSearchKey(Key:Char):Boolean;
begin
  Result := FTabela.IsValidSearchKey(Key);
end;

function TdmOsnova.Search(const SearchStr:string):Boolean;

begin
  Result := FTabela.Search(SearchStr);
end;

function TdmOsnova.IsNumericSort(Prikaz:Variant;Sort:Integer):Boolean;
begin
  Result := FTabela.IsNumericSort;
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
(*  marjan 01.05.2016 - to je brez veze
try
  if Assigned(FOldAfterPost) then
    FOldAfterPost(DataSet)
  else
    with DataSet as TFDTable do
      begin
        if not Database.IsSQLBased then Exit; { ni SQL }
        if MsSql then Exit; { ni SQL }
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
    on E: Exception do  Application.ShowException(E);
end;
*)
end;

procedure TdmOsnova.CommitAfterDelete(DataSet: TDataSet);
begin
(* marjan 01.05
try
  if Assigned(FOldAfterDelete) then
    FOldAfterDelete(DataSet)
  else if FTabela.AsDataSet is TFDTable then
    with FTabela.AsDataSet as TFDTable do
      begin
        if not Database.IsSQLBased then Exit; { ni SQL }
        if MsSql then Exit; { ni SQL }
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
    on E: Exception do if ExceptionShow then  Application.HandleException(Application)
end;
*)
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

procedure TdmOsnova.PoveziDataSete;
var
  I ,J: Integer;
  C : TComponent;
  T : TMTable;
  Ime : string;
begin

  { poišèemo DataSete }
  T := nil;
  C := nil;
  for I:=0 to ComponentCount-1 do
    begin
      C := Components[I];

      if C is TDataSet then
        begin
          Ime := UpperCase(C.Name);
          if (Ime='TBL'+UpperCase(FBaznoIme)) or
             (Ime+'OSNOVA'='TBL'+UpperCase(FBaznoIme)) then
             begin
                T := CreateMTable( C as TDataSet,Self,nil,
                  nil,nil,0,'',True,'',(Ime+'OSNOVA'<>'TBL'+UpperCase(FBaznoIme)));
                T.Active:=true;
                C := FindComponent('ds'+FBaznoIme);
                if (C<>nil) and (C is TDataSource) then
                  T.DataSource := C as TDataSource
                else
                  C := nil;

                InicalizacijaParametrov(T);
                T.OnGetImenaSortov := Self.GetImenaSortov;
//                T.OnSpremembaPrikaza:=T.FOnSpremembaPrikaza;
                T.PostaviRangeInKljuc;   //andrej. dodal in umaknil iz TMTable.Create

                if FUporabiImeKotAlias and  (T.AsDataSet is tFdquery) then

                  begin
                    with T.AsDataSet as TfdQuery  do
                      begin
                        Active := False; { za vsak primer }
                        ConnectionName := UpperCase(T.BaznoIme);
                        Active := True;
                      end;
                  end;
                FTabela := T;
                FDataSource := C as TDataSource;
                Break;
              end
              else
            end;
    end;//FOR I
  if FTabela=nil then
    raise Exception.Create('Data modul '+Name+' nima tabele !');
end;

function TdmOsnova.GetTekociPrikaz: Variant;
begin
  Result := FTabela.TekociPrikaz;
end;

function TdmOsnova.GetTekociSort: Integer;
begin
  Result := FTabela.TekociSort;
end;

procedure TdmOsnova.InicalizacijaParametrov(Sender: TMTable);
begin
  { niè }
end;
function TdmOsnova.SplosnoBrisanje(DataSet : TDataset;const Sporocilo:string):Boolean;
{ Brisanje po potrditvi }
var
  Spor : string;
begin
  Result := False;
  if Sporocilo='' then
    Spor := Translate('Brišem tekoèi zapis ?')
  else
    Spor := Translate(Sporocilo);
  if Application.MessageBox(PChar(Spor), PChar(Translate('Brisanje')),
                            MB_ICONINFORMATION+MB_YESNO) = IDYES then
    begin
      DataSet.Delete;
      Result := True;
    end;
end;


end.
