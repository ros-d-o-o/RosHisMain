unit UnitPosiljDok;

interface

uses Classes, System.RegularExpressions, Generics.Collections, Generics.Defaults,FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, DateUtils;

type
  TNameValuePair = class
    Name: string;
    Value : string;
  end;

type
  TPolja = class
    NazivPolja: string;
    Uporabljeno : Boolean;
    Pozicija : Integer;
  end;

type
  TDodatneStoritve = class // Prijavnina, taksa,...
    VrstaStoritve: Integer;
    StoritevID: Integer;
    Naziv: string;
    DatumOd : TDateTime;
    DatumDo : TDateTime;
    StDni: Integer; // Zaradi prijavnine
//    StOseb: Integer;
    Kolicina: Integer;
    Cena: Double;
    Vrednost: Double;
    ObratID: Integer;
  end;

type
  TDavek = class
    TarifaID: Integer;
    Naziv: string;
    Procent: Double;
    Osnova: Double;
    DavekSkupaj: Double;
  end;

type
  TPopusti = class
    RezervacijaID: Integer;
    Naziv : string;
    Status: Integer;
    Procent  : double;
    Znesek  : double;
    ZnesekBrezDDV  : double;
  end;

type
  TRezervacija = class
    RezervacijaID: Integer;
    DolociloID: Integer;
    DatumZac: TDateTime;
    DatumKon: TDateTime;
    ObratID: Integer;
    SteviloOseb: Integer;
    Vrednost: double;
    VrednostDajatev: double;
    Popust: Double;
  end;

procedure KonvertirajHTMLmice(pPogodbaID, pMiceGlID, pPlacnikID,  pJS, pPredlogaAi: Integer; var html: WideString);
procedure PripraviPodatkeMICE(pPogodbaID, pMiceGlID, pPlacnikID,  pJS, pPredlogaAi: Integer);
procedure ZamenjajPoljaMICE(var pHTML: WideString; pParametri: Variant);
function NajdiStoritveRepeatHTML (pHTML: WideString): WideString;
function NajdiHtmlMedKomentarji (pHTML: WideString; pStartString, pEndString: string): WideString;
function NajdiHtmlMedKomentarjiList (pHTML: WideString; pStartString, pEndString: string): TMatchCollection;
procedure Split(Delimiter: Char; Str: string; ListOfStrings: TStrings);
procedure KreirajTabeloNastavitev(pNastavitve: string; pZacetek: string; pKonec: string);
function VrniNastavitev(pNastavitev: string): string;
procedure KreirajListoPoljMiceStoritve();
procedure PoisciPoljaMiceStoritveIzHTML(pHtml: string);
function JeMiceStoritvePoljePrisotno(pPolje: string): Boolean;
function JeVsajEnoPoljeMiceStoritveUporabljeno(): Boolean;
procedure KreirajListoPoljRezervacijeStoritve();
procedure PoisciPoljaRezervacijaStoritveIzHTML(pHtml: string);
function PodajCenoPrijavnine(pObratId: Integer; pDatZac: TDateTime) : double;
function JeRezervacijaStoritvePoljePrisotno(pPolje: string): Boolean;
function TaksaOK (pPogodbaId: Integer) : boolean;
function PrijavninaOK(pPogodbaId, pTipGost: Integer): boolean;
procedure DodajDavek (pTarifaID: Integer; pDavekNaziv: string; pOsnovaZaDDV, pDavekProc, pDavekZnesek: double);
function DodajVejicoNaZacetek(pPreText, pText: string): string;

implementation

uses  SysUtils, StrFunc, AppGlob, DataSQL, System.Variants, UnitListeREC, global_params, DataStor_cenik, DataRezervDokumenti, UnitKonvertSQL, DataDolocila;

const
  NullDate = -700000;

var
  TNameValuePairList:  TObjectList<TNameValuePair>;
  TPoljaMiceStoritveList:  TObjectList<TPolja>;
  TPoljaRezervacijeStoritveList:  TObjectList<TPolja>;
  TRezervacijeDodatneStoritveList:  TObjectList<TDodatneStoritve>;
  TPovzetekDavkaList:  TObjectList<TDavek>;
  TPopustiList: TObjectList<TPopusti>;
  TPopustiGroupedList: TObjectList<TPopusti>;
  TRezervacijeList: TObjectList<TRezervacija>;

  lastMicePogodbaID, lastMiceGlID, lastMiceJS: Integer;
  urnikGlavaHTML_template: widestring;
  urnikPozicijeHTML_template: widestring;
  //rezervacijeStoritevHTML_template: widestring;

  // ****** VARIABLE ZA KONVERZIJO *******/
  //Podatki iz pogodbe
  pogodba_id: integer;
  pogodba_naziv: string;
  pog_velja_od, pog_velja_do: TDateTime;
  opombe_na_pogodbi: string;
  destinacija_naziv: string;
  destinacija_tekst: string;

  // Podatki o partnerju
  partner_naziv, partner_kontaktna_oseba, partner_naslov, partner_mesto, partner_drzava: string;
  partner_davcna: string;
  partner_id: Integer;

  //MICE glava
  mice_gl_st_dogodka: string;
  mice_gl_naziv : string;
  mice_gl_od, mice_gl_do: TDateTime;
  termin_dogodka : string;
  oseba_vnesel: string;
  oseba_email: string;
  oseba_telefon: string;
  oseba_nosilec_pog: string;
  oseba_nosilec_pog_email: string;
  oseba_nosilec_pog_telefon: string;
  delovni_nalog: string;
  mice_gl_status_naziv: string;
  st_oseb: string;
  mice_gl_jezik_sk: Integer;
  mice_gl_datum_opcije: string;
  mice_gl_opomba, mice_gl_opomba2: string;

  kontakt_naziv: string;
  kontakt_email: string;
  kontakt_telefon: string;

  // Podatki o plaèniku
  placnik_naziv, placnik_naslov, placnik_mesto, placnik_drzava: string;
  placnik_davcna: string;
  placnik_id: Integer;

  status_naziv: string;

  // MICE VR
  ponudba_html, urnik_html, html_urnik_glave, html_urnik_pozicije: string;
  ponudba_htmlFromList, ponudba_htmlToList: TStringList;
  urnik_htmlFromList, urnik_htmlToList: TStringList;
//  predlogaNastavitve_htmlFromList: TStringList;

  // Reezrvacije
  rezervacijePonudba_htmlFromList, rezervacijePonudba_htmlToList: TStringList;

  // Davèni povzetek
  davcni_povzetek_html: string;
  davcni_povzetek_htmlFromList, davcni_povzetek_htmlToList: TStringList;

  // Placila
  opis_placila: widestring;
  placila_htmlFromList, placila_htmlToList: TStringList;

  // sklic
  sklic_za_avans: string;

  // skupni zneski
  SUM_skupajMiceVrednostStor, SUM_skupajMiceVrednostStorBrezDDV, SUM_skupajMicePopust, SUM_skupajMiceDDV, SUM_skupajMicePlacano, SUM_skupajMiceZnizanaVrednost: double;
  SUM_skupajBivanjeVrednostStor, SUM_skupajBivanjeVrednostStorBrezDDV, SUM_skupajBivanjePopust, SUM_skupajBivanjeDDV, SUM_skupajBivanjePlacano, SUM_skupajBivanjeZnizanaVrednost: double;
  SUM_skupaj_zahtevano, SUM_skupaj_placano, SUM_skupaj_ostanek: double;
  valuta_naziv: string;

  // ****** VARIABLE ZA KONVERZIJO *******/

//  myFile : TextFile;


procedure DodajPoljaVListo(var AList: TObjectList<TPolja>; const ANazivi: array of string);
var
  Naziv: string;
  p: TPolja;
begin
  if Assigned(AList)
    then AList.Clear
    else AList := TObjectList<TPolja>.Create(True);

  for Naziv in ANazivi do
  begin
    p := TPolja.Create;
    p.NazivPolja := Naziv;
    p.Uporabljeno := False;
    AList.Add(p);
  end;
end;

procedure PoisciPoljaIzHTML(const pHtml: string; AList: TObjectList<TPolja>);
var
  i, p: Integer;
begin
  if Assigned(AList) then
  begin
    for i := 0 to AList.Count - 1 do
    begin
      p := AnsiPos(AList[i].NazivPolja, pHtml);
      AList[i].Uporabljeno := (p > 0);
      AList[i].Pozicija := p;
    end;
  end;
end;

function JePoljePrisotno(const pPolje: string; AList: TObjectList<TPolja>): Boolean;
var
  i: Integer;
begin
  Result := False;
  if Assigned(AList) then
  begin
    for i := 0 to AList.Count - 1 do
    begin
      if AList[i].NazivPolja = pPolje then
      begin
        Result := AList[i].Uporabljeno;
        Break;
      end;
    end;
  end;
end;

procedure IzluciBlokeHTML(const AHtml, AStartTag, AEndTag: string; var AList: TStringList);
var
  Matches: TMatchCollection;
  i: Integer;
begin
  Matches := NajdiHtmlMedKomentarjiList(AHtml, AStartTag, AEndTag);
  if Assigned(AList)
    then AList.Clear
    else AList := TStringList.Create();
  for i := 0 to Matches.Count - 1 do
    AList.Add(Matches[i].Value);
end;

procedure ZamenjajBlokeHTML(var AHtml: WideString; AFromList, AToList: TStringList);
var
  i: Integer;
begin
  if Assigned(AFromList) and Assigned(AToList) and (AFromList.Count > 0) then
  begin
    for i := 0 to AFromList.Count - 1 do
      StrFunc.ReplaceWide(AHtml, AFromList[i], AToList[i], False);
  end;
end;

procedure KreirajListoPoljMiceStoritve;
begin
  DodajPoljaVListo(TPoljaMiceStoritveList, [
    '$$ZAP_ST$$', '$$NAZIV_STORITVE$$', '$$OPIS_STORITVE$$', '$$TIP_STORITVE$$',
    '$$STEVILO$$', '$$LOKACIJA$$', '$$STORITEV_DATUM_URA_OD$$', '$$STORITEV_DATUM_URA_DO$$',
    '$$TERMIN$$', '$$PARTNER_NAZIV$$', '$$PARTNER_ID$$', '$$PLACNIK_NAZIV$$',
    '$$PLACNIK_ID$$', '$$TIP_POSTAVITVE$$', '$$KOLICINA$$', '$$CENABREZDDV$$',
    '$$CENA$$', '$$POPUST_PROC$$', '$$POPUST_ZNESEK$$', '$$TARIFA$$',
    '$$DDV$$', '$$VREDBREZDDV$$', '$$VREDNOST$$', '$$OPOMBA$$'
  ]);
end;

procedure KreirajListoPoljRezervacijeStoritve;
begin
  DodajPoljaVListo(TPoljaRezervacijeStoritveList, [
    '$$STORITEV$$', '$$DATUM$$', '$$DNI$$', '$$TARIFA$$',
    '$$DDV$$', '$$KOLICINA$$', '$$POPUST$$', '$$CENA$$',
    '$$VREDNOST$$', '$$VREDBREZDDV$$', '$$TIP_PROSTOR_NAZIV$$', '$$OBRAT_NAZIV$$'
  ]);
end;

procedure KonvertirajHTMLmice(pPogodbaID, pMiceGlID, pPlacnikID,  pJS, pPredlogaAi: Integer; var html: WideString);
var
  i:Integer;
//  htmlPredlogaNastavitveList,
  htmlStoritveList, htmlUrnikList, htmlRezervacijeStoritveList, htmlDavcniPovzetekList, htmlPlacilaList: TMatchCollection;
//  tw: WideString;
//  mice_glave_lista, nastTag: string;
begin
//  // Osnovne nastavitve predloge
//  htmlPredlogaNastavitveList := NajdiHtmlMedKomentarjiList (html, '<!--ROS_PREDLOGA_NASTAVITVE_START-->', '<!--ROS_PREDLOGA_NASTAVITVE_END-->');
//  if Assigned(predlogaNastavitve_htmlFromList)
//    then predlogaNastavitve_htmlFromList.Clear
//    else predlogaNastavitve_htmlFromList := TStringList.Create();
//  for i := 0 to htmlPredlogaNastavitveList.Count - 1 do
//  begin
//    predlogaNastavitve_htmlFromList.Add(htmlPredlogaNastavitveList[i].Value);
//  end;
//  if predlogaNastavitve_htmlFromList.Count > 0 then
//  begin
//    // Preberemo nastavitve - Nastavitve predloge so lahko samo enkrat v predlogi  zato upoštevamo samo pvo nastavitev
//    nastTag := NajdiHtmlMedKomentarji (predlogaNastavitve_htmlFromList[0], '<!--ROS_PREDLOGA_NASTAVITVE_START-->', '<!--ROS_PREDLOGA_NASTAVITVE_END-->');
//    KreirajTabeloNastavitev(nastTag, '<!--ROS_PREDLOGA_NASTAVITVE_START-->{', '}<!--ROS_PREDLOGA_NASTAVITVE_END-->');
//    sett_doc_mice_prikazi_za_vse_glave :=  VrniNastavitev('PRIKAZI_ZA_VSE_MICE_GLAVE');
//    sett_doc_mice_prikazi_za_vse_glave_statusi := VrniNastavitev('PRIKAZI_ZA_VSE_MICE_GLAVE_STATUSI');
//  end;

  // Izloèimo ponavljajoèe se HTML bloke iz predloge
  IzluciBlokeHTML(html, '<!--ROS_MICE_URNIK_START-->', '<!--ROS_MICE_URNIK_END-->', urnik_htmlFromList);
  IzluciBlokeHTML(html, '<!--ROS_MICE_STORITVE_START-->', '<!--ROS_MICE_STORITVE_END-->', ponudba_htmlFromList);
  IzluciBlokeHTML(html, '<!--ROS_MICE_REZERVACIJE_STORITVE_START-->', '<!--ROS_MICE_REZERVACIJE_STORITVE_END-->', rezervacijePonudba_htmlFromList);
  IzluciBlokeHTML(html, '<!--ROS_DAVCNI_POVZETEK_START-->', '<!--ROS_DAVCNI_POVZETEK_END-->', davcni_povzetek_htmlFromList);
  IzluciBlokeHTML(html, '<!--ROS_PLACILA_START-->', '<!--ROS_PLACILA_END-->', placila_htmlFromList);

  // Reset seštevkov
  SUM_skupajMiceVrednostStor := 0;
  SUM_skupajMiceVrednostStorBrezDDV := 0;
  SUM_skupajMicePopust := 0;
  SUM_skupajMiceDDV := 0;
  SUM_skupajMicePlacano := 0;
  SUM_skupajMiceZnizanaVrednost := 0;
  SUM_skupajBivanjeVrednostStor := 0;
  SUM_skupajBivanjeVrednostStorBrezDDV := 0;
  SUM_skupajBivanjePopust := 0;
  SUM_skupajBivanjeDDV := 0;
  SUM_skupajBivanjePlacano := 0;
  SUM_skupajBivanjeZnizanaVrednost := 0;

  SUM_skupaj_zahtevano := 0;
  SUM_skupaj_placano := 0;

  // Priprava podatkov
  PripraviPodatkeMICE(pPogodbaID, pMiceGlID, pPlacnikID,  pJS, pPredlogaAi);

  if SUM_skupaj_zahtevano > 0  then SUM_skupaj_ostanek := SUM_skupaj_zahtevano - SUM_skupaj_placano;

  // Zamenjava variabilnih predlog in kod z podatki
  ZamenjajPoljaMICE (html,
                    VarArrayOf([{* $$300 *} IntToStr(pogodba_id),
                                {* $$301 *} pogodba_naziv,
                                {* $$302 *} FormatDateTime('dd.mm.yyyy', pog_velja_od),
                                {* $$303 *} FormatDateTime('dd.mm.yyyy', pog_velja_do),
                                {* $$304 *} FormatDateTime('dd.mm.yyyy', Date),
                                {* $$305 *} kontakt_naziv,
                                {* $$306 *} kontakt_email,
                                {* $$307 *} kontakt_telefon,
                                {* $$308 *} oseba_vnesel ,
                                {* $$309 *} oseba_email,

                                {* $$310 *} oseba_telefon,
                                {* $$311 *} partner_naziv,
                                {* $$312 *} partner_kontaktna_oseba,
                                {* $$313 *} partner_naslov,
                                {* $$314 *} partner_mesto,
                                {* $$315 *} partner_drzava,
                                {* $$316 *} placnik_naziv,
                                {* $$317 *} placnik_naslov,
                                {* $$318 *} placnik_mesto,
                                {* $$319 *} placnik_drzava,

                                {* $$320 *} mice_gl_naziv,
                                {* $$321 *} FormatDateTime('dd.mm.yyyy hh:nn', mice_gl_od),
                                {* $$322 *} FormatDateTime('dd.mm.yyyy hh:nn', mice_gl_do),
                                {* $$323 *} termin_dogodka,
                                {* $$324 *} delovni_nalog,
                                {* $$325 *} mice_gl_status_naziv,
                                {* $$326 *} FormatFloat('###,###,##0.00', SUM_skupajMiceVrednostStor + SUM_skupajMicePopust),
                                {* $$327 *} valuta_naziv,
                                {* $$328 *} st_oseb,
                                {* $$329 *} FormatFloat('###,###,##0.00', SUM_skupajBivanjeVrednostStor + SUM_skupajBivanjePopust),

                                {* $$330 *} FormatFloat('###,###,##0.00', (SUM_skupajMiceVrednostStor + SUM_skupajBivanjeVrednostStor + SUM_skupajMicePopust + SUM_skupajBivanjePopust)),
                                {* $$331 *} FormatDateTime('dd.mm.yyyy', mice_gl_od),
                                {* $$332 *} FormatDateTime('hh:nn', mice_gl_od),
                                {* $$333 *} FormatDateTime('dd.mm.yyyy', mice_gl_do),
                                {* $$334 *} FormatDateTime('hh:nn', mice_gl_do),
                                {* $$335 *} mice_gl_datum_opcije,
                                {* $$336 *} mice_gl_st_dogodka,
                                {* $$337 *} mice_gl_opomba,
                                {* $$338 *} opombe_na_pogodbi,
                                {* $$339 *} partner_davcna,

                                {* $$340 *} placnik_davcna,
                                {* $$341 *} opis_placila,
                                {* $$342 *} SUM_skupajMicePopust,
                                {* $$343 *} SUM_skupajBivanjePopust,
                                {* $$344 *} - (SUM_skupajMicePopust + SUM_skupajBivanjePopust),
                                {* $$345 *} (SUM_skupajMicePlacano + SUM_skupajBivanjePlacano),
                                {* $$346 *} destinacija_naziv,
                                {* $$347 *} destinacija_tekst,
                                {* $$348 *} partner_id,
                                {* $$349 *} placnik_id,

                                {* $$350 *} SklicZaMiceSufix_prm,
                                {* $$351 *} sklic_za_avans,
                                {* $$352 *} SUM_skupaj_zahtevano,
                                {* $$353 *} SUM_skupaj_placano,
                                {* $$354 *} SUM_skupaj_ostanek,
                                {* $$355 *} mice_gl_opomba2,
                                {* $$356 *} oseba_nosilec_pog,
                                {* $$357 *} oseba_nosilec_pog_email,
                                {* $$358 *} oseba_nosilec_pog_telefon

                               ])
                    );
end;

procedure NaloziOsnovnePodatkeMICE(pPogodbaID, pMiceGlID, pPlacnikID, pJS, pPredlogaAi: Integer;
  qryWork: TdmSQL; out tipPredloge, Firma_id, Destinacija_id, plac_id: Integer);
var
  part_id: Integer;
  Naz_rac, Naz_rez, tempString: WideString;
