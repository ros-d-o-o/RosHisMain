unit DataKartPrij;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, Db, 
  wwidlg, Wwquery, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

Const
TekociObrat=1;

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
    SQL: TFDQuery;
    procedure sqlKartPrijCalcFields(DataSet: TDataSet);
    procedure sqlKartPrij_gostiCalcFields(DataSet: TDataSet);
    procedure dmKartPrijCreate(Sender: TObject);
  private
    { Private declarations }
    st:string;
    procedure Exec(const SQLStavek,DBName:string);
    { Query brez rezultata }
    procedure Query(const SQLStavek,DBName:string);
    { Query z rezultatom }
    function Prazno:Boolean;
    { Vrne true, ce je rezultat querya prazen }
  public
    { Public declarations }
    StKartice : string;
    Kart_ai : LongInt;
    ObdelamVingCard : boolean;

    Function InsertKartica(Tip:String;Znesek:Double;Vo:Integer):Boolean;
    {Tip - tip kartice "I", Znesek = saldo in zac_saldo, Vo : 1-Write pisalec}
    Function UpdateSaldoKartica(Stevilka:String;Zac_saldo:Double;Znesek:Double):Boolean;
    Function DeleteKartica(Stevilka:String):Boolean;
    Function CheckKartica(Stevilka:String):Double;
  end;

var
  dmKartPrij: TdmKartPrij;

  function IzbiraPrijavePrekoGosta(var Prijava_id,Obrat_id : LongInt) : boolean;

  function VpisStoritveGostuOK(Prijava,Obrat,Vrsta,Storitev : LongInt;
                               CenaStor : Double;
                               Racun,Izvor : LongInt) : boolean;

  function VpisGostaKartPrijOK(Obrat,Prijava,Placnik,Soba,CenikAi : LongInt;
                               {Tip_K,}ImeGosta,ImeStor : string;
                               DatumOd,DatumDo : TDateTime) : boolean;
  function SpremeniGostaKartPrijOK(Obrat,Prijava,Placnik,Soba_old,Soba_new,CenikAi : LongInt;
                                   {Tip_K,}ImeGosta,ImeStor : string;
                                   DatumOd,DatumDo : TDateTime) : boolean;

  function BrisiGostaKartPrijOK(Prijava : LongInt) : boolean;



implementation

uses
  DataAutoincKP, VingCard;

{$R *.DFM}

procedure TdmKartPrij.Exec(const SQLStavek,DBName:string);
{ Query brez rezultata }
begin
  SQL.SQL.Text := SQLStavek;  { zapre in uprepare }
  SQL.ConnectionName := DBName;
  SQL.UpdateOptions.RequestLive := False;
  SQL.ExecSQL;
end;

procedure TdmKartPrij.Query(const SQLStavek,DBName:string);
{ Query z rezultatom }
begin
  SQL.SQL.Text := SQLStavek;  { zapre in uprepare }
  SQL.ConnectionName := DBName;
  SQL.UpdateOptions.RequestLive := False;
  SQL.Open;
end;

function TdmKartPrij.Prazno:Boolean;
{ Vrne true, ce je rezultat querya prazen }
begin
  Result := SQL.EOF and SQL.BOF;
end;



function NazivObrata(Sifra : LongInt) : string;
begin
  Result := '';
  try
    dmKartPrij.Query('select NAZIV from STR_MESTO where STR_MESTO_ID='+IntToStr(Sifra), 'DBRECEPC');
    if not dmKartPrij.Prazno then
      Result := dmKartPrij.SQL.FieldByName('NAZIV').AsString;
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
    dmKartPrij.Query('select Max(PREMESTITEV_ID) as POZICIJA from PREMESTITEV'+
                ' where PRIJAVA_ID='+IntToStr(Prijava), 'DBRECEPC');

    if (not dmKartPrij.Prazno) AND
       (dmKartPrij.SQL.FieldByName('POZICIJA').AsInteger<>0) then
      Result := dmKartPrij.SQL.FieldByName('POZICIJA').AsInteger + 1;
  end;

  function NacinObracunaStoritve : LongInt;
  begin
    Result := 0;
    dmKartPrij.Query('select TIP_GOST.NAC_OBR_STORITEV from TIP_GOST,PRIJAVA'+
                ' where TIP_GOST.TIP_GOST_ID = PRIJAVA.TIP_GOST_ID'+
                  ' and PRIJAVA.OBRAT_ID = '+IntToStr(Obrat)+
                  ' and PRIJAVA.PRIJAVA_ID = '+IntToStr(Prijava), 'DBRECEPC');

    if (not dmKartPrij.Prazno) then
      Result := dmKartPrij.SQL.FieldByName('NAC_OBR_STORITEV').AsInteger;
  end;

