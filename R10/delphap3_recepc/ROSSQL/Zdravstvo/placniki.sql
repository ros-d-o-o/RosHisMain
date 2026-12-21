Drop table Placniki;


/* ------------------------------------------------------------ */
/*                                    Placniki           */
/* ------------------------------------------------------------ */

Create Table Placniki
 ( Tip_pla			varchar2( 1 )	not null,
   Placnik			varchar2( 3 )	not null,
   Opis_pla			varchar2( 40 )	not null,
   zavodpla			varchar2( 1 )	null,
   razl_obr			varchar2( 1 )	null,
   tdokGost			varchar2( 3 )	null,
   tdokzavod		varchar2( 3 )	null,
   tdokzavar		varchar2( 3 )	null,
   Ods_zzzs			number( 5,2 )	null,
   Ods_zav			number( 5,2 )	null,
   Ods_gost			number( 5,2 )	null,
   Cen_Tip			varchar2( 1 )	null,
   Stev_cen			number( 7 )		null,
   Popust_dn		varchar2( 1 )	null		) tablespace &tabele;

create unique index IN00_Placniki on Placniki
 ( Tip_pla,Placnik ) tablespace &indeksi;
create index IN01_Placniki on Placniki
 ( Tip_pla,Opis_pla ) tablespace &indeksi;
create index IN02_Placniki on Placniki
 ( Opis_pla ) tablespace &indeksi;
create index IN03_Placniki on Placniki
 ( Placnik ) tablespace &indeksi;
