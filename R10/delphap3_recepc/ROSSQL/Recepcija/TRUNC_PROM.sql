Truncate Table Kronologija;
Truncate Table Impulzi;

Truncate Table Rezervacija;
Truncate Table Rezerv_storitve;
Truncate Table Rezerv_prostori;
Truncate Table Rezerv_dolocila;
Truncate Table Rezerv_popusti;
Truncate Table Pogodba;
Truncate Table zakup;

Truncate Table Gost;
Truncate Table Prijava;
Truncate Table Premestitev;
Truncate Table prijava_obroki;
Truncate Table PRIJAVA_TIPGOST;
Truncate Table PRIJAVA_ODJAVA;
Truncate Table KartPrij;

Truncate Table Racuni;
Truncate Table Racun_prijave;
Truncate Table Racun_storitve;
Truncate Table racuni_placila;

Truncate Table Bujenje;
Truncate Table Depo;
Truncate Table Pozabljeni;
Truncate Table Sporocila;

Truncate Table Obracun;
Truncate Table sint_gosti;
Truncate Table sint_placila;
Truncate Table sint_popusti;
Truncate Table sint_prijave;
Truncate Table sint_sobe;
Truncate Table sint_storitve;
Truncate Table PLACANE_STOR;


Update AutoIncRez set REZERVACIJA_ID=0;
Update AutoIncPog set POGODBA_ID=0;
Update AutoInc_Rac set RACUN_ID=0;
Update RACUN_DOKUM_ID set AI=1;

Drop Sequence GOST_ID;
Drop Sequence PRIJAVA_ID;
Drop Sequence BUJENJE_AI;
Drop Sequence DEPO_AI;
Drop Sequence POZABLJENI_AI;
Drop Sequence SPOROCILA_AI;
Drop Sequence IMPULZI_AI;
Drop Sequence KART_AI;
Drop Sequence KRONOLOG_AI;

