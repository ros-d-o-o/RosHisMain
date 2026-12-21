unit DataPartnerjiOsnova;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataOsnova, DB, Wwtable, wwidlg, Wwquery, wwDialog, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmPartnerjiOsnova = class(TdmOsnova)
    tblPartnerji: TwwTable;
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
    tblPartnerjiLookup: TFDTable;
    tblPartnerjiLookupPROVIZIJA: TFloatField;
    tblPartnerjiLookupPARTNER_ID: TFloatField;
    tblPartnerjiLookupNAZIV: TStringField;
    tblPartnerjiLookupNAS_ULICA: TStringField;
    tblPartnerjiLookupPOSTA_ID: TStringField;
    tblPartnerjiLookupNAZIVPOSTA: TStringField;
    tblPartnerjiLookupOCE_PARTNER_ID: TFloatField;
    tblPartnerjiLookupTIP_PARTNER: TFloatField;
    tblPartnerjiLookupDAVCNASTEVILKA: TFloatField;
    tblPartnerjiLookupDRZAVA_ID: TFloatField;
    tblPartnerjiLookupOBCINA_ID: TFloatField;
    tblPartnerjiLookupZZZS_OE_IZP: TStringField;
    tblPartnerjiLookupTEL: TStringField;
    tblPartnerjiLookupFAX: TStringField;
    tblPartnerjiLookupKON_OSEBA: TStringField;
    tblPartnerjiLookupZIRO: TStringField;
    tblPartnerjiLookupSKLIC: TStringField;
    tblPartnerjiLookupRABAT: TFloatField;
    tblPartnerjiLookupNAC_OBRACUN: TFloatField;
    tblPartnerjiLookupKLAVZULA: TFloatField;
    tblPartnerjiLookupKONTO_DOB: TStringField;
    tblPartnerjiLookupKONTO_KUP: TStringField;
    tblPartnerjiLookupVRS_PROMET_DOB: TFloatField;
    tblPartnerjiLookupVRS_PROMET_KUP: TFloatField;
    tblPartnerjiLookupDOB_ROK_PLA: TFloatField;
    tblPartnerjiLookupKATEGORIJA_ID: TFloatField;
    tblPartnerjiLookupEMAIL: TStringField;
    tblPartnerjiLookupOPOMBA: TStringField;
    tblPartnerjiLookupNAZIVMEMO: TStringField;
    procedure dmOsnovaCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
//    function SifraProvizijePartnerja(Partner:Integer):Integer;
    function ProcentProvizijePartnerja(Partner:Integer):Double;
    function PartnerObstaja(Partner:Integer):Boolean;
    function NazivPartnerja(Partner:Integer):string;
    function PodajProvizijoInObracunPartnerja(Partner:Integer;
                                              var Provizija,Obracun : Double): boolean;
  end;

var
  dmPartnerjiOsnova: TdmPartnerjiOsnova;

implementation

{$R *.DFM}
(*
function TdmPartnerjiOsnova.SifraProvizijePartnerja(Partner:Integer):Integer;
begin
  with dmPartnerjiOsnova do
    if PartnerObstaja(Partner) then
      Result := tblPartnerjiLookupPROVIZIJA.AsInteger
    else
      Result := 0;
end;
*)
function TdmPartnerjiOsnova.PartnerObstaja(Partner:Integer):Boolean;
begin
  with dmPartnerjiOsnova do
    Result := tblPartnerjiLookup.Locate('PARTNER_ID',Partner,[]);
end;

function TdmPartnerjiOsnova.ProcentProvizijePartnerja(Partner:Integer):Double;
begin
  if PartnerObstaja(Partner) then
    Result := dmPartnerjiOsnova.tblPartnerjiLookupPROVIZIJA.AsFloat
  else
    Result := 0;
end;

function TdmPartnerjiOsnova.PodajProvizijoInObracunPartnerja(Partner:Integer;
                                                             var Provizija,Obracun : Double): boolean;
begin
  Provizija := 0;
  Obracun := 0;
  if PartnerObstaja(Partner) then begin
    Result := true;
    Provizija := dmPartnerjiOsnova.tblPartnerjiLookupPROVIZIJA.AsFloat;
    Obracun := dmPartnerjiOsnova.tblPartnerjiLookupNAC_OBRACUN.AsFloat;
  end
  else
    Result := false;
end;

function TdmPartnerjiOsnova.NazivPartnerja(Partner:Integer):string;
begin
  if (Partner>0) and PartnerObstaja(Partner) then
    Result := dmPartnerjiOsnova.tblPartnerjiLookupNAZIV.AsString
  else
    Result := '';
end;

procedure TdmPartnerjiOsnova.dmOsnovaCreate(Sender: TObject);
begin
  inherited;
  tblPartnerjiLookup.Active := True;
//  sqlPartnerji.Active := True;
end;

end.
