Drop Table Pogodba_popusti;


/* ----------------------------------------------------------- */
/*            P O P U S T I -  R E Z E R V A C I J A           */ 
/* ----------------------------------------------------------- */

Create Table Pogodba_popusti
( Pog_Rez_id			number( 7 )			not null,
  Popust_id			number( 7 )			not null,  
  Odstotek			number( 5,2 )			null, 
  Znesek			number( 14,2 )			null,
  Valuta_id			number( 7 )			null ) tablespace &tabele; 


create unique index IN00_Pogodba_popusti on Pogodba_popusti
 ( Pog_Rez_id, Popust_id )
  tablespace &indeksi;
