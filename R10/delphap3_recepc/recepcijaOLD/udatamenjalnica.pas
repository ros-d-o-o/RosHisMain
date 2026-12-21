unit udatamenjalnica;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, DB, 
  Wwdatsrc, Wwtable;

type
  TDatamenjalnica = class(TDataModule)
    menjlist: TwwTable;
    blagdnevnik: TwwTable;
    menjlistpom: TwwTable;
    blagdnevpom: TwwTable;
    partner: TwwTable;
    partnerpom: TwwTable;
    vrsta_prometa: TwwTable;
    vrstaprompom: TwwTable;
    wwsmenjlist: TwwDataSource;
    wwsblagdnevink: TwwDataSource;
    wwspartner: TwwDataSource;
    wwsvrstaprometa: TwwDataSource;
    tecajnica: TwwTable;
    tecaj: TwwTable;
    valuta: TwwTable;
    tecajnicapom: TwwTable;
    tecajpom: TwwTable;
    valutapom: TwwTable;
    wwstecajnica: TwwDataSource;
    wwsvaluta: TwwDataSource;
    wwstecaj: TwwDataSource;
    tecajTECAJNICA_ID: TFloatField;
    tecajVALUTA_ID: TFloatField;
    tecajEM: TFloatField;
    tecajNAK_TEC_EFE: TFloatField;
    tecajNAK_TEC_CEK: TFloatField;
    tecajSRE_TEC: TFloatField;
    tecajPRO_TEC_EFE: TFloatField;
    tecajPRO_TEC_CEK: TFloatField;
    osebje: TwwTable;
    drzava: TwwTable;
    drzavaDRZAVA_ID: TFloatField;
    drzavaOZNAKA: TStringField;
    drzavaNAZIV: TStringField;
    drzavaJEZIKOVNA_SKUPINA: TFloatField;
    drzavaVALUTA_ID: TFloatField;
    vrsta_prometaSKUPINA_PROMETA_ID: TFloatField;
    vrsta_prometaVRSTA_PROMETA_ID: TFloatField;
    vrsta_prometaNAZIV: TStringField;
    menjlistMenjlist_id: TFloatField;
    menjlistBLAG_DNEVNIK_ID: TFloatField;
    menjlistDatum: TDateTimeField;
    menjlistVrsta_prometa_id: TFloatField;
    menjlistStrm_mesto_id: TFloatField;
    menjlistPotlist: TStringField;
    menjlistImepriimek: TStringField;
    menjlistDrzava_id: TFloatField;
    menjlistOseba_id: TFloatField;
    menjlistBRUTOSIT: TFloatField;
    menjlistNETOSIT: TFloatField;
    menjlistPROVIZIJA: TFloatField;
    blagdnevnikBLAG_DNEVNIK_ID: TFloatField;
    blagdnevnikDATUM: TDateTimeField;
    blagdnevnikVRSTA_PROMETA_ID: TFloatField;
    blagdnevnikVALUTA_ID: TFloatField;
    blagdnevnikSTR_MESTO_ID: TFloatField;
    blagdnevnikMENJLIST_ID: TFloatField;
    blagdnevnikOPOMBA_STCEKA: TStringField;
    blagdnevnikPARTNER_ID: TFloatField;
    blagdnevnikZAC_STANJE_VALUTE: TFloatField;
    blagdnevnikZNESEK: TFloatField;
    blagdnevnikSALDO_VALUTE: TFloatField;
    blagdnevnikTECAJ: TFloatField;
    blagdnevnikPROVIZIJA: TFloatField;
    blagdnevnikZAC_STANJE_SIT: TFloatField;
    blagdnevnikSALDO_SIT: TFloatField;
    blagdnevnikDATUM_OBRACUNA: TDateTimeField;
    blagdnevnikSTATUS: TStringField;
    blagdnevniksaldo_sitpom: TFloatField;
    procedure menjlistCalcFields(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Datamenjalnica: TDatamenjalnica;

implementation

{$R *.DFM}

procedure TDatamenjalnica.menjlistCalcFields(DataSet: TDataSet);
begin
    MENJLISTBRUTOSIT.VALUE:=MENJLISTBRUTOSIT.VALUE+(BLAGDNEVNIKZNESEK.VALUE*BLAGDNEVNIKTECAJ.VALUE);
    MENJLISTPROVIZIJA.VALUE:=MENJLISTPROVIZIJA.VALUE+BLAGDNEVNIKPROVIZIJA.VALUE;
    MENJLISTNETOSIT.VALUE:=MENJLISTNETOSIT.VALUE+BLAGDNEVNIKPROVIZIJA.VALUE;
end;

end.
