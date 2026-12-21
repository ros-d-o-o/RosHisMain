Drop Table Depo;


/* ---------------------------------------------------- */
/*                  D E P O        			*/
/* ---------------------------------------------------- */


Create Table Depo
 ( Depo_ai 		        number( 7 )			not null,
   Obrat_id			number( 7 )			null,
   ImeGosta			varchar2( 40 )			not null,
   Prostor_id			number( 7 )			null,
   Datum_ura			date				null,
   Status			varchar2( 1 )			null,
   Opis				varchar2( 150 )			null, 
   Oseba_id			number( 7 )			null) tablespace &tabele;



create unique index IN00_Depo on Depo
 ( Depo_ai ) tablespace &indeksi;

create index IN01_Depo on Depo 
 (Obrat_id,ImeGosta) tablespace &indeksi;
