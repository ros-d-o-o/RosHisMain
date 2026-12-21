object frmAvansiTRR: TfrmAvansiTRR
  Left = -4
  Top = -4
  Caption = 'frmAvansiTRR'
  ClientHeight = 970
  ClientWidth = 1280
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = True
  Position = poScreenCenter
  PixelsPerInch = 96
  TextHeight = 13
  object StatusBar1: TStatusBar
    Left = 0
    Top = 951
    Width = 1280
    Height = 19
    Panels = <>
    ExplicitTop = 958
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 1280
    Height = 41
    Align = alTop
    Caption = 'SEZNAM PREJETIH AVANSOV'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 0
  end
  object pnlGlava: TPanel
    Left = 0
    Top = 41
    Width = 1280
    Height = 98
    Align = alTop
    TabOrder = 1
    object Label10: TLabel
      Left = 18
      Top = 41
      Width = 25
      Height = 13
      Caption = 'Izbira'
    end
    object Label3: TLabel
      Left = 18
      Top = 12
      Width = 30
      Height = 13
      Caption = 'Status'
    end
    object Label1: TLabel
      Left = 18
      Top = 65
      Width = 52
      Height = 13
      Caption = 'Od datuma'
    end
    object Label2: TLabel
      Left = 207
      Top = 65
      Width = 52
      Height = 13
      Caption = 'Do datuma'
    end
    object rgOblika: TRadioGroup
      Left = 88
      Top = 26
      Width = 277
      Height = 34
      Columns = 2
      ItemIndex = 0
      Items.Strings = (
        'Datumu pla'#269'ila'
        'Datum prenosa')
      TabOrder = 3
    end
    object cbStatus: TComboBox
      Left = 88
      Top = 8
      Width = 145
      Height = 21
      ItemHeight = 13
      TabOrder = 0
      Text = 'cbStatus'
      Items.Strings = (
        'Odprti avansi'
        'Zaklju'#269'eni avansi'
        'VSI Avansi'
        'Izlo'#269'eni')
    end
    object DatumOd: TwwDBDateTimePicker
      Left = 88
      Top = 61
      Width = 97
      Height = 21
      CalendarAttributes.Font.Charset = DEFAULT_CHARSET
      CalendarAttributes.Font.Color = clWindowText
      CalendarAttributes.Font.Height = -11
      CalendarAttributes.Font.Name = 'MS Sans Serif'
      CalendarAttributes.Font.Style = []
      Epoch = 1950
      ShowButton = True
      TabOrder = 1
      DisplayFormat = 'DD.MM.YYYY'
    end
    object DatumDo: TwwDBDateTimePicker
      Left = 269
      Top = 61
      Width = 97
      Height = 21
      CalendarAttributes.Font.Charset = DEFAULT_CHARSET
      CalendarAttributes.Font.Color = clWindowText
      CalendarAttributes.Font.Height = -11
      CalendarAttributes.Font.Name = 'MS Sans Serif'
      CalendarAttributes.Font.Style = []
      Epoch = 1950
      ShowButton = True
      TabOrder = 2
      DisplayFormat = 'DD.MM.YYYY'
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 139
    Width = 1280
    Height = 31
    Align = alTop
    TabOrder = 3
    object btnBrisanje: TSpeedButton
      Left = 281
      Top = 3
      Width = 100
      Height = 25
      Hint = 'Brisanje prene'#353'enaga avansa iz rezervacije'
      Caption = 'Brisi prenos'
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000010000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00393333339333
        339933FF33338F3333F83993888998888993388FFFF88FFFF883339900000000
        9933338888888888883333399FFFFFF998333338F33333338F33333099FFFF99
        08333338F3FF3FFF8F333330F990099F08333338F88388838F333330FF9F99FF
        08333FF8F3FFFF3F8FFF9990F009900F09938888F8888383888F3990FFF99FFF
        09993888F3FF3FFF88883330F090090003333338F883888883333330F99F0990
        33333338F3FF8F38F3333330990F0F9933333338F8838F88FF3333399FFF0039
        93333338FFFF88388FF33399000003339933338888888F3388FF399333399333
        3993388333388333388399333339333333998333333833333338}
      NumGlyphs = 2
      ParentShowHint = False
      ShowHint = True
      OnClick = btnBrisanjeClick
    end
    object btnRezerviraj: TSpeedButton
      Left = 150
      Top = 3
      Width = 130
      Height = 25
      Hint = 'Ro'#269'ni prenos nerazporejenega avansa v rezervacijo'
      Caption = 'Ro'#269'ni prenos'
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000010000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00555555555555
        555555555555555555555555555555555555555555FF55555555555559055555
        55555555577FF5555555555599905555555555557777F5555555555599905555
        555555557777FF5555555559999905555555555777777F555555559999990555
        5555557777777FF5555557990599905555555777757777F55555790555599055
        55557775555777FF5555555555599905555555555557777F5555555555559905
        555555555555777FF5555555555559905555555555555777FF55555555555579
        05555555555555777FF5555555555557905555555555555777FF555555555555
        5990555555555555577755555555555555555555555555555555}
      NumGlyphs = 2
      ParentShowHint = False
      ShowHint = True
      OnClick = btnRezervirajClick
    end
    object btnVsebinaRez: TSpeedButton
      Left = 625
      Top = 3
      Width = 90
      Height = 25
      Hint = 'Vsebina rezervacije'
      Caption = 'Vsebina rez.'
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000010000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        33033333333333333F7F3333333333333000333333333333F777333333333333
        000333333333333F777333333333333000333333333333F77733333333333300
        033333333FFF3F777333333700073B703333333F7773F77733333307777700B3
        33333377333777733333307F8F8F7033333337F333F337F3333377F8F9F8F773
        3333373337F3373F3333078F898F870333337F33F7FFF37F333307F99999F703
        33337F377777337F3333078F898F8703333373F337F33373333377F8F9F8F773
        333337F3373337F33333307F8F8F70333333373FF333F7333333330777770333
        333333773FF77333333333370007333333333333777333333333}
      NumGlyphs = 2
      ParentShowHint = False
      ShowHint = True
      OnClick = btnVsebinaRezClick
    end
    object btnSeznamRez: TSpeedButton
      Left = 715
      Top = 3
      Width = 90
      Height = 25
      Hint = 'Seznam rezervacija'
      Caption = 'Seznam'
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000010000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        333333333333333333FF33333333333330003FF3FFFFF3333777003000003333
        300077F777773F333777E00BFBFB033333337773333F7F33333FE0BFBF000333
        330077F3337773F33377E0FBFBFBF033330077F3333FF7FFF377E0BFBF000000
        333377F3337777773F3FE0FBFBFBFBFB039977F33FFFFFFF7377E0BF00000000
        339977FF777777773377000BFB03333333337773FF733333333F333000333333
        3300333777333333337733333333333333003333333333333377333333333333
        333333333333333333FF33333333333330003333333333333777333333333333
        3000333333333333377733333333333333333333333333333333}
      NumGlyphs = 2
      ParentShowHint = False
      ShowHint = True
      OnClick = btnSeznamRezClick
    end
    object btnAvansi: TSpeedButton
      Left = 20
      Top = 3
      Width = 130
      Height = 25
      Hint = 'Prenos vseh nerazporejenih avansov v rezervacije'
      Caption = 'Automatski prenos'
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000010000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00555555555555
        555555555555555555555555555555555555555555FF55555555555559055555
        55555555577FF5555555555599905555555555557777F5555555555599905555
        555555557777FF5555555559999905555555555777777F555555559999990555
        5555557777777FF5555557990599905555555777757777F55555790555599055
        55557775555777FF5555555555599905555555555557777F5555555555559905
        555555555555777FF5555555555559905555555555555777FF55555555555579
        05555555555555777FF5555555555557905555555555555777FF555555555555
        5990555555555555577755555555555555555555555555555555}
      NumGlyphs = 2
      ParentShowHint = False
      ShowHint = True
      OnClick = btnAvansiClick
    end
    object SpeedButton1: TSpeedButton
      Left = 483
      Top = 3
      Width = 100
      Height = 25
      Hint = 'Izlo'#269'itev avansa iz seznama prejetih avansov'
      Caption = 'Izlo'#269'i avans'
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000010000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333000000000
        3333333777777777F3333330F777777033333337F3F3F3F7F3333330F0808070
        33333337F7F7F7F7F3333330F080707033333337F7F7F7F7F3333330F0808070
        33333337F7F7F7F7F3333330F080707033333337F7F7F7F7F3333330F0808070
        333333F7F7F7F7F7F3F33030F080707030333737F7F7F7F7F7333300F0808070
        03333377F7F7F7F773333330F080707033333337F7F7F7F7F333333070707070
        33333337F7F7F7F7FF3333000000000003333377777777777F33330F88877777
        0333337FFFFFFFFF7F3333000000000003333377777777777333333330777033
        3333333337FFF7F3333333333000003333333333377777333333}
      NumGlyphs = 2
      ParentShowHint = False
      ShowHint = True
      OnClick = SpeedButton1Click
    end
    object SpeedButton2: TSpeedButton
      Left = 382
      Top = 3
      Width = 100
      Height = 25
      Hint = 'Sprememba statusa avansa'
      Caption = 'V '#269'akanje'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000010000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        3333333333FFFFF3333333333000003333333333F77777FFF333333009999900
        3333333777777777FF33330998FFF899033333777333F3777FF33099FFFCFFF9
        903337773337333777F3309FFFFFFFCF9033377333F3337377FF098FF0FFFFFF
        890377F3373F3333377F09FFFF0FFFFFF90377F3F373FFFFF77F09FCFFF90000
        F90377F733377777377F09FFFFFFFFFFF90377F333333333377F098FFFFFFFFF
        890377FF3F33333F3773309FCFFFFFCF9033377F7333F37377F33099FFFCFFF9
        90333777FF37F3377733330998FCF899033333777FF7FF777333333009999900
        3333333777777777333333333000003333333333377777333333}
      NumGlyphs = 2
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      OnClick = SpeedButton2Click
    end
  end
  object Panel3: TPanel
    Left = 0
    Top = 910
    Width = 1280
    Height = 41
    Align = alBottom
    TabOrder = 4
    ExplicitTop = 917
    object BitBtn1: TBitBtn
      Left = 488
      Top = 8
      Width = 75
      Height = 25
      TabOrder = 0
      Kind = bkCancel
    end
    object Panel4: TPanel
      Left = 0
      Top = 1
      Width = 257
      Height = 39
      TabOrder = 1
      object Label14: TLabel
        Left = 9
        Top = 15
        Width = 92
        Height = 13
        Caption = 'Iskanje po pla'#269'niku'
      end
      object edtSearch: TEdit
        Left = 112
        Top = 11
        Width = 121
        Height = 21
        CharCase = ecUpperCase
        Enabled = False
        TabOrder = 0
        Text = 'EDTSEARCH'
      end
    end
    object btnTiskaj: TBitBtn
      Left = 388
      Top = 8
      Width = 80
      Height = 25
      Caption = 'Tiskaj'
      TabOrder = 2
      Visible = False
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
  end
  object grdNapot: TwwDBGrid
    Left = 0
    Top = 170
    Width = 1280
    Height = 740
    Selected.Strings = (
      'Stats_opis'#9'18'#9'Status'
      'PLACNIK'#9'35'#9'Pla'#269'nik'
      'SKLIC'#9'22'#9'Sklic'
      'ZNESEK'#9'10'#9'Znesek'
      'OZNAKA'#9'5'#9'Valuta'
      'REZERVACIJA_ID'#9'10'#9'Rezervacija'
      'DATUM_UPDATE'#9'14'#9'Datum prenosa'
      'DATUM_PLACILA'#9'10'#9'Datum pla'#269'ila'
      'OPOMBA'#9'36'#9'Opomba'
      'BESEDILO'#9'36'#9'Besedilo'
      'BANKA'#9'35'#9'Banka'
      'PARTIJA'#9'10'#9'Partija'
      'TRRACUN'#9'18'#9'TR ra'#269'un'
      'NAZIV'#9'30'#9'Prenesel')
    IniAttributes.Delimiter = ';;'
    TitleColor = clBtnFace
    FixedCols = 0
    ShowHorzScrollBar = True
    Align = alClient
    DataSource = dsAvansi
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit, dgWordWrap]
    ParentFont = False
    TabOrder = 2
    TitleAlignment = taLeftJustify
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    TitleLines = 1
    TitleButtons = True
    OnCalcCellColors = grdNapotCalcCellColors
    OnCalcTitleAttributes = grdNapotCalcTitleAttributes
    OnTitleButtonClick = grdNapotTitleButtonClick
    OnDblClick = grdNapotDblClick
    OnEnter = grdNapotEnter
    OnKeyDown = grdNapotKeyDown
    OnKeyPress = grdNapotKeyPress
    ExplicitHeight = 747
  end
  object pnlOpomba: TPanel
    Left = 384
    Top = 300
    Width = 463
    Height = 87
    BevelInner = bvRaised
    TabOrder = 6
    Visible = False
    OnExit = pnlOpombaExit
    object Label23: TLabel
      Left = 8
      Top = 8
      Width = 47
      Height = 13
      Caption = 'Opomba'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object BitBtn2: TBitBtn
      Left = 326
      Top = 54
      Width = 75
      Height = 25
      Caption = 'OK'
      Default = True
      TabOrder = 0
      OnClick = BitBtn2Click
      Glyph.Data = {
        DE010000424DDE01000000000000760000002800000024000000120000000100
        0400000000006801000000000000000000001000000010000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        3333333333333333333333330000333333333333333333333333F33333333333
        00003333344333333333333333388F3333333333000033334224333333333333
        338338F3333333330000333422224333333333333833338F3333333300003342
        222224333333333383333338F3333333000034222A22224333333338F338F333
        8F33333300003222A3A2224333333338F3838F338F33333300003A2A333A2224
        33333338F83338F338F33333000033A33333A222433333338333338F338F3333
        0000333333333A222433333333333338F338F33300003333333333A222433333
        333333338F338F33000033333333333A222433333333333338F338F300003333
        33333333A222433333333333338F338F00003333333333333A22433333333333
        3338F38F000033333333333333A223333333333333338F830000333333333333
        333A333333333333333338330000333333333333333333333333333333333333
        0000}
      NumGlyphs = 2
    end
    object edOpomba: TEdit
      Left = 10
      Top = 26
      Width = 439
      Height = 24
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
    end
  end
  object sqlAvansi: TFDQuery
    OnCalcFields = sqlAvansiCalcFields
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select EUVOZPLACIL.*, VALUTA.OZNAKA, OSEBJE.NAZIV'
      'from EUVOZPLACIL,VALUTA,OSEBJE'
      'where EUVOZPLACIL.VALUTA_ID = VALUTA.VALUTA_ID'
      '  and EUVOZPLACIL.OSEBA_ID = OSEBJE.OSEBA_ID(+)')
    ValidateWithMask = True
    Left = 582
    Top = 77
    object sqlAvansiStats_opis: TStringField
      DisplayLabel = 'Status'
      DisplayWidth = 18
      FieldKind = fkCalculated
      FieldName = 'Stats_opis'
      Calculated = True
    end
    object sqlAvansiPLACNIK: TStringField
      DisplayLabel = 'Pla'#269'nik'
      DisplayWidth = 35
      FieldName = 'PLACNIK'

      Size = 35
    end
    object sqlAvansiSKLIC: TStringField
      DisplayLabel = 'Sklic'
      DisplayWidth = 22
      FieldName = 'SKLIC'

      Size = 22
    end
    object sqlAvansiZNESEK: TFloatField
      DisplayLabel = 'Znesek'
      DisplayWidth = 10
      FieldName = 'ZNESEK'

      DisplayFormat = '##,###,##0.00'
    end
    object sqlAvansiOZNAKA: TStringField
      DisplayLabel = 'Valuta'
      DisplayWidth = 5
      FieldName = 'OZNAKA'

      Size = 5
    end
    object sqlAvansiREZERVACIJA_ID: TFloatField
      DisplayLabel = 'Rezervacija'
      DisplayWidth = 10
      FieldName = 'REZERVACIJA_ID'

    end
    object sqlAvansiDATUM_UPDATE: TDateTimeField
      DisplayLabel = 'Datum prenosa'
      DisplayWidth = 14
      FieldName = 'DATUM_UPDATE'

    end
    object sqlAvansiDATUM_PLACILA: TDateTimeField
      DisplayLabel = 'Datum pla'#269'ila'
      DisplayWidth = 10
      FieldName = 'DATUM_PLACILA'

    end
    object sqlAvansiOPOMBA: TStringField
      DisplayLabel = 'Opomba'
      DisplayWidth = 36
      FieldName = 'OPOMBA'
      Size = 200
    end
    object sqlAvansiBESEDILO: TStringField
      DisplayLabel = 'Besedilo'
      DisplayWidth = 36
      FieldName = 'BESEDILO'

      Size = 36
    end
    object sqlAvansiBANKA: TStringField
      DisplayLabel = 'Banka'
      DisplayWidth = 35
      FieldName = 'BANKA'

      Size = 35
    end
    object sqlAvansiPARTIJA: TStringField
      DisplayLabel = 'Partija'
      DisplayWidth = 10
      FieldName = 'PARTIJA'

      Size = 10
    end
    object sqlAvansiTRRACUN: TStringField
      DisplayLabel = 'TR ra'#269'un'
      DisplayWidth = 18
      FieldName = 'TRRACUN'

      Size = 18
    end
    object sqlAvansiNAZIV: TStringField
      DisplayLabel = 'Prenesel'
      DisplayWidth = 30
      FieldName = 'NAZIV'
      Size = 50
    end
    object sqlAvansiVALUTA_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'VALUTA_ID'

      Visible = False
    end
    object sqlAvansiPLACILO_AI: TFloatField
      FieldName = 'PLACILO_AI'

      Visible = False
    end
    object sqlAvansiSTATUS: TFloatField
      FieldName = 'STATUS'

      Visible = False
    end
    object sqlAvansiOSEBA_ID: TFloatField
      FieldName = 'OSEBA_ID'
      Visible = False
    end
  end
  object dsAvansi: TwwDataSource
    DataSet = sqlAvansi
    Left = 668
    Top = 75
  end
  object sqlAV: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select PLACILO_AI, SKLIC, PLACNIK,ZNESEK, VALUTA_ID, DATUM_PLACI' +
        'LA'
      'from EUVOZPLACIL'
      'where NVL(STATUS,0) = 0')
    Left = 752
    Top = 77
    object sqlAVPLACILO_AI: TFloatField
      FieldName = 'PLACILO_AI'
    end
    object sqlAVSKLIC: TStringField
      FieldName = 'SKLIC'
      Size = 22
    end
    object sqlAVPLACNIK: TStringField
      FieldName = 'PLACNIK'
      Size = 35
    end
    object sqlAVZNESEK: TFloatField
      FieldName = 'ZNESEK'
    end
    object sqlAVVALUTA_ID: TFloatField
      FieldName = 'VALUTA_ID'
    end
    object sqlAVDATUM_PLACILA: TDateTimeField
      FieldName = 'DATUM_PLACILA'
    end
  end
end