begin
  tipPredloge := 0;
  // Podatki iz predloge
  qryWork.Query('SELECT TIP FROM REZERV_DOK_PREDLOGA WHERE REZERV_DOK_PREDLOGA_AI = ' + IntToStr(pPredlogaAi), 'dbRecepc');
  if not qryWork.Prazno then
  begin
    tipPredloge := qryWork.SQL.Fields[0].AsInteger;
  end;
  qryWork.SQL.Close;


  // Valuta
  UnitListeRec.NazivValute(DefValuta_prm, valuta_naziv);

  // Pogodba
  pogodba_id := 0;
  pogodba_naziv := '';
  pog_velja_od := NullDate;
  pog_velja_do := NullDate;
  part_id := 0;
  partner_naziv := '';
  plac_id := 0;
  placnik_naziv := '';
  Firma_id := 0;
  oseba_nosilec_pog := '';
  oseba_nosilec_pog_email := '';
  oseba_nosilec_pog_telefon := '';

  qryWork.Query('SELECT PG.*, PA.NAZIV AS PARTNER_NAZIV, PL.NAZIV AS PLACNIK_NAZIV, DE.FIRMA, DE.NAZIV AS DESTINACIJA_NAZIV, ' +
                      ' OS.NAZIV AS NOSILEC_NAZIV, OS.EMAIL AS NOSILEC_EMAIL, OS.TEL AS NOSILEC_TEL ' +
              'FROM POGODBA PG ' +
              'LEFT JOIN PARTNER PA ON PG.POG_PARTNER_ID = PA.PARTNER_ID ' +
              'LEFT JOIN PARTNER PL ON PG.NAR_PARTNER_ID = PL.PARTNER_ID ' +
              'LEFT JOIN DESTINACIJE DE ON PG.OCE_STRM_ID = DE.DESTINACIJA_ID ' +
              'LEFT JOIN OSEBJE OS ON PG.OSEBA_ID = OS.OSEBA_ID ' +
              'WHERE PG.POGODBA_ID = ' + IntToStr(pPogodbaID), 'dbRecepc');
  if not qryWork.Prazno then
  begin
    pogodba_id := qryWork.SQL.FieldByName('POGODBA_ID').AsInteger;
    pogodba_naziv := qryWork.SQL.FieldByName('KON_OSEBA').AsString;
    pog_velja_od := qryWork.SQL.FieldByName('DAT_VELJ_OD').AsDateTime;
    pog_velja_do := qryWork.SQL.FieldByName('DAT_VELJ_DO').AsDateTime;

    // Zapišemo parterja iz pogodbe - lahko se pozneje prepiše z mice_gl partnerjem
    part_id := qryWork.SQL.FieldByName('POG_PARTNER_ID').AsInteger;
    partner_naziv := qryWork.SQL.FieldByName('PARTNER_NAZIV').AsString;
    plac_id := qryWork.SQL.FieldByName('NAR_PARTNER_ID').AsInteger;
    placnik_naziv := qryWork.SQL.FieldByName('PLACNIK_NAZIV').AsString;
    //Firma_id := dmSQL.SQL.FieldByName('OCE_STRM_ID').AsInteger;    // OCE_STRM_ID vrne številko destinacije. To ni firma
    if qryWork.SQL.FieldByName('FIRMA').AsString <> ''
      then Firma_id := StrToIntDef(qryWork.SQL.FieldByName('FIRMA').AsString,0);
    Destinacija_id := qryWork.SQL.FieldByName('OCE_STRM_ID').AsInteger;

    // To  se spodaj povozi z prevodom èe obstaja
    destinacija_naziv := qryWork.SQL.FieldByName('DESTINACIJA_NAZIV').AsString;

    oseba_nosilec_pog := qryWork.SQL.FieldByName('NOSILEC_NAZIV').AsString;
    oseba_nosilec_pog_email := qryWork.SQL.FieldByName('NOSILEC_EMAIL').AsString;
    oseba_nosilec_pog_telefon := qryWork.SQL.FieldByName('NOSILEC_TEL').AsString;

  end;
  qryWork.SQL.Close;

  // Opombe na pogodbi
  opombe_na_pogodbi := '';

  qryWork.Query('SELECT OPOMBA FROM HIS_OPOMBE WHERE IZVOR_ID = 2 AND ID = ' + IntToStr(pPogodbaID) + ' ORDER BY DATUM_VPISA DESC', 'dbRecepc');
  if not qryWork.Prazno then
  begin
    while not qryWork.SQL.Eof do
    begin
      if opombe_na_pogodbi <> '' then opombe_na_pogodbi := opombe_na_pogodbi + '<br>';
      opombe_na_pogodbi := opombe_na_pogodbi + qryWork.SQL.Fields[0].AsString;
      qryWork.SQL.Next;
    end;
  end;

  // MICE_GL
  mice_gl_st_dogodka := '';
  mice_gl_naziv := '';
  mice_gl_od := NullDate;
  mice_gl_do := NullDate;
  oseba_vnesel := '';
  oseba_email := '';
  oseba_telefon := '';
  kontakt_naziv := '';;
  kontakt_email := '';
  kontakt_telefon := '';
  st_oseb := '';
  mice_gl_jezik_sk := pJS;  // Slo
  delovni_nalog := '';
  mice_gl_status_naziv := '';
  termin_dogodka := '';
  mice_gl_datum_opcije := '';

  qryWork.Query('SELECT GL.*, PA.NAZIV AS PARTNER_NAZIV, PL.NAZIV AS PLACNIK_NAZIV, OS.NAZIV AS OSEBA_NAZIV, OS.EMAIL AS OSEBA_EMAIL, OS.TEL AS OSEBA_TELEFON, DN.DN_ID AS DN_DN_ID ' +
              'FROM MICE_GL GL ' +
              'LEFT JOIN PARTNER PA ON GL.PARTNER_ID = PA.PARTNER_ID ' +
              'LEFT JOIN PARTNER PL ON GL.PLACNIK_ID = PL.PARTNER_ID ' +
              'LEFT JOIN OSEBJE OS ON GL.OSEBA_ID = OS.OSEBA_ID ' +
              'LEFT JOIN DN_GL DN ON GL.DN_ID = DN.DN_AI ' +
              'WHERE GL.MICEGL_AI = ' + IntToStr(pMiceGlID), 'dbRecepc');
  if not qryWork.Prazno then
  begin
    mice_gl_st_dogodka := qryWork.SQL.FieldByName('MICEGL_AI').AsString;
    mice_gl_naziv := qryWork.SQL.FieldByName('NAZIV').AsString;
    mice_gl_od := qryWork.SQL.FieldByName('DATUM_URA_OD').AsDateTime;
    mice_gl_do := qryWork.SQL.FieldByName('DATUM_URA_DO').AsDateTime;
    oseba_vnesel := qryWork.SQL.FieldByName('OSEBA_NAZIV').AsString;
    oseba_email := qryWork.SQL.FieldByName('OSEBA_EMAIL').AsString;
    oseba_telefon := qryWork.SQL.FieldByName('OSEBA_TELEFON').AsString;
    kontakt_naziv := qryWork.SQL.FieldByName('KON_OSEBA').AsString;
    kontakt_email := qryWork.SQL.FieldByName('KON_EMAIL').AsString;
    kontakt_telefon := qryWork.SQL.FieldByName('KON_TEL').AsString;
    if qryWork.SQL.FieldByName('ST_OSEB').AsInteger > 0
      then st_oseb := qryWork.SQL.FieldByName('ST_OSEB').AsString;
    // Èe sluèajno ni bila posredovana JS jo vzami iz glave
    if mice_gl_jezik_sk = 0 then mice_gl_jezik_sk := qryWork.SQL.FieldByName('JEZIKOVNA_SKUPINA').AsInteger;

    delovni_nalog := qryWork.SQL.FieldByName('DN_DN_ID').AsString;

    case qryWork.SQL.FieldByName('STATUS').AsInteger of
      1: mice_gl_status_naziv := 'Ponudba';
      2: mice_gl_status_naziv := 'V èakanju';
      3: mice_gl_status_naziv := 'Potrjena';
      4: mice_gl_status_naziv := 'Stornirano';
    end;

    // Termin je zapis v obliki dd.mm.yyyy hh:nn - hh:nn èe gre za enodnevni dogodek drugaèe pa dd.mm.yyyy hh:nn - dd.mm.yyyy hh:nn
    if FormatDateTime('dd.mm.yyyy', qryWork.SQL.FieldByName('DATUM_URA_OD').AsDateTime) = FormatDateTime('dd.mm.yyyy', qryWork.SQL.FieldByName('DATUM_URA_DO').AsDateTime) then
    begin
      termin_dogodka := FormatDateTime('dd.mm.yyyy hh:nn', qryWork.SQL.FieldByName('DATUM_URA_OD').AsDateTime) + ' - ' +
                        FormatDateTime('hh:nn', qryWork.SQL.FieldByName('DATUM_URA_DO').AsDateTime);
    end else
    begin
      termin_dogodka := FormatDateTime('dd.mm.yyyy hh:nn', qryWork.SQL.FieldByName('DATUM_URA_OD').AsDateTime) + ' - ' +
                        FormatDateTime('dd.mm.yyyy hh:nn', qryWork.SQL.FieldByName('DATUM_URA_DO').AsDateTime);
    end;

    if (qryWork.SQL.FieldByName('DATUM_OPCIJE').AsString <> '')
      then mice_gl_datum_opcije := FormatDateTime('dd.mm.yyyy', qryWork.SQL.FieldByName('DATUM_OPCIJE').AsDateTime);

    // Zapišemo parterja iz MICE_GL, èe je vnešen
    if qryWork.SQL.FieldByName('PARTNER_ID').AsInteger > 0 then
    begin
      part_id := qryWork.SQL.FieldByName('PARTNER_ID').AsInteger;
      partner_naziv := qryWork.SQL.FieldByName('PARTNER_NAZIV').AsString;
    end;
    if qryWork.SQL.FieldByName('PLACNIK_ID').AsInteger > 0 then
    begin
      plac_id := qryWork.SQL.FieldByName('PLACNIK_ID').AsInteger;
      placnik_naziv := qryWork.SQL.FieldByName('PLACNIK_NAZIV').AsString;
    end;

    mice_gl_opomba := qryWork.SQL.FieldByName('OPOMBA').AsString;
    mice_gl_opomba2 := qryWork.SQL.FieldByName('OPOMBA2').AsString;
  end;

  // Preveden Naziv in tekst destinacije je tukaj ker tukaj bi morali imeti vse podatke (jezik, firma, destinacija_id...)
//  destinacija_naziv := '';  // Neprevedeno dobim v delu pogodbe zato tukaj ni reset

  PodajTujeNaziveStoritve(Firma_id, mice_gl_jezik_sk, 87, Destinacija_id, Naz_rac, Naz_rez);
  if Naz_rez<>'' then
    destinacija_naziv := Naz_rez
  else if Naz_rac<>'' then
    destinacija_naziv := Naz_rac;
  // Èe ni ne neziva ne prevoda
  if destinacija_naziv = '' then destinacija_naziv := 'Vse destinacije';

  destinacija_tekst := '';
  tempString := '';
  PodajTujeNaziveInOpis(Firma_id, mice_gl_jezik_sk, 87, Destinacija_id, Naz_rez, tempString);
  if tempString <> '' then destinacija_tekst := tempString;

  // Partner za podatke na dokumentu. Iz MICE_GL èe obstaja drugaèe pa iz POGODBE
  partner_id := 0;
  partner_kontaktna_oseba := '';
  partner_naslov := '';
  partner_mesto := '';
  partner_drzava := '';
  partner_davcna := '';
  qryWork.Query('SELECT PARTNER.*, DRZAVA.NAZIV AS DRZAVA_NAZIV FROM PARTNER LEFT JOIN DRZAVA ON PARTNER.DRZAVA_ID = DRZAVA.DRZAVA_ID WHERE PARTNER_ID = ' + IntToStr(part_id), 'dbRecepc');
  if not qryWork.Prazno then
  begin
    partner_id := part_id;
    partner_naziv := qryWork.SQL.FieldByName('NAZIV').AsString;
    partner_kontaktna_oseba := qryWork.SQL.FieldByName('KON_OSEBA').AsString;
    partner_naslov := qryWork.SQL.FieldByName('NAS_ULICA').AsString;
    partner_mesto := qryWork.SQL.FieldByName('POSTA_ID').AsString + ' ' + qryWork.SQL.FieldByName('NAZIVPOSTA').AsString;
    partner_drzava := qryWork.SQL.FieldByName('DRZAVA_NAZIV').AsString;
    partner_davcna := qryWork.SQL.FieldByName('DAVCNAST').AsString;
  end;

  // Èe imamo podanega plaènika uporabimo tega za katerega pripravljamo ponudbo
  if pPlacnikID > 0 then plac_id := pPlacnikID;

  sklic_za_avans := 'SI00 ' + mice_gl_st_dogodka + '-' + IntToStr(plac_id) + SklicZaMiceSufix_prm;

  // Plaènik za podatke na dokumentu. Iz MICE_GL èe obstaja drugaèe pa iz POGODBE
  placnik_id := 0;
  placnik_naslov := '';
  placnik_mesto := '';
  placnik_drzava := '';
  placnik_davcna := '';
  qryWork.Query('SELECT PARTNER.*, DRZAVA.NAZIV AS DRZAVA_NAZIV FROM PARTNER LEFT JOIN DRZAVA ON PARTNER.DRZAVA_ID = DRZAVA.DRZAVA_ID WHERE PARTNER_ID = ' + IntToStr(plac_id), 'dbRecepc');
  if not qryWork.Prazno then
  begin
    placnik_id := plac_id;
    placnik_naziv := qryWork.SQL.FieldByName('NAZIV').AsString;
    placnik_naslov := qryWork.SQL.FieldByName('NAS_ULICA').AsString;
    placnik_mesto := qryWork.SQL.FieldByName('POSTA_ID').AsString + ' ' + qryWork.SQL.FieldByName('NAZIVPOSTA').AsString;
    placnik_drzava := qryWork.SQL.FieldByName('DRZAVA_NAZIV').AsString;
    placnik_davcna := qryWork.SQL.FieldByName('DAVCNAST').AsString;
  end;

  // Preverimo, èe imamo kontaktne podatke in jih tudi èe je izbran plaènik
  if pPlacnikID > 0 then
  begin
    qryWork.Query('SELECT * FROM MICE_GL_PLACNIKI WHERE MICEGL_AI = ' + IntToStr(pMiceGlID) + ' AND PLACNIK_ID = ' + IntToStr(pPlacnikID), 'dbRecepc');
    if not qryWork.Prazno then
    begin
      if qryWork.SQL.FieldByName('KON_OSEBA').AsString <> '' then kontakt_naziv := qryWork.SQL.FieldByName('KON_OSEBA').AsString;
      if qryWork.SQL.FieldByName('KON_EMAIL').AsString <> '' then kontakt_email := qryWork.SQL.FieldByName('KON_EMAIL').AsString;
      if qryWork.SQL.FieldByName('KON_TEL').AsString <> '' then kontakt_telefon := qryWork.SQL.FieldByName('KON_TEL').AsString;
    end;
  end;
end;

procedure PripraviMiceStoritve(pMiceGlID, pPlacnikID, tipPredloge, Firma_id: Integer; var qryWork: TdmSQL);
var
  i, j, zap, lastGroupByID: Integer;
  templ, nastTag, skupajTag, groupHeader, groupFooter, grpHeadHtml: WideString;
  sqlStoritveTemplete, sql1, sql2, sql3, sqlSort: string;
  nastTip, nastZdruzi, nastIzlociIzSestevka, nastSort, nastIzlociZCenoNic: string;
  nastSortList: TStringList;
  isGrpBy: Boolean;
  Naz_rac, Naz_rez, NazivStor: WideString;
  loc_skupajMiceVrednostStor, loc_skupajMiceVrednostStorBrezDDV, loc_skupajMicePopust, loc_skupajMiceDDV, loc_skupajMicePlacano: Double;
begin
  nastSortList := nil;
  try
  // MICE storitve
  if Assigned(ponudba_htmlToList)
    then ponudba_htmlToList.Clear
    else ponudba_htmlToList := TStringList.Create();
  if (ponudba_htmlFromList.Count > 0) then
  begin
    KreirajListoPoljMiceStoritve;
    for i := 0  to ponudba_htmlFromList.Count - 1 do
    begin
      // Dobimo template za en group na zaèetku, da lahko poišèemo nastavitve
      templ := ponudba_htmlFromList[i]; // storitevHTML_templateGrp.Item[i].Value;

      // Preberemo nastavitve
      nastTag := NajdiHtmlMedKomentarji (templ, '<!--ROS_MICE_STORITVE_NASTAVITVE_START-->', '<!--ROS_MICE_STORITVE_NASTAVITVE_END-->');
      KreirajTabeloNastavitev(nastTag, '<!--ROS_MICE_STORITVE_NASTAVITVE_START-->{', '}<!--ROS_MICE_STORITVE_NASTAVITVE_END-->');

      nastTip := VrniNastavitev('FILTER_TIP_STORITVE');
      nastZdruzi :=  VrniNastavitev('ZDRUZI_STORITVE');
      nastIzlociIzSestevka := VrniNastavitev('IZLOCI_IZ_SESTEVKA');
      nastIzlociZCenoNic := VrniNastavitev('IZLOCI_Z_CENO_NIC');
      nastSort := VrniNastavitev('SORT');

      // Poišèemo skupno vrstico, ki se ne ponovi
      skupajTag := NajdiHtmlMedKomentarji (templ, '<!--ROS_MICE_STORITVE_NOGA_START-->', '<!--ROS_MICE_STORITVE_NOGA_END-->');

      // Grupiranje po tipu storitve za naslov nad tipom
      groupHeader := '';
      groupHeader := NajdiHtmlMedKomentarji (templ, '<!--ROS_MICE_STORITVE_GROUPBY_TIP_HEADER_START-->', '<!--ROS_MICE_STORITVE_GROUPBY_TIP_HEADER_END-->');

      isGrpBy := (groupHeader <> '');
      lastGroupByID := 0;
