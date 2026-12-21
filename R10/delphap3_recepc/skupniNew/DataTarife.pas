unit DataTarife;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataOsnova, Db, DBClient, wwclient, Wwdatsrc, Provider, BdeProv, 
  FireDAC.Phys.Intf, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.DApt.Intf, FireDAC.Stan.Async, 
  FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmTarife = class(TdmOsnova)
    sqlTarife: TFDQuery;
    ProviderTarife: TProvider;
    dsTarife: TwwDataSource;
    tblTarife: TwwClientDataSet;
    tblTarifeTARIFA_ID: TFloatField;
    tblTarifeNAZIV: TStringField;
    tblTarifeOZNAKA: TStringField;
    tblTarifeDAVEK_PROC: TFloatField;
    tblTarifeTIP: TStringField;
    tblTarifeLASTNOSTI: TStringField;
    tblTarifeMETODA_ID: TFloatField;
    procedure tblTarifeReconcileError(DataSet: TClientDataSet;
      E: EReconcileError; UpdateKind: TFDUpdateRequest;
      var Action: TReconcileAction);
    procedure tblTarifeAfterPost(DataSet: TDataSet);
    procedure tblTarifeAfterDelete(DataSet: TDataSet);
    procedure tblTarifeNewRecord(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure GetImenaSortov(Prikaz:Variant;Seznam:TStringList);override;
    function ProcentDavkaIzTarife(Tarifa:Integer):Double;
  end;

var
  dmTarife: TdmTarife;

implementation

uses
  RecError, AppGlob;

{$R *.DFM}

procedure TdmTarife.GetImenaSortov(Prikaz:Variant;Seznam:TStringList);
{ napolni seznam z imeni sortov in pripadajocih kljucev v obliki:
  'naziv=podatki o sortu' }
begin
  Seznam.Add('Naziv=NAZIV');
  Seznam.Add('Šifra=TARIFA_ID');
  Seznam.Add('Oznaka=OZNAKA');
end;

procedure TdmTarife.tblTarifeReconcileError(DataSet: TClientDataSet;
  E: EReconcileError; UpdateKind: TFDUpdateRequest;
  var Action: TReconcileAction);
begin
  inherited;
  Action := HandleReconcileError(DataSet, UpdateKind, E);
end;

procedure TdmTarife.tblTarifeAfterPost(DataSet: TDataSet);
begin
  inherited;
  tabela.ApplyUpdates;
end;

procedure TdmTarife.tblTarifeAfterDelete(DataSet: TDataSet);
begin
  inherited;
  tabela.ApplyUpdates;
end;

function TdmTarife.ProcentDavkaIzTarife(Tarifa:Integer):Double;
begin
  with dmTarife do
    if tblTarife.Locate('TARIFA_ID',Tarifa,[]) then
      Result := tblTarife.FieldByName('DAVEK_PROC').AsFloat
    else
      Result := 0;
end;

procedure TdmTarife.tblTarifeNewRecord(DataSet: TDataSet);
begin
  inherited;
//  tblTarifeTARIFA_ID.AsInteger:=Zadnji('TARIFA','TARIFA_ID','GASTRO')+1;
end;

initialization
  RegisterClass(TdmTarife);

end.
