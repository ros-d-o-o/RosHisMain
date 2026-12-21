inherited dmPosteOsnova: TdmPosteOsnova
  Left = 389
  Top = 333
  object tblPoste: TwwTable
    ConnectionName = 'DBRECEPC'
    IndexFieldNames = 'POSTA_ID'
    TableName = 'POSTA'
    SyncSQLByRange = True
    NarrowSearch = False
    ValidateWithMask = True
    Left = 72
    Top = 40
    object tblPostePOSTA_ID: TStringField
      FieldName = 'POSTA_ID'
      Size = 9
    end
    object tblPosteNAZIVPOSTA: TStringField
      FieldName = 'NAZIVPOSTA'
      Size = 40
    end
    object tblPosteDRZAVA_ID: TFloatField
      FieldName = 'DRZAVA_ID'
    end
  end
  object sqlPoste: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT NAZIVPOSTA, POSTA_ID '
      'FROM POSTA')
    ValidateWithMask = True
    Left = 144
    Top = 40
  end
end
