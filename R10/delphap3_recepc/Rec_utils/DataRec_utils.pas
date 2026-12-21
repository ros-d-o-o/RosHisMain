unit DataRec_utils;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, Db, 
  Wwtable, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmRec_utils = class(TDataModule)
    sqlSint_placila: TFDQuery;
    dsSint_placila: TDataSource;
    sqlSint_placilaOBRAT_ID: TFloatField;
    sqlSint_placilaDATUM: TDateTimeField;
    sqlSint_placilaTIP_PLACILO_ID: TFloatField;
    sqlSint_placilaZNESEK: TFloatField;
    sqlSint_placilaNETO_ZNESEK: TFloatField;
    sqlSint_placilaNazivPlacila: TStringField;
    wtblTip_placil: TwwTable;
    tblObracun: TFDTable;
    tblObracunOBRAT_ID: TFloatField;
    tblObracunDATUM_URA_DO: TDateTimeField;
    tblObracunDATUM_URA_OD: TDateTimeField;
    tblObracunDATUM: TDateTimeField;
    tblObracunZACETNI_SALDO: TFloatField;
    tblObracunKONCNI_SALDO: TFloatField;
    tblObracunOSEBA_ID: TFloatField;
    sqlSint_statist: TFDQuery;
    sqlSint_statistOBRAT_ID: TFloatField;
    sqlSint_statistKATEGORIJA_ID: TFloatField;
    sqlSint_statistDATUM: TDateTimeField;
    sqlSint_statistDRZAVA_ID: TFloatField;
    sqlSint_statistTIP_GOST_ID: TFloatField;
    sqlSint_statistSTEV_PRIJAV: TFloatField;
    sqlSint_statistSTEV_NOCITEV: TFloatField;
    sqlSint_statistPROGRAM_ID: TFloatField;
    sqlSint_statistTIP_PROSTOR_ID: TFloatField;
    sqlSint_statistBIVANJE_ID: TFloatField;
    sqlSint_statistDrzava: TStringField;
    sqlSint_statistTipGosta: TStringField;
    sqlSint_statistTipProstora: TStringField;
    sqlSint_statistBivanje: TStringField;
    dsSint_statist: TDataSource;
    sqlSint_statistTipPrograma: TStringField;
    procedure dmRec_utilsCreate(Sender: TObject);
    procedure sqlSint_placilaCalcFields(DataSet: TDataSet);
    procedure sqlSint_placilaNewRecord(DataSet: TDataSet);
    procedure sqlSint_statistCalcFields(DataSet: TDataSet);
  private
    { Private declarations }
    FTekociObrat : Integer;
  public
    { Public declarations }
    DatumOd,DatumDo : TDateTime;
    SeznamObratov : TStringList;

    property TekociObrat:Integer read FTekociObrat write FTekociObrat;
    procedure KreirajSeznamObratov;
    function PozicijaObrata(Obrat:Integer):Integer;
    function SifraObrataIzPozicije(Pozicija:Integer):Integer;
  end;

var
  dmRec_utils: TdmRec_utils;

  function NazivObrata(Sifra : LongInt) : string;

implementation

uses
  IniFiles, AppGlob, DataSQL;

{$R *.DFM}

procedure TdmRec_utils.KreirajSeznamObratov;
var
  TipSTRM,OceObrat : Integer;
begin
  TekociObrat := 1;
  OceObrat := 0;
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
  if OceObrat=0 then
    dmSQL.Query('select STR_MESTO_ID,NAZIV from STR_MESTO ' +
                 'where TIP_STR_MESTO='+IntToStr(TipSTRM), 'dbRecepc')
  else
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

function TdmRec_utils.PozicijaObrata(Obrat:Integer):Integer;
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

function TdmRec_utils.SifraObrataIzPozicije(Pozicija:Integer):Integer;
begin
  if (Pozicija<0) or (Pozicija>=SeznamObratov.Count) then
    Pozicija := 0;
  if SeznamObratov.Count=0 then
    Result := 0
  else
    Result := Integer(SeznamObratov.Objects[Pozicija]);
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

