unit DataImena;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, DB, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TImena = class
  private
    FSeznam : TStringList;

    function GetIme(Indeks:Integer):string;virtual;
    function GetSteviloImen:Integer;virtual;
    procedure Dodaj(const Komponenta:string);virtual;
  public
    constructor Create;
    destructor Destroy;override;

    property Imena[Indeks:Integer]:string read GetIme;
    property SteviloImen:Integer read GetSteviloImen;
  end;

  TImenaTextFile = class(Timena)
  public
    constructor Create(const ImeDat,Defolt:string);
  end;

  TImenaDB = class(Timena)
  public
    constructor Create(Tabela:TFDQuery;const ImeKljuca,ImePolja,Defolt:string);
  end;

  TdmImena = class(TDataModule)
    tblVrsteStoritev: TFDQuery;
    procedure dmImenaCreate(Sender: TObject);
  private
    { Private declarations }
    ImenaVrst    : TImenaDB;
    ImenaObrokov : TImenaTextFile;
    ImenaCenikov : TImenaTextFile;

    function GetImeVrste(Indeks:Integer):string;
    function GetSteviloVrst:Integer;
    function GetImeObroka(Indeks:Integer):string;
    function GetSteviloObrokov:Integer;
    function GetImeCenika(Indeks:Integer):string;
    function GetSteviloCenikov:Integer;
  public
    { vrsta storitve }
    property ImeVrste[Indeks:Integer]:string read GetImeVrste;
    property SteviloVrst : Integer read GetSteviloVrst;

    { imena obrokov }
    property ImeObroka[Indeks:Integer]:string read GetImeObroka;
    property SteviloObrokov : Integer read GetSteviloObrokov;

    { imena cenikov }
    property ImeCenika[Indeks:Integer]:string read GetImeCenika;
    property SteviloCenikov : Integer read GetSteviloCenikov;
end;

var
  dmImena: TdmImena;

implementation

uses
  Global_params, AppGlob;

{$R *.DFM}

{ TImena }

constructor TImena.Create;
begin
  FSeznam := TStringList.Create;
end;

destructor TImena.Destroy;
begin
  FSeznam.Free;
end;

function TImena.GetIme(Indeks:Integer):string;
begin
  if (Indeks<0) or (Indeks>(FSeznam.Count-1)) then
    Result := ''
  else
    Result := FSeznam[Indeks];
end;

function TImena.GetSteviloImen:Integer;
begin
  Result := FSeznam.Count;
end;

procedure TImena.Dodaj(const Komponenta:string);
begin
  FSeznam.Add(Komponenta);
end;

constructor TImenaTextFile.Create(const ImeDat,Defolt:string);
var
  OK : boolean;
begin
  inherited Create;
  OK := false;
  try
    if FileExists(ImeDat) then begin
      FSeznam.LoadFromFile(ImeDat);
      OK := true;
    end;
  except
  end;

  if not OK then begin
    if Defolt='XXX' then begin
      Dodaj('INDIVIDUALNI');
      Dodaj('SKUPINSKI');
      Dodaj('Pogodbeni');
    end
    else if Defolt='ZZZ' then begin
      if Prevedi_prm then begin
        Dodaj('Z Doruèak');
        Dodaj('K Ruèak');
        Dodaj('V Veèera');
      end
      else begin
        Dodaj('Zajtrk');
        Dodaj('Kosilo');
        Dodaj('Veèerja');
      end;
    end
    else
      Dodaj(Defolt);
  end;
end;

constructor TImenaDB.Create(Tabela:TFDQuery;const ImeKljuca,ImePolja,Defolt:string);
var
  StaroImeKljuca : string;
  BilaAktivna : Boolean;
begin
  inherited Create;
  BilaAktivna := Tabela.Active;
  if not BilaAktivna then
    Tabela.Open;
 { else
    StaroImeKljuca := Tabela.IndexFieldNames;
  Tabela.IndexFieldNames := ImeKljuca;}
  Tabela.First;
  if Tabela.EOF then
    Dodaj(Defolt)
  else
    while not Tabela.EOF do
      begin
        if (Recepc_Zdrav_prm='X') OR
           ((Recepc_Zdrav_prm='R') AND (Tabela[ImeKljuca] >= 1) AND (Tabela[ImeKljuca] <= 6)) OR
           ((Recepc_Zdrav_prm='RZ') AND ((Tabela[ImeKljuca] >= 1) AND (Tabela[ImeKljuca] <= 7)) OR ((Tabela[ImeKljuca] >= 11) AND (Tabela[ImeKljuca] <= 12))) OR
           ((Recepc_Zdrav_prm='Z2') AND ((Tabela[ImeKljuca] >= 6) AND (Tabela[ImeKljuca] <= 7))) OR
           ((Recepc_Zdrav_prm='W2') AND ((Tabela[ImeKljuca] >= 11) AND (Tabela[ImeKljuca] <= 12))) OR
           ((Recepc_Zdrav_prm='ZW') AND ((Tabela[ImeKljuca] >= 6) AND (Tabela[ImeKljuca] <= 7)) OR ((Tabela[ImeKljuca] >= 11) AND (Tabela[ImeKljuca] <= 12))) OR
           ((Recepc_Zdrav_prm='Z') AND ((Tabela[ImeKljuca] = 7) OR (Tabela[ImeKljuca] = 12))) then
          Dodaj(Tabela[ImePolja])
        else if (Recepc_Zdrav_prm='Z') OR (Recepc_Zdrav_prm='Z2') OR (Recepc_Zdrav_prm='W2') OR (Recepc_Zdrav_prm='ZW') then
          Dodaj(' ');
        Tabela.Next;
      end;
  if not BilaAktivna then
    Tabela.Close
  {else
    Tabela.IndexFieldNames := StaroImeKljuca;}
end;

procedure TdmImena.dmImenaCreate(Sender: TObject);
begin
  ImenaVrst    := TImenaDB.Create(tblVrsteStoritev,'VRSTA_STORITVE','NAZIV','Noèitve');
  ImenaObrokov := TImenaTextFile.Create(ExeFilePath+'ImenaObrokov.dat','ZZZ');
  if (Recepc_Zdrav_prm='Z') OR (Recepc_Zdrav_prm='Z2') OR (Recepc_Zdrav_prm='W2') OR (Recepc_Zdrav_prm='ZW') then begin
    Rec_Zdr_prm := 2;
    ImenaCenikov := TImenaTextFile.Create(ExeFilePath+'ImenaCenikovZ.dat','XXX');
  end
  else begin
    Rec_Zdr_prm := 1;
    ImenaCenikov := TImenaTextFile.Create(ExeFilePath+'ImenaCenikov.dat','XXX');
  end;
end;

function TdmImena.GetImeVrste(Indeks:Integer):string;
begin
  Result := ImenaVrst.Imena[Indeks-1];
end;

function TdmImena.GetSteviloVrst:Integer;
begin
  Result := ImenaVrst.SteviloImen;
end;

function TdmImena.GetImeObroka(Indeks:Integer):string;
begin
  Result := ImenaObrokov.Imena[Indeks];
end;

function TdmImena.GetSteviloObrokov:Integer;
begin
  Result := ImenaObrokov.SteviloImen;
end;

function TdmImena.GetImeCenika(Indeks:Integer):string;
begin
  Result := ImenaCenikov.Imena[Indeks];
end;

function TdmImena.GetSteviloCenikov:Integer;
begin
  Result := ImenaCenikov.SteviloImen;
end;

end.