//      zapTip := 0;

      // Pripravimo polje za nastavitvami sortiranja v takem vrstnem redu kot je vnešeno
      if nastSort <> '' then
      begin
        if Assigned(nastSortList)
          then nastSortList.Clear
          else nastSortList := TStringList.Create;
        Split(',', Trim(nastSort), nastSortList);
      end
      else if Assigned(nastSortList) then
        nastSortList.Clear;

      // Èe gre za grupiranje po tipu potem mora sort na prvem mesti vsebovati TIP_STORITVE_SORT_ASC, TIP_STORITVE_SORT_DESC, TIP_STORITVE_ID_ASC ali TIP_STORITVE_ID_DESC
      // Èe tega ni seznam preoblikujemo tako da bo ustrezal
      if isGrpBy then
      begin
        if not Assigned(nastSortList) then nastSortList := TStringList.Create;
        if nastSortList.Count = 0 then
        begin
          nastSortList.Add('TIP_STORITVE_SORT_ASC');
          nastSortList.Add('TIP_STORITVE_ID_ASC');
        end;
      end;

      PoisciPoljaMiceStoritveIzHTML(templ);
      // Èe ni nastavljenega nobenega polja preskoèimo
      if not JeVsajEnoPoljeMiceStoritveUporabljeno then
      begin
        ponudba_htmlToList.Add('');
        Continue;
      end;

      if nastZdruzi = '1' then
      begin
        // Sortiranje liste po poziciji v htmlju
        TPoljaMiceStoritveList.Sort(TComparer<TPolja>.Construct(  function(const Left, Right: TPolja): Integer
                                                              begin
                                                                if Left.Pozicija < Right.Pozicija then
                                                                  Result := -1
                                                                else if Left.Pozicija > Right.Pozicija then
                                                                  Result := 1
                                                                else
                                                                  Result := 0;
                                                              end));

        sql1 := 'SELECT MICE_VR.MICE_VIR_ID, MICE_VR.MICE_TIP_ID, SUM(MICE_VR.KOLICINA) AS KOLICINA, MICE_VR.CENA, SUM(MICE_VR.POPUST_ZNESEK) AS POPUST_ZNESEK, SUM(MICE_VR.ZNESEK) AS ZNESEK';
        sql2 := '';
        sql3 := 'GROUP BY MICE_VR.MICE_VIR_ID, MICE_VR.MICE_TIP_ID, MICE_VR.CENA';

        // Dodajanje polj, èe so v HTMLju
        for j := 0 to TPoljaMiceStoritveList.Count - 1 do
        begin
          // To rabim vedno da lahko ugotvim ali gre za prostor
          if j = 0 then
          begin
            sql1 := sql1 + ', MICE_TIP.NAZIV AS MICE_TIP_NAZIV, MICE_TIP.TIP AS MICE_TIP_TIP, MICE_VR.NAZIV, MICE_VIR.NAZIV AS MICE_VIR_NAZIV ';
            sql2 := sql2 + ' LEFT JOIN MICE_TIP ON MICE_VR.MICE_TIP_ID = MICE_TIP.MICE_TIP_ID ';
            sql2 := sql2 + ' LEFT JOIN MICE_VIR ON MICE_VIR.MICE_VIR_ID = MICE_VR.MICE_VIR_ID ';
            sql3 := sql3 + ', MICE_TIP.NAZIV, MICE_TIP.TIP, MICE_VR.NAZIV, MICE_VIR.NAZIV ';
            sql1 := sql1 + ', MICE_VR.DATUM_URA_OD';
            sql3 := sql3 + ', MICE_VR.DATUM_URA_OD';
            sql1 := sql1 + ', MICE_VR.DATUM_URA_DO';
            sql3 := sql3 + ', MICE_VR.DATUM_URA_DO'
          end;

          if TPoljaMiceStoritveList[j].Uporabljeno = False then Continue;

          if (TPoljaMiceStoritveList[j].NazivPolja = '$$TIP_POSTAVITVE$$') then
          begin
            sql1 := sql1 + ', MICE_VR.TIP_POSTAVITVE';
            sql3 := sql3 + ', MICE_VR.TIP_POSTAVITVE';
          end;
          if (TPoljaMiceStoritveList[j].NazivPolja = '$$POPUST_PROC$$') then
          begin
            sql1 := sql1 + ', MICE_VR.POPUST_PROCENT';
            sql3 := sql3 + ', MICE_VR.POPUST_PROCENT';
          end;
          if (TPoljaMiceStoritveList[j].NazivPolja = '$$LOKACIJA$$') then
          begin
            sql1 := sql1 + ', MICE_LOKACIJA.NAZIV AS MICE_LOKACIJA_NAZIV';
            sql2 := sql2 + ' LEFT JOIN MICE_LOKACIJA ON MICE_VR.MICE_LOKACIJA_ID = MICE_LOKACIJA.MICE_LOKACIJA_ID ';
            sql3 := sql3 + ', MICE_LOKACIJA.NAZIV';
          end;
          if (TPoljaMiceStoritveList[j].NazivPolja = '$$PARTNER_NAZIV$$') or (TPoljaMiceStoritveList[j].NazivPolja = '$$PARTNER_ID$$') then
          begin
            sql1 := sql1 + ', PARTNER.PARTNER_ID, PARTNER.NAZIV AS PARTNER_NAZIV';
            sql2 := sql2 + ' LEFT JOIN PARTNER ON MICE_VR.PARTNER_ID = PARTNER.PARTNER_ID ';
            sql3 := sql3 + ', PARTNER.PARTNER_ID, PARTNER.NAZIV';
          end;
          if (TPoljaMiceStoritveList[j].NazivPolja = '$$PARTNER_NAZIV$$') or (TPoljaMiceStoritveList[j].NazivPolja = '$$PARTNER_ID$$') then
          begin
            sql1 := sql1 + ', MICE_VR.PLACNIK_ID, PL.NAZIV AS PLACNIK_NAZIV';
            sql2 := sql2 + ' LEFT JOIN PARTNER PL ON MICE_VR.PLACNIK_ID = PL.PARTNER_ID ';
            sql3 := sql3 + ', MICE_VR.PLACNIK_ID, PL.NAZIV';
          end;
          if (TPoljaMiceStoritveList[j].NazivPolja = '$$PARTNER_NAZIV$$') or (TPoljaMiceStoritveList[j].NazivPolja = '$$PARTNER_ID$$') then
          begin
            sql1 := sql1 + ', MICE_VR.PLACNIK_ID, PL.NAZIV AS PLACNIK_NAZIV';
            sql2 := sql2 + ' LEFT JOIN PARTNER PL ON MICE_VR.PLACNIK_ID = PL.PARTNER_ID ';
            sql3 := sql3 + ', MICE_VR.PLACNIK_ID, PL.NAZIV';
          end;
        end;

        sql1 := sql1 + ', MICE_VR.TARIFA_ID, TR.NAZIV AS TARIFA_NAZIV, TR.DAVEK_PROC ';
        sql2 := sql2 + ' LEFT JOIN TARIFA TR ON MICE_VR.TARIFA_ID = TR.TARIFA_ID ';
        sql3 := sql3 + ', MICE_VR.TARIFA_ID, TR.NAZIV, TR.DAVEK_PROC ';

        sqlStoritveTemplete := sql1 + ' FROM MICE_VR ';
        sqlStoritveTemplete := sqlStoritveTemplete + sql2;
        sqlStoritveTemplete := sqlStoritveTemplete + ' WHERE MICE_VR.MICEGL_AI = ' + IntToStr(pMiceGlID) + ' AND COALESCE(MICE_VR.V_UPORABI,0) = 1 ';
        // Èe gre za ponudbo omejimo glede na nastavitev na storitvi
        if tipPredloge = 14 then
        begin
          sqlStoritveTemplete := sqlStoritveTemplete + ' AND COALESCE(MICE_VR.PONUDBA_DANE,0) = 1 ';
        end;
        if nastTip <> '' then sqlStoritveTemplete := sqlStoritveTemplete +  ' AND MICE_VR.MICE_TIP_ID IN (' + nastTip + ') ';
        // Toèno doloèen plaènik
        if pPlacnikID > 0 then sqlStoritveTemplete := sqlStoritveTemplete +  ' AND MICE_VR.PLACNIK_ID = ' + IntToStr(pPlacnikID) + ' ';


        sqlStoritveTemplete := sqlStoritveTemplete + sql3; // + ' ORDER BY MICE_VR.DATUM_URA_OD';

        // Izloèimo tiste z ceno 0 - HAVING  - MORA BITI ZA GOUP BY
        if nastIzlociZCenoNic = '1' then sqlStoritveTemplete := sqlStoritveTemplete +  'HAVING SUM(MICE_VR.ZNESEK) <> 0 ';

      end else
      begin
        sqlStoritveTemplete := 'SELECT MV.*, PA.NAZIV AS PARTNER_NAZIV, PL.NAZIV AS PLACNIK_NAZIV, TP.NAZIV AS MICE_TIP_NAZIV, LO.NAZIV AS MICE_LOKACIJA_NAZIV, TP.TIP AS MICE_TIP_TIP, TR.NAZIV AS TARIFA_NAZIV, TR.DAVEK_PROC, MVR.NAZIV AS MICE_VIR_NAZIV '+
                                'FROM MICE_VR MV ' +
                                'LEFT JOIN MICE_VIR MVR ON MVR.MICE_VIR_ID = MV.MICE_VIR_ID ' +
                                'LEFT JOIN PARTNER PA ON MV.PARTNER_ID = PA.PARTNER_ID ' +
                                'LEFT JOIN PARTNER PL ON MV.PLACNIK_ID = PL.PARTNER_ID ' +
                                'LEFT JOIN MICE_TIP TP ON MV.MICE_TIP_ID = TP.MICE_TIP_ID ' +
                                'LEFT JOIN MICE_LOKACIJA LO ON MV.MICE_LOKACIJA_ID = LO.MICE_LOKACIJA_ID ' +
                                'LEFT JOIN TARIFA TR ON MV.TARIFA_ID = TR.TARIFA_ID ' +
                                'WHERE MV.MICEGL_AI = ' + IntToStr(pMiceGlID) + ' AND COALESCE(MV.V_UPORABI,0) = 1 ';
        // Èe gre za ponudbo omejimo glede na nastavitev na storitvi
        if tipPredloge = 14 then
        begin
          sqlStoritveTemplete := sqlStoritveTemplete + ' AND COALESCE(MV.PONUDBA_DANE,0) = 1 ';
        end;
        // Vklopljen je filter po tipu
        if nastTip <> '' then  sqlStoritveTemplete := sqlStoritveTemplete +  ' AND MV.MICE_TIP_ID IN (' + nastTip + ') ';
        // Toèno doloèen plaènik
        if pPlacnikID > 0 then sqlStoritveTemplete := sqlStoritveTemplete +  ' AND MV.PLACNIK_ID = ' + IntToStr(pPlacnikID);
        // Izloèimo tiste z ceno 0
        if nastIzlociZCenoNic = '1' then sqlStoritveTemplete := sqlStoritveTemplete +  ' AND MV.ZNESEK <> 0 ';

        sqlSort := '';
        if Assigned(nastSortList) and (nastSortList.Count > 0) then
        begin
          for j := 0 to nastSortList.Count -1 do
          begin
            if nastSortList[j] = 'TIP_STORITVE_SORT_ASC' then sqlSort := DodajVejicoNaZacetek(sqlSort, 'TP.SORT')
            else if nastSortList[j] = 'TIP_STORITVE_SORT_DESC' then sqlSort := DodajVejicoNaZacetek(sqlSort, 'TP.SORT DESC')
            else if nastSortList[j] = 'TIP_STORITVE_ID_ASC' then sqlSort := DodajVejicoNaZacetek(sqlSort, 'TP.MICE_TIP_ID')
            else if nastSortList[j] = 'TIP_STORITVE_ID_DESC' then sqlSort := DodajVejicoNaZacetek(sqlSort, 'TP.MICE_TIP_ID DESC')
            else if nastSortList[j] = 'STORITVE_SORT_ASC' then sqlSort := DodajVejicoNaZacetek(sqlSort, 'MVR.SORT')
            else if nastSortList[j] = 'STORITVE_SORT_DESC' then sqlSort := DodajVejicoNaZacetek(sqlSort, 'MVR.SORT DESC')
            else if nastSortList[j] = 'DATUM_URA_OD_ASC' then sqlSort := DodajVejicoNaZacetek(sqlSort, 'MV.DATUM_URA_OD')
            else if nastSortList[j] = 'DATUM_URA_OD_DESC' then sqlSort := DodajVejicoNaZacetek(sqlSort, 'MV.DATUM_URA_OD DESC');
          end;
        end;
        sqlSort := DodajVejicoNaZacetek(sqlSort, 'MVR.SORT');
        if sqlSort <> '' then sqlStoritveTemplete := sqlStoritveTemplete + ' ORDER BY ' + sqlSort;
      end;

      if not Assigned(qryWork) then qryWork := TdmSQL.Create(nil);
      qryWork.Query(sqlStoritveTemplete, 'dbRecepc');

      loc_skupajMiceVrednostStor := 0;
      loc_skupajMiceVrednostStorBrezDDV := 0;
      loc_skupajMicePopust := 0;
//      loc_skupajMiceOsnovaDDV := 0;
      loc_skupajMiceDDV := 0;
      loc_skupajMicePlacano := 0; // Tega še nimamo

      ponudba_html := '';
      if not qryWork.Prazno then
      begin
        zap := 0;


        while not qryWork.SQL.Eof do
        begin

          templ := ponudba_htmlFromList[i];

          Inc(zap);

          // Èišèenje komentarjev, nastavitev in skupne vrstice
          StrFunc.ReplaceWide(templ,'<!--ROS_MICE_STORITVE_START-->', '', false);
          StrFunc.ReplaceWide(templ,'<!--ROS_MICE_STORITVE_END-->', '', false);
          StrFunc.ReplaceWide(templ,nastTag, '', false);
          StrFunc.ReplaceWide(templ,skupajTag, '', false);

          if isGrpBy then StrFunc.ReplaceWide(templ, groupHeader, '', false);

          // Glava po tipu storitve - na vrhu enega tipa izpiše neko naslovno vratico
          if isGrpBy and
             (lastGroupByID <> qryWork.SQL.FieldByName('MICE_TIP_ID').AsInteger) then
          begin
//            zapTip := 1;
            lastGroupByID := qryWork.SQL.FieldByName('MICE_TIP_ID').AsInteger;

            grpHeadHtml := groupHeader;
            StrFunc.ReplaceWide(grpHeadHtml,'<!--ROS_MICE_STORITVE_GROUPBY_TIP_HEADER_START-->', '', false);
            StrFunc.ReplaceWide(grpHeadHtml,'<!--ROS_MICE_STORITVE_GROUPBY_TIP_HEADER_END-->', '', false);

            StrFunc.ReplaceWide(grpHeadHtml,'$$NAZIV_TIPA_STORITVE$$', qryWork.SQL.FieldByName('MICE_TIP_NAZIV').AsString, false);
            ponudba_html := ponudba_html + grpHeadHtml;
          end;

          // zamenjava
          StrFunc.ReplaceWide(templ,'$$ZAP_ST$$', IntToStr(zap) + '.', false);
          // $$OPIS_STORITVE$$
          if qryWork.SQL.FindField('NAZIV') <> nil then
          begin
            // Prevod naziva opisa storitve samo èe je enako kot naziv v viru
            Naz_rez := '';
            if qryWork.SQL.FindField('NAZIV').AsString = qryWork.SQL.FieldByName('MICE_VIR_NAZIV').AsString then
            begin
              PodajTujeNaziveStoritve(Firma_id, mice_gl_jezik_sk, 70 (* Prevodi storitev *), qryWork.SQL.FieldByName('MICE_VIR_ID').AsInteger, Naz_rac, Naz_rez);
            end;
            if Naz_rez <> ''
              then StrFunc.ReplaceWide(templ,'$$OPIS_STORITVE$$', Naz_rez, false)
              else StrFunc.ReplaceWide(templ,'$$OPIS_STORITVE$$', qryWork.SQL.FieldByName('NAZIV').AsString, false);
          end;
          // $$NAZIV_STORITVE$$ iz vira
          if qryWork.SQL.FindField('MICE_VIR_NAZIV') <> nil then
          begin
            // Prevod naziva storitve
            PodajTujeNaziveStoritve(Firma_id, mice_gl_jezik_sk, 70 (* Prevodi storitev *), qryWork.SQL.FieldByName('MICE_VIR_ID').AsInteger, Naz_rac, Naz_rez);
            if Naz_rez <> ''
              then StrFunc.ReplaceWide(templ,'$$NAZIV_STORITVE$$', Naz_rez, false)
              else StrFunc.ReplaceWide(templ,'$$NAZIV_STORITVE$$', qryWork.SQL.FieldByName('MICE_VIR_NAZIV').AsString, false);
          end;
          if qryWork.SQL.FindField('STEVILO') <> nil then
          begin
            if qryWork.SQL.FindField('STEVILO').AsInteger = 0
              then StrFunc.ReplaceWide(templ,'$$STEVILO$$', '', false)
              else StrFunc.ReplaceWide(templ,'$$STEVILO$$', qryWork.SQL.FieldByName('STEVILO').AsString, false)
          end;

          if qryWork.SQL.FindField('MICE_TIP_NAZIV') <> nil then StrFunc.ReplaceWide(templ,'$$TIP_STORITVE$$', qryWork.SQL.FieldByName('MICE_TIP_NAZIV').AsString, false);
          if qryWork.SQL.FindField('MICE_LOKACIJA_NAZIV') <> nil then StrFunc.ReplaceWide(templ,'$$LOKACIJA$$', qryWork.SQL.FieldByName('MICE_LOKACIJA_NAZIV').AsString, false);
          if qryWork.SQL.FindField('DATUM_URA_OD') <> nil then StrFunc.ReplaceWide(templ,'$$STORITEV_DATUM_URA_OD$$', FormatDateTime('dd.mm.yyyy hh:nn',qryWork.SQL.FieldByName('DATUM_URA_OD').AsDateTime), false);
          if qryWork.SQL.FindField('DATUM_URA_DO') <> nil then StrFunc.ReplaceWide(templ,'$$STORITEV_DATUM_URA_DO$$', FormatDateTime('dd.mm.yyyy hh:nn',qryWork.SQL.FieldByName('DATUM_URA_DO').AsDateTime), false);
          if (qryWork.SQL.FindField('DATUM_URA_OD') <> nil) and (qryWork.SQL.FindField('DATUM_URA_DO') <> nil) then
          begin
            if FormatDateTime('dd.mm.yyyy',qryWork.SQL.FieldByName('DATUM_URA_OD').AsDateTime) = FormatDateTime('dd.mm.yyyy',qryWork.SQL.FieldByName('DATUM_URA_DO').AsDateTime)
            then StrFunc.ReplaceWide(templ,'$$TERMIN$$', FormatDateTime('dd.mm.yyyy hh:nn',qryWork.SQL.FieldByName('DATUM_URA_OD').AsDateTime) + ' - ' +
                                                         FormatDateTime('hh:nn',qryWork.SQL.FieldByName('DATUM_URA_DO').AsDateTime), false)
            else StrFunc.ReplaceWide(templ,'$$TERMIN$$', FormatDateTime('dd.mm.yyyy hh:nn',qryWork.SQL.FieldByName('DATUM_URA_OD').AsDateTime) + ' - ' +
                                                         FormatDateTime('dd.mm.yyyy hh:nn',qryWork.SQL.FieldByName('DATUM_URA_DO').AsDateTime), false);
          end;
          if (qryWork.SQL.FindField('DATUM_URA_DO') <> nil) then StrFunc.ReplaceWide(templ,'$$TERMIN$$', FormatDateTime('dd.mm.yyyy hh:nn',qryWork.SQL.FieldByName('DATUM_URA_DO').AsDateTime), false);
          if (qryWork.SQL.FindField('PARTNER_NAZIV') <> nil) then StrFunc.ReplaceWide(templ,'$$PARTNER_NAZIV$$', qryWork.SQL.FieldByName('PARTNER_NAZIV').AsString, false);
          if (qryWork.SQL.FindField('PARTNER_ID') <> nil) then StrFunc.ReplaceWide(templ,'$$PARTNER_ID$$', qryWork.SQL.FieldByName('PARTNER_ID').AsString, false);
          if (qryWork.SQL.FindField('PLACNIK_NAZIV') <> nil) then StrFunc.ReplaceWide(templ,'$$PLACNIK_NAZIV$$', qryWork.SQL.FieldByName('PLACNIK_NAZIV').AsString, false);
          if (qryWork.SQL.FindField('PLACNIK_ID') <> nil) then StrFunc.ReplaceWide(templ,'$$PLACNIK_ID$$', qryWork.SQL.FieldByName('PLACNIK_ID').AsString, false);
          if (qryWork.SQL.FindField('TIP_POSTAVITVE') <> nil) then
          begin
            // TIP POSTAVITVE se izpisuje samo pri prostoru, drugaèe je prazno
            // Prevod postavitve prostora - vse storitve ZL 10.02.2025
            PodajTujeNaziveStoritve(Firma_id, mice_gl_jezik_sk, 69 (* Prevodi postavitve *), qryWork.SQL.FieldByName('TIP_POSTAVITVE').AsString, Naz_rac, Naz_rez);
            if Naz_rez <> ''
              then StrFunc.ReplaceWide(templ,'$$TIP_POSTAVITVE$$', Naz_rez, false)
              else StrFunc.ReplaceWide(templ,'$$TIP_POSTAVITVE$$', qryWork.SQL.FieldByName('TIP_POSTAVITVE').AsString, false);
          end;
          if (qryWork.SQL.FindField('KOLICINA') <> nil) then StrFunc.ReplaceWide(templ,'$$KOLICINA$$', qryWork.SQL.FieldByName('KOLICINA').AsString, false);
          if JeMiceStoritvePoljePrisotno('$$CENABREZDDV$$') then StrFunc.ReplaceWide(templ,'$$CENABREZDDV$$', FormatFloat('##,###,##0.00', (qryWork.SQL.FieldByName('CENA').AsFloat * 100 / (100 + qryWork.SQL.FieldByName('DAVEK_PROC').AsFloat))), false);
          if (qryWork.SQL.FindField('CENA') <> nil) then StrFunc.ReplaceWide(templ,'$$CENA$$', FormatFloat('###,###,##0.00',  qryWork.SQL.FieldByName('CENA').AsFloat), false);
          if (qryWork.SQL.FindField('POPUST_PROCENT') <> nil) then StrFunc.ReplaceWide(templ,'$$POPUST_PROC$$', FormatFloat('###,###,##0.00',  qryWork.SQL.FieldByName('POPUST_PROCENT').AsFloat), false);
          if (qryWork.SQL.FindField('POPUST_ZNESEK') <> nil) then StrFunc.ReplaceWide(templ,'$$POPUST_ZNESEK$$', FormatFloat('###,###,##0.00',  qryWork.SQL.FieldByName('POPUST_ZNESEK').AsFloat), false);
          loc_skupajMicePopust := loc_skupajMicePopust - qryWork.SQL.FieldByName('POPUST_ZNESEK').AsFloat;
          if (qryWork.SQL.FindField('ZNESEK') <> nil) then StrFunc.ReplaceWide(templ,'$$VREDNOST$$', FormatFloat('###,###,##0.00',  qryWork.SQL.FieldByName('ZNESEK').AsFloat), false);
          if JeMiceStoritvePoljePrisotno('$$TARIFA$$') then StrFunc.ReplaceWide(templ,'$$TARIFA$$', FormatFloat('##,###,##0.00', qryWork.SQL.FieldByName('DAVEK_PROC').AsFloat), false);
          if JeMiceStoritvePoljePrisotno('$$DDV$$') then
            StrFunc.ReplaceWide(templ,'$$DDV$$', FormatFloat('##,###,##0.00', qryWork.SQL.FieldByName('ZNESEK').AsFloat -
                                                                           (qryWork.SQL.FieldByName('ZNESEK').AsFloat * 100 / (100 + qryWork.SQL.FieldByName('DAVEK_PROC').AsFloat))), False);
          loc_skupajMiceDDV := loc_skupajMiceDDV + qryWork.SQL.FieldByName('ZNESEK').AsFloat -
                                                   (qryWork.SQL.FieldByName('ZNESEK').AsFloat * 100 / (100 + qryWork.SQL.FieldByName('DAVEK_PROC').AsFloat));
          if JeMiceStoritvePoljePrisotno('$$VREDBREZDDV$$')
            then StrFunc.ReplaceWide(templ,'$$VREDBREZDDV$$', FormatFloat('##,###,##0.00', (qryWork.SQL.FieldByName('ZNESEK').AsFloat * 100 / (100 + qryWork.SQL.FieldByName('DAVEK_PROC').AsFloat))), false);

          // Pri združevanju izpiši napako za opombo. Tega ne smejo uporabljat!
          if nastZdruzi = '1' then
          begin
            StrFunc.ReplaceWide(templ,'$$OPOMBA2$$', '<span style="color: red; font-style:bold;">NAPAKA: polje $$OPOMBA2$$ pri združevanju pozicij ni dovoljeno!</span>', false);
            StrFunc.ReplaceWide(templ,'$$OPOMBA$$', '<span style="color: red; font-style:bold;">NAPAKA: polje $$OPOMBA$$ pri združevanju pozicij ni dovoljeno!</span>', false);
          end else
          begin
            if (qryWork.SQL.FindField('OPOMBA2') <> nil) then StrFunc.ReplaceWide(templ,'$$OPOMBA2$$', qryWork.SQL.FieldByName('OPOMBA2').AsWideString, false);
            if (qryWork.SQL.FindField('OPOMBA') <> nil) then StrFunc.ReplaceWide(templ,'$$OPOMBA$$', qryWork.SQL.FieldByName('OPOMBA').AsWideString, false);
          end;

          ponudba_html := ponudba_html + templ;

          loc_skupajMiceVrednostStor := loc_skupajMiceVrednostStor + qryWork.SQL.FieldByName('ZNESEK').AsFloat + qryWork.SQL.FieldByName('POPUST_ZNESEK').AsFloat;
          loc_skupajMiceVrednostStorBrezDDV := loc_skupajMiceVrednostStorBrezDDV + (qryWork.SQL.FieldByName('ZNESEK').AsFloat * 100 / (100 + qryWork.SQL.FieldByName('DAVEK_PROC').AsFloat));

          // Dodamo podatke za davek v polje
          DodajDavek (qryWork.SQL.FieldByName('TARIFA_ID').AsInteger,
                      qryWork.SQL.FieldByName('TARIFA_NAZIV').AsString,
                      (qryWork.SQL.FieldByName('ZNESEK').AsFloat * 100 / (100 + qryWork.SQL.FieldByName('DAVEK_PROC').AsFloat)),
                      qryWork.SQL.FieldByName('DAVEK_PROC').AsFloat,
                      (qryWork.SQL.FieldByName('ZNESEK').AsFloat - (qryWork.SQL.FieldByName('ZNESEK').AsFloat * 100 / (100 + qryWork.SQL.FieldByName('DAVEK_PROC').AsFloat)))
                     );

          qryWork.SQL.Next;
        end;
      end;
      qryWork.SQL.Close;

      // Skupaj tag se ne ponavlja zato ga damo na koncu
      if skupajTag <> '' then
      begin
        StrFunc.ReplaceWide(skupajTag,'<!--ROS_MICE_STORITVE_NOGA_START-->', '', false);
        StrFunc.ReplaceWide(skupajTag,'<!--ROS_MICE_STORITVE_NOGA_END-->', '', false);
        StrFunc.ReplaceWide(skupajTag,'$$SKUPAJ_VREDNOST_STORITEV_BREZDDV$$', FormatFloat('###,###,##0.00',  loc_skupajMiceVrednostStorBrezDDV), false);
        StrFunc.ReplaceWide(skupajTag,'$$SKUPAJ_VREDNOST_STORITEV$$', FormatFloat('###,###,##0.00',  loc_skupajMiceVrednostStor + loc_skupajMicePopust), false);
        StrFunc.ReplaceWide(skupajTag,'$$SKUPAJ_DDV$$', FormatFloat('###,###,##0.00',  loc_skupajMiceDDV), false);
        StrFunc.ReplaceWide(skupajTag,'$$SKUPAJ_POPUST$$', FormatFloat('###,###,##0.00',  loc_skupajMicePopust), false);

        ponudba_html := ponudba_html + skupajTag;
      end;

      // Skupni zneski
      if nastIzlociIzSestevka <> '1' then
      begin
        SUM_skupajMiceVrednostStorBrezDDV := SUM_skupajMiceVrednostStorBrezDDV + loc_skupajMiceVrednostStorBrezDDV;
        SUM_skupajMiceVrednostStor := SUM_skupajMiceVrednostStor + loc_skupajMiceVrednostStor;
        SUM_skupajMiceDDV := SUM_skupajMiceDDV + loc_skupajMiceDDV;
        SUM_skupajMicePopust := SUM_skupajMicePopust + loc_skupajMicePopust;
      end;

      ponudba_htmlToList.Add(ponudba_html);
    end;
  end;
  finally
    FreeAndNil(nastSortList);
  end;