begin
  Result := false;

  try
    DateTimeToString(DatumUraStr, 'dd.mm.yyyy hh:nn:ss' , Now);
    str(CenaStor:13:2,CenaStor_str);
    ObracStor := NacinObracunaStoritve;
    Pozicija := NovaPozicija;

    dmKartPrij.Exec('insert into PREMESTITEV '+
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
                          IntToStr(Izvor)+')', 'DBRECEPC');
    Result := true;
  except
  end;
end;
(* marjan 07.05.98

manjka :
1.autoinc - sequence   ok
2.tvorjenje številke kartice iz sekvence ok
3. funkcije pisanja in èitanja kartic wingcard
4. funkcije pisanja in èitanja kartic int.plaè.sredstvo ok


Drop Table KartPrij;


/* ---------------------------------------------------- */
/*                        K A R T P R I J		*/
/* ---------------------------------------------------- */


Create Table KartPrij
 ( Kart_ai			number( 7 )			not null,
   Tip_kart			varchar2( 1 )			null,
   Obrat_Id			number( 7 )			null,
   Prijava_Id			number( 7 )			null,
   Placnik_id			number( 7 )			null,
   ImeGosta 			varchar2( 50 )			null,
   Prostor_id			number( 7 )			null,
   St_kartice			varchar2( 20 )			null,
   Dat_pri			date				null,
   Dat_odh			date				null,
   NazivStoritve		varchar2( 30 )			null,
   Cenik_ai			number( 7 )			null,
   Zac_saldo                    number( 14,2 )			null,
   Saldo			number( 14,2 )			null) tablespace &tabele;


create unique index IN00_KartPrij on KartPrij
 ( Kart_ai ) tablespace &indeksi;

create index IN01_KartPrij on KartPrij
 ( Tip_kart, Prostor_id ) tablespace &indeksi;

create index IN02_KartPrij on KartPrij
 ( Tip_kart, ImeGosta ) tablespace &indeksi;

create index IN03_KartPrij on KartPrij
 ( St_kartice ) tablespace &indeksi;

create index IN04_KartPrij on KartPrij
 ( Prijava_id ) tablespace &indeksi;

*)
{-----------------------------------------------------------------}

function VpisGostaKartPrijOK(Obrat,Prijava,Placnik,Soba,CenikAi : LongInt;
                             {Tip_K,}ImeGosta,ImeStor : string;
                             DatumOd,DatumDo : TDateTime) : boolean;
begin
  Result := false;
  try
    dmKartPrij.Kart_ai:= dmAIKartPrij.NovaSifra('KART_AI');
    dmKartPrij.StKartice:= IntToStr(dmKartPrij.Kart_ai);

    dmKartPrij.Exec('insert into KARTPRIJ '+
               '(KART_AI,TIP_KART,OBRAT_ID,PRIJAVA_ID,PLACNIK_ID,IMEGOSTA,PROSTOR_ID,'+
                'ST_KARTICE,DAT_PRI,DAT_ODH,NAZIVSTORITVE,CENIK_AI,ZAC_SALDO,SALDO) '+
               'values ('+IntToStr(dmKartPrij.Kart_ai)+','+#39+'R'{Tip_K}+#39+','+
                          IntToStr(Obrat)+','+
                          IntToStr(Prijava)+','+
                          IntToStr(Placnik)+','+
                          #39+ImeGosta+#39+','+
                          IntToStr(Soba)+','+
                          #39+dmKartPrij.StKartice+#39+','+
                         'To_Date('+#39 +DateToStr(DatumOd)+ #39+','+#39+'DD.MM.YYYY'+#39+')' +','+
                         'To_Date('+#39 +DateToStr(DatumDo)+ #39+','+#39+'DD.MM.YYYY'+#39+')' +','+
                          #39+ImeStor+#39+','+
                          IntToStr(CenikAi)+','+'0'+','+'0'+')', 'DBRECEPC');


    if dmKartPrij.ObdelamVingCard then begin
      ObdelajGostaPMS_VCS(2,false, Soba,0, Prijava,
                          ImeGosta, DatumOd, DatumDo, dmKartPrij.Kart_ai);
    end;


    Result := true;
  except
  end;
end;

function SpremeniGostaKartPrijOK(Obrat,Prijava,Placnik,Soba_old,Soba_new,CenikAi : LongInt;
                                 {Tip_K,}ImeGosta,ImeStor : string;
                                 DatumOd,DatumDo : TDateTime) : boolean;
var
  StCard : LongInt;
