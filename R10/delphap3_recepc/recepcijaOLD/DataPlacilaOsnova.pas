unit DataPlacilaOsnova;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DATAOSNOVA, DB, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmPlacilaOsnova = class(TdmOsnova)
    tblPlacila: TFDTable;
    tblPlacilaRACUN_ID: TFloatField;
    tblPlacilaRACUN_ZAP: TFloatField;
    tblPlacilaPOZICIJA: TFloatField;
    tblPlacilaTIP_PLACILO_ID: TFloatField;
    tblPlacilaPARTNER_ID: TFloatField;
    tblPlacilaSTEVILKA: TStringField;
    tblPlacilaZNESEK: TFloatField;
    tblPlacilaNETO_ZNESEK: TFloatField;
    tblPlacilaPROVIZIJA: TFloatField;
    tblPlacilaSTATUS: TFloatField;
    tblPlacilaDATUM_PLAC: TDateTimeField;
    tblPlacilaOBRAT_ID: TFloatField;
    tblPlacilaOSEBA_ID: TFloatField;
    tblPlacilaREZERVACIJA_ID: TFloatField;
    tblPlacilaDEVIZNI_ZNESEK: TFloatField;
    tblPlacilaVALUTA_ID: TFloatField;
    tblPlacilaDATUM_UPDATE: TDateTimeField;
    procedure dmOsnovaCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    function NovaPozicijaPlacila(ID,Zap:Integer):Integer;
    procedure PobrisiPlacilaRezervacije(Rezervacija:Integer);
  end;

var
  dmPlacilaOsnova: TdmPlacilaOsnova;

implementation

uses
  RecpGlob, DataSQL, AppGlob;

{$R *.DFM}

function TdmPlacilaOsnova.NovaPozicijaPlacila(ID,Zap:Integer):Integer;
begin
  with dmPlacilaOsnova do
    begin
      tblPlacila.IndexFieldNames := 'RACUN_ID;RACUN_ZAP;POZICIJA';
      tblPlacila.SetRange([ID,Zap],[ID,Zap]);
      tblPlacila.Last;
      if tblPlacila.BOF and tblPlacila.EOF then
        Result := 1
      else
        Result := tblPlacilaPOZICIJA.AsInteger+1;
      tblPlacila.CancelRange;
    end;
end;

procedure TdmPlacilaOsnova.PobrisiPlacilaRezervacije(Rezervacija:Integer);
begin
  with dmPlacilaOsnova do
    if Tabela.Database.IsSQLBased then
      begin
        dmSQL.Exec('DELETE FROM RACUNI_PLACILA'#13+
                   'WHERE REZERVACIJA_ID='+IntToStr(Rezervacija),
                   Tabela.ConnectionName);
      end
    else
      begin
        tblPlacila.IndexFieldNames := 'REZERVACIJA_ID';
        tblPlacila.SetRange([Rezervacija],[Rezervacija]);
        while not tblPlacila.EOF do
          tblPlacila.Delete;
        tblPlacila.CancelRange;
      end;
end;

procedure TdmPlacilaOsnova.dmOsnovaCreate(Sender: TObject);
begin
  if not MSSQL then
    tblPlacila.AfterPost := dmRecpGlob.CommitAfterPost; { doda Commit za vsaki post }
  inherited;
end;

end.
