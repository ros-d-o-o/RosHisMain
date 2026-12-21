unit DataNaziviOsnova;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, DB, 
  Variants, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmNaziviOsnova = class(TDataModule)
    tblNazivi: TFDTable;
    tblNaziviJEZIKOVNA_SKUPINA: TFloatField;
    tblNaziviVRSTA_STORITVE: TFloatField;
    tblNaziviSTORITEV_ID: TFloatField;
    tblNaziviNAZIV_REZ: TStringField;
    tblNaziviNAZIV: TStringField;
    procedure dmNaziviCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    function NazivObstaja(Jezik,Vrsta,Storitev:Integer):Boolean;
    procedure PodajNazivStoritve(Jezik,Vrsta,Storitev:Integer; var Naziv_rac,Naziv_rez:string);
  end;

var
  dmNaziviOsnova: TdmNaziviOsnova;

implementation

uses
  RecpGlob;

{$R *.DFM}

procedure TdmNaziviOsnova.dmNaziviCreate(Sender: TObject);
begin
  tblNazivi.AfterPost := dmRecpGlob.CommitAfterPost; { doda Commit za vsaki post }
  tblNazivi.Active := True;
end;

function TdmNaziviOsnova.NazivObstaja(Jezik,Vrsta,Storitev:Integer):Boolean;
begin
  Result := tblNazivi.Locate('JEZIKOVNA_SKUPINA;VRSTA_STORITVE;STORITEV_ID',
                              VarArrayOf([Jezik,Vrsta,Storitev]),[]);
end;

procedure TdmNaziviOsnova.PodajNazivStoritve(Jezik,Vrsta,Storitev:Integer; var Naziv_rac,Naziv_rez:string);
begin
  if NazivObstaja(Jezik,Vrsta,Storitev) then begin
    Naziv_rac := tblNaziviNAZIV.AsString;
    Naziv_rez := tblNaziviNAZIV_REZ.AsString
  end
  else begin
    Naziv_rac := '';
    Naziv_rez := '';
  end;
end;

end.
