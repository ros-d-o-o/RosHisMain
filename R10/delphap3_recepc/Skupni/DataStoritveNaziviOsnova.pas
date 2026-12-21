unit DataStoritveNaziviOsnova;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataOsnova, DB, Wwtable;

type
  TdmStoritveNaziviOsnova = class(TdmOsnova)
    tblStoritveNazivi: TwwTable;
    tblStoritveNaziviJEZIKOVNA_SKUPINA: TFloatField;
    tblStoritveNaziviVRSTA_STORITVE: TFloatField;
    tblStoritveNaziviSTORITEV_ID: TFloatField;
    tblStoritveNaziviNAZIV: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmStoritveNaziviOsnova: TdmStoritveNaziviOsnova;

implementation

{$R *.DFM}

end.
