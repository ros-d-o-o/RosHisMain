unit DataPlacila;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataPlacilaOsnova, DB, FireDAC.Stan.Intf, FireDAC.Stan.Option, 
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, 
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, 
  FireDAC.Comp.Client;

type
  TdmPlacila = class(TdmPlacilaOsnova)
    dsPlacila: TDataSource;
    tblPlacilaNazivtipaplacila: TStringField;
    tblPlacilaNazivpartnerja: TStringField;
    tblPlacilaKraticavalute: TStringField;
    tblTipiPlacil: TFDQuery;
    tblTipiPlacilTIP_PLACILO_ID: TFloatField;
    tblTipiPlacilTIP_PLACILO: TStringField;
    tblTipiPlacilKNJ_SIFRA: TStringField;
    tblTipiPlacilMETODA: TFloatField;
    tblTipiPlacilTIP_PARTNER: TFloatField;
    tblTipiPlacilZAVEZANEC: TFloatField;
    procedure tblPlacilaNewRecord(DataSet: TDataSet);
    procedure tblPlacilaBeforePost(DataSet: TDataSet);
    procedure tblPlacilaCalcFields(DataSet: TDataSet);
    procedure dmOsnovaCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    function PreveriPartnerja:Boolean;
  end;

var
  dmPlacila: TdmPlacila;

implementation

uses
  DataPartner, DataGlaveRezervacij, DataPrijava, AppGlob, DataStor_Cenik, 
  Global_params, UnitListeREC, DataValutaIzbira;

{$R *.DFM}

procedure TdmPlacila.tblPlacilaNewRecord(DataSet: TDataSet);
begin
  inherited;
  tblPlacilaRACUN_ID.AsInteger := 0;
  tblPlacilaRACUN_ZAP.AsInteger := 0;
  tblPlacilaPOZICIJA.AsInteger := NovaPozicijaPlacila(0,0);
  tblPlacilaPARTNER_ID.AsInteger := 0{dmGlaveRezervacij.tblGlaveRezervacijPARTNER_ID.AsInteger};
  tblPlacilaTIP_PLACILO_ID.AsInteger := 1;
  tblPlacilaDATUM_PLAC.AsDateTime := 0;
  tblPlacilaOBRAT_ID.AsInteger := dmGlaveRezervacij.tblGlaveRezervacijOBRAT_ID.AsInteger;
  tblPlacilaOSEBA_ID.AsInteger := dmPrijava.Uporabnik;
  tblPlacilaZNESEK.AsFloat := 0;
  tblPlacilaNETO_ZNESEK.AsFloat := 0;
  tblPlacilaDEVIZNI_ZNESEK.AsFloat := 0;
  tblPlacilaVALUTA_ID.AsInteger := SifraTolar;
end;

function IzracunNetoZneska(Partner:Integer;Osnova:Double):Double;
begin
  Result := (100-dmPartner.wstblPartnerPROVIZIJA.AsFloat)*Osnova/100;
end;

procedure TdmPlacila.tblPlacilaBeforePost(DataSet: TDataSet);
begin
  inherited;
  tblPlacilaZNESEK.AsFloat := tblPlacilaDEVIZNI_ZNESEK.AsFloat; { ???!!! }

  if tblPlacilaPARTNER_ID.AsInteger<>0 then
    tblPlacilaNETO_ZNESEK.AsFloat :=
       IzracunNetoZneska(tblPlacilaPARTNER_ID.AsInteger,tblPlacilaZNESEK.AsFloat)
  else
    tblPlacilaNETO_ZNESEK.AsFloat := tblPlacilaZNESEK.AsFloat;

  tblPlacilaDATUM_UPDATE.AsDateTime := Now;
end;

function TdmPlacila.PreveriPartnerja:Boolean;
begin
  Result := tblPlacilaPARTNER_ID.AsInteger>0;
  if not Result then
    begin
      { partnerj je lahko prazen }
      Result := True;
    end
  else
    begin
      Result := dmPartner.PartnerObstaja(tblPlacilaPARTNER_ID.AsInteger);
      if not Result then
        begin
          if Prevedi_prm then
            SplosnaNapaka('Agencija ili grupa ne postoji !')
          else
            SplosnaNapaka('Napaèna številka partnerja !');
          tblPlacilaPARTNER_ID.FocusControl;
        end
    end;
end;

procedure TdmPlacila.tblPlacilaCalcFields(DataSet: TDataSet);
begin
  inherited;
  if tblPlacilaPARTNER_ID.AsInteger <> 0 then
    tblPlacilaNazivpartnerja.AsString := NazivPartnerja(tblPlacilaPARTNER_ID.AsInteger);
end;

procedure TdmPlacila.dmOsnovaCreate(Sender: TObject);
begin
  inherited;
  tblTipiPlacil.Open;
end;

end.
