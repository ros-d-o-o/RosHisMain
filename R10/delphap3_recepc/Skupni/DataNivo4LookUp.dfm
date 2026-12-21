object dmNivo4LookUp: TdmNivo4LookUp
  OnCreate = dmNivo4LookUpCreate
  Left = 347
  Top = 178
  Height = 145
  Width = 352
  object ProviderNivo4: TProvider
    DataSet = sqlNivo4
    Left = 104
    Top = 24
  end
  object sqlNivo4: TFDQuery
    ConnectionName = 'GASTRO'
    SQL.Strings = (
      
        'SELECT NAZIV, NIVO4_ID, PLU_CODE, ENOTA_MERE_ID, SIFRA_RECEPTURE' +
        ', NAZIV_ZA_RAC, PRIBITEK, TARIFA_ID, NIVO1_ID, NIVO2_ID, NIVO3_I' +
        'D'
      'FROM NIVO4 '
      'ORDER BY NAZIV')
    Left = 176
    Top = 24
  end
  object IsciNivo4: TwwLookupDialog
    GridTitleAlignment = taLeftJustify
    GridColor = clWhite
    GridOptions = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgPerfectRowFit]
    LookupTable = tblNivo4
    Caption = 'Iskanje'
    MaxWidth = 0
    MaxHeight = 209
    CharCase = ecUpperCase
    UserButton1Caption = 'PLU'
    UserButton2Caption = '`ifra'
    OnUserButton1Click = IsciNivo4UserButton1Click
    OnUserButton2Click = IsciNivo4UserButton2Click
    OnInitDialog = IsciNivo4InitDialog
    Left = 248
    Top = 32
  end
  object tblNivo4: TwwClientDataSet
    Active = True
    ProviderName = 'ProviderNivo4'
    ValidateWithMask = True
    Left = 40
    Top = 24
    object tblNivo4NAZIV: TStringField
      DisplayLabel = 'Naziv'
      FieldName = 'NAZIV'
      Size = 50
    end
    object tblNivo4NIVO4_ID: TFloatField
      DisplayLabel = 'Nivo 4'
      FieldName = 'NIVO4_ID'
    end
    object tblNivo4PLU_CODE: TFloatField
      DisplayLabel = 'Plu'
      FieldName = 'PLU_CODE'
    end
    object tblNivo4ENOTA_MERE_ID: TFloatField
      DisplayLabel = 'EM'
      DisplayWidth = 4
      FieldName = 'ENOTA_MERE_ID'
    end
    object tblNivo4SIFRA_RECEPTURE: TFloatField
      DisplayLabel = 'Receptura'
      FieldName = 'SIFRA_RECEPTURE'
    end
    object tblNivo4NAZIV_ZA_RAC: TStringField
      DisplayLabel = 'Kratek naziv'
      FieldName = 'NAZIV_ZA_RAC'
    end
    object tblNivo4PRIBITEK: TFloatField
      DisplayLabel = 'Pribitek'
      FieldName = 'PRIBITEK'
    end
    object tblNivo4TARIFA_ID: TFloatField
      DisplayLabel = 'Tarifa'
      FieldName = 'TARIFA_ID'
    end
    object tblNivo4NIVO1_ID: TFloatField
      DisplayLabel = 'Nivo1'
      FieldName = 'NIVO1_ID'
    end
    object tblNivo4NIVO2_ID: TFloatField
      FieldName = 'NIVO2_ID'
    end
    object tblNivo4NIVO3_ID: TFloatField
      FieldName = 'NIVO3_ID'
    end
  end
end
