unit DataStoritveOsnova;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, DB, 
  Variants, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

const
  VSE_VRSTE = 13;  { posebna oznaka za vse vrste storitev }

type
  TMnozicaVrstStoritev = set of 0..VSE_VRSTE;

type
  TdmStoritveOsnova = class(TDataModule)
    tblStoritve: TFDTable;
    tblStoritveNazivvrste: TStringField;
    tblStoritveVRSTA_STORITVE: TFloatField;
    tblStoritveSTORITEV_ID: TFloatField;
    tblStoritveNAZIV: TStringField;
    tblStoritveTIP_OBROK: TStringField;
    tblStoritveZZZS_ID: TFloatField;
    tblStoritveCAS_NORM: TFloatField;
    tblStoritveVEZNASIFRA_ID: TStringField;
    tblStoritveKONTO_ID: TFloatField;
    tblStoritveSTS_AKT: TStringField;
    tblStoritveMAX_POPUST: TFloatField;
    tblStoritvePLANSKA_CENA: TFloatField;
    tblStoritveMINIMALNACENA: TFloatField;
    tblStoritveTARIFA_ID: TFloatField;
    tblStoritveKRITERIJ_ID_1: TFloatField;
    tblStoritveKRITERIJ_ID_2: TFloatField;
    tblStoritveKRITERIJ_ID_3: TFloatField;
    tblStoritveKRITERIJ_ID_4: TFloatField;
    tblStoritvePOPUST_VRSTA: TStringField;
    tblStoritveNI_POPUST: TFloatField;
    tblStoritveNI_PROVIZIJA: TFloatField;
    tblStoritveOBLIKA_PAKETA: TFloatField;
    tblStoritveM_ACCESS: TFloatField;
    tblStoritveODBITEK_DAN: TFloatField;
    tblStoritveCENA_NA_SOBO: TFloatField;
    tblStoritveSTR_MESTO_ID: TFloatField;
    tblStoritveCENA_SU: TFloatField;
    tblStoritveM_HOTEL_OK: TFloatField;
    tblStoritveM_ACCESS_OK: TFloatField;
    tblStoritveM_ACCESS_VELJA_DO: TDateTimeField;
    tblStoritveNEAKTIVNO: TStringField;
    tblStoritveMKT_TIP_STORITVE_ID: TFloatField;
    procedure dmStoritveOsnovaCreate(Sender: TObject);
    procedure tblStoritveCalcFields(DataSet: TDataSet);
    procedure tblStoritveNewRecord(DataSet: TDataSet);
  private
    { Private declarations }
  published
  public
    { priprava zapisa }
    procedure PripraviZapisStoritve(VrstaOperacije:Integer);virtual;
    { 0 - novi, 1 - spreminjanje }

    { generiranje nove sifre storitve za doloceno vrsto storitve }
    function NovaSifraStoritve(Vrsta:Integer):Integer;

    { kontrola obstoja storitve }
    function SifraStoritveObstaja(Vrsta,Sifra:Integer):Boolean;

    function PreveriSifro:Integer;
    { 0 - nov zapis, 1 - isti zapis, 2 - podvojena sifra }

    function ImeStoritve(Vrsta,Sifra:Integer):string;
    function TarifaStoritve(Vrsta,Sifra:Integer):Integer;
    function NazivProcentTarifeStoritve(Vrsta,Sifra:Integer):String;
    function ProcentTarifeStoritve(Vrsta,Sifra:Integer):Double;
  end;

