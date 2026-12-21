unit RecpGlob;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, DB, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmRecpGlob = class(TDataModule)
    tblStrMesta: TFDTable;
    tblStrMestaSTR_MESTO_ID: TFloatField;
    tblStrMestaNAZIV: TStringField;
    tblStrMestaTIP_STR_MESTO: TFloatField;
    tblStrMestaOCE_STR_MESTO_ID: TFloatField;
    procedure dmRecpGlobCreate(Sender: TObject);
  private
    { Private declarations }
    procedure Inicializacija;
  public
    { Public declarations }
    procedure CommitAfterPost(DataSet: TDataSet);
  end;

var
  dmRecpGlob: TdmRecpGlob;
  SeznamObratov : TStringList;
  TekociObratIzINI,
  TekociObrat,OceObrat,Destinacija_prm, FirmaObrat : Integer;
  KontrolaOce_prm, KontrolaPogOce_prm,KontrolaFirma_prm : boolean;
  {ZacetniObrok_prm : string;}
  JeProdaja, JeIzPlahte : boolean;
  StopKronologija : boolean;

function NazivObrata(Obrat:Integer):string;
function PozicijaObrata(Obrat:Integer):Integer;
function SifraObrataIzPozicije(Pozicija:Integer):Integer;
function JePosebnaPogodba(Status : string):Boolean;

implementation
{$R *.DFM}
uses
  IniFiles, AppGlob, DataSQL, Global_params;


procedure TdmRecpGlob.Inicializacija;
var
  IniFile:TIniFile;
  TipSTRM : Integer;
  Stavek : string;
  Params : array[0..0] of Variant;
begin
  StopKronologija := false;

  TekociObrat := 1;
  OceObrat := 1;
  TipSTRM := 14;
  KontrolaOce_prm := false;
  KontrolaPogOce_prm := false;
  Destinacija_prm := -1;
  {ZacetniObrok_prm     := 'K';}
  MsSql := false;
  Recepcija_prm        := '';

  if IniFileName<>'' then
    begin
      IniFile := TIniFile.Create(IniFileName);
      try
        TekociObrat := IniFile.ReadInteger('PARAMETRI','TekociObrat',1);
        TekociObratIzINI := TekociObrat;
        OceObrat := IniFile.ReadInteger('PARAMETRI','OceObrat',1);
        FirmaObrat := IniFile.ReadInteger('PARAMETRI','FirmaObrat',0);
        TipSTRM := IniFile.ReadInteger('PARAMETRI','TipSTRM',14);

        KontrolaOce_prm    := IniFile.ReadString('PARAMETRI','KontrolaOce','0') = '1';
        KontrolaPogOce_prm := IniFile.ReadString('PARAMETRI','KontrolaOce pogodbe','0') = '1';
        Destinacija_prm    := IniFile.ReadInteger('PARAMETRI','Destinacija',-1);
        KontrolaFirma_prm  := IniFile.ReadString('PARAMETRI','KontrolaFirma','0') = '1';
        {ZacetniObrok_prm := IniFile.ReadString('PARAMETRI','ZACETNI OBROK','K');}
        MsSql := IniFile.ReadString('PARAMETRI','MSSQL','0') = '1';
        Recepcija_prm := IniFile.ReadString('PARAMETRI','RECEPCIJA','XX');
      finally
        IniFile.Free;
      end;
    end;

  SeznamObratov := TStringList.Create;
  SeznamObratov.Clear;

  Stavek := 'select SM.STR_MESTO_ID, SM.NAZIV '+
             ' from STR_MESTO SM, STR_MESTO T_SM '+
            ' where T_SM.STR_MESTO_ID = :Obrat ';

  if TipSTRM <> 0 then
    Stavek := Stavek + ' and T_SM.TIP_STR_MESTO = SM.TIP_STR_MESTO ';

  if KontrolaOce_prm then
    Stavek := Stavek + ' and T_SM.OCE_STR_MESTO_ID = SM.OCE_STR_MESTO_ID ';

  if KontrolaFirma_prm then
    Stavek := Stavek + ' and T_SM.FIRMA = SM.FIRMA ';

  Stavek := Stavek + ' order by SM.STR_MESTO_ID';

  Params[0] := TekociObrat;
  dmSQL.QueryPrm( Stavek, 'dbRecepc', Params);

  while not dmSQL.SQL.EOF do
    begin
      SeznamObratov.AddObject(dmSQL.SQL.FieldByName('NAZIV').AsString,
                              Pointer(dmSQL.SQL.FieldByName('STR_MESTO_ID').AsInteger));
      dmSQL.SQL.Next;
    end;
end;

procedure TdmRecpGlob.dmRecpGlobCreate(Sender: TObject);
begin
  Inicializacija;
end;

procedure TdmRecpGlob.CommitAfterPost(DataSet: TDataSet);
begin
try
  if (not MsSql) AND CommitAfter_prm then
    with DataSet as TFDTable do
      begin
        if Database.Intransaction then Database.Commit;
        Database.StartTransaction;
        try
          Database.Commit
        except
          Database.RollBack
        end;
      end;
except
end;
end;

function NazivObrata(Obrat:Integer):string;
var
  I : integer;
begin
  Result := '';
  for I:=0 to SeznamObratov.Count-1 do
    if Integer(SeznamObratov.Objects[I])=Obrat then
      begin
        Result := SeznamObratov[I];
        Exit;
      end;
end;

function PozicijaObrata(Obrat:Integer):Integer;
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

function SifraObrataIzPozicije(Pozicija:Integer):Integer;
begin
  if (Pozicija<0) or (Pozicija>=SeznamObratov.Count) then
    Pozicija := 0;
  if SeznamObratov.Count=0 then
    Result := 0
  else
    Result := Integer(SeznamObratov.Objects[Pozicija]);
end;

function JePosebnaPogodba(Status : string):Boolean;
begin
  Result := (Status = 'K') OR (Status = 'A');
end;

end.
