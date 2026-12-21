object dmZasedenost: TdmZasedenost
  OldCreateOrder = False
  Height = 150
  Width = 215
  object sqlZasedenost: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT INVERTI.OBRAT_ID, STR_MESTO.NAZIV as Naziv_HOT,'
      '       KATEGORIJA.KATEGORIJA_ID, KATEGORIJA.NAZIV as Naziv_KAT, '
      '       INVERTI.TIP_PROSTOR_ID, TIP_PROSTOR.NAZIV as Naziv_TIP,'
      
        '       --right(replicate('#39'0'#39',3)+cast(TIP_PROSTOR.SORT_ID as varc' +
        'har(3)), 3) + '#39' '#39' + TIP_PROSTOR.NAZIV as Naziv_TIP,'
      '       INVERTI.DATUM,'
      
        '       (INVERTI.ZASEDENO + ((INVERTI.ZASEDENO_M + INVERTI.ZASEDE' +
        'NO_Z) / (TIP_PROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC))) AS Z' +
        'ased,'
      
        '       ((INVERTI.REZERVIRANO + ((INVERTI.REZERVIRANO_M + INVERTI' +
        '.REZERVIRANO_Z) / (TIP_PROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZI' +
        'SC))) +'
      
        '        (INVERTI.POTRJENO + ((INVERTI.POTRJENO_M + INVERTI.POTRJ' +
        'ENO_Z) / (TIP_PROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC)))) AS' +
        ' Rezerv,'
      '       (INVERTI.KAPACITETA -'
      
        '        ((INVERTI.ZASEDENO + ((INVERTI.ZASEDENO_M + INVERTI.ZASE' +
        'DENO_Z) / (TIP_PROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC))) +'
      
        '         (INVERTI.REZERVIRANO + ((INVERTI.REZERVIRANO_M + INVERT' +
        'I.REZERVIRANO_Z) / (TIP_PROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZ' +
        'ISC))) +'
      
        '         (INVERTI.POTRJENO + ((INVERTI.POTRJENO_M + INVERTI.POTR' +
        'JENO_Z) / (TIP_PROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC))))) ' +
        'AS Prosto'
      'FROM INVERTI, TIP_PROSTOR, KATEGORIJA, STR_MESTO'
      'WHERE INVERTI.OBRAT_ID = STR_MESTO.STR_MESTO_ID AND'
      '      TIP_PROSTOR.KATEGORIJA_ID = KATEGORIJA.KATEGORIJA_ID AND'
      '      TIP_PROSTOR.VRSTA_PROSTORA = 0 AND'
      '      INVERTI.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AND'
      '      INVERTI.PROSTOR_ID = 0 AND'
      '      INVERTI.DATUM between :DatOd AND :DatDO AND'
      '      INVERTI.OBRAT_ID between :ObrOd AND :ObrDo'
      
        'ORDER BY INVERTI.OBRAT_ID, TIP_PROSTOR.KATEGORIJA_ID, INVERTI.TI' +
        'P_PROSTOR_ID, INVERTI.DATUM')
    Left = 70
    Top = 26
    ParamData = <
      item
        DataType = ftDate
        Name = 'DatOd'
        ParamType = ptUnknown
        Value = '10.07.2014'
      end
      item
        DataType = ftDate
        Name = 'DatDO'
        ParamType = ptUnknown
        Value = '10.07.2014'
      end
      item
        DataType = ftInteger
        Name = 'ObrOd'
        ParamType = ptUnknown
        Value = '111001'
      end
      item
        DataType = ftInteger
        Name = 'ObrDo'
        ParamType = ptUnknown
        Value = '111001'
      end>
    object sqlZasedenostOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'

    end
    object sqlZasedenostNAZIV_HOT: TStringField
      FieldName = 'NAZIV_HOT'

      Size = 30
    end
    object sqlZasedenostKATEGORIJA_ID: TFloatField
      FieldName = 'KATEGORIJA_ID'

    end
    object sqlZasedenostNAZIV_KAT: TStringField
      FieldName = 'NAZIV_KAT'

      Size = 30
    end
    object sqlZasedenostTIP_PROSTOR_ID: TFloatField
      FieldName = 'TIP_PROSTOR_ID'

    end
    object sqlZasedenostNAZIV_TIP: TStringField
      FieldName = 'NAZIV_TIP'

      Size = 30
    end
    object sqlZasedenostDATUM: TDateTimeField
      FieldName = 'DATUM'

      DisplayFormat = 'ddd dd.mm'
    end
    object sqlZasedenostZASED: TFloatField
      FieldName = 'ZASED'

    end
    object sqlZasedenostREZERV: TFloatField
      FieldName = 'REZERV'

    end
    object sqlZasedenostPROSTO: TFloatField
      Alignment = taLeftJustify
      FieldName = 'PROSTO'

      DisplayFormat = '##0'
    end
  end
  object dsZasedenost: TDataSource
    DataSet = sqlZasedenost
    Left = 154
    Top = 26
  end
  object sqlZas_osn_ms: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT INVERTI.OBRAT_ID, STR_MESTO.NAZIV as Naziv_HOT,'
      '       KATEGORIJA.KATEGORIJA_ID, KATEGORIJA.NAZIV as Naziv_KAT, '
      '       INVERTI.TIP_PROSTOR_ID, TIP_PROSTOR.NAZIV as Naziv_TIP,'
      
        '       --right(replicate('#39'0'#39',3)+cast(TIP_PROSTOR.SORT_ID as varc' +
        'har(3)), 3) + '#39' '#39' + TIP_PROSTOR.NAZIV as Naziv_TIP,'
      '       INVERTI.DATUM,'
      
        '       (INVERTI.ZASEDENO + ((INVERTI.ZASEDENO_M + INVERTI.ZASEDE' +
        'NO_Z) / (TIP_PROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC))) AS Z' +
        'ased,'
      
        '       ((INVERTI.REZERVIRANO + ((INVERTI.REZERVIRANO_M + INVERTI' +
        '.REZERVIRANO_Z) / (TIP_PROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZI' +
        'SC))) +'
      
        '        (INVERTI.POTRJENO + ((INVERTI.POTRJENO_M + INVERTI.POTRJ' +
        'ENO_Z) / (TIP_PROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC)))) AS' +
        ' Rezerv,'
      '       (INVERTI.KAPACITETA -'
      
        '        ((INVERTI.ZASEDENO + ((INVERTI.ZASEDENO_M + INVERTI.ZASE' +
        'DENO_Z) / (TIP_PROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC))) +'
      
        '         (INVERTI.REZERVIRANO + ((INVERTI.REZERVIRANO_M + INVERT' +
        'I.REZERVIRANO_Z) / (TIP_PROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZ' +
        'ISC))) +'
      
        '         (INVERTI.POTRJENO + ((INVERTI.POTRJENO_M + INVERTI.POTR' +
        'JENO_Z) / (TIP_PROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC))))) ' +
        'AS Prosto'
      
        'FROM INVERTI, TIP_PROSTOR, SKUPINA_PROSTOR, KATEGORIJA, STR_MEST' +
        'O'
      'WHERE INVERTI.OBRAT_ID = STR_MESTO.STR_MESTO_ID AND'
      '      TIP_PROSTOR.KATEGORIJA_ID = KATEGORIJA.KATEGORIJA_ID AND'
      '      TIP_PROSTOR.VRSTA_PROSTORA = 0 AND'
      '      TIP_PROSTOR.SKUPINA_ID = SKUPINA_PROSTOR.SKUPINA_ID AND'
      '      INVERTI.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AND'
      '      INVERTI.PROSTOR_ID = 0 AND'
      '      INVERTI.DATUM between :DatOd AND :DatDO AND'
      '      INVERTI.OBRAT_ID between :ObrOd AND :ObrDo AND'
      
        '      (STR_MESTO.FIRMA IN (:DESTINACIJA_ID_replace) OR -1 IN (:D' +
        'ESTINACIJA_ID_replace))'
      
        'ORDER BY INVERTI.OBRAT_ID, TIP_PROSTOR.KATEGORIJA_ID, INVERTI.TI' +
        'P_PROSTOR_ID, INVERTI.DATUM')
    Left = 78
    Top = 88
    ParamData = <
      item
        DataType = ftDate
        Name = 'DatOd'
        ParamType = ptUnknown
        Value = '10.07.2014'
      end
      item
        DataType = ftDate
        Name = 'DatDO'
        ParamType = ptUnknown
        Value = '10.07.2014'
      end
      item
        DataType = ftInteger
        Name = 'ObrOd'
        ParamType = ptUnknown
        Value = '111001'
      end
      item
        DataType = ftInteger
        Name = 'ObrDo'
        ParamType = ptUnknown
        Value = '111001'
      end
      item
        DataType = ftUnknown
        Name = 'DESTINACIJA_ID_replace'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'DESTINACIJA_ID_replace'
        ParamType = ptUnknown
      end>
  end
end
