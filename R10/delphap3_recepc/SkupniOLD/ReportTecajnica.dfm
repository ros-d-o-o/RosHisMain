inherited QRtecajnica: TQRtecajnica
  DataSet = sqlTecajnica
  Page.Values = (
    100.000000000000000000
    2970.000000000000000000
    400.000000000000000000
    2100.000000000000000000
    100.000000000000000000
    100.000000000000000000
    0.000000000000000000)
  inherited DetailBand1: TQRBand
    Top = 377
    Height = 24
    Size.Values = (
      63.500000000000000000
      1899.708333333333000000)
    object QRDBText1: TQRDBText
      Left = 16
      Top = 2
      Width = 60
      Height = 19
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      Size.Values = (
        50.270833333333330000
        42.333333333333340000
        5.291666666666667000
        158.750000000000000000)
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = True
      AutoStretch = False
      Color = clWhite
      DataSet = sqlTecajnica
      DataField = 'VALUTA_ID'
      Transparent = False
      WordWrap = True
      FontSize = 10
    end
    object QRDBText2: TQRDBText
      Left = 80
      Top = 2
      Width = 60
      Height = 19
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      Size.Values = (
        50.270833333333330000
        211.666666666666700000
        5.291666666666667000
        158.750000000000000000)
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = True
      AutoStretch = False
      Color = clWhite
      DataSet = sqlTecajnica
      DataField = 'VALUTA_ID'
      OnPrint = QRDBText2Print
      Transparent = False
      WordWrap = True
      FontSize = 10
    end
    object QRDBText5: TQRDBText
      Left = 208
      Top = 2
      Width = 90
      Height = 19
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      Size.Values = (
        50.270833333333330000
        550.333333333333400000
        5.291666666666667000
        238.125000000000000000)
      Alignment = taRightJustify
      AlignToBand = False
      AutoSize = False
      AutoStretch = False
      Color = clWhite
      DataSet = sqlTecajnica
      DataField = 'NAK_TEC_EFE'
      Mask = '###,###,##0.0000'
      Transparent = False
      WordWrap = True
      FontSize = 10
    end
    object QRDBText6: TQRDBText
      Left = 312
      Top = 2
      Width = 90
      Height = 19
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      Size.Values = (
        50.270833333333330000
        825.500000000000100000
        5.291666666666667000
        238.125000000000000000)
      Alignment = taRightJustify
      AlignToBand = False
      AutoSize = False
      AutoStretch = False
      Color = clWhite
      DataSet = sqlTecajnica
      DataField = 'SRE_TEC'
      Mask = '###,###,##0.0000'
      Transparent = False
      WordWrap = True
      FontSize = 10
    end
    object QRDBText7: TQRDBText
      Left = 416
      Top = 2
      Width = 90
      Height = 19
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      Size.Values = (
        50.270833333333330000
        1100.666666666667000000
        5.291666666666667000
        238.125000000000000000)
      Alignment = taRightJustify
      AlignToBand = False
      AutoSize = False
      AutoStretch = False
      Color = clWhite
      DataSet = sqlTecajnica
      DataField = 'PRO_TEC_EFE'
      Mask = '###,###,##0.0000'
      Transparent = False
      WordWrap = True
      FontSize = 10
    end
    object QRDBText8: TQRDBText
      Left = 160
      Top = 2
      Width = 17
      Height = 19
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      Size.Values = (
        50.270833333333330000
        423.333333333333300000
        5.291666666666667000
        44.979166666666670000)
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = True
      AutoStretch = False
      Color = clWhite
      DataSet = sqlTecajnica
      DataField = 'EM'
      Transparent = False
      WordWrap = True
      FontSize = 10
    end
  end
  inherited PageFooterBand1: TQRBand
    Top = 401
    Size.Values = (
      63.500000000000000000
      1899.708333333333000000)
    inherited QRSysData2: TQRSysData
      Size.Values = (
        50.270833333333330000
        26.458333333333330000
        10.583333333333330000
        182.562500000000000000)
      FontSize = 10
    end
  end
  inherited TitleBand1: TQRBand
    Size.Values = (
      105.833333333333300000
      1899.708333333333000000)
    inherited QRSysData1: TQRSysData
      Size.Values = (
        74.083333333333330000
        772.583333333333300000
        10.583333333333330000
        354.541666666666700000)
      FontSize = 18
    end
  end
  inherited ColumnHeaderBand1: TQRBand
    Height = 186
    Size.Values = (
      492.124999999999900000
      1899.708333333333000000)
    inherited QRSysData3: TQRSysData
      Size.Values = (
        50.270833333333330000
        1497.541666666667000000
        79.375000000000000000
        185.208333333333300000)
      FontSize = 10
    end
    inherited lMaticna: TQRLabel
      Size.Values = (
        55.562500000000000000
        21.166666666666670000
        10.583333333333330000
        251.354166666666700000)
      FontSize = 12
    end
    inherited lmenjalec: TQRLabel
      Size.Values = (
        55.562500000000000000
        21.166666666666670000
        76.729166666666670000
        261.937500000000000000)
      FontSize = 12
    end
    inherited imenjalnomesto: TQRLabel
      Size.Values = (
        55.562500000000000000
        21.166666666666670000
        142.875000000000000000
        378.354166666666700000)
      FontSize = 12
    end
    inherited Iblagajnik: TQRLabel
      Size.Values = (
        55.562500000000000000
        21.166666666666670000
        206.375000000000000000
        145.520833333333300000)
      FontSize = 12
    end
    object QRDBText3: TQRDBText
      Left = 232
      Top = 136
      Width = 76
      Height = 19
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      Size.Values = (
        50.270833333333330000
        613.833333333333400000
        359.833333333333400000
        201.083333333333300000)
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = True
      AutoStretch = False
      Color = clWhite
      DataSet = dmTecajnicaOsnova.tblTecajnica
      DataField = 'DAT_VELJ_OD'
      Mask = 'dd.mm.yyyy'
      Transparent = False
      WordWrap = True
      FontSize = 10
    end
    object QRLTECAJNICA: TQRLabel
      Left = 176
      Top = 104
      Width = 142
      Height = 19
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      Size.Values = (
        50.270833333333330000
        465.666666666666700000
        275.166666666666700000
        375.708333333333400000)
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = True
      AutoStretch = False
      Caption = 'Teajnica atevilka XXX'
      Color = clWhite
      Font.Charset = EASTEUROPE_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'Arial Narrow CE'
      Font.Style = [fsBold]
      OnPrint = QRLTECAJNICAPrint
      ParentFont = False
      Transparent = False
      WordWrap = True
      FontSize = 12
    end
    object QRDBText4: TQRDBText
      Left = 384
      Top = 136
      Width = 76
      Height = 19
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      Size.Values = (
        50.270833333333330000
        1016.000000000000000000
        359.833333333333400000
        201.083333333333300000)
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = True
      AutoStretch = False
      Color = clWhite
      DataSet = dmTecajnicaOsnova.tblTecajnica
      DataField = 'DAT_VELJ_DO'
      Mask = 'dd.mm.yyyy'
      Transparent = False
      WordWrap = True
      FontSize = 10
    end
    object QRLabel1: TQRLabel
      Left = 176
      Top = 136
      Width = 45
      Height = 19
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      Size.Values = (
        50.270833333333330000
        465.666666666666700000
        359.833333333333400000
        119.062500000000000000)
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = True
      AutoStretch = False
      Caption = 'Velja od :'
      Color = clWhite
      Transparent = False
      WordWrap = True
      FontSize = 10
    end
    object QRLabel2: TQRLabel
      Left = 320
      Top = 136
      Width = 45
      Height = 19
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      Size.Values = (
        50.270833333333330000
        846.666666666666600000
        359.833333333333400000
        119.062500000000000000)
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = True
      AutoStretch = False
      Caption = 'Velja do :'
      Color = clWhite
      Transparent = False
      WordWrap = True
      FontSize = 10
    end
    object QRLabel3: TQRLabel
      Left = 16
      Top = 162
      Width = 84
      Height = 19
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      Size.Values = (
        50.270833333333330000
        42.333333333333340000
        428.625000000000000000
        222.250000000000000000)
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = True
      AutoStretch = False
      Caption = 'Valuta in oznaka :'
      Color = clWhite
      Transparent = False
      WordWrap = True
      FontSize = 10
    end
    object QRLabel4: TQRLabel
      Left = 160
      Top = 162
      Width = 17
      Height = 19
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      Size.Values = (
        50.270833333333330000
        423.333333333333300000
        428.625000000000000000
        44.979166666666670000)
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = True
      AutoStretch = False
      Caption = 'EM'
      Color = clWhite
      Transparent = False
      WordWrap = True
      FontSize = 10
    end
    object QRLabel5: TQRLabel
      Left = 208
      Top = 162
      Width = 90
      Height = 19
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      Size.Values = (
        50.270833333333330000
        550.333333333333400000
        428.625000000000000000
        238.125000000000000000)
      Alignment = taRightJustify
      AlignToBand = False
      AutoSize = False
      AutoStretch = False
      Caption = 'Nakupni'
      Color = clWhite
      Transparent = False
      WordWrap = True
      FontSize = 10
    end
    object QRLabel6: TQRLabel
      Left = 312
      Top = 162
      Width = 90
      Height = 19
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      Size.Values = (
        50.270833333333330000
        825.500000000000100000
        428.625000000000000000
        238.125000000000000000)
      Alignment = taRightJustify
      AlignToBand = False
      AutoSize = False
      AutoStretch = False
      Caption = 'Srednji'
      Color = clWhite
      Transparent = False
      WordWrap = True
      FontSize = 10
    end
    object QRLabel7: TQRLabel
      Left = 416
      Top = 162
      Width = 90
      Height = 19
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      Size.Values = (
        50.270833333333330000
        1100.666666666667000000
        428.625000000000000000
        238.125000000000000000)
      Alignment = taRightJustify
      AlignToBand = False
      AutoSize = False
      AutoStretch = False
      Caption = 'Prodajni'
      Color = clWhite
      Transparent = False
      WordWrap = True
      FontSize = 10
    end
    object QRShape4: TQRShape
      Left = 10
      Top = 158
      Width = 650
      Height = 2
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      Size.Values = (
        5.291666666666667000
        26.458333333333330000
        418.041666666666700000
        1719.791666666667000000)
      Shape = qrsHorLine
    end
    object QRShape1: TQRShape
      Left = 10
      Top = 182
      Width = 650
      Height = 2
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      Size.Values = (
        5.291666666666667000
        26.458333333333330000
        481.541666666666700000
        1719.791666666667000000)
      Shape = qrsHorLine
    end
  end
  object sqlTecajnica: TFDQuery
    BeforeOpen = sqlTecajnicaBeforeOpen
    ConnectionName = 'DBMENJALNICA'
    SQL.Strings = (
      'SELECT * FROM TECAJ WHERE TECAJNICA_ID=:0')
    Params.Data = {01000100013000030400010000000001}
    Left = 48
    Top = 8
    object sqlTecajnicaTECAJNICA_ID: TFloatField
      FieldName = 'TECAJNICA_ID'

    end
    object sqlTecajnicaVALUTA_ID: TFloatField
      FieldName = 'VALUTA_ID'

    end
    object sqlTecajnicaEM: TFloatField
      FieldName = 'EM'

    end
    object sqlTecajnicaNAK_TEC_EFE: TFloatField
      FieldName = 'NAK_TEC_EFE'

    end
    object sqlTecajnicaNAK_TEC_CEK: TFloatField
      FieldName = 'NAK_TEC_CEK'

    end
    object sqlTecajnicaSRE_TEC: TFloatField
      FieldName = 'SRE_TEC'

    end
    object sqlTecajnicaPRO_TEC_EFE: TFloatField
      FieldName = 'PRO_TEC_EFE'

    end
    object sqlTecajnicaPRO_TEC_CEK: TFloatField
      FieldName = 'PRO_TEC_CEK'

    end
  end
end
