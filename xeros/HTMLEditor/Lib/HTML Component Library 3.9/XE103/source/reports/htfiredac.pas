unit htfiredac;

interface

uses Classes, SysUtils, Data.DB, FireDac.Comp.Client, FireDac.Stan.Option, FireDac.Stan.Param,
     htsql;

type
  THtFireDacAdapter = class(THtSQLAdapter)
  public
    FDB: TFDConnection;
    constructor Create(AConnection: TFDConnection); reintroduce;
    function CreateDataset(const SQL: string; const Params: array of variant; D: TDataset = nil): TDataset; override;
    procedure DestroyDataset(D: TDataset); override;
  end;


implementation

{ THtFireDacAdapter }

constructor THtFireDacAdapter.Create(AConnection: TFDConnection);
begin
  FDB := AConnection;
  inherited Create;
end;

function THtFireDacAdapter.CreateDataset(const SQL: string;
  const Params: array of variant; D: TDataset): TDataset;
var Q: TFDQuery;
    i: integer;
begin
 if D = nil then
 begin
   Q := TFDQuery.Create(nil);
   Q.FetchOptions.Unidirectional := true;
   Q.FetchOptions.AutoClose := false;
   Q.UpdateOptions.RequestLive := false;
   if FDB.DriverName <> 'MSSQL' then //Causes Invalid cursor position error.
     Q.FetchOptions.CursorKind := ckForwardOnly;
   Q.FetchOptions.RowsetSize := 1000;
   Q.FetchOptions.Cache := [];
   Q.FetchOptions.Items := Q.FetchOptions.Items - [fiMeta];
   Q.Connection := FDB;
 end else
   Q := TFDQuery(D);
 Q.Close;
 if trim(Q.SQL.Text) <> trim(SQL) then
   Q.SQL.Text := SQL;
 Q.Params.Prepare(ftString, TParamType.ptInput);
 if length(Params) > 0 then
 begin
   for i := 0 to Q.ParamCount - 1 do
     Q.Params[i].DataType := ftString;
   if not Q.Prepared then
     Q.Prepare;
   for i := 0 to Q.ParamCount - 1 do
     Q.Params[i].Value := Params[i];
   Q.OpenOrExecute;
 end else
   Q.Open(SQL);
 Result := Q;
end;

procedure THtFireDacAdapter.DestroyDataset(D: TDataset);
begin
  inherited;
  D.Free;
end;



end.
