unit DataCenikOdbitek;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, Db, 
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmCenikOdbitek = class(TDataModule)
    sqlCenikOdbitek: TFDQuery;
    dsCenikOdbitek: TDataSource;
    sqlCenikOdbitekVRSTA: TStringField;
    sqlCenikOdbitekSTORITEV_ID: TFloatField;
    sqlCenikOdbitekNAZIV: TStringField;
    sqlCenikOdbitekOZNAKA_1: TStringField;
    sqlCenikOdbitekCENA1_1: TFloatField;
    sqlCenikOdbitekCENA2_1: TFloatField;
    sqlCenikOdbitekOZNAKA_2: TStringField;
    sqlCenikOdbitekCENA1_2: TFloatField;
    sqlCenikOdbitekCENA2_2: TFloatField;
    sqlCenikOdbitekOZNAKA_3: TStringField;
    sqlCenikOdbitekCENA1_3: TFloatField;
    sqlCenikOdbitekCENA2_3: TFloatField;
    sqlCeneOdbitek: TFDQuery;
    dsCeneOdbitek: TDataSource;
    sqlCeneOdbitekOBRAT_ID: TFloatField;
    sqlCeneOdbitekDAT_VELJ_OD: TDateTimeField;
    sqlCeneOdbitekVRSTA_STORITVE: TFloatField;
    sqlCeneOdbitekSTORITEV_ID: TFloatField;
    sqlCeneOdbitekVALUTA_ID: TFloatField;
    sqlCeneOdbitekCENA1: TFloatField;
    sqlCeneOdbitekCENA2: TFloatField;
    sqlCenikOdbitekVRSTA_STORITVE: TFloatField;
    sqlCeneOdbitekValuta: TStringField;
    procedure sqlCeneOdbitekCalcFields(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
    TekociObrat : Integer;
    TekociDatum : TDateTime;
    function StoritevZeObstaja(Vrsta,Sifra : integer) : boolean;
    function DatumZeObstaja(Dat : TDateTime) : boolean;
    procedure PobrisiCenik(Obrat : integer; Datum : TDateTime);
    procedure PobrisiStoritevCenika(Obrat : integer; Datum : TDateTime; Vrsta,Sifra : Integer);
  end;

var
  dmCenikOdbitek: TdmCenikOdbitek;

implementation

uses
  DataSQL, AppGlob, DataValute;

{$R *.DFM}


function TdmCenikOdbitek.StoritevZeObstaja(Vrsta,Sifra : integer) : boolean;
begin
  Result := false;
  try
    dmSQL.Query('select STORITEV_ID from CENIK_ODBITEK ' +
                 'where VRSTA_STORITVE='+IntToStr(Vrsta) +
                  ' and STORITEV_ID='+IntToStr(Sifra) +
                  ' and OBRAT_ID='+IntToStr(TekociObrat) +
                  ' and DAT_VELJ_OD='+FormatSQLDate(TekociDatum), 'dbRecepc');

    if not dmSQL.Prazno then
      Result := dmSQL.SQL.FieldByName('STORITEV_ID').AsInteger = Sifra;
  except
  end;
end;

procedure TdmCenikOdbitek.PobrisiCenik(Obrat : integer; Datum : TDateTime);
begin
  try
    dmSQL.Exec('delete from CENIK_ODBITEK ' +
                'where OBRAT_ID='+IntToStr(Obrat) +
                 ' and DAT_VELJ_OD='+FormatSQLDate(Datum), 'dbRecepc');
  except
  end;
end;

procedure TdmCenikOdbitek.PobrisiStoritevCenika(Obrat : integer; Datum : TDateTime; Vrsta,Sifra : Integer);
begin
  try
    dmSQL.Exec('delete from CENIK_ODBITEK ' +
                'where OBRAT_ID='+IntToStr(Obrat) +
                 ' and DAT_VELJ_OD='+FormatSQLDate(Datum) +
                 ' and VRSTA_STORITVE='+IntToStr(Vrsta) +
                 ' and STORITEV_ID='+IntToStr(Sifra), 'dbRecepc');
  except
  end;
end;

function TdmCenikOdbitek.DatumZeObstaja(Dat : TDateTime) : boolean;
begin
  Result := false;
  try
    dmSQL.Query('select DAT_VELJ_OD from CENIK_ODBITEK ' +
                 'where OBRAT_ID='+IntToStr(TekociObrat) +
                  ' and DAT_VELJ_OD='+FormatSQLDate(Dat), 'dbRecepc');

    if not dmSQL.Prazno then
      Result := dmSQL.SQL.FieldByName('DAT_VELJ_OD').AsDateTime = Dat;
  except
  end;
end;

procedure TdmCenikOdbitek.sqlCeneOdbitekCalcFields(DataSet: TDataSet);
begin
  sqlCeneOdbitekValuta.AsString := dmValute.ImeValute(sqlCeneOdbitekVALUTA_ID.AsInteger);
end;

{ OLD - sqlCenikOdbitek.SQL.Text

SELECT S.VRSTA,S.VRSTA_STORITVE,S.STORITEV_ID,S.NAZIV,
       S.OZNAKA OZNAKA_1,S.CENA1 CENA1_1,S.CENA2 CENA2_1,
       E.OZNAKA OZNAKA_2,E.CENA1 CENA1_2,E.CENA2 CENA2_2,
       O.OZNAKA OZNAKA_3,O.CENA1 CENA1_3,O.CENA2 CENA2_3
from
(
select VRSTA_STORITVE.NAZIV as VRSTA,STORITEV.VRSTA_STORITVE,STORITEV.STORITEV_ID,STORITEV.NAZIV,
       VALUTA.OZNAKA,CENIK_ODBITEK.CENA1,CENIK_ODBITEK.CENA2
from CENIK_ODBITEK,VRSTA_STORITVE,STORITEV,VALUTA
where CENIK_ODBITEK.VRSTA_STORITVE=VRSTA_STORITVE.VRSTA_STORITVE
  and CENIK_ODBITEK.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE
  and CENIK_ODBITEK.STORITEV_ID=STORITEV.STORITEV_ID
  and CENIK_ODBITEK.VALUTA_ID=VALUTA.VALUTA_ID
  and CENIK_ODBITEK.OBRAT_ID=:Obrat
  and CENIK_ODBITEK.DAT_VELJ_OD=:Datum
  and CENIK_ODBITEK.VALUTA_ID=705
) S,
(
select VRSTA_STORITVE.NAZIV as VRSTA,STORITEV.VRSTA_STORITVE,STORITEV.STORITEV_ID,STORITEV.NAZIV,
       VALUTA.OZNAKA,CENIK_ODBITEK.CENA1,CENIK_ODBITEK.CENA2
from CENIK_ODBITEK,VRSTA_STORITVE,STORITEV,VALUTA
where CENIK_ODBITEK.VRSTA_STORITVE=VRSTA_STORITVE.VRSTA_STORITVE
  and CENIK_ODBITEK.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE
  and CENIK_ODBITEK.STORITEV_ID=STORITEV.STORITEV_ID
  and CENIK_ODBITEK.VALUTA_ID=VALUTA.VALUTA_ID
  and CENIK_ODBITEK.OBRAT_ID=:Obrat
  and CENIK_ODBITEK.DAT_VELJ_OD=:Datum
  and CENIK_ODBITEK.VALUTA_ID=978
) E,
(
select VRSTA_STORITVE.NAZIV as VRSTA,STORITEV.VRSTA_STORITVE,STORITEV.STORITEV_ID,STORITEV.NAZIV,
       VALUTA.OZNAKA,CENIK_ODBITEK.CENA1,CENIK_ODBITEK.CENA2
from CENIK_ODBITEK,VRSTA_STORITVE,STORITEV,VALUTA
where CENIK_ODBITEK.VRSTA_STORITVE=VRSTA_STORITVE.VRSTA_STORITVE
  and CENIK_ODBITEK.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE
  and CENIK_ODBITEK.STORITEV_ID=STORITEV.STORITEV_ID
  and CENIK_ODBITEK.VALUTA_ID=VALUTA.VALUTA_ID
  and CENIK_ODBITEK.OBRAT_ID=:Obrat
  and CENIK_ODBITEK.DAT_VELJ_OD=:Datum
  and CENIK_ODBITEK.VALUTA_ID not in (705,978)
) O
where S.VRSTA=E.VRSTA(+)
  and S.VRSTA_STORITVE=E.VRSTA_STORITVE(+)
  and S.STORITEV_ID=E.STORITEV_ID(+)
  and S.VRSTA=O.VRSTA(+)
  and S.VRSTA_STORITVE=O.VRSTA_STORITVE(+)
  and S.STORITEV_ID=O.STORITEV_ID(+)
}

end.
