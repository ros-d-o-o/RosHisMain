unit DataPrijava;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, Db, Wwdatsrc, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, 
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, 
  FireDAC.Comp.Client;

type
  TdmPrijave = class(TDataModule)
    tblPrijave: TFDQuery;
    tblPrijaveOBRAT_ID: TFloatField;
    tblPrijavePRIJAVA_ID: TFloatField;
    tblPrijaveGOST_ID: TFloatField;
    tblPrijaveSKUPINA_ID: TFloatField;
    tblPrijaveTIP_GOST_ID: TFloatField;
    tblPrijaveREZERVACIJA_ID: TFloatField;
    tblPrijavePOSTAVKA_ID: TFloatField;
    tblPrijaveDAT_PRI: TDateTimeField;
    tblPrijaveDAT_ODH: TDateTimeField;
    tblPrijaveTIP_OBROK_P: TStringField;
    tblPrijaveTIP_OBROK_O: TStringField;
    tblPrijaveALI_ZASEDA_LEZ: TStringField;
    tblPrijaveOSEBA_ID: TFloatField;
    tblPrijavePRIJAVLJEN: TStringField;
    tblPrijaveFIKSNA_CENA: TStringField;
    tblPrijaveTIP_PROGRAM_ID: TFloatField;
    tblPrijaveOPOMBA: TStringField;
    tblPrijaveDATUM_PRIHODA: TDateTimeField;
    tblPrijaveZAPORED_DT_ID: TFloatField;
    tblPrijaveTIP_PK_ID: TFloatField;
    tblPrijavePLACILO_ID: TFloatField;
    tblPrijaveDATUM_SPREMEMBE: TDateTimeField;
    tblPrijaveDATUM_ODHODA: TDateTimeField;
    dsPrijave: TwwDataSource;
    sqlDokument: TFDQuery;
    sqlDokumentTIP_PLACILO_ID: TFloatField;
    sqlDokumentTIP_PLACILO: TStringField;
    dsDokument: TDataSource;
    tblPrijavePRIPADNOST: TStringField;
    tblPrijaveNOSILEC_ID: TFloatField;
    tblPrijaveKK_1: TStringField;
    tblPrijaveKK_2: TStringField;
    tblPrijaveKK_VELJ: TStringField;
    tblPrijavePOGODBA_ID: TFloatField;
    tblPrijaveURA_Z: TFloatField;
    tblPrijaveURA_K: TFloatField;
    tblPrijaveURA_V: TFloatField;
    tblPrijaveREGTABLICA: TStringField;
    procedure dmPrijavaCreate(Sender: TObject);
    procedure tblPrijaveNewRecord(DataSet: TDataSet);
    procedure tblPrijaveBeforeCancel(DataSet: TDataSet);
    procedure tblPrijaveBeforeOpen(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmPrijave: TdmPrijave;

implementation

uses
  Globals, DataAIOsnovaSeqRCP, UnitListeREC, Global_params, DataSQL, AppGlob;

{$R *.DFM}

procedure TdmPrijave.dmPrijavaCreate(Sender: TObject);
begin
  TekocaPrijava := 0;
  tblPrijave.Open;

  if Prij_Dokument_prm then
    sqlDokument.Open;
end;

procedure TdmPrijave.tblPrijaveBeforeOpen(DataSet: TDataSet);
begin
  tblPrijave.ParamByName('TekocaP').Value:=TekocaPrijava;
end;

procedure TdmPrijave.tblPrijaveNewRecord(DataSet: TDataSet);
begin
  TekocaPrijava                      := dmAiOsnovaSeqRCP.NovaSifra('PRIJAVA_ID');
  TekocaPremestitev                  := 0;
  tblprijaveOBRAT_ID.asinteger       := Globals.TekociObrat;
  tblprijavePRIJAVA_ID.asinteger     := Tekocaprijava;
  tblprijaveGOST_ID.Value            := 0;
//  tblprijaveSKUPINA_ID.asinteger     := 0;
  if Recepcija_prm='PALACE' then
    tblprijaveTIP_GOST_ID.asinteger    := 0
  else
    tblprijaveTIP_GOST_ID.asinteger    := 1;
  tblprijaveTIP_PROGRAM_ID.asinteger := 0;
  tblprijaveTIP_PK_ID.asinteger := 0;

  if DefTG_prij_prm <> 0 then
    tblprijaveTIP_GOST_ID.asinteger := DefTG_prij_prm;
  if DefTP_prij_prm <> 0 then
    tblprijaveTIP_PROGRAM_ID.asinteger := DefTP_prij_prm;
  if DefPK_prij_prm <> 0 then
    tblprijaveTIP_PK_ID.asinteger := DefPK_prij_prm;

  tblprijaveREZERVACIJA_ID.asinteger := 0;
  tblprijavePOSTAVKA_ID.asinteger    := 0;
  DatumObracuna:=Trunc(DatumZadnjegaObracuna(Globals.TekociObrat));
  if DatumObracuna<date then begin
    tblprijaveDAT_PRI.value:=strtodatetime(datetostr(DatumObracuna)+'23:59:59');
    tblprijaveDAT_ODH.value            := date;
  end else begin
    tblprijaveDAT_PRI.value:=now;
    tblprijaveDAT_ODH.value            := date+1;
  end;
  tblprijaveDATUM_PRIHODA.value := now;
  tblPrijaveDATUM_SPREMEMBE.Value := tblprijaveDATUM_PRIHODA.value;
  tblPrijaveDATUM_ODHODA.Value := tblprijaveDAT_ODH.value + StrToTime('11:00:00');
  TekociPrihod := tblprijaveDAT_PRI.value;
  TekociOdhod := tblprijaveDAT_ODH.value;

  tblprijaveTIP_OBROK_P.asstring     := ZacetniObrok_prm{'K'};
  tblprijaveTIP_OBROK_O.asstring     := KoncniObrok_prm{'Z'};
  if DefaultZaseda_prm = 'D' then
    tblprijaveALI_ZASEDA_LEZ.asstring  := 'D'
  else
    tblprijaveALI_ZASEDA_LEZ.asstring  := 'N';
  tblprijaveOSEBA_ID.asinteger       := TekocaOseba;
// Igor 16.10.2013 >> ok
  if ObvezenProdajnik_prm OR PrikazInspektor_prm then
// Igor 16.10.2013 <<
    tblprijaveNOSILEC_ID.asinteger := 0
  else
    tblprijaveNOSILEC_ID.asinteger := tblprijaveOSEBA_ID.asinteger;

  tblprijavePRIJAVLJEN.asstring      := 'D';
  tblprijaveFIKSNA_CENA.asstring     := 'N';
end;

procedure TdmPrijave.tblPrijaveBeforeCancel(DataSet: TDataSet);
begin
  if DataSet.State = dsInsert then
    dmAiOsnovaseqRCP.VrniSifro('PRIJAVA_ID',TekocaPrijava);
end;

end.

