Drop table VredTock;


/* ------------------------------------------------------------ */
/*                                    VredTock           */
/* ------------------------------------------------------------ */

Create Table VredTock
 ( stev_cen			number( 7 )		not null,
   Dat_cen			Date			not null,
   vred_cen			number( 14,2 )		null,
   vrststor			number( 7 )		null		) tablespace &tabele;

create unique index IN00_VredTock on VredTock
 ( stev_cen,Dat_cen,vrststor ) tablespace &indeksi;
create index IN01_VredTock on VredTock
 ( stev_cen,vrststor,Dat_cen ) tablespace &indeksi;

