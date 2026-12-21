unit DataCenikiVrsticeOsnova;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataOsnova, DB, Wwtable;

type
  TdmCenikiVrsticeOsnova = class(TdmOsnova)
    tblCenikiVrstice: TwwTable;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmCenikiVrsticeOsnova: TdmCenikiVrsticeOsnova;

implementation

{$R *.DFM}

end.
