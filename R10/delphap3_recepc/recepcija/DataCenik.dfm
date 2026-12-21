inherited dmCenik: TdmCenik
  inherited tblCenik: TFDTable
    Left = 42
    Top = 28
    inherited tblCenikPOGODBA_ID: TFloatField
      Visible = False
    end
    inherited tblCenikOBRAT_ID: TFloatField
      Visible = False
    end
    inherited tblCenikVRSTA_STORITVE: TFloatField [2]
      Visible = False
    end
    inherited tblCenikNazivVrste: TStringField [3]
      DisplayLabel = 'Vrsta'
    end
    inherited tblCenikSTORITEV_ID: TFloatField [4]
      DisplayLabel = #352'ifra'
      DisplayWidth = 5
    end
    inherited tblCenikNAZIV: TStringField [5]
      DisplayLabel = 'Naziv'
      DisplayWidth = 35
    end
    object tblCenikNazivobrata: TStringField [6]
      DisplayLabel = 'Obrat'
      FieldKind = fkCalculated
      FieldName = 'Naziv obrata'
      Calculated = True
    end
    inherited tblCenikDAT_VELJ_OD: TDateTimeField [7]
      DisplayLabel = 'Datum od'
      Visible = False
    end
    inherited tblCenikDAT_VELJ_DO: TDateTimeField
      DisplayLabel = 'Velja do'
      Visible = False
    end
    inherited tblCenikCENIK_AI: TFloatField
      Visible = False
    end
    object tblCenikValuta0: TStringField [11]
      DisplayLabel = 'Val'
      DisplayWidth = 4
      FieldKind = fkCalculated
      FieldName = 'Valuta0'
      Size = 3
      Calculated = True
    end
    object tblCenikCena0: TFloatField [12]
      DisplayLabel = 'Cena'
      FieldKind = fkCalculated
      FieldName = 'Cena0'
      DisplayFormat = '#,###,##0.00'
      EditFormat = '#######.##'
      Calculated = True
    end
    object tblCenikValuta1: TStringField [13]
      DisplayLabel = 'Val'
      DisplayWidth = 4
      FieldKind = fkCalculated
      FieldName = 'Valuta1'
      Size = 3
      Calculated = True
    end
    object tblCenikCena1: TFloatField [14]
      DisplayLabel = 'Cena'
      FieldKind = fkCalculated
      FieldName = 'Cena1'
      DisplayFormat = '#,###,##0.00'
      EditFormat = '#######.##'
      Calculated = True
    end
    object tblCenikValuta2: TStringField [15]
      DisplayLabel = 'Val'
      DisplayWidth = 4
      FieldKind = fkCalculated
      FieldName = 'Valuta2'
      Size = 3
      Calculated = True
    end
    object tblCenikCena2: TFloatField [16]
      DisplayLabel = 'Cena'
      FieldKind = fkCalculated
      FieldName = 'Cena2'
      DisplayFormat = '#,###,##0.00'
      EditFormat = '#######.##'
      Calculated = True
    end
    object tblCenikValuta3: TStringField [17]
      DisplayLabel = 'Val'
      DisplayWidth = 4
      FieldKind = fkCalculated
      FieldName = 'Valuta3'
      Size = 3
      Calculated = True
    end
    object tblCenikCena3: TFloatField [18]
      DisplayLabel = 'Cena'
      FieldKind = fkCalculated
      FieldName = 'Cena3'
      DisplayFormat = '#,###,##0.00'
      EditFormat = '#######.##'
      Calculated = True
    end
    object tblCenikValuta4: TStringField [19]
      DisplayLabel = 'Val'
      DisplayWidth = 4
      FieldKind = fkCalculated
      FieldName = 'Valuta4'
      Size = 3
      Calculated = True
    end
    object tblCenikCena4: TFloatField [20]
      DisplayLabel = 'Cena'
      FieldKind = fkCalculated
      FieldName = 'Cena4'
      DisplayFormat = '#,###,##0.00'
      EditFormat = '#######.##'
      Calculated = True
    end
    object tblCenikValuta5: TStringField [21]
      DisplayLabel = 'Val'
      DisplayWidth = 4
      FieldKind = fkCalculated
      FieldName = 'Valuta5'
      Size = 3
      Calculated = True
    end
    object tblCenikCena5: TFloatField [22]
      DisplayLabel = 'Cena'
      FieldKind = fkCalculated
      FieldName = 'Cena5'
      DisplayFormat = '#,###,##0.00'
      EditFormat = '#######.##'
      Calculated = True
    end
    object tblCenikValuta6: TStringField [23]
      DisplayLabel = 'Val'
      DisplayWidth = 4
      FieldKind = fkCalculated
      FieldName = 'Valuta6'
      Size = 3
      Calculated = True
    end
    object tblCenikCena6: TFloatField [24]
      DisplayLabel = 'Cena'
      FieldKind = fkCalculated
      FieldName = 'Cena6'
      DisplayFormat = '#,###,##0.00'
      EditFormat = '#######.##'
      Calculated = True
    end
    object tblCenikValuta7: TStringField [25]
      DisplayLabel = 'Val'
      DisplayWidth = 4
      FieldKind = fkCalculated
      FieldName = 'Valuta7'
      Size = 3
      Calculated = True
    end
    object tblCenikCena7: TFloatField [26]
      DisplayLabel = 'Cena'
      FieldKind = fkCalculated
      FieldName = 'Cena7'
      DisplayFormat = '#,###,##0.00'
      EditFormat = '#######.##'
      Calculated = True
    end
    object tblCenikValuta8: TStringField [27]
      DisplayLabel = 'Val'
      DisplayWidth = 4
      FieldKind = fkCalculated
      FieldName = 'Valuta8'
      Size = 3
      Calculated = True
    end
    object tblCenikCena8: TFloatField [28]
      DisplayLabel = 'Cena'
      FieldKind = fkCalculated
      FieldName = 'Cena8'
      DisplayFormat = '#,###,##0.00'
      EditFormat = '#######.##'
      Calculated = True
    end
    object tblCenikValuta9: TStringField [29]
      DisplayLabel = 'Val'
      DisplayWidth = 4
      FieldKind = fkCalculated
      FieldName = 'Valuta9'
      Size = 3
      Calculated = True
    end
    object tblCenikCena9: TFloatField [30]
      DisplayLabel = 'Cena'
      FieldKind = fkCalculated
      FieldName = 'Cena9'
      DisplayFormat = '#,###,##0.00'
      EditFormat = '#######.##'
      Calculated = True
    end
    inherited tblCenikWEB: TFloatField
      Visible = True
    end
  end
  object dsCenik: TDataSource
    DataSet = tblCenik
    Left = 112
    Top = 28
  end
  object Pribitek_proc: TFDStoredProc
    ConnectionName = 'DBRECEPC'
    StoredProcName = 'PRIBITEK'
    Left = 44
    Top = 84
    ParamData = <
      item
        DataType = ftFloat
        Name = 'Result'
        ParamType = ptResult
      end
      item
        DataType = ftFloat
        Name = 'IN_CENIK_ID'
        ParamType = ptInput
      end>
  end
end
