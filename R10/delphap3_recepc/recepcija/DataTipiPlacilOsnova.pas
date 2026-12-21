unit DataTipiPlacilOsnova;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DATAOSNOVA, DB, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmTipiPlacilOsnova = class(TdmOsnova)
    tblTipiPlacil: TFDQuery;
    tblTipiPlacilTIP_PLACILO_ID: TFloatField;
    tblTipiPlacilTIP_PLACILO: TStringField;
    tblTipiPlacilKNJ_SIFRA: TStringField;
    tblTipiPlacilMETODA: TFloatField;
    tblTipiPlacilTIP_PARTNER: TFloatField;
    tblTipiPlacilZAVEZANEC: TFloatField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmTipiPlacilOsnova: TdmTipiPlacilOsnova;

implementation

{$R *.DFM}

end.
