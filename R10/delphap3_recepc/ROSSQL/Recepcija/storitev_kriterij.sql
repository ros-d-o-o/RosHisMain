Drop Table Storitev_kriterij;


/* ----------------------------------------------------------- */
/*                     ZDRUŽITNENI KRITERIJI STORITEV	       */ 
/* ----------------------------------------------------------- */

Create Table Storitev_kriterij
( Skupina_id			number( 2 )			not null,
  Kriterij_id			number( 7 )			not null,
  Naziv				varchar2( 30 )			not null  ) tablespace &tabele;


create unique index IN00_Storitev_kriterij on Storitev_kriterij
 ( Skupina_id, Kriterij_id ) tablespace &indeksi;
