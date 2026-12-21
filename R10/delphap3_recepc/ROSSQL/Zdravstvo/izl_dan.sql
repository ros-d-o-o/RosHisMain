Drop Table IZL__DAN;

/* ---------------------------------------------------- */
/*                STORITVE - DELOVNA MESTA		*/
/* ---------------------------------------------------- */

Create Table IZL__DAN
 ( sifradlm			VARCHAR2( 5 )		not null,
   datumizl			date			null	) tablespace &tabele;


create unique index IN00_IZL__DAN on IZL__DAN
 ( sifradlm,datumizl ) tablespace &indeksi;

