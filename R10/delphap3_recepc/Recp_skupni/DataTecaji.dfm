object dmTecaji: TdmTecaji
  OldCreateOrder = True
  Height = 199
  Width = 215
  object sqlTecaji: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT TECAJ.VALUTA_ID, VALUTA.OZNAKA,  VALUTA.NAZIV, TECAJ.EM,'
      '       TECAJ.NAK_TEC_EFE, TECAJ.NAK_TEC_CEK,'
      
        '       TECAJ.SRE_TEC, TECAJ.PRO_TEC_EFE, TECAJ.PRO_TEC_CEK, VALU' +
        'TA.TIP_PLACILO_ID'
      'FROM TECAJ, TECAJNICA, VALUTA'
      'WHERE TECAJ.VALUTA_ID=VALUTA.VALUTA_ID AND'
      '      TECAJNICA.TECAJNICA_ID=TECAJ.TECAJNICA_ID AND'
      
        '      TECAJNICA.TECAJNICA_ID=(SELECT MAX(TECAJNICA_ID) FROM TECA' +
        'JNICA'
      
        '                              WHERE DAT_VELJ_OD = (SELECT MAX(DA' +
        'T_VELJ_OD)'
      
        '                                                     FROM TECAJN' +
        'ICA'
      
        '                                                   WHERE  DAT_VE' +
        'LJ_OD < :Datum'
      '                                                  ) )'
      '')
    Left = 48
    Top = 32
    ParamData = <
      item
        Name = 'Datum'
        DataType = ftDateTime
      end>
    object sqlTecajiOZNAKA: TStringField
      DisplayLabel = 'Oznaka'
      DisplayWidth = 8
      FieldName = 'OZNAKA'
      Size = 5
    end
    object sqlTecajiVALUTA_ID: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Valuta'
      DisplayWidth = 8
      FieldName = 'VALUTA_ID'
    end
    object sqlTecajiNAZIV: TStringField
      DisplayLabel = 'Naziv'
      DisplayWidth = 40
      FieldName = 'NAZIV'
      Size = 40
    end
    object sqlTecajiEM: TFloatField
      Alignment = taLeftJustify
      DisplayWidth = 6
      FieldName = 'EM'
    end
    object sqlTecajiNAK_TEC_EFE: TFloatField
      DisplayLabel = 'Nakupni te'#269'aj'
      DisplayWidth = 12
      FieldName = 'NAK_TEC_EFE'
    end
    object sqlTecajiSRE_TEC: TFloatField
      DisplayLabel = 'Srednji te'#269'aj'
      DisplayWidth = 12
      FieldName = 'SRE_TEC'
    end
    object sqlTecajiPRO_TEC_CEK: TFloatField
      DisplayLabel = 'Recepcija'
      DisplayWidth = 12
      FieldName = 'PRO_TEC_CEK'
    end
    object sqlTecajiNAK_TEC_CEK: TFloatField
      DisplayWidth = 10
      FieldName = 'NAK_TEC_CEK'
      Visible = False
    end
    object sqlTecajiPRO_TEC_EFE: TFloatField
      DisplayWidth = 10
      FieldName = 'PRO_TEC_EFE'
      Visible = False
    end
    object sqlTecajiTIP_PLACILO_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'TIP_PLACILO_ID'
      Visible = False
    end
  end
  object IsciTecaj: TwwLookupDialog
    Selected.Strings = (
      'OZNAKA'#9'8'#9'Oznaka'#9'F'
      'VALUTA_ID'#9'8'#9'Valuta'#9'F'
      'NAZIV'#9'40'#9'Naziv'#9'F'
      'EM'#9'6'#9'EM'#9'F'
      'NAK_TEC_EFE'#9'12'#9'Nakupni te'#269'aj'#9'F'
      'SRE_TEC'#9'12'#9'Srednji te'#269'aj'#9'F'
      'PRO_TEC_CEK'#9'12'#9'Recepcija'#9'F')
    GridTitleAlignment = taLeftJustify
    GridColor = clWhite
    GridOptions = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgPerfectRowFit]
    LookupTable = sqlTecaji
    Caption = 'Iskanje'
    MaxWidth = 0
    MaxHeight = 209
    CharCase = ecUpperCase
    Left = 120
    Top = 32
  end
  object sqlVrniTecaj: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT TECAJ.EM,'
      '       TECAJ.NAK_TEC_EFE, TECAJ.NAK_TEC_CEK, TECAJ.SRE_TEC,'
      '       TECAJ.PRO_TEC_EFE, TECAJ.PRO_TEC_CEK'
      'FROM TECAJ, TECAJNICA'
      'WHERE TECAJNICA.TECAJNICA_ID=TECAJ.TECAJNICA_ID AND'
      '      TECAJ.VALUTA_ID=:Valuta AND'
      
        '      TECAJNICA.TECAJNICA_ID=(SELECT MAX(TECAJNICA_ID) FROM TECA' +
        'JNICA'
      
        '                              WHERE DAT_VELJ_OD = (SELECT MAX(DA' +
        'T_VELJ_OD)'
      
        '                                                     FROM TECAJN' +
        'ICA'
      
        '                                                   WHERE  DAT_VE' +
        'LJ_OD < :Datum'
      '                                                   ) )'
      '')
    Left = 48
    Top = 100
    ParamData = <
      item
        Name = 'Valuta'
        DataType = ftInteger
      end
      item
        Name = 'Datum'
        DataType = ftDateTime
      end>
    object sqlVrniTecajEM: TFloatField
      FieldName = 'EM'
    end
    object sqlVrniTecajNAK_TEC_EFE: TFloatField
      FieldName = 'NAK_TEC_EFE'
    end
    object sqlVrniTecajNAK_TEC_CEK: TFloatField
      FieldName = 'NAK_TEC_CEK'
    end
    object sqlVrniTecajSRE_TEC: TFloatField
      FieldName = 'SRE_TEC'
    end
    object sqlVrniTecajPRO_TEC_EFE: TFloatField
      FieldName = 'PRO_TEC_EFE'
    end
    object sqlVrniTecajPRO_TEC_CEK: TFloatField
      FieldName = 'PRO_TEC_CEK'
    end
  end
end
