Drop Table Cenik;


/* --------------------------------------------------------------- */
/*	        		C E N I K                          */
/* --------------------------------------------------------------- */

Create Table Cenik
 ( Pogodba_id			number( 7 )			not null,
   Obrat_id			number( 7 )			not null,
   Dat_velj_od			date				not null,
   Vrsta_storitve		number( 2 )			not null,
   Storitev_id			number( 7 )			not null,
   Naziv			varchar2( 30 )			null,
   Dat_velj_do			date				null,
   Cenik_ai			number( 7 )			not null	) tablespace &tabele;

/*
Alter Table Cenik add
 ( constraint PK00_Cenik 
   primary key ( Pogodba_id, Obrat_id, Dat_velj_od, vrsta_storitve, storitev_Id ) );
*/

create unique index IN00_Cenik on Cenik 
  ( Pogodba_id, Obrat_id, Dat_velj_od, vrsta_storitve, storitev_Id ) tablespace &indeksi;
create index IN01_Cenik on Cenik (Cenik_ai) tablespace &indeksi;
create index IN02_Cenik on Cenik 
  (Pogodba_id,Obrat_id,Dat_velj_od,Naziv) tablespace &indeksi;
create index IN03_Cenik on Cenik 
  (Pogodba_id,Obrat_id,Dat_velj_od,Vrsta_storitve,Naziv) tablespace &indeksi;
create index IN04_Cenik on Cenik (Pogodba_id,Naziv,Dat_velj_od) tablespace &indeksi;
create index IN05_Cenik on Cenik
  (Pogodba_id,Vrsta_storitve,Naziv,dat_velj_od) tablespace &indeksi;
create index IN06_Cenik on Cenik
  (Pogodba_id,Obrat_id,Vrsta_storitve,Storitev_id,dat_velj_od) tablespace &indeksi;
