object dmGrafZasedenosti: TdmGrafZasedenosti
  OldCreateOrder = True
  Height = 150
  Width = 313
  object sqlZasedenost: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT DATUM,'
      
        '( SUM(REZERVIRANO + ((REZERVIRANO_M+REZERVIRANO_Z)/KAPACITETA_L)' +
        ') ) Rezervirano,'
      
        '( SUM(ZASEDENO    + ((ZASEDENO_M   +ZASEDENO_Z)   /KAPACITETA_L)' +
        ') ) Zasedeno,'
      
        '( SUM(POTRJENO    + ((POTRJENO_M   +POTRJENO_Z)   /KAPACITETA_L)' +
        ') ) Potrjeno,'
      '  0.0 as Zakup,'
      '( SUM(KAPACITETA) ) Kapaciteta,'
      '( SUM(KAPACITETA)*1.1 ) Owerbooking,'
      
        '(( SUM(REZERVIRANO + ((REZERVIRANO_M+REZERVIRANO_Z)/KAPACITETA_L' +
        ')) ) +'
      
        ' ( SUM(ZASEDENO    + ((ZASEDENO_M   +ZASEDENO_Z)   /KAPACITETA_L' +
        ')) ) +'
      
        ' ( SUM(POTRJENO    + ((POTRJENO_M   +POTRJENO_Z)   /KAPACITETA_L' +
        ')) )) * 100 / SUM(KAPACITETA) as Procent,'
      ' 110.0 as StoDeset'
      'FROM INVERTI'
      
        'WHERE PROSTOR_ID = 0 AND DATUM >=:D_Od AND DATUM <=:D_Do AND OBR' +
        'AT_ID = :Obr'
      '      AND 1 = :Kat'
      'GROUP BY DATUM')
    Left = 40
    Top = 20
    ParamData = <
      item
        DataType = ftDateTime
        Name = 'D_Od'
        ParamType = ptUnknown
        Value = 38838d
      end
      item
        DataType = ftDateTime
        Name = 'D_Do'
        ParamType = ptUnknown
        Value = 38867d
      end
      item
        DataType = ftInteger
        Name = 'Obr'
        ParamType = ptUnknown
        Value = 1002022
      end
      item
        DataType = ftInteger
        Name = 'Kat'
        ParamType = ptUnknown
        Value = 1
      end>
  end
  object sqlZas_Obrat: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT DATUM,'
      
        '( SUM(REZERVIRANO + ((REZERVIRANO_M+REZERVIRANO_Z)/KAPACITETA_L)' +
        ') ) Rezervirano,'
      
        '( SUM(ZASEDENO    + ((ZASEDENO_M   +ZASEDENO_Z)   /KAPACITETA_L)' +
        ') ) Zasedeno,'
      
        '( SUM(POTRJENO    + ((POTRJENO_M   +POTRJENO_Z)   /KAPACITETA_L)' +
        ') ) Potrjeno,'
      ' 0.0 as Zakup,'
      '( SUM(KAPACITETA) ) Kapaciteta,'
      '( SUM(KAPACITETA)*1.1 ) Owerbooking,'
      
        ' SUM( (REZERVIRANO + ((REZERVIRANO_M+REZERVIRANO_Z)/KAPACITETA_L' +
        '))  +'
      
        '      (ZASEDENO    + ((ZASEDENO_M   +ZASEDENO_Z)   /KAPACITETA_L' +
        '))  +'
      
        '      (POTRJENO    + ((POTRJENO_M   +POTRJENO_Z)   /KAPACITETA_L' +
        ')) ) * 100 / SUM(KAPACITETA) as Procent,'
      ' 110.0 as StoDeset'
      'FROM INVERTI'
      
        'WHERE PROSTOR_ID = 0 AND DATUM >=:D_Od AND DATUM <=:D_Do AND OBR' +
        'AT_ID = :Obr'
      '      AND 0 = :Kat'
      'GROUP BY DATUM')
    Left = 128
    Top = 16
    ParamData = <
      item
        DataType = ftDateTime
        Name = 'D_Od'
        ParamType = ptUnknown
        Value = 36770d
      end
      item
        DataType = ftDateTime
        Name = 'D_Do'
        ParamType = ptUnknown
        Value = 36799d
      end
      item
        DataType = ftInteger
        Name = 'Obr'
        ParamType = ptUnknown
        Value = 2101011
      end
      item
        DataType = ftInteger
        Name = 'Kat'
        ParamType = ptUnknown
        Value = 1
      end>
  end
  object sqlZas_Kategorija: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT DATUM,'
      
        '( SUM(REZERVIRANO + ((REZERVIRANO_M+REZERVIRANO_Z)/KAPACITETA_L)' +
        ') ) Rezervirano,'
      
        '( SUM(ZASEDENO    + ((ZASEDENO_M   +ZASEDENO_Z)   /KAPACITETA_L)' +
        ') ) Zasedeno,'
      
        '( SUM(POTRJENO    + ((POTRJENO_M   +POTRJENO_Z)   /KAPACITETA_L)' +
        ') ) Potrjeno,'
      ' 0.0 as Zakup,'
      '( SUM(KAPACITETA) ) Kapaciteta,'
      '( SUM(KAPACITETA)*1.1 ) Owerbooking,'
      
        '(( SUM(REZERVIRANO + ((REZERVIRANO_M+REZERVIRANO_Z)/KAPACITETA_L' +
        ')) ) +'
      
        ' ( SUM(ZASEDENO    + ((ZASEDENO_M   +ZASEDENO_Z)   /KAPACITETA_L' +
        ')) ) +'
      
        ' ( SUM(POTRJENO    + ((POTRJENO_M   +POTRJENO_Z)   /KAPACITETA_L' +
        ')) )) * 100 / SUM(KAPACITETA) as Procent,'
      ' 110.0 as StoDeset'
      'FROM INVERTI,TIP_PROSTOR'
      
        'WHERE PROSTOR_ID = 0 AND DATUM >=:D_Od AND DATUM <=:D_Do AND OBR' +
        'AT_ID = :Obr AND'
      '      INVERTI.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AND'
      '      TIP_PROSTOR.KATEGORIJA_ID = :Kat'
      'GROUP BY DATUM')
    Left = 132
    Top = 68
    ParamData = <
      item
        DataType = ftDateTime
        Name = 'D_Od'
        ParamType = ptUnknown
        Value = 36770d
      end
      item
        DataType = ftDateTime
        Name = 'D_Do'
        ParamType = ptUnknown
        Value = 36799d
      end
      item
        DataType = ftInteger
        Name = 'Obr'
        ParamType = ptUnknown
        Value = 2101011
      end
      item
        DataType = ftInteger
        Name = 'Kat'
        ParamType = ptUnknown
        Value = 1
      end>
  end
  object sqlSumZaz: TFDQuery
    ConnectionName = 'DBRECEPC'
    Left = 40
    Top = 66
  end
  object sqlZas_Obr_Zakup: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select INV.DATUM, Rezervirano, Zasedeno, Potrjeno, nvl(Zakup,0) ' +
        'Zakup,'
      
        '       (Rezervirano + Zasedeno + Potrjeno + nvl(Zakup,0)) * 100 ' +
        '/ KAPACITETA as Procent,'
      #9'   Kapaciteta, Owerbooking, StoDeset'
      'from ('
      'SELECT DATUM,'
      
        '( SUM(REZERVIRANO + ((REZERVIRANO_M+REZERVIRANO_Z)/KAPACITETA_L)' +
        ') ) Rezervirano,'
      
        '( SUM(ZASEDENO    + ((ZASEDENO_M   +ZASEDENO_Z)   /KAPACITETA_L)' +
        ') ) Zasedeno,'
      
        '( SUM(POTRJENO    + ((POTRJENO_M   +POTRJENO_Z)   /KAPACITETA_L)' +
        ') ) Potrjeno,'
      '( SUM(KAPACITETA) ) Kapaciteta,'
      '( SUM(KAPACITETA)*1.1 ) Owerbooking,'
      
        ' SUM( (REZERVIRANO + ((REZERVIRANO_M+REZERVIRANO_Z)/KAPACITETA_L' +
        '))  +'
      
        '      (ZASEDENO    + ((ZASEDENO_M   +ZASEDENO_Z)   /KAPACITETA_L' +
        '))  +'
      
        '      (POTRJENO    + ((POTRJENO_M   +POTRJENO_Z)   /KAPACITETA_L' +
        ')) ) * 100 / SUM(KAPACITETA) as Procent,'
      ' 110.0 as StoDeset'
      'FROM INVERTI'
      
        'WHERE PROSTOR_ID = 0 AND DATUM >=:D_Od AND DATUM <=:D_Do AND OBR' +
        'AT_ID = :Obr'
      '      AND 0 = :Kat'
      'GROUP BY DATUM'
      ') INV,'
      '('
      
        'select DATUM, Decode(Sign(sum(KOLIKO_S)),1,sum(KOLIKO_S),0) as Z' +
        'akup from ('
      '        select * from ('
      '        select INVERTI.DATUM,'
      
        '               sum(Decode(Sign(INVERTI.DATUM-Trunc(SysDate)-ZAKU' +
        'P.OPCIJA+1),1,ZAKUP.STEVILO,0)) AS KOLIKO_S'
      '        from ZAKUP,INVERTI'
      
        '        where inverti.prostor_id=0 and inverti.TIP_PROSTOR_ID=:T' +
        'ip and inverti.OBRAT_ID = :Obr AND'
      '              inverti.datum >= :D_Od AND'
      '              inverti.datum <= :D_Do AND'
      '              ZAKUP.DATUM_DO >= :D_Od AND'
      '              ZAKUP.DATUM_OD <= :D_Do AND'
      '              ZAKUP.OBRAT_ID = :Obr AND'
      
        '              INVERTI.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DAT' +
        'UM_DO-1'
      '        group by INVERTI.DATUM'
      '        ) where KOLIKO_S>0'
      '        union all'
      '        select INVERTI.DATUM,'
      '               -sum(REZERV_DOLOCILA.KOLIKO_SOB) as KOLIKO_S'
      '        from REZERV_DOLOCILA,REZERVACIJA,INVERTI'
      
        '        where inverti.prostor_id=0 and inverti.TIP_PROSTOR_ID=:T' +
        'ip and inverti.OBRAT_ID = :Obr AND'
      '              inverti.datum >= :D_Od AND'
      '              inverti.datum <= :D_Do AND'
      
        '              REZERVACIJA.POGODBA_ID = (select distinct ZAKUP.PO' +
        'GODBA_ID from zakup where ZAKUP.POGODBA_ID=REZERVACIJA.POGODBA_I' +
        'D AND inverti.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATUM_DO) a' +
        'nd'
      
        '              REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZER' +
        'VACIJA_ID and'
      '              REZERV_DOLOCILA.DATUM_KON >= :D_Od AND'
      '              REZERV_DOLOCILA.DATUM_ZAC <= :D_Do AND'
      '              REZERV_DOLOCILA.OBRAT_ID = :Obr AND'
      '              nvl(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'S'#39' AND'
      
        '              INVERTI.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AN' +
        'D REZERV_DOLOCILA.DATUM_KON-1'
      '        group by INVERTI.DATUM'
      '        )'
      '        group by DATUM'
      #9#9') ZAK'
      'where INV.DATUM = ZAK.DATUM(+)')
    Left = 214
    Top = 14
    ParamData = <
      item
        DataType = ftDateTime
        Name = 'D_Od'
        ParamType = ptUnknown
        Value = 36770d
      end
      item
        DataType = ftDateTime
        Name = 'D_Do'
        ParamType = ptUnknown
        Value = 36799d
      end
      item
        DataType = ftInteger
        Name = 'Obr'
        ParamType = ptUnknown
        Value = 2101011
      end
      item
        DataType = ftInteger
        Name = 'Kat'
        ParamType = ptUnknown
        Value = 1
      end
      item
        DataType = ftUnknown
        Name = 'Tip'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Obr'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'D_Od'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'D_Do'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'D_Od'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'D_Do'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Obr'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Tip'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Obr'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'D_Od'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'D_Do'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'D_Od'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'D_Do'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Obr'
        ParamType = ptUnknown
      end>
  end
end
