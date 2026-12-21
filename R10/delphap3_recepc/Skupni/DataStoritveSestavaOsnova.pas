unit DataStoritveSestavaOsnova;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataOsnova, DB, Wwtable;

type
  TdmStoritveSestavaOsnova = class(TdmOsnova)
    tblStoritveSestava: TwwTable;
    tblStoritveSestavaSES_VRSTA_STORITVE: TFloatField;
    tblStoritveSestavaSES_STORITEV_ID: TFloatField;
    tblStoritveSestavaVRSTA_STORITVE: TFloatField;
    tblStoritveSestavaSTORITEV_ID: TFloatField;
    tblStoritveSestavaKOL: TFloatField;
    tblStoritveSestavaEM: TStringField;
    tblStoritveSestavaIZPIS_DANE: TFloatField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmStoritveSestavaOsnova: TdmStoritveSestavaOsnova;

implementation

{$R *.DFM}

end.
