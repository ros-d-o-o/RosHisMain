unit DataPremestitveOsnova;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataOsnova, Db, Wwtable, FireDAC.Stan.Intf, FireDAC.Stan.Option, 
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, 
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, 
  FireDAC.Comp.Client;

type
  TdmPremestitveOsnova = class(TdmOsnova)
    tblPremestitve: TFDQuery;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmPremestitveOsnova: TdmPremestitveOsnova;

implementation

uses
  Globals, Global_params;

{$R *.DFM}

end.
