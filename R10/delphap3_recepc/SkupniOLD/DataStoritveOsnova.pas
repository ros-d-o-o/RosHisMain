unit DataStoritveOsnova;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataOsnova, DB, Wwtable;

type
  TdmStoritveOsnova = class(TdmOsnova)
    tblStoritve: TwwTable;
    tblStoritveVRSTA_STORITVE: TFloatField;
    tblStoritveSTORITEV_ID: TFloatField;
    tblStoritveNAZIV: TStringField;
    tblStoritveTIP_OBROK: TStringField;
    tblStoritveZZZS_ID: TFloatField;
    tblStoritveCAS_NORM: TFloatField;
    tblStoritveVEZNASIFRA_ID: TStringField;
    tblStoritveKONTO_ID: TFloatField;
    tblStoritveSTS_AKT: TStringField;
    tblStoritveMAX_POPUST: TFloatField;
    tblStoritvePLANSKA_CENA: TFloatField;
    tblStoritveMINIMALNACENA: TFloatField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmStoritveOsnova: TdmStoritveOsnova;

implementation

{$R *.DFM}

end.
