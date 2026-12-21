object frmStat_ProstoriStoritve: TfrmStat_ProstoriStoritve
  Left = 248
  Top = 64
  Caption = 'Statistika prostorov in storitev'
  ClientHeight = 579
  ClientWidth = 745
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poScreenCenter
  WindowState = wsMaximized
  TextHeight = 13
  object StatusBar1: TStatusBar
    Left = 0
    Top = 560
    Width = 745
    Height = 19
    Panels = <>
    ExplicitTop = 559
    ExplicitWidth = 741
  end
  object pnlGlava: TPanel
    Left = 0
    Top = 0
    Width = 745
    Height = 97
    Align = alTop
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 1
    ExplicitWidth = 741
    object Label2: TLabel
      Left = 37
      Top = 43
      Width = 37
      Height = 16
      Caption = 'Obrat:'
    end
    object Label4: TLabel
      Left = 6
      Top = 72
      Width = 68
      Height = 16
      Caption = 'Od datuma:'
    end
    object Label5: TLabel
      Left = 207
      Top = 72
      Width = 67
      Height = 16
      Caption = 'Do datuma:'
    end
    object EditObrat: TEdit
      Left = 80
      Top = 39
      Width = 305
      Height = 24
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      Text = 'EditObrat'
    end
    object EditDatumOd: TMaskEdit
      Left = 80
      Top = 69
      Width = 105
      Height = 24
      AutoSelect = False
      EditMask = '!99/99/0000;1; '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      MaxLength = 10
      ParentFont = False
      TabOrder = 1
      Text = '  .  .    '
      OnExit = EditDatumOdExit
    end
    object EditDatumDo: TMaskEdit
      Left = 280
      Top = 69
      Width = 105
      Height = 24
      AutoSelect = False
      EditMask = '!99/99/0000;1; '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      MaxLength = 10
      ParentFont = False
      TabOrder = 2
      Text = '  .  .    '
      OnExit = EditDatumDoExit
    end
    object Panel4: TPanel
      Left = 1
      Top = 1
      Width = 743
      Height = 32
      Align = alTop
      Caption = 'Statistika prostorov in storitev'
      Color = 12477460
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentBackground = False
      ParentFont = False
      TabOrder = 3
      ExplicitWidth = 739
    end
  end
  object pnlGumbi: TPanel
    Left = 0
    Top = 523
    Width = 745
    Height = 37
    Align = alBottom
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    DesignSize = (
      745
      37)
    object btnCancel: TBitBtn
      Left = 664
      Top = 6
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Zapri'
      Kind = bkCancel
      NumGlyphs = 2
      TabOrder = 0
    end
    object btnExcel_sum: TBitBtn
      Left = 6
      Top = 6
      Width = 130
      Height = 25
      Caption = 'Excel - sumarno'
      ImageIndex = 153
      Images = frmStylesRcp.IkoneRcp
      TabOrder = 1
      OnClick = btnExcel_sumClick
    end
    object btnExcel_dan: TBitBtn
      Left = 142
      Top = 6
      Width = 134
      Height = 25
      Caption = 'Excel - po dnevih'
      ImageIndex = 153
      Images = frmStylesRcp.IkoneRcp
      TabOrder = 2
      OnClick = btnExcel_danClick
    end
  end
  object sqlStat_ProstStor: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'SELECT SINT_GOSTI.TIP_PROSTOR_ID, TIP_PROSTOR.NAZIV as NAZIV_TIP' +
        'A,'
      '       SINT_GOSTI.BIVANJE_ID, STORITEV.NAZIV as NAZIV_STOR,'
      '       SINT_GOSTI.DATUM,'
      '       SUM(SINT_GOSTI.STEV_NOCITEV) as NOCITVE,'
      
        '       SUM(decode(SINT_GOSTI.DRZAVA_ID,1,SINT_GOSTI.STEV_NOCITEV' +
        ',0)) as NOCITVE_D,'
      
        '       SUM(decode(SINT_GOSTI.DRZAVA_ID,1,0,SINT_GOSTI.STEV_NOCIT' +
        'EV)) as NOCITVE_T,'
      '       SUM(SINT_GOSTI.STEV_PRIJAV) as GOSTI,'
      
        '       SUM(decode(SINT_GOSTI.DRZAVA_ID,1,SINT_GOSTI.STEV_PRIJAV,' +
        '0)) as GOSTI_D,'
      
        '       SUM(decode(SINT_GOSTI.DRZAVA_ID,1,0,SINT_GOSTI.STEV_PRIJA' +
        'V)) as GOSTI_T'
      'FROM SINT_GOSTI, TIP_PROSTOR, STORITEV'
      'WHERE SINT_GOSTI.OBRAT_ID=:Obrat AND'
      '      SINT_GOSTI.DATUM>=:OdDatum AND'
      '      SINT_GOSTI.DATUM<=:DoDatum AND'
      '      SINT_GOSTI.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AND'
      '      TIP_PROSTOR.VRSTA_PROSTORA = 0 AND'
      '      SINT_GOSTI.BIVANJE_ID = STORITEV.STORITEV_ID(+) and'
      '      STORITEV.VRSTA_STORITVE(+) = 3'
      'GROUP BY SINT_GOSTI.TIP_PROSTOR_ID,TIP_PROSTOR.NAZIV,'
      '         SINT_GOSTI.BIVANJE_ID,STORITEV.NAZIV,SINT_GOSTI.DATUM'
      
        'ORDER BY SINT_GOSTI.TIP_PROSTOR_ID,SINT_GOSTI.BIVANJE_ID, SINT_G' +
        'OSTI.DATUM'
      '')
    Left = 552
    Top = 40
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
        Value = 1001011
      end
      item
        Name = 'OdDatum'
        DataType = ftDateTime
        Value = 38412d
      end
      item
        Name = 'DoDatum'
        DataType = ftDateTime
        Value = 38503d
      end>
    object sqlStat_ProstStorNAZIV_TIPA: TStringField
      FieldName = 'NAZIV_TIPA'
      Size = 30
    end
    object sqlStat_ProstStorNAZIV_STOR: TStringField
      FieldName = 'NAZIV_STOR'
      Size = 30
    end
    object sqlStat_ProstStorDATUM: TDateTimeField
      FieldName = 'DATUM'
    end
    object sqlStat_ProstStorNOCITVE: TFloatField
      FieldName = 'NOCITVE'
    end
    object sqlStat_ProstStorNOCITVE_D: TFloatField
      FieldName = 'NOCITVE_D'
    end
    object sqlStat_ProstStorNOCITVE_T: TFloatField
      FieldName = 'NOCITVE_T'
    end
    object sqlStat_ProstStorGOSTI: TFloatField
      FieldName = 'GOSTI'
    end
    object sqlStat_ProstStorGOSTI_D: TFloatField
      FieldName = 'GOSTI_D'
    end
    object sqlStat_ProstStorGOSTI_T: TFloatField
      FieldName = 'GOSTI_T'
    end
    object sqlStat_ProstStorTIP_PROSTOR_ID: TFloatField
      FieldName = 'TIP_PROSTOR_ID'
    end
    object sqlStat_ProstStorBIVANJE_ID: TFloatField
      FieldName = 'BIVANJE_ID'
    end
  end
  object sqlExcel: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'SELECT A.DATUM, A.TIP_PROSTOR_ID, A.NAZIV_TIPA, A.BIVANJE_ID,A.N' +
        'AZIV_STOR,B.NOCITVE'
      'FROM '
      '('
      
        'SELECT DATUM, TIP_PROSTOR_ID, NAZIV_TIPA, BIVANJE_ID, NAZIV_STOR' +
        ' '
      'FROM '
      '('
      'SELECT DISTINCT DATUM FROM INVERTI WHERE TIP_PROSTOR_ID=1 '
      '   AND DATUM>=:OdDatum '
      '   AND DATUM<=:DoDatum'
      ') D,'
      '('#9'   '
      
        'SELECT DISTINCT SINT_GOSTI.TIP_PROSTOR_ID, TIP_PROSTOR.NAZIV as ' +
        'NAZIV_TIPA,'
      
        '                SINT_GOSTI.BIVANJE_ID, STORITEV.NAZIV as NAZIV_S' +
        'TOR'
      'FROM SINT_GOSTI, TIP_PROSTOR, STORITEV'
      'WHERE SINT_GOSTI.OBRAT_ID=:Obrat AND'
      '      SINT_GOSTI.DATUM>=:OdDatum AND'
      '      SINT_GOSTI.DATUM<=:DoDatum AND'
      '      SINT_GOSTI.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AND'
      '      TIP_PROSTOR.VRSTA_PROSTORA = 0 AND'
      '      SINT_GOSTI.BIVANJE_ID = STORITEV.STORITEV_ID(+) and'
      '      STORITEV.VRSTA_STORITVE(+) = 3 '
      ') S'
      ') A,'
      '('
      
        'SELECT TIP_PROSTOR_ID, NAZIV_TIPA, BIVANJE_ID, NAZIV_STOR, DATUM' +
        ', SUM(NOCITVE) NOCITVE'
      'FROM (    '
      
        'SELECT SINT_GOSTI.TIP_PROSTOR_ID, TIP_PROSTOR.NAZIV as NAZIV_TIP' +
        'A,'
      '       SINT_GOSTI.BIVANJE_ID, STORITEV.NAZIV as NAZIV_STOR,'
      '       SINT_GOSTI.DATUM,'
      '       SUM(SINT_GOSTI.STEV_NOCITEV) as NOCITVE,'
      
        '       SUM(decode(SINT_GOSTI.DRZAVA_ID,1,SINT_GOSTI.STEV_NOCITEV' +
        ',0)) as NOCITVE_D,'
      
        '       SUM(decode(SINT_GOSTI.DRZAVA_ID,1,0,SINT_GOSTI.STEV_NOCIT' +
        'EV)) as NOCITVE_T,'
      '       SUM(SINT_GOSTI.STEV_PRIJAV) as GOSTI,'
      
        '       SUM(decode(SINT_GOSTI.DRZAVA_ID,1,SINT_GOSTI.STEV_PRIJAV,' +
        '0)) as GOSTI_D,'
      
        '       SUM(decode(SINT_GOSTI.DRZAVA_ID,1,0,SINT_GOSTI.STEV_PRIJA' +
        'V)) as GOSTI_T'
      'FROM SINT_GOSTI, TIP_PROSTOR, STORITEV'
      'WHERE SINT_GOSTI.OBRAT_ID=:Obrat AND'
      '      SINT_GOSTI.DATUM>=:OdDatum AND'
      '      SINT_GOSTI.DATUM<=:DoDatum AND'
      '      SINT_GOSTI.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AND'
      '      TIP_PROSTOR.VRSTA_PROSTORA = 0 AND'
      '      SINT_GOSTI.BIVANJE_ID = STORITEV.STORITEV_ID(+) and'
      '      STORITEV.VRSTA_STORITVE(+) = 3 '
      'GROUP BY SINT_GOSTI.TIP_PROSTOR_ID,TIP_PROSTOR.NAZIV,'
      '         SINT_GOSTI.BIVANJE_ID,STORITEV.NAZIV,SINT_GOSTI.DATUM'
      ')'
      
        'GROUP BY TIP_PROSTOR_ID, NAZIV_TIPA, BIVANJE_ID, NAZIV_STOR, DAT' +
        'UM'
      ') B'
      'WHERE A.DATUM = B.DATUM(+)'
      '  AND A.BIVANJE_ID = B.BIVANJE_ID(+)'
      '  AND A.TIP_PROSTOR_ID = B.TIP_PROSTOR_ID(+)')
    Left = 500
    Top = 162
    ParamData = <
      item
        Name = 'OdDatum'
        DataType = ftDateTime
        Value = 38412d
      end
      item
        Name = 'DoDatum'
        DataType = ftDateTime
        Value = 38503d
      end
      item
        Name = 'Obrat'
        DataType = ftInteger
        Value = 1001011
      end
      item
        Name = 'OdDatum'
        DataType = ftDateTime
        Value = 38412d
      end
      item
        Name = 'DoDatum'
        DataType = ftDateTime
        Value = 38503d
      end
      item
        Name = 'Obrat'
        DataType = ftInteger
        Value = 1001011
      end
      item
        Name = 'OdDatum'
        DataType = ftDateTime
        Value = 38412d
      end
      item
        Name = 'DoDatum'
        DataType = ftDateTime
        Value = 38503d
      end>
    object sqlExcelDATUM: TDateTimeField
      FieldName = 'DATUM'
    end
    object sqlExcelTIP_PROSTOR_ID: TFloatField
      FieldName = 'TIP_PROSTOR_ID'
    end
    object sqlExcelNAZIV_TIPA: TStringField
      FieldName = 'NAZIV_TIPA'
      Size = 30
    end
    object sqlExcelBIVANJE_ID: TFloatField
      FieldName = 'BIVANJE_ID'
    end
    object sqlExcelNAZIV_STOR: TStringField
      FieldName = 'NAZIV_STOR'
      Size = 30
    end
    object sqlExcelNOCITVE: TFloatField
      FieldName = 'NOCITVE'
    end
  end
  object sqlExcel_osn: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'SELECT A.DATUM, A.TIP_PROSTOR_ID, A.NAZIV_TIPA, A.BIVANJE_ID,A.N' +
        'AZIV_STOR,B.NOCITVE'
      'FROM '
      '('
      
        'SELECT DATUM, TIP_PROSTOR_ID, NAZIV_TIPA, BIVANJE_ID, NAZIV_STOR' +
        ' '
      'FROM '
      '('
      'SELECT DISTINCT DATUM FROM INVERTI WHERE TIP_PROSTOR_ID=1 '
      '   AND DATUM>=:OdDatum '
      '   AND DATUM<=:DoDatum'
      ') D,'
      '('#9'   '
      
        'SELECT DISTINCT SINT_GOSTI.TIP_PROSTOR_ID, TIP_PROSTOR.NAZIV as ' +
        'NAZIV_TIPA,'
      
        '                SINT_GOSTI.BIVANJE_ID, STORITEV.NAZIV as NAZIV_S' +
        'TOR'
      'FROM SINT_GOSTI, TIP_PROSTOR, STORITEV'
      'WHERE SINT_GOSTI.OBRAT_ID=:Obrat AND'
      '      SINT_GOSTI.DATUM>=:OdDatum AND'
      '      SINT_GOSTI.DATUM<=:DoDatum AND'
      '      SINT_GOSTI.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AND'
      '      TIP_PROSTOR.VRSTA_PROSTORA = 0 AND'
      '      SINT_GOSTI.BIVANJE_ID = STORITEV.STORITEV_ID(+) and'
      '      STORITEV.VRSTA_STORITVE(+) = 3 '
      ') S'
      ') A,'
      '('
      
        'SELECT TIP_PROSTOR_ID, NAZIV_TIPA, BIVANJE_ID, NAZIV_STOR, DATUM' +
        ', SUM(NOCITVE) NOCITVE'
      'FROM (    '
      
        'SELECT SINT_GOSTI.TIP_PROSTOR_ID, TIP_PROSTOR.NAZIV as NAZIV_TIP' +
        'A,'
      '       SINT_GOSTI.BIVANJE_ID, STORITEV.NAZIV as NAZIV_STOR,'
      '       SINT_GOSTI.DATUM,'
      '       SUM(SINT_GOSTI.STEV_NOCITEV) as NOCITVE,'
      
        '       SUM(decode(SINT_GOSTI.DRZAVA_ID,1,SINT_GOSTI.STEV_NOCITEV' +
        ',0)) as NOCITVE_D,'
      
        '       SUM(decode(SINT_GOSTI.DRZAVA_ID,1,0,SINT_GOSTI.STEV_NOCIT' +
        'EV)) as NOCITVE_T,'
      '       SUM(SINT_GOSTI.STEV_PRIJAV) as GOSTI,'
      
        '       SUM(decode(SINT_GOSTI.DRZAVA_ID,1,SINT_GOSTI.STEV_PRIJAV,' +
        '0)) as GOSTI_D,'
      
        '       SUM(decode(SINT_GOSTI.DRZAVA_ID,1,0,SINT_GOSTI.STEV_PRIJA' +
        'V)) as GOSTI_T'
      'FROM SINT_GOSTI, TIP_PROSTOR, STORITEV'
      'WHERE SINT_GOSTI.OBRAT_ID=:Obrat AND'
      '      SINT_GOSTI.DATUM>=:OdDatum AND'
      '      SINT_GOSTI.DATUM<=:DoDatum AND'
      '      SINT_GOSTI.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AND'
      '      TIP_PROSTOR.VRSTA_PROSTORA = 0 AND'
      '      SINT_GOSTI.BIVANJE_ID = STORITEV.STORITEV_ID(+) and'
      '      STORITEV.VRSTA_STORITVE(+) = 3 '
      'GROUP BY SINT_GOSTI.TIP_PROSTOR_ID,TIP_PROSTOR.NAZIV,'
      '         SINT_GOSTI.BIVANJE_ID,STORITEV.NAZIV,SINT_GOSTI.DATUM'
      ')'
      
        'GROUP BY TIP_PROSTOR_ID, NAZIV_TIPA, BIVANJE_ID, NAZIV_STOR, DAT' +
        'UM'
      ') B'
      'WHERE A.DATUM = B.DATUM(+)'
      '  AND A.BIVANJE_ID = B.BIVANJE_ID(+)'
      '  AND A.TIP_PROSTOR_ID = B.TIP_PROSTOR_ID(+)')
    Left = 566
    Top = 162
    ParamData = <
      item
        Name = 'OdDatum'
        DataType = ftDateTime
        Value = 38412d
      end
      item
        Name = 'DoDatum'
        DataType = ftDateTime
        Value = 38503d
      end
      item
        Name = 'Obrat'
        DataType = ftInteger
        Value = 1001011
      end
      item
        Name = 'OdDatum'
        DataType = ftDateTime
        Value = 38412d
      end
      item
        Name = 'DoDatum'
        DataType = ftDateTime
        Value = 38503d
      end
      item
        Name = 'Obrat'
        DataType = ftInteger
        Value = 1001011
      end
      item
        Name = 'OdDatum'
        DataType = ftDateTime
        Value = 38412d
      end
      item
        Name = 'DoDatum'
        DataType = ftDateTime
        Value = 38503d
      end>
  end
end
