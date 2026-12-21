inherited dmTipProstoriOsnova: TdmTipProstoriOsnova
  Left = 500
  Top = 110
  object tblTipprostori: TwwTable
    ConnectionName = 'SKUPNI'
    TableName = 'TIP_PROSTOR'
    SyncSQLByRange = True
    NarrowSearch = False
    ValidateWithMask = True
    Left = 80
    Top = 40
    object tblTipprostoriVRSTA_PROSTORA: TFloatField
      FieldName = 'VRSTA_PROSTORA'
      Required = True
    end
    object tblTipprostoriTIP_PROSTOR_ID: TFloatField
      FieldName = 'TIP_PROSTOR_ID'
      Required = True
    end
    object tblTipprostoriNAZIV: TStringField
      FieldName = 'NAZIV'
      Required = True
      Size = 30
    end
    object tblTipprostoriST_LEZISC: TFloatField
      FieldName = 'ST_LEZISC'
    end
    object tblTipprostoriST_POM_LEZISC: TFloatField
      FieldName = 'ST_POM_LEZISC'
    end
    object tblTipprostoriKATEGORIJA_ID: TFloatField
      FieldName = 'KATEGORIJA_ID'
    end
  end
end
