Drop Table Racun_prijave;


/* ----------------------------------------------------------- */
/*                     R A C U N - prijave 	               */ 
/* ----------------------------------------------------------- */

Create Table Racun_prijave
( Racun_id		number( 7 )			not null,
  Prijava_id		number( 7 )			not null, 
  Pristop_zap		number( 7 )			null, 
  Status		number( 7 )			null  ) tablespace &tabele;

/*
Alter Table Racun_prijave add
 ( constraint PK00_Racun_prijave
	primary key ( Racun_id, Prijava_id )	);
*/

create unique index IN00_Racun_prijave on Racun_prijave
 ( Racun_id, Prijava_id ) tablespace &indeksi;
create index IN01_Racun_prijave on Racun_prijave
 (Prijava_id,status) tablespace &indeksi;
