unit htunidac;

interface

uses Classes, SysUtils, DB, htsql, Uni;

type
  THtUniDacAdapter = class(THtSQLAdapter)
  public
    FDB: TUniConnection;
    constructor Create(AConnection: TUniConnection); reintroduce;
    function CreateDataset(const SQL: string; const Params: array of variant; D: TDataset=nil): TDataset; override;
    procedure DestroyDataset(D: TDataset); override;
  end;

implementation

{ THtFireDacAdapter }

constructor THtUniDacAdapter.Create(AConnection: TUniConnection);
begin
  FDB := AConnection;
  inherited Create;
end;

function THtUniDacAdapter.CreateDataset(const SQL: string;
  const Params: array of variant; D: TDataset): TDataset;
var Q: TUniQuery; i: integer;
begin
 if D = nil then
 begin
   Q := TUniQuery.Create(nil);
   Q.Unidirectional := true;
   Q.FetchRows := 1000;
   Q.Connection := FDB;
 end else
  Q := TUniQuery(D);
 Q.Close;
 if trim(Q.SQL.Text) <> trim(SQL) then
   Q.SQL.Text:=SQL;
 Q.Prepare;
 if length(Params) > 0 then
 begin
   for i := 0 to Q.ParamCount - 1 do
     Q.Params[i].DataType := ftString;
   if not Q.Prepared then
     Q.Prepare;
   for i := 0 to Q.ParamCount - 1 do
     Q.Params[i].Value := Params[i];
   Q.Open;
 end else
   Q.Open;
 Result := Q;
end;

procedure THtUniDacAdapter.DestroyDataset(D: TDataset);
begin
  inherited;
  D.Free;
end;



end.
