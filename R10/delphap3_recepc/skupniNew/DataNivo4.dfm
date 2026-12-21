inherited dmNivo4: TdmNivo4
  Left = 315
  Top = 295
  Width = 376
  object sqlNivo4: TFDQuery
    ConnectionName = 'GASTRO'
    SQL.Strings = (
      'SELECT * FROM NIVO4'
      '')
    Left = 296
    Top = 40
  end
  object ProviderNivo4: TProvider
    DataSet = sqlNivo4
    Left = 208
    Top = 40
  end
  object tblNivo4: TwwClientDataSet
    ProviderName = 'ProviderNivo4'
    AfterPost = tblNivo4AfterPost
    AfterDelete = tblNivo4AfterDelete
    OnNewRecord = tblNivo4NewRecord
    OnReconcileError = tblNivo4ReconcileError
    ValidateWithMask = True
    Left = 40
    Top = 40
    object tblNivo4NIVO4_ID: TFloatField
      DisplayLabel = 'Nivo4'
      FieldName = 'NIVO4_ID'
    end
    object tblNivo4NAZIV: TStringField
      DisplayLabel = 'Naziv'
      FieldName = 'NAZIV'
      Size = 50
    end
    object tblNivo4NAZIV_ZA_RAC: TStringField
      DisplayLabel = 'Kratek naziv'
      FieldName = 'NAZIV_ZA_RAC'
    end
    object tblNivo4NIVO1_ID: TFloatField
      DisplayLabel = 'Nivo1'
      FieldName = 'NIVO1_ID'
    end
    object tblNivo4Nazivnivo1: TStringField
      FieldName = 'Naziv nivo1'
      LookupDataSet = dmNivo1.tblNivo1
      LookupKeyFields = 'NIVO1_ID'
      LookupResultField = 'NAZIV'
      KeyFields = 'NIVO1_ID'
      Size = 30
      Lookup = True
    end
    object tblNivo4NIVO2_ID: TFloatField
      DisplayLabel = 'Nivo2'
      FieldName = 'NIVO2_ID'
    end
    object tblNivo4Nazivnivo2: TStringField
      FieldName = 'Naziv nivo2'
      LookupDataSet = dmNivo2.tblNivo2
      LookupKeyFields = 'NIVO2_ID'
      LookupResultField = 'NAZIV'
      KeyFields = 'NIVO2_ID'
      Size = 30
      Lookup = True
    end
    object tblNivo4NIVO3_ID: TFloatField
      DisplayLabel = 'Nivo3'
      FieldName = 'NIVO3_ID'
    end
    object tblNivo4Nazivnivo3: TStringField
      FieldName = 'Naziv nivo3'
      LookupDataSet = dmNivo3.tblNivo3
      LookupKeyFields = 'NIVO3_ID'
      LookupResultField = 'NAZIV'
      KeyFields = 'NIVO3_ID'
      Size = 30
      Lookup = True
    end
    object tblNivo4ENOTA_MERE_ID: TFloatField
      DisplayLabel = 'EM'
      FieldName = 'ENOTA_MERE_ID'
    end
    object tblNivo4NazivEM: TStringField
      FieldName = 'Naziv EM'
      LookupDataSet = dmEM.tblEM
      LookupKeyFields = 'EMERE_ID'
      LookupResultField = 'ENOTA_NAZIV'
      KeyFields = 'ENOTA_MERE_ID'
      Size = 10
      Lookup = True
    end
    object tblNivo4POLNJENJE: TFloatField
      DisplayLabel = 'Polnjenje'
      FieldName = 'POLNJENJE'
    end
    object tblNivo4TARIFA_ID: TFloatField
      DisplayLabel = 'Tarifa'
      FieldName = 'TARIFA_ID'
    end
    object tblNivo4NazivTarife: TStringField
      FieldName = 'Naziv Tarife'
      LookupDataSet = dmTarife.tblTarife
      LookupKeyFields = 'TARIFA_ID'
      LookupResultField = 'NAZIV'
      KeyFields = 'TARIFA_ID'
      Size = 30
      Lookup = True
    end
    object tblNivo4BAR_CODE: TStringField
      DisplayLabel = 'Bar koda'
      FieldName = 'BAR_CODE'
      Size = 13
    end
    object tblNivo4PLU_CODE: TFloatField
      DisplayLabel = 'Plu'
      FieldName = 'PLU_CODE'
    end
    object tblNivo4STAT_SIFRA: TFloatField
      DisplayLabel = 'Sifra URS'
      FieldName = 'STAT_SIFRA'
    end
    object tblNivo4ifraURS: TStringField
      FieldName = '`ifra URS'
      LookupDataSet = dmSifreUrs.tblSifreURS
      LookupKeyFields = 'URS_ID'
      LookupResultField = 'NAZIV'
      KeyFields = 'STAT_SIFRA'
      Size = 40
      Lookup = True
    end
    object tblNivo4KALO: TFloatField
      DisplayLabel = 'Kalo'
      FieldName = 'KALO'
    end
    object tblNivo4PENZION_OBROK: TFloatField
      DisplayLabel = 'Penzionski obrok'
      FieldName = 'PENZION_OBROK'
    end
    object tblNivo4NACIN_PRODAJE: TFloatField
      DisplayLabel = 'Nain prodaje'
      FieldName = 'NACIN_PRODAJE'
    end
    object tblNivo4SIFRA_RECEPTURE: TFloatField
      DisplayLabel = '`ifra recepture'
      FieldName = 'SIFRA_RECEPTURE'
    end
    object tblNivo4DIM_TIP: TStringField
      DisplayLabel = 'Dim. tip'
      FieldName = 'DIM_TIP'
      Size = 13
    end
    object tblNivo4KALORIJE: TFloatField
      DisplayLabel = 'Kalorije'
      FieldName = 'KALORIJE'
    end
    object tblNivo4HOLESTEROL: TFloatField
      DisplayLabel = 'Holesterol'
      FieldName = 'HOLESTEROL'
    end
    object tblNivo4V_UPORABI: TFloatField
      DisplayLabel = 'V uporabi'
      FieldName = 'V_UPORABI'
    end
    object tblNivo4NADOMESTNI_ARTIKEL: TFloatField
      DisplayLabel = 'Nadmoestni Nivo4'
      FieldName = 'NADOMESTNI_ARTIKEL'
    end
    object tblNivo4MINIMALNA_ZALOGA: TFloatField
      DisplayLabel = 'Min. zaloga'
      FieldName = 'MINIMALNA_ZALOGA'
    end
    object tblNivo4KNJIG_SIFRA: TStringField
      DisplayLabel = 'Knj. aifra'
      FieldName = 'KNJIG_SIFRA'
      Size = 15
    end
    object tblNivo4IZPIS_NAROCILA: TFloatField
      DisplayLabel = 'Izpis naroila'
      FieldName = 'IZPIS_NAROCILA'
    end
    object tblNivo4PRETEZNI_DOBAVITELJ: TFloatField
      DisplayLabel = 'Prete~ni dobavitelj'
      FieldName = 'PRETEZNI_DOBAVITELJ'
    end
    object tblNivo4TEZA: TFloatField
      DisplayLabel = 'Te~a'
      FieldName = 'TEZA'
    end
    object tblNivo4STANDARD: TStringField
      DisplayLabel = 'Standard'
      FieldName = 'STANDARD'
    end
    object tblNivo4VP_MARZA: TFloatField
      DisplayLabel = 'VP mar~a'
      FieldName = 'VP_MARZA'
    end
    object tblNivo4MP_MARZA: TFloatField
      DisplayLabel = 'MP mar~a'
      FieldName = 'MP_MARZA'
    end
    object tblNivo4TROSARINA: TFloatField
      DisplayLabel = 'Troaarina'
      FieldName = 'TROSARINA'
    end
    object tblNivo4PRIBITEK: TFloatField
      DisplayLabel = 'Pribitek'
      FieldName = 'PRIBITEK'
    end
    object tblNivo4AKCIZA: TFloatField
      DisplayLabel = 'Akciza'
      FieldName = 'AKCIZA'
    end
  end
  object dsNivo4: TwwDataSource
    DataSet = tblNivo4
    Left = 120
    Top = 40
  end
end
