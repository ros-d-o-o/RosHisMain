Drop Table STAROST_SKUPINE;


/* ----------------------------------------------------------- */
/*                     STAROSTNE SKUPINE		       */ 
/* ----------------------------------------------------------- */

Create Table STAROST_SKUPINE
( SKUPINA_ID			number( 2 )			not null,
  NAZIV				varchar2( 40 )			not null,
  LETO_OD			number( 3 )			not null,
  LETO_DO			number( 3 )			not null,
CONSTRAINT PK01_STAROST_SKUPINE
  PRIMARY KEY ( SKUPINA_ID ) ) tablespace RCP0_DATA;

