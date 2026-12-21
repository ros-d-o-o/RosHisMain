unit DataStor_Cenik;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms,
  Dialogs, DB, wwidlg, Wwintl, wwDialog, dkParserUtilsWin32,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client, System.StrUtils;

type
  TdmStor_Cenik = class(TDataModule)
    wwIntl1: TwwIntl;
    sqlZadnjiCenik: TFDQuery;
    sqlZadnjiCenikZADNJI_DATUM: TDateTimeField;
    sqlCenik_ses: TFDQuery;
    sqlCenik_sesCENIK_AI: TFloatField;
    sqlCenik_sesVRSTA_STORITVE: TFloatField;
    sqlCenik_sesSTORITEV_ID: TFloatField;
    sqlCenik_sesKOLICINA: TFloatField;
    sqlCenik_sesIZPIS_DANE: TFloatField;
    sqlCenik_sesSES_CENIK_AI: TFloatField;
    sqlDnevniCenik: TFDQuery;
    sqlDnevniCenikNAZIV: TStringField;
    sqlDnevniCenikSTORITEV_ID: TFloatField;
    sqlDnevniCenikNAZIVVRSTE: TStringField;
    sqlDnevniCenikCENASTORITVE: TFloatField;
    sqlDnevniCenikOZNAKA: TStringField;
    sqlDnevniCenikVRSTA_STORITVE: TFloatField;
    sqlDnevniCenikCENIK_AI: TFloatField;
    ListaCenika: TwwLookupDialog;
    sqlDnevniCenikVALUTA_ID: TFloatField;
    sqlCenik_sesDOVOLJEN_POPUST: TFloatField;
    sqlOdbitek: TFDQuery;
    sqlOdbitekVREDNOST: TFloatField;
    sqlCenik_sesTARIFA_ID: TFloatField;
    sqlCeniki: TFDQuery;
    sqlCenikiNAZIV: TStringField;
    sqlCenikiCENIK_ID: TFloatField;
    LookUpCeniki: TwwLookupDialog;
    sqlSM_Kategor: TFDQuery;
    sqlSM_KategorKATEGORIJA_ID: TFloatField;
    sqlSM_KategorSTROSKOVNO_MESTO: TFloatField;
    sqlDnevniCenikBC_1: TStringField;
    sqlCenik_sesCENA: TFloatField;
    sqlVrednostStor: TFDQuery;
    sqlVrednostStorVR: TFloatField;
    sqlVrStor_MsSql: TFDQuery;
    sqlInsertPRIJ_Dnevni: TFDQuery;
    sqlInsertPRIJ_REZERV: TFDQuery;
    sqlInsertPRIJ_save_paket: TFDQuery;
    sqlInsertPodaljsaj: TFDQuery;
    sqlDnevniCenikID_GASTRO: TStringField;
    sqlDnevniCenikNAZIV_GASTRO: TStringField;
    sqlDnevniCenikSTR_MESTO: TStringField;
    sqlUpdatePRIJ_Dnevni: TFDQuery;
    sqlCena_dnevni: TFDQuery;
    sqlCena_dnevniDATUM: TDateTimeField;
    sqlCena_dnevniCENIK_AI: TFloatField;
    sqlCena_dnevniCENA_SIT: TFloatField;
    sqlCena_dnevniPAKET_DS: TFloatField;
    sqlInsertPRIJ_REZERV_save_paket: TFDQuery;
    sqlCena_dnevni_save_paket: TFDQuery;
    sqlRazbijPrijDnevi: TFDQuery;
    sqlDnevniCenikDAT_VELJ_OD: TDateTimeField;
    sqlDnevniCenikDAT_VELJ_DO: TDateTimeField;
    sqlObroki_SM: TFDQuery;
    sqlObroki_SMOBROKI: TStringField;
    sqlObroki_SMKUHINJA_ID: TFloatField;
    sqlObroki_SMKUHINJA_ID_K: TFloatField;
    sqlObroki_SMKUHINJA_ID_V: TFloatField;
    sqlDnevniCenikPOGODBA: TStringField;
    sqlDnevniCenikTIP_PROSTORA: TStringField;
    sqlCena_dnevni_OldDS: TFDQuery;
    sqlInsertPRIJ_REZERV_OldDS: TFDQuery;
    sqlInsertPRIJ_Dnevni_OldDS: TFDQuery;
    sqlInsertPodaljsaj_OldDS: TFDQuery;
    sqlUpdatePRIJ_Dnevni_OldDS: TFDQuery;
    sqlCenik_sesPER_STAY: TFloatField;
    sqlRazbijPaket_ID: TFDQuery;
    sqlRazbijPaket_IDN: TFloatField;
    sqlRazbijPaket_IDTARIFA_B: TFloatField;
    sqlRazbijPaket_IDKOL_PAKET: TFloatField;
    sqlRazbijPaket_IDVRSTA_STORITVE: TFloatField;
    sqlRazbijPaket_IDSTORITEV_ID: TFloatField;
    sqlRazbijPaket_IDKOLICINA: TFloatField;
    sqlRazbijPaket_IDPER_STAY: TFloatField;
    sqlRazbijPaket_IDCENA: TFloatField;
    sqlRazbijPaket_IDTARIFA_ID: TFloatField;
    sqlRazbijPaket_IDX: TFloatField;
    sqlInsertPodaljsaj_mssql: TFDQuery;
    sqlCena_dnevni_mssql: TFDQuery;
    sqlInsertPRIJ_Dnevni_mssql: TFDQuery;
    sqlInsertPRIJ_REZERV_mssql: TFDQuery;
    sqlRazbijPrijDnevi_mssql: TFDQuery;
    sqlUpdatePRIJ_Dnevni_mssql: TFDQuery;
    sqlInsertPodaljsaj14102025: TFDQuery;
    procedure ListaCenikaInitDialog(Dialog: TwwLookupDlg);
    procedure ListaCenikaUserButton1Click(Sender: TObject;
      LookupTable: TDataSet);
    procedure ListaCenikaUserButton2Click(Sender: TObject;
      LookupTable: TDataSet);
    procedure LookUpCenikiInitDialog(Dialog: TwwLookupDlg);
    procedure dmStor_CenikCreate(Sender: TObject);
    procedure ListaCenikaPerformCustomSearch(Sender: TObject;
      LookupTable: TDataSet; SearchField, SearchValue: string;
      PerformLookup: Boolean; var Found: Boolean);
  private
    { Private declarations }
    DatumCenika : TDateTime;
    OdVrsteStor,DoVrsteStor : Integer;
    Vrsta_G,Pog_G,Pogodba_g,Obrat_G,Valuta_G,Tip_G : LongInt;
    Datum_G : TDateTime;
    Skrij : boolean;
    LC_SearchValue : string;
    LC_found : boolean;
    function PripraviCenikOK : boolean;
    function DatumCenika_OK : boolean;
  public
    { Public declarations }
  end;

const
  SifraTolar = 705;
  SifraEuro  = 978;

  Prostor  = 1;
  Obroki   = 2;
  Bivanje  = 3;
  Dajatve  = 4;
  Dodatne  = 5;
  Zdr_stor = 6;
  Zdravstvo= 7;
  Gastro   = 8;
  Akontac  = 9;
  Merta    = 10;
//  Paketi : integer = 9;
  Zdr_stor1 = 11;
  Zdravstvo1= 12;



  Labele   = 99;
  Popusti  = 98;
  Placila  = 97;
  Tarife   = 96;
  TipiPros = 95;
  EmailTelo= 90;
  EmailObvestilo = 83;

var
  dmStor_Cenik: TdmStor_Cenik;

  function NazivCenika(P_id : Integer) : string;
  function NazivCenika_C(C_ai : Integer) : string;
  function TujiNazivCenika(JS,C_ai,ObratId : Integer) : string;
  function NazivVrsteStoritve(Vrsta : LongInt) : String;
  function NazivStoritve(Vrsta,Sifra : LongInt) : String;
  function Storitve_NaSobo(Vrsta,Sifra : LongInt) : Integer;
  function NazivStoritve_Oblika(Vrsta,Sifra : LongInt; var oblika,OdbDan : integer) : String;
  function TujiNazivStoritve(JS,Vrsta,Sifra : LongInt) : String;
  function TujiNazivStoritve_Obrat(JS,Vrsta,Sifra,Obrat : LongInt) : String;
  procedure PodajTujeNaziveStoritve(firma,JS,Vrsta,Sifra : LongInt; var Naz_rac,Naz_rez : WideString); overload;
  procedure PodajTujeNaziveStoritve(firma, JS, Vrsta: LongInt; OrigTekst: WideString; var Naz_rac,Naz_rez : WideString); overload;
  procedure PodajTujeNaziveStoritve_Obrat(firma,JS,Vrsta,Sifra,Obrat : LongInt; var Naz_rac,Naz_rez : WideString);
  procedure PodajTujeNaziveInOpis(firma,JS,Vrsta,Sifra : LongInt; var Naziv,Opis : WideString);
  procedure PodajTujeNaziveInOpis_Obrat(firma,JS,Vrsta,Sifra,Obrat : LongInt; var Naziv,Opis : WideString);
  function CenaStoritve(Sifra,Valuta : LongInt) : Double;
  function CenaStoritve_OK(Sifra,Valuta : LongInt; var Cena : Double) : boolean;
  function CenaSestavine(Sifra,Valuta : LongInt) : Double;
  function OsnovnaCenaBivanja(Sifra,Valuta : LongInt) : Double;
  function OsnovnaCenaProstoraIzBivanja(Sifra,Valuta : LongInt) : Double;
  function OsnovnaCenaDajatevIzBivanja(Sifra,Valuta : LongInt) : Double;
  function OsnovnaCenaBrezPopustaIzBivanja(Sifra,Valuta : LongInt) : Double;
  function RazlicnaCena(CenikAi,Valuta : LongInt; Datum : TDateTime; StaraCenaStor : Double;
                        var NoviCenik_ai : LongInt;
                        var CenaStor : Double) : boolean;
  function CenaStoritveNaDan(Pog,Obrat,Vrsta,Stor,Valuta : LongInt;
                             Datum : TDateTime;
                             var Cenik_ai : LongInt) : Double;
  function CenaStoritveNaDan_DnevneCene(Pog,Obrat,TP,Vrsta,Stor,Valuta : LongInt;
                             Datum,DatPaket : TDateTime;
                             var Cenik_ai : LongInt;
                             var PaketDS : Double) : Double;
  function CenaStoritveNaDan_Paket(Pog,Obrat,Vrsta,Stor,Valuta : LongInt;
                                   DatumOd,DatumDo : TDateTime;
                                   var Cenik_ai,OblikaPaketa : LongInt) : Double;
  function CenaPaketa_OblikaStor(Pog,Obrat,Vrsta,Stor,Valuta,OblikaStor : LongInt;
                                 DatumOd,DatumDo : TDateTime;
                                 var Cenik_ai,OblikaPaketa : LongInt) : Double;
  function VrednostStoritve(Pog,Obrat,Vrsta,Stor,Valuta : LongInt; D1, D2 : TDateTime) : Double;

  function AI_StoritveNaDan(Pog,Obrat,Vrsta,Stor : LongInt;
                            Datum : TDateTime) : LongInt;
  function OsnovnaCenaStoritveNaDan(Pog,Obrat,Vrsta,Stor,Valuta : LongInt;
                                    Datum : TDateTime;
                                    var Cenik_ai,DniPaket : LongInt) : Double;
  function OsnovnaCenaBivanjaNaDan(Sifra,Valuta : LongInt; var Cena : Double; var DniPaket : LongInt) : boolean;
  function OsnovnaCenaBivanjaNaDan_P(Sifra,Valuta : LongInt; var Cena : Double; var DniPaket : LongInt) : boolean;

  function CenaHotelStoritveNaDan(Pog,Obrat,Vrsta,Stor,Valuta : LongInt;
                                  Datum : TDateTime;
                                  var Cenik_ai : LongInt) : Double;
  function CenaHotelBivanjaNaDan(Sifra,Valuta : LongInt; var Cena : Double) : boolean;

  function CenaCelegaBivanjaNaDan(Sifra,Valuta : LongInt; D1, D2 : TDateTime) : Double;

  function IzberiStoritevCenika(Vrs,Pg,Obr,Val,Tip : LongInt;
                                Dat : TDateTime; Skr : boolean;
                                var VrstaStor,Storitev_id,ValutaOut,Cenik_ai : LongInt;
                                var Cena : Double) : boolean;
  function IzberiStoritev_CenikainPogodbe(Vrs,Pg,Pogodb,Obr,Val,Tip : LongInt;
                                          Dat : TDateTime; Skr : boolean;
                                          var Pogodba,VrstaStor,Storitev_id,ValutaOut,Cenik_ai : LongInt;
                                          var Cena : Double) : boolean;

  function DatumJeVikend(Datum : TDateTime; Obrat : integer) : boolean;

  function CenaOdbitkaNaDan(Obrat,C_ai,Vrsta,Stor,Valuta : LongInt;
                            Datum : TDateTime) : Double;

  procedure DolociObrokeStoritve(Cenik_ai : LongInt;
                                 var Z,K,V, SifraZ,SifraK,SifraV : LongInt);
  procedure DolociObrokeIzRezervacije(RezId,DolId : LongInt;
                                      var Z,K,V, SifraZ,SifraK,SifraV : LongInt);

  function PodajTarifoInProcentStoritve(Vrsta,Sifra:Integer;
                                        var Tarifa:Integer; var Procent:Double):boolean;

  function PodajTarifoStoritve(Vrsta,Sifra:Integer) :Integer;
  function PodajTarifoBivanja(Sifra:Integer) :Integer;

  function OznakaValute(Valuta : LongInt) : String;

  function SkrijPogodbeneCene(SifPog : Integer) : boolean;

  function VrednostOdbitka(Obrat,Vrsta,Stor,Valuta,CenAi : LongInt;
                           DatumOd,DatumDo : TDateTime;
                           Nadaljevanje_PovpCena : integer) : Double;

  function DolociPovpCenoPribitka(Obrat,C_ai,V_id,S_id,Val,Kol : LongInt; D1 : TDateTime) : Double;

  procedure PostaviStrMestoStoritve(Obrat,Vrsta,Stor : integer; var SM : integer);
  procedure PostaviStrMestoStoritveKategor(Obrat,Kat,Vrsta,Stor : integer; var SM : integer; var Konto,Tip_obroka : string);

  function TT_Vkljucena(C_ai : LongInt) : boolean;
  function CenikJeWEB(P_id : LongInt) : integer;

  function JeSestavljenaStoritev(Vrsta,Stor : integer; var SM : integer) : boolean;

  function PostaviPrivzetiCenik(Obrat, Cenik_id : integer) : integer;

  function Vrednost_TT_V_CENI(Prijava : Integer) : Double;

implementation

uses
  OdjavaGlob, DataSQL, AppGlob, Global_params, UnitPrevod, StrFunc,
  UnitKonvertSQL, RecpGlob;

{$R *.DFM}

function NazivCenika(P_id : Integer) : string;
begin
  if (P_id<=MAX_POG_CENIK) then begin
    if Prevedi_prm then
      Result := PrevedenTekst('Ugovor ')+IntToStr(P_id)
    else
      Result := PrevedenTekst('Pog.')+IntToStr(P_id);
    dmsql.query('SELECT KON_OSEBA FROM POGODBA WHERE POGODBA_ID='+IntToStr(P_id),'DBRECEPC');
    if (not dmSQL.Prazno) then
      Result := Result + '-' + dmSQL.SQL.FieldByName('KON_OSEBA').AsString;
  end
  else begin
    dmsql.query('SELECT NAZIV FROM VRSTA_CENIKA WHERE CENIK_ID='+IntToStr(P_id)+
                                              ' AND REC_ZDR='+IntToStr(1),'DBRECEPC');
    if (not dmSQL.Prazno) then
      Result := dmSQL.SQL.FieldByName('NAZIV').AsString
    else
      Result := PrevedenTekst('Cenik ')+IntToStr(P_id);
  end;
end;

function NazivCenika_C(C_ai : Integer) : string;
begin
  Result := '';
  dmsql.query('select CENIK.POGODBA_ID, '+
                     'case when CENIK.POGODBA_ID<'+IntToStr(MAX_POG_CENIK)+' then POGODBA.KON_OSEBA else VRSTA_CENIKA.NAZIV end as NAZIV '+
               ' from CENIK left outer join VRSTA_CENIKA on case when CENIK.POGODBA_ID<'+IntToStr(MAX_POG_CENIK)+' then '+IntToStr(MAX_POG_CENIK)+' else CENIK.POGODBA_ID end = VRSTA_CENIKA.CENIK_ID '+
                          ' left outer join POGODBA on CENIK.POGODBA_ID = POGODBA.POGODBA_ID '+
              ' where CENIK.CENIK_AI = '+IntToStr(C_ai), 'dbRecepc');
  if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('POGODBA_ID').AsInteger>MAX_POG_CENIK) AND
                            (dmSQL.SQL.FieldByName('POGODBA_ID').AsInteger<SKU_CENIK) then
    Result := dmSQL.SQL.FieldByName('NAZIV').AsString;

  if Result <> '' then
    Result := Result + ' ';
end;

function TujiNazivCenika(JS,C_ai,ObratId : Integer) : string;
begin
  Result := '';
  dmsql.query('select CENIK.POGODBA_ID, '+
                     'case when CENIK.POGODBA_ID<'+IntToStr(MAX_POG_CENIK)+' then POGODBA.KON_OSEBA else VRSTA_CENIKA.NAZIV end as NAZIV, '+
                     'STORITEV_NAZIVI.NAZIV as TUJI_NAZIV '+
               ' from CENIK left outer join VRSTA_CENIKA on case when CENIK.POGODBA_ID<'+IntToStr(MAX_POG_CENIK)+' then '+IntToStr(MAX_POG_CENIK)+' else CENIK.POGODBA_ID end = VRSTA_CENIKA.CENIK_ID '+
                          ' left outer join POGODBA on CENIK.POGODBA_ID = POGODBA.POGODBA_ID '+
                          ' left outer join STORITEV_NAZIVI on STORITEV_NAZIVI.JEZIKOVNA_SKUPINA = '+IntToStr(JS)+' and '+
                                                             ' (STORITEV_NAZIVI.FIRMA = '+IntToStr(RecpGlob.FirmaObrat)+' OR STORITEV_NAZIVI.FIRMA = 0) and '+
                                                             ' (STORITEV_NAZIVI.OBRAT_ID = '+IntToStr(ObratId)+' OR STORITEV_NAZIVI.OBRAT_ID = 0) and '+
                                                             ' STORITEV_NAZIVI.VRSTA_STORITVE = 92 and '+
                                                             ' CENIK.POGODBA_ID = STORITEV_NAZIVI.STORITEV_ID '+
              ' where CENIK.CENIK_AI = '+IntToStr(C_ai), 'dbRecepc');
  if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('POGODBA_ID').AsInteger>MAX_POG_CENIK) AND
                            (dmSQL.SQL.FieldByName('POGODBA_ID').AsInteger<SKU_CENIK) then begin
    if JezikovnaSkupina_prm AND (JS>1) AND (dmSQL.SQL.FieldByName('TUJI_NAZIV').AsString <> '') then
      Result := dmSQL.SQL.FieldByName('TUJI_NAZIV').AsString
    else
      Result := dmSQL.SQL.FieldByName('NAZIV').AsString;
  end;

  if Result <> '' then
    Result := Result + ' ';
end;

function NazivVrsteStoritve(Vrsta : LongInt) : String;
begin
  Result := '';
  dmSQL.Query('select NAZIV from VRSTA_STORITVE ' +
              ' where VRSTA_STORITVE = '+IntToStr(Vrsta), 'dbRecepc');
  if (not dmSQL.Prazno) then
    Result := dmSQL.SQL.FieldByName('NAZIV').AsString;
end;

function OznakaValute(Valuta : LongInt) : String;
begin
  Result := '';
  dmSQL.Query('select OZNAKA from VALUTA ' +
              ' where VALUTA_ID = '+IntToStr(Valuta), 'dbRecepc');
  if (not dmSQL.Prazno) then
    Result := dmSQL.SQL.FieldByName('OZNAKA').AsString;
end;

function NazivStoritve(Vrsta,Sifra : LongInt) : String;
begin
  Result := '';
  dmSQL.Query('select NAZIV from STORITEV ' +
              ' where VRSTA_STORITVE = '+IntToStr(Vrsta) +
                ' and STORITEV_ID = '+IntToStr(Sifra), 'dbRecepc');
  if (not dmSQL.Prazno) then
    Result := dmSQL.SQL.FieldByName('NAZIV').AsString;
end;

function Storitve_NaSobo(Vrsta,Sifra : LongInt) : Integer;
begin
  Result := 0;
  dmSQL.Query('select CENA_NA_SOBO from STORITEV ' +
              ' where VRSTA_STORITVE = '+IntToStr(Vrsta) +
                ' and STORITEV_ID = '+IntToStr(Sifra), 'dbRecepc');
  if (not dmSQL.Prazno) then
    Result := dmSQL.SQL.FieldByName('CENA_NA_SOBO').AsInteger;
end;

