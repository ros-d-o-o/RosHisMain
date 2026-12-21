Drop table UrnikTer;


/* ------------------------------------------------------------ */
/*                                    UrnikTer           */
/* ------------------------------------------------------------ */

Create Table UrnikTer
 ( Urnik_ter_ai		number( 7 )		not null,
   gost_id			number( 7 )		not null,
   obravnava		number( 7 )		not null,
   zap_stev			number( 7 )		not null,
   sif_stor			number( 7 )		not null,
   sifraDlm			varchar2( 5 )	not null,
   placnik			varchar2( 3 )	null,
   DatumTer			Date			not null,
   ura_zac			varchar2( 4 )	null,
   ura_kon			varchar2( 4 )	null,
   ura_konrazm		varchar2( 4 )	null,
   stat_ter			varchar2( 1 )	null,
   terapevt			number( 7 )		null,
   kazalter			varchar2( 1 )	null,
   zakljucek		number( 7 )		null		) tablespace &tabele;

create unique index IN00_UrnikTer on UrnikTer
 ( Urnik_ter_ai ) tablespace &indeksi;
create index IN01_UrnikTer on UrnikTer
 ( gost_id,obravnava,zap_stev,DatumTer,ura_zac ) tablespace &indeksi;
create index IN02_UrnikTer on UrnikTer
 ( DatumTer,sifraDlm,ura_zac ) tablespace &indeksi;
create index IN03_UrnikTer on UrnikTer
 ( sifraDlm,DatumTer,ura_zac ) tablespace &indeksi;
create index IN04_UrnikTer on UrnikTer
 ( gost_id,obravnava,DatumTer,ura_zac ) tablespace &indeksi;
