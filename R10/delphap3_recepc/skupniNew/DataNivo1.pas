unit DataNivo1;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataOsnova, Db, DBClient, Provider, BdeProv, FireDAC.Phys.Intf, 
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.DApt.Intf, FireDAC.Stan.Async, 
  FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmNivo1 = class(TdmOsnova)
    sqlNivo1: TFDQuery;
    ProviderNivo1: TProvider;
    tblNivo1: TClientDataSet;
    dsNivo1: TDataSource;
    tblNivo1NIVO1_ID: TFloatField;
    tblNivo1NAZIV: TStringField;
    procedure tblNivo1ReconcileError(DataSet: TClientDataSet;
      E: EReconcileError; UpdateKind: TFDUpdateRequest;
      var Action: TReconcileAction);
    procedure tblNivo1AfterDelete(DataSet: TDataSet);
    procedure tblNivo1AfterPost(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure GetImenaSortov(Prikaz:Variant;Seznam:TStringList);override;
  end;

var
  dmNivo1: TdmNivo1;

implementation

uses
  RecError;

{$R *.DFM}

procedure TdmNivo1.GetImenaSortov(Prikaz:Variant;Seznam:TStringList);
{ napolni seznam z imeni sortov in pripadajocih kljucev v obliki:
  'naziv=podatki o sortu' }
begin
  Seznam.Add('Naziv=NAZIV');
  Seznam.Add('Šifra=NIVO1_ID');
end;

procedure TdmNivo1.tblNivo1ReconcileError(DataSet: TClientDataSet;
  E: EReconcileError; UpdateKind: TFDUpdateRequest;
  var Action: TReconcileAction);
begin
  inherited;
  Action := HandleReconcileError(DataSet, UpdateKind, E);
end;

procedure TdmNivo1.tblNivo1AfterDelete(DataSet: TDataSet);
begin
  inherited;
  tabela.ApplyUpdates;
end;

procedure TdmNivo1.tblNivo1AfterPost(DataSet: TDataSet);
begin
  inherited;
  tabela.ApplyUpdates;
end;

initialization
  RegisterClass(TdmNivo1);


end.
