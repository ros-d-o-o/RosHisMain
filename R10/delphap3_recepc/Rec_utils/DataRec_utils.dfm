object dmRec_utils: TdmRec_utils
  OnCreate = dmRec_utilsCreate
  Left = 249
  Top = 101
  Height = 175
  Width = 372
  object sqlSint_placila: TFDQuery
    OnCalcFields = sqlSint_placilaCalcFields
    OnNewRecord = sqlSint_placilaNewRecord
    ConnectionName = 'DBRECEPC'
    UpdateOptions.RequestLive = True
    SQL.Strings = (
      'select * from SINT_PLACILA'
      'where OBRAT_ID=:Obr AND'
      '      DATUM=:Dat')
    Params.Data = {
      01000200034F62720003040001000000000103446174000B0800000018675EAB
      CC420001}
    Left = 40
    Top = 28
    object sqlSint_placilaOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'

    end
    object sqlSint_placilaDATUM: TDateTimeField
      FieldName = 'DATUM'

    end
    object sqlSint_placilaTIP_PLACILO_ID: TFloatField
      FieldName = 'TIP_PLACILO_ID'

    end
    object sqlSint_placilaZNESEK: TFloatField
      FieldName = 'ZNESEK'

      DisplayFormat = '##,###,##0.00'
      EditFormat = '#######0.00'
    end
    object sqlSint_placilaNETO_ZNESEK: TFloatField
      FieldName = 'NETO_ZNESEK'

      DisplayFormat = '##,###,##0.00'
      EditFormat = '#######0.00'
    end
    object sqlSint_placilaNazivPlacila: TStringField
      FieldName = 'NazivPlacila'
      Calculated = True
    end
  end
  object dsSint_placila: TDataSource
    DataSet = sqlSint_placila
    Left = 128
    Top = 28
  end
  object wtblTip_placil: TwwTable
    ConnectionName = 'dbRecepc'
    TableName = 'PLACILO'
    SyncSQLByRange = False
    NarrowSearch = False
    ValidateWithMask = True
    Left = 252
    Top = 28
  end
  object tblObracun: TFDTable
    ConnectionName = 'dbRecepc'
    IndexFieldNames = 'OBRAT_ID;DATUM'
    TableName = 'OBRACUN'
    Left = 252
    Top = 80
    object tblObracunOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
    end
    object tblObracunDATUM_URA_DO: TDateTimeField
      FieldName = 'DATUM_URA_DO'
    end
    object tblObracunDATUM_URA_OD: TDateTimeField
      FieldName = 'DATUM_URA_OD'
    end
    object tblObracunDATUM: TDateTimeField
      FieldName = 'DATUM'
    end
    object tblObracunZACETNI_SALDO: TFloatField
      FieldName = 'ZACETNI_SALDO'
      DisplayFormat = '##,###,##0.00'
      EditFormat = '#######0.00'
    end
    object tblObracunKONCNI_SALDO: TFloatField
      FieldName = 'KONCNI_SALDO'
      DisplayFormat = '##,###,##0.00'
      EditFormat = '#######0.00'
    end
    object tblObracunOSEBA_ID: TFloatField
      FieldName = 'OSEBA_ID'
    end
  end
  object sqlSint_statist: TFDQuery
    OnCalcFields = sqlSint_statistCalcFields
    ConnectionName = 'DBRECEPC'
    UpdateOptions.RequestLive = True
    SQL.Strings = (
      'select * from SINT_GOSTI'
      'where OBRAT_ID=:Obr AND'
      '      DATUM=:Dat'
      
        'order by DRZAVA_ID,TIP_GOST_ID,PROGRAM_ID,TIP_PROSTOR_ID,BIVANJE' +
        '_ID')
    Params.Data = {
      01000200034F62720003040001000000000103446174000B0800000018675EAB
      CC420001}
    Left = 40
    Top = 84
    object sqlSint_statistOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'

    end
    object sqlSint_statistKATEGORIJA_ID: TFloatField
      FieldName = 'KATEGORIJA_ID'

    end
    object sqlSint_statistDATUM: TDateTimeField
      FieldName = 'DATUM'

    end
    object sqlSint_statistDRZAVA_ID: TFloatField
      FieldName = 'DRZAVA_ID'

    end
    object sqlSint_statistTIP_GOST_ID: TFloatField
      FieldName = 'TIP_GOST_ID'

    end
    object sqlSint_statistSTEV_PRIJAV: TFloatField
      FieldName = 'STEV_PRIJAV'

    end
    object sqlSint_statistSTEV_NOCITEV: TFloatField
      FieldName = 'STEV_NOCITEV'

    end
    object sqlSint_statistPROGRAM_ID: TFloatField
      FieldName = 'PROGRAM_ID'

    end
    object sqlSint_statistTIP_PROSTOR_ID: TFloatField
      FieldName = 'TIP_PROSTOR_ID'

    end
    object sqlSint_statistBIVANJE_ID: TFloatField
      FieldName = 'BIVANJE_ID'

    end
    object sqlSint_statistDrzava: TStringField
      FieldName = 'Drzava'
      Calculated = True
    end
    object sqlSint_statistTipGosta: TStringField
      FieldName = 'TipGosta'
      Calculated = True
    end
    object sqlSint_statistTipProstora: TStringField
      FieldName = 'TipProstora'
      Calculated = True
    end
    object sqlSint_statistBivanje: TStringField
      FieldName = 'Bivanje'
      Calculated = True
    end
    object sqlSint_statistTipPrograma: TStringField
      FieldName = 'TipPrograma'
      Calculated = True
    end
  end
  object dsSint_statist: TDataSource
    DataSet = sqlSint_statist
    Left = 128
    Top = 76
  end
end
