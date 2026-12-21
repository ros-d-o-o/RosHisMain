Drop table ZzzsOpis;

/* ------------------------------------------------------------ */
/*                               ZzzsOpis           */
/* ------------------------------------------------------------ */

Create Table ZzzsOpis
 ( Placnik		varchar2( 2 )		not null,
   sif_zzzs		varchar2( 3 )		null,
   opis_zzzs		varchar2( 40 )		null,
   sif_zav		varchar2( 3 )		null,
   opis_zav		varchar2( 40 )		null,
   sif_zdr		varchar2( 3 )		null,
   opis_zdr		varchar2( 40 )		null,
   vr_tock		varchar2( 1 )		null,
   vr_od		varchar2( 1 )		null		) tablespace &tabele;

create unique index IN00_ZzzsOpis on ZzzsOpis
 ( Placnik ) tablespace &indeksi;
