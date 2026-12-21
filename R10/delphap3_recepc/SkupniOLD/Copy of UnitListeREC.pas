unit UnitListeREC;

interface

Function ListaPartnerjev(var sifra:integer;var naziv:string):boolean;
Function ListaSTR_MEST(var sifra:integer;var naziv:string):boolean;
Function ListaTipovGosta(var sifra:integer;var naziv:string):boolean;
Function ListaJezikovnihSkupin(var sifra:integer;var naziv:string):boolean;
Function ListaValut(var sifra:integer;var naziv,oznaka:string):boolean;
Function ListaTipovSob(var sifra:integer;var naziv:string):boolean;
Function ListaPopustov(var sifra:integer;var naziv:string;var odstotek:double):boolean;
Function ListaVsehGostov(var st_gosta:integer;var naziv,naslov,kraj,rojen,opomba:string;var drzava:integer;var spol:string):Boolean;
Function ListaPrijavljenihGostov(var st_gosta:integer;var naziv,naslov,kraj,rojen,opomba:string;var prijava:integer):Boolean;
Function ListaPrijavGosta(st_gosta:integer;var prijava:integer):Boolean;
Function ListaVsehSob(obrat:integer;var Soba,Tip,status:integer):Boolean;
Function ListaZasedenihSob(obrat:integer;var Soba,Tip:integer):Boolean;
Function ListaSobTipa(obrat,tip:integer;var Soba,status:integer):Boolean;
Function ListaVsehDolocil(obrat:integer;var rezervacija,dolocilo:integer;var status:string):boolean;
Function ListaDolocilRezervacije(obrat,rezervacija:integer;var dolocilo:integer;var status:string):boolean;
Function ListaGostovSobe(obrat,soba:integer;var st_gosta:integer;var naziv,naslov,kraj,rojen,opomba:string;var prijavaId:integer):Boolean;
Function ListaGostovVSobi(obrat,soba:integer;var st_gosta:integer;var naziv,naslov,kraj,rojen,opomba:string;var prijavaId:integer):Boolean;
Function ListaDrzav(var sifra:integer;var naziv:string):boolean;
Function ListaPost(var sifra,naziv:string):boolean;
Function ListaRezerviranihSob(RezervacijaId,DolociloId:integer;var soba,tipp:integer):boolean;

Function NazivPartnerja(sifra:integer):string;
Function NazivTipaGosta(sifra:integer;var NacObrac,vrstacenik:integer):string;
Function NazivJezikovneSkupine(sifra:integer):string;
Function NazivValute(sifra:integer;var oznaka:string):string;
Function NazivTipaSobe(sifra:integer):string;
Function NazivPopusta(sifra:integer;var procent:double):string;
Function NazivDrzave(sifra:integer;var jezik,valuta:integer):string;
Function NazivPoste(sifra:string):string;
Function NazivStoritve(vrstastoritveId,storitevId:integer):string;

Function StatusSobe(obrat,prostor:integer):integer;
Function SobaObstaja(obrat,prostor:integer;var tip,status,nadstropje:integer):Boolean;
Function NajvecjeDolociloRezervacije(rezervacija:integer):integer;
Function SteviloDolocilRezervacije(rezervacija:integer):integer;
Function SteviloRezerviranihSob(rezervacija,dolocilo:integer):integer;
function KateraSobaRezervirana(RezervacijaID,DolociloID:Integer;var ali:integer):Integer;
function IzbiraRezerviraneSobe(RezervacijaID,DolociloID:LongInt;var ali:integer):Integer;
Function DolociloObstaja(RezervacijaId,DolociloId:integer;var status:string;var kolikooseb,kolikosob,koristioseb:integer):boolean;
Function PostaviKoristiOsebDolocila(RezervacijaId,DolociloId,vrednost:integer):boolean;
Function PostaviKoristiOsebProstori(RezervacijaId,DolociloId,TipPr,ProstorId:integer):boolean;
Function ZapisiPorociloKuhinji(obrat:integer;datum:tdatetime;prijava,prostor,kolz,kolk,kolv,storz,stork,storv:integer):boolean;
Function PodatkiGosta(st_gosta:integer;var naziv,naslov,kraj,rojen,opomba:string;var drzava:integer;var Spol:string):Boolean;
Function DatumZadnjegaObracuna(obrat:integer):TDateTime;
Function PogodbaVCenikuObstaja(sifra:integer):boolean;
Function PodatkiBivanjaPrijave(prijavaId:integer;var jezikId,valutaId,tipprostorId,prostorId,storitevId,Dajatev1Id,Dajatev2Id,PopustId,PogodbaId,cenikai,daj1ai,daj2ai:integer;var cena,cenad1,cenad2,popods:double):boolean;
Function PodatkiPrijave(prijavaId:integer;var jezikId,valutaId,sobaId,bivanjeId:integer):boolean;
Function SteviloPremestitev(PrijavaId:integer):integer;
Procedure BrisiStatusB(PrijavaId:integer);
Procedure BrisiDodatneStoritve(PrijavaId:integer;Datumod:TdateTime);
Procedure BrisiDolocenoStoritev(PrijavaId,PremestitevId:integer);
Procedure SpremeniNacinObracunaStoritvi(PrijavaId,PremestitevId:integer;novzapis:string);
Function AliJeSobaPrazna(obratId,SobaId:integer):boolean;
function DatumAktualnegaCenika(ObratId:integer):TDateTime;
function ObrokiGostaZaDan(ObratId,PrijavaId:integer;Datum:TDateTime;var Z,K,V:integer):Boolean;
//function LahkoStorniramPrijavo(ObratId,PrijavaId:integer):Boolean;
function AliObstajaKaksenRacun(PrijavaId:integer):Boolean;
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
                           NacObrac,PogodbaId,OsebaId:Integer):boolean;

implementation

uses FormSQL,AppGlob,DataSQL,SysUtils,Dialogs,Controls;

const database_ime='DBRECEPC';


