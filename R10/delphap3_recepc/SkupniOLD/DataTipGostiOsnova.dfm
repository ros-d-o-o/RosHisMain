inherited dmTipGostiOsnova: TdmTipGostiOsnova
  Left = 515
  Top = 115
  object tblTipGosti: TwwTable
    ConnectionName = 'SKUPNI'
    TableName = 'TIP_GOST'
    SyncSQLByRange = True
    NarrowSearch = False
    ValidateWithMask = True
    Left = 72
    Top = 40
    object tblTipGostiTIP_GOST_ID: TFloatField
      FieldName = 'TIP_GOST_ID'
    end
    object tblTipGostiNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 30
    end
    object tblTipGostiNAC_OBR_STORITEV: TFloatField
      FieldName = 'NAC_OBR_STORITEV'
    end
    object tblTipGostiVRSTA_CENIK: TFloatField
      FieldName = 'VRSTA_CENIK'
    end
    object tblTipGostiPREOBLACENJE: TFloatField
      FieldName = 'PREOBLACENJE'
    end
  end
end
