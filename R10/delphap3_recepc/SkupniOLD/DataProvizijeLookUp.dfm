object dmProvizijeLookUp: TdmProvizijeLookUp
  OnCreate = dmProvizijeLookUpCreate
  Left = 272
  Top = 167
  Height = 223
  Width = 356
  object tblProvizije: TwwClientDataSet
    ProviderName = 'ProviderProvizije'
    ValidateWithMask = True
    Left = 32
    Top = 40
  end
  object ProviderProvizije: TProvider
    DataSet = sqlProvizije
    Left = 120
    Top = 16
  end
  object sqlProvizije: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT  * FROM PROVIZIJA')
    Left = 192
    Top = 64
  end
end
