inherited dmStoritve: TdmStoritve
  OnCreate = dmStoritveCreate
  Height = 107
  Width = 388
  inherited tblStoritve: TFDTable
    BeforePost = tblStoritveBeforePost
    BeforeDelete = tblStoritveBeforeDelete
    OnFilterRecord = tblStoritveFilterRecord
    Left = 20
    Top = 16
    inherited tblStoritveSTORITEV_ID: TFloatField
      DisplayLabel = #352'ifra'
      Visible = True
    end
    inherited tblStoritveNAZIV: TStringField
      DisplayWidth = 35
    end
    object tblStoritveTujnaziv: TStringField [4]
      DisplayWidth = 40
      FieldKind = fkCalculated
      FieldName = 'Tuj naziv'
      Size = 40
      Calculated = True
    end
    object tblStoritveTujnazivrezervacija: TStringField [5]
      DisplayWidth = 80
      FieldKind = fkCalculated
      FieldName = 'Tuj naziv - rezervacija'
      Size = 255
      Calculated = True
    end
    object tblStoritveProcentTarife: TFloatField [16]
      DisplayLabel = '% tarife'
      DisplayWidth = 8
      FieldKind = fkLookup
      FieldName = 'ProcentTarife'
      LookupDataSet = sqlTarifa
      LookupKeyFields = 'TARIFA_ID'
      LookupResultField = 'DAVEK_PROC'
      KeyFields = 'TARIFA_ID'
      LookupCache = True
      DisplayFormat = '#,###,##0.00'
      Lookup = True
    end
    object tblStoritveNazivTarife: TStringField [17]
      FieldKind = fkLookup
      FieldName = 'NazivTarife'
      LookupDataSet = sqlTarifa
      LookupKeyFields = 'TARIFA_ID'
      LookupResultField = 'NAZIV'
      KeyFields = 'TARIFA_ID'
      LookupCache = True
      Size = 40
      Lookup = True
    end
    inherited tblStoritveKRITERIJ_ID_1: TFloatField
      DisplayLabel = 'ID kriterija'
    end
    inherited tblStoritveKRITERIJ_ID_2: TFloatField
      DisplayLabel = 'ID kriterija'
    end
    inherited tblStoritveKRITERIJ_ID_3: TFloatField
      DisplayLabel = 'ID kriterija'
    end
    inherited tblStoritveKRITERIJ_ID_4: TFloatField
      DisplayLabel = 'ID kriterija'
    end
    object tblStoritveNazivKriterija: TStringField [22]
      DisplayLabel = 'Naziv kriterija'
      DisplayWidth = 30
      FieldKind = fkCalculated
      FieldName = 'NazivKriterija'
      Size = 30
      Calculated = True
    end
    inherited tblStoritveNI_POPUST: TFloatField
      DisplayLabel = 'Ni popusta'
      Visible = True
    end
    object tblStoritveNazivVrstePop: TStringField [30]
      DisplayLabel = 'Vrsta popusta'
      FieldKind = fkLookup
      FieldName = 'NazivVrstePop'
      LookupDataSet = sqlVrstePop
      LookupKeyFields = 'VRSTA_STORITVE'
      LookupResultField = 'NAZIV'
      KeyFields = 'POPUST_VRSTA'
      Lookup = True
    end
    object tblStoritveNazivStrM: TStringField [32]
      FieldKind = fkCalculated
      FieldName = 'NazivStrM'
      Calculated = True
    end
    object tblStoritveNazivTrgBlago: TStringField [37]
      FieldKind = fkCalculated
      FieldName = 'NazivTrgBlago'
      Size = 40
      Calculated = True
    end
  end
  object dsStoritve: TDataSource
    DataSet = tblStoritve
    Left = 100
    Top = 16
  end
  object sqlTarifa: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select * from TARIFA')
    Left = 196
    Top = 16
  end
  object sqlVrstePop: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select * from VRSTA_STORITVE'
      'where VRSTA_STORITVE not in (1,2,4,10,99)'
      'order by VRSTA_STORITVE')
    Left = 272
    Top = 18
  end
end
