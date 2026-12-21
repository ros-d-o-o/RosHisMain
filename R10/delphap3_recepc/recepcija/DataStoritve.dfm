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
    inherited tblStoritveMAX_POPUST: TFloatField [11]
    end
    inherited tblStoritvePLANSKA_CENA: TFloatField [12]
    end
    inherited tblStoritveMINIMALNACENA: TFloatField [13]
    end
    inherited tblStoritveTARIFA_ID: TFloatField [14]
    end
    object tblStoritveProcentTarife: TFloatField [15]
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
    object tblStoritveNazivTarife: TStringField [16]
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
    inherited tblStoritveKRITERIJ_ID_1: TFloatField [17]
      DisplayLabel = 'ID kriterija'
    end
    inherited tblStoritveKRITERIJ_ID_2: TFloatField [18]
      DisplayLabel = 'ID kriterija'
    end
    inherited tblStoritveKRITERIJ_ID_3: TFloatField [19]
      DisplayLabel = 'ID kriterija'
    end
    inherited tblStoritveKRITERIJ_ID_4: TFloatField [20]
      DisplayLabel = 'ID kriterija'
    end
    object tblStoritveNazivKriterija: TStringField [21]
      DisplayLabel = 'Naziv kriterija'
      DisplayWidth = 30
      FieldKind = fkCalculated
      FieldName = 'NazivKriterija'
      Size = 30
      Calculated = True
    end
    inherited tblStoritvePOPUST_VRSTA: TStringField [22]
    end
    inherited tblStoritveNI_POPUST: TFloatField [23]
      DisplayLabel = 'Ni popusta'
      Visible = True
    end
    inherited tblStoritveNI_PROVIZIJA: TFloatField [24]
    end
    object tblStoritveNazivVrstePop: TStringField [25]
      DisplayLabel = 'Vrsta popusta'
      FieldKind = fkLookup
      FieldName = 'NazivVrstePop'
      LookupDataSet = sqlVrstePop
      LookupKeyFields = 'VRSTA_STORITVE'
      LookupResultField = 'NAZIV'
      KeyFields = 'POPUST_VRSTA'
      Lookup = True
    end
    inherited tblStoritveOBLIKA_PAKETA: TFloatField [26]
    end
    inherited tblStoritveODBITEK_DAN: TFloatField [27]
    end
    inherited tblStoritveSTR_MESTO_ID: TFloatField [28]
    end
    object tblStoritveNazivStrM: TStringField [29]
      FieldKind = fkCalculated
      FieldName = 'NazivStrM'
      Calculated = True
    end
    inherited tblStoritveCENA_NA_SOBO: TFloatField [30]
      DisplayLabel = 'Cena na sobo'
      Visible = True
    end
    inherited tblStoritveSTS_AKT: TStringField [31]
      DisplayLabel = 'Sestavljena'
      Visible = True
    end
    inherited tblStoritveCENA_SU: TFloatField [32]
    end
    object tblStoritveNazivTrgBlago: TStringField [33]
      FieldKind = fkCalculated
      FieldName = 'NazivTrgBlago'
      Size = 40
      Calculated = True
    end
    inherited tblStoritveNEAKTIVNO: TStringField [34]
    end
    inherited tblStoritveMKT_TIP_STORITVE_ID: TFloatField [35]
      Visible = False
    end
    object tblStoritveNazivMKT_tip_storitve: TStringField [36]
      FieldKind = fkCalculated
      FieldName = 'NazivMKT_tip_storitve'
      Size = 30
      Calculated = True
    end
    inherited tblStoritveM_HOTEL_OK: TFloatField [37]
    end
    inherited tblStoritveM_ACCESS_OK: TFloatField [38]
    end
    inherited tblStoritveM_ACCESS: TFloatField [39]
    end
    inherited tblStoritveM_ACCESS_VELJA_DO: TDateTimeField [40]
      Visible = False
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
