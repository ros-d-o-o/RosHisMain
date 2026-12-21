unit DataDejavnostiOsnova;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataOsnova, DB, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmDejavnostiOsnova = class(TdmOsnova)
    tblDejavnosti: TFDTable;
    tblDejavnostiDEJAVNOST_ID: TStringField;
    tblDejavnostiNAZIV: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmDejavnostiOsnova: TdmDejavnostiOsnova;

implementation

{$R *.DFM}

end.
