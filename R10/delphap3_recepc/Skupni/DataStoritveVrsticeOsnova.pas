unit DataStoritveVrsticeOsnova;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataOsnova, DB, Wwtable;

type
  TdmStoritveVrsticeOsnova = class(TdmOsnova)
    tblStoritveVrstice: TwwTable;
    tblStoritveVrsticeSTORITEV_AI: TFloatField;
    tblStoritveVrsticeVALUTA_ID: TFloatField;
    tblStoritveVrsticeCENA: TFloatField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmStoritveVrsticeOsnova: TdmStoritveVrsticeOsnova;

implementation

{$R *.DFM}

end.
