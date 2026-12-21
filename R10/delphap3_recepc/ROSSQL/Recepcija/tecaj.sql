Drop Table Tecaj;


/* ----------------------------------------------------------   */
/* 				T E C A J		        */
/* ------------------------------------------------------------ */

Create Table Tecaj
 ( Tecajnica_Id			number( 7 )		not null,
   Valuta_Id			number( 7 )		not null,
   EM				number( 3 )		not null,
   Nak_Tec_Efe			number( 10, 4 )		null,
   Nak_Tec_Cek			number( 10, 4 )		null,
   Sre_Tec			number( 10, 4 )		null,
   Pro_Tec_Efe			number( 10, 4 )		null,
   Pro_Tec_Cek			number( 10, 4 )		null	) tablespace &tabele;

/*
Alter Table Tecaj add
 ( constraint PK00_Tecaj primary key 
	( Tecajnica_Id, Valuta_Id ) using index );
*/
create unique index IN00_Tecaj on Tecaj
 ( Tecajnica_Id, Valuta_Id ) tablespace &indeksi;
