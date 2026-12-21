unit DataGlaveRezervacijOsnova;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, DB, 
  Wwtable;

const
  CrkeStatusa : string = 'NPAIUOZ';   { crke statusa rezervacij }

type
  TdmGlaveRezervacijOsnova = class(TDataModule)
    tblGlaveRezervacij: TwwTable;
    tblGlaveRezervacijREZERVACIJA_ID: TFloatField;
    tblGlaveRezervacijOBRAT_ID: TFloatField;
    tblGlaveRezervacijSTATUS: TStringField;
    tblGlaveRezervacijDAT_REZERVACIJA: TDateTimeField;
    tblGlaveRezervacijDAT_OPCIJA: TDateTimeField;
    tblGlaveRezervacijPARTNER_ID: TFloatField;
    tblGlaveRezervacijPOGODBA_ID: TFloatField;
    tblGlaveRezervacijNAZIV_OSEBA: TStringField;
    tblGlaveRezervacijNAS_ULICA: TStringField;
    tblGlaveRezervacijPOSTA_ID: TStringField;
    tblGlaveRezervacijNAS_POSTA: TStringField;
    tblGlaveRezervacijSPOL: TStringField;
    tblGlaveRezervacijOSEBA_ID: TFloatField;
    tblGlaveRezervacijZNE_PROVIZIJA1: TFloatField;
    tblGlaveRezervacijZNE_PROVIZIJA2: TFloatField;
    tblGlaveRezervacijNAC_OBRAC_PRO: TStringField;
    tblGlaveRezervacijDATUM_UPDATE: TDateTimeField;
    tblGlaveRezervacijTEL: TStringField;
    tblGlaveRezervacijFAX: TStringField;
    tblGlaveRezervacijEMAIL: TStringField;
    tblGlaveRezervacijZZZS_ZDRAV: TStringField;
    tblGlaveRezervacijSTAT_ZDRAV: TStringField;
    tblGlaveRezervacijOPIS_ZDRAV: TStringField;
    tblGlaveRezervacijPARTICIPAC: TStringField;
    tblGlaveRezervacijSTEVILO_DNI: TStringField;
    tblGlaveRezervacijDEL_FAKT_1: TStringField;
    tblGlaveRezervacijDEL_FAKT_2: TStringField;
    tblGlaveRezervacijDEL_FAKT_3: TStringField;
    tblGlaveRezervacijKONC_FAKT: TStringField;
    tblGlaveRezervacijDRZAVA_ID: TFloatField;
    tblGlaveRezervacijDOKUMENT: TStringField;
    tblGlaveRezervacijPLACILO_ID: TFloatField;
    tblGlaveRezervacijNAS_ZNAK: TStringField;
    tblGlaveRezervacijPROC_AVANS: TFloatField;
    tblGlaveRezervacijDAT_ZDRAVNIK: TDateTimeField;
    tblGlaveRezervacijNOSILEC_ID: TFloatField;
    tblGlaveRezervacijZNES_AVANS: TFloatField;
    tblGlaveRezervacijNAR_PARTNER_ID: TFloatField;
    tblGlaveRezervacijBARVA: TFloatField;
    tblGlaveRezervacijDAVCNASTEVILKA: TStringField;
    tblGlaveRezervacijOPOMBA: TMemoField;
    procedure tblGlaveRezervacijNewRecord(DataSet: TDataSet);
    procedure tblGlaveRezervacijBeforeDelete(DataSet: TDataSet);
    procedure dmGlaveRezervacijOsnovaCreate(Sender: TObject);
    procedure tblGlaveRezervacijBeforeCancel(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure PobrisiRezervacijo(Rezervacija:Integer);
    function NiPonudba:Boolean;
    function JePonudba(Stat:string):Boolean;
  end;

var
  dmGlaveRezervacijOsnova: TdmGlaveRezervacijOsnova;

implementation

uses
  DataDolocila, DataSobeRezervacije, DataStoritveRezervacije, DataAIRezervacije, 
  RecpGlob, Global_params, FormPogPopust, DataPlacilaRez, AppGlob;

{$R *.DFM}

procedure TdmGlaveRezervacijOsnova.tblGlaveRezervacijNewRecord(
  DataSet: TDataSet);
begin
  tblGlaveRezervacij['REZERVACIJA_ID'] := dmAIRezervacije.NovaSifra('REZERVACIJA_ID');
  if (Recepcija_prm = 'TERME_MB') OR (Recepcija_prm = 'KRKA_ZDR') OR (Recepcija_prm = 'HIT') OR
     (Recepcija_prm = 'LARIX') OR (Recepcija_prm = 'OLIMJE') OR (DefStatusRez_prm='P') then
    tblGlaveRezervacij['STATUS'] := 'P'
  else
    tblGlaveRezervacij['STATUS'] := 'N';
  if Recepcija_prm='CATEZ' then begin
    tblGlaveRezervacij['SPOL'] := ' ';
//    tblGlaveRezervacij['DRZAVA_ID'] := 0;
  end
  else begin
    tblGlaveRezervacij['SPOL'] := 'M';
    tblGlaveRezervacij['DRZAVA_ID'] := 1;
  end;
//  tblGlaveRezervacij['PARTNER_ID'] := 0;
  tblGlaveRezervacij['DAT_REZERVACIJA'] := Date;
  tblGlaveRezervacij['NAC_OBRAC_PRO'] := '0';
  tblGlaveRezervacij['OSEBA_ID'] := AppGlob.Uporabnik;
  tblGlaveRezervacij['NOSILEC_ID'] := tblGlaveRezervacijOSEBA_ID.AsInteger;
  if Recepcija_prm = 'CATEZ' then
    tblGlaveRezervacijPROC_AVANS.AsFloat := 20;
end;

procedure TdmGlaveRezervacijOsnova.tblGlaveRezervacijBeforeDelete(
  DataSet: TDataSet);
begin
  dmAIRezervacije.VrniSifro('REZERVACIJA_ID',tblGlaveRezervacij['REZERVACIJA_ID']);
  dmDolocila.PobrisiDolocilaRezervacije(tblGlaveRezervacij['REZERVACIJA_ID']);
  dmPlacilaRez.PobrisiPlacilaRezervacije(tblGlaveRezervacij['REZERVACIJA_ID']);
  frmPogPopust.PobrisiPopusteRezervacije(tblGlaveRezervacij['REZERVACIJA_ID']);
end;

procedure TdmGlaveRezervacijOsnova.dmGlaveRezervacijOsnovaCreate(
  Sender: TObject);
begin
  tblGlaveRezervacij.AfterPost := dmRecpGlob.CommitAfterPost; { doda Commit za vsaki post }
  tblGlaveRezervacij.Active := True;
  if UporabiDrugoTabeloZaAI then
    begin
      tblGlaveRezervacij.Last;
      if not tblGlaveRezervacij.BOF then
        dmAIRezervacije.PreveriSifro('REZERVACIJA_ID',tblGlaveRezervacij['REZERVACIJA_ID']);
    end;

  if (Recepcija_prm='LARIX') then
    CrkeStatusa := 'NPAIUOZ'   { crke statusa rezervacij }
  else if (Recepcija_prm='PALACE') then
    CrkeStatusa := 'NPAIUVZ'   { crke statusa rezervacij }
  else
    CrkeStatusa := 'NPAIUZ';   { crke statusa rezervacij }
end;

function TdmGlaveRezervacijOsnova.NiPonudba:Boolean;
begin
  Result := (tblGlaveRezervacijSTATUS.AsString<>'U') AND (tblGlaveRezervacijSTATUS.AsString<>'V');
end;

function TdmGlaveRezervacijOsnova.JePonudba(Stat:string):Boolean;
begin
  Result := (stat='U') OR (stat='V');
end;

procedure TdmGlaveRezervacijOsnova.tblGlaveRezervacijBeforeCancel(
  DataSet: TDataSet);
begin
  if DataSet.State=dsInsert then begin
    dmAIRezervacije.VrniSifro('REZERVACIJA_ID',tblGlaveRezervacij['REZERVACIJA_ID']);
    frmPogPopust.PobrisiPopusteRezervacije(tblGlaveRezervacij['REZERVACIJA_ID']);
  end;
end;

procedure TdmGlaveRezervacijOsnova.PobrisiRezervacijo(Rezervacija:Integer);
begin
  with dmGlaveRezervacijOsnova do
    if tblGlaveRezervacij.Locate('REZERVACIJA_ID',Rezervacija,[]) then
      tblGlaveRezervacij.Delete;
end;

end.
