unit DataOsnova;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  TMDataM, DB, DBClient, FormOsnova, DialogOsnova, Variants, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  vcl.wwDialog, vcl.wwIDlg;

type
  TdmOsnova = class(TMDataModule)
    wwIzbira: TwwSearchDialog;
    procedure MDataModuleCreate(Sender: TObject);
  private
    { Private declarations }
    FBaznoIme: string; { bazno ime objekta brez predpone in pripone }
    function GetForma: TfrmOsnova;
    function GetDialog: TdlgOsnova;
  protected
    { dodatni parametri }
    FUporabiImeKotAlias: Boolean; { ali se osnovno ime lahko uporabi kot alias }
    FDodatniSegmentiPrikaza: Integer; { dodatni segmenti za vrsto prikaza }
    FCurrentSortIsNumeric: Boolean; { ali je tekoci sort numericen }

    { forma in dialog  }
    FForma: TfrmOsnova;
    FDialog: TdlgOsnova;

    function GetSortInfo: string; override;
    { vrne informacijo o sortu za tabelo }
    function GetRangeInfo: Variant; override;
    { vrne informacijo o rangu za tabelo }

    { metode za dinamicno povezovanje tabel in datasourca }
    function DolociOsnovnoTabelo: TDataSet; override;
    function DolociTabelo: TMTable; override;
    function DolociDataSource: TDataSource; override;
    function DolociFormo: TfrmOsnova; virtual;
    function DolociDialog: TdlgOsnova; virtual;

    procedure SetTekociPrikaz(Value: Variant); override;
    { sprememba prikaza }

    function IsValidSearchKey(Key: Char): Boolean; override;
    { Kontrola tipk pri iskjanju v search polju }
    function SteviloSortov: Integer; override;
    function ImeTekocegaSorta: string; override;
    function IzvediOperacijoDialoga(VrstaOperacije: Integer): Boolean; override;

    function IsNumericSort(Prikaz: Variant; Sort: Integer): Boolean; virtual;
    { za SQL se ni pametne metode za ugotavljanje numericnih sortov }
  public
    constructor CreateFromTable(AOwner: TComponent; Tabela: TMTable);
//    procedure SpremembaSorta;override;
    { preklop na naslednji sort }
    function Search(const SearchStr: string): Boolean; override;
    { metoda za iskanje }

    function Zadnji(Tabela, Polje, Baza: string): Integer;
    { metoda za zadnjo sifro }

    function Izbira: Boolean; virtual;

    property BaznoIme: string read FBaznoIme; { bazno ime objekta }
    property Forma: TfrmOsnova read GetForma write FForma;
    property Dialog: TdlgOsnova read GetDialog write FDialog;
  end;


var
  DefaultUporabiImeKotAlias: Boolean = False;
  { ali se osnovno ime lahko uporabi kot alias }

function KreirajDMO(DS: TDataSet; Sorti: TSTringList): TdmOsnova;

implementation

uses AppGlob, unitprevod;

{$R *.DFM}

function KreirajDMO(DS: TDataSet; Sorti: TSTringList): TdmOsnova;
begin
  Result := TdmOsnova.CreateFromTable(Application, CreateMTable(DS));
  Result.FSorti := Sorti;
  Result.PostaviRangeInKljuc;
end;

constructor TdmOsnova.CreateFromTable(AOwner: TComponent; Tabela: TMTable);
begin
  FTabela := Tabela;
  inherited Create(AOwner);
end;

function TdmOsnova.DolociOsnovnoTabelo: TDataSet;
var
  I: Integer;
begin
(*
  Result := FindComponent('otbl' + BaznoIme) as TDataSet;
  if Result <> nil then Exit; { nasli }
  if Tabela <> nil then { obstaja glavna tabela }
    Result := CloneDataSet(Tabela.AsDataSet)
  else
  begin
    for I := 0 to ComponentCount - 1 do
    begin
      if Components[I] is TDataSet then
      begin
        Result := TDataSet(Components[I]);
        Break;
      end;
    end;
  end;
*)
end;

function TdmOsnova.DolociTabelo: TMTable;
var
  DS: TDataSet;
begin
  DS := FindComponent('tbl' + BaznoIme) as TDataSet;
  if DS = nil then
  begin
    if OsnovnaTabela <> nil then { po potrebi poisce osnovno tabelo }
    begin
      DS := CloneDataSet(OsnovnaTabela);
      CopyEvents(OsnovnaTabela, DS);
    end;
  end;
  if DS <> nil then
    Result := CreateMTable(DS)
  else
    Result := nil;
