unit DataPlacilaOsnova;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataOsnova, DB, Wwtable;

type
  TdmPlacilaOsnova = class(TdmOsnova)
    tblPlacila: TwwTable;
    tblPlacilaTIP_PLACILO_ID: TFloatField;
    tblPlacilaTIP_PLACILO: TStringField;
    tblPlacilaKNJ_SIFRA: TStringField;
    tblPlacilaMETODA: TFloatField;
    tblPlacilaTIP_PARTNER: TFloatField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmPlacilaOsnova: TdmPlacilaOsnova;

implementation

{$R *.DFM}

end.
