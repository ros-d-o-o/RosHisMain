object dmPrevod: TdmPrevod
  OldCreateOrder = True
  OnCreate = dmPrevodCreate
  Height = 214
  Width = 332
  object QueryPrevod: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT * FROM PREVODPIKAEXE'
      'WHERE PROFIL_ID = :ProfilID'
      'ORDER BY C_NAME, C_OWNER')
    Left = 225
    Top = 60
    ParamData = <
      item
        Name = 'ProfilID'
        DataType = ftInteger
      end>
  end
  object tblPrevod: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'ProviderPrevod'
    AfterPost = tblPrevodAfterPost
    Left = 30
    Top = 60
    object tblPrevodPROFIL_ID: TFloatField
      FieldName = 'PROFIL_ID'
    end
    object tblPrevodC_OWNER: TStringField
      FieldName = 'C_OWNER'
      Size = 120
    end
    object tblPrevodC_NAME: TStringField
      FieldName = 'C_NAME'
      Size = 120
    end
    object tblPrevodC_CAPTION: TStringField
      FieldName = 'C_CAPTION'
      Size = 240
    end
    object tblPrevodC_PREVOD: TStringField
      FieldName = 'C_PREVOD'
      Size = 240
    end
    object tblPrevodDATUM_SPREMEMBE: TDateTimeField
      FieldName = 'DATUM_SPREMEMBE'
    end
    object tblPrevodC_FONT_SIZE: TFloatField
      FieldName = 'C_FONT_SIZE'
    end
    object tblPrevodC_HINT: TStringField
      FieldName = 'C_HINT'
      Size = 240
    end
    object tblPrevodC_HINT_PREVOD: TStringField
      FieldName = 'C_HINT_PREVOD'
      Size = 240
    end
  end
  object Query1: TFDQuery
    ConnectionName = 'DBRECEPC'
    Left = 220
    Top = 5
  end
end
