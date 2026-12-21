Drop table ZaklAnal;


/* ------------------------------------------------------------ */
/*                                    ZaklAnal           */
/* ------------------------------------------------------------ */

Create Table ZaklAnal
 ( tekoca_st			number( 7 )	not null,
   Tip_knj			varchar2( 3 )	not null,
   stev_knj			number( 7 )	null,
   Datumcen			Date		null,
   placnik			varchar2( 3 )	null,
   razlog			varchar2( 1 )	null,
   vrststor			varchar2( 2 )	null,
   sif_stor			number( 7 )	null,
   stevilo			number( 7 )	null,
   tockstor			number( 7,2 )	null,
   vred_toc			number( 14,2 )	null,
   ods_ZZZS			number( 5,2 )	null,
   vredZZZS			number( 14,2 )	null,
   ods_Zav			number( 5,2 )	null,
   vred_Zav			number( 14,2 )	null,
   ods_Gost			number( 5,2 )	null,
   vredGost			number( 14,2 )	null,
   odsPopust			number( 5,2 )	null,
   vrPopust			number( 14,2 )	null,
   TIP_DAVKA			VARCHAR2(2)	NULL,
   ODS_DAVKA			NUMBER(5,2)	NULL,
   DAVEKZZZS			NUMBER(14,2)	NULL,
   DAVEKZAV			NUMBER(14,2)	NULL,
   DAVEKGOST			NUMBER(14,2)	NULL		) tablespace &tabele;

create unique index IN00_ZaklAnal on ZaklAnal
 ( tekoca_st ) tablespace &indeksi;
create index IN01_ZaklAnal on ZaklAnal
 ( Tip_knj,stev_knj ) tablespace &indeksi;