begin
  Result := false;
  try
    dmKartPrij.Exec('update KARTPRIJ set '+
                           'PLACNIK_ID = ' + IntToStr(Placnik)+', '+
                           'PROSTOR_ID = ' + IntToStr(Soba_new)+', '+
                           'DAT_PRI = To_Date('+#39 +DateToStr(DatumOd)+ #39+','+#39+'DD.MM.YYYY'+#39+')' +', '+
                           'DAT_ODH = To_Date('+#39 +DateToStr(DatumDo)+ #39+','+#39+'DD.MM.YYYY'+#39+')' +', '+
                           'NAZIVSTORITVE = ' + #39+ImeStor+#39+', '+
                           'CENIK_AI = ' + IntToStr(CenikAi)+
                    ' where PRIJAVA_ID = ' + IntToStr(Prijava),'DBRECEPC');

    if dmKartPrij.SQL.RowsAffected > 0 then begin

      if dmKartPrij.ObdelamVingCard then begin
        dmKartPrij.Query('select ST_KARTICE from KARTPRIJ where PRIJAVA_ID='+IntToStr(Prijava),'DBRECEPC');
        if not dmKartPrij.Prazno then
          StCard := dmKartPrij.SQL.FieldByName('ST_KARTICE').AsInteger
        else
          StCard := 0;

        ObdelajGostaPMS_VCS(3,false, Soba_old,Soba_new, Prijava,
                            ImeGosta, DatumOd, DatumDo, StCard);
      end;


      Result := true;
    end;
  except
  end;
end;

function BrisiGostaKartPrijOK(Prijava : LongInt) : boolean;
begin
  Result := false;
  try
    dmKartPrij.Exec('delete KARTPRIJ where PRIJAVA_ID='+IntToStr(Prijava),'DBRECEPC');
    Result := true;
  except
  end;
end;

{-----------------------------------------------------------------}

function TdmKartPrij.InsertKartica(Tip:String;Znesek:Double;Vo:Integer):Boolean;
var
 imegosta, imestor, Znesek_str : String;
 DatumOd, DatumDo : TdateTime;
begin
  imegosta:='ZUNANJI';
  imestor:='INTERNA KARTICA';
  DatumOd:=Date;
  DatumDo:=Date;
  try
    dmKartPrij.Kart_ai:= dmAIKartPrij.NovaSifra('KART_AI');
    // dodaj kodiranje + leading and trailing 000000
    StKartice := IntToStr(dmKartPrij.Kart_ai);

    str(Znesek:13:2,Znesek_str);

    if Vo = 1 then Begin // Programiranje kartice
  {
       if not CardWriter.Zapis(StKartice) then Begin
          Result:=False;
          Abort;
       end;
  }
    end;
    st:='Insert into KARTPRIJ '+
                 '(KART_AI,TIP_KART,OBRAT_ID,IMEGOSTA,'+
                  'ST_KARTICE,DAT_PRI,DAT_ODH,NAZIVSTORITVE, ZAC_SALDO, SALDO) '+
                 'values ('+IntToStr(dmKartPrij.Kart_ai)+','+#39+Tip+#39+','+
                            IntToStr(TekociObrat)+','+
                            #39+ImeGosta+#39+','+
                            #39+StKartice+#39+','+
                           'To_Date('+#39 +DateToStr(DatumOd)+ #39+','+#39+'DD.MM.YYYY'+#39+')' +','+
                           'To_Date('+#39 +DateToStr(DatumDo)+ #39+','+#39+'DD.MM.YYYY'+#39+')' +','+
                            #39+ImeStor+#39+','+
                            Znesek_str+','+
                            Znesek_str+')';
    dmKartPrij.EXEC(ST,'DBRECEPC');
    Result := true;
  except
    Result := False;
  end;
end; // InsertKartica


function TdmKartPrij.UpdateSaldoKartica(Stevilka:String;Zac_saldo:Double;Znesek:Double):Boolean;
begin
  try
    st:='UPDATE KARTPRIJ SET ZAC_SALDO = ZAC_SALDO+'+FloatToStr(Zac_saldo)+', SALDO = SALDO+'+FloatToStr(ZNESEK)+' WHERE ST_KARTICE= '+#39+Stevilka+#39;
    dmKartPrij.Exec(st,'DBRECEPC');
    if dmKartPrij.SQL.RowsAffected > 0 then
       Result:=True
    else
       Result:=False;
  except
       Result:=False;
  end;
end;


function TdmKartPrij.DeleteKartica(Stevilka:String):Boolean;
begin
  Result := false;
  try
    dmKartPrij.Exec('DELETE KARTPRIJ WHERE ST_KARTICE= '+#39+Stevilka+#39,'DBRECEPC');
    Result := true;
  except
  end;
end;


function TdmKartPrij.CheckKartica(Stevilka:String):Double;
begin
  Result:=-1;
  try
    st:='SELECT ST_KARTICE, SALDO FROM KARTPRIJ WHERE ST_KARTICE= '+#39+Stevilka+#39;
    dmKartPrij.Query(st,'DBRECEPC');
    if not dmKartPrij.prazno then
       Result:=dmKartPrij.sql.FieldByName('SALDO').AsFloat
    else
       Result:=-1;
  except
  end;
end;

procedure TdmKartPrij.dmKartPrijCreate(Sender: TObject);
begin
  dmKartPrij.ObdelamVingCard := true;
end;

end.
