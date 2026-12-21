inherited dmSestava: TdmSestava
  inherited tblSestava: TFDTable
    AfterPost = tblSestavaAfterPost
    Left = 40
    Top = 24
    inherited tblSestavaCENIK_AI: TFloatField
      Visible = False
    end
    inherited tblSestavaVRSTA_STORITVE: TFloatField
      Visible = False
    end
    inherited tblSestavaNazivVrste: TStringField
      DisplayLabel = 'Vrsta'
    end
    inherited tblSestavaSTORITEV_ID: TFloatField
      DisplayLabel = '`ifra'
    end
    object tblSestavaNazivstoritve: TStringField [4]
      DisplayLabel = 'Storitev'
      FieldName = 'Naziv storitve'
      Size = 30
      Calculated = True
    end
    object tblSestavaProcentTarife: TFloatField [5]
      DisplayLabel = '% tarife'
      DisplayWidth = 8
      FieldName = 'ProcentTarife'
      DisplayFormat = '#,###,##0.00'
      Calculated = True
    end
    inherited tblSestavaKOLICINA: TFloatField
      DisplayLabel = 'Kol'
      DisplayWidth = 5
      DisplayFormat = '#0.00'
      EditFormat = '##.##'
    end
    object tblSestavaOblikaStor: TStringField [7]
      DisplayLabel = 'Oblika soritve'
      DisplayWidth = 10
      FieldName = 'OblikaStor'
      Calculated = True
    end
    inherited tblSestavaIZPIS_DANE: TFloatField
      Visible = False
    end
    object tblSestavaNazivizpis: TStringField [9]
      DisplayLabel = 'Izpis'
      FieldName = 'Naziv izpis'
      Size = 2
      Calculated = True
    end
    inherited tblSestavaDOVOLJEN_POPUST: TFloatField [10]
      Visible = False
    end
    object tblSestavaNazivpopust: TStringField [11]
      DisplayLabel = 'Popust'
      FieldName = 'Naziv popust'
      Size = 2
      Calculated = True
    end
    inherited tblSestavaSES_CENIK_AI: TFloatField [12]
      Visible = False
    end
    object tblCenikValuta0: TStringField [13]
      DisplayLabel = 'Val'
      DisplayWidth = 4
      FieldName = 'Valuta0'
      ReadOnly = True
      Size = 3
      Calculated = True
    end
    object tblCenikCena0: TFloatField [14]
      DisplayLabel = 'Cena'
      FieldName = 'Cena0'
      ReadOnly = True
      DisplayFormat = '#,###,##0.00'
      EditFormat = '#######.##'
      Calculated = True
    end
    object tblCenikValuta1: TStringField [15]
      DisplayLabel = 'Val'
      DisplayWidth = 4
      FieldName = 'Valuta1'
      ReadOnly = True
      Size = 3
      Calculated = True
    end
    object tblCenikCena1: TFloatField [16]
      DisplayLabel = 'Cena'
      FieldName = 'Cena1'
      ReadOnly = True
      DisplayFormat = '#,###,##0.00'
      EditFormat = '#######.##'
      Calculated = True
    end
    object tblCenikValuta2: TStringField [17]
      DisplayLabel = 'Val'
      DisplayWidth = 4
      FieldName = 'Valuta2'
      ReadOnly = True
      Size = 3
      Calculated = True
    end
    object tblCenikCena2: TFloatField [18]
      DisplayLabel = 'Cena'
      FieldName = 'Cena2'
      ReadOnly = True
      DisplayFormat = '#,###,##0.00'
      EditFormat = '#######.##'
      Calculated = True
    end
    object tblCenikValuta3: TStringField [19]
      DisplayLabel = 'Val'
      DisplayWidth = 4
      FieldName = 'Valuta3'
      ReadOnly = True
      Size = 3
      Calculated = True
    end
    object tblCenikCena3: TFloatField [20]
      DisplayLabel = 'Cena'
      FieldName = 'Cena3'
      ReadOnly = True
      DisplayFormat = '#,###,##0.00'
      EditFormat = '#######.##'
      Calculated = True
    end
    object tblCenikValuta4: TStringField [21]
      DisplayLabel = 'Val'
      DisplayWidth = 4
      FieldName = 'Valuta4'
      ReadOnly = True
      Size = 3
      Calculated = True
    end
    object tblCenikCena4: TFloatField [22]
      DisplayLabel = 'Cena'
      FieldName = 'Cena4'
      ReadOnly = True
      DisplayFormat = '#,###,##0.00'
      EditFormat = '#######.##'
      Calculated = True
    end
    object tblCenikValuta5: TStringField [23]
      DisplayLabel = 'Val'
      DisplayWidth = 4
      FieldName = 'Valuta5'
      ReadOnly = True
      Size = 3
      Calculated = True
    end
    object tblCenikCena5: TFloatField [24]
      DisplayLabel = 'Cena'
      FieldName = 'Cena5'
      ReadOnly = True
      DisplayFormat = '#,###,##0.00'
      EditFormat = '#######.##'
      Calculated = True
    end
    object tblCenikValuta6: TStringField [25]
      DisplayLabel = 'Val'
      DisplayWidth = 4
      FieldName = 'Valuta6'
      ReadOnly = True
      Size = 3
      Calculated = True
    end
    object tblCenikCena6: TFloatField [26]
      DisplayLabel = 'Cena'
      FieldName = 'Cena6'
      ReadOnly = True
      DisplayFormat = '#,###,##0.00'
      EditFormat = '#######.##'
      Calculated = True
    end
    object tblCenikValuta7: TStringField [27]
      DisplayLabel = 'Val'
      DisplayWidth = 4
      FieldName = 'Valuta7'
      ReadOnly = True
      Size = 3
      Calculated = True
    end
    object tblCenikCena7: TFloatField [28]
      DisplayLabel = 'Cena'
      FieldName = 'Cena7'
      ReadOnly = True
      DisplayFormat = '#,###,##0.00'
      EditFormat = '#######.##'
      Calculated = True
    end
    object tblCenikValuta8: TStringField [29]
      DisplayLabel = 'Val'
      DisplayWidth = 4
      FieldName = 'Valuta8'
      ReadOnly = True
      Size = 3
      Calculated = True
    end
    object tblCenikCena8: TFloatField [30]
      DisplayLabel = 'Cena'
      FieldName = 'Cena8'
      ReadOnly = True
      DisplayFormat = '#,###,##0.00'
      EditFormat = '#######.##'
      Calculated = True
    end
    object tblCenikValuta9: TStringField [31]
      DisplayLabel = 'Val'
      DisplayWidth = 4
      FieldName = 'Valuta9'
      ReadOnly = True
      Size = 3
      Calculated = True
    end
    object tblCenikCena9: TFloatField [32]
      DisplayLabel = 'Cena'
      FieldName = 'Cena9'
      ReadOnly = True
      DisplayFormat = '#,###,##0.00'
      EditFormat = '#######.##'
      Calculated = True
    end
    inherited tblSestavaOBLIKA_STORITVE: TFloatField
      Visible = False
    end
  end
  object dsSestava: TDataSource
    DataSet = tblSestava
    Left = 112
    Top = 24
  end
end
