unit DataPogodbeOsnova;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, DB, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmPogodbeOsnova = class(TDataModule)
    tblPogodbe: TFDTable;
    tblPogodbePOGODBA_ID: TFloatField;
    tblPogodbePOG_PARTNER_ID: TFloatField;
    tblPogodbeNAR_PARTNER_ID: TFloatField;
    tblPogodbeDAT_POGODBA: TDateTimeField;
    tblPogodbeDAT_VELJ_OD: TDateTimeField;
    tblPogodbeDAT_VELJ_DO: TDateTimeField;
    tblPogodbeZNE_PROVIZIJA1: TFloatField;
    tblPogodbeZNE_PROVIZIJA2: TFloatField;
    tblPogodbeKON_OSEBA: TStringField;
    tblPogodbeSTATUS: TStringField;
    tblPogodbeOPOMBE: TStringField;
    tblPogodbeNAC_OBRAC_PRO: TStringField;
    tblPogodbeOSEBA_ID: TFloatField;
    tblPogodbeOCE_STRM_ID: TFloatField;
    tblPogodbeNAC_OBR_TT: TFloatField;
    tblPogodbeROK_PLACILA: TFloatField;
    tblPogodbeCENIK_ID: TFloatField;
    tblPogodbeTIP_GOST_ID: TFloatField;
    tblPogodbeTIP_PROGRAM_ID: TFloatField;
    tblPogodbeTIP_PK_ID: TFloatField;
    tblPogodbeOPOMBA2: TMemoField;
    tblPogodbeWEB: TFloatField;
    tblPogodbeZNESEK: TFloatField;
    tblPogodbeNAC_OBR: TFloatField;
    tblPogodbeINTERVAL_OBR: TFloatField;
    tblPogodbeMAX_KART: TFloatField;
    tblPogodbePRIJAVNINA: TFloatField;
    tblPogodbeDAT_MAX_VPIS: TDateTimeField;
    tblPogodbeDN_AI: TFloatField;
    procedure dmPogodbeOsnovaCreate(Sender: TObject);
    procedure tblPogodbeNewRecord(DataSet: TDataSet);
    procedure tblPogodbeBeforeDelete(DataSet: TDataSet);
    procedure tblPogodbeBeforeCancel(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
    StatusPogodbe : string;
    function PogodbaObstaja(Pog:Integer):Boolean;
  end;

var
  dmPogodbeOsnova: TdmPogodbeOsnova;

implementation

uses
  DataCenikOsnova, DataAIPogodbe, RecpGlob, FormPogPopust, Global_params, 
  AppGlob;

{$R *.DFM}

procedure TdmPogodbeOsnova.dmPogodbeOsnovaCreate(Sender: TObject);
begin
  tblPogodbe.AfterPost := dmRecpGlob.CommitAfterPost; { doda Commit za vsaki post }
  tblPogodbe.Active := True;
end;


function TdmPogodbeOsnova.PogodbaObstaja(Pog:Integer):Boolean;
begin
  Result := tblPogodbe.Locate('POGODBA_ID',Pog,[]);
end;

procedure TdmPogodbeOsnova.tblPogodbeNewRecord(DataSet: TDataSet);
begin
  tblPogodbe['POGODBA_ID'] := dmAIPogodbe.NovaSifra('POGODBA_ID');
  if RecpGlob.KontrolaPogOce_prm then begin
    if (StatusPogodbe<>'L') AND (StatusPogodbe<>'C') AND (Destinacija_prm<>-1) then
      tblPogodbe['OCE_STRM_ID'] := Destinacija_prm
    else
      tblPogodbe['OCE_STRM_ID'] := RecpGlob.OceObrat;
  end;
  tblPogodbe['DAT_POGODBA'] := Date;
  tblPogodbe['NAC_OBRAC_PRO'] := '0';
  tblPogodbe['ZNE_PROVIZIJA1'] := 0.0;
  tblPogodbe['ZNE_PROVIZIJA2'] := 0.0;
  tblPogodbe['NAC_OBR_TT'] := ObracunTT_prm;
  tblPogodbe['STATUS'] := StatusPogodbe;
  tblPogodbe['CENIK_ID'] := MAX_POG_CENIK;
  tblPogodbe['WEB'] := 0;
  tblPogodbe['NAC_OBR'] := 0;
  tblPogodbe['INTERVAL_OBR'] := 0;
  if Recepcija_prm='BLED_GHT' then
    tblPogodbe['OSEBA_ID'] := AppGlob.Uporabnik;
end;

procedure TdmPogodbeOsnova.tblPogodbeBeforeDelete(DataSet: TDataSet);
begin
  if dmCenikOsnova.PobrisiCeliCenik(tblPogodbePOGODBA_ID.AsInteger) then begin
    frmPogPopust.PobrisiPopustePogodbe(tblPogodbePOGODBA_ID.AsInteger);
    dmAIPogodbe.VrniSIfro('POGODBA_ID',tblPogodbe['POGODBA_ID']);
  end
  else
    Abort;
end;

procedure TdmPogodbeOsnova.tblPogodbeBeforeCancel(DataSet: TDataSet);
begin
  if DataSet.State=dsInsert then begin
    dmAIPogodbe.VrniSifro('POGODBA_ID',tblPogodbe['POGODBA_ID']);
    frmPogPopust.PobrisiPopustePogodbe(tblPogodbePOGODBA_ID.AsInteger);
  end;
end;

end.
