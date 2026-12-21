inherited dmObcineOsnova: TdmObcineOsnova
  Left = 536
  Top = 130
  object tblObcine: TwwTable
    ConnectionName = 'DBZDR'
    TableName = 'OBCINE'
    SyncSQLByRange = True
    NarrowSearch = False
    ValidateWithMask = True
    Left = 80
    Top = 48
    object tblObcineOBCINA: TStringField
      DisplayLabel = 'Obina'
      FieldName = 'OBCINA'
      Size = 6
    end
    object tblObcineNAZIV: TStringField
      DisplayLabel = 'Naziv'
      FieldName = 'NAZIV'
      Size = 40
    end
  end
end
