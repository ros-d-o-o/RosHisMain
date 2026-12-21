Drop table Pla_stor;


/* ------------------------------------------------------------ */
/*                                    Pla_stor           */
/* ------------------------------------------------------------ */

Create Table Pla_stor
 ( Sif_stor			number( 5 )		not null,
   Placnik			varchar2( 3 )	not null,
   tip_nast			varchar2( 1 )	null   		) tablespace &tabele;

create unique index IN00_Pla_stor on Pla_stor
 ( Placnik,sif_stor ) tablespace &indeksi;
