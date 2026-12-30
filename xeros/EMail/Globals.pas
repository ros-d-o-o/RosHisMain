unit Globals;

interface
uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls,System.RegularExpressions,
  Forms, Dialogs, DB, FireDAC.Comp.Client,
  datasql, dateutils, UnitKonvertSQL;

var
RazlogNivo4Odvezovanje:Boolean;
SeznamTiskalnikov:Boolean=True;
CenikPoveziNivo5: Boolean=True;
DefUrl:String;
BizBoxAktiven:Boolean;
EmailPDFXMLWS:Boolean;
ModelNivo4aStrm:Boolean;
LogNaDisk: Boolean;
SqlMonitor:Integer;
GumbCeneZahtevki:Boolean;
PrikazCeneZahtevki:Boolean;
ModelCeniki:Boolean;
ModelCenikiCenaObvezna : Boolean;
globalizvor:String='NABAVNI MODUL';
novokodiranjegesla:boolean;
geslomix:boolean;
DefaultVeljavnostGesla :Integer=42;
geslodolzina:Integer;
  FIRMA: Integer;
  XXLUPORABNIK: boolean;
  ADnaziv:string;
  ADPRIJAVA:Boolean;
  PRIJAVLJEN: boolean;
  //parametri modulov programa
  ZAHTEVKI: Boolean;
  CENIKI: Boolean;
  SPLOSNAANALIZA: Boolean;
  OBDELAVA: Boolean;
  SIFRANTI: Boolean;
  MNAROCILA: Boolean;
  JEZIKDAT: string;
  JEZIKLOCALE: Integer;
  TEMAFILE: string;
  TEMANAZIV: string;
  NIVO4AALTERNATIVE: Boolean;
  PREDLOGE_ZAHTEVKI_STRM:Boolean;
  PISIDNEVNIK: Boolean;
  OSEBAVPARAMETRU:Boolean;
  PREVERJAMPRINTER:Boolean;
  Nivo4Strm: Integer=0;
  pisemizcenika:boolean;
  pisemiznivo5:Boolean;
  //-----------------materialno----------------------------------------
  MATERIALNO_INI: string;
  MATERIALNO: boolean;
  Skupina_prometa: Integer = 10;
  Defolt_Valuta_ID: Integer = 705;
  TekocaPI: string = 'P';
  VP_Ki_jih_Skrijem_Pri_Knjizenju: string;
  kalkulacijska_metoda: integer = 0;
  OdbitniFaktor: Double;
  OBDELAVA_TIP_DATUM:Integer; {+  1 - rok dobave , 2 - datum obdelave   +}
  VrstaSkladisca: string[10] = 'CENTRALNO'; (* CENTRALNO, PRIROCNO *)
  VnosStroskovnega: string[02] = 'NE';
  TekociPrevzem: string;
  DatumPrevzema: TDateTime;
  znesek_dokumenta: double = 0;
  GastroDaNe: Boolean = true;
  tip_obdelave: Integer = 1; (*  1 = Prevzem      *)

  (*  2 = Prenos       *)
  (*  3 = Predelava    *)
  (*  4 = Popravek dol *)
  (*  5 = Popravek gor *)
  (*  6 = VraËilo      *)
  (*  7 = Poraba       *)
  (*  8 = Izdaja       *)
  (*  9 = Dobava       *)
  Stopnja_Davka: Double = 6.5;
  Dovoljeno_Direktno_Knjizenje_PM: Boolean;
  Mejna_Ura: Integer = 5;
  Ne_Sinhroniziraj_Trgovskega: Boolean;
  Preprost_Nacin_Delovanja: Boolean;
  Brez_Prijave: Boolean;
  Nivo1_Ne_Obdelovat: string;
  Nivo1_Ne_Obdelovat_TZ: string;
  Stevilka_Cenika: Integer = 10;
  Trgovinska_aplikacija: Boolean = False;
  Seznam_Bar_Code: TStringList;
  Zaklepanje_Unior: Boolean = False;
  Prikazi_Knjig_Sifra: Boolean = False;
  Prikazi_PLU_Sifra: Boolean = False;
  Prikazi_Vezno_Sifro: Boolean = False;
  Prikazi_Povezavo_Z_Narocili: Boolean = False;
  V_Nivo4_LookUp_Pokazi_Min_ZAlogo: Boolean = False;
  Prevzemnica_V_LandScape: Boolean = False;
  Uporabim_Prioritete: Boolean;
  Prioritete_Projekt_ID: Integer = 1;
  Cene_Ponudim_Iz_Nivo4: Boolean = False;
  Faktor_Minimalne_Zaloge: DOuble = -0.5;
  Opozarjam_Na_zaloge: Boolean = False;
  Vnos_Ciljnega_Strm: Boolean = False;
  Dovoljeni_VP_Prenos: string = '7,32';
  Order_By_String_Za_Kartico: string =
  ' NIVO4_ID, DATUM_PREVZEMA, DECODE(VRSTA_PROMETA_ID,3,DATUM_PREVZEMA,URA_PREVZEMA) , DOKUMENT_AI, POZICIJA_AI, KOLICINA, VHODNA_CENA, IZHODNA_CENA, PREVZEM_IZDAJA ';

  Zakleni_Cene_Pri_Izdaji: Boolean = False;
  Zaklepaj_Dokumente_Po_Izpisu: Boolean = False;
  Sugeriraj_Zadnjo_Nabavno_Ceno: Boolean = False;

  MInimalne_Zaloge_Iz_Trenutnih: Boolean = False;
  Barvam_Aktivno_Polje: Boolean = False;
  Ne_Barvam_Opisnih_Vrstic: Boolean = True;
  // za farbanje
  Filter_Za_Strm: string =
  '(TIP_STR_MESTO =11) OR (TIP_STR_MESTO =12) OR (TIP_STR_MESTO =13) OR (TIP_STR_MESTO =14) OR (TIP_STR_MESTO =15) ';
  Na_Izpise_KRKA_Caption: Boolean = False;
  Vrsta_Prometa_Za_Vracilo: Integer = 20;
  Formula_Za_Izracun_N_Cene: string = '';
  Export_Zaloga_Txt_Krka: Boolean = False;
  Zaklepamo_Po_Obratih: Boolean = False;
  Barvam_Opisno_Vrstico_V_Prevzemih: Boolean = False;
  Ignoriram_zaklenjeno_Inventuro: Boolean = False;

  Vedno_Izberem_Zadnjo_Inv: Boolean = False;
  Vrsta_Prometa_Vracilo: Integer = -1;
  VP_Ki_Jih_Upostevamo_Komulativa_Konto: string = '';
  Iz_Tvori_VM_Odstranim_Kuh: Boolean = True;
  Prevzemnice_Izdajnice_V_Duplikatu: Boolean = False;
  JL_Cene_Iz_Inventure: Boolean = False;
  Filter_Strm_Vracilo: Boolean = False;
  Sinhronizacija_Od_Do: Boolean = False;
  Decode_Za_Tocilnico: string;
  Nivo1_Za_Zrcaljenje: set of Byte = [];
  Str_Nivo1_Za_Zrcaljenje: string = '1,2,3,4,5';
  Set_Nivo1_Ne_Obdelovat: set of Byte = [];
  Set_Nivo1_Ne_Obdelovat_TZ: set of Byte = [];
  Prevzemnica_Izdajnica_Za_TO: Boolean = False;
  Debug_Za_Recepture: Integer = 0;
  Preprecim_Knjizenje_v_Minus: Boolean = False;
  Zaklenem_Polja_V_Urejanju_Zalog: Boolean = False;
  Obvezen_Nivo5: Boolean = False;
  Unterhunt_popravljanja_NCen: Boolean = False;
  Dovoljeno_Knjizenje_Jedil: Boolean;
  Stevilo_Obrokov_Iz_Jedilni_Vr: Boolean = True;
  Pogoj_Za_Sendvice: string = '40';
  Pri_Preprecevanju_minus_Gledam_Kartico: Boolean = False;
  V_Inventuro_cena_Iz_KArtice: Boolean = False;
  VP_Ki_jih_upostevam_Pri_Revalorizaciji: string = '1';
  VP_Ki_Jih_Izpisem_V_Duplikatu: string = '';
  SET_VP_Ki_Jih_Izpisem_V_Duplikatu: set of Byte = [];

  Dodaten_Filter_Za_Nivo4: string = '';
  NiSlovenija: Boolean = False;
  Vodim_Zalogo_Po_Nivo5: Boolean = False;
  Zaklepam_Prevzeme_Na_Sistemski_Datum: Boolean = False;
  Vnos_Kolicine_Po_Nivo5: Boolean = False;
  Lista_Za_Prevzem: Integer = 1;
  Lista_Za_Izdajo: Integer = 1;
  Lista_Za_Ostalo: Integer = 1;
  Lista_Za_Popis: Integer = 1;

  Izpisem_Knjigovodsko_Sifro: Boolean = True;
  Blokiram_Izdaje_Ki_Niso_Predmet_Zrcaljenja: Boolean = False;
  Dovolim_Preklic_Storno_Dokumenta: Boolean = False;
  Dovolim_Storno_V_Zaklenjenem_Obdobju: Boolean = False;

  Omogocen_Vnos_Delovnih_NAlogov: Boolean = False;
  VP_ji_Opremljeni_Z_DN: string = '';
  VP_ji_Za_Rocno_Knjizenje_Porabe_Po_DN: string = '';
  V_Kartici_Upostevam_Porabo_Po_DN: Boolean = False;
  OControl: TComponent;
  Old_Color: TColor;
  Old_FColor: TColor;

  Na_Izpisu_Inventure_Skrij_Nivo3: Boolean = False;

  Nivo5_Vezan_Na_Partnerja: Boolean = False;
  Filter_Nivo5_Partner: Boolean = False;

  najmanjse_Stevilo_Znakov_Za_Barcode: Integer = 6;
  Tobak_Je_Posebnost: Boolean = True;
  Poseben_Kriterij_Za_Ceno_Nic: Boolean = True;
  V_Nivo4Edit_So_Lahko_Crke: Boolean = False;
  Prevzemni_VP_Ki_Vplivajo_na_Ceno: string = '';
  Statusi_Za_Narocila: string = '';
  Viski_Manjki_VP: string = '3,8,9'; //poraba tudi
  VPji_Za_Ne_Zrcaljenje: set of Byte = [];
  Str_VPji_Za_Ne_Zrcaljenje: string = '8,9,10,15,40';
  Poraba_Za_Vec_Strm: Boolean = False;
  Strogo_Obvezen_Nivo5: Boolean = False;
  Barvam_Pozicije_z_Minus_Zalogo: Boolean = False;
  Vprasam_Za_Avtomatski_Izpis_Izdajnice: Boolean = True;
  Upostevam_NIVO5_Pri_Samodejnih_Izdajah: Boolean = True;
  //   Tudi_V_Mate_VR_Iscem_Po_Jedilnih       : Boolean = True;//12/07
  Dovoljeno_Odstopanje_NCene: Integer = 0;
  Zaklenem_Likvidirane_Dokumente: Boolean = False;
  Dovolim_Izdaje_Partnerjem: Boolean = True;
  Dovolim_prejem_Iz_Strm: Boolean = True;
  Prikazem_KStanje: Boolean = False;

  // strm za filter predlog
  P_STRM:Boolean;

  //----------------MATERIALNO----------------------------------

//  MSSQL: Boolean;
  DRIVER: string;
  USER: string;
  PASS: string;
  SERVER: string;
  dbreporti: Boolean;
  Nivo4aAktiven: boolean;
  NapredniUPvmesnik: boolean;

  POSODOBIFUNKCIJE: boolean;

  OMEJITVEINSTANC: boolean;
  STEVILOZAGNANIHINSTANC: Integer;

  DUMMY_ODMIKVELJAVNOSTI: Integer;

  PRIPRAVAZAHTEVKOVODMIKIIZINI: boolean;
  PRIPRAVAZAHTEVKOVODMIKDATUMIZBIRA: Integer;
  PRIPRAVAZAHTEVKOVODMIKDATUMROK: Integer;

  REGISTERKLJUC: string = 'NAROCILA';
  LAYOUTRESTORE: boolean;
  //FAX SISTEM
  UPORABIFAX: boolean;
  TIP_FAX: string; //WINDOWSFAXSERVER , OSTALO
  FAXSRV: string;
  FAX_IZVOZ_TIMEOUT: Integer; // izvoz faxa v sekundah
  //  FAXIZVMAPA:string;

    //DOBAVAVNEDELJO: Boolean;
  Pdnicejerokdobavenedelja: Integer;

  prikazujemsporocilo: boolean = false;
  { defolti za celotno aplikacijo sifranti}
  NarocilaStrmIzIni: Boolean;
  DefStrmZahtevek: Integer;
  DefOdstopanjePolnjenja: Integer;
  OdstopanjePolnjenja: Boolean;
  PotDoCenikov: string;
  Nivo4VnosZahtevkovOdvisenOdCenikov: Boolean;
  DefOdstopanjeKolicinePriIskanjuPogodb: Double;
  MejnaurazahtevkovINI: string;
  Mejnaurazahtevkov: TTime;
  UporabimejnouroOddajeZahtevka: boolean;

  CenaNicJeVeljavna: boolean;
  GlobalCeneBrezStrm: Boolean;
  Dietetika: boolean;
  DniNazajKalk: Integer = 0;
  skladstrm2: Integer = 0;
  krkaInsert: boolean;
  Nivo4Receptura: boolean;
  AliJeReceptura: boolean;
  autonivo5: Boolean;
  Nivo5samostojno: boolean;
  modelsendvic: boolean;
  PrenosVStoritve: boolean;
  PopraviAI: boolean;
  ObratAInivo4: Integer;
  Nivo4izNivo3: boolean;
  Omejenvnosnivo2: boolean;
  Nivo1jedila: integer;

  ini_kriterij: Integer;
  UporabimCPT: boolean;
  CenikUtilCalcEURO: boolean;
  servis: boolean;
  Brisanjenivo4: boolean;
  SamodejenZagonObdelave : boolean;
  DeafultTezaKarte: Integer;
  DefCenaVObdelaviZahtevka: Double;
  DefSkladisceZaNarocanje: Integer;

  PrikaziSamoIzbranoPogodbo: boolean;
  PovprecnaCenaVzahtevku: boolean;
  HiterVnosZahtevkov: Boolean;
  UporabiZvnos: Boolean;

  TIPPRIPONKE: string;

  UPORABASMTP: Boolean;
  MaliPriponkavTelesu: boolean;
  MailPredmet: string;
  MailTelo: string;
  SMTPPRIJAVA:boolean;
  SMTPSERVERNAME: string;
  SMTPUSERNAME: string;
  SMTPTIPPRIJAVE: Integer;
  SMTPPASS: string;
  SMTPCHARSET: string;
  SMTPPOSLJIPRIPONKO: boolean;
  SMTPPORT:Integer=25;
  SMTPTLS:boolean;
  Uporabidelnoiskanjepriuvozu: boolean;

  DEBUGAPP: Boolean; //debudiranje!!!

  UporabiPrioriteteCenikov: Boolean;
  Uporabirazpise: Boolean;

  CeneIzPogodbe: boolean;
  ModelSAP: boolean;
  BarKodaZniclami: Boolean;
  KopiGisCenikStrm: Integer;
  KopiGisCenikID: Integer;
  KopiHisCenikStrm: Integer;
  DefZamikRokDobaveZahtevka: Integer;
  EuroAktiven: Boolean;
  EuroDatum: TdateTime;

  TekocaFirma: string;

  StringPartnerNiVuporabi: string = '**';
  TabelaAIKronolog: string;
  FilterNivo4zaNivo5: string;
  FilterNivo4zaNarocila: string;
  FilterCenik: string;
  crtehtml: Boolean;
  nivouporabe: Integer = 10;
  MailOn: Boolean;
  UpostevajHIT: Boolean;
  UpostevajOsebje: Boolean;
  UpostevajPrivilegije: Boolean;
  UpostevajNaslovZaracun: Boolean;
  NaslovZaRacun1: string;
  NaslovZaRacun2: string;
  NaslovZaRacun3: string;
  KraticaValute: string;
  TekociPodpisnik: integer;
  foot1: string;
  foot2: string;
  foot3: string;
  foot4: string;
  foot5: string;
  foot6: string;
  foot7: string;
  foot8: string;
  foot9: string;
  foot10: string;
  foot11: string;
  foot12: string;
  bfoot1: string;
  bfoot2: string;
  bfoot3: string;
  nazivfirme: string;
  postafirme: string;
  naslovfirme: string;
  visinafirme: integer;
  m_user: string;
  m_pass: string;
  mailcc: string;
  MAIL_TO: string;
  PotExport: string;
  ModelKrka: Boolean;
  Strm17: Boolean;
  prevod_id: integer = 92;
  ListaF2: integer = 1; // 1 = nivo4 , 2 = nivo5
  Nivo5vsi: Boolean;
  TekoceLeto: Integer;
  em_kg: Integer = 3;
  em_liter: Integer = 2;
  em_kos: Integer = 1;
  em_gram: Integer = 7;
  rokplac: Integer = 30;
  PrioriteteDaNe: Boolean;
  ProjektNo: Integer = 92;
  izpisbarokoda: boolean;
  colorn1234: boolean = TRUE;
  colorn1: tcolor = $0000DDDD;
  colorn2: tcolor = $0085F388;
  colorn3: tcolor = $00FF9428;
  colorn4: tcolor = $006A6AFF;
  colorn5: tcolor = $003CC0C4;
  vpzacene: string = '(1)';
  Tocilnica: string = 'TO»';
  VrstaCene: string = 'Z'; // Z - TZALOGE, P-PREVZEMI, I-INVENTURA, C-CENIKI
  VrstaCeneGLOBAL: string = 'Z';
  // Z - TZALOGE, P-PREVZEMI, I-INVENTURA, C-CENIKI
  SkladStrm: INTEGER;
  ZAVOD: Boolean;
  checkpogodba: Boolean;
  RecpCenikStrm: INTEGER;
  Podpisnik: INTEGER;
  RecpObrat: INTEGER;
  ZdrObrat: INTEGER;
  ZdrCenikStrm: Integer;
  CekJeGotovina: Boolean;
  DatumPrazen: TdateTime;
  DatumKalk: TdateTime;
  AUTOPLU: Boolean;
  PrintGlava: Boolean;
  NOVAVERZIJA: Boolean;
  Trgovina: Boolean;
  CenikOmejen: Boolean;
  KalkulacijaCene: Boolean = true;
  TekocaValuta: Integer = 705;
  Nivo1Trgovina: Integer = 5;
  IniZagon: Integer = 0;
  IniApply: Integer = 1;
  PrijavaObrat: Boolean;
  FaktorNivo1: Integer = 100;
  TekocaKnjizba: Integer;
  Modelsklica: INTEGER;
  Nivo2izNivo1: Integer = 1;
  TekocaOseba: Integer;
  GostCenikStrm: Integer;
  GostCenik: Integer;
  OdgovornaOseba: string = 'Marjan OsvaldiË'; {(VARCHAR2 50) }
  Blagajnik: string = 'Bl.'; {inicializiraj po prijavi}
  EditPrivilegij: Boolean = False;
  TekocePlacilo: Integer = 1;
  Kopije1: Integer = 1;
  Kopije2: Integer = 1;
  PP: Boolean = False; {preview}
  Firma1: string = 'ROS d.o.o.';
  Firma2: string = '';
  Naslov1: string = 'ObradoviËeva 4';
  Naslov2: string = '2000 Maribor';
  MaticnaStevilka: string;
  IniTime: string = '00:00:00';
  TekocaTecajnica: Integer;
  Banka: string = '';
  Naslov: string = '';
  Menjalec: string = '';
  MenjalnoMesto: string = '';
  StringMaticna: string = '';
  NazivObrata: string = 'STRM';
  TekociObrat: Integer;
  VrstaIzpisa: Integer;
  GlavaListka: Boolean;
  Prefiks: string;
  ZacetnaFaktura: string;
  SkupinaPrometa: Integer = 9;
  VrstaPrometa: Integer = 1;
  NazivVp: string = '';
  IzSTRM: Integer;
  Direktor: Integer;
  NazivDirektorja: string;
  Fakturist: Integer;
  MetodaObracuna: string;
  EnotaMere: Integer;
  NazivEnoteMere: string;
  TekocaVrstaTecaja: Integer = 1;
  {pove kaksen tecaj vrnemo , 1-odkup = nakupni 3, srednji, 4-prodajni}
  IniPopust: Integer;
  GlavaDaNe: Boolean;
  DvojnaRecepcija: Boolean;
  { ali se recepcijske datoteke hranijo na dveh lokacijah }
  PreslikavaObratov: TStringList;
  { pove kateri obrat se preslika na katero recepcijo }
  TarifaZaStoritve: Integer;
  ObracunskaValuta: Integer = 705; { osnovna valuta }
  OdDnevnika, DoDnevnika: Integer;
  DatumDnevnika: string;
  KrajDnevnika: string = 'V Mariboru, ';
  StanjeAzurno: Boolean = False;
  DatumOD, DatumDO: TdateTime;
  //polja v hitrem pisanju zahtevkov

  POLJEKVALITETA: Boolean;
  POLKEPAKIRANJE: Boolean;
  POLJEPOLNJENJE: Boolean;
  POLJEEM: Boolean;
  DEFAULT_NAROCI_PREJ: Boolean;

procedure InicializirajGlobalneSpremenljivke;
function ZaokroziSIT(Znesek: Double): Double;

Function PreveriEmail(const pemail:string):Boolean;

procedure  sporocilo(sporocilo: string; tip: Integer);
function msgvprasanje(sporocilo: string): boolean;
function inputdlg(const Caption: string; const Prompt: string; var Value:
  string): Boolean;
function inputdlg1(const Caption: string; const Prompt: string; var Value:
  string): boolean;
function sPCHAR(a: string): PansiChar;
function VrniTecaj(Tip, Valuta: Integer; Datum: TdateTime): Double;
function Odbitni_Delez(Strm: Integer; Datum: TdateTime; Kaj: string): Double;
function Planska_CEna(Nivo4_ID, Strm_ID: Integer; Datum_prevzema: TDateTime):
  Double;
function Aktualen_Cenik(Toc_Id: Integer; Datum_prevzema: TDateTime): Integer;
function Jestevilo(const S: string): Boolean;
function dobavavnedeljo(vrsta_id: Integer): Boolean;
function Datotekavuporabi(FileName: string): Boolean;
//Procedure PrevediLukAp(Dialog: TwwLookupDlg;DataSet :TDataSet);
procedure install();
function Zaokrozigor(v:Double):Double ;
function BytesToString (Bytes: Real; LongNames: Boolean = False; Decimals: Integer = 2): String;
function FormatByteSize(const bytes: Longint): string;

implementation

uses
  IniFiles, AppGlob;


function FormatByteSize(const bytes: Longint): string;
 const
   B = 1; //byte
   KB = 1024 * B; //kilobyte
   MB = 1024 * KB; //megabyte
   GB = 1024 * MB; //gigabyte
 begin
   if bytes > GB then
     result := FormatFloat('#.## GB', bytes / GB)
   else
     if bytes > MB then
       result := FormatFloat('#.## MB', bytes / MB)
     else
       if bytes > KB then
         result := FormatFloat('#.## KB', bytes / KB)
       else
         result := FormatFloat('#.## bytes', bytes) ;
 end;

function BytesToString (Bytes: Real; LongNames: Boolean = False; Decimals: Integer = 2): String;
 const
 MAX_VALUE = 6;
 ByteStrings : array [0..MAX_VALUE] of String = (' B', ' KB', ' MB', ' GB', ' TB', ' PB', 'EB');
 LongByteStrings : array [0..MAX_VALUE] of String = (' Byte', ' KiloByte', ' MegaByte', ' GigaByte', ' TerraByte', ' PentaByte', 'ExaByte');
 var
 i : Integer;
 r : Real;
 s : String;
 begin
 i := 0;
 r := Bytes;
 while (r > 1024) and (i < 6) do
 begin
 Inc (i);
 r := r/1024;
 end;
 Str (Bytes, s);
 if LongNames then
 Result := Trim (s + LongByteStrings [i])
 else
 Result := Trim (s + ByteStrings [i]);
 end; // BytesToString

function Zaokrozigor(v:Double):Double;
var f:Double;
begin

if Frac(v)>0 then
  f:= Trunc(v)+1
else
  f:=v;

Result:=f;

end;

function inputdlg(const Caption: string; const Prompt: string; var Value:
  string): boolean;
//var
//  mgd: TAssistant;
begin
if InputQuery(Caption,Prompt,Value) then
        result := True
  else
    result := False;

//  mgd := Tassistant.Create(Application);
//  mgd.Balloon.Color := $00F1DAC6;
//  mgd.Balloon.Office2000Look := False;
//  if mgd.InputQuery(Caption, Prompt, Value) then
//    result := True
//  else
//    result := False;
end;
//
procedure sporocilo(sporocilo: string; tip: Integer);
//var
//  mgd: TAssistant;
begin
  prikazujemsporocilo := True;
  if tip = 1 then
  begin
   Application.MessageBox(PChar(sporocilo), 'NAPAKA', MB_OK + MB_ICONSTOP + MB_DEFBUTTON2);

//    mgd := Tassistant.Create(Application);
//    if not mgd.MovingToSync then
//    begin
//      mgd.MsgDlg.Title := 'NAPAKA';
//      mgd.MessageDlg(sporocilo, mtError, [mbOK], 0);
//    end;
  end;
  if tip = 2 then
  begin
  Application.MessageBox(PChar(sporocilo), 'OPOZORILO', MB_OK + MB_ICONWARNING +
    MB_DEFBUTTON2);


//    mgd := Tassistant.Create(Application);
//    if not mgd.MovingToSync then
//    begin
//      mgd.MsgDlg.Title := 'OPOZORILO';
//      mgd.MessageDlg(sporocilo, mtWarning, [mbOK], 0);
//    end;

  end;
  if tip = 3 then
  begin
  Application.MessageBox(PChar(sporocilo), 'INFO', MB_OK + MB_ICONINFORMATION + 
    MB_DEFBUTTON2);

//    mgd := Tassistant.Create(Application);
//    if not mgd.MovingToSync then
//    begin
//      mgd.MsgDlg.Title := 'INFO';
//      mgd.MessageDlg(sporocilo, mtInformation, [mbOK], 0);
//    end;

  end;
  prikazujemsporocilo := False;
  //mgd.Free;
end;
//
function msgvprasanje(sporocilo: string): boolean;
//var
//  mgd: TAssistant;
begin

 if Application.MessageBox(PChar(sporocilo),'POTRDITEV', MB_YESNO + MB_ICONQUESTION +
  MB_DEFBUTTON2) = IDYES then
    result := True
  else
    result := False;

//  mgd := Tassistant.Create(Application);
//  mgd.Balloon.Color := $00F1DAC6;
//  mgd.Balloon.Office2000Look := False;
//  mgd.MsgDlg.Title := 'POTRDILO/VPRAäANJE';
//  if mgd.MessageDlg(sporocilo, mtConfirmation, [mbYes, mbNo], 0) = mrYes then
//    result := True
//  else
//    result := False;
//
//  mgd.Free;
  //if MessageBox(Application.Handle,PChar(sporocilo),'POTRDILO/VPRAäANJE',MB_ICONQUESTION or MB_OKCANCEL)=ID_OK then

end;

procedure install();
var
  st: string;
