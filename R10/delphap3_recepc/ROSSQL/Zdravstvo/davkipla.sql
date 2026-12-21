Drop Table DAVKIPLA;

/* ---------------------------------------------------- */
/*              		*/
/* ---------------------------------------------------- */

Create Table DAVKIPLA
 ( placnik	varchar2( 3 )		not null,
   vrstastor	number( 2 )		not null,
   tip_davka	number( 7 )		not null	) tablespace &tabele;

create unique index IN00_DAVKIPLA on DAVKIPLA
 ( placnik, vrstastor ) tablespace &indeksi;

