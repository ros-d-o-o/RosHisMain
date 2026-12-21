Drop Table Prostor_tel;


/* ------------------------------------------------------ */
/* 		Matrika PROSTOR	- TELEFON		  */
/* ------------------------------------------------------ */

Create Table Prostor_tel
 ( Obrat_Id			number( 7 )		not null,
   Vrsta_Prostora		number( 2 )		not null,
   Prostor_Id			number( 7 )		not null,
   Tel				number( 7 )		not null ) tablespace RCP0_DATA;


create unique index IN00_Prostor_tel on Prostor_tel
 ( Obrat_Id, Vrsta_Prostora, Prostor_Id, Tel ) tablespace RCP0_INDX;
