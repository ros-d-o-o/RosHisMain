Drop table Racuni;


/* ------------------------------------------------------------ */
/*                                    Racuni           */
/* ------------------------------------------------------------ */

Create Table Racuni
 ( Tip_knj			varchar2( 3 )	not null,
   Leto				varchar2( 4 )   not null,
   Stev_knj			varchar2( 12 )	not null,
   Pacient			number( 7 )	not null,
   Partner			number( 7 )	null,
   Datumrac			date		not null,
   Datumval			date		not null,
   vred_rac			number( 14,2 )	null,
   akontacija			number( 14,2 )	null,
   za_placilo			number( 14,2 )	not null,
   popust			number( 14,2 )	null,
   status			varchar2( 1 )	null,
   DAVEK			NUMBER(14,2)	NULL ) tablespace &tabele;
	
create unique index IN00_Racuni on Racuni
 ( Leto,Stev_knj ) tablespace &indeksi;
create index IN01_Racuni on Racuni
 ( Stev_knj ) tablespace &indeksi;
create index IN02_Racuni on Racuni
 ( Datumrac ) tablespace &indeksi;
