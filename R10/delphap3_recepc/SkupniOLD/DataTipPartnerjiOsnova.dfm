inherited dmTipPartnerjiOsnova: TdmTipPartnerjiOsnova
  Left = 298
  Top = 171
  object tblTipPartnerji: TwwTable
    ConnectionName = 'DBRECEPC'
    TableName = 'TIPPARTNER'
    SyncSQLByRange = True
    NarrowSearch = False
    ValidateWithMask = True
    Left = 72
    Top = 40
    object tblTipPartnerjiNAZIV: TStringField
      DisplayLabel = 'Naziv'
      DisplayWidth = 30
      FieldName = 'NAZIV'
      Size = 30
    end
    object tblTipPartnerjiTIP_PARTNER: TFloatField
      DisplayLabel = '`ifra'
      DisplayWidth = 10
      FieldName = 'TIP_PARTNER'
    end
    object tblTipPartnerjiOPOMBA: TStringField
      DisplayLabel = 'Opomba'
      DisplayWidth = 30
      FieldName = 'OPOMBA'
      Size = 30
    end
  end
end
