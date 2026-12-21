object dmKartPrij: TdmKartPrij
  OldCreateOrder = True
  Height = 198
  Width = 234
  object sqlKartPrij: TFDQuery
    OnCalcFields = sqlKartPrijCalcFields
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'select * from KARTPRIJ'
      'where PROSTOR_ID=:Soba and'
      '      TIP_KART=:TipK'
      '')
    Left = 40
    Top = 16
    ParamData = <
      item
        Name = 'Soba'
        DataType = ftInteger
        Value = 100
      end
      item
        Name = 'TipK'
        DataType = ftString
        Value = 'R'
      end>
    object sqlKartPrijKART_AI: TFloatField
      FieldName = 'KART_AI'
    end
    object sqlKartPrijTIP_KART: TStringField
      FieldName = 'TIP_KART'
      Size = 1
    end
    object sqlKartPrijOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
    end
    object sqlKartPrijPRIJAVA_ID: TFloatField
      FieldName = 'PRIJAVA_ID'
    end
    object sqlKartPrijPLACNIK_ID: TFloatField
      FieldName = 'PLACNIK_ID'
    end
    object sqlKartPrijIMEGOSTA: TStringField
      FieldName = 'IMEGOSTA'
      Size = 50
    end
    object sqlKartPrijPROSTOR_ID: TFloatField
      FieldName = 'PROSTOR_ID'
    end
    object sqlKartPrijST_KARTICE: TStringField
      FieldName = 'ST_KARTICE'
    end
    object sqlKartPrijDAT_PRI: TDateTimeField
      FieldName = 'DAT_PRI'
    end
    object sqlKartPrijDAT_ODH: TDateTimeField
      FieldName = 'DAT_ODH'
    end
    object sqlKartPrijNAZIVSTORITVE: TStringField
      FieldName = 'NAZIVSTORITVE'
      Size = 30
    end
    object sqlKartPrijCENIK_AI: TFloatField
      FieldName = 'CENIK_AI'
    end
    object sqlKartPrijNazivObrata: TStringField
      FieldKind = fkCalculated
      FieldName = 'NazivObrata'
      Calculated = True
    end
  end
  object dsKartPrij: TDataSource
    DataSet = sqlKartPrij
    Left = 136
    Top = 16
  end
  object ListaGostovKartPrij: TwwLookupDialog
    Selected.Strings = (
      'IMEGOSTA'#9'40'#9'Ime gosta'
      'PROSTOR_ID'#9'10'#9'Soba'
      'DAT_PRI'#9'10'#9'Prihod'
      'DAT_ODH'#9'10'#9'Odhod'
      'NAZIVSTORITVE'#9'20'#9'Naziv storitve'
      'NazivObrata'#9'20'#9'NazivObrata')
    GridTitleAlignment = taLeftJustify
    GridColor = clWhite
    GridOptions = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgPerfectRowFit]
    LookupTable = sqlKartPrij_gosti
    Caption = 'Lookup'
    MaxWidth = 0
    MaxHeight = 209
    CharCase = ecUpperCase
    Left = 136
    Top = 88
  end
  object sqlKartPrij_gosti: TFDQuery
    OnCalcFields = sqlKartPrij_gostiCalcFields
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'select * from KARTPRIJ'
      'where TIP_KART=:TipK'
      'order by IMEGOSTA')
    Left = 40
    Top = 88
    ParamData = <
      item
        Name = 'TipK'
        DataType = ftString
        Value = 'R'
      end>
    object sqlKartPrij_gostiIMEGOSTA: TStringField
      DisplayLabel = 'Ime gosta'
      DisplayWidth = 40
      FieldName = 'IMEGOSTA'
      Size = 50
    end
    object sqlKartPrij_gostiPROSTOR_ID: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Soba'
      DisplayWidth = 10
      FieldName = 'PROSTOR_ID'
    end
    object sqlKartPrij_gostiDAT_PRI: TDateTimeField
      DisplayLabel = 'Prihod'
      DisplayWidth = 10
      FieldName = 'DAT_PRI'
    end
    object sqlKartPrij_gostiDAT_ODH: TDateTimeField
      DisplayLabel = 'Odhod'
      DisplayWidth = 10
      FieldName = 'DAT_ODH'
    end
    object sqlKartPrij_gostiNAZIVSTORITVE: TStringField
      DisplayLabel = 'Naziv storitve'
      DisplayWidth = 20
      FieldName = 'NAZIVSTORITVE'
      Size = 30
    end
    object sqlKartPrij_gostiNazivObrata: TStringField
      DisplayWidth = 20
      FieldKind = fkCalculated
      FieldName = 'NazivObrata'
      Calculated = True
    end
    object sqlKartPrij_gostiPRIJAVA_ID: TFloatField
      DisplayLabel = 'Prijava'
      DisplayWidth = 10
      FieldName = 'PRIJAVA_ID'
      Visible = False
    end
    object sqlKartPrij_gostiKART_AI: TFloatField
      FieldName = 'KART_AI'
      Visible = False
    end
    object sqlKartPrij_gostiTIP_KART: TStringField
      FieldName = 'TIP_KART'
      Visible = False
      Size = 1
    end
    object sqlKartPrij_gostiOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
      Visible = False
    end
    object sqlKartPrij_gostiPLACNIK_ID: TFloatField
      FieldName = 'PLACNIK_ID'
      Visible = False
    end
    object sqlKartPrij_gostiST_KARTICE: TStringField
      FieldName = 'ST_KARTICE'
      Visible = False
    end
    object sqlKartPrij_gostiCENIK_AI: TFloatField
      FieldName = 'CENIK_AI'
      Visible = False
    end
  end
end
