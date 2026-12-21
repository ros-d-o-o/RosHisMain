Drop table Zstoritev;


/* ------------------------------------------------------------ */
/*                                    Zstoritev           */
/* ------------------------------------------------------------ */

Create Table Zstoritev
 ( Skupina_ZS_ID		number( 7 )		not null,
   ZStoritev_id		number( 7 )		not null,
   naziv			varchar2( 50 )	not null,
   sprestor			number( 7 )		null,
   faktstor			number( 7 )		null,
   zk_storitev_id		number( 7 )		null,
   naziv_zk			varchar2( 50 )	null,
   vrststor			number( 7 )		null,
   tockstor			number( 14,2 )	null,
   trajstor			number( 14,2 )	null,
   razmstor			number( 14,2 )	null,
   hkrstor			number( 14,2 )	null		) tablespace &tabele;

create unique index IN00_Zstoritev on Zstoritev
 ( Skupina_ZS_ID,ZStoritev_id ) tablespace &indeksi;
create index IN01_Zstoritev on Zstoritev
 ( ZStoritev_id ) tablespace &indeksi;
