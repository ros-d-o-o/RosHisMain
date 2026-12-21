object dmCenikOdbitek: TdmCenikOdbitek
  Left = 442
  Top = 36
  Height = 228
  Width = 280
  object sqlCenikOdbitek: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT VRSTA,VRSTA_STORITVE,STORITEV_ID,NAZIV,'
      
        '       min(OZNAKA_1) OZNAKA_1, to_number(decode(min(OZNAKA_1),nu' +
        'll,null,sum(CENA1_1))) CENA1_1,'
      
        '                               to_number(decode(min(OZNAKA_1),nu' +
        'll,null,sum(CENA2_1))) CENA2_1,'
      
        '       min(OZNAKA_2) OZNAKA_2, to_number(decode(min(OZNAKA_2),nu' +
        'll,null,sum(CENA1_2))) CENA1_2,'
      
        '                               to_number(decode(min(OZNAKA_2),nu' +
        'll,null,sum(CENA2_2))) CENA2_2,'
      
        '       min(OZNAKA_3) OZNAKA_3, to_number(decode(min(OZNAKA_3),nu' +
        'll,null,sum(CENA1_3))) CENA1_3,'
      
        '                               to_number(decode(min(OZNAKA_3),nu' +
        'll,null,sum(CENA2_3))) CENA2_3'
      'from'
      '('
      
        'select VRSTA_STORITVE.NAZIV as VRSTA,STORITEV.VRSTA_STORITVE,STO' +
        'RITEV.STORITEV_ID,STORITEV.NAZIV,'
      
        '       VALUTA.OZNAKA OZNAKA_1,CENIK_ODBITEK.CENA1 CENA1_1,CENIK_' +
        'ODBITEK.CENA2 CENA2_1,'
      #9'   null OZNAKA_2, 0.0 CENA1_2, 0.0  CENA2_2,'
      #9'   null OZNAKA_3, 0.0 CENA1_3, 0.0  CENA2_3'
      'from CENIK_ODBITEK,VRSTA_STORITVE,STORITEV,VALUTA'
      'where CENIK_ODBITEK.VRSTA_STORITVE=VRSTA_STORITVE.VRSTA_STORITVE'
      '  and CENIK_ODBITEK.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE'
      '  and CENIK_ODBITEK.STORITEV_ID=STORITEV.STORITEV_ID'
      '  and CENIK_ODBITEK.VALUTA_ID=VALUTA.VALUTA_ID'
      '  and CENIK_ODBITEK.OBRAT_ID=:Obrat'
      '  and CENIK_ODBITEK.DAT_VELJ_OD=:Datum'
      '  and CENIK_ODBITEK.VALUTA_ID=978'
      'union'
      
        'select VRSTA_STORITVE.NAZIV as VRSTA,STORITEV.VRSTA_STORITVE,STO' +
        'RITEV.STORITEV_ID,STORITEV.NAZIV,'
      #9'   null OZNAKA_1, 0.0 CENA1_1, 0.0  CENA2_1,'
      
        '       VALUTA.OZNAKA OZNAKA_2,CENIK_ODBITEK.CENA1 CENA1_2,CENIK_' +
        'ODBITEK.CENA2 CENA2_2,'
      #9'   null OZNAKA_3, 0.0 CENA1_3, 0.0  CENA2_3'
      'from CENIK_ODBITEK,VRSTA_STORITVE,STORITEV,VALUTA'
      'where CENIK_ODBITEK.VRSTA_STORITVE=VRSTA_STORITVE.VRSTA_STORITVE'
      '  and CENIK_ODBITEK.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE'
      '  and CENIK_ODBITEK.STORITEV_ID=STORITEV.STORITEV_ID'
      '  and CENIK_ODBITEK.VALUTA_ID=VALUTA.VALUTA_ID'
      '  and CENIK_ODBITEK.OBRAT_ID=:Obrat'
      '  and CENIK_ODBITEK.DAT_VELJ_OD=:Datum'
      '  and CENIK_ODBITEK.VALUTA_ID=705'
      'union'
      
        'select VRSTA_STORITVE.NAZIV as VRSTA,STORITEV.VRSTA_STORITVE,STO' +
        'RITEV.STORITEV_ID,STORITEV.NAZIV,'
      #9'   null OZNAKA_1, 0.0 CENA1_1, 0.0  CENA2_1,'
      #9'   null OZNAKA_2, 0.0 CENA1_2, 0.0  CENA2_2,'
      
        '       VALUTA.OZNAKA OZNAKA_3,CENIK_ODBITEK.CENA1 CENA1_3,CENIK_' +
        'ODBITEK.CENA2 CENA2_3'
      'from CENIK_ODBITEK,VRSTA_STORITVE,STORITEV,VALUTA'
      'where CENIK_ODBITEK.VRSTA_STORITVE=VRSTA_STORITVE.VRSTA_STORITVE'
      '  and CENIK_ODBITEK.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE'
      '  and CENIK_ODBITEK.STORITEV_ID=STORITEV.STORITEV_ID'
      '  and CENIK_ODBITEK.VALUTA_ID=VALUTA.VALUTA_ID'
      '  and CENIK_ODBITEK.OBRAT_ID=:Obrat'
      '  and CENIK_ODBITEK.DAT_VELJ_OD=:Datum'
      '  and CENIK_ODBITEK.VALUTA_ID not in (705,978)'
      ')'
      'group by VRSTA,VRSTA_STORITVE,STORITEV_ID,NAZIV'
      '')
    Params.Data = {
      01000600054F6272617400030400BBD01000000105446174756D000B08000000
      2C845D40CB420000054F6272617400030400BBD01000000105446174756D000B
      080000002C845D40CB420000054F6272617400030400BBD01000000105446174
      756D000B080000002C845D40CB420000}
    Left = 40
    Top = 40
    object sqlCenikOdbitekVRSTA: TStringField
      DisplayLabel = 'Vrsta'
      DisplayWidth = 14
      FieldName = 'VRSTA'
      Size = 30
    end
    object sqlCenikOdbitekSTORITEV_ID: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = '`ifra'
      FieldName = 'STORITEV_ID'
    end
    object sqlCenikOdbitekNAZIV: TStringField
      DisplayLabel = 'Naziv'
      FieldName = 'NAZIV'
      Size = 30
    end
    object sqlCenikOdbitekOZNAKA_1: TStringField
      DisplayLabel = 'Val'
      DisplayWidth = 4
      FieldName = 'OZNAKA_1'
      Size = 5
    end
    object sqlCenikOdbitekCENA1_1: TFloatField
      DisplayLabel = 'Cena 1'
      DisplayWidth = 12
      FieldName = 'CENA1_1'
      DisplayFormat = '#,###,##0.00'
    end
    object sqlCenikOdbitekCENA2_1: TFloatField
      DisplayLabel = 'Cena 2'
      DisplayWidth = 12
      FieldName = 'CENA2_1'
      DisplayFormat = '#,###,##0.00'
    end
    object sqlCenikOdbitekOZNAKA_2: TStringField
      DisplayLabel = 'Val'
      DisplayWidth = 4
      FieldName = 'OZNAKA_2'
      Size = 5
    end
    object sqlCenikOdbitekCENA1_2: TFloatField
      DisplayLabel = 'Cena 1'
      DisplayWidth = 12
      FieldName = 'CENA1_2'
      DisplayFormat = '#,###,##0.00'
    end
    object sqlCenikOdbitekCENA2_2: TFloatField
      DisplayLabel = 'Cena 2'
      DisplayWidth = 12
      FieldName = 'CENA2_2'
      DisplayFormat = '#,###,##0.00'
    end
    object sqlCenikOdbitekOZNAKA_3: TStringField
      DisplayLabel = 'Val'
      DisplayWidth = 4
      FieldName = 'OZNAKA_3'
      Size = 5
    end
    object sqlCenikOdbitekCENA1_3: TFloatField
      DisplayLabel = 'Cena 1'
      DisplayWidth = 12
      FieldName = 'CENA1_3'
      DisplayFormat = '#,###,##0.00'
    end
    object sqlCenikOdbitekCENA2_3: TFloatField
      DisplayLabel = 'Cena 2'
      DisplayWidth = 12
      FieldName = 'CENA2_3'
      DisplayFormat = '#,###,##0.00'
    end
    object sqlCenikOdbitekVRSTA_STORITVE: TFloatField
      FieldName = 'VRSTA_STORITVE'
    end
  end
  object dsCenikOdbitek: TDataSource
    DataSet = sqlCenikOdbitek
    Left = 40
    Top = 104
  end
  object sqlCeneOdbitek: TFDQuery
    OnCalcFields = sqlCeneOdbitekCalcFields
    ConnectionName = 'DBRECEPC'
    UpdateOptions.RequestLive = True
    SQL.Strings = (
      
        'select OBRAT_ID, DAT_VELJ_OD, VRSTA_STORITVE, STORITEV_ID, VALUT' +
        'A_ID, CENA1, CENA2'
      'from CENIK_ODBITEK'
      'where VRSTA_STORITVE=:Vrsta'
      '  and STORITEV_ID=:Sifra'
      '  and OBRAT_ID=:Obrat'
      '  and DAT_VELJ_OD=:Datum')
    Params.Data = {
      0100040005567273746100030400050000000001055369667261000304002600
      00000001054F6272617400030400BBD01000000105446174756D000B08000000
      BE850DBFCC420001}
    Left = 148
    Top = 44
    object sqlCeneOdbitekOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'

    end
    object sqlCeneOdbitekDAT_VELJ_OD: TDateTimeField
      FieldName = 'DAT_VELJ_OD'

    end
    object sqlCeneOdbitekVRSTA_STORITVE: TFloatField
      FieldName = 'VRSTA_STORITVE'

    end
    object sqlCeneOdbitekSTORITEV_ID: TFloatField
      FieldName = 'STORITEV_ID'

    end
    object sqlCeneOdbitekVALUTA_ID: TFloatField
      DisplayLabel = 'Val'
      DisplayWidth = 4
      FieldName = 'VALUTA_ID'

    end
    object sqlCeneOdbitekCENA1: TFloatField
      DisplayLabel = 'Cena 1 - teden'
      DisplayWidth = 14
      FieldName = 'CENA1'

      DisplayFormat = '#,###,##0.00'
      EditFormat = '#######.##'
    end
    object sqlCeneOdbitekCENA2: TFloatField
      DisplayLabel = 'Cena 2 - vikend'
      DisplayWidth = 14
      FieldName = 'CENA2'

      DisplayFormat = '#,###,##0.00'
      EditFormat = '#######.##'
    end
    object sqlCeneOdbitekValuta: TStringField
      FieldName = 'Valuta'
      Calculated = True
    end
  end
  object dsCeneOdbitek: TDataSource
    DataSet = sqlCeneOdbitek
    Left = 152
    Top = 100
  end
end