begin
  try
    (*
        if Oracle then begin
          dmSql.Exec('ALTER TABLE STR_MESTO ADD (NKVALITETA NUMBER(4,2),CS NUMBER(2,0))', 'DBRECEPC');
        end;
        if MSsql then begin
          dmSql.Exec('ALTER TABLE STR_MESTO ADD NKVALITETA FLOAT, CS FLOAT', 'DBRECEPC');
        end;
        if db2 then begin
          dmSql.Exec('ALTER TABLE STR_MESTO ADD NKVALITETA FLOAT, CS FLOAT', 'DBRECEPC');
        end;
    *)

    if Oracle then
    begin
      dmSql.Exec('ALTER TABLE STR_MESTO ADD (NKVALITETA NUMBER(4,2))',
        'DBRECEPC');
    end;
    if MSsql then
    begin
      dmSql.Exec('ALTER TABLE STR_MESTO ADD NKVALITETA FLOAT', 'DBRECEPC');
    end;
    if db2 then
    begin
      dmSql.Exec('ALTER TABLE STR_MESTO ADD NKVALITETA FLOAT', 'DBRECEPC');
    end;

  except
  end;

  // old
  try
    if Oracle then
    begin
      dmSql.Exec('ALTER TABLE STR_MESTO ADD (LINK_ID NUMBER(10,0))',
        'DBRECEPC');
    end;
    if MSsql then
    begin
      dmSql.Exec('ALTER TABLE STR_MESTO ADD LINK_ID FLOAT', 'DBRECEPC');
    end;
    if db2 then
    begin
      dmSql.Exec('ALTER TABLE STR_MESTO ADD LINK_ID FLOAT', 'DBRECEPC');
    end;
  except
  end;

  // SAP DODATKI
  try
    if Oracle then
    begin
      dmSql.Exec('ALTER TABLE STR_MESTO ADD (OCE_A NUMBER(10,0), OCE_B NUMBER(10,0), OCE_C NUMBER(10,0))', 'DBRECEPC');
    end;
    if MSsql then
    begin
      dmSql.Exec('ALTER TABLE STR_MESTO ADD OCE_A FLOAT', 'DBRECEPC');
      dmSql.Exec('ALTER TABLE STR_MESTO ADD OCE_B FLOAT', 'DBRECEPC');
      dmSql.Exec('ALTER TABLE STR_MESTO ADD OCE_C FLOAT', 'DBRECEPC');
    end;
    if db2 then
    begin
      dmSql.Exec('ALTER TABLE STR_MESTO ADD OCE_A FLOAT', 'DBRECEPC');
      dmSql.Exec('ALTER TABLE STR_MESTO ADD OCE_B FLOAT', 'DBRECEPC');
      dmSql.Exec('ALTER TABLE STR_MESTO ADD OCE_C FLOAT', 'DBRECEPC');
    end;
  except
  end;

  try
    if Oracle then
    begin
      dmSql.Exec('ALTER TABLE STR_MESTO ADD (FIRMA VARCHAR2(15), B_AREA VARCHAR2(15), D_NALOG VARCHAR2(15))', 'DBRECEPC');
    end;
    if MSsql then
    begin
      dmSql.Exec('ALTER TABLE STR_MESTO ADD FIRMA VARCHAR(15)', 'DBRECEPC');
      dmSql.Exec('ALTER TABLE STR_MESTO ADD B_AREA VARCHAR(15)', 'DBRECEPC');
      dmSql.Exec('ALTER TABLE STR_MESTO ADD D_NALOG VARCHAR(15)', 'DBRECEPC');
    end;
    if db2 then
    begin
      dmSql.Exec('ALTER TABLE STR_MESTO ADD FIRMA VARCHAR(15)', 'DBRECEPC');
      dmSql.Exec('ALTER TABLE STR_MESTO ADD B_AREA VARCHAR(15)', 'DBRECEPC');
      dmSql.Exec('ALTER TABLE STR_MESTO ADD D_NALOG VARCHAR(15)', 'DBRECEPC');
    end;
  except
  end;
  try
    if MSSQL then
      dmSql.exec('ALTER TABLE STR_MESTO ADD KLJUC_DELITVE FLOAT', 'DBRECEPC');
    if Oracle then
      dmSql.exec('ALTER TABLE STR_MESTO ADD KLJUC_DELITVE NUMBER(7,3)',
        'DBRECEPC');
    if DB2 then
      dmSql.exec('ALTER TABLE STR_MESTO ADD KLJUC_DELITVE FLOAT', 'DBRECEPC');
  except
  end;
  try
    if MSSQL then
      dmSql.exec('ALTER TABLE STR_MESTO ADD ODBITNI_DELEZ FLOAT', 'DBRECEPC');
    if Oracle then
      dmSql.exec('ALTER TABLE STR_MESTO ADD ODBITNI_DELEZ NUMBER(7,3)',
        'DBRECEPC');
    if DB2 then
      dmSql.exec('ALTER TABLE STR_MESTO ADD ODBITNI_DELEZ FLOAT', 'DBRECEPC');
  except
  end;
  try
    if Oracle then
    begin
      dmSql.Exec('ALTER TABLE OSEBJE ADD (ODDELEK varchar2(50), TEL varchar2(15), FAX varchar2(15), EMAIL varchar2(50))', 'DBRECEPC');
    end;
    if MSsql then
    begin
      dmSql.Exec('ALTER TABLE OSEBJE ADD ODDELEK varchar2(50)', 'DBRECEPC');
      dmSql.Exec('ALTER TABLE OSEBJE ADD TEL varchar2(15)', 'DBRECEPC');
      dmSql.Exec('ALTER TABLE OSEBJE ADD FAX varchar2(15)', 'DBRECEPC');
      dmSql.Exec('ALTER TABLE OSEBJE ADD EMAIL varchar2(50)', 'DBRECEPC');
    end;
    if db2 then
    begin
      dmSql.Exec('ALTER TABLE OSEBJE ADD ODDELEK varchar2(50)', 'DBRECEPC');
      dmSql.Exec('ALTER TABLE OSEBJE ADD TEL varchar2(15)', 'DBRECEPC');
      dmSql.Exec('ALTER TABLE OSEBJE ADD FAX varchar2(15)', 'DBRECEPC');
      dmSql.Exec('ALTER TABLE OSEBJE ADD EMAIL varchar2(50)', 'DBRECEPC');
    end;
  except
  end;
  //   za poroËanje za SAVO in öe kaköno povezavo
  if ORACLE then
  begin
    try
      st := 'ALTER TABLE NIVO2  ADD SKUPINA_BC VARCHAR2(10)';
      dmSql.Exec(st, 'GASTRO');
    except
    end;
  end;
  if MSSQL then
  begin
    try
      st := 'ALTER TABLE dbo.NIVO2  ADD SKUPINA_BC VARCHAR(10)';
      dmSql.Exec(st, 'GASTRO');
    except
    end;
  end;
  if DB2 then
  begin
    try
      st := 'ALTER TABLE NIVO2  ADD SKUPINA_BC VARCHAR(10)';
      dmSql.Exec(st, 'GASTRO');
    except
    end;
  end;

  // db2 ALTER TABLE NIVO2  ALTER COLUMN KONTO_ID SET DATA TYPE VARCHAR (10)

  try
    if oracle then
    begin
      dmSql.Exec('ALTER TABLE NIVO2 MODIFY(KONTO_ID VARCHAR2(10))', 'GASTRO');
      dmSql.Exec('ALTER TABLE NIVO2 MODIFY(KONTO_ID_R VARCHAR2(10))',
        'GASTRO');
      dmSql.Exec('ALTER TABLE NIVO2 MODIFY(KONTO_ID_P VARCHAR2(10))',
        'GASTRO');
    end;
    if MSsQL then
    begin
      dmSql.Exec('ALTER TABLE NIVO2 ALTER COLUMN KONTO_ID VARCHAR(10)',
        'GASTRO');
      dmSql.Exec('ALTER TABLE NIVO2 ALTER COLUMN KONTO_ID_R VARCHAR(10)',
        'GASTRO');
      dmSql.Exec('ALTER TABLE NIVO2 ALTER COLUMN KONTO_ID_P VARCHAR(10)',
        'GASTRO');
    end;
    if DB2 then
    begin
      st :=
        'ALTER TABLE NIVO2  ALTER COLUMN KONTO_ID_P SET DATA TYPE VARCHAR (10)';
      dmSql.Exec(st, 'GASTRO');
      st :=
        'ALTER TABLE NIVO2  ALTER COLUMN KONTO_ID_R SET DATA TYPE VARCHAR (10)';
      dmSql.Exec(st, 'GASTRO');
      st :=
        'ALTER TABLE NIVO2  ALTER COLUMN KONTO_ID SET DATA TYPE VARCHAR (10)';
      dmSql.Exec(st, 'GASTRO');
    end;
  except
  end;

  if ORACLE then
  begin
    try
      st := 'ALTER TABLE NIVO2  ADD KONTO_ID_P VARCHAR2(6)';
      dmSql.Exec(st, 'GASTRO');
    except
    end;
  end;
  if MSSQL then
  begin
    try
      st := 'ALTER TABLE NIVO2  ADD KONTO_ID_P VARCHAR(6)';
      dmSql.Exec(st, 'GASTRO');
    except
    end;
  end;
  if DB2 then
  begin
    try
      st := 'ALTER TABLE NIVO2  ADD KONTO_ID_P VARCHAR(6)';
      dmSql.Exec(st, 'GASTRO');
    except
    end;
  end;
  //
  if ORACLE then
  begin
    try
      st := 'ALTER TABLE NIVO2  ADD KRITERIJ_ID NUMBER(7)';
      dmSql.Exec(st, 'GASTRO');
    except
    end;
  end;
  if MSSQL then
  begin
    try
      st := 'ALTER TABLE NIVO2  ADD KRITERIJ_ID FLOAT';
      dmSql.Exec(st, 'GASTRO');
    except
    end;
  end;
  if DB2 then
  begin
    try
      st := 'ALTER TABLE NIVO2  ADD KRITERIJ_ID FLOAT';
      dmSql.Exec(st, 'GASTRO');
    except
    end;
  end;
  //
  (*
    if ORACLE then begin
      try
        st := 'ALTER TABLE NIVO2  ADD KONTO_ID_R VARCHAR2(6)';
        dmSql.Exec(st, 'GASTRO');
        st := 'UPDATE NIVO2 SET KONTO_ID_R=KONTO_ID';
        dmSql.Exec(st, 'GASTRO');
      except
      end;
    end;
    if MSSQL then begin
      try
        st := 'ALTER TABLE NIVO2  ADD KONTO_ID_R VARCHAR(6)';
        dmSql.Exec(st, 'GASTRO');
        st := 'UPDATE NIVO2 SET KONTO_ID_R=KONTO_ID';
        dmSql.Exec(st, 'GASTRO');
      except
      end;
    end;
    if DB2 then begin
      try
        st := 'ALTER TABLE NIVO2  ADD KONTO_ID_R VARCHAR(6)';
        dmSql.Exec(st, 'GASTRO');
        st := 'UPDATE NIVO2 SET KONTO_ID_R=KONTO_ID';
        dmSql.Exec(st, 'GASTRO');
      except
      end;
    end;
  //
  *)
  if ORACLE then
  begin
    try
      st := 'ALTER TABLE NIVO2  ADD KONTO_ID VARCHAR2(6)';
      dmSql.Exec(st, 'GASTRO');
    except
    end;
  end;
  if MSSQL then
  begin
    try
      st := 'ALTER TABLE NIVO2  ADD KONTO_ID VARCHAR(6)';
      dmSql.Exec(st, 'GASTRO');
    except
    end;
  end;
  if DB2 then
  begin
    try
      st := 'ALTER TABLE NIVO2  ADD KONTO_ID VARCHAR(6)';
      dmSql.Exec(st, 'GASTRO');
    except
    end;
  end;

  try
    if oracle then
    begin
      dmSql.Exec('ALTER TABLE NIVO3 MODIFY(KONTO_ID VARCHAR2(10))', 'GASTRO');
      dmSql.Exec('ALTER TABLE NIVO3 MODIFY(KONTO_ID_R VARCHAR2(10))',
        'GASTRO');
    end;
    if MSsQL then
    begin
      dmSql.Exec('ALTER TABLE NIVO3 ALTER COLUMN KONTO_ID VARCHAR(10)',
        'GASTRO');
      dmSql.Exec('ALTER TABLE NIVO3 ALTER COLUMN KONTO_ID_R VARCHAR(10)',
        'GASTRO');
    end;
    if DB2 then
    begin
      try
        st :=
          'ALTER TABLE NIVO3  ALTER COLUMN KONTO_ID_R SET DATA TYPE VARCHAR (10)';
        dmSql.Exec(st, 'GASTRO');
        st :=
          'ALTER TABLE NIVO3  ALTER COLUMN KONTO_ID SET DATA TYPE VARCHAR (10)';
        dmSql.Exec(st, 'GASTRO');
      except
      end;
    end;
  except
  end;

  try
    dmSql.query('UPDATE NIVO3 SET DATUM=' + FormatSQLDateTime(DATE) +
      ' WHERE DATUM IS NULL', 'GASTRO');
  except
  end;
  try
    dmSql.query('SELECT KONTO_ID_R  FROM NIVO3', 'GASTRO');

  except
  end;
  if ORACLE then
  begin
    try
      st := 'ALTER TABLE NIVO3  ADD KONTO_ID_R VARCHAR2(6)';
      dmSql.Exec(st, 'GASTRO');
    except
    end;
  end;
  if MSSQL then
  begin
    try
      st := 'ALTER TABLE NIVO3  ADD KONTO_ID_R VARCHAR(6)';
      dmSql.Exec(st, 'GASTRO');
    except
    end;
  end;
  if DB2 then
  begin
    try
      st := 'ALTER TABLE NIVO3  ADD KONTO_ID_R VARCHAR(6)';
      dmSql.Exec(st, 'GASTRO');
    except
    end;
  end;

  // 06.03.2002
  try
    if MSSQL then
      dmSql.exec('ALTER TABLE NIVO3 ADD PENZION_OBROK FLOAT)', 'GASTRO');
    if Oracle then
      dmSql.exec('ALTER TABLE NIVO3 ADD PENZION_OBROK NUMBER (6)', 'GASTRO');
    if DB2 then
      dmSql.exec('ALTER TABLE NIVO3 ADD PENZION_OBROK DOUBLE', 'GASTRO');
  except
  end;

  try
    if MSSQL then
      dmSql.exec('ALTER TABLE NIVO3 ADD DATUM datetime)', 'GASTRO');
    if Oracle then
      dmSql.exec('ALTER TABLE NIVO3 ADD DATUM DATE', 'GASTRO');
    if DB2 then
      dmSql.exec('ALTER TABLE NIVO3 ADD DATUM TIMESTAMP ', 'GASTRO');
    dmSql.exec('UPDATE NIVO3 SET DATUM=' + FormatSQLDateTime(Date), 'GASTRO')
  except
  end;

  try
    if MSSQL then
      dmSql.exec('ALTER TABLE NIVO3 ADD KONTO_ID VARCHAR(6)', 'GASTRO')
    else if Oracle then
      dmSql.exec('ALTER TABLE NIVO3 ADD KONTO_ID VARCHAR2(6)', 'GASTRO');
    if DB2 then
      dmSql.exec('ALTER TABLE NIVO3 ADD KONTO_ID VARCHAR(6)', 'GASTRO');
  except
  end;
  try
    if MSSQL then
      dmSql.exec('ALTER TABLE NIVO3 ADD NIVO2_ID FLOAT', 'GASTRO')
    else if Oracle then
      dmSql.exec('ALTER TABLE NIVO3 ADD NIVO2_ID NUMBER(6,0)', 'GASTRO');
    if DB2 then
      dmSql.exec('ALTER TABLE NIVO3 ADD NIVO2_ID DOUBLE', 'GASTRO');
  except
  end;
  try
    if MSSQL then
      dmSql.exec('ALTER TABLE NIVO3 ADD TARIFA_ID FLOAT', 'GASTRO')
    else if Oracle then
      dmSql.exec('ALTER TABLE NIVO3 ADD TARIFA_ID NUMBER(6,0)', 'GASTRO');
    if DB2 then
      dmSql.exec('ALTER TABLE NIVO3 ADD TARIFA_ID DOUBLE', 'GASTRO');
  except
  end;
  try
    if MSSQL then
      dmSql.exec('ALTER TABLE NIVO3 ADD NABAVNA_TARIFA_ID FLOAT', 'GASTRO')
    else if Oracle then
      dmSql.exec('ALTER TABLE NIVO3 ADD NABAVNA_TARIFA_ID NUMBER(6,0)',
        'GASTRO');
    if DB2 then
      dmSql.exec('ALTER TABLE NIVO3 ADD NABAVNA_TARIFA_ID DOUBLE', 'GASTRO');
  except
  end;
  try
    if MSSQL then
      dmSql.exec('ALTER TABLE NIVO3 ADD NACIN_PRODAJE FLOAT', 'GASTRO')
    else if Oracle then
      dmSql.exec('ALTER TABLE NIVO3 ADD NACIN_PRODAJE NUMBER(6,0)', 'GASTRO');
    if DB2 then
      dmSql.exec('ALTER TABLE NIVO3 ADD NACIN_PRODAJE DOUBLE', 'GASTRO');
  except
  end;
  try
    if MSSQL then
      dmSql.exec('ALTER TABLE NIVO3 ADD RECEPTURA_DANE VARCHAR(2)', 'GASTRO')
    else if Oracle then
      dmSql.exec('ALTER TABLE NIVO3 ADD RECEPTURA_DANE VARCHAR2(2)', 'GASTRO');
    if DB2 then
      dmSql.exec('ALTER TABLE NIVO3 ADD RECEPTURA_DANE VARCHAR(2)', 'GASTRO');
  except
  end;

  if ORACLE then
  begin
    try
      st := 'ALTER TABLE TARIFA ADD (KNJ_SIFRA VARCHAR2(10))';
      dmSql.Exec(st, 'GASTRO');
    except
    end;
  end;
  if MSSQL then
  begin
    try
      st := 'ALTER TABLE dbo.TARIFA ADD KNJ_SIFRA VARCHAR(10)';
      dmSql.Exec(st, 'GASTRO');
    except
    end;
  end;
  if DB2 then
  begin
    try
      st := 'ALTER TABLE TARIFA ADD  KNJ_SIFRA VARCHAR(10)';
      dmSql.Exec(st, 'GASTRO');
    except
    end;
  end;

  if ORACLE then
  begin
    try
      st := 'ALTER TABLE TARIFA ADD (NAZIV2 VARCHAR2(50))';
      dmSql.Exec(st, 'GASTRO');
      st := 'UPDATE TARIFA SET NAZIV2=NAZIV';
      dmSql.Exec(st, 'GASTRO');

    except
    end;
  end;
  if MSSQL then
  begin
    try
      st := 'ALTER TABLE dbo.TARIFA ADD NAZIV2 VARCHAR(50)';
      st := 'UPDATE TARIFA SET NAZIV2=NAZIV';
      dmSql.Exec(st, 'GASTRO');
    except
    end;
  end;
  if DB2 then
  begin
    try
      st := 'ALTER TABLE TARIFA ADD  NAZIV2 VARCHAR(50)';
      st := 'UPDATE TARIFA SET NAZIV2=NAZIV';
      dmSql.Exec(st, 'GASTRO');
    except
    end;
  end;
  // OLD
  if ORACLE then
  begin
    try
      st := 'ALTER TABLE TARIFA ADD (DDV_NEGRE NUMBER(4,0))';
      dmSql.Exec(st, 'GASTRO');
    except
    end;
  end;
  if MSSQL then
  begin
    try
      st := 'ALTER TABLE TARIFA ADD DDV_NEGRE FLOAT';
      dmSql.Exec(st, 'GASTRO');
    except
    end;
  end;
  if DB2 then
  begin
    try
      st := 'ALTER TABLE TARIFA ADD  DDV_NEGRE DOUBLE';
      dmSql.Exec(st, 'GASTRO');
    except
    end;
  end;

  try
    if Oracle then
    begin
      dmSql.Exec('ALTER TABLE PARTNER ADD (CRM_ID  VARCHAR2(24))', 'DBRECEPC');
    end;
    if MSsql then
    begin
      dmSql.Exec('ALTER TABLE PARTNER ADD  CRM_ID  VARCHAR(24)', 'DBRECEPC');
    end;
    if db2 then
    begin
      dmSql.Exec('ALTER TABLE PARTNER ADD  CRM_ID  VARCHAR(24)', 'DBRECEPC');
    end;
  except
  end;

  try
    if Oracle then
    begin
      dmSql.Exec('ALTER TABLE PARTNER ADD (V_UPORABI number(2,0))', 'DBRECEPC');
    end;
    if MSsql then
    begin
      dmSql.Exec('ALTER TABLE PARTNER ADD  V_UPORABI float', 'DBRECEPC');
    end;
    if db2 then
    begin
      dmSql.Exec('ALTER TABLE PARTNER ADD  V_UPORABI DOUBLE', 'DBRECEPC');
    end;
  except
  end;

  try
    if Oracle then
    begin
      dmSql.Exec('ALTER TABLE PARTNER ADD (KNJ_DODATEK VARCHAR2(14))',
        'DBRECEPC');
    end;
    if MSsql then
    begin
      dmSql.Exec('ALTER TABLE PARTNER ADD  KNJ_DODATEK VARCHAR(14)',
        'DBRECEPC');
    end;
    if db2 then
    begin
      dmSql.Exec('ALTER TABLE PARTNER ADD  KNJ_DODATEK VARCHAR(14)',
        'DBRECEPC');
    end;
  except
  end;

  try
    if Oracle then
    begin
      dmSql.Exec('ALTER TABLE PARTNER ADD (KNJ_KUPEC VARCHAR2(14), KNJ_DOBAVITELJ VARCHAR2(14))', 'DBRECEPC');
    end;
    if MSsql then
    begin
      dmSql.Exec('ALTER TABLE PARTNER ADD KNJ_KUPEC VARCHAR(14)', 'DBRECEPC');
      dmSql.Exec('ALTER TABLE PARTNER ADD KNJ_DOBAVITELJ VARCHAR(14)',
        'DBRECEPC');
    end;
    if db2 then
    begin
      dmSql.Exec('ALTER TABLE PARTNER ADD KNJ_KUPEC VARCHAR(14)', 'DBRECEPC');
      dmSql.Exec('ALTER TABLE PARTNER ADD KNJ_DOBAVITELJ VARCHAR(14)',
        'DBRECEPC');
    end;
  except
  end;
  try
    if Oracle then
    begin
      try
        dmSql.Exec('UPDATE PARTNER SET DAVCNAST=null WHERE DAVCNAST=' +
          '''SI''',
          'DBRECEPC');
      except
      end;
      dmSql.Exec('ALTER TABLE PARTNER ADD DAVCNAST VARCHAR2(24)', 'DBRECEPC');
      dmSql.Exec('UPDATE PARTNER SET DAVCNAST=' + '''SI''' +
        '||DAVCNASTEVILKA WHERE DAVCNASTEVILKA IS NOT NULL', 'DBRECEPC');
    end;
    if MSsql then
    begin
      dmSql.Exec('ALTER TABLE PARTNER ADD DAVCNAST VARCHAR(24)', 'DBRECEPC');
      // UPDATE DBO.PARTNER SET DAVCNAST = 'SI'+RTRIM(LTRIM(STR(DAVCNASTEVILKA))) WHERE DAVCNASTEVILKA IS NOT NULL;
      dmSql.Exec('UPDATE dbo.PARTNER SET DAVCNAST=' + '''SI''' +
        ' + RTRIM(LTRIM(STR(DAVCNASTEVILKA))) WHERE DAVCNASTEVILKA IS NOT NULL',
        'DBRECEPC')
    end;
    if db2 then
    begin
      dmSql.Exec('ALTER TABLE PARTNER ADD DAVCNAST VARCHAR(24)', 'DBRECEPC');
      dmSql.Exec('UPDATE PARTNER SET DAVCNAST=' + '''SI''' +
        'TO_CHAR(DAVCNASTEVILKA)', 'DBRECEPC')
    end;

  except
  end;
  try
    if Oracle then
      dmSql.Exec('alter table partner modify DAVCNASTEVILKA number(15,0)',
        'DBRECEPC');
  except
  end;
  try
    dmSql.query('SELECT obcina_id FROM PARTNER', 'DBRECEPC');

  except
  end;

  try
    if Oracle then
      dmSql.Exec('alter table partner modify obcina_id number(7)',
        'DBRECEPC');
    if MsSql then
      dmSql.Exec('alter table partner modify obcina_id float', 'DBRECEPC');

  except
  end;

  try
    if oracle then
    begin
      dmSql.Exec('CREATE TABLE JAVNIRAZPISVR (STRAZPISA VARCHAR2(15) NOT NULL,STPOGODBE VARCHAR2(20) NOT NULL,NIVO4_ID NUMBER(9) NOT NULL,PARTNER_ID NUMBER(9), KOLICINA NUMBER(14,3),ENOTA_MERE_ID NUMBER (5), CENA NUMBER (14,2),' +
        ' CONSTRAINT PK_JAVNIRAZPISVR PRIMARY KEY (STRAZPISA,STPOGODBE,NIVO4_ID ))',
        'DBRECEPC');
    end;
    if MsSql then
    begin
      dmSql.Exec('CREATE TABLE JAVNIRAZPISVR (STRAZPISA VARCHAR(15) NOT NULL,STPOGODBE VARCHAR(20) NOT NULL,NIVO4_ID FLOAT NOT NULL, PARTNER_ID FLOAT, KOLICINA FLOAT, ENOTA_MERE_ID FLOAT, CENA FLOAT,' +
        ' CONSTRAINT PK_JAVNIRAZPISVR PRIMARY KEY (STRAZPISA,STPOGODBE,NIVO4_ID ))',
        'DBRECEPC');
    end;
  except
  end;
  try
    if oracle then
    begin
      dmSql.Exec('ALTER TABLE JAVNIRAZPISVR MODIFY(CENA NUMBER(16,4))',
        'DBRECEPC');
    end;
  except
  end;
  try
    if oracle then
    try
      dmsql.Exec('CREATE INDEX IN03_NAROCGL ON NAROC_GL (LETO, KLAVZULA_ID, STATUS)', 'GASTRO');
    except
    end;
    dmsql.Exec('ALTER TABLE NAROC_GL MODIFY (LETO NUMBER(4) NOT NULL))',
      'GASTRO');
    dmsql.Exec('ALTER TABLE NAROC_GL ADD (LETO NUMBER(4))', 'GASTRO');
    //UPDATE NAROC_GL SET LETO=TO_NUMBER(DATUM,'yyyy')
    dmsql.Exec('ALTER TABLE NAROC_GL MODIFY (STPOGODBE VARCHAR2(20))',
      'GASTRO');
    dmsql.Exec('ALTER TABLE MATE_GL MODIFY (STPOGODBE VARCHAR2(20))', 'GASTRO');
    dmsql.Exec('ALTER TABLE NAROC_GL ADD (ROK_PLACILA NUMBER(4))', 'GASTRO');
    dmsql.Exec('ALTER TABLE NAROC_GL ADD (KONTAKT_ID NUMBER(7))', 'GASTRO');
    dmsql.Exec('ALTER TABLE NAROC_GL ADD (KLAVZULA_ID NUMBER(7))', 'GASTRO');
  except
  end;

  try
    dmsql.exec('ALTER TABLE NAROC_GL ADD (FIRMA_ID INTEGER DEFAULT 0 NOT NULL)',
      'GASTRO');
    //OBDELAVA
    dmsql.exec('ALTER TABLE NAROC_GL ADD (OBDELAVA_ID  INTEGER)', 'GASTRO');
  except
  end;

  try
    dmsql.Exec('CREATE INDEX IN03_MATEVR ON MATE_VR (LETO,NAROC_ID)', 'GASTRO');
  except
  end;
  try
    dmsql.Exec('DROP INDEX IN01_NAROC_VR ', 'GASTRO');
  except
  end;
  try
    if oracle then
    begin
      dmSql.Exec('ALTER TABLE NAROC_VR MODIFY(VHODNA_CENA NUMBER(16,4))',
        'GASTRO');
      dmSql.Exec('ALTER TABLE NAROC_VR MODIFY(PRODAJNA_CENA NUMBER(16,4))',
        'GASTRO');
      dmSql.Exec('ALTER TABLE NAROC_VR MODIFY(ODVISNI_ZNESEK NUMBER(16,4))',
        'GASTRO');
      dmSql.Exec('ALTER TABLE NAROC_VR MODIFY(ODVISNI_ZNESEK NUMBER(16,4))',
        'GASTRO');
      dmSql.Exec('ALTER TABLE NAROC_VR MODIFY(MARZA_ZNESEK NUMBER(16,4))',
        'GASTRO');
      dmSql.Exec('ALTER TABLE NAROC_VR MODIFY(RABAT_ZNESEK NUMBER(16,4))',
        'GASTRO');

      try
        dmSql.exec('ALTER TABLE NAROC_VR ADD (FIRMA_ID INTEGER DEFAULT 0 NOT NULL)', 'GASTRO');
      except
      end;

    end;
  except
  end;

  try //dodam zahtevek_pozicije..

    dmsql.Exec('ALTER TABLE NAROC_VR ADD (Zahtevek_pozicije VARCHAR2(150 BYTE))',
      'GASTRO');

  except
  end;
  // 30.10.2004
  (*  TRY
       dmsql.Exec('DROP UNIQUE INDEX IN02_NAROCVR ','GASTRO');
    EXCEPT
    END;
    TRY
       dmsql.Exec('CREATE UNIQUE INDEX IN02_NAROCVR ON NAROC_VR(LETO, NAROC_ID, NIVO4_ID, BAR_CODE)','GASTRO');
    EXCEPT
    END;
  *)

  try
    if oracle then
      dmsql.Exec('ALTER TABLE NAROC_VR ADD DOB_KOL  NUMBER (14,4)', 'GASTRO');
    if MsSql then
      dmsql.Exec('ALTER TABLE NAROC_VR ADD ADD DOB_KOL  FLOAT', 'GASTRO');
    if db2 then
      dmsql.Exec('ALTER TABLE NAROC_VR ADD ADD DOB_KOL  FLOAT', 'GASTRO');
  except
  end;

  try
    if oracle then
      dmsql.Exec('ALTER TABLE NAROC_VR ADD (BAR_CODE VARCHAR2(13))', 'GASTRO');
    if MsSql then
      dmsql.Exec('ALTER TABLE NAROC_VR ADD BAR_CODE VARCHAR(13)', 'GASTRO');
    if db2 then
      dmsql.Exec('ALTER TABLE NAROC_VR ADD BAR_CODE VARCHAR(13)', 'GASTRO');
  except
  end;
  if ORACLE then
  begin
    try
      st := 'ALTER TABLE NAROC_VR  ADD POLNJENJE  NUMBER (14,4)';
      dmSql.Exec(st, 'GASTRO');
    except
    end;
  end;
  if MSSQL then
  begin
    try
      st := 'ALTER TABLE NAROC_VR  ADD POLNJENJE FLOAT';
      dmSql.Exec(st, 'GASTRO');
    except
    end;
  end;
  if DB2 then
  begin
    try
      st := 'ALTER TABLE NAROC_VR  ADD POLNJENJE DOUBLE';
      dmSql.Exec(st, 'GASTRO');
    except
    end;
  end;
  if ORACLE then
  begin
    try
      st := 'ALTER TABLE NAROC_VR  ADD TRANSPORTPACK  NUMBER (14,4)';
      dmSql.Exec(st, 'GASTRO');
    except
    end;
  end;
  if MSSQL then
  begin
    try
      st := 'ALTER TABLE NAROC_VR  ADD TRANSPORTPACK FLOAT';
      dmSql.Exec(st, 'GASTRO');
    except
    end;
  end;
  if DB2 then
  begin
    try
      st := 'ALTER TABLE NAROC_VR  ADD TRANSPORTPACK DOUBLE';
      dmSql.Exec(st, 'GASTRO');
    except
    end;
  end;
  try
    if oracle then
      dmsql.Exec('ALTER TABLE NAROC_VR ADD (LETO NUMBER(4))', 'GASTRO');
    if oracle then
      dmsql.Exec('ALTER TABLE NAROC_VR ADD (DATUM DATE)', 'GASTRO');
    if oracle then
      dmsql.Exec('ALTER TABLE NAROC_VR ADD (STZAHTEVKA VARCHAR2(15))',
        'GASTRO');
  except
  end;

  try
    if oracle then
    begin
      dmSql.Exec('CREATE TABLE KLAVZULA (  KLAVZULA_ID   NUMBER (7)    NOT NULL,  NAZIVISKANJE  VARCHAR2 (40)  NOT NULL, NAZIV  VARCHAR2 (500) ) ', 'GASTRO');
      dmSql.Exec('CREATE UNIQUE INDEX IN00_KLAVZULA ON  KLAVZULA(KLAVZULA_ID) ',
        'GASTRO');

    end;
  except
  end;
  try
    dmsql.Exec('ALTER TABLE KLAVZULA MODIFY (NAZIV  VARCHAR2(500) )', 'GASTRO');

  except
  end;
  try
    dmsql.Exec('ALTER TABLE KLAVZULA ADD (FIRMA_ID  NUMBER)', 'GASTRO');
  except
  end;

  try
    dmsql.Exec('CREATE TABLE NAROC_DEFAULT_KLAVZULA(FIRMA_ID NUMBER NOT NULL,KLAVZULA_ID  NUMBER NOT NULL)', 'GASTRO');
    dmsql.Exec('ALTER TABLE NAROC_DEFAULT_KLAVZULA ADD (CONSTRAINT NAROC_DEFAULT_KLAVZULA_PK PRIMARY KEY(FIRMA_ID, KLAVZULA_ID))', 'GASTRO');
  except
  end;

  try
    if oracle then
      dmsql.Exec('ALTER TABLE JAVNIRAZPIS MODIFY (STPOGODBE VARCHAR2(20))',
        'DBRECEPC');
  except
  end;

  with tdmsql.Create(Application) do
  begin
    try
      exec('CREATE TABLE NAROC_STRMESTA (OPERATER_ID   NUMBER,STR_MESTO_ID  NUMBER)', 'GASTRO');
    except
    end;

    try
      exec('CREATE UNIQUE INDEX INDEX_STRMESTA ON NAROC_STRMESTA (OPERATER_ID, STR_MESTO_ID)', 'GASTRO');
    except
    end;

    try
      exec('ALTER TABLE GASTS.NAROC_OSEBE ADD (SMTPUSER  VARCHAR2(100 BYTE))',
        'GASTRO');
    except
    end;

    try
      exec('ALTER TABLE GASTS.NAROC_OSEBE ADD (SMTPPASS  VARCHAR2(100 BYTE))',
        'GASTRO');
    except
    end;
    free;
  end;

  try
    dmsql.Exec('ALTER TABLE NAROC_POGODBA ADD (KVALITETA NUMBER)', 'GASTRO');
  except
  end;

  try
    if oracle then
      dmsql.Exec('ALTER TABLE NAROC_POGODBAVR ADD (DATUM_OD date,DATUM_DO date)',
        'GASTRO');
  except
  end;
  try
    if oracle then
      dmsql.Exec('ALTER TABLE NAROC_POGODBAVR ADD (DCENIK_ID VARCHAR2(20))',
        'GASTRO');
  except
  end;

  try
    if oracle then
      dmsql.Exec('ALTER TABLE NAROC_POGODBAVR ADD (OPOMBA  VARCHAR2(244 BYTE))',
        'GASTRO');
  except
  end;

  try
    if oracle then
      dmsql.Exec('ALTER TABLE NAROC_POGODBAVR ADD (STOP  NUMBER(1) DEFAULT 0 )',
        'GASTRO');
  except
  end;

  try
    if oracle then
      dmsql.Exec('ALTER TABLE NAROC_POGODBAVR ADD (DATUM_OD date,DATUM_DO date)',
        'GASTRO');
  except
  end;
  try
    if oracle then
      dmsql.Exec('ALTER TABLE NAROC_POGODBAVR ADD (DCENIK_ID VARCHAR2(20))',
        'GASTRO');
  except
  end;

  if oracle then
  begin
    try
      st :=
        'CREATE TABLE VRSTA_NAROCILA  (VRSTA_NAROCILA              NUMBER(4,0)    NOT NULL, ' +
        '  NAZIV             VARCHAR2(80) NOT NULL, ' +
        '  CONSTRAINT PK00_VRSTA_NAROCILA ' +
        '  PRIMARY KEY (VRSTA_NAROCILA)  USING INDEX  ) ';
      dmSql.Exec(st, 'GASTRO');
      if not ZAVOD then
      begin
        dmSql.Exec('INSERT INTO VRSTA_NAROCILA ( VRSTA_NAROCILA, NAZIV ) VALUES (1, ' + '''' + 'NaroËilo materiala' + '''' + ')', 'GASTRO');
        dmSql.Exec('INSERT INTO VRSTA_NAROCILA ( VRSTA_NAROCILA, NAZIV ) VALUES (2,' + '''' + 'NaroËilo storitev' + '''' + ')', 'GASTRO');
        dmSql.Exec('INSERT INTO VRSTA_NAROCILA ( VRSTA_NAROCILA, NAZIV ) VALUES (3,' + '''' + 'NaroËilo OS' + '''' + ')', 'GASTRO');
      end;
    except
    end;
  end; // Ëe je oracle
  if mssql then
  begin
    try
      st :=
        'CREATE TABLE dbo.VRSTA_NAROCILA (VRSTA_NAROCILA             FLOAT    NOT NULL, ' +
        '  NAZIV             VARCHAR(80) NOT NULL, ' +
        '  CONSTRAINT PK00_VRSTA_NAROCILA ' +
        '  PRIMARY KEY (VRSTA_NAROCILA)  ) ';
      dmSql.Exec(st, 'GASTRO');
    except
    end;
  end; // Ëe je oracle
  if DB2 then
  begin
    try
      st :=
        'CREATE TABLE VRSTA_NAROCILA (VRSTA_NAROCILA             DOUBLE    NOT NULL, ' +
        '  NAZIV             VARCHAR(80) NOT NULL, ' +
        '  CONSTRAINT PK00_VRSTA_NAROCILA ' +
        '  PRIMARY KEY (VRSTA_NAROCILA)  USING INDEX  ) ';
      dmSql.Exec(st, 'GASTRO');
    except
    end;
  end; // Ëe je oracle
  try
    dmSql.Exec('CREATE UNIQUE INDEX IN00_TIPDZ ON VRSTA_NAROCILA(VRSTA_NAROCILA)', 'GASTRO');
  except
  end;

  try
    dmSql.Exec('ALTER TABLE VRSTA_NAROCILA ADD (DOBAVAVNEDELJO  SMALLINT DEFAULT 0)', 'GASTRO');
  except
  end;

  with tdmsql.Create(Application) do
  begin
    try
      exec('ALTER TABLE NAROCZ_GL ADD (V_OBDELAVI NUMBER(1,0) DEFAULT 0)',
        'GASTRO');
    except
    end;
    try
      exec('ALTER TABLE NAROCZ_GL ADD (FIRMA_ID INTEGER DEFAULT 0 NOT NULL)',
        'GASTRO');
    except
    end;

    try
      exec('ALTER TABLE NAROCZ_GL MODIFY(VRSTA_ZAHTEVKA NUMBER(9))',
        'GASTRO');
    except
    end;
    free;
  end;

  with tdmsql.Create(Application) do
  begin
    try
      exec('ALTER TABLE NAROCZ_VR ADD (v_obdelavi NUMBER(1,0) DEFAULT 0)',
        'GASTRO');
    except
    end;

    try
      exec('ALTER TABLE NAROCZ_VR ADD (OBDELAL_USER NUMBER(14,0) DEFAULT 0 NOT NULL)', 'GASTRO');
    except
    end;

    try
      exec('ALTER TABLE NAROCZ_VR ADD (FIRMA_ID INTEGER DEFAULT 0 NOT NULL)',
        'GASTRO');
    except
    end;
    free;
  end;

  if oracle then
  begin
    try
      st :=
        'CREATE TABLE TIPDZ (TIP_DAVCNEGA_ZAV             NUMBER(6,0)    NOT NULL, ' +
        '  NAZIV             VARCHAR2(20) NOT NULL, ' +
        '  OPOMBA            VARCHAR2(80), ' +
        '  METODA            VARCHAR2(20), ' +
        '  KNJ_SIFRA         VARCHAR2(10), ' +
        '  CONSTRAINT PK00_TIPDZ ' +
        '  PRIMARY KEY (TIP_DAVCNEGA_ZAV)  USING INDEX  ) ';
      dmSql.Exec(st, 'DBRECEPC');
      dmSql.Exec('INSERT INTO TIPDZ ( TIP_DAVCNEGA_ZAV, NAZIV ) VALUES (1, ' +
        '''' + 'domaËi' + '''' + ')', 'DBRECEPC');
      dmSql.Exec('INSERT INTO TIPDZ ( TIP_DAVCNEGA_ZAV, NAZIV ) VALUES (2,' +
        '''' + 'tuji EU' + '''' + ')', 'DBRECEPC');
      dmSql.Exec('INSERT INTO TIPDZ ( TIP_DAVCNEGA_ZAV, NAZIV ) VALUES (3,' +
        '''' + 'pavöal/kmet' + '''' + ')', 'DBRECEPC');
      dmSql.Exec('INSERT INTO TIPDZ ( TIP_DAVCNEGA_ZAV, NAZIV ) VALUES (4,' +
        '''' + 'NI davËni zavezanec' + '''' + ')', 'DBRECEPC');
      dmSql.Exec('INSERT INTO TIPDZ ( TIP_DAVCNEGA_ZAV, NAZIV ) VALUES (5,' +
        '''' + 'uvoz' + '''' + ')', 'DBRECEPC');
      dmSql.Exec('INSERT INTO TIPDZ ( TIP_DAVCNEGA_ZAV, NAZIV ) VALUES (6,' +
        '''' + 'izvoz' + '''' + ')', 'DBRECEPC');
      dmSql.Exec('INSERT INTO TIPDZ ( TIP_DAVCNEGA_ZAV, NAZIV ) VALUES (7,' +
        '''' + 'tuji' + '''' + ')', 'DBRECEPC');
      dmSql.Exec('INSERT INTO TIPDZ ( TIP_DAVCNEGA_ZAV, NAZIV ) VALUES (8,' +
        '''' + 'konzulat' + '''' + ')', 'DBRECEPC');
    except
    end;
  end; // Ëe je oracle
  if mssql then
  begin
    try
      st :=
        'CREATE TABLE dbo.TIPDZ (TIP_DAVCNEGA_ZAV             FLOAT    NOT NULL, ' +
        '  NAZIV             VARCHAR(20) NOT NULL, ' +
        '  OPOMBA            VARCHAR(80), ' +
        '  METODA            VARCHAR(20), ' +
        '  KNJ_SIFRA         VARCHAR(10), ' +
        '  CONSTRAINT PK00_TIPDZ ' +
        '  PRIMARY KEY (TIP_DAVCNEGA_ZAV)  ) ';
      dmSql.Exec(st, 'DBRECEPC');
      dmSql.Exec('INSERT INTO TIPDZ ( TIP_DAVCNEGA_ZAV, NAZIV ) VALUES (1, ' +
        '''' + 'domaËi' + '''' + ')', 'DBRECEPC');
      dmSql.Exec('INSERT INTO TIPDZ ( TIP_DAVCNEGA_ZAV, NAZIV ) VALUES (2,' +
        '''' + 'tuji' + '''' + ')', 'DBRECEPC');
      dmSql.Exec('INSERT INTO TIPDZ ( TIP_DAVCNEGA_ZAV, NAZIV ) VALUES (3,' +
        '''' + 'pavöal/kmet' + '''' + ')', 'DBRECEPC');
      dmSql.Exec('INSERT INTO TIPDZ ( TIP_DAVCNEGA_ZAV, NAZIV ) VALUES (4,' +
        '''' + 'NI davËni zavezanec' + '''' + ')', 'DBRECEPC');
      dmSql.Exec('INSERT INTO TIPDZ ( TIP_DAVCNEGA_ZAV, NAZIV ) VALUES (5,' +
        '''' + 'uvoz' + '''' + ')', 'DBRECEPC');
      dmSql.Exec('INSERT INTO TIPDZ ( TIP_DAVCNEGA_ZAV, NAZIV ) VALUES (6,' +
        '''' + 'izvoz' + '''' + ')', 'DBRECEPC');
      dmSql.Exec('INSERT INTO TIPDZ ( TIP_DAVCNEGA_ZAV, NAZIV ) VALUES (7,' +
        '''' + 'tuji EU' + '''' + ')', 'DBRECEPC');
      dmSql.Exec('INSERT INTO TIPDZ ( TIP_DAVCNEGA_ZAV, NAZIV ) VALUES (8,' +
        '''' + 'konzulat' + '''' + ')', 'DBRECEPC');
    except
    end;
  end; // Ëe je oracle
  if DB2 then
  begin
    try
      st :=
        'CREATE TABLE TIPDZ (TIP_DAVCNEGA_ZAV             DOUBLE    NOT NULL, ' +
        '  NAZIV             VARCHAR(20) NOT NULL, ' +
        '  OPOMBA            VARCHAR(80), ' +
        '  METODA            VARCHAR(20), ' +
        '  KNJ_SIFRA         VARCHAR(10), ' +
        '  CONSTRAINT PK00_TIPDZ ' +
        '  PRIMARY KEY (TIP_DAVCNEGA_ZAV)  USING INDEX  ) ';
      dmSql.Exec(st, 'DBRECEPC');
      dmSql.Exec('INSERT INTO TIPDZ ( TIP_DAVCNEGA_ZAV, NAZIV ) VALUES (1, ' +
        '''' + 'domaËi' + '''' + ')', 'DBRECEPC');
      dmSql.Exec('INSERT INTO TIPDZ ( TIP_DAVCNEGA_ZAV, NAZIV ) VALUES (2,' +
        '''' + 'tuji' + '''' + ')', 'DBRECEPC');
      dmSql.Exec('INSERT INTO TIPDZ ( TIP_DAVCNEGA_ZAV, NAZIV ) VALUES (3,' +
        '''' + 'pavöal/kmet' + '''' + ')', 'DBRECEPC');
      dmSql.Exec('INSERT INTO TIPDZ ( TIP_DAVCNEGA_ZAV, NAZIV ) VALUES (4,' +
        '''' + 'NI davËni zavezanec' + '''' + ')', 'DBRECEPC');
      dmSql.Exec('INSERT INTO TIPDZ ( TIP_DAVCNEGA_ZAV, NAZIV ) VALUES (5,' +
        '''' + 'uvoz' + '''' + ')', 'DBRECEPC');
      dmSql.Exec('INSERT INTO TIPDZ ( TIP_DAVCNEGA_ZAV, NAZIV ) VALUES (6,' +
        '''' + 'izvoz' + '''' + ')', 'DBRECEPC');
      dmSql.Exec('INSERT INTO TIPDZ ( TIP_DAVCNEGA_ZAV, NAZIV ) VALUES (7,' +
        '''' + 'tuji EU' + '''' + ')', 'DBRECEPC');
      dmSql.Exec('INSERT INTO TIPDZ ( TIP_DAVCNEGA_ZAV, NAZIV ) VALUES (8,' +
        '''' + 'konzulat' + '''' + ')', 'DBRECEPC');
    except
    end;
  end; // Ëe je oracle
  try
    dmSql.Exec('CREATE UNIQUE INDEX IN00_TIPDZ ON TIPDZ(TIP_DAVCNEGA_ZAV)',
      'DBRECEPC');
  except
  end;

  try

    dmSql.Exec('CREATE UNIQUE INDEX IN00_TIPPARTNER ON TIPPARTNER(TIP_PARTNER)',
      'DBRECEPC');

    (*

    *)
  except
  end;

  with tdmsql.create(Application) do
  begin
    try
      exec('ALTER TABLE NAROCREPORTI ADD (FIRMA_ID NUMBER(10,0) DEFAULT 0 NOT NULL)',
        'GASTRO');
    except
    end;
    free;
  end;

  try
    if oracle then
    begin
      dmSql.Exec('ALTER TABLE NIVO4 MODIFY(KONTO_ID VARCHAR2(10))', 'GASTRO');
      dmSql.Exec('ALTER TABLE NIVO4 MODIFY(KONTO_ID_R VARCHAR2(10))',
        'GASTRO');
    end;
    if MSsQL then
    begin
      dmSql.Exec('ALTER TABLE NIVO4 ALTER COLUMN KONTO_ID VARCHAR(10)',
        'GASTRO');
      dmSql.Exec('ALTER TABLE NIVO4 ALTER COLUMN KONTO_ID_R VARCHAR(10)',
        'GASTRO');
    end;
    if DB2 then
    begin
      try
        st :=
          'ALTER TABLE NIVO4  ALTER COLUMN KONTO_ID_R SET DATA TYPE VARCHAR (10)';
        dmSql.Exec(st, 'GASTRO');
        st :=
          'ALTER TABLE NIVO4  ALTER COLUMN KONTO_ID SET DATA TYPE VARCHAR (10)';
        dmSql.Exec(st, 'GASTRO');
      except
      end;
    end;
  except
  end;

  if ORACLE then
  begin
    try
      st := 'ALTER TABLE NIVO4 ADD TIP_AKTIVNOSTI_ID VARCHAR2(15)';
      dmSql.Exec(st, 'GASTRO');
    except
    end;
  end;
  if MSSQL then
  begin
    try
      st := 'ALTER TABLE NIVO4 ADD TIP_AKTIVNOSTI_ID VARCHAR(15)';
      dmSql.Exec(st, 'GASTRO');
    except
    end;
  end;
  if DB2 then
  begin
    try
      st := 'ALTER TABLE NIVO4 ADD TIP_AKTIVNOSTI_ID VARCHAR(15)';
      dmSql.Exec(st, 'GASTRO');
    except
    end;
  end;

  if ORACLE then
  begin
    try
      st := 'ALTER TABLE NIVO4 ADD STRM_SKUPINA VARCHAR2(2)';
      dmSql.Exec(st, 'GASTRO');
    except
    end;
  end;
  if MSSQL then
  begin
    try
      st := 'ALTER TABLE NIVO4 ADD STRM_SKUPINA VARCHAR(2)';
      dmSql.Exec(st, 'GASTRO');
    except
    end;
  end;
  if DB2 then
  begin
    try
      st := 'ALTER TABLE NIVO4 ADD STRM_SKUPINA VARCHAR(2)';
      dmSql.Exec(st, 'GASTRO');
    except
    end;
  end;

  if ORACLE then
  begin
    try
      st := 'ALTER TABLE NIVO4  ADD KONTO_ID_R VARCHAR2(6)';
      dmSql.Exec(st, 'GASTRO');
    except
    end;
  end;
  if MSSQL then
  begin
    try
      st := 'ALTER TABLE NIVO4  ADD KONTO_ID_R VARCHAR(6)';
      dmSql.Exec(st, 'GASTRO');
    except
    end;
  end;
  if DB2 then
  begin
    try
      st := 'ALTER TABLE NIVO4  ADD KONTO_ID_R VARCHAR(6)';
      dmSql.Exec(st, 'GASTRO');
    except
    end;
  end;

  try
    dmSql.query('SELECT BELJAKOVINE FROM NIVO4', 'GASTRO');
    //    exit;
  except
  end;

  if ORACLE then
  begin
    try
      st := 'ALTER TABLE NIVO4 MODIFY AKCIZA NUMBER(14,2)';
      dmSql.Exec(st, 'GASTRO');
    except
    end;
  end;
  //  if (ObratAInivo4>0) AND MsSql then Begin
  if ORACLE then
  begin
    try
      st := 'ALTER TABLE NIVO4 ADD (KONTO_ID VARCHAR2(6), CENA NUMBER(14,2))';
      dmSql.Exec(st, 'GASTRO');
    except
    end;
  end;
  if MSSQL then
  begin
    try
      st := 'ALTER TABLE NIVO4 ADD KONTO_ID VARCHAR(6), CENA FLOAT';
      dmSql.Exec(st, 'GASTRO');
    except
    end;
  end;
  // 16.12.2002 BLED ..---------
  if ORACLE then
  begin
    try
      st := 'ALTER TABLE NIVO4 ADD ZA_INVENTURO VARCHAR2(2)';
      dmSql.Exec(st, 'GASTRO');
    except
    end;
  end;
  if MSSQL then
  begin
    try
      st := 'ALTER TABLE NIVO4 ADD ZA_INVENTURO VARCHAR(2)';
      dmSql.Exec(st, 'GASTRO');
    except
    end;
  end;
  if DB2 then
  begin
    try
      st := 'ALTER TABLE NIVO4 ADD ZA_INVENTURO VARCHAR(2)';
      dmSql.Exec(st, 'GASTRO');
    except
    end;
  end;
  //  -------------
  if ORACLE then
  begin
    try
      st := 'ALTER TABLE NIVO4BAR  ADD POLNJENJE  NUMBER (14,4)';
      dmSql.Exec(st, 'GASTRO');
    except
    end;
  end;
  if MSSQL then
  begin
    try
      st := 'ALTER TABLE NIVO4BAR  ADD POLNJENJE FLOAT';
      dmSql.Exec(st, 'GASTRO');
    except
    end;
  end;
  if DB2 then
  begin
    try
      st := 'ALTER TABLE NIVO4BAR  ADD POLNJENJE DOUBLE';
      dmSql.Exec(st, 'GASTRO');
    except
    end;
  end;
  // -----------
  if ORACLE then
  begin
    try
      st := 'ALTER TABLE NIVO4BAR  ADD CENA  NUMBER (14,4)';
      dmSql.Exec(st, 'GASTRO');
    except
    end;
  end;
  if MSSQL then
  begin
    try
      st := 'ALTER TABLE NIVO4BAR  ADD CENA FLOAT';
      dmSql.Exec(st, 'GASTRO');
    except
    end;
  end;
  if DB2 then
  begin
    try
      st := 'ALTER TABLE NIVO4BAR  ADD CENA DOUBLE';
      dmSql.Exec(st, 'GASTRO');
    except
    end;
  end;
  if ORACLE then
  begin
    try
      st := 'ALTER TABLE NIVO4BAR  ADD ENOTA_MERE_ID NUMBER(7,0)';
      dmSql.Exec(st, 'GASTRO');
    except
    end;
  end;
  if MSSQL then
  begin
    try
      st := 'ALTER TABLE NIVO4BAR  ADD ENOTA_MERE_ID FLOAT';
      dmSql.Exec(st, 'GASTRO');
    except
    end;
  end;
  if DB2 then
  begin
    try
      st := 'ALTER TABLE NIVO4BAR  ADD ENOTA_MERE_ID DOUBLE';
      dmSql.Exec(st, 'GASTRO');
    except
    end;
  end;
  // BEGIN terme olimia nabava
  if ORACLE then
  begin
    try
      st := 'ALTER TABLE NIVO4BAR  ADD PARTNER_ID  NUMBER (12,0)';
      dmSql.Exec(st, 'GASTRO');
    except
    end;
  end;
  if MSSQL then
  begin
    try
      st := 'ALTER TABLE NIVO4BAR  ADD PARTNER_ID FLOAT';
      dmSql.Exec(st, 'GASTRO');
    except
    end;
  end;
  if DB2 then
  begin
    try
      st := 'ALTER TABLE NIVO4BAR  ADD PARTNER_ID DOUBLE';
      dmSql.Exec(st, 'GASTRO');
    except
    end;
  end;
  if ORACLE then
  begin
    try
      st := 'ALTER TABLE NIVO4BAR  ADD MINZAL  NUMBER (14,4)';
      dmSql.Exec(st, 'GASTRO');
    except
    end;
  end;
  if MSSQL then
  begin
    try
      st := 'ALTER TABLE NIVO4BAR  ADD MINZAL FLOAT';
      dmSql.Exec(st, 'GASTRO');
    except
    end;
  end;
  if DB2 then
  begin
    try
      st := 'ALTER TABLE NIVO4BAR  ADD MINZAL DOUBLE';
      dmSql.Exec(st, 'GASTRO');
    except
    end;
  end;
  if ORACLE then
  begin
    try
      st := 'ALTER TABLE NIVO4BAR  ADD MAXZAL  NUMBER (14,4)';
      dmSql.Exec(st, 'GASTRO');
    except
    end;
  end;
  if MSSQL then
  begin
    try
      st := 'ALTER TABLE NIVO4BAR  ADD MAXZAL FLOAT';
      dmSql.Exec(st, 'GASTRO');
    except
    end;
  end;
  if DB2 then
  begin
    try
      st := 'ALTER TABLE NIVO4BAR  ADD MAXZAL DOUBLE';
      dmSql.Exec(st, 'GASTRO');
    except
    end;
  end;
  if ORACLE then
  begin
    try
      st := 'ALTER TABLE NIVO4BAR  ADD TRANSPORTPACK  NUMBER (14,4)';
      dmSql.Exec(st, 'GASTRO');
    except
    end;
  end;
  if MSSQL then
  begin
    try
      st := 'ALTER TABLE NIVO4BAR  ADD TRANSPORTPACK FLOAT';
      dmSql.Exec(st, 'GASTRO');
    except
    end;
  end;
  if DB2 then
  begin
    try
      st := 'ALTER TABLE NIVO4BAR  ADD TRANSPORTPACK DOUBLE';
      dmSql.Exec(st, 'GASTRO');
    except
    end;
  end;
  // END terme olimia nabava

  // 16.08.2002 ---------
  if ORACLE then
  begin
    try
      st :=
        'ALTER TABLE NIVO4 ADD (BELJAKOVINE NUMBER(14,4), OGLJIK_HIDRATI NUMBER(14,4), MASCOBE NUMBER(14,4), VLAKNINE NUMBER(14,4))';
      dmSql.Exec(st, 'GASTRO');
    except
    end;
  end;
  if MSSQL then
  begin
    try
      st :=
        'ALTER TABLE NIVO4 ADD BELJAKOVINE FLOAT, OGLJIK_HIDRATI FLOAT, MASCOBE FLOAT, VLAKNINE FLOAT';
      dmSql.Exec(st, 'GASTRO');
    except
    end;
  end;
  if DB2 then
  begin
    try
      st := 'ALTER TABLE NIVO4 ADD BELJAKOVINE DOUBLE';
      dmSql.Exec(st, 'GASTRO');
    except
    end;
    try
      st := 'ALTER TABLE NIVO4 ADD OGLJIK_HIDRATI DOUBLE';
      dmSql.Exec(st, 'GASTRO');
    except
    end;
    try
      st := 'ALTER TABLE NIVO4 ADD MASCOBE DOUBLE';
      dmSql.Exec(st, 'GASTRO');
    except
    end;
    try
      st := 'ALTER TABLE NIVO4 ADD VLAKNINE DOUBLE';
      dmSql.Exec(st, 'GASTRO');
    except
    end;
  end;

  // 16.08.2002----------

  // IF NOVAVERZIJA THEN BEGIN
  if oracle then
  begin
    try
      st :=
        'CREATE TABLE NIVO4BAR (NIVO4_ID             NUMBER(13)    NOT NULL, ' +
        '  BAR_CODE             VARCHAR2(13) NOT NULL, ' +
        '  NAZIV                VARCHAR2(50), ' +
        '  PLU_CODE             NUMBER(13), ' +
        '  CONSTRAINT IN00_NIVO4BAR ' +
        '  PRIMARY KEY ( NIVO4_ID, BAR_CODE)  USING INDEX  ) ';
      dmSql.Exec(st, 'GASTRO');
      dmSql.Exec('UPDATE NIVO4 SET BAR_CODE=' + '''0000000000000''' +
        ' WHERE BAR_CODE IS NULL', 'GASTRO');
      dmSql.Exec('CREATE INDEX IN01_NIVO4BAR ON NIVO4BAR(BAR_CODE)', 'GASTRO');
      dmSql.Exec('INSERT INTO NIVO4BAR  (NIVO4_ID, BAR_CODE, NAZIV, PLU_CODE) SELECT NIVO4_ID, BAR_CODE, NAZIV, PLU_CODE FROM NIVO4', 'GASTRO');
    except
    end;
  end; // Ëe je oracle

  if ORACLE then
  begin
    try
      st :=
        'ALTER TABLE GRECEPT ADD (BELJAKOVINE NUMBER(14,4), OGLJIK_HIDRATI NUMBER(14,4), MASCOBE NUMBER(14,4), VLAKNINE NUMBER(14,4))';
      dmSql.Exec(st, 'GASTRO');
    except
    end;
  end;
  if MSSQL then
  begin
    try
      st :=
        'ALTER TABLE GRECEPT ADD BELJAKOVINE FLOAT, OGLJIK_HIDRATI FLOAT, MASCOBE FLOAT, VLAKNINE FLOAT';
      dmSql.Exec(st, 'GASTRO');
    except
    end;

  end;
  if DB2 then
  begin
    try
      st := 'ALTER TABLE GRECEPT ADD BELJAKOVINE DOUBLE';
      dmSql.Exec(st, 'GASTRO');
    except
    end;
    try
      st := 'ALTER TABLE GRECEPT ADD OGLJIK_HIDRATI DOUBLE';
      dmSql.Exec(st, 'GASTRO');
    except
    end;
    try
      st := 'ALTER TABLE GRECEPT ADD  MASCOBE DOUBLE';
      dmSql.Exec(st, 'GASTRO');
    except
    end;
    try
      st := 'ALTER TABLE GRECEPT ADD VLAKNINE DOUBLE';
      dmSql.Exec(st, 'GASTRO');
    except
    end;

  end;

  try
    if oracle then
    begin
      dmSql.Exec('ALTER TABLE ARECEPT MODIFY(CENA NUMBER(16,4))', 'GASTRO');
    end;
  except
  end;
  try
    if oracle then
    begin
      dmSql.Exec('ALTER TABLE ARECEPT MODIFY(ZNESEK NUMBER(16,4))', 'GASTRO');
    end;
  except
  end;

  (*
  //'CREATE UNIQUE INDEX IN00_'+UPPERCASE(Ime)+' ON '+Ime+' (AI,OBRAT_ID,NIVO1_ID)'
  //CREATE INDEX IN01_NIVO4BAR ON NIVO4BAR(BAR_CODE)
    TRY
      dmSql.exec('DROP INDEX ARECEPT0','GASTRO');
      dmSql.exec('CREATE UNIQUE INDEX ARECEPT0 ON ARECEPT(RECEPTURA_ID, NIVO4_ID, ZAP_MESTO)','GASTRO');
    Except
      TRY
        dmSql.exec('CREATE UNIQUE INDEX ARECEPT01 ON ARECEPT(RECEPTURA_ID, NIVO4_ID, ZAP_MESTO)','GASTRO');
      EXCEPT
      END;
    END;

    try
  //      st:='CREATE INDEX IND_marjan_cene_1 ON MATE_VR(STROSKOVNO_MESTO_ID,DATUM_PREVZEMA,NIVO4_ID,VRSTA_PROMETA_ID,PREVZEM_IZDAJA)';
      IF ORACLE THEN
        st:='CREATE INDEX IND_marjan_cene_1 ON MATE_VR(STROSKOVNO_MESTO_ID,NIVO4_ID,VRSTA_PROMETA_ID,PREVZEM_IZDAJA,DATUM_PREVZEMA)';
      IF MSSQL THEN
        ST:='CREATE INDEX IND_marjan_cene_1 ON MATE_VR(STROSKOVNO_MESTO_ID,NIVO4_ID,VRSTA_PROMETA_ID,PREVZEM_IZDAJA,DATUM_PREVZEMA)';
      IF DB2 THEN
        ST:='CREATE INDEX IND_marjan_cene_1 ON MATE_VR(STROSKOVNO_MESTO_ID,NIVO4_ID,VRSTA_PROMETA_ID,PREVZEM_IZDAJA,DATUM_PREVZEMA)';
       dmSql.exec(st,'GASTRO');
    except
    end;
   *)
  // 16.08.2002 --------- (*
  try
    if MSSQL then
      dmSql.exec('ALTER TABLE ARECEPT ADD OPOMBA VARCHAR(15)', 'GASTRO');
    if Oracle then
      dmSql.exec('ALTER TABLE ARECEPT ADD OPOMBA VARCHAR2(15) ', 'GASTRO');
    if DB2 then
      dmSql.exec('ALTER TABLE ARECEPT ADD OPOMBA VARCHAR(15) ', 'GASTRO');
  except
  end;
  try
    dmSql.query('SELECT CENA, NIVO2_ID, BELJAKOVINE FROM ARECEPT', 'GASTRO');
    //       EXIT;
  except
  end;
  //  NOVAVERZIJA:=TRUE;
  if ORACLE then
  begin
    try
      st :=
        'ALTER TABLE ARECEPT ADD (NIVO2_ID NUMBER(7,0),ZAP_MESTO NUMBER(7,0),NACIN_PRODAJE NUMBER(7,0))';
      dmSql.Exec(st, 'GASTRO');
    except
    end;
  end;
  if MSSQL then
  begin
    try
      st :=
        'ALTER TABLE ARECEPT ADD NIVO2_ID FLOAT, ZAP_MESTO FLOAT, NACIN_PRODAJE float';
      dmSql.Exec(st, 'GASTRO');
    except
    end;
  end;
  if DB2 then
  begin
    try
      st := 'ALTER TABLE ARECEPT ADD  NIVO2_ID DOUBLE';
      dmSql.Exec(st, 'GASTRO');
    except
    end;
    try
      st := 'ALTER TABLE ARECEPT ADD ZAP_MESTO DOUBLE';
      dmSql.Exec(st, 'GASTRO');
    except
    end;
    try
      st := 'ALTER TABLE ARECEPT ADD NACIN_PRODAJE DOUBLE';
      dmSql.Exec(st, 'GASTRO');
    except
    end;
  end;

  if ORACLE then
  begin
    try
      st :=
        'ALTER TABLE ARECEPT ADD (KALORIJE NUMBER(14,4),HOLESTEROL NUMBER(14,4), BELJAKOVINE NUMBER(14,4), OGLJIK_HIDRATI NUMBER(14,4), MASCOBE NUMBER(14,4), VLAKNINE NUMBER(14,4))';
      dmSql.Exec(st, 'GASTRO');
    except
    end;
  end;
  if MSSQL then
  begin
    try
      st :=
        'ALTER TABLE ARECEPT ADD KALORIJE FLOAT,HOLESTEROL FLOAT, BELJAKOVINE FLOAT, OGLJIK_HIDRATI FLOAT, MASCOBE FLOAT, VLAKNINE FLOAT';
      dmSql.Exec(st, 'GASTRO');
    except
    end;
  end;
  if DB2 then
  begin
    try
      st := 'ALTER TABLE ARECEPT ADD KALORIJE DOUBLE';
      dmSql.Exec(st, 'GASTRO');
    except
    end;
    try
      st := 'ALTER TABLE ARECEPT ADD HOLESTEROL DOUBLE';
      dmSql.Exec(st, 'GASTRO');
    except
    end;
    try
      st := 'ALTER TABLE ARECEPT ADD BELJAKOVINE DOUBLE';
      dmSql.Exec(st, 'GASTRO');
    except
    end;
    try
      st := 'ALTER TABLE ARECEPT ADD OGLJIK_HIDRATI DOUBLE';
      dmSql.Exec(st, 'GASTRO');
    except
    end;
    try
      st := 'ALTER TABLE ARECEPT ADD MASCOBE DOUBLE';
      dmSql.Exec(st, 'GASTRO');
    except
    end;
    try
      st := 'ALTER TABLE ARECEPT ADD VLAKNINE DOUBLE';
      dmSql.Exec(st, 'GASTRO');
    except
    end;
  end;

  try
    if MSSQL then
      dmSql.exec('ALTER TABLE ARECEPT ADD CENA FLOAT,ZNESEK FLOAT', 'GASTRO');
    if Oracle then
      dmSql.exec('ALTER TABLE ARECEPT ADD (CENA NUMBER(14,2),ZNESEK NUMBER(14,2)) ', 'GASTRO');
    try
      if DB2 then
        dmSql.exec('ALTER TABLE ARECEPT ADD CENA DOUBLE', 'GASTRO');
    except
    end;
    try
      if DB2 then
        dmSql.exec('ALTER TABLE ARECEPT ADD ZNESEK DOUBLE', 'GASTRO');
    except
    end;
  except
  end;

  try
    if ORACLE then
      dmSQL.Exec('CREATE TABLE TIP_AKTIVNOSTI(TIP_AKTIVNOSTI_ID varchar2(15)NOT NULL, NAZIV VARCHAR2(80), CONSTRAINT PK_TIPAKTIVNOSTI PRIMARY KEY ( TIP_AKTIVNOSTI_ID))', 'GASTRO');
    if MsSql then
      dmSQL.Exec('CREATE TABLE dbo.TIP_AKTIVNOSTI(TIP_AKTIVNOSTI_ID varchar(15)NOT NULL, NAZIV VARCHAR(80), CONSTRAINT PK_TIPAKTIVNOSTI PRIMARY KEY ( TIP_AKTIVNOSTI_ID))', 'GASTRO');
    if db2 then
      dmSQL.Exec('CREATE TABLE TIP_AKTIVNOSTI(TIP_AKTIVNOSTI_ID varchar(15)NOT NULL, NAZIV VARCHAR(80), CONSTRAINT PK_TIPAKTIVNOSTI PRIMARY KEY ( TIP_AKTIVNOSTI_ID))', 'GASTRO');
  except
  end;

  try
    if oracle then
    begin
      dmSql.Exec('ALTER TABLE CENIKVR MODIFY(CENA1 NUMBER(16,4))', 'GASTRO');
      dmSql.Exec('ALTER TABLE CENIKVR MODIFY(CENA2 NUMBER(16,4))', 'GASTRO');
      dmSql.Exec('ALTER TABLE CENIKVR MODIFY(CENA3 NUMBER(16,4))', 'GASTRO');
      dmSql.Exec('ALTER TABLE CENIKVR MODIFY(CENA4 NUMBER(16,4))', 'GASTRO');
      dmSql.Exec('ALTER TABLE CENIKVR MODIFY(CENA5 NUMBER(16,4))', 'GASTRO');
    end;
  except
  end;

  try
    dmSql.query('SELECT CENA5 FROM CENIKVR', 'GASTRO');

  except
  end;
  try
    if MSSQL then
      dmSql.exec('ALTER TABLE CENIKVR ADD CENA5 FLOAT', 'GASTRO');
    if ORACLE then
      dmSql.exec('ALTER TABLE CENIKVR ADD CENA5 NUMBER(14,2)', 'GASTRO');
    if DB2 then
      dmSql.exec('ALTER TABLE CENIKVR ADD CENA5 DOUBLE', 'GASTRO');
  except
  end;

  try
    if MSSQL then
      dmSql.exec('ALTER TABLE CENIKVR ADD VRSTA_CENE VARCHAR(3)', 'GASTRO');
    if ORACLE then
      dmSql.exec('ALTER TABLE CENIKVR ADD VRSTA_CENE VARCHAR2(3)', 'GASTRO');
    if DB2 then
      dmSql.exec('ALTER TABLE CENIKVR ADD VRSTA_CENE VARCHAR(3)', 'GASTRO');
  except
  end;
  try
    if MSSQL then
      dmSql.exec('ALTER TABLE CENIKVR ADD NIVO1_ID FLOAT', 'GASTRO');
    if ORACLE then
      dmSql.exec('ALTER TABLE CENIKVR ADD NIVO1_ID NUMBER(3,0)', 'GASTRO');
    if DB2 then
      dmSql.exec('ALTER TABLE CENIKVR ADD NIVO1_ID DOUBLE', 'GASTRO');
    dmSql.exec('UPDATE CENIKVR SET CENIKVR.NIVO1_ID = ( SELECT NIVO4.NIVO1_ID FROM NIVO4 WHERE NIVO4.NIVO4_ID=CENIKVR.NIVO4_ID)', 'GASTRO');
  except
  end;
  try
    if MSSQL then
      dmSql.exec('ALTER TABLE CENIKVR ADD NIVO2_ID FLOAT', 'GASTRO');
    if ORACLE then
      dmSql.exec('ALTER TABLE CENIKVR ADD NIVO2_ID NUMBER(7,0)', 'GASTRO');
    if DB2 then
      dmSql.exec('ALTER TABLE CENIKVR ADD NIVO2_ID DOUBLE', 'GASTRO');
    dmSql.exec('UPDATE CENIKVR SET CENIKVR.NIVO2_ID = ( SELECT NIVO4.NIVO2_ID FROM NIVO4 WHERE NIVO4.NIVO4_ID=CENIKVR.NIVO4_ID)', 'GASTRO');
  except
  end;
  if oracle then
  begin
    try
      dmSql.exec('UPDATE CENIKVR A SET A.VALUTA4_ID = ( SELECT B.IZPIS_NAROCILA FROM NIVO4 B WHERE B.NIVO4_ID=A.NIVO4_ID) WHERE VALUTA4_ID IS NULL', 'GASTRO');
      dmSql.exec('COMMIT', 'GASTRO');
    except
    end;
  end;

  try
    if MSSQL then
      dmSql.exec('ALTER TABLE CENIKGL ADD REKLAMA1 VARCHAR(40),REKLAMA2 VARCHAR(40), REKLAMA3 VARCHAR(40) ', 'GASTRO');
    if ORACLE then
      dmSql.exec('ALTER TABLE CENIKGL ADD (REKLAMA1 VARCHAR2(40),REKLAMA2 VARCHAR2(40), REKLAMA3 VARCHAR2(40))', 'GASTRO');
    if DB2 then
      dmSql.exec('ALTER TABLE CENIKGL ADD REKLAMA1 VARCHAR(40),REKLAMA2 VARCHAR(40), REKLAMA3 VARCHAR(40)', 'GASTRO');
  except
  end;

  with tdmsql.Create(Application) do
  begin
    try
      exec('CREATE TABLE PARTNERSIFRASTRMESTO (STR_MESTO_ID  INTEGER,PARTNER_ID    INTEGER,PARTNER_SIF   VARCHAR2(150 BYTE))', 'GASTRO');
    except
    end;

    try
      exec('CREATE UNIQUE INDEX PARTNERSIFRASTRMESTO_PK ON PARTNERSIFRASTRMESTO (STR_MESTO_ID, PARTNER_ID)', 'GASTRO');
    except
    end;

    try
      exec('ALTER TABLE PARTNERSIFRASTRMESTO ADD (CONSTRAINT PARTNERSIFRASTRMESTO_PK PRIMARY KEY (STR_MESTO_ID, PARTNER_ID)', 'GASTRO');
    except
    end;

  end;

  with tdmsql.Create(Application) do
  begin
    if driver = 'ORACLE' then
    begin
      try
        Exec(' CREATE TABLE N4APOLNJENJE '
          + ' ( '
          + '   NIVO4A_ID  INTEGER  NOT NULL, '
          + '   POLNJENJE  NUMBER(14,4) DEFAULT 1  NOT NULL, '
          + '   OPIS       VARCHAR2(150 BYTE)  NOT NULL '
          + ' ) ', 'GASTRO');
      except
      end;

      try
        Exec(' CREATE UNIQUE INDEX N4APOLNJENJE_IN001 ON GAST4.N4APOLNJENJE '
          + '(NIVO4A_ID, POLNJENJE) ', 'GASTRO');
      except
      end;
    end;
    free;
  end;

  with tdmsql.Create(Application) do
  begin
    try
      exec(' CREATE TABLE NAROC_KVALITETA ( ID    NUMBER(22,1),OPIS  VARCHAR2(150 BYTE)) ', 'GASTRO');
    except
    end;

    try
      exec(' CREATE UNIQUE INDEX NAROC_KVALITETA_PK ON GAST4.NAROC_KVALITETA (ID) ', 'GASTRO');
    except
    end;

    try
      exec(' ALTER TABLE NAROC_KVALITETA ADD (CONSTRAINT NAROC_KVALITETA_PK PRIMARY KEY(ID)) ', 'GASTRO');
    except
    end;

    free;
  end;

  with tdmsql.Create(Application) do
  begin
    try
      exec('ALTER TABLE NAROC_POGODBA_STOP ADD (FIRMA_ID INTEGER DEFAULT 0)',
        'GASTRO');
    except
    end;
    try
      exec('CREATE TABLE NAROC_POGODBA_STOP( BARCODE VARCHAR2(30 BYTE) NULL,PARTNER_ID  INTEGER NULL,POGODBA__AI INTEGER NULL)', 'GASTRO');
    except
    end;
    try
      exec(' CREATE UNIQUE INDEX NAROC_POGODBA_STOP_PK ON NAROC_POGODBA_STOP(BARCODE, PARTNER_ID)', 'GASTRO');
    except
    end;
    try
      exec(' ALTER TABLE NAROC_POGODBA_STOP ADD (CONSTRAINT NAROC_POGODBA_STOP_PK PRIMARY KEY (BARCODE, PARTNER_ID))', 'GASTRO');
    except
    end;
    Free;
  end;

  with Tdmsql.Create(Application) do
  begin
    try
      exec(' CREATE TABLE NAROC_POGODBA_FIRME '
        + ' ( '
        + '   POGODBA__AI             NUMBER(12)                NULL, '
        + '   NAROC_POGODBA_FIRME_AI  NUMBER(12)                NULL, '
        + '   FIRMA_ID                NUMBER(12)                NULL, '
        + '   KON_OSEBA               VARCHAR2(50 BYTE)         NULL, '
        + '   EMAIL                   VARCHAR2(50 BYTE)         NULL, '
        + '   TEL                     VARCHAR2(30 BYTE)         NULL, '
        + '   FAX                     VARCHAR2(30 BYTE)         NULL, '
        + '   PODPISNIK_ID            NUMBER(12)                NULL, '
        + '   DAN1                    NUMBER(1)                 NULL, '
        + '   DAN2                    NUMBER(1)                 NULL, '
        + '   DAN3                    NUMBER(1)                 NULL, '
        + '   DAN4                    NUMBER(1)                 NULL, '
        + '   DAN5                    NUMBER(1)                 NULL, '
        + '   DAN6                    NUMBER(1)                 NULL, '
        + '   DAN7                    NUMBER(1)                 NULL, '
        + '   OPOMBA                  VARCHAR2(240 BYTE)        NULL '
        + ' ) ', 'GASTRO');
      exec('CREATE UNIQUE INDEX PK_NAROC_POGODBA_FIRME_01 ON NAROC_POGODBA_FIRME (NAROC_POGODBA_FIRME_AI)', 'GASTRO');
      exec('CREATE INDEX PK_NAROC_POGODBA_FIRME_02 ON NAROC_POGODBA_FIRME (POGODBA__AI, NAROC_POGODBA_FIRME_AI)', 'GASTRO');
      exec('CREATE SEQUENCE NAROC_POGODBA_FIRME_AI START WITH 1 MAXVALUE 999999999999999999999999999 MINVALUE 1 NOCYCLE NOCACHE ORDER', 'GASTRO');
      exec('ALTER TABLE NAROC_POGODBA_FIRME MODIFY(EMAIL VARCHAR2(255 BYTE))',
        'GASTRO');
    except
    end;
    free;
  end;

  try
    if Oracle then
    begin
      dmSql.Exec('ALTER TABLE NIVO4BAR ADD (NIVO4A_ID number(13,0))', 'GASTRO');
    end;
    if MSsql then
    begin
      dmSql.Exec('ALTER TABLE NIVO4BAR ADD  NIVO4A_ID float', 'GASTRO');
    end;
    if db2 then
    begin
      dmSql.Exec('ALTER TABLE NIVO4BAR ADD  NIVO4A_ID DOUBLE', 'GASTRO');
    end;
    dmSql.Exec('update nivo4bar set v_uporabi=1 where v_uporabi is null',
      'GASTRO');
  except
  end;
  try
    if Oracle then
    begin
      dmSql.Exec('ALTER TABLE NIVO4BAR ADD (V_UPORABI number(2,0))', 'GASTRO');
    end;
    if MSsql then
    begin
      dmSql.Exec('ALTER TABLE NIVO4BAR ADD  V_UPORABI float', 'GASTRO');
    end;
    if db2 then
    begin
      dmSql.Exec('ALTER TABLE NIVO4BAR ADD  V_UPORABI DOUBLE', 'GASTRO');
    end;
    dmSql.Exec('update nivo4bar set v_uporabi=1 where v_uporabi is null',
      'GASTRO');
  except
  end;
  try
    if MSSQL then
      dmSql.exec('ALTER TABLE dbo.NIVO4BAR ADD DATUM datetime', 'GASTRO');
    if Oracle then
      dmSql.exec('ALTER TABLE NIVO4BAR ADD DATUM DATE', 'GASTRO');
    if DB2 then
      dmSql.exec('ALTER TABLE NIVO4BAR ADD DATUM TIMESTAMP ', 'GASTRO');
    dmSql.exec('UPDATE NIVO4BAR SET DATUM=' + FormatSQLDateTime(Date), 'GASTRO')
  except
  end;

  try
    with tdmsql.create(Application) do
    begin
      exec('ALTER TABLE KRONOLOGIJA ADD (PROJEKT_ID  NUMBER)', 'GASTRO');
      free;
    end;

  except
  end;

  with tdmsql.Create(Application) do
  begin
    try
      exec('ALTER TABLE NAROCZCRTEMPLATEVR MODIFY(POLNJENJE NUMBER )',
        'GASTRO');

      exec('ALTER TABLE NAROCZCRTEMPLATEGL ADD (TIP INTEGER DEFAULT 1)',
        'GASTRO');
    except
    end;
    free;
  end;

  try
    dmSQL.Exec('SELECT VALUTA_ID FROM MATE_GL WHERE DOKUMENT_AI=0', 'GASTRO')
  except
    try
      if Oracle then
        dmSQL.Exec('ALTER TABLE MATE_GL ADD(VALUTA_ID NUMBER)', 'GASTRO')
      else if MsSQL then
        dmSQL.Exec('ALTER TABLE MATE_GL ADD VALUTA_ID FLOAT', 'GASTRO')
      else if DB2 then
        dmSQL.Exec('ALTER TABLE MATE_GL ADD VALUTA_ID DECIMAL ', 'GASTRO');
    except
    end;
  end;

  try
    dmSQL.Exec('SELECT VALUTA_ID FROM MATE_VR WHERE DOKUMENT_AI=0', 'GASTRO')
  except
    try
      if Oracle then
        dmSQL.Exec('ALTER TABLE MATE_VR ADD(VALUTA_ID NUMBER)', 'GASTRO')
      else if MsSQL then
        dmSQL.Exec('ALTER TABLE MATE_VR ADD VALUTA_ID FLOAT', 'GASTRO')
      else if DB2 then
        dmSQL.Exec('ALTER TABLE MATE_VR ADD VALUTA_ID DECIMAL ', 'GASTRO');
    except
    end;
  end;

  try
    dmSQL.Exec('SELECT TECAJ FROM MATE_VR WHERE DOKUMENT_AI=0', 'GASTRO')
  except
    try
      if Oracle then
        dmSQL.Exec('ALTER TABLE MATE_VR ADD(TECAJ NUMBER)', 'GASTRO')
      else if MsSQL then
        dmSQL.Exec('ALTER TABLE MATE_VR ADD TECAJ FLOAT', 'GASTRO')
      else if DB2 then
        dmSQL.Exec('ALTER TABLE MATE_VR ADD TECAJ DECIMAL ', 'GASTRO');
    except
    end;
  end;

  try
    dmSQL.Exec('SELECT CENA_VALUTA FROM MATE_VR WHERE DOKUMENT_AI=0', 'GASTRO')
  except
    try
      if Oracle then
        dmSQL.Exec('ALTER TABLE MATE_VR ADD(CENA_VALUTA NUMBER)', 'GASTRO')
      else if MsSQL then
        dmSQL.Exec('ALTER TABLE MATE_VR ADD CENA_VALUTA FLOAT', 'GASTRO')
      else if DB2 then
        dmSQL.Exec('ALTER TABLE MATE_VR ADD CENA_VALUTA DECIMAL ', 'GASTRO');
    except
    end;
  end;

  try
    dmSQL.Query('SELECT * FROM S_DELOVNI_NALOG WHERE PROMET_CENA = 0',
      'GASTRO');
  except
    if MsSQL then
      dmSQL.Exec('CREATE TABLE S_DELOVNI_NALOG ( ' +
        'DELOVNI_NALOG    VARCHAR (15) NOT NULL, ' +
        'NAZIV          VARCHAR (50), ' +
        'OE  VARCHAR (5), ' +
        'DATUM_ZACETEK    DATETIME, ' + //                          ???
        'DATUM_KONEC  DATETIME, ' + //                               ???
        'NAROCILO  VARCHAR (25), ' +
        'DATUM_NAROCILA  DATETIME, ' +
        'OPIS  VARCHAR (250), ' +
        'KLIENT  VARCHAR (19), ' +
        'SITUACIJA_POGODBA  VARCHAR (25), ' +
        'TIP_DEL_NAL  VARCHAR (2), ' +
        'STATUS_AKT  VARCHAR (1), ' + //   A ñ aktivni delovni nalog
        'XUSER         VARCHAR (6), ' +
        'XDATETIME  DATETIME, ' +
        'VRSTA_DN  VARCHAR (2), ' +
        'STATUS_DN  VARCHAR (2), ' +
        'XDATETIME_STATUS  DATETIME, ' +
        'XUSER_VNOS  VARCHAR (6), ' +
        'XDATETIME_VNOS  DATETIME, ' +
        'INT_NAROCILO  VARCHAR (15), ' +
        'PLANIRANE_URE     DECIMAL (15,4), ' +
        'PROMET  VARCHAR (4), ' +
        'VOZILO_STROJ  VARCHAR (6), ' +
        'DELOVNI_NALOG_IZV  VARCHAR (15), ' +
        'POTNIK  VARCHAR (4), ' +
        'VRSTA_DOKUMENTA  VARCHAR (2), ' +
        'DATUM_KONEC_PRED  DATETIME, ' +
        'OBJEKT_FAKT  VARCHAR (10), ' +
        'ODGOVORNA_OSEBA  VARCHAR (30), ' +
        'IZDAJATELJ_NALOGA  VARCHAR (30), ' +
        'TIP_NAROCILA  VARCHAR (2), ' +
        'TIP_VZDRZEVANJA  VARCHAR (2), ' +
        'KODA_OBJEKTA  VARCHAR (30), ' +
        'STATUS  VARCHAR (2), ' +
        'URE_NADURE  SMALLINT, ' +
        'PROMET_CENA  DECIMAL (15,4) ' +
        ')', 'GASTRO');
    if Db2 then
      dmSQL.Exec('CREATE TABLE S_DELOVNI_NALOG ( ' +
        'DELOVNI_NALOG    VARCHAR (15) NOT NULL, ' +
        'NAZIV          VARCHAR (50), ' +
        'OE  VARCHAR (5), ' +
        'DATUM_ZACETEK    DATE, ' + //                          ???
        'DATUM_KONEC  DATE, ' + //                               ???
        'NAROCILO  VARCHAR (25), ' +
        'DATUM_NAROCILA  DATE, ' +
        'OPIS  VARCHAR (250), ' +
        'KLIENT  VARCHAR (19), ' +
        'SITUACIJA_POGODBA  VARCHAR (25), ' +
        'TIP_DEL_NAL  VARCHAR (2), ' +
        'STATUS_AKT  VARCHAR (1), ' + //   A ñ aktivni delovni nalog
        'XUSER         VARCHAR (6), ' +
        'XDATETIME  DATE, ' +
        'VRSTA_DN  VARCHAR (2), ' +
        'STATUS_DN  VARCHAR (2), ' +
        'XDATETIME_STATUS  DATE, ' +
        'XUSER_VNOS  VARCHAR (6), ' +
        'XDATETIME_VNOS  DATE, ' +
        'INT_NAROCILO  VARCHAR (15), ' +
        'PLANIRANE_URE     DECIMAL (15,4), ' +
        'PROMET  VARCHAR (4), ' +
        'VOZILO_STROJ  VARCHAR (6), ' +
        'DELOVNI_NALOG_IZV  VARCHAR (15), ' +
        'POTNIK  VARCHAR (4), ' +
        'VRSTA_DOKUMENTA  VARCHAR (2), ' +
        'DATUM_KONEC_PRED  DATE, ' +
        'OBJEKT_FAKT  VARCHAR (10), ' +
        'ODGOVORNA_OSEBA  VARCHAR (30), ' +
        'IZDAJATELJ_NALOGA  VARCHAR (30), ' +
        'TIP_NAROCILA  VARCHAR (2), ' +
        'TIP_VZDRZEVANJA  VARCHAR (2), ' +
        'KODA_OBJEKTA  VARCHAR (30), ' +
        'STATUS  VARCHAR (2), ' +
        'URE_NADURE  SMALLINT, ' +
        'PROMET_CENA  DECIMAL (15,4) ' +
        ')', 'GASTRO');
    if Oracle then
      dmSQL.Exec('CREATE TABLE S_DELOVNI_NALOG ( ' +
        'DELOVNI_NALOG    VARCHAR2 (15) NOT NULL, ' +
        'NAZIV          VARCHAR2 (50), ' +
        'OE  VARCHAR2 (5), ' +
        'DATUM_ZACETEK    DATE, ' + //                          ???
        'DATUM_KONEC  DATE, ' + //                               ???
        'NAROCILO  VARCHAR2 (25), ' +
        'DATUM_NAROCILA  DATE, ' +
        'OPIS  VARCHAR2 (250), ' +
        'KLIENT  VARCHAR2 (19), ' +
        'SITUACIJA_POGODBA  VARCHAR2 (25), ' +
        'TIP_DEL_NAL  VARCHAR2 (2), ' +
        'STATUS_AKT  VARCHAR2 (1), ' + //   A ñ aktivni delovni nalog
        'XUSER         VARCHAR2 (6), ' +
        'XDATETIME  DATE, ' +
        'VRSTA_DN  VARCHAR2 (2), ' +
        'STATUS_DN  VARCHAR2 (2), ' +
        'XDATETIME_STATUS  DATE, ' +
        'XUSER_VNOS  VARCHAR2 (6), ' +
        'XDATETIME_VNOS  DATE, ' +
        'INT_NAROCILO  VARCHAR2 (15), ' +
        'PLANIRANE_URE     NUMBER (15,4), ' +
        'PROMET  VARCHAR2 (4), ' +
        'VOZILO_STROJ  VARCHAR2 (6), ' +
        'DELOVNI_NALOG_IZV  VARCHAR2 (15), ' +
        'POTNIK  VARCHAR2 (4), ' +
        'VRSTA_DOKUMENTA  VARCHAR2 (2), ' +
        'DATUM_KONEC_PRED  DATE, ' +
        'OBJEKT_FAKT  VARCHAR2 (10), ' +
        'ODGOVORNA_OSEBA  VARCHAR2 (30), ' +
        'IZDAJATELJ_NALOGA  VARCHAR2 (30), ' +
        'TIP_NAROCILA  VARCHAR2 (2), ' +
        'TIP_VZDRZEVANJA  VARCHAR2 (2), ' +
        'KODA_OBJEKTA  VARCHAR2 (30), ' +
        'STATUS  VARCHAR2 (2), ' +
        'URE_NADURE  SMALLINT, ' +
        'PROMET_CENA  NUMBER (15,4) ' +
        ')', 'GASTRO');

  end;

  try
    if Oracle then
      dmSQL.Exec('ALTER TABLE MATE_VR ADD(DELOVNI_NALOG VARCHAR2(15))', 'GASTRO')
    else if MsSQL then
      dmSQL.Exec('ALTER TABLE MATE_VR ADD DELOVNI_NALOG VARCHAR(15)', 'GASTRO')
    else if DB2 then
      dmSQL.Exec('ALTER TABLE MATE_VR ADD DELOVNI_NALOG VARCHAR(15) ',
        'GASTRO');
  except
  end;

  try
    if Oracle then
      dmSQL.Exec('ALTER TABLE JEDILNI_GL ADD(DELOVNI_NALOG VARCHAR2(15))',
        'GASTRO')
    else if MsSQL then
      dmSQL.Exec('ALTER TABLE JEDILNI_GL ADD DELOVNI_NALOG VARCHAR(15)',
        'GASTRO')
    else if DB2 then
      dmSQL.Exec('ALTER TABLE JEDILNI_GL ADD DELOVNI_NALOG VARCHAR(15) ',
        'GASTRO');
  except
  end;

  try
    if Oracle then
      dmSQL.Exec('ALTER TABLE GRECEPT ADD(DELOVNI_NALOG VARCHAR2(15))', 'GASTRO')
    else if MsSQL then
      dmSQL.Exec('ALTER TABLE GRECEPT ADD DELOVNI_NALOG VARCHAR(15)', 'GASTRO')
    else if DB2 then
      dmSQL.Exec('ALTER TABLE GRECEPT ADD DELOVNI_NALOG VARCHAR(15) ',
        'GASTRO');
  except
  end;

  try
    if Oracle then
      dmSQL.Exec('ALTER TABLE MATE_GL ADD(DELOVNI_NALOG VARCHAR2(15))', 'GASTRO')
    else if MsSQL then
      dmSQL.Exec('ALTER TABLE MATE_GL ADD DELOVNI_NALOG VARCHAR(15)', 'GASTRO')
    else if DB2 then
      dmSQL.Exec('ALTER TABLE MATE_GL ADD DELOVNI_NALOG VARCHAR(15) ',
        'GASTRO');
  except
  end;

  try
    dmSQL.Exec('ALTER TABLE MATE_VR MODIFY( ' +
      'KOLICINA              NUMBER (16,5), ' +
      'VHODNA_CENA           NUMBER (16,4), ' +
      'IZHODNA_CENA          NUMBER (16,4), ' +
      'PRODAJNA_CENA         NUMBER (16,4), ' +
      'DAVEK_ZNESEK          NUMBER (16,4), ' +
      'RABAT_ZNESEK          NUMBER (16,4), ' +
      'ODVISNI_ZNESEK        NUMBER (16,4), ' +
      'ODBITNI_ZNESEK        NUMBER (16,4))', 'GASTRO');
  except
  end;

  try
    dmSQL.Exec('ALTER TABLE MATE_VR MODIFY(ODBITNI_FAKTOR NUMBER(16,4))',
      'GASTRO');
    //  dmSQL.Exec('COMMIT','GASTRO');
  except
  end;

  try
    dmSQL.Exec('ALTER TABLE MATE_VR ADD(KONTO_ID VARCHAR2(6))', 'GASTRO');
  except
  end;

  try
    if Oracle then
      dmSQL.Exec('ALTER TABLE MATE_VR ADD(KOLICINA_NIVO5     NUMBER(16,5), ' +
        'CENA_NIVO5         NUMBER(16,4), ' +
        'SIFRA_NIVO5        VARCHAR2(13))', 'GASTRO')
    else if MsSQL then
      dmSQL.Exec('ALTER TABLE MATE_VR ADD KOLICINA_NIVO5     FLOAT, ' +
        'CENA_NIVO5         FLOAT, ' +
        'SIFRA_NIVO5        VARCHAR(13)', 'GASTRO')
    else if DB2 then
    begin
      dmSQL.Exec('ALTER TABLE MATE_VR ADD KOLICINA_NIVO5     DECIMAL(16,5) ',
        'GASTRO');
      dmSQL.Exec('ALTER TABLE MATE_VR ADD CENA_NIVO5         DECIMAL(16,4) ',
        'GASTRO');
      dmSQL.Exec('ALTER TABLE MATE_VR ADD SIFRA_NIVO5        CHAR(13) ',
        'GASTRO');
    end;

  except
  end;

