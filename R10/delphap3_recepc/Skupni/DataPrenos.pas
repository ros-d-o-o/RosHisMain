unit DataPrenos;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, Db, 
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmPrenos = class(TDataModule)
    tblPartnerji: TFDTable;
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
    dsPartnerji: TDataSource;
    tblGost: TFDTable;
    dsGost: TDataSource;
    tblGostGOST_ID: TFloatField;
    tblGostTIP_GOST: TStringField;
    tblGostSTALNOST: TStringField;
    tblGostNAZIV: TStringField;
    tblGostSPOL: TStringField;
    tblGostDAT_ROJSTVA: TDateTimeField;
    tblGostEMSO: TStringField;
    tblGostKRAJ_ROJSTVA: TStringField;
    tblGostNAS_ULICA: TStringField;
    tblGostNAS_POSTA: TStringField;
    tblGostNAS_KRAJ: TStringField;
    tblGostOBCINA_ID: TFloatField;
    tblGostDRZAVA_ID: TFloatField;
    tblGostPODJETJE: TStringField;
    tblGostPOKLIC_ID: TStringField;
    tblGostDEJAVNOST_ID: TStringField;
    tblGostSTOPNJA_IZOB: TFloatField;
    tblGostSTAN: TFloatField;
    tblGostTIP_OS_DOK: TStringField;
    tblGostID_OS_DOK: TStringField;
    tblGostIZD_OS_DOK: TStringField;
    tblGostDAT_IZD_OS_DOK: TDateTimeField;
    tblGostDAT_VELJ_OS_DOK: TDateTimeField;
    tblGostSPOROCILA: TStringField;
    tblGostINTERES: TFloatField;
    tblGostOPOMBA: TStringField;
    tblGostSTEVILO_BIVANJ: TFloatField;
    procedure dmPrenosCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmPrenos: TdmPrenos;

implementation

{$R *.DFM}

procedure TdmPrenos.dmPrenosCreate(Sender: TObject);
begin
  tblPartnerji.Open;
  tblGost.Open;
end;

end.
