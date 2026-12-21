Drop Table Status_gosta;


/* ---------------------------------------------------------- */
/*                         S T A T U S _ G O S T A            */ 
/* ---------------------------------------------------------- */

Create Table Status_gosta
( Status_gosta_id		varchar2( 1 )		not null,
  Naziv				varchar2( 30 )		not null  ) tablespace &tabele;

create unique index IN00_Status_gosta on Status_gosta
 ( Status_gosta_id ) tablespace &indeksi;
