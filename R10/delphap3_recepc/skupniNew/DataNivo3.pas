unit DataNivo3;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataOsnova, Provider, BdeProv, Db, DBClient, FireDAC.Phys.Intf, 
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.DApt.Intf, FireDAC.Stan.Async, 
  FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmNivo3 = class(TdmOsnova)
    tblNivo3: TClientDataSet;
    dsNivo3: TDataSource;
    ProviderNivo3: TProvider;
    sqlNivo3: TFDQuery;
    tblNivo3NIVO3_ID: TFloatField;
    tblNivo3NAZIV: TStringField;
    tblNivo3KNJIG_SIFRA: TStringField;
    tblNivo3ENOTA_MERE_ID: TFloatField;
    tblNivo3NazivEM: TStringField;
    procedure tblNivo3ReconcileError(DataSet: TClientDataSet;
      E: EReconcileError; UpdateKind: TFDUpdateRequest;
      var Action: TReconcileAction);
    procedure tblNivo3NewRecord(DataSet: TDataSet);
    procedure tblNivo3AfterPost(DataSet: TDataSet);
    procedure tblNivo3AfterDelete(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure GetImenaSortov(Prikaz:Variant;Seznam:TStringList);override;
  end;

var
  dmNivo3: TdmNivo3;

implementation

uses
  DataEM, RecError, DataSQL;

{$R *.DFM}
procedure TdmNivo3.GetImenaSortov(Prikaz:Variant;Seznam:TStringList);
{ napolni seznam z imeni sortov in pripadajocih kljucev v obliki:
  'naziv=podatki o sortu' }
begin
  Seznam.Add('Naziv=NAZIV');
  Seznam.Add('Šifra=NIVO3_ID');
end;


procedure TdmNivo3.tblNivo3ReconcileError(DataSet: TClientDataSet;
  E: EReconcileError; UpdateKind: TFDUpdateRequest;
  var Action: TReconcileAction);
begin
  inherited;
  Action := HandleReconcileError(DataSet, UpdateKind, E);
end;

procedure TdmNivo3.tblNivo3NewRecord(DataSet: TDataSet);
begin
  inherited;
  dmSQL.Query('SELECT MAX(NIVO3_ID) FROM NIVO3','gastro');
  if not dmSQL.Prazno then
     tblNivo3NIVO3_ID.AsInteger:=dmSQL.SQL.FieldByName('MAX(NIVO3_ID)').AsInteger+1;

end;

procedure TdmNivo3.tblNivo3AfterPost(DataSet: TDataSet);
begin
  inherited;
  tabela.ApplyUpdates;
end;

procedure TdmNivo3.tblNivo3AfterDelete(DataSet: TDataSet);
begin
  inherited;
  tabela.ApplyUpdates;
end;

initialization
  RegisterClass(TdmNivo3);


end.
