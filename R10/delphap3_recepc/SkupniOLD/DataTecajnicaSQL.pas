unit DataTecajnicaSQL;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataOsnovaM, Db, Wwquery, FireDAC.Stan.Intf, FireDAC.Stan.Option, 
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, 
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, 
  FireDAC.Comp.Client;

type
  TdmTecajiSQL = class(TdmOsnovaM)
    sqlTecaji: TFDQuery;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmTecajiSQL: TdmTecajiSQL;

implementation

{$R *.DFM}

end.