var
  dmStoritveOsnova   : TdmStoritveOsnova;

  { funkcije za pretvorbo oznake obroka (Z,K,V) v indeks (0,1,2) in obratno }
  function CrkaTipaObrokaVIndeks(const Tip:string):Integer;
  function IndeksTipaObrokaVCrko(Indeks:Integer):string;

  { funkcije, ki vrnejo status vrste storitve }
  function StoritevJeSestavljena(Vrsta:Integer):Boolean;
  function StoritevJeSestavljenaExt(Vrsta,Sifra:Integer):Boolean;
  function StoritevJeObrok(Vrsta:Integer):Boolean;
  function StoritevJeDajatev(Vrsta:Integer):Boolean;
  function StoritevJeZdrav(Vrsta:Integer):Boolean;
  function StoritevJeDodat(Vrsta:Integer):Boolean;
  function StoritevJeProstor(Vrsta:Integer):Boolean;

implementation

uses
  DataImena, RecpGlob, DataSQL;

{$R *.DFM}

{ funkcije za pretvorbo oznake obroka (Z,K,V) v indeks in obratno }

function CrkaTipaObrokaVIndeks(const Tip:string):Integer;
begin
  if (Tip='') or (Tip[1]='Z') then { zajterk }
    Result := 0
  else if Tip[1]='K' then { kosilo }
    Result := 1
  else  { vecerja }
    Result := 2;
end;

function IndeksTipaObrokaVCrko(Indeks:Integer):string;
begin
  if Indeks=0 then
    Result := 'Z'
  else if Indeks=1 then
    Result := 'K'
  else
    Result := 'V';
end;

function StoritevJeSestavljena(Vrsta:Integer):Boolean;
begin
  Result := Vrsta=3;
end;

function StoritevJeSestavljenaExt(Vrsta,Sifra:Integer):Boolean;
begin
  Result := Vrsta=3;
  if not Result then
    with dmStoritveOsnova do
      Result := SifraStoritveObstaja(Vrsta,Sifra) and (tblStoritveSTS_AKT.AsInteger=1);
end;

function StoritevJeObrok(Vrsta:Integer):Boolean;
begin
  Result := Vrsta=2;
end;

function StoritevJeDajatev(Vrsta:Integer):Boolean;
begin
  Result := Vrsta=4;
end;

function StoritevJeZdrav(Vrsta:Integer):Boolean;
begin
  Result := Vrsta in [6,7,9,11];
end;

function StoritevJeDodat(Vrsta:Integer):Boolean;
begin
  Result := Vrsta=5;
end;

function StoritevJeProstor(Vrsta:Integer):Boolean;
begin
  Result := Vrsta=1;
end;

{ TdmStoritveOsnova }

procedure TdmStoritveOsnova.PripraviZapisStoritve(VrstaOperacije:Integer);
{ 0 - novi, 1 - spreminjanje }
begin
  if VrstaOperacije = 0 then { novi }
    tblStoritve.Append
  else
    tblStoritve.Edit;
end;

function TdmStoritveOsnova.NovaSifraStoritve(Vrsta:Integer):Integer;
begin
  tblStoritve.SetRange([Vrsta],[Vrsta]);
  if tblStoritve.EOF and tblStoritve.BOF then { nic }
    Result := 1
  else
    begin
      tblStoritve.Last;
      Result := tblStoritve['STORITEV_ID']+1;
    end;
  tblStoritve.CancelRange;
end;

function TdmStoritveOsnova.SifraStoritveObstaja(Vrsta,Sifra:Integer):Boolean;
begin
  Result := tblStoritve.Locate('VRSTA_STORITVE;STORITEV_ID',
                                                VarArrayOf([Vrsta,Sifra]),[]);
end;

procedure TdmStoritveOsnova.dmStoritveOsnovaCreate(Sender: TObject);
begin
  tblStoritve.AfterPost := dmRecpGlob.CommitAfterPost; { doda Commit za vsaki post }
  tblStoritve.Open;
end;

procedure TdmStoritveOsnova.tblStoritveCalcFields(DataSet: TDataSet);
begin
  tblStoritve['Naziv vrste'] := dmImena.ImeVrste[tblStoritveVRSTA_STORITVE.AsInteger];
end;