end;

function Datotekavuporabi(FileName: string): Boolean;
var
  hFileRes: HFILE;
begin
  Result := False;
  if not FileExists(FileName) then
    exit;
  hFileRes := CreateFile(PChar(FileName),
    GENERIC_READ or GENERIC_WRITE,
    0,
    nil,
    OPEN_EXISTING,
    FILE_ATTRIBUTE_NORMAL,
    0);
  Result := (hFileRes = INVALID_HANDLE_VALUE);
  if not Result then
    CloseHandle(hFileRes);
end;

function dobavavnedeljo(vrsta_id: Integer): Boolean;
begin
  Result := False;
  with TdmSQL.Create(Application) do
  begin
    Query('select DOBAVAVNEDELJO from vrsta_narocila where vrsta_narocila=' +
      IntToStr(vrsta_id), 'GASTRO');
    if SQL.FieldByName('DOBAVAVNEDELJO').AsInteger = 1 then
      Result := True
    else
      Result := False;
    SQL.Close;
    Free;
  end;

end;

function Jestevilo(const S: string): Boolean;
var
  P: PChar;
begin
  P := PChar(S);
  Result := False;
  while P^ <> #0 do
  begin
    if not (P^ in ['0'..'9']) then
      Exit;
    Inc(P);
  end;
  Result := True;
