inherited dmPoste: TdmPoste
  Left = 311
  Top = 237
  Width = 393
  object ProviderPoste: TProvider
    DataSet = sqlPoste
    Left = 200
    Top = 32
  end
  object sqlPoste: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT * FROM POSTA')
    Left = 288
    Top = 32
  end
  object dsPoste: TwwDataSource
    DataSet = tblPoste
    Left = 120
    Top = 32
  end
  object tblPoste: TwwClientDataSet
    ProviderName = 'ProviderPoste'
    ValidateWithMask = True
    Left = 40
    Top = 32
  end
end
