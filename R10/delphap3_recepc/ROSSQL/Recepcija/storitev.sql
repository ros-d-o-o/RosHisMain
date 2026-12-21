Drop Table Storitev;


/* ----------------------------------------------------------- */
/*                        S T O R I T E V                      */ 
/* ----------------------------------------------------------- */

Create Table Storitev
( Vrsta_Storitve		number( 2 )			not null,
  Storitev_Id			number( 7 )			not null,
  Naziv				varchar2( 30 )			not null,
  Tip_Obrok			varchar( 1 )			null,
  ZZZS_Id			number( 5 )			null,
  Cas_norm			number( 7 )			null,
  Veznasifra_id			varchar2( 15 )			null,
  Konto_id			number( 7 )			null,
  Sts_Akt			varchar2( 1 )			not null,
  Max_popust			number( 5,2 )			null,
  Planska_cena			number( 14,2 )			null,
  Minimalnacena			number( 14,2 )			null,
  TARIFA_ID 			number(6) 			null,
  KRITERIJ_ID_1			number(4) 			null,
  KRITERIJ_ID_2			number(4) 			null,
  KRITERIJ_ID_3			number(4) 			null,
  KRITERIJ_ID_4			number(4) 			null   ) tablespace &tabele;

/*
Alter Table Storitev add
 ( constraint PK00_Storitev
	primary key ( Vrsta_Storitve, Storitev_Id ) using index  );
*/
create unique index IN00_Storitev on Storitev
 ( Vrsta_Storitve, Storitev_Id ) tablespace &indeksi;
create index IN01_Storitev on Storitev (Naziv) tablespace &indeksi;
create index IN02_Storitev on Storitev
 (Vrsta_storitve,Naziv) tablespace &indeksi;
