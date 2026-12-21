unit DataIskanjePartnerja;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, DB, 
  wwidlg, Wwtable, wwDialog;

type
  TdmIskanjePartnerja = class(TDataModule)
    tblPartnerji: TwwTable;
    tblPartnerjiPom: TwwTable;
    sdIskanje: TwwSearchDialog;
    tblPartnerjiPARTNER_ID: TFloatField;
    tblPartnerjiNAZIV: TStringField;
    tblPartnerjiNAS_ULICA: TStringField;
    tblPartnerjiPOSTA_ID: TStringField;
    tblPartnerjiNAZIVPOSTA: TStringField;
    tblPartnerjiKON_OSEBA: TStringField;
    tblPartnerjiPROVIZIJA: TFloatField;
    tblPartnerjiNAC_OBRACUN: TFloatField;
    tblPartnerjiDRZAVA_ID: TFloatField;
  private
    { Private declarations }
  public
    { Public declarations }
    function NazivPartnerja(Sifra:Integer):string;
  end;

var
  dmIskanjePartnerja: TdmIskanjePartnerja;

implementation

{$R *.DFM}

function TdmIskanjePartnerja.NazivPartnerja(Sifra:Integer):string;
begin
  if tblPartnerji.Locate('PARTNER_ID',Sifra,[]) then
    Result := tblPartnerjiNAZIV.AsString
  else
    Result := '';
end;

end.
