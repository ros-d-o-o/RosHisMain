unit DataValute;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataOsnova, Db, Wwdatsrc, DBClient, wwclient, Provider, BdeProv, 
  FireDAC.Phys.Intf, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.DApt.Intf, FireDAC.Stan.Async, 
  FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmValute = class(TdmOsnova)
    sqlValute: TFDQuery;
    ProviderValute: TProvider;
    tblValute: TwwClientDataSet;
    dsValute: TwwDataSource;
    tblValuteVALUTA_ID: TFloatField;
    tblValuteOZNAKA: TStringField;
    tblValuteNAZIV: TStringField;
    tblValuteEM: TFloatField;
    tblValuteTIP_PLACILO_ID: TFloatField;
    procedure tblValuteAfterDelete(DataSet: TDataSet);
    procedure tblValuteAfterPost(DataSet: TDataSet);
    procedure tblValuteReconcileError(DataSet: TClientDataSet;
      E: EReconcileError; UpdateKind: TFDUpdateRequest;
      var Action: TReconcileAction);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure GetImenaSortov(Prikaz:Variant;Seznam:TStringList);override;
  end;

var
  dmValute: TdmValute;

implementation

uses
  RecError;

{$R *.DFM}

procedure TdmValute.GetImenaSortov(Prikaz:Variant;Seznam:TStringList);
{ napolni seznam z imeni sortov in pripadajocih kljucev v obliki:
  'naziv=podatki o sortu' }
begin
  Seznam.Add('Naziv=NAZIV');
  Seznam.Add('Šifra=VALUTA_ID');
  Seznam.Add('Šifra=OZNAKA');
end;

procedure TdmValute.tblValuteAfterDelete(DataSet: TDataSet);
begin
  inherited;
  (Dataset as TClientDataset).ApplyUpdates(0);
end;

procedure TdmValute.tblValuteAfterPost(DataSet: TDataSet);
begin
  inherited;
  (Dataset as TClientDataset).ApplyUpdates(0);
end;

procedure TdmValute.tblValuteReconcileError(DataSet: TClientDataSet;
  E: EReconcileError; UpdateKind: TFDUpdateRequest;
  var Action: TReconcileAction);
begin
  inherited;
  Action := HandleReconcileError(DataSet, UpdateKind, E);
end;

initialization
  RegisterClass(TdmValute);

end.
