unit DataTipiNadZdrOsnova;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataOsnova, DB, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmTipiNadZdrOsnova = class(TdmOsnova)
    tblTipiNadZrd: TFDTable;
    tblTipiNadZrdTIP_NDZ_ID: TFloatField;
    tblTipiNadZrdNAZIV: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmTipiNadZdrOsnova: TdmTipiNadZdrOsnova;

implementation

{$R *.DFM}

end.
