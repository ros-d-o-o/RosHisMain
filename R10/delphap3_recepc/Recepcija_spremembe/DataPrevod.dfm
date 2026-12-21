object dmPrevod: TdmPrevod
  OnCreate = dmPrevodCreate
  Left = 537
  Top = 160
  Height = 214
  Width = 332
  object QueryPrevod: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT '
      '  PROFIL_ID,'
      '  NVL(C_OWNER,'#39'0-app'#39') AS C_OWNER,'
      '  C_NAME,'
      '  C_CAPTION,'
      '  C_PREVOD,'
      '  DATUM_SPREMEMBE,'
      '  C_FONT_SIZE,'
      '  C_HINT,'
      '  C_HINT_PREVOD'
      'FROM PREVODPIKAEXE'
      'WHERE PROFIL_ID = :ProfilID'
      '  AND C_NAME != '#39'0-msg'#39
      'ORDER BY C_OWNER, C_NAME')
    Params.Data = {010001000850726F66696C494400030400000000000000}
    Left = 225
    Top = 60
  end
  object tblPrevod: TClientDataSet
    ProviderName = 'ProviderPrevod'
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
  object ProviderPrevod: TProvider
    DataSet = QueryPrevod
    Left = 130
    Top = 60
  end
  object Query1: TFDQuery
    ConnectionName = 'DBRECEPC'
    Left = 220
    Top = 5
  end
  object sqlMsg: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT '
      '  PROFIL_ID,'
      '  C_NAME,'
      '  C_CAPTION,'
      '  C_PREVOD,'
      '  C_HINT,'
      '  C_HINT_PREVOD,'
      '  DATUM_SPREMEMBE'
      'FROM PREVODPIKAEXE'
      'WHERE PROFIL_ID = :ProfilID'
      '  AND C_PREVOD is not null'
      '  AND C_NAME = '#39'0-msg'#39
      'ORDER BY C_CAPTION'
      '')
    Params.Data = {010001000850726F66696C494400030400000000000000}
    Left = 230
    Top = 125
  end
  object ProviderMsg: TProvider
    DataSet = sqlMsg
    Left = 135
    Top = 120
  end
  object tblMsg: TClientDataSet
    ProviderName = 'ProviderMsg'
    Left = 30
    Top = 120
    object tblMsgPROFIL_ID: TFloatField
      FieldName = 'PROFIL_ID'
    end
    object tblMsgC_NAME: TStringField
      FieldName = 'C_NAME'
      Size = 120
    end
    object tblMsgC_CAPTION: TStringField
      FieldName = 'C_CAPTION'
      Size = 240
    end
    object tblMsgC_PREVOD: TStringField
      FieldName = 'C_PREVOD'
      Size = 240
    end
    object tblMsgC_HINT: TStringField
      FieldName = 'C_HINT'
      Size = 240
    end
    object tblMsgC_HINT_PREVOD: TStringField
      FieldName = 'C_HINT_PREVOD'
      Size = 240
    end
    object tblMsgDATUM_SPREMEMBE: TDateTimeField
      FieldName = 'DATUM_SPREMEMBE'
    end
  end
end
