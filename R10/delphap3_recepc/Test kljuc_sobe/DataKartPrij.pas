unit DataKartPrij;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, Db, 
  wwidlg, Wwquery, wwDialog, Wwtable, FireDAC.Stan.Intf, FireDAC.Stan.Option, 
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, 
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, 
  FireDAC.Comp.Client;

Const
TekociObratTmp=1;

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
    sqlPripravaKP: TFDQuery;
    dsPripravaKP: TDataSource;
    sqlPripravaKPKART_AI: TFloatField;
    sqlPripravaKPTIP_KART: TStringField;
    sqlPripravaKPOBRAT_ID: TFloatField;
    sqlPripravaKPPRIJAVA_ID: TFloatField;
    sqlPripravaKPPLACNIK_ID: TFloatField;
    sqlPripravaKPIMEGOSTA: TStringField;
    sqlPripravaKPPROSTOR_ID: TFloatField;
    sqlPripravaKPST_KARTICE: TStringField;
    sqlPripravaKPDAT_PRI: TDateTimeField;
    sqlPripravaKPDAT_ODH: TDateTimeField;
    sqlPripravaKPNAZIVSTORITVE: TStringField;
    sqlPripravaKPCENIK_AI: TFloatField;
    sqlPripravaKPZAC_SALDO: TFloatField;
    sqlPripravaKPSALDO: TFloatField;
    sqlPripravaKPNazivObrata: TStringField;
    sqlPripravaKPNazivPartnerja: TStringField;
    wwLookupDialog1: TwwLookupDialog;
    procedure sqlKartPrijCalcFields(DataSet: TDataSet);
    procedure sqlKartPrij_gostiCalcFields(DataSet: TDataSet);
    procedure dmKartPrijCreate(Sender: TObject);
    procedure sqlPripravaKPCalcFields(DataSet: TDataSet);
    procedure sqlPripravaKPNewRecord(DataSet: TDataSet);
    procedure sqlPripravaKPAfterPost(DataSet: TDataSet);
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
    VingCard : Variant;

    Function InsertKartica(Tip:String;Znesek:Double;Vo:Integer):Boolean;
    {Tip - tip kartice "I", Znesek = saldo in zac_saldo, Vo : 1-Write pisalec}
    Function UpdateSaldoKartica(Stevilka:String;Zac_saldo:Double;Znesek:Double):Boolean;
    Function DeleteKartica(Stevilka:String):Boolean;
    Function CheckKartica(Stevilka:String):Double;
  end;

var
  dmKartPrij: TdmKartPrij;

  procedure ObdelajVingCard(Komanda : byte; Priseli : boolean;
                            Soba_old,Soba_new : word; Prijava : LongInt; ImeGosta : string;
                            DatumOd,DatumDo : TDateTime; StCard : LongInt);

  procedure ObdelajMETRA(Komanda : byte; Priseli : boolean;
                         Ident, Soba : LongInt;
                         ImeGosta : string;
                         DatumOd,DatumDo : TDateTime);

  Procedure PisiMETRA(Handle : String; Priseli : boolean;
                         Access, Soba : LongInt;
                         ImeGosta : string;
                         DatumOd,DatumDo : TDateTime);
  Procedure PrecitajMetra;
  function IzbiraPrijavePrekoGosta(var Prijava_id,Obrat_id : LongInt) : boolean;
  function IzbiraPredpripravePrekoGosta(var K_ai,Gost_id : LongInt;
                                        var ImeGosta : string;
                                        var Skupina_id,Prostor_id : LongInt;
                                        var Dat_pri,Dat_odh : TDateTime) : boolean;

  function VpisStoritveGostuOK(Prijava,Obrat,Vrsta,Storitev : LongInt;
                               CenaStor : Double;
                               Racun,Izvor : LongInt) : boolean;

  function VpisGostaKartPrijOK(Obrat,Prijava,Placnik,Soba,CenikAi : LongInt;
                               {Tip_K,}ImeGosta,ImeStor : string;
                               DatumOd,DatumDo : TDateTime) : boolean;
  function VpisGostaIzPredpripraveKartPrijOK(K_ai,Obrat,Prijava,Placnik,Soba,CenikAi : LongInt;
                                             {Tip_K,}ImeGosta,ImeStor : string;
                                             DatumOd,DatumDo : TDateTime) : boolean;
  function SpremeniGostaKartPrijOK(Obrat,Prijava,Placnik,Soba_old,Soba_new,CenikAi : LongInt;
                                   {Tip_K,}ImeGosta,ImeStor : string;
                                   DatumOd,DatumDo : TDateTime) : boolean;
  function SpremeniGostaTipKartPrijOK(Prijava : LongInt; Tip_K : string) : boolean;

  function BrisiGostaKartPrijOK(Prijava : LongInt) : boolean;



