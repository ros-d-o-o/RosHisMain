unit DataCenikiSestaveOsnova;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataOsnova, DB, Wwtable;

type
  TdmCenikiSestaveOsnova = class(TdmOsnova)
    tblCenikiSestave: TwwTable;
    tblCenikiSestaveCENIK_AI: TFloatField;
    tblCenikiSestaveVRSTA_STORITVE: TFloatField;
    tblCenikiSestaveSTORITEV_ID: TFloatField;
    tblCenikiSestaveKOLICINA: TFloatField;
    tblCenikiSestaveIZPIS_DANE: TFloatField;
    tblCenikiSestaveSES_CENIK_AI: TFloatField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmCenikiSestaveOsnova: TdmCenikiSestaveOsnova;

implementation

{$R *.DFM}

end.