procedure TdmRec_utils.dmRec_utilsCreate(Sender: TObject);
begin
  wtblTip_placil.Open;
  tblObracun.Open;
  sqlSint_placila.Prepare;

  KreirajSeznamObratov;
end;

function NazivPlacila(Placilo_id : Integer) : string;
begin
  Result := '';
  try
    dmSQL.Query('select TIP_PLACILO from PLACILO where TIP_PLACILO_ID='+
                 IntToStr(Placilo_id), 'dbRecepc');
    if not dmSQL.Prazno then
      Result := dmSQL.SQL.FieldByName('TIP_PLACILO').AsString;
  except
  end;
end;

function OznakaDrzave(DrzavaId : LongInt) : string;
begin
  Result := '';
  try
    dmSQL.Query('select OZNAKA,NAZIV from DRZAVA where DRZAVA_ID='+IntToStr(DrzavaId), 'dbRecepc');
    if not dmSQL.Prazno then
      Result := dmSQL.SQL.FieldByName('OZNAKA').AsString;
  except
  end;
end;

function NazivTipaGosta(Sifra : LongInt) : string;
begin
  Result := '';
  try
    dmSQL.Query('select NAZIV from TIP_GOST where TIP_GOST_ID='+IntToStr(Sifra), 'dbRecepc');
    if not dmSQL.Prazno then
      Result := dmSQL.SQL.FieldByName('NAZIV').AsString;
  except
  end;
end;

function NazivTipaPrograma(Sifra : LongInt) : string;
begin
  Result := '';
  try
    dmSQL.Query('select NAZIV from TIP_PROGRAM where TIP_PROGRAM_ID='+IntToStr(Sifra), 'dbRecepc');
    if not dmSQL.Prazno then
      Result := dmSQL.SQL.FieldByName('NAZIV').AsString;
  except
  end;
end;

function NazivTipaProstora(Sifra : LongInt) : string;
begin
  Result := '';
  try
    dmSQL.Query('select NAZIV from TIP_PROSTOR where TIP_PROSTOR_ID='+IntToStr(Sifra), 'dbRecepc');
    if not dmSQL.Prazno then
      Result := dmSQL.SQL.FieldByName('NAZIV').AsString;
  except
  end;
end;

function NazivStoritve(Vrsta,Sifra : LongInt) : String;
begin
  Result := '';
  dmSQL.Query('select NAZIV from STORITEV ' +
              ' where VRSTA_STORITVE = '+IntToStr(Vrsta) +
                ' and STORITEV_ID = '+IntToStr(Sifra), 'dbRecepc');
  if (not dmSQL.Prazno) then
    Result := dmSQL.SQL.FieldByName('NAZIV').AsString;
end;

procedure TdmRec_utils.sqlSint_placilaCalcFields(DataSet: TDataSet);
begin
  sqlSint_placila['NazivPlacila'] := NazivPlacila(sqlSint_placilaTIP_PLACILO_ID.AsInteger);
end;

procedure TdmRec_utils.sqlSint_placilaNewRecord(DataSet: TDataSet);
begin
  sqlSint_placila['OBRAT_ID'] := TekociObrat;
  sqlSint_placila['DATUM'] := DatumOd;
  sqlSint_placila['TIP_PLACILO_ID'] := 1;
  sqlSint_placila['ZNESEK'] := 0;
  sqlSint_placila['NETO_ZNESEK'] := 0;
end;

procedure TdmRec_utils.sqlSint_statistCalcFields(DataSet: TDataSet);
begin
  sqlSint_statist['Drzava'] := OznakaDrzave(sqlSint_statistDRZAVA_ID.AsInteger);
  sqlSint_statist['TipGosta'] := NazivTipaGosta(sqlSint_statistTIP_GOST_ID.AsInteger);
  sqlSint_statist['TipPrograma'] := NazivTipaPrograma(sqlSint_statistPROGRAM_ID.AsInteger);
  sqlSint_statist['TipProstora'] := NazivTipaProstora(sqlSint_statistTIP_PROSTOR_ID.AsInteger);
  sqlSint_statist['Bivanje'] := NazivStoritve(3,sqlSint_statistBIVANJE_ID.AsInteger);
end;

end.
