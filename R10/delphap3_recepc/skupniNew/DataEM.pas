unit DataEM;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataOsnova, DBClient, Db, Provider, BdeProv, FireDAC.Phys.Intf, 
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.DApt.Intf, FireDAC.Stan.Async, 
  FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmEM = class(TdmOsnova)
    sqlEM: TFDQuery;
    ProviderEM: TProvider;
    dsEM: TDataSource;
    tblEM: TClientDataSet;
    tblEMEMERE_ID: TFloatField;
    tblEMENOTA_NAZIV: TStringField;
    tblEMNAZIV: TStringField;
    procedure tblEMReconcileError(DataSet: TClientDataSet;
      E: EReconcileError; UpdateKind: TFDUpdateRequest;
      var Action: TReconcileAction);
    procedure tblEMAfterPost(DataSet: TDataSet);
    procedure tblEMAfterDelete(DataSet: TDataSet);
    procedure tblEMNewRecord(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure GetImenaSortov(Prikaz:Variant;Seznam:TStringList);override;

  end;

var
  dmEM: TdmEM;

implementation

uses
  RecError, DataSQL;

{$R *.DFM}

procedure TdmEM.GetImenaSortov(Prikaz:Variant;Seznam:TStringList);
{ napolni seznam z imeni sortov in pripadajocih kljucev v obliki:
  'naziv=podatki o sortu' }
begin
  Seznam.Add('Naziv=NAZIV');
  Seznam.Add('Šifra=EMERE_ID');
end;

procedure TdmEM.tblEMReconcileError(DataSet: TClientDataSet;
  E: EReconcileError; UpdateKind: TFDUpdateRequest;
  var Action: TReconcileAction);
begin
  inherited;
  Action := HandleReconcileError(DataSet, UpdateKind, E);
end;

procedure TdmEM.tblEMAfterPost(DataSet: TDataSet);
begin
  inherited;
  tabela.ApplyUpdates;
end;

procedure TdmEM.tblEMAfterDelete(DataSet: TDataSet);
begin
  inherited;
  tabela.ApplyUpdates;
end;

procedure TdmEM.tblEMNewRecord(DataSet: TDataSet);
begin
  inherited;
  dmSQL.Query('SELECT MAX(EMERE_ID) FROM EMEREDAT','gastro');
  if not dmSQL.Prazno then
     tblEMEMERE_ID.AsInteger:=dmSQL.SQL.FieldByName('MAX(EMERE_ID)').AsInteger+1;

end;

initialization
  RegisterClass(TdmEM);
end.