function TdmStoritveOsnova.PreveriSifro:Integer;
{ 0 - nov zapis, 1 - isti zapis, 2 - podvojena sifra }
var
  Vrsta,Sifra : Integer;
begin
  Vrsta := tblStoritve['VRSTA_STORITVE'];
  Sifra := tblStoritve['STORITEV_ID'];
  if dmStoritveOsnova.tblStoritve.Locate('VRSTA_STORITVE;STORITEV_ID',
    VarArrayOf([Vrsta,Sifra]),[]) then
    begin
      if (tblStoritve.State<>dsInsert) (*and
        (dmStoritveOsnova.tblStoritve['STORITEV_AI']=tblStoritve['STORITEV_AI']) *) then
        Result := 1  { isti zapis }
      else
        Result := 2; { podvojen zapis }
    end
  else
    Result := 0;
end;


procedure TdmStoritveOsnova.tblStoritveNewRecord(DataSet: TDataSet);
begin
  { inicializacija osnovnih polj}
  tblStoritveTIP_OBROK.AsString := 'Z'; { po defoltu zajtrk }
  tblStoritveNAZIV.AsString := '';
  tblStoritveZZZS_ID.AsInteger  := 0;
  tblStoritveCAS_NORM.AsInteger := 0;
  tblStoritveVEZNASIFRA_ID.AsInteger := 0;
  tblStoritveKONTO_ID.AsInteger := 0;
  tblStoritveSTS_AKT.AsInteger  := 0;
  tblStoritveMAX_POPUST.AsFloat    := 0;
  tblStoritvePLANSKA_CENA.AsFloat   := 0;
  tblStoritveMINIMALNACENA.AsFloat := 0;
  tblStoritveM_HOTEL_OK.AsInteger  := 1;
  tblStoritveM_ACCESS_OK.AsInteger  := 1;
end;

function TdmStoritveOsnova.ImeStoritve(Vrsta,Sifra:Integer):string;
begin
  if SifraStoritveObstaja(Vrsta,Sifra) then
    Result := tblStoritve['Naziv']
  else
    Result := '?';
end;

function TdmStoritveOsnova.TarifaStoritve(Vrsta,Sifra:Integer):Integer;
begin
  if SifraStoritveObstaja(Vrsta,Sifra) then
    Result := tblStoritveKONTO_ID.AsInteger
  else
    Result := 0;
end;

function TdmStoritveOsnova.NazivProcentTarifeStoritve(Vrsta,Sifra:Integer):String;
begin
  Result := '';
  try
    dmSQL.Query('select TARIFA.NAZIV,TARIFA.DAVEK_PROC ' +
                  'from TARIFA,STORITEV '+
                 'where STORITEV.TARIFA_ID=TARIFA.TARIFA_ID ' +
                  ' and STORITEV.VRSTA_STORITVE='+IntToStr(Vrsta) +
                  ' and STORITEV.STORITEV_ID='+IntToStr(Sifra), 'dbRecepc');
    if not dmSQL.Prazno then
      Result := dmSQL.SQL.FieldByName('NAZIV').AsString + ' ---  ' +
                FormatFloat('###,###,##0.00',dmSQL.SQL.FieldByName('DAVEK_PROC').AsFloat) + ' %';
  except
  end;
end;

function TdmStoritveOsnova.ProcentTarifeStoritve(Vrsta,Sifra:Integer):Double;
begin
  Result := 0;
  try
    dmSQL.Query('select TARIFA.DAVEK_PROC ' +
                  'from TARIFA,STORITEV '+
                 'where STORITEV.TARIFA_ID=TARIFA.TARIFA_ID ' +
                  ' and STORITEV.VRSTA_STORITVE='+IntToStr(Vrsta) +
                  ' and STORITEV.STORITEV_ID='+IntToStr(Sifra), 'dbRecepc');
    if not dmSQL.Prazno then
      Result := dmSQL.SQL.FieldByName('DAVEK_PROC').AsFloat;
  except
  end;
end;

end.