end;

procedure PripraviMiceUrnik(pMiceGlID, pPlacnikID: Integer; qryWork: TdmSQL);
var
  i: Integer;
  templg, templ, nastTag: WideString;
  nastTip, sql1: string;
  ZadDat, d1, d2: TDateTime;
  dan: TDate;
begin
// MICE urnik
  if Assigned(urnik_htmlToList)
    then urnik_htmlToList.Clear
    else urnik_htmlToList := TStringList.Create();
  if (urnik_htmlFromList.Count > 0) then
  begin
    for i := 0  to urnik_htmlFromList.Count - 1 do
    begin
      // Dobimo template za en group na zaèetku, da lahko poišèemo nastavitve
      templ := urnik_htmlFromList[i]; // storitevHTML_templateGrp.Item[i].Value;

      // Preberemo nastavitve
      nastTag := NajdiHtmlMedKomentarji (templ, '<!--ROS_MICE_URNIK_NASTAVITVE_START-->', '<!--ROS_MICE_URNIK_NASTAVITVE_END-->');
      KreirajTabeloNastavitev(nastTag, '<!--ROS_MICE_URNIK_NASTAVITVE_START-->{', '}<!--ROS_MICE_URNIK_NASTAVITVE_END-->');

      nastTip := VrniNastavitev('FILTER_TIP_STORITVE');

      StrFunc.ReplaceWide(templ, nastTag, '', false);
      urnikGlavaHTML_template := NajdiHtmlMedKomentarji (templ, '<!--ROS_MICE_URNIK_GLAVA_START-->', '<!--ROS_MICE_URNIK_GLAVA_END-->');
      // Èe imamo glavo za urnik (vsebuje datum) potem preveri èe so pozicije urnik znotraj glave
      if urnikGlavaHTML_template <> ''
        then urnikPozicijeHTML_template := NajdiHtmlMedKomentarji (urnikGlavaHTML_template, '<!--ROS_MICE_URNIK_STORITVE_START-->', '<!--ROS_MICE_URNIK_STORITVE_END-->')
        else urnikPozicijeHTML_template := NajdiHtmlMedKomentarji (templ, '<!--ROS_MICE_URNIK_STORITVE_START-->', '<!--ROS_MICE_URNIK_STORITVE_END-->');

      html_urnik_glave := '';
      html_urnik_pozicije := '';
      if (urnikGlavaHTML_template <> '') and (urnikPozicijeHTML_template <> '') or
         (urnikGlavaHTML_template = '') and (urnikPozicijeHTML_template <> '') then
      begin
        // TODO: TO NE BO DELALO NA MSSQL - JE OK - NETESTIRANO
        sql1 := '';
        sql1 := 'SELECT DATUM.DATUM, MICE_VR.NAZIV,MICE_VR.DATUM_URA_OD, MICE_VR.DATUM_URA_DO  FROM MICE_VR ';

        if MSSQL
          then sql1 := sql1 + 'INNER JOIN DATUM ON CAST(MICE_VR.DATUM_URA_OD AS DATE) <= DATUM.DATUM AND CAST(MICE_VR.DATUM_URA_DO AS DATE) >= DATUM.DATUM '
          else sql1 := sql1 + 'INNER JOIN DATUM ON TRUNC(MICE_VR.DATUM_URA_OD) <= DATUM.DATUM AND TRUNC(MICE_VR.DATUM_URA_DO) >= DATUM.DATUM ';

        sql1 := sql1 + 'WHERE MICEGL_AI = ' + IntToStr(pMiceGlID) + ' AND V_UPORABI = 1 ';
        if pPlacnikID > 0 then sql1 := sql1 + ' AND MICE_VR.PLACNIK_ID = ' + IntToStr(pPlacnikID);
        if nastTip <> '' then sql1 := sql1 + ' AND MICE_VR.MICE_TIP_ID = ' + nastTip;

        if MSSQL
          then sql1 := sql1 + ' ORDER BY DATUM.DATUM, DATEDIFF(DAY, MICE_VR.DATUM_URA_OD, CAST(MICE_VR.DATUM_URA_OD AS DATE)), MICE_VR.MICE_TIP_ID'
          else sql1 := sql1 + ' ORDER BY DATUM.DATUM,(MICE_VR.DATUM_URA_OD - TRUNC(MICE_VR.DATUM_URA_OD)), MICE_VR.MICE_TIP_ID';

        qryWork.Query(sql1, 'dbRecepc');

        if not qryWork.Prazno then
        begin
          zadDat := NullDate;
          while not qryWork.SQL.Eof do
          begin

            if urnikGlavaHTML_template <> '' then
            begin
              if zadDat = NullDate then
              begin
                // Prvi zapis
                zadDat := qryWork.SQL.FieldByName('DATUM').AsDateTime;
                dan := DateOf(zadDat);
                templg := urnikGlavaHTML_template;
                html_urnik_pozicije := '';

                StrFunc.ReplaceWide(templg,'$$DATUM_DOGODKA$$', FormatDateTime('dd.mm.yyyy', qryWork.SQL.FieldByName('DATUM').AsDateTime), false);
              end else
              if zadDat <> qryWork.SQL.FieldByName('DATUM').AsDateTime then
              begin
                // Datum se je spremenil - dodamo glavo in jo shranimo potem pa init
                if templg <> '' then
                begin
                  StrFunc.ReplaceWide(templg,'<!--ROS_MICE_URNIK_GLAVA_START-->', '', false);
                  StrFunc.ReplaceWide(templg,'<!--ROS_MICE_URNIK_GLAVA_END-->', '', false);
                  StrFunc.ReplaceWide(templg, urnikPozicijeHTML_template, html_urnik_pozicije, false);

                  html_urnik_glave := html_urnik_glave + templg;

                end;
                templg := urnikGlavaHTML_template;
                StrFunc.ReplaceWide(templg,'$$DATUM_DOGODKA$$', FormatDateTime('dd.mm.yyyy', qryWork.SQL.FieldByName('DATUM').AsDateTime), false);
                html_urnik_pozicije := '';
                zadDat := qryWork.SQL.FieldByName('DATUM').AsDateTime;
                dan := DateOf(zadDat);
              end;
            end;

            templ := urnikPozicijeHTML_template;
            StrFunc.ReplaceWide(templ,'<!--ROS_MICE_URNIK_STORITVE_START-->', '', false);
            StrFunc.ReplaceWide(templ,'<!--ROS_MICE_URNIK_STORITVE_END-->', '', false);

            // Enodnevni dogodek - zapiši èas, ki je vnesen
            if (dan = DateOf(qryWork.SQL.FieldByName('DATUM_URA_OD').AsDateTime)) and
               (dan = DateOf(qryWork.SQL.FieldByName('DATUM_URA_DO').AsDateTime)) then
            begin
              d1 := qryWork.SQL.FieldByName('DATUM_URA_OD').AsDateTime;
              d2 := qryWork.SQL.FieldByName('DATUM_URA_DO').AsDateTime; //IncMinute(IncDay(dan, 1), -1);
            end
            // Veèdnevni Prvi dan se zaène z zaèetnim èasom in konèa z 23:59
            else
            if (dan = DateOf(qryWork.SQL.FieldByName('DATUM_URA_OD').AsDateTime)) and
               (dan < DateOf(qryWork.SQL.FieldByName('DATUM_URA_DO').AsDateTime)) then
            begin
              d1 := qryWork.SQL.FieldByName('DATUM_URA_OD').AsDateTime;
              d2 := IncMinute(IncDay(dan, 1), -1);
            end
            // vmesni dnevi izpišejo èas od 00:00 - 23:59
            else
            if (dan > DateOf(qryWork.SQL.FieldByName('DATUM_URA_OD').AsDateTime)) and
               (dan < DateOf(qryWork.SQL.FieldByName('DATUM_URA_DO').AsDateTime)) then
            begin
              d1 := dan; // DateOf(qryWork.SQL.FieldByName('DATUM_URA_OD').AsDateTime);
              d2 := IncMinute(IncDay(dan, 1), -1);
            end else
            // Zadnji dan
            if (dan > DateOf(qryWork.SQL.FieldByName('DATUM_URA_OD').AsDateTime)) and
               (dan = DateOf(qryWork.SQL.FieldByName('DATUM_URA_DO').AsDateTime)) then
            begin
              d1 := dan; // DateOf(qryWork.SQL.FieldByName('DATUM_URA_DO').AsDateTime);
              d2 := qryWork.SQL.FieldByName('DATUM_URA_DO').AsDateTime;
            end;

            StrFunc.ReplaceWide(templ,'$$DATUM_DOGODKA$$', FormatDateTime('dd.mm.yyyy', qryWork.SQL.FieldByName('DATUM').AsDateTime), false);
            StrFunc.ReplaceWide(templ,'$$NAZIV_STORITVE$$', qryWork.SQL.FieldByName('NAZIV').AsString, false);
            StrFunc.ReplaceWide(templ,'$$STORITEV_URA_OD$$', FormatDateTime('hh:nn', d1), false);
            StrFunc.ReplaceWide(templ,'$$STORITEV_URA_DO$$', FormatDateTime('hh:nn', d2), false);

            html_urnik_pozicije := html_urnik_pozicije + templ;

            qryWork.SQL.Next;
          end;

          if urnikGlavaHTML_template <> '' then
          begin
            StrFunc.ReplaceWide(templg,'<!--ROS_MICE_URNIK_GLAVA_START-->', '', false);
            StrFunc.ReplaceWide(templg,'<!--ROS_MICE_URNIK_GLAVA_END-->', '', false);
            StrFunc.ReplaceWide(templg, urnikPozicijeHTML_template, html_urnik_pozicije, false);

            html_urnik_glave := html_urnik_glave + templg;
          end;
        end;
      end;
      urnik_htmlToList.Add(html_urnik_glave);
    end;
  end;

  SUM_skupajBivanjeZnizanaVrednost := 0;

  if Assigned(TRezervacijeList)
    then TRezervacijeList.Clear
    else TRezervacijeList:= TObjectList<TRezervacija>.Create(True);
  if Assigned(TPopustiList)
    then TPopustiList.Clear
    else TPopustiList:= TObjectList<TPopusti>.Create(True);
end;

procedure NaloziRezervacijeInPopuste(pPogodbaID, plac_id, Firma_id: Integer);
var
  i, j, StatusPop: Integer;
  fnd: Boolean;
  Naz_rac, Naz_rez: WideString;
  Vrednost, Znesek, VrP, VredPop, SumVredPop: Double;
  pop: TPopusti;
  rez: TRezervacija;
  sqlWork, sqlWork1: TFDQuery;

  function Spremenjen_StatusPop: Boolean;
  begin
    if StatusPop in [6,7] then
      Result := not (sqlWork1.FieldByName('STATUS').AsInteger in [6,7])
    else
      Result := StatusPop <> sqlWork1.FieldByName('STATUS').AsInteger;
  end;

begin
  sqlWork := nil;
  sqlWork1 := nil;
  try
  sqlWork := TFDQuery.Create(nil);
  sqlWork.ConnectionName := 'DBRECEPC';
  sqlWork1 := TFDQuery.Create(nil);
  sqlWork1.ConnectionName := 'DBRECEPC';

  sqlWork.SQL.Text := 'SELECT REZ.REZERVACIJA_ID, RD.DOLOCILO_ID, RD.OBRAT_ID, RD.DATUM_ZAC, RD.DATUM_KON, RD.KOLIKO_OSEB ' +
                      'FROM REZERVACIJA REZ ' +
                      'INNER JOIN REZERV_DOLOCILA RD on RD.REZERVACIJA_ID = REZ.REZERVACIJA_ID ' +
                      'WHERE RD.POGODBA_ID = :POGODBA_ID AND COALESCE(RD.STATUS,'' '') <> ''S'' AND COALESCE(RD.NAR_PARTNER_ID, REZ.NAR_PARTNER_ID) = :PLACNIK_ID ';
  sqlWork.ParamByName('POGODBA_ID').AsInteger := pPogodbaID;
  sqlWork.ParamByName('PLACNIK_ID').AsInteger := plac_id;
  sqlWork.Active := True;
  while not sqlWork.Eof do
  begin
    rez := TRezervacija.Create;
    rez.RezervacijaID := sqlWork.FieldByName('REZERVACIJA_ID').AsInteger;
    rez.DolociloID := sqlWork.FieldByName('DOLOCILO_ID').AsInteger;
    rez.ObratID := sqlWork.FieldByName('OBRAT_ID').AsInteger;
    rez.DatumZac := sqlWork.FieldByName('DATUM_ZAC').AsDateTime;
    rez.DatumKon := sqlWork.FieldByName('DATUM_KON').AsDateTime;
    rez.SteviloOseb := sqlWork.FieldByName('KOLIKO_OSEB').AsInteger;

    sqlWork1.SQL.Text := 'select REZERV_POPUSTI.POPUST_ID, POPUST.NAZIV, REZERV_POPUSTI.ODSTOTEK, REZERV_POPUSTI.ZNESEK, POPUST.STATUS, REZERV_POPUSTI.POZICIJA '+
                         ' from REZERV_POPUSTI '+
                         ' left join POPUST on REZERV_POPUSTI.POPUST_ID = POPUST.POPUST_ID ' +
                          ' where POPUST.VRSTA = ''R'''+
                          ' and REZERV_POPUSTI.POG_REZ_ID = :REZERVACIJA_ID ' +
                          ' union '+
                          'select PARTNER_POPUST.POPUST_ID,POPUST.NAZIV, PARTNER_POPUST.ODSTOTEK, 0 as ZNESEK, POPUST.STATUS, 5 as POZICIJA '+
                           ' from PARTNER_POPUST '+
                           ' left join POPUST ON PARTNER_POPUST.POPUST_ID = POPUST.POPUST_ID '+
                          ' where PARTNER_POPUST.PART_GOST = 1 '+
                            ' and PARTNER_POPUST.PARTNER_ID = :PLACNIK_ID ' +
                            ' and (PARTNER_POPUST.OBRAT_ID is null OR PARTNER_POPUST.OBRAT_ID = :OBRAT_ID) '+
                            ' and PARTNER_POPUST.POPUST_ID not in (select REZERV_POPUSTI.POPUST_ID '+
                                                                   ' from REZERV_POPUSTI '+
                                                                  ' where REZERV_POPUSTI.POG_REZ_ID = :REZERVACIJA_ID) ';

    if ZnesPopustPrej_prm
      then sqlWork1.SQL.Append(' order by STATUS,ZNESEK,POZICIJA')
      else sqlWork1.SQL.Append(' order by STATUS,ZNESEK desc,POZICIJA');

    sqlWork1.ParamByName('REZERVACIJA_ID').AsInteger := rez.RezervacijaID;
    sqlWork1.ParamByName('PLACNIK_ID').AsInteger := plac_id;
    sqlWork1.ParamByName('OBRAT_ID').AsInteger := rez.ObratID;
    sqlWork1.Active := True;

    if DnevneCene_prm
      then Vrednost := dmDolocila.VrednostRezervacije(rez.RezervacijaID, rez.DolociloID, 0, '*', DefValuta_prm)
      else Vrednost := dmDolocila.PodajVrednostRezervacije(rez.RezervacijaID, rez.DolociloID, 0,0,0, DefValuta_prm, -1);

    Naz_rez := '';
    SumVredPop := 0;
    StatusPop := 0;

    while (not sqlWork1.Eof) do
    begin

      if Spremenjen_StatusPop {StatusPop <> dmSQLtmp.SQL.FieldByName('STATUS').AsInteger} then begin
        StatusPop := sqlWork1.FieldByName('STATUS').AsInteger;

        if DnevneCene_prm
          then Znesek := dmDolocila.VrednostRezervacije(rez.RezervacijaID, rez.DolociloID , sqlWork1.FieldByName('STATUS').AsInteger, '*', DefValuta_prm)
          else Znesek := dmDolocila.PodajVrednostRezervacije(rez.RezervacijaID, rez.DolociloID, sqlWork1.FieldByName('STATUS').AsInteger,0,0, DefValuta_prm, -1);

      end;

      if  mice_gl_jezik_sk > 1 then
        PodajTujeNaziveStoritve(Firma_id, mice_gl_jezik_sk, Popusti, sqlWork1.FieldByName('POPUST_ID').AsInteger, Naz_rac,Naz_rez);

      pop := TPopusti.Create;
      pop.RezervacijaID := rez.RezervacijaID;
      if Naz_rez<>'' then
        pop.Naziv := Naz_rez
      else if Naz_rac<>'' then
        pop.Naziv := Naz_rac
      else
        pop.Naziv := sqlWork1.FieldByName('NAZIV').AsString;

      pop.Procent := sqlWork1.FieldByName('ODSTOTEK').AsFloat;

      if ZnesPopustPrej_prm then
      begin
        // zneskovni
        if ZnPop_Dni_gost_prm
          then VrP := sqlWork1.FieldByName('ZNESEK').AsFloat * rez.SteviloOseb * Trunc(rez.DatumKon - rez.DatumZac)
          else VrP := sqlWork1.FieldByName('ZNESEK').AsFloat;
        VredPop := VrP;
        Znesek := Znesek - VrP;
        // procentualni
        VrP := Znesek * sqlWork1.FieldByName('ODSTOTEK').AsFloat / 100;
        VredPop := VredPop + VrP;
        Znesek := Znesek - VrP;
      end else
      begin
        // procentualni
        VrP := Znesek * sqlWork1.FieldByName('ODSTOTEK').AsFloat / 100;
        VredPop := VrP;
        Znesek := Znesek - VrP;
        // zneskovni
        if ZnPop_Dni_gost_prm
          then VrP := sqlWork1.FieldByName('ZNESEK').AsFloat * rez.SteviloOseb * Trunc(rez.DatumKon - rez.DatumZac)
          else VrP := sqlWork1.FieldByName('ZNESEK').AsFloat;
        VredPop := VredPop + VrP;
        Znesek := Znesek - VrP;
      end;

      SumVredPop := SumVredPop + VredPop;
      pop.Znesek := - VredPop;

      TPopustiList.Add(pop);

      sqlWork1.Next;
    end;

    if SumVredPop <> 0 then
      SUM_skupajBivanjeZnizanaVrednost := Vrednost - SumVredPop;

    rez.Vrednost := Vrednost;
    rez.Popust := SumVredPop;

    TRezervacijeList.Add(rez);
    sqlWork.Next;
  end;

  // Pogrupiramo popuste po nazivih za izpis
  if Assigned(TPopustiGroupedList)
    then TPopustiGroupedList.Clear
    else TPopustiGroupedList:= TObjectList<TPopusti>.Create(True);
  if TPopustiList.Count > 0 then
  begin
    for i := 0 to TPopustiList.Count -1 do
    begin
      fnd := False;
      for j := 0 to TPopustiGroupedList.Count - 1 do
      begin
        if TPopustiGroupedList[j].Naziv = TPopustiList[i].Naziv then
        begin
          TPopustiGroupedList[j].Znesek := TPopustiGroupedList[j].Znesek + TPopustiList[i].Znesek;
          fnd := True;
          Break;
        end;
      end;
      if fnd = False then
      begin
        pop := TPopusti.Create;
        pop.Naziv := TPopustiList[i].Naziv;
        pop.Znesek := TPopustiList[i].Znesek;
        TPopustiGroupedList.Add(pop);
      end;
    end;
  end;
  finally
    FreeAndNil(sqlWork);
    FreeAndNil(sqlWork1);
  end;
