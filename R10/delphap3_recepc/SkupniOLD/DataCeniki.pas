unit DataCeniki;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataCenikiOsnova, DB, Wwdatsrc, Wwtable, Wwquery, wwidlg, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmCeniki = class(TdmCenikiOsnova)
    dsCeniki: TwwDataSource;
    sqlceniki: TFDQuery;
    LDCeniki: TwwLookupDialog;
    sqldatceniki: TFDQuery;
    sqlcenikiNAZIV: TStringField;
    sqlcenikiSTORITEV_ID: TFloatField;
    sqlcenikiCENA: TFloatField;
    sqlcenikiVRSTA_STORITVE: TStringField;
    sqlcenikiCENIK_AI: TFloatField;
    sqlcenikiVRSTA_ST: TFloatField;
    sqlosnovnacena: TFDQuery;
    sqlosnovnacenaCENA: TFloatField;
    sqldodstor: TFDQuery;
    sqldodstorVRSTA_STORITVE: TFloatField;
    sqldodstorSTORITEV_ID: TFloatField;
    sqldodstorKOLICINA: TFloatField;
    sqldodstorIZPIS_DANE: TFloatField;
    sqldodstorSES_CENIK_AI: TFloatField;
    sqldatcenikiDATUM: TDateTimeField;
  private
    { Private declarations }
  public
    { Public declarations }
    function DatumAktualnegaCenika(obrat:integer) : TDateTime;
    function IzberiStoritevCenika( Vrsta,Pog,Obrat,Valuta:Longint;
                                   Datum:TDateTime;
                                   var VrstaStor,Storitev_id,Cenik_ai:Longint;
                                   var Cena:Double) : boolean;
    function OsnovnaCenaBivanja(Cenik_ai,valuta:longint) : double;
    function CenaSestavine(Cenik_ai,valuta:longint) : double;
    function CenaStoritve(Cenik_ai,valuta:longint) : double;
    function StoritveBivanja(StoritevAi:LongInt):boolean;
    function KolikoDniPaket(Cenik_ai:longint) : integer;
  end;

var
  dmCeniki: TdmCeniki;

implementation

uses
  BazeROS;

{$R *.DFM}


function TdmCeniki.DatumAktualnegaCenika(obrat:integer):TDateTime;
begin
  sqldatCeniki.close;
  sqldatCeniki.parambyname('DANES').AsDate:=date;
  sqldatCeniki.parambyname('OBRAT').AsInteger:=Obrat;
  sqldatCeniki.Open;
  Result:=sqldatCenikiDATUM.asDateTime;
end;

function TdmCeniki.IzberiStoritevCenika( Vrsta,Pog,Obrat,Valuta:Longint;
                                           Datum:Tdatetime;
                                           var VrstaStor,Storitev_id,Cenik_ai:Longint;
                                           var Cena:Double): boolean;
var DatumString:string;
begin
  DatumString:=DateToStr(Datum);
  if vrsta=5 then begin     {5-DODATNE STORITVE prikaže dodatne in zdravstvene!}
    sqlCeniki.close;
    sqlCeniki.SQL.clear;
    sqlCeniki.SQL.Add('SELECT A.NAZIV,A.STORITEV_ID,B.CENA,C.NAZIV VRSTA_STORITVE,A.CENIK_AI,A.VRSTA_STORITVE VRSTA_ST FROM CENIK A,CENIK_VR B,VRSTA_STORITVE C WHERE (A.POGODBA_ID='+IntToStr(Pog)+
                            ') AND (A.OBRAT_ID='+IntToStr(Obrat)+
                            ') AND (A.DAT_VELJ_OD=TO_DATE('+#39+DatumString+#39+
                            ','+#39+'DD.MM.YYYY'+#39+')) AND (A.VRSTA_STORITVE>='+IntToStr(Vrsta)+
                            ') AND (A.CENIK_AI=B.SES_CENIK_AI) AND (B.VALUTA_ID='+
                            IntToStr(Valuta)+') AND (A.VRSTA_STORITVE=C.VRSTA_STORITVE)');
    sqlCeniki.Open;
    if LDCeniki.execute then begin
      VrstaStor:=   sqlcenikiVRSTA_ST.asinteger;
      Storitev_id:= sqlcenikiSTORITEV_ID.asinteger;
      Cenik_ai:=    sqlcenikiCENIK_AI.asinteger;
      Cena:=        sqlcenikiCENA.value;
      result:=true;
    end else result:=false;
  end else begin
    sqlCeniki.close;
    sqlCeniki.SQL.clear;
    if dmBazeROS.dbRecepcija.IsSQLBased
      then sqlCeniki.SQL.Add('SELECT A.NAZIV,A.STORITEV_ID,B.CENA,C.NAZIV VRSTA_STORITVE,A.CENIK_AI,A.VRSTA_STORITVE VRSTA_ST FROM CENIK A,CENIK_VR B,VRSTA_STORITVE C WHERE (A.POGODBA_ID='+IntToStr(Pog)+
                            ') AND (A.OBRAT_ID='+IntToStr(Obrat)+
                            ') AND (A.DAT_VELJ_OD=TO_DATE('+#39+DatumString+#39+
                            ','+#39+'DD.MM.YYYY'+#39+')) AND (A.VRSTA_STORITVE='+IntToStr(Vrsta)+
                            ') AND (A.CENIK_AI=B.SES_CENIK_AI) AND (B.VALUTA_ID='+
                            IntToStr(Valuta)+') AND (A.VRSTA_STORITVE=C.VRSTA_STORITVE)')
      else sqlCeniki.SQL.Add('SELECT A.NAZIV,A.STORITEV_ID,B.CENA,C.NAZIV VRSTA_STORITVE,A.CENIK_AI,A.VRSTA_STORITVE VRSTA_ST FROM CENIK A,CENIK_VR B,VRSTA_STORITVE C WHERE (A.POGODBA_ID='+IntToStr(Pog)+
                            ') AND (A.OBRAT_ID='+IntToStr(Obrat)+
                            ') AND (A.DAT_VELJ_OD='+#39+DatumString+#39+
                            ') AND (A.VRSTA_STORITVE='+IntToStr(Vrsta)+
                            ') AND (A.CENIK_AI=B.SES_CENIK_AI) AND (B.VALUTA_ID='+
                            IntToStr(Valuta)+') AND (A.VRSTA_STORITVE=C.VRSTA_STORITVE)');
    sqlCeniki.Open;
    if LDCeniki.execute then begin
      VrstaStor:=   sqlcenikiVRSTA_ST.asinteger;
      Storitev_id:= sqlcenikiSTORITEV_ID.asinteger;
      Cenik_ai:=    sqlcenikiCENIK_AI.asinteger;
      Cena:=        sqlcenikiCENA.value;
      result:=true;
    end else result:=false;
  end;
