Drop TABLE IMPULZI;

CREATE TABLE IMPULZI 
  ( IMPULZI_AI                  NUMBER(10)              NULL,
    SOBA_ID                     NUMBER(06)              NULL,
    TELEFON_ID                  NUMBER(06)              NOT NULL,
    KLICNA_ID                   VARCHAR2(30)            NOT NULL,
    DATUM_KLICA                 DATE                    NOT NULL,
    IMPULZI                     NUMBER(06)              NOT NULL,
    URA_TRAJANJE                DATE                    NOT NULL,
    URA_KONEC                   DATE                    NOT NULL,
    CENA                        NUMBER(14,2)            NOT NULL,
    STATUS                      NUMBER(01)              NOT NULL,
    DATUM_ZAPISA                DATE                    NOT NULL,
    PRIJAVA_ID			NUMBER( 7 )		NULL,
    RACUN_ID			NUMBER( 7 )		NULL,
    RACUN_ZAP			NUMBER( 7 )		NULL  ) tablespace &tabele;

CREATE UNIQUE INDEX IMPULZI0 ON IMPULZI (IMPULZI_AI) tablespace &indeksi;
CREATE INDEX IN01_IMPULZI ON IMPULZI(TELEFON_ID,DATUM_KLICA) tablespace &indeksi;

