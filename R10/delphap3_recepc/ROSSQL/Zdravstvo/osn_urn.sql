Drop table Osn_urn;


/* ------------------------------------------------------------ */
/*                                    O s n _ u r n            */
/* ------------------------------------------------------------ */

Create Table Osn_urn
 ( Urnik_osn_ai		number( 7 )		not null,
   Gost_Id			number( 7 )		not null,
   Obravnava		number( 7 )		not null,
   Zap_stev			number( 7 )		not null,
   sif_stor			number( 7 )		not null,
   SifraDlm			varchar2( 5 )	null,
   stev_urn			number( 7 )		null,
   stevrurn			number( 7 )		null,
   DatodUrn			date			null,
   DatdoUrn			date			null,
   Uraz_urn			varchar2( 4 )	null,
   Urak_urn			varchar2( 4 )	null,
   Terapevt			number( 7 )		null,
   Komentar			varchar2( 20 )	null,
   Placnik			varchar2( 3 )	null,
   stat_urn			varchar2( 1 )	null,
   periourn			number( 7 )		null,
   zaprazp			number( 7 )		null,
   omejitev			number( 7 )		null,
   vsoboto			varchar2( 1 )	null		) tablespace &tabele;

create unique index IN00_Osn_urn on Osn_urn
 ( Urnik_osn_ai ) tablespace &indeksi;
create index IN01_Osn_urn on Osn_urn 
  ( Gost_id,Obravnava,zap_stev ) tablespace &indeksi;
create index IN02_Osn_urn on Osn_urn 
  ( Gost_id,Obravnava,zaprazp ) tablespace &indeksi;

