inherited dmCeneSestave: TdmCeneSestave
  Left = 248
  Top = 104
  Height = 151
  Width = 216
  inherited tblCene: TFDTable
    OnNewRecord = tblCeneNewRecord
    TableName = 'CENIK_SESTAV_VR'
    Left = 54
    inherited tblCeneSES_CENIK_AI: TFloatField
      Visible = False
    end
    inherited tblCeneVALUTA_ID: TFloatField
      Visible = False
    end
    object tblCeneVrsta: TStringField [2]
      FieldName = 'Vrsta'
      Visible = False
      Size = 10
      Calculated = True
    end
    object tblCeneStoritev: TStringField [3]
      FieldName = 'Storitev'
      Visible = False
      Size = 30
      Calculated = True
    end
    object tblCeneKolicina: TFloatField [4]
      DisplayWidth = 5
      FieldName = 'Kolicina'
      Visible = False
      DisplayFormat = '#0.00'
      Calculated = True
    end
    object tblCeneIzpis: TStringField [5]
      FieldName = 'Izpis'
      Visible = False
      Size = 2
      Calculated = True
    end
    object tblCeneValuta: TStringField [6]
      FieldName = 'Valuta'
      Size = 3
      Calculated = True
    end
    inherited tblCeneCENA: TFloatField
      DisplayLabel = 'Cena'
      DisplayFormat = '#,###,##0.00'
      EditFormat = '#######.##'
    end
    object tblCeneCENIK_AI: TFloatField
      FieldName = 'CENIK_AI'
    end
  end
  object dsCene: TDataSource
    DataSet = tblCene
    Left = 112
    Top = 32
  end
end