implementation

uses
  DataAutoincKP, ComObj, Global_params, IniFiles, AppGlob, FormDelamPozor, 
  lcc_tool_API;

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

function NazivParterja(Sifra : LongInt) : string;
begin
  Result := '';
  try
    dmKartPrij.Query('select NAZIV from PARTNER where PARTNER_ID='+IntToStr(Sifra), 'dbRecepc');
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

{-----------------------------------------------------------------}

procedure TdmKartPrij.sqlPripravaKPCalcFields(DataSet: TDataSet);
begin
  sqlPripravaKP['NazivObrata'] := NazivObrata(sqlPripravaKPOBRAT_ID.AsInteger);
  if sqlPripravaKPPLACNIK_ID.AsInteger <> 0 then
    sqlPripravaKP['NazivPartnerja'] := NazivParterja(sqlPripravaKPPLACNIK_ID.AsInteger);
end;

procedure TdmKartPrij.sqlPripravaKPNewRecord(DataSet: TDataSet);
begin
  sqlPripravaKP['KART_AI'] := dmAIKartPrij.NovaSifra('KART_AI');
  sqlPripravaKP['ST_KARTICE'] := sqlPripravaKPKART_AI.AsString;
  sqlPripravaKP['TIP_KART'] := 'P';
  sqlPripravaKP['OBRAT_ID'] := TekociObratPTT;
  sqlPripravaKP['DAT_PRI'] := Date;
  sqlPripravaKP['DAT_ODH'] := Date+1;
end;

procedure TdmKartPrij.sqlPripravaKPAfterPost(DataSet: TDataSet);
begin
  if PisiVingCard_prm then begin
    if MessageDlg('Ali vpišem podatke na VingCard kartico?',mtConfirmation,[mbYes,mbNo],0)=mrYes then
      ObdelajVingCard(1{2},false, sqlPripravaKPPROSTOR_ID.AsInteger,0,
                                  sqlPripravaKPPRIJAVA_ID.AsInteger,
                                  sqlPripravaKPIMEGOSTA.AsString,
                                  sqlPripravaKPDAT_PRI.AsDateTime,
                                  sqlPripravaKPDAT_ODH.AsDateTime,
                                  sqlPripravaKPST_KARTICE.AsInteger);
  end
  else if PisiMetra_prm then begin
    if MessageDlg('Ali vpišem podatke v sistem METRA?',mtConfirmation,[mbYes,mbNo],0)=mrYes then
      PisiMETRA('Sihot',false, sqlPripravaKPKART_AI.AsInteger,
                               sqlPripravaKPPROSTOR_ID.AsInteger,
                               sqlPripravaKPIMEGOSTA.AsString,
                               sqlPripravaKPDAT_PRI.AsDateTime,
                               sqlPripravaKPDAT_ODH.AsDateTime);
  end;
end;

{-----------------------------------------------------------------}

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

function IzbiraPredpripravePrekoGosta(var K_ai,Gost_id : LongInt;
                                      var ImeGosta : string;
                                      var Skupina_id,Prostor_id : LongInt;
                                      var Dat_pri,Dat_odh : TDateTime) : boolean;
