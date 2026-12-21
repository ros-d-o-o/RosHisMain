unit RecpGlob;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, DB, 
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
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
  TekociObrat,OceObrat: Integer;
  KontrolaOce_prm, KontrolaPogOce_prm : boolean;
  {ZacetniObrok_prm : string;}
  JeProdaja : boolean;

function NazivObrata(Obrat:Integer):string;
function PozicijaObrata(Obrat:Integer):Integer;
function SifraObrataIzPozicije(Pozicija:Integer):Integer;

implementation
{$R *.DFM}
uses
  IniFiles, AppGlob, DataSQL, Global_params;


procedure TdmRecpGlob.Inicializacija;
var
  IniFile:TIniFile;
  TipSTRM : Integer;
begin
  TekociObrat := 1;
  OceObrat := 1;
  TipSTRM := 14;
  KontrolaOce_prm := false;
  KontrolaPogOce_prm := false;
  {ZacetniObrok_prm     := 'K';}
  MsSql := false;
  Recepcija_prm        := '';

  if IniFileName<>'' then
    begin
      IniFile := TIniFile.Create(IniFileName);
      try
        TekociObrat := IniFile.ReadInteger('PARAMETRI','TekociObrat',1);
        OceObrat := IniFile.ReadInteger('PARAMETRI','OceObrat',1);
        TipSTRM := IniFile.ReadInteger('PARAMETRI','TipSTRM',14);
        KontrolaOce_prm := IniFile.ReadString('PARAMETRI','KontrolaOce','0') = '1';
        KontrolaPogOce_prm := IniFile.ReadString('PARAMETRI','KontrolaOce pogodbe','0') = '1';
        {ZacetniObrok_prm := IniFile.ReadString('PARAMETRI','ZACETNI OBROK','K');}
        MsSql := IniFile.ReadString('PARAMETRI','MSSQL','0') = '1';
        Recepcija_prm := IniFile.ReadString('PARAMETRI','RECEPCIJA','XX');
      finally
        IniFile.Free;
      end;
    end;

  SeznamObratov := TStringList.Create;
  SeznamObratov.Clear;
  if KontrolaOce_prm then
    dmSQL.Query('select STR_MESTO_ID,NAZIV from STR_MESTO ' +
                 'where TIP_STR_MESTO='+IntToStr(TipSTRM) +
                  ' and OCE_STR_MESTO_ID='+IntToStr(OceObrat) +
                  ' order by STR_MESTO_ID', 'dbRecepc')
  else
    dmSQL.Query('select STR_MESTO_ID,NAZIV from STR_MESTO ' +
                 'where TIP_STR_MESTO='+IntToStr(TipSTRM) +
                 ' order by STR_MESTO_ID', 'dbRecepc');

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

end.
