Drop Table Premestitev;


/* ---------------------------------------------------- */
/*                  P R E M E S T I T E V		*/
/* ---------------------------------------------------- */

Create Table Premestitev
 ( Prijava_Id			number( 7 )			not null,
   Premestitev_Id		number( 7 )			not null,
   Obrat_Id			number( 7 )			null,
   Vrsta_prostora		number( 2 )			null,
   Tip_prostor_Id		number( 7 )			null,
   Prostor_Id			number( 7 )			null,
   status			varchar2( 1 )			null,
   Dat_zac			date				null,
   Dat_kon			date				null,
   Vrsta_storitve		number( 2 )			null,
   Storitev_id			number( 7 )			null,
   Cenik_ai			number( 7 )			null,
   Cena_sit			number( 14,2 )			null,
   Cena_vlt			number( 14,2 )			null,
   Jezikovna_skupina		number( 7 )			null,
   Valuta_id			number( 7 )			null,
   Popust_Id			number( 7 )			null,
   Popust_ods			number( 5,2 )			null,
   Ag_popust_Id			number( 7 )			null,
   Ag_popust_ods		number( 5,2 )			null,
   Dat_placilo			date				null,
   Prijavljen			varchar2( 1 )			null,
   kolicina			number( 7 )			null,
   Izpis_dane			number( 1 )			null,
   Nac_obr_storitev		number( 1 )			null,
   Racun_id_placilo		number( 7 )			null,
   Racun_zap_placilo		number( 7 )			null,
   Pogodba_id			number( 7 )			null,
   Oblika_storitve		number( 1 )			null	) tablespace &tabele;

/*
Alter Table Premestitev add
 ( constraint PK00_Premestitev
	primary key ( Prijava_id, Premestitev_id ) using index);
*/

create unique index IN00_Premestitev on Premestitev
 ( Prijava_id, Premestitev_id ) tablespace &indeksi;
create index IN01_Premestitev on Premestitev 
  (Obrat_id, Vrsta_storitve, Prijavljen, Status, Prostor_id) tablespace &indeksi;
create index IN02_Premestitev on Premestitev 
  (Obrat_id, Vrsta_storitve, Status, Dat_kon) tablespace &indeksi;
create index IN03_Premestitev on Premestitev 
  (Obrat_id, Dat_zac ) tablespace &indeksi;
create index IN04_Premestitev on Premestitev 
  (Prijava_id, Vrsta_storitve, Premestitev_id) tablespace &indeksi;
create index IN05_Premestitev on Premestitev 
  (Obrat_id, Vrsta_prostora, Tip_prostor_id, Prostor_id) tablespace &indeksi;
create index IN06_Premestitev on Premestitev 
  (Obrat_id, Vrsta_storitve, Prostor_id, Dat_kon) tablespace &indeksi;

