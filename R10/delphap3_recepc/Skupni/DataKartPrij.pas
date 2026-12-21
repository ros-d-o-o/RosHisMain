unit DataKartPrij;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, Db, 
  wwidlg, Wwquery, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  vcl.wwDialog;

type
  TdmKartPrij = class(TDataModule)
    sqlKartPrij: TFDQuery;
    dsKartPrij: TDataSource;
    sqlKartPrijKART_AI: TFloatField;
    sqlKartPrijTIP_KART: TStringField;
    sqlKartPrijOBRAT_ID: TFloatField;
    sqlKartPrijPRIJAVA_ID: TFloatField;
    sqlKartPrijPLACNIK_ID: TFloatField;
    sqlKartPrijIMEGOSTA: TStringField;
    sqlKartPrijPROSTOR_ID: TFloatField;
    sqlKartPrijST_KARTICE: TStringField;
    sqlKartPrijDAT_PRI: TDateTimeField;
    sqlKartPrijDAT_ODH: TDateTimeField;
    sqlKartPrijNAZIVSTORITVE: TStringField;
    sqlKartPrijCENIK_AI: TFloatField;
    sqlKartPrijNazivObrata: TStringField;
    ListaGostovKartPrij: TwwLookupDialog;
    sqlKartPrij_gosti: TFDQuery;
    sqlKartPrij_gostiKART_AI: TFloatField;
    sqlKartPrij_gostiTIP_KART: TStringField;
    sqlKartPrij_gostiOBRAT_ID: TFloatField;
    sqlKartPrij_gostiPRIJAVA_ID: TFloatField;
    sqlKartPrij_gostiPLACNIK_ID: TFloatField;
    sqlKartPrij_gostiIMEGOSTA: TStringField;
    sqlKartPrij_gostiPROSTOR_ID: TFloatField;
    sqlKartPrij_gostiST_KARTICE: TStringField;
    sqlKartPrij_gostiDAT_PRI: TDateTimeField;
    sqlKartPrij_gostiDAT_ODH: TDateTimeField;
    sqlKartPrij_gostiNAZIVSTORITVE: TStringField;
    sqlKartPrij_gostiCENIK_AI: TFloatField;
    sqlKartPrij_gostiNazivObrata: TStringField;
    procedure sqlKartPrijCalcFields(DataSet: TDataSet);
    procedure sqlKartPrij_gostiCalcFields(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmKartPrij: TdmKartPrij;

  function IzbiraPrijavePrekoGosta(var Prijava_id,Obrat_id : LongInt) : boolean;

  function VpisStoritveGostuOK(Prijava,Obrat,Vrsta,Storitev : LongInt;
                               CenaStor : Double;
                               Racun,Izvor : LongInt) : boolean;

implementation

uses
  DataSQL;

{$R *.DFM}

function NazivObrata(Sifra : LongInt) : string;
begin
  Result := '';
  try
    dmSQL.Query('select NAZIV from STR_MESTO where STR_MESTO_ID='+IntToStr(Sifra), 'dbRecepc');
    if not dmSQL.Prazno then
      Result := dmSQL.SQL.FieldByName('NAZIV').AsString;
  except
  end;
end;

procedure TdmKartPrij.sqlKartPrijCalcFields(DataSet: TDataSet);
begin
  sqlKartPrij['NazivObrata'] := NazivObrata(sqlKartPrijOBRAT_ID.AsInteger);
end;

procedure TdmKartPrij.sqlKartPrij_gostiCalcFields(DataSet: TDataSet);
begin
  sqlKartPrij_gosti['NazivObrata'] := NazivObrata(sqlKartPrij_gostiOBRAT_ID.AsInteger);
end;


function IzbiraPrijavePrekoGosta(var Prijava_id,Obrat_id : LongInt) : boolean;
begin
  Result := false;
  Prijava_id := 0;
  Obrat_id := 0;

  with dmKartPrij do begin
    sqlKartPrij_gosti.Close;
    sqlKartPrij_gosti.paramByName('TipK').AsString:='R';
    sqlKartPrij_gosti.Open;

    if ListaGostovKartPrij.Execute AND (sqlKartPrij_gostiPRIJAVA_ID.AsInteger<>0) then begin
      Result := true;
      Prijava_id := sqlKartPrij_gostiPRIJAVA_ID.AsInteger;
      Obrat_id := sqlKartPrij_gostiOBRAT_ID.AsInteger;
    end;
  end;
end;

{-----------------------------------------------------------------}

function VpisStoritveGostuOK(Prijava,Obrat,Vrsta,Storitev : LongInt;
                             CenaStor : Double;
                             Racun,Izvor : LongInt) : boolean;
var
  Pozicija,ObracStor : LongInt;
  DatumUraStr,CenaStor_str : string;

  function NovaPozicija  : Integer;
  begin
    Result := 1;
    dmSQL.Query('select Max(PREMESTITEV_ID) as POZICIJA from PREMESTITEV'+
                ' where PRIJAVA_ID='+IntToStr(Prijava), 'dbRecepc');

    if (not dmSQL.Prazno) AND
       (dmSQL.SQL.FieldByName('POZICIJA').AsInteger<>0) then
      Result := dmSQL.SQL.FieldByName('POZICIJA').AsInteger + 1;
  end;

  function NacinObracunaStoritve : LongInt;
  begin
    Result := 0;
    dmSQL.Query('select TIP_GOST.NAC_OBR_STORITEV from TIP_GOST,PRIJAVA'+
                ' where TIP_GOST.TIP_GOST_ID = PRIJAVA.TIP_GOST_ID'+
                  ' and PRIJAVA.OBRAT_ID = '+IntToStr(Obrat)+
                  ' and PRIJAVA.PRIJAVA_ID = '+IntToStr(Prijava), 'dbRecepc');

    if (not dmSQL.Prazno) then
      Result := dmSQL.SQL.FieldByName('NAC_OBR_STORITEV').AsInteger;
  end;

begin
  Result := false;

  try
    DateTimeToString(DatumUraStr, 'dd.mm.yyyy hh:nn:ss' , Now);
    str(CenaStor:13:2,CenaStor_str);
    ObracStor := NacinObracunaStoritve;
    Pozicija := NovaPozicija;

    dmSQL.Exec('insert into PREMESTITEV '+
               '(PRIJAVA_ID,PREMESTITEV_ID,OBRAT_ID,STATUS,PRIJAVLJEN,IZPIS_DANE,NAC_OBR_STORITEV,'+
                'DAT_ZAC,DAT_KON,VRSTA_PROSTORA,VRSTA_STORITVE,STORITEV_ID,CENIK_AI,'+
                'KOLICINA,VALUTA_ID,CENA_SIT,CENA_VLT,POGODBA_ID,OSEBA_ID) '+
               'values ('+IntToStr(Prijava)+','+
                          IntToStr(Pozicija)+','+
                          IntToStr(Obrat)+','+
                          #39+'N'+#39+',' + #39+'D'+#39+',' + '0' +','+
                          IntToStr(ObracStor)+','+
                         'To_Date('+#39 +DatumUraStr+ #39+','+#39+'DD.MM.YYYY HH24:MI:SS'+#39+')' +','+
                         'To_Date('+#39 +DatumUraStr+ #39+','+#39+'DD.MM.YYYY HH24:MI:SS'+#39+')' +','+
                         '0' +','+
                          IntToStr(Vrsta)+','+
                          IntToStr(Storitev)+','+
                         '0' +','+
                         '1' +','+
                         '705' +','+
                          CenaStor_str+','+
                         '0' +','+
                          IntToStr(Racun)+','+
                          IntToStr(Izvor)+')', 'dbRecepc');
    Result := true;
  except
  end;
end;

end.