end;

function sPCHAR(a: string): PansiChar;

begin
  result := PAnsiChar(a);

end;



function inputdlg1(const Caption: string; const Prompt: string; var Value:
  string): boolean;
var
  mgd: string;
begin

  mgd := InputBox(Caption, Prompt, '');

  if length(mgd) > 0 then
  begin
    Result := True;
    value := mgd;
  end
  else
    result := False;

end;

//procedure sporocilo(sporocilo: string; tip: Integer);
//var
//  mgd: TAssistant;
//begin
//  prikazujemsporocilo := True;
//  if tip = 1 then
//  begin
//
//    mgd := Tassistant.Create(Application);
//    mgd.Balloon.Font.Name := 'Tahoma';
//    mgd.FastShowHide := True;
//
//    if not mgd.MovingToSync then
//    begin
//      mgd.MsgDlg.Title := 'NAPAKA';
//      mgd.MessageDlg(sporocilo, mtError, [mbOK], 0);
//    end;
//  end;
//  if tip = 2 then
//  begin
//    mgd := Tassistant.Create(Application);
//    if not mgd.MovingToSync then
//    begin
//      mgd.MsgDlg.Title := 'OPOZORILO';
//      mgd.MessageDlg(sporocilo, mtWarning, [mbOK], 0);
//    end;
//
//  end;
//  if tip = 3 then
//  begin
//    mgd := Tassistant.Create(Application);
//    if not mgd.MovingToSync then
//    begin
//      mgd.MsgDlg.Title := 'INFO';
//      mgd.MessageDlg(sporocilo, mtInformation, [mbOK], 0);
//    end;
//
//  end;
//  prikazujemsporocilo := False;
//  mgd.Free;
//end;

