object frmZasedTipi: TfrmZasedTipi
  Left = 349
  Top = 343
  Width = 840
  Height = 513
  Caption = 'frmZasedTipi'
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poScreenCenter
  WindowState = wsMaximized
  PixelsPerInch = 96
  TextHeight = 13
  object StatusBar1: TStatusBar
    Left = 0
    Top = 460
    Width = 832
    Height = 19
    Panels = <>
    SimplePanel = False
  end
  object pnlGlava: TPanel
    Left = 0
    Top = 0
    Width = 832
    Height = 189
    Align = alTop
    TabOrder = 0
    object Label10: TLabel
      Left = 31
      Top = 139
      Width = 74
      Height = 13
      Alignment = taRightJustify
      Caption = 'Oblika pregleda'
    end
    object Label6: TLabel
      Left = 303
      Top = 108
      Width = 34
      Height = 13
      Caption = 'Od tipa'
      Visible = False
    end
    object Label5: TLabel
      Left = 19
      Top = 112
      Width = 86
      Height = 13
      Alignment = taRightJustify
      Caption = 'Izbira tipa prostora'
    end
    object Label1: TLabel
      Left = 256
      Top = 8
      Width = 268
      Height = 13
      Caption = 'ZASEDENOST PO TIPIH PROSTOROV - SOBE'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label2: TLabel
      Left = 79
      Top = 32
      Width = 26
      Height = 13
      Alignment = taRightJustify
      Caption = 'Obrat'
    end
    object Label3: TLabel
      Left = 53
      Top = 56
      Width = 52
      Height = 13
      Alignment = taRightJustify
      Caption = 'Od datuma'
    end
    object Label4: TLabel
      Left = 303
      Top = 56
      Width = 52
      Height = 13
      Caption = 'Do datuma'
    end
    object Label7: TLabel
      Left = 138
      Top = 164
      Width = 52
      Height = 13
      Caption = '`tevilo sob'
      Visible = False
    end
    object Label8: TLabel
      Left = 20
      Top = 164
      Width = 85
      Height = 13
      Alignment = taRightJustify
      Caption = 'Iskane kapacitete'
    end
    object lblKapacitete: TLabel
      Left = 254
      Top = 162
      Width = 177
      Height = 16
      AutoSize = False
      Color = clBtnFace
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Visible = False
    end
    object Label12: TLabel
      Left = 34
      Top = 84
      Width = 71
      Height = 13
      Alignment = taRightJustify
      Caption = 'Zasedenost po'
    end
    object Label13: TLabel
      Left = 303
      Top = 128
      Width = 34
      Height = 13
      Caption = 'Do tipa'
      Visible = False
    end
    object btnMinProsto: TSpeedButton
      Left = 440
      Top = 156
      Width = 89
      Height = 25
      Hint = 
        'Prikaz minimalnega atevila prostih kapacitet po tipih prostorov ' +
        'v izbranem obdobju'
      AllowAllUp = True
      GroupIndex = 1
      Caption = 'Min. prosto'
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000010000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF0033333CCCCC33
        33333FFFF77777FFFFFFCCCCCC808CCCCCC3777777F7F777777F008888070888
        8003777777777777777F0F0770F7F0770F0373F33337F333337370FFFFF7FFFF
        F07337F33337F33337F370FFFB99FBFFF07337F33377F33337F330FFBF99BFBF
        F033373F337733333733370BFBF7FBFB0733337F333FF3337F33370FBF98BFBF
        0733337F3377FF337F333B0BFB990BFB03333373FF777FFF73333FB000B99000
        B33333377737777733333BFBFBFB99FBF33333333FF377F333333FBF99BF99BF
        B333333377F377F3333333FB99FB99FB3333333377FF77333333333FB9999FB3
        333333333777733333333333FBFBFB3333333333333333333333}
      NumGlyphs = 2
      ParentShowHint = False
      ShowHint = True
      OnClick = btnMinProstoClick
    end
    object rgOblika: TRadioGroup
      Left = 112
      Top = 125
      Width = 180
      Height = 33
      Columns = 2
      ItemIndex = 0
      Items.Strings = (
        'Po datumih'
        'Po tipih')
      TabOrder = 7
      OnClick = rgOblikaClick
    end
    object cmbTip_prostor_od: TwwDBLookupCombo
      Left = 364
      Top = 104
      Width = 165
      Height = 21
      DropDownAlignment = taLeftJustify
      Selected.Strings = (
        'NAZIV'#9'30'#9'Naziv tipa prostora'#9'F'
        'TIP_PROSTOR_ID'#9'4'#9'Sifra'#9'F')
      LookupTable = sqlTip_prostor
      LookupField = 'NAZIV'
      Options = [loColLines, loRowLines]
      Style = csDropDownList
      TabOrder = 5
      Visible = False
      AutoDropDown = False
      ShowButton = True
      AllowClearKey = False
      OnChange = cmbTip_prostor_odChange
    end
    object rgTip_Prostor: TRadioGroup
      Left = 112
      Top = 98
      Width = 180
      Height = 33
      Columns = 2
      ItemIndex = 0
      Items.Strings = (
        'Vsi tipi'
        'Izbrani tip')
      TabOrder = 4
      OnClick = rgTip_ProstorClick
    end
    object EditObrat: TEdit
      Left = 112
      Top = 28
      Width = 121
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
    object cbKapacitete: TCheckBox
      Left = 112
      Top = 162
      Width = 13
      Height = 17
      Alignment = taLeftJustify
      TabOrder = 8
      OnClick = cbKapaciteteClick
    end
    object edStSob: TEdit
      Left = 206
      Top = 160
      Width = 38
      Height = 21
      TabOrder = 9
      Text = '0'
      Visible = False
      OnChange = edStSobChange
      OnExit = edStSobChange
    end
    object rgPrikaz: TRadioGroup
      Left = 112
      Top = 71
      Width = 180
      Height = 33
      Columns = 2
      ItemIndex = 0
      Items.Strings = (
        'Sobah'
        'Le~iaih')
      TabOrder = 3
      OnClick = rgPrikazClick
    end
    object cmbTip_prostor_do: TwwDBLookupCombo
      Left = 364
      Top = 124
      Width = 165
      Height = 21
      DropDownAlignment = taLeftJustify
      Selected.Strings = (
        'NAZIV'#9'30'#9'Naziv tipa prostora'#9'F'
        'TIP_PROSTOR_ID'#9'4'#9'Sifra'#9'F')
      LookupTable = sqlTip_prostor
      LookupField = 'NAZIV'
      Options = [loColLines, loRowLines]
      Style = csDropDownList
      TabOrder = 6
      Visible = False
      AutoDropDown = False
      ShowButton = True
      AllowClearKey = False
      OnChange = cmbTip_prostor_doChange
    end
    object edDatumOd: TwwDBDateTimePicker
      Left = 112
      Top = 52
      Width = 85
      Height = 21
      CalendarAttributes.Font.Charset = DEFAULT_CHARSET
      CalendarAttributes.Font.Color = clWindowText
      CalendarAttributes.Font.Height = -11
      CalendarAttributes.Font.Name = 'MS Sans Serif'
      CalendarAttributes.Font.Style = []
      Epoch = 1950
      ShowButton = True
      TabOrder = 1
      UnboundDataType = wwDTEdtDate
      OnExit = edDatumOdExit
    end
    object edDatumDo: TwwDBDateTimePicker
      Left = 364
      Top = 52
      Width = 85
      Height = 21
      CalendarAttributes.Font.Charset = DEFAULT_CHARSET
      CalendarAttributes.Font.Color = clWindowText
      CalendarAttributes.Font.Height = -11
      CalendarAttributes.Font.Name = 'MS Sans Serif'
      CalendarAttributes.Font.Style = []
      Epoch = 1950
      ShowButton = True
      TabOrder = 2
      OnExit = edDatumDoExit
    end
    object cbZakup: TCheckBox
      Left = 468
      Top = 56
      Width = 92
      Height = 17
      Alignment = taLeftJustify
      Caption = 'Prikaz zakupov'
      TabOrder = 10
      OnClick = cbZakupClick
    end
  end
  object pnlGumbi: TPanel
    Left = 0
    Top = 417
    Width = 832
    Height = 43
    Align = alBottom
    TabOrder = 2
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
    object Panel1: TPanel
      Left = 1
      Top = 1
      Width = 168
      Height = 41
      TabOrder = 2
    end
  end
  object grdZasedenost: TwwDBGrid
    Left = 0
    Top = 189
    Width = 832
    Height = 177
    Selected.Strings = (
      'TIP_PROSTOR_ID'#9'6'#9'`ifra'#9'F'
      'NAZIVTIPA'#9'30'#9'Tip prostora'#9'F'
      'DATUM'#9'14'#9'Datum'#9'F'
      'KAPACITETA'#9'10'#9'Kapaciteta'#9'F'
      'StZasedeno'#9'10'#9'Zasedeno'#9'F'
      'StPotrjeno'#9'10'#9'Potrjeno'#9'F'
      'StZas_rez'#9'10'#9'Zased. + potrj.'#9'F'
      'StRezervirano'#9'10'#9'Rezervirano'#9'F'
      'ZAKUP'#9'10'#9'Zakup'#9'F'
      'StProsto'#9'10'#9'Prosto'#9'F')
    TitleColor = clBtnFace
    OnRowChanged = grdZasedenostRowChanged
    FixedCols = 0
    ShowHorzScrollBar = True
    Align = alClient
    DataSource = DmZased.dsSqlInverti
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 1
    TitleAlignment = taLeftJustify
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    TitleLines = 1
    TitleButtons = False
    OnCalcCellColors = grdZasedenostCalcCellColors
    OnEnter = grdZasedenostEnter
    IndicatorColor = icBlack
  end
  object Panel2: TPanel
    Left = 0
    Top = 366
    Width = 832
    Height = 51
    Align = alBottom
    TabOrder = 4
    object Label11: TLabel
      Left = 145
      Top = 28
      Width = 68
      Height = 13
      Caption = 'SKUPAJ --- '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label14: TLabel
      Left = 145
      Top = 6
      Width = 68
      Height = 13
      Caption = 'SKUPAJ --- '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object edtKap: TEdit
      Left = 326
      Top = 24
      Width = 65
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
      Text = 'edtKap'
    end
    object edtZas: TEdit
      Left = 392
      Top = 24
      Width = 70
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
      Text = 'edtZas'
    end
    object edtPot: TEdit
      Left = 461
      Top = 24
      Width = 70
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
      Text = 'edtPot'
    end
    object edtZ_P: TEdit
      Left = 530
      Top = 24
      Width = 70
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
      Text = 'edtZ_P'
    end
    object edtRez: TEdit
      Left = 599
      Top = 24
      Width = 70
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
      Text = 'edtRez'
    end
    object edtPro: TEdit
      Left = 668
      Top = 24
      Width = 70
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
      Text = 'edtPro'
    end
    object edtKapT: TEdit
      Left = 326
      Top = 2
      Width = 65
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
      Text = 'edtKap'
    end
    object edtZasT: TEdit
      Left = 392
      Top = 2
      Width = 70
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
      Text = 'edtZas'
    end
    object edtPotT: TEdit
      Left = 461
      Top = 2
      Width = 70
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
      Text = 'edtPot'
    end
    object edtZ_PT: TEdit
      Left = 530
      Top = 2
      Width = 70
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
      Text = 'edtZ_P'
    end
    object edtRezT: TEdit
      Left = 599
      Top = 2
      Width = 70
      Height = 21
      TabStop = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 10
      Text = 'edtRez'
    end
    object edtProT: TEdit
      Left = 668
      Top = 2
      Width = 70
      Height = 21
      TabStop = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 11
      Text = 'edtPro'
    end
    object edtZakT: TEdit
      Left = 740
      Top = 2
      Width = 70
      Height = 21
      TabStop = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 12
      Text = 'edtZak'
    end
    object edtZak: TEdit
      Left = 740
      Top = 24
      Width = 70
      Height = 21
      TabStop = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 13
      Text = 'edtZak'
    end
  end
  object sqlTip_prostor: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select TIP_PROSTOR.TIP_PROSTOR_ID,TIP_PROSTOR.NAZIV'
      'from INVERTI,TIP_PROSTOR'
      'where INVERTI.TIP_PROSTOR_ID=TIP_PROSTOR.TIP_PROSTOR_ID'
      '  and TIP_PROSTOR.VRSTA_PROSTORA=0'
      '  and INVERTI.PROSTOR_ID=0'
      '  and INVERTI.DATUM=:datum'
      '  and INVERTI.OBRAT_ID=:obrat'
      '')
    Params.Data = {
      0100020005646174756D000B080000002C845D40CB420000056F627261740003
      0400000000000000}
    ValidateWithMask = True
    Left = 544
    Top = 4
    object sqlTip_prostorNAZIV: TStringField
      DisplayLabel = 'Naziv tipa prostora'
      DisplayWidth = 30
      FieldName = 'NAZIV'

      Size = 30
    end
    object sqlTip_prostorTIP_PROSTOR_ID: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Sifra'
      DisplayWidth = 4
      FieldName = 'TIP_PROSTOR_ID'

    end
  end
  object sqlInverti_sob: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      
        'SELECT  INVERTI.OBRAT_ID, INVERTI.DATUM, TIP_PROSTOR.TIP_PROSTOR' +
        '_ID,'
      
        '        TIP_PROSTOR.NAZIV as NAZIVTIPA, INVERTI.KAPACITETA, INVE' +
        'RTI.KAPACITETA_L,'
      
        '        (INVERTI.ZASEDENO + ((INVERTI.ZASEDENO_M + INVERTI.ZASED' +
        'ENO_Z) / (TIP_PROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC))) as ' +
        'Z_S,'
      '        INVERTI.ZASEDENO_M as Z_M, INVERTI.ZASEDENO_Z as Z_Z,'
      
        '        (INVERTI.POTRJENO + ((INVERTI.POTRJENO_M + INVERTI.POTRJ' +
        'ENO_Z) / (TIP_PROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC))) as ' +
        'P_S,'
      '        INVERTI.POTRJENO_M as P_M, INVERTI.POTRJENO_Z as P_Z,'
      
        '        (INVERTI.REZERVIRANO + ((INVERTI.REZERVIRANO_M + INVERTI' +
        '.REZERVIRANO_Z) / (TIP_PROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZI' +
        'SC))) as R_S,'
      
        '        INVERTI.REZERVIRANO_M as R_M, INVERTI.REZERVIRANO_Z as R' +
        '_Z,'
      '        INVERTI.KAPACITETA -'
      
        '         ( (INVERTI.ZASEDENO + ((INVERTI.ZASEDENO_M + INVERTI.ZA' +
        'SEDENO_Z) / (TIP_PROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC))) ' +
        '+'
      
        '           (INVERTI.REZERVIRANO + ((INVERTI.REZERVIRANO_M + INVE' +
        'RTI.REZERVIRANO_Z) / (TIP_PROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_L' +
        'EZISC))) +'
      
        '           (INVERTI.POTRJENO + ((INVERTI.POTRJENO_M + INVERTI.PO' +
        'TRJENO_Z) / (TIP_PROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC))) ' +
        ') as F_S,'
      '        0.0 as F_M, 0.0 as F_Z'
      'FROM INVERTI,TIP_PROSTOR'
      'WHERE TIP_PROSTOR.TIP_PROSTOR_ID=INVERTI.TIP_PROSTOR_ID AND'
      '      TIP_PROSTOR.VRSTA_PROSTORA=0 AND'
      '      INVERTI.OBRAT_ID=:OBRAT AND'
      '      INVERTI.PROSTOR_ID=0 AND'
      '      INVERTI.DATUM>=:DAT_OD AND'
      '      INVERTI.DATUM<=:DAT_DO AND'
      '      INVERTI.TIP_PROSTOR_ID>=:TIP_OD AND'
      '      INVERTI.TIP_PROSTOR_ID<=:TIP_DO'
      '')
    Params.Data = {
      01000500054F4252415400030400000000000000064441545F4F44000B080000
      002C845D40CB420000064441545F444F000B080000002C845D40CB4200000654
      49505F4F4400030400000000000000065449505F444F00030400000000000000}
    ValidateWithMask = True
    Left = 544
    Top = 52
  end
  object sqlInverti_sum: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'SELECT  sum(INVERTI.KAPACITETA) as Kapaciteta,'
      
        '        sum(INVERTI.ZASEDENO + ((INVERTI.ZASEDENO_M + INVERTI.ZA' +
        'SEDENO_Z) / INVERTI.KAPACITETA_L)) AS STZASEDENO,'
      
        '        sum(INVERTI.REZERVIRANO + ((INVERTI.REZERVIRANO_M + INVE' +
        'RTI.REZERVIRANO_Z) / INVERTI.KAPACITETA_L)) AS STREZERVIRANO,'
      
        '        sum(INVERTI.POTRJENO + ((INVERTI.POTRJENO_M + INVERTI.PO' +
        'TRJENO_Z) / INVERTI.KAPACITETA_L)) AS STPOTRJENO,'
      
        '        sum((INVERTI.ZASEDENO + ((INVERTI.ZASEDENO_M + INVERTI.Z' +
        'ASEDENO_Z) / INVERTI.KAPACITETA_L)) +'
      
        '         (INVERTI.POTRJENO + ((INVERTI.POTRJENO_M + INVERTI.POTR' +
        'JENO_Z) / INVERTI.KAPACITETA_L))) AS STZAS_REZ,'
      '        sum(INVERTI.KAPACITETA -'
      
        '         ((INVERTI.ZASEDENO + ((INVERTI.ZASEDENO_M + INVERTI.ZAS' +
        'EDENO_Z) / INVERTI.KAPACITETA_L)) +'
      
        '          (INVERTI.REZERVIRANO + ((INVERTI.REZERVIRANO_M + INVER' +
        'TI.REZERVIRANO_Z) / INVERTI.KAPACITETA_L)) +'
      
        '          (INVERTI.POTRJENO + ((INVERTI.POTRJENO_M + INVERTI.POT' +
        'RJENO_Z) / INVERTI.KAPACITETA_L)))) AS STPROSTO'
      'FROM INVERTI'
      'WHERE INVERTI.OBRAT_ID=:Obrat AND'
      '      INVERTI.PROSTOR_ID=0 AND'
      '      INVERTI.DATUM=:Dat_od'
      '')
    Params.Data = {
      01000200054F6272617400030400000000000000064461745F6F64000B080000
      002C845D40CB420000}
    ValidateWithMask = True
    Left = 636
    Top = 4
    object sqlInverti_sumKAPACITETA: TFloatField
      FieldName = 'KAPACITETA'
    end
    object sqlInverti_sumSTZASEDENO: TFloatField
      FieldName = 'STZASEDENO'
    end
    object sqlInverti_sumSTREZERVIRANO: TFloatField
      FieldName = 'STREZERVIRANO'
    end
    object sqlInverti_sumSTPOTRJENO: TFloatField
      FieldName = 'STPOTRJENO'
    end
    object sqlInverti_sumSTZAS_REZ: TFloatField
      FieldName = 'STZAS_REZ'
    end
    object sqlInverti_sumSTPROSTO: TFloatField
      FieldName = 'STPROSTO'
    end
  end
  object sqlInverti_lez: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      
        'SELECT  INVERTI.OBRAT_ID, INVERTI.DATUM, TIP_PROSTOR.TIP_PROSTOR' +
        '_ID,'
      
        '        TIP_PROSTOR.NAZIV AS NAZIVTIPA, INVERTI.KAPACITETA*INVER' +
        'TI.KAPACITETA_L as KAPACITETA, INVERTI.KAPACITETA_L,'
      
        '        (INVERTI.ZASEDENO*INVERTI.KAPACITETA_L) + INVERTI.ZASEDE' +
        'NO_M + INVERTI.ZASEDENO_Z as Z_S,'
      '        INVERTI.ZASEDENO_M as Z_M, INVERTI.ZASEDENO_Z as Z_Z,'
      
        '        (INVERTI.POTRJENO*INVERTI.KAPACITETA_L) + INVERTI.POTRJE' +
        'NO_M + INVERTI.POTRJENO_Z as P_S,'
      '        INVERTI.POTRJENO_M as P_M, INVERTI.POTRJENO_Z as P_Z,'
      
        '        (INVERTI.REZERVIRANO*INVERTI.KAPACITETA_L) + INVERTI.REZ' +
        'ERVIRANO_M + INVERTI.REZERVIRANO_Z as R_S,'
      
        '        INVERTI.REZERVIRANO_M as R_M, INVERTI.REZERVIRANO_Z as R' +
        '_Z,'
      '        (INVERTI.KAPACITETA*INVERTI.KAPACITETA_L) -'
      
        '        ( ((INVERTI.ZASEDENO*INVERTI.KAPACITETA_L) + INVERTI.ZAS' +
        'EDENO_M + INVERTI.ZASEDENO_Z) +'
      
        '          ((INVERTI.REZERVIRANO*INVERTI.KAPACITETA_L) + INVERTI.' +
        'REZERVIRANO_M + INVERTI.REZERVIRANO_Z) +'
      
        '          ((INVERTI.POTRJENO*INVERTI.KAPACITETA_L) + INVERTI.POT' +
        'RJENO_M + INVERTI.POTRJENO_Z) ) as F_S,'
      '        0.0 as F_M, 0.0 as F_Z'
      'FROM INVERTI,TIP_PROSTOR'
      'WHERE TIP_PROSTOR.TIP_PROSTOR_ID=INVERTI.TIP_PROSTOR_ID AND'
      '      TIP_PROSTOR.VRSTA_PROSTORA=0 AND'
      '      INVERTI.OBRAT_ID=:OBRAT AND'
      '      INVERTI.PROSTOR_ID=0 AND'
      '      INVERTI.DATUM>=:DAT_OD AND'
      '      INVERTI.DATUM<=:DAT_DO AND'
      '      INVERTI.TIP_PROSTOR_ID>=:TIP_OD AND'
      '      INVERTI.TIP_PROSTOR_ID<=:TIP_DO')
    Params.Data = {
      01000500054F4252415400030400000000000000064441545F4F44000B080000
      002C845D40CB420000064441545F444F000B080000002C845D40CB4200000654
      49505F4F4400030400000000000000065449505F444F00030400000000000000}
    ValidateWithMask = True
    Left = 544
    Top = 104
  end
  object sqlInv_sum_sob: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'SELECT  sum(INVERTI.KAPACITETA) as Kapaciteta,'
      
        '        sum(INVERTI.ZASEDENO + ((INVERTI.ZASEDENO_M + INVERTI.ZA' +
        'SEDENO_Z) / (TIP_PROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC))) ' +
        'AS STZASEDENO,'
      
        '        sum(INVERTI.REZERVIRANO + ((INVERTI.REZERVIRANO_M + INVE' +
        'RTI.REZERVIRANO_Z) / (TIP_PROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_L' +
        'EZISC))) AS STREZERVIRANO,'
      
        '        sum(INVERTI.POTRJENO + ((INVERTI.POTRJENO_M + INVERTI.PO' +
        'TRJENO_Z) / (TIP_PROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC))) ' +
        'AS STPOTRJENO,'
      
        '        sum((INVERTI.ZASEDENO + ((INVERTI.ZASEDENO_M + INVERTI.Z' +
        'ASEDENO_Z) / (TIP_PROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC)))' +
        ' +'
      
        '         (INVERTI.POTRJENO + ((INVERTI.POTRJENO_M + INVERTI.POTR' +
        'JENO_Z) / (TIP_PROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC)))) A' +
        'S STZAS_REZ,'
      '        sum(INVERTI.KAPACITETA -'
      
        '         ((INVERTI.ZASEDENO + ((INVERTI.ZASEDENO_M + INVERTI.ZAS' +
        'EDENO_Z) / (TIP_PROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC))) +'
      
        '          (INVERTI.REZERVIRANO + ((INVERTI.REZERVIRANO_M + INVER' +
        'TI.REZERVIRANO_Z) / (TIP_PROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LE' +
        'ZISC))) +'
      
        '          (INVERTI.POTRJENO + ((INVERTI.POTRJENO_M + INVERTI.POT' +
        'RJENO_Z) / (TIP_PROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC)))))' +
        ' AS STPROSTO'
      'FROM INVERTI,TIP_PROSTOR'
      'WHERE TIP_PROSTOR.TIP_PROSTOR_ID=INVERTI.TIP_PROSTOR_ID AND'
      '      TIP_PROSTOR.VRSTA_PROSTORA=0 AND'
      '      INVERTI.OBRAT_ID=:Obrat AND'
      '      INVERTI.PROSTOR_ID=0 AND'
      '      INVERTI.DATUM=:Dat_od'
      '')
    Params.Data = {
      01000200054F6272617400030400000000000000064461745F6F64000B080000
      002C845D40CB420000}
    ValidateWithMask = True
    Left = 636
    Top = 52
  end
  object sqlInv_sum_lez: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      
        'SELECT  sum(INVERTI.KAPACITETA*INVERTI.KAPACITETA_L) as Kapacite' +
        'ta,'
      
        '        sum((INVERTI.ZASEDENO*INVERTI.KAPACITETA_L) + INVERTI.ZA' +
        'SEDENO_M + INVERTI.ZASEDENO_Z) AS STZASEDENO,'
      
        '        sum((INVERTI.REZERVIRANO*INVERTI.KAPACITETA_L) + INVERTI' +
        '.REZERVIRANO_M + INVERTI.REZERVIRANO_Z) AS STREZERVIRANO,'
      
        '        sum((INVERTI.POTRJENO*INVERTI.KAPACITETA_L) + INVERTI.PO' +
        'TRJENO_M + INVERTI.POTRJENO_Z) AS STPOTRJENO,'
      
        '        sum(((INVERTI.ZASEDENO*INVERTI.KAPACITETA_L) + INVERTI.Z' +
        'ASEDENO_M + INVERTI.ZASEDENO_Z) +'
      
        '            ((INVERTI.POTRJENO*INVERTI.KAPACITETA_L) + INVERTI.P' +
        'OTRJENO_M + INVERTI.POTRJENO_Z) ) AS STZAS_REZ,'
      '        sum((INVERTI.KAPACITETA*INVERTI.KAPACITETA_L) -'
      
        '            ( ((INVERTI.ZASEDENO*INVERTI.KAPACITETA_L) + INVERTI' +
        '.ZASEDENO_M + INVERTI.ZASEDENO_Z) +'
      
        '              ((INVERTI.REZERVIRANO*INVERTI.KAPACITETA_L) + INVE' +
        'RTI.REZERVIRANO_M + INVERTI.REZERVIRANO_Z) +'
      
        '              ((INVERTI.POTRJENO*INVERTI.KAPACITETA_L) + INVERTI' +
        '.POTRJENO_M + INVERTI.POTRJENO_Z) )) AS STPROSTO'
      'FROM INVERTI'
      'WHERE INVERTI.OBRAT_ID=:Obrat AND'
      '      INVERTI.PROSTOR_ID=0 AND'
      '      INVERTI.DATUM=:Dat_od'
      '')
    Params.Data = {
      01000200054F6272617400030400000000000000064461745F6F64000B080000
      002C845D40CB420000}
    ValidateWithMask = True
    Left = 636
    Top = 104
  end
  object sqlInverti_MZ: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      
        'select INVR.Obrat_id, INVR.datum, TIP_PROSTOR.TIP_PROSTOR_ID, TI' +
        'P_PROSTOR.NAZIV AS NAZIVTIPA,'
      
        '       sum(INVR.KAPACITETA) as KAPACITETA, sum(INVR.KAPACITETA_L' +
        ') as KAPACITETA_L,'
      
        '       sum(ZASEDENO_S) as Z_S, sum(ZASEDENO_M) as Z_M, sum(ZASED' +
        'ENO_Z) as Z_Z,'
      
        '       sum(POTRJENO_S) as P_S, sum(POTRJENO_M) as P_M, sum(POTRJ' +
        'ENO_Z) as P_Z,'
      
        '       sum(REZERVIRANO_S) as R_S, sum(REZERVIRANO_M) as R_M, sum' +
        '(REZERVIRANO_Z) as R_Z,'
      
        '       sum(KAPACITETA) - sum(ZASEDENO_S) - sum(POTRJENO_S) - sum' +
        '(REZERVIRANO_S) -'
      '                         sum(ZASEDENO_SM) - sum(ZASEDENO_SZ) -'
      
        '                         Ceil((sum(POTRJENO_M)+sum(REZERVIRANO_M' +
        ')) / sum(KAPACITETA_L)) -'
      
        '                         Ceil((sum(POTRJENO_Z)+sum(REZERVIRANO_Z' +
        ')) / sum(KAPACITETA_L)) as F_S,'
      
        '       ((sum(ZASEDENO_SM)*sum(KAPACITETA_L)) - sum(ZASEDENO_M)) ' +
        '+'
      
        '       Mod(sum(POTRJENO_M)+sum(REZERVIRANO_M), sum(KAPACITETA_L)' +
        ') as F_M,'
      
        '       ((sum(ZASEDENO_SZ)*sum(KAPACITETA_L)) - sum(ZASEDENO_Z)) ' +
        '+'
      
        '       Mod(sum(POTRJENO_Z)+sum(REZERVIRANO_Z), sum(KAPACITETA_L)' +
        ') as F_Z'
      'from ('
      
        'SELECT  INVERTI.OBRAT_ID, INVERTI.DATUM, INVERTI.TIP_PROSTOR_ID,' +
        ' 0 as KAPACITETA, 0 as KAPACITETA_L,'
      
        '        Sum(Decode(INVERTI.ZASEDENO_M,999,1, Decode(Sign(INVERTI' +
        '.ZASEDENO-INVERTI.KAPACITETA),-1,0,1))) as ZASEDENO_S,'
      
        '        Sum(Decode(INVERTI.ZASEDENO_M,999,0, Decode(Sign(INVERTI' +
        '.ZASEDENO-INVERTI.KAPACITETA),-1,INVERTI.ZASEDENO_M,0))) as ZASE' +
        'DENO_M,'
      
        '        Sum(Decode(INVERTI.ZASEDENO_M,999,0, Decode(Sign(INVERTI' +
        '.ZASEDENO-INVERTI.KAPACITETA),-1,INVERTI.ZASEDENO_Z,0))) as ZASE' +
        'DENO_Z,'
      
        '        Sum(Decode(INVERTI.ZASEDENO_M,999,0, Decode(INVERTI.ZASE' +
        'DENO_M,0,0, Decode(INVERTI.ZASEDENO_Z,0,Decode(Sign(INVERTI.ZASE' +
        'DENO-INVERTI.KAPACITETA),-1,1,0),0)))) as ZASEDENO_SM,'
      
        '        Sum(Decode(INVERTI.ZASEDENO_Z,999,0, Decode(INVERTI.ZASE' +
        'DENO_Z,0,0, Decode(INVERTI.ZASEDENO_M,0,Decode(Sign(INVERTI.ZASE' +
        'DENO-INVERTI.KAPACITETA),-1,1,0),0)))) as ZASEDENO_SZ,'
      '        0.0 as POTRJENO_S,0.0 as POTRJENO_M,0.0 as POTRJENO_Z,'
      
        '        0.0 as REZERVIRANO_S,0.0 as REZERVIRANO_M,0.0 as REZERVI' +
        'RANO_Z'
      'FROM INVERTI'
      'WHERE INVERTI.OBRAT_ID=:OBRAT AND'
      '      INVERTI.PROSTOR_ID<>0 AND'
      '      INVERTI.DATUM>=:DAT_OD AND'
      '      INVERTI.DATUM<=:DAT_DO AND'
      '      INVERTI.TIP_PROSTOR_ID>=:TIP_OD AND'
      '      INVERTI.TIP_PROSTOR_ID<=:TIP_DO'
      'group by INVERTI.OBRAT_ID, INVERTI.DATUM, INVERTI.TIP_PROSTOR_ID'
      'union all'
      
        'SELECT INVERTI.OBRAT_ID, INVERTI.DATUM, INVERTI.TIP_PROSTOR_ID, ' +
        'INVERTI.KAPACITETA, INVERTI.KAPACITETA_L,'
      
        '       0.0 as ZASEDENO_S,0.0 as ZASEDENO_M,0.0 as ZASEDENO_Z,0.0' +
        ' as ZASEDENO_SM,0.0 as ZASEDENO_SZ,'
      '       (INVERTI.POTRJENO +'
      '        Trunc(INVERTI.POTRJENO_M / INVERTI.KAPACITETA_L) +'
      
        '        Trunc(INVERTI.POTRJENO_Z / INVERTI.KAPACITETA_L) ) AS PO' +
        'TRJENO_S,'
      
        '       Mod(INVERTI.POTRJENO_M , INVERTI.KAPACITETA_L) AS POTRJEN' +
        'O_M,'
      
        '       Mod(INVERTI.POTRJENO_Z , INVERTI.KAPACITETA_L) AS POTRJEN' +
        'O_Z,'
      '       (INVERTI.REZERVIRANO +'
      '        Trunc(INVERTI.REZERVIRANO_M / INVERTI.KAPACITETA_L) +'
      
        '        Trunc(INVERTI.REZERVIRANO_Z / INVERTI.KAPACITETA_L) ) AS' +
        ' REZERVIRANO_S,'
      
        '       Mod(INVERTI.REZERVIRANO_M , INVERTI.KAPACITETA_L) AS REZE' +
        'RVIRANO_M,'
      
        '       Mod(INVERTI.REZERVIRANO_Z , INVERTI.KAPACITETA_L) AS REZE' +
        'RVIRANO_Z'
      'FROM INVERTI'
      'WHERE INVERTI.OBRAT_ID=:OBRAT AND'
      '      INVERTI.PROSTOR_ID=0 AND'
      '      INVERTI.DATUM>=:DAT_OD AND'
      '      INVERTI.DATUM<=:DAT_DO AND'
      '      INVERTI.TIP_PROSTOR_ID>=:TIP_OD AND'
      '      INVERTI.TIP_PROSTOR_ID<=:TIP_DO'
      ') INVR,TIP_PROSTOR'
      'where TIP_PROSTOR.TIP_PROSTOR_ID=INVR.TIP_PROSTOR_ID AND'
      '      TIP_PROSTOR.VRSTA_PROSTORA=0'
      
        'group by INVR.Obrat_id, INVR.datum, TIP_PROSTOR.TIP_PROSTOR_ID,T' +
        'IP_PROSTOR.NAZIV'
      '')
    Params.Data = {
      01000A00054F4252415400030400000000000000064441545F4F44000B080000
      002C845D40CB420000064441545F444F000B080000002C845D40CB4200000654
      49505F4F4400030400000000000000065449505F444F00030400000000000000
      054F4252415400030400000000000000064441545F4F44000B080000002C845D
      40CB420000064441545F444F000B080000002C845D40CB420000065449505F4F
      4400030400000000000000065449505F444F00030400000000000000}
    ValidateWithMask = True
    Left = 544
    Top = 150
  end
  object sqlInv_sum_MZ: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'select sum(KAPACITETA) as KAPACITETA,'
      '       sum(Z_S) as Z_S, sum(Z_M) as Z_M, sum(Z_Z) as Z_Z,'
      '       sum(P_S) as P_S, sum(P_M) as P_M, sum(P_Z) as P_Z,'
      '       sum(R_S) as R_S, sum(R_M) as R_M, sum(R_Z) as R_Z,'
      '       sum(F_S) as F_S, sum(F_M) as F_M, sum(F_Z) as F_Z'
      'from ('
      'select TIP_PROSTOR_ID,'
      
        '       sum(KAPACITETA) as KAPACITETA, sum(KAPACITETA_L) as KAPAC' +
        'ITETA_L,'
      
        '       sum(ZASEDENO_S) as Z_S, sum(ZASEDENO_M) as Z_M, sum(ZASED' +
        'ENO_Z) as Z_Z,'
      
        '       sum(POTRJENO_S) as P_S, sum(POTRJENO_M) as P_M, sum(POTRJ' +
        'ENO_Z) as P_Z,'
      
        '       sum(REZERVIRANO_S) as R_S, sum(REZERVIRANO_M) as R_M, sum' +
        '(REZERVIRANO_Z) as R_Z,'
      
        '       sum(KAPACITETA) - sum(ZASEDENO_S) - sum(POTRJENO_S) - sum' +
        '(REZERVIRANO_S) -'
      '                         sum(ZASEDENO_SM) - sum(ZASEDENO_SZ) -'
      
        '                         Ceil((sum(POTRJENO_M)+sum(REZERVIRANO_M' +
        ')) / sum(KAPACITETA_L)) -'
      
        '                         Ceil((sum(POTRJENO_Z)+sum(REZERVIRANO_Z' +
        ')) / sum(KAPACITETA_L)) as F_S,'
      
        '       ((sum(ZASEDENO_SM)*sum(KAPACITETA_L)) - sum(ZASEDENO_M)) ' +
        '+'
      
        '       Mod(sum(POTRJENO_M)+sum(REZERVIRANO_M), sum(KAPACITETA_L)' +
        ') as F_M,'
      
        '       ((sum(ZASEDENO_SZ)*sum(KAPACITETA_L)) - sum(ZASEDENO_Z)) ' +
        '+'
      
        '       Mod(sum(POTRJENO_Z)+sum(REZERVIRANO_Z), sum(KAPACITETA_L)' +
        ') as F_Z'
      'from ('
      
        'SELECT  INVERTI.TIP_PROSTOR_ID, 0 as KAPACITETA,0 as KAPACITETA_' +
        'L,'
      
        '        Sum(Decode(INVERTI.ZASEDENO_M,999,1, Decode(Sign(INVERTI' +
        '.ZASEDENO-INVERTI.KAPACITETA),-1,0,1))) as ZASEDENO_S,'
      
        '        Sum(Decode(INVERTI.ZASEDENO_M,999,0, Decode(Sign(INVERTI' +
        '.ZASEDENO-INVERTI.KAPACITETA),-1,INVERTI.ZASEDENO_M,0))) as ZASE' +
        'DENO_M,'
      
        '        Sum(Decode(INVERTI.ZASEDENO_M,999,0, Decode(Sign(INVERTI' +
        '.ZASEDENO-INVERTI.KAPACITETA),-1,INVERTI.ZASEDENO_Z,0))) as ZASE' +
        'DENO_Z,'
      
        '        Sum(Decode(INVERTI.ZASEDENO_M,999,0, Decode(INVERTI.ZASE' +
        'DENO_M,0,0, Decode(INVERTI.ZASEDENO_Z,0,Decode(Sign(INVERTI.ZASE' +
        'DENO-INVERTI.KAPACITETA),-1,1,0),0)))) as ZASEDENO_SM,'
      
        '        Sum(Decode(INVERTI.ZASEDENO_Z,999,0, Decode(INVERTI.ZASE' +
        'DENO_Z,0,0, Decode(INVERTI.ZASEDENO_M,0,Decode(Sign(INVERTI.ZASE' +
        'DENO-INVERTI.KAPACITETA),-1,1,0),0)))) as ZASEDENO_SZ,'
      '        0.0 as POTRJENO_S,0.0 as POTRJENO_M,0.0 as POTRJENO_Z,'
      
        '        0.0 as REZERVIRANO_S,0.0 as REZERVIRANO_M,0.0 as REZERVI' +
        'RANO_Z'
      'FROM INVERTI'
      'WHERE INVERTI.OBRAT_ID=:Obrat AND'
      '      INVERTI.PROSTOR_ID<>0 AND'
      '      INVERTI.DATUM=:Dat_od'
      'group by INVERTI.TIP_PROSTOR_ID'
      'union all'
      
        'SELECT  INVERTI.TIP_PROSTOR_ID, INVERTI.KAPACITETA, INVERTI.KAPA' +
        'CITETA_L,'
      
        '        0.0 as ZASEDENO_S,0.0 as ZASEDENO_M,0.0 as ZASEDENO_Z,0.' +
        '0 as ZASEDENO_SM,0.0 as ZASEDENO_SZ,'
      '        (INVERTI.POTRJENO +'
      '         Trunc(INVERTI.POTRJENO_M / INVERTI.KAPACITETA_L) +'
      
        #9' Trunc(INVERTI.POTRJENO_Z / INVERTI.KAPACITETA_L) ) AS POTRJENO' +
        '_S,'
      
        '        Mod(INVERTI.POTRJENO_M , INVERTI.KAPACITETA_L) AS POTRJE' +
        'NO_M,'
      
        '        Mod(INVERTI.POTRJENO_Z , INVERTI.KAPACITETA_L) AS POTRJE' +
        'NO_Z,'
      '        (INVERTI.REZERVIRANO +'
      '         Trunc(INVERTI.REZERVIRANO_M / INVERTI.KAPACITETA_L) +'
      
        '         Trunc(INVERTI.REZERVIRANO_Z / INVERTI.KAPACITETA_L) ) A' +
        'S REZERVIRANO_S,'
      
        '        Mod(INVERTI.REZERVIRANO_M , INVERTI.KAPACITETA_L) AS REZ' +
        'ERVIRANO_M,'
      
        '        Mod(INVERTI.REZERVIRANO_Z , INVERTI.KAPACITETA_L) AS REZ' +
        'ERVIRANO_Z'
      'FROM INVERTI'
      'WHERE INVERTI.OBRAT_ID=:Obrat AND'
      '      INVERTI.PROSTOR_ID=0 AND'
      '      INVERTI.DATUM=:Dat_od'
      ') INVR'
      'group by TIP_PROSTOR_ID'
      ')'
      '')
    Params.Data = {
      01000400054F6272617400030400000000000000064461745F6F64000B080000
      002C845D40CB420000054F6272617400030400000000000000064461745F6F64
      000B080000002C845D40CB420000}
    ValidateWithMask = True
    Left = 638
    Top = 150
    object sqlInv_sum_MZKAPACITETA: TFloatField
      FieldName = 'KAPACITETA'
    end
    object sqlInv_sum_MZZ_S: TFloatField
      FieldName = 'Z_S'
    end
    object sqlInv_sum_MZZ_M: TFloatField
      FieldName = 'Z_M'
    end
    object sqlInv_sum_MZZ_Z: TFloatField
      FieldName = 'Z_Z'
    end
    object sqlInv_sum_MZP_S: TFloatField
      FieldName = 'P_S'
    end
    object sqlInv_sum_MZP_M: TFloatField
      FieldName = 'P_M'
    end
    object sqlInv_sum_MZP_Z: TFloatField
      FieldName = 'P_Z'
    end
    object sqlInv_sum_MZR_S: TFloatField
      FieldName = 'R_S'
    end
    object sqlInv_sum_MZR_M: TFloatField
      FieldName = 'R_M'
    end
    object sqlInv_sum_MZR_Z: TFloatField
      FieldName = 'R_Z'
    end
    object sqlInv_sum_MZF_S: TFloatField
      FieldName = 'F_S'
    end
    object sqlInv_sum_MZF_M: TFloatField
      FieldName = 'F_M'
    end
    object sqlInv_sum_MZF_Z: TFloatField
      FieldName = 'F_Z'
    end
  end
  object cdsMinProsto: TwwClientDataSet
    OnCalcFields = cdsMinProstoCalcFields
    ValidateWithMask = True
    Left = 472
    Top = 36
    object cdsMinProstoTIP_PROSTOR_ID: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = '`ifra'
      DisplayWidth = 6
      FieldName = 'TIP_PROSTOR_ID'
    end
    object cdsMinProstoNAZIVTIPA: TStringField
      DisplayLabel = 'Tip prostora'
      DisplayWidth = 30
      FieldName = 'NAZIVTIPA'
      Size = 30
    end
    object cdsMinProstoDATUM: TDateTimeField
      DisplayLabel = 'Datum'
      DisplayWidth = 14
      FieldName = 'DATUM'
    end
    object cdsMinProstoKAPACITETA: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Kapaciteta'
      DisplayWidth = 10
      FieldName = 'KAPACITETA'

    end
    object cdsMinProstoStZasedeno: TStringField
      DisplayLabel = 'Zasedeno'
      DisplayWidth = 10
      FieldName = 'StZasedeno'
      Calculated = True
    end
    object cdsMinProstoStPotrjeno: TStringField
      DisplayLabel = 'Potrjeno'
      DisplayWidth = 10
      FieldName = 'StPotrjeno'
      Calculated = True
    end
    object cdsMinProstoStZas_rez: TStringField
      DisplayLabel = 'Zased. + potrj.'
      DisplayWidth = 10
      FieldName = 'StZas_rez'
      Calculated = True
    end
    object cdsMinProstoStRezervirano: TStringField
      DisplayLabel = 'Rezervirano'
      DisplayWidth = 10
      FieldName = 'StRezervirano'
      Calculated = True
    end
    object cdsMinProstoZAKUP: TIntegerField
      Alignment = taLeftJustify
      DisplayLabel = 'Zakup'
      FieldName = 'ZAKUP'
      Calculated = True
    end
    object cdsMinProstoStProsto: TStringField
      DisplayLabel = 'Prosto'
      DisplayWidth = 10
      FieldName = 'StProsto'
      Calculated = True
    end
    object cdsMinProstoOBRAT_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'OBRAT_ID'
      Visible = False
    end
    object cdsMinProstoZ_S: TFloatField
      FieldName = 'Z_S'

      Visible = False
    end
    object cdsMinProstoZ_M: TFloatField
      FieldName = 'Z_M'

      Visible = False
    end
    object cdsMinProstoZ_Z: TFloatField
      FieldName = 'Z_Z'

      Visible = False
    end
    object cdsMinProstoP_S: TFloatField
      FieldName = 'P_S'

      Visible = False
    end
    object cdsMinProstoP_M: TFloatField
      FieldName = 'P_M'

      Visible = False
    end
    object cdsMinProstoP_Z: TFloatField
      FieldName = 'P_Z'

      Visible = False
    end
    object cdsMinProstoR_S: TFloatField
      FieldName = 'R_S'

      Visible = False
    end
    object cdsMinProstoR_M: TFloatField
      FieldName = 'R_M'

      Visible = False
    end
    object cdsMinProstoR_Z: TFloatField
      FieldName = 'R_Z'

      Visible = False
    end
    object cdsMinProstoF_S: TFloatField
      FieldName = 'F_S'
      Visible = False
    end
    object cdsMinProstoF_M: TFloatField
      FieldName = 'F_M'
      Visible = False
    end
    object cdsMinProstoF_Z: TFloatField
      FieldName = 'F_Z'
      Visible = False
    end
    object cdsMinProstoKAPACITETA_L: TFloatField
      FieldName = 'KAPACITETA_L'
      Visible = False
    end
    object cdsMinProstoZ: TFloatField
      FieldName = 'Z'
      Visible = False
    end
  end
  object sqlZakup: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select DATUM, sum(KOLIKO) KOLIKO, sum(KOLIKO_L) KOLIKO_L from ('
      
        'select DATUM, Decode(Sign(sum(KOLIKO_S)),1,sum(KOLIKO_S),0) KOLI' +
        'KO,'
      
        '              Decode(Sign(sum(KOLIKO_S)),1,sum(KOLIKO_S*TIP.ST_L' +
        'EZISC),0) KOLIKO_L from ('
      'select * from ('
      'select INVERTI.DATUM, ZAKUP.TIP_PROSTOR_ID,'
      
        '       sum(Decode(Sign(INVERTI.DATUM-Trunc(SysDate)-ZAKUP.OPCIJA' +
        '+1),1,ZAKUP.STEVILO,0)) AS KOLIKO_S'
      'from ZAKUP,INVERTI'
      
        'where inverti.prostor_id=0 and inverti.TIP_PROSTOR_ID=:TipP and ' +
        'inverti.OBRAT_ID = :OBRAT AND'
      '      inverti.datum >= :DAT_OD AND'
      '      inverti.datum <= :DAT_DO AND'
      '      ZAKUP.DATUM_DO >= :DAT_OD AND'
      '      ZAKUP.DATUM_OD <= :DAT_DO AND'
      '      nvl(ZAKUP.PROSTOR_ID,0) = 0 and'
      '      ZAKUP.OBRAT_ID = :OBRAT AND'
      '      INVERTI.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATUM_DO-1'
      'group by ZAKUP.TIP_PROSTOR_ID,INVERTI.DATUM'
      ') where KOLIKO_S>0'
      'union all'
      'select INVERTI.DATUM, REZERV_DOLOCILA.TIP_PROSTORA,'
      '       -sum(REZERV_DOLOCILA.KOLIKO_SOB) as KOLIKO_S'
      'from REZERV_DOLOCILA,REZERVACIJA,INVERTI'
      
        'where inverti.prostor_id=0 and inverti.TIP_PROSTOR_ID=:TipP and ' +
        'inverti.OBRAT_ID = :OBRAT AND'
      '      inverti.datum >= :DAT_OD AND'
      '      inverti.datum <= :DAT_DO AND'
      
        '      REZERVACIJA.POGODBA_ID = (select distinct ZAKUP.POGODBA_ID' +
        ' from zakup where ZAKUP.POGODBA_ID=REZERVACIJA.POGODBA_ID) and'
      
        '      REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_I' +
        'D and'
      '      REZERV_DOLOCILA.DATUM_KON >= :DAT_OD AND'
      '      REZERV_DOLOCILA.DATUM_ZAC <= :DAT_DO AND'
      '      REZERV_DOLOCILA.OBRAT_ID = :OBRAT AND'
      '      nvl(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'S'#39' AND'
      
        '      INVERTI.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND REZERV' +
        '_DOLOCILA.DATUM_KON-1'
      'group by REZERV_DOLOCILA.TIP_PROSTORA,INVERTI.DATUM'
      ') ZAK,'
      
        '(select TIP_PROSTOR.TIP_PROSTOR_ID,TIP_PROSTOR.ST_LEZISC from TI' +
        'P_PROSTOR) TIP'
      'where  ZAK.TIP_PROSTOR_ID=TIP.TIP_PROSTOR_ID'
      'group by ZAK.DATUM,ZAK.TIP_PROSTOR_ID) RZ'
      'group by DATUM'
      'order by DATUM'
      '')
    Params.Data = {
      01000E00045469705000030400000000000000054F4252415400030400000000
      000000064441545F4F44000B080000002C845D40CB420000064441545F444F00
      0B080000002C845D40CB420000064441545F4F44000B080000002C845D40CB42
      0000064441545F444F000B080000002C845D40CB420000054F42524154000304
      00000000000000045469705000030400000000000000054F4252415400030400
      000000000000064441545F4F44000B080000002C845D40CB420000064441545F
      444F000B080000002C845D40CB420000064441545F4F44000B080000002C845D
      40CB420000064441545F444F000B080000002C845D40CB420000054F42524154
      00030400000000000000}
    Left = 698
    Top = 106
    object sqlZakupDATUM: TDateTimeField
      FieldName = 'DATUM'
    end
    object sqlZakupKOLIKO: TFloatField
      FieldName = 'KOLIKO'
    end
    object sqlZakupKOLIKO_L: TFloatField
      FieldName = 'KOLIKO_L'
    end
  end
end