begin
  Result := false;
  K_ai := 0;
  Gost_id := 0;
  ImeGosta := '';
  Skupina_id := 0;
  Prostor_id := 0;
  Dat_pri := 0;
  Dat_odh := 0;

  with dmKartPrij do begin
    sqlKartPrij_gosti.Close;
    sqlKartPrij_gosti.paramByName('TipK').AsString:='P';
    sqlKartPrij_gosti.Open;

    if ListaGostovKartPrij.Execute AND (sqlKartPrij_gostiKART_AI.AsInteger<>0) then begin
      Result := true;
      K_ai := sqlKartPrij_gostiKART_AI.AsInteger;
      Gost_id := sqlKartPrij_gostiPRIJAVA_ID.AsInteger;
      ImeGosta := sqlKartPrij_gostiIMEGOSTA.AsString;
      Skupina_id := sqlKartPrij_gostiPLACNIK_ID.AsInteger;
      Prostor_id := sqlKartPrij_gostiPROSTOR_ID.AsInteger;
      Dat_pri := sqlKartPrij_gostiDAT_PRI.AsDateTime;
      Dat_odh := sqlKartPrij_gostiDAT_ODH.AsDateTime;
    end;
  end;
end;

{-----------------------------------------------------------------}

function VpisStoritveGostuOK(Prijava,Obrat,Vrsta,Storitev : LongInt;
                             CenaStor : Double;
                             Racun,Izvor : LongInt) : boolean;
var
  Pozicija,ObracStor : LongInt;
  Sedaj : TDateTime;
  CenaStor_str : string;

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
    Sedaj := Now;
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
                          FormatSQLDateTime(Sedaj)+','+
                          FormatSQLDateTime(Sedaj)+','+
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
                          FormatSQLDate(DatumOd)+','+
                          FormatSQLDate(DatumDo)+','+
                          #39+ImeStor+#39+','+
                          IntToStr(CenikAi)+','+'0'+','+'0'+')', 'DBRECEPC');


    if PisiVingCard_prm then begin
      if MessageDlg('Ali vpišem podatke na VingCard kartico?',mtConfirmation,[mbYes,mbNo],0)=mrYes then
        ObdelajVingCard(1{2},false, Soba,0, Prijava,
                        ImeGosta, DatumOd, DatumDo, dmKartPrij.Kart_ai);
    end
    else if PisiMetra_prm then begin
      if MessageDlg('Ali vpišem podatke v sistem METRA?',mtConfirmation,[mbYes,mbNo],0)=mrYes then
        PisiMETRA('Sihot',false, dmKartPrij.Kart_ai, Soba, ImeGosta, DatumOd, DatumDo);
    end;


    Result := true;
  except
  end;
end;

function VpisGostaIzPredpripraveKartPrijOK(K_ai,Obrat,Prijava,Placnik,Soba,CenikAi : LongInt;
                                           {Tip_K,}ImeGosta,ImeStor : string;
                                           DatumOd,DatumDo : TDateTime) : boolean;
begin
  Result := false;
  try
    dmKartPrij.Exec('update KARTPRIJ set '+
                           'TIP_KART='+#39+'R'+#39+', '+
                           'OBRAT_ID = ' + IntToStr(Obrat)+', '+
                           'PRIJAVA_ID = ' + IntToStr(Prijava)+', '+
                           'PLACNIK_ID = ' + IntToStr(Placnik)+', '+
                           'PROSTOR_ID = ' + IntToStr(Soba)+', '+
                           'DAT_PRI = ' + FormatSQLDate(DatumOd)+', '+
                           'DAT_ODH = ' + FormatSQLDate(DatumDo)+', '+
                           'NAZIVSTORITVE = ' + #39+ImeStor+#39+', '+
                           'CENIK_AI = ' + IntToStr(CenikAi)+
                    ' where KART_AI = ' + IntToStr(K_ai),'DBRECEPC');

    if dmKartPrij.SQL.RowsAffected > 0 then
      Result := true;
  except
  end;
end;

function SpremeniGostaKartPrijOK(Obrat,Prijava,Placnik,Soba_old,Soba_new,CenikAi : LongInt;
                                 {Tip_K,}ImeGosta,ImeStor : string;
                                 DatumOd,DatumDo : TDateTime) : boolean;
var
  StCard : LongInt;
  ImeGostaKP : string;
