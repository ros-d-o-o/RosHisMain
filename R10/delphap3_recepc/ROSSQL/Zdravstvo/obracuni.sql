Drop table Obracuni;


/* ------------------------------------------------------------ */
/*                                    OBRacuni           */
/* ------------------------------------------------------------ */

Create Table Obracuni
 ( stev_obrac			number( 7 )	not null,
   Datumzak			date		not null,
   Datumrac			date		not null,
   Datumzap			date		not null,
   Datum_od			date		null ) tablespace &tabele;

create unique index IN00_Obracuni on Obracuni
 ( Stev_obrac ) tablespace &indeksi;

/* create index IN01_Obracuni on Obracuni
 ( Stev_knj ) tablespace &indeksi; */