//function msgvprasanje(sporocilo: string): boolean;
//var
//  mgd: TAssistant;
//begin
//  mgd := Tassistant.Create(Application);
//  mgd.Balloon.Font.Name := 'Tahoma';
//  mgd.FastShowHide := True;
//  mgd.MsgDlg.Title := 'POTRDILO/VPRAäANJE';
//  if mgd.MessageDlg(sporocilo, mtConfirmation, [mbYes, mbNo], 0) = mrYes then
//    result := True
//  else
//    result := False;
//
//  mgd.Free;
//  //if MessageBox(Application.Handle,PChar(sporocilo),'POTRDILO/VPRAäANJE',MB_ICONQUESTION or MB_OKCANCEL)=ID_OK then
//
//end;

procedure IniitMaterialno(INI: string);
begin
  with TIniFile.Create(INI) do
  begin

    //--------------------------SKLADISCE------------------------------------

   // if not ValueExists('PARAMETRI', 'VRSTA PROMETA') then
   //   writeinteger('PARAMETRI', 'VRSTA PROMETA', 1);

    VrstaPrometa := ReadInteger('PARAMETRI', 'VRSTA PROMETA', VrstaPrometa);

    //  if not ValueExists('PARAMETRI', 'PRI KNJIéENJU BLOKIRAM VRSTE PROMETA') then
     //   WriteString('PARAMETRI', 'PRI KNJIéENJU BLOKIRAM VRSTE PROMETA', '');

    VP_Ki_jih_Skrijem_Pri_Knjizenju := ReadString('PARAMETRI',
      'PRI KNJIéENJU BLOKIRAM VRSTE PROMETA', '');

    //  if not ValueExists('PARAMETRI', 'ODBITNIFAKTOR') then
    //    WriteString('PARAMETRI', 'ODBITNIFAKTOR', '0');

    OdbitniFaktor := StrToFloat(ReadString('PARAMETRI', 'ODBITNIFAKTOR',
      '0'));

    // if not ValueExists('PARAMETRI', 'VRSTA SKLADISCA') then
    //   writeString('PARAMETRI', 'VRSTA SKLADISCA', VrstaSkladisca);

    VrstaSkladisca := ReadString('PARAMETRI', 'VRSTA SKLADISCA',
      VrstaSkladisca);

    // if not ValueExists('PARAMETRI', 'VNOS STROSKOVNEGA MESTA') then
    //   writeString('PARAMETRI', 'VNOS STROSKOVNEGA MESTA', VnosStroskovnega);

    VnosStroskovnega := ReadString('PARAMETRI', 'VNOS STROSKOVNEGA MESTA',
      VnosStroskovnega);

    Dovoljeno_Direktno_Knjizenje_PM := ReadBool('PARAMETRI',
      'DOVOLJENO DIREKTNO KNJIZENJE POTROäNEGA MATERIALA', False);

    Ne_Sinhroniziraj_Trgovskega := ReadBool('PARAMETRI',
      'NE SINHRONIZIRAJ TRGOVSKEGA', False);

    //    if not ValueExists('PARAMETRI', 'MEJNA URA ZA OBRA»UN NA BLAGAJNAH') then
    //      writeinteger('PARAMETRI', 'MEJNA URA ZA OBRA»UN NA BLAGAJNAH',
    //        Mejna_Ura);

    Mejna_Ura := ReadInteger('PARAMETRI',
      'MEJNA URA ZA OBRA»UN NA BLAGAJNAH', Mejna_Ura);

    // if not ValueExists('PARAMETRI', 'PREPROSTO DELOVANJE') then
    //   writebool('PARAMETRI', 'PREPROSTO DELOVANJE', Preprost_Nacin_Delovanja);

    Preprost_Nacin_Delovanja := ReadBool('PARAMETRI', 'PREPROSTO DELOVANJE',
      False);

    //  if not ValueExists('PARAMETRI', 'BREZ PRIJAVE UPORABNIKA') then
    //    writebool('PARAMETRI', 'BREZ PRIJAVE UPORABNIKA', False);
    Brez_Prijave := ReadBool('PARAMETRI', 'BREZ PRIJAVE UPORABNIKA', False);

    // if not ValueExists('PARAMETRI',
   //    'NIVO1 KI JIH NE OBDELAM PRI INVENTURI IN PORABI') then
    //   writeString('PARAMETRI',
   //      'NIVO1 KI JIH NE OBDELAM PRI INVENTURI IN PORABI', '');
    Nivo1_Ne_Obdelovat := ReadString('PARAMETRI',
      'NIVO1 KI JIH NE OBDELAM PRI INVENTURI IN PORABI', '');

    // if not ValueExists('PARAMETRI',
    //   'NIVO1 KI JIH NE OBDELAM PRI TRENUTNIH ZALOGAH') then
    //   writeString('PARAMETRI',
    //     'NIVO1 KI JIH NE OBDELAM PRI TRENUTNIH ZALOGAH', Nivo1_Ne_Obdelovat);
    Nivo1_Ne_Obdelovat_TZ := ReadString('PARAMETRI',
      'NIVO1 KI JIH NE OBDELAM PRI TRENUTNIH ZALOGAH', Nivo1_Ne_Obdelovat);

    // if not ValueExists('TRGOVINSKO SKLADIä»E', 'äTEVILKA CENIKA') then
    //   writeinteger('TRGOVINSKO SKLADIä»E', 'äTEVILKA CENIKA',
    //     Stevilka_Cenika);

    Stevilka_Cenika := ReadInteger('TRGOVINSKO SKLADIä»E',
      'äTEVILKA CENIKA', Stevilka_Cenika);

    // if not ValueExists('TRGOVINSKO SKLADIä»E', 'TRGOVINSKA APLIKACIJA') then
    //   writebool('TRGOVINSKO SKLADIä»E', 'TRGOVINSKA APLIKACIJA', False);
    Trgovinska_aplikacija := ReadBool('TRGOVINSKO SKLADIä»E',
      'TRGOVINSKA APLIKACIJA', False);

    // if not ValueExists('PARAMETRI',
    //   'DOVOLIM OBRA»UN PORABE KLJUB ZAKLENJENEMU DELU OBDOBJA') then
    //   writebool('PARAMETRI',
    //     'DOVOLIM OBRA»UN PORABE KLJUB ZAKLENJENEMU DELU OBDOBJA', False);
    Zaklepanje_Unior := ReadBool('PARAMETRI',
      'DOVOLIM OBRA»UN PORABE KLJUB ZAKLENJENEMU DELU OBDOBJA', False);

    // if not ValueExists('PARAMETRI',
    //   'V PREVZEMIH IN IZDAJAH PRIKAéEM KNJIGOVODSKO äIFRO') then
    //   writebool('PARAMETRI',
    //     'V PREVZEMIH IN IZDAJAH PRIKAéEM KNJIGOVODSKO äIFRO', False);
    Prikazi_Knjig_Sifra := ReadBool('PARAMETRI',
      'V PREVZEMIH IN IZDAJAH PRIKAéEM KNJIGOVODSKO äIFRO', False);

    // if not ValueExists('PARAMETRI',
    //   'V PREVZEMIH IN IZDAJAH PRIKAéEM PLU äIFRO') then
   //    writebool('PARAMETRI', 'V PREVZEMIH IN IZDAJAH PRIKAéEM PLU äIFRO',
    //     False);
    Prikazi_PLU_Sifra := ReadBool('PARAMETRI',
      'V PREVZEMIH IN IZDAJAH PRIKAéEM PLU äIFRO', False);

    //  if not ValueExists('PARAMETRI',
    //    'V PREVZEMIH IN IZDAJAH PRIKAéEM VEZNO äIFRO') then
    //    writebool('PARAMETRI', 'V PREVZEMIH IN IZDAJAH PRIKAéEM VEZNO äIFRO',
     //     False);
    Prikazi_Vezno_Sifro := ReadBool('PARAMETRI',
      'V PREVZEMIH IN IZDAJAH PRIKAéEM VEZNO äIFRO', False);

    //  if not ValueExists('PARAMETRI', '') then
    //    writebool('PARAMETRI', 'POVEZAVA Z NARO»ILI', False);
    Prikazi_Povezavo_Z_Narocili := ReadBool('PARAMETRI',
      'POVEZAVA Z NARO»ILI', False);

    // if not ValueExists('PARAMETRI', 'V NIVO4 LOOKUP POKAZI MIN ZALOGO IN CENO')
    //   then
    //   writebool('PARAMETRI', 'V NIVO4 LOOKUP POKAZI MIN ZALOGO IN CENO',
    //     False);
    V_Nivo4_LookUp_Pokazi_Min_ZAlogo := ReadBool('PARAMETRI',
      'V NIVO4 LOOKUP POKAZI MIN ZALOGO IN CENO', False);

    // if not ValueExists('PARAMETRI', 'UPORABIM PRIORITETE') then
    //   writebool('PARAMETRI', 'UPORABIM PRIORITETE', False);
    Uporabim_Prioritete := ReadBool('PRIORITETE', 'UPORABIM PRIORITETE',
      False);

    // if not ValueExists('PRIORITETE', 'äTEVILKA PROJEKTA') then
   //    writeinteger('PRIORITETE', 'äTEVILKA PROJEKTA', Prioritete_Projekt_ID);
    Prioritete_Projekt_ID := ReadInteger('PRIORITETE', 'äTEVILKA PROJEKTA',
      Prioritete_Projekt_ID);

    // if not ValueExists('PARAMETRI', 'CENE PONUJAM IZ NIVO4') then
    //   writebool('PARAMETRI', 'CENE PONUJAM IZ NIVO4', Cene_Ponudim_Iz_Nivo4);
    Cene_Ponudim_Iz_Nivo4 := ReadBool('PARAMETRI', 'CENE PONUJAM IZ NIVO4',
      Cene_Ponudim_Iz_Nivo4);

    // if not ValueExists('PARAMETRI', 'EPSILON ZA MINIMALNE ZALOGE') then
    //   writeString('PARAMETRI', 'EPSILON ZA MINIMALNE ZALOGE',
    //     FloatToStr(Faktor_Minimalne_Zaloge));
    try
      Faktor_Minimalne_Zaloge := StrToFloat(ReadString('PARAMETRI',
        'EPSILON ZA MINIMALNE ZALOGE', FloatToStr(Faktor_Minimalne_Zaloge)));
    except
      Faktor_Minimalne_Zaloge := 0;
    end;

    //  if not ValueExists('PARAMETRI',
     //   'OPOZORIM, KO ZALOGE PRIDEJO POD MINIMALNE ZALOGE') then
     //   writebool('PARAMETRI',
     //     'OPOZORIM, KO ZALOGE PRIDEJO POD MINIMALNE ZALOGE',
     //     Opozarjam_Na_zaloge);
    Opozarjam_Na_zaloge := ReadBool('PARAMETRI',
      'OPOZORIM, KO ZALOGE PRIDEJO POD MINIMALNE ZALOGE',
      Opozarjam_Na_zaloge);

    // if not ValueExists('PARAMETRI', 'VNOS CILJNEGA STRM V PREVZEMIH') then
    //   writebool('PARAMETRI', 'VNOS CILJNEGA STRM V PREVZEMIH',
    //     Vnos_Ciljnega_Strm);
    Vnos_Ciljnega_Strm := ReadBool('PARAMETRI',
      'VNOS CILJNEGA STRM V PREVZEMIH', Vnos_Ciljnega_Strm);

    // if not ValueExists('PARAMETRI', 'VP ZA KATERE LAHKO DELAMO PRENOS') then
   //    writeString('PARAMETRI', 'VP ZA KATERE LAHKO DELAMO PRENOS',
    //     Dovoljeni_VP_Prenos);
    Dovoljeni_VP_Prenos := ReadString('PARAMETRI',
      'VP ZA KATERE LAHKO DELAMO PRENOS', Dovoljeni_VP_Prenos);

    // if not ValueExists('PARAMETRI', 'ZAKLENEM CENE NA IZDAJAH') then
   //    writebool('PARAMETRI', 'ZAKLENEM CENE NA IZDAJAH',
    //     Zakleni_Cene_Pri_Izdaji);
    Zakleni_Cene_Pri_Izdaji := ReadBool('PARAMETRI',
      'ZAKLENEM CENE NA IZDAJAH', Zakleni_Cene_Pri_Izdaji);

    // if not ValueExists('PARAMETRI', 'ZAKLENEM DOKUMENTE PO IZPISU') then
    //   writebool('PARAMETRI', 'ZAKLENEM DOKUMENTE PO IZPISU',
    //     Zaklepaj_Dokumente_Po_Izpisu);
    Zaklepaj_Dokumente_Po_Izpisu := ReadBool('PARAMETRI',
      'ZAKLENEM DOKUMENTE PO IZPISU', Zaklepaj_Dokumente_Po_Izpisu);

    // if not ValueExists('PARAMETRI', '') then
    //   writebool('PARAMETRI', 'PONUDIM ZADNJO NABAVNO CENO',
    //     Sugeriraj_Zadnjo_Nabavno_Ceno);
    Sugeriraj_Zadnjo_Nabavno_Ceno := ReadBool('PARAMETRI',
      'PONUDIM ZADNJO NABAVNO CENO', Sugeriraj_Zadnjo_Nabavno_Ceno);

    //  if not ValueExists('PARAMETRI', 'MINIMALNE ZALOGE IZ TRENUTNIH ZALOG') then
    //    writebool('PARAMETRI', 'MINIMALNE ZALOGE IZ TRENUTNIH ZALOG',
     //     MInimalne_Zaloge_Iz_Trenutnih);
    MInimalne_Zaloge_Iz_Trenutnih := ReadBool('PARAMETRI',
      'MINIMALNE ZALOGE IZ TRENUTNIH ZALOG', MInimalne_Zaloge_Iz_Trenutnih);

    // if not ValueExists('PARAMETRI', 'BARVAM AKTIVNO POLJE') then
    //   writebool('PARAMETRI', 'BARVAM AKTIVNO POLJE', Barvam_Aktivno_Polje);
    Barvam_Aktivno_Polje := ReadBool('PARAMETRI', 'BARVAM AKTIVNO POLJE',
      Barvam_Aktivno_Polje);

    //    if not ValueExists('PARAMETRI', 'POGOJ ZA STROäKOVNA MESTA') then
    //      writeString('PARAMETRI', 'POGOJ ZA STROäKOVNA MESTA', Filter_Za_Strm);
    Filter_Za_Strm := ReadString('PARAMETRI', 'POGOJ ZA STROäKOVNA MESTA',
      Filter_Za_Strm);

    //    if not ValueExists('PARAMETRI', 'FORMULA ZA IZRACUN NABAVNE CENE') then
    //      writeString('PARAMETRI', 'FORMULA ZA IZRACUN NABAVNE CENE',
    //        Formula_Za_Izracun_N_Cene);
    Formula_Za_Izracun_N_Cene := ReadString('PARAMETRI',
      'FORMULA ZA IZRACUN NABAVNE CENE', Formula_Za_Izracun_N_Cene);

    //    if not ValueExists('PARAMETRI', 'EXPORT ZALOGE ZA VSA STRM ZA KRKO') then
    //      writebool('PARAMETRI', 'EXPORT ZALOGE ZA VSA STRM ZA KRKO',
    //        Export_Zaloga_Txt_Krka);
    Export_Zaloga_Txt_Krka := ReadBool('PARAMETRI',
      'EXPORT ZALOGE ZA VSA STRM ZA KRKO', Export_Zaloga_Txt_Krka);

    //    if not ValueExists('PARAMETRI', 'ZAKLEPAMO PO OBRATIH') then
    //      writebool('PARAMETRI', 'ZAKLEPAMO PO OBRATIH', Zaklepamo_Po_Obratih);
    Zaklepamo_Po_Obratih := ReadBool('PARAMETRI', 'ZAKLEPAMO PO OBRATIH',
      Zaklepamo_Po_Obratih);

    //    if not ValueExists('PARAMETRI',
    //      'POBARVAM OPISNO VRSTICO V PREVZEMIH IN IZDAJAH') then
    //      writebool('PARAMETRI', 'POBARVAM OPISNO VRSTICO V PREVZEMIH IN IZDAJAH',
    //        Barvam_Opisno_Vrstico_V_Prevzemih);
    Barvam_Opisno_Vrstico_V_Prevzemih := ReadBool('PARAMETRI',
      'POBARVAM OPISNO VRSTICO V PREVZEMIH IN IZDAJAH',
      Barvam_Opisno_Vrstico_V_Prevzemih);

    //    if not ValueExists('PARAMETRI', 'IGNORIRAM ZAKLENJENO INVENTURO') then
    //      writebool('PARAMETRI', 'IGNORIRAM ZAKLENJENO INVENTURO',
    //        Ignoriram_zaklenjeno_Inventuro);
    Ignoriram_zaklenjeno_Inventuro := ReadBool('PARAMETRI',
      'IGNORIRAM ZAKLENJENO INVENTURO', Ignoriram_zaklenjeno_Inventuro);

    //    if not ValueExists('PARAMETRI',
    //      'VEDNO IZBEREM ZADNJO INVENTURO PRI AVT. VNOSU INVENTURE') then
    //      writebool('PARAMETRI',
    //        'VEDNO IZBEREM ZADNJO INVENTURO PRI AVT. VNOSU INVENTURE',
    //        Vedno_Izberem_Zadnjo_Inv);
    Vedno_Izberem_Zadnjo_Inv := ReadBool('PARAMETRI',
      'VEDNO IZBEREM ZADNJO INVENTURO PRI AVT. VNOSU INVENTURE',
      Vedno_Izberem_Zadnjo_Inv);

    //    if not ValueExists('PARAMETRI', 'VRSTA PROMETA ZA VRA»ILO (BLOKADA N1>5)')
    //      then
    //      writeinteger('PARAMETRI', 'VRSTA PROMETA ZA VRA»ILO (BLOKADA N1>5)',
    //        Vrsta_Prometa_Vracilo);
    Vrsta_Prometa_Vracilo := ReadInteger('PARAMETRI',
      'VRSTA PROMETA ZA VRA»ILO (BLOKADA N1>5)', Vrsta_Prometa_Vracilo);

    //    if not ValueExists('PARAMETRI',
    //      'VP KI JIH UPOäTEVAMO V KOMULATIVI PO KONTU') then
    //      writeString('PARAMETRI', 'VP KI JIH UPOäTEVAMO V KOMULATIVI PO KONTU',
    //        VP_Ki_Jih_Upostevamo_Komulativa_Konto);
    VP_Ki_Jih_Upostevamo_Komulativa_Konto := ReadString('PARAMETRI',
      'VP KI JIH UPOäTEVAMO V KOMULATIVI PO KONTU',
      VP_Ki_Jih_Upostevamo_Komulativa_Konto);

    //    if not ValueExists('PARAMETRI', 'FILTRIRAM KUHINJE PRI "TVORI VM"') then
    //      writebool('PARAMETRI', 'FILTRIRAM KUHINJE PRI "TVORI VM"',
    //        Iz_Tvori_VM_Odstranim_Kuh);
    Iz_Tvori_VM_Odstranim_Kuh := ReadBool('PARAMETRI',
      'FILTRIRAM KUHINJE PRI "TVORI VM"', Iz_Tvori_VM_Odstranim_Kuh);

    //    if not ValueExists('PARAMETRI',
    //      'PREVZEMNICE, IZDAJNICE, PRENOSNI LISTI V DUPLIKATIH') then
    //      writebool('PARAMETRI',
    //        'PREVZEMNICE, IZDAJNICE, PRENOSNI LISTI V DUPLIKATIH',
    //        Prevzemnice_Izdajnice_V_Duplikatu);
    Prevzemnice_Izdajnice_V_Duplikatu := ReadBool('PARAMETRI',
      'PREVZEMNICE, IZDAJNICE, PRENOSNI LISTI V DUPLIKATIH',
      Prevzemnice_Izdajnice_V_Duplikatu);

    //    if not ValueExists('PARAMETRI',
    //      'IGNORIRAM CENE ZA MATERIALE IZ RECEPTUR IN JEDILNIH LISTOV') then
    //      writebool('PARAMETRI',
    //        'IGNORIRAM CENE ZA MATERIALE IZ RECEPTUR IN JEDILNIH LISTOV',
    //        JL_Cene_Iz_Inventure);
    JL_Cene_Iz_Inventure := ReadBool('PARAMETRI',
      'IGNORIRAM CENE ZA MATERIALE IZ RECEPTUR IN JEDILNIH LISTOV',
      JL_Cene_Iz_Inventure);

    //    if not ValueExists('PARAMETRI', 'VRA»ILO SAMO NA SKLADIä»A') then
    //      writebool('PARAMETRI', 'VRA»ILO SAMO NA SKLADIä»A',
    //        Filter_Strm_Vracilo);
    Filter_Strm_Vracilo := ReadBool('PARAMETRI',
      'VRA»ILO SAMO NA SKLADIä»A', Filter_Strm_Vracilo);

    //    if not ValueExists('PARAMETRI',
    //      'OMOGO»ENA SINHRONIZACIJA ZA VE» STROäKOVNIH MEST HKRATI') then
    //      writebool('PARAMETRI',
    //        'OMOGO»ENA SINHRONIZACIJA ZA VE» STROäKOVNIH MEST HKRATI',
    //        Sinhronizacija_Od_Do);
    Sinhronizacija_Od_Do := ReadBool('PARAMETRI',
      'OMOGO»ENA SINHRONIZACIJA ZA VE» STROäKOVNIH MEST HKRATI',
      Sinhronizacija_Od_Do);

    //    if not ValueExists('PARAMETRI', 'DECODE ZA TO»ILNICO') then
    //      writeString('PARAMETRI', 'DECODE ZA TO»ILNICO', '');
    Decode_Za_Tocilnico := ReadString('PARAMETRI', 'DECODE ZA TO»ILNICO',
      '');

    //    if not ValueExists('PARAMETRI', 'ZAPOREDNA äT. NA DOKUMENTIH') then
    //      writebool('PARAMETRI', 'ZAPOREDNA äT. NA DOKUMENTIH',
    //        Prevzemnica_Izdajnica_Za_TO);
    Prevzemnica_Izdajnica_Za_TO := ReadBool('PARAMETRI',
      'ZAPOREDNA äT. NA DOKUMENTIH', Prevzemnica_Izdajnica_Za_TO);

    Debug_Za_Recepture := ReadInteger('PARAMETRI', 'Debug',
      Debug_Za_Recepture);

    //    if not ValueExists('PARAMETRI', 'BLOKADA KNJIéENJA V MINUS PRI IZDAJAH')
    //      then
    //      writebool('PARAMETRI', 'BLOKADA KNJIéENJA V MINUS PRI IZDAJAH',
    //        Preprecim_Knjizenje_v_Minus);
    Preprecim_Knjizenje_v_Minus := ReadBool('PARAMETRI',
      'BLOKADA KNJIéENJA V MINUS PRI IZDAJAH', Preprecim_Knjizenje_v_Minus);

    //    if not ValueExists('PARAMETRI',
    //      'PRI BLOKADI KNJIéENJA V MINUS PRI IZDAJAH KONTROLIRAM ZALOGE NA KARTICI') then
    //      writebool('PARAMETRI',
    //        'PRI BLOKADI KNJIéENJA V MINUS PRI IZDAJAH KONTROLIRAM ZALOGE NA KARTICI',
    //        Pri_Preprecevanju_minus_Gledam_Kartico);
    Pri_Preprecevanju_minus_Gledam_Kartico := ReadBool('PARAMETRI',
      'PRI BLOKADI KNJIéENJA V MINUS PRI IZDAJAH KONTROLIRAM ZALOGE NA KARTICI',
      Pri_Preprecevanju_minus_Gledam_Kartico);

    //    if not ValueExists('PARAMETRI',
    //      'ZAKLENEM POLJA V FORMI UREJANJE MIN. ZALOG') then
    //      writebool('PARAMETRI', 'ZAKLENEM POLJA V FORMI UREJANJE MIN. ZALOG',
    //        Zaklenem_Polja_V_Urejanju_Zalog);
    Zaklenem_Polja_V_Urejanju_Zalog := ReadBool('PARAMETRI',
      'ZAKLENEM POLJA V FORMI UREJANJE MIN. ZALOG',
      Zaklenem_Polja_V_Urejanju_Zalog);

    //    if not ValueExists('PARAMETRI', 'V PREVZEMIH IN IZDAJAH DELAM Z 5.NIVOJEM')
    //      then
    //      writebool('PARAMETRI', 'V PREVZEMIH IN IZDAJAH DELAM Z 5.NIVOJEM',
    //        Obvezen_Nivo5);
    Obvezen_Nivo5 := ReadBool('PARAMETRI',
      'V PREVZEMIH IN IZDAJAH DELAM Z 5.NIVOJEM', Obvezen_Nivo5);

    //    if not ValueExists('PARAMETRI',
    //      '»E SO CENE V INVENTURI 0, JIH POPRAVIM IZ ENE IZMED PREDPREJäNJIH INVENTUR') then
    //      writebool('PARAMETRI',
    //        '»E SO CENE V INVENTURI 0, JIH POPRAVIM IZ ENE IZMED PREDPREJäNJIH INVENTUR',
    //        Unterhunt_popravljanja_NCen);
    Unterhunt_popravljanja_NCen := ReadBool('PARAMETRI',
      '»E SO CENE V INVENTURI 0, JIH POPRAVIM IZ ENE IZMED PREDPREJäNJIH INVENTUR',
      Unterhunt_popravljanja_NCen);

    //    if not ValueExists('PARAMETRI', 'DOVOLJENO KNJIéENJE JEDIL') then
    //      writebool('PARAMETRI', 'DOVOLJENO KNJIéENJE JEDIL', False);
    Dovoljeno_Knjizenje_Jedil := ReadBool('PARAMETRI',
      'DOVOLJENO KNJIéENJE JEDIL', False);

    //    if not ValueExists('PARAMETRI',
    //      'UPOäTEVAM PRIPRAVLJENO KOLI»INO PENZIONSKIH OBROKOV') then
    //      writebool('PARAMETRI',
    //        'UPOäTEVAM PRIPRAVLJENO KOLI»INO PENZIONSKIH OBROKOV',
    //        Stevilo_Obrokov_Iz_Jedilni_Vr);
    Stevilo_Obrokov_Iz_Jedilni_Vr := ReadBool('PARAMETRI',
      'UPOäTEVAM PRIPRAVLJENO KOLI»INO PENZIONSKIH OBROKOV',
      Stevilo_Obrokov_Iz_Jedilni_Vr);

    //    if not ValueExists('PARAMETRI', 'VP ZA PREDELAVO "SENDVI»EV"') then
    //      writeString('PARAMETRI', 'VP ZA PREDELAVO "SENDVI»EV"',
    //        Pogoj_Za_Sendvice);
    Pogoj_Za_Sendvice := ReadString('PARAMETRI',
      'VP ZA PREDELAVO "SENDVI»EV"', Pogoj_Za_Sendvice);

    //    if not ValueExists('PARAMETRI', 'V INVENTURO PREPIäEM CENO IZ KARTICE')
    //      then
    //      writebool('PARAMETRI', 'V INVENTURO PREPIäEM CENO IZ KARTICE',
    //        V_Inventuro_cena_Iz_KArtice);
    V_Inventuro_cena_Iz_KArtice := ReadBool('PARAMETRI',
      'V INVENTURO PREPIäEM CENO IZ KARTICE', V_Inventuro_cena_Iz_KArtice);

    V_Inventuro_cena_Iz_KArtice := True; //fiksiranje Feb 2007

    //    if not ValueExists('PARAMETRI', 'VP, KI JIH UPOäTEVAM PRI REVALORIZACIJI')
    //      then
    //      writeString('PARAMETRI', 'VP, KI JIH UPOäTEVAM PRI REVALORIZACIJI',
    //        VP_Ki_jih_upostevam_Pri_Revalorizaciji);
    VP_Ki_jih_upostevam_Pri_Revalorizaciji := ReadString('PARAMETRI',
      'VP, KI JIH UPOäTEVAM PRI REVALORIZACIJI',
      VP_Ki_jih_upostevam_Pri_Revalorizaciji);

    //    if not ValueExists('PARAMETRI',
    //      'VP DOKUMENTOV, KI JIH IZPISUJEM V DUPLIKATIH') then
    //      writeString('PARAMETRI', 'VP DOKUMENTOV, KI JIH IZPISUJEM V DUPLIKATIH',
    //        VP_Ki_Jih_Izpisem_V_Duplikatu);
    VP_Ki_Jih_Izpisem_V_Duplikatu := ReadString('PARAMETRI',
      'VP DOKUMENTOV, KI JIH IZPISUJEM V DUPLIKATIH',
      VP_Ki_Jih_Izpisem_V_Duplikatu);

    //    if not ValueExists('PARAMETRI', 'DODATEN FILTER ZA NIVO4') then
    //      writeString('PARAMETRI', 'DODATEN FILTER ZA NIVO4',
    //        Dodaten_Filter_Za_Nivo4);
    Dodaten_Filter_Za_Nivo4 := ReadString('PARAMETRI',
      'DODATEN FILTER ZA NIVO4', Dodaten_Filter_Za_Nivo4);

    //    if not ValueExists('PARAMETRI', '') then
    //      writebool('PARAMETRI', 'Potrebni prevodi', NiSlovenija);
    NiSlovenija := ReadBool('PARAMETRI', 'Potrebni prevodi', NiSlovenija);

    //    if not ValueExists('PARAMETRI', 'PRI KNJIéENJU BLOKIRAM VRSTE PROMETA')
    //      then
    //      writeString('PARAMETRI', 'PRI KNJIéENJU BLOKIRAM VRSTE PROMETA',
    //        VP_Ki_jih_Skrijem_Pri_Knjizenju);
    VP_Ki_jih_Skrijem_Pri_Knjizenju := ReadString('PARAMETRI',
      'PRI KNJIéENJU BLOKIRAM VRSTE PROMETA',
      VP_Ki_jih_Skrijem_Pri_Knjizenju);

    //    if not ValueExists('PARAMETRI', 'VODIM TRENUTNE ZALOGE PO 5. NIVOJU') then
    //      writebool('PARAMETRI', 'VODIM TRENUTNE ZALOGE PO 5. NIVOJU',
    //        Vodim_Zalogo_Po_Nivo5);
    Vodim_Zalogo_Po_Nivo5 := ReadBool('PARAMETRI',
      'VODIM TRENUTNE ZALOGE PO 5. NIVOJU', Vodim_Zalogo_Po_Nivo5);

    //    if not ValueExists('PARAMETRI', 'KONTROLIRAM SISTEMSKI DATUM') then
    //      writebool('PARAMETRI', 'KONTROLIRAM SISTEMSKI DATUM',
    //        Zaklepam_Prevzeme_Na_Sistemski_Datum);
    Zaklepam_Prevzeme_Na_Sistemski_Datum := ReadBool('PARAMETRI',
      'KONTROLIRAM SISTEMSKI DATUM', Zaklepam_Prevzeme_Na_Sistemski_Datum);

    //    if not ValueExists('PARAMETRI', 'VNOS KOLI»INE VEDNO PO NIVOJU 5') then
    //      writebool('PARAMETRI', 'VNOS KOLI»INE VEDNO PO NIVOJU 5',
    //        Vnos_Kolicine_Po_Nivo5);
    Vnos_Kolicine_Po_Nivo5 := ReadBool('PARAMETRI',
      'VNOS KOLI»INE VEDNO PO NIVOJU 5', Vnos_Kolicine_Po_Nivo5);

    //    if not ValueExists('PARAMETRI', 'IZPIäEM KNJ. äIFRO STRM') then
    //      writebool('PARAMETRI', 'IZPIäEM KNJ. äIFRO STRM',
    //        Izpisem_Knjigovodsko_Sifro);
    Izpisem_Knjigovodsko_Sifro := ReadBool('PARAMETRI',
      'IZPIäEM KNJ. äIFRO STRM', Izpisem_Knjigovodsko_Sifro);

    //    if not ValueExists('PARAMETRI', 'LISTA ZA PREVZEM') then
    //      writeinteger('PARAMETRI', 'LISTA ZA PREVZEM', Lista_Za_Prevzem);

    Lista_Za_Prevzem := ReadInteger('PARAMETRI', 'LISTA ZA PREVZEM',
      Lista_Za_Prevzem);

    //    if not ValueExists('PARAMETRI', 'LISTA ZA IZDAJO') then
    //      writeinteger('PARAMETRI', 'LISTA ZA IZDAJO', Lista_Za_Izdajo);

    Lista_Za_Izdajo := ReadInteger('PARAMETRI', 'LISTA ZA IZDAJO',
      Lista_Za_Izdajo);

    //    if not ValueExists('PARAMETRI', 'LISTA ZA OSTALO') then
    //      writeinteger('PARAMETRI', 'LISTA ZA OSTALO', Lista_Za_Ostalo);

    Lista_Za_Ostalo := ReadInteger('PARAMETRI', 'LISTA ZA OSTALO',
      Lista_Za_Ostalo);

    //    if not ValueExists('PARAMETRI', 'LISTA ZA POPIS') then
    //      writeinteger('PARAMETRI', 'LISTA ZA POPIS', Lista_Za_Popis);

    Lista_Za_Popis := ReadInteger('PARAMETRI', 'LISTA ZA POPIS',
      Lista_Za_Popis);

    //    if not ValueExists('PARAMETRI',
    //      'BLOKIRAM KNJIéENJE MATERIALOV V IZDAJNIH DOKUMENTIH, KI SE NE ZRCALIJO') then
    //      writebool('PARAMETRI',
    //        'BLOKIRAM KNJIéENJE MATERIALOV V IZDAJNIH DOKUMENTIH, KI SE NE ZRCALIJO',
    //        Blokiram_Izdaje_Ki_Niso_Predmet_Zrcaljenja);
    Blokiram_Izdaje_Ki_Niso_Predmet_Zrcaljenja := ReadBool('PARAMETRI',
      'BLOKIRAM KNJIéENJE MATERIALOV V IZDAJNIH DOKUMENTIH, KI SE NE ZRCALIJO',
      Blokiram_Izdaje_Ki_Niso_Predmet_Zrcaljenja);

    //    if not ValueExists('PARAMETRI', 'DOVOLIM PREKLIC STORNIRANJA') then
    //      writebool('PARAMETRI', 'DOVOLIM PREKLIC STORNIRANJA',
    //        Dovolim_Preklic_Storno_Dokumenta);
    Dovolim_Preklic_Storno_Dokumenta := ReadBool('PARAMETRI',
      'DOVOLIM PREKLIC STORNIRANJA', Dovolim_Preklic_Storno_Dokumenta);

    //    if not ValueExists('PARAMETRI', 'DOVOLIM STORNO V ZAKLENJENEM OBDOBJU') then
    //      writebool('PARAMETRI', 'DOVOLIM STORNO V ZAKLENJENEM OBDOBJU',
    //        Dovolim_Storno_V_Zaklenjenem_Obdobju);
    Dovolim_Storno_V_Zaklenjenem_Obdobju := ReadBool('PARAMETRI',
      'DOVOLIM STORNO V ZAKLENJENEM OBDOBJU',
      Dovolim_Storno_V_Zaklenjenem_Obdobju);

    //    if not ValueExists('PARAMETRI', 'OMOGO»EN VNOS DELOVNIH NALOGOV') then
    //      writebool('PARAMETRI', 'OMOGO»EN VNOS DELOVNIH NALOGOV',
    //        Omogocen_Vnos_Delovnih_NAlogov);
    Omogocen_Vnos_Delovnih_NAlogov := ReadBool('PARAMETRI',
      'OMOGO»EN VNOS DELOVNIH NALOGOV', Omogocen_Vnos_Delovnih_NAlogov);

    //    if not ValueExists('PARAMETRI',
    //      'VP-JI OPREMLJENI Z äTEVILKO DELOVNEGA NALOGA') then
    //      writeString('PARAMETRI',
    //        'VP-JI OPREMLJENI Z äTEVILKO DELOVNEGA NALOGA', VP_ji_Opremljeni_Z_DN);
    VP_ji_Opremljeni_Z_DN := ReadString('PARAMETRI',
      'VP-JI OPREMLJENI Z äTEVILKO DELOVNEGA NALOGA', VP_ji_Opremljeni_Z_DN);

    //    if not ValueExists('PARAMETRI',
    //      'VP-JI NAMENJENI RO»NEMU KNJIéENJU PORABE PO DELOVNIH NALOGIH') then
    //      writeString('PARAMETRI',
    //        'VP-JI NAMENJENI RO»NEMU KNJIéENJU PORABE PO DELOVNIH NALOGIH',
    //        VP_ji_Za_Rocno_Knjizenje_Porabe_Po_DN);
    VP_ji_Za_Rocno_Knjizenje_Porabe_Po_DN := ReadString('PARAMETRI',
      'VP-JI NAMENJENI RO»NEMU KNJIéENJU PORABE PO DELOVNIH NALOGIH',
      VP_ji_Za_Rocno_Knjizenje_Porabe_Po_DN);

    //    if not ValueExists('PARAMETRI',
    //      'V SKLADIä»NI KARTICI UPOäTEVAM PORABO PO DELOVNIH NALOGIH') then
    //      writebool('PARAMETRI',
    //        'V SKLADIä»NI KARTICI UPOäTEVAM PORABO PO DELOVNIH NALOGIH',
    //        V_Kartici_Upostevam_Porabo_Po_DN);
    V_Kartici_Upostevam_Porabo_Po_DN := ReadBool('PARAMETRI',
      'V SKLADIä»NI KARTICI UPOäTEVAM PORABO PO DELOVNIH NALOGIH',
      V_Kartici_Upostevam_Porabo_Po_DN);

    //    if not ValueExists('PARAMETRI',
    //      'NA IZPISU INVENTURE PO 4. NIVOJU SKRIJEM PLU IN NIVO3 NAZIV') then
    //      writebool('PARAMETRI',
    //        'NA IZPISU INVENTURE PO 4. NIVOJU SKRIJEM PLU IN NIVO3 NAZIV',
    //        Na_Izpisu_Inventure_Skrij_Nivo3);
    Na_Izpisu_Inventure_Skrij_Nivo3 := ReadBool('PARAMETRI',
      'NA IZPISU INVENTURE PO 4. NIVOJU SKRIJEM PLU IN NIVO3 NAZIV',
      Na_Izpisu_Inventure_Skrij_Nivo3);
    //
    //    if not ValueExists('PARAMETRI', 'NIVO5 JE VEZAN NA DOBAVITELJA') then
    //      writebool('PARAMETRI', 'NIVO5 JE VEZAN NA DOBAVITELJA',
    //        Nivo5_Vezan_Na_Partnerja);
    Nivo5_Vezan_Na_Partnerja := ReadBool('PARAMETRI',
      'NIVO5 JE VEZAN NA DOBAVITELJA', Nivo5_Vezan_Na_Partnerja);

    //    if not ValueExists('PARAMETRI',
    //      'V SEZNAMIH NIVO5 PRIKAéEM SAMO MATERIALE DOBAVITELJA') then
    //      writebool('PARAMETRI',
    //        'V SEZNAMIH NIVO5 PRIKAéEM SAMO MATERIALE DOBAVITELJA',
    //        Filter_Nivo5_Partner);
    Filter_Nivo5_Partner := ReadBool('PARAMETRI',
      'V SEZNAMIH NIVO5 PRIKAéEM SAMO MATERIALE DOBAVITELJA',
      Filter_Nivo5_Partner);

    najmanjse_Stevilo_Znakov_Za_Barcode := ReadInteger('PARAMETRI',
      'MINIMALNO äTEVILO ZNAKOV ZA ISKANJE V NIVO4BAR',
      najmanjse_Stevilo_Znakov_Za_Barcode);

    //    if not ValueExists('PARAMETRI',
    //      'NA KARTICI OBRA»UNAVAMO TOBAK DRUGA»E KOT PIJA»E') then
    //      writebool('PARAMETRI',
    //        'NA KARTICI OBRA»UNAVAMO TOBAK DRUGA»E KOT PIJA»E',
    //        Tobak_Je_Posebnost);
    Tobak_Je_Posebnost := ReadBool('PARAMETRI',
      'NA KARTICI OBRA»UNAVAMO TOBAK DRUGA»E KOT PIJA»E',
      Tobak_Je_Posebnost);

    //    if not ValueExists('PARAMETRI',
    //      'NA KARTICI V PRIMERU CENE 0 LAHKO VZAMEMO CENO IZ IZDAJE') then
    //      writebool('PARAMETRI',
    //        'NA KARTICI V PRIMERU CENE 0 LAHKO VZAMEMO CENO IZ IZDAJE',
    //        Poseben_Kriterij_Za_Ceno_Nic);
    Poseben_Kriterij_Za_Ceno_Nic := ReadBool('PARAMETRI',
      'NA KARTICI V PRIMERU CENE 0 LAHKO VZAMEMO CENO IZ IZDAJE',
      Poseben_Kriterij_Za_Ceno_Nic);

    //    if not ValueExists('PARAMETRI',
    //      'V PREVZEMIH IN IZDAJAH DOVOLIM VNOS ALFANUMERI»NIH ZNAKOV') then
    //      writebool('PARAMETRI',
    //        'V PREVZEMIH IN IZDAJAH DOVOLIM VNOS ALFANUMERI»NIH ZNAKOV',
    //        V_Nivo4Edit_So_Lahko_Crke);
    V_Nivo4Edit_So_Lahko_Crke := ReadBool('PARAMETRI',
      'V PREVZEMIH IN IZDAJAH DOVOLIM VNOS ALFANUMERI»NIH ZNAKOV',
      V_Nivo4Edit_So_Lahko_Crke);

    //    if not ValueExists('PARAMETRI',
    //      'PREVZEMNI VP-JI, KI VPLIVAJO NA OBLIKOVANJE CENE') then
    //      writeString('PARAMETRI',
    //        'PREVZEMNI VP-JI, KI VPLIVAJO NA OBLIKOVANJE CENE',
    //        Prevzemni_VP_Ki_Vplivajo_na_Ceno);
    Prevzemni_VP_Ki_Vplivajo_na_Ceno := ReadString('PARAMETRI',
      'PREVZEMNI VP-JI, KI VPLIVAJO NA OBLIKOVANJE CENE',
      Prevzemni_VP_Ki_Vplivajo_na_Ceno);

    //    if not ValueExists('PARAMETRI',
    //      'V SEZNAMU PRIKAZUJEM NARO»ILA S STATUSI (PUSTI PRAZNO ZA VSE)') then
    //      writeString('PARAMETRI',
    //        'V SEZNAMU PRIKAZUJEM NARO»ILA S STATUSI (PUSTI PRAZNO ZA VSE)',
    //        Statusi_Za_Narocila);
    Statusi_Za_Narocila := ReadString('PARAMETRI',
      'V SEZNAMU PRIKAZUJEM NARO»ILA S STATUSI (PUSTI PRAZNO ZA VSE)',
      Statusi_Za_Narocila);

    // if not ValueExists('PARAMETRI', 'DEFOLT VALUTA_ID') then
      // writeinteger('PARAMETRI', 'DEFOLT VALUTA_ID', Defolt_Valuta_ID);

    Defolt_Valuta_ID := ReadInteger('PARAMETRI', 'DEFOLT VALUTA_ID',
      Defolt_Valuta_ID);

    // if not ValueExists('PARAMETRI', '') then
    //   writebool('PARAMETRI',
    //     'OMOGO»EN OBRA»UN PORABE ZA STROäKOVNA MESTA V INTERVALU',
    //     Poraba_Za_Vec_Strm);
    Poraba_Za_Vec_Strm := ReadBool('PARAMETRI',
      'OMOGO»EN OBRA»UN PORABE ZA STROäKOVNA MESTA V INTERVALU',
      Poraba_Za_Vec_Strm);

    // if not ValueExists('PARAMETRI',
    //   'V PREVZEMIH IN IZDAJAH STROGO UPOäTEVAM 5. NIVO') then
    //   writebool('PARAMETRI',
   //      'V PREVZEMIH IN IZDAJAH STROGO UPOäTEVAM 5. NIVO',
   //      Strogo_Obvezen_Nivo5);
    Strogo_Obvezen_Nivo5 := ReadBool('PARAMETRI',
      'V PREVZEMIH IN IZDAJAH STROGO UPOäTEVAM 5. NIVO',
      Strogo_Obvezen_Nivo5);

    // if not ValueExists('PARAMETRI',
     //  'PRI KNJIéENJU BARVAM POZICIJE, KATERIH ZALOGA JE NEGATIVNA') then
    //   writebool('PARAMETRI',
     //    'PRI KNJIéENJU BARVAM POZICIJE, KATERIH ZALOGA JE NEGATIVNA',
    //     Barvam_Pozicije_z_Minus_Zalogo);
    Barvam_Pozicije_z_Minus_Zalogo := ReadBool('PARAMETRI',
      'PRI KNJIéENJU BARVAM POZICIJE, KATERIH ZALOGA JE NEGATIVNA',
      Barvam_Pozicije_z_Minus_Zalogo);

    // if not ValueExists('PARAMETRI',
     //  'PRI IZDELAVI IZDAJ IZ PREVZEMA VPRAäAM ZA IZPIS IZDAJNIC') then
     //  writebool('PARAMETRI',
     //    'PRI IZDELAVI IZDAJ IZ PREVZEMA VPRAäAM ZA IZPIS IZDAJNIC',
    //     Vprasam_Za_Avtomatski_Izpis_Izdajnice);
    Vprasam_Za_Avtomatski_Izpis_Izdajnice := ReadBool('PARAMETRI',
      'PRI IZDELAVI IZDAJ IZ PREVZEMA VPRAäAM ZA IZPIS IZDAJNIC',
      Vprasam_Za_Avtomatski_Izpis_Izdajnice);

    // if not ValueExists('PARAMETRI',
     //  'PRI SAMODEJNI IZDAJI UPOäTEVAM TUDI 5. NIVO IZ PREVZEMA') then
     //  writebool('PARAMETRI',
     //    'PRI SAMODEJNI IZDAJI UPOäTEVAM TUDI 5. NIVO IZ PREVZEMA',
     //    Upostevam_NIVO5_Pri_Samodejnih_Izdajah);
    Upostevam_NIVO5_Pri_Samodejnih_Izdajah := ReadBool('PARAMETRI',
      'PRI SAMODEJNI IZDAJI UPOäTEVAM TUDI 5. NIVO IZ PREVZEMA',
      Upostevam_NIVO5_Pri_Samodejnih_Izdajah);

    //          Tudi_V_Mate_VR_Iscem_Po_Jedilnih       := ReadBool('PARAMETRI','V KARTICI UPOäTEVAM POZICIJE JEDILNIH LISTOV TUDI V MATE_VR',Tudi_V_Mate_VR_Iscem_Po_Jedilnih);//12/07
    Dovoljeno_Odstopanje_NCene := ReadInteger('PARAMETRI',
      'DOVOLJENO ODSTOPANJE NABAVNE CENE PRI PREVZEMIH', 0);

    // if not ValueExists('PARAMETRI', 'ZAKLENEM LIKVIDIRANE DOKUMENTE') then
    //   writebool('PARAMETRI', 'ZAKLENEM LIKVIDIRANE DOKUMENTE',
    //     Zaklenem_Likvidirane_Dokumente);
    Zaklenem_Likvidirane_Dokumente := ReadBool('PARAMETRI',
      'ZAKLENEM LIKVIDIRANE DOKUMENTE', Zaklenem_Likvidirane_Dokumente);

    //if not ValueExists('PARAMETRI', 'OMOGO»ENE IZDAJE PARTNERJEM (TIP<10)')
    //  then
    //  writebool('PARAMETRI', 'OMOGO»ENE IZDAJE PARTNERJEM (TIP<10)',
    //    Dovolim_Izdaje_Partnerjem);
    Dovolim_Izdaje_Partnerjem := ReadBool('PARAMETRI',
      'OMOGO»ENE IZDAJE PARTNERJEM (TIP<10)', Dovolim_Izdaje_Partnerjem);

    // if not ValueExists('PARAMETRI',
    //   'OMOGO»ENI PREVZEMI IZ STROäKOVNIH MEST (TIP>9)') then
    //   writebool('PARAMETRI',
    //     'OMOGO»ENI PREVZEMI IZ STROäKOVNIH MEST (TIP>9)',
    //     Dovolim_prejem_Iz_Strm);
    Dovolim_prejem_Iz_Strm := ReadBool('PARAMETRI',
      'OMOGO»ENI PREVZEMI IZ STROäKOVNIH MEST (TIP>9)',
      Dovolim_prejem_Iz_Strm);

    //--------------------SKLADISCE-------------------

  end;

