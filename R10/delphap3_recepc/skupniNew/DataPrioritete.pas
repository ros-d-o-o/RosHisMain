unit DataPrioritete;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataOsnova, DBClient, wwclient, Db, Wwdatsrc, Provider, BdeProv, 
  FireDAC.Phys.Intf, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.DApt.Intf, FireDAC.Stan.Async, 
  FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmPrioritete = class(TdmOsnova)
    sqlPrioritete: TFDQuery;
    ProviderPrioritete: TProvider;
    dsPrioritete: TwwDataSource;
    tblPrioritete: TwwClientDataSet;
    tblPrioriteteOSEBA_ID: TFloatField;
    tblPrioriteteINFO: TStringField;
    tblPrioriteteNaziv_osebe: TStringField;
    procedure tblPrioriteteReconcileError(DataSet: TClientDataSet;
      E: EReconcileError; UpdateKind: TFDUpdateRequest;
      var Action: TReconcileAction);
    procedure tblPrioriteteAfterPost(DataSet: TDataSet);
    procedure tblPrioriteteAfterDelete(DataSet: TDataSet);
    procedure tblPrioriteteNewRecord(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure GetImenaSortov(Prikaz:Variant;Seznam:TStringList);override;
  end;

var
  dmPrioritete: TdmPrioritete;

implementation

uses
  RecError, DataSQL, dataOsebje;

{$R *.DFM}

procedure TdmPrioritete.GetImenaSortov(Prikaz:Variant;Seznam:TStringList);
{ napolni seznam z imeni sortov in pripadajocih kljucev v obliki:
  'naziv=podatki o sortu' }
begin
  Seznam.Add('Šifra=OSEBA_ID');
end;

procedure TdmPrioritete.tblPrioriteteReconcileError(
  DataSet: TClientDataSet; E: EReconcileError; UpdateKind: TFDUpdateRequest;
  var Action: TReconcileAction);
begin
  inherited;
  Action := HandleReconcileError(DataSet, UpdateKind, E);
end;

procedure TdmPrioritete.tblPrioriteteAfterPost(DataSet: TDataSet);
begin
  inherited;
  (Dataset as TClientDataset).ApplyUpdates(0);
end;

procedure TdmPrioritete.tblPrioriteteAfterDelete(DataSet: TDataSet);
begin
  inherited;
  (Dataset as TClientDataset).ApplyUpdates(0);
end;

procedure TdmPrioritete.tblPrioriteteNewRecord(DataSet: TDataSet);
begin
  inherited;
  dmSQL.Query(' SELECT MIN(OSEBA_ID) AS ID FROM RCP0.OSEBJE '+
              ' WHERE OSEBA_ID NOT IN ( SELECT OSEBA_ID FROM OSEBPRIOR) ','GASTRO');

  DataSet.FieldByName('INFO').AsString := 'oooooooooooo';
  DataSet.FieldByName('OSEBA_ID').AsInteger := dmSQL.SQL.FieldByName('ID').AsInteger;
end;

initialization
  RegisterClass(TdmPrioritete);
end.
