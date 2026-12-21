Drop Table ceki;


/* ------------------------------------------------------------ */
/*                       C E K I			        */ 
/* ------------------------------------------------------------ */

Create Table ceki
( Cek_id			number( 7 )			not null,
  Naziv				varchar2( 30 )			not null,  
  Provizija			number( 5,2 )			null,  
  Knj_sifra			varchar2( 15 )			null	 ) tablespace &tabele;

/*
Alter Table ceki add
 ( constraint PK00_ceki
	primary key ( Cek_id )	);
*/

create unique index IN00_Ceki on Ceki (Cek_id) tablespace &indeksi;
create index IN01_Ceki on Ceki (Naziv) tablespace &indeksi;