end;

procedure InicializirajGlobalneSpremenljivke;
var
  dan,
    mesec,
    leto: word;
  IniFile: TIniFile;
  GG: string;
//  Parametri: TStringList;
begin

//  Parametri := TStringList.Create;
  ExportFilePath := ExtractFilePath(Application.ExeName) + '';
  try
    if not DirectoryExists(ExportFilePath) then
      ForceDirectories(ExportFilePath);
  except
  end;

  if IniFileName <> '' then
    with TIniFile.Create(IniFileName) do
    begin

      //materialno ini

  //          if not ValueExists('PARAMETRI', 'MATERIALNO_INI') then
  //        WriteString('PARAMETRI', 'MATERIALNO_INI', '');
  //
  //            MATERIALNO_INI:=ReadString('PARAMETRI', 'MATERIALNO_INI', '');
  //             if not ValueExists('MODULI', 'MATERIALNO') then
  //        writebool('MODULI', 'MATERIALNO', true);
  //      MATERIALNO := ReadBool('MODULI', 'MATERIALNO', False);


     if not ValueExists('PARAMETRI', 'NOV NA»IN KODIRANJA GESLA') then
        writebool('PARAMETRI', 'NOV NA»IN KODIRANJA GESLA', novokodiranjegesla);
      novokodiranjegesla := ReadBool('PARAMETRI', 'NOV NA»IN KODIRANJA GESLA', false);
     if novokodiranjegesla then
       GesloMix:=True;
     if not ValueExists('PARAMETRI', 'GesloMix') then
        writebool('PARAMETRI', 'GesloMix', GesloMix);
     GesloMix := ReadBool('PARAMETRI', 'GesloMix', false);

     if not ValueExists('PARAMETRI', 'MIN DOLéINA GESLA') then
        writeInteger('PARAMETRI', 'MIN DOLéINA GESLA', 8);
      geslodolzina := readInteger('PARAMETRI', 'MIN DOLéINA GESLA', 8);
    if not ValueExists('PARAMETRI', 'geslodolzina') then
       writeInteger('PARAMETRI', 'geslodolzina', 8);
     geslodolzina := readInteger('PARAMETRI', 'geslodolzina', 8);

      //////////////////////
      if not ValueExists('MODULI', 'ZAHTEVKI') then
        writebool('MODULI', 'ZAHTEVKI', true);
      ZAHTEVKI := ReadBool('MODULI', 'ZAHTEVKI', true);

      if not ValueExists('MODULI', 'CENIKI') then
        writebool('MODULI', 'CENIKI', true);
      CENIKI := ReadBool('MODULI', 'CENIKI', true);

      if not ValueExists('MODULI', 'OBDELAVA') then
        writebool('MODULI', 'OBDELAVA', true);
      OBDELAVA := ReadBool('MODULI', 'OBDELAVA', true);

      if not ValueExists('MODULI', 'SIFRANTI') then
        writebool('MODULI', 'SIFRANTI', true);
      SIFRANTI := ReadBool('MODULI', 'SIFRANTI', true);

      if not ValueExists('MODULI', 'MNAROCILA') then
        writebool('MODULI', 'MNAROCILA', true);
      MNAROCILA := ReadBool('MODULI', 'MNAROCILA', true);

       if not ValueExists('MODULI', 'NAROCILAIZCENIKOV') then
        writebool('MODULI', 'NAROCILAIZCENIKOV', false);
      pisemizcenika := ReadBool('MODULI', 'NAROCILAIZCENIKOV', false);


      if not ValueExists('MODULI', 'NAROCILAIZNIVO5') then
        writebool('MODULI', 'NAROCILAIZNIVO5', false);
      pisemiznivo5 := ReadBool('MODULI', 'NAROCILAIZNIVO5', false);




       if not ValueExists('PARAMETRI', 'ADprijava') then
        writebool('PARAMETRI', 'ADprijava', false);
      ADprijava := ReadBool('PARAMETRI', 'ADprijava', false);


      if not ValueExists('PARAMETRI', 'ADnaziv') then
        WriteString('PARAMETRI', 'ADnaziv', '');
      ADnaziv := ReadString('PARAMETRI', 'ADnaziv', '');


      PISIDNEVNIK := ReadBool('PARAMETRI', 'PISIDNEVNIK', true);

      if not ValueExists('PARAMETRI', 'TEMAFILE') then
        WriteString('PARAMETRI', 'TEMAFILE', '');
      TEMAFILE := ReadString('PARAMETRI', 'TEMAFILE', 'narocskin.skinres');

      if not ValueExists('PARAMETRI', 'TEMANAZIV') then
        WriteString('PARAMETRI', 'TEMANAZIV', '');
      TEMANAZIV := ReadString('PARAMETRI', 'TEMANAZIV', 'Office2007Blue');

      if not ValueExists('PARAMETRI', 'JEZIKDAT') then
        WriteString('PARAMETRI', 'JEZIKDAT', '');
      JEZIKDAT := ReadString('PARAMETRI', 'JEZIKDAT', 'slo.ini');

      if not ValueExists('PARAMETRI', 'JEZIKLOCALE') then
        WriteInteger('PARAMETRI', 'JEZIKLOCALE', 1060);
      JEZIKLOCALE := ReadInteger('PARAMETRI', 'JEZIKLOCALE', 0);

      if not ValueExists('PARAMETRI', 'LAYOUTRESTORE') then
        writebool('PARAMETRI', 'LAYOUTRESTORE', false);
      LAYOUTRESTORE := ReadBool('PARAMETRI', 'LAYOUTRESTORE', false);

      if not ValueExists('MODULI', 'SPLOSNAANALIZA') then
        writebool('MODULI', 'SPLOSNAANALIZA', false);
      SPLOSNAANALIZA := ReadBool('MODULI', 'SPLOSNAANALIZA', false);

      if not ValueExists('MODULI', 'OMEJITVEINSTANC') then
        writebool('MODULI', 'OMEJITVEINSTANC', True);
      OMEJITVEINSTANC := ReadBool('MODULI', 'OMEJITVEINSTANC', false);

      if not ValueExists('MODULI', 'POSODOBIFUNKCIJE') then
        writebool('MODULI', 'POSODOBIFUNKCIJE', False);
      POSODOBIFUNKCIJE := ReadBool('MODULI', 'POSODOBIFUNKCIJE', false);

      if not ValueExists('MODULI', 'STEVILOZAGNANIHINSTANC') then
        writeInteger('MODULI', 'STEVILOZAGNANIHINSTANC', 1);

      STEVILOZAGNANIHINSTANC := readInteger('MODULI', 'STEVILOZAGNANIHINSTANC',
        1);

      if not ValueExists('PARAMETRI', 'PRIPRAVAZAHTEVKOVODMIKIIZINI') then
        writebool('PARAMETRI', 'PRIPRAVAZAHTEVKOVODMIKIIZINI', False);
      PRIPRAVAZAHTEVKOVODMIKIIZINI := ReadBool('PARAMETRI',
        'PRIPRAVAZAHTEVKOVODMIKIIZINI', false);
       readInteger('MODULI', 'STEVILOZAGNANIHINSTANC',1);

            if not ValueExists('PARAMETRI', 'OBDELAVA_TIP_DATUMA') then
        writeInteger('PARAMETRI', 'OBDELAVA_TIP_DATUMA', 1);
       OBDELAVA_TIP_DATUM:= readInteger('PARAMETRI', 'OBDELAVA_TIP_DATUMA',1);

      //PRIPRAVAZAHTEVKOVODMIKIIZINI:boolean;

      if not ValueExists('PARAMETRI', 'PRIPRAVAZAHTEVKOVODMIKDATUMIZBIRA') then
        writeInteger('PARAMETRI', 'PRIPRAVAZAHTEVKOVODMIKDATUMIZBIRA', 1);

      PRIPRAVAZAHTEVKOVODMIKDATUMIZBIRA := readInteger('PARAMETRI',
        'PRIPRAVAZAHTEVKOVODMIKDATUMIZBIRA', 1);
      //PRIPRAVAZAHTEVKOVODMIKDATUMIZBIRA:Integer;

      if not ValueExists('PARAMETRI', 'PRIPRAVAZAHTEVKOVODMIKDATUMROK') then
        writeInteger('PARAMETRI', 'PRIPRAVAZAHTEVKOVODMIKDATUMROK', 1);

      PRIPRAVAZAHTEVKOVODMIKDATUMROK := readInteger('PARAMETRI',
        'PRIPRAVAZAHTEVKOVODMIKDATUMROK', 1);
      //PRIPRAVAZAHTEVKOVODMIKDATUMROK:Integer;
      EuroAktiven := True;//ReadBool('PARAMETRI', 'EuroAktiven', false);

      gg := ReadString('PARAMETRI', 'EuroDatum', '01'+formatsettings.DateSeparator+'01'+formatsettings.DateSeparator+'2007');
      try
        EuroDatum := StrToDate(gg);
      except
        try
          EuroDatum := EncodeDateTime(2007, 1, 1, 1, 0, 1, 1);
        except
        end;

      end;

     // KraticaValute := ReadString('PARAMETRI', 'Kratica valute', 'SIT');
     // if (Date >= StrToDate('01'+DateSeparator+'01'+DateSeparator+'2007')) and not nislovenija then
      begin
