object frmPogodbeniCenik: TfrmPogodbeniCenik
  Left = 166
  Top = 38
  BorderIcons = [biSystemMenu, biMinimize, biMaximize, biHelp]
  Caption = 'Pogodbeni cenik'
  ClientHeight = 530
  ClientWidth = 1136
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  KeyPreview = True
  OldCreateOrder = True
  Position = poScreenCenter
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object DBGrid1: TDBGrid
    Left = 0
    Top = 141
    Width = 1136
    Height = 329
    Align = alClient
    BorderStyle = bsNone
    DataSource = dmPogodbe.dsSqlPogodbe
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
    ParentFont = False
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    OnDrawColumnCell = DBGrid1DrawColumnCell
    OnDblClick = DBGrid1DblClick
    OnEnter = DBGrid1Enter
    OnKeyPress = DBGrid1KeyPress
    Columns = <
      item
        Expanded = False
        FieldName = 'POGODBA_ID'
        Width = 50
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'POG_PARTNER_ID'
        Width = 50
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NAZIV'
        Width = 260
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DRZAVA'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'KON_OSEBA'
        Width = 170
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DAT_VELJ_OD'
        Width = 64
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DAT_VELJ_DO'
        Width = 64
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Soba'
        Width = 60
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DAT_POGODBA'
        Width = 64
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'PRODAJNIK'
        Width = 64
        Visible = True
      end>
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 511
    Width = 1136
    Height = 19
    Panels = <>
  end
  object Panel3: TPanel
    Left = 0
    Top = 41
    Width = 1136
    Height = 68
    Align = alTop
    TabOrder = 2
    object Label15: TLabel
      Left = 15
      Top = 15
      Width = 77
      Height = 13
      Caption = 'Seznam pogodb'
    end
    object Label1: TLabel
      Left = 15
      Top = 43
      Width = 31
      Height = 13
      Caption = 'Prika'#382'i'
    end
    object Label2: TLabel
      Left = 542
      Top = 44
      Width = 9
      Height = 13
      Caption = '---'
    end
    object rgPrikaz: TRadioGroup
      Left = 96
      Top = 29
      Width = 220
      Height = 33
      Columns = 2
      ItemIndex = 0
      Items.Strings = (
        'Aktivne pogodbe'
        'Vse pogodbe')
      TabOrder = 2
      OnClick = rgDrzavaClick
    end
    object rgDrzava: TRadioGroup
      Left = 96
      Top = 2
      Width = 220
      Height = 33
      Columns = 2
      ItemIndex = 0
      Items.Strings = (
        'Vse pogodbe'
        'Izbira dr'#382'ave')
      TabOrder = 0
      OnClick = rgDrzavaClick
    end
    object cmbDrzava: TwwDBLookupCombo
      Left = 328
      Top = 11
      Width = 240
      Height = 21
      DropDownAlignment = taLeftJustify
      Selected.Strings = (
        'NAZIV'#9'40'#9'Drzava'#9'F'
        'OZNAKA'#9'5'#9'Oznaka'#9'F')
      LookupTable = sqlDrzava
      LookupField = 'NAZIV'
      Options = [loColLines, loRowLines]
      Style = csDropDownList
      TabOrder = 1
      Visible = False
      AutoDropDown = False
      ShowButton = True
      PreciseEditRegion = False
      AllowClearKey = False
      OnChange = cmbDrzavaChange
    end
    object CheckBox1: TCheckBox
      Left = 328
      Top = 42
      Width = 114
      Height = 17
      Alignment = taLeftJustify
      Caption = 'Obdobje veljavnosti'
      TabOrder = 3
      OnClick = CheckBox1Click
    end
    object edDatumOd: TwwDBDateTimePicker
      Left = 456
      Top = 40
      Width = 85
      Height = 21
      CalendarAttributes.Font.Charset = DEFAULT_CHARSET
      CalendarAttributes.Font.Color = clWindowText
      CalendarAttributes.Font.Height = -11
      CalendarAttributes.Font.Name = 'MS Sans Serif'
      CalendarAttributes.Font.Style = []
      Epoch = 1950
      ShowButton = True
      TabOrder = 4
      UnboundDataType = wwDTEdtDate
    end
    object edDatumDo: TwwDBDateTimePicker
      Left = 554
      Top = 40
      Width = 85
      Height = 21
      CalendarAttributes.Font.Charset = DEFAULT_CHARSET
      CalendarAttributes.Font.Color = clWindowText
      CalendarAttributes.Font.Height = -11
      CalendarAttributes.Font.Name = 'MS Sans Serif'
      CalendarAttributes.Font.Style = []
      Epoch = 1950
      ShowButton = True
      TabOrder = 5
    end
  end
  object pnlIzbira: TPanel
    Left = 0
    Top = 470
    Width = 1136
    Height = 41
    Align = alBottom
    TabOrder = 3
    object BitBtn1: TBitBtn
      Left = 384
      Top = 8
      Width = 75
      Height = 25
      TabOrder = 0
      Kind = bkOK
    end
    object BitBtn2: TBitBtn
      Left = 472
      Top = 8
      Width = 75
      Height = 25
      TabOrder = 1
      Kind = bkCancel
    end
    object Panel4: TPanel
      Left = 0
      Top = 1
      Width = 209
      Height = 39
      TabOrder = 2
      object Label14: TLabel
        Left = 9
        Top = 13
        Width = 34
        Height = 13
        Caption = 'Iskanje'
      end
      object edtSearch: TEdit
        Left = 60
        Top = 9
        Width = 121
        Height = 21
        CharCase = ecUpperCase
        Enabled = False
        TabOrder = 0
        Text = 'EDTSEARCH'
      end
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 1136
    Height = 41
    Align = alTop
    Caption = 'SEZNAM POGODB'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 4
  end
  object pnlGumbi: TPanel
    Left = 0
    Top = 109
    Width = 1136
    Height = 32
    Align = alTop
    TabOrder = 5
    object btnNovi: TSpeedButton
      Left = 16
      Top = 4
      Width = 75
      Height = 25
      Caption = 'Nova'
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
      OnClick = btnNoviClick
    end
    object btnSpreminjanje: TSpeedButton
      Left = 92
      Top = 4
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
      OnClick = btnSpreminjanjeClick
    end
    object btnBrisanje: TSpeedButton
      Left = 168
      Top = 4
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
      OnClick = btnBrisanjeClick
    end
    object btnZakupi: TSpeedButton
      Left = 335
      Top = 4
      Width = 75
      Height = 25
      Caption = 'Zakupi'
      OnClick = btnZakupiClick
    end
    object btnOcenaAlotma: TSpeedButton
      Left = 411
      Top = 4
      Width = 75
      Height = 25
      Caption = 'Ocena alotma'
      Visible = False
      OnClick = btnOcenaAlotmaClick
    end
    object btnKopiranje: TSpeedButton
      Left = 251
      Top = 4
      Width = 75
      Height = 25
      Caption = 'Kopiraj'
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000010000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF003333330B7FFF
        FFB0333333777F3333773333330B7FFFFFB0333333777F3333773333330B7FFF
        FFB0333333777F3333773333330B7FFFFFB03FFFFF777FFFFF77000000000077
        007077777777777777770FFFFFFFF00077B07F33333337FFFF770FFFFFFFF000
        7BB07F3FF3FFF77FF7770F00F000F00090077F77377737777F770FFFFFFFF039
        99337F3FFFF3F7F777FF0F0000F0F09999937F7777373777777F0FFFFFFFF999
        99997F3FF3FFF77777770F00F000003999337F773777773777F30FFFF0FF0339
        99337F3FF7F3733777F30F08F0F0337999337F7737F73F7777330FFFF0039999
        93337FFFF7737777733300000033333333337777773333333333}
      NumGlyphs = 2
      ParentShowHint = False
      ShowHint = False
      OnClick = btnKopiranjeClick
    end
    object btnTiskaj: TBitBtn
      Left = 721
      Top = 4
      Width = 100
      Height = 25
      Caption = 'Tiskaj rezerv.'
      TabOrder = 0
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
    object btnTiskajPog: TBitBtn
      Left = 620
      Top = 4
      Width = 100
      Height = 25
      Caption = 'Tiskaj pogodbe'
      TabOrder = 1
      OnClick = btnTiskajPogClick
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
    object BitBtn3: TBitBtn
      Left = 544
      Top = 4
      Width = 75
      Height = 26
      Caption = 'Excel'
      TabOrder = 2
      OnClick = BitBtn3Click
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
  object sqlDrzava: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select * from DRZAVA'
      'order by NAZIV')
    ValidateWithMask = True
    Left = 668
    Top = 36
    object sqlDrzavaNAZIV: TStringField
      DisplayLabel = 'Drzava'
      DisplayWidth = 40
      FieldName = 'NAZIV'

      Size = 40
    end
    object sqlDrzavaOZNAKA: TStringField
      DisplayLabel = 'Oznaka'
      DisplayWidth = 5
      FieldName = 'OZNAKA'

      Size = 5
    end
    object sqlDrzavaDRZAVA_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'DRZAVA_ID'

      Visible = False
    end
    object sqlDrzavaPRIVZET_JEZIK_SK: TFloatField
      DisplayWidth = 10
      FieldName = 'PRIVZET_JEZIK_SK'

      Visible = False
    end
    object sqlDrzavaVALUTA_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'VALUTA_ID'

      Visible = False
    end
    object sqlDrzavaDRZAVA_ID_SURS: TFloatField
      DisplayWidth = 10
      FieldName = 'DRZAVA_ID_SURS'

      Visible = False
    end
    object sqlDrzavaNAZIV_SURS: TStringField
      DisplayWidth = 40
      FieldName = 'NAZIV_SURS'

      Visible = False
      Size = 40
    end
    object sqlDrzavaTITULA_M: TStringField
      DisplayWidth = 20
      FieldName = 'TITULA_M'

      Visible = False
    end
    object sqlDrzavaTITULA_Z: TStringField
      DisplayWidth = 20
      FieldName = 'TITULA_Z'

      Visible = False
    end
    object sqlDrzavaNAGOVOR_M: TStringField
      DisplayWidth = 30
      FieldName = 'NAGOVOR_M'

      Visible = False
      Size = 30
    end
    object sqlDrzavaNAGOVOR_Z: TStringField
      DisplayWidth = 30
      FieldName = 'NAGOVOR_Z'

      Visible = False
      Size = 30
    end
    object sqlDrzavaNARODNOST: TStringField
      DisplayWidth = 30
      FieldName = 'NARODNOST'

      Visible = False
      Size = 30
    end
  end
end
