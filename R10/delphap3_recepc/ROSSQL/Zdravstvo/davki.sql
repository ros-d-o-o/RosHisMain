Drop Table DAVKI;

/* ---------------------------------------------------- */
/*              		*/
/* ---------------------------------------------------- */

Create Table DAVKI
 ( tip_davka	varchar2( 2 )		not null,
   opis_davka	varchar2( 30 )		not null,
   ods_davka	number( 5,2 )		not null	) tablespace &tabele;

create unique index IN00_DAVKI on DAVKI
 ( tip_davka ) tablespace &indeksi;

