Drop Table Pozabljeni;


/* ---------------------------------------------------- */
/*                  POZABLJENI PREDMETI			*/
/* ---------------------------------------------------- */


Create Table Pozabljeni
 ( Pozabljeni_ai		number( 7 )			not null,
   Obrat_id			number( 7 )			null,
   ImeGosta			varchar2( 40 )			not null,
   Prostor_id			number( 7 )			null,
   Datum_ura			date				null,
   Status			varchar2( 1 )			null,
   Opomba			varchar2( 40 )			null,
   Opis				varchar2( 150 )			null, 
   ImeDvignil			varchar2( 40 )			null,
   Oseba_id			number( 7 )			null) tablespace &tabele;



create unique index IN00_Pozabljeni on Pozabljeni
 ( Pozabljeni_ai ) tablespace &indeksi;

create index IN01_Pozabljeni on Pozabljeni 
 (Obrat_id,ImeGosta) tablespace &indeksi;
