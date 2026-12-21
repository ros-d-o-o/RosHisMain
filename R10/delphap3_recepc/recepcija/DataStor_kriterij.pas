unit DataStor_kriterij;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, Db, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmStor_kriterij = class(TDataModule)
    sqlSkupKriterij: TFDQuery;
    sqlSkupKriterijSKUPINA_ID: TFloatField;
    sqlSkupKriterijNAZIV: TStringField;
    dsSkupKriterij: TDataSource;
    sqlKriteriji: TFDQuery;
    dsKriteriji: TDataSource;
    sqlKriterijiSKUPINA_ID: TFloatField;
    sqlKriterijiKRITERIJ_ID: TFloatField;
    sqlKriterijiNAZIV: TStringField;
    sqlKriterijiSTR_MESTO_ID: TFloatField;
    sqlKriterijiKONTO_ID: TStringField;
    sqlKriterijiPROMET_DA_NE: TStringField;
    sqlKriterijiOBRAT_ID: TFloatField;
    sqlListaKrit: TFDQuery;
    dsListaKrit: TDataSource;
    sqlListaKritKRITERIJ_ID: TFloatField;
    sqlListaKritNAZIV: TStringField;
    sqlKriterijiNazivObrata: TStringField;
    sqlKriterijiFAKTOR: TFloatField;
    sqlKriterijiFAKTOR_V: TFloatField;
    sqlKriterijiMATERIAL_ID: TStringField;
    procedure sqlKriterijiNewRecord(DataSet: TDataSet);
    procedure sqlKriterijiAfterPost(DataSet: TDataSet);
    procedure dmStor_kriterijCreate(Sender: TObject);
    procedure sqlKriterijiBeforePost(DataSet: TDataSet);
    procedure sqlKriterijiKRITERIJ_IDChange(Sender: TField);
    procedure sqlKriterijiCalcFields(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
    Obrat : Integer;
    function NazivKriterija(Skupina,Kriterij : Integer) : string;
  end;

var
  dmStor_kriterij: TdmStor_kriterij;

implementation

uses
  DataSQL, DataStoritve, AppGlob, Global_params, RecpGlob, UnitListeREC;

{$R *.DFM}

function TdmStor_kriterij.NazivKriterija(Skupina,Kriterij : Integer) : string;
begin
  Result := '';
  if Kriterij<>0 then
    try
      dmSQL.Query('select NAZIV from storitev_kriterij ' +
                   'where SKUPINA_ID='+IntToStr(Skupina) +
                    ' and KRITERIJ_ID='+IntToStr(Kriterij), 'dbRecepc');

      if not dmSQL.Prazno then
        Result := dmSQL.SQL.FieldByName('NAZIV').AsString;
    except
    end;
end;


procedure TdmStor_kriterij.sqlKriterijiNewRecord(DataSet: TDataSet);
begin
  sqlKriteriji['SKUPINA_ID'] := dmStoritve.TekociKrit;
  sqlKriteriji['PROMET_DA_NE'] := 'D';
  if KriterijPoObr_prm then
    sqlKriteriji['OBRAT_ID'] := Obrat
  else
    sqlKriteriji['OBRAT_ID'] := 0;
end;

procedure TdmStor_kriterij.sqlKriterijiAfterPost(DataSet: TDataSet);
var
  K_id : Integer;
begin
  K_id := sqlKriterijiKRITERIJ_ID.AsInteger;
  sqlKriteriji.Close;
  sqlKriteriji.Open;
  sqlKriteriji.Locate('KRITERIJ_ID',K_id,[]);
end;

procedure TdmStor_kriterij.dmStor_kriterijCreate(Sender: TObject);
begin
{  try
    IF MSSQL THEN
       dmSql.exec('ALTER TABLE STORITEV_KRITERIJ ADD KONTO_ID VARCHAR(7),PROMET_DA_NE  VARCHAR (2)','DBRECEPC')
    ELSE
       dmSql.exec('ALTER TABLE STORITEV_KRITERIJ ADD (KONTO_ID VARCHAR2(7),PROMET_DA_NE  VARCHAR2 (2))','DBRECEPC');
  EXCEPT
  END;
 }
end;

procedure TdmStor_kriterij.sqlKriterijiBeforePost(DataSet: TDataSet);

  function ZapisOK : boolean;
  begin
    Result := true;

    try
      dmSQL.Query('select * from storitev_kriterij ' +
                   'where SKUPINA_ID='+IntToStr(sqlKriterijiSKUPINA_ID.AsInteger) +
                    ' and KRITERIJ_ID='+IntToStr(sqlKriterijiKRITERIJ_ID.AsInteger) +
                    ' and (OBRAT_ID=0 OR OBRAT_ID='+IntToStr(sqlKriterijiOBRAT_ID.AsInteger) +
                    '  OR (OBRAT_ID<>0 AND 0='+IntToStr(sqlKriterijiOBRAT_ID.AsInteger) +'))', 'dbRecepc');

      Result := dmSQL.Prazno;

      if not Result then
        SplosnaNapaka('Kriterij je že podan !')
    except
    end;
  end;

begin
  if not KriterijPoObr_prm then
    sqlKriteriji['OBRAT_ID'] := 0;

  {if ((sqlKriterijiOBRAT_ID.AsInteger <> RecpGlob.TekociObrat) AND
      (sqlKriterijiOBRAT_ID.AsInteger <> 0) AND
      (sqlKriterijiNazivObrata.AsString=''))
      OR}

  if (sqlKriteriji['OBRAT_ID'] = null) {OR
     (sqlKriterijiNazivObrata.AsString='')} then begin
    if KriterijPoObr_prm then
      sqlKriteriji['OBRAT_ID'] := Obrat
    else
      sqlKriteriji['OBRAT_ID'] := 0;
  end;

  if (DataSet.State = dsInsert) AND (not ZapisOK) then begin
    DataSet.Cancel;
    Abort;
  end;
end;

procedure TdmStor_kriterij.sqlKriterijiKRITERIJ_IDChange(Sender: TField);
begin
  try
    dmSQL.Query('select NAZIV from storitev_kriterij ' +
                 'where SKUPINA_ID='+IntToStr(sqlKriterijiSKUPINA_ID.AsInteger) +
                  ' and KRITERIJ_ID='+IntToStr(sqlKriterijiKRITERIJ_ID.AsInteger) +
                  ' and OBRAT_ID<>'+IntToStr(sqlKriterijiOBRAT_ID.AsInteger), 'dbRecepc');

    if not dmSQL.Prazno then
      sqlKriterijiNAZIV.AsString := dmSQL.SQL.FieldByName('NAZIV').AsString;
  except
  end;
end;

procedure TdmStor_kriterij.sqlKriterijiCalcFields(DataSet: TDataSet);
begin
  if sqlKriterijiOBRAT_ID.AsInteger <> 0 then begin
    sqlKriterijiNazivObrata.AsString := NazivSTR_MEST(sqlKriterijiOBRAT_ID.AsInteger);
    if sqlKriterijiNazivObrata.AsString='' then
      sqlKriterijiOBRAT_ID.AsInteger := 0;
  end;
end;

end.
