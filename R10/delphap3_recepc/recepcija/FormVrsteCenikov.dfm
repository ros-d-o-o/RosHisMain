object frmVrsteCenikov: TfrmVrsteCenikov
  Left = 235
  Top = 164
  Caption = 'frmVrsteCenikov'
  ClientHeight = 562
  ClientWidth = 1226
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = True
  Position = poScreenCenter
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object StatusBar1: TStatusBar
    Left = 0
    Top = 543
    Width = 1226
    Height = 19
    Panels = <>
    ExplicitTop = 389
  end
  object pnlGlava: TPanel
    Left = 0
    Top = 0
    Width = 1226
    Height = 41
    Align = alTop
    Caption = 'VRSTE CENIKOV'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 1
  end
  object grdCeniki: TwwDBGrid
    Left = 0
    Top = 41
    Width = 1226
    Height = 315
    Selected.Strings = (
      'NAZIV'#9'30'#9'Naziv'#9'F'
      'CENIK_ID'#9'8'#9#352'ifra'#9'F'
      'VRSTA'#9'6'#9'Vrsta'#9'F'
      'NazivTG'#9'20'#9'Tip gosta'#9'F'
      'NazivTP'#9'20'#9'Tip programa'#9'F'
      'NazivPK'#9'20'#9'Prodajni kanal'#9'F'
      'WEB'#9'6'#9'Splet'#9'F'
      'PONUDBA'#9'7'#9'Ponudba'#9'F'
      'VELJA_OD'#9'12'#9'Velja od'#9'F'
      'VELJA_DO'#9'12'#9'Velja do'#9'F'
      'PRIHODI_OB'#9'6'#9'Prihodi'#9'F'
      'NOCITEV_MIN'#9'7'#9'Min no'#269'i'#9'F'
      'NOCITEV_MAX'#9'7'#9'Max no'#269'i'#9'F')
    IniAttributes.Delimiter = ';;'
    TitleColor = clBtnFace
    OnRowChanged = grdCenikiRowChanged
    FixedCols = 0
    ShowHorzScrollBar = True
    Align = alClient
    BorderStyle = bsNone
    DataSource = dsCeniki
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    Options = [dgEditing, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit, dgWordWrap]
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
    OnCalcTitleAttributes = grdCenikiCalcTitleAttributes
    OnTitleButtonClick = grdCenikiTitleButtonClick
    OnDblClick = grdCenikiDblClick
    OnKeyDown = grdCenikiKeyDown
    OnKeyPress = edtSearchKeyPress
    ExplicitHeight = 236
  end
  object pnlIzbira: TPanel
    Left = 0
    Top = 508
    Width = 1226
    Height = 35
    Align = alBottom
    TabOrder = 3
    ExplicitTop = 354
    object btnOpomba: TSpeedButton
      Left = 1130
      Top = 1
      Width = 95
      Height = 33
      Align = alRight
      Caption = 'Opomba'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      Glyph.Data = {
        36050000424D3605000000000000360400002800000010000000100000000100
        08000000000000010000C40E0000C40E0000000100000001000000000000FFFF
        FF00C3757500CD7E7E00E1919100F6A6A600E79C9C00E9A0A000EAA3A300FFB3
        B300E4A1A000ECA7A700EFACAC00EFADAD00F4B6B600F3B5B500B3686600C477
        7400F2B5B200A95B5500E8979000C8746A00CF877F00CE898200E7A39C00EECB
        C60091453800CF736300B5625000ECB3A6009C786F00FBD3C900F1D3CC009C46
        2F009D543F009A554200C36B5400F5C8BC00933F2600AF766300EBAF9C00F0C3
        B500A7614700DFA79300EFB39B00C89A8700F6CBBA00FBD6C800E3C4B700DBB6
        A600F2E5DF00F9F2EF0086533A00A673590096695300976A5400A77B6500CC99
        7F00D2A58F009A7B6B00D9B29F00DFBFAF00FBD9C800E5CCBF00918B8800F8D5
        C200ECD9CF00C9896000F2C8AE00B96D3A00C06D3000D3936000C9906300945A
        2400F5D3B300F8DDC000DC760000F6DCBC00F8DDBE00967C5900F4940A00FDEB
        D200F9A92D00FFF9EE00FFC75C00F7C35E00F9E4BD00FFF7E400FFE29300C2B4
        8F00FDEDBE00FCF1C5008B750000A4A676006E8800007A97050099B35D00AAC6
        7F00729A4C00749D50003295180026850F0032932000399924003B9D2A003CA3
        2C003FAF300035A02900309E2B000C9708000E9A0A00109F100040B340007FCC
        7F00AFDFAF0043BF48003BBF44001DB630001AB32E0078E689006EE6840073EC
        8D0065EC85003BD3610041D9670048E171004EE777007BFFA40061FA940068FF
        9A00BFBFBF00ADADAD009999990094949400909090008E8E8E007E7E7E007878
        7800737373000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000010101727171
        72010101333834363D01010101707576700101013787868A3B32010101707C7B
        700101434986838885397270706F7E7D6F70645C4C4F8289843A7174787A8180
        7D7B765E505559403533717377797F817E7C755F545852453301726B656D797A
        6E666C605852463301013F1A2B6A7778694B0A1E48473301010127165A677374
        6812411B3201010101012620576162635D0F2F053F01010101012101532C1D08
        0D0E1F093A01010101012319514A18070C0F3E143F01010101012D105B280406
        0B2E25240101010101013322174D56444E29153001010101010101322A130203
        111C31010101010101010101014239393C330101010101010101}
      ParentFont = False
      OnClick = btnOpombaClick
      ExplicitLeft = 728
      ExplicitHeight = 29
    end
    object BitBtn1: TBitBtn
      Left = 518
      Top = 6
      Width = 75
      Height = 25
      TabOrder = 0
      Kind = bkClose
    end
    object Panel4: TPanel
      Left = 1
      Top = 1
      Width = 209
      Height = 33
      Caption = 'Panel4'
      TabOrder = 1
      object Label14: TLabel
        Left = 9
        Top = 10
        Width = 34
        Height = 13
        Caption = 'Iskanje'
      end
      object edtSearch: TEdit
        Left = 60
        Top = 6
        Width = 121
        Height = 21
        CharCase = ecUpperCase
        TabOrder = 0
        Text = 'EDTSEARCH'
        OnKeyPress = edtSearchKeyPress
      end
    end
    object Panel1: TPanel
      Left = 211
      Top = 1
      Width = 185
      Height = 33
      TabOrder = 2
      object cbNeaktiv: TCheckBox
        Left = 21
        Top = 8
        Width = 150
        Height = 17
        Caption = 'Prika'#382'i neaktivne cenike'
        TabOrder = 0
        OnClick = cbNeaktivClick
      end
    end
  end
  object wwDBLookupCombo1: TwwDBLookupCombo
    Left = 500
    Top = 116
    Width = 121
    Height = 21
    DropDownAlignment = taLeftJustify
    Selected.Strings = (
      'NAZIV'#9'30'#9'NAZIV'#9'F')
    DataField = 'TIP_GOST_ID'
    DataSource = dsCeniki
    LookupTable = sqlTG
    LookupField = 'TIP_GOST_ID'
    TabOrder = 4
    AutoDropDown = False
    ShowButton = True
    PreciseEditRegion = False
    AllowClearKey = False
  end
  object wwDBLookupCombo2: TwwDBLookupCombo
    Left = 500
    Top = 138
    Width = 121
    Height = 21
    DropDownAlignment = taLeftJustify
    Selected.Strings = (
      'NAZIV'#9'30'#9'NAZIV'#9'F')
    DataField = 'TIP_PROGRAM_ID'
    DataSource = dsCeniki
    LookupTable = sqlTP
    LookupField = 'TIP_PROGRAM_ID'
    TabOrder = 5
    AutoDropDown = False
    ShowButton = True
    PreciseEditRegion = False
    AllowClearKey = False
  end
  object wwDBLookupCombo3: TwwDBLookupCombo
    Left = 500
    Top = 160
    Width = 121
    Height = 21
    DropDownAlignment = taLeftJustify
    Selected.Strings = (
      'NAZIV'#9'30'#9'NAZIV'#9'F')
    DataField = 'TIP_PK_ID'
    DataSource = dsCeniki
    LookupTable = sqlPK
    LookupField = 'TIP_PK_ID'
    TabOrder = 6
    AutoDropDown = False
    ShowButton = True
    PreciseEditRegion = False
    AllowClearKey = False
  end
  object Panel2: TPanel
    Left = 0
    Top = 386
    Width = 1226
    Height = 122
    Align = alBottom
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 7
    ExplicitTop = 440
    object Panel5: TPanel
      Left = 1
      Top = 1
      Width = 140
      Height = 120
      Align = alLeft
      BevelOuter = bvNone
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      object btnDodajanjePopust: TSpeedButton
        Left = 30
        Top = 15
        Width = 75
        Height = 25
        Caption = 'Novo'
        Glyph.Data = {
          76010000424D7601000000000000760000002800000020000000100000000100
          0400000000000001000000000000000000001000000010000000000000000000
          800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF0033333333B333
          333B33FF33337F3333F73BB3777BB7777BB3377FFFF77FFFF77333B000000000
          0B3333777777777777333330FFFFFFFF07333337F33333337F333330FFFFFFFF
          07333337F33333337F333330FFFFFFFF07333337F33333337F333330FFFFFFFF
          07333FF7F33333337FFFBBB0FFFFFFFF0BB37777F3333333777F3BB0FFFFFFFF
          0BBB3777F3333FFF77773330FFFF000003333337F333777773333330FFFF0FF0
          33333337F3337F37F3333330FFFF0F0B33333337F3337F77FF333330FFFF003B
          B3333337FFFF77377FF333B000000333BB33337777777F3377FF3BB3333BB333
          3BB33773333773333773B333333B3333333B7333333733333337}
        NumGlyphs = 2
        OnClick = btnDodajanjePopustClick
      end
      object btnSpreminjanjePopust: TSpeedButton
        Left = 30
        Top = 40
        Width = 75
        Height = 25
        Caption = 'Vsebina'
        Glyph.Data = {
          76010000424D7601000000000000760000002800000020000000100000000100
          0400000000000001000000000000000000001000000010000000000000000000
          800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00555555555555
          5555555555555555555555555555555555555555555555555555555555555555
          555555555555555555555555555555555555555FFFFFFFFFF555550000000000
          55555577777777775F55500B8B8B8B8B05555775F555555575F550F0B8B8B8B8
          B05557F75F555555575F50BF0B8B8B8B8B0557F575FFFFFFFF7F50FBF0000000
          000557F557777777777550BFBFBFBFB0555557F555555557F55550FBFBFBFBF0
          555557F555555FF7555550BFBFBF00055555575F555577755555550BFBF05555
          55555575FFF75555555555700007555555555557777555555555555555555555
          5555555555555555555555555555555555555555555555555555}
        NumGlyphs = 2
        OnClick = btnSpreminjanjePopustClick
      end
      object btnBrisanjePopust: TSpeedButton
        Left = 30
        Top = 65
        Width = 75
        Height = 25
        Caption = 'Brisanje'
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
        OnClick = btnBrisanjePopustClick
      end
    end
    object grdPopust: TDBGrid
      Left = 141
      Top = 1
      Width = 1084
      Height = 120
      Align = alClient
      BorderStyle = bsNone
      DataSource = frmPogPopust.dsPopust
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
      ParentFont = False
      TabOrder = 1
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -11
      TitleFont.Name = 'MS Sans Serif'
      TitleFont.Style = []
      OnDblClick = grdPopustDblClick
      OnKeyDown = grdPopustKeyDown
      Columns = <
        item
          Expanded = False
          FieldName = 'POPUST_ID'
          Title.Caption = 'Popust'
          Width = 46
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'NazivPopusta'
          Title.Caption = 'Naziv popusta'
          Width = 169
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'ODSTOTEK'
          Title.Caption = 'Procent'
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'ZNESEK'
          Title.Caption = 'Zneskovno'
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'Valuta'
          Title.Caption = 'Val'
          Width = 28
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'VrstaPop'
          Title.Caption = 'Vrsta'
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'LETO_OD'
          Title.Caption = 'Od leta'
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'LETO_DO'
          Title.Caption = 'Do leta'
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'DodLezisce'
          Title.Caption = 'Na le'#382'i'#353#269'e'
          Visible = True
        end>
    end
  end
  object Panel3: TPanel
    Left = 0
    Top = 356
    Width = 1226
    Height = 30
    Align = alBottom
    Caption = 'PRIJAVNI POPUSTI NA CENIKU'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 8
    ExplicitTop = 399
  end
  object sqlCeniki: TFDQuery
    BeforeEdit = sqlCenikiBeforeEdit
    BeforePost = sqlCenikiBeforePost
    AfterPost = sqlCenikiAfterPost
    BeforeDelete = sqlCenikiBeforeDelete
    OnNewRecord = sqlCenikiNewRecord
    ConnectionName = 'DBRECEPC'
    UpdateOptions.RequestLive = True
    SQL.Strings = (
      'select *'
      'from VRSTA_CENIKA'
      'where REC_ZDR=:R_Z'
      'order by CENIK_ID DESC')
    ControlType.Strings = (
      'WEB;CheckBox;1;0'
      'PONUDBA;CheckBox;1;0'
      'NazivTG;CustomEdit;wwDBLookupCombo1'
      'NazivTP;CustomEdit;wwDBLookupCombo2'
      'NazivPK;CustomEdit;wwDBLookupCombo3')
    ValidateWithMask = True
    Left = 244
    Top = 5
    ParamData = <
      item
        DataType = ftInteger
        Name = 'R_Z'
        ParamType = ptUnknown
        Value = 1
      end>
    object sqlCenikiNAZIV: TStringField
      DisplayLabel = 'Naziv'
      DisplayWidth = 30
      FieldName = 'NAZIV'

      Size = 30
    end
    object sqlCenikiCENIK_ID: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = #352'ifra'
      DisplayWidth = 8
      FieldName = 'CENIK_ID'

    end
    object sqlCenikiVRSTA: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Vrsta'
      DisplayWidth = 6
      FieldName = 'VRSTA'

    end
    object sqlCenikiNazivTG: TStringField
      DisplayLabel = 'Tip gosta'
      DisplayWidth = 20
      FieldKind = fkLookup
      FieldName = 'NazivTG'
      LookupDataSet = sqlTG
      LookupKeyFields = 'TIP_GOST_ID'
      LookupResultField = 'NAZIV'
      KeyFields = 'TIP_GOST_ID'
      Size = 30
      Lookup = True
    end
    object sqlCenikiNazivTP: TStringField
      DisplayLabel = 'Tip programa'
      DisplayWidth = 20
      FieldKind = fkLookup
      FieldName = 'NazivTP'
      LookupDataSet = sqlTP
      LookupKeyFields = 'TIP_PROGRAM_ID'
      LookupResultField = 'NAZIV'
      KeyFields = 'TIP_PROGRAM_ID'
      Size = 30
      Lookup = True
    end
    object sqlCenikiNazivPK: TStringField
      DisplayLabel = 'Prodajni kanal'
      DisplayWidth = 20
      FieldKind = fkLookup
      FieldName = 'NazivPK'
      LookupDataSet = sqlPK
      LookupKeyFields = 'TIP_PK_ID'
      LookupResultField = 'NAZIV'
      KeyFields = 'TIP_PK_ID'
      Size = 30
      Lookup = True
    end
    object sqlCenikiWEB: TFloatField
      DisplayLabel = 'Splet'
      DisplayWidth = 6
      FieldName = 'WEB'

    end
    object sqlCenikiPONUDBA: TFloatField
      DisplayLabel = 'Ponudba'
      DisplayWidth = 7
      FieldName = 'PONUDBA'

    end
    object sqlCenikiVELJA_OD: TDateTimeField
      DisplayLabel = 'Velja od'
      DisplayWidth = 12
      FieldName = 'VELJA_OD'

    end
    object sqlCenikiVELJA_DO: TDateTimeField
      DisplayLabel = 'Velja do'
      DisplayWidth = 12
      FieldName = 'VELJA_DO'

    end
    object sqlCenikiPRIHODI_OB: TStringField
      DisplayLabel = 'Prihodi'
      DisplayWidth = 6
      FieldName = 'PRIHODI_OB'

      Size = 10
    end
    object sqlCenikiNOCITEV_MIN: TFloatField
      DisplayLabel = 'Min no'#269'i'
      DisplayWidth = 7
      FieldName = 'NOCITEV_MIN'

    end
    object sqlCenikiNOCITEV_MAX: TFloatField
      DisplayLabel = 'Max no'#269'i'
      DisplayWidth = 7
      FieldName = 'NOCITEV_MAX'

    end
    object sqlCenikiREC_ZDR: TFloatField
      FieldName = 'REC_ZDR'

      Visible = False
    end
    object sqlCenikiTIP_GOST_ID: TFloatField
      FieldName = 'TIP_GOST_ID'

      Visible = False
    end
    object sqlCenikiTIP_PROGRAM_ID: TFloatField
      FieldName = 'TIP_PROGRAM_ID'

      Visible = False
    end
    object sqlCenikiTIP_PK_ID: TFloatField
      FieldName = 'TIP_PK_ID'

      Visible = False
    end
  end
  object dsCeniki: TwwDataSource
    DataSet = sqlCeniki
    OnDataChange = dsCenikiDataChange
    Left = 294
    Top = 5
  end
  object sqlTG: TFDQuery
    ConnectionName = 'DBRECEPC'
    DataSource = dsCeniki
    SQL.Strings = (
      'select 0 as TIP_GOST_ID,'#39'   -----   '#39' as NAZIV from dual'
      'union'
      'select TIP_GOST_ID, NAZIV from TIP_GOST'
      'where NEAKTIVNO is null')
    ValidateWithMask = True
    Left = 260
    Top = 104
  end
  object sqlTP: TFDQuery
    ConnectionName = 'DBRECEPC'
    DataSource = dsCeniki
    SQL.Strings = (
      'select 0 as TIP_PROGRAM_ID,'#39'   -----   '#39' as NAZIV from dual'
      'union'
      'select TIP_PROGRAM_ID, NAZIV from TIP_PROGRAM'
      'where NEAKTIVNO is null')
    ValidateWithMask = True
    Left = 322
    Top = 104
  end
  object sqlPK: TFDQuery
    ConnectionName = 'DBRECEPC'
    DataSource = dsCeniki
    SQL.Strings = (
      'select 0 as TIP_PK_ID,'#39'   -----   '#39' as NAZIV from dual'
      'union'
      'select TIP_PK_ID, NAZIV from TIP_PRODKANAL'
      'where NEAKTIVNO is null')
    ValidateWithMask = True
    Left = 380
    Top = 106
  end
end
