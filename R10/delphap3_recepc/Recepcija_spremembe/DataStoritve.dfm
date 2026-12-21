inherited dmStoritve: TdmStoritve
  OnCreate = dmStoritveCreate
  Left = 472
  Top = 173
  Height = 107
  Width = 388
  inherited tblStoritve: TFDTable
    BeforePost = tblStoritveBeforePost
    BeforeDelete = tblStoritveBeforeDelete
    OnFilterRecord = tblStoritveFilterRecord
    Left = 20
    Top = 16
    inherited tblStoritveSTORITEV_ID: TFloatField
      DisplayLabel = '`ifra'
      Visible = True
    end
    inherited tblStoritveNAZIV: TStringField
      DisplayWidth = 35
    end
    object tblStoritveTujnaziv: TStringField [4]
      DisplayWidth = 40
      FieldName = 'Tuj naziv'
      Size = 40
      Calculated = True
    end
    object tblStoritveTujnazivrezervacija: TStringField [5]
      DisplayWidth = 80
      FieldName = 'Tuj naziv - rezervacija'
      Size = 255
      Calculated = True
    end
    object tblStoritveProcentTarife: TFloatField [16]
      DisplayLabel = '% tarife'
      DisplayWidth = 8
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
      FieldName = 'NazivTarife'
      LookupDataSet = sqlTarifa
      LookupKeyFields = 'TARIFA_ID'
      LookupResultField = 'NAZIV'
      KeyFields = 'TARIFA_ID'
      LookupCache = True
      Size = 40
      Lookup = True
    end
    object tblStoritveNazivKriterija: TStringField [18]
      DisplayLabel = 'Naziv kriterija'
      DisplayWidth = 30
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
      FieldName = 'NazivVrstePop'
      LookupDataSet = sqlVrstePop
      LookupKeyFields = 'VRSTA_STORITVE'
      LookupResultField = 'NAZIV'
      KeyFields = 'POPUST_VRSTA'
      Lookup = True
    end
    object tblStoritveNazivStrM: TStringField [32]
      FieldName = 'NazivStrM'
      Calculated = True
    end
    object tblStoritveNazivTrgBlago: TStringField [37]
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