end;

procedure PripraviRezervacijeStoritve(pPogodbaID, pPlacnikID, plac_id, Firma_id: Integer; var qryWork, dmQryRezStor: TdmSQL);
var
  i, j, Tarifa, obrat_id, lastGroupByID: Integer;
  templ, templg, nastTag, skupajTag, popustiTag, groupHeader, grpHeadHtml, tempString: WideString;
  Naz_rac, Naz_rez, Naz_rac1, Naz_rez1: WideString;
  nastTip, nastZdruzi, nastIzlociIzSestevka, nastPrijavSkrijDatum, nastTtSkrijDatum: string;
  sql1, sql3, tempSQL, tempSQL1, Cena_str: string;
  isGrpBy: Boolean;
  TT_ok, Prij_OK, fnd: Boolean;
  Tds: TDodatneStoritve;
  C_ai: LongInt;
  prijavVred, ProcentTarifa, VR_TT: Double;
  datumOd, datumDo: TDateTime;
  loc_skupajBivanjeVrednostStor, loc_skupajBivanjeVrednostStorBrezDDV, loc_skupajBivanjePopust,
  loc_skupajBivanjeDDV, loc_skupajBivanjePlacano: Double;
begin
  // Rezervacija storitve
  if Assigned(rezervacijePonudba_htmlToList)
    then rezervacijePonudba_htmlToList.Clear
    else rezervacijePonudba_htmlToList := TStringList.Create();
  loc_skupajBivanjeVrednostStor := 0;
  loc_skupajBivanjeVrednostStorBrezDDV := 0;
  loc_skupajBivanjeDDV :=0;
  loc_skupajBivanjePopust := 0;
//  loc_skupajBivanjeOsnovaDDV := 0;

  if (rezervacijePonudba_htmlFromList.Count > 0) then
  begin
    KreirajListoPoljRezervacijeStoritve;

    for i := 0  to rezervacijePonudba_htmlFromList.Count - 1 do
    begin
      // Dobimo template za en group na zaèetku, da lahko poišèemo nastavitve
      templ := rezervacijePonudba_htmlFromList[i];

      // Preberemo nastavitve
      nastTag := NajdiHtmlMedKomentarji (templ, '<!--ROS_MICE_REZERVACIJE_STORITVE_NASTAVITVE_START-->', '<!--ROS_MICE_REZERVACIJE_STORITVE_NASTAVITVE_END-->');
      KreirajTabeloNastavitev(nastTag, '<!--ROS_MICE_REZERVACIJE_STORITVE_NASTAVITVE_START-->{', '}<!--ROS_MICE_REZERVACIJE_STORITVE_NASTAVITVE_END-->');

      nastPrijavSkrijDatum := VrniNastavitev('PRIJAVNINA_SKRIJ_DATUM');
      nastTtSkrijDatum :=  VrniNastavitev('TT_SKRIJ_DATUM');

      // Poišèemo skupno vrstico, ki se ne ponovi
      skupajTag := NajdiHtmlMedKomentarji (templ, '<!--ROS_MICE_REZERVACIJE_STORITVE_NOGA_START-->', '<!--ROS_MICE_REZERVACIJE_STORITVE_NOGA_END-->');
      // Znotraj skupne vrstice obstaja del za popuste, ki se ponavlja
      popustiTag  := NajdiHtmlMedKomentarji (skupajTag, '<!--ROS_MICE_REZERVACIJE_POP_PROV_START-->', '<!--ROS_MICE_REZERVACIJE_POP_PROV_END-->');

      // Grupiranje po obratu
      groupHeader := '';
      groupHeader := NajdiHtmlMedKomentarji (templ, '<!--ROS_MICE_REZERVACIJE_GROUPBY_OBRAT_HEADER_START-->', '<!--ROS_MICE_REZERVACIJE_GROUPBY_OBRAT_HEADER_END-->');

      isGrpBy := (groupHeader <> '');
      lastGroupByID := 0;

      // Poišèemo katera polja so izbrana na predlogi za storitve rezervacij
      PoisciPoljaRezervacijaStoritveIzHTML(templ);

      if Assigned(TRezervacijeDodatneStoritveList)
        then TRezervacijeDodatneStoritveList.Clear
        else TRezervacijeDodatneStoritveList:= TObjectList<TDodatneStoritve>.Create(True);

      // Storitve iz doloèil
      if not Assigned(dmQryRezStor) then dmQryRezStor := TdmSQL.Create(nil);
      dmQryRezStor.Query('SELECT RD.REZERVACIJA_ID, RD.DOLOCILO_ID, RD.OBRAT_ID, RD.DATUM_ZAC, RD.DATUM_KON, RD.TIP_GOST_ID, RD.NAC_OBR_TT, RD.NAC_OBR_PRIJAVNINA, RD.KOLIKO_OSEB, RD.OBRAT_ID ' +
                        ' FROM REZERV_DOLOCILA RD ' +
                          'INNER JOIN REZERVACIJA REZ ON REZ.REZERVACIJA_ID = RD.REZERVACIJA_ID ' +
                          'WHERE RD.POGODBA_ID = ' + IntToStr(pPogodbaID) + ' AND COALESCE(RD.STATUS,'' '') <> ''S'' AND COALESCE(RD.NAR_PARTNER_ID, REZ.NAR_PARTNER_ID) = ' + IntToStr(plac_id) , 'dbRecepc');

      if not dmQryRezStor.Prazno then
      begin

        dmRezervDokumenti.sqlPonudbaRez_html.Close;
        dmRezervDokumenti.sqlPonudbaRez_html.SQL.Clear;
        // Dodamo with stavek
        if mssql
          then sql1 := dmRezervDokumenti.sqlPonudbaRez_html_prefix_MsSql.SQL.Text
          else sql1 := dmRezervDokumenti.sqlPonudbaRez_html_prefix.SQL.Text;

        // Nastavimo parametre na rezervacija in doloèilo na Prefixu
        StrFunc.Replace(sql1, '--/*?FILTER_REZERVACIJA_DOLOCILO*/', '/*?FILTER_REZERVACIJA_DOLOCILO*/', False);
        StrFunc.Replace(sql1, '/*?FILTER_POGODBA_PLACNIK*/', '--/*?FILTER_POGODBA_PLACNIK*/', False);

        if mssql
          then sql1 := sql1 + dmRezervDokumenti.sqlPonubdaRez_html_osn_MsSql.SQL.Text
          else sql1 := sql1 + dmRezervDokumenti.sqlPonudbaRez_html_osn.SQL.Text;


        dmRezervDokumenti.sqlPonudbaRez_html.SQL.Text := sql1;

        while not dmQryRezStor.SQL.Eof do
        begin

          // Èe grupiramo po obratu...
          if isGrpBy
            then obrat_id := dmQryRezStor.SQL.FieldByName('OBRAT_ID').AsInteger
            else obrat_id := 0;

          dmRezervDokumenti.sqlPonudbaRez_html.Close;
          dmRezervDokumenti.sqlPonudbaRez_html.paramByName('RezId').AsInteger := dmQryRezStor.SQL.FieldByName('REZERVACIJA_ID').AsInteger;
          dmRezervDokumenti.sqlPonudbaRez_html.paramByName('DolId').AsInteger := dmQryRezStor.SQL.FieldByName('DOLOCILO_ID').AsInteger;
          dmRezervDokumenti.sqlPonudbaRez_html.paramByName('Verzija').AsString := '*';
          dmRezervDokumenti.sqlPonudbaRez_html.Active := True;

          TT_ok := false;
          Prij_OK := false;

          while not dmRezervDokumenti.sqlPonudbaRez_html.Eof do
          begin

            if not TT_ok
              then TT_ok := dmRezervDokumenti.sqlPonudbaRez_html.FieldByName('VRSTA_STORITVE').AsInteger = 4;
            if not Prij_OK
              then
                Prij_OK := (dmRezervDokumenti.sqlPonudbaRez_html.FieldByName('VRSTA_STORITVE').AsInteger = 5) and
                           (dmRezervDokumenti.sqlPonudbaRez_html.FieldByName('STORITEV_ID').AsInteger = SifPrijavnina_prm);

            dmRezervDokumenti.sqlPonudbaRez_html.Next;
          end;

          // Nimamo storitve takse med storitvami doloèila
          if not TT_ok AND TT_NaRez_prm AND (dmQryRezStor.SQL.FieldByName('NAC_OBR_TT').AsInteger = 0) and TaksaOK(pPogodbaID) then
          begin
            tempSQL  := dmRezervDokumenti.sqlPonTT_osn.SQL.Text;
            tempSQL := Replace(tempSQL, ':KRITERIJ_replace', Kriterij_TT_prm, False);
            // Za MSSQL ne smemo Def_S_id podajat kot parameter, ker imaq težave, èe se nahaja v group by v kombinaciji z COALESCE  - ZL - 28.11.2022
            if MSSQL then tempSQL := Replace(tempSQL, ':Def_S_id', IntToStr(SifraDajatve1_prm), False);

            dmRezervDokumenti.sqlPonudbaTT.SQL.Text := tempSQL;

            dmRezervDokumenti.sqlPonudbaTT.Close;
            dmRezervDokumenti.sqlPonudbaTT.paramByName('RezId').AsInteger := dmQryRezStor.SQL.FieldByName('REZERVACIJA_ID').AsInteger;
            dmRezervDokumenti.sqlPonudbaTT.paramByName('DolId').AsInteger := dmQryRezStor.SQL.FieldByName('DOLOCILO_ID').AsInteger;
            dmRezervDokumenti.sqlPonudbaTT.paramByName('Verzija').AsString := '*';
            // Za Oracle pustimo parameter
            if not MSSQL then dmRezervDokumenti.sqlPonudbaTT.paramByName('Def_S_id').AsInteger := SifraDajatve1_prm;
            dmRezervDokumenti.sqlPonudbaTT.paramByName('DATUM_ZAC').AsDateTime := dmQryRezStor.SQL.FieldByName('DATUM_ZAC').AsDateTime;
            dmRezervDokumenti.sqlPonudbaTT.Open;

            if dmRezervDokumenti.sqlPonudbaTT.RecordCount > 0 then
            begin
              while not dmRezervDokumenti.sqlPonudbaTT.Eof do
              begin

                // Èe je vidno polje datum upoštevamo nastavitev skrivanja datuma na taksi
                if (nastTtSkrijDatum = '1') or (JeRezervacijaStoritvePoljePrisotno('$$DATUM$$') = False) then
                begin
                  datumOd := NullDate;
                  datumDo := NullDate;
                end else
                begin
                  datumOd := dmRezervDokumenti.sqlPonudbaTT.FieldByName('DATUM_ZAC').AsDateTime;
                  datumDo := dmRezervDokumenti.sqlPonudbaTT.FieldByName('DATUM_KON').AsDateTime;
                end;

                // Dobim znesek takse za vse dneve
                VR_TT := VrednostStoritve(999999,
                                          dmRezervDokumenti.sqlPonudbaTT.FieldByName('OBRAT_ID').AsInteger,
                                          4,
                                          dmRezervDokumenti.sqlPonudbaTT.FieldByName('STORITEV_ID').AsInteger,
                                          DefValuta_prm,
                                          dmRezervDokumenti.sqlPonudbaTT.FieldByName('DATUM_ZAC').AsDateTime,
                                          dmRezervDokumenti.sqlPonudbaTT.FieldByName('DATUM_KON').AsDateTime);

                fnd := False;
                for j := 0 to TRezervacijeDodatneStoritveList.Count -1 do
                begin
                  if (TRezervacijeDodatneStoritveList[j].VrstaStoritve = 4) and
                     (TRezervacijeDodatneStoritveList[j].StoritevID = dmRezervDokumenti.sqlPonudbaTT.FieldByName('STORITEV_ID').AsInteger) and
                     (TRezervacijeDodatneStoritveList[j].DatumOd = datumOd) and
                     (TRezervacijeDodatneStoritveList[j].DatumDo = datumDo) and
                     (TRezervacijeDodatneStoritveList[j].ObratID = obrat_id) then
                  begin
                    TRezervacijeDodatneStoritveList[j].Kolicina := TRezervacijeDodatneStoritveList[j].Kolicina + dmRezervDokumenti.sqlPonudbaTT.FieldByName('STOSEB').AsInteger;
                    TRezervacijeDodatneStoritveList[j].Vrednost := TRezervacijeDodatneStoritveList[j].Vrednost + (
                                                                      Trunc(dmRezervDokumenti.sqlPonudbaTT.FieldByName('DATUM_KON').AsDateTime - dmRezervDokumenti.sqlPonudbaTT.FieldByName('DATUM_ZAC').AsDateTime) *
                                                                      dmRezervDokumenti.sqlPonudbaTT.FieldByName('STOSEB').AsInteger *
                                                                      TRezervacijeDodatneStoritveList[j].Cena);
                    fnd := True;
                    Break;
                  end;
                end;
                if not fnd then
                begin
                  Tds := TDodatneStoritve.Create;
                  Tds.VrstaStoritve := 4;
                  Tds.StoritevID := dmRezervDokumenti.sqlPonudbaTT.FieldByName('STORITEV_ID').AsInteger;
                  Tds.DatumOd := datumOd;
                  Tds.DatumDo := datumDo;
                  Tds.Kolicina := dmRezervDokumenti.sqlPonudbaTT.FieldByName('STOSEB').AsInteger;
                  Tds.StDni := Trunc(dmRezervDokumenti.sqlPonudbaTT.FieldByName('DATUM_KON').AsDateTime - dmRezervDokumenti.sqlPonudbaTT.FieldByName('DATUM_ZAC').AsDateTime);
                  Tds.Cena := VR_TT / Tds.StDni;
                  Tds.Vrednost := Tds.Cena * Tds.Kolicina * Tds.StDni;
                  Tds.ObratID := obrat_id;
                  TRezervacijeDodatneStoritveList.Add(Tds);
                end;
                dmRezervDokumenti.sqlPonudbaTT.Next;
              end;
            end;
          end;

          // Prijavnina
          if not Prij_OK  AND (SifPrijavnina_prm<>0) AND (PrijavninaNaRez_prm=1) AND
           (dmQryRezStor.SQL.FieldByName('NAC_OBR_PRIJAVNINA').AsInteger = 0) and (PrijavninaOK(pPogodbaID, dmQryRezStor.SQL.FieldByName('TIP_GOST_ID').AsInteger)) then
          begin
            prijavVred := CenaStoritveNaDan(999999,
                                            dmQryRezStor.SQL.FieldByName('OBRAT_ID').AsInteger,
                                            5,
                                            SifPrijavnina_prm,
                                            DefValuta_prm,
                                            dmQryRezStor.SQL.FieldByName('DATUM_ZAC').AsDateTime,
                                            C_ai);
            // Èe je vidno polje datum upoštevamo nastavitev skrivanja datuma na taksi
            if (nastPrijavSkrijDatum = '1') or (JeRezervacijaStoritvePoljePrisotno('$$DATUM$$') = False) then
            begin
              datumOd := NullDate;
              datumDo := NullDate;
            end else
            begin
              datumOd := dmQryRezStor.SQL.FieldByName('DATUM_ZAC').AsDateTime;
              datumDo := dmQryRezStor.SQL.FieldByName('DATUM_KON').AsDateTime;
            end;

            fnd := False;
            for j := 0 to TRezervacijeDodatneStoritveList.Count -1 do
            begin
              if (TRezervacijeDodatneStoritveList[j].VrstaStoritve = 5) and
                 (TRezervacijeDodatneStoritveList[j].StoritevID = SifPrijavnina_prm) and
                 (TRezervacijeDodatneStoritveList[j].DatumOd = datumOd) and
                 (TRezervacijeDodatneStoritveList[j].DatumDo = datumDo) and
                 (TRezervacijeDodatneStoritveList[j].ObratID = obrat_id) then
              begin
                // Ne moreš vzet št oseb iz takse. Tam je to lahko razdrobljeno
                //TRezervacijeDodatneStoritveList[j].Kolicina := TRezervacijeDodatneStoritveList[j].Kolicina + dmRezervDokumenti.sqlPonudbaTT.FieldByName('STOSEB').AsInteger;
                TRezervacijeDodatneStoritveList[j].Kolicina := TRezervacijeDodatneStoritveList[j].Kolicina + dmQryRezStor.SQL.FieldByName('KOLIKO_OSEB').AsInteger;
                TRezervacijeDodatneStoritveList[j].Vrednost := TRezervacijeDodatneStoritveList[j].Kolicina * TRezervacijeDodatneStoritveList[j].Cena;
                fnd := True;
                Break;
              end;
            end;
            if not fnd then
            begin
              Tds := TDodatneStoritve.Create;
              Tds.VrstaStoritve := 5;
              Tds.StoritevID := SifPrijavnina_prm;
              Tds.DatumOd := datumOd;
              Tds.DatumDo := datumDo;
              Tds.Kolicina := dmQryRezStor.SQL.FieldByName('KOLIKO_OSEB').AsInteger;
              Tds.StDni := 1;
              Tds.Cena := prijavVred;
              Tds.Vrednost := Tds.Kolicina * Tds.Cena;
              Tds.ObratID := obrat_id;
              TRezervacijeDodatneStoritveList.Add(Tds);
            end;
          end;

