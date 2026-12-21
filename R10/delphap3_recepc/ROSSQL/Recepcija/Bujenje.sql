Drop Table Bujenje;


/* ---------------------------------------------------- */
/*                        B U J E N J E  		*/
/* ---------------------------------------------------- */


Create Table Bujenje
 ( Bujenje_ai			number( 7 )			not null,
   Obrat_id			number( 7 )			null,
   Prijava_id			number( 7 )			null,
   Prostor_id			number( 7 )			null,
   Datum_ura			date				null,
   Oseba_id			number( 7 )			null,
   Status			varchar2( 1 )			null,
   Prenos			varchar2( 1 )			null) tablespace &tabele;



create unique index IN00_Bujenje on Bujenje
 ( Bujenje_ai ) tablespace &indeksi;

create index IN01_Bujenje on Bujenje 
 (Obrat_id,Datum_ura,Prostor_id) tablespace &indeksi;
