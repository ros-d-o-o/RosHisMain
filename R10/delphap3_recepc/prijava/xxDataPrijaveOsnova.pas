unit DataPrijaveOsnova;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataOsnova, Db, Wwtable;

type
  TdmPrijaveOsnova = class(TdmOsnova)
    tblPrijave: TwwTable;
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
    procedure tblPrijaveNewRecord(DataSet: TDataSet);
    procedure tblPrijaveBeforeCancel(DataSet: TDataSet);
    procedure dmOsnovaCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmPrijaveOsnova: TdmPrijaveOsnova;

implementation

uses
  Globals, DataAIOsnovaSeqRCP, UnitListeREC, Global_params, DataSQL, AppGlob;

{$R *.DFM}

procedure TdmPrijaveOsnova.tblPrijaveNewRecord(DataSet: TDataSet);
begin
  inherited;
  TekocaPrijava                      := dmAiOsnovaSeqRCP.NovaSifra('PRIJAVA_ID');
  TekocaPremestitev                  := 0;
  tblprijaveOBRAT_ID.asinteger       := TekociObrat;
  tblprijavePRIJAVA_ID.asinteger     := Tekocaprijava;
  tblprijaveGOST_ID.Value            := 0;
//  tblprijaveSKUPINA_ID.asinteger     := 0;
  tblprijaveTIP_GOST_ID.asinteger    := 1;
  tblprijaveTIP_PROGRAM_ID.asinteger := 0;
  tblprijaveTIP_PK_ID.asinteger := 0;
  tblprijaveREZERVACIJA_ID.asinteger := 0;
  tblprijavePOSTAVKA_ID.asinteger    := 0;
  DatumObracuna:=Trunc(DatumZadnjegaObracuna(Tekociobrat));
  if DatumObracuna<date then begin
    tblprijaveDAT_PRI.value:=strtodatetime(datetostr(DatumObracuna)+'23:59:59');
    tblprijaveDAT_ODH.value            := date;
  end else begin
    tblprijaveDAT_PRI.value:=now;
    tblprijaveDAT_ODH.value            := date+1;
  end;
  tblprijaveDATUM_PRIHODA.value := now;
  tblPrijaveDATUM_SPREMEMBE.Value := tblprijaveDATUM_PRIHODA.value;
  tblPrijaveDATUM_ODHODA.Value := tblprijaveDAT_ODH.value;
  TekociPrihod := tblprijaveDAT_PRI.value;
  TekociOdhod := tblprijaveDAT_ODH.value;

  tblprijaveTIP_OBROK_P.asstring     := ZacetniObrok_prm{'K'};
  tblprijaveTIP_OBROK_O.asstring     := 'Z';
  if DefaultZaseda_prm = 'D' then
    tblprijaveALI_ZASEDA_LEZ.asstring  := 'D'
  else
    tblprijaveALI_ZASEDA_LEZ.asstring  := 'N';
  tblprijaveOSEBA_ID.asinteger       := TekocaOseba;
  tblprijavePRIJAVLJEN.asstring      := 'D';
  tblprijaveFIKSNA_CENA.asstring     := 'N';

//  DlgPrijave.Cas_pri.text:=timetostr(time);
end;

procedure TdmPrijaveOsnova.tblPrijaveBeforeCancel(DataSet: TDataSet);
begin
  inherited;
  if DataSet.State = dsInsert then
    dmAiOsnovaseqRCP.VrniSifro('PRIJAVA_ID',TekocaPrijava);
end;

procedure TdmPrijaveOsnova.dmOsnovaCreate(Sender: TObject);
begin
{  try
    dmSql.Query('SELECT DIETA FROM PRIJAVA_OBROKI','DBRECEPC');
    if not dmSQL.PRAZNO THEN Begin
      inherited;
      EXIT;
    end;
  except
  end;

  TRY
    if oracle then
      dmsql.exec('ALTER TABLE PRIJAVA_OBROKI ADD (DIETA varchar2(1) null, FLAMBE varchar2(1) null)','DBRECEPC');
    if MSSQL then
      dmsql.exec('ALTER TABLE PRIJAVA_OBROKI ADD DIETA varchar(1) null, FLAMBE varchar(1) null','DBRECEPC');
  except
  end;      }

  inherited;
end;

end.
