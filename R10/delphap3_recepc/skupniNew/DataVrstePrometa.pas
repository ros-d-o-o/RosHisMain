unit DataVrstePrometa;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataOsnova, Provider, BdeProv, Db, DBClient, Wwdatsrc, wwclient, 
  FireDAC.Phys.Intf, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.DApt.Intf, FireDAC.Stan.Async, 
  FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmVrstePrometa = class(TdmOsnova)
    tblVrstePrometa: TwwClientDataSet;
    ProviderVP: TProvider;
    sqlVP: TFDQuery;
    tblVrstePrometaSKUPINA_PROMETA_ID: TFloatField;
    tblVrstePrometaVRSTA_PROMETA_ID: TFloatField;
    tblVrstePrometaNAZIV: TStringField;
    tblVrstePrometaOPOMBA: TStringField;
    tblVrstePrometaKONTO: TStringField;
    tblVrstePrometaAKTIVNA_VP: TFloatField;
    dsVrstePrometa: TwwDataSource;
    procedure tblVrstePrometaReconcileError(DataSet: TClientDataSet;
      E: EReconcileError; UpdateKind: TFDUpdateRequest;
      var Action: TReconcileAction);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure GetImenaSortov(Prikaz:Variant;Seznam:TStringList);override;
  end;

var
  dmVrstePrometa: TdmVrstePrometa;

implementation

uses
  RecError;

{$R *.DFM}

procedure TdmVrstePrometa.GetImenaSortov(Prikaz:Variant;Seznam:TStringList);
{ napolni seznam z imeni sortov in pripadajocih kljucev v obliki:
  'naziv=podatki o sortu' }
begin
  Seznam.Add('Naziv=NAZIV');
  Seznam.Add('Šifra=VRSTA_PROMETA_ID');
end;

procedure TdmVrstePrometa.tblVrstePrometaReconcileError(
  DataSet: TClientDataSet; E: EReconcileError; UpdateKind: TFDUpdateRequest;
  var Action: TReconcileAction);
begin
  inherited;
  Action := HandleReconcileError(DataSet, UpdateKind, E);
end;

initialization
  RegisterClass(TdmVrstePrometa);
end.
