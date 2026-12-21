unit DataNivo2;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataOsnova, DBClient, Db, Provider, BdeProv, FireDAC.Phys.Intf, 
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.DApt.Intf, FireDAC.Stan.Async, 
  FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmNivo2 = class(TdmOsnova)
    sqlNivo2: TFDQuery;
    ProviderNivo2: TProvider;
    dsNivo2: TDataSource;
    tblNivo2: TClientDataSet;
    tblNivo2NIVO2_ID: TFloatField;
    tblNivo2NAZIV: TStringField;
    tblNivo2NIVO1_ID: TFloatField;
    tblNivo2Nazivnivo1: TStringField;
    procedure tblNivo2ReconcileError(DataSet: TClientDataSet;
      E: EReconcileError; UpdateKind: TFDUpdateRequest;
      var Action: TReconcileAction);
    procedure tblNivo2AfterPost(DataSet: TDataSet);
    procedure tblNivo2AfterDelete(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure GetImenaSortov(Prikaz:Variant;Seznam:TStringList);override;
  end;

var
  dmNivo2: TdmNivo2;

implementation

uses
  DataNivo1, RecError;

{$R *.DFM}

procedure TdmNivo2.GetImenaSortov(Prikaz:Variant;Seznam:TStringList);
{ napolni seznam z imeni sortov in pripadajocih kljucev v obliki:
  'naziv=podatki o sortu' }
begin
  Seznam.Add('Naziv=NAZIV');
  Seznam.Add('Šifra=NIVO2_ID');
end;

procedure TdmNivo2.tblNivo2ReconcileError(DataSet: TClientDataSet;
  E: EReconcileError; UpdateKind: TFDUpdateRequest;
  var Action: TReconcileAction);
begin
  inherited;
  Action := HandleReconcileError(DataSet, UpdateKind, E);
end;

procedure TdmNivo2.tblNivo2AfterPost(DataSet: TDataSet);
begin
  inherited;
  tabela.ApplyUpdates;
end;

procedure TdmNivo2.tblNivo2AfterDelete(DataSet: TDataSet);
begin
  inherited;
  tabela.ApplyUpdates;
end;

initialization
  RegisterClass(TdmNivo2);

end.
