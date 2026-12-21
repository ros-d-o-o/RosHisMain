inherited dmTecajiSQL: TdmTecajiSQL
  OnCreate = dmTecajiSQLCreate
  Left = 334
  Top = 185
  Height = 277
  Width = 254
  object sqlTecaji: TFDQuery
    OnNewRecord = sqlTecajiNewRecord
    ConnectionName = 'DBRECEPC'
    DataSource = dsTecajnica
    UpdateOptions.RequestLive = True
    SQL.Strings = (
      'SELECT VALUTA_ID, EM, NAK_TEC_EFE, NAK_TEC_CEK,'
      'SRE_TEC, PRO_TEC_EFE, PRO_TEC_CEK,TECAJNICA_ID'
      'FROM TECAJ'
      'WHERE TECAJNICA_ID=:TECAJNICA_ID')
    Params.Data = {010001000C544543414A4E4943415F4944000608000000000000002E400000}
    ValidateWithMask = True
    Left = 16
    Top = 56
    object sqlTecajiVALUTA_ID: TFloatField
      DisplayLabel = 'Valuta'
      DisplayWidth = 10
      FieldName = 'VALUTA_ID'

    end
    object sqlTecajiEM: TFloatField
      DisplayWidth = 10
      FieldName = 'EM'

    end
    object sqlTecajiNAK_TEC_EFE: TFloatField
      DisplayLabel = 'Nakupni'
      DisplayWidth = 10
      FieldName = 'NAK_TEC_EFE'

      DisplayFormat = '#,###,##0.0000'
    end
    object sqlTecajiNAK_TEC_CEK: TFloatField
      DisplayLabel = 'NakupniCek'
      DisplayWidth = 10
      FieldName = 'NAK_TEC_CEK'

      DisplayFormat = '#,###,##0.0000'
    end
    object sqlTecajiSRE_TEC: TFloatField
      DisplayLabel = 'SrednjiBS'
      DisplayWidth = 10
      FieldName = 'SRE_TEC'

      DisplayFormat = '#,###,##0.0000'
    end
    object sqlTecajiPRO_TEC_EFE: TFloatField
      DisplayLabel = 'Prodajni'
      DisplayWidth = 10
      FieldName = 'PRO_TEC_EFE'

      DisplayFormat = '#,###,##0.0000'
    end
    object sqlTecajiPRO_TEC_CEK: TFloatField
      DisplayLabel = 'ProdajniCek'
      DisplayWidth = 10
      FieldName = 'PRO_TEC_CEK'

      DisplayFormat = '#,###,##0.0000'
    end
    object sqlTecajiTECAJNICA_ID: TFloatField
      DisplayLabel = 'Teajnica'
      DisplayWidth = 10
      FieldName = 'TECAJNICA_ID'

    end
  end
  object sqlTecajnica: TFDQuery
    OnNewRecord = sqlTecajnicaNewRecord
    ConnectionName = 'DBRECEPC'
    UpdateOptions.RequestLive = True
    SQL.Strings = (
      
        'SELECT TECAJNICA.TECAJNICA_ID,TECAJNICA.TECAJNICABANKE, TECAJNIC' +
        'A.DAT_VELJ_OD, TECAJNICA.DAT_VELJ_DO, OPOMBA,TIP_TECAJNICA '
      'FROM TECAJNICA WHERE DAT_VELJ_OD >= TO_DATE(SYSDATE)')
    ValidateWithMask = True
    Left = 16
    Top = 8
    object sqlTecajnicaTECAJNICA_ID: TFloatField
      DisplayLabel = 'Teajnica'
      DisplayWidth = 10
      FieldName = 'TECAJNICA_ID'
    end
    object sqlTecajnicaTECAJNICABANKE: TStringField
      DisplayLabel = 'Teajnica banke'
      DisplayWidth = 6
      FieldName = 'TECAJNICABANKE'
      Size = 6
    end
    object sqlTecajnicaDAT_VELJ_OD: TDateTimeField
      DisplayLabel = 'Velja od'
      DisplayWidth = 10
      FieldName = 'DAT_VELJ_OD'
      DisplayFormat = 'dd.mm.yyyy'
    end
    object sqlTecajnicaDAT_VELJ_DO: TDateTimeField
      DisplayLabel = 'Velja do'
      DisplayWidth = 10
      FieldName = 'DAT_VELJ_DO'
      DisplayFormat = 'dd.mm.yyyy'
    end
    object sqlTecajnicaOPOMBA: TStringField
      DisplayLabel = 'Opomba'
      DisplayWidth = 30
      FieldName = 'OPOMBA'
      Size = 10
    end
    object sqlTecajnicaTIP_TECAJNICA: TStringField
      DisplayLabel = 'Tip'
      FieldName = 'TIP_TECAJNICA'
      Visible = False
      Size = 2
    end
  end
  object dsTecajnica: TwwDataSource
    DataSet = sqlTecajnica
    Left = 96
    Top = 8
  end
  object dsTecaji: TwwDataSource
    DataSet = sqlTecaji
    Left = 96
    Top = 56
  end
  object popTecajnica: TPopupMenu
    Left = 16
    Top = 168
    object Aktualen1: TMenuItem
      Caption = 'Aktualen'
      OnClick = DataModuleForm_17Aktualen1Click
    end
    object Zadnji1: TMenuItem
      Caption = 'Zadnji'
      OnClick = DataModuleForm_17Zadnji1Click
    end
    object Podatumu1: TMenuItem
      Caption = 'Po datumu'
      OnClick = DataModuleForm_17Podatumu1Click
    end
    object Pobanki1: TMenuItem
      Caption = 'Po banki'
      OnClick = DataModuleForm_17Pobanki1Click
    end
    object Potevilki1: TMenuItem
      Caption = 'Po atevilki'
      OnClick = DataModuleForm_7Potevilki1Click
    end
  end
  object IsciTecaj: TwwLookupDialog
    GridTitleAlignment = taLeftJustify
    GridColor = clWhite
    GridOptions = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgPerfectRowFit]
    LookupTable = sqlTecajiIsci
    Caption = 'Teaji'
    MaxWidth = 0
    MaxHeight = 209
    CharCase = ecUpperCase
    UserButton1Caption = '&Oznaka'
    UserButton2Caption = '&Naziv'
    OnUserButton1Click = IsciTecajUserButton1Click
    OnUserButton2Click = IsciTecajUserButton2Click
    OnInitDialog = IsciTecajInitDialog
    Left = 16
    Top = 104
  end
  object sqlTecajiIsci: TFDQuery
    ConnectionName = 'DBRECEPC'
    DataSource = dsTecajnica
    SQL.Strings = (
      
        'SELECT A.VALUTA_ID, B.NAZIV, B.OZNAKA,A.EM, A.NAK_TEC_EFE, A.NAK' +
        '_TEC_CEK,'
      'A.SRE_TEC, A.PRO_TEC_EFE, A.PRO_TEC_CEK,A.TECAJNICA_ID'
      'FROM TECAJ A, VALUTA B'
      'WHERE A.TECAJNICA_ID=:TECAJNICA_ID AND'
      'A.VALUTA_ID=B.VALUTA_ID')
    Params.Data = {010001000C544543414A4E4943415F49440006080000000000000000000100}
    ValidateWithMask = True
    Left = 168
    Top = 56
    object FloatField1: TFloatField
      DisplayLabel = 'Valuta'
      DisplayWidth = 10
      FieldName = 'VALUTA_ID'

    end
    object sqlTecajiIsciOZNAKA: TStringField
      DisplayLabel = 'Oznaka'
      FieldName = 'OZNAKA'

      Size = 5
    end
    object FloatField2: TFloatField
      DisplayWidth = 10
      FieldName = 'EM'

    end
    object FloatField3: TFloatField
      DisplayLabel = 'Nakupni'
      DisplayWidth = 10
      FieldName = 'NAK_TEC_EFE'

      DisplayFormat = '#,###,##0.0000'
    end
    object FloatField5: TFloatField
      DisplayLabel = 'SrednjiBS'
      DisplayWidth = 10
      FieldName = 'SRE_TEC'

      DisplayFormat = '#,###,##0.0000'
    end
    object FloatField6: TFloatField
      DisplayLabel = 'Prodajni'
      DisplayWidth = 10
      FieldName = 'PRO_TEC_EFE'

      DisplayFormat = '#,###,##0.0000'
    end
    object sqlTecajiIsciNAZIV: TStringField
      DisplayLabel = 'Naziv'
      FieldName = 'NAZIV'

      Size = 40
    end
    object FloatField8: TFloatField
      DisplayLabel = 'Teajnica'
      DisplayWidth = 10
      FieldName = 'TECAJNICA_ID'

    end
    object FloatField7: TFloatField
      DisplayLabel = 'ProdajniCek'
      DisplayWidth = 10
      FieldName = 'PRO_TEC_CEK'

      DisplayFormat = '#,###,##0.0000'
    end
    object FloatField4: TFloatField
      DisplayLabel = 'NakupniCek'
      DisplayWidth = 10
      FieldName = 'NAK_TEC_CEK'

      DisplayFormat = '#,###,##0.0000'
    end
  end
  object IsciValuto: TwwLookupDialog
    GridTitleAlignment = taLeftJustify
    GridColor = clWhite
    GridOptions = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgPerfectRowFit]
    LookupTable = sqlValuta
    Caption = 'Valute'
    MaxWidth = 0
    MaxHeight = 209
    CharCase = ecUpperCase
    UserButton1Caption = '&Oznaka'
    UserButton2Caption = '&Naziv'
    OnUserButton1Click = IsciValutoUserButton1Click
    OnUserButton2Click = IsciValutoUserButton2Click
    Left = 96
    Top = 112
  end
  object sqlValuta: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT VALUTA_ID, EM, OZNAKA, NAZIV, TIP_PLACILO_ID'
      'FROM VALUTA'
      '')
    ValidateWithMask = True
    Left = 168
    Top = 112
    object sqlValutaVALUTA_ID: TFloatField
      DisplayLabel = 'Valuta'
      FieldName = 'VALUTA_ID'

    end
    object sqlValutaEM: TFloatField
      FieldName = 'EM'

    end
    object sqlValutaOZNAKA: TStringField
      DisplayLabel = 'Oznaka'
      FieldName = 'OZNAKA'

      Size = 5
    end
    object sqlValutaNAZIV: TStringField
      DisplayLabel = 'Naziv'
      FieldName = 'NAZIV'

      Size = 40
    end
    object sqlValutaTIP_PLACILO_ID: TFloatField
      DisplayLabel = 'Tip plaila'
      FieldName = 'TIP_PLACILO_ID'

    end
  end
end
