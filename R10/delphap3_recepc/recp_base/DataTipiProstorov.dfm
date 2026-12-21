object dmTipiProstorov: TdmTipiProstorov
  OnCreate = DataModuleCreate
  Left = 251
  Top = 179
  Height = 484
  Width = 841
  object tblStrMesta: TFDTable
    ConnectionName = 'dbRecepc'
    IndexFieldNames = 'STR_MESTO_ID'
    TableName = 'STR_MESTO'
    Left = 265
    Top = 8
    object tblStrMestaSTR_MESTO_ID: TFloatField
      FieldName = 'STR_MESTO_ID'
    end
    object tblStrMestaOCE_STR_MESTO_ID: TFloatField
      FieldName = 'OCE_STR_MESTO_ID'
    end
    object tblStrMestaTIP_STR_MESTO: TFloatField
      FieldName = 'TIP_STR_MESTO'
    end
    object tblStrMestaNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 30
    end
    object tblStrMestaPOD_NAZIV: TStringField
      FieldName = 'POD_NAZIV'
      Size = 30
    end
    object tblStrMestaNAS_ULICA: TStringField
      FieldName = 'NAS_ULICA'
      Size = 30
    end
    object tblStrMestaNAS_KRAJ: TStringField
      FieldName = 'NAS_KRAJ'
      Size = 30
    end
    object tblStrMestaTEL: TStringField
      FieldName = 'TEL'
      Size = 15
    end
    object tblStrMestaFAX: TStringField
      FieldName = 'FAX'
      Size = 15
    end
    object tblStrMestaKON_OSEBA: TStringField
      FieldName = 'KON_OSEBA'
      Size = 30
    end
    object tblStrMestaDIREKTOR: TStringField
      FieldName = 'DIREKTOR'
      Size = 30
    end
    object tblStrMestaZIRO: TStringField
      FieldName = 'ZIRO'
      Size = 30
    end
    object tblStrMestaSKLIC: TStringField
      FieldName = 'SKLIC'
      Size = 30
    end
    object tblStrMestaBPIZD_ID: TFloatField
      FieldName = 'BPIZD_ID'
    end
    object tblStrMestaOPOMBA: TStringField
      FieldName = 'OPOMBA'
      Size = 30
    end
    object tblStrMestaNAS_POSTA: TStringField
      FieldName = 'NAS_POSTA'
      Size = 9
    end
    object tblStrMestaKNJIG_SIFRA: TStringField
      FieldName = 'KNJIG_SIFRA'
      Size = 15
    end
  end
  object dsStrMesta: TDataSource
    DataSet = tblStrMesta
    Left = 266
    Top = 56
  end
  object tblTipiGostov: TwwTable
    OnNewRecord = tblTipiGostovNewRecord
    ConnectionName = 'dbRecepc'
    IndexFieldNames = 'TIP_GOST_ID'
    TableName = 'TIP_GOST'
    ControlType.Strings = (
      'NAC_OBR_STORITEV;CustomEdit;cmbObracun'
      'VRSTA_CENIK;CustomEdit;cmbCenik')
    SyncSQLByRange = False
    NarrowSearch = False
    ValidateWithMask = True
    Left = 344
    Top = 8
    object tblTipiGostovTIP_GOST_ID: TFloatField
      DisplayLabel = '`ifra'
      DisplayWidth = 6
      FieldName = 'TIP_GOST_ID'
    end
    object tblTipiGostovNAZIV: TStringField
      DisplayLabel = 'Naziv'
      DisplayWidth = 30
      FieldName = 'NAZIV'
      Size = 30
    end
    object tblTipiGostovNAC_OBR_STORITEV: TFloatField
      DisplayLabel = 'Obraun dod.stor.'
      DisplayWidth = 16
      FieldName = 'NAC_OBR_STORITEV'
    end
    object tblTipiGostovVRSTA_CENIK: TFloatField
      DisplayLabel = 'Vrsta cenika'
      DisplayWidth = 13
      FieldName = 'VRSTA_CENIK'
    end
    object tblTipiGostovMAXPOP_D: TFloatField
      DisplayLabel = 'Max pop. DS'
      DisplayWidth = 10
      FieldName = 'MAXPOP_D'
    end
    object tblTipiGostovMAXPOP_H: TFloatField
      DisplayLabel = 'Max pop. HS'
      DisplayWidth = 10
      FieldName = 'MAXPOP_H'
    end
    object tblTipiGostovMAXPOP_Z: TFloatField
      DisplayLabel = 'Max pop. ZS'
      DisplayWidth = 10
      FieldName = 'MAXPOP_Z'
    end
    object tblTipiGostovNEAKTIVNO: TStringField
      DisplayLabel = 'Neaktivno'
      DisplayWidth = 1
      FieldName = 'NEAKTIVNO'
      Size = 1
    end
    object tblTipiGostovPREOBLACENJE: TFloatField
      DisplayLabel = 'Posteljnina'
      DisplayWidth = 9
      FieldName = 'PREOBLACENJE'
      Visible = False
    end
    object tblTipiGostovOPROSCEN: TStringField
      FieldName = 'OPROSCEN'
      Visible = False
      Size = 1
    end
  end
  object dsTipiGostov: TwwDataSource
    DataSet = tblTipiGostov
    Left = 344
    Top = 56
  end
  object tblVrsteProstorov: TwwTable
    ConnectionName = 'dbRecepc'
    IndexFieldNames = 'VRSTA_PROSTORA'
    TableName = 'VRSTA_PROSTORA'
    SyncSQLByRange = False
    NarrowSearch = False
    ValidateWithMask = True
    Left = 24
    Top = 8
  end
  object dsVrsteProstorov: TwwDataSource
    DataSet = tblVrsteProstorov
    Left = 24
    Top = 56
  end
  object tblTipiProstorov: TwwTable
    BeforeEdit = tblTipiProstorovBeforeEdit
    AfterPost = tblTipiProstorovAfterPost
    BeforeDelete = tblTipiProstorovBeforeDelete
    OnNewRecord = tblTipiProstorovNewRecord
    ConnectionName = 'dbRecepc'
    IndexFieldNames = 'VRSTA_PROSTORA;TIP_PROSTOR_ID'
    TableName = 'TIP_PROSTOR'
    ControlType.Strings = (
      'NazivVrsteProstora;CustomEdit;lcmbVrsta'
      'NazivKategorije;CustomEdit;lcmbKategorija')
    SyncSQLByRange = False
    NarrowSearch = False
    ValidateWithMask = True
    Left = 120
    Top = 8
    object tblTipiProstorovNazivVrsteProstora: TStringField
      DisplayLabel = 'Vrsta'
      DisplayWidth = 13
      FieldName = 'NazivVrsteProstora'
      LookupDataSet = tblVrsteProstorov
      LookupKeyFields = 'VRSTA_PROSTORA'
      LookupResultField = 'NAZIV'
      KeyFields = 'VRSTA_PROSTORA'
      Size = 15
      Lookup = True
    end
    object tblTipiProstorovTIP_PROSTOR_ID: TFloatField
      DisplayLabel = '`ifra'
      DisplayWidth = 6
      FieldName = 'TIP_PROSTOR_ID'
    end
    object tblTipiProstorovNAZIV: TStringField
      DisplayLabel = 'Naziv'
      DisplayWidth = 30
      FieldName = 'NAZIV'
      Size = 30
    end
    object tblTipiProstorovNazivKategorije: TStringField
      DisplayLabel = 'Kategorija'
      DisplayWidth = 20
      FieldName = 'NazivKategorije'
      LookupDataSet = tblKategorije
      LookupKeyFields = 'KATEGORIJA_ID'
      LookupResultField = 'NAZIV'
      KeyFields = 'KATEGORIJA_ID'
      Size = 30
      Lookup = True
    end
    object tblTipiProstorovST_LEZISC: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = '`t. le~ia'
      DisplayWidth = 10
      FieldName = 'ST_LEZISC'
    end
    object tblTipiProstorovST_POM_LEZISC: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = '`t. po. le~ia'
      DisplayWidth = 10
      FieldName = 'ST_POM_LEZISC'
    end
    object tblTipiProstorovSORT_ID: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Sort'
      DisplayWidth = 6
      FieldName = 'SORT_ID'
    end
    object tblTipiProstorovNAZIV_POTRD: TStringField
      DisplayLabel = 'Naziv za potrditev'
      DisplayWidth = 40
      FieldName = 'NAZIV_POTRD'
      Size = 40
    end
    object tblTipiProstorovSTORITEV_ID_SU: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'ID - doplailo SU'
      DisplayWidth = 14
      FieldName = 'STORITEV_ID_SU'
    end
    object tblTipiProstorovSTORITEV_ID_DPL: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'ID - doplailo soba'
      DisplayWidth = 16
      FieldName = 'STORITEV_ID_DPL'
    end
    object tblTipiProstorovVRSTA_PROSTORA: TFloatField
      DisplayWidth = 10
      FieldName = 'VRSTA_PROSTORA'
      Visible = False
    end
    object tblTipiProstorovKATEGORIJA_ID: TFloatField
      FieldName = 'KATEGORIJA_ID'
      Visible = False
    end
  end
  object dsTipiProstorov: TwwDataSource
    DataSet = tblTipiProstorov
    Left = 120
    Top = 56
  end
  object tblProstori: TwwTable
    BeforeEdit = tblProstoriBeforeEdit
    BeforePost = tblProstoriBeforePost
    AfterPost = tblProstoriAfterPost
    BeforeDelete = tblProstoriBeforeDelete
    OnNewRecord = tblProstoriNewRecord
    ConnectionName = 'dbRecepc'
    IndexFieldNames = 'OBRAT_ID;VRSTA_PROSTORA;PROSTOR_ID'
    TableName = 'PROSTOR'
    ControlType.Strings = (
      'NazivTipaProstora;CustomEdit;lcmbTipiProst'
      'NazivVrsteProstora;CustomEdit;lcmbVrsta'
      'STATUS_PROSTOR;CustomEdit;cmbStatus'
      'PAY_TV;CheckBox;1;0')
    SyncSQLByRange = False
    NarrowSearch = False
    ValidateWithMask = True
    Left = 200
    Top = 8
    object tblProstoriNazivVrsteProstora: TStringField
      DisplayLabel = 'Vrsta'
      DisplayWidth = 13
      FieldName = 'NazivVrsteProstora'
      LookupDataSet = tblVrsteProstorov
      LookupKeyFields = 'VRSTA_PROSTORA'
      LookupResultField = 'NAZIV'
      KeyFields = 'VRSTA_PROSTORA'
      Size = 15
      Lookup = True
    end
    object tblProstoriPROSTOR_ID: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = '`tevilka'
      DisplayWidth = 8
      FieldName = 'PROSTOR_ID'
    end
    object tblProstoriNazivTipaProstora: TStringField
      DisplayLabel = 'Tip prostora'
      DisplayWidth = 30
      FieldName = 'NazivTipaProstora'
      LookupDataSet = tblTipiProstorov
      LookupKeyFields = 'VRSTA_PROSTORA;TIP_PROSTOR_ID'
      LookupResultField = 'NAZIV'
      KeyFields = 'VRSTA_PROSTORA;TIP_PROSTOR_ID'
      Size = 30
      Lookup = True
    end
    object tblProstoriOZNAKA: TStringField
      DisplayLabel = 'Oznaka'
      DisplayWidth = 14
      FieldName = 'OZNAKA'
    end
    object tblProstoriSTATUS_PROSTOR: TFloatField
      DisplayLabel = 'Status'
      DisplayWidth = 13
      FieldName = 'STATUS_PROSTOR'
    end
    object tblProstoriNADSTROPJE: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Nadstropje'
      DisplayWidth = 9
      FieldName = 'NADSTROPJE'
    end
    object tblProstoriRAJON: TStringField
      DisplayLabel = 'Rajon'
      DisplayWidth = 5
      FieldName = 'RAJON'
      Size = 5
    end
    object tblProstoriOPIS_LEGE: TStringField
      DisplayLabel = 'Opis lege'
      DisplayWidth = 30
      FieldName = 'OPIS_LEGE'
      Size = 30
    end
    object tblProstoriOPREMA: TStringField
      DisplayLabel = 'Oprema'
      DisplayWidth = 30
      FieldName = 'OPREMA'
      Size = 30
    end
    object tblProstoriTEL: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Telefon'
      DisplayWidth = 10
      FieldName = 'TEL'
    end
    object tblProstoriBIVANJE: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = '`if. bivanja'
      DisplayWidth = 10
      FieldName = 'BIVANJE'
    end
    object tblProstoriKAPACITETA: TFloatField
      DisplayLabel = 'Dod. le~iae'
      DisplayWidth = 10
      FieldName = 'KAPACITETA'
    end
    object tblProstoriOBRACUN_SOBE: TStringField
      DisplayLabel = 'Obraun sobe'
      DisplayWidth = 12
      FieldName = 'OBRACUN_SOBE'
      Size = 1
    end
    object tblProstoriPAY_TV: TFloatField
      DisplayLabel = 'PayTV'
      DisplayWidth = 6
      FieldName = 'PAY_TV'
    end
    object tblProstoriTIP_PROSTOR_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'TIP_PROSTOR_ID'
      Visible = False
    end
    object tblProstoriOBRAT_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'OBRAT_ID'
      Visible = False
    end
    object tblProstoriVRSTA_PROSTORA: TFloatField
      DisplayWidth = 10
      FieldName = 'VRSTA_PROSTORA'
      Visible = False
    end
    object tblProstoriDAT_NEUPORAB_DO: TDateTimeField
      FieldName = 'DAT_NEUPORAB_DO'
      Visible = False
    end
    object tblProstoriOPOMBA: TStringField
      FieldName = 'OPOMBA'
      Visible = False
      Size = 100
    end
    object tblProstoriSTATUS_Z: TFloatField
      FieldName = 'STATUS_Z'
    end
  end
  object dsProstori: TwwDataSource
    DataSet = tblProstori
    Left = 200
    Top = 56
  end
  object tblTipiProstorovLookup: TwwTable
    ConnectionName = 'dbRecepc'
    IndexFieldNames = 'VRSTA_PROSTORA;TIP_PROSTOR_ID'
    MasterFields = 'VRSTA_PROSTORA'
    MasterSource = dsProstori
    TableName = 'TIP_PROSTOR'
    ControlType.Strings = (
      'NazivVrsteProstora;CustomEdit;')
    SyncSQLByRange = False
    NarrowSearch = False
    ValidateWithMask = True
    Left = 120
    Top = 104
    object tblTipiProstorovLookupVRSTA_PROSTORA: TFloatField
      DisplayWidth = 10
      FieldName = 'VRSTA_PROSTORA'
      Required = True
    end
    object tblTipiProstorovLookupTIP_PROSTOR_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'TIP_PROSTOR_ID'
      Required = True
    end
    object tblTipiProstorovLookupNAZIV: TStringField
      DisplayWidth = 30
      FieldName = 'NAZIV'
      Required = True
      Size = 30
    end
    object tblTipiProstorovLookupST_LEZISC: TFloatField
      DisplayWidth = 10
      FieldName = 'ST_LEZISC'
    end
    object tblTipiProstorovLookupST_POM_LEZISC: TFloatField
      DisplayWidth = 10
      FieldName = 'ST_POM_LEZISC'
    end
    object tblTipiProstorovLookupKATEGORIJA_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'KATEGORIJA_ID'
    end
    object StringField2: TStringField
      DisplayLabel = 'Vrsta'
      DisplayWidth = 13
      FieldName = 'NazivVrsteProstora'
      LookupDataSet = tblVrsteProstorov
      LookupKeyFields = 'VRSTA_PROSTORA'
      LookupResultField = 'NAZIV'
      KeyFields = 'VRSTA_PROSTORA'
      Visible = False
      Size = 15
      Lookup = True
    end
  end
  object tblOsebje: TwwTable
    ConnectionName = 'dbRecepc'
    IndexFieldNames = 'OSEBA_ID'
    TableName = 'OSEBJE'
    SyncSQLByRange = False
    NarrowSearch = False
    ValidateWithMask = True
    Left = 416
    Top = 8
    object tblOsebjeOSEBA_ID: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = '`ifra'
      DisplayWidth = 10
      FieldName = 'OSEBA_ID'
    end
    object tblOsebjeNAZIV: TStringField
      DisplayLabel = 'Naziv'
      DisplayWidth = 35
      FieldName = 'NAZIV'
      Size = 50
    end
    object tblOsebjeUPORABNISKO_IME: TStringField
      DisplayLabel = 'Uporabniako ime'
      DisplayWidth = 10
      FieldName = 'UPORABNISKO_IME'
    end
    object tblOsebjeODDELEK: TStringField
      DisplayLabel = 'Oddelek'
      DisplayWidth = 30
      FieldName = 'ODDELEK'
      Size = 50
    end
    object tblOsebjeTEL: TStringField
      DisplayLabel = 'Telefon'
      DisplayWidth = 15
      FieldName = 'TEL'
      Size = 15
    end
    object tblOsebjeFAX: TStringField
      DisplayLabel = 'Fax'
      DisplayWidth = 15
      FieldName = 'FAX'
      Size = 15
    end
    object tblOsebjeEMAIL: TStringField
      DisplayLabel = 'E-mail'
      DisplayWidth = 35
      FieldName = 'EMAIL'
      Size = 50
    end
    object tblOsebjeNAS_ULICA: TStringField
      DisplayLabel = 'Naslov'
      DisplayWidth = 30
      FieldName = 'NAS_ULICA'
      Size = 30
    end
    object tblOsebjeNAS_POSTA: TStringField
      DisplayLabel = 'Poata'
      DisplayWidth = 30
      FieldName = 'NAS_POSTA'
      Size = 30
    end
    object tblOsebjeNAS_KRAJ: TStringField
      DisplayLabel = 'Kraj'
      DisplayWidth = 30
      FieldName = 'NAS_KRAJ'
      Size = 30
    end
    object tblOsebjeFUNKCIJA: TFloatField
      DisplayLabel = 'Funkcija'
      DisplayWidth = 10
      FieldName = 'FUNKCIJA'
    end
    object tblOsebjeSTR_MESTO_ID: TFloatField
      DisplayLabel = 'Str. mesto'
      DisplayWidth = 10
      FieldName = 'STR_MESTO_ID'
    end
    object tblOsebjeKAD_NORMATIV: TStringField
      DisplayLabel = 'Kad. normativ'
      DisplayWidth = 5
      FieldName = 'KAD_NORMATIV'
      Visible = False
      Size = 5
    end
    object tblOsebjeREG_ST_ZDRAVNIK: TFloatField
      DisplayLabel = 'Reg. at. zdravnika'
      DisplayWidth = 10
      FieldName = 'REG_ST_ZDRAVNIK'
      Visible = False
    end
    object tblOsebjeSIS_KONTO: TStringField
      DisplayLabel = 'SIS konto'
      DisplayWidth = 20
      FieldName = 'SIS_KONTO'
      Visible = False
    end
    object tblOsebjeKNJIG_SIFRA: TStringField
      DisplayLabel = 'Knj. aifra'
      DisplayWidth = 10
      FieldName = 'KNJIG_SIFRA'
      Visible = False
      Size = 15
    end
  end
  object dsOsebje: TwwDataSource
    DataSet = tblOsebje
    Left = 416
    Top = 56
  end
  object tblValute: TwwTable
    ConnectionName = 'dbRecepc'
    IndexFieldNames = 'VALUTA_ID'
    TableName = 'VALUTA'
    SyncSQLByRange = False
    NarrowSearch = False
    ValidateWithMask = True
    Left = 480
    Top = 8
    object tblValuteVALUTA_ID: TFloatField
      DisplayLabel = '`ifra'
      DisplayWidth = 6
      FieldName = 'VALUTA_ID'
    end
    object tblValuteOZNAKA: TStringField
      DisplayLabel = 'Oznaka'
      DisplayWidth = 6
      FieldName = 'OZNAKA'
      Size = 5
    end
    object tblValuteNAZIV: TStringField
      DisplayLabel = 'Naziv'
      DisplayWidth = 40
      FieldName = 'NAZIV'
      Size = 40
    end
  end
  object dsValute: TwwDataSource
    DataSet = tblValute
    Left = 480
    Top = 56
  end
  object tblDrzave: TwwTable
    ConnectionName = 'dbRecepc'
    IndexFieldNames = 'DRZAVA_ID'
    TableName = 'DRZAVA'
    ControlType.Strings = (
      'PRIVZET_JEZIK_SK;CustomEdit;cmbJezikSk'
      'REGIJA_ID;CustomEdit;cmbRegija'
      'NazivRegije;CustomEdit;cmbRegija'
      'NazivJezikSkup;CustomEdit;cmbJezikSk'
      'VALUTA_ID;CustomEdit;lcmbValutaSif')
    SyncSQLByRange = False
    NarrowSearch = False
    ValidateWithMask = True
    Left = 536
    Top = 8
    object tblDrzaveDRZAVA_ID: TFloatField
      DisplayLabel = '`ifra'
      DisplayWidth = 6
      FieldName = 'DRZAVA_ID'
    end
    object tblDrzaveOZNAKA: TStringField
      DisplayLabel = 'Oznaka'
      DisplayWidth = 6
      FieldName = 'OZNAKA'
      Size = 5
    end
    object tblDrzaveNAZIV: TStringField
      DisplayLabel = 'Naziv'
      DisplayWidth = 30
      FieldName = 'NAZIV'
      Size = 40
    end
    object tblDrzaveDRZAVA_ID_SURS: TFloatField
      DisplayLabel = '`ifra SURS'
      DisplayWidth = 6
      FieldName = 'DRZAVA_ID_SURS'
    end
    object tblDrzaveNAZIV_SURS: TStringField
      DisplayLabel = 'Naziv SURS'
      DisplayWidth = 30
      FieldName = 'NAZIV_SURS'
      Size = 40
    end
    object tblDrzaveNazivJezikSkup: TStringField
      DisplayLabel = 'Jezikovna sk.'
      DisplayWidth = 15
      FieldName = 'NazivJezikSkup'
      LookupDataSet = tblJezikSkup
      LookupKeyFields = 'JEZIKOVNA_SKUPINA'
      LookupResultField = 'NAZIV'
      KeyFields = 'PRIVZET_JEZIK_SK'
      Lookup = True
    end
    object tblDrzaveVALUTA_ID: TFloatField
      DisplayLabel = 'Valuta'
      DisplayWidth = 5
      FieldName = 'VALUTA_ID'
    end
    object tblDrzaveOznakaValute: TStringField
      DisplayLabel = ' '
      DisplayWidth = 5
      FieldName = 'OznakaValute'
      LookupDataSet = tblValute
      LookupKeyFields = 'VALUTA_ID'
      LookupResultField = 'OZNAKA'
      KeyFields = 'VALUTA_ID'
      Size = 3
      Lookup = True
    end
    object tblDrzaveNazivRegije: TStringField
      DisplayLabel = 'Regija'
      DisplayWidth = 20
      FieldName = 'NazivRegije'
      LookupDataSet = tblRegija
      LookupKeyFields = 'REGIJA_ID'
      LookupResultField = 'NAZIV'
      KeyFields = 'REGIJA_ID'
      Size = 25
      Lookup = True
    end
    object tblDrzaveTITULA_M: TStringField
      DisplayLabel = 'Titula M'
      DisplayWidth = 10
      FieldName = 'TITULA_M'
    end
    object tblDrzaveTITULA_Z: TStringField
      DisplayLabel = 'Titula }'
      DisplayWidth = 10
      FieldName = 'TITULA_Z'
    end
    object tblDrzaveNAGOVOR_M: TStringField
      DisplayLabel = 'Nagovor M'
      DisplayWidth = 20
      FieldName = 'NAGOVOR_M'
      Size = 30
    end
    object tblDrzaveNAGOVOR_Z: TStringField
      DisplayLabel = 'Nagovor Z'
      DisplayWidth = 20
      FieldName = 'NAGOVOR_Z'
      Size = 30
    end
    object tblDrzaveNARODNOST: TStringField
      DisplayLabel = 'Narodnost'
      DisplayWidth = 15
      FieldName = 'NARODNOST'
      Size = 30
    end
    object tblDrzaveREGIJA_ID: TFloatField
      DisplayLabel = 'Regija'
      DisplayWidth = 3
      FieldName = 'REGIJA_ID'
      Visible = False
    end
    object tblDrzavePRIVZET_JEZIK_SK: TFloatField
      FieldName = 'PRIVZET_JEZIK_SK'
      Required = True
      Visible = False
    end
  end
  object dsDrzave: TwwDataSource
    DataSet = tblDrzave
    Left = 536
    Top = 56
  end
  object tblKategorije: TwwTable
    ConnectionName = 'dbRecepc'
    IndexFieldNames = 'KATEGORIJA_ID'
    TableName = 'KATEGORIJA'
    SyncSQLByRange = False
    NarrowSearch = False
    ValidateWithMask = True
    Left = 24
    Top = 128
    object tblKategorijeKATEGORIJA_ID: TFloatField
      DisplayLabel = '`ifra'
      DisplayWidth = 6
      FieldName = 'KATEGORIJA_ID'
      Required = True
    end
    object tblKategorijeNAZIV: TStringField
      DisplayLabel = 'Naziv'
      DisplayWidth = 40
      FieldName = 'NAZIV'
      Size = 30
    end
    object tblKategorijeSTROSKOVNO_MESTO: TFloatField
      FieldName = 'STROSKOVNO_MESTO'
      Visible = False
    end
  end
  object dsKategorije: TwwDataSource
    DataSet = tblKategorije
    Left = 24
    Top = 176
  end
  object sqlInvr_update: TFDQuery
    ConnectionName = 'dbRecepc'
    Left = 24
    Top = 236
  end
  object sqlInvr_insert: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'insert into INVERTI'
      '  (KLJUCNO_POLJE,OBRAT_ID,TIP_PROSTOR_ID,PROSTOR_ID,DATUM,'
      '   KAPACITETA,ZASEDENO,KAPACITETA_L,ZASEDENO_M,ZASEDENO_Z,'
      '   REZERVIRANO,REZERVIRANO_M,REZERVIRANO_Z,'
      '   POTRJENO,POTRJENO_M,POTRJENO_Z)'
      'values'
      '  (:KLJUCNO_POLJE,:OBRAT_ID,:TIP_PROSTOR_ID,:PROSTOR_ID,:DATUM,'
      '   :KAPACITETA,0,:KAPACITETA_L,0,0,0,0,0,0,0,0)'
      '')
    Params.Data = {
      010007000D4B4C4A55434E4F5F504F4C4A450006080000000000000000000000
      084F425241545F4944000304000000000000000E5449505F50524F53544F525F
      4944000304000000000000000A50524F53544F525F4944000304000000000000
      0005444154554D000B080000002C845D40CB4200000A4B415041434954455441
      000304000000000000000C4B4150414349544554415F4C000304000000000000
      00}
    Left = 92
    Top = 236
  end
  object sqlUpdate_soba: TFDQuery
    ConnectionName = 'dbRecepc'
    UpdateOptions.RequestLive = True
    SQL.Strings = (
      'select *'
      'from INVERTI'
      'where OBRAT_ID = :Obrat and'
      '      TIP_PROSTOR_ID = :Tip and'
      '      PROSTOR_ID = :Soba and'
      '      DATUM >= :Datum')
    Params.Data = {
      01000400054F6272617400030400000000000000035469700003040000000000
      000004536F62610003040000000000000005446174756D000B080000002C845D
      40CB420000}
    Left = 160
    Top = 236
    object sqlUpdate_sobaKLJUCNO_POLJE: TFloatField
      FieldName = 'KLJUCNO_POLJE'
    end
    object sqlUpdate_sobaOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
    end
    object sqlUpdate_sobaTIP_PROSTOR_ID: TFloatField
      FieldName = 'TIP_PROSTOR_ID'
    end
    object sqlUpdate_sobaPROSTOR_ID: TFloatField
      FieldName = 'PROSTOR_ID'
    end
    object sqlUpdate_sobaDATUM: TDateTimeField
      FieldName = 'DATUM'
    end
    object sqlUpdate_sobaKAPACITETA: TFloatField
      FieldName = 'KAPACITETA'
    end
    object sqlUpdate_sobaZASEDENO: TFloatField
      FieldName = 'ZASEDENO'
    end
    object sqlUpdate_sobaKAPACITETA_L: TFloatField
      FieldName = 'KAPACITETA_L'
    end
    object sqlUpdate_sobaZASEDENO_M: TFloatField
      FieldName = 'ZASEDENO_M'
    end
    object sqlUpdate_sobaZASEDENO_Z: TFloatField
      FieldName = 'ZASEDENO_Z'
    end
    object sqlUpdate_sobaREZERVIRANO: TFloatField
      FieldName = 'REZERVIRANO'
    end
    object sqlUpdate_sobaREZERVIRANO_M: TFloatField
      FieldName = 'REZERVIRANO_M'
    end
    object sqlUpdate_sobaREZERVIRANO_Z: TFloatField
      FieldName = 'REZERVIRANO_Z'
    end
    object sqlUpdate_sobaPOTRJENO: TFloatField
      FieldName = 'POTRJENO'
    end
    object sqlUpdate_sobaPOTRJENO_M: TFloatField
      FieldName = 'POTRJENO_M'
    end
    object sqlUpdate_sobaPOTRJENO_Z: TFloatField
      FieldName = 'POTRJENO_Z'
    end
  end
  object tblTipiProgramov: TwwTable
    ConnectionName = 'dbRecepc'
    IndexFieldNames = 'TIP_PROGRAM_ID'
    TableName = 'TIP_PROGRAM'
    SyncSQLByRange = False
    NarrowSearch = False
    ValidateWithMask = True
    Left = 536
    Top = 110
    object tblTipiProgramovTIP_PROGRAM_ID: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = '`ifra'
      DisplayWidth = 6
      FieldName = 'TIP_PROGRAM_ID'
      Required = True
    end
    object tblTipiProgramovNAZIV: TStringField
      DisplayLabel = 'Naziv'
      DisplayWidth = 30
      FieldName = 'NAZIV'
      Required = True
      Size = 30
    end
    object tblTipiProgramovCENIK_ID: TFloatField
      DisplayLabel = 'Vrsta cenika'
      DisplayWidth = 12
      FieldName = 'CENIK_ID'
    end
    object tblTipiProgramovSTORITEV_ID_ZDR: TFloatField
      DisplayLabel = 'Zdravstvena storitev'
      DisplayWidth = 10
      FieldName = 'STORITEV_ID_ZDR'
    end
    object tblTipiProgramovSTORITEV_ID_WEL: TFloatField
      DisplayLabel = 'Wellness storitev'
      DisplayWidth = 10
      FieldName = 'STORITEV_ID_WEL'
    end
    object tblTipiProgramovNEAKTIVNO: TStringField
      DisplayLabel = 'Neaktivno'
      DisplayWidth = 1
      FieldName = 'NEAKTIVNO'
      Size = 1
    end
    object tblTipiProgramovOPROSCEN: TStringField
      FieldName = 'OPROSCEN'
      Visible = False
      Size = 1
    end
  end
  object dsTipiProgramov: TwwDataSource
    DataSet = tblTipiProgramov
    Left = 536
    Top = 158
  end
  object tblJezikSkup: TwwTable
    ConnectionName = 'dbRecepc'
    IndexFieldNames = 'JEZIKOVNA_SKUPINA'
    TableName = 'JEZIKOVNA_SKUPINA'
    SyncSQLByRange = False
    NarrowSearch = False
    ValidateWithMask = True
    Left = 600
    Top = 8
    object tblJezikSkupNAZIV: TStringField
      DisplayLabel = 'Naziv'
      DisplayWidth = 30
      FieldName = 'NAZIV'
      Required = True
      Size = 30
    end
    object tblJezikSkupJEZIKOVNA_SKUPINA: TFloatField
      DisplayWidth = 10
      FieldName = 'JEZIKOVNA_SKUPINA'
      Required = True
      Visible = False
    end
  end
  object dsJezikSkup: TwwDataSource
    DataSet = tblJezikSkup
    Left = 600
    Top = 56
  end
  object sqlTG_Popust: TFDQuery
    OnCalcFields = sqlTG_PopustCalcFields
    OnNewRecord = sqlTG_PopustNewRecord
    ConnectionName = 'DBRECEPC'
    UpdateOptions.RequestLive = True
    SQL.Strings = (
      'select * from TIP_GOST_POPUST'
      'where TIP_GOST_ID =:Tip_Gosta'
      'order by TIP_GOST_ID')
    Params.Data = {01000100095469705F476F73746100030400010000000001}
    Left = 344
    Top = 108
    object sqlTG_PopustTIP_GOST_ID: TFloatField
      Alignment = taLeftJustify
      FieldName = 'TIP_GOST_ID'

    end
    object sqlTG_PopustPOPUST_ID: TFloatField
      Alignment = taLeftJustify
      FieldName = 'POPUST_ID'

    end
    object sqlTG_PopustNazivPopusta: TStringField
      DisplayWidth = 30
      FieldName = 'NazivPopusta'
      Size = 30
      Calculated = True
    end
    object sqlTG_PopustProcent: TFloatField
      Alignment = taLeftJustify
      FieldName = 'Procent'
      Calculated = True
    end
    object sqlTG_PopustStratus: TStringField
      FieldName = 'Stratus'
      Calculated = True
    end
    object sqlTG_PopustNazivTipaGosta: TStringField
      FieldName = 'NazivTipaGosta'
      Size = 30
      Calculated = True
    end
    object sqlTG_PopustObracStor: TStringField
      FieldName = 'ObracStor'
      Calculated = True
    end
    object sqlTG_PopustOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'

    end
    object sqlTG_PopustODSTOTEK: TFloatField
      Alignment = taLeftJustify
      FieldName = 'ODSTOTEK'

    end
    object sqlTG_PopustNazivObrata: TStringField
      DisplayWidth = 30
      FieldName = 'NazivObrata'
      Size = 30
      Calculated = True
    end
  end
  object dsTG_Popust: TDataSource
    DataSet = sqlTG_Popust
    Left = 344
    Top = 156
  end
  object sqlTG_TG: TFDQuery
    OnCalcFields = sqlTG_TGCalcFields
    OnNewRecord = sqlTG_TGNewRecord
    ConnectionName = 'DBRECEPC'
    UpdateOptions.RequestLive = True
    SQL.Strings = (
      'select * from TIP_GOST_TIP_GOST'
      'where TIP_GOST_ID =:Tip_Gosta'
      'order by TIP_GOST_ID'
      '')
    Params.Data = {01000100095469705F476F73746100030400010000000001}
    Left = 412
    Top = 108
    object sqlTG_TGTIP_GOST_ID: TFloatField
      FieldName = 'TIP_GOST_ID'

    end
    object sqlTG_TGPTIP_GOST_ID: TFloatField
      FieldName = 'PTIP_GOST_ID'

    end
    object sqlTG_TGObracStor: TStringField
      FieldName = 'ObracStor'
      Calculated = True
    end
    object sqlTG_TGNazivTipaGosta: TStringField
      FieldName = 'NazivTipaGosta'
      Size = 30
      Calculated = True
    end
    object sqlTG_TGNazivPovTipGosta: TStringField
      FieldName = 'NazivPovTipGosta'
      Size = 30
      Calculated = True
    end
  end
  object dsTG_TG: TDataSource
    DataSet = sqlTG_TG
    Left = 412
    Top = 156
  end
  object tblStatGosta: TwwTable
    ConnectionName = 'dbRecepc'
    IndexFieldNames = 'STATUS_GOSTA_ID'
    TableName = 'STATUS_GOSTA'
    SyncSQLByRange = False
    NarrowSearch = False
    ValidateWithMask = True
    Left = 608
    Top = 110
    object tblStatGostaSTATUS_GOSTA_ID: TStringField
      DisplayLabel = '`ifra'
      DisplayWidth = 6
      FieldName = 'STATUS_GOSTA_ID'
      Required = True
      EditMask = '999;0;_'
      Size = 3
    end
    object tblStatGostaNAZIV: TStringField
      DisplayLabel = 'Naziv'
      DisplayWidth = 30
      FieldName = 'NAZIV'
      Required = True
      Size = 30
    end
    object tblStatGostaBIV_OD: TFloatField
      DisplayLabel = '`t. bivanj od'
      DisplayWidth = 10
      FieldName = 'BIV_OD'
    end
    object tblStatGostaBIV_DO: TFloatField
      DisplayLabel = '`t. bivanj do'
      DisplayWidth = 10
      FieldName = 'BIV_DO'
    end
    object tblStatGostaNOC_OD: TFloatField
      DisplayLabel = '`t. noitev od'
      DisplayWidth = 10
      FieldName = 'NOC_OD'
    end
    object tblStatGostaNOC_DO: TFloatField
      DisplayLabel = '`t. noitev do'
      DisplayWidth = 10
      FieldName = 'NOC_DO'
    end
  end
  object dsStatGosta: TwwDataSource
    DataSet = tblStatGosta
    Left = 608
    Top = 158
  end
  object tblPlacila: TwwTable
    OnNewRecord = tblPlacilaNewRecord
    ConnectionName = 'DBRECEPC'
    IndexFieldNames = 'TIP_PLACILO_ID'
    TableName = 'PLACILO'
    ControlType.Strings = (
      'VRSTA_PLACILA;CustomEdit;cmbVrstaP')
    SyncSQLByRange = False
    NarrowSearch = False
    ValidateWithMask = True
    Left = 680
    Top = 12
    object tblPlacilaTIP_PLACILO_ID: TFloatField
      DisplayLabel = '`ifra'
      DisplayWidth = 6
      FieldName = 'TIP_PLACILO_ID'
      Required = True
    end
    object tblPlacilaTIP_PLACILO: TStringField
      DisplayLabel = 'Naziv plaila'
      DisplayWidth = 20
      FieldName = 'TIP_PLACILO'
      Required = True
    end
    object tblPlacilaMETODA: TFloatField
      DisplayLabel = 'Metoda'
      DisplayWidth = 10
      FieldName = 'METODA'
      Required = True
    end
    object tblPlacilaTIP_PARTNER: TFloatField
      DisplayLabel = 'Tip partnerja'
      DisplayWidth = 10
      FieldName = 'TIP_PARTNER'
    end
    object tblPlacilaZAVEZANEC: TFloatField
      DisplayLabel = 'Davni zavezanec'
      DisplayWidth = 15
      FieldName = 'ZAVEZANEC'
    end
    object tblPlacilaKONTO_ID: TStringField
      DisplayLabel = 'Konto'
      DisplayWidth = 10
      FieldName = 'KONTO_ID'
      Size = 6
    end
    object tblPlacilaVRSTA_PLACILA: TFloatField
      DisplayLabel = 'Vrsta plaila'
      DisplayWidth = 18
      FieldName = 'VRSTA_PLACILA'
    end
    object tblPlacilaF_PLACILO: TStringField
      DisplayLabel = 'Fisk. oznaka'
      DisplayWidth = 5
      FieldName = 'F_PLACILO'
      Size = 5
    end
    object tblPlacilaST_KOPIJ: TFloatField
      DisplayLabel = '`t. kopij ra.'
      DisplayWidth = 10
      FieldName = 'ST_KOPIJ'
    end
    object tblPlacilaKNJ_SIFRA: TStringField
      FieldName = 'KNJ_SIFRA'
      Required = True
      Visible = False
      Size = 15
    end
  end
  object dsPlacila: TwwDataSource
    DataSet = tblPlacila
    Left = 680
    Top = 60
  end
  object tblTipiProdKanal: TwwTable
    ConnectionName = 'dbRecepc'
    IndexFieldNames = 'TIP_PK_ID'
    TableName = 'TIP_PRODKANAL'
    SyncSQLByRange = False
    NarrowSearch = False
    ValidateWithMask = True
    Left = 536
    Top = 214
    object tblTipiProdKanalTIP_PK_ID: TFloatField
      DisplayLabel = '`ifra'
      DisplayWidth = 8
      FieldName = 'TIP_PK_ID'
      Required = True
    end
    object tblTipiProdKanalNAZIV: TStringField
      DisplayLabel = 'Naziv'
      DisplayWidth = 35
      FieldName = 'NAZIV'
      Required = True
      Size = 30
    end
    object tblTipiProdKanalNEAKTIVNO: TStringField
      DisplayLabel = 'Neaktivno'
      DisplayWidth = 1
      FieldName = 'NEAKTIVNO'
      Size = 1
    end
  end
  object dsTipiProdKanal: TwwDataSource
    DataSet = tblTipiProdKanal
    Left = 536
    Top = 262
  end
  object tblPrazniki: TwwTable
    ConnectionName = 'dbRecepc'
    IndexFieldNames = 'DATUM'
    TableName = 'PRAZNIKI'
    SyncSQLByRange = False
    NarrowSearch = False
    ValidateWithMask = True
    Left = 752
    Top = 12
    object tblPraznikiDATUM: TDateTimeField
      DisplayLabel = 'Datum'
      DisplayWidth = 10
      FieldName = 'DATUM'
      Required = True
    end
    object tblPraznikiOPIS: TStringField
      DisplayLabel = 'Opis'
      DisplayWidth = 40
      FieldName = 'OPIS'
      Required = True
      Size = 40
    end
  end
  object dsPrazniki: TwwDataSource
    DataSet = tblPrazniki
    Left = 752
    Top = 60
  end
  object tblDokumenti: TwwTable
    ConnectionName = 'DBRECEPC'
    TableName = 'OSEBNI_DOKUMENTI'
    SyncSQLByRange = False
    NarrowSearch = False
    ValidateWithMask = True
    Left = 683
    Top = 114
    object tblDokumentiDOKUMENT_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'DOKUMENT_ID'
      Required = True
    end
    object tblDokumentiNAZIV: TStringField
      DisplayWidth = 60
      FieldName = 'NAZIV'
      Required = True
      Size = 60
    end
  end
  object dsDokumenti: TwwDataSource
    DataSet = tblDokumenti
    Left = 683
    Top = 162
  end
  object tblPrehodi: TwwTable
    ConnectionName = 'DBRECEPC'
    TableName = 'MEJNI_PREHODI'
    SyncSQLByRange = False
    NarrowSearch = False
    ValidateWithMask = True
    Left = 754
    Top = 114
    object tblPrehodiPREHOD_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'PREHOD_ID'
      Required = True
    end
    object tblPrehodiNAZIV: TStringField
      DisplayWidth = 60
      FieldName = 'NAZIV'
      Required = True
      Size = 50
    end
    object tblPrehodiVRSTA: TStringField
      DisplayWidth = 20
      FieldName = 'VRSTA'
      Required = True
    end
  end
  object dsPrehodi: TwwDataSource
    DataSet = tblPrehodi
    Left = 754
    Top = 162
  end
  object tblRegija: TwwTable
    ConnectionName = 'DBRECEPC'
    IndexFieldNames = 'REGIJA_ID'
    TableName = 'REGIJA'
    SyncSQLByRange = False
    NarrowSearch = False
    ValidateWithMask = True
    Left = 754
    Top = 215
    object tblRegijaREGIJA_ID: TFloatField
      Alignment = taLeftJustify
      DisplayWidth = 3
      FieldName = 'REGIJA_ID'
      Required = True
    end
    object tblRegijaNAZIV: TStringField
      DisplayWidth = 30
      FieldName = 'NAZIV'
      Required = True
      Size = 40
    end
    object tblRegijaOPIS: TStringField
      DisplayLabel = 'Opis'
      DisplayWidth = 50
      FieldName = 'OPIS'
      Size = 50
    end
  end
  object dsRegija: TwwDataSource
    DataSet = tblRegija
    Left = 754
    Top = 261
  end
  object tblPosta: TwwTable
    ConnectionName = 'DBRECEPC'
    IndexFieldNames = 'POSTA_ID'
    TableName = 'POSTA'
    ControlType.Strings = (
      'NazivRegije;CustomEdit;cmbRegija'
      'NazivDrzave;CustomEdit;cmbDrzava')
    SyncSQLByRange = False
    NarrowSearch = False
    ValidateWithMask = True
    Left = 682
    Top = 217
    object tblPostaPOSTA_ID: TStringField
      DisplayLabel = '`ifra'
      DisplayWidth = 9
      FieldName = 'POSTA_ID'
      Required = True
      Size = 9
    end
    object tblPostaNAZIVPOSTA: TStringField
      DisplayLabel = 'Naziv'
      DisplayWidth = 40
      FieldName = 'NAZIVPOSTA'
      Size = 40
    end
    object tblPostaNazivDrzave: TStringField
      DisplayLabel = 'Dr~ava'
      DisplayWidth = 36
      FieldName = 'NazivDrzave'
      LookupDataSet = sqlDrzava
      LookupKeyFields = 'DRZAVA_ID'
      LookupResultField = 'NAZIV'
      KeyFields = 'DRZAVA_ID'
      Lookup = True
    end
    object tblPostaNazivRegije: TStringField
      DisplayLabel = 'Regija'
      DisplayWidth = 20
      FieldName = 'NazivRegije'
      LookupDataSet = tblRegija
      LookupKeyFields = 'REGIJA_ID'
      LookupResultField = 'NAZIV'
      KeyFields = 'REGIJA_ID'
      Lookup = True
    end
    object tblPostaDRZAVA_ID: TFloatField
      DisplayLabel = '`ifra dr~ave'
      FieldName = 'DRZAVA_ID'
      Required = True
      Visible = False
    end
    object tblPostaREGIJA_ID: TFloatField
      DisplayLabel = '`ifra'
      DisplayWidth = 5
      FieldName = 'REGIJA_ID'
      Visible = False
    end
  end
  object dsPosta: TwwDataSource
    DataSet = tblPosta
    Left = 682
    Top = 263
  end
  object tblPonudbe: TwwTable
    ConnectionName = 'DBRECEPC'
    IndexFieldNames = 'PONUDBA_ID'
    TableName = 'PONUDBE'
    SyncSQLByRange = False
    NarrowSearch = False
    ValidateWithMask = True
    Left = 612
    Top = 215
    object tblPonudbePONUDBA_ID: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = '`ifra'
      DisplayWidth = 6
      FieldName = 'PONUDBA_ID'
      Required = True
    end
    object tblPonudbeNAZIV: TStringField
      DisplayLabel = 'Naziv'
      DisplayWidth = 40
      FieldName = 'NAZIV'
      Required = True
      Size = 50
    end
    object tblPonudbeOPIS: TStringField
      DisplayLabel = 'Opis'
      DisplayWidth = 50
      FieldName = 'OPIS'
      Size = 250
    end
  end
  object dsPonudbe: TwwDataSource
    DataSet = tblPonudbe
    Left = 612
    Top = 261
  end
  object tblNapake: TwwTable
    ConnectionName = 'DBRECEPC'
    IndexFieldNames = 'NAPAKA_ID'
    TableName = 'TIP_NAPAKE'
    SyncSQLByRange = False
    NarrowSearch = False
    ValidateWithMask = True
    Left = 538
    Top = 313
    object tblNapakeNAPAKA_ID: TFloatField
      DisplayLabel = '`ifra'
      DisplayWidth = 6
      FieldName = 'NAPAKA_ID'
      Required = True
    end
    object tblNapakeNAZIV: TStringField
      DisplayLabel = 'Naziv napake'
      DisplayWidth = 40
      FieldName = 'NAZIV'
      Required = True
      Size = 50
    end
  end
  object dsNapake: TwwDataSource
    DataSet = tblNapake
    Left = 538
    Top = 359
  end
  object SaveExcel: TSaveDialog
    DefaultExt = 'csv'
    Filter = 'Excel csv|*.csv'
    Options = [ofReadOnly, ofOverwritePrompt, ofHideReadOnly, ofPathMustExist]
    Left = 30
    Top = 306
  end
  object sqlDrzava: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select NAZIV, OZNAKA, DRZAVA_ID from DRZAVA'
      'order by NAZIV')
    ValidateWithMask = True
    Left = 684
    Top = 324
    object sqlDrzavaNAZIV: TStringField
      DisplayLabel = 'Naziv dr~ave'
      DisplayWidth = 30
      FieldName = 'NAZIV'

      Size = 40
    end
    object sqlDrzavaOZNAKA: TStringField
      DisplayLabel = 'Oznaka'
      DisplayWidth = 6
      FieldName = 'OZNAKA'

      Size = 5
    end
    object sqlDrzavaDRZAVA_ID: TFloatField
      DisplayLabel = '`ifra'
      DisplayWidth = 6
      FieldName = 'DRZAVA_ID'

    end
  end
end
