inherited dlgDolocila: TdlgDolocila
  Left = 238
  Top = 97
  Caption = 'dlgDolocila'
  ClientHeight = 795
  ClientWidth = 790
  Font.Height = -11
  OnActivate = FormActivate
  OnShow = FormShow
  ExplicitWidth = 796
  ExplicitHeight = 820
  PixelsPerInch = 96
  TextHeight = 13
  inherited StatusBar: TStatusBar
    Top = 776
    Width = 790
    ExplicitTop = 776
    ExplicitWidth = 790
  end
  inherited pnlButtons: TPanel
    Top = 745
    Width = 790
    Height = 31
    TabOrder = 4
    ExplicitTop = 745
    ExplicitWidth = 790
    ExplicitHeight = 31
    inherited btnOk: TBitBtn
      Left = 364
      Top = 3
      ExplicitLeft = 364
      ExplicitTop = 3
    end
    inherited btnCancel: TBitBtn
      Left = 494
      Top = 3
      ExplicitLeft = 494
      ExplicitTop = 3
    end
  end
  object Panel4: TPanel
    Left = 0
    Top = 560
    Width = 790
    Height = 185
    Align = alBottom
    BevelOuter = bvNone
    TabOrder = 3
    object gbSobe: TGroupBox
      Left = 0
      Top = 0
      Width = 287
      Height = 185
      Align = alLeft
      Caption = ' &Fizi'#269'ne sobe '
      TabOrder = 1
      object btnNovaSoba: TSpeedButton
        Left = 7
        Top = 152
        Width = 63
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
        OnClick = btnNovaSobaClick
      end
      object btnBrisanjeSobe: TSpeedButton
        Left = 214
        Top = 152
        Width = 70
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
        OnClick = btnBrisanjeSobeClick
      end
      object btnSpreminjanje: TSpeedButton
        Left = 143
        Top = 152
        Width = 70
        Height = 25
        Caption = 'Spremeni'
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
      object Label19: TLabel
        Left = 220
        Top = 48
        Width = 19
        Height = 13
        Caption = 'Sob'
      end
      object Label20: TLabel
        Left = 220
        Top = 68
        Width = 25
        Height = 13
        Caption = 'Oseb'
      end
      object SumSob: TLabel
        Left = 248
        Top = 48
        Width = 30
        Height = 13
        Alignment = taCenter
        AutoSize = False
        Caption = '0'
        Color = clLime
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
      end
      object SumOseb: TLabel
        Left = 248
        Top = 68
        Width = 30
        Height = 13
        Alignment = taCenter
        AutoSize = False
        Caption = '0'
        Color = clLime
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
      end
      object Label21: TLabel
        Left = 220
        Top = 28
        Width = 43
        Height = 13
        Caption = 'Vpisanih:'
      end
      object btnVseSobe: TSpeedButton
        Left = 71
        Top = 152
        Width = 71
        Height = 25
        Caption = 'Vse sobe'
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
        OnClick = btnVseSobeClick
      end
      object btnBrisiVse: TSpeedButton
        Left = 214
        Top = 126
        Width = 70
        Height = 25
        Caption = 'Bri'#353'i vse'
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
        OnClick = btnBrisiVseClick
      end
      object DBGrid1: TwwDBGrid
        Left = 8
        Top = 20
        Width = 208
        Height = 128
        IniAttributes.Delimiter = ';;'
        TitleColor = clBtnFace
        FixedCols = 0
        ShowHorzScrollBar = True
        BorderStyle = bsNone
        DataSource = dmSobeRezervacije.dsSobeRezervacije
        MultiSelectOptions = [msoAutoUnselect, msoShiftSelect]
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
        TabOrder = 0
        TitleAlignment = taLeftJustify
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -11
        TitleFont.Name = 'MS Sans Serif'
        TitleFont.Style = []
        TitleLines = 1
        TitleButtons = False
        OnCalcCellColors = DBGrid1CalcCellColors
        OnColEnter = DBGrid1ColEnter
        OnDblClick = btnSpreminjanjeClick
        OnEnter = DBGrid1Enter
        OnKeyDown = DBGrid1KeyDown
      end
    end
    object gbStoritve: TGroupBox
      Left = 287
      Top = 0
      Width = 503
      Height = 185
      Align = alClient
      Caption = ' Osnovne &storitve '
      TabOrder = 0
      object btnNovaStoritev: TSpeedButton
        Left = 278
        Top = 152
        Width = 70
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
        OnClick = btnNovaStoritevClick
      end
      object btnBrisanjeStoritve: TSpeedButton
        Left = 420
        Top = 152
        Width = 70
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
        OnClick = btnBrisanjeStoritveClick
      end
      object Label22: TLabel
        Left = 18
        Top = 158
        Width = 42
        Height = 13
        Caption = 'Vrednost'
      end
      object VredRez: TLabel
        Left = 72
        Top = 158
        Width = 89
        Height = 13
        Alignment = taCenter
        AutoSize = False
        Caption = '0'
        Color = clLime
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
      end
      object btnSpreminjanjeStoritve: TSpeedButton
        Left = 349
        Top = 152
        Width = 70
        Height = 25
        Caption = 'Spremeni'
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
        OnClick = btnSpreminjanjeStoritveClick
      end
      object DBGrid2: TDBGrid
        Left = 8
        Top = 20
        Width = 489
        Height = 128
        BorderStyle = bsNone
        DataSource = dsStoritve
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
        TabOrder = 0
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -11
        TitleFont.Name = 'MS Sans Serif'
        TitleFont.Style = []
        OnEnter = DBGrid2Enter
        OnKeyDown = DBGrid2KeyDown
        Columns = <
          item
            Expanded = False
            FieldName = 'Naziv vrste'
            Title.Caption = 'Vrsta'
            Width = 60
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Naziv storitve'
            Title.Caption = 'Storitev'
            Width = 180
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Koliko'
            Title.Caption = 'Kol.'
            Width = 24
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'CenaStor'
            Title.Caption = 'Cena'
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Oznaka'
            Title.Caption = 'Valuta'
            Width = 35
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Cenik'
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Oblika'
            Width = 60
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'NacObrStor'
            Title.Caption = 'Obra'#269'un'
            Width = 70
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Placnik_ZDR'
            Title.Caption = 'Pla'#269'nik'
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'OBRAT_ID'
            Title.Caption = 'Obrat'
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Mark'
            Title.Caption = ' '
            Width = 10
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'POGODBA_ID'
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'CENIK_AI'
            Visible = True
          end>
      end
    end
  end
  object Panel5: TPanel
    Left = 0
    Top = 0
    Width = 790
    Height = 560
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 0
    object gbOP: TGroupBox
      Left = 0
      Top = 0
      Width = 484
      Height = 560
      Caption = ' Os&novni podatki '
      TabOrder = 0
      object Panel1: TPanel
        Left = 2
        Top = 15
        Width = 480
        Height = 149
        Align = alTop
        BevelOuter = bvNone
        TabOrder = 0
        object Label17: TLabel
          Left = 20
          Top = 5
          Width = 26
          Height = 13
          Caption = 'Obrat'
        end
        object Obdobje: TLabel
          Left = 20
          Top = 29
          Width = 55
          Height = 13
          Caption = 'Obdobje od'
        end
        object Label18: TLabel
          Left = 253
          Top = 29
          Width = 49
          Height = 13
          Caption = #352'tevilo dni'
        end
        object Label1: TLabel
          Left = 338
          Top = 29
          Width = 12
          Height = 13
          Caption = 'do'
        end
        object Label2: TLabel
          Left = 20
          Top = 54
          Width = 41
          Height = 13
          Caption = 'Agencija'
          FocusControl = edPartner
        end
        object Label4: TLabel
          Left = 20
          Top = 78
          Width = 22
          Height = 13
          Caption = 'Gost'
          FocusControl = edGost
        end
        object btnGost: TSpeedButton
          Left = 421
          Top = 74
          Width = 25
          Height = 21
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
          OnClick = btnGostClick
        end
        object btnPartner: TSpeedButton
          Left = 421
          Top = 50
          Width = 25
          Height = 21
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
          OnClick = btnPartnerClick
        end
        object btnVsebGost: TSpeedButton
          Left = 446
          Top = 74
          Width = 25
          Height = 21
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
          OnClick = btnVsebGostClick
        end
        object Label24: TLabel
          Left = 20
          Top = 102
          Width = 34
          Height = 13
          Caption = 'Dr'#382'ava'
        end
        object btnDrzava: TSpeedButton
          Left = 421
          Top = 98
          Width = 25
          Height = 21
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
          OnClick = btnDrzavaClick
        end
        object Label14: TLabel
          Left = 20
          Top = 131
          Width = 21
          Height = 13
          Caption = 'Spol'
        end
        object Label27: TLabel
          Left = 230
          Top = 130
          Width = 27
          Height = 13
          Caption = 'Cenik'
        end
        object Label28: TLabel
          Left = 191
          Top = 29
          Width = 17
          Height = 13
          Caption = 'Ura'
        end
        object SpeedButton3: TSpeedButton
          Left = 446
          Top = 50
          Width = 25
          Height = 21
          Hint = 'Opomba iz pogodbe'
          Glyph.Data = {
            76010000424D7601000000000000760000002800000020000000100000000100
            0400000000000001000000000000000000001000000010000000000000000000
            800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
            FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
            333333333333FF3333333333333C0C333333333333F777F3333333333CC0F0C3
            333333333777377F33333333C30F0F0C333333337F737377F333333C00FFF0F0
            C33333F7773337377F333CC0FFFFFF0F0C3337773F33337377F3C30F0FFFFFF0
            F0C37F7373F33337377F00FFF0FFFFFF0F0C7733373F333373770FFFFF0FFFFF
            F0F073F33373F333373730FFFFF0FFFFFF03373F33373F333F73330FFFFF0FFF
            00333373F33373FF77333330FFFFF000333333373F333777333333330FFF0333
            3333333373FF7333333333333000333333333333377733333333333333333333
            3333333333333333333333333333333333333333333333333333}
          NumGlyphs = 2
          ParentShowHint = False
          ShowHint = True
          OnClick = SpeedButton3Click
        end
        object rgSpol: TDBRadioGroup
          Left = 98
          Top = 117
          Width = 120
          Height = 32
          Columns = 2
          DataField = 'SPOL'
          DataSource = dmDolocila.dsDolocila
          Items.Strings = (
            'Mo'#353'ki'
            #381'enski')
          ParentBackground = True
          TabOrder = 11
          Values.Strings = (
            'M'
            'Z')
        end
        object cbObrat: TComboBox
          Left = 98
          Top = 1
          Width = 199
          Height = 21
          ItemHeight = 13
          TabOrder = 0
          Text = 'cbObrat'
          OnChange = cbObratChange
          OnExit = cbObratExit
        end
        object edObdobjeOd: TDBEdit
          Left = 98
          Top = 25
          Width = 62
          Height = 21
          AutoSelect = False
          DataField = 'DATUM_ZAC'
          DataSource = dmDolocila.dsDolocila
          TabOrder = 1
          OnExit = edObdobjeOdExit
        end
        object edDni: TEdit
          Left = 306
          Top = 25
          Width = 26
          Height = 21
          TabOrder = 3
          Text = 'edDni'
          OnChange = edDniChange
          OnExit = edDniExit
        end
        object edObdobjeDo: TDBEdit
          Left = 355
          Top = 25
          Width = 62
          Height = 21
          AutoSelect = False
          DataField = 'DATUM_KON'
          DataSource = dmDolocila.dsDolocila
          TabOrder = 4
          OnExit = edObdobjeDoExit
        end
        object edPartner: TDBEdit
          Left = 98
          Top = 50
          Width = 79
          Height = 21
          DataField = 'PARTNER_ID'
          DataSource = dmDolocila.dsDolocila
          TabOrder = 5
          OnExit = edPartnerExit
          OnKeyDown = edPartnerKeyDown
        end
        object edNazivPartnerja: TEdit
          Left = 182
          Top = 50
          Width = 235
          Height = 21
          TabStop = False
          ReadOnly = True
          TabOrder = 6
          Text = 'edNazivPartnerja'
        end
        object edNazivGosta: TDBEdit
          Left = 98
          Top = 74
          Width = 235
          Height = 21
          CharCase = ecUpperCase
          DataField = 'NAZIV_OSEBA'
          DataSource = dmDolocila.dsDolocila
          TabOrder = 7
          OnChange = edNazivGostaChange
          OnEnter = edNazivGostaEnter
          OnExit = edNazivGostaExit
          OnKeyDown = edNazivGostaKeyDown
        end
        object edGost: TDBEdit
          Left = 338
          Top = 74
          Width = 79
          Height = 21
          DataField = 'GOST_ID'
          DataSource = dmDolocila.dsDolocila
          TabOrder = 8
          OnExit = edGostExit
          OnKeyDown = edNazivGostaKeyDown
        end
        object edDrzava: TDBEdit
          Left = 98
          Top = 98
          Width = 79
          Height = 21
          DataField = 'DRZAVA_ID'
          DataSource = dmDolocila.dsDolocila
          TabOrder = 9
          OnExit = edDrzavaExit
          OnKeyDown = edDrzavaKeyDown
        end
        object edNazivDrzava: TEdit
          Left = 182
          Top = 98
          Width = 235
          Height = 21
          TabStop = False
          ReadOnly = True
          TabOrder = 10
          Text = 'edNazivDrzava'
        end
        object cbVrstaC: TwwDBLookupCombo
          Left = 268
          Top = 124
          Width = 150
          Height = 21
          DropDownAlignment = taLeftJustify
          Selected.Strings = (
            'NAZIV'#9'20'#9'NAZIV'#9'F')
          LookupTable = sqlCeniki
          LookupField = 'NAZIV'
          Style = csDropDownList
          TabOrder = 12
          AutoDropDown = True
          ShowButton = True
          SeqSearchOptions = [ssoEnabled, ssoCaseSensitive]
          PreciseEditRegion = False
          AllowClearKey = False
          OnChange = cbVrstaCChange
          OnExit = cbVrstaCExit
        end
        object wwDBDateTimePicker1: TwwDBDateTimePicker
          Left = 162
          Top = 25
          Width = 25
          Height = 21
          TabStop = False
          CalendarAttributes.Font.Charset = DEFAULT_CHARSET
          CalendarAttributes.Font.Color = clWindowText
          CalendarAttributes.Font.Height = -11
          CalendarAttributes.Font.Name = 'MS Sans Serif'
          CalendarAttributes.Font.Style = []
          DataField = 'DATUM_ZAC'
          DataSource = dmDolocila.dsDolocila
          Epoch = 1950
          Enabled = False
          ReadOnly = True
          ShowButton = False
          TabOrder = 13
          DisplayFormat = 'ddd'
        end
        object wwDBDateTimePicker2: TwwDBDateTimePicker
          Left = 420
          Top = 25
          Width = 25
          Height = 21
          TabStop = False
          CalendarAttributes.Font.Charset = DEFAULT_CHARSET
          CalendarAttributes.Font.Color = clWindowText
          CalendarAttributes.Font.Height = -11
          CalendarAttributes.Font.Name = 'MS Sans Serif'
          CalendarAttributes.Font.Style = []
          DataField = 'DATUM_KON'
          DataSource = dmDolocila.dsDolocila
          Epoch = 1950
          Enabled = False
          ReadOnly = True
          ShowButton = False
          TabOrder = 14
          DisplayFormat = 'ddd'
        end
        object wwDBDateTimePicker3: TwwDBDateTimePicker
          Left = 210
          Top = 25
          Width = 40
          Height = 21
          CalendarAttributes.Font.Charset = DEFAULT_CHARSET
          CalendarAttributes.Font.Color = clWindowText
          CalendarAttributes.Font.Height = -11
          CalendarAttributes.Font.Name = 'MS Sans Serif'
          CalendarAttributes.Font.Style = []
          CalendarAttributes.Options = []
          DataField = 'URA_PRIHODA'
          DataSource = dmDolocila.dsDolocila
          Epoch = 1950
          ShowButton = False
          TabOrder = 2
          UnboundDataType = wwDTEdtTime
          DisplayFormat = 'hh:mm'
        end
      end
      object Panel2: TPanel
        Left = 2
        Top = 251
        Width = 480
        Height = 22
        Align = alTop
        BevelOuter = bvNone
        TabOrder = 3
        object Label25: TLabel
          Left = 20
          Top = 4
          Width = 67
          Height = 13
          Caption = 'Prodajni kanal'
        end
        object btnProdKanal: TSpeedButton
          Left = 421
          Top = 0
          Width = 25
          Height = 21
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
          OnClick = btnProdKanalClick
        end
        object edProdKanal: TDBEdit
          Left = 98
          Top = 0
          Width = 54
          Height = 21
          DataField = 'TIP_PK_ID'
          DataSource = dmDolocila.dsDolocila
          TabOrder = 0
          OnExit = edProdKanalExit
          OnKeyDown = edProdKanalKeyDown
        end
        object edNazivProdKanal: TEdit
          Left = 155
          Top = 0
          Width = 262
          Height = 21
          TabStop = False
          ReadOnly = True
          TabOrder = 1
          Text = 'edNazivProdKanal'
        end
      end
      object Panel3: TPanel
        Left = 2
        Top = 325
        Width = 480
        Height = 73
        Align = alTop
        BevelOuter = bvNone
        TabOrder = 6
        object Label5: TLabel
          Left = 20
          Top = 6
          Width = 56
          Height = 13
          Caption = 'Tip prostora'
          FocusControl = edTipProstora
        end
        object btnTipProst: TSpeedButton
          Left = 421
          Top = 2
          Width = 25
          Height = 21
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
          OnClick = btnTipProstClick
        end
        object Label3: TLabel
          Left = 20
          Top = 30
          Width = 36
          Height = 13
          Caption = 'Zaseda'
        end
        object Label6: TLabel
          Left = 20
          Top = 55
          Width = 52
          Height = 13
          Caption = #352'tevilo sob'
          FocusControl = edSteviloSob
        end
        object Label7: TLabel
          Left = 206
          Top = 55
          Width = 58
          Height = 13
          Caption = #352'tevilo oseb'
          FocusControl = edOseb
        end
        object Label23: TLabel
          Left = 339
          Top = 55
          Width = 55
          Height = 13
          Caption = 'Pla'#269'lj. otrok'
        end
        object edOseb: TDBEdit
          Left = 280
          Top = 52
          Width = 54
          Height = 21
          DataField = 'KOLIKO_OSEB'
          DataSource = dmDolocila.dsDolocila
          TabOrder = 4
          Visible = False
          OnExit = edOsebExit
        end
        object DBRadioGroup1: TDBRadioGroup
          Left = 98
          Top = 19
          Width = 183
          Height = 32
          Columns = 2
          DataField = 'ALI_ZASEDA_LEZ'
          DataSource = dmDolocila.dsDolocila
          Items.Strings = (
            'Sobo'
            'Le'#382'i'#353#269'e')
          ParentBackground = True
          TabOrder = 1
          Values.Strings = (
            'N'
            'D')
          OnEnter = DBRadioGroup1Enter
          OnExit = DBRadioGroup1Exit
        end
        object edTipProstora: TDBEdit
          Left = 98
          Top = 2
          Width = 54
          Height = 21
          DataField = 'TIP_PROSTORA'
          DataSource = dmDolocila.dsDolocila
          TabOrder = 0
          OnExit = edTipProstoraExit
          OnKeyDown = edTipProstoraKeyDown
        end
        object edSteviloSob: TDBEdit
          Left = 98
          Top = 51
          Width = 54
          Height = 21
          DataField = 'KOLIKO_SOB'
          DataSource = dmDolocila.dsDolocila
          TabOrder = 2
          OnExit = edSteviloSobExit
        end
        object editOseb: TEdit
          Left = 279
          Top = 51
          Width = 54
          Height = 21
          TabOrder = 3
          Text = 'editOseb'
          OnExit = editOsebExit
        end
        object edOtrok: TDBEdit
          Left = 395
          Top = 51
          Width = 54
          Height = 21
          DataField = 'KOLIKO_OTROK'
          DataSource = dmDolocila.dsDolocila
          TabOrder = 5
          OnExit = edOtrokExit
        end
        object edNazivTipaProstora: TEdit
          Left = 155
          Top = 2
          Width = 262
          Height = 21
          TabStop = False
          ReadOnly = True
          TabOrder = 6
          Text = 'edNazivProdKanal'
        end
      end
      object pnlOtroci: TPanel
        Left = 2
        Top = 398
        Width = 480
        Height = 85
        Align = alTop
        BevelOuter = bvLowered
        TabOrder = 7
        object Label29: TLabel
          Left = 97
          Top = 2
          Width = 59
          Height = 13
          Caption = #352'tevilo otrok'
        end
        object Label30: TLabel
          Left = 169
          Top = 2
          Width = 33
          Height = 13
          Caption = 'Popust'
        end
        object Label31: TLabel
          Left = 431
          Top = 22
          Width = 10
          Height = 13
          Caption = '%'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label32: TLabel
          Left = 431
          Top = 43
          Width = 10
          Height = 13
          Caption = '%'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label33: TLabel
          Left = 431
          Top = 64
          Width = 10
          Height = 13
          Caption = '%'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label37: TLabel
          Left = 16
          Top = 2
          Width = 65
          Height = 13
          Caption = 'Datum rojstva'
          Visible = False
        end
        object edOtrok_1: TDBEdit
          Left = 98
          Top = 18
          Width = 50
          Height = 21
          DataField = 'KOLIKO_OTROK'
          DataSource = dmDolocila.dsDolocila
          TabOrder = 1
          OnExit = edOtrok_1Exit
        end
        object edPopId_1: TDBEdit
          Left = 167
          Top = 18
          Width = 36
          Height = 21
          DataField = 'POPUST_ID'
          DataSource = dmDolocila.dsDolocila
          TabOrder = 2
          OnExit = edPopId_1Exit
          OnKeyDown = edPopId_1KeyDown
        end
        object edNazivPop_1: TEdit
          Left = 204
          Top = 18
          Width = 186
          Height = 21
          TabStop = False
          ReadOnly = True
          TabOrder = 3
        end
        object edPopP_1: TDBEdit
          Left = 391
          Top = 18
          Width = 38
          Height = 21
          TabStop = False
          DataField = 'POPUST_PROC'
          DataSource = dmDolocila.dsDolocila
          ReadOnly = True
          TabOrder = 4
        end
        object edOtrok_2: TDBEdit
          Left = 98
          Top = 39
          Width = 50
          Height = 21
          DataField = 'KOLIKO_OTROK_1'
          DataSource = dmDolocila.dsDolocila
          TabOrder = 7
          OnExit = edOtrok_2Exit
        end
        object edPopId_2: TDBEdit
          Left = 167
          Top = 39
          Width = 36
          Height = 21
          DataField = 'POPUST_ID_1'
          DataSource = dmDolocila.dsDolocila
          TabOrder = 8
          OnExit = edPopId_2Exit
          OnKeyDown = edPopId_2KeyDown
        end
        object edNazivPop_2: TEdit
          Left = 204
          Top = 39
          Width = 186
          Height = 21
          TabStop = False
          ReadOnly = True
          TabOrder = 9
        end
        object edPopP_2: TDBEdit
          Left = 391
          Top = 39
          Width = 38
          Height = 21
          TabStop = False
          DataField = 'POPUST_PROC_1'
          DataSource = dmDolocila.dsDolocila
          ReadOnly = True
          TabOrder = 10
        end
        object edOtrok_3: TDBEdit
          Left = 98
          Top = 60
          Width = 50
          Height = 21
          DataField = 'KOLIKO_OTROK_2'
          DataSource = dmDolocila.dsDolocila
          TabOrder = 13
          OnExit = edOtrok_3Exit
        end
        object edPopId_3: TDBEdit
          Left = 167
          Top = 60
          Width = 36
          Height = 21
          DataField = 'POPUST_ID_2'
          DataSource = dmDolocila.dsDolocila
          TabOrder = 14
          OnExit = edPopId_3Exit
          OnKeyDown = edPopId_3KeyDown
        end
        object edNazivPop_3: TEdit
          Left = 204
          Top = 60
          Width = 186
          Height = 21
          TabStop = False
          ReadOnly = True
          TabOrder = 15
        end
        object edPopP_3: TDBEdit
          Left = 391
          Top = 60
          Width = 38
          Height = 21
          TabStop = False
          DataField = 'POPUST_PROC_2'
          DataSource = dmDolocila.dsDolocila
          ReadOnly = True
          TabOrder = 16
        end
        object DBEdit4: TDBEdit
          Left = 441
          Top = 18
          Width = 38
          Height = 21
          DataField = 'POPUST_ZNES'
          DataSource = dmDolocila.dsDolocila
          Enabled = False
          TabOrder = 5
          Visible = False
          OnExit = DBEdit4Exit
        end
        object DBEdit5: TDBEdit
          Left = 441
          Top = 39
          Width = 38
          Height = 21
          DataField = 'POPUST_ZNES_1'
          DataSource = dmDolocila.dsDolocila
          Enabled = False
          TabOrder = 11
          Visible = False
          OnExit = DBEdit5Exit
        end
        object DBEdit6: TDBEdit
          Left = 441
          Top = 60
          Width = 38
          Height = 21
          DataField = 'POPUST_ZNES_2'
          DataSource = dmDolocila.dsDolocila
          Enabled = False
          TabOrder = 17
          Visible = False
          OnExit = DBEdit6Exit
        end
        object cxDBDateEdit1: TcxDBDateEdit
          Left = 16
          Top = 18
          DataBinding.DataField = 'DATUM_1'
          DataBinding.DataSource = dmDolocila.dsDolocila
          Properties.AutoSelect = False
          Properties.InputKind = ikRegExpr
          Properties.OnEditValueChanged = cxDBDateEdit1PropertiesEditValueChanged
          Style.BorderStyle = ebs3D
          TabOrder = 0
          Visible = False
          Width = 79
        end
        object cxDBDateEdit2: TcxDBDateEdit
          Left = 16
          Top = 39
          DataBinding.DataField = 'DATUM_2'
          DataBinding.DataSource = dmDolocila.dsDolocila
          Properties.AutoSelect = False
          Properties.InputKind = ikRegExpr
          Properties.OnEditValueChanged = cxDBDateEdit2PropertiesEditValueChanged
          Style.BorderStyle = ebs3D
          TabOrder = 6
          Visible = False
          Width = 79
        end
        object cxDBDateEdit3: TcxDBDateEdit
          Left = 16
          Top = 60
          DataBinding.DataField = 'DATUM_3'
          DataBinding.DataSource = dmDolocila.dsDolocila
          Properties.AutoSelect = False
          Properties.InputKind = ikRegExpr
          Properties.OnEditValueChanged = cxDBDateEdit3PropertiesEditValueChanged
          Style.BorderStyle = ebs3D
          TabOrder = 12
          Visible = False
          Width = 79
        end
      end
      object Panel6: TPanel
        Left = 2
        Top = 483
        Width = 480
        Height = 44
        Align = alTop
        BevelOuter = bvNone
        TabOrder = 8
        object Label8: TLabel
          Left = 20
          Top = 6
          Width = 59
          Height = 13
          Caption = 'Prva storitev'
        end
        object Label9: TLabel
          Left = 206
          Top = 6
          Width = 70
          Height = 13
          Caption = 'Zadnja storitev'
        end
        object Label26: TLabel
          Left = 20
          Top = 26
          Width = 59
          Height = 13
          Caption = 'Status gosta'
        end
        object Label34: TLabel
          Left = 206
          Top = 26
          Width = 64
          Height = 13
          Caption = 'Status odobril'
        end
        object SpeedButton1: TSpeedButton
          Left = 451
          Top = 2
          Width = 20
          Height = 21
          Hint = 'Pripadajo'#269'i obroki po dnevih'
          Glyph.Data = {
            76010000424D7601000000000000760000002800000020000000100000000100
            0400000000000001000000000000000000001000000010000000000000000000
            800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
            FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
            333333333333FF3333333333333C0C333333333333F777F3333333333CC0F0C3
            333333333777377F33333333C30F0F0C333333337F737377F333333C00FFF0F0
            C33333F7773337377F333CC0FFFFFF0F0C3337773F33337377F3C30F0FFFFFF0
            F0C37F7373F33337377F00FFF0FFFFFF0F0C7733373F333373770FFFFF0FFFFF
            F0F073F33373F333373730FFFFF0FFFFFF03373F33373F333F73330FFFFF0FFF
            00333373F33373FF77333330FFFFF000333333373F333777333333330FFF0333
            3333333373FF7333333333333000333333333333377733333333333333333333
            3333333333333333333333333333333333333333333333333333}
          NumGlyphs = 2
          ParentShowHint = False
          ShowHint = True
          OnClick = SpeedButton1Click
        end
        object cbPrvaStoritev: TComboBox
          Left = 98
          Top = 2
          Width = 90
          Height = 21
          Style = csDropDownList
          ItemHeight = 13
          TabOrder = 0
          OnChange = cbPrvaStoritevChange
          Items.Strings = (
            'Zajtrk'
            'Kosilo'
            'Ve'#269'erja'
            'No'#269'itev')
        end
        object cbZadnjaStoritev: TComboBox
          Left = 279
          Top = 2
          Width = 90
          Height = 21
          Style = csDropDownList
          ItemHeight = 13
          TabOrder = 1
          OnChange = cbZadnjaStoritevChange
          Items.Strings = (
            'Zajtrk'
            'Kosilo'
            'Ve'#269'erja'
            'No'#269'itev')
        end
        object cbObroki: TComboBox
          Left = 385
          Top = 2
          Width = 65
          Height = 21
          Style = csDropDownList
          ItemHeight = 13
          TabOrder = 2
          OnChange = cbObrokiChange
          Items.Strings = (
            '-- --'
            'BB'
            'HB - K'
            'HB - V'
            'FB')
        end
        object cbStatGost: TDBLookupComboBox
          Left = 98
          Top = 23
          Width = 90
          Height = 21
          DataField = 'STATUS_GOSTA'
          DataSource = dmDolocila.dsDolocila
          KeyField = 'STATUS_GOSTA_ID'
          ListField = 'NAZIV'
          ListSource = dmGosti.dsStatusGosta
          TabOrder = 3
        end
        object cbDieta: TCheckBox
          Left = 204
          Top = 25
          Width = 88
          Height = 17
          Alignment = taLeftJustify
          Caption = 'Dieta'
          TabOrder = 4
          OnClick = cbDietaClick
        end
        object edOseba: TDBEdit
          Left = 279
          Top = 23
          Width = 46
          Height = 21
          DataField = 'OSEBA_ID_STAT'
          DataSource = dmDolocila.dsDolocila
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          TabOrder = 5
          OnExit = edOsebaExit
          OnKeyDown = edOsebaKeyDown
        end
        object edNazivOseba: TEdit
          Left = 327
          Top = 23
          Width = 145
          Height = 21
          TabStop = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          ReadOnly = True
          TabOrder = 6
          Text = 'edNazivOseba'
        end
        object cbFlambe: TCheckBox
          Left = 339
          Top = 25
          Width = 68
          Height = 17
          Alignment = taLeftJustify
          Caption = 'Flambe'
          TabOrder = 7
          OnClick = cbFlambeClick
        end
      end
      object pnlVP: TPanel
        Left = 2
        Top = 299
        Width = 480
        Height = 26
        Align = alTop
        BevelOuter = bvNone
        TabOrder = 5
        object Label11: TLabel
          Left = 20
          Top = 6
          Width = 65
          Height = 13
          Caption = 'Vrsta prostora'
        end
        object DBRadioGroup2: TDBRadioGroup
          Left = 98
          Top = -5
          Width = 183
          Height = 32
          Columns = 2
          DataField = 'VRSTA_PROSTORA'
          DataSource = dmDolocila.dsDolocila
          Items.Strings = (
            'SOBA'
            'DVORANE')
          ParentBackground = True
          TabOrder = 0
          Values.Strings = (
            '0'
            '1')
          OnChange = DBRadioGroup2Change
        end
      end
      object Panel7: TPanel
        Left = 2
        Top = 209
        Width = 480
        Height = 42
        Align = alTop
        BevelOuter = bvNone
        TabOrder = 2
        object Label10: TLabel
          Left = 20
          Top = 4
          Width = 44
          Height = 13
          Caption = 'Tip gosta'
          FocusControl = edTipGosta
        end
        object btnTipG: TSpeedButton
          Left = 421
          Top = 0
          Width = 25
          Height = 21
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
          OnClick = btnTipGClick
        end
        object Label16: TLabel
          Left = 20
          Top = 25
          Width = 62
          Height = 13
          Caption = 'Tip programa'
          FocusControl = edTipProgram
        end
        object btnTipP: TSpeedButton
          Left = 421
          Top = 21
          Width = 25
          Height = 21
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
          OnClick = btnTipPClick
        end
        object edTipGosta: TDBEdit
          Left = 98
          Top = 0
          Width = 54
          Height = 21
          DataField = 'TIP_GOST_ID'
          DataSource = dmDolocila.dsDolocila
          TabOrder = 0
          OnExit = edTipGostaExit
          OnKeyDown = edTipGostaKeyDown
        end
        object edNazivTipaGosta: TEdit
          Left = 155
          Top = 0
          Width = 262
          Height = 21
          TabStop = False
          ReadOnly = True
          TabOrder = 1
          Text = 'edNazivTipaGosta'
        end
        object edTipProgram: TDBEdit
          Left = 98
          Top = 21
          Width = 54
          Height = 21
          DataField = 'TIP_PROGRAM_ID'
          DataSource = dmDolocila.dsDolocila
          TabOrder = 2
          OnExit = edTipProgramExit
          OnKeyDown = edTipProgramKeyDown
        end
        object edNazivTipaProg: TEdit
          Left = 155
          Top = 21
          Width = 262
          Height = 21
          TabStop = False
          ReadOnly = True
          TabOrder = 3
          Text = 'edNazivTipaProg'
        end
      end
      object pnlTel: TPanel
        Left = 2
        Top = 164
        Width = 480
        Height = 45
        Align = alTop
        BevelOuter = bvNone
        TabOrder = 1
        object Label12: TLabel
          Left = 20
          Top = 5
          Width = 36
          Height = 13
          Caption = 'Telefon'
        end
        object Label13: TLabel
          Left = 230
          Top = 5
          Width = 35
          Height = 13
          Caption = 'Telefax'
        end
        object Label15: TLabel
          Left = 20
          Top = 26
          Width = 28
          Height = 13
          Caption = 'E-mail'
        end
        object dbTel: TDBEdit
          Left = 98
          Top = 1
          Width = 120
          Height = 21
          DataField = 'TEL'
          DataSource = dmDolocila.dsDolocila
          TabOrder = 0
        end
        object DBEdit1: TDBEdit
          Left = 268
          Top = 1
          Width = 150
          Height = 21
          DataField = 'FAX'
          DataSource = dmDolocila.dsDolocila
          TabOrder = 1
        end
        object DBEdit3: TDBEdit
          Left = 98
          Top = 22
          Width = 172
          Height = 21
          DataField = 'EMAIL'
          DataSource = dmDolocila.dsDolocila
          TabOrder = 2
          OnExit = DBEdit3Exit
        end
      end
      object pnlStatus: TPanel
        Left = 2
        Top = 527
        Width = 480
        Height = 31
        Align = alTop
        TabOrder = 9
        object Label35: TLabel
          Left = 8
          Top = 8
          Width = 30
          Height = 13
          Caption = 'Status'
        end
        object lblOpcija: TLabel
          Left = 267
          Top = 8
          Width = 30
          Height = 13
          Caption = 'Opcija'
        end
        object cbStatus: TComboBox
          Left = 72
          Top = 5
          Width = 181
          Height = 21
          Style = csDropDownList
          ItemHeight = 13
          TabOrder = 0
          OnChange = cbStatusChange
          OnExit = cbStatusExit
          Items.Strings = (
            'Nepotrjena'
            'Potrjena'
            'Pogodbena'
            'Informativna'
            'Ponudba'
            'Napotnica')
        end
        object edOpcija: TDBEdit
          Left = 331
          Top = 5
          Width = 64
          Height = 21
          AutoSelect = False
          DataField = 'DAT_OPCIJA'
          DataSource = dmDolocila.dsDolocila
          TabOrder = 1
          OnChange = edOpcijaChange
          OnExit = edOpcijaExit
        end
      end
      object pnlPromoK: TPanel
        Left = 2
        Top = 273
        Width = 480
        Height = 26
        Align = alTop
        BevelOuter = bvNone
        TabOrder = 4
        object Label36: TLabel
          Left = 20
          Top = 5
          Width = 57
          Height = 13
          Caption = 'Promo koda'
        end
        object DBEdit2: TDBEdit
          Left = 98
          Top = 1
          Width = 320
          Height = 21
          DataField = 'PROMO_KODA'
          DataSource = dmDolocila.dsDolocila
          TabOrder = 0
        end
      end
    end
    object gbOpombe: TGroupBox
      Left = 484
      Top = 0
      Width = 311
      Height = 150
      Caption = ' &Opombe - recepcija '
      TabOrder = 1
      object Memo1: TMemo
        Left = 14
        Top = 18
        Width = 282
        Height = 124
        Lines.Strings = (
          'Memo1')
        MaxLength = 1255
        ScrollBars = ssVertical
        TabOrder = 0
        OnChange = Memo1Change
        OnEnter = Memo1Enter
        OnExit = Memo1Exit
      end
    end
    object GroupBox2: TGroupBox
      Left = 484
      Top = 147
      Width = 311
      Height = 100
      Caption = ' Opombe - &gospodinjstvo'
      TabOrder = 2
      object Memo2: TMemo
        Left = 14
        Top = 18
        Width = 282
        Height = 75
        TabStop = False
        Lines.Strings = (
          'Memo1')
        MaxLength = 1000
        ScrollBars = ssVertical
        TabOrder = 0
        OnChange = Memo2Change
      end
    end
    object GroupBox1: TGroupBox
      Left = 484
      Top = 245
      Width = 311
      Height = 105
      Caption = ' Opombe - &zdravstvo '
      TabOrder = 3
      object Memo4: TMemo
        Left = 14
        Top = 18
        Width = 282
        Height = 75
        TabStop = False
        Lines.Strings = (
          'Memo1')
        MaxLength = 1150
        ScrollBars = ssVertical
        TabOrder = 0
        OnChange = Memo4Change
      end
    end
    object Panel9: TPanel
      Left = 499
      Top = 353
      Width = 127
      Height = 80
      TabOrder = 4
      Visible = False
      object lbl_R: TLabel
        Left = 4
        Top = 10
        Width = 20
        Height = 13
        Caption = 'PZ :'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clGreen
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
      end
      object lbl_R_vr: TLabel
        Left = 45
        Top = 10
        Width = 13
        Height = 13
        Caption = '---'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clGreen
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object lbl_K: TLabel
        Left = 4
        Top = 31
        Width = 36
        Height = 13
        Caption = 'Stanje :'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clGreen
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
      end
      object lbl_K_vr: TLabel
        Left = 45
        Top = 31
        Width = 13
        Height = 13
        Caption = '---'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clGreen
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object SpeedButton5: TSpeedButton
        Left = 1
        Top = 57
        Width = 125
        Height = 22
        Caption = 'PZ - opomba'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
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
        ParentFont = False
        OnClick = SpeedButton5Click
      end
    end
  end
  object grdSubGost: TwwDBGrid
    Left = 151
    Top = 110
    Width = 650
    Height = 93
    TabStop = False
    Selected.Strings = (
      'NAZIV'#9'25'#9'NAZIV'
      'NAS_KRAJ'#9'16'#9'NAS_KRAJ'
      'NAS_ULICA'#9'20'#9'NAS_ULICA'
      'DAT_ROJSTVA'#9'10'#9'DAT_ROJSTVA'
      'CRM'#9'10'#9'CRM'
      'STATUS'#9'8'#9'STATUS'
      'OPOMBA'#9'100'#9'OPOMBA'
      'OZNAKA'#9'5'#9'OZNAKA'
      'TEL'#9'15'#9'TEL'
      'EMAIL'#9'50'#9'EMAIL')
    IniAttributes.Delimiter = ';;'
    TitleColor = clBtnFace
    FixedCols = 0
    ShowHorzScrollBar = True
    BorderStyle = bsNone
    Ctl3D = False
    DataSource = wwDataSource1
    KeyOptions = []
    Options = [dgIndicator, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit, dgWordWrap]
    ParentCtl3D = False
    TabOrder = 1
    TitleAlignment = taLeftJustify
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    TitleLines = 1
    TitleButtons = False
    Visible = False
    OnCalcCellColors = grdSubGostCalcCellColors
    OnExit = grdSubGostExit
    OnKeyDown = grdSubGostKeyDown
  end
  object pnlOpomba: TPanel
    Left = 542
    Top = 81
    Width = 213
    Height = 113
    BevelInner = bvRaised
    BevelWidth = 2
    Caption = 'pnlOpomba'
    TabOrder = 2
    Visible = False
    object Memo3: TMemo
      Left = 4
      Top = 27
      Width = 205
      Height = 82
      Align = alClient
      Lines.Strings = (
        'Memo1')
      ReadOnly = True
      ScrollBars = ssVertical
      TabOrder = 0
      OnEnter = Memo3Enter
      OnExit = Memo3Exit
    end
    object Panel13: TPanel
      Left = 4
      Top = 4
      Width = 205
      Height = 23
      Align = alTop
      Caption = 'OPOMBA IZ POGODBE'
      TabOrder = 1
    end
  end
  object sqlStoritve: TFDQuery
    OnCalcFields = sqlStoritveCalcFields
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT VRSTA_STORITVE,STORITEV_ID,CENIK_AI,POGODBA_ID,'
      '       OBLIKA_STORITVE,KOLICINA,CENA,VALUTA_ID,PLACNIK,OBRAT_ID,'
      '       NAC_OBR_STORITEV,AG_POPUST_ODS'
      'FROM REZERV_STORITVE'
      'WHERE REZERVACIJA_ID = :1 AND DOLOCILO_ID = :2')
    Left = 512
    Top = 288
    ParamData = <
      item
        DataType = ftInteger
        Name = '1'
        ParamType = ptUnknown
        Value = 1
      end
      item
        DataType = ftInteger
        Name = '2'
        ParamType = ptUnknown
        Value = 1
      end>
    object sqlStoritveVRSTA_STORITVE: TFloatField
      FieldName = 'VRSTA_STORITVE'

    end
    object sqlStoritveSTORITEV_ID: TFloatField
      FieldName = 'STORITEV_ID'

    end
    object sqlStoritveCENIK_AI: TFloatField
      FieldName = 'CENIK_AI'

    end
    object sqlStoritvePOGODBA_ID: TFloatField
      FieldName = 'POGODBA_ID'

    end
    object sqlStoritveOBLIKA_STORITVE: TFloatField
      FieldName = 'OBLIKA_STORITVE'

    end
    object sqlStoritveKOLICINA: TFloatField
      FieldName = 'KOLICINA'

    end
    object sqlStoritveCENA: TFloatField
      FieldName = 'CENA'

      DisplayFormat = '##,###,##0.00'
    end
    object sqlStoritveVALUTA_ID: TFloatField
      FieldName = 'VALUTA_ID'

    end
    object sqlStoritveNazivvrste: TStringField
      DisplayWidth = 12
      FieldKind = fkCalculated
      FieldName = 'Naziv vrste'
      Size = 12
      Calculated = True
    end
    object sqlStoritveNazivstoritve: TStringField
      FieldKind = fkCalculated
      FieldName = 'Naziv storitve'
      Size = 30
      Calculated = True
    end
    object sqlStoritveOznaka: TStringField
      FieldKind = fkCalculated
      FieldName = 'Oznaka'
      Calculated = True
    end
    object sqlStoritveCenaStor: TFloatField
      FieldKind = fkCalculated
      FieldName = 'CenaStor'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlStoritveOblika: TStringField
      FieldKind = fkCalculated
      FieldName = 'Oblika'
      Calculated = True
    end
    object sqlStoritveKoliko: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Koliko'
      Calculated = True
    end
    object sqlStoritveMark: TStringField
      FieldKind = fkCalculated
      FieldName = 'Mark'
      Calculated = True
    end
    object sqlStoritvePLACNIK: TStringField
      FieldName = 'PLACNIK'

      Size = 3
    end
    object sqlStoritvePlacnik_ZDR: TStringField
      FieldKind = fkCalculated
      FieldName = 'Placnik_ZDR'
      Size = 3
      Calculated = True
    end
    object sqlStoritveOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'

    end
    object sqlStoritveCenik: TStringField
      DisplayWidth = 20
      FieldKind = fkCalculated
      FieldName = 'Cenik'
      Size = 30
      Calculated = True
    end
    object sqlStoritveNacObrStor: TStringField
      FieldKind = fkCalculated
      FieldName = 'NacObrStor'
      Calculated = True
    end
    object sqlStoritveNAC_OBR_STORITEV: TFloatField
      FieldName = 'NAC_OBR_STORITEV'

    end
    object sqlStoritveAG_POPUST_ODS: TFloatField
      FieldName = 'AG_POPUST_ODS'

    end
  end
  object dsStoritve: TDataSource
    DataSet = sqlStoritve
    Left = 594
    Top = 288
  end
  object sqlCeniki: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select NAZIV,CENIK_ID'
      'from VRSTA_CENIKA'
      'where VRSTA<2'
      '  and REC_ZDR=1'
      '  and (CENIK_ID in (999999,999998,:MaxPogCen) OR'
      '       CENIK_ID in (select distinct POGODBA_ID from CENIK'
      '                     where CENIK.OBRAT_ID = :Obrat'
      '                       and CENIK.DAT_VELJ_OD <= :DatDo'
      '                       and CENIK.DAT_VELJ_DO >= :DatOd'
      '                       and CENIK.POGODBA_ID >= :MaxPogCen))'
      'order by NAZIV'
      '')
    ValidateWithMask = True
    Left = 692
    Top = 29
    ParamData = <
      item
        DataType = ftUnknown
        Name = 'MaxPogCen'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Obrat'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'DatDo'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'DatOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'MaxPogCen'
        ParamType = ptUnknown
      end>
    object sqlCenikiNAZIV: TStringField
      DisplayWidth = 20
      FieldName = 'NAZIV'

      Size = 30
    end
    object sqlCenikiCENIK_ID: TFloatField
      FieldName = 'CENIK_ID'

      Visible = False
    end
  end
  object sqlSubGost: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select GOST.NAZIV, GOST.SPOL, GOST.DAT_ROJSTVA, GOST.DRZAVA_ID, ' +
        'DRZAVA.OZNAKA, LPAD('#39' '#39',10) CRM,'
      
        '       SUBSTR(decode(GOST.STALNOST,1,null,decode(STATUS_GOSTA.NA' +
        'ZIV,'#39'Otrok'#39',null,STATUS_GOSTA.NAZIV)),1,8) as Status,'
      
        '       GOST.NAS_ULICA, GOST.NAS_POSTA, GOST.NAS_KRAJ, GOST.TEL, ' +
        'GOST.FAX, GOST.EMAIL,'
      
        '       GOST.GOST_ID, GOST.POPUST_ID, GOST.ODSTOTEK, SUBSTR(GOST.' +
        'OPOMBA,1,100) as OPOMBA,'
      '       GOST.PARTNER_ID'
      'from GOST, DRZAVA, STATUS_GOSTA'
      'where GOST.STALNOST=STATUS_GOSTA.STATUS_GOSTA_ID'
      '  and GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID'
      '  and GOST.NAZIV like :Naz')
    ValidateWithMask = True
    Left = 624
    Top = 36
    ParamData = <
      item
        DataType = ftString
        Name = 'Naz'
        ParamType = ptUnknown
        Value = #352'TANDEKER IGOR'
      end>
    object sqlSubGostNAZIV: TStringField
      DisplayWidth = 25
      FieldName = 'NAZIV'

      Size = 50
    end
    object sqlSubGostNAS_KRAJ: TStringField
      DisplayWidth = 16
      FieldName = 'NAS_KRAJ'

      Size = 30
    end
    object sqlSubGostNAS_ULICA: TStringField
      DisplayWidth = 20
      FieldName = 'NAS_ULICA'

      Size = 30
    end
    object sqlSubGostDAT_ROJSTVA: TDateTimeField
      DisplayWidth = 10
      FieldName = 'DAT_ROJSTVA'

    end
    object sqlSubGostCRM: TStringField
      DisplayWidth = 10
      FieldName = 'CRM'
      Size = 10
    end
    object sqlSubGostSTATUS: TStringField
      DisplayWidth = 8
      FieldName = 'STATUS'
      Size = 8
    end
    object sqlSubGostOPOMBA: TStringField
      DisplayWidth = 100
      FieldName = 'OPOMBA'
      Size = 100
    end
    object sqlSubGostOZNAKA: TStringField
      DisplayWidth = 5
      FieldName = 'OZNAKA'

      Size = 5
    end
    object sqlSubGostTEL: TStringField
      DisplayWidth = 15
      FieldName = 'TEL'

      Size = 50
    end
    object sqlSubGostEMAIL: TStringField
      DisplayWidth = 50
      FieldName = 'EMAIL'

      Size = 50
    end
    object sqlSubGostSPOL: TStringField
      DisplayWidth = 3
      FieldName = 'SPOL'

      Visible = False
      Size = 1
    end
    object sqlSubGostNAS_POSTA: TStringField
      DisplayWidth = 8
      FieldName = 'NAS_POSTA'

      Visible = False
      Size = 9
    end
    object sqlSubGostDRZAVA_ID: TFloatField
      DisplayWidth = 5
      FieldName = 'DRZAVA_ID'

      Visible = False
    end
    object sqlSubGostFAX: TStringField
      FieldName = 'FAX'

      Visible = False
      Size = 50
    end
    object sqlSubGostGOST_ID: TFloatField
      FieldName = 'GOST_ID'

      Visible = False
    end
    object sqlSubGostPOPUST_ID: TFloatField
      FieldName = 'POPUST_ID'

      Visible = False
    end
    object sqlSubGostODSTOTEK: TFloatField
      FieldName = 'ODSTOTEK'

      Visible = False
    end
    object sqlSubGostPARTNER_ID: TFloatField
      FieldName = 'PARTNER_ID'
    end
  end
  object wwDataSource1: TwwDataSource
    DataSet = sqlSubGost
    Left = 626
    Top = 86
  end
end
