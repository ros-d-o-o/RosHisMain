unit UnitListeREC;

interface
uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, Mask, StdCtrls, ExtCtrls, ComCtrls, Db, Buttons, Grids, DBGrids;


type TObdelajStorno_ICE = function(INIDAT: ShortString; StSlipa: ShortString; Znesek: Double; Valuta, StPos, OsebaId: integer): boolean;
type TPlacaj_Z_Kreditno_Kartico_ICE = function(INIDAT: ShortString; Znesek: Double; Valuta, StPos, OsebaId: integer; var TipKart, StSlipa: ShortString): boolean;

// PZ Prijavnica
type Tprikazi=procedure(ini:ShortString;strm,operater:Integer) ;

// Fiskalizacija
type TgetJir=procedure (POS_ID,PP,RACUN,racunzap,STRACUNA,DATUM,URA,ZNESEK:ShortString;var JIR, ZKI: ShortString;var napake:Widestring);

var
    GfiskDLL:Thandle;
    getFISKID:TGetJIR;



function Placaj_Z_Kreditno_Kartico_ICE(INIDAT, Opis: String; Znesek: Double; Valuta, StPos, OsebaId: integer; var TipKart, StSlipa: String):boolean;
function ObdelajStorno_ICE(INIDAT: String; StSlipa: String; Znesek: Double; Valuta, StPos, OsebaId: integer):boolean;

Function Lista_Racunov(Obrat,Oblika:integer; Datum : TDateTime;
                       var Rac,Zap,H_P:integer):boolean;
Function Lista_RacunovPlacilo(Obrat,TipP:integer;
                      var Rac,Zap:integer; var Opis:string):boolean;
Function Lista_RacunovSobe_Rec(Prijave : string):boolean;
Function Lista_RacunovSobe_Gast(Prijave : string; ID : integer):boolean;
Function ListaPartnerjev(var sifra:integer;var naziv:string):boolean;
Function ListaPartnerjevTip(Tip : integer; var sifra:integer;var naziv:string):boolean;
Function ListaKredKartic(var sifra:integer;var naziv:string):boolean;
Function ListaSTR_MEST(var sifra:integer;var naziv:string):boolean;
Function ListaSTR_MEST_all(var sifra:integer;var naziv:string):boolean;
Function ListaOsebja(Tip : string; var sifra:integer;var naziv:string):boolean;
Function ListaStatusGosta(var sifra, naziv:string):boolean;
Function ListaTipovGosta(var sifra:integer;var naziv:string):boolean;
Function ListaTipovProgramov(TG_id : integer; var sifra:integer;var naziv:string):boolean;
Function ListaProdKanalov(TG_id : integer; var sifra:integer;var naziv:string):boolean;
Function ListaVrstaReklame(var sifra:integer;var naziv:string):boolean;
Function ListaStatisticniNalog(var sifra:integer;var naziv:string):boolean;
Function ListaDelovniNalog(ID,Part : Integer; D1,D2 : TDateTime;
                           var Sifra,PartId:integer;var naziv:string):boolean;
Function ListaKuponov(Obrat,Part : Integer;
                      var A_ID,PartId,Check:integer; var Vred : double):boolean;
Function ListaNapakSob(var sifra:integer;var naziv:string):boolean;
Function ListaJezikovnihSkupin(var sifra:integer;var naziv:string):boolean;
Function ListaValut(var sifra:integer;var naziv,oznaka:string):boolean;
Function ListaTipovSob(obrat,vrsta:integer;var sifra:integer;var naziv:string):boolean;
Function ListaPopustov(Obrat:integer;Vrsta:string;var sifra:integer;var naziv:string;var odstotek:double):boolean;
Function ListaPopustov_Pog(Pog,Obrat:integer;Vrsta:string;var sifra:integer;var naziv:string;var odstotek,znesek:double):boolean;
Function ListaPopustov_VS(Obrat,Vrsta:integer;var sifra:integer;var naziv:string;var odstotek:double):boolean;
Function ListaVsehPopustov(Obrat:integer;var sifra:integer;var naziv:string;var odstotek:double):boolean;
Function ListaVsehGostov(var st_gosta:double;var naziv,naslov,kraj,rojen,opomba:string;var drzava:integer;var spol:string):Boolean;
Function ListaCRM_Gostov(var st_gosta:double;var naziv,naslov,kraj,rojen,opomba:string;var drzava:integer;var spol:string):Boolean;
Function ListaGostovNiz(Niz : string; var st_gosta:double;var naziv,naslov,kraj,rojen,opomba:string;var drzava:integer;var spol:string):Boolean;
Function ListaGostovTEL(Niz : string; var st_gosta:double;var naziv,naslov,kraj,rojen,opomba:string;var drzava:integer;var spol:string):Boolean;
function StavekSqlSubGost : string;
function JeCRM_Gost(G_id : double; var Nivo:string; var Stanje:double) : boolean;
function JeCRM_Gost_1(G_id : double; var Nivo_id : integer; var Nivo:string; var Stanje:double) : boolean;
function VrednostCRM_Obrat_Soba(Obrat,Soba,Razred : integer; Datum:TDateTime) : double;
function VrednostCRM_Obrat_TP(Obrat,TP,Razred : integer; Datum:TDateTime) : double;
Function Lista_ScanDokumentov(var D_Tip, D_Drava, D_Ime, D_Priim, D_Naziv, D_Naslov,D_Kraj, D_Spol, D_RojKraj, D_IdDok : string;
                              var D_RojDat, D_DatIzd, D_DatVelj : TdateTime;
                              var Scan_ai : LongInt) : boolean;
Function ListaStatusGostaMulti(var sifra, naziv,NizSif,NizNaz:string):boolean;
Function ListaTipovGostaMulti(var sifra:integer;var naziv,NizSif,NizNaz:string):boolean;
Function ListaTipovProgramovMulti(TG_id : integer; var sifra:integer;var naziv,NizSif,NizNaz:string):boolean;
Function ListaProdKanalovMulti(TG_id : integer; var sifra:integer;var naziv,NizSif,NizNaz:string):boolean;
Function ListaPonudbMulti(var sifra:integer; var naziv,NizSif,NizNaz:string):boolean;
Function ListaPovezanihGostov(R1,R2:integer; var st_prijave : integer; var st_gosta:double):Boolean;
Function ListaPrijavljenihGostov(obrat:integer;var st_gosta:double;var naziv,naslov,kraj,rojen,opomba:string;var prijava:integer):Boolean;
Function ListaPrijavGosta(obrat:integer;st_gosta:double;var prijava,ObratId:integer):Boolean;
Function ListaVsehSob(obrat,vrsta:integer;var Soba,Tip,status:integer):Boolean;
Function ListaZasedenihSob(obrat,vrsta:integer;var Soba,Tip:integer):Boolean;
Function ListaSobTipa(obrat,vrsta,tip:integer;var Soba,status:integer):Boolean;
Function ListaVsehDolocil(obrat:integer;var rezervacija,dolocilo:integer;var status:string):boolean;
Function ListaVsehRezervacij(obrat:integer;var rezervacija,skupina:integer;var naziv:string):boolean;
Function ListaRezervacij_group(obrat,TipG,Part,Pog,Rez:integer; Datum:TDateTime; var rezervacija,dolocilo:integer):boolean;
Function ListaRezervacij_Avans(id,obrat:integer;var rezervacija,pozicija,partner_id:integer; var Oseba:string):boolean;
Function ListaRacun_Avansi(var Avans_id:integer; var VR : Double):boolean;
Function ListaDolocilRezervacije(obrat,rezervacija:integer;var dolocilo:integer;var status:string):boolean;
Function ListaGostovSobe(obrat,soba:integer;var st_gosta:double;var naziv,naslov,kraj,rojen,opomba:string;var prijavaId:integer):Boolean;
Function ListaGostovSobePonovnaP(obrat,soba:integer;var st_gosta:double;var naziv,naslov,kraj,rojen,opomba:string;var prijavaId:integer):Boolean;
Function ListaGostovSobeNaDan(obrat,soba:integer;Dan:TDateTime;var st_gosta:double;var prijavaId:integer;var naziv:string):Boolean;
Function ListaGostovVSobi(obrat,soba:integer;var st_gosta:double;var naziv,naslov,kraj,rojen,opomba:string;var prijavaId:integer):Boolean;
Function ListaDrzav(var sifra:integer;var naziv:string):boolean;
Function ListaRegij(var sifra:integer;var naziv:string):boolean;
Function ListaMejPrehodov(var sifra:integer;var naziv:string):boolean;
Function ListaDiet(var sifra:integer;var naziv:string):boolean;
Function ListaPost(var sifra,naziv:string):boolean;
Function ListaKategorij(var sifra:integer;var naziv:string):boolean;
Function ListaRezerviranihSob(RezervacijaId,DolociloId:integer;var soba,tipp:integer):boolean;
function ListaRezerviracije(RezervacijaId,DolociloId:integer):Boolean;
Function ListaFizicneRezerviracijeSobe(obrat,soba:integer;datum:TDateTime):Boolean;
Function ListaNerazporejenihRezervacij(obrat:integer;datum:TDateTime; var Rez,Dol : integer):Boolean;
Function ListaPonudbenihRezervacij(obrat:integer;D_od,D_do:TDateTime; var Rez,Dol : integer):Boolean;
Function ListaBlokiraneSobe(obrat,soba:integer;datum:TDateTime; var ID : integer):Boolean;
Function ListaZakupSobe(obrat,soba:integer;datum:TDateTime):Boolean;
Function ListaZakupPartner(obrat,tip,Partner:integer;datum:TDateTime; St_zakup : integer):Boolean;
Function ListaPogodb(Partner:integer; var Pogodba,Part:integer):Boolean;
Function ListaPogodbCenik(Datum : TDateTime; var Pogodba,Part:integer):Boolean;
Function ListaCenikov(var sifra:integer; var naziv:string):Boolean;
Function ListaPogodbStatus(Partner:integer;Stat:string; Obrat:Integer; Datum:TDateTime;
                           var Pogodba,Part,Soba:integer; var Naziv, Status:string;
                           var DatOd, DatDo : TDateTime; var Interval:Integer):Boolean;
Function ListaZDR_Placnikov(var Placnik,naziv:string):Boolean;
Function ListaZDR_Standard(var Standard,naziv:string):Boolean;
Function ListaGAST_Nivo4(var Sifra:integer; var Naziv:string):Boolean;
Function ListaEVENT(obrat:integer;var rezervacija,dolocilo,skupina,tip,prostor :integer;
                                  var Dat_od, Dat_do : TDateTime;
                                  var NazSkupina,Opomba : string):boolean;
function ListaCRM_HOTEL(id : integer; gost:double):Boolean;
function ListaWIFI_HotSpot_Skupin(Cena:double; var Skupina : string):boolean;

function ObstajaCRM_HOTEL(id : integer; gost:double):Boolean;

Function NazivZDR_Placnikov(Sifra : string) : string;
Function NazivZDR_Standard(Sifra : string) : string;
Function NazivSTR_MEST(sifra:integer):string;
Function NazivGAST_Nivo4(Sifra : LongInt) : string;
Function NazivGostaIzSifranta(sifra:double):string;
function JS_Gosta(sifra:double):integer;
function JS_Rezervacije(sifra:integer):integer;
Function NazivPartnerja(sifra:integer):string;
Function NazivPartnerjaIzPog(sifra:integer):string;
Function DrzavaPartnerja(sifra:integer):Integer;
Function NazivTipaGosta(sifra:integer;var NacObrac,vrstacenik:integer):string;
Function NazivTipaGostaAktiv(sifra:integer;var NacObrac,vrstacenik:integer):string;
Function NazivTipaPrograma(sifra:integer; var VrstaCenika : integer):string;
Function NazivTipaProgramaAktiv(TG_id, sifra:integer; var VrstaCenika : integer):string;
Function NazivProdKanal(sifra:integer):string;
Function NazivProdKanalAktiv(TG_id, sifra:integer):string;
Function NazivVrstaReklame(sifra:integer):string;
Function NazivStatisticniNalog(sifra:integer):string;
Function NazivDelovniNalog(sifra:integer):string;
Function NazivAkcij(sifra:integer):string;
Function NazivNapake(sifra:integer):string;
Function NazivJezikovneSkupine(sifra:integer):string;
Function NazivValute(sifra:integer;var oznaka:string):string;
Function OznakaValute(sifra:integer):string;
Function NazivTipaSobe(sifra:integer):string;
Function NazivTipaSobeVrste(vrsta,sifra:integer):string;
Function NazivPopusta(Obrat:integer;sifra:integer;var procent:double):string;
Function NazivPopusta_rez(Rez,Obrat:integer;sifra:integer;var procent:double):string;
Function NazivPopustaVrsta(Obrat:integer;Vrsta:string;sifra:integer;var procent:double):string;
Function NazivPopustaVrsta_pog(Pog,Obrat:integer;Vrsta:string;sifra:integer;var procent:double):string;
Function NazivDrzave(sifra:integer;var jezik,valuta:integer):string;
Function Naziv_Drzave(sifra:integer):string;
Function OznakaDrzave(sifra:integer):string;
Function SifraDrzave(oznaka:string):integer;
Function SifraDrzaveNarod(oznaka:string):integer;
Function TilulaIzDrzave(sifra:integer;M_Z:string):string;
Function PodajPodatkeIzDrzave(sifra:integer;M_Z:string; var JS : integer; var Tit,Nag : string):boolean;
Function NazivMejPrehoda(sifra:integer):string;
Function NazivDiete(sifra:integer):string;
Function NazivPoste(sifra:string):string;
Function StevilkaPoste(naziv:string):string;
Function NazivStoritve(vrstastoritveId,storitevId:integer):string;
function NazivCRM_razreda(Status_id:integer) : string;
function NazivStatusGosta(Status_id:integer) : string;
function NazivOsebja(Status_id:integer) : string;
function DavcaStOsebja(Status_id:integer) : string;
function NazivOsebjaFunkcija(Tip : string; Status_id:integer) : string;
function PodatkiOsebja(Status_id:integer; var Naziv,Odd,Tel,Fax,Email : string) : boolean;
function NazivNosilcaPogodbe(pog_id : integer) : string;
function OpisIzPogodbe(pog_id : integer) : string;
function CenikIzPogodbe(pog_id : integer) : Integer;

function Stev_OznakaSobe(Obrat,Soba : LongInt) : string;
Function StatusSobe(obrat,vrsta,prostor:integer):integer;
Function VrstaProstora(Obrat,Prostor:integer):integer;
function KategorijaProstora(Obrat,Soba : integer) : Integer;
Function SobaObstaja(obrat,vrsta,prostor:integer;var tip,status,nadstropje:integer; var Lega : string):Boolean;
Function NajvecjeDolociloRezervacije(rezervacija,obrat:integer):integer;
Function SteviloDolocilRezervacije(rezervacija,obrat:integer):integer;
Function SteviloRezerviranihSob(rezervacija,dolocilo:integer):integer;
function KateraSobaRezervirana(RezervacijaID,DolociloID:Integer;var ali:integer;var naziv:string):Integer;
function SobaRezervacijeKoriscena(RezervacijaID,DolociloID,Soba:Integer;var ali:integer):Integer;
function KateraNekoriscenaSobaRezervirana(RezervacijaID,DolociloID:Integer;var ali:integer;var naziv:string):Integer;
function IzbiraRezerviraneSobe(RezervacijaID,DolociloID:LongInt;var ali:integer;var naziv:string):Integer;
Function DolociloObstaja(RezervacijaId,DolociloId:integer;var status,zaseda,spol:string;var kolikooseb,kolikosob,koristioseb:integer):boolean;
Function PostaviKoristiOsebDolocila(RezervacijaId,DolociloId,vrednost:integer):boolean;
Function PostaviKoristiStoritve(RezervacijaId,DolociloId, vrsta,storitev, koliko:integer):boolean;
Function PostaviKoristiOsebProstori(RezervacijaId,DolociloId,TipPr,ProstorId:integer):boolean;
Function PostaviProstorRezervacije(RezervacijaId,DolociloId,TipPr,ProstorId:integer):boolean;
Procedure PrirediDanPrihoda(zacetek:string ;var Z,K,V:integer);
Procedure PrirediDanSelitve(zacetek:string ;var Z,K,V:integer);
Procedure PrirediDanOdhoda(konec:string ;var Z,K,V:integer);
Function ZapisiPorociloKuhinji(obrat:integer;datum1,datum2:tdatetime;prijava,prostor,kolz,kolk,kolv,storz,stork,storv,Dieta,Flambe,Dieta_ID,RezId,DolId:integer):boolean;
Function PobrisiPorociloKuhinji(obrat:integer;datum:tdatetime;prijava:integer):boolean;
Function PodatkiGosta(st_gosta:double;var Naziv,Priimek,Ime,naslov,kraj,rojen,opomba:string;var drzava:integer;var Spol,Dokum:string):Boolean;
function StatusGosta(st_gosta:double) : string;
Function DatumZadnjegaObracuna(obrat:integer):TDateTime;
function DanasnjiObracunOK(obrat:integer) : boolean;
function PozorDanasnjiObracunOK(obrat:integer) : boolean;
function ObracunskiDatum(obrat:integer; Datum : TDateTime):TDateTime;
function Je_v_EvroObdobju(Obrat : integer;  DanUra : TDateTime) : boolean;
Function PogodbaVCenikuObstaja(sifra:integer):boolean;
Function PodatkiObdobjeBivanjaPrijave(Obrat,prijavaId:integer; var GostId : double; var BivaOd,BivaDo : TDateTime):boolean;
Function PodatkiBivanjaPrijave(prijavaId:integer;var jezikId,valutaId,valutaIdTT,tipprostorId,prostorId,storitevId,Dajatev1Id,Dajatev2Id,PopustId,PogodbaId,cenikai,daj1ai,daj2ai:integer;var cena,cenad1,cenad2,popods,AgPop:double;var Obroki:string):boolean;
Function PodatkiPrijave(prijavaId:integer;var jezikId,valutaId,sobaId,bivanjeId:integer):boolean;
Function SteviloPremestitev(PrijavaId:integer):integer;
Function SteviloProtiknjizb(PrijavaId:integer):integer;
Procedure BrisiStatusB(PrijavaId:integer);
Procedure BrisiDodatneStoritve(PrijavaId,Biv_ai:integer;Datumod:TdateTime);
Procedure BrisiDolocenoStoritev(PrijavaId,PremestitevId:integer);
Procedure SpremeniNacinObracunaStoritvi(PrijavaId,PremestitevId:integer;novzapis:string);
Procedure SpremeniNacinObracunaPaketnimStoritvam(PrijavaId, Biv_ai : integer; DatOd, DatDo : TDateTime; novzapis:string);
procedure SpremeniTrajajocoDodatnoStoritev(PrijavaId,PremestitevId:integer;ZapisN_O,Aktivna:string;D2:TDateTime);
Function AliJeSobaPrazna(obratId,SobaId:integer):boolean;
Function PrviGostVSobi(obratId,SobaId:integer):boolean;
function DatumAktualnegaCenika(ObratId:integer):TDateTime;
function ObrokiGostaZaDan(ObratId,PrijavaId:integer;Datum:TDateTime;var Z,K,V:integer):Boolean;
//function LahkoStorniramPrijavo(ObratId,PrijavaId:integer):Boolean;
function AliObstajaKaksenRacun(PrijavaId:integer):Boolean;
function AliObstajoNeplacaneDS(PrijavaId:integer):Boolean;
function AliObstajoOdjavePrijave(PrijavaId:integer):Boolean;
function NacObracZaPrijavo(PrijavaId:integer):integer;

function ZapisVPremestitev(PrijavaId,PremestitevId,ObratId,VrstaProstora,
                           TipPr,ProstorId:Integer;
                           stat:string;
                           Datum1,Datum2:TDateTime;
                           VrstaStoritve,StoritevId,CenikAi:Integer;
                           CenaZaVnosSLT,CenaZaVnosVLT:double;
                           Jezik,ValutaId,PopustId:Integer;
                           PopustOds:double;
                           AgPopustId:Integer;
                           AgPopustOds:Double;
                           Kolicina,izpisdane:Integer;
                           NacObrac,Oblika,PogodbaId,StrMesto,OsebaId:Integer;obrok,Prijavljen:string):boolean;

function ZapisVPremestitevPlac(PrijavaId,PremestitevId,ObratId,VrstaProstora,
                           TipPr,ProstorId:Integer;
                           stat:string;
                           Datum1,Datum2:TDateTime;
                           VrstaStoritve,StoritevId,CenikAi:Integer;
                           CenaZaVnosSLT,CenaZaVnosVLT:double;
                           Jezik,ValutaId,PopustId:Integer;
                           PopustOds:double;
                           AgPopustId:Integer;
                           AgPopustOds:Double;
                           Kolicina,izpisdane:Integer;
                           NacObrac,Oblika,PogodbaId,StrMesto,OsebaId:Integer;obrok,Prijavljen:string;
                           Dat_Pl : TDateTime; Id_Pl, Zap_Pl : Integer):boolean;


function VrniStatus_id(Niz:string; var ID : string) : boolean;

Function KontrolaStoritev_ZDR_Prijave(Obrat,Prijava:integer; var ID : integer):boolean;

function DokumentRacuna(R_id,R_zap : LongInt) : string;

function JeClakKluba(Gost_id : Double; var NivoKluba : string) : boolean;

//function JePraznik(Datum : TDateTime) : boolean;

procedure Opozorilo_PotekelCenik;

procedure Odpri_PZ_prijavnico(G_id : double);

function Get_JIR(POS_ID,PP,RACUN,racunzap,STRACUNA,DATUM,URA,ZNESEK:String;var JIR_s, ZKI_s : String) : boolean;

function KontrolaFisk(obrat:integer) : boolean;

function pripraviFpodatek(ZKI,DAVCNA:string;datum:Tdate;ura:TTime):string;

procedure DolociOsnovnePodatkeProjekta;

function MakeQR(input : string): Tbitmap;

implementation

uses
  FormSQL, Globals, AppGlob, DataSQL, UnitKonvertSQL, Global_params, RecpGlob, 
  UnitPrevod, IniFiles, StrFunc, DelphiZXIngQRCode, DataKronologija, DataOdjava;

const database_ime='DBRECEPC';


Function Lista_Racunov(Obrat,Oblika:integer; Datum : TDateTime;
                      var Rac,Zap,H_P:integer):boolean;
var Rezultat:Variant;
    Stavek,Naslov : string;
    OK : boolean;
begin
  if (Oblika=2) AND (OmejitevIskanjaR_prm <> 0) then begin
    OmejiIzbor := true;
    OmejiIzborNaX := OmejitevIskanjaR_prm;
  end;


  if MsSql then
  Stavek :=
    'select SUBSTRING(RACUNI.DOKUMENT_ID,1,7) as DOKUMENT, RACUNI.RACUN_ID as RACUN, '+
           'SUBSTRING(CASE RACUNI.RACUN_ZAP WHEN 0 THEN '''+Koncni_str+''' ELSE CONVERT(VARCHAR(40),RACUNI.RACUN_ZAP) + '''+Vmesni_str+''' END ,1,10) AS ZAPOREDNI,'+
// Igor 21.08.2013 >>
           'SUBSTRING(CASE RACUNI.GOST_ID WHEN 0 THEN RACUNI.NAZIV_GOST ELSE case IsNull(RACUNI.NAZIV_GOST,'''') when '''' then GOST.NAZIV else RACUNI.NAZIV_GOST+'' / ''+GOST.NAZIV end END ,1,35) as IME_GOSTA,'+
// Igor 21.08.2013 <<
           'RACUNI.PROSTOR_ID as SOBA, '+
           'SUBSTRING(PARTNER.NAZIV,1,30) as SKUPINA, Round(RACUNI.ZNESEK_RACUNA,2) as ZNESEK, RACUNI.DATUM_RACUNA,'+
           'CASE RACUNI.HOTEL_PROST WHEN 0 THEN '''+Hotelski_str+''' WHEN 1 THEN '''+Prosti_str+''' WHEN 2  THEN '''+Zunanji_str+'''  ELSE '''' END  as VRSTA, '+
           'CASE RACUNI.STATUS WHEN 0 THEN '''+Odprt_str+''' WHEN 1 THEN '''+Izpisan_str+''' WHEN 2 THEN '''+Zakljucen_str+''' WHEN 3 THEN '''+Storno_str+''' WHEN 4 THEN '''+Mirovanje_str+''' ELSE '''' END  as STATUS, '+
           'RACUNI.PRIJAVA_ID AS PRIJAVA, RACUNI.DATUM_OD, RACUNI.DATUM_DO, RACUNI.RACUN_ZAP as ZAP, RACUNI.HOTEL_PROST as H_P '+
    'from RACUNI LEFT OUTER JOIN GOST ON RACUNI.GOST_ID=GOST.GOST_ID '+
                'LEFT OUTER JOIN PARTNER ON RACUNI.PARTNER_ID=PARTNER.PARTNER_ID  '+
    'where OBRAT_ID = '+IntToStr(Obrat)
  else
  Stavek :=
    'select /*+ cursor_sharing_exact */ substr(RACUNI.DOKUMENT_ID,1,7) as DOKUMENT, RACUNI.RACUN_ID as RACUN, '+ {RACUNI.RACUN_ZAP as ZAP,'+}
//           'substr(decode(RACUNI.RACUN_ZAP,0,'''+Koncni_str+''',concat(RACUNI.RACUN_ZAP,'''+Vmesni_str+''')),1,10) AS ZAPOREDNI,'+
//           'substr(decode(RACUNI.RACUN_ZAP,0,'''+Koncni_str+''',RACUNI.RACUN_ZAP || '''+Vmesni_str+'''),1,10) AS ZAPOREDNI,'+
           'substr(decode(RACUNI.RACUN_ZAP,0,'''+Koncni_str+''',to_char(RACUNI.RACUN_ZAP) || '''+Vmesni_str+'''),1,10) AS ZAPOREDNI,'+
// Igor 21.08.2013 >>
           'substr(decode(RACUNI.GOST_ID,0,RACUNI.NAZIV_GOST,decode(nvl(RACUNI.NAZIV_GOST,''''),'''',GOST.NAZIV,RACUNI.NAZIV_GOST||'' / ''||GOST.NAZIV)),1,35) as IME_GOSTA,'+
//           'substr(decode(RACUNI.GOST_ID,0,RACUNI.NAZIV_GOST,GOST.NAZIV),1,35) as IME_GOSTA,'+
// Igor 21.08.2013 <<
           'RACUNI.PROSTOR_ID as SOBA, '+
           'substr(PARTNER.NAZIV,1,30) as SKUPINA, Round(RACUNI.ZNESEK_RACUNA,2) as ZNESEK, RACUNI.DATUM_RACUNA,'+
           'decode(RACUNI.HOTEL_PROST,0,'''+Hotelski_str+''',1,'''+Prosti_str+''',2,'''+Zunanji_str+''','''') as VRSTA,'+
           'decode(RACUNI.STATUS,0,'''+Odprt_str+''',1,'''+Izpisan_str+''',2,'''+Zakljucen_str+''',3,'''+Storno_str+''',4,'''+Mirovanje_str+''','''') as STATUS,'+
           'RACUNI.PRIJAVA_ID AS PRIJAVA, RACUNI.DATUM_OD, RACUNI.DATUM_DO, RACUNI.RACUN_ZAP as ZAP, RACUNI.HOTEL_PROST as H_P '+
    'from RACUNI, GOST, PARTNER '+
    'where RACUNI.GOST_ID = GOST.GOST_ID(+) '+
     ' and RACUNI.PARTNER_ID = PARTNER.PARTNER_ID(+) ';

  case Oblika of
    1 : begin
          Naslov := 'Pregled današnjih raèunov';
          Stavek := Stavek + ' and OBRAT_ID = '+IntToStr(Obrat) +
                             ' and ((STATUS = 1) or '+
                                   '((STATUS = 4) and '+
                             '(DATUM_RACUNA>='+FormatSQLDateTime(Datum) + ')))';
        end;
    2 : begin
          Naslov := 'Pregled raèunov';
          Stavek := Stavek + ' and OBRAT_ID = '+IntToStr(Obrat);
        end;
    3 : begin
          Naslov := 'STORNIRANJE RAÈUNA';
          Stavek := Stavek + ' and OBRAT_ID = '+IntToStr(Obrat) +
                             ' and ((STATUS = 1) or '+
                                   '( (STATUS = 2) and (RACUNI.DAVCNASTEVILKA is NULL) and (DATUM_RACUNA>='+FormatSQLDateTime(Datum) + ') ) or '+
                                   '( (STATUS = 4) and (DOKUMENT_ID is NULL) and '+
                                                      '(DATUM_RACUNA>='+FormatSQLDateTime(Datum) + ') ))';
        end;
    4 : begin
          Naslov := 'Pregled raèunov v mirovanju';
          Stavek := Stavek + ' and OBRAT_ID = '+IntToStr(Obrat) +
                             ' and STATUS = 4';
        end;
    5 : begin
          Naslov := 'Pregled današnjih raèunov';
          Stavek := Stavek + ' and OBRAT_ID = '+IntToStr(Obrat) +
                             ' and ((STATUS = 1) or '+
                                   '( (STATUS = 2) and (RACUNI.DAVCNASTEVILKA is NULL) and (DATUM_RACUNA>='+FormatSQLDateTime(Datum) + ') ) or '+
                                   '( (STATUS = 4) and (DOKUMENT_ID is NULL) and '+
                                                      '(DATUM_RACUNA>='+FormatSQLDateTime(Datum) + ') ))';
        end;
  end;

  Stavek := 'select * from ('+Stavek+') R ';

  if MsSql then
    OK := izbira(Naslov,'RACUN;ZAP;H_P',Database_ime,
           ['Dokument='+Stavek+';ORDER BY RIGHT(REPLICATE('' '', 9) + DOKUMENT, 9);WHERE DOKUMENT LIKE ''$%'' ORDER BY RIGHT(REPLICATE('' '', 9) + DOKUMENT, 9)',
            'Raèun='+Stavek+';ORDER BY RACUN;WHERE RACUN LIKE ''$%'' ORDER BY RACUN',
            'Gost='+Stavek+';ORDER BY IME_GOSTA,RACUN;WHERE IME_GOSTA LIKE ''$%'' ORDER BY IME_GOSTA,RACUN',
            'Soba='+Stavek+';ORDER BY SOBA,RACUN;WHERE SOBA LIKE ''$%'' ORDER BY SOBA,RACUN',
            'Skupina='+Stavek+';ORDER BY SKUPINA,RACUN;WHERE SKUPINA LIKE ''$%'' ORDER BY SKUPINA,RACUN',
            'Datum='+Stavek+';ORDER BY DATUM_RACUNA,RACUN;WHERE to_char(DATUM_RACUNA,''dd.mm.yyyy'') LIKE ''%$%'' ORDER BY DATUM_RACUNA,RACUN'],
            Rezultat)
  else
    OK := izbira(Naslov,'RACUN;ZAP;H_P',Database_ime,
           ['Dokument='+Stavek+';ORDER BY LPAD(DOKUMENT,9);WHERE DOKUMENT LIKE ''$%'' ORDER BY LPAD(DOKUMENT,9)',
            'Raèun='+Stavek+';ORDER BY RACUN;WHERE RACUN LIKE ''$%'' ORDER BY RACUN',
            'Gost='+Stavek+';ORDER BY IME_GOSTA,RACUN;WHERE IME_GOSTA LIKE ''$%'' ORDER BY IME_GOSTA,RACUN',
            'Soba='+Stavek+';ORDER BY SOBA,RACUN;WHERE SOBA LIKE ''$%'' ORDER BY SOBA,RACUN',
            'Skupina='+Stavek+';ORDER BY SKUPINA,RACUN;WHERE SKUPINA LIKE ''$%'' ORDER BY SKUPINA,RACUN',
            'Datum='+Stavek+';ORDER BY DATUM_RACUNA,RACUN;WHERE to_char(DATUM_RACUNA,''dd.mm.yyyy'') LIKE ''%$%'' ORDER BY DATUM_RACUNA,RACUN'],
            Rezultat);
{
  if izbira(Naslov,'RACUN;ZAP;H_P',Database_ime,
           ['Dokument='+Stavek+';ORDER BY LPAD(RACUNI.DOKUMENT_ID,9);AND RACUNI.DOKUMENT_ID LIKE ''$%'' ORDER BY LPAD(RACUNI.DOKUMENT_ID,9)',
            'Raèun='+Stavek+';ORDER BY RACUNI.RACUN_ID;AND RACUNI.RACUN_ID LIKE ''$%'' ORDER BY RACUNI.RACUN_ID',
            'Gost='+Stavek+';ORDER BY IME_GOSTA,RACUNI.RACUN_ID;AND decode(RACUNI.GOST_ID,0,RACUNI.NAZIV_GOST,GOST.NAZIV) LIKE ''$%'' ORDER BY IME_GOSTA,RACUNI.RACUN_ID',
            'Soba='+Stavek+';ORDER BY SOBA,RACUNI.RACUN_ID;AND RACUNI.PROSTOR_ID LIKE ''$%'' ORDER BY SOBA,RACUNI.RACUN_ID',
            'Skupina='+Stavek+';ORDER BY SKUPINA,RACUNI.RACUN_ID;AND PARTNER.NAZIV LIKE ''$%'' ORDER BY SKUPINA,RACUNI.RACUN_ID',
            'Datum='+Stavek+';ORDER BY RACUNI.DATUM_RACUNA,RACUNI.RACUN_ID;AND to_char(RACUNI.DATUM_RACUNA,''dd.mm.yyyy'') LIKE ''$%'' ORDER BY RACUNI.DATUM_RACUNA,RACUNI.RACUN_ID'],
            Rezultat) then begin}
  if OK then begin
    Rac:=Rezultat[0];
    Zap:=Rezultat[1];
    H_P:=Rezultat[2];
    Result:=True;
  end else begin
    Rac:=0;
    Zap:=1;
    H_P:=2;
    Result:=False;
  end;

  OmejiIzbor := false;
end;

Function Lista_RacunovPlacilo(Obrat,TipP:integer;
                      var Rac,Zap:integer; var Opis:string):boolean;
var Rezultat:Variant;
    Stavek,Naslov : string;
begin
{  if OmejitevIskanjaR_prm <> 0 then begin
    OmejiIzbor := true;
    OmejiIzborNaX := OmejitevIskanjaR_prm;
  end;}

  Stavek :=
    'select substr(RACUNI.DOKUMENT_ID,1,7) as DOKUMENT, RACUNI.RACUN_ID as RACUN, '+ {RACUNI.RACUN_ZAP as ZAP,'+}
           'substr(decode(RACUNI.RACUN_ZAP,0,'''+Koncni_str+''',RACUNI.RACUN_ZAP || '''+Vmesni_str+'''),1,10) AS ZAPOREDNI,'+
           'substr(decode(RACUNI.GOST_ID,0,RACUNI.NAZIV_GOST,GOST.NAZIV),1,35) as IME_GOSTA,'+
           'RACUNI.PROSTOR_ID as SOBA, '+
           'substr(PARTNER.NAZIV,1,30) as SKUPINA, RACUNI.DATUM_RACUNA,'+
           'decode(RACUNI.HOTEL_PROST,0,'''+Hotelski_str+''',1,'''+Prosti_str+''',2,'''+Zunanji_str+''','''') as VRSTA,'+
           'decode(RACUNI.STATUS,0,'''+Odprt_str+''',1,'''+Izpisan_str+''',2,'''+Zakljucen_str+''',3,'''+Storno_str+''',4,'''+Mirovanje_str+''','''') as STATUS,'+
           'RACUNI.PRIJAVA_ID AS PRIJAVA, RACUNI.DATUM_OD, RACUNI.DATUM_DO, RACUNI.RACUN_ZAP as ZAP, RACUNI.HOTEL_PROST as H_P '+
    'from RACUNI, RACUNI_PLACILA, GOST, PARTNER '+
    'where RACUNI.GOST_ID = GOST.GOST_ID(+) '+
     ' and RACUNI.PARTNER_ID = PARTNER.PARTNER_ID(+) '+
     ' and RACUNI.RACUN_ID = RACUNI_PLACILA.RACUN_ID '+
     ' and RACUNI.RACUN_ZAP = RACUNI_PLACILA.RACUN_ZAP '+
     ' and RACUNI_PLACILA.TIP_PLACILO_ID = '+IntToStr(TipP);

  if Obrat <> 0 then
    Stavek := Stavek + ' and RACUNI.OBRAT_ID = '+IntToStr(Obrat);

  if izbira(Naslov,'RACUN;ZAP;DOKUMENT;ZAPOREDNI',Database_ime,
           ['Dokument='+Stavek+';ORDER BY LPAD(RACUNI.DOKUMENT_ID,9);AND RACUNI.DOKUMENT_ID LIKE ''$%'' ORDER BY LPAD(RACUNI.DOKUMENT_ID,9)',
            'Raèun='+Stavek+';ORDER BY RACUNI.RACUN_ID;AND RACUNI.RACUN_ID LIKE ''$%'' ORDER BY RACUNI.RACUN_ID',
            'Gost='+Stavek+';ORDER BY IME_GOSTA,RACUNI.RACUN_ID;AND decode(RACUNI.GOST_ID,0,RACUNI.NAZIV_GOST,GOST.NAZIV) LIKE ''$%'' ORDER BY IME_GOSTA,RACUNI.RACUN_ID',
            'Soba='+Stavek+';ORDER BY SOBA,RACUNI.RACUN_ID;AND RACUNI.PROSTOR_ID LIKE ''$%'' ORDER BY SOBA,RACUNI.RACUN_ID',
            'Skupina='+Stavek+';ORDER BY SKUPINA,RACUNI.RACUN_ID;AND PARTNER.NAZIV LIKE ''$%'' ORDER BY SKUPINA,RACUNI.RACUN_ID'],
            Rezultat) then begin
    Rac:=Rezultat[0];
    Zap:=Rezultat[1];
    Opis:='Dokum.: '+Rezultat[2]+' / Raèun: '+IntToStr(Rezultat[0])+' '+Rezultat[3];
    Result:=True;
  end else begin
    Rac:=0;
    Zap:=1;
    Opis:='';
    Result:=False;
  end;

  OmejiIzbor := false;
end;

Function Lista_RacunovSobe_Rec(Prijave : string):boolean;
var Rezultat:Variant;
    Stavek : string;
    OK : boolean;
begin
  if Dokument_id_prm then
    Stavek := 'select substr(RACUNI.DOKUMENT_ID,1,7) as DOKUMENT,'
  else
    Stavek := 'select ';

  if MSSql then
    Stavek := Stavek + 'substr(CONVERT(VARCHAR(20),RACUNI.RACUN_ID) || ''  '' || decode(RACUNI.RACUN_ZAP,0,'''+Koncni_str+''',CONVERT(VARCHAR(10),RACUNI.RACUN_ZAP) || '''+Vmesni_str+'''),1,16) as RACUN, '
  else
    Stavek := Stavek + 'substr(RACUNI.RACUN_ID || ''  '' || decode(RACUNI.RACUN_ZAP,0,'''+Koncni_str+''',RACUNI.RACUN_ZAP || '''+Vmesni_str+'''),1,16) as RACUN, ';

  Stavek := Stavek +
           'substr(GOST.NAZIV,1,35) as IME_GOSTA,'+
           'RACUNI.PROSTOR_ID as SOBA, '+
           'RACUNI.DATUM_RACUNA as DATUM_RACUNA,'+
           'STORITEV.NAZIV, RACUN_STORITVE.KOLICINA, Round(RACUN_STORITVE.CENA_SIT,2) as CENA,'+
           'Round(RACUN_STORITVE.VREDNOST_POPUSTA,2) as POPUST,'+
	   'Round((RACUN_STORITVE.KOLICINA * RACUN_STORITVE.CENA_SIT) - RACUN_STORITVE.VREDNOST_POPUSTA,2) as ZNESEK,'+
           'decode(RACUNI.HOTEL_PROST,0,'''+Hotelski_str+''',1,'''+Prosti_str+''',2,'''+Zunanji_str+''','''') as VRSTA,'+
           'decode(RACUNI.STATUS,0,'''+Odprt_str+''',1,'''+Izpisan_str+''',2,'''+Zakljucen_str+''',3,'''+Storno_str+''',4,'''+Mirovanje_str+''','''') as STATUS,'+
           'RACUNI.DATUM_OD, RACUNI.DATUM_DO '+
     'from RACUNI,RACUN_STORITVE,STORITEV, PRIJAVA, GOST '+
    'where PRIJAVA.GOST_ID = GOST.GOST_ID '+
     ' and RACUNI.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID '+
     ' and RACUN_STORITVE.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE '+
     ' and RACUN_STORITVE.STORITEV_ID = STORITEV.STORITEV_ID '+
     ' and RACUNI.RACUN_ID = RACUN_STORITVE.RACUN_ID '+
     ' and RACUNI.RACUN_ZAP = RACUN_STORITVE.RACUN_ZAP '+
     ' and RACUNI.PRIJAVA_ID in ('+Prijave+')';

  if Dokument_id_prm then begin
    if MsSql then
      OK := izbira('Raèuni','RACUN',Database_ime,
               ['Dokument='+Stavek+';ORDER BY RIGHT(REPLICATE('' '', 9) + RACUNI.DOKUMENT_ID, 9),RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID;'+
                                    'AND RACUNI.DOKUMENT_ID LIKE ''$%'' ORDER BY RIGHT(REPLICATE('' '', 9) + RACUNI.DOKUMENT_ID, 9),RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID',
                'Raèun='+Stavek+';ORDER BY RACUNI.RACUN_ID,RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID;AND RACUNI.RACUN_ID LIKE ''$%'' ORDER BY RACUNI.RACUN_ID,RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID',
                'Gost='+Stavek+';ORDER BY IME_GOSTA,RACUNI.RACUN_ID,RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID;AND GOST.NAZIV LIKE ''$%'' ORDER BY IME_GOSTA,RACUNI.RACUN_ID,RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID'],
                Rezultat)
    else
      OK := izbira('Raèuni','RACUN',Database_ime,
               ['Dokument='+Stavek+';ORDER BY LPAD(RACUNI.DOKUMENT_ID,9),RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID;AND RACUNI.DOKUMENT_ID LIKE ''$%'' ORDER BY LPAD(RACUNI.DOKUMENT_ID,9),RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID',
                'Raèun='+Stavek+';ORDER BY RACUNI.RACUN_ID,RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID;AND RACUNI.RACUN_ID LIKE ''$%'' ORDER BY RACUNI.RACUN_ID,RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID',
                'Gost='+Stavek+';ORDER BY IME_GOSTA,RACUNI.RACUN_ID,RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID;AND GOST.NAZIV LIKE ''$%'' ORDER BY IME_GOSTA,RACUNI.RACUN_ID,RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID'],
                Rezultat);

    if OK then begin
      Result:=True;
    end else begin
      Result:=False;
    end;
  end
  else begin
    if izbira('Raèuni','RACUN',Database_ime,
             ['Raèun='+Stavek+';ORDER BY RACUNI.RACUN_ID,RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID;AND RACUNI.RACUN_ID LIKE ''$%'' ORDER BY RACUNI.RACUN_ID,RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID',
              'Gost='+Stavek+';ORDER BY IME_GOSTA,RACUNI.RACUN_ID,RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID;AND GOST.NAZIV LIKE ''$%'' ORDER BY IME_GOSTA,RACUNI.RACUN_ID,RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID'],
              Rezultat) then begin
      Result:=True;
    end else begin
      Result:=False;
    end;
  end;
end;

Function Lista_RacunovSobe_Gast(Prijave : string; ID : integer):boolean;
var Rezultat:Variant;
    Stavek : string;
begin
  if MSSql then begin

    Stavek :=
      'select * from ( '+
      'select RP.RACUN_ID, SM.NAZIV as STR_MESTO, substr(G.NAZIV,1,35) as IME_GOSTA,'+
             'SUBSTRING(CONVERT(VARCHAR(40),RP.DATUM,104) + ''  '' + CONVERT(VARCHAR(40),RP.URA_PLACILA,108),1,20) as DATUM_RACUNA,'+
             'SUBSTRING(N4.NAZIV,1,30) as NAZIV, '+
             'ROUND(RS.ZNESEK * (1 - ISNULL(RS.CENA_NABAVNA,0)/100 ) * CASE R.PLACANO WHEN 0  THEN 0  ELSE RP.DELNI_ZNESEK/R.PLACANO END ,2)  AS ZNESEK, '+
             'PL.NAZIV as PLACILO '+
      'from RACPLACI RP, RACGLAVA R, NACPLAC PL, RACPOZIC RS, NIVO4 N4,PRIJAVA P, GOST G, STR_MESTO SM '+
      'where P.GOST_ID = G.GOST_ID '+
       ' and RP.GOST_PRIJAVA_ID = P.PRIJAVA_ID '+
       ' and RP.TOCILNICA_ID = SM.STR_MESTO_ID '+
       ' and RS.NIVO4_ID = N4.NIVO4_ID '+
       ' and RP.RACUN_ID = RS.RACUN_ID '+
       ' and RP.RACUN_ID = R.RACUN_ID '+
       ' and RP.PLACILO_ID = PL.PLACILO_ID '+
       ' and RP.GOST_PRIJAVA_ID in ('+Prijave+')';

    if ID=1 then
      Stavek := Stavek + ' and RP.PLACILO_ID = ' + IntToStr(GastPlacId_prm);

    if CheckRacuniZDR_prm then begin
      Stavek := Stavek +
        ' union all '+
        'SELECT R.STEV_KNJ AS RACUN_ID, '+
               'SM.NAZIV AS STR_MESTO, '+
               'SUBSTRING(G.NAZIV,1,35) AS IME_GOSTA, '+
               'SUBSTRING(CONVERT(VARCHAR,ISNULL(RP.DAN_URA,R.DATUMRAC),104) + ''  '' + CONVERT(VARCHAR,ISNULL(RP.DAN_URA,R.DATUMRAC),108),1,20) AS DATUM_RACUNA, '+
               'SUBSTRING(S.NAZIV,1,30) AS NAZIV, '+
               'ROUND( (Z2.VREDGOST * (CASE WHEN R.ZA_PLACILO = 0 THEN 0 ELSE (CASE WHEN Z1.POSLANO = ''R'' THEN R.ZA_PLACILO ELSE RP.ZNESEK_SIT END/R.ZA_PLACILO) END)) ,2) AS ZNESEK, '+
               'CASE WHEN Z1.POSLANO = ''R'' THEN ''HOTEL KREDIT'' ELSE PL.NAZIV END AS PLACILO '+
        'FROM PRIJAVA P, GOST G, WEL_DOT.ZAKLANAL Z2, WEL_DOT.ZAKLJUCI Z1, '+
             'WEL_DOT.RACUNI R LEFT OUTER JOIN WEL_DOT.RACUNI_PLACILA RP ON R.STEV_KNJ = RP.STEV_KNJ '+
                              'LEFT OUTER JOIN WEL_DOT.VRSTEPLACIL PL ON RP.VRSTAPLACILA = PL.VRSTA_ID, '+
             'STORITEV S, STR_MESTO SM '+
        'WHERE P.GOST_ID = G.GOST_ID '+
         ' AND P.PRIJAVA_ID = Z1.PRIJAVA_ID_REC '+
         ' AND Z1.TIP_KNJ = Z2. TIP_KNJ '+
         ' AND Z1.STEV_KNJ = Z2.STEV_KNJ '+
         ' AND Z2.SIF_STOR = S.STORITEV_ID '+
         ' AND CASE WHEN Z2.KAZALTER = 9 THEN 11 ELSE 12 END = S.VRSTA_STORITVE '+
         ' AND Z1.STEVGOST = R.STEV_KNJ '+
         ' AND R.OBRATRACUNA = SM.STR_MESTO_ID '+
         ' AND P.PRIJAVA_ID IN ('+Prijave+')'+
         ' AND Z2.VREDGOST <> 0 ';
      if ID=1 then
        Stavek := Stavek + ' AND PL.KREDITNAK = ''R'''
      else
        Stavek := Stavek + ' AND ( PL.KREDITNAK = ''R'' OR Z1.POSLANO = ''R'')';

      Stavek := Stavek +
        ' union all '+
        'SELECT R.STEV_KNJ AS RACUN_ID, '+
               'SM.NAZIV AS STR_MESTO, '+
               'SUBSTRING(G.NAZIV,1,35) AS IME_GOSTA, '+
               'SUBSTRING(CONVERT(VARCHAR,ISNULL(RP.DAN_URA,R.DATUMRAC),104) + ''  '' + CONVERT(VARCHAR,ISNULL(RP.DAN_URA,R.DATUMRAC),108),1,20) AS DATUM_RACUNA, '+
               'SUBSTRING(S.NAZIV,1,30) AS NAZIV, '+
               'ROUND( (Z2.VREDGOST * (CASE WHEN R.ZA_PLACILO = 0 THEN 0 ELSE (CASE WHEN Z1.POSLANO = ''R'' THEN R.ZA_PLACILO ELSE RP.ZNESEK_SIT END/R.ZA_PLACILO) END)) ,2) AS ZNESEK, '+
               'CASE WHEN Z1.POSLANO = ''R'' THEN ''HOTEL KREDIT'' ELSE PL.NAZIV END AS PLACILO '+
        'FROM PRIJAVA P, GOST G, WEL_SMT.ZAKLANAL Z2, WEL_SMT.ZAKLJUCI Z1, '+
             'WEL_SMT.RACUNI R LEFT OUTER JOIN WEL_SMT.RACUNI_PLACILA RP ON R.STEV_KNJ = RP.STEV_KNJ '+
                              'LEFT OUTER JOIN WEL_SMT.VRSTEPLACIL PL ON RP.VRSTAPLACILA = PL.VRSTA_ID, '+
             'STORITEV S, STR_MESTO SM '+
        'WHERE P.GOST_ID = G.GOST_ID '+
         ' AND P.PRIJAVA_ID = Z1.PRIJAVA_ID_REC '+
         ' AND Z1.TIP_KNJ = Z2. TIP_KNJ '+
         ' AND Z1.STEV_KNJ = Z2.STEV_KNJ '+
         ' AND Z2.SIF_STOR = S.STORITEV_ID '+
         ' AND CASE WHEN Z2.KAZALTER = 9 THEN 11 ELSE 12 END = S.VRSTA_STORITVE '+
         ' AND Z1.STEVGOST = R.STEV_KNJ '+
         ' AND R.OBRATRACUNA = SM.STR_MESTO_ID '+
         ' AND P.PRIJAVA_ID IN ('+Prijave+')'+
         ' AND Z2.VREDGOST <> 0 ';
      if ID=1 then
        Stavek := Stavek + ' AND PL.KREDITNAK = ''R'''
      else
        Stavek := Stavek + ' AND ( PL.KREDITNAK = ''R'' OR Z1.POSLANO = ''R'')';

      Stavek := Stavek +
        ' union all '+
        'SELECT R.STEV_KNJ AS RACUN_ID, '+
               'SM.NAZIV AS STR_MESTO, '+
               'SUBSTRING(G.NAZIV,1,35) AS IME_GOSTA, '+
               'SUBSTRING(CONVERT(VARCHAR,ISNULL(RP.DAN_URA,R.DATUMRAC),104) + ''  '' + CONVERT(VARCHAR,ISNULL(RP.DAN_URA,R.DATUMRAC),108),1,20) AS DATUM_RACUNA, '+
               'SUBSTRING(S.NAZIV,1,30) AS NAZIV, '+
               'ROUND( (Z2.VREDGOST * (CASE WHEN R.ZA_PLACILO = 0 THEN 0 ELSE (CASE WHEN Z1.POSLANO = ''R'' THEN R.ZA_PLACILO ELSE RP.ZNESEK_SIT END/R.ZA_PLACILO) END)) ,2) AS ZNESEK, '+
               'CASE WHEN Z1.POSLANO = ''R'' THEN ''HOTEL KREDIT'' ELSE PL.NAZIV END AS PLACILO '+
        'FROM PRIJAVA P, GOST G, WEL_STR.ZAKLANAL Z2, WEL_STR.ZAKLJUCI Z1, '+
             'WEL_STR.RACUNI R LEFT OUTER JOIN WEL_STR.RACUNI_PLACILA RP ON R.STEV_KNJ = RP.STEV_KNJ '+
                              'LEFT OUTER JOIN WEL_STR.VRSTEPLACIL PL ON RP.VRSTAPLACILA = PL.VRSTA_ID, '+
             'STORITEV S, STR_MESTO SM '+
        'WHERE P.GOST_ID = G.GOST_ID '+
         ' AND P.PRIJAVA_ID = Z1.PRIJAVA_ID_REC '+
         ' AND Z1.TIP_KNJ = Z2. TIP_KNJ '+
         ' AND Z1.STEV_KNJ = Z2.STEV_KNJ '+
         ' AND Z2.SIF_STOR = S.STORITEV_ID '+
         ' AND CASE WHEN Z2.KAZALTER = 9 THEN 11 ELSE 12 END = S.VRSTA_STORITVE '+
         ' AND Z1.STEVGOST = R.STEV_KNJ '+
         ' AND R.OBRATRACUNA = SM.STR_MESTO_ID '+
         ' AND P.PRIJAVA_ID IN ('+Prijave+')'+
         ' AND Z2.VREDGOST <> 0 ';
      if ID=1 then
        Stavek := Stavek + ' AND PL.KREDITNAK = ''R'''
      else
        Stavek := Stavek + ' AND ( PL.KREDITNAK = ''R'' OR Z1.POSLANO = ''R'')';



    end;

    Stavek := Stavek + ') A ';

    if izbira('Raèuni','RACUN_ID',Database_ime,
             ['Raèun='+Stavek+';ORDER BY A.RACUN_ID,A.NAZIV;WHERE A.RACUN_ID LIKE ''$%'' ORDER BY A.RACUN_ID,A.NAZIV',
              'Gost='+Stavek+';ORDER BY A.IME_GOSTA,A.RACUN_ID,A.NAZIV;WHERE A.IME_GOSTA LIKE ''$%'' ORDER BY A.IME_GOSTA,A.RACUN_ID,A.NAZIV'],
              Rezultat) then begin
      Result:=True;
    end else begin
      Result:=False;
    end;


  end
  else begin

    Stavek := 'select /*+FIRST_ROWS*/ * from ( '+
              'select hk.RACUN_ID, SM.NAZIV STR_MESTO, substr(G.NAZIV,1,35) as IME_GOSTA, '+
                     'SUBSTR(hk.DATUM_RACUNA,1,20) DATUM_RACUNA, hk.NAZIV, hk.ZNESEK, hk.PLACILO '+
               ' from hk_gast hk, PRIJAVA P, GOST G, STR_MESTO SM '+
              ' where P.GOST_ID = G.GOST_ID '+
                ' and hk.GOST_PRIJAVA_ID = P.PRIJAVA_ID '+
                ' and hk.STR_MESTO_ID = SM.STR_MESTO_ID '+
                ' and hk.GOST_PRIJAVA_ID in ('+Prijave+')';
             //   ' and P.PRIJAVA_ID in ('+Prijave+')';
    if ID=1 then
      Stavek := Stavek + ' and hk.PLACILO_ID = ' + IntToStr(GastPlacId_prm);

    Stavek := Stavek + ') A ';

    if izbira('Raèuni','RACUN_ID',Database_ime,
             ['Raèun='+Stavek+';ORDER BY A.RACUN_ID,A.NAZIV;WHERE A.RACUN_ID LIKE ''$%'' ORDER BY A.RACUN_ID,A.NAZIV',
              'Gost='+Stavek+';ORDER BY A.IME_GOSTA,A.RACUN_ID,A.NAZIV;WHERE A.IME_GOSTA LIKE ''$%'' ORDER BY A.IME_GOSTA,A.RACUN_ID,A.NAZIV'],
              Rezultat) then begin
      Result:=True;
    end else begin
      Result:=False;
    end;

  end;
end;

Function ListaPartnerjev(var sifra:integer;var naziv:string):boolean;
var Rezultat:Variant;
    OK : boolean;
begin
  if ModelSAP_prm then
    OK := izbira('Partnerji','Partner;Naziv',Database_ime,
               ['Naziv=SELECT PARTNER_ID Partner, SUBSTR(NAZIV,1,60) NAZIV, SUBSTR(NAS_ULICA,1,45) Naslov, POSTA_ID Pošta, SUBSTR(NAZIVPOSTA,1,45) Kraj, decode(VRSTA_ERACUNA,1,''UJP   '',null) UJP, KNJ_KUPEC SAP_Kupec, KNJ_DOBAVITELJ SAP_Dobavitelj, DAVCNAST IDŠT, '+
                             'OPOMBA, TEL, FAX, EMAIL, KON_OSEBA Kontakt, KATEGORIJA_ID POZOR '+
                      'FROM PARTNER WHERE NVL(V_UPORABI,0)<>2;ORDER BY NAZIV;AND NAZIV LIKE ''$%'' ORDER BY NAZIV',
                'Tekst=SELECT PARTNER_ID Partner, SUBSTR(NAZIV,1,60) NAZIV, SUBSTR(NAS_ULICA,1,45) Naslov, POSTA_ID Pošta, SUBSTR(NAZIVPOSTA,1,45) Kraj, decode(VRSTA_ERACUNA,1,''UJP   '',null) UJP, KNJ_KUPEC SAP_Kupec, KNJ_DOBAVITELJ SAP_Dobavitelj, DAVCNAST IDŠT, '+
                             'OPOMBA, TEL, FAX, EMAIL, KON_OSEBA Kontakt, KATEGORIJA_ID POZOR '+
                      'FROM PARTNER WHERE NVL(V_UPORABI,0)<>2;ORDER BY NAZIV;AND NAZIV LIKE ''%$%'' ORDER BY NAZIV',
                'Partner=SELECT PARTNER_ID Partner, SUBSTR(NAZIV,1,60) NAZIV, SUBSTR(NAS_ULICA,1,45) Naslov, POSTA_ID Pošta, SUBSTR(NAZIVPOSTA,1,45) Kraj, decode(VRSTA_ERACUNA,1,''UJP   '',null) UJP, KNJ_KUPEC SAP_Kupec, KNJ_DOBAVITELJ SAP_Dobavitelj, DAVCNAST IDŠT, '+
                             'OPOMBA, TEL, FAX, EMAIL, KON_OSEBA Kontakt, KATEGORIJA_ID POZOR '+
                        'FROM PARTNER WHERE NVL(V_UPORABI,0)<>2;ORDER BY PARTNER_ID;AND PARTNER_ID LIKE ''$%'' ORDER BY PARTNER_ID',
                'Kupec=SELECT KNJ_KUPEC SAP_Kupec, PARTNER_ID Partner, SUBSTR(NAZIV,1,60) NAZIV, SUBSTR(NAS_ULICA,1,45) Naslov, POSTA_ID Pošta, SUBSTR(NAZIVPOSTA,1,45) Kraj, decode(VRSTA_ERACUNA,1,''UJP   '',null) UJP, KNJ_DOBAVITELJ SAP_Dobavitelj, DAVCNAST IDŠT, '+
                             'OPOMBA, TEL, FAX, EMAIL, KON_OSEBA Kontakt, KATEGORIJA_ID POZOR '+
                      'FROM PARTNER WHERE NVL(V_UPORABI,0)<>2;ORDER BY KNJ_KUPEC;AND KNJ_KUPEC LIKE ''$%'' ORDER BY KNJ_KUPEC',
                'IDŠT=SELECT DAVCNAST IDŠT, PARTNER_ID Partner, SUBSTR(NAZIV,1,60) NAZIV, SUBSTR(NAS_ULICA,1,45) Naslov, POSTA_ID Pošta, SUBSTR(NAZIVPOSTA,1,45) Kraj, decode(VRSTA_ERACUNA,1,''UJP   '',null) UJP, KNJ_KUPEC SAP_Kupec, KNJ_DOBAVITELJ SAP_Dobavitelj, '+
                             'OPOMBA, TEL, FAX, EMAIL, KON_OSEBA Kontakt, KATEGORIJA_ID POZOR '+
                     'FROM PARTNER WHERE NVL(V_UPORABI,0)<>2;ORDER BY DAVCNAST;AND DAVCNAST LIKE ''$%'' ORDER BY DAVCNAST'],
                Rezultat)
  else
    OK := izbira('Partnerji','Partner;Naziv',Database_ime,
               ['Naziv=SELECT PARTNER_ID Partner, SUBSTR(NAZIV,1,60) NAZIV, SUBSTR(NAS_ULICA,1,45) Naslov, POSTA_ID Pošta, SUBSTR(NAZIVPOSTA,1,45) Kraj, decode(VRSTA_ERACUNA,1,''UJP   '',null) UJP, DAVCNAST IDŠT, OPOMBA, TEL, FAX, EMAIL, KON_OSEBA Kontakt, '+
                             'KATEGORIJA_ID POZOR '+
                      'FROM PARTNER WHERE NVL(V_UPORABI,0)<>2;ORDER BY NAZIV;AND NAZIV LIKE ''$%'' ORDER BY NAZIV',
                'Tekst=SELECT PARTNER_ID Partner, SUBSTR(NAZIV,1,60) NAZIV, SUBSTR(NAS_ULICA,1,45) Naslov, POSTA_ID Pošta, SUBSTR(NAZIVPOSTA,1,45) Kraj, decode(VRSTA_ERACUNA,1,''UJP   '',null) UJP, DAVCNAST IDŠT, OPOMBA, TEL, FAX, EMAIL, KON_OSEBA Kontakt, '+
                             'KATEGORIJA_ID POZOR '+
                      'FROM PARTNER WHERE NVL(V_UPORABI,0)<>2;ORDER BY NAZIV;AND NAZIV LIKE ''%$%'' ORDER BY NAZIV',
                'Partner=SELECT PARTNER_ID Partner, SUBSTR(NAZIV,1,60) NAZIV, SUBSTR(NAS_ULICA,1,45) Naslov, POSTA_ID Pošta, SUBSTR(NAZIVPOSTA,1,45) Kraj, decode(VRSTA_ERACUNA,1,''UJP   '',null) UJP, DAVCNAST IDŠT, OPOMBA, TEL, FAX, EMAIL, KON_OSEBA Kontakt, '+
                              'KATEGORIJA_ID POZOR '+
                      'FROM PARTNER WHERE NVL(V_UPORABI,0)<>2;ORDER BY PARTNER_ID;AND PARTNER_ID LIKE ''$%'' ORDER BY PARTNER_ID',
                'IDŠT=SELECT DAVCNAST IDŠT, PARTNER_ID Partner, SUBSTR(NAZIV,1,60) NAZIV, SUBSTR(NAS_ULICA,1,45) Naslov, POSTA_ID Pošta, SUBSTR(NAZIVPOSTA,1,45) Kraj, decode(VRSTA_ERACUNA,1,''UJP   '',null) UJP, OPOMBA, TEL, FAX, EMAIL, KON_OSEBA Kontakt, '+
                              'KATEGORIJA_ID POZOR '+
                      'FROM PARTNER WHERE NVL(V_UPORABI,0)<>2;ORDER BY DAVCNAST;AND DAVCNAST LIKE ''$%'' ORDER BY DAVCNAST'],
                Rezultat);

  if OK then begin
    sifra:=Rezultat[0];
    naziv:=Rezultat[1];
    Result:=True;
  end else begin
    sifra:=0;
    naziv:='';
    Result:=False;
  end;
end;

Function ListaPartnerjevTip(Tip : integer; var sifra:integer;var naziv:string):boolean;
var Rezultat:Variant;
    OK : boolean;
begin
  if (Tip in [5,8]) and KontrolaReprezentac_prm then
      OK := izbira('Partnerji','Partner;Naziv',Database_ime,
                 ['Naziv=SELECT PARTNER_ID Partner, SUBSTR(NAZIV,1,60) NAZIV, SUBSTR(NAS_ULICA,1,45) Naslov, POSTA_ID Pošta, SUBSTR(NAZIVPOSTA,1,45) Kraj, decode(VRSTA_ERACUNA,1,''UJP   '',null) UJP, KNJ_KUPEC SAP_Kupec, KNJ_DOBAVITELJ SAP_Dobavitelj, DAVCNAST IDŠT, '+
                               'OPOMBA, TEL, FAX, EMAIL, KON_OSEBA Kontakt, KATEGORIJA_ID POZOR '+
                        'FROM PARTNER WHERE NVL(V_UPORABI,0)<>2 AND TIP_PARTNER='+IntToStr(Tip)+
                                      ' AND PARTNER_ID IN (SELECT c.partner_id '+
                                                           ' FROM str_mesto a, str_mesto b, partner c '+
                                                          ' WHERE a.str_mesto_id = '+IntToStr(TekociObrat)+
                                                            ' AND a.firma = b.firma '+
                                                            ' AND b.str_mesto_id = c.oce_partner_id) '+
                        ';ORDER BY NAZIV;AND NAZIV LIKE ''$%'' ORDER BY NAZIV',
                  'Tekst=SELECT PARTNER_ID Partner, SUBSTR(NAZIV,1,60) NAZIV, SUBSTR(NAS_ULICA,1,45) Naslov, POSTA_ID Pošta, SUBSTR(NAZIVPOSTA,1,45) Kraj, decode(VRSTA_ERACUNA,1,''UJP   '',null) UJP, KNJ_KUPEC SAP_Kupec, KNJ_DOBAVITELJ SAP_Dobavitelj, DAVCNAST IDŠT, '+
                               'OPOMBA, TEL, FAX, EMAIL, KON_OSEBA Kontakt, KATEGORIJA_ID POZOR '+
                        'FROM PARTNER WHERE NVL(V_UPORABI,0)<>2 AND TIP_PARTNER='+IntToStr(Tip)+
                                      ' AND PARTNER_ID IN (SELECT c.partner_id '+
                                                           ' FROM str_mesto a, str_mesto b, partner c '+
                                                          ' WHERE a.str_mesto_id = '+IntToStr(TekociObrat)+
                                                            ' AND a.firma = b.firma '+
                                                            ' AND b.str_mesto_id = c.oce_partner_id) '+
                        ';ORDER BY NAZIV;AND NAZIV LIKE ''%$%'' ORDER BY NAZIV',
                  'Partner=SELECT PARTNER_ID Partner, SUBSTR(NAZIV,1,60) NAZIV, SUBSTR(NAS_ULICA,1,45) Naslov, POSTA_ID Pošta, SUBSTR(NAZIVPOSTA,1,45) Kraj, decode(VRSTA_ERACUNA,1,''UJP   '',null) UJP, KNJ_KUPEC SAP_Kupec, KNJ_DOBAVITELJ SAP_Dobavitelj, DAVCNAST IDŠT, '+
                                 'OPOMBA, TEL, FAX, EMAIL, KON_OSEBA Kontakt, KATEGORIJA_ID POZOR '+
                          'FROM PARTNER WHERE NVL(V_UPORABI,0)<>2 AND TIP_PARTNER='+IntToStr(Tip)+
                                      ' AND PARTNER_ID IN (SELECT c.partner_id '+
                                                           ' FROM str_mesto a, str_mesto b, partner c '+
                                                          ' WHERE a.str_mesto_id = '+IntToStr(TekociObrat)+
                                                            ' AND a.firma = b.firma '+
                                                            ' AND b.str_mesto_id = c.oce_partner_id) '+
                          ';ORDER BY PARTNER_ID;AND PARTNER_ID LIKE ''$%'' ORDER BY PARTNER_ID',
                  'Kupec=SELECT KNJ_KUPEC SAP_Kupec, PARTNER_ID Partner, SUBSTR(NAZIV,1,60) NAZIV, SUBSTR(NAS_ULICA,1,45) Naslov, POSTA_ID Pošta, SUBSTR(NAZIVPOSTA,1,45) Kraj, decode(VRSTA_ERACUNA,1,''UJP   '',null) UJP, KNJ_DOBAVITELJ SAP_Dobavitelj, DAVCNAST IDŠT, '+
                               'OPOMBA, TEL, FAX, EMAIL, KON_OSEBA Kontakt, KATEGORIJA_ID POZOR '+
                        'FROM PARTNER WHERE NVL(V_UPORABI,0)<>2 AND TIP_PARTNER='+IntToStr(Tip)+
                                      ' AND PARTNER_ID IN (SELECT c.partner_id '+
                                                           ' FROM str_mesto a, str_mesto b, partner c '+
                                                          ' WHERE a.str_mesto_id = '+IntToStr(TekociObrat)+
                                                            ' AND a.firma = b.firma '+
                                                            ' AND b.str_mesto_id = c.oce_partner_id) '+
                        ';ORDER BY KNJ_KUPEC;AND KNJ_KUPEC LIKE ''$%'' ORDER BY KNJ_KUPEC',
                  'IDŠT=SELECT DAVCNAST IDŠT, PARTNER_ID Partner, SUBSTR(NAZIV,1,60) NAZIV, SUBSTR(NAS_ULICA,1,45) Naslov, POSTA_ID Pošta, SUBSTR(NAZIVPOSTA,1,45) Kraj, decode(VRSTA_ERACUNA,1,''UJP   '',null) UJP, KNJ_KUPEC SAP_Kupec, KNJ_DOBAVITELJ SAP_Dobavitelj, '+
                              'OPOMBA, TEL, FAX, EMAIL, KON_OSEBA Kontakt, KATEGORIJA_ID POZOR '+
                       'FROM PARTNER WHERE NVL(V_UPORABI,0)<>2 AND TIP_PARTNER='+IntToStr(Tip)+
                                      ' AND PARTNER_ID IN (SELECT c.partner_id '+
                                                           ' FROM str_mesto a, str_mesto b, partner c '+
                                                          ' WHERE a.str_mesto_id = '+IntToStr(TekociObrat)+
                                                            ' AND a.firma = b.firma '+
                                                            ' AND b.str_mesto_id = c.oce_partner_id) '+
                       ';ORDER BY DAVCNAST;AND DAVCNAST LIKE ''$%'' ORDER BY DAVCNAST'],
                  Rezultat)


  else if Tip <> 1 then begin
    if ModelSAP_prm then
      OK := izbira('Partnerji','Partner;Naziv',Database_ime,
                 ['Naziv=SELECT PARTNER_ID Partner, SUBSTR(NAZIV,1,60) NAZIV, SUBSTR(NAS_ULICA,1,45) Naslov, POSTA_ID Pošta, SUBSTR(NAZIVPOSTA,1,45) Kraj, decode(VRSTA_ERACUNA,1,''UJP   '',null) UJP, KNJ_KUPEC SAP_Kupec, KNJ_DOBAVITELJ SAP_Dobavitelj, DAVCNAST IDŠT, '+
                               'OPOMBA, TEL, FAX, EMAIL, KON_OSEBA Kontakt, KATEGORIJA_ID POZOR '+
                        'FROM PARTNER WHERE NVL(V_UPORABI,0)<>2 AND TIP_PARTNER='+IntToStr(Tip)+';ORDER BY NAZIV;AND NAZIV LIKE ''$%'' ORDER BY NAZIV',
                  'Tekst=SELECT PARTNER_ID Partner, SUBSTR(NAZIV,1,60) NAZIV, SUBSTR(NAS_ULICA,1,45) Naslov, POSTA_ID Pošta, SUBSTR(NAZIVPOSTA,1,45) Kraj, decode(VRSTA_ERACUNA,1,''UJP   '',null) UJP, KNJ_KUPEC SAP_Kupec, KNJ_DOBAVITELJ SAP_Dobavitelj, DAVCNAST IDŠT, '+
                               'OPOMBA, TEL, FAX, EMAIL, KON_OSEBA Kontakt, KATEGORIJA_ID POZOR '+
                        'FROM PARTNER WHERE NVL(V_UPORABI,0)<>2 AND TIP_PARTNER='+IntToStr(Tip)+';ORDER BY NAZIV;AND NAZIV LIKE ''%$%'' ORDER BY NAZIV',
                  'Partner=SELECT PARTNER_ID Partner, SUBSTR(NAZIV,1,60) NAZIV, SUBSTR(NAS_ULICA,1,45) Naslov, POSTA_ID Pošta, SUBSTR(NAZIVPOSTA,1,45) Kraj, decode(VRSTA_ERACUNA,1,''UJP   '',null) UJP, KNJ_KUPEC SAP_Kupec, KNJ_DOBAVITELJ SAP_Dobavitelj, DAVCNAST IDŠT, '+
                                 'OPOMBA, TEL, FAX, EMAIL, KON_OSEBA Kontakt, KATEGORIJA_ID POZOR '+
                          'FROM PARTNER WHERE NVL(V_UPORABI,0)<>2 AND TIP_PARTNER='+IntToStr(Tip)+';ORDER BY PARTNER_ID;AND PARTNER_ID LIKE ''$%'' ORDER BY PARTNER_ID',
                  'Kupec=SELECT KNJ_KUPEC SAP_Kupec, PARTNER_ID Partner, SUBSTR(NAZIV,1,60) NAZIV, SUBSTR(NAS_ULICA,1,45) Naslov, POSTA_ID Pošta, SUBSTR(NAZIVPOSTA,1,45) Kraj, decode(VRSTA_ERACUNA,1,''UJP   '',null) UJP, KNJ_DOBAVITELJ SAP_Dobavitelj, DAVCNAST IDŠT, '+
                               'OPOMBA, TEL, FAX, EMAIL, KON_OSEBA Kontakt, KATEGORIJA_ID POZOR '+
                        'FROM PARTNER WHERE NVL(V_UPORABI,0)<>2 AND TIP_PARTNER='+IntToStr(Tip)+';ORDER BY KNJ_KUPEC;AND KNJ_KUPEC LIKE ''$%'' ORDER BY KNJ_KUPEC',
                  'IDŠT=SELECT DAVCNAST IDŠT, PARTNER_ID Partner, SUBSTR(NAZIV,1,60) NAZIV, SUBSTR(NAS_ULICA,1,45) Naslov, POSTA_ID Pošta, SUBSTR(NAZIVPOSTA,1,45) Kraj, decode(VRSTA_ERACUNA,1,''UJP   '',null) UJP, KNJ_KUPEC SAP_Kupec, KNJ_DOBAVITELJ SAP_Dobavitelj, '+
                              'OPOMBA, TEL, FAX, EMAIL, KON_OSEBA Kontakt, KATEGORIJA_ID POZOR '+
                       'FROM PARTNER WHERE NVL(V_UPORABI,0)<>2 AND TIP_PARTNER='+IntToStr(Tip)+';ORDER BY DAVCNAST;AND DAVCNAST LIKE ''$%'' ORDER BY DAVCNAST'],
                  Rezultat)
    else
      OK := izbira('Partnerji','Partner;Naziv',Database_ime,
               ['Naziv=SELECT PARTNER_ID Partner, SUBSTR(NAZIV,1,60) NAZIV, SUBSTR(NAS_ULICA,1,45) Naslov, POSTA_ID Pošta, SUBSTR(NAZIVPOSTA,1,45) Kraj, decode(VRSTA_ERACUNA,1,''UJP   '',null) UJP, DAVCNAST IDŠT, OPOMBA, TEL, FAX, EMAIL, KON_OSEBA Kontakt, '+
                             'KATEGORIJA_ID POZOR '+
                      'FROM PARTNER WHERE NVL(V_UPORABI,0)<>2 AND TIP_PARTNER='+IntToStr(Tip)+';ORDER BY NAZIV;AND NAZIV LIKE ''$%'' ORDER BY NAZIV',
                'Tekst=SELECT PARTNER_ID Partner, SUBSTR(NAZIV,1,60) NAZIV, SUBSTR(NAS_ULICA,1,45) Naslov, POSTA_ID Pošta, SUBSTR(NAZIVPOSTA,1,45) Kraj, decode(VRSTA_ERACUNA,1,''UJP   '',null) UJP, DAVCNAST IDŠT, OPOMBA, TEL, FAX, EMAIL, KON_OSEBA Kontakt, '+
                             'KATEGORIJA_ID POZOR '+
                      'FROM PARTNER WHERE NVL(V_UPORABI,0)<>2 AND TIP_PARTNER='+IntToStr(Tip)+';ORDER BY NAZIV;AND NAZIV LIKE ''%$%'' ORDER BY NAZIV',
                'Partner=SELECT PARTNER_ID Partner, SUBSTR(NAZIV,1,60) NAZIV, SUBSTR(NAS_ULICA,1,45) Naslov, POSTA_ID Pošta, SUBSTR(NAZIVPOSTA,1,45) Kraj, decode(VRSTA_ERACUNA,1,''UJP   '',null) UJP, DAVCNAST IDŠT, OPOMBA, TEL, FAX, EMAIL, KON_OSEBA Kontakt, '+
                               'KATEGORIJA_ID POZOR '+
                      'FROM PARTNER WHERE NVL(V_UPORABI,0)<>2 AND TIP_PARTNER='+IntToStr(Tip)+';ORDER BY PARTNER_ID;AND PARTNER_ID LIKE ''$%'' ORDER BY PARTNER_ID',
                'IDŠT=SELECT DAVCNAST IDŠT, PARTNER_ID Partner, SUBSTR(NAZIV,1,60) NAZIV, SUBSTR(NAS_ULICA,1,45) Naslov, POSTA_ID Pošta, SUBSTR(NAZIVPOSTA,1,45) Kraj, decode(VRSTA_ERACUNA,1,''UJP   '',null) UJP, OPOMBA, TEL, FAX, EMAIL, KON_OSEBA Kontakt, '+
                            'KATEGORIJA_ID POZOR '+
                      'FROM PARTNER WHERE NVL(V_UPORABI,0)<>2 AND TIP_PARTNER='+IntToStr(Tip)+';ORDER BY DAVCNAST;AND DAVCNAST LIKE ''$%'' ORDER BY DAVCNAST'],
                Rezultat);
  end
  else begin
    if ModelSAP_prm then
      OK := izbira('Partnerji','Partner;Naziv',Database_ime,
                 ['Naziv=SELECT PARTNER_ID Partner, SUBSTR(NAZIV,1,60) NAZIV, SUBSTR(NAS_ULICA,1,45) Naslov, POSTA_ID Pošta, SUBSTR(NAZIVPOSTA,1,45) Kraj, decode(VRSTA_ERACUNA,1,''UJP   '',null) UJP, KNJ_KUPEC SAP_Kupec, KNJ_DOBAVITELJ SAP_Dobavitelj, DAVCNAST IDŠT, '+
                               'OPOMBA, TEL, FAX, EMAIL, KON_OSEBA Kontakt, KATEGORIJA_ID POZOR '+
                        'FROM PARTNER WHERE NVL(V_UPORABI,0)<>2;ORDER BY NAZIV;AND NAZIV LIKE ''$%'' ORDER BY NAZIV',
                  'Tekst=SELECT PARTNER_ID Partner, SUBSTR(NAZIV,1,60) NAZIV, SUBSTR(NAS_ULICA,1,45) Naslov, POSTA_ID Pošta, SUBSTR(NAZIVPOSTA,1,45) Kraj, decode(VRSTA_ERACUNA,1,''UJP   '',null) UJP, KNJ_KUPEC SAP_Kupec, KNJ_DOBAVITELJ SAP_Dobavitelj, DAVCNAST IDŠT, '+
                              'OPOMBA, TEL, FAX, EMAIL, KON_OSEBA Kontakt, KATEGORIJA_ID POZOR '+
                        'FROM PARTNER WHERE NVL(V_UPORABI,0)<>2;ORDER BY NAZIV;AND NAZIV LIKE ''%$%'' ORDER BY NAZIV',
                  'Partner=SELECT PARTNER_ID Partner, SUBSTR(NAZIV,1,60) NAZIV, SUBSTR(NAS_ULICA,1,45) Naslov, POSTA_ID Pošta, SUBSTR(NAZIVPOSTA,1,45) Kraj, decode(VRSTA_ERACUNA,1,''UJP   '',null) UJP, KNJ_KUPEC SAP_Kupec, KNJ_DOBAVITELJ SAP_Dobavitelj, DAVCNAST IDŠT, '+
                                'OPOMBA, TEL, FAX, EMAIL, KON_OSEBA Kontakt, KATEGORIJA_ID POZOR '+
                          'FROM PARTNER WHERE NVL(V_UPORABI,0)<>2;ORDER BY PARTNER_ID;AND PARTNER_ID LIKE ''$%'' ORDER BY PARTNER_ID',
                  'Kupec=SELECT KNJ_KUPEC SAP_Kupec, PARTNER_ID Partner, SUBSTR(NAZIV,1,60) NAZIV, SUBSTR(NAS_ULICA,1,45) Naslov, POSTA_ID Pošta, SUBSTR(NAZIVPOSTA,1,45) Kraj, decode(VRSTA_ERACUNA,1,''UJP   '',null) UJP, KNJ_DOBAVITELJ SAP_Dobavitelj, DAVCNAST IDŠT, '+
                               'OPOMBA, TEL, FAX, EMAIL, KON_OSEBA Kontakt, KATEGORIJA_ID POZOR '+
                        'FROM PARTNER WHERE NVL(V_UPORABI,0)<>2;ORDER BY KNJ_KUPEC;AND KNJ_KUPEC LIKE ''$%'' ORDER BY KNJ_KUPEC',
                  'IDŠT=SELECT DAVCNAST IDŠT, PARTNER_ID Partner, SUBSTR(NAZIV,1,60) NAZIV, SUBSTR(NAS_ULICA,1,45) Naslov, POSTA_ID Pošta, SUBSTR(NAZIVPOSTA,1,45) Kraj, decode(VRSTA_ERACUNA,1,''UJP   '',null) UJP, KNJ_KUPEC SAP_Kupec, KNJ_DOBAVITELJ SAP_Dobavitelj, '+
                              'OPOMBA, TEL, FAX, EMAIL, KON_OSEBA Kontakt, KATEGORIJA_ID POZOR '+
                       'FROM PARTNER WHERE NVL(V_UPORABI,0)<>2;ORDER BY DAVCNAST;AND DAVCNAST LIKE ''$%'' ORDER BY DAVCNAST'],
                  Rezultat)
    else
      OK := izbira('Partnerji','Partner;Naziv',Database_ime,
                 ['Naziv=SELECT PARTNER_ID Partner, SUBSTR(NAZIV,1,60) NAZIV, SUBSTR(NAS_ULICA,1,45) Naslov, POSTA_ID Pošta, SUBSTR(NAZIVPOSTA,1,45) Kraj, decode(VRSTA_ERACUNA,1,''UJP   '',null) UJP, DAVCNAST IDŠT, OPOMBA, TEL, FAX, EMAIL, KON_OSEBA Kontakt, '+
                               'KATEGORIJA_ID POZOR '+
                        'FROM PARTNER WHERE NVL(V_UPORABI,0)<>2;ORDER BY NAZIV;AND NAZIV LIKE ''$%'' ORDER BY NAZIV',
                  'Tekst=SELECT PARTNER_ID Partner, SUBSTR(NAZIV,1,60) NAZIV, SUBSTR(NAS_ULICA,1,45) Naslov, POSTA_ID Pošta, SUBSTR(NAZIVPOSTA,1,45) Kraj, decode(VRSTA_ERACUNA,1,''UJP   '',null) UJP, DAVCNAST IDŠT, OPOMBA, TEL, FAX, EMAIL, KON_OSEBA Kontakt, '+
                               'KATEGORIJA_ID POZOR '+
                        'FROM PARTNER WHERE NVL(V_UPORABI,0)<>2;ORDER BY NAZIV;AND NAZIV LIKE ''%$%'' ORDER BY NAZIV',
                  'Partner=SELECT PARTNER_ID Partner, SUBSTR(NAZIV,1,60) NAZIV, SUBSTR(NAS_ULICA,1,45) Naslov, POSTA_ID Pošta, SUBSTR(NAZIVPOSTA,1,45) Kraj, decode(VRSTA_ERACUNA,1,''UJP   '',null) UJP, DAVCNAST IDŠT, OPOMBA, TEL, FAX, EMAIL, KON_OSEBA Kontakt, '+
                                 'KATEGORIJA_ID POZOR '+
                          'FROM PARTNER WHERE NVL(V_UPORABI,0)<>2;ORDER BY PARTNER_ID;AND PARTNER_ID LIKE ''$%'' ORDER BY PARTNER_ID',
                  'IDŠT=SELECT DAVCNAST IDŠT, PARTNER_ID Partner, SUBSTR(NAZIV,1,60) NAZIV, SUBSTR(NAS_ULICA,1,45) Naslov, POSTA_ID Pošta, SUBSTR(NAZIVPOSTA,1,45) Kraj, decode(VRSTA_ERACUNA,1,''UJP   '',null) UJP, OPOMBA, TEL, FAX, EMAIL, KON_OSEBA Kontakt, '+
                              'KATEGORIJA_ID POZOR '+
                       'FROM PARTNER WHERE NVL(V_UPORABI,0)<>2;ORDER BY DAVCNAST;AND DAVCNAST LIKE ''$%'' ORDER BY DAVCNAST'],
                  Rezultat);
  end;

  if OK then begin
    sifra:=Rezultat[0];
    naziv:=Rezultat[1];
    Result:=True;
  end else begin
    sifra:=0;
    naziv:='';
    Result:=False;
  end;
end;

Function ListaKredKartic(var sifra:integer;var naziv:string):boolean;
var Rezultat:Variant;
    Stavek : string;
begin
// Igor 26.04.2013 >>  ok
  Stavek := 'SELECT NAZIV Naziv, PARTNER_ID Partner, SUBSTR(OPOMBA,1,35) Opomba, SUBSTR(NAS_ULICA,1,45) Naslov, SUBSTR(NAZIVPOSTA,1,45) Kraj, PROVIZIJA Provizija FROM PARTNER WHERE NVL(V_UPORABI,0)<>2 AND TIP_PARTNER='+IntToStr(TipKreditor_prm)+'';

  if OmejitevKK_prm <> '' then
    Stavek := Stavek + ' AND PARTNER_ID in (' + OmejitevKK_prm + ') ';


  if izbira('Partnerji','Partner;Naziv',Database_ime,
           ['Naziv='+Stavek+';ORDER BY NAZIV;AND NAZIV LIKE ''$%'' ORDER BY NAZIV',
            'Tekst='+Stavek+';ORDER BY NAZIV;AND NAZIV LIKE ''%$%'' ORDER BY NAZIV',
          'Partner='+Stavek+';ORDER BY PARTNER_ID;AND PARTNER_ID LIKE ''$%'' ORDER BY PARTNER_ID'],
            Rezultat) then begin
// Igor 26.04.2013 <<
    sifra:=Rezultat[0];
    naziv:=Rezultat[1];
    Result:=True;
  end else begin
    sifra:=0;
    naziv:='';
    Result:=False;
  end;
end;

Function ListaSTR_MEST(var sifra:integer;var naziv:string):boolean;
var Rezultat:Variant;
    Stavek : string;
begin
  Stavek := 'SELECT STR_MESTO_ID Stevilka, NAZIV Naziv FROM STR_MESTO WHERE TIP_STR_MESTO=14';
  if KontrolaOce_prm then
    Stavek := Stavek + ' and OCE_STR_MESTO_ID = '+ IntToStr(RecpGlob.OceObrat);
  if KontrolaFirma_prm then
    Stavek := Stavek + ' and FIRMA = '+ IntToStr(RecpGlob.FirmaObrat);

  if izbira('Stroškovna mesta','Stevilka;Naziv',Database_ime,
           ['Stevilka='+Stavek+';ORDER BY STR_MESTO_ID; AND STR_MESTO_ID LIKE ''$%'' ORDER BY STR_MESTO_ID',
            'Naziv='+Stavek+';ORDER BY NAZIV; AND NAZIV LIKE ''$%'' ORDER BY NAZIV',
            'Tekst='+Stavek+';ORDER BY NAZIV; AND NAZIV LIKE ''%$%'' ORDER BY NAZIV'],
            Rezultat) then begin
    sifra:=Rezultat[0];
    naziv:=Rezultat[1];
    Result:=True;
  end else begin
    sifra:=0;
    naziv:='';
    Result:=False;
  end;
end;

Function ListaSTR_MEST_all(var sifra:integer;var naziv:string):boolean;
var Rezultat:Variant;
    Stavek : string;
begin
  Stavek := 'SELECT STR_MESTO_ID Stevilka, NAZIV Naziv FROM STR_MESTO WHERE NVL(V_UPORABI,0)<>2 AND TIP_STR_MESTO not in ('+TipStrM_prm+')';
  if KontrolaFirma_prm then
    Stavek := Stavek + ' and FIRMA = '+ IntToStr(RecpGlob.FirmaObrat);

  if izbira('Stroškovna mesta','Stevilka;Naziv',Database_ime,
           ['Naziv='+Stavek+';ORDER BY NAZIV; AND NAZIV LIKE ''$%'' ORDER BY NAZIV',
            'Stevilka='+Stavek+';ORDER BY STR_MESTO_ID; AND STR_MESTO_ID LIKE ''$%'' ORDER BY STR_MESTO_ID',
            'Tekst='+Stavek+';ORDER BY NAZIV; AND NAZIV LIKE ''%$%'' ORDER BY NAZIV'],
            Rezultat) then begin
    sifra:=Rezultat[0];
    naziv:=Rezultat[1];
    Result:=True;
  end else begin
    sifra:=0;
    naziv:='';
    Result:=False;
  end;
end;

Function ListaOsebja(Tip : string; var sifra:integer;var naziv:string):boolean;
var Rezultat:Variant;
begin
  if izbira('Osebje','Naziv;Sifra',Database_ime,
           ['Naziv=SELECT NAZIV Naziv, OSEBA_ID Sifra FROM OSEBJE WHERE NVL(V_UPORABI,0)<>2 AND FUNKCIJA in ('+Tip+');ORDER BY NAZIV;AND UPPER(NAZIV) LIKE ''%$%'' ORDER BY NAZIV',
            'Sifra=SELECT NAZIV Naziv, OSEBA_ID Sifra FROM OSEBJE WHERE NVL(V_UPORABI,0)<>2 AND FUNKCIJA in ('+Tip+');ORDER BY OSEBA_ID;AND OSEBA_ID LIKE ''$%'' ORDER BY OSEBA_ID'],
            Rezultat) then begin
    naziv:=Rezultat[0];
    sifra:=Rezultat[1];
    Result:=True;
  end else begin
    sifra:=0;
    naziv:='';
    Result:=False;
  end;
end;

Function ListaStatusGosta(var sifra, naziv:string):boolean;
var Rezultat:Variant;
begin
  if izbira('Status gosta','Status;Naziv',Database_ime,
           ['Naziv=SELECT STATUS_GOSTA_ID Status, NAZIV Naziv FROM STATUS_GOSTA;ORDER BY NAZIV;WHERE UPPER(NAZIV) LIKE ''$%'' ORDER BY NAZIV',
            'Tip=SELECT STATUS_GOSTA_ID Status, NAZIV Naziv FROM STATUS_GOSTA;ORDER BY STATUS_GOSTA_ID;WHERE STATUS_GOSTA_ID LIKE ''$%'' ORDER BY STATUS_GOSTA_ID'],
            Rezultat) then begin
    sifra:=Rezultat[0];
    naziv:=Rezultat[1];
    Result:=True;
  end else begin
    sifra:='';
    naziv:='';
    Result:=False;
  end;
end;

Function ListaTipovGosta(var sifra:integer;var naziv:string):boolean;
var Rezultat:Variant;
    Stavek : string;
begin
  Stavek := 'SELECT TIP_GOST_ID Tip, NAZIV Naziv FROM TIP_GOST WHERE NVL(NEAKTIVNO,0)<>1';

  if OmejitevTG_prm <> '' then
    Stavek := Stavek + ' AND TIP_GOST_ID in (' + OmejitevTG_prm + ') ';

  if izbira('Tipi gosta','Tip;Naziv',Database_ime,
           ['Naziv='+Stavek+';ORDER BY NAZIV;AND UPPER(NAZIV) LIKE ''$%'' ORDER BY NAZIV',
            'Tip='+Stavek+';ORDER BY TIP_GOST_ID;AND TIP_GOST_ID LIKE ''$%'' ORDER BY TIP_GOST_ID'],
            Rezultat) then begin
    sifra:=Rezultat[0];
    naziv:=Rezultat[1];
    Result:=True;
  end else begin
    sifra:=0;
    naziv:='';
    Result:=False;
  end;
end;

Function ListaTipovProgramov(TG_id : integer; var sifra:integer;var naziv:string):boolean;
var Rezultat:Variant;
    Stavek : string;
begin
  if (TG_id<>0) AND OmejiTG_TP_PK_prm then
    Stavek := 'SELECT TP.TIP_PROGRAM_ID Tip, TP.NAZIV Naziv '+
               ' FROM TIP_PROGRAM TP, TIP_GOST_TIP_PROGRAM TGTP '+
              ' WHERE NVL(TP.NEAKTIVNO,0)<>1 '+
                ' and TP.TIP_PROGRAM_ID = TGTP.TIP_PROGRAM_ID '+
                ' and TGTP.TIP_GOST_ID = '+IntToStr(TG_id)
  else
    Stavek := 'SELECT TP.TIP_PROGRAM_ID Tip, TP.NAZIV Naziv FROM TIP_PROGRAM TP WHERE NVL(TP.NEAKTIVNO,0)<>1';

  if OmejitevTP_prm <> '' then
    Stavek := Stavek + ' AND TP.TIP_PROGRAM_ID in (' + OmejitevTP_prm + ') ';


  if izbira('Tipi programov','Tip;Naziv',Database_ime,
           ['Naziv='+Stavek+';ORDER BY TP.NAZIV;AND UPPER(TP.NAZIV) LIKE ''$%'' ORDER BY TP.NAZIV',
            'Tip='+Stavek+';ORDER BY TP.TIP_PROGRAM_ID;AND TP.TIP_PROGRAM_ID LIKE ''$%'' ORDER BY TP.TIP_PROGRAM_ID'],

            Rezultat) then begin
    sifra:=Rezultat[0];
    naziv:=Rezultat[1];
    Result:=True;
  end else begin
    sifra:=0;
    naziv:='';
    Result:=False;
  end;
end;

Function ListaProdKanalov(TG_id : integer; var sifra:integer;var naziv:string):boolean;
var Rezultat:Variant;
    Stavek : string;
begin
  if (TG_id<>0) AND OmejiTG_TP_PK_prm then
    Stavek := 'SELECT PK.TIP_PK_ID Tip, PK.NAZIV Naziv '+
               ' FROM TIP_PRODKANAL PK, TIP_GOST_TIP_PRODKANAL TGPK '+
              ' WHERE NVL(PK.NEAKTIVNO,0)<>1 '+
                ' and PK.TIP_PK_ID = TGPK.TIP_PK_ID '+
                ' and TGPK.TIP_GOST_ID = '+IntToStr(TG_id)
  else
    Stavek := 'SELECT PK.TIP_PK_ID Tip, PK.NAZIV Naziv FROM TIP_PRODKANAL PK WHERE NVL(PK.NEAKTIVNO,0)<>1';

  if OmejitevPK_prm <> '' then
    Stavek := Stavek + ' AND PK.TIP_PK_ID in (' + OmejitevPK_prm + ') ';

  if izbira('Prodajni kanali','Tip;Naziv',Database_ime,
           ['Naziv='+Stavek+';ORDER BY PK.NAZIV;AND UPPER(PK.NAZIV) LIKE ''$%'' ORDER BY PK.NAZIV',
            'Tip='+Stavek+';ORDER BY PK.TIP_PK_ID;AND PK.TIP_PK_ID LIKE ''$%'' ORDER BY PK.TIP_PK_ID'],
            Rezultat) then begin
    sifra:=Rezultat[0];
    naziv:=Rezultat[1];
    Result:=True;
  end else begin
    sifra:=0;
    naziv:='';
    Result:=False;
  end;
end;

Function ListaVrstaReklame(var sifra:integer;var naziv:string):boolean;
var Rezultat:Variant;
begin
  if izbira('Vrsta reklame','Vrsta;Naziv',Database_ime,
           ['Naziv=SELECT VRSTA_ID Vrsta, NAZIV Naziv FROM VRSTA_REKLAME WHERE NVL(V_UPORABI,0)<>2;ORDER BY NAZIV;AND UPPER(NAZIV) LIKE ''$%'' ORDER BY NAZIV',
            'Tip=SELECT VRSTA_ID Vrsta, NAZIV Naziv FROM VRSTA_REKLAME WHERE NVL(V_UPORABI,0)<>2;ORDER BY VRSTA_ID;AND VRSTA_ID LIKE ''$%'' ORDER BY VRSTA_ID'],
            Rezultat) then begin
    sifra:=Rezultat[0];
    naziv:=Rezultat[1];
    Result:=True;
  end else begin
    sifra:=0;
    naziv:='';
    Result:=False;
  end;
end;

Function ListaStatisticniNalog(var sifra:integer;var naziv:string):boolean;
var Rezultat:Variant;
begin
  if izbira('Statistièni nalog','Vrsta;Naziv',Database_ime,
           ['Naziv=SELECT VRSTA_ID Vrsta, NAZIV Naziv FROM STAT_NALOG WHERE NVL(V_UPORABI,0)<>2;ORDER BY NAZIV;AND UPPER(NAZIV) LIKE ''$%'' ORDER BY NAZIV',
            'Tip=SELECT VRSTA_ID Vrsta, NAZIV Naziv FROM STAT_NALOG WHERE NVL(V_UPORABI,0)<>2;ORDER BY VRSTA_ID;AND VRSTA_ID LIKE ''$%'' ORDER BY VRSTA_ID'],
            Rezultat) then begin
    sifra:=Rezultat[0];
    naziv:=Rezultat[1];
    Result:=True;
  end else begin
    sifra:=0;
    naziv:='';
    Result:=False;
  end;
end;

Function ListaDelovniNalog(ID,Part : Integer; D1,D2 : TDateTime;
                           var Sifra,PartId:integer;var naziv:string):boolean;
var Rezultat:Variant;
    Stavek, PartPogoj : string;
begin
  Stavek := 'select DN_GL.DN_ID as Nalog, SUBSTR(DN_GL.NAZIV,1,40) as Naziv, DN_GL.PARTNER_ID, '+
                   'SUBSTR(PARTNER.NAZIV,1,40) as NAZIVPARTNER, DN_GL.DATUM, DN_GL.DATUM_DO, '+
                   'DN_GL.OPOMBA, DN_GL.STRM_ID, DN_GL.DN_AI '+
             ' from DN_GL, PARTNER '+
            ' where DN_GL.STATUS = 1 '+
              ' and DN_GL.PARTNER_ID = PARTNER.PARTNER_ID(+)';

  if ID=1 then
    Stavek := Stavek + ' and DN_GL.DATUM_DO >= '+FormatSQLDateTime(Date)+
                       ' and DN_GL.DATUM <= '+FormatSQLDateTime(Date)+' '
  else if ID=2 then
    Stavek := Stavek + ' and DN_GL.DATUM_DO >= '+FormatSQLDateTime(D1)+
                       ' and DN_GL.DATUM <= '+FormatSQLDateTime(D2)+' ';


  if Part <> 0 then
    PartPogoj := ' and DN_GL.PARTNER_ID = '+ IntToStr(Part)
  else
    PartPogoj := '';


  if izbira('Delovni nalog','DN_AI;Nalog;Naziv;PARTNER_ID',Database_ime,
           ['Naziv='+Stavek+PartPogoj+';ORDER BY DN_GL.NAZIV;AND UPPER(DN_GL.NAZIV) LIKE ''$%'' ORDER BY DN_GL.NAZIV',
            'Nalog='+Stavek+PartPogoj+';ORDER BY DN_GL.DN_ID;AND DN_GL.DN_ID LIKE ''$%'' ORDER BY DN_GL.DN_ID',
            'Naziv - vsi='+Stavek+';ORDER BY DN_GL.NAZIV;AND UPPER(DN_GL.NAZIV) LIKE ''$%'' ORDER BY DN_GL.NAZIV',
            'Nalog - vsi='+Stavek+';ORDER BY DN_GL.DN_ID;AND DN_GL.DN_ID LIKE ''$%'' ORDER BY DN_GL.DN_ID'],
            Rezultat) then begin
    sifra:=Rezultat[0];
    naziv:= Trim(Rezultat[1]) + ' - ' + Rezultat[2];
    PartId:=Rezultat[3];
    Result:=True;
  end else begin
    sifra:=0;
    naziv:='';
    PartId:=0;
    Result:=False;
  end;
end;

Function ListaKuponov(Obrat,Part : Integer;
                      var A_ID,PartId,Check:integer; var Vred : double):boolean;
var Rezultat:Variant;
    Stavek, PartPogoj : string;
begin
  Stavek := 'SELECT K.AKCIJA_ID ID, '+
                   'K.NAZIV Akcija, '+
                   'K.PARTNER_ID Partner, '+
                   'P.NAZIV Naziv_partnerja, '+
                   'K.VREDNOST, '+
//                   'K.DATUMPOD Prodaja_od, '+
//                   'K.DATUMPDO Prodaja_do, '+
//                   'K.DATUMKOD Velja_od, '+
//                   'K.DATUMKDO Velja_do, '+
                   'K.KUPON_CHECK '+
             ' FROM KUPON_AKCIJE K left outer join KUPON_AKCIJE_STRM K_SM on K.AKCIJA_ID = K_SM.AKCIJA_ID and '+
                                                                         ' K_SM.STR_MESTO_ID='+IntToStr(Obrat)+
                                 ' left outer join PARTNER P on K.PARTNER_ID = P.PARTNER_ID '+
            ' WHERE K.DATUMKOD <= SYSDATE AND K.DATUMKDO >= SYSDATE '+
               ' and (K.FILTER_STRM=0 or K_SM.STR_MESTO_ID is not null)';

{  if ID=1 then
    Stavek := Stavek + ' and DN_GL.DATUM_DO >= '+FormatSQLDateTime(Date)+
                       ' and DN_GL.DATUM <= '+FormatSQLDateTime(Date)+' '
  else if ID=2 then
    Stavek := Stavek + ' and DN_GL.DATUM_DO >= '+FormatSQLDateTime(D1)+
                       ' and DN_GL.DATUM <= '+FormatSQLDateTime(D2)+' ';
 }

  if Part <> 0 then
    Stavek := Stavek + ' and K.PARTNER_ID = '+ IntToStr(Part);


  if izbira('Akcija','ID;PARTNER;KUPON_CHECK;VREDNOST',Database_ime,
           ['Akcija='+Stavek+';ORDER BY K.NAZIV;AND UPPER(K.NAZIV) LIKE ''$%'' ORDER BY K.NAZIV'],
            Rezultat) then begin
    A_ID:=Rezultat[0];
    PartId:=Rezultat[1];
    Check:=Rezultat[2];
    Vred:=Rezultat[3];
    Result:=True;
  end else begin
    A_ID:=0;
    PartId:=0;
    Check:=0;
    Vred:=0;
    Result:=False;
  end;
end;

Function ListaNapakSob(var sifra:integer;var naziv:string):boolean;
var Rezultat:Variant;
begin
  if izbira('Šifrant nakap','Sifra;Naziv',Database_ime,
           ['Naziv=SELECT NAPAKA_ID Sifra, NAZIV Naziv FROM TIP_NAPAKE;ORDER BY NAZIV;WHERE UPPER(NAZIV) LIKE ''$%'' ORDER BY NAZIV',
            'Sifra=SELECT NAPAKA_ID Sifra, NAZIV Naziv FROM TIP_NAPAKE;ORDER BY NAPAKA_ID;WHERE NAPAKA_ID LIKE ''$%'' ORDER BY NAPAKA_ID'],
            Rezultat) then begin
    sifra:=Rezultat[0];
    naziv:=Rezultat[1];
    Result:=True;
  end else begin
    sifra:=0;
    naziv:='';
    Result:=False;
  end;
end;


Function ListaJezikovnihSkupin(var sifra:integer;var naziv:string):boolean;
var Rezultat:Variant;
begin
  if izbira('Jezikovne skupine','Skupina;Naziv',Database_ime,
           ['Naziv=SELECT JEZIKOVNA_SKUPINA Skupina, NAZIV Naziv FROM JEZIKOVNA_SKUPINA;ORDER BY NAZIV;WHERE NAZIV LIKE ''$%'' ORDER BY NAZIV',
            'Skupina=SELECT JEZIKOVNA_SKUPINA Skupina, NAZIV Naziv FROM JEZIKOVNA_SKUPINA;ORDER BY JEZIKOVNA_SKUPINA;WHERE JEZIKOVNA_SKUPINA LIKE ''$%'' ORDER BY JEZIKOVNA_SKUPINA'],
            Rezultat) then begin
    sifra:=Rezultat[0];
    naziv:=Rezultat[1];
    Result:=True;
  end else begin
    sifra:=0;
    naziv:='';
    Result:=False;
  end;
end;

Function ListaValut(var sifra:integer;var naziv,oznaka:string):boolean;
var Rezultat:Variant;
begin
  if izbira('Valute','Valuta;Naziv;Oznaka',Database_ime,
           ['Oznaka=SELECT VALUTA_ID Valuta, NAZIV Naziv, OZNAKA Oznaka FROM VALUTA;ORDER BY OZNAKA;WHERE OZNAKA LIKE ''$%'' ORDER BY OZNAKA',
            'Naziv=SELECT VALUTA_ID Valuta, NAZIV Naziv, OZNAKA Oznaka FROM VALUTA;ORDER BY NAZIV;WHERE NAZIV LIKE ''$%'' ORDER BY NAZIV',
            'Valuta=SELECT VALUTA_ID Valuta, NAZIV Naziv, OZNAKA Oznaka FROM VALUTA;ORDER BY VALUTA_ID;WHERE VALUTA_ID LIKE ''$%'' ORDER BY VALUTA_ID'],
            Rezultat) then begin
    sifra:=Rezultat[0];
    naziv:=Rezultat[1];
    oznaka:=Rezultat[2];
    Result:=True;
  end else begin
    sifra:=0;
    naziv:='';
    oznaka:='';
    Result:=False;
  end;
end;

Function ListaTipovSob(obrat,vrsta:integer;var sifra:integer;var naziv:string):boolean;
var Rezultat:Variant;
    OK : boolean;
begin
  if (TipiInvert_prm = 1) AND (vrsta=0) then   { izbira tipa prostora iz invertov }
    OK :=  izbira('Tipi prostorov','Tip;Naziv',Database_ime,
                 ['Naziv=SELECT TIP_PROSTOR.TIP_PROSTOR_ID Tip,TIP_PROSTOR.NAZIV Naziv '+
                        'FROM INVERTI,TIP_PROSTOR '+
                        'WHERE INVERTI.TIP_PROSTOR_ID=TIP_PROSTOR.TIP_PROSTOR_ID '+
                         ' AND TIP_PROSTOR.VRSTA_PROSTORA=0 '+
                         ' AND INVERTI.OBRAT_ID='+IntToStr(Obrat)+
                         ' AND INVERTI.PROSTOR_ID=0 '+
                         ' AND INVERTI.DATUM = '+FormatSQLDate(date)+';ORDER BY TIP_PROSTOR.NAZIV;AND TIP_PROSTOR.NAZIV LIKE ''$%'' ORDER BY TIP_PROSTOR.NAZIV',
                  'Tip=SELECT TIP_PROSTOR.TIP_PROSTOR_ID Tip,TIP_PROSTOR.NAZIV Naziv '+
                        'FROM INVERTI,TIP_PROSTOR '+
                        'WHERE INVERTI.TIP_PROSTOR_ID=TIP_PROSTOR.TIP_PROSTOR_ID '+
                         ' AND TIP_PROSTOR.VRSTA_PROSTORA=0 '+
                         ' AND INVERTI.OBRAT_ID='+IntToStr(Obrat)+
                         ' AND INVERTI.PROSTOR_ID=0 '+
                         ' AND INVERTI.DATUM = '+FormatSQLDate(date)+';ORDER BY TIP_PROSTOR.TIP_PROSTOR_ID;AND TIP_PROSTOR.TIP_PROSTOR_ID LIKE ''$%'' ORDER BY TIP_PROSTOR.TIP_PROSTOR_ID'],
                  Rezultat)
  else
    OK :=  izbira('Tipi prostorov','Tip;Naziv',Database_ime,
                 ['Naziv=SELECT TIP_PROSTOR_ID Tip, NAZIV Naziv FROM TIP_PROSTOR WHERE VRSTA_PROSTORA='+inttostr(vrsta)+';ORDER BY NAZIV;AND NAZIV LIKE ''$%'' ORDER BY NAZIV',
                  'Tip=SELECT TIP_PROSTOR_ID Tip, NAZIV Naziv FROM TIP_PROSTOR WHERE VRSTA_PROSTORA='+inttostr(vrsta)+';ORDER BY TIP_PROSTOR_ID;AND TIP_PROSTOR_ID LIKE ''$%'' ORDER BY TIP_PROSTOR_ID'],
                  Rezultat);

  if OK then begin
    sifra:=Rezultat[0];
    naziv:=Rezultat[1];
    Result:=True;
  end else begin
    sifra:=0;
    naziv:='';
    Result:=False;
  end;
end;

Function ListaPopustov(Obrat:integer;Vrsta:string;var sifra:integer;var naziv:string;var odstotek:double):boolean;
var Rezultat:Variant;
    Stavek : string;
begin
  if PopustObrat_prm AND (Obrat<>0) then
    Stavek := 'SELECT P.POPUST_ID Popust, P.NAZIV Naziv, decode(nvl(PO.ODSTOTEK,0),0,P.ODSTOTEK,PO.ODSTOTEK) Odstotek '+
              ' FROM POPUST P,POPUST_OBRAT PO '+
              ' WHERE NVL(P.NEAKTIVNO,0)<>1 AND P.VRSTA='+#39+Vrsta+#39+' AND P.POPUST_ID=PO.POPUST_ID AND PO.OBRAT_ID='+IntToStr(Obrat)
  else
    Stavek := 'SELECT P.POPUST_ID Popust, P.NAZIV Naziv, P.ODSTOTEK Odstotek FROM POPUST P WHERE NVL(P.NEAKTIVNO,0)<>1 AND P.VRSTA='+#39+Vrsta+#39;


  if izbira('Popusti','Popust;Naziv;Odstotek',Database_ime,
           ['Naziv='+Stavek+';ORDER BY P.NAZIV;AND UPPER(P.NAZIV) LIKE ''$%'' ORDER BY P.NAZIV',
            'Popust='+Stavek+';ORDER BY P.POPUST_ID;AND P.POPUST_ID LIKE ''$%'' ORDER BY P.POPUST_ID',
            'Odstotek='+Stavek+';ORDER BY P.ODSTOTEK;AND P.ODSTOTEK LIKE ''$%'' ORDER BY P.ODSTOTEK'],
            Rezultat) then begin
    sifra:=Rezultat[0];
    naziv:=Rezultat[1];
    odstotek:=Rezultat[2];
    Result:=True;
  end else begin
    sifra:=0;
    naziv:='';
    odstotek:=0;
    Result:=False;
  end;
end;

Function ListaPopustov_Pog(Pog,Obrat:integer;Vrsta:string;var sifra:integer;var naziv:string;var odstotek,znesek:double):boolean;
var Rezultat:Variant;
    Stavek : string;
begin
  if PopustObrat_prm AND (Obrat<>0) then
    Stavek := 'SELECT P.POPUST_ID Popust, P.NAZIV Naziv, coalesce(PG.ODSTOTEK, PO.ODSTOTEK, P.ODSTOTEK) Odstotek, PG.ZNESEK '+
               ' FROM POPUST P,POPUST_OBRAT PO, POGODBA_POPUSTI PG '+
              ' WHERE coalesce(P.NEAKTIVNO,''0'')<>''1'' AND P.VRSTA='+#39+Vrsta+#39+' AND P.POPUST_ID=PO.POPUST_ID AND PO.OBRAT_ID='+IntToStr(Obrat) +
                ' AND PG.POPUST_ID=P.POPUST_ID '+
                ' AND PG.POG_REZ_ID='+IntToStr(Pog)
  else
    Stavek := 'SELECT P.POPUST_ID Popust, P.NAZIV Naziv, coalesce(PG.ODSTOTEK, P.ODSTOTEK) Odstotek, PG.ZNESEK '+
               ' FROM POPUST P, POGODBA_POPUSTI PG '+
              ' WHERE coalesce(P.NEAKTIVNO,''0'')<>''1'' AND P.VRSTA='+#39+Vrsta+#39 +
                ' AND PG.POPUST_ID=P.POPUST_ID '+
                ' AND PG.POG_REZ_ID='+IntToStr(Pog);

  dmsql.query(Stavek,'dbRecepc');

  if not dmSQL.Prazno then begin

    if izbira('Popusti','Popust;Naziv;Odstotek;Znesek',Database_ime,
             ['Naziv='+Stavek+';ORDER BY P.NAZIV;AND UPPER(P.NAZIV) LIKE ''$%'' ORDER BY P.NAZIV',
              'Popust='+Stavek+';ORDER BY P.POPUST_ID;AND P.POPUST_ID LIKE ''$%'' ORDER BY P.POPUST_ID',
              'Odstotek='+Stavek+';ORDER BY P.ODSTOTEK;AND P.ODSTOTEK LIKE ''$%'' ORDER BY P.ODSTOTEK'],
              Rezultat) then begin
      sifra:=Rezultat[0];
      naziv:=Rezultat[1];
      odstotek:=Rezultat[2];
      znesek:=Rezultat[3];
      Result:=True;
    end else begin
      sifra:=0;
      naziv:='';
      odstotek:=0;
      znesek:=0;
      Result:=False;
    end;

  end
  else begin

    if PopustObrat_prm AND (Obrat<>0) then
      Stavek := 'SELECT P.POPUST_ID Popust, P.NAZIV Naziv, decode(nvl(PO.ODSTOTEK,0),0,P.ODSTOTEK,PO.ODSTOTEK) Odstotek '+
                ' FROM POPUST P,POPUST_OBRAT PO '+
                ' WHERE NVL(P.NEAKTIVNO,0)<>1 AND P.VRSTA='+#39+Vrsta+#39+' AND P.POPUST_ID=PO.POPUST_ID AND PO.OBRAT_ID='+IntToStr(Obrat)
    else
      Stavek := 'SELECT P.POPUST_ID Popust, P.NAZIV Naziv, P.ODSTOTEK Odstotek FROM POPUST P WHERE NVL(P.NEAKTIVNO,0)<>1 AND P.VRSTA='+#39+Vrsta+#39;


    if izbira('Popusti','Popust;Naziv;Odstotek',Database_ime,
             ['Naziv='+Stavek+';ORDER BY P.NAZIV;AND UPPER(P.NAZIV) LIKE ''$%'' ORDER BY P.NAZIV',
              'Popust='+Stavek+';ORDER BY P.POPUST_ID;AND P.POPUST_ID LIKE ''$%'' ORDER BY P.POPUST_ID',
              'Odstotek='+Stavek+';ORDER BY P.ODSTOTEK;AND P.ODSTOTEK LIKE ''$%'' ORDER BY P.ODSTOTEK'],
              Rezultat) then begin
      sifra:=Rezultat[0];
      naziv:=Rezultat[1];
      odstotek:=Rezultat[2];
      znesek:=0;
      Result:=True;
    end else begin
      sifra:=0;
      naziv:='';
      odstotek:=0;
      znesek:=0;
      Result:=False;
    end;
  end;
end;

Function ListaPopustov_VS(Obrat,Vrsta:integer;var sifra:integer;var naziv:string;var odstotek:double):boolean;
var Rezultat:Variant;
    Stavek : string;
begin
  if PopustObrat_prm AND (Obrat<>0) then
    Stavek := 'SELECT P.POPUST_ID Popust, P.NAZIV Naziv, decode(nvl(PO.ODSTOTEK,0),0,P.ODSTOTEK,PO.ODSTOTEK) Odstotek '+
              ' FROM POPUST P,POPUST_OBRAT PO '+
              ' WHERE NVL(P.NEAKTIVNO,0)<>1 AND P.STATUS='+IntToStr(Vrsta)+' AND P.POPUST_ID=PO.POPUST_ID AND PO.OBRAT_ID='+IntToStr(Obrat)
  else
    Stavek := 'SELECT P.POPUST_ID Popust, P.NAZIV Naziv, P.ODSTOTEK Odstotek FROM POPUST P WHERE NVL(P.NEAKTIVNO,0)<>1 AND P.STATUS='+IntToStr(Vrsta);

  if izbira('Popusti','Popust;Naziv;Odstotek',Database_ime,
           ['Naziv='+Stavek+';ORDER BY P.NAZIV;AND UPPER(P.NAZIV) LIKE ''$%'' ORDER BY P.NAZIV',
            'Popust='+Stavek+';ORDER BY P.POPUST_ID;AND P.POPUST_ID LIKE ''$%'' ORDER BY P.POPUST_ID',
            'Odstotek='+Stavek+';ORDER BY P.ODSTOTEK;AND P.ODSTOTEK LIKE ''$%'' ORDER BY P.OZNAKA'],
            Rezultat) then begin
    sifra:=Rezultat[0];
    naziv:=Rezultat[1];
    odstotek:=Rezultat[2];
    Result:=True;
  end else begin
    sifra:=0;
    naziv:='';
    odstotek:=0;
    Result:=False;
  end;
end;

Function ListaVsehPopustov(Obrat:integer;var sifra:integer;var naziv:string;var odstotek:double):boolean;
var Rezultat:Variant;
    Stavek : string;
begin
  if PopustObrat_prm AND (Obrat<>0) then
    Stavek := 'SELECT P.POPUST_ID Popust, P.NAZIV Naziv, decode(nvl(PO.ODSTOTEK,0),0,P.ODSTOTEK,PO.ODSTOTEK) Odstotek '+
              ' FROM POPUST P,POPUST_OBRAT PO '+
              ' WHERE NVL(P.NEAKTIVNO,0)<>1 AND P.POPUST_ID=PO.POPUST_ID AND PO.OBRAT_ID='+IntToStr(Obrat)
  else
    Stavek := 'SELECT P.POPUST_ID Popust, P.NAZIV Naziv, P.ODSTOTEK Odstotek FROM POPUST P WHERE NVL(P.NEAKTIVNO,0)<>1';

  if izbira('Popusti','Popust;Naziv;Odstotek',Database_ime,
           ['Naziv='+Stavek+';ORDER BY P.NAZIV;AND UPPER(P.NAZIV) LIKE ''$%'' ORDER BY P.NAZIV',
            'Popust='+Stavek+';ORDER BY P.POPUST_ID;AND P.POPUST_ID LIKE ''$%'' ORDER BY P.POPUST_ID',
            'Odstotek='+Stavek+';ORDER BY P.ODSTOTEK;AND P.ODSTOTEK LIKE ''$%'' ORDER BY P.ODSTOTEK'],
            Rezultat) then begin
    sifra:=Rezultat[0];
    naziv:=Rezultat[1];
    odstotek:=Rezultat[2];
    Result:=True;
  end else begin
    sifra:=0;
    naziv:='';
    odstotek:=0;
    Result:=False;
  end;
end;

Function ListaVsehGostov(var st_gosta:double;var naziv,naslov,kraj,rojen,opomba:string;var drzava:integer;var spol:string):Boolean;
var Rezultat:Variant;
    OK : boolean;
begin
  if OmejitevIskanja_prm <> 0 then begin
    OmejiIzbor := true;
    OmejiIzborNaX := OmejitevIskanja_prm;
  end;

  if SAVA_Tocka_prm then
    OK := izbira('Gostje','Gost;Naziv;Naslov;Kraj;Rojen;Opomba;Drzava;Spol',Database_ime,
           ['Naziv        =SELECT /*+ cursor_sharing_exact */ '+
                          'SUBSTR(GOST.NAZIV,1,46) Naziv, SUBSTR(decode(GOST.CRM,1,CRMRAZRED.OPIS,null),1,10) PZ, SUBSTR(decode(GOST.STALNOST,1,null,decode(STATUS_GOSTA.NAZIV,''Otrok'',null,STATUS_GOSTA.NAZIV)),1,8) as Status, '+
                          'NAS_ULICA Naslov, SUBSTR((NAS_POSTA || '' '' || NAS_KRAJ),1,30) Kraj, '+
                          'SUBSTR((TO_CHAR(DAT_ROJSTVA,''DD.MM.YYYY'') || '' '' || KRAJ_ROJSTVA),1,34) Rojen, OPOMBA Opomba, PRIPADNOST Pripadnost, DRZAVA_ID Drzava, SPOL Spol,GOST_ID Gost  '+
                          'FROM GOST,STATUS_GOSTA,CRMRAZRED where GOST.STALNOST=STATUS_GOSTA.STATUS_GOSTA_ID and GOST.NIVO_CLANSTVA=CRMRAZRED.CRM_RAZRED_ID(+);ORDER BY GOST.NAZIV;AND GOST.NAZIV LIKE ''$%'' ORDER BY GOST.NAZIV',
            'Gost         =SELECT /*+ cursor_sharing_exact */ '+
                          'GOST_ID Gost, SUBSTR(GOST.NAZIV,1,46) Naziv, SUBSTR(decode(GOST.CRM,1,CRMRAZRED.OPIS,null),1,10) PZ, SUBSTR(decode(GOST.STALNOST,1,null,decode(STATUS_GOSTA.NAZIV,''Otrok'',null,STATUS_GOSTA.NAZIV)),1,8) as Status, '+
                          'NAS_ULICA Naslov, SUBSTR((NAS_POSTA || '' '' || NAS_KRAJ),1,30) Kraj, '+
                          'SUBSTR((TO_CHAR(DAT_ROJSTVA,''DD.MM.YYYY'') || '' '' || KRAJ_ROJSTVA),1,34) Rojen, OPOMBA Opomba, PRIPADNOST Pripadnost, DRZAVA_ID Drzava, SPOL Spol '+
                          'FROM GOST,STATUS_GOSTA,CRMRAZRED where GOST.STALNOST=STATUS_GOSTA.STATUS_GOSTA_ID and GOST.NIVO_CLANSTVA=CRMRAZRED.CRM_RAZRED_ID(+);ORDER BY GOST_ID;AND GOST_ID LIKE ''$%'' ORDER BY GOST_ID',
            'Tekst        =SELECT /*+ cursor_sharing_exact */ '+
                          'SUBSTR(GOST.NAZIV,1,46) Naziv, SUBSTR(decode(GOST.CRM,1,CRMRAZRED.OPIS,null),1,10) PZ, SUBSTR(decode(GOST.STALNOST,1,null,decode(STATUS_GOSTA.NAZIV,''Otrok'',null,STATUS_GOSTA.NAZIV)),1,8) as Status, '+
                          'NAS_ULICA Naslov, SUBSTR((NAS_POSTA || '' '' || NAS_KRAJ),1,30) Kraj, '+
                          'SUBSTR((TO_CHAR(DAT_ROJSTVA,''DD.MM.YYYY'') || '' '' || KRAJ_ROJSTVA),1,34) Rojen, OPOMBA Opomba, PRIPADNOST Pripadnost, DRZAVA_ID Drzava, SPOL Spol,GOST_ID Gost  '+
                          'FROM GOST,STATUS_GOSTA,CRMRAZRED where GOST.STALNOST=STATUS_GOSTA.STATUS_GOSTA_ID and GOST.NIVO_CLANSTVA=CRMRAZRED.CRM_RAZRED_ID(+);ORDER BY GOST.NAZIV;AND GOST.NAZIV LIKE ''%$%'' ORDER BY GOST.NAZIV',
            'Pripadnost   =SELECT /*+ cursor_sharing_exact */ '+
                          'SUBSTR(GOST.NAZIV,1,46) Naziv, SUBSTR(decode(GOST.CRM,1,CRMRAZRED.OPIS,null),1,10) PZ, SUBSTR(decode(GOST.STALNOST,1,null,decode(STATUS_GOSTA.NAZIV,''Otrok'',null,STATUS_GOSTA.NAZIV)),1,8) as Status, PRIPADNOST Pripadnost, '+
                          'NAS_ULICA Naslov, SUBSTR((NAS_POSTA || '' '' || NAS_KRAJ),1,30) Kraj, '+
                          'SUBSTR((TO_CHAR(DAT_ROJSTVA,''DD.MM.YYYY'') || '' '' || KRAJ_ROJSTVA),1,34) Rojen, OPOMBA Opomba, DRZAVA_ID Drzava, SPOL Spol, GOST_ID Gost  '+
                          'FROM GOST,STATUS_GOSTA,CRMRAZRED where GOST.STALNOST=STATUS_GOSTA.STATUS_GOSTA_ID and GOST.NIVO_CLANSTVA=CRMRAZRED.CRM_RAZRED_ID(+);ORDER BY PRIPADNOST,GOST.NAZIV;AND PRIPADNOST LIKE ''$%'' ORDER BY PRIPADNOST,GOST.NAZIV'],
            Rezultat)
  else
    OK := izbira('Gostje','Gost;Naziv;Naslov;Kraj;Rojen;Opomba;Drzava;Spol',Database_ime,
           ['Naziv        =SELECT GOST.NAZIV Naziv, SUBSTR(decode(GOST.STALNOST,1,null,decode(STATUS_GOSTA.NAZIV,''Otrok'',null,STATUS_GOSTA.NAZIV)),1,8) as Status, NAS_ULICA Naslov, SUBSTR((NAS_POSTA || '' '' || NAS_KRAJ),1,30) Kraj, '+
                          'SUBSTR((TO_CHAR(DAT_ROJSTVA,''DD.MM.YYYY'') || '' '' || KRAJ_ROJSTVA),1,34) Rojen, OPOMBA Opomba, PRIPADNOST Pripadnost, DRZAVA_ID Drzava, SPOL Spol,GOST_ID Gost  '+
                          'FROM GOST,STATUS_GOSTA where GOST.STALNOST=STATUS_GOSTA.STATUS_GOSTA_ID;ORDER BY GOST.NAZIV;AND GOST.NAZIV LIKE ''$%'' ORDER BY GOST.NAZIV',
            'Tekst        =SELECT GOST.NAZIV Naziv, SUBSTR(decode(GOST.STALNOST,1,null,decode(STATUS_GOSTA.NAZIV,''Otrok'',null,STATUS_GOSTA.NAZIV)),1,8) as Status, NAS_ULICA Naslov, SUBSTR((NAS_POSTA || '' '' || NAS_KRAJ),1,30) Kraj, '+
                          'SUBSTR((TO_CHAR(DAT_ROJSTVA,''DD.MM.YYYY'') || '' '' || KRAJ_ROJSTVA),1,34) Rojen, OPOMBA Opomba, PRIPADNOST Pripadnost, DRZAVA_ID Drzava, SPOL Spol,GOST_ID Gost  '+
                          'FROM GOST,STATUS_GOSTA where GOST.STALNOST=STATUS_GOSTA.STATUS_GOSTA_ID;ORDER BY GOST.NAZIV;AND GOST.NAZIV LIKE ''%$%'' ORDER BY GOST.NAZIV',
            'Pripadnost   =SELECT GOST.NAZIV Naziv, SUBSTR(decode(GOST.STALNOST,1,null,decode(STATUS_GOSTA.NAZIV,''Otrok'',null,STATUS_GOSTA.NAZIV)),1,8) as Status, PRIPADNOST Pripadnost, NAS_ULICA Naslov, SUBSTR((NAS_POSTA || '' '' || NAS_KRAJ),1,30) Kraj, '+
                          'SUBSTR((TO_CHAR(DAT_ROJSTVA,''DD.MM.YYYY'') || '' '' || KRAJ_ROJSTVA),1,34) Rojen, OPOMBA Opomba, DRZAVA_ID Drzava, SPOL Spol, GOST_ID Gost  '+
                          'FROM GOST,STATUS_GOSTA where GOST.STALNOST=STATUS_GOSTA.STATUS_GOSTA_ID;ORDER BY PRIPADNOST,GOST.NAZIV;AND PRIPADNOST LIKE ''$%'' ORDER BY PRIPADNOST,GOST.NAZIV',
            'Gost         =SELECT GOST_ID Gost, GOST.NAZIV Naziv, SUBSTR(decode(GOST.STALNOST,1,null,decode(STATUS_GOSTA.NAZIV,''Otrok'',null,STATUS_GOSTA.NAZIV)),1,8) as Status, NAS_ULICA Naslov, SUBSTR((NAS_POSTA || '' '' || NAS_KRAJ),1,30) Kraj, '+
                          'SUBSTR((TO_CHAR(DAT_ROJSTVA,''DD.MM.YYYY'') || '' '' || KRAJ_ROJSTVA),1,34) Rojen, OPOMBA Opomba, PRIPADNOST Pripadnost, DRZAVA_ID Drzava, SPOL Spol '+
                          'FROM GOST,STATUS_GOSTA where GOST.STALNOST=STATUS_GOSTA.STATUS_GOSTA_ID;ORDER BY GOST_ID;AND GOST_ID LIKE ''$%'' ORDER BY GOST_ID'],
            Rezultat);

  if OK then begin
     st_gosta:=Rezultat[0];
     naziv   :=Rezultat[1];
     naslov  :=Rezultat[2];
     kraj    :=Rezultat[3];
     rojen   :=Rezultat[4];
     Opomba  :=Rezultat[5];
     Drzava  :=Rezultat[6];
     spol    :=Rezultat[7];
     result  :=True;
  end else begin
     st_gosta:=0;
     naziv   :='';
     naslov  :='';
     kraj    :='';
     rojen   :='';
     Opomba  :='';
     Drzava  :=0;
     spol    :='';
     result  :=False;
  end;

  OmejiIzbor := false;
end;

Function ListaCRM_Gostov(var st_gosta:double;var naziv,naslov,kraj,rojen,opomba:string;var drzava:integer;var spol:string):Boolean;
var Rezultat:Variant;
    OK : boolean;
begin
  if OmejitevIskanja_prm <> 0 then begin
    OmejiIzbor := true;
    OmejiIzborNaX := OmejitevIskanja_prm;
  end;

  if SAVA_Tocka_prm then
    OK := izbira('Gostje','Gost;Naziv;Naslov;Kraj;Rojen;Opomba;Drzava;Spol',Database_ime,
           ['Naziv        =SELECT /*+ cursor_sharing_exact */ '+
                          'SUBSTR(GOST.NAZIV,1,46) Naziv, SUBSTR(decode(GOST.CRM,1,CRMRAZRED.OPIS,null),1,10) PZ, SUBSTR(decode(GOST.STALNOST,1,null,decode(STATUS_GOSTA.NAZIV,''Otrok'',null,STATUS_GOSTA.NAZIV)),1,8) as Status, '+
                          'NAS_ULICA Naslov, SUBSTR((NAS_POSTA || '' '' || NAS_KRAJ),1,30) Kraj, '+
                          'SUBSTR((TO_CHAR(DAT_ROJSTVA,''DD.MM.YYYY'') || '' '' || KRAJ_ROJSTVA),1,34) Rojen, OPOMBA Opomba, PRIPADNOST Pripadnost, DRZAVA_ID Drzava, SPOL Spol,GOST_ID Gost  '+
                          'FROM GOST,STATUS_GOSTA,CRMRAZRED where GOST.CRM=1 AND GOST.STALNOST=STATUS_GOSTA.STATUS_GOSTA_ID and GOST.NIVO_CLANSTVA=CRMRAZRED.CRM_RAZRED_ID(+);ORDER BY GOST.NAZIV;AND GOST.NAZIV LIKE ''$%'' ORDER BY GOST.NAZIV',
            'Gost         =SELECT /*+ cursor_sharing_exact */ '+
                          'GOST_ID Gost, SUBSTR(GOST.NAZIV,1,46) Naziv, SUBSTR(decode(GOST.CRM,1,CRMRAZRED.OPIS,null),1,10) PZ, SUBSTR(decode(GOST.STALNOST,1,null,decode(STATUS_GOSTA.NAZIV,''Otrok'',null,STATUS_GOSTA.NAZIV)),1,8) as Status, '+
                          'NAS_ULICA Naslov, SUBSTR((NAS_POSTA || '' '' || NAS_KRAJ),1,30) Kraj, '+
                          'SUBSTR((TO_CHAR(DAT_ROJSTVA,''DD.MM.YYYY'') || '' '' || KRAJ_ROJSTVA),1,34) Rojen, OPOMBA Opomba, PRIPADNOST Pripadnost, DRZAVA_ID Drzava, SPOL Spol '+
                          'FROM GOST,STATUS_GOSTA,CRMRAZRED where GOST.CRM=1 AND GOST.STALNOST=STATUS_GOSTA.STATUS_GOSTA_ID and GOST.NIVO_CLANSTVA=CRMRAZRED.CRM_RAZRED_ID(+);ORDER BY GOST_ID;AND GOST_ID LIKE ''$%'' ORDER BY GOST_ID',
            'Tekst        =SELECT /*+ cursor_sharing_exact */ '+
                          'SUBSTR(GOST.NAZIV,1,46) Naziv, SUBSTR(decode(GOST.CRM,1,CRMRAZRED.OPIS,null),1,10) PZ, SUBSTR(decode(GOST.STALNOST,1,null,decode(STATUS_GOSTA.NAZIV,''Otrok'',null,STATUS_GOSTA.NAZIV)),1,8) as Status, '+
                          'NAS_ULICA Naslov, SUBSTR((NAS_POSTA || '' '' || NAS_KRAJ),1,30) Kraj, '+
                          'SUBSTR((TO_CHAR(DAT_ROJSTVA,''DD.MM.YYYY'') || '' '' || KRAJ_ROJSTVA),1,34) Rojen, OPOMBA Opomba, PRIPADNOST Pripadnost, DRZAVA_ID Drzava, SPOL Spol,GOST_ID Gost  '+
                          'FROM GOST,STATUS_GOSTA,CRMRAZRED where GOST.CRM=1 AND GOST.STALNOST=STATUS_GOSTA.STATUS_GOSTA_ID and GOST.NIVO_CLANSTVA=CRMRAZRED.CRM_RAZRED_ID(+);ORDER BY GOST.NAZIV;AND GOST.NAZIV LIKE ''%$%'' ORDER BY GOST.NAZIV',
            'Pripadnost   =SELECT /*+ cursor_sharing_exact */ '+
                          'SUBSTR(GOST.NAZIV,1,46) Naziv, SUBSTR(decode(GOST.CRM,1,CRMRAZRED.OPIS,null),1,10) PZ, SUBSTR(decode(GOST.STALNOST,1,null,decode(STATUS_GOSTA.NAZIV,''Otrok'',null,STATUS_GOSTA.NAZIV)),1,8) as Status, PRIPADNOST Pripadnost, '+
                          'NAS_ULICA Naslov, SUBSTR((NAS_POSTA || '' '' || NAS_KRAJ),1,30) Kraj, '+
                          'SUBSTR((TO_CHAR(DAT_ROJSTVA,''DD.MM.YYYY'') || '' '' || KRAJ_ROJSTVA),1,34) Rojen, OPOMBA Opomba, DRZAVA_ID Drzava, SPOL Spol, GOST_ID Gost  '+
                          'FROM GOST,STATUS_GOSTA,CRMRAZRED where GOST.CRM=1 AND GOST.STALNOST=STATUS_GOSTA.STATUS_GOSTA_ID and GOST.NIVO_CLANSTVA=CRMRAZRED.CRM_RAZRED_ID(+);ORDER BY PRIPADNOST,GOST.NAZIV;AND PRIPADNOST LIKE ''$%'' ORDER BY PRIPADNOST,GOST.NAZIV'],
            Rezultat)
  else
    OK := izbira('Gostje','Gost;Naziv;Naslov;Kraj;Rojen;Opomba;Drzava;Spol',Database_ime,
           ['Naziv        =SELECT GOST.NAZIV Naziv, SUBSTR(decode(GOST.STALNOST,1,null,decode(STATUS_GOSTA.NAZIV,''Otrok'',null,STATUS_GOSTA.NAZIV)),1,8) as Status, NAS_ULICA Naslov, SUBSTR((NAS_POSTA || '' '' || NAS_KRAJ),1,30) Kraj, '+
                          'SUBSTR((TO_CHAR(DAT_ROJSTVA,''DD.MM.YYYY'') || '' '' || KRAJ_ROJSTVA),1,34) Rojen, OPOMBA Opomba, PRIPADNOST Pripadnost, DRZAVA_ID Drzava, SPOL Spol,GOST_ID Gost  '+
                          'FROM GOST,STATUS_GOSTA where GOST.STALNOST=STATUS_GOSTA.STATUS_GOSTA_ID;ORDER BY GOST.NAZIV;AND GOST.NAZIV LIKE ''$%'' ORDER BY GOST.NAZIV',
            'Tekst        =SELECT GOST.NAZIV Naziv, SUBSTR(decode(GOST.STALNOST,1,null,decode(STATUS_GOSTA.NAZIV,''Otrok'',null,STATUS_GOSTA.NAZIV)),1,8) as Status, NAS_ULICA Naslov, SUBSTR((NAS_POSTA || '' '' || NAS_KRAJ),1,30) Kraj, '+
                          'SUBSTR((TO_CHAR(DAT_ROJSTVA,''DD.MM.YYYY'') || '' '' || KRAJ_ROJSTVA),1,34) Rojen, OPOMBA Opomba, PRIPADNOST Pripadnost, DRZAVA_ID Drzava, SPOL Spol,GOST_ID Gost  '+
                          'FROM GOST,STATUS_GOSTA where GOST.STALNOST=STATUS_GOSTA.STATUS_GOSTA_ID;ORDER BY GOST.NAZIV;AND GOST.NAZIV LIKE ''%$%'' ORDER BY GOST.NAZIV',
            'Pripadnost   =SELECT GOST.NAZIV Naziv, SUBSTR(decode(GOST.STALNOST,1,null,decode(STATUS_GOSTA.NAZIV,''Otrok'',null,STATUS_GOSTA.NAZIV)),1,8) as Status, PRIPADNOST Pripadnost, NAS_ULICA Naslov, SUBSTR((NAS_POSTA || '' '' || NAS_KRAJ),1,30) Kraj, '+
                          'SUBSTR((TO_CHAR(DAT_ROJSTVA,''DD.MM.YYYY'') || '' '' || KRAJ_ROJSTVA),1,34) Rojen, OPOMBA Opomba, DRZAVA_ID Drzava, SPOL Spol, GOST_ID Gost  '+
                          'FROM GOST,STATUS_GOSTA where GOST.STALNOST=STATUS_GOSTA.STATUS_GOSTA_ID;ORDER BY PRIPADNOST,GOST.NAZIV;AND PRIPADNOST LIKE ''$%'' ORDER BY PRIPADNOST,GOST.NAZIV',
            'Gost         =SELECT GOST_ID Gost, GOST.NAZIV Naziv, SUBSTR(decode(GOST.STALNOST,1,null,decode(STATUS_GOSTA.NAZIV,''Otrok'',null,STATUS_GOSTA.NAZIV)),1,8) as Status, NAS_ULICA Naslov, SUBSTR((NAS_POSTA || '' '' || NAS_KRAJ),1,30) Kraj, '+
                          'SUBSTR((TO_CHAR(DAT_ROJSTVA,''DD.MM.YYYY'') || '' '' || KRAJ_ROJSTVA),1,34) Rojen, OPOMBA Opomba, PRIPADNOST Pripadnost, DRZAVA_ID Drzava, SPOL Spol '+
                          'FROM GOST,STATUS_GOSTA where GOST.STALNOST=STATUS_GOSTA.STATUS_GOSTA_ID;ORDER BY GOST_ID;AND GOST_ID LIKE ''$%'' ORDER BY GOST_ID'],
            Rezultat);

  if OK then begin
     st_gosta:=Rezultat[0];
     naziv   :=Rezultat[1];
     naslov  :=Rezultat[2];
     kraj    :=Rezultat[3];
     rojen   :=Rezultat[4];
     Opomba  :=Rezultat[5];
     Drzava  :=Rezultat[6];
     spol    :=Rezultat[7];
     result  :=True;
  end else begin
     st_gosta:=0;
     naziv   :='';
     naslov  :='';
     kraj    :='';
     rojen   :='';
     Opomba  :='';
     Drzava  :=0;
     spol    :='';
     result  :=False;
  end;

  OmejiIzbor := false;
end;

Function ListaGostovNiz(Niz : string; var st_gosta:double;var naziv,naslov,kraj,rojen,opomba:string;var drzava:integer;var spol:string):Boolean;
var Rezultat:Variant;
    OK : boolean;
begin
    OK := izbira('Gostje','Gost;Naziv;Naslov;Kraj;Rojen;Opomba;Drzava;Spol',Database_ime,
           ['Naziv        =SELECT /*+ cursor_sharing_exact */ '+
                          'SUBSTR(GOST.NAZIV,1,46) Naziv, SUBSTR(decode(GOST.CRM,1,CRMRAZRED.OPIS,null),1,10) PZ, SUBSTR(decode(GOST.STALNOST,1,null,decode(STATUS_GOSTA.NAZIV,''Otrok'',null,STATUS_GOSTA.NAZIV)),1,8) as Status, '+
                          'NAS_ULICA Naslov, SUBSTR((NAS_POSTA || '' '' || NAS_KRAJ),1,30) Kraj, '+
                          'SUBSTR((TO_CHAR(DAT_ROJSTVA,''DD.MM.YYYY'') || '' '' || KRAJ_ROJSTVA),1,34) Rojen, OPOMBA Opomba, PRIPADNOST Pripadnost, DRZAVA_ID Drzava, SPOL Spol,GOST_ID Gost  '+
                          'FROM GOST,STATUS_GOSTA,CRMRAZRED where GOST.STALNOST=STATUS_GOSTA.STATUS_GOSTA_ID and GOST.NIVO_CLANSTVA=CRMRAZRED.CRM_RAZRED_ID(+) and GOST.NAZIV LIKE '''+Niz+'%'';ORDER BY GOST.NAZIV;AND GOST.NAZIV LIKE ''%$%'' ORDER BY GOST.NAZIV'],
            Rezultat);

  if OK then begin
     st_gosta:=Rezultat[0];
     naziv   :=Rezultat[1];
     naslov  :=Rezultat[2];
     kraj    :=Rezultat[3];
     rojen   :=Rezultat[4];
     Opomba  :=Rezultat[5];
     Drzava  :=Rezultat[6];
     spol    :=Rezultat[7];
     result  :=True;
  end else begin
     st_gosta:=0;
     naziv   :='';
     naslov  :='';
     kraj    :='';
     rojen   :='';
     Opomba  :='';
     Drzava  :=0;
     spol    :='';
     result  :=False;
  end;

  OmejiIzbor := false;
end;

Function ListaGostovTEL(Niz : string; var st_gosta:double;var naziv,naslov,kraj,rojen,opomba:string;var drzava:integer;var spol:string):Boolean;
var Rezultat:Variant;
    OK : boolean;
begin
    OK := izbira('Gostje - tel: '+Niz,'Gost;Naziv;Naslov;Kraj;Rojen;Opomba;Drzava;Spol',Database_ime,
           ['Naziv        =SELECT SUBSTR(GOST.NAZIV,1,46) Naziv, SUBSTR(decode(GOST.STALNOST,1,null,decode(STATUS_GOSTA.NAZIV,''Otrok'',null,STATUS_GOSTA.NAZIV)),1,8) as Status, '+
                          'NAS_ULICA Naslov, SUBSTR((NAS_POSTA || '' '' || NAS_KRAJ),1,30) Kraj, SUBSTR(TEL,1,30) Telefon,  SUBSTR(TEL_GSM,1,30) GSM, '+
                          'SUBSTR((TO_CHAR(DAT_ROJSTVA,''DD.MM.YYYY'') || '' '' || KRAJ_ROJSTVA),1,34) Rojen, OPOMBA Opomba, PRIPADNOST Pripadnost, DRZAVA_ID Drzava, SPOL Spol,GOST_ID Gost  '+
                          'FROM GOST,STATUS_GOSTA where GOST.STALNOST=STATUS_GOSTA.STATUS_GOSTA_ID and '+
                          ' (REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(TEL,''('',''''),'')'',''''),''/'',''''),''.'',''''),'','',''''),''-'',''''),'' '',''''),''+'','''') like ''%'+Niz+'%'''+
                        ' or REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(TEL_GSM,''('',''''),'')'',''''),''/'',''''),''.'',''''),'','',''''),''-'',''''),'' '',''''),''+'','''') like ''%'+Niz+'%'''+
                        ' or REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(FAX,''('',''''),'')'',''''),''/'',''''),''.'',''''),'','',''''),''-'',''''),'' '',''''),''+'','''') like ''%'+Niz+'%'''+
                          ');ORDER BY GOST.NAZIV;AND GOST.NAZIV LIKE ''%$%'' ORDER BY GOST.NAZIV'],
            Rezultat);

  if OK then begin
     st_gosta:=Rezultat[0];
     naziv   :=Rezultat[1];
     naslov  :=Rezultat[2];
     kraj    :=Rezultat[3];
     rojen   :=Rezultat[4];
     Opomba  :=Rezultat[5];
     Drzava  :=Rezultat[6];
     spol    :=Rezultat[7];
     result  :=True;
  end else begin
     st_gosta:=0;
     naziv   :='';
     naslov  :='';
     kraj    :='';
     rojen   :='';
     Opomba  :='';
     Drzava  :=0;
     spol    :='';
     result  :=False;
  end;

  OmejiIzbor := false;
end;

function StavekSqlSubGost : string;
begin
  if SAVA_Tocka_prm then
    Result :=
      'select GOST.NAZIV, GOST.SPOL, GOST.DAT_ROJSTVA, GOST.DRZAVA_ID, DRZAVA.OZNAKA, '+
//      'select (trim(GOST.PRIIMEK)||'' ''||trim(GOST.IME)) AS NAZIV, GOST.SPOL, GOST.DAT_ROJSTVA, GOST.DRZAVA_ID, DRZAVA.OZNAKA, '+
             'SUBSTR(decode(GOST.CRM,1,CRMRAZRED.OPIS,null),1,10) CRM, '+
             'SUBSTR(decode(GOST.STALNOST,1,null,decode(STATUS_GOSTA.NAZIV,''Otrok'',null,STATUS_GOSTA.NAZIV)),1,20) as Status, '+
             'GOST.NAS_ULICA, GOST.NAS_POSTA, GOST.NAS_KRAJ, GOST.TEL, GOST.FAX, GOST.EMAIL, '+
             'GOST.GOST_ID, GOST.POPUST_ID, GOST.ODSTOTEK, SUBSTR(GOST.OPOMBA,1,100) as OPOMBA, GOST.PARTNER_ID, GOST.SPOROCILA, GOST.SPOROCILA_PREK '+
      'from GOST, DRZAVA, STATUS_GOSTA, CRMRAZRED '+
      'where GOST.STALNOST=STATUS_GOSTA.STATUS_GOSTA_ID '+
       ' and GOST.NIVO_CLANSTVA=CRMRAZRED.CRM_RAZRED_ID(+) '+
       ' and GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID '+
       ' and GOST.NAZIV like :Naz'+
      ' order by GOST.NAZIV,GOST.DAT_ROJSTVA,GOST.NAS_ULICA'
  else
    Result :=
      'select GOST.NAZIV, GOST.SPOL, GOST.DAT_ROJSTVA, GOST.DRZAVA_ID, DRZAVA.OZNAKA, ''          '' CRM, '+
             'SUBSTR(decode(GOST.STALNOST,1,null,decode(STATUS_GOSTA.NAZIV,''Otrok'',null,STATUS_GOSTA.NAZIV)),1,20) as Status, '+
             'GOST.NAS_ULICA, GOST.NAS_POSTA, GOST.NAS_KRAJ, GOST.TEL, GOST.FAX, GOST.EMAIL, '+
             'GOST.GOST_ID, GOST.POPUST_ID, GOST.ODSTOTEK, SUBSTR(GOST.OPOMBA,1,100) as OPOMBA, GOST.PARTNER_ID, GOST.SPOROCILA, GOST.SPOROCILA_PREK '+
      'from GOST, DRZAVA, STATUS_GOSTA '+
      'where GOST.STALNOST=STATUS_GOSTA.STATUS_GOSTA_ID '+
       ' and GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID '+
       ' and GOST.NAZIV like :Naz'+
      ' order by GOST.NAZIV,GOST.DAT_ROJSTVA,GOST.NAS_ULICA';
end;

function JeCRM_Gost(G_id : double; var Nivo:string; var Stanje:double) : boolean;
begin
  Result := false;
  Nivo := '';
  Stanje := 0;

  dmsql.query('select GOST.CRM, GOST.NIVO_CLANSTVA, CRMRAZRED.OPIS, GOST.KORISCENE_TOCKE, GOST.SKUPAJ_TOCKE, GOST.STANJE '+
               ' from GOST,CRMRAZRED '+
              ' where GOST.NIVO_CLANSTVA = CRMRAZRED.CRM_RAZRED_ID(+) '+
                ' and GOST.GOST_ID='+FloatToStr(G_id),'dbRecepc');
  if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('CRM').AsInteger=1) then begin
    Nivo := dmSQL.SQL.FieldByName('OPIS').AsString;
    Stanje := dmSQL.SQL.FieldByName('STANJE').AsFloat;
    Result := true;
  end;
end;

function JeCRM_Gost_1(G_id : double; var Nivo_id : integer; var Nivo:string; var Stanje:double) : boolean;
begin
  Result := false;
  Nivo := '';
  Stanje := 0;

  dmsql.query('select GOST.CRM, GOST.NIVO_CLANSTVA, CRMRAZRED.OPIS, GOST.KORISCENE_TOCKE, GOST.SKUPAJ_TOCKE, GOST.STANJE '+
               ' from GOST,CRMRAZRED '+
              ' where GOST.NIVO_CLANSTVA = CRMRAZRED.CRM_RAZRED_ID(+) '+
                ' and GOST.GOST_ID='+FloatToStr(G_id),'dbRecepc');
  if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('CRM').AsInteger=1) then begin
    Nivo_id := dmSQL.SQL.FieldByName('NIVO_CLANSTVA').AsInteger;
    Nivo := dmSQL.SQL.FieldByName('OPIS').AsString;
    Stanje := dmSQL.SQL.FieldByName('STANJE').AsFloat;
    Result := true;
  end;
end;

function KategorijaProstora(Obrat,Soba : integer) : Integer;
var
  Params : array[0..1] of Variant;
begin
  Result := 0;

  Params[0] := Obrat;
  Params[1] := Soba;

  dmsql.queryPrm('select TIP_PROSTOR.KATEGORIJA_ID '+
                  ' from PROSTOR, TIP_PROSTOR '+
                 ' where PROSTOR.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA '+
                   ' and PROSTOR.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID '+
                   ' and PROSTOR.VRSTA_PROSTORA = 0 '+
                   ' and PROSTOR.OBRAT_ID = :Obr '+
                   ' and PROSTOR.PROSTOR_ID = :Soba ','dbRecepc', Params);
  if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('KATEGORIJA_ID').AsInteger<>0) then
    Result := dmSQL.SQL.FieldByName('KATEGORIJA_ID').AsInteger;
end;

function KategorijaTipProstora(Obrat,Vrsta,Tip : integer) : Integer;
var
  Params : array[0..1] of Variant;
begin
  Result := 0;

  Params[0] := Vrsta;
  Params[1] := Tip;

  dmsql.queryPrm('select KATEGORIJA_ID '+
                  ' from TIP_PROSTOR '+
                 ' where VRSTA_PROSTORA = :Vrsta '+
                   ' and TIP_PROSTOR_ID = :Tip ','dbRecepc', Params);
  if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('KATEGORIJA_ID').AsInteger<>0) then
    Result := dmSQL.SQL.FieldByName('KATEGORIJA_ID').AsInteger;
end;


function VrednostCRM_Obrat_Soba(Obrat,Soba,Razred : integer; Datum:TDateTime) : double;
var
  Params : array[0..3] of Variant;
  Kategor : Integer;
begin
  Result := 0;

  Kategor := KategorijaProstora(Obrat,Soba);

  Params[0] := Datum;
  Params[1] := Razred;
  Params[2] := Kategor;
  Params[3] := Obrat;

  dmsql.queryPrm('select VREDNOST from CRM_OBRAT_STANJE '+
                 ' where (D_OD is null OR :Dat between D_OD and D_DO) '+
                   ' and (CRM_RAZRED = 0 or CRM_RAZRED = :Crm) '+
                   ' and (KATEGORIJA_ID = 0 or KATEGORIJA_ID = :Kat) '+
                   ' and STR_MESTO_ID = :Obr '+
                 ' order by KATEGORIJA_ID desc, CRM_RAZRED desc, D_OD, D_DO','dbRecepc', Params);

  if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('VREDNOST').AsFloat<>0) then
    Result := dmSQL.SQL.FieldByName('VREDNOST').AsFloat;

end;

function VrednostCRM_Obrat_TP(Obrat,TP,Razred : integer; Datum:TDateTime) : double;
var
  Params : array[0..3] of Variant;
  Kategor : Integer;
begin
  Result := 0;


  Kategor := KategorijaTipProstora(Obrat,0,TP);

  Params[0] := Datum;
  Params[1] := Razred;
  Params[2] := Kategor;
  Params[3] := Obrat;

  dmsql.queryPrm('select VREDNOST from CRM_OBRAT_STANJE '+
                 ' where (D_OD is null OR :Dat between D_OD and D_DO) '+
                   ' and (CRM_RAZRED = 0 or CRM_RAZRED = :Crm) '+
                   ' and (KATEGORIJA_ID = 0 or KATEGORIJA_ID = :Kat) '+
                   ' and STR_MESTO_ID = :Obr '+
                 ' order by KATEGORIJA_ID desc, CRM_RAZRED desc, D_OD, D_DO','dbRecepc', Params);

  if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('VREDNOST').AsFloat<>0) then
    Result := dmSQL.SQL.FieldByName('VREDNOST').AsFloat;

end;


Function Lista_ScanDokumentov(var D_Tip, D_Drava, D_Ime, D_Priim, D_Naziv, D_Naslov,D_Kraj, D_Spol, D_RojKraj, D_IdDok : string;
                              var D_RojDat, D_DatIzd, D_DatVelj : TdateTime;
                              var Scan_ai : LongInt) : boolean;
var Rezultat:Variant;
begin
  if izbira('Dokumenti','Naziv;Scan_ai',Database_ime,
           ['Naziv  =select NAZIV, DRZAVA_ID Drzava, SPOL, DAT_ROJSTVA Datum_rojstva, KRAJ_ROJSTVA Kraj_rojstva, TIP_OS_DOK Tip_dokumenta, ID_OS_DOK Stev_dokumenta, SCAN_AI '+
                     'from SCAN_GOST;ORDER BY NAZIV;WHERE NAZIV LIKE ''$%'' ORDER BY NAZIV'],
            Rezultat) then begin

    Scan_ai := Rezultat[1];
    dmsql.query('select * from SCAN_GOST where SCAN_AI = '+inttostr(Scan_ai),Database_ime);
    if dmsql.Prazno then Result := false
    else begin
      D_Tip := dmSQL.sql.fieldbyname('TIP_OS_DOK').AsString;
      D_Drava := dmSQL.sql.fieldbyname('DRZAVA_ID').AsString;
      D_Ime := dmSQL.sql.fieldbyname('IME').AsString;
      D_Priim := dmSQL.sql.fieldbyname('PRIIMEK').AsString;
      D_Naziv := dmSQL.sql.fieldbyname('NAZIV').AsString;
      D_Naslov := dmSQL.sql.fieldbyname('NAS_ULICA').AsString;
      D_Kraj := dmSQL.sql.fieldbyname('NAS_KRAJ').AsString;
      D_Spol := dmSQL.sql.fieldbyname('SPOL').AsString;
      D_RojKraj := dmSQL.sql.fieldbyname('KRAJ_ROJSTVA').AsString;
      D_IdDok := dmSQL.sql.fieldbyname('ID_OS_DOK').AsString;
      D_RojDat := dmSQL.sql.fieldbyname('DAT_ROJSTVA').AsDateTime;
      D_DatIzd := dmSQL.sql.fieldbyname('DAT_IZD_OS_DOK').AsDateTime;
      D_DatVelj := dmSQL.sql.fieldbyname('DAT_VELJ_OS_DOK').AsDateTime;
      result  :=True;
    end;
  end else begin
     result  :=False;
  end;
end;


Function ListaStatusGostaMulti(var sifra, naziv,NizSif,NizNaz:string):boolean;
var Rezultat:Variant;
    I : integer;
begin
  MultiSel := true;
  if izbira('Status gosta','Status;Naziv',Database_ime,
           ['Naziv=SELECT STATUS_GOSTA_ID Status, NAZIV Naziv FROM STATUS_GOSTA;ORDER BY NAZIV;WHERE UPPER(NAZIV) LIKE ''$%'' ORDER BY NAZIV',
            'Tip=SELECT STATUS_GOSTA_ID Status, NAZIV Naziv FROM STATUS_GOSTA;ORDER BY STATUS_GOSTA_ID;WHERE STATUS_GOSTA_ID LIKE ''$%'' ORDER BY STATUS_GOSTA_ID'],
            Rezultat) then begin
    sifra:=Rezultat[0];
    naziv:=Rezultat[1];

    with frmSQL.msFrmSql.grd, frmSQL.msFrmSql.grd.datasource.dataset do begin
      if SelectedRows.Count > 1 then begin
        for I:= 0 to SelectedRows.Count-1 do begin
          GotoBookmark(TBookmark(SelectedRows.items[i]));

          if I=0 then begin
            NizSif := '';
            NizNaz := '';
          end
          else begin
            NizSif := NizSif+',';
            NizNaz := NizNaz+', ';
          end;

          NizSif := NizSif + IntToStr(frmSQL.msFrmSql.SQL.FieldByName('Status').AsInteger);
          NizNaz := NizNaz + frmSQL.msFrmSql.SQL.FieldByName('NAZIV').AsString;
        end;
      end
      else begin
        NizSif := sifra;
        NizNaz := naziv;
      end;
    end;

    Result:=True;
  end else begin
    sifra:='';
    naziv:='';
    Result:=False;
  end;
  MultiSel := false;
end;

Function ListaTipovGostaMulti(var sifra:integer;var naziv,NizSif,NizNaz:string):boolean;
var Rezultat:Variant;
    Stavek : string;
    I : integer;
begin
  MultiSel := true;
  Stavek := 'SELECT TIP_GOST_ID Tip, NAZIV Naziv FROM TIP_GOST WHERE NVL(NEAKTIVNO,0)<>1';

  if OmejitevTG_prm <> '' then
    Stavek := Stavek + ' AND TIP_GOST_ID in (' + OmejitevTG_prm + ') ';

  if izbira('Tipi gosta','Tip;Naziv',Database_ime,
           ['Naziv='+Stavek+';ORDER BY NAZIV;AND UPPER(NAZIV) LIKE ''$%'' ORDER BY NAZIV',
            'Tip='+Stavek+';ORDER BY TIP_GOST_ID;AND TIP_GOST_ID LIKE ''$%'' ORDER BY TIP_GOST_ID'],
            Rezultat) then begin
    sifra:=Rezultat[0];
    naziv:=Rezultat[1];

    with frmSQL.msFrmSql.grd, frmSQL.msFrmSql.grd.datasource.dataset do begin
      if SelectedRows.Count > 1 then begin
        for I:= 0 to SelectedRows.Count-1 do begin
          GotoBookmark(TBookmark(SelectedRows.items[i]));

          if I=0 then begin
            NizSif := '';
            NizNaz := '';
          end
          else begin
            NizSif := NizSif+',';
            NizNaz := NizNaz+', ';
          end;

          NizSif := NizSif + IntToStr(frmSQL.msFrmSql.SQL.FieldByName('Tip').AsInteger);
          NizNaz := NizNaz + frmSQL.msFrmSql.SQL.FieldByName('NAZIV').AsString;
        end;
      end
      else begin
        NizSif := IntToStr(sifra);
        NizNaz := naziv;
      end;
    end;

    Result:=True;
  end else begin
    sifra:=0;
    naziv:='';
    Result:=False;
  end;
  MultiSel := false;
end;

Function ListaTipovProgramovMulti(TG_id : integer; var sifra:integer;var naziv,NizSif,NizNaz:string):boolean;
var Rezultat:Variant;
    Stavek : string;
    I : integer;
begin
  MultiSel := true;
  if (TG_id<>0) AND OmejiTG_TP_PK_prm then
    Stavek := 'SELECT TP.TIP_PROGRAM_ID Tip, TP.NAZIV Naziv '+
               ' FROM TIP_PROGRAM TP, TIP_GOST_TIP_PROGRAM TGTP '+
              ' WHERE NVL(TP.NEAKTIVNO,0)<>1 '+
                ' and TP.TIP_PROGRAM_ID = TGTP.TIP_PROGRAM_ID '+
                ' and TGTP.TIP_GOST_ID = '+IntToStr(TG_id)
  else
    Stavek := 'SELECT TP.TIP_PROGRAM_ID Tip, TP.NAZIV Naziv FROM TIP_PROGRAM TP WHERE NVL(TP.NEAKTIVNO,0)<>1';

  if OmejitevTP_prm <> '' then
    Stavek := Stavek + ' AND TP.TIP_PROGRAM_ID in (' + OmejitevTP_prm + ') ';

  if izbira('Tipi programov','Tip;Naziv',Database_ime,
           ['Naziv='+Stavek+';ORDER BY TP.NAZIV;AND UPPER(TP.NAZIV) LIKE ''$%'' ORDER BY TP.NAZIV',
            'Tip='+Stavek+';ORDER BY TP.TIP_PROGRAM_ID;AND TP.TIP_PROGRAM_ID LIKE ''$%'' ORDER BY TP.TIP_PROGRAM_ID'],

            Rezultat) then begin
    sifra:=Rezultat[0];
    naziv:=Rezultat[1];

    with frmSQL.msFrmSql.grd, frmSQL.msFrmSql.grd.datasource.dataset do begin
      if SelectedRows.Count > 1 then begin
        for I:= 0 to SelectedRows.Count-1 do begin
          GotoBookmark(TBookmark(SelectedRows.items[i]));

          if I=0 then begin
            NizSif := '';
            NizNaz := '';
          end
          else begin
            NizSif := NizSif+',';
            NizNaz := NizNaz+', ';
          end;

          NizSif := NizSif + IntToStr(frmSQL.msFrmSql.SQL.FieldByName('Tip').AsInteger);
          NizNaz := NizNaz + frmSQL.msFrmSql.SQL.FieldByName('NAZIV').AsString;
        end;
      end
      else begin
        NizSif := IntToStr(sifra);
        NizNaz := naziv;
      end;
    end;

    Result:=True;
  end else begin
    sifra:=0;
    naziv:='';
    Result:=False;
  end;
  MultiSel := false;
end;

Function ListaProdKanalovMulti(TG_id : integer; var sifra:integer;var naziv,NizSif,NizNaz:string):boolean;
var Rezultat:Variant;
    Stavek : string;
    I : integer;
begin
  MultiSel := true;
  if (TG_id<>0) AND OmejiTG_TP_PK_prm then
    Stavek := 'SELECT PK.TIP_PK_ID Tip, PK.NAZIV Naziv '+
               ' FROM TIP_PRODKANAL PK, TIP_GOST_TIP_PRODKANAL TGPK '+
              ' WHERE NVL(PK.NEAKTIVNO,0)<>1 '+
                ' and PK.TIP_PK_ID = TGPK.TIP_PK_ID '+
                ' and TGPK.TIP_GOST_ID = '+IntToStr(TG_id)
  else
    Stavek := 'SELECT PK.TIP_PK_ID Tip, PK.NAZIV Naziv FROM TIP_PRODKANAL PK WHERE NVL(PK.NEAKTIVNO,0)<>1';

  if OmejitevPK_prm <> '' then
    Stavek := Stavek + ' AND PK.TIP_PK_ID in (' + OmejitevPK_prm + ') ';

  if izbira('Prodajni kanali','Tip;Naziv',Database_ime,
           ['Naziv='+Stavek+';ORDER BY PK.NAZIV;AND UPPER(PK.NAZIV) LIKE ''$%'' ORDER BY PK.NAZIV',
            'Tip='+Stavek+';ORDER BY PK.TIP_PK_ID;AND PK.TIP_PK_ID LIKE ''$%'' ORDER BY PK.TIP_PK_ID'],
            Rezultat) then begin
    sifra:=Rezultat[0];
    naziv:=Rezultat[1];

    with frmSQL.msFrmSql.grd, frmSQL.msFrmSql.grd.datasource.dataset do begin
      if SelectedRows.Count > 1 then begin
        for I:= 0 to SelectedRows.Count-1 do begin
          GotoBookmark(TBookmark(SelectedRows.items[i]));

          if I=0 then begin
            NizSif := '';
            NizNaz := '';
          end
          else begin
            NizSif := NizSif+',';
            NizNaz := NizNaz+', ';
          end;

          NizSif := NizSif + IntToStr(frmSQL.msFrmSql.SQL.FieldByName('Tip').AsInteger);
          NizNaz := NizNaz + frmSQL.msFrmSql.SQL.FieldByName('NAZIV').AsString;
        end;
      end
      else begin
        NizSif := IntToStr(sifra);
        NizNaz := naziv;
      end;
    end;

    Result:=True;
  end else begin
    sifra:=0;
    naziv:='';
    Result:=False;
  end;
  MultiSel := false;
end;


Function ListaPonudbMulti(var sifra:integer; var naziv,NizSif,NizNaz:string):boolean;
var Rezultat:Variant;
    I : integer;
begin
  MultiSel := true;
  if izbira('Dodatne ponudbe','Ponudba;Naziv',Database_ime,
           ['Naziv=SELECT PONUDBA_ID Ponudba, NAZIV, OPIS FROM PONUDBE;ORDER BY NAZIV;WHERE UPPER(NAZIV) LIKE ''$%'' ORDER BY NAZIV',
            'Tip=SELECT PONUDBA_ID Ponudba, NAZIV, OPIS FROM PONUDBE;ORDER BY PONUDBA_ID;WHERE PONUDBA_ID LIKE ''$%'' ORDER BY PONUDBA_ID'],
            Rezultat) then begin
    sifra:=Rezultat[0];
    naziv:=Rezultat[1];

     with frmSQL.msFrmSql.grd, frmSQL.msFrmSql.grd.datasource.dataset do begin
       if SelectedRows.Count > 1 then begin
         //SezPrijave := TList.Create;
         for I:= 0 to SelectedRows.Count-1 do begin
           GotoBookmark(TBookmark(SelectedRows.items[i]));

           if I=0 then begin
             NizSif := '';
             NizNaz := '';
           end
           else begin
             NizSif := NizSif+',';
             NizNaz := NizNaz+', ';
           end;

           NizSif := NizSif + IntToStr(frmSQL.msFrmSql.SQL.FieldByName('Ponudba').AsInteger);
           NizNaz := NizNaz + frmSQL.msFrmSql.SQL.FieldByName('NAZIV').AsString;
           {SezPrijave.Add(Pointer(TElPrijave.Create(SQL.FieldByName('PRIJAVA_ID').AsInteger,
                                                    SQL.FieldByName('NAZIV').AsString,
                                                    SQL.FieldByName('Odhod').AsDateTime)));}

         end;
       end
       else begin
         NizSif := IntToStr(sifra);
         NizNaz := naziv;
       end;
     end;


    Result:=True;
  end else begin
    sifra:=0;
    naziv:='';
    Result:=False;
  end;
  MultiSel := false;
end;

Function ListaPovezanihGostov(R1,R2:integer; var st_prijave : integer; var st_gosta:double):Boolean;
var Rezultat:Variant;
begin
  if izbira('Gostje','Naziv;Soba;Prijava;Gost',Database_ime,
           ['Naziv  =select GOST.NAZIV, PREMESTITEV.PROSTOR_ID as SOBA, RACUN_PRIJAVE.PRIJAVA_ID as PRIJAVA, PRIJAVA.GOST_ID as GOST '+
                    'from RACUN_PRIJAVE,PRIJAVA,PREMESTITEV,GOST '+
                    'where PRIJAVA.GOST_ID=GOST.GOST_ID '+
                     ' AND PRIJAVA.OBRAT_ID=PREMESTITEV.OBRAT_ID '+
                     ' AND PRIJAVA.PRIJAVA_ID=PREMESTITEV.PRIJAVA_ID '+
                     ' AND RACUN_PRIJAVE.PRIJAVA_ID=PREMESTITEV.PRIJAVA_ID '+
                     ' AND PREMESTITEV.STATUS='+#39+'A'+#39+
                     ' AND PREMESTITEV.VRSTA_STORITVE=3 '+
                     ' AND RACUN_PRIJAVE.RACUN_ID in ('+IntToStr(R1)+','+IntToStr(R2)+')' +
                     ' AND RACUN_PRIJAVE.STATUS<>3;ORDER BY PREMESTITEV.PROSTOR_ID,GOST.NAZIV;AND GOST.NAZIV LIKE ''$%'' ORDER BY PREMESTITEV.PROSTOR_ID,GOST.NAZIV'],
            Rezultat) then begin
     st_prijave:=Rezultat[2];
     st_gosta:=Rezultat[3];
     result  :=True;
  end else begin
     st_prijave:=0;
     st_gosta:=0;
     result  :=False;
  end;
end;


Function ListaPrijavljenihGostov(obrat:integer;var st_gosta:double;var naziv,naslov,kraj,rojen,opomba:string;var prijava:integer):Boolean;
var Rezultat:Variant;
begin
  if izbira('Gostje','Gost;Naziv;Naslov;Kraj;Rojen;Opomba;Prijava',Database_ime,
           ['Naziv=SELECT SUBSTR(GOST.NAZIV,1,35) Naziv, SUBSTR(decode(GOST.STALNOST,1,null,decode(STATUS_GOSTA.NAZIV,''Otrok'',null,STATUS_GOSTA.NAZIV)),1,8) as Status, GOST.NAS_ULICA Naslov, (GOST.NAS_POSTA || '' '' || GOST.NAS_KRAJ) Kraj, '+
                         'SUBSTR((TO_CHAR(GOST.DAT_ROJSTVA,''DD.MM.YYYY'') || '' '' || GOST.KRAJ_ROJSTVA),1,35) Rojen, '+'GOST.OPOMBA Opomba, GOST.GOST_ID Gost, PRIJAVA.PRIJAVA_ID Prijava '+
                         'FROM GOST,STATUS_GOSTA,PRIJAVA WHERE GOST.STALNOST=STATUS_GOSTA.STATUS_GOSTA_ID AND PRIJAVA.GOST_ID=GOST.GOST_ID AND PRIJAVA.OBRAT_ID='+IntToStr(Obrat)+' AND PRIJAVA.PRIJAVLJEN=''D'';ORDER BY GOST.NAZIV;AND GOST.NAZIV LIKE ''$%'' ORDER BY GOST.NAZIV',
            'Tekst=SELECT SUBSTR(GOST.NAZIV,1,35) Naziv, SUBSTR(decode(GOST.STALNOST,1,null,decode(STATUS_GOSTA.NAZIV,''Otrok'',null,STATUS_GOSTA.NAZIV)),1,8) as Status, GOST.NAS_ULICA Naslov, (GOST.NAS_POSTA || '' '' || GOST.NAS_KRAJ) Kraj, '+
                         'SUBSTR((TO_CHAR(GOST.DAT_ROJSTVA,''DD.MM.YYYY'') || '' '' || GOST.KRAJ_ROJSTVA),1,35) Rojen, '+'GOST.OPOMBA Opomba, GOST.GOST_ID Gost, PRIJAVA.PRIJAVA_ID Prijava '+
                         'FROM GOST,STATUS_GOSTA,PRIJAVA WHERE GOST.STALNOST=STATUS_GOSTA.STATUS_GOSTA_ID AND PRIJAVA.GOST_ID=GOST.GOST_ID AND PRIJAVA.OBRAT_ID='+IntToStr(Obrat)+' AND PRIJAVA.PRIJAVLJEN=''D'';ORDER BY GOST.NAZIV;AND GOST.NAZIV LIKE ''%$%'' ORDER BY GOST.NAZIV',
            'Gost=SELECT GOST.GOST_ID Gost, SUBSTR(GOST.NAZIV,1,35) Naziv, SUBSTR(decode(GOST.STALNOST,1,null,decode(STATUS_GOSTA.NAZIV,''Otrok'',null,STATUS_GOSTA.NAZIV)),1,8) as Status, GOST.NAS_ULICA Naslov, (GOST.NAS_POSTA || '' '' || GOST.NAS_KRAJ) Kraj, '+
                        'SUBSTR((TO_CHAR(GOST.DAT_ROJSTVA,''DD.MM.YYYY'') || '' '' || GOST.KRAJ_ROJSTVA),1,35) Rojen, '+'GOST.OPOMBA Opomba, PRIJAVA.PRIJAVA_ID Prijava '+
                        'FROM GOST,STATUS_GOSTA,PRIJAVA WHERE GOST.STALNOST=STATUS_GOSTA.STATUS_GOSTA_ID AND PRIJAVA.GOST_ID=GOST.GOST_ID AND PRIJAVA.OBRAT_ID='+IntToStr(Obrat)+' AND PRIJAVA.PRIJAVLJEN=''D'';ORDER BY GOST.GOST_ID;AND GOST.GOST_ID LIKE ''$%'' ORDER BY GOST.GOST_ID'],
            Rezultat) then begin
     st_gosta:=Rezultat[0];
     naziv   :=Rezultat[1];
     naslov  :=Rezultat[2];
     kraj    :=Rezultat[3];
     rojen   :=Rezultat[4];
     Opomba  :=Rezultat[5];
     Prijava :=Rezultat[6];
     result  :=True;
  end else begin
     st_gosta:=0;
     naziv   :='';
     naslov  :='';
     kraj    :='';
     rojen   :='';
     Opomba  :='';
     result  :=False;
  end;
end;

Function ListaPrijavGosta(obrat:integer;st_gosta:double;var prijava,ObratId:integer):Boolean;
var Rezultat:Variant;
    OK : boolean;
begin
  if obrat <> 0 then   { izbira prijava izbranega obrata }
    OK :=  izbira('Prijave','Prijava;Prihod',Database_ime,
           ['Prijava=select /*+ INDEX(PREMESTITEV IN04_PREMESTITEV)*/'+
                           'PRIJAVA.PRIJAVA_ID Prijava, '+
                           'Max(PREMESTITEV.PROSTOR_ID) SOBA, Min(PREMESTITEV.DAT_ZAC) Prihod, Max(PREMESTITEV.DAT_KON) Odhod, '+
                           'Decode(PRIJAVA.PRIJAVLJEN,''D'',''Prijavljen'',''N'',''Neprijavljen'',PRIJAVA.PRIJAVLJEN) Prijavljen, '+
                           'SUBSTR(GOST.NAZIV,1,25) Naziv, SUBSTR(GOST.NAS_ULICA,1,20) Naslov, SUBSTR(GOST.NAS_POSTA || '' '' || GOST.NAS_KRAJ,1,20) Kraj '+
                     ' from PRIJAVA,PREMESTITEV,GOST '+
                     'where PRIJAVA.GOST_ID=GOST.GOST_ID '+
                      ' and PRIJAVA.PRIJAVA_ID=PREMESTITEV.PRIJAVA_ID '+
                      ' and Trunc(PREMESTITEV.DAT_ZAC)<>Trunc(PREMESTITEV.DAT_KON) '+
                      ' and PREMESTITEV.VRSTA_STORITVE=3 '+
                      ' and PREMESTITEV.OBRAT_ID='+inttostr(obrat)+
                      ' and PRIJAVA.GOST_ID='+FloatToStr(st_gosta)+
                      ' group by PRIJAVA.PRIJAVA_ID,PRIJAVA.PRIJAVLJEN,GOST.NAZIV,GOST.NAS_ULICA,GOST.NAS_POSTA,GOST.NAS_KRAJ'+
                      ';ORDER BY PRIJAVA.PRIJAVA_ID;AND PRIJAVA.PRIJAVA_ID LIKE ''$%'' ORDER BY PRIJAVA.PRIJAVA_ID'],
            Rezultat)
  else
    OK :=  izbira('Prijave','Prijava;Obrat;Prihod',Database_ime,
           ['Prijava=select /*+ INDEX(PREMESTITEV IN04_PREMESTITEV)*/'+
                           'PRIJAVA.PRIJAVA_ID Prijava, '+
                           'Max(PREMESTITEV.PROSTOR_ID) SOBA, Min(PREMESTITEV.DAT_ZAC) Prihod, Max(PREMESTITEV.DAT_KON) Odhod, '+
                           'Decode(PRIJAVA.PRIJAVLJEN,''D'',''Prijavljen'',''N'',''Neprijavljen'',PRIJAVA.PRIJAVLJEN) Prijavljen, '+
                           'SUBSTR(GOST.NAZIV,1,25) Naziv, SUBSTR(GOST.NAS_ULICA,1,20) Naslov, SUBSTR(GOST.NAS_POSTA || '' '' || GOST.NAS_KRAJ,1,20) Kraj, '+
                           'STR_MESTO.NAZIV Hotel, PRIJAVA.OBRAT_ID Obrat'+
                     ' from PRIJAVA,PREMESTITEV,GOST,STR_MESTO '+
                     'where PRIJAVA.GOST_ID=GOST.GOST_ID '+
                      ' and PREMESTITEV.OBRAT_ID=STR_MESTO.STR_MESTO_ID '+
                      ' and PRIJAVA.PRIJAVA_ID=PREMESTITEV.PRIJAVA_ID '+
                      ' and Trunc(PREMESTITEV.DAT_ZAC)<>Trunc(PREMESTITEV.DAT_KON) '+
                      ' and PREMESTITEV.VRSTA_STORITVE=3 '+
                      ' and PRIJAVA.GOST_ID='+FloatToStr(st_gosta)+
                      ' group by PRIJAVA.PRIJAVA_ID,PRIJAVA.PRIJAVLJEN,GOST.NAZIV,GOST.NAS_ULICA,GOST.NAS_POSTA,GOST.NAS_KRAJ,PRIJAVA.OBRAT_ID,STR_MESTO.NAZIV'+
                      ';ORDER BY PRIJAVA.PRIJAVA_ID,Prihod;AND PRIJAVA.PRIJAVA_ID LIKE ''$%'' ORDER BY PRIJAVA.PRIJAVA_ID,Prihod'],
            Rezultat);
  if OK then begin
     Prijava :=Rezultat[0];
     if obrat <> 0 then
       ObratId := Obrat
     else
       ObratId := Rezultat[1];
     result  :=True;
  end else begin
     prijava :=0;
     result  :=False;
  end;
end;

Function ListaVsehSob(obrat,vrsta:integer;var Soba,Tip,status:integer):Boolean;
var Rezultat:Variant;
    OK : boolean;
begin
  if PrnOznakaSobe_prm then
    OK := izbira('Sobe','Soba;Tip;Status',Database_ime,
             ['Oznaka=SELECT substr(PROSTOR.OZNAKA,1,8) Oznaka, PROSTOR.PROSTOR_ID Soba, PROSTOR.TIP_PROSTOR_ID Tip, TIP_PROSTOR.NAZIV Nazivtipa, '+'DECODE(PROSTOR.STATUS_PROSTOR,''0'','''+Prosta_Stat_str+''',''1'','''+Zased_Stat_str+''',''2'','''+Neocis_Stat_str+''',''3'','''+Neupor_Stat_str+''',''---'') Zasedenost, PROSTOR.OPIS_LEGE Lega, PROSTOR.OPREMA Oprema, PROSTOR.STATUS_PROSTOR Status FROM PROSTOR, TIP_PROSTOR WHERE PROSTOR.OBRAT_ID='+IntToStr(Obrat)+' AND PROSTOR.VRSTA_PROSTORA='+inttostr(vrsta)+' AND TIP_PROSTOR.VRSTA_PROSTORA=PROSTOR.VRSTA_PROSTORA AND TIP_PROSTOR.TIP_PROSTOR_ID=PROSTOR.TIP_PROSTOR_ID;ORDER BY OZNAKA;AND OZNAKA LIKE ''$%'' ORDER BY OZNAKA',
              'Soba=SELECT PROSTOR.PROSTOR_ID Soba, substr(PROSTOR.OZNAKA,1,8) Oznaka, PROSTOR.TIP_PROSTOR_ID Tip, TIP_PROSTOR.NAZIV Nazivtipa, '+'DECODE(PROSTOR.STATUS_PROSTOR,''0'','''+Prosta_Stat_str+''',''1'','''+Zased_Stat_str+''',''2'','''+Neocis_Stat_str+''',''3'','''+Neupor_Stat_str+''',''---'') Zasedenost, PROSTOR.OPIS_LEGE Lega, PROSTOR.OPREMA Oprema, PROSTOR.STATUS_PROSTOR Status FROM PROSTOR, TIP_PROSTOR WHERE PROSTOR.OBRAT_ID='+IntToStr(Obrat)+' AND PROSTOR.VRSTA_PROSTORA='+inttostr(vrsta)+' AND TIP_PROSTOR.VRSTA_PROSTORA=PROSTOR.VRSTA_PROSTORA AND TIP_PROSTOR.TIP_PROSTOR_ID=PROSTOR.TIP_PROSTOR_ID;ORDER BY PROSTOR_ID;AND PROSTOR_ID LIKE ''$%'' ORDER BY PROSTOR_ID',
              'Oznaka stat.=SELECT substr(PROSTOR.OZNAKA,1,8) Oznaka, PROSTOR.PROSTOR_ID Soba, PROSTOR.TIP_PROSTOR_ID Tip, TIP_PROSTOR.NAZIV Nazivtipa, '+'DECODE(PROSTOR.STATUS_PROSTOR,''0'','''+Prosta_Stat_str+''',''1'','''+Zased_Stat_str+''',''2'','''+Neocis_Stat_str+''',''3'','''+Neupor_Stat_str+''',''---'') Zasedenost, PROSTOR.OPIS_LEGE Lega, PROSTOR.OPREMA Oprema, PROSTOR.STATUS_PROSTOR Status FROM PROSTOR, TIP_PROSTOR WHERE PROSTOR.OBRAT_ID='+IntToStr(Obrat)+' AND PROSTOR.VRSTA_PROSTORA='+inttostr(vrsta)+' AND TIP_PROSTOR.VRSTA_PROSTORA=PROSTOR.VRSTA_PROSTORA AND TIP_PROSTOR.TIP_PROSTOR_ID=PROSTOR.TIP_PROSTOR_ID;ORDER BY STATUS_PROSTOR,OZNAKA;AND OZNAKA LIKE ''$%'' ORDER BY STATUS_PROSTOR,OZNAKA',
              'Soba stat.=SELECT PROSTOR.PROSTOR_ID Soba, substr(PROSTOR.OZNAKA,1,8) Oznaka, PROSTOR.TIP_PROSTOR_ID Tip, TIP_PROSTOR.NAZIV Nazivtipa, '+'DECODE(PROSTOR.STATUS_PROSTOR,''0'','''+Prosta_Stat_str+''',''1'','''+Zased_Stat_str+''',''2'','''+Neocis_Stat_str+''',''3'','''+Neupor_Stat_str+''',''---'') Zasedenost, PROSTOR.OPIS_LEGE Lega, PROSTOR.OPREMA Oprema, PROSTOR.STATUS_PROSTOR Status FROM PROSTOR, TIP_PROSTOR WHERE PROSTOR.OBRAT_ID='+IntToStr(Obrat)+' AND PROSTOR.VRSTA_PROSTORA='+inttostr(vrsta)+' AND TIP_PROSTOR.VRSTA_PROSTORA=PROSTOR.VRSTA_PROSTORA AND TIP_PROSTOR.TIP_PROSTOR_ID=PROSTOR.TIP_PROSTOR_ID;ORDER BY STATUS_PROSTOR,PROSTOR_ID;AND PROSTOR_ID LIKE ''$%'' ORDER BY STATUS_PROSTOR,PROSTOR_ID'],
              Rezultat)
  else
    OK := izbira('Sobe','Soba;Tip;Status',Database_ime,
             ['Soba=SELECT PROSTOR.PROSTOR_ID Soba, PROSTOR.TIP_PROSTOR_ID Tip, TIP_PROSTOR.NAZIV Nazivtipa, '+'DECODE(PROSTOR.STATUS_PROSTOR,''0'','''+Prosta_Stat_str+''',''1'','''+Zased_Stat_str+''',''2'','''+Neocis_Stat_str+''',''3'','''+Neupor_Stat_str+''',''---'') Zasedenost, PROSTOR.OPIS_LEGE Lega, PROSTOR.OPREMA Oprema, PROSTOR.STATUS_PROSTOR Status FROM PROSTOR, TIP_PROSTOR WHERE PROSTOR.OBRAT_ID='+IntToStr(Obrat)+' AND PROSTOR.VRSTA_PROSTORA='+inttostr(vrsta)+' AND TIP_PROSTOR.VRSTA_PROSTORA=PROSTOR.VRSTA_PROSTORA AND TIP_PROSTOR.TIP_PROSTOR_ID=PROSTOR.TIP_PROSTOR_ID;ORDER BY PROSTOR_ID;AND PROSTOR_ID LIKE ''$%'' ORDER BY PROSTOR_ID',
              'Soba stat.=SELECT PROSTOR.PROSTOR_ID Soba, PROSTOR.TIP_PROSTOR_ID Tip, TIP_PROSTOR.NAZIV Nazivtipa, '+'DECODE(PROSTOR.STATUS_PROSTOR,''0'','''+Prosta_Stat_str+''',''1'','''+Zased_Stat_str+''',''2'','''+Neocis_Stat_str+''',''3'','''+Neupor_Stat_str+''',''---'') Zasedenost, PROSTOR.OPIS_LEGE Lega, PROSTOR.OPREMA Oprema, PROSTOR.STATUS_PROSTOR Status FROM PROSTOR, TIP_PROSTOR WHERE PROSTOR.OBRAT_ID='+IntToStr(Obrat)+' AND PROSTOR.VRSTA_PROSTORA='+inttostr(vrsta)+' AND TIP_PROSTOR.VRSTA_PROSTORA=PROSTOR.VRSTA_PROSTORA AND TIP_PROSTOR.TIP_PROSTOR_ID=PROSTOR.TIP_PROSTOR_ID;ORDER BY STATUS_PROSTOR,PROSTOR_ID;AND PROSTOR_ID LIKE ''$%'' ORDER BY STATUS_PROSTOR,PROSTOR_ID'],
              Rezultat);

  if OK then begin
     Soba   :=Rezultat[0];
     Tip    :=Rezultat[1];
     Status :=Rezultat[2];
     result :=True;
  end else begin
     Soba   :=0;
     Tip    :=0;
     Status :=0;
     result :=False;
  end;
end;

Function ListaZasedenihSob(obrat,vrsta:integer;var Soba,Tip:integer):Boolean;
var Rezultat:Variant;
    OK : boolean;
begin
  if PrnOznakaSobe_prm then begin
    if vrsta=9 then  { vse vrste prostorov }
      OK := izbira('Sobe','Soba;Tip',Database_ime,
               ['Oznaka=SELECT substr(PROSTOR.OZNAKA,1,8) Oznaka, PROSTOR.PROSTOR_ID Soba, PROSTOR.TIP_PROSTOR_ID Tip, TIP_PROSTOR.NAZIV Nazivtipa, PROSTOR.OPIS_LEGE Lega, PROSTOR.OPREMA Oprema FROM PROSTOR, TIP_PROSTOR WHERE PROSTOR.OBRAT_ID='+IntToStr(Obrat)+' AND PROSTOR.STATUS_PROSTOR=1 AND TIP_PROSTOR.VRSTA_PROSTORA=PROSTOR.VRSTA_PROSTORA AND TIP_PROSTOR.TIP_PROSTOR_ID=PROSTOR.TIP_PROSTOR_ID;ORDER BY OZNAKA;AND OZNAKA LIKE ''$%'' ORDER BY OZNAKA',
                'Soba=SELECT PROSTOR.PROSTOR_ID Soba, substr(PROSTOR.OZNAKA,1,8) Oznaka, PROSTOR.TIP_PROSTOR_ID Tip, TIP_PROSTOR.NAZIV Nazivtipa, PROSTOR.OPIS_LEGE Lega, PROSTOR.OPREMA Oprema FROM PROSTOR, TIP_PROSTOR WHERE PROSTOR.OBRAT_ID='+IntToStr(Obrat)+' AND PROSTOR.STATUS_PROSTOR=1 AND TIP_PROSTOR.VRSTA_PROSTORA=PROSTOR.VRSTA_PROSTORA AND TIP_PROSTOR.TIP_PROSTOR_ID=PROSTOR.TIP_PROSTOR_ID;ORDER BY PROSTOR_ID;AND PROSTOR_ID LIKE ''$%'' ORDER BY PROSTOR_ID'],
                Rezultat)
    else
      OK := izbira('Sobe','Soba;Tip',Database_ime,
               ['Oznaka=SELECT substr(PROSTOR.OZNAKA,1,8) Oznaka, PROSTOR.PROSTOR_ID Soba, PROSTOR.TIP_PROSTOR_ID Tip, TIP_PROSTOR.NAZIV Nazivtipa, PROSTOR.OPIS_LEGE Lega, PROSTOR.OPREMA Oprema FROM PROSTOR, TIP_PROSTOR WHERE PROSTOR.OBRAT_ID='+IntToStr(Obrat)+' AND PROSTOR.STATUS_PROSTOR=1 AND PROSTOR.VRSTA_PROSTORA='+inttostr(vrsta)+' AND TIP_PROSTOR.VRSTA_PROSTORA=PROSTOR.VRSTA_PROSTORA AND TIP_PROSTOR.TIP_PROSTOR_ID=PROSTOR.TIP_PROSTOR_ID;ORDER BY OZNAKA;AND OZNAKA LIKE ''$%'' ORDER BY OZNAKA',
                'Soba=SELECT PROSTOR.PROSTOR_ID Soba, substr(PROSTOR.OZNAKA,1,8) Oznaka, PROSTOR.TIP_PROSTOR_ID Tip, TIP_PROSTOR.NAZIV Nazivtipa, PROSTOR.OPIS_LEGE Lega, PROSTOR.OPREMA Oprema FROM PROSTOR, TIP_PROSTOR WHERE PROSTOR.OBRAT_ID='+IntToStr(Obrat)+' AND PROSTOR.STATUS_PROSTOR=1 AND PROSTOR.VRSTA_PROSTORA='+inttostr(vrsta)+' AND TIP_PROSTOR.VRSTA_PROSTORA=PROSTOR.VRSTA_PROSTORA AND TIP_PROSTOR.TIP_PROSTOR_ID=PROSTOR.TIP_PROSTOR_ID;ORDER BY PROSTOR_ID;AND PROSTOR_ID LIKE ''$%'' ORDER BY PROSTOR_ID'],
                Rezultat);
  end
  else begin
    if vrsta=9 then  { vse vrste prostorov }
      OK := izbira('Sobe','Soba;Tip',Database_ime,
               ['Soba=SELECT PROSTOR.PROSTOR_ID Soba, PROSTOR.TIP_PROSTOR_ID Tip, TIP_PROSTOR.NAZIV Nazivtipa, PROSTOR.OPIS_LEGE Lega, PROSTOR.OPREMA Oprema FROM PROSTOR, TIP_PROSTOR WHERE PROSTOR.OBRAT_ID='+IntToStr(Obrat)+' AND PROSTOR.STATUS_PROSTOR=1 AND TIP_PROSTOR.VRSTA_PROSTORA=PROSTOR.VRSTA_PROSTORA AND TIP_PROSTOR.TIP_PROSTOR_ID=PROSTOR.TIP_PROSTOR_ID;ORDER BY PROSTOR_ID;AND PROSTOR_ID LIKE ''$%'' ORDER BY PROSTOR_ID',
                'Soba.=SELECT PROSTOR.PROSTOR_ID Soba, PROSTOR.TIP_PROSTOR_ID Tip, TIP_PROSTOR.NAZIV Nazivtipa, PROSTOR.OPIS_LEGE Lega, PROSTOR.OPREMA Oprema FROM PROSTOR, TIP_PROSTOR WHERE PROSTOR.OBRAT_ID='+IntToStr(Obrat)+' AND PROSTOR.STATUS_PROSTOR=1 AND TIP_PROSTOR.VRSTA_PROSTORA=PROSTOR.VRSTA_PROSTORA AND TIP_PROSTOR.TIP_PROSTOR_ID=PROSTOR.TIP_PROSTOR_ID;ORDER BY STATUS_PROSTOR,PROSTOR_ID;AND PROSTOR_ID LIKE ''$%'' ORDER BY STATUS_PROSTOR,PROSTOR_ID'],
                Rezultat)
    else
      OK := izbira('Sobe','Soba;Tip',Database_ime,
               ['Soba=SELECT PROSTOR.PROSTOR_ID Soba, PROSTOR.TIP_PROSTOR_ID Tip, TIP_PROSTOR.NAZIV Nazivtipa, PROSTOR.OPIS_LEGE Lega, PROSTOR.OPREMA Oprema FROM PROSTOR, TIP_PROSTOR WHERE PROSTOR.OBRAT_ID='+IntToStr(Obrat)+' AND PROSTOR.STATUS_PROSTOR=1 AND PROSTOR.VRSTA_PROSTORA='+inttostr(vrsta)+' AND TIP_PROSTOR.VRSTA_PROSTORA=PROSTOR.VRSTA_PROSTORA AND TIP_PROSTOR.TIP_PROSTOR_ID=PROSTOR.TIP_PROSTOR_ID;ORDER BY PROSTOR_ID;AND PROSTOR_ID LIKE ''$%'' ORDER BY PROSTOR_ID',
                'Soba.=SELECT PROSTOR.PROSTOR_ID Soba, PROSTOR.TIP_PROSTOR_ID Tip, TIP_PROSTOR.NAZIV Nazivtipa, PROSTOR.OPIS_LEGE Lega, PROSTOR.OPREMA Oprema FROM PROSTOR, TIP_PROSTOR WHERE PROSTOR.OBRAT_ID='+IntToStr(Obrat)+' AND PROSTOR.STATUS_PROSTOR=1 AND PROSTOR.VRSTA_PROSTORA='+inttostr(vrsta)+' AND TIP_PROSTOR.VRSTA_PROSTORA=PROSTOR.VRSTA_PROSTORA AND TIP_PROSTOR.TIP_PROSTOR_ID=PROSTOR.TIP_PROSTOR_ID;ORDER BY STATUS_PROSTOR,PROSTOR_ID;AND PROSTOR_ID LIKE ''$%'' ORDER BY STATUS_PROSTOR,PROSTOR_ID'],
                Rezultat);
  end;

  if OK then begin
     Soba   :=Rezultat[0];
     Tip    :=Rezultat[1];
     result :=True;
  end else begin
     Soba   :=0;
     Tip    :=0;
     result :=False;
  end;
end;

Function ListaSobTipa(obrat,vrsta,tip:integer;var Soba,status:integer):Boolean;
var Rezultat:Variant;
    OK : boolean;
begin
  if PrnOznakaSobe_prm then
    OK := izbira('Sobe','Soba;Status',Database_ime,
           ['Oznaka=SELECT substr(PROSTOR.OZNAKA,1,8) Oznaka, PROSTOR.PROSTOR_ID Soba, PROSTOR.TIP_PROSTOR_ID Tip, TIP_PROSTOR.NAZIV Nazivtipa, '+'DECODE(PROSTOR.STATUS_PROSTOR,''0'','''+Prosta_Stat_str+''',''1'','''+Zased_Stat_str+''',''2'','''+Neocis_Stat_str+''',''3'','''+Neupor_Stat_str+''',''---'') Zasedenost, PROSTOR.OPIS_LEGE Lega, PROSTOR.OPREMA Oprema, PROSTOR.STATUS_PROSTOR Status FROM PROSTOR, TIP_PROSTOR WHERE PROSTOR.OBRAT_ID='+IntToStr(Obrat)+' AND PROSTOR.VRSTA_PROSTORA='+inttostr(vrsta)+' AND PROSTOR.TIP_PROSTOR_ID='+IntToStr(Tip)+' AND TIP_PROSTOR.VRSTA_PROSTORA=PROSTOR.VRSTA_PROSTORA AND TIP_PROSTOR.TIP_PROSTOR_ID=PROSTOR.TIP_PROSTOR_ID;ORDER BY PROSTOR.OZNAKA;AND PROSTOR.OZNAKA LIKE ''$%'' ORDER BY PROSTOR.OZNAKA',
            'Soba=SELECT PROSTOR.PROSTOR_ID Soba, substr(PROSTOR.OZNAKA,1,8) Oznaka, PROSTOR.TIP_PROSTOR_ID Tip, TIP_PROSTOR.NAZIV Nazivtipa, '+'DECODE(PROSTOR.STATUS_PROSTOR,''0'','''+Prosta_Stat_str+''',''1'','''+Zased_Stat_str+''',''2'','''+Neocis_Stat_str+''',''3'','''+Neupor_Stat_str+''',''---'') Zasedenost, PROSTOR.OPIS_LEGE Lega, PROSTOR.OPREMA Oprema, PROSTOR.STATUS_PROSTOR Status FROM PROSTOR, TIP_PROSTOR WHERE PROSTOR.OBRAT_ID='+IntToStr(Obrat)+' AND PROSTOR.VRSTA_PROSTORA='+inttostr(vrsta)+' AND PROSTOR.TIP_PROSTOR_ID='+IntToStr(Tip)+' AND TIP_PROSTOR.VRSTA_PROSTORA=PROSTOR.VRSTA_PROSTORA AND TIP_PROSTOR.TIP_PROSTOR_ID=PROSTOR.TIP_PROSTOR_ID;ORDER BY PROSTOR.PROSTOR_ID;AND PROSTOR.PROSTOR_ID LIKE ''$%'' ORDER BY PROSTOR.PROSTOR_ID',
            'Oznaka stat.=SELECT substr(PROSTOR.OZNAKA,1,8) Oznaka, PROSTOR.PROSTOR_ID Soba, PROSTOR.TIP_PROSTOR_ID Tip, TIP_PROSTOR.NAZIV Nazivtipa, '+'DECODE(PROSTOR.STATUS_PROSTOR,''0'','''+Prosta_Stat_str+''',''1'','''+Zased_Stat_str+''',''2'','''+Neocis_Stat_str+''',''3'','''+Neupor_Stat_str+''',''---'') Zasedenost, PROSTOR.OPIS_LEGE Lega, PROSTOR.OPREMA Oprema, PROSTOR.STATUS_PROSTOR Status FROM PROSTOR, TIP_PROSTOR WHERE PROSTOR.OBRAT_ID='+IntToStr(Obrat)+' AND PROSTOR.VRSTA_PROSTORA='+inttostr(vrsta)+' AND PROSTOR.TIP_PROSTOR_ID='+IntToStr(Tip)+' AND TIP_PROSTOR.VRSTA_PROSTORA=PROSTOR.VRSTA_PROSTORA AND TIP_PROSTOR.TIP_PROSTOR_ID=PROSTOR.TIP_PROSTOR_ID;ORDER BY PROSTOR.STATUS_PROSTOR,PROSTOR.OZNAKA;AND PROSTOR.OZNAKA LIKE ''$%'' ORDER BY PROSTOR.STATUS_PROSTOR,PROSTOR.OZNAKA',
            'Soba stat.=SELECT PROSTOR.PROSTOR_ID Soba, substr(PROSTOR.OZNAKA,1,8) Oznaka, PROSTOR.TIP_PROSTOR_ID Tip, TIP_PROSTOR.NAZIV Nazivtipa, '+'DECODE(PROSTOR.STATUS_PROSTOR,''0'','''+Prosta_Stat_str+''',''1'','''+Zased_Stat_str+''',''2'','''+Neocis_Stat_str+''',''3'','''+Neupor_Stat_str+''',''---'') Zasedenost, PROSTOR.OPIS_LEGE Lega, PROSTOR.OPREMA Oprema, PROSTOR.STATUS_PROSTOR Status FROM PROSTOR, TIP_PROSTOR WHERE PROSTOR.OBRAT_ID='+IntToStr(Obrat)+' AND PROSTOR.VRSTA_PROSTORA='+inttostr(vrsta)+' AND PROSTOR.TIP_PROSTOR_ID='+IntToStr(Tip)+' AND TIP_PROSTOR.VRSTA_PROSTORA=PROSTOR.VRSTA_PROSTORA AND TIP_PROSTOR.TIP_PROSTOR_ID=PROSTOR.TIP_PROSTOR_ID;ORDER BY PROSTOR.STATUS_PROSTOR,PROSTOR.PROSTOR_ID;AND PROSTOR.PROSTOR_ID LIKE ''$%'' ORDER BY PROSTOR.STATUS_PROSTOR,PROSTOR.PROSTOR_ID'],
            Rezultat)
  else
    OK := izbira('Sobe','Soba;Status',Database_ime,
           ['Soba=SELECT PROSTOR.PROSTOR_ID Soba, PROSTOR.TIP_PROSTOR_ID Tip, TIP_PROSTOR.NAZIV Nazivtipa, '+'DECODE(PROSTOR.STATUS_PROSTOR,''0'','''+Prosta_Stat_str+''',''1'','''+Zased_Stat_str+''',''2'','''+Neocis_Stat_str+''',''3'','''+Neupor_Stat_str+''',''---'') Zasedenost, PROSTOR.OPIS_LEGE Lega, PROSTOR.OPREMA Oprema, PROSTOR.STATUS_PROSTOR Status FROM PROSTOR, TIP_PROSTOR WHERE PROSTOR.OBRAT_ID='+IntToStr(Obrat)+' AND PROSTOR.VRSTA_PROSTORA='+inttostr(vrsta)+' AND PROSTOR.TIP_PROSTOR_ID='+IntToStr(Tip)+' AND TIP_PROSTOR.VRSTA_PROSTORA=PROSTOR.VRSTA_PROSTORA AND TIP_PROSTOR.TIP_PROSTOR_ID=PROSTOR.TIP_PROSTOR_ID;ORDER BY PROSTOR.PROSTOR_ID;AND PROSTOR.PROSTOR_ID LIKE ''$%'' ORDER BY PROSTOR.PROSTOR_ID',
            'Soba stat.=SELECT PROSTOR.PROSTOR_ID Soba, PROSTOR.TIP_PROSTOR_ID Tip, TIP_PROSTOR.NAZIV Nazivtipa, '+'DECODE(PROSTOR.STATUS_PROSTOR,''0'','''+Prosta_Stat_str+''',''1'','''+Zased_Stat_str+''',''2'','''+Neocis_Stat_str+''',''3'','''+Neupor_Stat_str+''',''---'') Zasedenost, PROSTOR.OPIS_LEGE Lega, PROSTOR.OPREMA Oprema, PROSTOR.STATUS_PROSTOR Status FROM PROSTOR, TIP_PROSTOR WHERE PROSTOR.OBRAT_ID='+IntToStr(Obrat)+' AND PROSTOR.VRSTA_PROSTORA='+inttostr(vrsta)+' AND PROSTOR.TIP_PROSTOR_ID='+IntToStr(Tip)+' AND TIP_PROSTOR.VRSTA_PROSTORA=PROSTOR.VRSTA_PROSTORA AND TIP_PROSTOR.TIP_PROSTOR_ID=PROSTOR.TIP_PROSTOR_ID;ORDER BY PROSTOR.STATUS_PROSTOR,PROSTOR.PROSTOR_ID;AND PROSTOR.PROSTOR_ID LIKE ''$%'' ORDER BY PROSTOR.STATUS_PROSTOR,PROSTOR.PROSTOR_ID'],
            Rezultat);


  if OK then begin
     Soba   :=Rezultat[0];
     Status :=Rezultat[1];
     result :=True;
  end else begin
     Soba   :=0;
     Status :=0;
     result :=False;
  end;
end;

Function ListaVsehRezervacij(obrat:integer;var rezervacija,skupina:integer;var naziv:string):boolean;
var Rezultat:Variant;
  Stavek : string;
begin
  Stavek := 'SELECT * FROM (SELECT distinct REZERVACIJA.REZERVACIJA_ID Rezervac, '+
                   'decode(nvl(REZERVACIJA.NAZIV_OSEBA,''''),'''',SUBSTR(REZERV_DOLOCILA.NAZIV_OSEBA,1,30),SUBSTR(REZERVACIJA.NAZIV_OSEBA,1,30)) Oseba, '+
                   'REZERVACIJA.PARTNER_ID as Skupina, SUBSTR(PARTNER.NAZIV,1,30) Naziv, REZERVACIJA.POGODBA_ID as POGODBA, POGODBA.KON_OSEBA as OPIS, '+
                   'SUBSTR(PLACNIK.NAZIV,1,30) as PLACNIK, REZERV_DOLOCILA.DATUM_ZAC Od, REZERV_DOLOCILA.DATUM_KON Do,STR_MESTO.NAZIV Hotel '+
//            'FROM REZERVACIJA,REZERV_DOLOCILA,PARTNER,POGODBA,PARTNER PLACNIK, STR_MESTO '+
            'FROM REZERVACIJA LEFT OUTER JOIN PARTNER PLACNIK ON REZERVACIJA.NAR_PARTNER_ID=PLACNIK.PARTNER_ID '+
                            ' LEFT OUTER JOIN POGODBA ON REZERVACIJA.POGODBA_ID=POGODBA.POGODBA_ID '+
                            ' LEFT OUTER JOIN PARTNER ON REZERVACIJA.PARTNER_ID=PARTNER.PARTNER_ID '+
               ' ,REZERV_DOLOCILA, STR_MESTO '+
            'WHERE REZERV_DOLOCILA.OBRAT_ID = STR_MESTO.STR_MESTO_ID '+
//             ' AND REZERVACIJA.NAR_PARTNER_ID = PLACNIK.PARTNER_ID(+) '+
//             ' AND REZERVACIJA.POGODBA_ID = POGODBA.POGODBA_ID(+) '+
//             ' AND REZERVACIJA.PARTNER_ID = PARTNER.PARTNER_ID(+) '+
             ' AND REZERVACIJA.REZERVACIJA_ID = REZERV_DOLOCILA.REZERVACIJA_ID '+
             ' AND nvl(REZERV_DOLOCILA.STATUS,' +#39+' '+#39+ ') <> '+#39+'S'+#39+
             ' AND REZERV_DOLOCILA.DATUM_KON>='+FormatSQLDate(date)+') T ';


  if izbira('Rezervacije','Rezervac;Oseba;Skupina',Database_ime,
           ['Oseba='+Stavek+';ORDER BY OSEBA;WHERE OSEBA LIKE ''$%'' ORDER BY OSEBA',
            'Tekst='+Stavek+';ORDER BY OSEBA;WHERE OSEBA LIKE ''%$%'' ORDER BY OSEBA',
            'Rezerv='+Stavek+';ORDER BY REZERVAC;WHERE REZERVAC LIKE ''%$%'' ORDER BY REZERVAC',
            'Datum='+Stavek+';ORDER BY OD;WHERE OSEBA LIKE ''$%'' ORDER BY OD'],
            Rezultat) then begin
    rezervacija:=Rezultat[0];
    naziv := Rezultat[1];
    skupina:= Rezultat[2];
    Result:=True;
  end else begin
    rezervacija:=0;
    naziv := '';
    skupina:= 0;
    Result:=False;
  end;
end;

Function ListaRezervacij_group(obrat,TipG,Part,Pog,Rez:integer; Datum:TDateTime; var rezervacija,dolocilo:integer):boolean;
var Rezultat:Variant;
  Stavek : string;
begin
// Igor 27.03.2013 >> ok
  if TipG < 100 then
    Stavek := 'select REZERV_DOLOCILA.REZERVACIJA_ID Rezervac, REZERV_DOLOCILA.DOLOCILO_ID Dolocilo, '+
                     'decode(REZERVACIJA.STATUS,''N'',''Nepot'',''P'',''Pot'',''A'',''Pog'',''R'',''Avans'',''T'',''V teku'',''I'',''Info'','+
                                               '''O'',''Opcija'',''U'',''Ponud'',''V'',''S_opcija'',''W'',''N_ponud'',''X'',''X_povp'',''Z'',''NAPOT'',REZERVACIJA.STATUS) as STATUS, '+
                     'decode(nvl(REZERVACIJA.NAZIV_OSEBA,''''),'''',SUBSTR(REZERV_DOLOCILA.NAZIV_OSEBA,1,30),SUBSTR(REZERVACIJA.NAZIV_OSEBA,1,30)) Oseba, '+
                     'REZERVACIJA.PARTNER_ID as Skupina, SUBSTR(PARTNER.NAZIV,1,30) Naziv, '+
                     'REZERVACIJA.POGODBA_ID as POGODBA, POGODBA.KON_OSEBA as OPIS, '+
                     'REZERV_DOLOCILA.DATUM_ZAC Od, REZERV_DOLOCILA.DATUM_KON Do, '+
                     'TIP_PROSTOR.NAZIV Tip_prostora, '+
                     'SUBSTR(cast(REZERV_DOLOCILA.KOLIKO_SOB as varchar2(6)), 1,6) as SOB, '+
                     'SUBSTR(cast(REZERV_DOLOCILA.KOLIKO_OSEB as varchar2(6)) || '+
                        'case when coalesce(REZERV_DOLOCILA.KOLIKO_OTROK,0) + coalesce(REZERV_DOLOCILA.KOLIKO_OTROK_1,0) + coalesce(REZERV_DOLOCILA.KOLIKO_OTROK_2,0) <> 0 '+
                        ' then ''(''||cast(coalesce(REZERV_DOLOCILA.KOLIKO_OTROK,0) + coalesce(REZERV_DOLOCILA.KOLIKO_OTROK_1,0) + coalesce(REZERV_DOLOCILA.KOLIKO_OTROK_2,0) as varchar2(6))||'')'''+
                        ' else '''' end, 1,6) OSEB,'+
                     'TIP_GOST.NAZIV as TIP_GOSTA, STR_MESTO.NAZIV Hotel '+
               ' from REZERV_DOLOCILA, REZERVACIJA, PARTNER, POGODBA, STR_MESTO, TIP_GOST, TIP_PROSTOR '+
  //             ' from REZERV_DOLOCILA,REZERVACIJA,PARTNER,POGODBA,PARTNER PLACNIK, STR_MESTO, TIP_GOST '+
              ' where REZERV_DOLOCILA.OBRAT_ID = STR_MESTO.STR_MESTO_ID '+
  //              ' AND REZERVACIJA.NAR_PARTNER_ID = PLACNIK.PARTNER_ID(+) '+
                ' AND REZERVACIJA.POGODBA_ID = POGODBA.POGODBA_ID(+) '+
                ' AND REZERVACIJA.PARTNER_ID = PARTNER.PARTNER_ID(+) '+
                ' AND REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID '+
                ' and REZERV_DOLOCILA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+) '+
                ' and nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = TIP_PROSTOR.VRSTA_PROSTORA '+
                ' and REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID '+
                ' and nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = 0 '+
                ' and nvl(REZERV_DOLOCILA.STATUS,'' '') <> ''S'''+
                ' and (nvl(REZERVACIJA.REZERVACIJA_ID,0) = '+IntToStr(Rez)+' OR 0 = '+IntToStr(Rez)+') '+
                ' and (nvl(REZERVACIJA.POGODBA_ID,0) = '+IntToStr(Pog)+' OR 0 = '+IntToStr(Pog)+') '+
                ' and (nvl(REZERV_DOLOCILA.PARTNER_ID,0) = '+IntToStr(Part)+' OR 0 = '+IntToStr(Part)+') '+
//                ' and (nvl(REZERVACIJA.PARTNER_ID,0) = '+IntToStr(Part)+' OR 0 = '+IntToStr(Part)+') '+
                ' and (nvl(TIP_GOST.SORT_ID,0) = '+IntToStr(TipG)+' OR 0 = '+IntToStr(TipG)+') '+
                ' and REZERV_DOLOCILA.OBRAT_ID = '+IntToStr(obrat)+
                ' and REZERV_DOLOCILA.DATUM_KON > '+FormatSQLDate(datum)+
                ' and REZERV_DOLOCILA.DATUM_ZAC <= '+FormatSQLDate(datum)
  else
    Stavek := 'select REZERV_DOLOCILA.REZERVACIJA_ID Rezervac, REZERV_DOLOCILA.DOLOCILO_ID Dolocilo, '+
                     'decode(REZERVACIJA.STATUS,''N'',''Nepot'',''P'',''Pot'',''A'',''Pog'',''R'',''Avans'',''T'',''V teku'',''I'',''Info'','+
                                               '''O'',''Opcija'',''U'',''Ponud'',''V'',''S_opcija'',''W'',''N_ponud'',''X'',''X_povp'',''Z'',''NAPOT'',REZERVACIJA.STATUS) as STATUS, '+
                     'decode(nvl(REZERVACIJA.NAZIV_OSEBA,''''),'''',SUBSTR(REZERV_DOLOCILA.NAZIV_OSEBA,1,30),SUBSTR(REZERVACIJA.NAZIV_OSEBA,1,30)) Oseba, '+
                     'REZERVACIJA.PARTNER_ID as Skupina, SUBSTR(PARTNER.NAZIV,1,30) Naziv, '+
                     'REZERVACIJA.POGODBA_ID as POGODBA, POGODBA.KON_OSEBA as OPIS, '+
                     'REZERV_DOLOCILA.DATUM_ZAC Od, REZERV_DOLOCILA.DATUM_KON Do, '+
                     'TIP_PROSTOR.NAZIV Tip_prostora, '+
                     'SUBSTR(cast(REZERV_DOLOCILA.KOLIKO_SOB as varchar2(6)), 1,6) as SOB, '+
                     'SUBSTR(cast(REZERV_DOLOCILA.KOLIKO_OSEB as varchar2(6)) || '+
                        'case when coalesce(REZERV_DOLOCILA.KOLIKO_OTROK,0) + coalesce(REZERV_DOLOCILA.KOLIKO_OTROK_1,0) + coalesce(REZERV_DOLOCILA.KOLIKO_OTROK_2,0) <> 0 '+
                        ' then ''(''||cast(coalesce(REZERV_DOLOCILA.KOLIKO_OTROK,0) + coalesce(REZERV_DOLOCILA.KOLIKO_OTROK_1,0) + coalesce(REZERV_DOLOCILA.KOLIKO_OTROK_2,0) as varchar2(6))||'')'''+
                        ' else '''' end, 1,6) OSEB,'+
                     'TIP_GOST.NAZIV as TIP_GOSTA, STR_MESTO.NAZIV Hotel '+
               ' from REZERV_DOLOCILA, REZERVACIJA, PARTNER, POGODBA, STR_MESTO, TIP_GOST, TIP_PROSTOR '+
  //             ' from REZERV_DOLOCILA,REZERVACIJA,PARTNER,POGODBA,PARTNER PLACNIK, STR_MESTO, TIP_GOST '+
              ' where REZERV_DOLOCILA.OBRAT_ID = STR_MESTO.STR_MESTO_ID '+
  //              ' AND REZERVACIJA.NAR_PARTNER_ID = PLACNIK.PARTNER_ID(+) '+
                ' AND REZERVACIJA.POGODBA_ID = POGODBA.POGODBA_ID(+) '+
                ' AND REZERVACIJA.PARTNER_ID = PARTNER.PARTNER_ID(+) '+
                ' AND REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID '+
                ' and REZERV_DOLOCILA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+) '+
                ' and nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = TIP_PROSTOR.VRSTA_PROSTORA '+
                ' and REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID '+
                ' and nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = 1 '+
                ' and nvl(REZERV_DOLOCILA.STATUS,'' '') <> ''S'''+
                ' and (nvl(REZERVACIJA.REZERVACIJA_ID,0) = '+IntToStr(Rez)+' OR 0 = '+IntToStr(Rez)+') '+
                ' and (nvl(REZERVACIJA.POGODBA_ID,0) = '+IntToStr(Pog)+' OR 0 = '+IntToStr(Pog)+') '+
                ' and (nvl(REZERV_DOLOCILA.PARTNER_ID,0) = '+IntToStr(Part)+' OR 0 = '+IntToStr(Part)+') '+
//                ' and (nvl(REZERVACIJA.PARTNER_ID,0) = '+IntToStr(Part)+' OR 0 = '+IntToStr(Part)+') '+
//                ' and (nvl(TIP_GOST.SORT_ID,0) = '+IntToStr(TipG)+' OR 0 = '+IntToStr(TipG)+') '+
                ' and REZERV_DOLOCILA.OBRAT_ID = '+IntToStr(obrat)+
                ' and REZERV_DOLOCILA.DATUM_KON > '+FormatSQLDate(datum)+
                ' and REZERV_DOLOCILA.DATUM_ZAC <= '+FormatSQLDate(datum);

// Igor 27.03.2013 <<

  if izbira('Rezervacije','Rezervac;Dolocilo',Database_ime,
           ['Rezerv='+Stavek+';ORDER BY REZERVAC desc;WHERE REZERVAC LIKE ''%$%'' ORDER BY REZERVAC desc',
            'Oseba='+Stavek+';ORDER BY OSEBA;WHERE OSEBA LIKE ''$%'' ORDER BY OSEBA',
            'Tekst='+Stavek+';ORDER BY OSEBA;WHERE OSEBA LIKE ''%$%'' ORDER BY OSEBA',
            'Datum='+Stavek+';ORDER BY OD;WHERE OSEBA LIKE ''$%'' ORDER BY OD'],
            Rezultat) then begin
    rezervacija:=Rezultat[0];
    dolocilo := Rezultat[1];
    Result:=True;
  end else begin
    rezervacija:=0;
    dolocilo := 0;
    Result:=False;
  end;
end;


Function ListaRezervacij_Avans(id,obrat:integer;var rezervacija,pozicija,partner_id:integer; var Oseba:string):boolean;
var Rezultat:Variant;
  Stavek : string;
  OK : boolean;
begin

{
SELECT R.REZERVACIJA_ID Rezervac, R.OSEBA, R.SKUPINA, R.OD, R.DO, R.OSTANE_SOB, R.OSTANE_OSEB,
       P.TIP_PLACILO, P.ZNESEK, P.OZNAKA, P.POZICIJA Pozicija
FROM
(
SELECT distinct REZERVACIJA.REZERVACIJA_ID,
       CASE ISNULL(REZERVACIJA.NAZIV_OSEBA,'') WHEN ''  THEN SUBSTRING(REZERV_DOLOCILA.NAZIV_OSEBA,1,30)  ELSE SUBSTRING(REZERVACIJA.NAZIV_OSEBA,1,30) END  Oseba,
       SUBSTRING(PARTNER.NAZIV,1,30) Skupina,
       REZERV_DOLOCILA.DATUM_ZAC Od, REZERV_DOLOCILA.DATUM_KON Do,
       REZERV_DOLOCILA.KOLIKO_SOB,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB,
       REZERV_DOLOCILA.KOLIKO_SOB - ROUND(REZERV_DOLOCILA.KORISTI_OSEB / (REZERV_DOLOCILA.KOLIKO_OSEB / REZERV_DOLOCILA.KOLIKO_SOB),0)  Ostane_sob,
       REZERV_DOLOCILA.KOLIKO_OSEB - REZERV_DOLOCILA.KORISTI_OSEB Ostane_oseb
FROM   REZERVACIJA LEFT OUTER JOIN PARTNER on REZERVACIJA.PARTNER_ID = PARTNER.PARTNER_ID,
       REZERV_DOLOCILA
WHERE REZERVACIJA.REZERVACIJA_ID = REZERV_DOLOCILA.REZERVACIJA_ID
  AND ISNULL(REZERV_DOLOCILA.STATUS,' ') <> 'S'
  AND REZERV_DOLOCILA.OBRAT_ID = '+IntToStr(obrat)+
) R LEFT OUTER JOIN
( select RACUNI_PLACILA.REZERVACIJA_ID, RACUNI_PLACILA.RACUN_ID, RACUNI_PLACILA.POZICIJA,
        PLACILO.TIP_PLACILO, RACUNI_PLACILA.DEVIZNI_ZNESEK as ZNESEK, VALUTA.OZNAKA
 from RACUNI_PLACILA, PLACILO, VALUTA
 where RACUNI_PLACILA.TIP_PLACILO_ID = PLACILO.TIP_PLACILO_ID
   and RACUNI_PLACILA.VALUTA_ID = VALUTA.VALUTA_ID
   and ISNULL(RACUNI_PLACILA.STATUS,0) <> 3
   and ISNULL(RACUNI_PLACILA.REZERVACIJA_ID,0) <> 0
) P ON R.REZERVACIJA_ID=P.REZERVACIJA_ID AND ISNULL(P.RACUN_ID,0) = 0
where
}

  Stavek :=
   'SELECT R.REZERVACIJA_ID Rezervac, R.OSEBA, R.SKUPINA, R.OD, R.DO, R.OSTANE_SOB, R.OSTANE_OSEB, '+
          'P.TIP_PLACILO, P.ZNESEK, P.OZNAKA, P.POZICIJA Pozicija, R.PARTNER_ID Partner '+
   'FROM ( '+
     'SELECT distinct REZERVACIJA.REZERVACIJA_ID, REZERVACIJA.PARTNER_ID, '+
                     'decode(nvl(REZERVACIJA.NAZIV_OSEBA,''''),'''',SUBSTR(REZERV_DOLOCILA.NAZIV_OSEBA,1,30),SUBSTR(REZERVACIJA.NAZIV_OSEBA,1,30)) Oseba, '+
                     'SUBSTR(PARTNER.NAZIV,1,30) Skupina,REZERV_DOLOCILA.DATUM_ZAC Od, REZERV_DOLOCILA.DATUM_KON Do, '+
                     'REZERV_DOLOCILA.KOLIKO_SOB,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB, '+
                     'REZERV_DOLOCILA.KOLIKO_SOB - Round(REZERV_DOLOCILA.KORISTI_OSEB / (REZERV_DOLOCILA.KOLIKO_OSEB / REZERV_DOLOCILA.KOLIKO_SOB)) Ostane_sob, '+
                     'REZERV_DOLOCILA.KOLIKO_OSEB - REZERV_DOLOCILA.KORISTI_OSEB Ostane_oseb '+
    ' FROM REZERVACIJA,REZERV_DOLOCILA,PARTNER '+
    ' WHERE REZERVACIJA.PARTNER_ID = PARTNER.PARTNER_ID(+) '+
      ' AND REZERVACIJA.REZERVACIJA_ID = REZERV_DOLOCILA.REZERVACIJA_ID '+
      ' AND nvl(REZERV_DOLOCILA.STATUS,' +#39+' '+#39+ ') <> '+#39+'S'+#39+
      ' AND REZERV_DOLOCILA.OBRAT_ID = '+IntToStr(obrat)+
    ' ) R, '+
    '(select RACUNI_PLACILA.REZERVACIJA_ID, RACUNI_PLACILA.RACUN_ID, RACUNI_PLACILA.POZICIJA, '+
            'PLACILO.TIP_PLACILO, RACUNI_PLACILA.DEVIZNI_ZNESEK as ZNESEK, VALUTA.OZNAKA '+
      ' from RACUNI_PLACILA, PLACILO, VALUTA '+
     ' where RACUNI_PLACILA.TIP_PLACILO_ID = PLACILO.TIP_PLACILO_ID '+
       ' and RACUNI_PLACILA.VALUTA_ID = VALUTA.VALUTA_ID '+
       ' and nvl(RACUNI_PLACILA.STATUS,0) <> 3 '+
       ' and nvl(RACUNI_PLACILA.RACUN_ID,0) = 0 '+
       ' and nvl(RACUNI_PLACILA.REZERVACIJA_ID,0) <> 0) P '+
   ' where R.REZERVACIJA_ID = P.REZERVACIJA_ID(+) ';//+
    // ' AND nvl(P.RACUN_ID,0) = 0 ';


  if id=1 then
    OK := izbira('Rezervacije','Rezervac;Pozicija;Oseba;Partner',Database_ime,
           ['Non Show (Oseba)='+Stavek+ ' AND R.DO<='+FormatSQLDate(date)+' AND R.DO>='+FormatSQLDate(date-30)+' AND R.OSTANE_OSEB > 0 ;ORDER BY OSEBA;AND OSEBA LIKE ''$%'' ORDER BY OSEBA',
            'Non Show (+Oseba)='+Stavek+' AND R.DO<='+FormatSQLDate(date)+' AND R.OSTANE_OSEB > 0 ;ORDER BY OSEBA;AND OSEBA LIKE ''$%'' ORDER BY OSEBA',
            'Non Show (Rez)='+Stavek+   ' AND R.DO<='+FormatSQLDate(date)+' AND R.DO>='+FormatSQLDate(date-30)+' AND R.OSTANE_OSEB > 0 ;ORDER BY R.REZERVACIJA_ID;AND R.REZERVACIJA_ID LIKE ''%$%'' ORDER BY R.REZERVACIJA_ID',
            'Non Show (+Rez)='+Stavek+  ' AND R.DO<='+FormatSQLDate(date)+' AND R.OSTANE_OSEB > 0 ;ORDER BY R.REZERVACIJA_ID;AND R.REZERVACIJA_ID LIKE ''%$%'' ORDER BY R.REZERVACIJA_ID',
            'Oseba='+Stavek+    ' AND R.DO>='+FormatSQLDate(date)+';ORDER BY OSEBA;AND OSEBA LIKE ''$%'' ORDER BY OSEBA',
            'Oseba + ='+Stavek+ ' AND R.DO>='+FormatSQLDate(date)+' AND R.DO>='+FormatSQLDate(date-30)+';ORDER BY OSEBA;AND OSEBA LIKE ''$%'' ORDER BY OSEBA',
            'Rezerv='+Stavek+   ' AND R.DO>='+FormatSQLDate(date)+';ORDER BY R.REZERVACIJA_ID;AND R.REZERVACIJA_ID LIKE ''%$%'' ORDER BY R.REZERVACIJA_ID',
            'Rezerv + ='+Stavek+' AND R.DO>='+FormatSQLDate(date)+' AND R.DO>='+FormatSQLDate(date-30)+';ORDER BY R.REZERVACIJA_ID;AND R.REZERVACIJA_ID LIKE ''%$%'' ORDER BY R.REZERVACIJA_ID'],
            Rezultat)
  else
    OK := izbira('Rezervacije','Rezervac;Pozicija;Oseba;Partner',Database_ime,
           ['Oseba='+Stavek+    ' AND R.DO>='+FormatSQLDate(date)+';ORDER BY OSEBA;AND OSEBA LIKE ''$%'' ORDER BY OSEBA',
            'Oseba + ='+Stavek+ ' AND R.DO>='+FormatSQLDate(date)+' AND R.DO>='+FormatSQLDate(date-30)+';ORDER BY OSEBA;AND OSEBA LIKE ''$%'' ORDER BY OSEBA',
            'Rezerv='+Stavek+   ' AND R.DO>='+FormatSQLDate(date)+';ORDER BY R.REZERVACIJA_ID;AND R.REZERVACIJA_ID LIKE ''%$%'' ORDER BY R.REZERVACIJA_ID',
            'Rezerv + ='+Stavek+' AND R.DO>='+FormatSQLDate(date)+' AND R.DO>='+FormatSQLDate(date-30)+';ORDER BY R.REZERVACIJA_ID;AND R.REZERVACIJA_ID LIKE ''%$%'' ORDER BY R.REZERVACIJA_ID',
            'Non Show (Oseba)='+Stavek+ ' AND R.DO<='+FormatSQLDate(date)+' AND R.DO>='+FormatSQLDate(date-30)+' AND R.OSTANE_OSEB > 0 ;ORDER BY OSEBA;AND OSEBA LIKE ''$%'' ORDER BY OSEBA',
            'Non Show (+Oseba)='+Stavek+' AND R.DO<='+FormatSQLDate(date)+' AND R.OSTANE_OSEB > 0 ;ORDER BY OSEBA;AND OSEBA LIKE ''$%'' ORDER BY OSEBA',
            'Non Show (Rez)='+Stavek+   ' AND R.DO<='+FormatSQLDate(date)+' AND R.DO>='+FormatSQLDate(date-30)+' AND R.OSTANE_OSEB > 0 ;ORDER BY R.REZERVACIJA_ID;AND R.REZERVACIJA_ID LIKE ''%$%'' ORDER BY R.REZERVACIJA_ID',
            'Non Show (+Rez)='+Stavek+  ' AND R.DO<='+FormatSQLDate(date)+' AND R.OSTANE_OSEB > 0 ;ORDER BY R.REZERVACIJA_ID;AND R.REZERVACIJA_ID LIKE ''%$%'' ORDER BY R.REZERVACIJA_ID'],
            Rezultat);

  if OK then begin
    rezervacija:=Rezultat[0];
    pozicija:=Rezultat[1];
    Oseba:=Rezultat[2];
    partner_id:=Rezultat[3];
    Result:=True;
  end else begin
    rezervacija:=0;
    pozicija:=0;
    Oseba:='';
    partner_id:=0;
    Result:=False;
  end;
end;

Function ListaRacun_Avansi(var Avans_id:integer; var VR : Double):boolean;
var Rezultat:Variant;
begin
  if izbira('Avansi','ID;Znesek',Database_ime,
           ['Oseba=select NAZIV_GOST, RACUN_ID, DATUM, SALDO ZNESEK, SKLICNASTEVILKO SKLIC, RACUN_AVANSI_ID ID from RACUN_AVANSIGL where NAMEN=1 and SALDO>0;order by NAZIV_GOST;and NAZIV_GOST LIKE ''$%'' ORDER BY NAZIV_GOST',
            'Tekst=select NAZIV_GOST, RACUN_ID, DATUM, SALDO ZNESEK, SKLICNASTEVILKO SKLIC, RACUN_AVANSI_ID ID from RACUN_AVANSIGL where NAMEN=1 and SALDO>0;order by NAZIV_GOST;and NAZIV_GOST LIKE ''%$%'' ORDER BY NAZIV_GOST',
            'Datum=select NAZIV_GOST, RACUN_ID, DATUM, SALDO ZNESEK, SKLICNASTEVILKO SKLIC, RACUN_AVANSI_ID ID from RACUN_AVANSIGL where NAMEN=1 and SALDO>0;order by DATUM,NAZIV_GOST;and to_char(DATUM,''dd.mm.yyyy'') LIKE ''%$%'' ORDER BY DATUM,NAZIV_GOST'],
            Rezultat) then begin
    Avans_id:=Rezultat[0];
    VR:=Rezultat[1];
    Result:=True;
  end else begin
    Avans_id:=0;
    VR:=0;
    Result:=False;
  end;
end;

Function ListaVsehDolocil(obrat:integer;var rezervacija,dolocilo:integer;var status:string):boolean;
var Rezultat:Variant;
begin
  if izbira('Rezervacije','Rezervac;Dolocilo;Status',Database_ime,
           ['Oseba=SELECT REZERVACIJA_ID Rezervac, DOLOCILO_ID Dolocilo, SUBSTR(NAZIV_OSEBA,1,30) Oseba, DATUM_ZAC Od, DATUM_KON Do, SUBSTR(TIP_PROSTOR.NAZIV,1,20) Tip, KOLIKO_SOB Sobe, KOLIKO_OSEB Osebe, KORISTI_OSEB Koristi, OPOMBA Opomba, STATUS Status '+
                   'FROM REZERV_DOLOCILA,TIP_PROSTOR WHERE REZERV_DOLOCILA.TIP_PROSTORA=TIP_PROSTOR.TIP_PROSTOR_ID AND OBRAT_ID='+IntToStr(Obrat)+' AND DATUM_ZAC>='+FormatSQLDate(date)+';ORDER BY NAZIV_OSEBA;AND NAZIV_OSEBA LIKE ''$%'' ORDER BY NAZIV_OSEBA',
            'Tekst=SELECT REZERVACIJA_ID Rezervac, DOLOCILO_ID Dolocilo, SUBSTR(NAZIV_OSEBA,1,30) Oseba, DATUM_ZAC Od, DATUM_KON Do, SUBSTR(TIP_PROSTOR.NAZIV,1,20) Tip, KOLIKO_SOB Sobe, KOLIKO_OSEB Osebe, KORISTI_OSEB Koristi, OPOMBA Opomba, STATUS Status '+
                  'FROM REZERV_DOLOCILA,TIP_PROSTOR WHERE REZERV_DOLOCILA.TIP_PROSTORA=TIP_PROSTOR.TIP_PROSTOR_ID AND OBRAT_ID='+IntToStr(Obrat)+' AND DATUM_ZAC>='+FormatSQLDate(date)+';ORDER BY NAZIV_OSEBA;AND NAZIV_OSEBA LIKE ''%$%'' ORDER BY NAZIV_OSEBA',
            'Datum=SELECT REZERVACIJA_ID Rezervac, DOLOCILO_ID Dolocilo, SUBSTR(NAZIV_OSEBA,1,30) Oseba, DATUM_ZAC Od, DATUM_KON Do, SUBSTR(TIP_PROSTOR.NAZIV,1,20) Tip, KOLIKO_SOB Sobe, KOLIKO_OSEB Osebe, KORISTI_OSEB Koristi, OPOMBA Opomba, STATUS Status '+
                  'FROM REZERV_DOLOCILA,TIP_PROSTOR WHERE REZERV_DOLOCILA.TIP_PROSTORA=TIP_PROSTOR.TIP_PROSTOR_ID AND OBRAT_ID='+IntToStr(Obrat)+' AND DATUM_ZAC>='+FormatSQLDate(date)+';ORDER BY DATUM_ZAC;AND NAZIV_OSEBA LIKE ''$%'' ORDER BY DATUM_ZAC',
            'Oseba-=SELECT REZERVACIJA_ID Rezervac, DOLOCILO_ID Dolocilo, SUBSTR(NAZIV_OSEBA,1,30) Oseba, DATUM_ZAC Od, DATUM_KON Do, SUBSTR(TIP_PROSTOR.NAZIV,1,20) Tip, KOLIKO_SOB Sobe, KOLIKO_OSEB Osebe, KORISTI_OSEB Koristi, OPOMBA Opomba, STATUS Status '+
                  'FROM REZERV_DOLOCILA,TIP_PROSTOR WHERE REZERV_DOLOCILA.TIP_PROSTORA=TIP_PROSTOR.TIP_PROSTOR_ID AND OBRAT_ID='+IntToStr(Obrat)+'AND DATUM_ZAC>' +FormatSQLDate(date-5)+';ORDER BY NAZIV_OSEBA;AND NAZIV_OSEBA LIKE ''$%'' ORDER BY NAZIV_OSEBA'],
            Rezultat) then begin
    rezervacija:=Rezultat[0];
    dolocilo:=Rezultat[1];
    status:=Rezultat[2];
    Result:=True;
  end else begin
    rezervacija:=0;
    dolocilo:=0;
    status:='S';
    Result:=False;
  end;
end;

Function ListaDolocilRezervacije(obrat,rezervacija:integer;var dolocilo:integer;var status:string):boolean;
var Rezultat:Variant;
begin
  if izbira('Rezervacije','Dolocilo;Status',Database_ime,
           ['Oseba=SELECT REZERVACIJA_ID Rezervacija, DOLOCILO_ID Dolocilo, NAZIV_OSEBA Oseba, DATUM_ZAC Od, DATUM_KON Do, OPOMBA Opomba, STATUS Status FROM REZERV_DOLOCILA WHERE OBRAT_ID='+IntToStr(Obrat)+' AND REZERVACIJA_ID='+IntToStr(rezervacija)+';ORDER BY NAZIV_OSEBA;AND NAZIV_OSEBA LIKE ''$%'' ORDER BY NAZIV_OSEBA'],
            Rezultat) then begin
    dolocilo:=Rezultat[0];
    status:=Rezultat[1];
    Result:=True;
  end else begin
    dolocilo:=0;
    status:='S';
    Result:=False;
  end;
end;

Function ListaGostovSobe(obrat,soba:integer;var st_gosta:double;var naziv,naslov,kraj,rojen,opomba:string;var prijavaId:integer):Boolean;
var Rezultat:Variant;
begin
  if izbira('Gostje','Naziv;Drzava;Skupina;Prihod;Odhod;Storitev;Naslov;Kraj;Rojen;Opomba;Prijava;Gost',Database_ime,
           ['Naziv=SELECT SUBSTR(GOST.NAZIV,1,35) Naziv, DRZAVA.OZNAKA Drzava, SUBSTR(TO_CHAR(PREMESTITEV.PROSTOR_ID),1,6) Soba, SUBSTR(PARTNER.NAZIV,1,30) Skupina, TRUNC(PRIJAVA.DAT_PRI) Prihod, PRIJAVA.DAT_ODH Odhod, STORITEV.NAZIV Storitev, GOST.NAS_ULICA Naslov, '+
                   '(GOST.NAS_POSTA || '' '' || GOST.NAS_KRAJ) Kraj, SUBSTR((TO_CHAR(GOST.DAT_ROJSTVA,''DD.MM.YYYY'') || '' '' || GOST.KRAJ_ROJSTVA),1,30) Rojen, GOST.OPOMBA Opomba, PRIJAVA.PRIJAVA_ID Prijava, GOST.GOST_ID Gost  '+
            'FROM PREMESTITEV,PRIJAVA, GOST, PARTNER, DRZAVA, STORITEV '+
            'WHERE PREMESTITEV.OBRAT_ID='+IntToStr(obrat)+
            ' AND PREMESTITEV.VRSTA_STORITVE=3 AND PREMESTITEV.PRIJAVLJEN=''D'' '+
            ' AND PREMESTITEV.STATUS=''A'' AND PREMESTITEV.PROSTOR_ID='+IntToStr(soba)+
            ' AND PRIJAVA.OBRAT_ID='+IntToStr(obrat)+
            ' AND PRIJAVA.PRIJAVA_ID=PREMESTITEV.PRIJAVA_ID AND GOST.GOST_ID=PRIJAVA.GOST_ID'+
            ' AND PRIJAVA.SKUPINA_ID=PARTNER.PARTNER_ID(+)'+
            ' AND GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID(+)'+
            ' AND PREMESTITEV.STORITEV_ID = STORITEV.STORITEV_ID(+)'+
            ' AND PREMESTITEV.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+)'+
            ';ORDER BY PRIJAVA.PRIJAVA_ID;AND GOST.NAZIV LIKE ''$%'' ORDER BY PRIJAVA.PRIJAVA_ID'],
            Rezultat) then begin
     st_gosta:=Rezultat[11];
     naziv   :=Rezultat[0];
     naslov  :=Rezultat[6];
     kraj    :=Rezultat[7];
     rojen   :=Rezultat[8];
     Opomba  :=Rezultat[9];
     PrijavaId:=Rezultat[10];
     result  :=True;
  end else begin
     st_gosta:=0;
     naziv   :='';
     naslov  :='';
     kraj    :='';
     rojen   :='';
     Opomba  :='';
     PrijavaId:=0;
     result  :=False;
  end;
{f izbira('Gostje','Gost;Naziv;Naslov;Kraj;Rojen;Opomba;Prijava',Database_ime,
           ['Naziv=SELECT SUBSTR(GOST.NAZIV,1,35) Naziv, GOST.NAS_ULICA Naslov, (GOST.NAS_POSTA || '' '' || GOST.NAS_KRAJ) Kraj, SUBSTR((TO_CHAR(GOST.DAT_ROJSTVA,''DD.MM.YYYY'') || '' '' || GOST.KRAJ_ROJSTVA),1,30) Rojen, GOST.OPOMBA Opomba, '+
                         'GOST.GOST_ID Gost, PRIJAVA.PRIJAVA_ID Prijava '+
            'FROM PREMESTITEV,PRIJAVA, GOST WHERE PREMESTITEV.OBRAT_ID='+IntToStr(obrat)+
            ' AND PREMESTITEV.VRSTA_STORITVE=3 AND PREMESTITEV.PRIJAVLJEN=''D'' '+
            ' AND PREMESTITEV.STATUS=''A'' AND PREMESTITEV.PROSTOR_ID='+IntToStr(soba)+
            ' AND PRIJAVA.OBRAT_ID='+IntToStr(obrat)+
            ' AND PRIJAVA.PRIJAVA_ID=PREMESTITEV.PRIJAVA_ID AND GOST.GOST_ID=PRIJAVA.GOST_ID'+
            ';ORDER BY GOST.NAZIV;AND GOST.NAZIV LIKE ''$%'' ORDER BY GOST.NAZIV'],
            Rezultat) then begin
     st_gosta:=Rezultat[0];
     naziv   :=Rezultat[1];
     naslov  :=Rezultat[2];
     kraj    :=Rezultat[3];
     rojen   :=Rezultat[4];
     Opomba  :=Rezultat[5];
     PrijavaId:=Rezultat[6];
     result  :=True;
  end else begin
     st_gosta:=0;
     naziv   :='';
     naslov  :='';
     kraj    :='';
     rojen   :='';
     Opomba  :='';
     PrijavaId:=0;
     result  :=False;
  end; }
end;

Function ListaGostovSobePonovnaP(obrat,soba:integer;var st_gosta:double;var naziv,naslov,kraj,rojen,opomba:string;var prijavaId:integer):Boolean;
var Rezultat:Variant;
var Stavek : string;
begin
  if MsSQL then
    Stavek := 'SELECT * FROM (SELECT MAX(SUBSTR(GOST.NAZIV,1,35)) Naziv, MAX(DRZAVA.OZNAKA) Drzava, MAX(SUBSTR(TO_CHAR(PREMESTITEV.PROSTOR_ID),1,6)) Soba, '+
                   'MAX(SUBSTR(PARTNER.NAZIV,1,30)) Skupina, MAX(TRUNC(PRIJAVA.DAT_PRI)) Prihod, MAX(PRIJAVA.DAT_ODH) Odhod, MAX(STORITEV.NAZIV) Storitev, MAX(GOST.NAS_ULICA) Naslov, '+
                   'MAX((GOST.NAS_POSTA || '' '' || GOST.NAS_KRAJ)) Kraj, MAX(SUBSTR((TO_CHAR(GOST.DAT_ROJSTVA,''DD.MM.YYYY'') || '' '' || GOST.KRAJ_ROJSTVA),1,30)) Rojen, MAX(GOST.OPOMBA) Opomba, '+
                   'MAX(PRIJAVA.PRIJAVLJEN) Prijavlen, MAX(PRIJAVA.PRIJAVA_ID) Prijava, GOST.GOST_ID Gost, COUNT(*) AS CNT '+
             ' FROM PREMESTITEV LEFT OUTER JOIN STORITEV ON PREMESTITEV.STORITEV_ID=STORITEV.STORITEV_ID AND PREMESTITEV.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE, '+
                  ' PRIJAVA LEFT OUTER JOIN PARTNER ON PRIJAVA.SKUPINA_ID=PARTNER.PARTNER_ID, '+
                  ' GOST LEFT OUTER JOIN DRZAVA ON GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID '+
            ' WHERE PREMESTITEV.OBRAT_ID='+IntToStr(obrat)+
              ' AND PREMESTITEV.VRSTA_STORITVE=3 '+
              ' AND (PREMESTITEV.PRIJAVLJEN=''D'' OR '+
                    '(PREMESTITEV.PRIJAVLJEN=''N'' AND PRIJAVA.DAT_ODH='+FormatSQLDate(date)+'))' +
              ' AND PREMESTITEV.STATUS=''A'' AND PREMESTITEV.PROSTOR_ID='+IntToStr(soba)+
              ' AND PRIJAVA.OBRAT_ID='+IntToStr(obrat)+
              ' AND PRIJAVA.PRIJAVA_ID=PREMESTITEV.PRIJAVA_ID AND GOST.GOST_ID=PRIJAVA.GOST_ID '+
            ' GROUP BY GOST.GOST_ID ) C '+
            ' WHERE C.CNT = 1 AND C.Prijavlen<>''D'' '
  else
    Stavek := 'SELECT * FROM (SELECT MAX(SUBSTR(GOST.NAZIV,1,35)) Naziv, MAX(DRZAVA.OZNAKA) Drzava, MAX(SUBSTR(TO_CHAR(PREMESTITEV.PROSTOR_ID),1,6)) Soba, '+
                   'MAX(SUBSTR(PARTNER.NAZIV,1,30)) Skupina, MAX(TRUNC(PRIJAVA.DAT_PRI)) Prihod, MAX(PRIJAVA.DAT_ODH) Odhod, MAX(STORITEV.NAZIV) Storitev, MAX(GOST.NAS_ULICA) Naslov, '+
                   'MAX((GOST.NAS_POSTA || '' '' || GOST.NAS_KRAJ)) Kraj, MAX(SUBSTR((TO_CHAR(GOST.DAT_ROJSTVA,''DD.MM.YYYY'') || '' '' || GOST.KRAJ_ROJSTVA),1,30)) Rojen, MAX(GOST.OPOMBA) Opomba, '+
                   'MAX(PRIJAVA.PRIJAVLJEN) Prijavlen, MAX(PRIJAVA.PRIJAVA_ID) Prijava, GOST.GOST_ID Gost, COUNT(*) AS CNT '+
            'FROM PREMESTITEV,PRIJAVA, GOST, PARTNER, DRZAVA, STORITEV '+
            'WHERE PREMESTITEV.OBRAT_ID='+IntToStr(obrat)+
            ' AND PREMESTITEV.VRSTA_STORITVE=3 '+
            ' AND (PREMESTITEV.PRIJAVLJEN=''D'' OR '+
                  '(PREMESTITEV.PRIJAVLJEN=''N'' AND PRIJAVA.DAT_ODH='+FormatSQLDate(date)+'))' +
            ' AND PREMESTITEV.STATUS=''A'' AND PREMESTITEV.PROSTOR_ID='+IntToStr(soba)+
            ' AND PRIJAVA.OBRAT_ID='+IntToStr(obrat)+
            ' AND PRIJAVA.PRIJAVA_ID=PREMESTITEV.PRIJAVA_ID AND GOST.GOST_ID=PRIJAVA.GOST_ID'+
            ' AND PRIJAVA.SKUPINA_ID=PARTNER.PARTNER_ID(+)'+
            ' AND GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID(+)'+
            ' AND PREMESTITEV.STORITEV_ID = STORITEV.STORITEV_ID(+)'+
            ' AND PREMESTITEV.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+)'+
            'GROUP BY GOST.GOST_ID ) C '+
            'WHERE C.CNT = 1 AND C.Prijavlen<>''D'' ';

  if izbira('Gostje','Naziv;Drzava;Skupina;Prihod;Odhod;Storitev;Naslov;Kraj;Rojen;Opomba;Prijava;Gost',Database_ime,
           ['Naziv='+Stavek+';ORDER BY NAZIV;AND NAZIV LIKE ''$%'' ORDER BY NAZIV'],
            Rezultat) then begin
     st_gosta:=Rezultat[11];
     naziv   :=Rezultat[0];
     naslov  :=Rezultat[6];
     kraj    :=Rezultat[7];
     rojen   :=Rezultat[8];
     Opomba  :=Rezultat[9];
     PrijavaId:=Rezultat[10];
     result  :=True;
  end else begin
     st_gosta:=0;
     naziv   :='';
     naslov  :='';
     kraj    :='';
     rojen   :='';
     Opomba  :='';
     PrijavaId:=0;
     result  :=False;
  end;
end;

Function ListaGostovSobeNaDan(obrat,soba:integer;Dan:TDateTime;var st_gosta:double;var prijavaId:integer;var naziv:string):Boolean;
var Rezultat:Variant;
begin
  if izbira('Gostje','Naziv;Prijava;Gost',Database_ime,
           ['Naziv=SELECT SUBSTR(gost.naziv, 1, 35) naziv, drzava.oznaka drzava, premestitev.prostor_id Soba,'+
                  'SUBSTR(partner.naziv, 1, 30) skupina, TRUNC(prijava.dat_pri) prihod, prijava.dat_odh odhod,'+
                  'gost.nas_ulica naslov, (gost.nas_posta || '' '' || gost.nas_kraj) kraj,'+
                  'gost.opomba opomba, prijava.prijavljen prijavlen, prijava.prijava_id prijava, gost.gost_id gost '+
            'FROM premestitev, prijava, gost, partner, drzava '+
            'WHERE PREMESTITEV.OBRAT_ID='+IntToStr(obrat)+
            ' AND PREMESTITEV.VRSTA_STORITVE=3 '+
            ' AND premestitev.dat_kon >= '+FormatSQLDate(Dan)+
            ' AND premestitev.dat_zac < '+FormatSQLDate(Dan)+
            ' AND TRUNC(premestitev.dat_zac) <> TRUNC(premestitev.dat_kon) '+
            ' AND (premestitev.prijavljen = ''D'' OR premestitev.prijavljen = ''N'') '+
            ' AND PREMESTITEV.PROSTOR_ID='+IntToStr(soba)+
            ' AND PRIJAVA.OBRAT_ID='+IntToStr(obrat)+
            ' AND PRIJAVA.PRIJAVA_ID=PREMESTITEV.PRIJAVA_ID AND GOST.GOST_ID=PRIJAVA.GOST_ID'+
            ' AND PRIJAVA.SKUPINA_ID=PARTNER.PARTNER_ID(+)'+
            ' AND GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID(+)'+
            ';ORDER BY NAZIV;AND NAZIV LIKE ''$%'' ORDER BY NAZIV'],
            Rezultat) then begin
     st_gosta:=Rezultat[2];
     naziv   :=Rezultat[0];
     PrijavaId:=Rezultat[1];
     result  :=True;
  end else begin
     st_gosta:=0;
     naziv   :='';
     PrijavaId:=0;
     result  :=False;
  end;
end;

Function ListaGostovVSobi(obrat,soba:integer;var st_gosta:double;var naziv,naslov,kraj,rojen,opomba:string;var prijavaId:integer):Boolean;
var Rezultat:Variant;
begin
  if izbira('Gostje','Naziv;Drzava;Skupina;Prihod;Odhod;Storitev;Naslov;Kraj;Rojen;Opomba;Prijava;Gost',Database_ime,
           ['Naziv=SELECT SUBSTR(GOST.NAZIV,1,35) Naziv, DRZAVA.OZNAKA Drzava, SUBSTR(TO_CHAR(PREMESTITEV.PROSTOR_ID),1,6) Soba, SUBSTR(PARTNER.NAZIV,1,30) Skupina, TRUNC(PRIJAVA.DAT_PRI) Prihod, PRIJAVA.DAT_ODH Odhod, STORITEV.NAZIV Storitev, GOST.NAS_ULICA Naslov, '+
                   '(GOST.NAS_POSTA || '' '' || GOST.NAS_KRAJ) Kraj, SUBSTR((TO_CHAR(GOST.DAT_ROJSTVA,''DD.MM.YYYY'') || '' '' || GOST.KRAJ_ROJSTVA),1,30) Rojen, GOST.OPOMBA Opomba, PRIJAVA.PRIJAVA_ID Prijava, GOST.GOST_ID Gost  '+
            'FROM PREMESTITEV,PRIJAVA, GOST, PARTNER, DRZAVA, STORITEV '+
            'WHERE PREMESTITEV.OBRAT_ID='+IntToStr(obrat)+
            ' AND PREMESTITEV.VRSTA_STORITVE=3 AND PREMESTITEV.PRIJAVLJEN=''D'' '+
            ' AND PREMESTITEV.STATUS=''A'' AND PREMESTITEV.PROSTOR_ID='+IntToStr(soba)+
            ' AND PRIJAVA.OBRAT_ID='+IntToStr(obrat)+
            ' AND PRIJAVA.PRIJAVA_ID=PREMESTITEV.PRIJAVA_ID AND GOST.GOST_ID=PRIJAVA.GOST_ID'+
            ' AND PRIJAVA.SKUPINA_ID=PARTNER.PARTNER_ID(+)'+
            ' AND GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID(+)'+
            ' AND PREMESTITEV.STORITEV_ID = STORITEV.STORITEV_ID(+)'+
            ' AND PREMESTITEV.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+)'+
            ';ORDER BY GOST.NAZIV;AND GOST.NAZIV LIKE ''$%'' ORDER BY GOST.NAZIV'],
            Rezultat) then begin
     st_gosta:=Rezultat[11];
     naziv   :=Rezultat[0];
     naslov  :=Rezultat[6];
     kraj    :=Rezultat[7];
     rojen   :=Rezultat[8];
     Opomba  :=Rezultat[9];
     PrijavaId:=Rezultat[10];
     result  :=True;
  end else begin
     st_gosta:=0;
     naziv   :='';
     naslov  :='';
     kraj    :='';
     rojen   :='';
     Opomba  :='';
     PrijavaId:=0;
     result  :=False;
  end;
end;

Function ListaRegij(var sifra:integer;var naziv:string):boolean;
var Rezultat:Variant;
begin
  if izbira('Regije','Sifra;Naziv',Database_ime,
           ['Naziv=SELECT REGIJA_ID Sifra, NAZIV Naziv, OPIS FROM REGIJA;ORDER BY NAZIV;WHERE UPPER(NAZIV) LIKE ''$%'' ORDER BY NAZIV',
            'Regija=SELECT REGIJA_ID Sifra, NAZIV Naziv, OPIS FROM REGIJA;ORDER BY REGIJA_ID;WHERE REGIJA_ID LIKE ''$%'' ORDER BY REGIJA_ID'],
            Rezultat) then begin
    sifra:=Rezultat[0];
    naziv:=Rezultat[1];
    Result:=True;
  end else begin
    sifra:=0;
    naziv:='';
    Result:=False;
  end;
end;

Function ListaDrzav(var sifra:integer;var naziv:string):boolean;
var Rezultat:Variant;
    OK : boolean;
    Stavek : string;
begin
  if DrzavaPlusRegija_prm then begin
    Stavek := 'SELECT DRZAVA.DRZAVA_ID Drzava, DRZAVA.NAZIV Naziv, DRZAVA.OZNAKA Oznaka, REGIJA.NAZIV Regija '+
              'FROM DRZAVA, REGIJA '+
              'WHERE DRZAVA.REGIJA_ID = REGIJA.REGIJA_ID(+)';
    if SortDrzava_def_prm = 1 then   {def - nazivu}
      OK := izbira('Države','Drzava;Naziv;Oznaka;Regija',Database_ime,
             ['Naziv='+Stavek+';ORDER BY DRZAVA.NAZIV;AND DRZAVA.NAZIV LIKE ''$%'' ORDER BY DRZAVA.NAZIV',
              'Oznaka='+Stavek+';ORDER BY DRZAVA.OZNAKA;AND DRZAVA.OZNAKA LIKE ''$%'' ORDER BY DRZAVA.OZNAKA',
              'Država='+Stavek+';ORDER BY DRZAVA.DRZAVA_ID;AND DRZAVA.DRZAVA_ID LIKE ''$%'' ORDER BY DRZAVA.DRZAVA_ID'],
              Rezultat)
    else                             {def - oznaka}
      OK := izbira('Države','Drzava;Naziv;Oznaka;Regija',Database_ime,
             ['Oznaka='+Stavek+';ORDER BY DRZAVA.OZNAKA;AND DRZAVA.OZNAKA LIKE ''$%'' ORDER BY DRZAVA.OZNAKA',
              'Naziv='+Stavek+';ORDER BY DRZAVA.NAZIV;AND DRZAVA.NAZIV LIKE ''$%'' ORDER BY DRZAVA.NAZIV',
              'Država='+Stavek+';ORDER BY DRZAVA.DRZAVA_ID;AND DRZAVA.DRZAVA_ID LIKE ''$%'' ORDER BY DRZAVA.DRZAVA_ID'],
              Rezultat);

    if OK then begin
      sifra:=Rezultat[0];
      naziv:=Rezultat[1]+' - '+Rezultat[3];
      Result:=True;
    end else begin
      sifra:=0;
      naziv:='';
      Result:=False;
    end;
  end
  else begin
    if SortDrzava_def_prm = 1 then   {def - nazivu}
      OK := izbira('Države','Drzava;Naziv;Oznaka',Database_ime,
             ['Naziv=SELECT DRZAVA_ID Drzava, NAZIV Naziv, OZNAKA Oznaka FROM DRZAVA;ORDER BY NAZIV;WHERE NAZIV LIKE ''$%'' ORDER BY NAZIV',
              'Oznaka=SELECT DRZAVA_ID Drzava, NAZIV Naziv, OZNAKA Oznaka FROM DRZAVA;ORDER BY OZNAKA;WHERE OZNAKA LIKE ''$%'' ORDER BY OZNAKA',
              'Država=SELECT DRZAVA_ID Drzava, NAZIV Naziv, OZNAKA Oznaka FROM DRZAVA;ORDER BY DRZAVA_ID;WHERE DRZAVA_ID LIKE ''$%'' ORDER BY DRZAVA_ID'],
              Rezultat)
    else                             {def - oznaka}
      OK := izbira('Države','Drzava;Naziv;Oznaka',Database_ime,
             ['Oznaka=SELECT DRZAVA_ID Drzava, NAZIV Naziv, OZNAKA Oznaka FROM DRZAVA;ORDER BY OZNAKA;WHERE OZNAKA LIKE ''$%'' ORDER BY OZNAKA',
              'Naziv=SELECT DRZAVA_ID Drzava, NAZIV Naziv, OZNAKA Oznaka FROM DRZAVA;ORDER BY NAZIV;WHERE NAZIV LIKE ''$%'' ORDER BY NAZIV',
              'Država=SELECT DRZAVA_ID Drzava, NAZIV Naziv, OZNAKA Oznaka FROM DRZAVA;ORDER BY DRZAVA_ID;WHERE DRZAVA_ID LIKE ''$%'' ORDER BY DRZAVA_ID'],
              Rezultat);

    if OK then begin
      sifra:=Rezultat[0];
      naziv:=Rezultat[1];
      Result:=True;
    end else begin
      sifra:=0;
      naziv:='';
      Result:=False;
    end;
  end;
end;

Function ListaMejPrehodov(var sifra:integer;var naziv:string):boolean;
var Rezultat:Variant;
begin
  if izbira('Granièki prijelazi','Sifra;Naziv',Database_ime,
           ['Naziv=SELECT PREHOD_ID Sifra, NAZIV Naziv FROM MEJNI_PREHODI;ORDER BY NAZIV;WHERE UPPER(NAZIV) LIKE ''$%'' ORDER BY NAZIV',
            'Dieta=SELECT PREHOD_ID Sifra, NAZIV Naziv FROM MEJNI_PREHODI;ORDER BY PREHOD_ID;WHERE PREHOD_ID LIKE ''$%'' ORDER BY PREHOD_ID'],
            Rezultat) then begin
    sifra:=Rezultat[0];
    naziv:=Rezultat[1];
    Result:=True;
  end else begin
    sifra:=0;
    naziv:='';
    Result:=False;
  end;
end;

Function ListaDiet(var sifra:integer;var naziv:string):boolean;
var Rezultat:Variant;
begin
  if izbira('Dieta','Dieta;Naziv',Database_ime,
           ['Naziv=SELECT DIETA_ID Dieta, NAZIV Naziv FROM DIETA;ORDER BY NAZIV;WHERE UPPER(NAZIV) LIKE ''$%'' ORDER BY NAZIV',
            'Dieta=SELECT DIETA_ID Dieta, NAZIV Naziv FROM DIETA;ORDER BY DIETA_ID;WHERE DIETA_ID LIKE ''$%'' ORDER BY DIETA_ID'],
            Rezultat) then begin
    sifra:=Rezultat[0];
    naziv:=Rezultat[1];
    Result:=True;
  end else begin
    sifra:=0;
    naziv:='';
    Result:=False;
  end;
end;

Function ListaPost(var sifra,naziv:string):boolean;
var Rezultat:Variant;
begin
  if izbira('Pošte','Posta;Naziv',Database_ime,
           ['Naziv=SELECT POSTA_ID Posta, NAZIVPOSTA Naziv FROM POSTA;ORDER BY NAZIVPOSTA;WHERE NAZIVPOSTA LIKE ''$%'' ORDER BY NAZIVPOSTA',
            'Pošta=SELECT POSTA_ID Posta, NAZIVPOSTA Naziv FROM POSTA;ORDER BY POSTA_ID;WHERE POSTA_ID LIKE ''$%'' ORDER BY POSTA_ID'],
            Rezultat) then begin
    sifra:=Rezultat[0];
    naziv:=Rezultat[1];
    Result:=True;
  end else begin
    sifra:='';
    naziv:='';
    Result:=False;
  end;
end;

Function ListaKategorij(var sifra:integer;var naziv:string):boolean;
var Rezultat:Variant;
begin
  if izbira('Kategorija','Kategorija;Naziv',Database_ime,
           ['Naziv=SELECT NAZIV Naziv,KATEGORIJA_ID Kategorija FROM KATEGORIJA;ORDER BY NAZIV;WHERE UPPER(NAZIV) LIKE ''$%'' ORDER BY NAZIV',
            'Kategorija=SELECT NAZIV Naziv,KATEGORIJA_ID Kategorija FROM KATEGORIJA;ORDER BY KATEGORIJA_ID;WHERE KATEGORIJA_ID LIKE ''$%'' ORDER BY KATEGORIJA_ID'],
            Rezultat) then begin
    sifra:=Rezultat[0];
    naziv:=Rezultat[1];
    Result:=True;
  end else begin
    sifra:=0;
    naziv:='';
    Result:=False;
  end;
end;

Function ListaRezerviranihSob(RezervacijaId,DolociloId:integer;var soba,tipp:integer):boolean;
var Rezultat:Variant;
begin
  if izbira('Sobe','Soba,Tip',Database_ime,
           ['Soba=SELECT PROSTOR_ID Soba, TIP_PROSTOR_ID Tip, KOLIKO_OSEB Za, KORISTI_OSEB Koristi FROM REZERV_PROSTORI WHERE REZERVACIJA_ID='+
                  IntToStr(RezervacijaId)+' AND DOLOCILO_ID='+IntToStr(DolociloId)+' ;ORDER BY PROSTOR_ID;AND PROSTOR_ID LIKE ''$%'' ORDER BY PROSTOR_ID'],
            Rezultat) then begin
    soba:=Rezultat[0];
    tipp:=Rezultat[1];
    Result:=True;
  end else begin
    soba:=0;
    tipp:=0;
    Result:=False;
  end;
end;

function ListaRezerviracije(RezervacijaId,DolociloId:integer):Boolean;
var Rezultat:Variant;
    Stavek : string;
begin
  Stavek :=
        'SELECT Dol.REZERVACIJA_ID Rezerv,'#13+
        '       Dol.DOLOCILO_ID Doloc,'#13+
        '       SUBSTR(Dol.NAZIV_OSEBA,1,30) as Gost,'#13+
        '       Dol.DATUM_ZAC Prihod,'#13+
        '       Dol.DATUM_KON Odhod,'#13+
        '       Dol.OPOMBA,'#13+
        '       Dol.STATUS,'#13+
        '       Dol.KOLIKO_SOB,'#13+
        '       Dol.KOLIKO_OSEB, '#13+
        '       Dol.ALI_ZASEDA_LEZ,Dol.SPOL '#13+
        'FROM REZERV_DOLOCILA Dol'#13+
        'WHERE REZERVACIJA_ID='+IntToStr(RezervacijaId);

  if DolociloId<>0 then
    Stavek := Stavek +' AND DOLOCILO_ID='+IntToStr(DolociloId);

  if izbira('Rezervacije','Rezervacija;Doloèilo;Gost;Prihod;Odhod;Status',Database_ime,
       ['Rezervacija='+Stavek+' ;ORDER BY DOLOCILO_ID;AND DOLOCILO_ID LIKE ''$%'' ORDER BY DOLOCILO_ID'],
            Rezultat) then begin

     result  :=True;
  end else begin
     result  :=False;
  end;
end;


Function ListaFizicneRezerviracijeSobe(obrat,soba:integer;datum:TDateTime):Boolean;
var Rezultat:Variant;
begin
  if izbira('Rezervacije','Rezerv;Doloc;Gost;Prihod;Odhod;Status',Database_ime,
       ['Rezervacija=SELECT Dol.REZERVACIJA_ID Rezerv,'#13+
        '       Dol.DOLOCILO_ID Doloc,'#13+
        '       SUBSTR(Decode(nvl(Sobe.NAZIV_OSEBA,'' ''),'' '',Dol.NAZIV_OSEBA,Sobe.NAZIV_OSEBA),1,30) as Gost,'#13+
     {   '       SUBSTR(Dol.NAZIV_OSEBA,1,30) as Gost,'#13+
        '       SUBSTR(Sobe.NAZIV_OSEBA,1,30) as Ime_Gosta,'#13+ }
        '       Dol.DATUM_ZAC Prihod,'#13+
        '       Dol.DATUM_KON Odhod,'#13+
        '       Dol.OPOMBA,'#13+
        '       Dol.STATUS,'#13+
        '       Sobe.KOLIKO_OSEB,'#13+
        '       Dol.ALI_ZASEDA_LEZ,Dol.SPOL '#13+
        'FROM REZERV_DOLOCILA Dol, REZERV_PROSTORI Sobe'#13+
        'WHERE'#13+
        '  ( Dol.REZERVACIJA_ID = Sobe.REZERVACIJA_ID )'#13+
        '  AND'#13+
        '  ( Dol.DOLOCILO_ID = Sobe.DOLOCILO_ID )'#13+
        '  AND'#13+
        '  ( Dol.OBRAT_ID = '+IntToStr(obrat)+ ')'#13+
        '  AND'#13+
        '  ( nvl(Dol.STATUS,' +#39+' '+#39+ ') <> '+#39+'S'+#39+ ')'#13+
        '  AND'#13+
        '  ( Dol.DATUM_ZAC >= '+FormatSQLDate(Date)+' ) AND ( Dol.DATUM_ZAC <= '+FormatSQLDate(datum)+' ) AND ( Dol.DATUM_KON > '+FormatSQLDate(datum)+' )'#13+
        '  AND'#13+
        '  ( Sobe.PROSTOR_ID = '+IntToStr(soba)+') ;ORDER BY Dol.REZERVACIJA_ID;AND Dol.REZERVACIJA_ID LIKE ''$%'' ORDER BY Dol.REZERVACIJA_ID'],
            Rezultat) then begin

     result  :=True;
  end else begin
     result  :=False;
  end;
end;

Function ListaNerazporejenihRezervacij(obrat:integer;datum:TDateTime; var Rez,Dol : integer):Boolean;
var Rezultat:Variant;
begin
  if izbira('Nerazporejene rezervacije','Rezervacija;Dolocilo',Database_ime,
           ['Rezervacija=select REZERV_DOLOCILA.REZERVACIJA_ID Rezervacija, REZERV_DOLOCILA.DOLOCILO_ID Dolocilo, REZERV_DOLOCILA.NAZIV_OSEBA,'+
                   'REZERV_DOLOCILA.DATUM_ZAC, REZERV_DOLOCILA.DATUM_KON, TIP_PROSTOR.NAZIV TIP_PROSTORA,'+
                   'REZERV_DOLOCILA.KOLIKO_SOB, REZERV_DOLOCILA.KOLIKO_OSEB, nvl(S.SOB,0) as FIZICNIH_SOB '+
            'from REZERV_DOLOCILA, TIP_PROSTOR, '+
                 '(select REZERVACIJA_ID, DOLOCILO_ID, count (PROSTOR_ID) as SOB '+
                   ' from REZERV_PROSTORI '+
                 ' group by REZERVACIJA_ID, DOLOCILO_ID) S '+
           ' where REZERV_DOLOCILA.KOLIKO_SOB <> nvl(S.SOB,0) '+
             ' and REZERV_DOLOCILA.REZERVACIJA_ID = S.REZERVACIJA_ID(+) '+
             ' and REZERV_DOLOCILA.DOLOCILO_ID = S.DOLOCILO_ID(+) '+
             ' and TIP_PROSTOR.VRSTA_PROSTORA = 0 '+
             ' and REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID '+
             ' and nvl(REZERV_DOLOCILA.STATUS,'+#39+' '+#39+') <> '+#39+'S'+#39+
             ' and REZERV_DOLOCILA.OBRAT_ID = '+IntToStr(obrat)+
             ' and REZERV_DOLOCILA.DATUM_ZAC >= '+FormatSQLDate(Date)+
             ' and REZERV_DOLOCILA.DATUM_ZAC <= '+FormatSQLDate(datum)+
             ' and REZERV_DOLOCILA.DATUM_KON > '+FormatSQLDate(datum)+
             ' and REZERV_DOLOCILA.KORISTI_OSEB < REZERV_DOLOCILA.KOLIKO_OSEB; '+
             'ORDER BY REZERV_DOLOCILA.REZERVACIJA_ID; AND REZERV_DOLOCILA.REZERVACIJA_ID LIKE ''$%'' ORDER BY REZERV_DOLOCILA.REZERVACIJA_ID'],
            Rezultat) then begin

     Rez := Rezultat[0];
     Dol := Rezultat[1];
     result  :=True;
  end else begin
     Rez := 0;
     Dol := 0;
     result  :=False;
  end;
end;

Function ListaPonudbenihRezervacij(obrat:integer;D_od,D_do:TDateTime; var Rez,Dol : integer):Boolean;
var Rezultat:Variant;
begin
  if izbira('Èakalna lista rezervacij','Rezervacija;Dolocilo',Database_ime,
           ['Rezervacija=select REZERV_DOLOCILA.REZERVACIJA_ID as Rezervacija, REZERV_DOLOCILA.DOLOCILO_ID as Dolocilo,'+
                               'SUBSTR(REZERV_DOLOCILA.NAZIV_OSEBA,1,30) as Ime_gosta, SUBSTR(PARTNER.NAZIV,1,30) as Skupina,'+
	                       'REZERV_DOLOCILA.DATUM_ZAC as Prihod, REZERV_DOLOCILA.DATUM_KON as Odhod,'+
	                       'SUBSTR(TIP_PROSTOR.NAZIV,1,25) as Tip_prostora, REZERV_DOLOCILA.KOLIKO_SOB as Sob, REZERV_DOLOCILA.KOLIKO_OSEB as Oseb,'+
	                       'SUBSTR(TIP_GOST.NAZIV,1,25) AS Tip_gosta, SUBSTR(TIP_PROGRAM.NAZIV,1,25) as Tip_programa,'+
	                       'REZERV_DOLOCILA.OPOMBA '+
                         ' from REZERVACIJA, REZERV_DOLOCILA, PARTNER, TIP_PROSTOR, TIP_GOST, TIP_PROGRAM '+
                        ' where REZERV_DOLOCILA.TIP_PROSTORA=TIP_PROSTOR.TIP_PROSTOR_ID '+
                          ' and REZERV_DOLOCILA.PARTNER_ID = PARTNER.PARTNER_ID(+) '+
                          ' and TIP_PROSTOR.VRSTA_PROSTORA = 0 '+
                          ' and REZERV_DOLOCILA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+) '+
                          ' and REZERV_DOLOCILA.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID(+) '+
                          ' and REZERVACIJA.REZERVACIJA_ID = REZERV_DOLOCILA.REZERVACIJA_ID '+
                          ' and REZERVACIJA.STATUS in ('+#39+'U'+#39+','+#39+'V'+#39+','+#39+'W'+#39+','+#39+'X'+#39+')'+
                          ' and nvl(REZERV_DOLOCILA.STATUS,'+#39+' '+#39+') <> '+#39+'S'+#39+
                          ' and REZERV_DOLOCILA.OBRAT_ID = '+IntToStr(obrat)+
                          ' and REZERV_DOLOCILA.DATUM_ZAC >= '+FormatSQLDate(D_od)+
                          ' and REZERV_DOLOCILA.DATUM_KON <= '+FormatSQLDate(D_do)+
             ';ORDER BY REZERV_DOLOCILA.REZERVACIJA_ID; AND REZERV_DOLOCILA.REZERVACIJA_ID LIKE ''$%'' ORDER BY REZERV_DOLOCILA.REZERVACIJA_ID'],
            Rezultat) then begin

     Rez := Rezultat[0];
     Dol := Rezultat[1];
     result  :=True;
  end else begin
     Rez := 0;
     Dol := 0;
     result  :=False;
  end;
end;

Function ListaBlokiraneSobe(obrat,soba:integer;datum:TDateTime; var ID : integer):Boolean;
var Rezultat:Variant;
begin
  if izbira('Blokirana soba','Naziv;ID',Database_ime,
       ['Naziv=select SUBSTR(BLOKIRANE_SOBE.NAZIV_OSEBA,1,35) as NAZIV, BLOKIRANE_SOBE.PROSTOR_ID SOBA, TIP_PROSTOR.NAZIV as TIP_SOBE,'+
               'BLOKIRANE_SOBE.DATUM_ZAC,BLOKIRANE_SOBE.DATUM_KON,'+
               'SUBSTR(BLOKIRANE_SOBE.OPOMBA,1,50) as OPOMBA, BLOKIRANE_SOBE.BLOKIRANA_AI ID '+
        'from BLOKIRANE_SOBE,TIP_PROSTOR '+
        'where BLOKIRANE_SOBE.VRSTA_PROSTORA=TIP_PROSTOR.VRSTA_PROSTORA '+
         ' and BLOKIRANE_SOBE.TIP_PROSTOR_ID=TIP_PROSTOR.TIP_PROSTOR_ID '+
         ' and BLOKIRANE_SOBE.OBRAT_ID='+IntToStr(obrat)+
         ' and BLOKIRANE_SOBE.PROSTOR_ID='+IntToStr(soba)+
         ' and BLOKIRANE_SOBE.DATUM_ZAC <= '+FormatSQLDate(datum)+
         ' and BLOKIRANE_SOBE.DATUM_KON > '+FormatSQLDate(datum)+'; ORDER BY BLOKIRANE_SOBE.NAZIV_OSEBA; AND BLOKIRANE_SOBE.NAZIV_OSEBA LIKE ''$%'' ORDER BY BLOKIRANE_SOBE.NAZIV_OSEBA'],
            Rezultat) then begin
     ID := Rezultat[1];
     result  :=True;
  end else begin
     ID := 0;
     result  :=False;
  end;
end;


Function ListaZakupSobe(obrat,soba:integer;datum:TDateTime):Boolean;
var Rezultat:Variant;
begin
  if izbira('Zakupljena soba','Naziv',Database_ime,
       ['Naziv=select ZAKUP.POGODBA_ID as POGODBA, SUBSTR(PARTNER.NAZIV,1,35) as NAZIV, POGODBA.KON_OSEBA as OPIS_POGODBE, '+
               'TIP_PROSTOR.NAZIV as TIP_SOBE,ZAKUP.PROSTOR_ID as SOBA, ZAKUP.DATUM_OD as OD_DATUMA, ZAKUP.DATUM_DO as DO_DATUMA, ZAKUP.OPCIJA '+
        'from ZAKUP,POGODBA,PARTNER,TIP_PROSTOR '+
        'where ZAKUP.TIP_PROSTOR_ID=TIP_PROSTOR.TIP_PROSTOR_ID '+
         ' and ZAKUP.PARTNER_ID=PARTNER.PARTNER_ID '+
         ' and ZAKUP.POGODBA_ID = POGODBA.POGODBA_ID '+
         ' and ZAKUP.OBRAT_ID='+IntToStr(obrat)+
         ' and ZAKUP.PROSTOR_ID='+IntToStr(soba)+
         ' and ZAKUP.DATUM_OD <= '+FormatSQLDate(datum)+
         ' and ZAKUP.DATUM_DO > '+FormatSQLDate(datum)+'; ORDER BY PARTNER.NAZIV; AND PARTNER.NAZIV LIKE ''$%'' ORDER BY PARTNER.NAZIV'],
            Rezultat) then begin
     result  :=True;
  end else begin
     result  :=False;
  end;
end;


Function ListaZakupPartner(Obrat,Tip,Partner:integer;Datum:TDateTime; St_zakup : integer):Boolean;
var Rezultat:Variant;
begin
  if izbira('Zakup','Naziv',Database_ime,
       ['Naziv=select ZAKUP.POGODBA_ID as POGODBA, SUBSTR(PARTNER.NAZIV,1,35) NAZIV, TIP_PROSTOR.NAZIV as TIP_SOBE,'+
               'ZAKUP.DATUM_OD as OD_DATUMA, ZAKUP.DATUM_DO as DO_DATUMA, ZAKUP.STEVILO as SOB, '+
               IntToStr(St_zakup)+ ' as PROSTO, ZAKUP.OPCIJA, '+
               'Z.SKUPAJ_ZAKUP, Z.SKUPAJ_REZERV, Z.SKUPAJ_ZAKUP-Z.SKUPAJ_REZERV SKUPAJ_PROSTO '+
        'from ZAKUP,PARTNER,TIP_PROSTOR, '+
	     '(select POGODBA_ID, sum(ZAKUP) SKUPAJ_ZAKUP, sum(REZ) SKUPAJ_REZERV '+
               'from ( '+
                'select POGODBA_ID, sum(ZAKUP.STEVILO) as Zakup, 0 as REZ '+
                 ' from ZAKUP '+
                ' where ZAKUP.OBRAT_ID='+IntToStr(Obrat)+
                  ' and nvl(ZAKUP.PROSTOR_ID,0) = 0 '+
                  ' and ZAKUP.PARTNER_ID='+IntToStr(Partner)+
                  ' and ZAKUP.DATUM_OD <= '+FormatSQLDate(datum)+
                  ' and ZAKUP.DATUM_DO > '+FormatSQLDate(datum) +
                  ' group by POGODBA_ID '+
                ' union all '+
{                'select REZERVACIJA.POGODBA_ID, 0 as ZAKUP, sum(REZERV_DOLOCILA.KOLIKO_SOB) as REZ '+
                 ' from REZERV_DOLOCILA,REZERVACIJA '+
                ' where REZERV_DOLOCILA.OBRAT_ID='+IntToStr(Obrat)+
                  ' and REZERVACIJA.PARTNER_ID='+IntToStr(Partner)+
                  ' and REZERV_DOLOCILA.DATUM_ZAC <= '+FormatSQLDate(datum)+
                  ' and REZERV_DOLOCILA.DATUM_KON > '+FormatSQLDate(datum) +
                  ' and REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID '+
                  ' and nvl(REZERV_DOLOCILA.STATUS,'+#39+' '+#39+') <> '+#39+'S'+#39+
                ' group by REZERVACIJA.POGODBA_ID '+
 }
                'select REZERVACIJA.POGODBA_ID, 0 as ZAKUP, '+
                       'sum(trunc( (REZERV_DOLOCILA.KOLIKO_OSEB - REZERV_DOLOCILA.KORISTI_OSEB) * '+
                       '            REZERV_DOLOCILA.KOLIKO_SOB / REZERV_DOLOCILA.KOLIKO_OSEB )) as REZ '+
                 ' from REZERV_DOLOCILA,REZERVACIJA '+
                ' where REZERV_DOLOCILA.OBRAT_ID='+IntToStr(Obrat)+
                  ' and REZERVACIJA.PARTNER_ID='+IntToStr(Partner)+
                  ' and REZERV_DOLOCILA.DATUM_ZAC <= '+FormatSQLDate(datum)+
                  ' and REZERV_DOLOCILA.DATUM_KON > '+FormatSQLDate(datum) +
                  ' and REZERV_DOLOCILA.DATUM_ZAC >= '+FormatSQLDate(Date) +
                  ' and REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID '+
                  ' and nvl(REZERV_DOLOCILA.STATUS,'+#39+' '+#39+') <> '+#39+'S'+#39+
                ' group by REZERVACIJA.POGODBA_ID '+
                ' union all '+
                'select REZERVACIJA.POGODBA_ID, 0 as ZAKUP, '+
                      ' count(distinct PROSTOR_ID) as REZ '+
                 ' from PRIJAVA,PREMESTITEV,REZERVACIJA '+
                ' where REZERVACIJA.POGODBA_ID<>0 '+
                  ' and PRIJAVA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID '+
                  ' and PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID '+
                  ' and PREMESTITEV.DAT_KON > '+FormatSQLDate(datum) +
                  ' and trunc(PREMESTITEV.DAT_ZAC) <= '+FormatSQLDate(datum) +
                  ' and PREMESTITEV.VRSTA_STORITVE=3 '+
                  ' and PREMESTITEV.STATUS=''A''' +
                  ' and PREMESTITEV.OBRAT_ID = '+IntToStr(Obrat)+
                  ' and REZERVACIJA.PARTNER_ID = '+IntToStr(Partner)+
                  ' and PREMESTITEV.PRIJAVLJEN=''D'''+
                ' group by REZERVACIJA.POGODBA_ID '+
              ' ) R group by POGODBA_ID '+
             ' ) Z '+
        'where ZAKUP.POGODBA_ID = Z.POGODBA_ID(+) '+
         ' and ZAKUP.TIP_PROSTOR_ID=TIP_PROSTOR.TIP_PROSTOR_ID '+
         ' and ZAKUP.PARTNER_ID=PARTNER.PARTNER_ID '+
         ' and ZAKUP.OBRAT_ID='+IntToStr(Obrat)+
         ' and ZAKUP.TIP_PROSTOR_ID='+IntToStr(Tip)+
         ' and nvl(ZAKUP.PROSTOR_ID,0) = 0 '+
         ' and ZAKUP.PARTNER_ID='+IntToStr(Partner)+
         ' and ZAKUP.DATUM_OD <= '+FormatSQLDate(datum)+
         ' and ZAKUP.DATUM_DO > '+FormatSQLDate(datum)+'; ORDER BY PARTNER.NAZIV,ZAKUP.POGODBA_ID; AND PARTNER.NAZIV LIKE ''$%'' ORDER BY PARTNER.NAZIV,ZAKUP.POGODBA_ID'],
            Rezultat) then begin
     result  :=True;
  end else begin
     result  :=False;
  end;
end;

Function ListaPogodb(Partner:integer; var Pogodba,Part:integer):Boolean;
var Rezultat:Variant;
    Stavek : string;
begin
  if Partner<>0 then
    Stavek := 'select POGODBA.POGODBA_ID POGODBA,POGODBA.POG_PARTNER_ID PARTNER,'+
                     'substr(PARTNER.NAZIV,1,40) as NAZIV, nvl(DRZAVA.OZNAKA,'''+'SI'+''') as Drzava,'+
                     'POGODBA.KON_OSEBA OPIS_POGODBE,'+
                     'POGODBA.DAT_VELJ_OD VELJA_OD, POGODBA.DAT_VELJ_DO VELJA_DO '+
              'from POGODBA,PARTNER,DRZAVA '+
              'where POGODBA.POG_PARTNER_ID = PARTNER.PARTNER_ID'+
               ' and PARTNER.DRZAVA_ID = DRZAVA.DRZAVA_ID(+)'+
               ' and POGODBA.POG_PARTNER_ID = '+IntToStr(Partner)
               {' and POGODBA.DAT_VELJ_DO > '+FormatSQLDate(Date)}
  else
    Stavek := 'select POGODBA.POGODBA_ID POGODBA,POGODBA.POG_PARTNER_ID PARTNER,'+
                     'substr(PARTNER.NAZIV,1,40) as NAZIV, nvl(DRZAVA.OZNAKA,'''+'SI'+''') as Drzava,'+
                     'POGODBA.KON_OSEBA OPIS_POGODBE,'+
                     'POGODBA.DAT_VELJ_OD VELJA_OD, POGODBA.DAT_VELJ_DO VELJA_DO '+
              'from POGODBA,PARTNER,DRZAVA '+
              'where POGODBA.POG_PARTNER_ID = PARTNER.PARTNER_ID'+
               ' and PARTNER.DRZAVA_ID = DRZAVA.DRZAVA_ID(+)';
               {' and POGODBA.DAT_VELJ_DO > '+FormatSQLDate(Date)}

  if RecpGlob.KontrolaPogOce_prm then begin
    if (Destinacija_prm<>-1) then
      Stavek := Stavek +
        ' and ( (nvl(POGODBA.STATUS,''P'') not in (''L'',''C'') AND ( nvl(POGODBA.OCE_STRM_ID,0)='+IntToStr(Destinacija_prm)+' OR '+
                                                                    ' nvl(POGODBA.OCE_STRM_ID,0)=0 OR '+
                                                                    ' 0='+IntToStr(Destinacija_prm)+' )  ) '+
           ' OR (nvl(POGODBA.STATUS,''P'') in (''L'',''C'') AND POGODBA.OCE_STRM_ID = '+IntToStr(RecpGlob.OceObrat)+') ) '
    else
      Stavek := Stavek + ' and POGODBA.OCE_STRM_ID = '+IntToStr(RecpGlob.OceObrat);
  end;


  if izbira('Pogodbe','Pogodba;Partner',Database_ime,
       ['Naziv='+Stavek+'; ORDER BY PARTNER.NAZIV; AND PARTNER.NAZIV LIKE ''$%'' ORDER BY PARTNER.NAZIV',
        'Pogodba='+Stavek+'; ORDER BY POGODBA.POGODBA_ID; AND POGODBA.POGODBA_ID LIKE ''$%'' ORDER BY POGODBA.POGODBA_ID'],
            Rezultat) then begin
    Pogodba:=Rezultat[0];
    Part:=Rezultat[1];
    Result:=True;
  end else begin
    Pogodba:=0;
    Part:=0;
    Result:=False;
  end;
end;

Function ListaPogodbCenik(Datum : TDateTime; var Pogodba,Part:integer):Boolean;
var Rezultat:Variant;
    Stavek : string;
begin
  Stavek := 'select POGODBA.POGODBA_ID POGODBA, '+
                   'POGODBA.KON_OSEBA OPIS_POGODBE,'+
                   'POGODBA.POG_PARTNER_ID PARTNER,'+
                   'substr(PARTNER.NAZIV,1,40) as NAZIV, '+
                   'POGODBA.DAT_VELJ_OD VELJA_OD, POGODBA.DAT_VELJ_DO VELJA_DO '+
            'from POGODBA,PARTNER, '+
                 '(select distinct POGODBA_ID '+
                             'from CENIK '+
                            'where POGODBA_ID < '+IntToStr(MAX_POG_CENIK)+
                             ' and VRSTA_STORITVE = 3 '+
                             ' and DAT_VELJ_OD <= '+FormatSQLDate(Datum)+
                             ' and DAT_VELJ_DO >= '+FormatSQLDate(Datum)+') CENIK '+
            'where POGODBA.POG_PARTNER_ID = PARTNER.PARTNER_ID'+
             ' and POGODBA.POGODBA_ID = CENIK.POGODBA_ID ';

  if RecpGlob.KontrolaPogOce_prm then begin
    if (Destinacija_prm<>-1) then
      Stavek := Stavek +
        ' and ( (nvl(POGODBA.STATUS,''P'') not in (''L'',''C'') AND ( nvl(POGODBA.OCE_STRM_ID,0)='+IntToStr(Destinacija_prm)+' OR '+
                                                                    ' nvl(POGODBA.OCE_STRM_ID,0)=0 OR '+
                                                                    ' 0='+IntToStr(Destinacija_prm)+' )  ) '+
           ' OR (nvl(POGODBA.STATUS,''P'') in (''L'',''C'') AND POGODBA.OCE_STRM_ID = '+IntToStr(RecpGlob.OceObrat)+') ) '
    else
      Stavek := Stavek + ' and POGODBA.OCE_STRM_ID = '+ IntToStr(RecpGlob.OceObrat);
  end;


  if izbira('Pogodbe','Pogodba;Partner',Database_ime,
       ['Opis='+Stavek+'; ORDER BY POGODBA.KON_OSEBA; AND UPPER(POGODBA.KON_OSEBA) LIKE ''$%'' ORDER BY POGODBA.KON_OSEBA',
        'Naziv='+Stavek+'; ORDER BY PARTNER.NAZIV; AND PARTNER.NAZIV LIKE ''$%'' ORDER BY PARTNER.NAZIV',
        'Pogodba='+Stavek+'; ORDER BY POGODBA.POGODBA_ID; AND POGODBA.POGODBA_ID LIKE ''$%'' ORDER BY POGODBA.POGODBA_ID'],
            Rezultat) then begin
    Pogodba:=Rezultat[0];
    Part:=Rezultat[1];
    Result:=True;
  end else begin
    Pogodba:=0;
    Part:=0;
    Result:=False;
  end;
end;

Function ListaCenikov(var sifra:integer; var naziv:string):Boolean;
var Rezultat:Variant;
    Stavek : string;
begin
  if izbira('Osebje','Naziv;Sifra',Database_ime,
           ['Naziv=select NAZIV,CENIK_ID sifra from VRSTA_CENIKA where VRSTA<=2 and REC_ZDR=1;ORDER BY NAZIV;AND UPPER(NAZIV) LIKE ''$%'' ORDER BY NAZIV',
            'Sifra=select NAZIV,CENIK_ID sifra from VRSTA_CENIKA where VRSTA<=2 and REC_ZDR=1;ORDER BY CENIK_ID;AND CENIK_ID LIKE ''$%'' ORDER BY CENIK_ID'],
            Rezultat) then begin
    naziv:=Rezultat[0];
    sifra:=Rezultat[1];
    Result:=True;
  end else begin
    sifra:=0;
    naziv:='';
    Result:=False;
  end;
end;

Function ListaPogodbStatus(Partner:integer;Stat:string; Obrat:Integer; Datum:TDateTime;
                           var Pogodba,Part,Soba:integer; var Naziv, Status:string;
                           var DatOd, DatDo : TDateTime; var Interval:Integer):Boolean;
var Rezultat:Variant;
    Stavek : string;
begin
  Stavek := 'select POGODBA.POGODBA_ID POGODBA,POGODBA.POG_PARTNER_ID PARTNER,'+
                   'substr(PARTNER.NAZIV,1,40) as NAZIV, nvl(DRZAVA.OZNAKA,'''+'SI'+''') as Drzava,'+
                   'POGODBA.KON_OSEBA OPIS_POGODBE,'+
                   'POGODBA.DAT_VELJ_OD VELJA_OD, POGODBA.DAT_VELJ_DO VELJA_DO, '+
                   'ZAKUP.PROSTOR_ID SOBA, '+
                   'decode(POGODBA.INTERVAL_OBR,1,''Èetrtletno'',2,''Letno'',3,''Polletno'',''Meseèno'') Interval, '+
                   'POGODBA.INTERVAL_OBR INT_O, POGODBA.STATUS STAT '+
            'from POGODBA,PARTNER,DRZAVA, '+
                 '(select ZAKUP.POGODBA_ID, ZAKUP.PROSTOR_ID from ZAKUP '+
                  ' where OBRAT_ID = '+IntToStr(Obrat) +
                    ' and DATUM_OD <= '+FormatSQLDate(Datum)+
                    ' and DATUM_DO >= '+FormatSQLDate(Datum)+') ZAKUP '+
            'where POGODBA.POG_PARTNER_ID = PARTNER.PARTNER_ID '+
             ' and PARTNER.DRZAVA_ID = DRZAVA.DRZAVA_ID(+) '+
             ' and POGODBA.POGODBA_ID = ZAKUP.POGODBA_ID(+) '+
             ' and POGODBA.DAT_VELJ_DO > '+FormatSQLDate(Datum);

  if Partner<>0 then
    Stavek := Stavek + ' and POGODBA.POG_PARTNER_ID = '+IntToStr(Partner);

  if RecpGlob.KontrolaPogOce_prm then begin
    if (Stat<>'L') AND (Stat<>'C') AND (Stat<>'LC') AND (Destinacija_prm<>-1) then
      Stavek := Stavek + ' and ( nvl(POGODBA.OCE_STRM_ID,0)='+IntToStr(Destinacija_prm)+ ' OR '+
                                'nvl(POGODBA.OCE_STRM_ID,0)=0 OR '+
                                '0='+ IntToStr(Destinacija_prm)+') '
    else
      Stavek := Stavek + ' and POGODBA.OCE_STRM_ID= '+ IntToStr(RecpGlob.OceObrat);
  end;

  if Stat<>'' then begin
    if Stat='LC' then
      Stavek := Stavek + ' and nvl(POGODBA.STATUS,''P'') in (''L'',''C'')'
    else
      Stavek := Stavek + ' and nvl(POGODBA.STATUS,''P'') = '''+Stat+'''';
  end;

  if izbira('Pogodbe','Pogodba;Partner;Naziv;Soba;Velja_od;Velja_do;Int_O;Stat',Database_ime,
       ['Naziv='+Stavek+'; ORDER BY PARTNER.NAZIV; AND PARTNER.NAZIV LIKE ''$%'' ORDER BY PARTNER.NAZIV',
        'Pogodba='+Stavek+'; ORDER BY POGODBA.POGODBA_ID; AND POGODBA.POGODBA_ID LIKE ''$%'' ORDER BY POGODBA.POGODBA_ID',
        'Soba='+Stavek+'; ORDER BY ZAKUP.PROSTOR_ID; AND ZAKUP.PROSTOR_ID LIKE ''$%'' ORDER BY ZAKUP.PROSTOR_ID'],
            Rezultat) then begin
    Pogodba:=Rezultat[0];
    Part:=Rezultat[1];
    Naziv:=Rezultat[2];
    Soba:=Rezultat[3];
    DatOd:=Rezultat[4];
    DatDo:=Rezultat[5];
    Interval:=Rezultat[6];
    Status:=Rezultat[7];
    Result:=True;
  end else begin
    Pogodba:=0;
    Partner:=0;
    Naziv:='';
    Soba:=0;
    DatOd:=Date;
    DatDo:=Date;
    Interval:=0;
    Status:='';
    Result:=False;
  end;
end;

Function ListaZDR_Placnikov(var Placnik,naziv:string):Boolean;
var Rezultat:Variant;
begin
  if izbira('Plaènik','Naziv;Placnik',Database_ime,
           ['Plaènik=select OPIS_PLA Naziv,PLACNIK from PLACNIKI where TIP_PLA=0 and ZAVODPLA=''2'';ORDER BY OPIS_PLA;and OPIS_PLA LIKE ''$%'' ORDER BY OPIS_PLA'],
            Rezultat) then begin
     Naziv :=Rezultat[0];
     Placnik :=Rezultat[1];
     result  :=True;
  end else begin
     Placnik :='0';
     Naziv :='';
     result  :=False;
  end;
end;

Function ListaZDR_Standard(var Standard,naziv:string):Boolean;
var Rezultat:Variant;
begin
  if izbira('Standard','Naziv;Standard',Database_ime,
           ['Standard=select NAZIV,STANDARD from STANDARDI;ORDER BY NAZIV;WHERE NAZIV LIKE ''$%'' ORDER BY NAZIV'],
            Rezultat) then begin
     Naziv :=Rezultat[0];
     Standard :=Rezultat[1];
     result  :=True;
  end else begin
     Standard :='0';
     Naziv :='';
     result  :=False;
  end;
end;

Function ListaGAST_Nivo4(var Sifra:integer; var Naziv:string):Boolean;
var Rezultat:Variant;
    Stavek : string;
begin
  Stavek := 'select NIVO4_ID as Sifra, NAZIV from '+User_GAST+'.NIVO4 where NIVO1_id in ('+TrgBlago_prm+') and V_UPORABI=1';

  if izbira('Trgovsko blago - gast ','Sifra;Naziv',Database_ime,
           ['Naziv='+Stavek+';ORDER BY NAZIV;AND UPPER(NAZIV) LIKE ''$%'' ORDER BY NAZIV',
            'Sifra='+Stavek+';ORDER BY NIVO4_ID;AND NIVO4_ID LIKE ''$%'' ORDER BY NIVO4_ID'],
            Rezultat) then begin
     Sifra :=Rezultat[0];
     Naziv :=Rezultat[1];
     result  :=True;
  end else begin
     Sifra :=0;
     Naziv :='';
     result  :=False;
  end;
end;

Function ListaEVENT(obrat:integer;var rezervacija,dolocilo,skupina,tip,prostor :integer;
                                  var Dat_od, Dat_do : TDateTime;
                                  var NazSkupina,Opomba : string):boolean;
var Rezultat:Variant;
    Stavek : string;
begin
  Stavek := ' SELECT EVENTGL.EVENT_ID as Številka, SUBSTR(EVENTGL.NAZIV,1,30) as Prireditev, '+
                    'EVENTPROSTOR.PROSTOR_ID as Prostor, PROSTOR.OPIS_LEGE as Opis, '+
                    'TRUNC(EVENTPROSTOR.DATUM) as Datum_od, TRUNC(EVENTPROSTOR.DATUM_DO) as Datum_do, ';
  if MSSql then
    Stavek := Stavek + 'SUBSTR(TO_CHAR(EVENTPROSTOR.URA_ZAC,108),1,5) as Ura_od, SUBSTR(TO_CHAR(EVENTPROSTOR.URA_KON,108),1,5) as Ura_do, '
  else
    Stavek := Stavek + 'SUBSTR(TO_CHAR(EVENTPROSTOR.URA_ZAC,''hh24:mi''),1,5) as Ura_od, SUBSTR(TO_CHAR(EVENTPROSTOR.URA_KON,''hh24:mi''),1,5) as Ura_do, ';

  Stavek := Stavek +'EVENTGL.PARTNER_ID as Šifra, PARTNER.NAZIV as Partner, EVENTGL.OPOMBA, '+
                    'EVENTPROSTOR.POZICIJA_ID as POZICIJA, EVENTPROSTOR.TIP_PROSTOR_ID as TIP '+
              'FROM PROSTOR, EVENTGL, EVENTPROSTOR, PARTNER '+
              'WHERE EVENTGL.EVENT_ID = EVENTPROSTOR.EVENT_ID(+) and '+
                    'EVENTGL.PARTNER_ID = PARTNER.PARTNER_ID(+) and '+
                    'PROSTOR.VRSTA_PROSTORA=1 and EVENTPROSTOR.PROSTOR_ID = PROSTOR.PROSTOR_ID and '+
                    'EVENTPROSTOR.STR_MESTO_ID='+IntToStr(Obrat)+' and '+
                    'EVENTGL.STATUS <> 5 ';

  if izbira('Prireditev','Številka;Pozicija;Šifra;Partner;Tip;Prostor;Datum_od;Datum_do;Opomba',Database_ime,
           ['Prireditev='+Stavek+' and TRUNC(EVENTGL.DATUM) = '+FormatSQLDate(date)+';ORDER BY Datum_od,Prireditev;AND EVENTGL.NAZIV LIKE ''$%'' ORDER BY Datum_od,Prireditev',
            'Prireditev+='+Stavek+' and TRUNC(EVENTGL.DATUM) >= '+FormatSQLDate(date)+';ORDER BY Datum_od,Prireditev;AND EVENTGL.NAZIV LIKE ''$%'' ORDER BY Datum_od,Prireditev',
            'Prireditev-='+Stavek+' and TRUNC(EVENTGL.DATUM) > '+FormatSQLDate(date-5)+';ORDER BY Datum_od,Prireditev;AND EVENTGL.NAZIV LIKE ''$%'' ORDER BY Datum_od,Prireditev'],
            Rezultat) then begin
     rezervacija := Rezultat[0];
     dolocilo := Rezultat[1];
     Skupina := Rezultat[2];
     NazSkupina := Rezultat[3];
     tip := Rezultat[4];
     prostor := Rezultat[5];
     Dat_od := Rezultat[6];
     Dat_do := Rezultat[7];
     Opomba := Rezultat[8];
     result  :=True;
  end else begin
     rezervacija := 0;
     dolocilo :=0;
     Skupina := 0;
     tip := 0;
     prostor := 0;
     Dat_od := 0;
     Dat_do := 0;
     Opomba := '';
     result  :=False;
  end;
end;

function ListaWIFI_HotSpot_Skupin(Cena:double; var Skupina : string):boolean;
var Rezultat:Variant;
    Stavek : string;
begin
  Stavek := 'select SKUPINA, TIME_LIMIT, PRICE from ( '+
             'select distinct substr(USERNAME, 1, instr(USERNAME, '''+HotSpotSeparator_prm+''')-1) SKUPINA, TIME_LIMIT, PRICE from ( '+
              ' select USERNAME, PASSWORD, TIME_LIMIT, PRICE, '+
                     ' case when Upper(Trim(PRICE))=''FREE'' then 0 else To_number(Trim(Replace(PRICE,''€'',''''))) end CENA, '+
                     ' WIFI_ID '+
                ' from WIFI_KUPON '+
               ' where STATUS=0) w '+
            ' where CENA = '+FloatToStr(Cena)+')';

  if izbira('WiFi skupine','Skupina;TIME_LIMIT',Database_ime,
           ['Skupina='+Stavek+';ORDER BY SKUPINA; where upper(SKUPINA) LIKE ''$%'' ORDER BY SKUPINA'],
            Rezultat) then begin
     Skupina := Rezultat[0];
     result  :=True;
  end else begin
     Skupina := '';
     result  :=False;
  end;
end;

function ListaCRM_HOTEL(id : integer; gost:double):Boolean;
var Rezultat:Variant;
    Stavek : string;
    OmejiSave : boolean;
begin
  OmejiSave := OmejiIzbor;
  OmejiIzbor := false;

  if id=0 then
    Stavek := 'select SubStr(NAZIV,1,60) NAZIV, OPIS from V_CRM_HOTEL_P WHERE ID_OSEBA = '+FloatToStr(gost)
  else
    Stavek := 'select SubStr(NAZIV,1,60) NAZIV, OPIS from V_CRM_HOTEL_REZ WHERE ID_OSEBA = '+FloatToStr(gost);

//    Stavek := 'select SubStr(NAZIV,1,60) NAZIV, SubStr(BESEDILO,1,60) BESEDILO, OPIS from V_CRM_HOTEL_P WHERE ID_OSEBA = '+FloatToStr(gost)
//    Stavek := 'select SubStr(NAZIV,1,60) NAZIV, SubStr(BESEDILO,1,60) BESEDILO, OPIS from V_CRM_HOTEL_REZ WHERE ID_OSEBA = '+FloatToStr(gost);

  if izbira('CRM hotel','Naziv',Database_ime,
       ['Naziv='+Stavek+'; ; AND NAZIV LIKE ''$%'' '],
            Rezultat) then begin
     result  :=True;
  end else begin
     result  :=False;
  end;

  OmejiIzbor := OmejiSave;
end;
{------------------------------------------------------------------------------------------}

function ObstajaCRM_HOTEL(id : integer; gost:double):Boolean;
var
  Stavek : string;
begin
  Result := false;

  if id=0 then
    Stavek := 'select NAZIV from V_CRM_HOTEL_P WHERE ID_OSEBA = '+FloatToStr(gost)
  else
    Stavek := 'select NAZIV from V_CRM_HOTEL_REZ WHERE ID_OSEBA = '+FloatToStr(gost);

  dmSQL.Query(Stavek,Database_ime);
  Result := not dmsql.Prazno;

end;

Function NazivZDR_Placnikov(Sifra : string) : string;
begin
  if sifra='' then Result:='' else begin
    dmSQL.Query('select OPIS_PLA from PLACNIKI where TIP_PLA=0 and ZAVODPLA=''2'' and PLACNIK='+#39+sifra+#39,Database_ime);
    if dmsql.Prazno then Result:=''
                    else Result:=dmSQL.SQL.FieldByName('OPIS_PLA').AsString;
  end;
end;

Function NazivZDR_Standard(Sifra : string) : string;
begin
  if sifra='' then Result:=''
  else begin
    dmSQL.Query('select NAZIV from STANDARDI where STANDARD='+#39+sifra+#39,Database_ime);
    if dmsql.Prazno then Result:=''
                    else Result:=dmSQL.SQL.FieldByName('NAZIV').AsString;
  end;
end;


Function NazivSTR_MEST(Sifra : LongInt) : string;
begin
  if sifra=0 then Result:='' else begin
    dmSQL.Query('select NAZIV from STR_MESTO where STR_MESTO_ID='+IntToStr(Sifra),Database_ime);
    if dmsql.Prazno then Result:=''
                    else Result:=dmSQL.SQL.FieldByName('NAZIV').AsString;
  end;
end;

Function NazivGAST_Nivo4(Sifra : LongInt) : string;
begin
  if sifra=0 then Result:='' else begin
    dmSQL.Query('select NAZIV from '+User_GAST+'.NIVO4 where NIVO1_id in ('+TrgBlago_prm+') and NIVO4_id='+IntToStr(Sifra),Database_ime);
    if dmsql.Prazno then Result:=''
                    else Result:=dmSQL.SQL.FieldByName('NAZIV').AsString;
  end;
end;

Function NazivPartnerja(sifra:integer):string;
begin
  if sifra=0 then Result:='' else begin
    dmsql.query('SELECT NAZIV FROM PARTNER WHERE PARTNER_ID='+inttostr(sifra),Database_ime);
    if dmsql.Prazno then Result:=''
                    else Result:=dmSQL.sql.fieldbyname('NAZIV').AsString;
  end;
end;

Function NazivPartnerjaIzPog(sifra:integer):string;
begin
  if sifra=0 then Result:='' else begin
    dmsql.query('SELECT POGODBA.POGODBA_ID, PARTNER.PARTNER_ID, PARTNER.NAZIV '+
                 ' FROM POGODBA,PARTNER '+
                ' WHERE POGODBA.POG_PARTNER_ID = PARTNER.PARTNER_ID '+
                  ' and POGODBA.POGODBA_ID = '+inttostr(sifra),Database_ime);
    if dmsql.Prazno then Result:=''
                    else Result:=dmSQL.sql.fieldbyname('NAZIV').AsString;
  end;
end;

Function NazivGostaIzSifranta(sifra:double):string;
begin
  if sifra=0 then Result:='' else begin
    dmsql.query('SELECT NAZIV FROM GOST WHERE GOST_ID='+FloatToStr(sifra),Database_ime);
    if dmsql.Prazno then Result:=''
                    else Result:=dmSQL.sql.fieldbyname('NAZIV').AsString;
  end;
end;

function JS_Gosta(sifra:double):integer;
begin
  dmsql.query('select nvl(GOST.JEZIK_SK,DRZAVA.PRIVZET_JEZIK_SK) as JS '+
               ' from GOST,DRZAVA '+
              ' where GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID(+) '+
              ' and GOST.GOST_ID='+FloatToStr(sifra),Database_ime);
  if dmsql.Prazno then Result:=0
                  else Result:=dmSQL.sql.fieldbyname('JS').AsInteger;
end;

function JS_Rezervacije(sifra:integer):integer;
begin
  dmsql.query('select DRZAVA.PRIVZET_JEZIK_SK as JS '+
               ' from REZERVACIJA, DRZAVA '+
              ' where REZERVACIJA.DRZAVA_ID = DRZAVA.DRZAVA_ID '+
                ' and REZERVACIJA.REZERVACIJA_ID='+IntToStr(sifra),Database_ime);
  if dmsql.Prazno then Result:=2
                  else Result:=dmSQL.sql.fieldbyname('JS').AsInteger;
end;

Function DrzavaPartnerja(sifra:integer):Integer;
begin
  if sifra=0 then Result:=0 else begin
    dmsql.query('SELECT DRZAVA_ID FROM PARTNER WHERE PARTNER_ID='+inttostr(sifra),Database_ime);
    if dmsql.Prazno then Result:=0
                    else Result:=dmSQL.sql.fieldbyname('DRZAVA_ID').AsInteger;
  end;
end;

Function NazivTipaGosta(sifra:integer;var NacObrac,vrstacenik:integer):string;
begin
  if sifra=0 then Result:='' else begin
    dmsql.query('SELECT NAZIV,NAC_OBR_STORITEV,VRSTA_CENIK FROM TIP_GOST WHERE TIP_GOST_ID='+inttostr(sifra),Database_ime);
    if dmsql.Prazno then begin Result:='';NacObrac:=0;vrstacenik:=0;
                    end else begin
                      Result:=dmSQL.sql.fieldbyname('NAZIV').AsString;
                      NacObrac:=dmSQL.sql.fieldbyname('NAC_OBR_STORITEV').AsInteger;
                      vrstacenik:=dmSQL.sql.fieldbyname('VRSTA_CENIK').AsInteger;
                    end;
  end;
end;

Function NazivTipaGostaAktiv(sifra:integer;var NacObrac,vrstacenik:integer):string;
begin
  if sifra=0 then Result:='' else begin
    dmsql.query(KonvertSQL.Prevedi_SQL('SELECT NAZIV,NAC_OBR_STORITEV,VRSTA_CENIK FROM TIP_GOST WHERE NVL(NEAKTIVNO,0)<>1 AND TIP_GOST_ID='+inttostr(sifra)),Database_ime);
    if dmsql.Prazno then begin Result:='';NacObrac:=0;vrstacenik:=0;
                    end else begin
                      Result:=dmSQL.sql.fieldbyname('NAZIV').AsString;
                      NacObrac:=dmSQL.sql.fieldbyname('NAC_OBR_STORITEV').AsInteger;
                      vrstacenik:=dmSQL.sql.fieldbyname('VRSTA_CENIK').AsInteger;
                    end;
  end;
end;



Function NazivTipaPrograma(sifra:integer; var VrstaCenika : integer):string;
begin
  if sifra=0 then begin
    Result:=''; VrstaCenika:=0;
  end
  else begin
    dmsql.query('SELECT NAZIV,CENIK_ID FROM TIP_PROGRAM WHERE TIP_PROGRAM_ID='+inttostr(sifra),Database_ime);
    if dmsql.Prazno then begin
      Result:=''; VrstaCenika:=0;
    end else begin
      Result:=dmSQL.sql.fieldbyname('NAZIV').AsString;
      VrstaCenika:=dmSQL.sql.fieldbyname('CENIK_ID').AsInteger;
    end;
  end;
end;

Function NazivTipaProgramaAktiv(TG_id, sifra:integer; var VrstaCenika : integer):string;
var
  Stavek : string;
begin
  if sifra=0 then Result:='' else begin
    if (TG_id<>0) AND OmejiTG_TP_PK_prm then
      Stavek := 'SELECT TP.NAZIV, TP.CENIK_ID '+
                 ' FROM TIP_PROGRAM TP, TIP_GOST_TIP_PROGRAM TGTP '+
                ' WHERE NVL(TP.NEAKTIVNO,0)<>1 '+
                  ' and TP.TIP_PROGRAM_ID = TGTP.TIP_PROGRAM_ID '+
                  ' and TGTP.TIP_GOST_ID = '+IntToStr(TG_id)+
                  ' and TP.TIP_PROGRAM_ID='+IntToStr(sifra)
    else
      Stavek := 'SELECT NAZIV,CENIK_ID FROM TIP_PROGRAM '+
                'WHERE NVL(NEAKTIVNO,0)<>1 AND TIP_PROGRAM_ID='+IntToStr(sifra);

    dmsql.query(KonvertSQL.Prevedi_SQL(Stavek),Database_ime);
    if dmsql.Prazno then begin Result:=''; VrstaCenika:=0;
                    end else begin
                      Result:=dmSQL.sql.fieldbyname('NAZIV').AsString;
                      VrstaCenika:=dmSQL.sql.fieldbyname('CENIK_ID').AsInteger;
                    end;
  end;
end;

Function NazivProdKanal(sifra:integer):string;
begin
  if (Recepcija_prm<>'CATEZ') AND (sifra=0) then Result:='' else begin
    dmsql.query('SELECT NAZIV FROM TIP_PRODKANAL WHERE TIP_PK_ID='+inttostr(sifra),Database_ime);
    if dmsql.Prazno then begin
      Result:='';
    end
    else begin
      Result:=dmSQL.sql.fieldbyname('NAZIV').AsString;
    end;
  end;
end;

Function NazivProdKanalAktiv(TG_id, sifra:integer):string;
var
  Stavek : string;
begin
  if (Recepcija_prm<>'CATEZ') AND (sifra=0) then Result:='' else begin
    if (TG_id<>0) AND OmejiTG_TP_PK_prm then
      Stavek := 'SELECT PK.NAZIV '+
                 ' FROM TIP_PRODKANAL PK, TIP_GOST_TIP_PRODKANAL TGPK '+
                ' WHERE NVL(PK.NEAKTIVNO,0)<>1 '+
                  ' and PK.TIP_PK_ID = TGPK.TIP_PK_ID '+
                  ' and TGPK.TIP_GOST_ID = '+IntToStr(TG_id)+
                  ' and PK.TIP_PK_ID='+IntToStr(sifra)
    else
      Stavek := 'SELECT NAZIV FROM TIP_PRODKANAL '+
                'WHERE NVL(NEAKTIVNO,0)<>1 AND TIP_PK_ID='+IntToStr(sifra);

    dmsql.query(KonvertSQL.Prevedi_SQL(Stavek),Database_ime);
    if dmsql.Prazno then begin
      Result:='';
    end
    else begin
      Result:=dmSQL.sql.fieldbyname('NAZIV').AsString;
    end;
  end;
end;

Function NazivAkcij(sifra:integer):string;
begin
  if sifra=0 then Result:='' else begin
    dmsql.query('SELECT NAZIV FROM KUPON_AKCIJE WHERE AKCIJA_ID='+inttostr(sifra),Database_ime);
    if dmsql.Prazno then begin
      Result:='';
    end
    else begin
      Result:=dmSQL.sql.fieldbyname('NAZIV').AsString;
    end;
  end;
end;

Function NazivVrstaReklame(sifra:integer):string;
begin
  if sifra=0 then Result:='' else begin
    dmsql.query('SELECT NAZIV FROM VRSTA_REKLAME WHERE VRSTA_ID='+inttostr(sifra),Database_ime);
    if dmsql.Prazno then begin
      Result:='';
    end
    else begin
      Result:=dmSQL.sql.fieldbyname('NAZIV').AsString;
    end;
  end;
end;


Function NazivStatisticniNalog(sifra:integer):string;
begin
  if sifra=0 then Result:='' else begin
    dmsql.query('SELECT NAZIV FROM STAT_NALOG WHERE VRSTA_ID='+inttostr(sifra),Database_ime);
    if dmsql.Prazno then begin
      Result:='';
    end
    else begin
      Result:=dmSQL.sql.fieldbyname('NAZIV').AsString;
    end;
  end;
end;

Function NazivDelovniNalog(sifra:integer):string;
begin
  if sifra=0 then Result:='' else begin
    if MsSql then
      dmsql.query('select RTrim(DN_ID) + '' - '' + NAZIV as Naziv FROM DN_GL where DN_AI='+inttostr(sifra),Database_ime)
    else
      dmsql.query('select RTrim(DN_ID) || '' - '' || NAZIV as Naziv FROM DN_GL where DN_AI='+inttostr(sifra),Database_ime);
    if dmsql.Prazno then begin
      Result:='';
    end
    else begin
      Result:=dmSQL.sql.fieldbyname('NAZIV').AsString;
    end;
  end;
end;

Function NazivNapake(sifra:integer):string;
begin
  if sifra=0 then Result:='' else begin
    dmsql.query('select NAZIV FROM TIP_NAPAKE where NAPAKA_ID='+inttostr(sifra),Database_ime);
    if dmsql.Prazno then begin
      Result:='';
    end
    else begin
      Result:=dmSQL.sql.fieldbyname('NAZIV').AsString;
    end;
  end;
end;

Function NazivJezikovneSkupine(sifra:integer):string;
begin
  dmsql.query('SELECT NAZIV FROM JEZIKOVNA_SKUPINA WHERE JEZIKOVNA_SKUPINA='+inttostr(sifra),Database_ime);
  if dmsql.Prazno then Result:=''
                  else Result:=dmSQL.sql.fieldbyname('NAZIV').AsString;
end;

Function NazivValute(sifra:integer;var oznaka:string):string;
begin
  dmsql.query('SELECT NAZIV,OZNAKA FROM VALUTA WHERE VALUTA_ID='+inttostr(sifra),Database_ime);
  if dmsql.Prazno then begin Result:='';oznaka:='';end
                  else begin Result:=dmSQL.sql.fieldbyname('NAZIV').AsString;
                             oznaka:=dmSQL.sql.fieldbyname('OZNAKA').AsString;end;
end;

Function OznakaValute(sifra:integer):string;
begin
  dmsql.query('SELECT OZNAKA FROM VALUTA WHERE VALUTA_ID='+inttostr(sifra),Database_ime);
  if dmsql.Prazno then
    Result:=''
  else
    Result:=dmSQL.sql.fieldbyname('OZNAKA').AsString;
end;

Function NazivTipaSobe(sifra:integer):string;
begin
  dmsql.query('SELECT NAZIV FROM TIP_PROSTOR WHERE VRSTA_PROSTORA=0 AND TIP_PROSTOR_ID='+inttostr(sifra),Database_ime);
  if dmsql.Prazno then Result:=''
                  else Result:=dmSQL.sql.fieldbyname('NAZIV').AsString;
end;

Function NazivTipaSobeVrste(vrsta,sifra:integer):string;
begin
  dmsql.query('SELECT NAZIV FROM TIP_PROSTOR WHERE VRSTA_PROSTORA='+inttostr(vrsta)+' AND TIP_PROSTOR_ID='+inttostr(sifra),Database_ime);
  if dmsql.Prazno then Result:=''
                  else Result:=dmSQL.sql.fieldbyname('NAZIV').AsString;
end;

Function NazivPopusta(Obrat:integer;sifra:integer;var procent:double):string;
var
  Stavek : string;
begin
  if PopustObrat_prm AND (Obrat<>0) then
    Stavek := 'SELECT P.NAZIV Naziv, decode(nvl(PO.ODSTOTEK,0),0,P.ODSTOTEK,PO.ODSTOTEK) Odstotek '+
              ' FROM POPUST P,POPUST_OBRAT PO '+
              ' WHERE P.POPUST_ID=PO.POPUST_ID AND PO.OBRAT_ID='+IntToStr(Obrat)+
                ' AND P.POPUST_ID='+inttostr(sifra)
  else
    Stavek := 'SELECT NAZIV,ODSTOTEK FROM POPUST WHERE POPUST_ID='+inttostr(sifra);

  dmsql.query(KonvertSQL.Prevedi_SQL(Stavek), Database_ime);
  if dmsql.Prazno then begin Result:='';procent:=0;end
                  else begin Result:=dmSQL.sql.fieldbyname('NAZIV').AsString;
                             procent:=dmSQL.sql.fieldbyname('ODSTOTEK').AsFloat;end;
end;

Function NazivPopusta_rez(Rez,Obrat:integer;sifra:integer;var procent:double):string;
var
  Stavek : string;
begin
  if Rez <> 0 then begin
    if PopustObrat_prm AND (Obrat<>0) then
      Stavek := 'SELECT P.NAZIV Naziv, coalesce(PG.ODSTOTEK, PO.ODSTOTEK, P.ODSTOTEK) Odstotek '+
                ' FROM POPUST_OBRAT PO, POPUST P '+
                       ' left outer join REZERV_POPUSTI PG on PG.POPUST_ID = P.POPUST_ID and PG.POG_REZ_ID = '+IntToStr(Rez)+
                ' WHERE NVL(P.NEAKTIVNO,0)<>1 '+
                  ' AND P.POPUST_ID=PO.POPUST_ID AND PO.OBRAT_ID='+IntToStr(Obrat)+
                  ' AND P.POPUST_ID='+inttostr(sifra)
    else
      Stavek := 'SELECT P.NAZIV, COALESCE(PG.ODSTOTEK, P.ODSTOTEK) Odstotek '+
                ' FROM POPUST P left outer join REZERV_POPUSTI PG on PG.POPUST_ID = P.POPUST_ID and PG.POG_REZ_ID = '+IntToStr(Rez)+
                ' WHERE NVL(NEAKTIVNO,0)<>1 AND POPUST_ID='+inttostr(sifra);
  end
  else begin
    if PopustObrat_prm AND (Obrat<>0) then
      Stavek := 'SELECT P.NAZIV Naziv, decode(nvl(PO.ODSTOTEK,0),0,P.ODSTOTEK,PO.ODSTOTEK) Odstotek '+
                ' FROM POPUST P,POPUST_OBRAT PO '+
                ' WHERE NVL(P.NEAKTIVNO,0)<>1 '+
                  ' AND P.POPUST_ID=PO.POPUST_ID AND PO.OBRAT_ID='+IntToStr(Obrat)+
                  ' AND P.POPUST_ID='+inttostr(sifra)
    else
      Stavek := 'SELECT NAZIV,ODSTOTEK FROM POPUST WHERE NVL(NEAKTIVNO,0)<>1 AND POPUST_ID='+inttostr(sifra);
  end;

  dmsql.query(KonvertSQL.Prevedi_SQL(Stavek), Database_ime);
  if dmsql.Prazno then begin
    Result:='';procent:=0;
  end
  else begin
    Result:=dmSQL.sql.fieldbyname('NAZIV').AsString;
    procent:=dmSQL.sql.fieldbyname('ODSTOTEK').AsFloat;
  end;
end;

Function NazivPopustaVrsta(Obrat:integer;Vrsta:string;sifra:integer;var procent:double):string;
var
  Stavek : string;
begin
  if PopustObrat_prm AND (Obrat<>0) then
    Stavek := 'SELECT P.NAZIV Naziv, decode(nvl(PO.ODSTOTEK,0),0,P.ODSTOTEK,PO.ODSTOTEK) Odstotek '+
              ' FROM POPUST P,POPUST_OBRAT PO '+
              ' WHERE NVL(P.NEAKTIVNO,0)<>1 AND P.VRSTA='+#39+Vrsta+#39+
                ' AND P.POPUST_ID=PO.POPUST_ID AND PO.OBRAT_ID='+IntToStr(Obrat)+
                ' AND P.POPUST_ID='+inttostr(sifra)
  else
    Stavek := 'SELECT NAZIV,ODSTOTEK FROM POPUST WHERE NVL(NEAKTIVNO,0)<>1 AND VRSTA='+#39+Vrsta+#39+' AND POPUST_ID='+inttostr(sifra);

  dmsql.query(KonvertSQL.Prevedi_SQL(Stavek), Database_ime);
  if dmsql.Prazno then begin Result:='';procent:=0;end
                  else begin Result:=dmSQL.sql.fieldbyname('NAZIV').AsString;
                             procent:=dmSQL.sql.fieldbyname('ODSTOTEK').AsFloat;end;
end;

Function NazivPopustaVrsta_pog(Pog,Obrat:integer;Vrsta:string;sifra:integer;var procent:double):string;
var
  Stavek : string;
begin
  if Pog <> 0 then begin
    if PopustObrat_prm AND (Obrat<>0) then
      Stavek := 'SELECT P.NAZIV Naziv, coalesce(PG.ODSTOTEK, PO.ODSTOTEK, P.ODSTOTEK) Odstotek '+
                ' FROM POPUST_OBRAT PO, POPUST P '+
                       ' left outer join POGODBA_POPUSTI PG on PG.POPUST_ID = P.POPUST_ID and PG.POG_REZ_ID = '+IntToStr(Pog)+
                ' WHERE NVL(P.NEAKTIVNO,0)<>1 AND P.VRSTA='+#39+Vrsta+#39+
                  ' AND P.POPUST_ID=PO.POPUST_ID AND PO.OBRAT_ID='+IntToStr(Obrat)+
                  ' AND P.POPUST_ID='+inttostr(sifra)
    else
      Stavek := 'SELECT P.NAZIV, COALESCE(PG.ODSTOTEK, P.ODSTOTEK) Odstotek '+
                ' FROM POPUST P left outer join POGODBA_POPUSTI PG on PG.POPUST_ID = P.POPUST_ID and PG.POG_REZ_ID = '+IntToStr(Pog)+
                ' WHERE NVL(P.NEAKTIVNO,0)<>1 AND P.VRSTA='+#39+Vrsta+#39+' AND P.POPUST_ID='+inttostr(sifra);
  end
  else begin
    if PopustObrat_prm AND (Obrat<>0) then
      Stavek := 'SELECT P.NAZIV Naziv, decode(nvl(PO.ODSTOTEK,0),0,P.ODSTOTEK,PO.ODSTOTEK) Odstotek '+
                ' FROM POPUST P,POPUST_OBRAT PO '+
                ' WHERE NVL(P.NEAKTIVNO,0)<>1 AND P.VRSTA='+#39+Vrsta+#39+
                  ' AND P.POPUST_ID=PO.POPUST_ID AND PO.OBRAT_ID='+IntToStr(Obrat)+
                  ' AND P.POPUST_ID='+inttostr(sifra)
    else
      Stavek := 'SELECT NAZIV,ODSTOTEK FROM POPUST WHERE NVL(NEAKTIVNO,0)<>1 AND VRSTA='+#39+Vrsta+#39+' AND POPUST_ID='+inttostr(sifra);
  end;

  dmsql.query(KonvertSQL.Prevedi_SQL(Stavek), Database_ime);
  if dmsql.Prazno then begin
    Result:='';procent:=0;
  end
  else begin
    Result:=dmSQL.sql.fieldbyname('NAZIV').AsString;
    procent:=dmSQL.sql.fieldbyname('ODSTOTEK').AsFloat;
  end;
end;



Function NazivDrzave(sifra:integer;var jezik,valuta:integer):string;
begin
  if DrzavaPlusRegija_prm then begin
    dmsql.query(KonvertSQL.Prevedi_SQL(
                'SELECT DRZAVA.NAZIV,DRZAVA.VALUTA_ID,DRZAVA.PRIVZET_JEZIK_SK, REGIJA.NAZIV Regija '+
                'FROM DRZAVA, REGIJA '+
                'WHERE DRZAVA.REGIJA_ID = REGIJA.REGIJA_ID(+) '+
                 ' AND DRZAVA.DRZAVA_ID='+inttostr(sifra)),Database_ime);
    if dmsql.Prazno then begin Result:='';jezik:=1;valuta:=VodilnaValuta_prm;end
                    else begin Result:=dmSQL.sql.fieldbyname('NAZIV').AsString + ' - ' + dmSQL.sql.fieldbyname('REGIJA').AsString;
                               jezik:=dmSQL.sql.fieldbyname('PRIVZET_JEZIK_SK').asinteger;
                               valuta:=dmSQL.sql.fieldbyname('VALUTA_ID').asinteger;end;
  end
  else begin
    dmsql.query('SELECT NAZIV,VALUTA_ID,PRIVZET_JEZIK_SK FROM DRZAVA WHERE DRZAVA_ID='+inttostr(sifra),Database_ime);
    if dmsql.Prazno then begin Result:='';jezik:=1;valuta:=VodilnaValuta_prm;end
                    else begin Result:=dmSQL.sql.fieldbyname('NAZIV').AsString;
                               jezik:=dmSQL.sql.fieldbyname('PRIVZET_JEZIK_SK').asinteger;
                               valuta:=dmSQL.sql.fieldbyname('VALUTA_ID').asinteger;end;
  end;
end;

Function Naziv_Drzave(sifra:integer):string;
begin
  dmsql.query('SELECT NAZIV,VALUTA_ID,PRIVZET_JEZIK_SK FROM DRZAVA WHERE DRZAVA_ID='+inttostr(sifra),Database_ime);
  if dmsql.Prazno then begin
    Result:='';
  end
  else begin
    Result:=dmSQL.sql.fieldbyname('NAZIV').AsString;
  end;
end;

Function OznakaDrzave(sifra:integer):string;
begin
  dmsql.query('SELECT OZNAKA FROM DRZAVA WHERE DRZAVA_ID='+inttostr(sifra),Database_ime);
  if dmsql.Prazno then begin Result:='';end
                  else begin Result:=dmSQL.sql.fieldbyname('OZNAKA').AsString;end;
end;

Function SifraDrzave(oznaka:string):integer;
begin
  dmsql.query('SELECT DRZAVA_ID FROM DRZAVA WHERE OZNAKA='+#39+oznaka+#39,Database_ime);
  if dmsql.Prazno then begin Result:=0;end
                  else begin Result:=dmSQL.sql.fieldbyname('DRZAVA_ID').AsInteger;end;
end;

Function SifraDrzaveNarod(oznaka:string):integer;
begin
  dmsql.query('SELECT DRZAVA_ID FROM DRZAVA WHERE NARODNOST='+#39+oznaka+#39,Database_ime);
  if dmsql.Prazno then begin Result:=0;end
                  else begin Result:=dmSQL.sql.fieldbyname('DRZAVA_ID').AsInteger;end;
end;

Function TilulaIzDrzave(sifra:integer;M_Z:string):string;
begin
  Result:='';
  dmsql.query('SELECT TITULA_M,TITULA_Z FROM DRZAVA WHERE DRZAVA_ID='+inttostr(sifra),Database_ime);
  if not dmsql.Prazno then begin
    if M_Z='Z' then
      Result:=dmSQL.sql.fieldbyname('TITULA_Z').AsString
    else
      Result:=dmSQL.sql.fieldbyname('TITULA_M').AsString;
  end;
end;

Function PodajPodatkeIzDrzave(sifra:integer;M_Z:string; var JS : integer; var Tit,Nag : string):boolean;
begin
  Result:=false;
  dmsql.query('SELECT PRIVZET_JEZIK_SK,TITULA_M,TITULA_Z,NAGOVOR_M,NAGOVOR_Z FROM DRZAVA WHERE DRZAVA_ID='+inttostr(sifra),Database_ime);
  if not dmsql.Prazno then begin
    JS := dmSQL.sql.fieldbyname('PRIVZET_JEZIK_SK').asinteger;
    if M_Z='Z' then begin
      Tit:=dmSQL.sql.fieldbyname('TITULA_Z').AsString;
      Nag:=dmSQL.sql.fieldbyname('NAGOVOR_Z').AsString;
    end
    else begin
      Tit:=dmSQL.sql.fieldbyname('TITULA_M').AsString;
      Nag:=dmSQL.sql.fieldbyname('NAGOVOR_M').AsString;
    end;
    Result := true;
  end;
end;

Function NazivMejPrehoda(sifra:integer):string;
begin
  dmsql.query('SELECT NAZIV FROM MEJNI_PREHODI WHERE PREHOD_ID='+IntToStr(sifra),Database_ime);
  if dmsql.Prazno then Result:=''
                  else Result:=dmSQL.sql.fieldbyname('NAZIV').AsString;
end;


Function NazivDiete(sifra:integer):string;
begin
  dmsql.query('SELECT NAZIV FROM DIETA WHERE DIETA_ID='+IntToStr(sifra),Database_ime);
  if dmsql.Prazno then Result:=''
                  else Result:=dmSQL.sql.fieldbyname('NAZIV').AsString;
end;

Function NazivPoste(sifra:string):string;
begin
  dmsql.query('SELECT NAZIVPOSTA FROM POSTA WHERE POSTA_ID='+#39+sifra+#39,Database_ime);
  if dmsql.Prazno then Result:=''
                  else Result:=dmSQL.sql.fieldbyname('NAZIVPOSTA').AsString;
end;

Function StevilkaPoste(naziv:string):string;
begin
  dmsql.query('SELECT POSTA_ID FROM POSTA WHERE NAZIVPOSTA='+#39+naziv+#39,Database_ime);
  if dmsql.Prazno then Result:=''
                  else Result:=dmSQL.sql.fieldbyname('POSTA_ID').AsString;
end;

Function NazivStoritve(vrstastoritveId,storitevId:integer):string;
begin
  dmsql.query('SELECT NAZIV FROM STORITEV WHERE VRSTA_STORITVE='+inttostr(vrstastoritveId)+
              ' AND STORITEV_ID='+inttostr(storitevId),Database_ime);
  if dmsql.Prazno then Result:=''
                  else Result:=dmSQL.sql.fieldbyname('NAZIV').AsString;
end;

function NazivStatusGosta(Status_id:integer) : string;
begin
  dmsql.query('SELECT NAZIV FROM STATUS_GOSTA WHERE STATUS_GOSTA_ID='+inttostr(Status_id),Database_ime);
  if dmsql.Prazno then Result:=''
                  else Result:=dmSQL.sql.fieldbyname('NAZIV').AsString;
end;

function NazivCRM_razreda(Status_id:integer) : string;
begin
  dmsql.query('select OPIS from CRMRAZRED where CRM_RAZRED_ID='+inttostr(Status_id),Database_ime);
  if dmsql.Prazno then Result:=''
                  else Result:=dmSQL.sql.fieldbyname('OPIS').AsString;
end;

function NazivOsebja(Status_id:integer) : string;
begin
  dmsql.query('SELECT NAZIV FROM OSEBJE WHERE OSEBA_ID='+inttostr(Status_id),Database_ime);
  if dmsql.Prazno then Result:=''
                  else Result:=dmSQL.sql.fieldbyname('NAZIV').AsString;
end;

function DavcaStOsebja(Status_id:integer) : string;
begin
  dmsql.query('SELECT DAVCNAST FROM OSEBJE WHERE OSEBA_ID='+inttostr(Status_id),Database_ime);
  if dmsql.Prazno then Result:=''
                  else Result:=dmSQL.sql.fieldbyname('DAVCNAST').AsString;
end;

function NazivOsebjaFunkcija(Tip : string; Status_id:integer) : string;
begin
  dmsql.query('SELECT NAZIV FROM OSEBJE WHERE FUNKCIJA in ('+Tip+') AND OSEBA_ID='+inttostr(Status_id),Database_ime);
  if dmsql.Prazno then Result:=''
                  else Result:=dmSQL.sql.fieldbyname('NAZIV').AsString;
end;

function PodatkiOsebja(Status_id:integer; var Naziv,Odd,Tel,Fax,Email : string) : boolean;
begin
  dmsql.query('SELECT NAZIV,ODDELEK,TEL,FAX,EMAIL FROM OSEBJE WHERE OSEBA_ID='+inttostr(Status_id),Database_ime);
  if dmsql.Prazno then Result:=false
                  else begin
                    Result:= true;
                    Naziv := dmSQL.sql.fieldbyname('NAZIV').AsString;
                    Odd   := dmSQL.sql.fieldbyname('ODDELEK').AsString;
                    Tel   := dmSQL.sql.fieldbyname('TEL').AsString;
                    Fax   := dmSQL.sql.fieldbyname('FAX').AsString;
                    Email := dmSQL.sql.fieldbyname('EMAIL').AsString;
                  end;
end;

function NazivNosilcaPogodbe(pog_id : integer) : string;
begin
  dmsql.query('SELECT OSEBJE.NAZIV FROM OSEBJE,POGODBA '+
              ' WHERE POGODBA.OSEBA_ID=OSEBJE.OSEBA_ID '+
                ' and POGODBA.POGODBA_ID = '+inttostr(pog_id),Database_ime);
  if dmsql.Prazno then Result:=''
                  else Result:=dmSQL.sql.fieldbyname('NAZIV').AsString;
end;

function OpisIzPogodbe(pog_id : integer) : string;
begin
  dmsql.query('SELECT KON_OSEBA FROM POGODBA '+
              ' WHERE POGODBA_ID = '+inttostr(pog_id),Database_ime);
  if dmsql.Prazno then Result:=''
                  else Result:=dmSQL.sql.fieldbyname('KON_OSEBA').AsString;
end;


function CenikIzPogodbe(pog_id : integer) : Integer;
begin
  dmsql.query('SELECT CENIK_ID FROM POGODBA '+
              ' WHERE POGODBA_ID = '+inttostr(pog_id),Database_ime);
  if dmsql.Prazno then Result:=0
                  else Result:=dmSQL.sql.fieldbyname('CENIK_ID').AsInteger;
end;

{------------------------------------------------------------------------------------------}

function Stev_OznakaSobe(Obrat,Soba : LongInt) : string;
begin
  if PrnOznakaSobe_prm then begin
    dmsql.query('SELECT OZNAKA FROM PROSTOR WHERE OBRAT_ID='+inttostr(Obrat)+' AND PROSTOR_ID='+inttostr(Soba),Database_ime);
    if (not dmsql.Prazno) AND (dmSQL.sql.fieldbyname('OZNAKA').AsString<>'') then
      Result:=dmSQL.sql.fieldbyname('OZNAKA').AsString
    else
      Result:=IntToStr(Soba);
  end
  else
    Result:=IntToStr(Soba);
end;

Function StatusSobe(obrat,vrsta,prostor:integer):integer;
begin
  dmsql.query('SELECT STATUS_PROSTOR FROM PROSTOR WHERE OBRAT_ID='+inttostr(obrat)+' AND VRSTA_PROSTORA='+inttostr(vrsta)+' AND PROSTOR_ID='+inttostr(prostor),Database_ime);
  if dmsql.Prazno then Result:=0
                  else Result:=dmSQL.sql.fieldbyname('STATUS_PROSTOR').AsInteger;
end;

Function VrstaProstora(Obrat,Prostor:integer):integer;
begin
  dmsql.query('SELECT VRSTA_PROSTORA FROM PROSTOR WHERE OBRAT_ID='+inttostr(obrat)+' AND PROSTOR_ID='+inttostr(prostor),Database_ime);
  if dmsql.Prazno then Result:=0
                  else Result:=dmSQL.sql.fieldbyname('VRSTA_PROSTORA').AsInteger;
end;

Function SobaObstaja(obrat,vrsta,prostor:integer;var tip,status,nadstropje:integer; var Lega : string):Boolean;
begin
  if vrsta=9 then  { vse vrste prostorov }
    dmsql.query('SELECT TIP_PROSTOR_ID,STATUS_PROSTOR,NADSTROPJE,OPIS_LEGE FROM PROSTOR WHERE OBRAT_ID='+inttostr(obrat)+' AND PROSTOR_ID='+inttostr(prostor),Database_ime)
  else
    dmsql.query('SELECT TIP_PROSTOR_ID,STATUS_PROSTOR,NADSTROPJE,OPIS_LEGE FROM PROSTOR WHERE OBRAT_ID='+inttostr(obrat)+' AND VRSTA_PROSTORA='+inttostr(vrsta)+' AND PROSTOR_ID='+inttostr(prostor),Database_ime);
  if dmsql.Prazno then begin
                         Result:=False;
                         tip:=0;Status:=0;nadstropje:=0;
                         Lega := '';
                  end else begin
                         Result:=True;
                         Tip:=dmSQL.sql.fieldbyname('TIP_PROSTOR_ID').AsInteger;
                         Status:=dmSQL.sql.fieldbyname('STATUS_PROSTOR').AsInteger;
                         nadstropje:=dmSQL.sql.fieldbyname('NADSTROPJE').AsInteger;
                         Lega :=dmSQL.sql.fieldbyname('OPIS_LEGE').AsString;
                  end;
end;

Function NajvecjeDolociloRezervacije(rezervacija,obrat:integer):integer;
begin
  Result:=dmsql.lookup(KonvertSQL.Prevedi_SQL('SELECT MAX(DOLOCILO_ID) FROM REZERV_DOLOCILA '+
                                              ' WHERE REZERVACIJA_ID='+IntToStr(rezervacija)+
                                                ' AND OBRAT_ID='+IntToStr(obrat)),Database_ime);
end;

Function SteviloDolocilRezervacije(rezervacija,obrat:integer):integer;
begin
  Result:=dmsql.Lookup(KonvertSQL.Prevedi_SQL('SELECT COUNT(DOLOCILO_ID) FROM REZERV_DOLOCILA '+
                                              ' WHERE REZERVACIJA_ID='+IntToStr(rezervacija)+
                                                ' AND OBRAT_ID='+IntToStr(obrat)),Database_ime);
end;

Function SteviloRezerviranihSob(rezervacija,dolocilo:integer):integer;
begin
  Result:=dmsql.lookup(KonvertSQL.Prevedi_SQL('SELECT COUNT(PROSTOR_ID) FROM REZERV_PROSTORI WHERE (REZERVACIJA_ID='+
                        IntToStr(Rezervacija)+') AND (DOLOCILO_ID='+IntToStr(Dolocilo)+')'),Database_ime);
end;

function KateraSobaRezervirana(RezervacijaID,DolociloID:Integer;var ali:integer;var naziv:string):Integer;
begin
  dmsql.query('SELECT PROSTOR_ID,KOLIKO_OSEB,KORISTI_OSEB,NAZIV_OSEBA FROM REZERV_PROSTORI WHERE (REZERVACIJA_ID='+
               IntToStr(RezervacijaId)+') AND (DOLOCILO_ID='+IntToStr(DolociloId)+')',Database_ime);
  Result:=dmsql.sql.fieldbyname('PROSTOR_ID').asInteger;
  naziv:=dmsql.sql.fieldbyname('NAZIV_OSEBA').asString;
  If dmsql.sql.fieldbyname('KORISTI_OSEB').AsInteger>=dmsql.sql.fieldbyname('KOLIKO_OSEB').AsInteger
    then ali:=-999999
    else ali:=dmsql.sql.fieldbyname('PROSTOR_ID').asInteger;
end;

function KateraNekoriscenaSobaRezervirana(RezervacijaID,DolociloID:Integer;var ali:integer;var naziv:string):Integer;
var
  Soba : integer;
  Ime : string;
begin
  dmsql.query('SELECT PROSTOR_ID,KOLIKO_OSEB,KORISTI_OSEB,NAZIV_OSEBA FROM REZERV_PROSTORI '+
              'WHERE KORISTI_OSEB<KOLIKO_OSEB AND (REZERVACIJA_ID='+
               IntToStr(RezervacijaId)+') AND (DOLOCILO_ID='+IntToStr(DolociloId)+')',Database_ime);

  if not dmsql.Prazno then begin
    Soba := dmsql.sql.fieldbyname('PROSTOR_ID').asInteger;
    Ime  := dmsql.sql.fieldbyname('NAZIV_OSEBA').asString;

    while (not dmsql.sql.EOF) AND (dmsql.sql.fieldbyname('PROSTOR_ID').asInteger <> ali) do
      dmsql.SQL.next;

    if (not dmsql.sql.EOF) AND (dmsql.sql.fieldbyname('PROSTOR_ID').asInteger = ali) then begin
      Soba := dmsql.sql.fieldbyname('PROSTOR_ID').asInteger;
      Ime  := dmsql.sql.fieldbyname('NAZIV_OSEBA').asString;
    end;

    Result:= Soba;
    ali   := Soba;
    naziv := Ime;
  end;
end;

function SobaRezervacijeKoriscena(RezervacijaID,DolociloID,Soba:Integer;var ali:integer):Integer;
var
  Ime : string;
begin
  Result:=Soba;

  dmsql.query('SELECT PROSTOR_ID,KOLIKO_OSEB,KORISTI_OSEB FROM REZERV_PROSTORI '+
              'WHERE REZERVACIJA_ID='+IntToStr(RezervacijaId)+
               ' AND DOLOCILO_ID='+IntToStr(DolociloId)+
               ' AND PROSTOR_ID='+IntToStr(Soba),Database_ime);
  If not dmsql.Prazno then begin
    Result:=dmsql.sql.fieldbyname('PROSTOR_ID').asInteger;
    if (dmsql.sql.fieldbyname('KORISTI_OSEB').AsInteger>=dmsql.sql.fieldbyname('KOLIKO_OSEB').AsInteger) then
      ali:=-999999
    else
      ali:=dmsql.sql.fieldbyname('PROSTOR_ID').asInteger;
  end
  else begin
    Result:=KateraNekoriscenaSobaRezervirana(RezervacijaId,DolociloId, ali,ime);
  end;
end;

function IzbiraRezerviraneSobe(RezervacijaID,DolociloID:LongInt;var ali:integer;var naziv:string):Integer;
var OK:Boolean;
    Rezultat:Variant;
    Stavek : string;
begin
  result:=0;

  if PisiMetra_prm OR PisiVCVision_prm OR PisiInhova_prm OR PisiDataPan_prm OR PisiProTrade_prm OR PisiKonica_prm then begin
    if MsSQL then
      Stavek := 'select R.PROSTOR_ID, R.KOLIKO_OSEB, R.KORISTI_OSEB, R.NAZIV_OSEBA, KP.KLJUCI '+
                'FROM REZERV_PROSTORI R LEFT OUTER JOIN '+
                 ' (select PROSTOR_ID, COUNT(1) as KLJUCI from KARTPRIJ '+
                   ' where TIP_KART<>''X''' +
                     ' and REZERVACIJA_ID='+IntToStr(RezervacijaId)+
                     ' and DOLOCILO_ID='+IntToStr(DolociloId) +
                   ' group by PROSTOR_ID) KP ON R.PROSTOR_ID=KP.PROSTOR_ID '+
                ' WHERE R.REZERVACIJA_ID='+IntToStr(RezervacijaId)+
                  ' AND R.DOLOCILO_ID='+IntToStr(DolociloId)
    else
      Stavek := 'select R.PROSTOR_ID, R.KOLIKO_OSEB, R.KORISTI_OSEB, R.NAZIV_OSEBA, KP.KLJUCI '+
                'FROM REZERV_PROSTORI R, '+
                 ' (select PROSTOR_ID, count(1) as KLJUCI from KARTPRIJ '+
                   ' where TIP_KART<>''X''' +
                     ' and REZERVACIJA_ID='+IntToStr(RezervacijaId)+
                     ' and DOLOCILO_ID='+IntToStr(DolociloId) +
                   ' group by PROSTOR_ID) KP '+
                ' WHERE R.PROSTOR_ID=KP.PROSTOR_ID(+) '+
                  ' AND R.REZERVACIJA_ID='+IntToStr(RezervacijaId)+
                  ' AND R.DOLOCILO_ID='+IntToStr(DolociloId);

    repeat
      if izbira('Sobe','KORISTI_OSEB;KOLIKO_OSEB;PROSTOR_ID;NAZIV_OSEBA',Database_ime,
             ['Soba='+Stavek+';ORDER BY R.PROSTOR_ID;AND R.PROSTOR_ID LIKE ''$%'' ORDER BY R.PROSTOR_ID'],
              Rezultat) then begin
        If Rezultat[0]>=Rezultat[1] then begin
           if MessageDlg(PrevedenTekst('V tej sobi je že dovolj ljudi! Izbira druge sobe?'),mtWarning,[mbYes, mbNo],0) = mrYes then
             OK:=false
           else begin
             result:=Rezultat[2];OK:=true;ali:=-999999;
             naziv:=Rezultat[3];
           end;
        end
        else begin
          result:=Rezultat[2];ali:=Rezultat[2];OK:=True;
          naziv:=Rezultat[3];
        end;
      end
      else begin
        Result:=-999999;OK:=true;ali:=-999999;
        naziv:='';
      end;
    until OK;
  end
  else begin
    repeat
      if izbira('Sobe','KORISTI_OSEB;KOLIKO_OSEB;PROSTOR_ID;NAZIV_OSEBA',Database_ime,
             ['Soba=SELECT PROSTOR_ID, KOLIKO_OSEB, KORISTI_OSEB, NAZIV_OSEBA FROM REZERV_PROSTORI WHERE REZERVACIJA_ID='+
               IntToStr(RezervacijaId)+' AND DOLOCILO_ID='+IntToStr(DolociloId)+';ORDER BY PROSTOR_ID;AND PROSTOR_ID LIKE ''$%'' ORDER BY PROSTOR_ID'],
              Rezultat) then begin
        If Rezultat[0]>=Rezultat[1] then begin
           if MessageDlg(PrevedenTekst('V tej sobi je že dovolj ljudi! Izbira druge sobe?'),mtWarning,[mbYes, mbNo],0) = mrYes then
             OK:=false
           else begin
             result:=Rezultat[2];OK:=true;ali:=-999999;
             naziv:=Rezultat[3];
           end;
        end
        else begin
          result:=Rezultat[2];ali:=Rezultat[2];OK:=True;
          naziv:=Rezultat[3];
        end;
      end
      else begin
        Result:=-999999;OK:=true;ali:=-999999;
        naziv:='';
      end;
    until OK;
  end;
end;

Function DolociloObstaja(RezervacijaId,DolociloId:integer;var status,zaseda,spol:string;var kolikooseb,kolikosob,koristioseb:integer):boolean;
begin
  dmsql.query('SELECT REZERVACIJA.STATUS,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KOLIKO_SOB, REZERV_DOLOCILA.KORISTI_OSEB, '+
                     'REZERV_DOLOCILA.ALI_ZASEDA_LEZ, REZERV_DOLOCILA.SPOL '+
              'FROM REZERV_DOLOCILA,REZERVACIJA WHERE REZERV_DOLOCILA.REZERVACIJA_ID=REZERVACIJA.REZERVACIJA_ID AND REZERV_DOLOCILA.REZERVACIJA_ID='+IntToStr(rezervacijaId)+
              ' AND REZERV_DOLOCILA.DOLOCILO_ID='+IntToStr(DolociloId),Database_ime);
  if dmsql.Prazno then result:=False
                  else begin
                    Result:=True;
                    Status:=dmsql.sql.fieldbyname('STATUS').asstring;
                    kolikooseb:=dmsql.sql.fieldbyname('KOLIKO_OSEB').asinteger;
                    kolikosob:=dmsql.sql.fieldbyname('KOLIKO_SOB').asinteger;
                    koristioseb:=dmsql.sql.fieldbyname('KORISTI_OSEB').asinteger;
                    zaseda := dmsql.sql.fieldbyname('ALI_ZASEDA_LEZ').asstring;
                    spol := dmsql.sql.fieldbyname('SPOL').asstring;
                   end;
end;

Function PostaviKoristiOsebDolocila(RezervacijaId,DolociloId,vrednost:integer):boolean;
begin
  dmsql.exec('UPDATE REZERV_DOLOCILA SET KORISTI_OSEB='+IntToStr(vrednost)+' WHERE REZERVACIJA_ID='+IntToStr(rezervacijaId)+
              ' AND DOLOCILO_ID='+IntToStr(DolociloId),Database_ime);
end;

Function PostaviKoristiStoritve(RezervacijaId,DolociloId, vrsta,storitev, koliko:integer):boolean;
begin
  if MSSql then
    dmsql.exec('UPDATE REZERV_STORITVE SET KORISTI=IsNull(KORISTI,0) + '+IntToStr(koliko)+
               ' WHERE VRSTA_STORITVE='+IntToStr(vrsta)+
                 ' AND STORITEV_ID='+IntToStr(storitev)+
                 ' AND REZERVACIJA_ID='+IntToStr(rezervacijaId)+
                 ' AND DOLOCILO_ID='+IntToStr(DolociloId),Database_ime)
  else
    dmsql.exec('UPDATE REZERV_STORITVE SET KORISTI=nvl(KORISTI,0) + '+IntToStr(koliko)+
               ' WHERE VRSTA_STORITVE='+IntToStr(vrsta)+
                 ' AND STORITEV_ID='+IntToStr(storitev)+
                 ' AND REZERVACIJA_ID='+IntToStr(rezervacijaId)+
                 ' AND DOLOCILO_ID='+IntToStr(DolociloId),Database_ime);
end;


Function PostaviKoristiOsebProstori(RezervacijaId,DolociloId,TipPr,ProstorId:integer):boolean;
begin
  dmsql.Exec('UPDATE REZERV_PROSTORI SET KORISTI_OSEB=KORISTI_OSEB+1 WHERE REZERVACIJA_ID='+
               IntToStr(RezervacijaId)+' AND DOLOCILO_ID='+
               IntToStr(DolociloId)+' AND VRSTA_PROSTORA=0 AND TIP_PROSTOR_ID='+
               IntToStr(TipPr)+' AND PROSTOR_ID='+IntToStr(ProstorId),Database_ime);
end;

Function PostaviProstorRezervacije(RezervacijaId,DolociloId,TipPr,ProstorId:integer):boolean;
begin
  dmsql.query('SELECT PROSTOR_ID FROM REZERV_PROSTORI WHERE REZERVACIJA_ID='+
               IntToStr(RezervacijaId)+' AND DOLOCILO_ID='+
               IntToStr(DolociloId)+' AND VRSTA_PROSTORA=0 AND TIP_PROSTOR_ID='+
               IntToStr(TipPr)+' AND PROSTOR_ID='+IntToStr(ProstorId),Database_ime);

  if (not dmsql.Prazno) AND (ProstorId=dmsql.sql.fieldbyname('PROSTOR_ID').asInteger) then
    PostaviKoristiOsebProstori(RezervacijaId,DolociloId,TipPr,ProstorId)
  else
    dmsql.Exec('INSERT INTO REZERV_PROSTORI VALUES ('+IntToStr(RezervacijaId)+','+
                                                      IntToStr(DolociloId)+',0,'+
                                                      IntToStr(TipPr)+','+
                                                      IntToStr(ProstorId)+','+
                                                      '1,1,null,null,null,null)',Database_ime);
end;


Procedure PrirediDanPrihoda(zacetek:string ;var Z,K,V:integer);
var Zajtrk,Kosilo,Vecerja:Integer;
begin
  Zajtrk:=0;Kosilo:=0;Vecerja:=0;
   if zacetek ='Z' then begin
      Inc(Zajtrk, Z);
      Inc(Kosilo, K);
      Inc(Vecerja, V);
    end
    else if zacetek ='K' then begin
      Inc(Kosilo, K);
      Inc(Vecerja, V);
    end
    else if zacetek ='V' then begin
      Inc(Vecerja, V);
    end;
    Z:=Zajtrk;K:=Kosilo;V:=Vecerja;
end;

Procedure PrirediDanSelitve(zacetek:string ;var Z,K,V:integer);
var Zajtrk,Kosilo,Vecerja:Integer;
begin
  Zajtrk:=0;Kosilo:=0;Vecerja:=0;
   if zacetek ='N' then begin
      Inc(Zajtrk, Z);
      Inc(Kosilo, K);
      Inc(Vecerja, V);
    end
    else if zacetek ='V' then begin
      Inc(Zajtrk, Z);
      Inc(Kosilo, K);
    end
    else if zacetek ='K' then begin
      Inc(Zajtrk, Z);
    end;
    Z:=Zajtrk;K:=Kosilo;V:=Vecerja;
end;

Procedure PrirediDanOdhoda(konec:string ;var Z,K,V:integer);
var Zajtrk,Kosilo,Vecerja:Integer;
begin
  Zajtrk:=0;Kosilo:=0;Vecerja:=0;
   if konec ='Z' then begin
      Inc(Zajtrk, Z);
    end
    else if konec ='K' then begin
      Inc(Zajtrk, Z);
      Inc(Kosilo, K);
    end
    else if konec ='V' then begin
      Inc(Zajtrk, Z);
      Inc(Kosilo, K);
      Inc(Vecerja, V);
    end;
    Z:=Zajtrk;K:=Kosilo;V:=Vecerja;
end;

Function ZapisiPorociloKuhinji(obrat:integer;datum1,datum2:tdatetime;
                               prijava,prostor,kolz,kolk,kolv,storz,stork,storv,Dieta,Flambe,Dieta_ID,RezId,DolId:integer):boolean;
var
  Datum : TDateTime;
  dmSQL1 : TdmSql;
  Params : array[0..1] of Variant;
  ObdelajObrRez : boolean;
begin
  try
    ObdelajObrRez := false;
   { dmsql.Exec('DELETE FROM PRIJAVA_OBROKI WHERE OBRAT_ID='+IntToStr(obrat)+
               ' AND DATUM>='+FormatSQLDate(Datum1)+
               ' AND DATUM<='+FormatSQLDate(Datum2)+
               ' AND PRIJAVA_ID='+IntToStr(prijava),Database_ime); }

    if RezObroki_prm AND (RezId<>0) then begin
      dmSQL1:=TdmSql.Create(nil);

      Params[0] := RezId;
      Params[1] := DolId;
      dmSQL1.QueryPrm('SELECT * FROM PRIJAVA_OBROKI WHERE REZERVACIJA_ID=:RezId AND DOLOCILO_ID=:DolId',Database_ime, Params);
      ObdelajObrRez := not (dmSQL1.SQL.EOF AND dmSQL1.SQL.BOF);
    end;

    Datum := datum1;

    while Datum <= datum2 do begin
      try

        if RezObroki_prm AND (RezId<>0) AND ObdelajObrRez then begin

          if dmSQL1.SQL.Locate('DATUM',Datum,[]) then begin
            if dmSQL1.SQL.FieldByName('KOLICINA_Z').AsInteger = 0 then
              kolz := 0
            else if kolz = 0 then
              kolz := 1;

            if dmSQL1.SQL.FieldByName('KOLICINA_K').AsInteger = 0 then
              kolk := 0
            else if kolk = 0 then
              kolk := 1;

            if dmSQL1.SQL.FieldByName('KOLICINA_V').AsInteger = 0 then
              kolv := 0
            else if kolv = 0 then
              kolv := 1;
          end;
        end;

        dmsql.Exec('INSERT INTO PRIJAVA_OBROKI '+
                     '(OBRAT_ID, DATUM, PRIJAVA_ID, PROSTOR_ID, '+
                      'KOLICINA_Z, KOLICINA_K, KOLICINA_V, STORITEV_ID_Z, '+
                      'STORITEV_ID_K, STORITEV_ID_V, DIETA, FLAMBE, DIETA_ID) '+
                   'VALUES ('+IntToStr(obrat)+','+
                              FormatSQLDate(Datum)+','+
                              IntToStr(prijava)+','+IntToStr(prostor)+','+
                              IntToStr(kolz)+','+IntToStr(kolk)+','+IntToStr(kolv)+','+
                              IntToStr(storz)+','+IntToStr(stork)+','+IntToStr(storv)+','+
                              #39+IntToStr(Dieta)+#39+','+
                              #39+IntToStr(Flambe)+#39+','+
                              IntToStr(Dieta_ID)+')',Database_ime);
      except
      end;
      Datum := Datum + 1;
    end;

    if RezObroki_prm AND (RezId<>0) then begin
      dmSQL1.Free;
      dmSQL1:=Nil;
    end;

  except
  end;
end;

{Function ZapisiPorociloKuhinji(obrat:integer;datum:tdatetime;prijava,prostor,kolz,kolk,kolv,storz,stork,storv:integer):boolean;
begin
  dmsql.Query('SELECT PROSTOR_ID FROM PRIJAVA_OBROKI WHERE OBRAT_ID='+IntToStr(obrat)+
             ' AND DATUM='+FormatSQLDate(Datum)+' AND PRIJAVA_ID='+IntToStr(prijava),Database_ime);
  if not(dmsql.Prazno) then dmsql.Exec('DELETE FROM PRIJAVA_OBROKI WHERE OBRAT_ID='+IntToStr(obrat)+
             ' AND DATUM='+FormatSQLDate(Datum)+' AND PRIJAVA_ID='+IntToStr(prijava),Database_ime);
  dmsql.Exec('INSERT INTO PRIJAVA_OBROKI VALUES ('+IntToStr(obrat)+','+
               FormatSQLDate(Datum)+','+
               IntToStr(prijava)+','+IntToStr(prostor)+','+IntToStr(kolz)+','+
               IntToStr(kolk)+','+IntToStr(kolv)+','+IntToStr(storz)+','+
               IntToStr(stork)+','+IntToStr(storv)+')',Database_ime);
end;}

Function PobrisiPorociloKuhinji(obrat:integer;datum:tdatetime;prijava:integer):boolean;
begin
  dmsql.Exec('DELETE FROM PRIJAVA_OBROKI WHERE OBRAT_ID='+IntToStr(obrat)+
             ' AND DATUM>='+FormatSQLDate(Datum)+' AND PRIJAVA_ID='+IntToStr(prijava),Database_ime);
end;

Function PodatkiGosta(st_gosta:double;var Naziv,Priimek,Ime,naslov,kraj,rojen,opomba:string;var drzava:integer;var Spol,Dokum:string):Boolean;
begin
  dmsql.query(KonvertSQL.Prevedi_SQL('SELECT NAZIV,PRIIMEK,IME, NAS_ULICA Naslov, (NAS_POSTA || '' '' || NAS_KRAJ) Kraj,(TO_CHAR(DAT_ROJSTVA,''DD.MM.YYYY'') || '' '' || KRAJ_ROJSTVA) Rojen, (TIP_OS_DOK || '' '' || ID_OS_DOK) Dokument, OPOMBA, DRZAVA_ID, SPOL '+
            'FROM GOST WHERE GOST_ID='+FloatToStr(st_gosta)),Database_ime);
  if dmsql.Prazno then result:=False
                  else begin
     result:=True;
     Naziv   :=dmsql.sql.fieldbyname('NAZIV').AsString;
     Priimek :=dmsql.sql.fieldbyname('PRIIMEK').AsString;
     Ime     :=dmsql.sql.fieldbyname('IME').AsString;
     naslov  :=dmsql.sql.fieldbyname('NASLOV').asstring;
     kraj    :=dmsql.sql.fieldbyname('KRAJ').asstring;
     rojen   :=dmsql.sql.fieldbyname('ROJEN').asstring;
     Opomba  :=dmsql.sql.fieldbyname('OPOMBA').asstring;
     drzava  :=dmsql.sql.fieldbyname('DRZAVA_ID').asinteger;
     spol    :=dmsql.sql.fieldbyname('SPOL').asstring;
     dokum   :=dmsql.sql.fieldbyname('DOKUMENT').asstring;
  end;
end;

function StatusGosta(st_gosta:double) : string;
begin
  dmsql.query(KonvertSQL.Prevedi_SQL('SELECT STALNOST '+
            'FROM GOST WHERE GOST_ID='+FloatToStr(st_gosta)),Database_ime);
  if dmsql.Prazno then
    result:=''
  else
    result:=dmsql.sql.fieldbyname('STALNOST').AsString;
end;

Function DatumZadnjegaObracuna(obrat:integer):TDateTime;
begin
  Result:=dmsql.lookup('SELECT MAX(DATUM_URA_DO) FROM OBRACUN WHERE OBRAT_ID='+IntToStr(obrat),Database_ime);
end;

Function DatumKompletnegaZadnjegaObracuna(obrat:integer):TDateTime;
begin
  Result:=dmsql.lookup('SELECT MAX(DATUM_URA_DO) FROM OBRACUN WHERE KONCNI_SALDO is not Null AND OBRAT_ID='+IntToStr(obrat),Database_ime);
end;

function DanasnjiObracunOK(obrat:integer) : boolean;
var
  Tekst : string;
  DatumObr,DatumMej: TDateTime;
begin
  Result := true;

  DatumObr := DatumKompletnegaZadnjegaObracuna(Obrat);

  if BlokadaMejUre_prm <> 0 then
    DatumMej := Date + EncodeTime(BlokadaMejUre_prm,0,0,0)
  else
    DatumMej := Date + EncodeTime(7,0,0,0);

  if (Int(DatumObr) = Date) OR (DatumMej > Now) then
    Result := true
  else begin
    if Prevedi_prm then
      Tekst := 'Danas još nije bio pravljen DNEVNI OBRAÈUN! DALI NASTAVIM?'
    else
      Tekst := 'Na današnji dan še ni bil izdelan DNEVNI OBRAÈUN!  NADALJUJEM?';

    if MessageDlg(PrevedenTekst(Tekst),mtConfirmation,[mbYes,mbNo],0)=mrYes then
      Result:=True
    else
      Result:=False;
  end;
end;

function PozorDanasnjiObracunOK(obrat:integer) : boolean;
var
  Tekst : string;
  DatumObr,DatumMej: TDateTime;
begin
  Result := true;

  DatumObr := DatumKompletnegaZadnjegaObracuna(Obrat);

  if BlokadaMejUre_prm <> 0 then
    DatumMej := Date + EncodeTime(BlokadaMejUre_prm,0,0,0)
  else
    DatumMej := Date + EncodeTime(7,0,0,0);

  if (Int(DatumObr) = Date) OR (DatumMej > Now) then
    Result := true
  else begin
    if Prevedi_prm then
      Tekst := 'Danas još nije bio pravljen DNEVNI OBRAÈUN! '
    else
      Tekst := 'Na današnji dan še ni bil izdelan DNEVNI OBRAÈUN!  ';

    MessageDlg(PrevedenTekst(Tekst),mtWarning,[mbOk],0);
    Result:=True;
  end;
end;

function ObracunskiDatum(obrat:integer; Datum : TDateTime):TDateTime;
begin
  Result:=dmsql.lookup('SELECT DATUM FROM OBRACUN WHERE OBRAT_ID='+IntToStr(obrat)+
                       ' and DATUM_URA_DO>='+FormatSQLDateTime(Datum)+
                       ' ORDER BY DATUM ',Database_ime);
end;

function Je_v_EvroObdobju(Obrat : integer;  DanUra : TDateTime) : boolean;
var
  DanUraObr : TDateTime;
begin
  if Int(DanUra) = EuroDatum_prm then begin

    DanUraObr := dmsql.lookup('SELECT MIN(DATUM_URA_DO) FROM OBRACUN WHERE OBRAT_ID='+IntToStr(obrat)+
                              ' and DATUM_URA_DO>='+FormatSQLDateTime(EuroDatum_prm), Database_ime);
    if DanUraObr = 0 then
      Result := false
    else
      Result := DanUra > DanUraObr;

  end
  else
    Result := Int(DanUra) > EuroDatum_prm;
end;

Function PogodbaVCenikuObstaja(sifra:integer):boolean;
begin
  dmsql.query('SELECT POGODBA_ID FROM CENIK WHERE POGODBA_ID='+IntToStr(sifra),Database_ime);
  if dmsql.Prazno then result:=False
                  else result:=True;
end;

Function PodatkiObdobjeBivanjaPrijave(Obrat,prijavaId:integer; var GostId : double; var BivaOd,BivaDo : TDateTime):boolean;
begin
  dmsql.Query('select GOST_ID,DAT_PRI,DAT_ODH from PRIJAVA where OBRAT_ID='+
              IntToStr(Obrat)+' and PRIJAVA_ID='+IntToStr(PrijavaId),Database_ime);
  if dmsql.prazno then begin
    result:=False;
    GostId := 0;
    BivaOd := 0;
    BivaDo := 0;
  end else begin
    result:=True;
    GostId := dmSQL.SQL.FieldByName('GOST_ID').Value;
    BivaOd := Int(dmSQL.SQL.FieldByName('DAT_PRI').AsDateTime);
    BivaDo := Int(dmSQL.SQL.FieldByName('DAT_ODH').AsDateTime);
  end;
end;

Function PodatkiBivanjaPrijave(prijavaId:integer;var jezikId,valutaId,valutaIdTT,tipprostorId,prostorId,storitevId,Dajatev1Id,Dajatev2Id,PopustId,PogodbaId,cenikai,daj1ai,daj2ai:integer;var cena,cenad1,cenad2,popods,AgPop:double;var Obroki:string):boolean;
begin
  result:=True;dajatev1Id:=0;dajatev2Id:=0;daj1ai:=0;daj2ai:=0;
  dmsql.Query('SELECT JEZIKOVNA_SKUPINA,VALUTA_ID,TIP_PROSTOR_ID,PROSTOR_ID,STORITEV_ID,VRSTA_STORITVE,POPUST_ID,POGODBA_ID,CENIK_AI,CENA_SIT,CENA_VLT,POPUST_ODS,AG_POPUST_ODS,OBROKI FROM PREMESTITEV '+#13+
              'WHERE PRIJAVA_ID='+IntToStr(prijavaId)+' AND STATUS=''A'+#39,Database_ime);
              {'WHERE PRIJAVA_ID='+IntToStr(prijavaId)+' AND PRIJAVLJEN=''D'' AND STATUS=''A'+#39,Database_ime);}
  if dmsql.prazno then result:=False else
    while not(dmsql.sql.EOF) do begin
      if dmsql.sql.FieldByName('VRSTA_STORITVE').asinteger=3 then begin
        jezikId:=dmsql.sql.FieldByName('JEZIKOVNA_SKUPINA').asinteger;
        valutaId:=dmsql.sql.FieldByName('VALUTA_ID').asinteger;
        tipprostorId:=dmsql.sql.FieldByName('TIP_PROSTOR_ID').asinteger;
        prostorId:=dmsql.sql.FieldByName('PROSTOR_ID').asinteger;
        storitevId:=dmsql.sql.FieldByName('STORITEV_ID').asinteger;
        PopustId:=dmsql.sql.FieldByName('POPUST_ID').asinteger;
        PogodbaId:=dmsql.sql.FieldByName('POGODBA_ID').asinteger;
        cenikai:=dmsql.sql.FieldByName('CENIK_AI').asinteger;
        if dmsql.sql.FieldByName('VALUTA_ID').asinteger=VodilnaValuta_prm
           then cena:=dmsql.sql.FieldByName('CENA_SIT').asFloat
           else cena:=dmsql.sql.FieldByName('CENA_VLT').asFloat;
        popods:=dmsql.sql.FieldByName('POPUST_ODS').asFloat;
        AgPop:=dmsql.sql.FieldByName('AG_POPUST_ODS').asFloat;
        Obroki:=dmsql.sql.FieldByName('OBROKI').asString;
      end else if dmsql.sql.FieldByName('VRSTA_STORITVE').asinteger=4 then
        if dajatev1Id=0 then begin
                               dajatev1Id:=dmsql.sql.FieldByName('STORITEV_ID').asinteger;
                               daj1ai:=dmsql.sql.FieldByName('CENIK_AI').asinteger;
                               valutaIdTT:=dmsql.sql.FieldByName('VALUTA_ID').asinteger;
                               if dmsql.sql.FieldByName('VALUTA_ID').asinteger=VodilnaValuta_prm
                                  then cenad1:=dmsql.sql.FieldByName('CENA_SIT').asFloat
                                  else cenad1:=dmsql.sql.FieldByName('CENA_VLT').asFloat;
                        end else begin
                               dajatev2Id:=dmsql.sql.FieldByName('STORITEV_ID').asinteger;
                               daj2ai:=dmsql.sql.FieldByName('CENIK_AI').asinteger;
                               if dmsql.sql.FieldByName('VALUTA_ID').asinteger=VodilnaValuta_prm
                                  then cenad2:=dmsql.sql.FieldByName('CENA_SIT').asFloat
                                  else cenad2:=dmsql.sql.FieldByName('CENA_VLT').asFloat;
                        end;
      dmsql.SQL.next;
    end;
end;

Function PodatkiPrijave(prijavaId:integer;var jezikId,valutaId,sobaId,bivanjeId:integer):boolean;
begin
  dmsql.Query('SELECT JEZIKOVNA_SKUPINA,VALUTA_ID,PROSTOR_ID,STORITEV_ID FROM PREMESTITEV '+#13+
              'WHERE PRIJAVA_ID='+IntToStr(prijavaId)+{' AND PRIJAVLJEN=''D'}' AND STATUS=''A'' AND VRSTA_STORITVE=3',Database_ime);
  if dmsql.prazno then begin
    result:=False;
    jezikId:=1;SobaId:=0;
    ValutaId:=VodilnaValuta_prm;BivanjeId:=0;
  end else begin
    result:=True;
    jezikId:=dmsql.sql.FieldByName('JEZIKOVNA_SKUPINA').asinteger;
    valutaId:=dmsql.sql.FieldByName('VALUTA_ID').asinteger;
    sobaId:=dmsql.sql.FieldByName('PROSTOR_ID').asinteger;
    bivanjeId:=dmsql.sql.FieldByName('STORITEV_ID').asinteger;
  end;
end;

Function SteviloPremestitev(PrijavaId:integer):integer;
begin
  Result:=dmsql.lookup('SELECT MAX(PREMESTITEV_ID) FROM PREMESTITEV WHERE PRIJAVA_ID='+
                       IntToStr(PrijavaId),Database_ime);
end;

Function SteviloProtiknjizb(PrijavaId:integer):integer;
begin
  Result:=dmsql.lookup('SELECT MIN(coalesce(RACUN_ZAP_PLACILO,0)) FROM PREMESTITEV WHERE PRIJAVA_ID='+
                       IntToStr(PrijavaId),Database_ime);
end;


Procedure BrisiStatusB(PrijavaId:integer);
begin
  dmsql.Exec('DELETE FROM PREMESTITEV WHERE PREMESTITEV.PRIJAVA_ID='+IntToStr(PrijavaId)+
             ' AND PREMESTITEV.CENIK_AI in (SELECT CENIK_SEST.SES_CENIK_AI as CENIK_AI FROM CENIK_SEST '+
                                           ' WHERE CENIK_SEST.CENIK_AI in (select CENIK_AI FROM PREMESTITEV '+
                                                                        ' WHERE PRIJAVA_ID='+IntToStr(PrijavaId)+
                                                                          ' AND STATUS='+#39+'B'+#39+' AND VRSTA_STORITVE=3) '+
                                             ' AND CENIK_SEST.VRSTA_STORITVE>4 ) '+
              ' AND (PREMESTITEV.VRSTA_STORITVE BETWEEN 5 AND 12) ' +
              ' AND PREMESTITEV.DAT_ZAC > (select min(DAT_ZAC) FROM PREMESTITEV '+
                                          ' WHERE PRIJAVA_ID='+IntToStr(PrijavaId)+
                                            ' AND STATUS='+#39+'B'+#39+' AND VRSTA_STORITVE=3) ',Database_ime);


  dmsql.Exec('DELETE FROM PREMESTITEV WHERE PRIJAVA_ID='+IntToStr(PrijavaId)+
             ' AND STATUS='+#39+'B'+#39,Database_ime);
end;

function DoubleToStr(Vred : double) : string;
begin
  Result := '0.00';

  try
    str(Vred:13:2,Result);
  except
  end;
end;

function NovaPozicija(P_ID : LongInt)  : Integer;
begin
  Result := 1;
  dmSQL.Query('select Max(PREMESTITEV_ID) as POZICIJA from PREMESTITEV'+
              ' where PRIJAVA_ID='+IntToStr(P_ID), 'DBRECEPC');

  if (not dmSQL.Prazno) AND
     (dmSQL.SQL.FieldByName('POZICIJA').AsInteger<>0) then
    Result := dmSQL.SQL.FieldByName('POZICIJA').AsInteger + 1;
end;

Procedure BrisiDodatneStoritve(PrijavaId,Biv_ai:integer;Datumod:TdateTime);
var
  dmSQL1 : TdmSql;
  Pozicija : LongInt;
  Params : array[0..3] of Variant;
begin
  dmSQL1:=TdmSql.Create(nil);

  Params[0] := PrijavaId;
  Params[1] := Biv_ai;
  Params[2] := DatumOd;
  Params[3] := Date;
  dmSQL1.QueryPrm('SELECT * FROM PREMESTITEV WHERE PREMESTITEV.PRIJAVA_ID=:P_id '+
               ' AND PREMESTITEV.CENIK_AI in (SELECT CENIK_SEST.SES_CENIK_AI as CENIK_AI FROM CENIK_SEST '+
                                              'WHERE CENIK_SEST.CENIK_AI=:B_id '+
                                               ' AND CENIK_SEST.VRSTA_STORITVE>4 ) '+
               ' AND (PREMESTITEV.VRSTA_STORITVE BETWEEN 5 AND 12)'+
               ' AND PREMESTITEV.DAT_ZAC>=:Dat_od'+
               ' AND PREMESTITEV.DAT_KON<=:Danes',Database_ime, Params);

  while not dmSQL1.SQL.EOF do begin

    Pozicija := NovaPozicija(0);

    dmSQL.Exec('insert into PREMESTITEV '+
               '(PRIJAVA_ID,PREMESTITEV_ID,OBRAT_ID,STATUS,PRIJAVLJEN,IZPIS_DANE,NAC_OBR_STORITEV,'+
                'DAT_ZAC,DAT_KON,VRSTA_PROSTORA,VRSTA_STORITVE,STORITEV_ID,CENIK_AI,'+
                'KOLICINA,VALUTA_ID,CENA_SIT,CENA_VLT,POGODBA_ID,OSEBA_ID,RECEPTOR_ID) '+
               'values ('+IntToStr(0)+','+
                          IntToStr(Pozicija)+','+
                          IntToStr(dmSQL1.SQL.FieldByName('OBRAT_ID').AsInteger)+','+
                          #39+'N'+#39+',' + #39+'N'+#39+',' + '0' +','+ '0' +','+
                          FormatSQLDateTime(Now)+','+
                          FormatSQLDateTime(Now)+','+
                         '0' +','+
                          IntToStr(dmSQL1.SQL.FieldByName('VRSTA_STORITVE').AsInteger)+','+
                          IntToStr(dmSQL1.SQL.FieldByName('STORITEV_ID').AsInteger)+','+
                          IntToStr(dmSQL1.SQL.FieldByName('CENIK_AI').AsInteger)+','+
                          '-'+IntToStr(dmSQL1.SQL.FieldByName('KOLICINA').AsInteger)+','+
                          IntToStr(dmSQL1.SQL.FieldByName('VALUTA_ID').AsInteger)+','+
                          DoubleToStr(dmSQL1.SQL.FieldByName('CENA_SIT').AsFloat)+','+
                          DoubleToStr(dmSQL1.SQL.FieldByName('CENA_VLT').AsInteger)+','+
                          IntToStr(dmSQL1.SQL.FieldByName('POGODBA_ID').AsInteger)+','+
                          IntToStr(dmSQL1.SQL.FieldByName('OSEBA_ID').AsInteger)+','+
                          IntToStr(dmSQL1.SQL.FieldByName('RECEPTOR_ID').AsInteger)+')', 'DBRECEPC');


    dmsql.Exec('update PREMESTITEV set PREMESTITEV.PRIJAVA_ID=0, '+
                     ' PREMESTITEV.PREMESTITEV_ID=(select Max(PREMESTITEV_ID)+1 from PREMESTITEV where PRIJAVA_ID=0) '+
		   {  ' PREMESTITEV.KOLICINA=-PREMESTITEV.KOLICINA, '+
                     ' PREMESTITEV.DAT_KON='+FormatSQLDateTime(Now) +  }
               ' WHERE PREMESTITEV.PRIJAVA_ID='+IntToStr(dmSQL1.SQL.FieldByName('PRIJAVA_ID').AsInteger)+
                 ' AND PREMESTITEV.PREMESTITEV_ID='+IntToStr(dmSQL1.SQL.FieldByName('PREMESTITEV_ID').AsInteger),Database_ime);

    dmSQL1.SQL.Next;
  end;



  dmsql.Exec('DELETE FROM PREMESTITEV WHERE PREMESTITEV.PRIJAVA_ID='+IntToStr(PrijavaId)+
             ' AND PREMESTITEV.CENIK_AI in (SELECT CENIK_SEST.SES_CENIK_AI as CENIK_AI FROM CENIK_SEST '+
  	  		                    'WHERE CENIK_SEST.CENIK_AI= '+IntToStr(Biv_ai)+
				             ' AND CENIK_SEST.VRSTA_STORITVE>4 ) '+
             ' AND (PREMESTITEV.VRSTA_STORITVE BETWEEN 5 AND 12)'+
             ' AND PREMESTITEV.DAT_ZAC>='+FormatSQLDate(DatumOd),Database_ime);

end;

Procedure BrisiDolocenoStoritev(PrijavaId,PremestitevId:integer);
begin
  dmsql.Exec('DELETE FROM PREMESTITEV '+
             ' WHERE PRIJAVA_ID='+IntToStr(PrijavaId)+
             ' AND PREMESTITEV_ID='+IntToStr(PremestitevId),Database_ime);
end;

Procedure SpremeniNacinObracunaStoritvi(PrijavaId,PremestitevId:integer;novzapis:string);
begin
  dmsql.Exec('UPDATE PREMESTITEV SET NAC_OBR_STORITEV='+novzapis+
             ' WHERE PRIJAVA_ID='+IntToStr(PrijavaId)+
             ' AND PREMESTITEV_ID='+IntToStr(PremestitevId),Database_ime);
end;

Procedure SpremeniNacinObracunaPaketnimStoritvam(PrijavaId, Biv_ai : integer; DatOd, DatDo : TDateTime; novzapis:string);
begin
  dmsql.Exec('UPDATE PREMESTITEV SET NAC_OBR_STORITEV='+novzapis+
             ' WHERE PREMESTITEV.PRIJAVA_ID='+IntToStr(PrijavaId)+
             ' AND PREMESTITEV.CENIK_AI in (SELECT CENIK_SEST.SES_CENIK_AI as CENIK_AI FROM CENIK_SEST '+
  	  		                    'WHERE CENIK_SEST.CENIK_AI= '+IntToStr(Biv_ai)+
				             ' AND CENIK_SEST.VRSTA_STORITVE>4 ) '+
             ' AND (PREMESTITEV.VRSTA_STORITVE BETWEEN 5 AND 12)'+
             ' AND PREMESTITEV.DAT_ZAC>='+FormatSQLDate(DatOd) +
             ' AND PREMESTITEV.DAT_ZAC<='+FormatSQLDate(DatDo),Database_ime);
end;

procedure SpremeniTrajajocoDodatnoStoritev(PrijavaId,PremestitevId:integer;ZapisN_O,Aktivna:string;D2:TDateTime);
begin
  dmsql.Exec('UPDATE PREMESTITEV SET NAC_OBR_STORITEV='+ZapisN_O+
                                  ', STATUS='+#39+Aktivna+#39+
                                  ', DAT_KON='+FormatSQLDate(D2)+
             ' WHERE PRIJAVA_ID='+IntToStr(PrijavaId)+
             ' AND PREMESTITEV_ID='+IntToStr(PremestitevId),Database_ime);
end;


Function AliJeSobaPrazna(obratId,SobaId:integer):boolean;
begin
  dmsql.query(KonvertSQL.Prevedi_SQL('SELECT COUNT(1) STEVILO FROM PREMESTITEV WHERE OBRAT_ID='+IntToStr(ObratId)+
              ' AND STATUS=''A'' AND PRIJAVLJEN=''D'' AND VRSTA_STORITVE=3 AND PROSTOR_ID='+
              IntToStr(SobaId)),Database_ime);
  if dmsql.sql.FieldByName('STEVILO').asinteger=0 then Result:=True
                                                  else Result:=False;
end;

Function PrviGostVSobi(obratId,SobaId:integer):boolean;
begin
  dmsql.query(KonvertSQL.Prevedi_SQL(
                'select count (1) STEVILO '+
                '  from PREMESTITEV, PRIJAVA '+
                ' where PRIJAVA.PRIJAVLJEN = ''D'''+
                '   and PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID '+
                '   and PREMESTITEV.OBRAT_ID = '+IntToStr(ObratId)+
                '   and PREMESTITEV.STATUS = ''A'''+
                '   and PREMESTITEV.PRIJAVLJEN = ''D'''+
                '   and PREMESTITEV.VRSTA_STORITVE = 3 '+
                '   and PREMESTITEV.PROSTOR_ID = '+IntToStr(SobaId)),Database_ime);
  if dmsql.sql.FieldByName('STEVILO').asinteger=1 then Result:=True
                                                  else Result:=False;
end;

function DatumAktualnegaCenika(ObratId:integer):TDateTime;
begin
  {dmSql.query('SELECT MAX(DAT_VELJ_OD) DATUM FROM CENIK WHERE OBRAT_ID='+inttostr(obratId)+' AND DAT_VELJ_OD<='+FormatSQLDate(date),Database_ime);
  Result:=dmsql.sql.FieldByName('DATUM').value;}
  Result := Date;
end;

function ObrokiGostaZaDan(ObratId,PrijavaId:integer;Datum:TDateTime;var Z,K,V:integer):Boolean;
begin
  dmSql.query('SELECT KOLICINA_Z ZAJ,KOLICINA_K KOS,KOLICINA_V VEC FROM PRIJAVA_OBROKI WHERE OBRAT_ID='+
               inttostr(obratId)+' AND DATUM='+FormatSQLDate(Datum)+
               ' AND PRIJAVA_ID='+IntToStr(PrijavaId),Database_ime);
  if dmsql.prazno then begin Z:=0;K:=0;V:=0;Result:=False;end else begin
     Z:=dmsql.sql.FieldByName('ZAJ').asinteger;
     K:=dmsql.sql.FieldByName('KOS').asinteger;
     V:=dmsql.sql.FieldByName('VEC').asinteger;
     Result:=True;
  end;
end;

{function LahkoStorniramPrijavo(ObratId,PrijavaId:integer):Boolean;
var datumobracuna:TdateTime;
begin
  DatumObracuna:=DatumZadnjegaObracuna(obratId);
  dmSql.query('SELECT 1 FROM PREMESTITEV WHERE PRIJAVA_ID='+inttostr(PrijavaId)+
              ' AND DAT_ZAC<'+DatumObracuna,Database_ime);
  if dmsql.prazno then Result:=True
                  else Rasult:=False;
end;}

function AliObstajaKaksenRacun(PrijavaId:integer):Boolean;
begin
  dmSql.query('SELECT 1 FROM PREMESTITEV WHERE PRIJAVA_ID='+inttostr(PrijavaId)+
              ' AND NAC_OBR_STORITEV = 0 '+
              ' AND RACUN_ID_PLACILO IS NOT NULL',Database_ime);
  if dmsql.prazno then Result:=False
                  else Result:=True;
end;

function AliObstajoNeplacaneDS(PrijavaId:integer):Boolean;
begin
  dmSql.query('SELECT sum(kolicina*(cena_sit+cena_vlt)) as VR FROM PREMESTITEV WHERE PRIJAVA_ID='+inttostr(PrijavaId)+
              ' AND VRSTA_STORITVE >= 5 '+
              ' AND IZPIS_DANE = 0 '+
              ' AND DAT_KON < '+FormatSQLDate(Date+1)+
              ' AND RACUN_ID_PLACILO IS NULL',Database_ime);
  if dmsql.prazno OR (dmsql.sql.FieldByName('VR').AsFloat=0) then
    Result:=False
  else
    Result:=True;
end;

function AliObstajoOdjavePrijave(PrijavaId:integer):Boolean;
begin
  dmSql.query('SELECT 1 FROM PRIJAVA_ODJAVA WHERE PRIJAVA_ID='+inttostr(PrijavaId)+
              ' AND STATUS IS NULL',Database_ime);
  if dmsql.prazno then Result:=False
                  else Result:=True;
end;

function NacObracZaPrijavo(PrijavaId:integer):integer;
begin
  dmSql.query('SELECT TIP_GOST.NAC_OBR_STORITEV NACOBR FROM TIP_GOST, PRIJAVA WHERE PRIJAVA.PRIJAVA_ID='+inttostr(PrijavaId)+
              ' AND PRIJAVA.TIP_GOST_ID=TIP_GOST.TIP_GOST_ID',Database_ime);
  if dmsql.prazno then Result:=0
                  else Result:=dmsql.sql.FieldByName('NACOBR').asinteger;
end;

function ZapisVPremestitev(PrijavaId,PremestitevId,ObratId,VrstaProstora,
                           TipPr,ProstorId:Integer;
                           stat:string;
                           Datum1,Datum2:TDateTime;
                           VrstaStoritve,StoritevId,CenikAi:Integer;
                           CenaZaVnosSLT,CenaZaVnosVLT:double;
                           Jezik,ValutaId,PopustId:Integer;
                           PopustOds:double;
                           AgPopustId:Integer;
                           AgPopustOds:Double;
                           Kolicina,izpisdane:Integer;
                           NacObrac,Oblika,PogodbaId,StrMesto,OsebaId:Integer;obrok,Prijavljen:string):boolean;
var CenaSLT_str,CenaVLT_str,Popust_str,AgPopust_str:String;
begin
  result:=False;

  str(CenaZaVnosSLT:15:5,CenaSLT_str);
  str(CenaZaVnosVLT:15:5,CenaVLT_str);
  str(PopustOds:13:5,Popust_str);
  str(AgPopustOds:13:5,AgPopust_str);

  dmsql.exec('INSERT INTO PREMESTITEV '+
              '(PRIJAVA_ID,PREMESTITEV_ID,OBRAT_ID,VRSTA_PROSTORA,TIP_PROSTOR_ID,PROSTOR_ID,STATUS,'+
               'DAT_ZAC,DAT_KON,VRSTA_STORITVE,STORITEV_ID,CENIK_AI,CENA_SIT,CENA_VLT,JEZIKOVNA_SKUPINA,'+
               'VALUTA_ID,POPUST_ID,POPUST_ODS,AG_POPUST_ID,AG_POPUST_ODS,DAT_PLACILO,PRIJAVLJEN,KOLICINA,'+
               'IZPIS_DANE,NAC_OBR_STORITEV,RACUN_ID_PLACILO,RACUN_ZAP_PLACILO,POGODBA_ID,OSEBA_ID,OBLIKA_STORITVE,'+
               'OBROKI,RECEPTOR_ID,WLAN_ID) '+
             ' VALUES('+IntToStr(PrijavaId)+','+
              IntToStr(PremestitevId)+','+IntToStr(ObratId)+','+IntToStr(VrstaProstora)+','+
              IntToStr(TipPr)+','+IntToStr(ProstorId)+','+#39+stat+#39+','+
              FormatSQLDateTime(Datum1)+','+
              FormatSQLDateTime(Datum2)+','+
              IntToStr(VrstaStoritve)+','+IntToStr(StoritevId)+','+IntToStr(CenikAi)+','+
              CenaSLT_str+','+CenaVLT_str+','+
              IntToStr(Jezik)+','+IntToStr(ValutaId)+','+IntToStr(PopustId)+','+
              Popust_str+','+IntToStr(AgPopustId)+','+AgPopust_str+','+
              'null'+','+#39+Prijavljen+#39+','+IntToStr(kolicina)+','+IntToStr(IzpisDaNe)+','+
              IntToStr(NacObrac)+','+'null'+','+'null'+','+IntToStr(PogodbaId)+','+
              IntToStr(StrMesto)+','+IntToStr(Oblika)+','+#39+obrok+#39+','+IntToStr(OsebaId)+','+'null'+')',Database_ime);
  Result:=True;
end;

function ZapisVPremestitevPlac(PrijavaId,PremestitevId,ObratId,VrstaProstora,
                           TipPr,ProstorId:Integer;
                           stat:string;
                           Datum1,Datum2:TDateTime;
                           VrstaStoritve,StoritevId,CenikAi:Integer;
                           CenaZaVnosSLT,CenaZaVnosVLT:double;
                           Jezik,ValutaId,PopustId:Integer;
                           PopustOds:double;
                           AgPopustId:Integer;
                           AgPopustOds:Double;
                           Kolicina,izpisdane:Integer;
                           NacObrac,Oblika,PogodbaId,StrMesto,OsebaId:Integer;obrok,Prijavljen:string;
                           Dat_Pl : TDateTime; Id_Pl, Zap_Pl : Integer):boolean;
var CenaSLT_str,CenaVLT_str,Popust_str,AgPopust_str:String;
begin
  result:=False;

  str(CenaZaVnosSLT:15:5,CenaSLT_str);
  str(CenaZaVnosVLT:15:5,CenaVLT_str);
  str(PopustOds:13:5,Popust_str);
  str(AgPopustOds:13:5,AgPopust_str);

  dmsql.exec('INSERT INTO PREMESTITEV '+
              '(PRIJAVA_ID,PREMESTITEV_ID,OBRAT_ID,VRSTA_PROSTORA,TIP_PROSTOR_ID,PROSTOR_ID,STATUS,'+
               'DAT_ZAC,DAT_KON,VRSTA_STORITVE,STORITEV_ID,CENIK_AI,CENA_SIT,CENA_VLT,JEZIKOVNA_SKUPINA,'+
               'VALUTA_ID,POPUST_ID,POPUST_ODS,AG_POPUST_ID,AG_POPUST_ODS,DAT_PLACILO,PRIJAVLJEN,KOLICINA,'+
               'IZPIS_DANE,NAC_OBR_STORITEV,RACUN_ID_PLACILO,RACUN_ZAP_PLACILO,POGODBA_ID,OSEBA_ID,OBLIKA_STORITVE,'+
               'OBROKI,RECEPTOR_ID,WLAN_ID) '+
             ' VALUES('+IntToStr(PrijavaId)+','+
              IntToStr(PremestitevId)+','+IntToStr(ObratId)+','+IntToStr(VrstaProstora)+','+
              IntToStr(TipPr)+','+IntToStr(ProstorId)+','+#39+stat+#39+','+
              FormatSQLDateTime(Datum1)+','+
              FormatSQLDateTime(Datum2)+','+
              IntToStr(VrstaStoritve)+','+IntToStr(StoritevId)+','+IntToStr(CenikAi)+','+
              CenaSLT_str+','+CenaVLT_str+','+
              IntToStr(Jezik)+','+IntToStr(ValutaId)+','+IntToStr(PopustId)+','+
              Popust_str+','+IntToStr(AgPopustId)+','+AgPopust_str+','+
              FormatSQLDateTime(Dat_Pl)+','+#39+Prijavljen+#39+','+IntToStr(kolicina)+','+IntToStr(IzpisDaNe)+','+
              IntToStr(NacObrac)+','+IntToStr(Id_Pl)+','+IntToStr(Zap_Pl)+','+IntToStr(PogodbaId)+','+
              IntToStr(StrMesto)+','+IntToStr(Oblika)+','+#39+obrok+#39+','+IntToStr(OsebaId)+','+'null'+')',Database_ime);
  Result:=True;
end;


function VrniStatus_id(Niz:string; var ID : string) : boolean;
begin
  Result := false;
  try
    dmSQL.Query('select * from STATUS_GOSTA where upper(NAZIV) like '''+Niz+'%''', 'DBRECEPC');

    if (not dmSQL.Prazno) AND
       (dmSQL.SQL.FieldByName('STATUS_GOSTA_ID').AsString<>'') then begin
      Result := true;
      ID := dmSQL.SQL.FieldByName('STATUS_GOSTA_ID').AsString;
    end;
  except
  end;
end;

Function KontrolaStoritev_ZDR_Prijave(Obrat,Prijava:integer; var ID : integer):boolean;
var
  Gost : double;
begin
  Result := true;
  ID := 0;

  if KontrolaStor_ZDR_prm then begin
    try
      dmSQL.Query('select GOST_ID from PRIJAVA where OBRAT_ID='+IntToStr(Obrat)+
                                               ' and PRIJAVA_ID='+IntToStr(Prijava), Database_ime);

      if not dmSQL.Prazno then begin
        Gost := dmSQL.SQL.FieldByName('GOST_ID').Value;

        try      { ZDR0 }
          dmsql.query('select count(1) STEVILO from urnikter '+#13+
            ' where (urnikter.GOST_ID = '+FloatToStr(Gost)+') and '+#13+
            '	  (urnikter.placnik in (select placniki.placnik from placniki '+#13+
            '				where placniki.PREVREC=''D'')) and '+#13+
               {'       ((urnikter.placnik like ''5%'') OR '+#13+
                '        (urnikter.placnik like ''9%'')) and '+#13+}
            '       ((urnikter.zakljucek = 0) or '+#13+
            '        (urnikter.zakljucek in (select zaklanal.tekoca_st '+#13+
            '					from zaklanal '+#13+
            '					where stev_knj in ( '+#13+
            '						select zakljuci.AIZAKLJUC '+#13+
            '                                  		from zakljuci '+#13+
            '                                 		where zakljuci.PACIENT = '+FloatToStr(Gost)+#13+
            '                                   	  and zakljuci.STATUS = ''A'' )))) ',Database_ime);

          Result := dmSQL.sql.fieldbyname('STEVILO').AsInteger = 0;
        except
        end;

        if Result then begin
          try             { ZDR1 }
            dmsql.query('select count(1) STEVILO from ZDR1.URNIKTER '+#13+
              ' where (urnikter.GOST_ID = '+FloatToStr(Gost)+') and '+#13+
              '	  (urnikter.placnik in (select placniki.placnik from ZDR1.PLACNIKI '+#13+
              '				where placniki.PREVREC=''D'')) and '+#13+
              '       (urnikter.zakljucek = 0) ',Database_ime);


 (*           dmsql.query('select count(1) STEVILO from ZDR1.URNIKTER '+#13+
              ' where (urnikter.GOST_ID = '+FloatToStr(Gost)+') and '+#13+
              '	  (urnikter.placnik in (select placniki.placnik from ZDR1.PLACNIKI '+#13+
              '				where placniki.PREVREC=''D'')) and '+#13+
                 {'       ((urnikter.placnik like ''5%'') OR '+#13+
                  '        (urnikter.placnik like ''9%'')) and '+#13+}
              '       ((urnikter.zakljucek = 0) or '+#13+
              '        (urnikter.zakljucek in (select zaklanal.tekoca_st '+#13+
              '					from ZDR1.ZAKLANAL '+#13+
              '					where stev_knj in ( '+#13+
              '						select zakljuci.AIZAKLJUC '+#13+
              '                                  		from ZDR1.ZAKLJUCI '+#13+
              '                                 		where zakljuci.PACIENT = '+FloatToStr(Gost)+#13+
              '                                   	  and zakljuci.STATUS = ''A'' )))) ',Database_ime);   *)

            Result := dmSQL.sql.fieldbyname('STEVILO').AsInteger = 0;
            if not Result then
              ID := 1;
          except
          end;
        end;

        if Result then begin
          try             { ZDR2 }
            dmsql.query('select count(1) STEVILO from ZDR2.URNIKTER '+#13+
              ' where (urnikter.GOST_ID = '+FloatToStr(Gost)+') and '+#13+
              '	  (urnikter.placnik in (select placniki.placnik from ZDR2.PLACNIKI '+#13+
              '				where placniki.PREVREC=''D'')) and '+#13+
              '       (urnikter.zakljucek = 0) ',Database_ime);


 (*           dmsql.query('select count(1) STEVILO from ZDR1.URNIKTER '+#13+
              ' where (urnikter.GOST_ID = '+FloatToStr(Gost)+') and '+#13+
              '	  (urnikter.placnik in (select placniki.placnik from ZDR1.PLACNIKI '+#13+
              '				where placniki.PREVREC=''D'')) and '+#13+
                 {'       ((urnikter.placnik like ''5%'') OR '+#13+
                  '        (urnikter.placnik like ''9%'')) and '+#13+}
              '       ((urnikter.zakljucek = 0) or '+#13+
              '        (urnikter.zakljucek in (select zaklanal.tekoca_st '+#13+
              '					from ZDR1.ZAKLANAL '+#13+
              '					where stev_knj in ( '+#13+
              '						select zakljuci.AIZAKLJUC '+#13+
              '                                  		from ZDR1.ZAKLJUCI '+#13+
              '                                 		where zakljuci.PACIENT = '+FloatToStr(Gost)+#13+
              '                                   	  and zakljuci.STATUS = ''A'' )))) ',Database_ime);   *)

            Result := dmSQL.sql.fieldbyname('STEVILO').AsInteger = 0;
            if not Result then
              ID := 2;
          except
          end;
        end;

      end;
    except
    end;
  end;
end;

function DokumentRacuna(R_id,R_zap : LongInt) : string;
begin
  Result := '';
  try
    dmSQL.Query('select DOKUMENT_ID from RACUNI where RACUN_ID = '+IntToStr(R_id) +
                                                ' and RACUN_ZAP = '+IntToStr(R_zap), 'DBRECEPC');

    if (not dmSQL.Prazno) AND
       (dmSQL.SQL.FieldByName('DOKUMENT_ID').AsString<>'') then
      Result := dmSQL.SQL.FieldByName('DOKUMENT_ID').AsString;
  except
  end;
end;



procedure ZapisiV_LOG_ICE(Opis,koda : string);
var
  AsciiFile:TextFile;
  FileName : string;
begin
  try
    FileName := ExeFilePath + 'ICE_LOG.TXT';

    if not FileExists(FileName) then begin
      AssignFile(AsciiFile,FileName);
      Rewrite(AsciiFile);
      system.Reset(AsciiFile);
      system.Append(AsciiFile);
      Write(AsciiFile,'[ICE]');
      Flush(AsciiFile);
      CloseFile(AsciiFile);
    end;

    with TIniFile.Create(FileName) do begin
      WriteString('ICE', Opis,koda);
      Free;
    end;

  except
  end;
end;

function Placaj_Z_Kreditno_Kartico_ICE(INIDAT, Opis: String; Znesek: Double; Valuta, StPos, OsebaId: integer;var TipKart, StSlipa: String):boolean;
var
  handle: Thandle;
  ICEObdelajStorno_ICE: TObdelajStorno_ICE;
  ICEPlacaj_Z_Kreditno_Kartico_ICE: TPlacaj_Z_Kreditno_Kartico_ICE;
  var stslipa_sh,TipKart_sh:ShortString;
begin
  if IniDat_ICE_prm = 'ice5500.ini' then
    Handle := LoadLibrary(PChar(ExtractFilePath(Application.ExeName) + 'ICE5500_OLD.dll'))
  else
    Handle := LoadLibrary(PChar(ExtractFilePath(Application.ExeName) + 'ICE5500.dll'));

  if Handle <> 0 then begin
    @ICEObdelajStorno_ICE := GetProcAddress(Handle, 'ObdelajStorno_ICE');
    @ICEPlacaj_Z_Kreditno_Kartico_ICE := GetProcAddress(Handle, 'Placaj_Z_Kreditno_Kartico_ICE');
  end;

  try
    if ICE_Log_prm then
      ZapisiV_LOG_ICE('Start transakcije '+PFD(DateTimeToStr(Now),22)+Opis,'OK');
    result:=ICEPlacaj_Z_Kreditno_Kartico_ICE(INIDAT, Znesek,Valuta,StPos , OsebaId, TipKart_sh, stslipa_sh);
    if ICE_Log_prm then
      ZapisiV_LOG_ICE('Stop transakcije  '+PFD(DateTimeToStr(Now),22)+Opis,'OK - result:'+IntToStr(Ord(Result))+' slip:'+stslipa_sh+' tip:'+TipKart_sh);

    StSlipa:=stslipa_sh;
    TipKart:=Trim(TipKart_sh);

    FreeLibrary(Handle);
  except
    on e:exception do begin
      if ICE_Log_prm then
        ZapisiV_LOG_ICE('Napaka transakcije '+PFD(DateTimeToStr(Now),22)+Opis,'ERR - result:'+IntToStr(Ord(Result))+' slip:'+stslipa_sh+' tip:'+TipKart_sh);
      Showmessage('NAPAKA ICE5500DLL:' + e.message );
      if stslipa_sh<>'' then
        result:=true
      else
        result:=false;
      StSlipa:=stslipa_sh;
      TipKart:=Trim(TipKart_sh);
    end;
  end;
end;

function ObdelajStorno_ICE(INIDAT: String; StSlipa: String; Znesek: Double; Valuta, StPos, OsebaId: integer):boolean;
var
  handle: Thandle;
  ICEObdelajStorno_ICE: TObdelajStorno_ICE;
  ICEPlacaj_Z_Kreditno_Kartico_ICE: TPlacaj_Z_Kreditno_Kartico_ICE;
begin
  if IniDat_ICE_prm = 'ice5500.ini' then
    Handle := LoadLibrary(PChar(ExtractFilePath(Application.ExeName) + 'ICE5500_OLD.dll'))
  else
    Handle := LoadLibrary(PChar(ExtractFilePath(Application.ExeName) + 'ICE5500.dll'));

  if Handle <> 0 then begin
    @ICEObdelajStorno_ICE := GetProcAddress(Handle, 'ObdelajStorno_ICE');
    @ICEPlacaj_Z_Kreditno_Kartico_ICE := GetProcAddress(Handle, 'Placaj_Z_Kreditno_Kartico_ICE');
  end;
   result:=ICEObdelajStorno_ICE(INIDAT,StSlipa,Znesek,Valuta,StPos,OsebaId);


    
    sleep(3000);

    FreeLibrary(Handle);
end;

function JeClakKluba(Gost_id : Double; var NivoKluba : string) : boolean;
begin
  Result := false;

  try
    {dmSQL.Query('select ID_OSEBA, NIVO_KLUBA from V_ROS_KLUB where NIVO_KLUBA <> ''LOYALTY CARD'''+
                  ' and ID_OSEBA = '+FloatToStr(Gost_id),Database_ime);}
    dmSQL.Query('select ID_OSEBA, NIVO_KLUBA from V_ROS_KLUB where ID_OSEBA = '+FloatToStr(Gost_id),Database_ime);

    if (not dmsql.Prazno) AND
       (dmsql.SQL.FieldByName('ID_OSEBA').AsFloat=Gost_id) then begin
      Result := true;
      NivoKluba := dmsql.SQL.FieldByName('NIVO_KLUBA').AsString;
    end;
  except
  end;
end;


{function JePraznik(Datum : TDateTime) : boolean;
begin
  Result := false;

  try
    dmsql.query('select DATUM from PRAZNIKI where DATUM = '+FormatSQLDate(Datum),'DBRECEPC');
    if (not dmsql.Prazno) then
      Result := true;
  except
  end;
end;}

procedure Opozorilo_PotekelCenik;
begin
  if CheckCenik_prm<>'' then
    try
      dmsql.query('select CENIK.OBRAT_ID, STR_MESTO.NAZIV as OBRAT, '+
                         'VRSTA_CENIKA.NAZIV as CENIK, '+
                         'max(CENIK.DAT_VELJ_DO) as MAX_DAT '+
                   ' from CENIK, VRSTA_CENIKA, STR_MESTO '+
                  ' where CENIK.OBRAT_ID = STR_MESTO.STR_MESTO_ID '+
                    ' and VRSTA_CENIKA.CENIK_ID = CENIK.POGODBA_ID '+
                    ' and VRSTA_CENIKA.REC_ZDR = 1 '+
                    ' and CENIK.DAT_VELJ_DO >= '+FormatSQLDate(Date-ChechCenikDni_prm)+
                    ' and VRSTA_CENIKA.CENIK_ID in ('+CheckCenik_prm+')'+
                  ' group by CENIK.OBRAT_ID, STR_MESTO.NAZIV, '+
                           ' VRSTA_CENIKA.NAZIV  '+
                  ' order by MAX_DAT',Database_ime);
      if (not dmsql.Prazno) AND (dmsql.SQL.FieldByName('MAX_DAT').AsDateTime<=Date+ChechCenikDni_prm) then
        MessageDlg(PrevedenTekst('Cenik "')+dmsql.SQL.FieldByName('CENIK').AsString+'" '+
                   PrevedenTekst('za obrat ')+dmsql.SQL.FieldByName('OBRAT').AsString+
                   PrevedenTekst(' bo potekel ')+DateTimeToStr(dmsql.SQL.FieldByName('MAX_DAT').AsDateTime)+'!',mtWarning,[mbOk],0);
    except
    end;
end;

procedure Odpri_PZ_prijavnico(G_id : double);
var nit : Thandle;
    p : Tprikazi;
begin
  nit := LoadLibrary(PCHAR(extractFilePath(Application.ExeName) + 'CRM_PRISTOPNICA.DLL'));
  if nit > 0 then begin
    @p := GetprocAddress(nit, 'prikazi');
  end;

  p(PristopnicaIni_prm,Globals.TekociObrat,AppGlob.Uporabnik);

  freelibrary(nit);
end;


procedure initfiskalizacija;
begin
  try
    if FiskalDLL_prm then begin

      if Length(F_POT_DLL) > 0 then
          GfiskDLL := LoadLibrary(PChar(F_POT_DLL))
      else
        GfiskDLL := LoadLibrary(PChar(ExtractFilePath(Application.ExeName) + 'RFISK.dll'));

      if GfiskDLL <> 0 then begin
        @getFISKID := GetProcAddress(GfiskDLL, 'GetJIR');
        if not Assigned(getFISKID) then begin
          ShowMessage('Napaka pri nalaganju RFISK.dll fiskalizacije');
          dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,dmOdjava.TekocaOseba,Now,
                   'FISK NAPAKA: '+'Napaka pri nalaganju RFISK.dll fiskalizacije');
        end;
      end else begin
        Showmessage('Manjka DLL RFISK.dll - fiskalizacija');
        dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,dmOdjava.TekocaOseba,Now,
                   'FISK NAPAKA: '+'Manjka DLL RFISK.dll - fiskalizacija');
      end;

    end;
  except
  end;
end;


function Get_JIR(POS_ID,PP,RACUN,racunzap,STRACUNA,DATUM,URA,ZNESEK:String;var JIR_s, ZKI_s : String) : boolean;
var
  nit:Thandle;
  get:TGetJIR;
  jir,zki:ShortString;
  nap:Widestring;
  Opis : string;
begin
  Result := false;
  JIR_s := '';
  ZKI_s := '';

  if GfiskDLL<>0 then begin
    if Assigned(getFISKID) then
      getFISKID(POS_ID,PP,RACUN,racunzap,STRACUNA,DATUM,URA,ZNESEK, jir,zki,nap);
    JIR_s := JIR;
    ZKI_s := ZKI;
  end;

(*  Nit:=LoadLibrary('RFISK.DLL');
  if nit<>0 then begin
    @get:=GetProcAddress(nit,'GetJIR');
    if Assigned(get) then begin
//    get('1','1','1','0','1','31.12.2012','16:04:25','1.23,45',jir,zki);
      get(POS_ID,PP,RACUN,racunzap,STRACUNA,DATUM,URA,ZNESEK, jir,zki,nap);
    end;

    FreeLibrary(nit);
    JIR_s := JIR;
    ZKI_s := ZKI;
  end;*)

  if FiskalSI_prm then begin
    Result := ZKI_s <> '';

    if (JIR_s = '') OR (ZKI_s = '') then begin
      if ZKI_s = '' then
        Opis := 'ZOI=x, '
      else
        Opis := 'ZOI=ok, ';

      if JIR_s = '' then
        Opis := Opis+'EOR=x, '
      else
        Opis := Opis+'EOR=ok ';

      Opis := Opis + nap;

      dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,dmOdjava.TekocaOseba,Now,
                   'FISK NAPAKA: '+
                   'R:'+ RACUN+'/'+racunzap+' - '+STRACUNA+ ' '+ Opis);
      Showmessage('NAPAKA :' + nap );
    end;
  end
  else begin
    Result := JIR_s <> '';

    if not Result then
      Showmessage('NAPAKA :' + nap );
  end;

end;

function KontrolaFisk(obrat:integer) : boolean;

  function Podaj_Fiskal_PoslP_ID : integer;
  var
    Params : array[0..0] of Variant;
  begin
    Result := Fiskal_PoslP_ID_prm;

    if Result = 0 then begin                           { Posl.prostor se vzame iz SM samo v primeru, ko ni zazeležen v ini }
      Params[0] := Obrat;
      dmSQL.QueryPrm('select SM.F_POSLOVNI_PROSTOR_ID '+
                       'from STR_MESTO SM, F_POSLOVNI_PROSTOR FPS '+
                     ' where SM.F_POSLOVNI_PROSTOR_ID = FPS.F_POSLOVNI_PROSTOR_ID '+
                       ' and COALESCE(FPS.STATUS,'' '') <> ''Z'''+
                       ' and SM.STR_MESTO_ID = :Obrat', 'dbRecepc', Params);

      if (not dmSQL.SQL.Eof) AND (dmSQL.SQL.FieldByName('F_POSLOVNI_PROSTOR_ID').AsInteger<>0) then
        Result := dmSQL.SQL.FieldByName('F_POSLOVNI_PROSTOR_ID').AsInteger;
    end
    else begin
      Params[0] := Fiskal_PoslP_ID_prm;
      dmSQL.QueryPrm('select F_POSLOVNI_PROSTOR_ID '+
                       'from F_POSLOVNI_PROSTOR '+
                     ' where COALESCE(STATUS,'' '') <> ''Z'''+
                       ' and F_POSLOVNI_PROSTOR_ID = :Fiskal_PoslP_ID_prm', 'dbRecepc', Params);

      if (not dmSQL.SQL.Eof) AND (dmSQL.SQL.FieldByName('F_POSLOVNI_PROSTOR_ID').AsInteger<>0) then
        Result := dmSQL.SQL.FieldByName('F_POSLOVNI_PROSTOR_ID').AsInteger;
    end;
  end;

begin
  Result := true;
  if ((FiskalDLL_prm AND FiskalSI_prm) OR Furs_Fiskal) then begin

    if Furs_DS='' then begin
      MessageDlg(PrevedenTekst('Izpis raèuna ni dovoljen! Ni podana davèna številka podjetja.'),mtError,[mbOk],0);
      dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,dmOdjava.TekocaOseba,Now,
                   'FISK NAPAKA: '+'Ni podana davèna številka podjetja.');
      Result := false;
    end
    else if (FiskalPOS_ID_prm=0) then begin
      MessageDlg(PrevedenTekst('Izpis raèuna ni dovoljen! Ni podana številka elektronke naprave.'),mtError,[mbOk],0);
      dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,dmOdjava.TekocaOseba,Now,
                   'FISK NAPAKA: '+'Ni podana številka elektronke naprave.');
      Result := false;
    end
    else begin
      Fiskal_PoslP_ID := Podaj_Fiskal_PoslP_ID;

      if Fiskal_PoslP_ID=0 then begin
        MessageDlg(PrevedenTekst('Izpis raèuna ni dovoljen! Ni podana številka poslovnega prostora.'),mtError,[mbOk],0);
        dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,dmOdjava.TekocaOseba,Now,
                     'FISK NAPAKA: '+'Ni podana številka poslovnega prostora.');
        Result := false;
      end;
    end;

    if Result AND ((UporabnikDS='') OR (Length(UporabnikDS)<>8))then begin
      dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,dmOdjava.TekocaOseba,Now,
                     'FISK NAPAKA: '+'Blagajnik '+IntToStr(Uporabnik)+' nima nastavljene davène številke');
      Result := MessageDlg(PrevedenTekst('Blagajnik nima nastavljene davène številke! Prekinitev izpisa raèuna?'),mtError,[mbYes, mbNo],0) = mrNo;
    end;


  end;
end;



procedure DolociOsnovnePodatkeProjekta;
begin
  Fiskal_PoslP_ID := Fiskal_PoslP_ID_prm;
  Furs_Fiskal := false;
  Furs_DS := '';

  dmSQL.Query('SELECT F_POS_ID FROM F_POS WHERE F_POS_ID='+IntToStr(FiskalPOS_ID_prm), 'dbRecepc');

  if (dmSQL.SQL.Eof) OR (dmSQL.SQL.FieldByName('F_POS_ID').AsInteger=0) then
    FiskalPOS_ID_prm := 0;


  dmSQL.Query('select DAVCNAST, FISKALIZACIJA '+
                'from INI_PRINTER', 'dbRecepc');

  if not dmSQL.SQL.Eof then begin
    Furs_Fiskal := dmSQL.SQL.FieldByName('FISKALIZACIJA').AsInteger <> 0;
    Furs_DS := dmSQL.SQL.FieldByName('DAVCNAST').AsString;
    Furs_DS := StrFunc.Replace(Furs_DS, 'SI', '', False);
  end;



  if FiskalDLL_prm then
    initfiskalizacija;
end;




function HexStringToInt(hexnum:string):integer;
var
s:char; s_ord:integer; i, j:integer;  hnum:integer; sixteen: integer;
begin
    result:=0; hnum:=0;
    for i:=length(hexnum) downto 1 do begin
        s:=hexnum[i]; s_ord:=ord(s);
        case s_ord of
             ord('0') : hnum:=0;
             ord('1') : hnum:=1;
             ord('2') : hnum:=2;
             ord('3') : hnum:=3;
             ord('4') : hnum:=4;
             ord('5') : hnum:=5;
             ord('6') : hnum:=6;
             ord('7') : hnum:=7;
             ord('8') : hnum:=8;
             ord('9') : hnum:=9;
             ord('A') : hnum:=10;
             ord('a') : hnum:=10;
             ord('B') : hnum:=11;
             ord('b') : hnum:=11;
             ord('C') : hnum:=12;
             ord('c') : hnum:=12;
             ord('D') : hnum:=13;
             ord('d') : hnum:=13;
             ord('E') : hnum:=14;
             ord('e') : hnum:=14;
             ord('F') : hnum:=15;
             ord('f') : hnum:=15;
        end;
         result:=hnum ;

     end;
end;

function HexToDecimal(hex:String):String;
var dec:array of Integer;
r1:String;
i,j,k,val,carry:Integer;
c:Char;
begin
SetLength(dec,1);
dec[0]:=0;

for i:=1 to Length(hex) do
begin
  c:=hex[i];
  carry:=HexStringToInt(c);
  for j:=0 to High(dec) do
  begin
   val:=dec[j]*16 + carry;
   dec[j]:=val mod 10;
   carry:=val div 10;
  end;
   while carry>0 do begin
     SetLength(dec,Length(dec)+1);
     dec[Length(dec)-1]:=carry mod 10;
     carry:=carry div 10;
   end;
end;

for k := High(dec) downto Low(dec) do
  r1:=r1+IntToStr(dec[k]);

  Result:=r1;
end;


function hexaToInt(hexnum:widestring):String;
var s:widestring;
begin
s:=HexToDecimal(hexnum);
Result:=s;
end;


function Modulo10(const s:string):String;
var i,r,sum:Integer;
begin
        sum:=0;
        for i:=1 to Length(s) do
         sum:=sum+strToInt(s[i]);

        r := sum mod 10;
  Result:=inttostr(r);
end;

function pripraviFpodatek(ZKI,DAVCNA:string;datum:Tdate;ura:TTime):string;
var rez,krez:string;
hexstr:string;
datura:string;
kz:Integer;
kkz,kkze:string;
begin
hexstr:=LPad0(hexaToInt('0'+ZKI),39);
datura:=FormatDateTime('YYMMDDhhnnss', DAtum+ura);
rez:=hexstr+DAVCNA+datura;
//kz:=Mod(rez);
kkz:=Modulo10(rez);//IntToStr(kz);
Result:=rez+kkz;
  //hexaToInt(ZKI)+F_DAVCNA_STEVILKA+FormatDateTime('YYMMDDhhnnss', DAtum+ura)
end;

function MakeQR(input : string): Tbitmap;
var
    QRcode : TDelphiZXingQRCode; //unit ki mora biti v projektu DelphiZXIngQRCode.pas
    QRCodeBitmap : Tbitmap;
    PaintBox1 : Tpicture;
    Row, Column: Integer;
      Scale: Double;
Begin
  try
    try
      PaintBox1:=Tpicture.Create;
      QRCode := TDelphiZXingQRCode.Create;
      QRCodeBitmap:=Tbitmap.Create;
      QRCode.Data := input;
      QRCode.Encoding := TQRCodeEncoding(0); // 0 - auto, 2 alphanumeric
      QRCode.QuietZone := StrToIntDef('4', 4);
      QRCodeBitmap.SetSize(QRCode.Rows, QRCode.Columns);
      for Row := 0 to QRCode.Rows - 1 do
      begin
        for Column := 0 to QRCode.Columns - 1 do
        begin
          if (QRCode.IsBlack[Row, Column]) then
          begin
            QRCodeBitmap.Canvas.Pixels[Column, Row] := clBlack;
          end else
          begin
            QRCodeBitmap.Canvas.Pixels[Column, Row] := clWhite;
          end;
        end;
      end;
    finally
      QRCode.Free;
    end;
    Result:=QRCodeBitmap;

  except
  end;

End;


end.
