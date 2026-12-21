unit DataProstoriOsnova;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataOsnova, DB, Wwtable;

type
  TdmProstoriOsnova = class(TdmOsnova)
    tblProstori: TwwTable;
    tblProstoriOBRAT_ID: TFloatField;
    tblProstoriVRSTA_PROSTORA: TFloatField;
    tblProstoriPROSTOR_ID: TFloatField;
    tblProstoriTIP_PROSTOR_ID: TFloatField;
    tblProstoriSTATUS_PROSTOR: TFloatField;
    tblProstoriNADSTROPJE: TFloatField;
    tblProstoriOPIS_LEGE: TStringField;
    tblProstoriOPREMA: TStringField;
    tblProstoriBIVANJE: TFloatField;
    tblProstoriTEL: TFloatField;
    tblProstoriKAPACITETA: TFloatField;
  private
    { Private declarations }
  public
    { Public declarations }
    function ProstorObstaja(Obrat,VrstaProstora,Prostor:Integer):Boolean;
  end;

var
  dmProstoriOsnova: TdmProstoriOsnova;

implementation

{$R *.DFM}

function TdmProstoriOsnova.ProstorObstaja(Obrat,VrstaProstora,Prostor:Integer):Boolean;
begin
  with dmProstoriOsnova do
    Result := tblProstori.Locate('Obrat_id;Vrsta_Prostora;Prostor_id',
                      vararrayof([Obrat,VrstaProstora,prostor]),[]);
end;

end.
