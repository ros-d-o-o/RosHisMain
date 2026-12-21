object dmPopustiLookUp: TdmPopustiLookUp
  OnCreate = dmPopustiLookUpCreate
  Left = 222
  Top = 208
  Height = 250
  Width = 336
  object tblPopusti: TwwClientDataSet
    ProviderName = 'ProviderPopusti'
    ValidateWithMask = True
    Left = 32
    Top = 40
  end
  object ProviderPopusti: TProvider
    DataSet = sqlPopusti
    Left = 120
    Top = 24
  end
  object sqlPopusti: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT  * FROM POPUST')
    Left = 192
    Top = 64
  end
end
