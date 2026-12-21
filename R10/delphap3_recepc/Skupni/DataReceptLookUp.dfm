object dmReceptLookUp: TdmReceptLookUp
  OnCreate = dmReceptLookUpCreate
  Left = 251
  Top = 166
  Height = 178
  Width = 351
  object sqlRecepture: TFDQuery
    ConnectionName = 'GASTRO'
    SQL.Strings = (
      'SELECT * FROM ARECEPT '
      'ORDER BY RECEPTURA_ID')
    Left = 248
    Top = 24
  end
  object ProviderRecepture: TProvider
    DataSet = sqlRecepture
    OnGetData = ProviderReceptureGetData
    Left = 136
    Top = 24
  end
  object tblRecepture: TwwClientDataSet
    Active = True
    IndexFieldNames = 'RECEPTURA_ID'
    ProviderName = 'ProviderRecepture'
    ValidateWithMask = True
    Left = 56
    Top = 24
  end
end
