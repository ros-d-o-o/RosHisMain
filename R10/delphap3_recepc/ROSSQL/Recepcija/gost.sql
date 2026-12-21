Drop Table Gost;


/* ---------------------------------------------------------- */
/*                         G O S T                            */
/* ---------------------------------------------------------- */

Create Table Gost
 ( Gost_Id			number( 7 )			not null,
   Tip_Gost			varchar2( 1 )			not null,
   Stalnost			varchar2( 1 )			not null,
   Naziv			varchar2( 50 )			not null,
   Spol				varchar2( 1 )			null,
   Dat_Rojstva			date				null,
   EMSO				varchar2( 13 )			null,
   Kraj_Rojstva			varchar2( 30 )			null,
   Nas_Ulica			varchar2( 30 )			null,
   Nas_Posta			varchar2( 9 )			null,
   Nas_Kraj			varchar2( 30 )			null,
   Obcina_Id			number( 7 )			null,
   Drzava_Id			number( 7 )			null,
   Podjetje			varchar2( 40 )			null,
   Poklic_id			varchar2( 2 )			null,
   Dejavnost_id			varchar2( 10 )			null,
   Stopnja_izob			number( 2 )			null,
   Stan				number( 1 )			null,
   Tip_Os_Dok			varchar2( 2 )			null,
   Id_Os_Dok			varchar2( 15 )			null,
   Izd_Os_Dok			varchar2( 25 )			null,
   Dat_Izd_Os_Dok		date				null,
   Dat_Velj_Os_Dok		date				null,
   Sporocila			varchar( 1 )			null,
   Interes			number( 5 )			null,
   Opomba			varchar2( 30 )			null,
   stevilo_bivanj		number( 5 )			null,
   Tel				varchar2( 15 )			null,
   Fax				varchar2( 15 )			null,
   Email			varchar2( 30 )			null,
   zzzsstev			varchar2( 9 )			null) tablespace &tabele;

/*
Alter Table Gost add
 ( constraint PK00_Gost 
	primary key ( Gost_Id ) using index );
*/

create unique index IN00_Gost on Gost ( Gost_id ) tablespace &indeksi;
create index IN01_Gost on Gost (Naziv) tablespace &indeksi;
