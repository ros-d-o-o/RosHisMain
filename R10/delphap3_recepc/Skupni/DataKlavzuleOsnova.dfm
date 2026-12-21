inherited dmKlavzuleOsnova: TdmKlavzuleOsnova
  Left = 280
  Top = 331
  object tblKlavzule: TwwTable
    Active = True
    ConnectionName = 'SKUPNI'
    TableName = 'KLAVZULA'
    SyncSQLByRange = True
    NarrowSearch = False
    ValidateWithMask = True
    Left = 64
    Top = 32
    object tblKlavzuleNAZIVISKANJE: TStringField
      DisplayWidth = 20
      FieldName = 'NAZIVISKANJE'
    end
    object tblKlavzuleKLAVZULA_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'KLAVZULA_ID'
    end
    object tblKlavzuleNAZIV: TStringField
      DisplayWidth = 240
      FieldName = 'NAZIV'
      Size = 240
    end
  end
end