function NazivStoritve_Oblika(Vrsta,Sifra : LongInt; var oblika,OdbDan : integer) : String;
begin
  Result := '';
  oblika := 0;
  dmSQL.Query('select NAZIV,OBLIKA_PAKETA,ODBITEK_DAN from STORITEV ' +
              ' where VRSTA_STORITVE = '+IntToStr(Vrsta) +
                ' and STORITEV_ID = '+IntToStr(Sifra), 'dbRecepc');
  if (not dmSQL.Prazno) then begin
    Result := dmSQL.SQL.FieldByName('NAZIV').AsString;
    oblika := dmSQL.SQL.FieldByName('OBLIKA_PAKETA').AsInteger;
    OdbDan := dmSQL.SQL.FieldByName('ODBITEK_DAN').AsInteger;
  end;
end;

function TujiNazivStoritve(JS,Vrsta,Sifra : LongInt) : String;
begin
  Result := '';
  dmSQL.Query('select NAZIV from STORITEV_NAZIVI ' +
              ' where JEZIKOVNA_SKUPINA = '+IntToStr(JS) +
                ' and (STORITEV_NAZIVI.FIRMA = '+IntToStr(RecpGlob.FirmaObrat)+' OR STORITEV_NAZIVI.FIRMA = 0) '+
                ' and VRSTA_STORITVE = '+IntToStr(Vrsta) +
                ' and STORITEV_ID = '+IntToStr(Sifra) +
              ' order by FIRMA DESC', 'dbRecepc');
  if (not dmSQL.Prazno) then
    Result := dmSQL.SQL.FieldByName('NAZIV').AsString;
end;

function TujiNazivStoritve_Obrat(JS,Vrsta,Sifra,Obrat : LongInt) : String;
begin
  Result := '';
  dmSQL.Query('select NAZIV from STORITEV_NAZIVI ' +
              ' where JEZIKOVNA_SKUPINA = '+IntToStr(JS) +
                ' and (STORITEV_NAZIVI.FIRMA = '+IntToStr(RecpGlob.FirmaObrat)+' OR STORITEV_NAZIVI.FIRMA = 0) '+
                ' and (STORITEV_NAZIVI.OBRAT_ID = '+IntToStr(Obrat)+' OR STORITEV_NAZIVI.OBRAT_ID = 0) '+
                ' and VRSTA_STORITVE = '+IntToStr(Vrsta) +
                ' and STORITEV_ID = '+IntToStr(Sifra) +
              ' order by STORITEV_NAZIVI.OBRAT_ID DESC, FIRMA DESC', 'dbRecepc');
  if (not dmSQL.Prazno) then
    Result := dmSQL.SQL.FieldByName('NAZIV').AsString;
end;

procedure PodajTujeNaziveStoritve(firma,JS,Vrsta,Sifra : LongInt; var Naz_rac,Naz_rez : WideString);
var p1,p2:widestring;
begin
  Naz_rac := '';
  Naz_rez := '';
  dmSQL.Query('select NAZIV,NAZIV_REZ from STORITEV_NAZIVI ' +
              ' where JEZIKOVNA_SKUPINA = '+IntToStr(JS) +
                ' and (STORITEV_NAZIVI.FIRMA = '+IntToStr(firma)+' OR STORITEV_NAZIVI.FIRMA = 0) '+
                ' and VRSTA_STORITVE = '+IntToStr(Vrsta) +
                ' and STORITEV_ID = '+IntToStr(Sifra) +
              ' order by FIRMA DESC', 'dbRecepc');
  if (not dmSQL.Prazno) then begin
    if (JS_ruscina_prm<>0) AND (JS=JS_ruscina_prm) then begin
      {p1:=dmSQL.SQL.FieldByName('NAZIV').AsWideString;
      p2:=ConvertToUTF16('windows-1251',p1);
      Naz_rac:=p2;}
      Naz_rac := ConvertToUTF16('windows-1251',dmSQL.SQL.FieldByName('NAZIV').AsWideString);
      Naz_rez := ConvertToUTF16('windows-1251',dmSQL.SQL.FieldByName('NAZIV_REZ').AsWideString);
    end
    else begin
      Naz_rac := dmSQL.SQL.FieldByName('NAZIV').AsWideString;
      Naz_rez := dmSQL.SQL.FieldByName('NAZIV_REZ').AsWideString;
    end;
  end;
end;

procedure PodajTujeNaziveStoritve(firma, JS, Vrsta: LongInt; OrigTekst: WideString; var Naz_rac,Naz_rez : WideString);
var p1,p2:widestring;
begin
  Naz_rac := '';
  Naz_rez := '';
  dmSQL.Query('select NAZIV,NAZIV_REZ from STORITEV_NAZIVI ' +
              ' where JEZIKOVNA_SKUPINA = '+IntToStr(JS) +
                ' and (STORITEV_NAZIVI.FIRMA = '+IntToStr(firma)+' OR STORITEV_NAZIVI.FIRMA = 0) '+
                ' and VRSTA_STORITVE = '+IntToStr(Vrsta) +
                ' and ORIG_TEKST = '+ QuotedStr(OrigTekst) +
              ' order by FIRMA DESC' , 'dbRecepc');
  if (not dmSQL.Prazno) then begin
    if (JS_ruscina_prm<>0) AND (JS=JS_ruscina_prm) then begin
      {p1:=dmSQL.SQL.FieldByName('NAZIV').AsWideString;
      p2:=ConvertToUTF16('windows-1251',p1);
      Naz_rac:=p2;}
      Naz_rac := ConvertToUTF16('windows-1251',dmSQL.SQL.FieldByName('NAZIV').AsWideString);
      Naz_rez := ConvertToUTF16('windows-1251',dmSQL.SQL.FieldByName('NAZIV_REZ').AsWideString);
    end
    else begin
      Naz_rac := dmSQL.SQL.FieldByName('NAZIV').AsWideString;
      Naz_rez := dmSQL.SQL.FieldByName('NAZIV_REZ').AsWideString;
    end;
  end;
end;

procedure PodajTujeNaziveStoritve_Obrat(firma,JS,Vrsta,Sifra,Obrat : LongInt; var Naz_rac,Naz_rez : WideString);
var p1,p2:widestring;
begin
  Naz_rac := '';
  Naz_rez := '';
  dmSQL.Query('select NAZIV,NAZIV_REZ from STORITEV_NAZIVI ' +
              ' where JEZIKOVNA_SKUPINA = '+IntToStr(JS) +
                ' and (STORITEV_NAZIVI.FIRMA = '+IntToStr(firma)+' OR STORITEV_NAZIVI.FIRMA = 0) '+
                ' and (STORITEV_NAZIVI.OBRAT_ID = '+IntToStr(Obrat)+' OR STORITEV_NAZIVI.OBRAT_ID = 0) '+
                ' and VRSTA_STORITVE = '+IntToStr(Vrsta) +
                ' and STORITEV_ID = '+IntToStr(Sifra) +
              ' order by STORITEV_NAZIVI.OBRAT_ID DESC, FIRMA DESC' , 'dbRecepc');
  if (not dmSQL.Prazno) then begin
    if (JS_ruscina_prm<>0) AND (JS=JS_ruscina_prm) then begin
      {p1:=dmSQL.SQL.FieldByName('NAZIV').AsWideString;
      p2:=ConvertToUTF16('windows-1251',p1);
      Naz_rac:=p2;}
      Naz_rac := ConvertToUTF16('windows-1251',dmSQL.SQL.FieldByName('NAZIV').AsWideString);
      Naz_rez := ConvertToUTF16('windows-1251',dmSQL.SQL.FieldByName('NAZIV_REZ').AsWideString);
    end
    else begin
      Naz_rac := dmSQL.SQL.FieldByName('NAZIV').AsWideString;
      Naz_rez := dmSQL.SQL.FieldByName('NAZIV_REZ').AsWideString;
    end;
  end;
end;

