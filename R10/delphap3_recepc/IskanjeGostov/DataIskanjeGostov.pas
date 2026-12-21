unit DataIskanjeGostov;

interface

uses
  SysUtils, Classes, DB, DBClient, Provider, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmIskanjeGostov = class(TDataModule)  
    sqlGosti: TFDQuery;
    sqlGostiGOST_ID: TFloatField;
    sqlGostiTIP_GOST: TStringField;
    sqlGostiSTALNOST: TStringField;
    opeeopeorpoperopeorpere: TStringField;
    sqlGostiSPOL: TStringField;
    sqlGostiDAT_ROJSTVA: TDateTimeField;
    sqlGostiEMSO: TStringField;
    sqlGostiKRAJ_ROJSTVA: TStringField;
    sqlGostiNAS_ULICA: TStringField;
    sqlGostiNAS_POSTA: TStringField;
    sqlGostiNAS_KRAJ: TStringField;
    sqlGostiOBCINA_ID: TFloatField;
    sqlGostiDRZAVA_ID: TFloatField;
    sqlGostiPODJETJE: TStringField;
    sqlGostiPOKLIC_ID: TStringField;
    sqlGostiDEJAVNOST_ID: TStringField;
    sqlGostiSTOPNJA_IZOB: TFloatField;
    sqlGostiSTAN: TFloatField;
    sqlGostiTIP_OS_DOK: TStringField;
    sqlGostiID_OS_DOK: TStringField;
    sqlGostiIZD_OS_DOK: TStringField;
    sqlGostiDAT_IZD_OS_DOK: TDateTimeField;
    sqlGostiDAT_VELJ_OS_DOK: TDateTimeField;
    sqlGostiSPOROCILA: TStringField;
    sqlGostiINTERES: TFloatField;
    sqlGostiOPOMBA: TStringField;
    sqlGostiSTEVILO_BIVANJ: TFloatField;
    sqlGostiTEL: TStringField;
    sqlGostiFAX: TStringField;
    sqlGostiEMAIL: TStringField;
    sqlGostiZZZSSTEV: TStringField;
    sqlGostiTITULA: TStringField;
    sqlGostiKREDIT_KARD: TStringField;
    sqlGostiPRIPADNOST: TStringField;
    sqlGostiPOPUST_ID: TFloatField;
    sqlGostiODSTOTEK: TFloatField;
    sqlGostiPRIIMEK: TStringField;
    sqlGostiIME: TStringField;
    sqlGostiBONUS: TFloatField;
    sqlGostiDRZAVLJAN_ID: TFloatField;
    sqlGostiNASLOV_PODJETJE: TStringField;
    sqlGostiKRAJ_PODJETJE: TStringField;
    sqlGostiDAVCNAST_PODJETJE: TStringField;
    sqlGostiCRM_ID: TStringField;
    sqlGostiOSEBA_ID_STAT: TFloatField;
    sqlGostiCRM_RAZRED_ID: TFloatField;
    sqlGostiDATUM_SPREMEMBE: TDateTimeField;
    sqlGostiSPREJET_OBRAZEC: TStringField;
    sqlGostiDATUM_OBRAZEC: TDateTimeField;
    sqlGostiJEZIK_SK: TFloatField;
    sqlGostiCRM: TFloatField;
    sqlGostiTEL_GSM: TStringField;
    sqlGostiPZ_KARTICA: TStringField;
    sqlGostiVIR_PRIDOBITVE: TStringField;
    sqlGostiSTRM_PRISTOPA: TFloatField;
    sqlGostiOPERATER_PRISTOPA: TFloatField;
    sqlGostiDATUM_PRISTOPA: TDateTimeField;
    sqlGostiSKUPAJ_TOCKE: TFloatField;
    sqlGostiKORISCENE_TOCKE: TFloatField;
    sqlGostiSTANJE: TFloatField;
    sqlGostiNIVO_CLANSTVA: TFloatField;
    sqlGostiPARTNER_ID: TFloatField;
    sqlGostiCRM_OBRAZEC_PODPISAN: TFloatField;
    sqlGostiCRM_DATUM_PODPISA: TDateTimeField;
    sqlGostiCRM_STATUS_CLANSTVA: TFloatField;
    sqlGostiKREDIT_KARD_2: TStringField;
    sqlGostiOSEBA_ID_SPREMEMBE: TFloatField;
    sqlGostiSPOROCILA_PREK: TStringField;
    sqlGostiTIP_OBRAZEC: TStringField;
    sqlGostiWRM: TStringField;
    sqlGostiTIP_STALNOSTI_ID: TFloatField;
    sqlGostiTIP_SPECIFIK_ID: TFloatField;
    sqlGostiTIP_SLH_ID: TFloatField;
    sqlGostiOZNACENO: TFloatField;
    providerGosti: TDataSetProvider;
    tblGosti: TClientDataSet;
    tblGostiGOST_ID: TFloatField;
    tblGostiTIP_GOST: TStringField;
    tblGostiSTALNOST: TStringField;
    tblGostiNAZIV: TStringField;
    tblGostiSPOL: TStringField;
    tblGostiDAT_ROJSTVA: TDateTimeField;
    tblGostiEMSO: TStringField;
    tblGostiKRAJ_ROJSTVA: TStringField;
    tblGostiNAS_ULICA: TStringField;
    tblGostiNAS_POSTA: TStringField;
    tblGostiNAS_KRAJ: TStringField;
    tblGostiOBCINA_ID: TFloatField;
    tblGostiDRZAVA_ID: TFloatField;
    tblGostiPODJETJE: TStringField;
    tblGostiPOKLIC_ID: TStringField;
    tblGostiDEJAVNOST_ID: TStringField;
    tblGostiSTOPNJA_IZOB: TFloatField;
    tblGostiSTAN: TFloatField;
    tblGostiTIP_OS_DOK: TStringField;
    tblGostiID_OS_DOK: TStringField;
    tblGostiIZD_OS_DOK: TStringField;
    tblGostiDAT_IZD_OS_DOK: TDateTimeField;
    tblGostiDAT_VELJ_OS_DOK: TDateTimeField;
    tblGostiSPOROCILA: TStringField;
    tblGostiINTERES: TFloatField;
    tblGostiOPOMBA: TStringField;
    tblGostiSTEVILO_BIVANJ: TFloatField;
    tblGostiTEL: TStringField;
    tblGostiFAX: TStringField;
    tblGostiEMAIL: TStringField;
    tblGostiZZZSSTEV: TStringField;
    tblGostiTITULA: TStringField;
    tblGostiKREDIT_KARD: TStringField;
    tblGostiPRIPADNOST: TStringField;
    tblGostiPOPUST_ID: TFloatField;
    tblGostiODSTOTEK: TFloatField;
    tblGostiPRIIMEK: TStringField;
    tblGostiIME: TStringField;
    tblGostiBONUS: TFloatField;
    tblGostiDRZAVLJAN_ID: TFloatField;
    tblGostiNASLOV_PODJETJE: TStringField;
    tblGostiKRAJ_PODJETJE: TStringField;
    tblGostiDAVCNAST_PODJETJE: TStringField;
    tblGostiCRM_ID: TStringField;
    tblGostiOSEBA_ID_STAT: TFloatField;
    tblGostiCRM_RAZRED_ID: TFloatField;
    tblGostiDATUM_SPREMEMBE: TDateTimeField;
    tblGostiSPREJET_OBRAZEC: TStringField;
    tblGostiDATUM_OBRAZEC: TDateTimeField;
    tblGostiJEZIK_SK: TFloatField;
    tblGostiCRM: TFloatField;
    tblGostiTEL_GSM: TStringField;
    tblGostiPZ_KARTICA: TStringField;
    tblGostiVIR_PRIDOBITVE: TStringField;
    tblGostiSTRM_PRISTOPA: TFloatField;
    tblGostiOPERATER_PRISTOPA: TFloatField;
    tblGostiDATUM_PRISTOPA: TDateTimeField;
    tblGostiSKUPAJ_TOCKE: TFloatField;
    tblGostiKORISCENE_TOCKE: TFloatField;
    tblGostiSTANJE: TFloatField;
    tblGostiNIVO_CLANSTVA: TFloatField;
    tblGostiPARTNER_ID: TFloatField;
    tblGostiCRM_OBRAZEC_PODPISAN: TFloatField;
    tblGostiCRM_DATUM_PODPISA: TDateTimeField;
    tblGostiCRM_STATUS_CLANSTVA: TFloatField;
    tblGostiKREDIT_KARD_2: TStringField;
    tblGostiOSEBA_ID_SPREMEMBE: TFloatField;
    tblGostiSPOROCILA_PREK: TStringField;
    tblGostiTIP_OBRAZEC: TStringField;
    tblGostiWRM: TStringField;
    tblGostiTIP_STALNOSTI_ID: TFloatField;
    tblGostiTIP_SPECIFIK_ID: TFloatField;
    tblGostiTIP_SLH_ID: TFloatField;
    tblGostiOZNACENO: TFloatField;
    dsGosti: TDataSource;
    sqlGostiPZ: TStringField;
    sqlGostiSTATUS: TStringField;
    tblGostiPZ: TStringField;
    tblGostiSTATUS: TStringField;
    sqlGostiNAZIV_DRZAVA: TStringField;
    tblGostiNAZIV_DRZAVA: TStringField;
    sqlGostiOPOMBA2: TStringField;
    tblGostiOPOMBA2: TStringField;
    sqlGostiPOZOR: TStringField;
    tblGostiPOZOR: TStringField;
    procedure DataModuleCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmIskanjeGostov: TdmIskanjeGostov;

