object dmStor_kriterij: TdmStor_kriterij
  OldCreateOrder = True
  OnCreate = dmStor_kriterijCreate
  Height = 168
  Width = 307
  object sqlSkupKriterij: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select SKUPINA_ID,NAZIV '
      'from storitev_kriterij'
      'where KRITERIJ_ID=0')
    Left = 48
    Top = 24
    object sqlSkupKriterijSKUPINA_ID: TFloatField
      FieldName = 'SKUPINA_ID'

    end
    object sqlSkupKriterijNAZIV: TStringField
      FieldName = 'NAZIV'

      Size = 30
    end
  end
  object dsSkupKriterij: TDataSource
    DataSet = sqlSkupKriterij
    Left = 48
    Top = 72
  end
  object sqlKriteriji: TFDQuery
    BeforePost = sqlKriterijiBeforePost
    AfterPost = sqlKriterijiAfterPost
    OnCalcFields = sqlKriterijiCalcFields
    OnNewRecord = sqlKriterijiNewRecord
    ConnectionName = 'DBRECEPC'
    UpdateOptions.RequestLive = True
    SQL.Strings = (
      'select * from STORITEV_KRITERIJ'
      'where KRITERIJ_ID<>0 and'
      '      SKUPINA_ID=:Skup and'
      '      (OBRAT_ID=0 OR 0=:Obrat OR OBRAT_ID=:Obrat)'
      'order by KRITERIJ_ID, OBRAT_ID')
    Left = 136
    Top = 24
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Skup'
        ParamType = ptUnknown
        Value = 1
      end
      item
        DataType = ftInteger
        Name = 'Obrat'
        ParamType = ptUnknown
        Value = 0
      end
      item
        DataType = ftInteger
        Name = 'Obrat'
        ParamType = ptUnknown
        Value = 0
      end>
    object sqlKriterijiSKUPINA_ID: TFloatField
      FieldName = 'SKUPINA_ID'

    end
    object sqlKriterijiKRITERIJ_ID: TFloatField
      Alignment = taLeftJustify
      DisplayWidth = 7
      FieldName = 'KRITERIJ_ID'

      OnChange = sqlKriterijiKRITERIJ_IDChange
    end
    object sqlKriterijiNAZIV: TStringField
      FieldName = 'NAZIV'

      Size = 30
    end
    object sqlKriterijiSTR_MESTO_ID: TFloatField
      Alignment = taLeftJustify
      DisplayWidth = 9
      FieldName = 'STR_MESTO_ID'

    end
    object sqlKriterijiKONTO_ID: TStringField
      DisplayWidth = 16
      FieldName = 'KONTO_ID'

    end
    object sqlKriterijiPROMET_DA_NE: TStringField
      FieldName = 'PROMET_DA_NE'

      EditMask = '>L'
      Size = 2
    end
    object sqlKriterijiOBRAT_ID: TFloatField
      Alignment = taLeftJustify
      DisplayWidth = 9
      FieldName = 'OBRAT_ID'

    end
    object sqlKriterijiNazivObrata: TStringField
      DisplayWidth = 30
      FieldKind = fkCalculated
      FieldName = 'NazivObrata'
      Size = 30
      Calculated = True
    end
    object sqlKriterijiFAKTOR: TFloatField
      FieldName = 'FAKTOR'

    end
    object sqlKriterijiFAKTOR_V: TFloatField
      FieldName = 'FAKTOR_V'

    end
    object sqlKriterijiMATERIAL_ID: TStringField
      FieldName = 'MATERIAL_ID'

      Size = 10
    end
  end
  object dsKriteriji: TDataSource
    DataSet = sqlKriteriji
    Left = 136
    Top = 72
  end
  object sqlListaKrit: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select distinct KRITERIJ_ID,NAZIV from STORITEV_KRITERIJ'
      'where KRITERIJ_ID<>0 and'
      '      SKUPINA_ID=:Skup')
    Left = 222
    Top = 26
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Skup'
        ParamType = ptUnknown
        Value = 1
      end>
    object sqlListaKritKRITERIJ_ID: TFloatField
      FieldName = 'KRITERIJ_ID'

    end
    object sqlListaKritNAZIV: TStringField
      FieldName = 'NAZIV'

      Size = 30
    end
  end
  object dsListaKrit: TDataSource
    DataSet = sqlListaKrit
    Left = 222
    Top = 76
  end
end
