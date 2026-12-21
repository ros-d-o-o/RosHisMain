unit DataSifreURS;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataOsnova, DBClient, wwclient, Db, Wwdatsrc, Provider, BdeProv, 
  FireDAC.Phys.Intf, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.DApt.Intf, FireDAC.Stan.Async, 
  FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmSifreUrs = class(TdmOsnova)
    sqlSifreURS: TFDQuery;
    ProviderURS: TProvider;
    dsSifreURS: TwwDataSource;
    tblSifreURS: TwwClientDataSet;
    tblSifreURSURS_ID: TFloatField;
    tblSifreURSNAZIV: TStringField;
    tblSifreURSENOTA_MERE_ID: TFloatField;
    tblSifreURSNazivEM: TStringField;
    procedure tblSifreURSAfterPost(DataSet: TDataSet);
    procedure tblSifreURSAfterDelete(DataSet: TDataSet);
    procedure tblSifreURSReconcileError(DataSet: TClientDataSet;
      E: EReconcileError; UpdateKind: TFDUpdateRequest;
      var Action: TReconcileAction);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure GetImenaSortov(Prikaz:Variant;Seznam:TStringList);override;
  end;

var
  dmSifreUrs: TdmSifreUrs;

implementation

uses
  DataEM, RecError;

{$R *.DFM}
procedure TdmSifreUrs.GetImenaSortov(Prikaz:Variant;Seznam:TStringList);
{ napolni seznam z imeni sortov in pripadajocih kljucev v obliki:
  'naziv=podatki o sortu' }
begin
  Seznam.Add('Naziv=NAZIV');
  Seznam.Add('Šifra=URSURS_ID');
end;

procedure TdmSifreUrs.tblSifreURSAfterPost(DataSet: TDataSet);
begin
  inherited;
  tabela.ApplyUpdates;

end;

procedure TdmSifreUrs.tblSifreURSAfterDelete(DataSet: TDataSet);
begin
  inherited;
  tabela.ApplyUpdates;

end;

procedure TdmSifreUrs.tblSifreURSReconcileError(DataSet: TClientDataSet;
  E: EReconcileError; UpdateKind: TFDUpdateRequest;
  var Action: TReconcileAction);
begin
  inherited;
  Action := HandleReconcileError(DataSet, UpdateKind, E);
end;

initialization
  RegisterClass(TdmSifreUrs);
end.
