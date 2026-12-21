object dmNivo123LookUp: TdmNivo123LookUp
  OnCreate = dmNivo123LookUpCreate
  Left = 311
  Top = 230
  Height = 226
  Width = 280
  object sqlNivo3: TFDQuery
    ConnectionName = 'GASTRO'
    SQL.Strings = (
      'SELECT * FROM NIVO3 ORDER BY NAZIV')
    Left = 184
    Top = 16
  end
  object ProviderNivo3: TProvider
    DataSet = sqlNivo3
    OnGetData = ProviderNivo3GetData
    Left = 104
    Top = 16
  end
  object ProviderNivo2: TProvider
    DataSet = sqlNivo2
    Left = 104
    Top = 80
  end
  object ProviderNivo1: TProvider
    DataSet = sqlNivo1
    Left = 104
    Top = 136
  end
  object sqlNivo2: TFDQuery
    ConnectionName = 'GASTRO'
    SQL.Strings = (
      'SELECT * FROM NIVO2 ORDER BY NAZIV')
    Left = 184
    Top = 72
  end
  object sqlNivo1: TFDQuery
    ConnectionName = 'GASTRO'
    SQL.Strings = (
      'SELECT * FROM NIVO1 ORDER BY NAZIV')
    Left = 184
    Top = 136
  end
  object tblNivo2: TwwClientDataSet
    ProviderName = 'ProviderNivo2'
    ValidateWithMask = True
    Left = 24
    Top = 80
  end
  object tblNivo3: TwwClientDataSet
    ProviderName = 'ProviderNivo3'
    ValidateWithMask = True
    Left = 24
    Top = 16
  end
  object tblNivo1: TwwClientDataSet
    ProviderName = 'ProviderNivo1'
    ValidateWithMask = True
    Left = 24
    Top = 136
  end
end