Function ListaPartnerjev(var sifra:integer;var naziv:string):boolean;
var Rezultat:Variant;
begin
  if izbira('Partnerji','Partner;Naziv',Database_ime,
           ['Naziv=SELECT PARTNER_ID Partner, NAZIV Naziv, NAS_ULICA Naslov, POSTA_ID Pošta, NAZIVPOSTA Kraj, DAVCNASTEVILKA Davèna, OPOMBA Opomba, KON_OSEBA Kontakt FROM PARTNER;ORDER BY NAZIV;WHERE NAZIV LIKE ''$%'' ORDER BY NAZIV',
            'Tekst=SELECT PARTNER_ID Partner, NAZIV Naziv, NAS_ULICA Naslov, POSTA_ID Pošta, NAZIVPOSTA Kraj, DAVCNASTEVILKA Davèna, OPOMBA Opomba, KON_OSEBA Kontakt FROM PARTNER;ORDER BY NAZIV;WHERE NAZIV LIKE ''%$%'' ORDER BY NAZIV',
            'Partner=SELECT PARTNER_ID Partner, NAZIV Naziv, NAS_ULICA Naslov, POSTA_ID Pošta, NAZIVPOSTA Kraj, DAVCNASTEVILKA Davèna, OPOMBA Opomba, KON_OSEBA Kontakt FROM PARTNER;ORDER BY PARTNER_ID;WHERE PARTNER_ID>=$ ORDER BY PARTNER_ID'],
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

Function ListaSTR_MEST(var sifra:integer;var naziv:string):boolean;
var Rezultat:Variant;
begin
  if izbira('Stroskona mesta','Stevilka;Naziv',Database_ime,
           ['Naziv=SELECT STR_MESTO_ID Stevilka, NAZIV Naziv, NAS_ULICA Naslov, NAS_POSTA Pošta, NAS_KRAJ Kraj, DIREKTOR Direktor, OPOMBA Opomba, KON_OSEBA Kontakt FROM STR_MESTO;ORDER BY NAZIV;WHERE NAZIV LIKE ''$%'' ORDER BY NAZIV',
            'Tekst=SELECT STR_MESTO_ID Stevilka, NAZIV Naziv, NAS_ULICA Naslov, NAS_POSTA Pošta, NAS_KRAJ Kraj, DIREKTOR Direktor, OPOMBA Opomba, KON_OSEBA Kontakt FROM STR_MESTO;ORDER BY NAZIV;WHERE NAZIV LIKE ''%$%'' ORDER BY NAZIV',
            'Stevilka=SELECT STR_MESTO_ID Stevilka, NAZIV Naziv, NAS_ULICA Naslov, NAS_POSTA Pošta, NAS_KRAJ Kraj, DIREKTOR Direktor, OPOMBA Opomba, KON_OSEBA Kontakt FROM STR_MESTO;ORDER BY STR_MESTO_ID;WHERE STR_MESTO_ID>=$ ORDER BY STR_MESTO_ID'],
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

Function ListaTipovGosta(var sifra:integer;var naziv:string):boolean;
var Rezultat:Variant;
begin
  if izbira('Tipi gosta','Tip;Naziv',Database_ime,
           ['Naziv=SELECT TIP_GOST_ID Tip, NAZIV Naziv FROM TIP_GOST;ORDER BY NAZIV;WHERE NAZIV LIKE ''$%'' ORDER BY NAZIV',
            'Tip=SELECT TIP_GOST_ID Tip, NAZIV Naziv FROM TIP_GOST;ORDER BY TIP_GOST_ID;WHERE TIP_GOST_ID>=$ ORDER BY TIP_GOST_ID'],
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
            'Skupina=SELECT JEZIKOVNA_SKUPINA Skupina, NAZIV Naziv FROM JEZIKOVNA_SKUPINA;ORDER BY JEZIKOVNA_SKUPINA;WHERE JEZIKOVNA_SKUPINA>=$ ORDER BY JEZIKOVNA_SKUPINA'],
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
           ['Naziv=SELECT VALUTA_ID Valuta, NAZIV Naziv, OZNAKA Oznaka FROM VALUTA;ORDER BY NAZIV;WHERE NAZIV LIKE ''$%'' ORDER BY NAZIV',
            'Oznaka=SELECT VALUTA_ID Valuta, NAZIV Naziv, OZNAKA Oznaka FROM VALUTA;ORDER BY OZNAKA;WHERE OZNAKA LIKE ''$%'' ORDER BY OZNAKA',
            'Valuta=SELECT VALUTA_ID Valuta, NAZIV Naziv, OZNAKA Oznaka FROM VALUTA;ORDER BY VALUTA_ID;WHERE VALUTA_ID>=$ ORDER BY VALUTA_ID'],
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

Function ListaTipovSob(var sifra:integer;var naziv:string):boolean;
var Rezultat:Variant;
begin
  if izbira('Tipi prostorov','Tip;Naziv',Database_ime,
           ['Naziv=SELECT TIP_PROSTOR_ID Tip, NAZIV Naziv FROM TIP_PROSTOR WHERE VRSTA_PROSTORA=0;ORDER BY NAZIV;AND NAZIV LIKE ''$%'' ORDER BY NAZIV',
            'Tip=SELECT TIP_PROSTOR_ID Tip, NAZIV Naziv FROM TIP_PROSTOR WHERE VRSTA_PROSTORA=0;ORDER BY TIP_PROSTOR_ID;AND TIP_PROSTOR_ID>=$ ORDER BY TIP_PROSTOR_ID'],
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

Function ListaPopustov(var sifra:integer;var naziv:string;var odstotek:double):boolean;
var Rezultat:Variant;
begin
  if izbira('Popusti','Popust;Naziv;Odstotek',Database_ime,
           ['Naziv=SELECT POPUST_ID Popust, NAZIV Naziv, ODSTOTEK Odstotek FROM POPUST;ORDER BY NAZIV;WHERE NAZIV LIKE ''$%'' ORDER BY NAZIV',
            'Popust=SELECT POPUST_ID Popust, NAZIV Naziv, ODSTOTEK Odstotek FROM POPUST;ORDER BY POPUST_ID;WHERE POPUST_ID>=$ ORDER BY POPUST_ID',
            'Odstotek=SELECT POPUST_ID Popust, NAZIV Naziv, ODSTOTEK Odstotek FROM POPUST;ORDER BY ODSTOTEK;WHERE ODSTOTEK>=$  ORDER BY OZNAKA'],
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

Function ListaVsehGostov(var st_gosta:integer;var naziv,naslov,kraj,rojen,opomba:string;var drzava:integer;var spol:string):Boolean;
var Rezultat:Variant;
begin
  if izbira('Gostje','Gost;Naziv;Naslov;Kraj;Rojen;Opomba;Drzava;Spol',Database_ime,
           ['Naziv=SELECT GOST_ID Gost, NAZIV Naziv, NAS_ULICA Naslov, (NAS_POSTA || '' '' || NAS_KRAJ) Kraj, (TO_CHAR(DAT_ROJSTVA,''DD.MM.YYYY'') || '' '' || KRAJ_ROJSTVA) Rojen, OPOMBA Opomba, DRZAVA_ID Drzava, SPOL Spol '+'FROM GOST;ORDER BY NAZIV;WHERE NAZIV LIKE ''$%'' ORDER BY NAZIV',
            'Tekst=SELECT GOST_ID Gost, NAZIV Naziv, NAS_ULICA Naslov, (NAS_POSTA || '' '' || NAS_KRAJ) Kraj, (TO_CHAR(DAT_ROJSTVA,''DD.MM.YYYY'') || '' '' || KRAJ_ROJSTVA) Rojen, OPOMBA Opomba, DRZAVA_ID Drzava, SPOL Spol '+'FROM GOST;ORDER BY NAZIV;WHERE NAZIV LIKE ''%$%'' ORDER BY NAZIV',
            'Gost=SELECT GOST_ID Gost, NAZIV Naziv, NAS_ULICA Naslov, (NAS_POSTA || '' '' || NAS_KRAJ) Kraj, (TO_CHAR(DAT_ROJSTVA,''DD.MM.YYYY'') || '' '' || KRAJ_ROJSTVA) Rojen, OPOMBA Opomba, DRZAVA_ID Drzava, SPOL Spol '+'FROM GOST;ORDER BY GOST_ID;WHERE GOST_ID>=$ ORDER BY GOST_ID'],
            Rezultat) then begin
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
end;

Function ListaPrijavljenihGostov(var st_gosta:integer;var naziv,naslov,kraj,rojen,opomba:string;var prijava:integer):Boolean;
var Rezultat:Variant;
begin
  if izbira('Gostje','Gost;Naziv;Naslov;Kraj;Rojen;Opomba;Prijava',Database_ime,
           ['Naziv=SELECT G.GOST_ID Gost, G.NAZIV Naziv, G.NAS_ULICA Naslov, (G.NAS_POSTA || '' '' || G.NAS_KRAJ) Kraj, (G.DAT_ROJSTVA || '' '' || G.KRAJ_ROJSTVA) Rojen, G.OPOMBA Opomba, P.PRIJAVA_ID Prijava '+'FROM GOST G, PRIJAVA P WHERE P.GOST_ID=G.GOST_ID AND P.PRIJAVLJEN=''D'';ORDER BY G.NAZIV;AND G.NAZIV LIKE ''$%'' ORDER BY G.NAZIV',
            'Tekst=SELECT G.GOST_ID Gost, G.NAZIV Naziv, G.NAS_ULICA Naslov, (G.NAS_POSTA || '' '' || G.NAS_KRAJ) Kraj, (G.DAT_ROJSTVA || '' '' || G.KRAJ_ROJSTVA) Rojen, G.OPOMBA Opomba, P.PRIJAVA_ID Prijava '+'FROM GOST G, PRIJAVA P WHERE P.GOST_ID=G.GOST_ID AND P.PRIJAVLJEN=''D'';ORDER BY G.NAZIV;AND G.NAZIV LIKE ''%$%'' ORDER BY G.NAZIV',
            'Gost=SELECT G.GOST_ID Gost, G.NAZIV Naziv, G.NAS_ULICA Naslov, (G.NAS_POSTA || '' '' || G.NAS_KRAJ) Kraj, (G.DAT_ROJSTVA || '' '' || G.KRAJ_ROJSTVA) Rojen, G.OPOMBA Opomba, P.PRIJAVA_ID Prijava '+'FROM GOST G, PRIJAVA P WHERE P.GOST_ID=G.GOST_ID AND P.PRIJAVLJEN=''D'';ORDER BY G.GOST_ID;AND G.GOST_ID>=$ ORDER BY G.GOST_ID'],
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

Function ListaPrijavGosta(st_gosta:integer;var prijava:integer):Boolean;
var Rezultat:Variant;
begin
  if izbira('Prijave','Prijava;Prihod',Database_ime,
           ['Prijava=SELECT PRIJAVA_ID Prijava, DAT_PRI Prihod, DAT_ODH Odhod, '+'DECODE(PRIJAVLJEN,''D'',''Prijavljen'',''N'',''Neprijavljen'',PRIJAVLJEN) Prijavljen FROM PRIJAVA WHERE GOST_ID='+inttostr(st_gosta)+';ORDER BY PRIJAVA_ID;AND PRIJAVA_ID>=$ ORDER BY PRIJAVA_ID'],
            Rezultat) then begin
     Prijava :=Rezultat[0];
     result  :=True;
  end else begin
     prijava :=0;
     result  :=False;
  end;
end;

Function ListaVsehSob(obrat:integer;var Soba,Tip,status:integer):Boolean;
var Rezultat:Variant;
begin
  if izbira('Sobe','Soba;Tip;Status',Database_ime,
           ['Soba=SELECT P.PROSTOR_ID Soba, P.TIP_PROSTOR_ID Tip, T.NAZIV Nazivtipa, '+'DECODE(P.STATUS_PROSTOR,''0'',''PROSTA'',''1'',''ZASEDENA'',''2'',''NEOÈIŠÈENA'',''3'',''NEUPORABNA'') Zasedenost, P.OPIS_LEGE Lega, P.OPREMA Oprema, P.STATUS_PROSTOR Status FROM PROSTOR P, TIP_PROSTOR T WHERE P.OBRAT_ID='+IntToStr(Obrat)+' AND P.VRSTA_PROSTORA=''0'' AND T.VRSTA_PROSTORA=''0'' AND T.TIP_PROSTOR_ID=P.TIP_PROSTOR_ID;ORDER BY PROSTOR_ID;AND PROSTOR_ID >=$ ORDER BY PROSTOR_ID',
            'Soba.=SELECT P.PROSTOR_ID Soba, P.TIP_PROSTOR_ID Tip, T.NAZIV Nazivtipa, '+'DECODE(P.STATUS_PROSTOR,''0'',''PROSTA'',''1'',''ZASEDENA'',''2'',''NEOÈIŠÈENA'',''3'',''NEUPORABNA'') Zasedenost, P.OPIS_LEGE Lega, P.OPREMA Oprema, P.STATUS_PROSTOR Status FROM PROSTOR P, TIP_PROSTOR T WHERE P.OBRAT_ID='+IntToStr(Obrat)+' AND P.VRSTA_PROSTORA=''0'' AND T.VRSTA_PROSTORA=''0'' AND T.TIP_PROSTOR_ID=P.TIP_PROSTOR_ID;ORDER BY STATUS_PROSTOR,PROSTOR_ID;AND PROSTOR_ID >=$ ORDER BY STATUS_PROSTOR,PROSTOR_ID'],
            Rezultat) then begin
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

Function ListaZasedenihSob(obrat:integer;var Soba,Tip:integer):Boolean;
var Rezultat:Variant;
begin
  if izbira('Sobe','Soba;Tip',Database_ime,
           ['Soba=SELECT P.PROSTOR_ID Soba, P.TIP_PROSTOR_ID Tip, T.NAZIV Nazivtipa, P.OPIS_LEGE Lega, P.OPREMA Oprema FROM PROSTOR P, TIP_PROSTOR T WHERE P.OBRAT_ID='+IntToStr(Obrat)+' AND P.STATUS_PROSTOR=1 AND P.VRSTA_PROSTORA=''0'' AND T.VRSTA_PROSTORA=''0'' AND T.TIP_PROSTOR_ID=P.TIP_PROSTOR_ID;ORDER BY PROSTOR_ID;AND PROSTOR_ID >=$ ORDER BY PROSTOR_ID',
            'Soba.=SELECT P.PROSTOR_ID Soba, P.TIP_PROSTOR_ID Tip, T.NAZIV Nazivtipa, P.OPIS_LEGE Lega, P.OPREMA Oprema FROM PROSTOR P, TIP_PROSTOR T WHERE P.OBRAT_ID='+IntToStr(Obrat)+' AND P.STATUS_PROSTOR=1 AND P.VRSTA_PROSTORA=''0'' AND T.VRSTA_PROSTORA=''0'' AND T.TIP_PROSTOR_ID=P.TIP_PROSTOR_ID;ORDER BY STATUS_PROSTOR,PROSTOR_ID;AND PROSTOR_ID >=$ ORDER BY STATUS_PROSTOR,PROSTOR_ID'],
            Rezultat) then begin
     Soba   :=Rezultat[0];
     Tip    :=Rezultat[1];
     result :=True;
  end else begin
     Soba   :=0;
     Tip    :=0;
     result :=False;
  end;
end;

Function ListaSobTipa(obrat,tip:integer;var Soba,status:integer):Boolean;
var Rezultat:Variant;
begin
  if izbira('Sobe','Soba;Status',Database_ime,
           ['Soba=SELECT P.PROSTOR_ID Soba, P.TIP_PROSTOR_ID Tip, T.NAZIV Nazivtipa, '+'DECODE(P.STATUS_PROSTOR,''0'',''PROSTA'',''1'',''ZASEDENA'',''2'',''NEOÈIŠÈENA'',''3'',''NEUPORABNA'') Zasedenost, P.OPIS_LEGE Lega, P.OPREMA Oprema, P.STATUS_PROSTOR Status FROM PROSTOR P, TIP_PROSTOR T WHERE P.OBRAT_ID='+IntToStr(Obrat)+' AND P.VRSTA_PROSTORA=''0'' AND P.TIP_PROSTOR_ID='+IntToStr(Tip)+' AND T.VRSTA_PROSTORA=''0'' AND T.TIP_PROSTOR_ID=P.TIP_PROSTOR_ID;ORDER BY P.PROSTOR_ID;AND P.PROSTOR_ID >=$ ORDER BY P.PROSTOR_ID',
            'Soba.=SELECT P.PROSTOR_ID Soba, P.TIP_PROSTOR_ID Tip, T.NAZIV Nazivtipa, '+'DECODE(P.STATUS_PROSTOR,''0'',''PROSTA'',''1'',''ZASEDENA'',''2'',''NEOÈIŠÈENA'',''3'',''NEUPORABNA'') Zasedenost, P.OPIS_LEGE Lega, P.OPREMA Oprema, P.STATUS_PROSTOR Status FROM PROSTOR P, TIP_PROSTOR T WHERE P.OBRAT_ID='+IntToStr(Obrat)+' AND P.VRSTA_PROSTORA=''0'' AND P.TIP_PROSTOR_ID='+IntToStr(Tip)+' AND T.VRSTA_PROSTORA=''0'' AND T.TIP_PROSTOR_ID=P.TIP_PROSTOR_ID;ORDER BY P.STATUS_PROSTOR,P.PROSTOR_ID;AND P.PROSTOR_ID >=$ ORDER BY P.STATUS_PROSTOR,P.PROSTOR_ID'],
            Rezultat) then begin
     Soba   :=Rezultat[0];
     Status :=Rezultat[1];
     result :=True;
  end else begin
     Soba   :=0;
     Status :=0;
     result :=False;
  end;
end;

Function ListaVsehDolocil(obrat:integer;var rezervacija,dolocilo:integer;var status:string):boolean;
var Rezultat:Variant;
begin
  if izbira('Rezervacije','Rezervac;Dolocilo;Status',Database_ime,
           ['Oseba=SELECT REZERVACIJA_ID Rezervac, DOLOCILO_ID Dolocilo, NAZIV_OSEBA Oseba, DATUM_ZAC Od, DATUM_KON Do, KOLIKO_SOB Sobe, KOLIKO_OSEB Osebe, KORISTI_OSEB Koristi, OPOMBA Opomba, STATUS Status FROM REZERV_DOLOCILA WHERE OBRAT_ID='+IntToStr(Obrat)+' AND DATUM_ZAC>='+FormatSQLDate(date)+';ORDER BY NAZIV_OSEBA;AND NAZIV_OSEBA LIKE ''$%'' ORDER BY NAZIV_OSEBA',
            'Datum=SELECT REZERVACIJA_ID Rezervac, DOLOCILO_ID Dolocilo, NAZIV_OSEBA Oseba, DATUM_ZAC Od, DATUM_KON Do, KOLIKO_SOB Sobe, KOLIKO_OSEB Osebe, KORISTI_OSEB Koristi, OPOMBA Opomba, STATUS Status FROM REZERV_DOLOCILA WHERE OBRAT_ID='+IntToStr(Obrat)+' AND DATUM_ZAC>='+FormatSQLDate(date)+';ORDER BY DATUM_ZAC;AND DATUM_ZAC LIKE ''$%'' ORDER BY DATUM_ZAC',
            'Oseba.=SELECT REZERVACIJA_ID Rezervac, DOLOCILO_ID Dolocilo, NAZIV_OSEBA Oseba, DATUM_ZAC Od, DATUM_KON Do, KOLIKO_SOB Sobe, KOLIKO_OSEB Osebe, KORISTI_OSEB Koristi, OPOMBA Opomba, STATUS Status FROM REZERV_DOLOCILA WHERE OBRAT_ID='+IntToStr(Obrat)+'AND DATUM_ZAC>' +FormatSQLDate(date-5)+';ORDER BY NAZIV_OSEBA;AND NAZIV_OSEBA LIKE ''$%'' ORDER BY NAZIV_OSEBA'],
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

Function ListaGostovSobe(obrat,soba:integer;var st_gosta:integer;var naziv,naslov,kraj,rojen,opomba:string;var prijavaId:integer):Boolean;
var Rezultat:Variant;
begin
  if izbira('Gostje','Gost;Naziv;Naslov;Kraj;Rojen;Opomba;Prijava',Database_ime,
           ['Naziv=SELECT G.GOST_ID Gost, G.NAZIV Naziv, G.NAS_ULICA Naslov, (G.NAS_POSTA || '' '' || G.NAS_KRAJ) Kraj, (G.DAT_ROJSTVA || '' '' || G.KRAJ_ROJSTVA) Rojen, G.OPOMBA Opomba, PRI.PRIJAVA_ID Prijava '+
            'FROM PREMESTITEV PRE,PRIJAVA PRI, GOST G WHERE PRE.OBRAT_ID='+IntToStr(obrat)+
            ' AND PRE.VRSTA_STORITVE=3 AND PRE.PRIJAVLJEN=''D'' '+
            ' AND PRE.STATUS=''A'' AND PRE.PROSTOR_ID='+IntToStr(soba)+
            ' AND PRI.OBRAT_ID='+IntToStr(obrat)+
            ' AND PRI.PRIJAVA_ID=PRE.PRIJAVA_ID AND G.GOST_ID=PRI.GOST_ID'+
            ';ORDER BY G.NAZIV;AND G.NAZIV LIKE ''$%'' ORDER BY G.NAZIV'],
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
  end;
end;

Function ListaGostovVSobi(obrat,soba:integer;var st_gosta:integer;var naziv,naslov,kraj,rojen,opomba:string;var prijavaId:integer):Boolean;
var Rezultat:Variant;
begin
  if izbira('Gostje','Naziv;Drzava;Skupina;Prihod;Odhod;Storitev;Naslov;Kraj;Rojen;Opomba;Prijava;Gost',Database_ime,
           ['Naziv=SELECT G.NAZIV Naziv, DRZ.OZNAKA Drzava, PAR.NAZIV Skupina, PRI.DAT_PRI Prihod, PRI.DAT_ODH Odhod, STOR.NAZIV Storitev, G.NAS_ULICA Naslov, '+
                   '(G.NAS_POSTA || '' '' || G.NAS_KRAJ) Kraj, (G.DAT_ROJSTVA || '' '' || G.KRAJ_ROJSTVA) Rojen, G.OPOMBA Opomba, PRI.PRIJAVA_ID Prijava, G.GOST_ID Gost  '+
            'FROM PREMESTITEV PRE,PRIJAVA PRI, GOST G, PARTNER PAR, DRZAVA DRZ, STORITEV STOR '+
            'WHERE PRE.OBRAT_ID='+IntToStr(obrat)+
            ' AND PRE.VRSTA_STORITVE=3 AND PRE.PRIJAVLJEN=''D'' '+
            ' AND PRE.STATUS=''A'' AND PRE.PROSTOR_ID='+IntToStr(soba)+
            ' AND PRI.OBRAT_ID='+IntToStr(obrat)+
            ' AND PRI.PRIJAVA_ID=PRE.PRIJAVA_ID AND G.GOST_ID=PRI.GOST_ID'+
            ' AND PRI.SKUPINA_ID=PAR.PARTNER_ID(+)'+
            ' AND G.DRZAVA_ID = DRZ.DRZAVA_ID(+)'+
            ' AND PRE.STORITEV_ID = STOR.STORITEV_ID(+)'+
            ' AND STOR.VRSTA_STORITVE = 3'+
            ';ORDER BY G.NAZIV;AND G.NAZIV LIKE ''$%'' ORDER BY G.NAZIV'],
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

Function ListaDrzav(var sifra:integer;var naziv:string):boolean;
var Rezultat:Variant;
begin
  if izbira('Države','Drzava;Naziv',Database_ime,
           ['Naziv=SELECT DRZAVA_ID Drzava, NAZIV Naziv FROM DRZAVA;ORDER BY NAZIV;WHERE NAZIV LIKE ''$%'' ORDER BY NAZIV',
            'Država=SELECT DRZAVA_ID Drzava, NAZIV Naziv FROM DRZAVA;ORDER BY DRZAVA_ID;WHERE DRZAVA_ID>=$ ORDER BY DRZAVA_ID'],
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
            'Pošta=SELECT POSTA_ID Posta, NAZIVPOSTA Naziv FROM POSTA;ORDER BY POSTA_ID;WHERE POSTA_ID>=$ ORDER BY POSTA_ID'],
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

Function ListaRezerviranihSob(RezervacijaId,DolociloId:integer;var soba,tipp:integer):boolean;
var Rezultat:Variant;
begin
  if izbira('Sobe','Soba,Tip',Database_ime,
           ['Soba=SELECT PROSTOR_ID Soba, TIP_PROSTOR_ID Tip, KOLIKO_OSEB Za, KORISTI_OSEB Koristi FROM REZERV_PROSTORI WHERE REZERVACIJA_ID='+
                  IntToStr(RezervacijaId)+' AND DOLOCILO_ID='+IntToStr(DolociloId)+' ;ORDER BY PROSTOR_ID;AND PROSTOR_ID>=$ ORDER BY PROSTOR_ID'],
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

{------------------------------------------------------------------------------------------}

Function NazivPartnerja(sifra:integer):string;
begin
  if sifra=0 then Result:='' else begin
    dmsql.query('SELECT NAZIV FROM PARTNER WHERE PARTNER_ID='+inttostr(sifra),Database_ime);
    if dmsql.Prazno then Result:=''
                    else Result:=dmSQL.sql.fieldbyname('NAZIV').AsString;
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

Function NazivTipaSobe(sifra:integer):string;
begin
  dmsql.query('SELECT NAZIV FROM TIP_PROSTOR WHERE VRSTA_PROSTORA=0 AND TIP_PROSTOR_ID='+inttostr(sifra),Database_ime);
  if dmsql.Prazno then Result:=''
                  else Result:=dmSQL.sql.fieldbyname('NAZIV').AsString;
end;

Function NazivPopusta(sifra:integer;var procent:double):string;
begin
  dmsql.query('SELECT NAZIV,ODSTOTEK FROM POPUST WHERE POPUST_ID='+inttostr(sifra),Database_ime);
  if dmsql.Prazno then begin Result:='';procent:=0;end
                  else begin Result:=dmSQL.sql.fieldbyname('NAZIV').AsString;
                             procent:=dmSQL.sql.fieldbyname('ODSTOTEK').AsFloat;end;
end;

Function NazivDrzave(sifra:integer;var jezik,valuta:integer):string;
begin
  dmsql.query('SELECT NAZIV,VALUTA_ID,PRIVZET_JEZIK_SK FROM DRZAVA WHERE DRZAVA_ID='+inttostr(sifra),Database_ime);
  if dmsql.Prazno then begin Result:='';jezik:=1;valuta:=705;end
                  else begin Result:=dmSQL.sql.fieldbyname('NAZIV').AsString;
                             jezik:=dmSQL.sql.fieldbyname('PRIVZET_JEZIK_SK').asinteger;
                             valuta:=dmSQL.sql.fieldbyname('VALUTA_ID').asinteger;end;
end;

Function NazivPoste(sifra:string):string;
begin
  dmsql.query('SELECT NAZIVPOSTA FROM POSTA WHERE POSTA_ID='+#39+sifra+#39,Database_ime);
  if dmsql.Prazno then Result:=''
                  else Result:=dmSQL.sql.fieldbyname('NAZIVPOSTA').AsString;
end;

Function NazivStoritve(vrstastoritveId,storitevId:integer):string;
begin
  dmsql.query('SELECT NAZIV FROM STORITEV WHERE VRSTA_STORITVE='+inttostr(vrstastoritveId)+
              ' AND STORITEV_ID='+inttostr(storitevId),Database_ime);
  if dmsql.Prazno then Result:=''
                  else Result:=dmSQL.sql.fieldbyname('NAZIV').AsString;
end;


{------------------------------------------------------------------------------------------}

Function StatusSobe(obrat,prostor:integer):integer;
begin
  dmsql.query('SELECT STATUS_PROSTOR FROM PROSTOR WHERE OBRAT_ID='+inttostr(obrat)+' AND VRSTA_PROSTORA=0 AND PROSTOR_ID='+inttostr(prostor),Database_ime);
  if dmsql.Prazno then Result:=0
                  else Result:=dmSQL.sql.fieldbyname('STATUS_PROSTOR').AsInteger;
end;

Function SobaObstaja(obrat,prostor:integer;var tip,status,nadstropje:integer):Boolean;
begin
  dmsql.query('SELECT TIP_PROSTOR_ID,STATUS_PROSTOR,NADSTROPJE FROM PROSTOR WHERE OBRAT_ID='+inttostr(obrat)+' AND VRSTA_PROSTORA=0 AND PROSTOR_ID='+inttostr(prostor),Database_ime);
  if dmsql.Prazno then begin
                         Result:=False;
                         tip:=0;Status:=0;nadstropje:=0;
                  end else begin
                         Result:=True;
                         Tip:=dmSQL.sql.fieldbyname('TIP_PROSTOR_ID').AsInteger;
                         Status:=dmSQL.sql.fieldbyname('STATUS_PROSTOR').AsInteger;
                         nadstropje:=dmSQL.sql.fieldbyname('NADSTROPJE').AsInteger;
                  end;
end;

Function NajvecjeDolociloRezervacije(rezervacija:integer):integer;
begin
  Result:=dmsql.lookup('SELECT MAX(DOLOCILO_ID) FROM REZERV_DOLOCILA WHERE REZERVACIJA_ID='+IntToStr(rezervacija),Database_ime);
end;

Function SteviloDolocilRezervacije(rezervacija:integer):integer;
begin
  Result:=dmsql.Lookup('SELECT COUNT(DOLOCILO_ID) FROM REZERV_DOLOCILA WHERE REZERVACIJA_ID='+IntToStr(rezervacija),Database_ime);
end;

Function SteviloRezerviranihSob(rezervacija,dolocilo:integer):integer;
begin
  Result:=dmsql.lookup('SELECT COUNT(PROSTOR_ID) FROM REZERV_PROSTORI WHERE (REZERVACIJA_ID='+
                        IntToStr(Rezervacija)+') AND (DOLOCILO_ID='+IntToStr(Dolocilo)+')',Database_ime);
end;

function KateraSobaRezervirana(RezervacijaID,DolociloID:Integer;var ali:integer):Integer;
begin
  dmsql.query('SELECT PROSTOR_ID,KOLIKO_OSEB,KORISTI_OSEB FROM REZERV_PROSTORI WHERE (REZERVACIJA_ID='+
               IntToStr(RezervacijaId)+') AND (DOLOCILO_ID='+IntToStr(DolociloId)+')',Database_ime);
  Result:=dmsql.sql.fieldbyname('PROSTOR_ID').asInteger;
  If dmsql.sql.fieldbyname('KORISTI_OSEB').AsInteger>=dmsql.sql.fieldbyname('KOLIKO_OSEB').AsInteger
    then ali:=-999999
    else ali:=dmsql.sql.fieldbyname('PROSTOR_ID').asInteger;
end;

function IzbiraRezerviraneSobe(RezervacijaID,DolociloID:LongInt;var ali:integer):Integer;
var OK:Boolean;
    Rezultat:Variant;
begin
  result:=0;
  repeat
    if izbira('Sobe','KORISTI_OSEB;KOLIKO_OSEB;PROSTOR_ID',Database_ime,
           ['Soba=SELECT PROSTOR_ID, KOLIKO_OSEB, KORISTI_OSEB FROM REZERV_PROSTORI WHERE REZERVACIJA_ID='+
             IntToStr(RezervacijaId)+' AND DOLOCILO_ID='+IntToStr(DolociloId)+';ORDER BY PROSTOR_ID;AND PROSTOR_ID>=$ ORDER BY PROSTOR_ID'],
            Rezultat) then begin
      If Rezultat[0]>=Rezultat[1] then begin
         if MessageDlg('V tej sobi je že dovolj ljudi! Izbira druge sobe?',mtWarning,[mbYes, mbNo],0) = mrYes
            then OK:=false
            else begin result:=Rezultat[2];OK:=true;ali:=-999999;end;
      end else begin result:=Rezultat[2];ali:=Rezultat[2];OK:=True;end;
    end else begin Result:=-999999;OK:=true;ali:=-999999;end;
  until OK;
end;

Function DolociloObstaja(RezervacijaId,DolociloId:integer;var status:string;var kolikooseb,kolikosob,koristioseb:integer):boolean;
begin
  dmsql.query('SELECT STATUS,KOLIKO_OSEB,KOLIKO_SOB, KORISTI_OSEB FROM REZERV_DOLOCILA WHERE REZERVACIJA_ID='+IntToStr(rezervacijaId)+
              ' AND DOLOCILO_ID='+IntToStr(DolociloId),Database_ime);
  if dmsql.Prazno then result:=False
                  else begin
                    Result:=True;
                    Status:=dmsql.sql.fieldbyname('STATUS').asstring;
                    kolikooseb:=dmsql.sql.fieldbyname('KOLIKO_OSEB').asinteger;
                    kolikosob:=dmsql.sql.fieldbyname('KOLIKO_SOB').asinteger;
                    koristioseb:=dmsql.sql.fieldbyname('KORISTI_OSEB').asinteger;
                   end;
end;

Function PostaviKoristiOsebDolocila(RezervacijaId,DolociloId,vrednost:integer):boolean;
begin
  dmsql.exec('UPDATE REZERV_DOLOCILA SET KORISTI_OSEB='+IntToStr(vrednost)+' WHERE REZERVACIJA_ID='+IntToStr(rezervacijaId)+
              ' AND DOLOCILO_ID='+IntToStr(DolociloId),Database_ime);
end;

Function PostaviKoristiOsebProstori(RezervacijaId,DolociloId,TipPr,ProstorId:integer):boolean;
begin
  dmsql.Exec('UPDATE REZERV_PROSTORI SET KORISTI_OSEB=KORISTI_OSEB+1 WHERE REZERVACIJA_ID='+
               IntToStr(RezervacijaId)+' AND DOLOCILO_ID='+
               IntToStr(DolociloId)+' AND VRSTA_PROSTORA=0 AND TIP_PROSTOR_ID='+
               IntToStr(TipPr)+' AND PROSTOR_ID='+IntToStr(ProstorId),Database_ime);
end;

Function ZapisiPorociloKuhinji(obrat:integer;datum:tdatetime;prijava,prostor,kolz,kolk,kolv,storz,stork,storv:integer):boolean;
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
end;

Function PodatkiGosta(st_gosta:integer;var naziv,naslov,kraj,rojen,opomba:string;var drzava:integer;var Spol:string):Boolean;
begin
  dmsql.query('SELECT NAZIV, NAS_ULICA Naslov, (NAS_POSTA || '' '' || NAS_KRAJ) Kraj,(DAT_ROJSTVA || '' '' || KRAJ_ROJSTVA) Rojen, OPOMBA, DRZAVA_ID, SPOL '+
            'FROM GOST WHERE GOST_ID='+IntToStr(st_gosta),Database_ime);
  if dmsql.Prazno then result:=False
                  else begin
     result:=True;
     naziv   :=dmsql.sql.fieldbyname('NAZIV').AsString;
     naslov  :=dmsql.sql.fieldbyname('NASLOV').asstring;
     kraj    :=dmsql.sql.fieldbyname('KRAJ').asstring;
     rojen   :=dmsql.sql.fieldbyname('ROJEN').asstring;
     Opomba  :=dmsql.sql.fieldbyname('OPOMBA').asstring;
     drzava  :=dmsql.sql.fieldbyname('DRZAVA_ID').asinteger;
     spol    :=dmsql.sql.fieldbyname('SPOL').asstring;
  end;
end;

Function DatumZadnjegaObracuna(obrat:integer):TDateTime;
begin
  Result:=dmsql.lookup('SELECT MAX(DATUM_URA_DO) FROM OBRACUN WHERE OBRAT_ID='+IntToStr(obrat),Database_ime);
end;

Function PogodbaVCenikuObstaja(sifra:integer):boolean;
begin
  dmsql.query('SELECT POGODBA_ID FROM CENIK WHERE POGODBA_ID='+IntToStr(sifra),Database_ime);
  if dmsql.Prazno then result:=False
                  else result:=True;
end;

Function PodatkiBivanjaPrijave(prijavaId:integer;var jezikId,valutaId,tipprostorId,prostorId,storitevId,Dajatev1Id,Dajatev2Id,PopustId,PogodbaId,cenikai,daj1ai,daj2ai:integer;var cena,cenad1,cenad2,popods:double):boolean;
begin
  result:=True;dajatev1Id:=0;dajatev2Id:=0;daj1ai:=0;daj2ai:=0;
  dmsql.Query('SELECT JEZIKOVNA_SKUPINA,VALUTA_ID,TIP_PROSTOR_ID,PROSTOR_ID,STORITEV_ID,VRSTA_STORITVE,POPUST_ID,POGODBA_ID,CENIK_AI,CENA_SIT,CENA_VLT,POPUST_ODS FROM PREMESTITEV '+#13+
              'WHERE PRIJAVA_ID='+IntToStr(prijavaId)+' AND PRIJAVLJEN=''D'' AND STATUS=''A'+#39,Database_ime);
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
        if dmsql.sql.FieldByName('VALUTA_ID').asinteger=705
           then cena:=dmsql.sql.FieldByName('CENA_SIT').asFloat
           else cena:=dmsql.sql.FieldByName('CENA_VLT').asFloat;
        popods:=dmsql.sql.FieldByName('POPUST_ODS').asFloat;
      end else if dmsql.sql.FieldByName('VRSTA_STORITVE').asinteger=4 then
        if dajatev1Id=0 then begin
                               dajatev1Id:=dmsql.sql.FieldByName('STORITEV_ID').asinteger;
                               daj1ai:=dmsql.sql.FieldByName('CENIK_AI').asinteger;
                               if dmsql.sql.FieldByName('VALUTA_ID').asinteger=705
                                  then cenad1:=dmsql.sql.FieldByName('CENA_SIT').asFloat
                                  else cenad1:=dmsql.sql.FieldByName('CENA_VLT').asFloat;
                        end else begin
                               dajatev2Id:=dmsql.sql.FieldByName('STORITEV_ID').asinteger;
                               daj2ai:=dmsql.sql.FieldByName('CENIK_AI').asinteger;
                               if dmsql.sql.FieldByName('VALUTA_ID').asinteger=705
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
    ValutaId:=705;BivanjeId:=0;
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

Procedure BrisiStatusB(PrijavaId:integer);
begin
  dmsql.Exec('DELETE FROM PREMESTITEV WHERE PRIJAVA_ID='+IntToStr(PrijavaId)+
             ' AND STATUS='+#39+'B'+#39,Database_ime);
end;

Procedure BrisiDodatneStoritve(PrijavaId:integer;Datumod:TdateTime);
begin
  dmsql.Exec('DELETE FROM PREMESTITEV WHERE PRIJAVA_ID='+IntToStr(PrijavaId)+
             ' AND (VRSTA_STORITVE=5 OR VRSTA_STORITVE=6)'+
             ' AND DAT_ZAC>='+FormatSQLDate(DatumOd),Database_ime);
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

Function AliJeSobaPrazna(obratId,SobaId:integer):boolean;
begin
  dmsql.query('SELECT COUNT(1) STEVILO FROM PREMESTITEV WHERE OBRAT_ID='+IntToStr(ObratId)+
              ' AND STATUS=''A'' AND PRIJAVLJEN=''D'' AND VRSTA_STORITVE=3 AND PROSTOR_ID='+
              IntToStr(SobaId),Database_ime);
  if dmsql.sql.FieldByName('STEVILO').asinteger=0 then Result:=True
                                                  else Result:=False;
end;

function DatumAktualnegaCenika(ObratId:integer):TDateTime;
begin
  dmSql.query('SELECT MAX(DAT_VELJ_OD) DATUM FROM CENIK WHERE OBRAT_ID='+inttostr(obratId)+' AND DAT_VELJ_OD<='+FormatSQLDate(date),Database_ime);
  Result:=dmsql.sql.FieldByName('DATUM').value;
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
              ' AND RACUN_ID_PLACILO IS NOT NULL',Database_ime);
  if dmsql.prazno then Result:=False
                  else Result:=True;
end;

function NacObracZaPrijavo(PrijavaId:integer):integer;
begin
  dmSql.query('SELECT T.NAC_OBR_STORITEV NACOBR FROM TIP_GOST T, PRIJAVA P WHERE P.PRIJAVA_ID='+inttostr(PrijavaId)+
              ' AND P.TIP_GOST_ID=T.TIP_GOST_ID',Database_ime);
  if dmsql.prazno then Result:=0
                  else Result:=dmsql.sql.FieldByName('NACOBR').asinteger;;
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
                           NacObrac,PogodbaId,OsebaId:Integer):boolean;
var CenaSLT_str,CenaVLT_str,Popust_str,AgPopust_str:String;
begin
  result:=False;

  str(CenaZaVnosSLT:13:2,CenaSLT_str);
  str(CenaZaVnosVLT:13:2,CenaVLT_str);
  str(PopustOds:13:2,Popust_str);
  str(AgPopustOds:13:2,AgPopust_str);

  dmsql.exec('INSERT INTO PREMESTITEV VALUES('+IntToStr(PrijavaId)+','+
              IntToStr(PremestitevId)+','+IntToStr(ObratId)+','+IntToStr(VrstaProstora)+','+
              IntToStr(TipPr)+','+IntToStr(ProstorId)+','+#39+stat+#39+','+
              FormatSQLDateTime(Datum1)+','+
              FormatSQLDateTime(Datum2)+','+
              IntToStr(VrstaStoritve)+','+IntToStr(StoritevId)+','+IntToStr(CenikAi)+','+
              CenaSLT_str+','+CenaVLT_str+','+
              IntToStr(Jezik)+','+IntToStr(ValutaId)+','+IntToStr(PopustId)+','+
              Popust_str+','+IntToStr(AgPopustId)+','+AgPopust_str+','+
              'null'+','+#39+'D'+#39+','+IntToStr(kolicina)+','+IntToStr(IzpisDaNe)+','+
              IntToStr(NacObrac)+','+'null'+','+'null'+','+IntToStr(PogodbaId)+','+
              IntToStr(OsebaId)+')',Database_ime);
  Result:=True;
end;

end.
