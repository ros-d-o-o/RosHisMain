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
Truncate Table Racuni_placila;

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
Update RACUN_DOKUM_ID set AI=0;

Update GOST_ID set AI=0;
Update PRIJAVA_ID set AI=0;
Update BUJENJE_AI set AI=0;
Update DEPO_AI set AI=0;
Update POZABLJENI_AI set AI=0;
Update SPOROCILA_AI set AI=0;
Update IMPULZI_AI set AI=0;
Update KART_AI set AI=0;
Update AIKRONOLOG set AI=0;

update PROSTOR set STATUS_PROSTOR=0