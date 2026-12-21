inherited dmPartnerji: TdmPartnerji
  Left = 280
  Top = 263
  Height = 182
  Width = 345
  inherited tblPartnerji: TwwTable
    AfterPost = tblPartnerjiAfterPost
    OnNewRecord = tblPartnerjiNewRecord
    Left = 32
    Top = 14
  end
  inherited tblPartnerjiLookup: TFDTable
    Left = 172
    Top = 8
  end
  inherited DialogPartner: TwwLookupDialog
    Left = 252
    Top = 21
  end
  inherited sqlPartnerji: TFDQuery
    Left = 240
    Top = 80
  end
  object dsPartnerji: TwwDataSource
    DataSet = tblPartnerji
    Left = 84
    Top = 14
  end
  object sqlMax: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT MAX(PARTNER_ID) AS ZADNJI_ID FROM PARTNER')
    ValidateWithMask = True
    Left = 32
    Top = 80
    object sqlMaxZADNJI_ID: TFloatField
      FieldName = 'ZADNJI_ID'

    end
  end
  object tblTipPartnerji: TwwTable
    ConnectionName = 'DBRECEPC'
    TableName = 'TIPPARTNER'
    SyncSQLByRange = False
    NarrowSearch = False
    ValidateWithMask = False
    Left = 96
    Top = 78
  end
  object tblPoste: TwwTable
    ConnectionName = 'DBRECEPC'
    TableName = 'POSTA'
    SyncSQLByRange = True
    NarrowSearch = False
    ValidateWithMask = False
    Left = 168
    Top = 78
  end
end
