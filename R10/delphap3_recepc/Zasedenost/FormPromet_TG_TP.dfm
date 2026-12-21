object frmPromet_TG_TP: TfrmPromet_TG_TP
  Left = 231
  Top = 263
  Width = 1036
  Height = 460
  Caption = 'frmPromet_TG_TP'
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poScreenCenter
  WindowState = wsMaximized
  PixelsPerInch = 96
  TextHeight = 13
  object Label6: TLabel
    Left = 24
    Top = 112
    Width = 60
    Height = 13
    Caption = 'Od kreditorja'
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 414
    Width = 1028
    Height = 19
    Panels = <>
    SimplePanel = False
  end
  object pnlGumbi: TPanel
    Left = 0
    Top = 371
    Width = 1028
    Height = 43
    Align = alBottom
    TabOrder = 3
    object btnCancel: TBitBtn
      Left = 440
      Top = 8
      Width = 75
      Height = 25
      TabOrder = 0
      Kind = bkCancel
    end
    object btnTiskaj: TBitBtn
      Left = 312
      Top = 8
      Width = 75
      Height = 25
      Caption = '&Tiskaj'
      TabOrder = 1
      OnClick = btnTiskajClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000010000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00300000000000
        00033FFFFFFFFFFFFFFF0888888888888880777777777777777F088888888888
        8880777777777777777F0000000000000000FFFFFFFFFFFFFFFF0F8F8F8F8F8F
        8F80777777777777777F08F8F8F8F8F8F9F0777777777777777F0F8F8F8F8F8F
        8F807777777777777F7F0000000000000000777777777777777F3330FFFFFFFF
        03333337F3FFFF3F7F333330F0000F0F03333337F77773737F333330FFFFFFFF
        03333337F3FF3FFF7F333330F00F000003333337F773777773333330FFFF0FF0
        33333337F3FF7F3733333330F08F0F0333333337F7737F7333333330FFFF0033
        33333337FFFF7733333333300000033333333337777773333333}
      NumGlyphs = 2
    end
    object BitBtn1: TBitBtn
      Left = 218
      Top = 8
      Width = 75
      Height = 25
      Caption = 'Excel'
      TabOrder = 2
      OnClick = BitBtn1Click
      Glyph.Data = {
        F6000000424DF600000000000000760000002800000010000000100000000100
        0400000000008000000000000000000000001000000010000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777777777777
        77777777777777700000000000000006666008888888806EEF0770E6666606EE
        F077770E66606EEF06077770E606EEF000077777006EEF077777777706EEF007
        777777706EEF068077777706EEF0E6680777706EEF070E6680770FFFF07770EE
        EE07000007777700000777777777777777777777777777777777}
    end
  end
  object pnlGlava: TPanel
    Left = 0
    Top = 0
    Width = 1028
    Height = 127
    Align = alTop
    TabOrder = 0
    object Label1: TLabel
      Left = 320
      Top = 8
      Width = 259
      Height = 13
      Caption = 'PROMET  TIPI GOSTOV - TIPI PROGRAMOV'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label4: TLabel
      Left = 17
      Top = 66
      Width = 52
      Height = 13
      Caption = 'Od datuma'
    end
    object Label5: TLabel
      Left = 204
      Top = 66
      Width = 52
      Height = 13
      Caption = 'Do datuma'
    end
    object Label3: TLabel
      Left = 43
      Top = 40
      Width = 26
      Height = 13
      Caption = 'Obrat'
    end
    object Label7: TLabel
      Left = 40
      Top = 94
      Width = 31
      Height = 13
      Caption = 'Prika~i'
    end
    object EditDatumOd: TMaskEdit
      Left = 76
      Top = 62
      Width = 81
      Height = 21
      AutoSelect = False
      EditMask = '!99/99/0000;1; '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      MaxLength = 10
      ParentFont = False
      TabOrder = 2
      Text = '  .  .    '
      OnExit = EditDatumOdExit
    end
    object EditDatumDo: TMaskEdit
      Left = 260
      Top = 62
      Width = 81
      Height = 21
      AutoSelect = False
      EditMask = '!99/99/0000;1; '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      MaxLength = 10
      ParentFont = False
      TabOrder = 3
      Text = '  .  .    '
      OnExit = EditDatumDoExit
    end
    object EditObrat: TEdit
      Left = 76
      Top = 36
      Width = 185
      Height = 21
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      Text = 'EditObrat'
    end
    object cbVsiObrati: TCheckBox
      Left = 276
      Top = 38
      Width = 65
      Height = 17
      TabStop = False
      Alignment = taLeftJustify
      Caption = 'Vsi obrati'
      TabOrder = 1
      OnClick = cbVsiObratiClick
    end
    object Panel1: TPanel
      Left = 76
      Top = 86
      Width = 500
      Height = 31
      BevelOuter = bvLowered
      TabOrder = 4
      object cb_TG: TCheckBox
        Left = 149
        Top = 6
        Width = 65
        Height = 17
        TabStop = False
        Alignment = taLeftJustify
        Caption = 'Tip gosta'
        State = cbChecked
        TabOrder = 0
      end
      object cb_TP: TCheckBox
        Left = 225
        Top = 6
        Width = 85
        Height = 17
        TabStop = False
        Alignment = taLeftJustify
        Caption = 'Tip programa'
        State = cbChecked
        TabOrder = 1
      end
      object cb_Drz: TCheckBox
        Left = 425
        Top = 6
        Width = 65
        Height = 17
        TabStop = False
        Alignment = taLeftJustify
        Caption = 'Dr~ava'
        State = cbChecked
        TabOrder = 2
      end
      object cb_PK: TCheckBox
        Left = 327
        Top = 8
        Width = 85
        Height = 17
        TabStop = False
        Alignment = taLeftJustify
        Caption = 'Prodajni kanal'
        State = cbChecked
        TabOrder = 3
      end
      object cb_Obrat: TCheckBox
        Left = 8
        Top = 6
        Width = 46
        Height = 17
        TabStop = False
        Alignment = taLeftJustify
        Caption = 'Obrat'
        State = cbChecked
        TabOrder = 4
      end
      object cb_Kat: TCheckBox
        Left = 68
        Top = 6
        Width = 65
        Height = 17
        TabStop = False
        Alignment = taLeftJustify
        Caption = 'Kategorija'
        State = cbChecked
        TabOrder = 5
      end
    end
  end
  object pnlSkupaj: TPanel
    Left = 0
    Top = 292
    Width = 1028
    Height = 79
    Align = alBottom
    TabOrder = 2
    object Label2: TLabel
      Left = 154
      Top = 34
      Width = 53
      Height = 13
      Caption = 'SKUPAJ ---'
    end
    object SkupPromet: TEdit
      Left = 764
      Top = 30
      Width = 90
      Height = 21
      TabStop = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 4
    end
    object SkupProm_Z: TEdit
      Left = 506
      Top = 30
      Width = 90
      Height = 21
      TabStop = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 2
    end
    object SkupProm_T: TEdit
      Left = 599
      Top = 30
      Width = 90
      Height = 21
      TabStop = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 3
    end
    object SkupNoc: TEdit
      Left = 267
      Top = 30
      Width = 50
      Height = 21
      TabStop = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 5
    end
    object SkupProm_H: TEdit
      Left = 320
      Top = 30
      Width = 90
      Height = 21
      TabStop = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 0
    end
    object SkupProm_D: TEdit
      Left = 413
      Top = 30
      Width = 90
      Height = 21
      TabStop = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 1
    end
    object SkupPrij: TEdit
      Left = 213
      Top = 30
      Width = 50
      Height = 21
      TabStop = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 6
    end
    object SkupProcent: TEdit
      Left = 857
      Top = 30
      Width = 58
      Height = 21
      TabStop = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 7
    end
    object SkupPovp: TEdit
      Left = 917
      Top = 30
      Width = 75
      Height = 21
      TabStop = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 8
    end
    object SkupPopust: TEdit
      Left = 693
      Top = 30
      Width = 68
      Height = 21
      TabStop = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 9
    end
  end
  object grdPrij_Rez: TwwDBGrid
    Left = 0
    Top = 127
    Width = 1028
    Height = 165
    Selected.Strings = (
      'STRMESTO'#9'20'#9'Obrat'
      'TIPGOSTA'#9'30'#9'Tip gosta'
      'TIPPROGRAMA'#9'30'#9'Tip programa'
      'PRODKANAL'#9'30'#9'Prodajni kanal'
      'DRZAVA'#9'8'#9'Dr~ava'
      'PRIJAVE'#9'8'#9'Prijave'
      'NOCITVE'#9'8'#9'Noitve'
      'PROMET_H'#9'14'#9'Promet hotel.'
      'PROMET_D'#9'14'#9'Promet dodat.'
      'PROMET_Z'#9'14'#9'Promet zdrav.'
      'PROMET_T'#9'14'#9'Dajatve'
      'PROMET'#9'14'#9'Skupni promet')
    TitleColor = clBtnFace
    FixedCols = 0
    ShowHorzScrollBar = True
    Align = alClient
    DataSource = DmZased.dsPrometTG_TP
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 1
    TitleAlignment = taLeftJustify
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    TitleLines = 1
    TitleButtons = False
    OnCalcCellColors = grdPrij_RezCalcCellColors
    OnEnter = grdPrij_RezEnter
    IndicatorColor = icBlack
  end
  object sqlOsnova: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'COUNT(DISTINCT RACUNI.RACUN_ID) as Racuni,'
      
        '                                SUM(CONVERT(FLOAT, CASE RACUN_ST' +
        'ORITVE.VRSTA_STORITVE'
      
        '                                               WHEN 3 THEN RACUN' +
        '_STORITVE.KOLICINA'
      '                                               ELSE 0'
      '                               END)) as Nocitve,'
      
        '                                SUM(CONVERT(FLOAT, CASE RACUN_ST' +
        'ORITVE.VRSTA_STORITVE'
      
        '                                               WHEN 3 THEN RACUN' +
        '_STORITVE.KOLICINA * RACUN_STORITVE.CENA_SIT'
      '                                               ELSE 0'
      '                               END)) as Promet_H,'
      
        '                                SUM(CONVERT(FLOAT, CASE RACUN_ST' +
        'ORITVE.VRSTA_STORITVE'
      
        '                                               WHEN 5 THEN RACUN' +
        '_STORITVE.KOLICINA * RACUN_STORITVE.CENA_SIT'
      
        '                                               WHEN 8 THEN RACUN' +
        '_STORITVE.KOLICINA * RACUN_STORITVE.CENA_SIT'
      '                                               ELSE 0'
      '                               END)) as Promet_D,'
      
        '                                SUM(CONVERT(FLOAT, CASE RACUN_ST' +
        'ORITVE.VRSTA_STORITVE'
      
        '                                               WHEN 6 THEN RACUN' +
        '_STORITVE.KOLICINA * RACUN_STORITVE.CENA_SIT'
      
        '                                               WHEN 7 THEN RACUN' +
        '_STORITVE.KOLICINA * RACUN_STORITVE.CENA_SIT'
      '                                               ELSE 0'
      '                               END)) as Promet_Z,'
      
        '                                SUM(CONVERT(FLOAT, CASE RACUN_ST' +
        'ORITVE.VRSTA_STORITVE'
      
        '                                               WHEN 4 THEN RACUN' +
        '_STORITVE.KOLICINA * RACUN_STORITVE.CENA_SIT'
      '                                               ELSE 0'
      '                               END)) as Promet_T,'
      
        '                                SUM(CONVERT(FLOAT, RACUN_STORITV' +
        'E.KOLICINA * RACUN_STORITVE.CENA_SIT)) as Promet,'
      
        '                                SUM(CONVERT(FLOAT, ISNULL(RACUN_' +
        'STORITVE.VREDNOST_POPUSTA, 0))) as Popust,'
      
        '                                SUM(CONVERT(FLOAT, ISNULL(RACUNI' +
        '.VR_PROC_POPUST_1, 0) + ISNULL(RACUNI.ZNESEK_POPUST_1, 0) + ISNU' +
        'LL(RACUNI.VR_PROC_POPUST_2, 0) + ISNULL(RACUNI.ZNESEK_POPUST_2, ' +
        '0) + ISNULL(RACUNI.VR_PROC_POPUST_3, 0) + ISNULL(RACUNI.ZNESEK_P' +
        'OPUST_3, 0) + ISNULL(RACUNI.VR_PROC_POPUST_4, 0) + ISNULL(RACUNI' +
        '.ZNESEK_POPUST_4, 0))) as Popust_R'
      
        'FROM  TIP_PROSTOR  LEFT OUTER JOIN  KATEGORIJA  ON  TIP_PROSTOR.' +
        'KATEGORIJA_ID  = KATEGORIJA.KATEGORIJA_ID   RIGHT OUTER JOIN  PR' +
        'OSTOR  ON  PROSTOR.TIP_PROSTOR_ID  = TIP_PROSTOR.TIP_PROSTOR_ID'
      
        '                 AND      PROSTOR.VRSTA_PROSTORA  = TIP_PROSTOR.' +
        'VRSTA_PROSTORA   RIGHT OUTER JOIN  RACUNI  ON  RACUNI.OBRAT_ID  ' +
        '= PROSTOR.OBRAT_ID'
      
        '                 AND      RACUNI.PROSTOR_ID  = PROSTOR.PROSTOR_I' +
        'D   LEFT OUTER JOIN  PRIJAVA  ON  RACUNI.PRIJAVA_ID  = PRIJAVA.P' +
        'RIJAVA_ID   LEFT OUTER JOIN  GOST  ON  RACUNI.GOST_ID  = GOST.GO' +
        'ST_ID   LEFT OUTER JOIN  DRZAVA  ON  ISNULL(GOST.DRZAVA_ID, 1)  ' +
        '= DRZAVA.DRZAVA_ID   LEFT OUTER JOIN  TIP_GOST  ON  ISNULL(PRIJA' +
        'VA.TIP_GOST_ID, :Def_TG)  = TIP_GOST.TIP_GOST_ID   LEFT OUTER JO' +
        'IN  TIP_PROGRAM  ON  ISNULL(PRIJAVA.TIP_PROGRAM_ID, :Def_TP)  = ' +
        'TIP_PROGRAM.TIP_PROGRAM_ID   LEFT OUTER JOIN  TIP_PRODKANAL  ON ' +
        ' PRIJAVA.TIP_PK_ID  = TIP_PRODKANAL.TIP_PK_ID ,'
      '                 RACUN_STORITVE,'
      '                 STR_MESTO'
      'WHERE RACUNI.OBRAT_ID  = STR_MESTO.STR_MESTO_ID'
      ' AND      RACUNI.RACUN_ID  = RACUN_STORITVE.RACUN_ID'
      ' AND      RACUNI.RACUN_ZAP  = RACUN_STORITVE.RACUN_ZAP'
      ' AND      RACUNI.OBRAT_ID  >= :OdObrat'
      ' AND      RACUNI.OBRAT_ID  <= :DoObrat'
      ' AND      RACUNI.DATUM_RACUNA  >= :OdDatum'
      ' AND      RACUNI.DATUM_RACUNA  <= :DoDatum'
      ' AND      RACUNI.STATUS  between 1  and  2')
    Params.Data = {
      01000600064465665F544700000000064465665F545000000000074F644F6272
      61740000000007446F4F6272617400000000074F64446174756D000000000744
      6F446174756D00000000}
    ValidateWithMask = True
    Left = 412
    Top = 40
  end
end
