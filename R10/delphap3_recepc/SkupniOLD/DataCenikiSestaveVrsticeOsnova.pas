unit DataCenikiSestaveVrsticeOsnova;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataOsnova, DB, Wwtable;

type
  TdmCenikiSestaveVrsticeOsnova = class(TdmOsnova)
    tblCenikiSestaveVrstice: TwwTable;
    tblCenikiSestaveVrsticeSES_CENIK_AI: TFloatField;
    tblCenikiSestaveVrsticeVALUTA_ID: TFloatField;
    tblCenikiSestaveVrsticeCENA: TFloatField;
    tblCenikiSestaveVrsticeCENIK_AI: TFloatField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmCenikiSestaveVrsticeOsnova: TdmCenikiSestaveVrsticeOsnova;

implementation

{$R *.DFM}

end.
