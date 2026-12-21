inherited dmSobe: TdmSobe
  Left = 563
  Top = 112
  object tblSobe: TwwTable
    OnCalcFields = tblSobeCalcFields
    ConnectionName = 'DBRECEPC'
    IndexFieldNames = 'OBRAT_ID;VRSTA_PROSTORA;PROSTOR_ID'
    TableName = 'PROSTOR'
    SyncSQLByRange = True
    NarrowSearch = False
    ValidateWithMask = True
    Left = 48
    Top = 16
    object tblSobeOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
      Required = True
    end
    object tblSobeVRSTA_PROSTORA: TFloatField
      FieldName = 'VRSTA_PROSTORA'
      Required = True
    end
    object tblSobePROSTOR_ID: TFloatField
      FieldName = 'PROSTOR_ID'
      Required = True
    end
    object tblSobeTIP_PROSTOR_ID: TFloatField
      FieldName = 'TIP_PROSTOR_ID'
      Required = True
    end
    object tblSobeSTATUS_PROSTOR: TFloatField
      FieldName = 'STATUS_PROSTOR'
    end
    object tblSobeNADSTROPJE: TFloatField
      FieldName = 'NADSTROPJE'
    end
    object tblSobeOPIS_LEGE: TStringField
      FieldName = 'OPIS_LEGE'
      Size = 30
    end
    object tblSobeOPREMA: TStringField
      FieldName = 'OPREMA'
      Size = 30
    end
    object tblSobeBIVANJE: TFloatField
      FieldName = 'BIVANJE'
    end
    object tblSobeTEL: TFloatField
      FieldName = 'TEL'
    end
    object tblSobeKAPACITETA: TFloatField
      FieldName = 'KAPACITETA'
    end
    object tblSobeZasedenost: TStringField
      FieldName = 'Zasedenost'
      Size = 25
      Calculated = True
    end
    object tblSobeStatusProstora: TStringField
      FieldName = 'StatusProstora'
      Size = 14
      Calculated = True
    end
    object tblSobeNazivGosta: TStringField
      FieldName = 'NazivGosta'
      Size = 30
      Calculated = True
    end
  end
  object dsSobe: TwwDataSource
    DataSet = tblSobe
    Left = 96
    Top = 16
  end
  object tblSpoli: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT GOST.SPOL, GOST.NAZIV'
      'FROM PREMESTITEV, PRIJAVA, GOST'
      'WHERE'#9'PREMESTITEV.OBRAT_ID=:OBRAT AND'
      #9'PREMESTITEV.VRSTA_STORITVE=3 AND'
      #9'PREMESTITEV.PRIJAVLJEN='#39'D'#39' AND'
      #9'PREMESTITEV.STATUS='#39'A'#39' AND'
      #9'PREMESTITEV.PROSTOR_ID=:PROSTOR_ID AND'
      '                PRIJAVA.OBRAT_ID=:OBRAT AND'
      #9'PRIJAVA.PRIJAVA_ID=PREMESTITEV.PRIJAVA_ID AND'
      #9'GOST.GOST_ID=PRIJAVA.GOST_ID')
    Params.Data = {
      01000300054F42524154000304000000000000000A50524F53544F525F494400
      030400000000000000054F4252415400030400000000000000}
    ValidateWithMask = True
    Left = 144
    Top = 16
    object tblSpoliSPOL: TStringField
      FieldName = 'SPOL'

      Size = 1
    end
    object tblSpoliNAZIV: TStringField
      FieldName = 'NAZIV'

      Size = 50
    end
  end
  object sqlsobe: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select NADSTROPJE, PROSTOR_ID, STATUS_PROSTOR,'
      '   TIP_PROSTOR_ID'
      ' from  prostor'
      ' where obrat_id=:OBRAT'
      '   and vrsta_prostora=0'
      ' order by nadstropje, prostor_id')
    Params.Data = {01000100054F4252415400030400010000000001}
    ValidateWithMask = True
    Left = 48
    Top = 64
    object sqlsobeNADSTROPJE: TFloatField
      FieldName = 'NADSTROPJE'

    end
    object sqlsobePROSTOR_ID: TFloatField
      FieldName = 'PROSTOR_ID'

    end
    object sqlsobeSTATUS_PROSTOR: TFloatField
      FieldName = 'STATUS_PROSTOR'

    end
    object sqlsobeTIP_PROSTOR_ID: TFloatField
      FieldName = 'TIP_PROSTOR_ID'

    end
  end
end