//          // Lastne dodatna ponudba - storitve prosto vnešene na rezervaciji ->  ZA ENKRAT NE UPOŠTEVAMO, KER TAM NIMAMO DAVÈNE STOPNJE
//          dmRezervDokumenti.sqlPonubdaDodatno.Close;
//          dmRezervDokumenti.sqlPonubdaDodatno.paramByName('RezId').AsInteger := dmQryRezStor.SQL.FieldByName('REZERVACIJA_ID').AsInteger;
//          dmRezervDokumenti.sqlPonubdaDodatno.paramByName('DolId').AsInteger := dmQryRezStor.SQL.FieldByName('DOLOCILO_ID').AsInteger;
//          dmRezervDokumenti.sqlPonubdaDodatno.paramByName('Verzija').AsString := '*';
//          dmRezervDokumenti.sqlPonubdaDodatno.Open;
//
//          while (not dmRezervDokumenti.sqlPonubdaDodatno.Eof) do
//          begin
//            Tds := TDodatneStoritve.Create;
//            Tds.VrstaStoritve := 100000;
//            Tds.StoritevID := 0;
//            Tds.Naziv := dmRezervDokumenti.sqlPonubdaDodatno.FieldByName('NAZIV').AsString;
//            Tds.DatumOd := NullDate;
//            Tds.DatumDo := NullDate;
//            Tds.Kolicina := dmRezervDokumenti.sqlPonubdaDodatno.FieldByName('KOLICINA').AsInteger;
//            Tds.Cena := dmRezervDokumenti.sqlPonubdaDodatno.FieldByName('CENA').AsFloat;
//            Tds.Vrednost := Tds.Kolicina * Tds.Cena;
//            TRezervacijeDodatneStoritveList.Add(Tds);
//
//            dmRezervDokumenti.sqlPonubdaDodatno.Next;
//          end;
//
//          if g_ModulOpombe then
//          begin
//            dmRezervDokumenti.sqlPonubdaOpombe.Close;
//            dmRezervDokumenti.sqlPonubdaOpombe.paramByName('RezId').AsInteger := dmQryRezStor.SQL.FieldByName('REZERVACIJA_ID').AsInteger;
//            dmRezervDokumenti.sqlPonubdaOpombe.paramByName('DolId').AsInteger := dmQryRezStor.SQL.FieldByName('DOLOCILO_ID').AsInteger;
//            dmRezervDokumenti.sqlPonubdaOpombe.paramByName('Verzija').AsString := '*';
//            dmRezervDokumenti.sqlPonubdaOpombe.Open;
//
//            while (not dmRezervDokumenti.sqlPonubdaOpombe.Eof) do
//            begin
//              Tds := TDodatneStoritve.Create;
//              Tds.VrstaStoritve := 100001;
//              Tds.StoritevID := 0;
//              Tds.Naziv := dmRezervDokumenti.sqlPonubdaOpombe.FieldByName('NAZIV').AsString;
//              Tds.DatumOd := NullDate;
//              Tds.DatumDo := NullDate;
//              Tds.Kolicina := dmRezervDokumenti.sqlPonubdaOpombe.FieldByName('KOLICINA').AsInteger;
//              Tds.Cena := dmRezervDokumenti.sqlPonubdaOpombe.FieldByName('CENA').AsFloat;
//              Tds.Vrednost := Tds.Kolicina * Tds.Cena;
//              TRezervacijeDodatneStoritveList.Add(Tds);
//
//              dmRezervDokumenti.sqlPonubdaOpombe.Next;
//            end;
//          end;

          dmQryRezStor.SQL.Next;
        end;
      end;

      // Sestavimo Query iz polj iz predloge

      // Sortiranje liste po poziciji v htmlju
      TPoljaRezervacijeStoritveList.Sort(TComparer<TPolja>.Construct(  function(const Left, Right: TPolja): Integer
                                                            begin
                                                              if Left.Pozicija < Right.Pozicija then
                                                                Result := -1
                                                              else if Left.Pozicija > Right.Pozicija then
                                                                Result := 1
                                                              else
                                                                Result := 0;
                                                            end));

      // Èe je grupiranje po obratu postavimo obrat na prvo mesto
      if isGrpBy then
      begin
        sql1 := ' SELECT OBRAT_ID, VRSTA_STORITVE, STORITEV_ID, NAZIV, TIP_PROSTOR_ID ';
        sql3 := ' GROUP BY OBRAT_ID, VRSTA_STORITVE, STORITEV_ID, NAZIV, TIP_PROSTOR_ID ';
      end else
      begin
        sql1 := ' SELECT VRSTA_STORITVE, STORITEV_ID, NAZIV, TIP_PROSTOR_ID ';
        sql3 := ' GROUP BY VRSTA_STORITVE, STORITEV_ID, NAZIV, TIP_PROSTOR_ID ';
      end;

      // Dodajanje polj, èe so v HTMLju
      for j := 0 to TPoljaRezervacijeStoritveList.Count - 1 do
      begin

        if TPoljaRezervacijeStoritveList[j].Uporabljeno = False then Continue;

        if (TPoljaRezervacijeStoritveList[j].NazivPolja = '$$DATUM$$') then
        begin
          sql1 := sql1 + ', DATUM_OD, DATUM_DO';
          sql3 := sql3 + ', DATUM_OD, DATUM_DO';
        end;
      end;

      sql1 := sql1 + ', SUM(DNI) AS DNI, SUM(OSEB) AS OSEB, POPUST, CENA, SUM(VRED) AS VRED ';
      sql3 := sql3 + ', POPUST, CENA';

      dmRezervDokumenti.sqlPonudbaRez_html.Close;
      dmRezervDokumenti.sqlPonudbaRez_html.SQL.Clear;
      // Dodamo with stavek
      if mssql
        then dmRezervDokumenti.sqlPonudbaRez_html.SQL.Text := dmRezervDokumenti.sqlPonudbaRez_html_prefix_MsSql.SQL.Text
        else dmRezervDokumenti.sqlPonudbaRez_html.SQL.Text := dmRezervDokumenti.sqlPonudbaRez_html_prefix.SQL.Text;
      dmRezervDokumenti.sqlPonudbaRez_html.SQL.Append(sql1);
      dmRezervDokumenti.sqlPonudbaRez_html.SQL.Append(' FROM ( ');
      if mssql
        then dmRezervDokumenti.sqlPonudbaRez_html.SQL.Text := dmRezervDokumenti.sqlPonudbaRez_html.SQL.Text + dmRezervDokumenti.sqlPonubdaRez_html_osn_MsSql.SQL.Text
        else dmRezervDokumenti.sqlPonudbaRez_html.SQL.Text := dmRezervDokumenti.sqlPonudbaRez_html.SQL.Text + dmRezervDokumenti.sqlPonudbaRez_html_osn.SQL.Text;

      // Zlepimo v select še vse ostale storitve
      tempSQL := '';
      for j := 0 to TRezervacijeDodatneStoritveList.Count - 1 do
      begin

        tempSQL := tempSQL + ' UNION ALL SELECT ';
        tempSQL := tempSQL + IntToStr(TRezervacijeDodatneStoritveList[j].ObratID) + ' AS OBRAT_ID, 0 AS TIP_PROSTOR_ID, 0 AS REZERVACIJA_ID, ';
        tempSQL := tempSQL + IntToStr(TRezervacijeDodatneStoritveList[j].VrstaStoritve) + ' AS VRSTA_STORITVE,';
        tempSQL := tempSQL + IntToStr(TRezervacijeDodatneStoritveList[j].StoritevID) + ' AS STORITEV_ID, ';
        if TRezervacijeDodatneStoritveList[j].VrstaStoritve >= 100000
          then tempSQL := tempSQL + QuotedStr(TRezervacijeDodatneStoritveList[j].Naziv) + ' AS NAZIV, '
          else tempSQL := tempSQL + QuotedStr('') + ' AS NAZIV, ';
        tempSQL := tempSQL + ' 0 AS POGODBA_ID, ';
        if TRezervacijeDodatneStoritveList[j].DatumOd <> NullDate
          then tempSQL := tempSQL + FormatSQLDate(TRezervacijeDodatneStoritveList[j].DatumOd) + ' AS DATUM_OD, '
          else tempSQL := tempSQL + ' NULL AS DATUM_OD, ';
        if TRezervacijeDodatneStoritveList[j].DatumDo <> NullDate
          then tempSQL := tempSQL + FormatSQLDate(TRezervacijeDodatneStoritveList[j].DatumDo) + ' AS DATUM_DO, '
          else tempSQL := tempSQL + ' NULL AS DATUM_DO, ';
        tempSQL := tempSQL + IntToStr(TRezervacijeDodatneStoritveList[j].StDni) + ' AS DNI, ';
        tempSQL := tempSQL + IntToStr(TRezervacijeDodatneStoritveList[j].Kolicina) + ' AS OSEB, ';
        tempSQL := tempSQL + '0.0 AS POPUST, ';
        tempSQL := tempSQL + '0.0 AS POPUST_PROC, ';
        str(TRezervacijeDodatneStoritveList[j].Cena: 13: 2, Cena_str);
        tempSQL := tempSQL + Cena_str + ' AS CENA, ';
        str(TRezervacijeDodatneStoritveList[j].Vrednost: 13: 2, Cena_str);
        tempSQL := tempSQL + Cena_str + ' AS VRED ';
        if not MsSQL then tempSQL := tempSQL + ' FROM DUAL ' + sLineBreak;

      end;
      tempSQL1 := dmRezervDokumenti.sqlPonudbaRez_html.SQL.Text;
      tempSQL1 := Replace(tempSQL1, '--OSTALE_STORITVE_REPLACE', tempSQL, False);

      // Naredimo še korekcijo DATUM_OD, DATUM_DO
      tempSQL := '';
      tempSQL := tempSQL + ' CASE WHEN (VRSTA_STORITVE = 4 AND 1 = ' + nastTtSkrijDatum + ') THEN NULL';
      if SifPrijavnina_prm <> 0 then tempSQL := tempSQL + ' WHEN (VRSTA_STORITVE = 5 AND STORITEV_ID = ' + IntToStr(SifPrijavnina_prm) + ' and 1 = ' + nastPrijavSkrijDatum + ') THEN NULL ';
      if MSSQL
        then tempSQL := tempSQL + ' ELSE MIN(CAST(DATUM_OD AS DATETIME)) END DATUM_OD,'
        else tempSQL := tempSQL + ' ELSE MIN(DATUM_OD) END DATUM_OD,';

      tempSQL := tempSQL + ' CASE WHEN (VRSTA_STORITVE = 4 AND 1 = ' + nastTtSkrijDatum + ') THEN NULL';
      if SifPrijavnina_prm <> 0 then tempSQL := tempSQL + ' WHEN (VRSTA_STORITVE = 5 AND STORITEV_ID = ' + IntToStr(SifPrijavnina_prm) + ' and 1 = ' + nastPrijavSkrijDatum + ') THEN NULL ';
      tempSQL := tempSQL + ' ELSE MAX(DATUM_DO) END DATUM_DO,';

      if MSSQL
        then tempSQL1 := Replace(tempSQL1, '/*DATUM_REPLACE*/ MIN(CAST(DATUM_OD AS DATETIME)) AS DATUM_OD, MAX(DATUM_DO) AS DATUM_DO, /*DATUM_REPLACE*/', tempSQL, False)
        else tempSQL1 := Replace(tempSQL1, '/*DATUM_REPLACE*/ MIN(DATUM_OD) AS DATUM_OD, MAX(DATUM_DO) AS DATUM_DO, /*DATUM_REPLACE*/', tempSQL, False);

      dmRezervDokumenti.sqlPonudbaRez_html.SQL.Text := tempSQL1;

      dmRezervDokumenti.sqlPonudbaRez_html.SQL.Append(' ) X ');
      if isGrpBy // Grupirano po obratu
        then dmRezervDokumenti.sqlPonudbaRez_html.SQL.Append(sql3 + ' ORDER BY OBRAT_ID, VRSTA_STORITVE ')
        else dmRezervDokumenti.sqlPonudbaRez_html.SQL.Append(sql3 + ' ORDER BY VRSTA_STORITVE ');

//      AssignFile(myFile, GetCurrentDir +'\SQL_LOG.txt');
//      ReWrite(myFile);
//
//      WriteLn(myFile, dmRezervDokumenti.sqlPonudbaRez_html.SQL.Text);
//      CloseFile(myFile);

      dmRezervDokumenti.sqlPonudbaRez_html.ParamByName('POGODBA_ID').AsInteger := pPogodbaID;
      dmRezervDokumenti.sqlPonudbaRez_html.ParamByName('PLACNIK_ID').AsInteger := plac_id;
      dmRezervDokumenti.sqlPonudbaRez_html.Active := True;

      ponudba_html := '';

      if not Assigned(qryWork) then qryWork := TdmSQL.Create(nil);

      while not dmRezervDokumenti.sqlPonudbaRez_html.Eof do
      begin

        templ := rezervacijePonudba_htmlFromList[i];

        // Èišèenje komentarjev, nastavitev in skupne vrstice
        StrFunc.ReplaceWide(templ,'<!--ROS_MICE_REZERVACIJE_STORITVE_START-->', '', false);
        StrFunc.ReplaceWide(templ,'<!--ROS_MICE_REZERVACIJE_STORITVE_END-->', '', false);
        StrFunc.ReplaceWide(templ,nastTag, '', false);
        StrFunc.ReplaceWide(templ,skupajTag, '', false);

        if isGrpBy then StrFunc.ReplaceWide(templ, groupHeader, '', false);

        // Glava po Obrat ID - na vrhu enega tipa izpiše neko naslovno vratico
        if isGrpBy and
           (lastGroupByID <> dmRezervDokumenti.sqlPonudbaRez_html.FieldByName('OBRAT_ID').AsInteger) then
        begin
//            zapTip := 1;
          lastGroupByID := dmRezervDokumenti.sqlPonudbaRez_html.FieldByName('OBRAT_ID').AsInteger;

          grpHeadHtml := groupHeader;
          StrFunc.ReplaceWide(grpHeadHtml,'<!--ROS_MICE_REZERVACIJE_GROUPBY_OBRAT_HEADER_START-->', '', false);
          StrFunc.ReplaceWide(grpHeadHtml,'<!--ROS_MICE_REZERVACIJE_GROUPBY_OBRAT_HEADER_END-->', '', false);

          StrFunc.ReplaceWide(grpHeadHtml,'$$OBRAT_ID$$', dmRezervDokumenti.sqlPonudbaRez_html.FieldByName('OBRAT_ID').AsString, false);
          if AnsiPos('$$NAZIV_OBRATA$$', grpHeadHtml) > 0 then
          begin
            PodajTujeNaziveStoritve(0, //Firma_id,
                                    mice_gl_jezik_sk,
                                    94,
                                    dmRezervDokumenti.sqlPonudbaRez_html.FieldByName('OBRAT_ID').AsInteger,
                                    Naz_rac,
                                    Naz_rez);

            // Zaradi save jemljem samo prevod iz raèuna!!!
            if Naz_rac <> '' then StrFunc.ReplaceWide(grpHeadHtml,'$$NAZIV_OBRATA$$', Naz_rac, false)
            else
            begin
              qryWork.SQL.Close;
              qryWork.Query('SELECT NAZIV FROM STR_MESTO WHERE STR_MESTO_ID = ' + dmRezervDokumenti.sqlPonudbaRez_html.FieldByName('OBRAT_ID').AsString, 'dbRecepc');
              if not qryWork.Prazno then Naz_rac := qryWork.SQL.Fields[0].AsString;
              qryWork.SQL.Close;
              StrFunc.ReplaceWide(grpHeadHtml,'$$NAZIV_OBRATA$$', Naz_rac, false);
            end;
          end;

          ponudba_html := ponudba_html + grpHeadHtml;
        end;

        // zamenjava ene vrstice
        if JeRezervacijaStoritvePoljePrisotno('$$STORITEV$$') then
        begin
          if dmRezervDokumenti.sqlPonudbaRez_html.FieldByName('NAZIV').AsString <> '' then
          begin
            StrFunc.ReplaceWide(templ,'$$STORITEV$$', dmRezervDokumenti.sqlPonudbaRez_html.FieldByName('NAZIV').AsString, False);
          end else
          begin
            // Prevod naziva storitve
            PodajTujeNaziveStoritve(Firma_id,
                                    mice_gl_jezik_sk,
                                    dmRezervDokumenti.sqlPonudbaRez_html.FieldByName('VRSTA_STORITVE').AsInteger,
                                    dmRezervDokumenti.sqlPonudbaRez_html.FieldByName('STORITEV_ID').AsInteger,
                                    Naz_rac,
                                    Naz_rez);
            // Èe gre za bivanje dodamo še tip prostora
            Naz_rac1 := '';
            Naz_rez1 := '';
            if dmRezervDokumenti.sqlPonudbaRez_html.FieldByName('VRSTA_STORITVE').AsInteger = 3 then
            begin
              PodajTujeNaziveStoritve(0, //Firma_id,
                                    mice_gl_jezik_sk,
                                    95,
                                    dmRezervDokumenti.sqlPonudbaRez_html.FieldByName('TIP_PROSTOR_ID').AsInteger,
                                    Naz_rac1,
                                    Naz_rez1);
              if (Naz_rac1 = '') and (Naz_rez1 = '') then
              begin
                qryWork.SQL.Close;
                qryWork.Query('SELECT NAZIV FROM TIP_PROSTOR WHERE TIP_PROSTOR_ID = ' + dmRezervDokumenti.sqlPonudbaRez_html.FieldByName('TIP_PROSTOR_ID').AsString, 'dbRecepc');
                if not qryWork.Prazno then Naz_rez1 := qryWork.SQL.Fields[0].AsString;
                qryWork.SQL.Close;
              end;

              if Naz_rez <> '' then
              begin
                if Naz_rez1 <> '' then StrFunc.ReplaceWide(templ,'$$STORITEV$$', Naz_rez + ' - ' + Naz_rez1, false)
                else if Naz_rac1 <> '' then StrFunc.ReplaceWide(templ,'$$STORITEV$$', Naz_rez  + ' - ' + Naz_rac1, false)
                else StrFunc.ReplaceWide(templ,'$$STORITEV$$', Naz_rez, false)
              end
              else if Naz_rac <> '' then
              begin
                if Naz_rez1 <> '' then StrFunc.ReplaceWide(templ,'$$STORITEV$$', Naz_rac + ' - ' + Naz_rez1, false)
                else if Naz_rac1 <> '' then StrFunc.ReplaceWide(templ,'$$STORITEV$$', Naz_rac  + ' - ' + Naz_rac1, false)
                else StrFunc.ReplaceWide(templ,'$$STORITEV$$', Naz_rac, false);
              end else
              begin
                if Naz_rez1 <> '' then
                  StrFunc.ReplaceWide(templ,
                                       '$$STORITEV$$',
                                       NazivStoritve(dmRezervDokumenti.sqlPonudbaRez_html.FieldByName('VRSTA_STORITVE').AsInteger,
                                                     dmRezervDokumenti.sqlPonudbaRez_html.FieldByName('STORITEV_ID').AsInteger) + ' - ' + Naz_rez1,
                                       false)
                else if Naz_rac1 <> '' then
                  StrFunc.ReplaceWide(templ,
                                       '$$STORITEV$$',
                                       NazivStoritve(dmRezervDokumenti.sqlPonudbaRez_html.FieldByName('VRSTA_STORITVE').AsInteger,
                                                     dmRezervDokumenti.sqlPonudbaRez_html.FieldByName('STORITEV_ID').AsInteger) + ' - ' + Naz_rac1,
                                       false)
                else
                  StrFunc.ReplaceWide(templ,
                                       '$$STORITEV$$',
                                       NazivStoritve(dmRezervDokumenti.sqlPonudbaRez_html.FieldByName('VRSTA_STORITVE').AsInteger,
                                                     dmRezervDokumenti.sqlPonudbaRez_html.FieldByName('STORITEV_ID').AsInteger),
                                       false)
              end;
            end else
            begin
              if Naz_rez <> '' then StrFunc.ReplaceWide(templ,'$$STORITEV$$', Naz_rez, false)
              else if Naz_rac <> '' then StrFunc.ReplaceWide(templ,'$$STORITEV$$', Naz_rac, false)
              else StrFunc.ReplaceWide(templ,
                                       '$$STORITEV$$',
                                       NazivStoritve(dmRezervDokumenti.sqlPonudbaRez_html.FieldByName('VRSTA_STORITVE').AsInteger,
                                                     dmRezervDokumenti.sqlPonudbaRez_html.FieldByName('STORITEV_ID').AsInteger),
                                       false);
            end;
          end;
        end;

        if JeRezervacijaStoritvePoljePrisotno('$$DATUM$$') then
        begin
          if (dmRezervDokumenti.sqlPonudbaRez_html.FieldByName('DATUM_OD').AsString = '') and
             (dmRezervDokumenti.sqlPonudbaRez_html.FieldByName('DATUM_DO').AsString = '') then
          begin
            StrFunc.ReplaceWide(templ,'$$DATUM$$', '',false);
          end else
          begin
            if dmRezervDokumenti.sqlPonudbaRez_html.FieldByName('DATUM_OD').AsDateTime <> dmRezervDokumenti.sqlPonudbaRez_html.FieldByName('DATUM_DO').AsDateTime then
              StrFunc.ReplaceWide(templ,'$$DATUM$$', FormatDateTime('dd.mm.yyyy',dmRezervDokumenti.sqlPonudbaRez_html.FieldByName('DATUM_OD').AsDateTime) + ' - ' + FormatDateTime('dd.mm.yyyy',dmRezervDokumenti.sqlPonudbaRez_html.FieldByName('DATUM_DO').AsDateTime),false)
            else
              StrFunc.ReplaceWide(templ,'$$DATUM$$', FormatDateTime('dd.mm.yyyy',dmRezervDokumenti.sqlPonudbaRez_html.FieldByName('DATUM_OD').AsDateTime),false);
          end;
        end;

        PodajTarifoInProcentStoritve(dmRezervDokumenti.sqlPonudbaRez_html.FieldByName('VRSTA_STORITVE').AsInteger,
                                     dmRezervDokumenti.sqlPonudbaRez_html.FieldByName('STORITEV_ID').AsInteger,
                                     Tarifa,
                                     ProcentTarifa);

        // Dodamo podatke za davek v polje
        DodajDavek (Tarifa,
                    '', //dmRezervDokumenti.sqlPonudbaRez_html.FieldByName('TARIFA_NAZIV').AsString - tega tukaj nimam
                    (dmRezervDokumenti.sqlPonudbaRez_html.FieldByName('VRED').AsFloat * 100 / (100 + ProcentTarifa)),
                    ProcentTarifa,
                    (dmRezervDokumenti.sqlPonudbaRez_html.FieldByName('VRED').AsFloat - (dmRezervDokumenti.sqlPonudbaRez_html.FieldByName('VRED').AsFloat * 100 / (100 + ProcentTarifa)))
                   );

        if JeRezervacijaStoritvePoljePrisotno('$$DNI$$') then
        begin
          if (dmRezervDokumenti.sqlPonudbaRez_html.FieldByName('VRSTA_STORITVE').AsInteger >= 100000) or
             ((dmRezervDokumenti.sqlPonudbaRez_html.FieldByName('VRSTA_STORITVE').AsInteger = 5) and (dmRezervDokumenti.sqlPonudbaRez_html.FieldByName('STORITEV_ID').AsInteger = SifPrijavnina_prm))
            then StrFunc.ReplaceWide(templ,'$$DNI$$', '', false)
            else StrFunc.ReplaceWide(templ,'$$DNI$$', FloatToStr(Trunc(dmRezervDokumenti.sqlPonudbaRez_html.FieldByName('DATUM_DO').AsDateTime - dmRezervDokumenti.sqlPonudbaRez_html.FieldByName('DATUM_OD').AsDateTime)), false);
        end;


        if JeRezervacijaStoritvePoljePrisotno('$$TARIFA$$') then
        begin
          StrFunc.ReplaceWide(templ,'$$TARIFA$$', FormatFloat('##,###,##0.00', ProcentTarifa), false);
        end;

        if JeRezervacijaStoritvePoljePrisotno('$$DDV$$') then
        begin
          StrFunc.ReplaceWide(templ,'$$DDV$$', FormatFloat('##,###,##0.00', dmRezervDokumenti.sqlPonudbaRez_html.FieldByName('VRED').AsFloat -
                                                                         (dmRezervDokumenti.sqlPonudbaRez_html.FieldByName('VRED').AsFloat * 100 / (100 + ProcentTarifa))),
                              False);
        end;

        if JeRezervacijaStoritvePoljePrisotno('$$KOLICINA$$') then
        begin
          StrFunc.ReplaceWide(templ,'$$KOLICINA$$', FloatToStr(dmRezervDokumenti.sqlPonudbaRez_html.FieldByName('OSEB').AsInteger), false);
        end;

        if JeRezervacijaStoritvePoljePrisotno('$$POPUST$$') then
        begin
          StrFunc.ReplaceWide(templ,'$$POPUST$$', FormatFloat('##,###,##0', dmRezervDokumenti.sqlPonudbaRez_html.FieldByName('POPUST').AsFloat) + '%', false);
        end;

        if JeRezervacijaStoritvePoljePrisotno('$$CENA$$') then
        begin
          StrFunc.ReplaceWide(templ,'$$CENA$$', FormatFloat('##,###,##0.00', dmRezervDokumenti.sqlPonudbaRez_html.FieldByName('CENA').AsFloat), false);
        end;

        if JeRezervacijaStoritvePoljePrisotno('$$VREDNOST$$') then
        begin
          StrFunc.ReplaceWide(templ,'$$VREDNOST$$', FormatFloat('##,###,##0.00', dmRezervDokumenti.sqlPonudbaRez_html.FieldByName('VRED').AsFloat), false);
        end;

        if JeRezervacijaStoritvePoljePrisotno('$$VREDBREZDDV$$') then
        begin
          StrFunc.ReplaceWide(templ,'$$VREDBREZDDV$$', FormatFloat('##,###,##0.00', (dmRezervDokumenti.sqlPonudbaRez_html.FieldByName('VRED').AsFloat * 100 / (100 + ProcentTarifa))), false);
        end;

        ponudba_html := ponudba_html + templ;

        loc_skupajBivanjeVrednostStor := loc_skupajBivanjeVrednostStor + dmRezervDokumenti.sqlPonudbaRez_html.FieldByName('VRED').AsFloat;
        loc_skupajBivanjeVrednostStorBrezDDV := loc_skupajBivanjeVrednostStorBrezDDV + (dmRezervDokumenti.sqlPonudbaRez_html.FieldByName('VRED').AsFloat * 100 / (100 + ProcentTarifa));
        loc_skupajBivanjeDDV := loc_skupajBivanjeDDV + dmRezervDokumenti.sqlPonudbaRez_html.FieldByName('VRED').AsFloat -
                                                       (dmRezervDokumenti.sqlPonudbaRez_html.FieldByName('VRED').AsFloat * 100 / (100 + ProcentTarifa));

        dmRezervDokumenti.sqlPonudbaRez_html.Next;
      end;

