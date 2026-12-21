Drop Table PartnerZiro;


/* -------------------------------------------------------------------- */
/*                           P A R T N E R	 			*/
/* -------------------------------------------------------------------- */


Create Table PartnerZiro
 ( ziro_ai			number				not null,
   Partner_Id			number				not null,
   Banka_Id			number				not null,
   BankaNaziv			varchar2( 40 )			not null,
   Ziro				varchar2( 22 )			null,
   Sklic			varchar2( 22 )			null,
   Opomba			varchar2( 80 )			null,
   Datum	               	DATE				null
	) tablespace RCP0_DATA;
   

Alter Table PartnerZiro add
 ( constraint PK00_PartnerZiro
	primary key ( ziro_ai ) using index );


create index IN00_PartnerZiro on PartnerZiro
 ( Partner_Id ) tablespace RCP0_INDX;
create index IN01_PartnerZiro on PartnerZiro
 ( Banka_Id ) tablespace RCP0_INDX;
create index IN02_PartnerZiro on PartnerZiro
 ( BankaNaziv ) tablespace RCP0_INDX;
