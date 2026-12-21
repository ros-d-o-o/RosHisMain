object frmAnalizaProdSob: TfrmAnalizaProdSob
  Left = 276
  Top = 24
  Caption = 'Analiza prodanih sob'
  ClientHeight = 426
  ClientWidth = 846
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
    Top = 407
    Width = 846
    Height = 19
    Panels = <>
    ExplicitTop = 406
    ExplicitWidth = 842
  end
  object pnlGlava: TPanel
    Left = 0
    Top = 0
    Width = 846
    Height = 153
    Align = alTop
    TabOrder = 0
    ExplicitWidth = 842
    object Label2: TLabel
      Left = 37
      Top = 39
      Width = 37
      Height = 16
      Caption = 'Obrat:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label3: TLabel
      Left = 5
      Top = 98
      Width = 68
      Height = 16
      Caption = 'Od datuma:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label4: TLabel
      Left = 199
      Top = 100
      Width = 67
      Height = 16
      Caption = 'Do datuma:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label5: TLabel
      Left = 215
      Top = 69
      Width = 51
      Height = 16
      Caption = 'Do sobe:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label6: TLabel
      Left = 20
      Top = 70
      Width = 52
      Height = 16
      Caption = 'Od sobe:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object EditObrat: TEdit
      Left = 78
      Top = 36
      Width = 299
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
    object EditDatumDo: TMaskEdit
      Left = 272
      Top = 96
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
      TabOrder = 4
      Text = '  .  .    '
      OnExit = EditDatumExit
    end
    object EditDatumOd: TMaskEdit
      Left = 78
      Top = 96
      Width = 107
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
      TabOrder = 3
      Text = '  .  .    '
      OnExit = EditDatumExit
    end
    object edtDoSobe: TEdit
      Left = 272
      Top = 66
      Width = 105
      Height = 24
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 2
      Text = 'edtDoSobe'
      OnExit = EditDatumExit
    end
    object edtOdSobe: TEdit
      Left = 78
      Top = 66
      Width = 107
      Height = 24
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      Text = 'edtOdSobe'
      OnExit = EditDatumExit
    end
    object cbSobe: TCheckBox
      Left = 66
      Top = 126
      Width = 119
      Height = 17
      TabStop = False
      Alignment = taLeftJustify
      Caption = 'Prika'#382'i po sobah'
      Checked = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      State = cbChecked
      TabOrder = 5
    end
    object cbDnevi: TCheckBox
      Left = 253
      Top = 126
      Width = 124
      Height = 17
      TabStop = False
      Alignment = taLeftJustify
      Caption = 'Prika'#382'i po dnevih'
      Checked = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      State = cbChecked
      TabOrder = 6
    end
    object Panel3: TPanel
      Left = 1
      Top = 1
      Width = 844
      Height = 30
      Align = alTop
      Caption = 'Analiza '#353'tevila prodanih sob'
      Color = 12477460
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentBackground = False
      ParentFont = False
      TabOrder = 7
      ExplicitWidth = 840
    end
  end
  object pnlGumbi: TPanel
    Left = 0
    Top = 370
    Width = 846
    Height = 37
    Align = alBottom
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 1
    ExplicitTop = 364
    DesignSize = (
      846
      37)
    object btnCancel: TBitBtn
      Left = 764
      Top = 6
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Zapri'
      Kind = bkCancel
      NumGlyphs = 2
      TabOrder = 1
    end
    object btnTiskaj_S: TBitBtn
      Left = 86
      Top = 6
      Width = 75
      Height = 25
      Caption = 'Tiskaj'
      ImageIndex = 271
      Images = frmStylesRcp.IkoneRcp
      NumGlyphs = 2
      TabOrder = 0
      OnClick = btnTiskaj_SClick
    end
    object BitBtn1: TBitBtn
      Left = 5
      Top = 6
      Width = 75
      Height = 25
      Caption = 'Excel'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ImageIndex = 153
      Images = frmStylesRcp.IkoneRcp
      ParentFont = False
      TabOrder = 2
      OnClick = BitBtn1Click
    end
  end
  object pnlSkupaj: TPanel
    Left = 0
    Top = 314
    Width = 846
    Height = 56
    Align = alBottom
    TabOrder = 3
    ExplicitTop = 307
    ExplicitWidth = 842
    object Label11: TLabel
      Left = 352
      Top = 10
      Width = 37
      Height = 16
      Caption = 'Odhod'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label12: TLabel
      Left = 424
      Top = 10
      Width = 67
      Height = 16
      Caption = 'Novo stanje'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label8: TLabel
      Left = 275
      Top = 10
      Width = 36
      Height = 16
      Caption = 'Prihod'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label9: TLabel
      Left = 651
      Top = 10
      Width = 107
      Height = 16
      Caption = '% zasedenosti sob'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label10: TLabel
      Left = 500
      Top = 10
      Width = 48
      Height = 16
      Caption = #268'i'#353#269'enje'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label13: TLabel
      Left = 576
      Top = 10
      Width = 47
      Height = 16
      Caption = 'Prodano'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label7: TLabel
      Left = 216
      Top = 30
      Width = 53
      Height = 16
      Caption = 'SKUPAJ:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object O_sob: TEdit
      Left = 351
      Top = 28
      Width = 50
      Height = 24
      TabStop = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 0
      Text = '0'
    end
    object S_sob: TEdit
      Left = 424
      Top = 28
      Width = 50
      Height = 24
      TabStop = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 1
      Text = '0'
    end
    object P_sob: TEdit
      Left = 275
      Top = 28
      Width = 50
      Height = 24
      TabStop = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 2
      Text = '0'
    end
    object ZasedS: TEdit
      Left = 651
      Top = 28
      Width = 50
      Height = 24
      TabStop = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 3
      Text = '0'
    end
    object C_sob: TEdit
      Left = 500
      Top = 28
      Width = 50
      Height = 24
      TabStop = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 4
      Text = '0'
    end
    object PR_sob: TEdit
      Left = 576
      Top = 28
      Width = 50
      Height = 24
      TabStop = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 5
      Text = '0'
    end
  end
  object grdAnaliza: TwwDBGrid
    Left = 0
    Top = 153
    Width = 846
    Height = 161
    Selected.Strings = (
      'DATUM'#9'15'#9'Datum'#9'F'
      'PROSTOR_ID'#9'10'#9'Soba'#9'F'
      'S_SOB'#9'10'#9'Stanje'#9'F'
      'P_SOB'#9'10'#9'Prihodi'#9'F'
      'O_SOB'#9'10'#9'Odhodi'#9'F'
      'ZAS_SOB'#9'10'#9'Novo stanje'#9'F'
      'CISCENJE'#9'10'#9#268'i'#353#269'enje'#9'F'
      'PRODANO'#9'10'#9'Prodano'#9'F')
    IniAttributes.Delimiter = ';;'
    IniAttributes.UnicodeIniFile = False
    TitleColor = clBtnFace
    FixedCols = 0
    ShowHorzScrollBar = True
    Align = alClient
    BorderStyle = bsNone
    DataSource = dsAnaliza
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 4
    TitleAlignment = taLeftJustify
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -13
    TitleFont.Name = 'Tahoma'
    TitleFont.Style = []
    TitleLines = 1
    TitleButtons = False
    OnEnter = grdAnalizaEnter
    ExplicitWidth = 842
    ExplicitHeight = 154
  end
  object sqlAnaliza: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select DATUM, PROSTOR_ID,'
      '       sum(S_SOB) as S_SOB,'
      '       sum(P_SOB) as P_SOB,'
      '       sum(O_SOB) as O_SOB,'
      '       sum(ZAS_SOB) as ZAS_SOB,'
      '       decode(sum(O_SOB),0,sum(S_SOB),sum(O_SOB)) as CISCENJE,'
      '       greatest(sum(PROD),sum(P_SOB)) as PRODANO'
      'from ('
      
        '      select DATUM.DATUM, PREMESTITEV.OBRAT_ID, PREMESTITEV.PROS' +
        'TOR_ID,'
      '             0 as S_SOB,'
      
        '             DECODE(count(decode(DATUM.DATUM - TRUNC (PRIJAVA.DA' +
        'T_PRI), 0, PREMESTITEV.PROSTOR_ID, NULL )),0,0,1) as P_SOB,'
      
        '             DECODE(count(decode(DATUM.DATUM - trunc(PRIJAVA.DAT' +
        'UM_ODHODA), 0, PREMESTITEV.PROSTOR_ID, NULL )),0,0,1) as O_SOB,'
      
        '             DECODE(count(decode(DATUM.DATUM - PRIJAVA.DAT_ODH, ' +
        '0,'
      #9#9#9'       NULL,'
      
        '                   decode(DATUM.DATUM - trunc(PRIJAVA.DATUM_ODHO' +
        'DA),0,null,PREMESTITEV.PROSTOR_ID) )),0,0,1) as ZAS_SOB,'
      
        '             DECODE(count(decode(DATUM.DATUM - PRIJAVA.DAT_ODH, ' +
        '0,'
      #9#9#9'       NULL,'
      
        '                   decode(DATUM.DATUM - trunc(PRIJAVA.DAT_ODH),0' +
        ',null,PREMESTITEV.PROSTOR_ID) )),0,0,1) as PROD'
      '           from DATUM,PREMESTITEV,PRIJAVA'
      '          where PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID'
      '            and (   (    PREMESTITEV.STATUS = '#39'N'#39
      
        '                     and (DATUM.DATUM between TRUNC (PREMESTITEV' +
        '.DAT_ZAC)'
      
        '                                 and PREMESTITEV.DAT_KON - 1  ) ' +
        ' )'
      '                 or (    PREMESTITEV.STATUS = '#39'B'#39
      
        '                     and (DATUM.DATUM between   TRUNC (PREMESTIT' +
        'EV.DAT_ZAC) + 1'
      '                                 and PREMESTITEV.DAT_KON  )  )'
      '                 or (    PREMESTITEV.STATUS = '#39'A'#39
      
        '                     and (DATUM.DATUM between TRUNC (PREMESTITEV' +
        '.DAT_ZAC)'
      
        '                                 and least(PREMESTITEV.DAT_KON,t' +
        'runc(PRIJAVA.DATUM_ODHODA))  )  )  )'
      '            and PREMESTITEV.DAT_KON >= :DatOd'
      '            and TRUNC (PREMESTITEV.DAT_ZAC) <= :DatDo'
      '            and PREMESTITEV.PRIJAVLJEN IN ('#39'N'#39', '#39'D'#39')'
      '            and PREMESTITEV.VRSTA_PROSTORA = 0'
      '            and PREMESTITEV.VRSTA_STORITVE = 3'
      '            and (PREMESTITEV.OBRAT_ID = :Obrat or :Obrat = 0)'
      
        '            and PREMESTITEV.PROSTOR_ID between :SobaOd and :Soba' +
        'Do'
      '            and DATUM.DATUM >= :DatOd'
      '            and DATUM.DATUM <= :DatDo'
      
        'group by DATUM.DATUM, PREMESTITEV.OBRAT_ID, PREMESTITEV.PROSTOR_' +
        'ID'
      'union all'
      
        '    select DATUM.DATUM+1 DATUM, PREMESTITEV.OBRAT_ID, PREMESTITE' +
        'V.PROSTOR_ID,'
      
        '           DECODE(count(distinct decode(DATUM.DATUM - trunc(PRIJ' +
        'AVA.DATUM_ODHODA), 0, NULL, PREMESTITEV.PROSTOR_ID)),0,0,1) as S' +
        '_SOB,'
      '           0.0 as P_SOB,'
      '           0.0 as O_SOB,'
      '           0.0 as ZAS_SOB,'
      '           0.0 PROD'
      '      from DATUM,PREMESTITEV,PRIJAVA'
      '     where PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID'
      '       and (   (    PREMESTITEV.STATUS = '#39'N'#39
      
        '                and (DATUM.DATUM between TRUNC (PREMESTITEV.DAT_' +
        'ZAC)'
      '                            and PREMESTITEV.DAT_KON - 1  )  )'
      '            or (    PREMESTITEV.STATUS = '#39'B'#39
      
        '                and (DATUM.DATUM between   TRUNC (PREMESTITEV.DA' +
        'T_ZAC) + 1'
      '                            and PREMESTITEV.DAT_KON  )  )'
      '            or (    PREMESTITEV.STATUS = '#39'A'#39
      
        '                and (DATUM.DATUM between TRUNC (PREMESTITEV.DAT_' +
        'ZAC)'
      
        '                            and least(PREMESTITEV.DAT_KON,trunc(' +
        'PRIJAVA.DATUM_ODHODA))  )  )  )'
      '       and PREMESTITEV.DAT_KON >= :DatOd_1'
      '       and TRUNC (PREMESTITEV.DAT_ZAC) <= :DatDo_1'
      '       and PREMESTITEV.PRIJAVLJEN IN ('#39'N'#39', '#39'D'#39')'
      '       and PREMESTITEV.VRSTA_PROSTORA = 0'
      '       and PREMESTITEV.VRSTA_STORITVE = 3'
      '       and (PREMESTITEV.OBRAT_ID = :Obrat or :Obrat = 0)'
      '       and PREMESTITEV.PROSTOR_ID between :SobaOd and :SobaDo'
      '       and DATUM.DATUM >= :DatOd_1'
      '       and DATUM.DATUM <= :DatDo_1'
      
        '   group by DATUM.DATUM, PREMESTITEV.OBRAT_ID, PREMESTITEV.PROST' +
        'OR_ID'
      
        '   having count(distinct decode(DATUM.DATUM - trunc(PRIJAVA.DATU' +
        'M_ODHODA), 0, NULL, PREMESTITEV.PROSTOR_ID)) <> 0'
      ')'
      'group by DATUM, PROSTOR_ID'
      '')
    Left = 510
    Top = 84
    ParamData = <
      item
        Name = 'DatOd'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 40630d
      end
      item
        Name = 'DatDo'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 40632d
      end
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1001011
      end
      item
        Name = 'SobaOd'
        DataType = ftInteger
        ParamType = ptInput
        Value = 999999
      end
      item
        Name = 'SobaDo'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end
      item
        Name = 'DatOd_1'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 40629d
      end
      item
        Name = 'DatDo_1'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 40631d
      end>
    object sqlAnalizaDATUM: TDateTimeField
      DisplayLabel = 'Datum'
      DisplayWidth = 15
      FieldName = 'DATUM'
    end
    object sqlAnalizaPROSTOR_ID: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Soba'
      DisplayWidth = 10
      FieldName = 'PROSTOR_ID'
    end
    object sqlAnalizaS_SOB: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Stanje'
      DisplayWidth = 10
      FieldName = 'S_SOB'
    end
    object sqlAnalizaP_SOB: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Prihodi'
      DisplayWidth = 10
      FieldName = 'P_SOB'
    end
    object sqlAnalizaO_SOB: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Odhodi'
      DisplayWidth = 10
      FieldName = 'O_SOB'
    end
    object sqlAnalizaZAS_SOB: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Novo stanje'
      DisplayWidth = 10
      FieldName = 'ZAS_SOB'
    end
    object sqlAnalizaCISCENJE: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = #268'i'#353#269'enje'
      DisplayWidth = 10
      FieldName = 'CISCENJE'
    end
    object sqlAnalizaPRODANO: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Prodano'
      DisplayWidth = 10
      FieldName = 'PRODANO'
    end
  end
  object dsAnaliza: TwwDataSource
    DataSet = sqlAnaliza
    Left = 570
    Top = 86
  end
  object sqlOsn: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select DATUM, PROSTOR_ID,'
      '       sum(S_SOB) as S_SOB,'
      '       sum(P_SOB) as P_SOB,'
      '       sum(O_SOB) as O_SOB,'
      '       sum(ZAS_SOB) as ZAS_SOB,'
      '       decode(sum(O_SOB),0,sum(S_SOB),sum(O_SOB)) as CISCENJE,'
      '       greatest(sum(PROD),sum(P_SOB)) as PRODANO'
      'from ('
      'with tmp as ('
      
        'select DATUM.DATUM, PREMESTITEV.OBRAT_ID, PREMESTITEV.PROSTOR_ID' +
        ','
      '             0 as S_SOB,'
      
        '             DECODE(count(decode(DATUM.DATUM - TRUNC (PRIJAVA.DA' +
        'T_PRI), 0, PREMESTITEV.PROSTOR_ID, NULL )),0,0,1) as P_SOB,'
      
        '             DECODE(count(decode(DATUM.DATUM - trunc(PRIJAVA.DAT' +
        'UM_ODHODA), 0, PREMESTITEV.PROSTOR_ID, NULL )),0,0,1) as O_SOB,'
      
        '             DECODE(count(decode(DATUM.DATUM - PRIJAVA.DAT_ODH, ' +
        '0,'
      '                   NULL,'
      
        '                   decode(DATUM.DATUM - trunc(PRIJAVA.DATUM_ODHO' +
        'DA),0,null,PREMESTITEV.PROSTOR_ID) )),0,0,1) as ZAS_SOB,'
      
        '             DECODE(count(decode(DATUM.DATUM - PRIJAVA.DAT_ODH, ' +
        '0,'
      '                   NULL,'
      
        '                   decode(DATUM.DATUM - trunc(PRIJAVA.DAT_ODH),0' +
        ',null,PREMESTITEV.PROSTOR_ID) )),0,0,1) as PROD,'
      
        '             PRIJAVA.DAT_PRI, PRIJAVA.DATUM_PRIHODA, PRIJAVA.DAT' +
        '_ODH, PRIJAVA.DATUM_ODHODA, prijava.PRIJAVA_ID'
      '           from DATUM,PREMESTITEV,PRIJAVA'
      '          where PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID'
      '            and (   (    PREMESTITEV.STATUS = '#39'N'#39
      
        '                     and (DATUM.DATUM between TRUNC (PREMESTITEV' +
        '.DAT_ZAC)'
      
        '                                 and PREMESTITEV.DAT_KON - 1  ) ' +
        ' )'
      '                 or (    PREMESTITEV.STATUS = '#39'B'#39
      
        '                     and (DATUM.DATUM between   TRUNC (PREMESTIT' +
        'EV.DAT_ZAC) + 1'
      '                                 and PREMESTITEV.DAT_KON  )  )'
      '                 or (    PREMESTITEV.STATUS = '#39'A'#39
      
        '                     and (DATUM.DATUM between TRUNC (PREMESTITEV' +
        '.DAT_ZAC)'
      
        '                                 and least(PREMESTITEV.DAT_KON,t' +
        'runc(PRIJAVA.DATUM_ODHODA))  )  )  )'
      '            and PREMESTITEV.DAT_KON >= :DatOd'
      '            and TRUNC (PREMESTITEV.DAT_ZAC) <= :DatDo'
      '            and PREMESTITEV.PRIJAVLJEN IN ('#39'N'#39', '#39'D'#39')'
      '            and PREMESTITEV.VRSTA_PROSTORA = 0'
      '            and PREMESTITEV.VRSTA_STORITVE = 3'
      '            and (PREMESTITEV.OBRAT_ID = :Obrat or :Obrat = 0)'
      
        '            and PREMESTITEV.PROSTOR_ID between :SobaOd and :Soba' +
        'Do'
      '            and DATUM.DATUM >= :DatOd'
      '            and DATUM.DATUM <= :DatDo'
      
        'group by DATUM.DATUM, PREMESTITEV.OBRAT_ID, PREMESTITEV.PROSTOR_' +
        'ID'
      
        '       ,PRIJAVA.DAT_PRI, PRIJAVA.DATUM_PRIHODA, PRIJAVA.DAT_ODH,' +
        ' PRIJAVA.DATUM_ODHODA, prijava.PRIJAVA_ID'
      ')'
      
        'select datum, obrat_id,prostor_id,sum(s_sob) s_sob,sum(p_sob) p_' +
        'sob,sum(o_sob) o_sob,sum(zas_sob) zas_sob,sum(prod) prod'
      'from ('
      'select'
      
        '  datum, obrat_id,prostor_id,s_sob,sum(p_sob) p_sob,sum(o_sob) o' +
        '_sob,zas_sob,prod,datum_2'
      'from ('
      ' select distinct'
      
        '  tmp1.datum, tmp1.obrat_id,tmp1.prostor_id,tmp1.s_sob,tmp1.p_so' +
        'b,tmp1.o_sob,tmp1.zas_sob,tmp1.prod,tmp2.datum datum_2'
      'from tmp tmp1'
      '  left outer join tmp tmp2'
      '    on tmp1.datum = tmp2.datum'
      '    and tmp1.obrat_id = tmp2.obrat_id'
      '    and tmp1.prostor_id = tmp2.prostor_id'
      '    and tmp1.prijava_id <> tmp2.prijava_id'
      '    and tmp2.dat_pri between tmp1.dat_pri and tmp1.dat_odh'
      
        '    and tmp2.datum_prihoda not between tmp1.dat_pri and tmp1.dat' +
        'um_odhoda'
      ')'
      'group by datum, obrat_id,prostor_id,s_sob,zas_sob,prod,datum_2'
      ') group by datum, obrat_id,prostor_id'
      'union all'
      
        '    select DATUM.DATUM+1 DATUM, PREMESTITEV.OBRAT_ID, PREMESTITE' +
        'V.PROSTOR_ID,'
      
        '           DECODE(count(distinct decode(DATUM.DATUM - trunc(PRIJ' +
        'AVA.DATUM_ODHODA), 0, NULL, PREMESTITEV.PROSTOR_ID)),0,0,1) as S' +
        '_SOB,'
      '           0.0 as P_SOB,'
      '           0.0 as O_SOB,'
      '           0.0 as ZAS_SOB,'
      '           0.0 PROD'
      '      from DATUM,PREMESTITEV,PRIJAVA'
      '     where PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID'
      '       and (   (    PREMESTITEV.STATUS = '#39'N'#39
      
        '                and (DATUM.DATUM between TRUNC (PREMESTITEV.DAT_' +
        'ZAC)'
      '                            and PREMESTITEV.DAT_KON - 1  )  )'
      '            or (    PREMESTITEV.STATUS = '#39'B'#39
      
        '                and (DATUM.DATUM between   TRUNC (PREMESTITEV.DA' +
        'T_ZAC) + 1'
      '                            and PREMESTITEV.DAT_KON  )  )'
      '            or (    PREMESTITEV.STATUS = '#39'A'#39
      
        '                and (DATUM.DATUM between TRUNC (PREMESTITEV.DAT_' +
        'ZAC)'
      
        '                            and least(PREMESTITEV.DAT_KON,trunc(' +
        'PRIJAVA.DATUM_ODHODA))  )  )  )'
      '       and PREMESTITEV.DAT_KON >= :DatOd_1'
      '       and TRUNC (PREMESTITEV.DAT_ZAC) <= :DatDo_1'
      '       and PREMESTITEV.PRIJAVLJEN IN ('#39'N'#39', '#39'D'#39')'
      '       and PREMESTITEV.VRSTA_PROSTORA = 0'
      '       and PREMESTITEV.VRSTA_STORITVE = 3'
      '       and (PREMESTITEV.OBRAT_ID = :Obrat or :Obrat = 0)'
      '       and PREMESTITEV.PROSTOR_ID between :SobaOd and :SobaDo'
      '       and DATUM.DATUM >= :DatOd_1'
      '       and DATUM.DATUM <= :DatDo_1'
      
        '   group by DATUM.DATUM, PREMESTITEV.OBRAT_ID, PREMESTITEV.PROST' +
        'OR_ID'
      
        '   having count(distinct decode(DATUM.DATUM - trunc(PRIJAVA.DATU' +
        'M_ODHODA), 0, NULL, PREMESTITEV.PROSTOR_ID)) <> 0'
      ')'
      'group by DATUM, PROSTOR_ID'
      '')
    Left = 650
    Top = 82
    ParamData = <
      item
        Name = 'DatOd'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 40630d
      end
      item
        Name = 'DatDo'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 40632d
      end
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1001011
      end
      item
        Name = 'SobaOd'
        ParamType = ptInput
      end
      item
        Name = 'SobaDo'
        ParamType = ptInput
      end
      item
        Name = 'DatOd_1'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 40629d
      end
      item
        Name = 'DatDo_1'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 40631d
      end>
  end
  object sqlOsnMS: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select DATUM, PROSTOR_ID,'
      '       sum(S_SOB) as S_SOB,'
      '       sum(P_SOB) as P_SOB,'
      '       sum(O_SOB) as O_SOB,'
      '       sum(ZAS_SOB) as ZAS_SOB,'
      '       decode(sum(O_SOB),0,sum(S_SOB),sum(O_SOB)) as CISCENJE,'
      '       greatest(sum(PROD),sum(P_SOB)) as PRODANO'
      'from ('
      
        '      select DATUM.DATUM, PREMESTITEV.OBRAT_ID, PREMESTITEV.PROS' +
        'TOR_ID,'
      '             0 as S_SOB,'
      
        '             DECODE(count(decode(DATUM.DATUM - TRUNC (PRIJAVA.DA' +
        'T_PRI), 0, PREMESTITEV.PROSTOR_ID, NULL )),0,0,1) as P_SOB,'
      
        '             DECODE(count(decode(DATUM.DATUM - trunc(PRIJAVA.DAT' +
        'UM_ODHODA), 0, PREMESTITEV.PROSTOR_ID, NULL )),0,0,1) as O_SOB,'
      
        '             DECODE(count(decode(DATUM.DATUM - PRIJAVA.DAT_ODH, ' +
        '0,'
      #9#9#9'       NULL,'
      
        '                   decode(DATUM.DATUM - trunc(PRIJAVA.DATUM_ODHO' +
        'DA),0,null,PREMESTITEV.PROSTOR_ID) )),0,0,1) as ZAS_SOB,'
      
        '             DECODE(count(decode(DATUM.DATUM - PRIJAVA.DAT_ODH, ' +
        '0,'
      #9#9#9'       NULL,'
      
        '                   decode(DATUM.DATUM - trunc(PRIJAVA.DAT_ODH),0' +
        ',null,PREMESTITEV.PROSTOR_ID) )),0,0,1) as PROD'
      '           from DATUM,PREMESTITEV,PRIJAVA'
      '          where PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID'
      '            and (   (    PREMESTITEV.STATUS = '#39'N'#39
      
        '                     and (DATUM.DATUM between TRUNC (PREMESTITEV' +
        '.DAT_ZAC)'
      
        '                                 and PREMESTITEV.DAT_KON - 1  ) ' +
        ' )'
      '                 or (    PREMESTITEV.STATUS = '#39'B'#39
      
        '                     and (DATUM.DATUM between   TRUNC (PREMESTIT' +
        'EV.DAT_ZAC) + 1'
      '                                 and PREMESTITEV.DAT_KON  )  )'
      '                 or (    PREMESTITEV.STATUS = '#39'A'#39
      
        '                     and (DATUM.DATUM between TRUNC (PREMESTITEV' +
        '.DAT_ZAC)'
      
        '                                 and least(PREMESTITEV.DAT_KON,t' +
        'runc(PRIJAVA.DATUM_ODHODA))  )  )  )'
      '            and PREMESTITEV.DAT_KON >= :DatOd'
      '            and TRUNC (PREMESTITEV.DAT_ZAC) <= :DatDo'
      '            and PREMESTITEV.PRIJAVLJEN IN ('#39'N'#39', '#39'D'#39')'
      '            and PREMESTITEV.VRSTA_PROSTORA = 0'
      '            and PREMESTITEV.VRSTA_STORITVE = 3'
      '            and (PREMESTITEV.OBRAT_ID = :Obrat or :Obrat = 0)'
      
        '            and PREMESTITEV.PROSTOR_ID between :SobaOd and :Soba' +
        'Do'
      '            and DATUM.DATUM >= :DatOd'
      '            and DATUM.DATUM <= :DatDo'
      
        'group by DATUM.DATUM, PREMESTITEV.OBRAT_ID, PREMESTITEV.PROSTOR_' +
        'ID'
      'union all'
      
        '    select DATUM.DATUM+1 DATUM, PREMESTITEV.OBRAT_ID, PREMESTITE' +
        'V.PROSTOR_ID,'
      
        '           DECODE(count(distinct decode(DATUM.DATUM - trunc(PRIJ' +
        'AVA.DATUM_ODHODA), 0, NULL, PREMESTITEV.PROSTOR_ID)),0,0,1) as S' +
        '_SOB,'
      '           0.0 as P_SOB,'
      '           0.0 as O_SOB,'
      '           0.0 as ZAS_SOB,'
      '           0.0 PROD'
      '      from DATUM,PREMESTITEV,PRIJAVA'
      '     where PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID'
      '       and (   (    PREMESTITEV.STATUS = '#39'N'#39
      
        '                and (DATUM.DATUM between TRUNC (PREMESTITEV.DAT_' +
        'ZAC)'
      '                            and PREMESTITEV.DAT_KON - 1  )  )'
      '            or (    PREMESTITEV.STATUS = '#39'B'#39
      
        '                and (DATUM.DATUM between   TRUNC (PREMESTITEV.DA' +
        'T_ZAC) + 1'
      '                            and PREMESTITEV.DAT_KON  )  )'
      '            or (    PREMESTITEV.STATUS = '#39'A'#39
      
        '                and (DATUM.DATUM between TRUNC (PREMESTITEV.DAT_' +
        'ZAC)'
      
        '                            and least(PREMESTITEV.DAT_KON,trunc(' +
        'PRIJAVA.DATUM_ODHODA))  )  )  )'
      '       and PREMESTITEV.DAT_KON >= :DatOd_1'
      '       and TRUNC (PREMESTITEV.DAT_ZAC) <= :DatDo_1'
      '       and PREMESTITEV.PRIJAVLJEN IN ('#39'N'#39', '#39'D'#39')'
      '       and PREMESTITEV.VRSTA_PROSTORA = 0'
      '       and PREMESTITEV.VRSTA_STORITVE = 3'
      '       and (PREMESTITEV.OBRAT_ID = :Obrat or :Obrat = 0)'
      '       and PREMESTITEV.PROSTOR_ID between :SobaOd and :SobaDo'
      '       and DATUM.DATUM >= :DatOd_1'
      '       and DATUM.DATUM <= :DatDo_1'
      
        '   group by DATUM.DATUM, PREMESTITEV.OBRAT_ID, PREMESTITEV.PROST' +
        'OR_ID'
      
        '   having count(distinct decode(DATUM.DATUM - trunc(PRIJAVA.DATU' +
        'M_ODHODA), 0, NULL, PREMESTITEV.PROSTOR_ID)) <> 0'
      ')'
      'group by DATUM, PROSTOR_ID'
      '')
    Left = 720
    Top = 84
    ParamData = <
      item
        Name = 'DatOd'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 40630d
      end
      item
        Name = 'DatDo'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 40632d
      end
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1001011
      end
      item
        Name = 'SobaOd'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'SobaDo'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DatOd_1'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 40629d
      end
      item
        Name = 'DatDo_1'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 40631d
      end>
  end
end
