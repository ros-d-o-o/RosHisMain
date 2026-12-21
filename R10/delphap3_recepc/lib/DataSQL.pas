unit DataSQL;
{ splosni SQL objekt }
interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, Db, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmSQL = class(TDataModule)
    SQL: TFDQuery;
  private
    { Private declarations }
  public
    { Public declarations }
    procedure Exec(const SQLStavek,DBName:string);
    { Query brez rezultata }
    procedure ExecPrm(const SQLStavek,DBName:string;const Parametri: array of Variant);
    { Query brez rezultata }
    procedure Query(const SQLStavek,DBName:string);
    { Query z rezultatom }
    procedure QueryPrm(const SQLStavek,DBName:string;const Parametri: array of Variant);
    { Query z rezultatom }
    procedure QueryLive(const SQLStavek,DBName:string);
    { Query z rezultatom in moznostjo spreminjanja }
    function Prazno:Boolean;
    { Vrne true, ce je rezultat querya prazen }
    function Lookup(const SQLStavek,DBName:string):Variant;
    { Vrne vrednosti polj iz prve vrstice SQL stavka }
  end;

var
  dmSQL: TdmSQL;

implementation

{$R *.DFM}

procedure TdmSQL.Exec(const SQLStavek,DBName:string);
{ Query brez rezultata }
begin
  SQL.SQL.Text := SQLStavek;  { zapre in uprepare }
  SQL.ConnectionName := DBName;
  SQL.UpdateOptions.RequestLive := False;
  SQL.ExecSQL;
end;

procedure TdmSQL.ExecPrm(const SQLStavek,DBName:string;const Parametri: array of Variant);
var
  I : Integer;
begin
  SQL.SQL.Text := SQLStavek; { zapre in uprepare }
  SQL.ConnectionName := DBName;
  SQL.UpdateOptions.RequestLive := False;
  for I:=0 to High(Parametri) do
    SQL.Params[I].Value := Parametri[I];
  SQL.ExecSQL;
end;


procedure TdmSQL.Query(const SQLStavek,DBName:string);
{ Query z rezultatom }
begin
  SQL.SQL.Text := SQLStavek;  { zapre in uprepare }
  SQL.ConnectionName := DBName;
  SQL.UpdateOptions.RequestLive := False;
  SQL.Open;
end;

procedure TdmSQL.QueryPrm(const SQLStavek,DBName:string;const Parametri: array of Variant);
{ Query z rezultatom }
var
  I : Integer;
begin
  SQL.SQL.Text := SQLStavek;  { zapre in uprepare }
  SQL.ConnectionName := DBName;
  SQL.UpdateOptions.RequestLive := False;
  for I:=0 to High(Parametri) do
    SQL.Params[I].Value := Parametri[I];
  SQL.Open;
end;

procedure TdmSQL.QueryLive(const SQLStavek,DBName:string);
{ Query z rezultatom }
begin
  SQL.SQL.Text := SQLStavek;  { zapre in uprepare }
  SQL.ConnectionName := DBName;
  SQL.UpdateOptions.RequestLive := True;
  SQL.Open;
end;

function TdmSQL.Prazno:Boolean;
{ Vrne true, ce je rezultat querya prazen }
begin
  Result := SQL.EOF and SQL.BOF;
end;

function TdmSQL.Lookup(const SQLStavek,DBName:string):Variant;
{ Vrne vrednosti polj iz prve vrstice SQL stavka }
var
  I,C : Integer;

function GetValue(Indeks:Integer):Variant;
begin
  with SQL.Fields[Indeks] do
    begin
      Result := Value;
      if VarIsNull(Result) then
        if DataType = ftString then
          Result := ''
        else
          Result := 0;
    end;
end;

begin
  Query(SQLStavek,DBName);
  C := SQL.FieldCount;
  if C=1 then
    Result := GetValue(0)
  else
    begin
      Result := VarArrayCreate([0, C-1], varVariant);
      for I:=0 to C-1 do
        Result[I] := GetValue(I);
    end;
end;

end.


