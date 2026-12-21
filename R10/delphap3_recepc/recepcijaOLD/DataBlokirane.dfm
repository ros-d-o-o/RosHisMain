object dmBlokirane: TdmBlokirane
  OldCreateOrder = True
  Height = 188
  Width = 302
  object sqlBlokirane: TFDQuery
    BeforeOpen = sqlBlokiraneBeforeOpen
    BeforePost = sqlBlokiraneBeforePost
    BeforeDelete = sqlBlokiraneBeforeDelete
    OnNewRecord = sqlBlokiraneNewRecord
    ConnectionName = 'DBRECEPC'
    UpdateOptions.RequestLive = True
    SQL.Strings = (
      'select * from BLOKIRANE_SOBE'
      'where BLOKIRANA_AI=:Blok')
    ValidateWithMask = True
    Left = 48
    Top = 14
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Blok'
        ParamType = ptUnknown
      end>
    object sqlBlokiraneBLOKIRANA_AI: TFloatField
      FieldName = 'BLOKIRANA_AI'

    end
    object sqlBlokiraneOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'

    end
    object sqlBlokiraneVRSTA_PROSTORA: TFloatField
      FieldName = 'VRSTA_PROSTORA'

    end
    object sqlBlokiraneTIP_PROSTOR_ID: TFloatField
      FieldName = 'TIP_PROSTOR_ID'

    end
    object sqlBlokiranePROSTOR_ID: TFloatField
      FieldName = 'PROSTOR_ID'

    end
    object sqlBlokiraneDATUM_ZAC: TDateTimeField
      FieldName = 'DATUM_ZAC'

    end
    object sqlBlokiraneDATUM_KON: TDateTimeField
      FieldName = 'DATUM_KON'

    end
    object sqlBlokiraneGOST_ID: TFloatField
      FieldName = 'GOST_ID'

    end
    object sqlBlokiraneNAZIV_OSEBA: TStringField
      FieldName = 'NAZIV_OSEBA'

      Size = 50
    end
    object sqlBlokiraneOPOMBA: TStringField
      FieldName = 'OPOMBA'

      Size = 150
    end
    object sqlBlokiraneOBLIKA: TStringField
      FieldName = 'OBLIKA'

      Size = 1
    end
    object sqlBlokiraneSTATUS: TStringField
      FieldName = 'STATUS'

      Size = 1
    end
  end
  object dsBlokirane: TwwDataSource
    DataSet = sqlBlokirane
    Left = 46
    Top = 68
  end
  object sqlBlok_lista: TFDQuery
    OnCalcFields = sqlBlok_listaCalcFields
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select PROSTOR_ID, DATUM_ZAC, DATUM_KON,'
      '       Naziv_dol,'
      '       Naziv_sob,'
      '       OPOMBA,'
      '       REZERVACIJA_ID, BLOKIRANA_AI'
      'from ('
      
        'select BLOKIRANE_SOBE.PROSTOR_ID, BLOKIRANE_SOBE.DATUM_ZAC, BLOK' +
        'IRANE_SOBE.DATUM_KON,'
      
        '       BLOKIRANE_SOBE.NAZIV_OSEBA as Naziv_dol,'#39#39' as Naziv_sob, ' +
        'BLOKIRANE_SOBE.OPOMBA,'
      '       -2.0 as REZERVACIJA_ID, BLOKIRANE_SOBE.BLOKIRANA_AI'
      'from BLOKIRANE_SOBE'
      'where BLOKIRANE_SOBE.OBRAT_ID = :Obrat'
      '  and BLOKIRANE_SOBE.DATUM_ZAC >= :Danes'
      'union all'
      
        'select REZERV_PROSTORI.PROSTOR_ID,REZERV_DOLOCILA.DATUM_ZAC,REZE' +
        'RV_DOLOCILA.DATUM_KON,'
      
        '       REZERV_DOLOCILA.NAZIV_OSEBA as Naziv_dol,REZERV_PROSTORI.' +
        'NAZIV_OSEBA as Naziv_sob,'
      
        '       REZERV_DOLOCILA.OPOMBA, REZERV_PROSTORI.REZERVACIJA_ID, 0' +
        '.0 as BLOKIRANA_AI'
      'from REZERV_PROSTORI,REZERV_DOLOCILA'
      
        'where REZERV_PROSTORI.REZERVACIJA_ID = REZERV_DOLOCILA.REZERVACI' +
        'JA_ID'
      '  and REZERV_PROSTORI.DOLOCILO_ID = REZERV_DOLOCILA.DOLOCILO_ID'
      '  and nvl(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'S'#39
      '  and REZERV_PROSTORI.KOLIKO_OSEB>REZERV_PROSTORI.KORISTI_OSEB'
      '  and REZERV_DOLOCILA.DATUM_ZAC >= :Danes'
      '  and REZERV_DOLOCILA.OBRAT_ID = :Obrat'
      'union all'
      
        'select PREMESTITEV.PROSTOR_ID,PREMESTITEV.DAT_ZAC as DATUM_ZAC,P' +
        'REMESTITEV.DAT_KON as DATUM_KON,'
      '       GOST.NAZIV as Naziv_dol,'#39#39' as Naziv_sob, PRIJAVA.OPOMBA,'
      '       -1.0 as REZERVACIJA_ID, 0.0 as BLOKIRANA_AI'
      'from PREMESTITEV, PRIJAVA, GOST'
      'where PRIJAVA.PRIJAVA_ID = PREMESTITEV.PRIJAVA_ID'
      '  and PRIJAVA.OBRAT_ID = PREMESTITEV.OBRAT_ID'
      '  and PRIJAVA.GOST_ID = GOST.GOST_ID'
      '  and PREMESTITEV.PRIJAVLJEN = '#39'D'#39
      '  and PREMESTITEV.STATUS = '#39'B'#39
      '  and PREMESTITEV.VRSTA_STORITVE = 3'
      '  and PREMESTITEV.OBRAT_ID = :Obrat'
      '  and PREMESTITEV.DAT_ZAC > :Danes'
      ') B'
      'order by PROSTOR_ID,DATUM_ZAC'
      '')
    ValidateWithMask = True
    Left = 148
    Top = 18
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Obrat'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'Danes'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'Danes'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Obrat'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Obrat'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'Danes'
        ParamType = ptUnknown
      end>
    object sqlBlok_listaPROSTOR_ID: TFloatField
      DisplayLabel = 'Soba'
      DisplayWidth = 10
      FieldName = 'PROSTOR_ID'
    end
    object sqlBlok_listaImeGosta: TStringField
      DisplayLabel = 'Ime gosta'
      DisplayWidth = 40
      FieldKind = fkCalculated
      FieldName = 'ImeGosta'
      Calculated = True
    end
    object sqlBlok_listaDATUM_ZAC: TDateTimeField
      DisplayLabel = 'Prihod'
      DisplayWidth = 12
      FieldName = 'DATUM_ZAC'
    end
    object sqlBlok_listaDATUM_KON: TDateTimeField
      DisplayLabel = 'Odhod'
      DisplayWidth = 12
      FieldName = 'DATUM_KON'
    end
    object sqlBlok_listaOpis: TStringField
      DisplayWidth = 20
      FieldKind = fkCalculated
      FieldName = 'Opis'
      Calculated = True
    end
    object sqlBlok_listaOPOMBA: TStringField
      DisplayLabel = 'Opomba'
      DisplayWidth = 150
      FieldName = 'OPOMBA'
      Size = 150
    end
    object sqlBlok_listaREZERVACIJA_ID: TFloatField
      DisplayLabel = 'Rezervacija'
      DisplayWidth = 12
      FieldName = 'REZERVACIJA_ID'
      Visible = False
    end
    object sqlBlok_listaNAZIV_DOL: TStringField
      FieldName = 'NAZIV_DOL'
      Visible = False
      Size = 50
    end
    object sqlBlok_listaNAZIV_SOB: TStringField
      FieldName = 'NAZIV_SOB'
      Visible = False
      Size = 50
    end
    object sqlBlok_listaBLOKIRANA_AI: TFloatField
      FieldName = 'BLOKIRANA_AI'
      Visible = False
    end
  end
  object dsBlok_lista: TwwDataSource
    DataSet = sqlBlok_lista
    Left = 146
    Top = 66
  end
end
