unit DataMetodeOsnova;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataOsnova, Db, Wwtable;

type
  TdmMetodeOsnova = class(TdmOsnova)
    tblMetode: TwwTable;
    tblMetodeMETODA_ID: TFloatField;
    tblMetodeNAZIV: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmMetodeOsnova: TdmMetodeOsnova;

implementation

{$R *.DFM}

end.
