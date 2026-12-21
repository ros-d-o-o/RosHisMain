inherited dmCeniki: TdmCeniki
  Left = 475
  Top = 109
  Width = 293
  inherited tblCeniki: TwwTable
    ConnectionName = 'DBRECEPC'
    IndexFieldNames = 'CENIK_AI'
    Left = 24
    Top = 8
  end
  object dsCeniki: TwwDataSource
    DataSet = tblCeniki
    Left = 24
    Top = 56
  end
  object sqlceniki: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT A.NAZIV,'
      '              A.STORITEV_ID,'
      '              B.CENA,'
      '              C.NAZIV VRSTA_STORITVE,'
      '              A.CENIK_AI,'
      '              A.VRSTA_STORITVE VRSTA_ST'
      ' FROM CENIK A,'
      '            CENIK_VR B,'
      '            VRSTA_STORITVE C'
      ' WHERE A.CENIK_AI=B.SES_CENIK_AI AND'
      '            C.VRSTA_STORITVE=A.VRSTA_STORITVE')
    ValidateWithMask = True
    Left = 120
    Top = 8
    object sqlcenikiNAZIV: TStringField
      DisplayLabel = 'Naziv'
      DisplayWidth = 50
      FieldName = 'NAZIV'

      Size = 30
    end
    object sqlcenikiSTORITEV_ID: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = '`tevilka'
      DisplayWidth = 10
      FieldName = 'STORITEV_ID'

    end
    object sqlcenikiCENA: TFloatField
      DisplayLabel = 'Cena'
      DisplayWidth = 12
      FieldName = 'CENA'

      DisplayFormat = '###,###,##0.00'
    end
    object sqlcenikiVRSTA_STORITVE: TStringField
      DisplayLabel = 'Vrsta storitve'
      DisplayWidth = 20
      FieldName = 'VRSTA_STORITVE'

      Size = 30
    end
    object sqlcenikiCENIK_AI: TFloatField
      DisplayWidth = 10
      FieldName = 'CENIK_AI'

    end
    object sqlcenikiVRSTA_ST: TFloatField
      DisplayWidth = 10
      FieldName = 'VRSTA_ST'

    end
  end
  object LDCeniki: TwwLookupDialog
    Selected.Strings = (
      'NAZIV'#9'50'#9'Naziv'#9'No'
      'STORITEV_ID'#9'10'#9'`tevilka'#9'No'
      'CENA'#9'12'#9'Cena'#9'No'
      'VRSTA_STORITVE'#9'20'#9'Vrsta storitve'#9'No'
      'CENIK_AI'#9'10'#9'CENIK_AI'#9'No'
      'VRSTA_ST'#9'10'#9'VRSTA_ST'#9'No')
    GridTitleAlignment = taLeftJustify
    GridColor = clWhite
    Options = [opShowOKCancel]
    GridOptions = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgPerfectRowFit]
    LookupTable = sqlceniki
    Caption = 'STORITVE'
    MaxWidth = 0
    MaxHeight = 209
    CharCase = ecUpperCase
    Left = 120
    Top = 56
  end
  object sqldatceniki: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT MAX(DAT_VELJ_OD) DATUM'
      ' FROM CENIK WHERE (DAT_VELJ_OD<=:DANES)'
      ' and (OBRAT_ID=:OBRAT)')
    Params.Data = {
      010002000544414E4553000B080000002C845D40CB420000054F425241540003
      0400000000000000}
    ValidateWithMask = True
    Left = 72
    Top = 16
    object sqldatcenikiDATUM: TDateTimeField
      FieldName = 'DATUM'

    end
  end
  object sqlosnovnacena: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT SUM(A.CENA) CENA'
      ' FROM CENIK_SESTAV_VR A, CENIK_SEST B'
      ' WHERE A.VALUTA_ID=705 AND'
      '           A.SES_CENIK_AI=B.SES_CENIK_AI AND'
      #9'   B.CENIK_AI=2307 AND'
      #9'   B.VRSTA_STORITVE<5')
    ValidateWithMask = True
    Left = 168
    Top = 16
    object sqlosnovnacenaCENA: TFloatField
      FieldName = 'CENA'

      DisplayFormat = '###,###,##0.00'
    end
  end
  object sqldodstor: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'SELECT VRSTA_STORITVE,STORITEV_ID,KOLICINA,IZPIS_DANE,SES_CENIK_' +
        'AI'
      ' FROM CENIK_SEST'
      ' WHERE CENIK_AI=2378 AND'
      '       VRSTA_STORITVE>4')
    ValidateWithMask = True
    Left = 216
    Top = 8
    object sqldodstorVRSTA_STORITVE: TFloatField
      FieldName = 'VRSTA_STORITVE'

    end
    object sqldodstorSTORITEV_ID: TFloatField
      FieldName = 'STORITEV_ID'

    end
    object sqldodstorKOLICINA: TFloatField
      FieldName = 'KOLICINA'

    end
    object sqldodstorIZPIS_DANE: TFloatField
      FieldName = 'IZPIS_DANE'

    end
    object sqldodstorSES_CENIK_AI: TFloatField
      FieldName = 'SES_CENIK_AI'

    end
  end
end
