unit DataCenikGl;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataOsnova, DBClient, wwclient, Db, Wwdatsrc, Provider, BdeProv, 
  FireDAC.Phys.Intf, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.DApt.Intf, FireDAC.Stan.Async, 
  FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmCenikGl = class(TdmOsnova)
    sqlCenikGl: TFDQuery;
    ProviderCenikGl: TProvider;
    dsCenikGl: TwwDataSource;
    tblCenikGl: TwwClientDataSet;
    tblCenikGlCENIK_ID: TFloatField;
    tblCenikGlSTROSKOVNO_ID: TFloatField;
    tblCenikGlDATUM: TDateTimeField;
    tblCenikGlNAZIV: TStringField;
    tblCenikGlOPISCENIKA: TStringField;
    tblCenikGlNazivstrm: TStringField;
    procedure sqlCenikGlBeforeOpen(DataSet: TDataSet);
    procedure tblCenikGlReconcileError(DataSet: TClientDataSet;
      E: EReconcileError; UpdateKind: TFDUpdateRequest;
      var Action: TReconcileAction);
    procedure tblCenikGlAfterPost(DataSet: TDataSet);
    procedure tblCenikGlAfterDelete(DataSet: TDataSet);
    procedure tblCenikGlNewRecord(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure GetImenaSortov(Prikaz:Variant;Seznam:TStringList);    
  end;

var
  dmCenikGl: TdmCenikGl;

implementation

uses
  DataStrm, RecError, DataSQL, Globals;

{$R *.DFM}

procedure TdmCenikGl.GetImenaSortov(Prikaz:Variant;Seznam:TStringList);
{ napolni seznam z imeni sortov in pripadajocih kljucev v obliki:
  'naziv=podatki o sortu' }
begin
  Seznam.Add('Šifra=CENIK_ID');
  Seznam.Add('Strm=STROSKOVNO_ID');
  Seznam.Add('Naziv=NAZIV');
end;

procedure TdmCenikGl.sqlCenikGlBeforeOpen(DataSet: TDataSet);
begin
  inherited;
  sqlCenikGl.ParamByName('STRM').AsInteger:=GostCenikStrm;
end;

procedure TdmCenikGl.tblCenikGlReconcileError(DataSet: TClientDataSet;
  E: EReconcileError; UpdateKind: TFDUpdateRequest;
  var Action: TReconcileAction);
begin
  inherited;
  Action := HandleReconcileError(DataSet, UpdateKind, E);
end;

procedure TdmCenikGl.tblCenikGlAfterPost(DataSet: TDataSet);
begin
  inherited;
  (Dataset as TClientDataSet).ApplyUpdates(0);
end;

procedure TdmCenikGl.tblCenikGlAfterDelete(DataSet: TDataSet);
begin
  inherited;
  (Dataset as TClientDataSet).ApplyUpdates(0);
end;

procedure TdmCenikGl.tblCenikGlNewRecord(DataSet: TDataSet);
var
    Zadnji :Integer;
begin
  inherited;
  dmSql.Query('SELECT MAX(CENIK_ID) AS ZADNJI FROM CENIKGL','GASTRO');
  if not dmSQL.Prazno then
     Zadnji:=dmSQL.SQL.FieldByName('ZADNJI').AsInteger;
  Zadnji:=Zadnji+1;
  tblCenikGlCENIK_ID.AsInteger:=Zadnji;
  tblCenikGlSTROSKOVNO_ID.AsInteger:=GostCenikStrm;
  tblCenikGlDATUM.AsDateTime:=Date;
end;

initialization
  RegisterClass(TdmCenikGl);

end.
