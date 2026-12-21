unit DataKonti;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataOsnova, Db, Provider, BdeProv, DBClient, wwclient, Wwdatsrc, 
  FireDAC.Phys.Intf, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.DApt.Intf, FireDAC.Stan.Async, 
  FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmKonti = class(TdmOsnova)
    providerKonti: TProvider;
    sqlKonti: TFDQuery;
    dsKonti: TwwDataSource;
    tblKonti: TwwClientDataSet;
    tblKontiVRSTA_KOMITENTA: TFloatField;
    tblKontiPROTI_KONTO: TStringField;
    tblKontiNAZIV_KONTO: TStringField;
    tblKontiKONTO_ID: TStringField;
    tblKontiSALDAKONTI: TStringField;
    tblKontiKONTROLA_STRM: TStringField;
    tblKontiIZPIS_VIRMANA: TStringField;
    tblKontiBREME_DOBRO: TStringField;
    tblKontiDEVIZNI_KONTO: TStringField;
    procedure tblKontiAfterPost(DataSet: TDataSet);
    procedure tblKontiReconcileError(DataSet: TClientDataSet;
      E: EReconcileError; UpdateKind: TFDUpdateRequest;
      var Action: TReconcileAction);
    procedure tblKontiNewRecord(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure GetImenaSortov(Prikaz:Variant;Seznam:TStringList);override;
  end;

var
  dmKonti: TdmKonti;

implementation

uses
  RecError;

{$R *.DFM}
procedure TdmKonti.GetImenaSortov(Prikaz:Variant;Seznam:TStringList);
{ napolni seznam z imeni sortov in pripadajocih kljucev v obliki:
  'naziv=podatki o sortu' }
begin
  Seznam.Add('Konto=KONTO_ID');
  Seznam.Add('Naziv=NAZIV_KONTO');
end;

procedure TdmKonti.tblKontiAfterPost(DataSet: TDataSet);
begin
  inherited;
  (Dataset as TClientDataSet).ApplyUpdates(0);

end;

procedure TdmKonti.tblKontiReconcileError(DataSet: TClientDataSet;
  E: EReconcileError; UpdateKind: TFDUpdateRequest;
  var Action: TReconcileAction);
begin
  inherited;
  Action := HandleReconcileError(DataSet, UpdateKind, E);

end;

procedure TdmKonti.tblKontiNewRecord(DataSet: TDataSet);
begin
  inherited;
  tblKontiKONTO_ID.AsString:= '';
  tblKontiSALDAKONTI.AsString:= 'NE';
  tblKontiKONTROLA_STRM.AsString:= 'NE';
  tblKontiIZPIS_VIRMANA.AsString:= 'NE';
  tblKontiBREME_DOBRO.AsString:= 'B';
  tblKontiDEVIZNI_KONTO.AsString:= 'NE';
  tblKontiVRSTA_KOMITENTA.AsFloat:= 1;
  tblKontiPROTI_KONTO.AsString:= '';
  tblKontiNAZIV_KONTO.AsString:= '';
end;

initialization
  RegisterClass(TdmKonti);

end.
