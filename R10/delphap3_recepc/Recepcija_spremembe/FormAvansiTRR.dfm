object frmAvansiTRR: TfrmAvansiTRR
  Left = 32
  Top = 86
  Width = 977
  Height = 557
  Caption = 'frmAvansiTRR'
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poScreenCenter
  PixelsPerInch = 96
  TextHeight = 13
  object StatusBar1: TStatusBar
    Left = 0
    Top = 511
    Width = 969
    Height = 19
    Panels = <>
    SimplePanel = False
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 969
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
    Width = 969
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
      Caption = 'Od datuma'
    end
    object rgOblika: TRadioGroup
      Left = 88
      Top = 26
      Width = 277
      Height = 34
      Columns = 2
      ItemIndex = 0
      Items.Strings = (
        'Datumu plaila'
        'Datum prenosa')
      TabOrder = 3
    end
    object cbStatus: TComboBox
      Left = 88
      Top = 8
      Width = 145
      Height = 21
      ItemHeight = 13
      Items.Strings = (
        'Odprti avansi'
        'Zakljueni avansi'
        'VSI Avansi')
      TabOrder = 0
      Text = 'cbStatus'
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
    Width = 969
    Height = 31
    Align = alTop
    TabOrder = 3
    object btnBrisanje: TSpeedButton
      Left = 281
      Top = 3
      Width = 100
      Height = 25
      Hint = 'Brisanje preneaenaga avansa iz rezervacije'
      Caption = 'Brisi avans'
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
      Hint = 'Roni prenos nerazporejenega avansa v rezervacijo'
      Caption = 'Roni prenos avansa'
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
      Left = 420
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
      Left = 510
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
  end
  object Panel3: TPanel
    Left = 0
    Top = 470
    Width = 969
    Height = 41
    Align = alBottom
    TabOrder = 4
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
      Width = 209
      Height = 39
      TabOrder = 1
      object Label14: TLabel
        Left = 9
        Top = 15
        Width = 34
        Height = 13
        Caption = 'Iskanje'
      end
      object edtSearch: TEdit
        Left = 64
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
    Width = 969
    Height = 300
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
    IndicatorColor = icBlack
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
      FieldName = 'Stats_opis'
      Calculated = True
    end
    object sqlAvansiPLACNIK: TStringField
      DisplayLabel = 'Planik'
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
      DisplayLabel = 'Datum plaila'
      DisplayWidth = 10
      FieldName = 'DATUM_PLACILA'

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
      DisplayLabel = 'TR raun'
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
