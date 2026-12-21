Drop table Tipi_Knj;


/* ------------------------------------------------------------ */
/*                                    Tipi_Knj           */
/* ------------------------------------------------------------ */

Create Table Tipi_Knj
 ( Vrstaknj			varchar2( 1 )	not null,
   Tip_Knj			varchar2( 3 )	not null,
   Opis_knj			varchar2( 30 )	not null,
   Opkr_knj			varchar2( 10 )	not null,
   predznak			varchar2( 1 )	null,
   zapstknj			varchar2( 3 )	null,
   zbirnidn			varchar2( 1 )	null,
   zapadlost			number( 3 )	null		) tablespace &tabele;

create unique index IN00_Tipi_Knj on Tipi_Knj
 ( Vrstaknj,Tip_Knj ) tablespace &indeksi;
create index IN01_Tipi_Knj on Tipi_Knj
 ( Opis_knj ) tablespace &indeksi;
create index IN02_Tipi_Knj on Tipi_Knj
 ( Opkr_knj ) tablespace &indeksi;
create index IN03_Tipi_Knj on Tipi_Knj
 ( Vrstaknj,Opis_knj ) tablespace &indeksi;
create index IN04_Tipi_Knj on Tipi_Knj
 ( Vrstaknj,Opkr_knj ) tablespace &indeksi;


