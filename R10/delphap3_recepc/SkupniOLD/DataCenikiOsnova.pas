unit DataCenikiOsnova;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataOsnova, DB, Wwtable;

type
  TdmCenikiOsnova = class(TdmOsnova)
    tblCeniki: TwwTable;
    tblCenikiPOGODBA_ID: TFloatField;
    tblCenikiOBRAT_ID: TFloatField;
    tblCenikiDAT_VELJ_OD: TDateTimeField;
    tblCenikiVRSTA_STORITVE: TFloatField;
    tblCenikiSTORITEV_ID: TFloatField;
    tblCenikiNAZIV: TStringField;
    tblCenikiDAT_VELJ_DO: TDateTimeField;
    tblCenikiCENIK_AI: TFloatField;
  private
    { Private declarations }
  public
    { Public declarations }
    function StoritevObstaja (Pogodba,Obrat:LongInt;
                              Datum:TDateTime;
                              Vrsta,Storitev:LongInt):Boolean;
    function NazivStoritve (Pogodba,Obrat:LongInt;
                            Datum:TDateTime;
                            Vrsta,Storitev:LongInt):String;
    function StevilkaPogodbeObstaja(stevilka:Integer):Boolean;
  end;

var
  dmCenikiOsnova: TdmCenikiOsnova;

implementation

{$R *.DFM}

function TdmCenikiOsnova.StoritevObstaja (Pogodba,Obrat:LongInt;
                                          Datum:TDateTime;
                                          Vrsta,Storitev:LongInt):Boolean;
begin
  with dmcenikiOsnova do
    Result := tblCeniki.Locate('POGODBA_ID;OBRAT_ID;DAT_VELJ_OD;VRSTA_STORITVE;STORITEV_ID',
                    Vararrayof([Pogodba,Obrat,Datum,Vrsta,Storitev]),[]);
end;

function TdmCenikiOsnova.NazivStoritve (Pogodba,Obrat:LongInt;
                                        Datum:TDateTime;
                                        Vrsta,Storitev:LongInt):string;
begin
  if (Storitev>0) and StoritevObstaja(Pogodba,Obrat,Datum,Vrsta,Storitev) then
    Result := dmCenikiOsnova.tblCenikiNAZIV.AsString
  else
    Result := '';
end;

function TdmCenikiOsnova.StevilkaPogodbeObstaja(stevilka:Integer):Boolean;
begin
  with dmCenikiOsnova do
    Result := tblCeniki.Locate('POGODBA_ID',stevilka,[]);
end;

end.
