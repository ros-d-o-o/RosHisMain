inherited dmTarifeOsnova: TdmTarifeOsnova
  Left = 425
  Top = 179
  object tblTarife: TwwTable
    AutoCalcFields = False
    CachedUpdates = True
    ConnectionName = 'GASTRO'
    IndexFieldNames = 'TARIFA_ID'
    TableName = 'TARIFA'
    SyncSQLByRange = True
    NarrowSearch = False
    ValidateWithMask = True
    Left = 80
    Top = 40
    object tblTarifeNAZIV: TStringField
      DisplayWidth = 50
      FieldName = 'NAZIV'
      Size = 50
    end
    object tblTarifeOZNAKA: TStringField
      DisplayWidth = 8
      FieldName = 'OZNAKA'
      Size = 8
    end
    object tblTarifeTARIFA_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'TARIFA_ID'
    end
    object tblTarifeTIP: TStringField
      DisplayWidth = 1
      FieldName = 'TIP'
      Size = 1
    end
    object tblTarifeLASTNOSTI: TStringField
      DisplayWidth = 30
      FieldName = 'LASTNOSTI'
      Size = 30
    end
    object tblTarifeDAVEK_PROC: TFloatField
      DisplayWidth = 10
      FieldName = 'DAVEK_PROC'
    end
    object tblTarifeMETODA_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'METODA_ID'
    end
  end
end