end;

function TdmOsnova.DolociDataSource: TDataSource;
var
  I: Integer;
begin
  Result := FindComponent('ds' + BaznoIme) as TDataSource;
  if Result <> nil then Exit; { nasli }
  for I := 0 to ComponentCount - 1 do
  begin
    if Components[I] is TDataSource then
    begin
      Result := TDataSource(Components[I]);
      Break;
    end;
  end;
  if Result = nil then
  begin
    Result := TDataSource.Create(Self);
    if Tabela <> nil then { po potrebi poisce tabelo }
      Result.DataSet := Tabela.AsDataSet;
  end;
end;

procedure TdmOsnova.MDataModuleCreate(Sender: TObject);

  function AliasExists(const Name: string): Boolean;
  var
    Aliases: TstringList;
  begin
    Aliases := TstringList.Create;
//13.03.2016    Session.GetAliasNames(Aliases);
    Result := Aliases.IndexOf(Name) >= 0;
    Aliases.Free;
  end;

begin
  FUporabiImeKotAlias := DefaultUporabiImeKotAlias; { ali se osnovno ime lahko uporabi kot alias }
  FBaznoIme := DolociBaznoIme(Name, 'dm', 'Osnova');
  FTekociPrikaz := Null;
  FTekociSort := 0;

  InicializacijaParametrov; { dodatne nastavitve parametrov }

  { Preverimo ali obstaja alias z istim imenom, kot je osnovno ime }
  { Ce obstaja, povozimo defolt nastavljene vrednosti }
  if FUporabiImeKotAlias  and
    AliasExists(UpperCase(FBaznoIme)) then
  begin
    with (Tabela.AsDataSet) do
    begin
      Active := False; { za vsak primer }
    end;
  end;
//  Tabela.Open; MARJAN 26.01.1999 ??? KDO JE TO NOTER DAL ?!!!
  inherited; { klicemo na koncu, da se izvede lokalizacija }

end;

(*
procedure TdmOsnova.SpremembaSorta;
begin
  if FSorti.Count>1 then
    begin
      Inc(FTekociSort);
      if FTekociSort>=FSorti.Count then
        FTekociSort := 0;
      PostaviRangeInKljuc;
    end;
end;
*)

function TdmOsnova.GetSortInfo: string;
begin
  if FSorti.Count > 0 then
    Result := FSorti.Values[ImeTekocegaSorta]
  else
    Result := '';
end;

function TdmOsnova.GetRangeInfo: Variant;
var
  D, I: Integer;
begin
  if (FDodatniSegmentiPrikaza = 0) or VarIsNull(FTekociPrikaz) then
    Result := FTekociPrikaz
  else
  begin
    if VarIsArray(FTekociPrikaz) then
    begin
      D := VarArrayHighBound(FTekociPrikaz, 1) + 1; { stevilo elementov }
      if FDodatniSegmentiPrikaza >= D then
        Result := Null
      else
      begin
        Result := VarArrayCreate([0, D - FDodatniSegmentiPrikaza - 1], varVariant);
        for I := 0 to D - 1 do
          Result[I] := FtekociPrikaz[I + FDodatniSegmentiPrikaza];
      end;
    end
    else { samo eno polje in FDodatniSegmentiPrikaza>0 }
      Result := Null;
  end;
end;

function TdmOsnova.SteviloSortov: Integer;
begin
  Result := Sorti.Count;
end;

function TdmOsnova.ImeTekocegaSorta: string;
begin
  if FSorti.Count > 0 then
    Result := FSorti.Names[FTekociSort]
  else
    Result := '';
end;

function TdmOsnova.IsValidSearchKey(Key: Char): Boolean;
begin
  if FCurrentSortIsNumeric then
    Result := Key in ['0'..'9']
  else
    Result := true;
//01.04.2016    Result := Key in [' '..#126, 'Š', 'š', 'È', 'è', 'Æ', 'æ', 'Ð', 'ð', 'ž', 'Ž'];
end;

function TdmOsnova.Search(const SearchStr: string): Boolean;

begin
  try
    Result := Tabela.Search(SearchStr);
  except
  end;
end;

function TdmOsnova.IsNumericSort(Prikaz: Variant; Sort: Integer): Boolean;
begin
  Result := Tabela.IsNumericSort;
