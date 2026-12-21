unit DataStatOpomOsnova;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  Datasifr, DB, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmStatOpomOsnova = class(TdmSifr)
    tblStatOpom: TFDTable;
    tblStatOpomSifra: TIntegerField;
    tblStatOpomOpis: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmStatOpomOsnova: TdmStatOpomOsnova;

implementation

{$R *.DFM}

end.