implementation

{$R *.dfm}

uses
  AppGlob;

procedure TdmIskanjeGostov.DataModuleCreate(Sender: TObject);
begin
  if(MsSQL) then
  begin
    sqlGostiPZ.Destroy;
    sqlGostiStatus.Destroy;
    sqlGostiPZ_Kartica.Destroy;
    sqlGostiVIR_PRIDOBITVE.Destroy;
    sqlGostiSTRM_PRISTOPA.Destroy;
    sqlGostiOPERATER_PRISTOPA.Destroy;
    sqlGostiDATUM_PRISTOPA.Destroy;
    sqlGostiSKUPAJ_TOCKE.Destroy;
    sqlGostiKORISCENE_TOCKE.Destroy;
    sqlGostiCRM_OBRAZEC_PODPISAN.Destroy;
    sqlGostiCRM_STATUS_CLANSTVA.Destroy;
    sqlGostiCRM_DATUM_PODPISA.Destroy;

    tblGostiPZ.Destroy;
    tblGostiStatus.Destroy;
    tblGostiPZ_Kartica.Destroy;
    tblGostiVIR_PRIDOBITVE.Destroy;
    tblGostiSTRM_PRISTOPA.Destroy;
    tblGostiOPERATER_PRISTOPA.Destroy;
    tblGostiDATUM_PRISTOPA.Destroy;
    tblGostiSKUPAJ_TOCKE.Destroy;
    tblGostiKORISCENE_TOCKE.Destroy;
    tblGostiCRM_OBRAZEC_PODPISAN.Destroy;
    tblGostiCRM_DATUM_PODPISA.Destroy;
    tblGostiCRM_STATUS_CLANSTVA.Destroy;
  end;
end;

end.