begin
  Result := false;
  try
    dmKartPrij.Exec('update KARTPRIJ set '+
                           'TIP_KART = '+#39+'R'+#39+', '+
                           'OBRAT_ID = ' + IntToStr(Obrat)+', '+
                           'PLACNIK_ID = ' + IntToStr(Placnik)+', '+
                           'PROSTOR_ID = ' + IntToStr(Soba_new)+', '+
                           'DAT_PRI = ' + FormatSQLDate(DatumOd)+', '+
                           'DAT_ODH = ' + FormatSQLDate(DatumDo)+', '+
                           'NAZIVSTORITVE = ' + #39+ImeStor+#39+', '+
                           'CENIK_AI = ' + IntToStr(CenikAi)+
                    ' where PRIJAVA_ID = ' + IntToStr(Prijava),'DBRECEPC');

    if dmKartPrij.SQL.RowsAffected > 0 then begin

      if PisiVingCard_prm then begin
        if MessageDlg('Ali vpišem podatke na VingCard kartico?',mtConfirmation,[mbYes,mbNo],0)=mrYes then begin
          dmKartPrij.Query('select ST_KARTICE,IMEGOSTA from KARTPRIJ where PRIJAVA_ID='+IntToStr(Prijava),'DBRECEPC');
          if not dmKartPrij.Prazno then begin
            StCard := dmKartPrij.SQL.FieldByName('ST_KARTICE').AsInteger;
            ImeGostaKP := dmKartPrij.SQL.FieldByName('IMEGOSTA').AsString;
          end
          else begin
            StCard := 0;
            ImeGostaKP := ImeGosta;
          end;

          ObdelajVingCard(3,false, Soba_old,Soba_new, Prijava,
                          ImeGostaKP, DatumOd, DatumDo, StCard);
        end;
      end
      else if PisiMetra_prm then begin
        if MessageDlg('Ali vpišem podatke v sistem METRA?',mtConfirmation,[mbYes,mbNo],0)=mrYes then begin
          dmKartPrij.Query('select KART_AI,IMEGOSTA from KARTPRIJ where PRIJAVA_ID='+IntToStr(Prijava),'DBRECEPC');
          if not dmKartPrij.Prazno then begin
            StCard := dmKartPrij.SQL.FieldByName('KART_AI').AsInteger;
            ImeGostaKP := dmKartPrij.SQL.FieldByName('IMEGOSTA').AsString;
          end
          else begin
            StCard := 0;
            ImeGostaKP := ImeGosta;
          end;

          PisiMETRA('Sihot',false, StCard, Soba_new, ImeGostaKP, DatumOd, DatumDo);
        end;
      end;



      Result := true;
    end;
  except
  end;
end;

function SpremeniGostaTipKartPrijOK(Prijava : LongInt; Tip_K : string) : boolean;
begin
  Result := false;
  try
    dmKartPrij.Exec('update KARTPRIJ set TIP_KART='+#39+Tip_K+#39+
                    ' where PRIJAVA_ID='+IntToStr(Prijava),'DBRECEPC');

    Result := true;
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

procedure ObdelajVingCard(Komanda : byte; Priseli : boolean;
                          Soba_old,Soba_new : word; Prijava : LongInt; ImeGosta : string;
                          DatumOd,DatumDo : TDateTime; StCard : LongInt);
const
  MaxPoskus = 3;
