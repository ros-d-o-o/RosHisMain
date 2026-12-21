object DlgObroki: TDlgObroki
  Left = 11
  Top = 38
  BorderIcons = [biSystemMenu]
  Caption = 'Obroki'
  ClientHeight = 591
  ClientWidth = 1038
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poScreenCenter
  WindowState = wsMaximized
  OnCreate = FormCreate
  OnShow = FormShow
  TextHeight = 16
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 1038
    Height = 33
    Align = alTop
    BevelOuter = bvNone
    Color = 12477460
    ParentBackground = False
    TabOrder = 0
    ExplicitWidth = 1034
    object Label1: TLabel
      Left = 72
      Top = 8
      Width = 96
      Height = 16
      Caption = #352'tevilka prijave :'
      FocusControl = PRIJAVA_ID
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object PRIJAVA_ID: TDBEdit
      Left = 178
      Top = 4
      Width = 108
      Height = 24
      DataField = 'PRIJAVA_ID'
      DataSource = dmPrijave.dsPrijave
      Enabled = False
      TabOrder = 0
    end
  end
  object ScrollBox1: TScrollBox
    Left = 0
    Top = 33
    Width = 1038
    Height = 558
    Align = alClient
    TabOrder = 1
    ExplicitWidth = 1034
    ExplicitHeight = 557
    object Label16: TLabel
      Left = 123
      Top = 152
      Width = 61
      Height = 16
      Caption = 'Postre'#382'ba:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Panel2: TPanel
      Left = 0
      Top = 0
      Width = 1034
      Height = 133
      Align = alTop
      BevelOuter = bvNone
      Enabled = False
      TabOrder = 0
      ExplicitWidth = 1030
      object Panel3: TPanel
        Left = 289
        Top = 0
        Width = 745
        Height = 133
        Align = alClient
        BevelOuter = bvLowered
        TabOrder = 0
        ExplicitWidth = 741
        object Label3: TLabel
          Left = 11
          Top = 8
          Width = 113
          Height = 20
          Alignment = taRightJustify
          AutoSize = False
          Caption = 'Priimek in ime :'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label4: TLabel
          Left = 11
          Top = 34
          Width = 113
          Height = 20
          Alignment = taRightJustify
          AutoSize = False
          Caption = 'Naslov :'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label5: TLabel
          Left = 11
          Top = 56
          Width = 113
          Height = 20
          Alignment = taRightJustify
          AutoSize = False
          Caption = 'Kraj :'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label6: TLabel
          Left = 11
          Top = 78
          Width = 113
          Height = 20
          Alignment = taRightJustify
          AutoSize = False
          Caption = 'Rojen :'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label7: TLabel
          Left = 11
          Top = 104
          Width = 113
          Height = 20
          Alignment = taRightJustify
          AutoSize = False
          Caption = 'Opomba :'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object podatki1: TEdit
          Left = 134
          Top = 3
          Width = 355
          Height = 24
          CharCase = ecUpperCase
          TabOrder = 0
          Text = 'PODATKI1'
        end
        object podatki2: TEdit
          Left = 134
          Top = 29
          Width = 355
          Height = 24
          Enabled = False
          TabOrder = 1
          Text = 'podatki2'
        end
        object podatki3: TEdit
          Left = 134
          Top = 53
          Width = 355
          Height = 24
          Enabled = False
          TabOrder = 2
          Text = 'podatki3'
        end
        object podatki4: TEdit
          Left = 134
          Top = 78
          Width = 355
          Height = 24
          Enabled = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 3
          Text = 'podatki4'
        end
        object podatki5: TEdit
          Left = 134
          Top = 104
          Width = 355
          Height = 24
          Enabled = False
          TabOrder = 4
          Text = 'podatki5'
        end
      end
      object Panel4: TPanel
        Left = 0
        Top = 0
        Width = 289
        Height = 133
        Align = alLeft
        BevelOuter = bvNone
        TabOrder = 1
        object Label2: TLabel
          Left = 56
          Top = 8
          Width = 88
          Height = 16
          Caption = #352'tevilka gosta :'
          FocusControl = GOST_ID
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object GOST_ID: TDBEdit
          Left = 176
          Top = 3
          Width = 108
          Height = 24
          DataField = 'GOST_ID'
          DataSource = dmPrijave.dsPrijave
          Enabled = False
          TabOrder = 0
          OnChange = GOST_IDChange
        end
        object VHotelu: TPanel
          Left = 0
          Top = 40
          Width = 289
          Height = 93
          Align = alBottom
          Enabled = False
          TabOrder = 1
          object Label42: TLabel
            Left = 130
            Top = 7
            Width = 69
            Height = 16
            Caption = 'biva v sobi :'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label14: TLabel
            Left = 8
            Top = 60
            Width = 50
            Height = 16
            Caption = 'biva od :'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label15: TLabel
            Left = 150
            Top = 60
            Width = 50
            Height = 16
            Caption = 'biva do :'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object stsobe: TEdit
            Left = 208
            Top = 4
            Width = 74
            Height = 24
            Enabled = False
            TabOrder = 0
            Text = 'stsobe'
          end
          object nazivbivanja: TEdit
            Left = 8
            Top = 30
            Width = 274
            Height = 24
            Enabled = False
            TabOrder = 1
            Text = 'nazivbivanja'
          end
          object Edit1: TEdit
            Left = 64
            Top = 56
            Width = 74
            Height = 24
            Enabled = False
            TabOrder = 2
            Text = 'Edit1'
          end
          object Edit2: TEdit
            Left = 208
            Top = 56
            Width = 74
            Height = 24
            Enabled = False
            TabOrder = 3
            Text = 'Edit2'
          end
        end
      end
    end
    object pnlButtons: TPanel
      Left = 0
      Top = 494
      Width = 1034
      Height = 41
      Align = alBottom
      TabOrder = 1
      ExplicitTop = 493
      ExplicitWidth = 1030
      object btnN_G: TBitBtn
        Left = 264
        Top = 8
        Width = 97
        Height = 25
        Hint = 'Izbira novega gosta preko seznama gostov'
        Caption = 'Novi - gost'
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
        ParentShowHint = False
        ShowHint = True
        TabOrder = 0
        OnClick = btnN_GClick
      end
      object btnN_S: TBitBtn
        Left = 372
        Top = 8
        Width = 97
        Height = 25
        Hint = 'Izbira novega gosta preko seznama sob'
        Caption = 'Novi - soba'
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
        ParentShowHint = False
        ShowHint = True
        TabOrder = 1
        OnClick = btnN_SClick
      end
      object btnExit: TBitBtn
        Left = 500
        Top = 8
        Width = 89
        Height = 25
        Cancel = True
        Caption = 'Zaklju'#269'i'
        Glyph.Data = {
          BE060000424DBE06000000000000360400002800000024000000120000000100
          0800000000008802000000000000000000000001000000010000000000000000
          80000080000000808000800000008000800080800000C0C0C000C0DCC000F0CA
          A600000000000000000000000000000000000000000000000000000000000000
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
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          000000000000000000000000000000000000F0FBFF00A4A0A000808080000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF0003F8F8F8F8F8
          F8F8F8F80707FF07FF07F807FFF8F8F8F8F8F8F8F8F8F8030303030303FF0404
          0404040000F8F8F8FFFFFF0404040404F8F8F8F8F8F8F8F8F8F8FF030303FFFF
          F8FF0303030304FD05000007FFFFFF0403030303F8F8F8F8F8F8F8F8F8F80303
          03F8F8F8F8FF030303030405FD0500FFFFFFFF040303030303030303F8FFF8F8
          F8FF030303F8FF0303FF0303030304FD05FD00FFFFFFFF040303030303030303
          F8F807F8F8FF030303F8FF0303FF030303030405FD0500FFFEFFFE0403030303
          03030303F8FFF807F8FF030303F8FF0303FF0303030304FD05FD00FFFFFFFF04
          0303030303030303F8F807F8F8FF030303F8FF0303FF030303030405FD0500FF
          FEFFFE040303030303030303F8FFF807F8FF030303F8FF0303FF0303030304FD
          05FD00FFFFFFFF040303030303030303F8F807F8F8FF030303F8FF0303FF0303
          03030405FD0500FFFEFFFE040303030303030303F8FFF807F8FF030303F8FF03
          03FF0303030304FD05FD00FEFFFEFF040303030303030303F8F807F8F8FF0303
          03F8FF0303FF030303030405FD0500FFFEFFFE040303030303030303F8FFF807
          F8FF030303F8FF0303FF0303030304FD05FD00FEFFFEFF040303030303030303
          F8F807F8F8FF030303F8FF0303FF030303030404040404040404040403030303
          03030303F8FFF8FFF8FFFFFFFFF8FF0303FF0303030303030303030303030303
          0303030303030303F8F8F8F8F8F8F8F8F8F8030303FF03030303030300000000
          000003030303030303030303030303FFFFFFFFFFFF03030303FF030303030303
          00FAFAFAFA00030303030303030303030303F8F8F8F8F8F8FF03030303FF0303
          03030303000000000000030303030303030303030303F8FFFFFFFFF8FF030303
          03FF}
        NumGlyphs = 2
        TabOrder = 2
        OnClick = btnExitClick
      end
    end
    object StatusBar: TStatusBar
      Left = 0
      Top = 535
      Width = 1034
      Height = 19
      Panels = <
        item
          Text = 'Obrat :'
          Width = 250
        end
        item
          Text = 'Receptor :'
          Width = 250
        end
        item
          Width = 50
        end>
      SizeGrip = False
      ExplicitTop = 534
      ExplicitWidth = 1030
    end
    object p1z: TEdit
      Left = 295
      Top = 148
      Width = 65
      Height = 24
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 3
    end
    object p1k: TEdit
      Left = 373
      Top = 148
      Width = 65
      Height = 24
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 4
    end
    object p1v: TEdit
      Left = 451
      Top = 148
      Width = 65
      Height = 24
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 5
    end
    object mreza: TwwDBGrid
      Left = 141
      Top = 185
      Width = 540
      Height = 172
      Selected.Strings = (
        'DATUM'#9'15'#9'Datum'
        'KOLICINA_Z'#9'8'#9'Zajtrki'
        'KOLICINA_K'#9'8'#9'Kosila'
        'KOLICINA_V'#9'8'#9'Ve'#269'erje'
        'FLAMBE'#9'5'#9'Flambe'
        'DIETA'#9'5'#9'Dieta')
      IniAttributes.Delimiter = ';;'
      IniAttributes.UnicodeIniFile = False
      TitleColor = clBtnFace
      OnRowChanged = mrezaRowChanged
      FixedCols = 0
      ShowHorzScrollBar = True
      EditControlOptions = [ecoSearchOwnerForm, ecoDisableDateTimePicker]
      BorderStyle = bsNone
      DataSource = dsObroki
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      KeyOptions = []
      Options = [dgEditing, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit, dgWordWrap]
      ParentFont = False
      TabOrder = 6
      TitleAlignment = taLeftJustify
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -13
      TitleFont.Name = 'Tahoma'
      TitleFont.Style = []
      TitleLines = 1
      TitleButtons = False
      OnCalcCellColors = mrezaCalcCellColors
    end
    object cbObroki: TComboBox
      Left = 199
      Top = 149
      Width = 74
      Height = 24
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 7
      Text = 'cbObroki'
      Items.Strings = (
        '-- --'
        'BB'
        'HB - K'
        'HB - V'
        'FB')
    end
    object cbDieta: TCheckBox
      Left = 638
      Top = 153
      Width = 140
      Height = 17
      Caption = 'Dieta'
      TabOrder = 8
      OnClick = cbDietaClick
    end
    object cbFlambe: TCheckBox
      Left = 524
      Top = 153
      Width = 110
      Height = 17
      Caption = 'Flambe Foundi'
      TabOrder = 9
      OnClick = cbFlambeClick
    end
    object wwDBGrid1: TwwDBGrid
      Left = 73
      Top = 368
      Width = 645
      Height = 122
      Selected.Strings = (
        'STORITEV_ID'#9'7'#9'Storitev'
        'NAZIV'#9'30'#9'Naziv'
        'DAT_ZAC'#9'9'#9'Datum'
        'KOLICINA'#9'7'#9'Koli'#269'ina'
        'Cena'#9'10'#9'Cena'
        'Znesek'#9'11'#9'Znesek'
        'OZNAKA'#9'5'#9'Valuta'
        'OBRACUN'#9'14'#9'Na'#269'in obra'#269'una'
        'OBLIKA'#9'10'#9'Oblika'
        'Obrat'#9'20'#9'Obrat'
        'Oseba'#9'20'#9'Oseba'
        'Placilo'#9'20'#9'Pla'#269'ano')
      IniAttributes.Delimiter = ';;'
      IniAttributes.UnicodeIniFile = False
      TitleColor = clBtnFace
      FixedCols = 0
      ShowHorzScrollBar = True
      BorderStyle = bsNone
      DataSource = dsStor_obr
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit, dgWordWrap]
      TabOrder = 10
      TitleAlignment = taLeftJustify
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -13
      TitleFont.Name = 'Tahoma'
      TitleFont.Style = []
      TitleLines = 1
      TitleButtons = False
    end
    object edDieta: TwwDBEdit
      Left = 781
      Top = 148
      Width = 211
      Height = 24
      DataField = 'NazivDieta'
      DataSource = dsObroki
      TabOrder = 11
      UnboundDataType = wwDefault
      WantReturns = False
      WordWrap = False
      OnKeyDown = edDietaKeyDown
    end
  end
  object sqlObroki: TFDQuery
    BeforeEdit = sqlObrokiBeforeEdit
    AfterEdit = sqlObrokiAfterEdit
    BeforePost = sqlObrokiBeforePost
    AfterPost = sqlObrokiAfterPost
    OnCalcFields = sqlObrokiCalcFields
    ConnectionName = 'DBRECEPC'
    UpdateOptions.AssignedValues = [uvUpdateMode]
    UpdateOptions.KeyFields = 'PRIJAVA_ID;OBRAT_ID;DATUM'
    SQL.Strings = (
      'select DATUM,KOLICINA_Z,KOLICINA_K,KOLICINA_V,'
      '       STORITEV_ID_Z,STORITEV_ID_K,STORITEV_ID_V,'
      '       DIETA,FLAMBE,DIETA_ID,OBRAT_ID,PRIJAVA_ID '
      'from PRIJAVA_OBROKI'
      'where OBRAT_ID=:Obr and'
      '      PRIJAVA_ID=:Prij and'
      '      DATUM>=:Datum'
      'order by DATUM'
      '')
    Left = 736
    Top = 258
    ParamData = <
      item
        Name = 'Obr'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1001011
      end
      item
        Name = 'Prij'
        DataType = ftInteger
        ParamType = ptInput
        Value = 2817
      end
      item
        Name = 'Datum'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 37381d
      end>
    object sqlObrokiDATUM: TDateTimeField
      DisplayLabel = 'Datum'
      DisplayWidth = 15
      FieldName = 'DATUM'
      ReadOnly = True
    end
    object sqlObrokiKOLICINA_Z: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Zajtrki'
      DisplayWidth = 8
      FieldName = 'KOLICINA_Z'
      ProviderFlags = [pfInUpdate]
      MaxValue = 2.000000000000000000
    end
    object sqlObrokiKOLICINA_K: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Kosila'
      DisplayWidth = 8
      FieldName = 'KOLICINA_K'
      ProviderFlags = [pfInUpdate]
      MaxValue = 2.000000000000000000
    end
    object sqlObrokiKOLICINA_V: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Ve'#269'erje'
      DisplayWidth = 8
      FieldName = 'KOLICINA_V'
      ProviderFlags = [pfInUpdate]
      MaxValue = 2.000000000000000000
    end
    object sqlObrokiFLAMBE: TStringField
      DisplayLabel = 'Flambe'
      DisplayWidth = 5
      FieldName = 'FLAMBE'
      ProviderFlags = [pfInUpdate]
      Size = 1
    end
    object sqlObrokiDIETA: TStringField
      DisplayLabel = 'Dieta'
      DisplayWidth = 5
      FieldName = 'DIETA'
      ProviderFlags = [pfInUpdate]
      OnChange = sqlObrokiDIETAChange
      Size = 1
    end
    object sqlObrokiSTORITEV_ID_Z: TFloatField
      FieldName = 'STORITEV_ID_Z'
      ProviderFlags = [pfInUpdate]
      Visible = False
    end
    object sqlObrokiSTORITEV_ID_K: TFloatField
      FieldName = 'STORITEV_ID_K'
      ProviderFlags = [pfInUpdate]
      Visible = False
    end
    object sqlObrokiSTORITEV_ID_V: TFloatField
      FieldName = 'STORITEV_ID_V'
      ProviderFlags = [pfInUpdate]
      Visible = False
    end
    object sqlObrokiDIETA_ID: TFloatField
      FieldName = 'DIETA_ID'
      ProviderFlags = [pfInUpdate]
      Visible = False
    end
    object sqlObrokiNazivDieta: TStringField
      FieldKind = fkCalculated
      FieldName = 'NazivDieta'
      ProviderFlags = []
      Visible = False
      Calculated = True
    end
    object sqlObrokiOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
      ReadOnly = True
      Visible = False
    end
    object sqlObrokiPRIJAVA_ID: TFloatField
      FieldName = 'PRIJAVA_ID'
      ReadOnly = True
      Visible = False
    end
  end
  object dsObroki: TwwDataSource
    DataSet = sqlObroki
    Left = 792
    Top = 258
  end
  object sqlPrijave_v_skupini: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'select PRIJAVA_ID,DAT_PRI, DAT_ODH'
      'from PRIJAVA'
      'where OBRAT_ID=:Obrat and'
      '      SKUPINA_ID=:Skup and'
      '      REZERVACIJA_ID=:Rez and'
      '      PRIJAVLJEN = '#39'D'#39)
    Left = 768
    Top = 308
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
      end
      item
        Name = 'Skup'
        DataType = ftInteger
      end
      item
        Name = 'Rez'
        DataType = ftInteger
      end>
    object sqlPrijave_v_skupiniPRIJAVA_ID: TFloatField
      FieldName = 'PRIJAVA_ID'
    end
    object sqlPrijave_v_skupiniDAT_PRI: TDateTimeField
      FieldName = 'DAT_PRI'
    end
    object sqlPrijave_v_skupiniDAT_ODH: TDateTimeField
      FieldName = 'DAT_ODH'
    end
  end
  object sqlStor_obr: TFDQuery
    OnCalcFields = sqlStor_obrCalcFields
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select PREMESTITEV.STORITEV_ID,STORITEV.NAZIV,PREMESTITEV.DAT_ZA' +
        'C,PREMESTITEV.KOLICINA,'
      
        '       PREMESTITEV.CENA_SIT,PREMESTITEV.CENA_VLT,PREMESTITEV.VAL' +
        'UTA_ID,VALUTA.OZNAKA,'
      
        '       decode(PREMESTITEV.NAC_OBR_STORITEV,0,'#39'hotelski ra'#269'un'#39',1,' +
        #39'prosti ra'#269'un'#39','#39'---'#39') OBRACUN,'
      
        '       decode(nvl(PREMESTITEV.OBLIKA_STORITVE,0),0,'#39'koli'#269'inska'#39',' +
        '1,'#39'trajajo'#269'a'#39','#39'---'#39') OBLIKA,'
      
        '       PREMESTITEV.DAT_PLACILO,PREMESTITEV.RACUN_ID_PLACILO,PREM' +
        'ESTITEV.RACUN_ZAP_PLACILO,'
      '       PREMESTITEV.OSEBA_ID,PREMESTITEV.RECEPTOR_ID'
      'from PREMESTITEV, VALUTA, STORITEV'
      'where PREMESTITEV.VALUTA_ID = VALUTA.VALUTA_ID'
      '  and PREMESTITEV.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE(+)'
      '  and PREMESTITEV.STORITEV_ID=STORITEV.STORITEV_ID(+)'
      '  and PREMESTITEV.PRIJAVA_ID = 1378'
      '  and PREMESTITEV.VRSTA_STORITVE = 5'
      '  and PREMESTITEV.STORITEV_ID in (100,101,102,103)')
    Left = 740
    Top = 383
    object sqlStor_obrSTORITEV_ID: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Storitev'
      DisplayWidth = 7
      FieldName = 'STORITEV_ID'
    end
    object sqlStor_obrNAZIV: TStringField
      DisplayLabel = 'Naziv'
      DisplayWidth = 30
      FieldName = 'NAZIV'
      Size = 30
    end
    object sqlStor_obrDAT_ZAC: TDateTimeField
      DisplayLabel = 'Datum'
      DisplayWidth = 9
      FieldName = 'DAT_ZAC'
    end
    object sqlStor_obrKOLICINA: TFloatField
      DisplayLabel = 'Koli'#269'ina'
      DisplayWidth = 7
      FieldName = 'KOLICINA'
    end
    object sqlStor_obrCena: TFloatField
      DisplayWidth = 10
      FieldKind = fkCalculated
      FieldName = 'Cena'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlStor_obrZnesek: TFloatField
      DisplayWidth = 11
      FieldKind = fkCalculated
      FieldName = 'Znesek'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlStor_obrOZNAKA: TStringField
      DisplayLabel = 'Valuta'
      DisplayWidth = 5
      FieldName = 'OZNAKA'
      Size = 5
    end
    object sqlStor_obrOBRACUN: TStringField
      DisplayLabel = 'Na'#269'in obra'#269'una'
      DisplayWidth = 14
      FieldName = 'OBRACUN'
      Size = 14
    end
    object sqlStor_obrOBLIKA: TStringField
      DisplayLabel = 'Oblika'
      DisplayWidth = 10
      FieldName = 'OBLIKA'
      Size = 10
    end
    object sqlStor_obrObrat: TStringField
      DisplayWidth = 20
      FieldKind = fkCalculated
      FieldName = 'Obrat'
      Calculated = True
    end
    object sqlStor_obrOseba: TStringField
      DisplayWidth = 20
      FieldKind = fkCalculated
      FieldName = 'Oseba'
      Calculated = True
    end
    object sqlStor_obrPlacilo: TStringField
      DisplayLabel = 'Pla'#269'ano'
      DisplayWidth = 20
      FieldKind = fkCalculated
      FieldName = 'Placilo'
      Calculated = True
    end
    object sqlStor_obrVALUTA_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'VALUTA_ID'
      Visible = False
    end
    object sqlStor_obrCENA_SIT: TFloatField
      DisplayWidth = 10
      FieldName = 'CENA_SIT'
      Visible = False
    end
    object sqlStor_obrCENA_VLT: TFloatField
      DisplayWidth = 10
      FieldName = 'CENA_VLT'
      Visible = False
    end
    object sqlStor_obrOSEBA_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'OSEBA_ID'
      Visible = False
    end
    object sqlStor_obrDAT_PLACILO: TDateTimeField
      FieldName = 'DAT_PLACILO'
      Visible = False
    end
    object sqlStor_obrRACUN_ID_PLACILO: TFloatField
      FieldName = 'RACUN_ID_PLACILO'
      Visible = False
    end
    object sqlStor_obrRACUN_ZAP_PLACILO: TFloatField
      FieldName = 'RACUN_ZAP_PLACILO'
      Visible = False
    end
    object sqlStor_obrRECEPTOR_ID: TFloatField
      FieldName = 'RECEPTOR_ID'
      Visible = False
    end
  end
  object dsStor_obr: TwwDataSource
    DataSet = sqlStor_obr
    Left = 806
    Top = 383
  end
  object sqlPrijave_v_sobi: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'select PREMESTITEV.PRIJAVA_ID, PRIJAVA.DAT_PRI, PRIJAVA.DAT_ODH'
      'from PREMESTITEV,PRIJAVA'
      'where PRIJAVA.PRIJAVLJEN = '#39'D'#39' AND '
      '      PREMESTITEV.OBRAT_ID = PRIJAVA.OBRAT_ID AND'
      '      PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID AND'
      '      PREMESTITEV.OBRAT_ID = :Obrat AND'
      '      PREMESTITEV.VRSTA_STORITVE = 3 AND'
      '      PREMESTITEV.STATUS = '#39'A'#39' AND'
      '      PREMESTITEV.PROSTOR_ID = :Soba'
      '')
    Left = 874
    Top = 308
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'Soba'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object sqlPrijave_v_sobiPRIJAVA_ID: TFloatField
      FieldName = 'PRIJAVA_ID'
    end
    object sqlPrijave_v_sobiDAT_PRI: TDateTimeField
      FieldName = 'DAT_PRI'
    end
    object sqlPrijave_v_sobiDAT_ODH: TDateTimeField
      FieldName = 'DAT_ODH'
    end
  end
end
