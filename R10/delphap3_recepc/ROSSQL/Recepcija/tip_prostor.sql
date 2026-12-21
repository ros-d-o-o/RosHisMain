Drop Table Tip_Prostor;


/* -------------------------------------------------------------------------------------- */
/* 			T I P _ P R O S T O R						  */
/* -------------------------------------------------------------------------------------- */

Create Table Tip_Prostor
 ( Vrsta_Prostora			number( 2 )			not null,
   Tip_Prostor_Id			number( 7 )			not null,
   Naziv				varchar2( 30 )			not null,
   St_Lezisc				number( 3 )			null,
   St_Pom_Lezisc			number( 3 )			null,
   Kategorija_id			number( 3 )			null	) tablespace &tabele;
/*
Alter Table Tip_Prostor add
 ( constraint PK00_Tip_Prostor
	primary key ( Vrsta_Prostora, Tip_Prostor_Id ) using index			);
*/
create unique index IN00_Tip_Prostor on Tip_Prostor
 ( Vrsta_Prostora, Tip_Prostor_Id ) tablespace &indeksi;
create index IN01_Tip_prostor on Tip_prostor
 (Vrsta_prostora,Naziv) tablespace &indeksi;
