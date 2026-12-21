unit DataStatOpom;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataStatOpomOsnova, DB;

type
  TdmStatOpom = class(TdmStatOpomOsnova)
    dsStatOpom: TDataSource;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmStatOpom: TdmStatOpom;

implementation

{$R *.DFM}

end.
