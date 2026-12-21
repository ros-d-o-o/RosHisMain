unit DataPartnerji;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataOsnova, Db, Wwdatsrc, Provider, BdeProv, DBClient, wwclient, 
  FireDAC.Phys.Intf, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.DApt.Intf, FireDAC.Stan.Async, 
  FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmPartnerji = class(TdmOsnova)
    sqlPartner: TFDQuery;
    ProviderPartner: TProvider;
    dsPartner: TwwDataSource;
    tblPartnerji: TwwClientDataSet;
    tblPartnerjiPARTNER_ID: TFloatField;
    tblPartnerjiOCE_PARTNER_ID: TFloatField;
    tblPartnerjiTIP_PARTNER: TFloatField;
    tblPartnerjiNAZIV: TStringField;
    tblPartnerjiNAS_ULICA: TStringField;
    tblPartnerjiPOSTA_ID: TStringField;
    tblPartnerjiNAZIVPOSTA: TStringField;
    tblPartnerjiDAVCNASTEVILKA: TFloatField;
    tblPartnerjiDRZAVA_ID: TFloatField;
    tblPartnerjiOBCINA_ID: TFloatField;
    tblPartnerjiZZZS_OE_IZP: TStringField;
    tblPartnerjiTEL: TStringField;
    tblPartnerjiFAX: TStringField;
    tblPartnerjiKON_OSEBA: TStringField;
    tblPartnerjiZIRO: TStringField;
    tblPartnerjiSKLIC: TStringField;
    tblPartnerjiRABAT: TFloatField;
    tblPartnerjiNAC_OBRACUN: TFloatField;
    tblPartnerjiPROVIZIJA: TFloatField;
    tblPartnerjiKLAVZULA: TFloatField;
    tblPartnerjiKONTO_DOB: TStringField;
    tblPartnerjiKONTO_KUP: TStringField;
    tblPartnerjiVRS_PROMET_DOB: TFloatField;
    tblPartnerjiVRS_PROMET_KUP: TFloatField;
    tblPartnerjiDOB_ROK_PLA: TFloatField;
    tblPartnerjiKATEGORIJA_ID: TFloatField;
    tblPartnerjiEMAIL: TStringField;
    tblPartnerjiOPOMBA: TStringField;
    tblPartnerjiNAZIVMEMO: TStringField;
    tblPartnerjiNazivPoste: TStringField;
    procedure tblPartnerjiAfterPost(DataSet: TDataSet);
    procedure tblPartnerjiReconcileError(DataSet: TClientDataSet;
      E: EReconcileError; UpdateKind: TFDUpdateRequest;
      var Action: TReconcileAction);
    procedure tblPartnerjiNewRecord(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure GetImenaSortov(Prikaz:Variant;Seznam:TStringList);override;
  end;

var
  dmPartnerji: TdmPartnerji;

implementation

uses
  RecError, DataPoste, DataSifreURS, DataSQL;

{$R *.DFM}
procedure TdmPartnerji.GetImenaSortov(Prikaz:Variant;Seznam:TStringList);
{ napolni seznam z imeni sortov in pripadajocih kljucev v obliki:
  'naziv=podatki o sortu' }
begin
  Seznam.Add('Naziv=NAZIV');
  Seznam.Add('Šifra=PARTNER_ID');
  Seznam.Add('Šifra=DAVCNASTEVILKA');
end;

procedure TdmPartnerji.tblPartnerjiAfterPost(DataSet: TDataSet);
begin
  inherited;
  tabela.ApplyUpdates;
end;

procedure TdmPartnerji.tblPartnerjiReconcileError(DataSet: TClientDataSet;
  E: EReconcileError; UpdateKind: TFDUpdateRequest;
  var Action: TReconcileAction);
begin
  inherited;
  Action := HandleReconcileError(DataSet, UpdateKind, E);
end;

procedure TdmPartnerji.tblPartnerjiNewRecord(DataSet: TDataSet);
begin
  inherited;
  dmSQL.Query('SELECT MAX(PARTNER_ID) AS PARTNER FROM PARTNER','DBRECEPC');
  if not dmSQL.Prazno then
     tblPartnerjiPARTNER_ID.AsInteger:=dmSQL.sql.FieldByName('PARTNER').AsInteger+1;
end;

initialization
  RegisterClass(TdmPartnerji);

end.
