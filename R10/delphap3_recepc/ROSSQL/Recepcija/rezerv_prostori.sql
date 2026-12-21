Drop Table Rezerv_prostori;


/* ----------------------------------------------------------- */
/*            P R O S T O R I -  R E Z E R V A C I J A        */ 
/* ----------------------------------------------------------- */

Create Table Rezerv_prostori
( Rezervacija_id		number( 7 )			not null,
  Dolocilo_id			number( 7 )			not null,  
  Vrsta_prostora		number( 2 )			null,  
  Tip_prostor_id		number( 4 )			null,  
  Prostor_id			number( 7 )			null,  
  Koliko_oseb			number( 4 )			null,  
  Koristi_oseb			number( 4 )			null,
  datum_update			date				null,
  Gost_id			number( 7 )			null,  
  Naziv_oseba			varchar2( 50 )			null ) tablespace &tabele;


/*
Alter Table Rezerv_prostori add
 ( constraint PK00_Rezerv_prostori
	primary key ( Rezervacija_id, Dolocilo_id, vrsta_prostora,
	              tip_prostor_id, prostor_id )	);
*/
create unique index IN00_Rezerv_prostori on Rezerv_prostori
 ( Rezervacija_id, Dolocilo_id, vrsta_prostora,tip_prostor_id, prostor_id )
  tablespace &indeksi;
