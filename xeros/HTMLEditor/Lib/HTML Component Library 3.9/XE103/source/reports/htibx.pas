unit htibx;

interface

uses Classes, DB, IBCustomDataSet, IBDatabase, htsql;

type
  THtIBXAdapter = class(THtSQLAdapter)
  public
    FDB: TIBDatabase;
    constructor Create(AConnection: TIBDatabase);
    function CreateDataset(const SQL: string; const Params: array of variant; D: TDataset=nil): TDataset; override;
    procedure DestroyDataset(D: TDataset); override;
  end;


implementation

{ THtIBXAdapter }

constructor THtIBXAdapter.Create(AConnection: TIBDatabase);
begin
  FDB := AConnection;
  inherited Create;
end;

function THtIBXAdapter.CreateDataset(const SQL: string;
  const Params: array of variant; D: TDataset): TDataset;
var Q: TIBDataSet; i: integer;
begin
  if D = nil then
  begin
    Q := TIBDataSet.Create(nil);
    Q.Database := FDB;
  end else
    Q := TIBDataSet(D);
  Q.Close;
  Q.SelectSQL.Text := SQL;
  if length(Params) > 0 then
  begin
    Q.Prepare;
    for i := 0 to Q.Params.Count - 1 do
      Q.Params[i].Value := Params[i];
    Q.Open;
  end else
    Q.Open;
  Result := Q;
end;

procedure THtIBXAdapter.DestroyDataset(D: TDataset);
begin
  inherited;
  D.Free;
end;

end.
