Drop Table Kronologija;


/* --------------------------------------------------   */
/* 		K R O N O L O G I J A			*/
/* ---------------------------------------------------- */
Create Table Kronologija
 ( Kronolog_ai		number	 		not null,
   Obrat_id		number( 8 )		null,
   Datum_ura		date			null,
   Oseba_id		number( 7 )		null,
   Opis_operacije	varchar2( 100 )		null	) tablespace &tabele;


create unique index IN00_Kronologija on Kronologija 
 ( Kronolog_ai ) tablespace &indeksi;
