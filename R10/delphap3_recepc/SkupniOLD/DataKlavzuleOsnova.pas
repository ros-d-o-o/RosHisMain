unit DataKlavzuleOsnova;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataOsnova, DB, Wwtable;

type
  TdmKlavzuleOsnova = class(TdmOsnova)
    tblKlavzule: TwwTable;
    tblKlavzuleKLAVZULA_ID: TFloatField;
    tblKlavzuleNAZIVISKANJE: TStringField;
    tblKlavzuleNAZIV: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmKlavzuleOsnova: TdmKlavzuleOsnova;

implementation

{$R *.DFM}

end.
