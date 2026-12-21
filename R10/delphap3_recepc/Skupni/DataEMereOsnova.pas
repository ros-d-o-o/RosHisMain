unit DataEMereOsnova;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataOsnova, DB, Wwtable;

const
  emKOS = 1;

type
  TdmEMereOsnova = class(TdmOsnova)
    tblEMere: TwwTable;
    tblEMereEMERE_ID: TFloatField;
    tblEMereENOTA_NAZIV: TStringField;
    tblEMereNAZIV: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmEMereOsnova: TdmEMereOsnova;

implementation

{$R *.DFM}

end.