//      // Lastne dodatne storitve, dodatne storitve iz opomb in TT in prijavnina - zaenkrat ne dodajamo, ker tam nimamo davka. Tukaj pa rabimo davek ker delamo z neto cenami.
//
//      // Sortiranje liste po vrsti storitve
//      TRezervacijeDodatneStoritveList.Sort(TComparer<TDodatneStoritve>.Construct(  function(const Left, Right: TDodatneStoritve): Integer
//                                                            begin
//                                                              if Left.VrstaStoritve < Right.VrstaStoritve then
//                                                                Result := -1
//                                                              else if Left.VrstaStoritve > Right.VrstaStoritve then
//                                                                Result := 1
//                                                              else
//                                                                Result := 0;
//                                                            end));
//
//      for j := 0 to TRezervacijeDodatneStoritveList.Count - 1 do
//      begin
//
//        templ := rezervacijePonudba_htmlFromList[i];
//
//        // Èišèenje komentarjev, nastavitev in skupne vrstice
//        StrFunc.ReplaceWide(templ,'<!--ROS_MICE_REZERVACIJE_STORITVE_START-->', '', false);
//        StrFunc.ReplaceWide(templ,'<!--ROS_MICE_REZERVACIJE_STORITVE_END-->', '', false);
//        StrFunc.ReplaceWide(templ,nastTag, '', false);
//        StrFunc.ReplaceWide(templ,skupajTag, '', false);
//
//        // zamenjava ene vrstice
//        if JeRezervacijaStoritvePoljePrisotno('$$STORITEV$$') then
//        begin
//          if TRezervacijeDodatneStoritveList[j].VrstaStoritve = 5 {* Prijavnina *} then
//          begin
//            PodajTujeNaziveStoritve(Firma_id, mice_gl_jezik_sk, 5, SifPrijavnina_prm, Naz_rac, Naz_rez);
//            if Naz_rez<>'' then
//              NazivStor := Naz_rez
//            else if Naz_rac<>'' then
//              NazivStor := Naz_rac
//            else
//              NazivStor := NazivStoritve(5,SifPrijavnina_prm);
//          end
//          else if TRezervacijeDodatneStoritveList[j].VrstaStoritve = 4 {* TT *} then
//          begin
//            PodajTujeNaziveStoritve(Firma_id, mice_gl_jezik_sk, 4, TRezervacijeDodatneStoritveList[j].StoritevID, Naz_rac, Naz_rez);
//            if Naz_rez<>'' then
//              NazivStor := Naz_rez
//            else if Naz_rac<>'' then
//              NazivStor := Naz_rac
//            else
//              NazivStor := NazivStoritve(4,TRezervacijeDodatneStoritveList[j].StoritevID);
//          end
//          else NazivStor := TRezervacijeDodatneStoritveList[j].Naziv;
//
//          StrFunc.ReplaceWide(templ, '$$STORITEV$$', NazivStor, False);
//        end;
//
//        if JeRezervacijaStoritvePoljePrisotno('$$DATUM$$') then
//        begin
//          if (TRezervacijeDodatneStoritveList[j].DatumOd = NullDate) or (TRezervacijeDodatneStoritveList[j].DatumDo = NullDate)
//            then StrFunc.ReplaceWide(templ,'$$DATUM$$', ' ', False)
//          else begin
//            if (TRezervacijeDodatneStoritveList[j].DatumOd <> TRezervacijeDodatneStoritveList[j].DatumDo) and (TRezervacijeDodatneStoritveList[j].VrstaStoritve <> 5) then
//              StrFunc.ReplaceWide(templ,'$$DATUM$$', FormatDateTime('dd.mm.yyyy', TRezervacijeDodatneStoritveList[j].DatumOd) + ' - ' + FormatDateTime('dd.mm.yyyy', TRezervacijeDodatneStoritveList[j].DatumDo), False)
//            else
//              StrFunc.ReplaceWide(templ,'$$DATUM$$', FormatDateTime('dd.mm.yyyy', TRezervacijeDodatneStoritveList[j].DatumOd), False);
//          end;
//        end;
//
////        if JeRezervacijaStoritvePoljePrisotno('$$TARIFA$$') or JeRezervacijaStoritvePoljePrisotno('$$DDV$$')  then
////          PodajTarifoInProcentStoritve(dmRezervDokumenti.sqlPonudbaRez_html.FieldByName('VRSTA_STORITVE').AsInteger,
////                                       dmRezervDokumenti.sqlPonudbaRez_html.FieldByName('STORITEV_ID').AsInteger,
////                                       Tarifa,
////                                       ProcentTarifa);
//
//        if JeRezervacijaStoritvePoljePrisotno('$$DNI$$') then
//        begin
//          if TRezervacijeDodatneStoritveList[j].VrstaStoritve = 5 {* Prijavnina - Dni je vedno 1 *}
//            then StrFunc.ReplaceWide(templ,'$$DNI$$', '1', false)
//          else if TRezervacijeDodatneStoritveList[j].VrstaStoritve = 4 {* TT *}
//            then StrFunc.ReplaceWide(templ,'$$DNI$$', FloatToStr(Trunc(TRezervacijeDodatneStoritveList[j].StDni)), false)
//          else if TRezervacijeDodatneStoritveList[j].VrstaStoritve < 0 {* lastne storitve*}
//            then StrFunc.ReplaceWide(templ,'$$DNI$$', ' ', false)
//          else StrFunc.ReplaceWide(templ,'$$DNI$$', FloatToStr(Trunc(TRezervacijeDodatneStoritveList[j].DatumDo - TRezervacijeDodatneStoritveList[j].DatumOd)), false);
//        end;
//
//
//        if JeRezervacijaStoritvePoljePrisotno('$$TARIFA$$')
//          then StrFunc.ReplaceWide(templ, '$$TARIFA$$',' ', false);
//
//        if JeRezervacijaStoritvePoljePrisotno('$$DDV$$')
//          then StrFunc.ReplaceWide(templ,'$$DDV$$', ' ', False);
//
//        if JeRezervacijaStoritvePoljePrisotno('$$KOLICINA$$')
//          then StrFunc.ReplaceWide(templ,'$$KOLICINA$$', FloatToStr(TRezervacijeDodatneStoritveList[j].Kolicina), False);
//
//        if JeRezervacijaStoritvePoljePrisotno('$$POPUST$$')
//          then StrFunc.ReplaceWide(templ,'$$POPUST$$', ' ', false);
//
//        if JeRezervacijaStoritvePoljePrisotno('$$CENA$$')
//          then StrFunc.ReplaceWide(templ,'$$CENA$$', FormatFloat('##,###,##0.00', TRezervacijeDodatneStoritveList[j].Cena), false);
//
//        if JeRezervacijaStoritvePoljePrisotno('$$VREDNOST$$')
//          then StrFunc.ReplaceWide(templ,'$$VREDNOST$$', FormatFloat('##,###,##0.00', TRezervacijeDodatneStoritveList[j].Vrednost), false);
//
//        if JeRezervacijaStoritvePoljePrisotno('$$VREDBREZDDV$$')
//          then StrFunc.ReplaceWide(templ,'$$VREDBREZDDV$$', ' ', false);
//
//        ponudba_html := ponudba_html + templ;
//
//        skupajVrednostStorBivanja := skupajVrednostStorBivanja + TRezervacijeDodatneStoritveList[j].Vrednost;
////        skupajVrednostStorBrezDDV := skupajVrednostStorBrezDDV + (dmRezervDokumenti.sqlPonudbaRez_html.FieldByName('VRED').AsFloat * 100 / (100 + ProcentTarifa));
//
//      end;

      // Skupaj tag se ne ponavlja zato ga damo na koncu
      if skupajTag <> '' then
      begin
        if popustiTag <> '' then
        begin
          templ := popustiTag;

          // Èišèenje komentarjev
          StrFunc.ReplaceWide(templ,'<!--ROS_MICE_REZERVACIJE_POP_PROV_START-->', '', false);
          StrFunc.ReplaceWide(templ,'<!--ROS_MICE_REZERVACIJE_POP_PROV_END-->', '', false);

          tempString := templ;
          templg := '';

          // Uporabimo popuste združene po nazivu
          for j := 0 to TPopustiGroupedList.Count -1 do
          begin
            tempString := templ;
            StrFunc.ReplaceWide(tempString,'$$NAZIV_POP_PROV$$', TPopustiGroupedList[j].Naziv, False);
            StrFunc.ReplaceWide(tempString,'$$SKUPAJ_VREDNOST_POP_PROV$$', FormatFloat('###,###,##0.00',  TPopustiGroupedList[j].Znesek), False);

            loc_skupajBivanjePopust := loc_skupajBivanjePopust + TPopustiGroupedList[j].Znesek;

            templg := templg + tempString;
          end;
          // Zamenjava popustiTag z dejanskimi podatki
          StrFunc.ReplaceWide(skupajTag, popustiTag, templg, false)
        end;
        StrFunc.ReplaceWide(skupajTag,'<!--ROS_MICE_REZERVACIJE_STORITVE_NOGA_START-->', '', false);
        StrFunc.ReplaceWide(skupajTag,'<!--ROS_MICE_REZERVACIJE_STORITVE_NOGA_END-->', '', false);
        StrFunc.ReplaceWide(skupajTag,'$$SKUPAJ_VREDNOST_STORITEV_BREZDDV$$', FormatFloat('###,###,##0.00',  loc_skupajBivanjeVrednostStorBrezDDV), false);
        StrFunc.ReplaceWide(skupajTag,'$$SKUPAJ_VREDNOST_STORITEV$$', FormatFloat('###,###,##0.00', loc_skupajBivanjeVrednostStor + loc_skupajBivanjePopust), false);
        StrFunc.ReplaceWide(skupajTag,'$$SKUPAJ_DDV$$', FormatFloat('###,###,##0.00', loc_skupajBivanjeDDV), false);
        StrFunc.ReplaceWide(skupajTag,'$$SKUPAJ_POPUST$$', FormatFloat('###,###,##0.00', loc_skupajBivanjePopust), false);

        ponudba_html := ponudba_html + skupajTag;
      end;

      SUM_skupajBivanjeVrednostStor := SUM_skupajBivanjeVrednostStor + loc_skupajBivanjeVrednostStor;
      SUM_skupajBivanjePopust := SUM_skupajBivanjePopust + loc_skupajBivanjePopust;
      SUM_skupajBivanjeDDV:= SUM_skupajBivanjeDDV + loc_skupajBivanjeDDV;

      rezervacijePonudba_htmlToList.Add(ponudba_html);

    end;
  end;

  loc_skupajBivanjePlacano := 0;
  // TODO: plaèila BIVANJA
end;

procedure PripraviDavcniPovzetekInPlacilaOpis(Firma_id, Destinacija_id, plac_id: Integer);
var
  i, j: Integer;
  templ, Naz_rez, tempString: WideString;
begin
  // Davèni povzetek
  if Assigned(davcni_povzetek_htmlToList)
    then davcni_povzetek_htmlToList.Clear
    else davcni_povzetek_htmlToList := TStringList.Create();
  if (davcni_povzetek_htmlFromList.Count > 0) then
  begin

    for i := 0  to davcni_povzetek_htmlFromList.Count - 1 do
    begin
      if TPovzetekDavkaList.Count > 0 then
      begin
        ponudba_html := '';

        // Sortiranje liste po TarifaID
        TPovzetekDavkaList.Sort(TComparer<TDavek>.Construct(  function(const Left, Right: TDavek): Integer
                                                              begin
                                                                if Left.TarifaID < Right.TarifaID then
                                                                  Result := -1
                                                                else if Left.TarifaID > Right.TarifaID then
                                                                  Result := 1
                                                                else
                                                                  Result := 0;
                                                              end));

        for j := 0 to TPovzetekDavkaList.Count - 1 do
        begin
          templ := davcni_povzetek_htmlFromList[i];

          // Èišèenje komentarjev, nastavitev in skupne vrstice
          StrFunc.ReplaceWide(templ,'<!--ROS_DAVCNI_POVZETEK_START-->', '', false);
          StrFunc.ReplaceWide(templ,'<!--ROS_DAVCNI_POVZETEK_END-->', '', false);
          StrFunc.ReplaceWide(templ,'$$TARIFA_ID$$', FloatToStr(TPovzetekDavkaList[j].TarifaID), false);
          StrFunc.ReplaceWide(templ,'$$NAZIV_DAVKA$$', TPovzetekDavkaList[j].Naziv, false);
          StrFunc.ReplaceWide(templ,'$$DAVEK_PROC$$', FormatFloat('##,###,##0.0', TPovzetekDavkaList[j].Procent), false);
          StrFunc.ReplaceWide(templ,'$$OSNOVA_ZA_DAVEK$$', FormatFloat('##,###,##0.00', TPovzetekDavkaList[j].Osnova), false);
          StrFunc.ReplaceWide(templ,'$$ZNESEK_DAVKA$$', FormatFloat('##,###,##0.00', TPovzetekDavkaList[j].DavekSkupaj), false);

          ponudba_html := ponudba_html + templ;
        end;
        davcni_povzetek_htmlToList.Add(ponudba_html);
      end else davcni_povzetek_htmlToList.Add('');

    end;
  end;

  // Plaèilni podatki
  opis_placila := '';
  if (Firma_id > 0) and (Destinacija_id > 0)  then
  begin
    PodajTujeNaziveInOpis(Firma_id, mice_gl_jezik_sk, 81, Destinacija_id, Naz_rez, tempString);

    if tempString <> '' then
    begin
      opis_placila := tempString;                                           // Opis - informacije za plaèilo, podatki prejemnika

      StrFunc.ReplaceWide(opis_placila,'##06', mice_gl_st_dogodka + '-' + IntToStr(plac_id),false);       // številka dogodka
      StrFunc.ReplaceWide(opis_placila,'##18', mice_gl_datum_opcije, false);    // datum opcije
      StrFunc.ReplaceWide(opis_placila,'##41', '' ,false);                      // Procent akontacije
      StrFunc.ReplaceWide(opis_placila,'##42', '0,00€' ,false);               // TODO: vrednost akontacije za mice
      StrFunc.ReplaceWide(opis_placila,'$$235', '', false);                     // verzija za sklic - tega tukaj ni!
      StrFunc.ReplaceWide(opis_placila,'<img src=''data:image/jpeg;base64,$$231''/>', '', false);  // QR koda - za enkrat NE
      StrFunc.ReplaceWide(opis_placila,'$$231', '', false);                     // QR koda
      StrFunc.ReplaceWide(opis_placila,'$$247', SklicZaMiceSufix_prm, false);
    end;
  end;
end;

procedure PripraviPlacila(pMiceGlID, pPlacnikID: Integer);
var
  i: Integer;
  templ, nastTag, skupajTag: WideString;
  nastPlacSkrijZahteve, nastPlacSkrijPlacila: string;
  loc_skupaj_zahtevano, loc_skupaj_placano: Double;
  sqlWork: TFDQuery;
begin
  sqlWork := nil;
  try
  sqlWork := TFDQuery.Create(nil);
  sqlWork.ConnectionName := 'DBRECEPC';
  // Plaèila
  if Assigned(placila_htmlToList)
    then placila_htmlToList.Clear
    else placila_htmlToList := TStringList.Create();
  if (placila_htmlFromList.Count > 0) then
  begin
    for i := 0  to placila_htmlFromList.Count - 1 do
    begin
      templ := placila_htmlFromList[i];

      // Preberemo nastavitve
      nastTag := NajdiHtmlMedKomentarji (templ, '<!--ROS_PLACILA_NASTAVITVE_START-->', '<!--ROS_PLACILA_NASTAVITVE_END-->');
      KreirajTabeloNastavitev(nastTag, '<!--ROS_PLACILA_NASTAVITVE_START-->{', '}<!--ROS_PLACILA_NASTAVITVE_END-->');

      nastPlacSkrijZahteve := VrniNastavitev('SKRIJ_ZAHTEVE');
      nastPlacSkrijPlacila :=  VrniNastavitev('SKRIJ_PLACILA');

      // Poišèemo skupno vrstico, ki se ne ponovi
      skupajTag := NajdiHtmlMedKomentarji (templ, '<!--ROS_PLACILA_NOGA_START-->', '<!--ROS_PLACILA_NOGA_END-->');
