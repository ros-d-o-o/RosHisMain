inherited dmStoritveVrsticeOsnova: TdmStoritveVrsticeOsnova
  Width = 216
  object tblStoritveVrstice: TwwTable
    Active = True
    ConnectionName = 'BAZASKUPNI'
    TableName = 'STORITEV_VR'
    SyncSQLByRange = True
    NarrowSearch = False
    ValidateWithMask = True
    Left = 80
    Top = 32
    object tblStoritveVrsticeSTORITEV_AI: TFloatField
      FieldName = 'STORITEV_AI'
    end
    object tblStoritveVrsticeVALUTA_ID: TFloatField
      FieldName = 'VALUTA_ID'
    end
    object tblStoritveVrsticeCENA: TFloatField
      FieldName = 'CENA'
    end
  end
end