//        if ObracunskaValuta <> 978 then
//          WriteInteger('PARAMETRI', 'ObracunskaValuta', 978);
     //   if not euroaktiven then
     //     WriteBool('PARAMETRI', 'EuroAktiven', true);
     //   if EuroDatum < StrToDate('01'+DateSeparator+'01'+DateSeparator+'2007') then
     //     WriteString('PARAMETRI', 'EuroDatum', '''' + '01.01.2007' + '''');
     //   if KraticaValute = 'SIT' then
     //     WriteString('PARAMETRI', 'KraticaValute', '''' + 'EUR' + '''');
      end;
      
      TekocaFirma := ReadString('PARAMETRI', 'TekocaFirma', '');

       if not ValueExists('PARAMETRI', 'SqlMonitor') then
        writeinteger('PARAMETRI', 'SqlMonitor', 0);
       SqlMonitor:= ReadInteger('PARAMETRI',      'SqlMonitor', 0);

       LogNaDisk:= ReadBool('PARAMETRI',      'LogNaDisk', False);

       if not ValueExists('PARAMETRI', 'ModelCeniki') then
        writebool('PARAMETRI', 'ModelCeniki', false);
       ModelCeniki:= ReadBool('PARAMETRI',      'ModelCeniki', False);

       if not ValueExists('PARAMETRI', 'ModelCenikiCenaObvezna') then
        writebool('PARAMETRI', 'ModelCenikiCenaObvezna', false);
       ModelCenikiCenaObvezna:= ReadBool('PARAMETRI',      'ModelCenikiCenaObvezna', False);

      if not ValueExists('PARAMETRI', 'GumbCeneZahtevki') then
        writebool('PARAMETRI', 'GumbCeneZahtevki', false);
       GumbCeneZahtevki:= ReadBool('PARAMETRI',      'GumbCeneZahtevki', False);

      if not ValueExists('PARAMETRI', 'PrikazCeneZahtevki') then
        writebool('PARAMETRI', 'PrikazCeneZahtevki', true);
       PrikazCeneZahtevki:= ReadBool('PARAMETRI', 'PrikazCeneZahtevki', true);

      if not ValueExists('PARAMETRI', 'CenikPoveziNivo5') then
        writebool('PARAMETRI', 'CenikPoveziNivo5', false);
       CenikPoveziNivo5:= ReadBool('PARAMETRI', 'CenikPoveziNivo5', True);

      if not ValueExists('PARAMETRI', 'RazlogNivo4Odvezovanje') then
        writebool('PARAMETRI', 'RazlogNivo4Odvezovanje', false);
       RazlogNivo4Odvezovanje:= ReadBool('PARAMETRI', 'RazlogNivo4Odvezovanje', False);

      if not ValueExists('PARAMETRI', 'SeznamTiskalnikov') then
        writebool('PARAMETRI', 'SeznamTiskalnikov', true);
       SeznamTiskalnikov:= ReadBool('PARAMETRI', 'SeznamTiskalnikov', True);

       if not ValueExists('PARAMETRI', 'ModelNivo4aStrm') then
        writebool('PARAMETRI', 'ModelNivo4aStrm', false);
       ModelNivo4aStrm:= ReadBool('PARAMETRI',      'ModelNivo4aStrm', False);

       if not ValueExists('PARAMETRI', 'EmailPDFXMLWS') then
        writebool('PARAMETRI', 'EmailPDFXMLWS', false);
       EmailPDFXMLWS:= ReadBool('PARAMETRI',      'EmailPDFXMLWS', False);
       if not ValueExists('PARAMETRI', 'BizBoxAktiven') then
        writebool('PARAMETRI', 'BizBoxAktiven', false);
       BizBoxAktiven:= ReadBool('PARAMETRI',      'BizBoxAktiven', False);


      if not ValueExists('PARAMETRI', 'NarocilaStrmIzIni') then
        writebool('PARAMETRI', 'NarocilaStrmIzIni', false);

      if not ValueExists('PARAMETRI', 'DefStrmZahtevek') then
        writeinteger('PARAMETRI', 'DefStrmZahtevek', 0);

      if not ValueExists('PARAMETRI', 'DefOdstopanjePolnjenja') then
        writeinteger('PARAMETRI', 'DefOdstopanjePolnjenja', 0);

      if not ValueExists('PARAMETRI', 'OdstopanjePolnjenja') then
        writebool('PARAMETRI', 'OdstopanjePolnjenja', false);

      if not ValueExists('PARAMETRI', 'PotDoCenikov') then
        WriteString('PARAMETRI', 'PotDoCenikov', 'C:\');

      if not ValueExists('PARAMETRI', 'DefUrl') then
        WriteString('PARAMETRI', 'DefUrl', 'https://web.ros.si/ora/r16s/ros/service1.asmx');
      DefUrl:=ReadString('PARAMETRI', 'DefUrl', 'https://web.ros.si/ora/r16s/ros/service1.asmx');
      //nivo4 parametri

      CenaNicJeVeljavna := false;// ReadBool('PARAMETRI', 'CenaNicJeVeljavna', false);

//      if not ValueExists('PARAMETRI', 'Dietetika') then
//        writebool('PARAMETRI', 'Dietetika', false);
//      Dietetika := ReadBool('PARAMETRI', 'Dietetika', false);

      if not ValueExists('PARAMETRI', 'Nivo4Receptura') then
        writebool('PARAMETRI', 'Nivo4Receptura', false);
      Nivo4Receptura := ReadBool('PARAMETRI', 'Nivo4Receptura', false);

      if not ValueExists('PARAMETRI', 'modelsendvic') then
        writebool('PARAMETRI', 'modelsendvic', false);
      modelsendvic := ReadBool('PARAMETRI', 'modelsendvic', false);

     // if not ValueExists('PARAMETRI', 'PrenosVStoritve') then
    //    writebool('PARAMETRI', 'PrenosVStoritve', false);
      PrenosVStoritve :=False;// ReadBool('PARAMETRI', 'PrenosVStoritve', false);

      if not ValueExists('PARAMETRI', 'ObratAInivo4') then
        writebool('PARAMETRI', 'ObratAInivo4', false);
      ObratAInivo4 := ReadInteger('PARAMETRI', 'ObratAInivo4', 0);

      if not ValueExists('PARAMETRI', 'Nivo4izNivo3') then
        writebool('PARAMETRI', 'Nivo4izNivo3', false);
      Nivo4izNivo3 := ReadBool('PARAMETRI', 'Nivo4izNivo3', false);



      if not ValueExists('PARAMETRI', 'Nivo1jedila') then
        writebool('PARAMETRI', 'Nivo1jedila', false);
      Nivo1jedila := ReadInteger('PARAMETRI', 'Nivo1jedila', 0);

      if not ValueExists('PARAMETRI', 'ini_kriterij') then
        writeInteger('PARAMETRI', 'ini_kriterij', 0);
      ini_kriterij := ReadInteger('PARAMETRI', 'ini_kriterij', 0);



      if not ValueExists('PARAMETRI', 'servis') then
        writebool('PARAMETRI', 'servis', false);
      servis := ReadBool('PARAMETRI', 'servis', false);

      if not ValueExists('PARAMETRI', 'ModelKrka') then
        writebool('PARAMETRI', 'ModelKrka', false);
      ModelKrka := ReadBool('PARAMETRI', 'ModelKrka', false);
      //-------------------------nivo4 parametri

      if not ValueExists('PARAMETRI', 'DUMMY_ODMIKVELJAVNOSTI') then
        writeInteger('PARAMETRI', 'DUMMY_ODMIKVELJAVNOSTI', 1);

      DUMMY_ODMIKVELJAVNOSTI := readInteger('PARAMETRI',
        'DUMMY_ODMIKVELJAVNOSTI', 1);

      if not ValueExists('PARAMETRI', 'Uporabidelnoiskanjepriuvozu') then
        writebool('PARAMETRI', 'Uporabidelnoiskanjepriuvozu', false);
      Uporabidelnoiskanjepriuvozu := ReadBool('PARAMETRI',
        'Uporabidelnoiskanjepriuvozu', false);

      if not ValueExists('PARAMETRI', 'PrikaziSamoIzbranoPogodbo') then
        writebool('PARAMETRI', 'PrikaziSamoIzbranoPogodbo', false);
      PrikaziSamoIzbranoPogodbo := ReadBool('PARAMETRI',
        'PrikaziSamoIzbranoPogodbo', false);

      if not ValueExists('PARAMETRI', 'MaliPriponkavTelesu') then
        writebool('PARAMETRI', 'MaliPriponkavTelesu', false);

      MaliPriponkavTelesu := ReadBool('PARAMETRI', 'MaliPriponkavTelesu',
        false);

      if not ValueExists('PARAMETRI', 'Nivo4VnosZahtevkovOdvisenOdCenikov') then
        writebool('PARAMETRI', 'Nivo4VnosZahtevkovOdvisenOdCenikov', false);

      Nivo4VnosZahtevkovOdvisenOdCenikov := ReadBool('PARAMETRI',
        'Nivo4VnosZahtevkovOdvisenOdCenikov', false);

      if not ValueExists('PARAMETRI', 'DefOdstopanjeKolicinePriIskanjuPogodb')
        then
        writeFloat('PARAMETRI', 'DefOdstopanjeKolicinePriIskanjuPogodb', 10);

      DefOdstopanjeKolicinePriIskanjuPogodb := readFloat('PARAMETRI',
        'DefOdstopanjeKolicinePriIskanjuPogodb', 10);

      if not ValueExists('PARAMETRI', 'DefCenaVObdelaviZahtevka') then
        writeFloat('PARAMETRI', 'DefCenaVObdelaviZahtevka', 0);

      DefCenaVObdelaviZahtevka := readFloat('PARAMETRI',
        'DefCenaVObdelaviZahtevka', 0);

      if not ValueExists('PARAMETRI', 'SamodejenZagonObdelave') then
        writebool('PARAMETRI', 'SamodejenZagonObdelave', false);

      SamodejenZagonObdelave := ReadBool('PARAMETRI',
        'SamodejenZagonObdelave', false);


      if not ValueExists('PARAMETRI', 'Pdnicejerokdobavenedelja') then
        writeInteger('PARAMETRI', 'Pdnicejerokdobavenedelja', 1);

      //      if not ValueExists('PARAMETRI', 'DOBAVAVNEDELJO') then
      //        writebool('PARAMETRI', 'DOBAVAVNEDELJO', false);
      //
      //      DOBAVAVNEDELJO := ReadBool('PARAMETRI', 'DOBAVAVNEDELJO', false);

      Pdnicejerokdobavenedelja := readInteger('PARAMETRI',
        'Pdnicejerokdobavenedelja', 1);

      if not ValueExists('PARAMETRI', 'DefSkladisceZaNarocanje') then
        writeInteger('PARAMETRI', 'DefSkladisceZaNarocanje', 0);

      DefSkladisceZaNarocanje := readInteger('PARAMETRI',
        'DefSkladisceZaNarocanje', 0);

      if not ValueExists('PARAMETRI', 'DefZamikRokDobaveZahtevka') then
        writeInteger('PARAMETRI', 'DefZamikRokDobaveZahtevka', 2);

      DefZamikRokDobaveZahtevka := readInteger('PARAMETRI',
        'DefZamikRokDobaveZahtevka', 2);

      NarocilaStrmIzIni := ReadBool('PARAMETRI', 'NarocilaStrmIzIni', false);
      DefStrmZahtevek := ReadInteger('PARAMETRI', 'DefStrmZahtevek', 0);

      DefOdstopanjePolnjenja := ReadInteger('PARAMETRI',
        'DefOdstopanjePolnjenja', 0);
      OdstopanjePolnjenja := ReadBool('PARAMETRI', 'OdstopanjePolnjenja',
        false);

      PotDoCenikov := ReadString('PARAMETRI', 'PotDoCenikov', 'C:\');

      FilterNivo4zaNivo5 := ReadString('PARAMETRI', 'FilterNivo4zaNivo5', '');
      FilterNivo4zaNarocila := ReadString('PARAMETRI', 'FilterNivo4zaNarocila',
        'NIVO1_ID<>2');
      FilterCenik := ReadString('PARAMETRI', 'FilterCenik', '');
      CeneIzPogodbe := ReadBool('PARAMETRI', 'CeneIzPogodbe', false);
      ModelSAP := ReadBool('PARAMETRI', 'ModelSAP', false);

      if not ValueExists('PARAMETRI', 'UPORABASMTP') then
        writebool('PARAMETRI', 'UPORABASMTP', false);

      if not ValueExists('PARAMETRI', 'SMTPPOSLJIPRIPONKO') then
        writebool('PARAMETRI', 'SMTPPOSLJIPRIPONKO', false);

          if not ValueExists('PARAMETRI', 'SMTPTLS') then
        writebool('PARAMETRI', 'SMTPTLS', false);


              if not ValueExists('PARAMETRI', 'SMTPPRIJAVA') then
        writebool('PARAMETRI', 'SMTPPRIJAVA', false);



      if not ValueExists('PARAMETRI', 'Mejnaurazahtevkov') then
        WriteString('PARAMETRI', 'Mejnaurazahtevkov', '00:00');

      if not ValueExists('PARAMETRI', 'UporabimejnouroOddajeZahtevka') then
        writebool('PARAMETRI', 'UporabimejnouroOddajeZahtevka', false);

      if not ValueExists('PARAMETRI', 'SMTPSERVERNAME') then
        WriteString('PARAMETRI', 'SMTPSERVERNAME', '0.0.0.0');

      if not ValueExists('PARAMETRI', 'SMTPPORT') then
        WriteString('PARAMETRI', 'SMTPPORT', '25');
        

      if not ValueExists('PARAMETRI', 'SMTPUSERNAME') then
        WriteString('PARAMETRI', 'SMTPUSERNAME', '');

      if not ValueExists('PARAMETRI', 'SMTPPASS') then
        WriteString('PARAMETRI', 'SMTPPASS', '');

      if not ValueExists('PARAMETRI', 'SMTPTIPPRIJAVE') then
        writeinteger('PARAMETRI', 'SMTPTIPPRIJAVE', 1);

      if not ValueExists('PARAMETRI', 'SMTPCHARSET') then
        WriteString('PARAMETRI', 'SMTPCHARSET', '');

      if not ValueExists('PARAMETRI', 'MailPredmet') then
        WriteString('PARAMETRI', 'MailPredmet', 'NaroËilo');

      if not ValueExists('PARAMETRI', 'MailTelo') then
        WriteString('PARAMETRI', 'MailTelo', 'Telo');

      UPORABASMTP := REadBool('PARAMETRI', 'UPORABASMTP', false);

      SMTPPOSLJIPRIPONKO := REadBool('PARAMETRI', 'SMTPPOSLJIPRIPONKO', false);
      SMTPTLS := REadBool('PARAMETRI', 'SMTPTLS', false);
       SMTPPRIJAVA := REadBool('PARAMETRI', 'SMTPPRIJAVA', false);

      MailPredmet := ReadString('PARAMETRI', 'MailPredmet', 'NaroËilo');

      MailTelo := ReadString('PARAMETRI', 'MailTelo', 'Telo');

      SMTPSERVERNAME := ReadString('PARAMETRI', 'SMTPSERVERNAME', '0.0.0.0');

      SMTPPORT:=  ReadInteger('PARAMETRI', 'SMTPPORT', 25);

      SMTPUSERNAME := ReadString('PARAMETRI', 'SMTPUSERNAME', '');

      SMTPPASS := ReadString('PARAMETRI', 'SMTPPASS', '');

      SMTPTIPPRIJAVE := ReadInteger('PARAMETRI', 'SMTPTIPPRIJAVE', 1);

      SMTPCHARSET := ReadString('PARAMETRI', 'SMTPCHARSET', '');

      //filter predlog strm


      if not ValueExists('PARAMETRI', 'Predloge filtriram po strm') then
        Writebool('PARAMETRI', 'Predloge filtriram po strm', false);
      P_STRM := ReadBool('PARAMETRI', 'Predloge filtriram po strm', false);

      if not ValueExists('PARAMETRI', 'TIPPRIPONKE') then
        WriteString('PARAMETRI', 'TIPPRIPONKE', 'HTM');
      TIPPRIPONKE := ReadString('PARAMETRI', 'TIPPRIPONKE', '');

      //FAX
      if not ValueExists('PARAMETRI', 'UPORABIFAX') then
        Writebool('PARAMETRI', 'UPORABIFAX', false);
      UPORABIFAX := ReadBool('PARAMETRI', 'UPORABIFAX', false);

      TIP_FAX := ReadString('PARAMETRI', 'TIP_FAX', 'WINDOWSFAXSERVER');

      if not ValueExists('PARAMETRI', 'TIP_FAX') then
        WriteString('PARAMETRI', 'TIP_FAX', 'WINDOWSFAXSERVER');

      TIP_FAX := ReadString('PARAMETRI', 'TIP_FAX', 'WINDOWSFAXSERVER');

      if not ValueExists('PARAMETRI', 'FAXSERVER') then
        WriteString('PARAMETRI', 'FAXSERVER', '');
      FAXSRV := ReadString('PARAMETRI', 'FAXSERVER', '');

      if not ValueExists('PARAMETRI', 'FAX_IZVOZ_TIMEOUT') then
        WriteInteger('PARAMETRI', 'FAX_IZVOZ_TIMEOUT', 5);
      FAX_IZVOZ_TIMEOUT := REadInteger('PARAMETRI', 'FAX_IZVOZ_TIMEOUT', 5);

      //         if not ValueExists('PARAMETRI', 'FAXIZVMAPA') then
      //        WriteString('PARAMETRI', 'FAXIZVMAPA', '');
      //      FAXIZVMAPA := ReadString('PARAMETRI', 'FAXIZVMAPA', '');
            //----fax

      MejnaurazahtevkovINI := REadString('PARAMETRI', 'Mejnaurazahtevkov',
        '00:00');
      try
        Mejnaurazahtevkov := StrToTime(MejnaurazahtevkovINI);
      except
      end;

      UporabimejnouroOddajeZahtevka := REadBool('PARAMETRI',
        'UporabimejnouroOddajeZahtevka', false);

      if not ValueExists('PARAMETRI', 'MSSQL') then
        writebool('PARAMETRI', 'MSSQL', false);

      MSSQL := REadBool('PARAMETRI', 'MSSQL', false);

      if not ValueExists('PARAMETRI', 'dbreporti') then
        writebool('PARAMETRI', 'dbreporti', false);

      dbreporti := REadBool('PARAMETRI', 'dbreporti', false);

      if not ValueExists('PARAMETRI', 'BarKodaZniclami') then
        writebool('PARAMETRI', 'BarKodaZniclami', false);

      if not ValueExists('PARAMETRI', 'NapredniUPvmesnik') then
        writebool('PARAMETRI', 'NapredniUPvmesnik', false);

      NapredniUPvmesnik := REadBool('PARAMETRI', 'NapredniUPvmesnik', false);

      if not ValueExists('PARAMETRI', 'Nivo4aAktiven') then
        writebool('PARAMETRI', 'Nivo4aAktiven', false);

      Nivo4aAktiven := REadBool('PARAMETRI', 'Nivo4aAktiven', false);

      if not ValueExists('PARAMETRI', 'HiterVnosZahtevkov') then
        writebool('PARAMETRI', 'HiterVnosZahtevkov', false);

      HiterVnosZahtevkov := REadBool('PARAMETRI', 'HiterVnosZahtevkov', false);

      if not ValueExists('PARAMETRI', 'PovprecnaCenaVzahtevku') then
        writebool('PARAMETRI', 'PovprecnaCenaVzahtevku', false);

      PovprecnaCenaVzahtevku := REadBool('PARAMETRI', 'PovprecnaCenaVzahtevku',
        false);

      if not ValueExists('PARAMETRI', 'UporabiZvnos') then
        writebool('PARAMETRI', 'UporabiZvnos', false);

      UporabiZvnos := REadBool('PARAMETRI', 'UporabiZvnos', false);

      if not ValueExists('PARAMETRI', 'UporabiPrioriteteCenikov') then
        writebool('PARAMETRI', 'UporabiPrioriteteCenikov', false);

      UporabiPrioriteteCenikov := REadBool('PARAMETRI',
        'UporabiPrioriteteCenikov', false);

      if not ValueExists('PARAMETRI', 'Uporabirazpise') then
        writebool('PARAMETRI', 'Uporabirazpise', false);

      Uporabirazpise := REadBool('PARAMETRI', 'Uporabirazpise', false);

      if not ValueExists('PARAMETRI', 'DEBUGAPP') then
        writebool('PARAMETRI', 'DEBUGAPP', false);

      DEBUGAPP := REadBool('PARAMETRI', 'DEBUGAPP', false);

      dbreporti := REadBool('PARAMETRI', 'dbreporti', false);

      if dbreporti then
      begin

        if not ValueExists('DBREPORTI', 'DRIVER') then
          writeString('DBREPORTI', 'DRIVER', 'ORACLE');
        if not ValueExists('DBREPORTI', 'USER NAME') then
          writeString('DBREPORTI', 'USER NAME', '');
        if not ValueExists('DBREPORTI', 'PASSWORD') then
          writeString('DBREPORTI', 'PASSWORD', '');
        if not ValueExists('DBREPORTI', 'SERVER NAME') then
          writeString('DBREPORTI', 'SERVER NAME', '');

        DRIVER := ReadString('DBREPORTI', 'DRIVER', 'ORACLE');
        USER := ReadString('DBREPORTI', 'USER NAME', '');
        PASS := ReadString('DBREPORTI', 'PASSWORD', '');
        SERVER := ReadString('DBREPORTI', 'SERVER NAME', '');

      end;

      //-----------

      BarKodaZniclami := ReadBool('PARAMETRI', 'BarKodaZniclami', false);

      ProjektNo := ReadInteger('PRIORITETE', 'äTEVILKA PROJEKTA', 92); //TOMI

      ProjektNo := ReadInteger('PARAMETRI', 'äTEVILKA PROJEKTA', 92); //TOMI

      TekociObrat := ReadInteger('PARAMETRI', 'TEKOCIOBRAT', 1);
      Podpisnik := ReadInteger('PARAMETRI', 'PODPISNIK', 0);
      SkladStrm := ReadInteger('PARAMETRI', 'SKLADSTRM', TekociObrat);
      rokplac := ReadInteger('PARAMETRI', 'rokplacila', 30);
      visinaglave := ReadInteger('PARAMETRI', 'visinaglave', 0);
      ListaF2 := ReadInteger('PARAMETRI', 'ListaF2', 1);
      Nivo5vsi := ReadBool('PARAMETRI', 'Nivo5vsi', false);
      Strm17 := ReadBool('PARAMETRI', 'Strm17', false);
      MailOn := ReadBool('PARAMETRI', 'MailOn', false);
      UpostevajPrivilegije := ReadBool('PARAMETRI', 'UpostevajPrivilegije',
        false);
      UpostevajHIT := ReadBool('PARAMETRI', 'UpostevajHIT', false);

      UpostevajOsebje := ReadBool('PARAMETRI', 'UpostevajOsebje', false);

      UpostevajNaslovZaracun := ReadBool('PARAMETRI', 'UpostevajNaslovZaracun',
        false);
      crtehtml := ReadBool('PARAMETRI', 'crtehtml', true);

      if not ValueExists('PARAMETRI', 'PotExport') then
        WriteString('PARAMETRI', 'PotExport', '');
      PotExport := ReadString('PARAMETRI', 'PotExport', '');

      if PotExport = '' then
        PotExport := ExtractFilePath(Application.ExeName);
      TabelaAIKronolog := ReadString('PARAMETRI', 'TabelaAIKronolog', '');
      Application.UpdateFormatSettings := True;
      formatsettings.CurrencyString := KraticaValute;
      Application.UpdateFormatSettings := False;
      bfoot1 := ReadString('PARAMETRI', 'bfoot1', '');
      bfoot2 := ReadString('PARAMETRI', 'bfoot2', '');
      bfoot3 := ReadString('PARAMETRI', 'bfoot3', '');
      foot1 := ReadString('PARAMETRI', 'foot1', '');
      foot2 := ReadString('PARAMETRI', 'foot2', '');
      foot3 := ReadString('PARAMETRI', 'foot3', '');
      foot4 := ReadString('PARAMETRI', 'foot4', '');
      foot5 := ReadString('PARAMETRI', 'foot5', '');
      foot6 := ReadString('PARAMETRI', 'foot6', '');
      foot7 := ReadString('PARAMETRI', 'foot7', '');
      foot8 := ReadString('PARAMETRI', 'foot8', '');
      foot9 := ReadString('PARAMETRI', 'foot9', '');
      foot10 := ReadString('PARAMETRI', 'foot10', '');
      foot11 := ReadString('PARAMETRI', 'foot11', '');
      foot12 := ReadString('PARAMETRI', 'foot12', '');
      NaslovZaRacun1 := ReadString('PARAMETRI', 'NaslovZaRacun1', '');
      NaslovZaRacun2 := ReadString('PARAMETRI', 'NaslovZaRacun2', '');
      NaslovZaRacun3 := ReadString('PARAMETRI', 'NaslovZaRacun3', '');

      m_user := ReadString('PARAMETRI', 'm_user', '');
      m_pass := ReadString('PARAMETRI', 'm_pass', '');
      mailcc := ReadString('PARAMETRI', 'mailcc', '');
      MAIL_TO := ReadString('PARAMETRI', 'MAIL_TO', 'ros@ros.si');
      VRSTACENE := ReadString('PARAMETRI', 'VRSTACENE', 'Z');
     
            if not ValueExists('PARAMETRI', 'UPORABIM PRIORITETE') then
        WriteInteger('PARAMETRI', 'UPORABIM PRIORITETE',1);

      if ReadInteger('PARAMETRI', 'UPORABIM PRIORITETE', 1) = 1 then //TOMI
        PrioriteteDaNe := True
      else
        PrioriteteDaNe := False;

      if ReadString('PARAMETRI', 'NiSlovenija', 'NE') = 'DA' then
        NiSlovenija := True
      else
        NiSlovenija := false;

      if ReadString('PARAMETRI', 'NOVAVERZIJA', 'DA') = 'DA' then
        NOVAVERZIJA := True
      else
        NOVAVERZIJA := False;
      if ReadString('PARAMETRI', 'ZAVOD', 'DA') = 'DA' then
        ZAVOD := True
      else
        ZAVOD := False;
      if ReadString('PARAMETRI', 'izpisbarokoda', 'NE') = 'DA' then
        izpisbarokoda := True
      else
        izpisbarokoda := False;
      if ReadString('PARAMETRI', 'CHECKPOGODBA', 'DA') = 'DA' then
        CHECKPOGODBA := True
      else
        CHECKPOGODBA := False;
      if ReadString('PARAMETRI', 'GASTRODANE', 'DA') = 'DA' then
        GASTRODANE := True
      else
        GASTRODANE := False;
      if ReadString('PARAMETRI', 'PRINTGLAVA', 'NE') = 'DA' then
        PRINTGLAVA := True
      else
        PRINTGLAVA := False;
      if ReadString('PARAMETRI', 'AUTOPLU', 'NE') = 'DA' then
        AUTOPLU := True
      else
        AUTOPLU := False;

            if not ValueExists('TISKALNIK', 'PREVERJAMPRINTER') then
        writebool('TISKALNIK', 'PREVERJAMPRINTER', False);
      PREVERJAMPRINTER := REadBool('TISKALNIK', 'PREVERJAMPRINTER',
        false);

      if not ValueExists('ZAHTEVKI_PISANJE', 'NIVO4AALTERNATIVE') then
        writebool('ZAHTEVKI_PISANJE', 'NIVO4AALTERNATIVE', False);
      NIVO4AALTERNATIVE := REadBool('ZAHTEVKI_PISANJE', 'NIVO4AALTERNATIVE',
        true);

      //vidna poolja v hitrem pisanju zahevkov

      if not ValueExists('ZAHTEVKI_PISANJE', 'POLJEKVALITETA') then
        writebool('ZAHTEVKI_PISANJE', 'POLJEKVALITETA', true);
      POLJEKVALITETA := REadBool('ZAHTEVKI_PISANJE', 'POLJEKVALITETA', true);

      if not ValueExists('ZAHTEVKI_PISANJE', 'POLKEPAKIRANJE') then
        writebool('ZAHTEVKI_PISANJE', 'POLKEPAKIRANJE', true);
      POLKEPAKIRANJE := REadBool('ZAHTEVKI_PISANJE', 'POLKEPAKIRANJE', true);

      if not ValueExists('ZAHTEVKI_PISANJE', 'POLJEPOLNJENJE') then
        writebool('ZAHTEVKI_PISANJE', 'POLJEPOLNJENJE', true);
      POLJEPOLNJENJE := REadBool('ZAHTEVKI_PISANJE', 'POLJEPOLNJENJE', true);

      if not ValueExists('ZAHTEVKI_OBDELAVA', 'DEFAULT_NAROCI_PREJ') then
        writebool('ZAHTEVKI_OBDELAVA', 'DEFAULT_NAROCI_PREJ', true);
      DEFAULT_NAROCI_PREJ := REadBool('ZAHTEVKI_OBDELAVA',
        'DEFAULT_NAROCI_PREJ', true);

      if not ValueExists('ZAHTEVKI_PISANJE', 'POLJEEM') then
        writebool('ZAHTEVKI_PISANJE', 'POLJEEM', true);
      POLJEEM := REadBool('ZAHTEVKI_PISANJE', 'POLJEEM', true);
      Free;

    end;

//  if materialno then
//    IniitMaterialno(MATERIALNO_INI);




end;

function Slo2Latin(Niz: string): string;

var
  I, Dolz: byte;
  OutNiz: string;

begin
  Dolz := Length(Niz);
  for I := 1 to Dolz do
    case Niz[I] of
      '^': OutNiz[I] := '¨';
      '~': OutNiz[I] := 'ü';
      '[': OutNiz[I] := 'Ê';
      '{': OutNiz[I] := 'Á';
      '@': OutNiz[I] := '¶';
      '`': OutNiz[I] := 'ß';
      ']': OutNiz[I] := 'è';
      '}': OutNiz[I] := 'Ü';
      '\': OutNiz[I] := '—';
      '|': OutNiz[I] := '–';

    else
      OutNiz[I] := Niz[I];
    end;
  //  OutNiz[0] := Chr(Dolz);
  Slo2Latin := OutNiz;
end;

function ZaokroziSIT(Znesek: Double): Double;
{ Zaokrozitev tolarskih zneskov }
var
  Celo: string;
  Pare: string;
  Povecaj: Boolean;
begin
  Celo := FormatFloat('############0.00', Znesek);
  Pare := Copy(Celo, Length(celo) - 1, 2); {od celega -2 decimalke}
  Celo := Copy(Celo, 1, Length(celo) - 3);
  {od celega -3 decimalke, + decimalna vejica}
  Povecaj := False;
  if Pare < '25' then
    Pare := '00'
  else if Pare <= '75' then
    Pare := '50'
  else
  begin
    Pare := '00';
    Povecaj := True;
  end;
  Result := StrToFloat(Celo + formatsettings.DecimalSeparator + Pare);
  if Povecaj then
    Result := Result + 1;
end;

function VrniTecaj(Tip, Valuta: Integer; Datum: TdateTime): Double;
// tip=3 : srednji teËaj, valuta=öifra valute, datum za kdaj !
var
  TQ: TFDQuery;
begin
  try
    TQ := TFDquery.create(dmSQL);
    TQ.ConnectionName := 'DBRECEPC';
    TQ.SQL.Text :=
      'SELECT TECAJNICA_ID, VALUTA_ID, EM, NAK_TEC_EFE, NAK_TEC_CEK,SRE_TEC, PRO_TEC_EFE, PRO_TEC_CEK ' +
      'FROM TECAJ WHERE TECAJNICA_ID = (SELECT TECAJNICA_ID FROM TECAJNICA WHERE ' +
      'TECAJNICA_ID = ' +
      ' (SELECT MAX(TECAJNICA_ID) FROM TECAJNICA WHERE DAT_VELJ_OD=' +
      '(SELECT MAX(DAT_VELJ_OD) FROM TECAJNICA WHERE DAT_VELJ_OD <= ' +
      FormatSqlDateTime(Datum) + ' AND VALUTA_ID = ' + IntToStr(valuta) +
      ')) AND VALUTA_ID = ' + IntToStr(valuta) + ' ) AND VALUTA_ID = ' +
      IntToStr(valuta);
    TQ.FetchOptions.UniDirectional := True;
    if not TQ.Prepared then
      TQ.Prepare;
    TQ.open;
    if TQ.eof and tq.bof then
    begin
      ShowMessage('Ni teËaja za valuto !');
      Result := 1;
      TQ.close;
      TQ.free;
      Exit;
    end;
    try
      case tip of
        1: Result := TQ.FieldByName('NAK_TEC_EFE').AsFloat /
          TQ.FieldByName('EM').AsFloat;
        2: Result := TQ.FieldByName('NAK_TEC_CEK').AsFloat /
          TQ.FieldByName('EM').AsFloat;
        3: Result := TQ.FieldByName('SRE_TEC').AsFloat /
          TQ.FieldByName('EM').AsFloat;
        4: Result := TQ.FieldByName('PRO_TEC_EFE').AsFloat /
          TQ.FieldByName('EM').AsFloat;
        5: Result := TQ.FieldByName('PRO_TEC_CEK').AsFloat /
          TQ.FieldByName('EM').AsFloat;
      else
        Result := 0
      end;
    except
      ShowMessage('Napaka pri teËjnici ! - teËaj ali Enota mere EM sta 0 !!!');
      result := 0;
    end;
    TQ.close;
    TQ.FREE;
  except
    ShowMessage('Napaka pri teËjnici !');
  end;
end;

function Odbitni_Delez(Strm: Integer; Datum: TdateTime; Kaj: string): Double;
var
  MydmSQL: TDmSQL;
begin
  try
    MyDmSQL := TDMSql.Create(dmSQL);
  except
  end;
  try
    MyDmSQL.Query('SELECT ' + Kaj + ' FROM ODBITNI_DELEZ ' +
      'WHERE VELJA_OD=(SELECT MAX(VELJA_OD) FROM ODBITNI_DELEZ ' +
      '                WHERE STR_MESTO_ID=' + IntToSTr(Strm) +
      ' AND VELJA_OD <= ' + FormatSQLDate(Datum) + ') ' +
      ' AND STR_MESTO_ID=' + IntToSTr(Strm) + ' ', 'GASTRO');
    if MyDmSQL.SQL.EOF and MyDmSQL.SQL.BOF then
      Result := OdbitniFaktor
    else
      Result := MyDmSQL.SQL.FieldByName(Kaj).AsFloat;
  except
    Result := OdbitniFaktor;
  end;
  try
    MyDmSQL.Free;
  except
  end;
end;

function Planska_CEna(Nivo4_ID, Strm_ID: Integer; Datum_prevzema: TDateTime):
  Double;
var
  MojSQL: TFDQuery;
begin
  MojSQl := TFDQuery.Create(dmSql);
  MojSQL.Active := False;
  MojSQL.SQL.Clear;
  MojSQL.SQL.Add('SELECT * FROM CENIKVR WHERE CENIK_ID=' +
    IntToStr(Aktualen_Cenik(Strm_ID, Datum_prevzema)) + ' ' +
    'AND NIVO4_ID=' + IntToStr(Nivo4_ID));
  MojSQL.ConnectionName := 'GASTRO';
  MojSQL.UpdateOptions.RequestLive := False;
  MojSQL.Open;
  Result := MojSQL.FieldByName('CENA1').AsFloat;
  MojSQL.Free;
  MojSQL := nil;
end;

function Aktualen_Cenik(Toc_Id: Integer; Datum_prevzema: TDateTime): Integer;
var
  Datum: TDateTime;
  Ura_St: string;
  MojSQL: TFDQuery;
begin
  Datum := Datum_prevzema;

  MojSQl := TFDQuery.Create(dmSql);
  MojSQL.Active := False;
  MojSQL.SQL.Clear;
  MojSQL.SQL.Add(KonvertSQL.Prevedi_SQL('SELECT MAX(A.CENIK_ID) AS CENIK_ID FROM CENIKGL A WHERE A.DATUM = ' +
    '(SELECT MAX(DATUM) FROM CENIKGL WHERE DATUM <= TO_DATE(''' +
    DateToStr(Datum) + ''',''DD.MM.YYYY'') ' +
    ' AND STROSKOVNO_ID=' + IntToStr(Toc_Id) + ') AND A.STROSKOVNO_ID=' +
    IntToStr(Toc_Id)));

  MojSQL.ConnectionName := 'GASTRO';
  MojSQL.UpdateOptions.RequestLive := False;
  MojSQL.Open;

  if MojSQL.EOF and MojSQL.BOF then
    Result := 0
  else
    Result := MojSQL.fieldByName('CENIK_ID').AsInteger;

  MojSQL.Free;
  MojSQL := nil;
end;

Function PreveriEmail(const pemail:string):Boolean;
const
  EMAIL_REGEX = '^((?>[a-zA-Z\d!#$%&''*+\-/=?^_`{|}~]+\x20*|"((?=[\x01-\x7f])'
             +'[^"\\]|\\[\x01-\x7f])*"\x20*)*(?<angle><))?((?!\.)'
             +'(?>\.?[a-zA-Z\d!#$%&''*+\-/=?^_`{|}~]+)+|"((?=[\x01-\x7f])'
             +'[^"\\]|\\[\x01-\x7f])*")@(((?!-)[a-zA-Z\d\-]+(?<!-)\.)+[a-zA-Z]'
             +'{2,}|\[(((?(?<!\[)\.)(25[0-5]|2[0-4]\d|[01]?\d?\d))'
             +'{4}|[a-zA-Z\d\-]*[a-zA-Z\d]:((?=[\x01-\x7f])[^\\\[\]]|\\'
             +'[\x01-\x7f])+)\])(?(angle)>)$';
var
 i,j,k:Integer;
 pom,poms:string;
 pomarr: array of array of string;
Begin
  SetLength(pomarr,pemail.CountChar(';')+1,50);  // koliko vejic toliko emailov +1
  j:=low(pomarr); // zacetni ötevec
  pom:='';
  poms:=pemail;
  for k := Low(pomarr) to High(pomarr) do Begin
  for i := Low(poms) to High(poms) do begin
    if poms[i]=';' then Begin
       pomarr[k,0]:=pom; // damo v arrray
       j:=j+1;
//       pom:=''; //init za drugo ötevilko
       pom:=Default(String); //init za drugo ötevilko
       poms:=poms.Remove(0,i);
       break
     end
     else begin
       pom:=pom+poms[i];
     end;
  end;
  if pomarr[k,0]='' then
     pomarr[k,0]:=pom;
  End;
 for k := Low(pomarr) to High(pomarr) do Begin
   Result := Tregex.IsMatch(pomarr[k,0], EMAIL_REGEX);
   if not result then
      break;
 End;

//Result := Tregex.IsMatch(pemail, EMAIL_REGEX);
End;

//Procedure PrevediLukAp(Dialog: TwwLookupDlg;DataSet :TDataSet);
//Var I,J,K : Integer;
//St,St2 : String;
// Begin
//  Dialog.Caption := Dialog.Caption:
//  Dialog.UserButton1.Caption := PrevedenTekst(Dialog.UserButton1.Caption);
//  Dialog.UserButton2.Caption := PrevedenTekst(Dialog.UserButton2.Caption);
//  For I := 0 To DataSet.FieldCount-1 Do
//   Begin
//    DataSet.Fields[I].DisplayLabel := PrevedenTekst(DataSet.Fields[I].DisplayName);
//   End;
//
//   For I := 0 to Dialog.wwDBGrid1.selected.Count -1 Do
//    Begin
//     St := '';
//     K := 0;
//     For J := 1 TO Length(Dialog.wwDBGrid1.selected[I]) Do
//      Begin
//       If Dialog.wwDBGrid1.selected[I][J]=#9 Then Inc(K)
//       Else
//       If K = 2 Then St := St+Dialog.wwDBGrid1.selected[I][J];
//      End;
//
//     St2 := Dialog.wwDBGrid1.selected[I];
//     Replace(St2,#9+St+#9,#9+PrevedenTeksT(St)+#9,False);
//     Dialog.wwDBGrid1.selected[I] := St2;
//    End;
//
//(*        Selected.Clear;
//	Selected.Add('Buyer' + #9 + '10' + #9 + 'Buyer');
//	Selected.Add('First Name' + #9 + '10' + #9 + 'First Name');
//	ApplySelected;*)
//
//
//
//(*  For I := 0 To Dialog.wwDBGrid1.DataSource.DataSet.FieldCount-1 Do
//   Begin
//    Dialog.wwDBGrid1.DataSource.DataSet.Fields[I].DisplayLabel := PrevedenTekst(Dialog.wwDBGrid1.DataSource.DataSet.Fields[I].DisplayName);
//   End; *)
//
//
////  Dialog.wwDBGrid1.selected.
////   For I := 0 To Dialog.wwDBGrid1.Columns.Count-1 Do
////   Dialog.wwDBGrid1.Columns.Items[I].Title.Caption := PrevedenTekst(Dialog.wwDBGrid1.Columns.Items[I].Title.Caption);
//
//   For I := 0 To Dialog.wwDBGrid1.SelectedList.Count-1 Do
//    Begin
//     Try
//      Dialog.wwDBGrid1.Fields[I].DisplayLabel  := PrevedenTekst(Dialog.wwDBGrid1.Fields[I].DisplayName);
//     Except
//     End;
//    End;
//
//
////   DataSet.Close;
////   DataSet.Open;
////   Dialog.OKBtn.Caption := PrevedenTekst(Dialog.OKBtn.Caption);
////   Dialog.CancelBtn.Caption := PrevedenTekst(Dialog.CancelBtn.Caption);
////   Dialog.SearchCharacterLabel.Caption := PrevedenTekst(Dialog.SearchCharacterLabel.Caption);
////   Dialog.SortByLabel.Caption := PrevedenTekst(Dialog.SortByLabel.Caption);
// End;

end.