procedure PodajTujeNaziveInOpis(firma,JS,Vrsta,Sifra : LongInt; var Naziv,Opis : WideString);
var p1,p2:widestring;
begin
  Naziv := '';
  Opis  := '';
  dmSQL.Query('select NAZIV,NAZIV_REZ,OPIS from STORITEV_NAZIVI ' +
              ' where JEZIKOVNA_SKUPINA = '+IntToStr(JS) +
                ' and (STORITEV_NAZIVI.FIRMA = '+IntToStr(firma)+' OR STORITEV_NAZIVI.FIRMA = 0) '+
                ' and VRSTA_STORITVE = '+IntToStr(Vrsta) +
                ' and STORITEV_ID = '+IntToStr(Sifra) +
              ' order by FIRMA DESC', 'dbRecepc');
  if (not dmSQL.Prazno) then begin
    if (JS_ruscina_prm<>0) AND (JS=JS_ruscina_prm) then begin
      if dmSQL.SQL.FieldByName('NAZIV_REZ').AsWideString <> '' then
        Naziv := ConvertToUTF16('windows-1251',dmSQL.SQL.FieldByName('NAZIV_REZ').AsWideString)
      else
        Naziv := ConvertToUTF16('windows-1251',dmSQL.SQL.FieldByName('NAZIV').AsWideString);

      try
        if (dmSQL.SQL.FieldByName('OPIS').AsWideString<>#0) then
          Opis := ConvertToUTF16('windows-1251',dmSQL.SQL.FieldByName('OPIS').AsWideString);
      except
      end;
    end
    else begin
      if dmSQL.SQL.FieldByName('NAZIV_REZ').AsWideString <> '' then
        Naziv := dmSQL.SQL.FieldByName('NAZIV_REZ').AsWideString
      else
        Naziv := dmSQL.SQL.FieldByName('NAZIV').AsWideString;

      try
        if (dmSQL.SQL.FieldByName('OPIS').AsWideString<>#0) then
          Opis := dmSQL.SQL.FieldByName('OPIS').AsWideString;
      except
      end;
    end;
  end;
end;

procedure PodajTujeNaziveInOpis_Obrat(firma,JS,Vrsta,Sifra,Obrat : LongInt; var Naziv,Opis : WideString);
var p1,p2:widestring;
begin
  Naziv := '';
  Opis  := '';
  dmSQL.Query('select NAZIV,NAZIV_REZ,OPIS from STORITEV_NAZIVI ' +
              ' where JEZIKOVNA_SKUPINA = '+IntToStr(JS) +
                ' and (STORITEV_NAZIVI.FIRMA = '+IntToStr(firma)+' OR STORITEV_NAZIVI.FIRMA = 0) '+
                ' and (STORITEV_NAZIVI.OBRAT_ID = '+IntToStr(Obrat)+' OR STORITEV_NAZIVI.OBRAT_ID = 0) '+
                ' and VRSTA_STORITVE = '+IntToStr(Vrsta) +
                ' and STORITEV_ID = '+IntToStr(Sifra) +
              ' order by STORITEV_NAZIVI.OBRAT_ID DESC, FIRMA DESC' , 'dbRecepc');
  if (not dmSQL.Prazno) then begin
    if (JS_ruscina_prm<>0) AND (JS=JS_ruscina_prm) then begin
      if dmSQL.SQL.FieldByName('NAZIV_REZ').AsWideString <> '' then
        Naziv := ConvertToUTF16('windows-1251',dmSQL.SQL.FieldByName('NAZIV_REZ').AsWideString)
      else
        Naziv := ConvertToUTF16('windows-1251',dmSQL.SQL.FieldByName('NAZIV').AsWideString);

      try
        if (dmSQL.SQL.FieldByName('OPIS').AsWideString<>#0) then
          Opis := ConvertToUTF16('windows-1251',dmSQL.SQL.FieldByName('OPIS').AsWideString);
      except
      end;
    end
    else begin
      if dmSQL.SQL.FieldByName('NAZIV_REZ').AsWideString <> '' then
        Naziv := dmSQL.SQL.FieldByName('NAZIV_REZ').AsWideString
      else
        Naziv := dmSQL.SQL.FieldByName('NAZIV').AsWideString;

      try
        if (dmSQL.SQL.FieldByName('OPIS').AsWideString<>#0) then
          Opis := dmSQL.SQL.FieldByName('OPIS').AsWideString;
      except
      end;
    end;
  end;
end;


function CenaStoritve(Sifra,Valuta : LongInt) : Double;
begin
  Result := 0;
  dmSQL.Query('select CENA from CENIK_VR ' +
              ' where SES_CENIK_AI = '+IntToStr(Sifra) +
                ' and VALUTA_ID = '+IntToStr(Valuta), 'dbRecepc');
  if (not dmSQL.Prazno) then
    Result := dmSQL.SQL.FieldByName('CENA').AsFloat;
end;

function CenaStoritve_OK(Sifra,Valuta : LongInt; var Cena : Double) : boolean;
begin
  Cena := 0;
  Result := false;

  dmSQL.Query('select CENA from CENIK_VR ' +
              ' where SES_CENIK_AI = '+IntToStr(Sifra) +
                ' and VALUTA_ID = '+IntToStr(Valuta), 'dbRecepc');
  if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('CENA').Value <> null) then begin
    Cena := dmSQL.SQL.FieldByName('CENA').AsFloat;
    Result := true;
  end
  else
    Result := false;
end;

function CenaSestavine(Sifra,Valuta : LongInt) : Double;
begin
  Result := 0;
  dmSQL.Query('select CENA from CENIK_SESTAV_VR ' +
              ' where SES_CENIK_AI = '+IntToStr(Sifra) +
                ' and VALUTA_ID = '+IntToStr(Valuta), 'dbRecepc');
  if (not dmSQL.Prazno) then
    Result := dmSQL.SQL.FieldByName('CENA').AsFloat;
end;

function CenaSestavine_OK(Sifra,Valuta : LongInt; var Cena : Double) : boolean;
begin
  Result := false;
  Cena := 0;
  dmSQL.Query('select CENA from CENIK_SESTAV_VR ' +
              ' where SES_CENIK_AI = '+IntToStr(Sifra) +
                ' and VALUTA_ID = '+IntToStr(Valuta), 'dbRecepc');
  if (not dmSQL.Prazno) then begin
    Cena := dmSQL.SQL.FieldByName('CENA').AsFloat;
    Result := true;
  end;
end;

{------------------------------------------------------------------------}
function OsnovnaCenaBivanja(Sifra,Valuta : LongInt) : Double;
begin
  Result := 0;

  dmSQL.Query('select SUM(CENIK_SESTAV_VR.CENA) as CENA from CENIK_SESTAV_VR,CENIK_SEST ' +
              ' where CENIK_SEST.SES_CENIK_AI = CENIK_SESTAV_VR.SES_CENIK_AI' +
                ' and CENIK_SESTAV_VR.VALUTA_ID = '+IntToStr(Valuta)+
                ' and CENIK_SEST.VRSTA_STORITVE < '+IntToStr(Dodatne)+
                ' and CENIK_SEST.CENIK_AI = '+IntToStr(Sifra), 'dbRecepc');
  if (not dmSQL.Prazno) then
    Result := dmSQL.SQL.FieldByName('CENA').AsFloat;
end;

function OsnovnaCenaProstoraIzBivanja(Sifra,Valuta : LongInt) : Double;
begin
  Result := 0;

  dmSQL.Query('select SUM(CENIK_SESTAV_VR.CENA) as CENA from CENIK_SESTAV_VR,CENIK_SEST ' +
              ' where CENIK_SEST.SES_CENIK_AI = CENIK_SESTAV_VR.SES_CENIK_AI' +
                ' and CENIK_SESTAV_VR.VALUTA_ID = '+IntToStr(Valuta)+
                ' and CENIK_SEST.VRSTA_STORITVE = '+IntToStr(Prostor)+
                ' and CENIK_SEST.CENIK_AI = '+IntToStr(Sifra), 'dbRecepc');
  if (not dmSQL.Prazno) then
    Result := dmSQL.SQL.FieldByName('CENA').AsFloat;
end;

function OsnovnaCenaDajatevIzBivanja(Sifra,Valuta : LongInt) : Double;
begin
  Result := 0;

  dmSQL.Query('select SUM(CENIK_SESTAV_VR.CENA) as CENA from CENIK_SESTAV_VR,CENIK_SEST ' +
              ' where CENIK_SEST.SES_CENIK_AI = CENIK_SESTAV_VR.SES_CENIK_AI' +
                ' and CENIK_SESTAV_VR.VALUTA_ID = '+IntToStr(Valuta)+
                ' and CENIK_SEST.VRSTA_STORITVE in (2,3,4) '+
  //              ' and CENIK_SEST.IZPIS_DANE = 1'+
                ' and CENIK_SEST.DOVOLJEN_POPUST = 1'+
                ' and CENIK_SEST.CENIK_AI = '+IntToStr(Sifra), 'dbRecepc');


  if (not dmSQL.Prazno) then
    Result := dmSQL.SQL.FieldByName('CENA').AsFloat;
end;

function OsnovnaCenaBrezPopustaIzBivanja(Sifra,Valuta : LongInt) : Double;
begin
  Result := 0;

  dmSQL.Query('select SUM(CENIK_SESTAV_VR.CENA) as CENA from CENIK_SESTAV_VR,CENIK_SEST ' +
              ' where CENIK_SEST.SES_CENIK_AI = CENIK_SESTAV_VR.SES_CENIK_AI' +
                ' and CENIK_SESTAV_VR.VALUTA_ID = '+IntToStr(Valuta)+
                ' and CENIK_SEST.VRSTA_STORITVE in (2,3,4) '+ //  >= '+IntToStr(Obroki)+   èe je dod.s. v paketu s kolièino 1 --> napaka ==> cena/kolièina paketa
                ' and CENIK_SEST.IZPIS_DANE = 1'+
                ' and CENIK_SEST.DOVOLJEN_POPUST = 1'+
                ' and CENIK_SEST.CENIK_AI = '+IntToStr(Sifra), 'dbRecepc');


  if (not dmSQL.Prazno) then
    Result := dmSQL.SQL.FieldByName('CENA').AsFloat;
end;

{------------------------------------------------------------------------}
function RazlicnaCena(CenikAi,Valuta : LongInt; Datum : TDateTime; StaraCenaStor : Double;
                      var NoviCenik_ai : LongInt;
                      var CenaStor : Double) : boolean;
var
  Pogodba,Obrat,Vrsta,Storitev : LongInt;
  OK : boolean;
begin
  Result := false;
  NoviCenik_ai := 0;
  CenaStor := 0;

  with dmStor_Cenik do begin
    dmSQL.Query('select POGODBA_ID,OBRAT_ID,VRSTA_STORITVE,STORITEV_ID from CENIK'+
                ' where CENIK_AI='+IntToStr(CenikAi), 'dbRecepc');

    if (not dmSQL.Prazno) AND
       (dmSQL.SQL.FieldByName('STORITEV_ID').AsInteger<>0) then begin

      Pogodba := dmSQL.SQL.FieldByName('POGODBA_ID').AsInteger;
      Obrat := dmSQL.SQL.FieldByName('OBRAT_ID').AsInteger;
      Vrsta := dmSQL.SQL.FieldByName('VRSTA_STORITVE').AsInteger;
      Storitev := dmSQL.SQL.FieldByName('STORITEV_ID').AsInteger;

      if Pogodba >= SKU_CENIK then    { hotelski cenik }
        dmSQL.Query('select CENIK_AI from CENIK'+
                    ' where POGODBA_ID = '+IntToStr(Pogodba)+
                      ' and OBRAT_ID = ' +IntToStr(Obrat)+
                      ' and VRSTA_STORITVE = ' +IntToStr(Vrsta)+
                      ' and STORITEV_ID = ' +IntToStr(Storitev)+
                      ' and DAT_VELJ_OD = (select MAX(DAT_VELJ_OD) from CENIK'+
                                          ' where DAT_VELJ_OD <= '+FormatSQLDate(Datum)+
                                            ' and OBRAT_ID='+IntToStr(Obrat)+
                                            ' and POGODBA_ID='+IntToStr(Pogodba)+')', 'dbRecepc')
      else                { pogodbeni cenik }
        dmSQL.Query('select max(CENIK_AI) CENIK_AI from CENIK'+
                    ' where POGODBA_ID = '+IntToStr(Pogodba)+
                      ' and OBRAT_ID = ' +IntToStr(Obrat)+
                      ' and VRSTA_STORITVE = ' +IntToStr(Vrsta)+
                      ' and STORITEV_ID = ' +IntToStr(Storitev)+
                      ' and DAT_VELJ_OD <= '+FormatSQLDate(Datum)+
                      ' and DAT_VELJ_DO >= '+FormatSQLDate(Datum), 'dbRecepc');


      if (not dmSQL.Prazno) AND
         (dmSQL.SQL.FieldByName('CENIK_AI').AsInteger<>0) then begin

        NoviCenik_ai := dmSQL.SQL.FieldByName('CENIK_AI').AsInteger;

        if Vrsta = Bivanje then
          OK := CenaHotelBivanjaNaDan(NoviCenik_ai,Valuta, CenaStor)
        else
          OK := CenaStoritve_OK(NoviCenik_ai,Valuta, CenaStor);

        {if Vrsta = Bivanje then
          CenaStor := OsnovnaCenaBivanja(NoviCenik_ai,Valuta)
        else
          CenaStor := CenaStoritve(NoviCenik_ai,Valuta);

        if (Vrsta >= Dodatne) AND (CenaStor = 0) then}

        if (not OK) OR ((Vrsta >= Dodatne) AND (CenaStor = 0)) then
          Result := false

        else
          Result := (NoviCenik_ai <> CenikAi) OR
                    ((CenaStor <> StaraCenaStor) AND (StaraCenaStor<>-1));

      end;
    end;
  end;
end;


{------------------------------------------------------------------------}

function TdmStor_Cenik.PripraviCenikOK : boolean;

  function UkazniStavek : string;
  begin
    if Pog_G >= SKU_CENIK then begin   { hotelski cenik }
      if Vrsta_G = Dodatne then
        Result := 'select CENIK.NAZIV, CENIK.STORITEV_ID, CENIK.VRSTA_STORITVE, CENIK.CENIK_AI, '+
                         'VRSTA_STORITVE.NAZIV as NazivVrste, CENIK_VR.CENA as CenaStoritve, VALUTA.OZNAKA, CENIK_VR.VALUTA_ID, '+
                         'CENIK.DAT_VELJ_OD, CENIK.DAT_VELJ_DO, '+
                         'cast(null as char(20)) as BC_1, '+
                         'cast(null as char(10)) as ID_GASTRO, '+
                         'cast(null as char(30)) as NAZIV_GASTRO, '+
                         'cast(null as char(30)) as STR_MESTO, '+
                         'cast(null as char(10)) as POGODBA, '+
                         'cast(null as char(20)) as TIP_PROSTORA '+
                  'from CENIK, CENIK_VR, VALUTA, VRSTA_STORITVE '+
                  'where CENIK.CENIK_AI = CENIK_VR.SES_CENIK_AI'+
                   ' and CENIK_VR.VALUTA_ID = '+IntToStr(Valuta_G) +
                   ' and VALUTA.VALUTA_ID = '+IntToStr(Valuta_G) +
                   ' and CENIK.VRSTA_STORITVE = VRSTA_STORITVE.VRSTA_STORITVE'+
                   ' and CENIK.POGODBA_ID = '+IntToStr(Pog_G) +
                   ' and CENIK.OBRAT_ID = '+IntToStr(Obrat_G) +
                   ' and CENIK.DAT_VELJ_OD = '+FormatSQLDate(DatumCenika)+
                   ' and CENIK.VRSTA_STORITVE >= '+IntToStr(OdVrsteStor) +
                   ' and CENIK.VRSTA_STORITVE <= '+IntToStr(DoVrsteStor) +
                   ' and coalesce(CENIK.NEAKTIVNO,''0'')<>''1'''+
                  ' order by CENIK.NAZIV'
      else
        Result := 'select CENIK.NAZIV, CENIK.STORITEV_ID, CENIK.VRSTA_STORITVE, CENIK.CENIK_AI, '+
                         'VRSTA_STORITVE.NAZIV as NazivVrste, CENIK_VR.CENA as CenaStoritve, VALUTA.OZNAKA, CENIK_VR.VALUTA_ID, '+
                         'CENIK.DAT_VELJ_OD, CENIK.DAT_VELJ_DO, '+
                         'cast(null as char(20)) as BC_1, '+
                         'cast(null as char(10)) as ID_GASTRO, '+
                         'cast(null as char(30)) as NAZIV_GASTRO, '+
                         'cast(null as char(30)) as STR_MESTO, '+
                         'cast(null as char(10)) as POGODBA, '+
                         'cast(null as char(20)) as TIP_PROSTORA '+
                  'from CENIK, CENIK_VR, VALUTA, VRSTA_STORITVE '+
                  'where CENIK.CENIK_AI = CENIK_VR.SES_CENIK_AI'+
                   ' and CENIK_VR.VALUTA_ID = '+IntToStr(Valuta_G) +
                   ' and VALUTA.VALUTA_ID = '+IntToStr(Valuta_G) +
                   ' and CENIK.VRSTA_STORITVE = VRSTA_STORITVE.VRSTA_STORITVE'+
                   ' and CENIK.POGODBA_ID = '+IntToStr(Pog_G) +
                   ' and CENIK.OBRAT_ID = '+IntToStr(Obrat_G) +
                   ' and CENIK.DAT_VELJ_OD = '+FormatSQLDate(DatumCenika)+
                   ' and CENIK.VRSTA_STORITVE = '+IntToStr(Vrsta_G) +
                   ' and coalesce(CENIK.NEAKTIVNO,''0'')<>''1'''+
                  ' order by CENIK.NAZIV';
    end
    else begin             { pogodbeni cenik }
      if Vrsta_G = Dodatne then
        Result := 'select CENIK.NAZIV, CENIK.STORITEV_ID, CENIK.VRSTA_STORITVE, CENIK.CENIK_AI, '+
                         'VRSTA_STORITVE.NAZIV as NazivVrste, CENIK_VR.CENA as CenaStoritve, VALUTA.OZNAKA, CENIK_VR.VALUTA_ID, '+
                         'CENIK.DAT_VELJ_OD, CENIK.DAT_VELJ_DO, '+
                         'cast(null as char(20)) as BC_1, '+
                         'cast(null as char(10)) as ID_GASTRO, '+
                         'cast(null as char(30)) as NAZIV_GASTRO, '+
                         'cast(null as char(30)) as STR_MESTO, '+
                         'cast(null as char(10)) as POGODBA, '+
                         'cast(null as char(20)) as TIP_PROSTORA '+
                  'from CENIK, CENIK_VR, VALUTA, VRSTA_STORITVE '+
                  'where CENIK.CENIK_AI = CENIK_VR.SES_CENIK_AI'+
                   ' and CENIK_VR.VALUTA_ID = '+IntToStr(Valuta_G) +
                   ' and VALUTA.VALUTA_ID = '+IntToStr(Valuta_G) +
                   ' and CENIK.VRSTA_STORITVE = VRSTA_STORITVE.VRSTA_STORITVE'+
                   ' and CENIK.POGODBA_ID = '+IntToStr(Pog_G) +
                   ' and CENIK.OBRAT_ID = '+IntToStr(Obrat_G) +
                   ' and CENIK.DAT_VELJ_OD <= '+FormatSQLDate(Datum_G)+
                   ' and CENIK.DAT_VELJ_DO >= '+FormatSQLDate(Datum_G)+
                   ' and CENIK.VRSTA_STORITVE >= '+IntToStr(OdVrsteStor) +
                   ' and CENIK.VRSTA_STORITVE <= '+IntToStr(DoVrsteStor) +
                   ' and coalesce(CENIK.NEAKTIVNO,''0'')<>''1'''+
                  ' order by CENIK.NAZIV'
      else
        Result := 'select CENIK.NAZIV, CENIK.STORITEV_ID, CENIK.VRSTA_STORITVE, CENIK.CENIK_AI, '+
                         'VRSTA_STORITVE.NAZIV as NazivVrste, CENIK_VR.CENA as CenaStoritve, VALUTA.OZNAKA, CENIK_VR.VALUTA_ID, '+
                         'CENIK.DAT_VELJ_OD, CENIK.DAT_VELJ_DO, '+
                         'cast(null as char(20)) as BC_1, '+
                         'cast(null as char(10)) as ID_GASTRO, '+
                         'cast(null as char(30)) as NAZIV_GASTRO, '+
                         'cast(null as char(30)) as STR_MESTO, '+
                         'cast(null as char(10)) as POGODBA, '+
                         'cast(null as char(20)) as TIP_PROSTORA '+
                  'from CENIK, CENIK_VR, VALUTA, VRSTA_STORITVE '+
                  'where CENIK.CENIK_AI = CENIK_VR.SES_CENIK_AI'+
                   ' and CENIK_VR.VALUTA_ID = '+IntToStr(Valuta_G) +
                   ' and VALUTA.VALUTA_ID = '+IntToStr(Valuta_G) +
                   ' and CENIK.VRSTA_STORITVE = VRSTA_STORITVE.VRSTA_STORITVE'+
                   ' and CENIK.POGODBA_ID = '+IntToStr(Pog_G) +
                   ' and CENIK.OBRAT_ID = '+IntToStr(Obrat_G) +
                   ' and CENIK.DAT_VELJ_OD <= '+FormatSQLDate(Datum_G)+
                   ' and CENIK.DAT_VELJ_DO >= '+FormatSQLDate(Datum_G)+
                   ' and CENIK.VRSTA_STORITVE = '+IntToStr(Vrsta_G) +
                   ' and coalesce(CENIK.NEAKTIVNO,''0'')<>''1'''+
                  ' order by CENIK.NAZIV';
    end;
  end;

  function UkazniStavekDS_in_Pogodba : string;
  begin
        Result := 'select CENIK.NAZIV, CENIK.STORITEV_ID, CENIK.VRSTA_STORITVE, CENIK.CENIK_AI, '+
                         'VRSTA_STORITVE.NAZIV as NazivVrste, CENIK_VR.CENA as CenaStoritve, VALUTA.OZNAKA, CENIK_VR.VALUTA_ID, '+
                         'CENIK.DAT_VELJ_OD, CENIK.DAT_VELJ_DO, '+
                         'STORITEV.BC_1, '+
                         'case when coalesce(STORITEV.VEZNASIFRA_ID,''0'')<>''0'' then STORITEV.VEZNASIFRA_ID end ID_GASTRO, '+
                         'NIVO4.NAZIV NAZIV_GASTRO, '+
                         'STORITEV_KRITERIJ.NAZIV KRITERIJ, '+
                         'STR_MESTO.NAZIV STR_MESTO, '+
                         'case when CENIK.POGODBA_ID <> '+IntToStr(Pog_G)+' then cast(CENIK.POGODBA_ID as char(10)) end POGODBA, '+
                         'cast(null as char(20)) as TIP_PROSTORA '+
                  'from ('+
                    'select * '+
                    'from CENIK CP '+
                    'where CP.POGODBA_ID = '+IntToStr(Pogodba_G) +
                    '  and CP.OBRAT_ID = '+IntToStr(Obrat_G) +
                    '  and CP.DAT_VELJ_OD <= '+FormatSQLDate(Datum_G)+
                    '  and CP.DAT_VELJ_DO >= '+FormatSQLDate(Datum_G)+
                    '  and CP.VRSTA_STORITVE >= '+IntToStr(OdVrsteStor) +
                    '  and CP.VRSTA_STORITVE <= '+IntToStr(DoVrsteStor) +
                    '  and coalesce(CP.NEAKTIVNO,''0'')<>''1'''+
                    'union all '+
                    'select * '+
                    'from CENIK CD '+
                    'where CD.POGODBA_ID = '+IntToStr(Pog_G) +
                    '  and CD.OBRAT_ID = '+IntToStr(Obrat_G) +
                    '  and CD.DAT_VELJ_OD = '+FormatSQLDate(DatumCenika)+
                    '  and CD.VRSTA_STORITVE >= '+IntToStr(OdVrsteStor) +
                    '  and CD.VRSTA_STORITVE <= '+IntToStr(DoVrsteStor) +
                    '  and coalesce(CD.NEAKTIVNO,''0'')<>''1'''+
                    '  and not exists (select null from CENIK CP where CP.POGODBA_ID = '+IntToStr(Pogodba_G) +
                                                                 ' and CP.OBRAT_ID = CD.OBRAT_ID '+
                                                                 ' and CP.DAT_VELJ_OD <= '+FormatSQLDate(Datum_G)+
                                                                 ' and CP.DAT_VELJ_DO >= '+FormatSQLDate(Datum_G)+
                                                                 ' and CP.VRSTA_STORITVE = CD.VRSTA_STORITVE '+
                                                                 ' and CP.STORITEV_ID = CD.STORITEV_ID) '+
                       ' ) CENIK '+
                       'inner join CENIK_VR on CENIK_VR.SES_CENIK_AI = CENIK.CENIK_AI '+
                       '                   and CENIK_VR.VALUTA_ID <> '+IntToStr(KoristiCRM_id_prm) +
                       'inner join VALUTA on VALUTA.VALUTA_ID = CENIK_VR.VALUTA_ID '+
                       'inner join VRSTA_STORITVE on VRSTA_STORITVE.VRSTA_STORITVE = CENIK.VRSTA_STORITVE '+
                       'inner join STORITEV on STORITEV.VRSTA_STORITVE = CENIK.VRSTA_STORITVE '+
                       '                   and STORITEV.STORITEV_ID = CENIK.STORITEV_ID '+
                       'left outer join STORITEV_KRITERIJ on STORITEV_KRITERIJ.KRITERIJ_ID = STORITEV.KRITERIJ_ID_1 '+
                       '                                 and STORITEV_KRITERIJ.SKUPINA_ID = 1 '+
                       '                                 and (coalesce(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITERIJ.OBRAT_ID=CENIK.OBRAT_ID) '+
                       'left outer join STR_MESTO on STR_MESTO.STR_MESTO_ID = STORITEV_KRITERIJ.STR_MESTO_ID '+
                       'left outer join NIVO4 on NIVO4.NIVO4_id = STORITEV.VEZNASIFRA_ID '+
                   'order by CENIK.NAZIV'
  end;


  function UkazniStavekDobrna : string;
  begin
    if Pog_G >= SKU_CENIK then begin   { hotelski cenik }
      if (Vrsta_G = Dodatne) AND (Recepcija_prm='BLED_GHT') then
        Result := 'select CENIK.NAZIV, CENIK.STORITEV_ID, CENIK.VRSTA_STORITVE, CENIK.CENIK_AI, '+
                         'VRSTA_STORITVE.NAZIV as NazivVrste, CENIK_VR.CENA as CenaStoritve, VALUTA.OZNAKA, CENIK_VR.VALUTA_ID, '+
                         'CENIK.DAT_VELJ_OD, CENIK.DAT_VELJ_DO, '+
                         'STORITEV.BC_1, '+
                         'case when coalesce(STORITEV.VEZNASIFRA_ID,''0'')<>''0'' then STORITEV.VEZNASIFRA_ID end ID_GASTRO, '+
                         'NIVO4.NAZIV NAZIV_GASTRO, '+
                         'STORITEV_KRITERIJ.NAZIV KRITERIJ, '+
                         'STR_MESTO.NAZIV STR_MESTO, '+
                         'cast(null as char(10)) as POGODBA, '+
                         'cast(null as char(20)) as TIP_PROSTORA '+
                  'from CENIK '+
                       'inner join CENIK_VR on CENIK_VR.SES_CENIK_AI = CENIK.CENIK_AI '+
                       '                   and CENIK_VR.VALUTA_ID <> '+IntToStr(KoristiCRM_id_prm) +
                       'inner join VALUTA on VALUTA.VALUTA_ID = CENIK_VR.VALUTA_ID '+
                       'inner join VRSTA_STORITVE on VRSTA_STORITVE.VRSTA_STORITVE = CENIK.VRSTA_STORITVE '+
                       'inner join STORITEV on STORITEV.VRSTA_STORITVE = CENIK.VRSTA_STORITVE '+
                       '                   and STORITEV.STORITEV_ID = CENIK.STORITEV_ID '+
                       'left outer join STORITEV_KRITERIJ on STORITEV_KRITERIJ.KRITERIJ_ID = STORITEV.KRITERIJ_ID_1 '+
                       '                                 and STORITEV_KRITERIJ.SKUPINA_ID = 1 '+
                       '                                 and (coalesce(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITERIJ.OBRAT_ID=CENIK.OBRAT_ID) '+
                       'left outer join STR_MESTO on STR_MESTO.STR_MESTO_ID = STORITEV_KRITERIJ.STR_MESTO_ID '+
                       'left outer join NIVO4 on NIVO4.NIVO4_id = STORITEV.VEZNASIFRA_ID '+
                  'where CENIK.POGODBA_ID = '+IntToStr(Pog_G) +
                   ' and CENIK.OBRAT_ID = '+IntToStr(Obrat_G) +
                   ' and CENIK.DAT_VELJ_OD = '+FormatSQLDate(DatumCenika)+
                   ' and CENIK.VRSTA_STORITVE >= '+IntToStr(OdVrsteStor) +
                   ' and CENIK.VRSTA_STORITVE <= '+IntToStr(DoVrsteStor) +
                   ' and coalesce(CENIK.NEAKTIVNO,''0'')<>''1'''+
                   'order by CENIK.NAZIV'
//        Result := 'select CENIK.NAZIV, CENIK.STORITEV_ID, CENIK.VRSTA_STORITVE, CENIK.CENIK_AI, '+
//                         'VRSTA_STORITVE.NAZIV as NazivVrste, CENIK_VR.CENA as CenaStoritve, VALUTA.OZNAKA, CENIK_VR.VALUTA_ID, '+
//                         'STORITEV.BC_1 '+
//                  'from CENIK, CENIK_VR, VALUTA, VRSTA_STORITVE, STORITEV '+
//                  'where CENIK.CENIK_AI = CENIK_VR.SES_CENIK_AI'+
//                   ' and CENIK_VR.VALUTA_ID = VALUTA.VALUTA_ID' +
//                   ' and CENIK_VR.VALUTA_ID <> '+IntToStr(KoristiCRM_id_prm) +
//                   ' and CENIK.STORITEV_ID = STORITEV.STORITEV_ID' +
//                   ' and CENIK.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE' +
//                   ' and CENIK.VRSTA_STORITVE = VRSTA_STORITVE.VRSTA_STORITVE'+
//                   ' and CENIK.POGODBA_ID = '+IntToStr(Pog_G) +
//                   ' and CENIK.OBRAT_ID = '+IntToStr(Obrat_G) +
//                   ' and CENIK.DAT_VELJ_OD = '+FormatSQLDate(DatumCenika)+
//                   ' and CENIK.VRSTA_STORITVE >= '+IntToStr(OdVrsteStor) +
//                   ' and CENIK.VRSTA_STORITVE <= '+IntToStr(DoVrsteStor) +
//                  ' order by CENIK.NAZIV'
      else if Vrsta_G = Dodatne then
        Result := 'select CENIK.NAZIV, CENIK.STORITEV_ID, CENIK.VRSTA_STORITVE, CENIK.CENIK_AI, '+
                         'VRSTA_STORITVE.NAZIV as NazivVrste, CENIK_VR.CENA as CenaStoritve, VALUTA.OZNAKA, CENIK_VR.VALUTA_ID, '+
                         'CENIK.DAT_VELJ_OD, CENIK.DAT_VELJ_DO, '+
                         'cast(null as char(20)) as BC_1, '+
                         'cast(null as char(10)) as ID_GASTRO, '+
                         'cast(null as char(30)) as NAZIV_GASTRO, '+
                         'cast(null as char(30)) as STR_MESTO, '+
                         'cast(null as char(10)) as POGODBA, '+
                         'cast(null as char(20)) as TIP_PROSTORA '+
                  'from CENIK, CENIK_VR, VALUTA, VRSTA_STORITVE '+
                  'where CENIK.CENIK_AI = CENIK_VR.SES_CENIK_AI'+
                   ' and CENIK_VR.VALUTA_ID = VALUTA.VALUTA_ID' +
                   ' and CENIK_VR.VALUTA_ID <> '+IntToStr(KoristiCRM_id_prm) +
                   ' and CENIK.VRSTA_STORITVE = VRSTA_STORITVE.VRSTA_STORITVE'+
                   ' and CENIK.POGODBA_ID = '+IntToStr(Pog_G) +
                   ' and CENIK.OBRAT_ID = '+IntToStr(Obrat_G) +
                   ' and CENIK.DAT_VELJ_OD = '+FormatSQLDate(DatumCenika)+
                   ' and CENIK.VRSTA_STORITVE >= '+IntToStr(OdVrsteStor) +
                   ' and CENIK.VRSTA_STORITVE <= '+IntToStr(DoVrsteStor) +
                   ' and coalesce(CENIK.NEAKTIVNO,''0'')<>''1'''+
                  ' order by CENIK.NAZIV'
      else
        Result := 'select CENIK.NAZIV, CENIK.STORITEV_ID, CENIK.VRSTA_STORITVE, CENIK.CENIK_AI, '+
                         'VRSTA_STORITVE.NAZIV as NazivVrste, CENIK_VR.CENA as CenaStoritve, VALUTA.OZNAKA, CENIK_VR.VALUTA_ID, '+
                         'CENIK.DAT_VELJ_OD, CENIK.DAT_VELJ_DO, '+
                         'cast(null as char(20)) as BC_1, '+
                         'cast(null as char(10)) as ID_GASTRO, '+
                         'cast(null as char(30)) as NAZIV_GASTRO, '+
                         'cast(null as char(30)) as STR_MESTO, '+
                         'cast(null as char(10)) as POGODBA, '+
                         'cast(null as char(20)) as TIP_PROSTORA '+
                  'from CENIK, CENIK_VR, VALUTA, VRSTA_STORITVE '+
                  'where CENIK.CENIK_AI = CENIK_VR.SES_CENIK_AI'+
                   ' and CENIK_VR.VALUTA_ID = VALUTA.VALUTA_ID' +
                   ' and CENIK_VR.VALUTA_ID <> '+IntToStr(KoristiCRM_id_prm) +
                   ' and CENIK.VRSTA_STORITVE = VRSTA_STORITVE.VRSTA_STORITVE'+
                   ' and CENIK.POGODBA_ID = '+IntToStr(Pog_G) +
                   ' and CENIK.OBRAT_ID = '+IntToStr(Obrat_G) +
                   ' and CENIK.DAT_VELJ_OD = '+FormatSQLDate(DatumCenika)+
                   ' and CENIK.VRSTA_STORITVE = '+IntToStr(Vrsta_G) +
                   ' and coalesce(CENIK.NEAKTIVNO,''0'')<>''1'''+
                  ' order by CENIK.NAZIV';
    end
    else begin             { pogodbeni cenik }
      if Vrsta_G = Dodatne then
        Result := 'select CENIK.NAZIV, CENIK.STORITEV_ID, CENIK.VRSTA_STORITVE, CENIK.CENIK_AI, '+
                         'VRSTA_STORITVE.NAZIV as NazivVrste, CENIK_VR.CENA as CenaStoritve, VALUTA.OZNAKA, CENIK_VR.VALUTA_ID, '+
                         'CENIK.DAT_VELJ_OD, CENIK.DAT_VELJ_DO, '+
                         'cast(null as char(20)) as BC_1, '+
                         'cast(null as char(10)) as ID_GASTRO, '+
                         'cast(null as char(30)) as NAZIV_GASTRO, '+
                         'cast(null as char(30)) as STR_MESTO, '+
                         'cast(null as char(10)) as POGODBA, '+
                         'cast(null as char(20)) as TIP_PROSTORA '+
                  'from CENIK, CENIK_VR, VALUTA, VRSTA_STORITVE '+
                  'where CENIK.CENIK_AI = CENIK_VR.SES_CENIK_AI'+
                   ' and CENIK_VR.VALUTA_ID = VALUTA.VALUTA_ID' +
                   ' and CENIK_VR.VALUTA_ID <> '+IntToStr(KoristiCRM_id_prm) +
                   ' and CENIK.VRSTA_STORITVE = VRSTA_STORITVE.VRSTA_STORITVE'+
                   ' and CENIK.POGODBA_ID = '+IntToStr(Pog_G) +
                   ' and CENIK.OBRAT_ID = '+IntToStr(Obrat_G) +
                   ' and CENIK.DAT_VELJ_OD <= '+FormatSQLDate(Datum_G)+
                   ' and CENIK.DAT_VELJ_DO >= '+FormatSQLDate(Datum_G)+
                   ' and CENIK.VRSTA_STORITVE >= '+IntToStr(OdVrsteStor) +
                   ' and CENIK.VRSTA_STORITVE <= '+IntToStr(DoVrsteStor) +
                   ' and coalesce(CENIK.NEAKTIVNO,''0'')<>''1'''+
                  ' order by CENIK.NAZIV'
      else
        Result := 'select CENIK.NAZIV, CENIK.STORITEV_ID, CENIK.VRSTA_STORITVE, CENIK.CENIK_AI, '+
                         'VRSTA_STORITVE.NAZIV as NazivVrste, CENIK_VR.CENA as CenaStoritve, VALUTA.OZNAKA, CENIK_VR.VALUTA_ID, '+
                         'CENIK.DAT_VELJ_OD, CENIK.DAT_VELJ_DO, '+
                         'cast(null as char(20)) as BC_1, '+
                         'cast(null as char(10)) as ID_GASTRO, '+
                         'cast(null as char(30)) as NAZIV_GASTRO, '+
                         'cast(null as char(30)) as STR_MESTO, '+
                         'cast(null as char(10)) as POGODBA, '+
                         'cast(null as char(20)) as TIP_PROSTORA '+
                  'from CENIK, CENIK_VR, VALUTA, VRSTA_STORITVE '+
                  'where CENIK.CENIK_AI = CENIK_VR.SES_CENIK_AI'+
                   ' and CENIK_VR.VALUTA_ID = VALUTA.VALUTA_ID' +
                   ' and CENIK_VR.VALUTA_ID <> '+IntToStr(KoristiCRM_id_prm) +
                   ' and CENIK.VRSTA_STORITVE = VRSTA_STORITVE.VRSTA_STORITVE'+
                   ' and CENIK.POGODBA_ID = '+IntToStr(Pog_G) +
                   ' and CENIK.OBRAT_ID = '+IntToStr(Obrat_G) +
                   ' and CENIK.DAT_VELJ_OD <= '+FormatSQLDate(Datum_G)+
                   ' and CENIK.DAT_VELJ_DO >= '+FormatSQLDate(Datum_G)+
                   ' and CENIK.VRSTA_STORITVE = '+IntToStr(Vrsta_G) +
                   ' and coalesce(CENIK.NEAKTIVNO,''0'')<>''1'''+
                  ' order by CENIK.NAZIV';
    end;
  end;

  function UkazniStavekPoTipih : string;
  begin
{   from ..... , TIP_PROSTOR_STORITEV
    where ....
      CENIK.STORITEV_ID = TIP_PROSTOR_STORITEV.STORITEV_ID and
      TIP_PROSTOR_STORITEV.TIP_PROSTOR_ID = :Tip
}
    if Pog_G >= SKU_CENIK then begin   { hotelski cenik }
        Result := 'select distinct CENIK.NAZIV, CENIK.STORITEV_ID, CENIK.VRSTA_STORITVE, CENIK.CENIK_AI, '+
                         'VRSTA_STORITVE.NAZIV as NazivVrste, CENIK_VR.CENA as CenaStoritve, VALUTA.OZNAKA, CENIK_VR.VALUTA_ID, '+
                         'CENIK.DAT_VELJ_OD, CENIK.DAT_VELJ_DO, '+
                         'cast(null as char(20)) as BC_1, '+
                         'cast(null as char(10)) as ID_GASTRO, '+
                         'cast(null as char(30)) as NAZIV_GASTRO, '+
                         'cast(null as char(30)) as STR_MESTO, '+
                         'cast(null as char(10)) as POGODBA, '+
                         'cast(null as char(20)) as TIP_PROSTORA '+
                  'from CENIK, CENIK_VR, VALUTA, VRSTA_STORITVE, TIP_PROSTOR_STORITEV '+
                  'where CENIK.CENIK_AI = CENIK_VR.SES_CENIK_AI'+
                   ' and CENIK_VR.VALUTA_ID = '+IntToStr(Valuta_G) +
                   ' and VALUTA.VALUTA_ID = '+IntToStr(Valuta_G) +
                   ' and CENIK.VRSTA_STORITVE = VRSTA_STORITVE.VRSTA_STORITVE'+
                   ' and CENIK.POGODBA_ID = '+IntToStr(Pog_G) +
                   ' and CENIK.OBRAT_ID = '+IntToStr(Obrat_G) +
                   ' and CENIK.DAT_VELJ_OD = '+FormatSQLDate(DatumCenika)+
                   ' and CENIK.VRSTA_STORITVE = '+IntToStr(Vrsta_G) +
                   ' and coalesce(CENIK.NEAKTIVNO,''0'')<>''1'''+
                   ' and CENIK.STORITEV_ID = TIP_PROSTOR_STORITEV.STORITEV_ID'+
                   ' and TIP_PROSTOR_STORITEV.TIP_PROSTOR_ID = '+IntToStr(Tip_G) +
                  ' order by CENIK.NAZIV';
    end
    else begin             { pogodbeni cenik }
        Result := 'select distinct CENIK.NAZIV, CENIK.STORITEV_ID, CENIK.VRSTA_STORITVE, CENIK.CENIK_AI, '+
                         'VRSTA_STORITVE.NAZIV as NazivVrste, CENIK_VR.CENA as CenaStoritve, VALUTA.OZNAKA, CENIK_VR.VALUTA_ID, '+
                         'CENIK.DAT_VELJ_OD, CENIK.DAT_VELJ_DO, '+
                         'cast(null as char(20)) as BC_1, '+
                         'cast(null as char(10)) as ID_GASTRO, '+
                         'cast(null as char(30)) as NAZIV_GASTRO, '+
                         'cast(null as char(30)) as STR_MESTO, '+
                         'cast(null as char(10)) as POGODBA, '+
                         'cast(null as char(20)) as TIP_PROSTORA '+
                  'from CENIK, CENIK_VR, VALUTA, VRSTA_STORITVE, TIP_PROSTOR_STORITEV '+
                  'where CENIK.CENIK_AI = CENIK_VR.SES_CENIK_AI'+
                   ' and CENIK_VR.VALUTA_ID = '+IntToStr(Valuta_G) +
                   ' and VALUTA.VALUTA_ID = '+IntToStr(Valuta_G) +
                   ' and CENIK.VRSTA_STORITVE = VRSTA_STORITVE.VRSTA_STORITVE'+
                   ' and CENIK.POGODBA_ID = '+IntToStr(Pog_G) +
                   ' and CENIK.OBRAT_ID = '+IntToStr(Obrat_G) +
                   ' and CENIK.DAT_VELJ_OD <= '+FormatSQLDate(Datum_G)+
                   ' and CENIK.DAT_VELJ_DO >= '+FormatSQLDate(Datum_G)+
                   ' and CENIK.VRSTA_STORITVE = '+IntToStr(Vrsta_G) +
                   ' and coalesce(CENIK.NEAKTIVNO,''0'')<>''1'''+
                   ' and CENIK.STORITEV_ID = TIP_PROSTOR_STORITEV.STORITEV_ID'+
                   ' and TIP_PROSTOR_STORITEV.TIP_PROSTOR_ID = '+IntToStr(Tip_G) +
                  ' order by CENIK.NAZIV';
    end;
  end;

  function UkazniStavekPrikazTip : string;
  begin
    if Pog_G >= SKU_CENIK then begin   { hotelski cenik }
        Result := 'select CENIK.NAZIV, CENIK.STORITEV_ID, CENIK.VRSTA_STORITVE, CENIK.CENIK_AI, '+
                         'VRSTA_STORITVE.NAZIV as NazivVrste, CENIK_VR.CENA as CenaStoritve, VALUTA.OZNAKA, CENIK_VR.VALUTA_ID, '+
                         'CENIK.DAT_VELJ_OD, CENIK.DAT_VELJ_DO, '+
                         'cast(null as char(20)) as BC_1, '+
                         'cast(null as char(10)) as ID_GASTRO, '+
                         'cast(null as char(30)) as NAZIV_GASTRO, '+
                         'cast(null as char(30)) as STR_MESTO, '+
                         'cast(null as char(10)) as POGODBA, '+
                         'coalesce(TP.NAZIV,to_char(STP.TIP_PROSTOR_ID)) as TIP_PROSTORA '+
                  'from CENIK '+
                      ' left outer join STORITEV_TIP_PROSTOR STP on STP.OBRAT_ID = CENIK.OBRAT_ID '+
                                                              ' and STP.VRSTA_STORITVE = CENIK.VRSTA_STORITVE '+
                                                              ' and STP.STORITEV_ID = CENIK.STORITEV_ID '+
                                                              ' and STP.TIP_PROSTOR_ID = '+IntToStr(Tip_G) +
                      ' left outer join TIP_PROSTOR TP on TP.TIP_PROSTOR_ID = STP.TIP_PROSTOR_ID '+
                                                    ' and TP.VRSTA_PROSTORA = 0 '+
                     ', CENIK_VR, VALUTA, VRSTA_STORITVE '+
                  'where CENIK.CENIK_AI = CENIK_VR.SES_CENIK_AI'+
                   ' and CENIK_VR.VALUTA_ID = '+IntToStr(Valuta_G) +
                   ' and VALUTA.VALUTA_ID = '+IntToStr(Valuta_G) +
                   ' and CENIK.VRSTA_STORITVE = VRSTA_STORITVE.VRSTA_STORITVE'+
                   ' and CENIK.POGODBA_ID = '+IntToStr(Pog_G) +
                   ' and CENIK.OBRAT_ID = '+IntToStr(Obrat_G) +
                   ' and CENIK.DAT_VELJ_OD = '+FormatSQLDate(DatumCenika)+
                   ' and CENIK.VRSTA_STORITVE = '+IntToStr(Vrsta_G) +
                   ' and coalesce(CENIK.NEAKTIVNO,''0'')<>''1'''+
                  ' order by CENIK.NAZIV';
    end
    else begin             { pogodbeni cenik }
        Result := 'select CENIK.NAZIV, CENIK.STORITEV_ID, CENIK.VRSTA_STORITVE, CENIK.CENIK_AI, '+
                         'VRSTA_STORITVE.NAZIV as NazivVrste, CENIK_VR.CENA as CenaStoritve, VALUTA.OZNAKA, CENIK_VR.VALUTA_ID, '+
                         'CENIK.DAT_VELJ_OD, CENIK.DAT_VELJ_DO, '+
                         'cast(null as char(20)) as BC_1, '+
                         'cast(null as char(10)) as ID_GASTRO, '+
                         'cast(null as char(30)) as NAZIV_GASTRO, '+
                         'cast(null as char(30)) as STR_MESTO, '+
                         'cast(null as char(10)) as POGODBA, '+
                         'coalesce(TP.NAZIV,to_char(STP.TIP_PROSTOR_ID)) as TIP_PROSTORA '+
                  'from CENIK '+
                      ' left outer join STORITEV_TIP_PROSTOR STP on STP.OBRAT_ID = CENIK.OBRAT_ID '+
                                                              ' and STP.VRSTA_STORITVE = CENIK.VRSTA_STORITVE '+
                                                              ' and STP.STORITEV_ID = CENIK.STORITEV_ID '+
                                                              ' and STP.TIP_PROSTOR_ID = '+IntToStr(Tip_G) +
                      ' left outer join TIP_PROSTOR TP on TP.TIP_PROSTOR_ID = STP.TIP_PROSTOR_ID '+
                                                    ' and TP.VRSTA_PROSTORA = 0 '+
                     ', CENIK_VR, VALUTA, VRSTA_STORITVE '+
                  'where CENIK.CENIK_AI = CENIK_VR.SES_CENIK_AI'+
                   ' and CENIK_VR.VALUTA_ID = '+IntToStr(Valuta_G) +
                   ' and VALUTA.VALUTA_ID = '+IntToStr(Valuta_G) +
                   ' and CENIK.VRSTA_STORITVE = VRSTA_STORITVE.VRSTA_STORITVE'+
                   ' and CENIK.POGODBA_ID = '+IntToStr(Pog_G) +
                   ' and CENIK.OBRAT_ID = '+IntToStr(Obrat_G) +
                   ' and CENIK.DAT_VELJ_OD <= '+FormatSQLDate(Datum_G)+
                   ' and CENIK.DAT_VELJ_DO >= '+FormatSQLDate(Datum_G)+
                   ' and CENIK.VRSTA_STORITVE = '+IntToStr(Vrsta_G) +
                   ' and coalesce(CENIK.NEAKTIVNO,''0'')<>''1'''+
                  ' order by CENIK.NAZIV';
    end;
  end;

  function UkazniStavekDnevneCene : string;
  begin
      Result := 'select distinct CENIK.NAZIV, CENIK.STORITEV_ID, CENIK.VRSTA_STORITVE, CENIK.CENIK_AI, '+
                       'VRSTA_STORITVE.NAZIV as NazivVrste, CENIK_DNEVNI.CENA_IZHODNA as CenaStoritve, VALUTA.OZNAKA, CENIK_DNEVNI.VALUTA_ID, '+
                       'CENIK.DAT_VELJ_OD, CENIK.DAT_VELJ_DO, '+
                       'cast(null as char(20)) as BC_1, '+
                       'cast(null as char(10)) as ID_GASTRO, '+
                       'cast(null as char(30)) as NAZIV_GASTRO, '+
                       'cast(null as char(30)) as STR_MESTO, '+
                       'cast(null as char(10)) as POGODBA, '+
                       'cast(coalesce(TP.NAZIV,cast(STP.TIP_PROSTOR_ID as char)) as char(20)) as TIP_PROSTORA '+
                ' from CENIK_DNEVNI '+
                     ' inner join CENIK on CENIK.CENIK_AI = CENIK_DNEVNI.CENIK_AI '+
                     ' inner join VALUTA on VALUTA.VALUTA_ID = CENIK_DNEVNI.VALUTA_ID '+
                     ' inner join VRSTA_STORITVE on VRSTA_STORITVE.VRSTA_STORITVE = CENIK_DNEVNI.VRSTA_STORITVE '+
                     ' left outer join STORITEV_TIP_PROSTOR STP on STP.OBRAT_ID = CENIK.OBRAT_ID '+
                                                             ' and STP.VRSTA_STORITVE = CENIK.VRSTA_STORITVE '+
                                                             ' and STP.STORITEV_ID = CENIK.STORITEV_ID '+
                                                             ' and STP.TIP_PROSTOR_ID = '+IntToStr(Tip_G)+
                     ' left outer join TIP_PROSTOR TP on TP.TIP_PROSTOR_ID = case when CENIK_DNEVNI.TIP_PROSTOR_ID<>0 then CENIK_DNEVNI.TIP_PROSTOR_ID else STP.TIP_PROSTOR_ID end '+
                                                   ' and TP.VRSTA_PROSTORA = 0 '+
               ' where CENIK_DNEVNI.POGODBA_ID = '+IntToStr(Pog_G) +
                 ' and CENIK_DNEVNI.OBRAT_ID = '+IntToStr(Obrat_G) +
                 ' and CENIK_DNEVNI.DATUM between '+FormatSQLDate(Datum_G)+' and '+FormatSQLDate(Datum_G)+
                 ' and CENIK_DNEVNI.VRSTA_STORITVE =  '+IntToStr(Vrsta_G) +
                 ' and CENIK_DNEVNI.VALUTA_ID = '+IntToStr(Valuta_G) +
                 ' and (CENIK_DNEVNI.TIP_PROSTOR_ID = '+IntToStr(Tip_G)+' or CENIK_DNEVNI.TIP_PROSTOR_ID=0)'+
                 ' and coalesce(CENIK.NEAKTIVNO,''0'')<>''1'''+
                ' order by CENIK.NAZIV';
  end;

  function CenikOK : boolean;
  var
    Stavek : string;
  begin
    Result := false;
    if (Vrsta_g=bivanje) AND DnevneCene_prm then
      Stavek := 'select Count(1) CNT '+
                'from CENIK_DNEVNI '+
                'where CENIK_DNEVNI.POGODBA_ID = '+IntToStr(Pog_G) +
                 ' and CENIK_DNEVNI.OBRAT_ID = '+IntToStr(Obrat_G) +
                 ' and CENIK_DNEVNI.DATUM between '+FormatSQLDate(Datum_G)+' and '+FormatSQLDate(Datum_G)+
                 ' and CENIK_DNEVNI.VRSTA_STORITVE =  '+IntToStr(Vrsta_G) +
                 ' and CENIK_DNEVNI.VALUTA_ID = '+IntToStr(Valuta_G) +
                 ' and (CENIK_DNEVNI.TIP_PROSTOR_ID = '+IntToStr(Tip_G)+' or CENIK_DNEVNI.TIP_PROSTOR_ID=0)'
    else if Pog_G >= SKU_CENIK then   { hotelski cenik }
      Stavek := 'select Count(1) CNT '+
                'from CENIK, CENIK_VR, TIP_PROSTOR_STORITEV '+
                'where CENIK.CENIK_AI = CENIK_VR.SES_CENIK_AI'+
                 ' and CENIK_VR.VALUTA_ID = '+IntToStr(Valuta_G) +
                 ' and CENIK.POGODBA_ID = '+IntToStr(Pog_G) +
                 ' and CENIK.OBRAT_ID = '+IntToStr(Obrat_G) +
                 ' and CENIK.DAT_VELJ_OD = '+FormatSQLDate(DatumCenika)+
                 ' and CENIK.VRSTA_STORITVE = '+IntToStr(Vrsta_G) +
                 ' and coalesce(CENIK.NEAKTIVNO,''0'')<>''1'''+
                 ' and CENIK.STORITEV_ID = TIP_PROSTOR_STORITEV.STORITEV_ID'+
                 ' and TIP_PROSTOR_STORITEV.TIP_PROSTOR_ID = '+IntToStr(Tip_G) +
                ' order by CENIK.NAZIV'
    else
      Stavek := 'select Count(1) CNT '+
                'from CENIK, CENIK_VR, TIP_PROSTOR_STORITEV '+
                'where CENIK.CENIK_AI = CENIK_VR.SES_CENIK_AI'+
                 ' and CENIK_VR.VALUTA_ID = '+IntToStr(Valuta_G) +
                 ' and CENIK.POGODBA_ID = '+IntToStr(Pog_G) +
                 ' and CENIK.OBRAT_ID = '+IntToStr(Obrat_G) +
                 ' and CENIK.DAT_VELJ_OD <= '+FormatSQLDate(Datum_G)+
                 ' and CENIK.DAT_VELJ_DO >= '+FormatSQLDate(Datum_G)+
                 ' and CENIK.VRSTA_STORITVE = '+IntToStr(Vrsta_G) +
                 ' and coalesce(CENIK.NEAKTIVNO,''0'')<>''1'''+
                 ' and CENIK.STORITEV_ID = TIP_PROSTOR_STORITEV.STORITEV_ID'+
                 ' and TIP_PROSTOR_STORITEV.TIP_PROSTOR_ID = '+IntToStr(Tip_G) +
                ' order by CENIK.NAZIV';

    dmSQL.Query(Stavek, 'dbRecepc');

    if (not dmSQL.Prazno) then
      Result := dmSQL.SQL.FieldByName('CNT').AsInteger > 0;

  end;

begin
  { iskanje pravega cenika }
  with dmStor_Cenik do
    if (Vrsta_g=bivanje) AND DnevneCene_prm AND CenikOK then begin
      sqlDnevniCenik.Close;
      sqlDnevniCenik.SQL.Clear;
      sqlDnevniCenik.SQL.Add(UkazniStavekDnevneCene);
      sqlDnevniCenik.Open;
      Result := true;
    end
    else if (Vrsta_g=bivanje) AND (Recepcija_prm<>'DOBRNA') AND CenikPoTipih_prm AND (Tip_G<>0) AND CenikOK then begin
      sqlDnevniCenik.Close;
      sqlDnevniCenik.SQL.Clear;
      sqlDnevniCenik.SQL.Add(UkazniStavekPoTipih);
      sqlDnevniCenik.Open;
      Result := true;
    end
    else if (Vrsta_g=bivanje) AND (Recepcija_prm='BLED_GHT') AND (Tip_G<>0) then begin
      sqlDnevniCenik.Close;
      sqlDnevniCenik.SQL.Clear;
      sqlDnevniCenik.SQL.Add(UkazniStavekPrikazTip);
      sqlDnevniCenik.Open;
      Result := true;
    end
    else if (Vrsta_G=Dodatne) AND (Pogodba_g<>0)then begin
      sqlDnevniCenik.Close;
      sqlDnevniCenik.SQL.Clear;
      sqlDnevniCenik.SQL.Add(UkazniStavekDS_in_Pogodba);
      sqlDnevniCenik.Open;
      Result := true;
    end
    else begin
      sqlDnevniCenik.Close;
      sqlDnevniCenik.SQL.Clear;
      if (Recepcija_prm='DOBRNA') OR
         (Vrsta_G=Dajatve) OR
         (Vrsta_G=Gastro) OR
         ((Vrsta_G=Dodatne) AND (Recepcija_prm<>'GOLF')) then
        sqlDnevniCenik.SQL.Add(UkazniStavekDobrna)
      else
        sqlDnevniCenik.SQL.Add(UkazniStavek);
      sqlDnevniCenik.Open;
      Result := true;
    end;
end;

procedure TdmStor_Cenik.ListaCenikaUserButton1Click(Sender: TObject;
  LookupTable: TDataSet);
begin
  if Ticketing_prm then begin
    OdVrsteStor := Gastro;
    DoVrsteStor := Gastro;
    Pog_G       := IND_CENIK;
    Pogodba_g   := 0;
    Obrat_G     := TicketCenik_prm;
    DatumCenika_OK;
    ListaCenika.Caption := PrevedenTekst('Cenik storitev - Individualni');
  end

  else if (Vrsta_G = Zdravstvo) AND (ZDR_Cenik_prm<>0) AND (ZDR_Cenik2_prm<>0) then begin
    Obrat_G  := ZDR_Cenik_prm;
    DatumCenika_OK;
  end

  else if IzbiraDS_cenika_prm then begin
    if OdVrsteStor = Dodatne then begin
      OdVrsteStor := Zdr_stor;
      DoVrsteStor := Zdravstvo1;
    end
    else begin
      OdVrsteStor := Dodatne;
      DoVrsteStor := Dodatne;
    end;
  end

  else begin
    OdVrsteStor := Dodatne;
    DoVrsteStor := Dodatne;
  end;

  PripraviCenikOK;
end;

procedure TdmStor_Cenik.ListaCenikaUserButton2Click(Sender: TObject;
  LookupTable: TDataSet);
begin
  if Ticketing_prm then begin
    OdVrsteStor := Gastro;
    DoVrsteStor := Gastro;
    Pog_G       := SKU_CENIK;
    Pogodba_g   := 0;
    Obrat_G     := TicketCenik_prm;
    DatumCenika_OK;
    ListaCenika.Caption := PrevedenTekst('Cenik storitev - Skupinski');
  end

  else if (Vrsta_G = Zdravstvo) AND (ZDR_Cenik_prm<>0) AND (ZDR_Cenik2_prm<>0) then begin
    Obrat_G  := ZDR_Cenik2_prm;
    DatumCenika_OK;
  end

  else if IzbiraDS_cenika_prm then begin
    sqlCeniki.Close;
    sqlCeniki.paramByName('MaxPogCen').AsInteger:=MAX_POG_CENIK;
    sqlCeniki.paramByName('Obrat').AsInteger:=Obrat_G;
    sqlCeniki.paramByName('DatOd').AsDateTime:=Date;
    sqlCeniki.paramByName('DatDo').AsDateTime:=Date;
    sqlCeniki.Open;
    sqlCeniki.Locate('CENIK_ID',IND_CENIK,[]);

    if LookUpCeniki.Execute then begin
      Pog_G    := sqlCenikiCENIK_ID.AsInteger;
      Pogodba_g:= 0;   // !!! 22.05.2026
      DatumCenika_OK;
      ListaCenika.Caption := PrevedenTekst('Cenik storitev - Skupinski');
    end;
    sqlCeniki.Close;
  end

  else begin
    OdVrsteStor := Zdr_stor;
    DoVrsteStor := Zdravstvo1;
  end;

  PripraviCenikOK;
end;


function TdmStor_Cenik.DatumCenika_OK : boolean;
begin
  with dmStor_Cenik do begin
    if Pog_G >= SKU_CENIK then begin   { hotelski cenik }
      sqlZadnjiCenik.close;
      sqlZadnjiCenik.SQL.Clear;
      sqlZadnjiCenik.SQL.Add('SELECT MAX(DAT_VELJ_OD) as ZADNJI_DATUM FROM CENIK'+
                             ' where DAT_VELJ_OD <= '+FormatSQLDate(Datum_G)+
                               ' AND OBRAT_ID='+IntToStr(Obrat_G)+
                               ' AND POGODBA_ID='+IntToStr(Pog_G));

      sqlZadnjiCenik.open;

      if not (sqlZadnjiCenik.Eof AND sqlZadnjiCenik.Bof) AND
         (sqlZadnjiCenik['ZADNJI_DATUM'] <> Null) then begin

        result:=true;
        DatumCenika:=sqlZadnjiCenikZADNJI_DATUM.AsDateTime;
      end;
      sqlZadnjiCenik.close;

    end
    else                { pogodbeni cenik }
      result:=true;
  end;
end;

function IzberiStoritevCenika(Vrs,Pg,Obr,Val,Tip : LongInt;
                              Dat : TDateTime; Skr : boolean;
                              var VrstaStor,Storitev_id,ValutaOut,Cenik_ai : LongInt;
                              var Cena : Double) : boolean;
var s,s1:String;
    i:Integer;

  procedure PostaviVrednosti;
  begin
    with dmStor_Cenik do begin
      Vrsta_G  := Vrs;
      Pog_G    := Pg;
      Pogodba_g:= 0;
      Obrat_G  := Obr;
      Valuta_G := Val;
      Tip_G    := Tip;
      Datum_G  := Dat;
      Skrij    := Skr;

      {VrstaStor := 0;
      Storitev_id := 0;}
      Cenik_ai := 0;
      Cena := 0;
    end;
  end;

begin
  PostaviVrednosti;

  with dmStor_Cenik do begin

    OdVrsteStor := Dodatne;
    if (Recepcija_prm='KRKA_ZDR') OR (Recepcija_prm='OLIMJE') then
      DoVrsteStor := Zdravstvo1
    else if Paketi <> 0 then
      DoVrsteStor := Paketi
    else
      DoVrsteStor := Zdr_stor;

    if DatumCenika_OK then begin

      if PripraviCenikOK then begin


        if IzbiraDS_cenika_prm AND (Vrsta_G = Dodatne) then begin
          ListaCenika.UserButton1Caption := PrevedenTekst('&Dodat./zdrav.');
          ListaCenika.UserButton2Caption := PrevedenTekst('&Izbira cenika');
        end
        else if (Vrsta_G = Zdravstvo) AND (ZDR_Cenik_prm<>0) AND (ZDR_Cenik2_prm<>0) then begin
          ListaCenika.UserButton1Caption := ZDR_CenikIme_prm;
          ListaCenika.UserButton2Caption := ZDR_Cenik2Ime_prm;
        end
        else if ((Recepcija_prm='KRKA_ZDR')OR(Recepcija_prm='OLIMJE'))  AND (Vrsta_G = Dodatne) then begin
          ListaCenika.UserButton1Caption := PrevedenTekst('&Dodatne');
          ListaCenika.UserButton2Caption := PrevedenTekst('&Zdravstvo');
        end
        else if Ticketing_prm then begin
          ListaCenika.UserButton1Caption := PrevedenTekst('&Ticketing - ind');
          ListaCenika.UserButton2Caption := PrevedenTekst('&Ticketing - skup');
        end;

        if (Pog_G<=MAX_POG_CENIK) then
          ListaCenika.Caption := PrevedenTekst('Pogodbeni cenik storitev - pogodba št.: ')+IntToStr(Pog_G)
        else begin
          ListaCenika.Caption := PrevedenTekst('Cenik storitev - ');
          dmsql.query('SELECT * FROM VRSTA_CENIKA WHERE CENIK_ID='+IntToStr(Pog_G)+
                                                  ' AND REC_ZDR='+IntToStr(1),'DBRECEPC');
          if (not dmsql.Prazno) AND
             (dmsql.sql.fieldbyname('CENIK_ID').AsInteger = Pog_G) then
            ListaCenika.Caption := ListaCenika.Caption + dmsql.sql.fieldbyname('NAZIV').AsString;

          if not (sqlDnevniCenik.Bof AND sqlDnevniCenik.Eof)  then begin
            ListaCenika.Caption := ListaCenika.Caption +
                                   '      Veljavnost '+ FormatDateTime('dd.mm.yyyy',sqlDnevniCenikDAT_VELJ_OD.AsDateTime);
            if sqlDnevniCenikDAT_VELJ_DO.AsString<>'30.12.1899' then
              ListaCenika.Caption := ListaCenika.Caption +
                                                ' - ' + FormatDateTime('dd.mm.yyyy',sqlDnevniCenikDAT_VELJ_DO.AsDateTime)
            else
              ListaCenika.Caption := ListaCenika.Caption + ' -->';
          end;
        end;

        {if Pog_G=IND_CENIK then
          ListaCenika.Caption := 'Individualni cenik storitev'
        else if Pog_G=SKU_CENIK then
          ListaCenika.Caption := 'Skupinski cenik storitev'
        else
          ListaCenika.Caption := 'Pogodbeni cenik storitev - pogodba št.: '+IntToStr(Pog_G);}

        if Skrij AND SkrijPogodbeneCene(Pog_G) then
          sqlDnevniCenikCENASTORITVE.DisplayFormat := 'xxxxx'
        else
          sqlDnevniCenikCENASTORITVE.DisplayFormat := '##,###,##0.00';



        if (VrstaStor<>0) AND (VrstaStor<Gastro) AND (Storitev_id<>0) then begin
          sqlDnevniCenik.Locate('VRSTA_STORITVE;STORITEV_ID',vararrayof([VrstaStor,Storitev_id]),[]);
        end;

        sqlDnevniCenikID_GASTRO.Visible := (Vrsta_G = Dodatne) AND (Recepcija_prm='BLED_GHT');
        sqlDnevniCenikNAZIV_GASTRO.Visible := (Vrsta_G = Dodatne) AND (Recepcija_prm='BLED_GHT');
        sqlDnevniCenikSTR_MESTO.Visible := (Vrsta_G = Dodatne) AND (Recepcija_prm='BLED_GHT');
        sqlDnevniCenikPOGODBA.Visible := false;
        sqlDnevniCenikTIP_PROSTORA.Visible := (Vrsta_G = Bivanje) AND (Recepcija_prm='BLED_GHT');

        ListaCenika.Selected := ListaCenika.ControlType;

{!!!!!
        for i:=0 to ListaCenika.Selected.Count -1 do begin
           s:=leftstr( ListaCenika.Selected[i],posex(#9,ListaCenika.Selected[i],POS(#9,ListaCenika.Selected[i])+1));
           s1:=Rightstr(ListaCenika.Selected[i],length(ListaCenika.Selected[i])-length(s));

           ListaCenika.Selected[i]:=s+ PrevedenTekst(s1);
        end;
!!!!!}

        LC_SearchValue := '';
        LC_found := false;

        if ListaCenika.Execute AND
           ( (LC_SearchValue = '') OR
             ((LC_SearchValue<>'') AND LC_found) ) then begin
          VrstaStor := sqlDnevniCenikVRSTA_STORITVE.AsInteger;
          Storitev_id := sqlDnevniCenikSTORITEV_ID.AsInteger;
          ValutaOut := sqlDnevniCenikVALUTA_ID.AsInteger;
          Cenik_ai := sqlDnevniCenikCENIK_AI.AsInteger;
          Cena := sqlDnevniCenikCenaStoritve.AsFloat;

          Result := true;
        end
        else
          Result := false;
      end;
      sqlDnevniCenik.Close;
    end
    else
      Result := false;

    ListaCenika.UserButton1Caption := '';
    ListaCenika.UserButton2Caption := '';
  end;
end;


function IzberiStoritev_CenikainPogodbe(Vrs,Pg,Pogodb,Obr,Val,Tip : LongInt;
                                        Dat : TDateTime; Skr : boolean;
                                        var Pogodba,VrstaStor,Storitev_id,ValutaOut,Cenik_ai : LongInt;
                                        var Cena : Double) : boolean;
var s,s1:String;
    i:Integer;

  procedure PostaviVrednosti;
  begin
    with dmStor_Cenik do begin
      Vrsta_G  := Vrs;
      Pog_G    := Pg;
      Pogodba_g:= Pogodb;
      Obrat_G  := Obr;
      Valuta_G := Val;
      Tip_G    := Tip;
      Datum_G  := Dat;
      Skrij    := Skr;

      {VrstaStor := 0;
      Storitev_id := 0;}
      Cenik_ai := 0;
      Cena := 0;
    end;
  end;

begin
  PostaviVrednosti;

  with dmStor_Cenik do begin

    OdVrsteStor := Dodatne;
    if (Recepcija_prm='KRKA_ZDR') OR (Recepcija_prm='OLIMJE') then
      DoVrsteStor := Zdravstvo1
    else if Paketi <> 0 then
      DoVrsteStor := Paketi
    else
      DoVrsteStor := Zdr_stor;

    if DatumCenika_OK then begin

      if PripraviCenikOK then begin


        if IzbiraDS_cenika_prm AND (Vrsta_G = Dodatne) then begin
          ListaCenika.UserButton1Caption := PrevedenTekst('&Dodat./zdrav.');
          ListaCenika.UserButton2Caption := PrevedenTekst('&Izbira cenika');
        end
        else if (Vrsta_G = Zdravstvo) AND (ZDR_Cenik_prm<>0) AND (ZDR_Cenik2_prm<>0) then begin
          ListaCenika.UserButton1Caption := ZDR_CenikIme_prm;
          ListaCenika.UserButton2Caption := ZDR_Cenik2Ime_prm;
        end
        else if ((Recepcija_prm='KRKA_ZDR')OR(Recepcija_prm='OLIMJE'))  AND (Vrsta_G = Dodatne) then begin
          ListaCenika.UserButton1Caption := PrevedenTekst('&Dodatne');
          ListaCenika.UserButton2Caption := PrevedenTekst('&Zdravstvo');
        end
        else if Ticketing_prm then begin
          ListaCenika.UserButton1Caption := PrevedenTekst('&Ticketing - ind');
          ListaCenika.UserButton2Caption := PrevedenTekst('&Ticketing - skup');
        end;

        if (Pog_G<=MAX_POG_CENIK) then
          ListaCenika.Caption := PrevedenTekst('Pogodbeni cenik storitev - pogodba št.: ')+IntToStr(Pog_G)
        else begin
          ListaCenika.Caption := PrevedenTekst('Cenik storitev - ');
          dmsql.query('SELECT * FROM VRSTA_CENIKA WHERE CENIK_ID='+IntToStr(Pog_G)+
                                                  ' AND REC_ZDR='+IntToStr(1),'DBRECEPC');
          if (not dmsql.Prazno) AND
             (dmsql.sql.fieldbyname('CENIK_ID').AsInteger = Pog_G) then
            ListaCenika.Caption := ListaCenika.Caption + dmsql.sql.fieldbyname('NAZIV').AsString;

          if not (sqlDnevniCenik.Bof AND sqlDnevniCenik.Eof)  then
            ListaCenika.Caption := ListaCenika.Caption +
                                   '      Veljavnost '+ FormatDateTime('dd.mm.yyyy',sqlDnevniCenikDAT_VELJ_OD.AsDateTime) +
                                                ' - ' + FormatDateTime('dd.mm.yyyy',sqlDnevniCenikDAT_VELJ_DO.AsDateTime);
        end;

        {if Pog_G=IND_CENIK then
          ListaCenika.Caption := 'Individualni cenik storitev'
        else if Pog_G=SKU_CENIK then
          ListaCenika.Caption := 'Skupinski cenik storitev'
        else
          ListaCenika.Caption := 'Pogodbeni cenik storitev - pogodba št.: '+IntToStr(Pog_G);}

        if Skrij AND SkrijPogodbeneCene(Pog_G) then
          sqlDnevniCenikCENASTORITVE.DisplayFormat := 'xxxxx'
        else
          sqlDnevniCenikCENASTORITVE.DisplayFormat := '##,###,##0.00';



        if (VrstaStor<>0) AND (VrstaStor<Gastro) AND (Storitev_id<>0) then begin
          sqlDnevniCenik.Locate('VRSTA_STORITVE;STORITEV_ID',vararrayof([VrstaStor,Storitev_id]),[]);
        end;

        sqlDnevniCenikID_GASTRO.Visible := (Vrsta_G = Dodatne) AND (Recepcija_prm='BLED_GHT');
        sqlDnevniCenikNAZIV_GASTRO.Visible := (Vrsta_G = Dodatne) AND (Recepcija_prm='BLED_GHT');
        sqlDnevniCenikSTR_MESTO.Visible := (Vrsta_G = Dodatne) AND (Recepcija_prm='BLED_GHT');
        sqlDnevniCenikPOGODBA.Visible := true;
        sqlDnevniCenikTIP_PROSTORA.Visible := false;

        ListaCenika.Selected := ListaCenika.ControlType;

{!!!!!
        for i:=0 to ListaCenika.Selected.Count -1 do begin
           s:=leftstr( ListaCenika.Selected[i],posex(#9,ListaCenika.Selected[i],POS(#9,ListaCenika.Selected[i])+1));
           s1:=Rightstr(ListaCenika.Selected[i],length(ListaCenika.Selected[i])-length(s));

           ListaCenika.Selected[i]:=s+ PrevedenTekst(s1);
        end;
!!!!!}

        LC_SearchValue := '';
        LC_found := false;

        if ListaCenika.Execute AND
           ( (LC_SearchValue = '') OR
             ((LC_SearchValue<>'') AND LC_found) ) then begin
          if sqlDnevniCenikPOGODBA.AsString<>'' then
            Pogodba := sqlDnevniCenikPOGODBA.AsInteger
          else
            Pogodba := Pog_G;
          VrstaStor := sqlDnevniCenikVRSTA_STORITVE.AsInteger;
          Storitev_id := sqlDnevniCenikSTORITEV_ID.AsInteger;
          ValutaOut := sqlDnevniCenikVALUTA_ID.AsInteger;
          Cenik_ai := sqlDnevniCenikCENIK_AI.AsInteger;
          Cena := sqlDnevniCenikCenaStoritve.AsFloat;

          Result := true;
        end
        else
          Result := false;
      end;
      sqlDnevniCenik.Close;
    end
    else
      Result := false;

    ListaCenika.UserButton1Caption := '';
    ListaCenika.UserButton2Caption := '';
  end;
end;



{------------------------------------------------------------------------}

function CenaStoritveNaDan(Pog,Obrat,Vrsta,Stor,Valuta : LongInt;
                           Datum : TDateTime;
                           var Cenik_ai : LongInt) : Double;
begin
  Result := 0;
  Cenik_ai := 0;

  if Pog >= SKU_CENIK then    { hotelski cenik }
    dmSQL.Query('select CENIK_VR.CENA as CENA,CENIK.CENIK_AI from CENIK_VR,CENIK ' +
                ' where CENIK_VR.SES_CENIK_AI = CENIK.CENIK_AI' +
                  ' and CENIK_VR.VALUTA_ID = '+IntToStr(Valuta)+
                  ' and CENIK.POGODBA_ID = '+IntToStr(Pog)+
                  ' and CENIK.OBRAT_ID = ' +IntToStr(Obrat)+
                  ' and CENIK.VRSTA_STORITVE = ' +IntToStr(Vrsta)+
                  ' and CENIK.STORITEV_ID = ' +IntToStr(Stor)+
                  ' and CENIK.DAT_VELJ_OD = (select MAX(DAT_VELJ_OD) from CENIK'+
                                            ' where DAT_VELJ_OD <= '+FormatSQLDate(Datum)+
                                              ' and OBRAT_ID='+IntToStr(Obrat)+
                                              ' and POGODBA_ID='+IntToStr(Pog)+')', 'dbRecepc')
  else                { pogodbeni cenik }
    dmSQL.Query('select CENIK_VR.CENA as CENA,CENIK.CENIK_AI from CENIK_VR,CENIK ' +
                ' where CENIK_VR.SES_CENIK_AI = CENIK.CENIK_AI' +
                  ' and CENIK_VR.VALUTA_ID = '+IntToStr(Valuta)+
                  ' and CENIK.POGODBA_ID = '+IntToStr(Pog)+
                  ' and CENIK.OBRAT_ID = ' +IntToStr(Obrat)+
                  ' and CENIK.VRSTA_STORITVE = ' +IntToStr(Vrsta)+
                  ' and CENIK.STORITEV_ID = ' +IntToStr(Stor)+
                  ' and CENIK.DAT_VELJ_OD <= '+FormatSQLDate(Datum)+
                  ' and CENIK.DAT_VELJ_DO >= '+FormatSQLDate(Datum), 'dbRecepc');

  if (not dmSQL.Prazno) then begin
    Result := dmSQL.SQL.FieldByName('CENA').AsFloat;
    Cenik_ai := dmSQL.SQL.FieldByName('CENIK_AI').AsInteger;
  end;
end;

function CenaStoritveNaDan_DnevneCene(Pog,Obrat,TP,Vrsta,Stor,Valuta : LongInt;
                           Datum,DatPaket : TDateTime;
                           var Cenik_ai : LongInt;
                           var PaketDS : Double) : Double;
var
  OK : boolean;
begin
  OK := false;
  if DnevneCene_prm then begin

    with dmStor_cenik do begin
      sqlCena_dnevni.Close;
      sqlCena_dnevni.paramByName('PogId').AsInteger:=Pog;
      sqlCena_dnevni.paramByName('ObrId').AsInteger:=Obrat;
      sqlCena_dnevni.ParamByName('VS').AsInteger := Vrsta;
      sqlCena_dnevni.ParamByName('Sid').AsInteger := Stor;
      sqlCena_dnevni.ParamByName('ValId').AsInteger := Valuta;
      sqlCena_dnevni.ParamByName('TP_id').AsInteger := TP;
      sqlCena_dnevni.paramByName('Datum').AsDateTime:=Datum;
//      sqlCena_dnevni.paramByName('DatPak').AsDateTime:=DatPaket;
      sqlCena_dnevni.Open;
      if not (sqlCena_dnevni.Eof AND sqlCena_dnevni.Bof) then begin
        OK := true;
        if Vrsta=5 then begin
          Result := sqlCena_dnevniCENA_SIT.AsFloat + sqlCena_dnevniPAKET_DS.AsInteger;
          PaketDS := 0;
        end
        else begin
          Result := sqlCena_dnevniCENA_SIT.AsFloat;
          PaketDS := sqlCena_dnevniPAKET_DS.AsInteger;
        end;
        Cenik_ai := sqlCena_dnevniCENIK_AI.AsInteger;
      end;
    end;

//    dmSQL.Query('select CENIK_DNEVNI.CENA_IZHODNA as Cena, CENIK_DNEVNI.CENIK_AI ' +
//                ' from CENIK_DNEVNI '+
//               ' where CENIK_DNEVNI.POGODBA_ID = '+IntToStr(Pog) +
//                 ' and CENIK_DNEVNI.OBRAT_ID = '+IntToStr(Obrat) +
//                 ' and CENIK_DNEVNI.DATUM = '+FormatSQLDate(Datum)+
//                 ' and CENIK_DNEVNI.VRSTA_STORITVE =  '+IntToStr(Vrsta) +
//                 ' and CENIK_DNEVNI.STORITEV_ID = ' +IntToStr(Stor)+
//                 ' and CENIK_DNEVNI.VALUTA_ID = '+IntToStr(Valuta) +
//                 ' and (CENIK_DNEVNI.TIP_PROSTOR_ID = '+IntToStr(TP)+' or CENIK_DNEVNI.TIP_PROSTOR_ID=0)', 'dbRecepc');
//    if (not dmSQL.Prazno) then begin
//      OK := true;
//      Result := dmSQL.SQL.FieldByName('CENA').AsFloat;
//      Cenik_ai := dmSQL.SQL.FieldByName('CENIK_AI').AsInteger;
//    end;
  end;

  if not OK then
    Result := CenaStoritveNaDan(Pog,Obrat,Vrsta,Stor,Valuta,Datum, Cenik_ai);
end;



function CenaStoritveNaDan_Paket(Pog,Obrat,Vrsta,Stor,Valuta : LongInt;
                                 DatumOd,DatumDo : TDateTime;
                                 var Cenik_ai,OblikaPaketa : LongInt) : Double;
var
  Koliko : integer;
begin
  Result := 0;
  Cenik_ai := 0;
  OblikaPaketa := 0;

  if Pog >= SKU_CENIK then    { hotelski cenik }
    dmSQL.Query('select CENIK_VR.CENA as CENA,CENIK.CENIK_AI from CENIK_VR,CENIK ' +
                ' where CENIK_VR.SES_CENIK_AI = CENIK.CENIK_AI' +
                  ' and CENIK_VR.VALUTA_ID = '+IntToStr(Valuta)+
                  ' and CENIK.POGODBA_ID = '+IntToStr(Pog)+
                  ' and CENIK.OBRAT_ID = ' +IntToStr(Obrat)+
                  ' and CENIK.VRSTA_STORITVE = ' +IntToStr(Vrsta)+
                  ' and CENIK.STORITEV_ID = ' +IntToStr(Stor)+
                  ' and CENIK.DAT_VELJ_OD = (select MAX(DAT_VELJ_OD) from CENIK'+
                                            ' where DAT_VELJ_OD <= '+FormatSQLDate(DatumOd)+
                                              ' and OBRAT_ID='+IntToStr(Obrat)+
                                              ' and POGODBA_ID='+IntToStr(Pog)+')', 'dbRecepc')
  else                { pogodbeni cenik }
    dmSQL.Query('select CENIK_VR.CENA as CENA,CENIK.CENIK_AI from CENIK_VR,CENIK ' +
                ' where CENIK_VR.SES_CENIK_AI = CENIK.CENIK_AI' +
                  ' and CENIK_VR.VALUTA_ID = '+IntToStr(Valuta)+
                  ' and CENIK.POGODBA_ID = '+IntToStr(Pog)+
                  ' and CENIK.OBRAT_ID = ' +IntToStr(Obrat)+
                  ' and CENIK.VRSTA_STORITVE = ' +IntToStr(Vrsta)+
                  ' and CENIK.STORITEV_ID = ' +IntToStr(Stor)+
                  ' and CENIK.DAT_VELJ_OD <= '+FormatSQLDate(DatumOd)+
                  ' and CENIK.DAT_VELJ_DO >= '+FormatSQLDate(DatumOd), 'dbRecepc');

  if (not dmSQL.Prazno) then begin
    Result := dmSQL.SQL.FieldByName('CENA').AsFloat;
    Cenik_ai := dmSQL.SQL.FieldByName('CENIK_AI').AsInteger;
  end;

  if Vrsta = Paketi then begin
    Koliko := Trunc(DatumDo) - Trunc(DatumOd);
    if Koliko<1 then
      Koliko := 1;

    dmSQL.Query('select SUM(decode(CENIK_SEST.OBLIKA_STORITVE,1,'+IntToStr(Koliko)+',1) * CENIK_SEST.KOLICINA * CENIK_SESTAV_VR.CENA) as CENA, '+
                       'MAX(CENIK_SEST.OBLIKA_STORITVE) as OBLIKA_PAK '+
                 ' from CENIK_SEST, CENIK_SESTAV_VR ' +
                ' where CENIK_SEST.SES_CENIK_AI = CENIK_SESTAV_VR.SES_CENIK_AI' +
                  ' and CENIK_SESTAV_VR.VALUTA_ID = '+IntToStr(Valuta)+
                  ' and CENIK_SEST.CENIK_AI = '+IntToStr(Cenik_ai), 'dbRecepc');
    if (not dmSQL.Prazno) then begin
      OblikaPaketa := dmSQL.SQL.FieldByName('OBLIKA_PAK').AsInteger;
      if OblikaPaketa = 1 then
        Result := dmSQL.SQL.FieldByName('CENA').AsFloat / Koliko
      else
        Result := dmSQL.SQL.FieldByName('CENA').AsFloat;
    end;
  end;
end;

function CenaPaketa_OblikaStor(Pog,Obrat,Vrsta,Stor,Valuta,OblikaStor : LongInt;
                               DatumOd,DatumDo : TDateTime;
                               var Cenik_ai,OblikaPaketa : LongInt) : Double;
var
  Koliko : integer;
begin
  Result := 0;
  Cenik_ai := 0;
  OblikaPaketa := 0;

  if Pog >= SKU_CENIK then    { hotelski cenik }
    dmSQL.Query('select CENIK_VR.CENA as CENA,CENIK.CENIK_AI from CENIK_VR,CENIK ' +
                ' where CENIK_VR.SES_CENIK_AI = CENIK.CENIK_AI' +
                  ' and CENIK_VR.VALUTA_ID = '+IntToStr(Valuta)+
                  ' and CENIK.POGODBA_ID = '+IntToStr(Pog)+
                  ' and CENIK.OBRAT_ID = ' +IntToStr(Obrat)+
                  ' and CENIK.VRSTA_STORITVE = ' +IntToStr(Vrsta)+
                  ' and CENIK.STORITEV_ID = ' +IntToStr(Stor)+
                  ' and CENIK.DAT_VELJ_OD = (select MAX(DAT_VELJ_OD) from CENIK'+
                                            ' where DAT_VELJ_OD <= '+FormatSQLDate(DatumOd)+
                                              ' and OBRAT_ID='+IntToStr(Obrat)+
                                              ' and POGODBA_ID='+IntToStr(Pog)+')', 'dbRecepc')
  else                { pogodbeni cenik }
    dmSQL.Query('select CENIK_VR.CENA as CENA,CENIK.CENIK_AI from CENIK_VR,CENIK ' +
                ' where CENIK_VR.SES_CENIK_AI = CENIK.CENIK_AI' +
                  ' and CENIK_VR.VALUTA_ID = '+IntToStr(Valuta)+
                  ' and CENIK.POGODBA_ID = '+IntToStr(Pog)+
                  ' and CENIK.OBRAT_ID = ' +IntToStr(Obrat)+
                  ' and CENIK.VRSTA_STORITVE = ' +IntToStr(Vrsta)+
                  ' and CENIK.STORITEV_ID = ' +IntToStr(Stor)+
                  ' and CENIK.DAT_VELJ_OD <= '+FormatSQLDate(DatumOd)+
                  ' and CENIK.DAT_VELJ_DO >= '+FormatSQLDate(DatumOd), 'dbRecepc');

  if (not dmSQL.Prazno) then begin
    Result := dmSQL.SQL.FieldByName('CENA').AsFloat;
    Cenik_ai := dmSQL.SQL.FieldByName('CENIK_AI').AsInteger;
  end;

  if Vrsta = Paketi then begin
    Koliko := Trunc(DatumDo) - Trunc(DatumOd);
    if Koliko<1 then
      Koliko := 1;

    dmSQL.Query('select SUM(CENIK_SEST.KOLICINA * CENIK_SESTAV_VR.CENA) as CENA, '+
                       'MAX(CENIK_SEST.OBLIKA_STORITVE) as OBLIKA_PAK '+
                 ' from CENIK_SEST, CENIK_SESTAV_VR ' +
                ' where CENIK_SEST.SES_CENIK_AI = CENIK_SESTAV_VR.SES_CENIK_AI' +
                  ' and CENIK_SESTAV_VR.VALUTA_ID = '+IntToStr(Valuta)+
                  ' and CENIK_SEST.OBLIKA_STORITVE = '+IntToStr(OblikaStor)+
                  ' and CENIK_SEST.CENIK_AI = '+IntToStr(Cenik_ai), 'dbRecepc');
    if (not dmSQL.Prazno) then begin
      OblikaPaketa := dmSQL.SQL.FieldByName('OBLIKA_PAK').AsInteger;
     { if OblikaPaketa = 1 then
        Result := dmSQL.SQL.FieldByName('CENA').AsFloat / Koliko
      else }
        Result := dmSQL.SQL.FieldByName('CENA').AsFloat;
    end;
  end;
end;

{------------------------------------------------------------------------}

function VrednostStoritve(Pog,Obrat,Vrsta,Stor,Valuta : LongInt; D1, D2 : TDateTime) : Double;
begin
  with dmStor_Cenik do begin
    if Valuta=0 then
      Valuta := VodilnaValuta_prm;

    sqlVrednostStor.Close;
    if MsSQL then
      sqlVrednostStor.SQL.Text := sqlVrStor_MsSql.SQL.Text;

    sqlVrednostStor.paramByName('Pog').AsInteger:=Pog;
    sqlVrednostStor.paramByName('Obrat').AsInteger:=Obrat;
    sqlVrednostStor.paramByName('Vrsta').AsInteger:=Vrsta;
    sqlVrednostStor.paramByName('Stor').AsInteger:=Stor;
    sqlVrednostStor.paramByName('Val').AsInteger:=Valuta;
    sqlVrednostStor.paramByName('Dat_Od').AsDateTime:=D1;
    sqlVrednostStor.paramByName('Dat_Do').AsDateTime:=D2;
    sqlVrednostStor.Open;

    Result := sqlVrednostStorVR.AsFloat;
  end;
end;

{------------------------------------------------------------------------}

function AI_StoritveNaDan(Pog,Obrat,Vrsta,Stor : LongInt;
                          Datum : TDateTime) : LongInt;
begin
  Result := 0;

  if Pog >= SKU_CENIK then    { hotelski cenik }
    dmSQL.Query('select CENIK.CENIK_AI from CENIK ' +
                ' where CENIK.POGODBA_ID = '+IntToStr(Pog)+
                  ' and CENIK.OBRAT_ID = ' +IntToStr(Obrat)+
                  ' and CENIK.VRSTA_STORITVE = ' +IntToStr(Vrsta)+
                  ' and CENIK.STORITEV_ID = ' +IntToStr(Stor)+
                  ' and CENIK.DAT_VELJ_OD = (select MAX(DAT_VELJ_OD) from CENIK'+
                                            ' where DAT_VELJ_OD <= '+FormatSQLDate(Datum)+
                                              ' and OBRAT_ID='+IntToStr(Obrat)+
                                              ' and POGODBA_ID='+IntToStr(Pog)+')', 'dbRecepc')
  else                { pogodbeni cenik }
    dmSQL.Query('select CENIK.CENIK_AI from CENIK ' +
                ' where CENIK.POGODBA_ID = '+IntToStr(Pog)+
                  ' and CENIK.OBRAT_ID = ' +IntToStr(Obrat)+
                  ' and CENIK.VRSTA_STORITVE = ' +IntToStr(Vrsta)+
                  ' and CENIK.STORITEV_ID = ' +IntToStr(Stor)+
                  ' and CENIK.DAT_VELJ_OD <= '+FormatSQLDate(Datum)+
                  ' and CENIK.DAT_VELJ_DO >= '+FormatSQLDate(Datum), 'dbRecepc');

  if (not dmSQL.Prazno) then begin
    Result := dmSQL.SQL.FieldByName('CENIK_AI').AsInteger;
  end;
end;

{------------------------------------------------------------------------}

function OsnovnaCenaStoritveNaDan(Pog,Obrat,Vrsta,Stor,Valuta : LongInt;
                                  Datum : TDateTime;
                                  var Cenik_ai,DniPaket : LongInt) : Double;
var
  Tarifa_B : integer;

  function OsnovnaCenaNaDan(Sifra,Valuta : LongInt) : Double;
  begin
    Result := 0;
    DniPaket := 1;
    with dmStor_Cenik do begin
      sqlCenik_ses.Close;
      sqlCenik_ses.paramByName('CenikAi').AsInteger:=Sifra;
      sqlCenik_ses.paramByName('OdVrste').AsInteger:=0;
      sqlCenik_ses.paramByName('DoVrste').AsInteger:=99;
      sqlCenik_ses.paramByName('Val').AsInteger:=Valuta;
      sqlCenik_ses.Open;

      while not sqlCenik_ses.EOF do begin

        if (sqlCenik_ses.FieldByName('VRSTA_STORITVE').AsInteger = Prostor) then
          DniPaket := sqlCenik_ses.FieldByName('KOLICINA').AsInteger;

        {if (sqlCenik_ses.FieldByName('VRSTA_STORITVE').AsInteger < Dodatne) OR
           ( (sqlCenik_ses.FieldByName('VRSTA_STORITVE').AsInteger >= Dodatne) AND
             (sqlCenik_ses.FieldByName('IZPIS_DANE').AsInteger = 1)) AND
             ((not SkrijPaket_prm) OR (SkrijPaketInDavek_prm) OR
              (SkrijPaket_prm AND (Tarifa_B = sqlCenik_ses.FieldByName('TARIFA_ID').AsInteger)) ) then}

        if (sqlCenik_ses.FieldByName('VRSTA_STORITVE').AsInteger < Dodatne) OR
           ( ((sqlCenik_ses.FieldByName('VRSTA_STORITVE').AsInteger >= Dodatne) AND
              (sqlCenik_ses.FieldByName('IZPIS_DANE').AsInteger = 1) ) AND
             ((not SkrijPaket_prm) OR
              (SkrijPaketInDavek_prm) OR
              (SkrijPaket_prm AND (not SkrijPaketIzpis_prm) AND (Tarifa_B = sqlCenik_ses.FieldByName('TARIFA_ID').AsInteger))) ) then

            Result := Result +
                      (sqlCenik_ses.FieldByName('CENA').AsFloat * sqlCenik_ses.FieldByName('KOLICINA').AsInteger);

        sqlCenik_ses.Next;
      end;
      sqlCenik_ses.Close;

      if DniPaket>1 then
        Result := Result / DniPaket;
    end;
  end;

begin
  with dmStor_Cenik do begin
    dmSQL.Query('select CENIK_AI from CENIK ' +
                ' where POGODBA_ID = '+IntToStr(Pog)+
                  ' and OBRAT_ID = ' +IntToStr(Obrat)+
                  ' and VRSTA_STORITVE = ' +IntToStr(Vrsta)+
                  ' and STORITEV_ID = ' +IntToStr(Stor)+
                  ' and DAT_VELJ_OD = (select MAX(DAT_VELJ_OD) from CENIK'+
                                      ' where DAT_VELJ_OD <= '+FormatSQLDate(Datum)+
                                        ' and OBRAT_ID='+IntToStr(Obrat)+
                                        ' and POGODBA_ID='+IntToStr(Pog)+')', 'dbRecepc');

    if (not dmSQL.Prazno) AND
       (dmSQL.SQL.FieldByName('CENIK_AI').AsInteger <> 0) then begin

      Cenik_ai := dmSQL.SQL.FieldByName('CENIK_AI').AsInteger;
      Tarifa_B := PodajTarifoStoritve(Vrsta,Stor);

      Result := OsnovnaCenaNaDan(Cenik_ai,Valuta);
    end

    else begin
      Cenik_ai := 0;
      Result := 0;
      DniPaket := 0;
    end;
  end;
end;

{------------------------------------------------------------------------}
function OsnovnaCenaBivanjaNaDan(Sifra,Valuta : LongInt; var Cena : Double; var DniPaket : LongInt) : boolean;
var
  C : double;
  Tarifa_B : integer;
begin
  Cena := 0;
  DniPaket := 1;
  Result := true;

  Tarifa_B := PodajTarifoBivanja(Sifra);

  with dmStor_Cenik do begin
    sqlCenik_ses.Close;
    sqlCenik_ses.paramByName('CenikAi').AsInteger:=Sifra;
    sqlCenik_ses.paramByName('OdVrste').AsInteger:=0;
    sqlCenik_ses.paramByName('DoVrste').AsInteger:=99;
    sqlCenik_ses.paramByName('Val').AsInteger:=Valuta;
    sqlCenik_ses.Open;

    if not sqlCenik_ses.EOF then begin
      while not sqlCenik_ses.EOF do begin

        if (sqlCenik_ses.FieldByName('VRSTA_STORITVE').AsInteger = Prostor) then
          DniPaket := sqlCenik_ses.FieldByName('KOLICINA').AsInteger;

        if (sqlCenik_ses.FieldByName('VRSTA_STORITVE').AsInteger < Dodatne) OR
           ( ((sqlCenik_ses.FieldByName('VRSTA_STORITVE').AsInteger >= Dodatne) AND
              (sqlCenik_ses.FieldByName('IZPIS_DANE').AsInteger = 1) ) AND
             ((not SkrijPaket_prm) OR
              (SkrijPaketInDavek_prm) OR
              (SkrijPaket_prm AND (not SkrijPaketIzpis_prm) AND (Tarifa_B = sqlCenik_ses.FieldByName('TARIFA_ID').AsInteger))) ) then begin


          {Cena := Cena +
                    (CenaSestavine(sqlCenik_ses.FieldByName('SES_CENIK_AI').AsInteger,Valuta) *
                     sqlCenik_ses.FieldByName('KOLICINA').AsInteger);}

          if CenaSestavine_OK(sqlCenik_ses.FieldByName('SES_CENIK_AI').AsInteger,Valuta, C ) then
            Cena := Cena + (C * sqlCenik_ses.FieldByName('KOLICINA').AsInteger)
          else begin
            Result := false;
            Cena := 0;
            DniPaket := 1;
            Exit;
          end;
        end;

        sqlCenik_ses.Next;
      end;

      if DniPaket>1 then
        Cena := Cena / DniPaket;

      Result := true;
    end
    else begin
      Result := false;
      Cena := 0;
      DniPaket := 1;
    end;
    sqlCenik_ses.Close;
  end;
end;

function OsnovnaCenaBivanjaNaDan_P(Sifra,Valuta : LongInt; var Cena : Double; var DniPaket : LongInt) : boolean;
var
  C : double;
  Tarifa_B : integer;
begin
  Cena := 0;
  DniPaket := 1;
  Result := true;

  Tarifa_B := PodajTarifoBivanja(Sifra);

  with dmStor_Cenik do begin
    sqlCenik_ses.Close;
    sqlCenik_ses.paramByName('CenikAi').AsInteger:=Sifra;
    sqlCenik_ses.paramByName('OdVrste').AsInteger:=0;
    sqlCenik_ses.paramByName('DoVrste').AsInteger:=99;
    sqlCenik_ses.paramByName('Val').AsInteger:=Valuta;
    sqlCenik_ses.Open;

    if not sqlCenik_ses.EOF then begin
      while not sqlCenik_ses.EOF do begin

        if (sqlCenik_ses.FieldByName('VRSTA_STORITVE').AsInteger = Prostor) then
          DniPaket := sqlCenik_ses.FieldByName('KOLICINA').AsInteger;

        if (sqlCenik_ses.FieldByName('VRSTA_STORITVE').AsInteger < Dodatne) OR
           ( ((sqlCenik_ses.FieldByName('VRSTA_STORITVE').AsInteger >= Dodatne) AND
              (sqlCenik_ses.FieldByName('IZPIS_DANE').AsInteger = 1) ) {AND
             ((not SkrijPaket_prm) OR
              (SkrijPaketInDavek_prm) OR
              (SkrijPaket_prm AND (not SkrijPaketIzpis_prm) AND (Tarifa_B = sqlCenik_ses.FieldByName('TARIFA_ID').AsInteger)))} ) then begin


          {Cena := Cena +
                    (CenaSestavine(sqlCenik_ses.FieldByName('SES_CENIK_AI').AsInteger,Valuta) *
                     sqlCenik_ses.FieldByName('KOLICINA').AsInteger);}

          if CenaSestavine_OK(sqlCenik_ses.FieldByName('SES_CENIK_AI').AsInteger,Valuta, C ) then
            Cena := Cena + (C * sqlCenik_ses.FieldByName('KOLICINA').AsInteger)
          else begin
            Result := false;
            Cena := 0;
            DniPaket := 1;
            Exit;
          end;
        end;

        sqlCenik_ses.Next;
      end;

      if DniPaket>1 then
        Cena := Cena / DniPaket;

      Result := true;
    end
    else begin
      Result := false;
      Cena := 0;
      DniPaket := 1;
    end;
    sqlCenik_ses.Close;
  end;
end;

{------------------------------------------------------------------------}

function CenaHotelStoritveNaDan(Pog,Obrat,Vrsta,Stor,Valuta : LongInt;
                                Datum : TDateTime;
                                var Cenik_ai : LongInt) : Double;

  function OsnovnaCenaNaDan(Sifra,Valuta : LongInt) : Double;
  begin
    Result := 0;

    with dmStor_Cenik do begin
      dmSQL.Query('select SUM(CENIK_SESTAV_VR.CENA) as CENA from CENIK_SESTAV_VR,CENIK_SEST ' +
                  ' where CENIK_SEST.SES_CENIK_AI = CENIK_SESTAV_VR.SES_CENIK_AI' +
                    ' and CENIK_SESTAV_VR.VALUTA_ID = '+IntToStr(Valuta)+
                    ' and CENIK_SEST.VRSTA_STORITVE < '+IntToStr(Dodatne)+
                    ' and CENIK_SEST.CENIK_AI = '+IntToStr(Sifra), 'dbRecepc');
      if (not dmSQL.Prazno) then
        Result := dmSQL.SQL.FieldByName('CENA').AsFloat;
    end;
  end;

begin
  with dmStor_Cenik do begin
    dmSQL.Query('select CENIK_AI from CENIK ' +
                ' where POGODBA_ID = '+IntToStr(Pog)+
                  ' and OBRAT_ID = ' +IntToStr(Obrat)+
                  ' and VRSTA_STORITVE = ' +IntToStr(Vrsta)+
                  ' and STORITEV_ID = ' +IntToStr(Stor)+
                  ' and DAT_VELJ_OD = (select MAX(DAT_VELJ_OD) from CENIK'+
                                      ' where DAT_VELJ_OD <= '+FormatSQLDate(Datum)+
                                        ' and OBRAT_ID='+IntToStr(Obrat)+
                                        ' and POGODBA_ID='+IntToStr(Pog)+')', 'dbRecepc');

    if (not dmSQL.Prazno) AND
       (dmSQL.SQL.FieldByName('CENIK_AI').AsInteger <> 0) then begin

      Cenik_ai := dmSQL.SQL.FieldByName('CENIK_AI').AsInteger;
      Result := OsnovnaCenaNaDan(Cenik_ai,Valuta);
    end

    else begin
      Cenik_ai := 0;
      Result := 0;
    end;
  end;
end;

{------------------------------------------------------------------------}
function CenaHotelBivanjaNaDan(Sifra,Valuta : LongInt; var Cena : Double) : boolean;
begin
  Cena := 0;
  Result := false;

  dmSQL.Query('select SUM(CENIK_SESTAV_VR.CENA) as CENA from CENIK_SESTAV_VR,CENIK_SEST ' +
              ' where CENIK_SEST.SES_CENIK_AI = CENIK_SESTAV_VR.SES_CENIK_AI' +
                ' and CENIK_SESTAV_VR.VALUTA_ID = '+IntToStr(Valuta)+
                ' and CENIK_SEST.VRSTA_STORITVE < '+IntToStr(Dodatne)+
                ' and CENIK_SEST.CENIK_AI = '+IntToStr(Sifra), 'dbRecepc');
  if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('CENA').Value <> null) then begin
    Cena := dmSQL.SQL.FieldByName('CENA').AsFloat;
    Result := true;
  end
  else
    Result := false;
end;

{------------------------------------------------------------------------}

function CenaCelegaBivanjaNaDan(Sifra,Valuta : LongInt; D1, D2 : TDateTime) : Double;
var
  DniPaket : LongInt;
  CenaSest : Double;
  SifOdbitek, Kol : Integer;
begin
  Result := 0;
  DniPaket := 1;
  SifOdbitek := 0;

  if D2>D1 then
    Kol := Trunc(D2)-Trunc(D1)
  else
    Kol := 1;

  with dmStor_Cenik do begin
    sqlCenik_ses.Close;
    sqlCenik_ses.paramByName('CenikAi').AsInteger:=Sifra;
    sqlCenik_ses.paramByName('OdVrste').AsInteger:=0;
    sqlCenik_ses.paramByName('DoVrste').AsInteger:=99;
    sqlCenik_ses.paramByName('Val').AsInteger:=Valuta;
    sqlCenik_ses.Open;

    if not sqlCenik_ses.EOF then begin
      while not sqlCenik_ses.EOF do begin

        if (sqlCenik_ses.FieldByName('VRSTA_STORITVE').AsInteger = Prostor) then
          DniPaket := sqlCenik_ses.FieldByName('KOLICINA').AsInteger;


        //CenaSest := CenaSestavine(sqlCenik_ses.FieldByName('SES_CENIK_AI').AsInteger,Valuta);
        CenaSest := sqlCenik_ses.FieldByName('CENA').AsFloat;
        Result := Result + (CenaSest * sqlCenik_ses.FieldByName('KOLICINA').AsInteger);

        if Odbitek_prm AND (sqlCenik_ses.FieldByName('VRSTA_STORITVE').AsInteger = Dodatne) AND (CenaSest=0) AND (D1<>0) AND (SifOdbitek=0) then
          SifOdbitek := sqlCenik_ses.FieldByName('STORITEV_ID').AsInteger;


        sqlCenik_ses.Next;
      end;

      if DniPaket>1 then
        Result := Result / DniPaket;

      if Odbitek_prm AND (SifOdbitek<>0) then begin
        Result := Result + (VrednostOdbitka(TekociObrat, Dodatne,SifOdbitek, Valuta, Sifra, D1, D2, 0) / Kol);
      end;

    end
    else begin
      Result := 0;
      DniPaket := 1;
    end;
    sqlCenik_ses.Close;

  end;
end;

{------------------------------------------------------------------------}

function DatumJeVikend(Datum : TDateTime; Obrat : integer) : boolean;
begin
  if OdbitekVikend=1 then
    Result := DayOfWeek(Datum) in [1,7]
  else if OdbitekVikend=2 then
    Result := DayOfWeek(Datum) in [1,2,7]
  else
    Result := DayOfWeek(Datum) in [1];

  if (not Result) {AND (OdbitekVikend in [1,2])} then begin
    try
      dmsql.query(KonvertSQL.Prevedi_SQL(
                  'select DATUM from PRAZNIKI '+
                  ' where DATUM = '+FormatSQLDate(Datum)+
                    ' and coalesce(OBRACUN_ODBITKA,1) = 1 '+
                    ' and (OBRAT_ID is null OR OBRAT_ID = ' + IntToStr(Obrat) + ')'),'DBRECEPC');
      if (not dmsql.Prazno) then
        Result := true;
    except
    end;
  end;
end;

function CenaOdbitkaNaDan(Obrat,C_ai,Vrsta,Stor,Valuta : LongInt;
                          Datum : TDateTime) : Double;
var
  C1,C2 : Double;
begin
  Result := 0;

  dmsql.query('select OBRAT_ID from CENIK where CENIK_AI='+IntToStr(C_ai),'DBRECEPC');
  if (not dmsql.Prazno) AND
     (dmsql.sql.fieldbyname('OBRAT_ID').AsInteger <> 0) then
    Obrat := dmsql.sql.fieldbyname('OBRAT_ID').AsInteger;

  dmSQL.Query('select CENA1,CENA2 from CENIK_ODBITEK '+
              ' where OBRAT_ID = '+IntToStr(Obrat)+
                ' and VRSTA_STORITVE = '+IntToStr(Vrsta)+
                ' and STORITEV_ID = '+IntToStr(Stor)+
                ' and VALUTA_ID = '+IntToStr(Valuta)+
                ' and DAT_VELJ_OD = (select MAX(DAT_VELJ_OD) from CENIK_ODBITEK '+
                                    ' where DAT_VELJ_OD < '+FormatSQLDate(Datum)+
                                      ' and OBRAT_ID='+IntToStr(Obrat)+')', 'dbRecepc');

  if (not dmSQL.Prazno) then begin
    C1 := dmSQL.SQL.FieldByName('CENA1').AsFloat;
    C2 := dmSQL.SQL.FieldByName('CENA2').AsFloat;

    if DatumJeVikend(Datum,Obrat) then
      Result := C2
    else begin
      Result := C1;

  {    if OdbitekVikend in [1,2] then begin
        try
          dmsql.query('select DATUM from PRAZNIKI where DATUM = '+FormatSQLDate(Datum),'DBRECEPC');
          if (not dmsql.Prazno) then
            Result := C2;
        except
        end;
      end;  }
    end;
{----
    if OdbitekVikend=1 then begin
      if (DayOfWeek(Datum) in [1,7]) then
        Result := C2
      else begin
        Result := C1;

        try
          dmsql.query('select DATUM from PRAZNIKI where DATUM = '+FormatSQLDate(Datum),'DBRECEPC');
          if (not dmsql.Prazno) then
            Result := C2;
        except
        end;
      end;
    end

    else if OdbitekVikend=2 then begin
      if (DayOfWeek(Datum) in [1,2,7]) then
        Result := C2
      else begin
        Result := C1;

        try
          dmsql.query('select DATUM from PRAZNIKI where DATUM = '+FormatSQLDate(Datum),'DBRECEPC');
          if (not dmsql.Prazno) then
            Result := C2;
        except
        end;
      end;
    end

    else begin
      if (DayOfWeek(Datum) in [1]) then
        Result := C2
      else
        Result := C1;
    end;
----}

  end;
end;

{------------------------------------------------------------------------}

procedure DolociObrokeStoritve(Cenik_ai : LongInt;
                               var Z,K,V, SifraZ,SifraK,SifraV : LongInt);
var
  Restavrac, TarifaId : Integer;

  function DolociSifro(Tip : string; Rest,T_ID : Integer) : Integer;
  begin
    Result := 0;

    if T_ID = 0 then
      dmSQL.Query('select STORITEV_ID from STORITEV ' +
                  ' where VRSTA_STORITVE = '+IntToStr(Obroki) +
                    ' and STORITEV_ID > 0 '+
                    ' and STS_AKT = '+IntToStr(Rest) +
                    ' and TIP_OBROK = '+#39+Tip+#39 +
                    ' order by STORITEV_ID', 'dbRecepc')
    else
      dmSQL.Query('select STORITEV_ID from STORITEV ' +
                  ' where VRSTA_STORITVE = '+IntToStr(Obroki) +
                    ' and STORITEV_ID > 0 '+
                    ' and STS_AKT = '+IntToStr(Rest) +
                    ' and TARIFA_ID = '+IntToStr(T_ID) +
                    ' and TIP_OBROK = '+#39+Tip+#39 +
                    ' order by STORITEV_ID', 'dbRecepc');
    if (not dmSQL.Prazno) AND
       (dmSQL.SQL.FieldByName('STORITEV_ID').AsInteger<>0) then

      Result := dmSQL.SQL.FieldByName('STORITEV_ID').AsInteger;

  end;

begin
  with dmStor_Cenik do begin
    Restavrac := 0;
    TarifaId := 0;
    Z := 0;  K := 0;  V := 0;
    SifraZ := 0;
    SifraK := 0;
    SifraV := 0;

    sqlCenik_ses.Close;
    sqlCenik_ses.paramByName('CenikAi').AsInteger:=Cenik_ai;
    sqlCenik_ses.paramByName('OdVrste').AsInteger:=Obroki;
    sqlCenik_ses.paramByName('DoVrste').AsInteger:=Obroki;
    sqlCenik_ses.paramByName('Val').AsInteger:=VodilnaValuta_prm;
    sqlCenik_ses.Open;

    while not sqlCenik_ses.EOF do begin

      dmSQL.Query('select TIP_OBROK,STS_AKT,TARIFA_ID from STORITEV ' +
                  ' where VRSTA_STORITVE = '+IntToStr(Obroki) +
                    ' and STORITEV_ID = '+IntToStr(sqlCenik_ses.FieldByName('STORITEV_ID').AsInteger), 'dbRecepc');
      if (not dmSQL.Prazno) AND
         (dmSQL.SQL.FieldByName('TIP_OBROK').AsString<>'') then begin


        if dmSQL.SQL.FieldByName('TIP_OBROK').AsString = 'Z' then begin
          Inc(Z);
          SifraZ := sqlCenik_ses.FieldByName('STORITEV_ID').AsInteger;
          Restavrac := dmSQL.SQL.FieldByName('STS_AKT').AsInteger;
          TarifaId := dmSQL.SQL.FieldByName('TARIFA_ID').AsInteger;
        end
        else if dmSQL.SQL.FieldByName('TIP_OBROK').AsString = 'K' then begin
          Inc(K);
          SifraK := sqlCenik_ses.FieldByName('STORITEV_ID').AsInteger;
          Restavrac := dmSQL.SQL.FieldByName('STS_AKT').AsInteger;
          TarifaId := dmSQL.SQL.FieldByName('TARIFA_ID').AsInteger;
        end
        else if dmSQL.SQL.FieldByName('TIP_OBROK').AsString = 'V' then begin
          Inc(V);
          SifraV := sqlCenik_ses.FieldByName('STORITEV_ID').AsInteger;
          Restavrac := dmSQL.SQL.FieldByName('STS_AKT').AsInteger;
          TarifaId := dmSQL.SQL.FieldByName('TARIFA_ID').AsInteger;
        end;
      end;

      sqlCenik_ses.Next;
    end;
    sqlCenik_ses.Close;

    if SifraZ=0 then
      SifraZ := DolociSifro('Z',Restavrac,TarifaId);
    if SifraK=0 then
      SifraK := DolociSifro('K',Restavrac,TarifaId);
    if SifraV=0 then
      SifraV := DolociSifro('V',Restavrac,TarifaId);
  end;
end;

procedure DolociObrokeIzRezervacije(RezId,DolId : LongInt;
                                    var Z,K,V, SifraZ,SifraK,SifraV : LongInt);
var
  Restavrac, TarifaId : Integer;

  function DolociSifro(Tip : string; Rest,T_ID : Integer) : Integer;
  begin
    Result := 0;

    if T_ID = 0 then
      dmSQL.Query('select STORITEV_ID from STORITEV ' +
                  ' where VRSTA_STORITVE = '+IntToStr(Obroki) +
                    ' and STORITEV_ID > 0 '+
                    ' and STS_AKT = '+IntToStr(Rest) +
                    ' and TIP_OBROK = '+#39+Tip+#39 +
                    ' order by STORITEV_ID', 'dbRecepc')
    else
      dmSQL.Query('select STORITEV_ID from STORITEV ' +
                  ' where VRSTA_STORITVE = '+IntToStr(Obroki) +
                    ' and STORITEV_ID > 0 '+
                    ' and STS_AKT = '+IntToStr(Rest) +
                    ' and TARIFA_ID = '+IntToStr(T_ID) +
                    ' and TIP_OBROK = '+#39+Tip+#39 +
                    ' order by STORITEV_ID', 'dbRecepc');
    if (not dmSQL.Prazno) AND
       (dmSQL.SQL.FieldByName('STORITEV_ID').AsInteger<>0) then

      Result := dmSQL.SQL.FieldByName('STORITEV_ID').AsInteger;

  end;

begin
  with dmStor_Cenik do begin
    Restavrac := 0;
    TarifaId := 0;
    Z := 0;  K := 0;  V := 0;
    SifraZ := 0;
    SifraK := 0;
    SifraV := 0;


    dmSQL.Query('select nvl(SEST_VS, RS_VS) VRSTA_STORITVE, nvl(SEST_S_ID, RS_S_ID) STORITEV_ID, '+
                '       nvl(SEST_OBR, S_OBR) TIP_OBROK, nvl(SEST_T_ID, S_T_ID) TARIFA_ID, nvl(SEST_FF, 0) STS_AKT '+
                'from ( '+
                'select rs.REZERVACIJA_ID, rs.DOLOCILO_ID, rs.VRSTA_STORITVE rs_VS, rs.STORITEV_ID rs_S_ID, rs.CENIK_AI, rs.OBLIKA_STORITVE, rs.KOLICINA, '+
                '       s.NAZIV, s.TIP_OBROK S_OBR, s.STS_AKT, s.TARIFA_ID S_T_ID, '+
                '           sest.VRSTA_STORITVE  SEST_VS, sest.STORITEV_ID SEST_S_ID, sest.NAZIV, sest.TARIFA_ID SEST_T_ID, sest.TIP_OBROK SEST_OBR, sest.STS_AKT SEST_FF '+
                'from rezerv_storitve rs, storitev s, '+
                '    (select CENIK_SEST.CENIK_AI, CENIK_SEST.VRSTA_STORITVE, CENIK_SEST.STORITEV_ID, STORITEV.NAZIV, STORITEV.TARIFA_ID, STORITEV.TIP_OBROK, STORITEV.STS_AKT '+
                '     from CENIK_SEST,STORITEV '+
                '     where CENIK_SEST.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE '+
                '       and CENIK_SEST.STORITEV_ID = STORITEV.STORITEV_ID '+
                '       and (CENIK_SEST.VRSTA_STORITVE = 2 OR STORITEV.TIP_OBROK<>''Z'')) SEST '+
                'where rs.VRSTA_STORITVE = s.VRSTA_STORITVE '+
                '  and rs.STORITEV_ID = s.STORITEV_ID '+
                '  and rs.CENIK_AI = SEST.CENIK_AI(+) '+
                '  and (rs.VRSTA_STORITVE = 3 OR s.TIP_OBROK<>''Z'' or s.STS_AKT=1) '+
                '  and rs.rezervacija_id = '+IntToStr(RezId) +
                '  and rs.dolocilo_id = '+IntToStr(DolId) +')', 'dbRecepc');

    while not dmSQL.SQL.EOF do begin

      if dmSQL.SQL.FieldByName('TIP_OBROK').AsString = 'Z' then begin
        Inc(Z);
        if dmSQL.SQL.FieldByName('VRSTA_STORITVE').AsInteger = 2 then
          SifraZ := dmSQL.SQL.FieldByName('STORITEV_ID').AsInteger;
        Restavrac := dmSQL.SQL.FieldByName('STS_AKT').AsInteger;
        TarifaId := dmSQL.SQL.FieldByName('TARIFA_ID').AsInteger;
      end
      else if dmSQL.SQL.FieldByName('TIP_OBROK').AsString = 'K' then begin
        Inc(K);
        if dmSQL.SQL.FieldByName('VRSTA_STORITVE').AsInteger = 2 then
          SifraK := dmSQL.SQL.FieldByName('STORITEV_ID').AsInteger;
        Restavrac := dmSQL.SQL.FieldByName('STS_AKT').AsInteger;
        TarifaId := dmSQL.SQL.FieldByName('TARIFA_ID').AsInteger;
      end
      else if dmSQL.SQL.FieldByName('TIP_OBROK').AsString = 'V' then begin
        Inc(V);
        if dmSQL.SQL.FieldByName('VRSTA_STORITVE').AsInteger = 2 then
          SifraV := dmSQL.SQL.FieldByName('STORITEV_ID').AsInteger;
        Restavrac := dmSQL.SQL.FieldByName('STS_AKT').AsInteger;
        TarifaId := dmSQL.SQL.FieldByName('TARIFA_ID').AsInteger;
      end;

      dmSql.SQL.Next;
    end;

    if Z > 1 then
      Z := 1;
    if K > 1 then
      K := 1;
    if V > 1 then
      V := 1;

    if SifraZ=0 then
      SifraZ := DolociSifro('Z',Restavrac,TarifaId);
    if SifraK=0 then
      SifraK := DolociSifro('K',Restavrac,TarifaId);
    if SifraV=0 then
      SifraV := DolociSifro('V',Restavrac,TarifaId);
  end;
end;

procedure TdmStor_Cenik.ListaCenikaInitDialog(Dialog: TwwLookupDlg);
begin
  Dialog.wwDBGrid1.Font.Size:=10;
  Dialog.wwDBGrid1.Font.Style:=[];

  Dialog.wwDBGrid1.TitleFont.Size:=10;
  Dialog.wwDBGrid1.TitleFont.Style:=[];

  Dialog.wwIncrementalSearch1.Font.Size:=10;
  Dialog.wwIncrementalSearch1.Font.Style:=[];

  Dialog.SearchCharacterLabel.Font.Size:=10;
  Dialog.SearchCharacterLabel.Font.Style:=[];
end;

procedure TdmStor_Cenik.ListaCenikaPerformCustomSearch(Sender: TObject;
  LookupTable: TDataSet; SearchField, SearchValue: string;
  PerformLookup: Boolean; var Found: Boolean);
begin
  if (Recepcija_prm='BLED_GHT') then begin
    if IsNumeric(SearchValue) then begin
      Found := sqlDnevniCenik.Locate('BC_1',SearchValue,[]);
      LC_SearchValue := SearchValue;
      LC_found := Found;
    end
    else begin
      if (Copy(SearchValue,1,1)='%') and (Length(SearchValue)>1) then begin
        LookupTable.First;
        while not LookupTable.Eof do begin
          if ContainsStr(UpperCase(LookupTable.FieldByName('NAZIV').Value), StrFunc.Replace(SearchValue,'%','',false)) then begin
            sqlDnevniCenik.Locate('NAZIV',UpperCase(LookupTable.FieldByName('NAZIV').Value),[loCaseInsensitive,loPartialKey]);
            break;
          end;
          LookupTable.Next;
        end;
      end
      else begin
        sqlDnevniCenik.Locate('NAZIV',SearchValue,[loCaseInsensitive,loPartialKey]);
      end;
      LC_SearchValue := '';
    end;
  end
  else begin
    if IsNumeric(SearchValue) AND (Length(SearchValue) < 8) then
      sqlDnevniCenik.Locate('STORITEV_ID',SearchValue,[])
//    sqlDnevniCenik.Locate('STORITEV_ID',StrToInt(SearchValue),[])
    else begin
      if (Copy(SearchValue,1,1)='%') and (Length(SearchValue)>1) then begin
        LookupTable.First;
        while not LookupTable.Eof do begin
          if ContainsStr(UpperCase(LookupTable.FieldByName('NAZIV').Value), StrFunc.Replace(SearchValue,'%','',false)) then begin
            sqlDnevniCenik.Locate('NAZIV',UpperCase(LookupTable.FieldByName('NAZIV').Value),[loCaseInsensitive,loPartialKey]);
            break;
          end;
          LookupTable.Next;
        end;
      end
      else begin
        sqlDnevniCenik.Locate('NAZIV',SearchValue,[loCaseInsensitive,loPartialKey]);
      end;
    end;
  end;
end;

{------------------ davèna tarifa ------------------}

function PodajTarifoInProcentStoritve(Vrsta,Sifra:Integer;
                                      var Tarifa:Integer; var Procent:Double):boolean;
begin
  Tarifa  := 0;
  Procent := 0;
  Result  := false;
  try
    dmSQL.Query('select TARIFA.TARIFA_ID,TARIFA.DAVEK_PROC ' +
                  'from TARIFA,STORITEV '+
                 'where STORITEV.TARIFA_ID=TARIFA.TARIFA_ID ' +
                  ' and STORITEV.VRSTA_STORITVE='+IntToStr(Vrsta) +
                  ' and STORITEV.STORITEV_ID='+IntToStr(Sifra), 'dbRecepc');
    if not dmSQL.Prazno then begin
      Tarifa  := dmSQL.SQL.FieldByName('TARIFA_ID').AsInteger;
      Procent := dmSQL.SQL.FieldByName('DAVEK_PROC').AsFloat;
      Result  := true;
    end;
  except
  end;
end;

function PodajTarifoStoritve(Vrsta,Sifra:Integer) :Integer;
begin
  Result  := 0;
  try
    dmSQL.Query('select TARIFA_ID ' +
                  'from STORITEV '+
                 'where STORITEV.VRSTA_STORITVE='+IntToStr(Vrsta) +
                  ' and STORITEV.STORITEV_ID='+IntToStr(Sifra), 'dbRecepc');
    if not dmSQL.Prazno then begin
      Result  := dmSQL.SQL.FieldByName('TARIFA_ID').AsInteger;
    end;
  except
  end;
end;

function PodajTarifoBivanja(Sifra:Integer) :Integer;
begin
  Result  := 0;
  try
    dmSQL.Query('select STORITEV.TARIFA_ID from CENIK,STORITEV '+
                'where CENIK.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE '+
                 ' and CENIK.STORITEV_ID = STORITEV.STORITEV_ID '+
                 ' and CENIK.CENIK_AI = '+IntToStr(Sifra), 'dbRecepc');
    if not dmSQL.Prazno then begin
      Result  := dmSQL.SQL.FieldByName('TARIFA_ID').AsInteger;
    end;
  except
  end;
end;


function SkrijPogodbeneCene(SifPog : Integer) : boolean;

  function CenikJeIndividualni(sif : LongInt) : boolean;
  begin
    Result := false;
    if (sif<=MAX_POG_CENIK) then
      Result := false
    else begin
      dmsql.query('SELECT * FROM VRSTA_CENIKA WHERE CENIK_ID='+IntToStr(sif)+
                                              ' AND REC_ZDR='+IntToStr(1),'DBRECEPC');
      if (not dmsql.Prazno) AND
         (dmsql.sql.fieldbyname('CENIK_ID').AsInteger = sif) then
        Result := dmsql.sql.fieldbyname('VRSTA').AsInteger = 0;
    end;
  end;


begin
  Result := false;

  if SkrijPogCene_prm  AND (not CenikJeIndividualni(SifPog)) then
     {(SifPog<>999995) AND (SifPog<>999994) AND (SifPog<SKU_CENIK) then}
    Result := true;
end;

function VrednostOdbitka(Obrat,Vrsta,Stor,Valuta,CenAi : LongInt;
                         DatumOd,DatumDo : TDateTime;
                         Nadaljevanje_PovpCena : integer) : Double;
begin
  Result := 0;

  try
    with dmStor_Cenik do begin
      sqlOdbitek.Close;
      {
      Ord(OdbitekVikend=False) = 0
      Ord(OdbitekVikend=True) = 1
      }
      sqlOdbitek.paramByName('Vikend').AsInteger:=OdbitekVikend;
      sqlOdbitek.paramByName('Povp_C').AsInteger:=Nadaljevanje_PovpCena;
      sqlOdbitek.paramByName('Obrat').AsInteger:=Obrat;
      sqlOdbitek.paramByName('Vrsta').AsInteger:=Vrsta;
      sqlOdbitek.paramByName('Stor').AsInteger:=Stor;
      sqlOdbitek.paramByName('Val').AsInteger:=Valuta;
      sqlOdbitek.paramByName('C_Ai').AsInteger:=CenAi;
      sqlOdbitek.paramByName('DatOd').AsDateTime:=DatumOd;
      sqlOdbitek.paramByName('DatDo').AsDateTime:=DatumDo;
      sqlOdbitek.Open;

      if not sqlOdbitek.EOF then
        Result := sqlOdbitekVREDNOST.AsFloat;

      sqlOdbitek.Close;
    end;
  except
  end;
end;

function DolociPovpCenoPribitka(Obrat,C_ai,V_id,S_id,Val,Kol : LongInt; D1 : TDateTime) : Double;
var
  Vr_odbitka : Double;
  D2 : TDateTime;
begin
  Result := 0;

  try
    Vr_odbitka := 0;
    D1 := Int(D1);
    D2 := D1 + Kol;

    dmsql.query('select OBRAT_ID from CENIK where CENIK_AI='+IntToStr(C_ai),'DBRECEPC');
    if (not dmsql.Prazno) AND
       (dmsql.sql.fieldbyname('OBRAT_ID').AsInteger <> 0) then
      Obrat := dmsql.sql.fieldbyname('OBRAT_ID').AsInteger;

    dmSQL.Query('select CENIK_SEST.VRSTA_STORITVE,CENIK_SEST.STORITEV_ID '+
                'from CENIK_SEST, CENIK_SESTAV_VR '+
                'where CENIK_SEST.SES_CENIK_AI = CENIK_SESTAV_VR.SES_CENIK_AI '+
                 ' and CENIK_SESTAV_VR.VALUTA_ID = '+IntToStr(Val) +
                 ' and CENIK_SESTAV_VR.CENA = 0 '+
                 ' and CENIK_SEST.VRSTA_STORITVE = '+IntToStr(V_id) +
                 ' and CENIK_SEST.STORITEV_ID = '+IntToStr(S_id) +
                 ' and CENIK_SEST.CENIK_AI = '+IntToStr(C_ai),'dbRecepc');

    while not dmSQL.SQL.EOF do begin

      Vr_odbitka := Vr_odbitka + VrednostOdbitka(Obrat,
                                                 dmSQL.SQL.FieldByName('VRSTA_STORITVE').AsInteger,
                                                 dmSQL.SQL.FieldByName('STORITEV_ID').AsInteger,
                                                 Val, C_ai, D1, D2, 0);
      dmSQL.SQL.Next;
    end;

    Result := Vr_odbitka / Kol;

  except
  end;
end;

{-------------------------------------------------------------------------------}

procedure PostaviStrMestoStoritve(Obrat,Vrsta,Stor : integer; var SM : integer);
begin
  SM := 0;

  if PrenosSmKritStor_prm then begin
    try
      if MsSQL then
        dmsql.query('select STORITEV_KRITERIJ.STR_MESTO_ID as SM_K, STORITEV.STR_MESTO_ID as SM_S '+
                     ' from STORITEV left outer join STORITEV_KRITERIJ on STORITEV.KRITERIJ_ID_1 = STORITEV_KRITERIJ.KRITERIJ_ID '+
                     'where isnull(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1 '+
                      ' and (isnull(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITERIJ.OBRAT_ID='+inttostr(Obrat)+') '+
                      ' and STORITEV.VRSTA_STORITVE='+inttostr(Vrsta) +
                      ' and STORITEV.STORITEV_ID='+inttostr(Stor),'dbRecepc')
      else
        dmsql.query('select STORITEV_KRITERIJ.STR_MESTO_ID as SM_K, STORITEV.STR_MESTO_ID as SM_S '+
                     ' from STORITEV,STORITEV_KRITERIJ '+
                     'where NVL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1 '+
                      ' and (NVL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITERIJ.OBRAT_ID='+inttostr(Obrat)+') '+
                      ' and STORITEV.KRITERIJ_ID_1 = STORITEV_KRITERIJ.KRITERIJ_ID(+) '+
                      ' and STORITEV.VRSTA_STORITVE='+inttostr(Vrsta) +
                      ' and STORITEV.STORITEV_ID='+inttostr(Stor),'dbRecepc');

      if (not dmsql.Prazno) then begin
        if SM_PrvoStor_Krit_prm then begin
          if (dmSQL.sql.fieldbyname('SM_S').AsInteger <> 0) then
            SM := dmSQL.sql.fieldbyname('SM_S').AsInteger
          else if (dmSQL.sql.fieldbyname('SM_K').AsInteger <> 0) then
            SM := dmSQL.sql.fieldbyname('SM_K').AsInteger;
        end
        else begin
          if (dmSQL.sql.fieldbyname('SM_K').AsInteger <> 0) then
            SM := dmSQL.sql.fieldbyname('SM_K').AsInteger
          else if (dmSQL.sql.fieldbyname('SM_S').AsInteger <> 0) then
            SM := dmSQL.sql.fieldbyname('SM_S').AsInteger;
        end;
      end;
    except
    end;
  end
  else
    SM := Obrat;
end;

procedure PostaviStrMestoStoritveKategor(Obrat,Kat,Vrsta,Stor : integer; var SM : integer; var Konto,Tip_obroka : string);
begin
  SM := 0;
  Konto := '';
  Tip_obroka := '';

  if PrenosSmKritStor_prm then begin
    try
      if MsSQL then
        dmsql.query('select STORITEV_KRITERIJ.STR_MESTO_ID as SM_K, STORITEV.STR_MESTO_ID as SM_S, STORITEV_KRITERIJ.KONTO_ID, STORITEV.TIP_OBROK '+
                     ' from STORITEV left outer join STORITEV_KRITERIJ on STORITEV.KRITERIJ_ID_1 = STORITEV_KRITERIJ.KRITERIJ_ID '+
                     'where isnull(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1 '+
                      ' and (isnull(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITERIJ.OBRAT_ID='+inttostr(Obrat)+') '+
                      ' and STORITEV.VRSTA_STORITVE='+inttostr(Vrsta) +
                      ' and STORITEV.STORITEV_ID='+inttostr(Stor),'dbRecepc')
      else
        dmsql.query('select STORITEV_KRITERIJ.STR_MESTO_ID as SM_K, STORITEV.STR_MESTO_ID as SM_S, STORITEV_KRITERIJ.KONTO_ID, STORITEV.TIP_OBROK '+
                     ' from STORITEV,STORITEV_KRITERIJ '+
                     'where NVL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1 '+
                      ' and (NVL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITERIJ.OBRAT_ID='+inttostr(Obrat)+') '+
                      ' and STORITEV.KRITERIJ_ID_1 = STORITEV_KRITERIJ.KRITERIJ_ID(+) '+
                      ' and STORITEV.VRSTA_STORITVE='+inttostr(Vrsta) +
                      ' and STORITEV.STORITEV_ID='+inttostr(Stor),'dbRecepc');

      if (not dmsql.Prazno) then begin
        Konto := dmSQL.sql.fieldbyname('KONTO_ID').AsString;
        if Vrsta=2 then
          Tip_obroka := dmSQL.sql.fieldbyname('TIP_OBROK').AsString;

        if SM_PrvoStor_Krit_prm then begin
          if (dmSQL.sql.fieldbyname('SM_S').AsInteger <> 0) then
            SM := dmSQL.sql.fieldbyname('SM_S').AsInteger
          else if (dmSQL.sql.fieldbyname('SM_K').AsInteger <> 0) then
            SM := dmSQL.sql.fieldbyname('SM_K').AsInteger
          else begin
            if VecKategorij_prm AND (dmStor_Cenik.sqlSM_Kategor.Locate('KATEGORIJA_ID',Kat,[])) then
              if dmStor_Cenik.sqlSM_KategorSTROSKOVNO_MESTO.AsInteger <> 0 then
                SM := dmStor_Cenik.sqlSM_KategorSTROSKOVNO_MESTO.AsInteger;
          end;
        end
        else begin
          if (dmSQL.sql.fieldbyname('SM_K').AsInteger <> 0) then
            SM := dmSQL.sql.fieldbyname('SM_K').AsInteger
          else if (dmSQL.sql.fieldbyname('SM_S').AsInteger <> 0) then
            SM := dmSQL.sql.fieldbyname('SM_S').AsInteger
          else begin
            if VecKategorij_prm AND (dmStor_Cenik.sqlSM_Kategor.Locate('KATEGORIJA_ID',Kat,[])) then
              if dmStor_Cenik.sqlSM_KategorSTROSKOVNO_MESTO.AsInteger <> 0 then
                SM := dmStor_Cenik.sqlSM_KategorSTROSKOVNO_MESTO.AsInteger;
          end;
        end;
      end;
    except
    end;
  end
  else
    SM := Obrat;
end;


function TT_Vkljucena(C_ai : LongInt) : boolean;
begin
  Result := false;

  try
    dmSQL.Query('select TT_VKLJUCENA from CENIK where CENIK_AI = '+IntToStr(C_ai), 'dbRecepc');
    if not dmSQL.Prazno then
      Result  := dmSQL.SQL.FieldByName('TT_VKLJUCENA').AsInteger = 1;

  except
  end;

end;

function CenikJeWEB(P_id : LongInt) : integer;
begin
  Result := 0;

  try
    if P_id < MAX_POG_CENIK then
      dmSQL.Query('select WEB from POGODBA where POGODBA_ID = '+IntToStr(P_id), 'dbRecepc')
    else
      dmSQL.Query('select WEB from VRSTA_CENIKA where CENIK_ID = '+IntToStr(P_id), 'dbRecepc');
    if not dmSQL.Prazno then
      Result  := dmSQL.SQL.FieldByName('WEB').AsInteger;

  except
  end;

end;


function JeSestavljenaStoritev(Vrsta,Stor : integer; var SM : integer) : boolean;
begin
  Result := false;
  SM := 0;

  if (Recepcija_prm <> 'GOLF') AND (Vrsta in [4,5,6,Paketi,11]) then

    try
      dmSQL.Query('select STS_AKT,STR_MESTO_ID from STORITEV '+
                  ' where VRSTA_STORITVE = '+IntToStr(Vrsta) +
                    ' and STORITEV_ID = '+IntToStr(Stor), 'dbRecepc');
      if not dmSQL.Prazno then begin
        Result  := dmSQL.SQL.FieldByName('STS_AKT').AsInteger = 1;
        SM := dmSQL.sql.fieldbyname('STR_MESTO_ID').AsInteger;
      end;
    except
    end;

end;


procedure TdmStor_Cenik.LookUpCenikiInitDialog(Dialog: TwwLookupDlg);
begin
  Dialog.Caption := PrevedenTekst('Ceniki');
end;

procedure TdmStor_Cenik.dmStor_CenikCreate(Sender: TObject);
begin
  if (Recepcija_prm='BLED_GHT') OR (Recepcija_prm='DOBRNA') then
    try
      dmSQL.Query('select CENIK_ID from VRSTA_CENIKA where REC_ZDR=1 and VRSTA=2', 'dbRecepc');
      if (not dmSQL.Prazno) AND (dmSQL.sql.fieldbyname('CENIK_ID').AsInteger<>0) then
        MAX_POG_CENIK := dmSQL.sql.fieldbyname('CENIK_ID').AsInteger;
    except
    end;


  if MsSql then begin
    sqlSM_Kategor.SQL.Text :=
      'select KATEGORIJA.KATEGORIJA_ID, isnull(KAT_OBRAT.STROSKOVNO_MESTO,KATEGORIJA.STROSKOVNO_MESTO) as STROSKOVNO_MESTO '+
      'from KATEGORIJA LEFT OUTER JOIN '+
      '     (select KATEGORIJA_ID, STROSKOVNO_MESTO from KATEGORIJA_OBRAT where KATEGORIJA_OBRAT.OBRAT_ID=:Obrat) KAT_OBRAT '+
      '     ON KATEGORIJA.KATEGORIJA_ID=KAT_OBRAT.KATEGORIJA_ID '+
      'order by KATEGORIJA.KATEGORIJA_ID ';


    sqlCena_dnevni.SQL.Text := sqlCena_dnevni_mssql.SQL.Text;
    sqlInsertPRIJ_Dnevni.SQL.Text := sqlInsertPRIJ_Dnevni_mssql.SQL.Text;
    sqlInsertPRIJ_REZERV.SQL.Text := sqlInsertPRIJ_REZERV_mssql.SQL.Text;
    sqlInsertPodaljsaj.SQL.Text := sqlInsertPodaljsaj_mssql.SQL.Text;
    sqlUpdatePRIJ_Dnevni.SQL.Text := sqlUpdatePRIJ_Dnevni_mssql.SQL.Text;
    sqlRazbijPrijDnevi.SQL.Text := sqlRazbijPrijDnevi_mssql.SQL.Text;
  end;
end;

function PostaviPrivzetiCenik(Obrat, Cenik_id : integer) : integer;
var
  Params : array[0..0] of Variant;
begin
  Result := Cenik_id;

  if DefCenik_Obrat_prm then begin
    try
      Params[0] := Obrat;
      dmSQL.QueryPrm('select POGODBA_ID from DEF_CENIK_OBRAT where OBRAT_ID = :Obrat', 'dbRecepc', Params);
      if (not dmSQL.Prazno) AND (dmSQL.sql.fieldbyname('POGODBA_ID').AsInteger<>0) then
        Result := dmSQL.sql.fieldbyname('POGODBA_ID').AsInteger;
    except
    end;
  end;

end;

function Vrednost_TT_V_CENI(Prijava : Integer) : Double;
var
  Params : array[0..0] of Variant;
begin
  Result := 0;

  Params[0] := Prijava;
  dmSQL.QueryPrm('select sum(PR.CENA_SIT) VR '+
                  ' from PRIJAVA P '+
                       ' inner join POGODBA POG on POG.POGODBA_ID = P.POGODBA_ID '+
                                             ' and POG.TT_V_CENI = 1 '+
                       ' inner join PREMESTITEV PR on PR.PRIJAVA_ID = P.PRIJAVA_ID '+
                                                ' and PR.VRSTA_STORITVE = 4 '+
                                                ' and PR.STATUS = ''A'''+
                 ' where P.PRIJAVA_ID = :Prijava', 'dbRecepc', Params);
  if (not dmSQL.Prazno) AND (dmSQL.sql.fieldbyname('VR').AsFloat<>0) then
    Result := dmSQL.sql.fieldbyname('VR').AsFloat;

end;

end.


