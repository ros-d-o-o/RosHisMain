Drop Table DEL_MEST;

/* ---------------------------------------------------- */
/*                DELOVNA MESTA				*/
/* ---------------------------------------------------- */

Create Table DEL_MEST
 ( sifradlm			varchar2( 5 )		not null,
   opis_dlm			varchar2( 40 )		null,
   sifrastm			number( 7 )			null,
   tip__dlm			varchar2( 1 )		null,
   oznaka			varchar2( 5 )		null	) tablespace &tabele;


create unique index IN00_DEL_MEST on DEL_MEST
 ( sifradlm ) tablespace &indeksi;
create index IN01_DEL_MEST on DEL_MEST
 ( opis_dlm ) tablespace &indeksi;
create index IN02_DEL_MEST on DEL_MEST
 ( tip__dlm ) tablespace &indeksi;