var
  Tip_K : string;
  Ime1,Ime2,Room : WideString;
  D_Od,D_Do : Double;

  Poskus,Koda : Integer;
  OK : boolean;
  BackData : WordBool;

  procedure ProkaziPodatkeKartice;
  begin
    if D_od=0 then
      ShowMessage('     Kartica je prazna       ')
    else
      ShowMessage('       PODATKI O GOSTU'+#13#13+
                  '   Ime gosta  : '+Ime1+' '+Ime2+#13+
                  '   Soba       : '+Room+#13+
                  '   Prihod     : '+FormatDateTime('dd.mm.yyyy hh:nn',D_Od)+#13+
                  '   Odhod      : '+FormatDateTime('dd.mm.yyyy hh:nn',D_Do));
  end;

  procedure KontrolaPoskusa;
  begin
    Inc(poskus);
    if poskus>MaxPoskus then begin
      SplosnaNapaka('Napaka komunikacije');
      OK := true;
    end;
  end;

  procedure KontrolaKode;
  begin
    OK := true;
    case Koda of
      0    : begin
               {ShowMessage('Operacija uspešno zakljuèena');}
             end;
      -1   : begin
               OK := false;
               SplosnaNapaka('Zapis na kartico preko VingCard sistema ni mogoè. Preveri napako!');
               {SplosnaNapaka('Napaka komande');}
             end;
      -2   : SplosnaNapaka('Napaka komunikacije z VingCard sistemom');
      -3   : SplosnaNapaka('Neprepoznavno sporoèilo iz VingCard sistema');
      -5   : begin
               OK := false;
               SplosnaNapaka('VingCard postaja je zasedena. Preveri napako!');
             end;
      -8   : begin
               OK := false;
               SplosnaNapaka('Zapis na kartico preko VingCard sistema ni mogoè. Preveri napako!');
             end;
      else   begin
               SplosnaNapaka('Napaka med podatki - koda : '+IntToStr(Koda));
             end;
    end;
  end;

  function ObstajaVecGostovVSobi : boolean;
  begin
    Result := false;

    dmKartPrij.Query('select PRIJAVA_ID,IMEGOSTA,DAT_PRI,DAT_ODH from KARTPRIJ' +
                     ' where PROSTOR_ID='+IntToStr(Soba_old)+
                       ' and TIP_KART='+#39{'R'}+Tip_K+#39, 'DBRECEPC');

    while (not dmKartPrij.SQL.Eof) AND
          (dmKartPrij.SQL.FieldByName('PRIJAVA_ID').AsInteger=Prijava) AND
          (dmKartPrij.SQL.FieldByName('DAT_ODH').AsDateTime<=Int(DatumOd)) do
      dmKartPrij.SQL.Next;

    if (not dmKartPrij.SQL.Eof) AND
       (dmKartPrij.SQL.FieldByName('PRIJAVA_ID').AsInteger<>Prijava) AND
       (dmKartPrij.SQL.FieldByName('DAT_ODH').AsDateTime>Int(DatumOd)) then
      Result := MessageDlg('POTRDI PRISELITEV GOSTA!'+#13#13+
                           'V sobi biva '+
                           dmKartPrij.SQL.FieldByName('IMEGOSTA').AsString+' : '+
                           FormatDateTime('dd.mm.yyyy',dmKartPrij.SQL.FieldByName('DAT_PRI').AsDateTime)+' - '+
                           FormatDateTime('dd.mm.yyyy',dmKartPrij.SQL.FieldByName('DAT_ODH').AsDateTime),mtConfirmation,[mbYes,mbNo],0)=mrYes;
  end;

begin
  if PisiVingCard_prm then begin
    BackData := Komanda = 6;
    OK := false;
    Poskus := 1;

    if Priseli then
      Tip_K := 'P'     { predpriprava }
    else
      Tip_K := 'R';

    if Komanda = 1 then
      Priseli := ObstajaVecGostovVSobi;

    frmDelamPozor.PrikazOpozorilo('  Vstavi kartico v VingCard sistem ','Èakam...');
    repeat
      Koda := dmKartPrij.VingCard.ObdelajGosta(Komanda,Priseli, Soba_old,Soba_new, Prijava,
                                        ImeGosta, DatumOd, DatumDo, StCard);
      if Koda = 0 then begin
        frmDelamPozor.PrikazOpozorilo('  Èitam rezultat iz VingCard sistema ','Èakam...');
        Koda := dmKartPrij.VingCard.CitajRezultat(BackData,Ime1,Ime2,Room,D_Od,D_Do);

        KontrolaKode;

        if not OK then begin
          KontrolaPoskusa;
          if not OK then
            frmDelamPozor.PrikazOpozorilo('  Ponovno pošiljanje podatkov v VingCard sistem ','Èakam...');
        end

        else if (Koda=0) AND BackData then
          ProkaziPodatkeKartice;

      end
      else begin
        frmDelamPozor.PrikazOpozorilo('  Napaka v komunikaciji z VingCard sistemom ','Èakam...');
        KontrolaKode;
      end;

    until OK;
    frmDelamPozor.Close;
  end;
end;

{-----------------------------------------------------------------}
Procedure PrecitajMetra;
label
99;
var
  ini : TIniFile;
  filename : String;
  filenamepom : array[ 0 .. MAX_PATH + 1 ] of Char;
  size : Integer;

begin
try
  if filename='' then Begin
  size := MAX_PATH;
  if LCC_DEI_GetFileName( filenamepom , size ) = 0
    then filename := StrPas( filenamepom )
    else MessageDlg( 'Error!' , mtError , [ mbOK ] , 0 );
  end
  else
   filename:=PotLCC_prm + 'LCC.DEI';
   DeleteFile( filename );
   ini := TIniFile.Create( filename );
   // write Main section
   ini.WriteString( 'Main' , 'Signature' , 'Info' );
   ini.WriteString( 'Main' , 'Handle' , 'Sihot' );
   ini.WriteString( 'Main' , 'State' , '1' );
   ini.free;

   if LCC_DEI_InfoAndDone <> 0 then
    MessageDlg( 'Error!' , mtError , [ mbOK ] , 0 );

  ini := TIniFile.Create( filename );
  case ini.ReadInteger( 'Main' , 'State' , 0 ) of
    1 :  MessageDlg( 'File is created.' , mtInformation , [ mbOK ] , 0 );
    2 :  MessageDlg( 'File is in process.' , mtInformation , [ mbOK ] , 0 );
    3 :  MessageDlg( Format( 'File is processed. Card number = "%s"' , [ ini.ReadString( 'Info' , 'Card' , '' ) ] ) , mtInformation , [ mbOK ] , 0 );
    else MessageDlg( 'Error!' , mtError , [ mbOK ] , 0 );
  end;
   99:
  ini.Free;
except
end;
end;

Procedure PisiMETRA(Handle : String; Priseli : boolean;
                         Access, Soba : LongInt;
                         ImeGosta : string;
                         DatumOd,DatumDo : TDateTime);

label
99;
var
  ini : TIniFile;
  filename : String;
  filenamepom : array[ 0 .. MAX_PATH + 1 ] of Char;
  size : Integer;

begin
try
  if filename='' then Begin
  size := MAX_PATH;
  if LCC_DEI_GetFileName( filenamepom , size ) = 0
    then filename := StrPas( filenamepom )
    else MessageDlg( 'Error!' , mtError , [ mbOK ] , 0 );
  end
  else
   filename:=PotLCC_prm + 'LCC.DEI';
   DeleteFile( filename );
   ini := TIniFile.Create( filename );
   // 1 korak 
      // write Main section
      ini.WriteString( 'Main' , 'Signature' , 'Sale' );
      ini.WriteString( 'Main' , 'Handle' , Handle );
      ini.WriteString( 'Main' , 'State' , '1' );

      // enumerate Inputs - one card
      ini.WriteString( 'Input' , '1' , 'Input 1' );

      // set Input 1 - card data
      ini.WriteString( 'Input 1' , 'Type' , '2' );
      ini.WriteString( 'Input 1' , 'Hotel' , '1' );
      ini.WriteString( 'Input 1' , 'Hotel Data' , 'Hotel data 1' );
      ini.WriteString( 'Input 1' , 'Access' , IntToStr(Access) );
      ini.WriteString( 'Input 1' , 'Access Data' , 'Access Data 1' );
      ini.WriteString( 'Input 1' , 'Name' , ImeGosta );

      ini.WriteString( 'Hotel data 1' , 'Type' , '2' );
      ini.WriteString( 'Hotel data 1' , 'IntEdit_K1' , InTtoStr(Soba) );
      ini.WriteString( 'Hotel data 1' , 'Duplicate' , '2' );
      ini.WriteString( 'Hotel data 1' , 'MaskEdit_AbsoluteDate_From' , FormatDateTime('yyyymmdd',DatumOd));
      ini.WriteString( 'Hotel data 1' , 'MaskEdit_AbsoluteDate_To' , FormatDateTime('yyyymmdd',DatumDo) );

      ini.WriteString( 'Access Data 1' , 'MaskEdit_AbsoluteDate_From' , FormatDateTime('yyyymmdd',DatumOd));
      ini.WriteString( 'Access Data 1' , 'MaskEdit_AbsoluteDate_To' ,  FormatDateTime('yyyymmdd',DatumDo) );


// 2 korak
  if LCC_DEI_SaleAndBill <> 0 then
    MessageDlg( 'Error!' , mtError , [ mbOK ] , 0 );
 // 3 korak
  case ini.ReadInteger( 'Main' , 'State' , 0 ) of
    1 :  MessageDlg( 'File is created.' , mtInformation , [ mbOK ] , 0 );
    2 :  MessageDlg( 'File is in process.' , mtInformation , [ mbOK ] , 0 );
    3 :  MessageDlg( Format( 'File is processed. Card number = "%s"' , [ ini.ReadString( 'Card' , '1' , '' ) ] ) , mtInformation , [ mbOK ] , 0 );
    else MessageDlg( 'Error!' , mtError , [ mbOK ] , 0 );
  end;

99:
  ini.Free;
except
end;
end;

{-----------------------------------------------------------------}
procedure ObdelajMETRA(Komanda : byte; Priseli : boolean;
                       Ident, Soba : LongInt;
                       ImeGosta : string;
                       DatumOd,DatumDo : TDateTime);
var
  ImeIni,StKartice,element : string;
  OK : boolean;

  procedure BrisiLCC_DEI;
  var
    FDat : Text;
  begin
    try
      Assign(FDat,ImeIni);
      Rewrite(FDat);
      Close(FDat);
    except
    end;
  end;

  procedure ObdelajLCC_DEI;
  begin
    with TIniFile.Create(ImeIni) do
      begin
        WriteString('MAIN', 'Signature','Sale');
        WriteString('MAIN', 'Handle',IntToStr(Ident));
        WriteInteger('MAIN', 'State', 1);

        element := IntToStr(Ident)+'-1';
        WriteString('INPUT', element, 'I '+element);

        WriteInteger('I '+element, 'Type', 2);
        WriteString('I '+element, 'Name', ImeGosta);
        WriteInteger('I '+element, 'Hotel', 4);
        WriteString('I '+element, 'Hotel data', 'I '+element+' H');

        WriteInteger('I '+element+' H', 'IntEdit_NumberOfDays', Trunc(DatumDo-DatumOd));
        WriteInteger('I '+element+' H', 'IntEdit_K1', Soba);
        Free;
      end;
  end;

  function PrecitajLCC_DEI : boolean;
  begin
    Result := false;
    StKartice := '';

    with TIniFile.Create(ImeIni) do
      begin
        StKartice := ReadString('Card',element,'');

        Free;
      end;

    Result := StKartice <> '';
  end;

  procedure PostaviStKartico;
  begin
    dmKartPrij.Exec('update KARTPRIJ set ST_KARTICE='+#39+StKartice+#39 +
                    ' where KART_AI = ' + IntToStr(Ident),'DBRECEPC');
  end;

begin
  if PisiMetra_prm then begin
    {if Komanda = 1 then
      Priseli := ObstajaVecGostovVSobi;}

    frmDelamPozor.PrikazOpozorilo('  Priprana podatkov za sistem METRA ','Èakam...');

    ImeIni := PotLCC_prm + 'LCC.DEI';
    BrisiLCC_DEI;

    ObdelajLCC_DEI;

    frmDelamPozor.Close;

    OK := false;
    repeat

      if MessageDlg('Potrdi èitanje podatkov iz sistema METRA?',mtConfirmation,[mbYes,mbNo],0)=mrYes then begin

        OK := PrecitajLCC_DEI;

        if OK then
          PostaviStKartico
        else
          OK := MessageDlg('Podatki niso pripravljeni! Ponovitev èitanja podatkov iz sistema METRA?',mtWarning,[mbYes,mbNo],0)=mrNo;

      end
      else
        OK := true;

    until OK;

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
                            IntToStr(TekociObratTmp)+','+
                            #39+ImeGosta+#39+','+
                            #39+StKartice+#39+','+
                            FormatSQLDate(DatumOd)+','+
                            FormatSQLDate(DatumDo)+','+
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
  InicializirajGlobalneParametre;
  if PisiVingCard_prm then begin
    Vingcard := CreateOleObject('VingcardAuto.AutoVingCard');
  end;
end;

end.
