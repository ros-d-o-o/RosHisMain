unit DataSTRMOsnova;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataOsnova, DB, Wwtable;

type
  TdmSTRMOsnova = class(TdmOsnova)
    tblSTRM: TwwTable;
    tblSTRMSTR_MESTO_ID: TFloatField;
    tblSTRMOCE_STR_MESTO_ID: TFloatField;
    tblSTRMTIP_STR_MESTO: TFloatField;
    tblSTRMNAZIV: TStringField;
    tblSTRMPOD_NAZIV: TStringField;
    tblSTRMNAS_ULICA: TStringField;
    tblSTRMNAS_POSTA: TStringField;
    tblSTRMNAS_KRAJ: TStringField;
    tblSTRMTEL: TStringField;
    tblSTRMFAX: TStringField;
    tblSTRMKON_OSEBA: TStringField;
    tblSTRMDIREKTOR: TStringField;
    tblSTRMZIRO: TStringField;
    tblSTRMSKLIC: TStringField;
    tblSTRMKNJIG_SIFRA: TStringField;
    tblSTRMBPIZD_ID: TFloatField;
    tblSTRMOPOMBA: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmSTRMOsnova: TdmSTRMOsnova;

implementation

{$R *.DFM}

end.
