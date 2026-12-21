object dlgPogodba: TdlgPogodba
  Left = 261
  Top = 100
  BorderIcons = [biSystemMenu]
  Caption = 'dlgPogodba'
  ClientHeight = 807
  ClientWidth = 905
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clBlack
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  KeyPreview = True
  OldCreateOrder = True
  Position = poScreenCenter
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object StatusBar1: TStatusBar
    Left = 0
    Top = 788
    Width = 905
    Height = 19
    Panels = <>
  end
  object Panel3: TPanel
    Left = 0
    Top = 753
    Width = 905
    Height = 35
    Align = alBottom
    TabOrder = 5
    object btnOk: TBitBtn
      Left = 212
      Top = 5
      Width = 75
      Height = 25
      Caption = 'OK'
      ModalResult = 1
      TabOrder = 0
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
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00030303030303
        0303030303030303030303030303030303030303030303030303030303030303
        03030303030303030303030303030303030303030303FF030303030303030303
        03030303030303040403030303030303030303030303030303F8F8FF03030303
        03030303030303030303040202040303030303030303030303030303F80303F8
        FF030303030303030303030303040202020204030303030303030303030303F8
        03030303F8FF0303030303030303030304020202020202040303030303030303
        0303F8030303030303F8FF030303030303030304020202FA0202020204030303
        0303030303F8FF0303F8FF030303F8FF03030303030303020202FA03FA020202
        040303030303030303F8FF03F803F8FF0303F8FF03030303030303FA02FA0303
        03FA0202020403030303030303F8FFF8030303F8FF0303F8FF03030303030303
        FA0303030303FA0202020403030303030303F80303030303F8FF0303F8FF0303
        0303030303030303030303FA0202020403030303030303030303030303F8FF03
        03F8FF03030303030303030303030303FA020202040303030303030303030303
        0303F8FF0303F8FF03030303030303030303030303FA02020204030303030303
        03030303030303F8FF0303F8FF03030303030303030303030303FA0202020403
        030303030303030303030303F8FF0303F8FF03030303030303030303030303FA
        0202040303030303030303030303030303F8FF03F8FF03030303030303030303
        03030303FA0202030303030303030303030303030303F8FFF803030303030303
        030303030303030303FA0303030303030303030303030303030303F803030303
        0303030303030303030303030303030303030303030303030303030303030303
        0303}
      NumGlyphs = 2
    end
    object btnCancel: TBitBtn
      Left = 316
      Top = 5
      Width = 75
      Height = 25
      TabOrder = 1
      Kind = bkCancel
    end
  end
  object PageControl1: TPageControl
    Left = 0
    Top = 461
    Width = 905
    Height = 292
    ActivePage = TabSheet1
    Align = alClient
    TabOrder = 4
    OnEnter = PageControl1Enter
    object TabSheet1: TTabSheet
      Caption = '&Storitve'
      object Panel2: TPanel
        Left = 0
        Top = 0
        Width = 897
        Height = 41
        Align = alTop
        TabOrder = 0
        object btnBrisanje: TSpeedButton
          Left = 560
          Top = 8
          Width = 75
          Height = 25
          Hint = 'Brisanje izbrane storitve iz cenika'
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
          ParentShowHint = False
          ShowHint = True
          OnClick = btnBrisanjeClick
        end
        object btnSpreminjanje: TSpeedButton
          Left = 332
          Top = 8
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
        object btnIzbira: TSpeedButton
          Left = 256
          Top = 8
          Width = 75
          Height = 25
          Hint = 'Prenos storitve v cenik'
          Caption = 'Storitev'
          Glyph.Data = {
            76010000424D7601000000000000760000002800000020000000100000000100
            0400000000000001000000000000000000001000000010000000000000000000
            800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
            FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
            3333333333333333333333333333333333333FFF333333333333000333333333
            3333777FFF3FFFFF33330B000300000333337F777F777773F333000E00BFBFB0
            3333777F773333F7F333000E0BFBF0003333777F7F3337773F33000E0FBFBFBF
            0333777F7F3333FF7FFF000E0BFBF0000003777F7F3337777773000E0FBFBFBF
            BFB0777F7F33FFFFFFF7000E0BF000000003777F7FF777777773000000BFB033
            33337777773FF733333333333300033333333333337773333333333333333333
            3333333333333333333333333333333333333333333333333333333333333333
            3333333333333333333333333333333333333333333333333333}
          NumGlyphs = 2
          ParentShowHint = False
          ShowHint = True
          OnClick = btnIzbiraClick
        end
        object btnCene: TSpeedButton
          Left = 408
          Top = 8
          Width = 75
          Height = 25
          Hint = 'Postavitev cene'
          Caption = 'Cena'
          Glyph.Data = {
            76010000424D7601000000000000760000002800000020000000100000000100
            0400000000000001000000000000000000001000000010000000000000000000
            800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
            FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00337000000000
            73333337777777773F333308888888880333337F3F3F3FFF7F33330808089998
            0333337F737377737F333308888888880333337F3F3F3F3F7F33330808080808
            0333337F737373737F333308888888880333337F3F3F3F3F7F33330808080808
            0333337F737373737F333308888888880333337F3F3F3F3F7F33330808080808
            0333337F737373737F333308888888880333337F3FFFFFFF7F33330800000008
            0333337F7777777F7F333308000E0E080333337F7FFFFF7F7F33330800000008
            0333337F777777737F333308888888880333337F333333337F33330888888888
            03333373FFFFFFFF733333700000000073333337777777773333}
          NumGlyphs = 2
          ParentShowHint = False
          ShowHint = True
          OnClick = btnCeneClick
        end
        object btnPrenos: TSpeedButton
          Left = 180
          Top = 8
          Width = 75
          Height = 25
          Hint = 'Prenos storitve iz drugega cenika'
          Caption = 'Prenos'
          Glyph.Data = {
            76010000424D7601000000000000760000002800000020000000100000000100
            0400000000000001000000000000000000001000000010000000000000000000
            800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
            FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
            3333333333333333333333333333333333333FFF333333333333000333333333
            3333777FFF3FFFFF33330B000300000333337F777F777773F333000E00BFBFB0
            3333777F773333F7F333000E0BFBF0003333777F7F3337773F33000E0FBFBFBF
            0333777F7F3333FF7FFF000E0BFBF0000003777F7F3337777773000E0FBFBFBF
            BFB0777F7F33FFFFFFF7000E0BF000000003777F7FF777777773000000BFB033
            33337777773FF733333333333300033333333333337773333333333333333333
            3333333333333333333333333333333333333333333333333333333333333333
            3333333333333333333333333333333333333333333333333333}
          NumGlyphs = 2
          ParentShowHint = False
          ShowHint = True
          OnClick = btnPrenosClick
        end
        object btnSestava: TSpeedButton
          Left = 484
          Top = 8
          Width = 75
          Height = 25
          Hint = 'Dolo'#269'anje sestave bivanja'
          Caption = 'Sestava'
          Glyph.Data = {
            76010000424D7601000000000000760000002800000020000000100000000100
            0400000000000001000000000000000000001000000010000000000000000000
            800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
            FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
            333333333333333FF3FF3333333333CC30003333333333773777333333333C33
            3000333FF33337F33777339933333C3333333377F33337F3333F339933333C33
            33003377333337F33377333333333C333300333F333337F33377339333333C33
            3333337FF3333733333F33993333C33333003377FF33733333773339933C3333
            330033377FF73F33337733339933C33333333FF377F373F3333F993399333C33
            330077F377F337F33377993399333C33330077FF773337F33377399993333C33
            33333777733337F333FF333333333C33300033333333373FF7773333333333CC
            3000333333333377377733333333333333333333333333333333}
          NumGlyphs = 2
          ParentShowHint = False
          ShowHint = True
          OnClick = btnSestavaClick
        end
        object btnKopiranjeBivanja: TSpeedButton
          Left = 104
          Top = 8
          Width = 75
          Height = 25
          Hint = 'Kopiranje sestave teko'#269'ega bivanja v novo'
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
          ShowHint = True
          OnClick = btnKopiranjeBivanjaClick
        end
        object btnCarovnik: TBitBtn
          Left = 15
          Top = 8
          Width = 75
          Height = 25
          Caption = #268'arovnik'
          TabOrder = 0
          OnClick = btnCarovnikClick
        end
        object btnTiskaj_C: TBitBtn
          Left = 651
          Top = 8
          Width = 65
          Height = 25
          Caption = 'Cenik'
          TabOrder = 1
          OnClick = btnTiskaj_CClick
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
          Left = 717
          Top = 8
          Width = 65
          Height = 25
          Caption = 'Bivanja'
          TabOrder = 2
          OnClick = BitBtn1Click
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
      object grdCenik: TDBGrid
        Left = 0
        Top = 41
        Width = 897
        Height = 223
        Align = alClient
        BorderStyle = bsNone
        DataSource = dmCenik.dsCenik
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit, dgMultiSelect]
        TabOrder = 1
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clBlack
        TitleFont.Height = -11
        TitleFont.Name = 'MS Sans Serif'
        TitleFont.Style = []
        OnDblClick = grdCenikDblClick
        OnKeyDown = grdCenikKeyDown
        Columns = <
          item
            Expanded = False
            FieldName = 'Naziv vrste'
            Width = 80
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'STORITEV_ID'
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'NAZIV'
            Width = 200
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Naziv obrata'
            Width = 121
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
            FieldName = 'Valuta0'
            Width = 64
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Cena0'
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Valuta1'
            Width = 64
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Cena1'
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Valuta2'
            Width = 64
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Cena2'
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Valuta3'
            Width = 64
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Cena3'
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Valuta4'
            Width = 64
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Cena4'
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Valuta5'
            Width = 64
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Cena5'
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Valuta6'
            Width = 64
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Cena6'
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Valuta7'
            Width = 64
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Cena7'
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Valuta8'
            Width = 64
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Cena8'
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Valuta9'
            Width = 64
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Cena9'
            Width = 82
            Visible = True
          end>
      end
    end
    object TabSheet2: TTabSheet
      Caption = '&Rezervacije'
      ExplicitLeft = 0
      ExplicitTop = 0
      ExplicitWidth = 0
      ExplicitHeight = 0
      object Panel1: TPanel
        Left = 0
        Top = 29
        Width = 897
        Height = 31
        Align = alTop
        TabOrder = 2
        object btnNovaR: TSpeedButton
          Left = 137
          Top = 3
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
          OnClick = btnNovaRClick
        end
        object btnSpreminjanjeR: TSpeedButton
          Left = 208
          Top = 3
          Width = 85
          Height = 25
          Caption = 'Vsebina rez.'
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
          OnClick = btnSpreminjanjeRClick
        end
        object btnBrisanjeR: TSpeedButton
          Left = 522
          Top = 3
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
          OnClick = btnBrisanjeRClick
        end
        object btnSpreminjanjeDolocila: TSpeedButton
          Left = 294
          Top = 3
          Width = 85
          Height = 25
          Caption = 'Vsebina dol.'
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
          OnClick = btnSpreminjanjeDolocilaClick
        end
        object btnKopiranje: TSpeedButton
          Left = 451
          Top = 3
          Width = 70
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
        object fldSearch: TEdit
          Left = 11
          Top = 3
          Width = 121
          Height = 21
          Enabled = False
          TabOrder = 0
          Text = 'fldSearch'
        end
        object btnStorno: TBitBtn
          Left = 380
          Top = 3
          Width = 70
          Height = 25
          Caption = 'Storno'
          TabOrder = 1
          OnClick = btnStornoClick
          Glyph.Data = {
            76010000424D7601000000000000760000002800000020000000100000000100
            0400000000000001000000000000000000001000000010000000000000000000
            800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
            FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00555555555555
            55555FFFFFFF5F55FFF5777777757559995777777775755777F7555555555550
            305555555555FF57F7F555555550055BB0555555555775F777F55555550FB000
            005555555575577777F5555550FB0BF0F05555555755755757F555550FBFBF0F
            B05555557F55557557F555550BFBF0FB005555557F55575577F555500FBFBFB0
            B05555577F555557F7F5550E0BFBFB00B055557575F55577F7F550EEE0BFB0B0
            B05557FF575F5757F7F5000EEE0BFBF0B055777FF575FFF7F7F50000EEE00000
            B0557777FF577777F7F500000E055550805577777F7555575755500000555555
            05555777775555557F5555000555555505555577755555557555}
          NumGlyphs = 2
        end
        object btnWord: TBitBtn
          Left = 593
          Top = 3
          Width = 70
          Height = 25
          Caption = 'Word'
          TabOrder = 2
          OnClick = btnWordClick
          Glyph.Data = {
            F6000000424DF600000000000000760000002800000010000000100000000100
            0400000000008000000000000000000000001000000010000000000000000000
            80000080000000808000800000008000800080800000C0C0C000808080000000
            FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777777777777
            77777777777777777777700007000077777770EEE00EEE07777770EEE00EEE07
            777770EEEE0EEEE0777770EEEE0EEEE0777770EE0EEEE0EE077770EE00EEE00E
            077770EE00EEE00EE07770EE070EE070E07770EE070EE070EE070EEEE070E00E
            EEE0000000700070000077777777777777777777777777777777}
        end
        object btnTiskaj: TBitBtn
          Left = 735
          Top = 3
          Width = 70
          Height = 25
          Caption = 'Tiskaj'
          TabOrder = 4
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
        object btnMail: TBitBtn
          Left = 664
          Top = 3
          Width = 70
          Height = 25
          Caption = 'E-mail'
          TabOrder = 3
          OnClick = btnMailClick
          Glyph.Data = {
            B6010000424DB601000000000000760000002800000020000000140000000100
            0400000000004001000000000000000000001000000010000000000000000000
            800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
            FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00FFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFC4CCFF
            FFFFFFFFFF8888FFFFFFFFFFFC4CC6CFFFFFFFFFF888878FFFFFFFFFF4FFC66C
            F4FFFFFFF8FF8778F8FF700000000C6E440077777777787788777FFBFFBFFFCE
            E4F07FF8FF8FFF8778F77FFFFBFBFBCEE4B07FFFF8F8FF8778F77FFFFFFFFCCC
            C4F07FFFFFFFF88888F77FFFFBFBFBFBFFB07FFFF8F8FFFFFFF77FFFFFFFFBFF
            BFF07FFFFFFFFFFFFFF77F44444BFBFB91B07F88888FFF8F87F77FCCC4FFFFFF
            99F07F8888FFFFFF88F77FCC64FBFFBFBFB07F8878FFFFFFFFF777CC66477777
            77707788778877777777FFCFC6E4FF4FFFFFFF8F8778FF8FFFFFFFFFFCEE447F
            FFFFFFFFF877887FFFFFFFFFFFFEEEFFFFFFFFFFFFF777FFFFFF}
          NumGlyphs = 2
        end
        object BitBtn2: TBitBtn
          Left = 806
          Top = 3
          Width = 70
          Height = 25
          Caption = 'Excel'
          TabOrder = 5
          OnClick = BitBtn2Click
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
      object Panel4: TPanel
        Left = 0
        Top = 233
        Width = 897
        Height = 31
        Align = alBottom
        TabOrder = 3
        object Panel8: TPanel
          Left = 1
          Top = 1
          Width = 380
          Height = 29
          TabOrder = 0
          object Label28: TLabel
            Left = 199
            Top = 7
            Width = 19
            Height = 13
            Caption = 'Sob'
          end
          object SumSob: TLabel
            Left = 222
            Top = 7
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
          object Label29: TLabel
            Left = 265
            Top = 7
            Width = 25
            Height = 13
            Caption = 'Oseb'
          end
          object SumOseb: TLabel
            Left = 293
            Top = 7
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
          object Label30: TLabel
            Left = 119
            Top = 7
            Width = 32
            Height = 13
            Caption = 'Dolo'#269'il'
          end
          object SumDol: TLabel
            Left = 155
            Top = 7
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
          object Label15: TLabel
            Left = 20
            Top = 7
            Width = 50
            Height = 13
            Caption = 'Rezervacij'
          end
          object SumRez: TLabel
            Left = 75
            Top = 7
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
        end
      end
      object DBGrid2: TDBGrid
        Left = 0
        Top = 60
        Width = 897
        Height = 173
        Align = alClient
        BorderStyle = bsNone
        DataSource = dmGlaveRezervacij.dsGlaveRezervacijSQL
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
        TabOrder = 0
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clBlack
        TitleFont.Height = -11
        TitleFont.Name = 'MS Sans Serif'
        TitleFont.Style = []
        OnDblClick = DBGrid2DblClick
        OnEnter = DBGrid2Enter
        OnKeyDown = DBGrid2KeyDown
        OnKeyPress = DBGrid2KeyPress
        Columns = <
          item
            Alignment = taLeftJustify
            Expanded = False
            FieldName = 'REZERVACIJA_ID'
            Title.Caption = 'Rez'
            Width = 40
            Visible = True
          end
          item
            Alignment = taLeftJustify
            Expanded = False
            FieldName = 'DOLOCILO_ID'
            Title.Caption = 'Dol'
            Width = 22
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'TUJA_SIFRA'
            Title.Caption = 'Referenca'
            Width = 70
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Stat_Rez'
            Title.Caption = 'Status'
            Width = 40
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'STATUS'
            Title.Caption = 'S'
            Width = 12
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'NAZIV_OSEBA'
            Width = 180
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Placnik'
            Title.Caption = 'Pla'#269'nik'
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Obrat'
            Width = 64
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'NAZIVTIPA'
            Title.Caption = 'Tip prostora'
            Width = 111
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'KOLIKO_SOB'
            Title.Caption = #352't. sob'
            Width = 45
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'SteviloOseb'
            Title.Caption = #352't. oseb'
            Width = 55
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'FizicnaSoba'
            Title.Caption = 'Soba'
            Width = 45
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'DATUM_ZAC'
            Width = 59
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'DATUM_KON'
            Width = 59
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'TIP_OBROK_P'
            Title.Caption = 'Obrok p.'
            Width = 64
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'TIP_OBROK_O'
            Title.Caption = 'Obrok o.'
            Width = 64
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Postrezba'
            Title.Caption = 'Postre'#382'ba'
            Width = 52
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'DAT_OPCIJA'
            Title.Caption = 'Datum opcije'
            Width = 64
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'DAT_REZERVACIJA'
            Title.Caption = 'Datum rezerv.'
            Width = 64
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'POGODBA_ID'
            Width = 50
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'OpisPogodbe'
            Width = 64
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'NAZIV'
            Title.Caption = 'Partner'
            Width = 167
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'KORISTI_OSEB'
            Title.Caption = 'Kori'#353#269'eno'
            Width = 50
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'NAZIV_TG'
            Width = 64
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Zadnja sprememba'
            Width = 130
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'DATUM_UPDATE'
            Title.Caption = 'Datum'
            Width = 90
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'PrviVpis'
            Title.Caption = 'Prvi vpis'
            Width = 130
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'NosilecPogodbe'
            Title.Caption = 'Nosilec'
            Width = 130
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'OPOMBA'
            Width = 250
            Visible = True
          end>
      end
      object Panel14: TPanel
        Left = 0
        Top = 0
        Width = 897
        Height = 29
        Align = alTop
        TabOrder = 1
        object Label21: TLabel
          Left = 124
          Top = 6
          Width = 52
          Height = 13
          Caption = 'Od datuma'
        end
        object Label22: TLabel
          Left = 275
          Top = 6
          Width = 52
          Height = 13
          Caption = 'Do datuma'
        end
        object cbVsi: TCheckBox
          Left = 11
          Top = 4
          Width = 94
          Height = 17
          TabStop = False
          Alignment = taLeftJustify
          Caption = 'Vse rezervacije'
          TabOrder = 0
          OnClick = cbVsiClick
        end
        object cbStorno: TCheckBox
          Left = 461
          Top = 4
          Width = 102
          Height = 17
          TabStop = False
          Alignment = taLeftJustify
          Caption = 'Prika'#382'i stornirane'
          TabOrder = 3
          OnClick = cbStornoClick
        end
        object edDatumOd: TMaskEdit
          Left = 184
          Top = 4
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
          TabOrder = 1
          Text = '  .  .    '
          OnExit = edDatumOdExit
        end
        object edDatumDo: TMaskEdit
          Left = 335
          Top = 4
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
          OnExit = edDatumDoExit
        end
      end
    end
  end
  object Panel6: TPanel
    Left = 0
    Top = 227
    Width = 905
    Height = 116
    Align = alTop
    TabOrder = 2
    object Label8: TLabel
      Left = 466
      Top = 11
      Width = 82
      Height = 13
      Alignment = taRightJustify
      Caption = 'Obra'#269'un provizije'
    end
    object Label9: TLabel
      Left = 681
      Top = 11
      Width = 39
      Height = 13
      Alignment = taRightJustify
      Caption = 'Provizija'
    end
    object Label12: TLabel
      Left = 466
      Top = 36
      Width = 88
      Height = 13
      Alignment = taRightJustify
      Caption = 'Obra'#269'un tur. takse'
    end
    object Label13: TLabel
      Left = 788
      Top = 9
      Width = 12
      Height = 16
      Caption = '%'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label14: TLabel
      Left = 466
      Top = 60
      Width = 53
      Height = 13
      Alignment = taRightJustify
      Caption = 'Rok pla'#269'ila'
    end
    object pnlPopProv: TPanel
      Left = 8
      Top = -3
      Width = 451
      Height = 118
      Caption = 'pnlPopProv'
      TabOrder = 0
      OnEnter = pnlPopProvEnter
      object Panel5: TPanel
        Left = 1
        Top = 1
        Width = 449
        Height = 28
        Align = alTop
        TabOrder = 0
        object btnDodajanjePopust: TSpeedButton
          Left = 164
          Top = 3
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
          Left = 240
          Top = 3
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
          Left = 316
          Top = 3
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
        object Label25: TLabel
          Left = 16
          Top = 8
          Width = 123
          Height = 13
          Caption = 'POPUST, PROVIZIJA'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
      end
      object grdPopust: TDBGrid
        Left = 1
        Top = 29
        Width = 449
        Height = 88
        Align = alClient
        BorderStyle = bsNone
        DataSource = frmPogPopust.dsPopust
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
        TabOrder = 1
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clBlack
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
            Width = 64
            Visible = True
          end>
      end
    end
    object edProvizija: TDBEdit
      Left = 732
      Top = 5
      Width = 50
      Height = 24
      DataField = 'ZNE_PROVIZIJA1'
      DataSource = dmPogodbe.dsPogodbe
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 2
    end
    object cbObracTT: TComboBox
      Left = 563
      Top = 30
      Width = 110
      Height = 24
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ItemHeight = 16
      ParentFont = False
      TabOrder = 3
      Text = 'cbObracTT'
      OnChange = cbObracTTChange
      Items.Strings = (
        'Hotelski ra'#269'un'
        'Prosti ra'#269'un')
    end
    object cbProvBN: TComboBox
      Left = 563
      Top = 5
      Width = 110
      Height = 24
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ItemHeight = 16
      ParentFont = False
      TabOrder = 1
      Text = 'cbProvBN'
      OnChange = cbProvBNChange
      Items.Strings = (
        'Bruto'
        'Neto')
    end
    object DBEdit3: TDBEdit
      Left = 563
      Top = 55
      Width = 50
      Height = 24
      DataField = 'ROK_PLACILA'
      DataSource = dmPogodbe.dsPogodbe
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 6
    end
    object Panel9: TPanel
      Left = 460
      Top = 83
      Width = 350
      Height = 32
      TabOrder = 7
      object Label16: TLabel
        Left = 8
        Top = 9
        Width = 59
        Height = 13
        Caption = 'Vrsta cenika'
      end
      object cbVrstaC: TwwDBLookupCombo
        Left = 102
        Top = 3
        Width = 150
        Height = 24
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        DropDownAlignment = taLeftJustify
        Selected.Strings = (
          'NAZIV'#9'20'#9'NAZIV'#9'F')
        LookupTable = sqlCeniki
        LookupField = 'NAZIV'
        Style = csDropDownList
        ParentFont = False
        TabOrder = 0
        AutoDropDown = True
        ShowButton = True
        SeqSearchOptions = [ssoEnabled, ssoCaseSensitive]
        PreciseEditRegion = False
        AllowClearKey = False
        OnChange = cbVrstaCChange
      end
      object cbWEB: TDBCheckBox
        Left = 264
        Top = 6
        Width = 54
        Height = 17
        Caption = 'Splet'
        DataField = 'WEB'
        DataSource = dmPogodbe.dsPogodbe
        TabOrder = 1
        ValueChecked = '1'
        ValueUnchecked = '0'
      end
    end
    object cbPrijavnina: TComboBox
      Left = 749
      Top = 30
      Width = 53
      Height = 24
      DropDownCount = 2
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ItemHeight = 16
      ParentFont = False
      TabOrder = 5
      OnChange = cbPrijavninaChange
      Items.Strings = (
        ''
        'NE'
        'DA')
    end
    object cbcPrijavnina: TCheckBox
      Left = 679
      Top = 34
      Width = 65
      Height = 17
      Alignment = taLeftJustify
      Caption = 'Prijavnina'
      TabOrder = 4
      OnClick = cbcPrijavninaClick
    end
  end
  object Panel7: TPanel
    Left = 0
    Top = 0
    Width = 905
    Height = 151
    Align = alTop
    TabOrder = 0
    object Label1: TLabel
      Left = 8
      Top = 7
      Width = 43
      Height = 13
      Caption = 'Pogodba'
      FocusControl = edPogodba
    end
    object Label2: TLabel
      Left = 8
      Top = 31
      Width = 34
      Height = 13
      Caption = 'Partner'
      FocusControl = edPartner
    end
    object btnPartner: TSpeedButton
      Left = 374
      Top = 27
      Width = 21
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
    object Label3: TLabel
      Left = 8
      Top = 55
      Width = 35
      Height = 13
      Caption = 'Pla'#269'nik'
      FocusControl = edNarocnik
    end
    object btnNarocnik: TSpeedButton
      Left = 374
      Top = 51
      Width = 21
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
      OnClick = btnNarocnikClick
    end
    object Label4: TLabel
      Left = 8
      Top = 79
      Width = 31
      Height = 13
      Caption = 'Datum'
      FocusControl = edDatum
    end
    object Label5: TLabel
      Left = 156
      Top = 79
      Width = 38
      Height = 13
      Caption = 'Velja od'
    end
    object Label6: TLabel
      Left = 280
      Top = 79
      Width = 12
      Height = 13
      Caption = 'do'
    end
    object Label10: TLabel
      Left = 391
      Top = 7
      Width = 66
      Height = 13
      Caption = 'Opis pogodbe'
      FocusControl = edKontOseba
    end
    object Label7: TLabel
      Left = 417
      Top = 31
      Width = 40
      Height = 13
      Caption = 'Opomba'
    end
    object Label11: TLabel
      Left = 8
      Top = 129
      Width = 44
      Height = 13
      Caption = 'Prodajnik'
      FocusControl = edProdajnik
    end
    object btnProdajnik: TSpeedButton
      Left = 374
      Top = 125
      Width = 21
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
      OnClick = btnProdajnikClick
    end
    object Label32: TLabel
      Left = 78
      Top = 103
      Width = 197
      Height = 13
      Caption = 'Vpis nove rezervacije omejeno do datuma'
      FocusControl = edDatum
    end
    object edPogodba: TDBEdit
      Left = 78
      Top = 1
      Width = 72
      Height = 24
      DataField = 'POGODBA_ID'
      DataSource = dmPogodbe.dsPogodbe
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      OnExit = edPogodbaExit
    end
    object edPartner: TDBEdit
      Left = 78
      Top = 25
      Width = 72
      Height = 24
      DataField = 'POG_PARTNER_ID'
      DataSource = dmPogodbe.dsPogodbe
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      OnEnter = edPartnerEnter
      OnExit = edPartnerExit
      OnKeyDown = edPartnerKeyDown
    end
    object edNazivPartnerja: TEdit
      Left = 154
      Top = 25
      Width = 215
      Height = 24
      TabStop = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      ReadOnly = True
      TabOrder = 2
      Text = 'edNazivPartnerja'
    end
    object edNarocnik: TDBEdit
      Left = 78
      Top = 49
      Width = 72
      Height = 24
      DataField = 'NAR_PARTNER_ID'
      DataSource = dmPogodbe.dsPogodbe
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 3
      OnExit = edNarocnikExit
      OnKeyDown = edNarocnikKeyDown
    end
    object edNazivNarocnika: TEdit
      Left = 154
      Top = 49
      Width = 215
      Height = 24
      TabStop = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      ReadOnly = True
      TabOrder = 4
      Text = 'edNazivNarocnika'
    end
    object edDatum: TDBEdit
      Left = 78
      Top = 73
      Width = 72
      Height = 24
      DataField = 'DAT_POGODBA'
      DataSource = dmPogodbe.dsPogodbe
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 5
    end
    object DBEdit1: TDBEdit
      Left = 198
      Top = 73
      Width = 72
      Height = 24
      DataField = 'DAT_VELJ_OD'
      DataSource = dmPogodbe.dsPogodbe
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 6
    end
    object DBEdit2: TDBEdit
      Left = 297
      Top = 73
      Width = 72
      Height = 24
      DataField = 'DAT_VELJ_DO'
      DataSource = dmPogodbe.dsPogodbe
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 7
    end
    object edKontOseba: TDBEdit
      Left = 460
      Top = 1
      Width = 350
      Height = 24
      DataField = 'KON_OSEBA'
      DataSource = dmPogodbe.dsPogodbe
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 12
    end
    object edProdajnik: TDBEdit
      Left = 78
      Top = 123
      Width = 72
      Height = 24
      DataField = 'OSEBA_ID'
      DataSource = dmPogodbe.dsPogodbe
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 10
      OnExit = edProdajnikExit
      OnKeyDown = edProdajnikKeyDown
    end
    object edNazivProdajnik: TEdit
      Left = 154
      Top = 123
      Width = 215
      Height = 24
      TabStop = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      ReadOnly = True
      TabOrder = 11
      Text = 'edNazivProdajnik'
    end
    object Memo1: TMemo
      Left = 460
      Top = 28
      Width = 350
      Height = 94
      Lines.Strings = (
        'Memo1')
      MaxLength = 1255
      ScrollBars = ssVertical
      TabOrder = 13
      OnChange = Memo1Change
    end
    object cbDestinacije: TwwDBLookupCombo
      Left = 154
      Top = 1
      Width = 215
      Height = 24
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      DropDownAlignment = taLeftJustify
      Selected.Strings = (
        'NAZIV'#9'20'#9'NAZIV'#9'F')
      LookupTable = sqlDestinacije
      LookupField = 'NAZIV'
      Style = csDropDownList
      ParentFont = False
      TabOrder = 14
      AutoDropDown = True
      ShowButton = True
      SeqSearchOptions = [ssoEnabled, ssoCaseSensitive]
      PreciseEditRegion = False
      AllowClearKey = False
      OnChange = cbDestinacijeChange
    end
    object DBEdit5: TDBEdit
      Left = 297
      Top = 97
      Width = 72
      Height = 24
      DataField = 'DAT_MAX_VPIS'
      DataSource = dmPogodbe.dsPogodbe
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 9
    end
    object cbMaxDat: TCheckBox
      Left = 280
      Top = 101
      Width = 13
      Height = 17
      Alignment = taLeftJustify
      TabOrder = 8
      OnClick = cbMaxDatClick
    end
  end
  object Panel10: TPanel
    Left = 0
    Top = 343
    Width = 905
    Height = 118
    Align = alTop
    TabOrder = 3
    object Panel11: TPanel
      Left = 458
      Top = 1
      Width = 446
      Height = 116
      Align = alClient
      BevelInner = bvRaised
      BevelOuter = bvLowered
      TabOrder = 0
      object Label17: TLabel
        Left = 8
        Top = 7
        Width = 44
        Height = 13
        Caption = 'Tip gosta'
        FocusControl = edTG
      end
      object btnTG: TSpeedButton
        Left = 374
        Top = 3
        Width = 21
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
        OnClick = btnTGClick
      end
      object Label18: TLabel
        Left = 8
        Top = 31
        Width = 62
        Height = 13
        Caption = 'Tip programa'
        FocusControl = edTP
      end
      object btnTP: TSpeedButton
        Left = 374
        Top = 27
        Width = 21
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
        OnClick = btnTPClick
      end
      object Label19: TLabel
        Left = 8
        Top = 55
        Width = 67
        Height = 13
        Caption = 'Prodajni kanal'
        FocusControl = edPK
      end
      object btnPK: TSpeedButton
        Left = 374
        Top = 51
        Width = 21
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
        OnClick = btnPKClick
      end
      object Label33: TLabel
        Left = 8
        Top = 77
        Width = 65
        Height = 13
        Caption = 'Delovni nalog'
        FocusControl = edDN
      end
      object btnDN: TSpeedButton
        Left = 374
        Top = 75
        Width = 21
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
        OnClick = btnDNClick
      end
      object edTG: TDBEdit
        Left = 78
        Top = 1
        Width = 72
        Height = 24
        DataField = 'TIP_GOST_ID'
        DataSource = dmPogodbe.dsPogodbe
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        OnExit = edTGExit
        OnKeyDown = edTGKeyDown
      end
      object edNazivTG: TEdit
        Left = 154
        Top = 1
        Width = 215
        Height = 24
        TabStop = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        ReadOnly = True
        TabOrder = 1
        Text = 'edNazivTG'
      end
      object edTP: TDBEdit
        Left = 78
        Top = 25
        Width = 72
        Height = 24
        DataField = 'TIP_PROGRAM_ID'
        DataSource = dmPogodbe.dsPogodbe
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        TabOrder = 2
        OnExit = edTPExit
        OnKeyDown = edTPKeyDown
      end
      object edNazivTP: TEdit
        Left = 154
        Top = 25
        Width = 215
        Height = 24
        TabStop = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        ReadOnly = True
        TabOrder = 3
        Text = 'edNazivTP'
      end
      object edPK: TDBEdit
        Left = 78
        Top = 49
        Width = 72
        Height = 24
        DataField = 'TIP_PK_ID'
        DataSource = dmPogodbe.dsPogodbe
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        TabOrder = 4
        OnExit = edPKExit
        OnKeyDown = edPKKeyDown
      end
      object edNazivPK: TEdit
        Left = 154
        Top = 49
        Width = 215
        Height = 24
        TabStop = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        ReadOnly = True
        TabOrder = 5
        Text = 'edNazivPK'
      end
      object edDN: TDBEdit
        Left = 78
        Top = 73
        Width = 72
        Height = 24
        DataField = 'DN_AI'
        DataSource = dmPogodbe.dsPogodbe
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        TabOrder = 6
        OnExit = edDNExit
        OnKeyDown = edDNKeyDown
      end
      object edNazivDN: TEdit
        Left = 154
        Top = 73
        Width = 215
        Height = 24
        TabStop = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        ReadOnly = True
        TabOrder = 7
        Text = 'edNazivDN'
      end
    end
    object Panel12: TPanel
      Left = 1
      Top = 1
      Width = 457
      Height = 116
      Align = alLeft
      BevelOuter = bvNone
      TabOrder = 1
      object pnlPlacila: TPanel
        Left = 8
        Top = -3
        Width = 451
        Height = 119
        Caption = 'pnlPlacila'
        TabOrder = 0
        object Panel13: TPanel
          Left = 1
          Top = 1
          Width = 449
          Height = 31
          Align = alTop
          TabOrder = 0
          object btnDodajanjePlacila: TSpeedButton
            Left = 164
            Top = 3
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
            OnClick = btnDodajanjePlacilaClick
          end
          object btnSpreminjanjePlacila: TSpeedButton
            Left = 240
            Top = 3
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
            OnClick = btnSpreminjanjePlacilaClick
          end
          object btnBrisanjePlacila: TSpeedButton
            Left = 316
            Top = 3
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
            OnClick = btnBrisanjePlacilaClick
          end
          object Label20: TLabel
            Left = 16
            Top = 9
            Width = 75
            Height = 13
            Caption = 'P L A '#268' I L A'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
          end
        end
        object grdPlacila: TDBGrid
          Left = 1
          Top = 32
          Width = 449
          Height = 86
          Align = alClient
          BorderStyle = bsNone
          DataSource = dmPlacilaRez.dsPlacila
          Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
          TabOrder = 1
          TitleFont.Charset = DEFAULT_CHARSET
          TitleFont.Color = clBlack
          TitleFont.Height = -11
          TitleFont.Name = 'MS Sans Serif'
          TitleFont.Style = []
          OnDblClick = grdPlacilaDblClick
          OnKeyDown = grdPlacilaKeyDown
          Columns = <
            item
              Expanded = False
              FieldName = 'Naziv_placila'
              Title.Caption = 'Vrsta pla'#269'ila'
              Width = 93
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'Partner'
              Width = 188
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'DEVIZNI_ZNESEK'
              Title.Caption = 'Znesek'
              Width = 72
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
              FieldName = 'DEVIZNI_NETO_ZNESEK'
              Title.Caption = 'Neto znesek'
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'DATUM_UPDATE'
              Title.Caption = 'Datum vpisa'
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'RACUN_ID'
              Title.Caption = 'Ra'#269'un'
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'DATUM_PLAC'
              Title.Caption = 'Datum ra'#269'una'
              Width = 64
              Visible = True
            end>
        end
      end
    end
  end
  object pnlPavsal: TPanel
    Left = 0
    Top = 151
    Width = 905
    Height = 76
    Align = alTop
    TabOrder = 1
    object Label23: TLabel
      Left = 8
      Top = 7
      Width = 76
      Height = 13
      Caption = 'Znesek pav'#353'ala'
      FocusControl = edPogodba
    end
    object Label24: TLabel
      Left = 8
      Top = 55
      Width = 83
      Height = 13
      Caption = 'Interval obra'#269'una'
      FocusControl = edPartner
    end
    object Label26: TLabel
      Left = 8
      Top = 31
      Width = 76
      Height = 13
      Caption = 'Na'#269'in obra'#269'una'
      FocusControl = edNarocnik
    end
    object Label27: TLabel
      Left = 294
      Top = 7
      Width = 110
      Height = 13
      Caption = 'Maksimalno '#353'tevilo kart'
      FocusControl = edNarocnik
    end
    object Label31: TLabel
      Left = 154
      Top = 4
      Width = 29
      Height = 16
      Caption = 'EUR'
      FocusControl = edPogodba
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object cbNacObr: TComboBox
      Left = 95
      Top = 25
      Width = 108
      Height = 24
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ItemHeight = 16
      ParentFont = False
      TabOrder = 1
      Text = 'cbNacObr'
      OnChange = cbNacObrChange
      Items.Strings = (
        'Faktura'
        'Na recepciji')
    end
    object cbInretval: TComboBox
      Left = 95
      Top = 49
      Width = 108
      Height = 24
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ItemHeight = 16
      ParentFont = False
      TabOrder = 2
      Text = 'cbInretval'
      OnChange = cbInretvalChange
      Items.Strings = (
        'Mese'#269'no'
        #268'etrtletno'
        'Letno'
        'Polletno')
    end
    object DBEdit4: TDBEdit
      Left = 95
      Top = 1
      Width = 56
      Height = 24
      DataField = 'ZNESEK'
      DataSource = dmPogodbe.dsPogodbe
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
    end
  end
  object popWord: TPopupMenu
    Left = 418
    Top = 48
    object miObvestilo: TMenuItem
      Caption = 'Obvestilo'
      Hint = 'Izpis obvestila o rezervaciji'
      OnClick = miObvestiloClick
    end
    object Obvestilorezervacija1: TMenuItem
      Caption = 'Obvestilo - rezervacija'
      OnClick = Obvestilorezervacija1Click
    end
    object Obvestilodoloilo1: TMenuItem
      Caption = 'Obvestilo - dolo'#269'ilo'
      OnClick = Obvestilodoloilo1Click
    end
    object Obvestilovsadoloila1: TMenuItem
      Caption = 'Obvestilo - vsa dolo'#269'ila'
      OnClick = Obvestilovsadoloila1Click
    end
    object Ponudba1: TMenuItem
      Caption = 'Ponudba'
      OnClick = Ponudba1Click
    end
    object miOpozorilo: TMenuItem
      Caption = 'Opozorilo'
      Hint = 'Izpis opozorila o nepla'#269'anju'
      OnClick = miOpozoriloClick
    end
    object Potrdilo1: TMenuItem
      Caption = 'Potrdilo'
      Hint = 'Izpis potrdila - blagajni'#353'ki prejemek'
      OnClick = Potrdilo1Click
    end
    object N1: TMenuItem
      Caption = '-'
    end
    object Polonica1: TMenuItem
      Caption = 'Polo'#382'nica'
      OnClick = Polonica1Click
    end
  end
  object sqlCeniki: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select NAZIV,CENIK_ID '
      'from VRSTA_CENIKA'
      'where VRSTA=0'
      'order by CENIK_ID DESC')
    ValidateWithMask = True
    Left = 568
    Top = 43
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
  object sqlDestinacije: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select DESTINACIJA_ID, NAZIV from DESTINACIJE'
      'union'
      'select 0,'#39'Vse destinacije'#39' from dual'
      'order by DESTINACIJA_ID')
    ValidateWithMask = True
    Left = 658
    Top = 41
    object sqlDestinacijeDESTINACIJA_ID: TFloatField
      FieldName = 'DESTINACIJA_ID'
    end
    object sqlDestinacijeNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 50
    end
  end
end
