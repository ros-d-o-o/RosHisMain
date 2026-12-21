object frmTP_Stor: TfrmTP_Stor
  Left = 309
  Top = 64
  Caption = 'frmTP_Stor'
  ClientHeight = 573
  ClientWidth = 759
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
    Top = 554
    Width = 759
    Height = 19
    Panels = <>
    ExplicitTop = 547
  end
  object grdKrit: TDBGrid
    Left = 0
    Top = 148
    Width = 759
    Height = 373
    Align = alClient
    BorderStyle = bsNone
    DataSource = dsTP_Stor
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 2
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    OnEnter = grdKritEnter
    OnKeyDown = grdKritKeyDown
    Columns = <
      item
        Color = clBtnFace
        Expanded = False
        FieldName = 'ST_ODRASLIH'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        Title.Caption = #352't. odraslih'
        Width = 60
        Visible = True
      end
      item
        Color = clBtnFace
        Expanded = False
        FieldName = 'ST_OTROK1'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        Title.Caption = #352't. otrok'
        Width = 60
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'TIP_PROSTOR_ID'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NazivTipa'
        Width = 220
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'STORITEV_ID'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NazivStor'
        Width = 250
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'MIN_DNI'
        Title.Caption = 'Min dni'
        Width = 42
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'MAX_DNI'
        Title.Caption = 'Max dni'
        Width = 42
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NazivLM'
        Title.Caption = 'Last minute'
        Width = 150
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NazivZas'
        Title.Caption = 'Zasedenost'
        Width = 150
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NazivPak'
        Title.Caption = 'Paketni'
        Width = 150
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NazivKB'
        Title.Caption = 'Katko bivanje'
        Width = 150
        Visible = True
      end>
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 759
    Height = 41
    Align = alTop
    Caption = 'POVEZAVA  TIP PROSTORA - STORITEV'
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
    Width = 759
    Height = 76
    Align = alTop
    TabOrder = 1
    object Label1: TLabel
      Left = 10
      Top = 17
      Width = 45
      Height = 13
      Caption = 'Izbira tipa'
    end
    object Label10: TLabel
      Left = 9
      Top = 45
      Width = 74
      Height = 13
      Caption = 'Oblika pregleda'
    end
    object Label2: TLabel
      Left = 324
      Top = 17
      Width = 15
      Height = 13
      Caption = 'Tip'
    end
    object rgOblika: TRadioGroup
      Left = 116
      Top = 31
      Width = 282
      Height = 36
      Columns = 3
      ItemIndex = 0
      Items.Strings = (
        'Po osebah'
        'Po tipih'
        'Po storitvah')
      TabOrder = 2
    end
    object rgSoba: TRadioGroup
      Left = 116
      Top = 2
      Width = 190
      Height = 36
      Columns = 2
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ItemIndex = 0
      Items.Strings = (
        'Vsi tipi'
        'Izbrani tip')
      ParentFont = False
      TabOrder = 0
      OnClick = rgSobaClick
    end
    object edTip: TEdit
      Left = 350
      Top = 13
      Width = 31
      Height = 21
      TabOrder = 1
      Text = '0'
      OnExit = edTipExit
      OnKeyDown = edTipKeyDown
    end
    object edNazivTip: TEdit
      Left = 387
      Top = 13
      Width = 146
      Height = 21
      TabStop = False
      ReadOnly = True
      TabOrder = 3
      Text = 'edNazivTip'
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 117
    Width = 759
    Height = 31
    Align = alTop
    TabOrder = 3
    object btnNovi: TSpeedButton
      Left = 16
      Top = 3
      Width = 80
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
    object btnSprememba: TSpeedButton
      Left = 97
      Top = 3
      Width = 80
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
      OnClick = btnSpremembaClick
    end
    object btnBrisanje: TSpeedButton
      Left = 178
      Top = 3
      Width = 80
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
  end
  object Panel3: TPanel
    Left = 0
    Top = 521
    Width = 759
    Height = 33
    Align = alBottom
    TabOrder = 4
    ExplicitTop = 514
    object BitBtn1: TBitBtn
      Left = 440
      Top = 4
      Width = 75
      Height = 25
      TabOrder = 0
      Kind = bkCancel
    end
  end
  object sqlTP_Stor: TFDQuery
    OnCalcFields = sqlTP_StorCalcFields
    ConnectionName = 'DBRECEPC'
    UpdateOptions.RequestLive = True
    SQL.Strings = (
      'select * from TIP_PROSTOR_STORITEV'
      'where TIP_PROSTOR_ID =:Tip'
      'order by TIP_PROSTOR_ID'
      '')
    Left = 484
    Top = 242
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Tip'
        ParamType = ptUnknown
        Value = 1
      end>
    object sqlTP_StorTIP_PROSTOR_ID: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Tip'
      FieldName = 'TIP_PROSTOR_ID'

    end
    object sqlTP_StorNazivTipa: TStringField
      DisplayLabel = 'Naziv tipa prostora'
      DisplayWidth = 30
      FieldKind = fkCalculated
      FieldName = 'NazivTipa'
      Size = 30
      Calculated = True
    end
    object sqlTP_StorSTORITEV_ID: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = #352'ifra'
      FieldName = 'STORITEV_ID'

    end
    object sqlTP_StorNazivStor: TStringField
      DisplayLabel = 'Naziv storitve'
      DisplayWidth = 30
      FieldKind = fkCalculated
      FieldName = 'NazivStor'
      Size = 30
      Calculated = True
    end
    object sqlTP_StorST_ODRASLIH: TFloatField
      Alignment = taLeftJustify
      FieldName = 'ST_ODRASLIH'

    end
    object sqlTP_StorST_OTROK1: TFloatField
      Alignment = taLeftJustify
      FieldName = 'ST_OTROK1'

    end
    object sqlTP_StorMIN_DNI: TFloatField
      Alignment = taLeftJustify
      FieldName = 'MIN_DNI'

    end
    object sqlTP_StorMAX_DNI: TFloatField
      Alignment = taLeftJustify
      FieldName = 'MAX_DNI'

    end
    object sqlTP_StorLAST_MINUTE: TFloatField
      Alignment = taLeftJustify
      FieldName = 'LAST_MINUTE'

    end
    object sqlTP_StorNA_ZASEDENOST: TFloatField
      Alignment = taLeftJustify
      FieldName = 'NA_ZASEDENOST'

    end
    object sqlTP_StorNA_BIVANJE: TFloatField
      Alignment = taLeftJustify
      FieldName = 'NA_BIVANJE'

    end
    object sqlTP_StorKRATKO_BIVANJE: TFloatField
      Alignment = taLeftJustify
      FieldName = 'KRATKO_BIVANJE'

    end
    object sqlTP_StorPOPUST1: TFloatField
      Alignment = taLeftJustify
      FieldName = 'POPUST1'

    end
    object sqlTP_StorPOPUST2: TFloatField
      Alignment = taLeftJustify
      FieldName = 'POPUST2'

    end
    object sqlTP_StorNazivLM: TStringField
      FieldKind = fkCalculated
      FieldName = 'NazivLM'
      Size = 30
      Calculated = True
    end
    object sqlTP_StorNazivZas: TStringField
      FieldKind = fkCalculated
      FieldName = 'NazivZas'
      Size = 30
      Calculated = True
    end
    object sqlTP_StorNazivPak: TStringField
      FieldKind = fkCalculated
      FieldName = 'NazivPak'
      Size = 30
      Calculated = True
    end
    object sqlTP_StorNazivKB: TStringField
      FieldKind = fkCalculated
      FieldName = 'NazivKB'
      Size = 30
      Calculated = True
    end
    object sqlTP_StorNazivP1: TStringField
      FieldKind = fkCalculated
      FieldName = 'NazivP1'
      Size = 30
      Calculated = True
    end
    object sqlTP_StorNazivP2: TStringField
      FieldKind = fkCalculated
      FieldName = 'NazivP2'
      Size = 30
      Calculated = True
    end
  end
  object dsTP_Stor: TDataSource
    DataSet = sqlTP_Stor
    Left = 484
    Top = 290
  end
end