//      sqlWork.SQL.Text := 'SELECT * FROM MICE_PLACILA WHERE MICEGL_AI = :MICEGL_AI AND (PARTNER_ID = :PLACNIK_ID OR 0 = :PARTNER_ID) ';
      sqlWork.Close;
      sqlWork.SQL.Text := 'SELECT MICE_PLACILA.MICEGL_AI, MICE_PLACILA.PARTNER_ID, PARTNER.NAZIV AS PARTNER_NAZIV, MICE_PLACILA.ZAHTEVANO, MICE_PLACILA.PROCENT, ' +
                          '       MICE_PLACILA.ZNESEK, MICE_PLACILA.DATUM_PLAC, MICE_PLACILA.FAKTURA_ID, MICE_PLACILA.TIP_VNOSA, MICE_PLACILA.TEKST ' +
                          'FROM MICE_PLACILA ' +
                          'INNER JOIN PARTNER ON PARTNER.PARTNER_ID = MICE_PLACILA.PARTNER_ID ' +
                          'WHERE MICE_PLACILA.MICEGL_AI = :MICEGL_AI AND (MICE_PLACILA.PARTNER_ID = :PLACNIK_ID OR 0 = :PLACNIK_ID)';
      if nastPlacSkrijZahteve = '1' then sqlWork.SQL.Text := sqlWork.SQL.Text + ' AND TIP_VNOSA <> 0';
      if nastPlacSkrijPlacila = '1' then sqlWork.SQL.Text := sqlWork.SQL.Text + ' AND TIP_VNOSA <> 1';
      sqlWork.SQL.Text := sqlWork.SQL.Text + ' ORDER BY MICE_PLACILA.MICEPLACILO_AI';

      sqlWork.ParamByName('MICEGL_AI').AsInteger := pMiceGlID;
      sqlWork.ParamByName('PLACNIK_ID').AsInteger := pPlacnikID; // Na maski izbran plaènik
      sqlWork.Active := True;

      loc_skupaj_zahtevano := 0;
      loc_skupaj_placano := 0;
      if sqlWork.RecordCount > 0 then
      begin
        ponudba_html := '';
        while not sqlWork.Eof do
        begin
          templ := placila_htmlFromList[i];

          // Èišèenje komentarjev, nastavitev in skupne vrstice
          StrFunc.ReplaceWide(templ,'<!--ROS_PLACILA_START-->', '', false);
          StrFunc.ReplaceWide(templ,'<!--ROS_PLACILA_END-->', '', false);
          StrFunc.ReplaceWide(templ,nastTag, '', false);
          StrFunc.ReplaceWide(templ,skupajTag, '', false);

          if sqlWork.FieldByName('TIP_VNOSA').AsInteger = 0 then StrFunc.ReplaceWide(templ,'$$TIP_VNOSA_OPIS$$', 'Zahteva', false)
          else if sqlWork.FieldByName('TIP_VNOSA').AsInteger = 1 then StrFunc.ReplaceWide(templ,'$$TIP_VNOSA_OPIS$$', 'Plaèilo', false);
          StrFunc.ReplaceWide(templ,'$$PLACNIK_ID$$', sqlWork.FieldByName('PARTNER_ID').AsString, false);
          StrFunc.ReplaceWide(templ,'$$PLACNIK_NAZIV$$', sqlWork.FieldByName('PARTNER_NAZIV').AsString, false);
          if sqlWork.FieldByName('PROCENT').AsInteger > 0
            then StrFunc.ReplaceWide(templ,'$$PROCENT_ZAHTEVANO$$', IntToStr(sqlWork.FieldByName('PROCENT').AsInteger), false)
            else StrFunc.ReplaceWide(templ,'$$PROCENT_ZAHTEVANO$$', '', false);
          StrFunc.ReplaceWide(templ,'$$ZNESEK_ZAHTEVANO$$', FormatFloat('##,###,##0.00', sqlWork.FieldByName('ZAHTEVANO').AsFloat), false);
          StrFunc.ReplaceWide(templ,'$$ZNESEK_PLACANO$$', FormatFloat('##,###,##0.00', sqlWork.FieldByName('ZNESEK').AsFloat), false);
          StrFunc.ReplaceWide(templ,'$$DATUM$$', FormatDateTime('dd.mm.yyyy', sqlWork.FieldByName('DATUM_PLAC').AsFloat), false);
          StrFunc.ReplaceWide(templ,'$$TEKST$$', sqlWork.FieldByName('TEKST').AsString, false);
          StrFunc.ReplaceWide(templ,'$$ST_FAKTURE$$', sqlWork.FieldByName('FAKTURA_ID').AsString, false);

          loc_skupaj_zahtevano :=  loc_skupaj_zahtevano + sqlWork.FieldByName('ZAHTEVANO').AsFloat;
          loc_skupaj_placano := loc_skupaj_placano + sqlWork.FieldByName('ZNESEK').AsFloat;

          ponudba_html := ponudba_html + templ;

          sqlWork.Next;
        end;

        SUM_skupaj_zahtevano := SUM_skupaj_zahtevano + loc_skupaj_zahtevano;
        SUM_skupaj_placano := SUM_skupaj_placano + loc_skupaj_placano;

        // Skupaj tag se ne ponavlja zato ga damo na koncu
        if skupajTag <> '' then
        begin
          StrFunc.ReplaceWide(skupajTag,'<!--ROS_PLACILA_NOGA_START-->', '', false);
          StrFunc.ReplaceWide(skupajTag,'<!--ROS_PLACILA_NOGA_END-->', '', false);
          StrFunc.ReplaceWide(skupajTag,'$$SKUPAJ_ZAHTEVANO$$', FormatFloat('###,###,##0.00',  loc_skupaj_zahtevano), false);
          StrFunc.ReplaceWide(skupajTag,'$$SKUPAJ_PLACANO$$', FormatFloat('###,###,##0.00',  loc_skupaj_placano), false);
          if loc_skupaj_zahtevano <> 0
            then StrFunc.ReplaceWide(skupajTag,'$$SKUPAJ_OSTANEK$$', FormatFloat('###,###,##0.00', loc_skupaj_zahtevano - loc_skupaj_placano), false)
            else StrFunc.ReplaceWide(skupajTag,'$$SKUPAJ_OSTANEK$$', FormatFloat('###,###,##0.00', 0), false);

          ponudba_html := ponudba_html + skupajTag;
        end;

        placila_htmlToList.Add(ponudba_html);

      end else placila_htmlToList.Add('');
    end;
  end;
  finally
    FreeAndNil(sqlWork);
  end;
end;

procedure PripraviPodatkeMICE(pPogodbaID, pMiceGlID, pPlacnikID,  pJS, pPredlogaAi: Integer);
var
  tipPredloge, Firma_id, Destinacija_id, plac_id: Integer;
  qryWork, dmQryRezStor: TdmSQL;
begin
  qryWork := nil;
  dmQryRezStor := nil;
  try
    if Assigned(TPovzetekDavkaList)
      then TPovzetekDavkaList.Clear
      else TPovzetekDavkaList := TObjectList<TDavek>.Create(True);
    qryWork := TdmSQL.Create(nil);
    dmQryRezStor := TdmSQL.Create(nil);

    NaloziOsnovnePodatkeMICE(pPogodbaID,
                             pMiceGlID,
                             pPlacnikID,
                             pJS,
                             pPredlogaAi,
                             qryWork,
                             tipPredloge,
                             Firma_id,
                             Destinacija_id,
                             plac_id);

    PripraviMiceStoritve(pMiceGlID,
                         pPlacnikID,
                         tipPredloge,
                         Firma_id,
                         qryWork);

    PripraviMiceUrnik(pMiceGlID,
                      pPlacnikID,
                      qryWork);

    NaloziRezervacijeInPopuste(pPogodbaID,
                               plac_id,
                               Firma_id);

    PripraviRezervacijeStoritve(pPogodbaID,
                                pPlacnikID,
                                plac_id,
                                Firma_id,
                                qryWork,
                                dmQryRezStor);

    PripraviDavcniPovzetekInPlacilaOpis(Firma_id,
                                        Destinacija_id,
                                        plac_id);
    PripraviPlacila(pMiceGlID,
                    pPlacnikID);

    // Shranimo zadnje parametre s katerimi smo pridobili podatke
    lastMicePogodbaID := pPogodbaID;
    lastMiceGlID := pMiceGlID;
    lastMiceJS := pJS;
  finally
    FreeAndNil(qryWork);
    FreeAndNil(dmQryRezStor);
  end;
end;


procedure ZamenjajPoljaMICE(var pHTML: WideString; pParametri: Variant);
var
  s: WideString;
  i: Integer;
begin

  // Zamenjamo ponavljajoèe se HTML bloke z generirano vsebino
  ZamenjajBlokeHTML(pHTML, ponudba_htmlFromList, ponudba_htmlToList);
  ZamenjajBlokeHTML(pHTML, rezervacijePonudba_htmlFromList, rezervacijePonudba_htmlToList);
  ZamenjajBlokeHTML(pHTML, urnik_htmlFromList, urnik_htmlToList);
  ZamenjajBlokeHTML(pHTML, davcni_povzetek_htmlFromList, davcni_povzetek_htmlToList);
  ZamenjajBlokeHTML(pHTML, placila_htmlFromList, placila_htmlToList);

  // Na koncu naredimo zamenjavo parametrov ker pomeni, da bo zamenjalo tudi parametre znotraj ponavljajoèih se predlog
  if not VarIsNull(pParametri) then
  begin
    S := pHTML;
    for i := VarArrayLowBound(pParametri, 1) to VarArrayHighBound(pParametri, 1) do
    begin
      StrFunc.ReplaceWide(S,'$$'+IntToZeroStr(i+300, 3), pParametri[i], False);
    end;
    pHTML := s;
  end;

end;

function NajdiStoritveRepeatHTML (pHTML: WideString): WideString;
var
  STORITVE_REGEX: string;
  regexpr: TRegEx;
  match: TMatch;
begin
  if pHTML <> '' then
  begin
    STORITVE_REGEX := '<!--ROS_MICE_STORITVE_START-->([^<]*(?:<(?!!--ROS_MICE_STORITVE_END-->)[^<]*)*)<!--ROS_MICE_STORITVE_END-->';
    regexpr := TRegEx.Create(STORITVE_REGEX,[roIgnoreCase,roMultiline]);
    match := regexpr.Match(pHTML);
    if match.Success
      then Result := match.Value
      else Result := '';
  end
  else Result := '';

end;

function NajdiHtmlMedKomentarji (pHTML: WideString; pStartString, pEndString: string): WideString;
var
  STORITVE_REGEX: string;
  regexpr: TRegEx;
  match: TMatch;
  midend: string;
begin
  if pHTML <> '' then
  begin
    midend := '';
    if pEndString <> '' then
    begin
      if pEndString.StartsWith('<!--',True) and pEndString.EndsWith('-->',True)
        then midend := pEndString.Substring(Length('<!--'), Length(pEndString) - Length('<!--') - Length('-->'));
    end;
    STORITVE_REGEX := pStartString + '([^<]*(?:<(?!!--' + midend + '-->)[^<]*)*)' + pEndString;
    regexpr := TRegEx.Create(STORITVE_REGEX,[roIgnoreCase,roMultiline]);
    match := regexpr.Match(pHTML);
    if match.Success
      then Result := match.Value
      else Result := '';
  end
  else Result := '';

end;

function NajdiHtmlMedKomentarjiList (pHTML: WideString; pStartString, pEndString: string): TMatchCollection;
var
  STORITVE_REGEX: string;
  regexpr: TRegEx;
  matches: TMatchCollection;
  midend: string;
begin
  if pHTML <> '' then
  begin
    midend := '';
    if pEndString <> '' then
    begin
      if pEndString.StartsWith('<!--',True) and pEndString.EndsWith('-->',True)
        then midend := pEndString.Substring(Length('<!--'), Length(pEndString) - Length('<!--') - Length('-->'));
    end;
    STORITVE_REGEX := pStartString + '([^<]*(?:<(?!!--' + midend + '-->)[^<]*)*)' + pEndString;
    regexpr := TRegEx.Create(STORITVE_REGEX,[roIgnoreCase,roMultiline]);
    matches := regexpr.Matches(pHTML);
    Result := matches;

  end
  else Result := matches;

end;


procedure KreirajTabeloNastavitev(pNastavitve:string; pZacetek: string; pKonec: string);
var
  nastList, nastValueList: TStringList;
  i: Integer;
  par: TNameValuePair;
begin
  if Assigned(TNameValuePairList)
    then TNameValuePairList.Clear
    else TNameValuePairList:= TObjectList<TNameValuePair>.Create(True);

  if pNastavitve <> '' then
  begin
    // Poèistimo nastavitve komentarjev
    StrFunc.Replace(pNastavitve, pZacetek, '', false);
    StrFunc.Replace(pNastavitve, pKonec, '', false);

    nastList := TStringList.Create;
    try
      Split(';', Trim(pNastavitve), nastList);
      for i := 0 to nastList.Count - 1 do
      begin
        nastValueList := TStringList.Create;
        try
          Split('=', nastList[i], nastValueList);
          par := TNameValuePair.Create;
          if nastValueList.Count > 0 then
          begin
            par.Name := Trim(nastValueList[0]);
            if nastValueList.Count > 1
              then par.Value := Trim(nastValueList[1])
              else par.Value := '';
          end;
          TNameValuePairList.Add(par);
        finally
          nastValueList.Free;
        end;
      end;
    finally
      nastList.Free;
    end;

  end;
end;

function VrniNastavitev(pNastavitev: string): string;
var i: Integer;
begin
  Result := '';
  if Assigned(TNameValuePairList) then
  begin
    for i := 0 to TNameValuePairList.Count - 1 do
    begin
      if TNameValuePairList[i].Name = Trim(pNastavitev) then
      begin
        Result := TNameValuePairList[i].Value;
        Break;
      end;
    end;
  end;
end;


procedure Split(Delimiter: Char; Str: string; ListOfStrings: TStrings);
begin
   ListOfStrings.Clear;
   ListOfStrings.Delimiter       := Delimiter;
   ListOfStrings.StrictDelimiter := True; // Requires D2006 or newer.
   ListOfStrings.DelimitedText   := Str;
end;


procedure PoisciPoljaMiceStoritveIzHTML(pHtml: string);
begin
  PoisciPoljaIzHTML(pHtml, TPoljaMiceStoritveList);
end;

function JeVsajEnoPoljeMiceStoritveUporabljeno(): Boolean;
var
  i: Integer;
begin
  Result := False;
  if Assigned(TPoljaMiceStoritveList) then
  begin
    for i := 0 to TPoljaMiceStoritveList.Count - 1 do
    begin
      if TPoljaMiceStoritveList[i].Uporabljeno then
      begin
        Result := True;
        Break;
      end;
    end;
  end;
end;

procedure PoisciPoljaRezervacijaStoritveIzHTML(pHtml: string);
begin
  PoisciPoljaIzHTML(pHtml, TPoljaRezervacijeStoritveList);
end;

function JeMiceStoritvePoljePrisotno(pPolje: string): Boolean;
begin
  Result := JePoljePrisotno(pPolje, TPoljaMiceStoritveList);
end;

function JeRezervacijaStoritvePoljePrisotno(pPolje: string): Boolean;
begin
  Result := JePoljePrisotno(pPolje, TPoljaRezervacijeStoritveList);
end;

function PodajCenoPrijavnine(pObratId: Integer; pDatZac: TDateTime) : double;
var
  C_ai: LongInt;
begin
    Result := CenaStoritveNaDan(999999,pObratId,5,SifPrijavnina_prm,DefValuta_prm,pDatZac, C_ai);
end;

function TaksaOK (pPogodbaId: Integer) : boolean;
var dmsqlTT: TdmSQL;
begin
  result := true;

  if (pPogodbaId <> 0) then
  begin
    dmsqlTT := TdmSQL.Create(nil);
    try
      dmsqlTT.query(KonvertSQL.Prevedi_SQL('SELECT TT_V_CENI FROM POGODBA '+
                                           'WHERE POGODBA_ID='+IntToStr(pPogodbaId)),'DBRECEPC');
      if (not dmsqlTT.Prazno) then
      begin
        if (dmsqlTT.sql.FieldByName('TT_V_CENI').AsInteger = 1) then
        begin
          Result := False;
        end;
      end;
    finally
      FreeAndNil(dmsqlTT);
    end;
  end;
end;

function PrijavninaOK(pPogodbaId, pTipGost: Integer)  : boolean;
var dmsqlPR: TdmSQL;
begin
  result := True;

  if (pPogodbaId <> 0) then
  begin
    dmsqlPR := TdmSQL.Create(nil);
    try
      dmsqlPR.query(KonvertSQL.Prevedi_SQL(
                  'SELECT PRIJAVNINA, PRIJAVNINA_V_CENI FROM POGODBA '+
                  'WHERE POGODBA_ID='+IntToStr(pPogodbaId)),'DBRECEPC');
      if (not dmsqlPR.Prazno) then
      begin
//            PRIJAVNINA = 0 -- tip gosta; 1 -- NE; 2 -- DA

        if (dmsqlPR.sql.FieldByName('PRIJAVNINA').AsInteger = 0) then
        begin
          dmsqlPR.query(KonvertSQL.Prevedi_SQL(
                      'SELECT PRIJAVNINA FROM TIP_GOST '+
                      'WHERE TIP_GOST_ID='+IntToStr(pTipGost)),'DBRECEPC');

          if not dmsqlPR.Prazno and (dmsqlPR.sql.FieldByName('PRIJAVNINA').AsInteger = 0) then
            Result := False;
        end
        else if (dmsqlPR.sql.FieldByName('PRIJAVNINA').AsInteger = 1) OR (dmsqlPR.sql.FieldByName('PRIJAVNINA_V_CENI').AsInteger = 1) then
        begin
          Result := False;
        end;
      end;
    finally
      FreeAndNil(dmsqlPR);
    end;
  end;
end;


procedure DodajDavek (pTarifaID: Integer; pDavekNaziv: string; pOsnovaZaDDV, pDavekProc, pDavekZnesek: double);
var
  Td: TDavek;
  fnd: Boolean;
  i: Integer;
  sqlDavek: TdmSQL;
begin
  fnd := False;
  for i := 0 to TPovzetekDavkaList.Count - 1 do
  begin
    if TPovzetekDavkaList[i].TarifaID = pTarifaID then
    begin
      TPovzetekDavkaList[i].Osnova := TPovzetekDavkaList[i].Osnova + pOsnovaZaDDV;
      TPovzetekDavkaList[i].DavekSkupaj := TPovzetekDavkaList[i].DavekSkupaj + pDavekZnesek;
      fnd := True;
      Break;
    end;
  end;
  if not fnd then
  begin
    Td := TDavek.Create;
    if pDavekNaziv = '' then    // Pri storitvi nimam naziva zato ga poišèem
    begin
      sqlDavek := TdmSQL.Create(nil);
      try
        sqlDavek.query('SELECT NAZIV FROM TARIFA WHERE TARIFA_ID = ' + IntToStr(pTarifaID),'DBRECEPC');
        if (not sqlDavek.Prazno) then Td.Naziv := sqlDavek.SQL.Fields[0].AsString;
      finally
        FreeAndNil(sqlDavek);
      end;
    end else Td.Naziv := pDavekNaziv;
    Td.TarifaID := pTarifaID;
    Td.Procent := pDavekProc;
    Td.Osnova := pOsnovaZaDDV;
    Td.DavekSkupaj := pDavekZnesek;
    TPovzetekDavkaList.Add(Td);
  end;
end;


//sqlSort + 'MICE_TIP.SORT ASC, MICE_VR.MICE_TIP_ID ASC'
function DodajVejicoNaZacetek(pPreText, pText: string): string;
var s: string;
begin
  if pPreText <> ''
    then s := pPreText + ', ' + pText
    else s := pText;
  Result := s;
end;


initialization

finalization
  FreeAndNil(TNameValuePairList);
  FreeAndNil(TPoljaMiceStoritveList);
  FreeAndNil(TPoljaRezervacijeStoritveList);
  FreeAndNil(TRezervacijeDodatneStoritveList);
  FreeAndNil(TPovzetekDavkaList);
  FreeAndNil(TPopustiList);
  FreeAndNil(TPopustiGroupedList);
  FreeAndNil(TRezervacijeList);
  FreeAndNil(ponudba_htmlFromList);
  FreeAndNil(ponudba_htmlToList);
  FreeAndNil(urnik_htmlFromList);
  FreeAndNil(urnik_htmlToList);
  FreeAndNil(rezervacijePonudba_htmlFromList);
  FreeAndNil(rezervacijePonudba_htmlToList);
  FreeAndNil(davcni_povzetek_htmlFromList);
  FreeAndNil(davcni_povzetek_htmlToList);
  FreeAndNil(placila_htmlFromList);
  FreeAndNil(placila_htmlToList);

end.


