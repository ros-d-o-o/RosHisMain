Drop Table STORITVE; 


/* ---------------------------------------------------- */
/*                STORITVE			*/
/* ---------------------------------------------------- */

Create Table STORITVE
 ( sif_stor			number( 5 )			not null,
   opisstor			varchar2( 50 )		not null,
   sprestor			number( 5 )			null,
   faktstor			number( 2 )			null,
   szelstor			number( 5 )			null,
   ozelstor			varchar2( 50 )		null,
   vrststor			number( 2 )			null,
   tockstor			number( 7,2 )		null,
   trajstor			number( 3 )			null,
   razmstor			number( 3 )			null,
   skupstor			number( 2 )			null,
   hkrstor			number( 3 )			null	) tablespace &tabele;


create unique index IN00_STORITVE on STORITVE
 ( sif_stor ) tablespace &indeksi;
create index IN01_STORITVE on STORITVE
 ( opisstor ) tablespace &indeksi;