end;

function TdmOsnova.GetForma: TfrmOsnova;
begin
  if FForma = nil then
    FForma := DolociFormo;
  Result := FForma;
end;

function TdmOsnova.DolociFormo: TfrmOsnova;
var
  Razred: TComponentClass;
begin
  Result := PoisciFormo('frm' + BaznoIme) as TfrmOsnova;
  if not Assigned(Result) then { modula nismo nasli - poskusamo ga kreirati }
  begin
    Razred := TComponentClass(GetClass('Tfrm' + BaznoIme));
    if Razred <> nil then
    begin
      TObject(Result) := Razred.NewInstance;
      try
        Result.Create(Self);
(*
            case FForma.NacinUnicenja of
              nuNeUnici : Application.InsertComponent(FForma);
              nuUniciZFormo : Own.InsertComponent(FForma);
              nuUniciTakoj : FForma.Kreator := @FForma;
            end;
*)
      except
        Result.Free;
        Result := nil;
      end;
    end;
    if Result = nil then
      Result := KreirajFRMO(Self, BaznoIme, Self);
  end;
end;

function TdmOsnova.GetDialog: TdlgOsnova;
begin
  if FDialog = nil then
  begin
    FDialog := DolociDialog;
    if FDialog <> nil then
      FDialog.DataModule := Self;
  end;
  Result := FDialog;
end;

function TdmOsnova.DolociDialog: TdlgOsnova;
var
  Razred: TComponentClass;
begin
  Result := PoisciFormo('dlg' + BaznoIme) as TdlgOsnova;
  if not Assigned(Result) then { modula nismo nasli - poskusamo ga kreirati }
  begin
    Razred := TComponentClass(GetClass('Tdlg' + BaznoIme));
    if Razred <> nil then
    begin
      TObject(Result) := Razred.NewInstance;
      try
        Result.Create(Self);
(*
            case FForma.NacinUnicenja of
              nuNeUnici : Application.InsertComponent(FForma);
              nuUniciZFormo : Own.InsertComponent(FForma);
              nuUniciTakoj : FForma.Kreator := @FForma;
            end;
*)
      except
        Result.Free;
        Result := nil;
      end;
    end;
    if Result = nil then
      raise Exception.Create('Za ' + Name +
        ' ne morem kreirati povezave na dialog !')
//        Result := KreirajFRMO(Self,BaznoIme,Self);
  end;
end;

function TdmOsnova.Izbira: Boolean;
begin
try
  Tabela.Open;
  if forma.Visible then Begin // 21.07.2016 marjan - ker èe je odprata vse štekne
      if (Tekocisort=0) and (Sorti.Count > 1) then Begin
         SpremembaSorta;
         SpremembaSorta;
      End;
      wwIzbira.SearchTable:=Tabela.AsDataSet;
      wwIzbira.Execute;
      end
  else
    Result := Forma.Izbira;

(*
// http://stackoverflow.com/questions/11943695/is-the-form-already-open
  if forma.Visible then // 21.07.2016 marjan - ker èe je odprata vse štekne
     sporocilo('Izbira ni možna, ker je odprta izbrana forma '+forma.Caption)
  else
    Result := Forma.Izbira;
*)
except
end;  
end;

function TdmOsnova.IzvediOperacijoDialoga(VrstaOperacije: Integer): Boolean;
begin
  Result := Dialog.IzvediOperacijo(VrstaOperacije);
end;

procedure TdmOsnova.SetTekociPrikaz(Value: Variant);
{ sprememba prikaza }
begin
  inherited;
  if (FForma <> nil) and (FForma.Visible) and FRazlicniSortiZaPrikaze then
    Forma.PoazurirajSortnoPanelo;
end;

function TdmOsnova.Zadnji(Tabela, Polje, Baza: string): Integer;
var TempQ: TFDQuery;
begin
  TempQ := TFDQuery.Create(Self);
  try
    TempQ.ConnectionName := Baza;
    TempQ.SQL.Text := 'SELECT MAX(' + Polje + ') AS ZADNJI FROM ' + Tabela;
    TempQ.Open;
    if TempQ.Bof and TempQ.Eof then
      Result := 1
    else
      Result := TempQ.FieldByName('ZADNJI').AsInteger;
    TempQ.Close;
    TempQ.Free;
  except
    TempQ.Free;
    Result := 1;
  end;
end;
end.

