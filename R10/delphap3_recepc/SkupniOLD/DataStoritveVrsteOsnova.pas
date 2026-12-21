unit DataStoritveVrsteOsnova;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataOsnova, DB, Wwtable;

type
  TdmStoritveVrsteOsnova = class(TdmOsnova)
    tblStoritveVrste: TwwTable;
    tblStoritveVrsteVRSTA_STORITVE: TFloatField;
    tblStoritveVrsteNAZIV: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmStoritveVrsteOsnova: TdmStoritveVrsteOsnova;

implementation

{$R *.DFM}

end.
