object DlgDodatneStoritve: TDlgDodatneStoritve
  Left = 0
  Top = 158
  Width = 808
  Height = 448
  Caption = 'Dodatne Storitve Gosta'
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poScreenCenter
  WindowState = wsMaximized
  OnActivate = FormActivate
  OnCloseQuery = FormCloseQuery
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 16
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 800
    Height = 33
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 0
    object Label1: TLabel
      Left = 72
      Top = 8
      Width = 98
      Height = 16
      Caption = '`tevilka prijave :'
    end
    object edPrijava_id: TEdit
      Left = 176
      Top = 4
      Width = 74
      Height = 24
      Enabled = False
      TabOrder = 0
      Text = '0'
    end
  end
  object ScrollBox1: TScrollBox
    Left = 0
    Top = 33
    Width = 800
    Height = 328
    Align = alClient
    TabOrder = 1
    object Panel2: TPanel
      Left = 0
      Top = 0
      Width = 796
      Height = 133
      Align = alTop
      BevelOuter = bvNone
      Enabled = False
      Caption = 'Panel2'
      TabOrder = 0
      object Panel3: TPanel
        Left = 289
        Top = 0
        Width = 507
        Height = 133
        Align = alClient
        BevelOuter = bvLowered
        Caption = 'Panel3'
        TabOrder = 0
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
          Font.Height = -16
          Font.Name = 'MS Sans Serif'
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
          Font.Height = -16
          Font.Name = 'MS Sans Serif'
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
          Font.Height = -16
          Font.Name = 'MS Sans Serif'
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
          Font.Height = -16
          Font.Name = 'MS Sans Serif'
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
          Font.Height = -16
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object podatki1: TEdit
          Left = 134
          Top = 8
          Width = 363
          Height = 24
          CharCase = ecUpperCase
          TabOrder = 0
          Text = 'PODATKI1'
        end
        object podatki2: TEdit
          Left = 134
          Top = 34
          Width = 363
          Height = 24
          Enabled = False
          TabOrder = 1
          Text = 'podatki2'
        end
        object podatki3: TEdit
          Left = 134
          Top = 56
          Width = 363
          Height = 24
          Enabled = False
          TabOrder = 2
          Text = 'podatki3'
        end
        object podatki4: TEdit
          Left = 134
          Top = 78
          Width = 363
          Height = 24
          Enabled = False
          TabOrder = 3
          Text = 'podatki4'
        end
        object podatki5: TEdit
          Left = 134
          Top = 104
          Width = 363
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
          Width = 112
          Height = 20
          Caption = '`tevilka gosta :'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object VHotelu: TPanel
          Left = 0
          Top = 40
          Width = 289
          Height = 93
          Align = alBottom
          Enabled = False
          TabOrder = 0
          object Label42: TLabel
            Left = 130
            Top = 12
            Width = 71
            Height = 16
            Caption = 'biva v sobi :'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
          end
          object Label8: TLabel
            Left = 8
            Top = 60
            Width = 51
            Height = 16
            Caption = 'biva od :'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
          end
          object Label9: TLabel
            Left = 150
            Top = 60
            Width = 51
            Height = 16
            Caption = 'biva do :'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
          end
          object stsobe: TEdit
            Left = 208
            Top = 8
            Width = 74
            Height = 24
            Enabled = False
            TabOrder = 0
          end
          object nazivbivanja: TEdit
            Left = 8
            Top = 32
            Width = 274
            Height = 24
            Enabled = False
            TabOrder = 1
          end
          object Edit1: TEdit
            Left = 64
            Top = 56
            Width = 74
            Height = 24
            Enabled = False
            TabOrder = 2
          end
          object Edit2: TEdit
            Left = 208
            Top = 56
            Width = 74
            Height = 24
            Enabled = False
            TabOrder = 3
          end
        end
        object edGost_id: TEdit
          Left = 174
          Top = 6
          Width = 74
          Height = 24
          Enabled = False
          TabOrder = 1
          Text = '0'
          OnChange = GOST_IDChange
        end
      end
    end
    object mreza: TwwDBGrid
      Left = 0
      Top = 133
      Width = 796
      Height = 191
      Selected.Strings = (
        'STORITEV'#9'6'#9'Storitev'
        'NAZIV'#9'30'#9'Naziv'
        'DATUM'#9'9'#9'Datum'
        'DatumDo'#9'9'#9'Datum do'
        'Kolicina'#9'7'#9'Kolicina'
        'Cena'#9'10'#9'Cena'
        'Znesek'#9'11'#9'Znesek'
        'OZNAKA'#9'5'#9'Valuta'
        'OBRACUN'#9'14'#9'Nain obrauna'
        'Oblika_stor'#9'10'#9'Oblika'
        'Aktivna'#9'5'#9'Aktivna'
        'VRSTA'#9'14'#9'Vrsta'
        'NazivStrMesto'#9'20'#9'NazivStrMesto'
        'GastRac'#9'10'#9'GastRac'
        'Placilo'#9'20'#9'Plaano')
      TitleColor = clBtnFace
      FixedCols = 0
      ShowHorzScrollBar = True
      Align = alClient
      DataSource = dsDodstor
      Options = [dgEditing, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit, dgWordWrap]
      TabOrder = 1
      TitleAlignment = taLeftJustify
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -13
      TitleFont.Name = 'MS Sans Serif'
      TitleFont.Style = []
      TitleLines = 1
      TitleButtons = False
      OnCalcCellColors = mrezaCalcCellColors
      OnDblClick = mrezaDblClick
      OnKeyDown = mrezaKeyDown
      IndicatorColor = icBlack
    end
  end
  object StatusBar: TStatusBar
    Left = 0
    Top = 402
    Width = 800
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
    SimplePanel = False
    SizeGrip = False
  end
  object pnlButtons: TPanel
    Left = 0
    Top = 361
    Width = 800
    Height = 41
    Align = alBottom
    TabOrder = 3
    object btnOk: TBitBtn
      Left = 264
      Top = 8
      Width = 97
      Height = 25
      Hint = 'Izbira novega gosta preko seznama gostov'
      Caption = 'Novi - &Gost'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      OnClick = btnOkClick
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
    end
    object btnCancel: TBitBtn
      Left = 500
      Top = 8
      Width = 89
      Height = 25
      Cancel = True
      Caption = 'Zakljui'
      TabOrder = 2
      OnClick = btnCancelClick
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
    end
    object BitBtn1: TBitBtn
      Left = 372
      Top = 8
      Width = 97
      Height = 25
      Hint = 'Izbira novega gosta preko seznama sob'
      Caption = 'Novi - &Soba'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 1
      OnClick = BitBtn1Click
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
    end
    object BitBtn2: TBitBtn
      Left = 16
      Top = 8
      Width = 97
      Height = 25
      Hint = 'Prenos izbrane storitve drugemu gostu'
      Caption = '&Prenos'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 3
      OnClick = BitBtn2Click
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000010000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333303
        333333333333337FF3333333333333903333333333333377FF33333333333399
        03333FFFFFFFFF777FF3000000999999903377777777777777FF0FFFF0999999
        99037F3337777777777F0FFFF099999999907F3FF777777777770F00F0999999
        99037F773777777777730FFFF099999990337F3FF777777777330F00FFFFF099
        03337F773333377773330FFFFFFFF09033337F3FF3FFF77733330F00F0000003
        33337F773777777333330FFFF0FF033333337F3FF7F3733333330F08F0F03333
        33337F7737F7333333330FFFF003333333337FFFF77333333333000000333333
        3333777777333333333333333333333333333333333333333333}
      NumGlyphs = 2
    end
    object btnPTT: TBitBtn
      Left = 122
      Top = 8
      Width = 97
      Height = 25
      Hint = 'Seznam telefonskih impulzov'
      Caption = '&Telefon'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 4
      OnClick = btnPTTClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000010000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333000000000
        003333377777777777F3333091111111103333F7F3F3F3F3F7F3311098080808
        10333777F737373737F313309999999910337F373F3F3F3F3733133309808089
        03337FFF7F7373737FFF1000109999901000777777FFFFF77777701110000000
        111037F337777777F3373099901111109990373F373333373337330999999999
        99033373FFFFFFFFFF7333310000000001333337777777777733333333333333
        3333333333333333333333333333333333333333333333333333333333333333
        3333333333333333333333333333333333333333333333333333333333333333
        3333333333333333333333333333333333333333333333333333}
      NumGlyphs = 2
    end
  end
  object sqlDodStor: TFDQuery
    OnCalcFields = sqlDodStorCalcFields
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select PREMESTITEV.VRSTA_STORITVE, PREMESTITEV.STORITEV_ID STORI' +
        'TEV, STORITEV.NAZIV NAZIV,'
      '       PREMESTITEV.PRIJAVLJEN, PREMESTITEV.KOLICINA KOLIKO,'
      
        '       PREMESTITEV.CENA_SIT,PREMESTITEV.CENA_VLT,PREMESTITEV.VAL' +
        'UTA_ID,VALUTA.OZNAKA,'
      '       PREMESTITEV.DAT_ZAC DATUM, VRSTA_STORITVE.NAZIV VRSTA,'
      
        '       decode(PREMESTITEV.NAC_OBR_STORITEV,0,'#39'hotelski raun'#39',1,' +
        #39'prosti raun'#39','#39'---'#39') OBRACUN,'
      
        '       decode(nvl(PREMESTITEV.OBLIKA_STORITVE,0),0,'#39'koliinska'#39',' +
        '1,'#39'trajajoa'#39','#39'---'#39') OBLIKA,'
      
        '       PREMESTITEV.NAC_OBR_STORITEV NAC_OBR,PREMESTITEV.OBLIKA_S' +
        'TORITVE,PREMESTITEV.DAT_KON KONEC,'
      
        '       PREMESTITEV.VRSTA_STORITVE VR_STOR, PREMESTITEV.PREMESTIT' +
        'EV_ID,'
      
        '       PREMESTITEV.OSEBA_ID,PREMESTITEV.POGODBA_ID,PREMESTITEV.S' +
        'TATUS,'
      
        '       PREMESTITEV.DAT_PLACILO,PREMESTITEV.RACUN_ID_PLACILO,PREM' +
        'ESTITEV.RACUN_ZAP_PLACILO'
      'from PREMESTITEV, VALUTA, VRSTA_STORITVE, STORITEV'
      'where PREMESTITEV.PRIJAVA_ID=1'
      '      and PREMESTITEV.VALUTA_ID = VALUTA.VALUTA_ID'
      
        '      and PREMESTITEV.VRSTA_STORITVE=VRSTA_STORITVE.VRSTA_STORIT' +
        'VE(+)'
      '      and PREMESTITEV.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE(+)'
      '      and PREMESTITEV.STORITEV_ID=STORITEV.STORITEV_ID(+)'
      'order by PREMESTITEV.VRSTA_STORITVE, PREMESTITEV.STORITEV_ID'
      '')
    ValidateWithMask = True
    Left = 600
    Top = 232
    object sqlDodStorSTORITEV: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Storitev'
      DisplayWidth = 6
      FieldName = 'STORITEV'
    end
    object sqlDodStorNAZIV: TStringField
      DisplayLabel = 'Naziv'
      DisplayWidth = 30
      FieldName = 'NAZIV'
      Size = 30
    end
    object sqlDodStorDATUM: TDateTimeField
      DisplayLabel = 'Datum'
      DisplayWidth = 9
      FieldName = 'DATUM'
    end
    object sqlDodStorDatumDo: TStringField
      DisplayLabel = 'Datum do'
      DisplayWidth = 9
      FieldName = 'DatumDo'
      Calculated = True
    end
    object sqlDodStorKolicina: TFloatField
      DisplayWidth = 7
      FieldName = 'Kolicina'
      Calculated = True
    end
    object sqlDodStorCena: TFloatField
      DisplayWidth = 10
      FieldName = 'Cena'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlDodStorZnesek: TFloatField
      DisplayWidth = 11
      FieldName = 'Znesek'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlDodStorOZNAKA: TStringField
      DisplayLabel = 'Valuta'
      DisplayWidth = 5
      FieldName = 'OZNAKA'
      Size = 5
    end
    object sqlDodStorOBRACUN: TStringField
      DisplayLabel = 'Nain obrauna'
      DisplayWidth = 14
      FieldName = 'OBRACUN'
      Size = 14
    end
    object sqlDodStorOblika_stor: TStringField
      DisplayLabel = 'Oblika'
      DisplayWidth = 10
      FieldName = 'Oblika_stor'
      Calculated = True
    end
    object sqlDodStorAktivna: TStringField
      DisplayWidth = 5
      FieldName = 'Aktivna'
      Calculated = True
    end
    object sqlDodStorVRSTA: TStringField
      DisplayLabel = 'Vrsta'
      DisplayWidth = 14
      FieldName = 'VRSTA'
      Size = 30
    end
    object sqlDodStorNazivStrMesto: TStringField
      DisplayWidth = 20
      FieldName = 'NazivStrMesto'
      Calculated = True
    end
    object sqlDodStorGastRac: TIntegerField
      DisplayWidth = 10
      FieldName = 'GastRac'
      Calculated = True
    end
    object sqlDodStorPlacilo: TStringField
      DisplayLabel = 'Plaano'
      DisplayWidth = 20
      FieldName = 'Placilo'
      Calculated = True
    end
    object sqlDodStorOBLIKA: TStringField
      DisplayLabel = 'Oblika'
      DisplayWidth = 10
      FieldName = 'OBLIKA'
      Visible = False
      Size = 10
    end
    object sqlDodStorKONEC: TDateTimeField
      DisplayLabel = 'Datum do'
      DisplayWidth = 9
      FieldName = 'KONEC'
      Visible = False
    end
    object sqlDodStorNAC_OBR: TFloatField
      DisplayWidth = 10
      FieldName = 'NAC_OBR'
      Visible = False
    end
    object sqlDodStorVR_STOR: TFloatField
      DisplayWidth = 10
      FieldName = 'VR_STOR'
      Visible = False
    end
    object sqlDodStorPREMESTITEV_ID: TFloatField
      DisplayWidth = 16
      FieldName = 'PREMESTITEV_ID'
      Visible = False
    end
    object sqlDodStorOSEBA_ID: TFloatField
      FieldName = 'OSEBA_ID'
      Visible = False
    end
    object sqlDodStorPOGODBA_ID: TFloatField
      FieldName = 'POGODBA_ID'
      Visible = False
    end
    object sqlDodStorDAT_PLACILO: TDateTimeField
      FieldName = 'DAT_PLACILO'
      Visible = False
    end
    object sqlDodStorRACUN_ZAP_PLACILO: TFloatField
      FieldName = 'RACUN_ZAP_PLACILO'
      Visible = False
    end
    object sqlDodStorRACUN_ID_PLACILO: TFloatField
      FieldName = 'RACUN_ID_PLACILO'
      Visible = False
    end
    object sqlDodStorVRSTA_STORITVE: TFloatField
      FieldName = 'VRSTA_STORITVE'
      Visible = False
    end
    object sqlDodStorPRIJAVLJEN: TStringField
      FieldName = 'PRIJAVLJEN'
      Visible = False
      Size = 1
    end
    object sqlDodStorCENA_SIT: TFloatField
      FieldName = 'CENA_SIT'
      Visible = False
    end
    object sqlDodStorCENA_VLT: TFloatField
      FieldName = 'CENA_VLT'
      Visible = False
    end
    object sqlDodStorVALUTA_ID: TFloatField
      FieldName = 'VALUTA_ID'
      Visible = False
    end
    object sqlDodStorKOLIKO: TFloatField
      FieldName = 'KOLIKO'
      Visible = False
    end
    object sqlDodStorSTATUS: TStringField
      DisplayLabel = 'Oblika'
      FieldName = 'STATUS'
      Visible = False
      Size = 1
    end
    object sqlDodStorOBLIKA_STORITVE: TFloatField
      FieldName = 'OBLIKA_STORITVE'
      Visible = False
    end
  end
  object dsDodstor: TwwDataSource
    DataSet = sqlDodStor
    Left = 656
    Top = 232
  end
end