end;

function TdmCeniki.OsnovnaCenaBivanja(Cenik_ai,valuta:longint) : double;
begin
  sqlosnovnacena.close;
  sqlosnovnacena.SQL.clear;
  sqlosnovnacena.SQL.Add('SELECT SUM(A.CENA) CENA FROM CENIK_SESTAV_VR A, CENIK_SEST B WHERE (A.VALUTA_ID='+
                         IntToStr(valuta)+') AND (A.SES_CENIK_AI=B.SES_CENIK_AI) AND (B.CENIK_AI='+
                         IntToStr(Cenik_ai)+') AND (B.VRSTA_STORITVE<5)');
  sqlosnovnacena.Open;
  Result:=sqlosnovnacenaCENA.Value;
end;

Function TdmCeniki.StoritveBivanja(StoritevAi:LongInt):Boolean;
begin
  dmceniki.sqldodstor.close;
  dmceniki.sqldodstor.SQL.clear;
  dmceniki.sqldodstor.SQL.Add('SELECT VRSTA_STORITVE,STORITEV_ID,KOLICINA,IZPIS_DANE,SES_CENIK_AI FROM CENIK_SEST WHERE (CENIK_AI='+
                               IntToStr(StoritevAi)+') AND (VRSTA_STORITVE>4)');
  dmceniki.sqldodstor.Open;
  if dmceniki.sqldodstor.EOF then result:=false else result:=true;
end;

function TdmCeniki.CenaSestavine(Cenik_ai,valuta:longint) : double;
begin
  sqlosnovnacena.close;
  sqlosnovnacena.SQL.clear;
  sqlosnovnacena.SQL.Add('SELECT CENA CENA FROM CENIK_SESTAV_VR WHERE (VALUTA_ID='+
                         IntToStr(valuta)+') AND (SES_CENIK_AI='+
                         IntToStr(Cenik_ai)+')');
  sqlosnovnacena.Open;
  Result:=sqlosnovnacenaCENA.Value;
end;

function TdmCeniki.CenaStoritve(Cenik_ai,valuta:longint) : double;
begin
  sqlosnovnacena.close;
  sqlosnovnacena.SQL.clear;
  sqlosnovnacena.SQL.Add('SELECT CENA CENA FROM CENIK_VR WHERE (VALUTA_ID='+
                         IntToStr(valuta)+') AND (SES_CENIK_AI='+
                         IntToStr(Cenik_ai)+')');
  sqlosnovnacena.Open;
  Result:=sqlosnovnacenaCENA.Value;
end;

function TdmCeniki.KolikoDniPaket(Cenik_ai:longint) : integer;
begin
  sqlosnovnacena.close;
  sqlosnovnacena.SQL.clear;
  sqlosnovnacena.SQL.Add('SELECT KOLICINA CENA FROM CENIK_SEST WHERE (VRSTA_STORITVE<3) AND (CENIK_AI='+
                         IntToStr(Cenik_ai)+')');
  sqlosnovnacena.Open;
  if sqlosnovnacenaCENA.Asinteger=0 then Result:=1
                                    else Result:=sqlosnovnacenaCENA.Asinteger;
end;

end.
