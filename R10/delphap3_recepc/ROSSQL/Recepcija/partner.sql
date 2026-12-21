Drop Table Partner;


/* -------------------------------------------------------------------- */
/*                           P A R T N E R	 			*/
/* -------------------------------------------------------------------- */


Create Table Partner
 ( Partner_Id			number				not null,
   Oce_Partner_Id		number				null,
   Tip_Partner			number( 3 )			not null,
   Naziv			varchar2( 40 )			not null,
   Nas_Ulica			varchar2( 30 )			null,
   Posta_id			varchar2( 9 )			null,
   NazivPosta			varchar2( 30 )			null,
   Davcnastevilka		number( 8 )			null,
   Drzava_Id			number( 7 )			null,
   Obcina_Id			number( 4 )			null,
   ZZZS_Oe_Izp			varchar2( 5 )			null,
   Tel				varchar2( 15 )			null,
   Fax				varchar2( 15 )			null,
   Kon_Oseba			varchar2( 40 )			null,
   Ziro				varchar2( 22 )			null,
   Sklic			varchar2( 22 )			null,
   Rabat			number( 5,2 )			null,
   Nac_Obracun			number( 3 )			null,
   Provizija			number( 5,2 )			null,
   Klavzula			number( 3 )			null,
   Konto_Dob			varchar2( 8 )			null,
   Konto_Kup			varchar2( 8 )			null,
   Vrs_Promet_Dob		number( 7 )			null,
   Vrs_Promet_Kup		number( 7 )			null,
   Dob_Rok_Pla			number( 3 )			null,
   Kategorija_id		number( 3 )			null,
   Email			varchar2( 30 )			null,
   Opomba			varchar2( 80 )			null,
   Nazivmemo			varchar2( 240 )			null,
   DAT_PP               	DATE				null,
   DAT_ZP             		DATE				null,
   IZVOR   			VARCHAR2(10)			null,
   TIP_DAVCNEGA_ZAV  		NUMBER(6)			null) tablespace &tabele;
   
/*
Alter Table Partner add
 ( constraint PK00_Partner
	primary key ( Partner_Id ) using index );
*/

create unique index IN00_Partner on Partner
 ( Partner_Id );
create index IN01_Partner on Partner
 (Naziv) tablespace &indeksi;
create index IN02_Partner on Partner
 (tip_partner, partner_id) tablespace &indeksi;
create index IN03_Partner on Partner
 (davcnastevilka) tablespace &indeksi;
create index IN04_Partner on Partner
 (oce_partner_id) tablespace &indeksi;
create index IN05_Partner on Partner
 (tip_partner, naziv ) tablespace &indeksi;
