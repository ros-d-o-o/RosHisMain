object dlgRezervacijeNovo: TdlgRezervacijeNovo
  Left = 206
  Top = 0
  Caption = 'Rezervacije'
  ClientHeight = 861
  ClientWidth = 1584
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesigned
  OnActivate = FormActivate
  OnClose = FormClose
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  OnKeyDown = FormKeyDown
  OnMouseWheel = FormMouseWheel
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object pnlBottom: TPanel
    Left = 0
    Top = 820
    Width = 1584
    Height = 41
    Align = alBottom
    TabOrder = 0
    object btnPotrdi: TcxButton
      Left = 1036
      Top = 1
      Width = 75
      Height = 39
      Caption = 'Potrdi'
      ModalResult = 1
      OptionsImage.Glyph.Data = {
        BE060000424DBE06000000000000360400002800000024000000120000000100
        0800000000008802000000000000000000000001000000000000000000000000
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
      OptionsImage.NumGlyphs = 2
      TabOrder = 0
    end
    object btnCancel: TcxButton
      Left = 1110
      Top = 1
      Width = 75
      Height = 39
      Cancel = True
      Caption = 'Preklic'
      ModalResult = 2
      OptionsImage.Glyph.Data = {
        DE010000424DDE01000000000000760000002800000024000000120000000100
        0400000000006801000000000000000000001000000000000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        333333333333333333333333000033338833333333333333333F333333333333
        0000333911833333983333333388F333333F3333000033391118333911833333
        38F38F333F88F33300003339111183911118333338F338F3F8338F3300003333
        911118111118333338F3338F833338F3000033333911111111833333338F3338
        3333F8330000333333911111183333333338F333333F83330000333333311111
        8333333333338F3333383333000033333339111183333333333338F333833333
        00003333339111118333333333333833338F3333000033333911181118333333
        33338333338F333300003333911183911183333333383338F338F33300003333
        9118333911183333338F33838F338F33000033333913333391113333338FF833
        38F338F300003333333333333919333333388333338FFF830000333333333333
        3333333333333333333888330000333333333333333333333333333333333333
        0000}
      OptionsImage.NumGlyphs = 2
      TabOrder = 1
    end
    object btnOpomba: TcxButton
      Left = 1488
      Top = 1
      Width = 95
      Height = 39
      Align = alRight
      Caption = 'Opomba'
      OptionsImage.Glyph.Data = {
        36050000424D3605000000000000360400002800000010000000100000000100
        08000000000000010000C40E0000C40E0000000100000000000000000000FFFF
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
      TabOrder = 2
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      OnClick = btnOpombaClick
    end
    object Label30: TcxLabel
      Left = 12
      Top = 7
      Caption = 'Dolo'#269'il'
      ParentFont = False
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = [fsBold]
      Style.IsFontAssigned = True
      Transparent = True
    end
    object SumDol: TcxLabel
      Left = 52
      Top = 6
      AutoSize = False
      Caption = '0'
      ParentColor = False
      ParentFont = False
      Style.Color = clLime
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = [fsBold]
      Style.IsFontAssigned = True
      Properties.Alignment.Horz = taCenter
      Height = 17
      Width = 40
      AnchorX = 72
    end
    object Label28: TcxLabel
      Left = 92
      Top = 7
      Caption = 'Sob'
      ParentFont = False
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = [fsBold]
      Style.IsFontAssigned = True
      Transparent = True
    end
    object SumSob: TcxLabel
      Left = 119
      Top = 6
      AutoSize = False
      Caption = '0'
      ParentColor = False
      ParentFont = False
      Style.Color = clLime
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = [fsBold]
      Style.IsFontAssigned = True
      Properties.Alignment.Horz = taCenter
      Height = 17
      Width = 40
      AnchorX = 139
    end
    object Label29: TcxLabel
      Left = 158
      Top = 7
      Caption = 'Oseb'
      ParentFont = False
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = [fsBold]
      Style.IsFontAssigned = True
      Transparent = True
    end
    object SumOseb: TcxLabel
      Left = 190
      Top = 6
      AutoSize = False
      Caption = '0'
      ParentColor = False
      ParentFont = False
      Style.Color = clLime
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = [fsBold]
      Style.IsFontAssigned = True
      Properties.Alignment.Horz = taCenter
      Height = 17
      Width = 40
      AnchorX = 210
    end
    object Label31: TcxLabel
      Left = 230
      Top = 7
      Caption = 'Vrednost'
      ParentFont = False
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = [fsBold]
      Style.IsFontAssigned = True
      Transparent = True
    end
    object VredRez: TcxLabel
      Left = 285
      Top = 6
      AutoSize = False
      Caption = '0'
      ParentColor = False
      ParentFont = False
      Style.Color = clLime
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = [fsBold]
      Style.IsFontAssigned = True
      Properties.Alignment.Horz = taCenter
      Height = 17
      Width = 100
      AnchorX = 335
    end
    object btnSplitter_Levo: TcxButton
      Left = 419
      Top = 5
      Width = 100
      Height = 25
      Caption = 'Dodatni Podatki'
      TabOrder = 11
    end
    object btnSplitter_Spodaj: TcxButton
      Left = 518
      Top = 5
      Width = 100
      Height = 25
      Caption = 'Dokumenti'
      TabOrder = 12
    end
    object btnSplitter_Desno: TcxButton
      Left = 614
      Top = 5
      Width = 100
      Height = 25
      Caption = 'Pla'#269'ila in Popusti'
      TabOrder = 13
    end
  end
  object pnlContent: TPanel
    Left = 0
    Top = 0
    Width = 1584
    Height = 820
    Align = alClient
    TabOrder = 1
    object rezervacijaPageControl: TcxPageControl
      Left = 1
      Top = 1
      Width = 1582
      Height = 818
      Align = alClient
      TabOrder = 0
      Properties.ActivePage = sheetOsnova
      Properties.CustomButtons.Buttons = <>
      Properties.Options = [pcoAlwaysShowGoDialogButton, pcoGradient, pcoGradientClientArea, pcoRedrawOnResize, pcoUsePageColorForTab]
      Properties.Style = 6
      LookAndFeel.NativeStyle = True
      OnPageChanging = rezervacijaPageControlPageChanging
      ClientRectBottom = 818
      ClientRectRight = 1582
      ClientRectTop = 24
      object sheetOsnova: TcxTabSheet
        Caption = 'Rezervacija'
        ImageIndex = 0
        ExplicitTop = 0
        ExplicitWidth = 0
        ExplicitHeight = 0
        object flowpnl_Content: TFlowPanel
          Left = 0
          Top = 0
          Width = 1582
          Height = 794
          Align = alClient
          TabOrder = 0
          object rezervPaneli: TCategoryPanelGroup
            Left = 1
            Top = 1
            Width = 800
            Height = 788
            Cursor = crHandPoint
            VertScrollBar.Increment = 30
            VertScrollBar.Tracking = True
            Align = alNone
            Ctl3D = True
            HeaderFont.Charset = DEFAULT_CHARSET
            HeaderFont.Color = clWindowText
            HeaderFont.Height = -11
            HeaderFont.Name = 'Tahoma'
            HeaderFont.Style = []
            ParentCtl3D = False
            TabOrder = 0
            object catPnl_Napotnice: TCategoryPanel
              Top = 2140
              Height = 175
              Caption = 'Napotnica'
              TabOrder = 0
              ExplicitWidth = 798
              object cbParticipac: TcxDBComboBox
                Left = 104
                Top = 78
                DataBinding.DataField = 'PARTICIPAC'
                DataBinding.DataSource = dmGlaveRezervacij.dsGlaveRezervacij
                TabOrder = 0
                Width = 150
              end
              object cbStatusZdrav: TcxDBComboBox
                Left = 104
                Top = 54
                DataBinding.DataField = 'STAT_ZDRAV'
                DataBinding.DataSource = dmGlaveRezervacij.dsGlaveRezervacij
                TabOrder = 1
                OnExit = cbStatusZdravExit
                Width = 101
              end
              object cbZZZS_zdrav: TcxDBComboBox
                Left = 104
                Top = 30
                DataBinding.DataField = 'ZZZS_ZDRAV'
                DataBinding.DataSource = dmGlaveRezervacij.dsGlaveRezervacij
                TabOrder = 2
                Width = 150
              end
              object DatZdravnik: TcxDBDateEdit
                Left = 104
                Top = 102
                DataBinding.DataField = 'DAT_ZDRAVNIK'
                DataBinding.DataSource = dmGlaveRezervacij.dsGlaveRezervacij
                Properties.MaxDate = 109210.000000000000000000
                Properties.MinDate = 2.000000000000000000
                Properties.PostPopupValueOnTab = True
                TabOrder = 3
                OnKeyDown = DatZdravnikKeyDown
                Width = 97
              end
              object DBEdit5: TcxDBTextEdit
                Left = 104
                Top = 6
                TabStop = False
                DataBinding.DataField = 'NAS_ZNAK'
                DataBinding.DataSource = dmGlaveRezervacij.dsGlaveRezervacij
                TabOrder = 4
                Width = 150
              end
              object DBEdit6: TcxDBTextEdit
                Left = 104
                Top = 126
                DataBinding.DataField = 'AMBULANTA'
                DataBinding.DataSource = dmGlaveRezervacij.dsGlaveRezervacij
                TabOrder = 5
                Width = 150
              end
              object edOpisZdrav: TcxDBTextEdit
                Left = 204
                Top = 54
                DataBinding.DataField = 'OPIS_ZDRAV'
                DataBinding.DataSource = dmGlaveRezervacij.dsGlaveRezervacij
                TabOrder = 6
                Width = 121
              end
              object Label17: TcxLabel
                Left = 6
                Top = 34
                Caption = 'ZZZS zdravljenje:'
                Transparent = True
              end
              object Label19: TcxLabel
                Left = 6
                Top = 58
                Caption = 'Na'#269'in zdravljenja:'
                Transparent = True
              end
              object Label20: TcxLabel
                Left = 6
                Top = 82
                Caption = 'Participacija:'
                Transparent = True
              end
              object Label27: TcxLabel
                Left = 6
                Top = 10
                Caption = 'Na'#353' znak:'
                Transparent = True
              end
              object Label33: TcxLabel
                Left = 6
                Top = 106
                Caption = 'Obisk pri zdravniku:'
                Transparent = True
              end
              object Label4: TcxLabel
                Left = 6
                Top = 130
                Caption = 'Ambulanta:'
                Transparent = True
              end
              object SpeedButton3: TcxButton
                Left = 260
                Top = 6
                Width = 70
                Height = 21
                Cursor = crHandPoint
                Caption = 'Vsebina'
                OptionsImage.Glyph.Data = {
                  76010000424D7601000000000000760000002800000020000000100000000100
                  0400000000000001000000000000000000001000000000000000000000000000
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
                OptionsImage.NumGlyphs = 2
                TabOrder = 13
                OnClick = SpeedButton3Click
              end
              object uraZdravnik: TcxDBTimeEdit
                Left = 205
                Top = 102
                DataBinding.DataField = 'DAT_ZDRAVNIK'
                DataBinding.DataSource = dmGlaveRezervacij.dsGlaveRezervacij
                Properties.Circular = True
                Properties.SpinButtons.Position = sbpHorzLeftRight
                Properties.SpinButtons.ShowFastButtons = True
                TabOrder = 14
                Width = 96
              end
            end
            object catPnl_Provizije: TCategoryPanel
              Top = 2005
              Height = 135
              Caption = 'Provizije'
              TabOrder = 1
              ExplicitWidth = 798
              object DBEdit2: TcxDBCurrencyEdit
                Left = 79
                Top = 55
                DataBinding.DataField = 'ZNE_PROVIZIJA1'
                DataBinding.DataSource = dmGlaveRezervacij.dsGlaveRezervacij
                Properties.DisplayFormat = '.0,00;-.0,00'
                Properties.MaxLength = 3
                Properties.MaxValue = 100.000000000000000000
                Properties.Nullstring = '0'
                TabOrder = 0
                Width = 130
              end
              object DBRadioGroup1: TcxDBRadioGroup
                Left = 5
                Top = 22
                Alignment = alCenterCenter
                DataBinding.DataField = 'NAC_OBRAC_PRO'
                DataBinding.DataSource = dmGlaveRezervacij.dsGlaveRezervacij
                ParentBackground = False
                Properties.Columns = 2
                Properties.Items = <
                  item
                    Caption = 'Bruto'
                    Value = 0
                  end
                  item
                    Caption = 'Neto'
                    Value = 1
                  end>
                Style.Edges = []
                Style.TransparentBorder = True
                TabOrder = 1
                Height = 27
                Width = 225
              end
              object fldDrugaProvizija: TcxDBCurrencyEdit
                Left = 79
                Top = 77
                DataBinding.DataField = 'ZNE_PROVIZIJA2'
                DataBinding.DataSource = dmGlaveRezervacij.dsGlaveRezervacij
                Properties.DisplayFormat = '.0,00;-.0,00'
                Properties.MaxLength = 3
                Properties.MaxValue = 100.000000000000000000
                Properties.Nullstring = '0'
                TabOrder = 2
                Width = 130
              end
              object Label12: TcxLabel
                Left = 215
                Top = 55
                Caption = '%'
              end
              object Label5: TcxLabel
                Left = 5
                Top = 6
                Caption = 'Na'#269'in Obra'#269'una Provizije:'
              end
              object Label6: TcxLabel
                Left = 8
                Top = 55
                Caption = 'Provizija:'
              end
              object lblDrugaProvizija: TcxLabel
                Left = 8
                Top = 78
                Caption = 'Provizija #2:'
              end
              object lblProcent: TcxLabel
                Left = 215
                Top = 78
                Caption = '%'
              end
            end
            object catPnl_Fakture: TCategoryPanel
              Top = 1930
              Height = 75
              Caption = 'Fakture'
              TabOrder = 2
              ExplicitWidth = 798
              object lbl_DelnaFaktura: TLabel
                Left = 5
                Top = 5
                Width = 65
                Height = 13
                Caption = 'Delna faktura'
              end
              object lbl_KoncnaFaktura: TLabel
                Left = 5
                Top = 28
                Width = 73
                Height = 13
                Caption = 'Kon'#269'na faktura'
              end
              object cbDF1: TcxDBComboBox
                Left = 90
                Top = 1
                DataBinding.DataField = 'DEL_FAKT_1'
                DataBinding.DataSource = dmGlaveRezervacij.dsGlaveRezervacij
                TabOrder = 0
                Width = 49
              end
              object cbDF2: TcxDBComboBox
                Left = 145
                Top = 1
                DataBinding.DataField = 'DEL_FAKT_2'
                DataBinding.DataSource = dmGlaveRezervacij.dsGlaveRezervacij
                TabOrder = 1
                Width = 49
              end
              object cbDF3: TcxDBComboBox
                Left = 200
                Top = 1
                DataBinding.DataField = 'DEL_FAKT_3'
                DataBinding.DataSource = dmGlaveRezervacij.dsGlaveRezervacij
                TabOrder = 2
                Width = 49
              end
              object cbKF: TcxDBComboBox
                Left = 90
                Top = 25
                DataBinding.DataField = 'KONC_FAKT'
                DataBinding.DataSource = dmGlaveRezervacij.dsGlaveRezervacij
                TabOrder = 3
                Width = 49
              end
            end
            object catPnl_Dragon: TCategoryPanel
              Top = 1730
              Caption = 'Dragon'
              TabOrder = 3
              ExplicitWidth = 798
              object pnlDragon: TPanel
                Left = 0
                Top = 0
                Width = 779
                Height = 174
                Align = alClient
                BevelOuter = bvNone
                TabOrder = 0
                object Panel10: TPanel
                  Left = 0
                  Top = 0
                  Width = 779
                  Height = 31
                  Align = alTop
                  TabOrder = 0
                  object SpeedButton6: TSpeedButton
                    Left = 261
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
                    OnClick = SpeedButton6Click
                  end
                  object SpeedButton7: TSpeedButton
                    Left = 336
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
                    OnClick = SpeedButton7Click
                  end
                  object Label49: TLabel
                    Left = 90
                    Top = 7
                    Width = 86
                    Height = 16
                    Caption = 'D R A G O N'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clBlack
                    Font.Height = -13
                    Font.Name = 'MS Sans Serif'
                    Font.Style = [fsBold]
                    ParentFont = False
                  end
                  object SpeedButton8: TSpeedButton
                    Left = 411
                    Top = 3
                    Width = 75
                    Height = 25
                    Caption = 'Storno'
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
                  object OpisDaragon: TLabel
                    Left = 507
                    Top = 9
                    Width = 13
                    Height = 13
                    Caption = '...'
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
                object DBGrid1: TDBGrid
                  Left = 0
                  Top = 31
                  Width = 779
                  Height = 143
                  Align = alClient
                  BorderStyle = bsNone
                  DataSource = frmTerminiDragon.dsRezerv_tran
                  Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
                  TabOrder = 1
                  TitleFont.Charset = DEFAULT_CHARSET
                  TitleFont.Color = clWindowText
                  TitleFont.Height = -11
                  TitleFont.Name = 'Tahoma'
                  TitleFont.Style = []
                  OnKeyDown = DBGrid1KeyDown
                  Columns = <
                    item
                      Expanded = False
                      FieldName = 'ID_TRAN'
                      Width = 81
                      Visible = True
                    end
                    item
                      Expanded = False
                      FieldName = 'DATUM_VPISA'
                      Width = 125
                      Visible = True
                    end
                    item
                      Expanded = False
                      FieldName = 'NAZIV'
                      Width = 215
                      Visible = True
                    end
                    item
                      Expanded = False
                      FieldName = 'DATUM_ZAC'
                      Width = 130
                      Visible = True
                    end
                    item
                      Expanded = False
                      FieldName = 'KOLICINA'
                      Visible = True
                    end>
                end
              end
            end
            object catPnl_Dokumenti: TCategoryPanel
              Top = 1565
              Height = 165
              Caption = 'Dokumenti'
              TabOrder = 4
              ExplicitWidth = 798
              object pnlDokum: TPanel
                Left = 0
                Top = 0
                Width = 779
                Height = 135
                Align = alTop
                AutoSize = True
                BevelOuter = bvNone
                DoubleBuffered = True
                ParentDoubleBuffered = False
                TabOrder = 0
                object edDok_1: TcxDBTextEdit
                  AlignWithMargins = True
                  Left = 8
                  Top = 3
                  DataBinding.DataField = 'POT_DOKUMENT_1'
                  DataBinding.DataSource = dmGlaveRezervacij.dsGlaveRezervacij
                  TabOrder = 0
                  Width = 440
                end
                object edDok_2: TcxDBTextEdit
                  Left = 8
                  Top = 25
                  DataBinding.DataField = 'POT_DOKUMENT_2'
                  DataBinding.DataSource = dmGlaveRezervacij.dsGlaveRezervacij
                  TabOrder = 1
                  Width = 440
                end
                object edDok_3: TcxDBTextEdit
                  Left = 8
                  Top = 47
                  DataBinding.DataField = 'POT_DOKUMENT_3'
                  DataBinding.DataSource = dmGlaveRezervacij.dsGlaveRezervacij
                  TabOrder = 2
                  Width = 440
                end
                object btn_W1: TcxButton
                  Left = 511
                  Top = 3
                  Width = 60
                  Height = 22
                  Hint = 'Vsebina dokumenta'
                  Caption = 'Odpri'
                  OptionsImage.Glyph.Data = {
                    76010000424D7601000000000000760000002800000020000000100000000100
                    0400000000000001000000000000000000001000000000000000000000000000
                    800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
                    FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF0033333333B333
                    333B33FF33337F3333F73BB3777BB7777BB3377FFFF77FFFF77333B000000000
                    0B3333777777777777333330FFFFFFFF07333337F33333337F333330FFFFFFFF
                    07333337F3FF3FFF7F333330F00F000F07333337F77377737F333330FFFFFFFF
                    07333FF7F3FFFF3F7FFFBBB0F0000F0F0BB37777F7777373777F3BB0FFFFFFFF
                    0BBB3777F3FF3FFF77773330F00F000003333337F773777773333330FFFF0FF0
                    33333337F3FF7F37F3333330F08F0F0B33333337F7737F77FF333330FFFF003B
                    B3333337FFFF77377FF333B000000333BB33337777777F3377FF3BB3333BB333
                    3BB33773333773333773B333333B3333333B7333333733333337}
                  OptionsImage.NumGlyphs = 2
                  ParentShowHint = False
                  ShowHint = True
                  TabOrder = 6
                  OnClick = btn_W1Click
                end
                object btnBrowse1: TcxButton
                  Left = 452
                  Top = 3
                  Width = 60
                  Height = 22
                  Hint = 'Poi'#353#269'i dokument in pripni'
                  Caption = 'Pripni'
                  OptionsImage.Glyph.Data = {
                    76010000424D7601000000000000760000002800000020000000100000000100
                    0400000000000001000000000000000000001000000000000000000000000000
                    800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
                    FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00555555555555
                    55555555FFFFFFFFFF55555000000000055555577777777775F55500B8B8B8B8
                    B05555775F555555575F550F0B8B8B8B8B05557F75F555555575550BF0B8B8B8
                    B8B0557F575FFFFFFFF7550FBF0000000000557F557777777777500BFBFBFBFB
                    0555577F555555557F550B0FBFBFBFBF05557F7F555555FF75550F0BFBFBF000
                    55557F75F555577755550BF0BFBF0B0555557F575FFF757F55550FB700007F05
                    55557F557777557F55550BFBFBFBFB0555557F555555557F55550FBFBFBFBF05
                    55557FFFFFFFFF7555550000000000555555777777777755555550FBFB055555
                    5555575FFF755555555557000075555555555577775555555555}
                  OptionsImage.NumGlyphs = 2
                  ParentShowHint = False
                  ShowHint = True
                  TabOrder = 7
                  OnClick = btnBrowse1Click
                end
                object btnBrowse2: TcxButton
                  Left = 452
                  Top = 25
                  Width = 60
                  Height = 22
                  Hint = 'Poi'#353#269'i dokument in pripni'
                  Caption = 'Pripni'
                  OptionsImage.Glyph.Data = {
                    76010000424D7601000000000000760000002800000020000000100000000100
                    0400000000000001000000000000000000001000000000000000000000000000
                    800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
                    FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00555555555555
                    55555555FFFFFFFFFF55555000000000055555577777777775F55500B8B8B8B8
                    B05555775F555555575F550F0B8B8B8B8B05557F75F555555575550BF0B8B8B8
                    B8B0557F575FFFFFFFF7550FBF0000000000557F557777777777500BFBFBFBFB
                    0555577F555555557F550B0FBFBFBFBF05557F7F555555FF75550F0BFBFBF000
                    55557F75F555577755550BF0BFBF0B0555557F575FFF757F55550FB700007F05
                    55557F557777557F55550BFBFBFBFB0555557F555555557F55550FBFBFBFBF05
                    55557FFFFFFFFF7555550000000000555555777777777755555550FBFB055555
                    5555575FFF755555555557000075555555555577775555555555}
                  OptionsImage.NumGlyphs = 2
                  ParentShowHint = False
                  ShowHint = True
                  TabOrder = 8
                  OnClick = btnBrowse2Click
                end
                object btnBrowse3: TcxButton
                  Left = 452
                  Top = 47
                  Width = 60
                  Height = 22
                  Hint = 'Poi'#353#269'i dokument in pripni'
                  Caption = 'Pripni'
                  OptionsImage.Glyph.Data = {
                    76010000424D7601000000000000760000002800000020000000100000000100
                    0400000000000001000000000000000000001000000000000000000000000000
                    800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
                    FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00555555555555
                    55555555FFFFFFFFFF55555000000000055555577777777775F55500B8B8B8B8
                    B05555775F555555575F550F0B8B8B8B8B05557F75F555555575550BF0B8B8B8
                    B8B0557F575FFFFFFFF7550FBF0000000000557F557777777777500BFBFBFBFB
                    0555577F555555557F550B0FBFBFBFBF05557F7F555555FF75550F0BFBFBF000
                    55557F75F555577755550BF0BFBF0B0555557F575FFF757F55550FB700007F05
                    55557F557777557F55550BFBFBFBFB0555557F555555557F55550FBFBFBFBF05
                    55557FFFFFFFFF7555550000000000555555777777777755555550FBFB055555
                    5555575FFF755555555557000075555555555577775555555555}
                  OptionsImage.NumGlyphs = 2
                  ParentShowHint = False
                  ShowHint = True
                  TabOrder = 9
                  OnClick = btnBrowse3Click
                end
                object btn_W2: TcxButton
                  Left = 511
                  Top = 25
                  Width = 60
                  Height = 22
                  Hint = 'Vsebina dokumenta'
                  Caption = 'Odpri'
                  OptionsImage.Glyph.Data = {
                    76010000424D7601000000000000760000002800000020000000100000000100
                    0400000000000001000000000000000000001000000000000000000000000000
                    800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
                    FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF0033333333B333
                    333B33FF33337F3333F73BB3777BB7777BB3377FFFF77FFFF77333B000000000
                    0B3333777777777777333330FFFFFFFF07333337F33333337F333330FFFFFFFF
                    07333337F3FF3FFF7F333330F00F000F07333337F77377737F333330FFFFFFFF
                    07333FF7F3FFFF3F7FFFBBB0F0000F0F0BB37777F7777373777F3BB0FFFFFFFF
                    0BBB3777F3FF3FFF77773330F00F000003333337F773777773333330FFFF0FF0
                    33333337F3FF7F37F3333330F08F0F0B33333337F7737F77FF333330FFFF003B
                    B3333337FFFF77377FF333B000000333BB33337777777F3377FF3BB3333BB333
                    3BB33773333773333773B333333B3333333B7333333733333337}
                  OptionsImage.NumGlyphs = 2
                  ParentShowHint = False
                  ShowHint = True
                  TabOrder = 10
                  OnClick = btn_W2Click
                end
                object btn_W3: TcxButton
                  Left = 511
                  Top = 47
                  Width = 60
                  Height = 22
                  Hint = 'Vsebina dokumenta'
                  Caption = 'Odpri'
                  OptionsImage.Glyph.Data = {
                    76010000424D7601000000000000760000002800000020000000100000000100
                    0400000000000001000000000000000000001000000000000000000000000000
                    800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
                    FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF0033333333B333
                    333B33FF33337F3333F73BB3777BB7777BB3377FFFF77FFFF77333B000000000
                    0B3333777777777777333330FFFFFFFF07333337F33333337F333330FFFFFFFF
                    07333337F3FF3FFF7F333330F00F000F07333337F77377737F333330FFFFFFFF
                    07333FF7F3FFFF3F7FFFBBB0F0000F0F0BB37777F7777373777F3BB0FFFFFFFF
                    0BBB3777F3FF3FFF77773330F00F000003333337F773777773333330FFFF0FF0
                    33333337F3FF7F37F3333330F08F0F0B33333337F7737F77FF333330FFFF003B
                    B3333337FFFF77377FF333B000000333BB33337777777F3377FF3BB3333BB333
                    3BB33773333773333773B333333B3333333B7333333733333337}
                  OptionsImage.NumGlyphs = 2
                  ParentShowHint = False
                  ShowHint = True
                  TabOrder = 11
                  OnClick = btn_W3Click
                end
                object btnMail1: TcxButton
                  Left = 570
                  Top = 3
                  Width = 60
                  Height = 22
                  Hint = 'Po'#353'lji dokument'
                  Caption = 'Po'#353'lji'
                  OptionsImage.Glyph.Data = {
                    76010000424D7601000000000000760000002800000020000000100000000100
                    0400000000000001000000000000000000001000000000000000000000000000
                    800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
                    FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
                    3333333333333333333333333333333333333FFFFFFFFFFFFFFF000000000000
                    000077777777777777770FFFFFFFFFFFFFF07F3333FFF33333370FFFF777FFFF
                    FFF07F333777333333370FFFFFFFFFFFFFF07F3333FFFFFF33370FFFF777777F
                    FFF07F33377777733FF70FFFFFFFFFFF99907F3FFF33333377770F777FFFFFFF
                    9CA07F77733333337F370FFFFFFFFFFF9A907FFFFFFFFFFF7FF7000000000000
                    0000777777777777777733333333333333333333333333333333333333333333
                    3333333333333333333333333333333333333333333333333333333333333333
                    3333333333333333333333333333333333333333333333333333}
                  OptionsImage.NumGlyphs = 2
                  ParentShowHint = False
                  ShowHint = True
                  TabOrder = 12
                  OnClick = btnMail1Click
                end
                object btnMail2: TcxButton
                  Left = 570
                  Top = 25
                  Width = 60
                  Height = 22
                  Hint = 'Po'#353'lji dokument'
                  Caption = 'Po'#353'lji'
                  OptionsImage.Glyph.Data = {
                    76010000424D7601000000000000760000002800000020000000100000000100
                    0400000000000001000000000000000000001000000000000000000000000000
                    800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
                    FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
                    3333333333333333333333333333333333333FFFFFFFFFFFFFFF000000000000
                    000077777777777777770FFFFFFFFFFFFFF07F3333FFF33333370FFFF777FFFF
                    FFF07F333777333333370FFFFFFFFFFFFFF07F3333FFFFFF33370FFFF777777F
                    FFF07F33377777733FF70FFFFFFFFFFF99907F3FFF33333377770F777FFFFFFF
                    9CA07F77733333337F370FFFFFFFFFFF9A907FFFFFFFFFFF7FF7000000000000
                    0000777777777777777733333333333333333333333333333333333333333333
                    3333333333333333333333333333333333333333333333333333333333333333
                    3333333333333333333333333333333333333333333333333333}
                  OptionsImage.NumGlyphs = 2
                  ParentShowHint = False
                  ShowHint = True
                  TabOrder = 13
                  OnClick = btnMail2Click
                end
                object btnMail3: TcxButton
                  Left = 570
                  Top = 47
                  Width = 60
                  Height = 22
                  Hint = 'Po'#353'lji dokument'
                  Caption = 'Po'#353'lji'
                  OptionsImage.Glyph.Data = {
                    76010000424D7601000000000000760000002800000020000000100000000100
                    0400000000000001000000000000000000001000000000000000000000000000
                    800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
                    FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
                    3333333333333333333333333333333333333FFFFFFFFFFFFFFF000000000000
                    000077777777777777770FFFFFFFFFFFFFF07F3333FFF33333370FFFF777FFFF
                    FFF07F333777333333370FFFFFFFFFFFFFF07F3333FFFFFF33370FFFF777777F
                    FFF07F33377777733FF70FFFFFFFFFFF99907F3FFF33333377770F777FFFFFFF
                    9CA07F77733333337F370FFFFFFFFFFF9A907FFFFFFFFFFF7FF7000000000000
                    0000777777777777777733333333333333333333333333333333333333333333
                    3333333333333333333333333333333333333333333333333333333333333333
                    3333333333333333333333333333333333333333333333333333}
                  OptionsImage.NumGlyphs = 2
                  ParentShowHint = False
                  ShowHint = True
                  TabOrder = 14
                  OnClick = btnMail3Click
                end
                object btnMail4: TcxButton
                  Left = 570
                  Top = 69
                  Width = 60
                  Height = 22
                  Hint = 'Po'#353'lji dokument'
                  Caption = 'Po'#353'lji'
                  OptionsImage.Glyph.Data = {
                    76010000424D7601000000000000760000002800000020000000100000000100
                    0400000000000001000000000000000000001000000000000000000000000000
                    800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
                    FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
                    3333333333333333333333333333333333333FFFFFFFFFFFFFFF000000000000
                    000077777777777777770FFFFFFFFFFFFFF07F3333FFF33333370FFFF777FFFF
                    FFF07F333777333333370FFFFFFFFFFFFFF07F3333FFFFFF33370FFFF777777F
                    FFF07F33377777733FF70FFFFFFFFFFF99907F3FFF33333377770F777FFFFFFF
                    9CA07F77733333337F370FFFFFFFFFFF9A907FFFFFFFFFFF7FF7000000000000
                    0000777777777777777733333333333333333333333333333333333333333333
                    3333333333333333333333333333333333333333333333333333333333333333
                    3333333333333333333333333333333333333333333333333333}
                  OptionsImage.NumGlyphs = 2
                  ParentShowHint = False
                  ShowHint = True
                  TabOrder = 17
                  OnClick = btnMail4Click
                end
                object btnMail5: TcxButton
                  Left = 570
                  Top = 91
                  Width = 60
                  Height = 22
                  Hint = 'Po'#353'lji dokument'
                  Caption = 'Po'#353'lji'
                  OptionsImage.Glyph.Data = {
                    76010000424D7601000000000000760000002800000020000000100000000100
                    0400000000000001000000000000000000001000000000000000000000000000
                    800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
                    FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
                    3333333333333333333333333333333333333FFFFFFFFFFFFFFF000000000000
                    000077777777777777770FFFFFFFFFFFFFF07F3333FFF33333370FFFF777FFFF
                    FFF07F333777333333370FFFFFFFFFFFFFF07F3333FFFFFF33370FFFF777777F
                    FFF07F33377777733FF70FFFFFFFFFFF99907F3FFF33333377770F777FFFFFFF
                    9CA07F77733333337F370FFFFFFFFFFF9A907FFFFFFFFFFF7FF7000000000000
                    0000777777777777777733333333333333333333333333333333333333333333
                    3333333333333333333333333333333333333333333333333333333333333333
                    3333333333333333333333333333333333333333333333333333}
                  OptionsImage.NumGlyphs = 2
                  ParentShowHint = False
                  ShowHint = True
                  TabOrder = 20
                  OnClick = btnMail5Click
                end
                object btnMail6: TcxButton
                  Left = 570
                  Top = 113
                  Width = 60
                  Height = 22
                  Hint = 'Po'#353'lji dokument'
                  Caption = 'Po'#353'lji'
                  OptionsImage.Glyph.Data = {
                    76010000424D7601000000000000760000002800000020000000100000000100
                    0400000000000001000000000000000000001000000000000000000000000000
                    800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
                    FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
                    3333333333333333333333333333333333333FFFFFFFFFFFFFFF000000000000
                    000077777777777777770FFFFFFFFFFFFFF07F3333FFF33333370FFFF777FFFF
                    FFF07F333777333333370FFFFFFFFFFFFFF07F3333FFFFFF33370FFFF777777F
                    FFF07F33377777733FF70FFFFFFFFFFF99907F3FFF33333377770F777FFFFFFF
                    9CA07F77733333337F370FFFFFFFFFFF9A907FFFFFFFFFFF7FF7000000000000
                    0000777777777777777733333333333333333333333333333333333333333333
                    3333333333333333333333333333333333333333333333333333333333333333
                    3333333333333333333333333333333333333333333333333333}
                  OptionsImage.NumGlyphs = 2
                  ParentShowHint = False
                  ShowHint = True
                  TabOrder = 23
                  OnClick = btnMail6Click
                end
                object btn_W6: TcxButton
                  Left = 511
                  Top = 113
                  Width = 60
                  Height = 22
                  Hint = 'Vsebina dokumenta'
                  Caption = 'Odpri'
                  OptionsImage.Glyph.Data = {
                    76010000424D7601000000000000760000002800000020000000100000000100
                    0400000000000001000000000000000000001000000000000000000000000000
                    800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
                    FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF0033333333B333
                    333B33FF33337F3333F73BB3777BB7777BB3377FFFF77FFFF77333B000000000
                    0B3333777777777777333330FFFFFFFF07333337F33333337F333330FFFFFFFF
                    07333337F3FF3FFF7F333330F00F000F07333337F77377737F333330FFFFFFFF
                    07333FF7F3FFFF3F7FFFBBB0F0000F0F0BB37777F7777373777F3BB0FFFFFFFF
                    0BBB3777F3FF3FFF77773330F00F000003333337F773777773333330FFFF0FF0
                    33333337F3FF7F37F3333330F08F0F0B33333337F7737F77FF333330FFFF003B
                    B3333337FFFF77377FF333B000000333BB33337777777F3377FF3BB3333BB333
                    3BB33773333773333773B333333B3333333B7333333733333337}
                  OptionsImage.NumGlyphs = 2
                  ParentShowHint = False
                  ShowHint = True
                  TabOrder = 22
                  OnClick = btn_W6Click
                end
                object btn_W5: TcxButton
                  Left = 511
                  Top = 91
                  Width = 60
                  Height = 22
                  Hint = 'Vsebina dokumenta'
                  Caption = 'Odpri'
                  OptionsImage.Glyph.Data = {
                    76010000424D7601000000000000760000002800000020000000100000000100
                    0400000000000001000000000000000000001000000000000000000000000000
                    800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
                    FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF0033333333B333
                    333B33FF33337F3333F73BB3777BB7777BB3377FFFF77FFFF77333B000000000
                    0B3333777777777777333330FFFFFFFF07333337F33333337F333330FFFFFFFF
                    07333337F3FF3FFF7F333330F00F000F07333337F77377737F333330FFFFFFFF
                    07333FF7F3FFFF3F7FFFBBB0F0000F0F0BB37777F7777373777F3BB0FFFFFFFF
                    0BBB3777F3FF3FFF77773330F00F000003333337F773777773333330FFFF0FF0
                    33333337F3FF7F37F3333330F08F0F0B33333337F7737F77FF333330FFFF003B
                    B3333337FFFF77377FF333B000000333BB33337777777F3377FF3BB3333BB333
                    3BB33773333773333773B333333B3333333B7333333733333337}
                  OptionsImage.NumGlyphs = 2
                  ParentShowHint = False
                  ShowHint = True
                  TabOrder = 19
                  OnClick = btn_W5Click
                end
                object btn_W4: TcxButton
                  Left = 511
                  Top = 69
                  Width = 60
                  Height = 22
                  Hint = 'Vsebina dokumenta'
                  Caption = 'Odpri'
                  OptionsImage.Glyph.Data = {
                    76010000424D7601000000000000760000002800000020000000100000000100
                    0400000000000001000000000000000000001000000000000000000000000000
                    800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
                    FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF0033333333B333
                    333B33FF33337F3333F73BB3777BB7777BB3377FFFF77FFFF77333B000000000
                    0B3333777777777777333330FFFFFFFF07333337F33333337F333330FFFFFFFF
                    07333337F3FF3FFF7F333330F00F000F07333337F77377737F333330FFFFFFFF
                    07333FF7F3FFFF3F7FFFBBB0F0000F0F0BB37777F7777373777F3BB0FFFFFFFF
                    0BBB3777F3FF3FFF77773330F00F000003333337F773777773333330FFFF0FF0
                    33333337F3FF7F37F3333330F08F0F0B33333337F7737F77FF333330FFFF003B
                    B3333337FFFF77377FF333B000000333BB33337777777F3377FF3BB3333BB333
                    3BB33773333773333773B333333B3333333B7333333733333337}
                  OptionsImage.NumGlyphs = 2
                  ParentShowHint = False
                  ShowHint = True
                  TabOrder = 16
                  OnClick = btn_W4Click
                end
                object btnBrowse4: TcxButton
                  Left = 452
                  Top = 69
                  Width = 60
                  Height = 22
                  Hint = 'Poi'#353#269'i dokument in pripni'
                  Caption = 'Pripni'
                  OptionsImage.Glyph.Data = {
                    76010000424D7601000000000000760000002800000020000000100000000100
                    0400000000000001000000000000000000001000000000000000000000000000
                    800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
                    FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00555555555555
                    55555555FFFFFFFFFF55555000000000055555577777777775F55500B8B8B8B8
                    B05555775F555555575F550F0B8B8B8B8B05557F75F555555575550BF0B8B8B8
                    B8B0557F575FFFFFFFF7550FBF0000000000557F557777777777500BFBFBFBFB
                    0555577F555555557F550B0FBFBFBFBF05557F7F555555FF75550F0BFBFBF000
                    55557F75F555577755550BF0BFBF0B0555557F575FFF757F55550FB700007F05
                    55557F557777557F55550BFBFBFBFB0555557F555555557F55550FBFBFBFBF05
                    55557FFFFFFFFF7555550000000000555555777777777755555550FBFB055555
                    5555575FFF755555555557000075555555555577775555555555}
                  OptionsImage.NumGlyphs = 2
                  ParentShowHint = False
                  ShowHint = True
                  TabOrder = 15
                  OnClick = btnBrowse4Click
                end
                object btnBrowse5: TcxButton
                  Left = 452
                  Top = 91
                  Width = 60
                  Height = 22
                  Hint = 'Poi'#353#269'i dokument in pripni'
                  Caption = 'Pripni'
                  OptionsImage.Glyph.Data = {
                    76010000424D7601000000000000760000002800000020000000100000000100
                    0400000000000001000000000000000000001000000000000000000000000000
                    800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
                    FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00555555555555
                    55555555FFFFFFFFFF55555000000000055555577777777775F55500B8B8B8B8
                    B05555775F555555575F550F0B8B8B8B8B05557F75F555555575550BF0B8B8B8
                    B8B0557F575FFFFFFFF7550FBF0000000000557F557777777777500BFBFBFBFB
                    0555577F555555557F550B0FBFBFBFBF05557F7F555555FF75550F0BFBFBF000
                    55557F75F555577755550BF0BFBF0B0555557F575FFF757F55550FB700007F05
                    55557F557777557F55550BFBFBFBFB0555557F555555557F55550FBFBFBFBF05
                    55557FFFFFFFFF7555550000000000555555777777777755555550FBFB055555
                    5555575FFF755555555557000075555555555577775555555555}
                  OptionsImage.NumGlyphs = 2
                  ParentShowHint = False
                  ShowHint = True
                  TabOrder = 18
                  OnClick = btnBrowse5Click
                end
                object btnBrowse6: TcxButton
                  Left = 452
                  Top = 113
                  Width = 60
                  Height = 22
                  Hint = 'Poi'#353#269'i dokument in pripni'
                  Caption = 'Pripni'
                  OptionsImage.Glyph.Data = {
                    76010000424D7601000000000000760000002800000020000000100000000100
                    0400000000000001000000000000000000001000000000000000000000000000
                    800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
                    FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00555555555555
                    55555555FFFFFFFFFF55555000000000055555577777777775F55500B8B8B8B8
                    B05555775F555555575F550F0B8B8B8B8B05557F75F555555575550BF0B8B8B8
                    B8B0557F575FFFFFFFF7550FBF0000000000557F557777777777500BFBFBFBFB
                    0555577F555555557F550B0FBFBFBFBF05557F7F555555FF75550F0BFBFBF000
                    55557F75F555577755550BF0BFBF0B0555557F575FFF757F55550FB700007F05
                    55557F557777557F55550BFBFBFBFB0555557F555555557F55550FBFBFBFBF05
                    55557FFFFFFFFF7555550000000000555555777777777755555550FBFB055555
                    5555575FFF755555555557000075555555555577775555555555}
                  OptionsImage.NumGlyphs = 2
                  ParentShowHint = False
                  ShowHint = True
                  TabOrder = 21
                  OnClick = btnBrowse6Click
                end
                object edDok_6: TcxDBTextEdit
                  Left = 8
                  Top = 113
                  DataBinding.DataField = 'POT_DOKUMENT_6'
                  DataBinding.DataSource = dmGlaveRezervacij.dsGlaveRezervacij
                  TabOrder = 5
                  Width = 440
                end
                object edDok_5: TcxDBTextEdit
                  Left = 8
                  Top = 91
                  DataBinding.DataField = 'POT_DOKUMENT_5'
                  DataBinding.DataSource = dmGlaveRezervacij.dsGlaveRezervacij
                  TabOrder = 4
                  Width = 440
                end
                object edDok_4: TcxDBTextEdit
                  Left = 8
                  Top = 69
                  DataBinding.DataField = 'POT_DOKUMENT_4'
                  DataBinding.DataSource = dmGlaveRezervacij.dsGlaveRezervacij
                  TabOrder = 3
                  Width = 440
                end
              end
            end
            object catPnl_Dolocila: TCategoryPanel
              Top = 1272
              Height = 293
              Caption = 'Dolo'#269'ila'
              TabOrder = 5
              ExplicitWidth = 798
              object pnlDolocila: TPanel
                Left = 0
                Top = 0
                Width = 779
                Height = 267
                Align = alClient
                BevelEdges = []
                BevelOuter = bvNone
                FullRepaint = False
                TabOrder = 0
                OnEnter = pnlDolocilaEnter
                object Panel2: TPanel
                  Left = 0
                  Top = 0
                  Width = 779
                  Height = 31
                  Align = alTop
                  BevelEdges = [beBottom]
                  TabOrder = 0
                  object btnNovi: TcxButton
                    Left = 306
                    Top = 1
                    Width = 75
                    Height = 29
                    Align = alLeft
                    Caption = 'Novo'
                    OptionsImage.Glyph.Data = {
                      76010000424D7601000000000000760000002800000020000000100000000100
                      0400000000000001000000000000000000001000000000000000000000000000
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
                    OptionsImage.NumGlyphs = 2
                    TabOrder = 2
                    OnClick = btnNoviClick
                  end
                  object btnSpreminjanje: TcxButton
                    Left = 381
                    Top = 1
                    Width = 75
                    Height = 29
                    Align = alLeft
                    Caption = 'Vsebina'
                    OptionsImage.Glyph.Data = {
                      76010000424D7601000000000000760000002800000020000000100000000100
                      0400000000000001000000000000000000001000000000000000000000000000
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
                    OptionsImage.NumGlyphs = 2
                    TabOrder = 3
                    OnClick = btnSpreminjanjeClick
                  end
                  object btnKopiranje: TcxButton
                    Left = 531
                    Top = 1
                    Width = 75
                    Height = 29
                    Align = alLeft
                    Caption = 'Kopiraj'
                    OptionsImage.Glyph.Data = {
                      76010000424D7601000000000000760000002800000020000000100000000100
                      0400000000000001000000000000000000001000000000000000000000000000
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
                    OptionsImage.NumGlyphs = 2
                    ParentShowHint = False
                    ShowHint = False
                    TabOrder = 5
                    OnClick = btnKopiranjeClick
                  end
                  object btnRazbij: TcxButton
                    Left = 606
                    Top = 1
                    Width = 75
                    Height = 29
                    Align = alLeft
                    Caption = 'Razbij'
                    OptionsImage.Glyph.Data = {
                      76010000424D7601000000000000760000002800000020000000100000000100
                      0400000000000001000000000000000000001000000000000000000000000000
                      800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
                      FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF003FF0000000F0
                      000033F77777773777773FFF0CCC0FF09990333F73F37337F33733FFF0C0FFF0
                      99903333F7373337F337333FFF0FFFF0999033333F73FFF7FFF73333FFF000F0
                      0000333333F77737777733333F07B70FFFFF3333337F337F33333333330BBB0F
                      FFFF3333337F337F333333333307B70FFFFF33333373FF733F333333333000FF
                      0FFF3333333777337FF3333333333FF000FF33FFFFF3333777FF300000333300
                      000F377777F33377777F30EEE0333000000037F337F33777777730EEE0333330
                      00FF37F337F3333777F330EEE033333000FF37FFF7F3333777F3300000333330
                      00FF3777773333F77733333333333000033F3333333337777333}
                    OptionsImage.NumGlyphs = 2
                    ParentShowHint = False
                    ShowHint = False
                    TabOrder = 6
                    OnClick = btnRazbijClick
                  end
                  object btnStorno: TcxButton
                    Left = 456
                    Top = 1
                    Width = 75
                    Height = 29
                    Align = alLeft
                    Caption = 'Storno'
                    OptionsImage.Glyph.Data = {
                      76010000424D7601000000000000760000002800000020000000100000000100
                      0400000000000001000000000000000000001000000000000000000000000000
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
                    OptionsImage.NumGlyphs = 2
                    TabOrder = 4
                    TabStop = False
                    OnClick = btnStornoClick
                  end
                  object btnWord: TcxButton
                    Left = 156
                    Top = 1
                    Width = 75
                    Height = 29
                    Align = alLeft
                    Caption = 'Word'
                    OptionsImage.Glyph.Data = {
                      F6000000424DF600000000000000760000002800000010000000100000000100
                      0400000000008000000000000000000000001000000000000000000000000000
                      80000080000000808000800000008000800080800000C0C0C000808080000000
                      FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777777777777
                      77777777777777777777700007000077777770EEE00EEE07777770EEE00EEE07
                      777770EEEE0EEEE0777770EEEE0EEEE0777770EE0EEEE0EE077770EE00EEE00E
                      077770EE00EEE00EE07770EE070EE070E07770EE070EE070EE070EEEE070E00E
                      EEE0000000700070000077777777777777777777777777777777}
                    TabOrder = 0
                    OnClick = btnWordClick
                  end
                  object btnMail: TcxButton
                    Left = 231
                    Top = 1
                    Width = 75
                    Height = 29
                    Align = alLeft
                    Caption = 'E-mail'
                    OptionsImage.Glyph.Data = {
                      B6010000424DB601000000000000760000002800000020000000140000000100
                      0400000000004001000000000000000000001000000000000000000000000000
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
                    OptionsImage.NumGlyphs = 2
                    TabOrder = 1
                    OnClick = btnMailClick
                  end
                  object fldSearch: TcxTextEdit
                    Left = 1
                    Top = 1
                    Align = alLeft
                    Enabled = False
                    TabOrder = 7
                    Text = 'fldSearch'
                    Visible = False
                    Width = 155
                  end
                end
                object grdDolocila: TcxGrid
                  Left = 0
                  Top = 31
                  Width = 779
                  Height = 236
                  Align = alClient
                  TabOrder = 1
                  object grdwDolocila: TcxGridDBTableView
                    OnDblClick = grdDolocilaDblClick
                    OnKeyDown = grdDolocilaKeyDown
                    OnKeyPress = grdDolocilaKeyPress
                    Navigator.Buttons.CustomButtons = <>
                    FilterBox.CustomizeDialog = False
                    DataController.DataSource = dmDolocila.dsDolocila
                    DataController.Summary.DefaultGroupSummaryItems = <>
                    DataController.Summary.FooterSummaryItems = <>
                    DataController.Summary.SummaryGroups = <>
                    FilterRow.InfoText = 'Vpi'#353'ite Filter'
                    FilterRow.ApplyChanges = fracImmediately
                    OptionsData.Deleting = False
                    OptionsData.Editing = False
                    OptionsData.Inserting = False
                    OptionsView.NoDataToDisplayInfoText = '<ni podatkov za prikaz>'
                    OptionsView.GroupByBox = False
                    OptionsView.Indicator = True
                    object grdwDolocilaSTATUS: TcxGridDBColumn
                      Caption = 'Status'
                      DataBinding.FieldName = 'STATUS'
                    end
                    object grdwDolocilaNAZIV_OSEBA: TcxGridDBColumn
                      Caption = 'Gost'
                      DataBinding.FieldName = 'NAZIV_OSEBA'
                    end
                    object grdwDolocilaNazivtipagosta: TcxGridDBColumn
                      Caption = 'Tip Gosta'
                      DataBinding.FieldName = 'Naziv tipa gosta'
                    end
                    object grdwDolocilaObrat: TcxGridDBColumn
                      DataBinding.FieldName = 'Obrat'
                    end
                    object grdwDolocilaNazivtipaprostora: TcxGridDBColumn
                      Caption = 'Tip Prostora'
                      DataBinding.FieldName = 'Naziv tipa prostora'
                    end
                    object grdwDolocilaKOLIKO_SOB: TcxGridDBColumn
                      Caption = #352't. sob'
                      DataBinding.FieldName = 'KOLIKO_SOB'
                    end
                    object grdwDolocilaSteviloOseb: TcxGridDBColumn
                      Caption = #352't. Oseb'
                      DataBinding.FieldName = 'SteviloOseb'
                    end
                    object grdwDolocilaFizicnaSoba: TcxGridDBColumn
                      Caption = 'Soba'
                      DataBinding.FieldName = 'FizicnaSoba'
                    end
                    object grdwDolocilaDATUM_ZAC: TcxGridDBColumn
                      Caption = 'Obdobje Od:'
                      DataBinding.FieldName = 'DATUM_ZAC'
                    end
                    object grdwDolocilaDATUM_KON: TcxGridDBColumn
                      Caption = 'Obdobje Do:'
                      DataBinding.FieldName = 'DATUM_KON'
                    end
                    object grdwDolocilaZadnjasprememba: TcxGridDBColumn
                      DataBinding.FieldName = 'Zadnja sprememba'
                    end
                    object grdwDolocilaDATUM_UPDATE: TcxGridDBColumn
                      Caption = 'Datum'
                      DataBinding.FieldName = 'DATUM_UPDATE'
                    end
                    object grdwDolocilaREZERVACIJA_ID: TcxGridDBColumn
                      DataBinding.FieldName = 'REZERVACIJA_ID'
                      Visible = False
                    end
                    object grdwDolocilaKOLIKO_OSEB: TcxGridDBColumn
                      DataBinding.FieldName = 'KOLIKO_OSEB'
                      Visible = False
                    end
                    object grdwDolocilaDOLOCILO_ID: TcxGridDBColumn
                      DataBinding.FieldName = 'DOLOCILO_ID'
                      Visible = False
                    end
                    object grdwDolocilaOBRAT_ID: TcxGridDBColumn
                      DataBinding.FieldName = 'OBRAT_ID'
                      Visible = False
                    end
                    object grdwDolocilaPARTNER_ID: TcxGridDBColumn
                      DataBinding.FieldName = 'PARTNER_ID'
                      Visible = False
                    end
                    object grdwDolocilaPOGODBA_ID: TcxGridDBColumn
                      DataBinding.FieldName = 'POGODBA_ID'
                      Visible = False
                    end
                    object grdwDolocilaGOST_ID: TcxGridDBColumn
                      DataBinding.FieldName = 'GOST_ID'
                      Visible = False
                    end
                    object grdwDolocilaALI_ZASEDA_LEZ: TcxGridDBColumn
                      DataBinding.FieldName = 'ALI_ZASEDA_LEZ'
                      Visible = False
                    end
                    object grdwDolocilaVRSTA_PROSTORA: TcxGridDBColumn
                      DataBinding.FieldName = 'VRSTA_PROSTORA'
                      Visible = False
                    end
                    object grdwDolocilaTIP_PROSTORA: TcxGridDBColumn
                      DataBinding.FieldName = 'TIP_PROSTORA'
                      Visible = False
                    end
                    object grdwDolocilaTIP_OBROK_P: TcxGridDBColumn
                      DataBinding.FieldName = 'TIP_OBROK_P'
                      Visible = False
                    end
                    object grdwDolocilaTIP_OBROK_O: TcxGridDBColumn
                      DataBinding.FieldName = 'TIP_OBROK_O'
                      Visible = False
                    end
                    object grdwDolocilaTIP_GOST_ID: TcxGridDBColumn
                      DataBinding.FieldName = 'TIP_GOST_ID'
                      Visible = False
                    end
                    object grdwDolocilaPOPUST_ID: TcxGridDBColumn
                      DataBinding.FieldName = 'POPUST_ID'
                      Visible = False
                    end
                    object grdwDolocilaPOPUST_PROC: TcxGridDBColumn
                      DataBinding.FieldName = 'POPUST_PROC'
                      Visible = False
                    end
                    object grdwDolocilaPOPUST_ZNES: TcxGridDBColumn
                      DataBinding.FieldName = 'POPUST_ZNES'
                      Visible = False
                    end
                    object grdwDolocilaPOP_VALUTA_ID: TcxGridDBColumn
                      DataBinding.FieldName = 'POP_VALUTA_ID'
                      Visible = False
                    end
                    object grdwDolocilaAKONTACIJA: TcxGridDBColumn
                      DataBinding.FieldName = 'AKONTACIJA'
                      Visible = False
                    end
                    object grdwDolocilaAKONT_VALUTA_ID: TcxGridDBColumn
                      DataBinding.FieldName = 'AKONT_VALUTA_ID'
                      Visible = False
                    end
                    object grdwDolocilaDATUM_AKONT: TcxGridDBColumn
                      DataBinding.FieldName = 'DATUM_AKONT'
                      Visible = False
                    end
                    object grdwDolocilaTIP_PLACILO_ID: TcxGridDBColumn
                      DataBinding.FieldName = 'TIP_PLACILO_ID'
                      Visible = False
                    end
                    object grdwDolocilaOSEBA_ID: TcxGridDBColumn
                      DataBinding.FieldName = 'OSEBA_ID'
                      Visible = False
                    end
                    object grdwDolocilaOPOMBA: TcxGridDBColumn
                      DataBinding.FieldName = 'OPOMBA'
                      Visible = False
                    end
                    object grdwDolocilaKORISTI_OSEB: TcxGridDBColumn
                      DataBinding.FieldName = 'KORISTI_OSEB'
                      Visible = False
                    end
                    object grdwDolocilaSPOL: TcxGridDBColumn
                      DataBinding.FieldName = 'SPOL'
                      Visible = False
                    end
                    object grdwDolocilaTIP_PROGRAM_ID: TcxGridDBColumn
                      DataBinding.FieldName = 'TIP_PROGRAM_ID'
                      Visible = False
                    end
                    object grdwDolocilaDRZAVA_ID: TcxGridDBColumn
                      DataBinding.FieldName = 'DRZAVA_ID'
                      Visible = False
                    end
                    object grdwDolocilaNazivtipaprograma: TcxGridDBColumn
                      DataBinding.FieldName = 'Naziv tipa programa'
                      Visible = False
                    end
                    object grdwDolocilaOBROKI: TcxGridDBColumn
                      DataBinding.FieldName = 'OBROKI'
                      Visible = False
                    end
                    object grdwDolocilaOPOMBA_Z: TcxGridDBColumn
                      DataBinding.FieldName = 'OPOMBA_Z'
                      Visible = False
                    end
                    object grdwDolocilaURA_PRIHODA: TcxGridDBColumn
                      DataBinding.FieldName = 'URA_PRIHODA'
                      Visible = False
                    end
                    object grdwDolocilaDIETA: TcxGridDBColumn
                      DataBinding.FieldName = 'DIETA'
                      Visible = False
                    end
                    object grdwDolocilaFLAMBE: TcxGridDBColumn
                      DataBinding.FieldName = 'FLAMBE'
                      Visible = False
                    end
                    object grdwDolocilatpN: TcxGridDBColumn
                      DataBinding.FieldName = 'tpN'
                      Visible = False
                    end
                    object grdwDolocilaKOLIKO_OTROK: TcxGridDBColumn
                      DataBinding.FieldName = 'KOLIKO_OTROK'
                      Visible = False
                    end
                    object grdwDolocilaTIP_PK_ID: TcxGridDBColumn
                      DataBinding.FieldName = 'TIP_PK_ID'
                      Visible = False
                    end
                    object grdwDolocilaNAC_OBR_TT: TcxGridDBColumn
                      DataBinding.FieldName = 'NAC_OBR_TT'
                      Visible = False
                    end
                    object grdwDolocilaSTATUS_GOSTA: TcxGridDBColumn
                      DataBinding.FieldName = 'STATUS_GOSTA'
                      Visible = False
                    end
                    object grdwDolocilaOSEBA_ID_STAT: TcxGridDBColumn
                      DataBinding.FieldName = 'OSEBA_ID_STAT'
                      Visible = False
                    end
                    object grdwDolocilaNazivprodajnegakanala: TcxGridDBColumn
                      DataBinding.FieldName = 'Naziv prodajnega kanala'
                      Visible = False
                    end
                    object grdwDolocilaKOLIKO_OTROK_1: TcxGridDBColumn
                      DataBinding.FieldName = 'KOLIKO_OTROK_1'
                      Visible = False
                    end
                    object grdwDolocilaPOPUST_ID_1: TcxGridDBColumn
                      DataBinding.FieldName = 'POPUST_ID_1'
                      Visible = False
                    end
                    object grdwDolocilaPOPUST_PROC_1: TcxGridDBColumn
                      DataBinding.FieldName = 'POPUST_PROC_1'
                      Visible = False
                    end
                    object grdwDolocilaKOLIKO_OTROK_2: TcxGridDBColumn
                      DataBinding.FieldName = 'KOLIKO_OTROK_2'
                      Visible = False
                    end
                    object grdwDolocilaPOPUST_ID_2: TcxGridDBColumn
                      DataBinding.FieldName = 'POPUST_ID_2'
                      Visible = False
                    end
                    object grdwDolocilaPOPUST_PROC_2: TcxGridDBColumn
                      DataBinding.FieldName = 'POPUST_PROC_2'
                      Visible = False
                    end
                    object grdwDolocilaTEL: TcxGridDBColumn
                      DataBinding.FieldName = 'TEL'
                      Visible = False
                    end
                    object grdwDolocilaFAX: TcxGridDBColumn
                      DataBinding.FieldName = 'FAX'
                      Visible = False
                    end
                    object grdwDolocilaEMAIL: TcxGridDBColumn
                      DataBinding.FieldName = 'EMAIL'
                      Visible = False
                    end
                    object grdwDolocilaSTATUS_D: TcxGridDBColumn
                      DataBinding.FieldName = 'STATUS_D'
                      Visible = False
                    end
                    object grdwDolocilaDAT_OPCIJA: TcxGridDBColumn
                      DataBinding.FieldName = 'DAT_OPCIJA'
                      Visible = False
                    end
                    object grdwDolocilaPROMO_KODA: TcxGridDBColumn
                      DataBinding.FieldName = 'PROMO_KODA'
                      Visible = False
                    end
                    object grdwDolocilaPOPUST_ZNES_1: TcxGridDBColumn
                      DataBinding.FieldName = 'POPUST_ZNES_1'
                      Visible = False
                    end
                    object grdwDolocilaPOPUST_ZNES_2: TcxGridDBColumn
                      DataBinding.FieldName = 'POPUST_ZNES_2'
                      Visible = False
                    end
                    object grdwDolocilaDATUM_1: TcxGridDBColumn
                      DataBinding.FieldName = 'DATUM_1'
                      Visible = False
                    end
                    object grdwDolocilaDATUM_2: TcxGridDBColumn
                      DataBinding.FieldName = 'DATUM_2'
                      Visible = False
                    end
                    object grdwDolocilaDATUM_3: TcxGridDBColumn
                      DataBinding.FieldName = 'DATUM_3'
                      Visible = False
                    end
                  end
                  object grdDolocilaLevel1: TcxGridLevel
                    GridView = grdwDolocila
                  end
                end
              end
            end
            object catPnl_Placila: TCategoryPanel
              Top = 1097
              Height = 175
              Caption = 'Pla'#269'ila'
              TabOrder = 6
              ExplicitWidth = 798
              object btnBrisanjePlacila: TcxButton
                Left = 497
                Top = 6
                Width = 25
                Height = 25
                Cursor = crHandPoint
                OptionsImage.Glyph.Data = {
                  36050000424D3605000000000000360400002800000010000000100000000100
                  08000000000000010000130B0000130B000000010000000000000021A5006B84
                  C6000029E700526BF700638CF7009494F700FF00FF009CB5FF009CBDFF00B5C6
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00060606060606
                  0606060606060606060606060606060606060606060606060606060606060606
                  0606060606060606060606060606060606060606060606060606060606060606
                  0606060606060606060606060606060606060606060606060606060100000000
                  0000000000000000010606000502020202020202020202020006060009080807
                  0707040404040303000606010000000000000000000000000106060606060606
                  0606060606060606060606060606060606060606060606060606060606060606
                  0606060606060606060606060606060606060606060606060606060606060606
                  0606060606060606060606060606060606060606060606060606}
                TabOrder = 0
                OnClick = btnBrisanjePlacilaClick
              end
              object btnDodajanjePlacila: TcxButton
                Left = 474
                Top = 6
                Width = 25
                Height = 25
                Cursor = crHandPoint
                OptionsImage.Glyph.Data = {
                  36050000424D3605000000000000360400002800000010000000100000000100
                  08000000000000010000130B0000130B000000010000000000002184290039B5
                  520063A563006BAD840094DE8C00FF00FF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00050505050505
                  0505050505050505050505050505050503000003050505050505050505050505
                  0204010005050505050505050505050502040100050505050505050505050505
                  0204010005050505050505050505050502040100050505050505050300000000
                  0004010000000000030505020101010101010101010101010005050204040404
                  0404010404040404000505030202020202040100000000000305050505050505
                  0204010005050505050505050505050502040100050505050505050505050505
                  0204010005050505050505050505050502040100050505050505050505050505
                  0302020305050505050505050505050505050505050505050505}
                TabOrder = 1
                OnClick = btnDodajanjePlacilaClick
              end
              object btnSpreminjanjePlacila: TcxButton
                Left = 520
                Top = 6
                Width = 25
                Height = 25
                Cursor = crHandPoint
                OptionsImage.Glyph.Data = {
                  36050000424D3605000000000000360400002800000010000000100000000100
                  08000000000000010000520B0000520B000000010000000000002D2D2D001855
                  6F004544420058534E005160610054777B007C707800B56D3E00C1713500C076
                  38008A5B5200947E7500AD7B7300BD847B00EFA65A00EDA75F00F0A85C00C694
                  7B0000009A000316AC0041749600477AA9000018C6001029D600106BFF00FF00
                  FF0035A8F5004A9EED006D8AFD00B5848400BD9494009891A200C6A59C00F1BC
                  8600C6ADA500C6ADAD00CEB5AD00D6B5AD00C6B5B500D6BDB500DEBDB500F8C2
                  8C00F9C48D00EFCE9400EFCE9C00F7D69C00DEC6B500D6C6BD00EFD6AD00F7D6
                  A500FBD3A900E7C6B500EFCEB500EFCEBD00F7DEB500F7DEBD00C6C6C600E7CE
                  CE00E7D6CE00F7E7C600FFEFD600FFEFE700FFF7E700FFF7EF00FFF7F700FFFF
                  F700FFFFFF000000000000000000000000000000000000000000000000000000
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
                  000000000000000000000000000000000000000000000000000019191D1D1D1D
                  1D1D1D1D1D1D1D1D1D191919203C3B373630312C2B2B2B2D1D191919203C3838
                  383838383838382C1D191919223D00032F37302C2C2C2B2C1D191919223E0302
                  042F36302C2C2C2B1D1919192441380515010A263838382C1D19191925423F05
                  140B080A2F3030301D1919192742403F062110090A2F30301D19191927423838
                  0C322A0E090A262F1E19191928424242400C322A10080A2F231919192E424242
                  42400C32290F070A26191919334238383838380C321F1A131219191933424242
                  424242410C1B17171312191935424242424242423A161C181719191933403F3F
                  3F3F3F3F39111616191919193334343434333334270D19191919}
                TabOrder = 2
                OnClick = btnSpreminjanjePlacilaClick
              end
              object fakeBtnPlacila: TcxButton
                Left = 1
                Top = 6
                Width = 475
                Height = 25
                Caption = 'Pla'#269'ila'
                OptionsImage.Glyph.Data = {
                  36050000424D3605000000000000360400002800000010000000100000000100
                  08000000000000010000130B0000130B00000001000000000000005A00000084
                  000000C6000042424200008484008484840084FF840000C6C600C6C6C600C6FF
                  C600FF00FF0084FFFF00C6FFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000A0A0A0A0A0A
                  0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A05040404050A0A0A0A0A0A05040404
                  05040C0B0B040A0A0A0A0A0A040C0B0B04050404040504050A0A0A0A05040404
                  050A0A04080808040A0A0A0A0A0A0A0A0A0A0A04070707040A0A0A0000000000
                  000000040808080400000A0001010202020202040707070401000A0001020606
                  060303040D0B0B0401000A0002090906030808040404040602000A0002090909
                  030C08080306060602000A0001020909090303030606060201000A0001010209
                  090909060606020101000A0000000000000000000000000000000A0A0A0A0A0A
                  0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A}
                SpeedButtonOptions.CanBeFocused = False
                TabOrder = 3
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -16
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
              end
              object grdPlacila: TcxGrid
                Left = 0
                Top = 30
                Width = 545
                Height = 116
                TabOrder = 4
                object grdwPlacila: TcxGridDBTableView
                  OnDblClick = grdPlacilaDblClick
                  OnKeyDown = grdPlacilaKeyDown
                  Navigator.Buttons.CustomButtons = <>
                  FilterBox.CustomizeDialog = False
                  DataController.DataSource = dmPlacilaRez.dsPlacila
                  DataController.Summary.DefaultGroupSummaryItems = <>
                  DataController.Summary.FooterSummaryItems = <>
                  DataController.Summary.SummaryGroups = <>
                  FilterRow.InfoText = 'Vpi'#353'ite Filter'
                  FilterRow.ApplyChanges = fracImmediately
                  OptionsData.Deleting = False
                  OptionsData.Editing = False
                  OptionsData.Inserting = False
                  OptionsView.NoDataToDisplayInfoText = '<ni podatkov za prikaz>'
                  OptionsView.GroupByBox = False
                  OptionsView.Indicator = True
                  object grdwPlacilaNaziv_placila: TcxGridDBColumn
                    Caption = 'Vrsta pla'#269'ila'
                    DataBinding.FieldName = 'Naziv_placila'
                  end
                  object grdwPlacilaPartner: TcxGridDBColumn
                    DataBinding.FieldName = 'Partner'
                  end
                  object grdwPlacilaDEVIZNI_ZNESEK: TcxGridDBColumn
                    Caption = 'Znesek'
                    DataBinding.FieldName = 'DEVIZNI_ZNESEK'
                  end
                  object grdwPlacilaValuta: TcxGridDBColumn
                    Caption = 'Val'
                    DataBinding.FieldName = 'Valuta'
                  end
                  object grdwPlacilaDEVIZNI_NETO_ZNESEK: TcxGridDBColumn
                    Caption = 'Neto znesek'
                    DataBinding.FieldName = 'DEVIZNI_NETO_ZNESEK'
                  end
                  object grdwPlacilaDATUM_UPDATE: TcxGridDBColumn
                    Caption = 'Datum vpisa'
                    DataBinding.FieldName = 'DATUM_UPDATE'
                  end
                  object grdwPlacilaRACUN_ID: TcxGridDBColumn
                    Caption = 'Ra'#269'un'
                    DataBinding.FieldName = 'RACUN_ID'
                  end
                  object grdwPlacilaDATUM_PLAC: TcxGridDBColumn
                    Caption = 'Datum ra'#269'una'
                    DataBinding.FieldName = 'DATUM_PLAC'
                  end
                  object grdwPlacilaVALUTA_ID: TcxGridDBColumn
                    DataBinding.FieldName = 'VALUTA_ID'
                    Visible = False
                  end
                  object grdwPlacilaRACUN_ZAP: TcxGridDBColumn
                    DataBinding.FieldName = 'RACUN_ZAP'
                    Visible = False
                  end
                  object grdwPlacilaPOZICIJA: TcxGridDBColumn
                    DataBinding.FieldName = 'POZICIJA'
                    Visible = False
                  end
                  object grdwPlacilaTIP_PLACILO_ID: TcxGridDBColumn
                    DataBinding.FieldName = 'TIP_PLACILO_ID'
                    Visible = False
                  end
                  object grdwPlacilaPARTNER_ID: TcxGridDBColumn
                    DataBinding.FieldName = 'PARTNER_ID'
                    Visible = False
                  end
                  object grdwPlacilaSTEVILKA: TcxGridDBColumn
                    DataBinding.FieldName = 'STEVILKA'
                    Visible = False
                  end
                  object grdwPlacilaZNESEK: TcxGridDBColumn
                    DataBinding.FieldName = 'ZNESEK'
                    Visible = False
                  end
                  object grdwPlacilaNETO_ZNESEK: TcxGridDBColumn
                    DataBinding.FieldName = 'NETO_ZNESEK'
                    Visible = False
                  end
                  object grdwPlacilaPROVIZIJA: TcxGridDBColumn
                    DataBinding.FieldName = 'PROVIZIJA'
                    Visible = False
                  end
                  object grdwPlacilaSTATUS: TcxGridDBColumn
                    DataBinding.FieldName = 'STATUS'
                    Visible = False
                  end
                  object grdwPlacilaOBRAT_ID: TcxGridDBColumn
                    DataBinding.FieldName = 'OBRAT_ID'
                    Visible = False
                  end
                  object grdwPlacilaOSEBA_ID: TcxGridDBColumn
                    DataBinding.FieldName = 'OSEBA_ID'
                    Visible = False
                  end
                  object grdwPlacilaREZERVACIJA_ID: TcxGridDBColumn
                    DataBinding.FieldName = 'REZERVACIJA_ID'
                    Visible = False
                  end
                  object grdwPlacilaPREJEMEK: TcxGridDBColumn
                    DataBinding.FieldName = 'PREJEMEK'
                    Visible = False
                  end
                  object grdwPlacilaSTEVILKA_RACUNA_EMA: TcxGridDBColumn
                    DataBinding.FieldName = 'STEVILKA_RACUNA_EMA'
                    Visible = False
                  end
                  object grdwPlacilaPOGODBA_ID: TcxGridDBColumn
                    DataBinding.FieldName = 'POGODBA_ID'
                    Visible = False
                  end
                  object grdwPlacilaLIKVIDATOR: TcxGridDBColumn
                    DataBinding.FieldName = 'LIKVIDATOR'
                    Visible = False
                  end
                  object grdwPlacilaRACUN_AVANSI_ID: TcxGridDBColumn
                    DataBinding.FieldName = 'RACUN_AVANSI_ID'
                    Visible = False
                  end
                  object grdwPlacilaRCP_PLACILO_ID: TcxGridDBColumn
                    DataBinding.FieldName = 'RCP_PLACILO_ID'
                    Visible = False
                  end
                  object grdwPlacilaZNESEK_1: TcxGridDBColumn
                    DataBinding.FieldName = 'ZNESEK_1'
                    Visible = False
                  end
                end
                object grdPlacilaLevel1: TcxGridLevel
                  GridView = grdwPlacila
                end
              end
              object gb_Avansi: TcxGroupBox
                Left = 551
                Top = 101
                Caption = 'Avansi'
                RedrawOnResize = False
                TabOrder = 5
                Height = 49
                Width = 220
                object edZnes_avans: TcxDBTextEdit
                  Left = 73
                  Top = 18
                  DataBinding.DataField = 'ZNES_AVANS'
                  DataBinding.DataSource = dmGlaveRezervacij.dsGlaveRezervacij
                  TabOrder = 1
                  Width = 135
                end
                object cbProcAvans: TcxDBComboBox
                  Left = 10
                  Top = 18
                  DataBinding.DataField = 'PROC_AVANS'
                  DataBinding.DataSource = dmGlaveRezervacij.dsGlaveRezervacij
                  TabOrder = 0
                  Width = 61
                end
              end
              object gb_KreditnaKartica: TPanel
                Left = 544
                Top = 8
                Width = 227
                Height = 86
                BevelEdges = []
                BevelOuter = bvNone
                FullRepaint = False
                TabOrder = 6
                object DBEdit7: TcxDBTextEdit
                  Left = 69
                  Top = 4
                  DataBinding.DataField = 'KK_1'
                  DataBinding.DataSource = dmGlaveRezervacij.dsGlaveRezervacij
                  Properties.EchoMode = eemPassword
                  TabOrder = 0
                  OnExit = DBEdit7Exit
                  OnKeyPress = DBEdit7KeyPress
                  Width = 151
                end
                object DBEdit8: TcxDBTextEdit
                  Left = 69
                  Top = 56
                  DataBinding.DataField = 'KK_2'
                  DataBinding.DataSource = dmGlaveRezervacij.dsGlaveRezervacij
                  Properties.EchoMode = eemPassword
                  TabOrder = 1
                  OnKeyPress = DBEdit8KeyPress
                  Width = 61
                end
                object DBEdit9: TcxDBTextEdit
                  Left = 69
                  Top = 29
                  DataBinding.DataField = 'KK_VELJ'
                  DataBinding.DataSource = dmGlaveRezervacij.dsGlaveRezervacij
                  Properties.EchoMode = eemPassword
                  TabOrder = 2
                  OnKeyPress = DBEdit9KeyPress
                  Width = 61
                end
                object lbl_KK_CVC: TcxLabel
                  Left = 6
                  Top = 58
                  Caption = 'CVC:'
                  Transparent = True
                end
                object lbl_KK_Stevilka: TcxLabel
                  Left = 6
                  Top = 6
                  Caption = 'Kred. Kart:'
                  Transparent = True
                end
                object lbl_KK_Veljavnost: TcxLabel
                  Left = 6
                  Top = 32
                  Caption = 'Veljavnost:'
                  Transparent = True
                end
                object SpeedButton2: TcxButton
                  Left = 136
                  Top = 56
                  Width = 22
                  Height = 21
                  Cursor = crHandPoint
                  Hint = 'Dodatni podatki dokumenta'
                  OptionsImage.Glyph.Data = {
                    76010000424D7601000000000000760000002800000020000000100000000100
                    0400000000000001000000000000000000001000000000000000000000000000
                    800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
                    FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333000003
                    333333333F777773FF333333008888800333333377333F3773F3333077870787
                    7033333733337F33373F3308888707888803337F33337F33337F330777880887
                    7703337F33337FF3337F3308888000888803337F333777F3337F330777700077
                    7703337F33377733337FB3088888888888033373FFFFFFFFFF733B3000000000
                    0033333777777777773333BBBB3333080333333333F3337F7F33BBBB707BB308
                    03333333373F337F7F3333BB08033308033333337F7F337F7F333B3B08033308
                    033333337F73FF737F33B33B778000877333333373F777337333333B30888880
                    33333333373FFFF73333333B3300000333333333337777733333}
                  OptionsImage.NumGlyphs = 2
                  ParentShowHint = False
                  ShowHint = True
                  TabOrder = 6
                  Visible = False
                  OnClick = SpeedButton2Click
                end
              end
            end
            object catPnl_Popusti: TCategoryPanel
              Top = 922
              Height = 175
              Caption = 'Popusti'
              TabOrder = 7
              ExplicitWidth = 798
              object btnBrisanjePopust: TcxButton
                Left = 497
                Top = 6
                Width = 25
                Height = 25
                Cursor = crHandPoint
                OptionsImage.Glyph.Data = {
                  36050000424D3605000000000000360400002800000010000000100000000100
                  08000000000000010000130B0000130B000000010000000000000021A5006B84
                  C6000029E700526BF700638CF7009494F700FF00FF009CB5FF009CBDFF00B5C6
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00060606060606
                  0606060606060606060606060606060606060606060606060606060606060606
                  0606060606060606060606060606060606060606060606060606060606060606
                  0606060606060606060606060606060606060606060606060606060100000000
                  0000000000000000010606000502020202020202020202020006060009080807
                  0707040404040303000606010000000000000000000000000106060606060606
                  0606060606060606060606060606060606060606060606060606060606060606
                  0606060606060606060606060606060606060606060606060606060606060606
                  0606060606060606060606060606060606060606060606060606}
                TabOrder = 0
                OnClick = btnBrisanjePopustClick
              end
              object btnDodajanjePopust: TcxButton
                Left = 474
                Top = 6
                Width = 25
                Height = 25
                Cursor = crHandPoint
                OptionsImage.Glyph.Data = {
                  36050000424D3605000000000000360400002800000010000000100000000100
                  08000000000000010000130B0000130B000000010000000000002184290039B5
                  520063A563006BAD840094DE8C00FF00FF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00050505050505
                  0505050505050505050505050505050503000003050505050505050505050505
                  0204010005050505050505050505050502040100050505050505050505050505
                  0204010005050505050505050505050502040100050505050505050300000000
                  0004010000000000030505020101010101010101010101010005050204040404
                  0404010404040404000505030202020202040100000000000305050505050505
                  0204010005050505050505050505050502040100050505050505050505050505
                  0204010005050505050505050505050502040100050505050505050505050505
                  0302020305050505050505050505050505050505050505050505}
                TabOrder = 1
                OnClick = btnDodajanjePopustClick
              end
              object btnSpreminjanjePopust: TcxButton
                Left = 520
                Top = 6
                Width = 25
                Height = 25
                Cursor = crHandPoint
                OptionsImage.Glyph.Data = {
                  36050000424D3605000000000000360400002800000010000000100000000100
                  08000000000000010000520B0000520B000000010000000000002D2D2D001855
                  6F004544420058534E005160610054777B007C707800B56D3E00C1713500C076
                  38008A5B5200947E7500AD7B7300BD847B00EFA65A00EDA75F00F0A85C00C694
                  7B0000009A000316AC0041749600477AA9000018C6001029D600106BFF00FF00
                  FF0035A8F5004A9EED006D8AFD00B5848400BD9494009891A200C6A59C00F1BC
                  8600C6ADA500C6ADAD00CEB5AD00D6B5AD00C6B5B500D6BDB500DEBDB500F8C2
                  8C00F9C48D00EFCE9400EFCE9C00F7D69C00DEC6B500D6C6BD00EFD6AD00F7D6
                  A500FBD3A900E7C6B500EFCEB500EFCEBD00F7DEB500F7DEBD00C6C6C600E7CE
                  CE00E7D6CE00F7E7C600FFEFD600FFEFE700FFF7E700FFF7EF00FFF7F700FFFF
                  F700FFFFFF000000000000000000000000000000000000000000000000000000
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
                  000000000000000000000000000000000000000000000000000019191D1D1D1D
                  1D1D1D1D1D1D1D1D1D191919203C3B373630312C2B2B2B2D1D191919203C3838
                  383838383838382C1D191919223D00032F37302C2C2C2B2C1D191919223E0302
                  042F36302C2C2C2B1D1919192441380515010A263838382C1D19191925423F05
                  140B080A2F3030301D1919192742403F062110090A2F30301D19191927423838
                  0C322A0E090A262F1E19191928424242400C322A10080A2F231919192E424242
                  42400C32290F070A26191919334238383838380C321F1A131219191933424242
                  424242410C1B17171312191935424242424242423A161C181719191933403F3F
                  3F3F3F3F39111616191919193334343434333334270D19191919}
                TabOrder = 2
                OnClick = btnSpreminjanjePopustClick
              end
              object fakeBtnPopusti: TcxButton
                Left = 1
                Top = 6
                Width = 475
                Height = 25
                Caption = 'Popusti'
                OptionsImage.Glyph.Data = {
                  36030000424D3603000000000000360000002800000010000000100000000100
                  18000000000000030000130B0000130B00000000000000000000FF00FFFF00FF
                  FF00FFFF00FF4A49494A49494A49494A49494A49494A49494A49494A4949FF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF4A49498E8F8FADABABB9B1AD51
                  6481516481B9B1ACABA8A8949393474848FF00FFFF00FFFF00FFFF00FFFF00FF
                  464646BEBABAC8C7C7C5C0BD6B7B9A00689B00689B6B7B9ADDD9D6BDBCBCB3AF
                  AF474848FF00FFFF00FFFF00FF797A7A979595C0C0C0DDDAD86B7B9A00ACE800
                  AFE200AFE2009FDB6B7B9ADCDAD9A9A6A69695954A4949FF00FFFF00FF797A7A
                  ADAAAABDBBBBFCFFFF6B7B9A6B7B9A00689B00689B00AFE26D7E9DE9E5E1BEBD
                  BDAEABAB4A4949FF00FFFF00FF797A7AA9A7A7C9C9C9EAEAE9D3E0EA6B7B9A00
                  AFE200AFE200A1D9D4D6E1E8EAE9BCBBBBABA8A84A4949FF00FFFF00FF797A7A
                  B1AEAEBBBABAF6F5F36B7B9A00AFE200A6D900689B6B7B9A6B7B9AEBE7E4AFAD
                  ADADACAC4A4949FF00FFFF00FFFF00FF797A7AADA9A9DBD9D7C3C5D26B7B9A00
                  AADD00AFE200ACE86B7B9ACECDCCACA9A94A4949FF00FFFF00FFFF00FFFF00FF
                  797A7AAFAEAEC5C3C3E8E5E16B7B9A00689B00689B6B7B9ADBD8D5AAA5A5B2B1
                  B14A4949FF00FFFF00FFFF00FFFF00FFFF00FF797A7A979494A6A2A2CFC7C34C
                  5C794C5D79C8C1BCBBB7B79493934A4949FF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FF797A7A797A7A6A6A6A716E6B726F6B6A6A6A4747474A4949FF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF79797969
                  67676969697D7C7CFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FF8C8989CCCFD09195968F8D8DFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF9B9A9AD6D4D3F3
                  FDFFCBD2D5C8C4C47B7C7CFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FF202020A5A5A5333333929090969494353535A8A8A8222222FF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF}
                SpeedButtonOptions.CanBeFocused = False
                TabOrder = 3
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -16
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
              end
              object grdPopust: TcxGrid
                Left = 0
                Top = 30
                Width = 545
                Height = 116
                TabOrder = 4
                object grdwPopusti: TcxGridDBTableView
                  OnDblClick = grdPopustDblClick
                  OnKeyDown = grdPopustKeyDown
                  Navigator.Buttons.CustomButtons = <>
                  FilterBox.CustomizeDialog = False
                  DataController.DataSource = frmPogPopust.dsPopust
                  DataController.Summary.DefaultGroupSummaryItems = <>
                  DataController.Summary.FooterSummaryItems = <>
                  DataController.Summary.SummaryGroups = <>
                  FilterRow.InfoText = 'Vpi'#353'ite Filter'
                  FilterRow.ApplyChanges = fracImmediately
                  OptionsData.Deleting = False
                  OptionsData.Editing = False
                  OptionsData.Inserting = False
                  OptionsView.NoDataToDisplayInfoText = '<ni podatkov za prikaz>'
                  OptionsView.GroupByBox = False
                  OptionsView.Indicator = True
                  object grdwPopustiPOPUST_ID: TcxGridDBColumn
                    Caption = 'Popust'
                    DataBinding.FieldName = 'POPUST_ID'
                  end
                  object grdwPopustiNazivPopusta: TcxGridDBColumn
                    Caption = 'Naziv Popusta'
                    DataBinding.FieldName = 'NazivPopusta'
                  end
                  object grdwPopustiODSTOTEK: TcxGridDBColumn
                    Caption = 'Procent'
                    DataBinding.FieldName = 'ODSTOTEK'
                  end
                  object grdwPopustiZNESEK: TcxGridDBColumn
                    Caption = 'Zneskovno'
                    DataBinding.FieldName = 'ZNESEK'
                  end
                  object grdwPopustiValuta: TcxGridDBColumn
                    Caption = 'Val'
                    DataBinding.FieldName = 'Valuta'
                    Width = 95
                  end
                  object grdwPopustiPOG_REZ_ID: TcxGridDBColumn
                    DataBinding.FieldName = 'POG_REZ_ID'
                    Visible = False
                  end
                  object grdwPopustiVALUTA_ID: TcxGridDBColumn
                    DataBinding.FieldName = 'VALUTA_ID'
                    Visible = False
                  end
                  object grdwPopustiPOZICIJA: TcxGridDBColumn
                    DataBinding.FieldName = 'POZICIJA'
                    Visible = False
                  end
                  object grdwPopustiLETO_OD: TcxGridDBColumn
                    DataBinding.FieldName = 'LETO_OD'
                    Visible = False
                  end
                  object grdwPopustiLETO_DO: TcxGridDBColumn
                    DataBinding.FieldName = 'LETO_DO'
                    Visible = False
                  end
                  object grdwPopustiVrstaPop: TcxGridDBColumn
                    DataBinding.FieldName = 'VrstaPop'
                    Visible = False
                  end
                  object grdwPopustiDodLezisce: TcxGridDBColumn
                    DataBinding.FieldName = 'DodLezisce'
                    Visible = False
                  end
                  object grdwPopustiVrsta: TcxGridDBColumn
                    DataBinding.FieldName = 'Vrsta'
                    Visible = False
                  end
                end
                object grdPopustLevel1: TcxGridLevel
                  GridView = grdwPopusti
                end
              end
            end
            object catPnl_Pogodbe: TCategoryPanel
              Top = 726
              Height = 196
              Caption = 'Pogodbe'
              TabOrder = 8
              ExplicitWidth = 798
              object btnPogodba: TcxButton
                Left = 130
                Top = 3
                Width = 24
                Height = 23
                OptionsImage.Glyph.Data = {
                  76010000424D7601000000000000760000002800000020000000100000000100
                  0400000000000001000000000000000000001000000000000000000000000000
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
                OptionsImage.NumGlyphs = 2
                TabOrder = 0
                OnClick = btnPogClick
              end
              object DBEdit11: TcxDBTextEdit
                Left = 68
                Top = 121
                DataBinding.DataField = 'Skrbnik'
                DataBinding.DataSource = dmGlaveRezervacij.dsGlaveRezervacij
                Properties.CharCase = ecUpperCase
                Properties.HideSelection = False
                TabOrder = 1
                Width = 245
              end
              object DBEdit12: TcxDBTextEdit
                Left = 68
                Top = 144
                DataBinding.DataField = 'RELACIJA'
                DataBinding.DataSource = dmGlaveRezervacij.dsGlaveRezervacij
                Properties.CharCase = ecUpperCase
                Properties.HideSelection = False
                TabOrder = 2
                Width = 245
              end
              object edAgent: TcxDBMaskEdit
                Left = 68
                Top = 76
                DataBinding.DataField = 'AGENT_ID'
                DataBinding.DataSource = dmGlaveRezervacij.dsGlaveRezervacij
                Properties.MaskKind = emkRegExpr
                Properties.EditMask = '[0-9]+'
                Properties.MaxLength = 0
                TabOrder = 3
                OnExit = edAgentExit
                OnKeyDown = edAgentKeyDown
                Width = 61
              end
              object edNazivAgent: TcxButtonEdit
                Left = 128
                Top = 76
                Properties.Buttons = <
                  item
                    Default = True
                    Kind = bkEllipsis
                  end>
                Properties.CharCase = ecUpperCase
                Properties.HideSelection = False
                Properties.OnButtonClick = btnAgentClick
                TabOrder = 4
                Width = 185
              end
              object edNazivPartnerja: TcxButtonEdit
                Left = 128
                Top = 29
                TabStop = False
                Properties.Buttons = <
                  item
                    Default = True
                    Kind = bkEllipsis
                  end>
                Properties.CharCase = ecUpperCase
                Properties.HideSelection = False
                Properties.OnButtonClick = btnPartnerClick
                Properties.OnEditValueChanged = edNazivPartnerjaPropertiesEditValueChanged
                TabOrder = 5
                Width = 185
              end
              object edNazivPartnerjaPog: TcxButtonEdit
                Left = 157
                Top = 4
                Properties.Buttons = <
                  item
                    Default = True
                    Kind = bkEllipsis
                  end>
                Properties.CharCase = ecUpperCase
                Properties.HideSelection = False
                Properties.OnButtonClick = btnPogodbaClick
                Properties.OnEditValueChanged = edNazivPartnerjaPogPropertiesEditValueChanged
                TabOrder = 6
                OnClick = btnPogClick
                Width = 156
              end
              object edNazivPlacnika: TcxButtonEdit
                Left = 128
                Top = 52
                Enabled = False
                Properties.Buttons = <
                  item
                    Default = True
                    Kind = bkEllipsis
                  end>
                Properties.CharCase = ecUpperCase
                Properties.HideSelection = False
                Properties.OnButtonClick = btnPlacnikClick
                TabOrder = 7
                Width = 185
              end
              object edNazivProdajnik: TcxButtonEdit
                Left = 128
                Top = 99
                Properties.Buttons = <
                  item
                    Default = True
                    Kind = bkEllipsis
                  end>
                Properties.CharCase = ecUpperCase
                Properties.HideSelection = False
                Properties.OnButtonClick = btnProdajnikClick
                TabOrder = 8
                Width = 185
              end
              object edPartner: TcxDBMaskEdit
                Left = 68
                Top = 29
                DataBinding.DataField = 'PARTNER_ID'
                DataBinding.DataSource = dmGlaveRezervacij.dsGlaveRezervacij
                Properties.MaskKind = emkRegExpr
                Properties.EditMask = '[0-9]+'
                Properties.MaxLength = 0
                TabOrder = 9
                OnExit = edPartnerExit
                OnKeyDown = edPartnerKeyDown
                Width = 61
              end
              object edPlacnik: TcxDBMaskEdit
                Left = 68
                Top = 52
                DataBinding.DataField = 'NAR_PARTNER_ID'
                DataBinding.DataSource = dmGlaveRezervacij.dsGlaveRezervacij
                Properties.MaskKind = emkRegExpr
                Properties.EditMask = '[0-9]+'
                Properties.MaxLength = 0
                TabOrder = 10
                OnExit = edPlacnikExit
                OnKeyDown = edPlacnikKeyDown
                Width = 61
              end
              object edPogodba: TDBEdit
                Left = 68
                Top = 4
                Width = 61
                Height = 21
                DataField = 'POGODBA_ID'
                DataSource = dmGlaveRezervacij.dsGlaveRezervacij
                TabOrder = 11
                OnEnter = edPogodbaEnter
                OnExit = edPogodbaExit
                OnKeyDown = edPogodbaKeyDown
              end
              object edProdajnik: TcxDBMaskEdit
                Left = 68
                Top = 99
                DataBinding.DataField = 'NOSILEC_ID'
                DataBinding.DataSource = dmGlaveRezervacij.dsGlaveRezervacij
                Properties.MaskKind = emkRegExpr
                Properties.EditMask = '[0-9]+'
                Properties.MaxLength = 0
                TabOrder = 12
                OnExit = edProdajnikExit
                OnKeyDown = edProdajnikKeyDown
                Width = 61
              end
              object Label34: TcxLabel
                Left = 8
                Top = 97
                Caption = 'Prodajnik:'
                Transparent = True
              end
              object Label36: TcxLabel
                Left = 8
                Top = 51
                Caption = 'Pla'#269'nik:'
                Transparent = True
              end
              object Label45: TcxLabel
                Left = 8
                Top = 74
                Caption = 'Agent:'
                Transparent = True
              end
              object Label47: TcxLabel
                Left = 8
                Top = 119
                Caption = 'Skrbnik:'
                Transparent = True
              end
              object Label48: TcxLabel
                Left = 8
                Top = 142
                Caption = 'Relacija:'
                Transparent = True
              end
              object lblPartner: TcxLabel
                Left = 8
                Top = 28
                Caption = 'Partner:'
                Transparent = True
              end
              object lblPogodba: TcxLabel
                Left = 8
                Top = 5
                Caption = 'Pogodba:'
                Transparent = True
              end
            end
            object catPnl_Kontakt: TCategoryPanel
              Top = 583
              Height = 143
              Caption = 'Kontakt'
              TabOrder = 9
              ExplicitWidth = 798
              object cbSporocila_prek: TcxDBCheckGroup
                Left = 5
                Top = 44
                EditValue = '000'
                Properties.Columns = 3
                Properties.EditValueFormat = cvfStatesString
                Properties.Items = <
                  item
                    Caption = 'Po'#353'ta'
                  end
                  item
                    Caption = 'E-mail'
                  end
                  item
                    Caption = 'Telefon'
                  end>
                Properties.OnChange = cbSporocila_prekPropertiesChange
                TabOrder = 0
                OnExit = cbSporocila_prekExit
                DataBinding.DataField = 'SPOROCILA_PREK'
                DataBinding.DataSource = dmGlaveRezervacij.dsGlaveRezervacij
                Height = 43
                Width = 225
              end
              object edSporocila: TcxDBComboBox
                Left = 68
                Top = 23
                DataBinding.DataField = 'SPOROCILA'
                DataBinding.DataSource = dmGlaveRezervacij.dsGlaveRezervacij
                Properties.DropDownRows = 3
                Properties.Items.Strings = (
                  'N'
                  'D'
                  '')
                TabOrder = 1
                Width = 165
              end
              object lblJezikovnaSkupina: TcxLabel
                Left = 6
                Top = 93
                Caption = 'Jez. Sk:'
                Transparent = True
              end
              object lblSporocila: TcxLabel
                Left = 6
                Top = 27
                Caption = 'Sporo'#269'ila:'
                Transparent = True
              end
              object lblVabilo: TcxLabel
                Left = 6
                Top = 4
                Caption = 'Vabilo:'
                Transparent = True
              end
              object wwDBComboBox4: TcxDBComboBox
                Left = 68
                Top = 0
                DataBinding.DataField = 'VABILO'
                DataBinding.DataSource = dmGlaveRezervacij.dsGlaveRezervacij
                Properties.DropDownListStyle = lsEditFixedList
                Properties.DropDownRows = 3
                Properties.Items.Strings = (
                  'N'
                  'D'
                  '')
                TabOrder = 5
                OnExit = wwDBComboBox4Exit
                Width = 165
              end
              object wwDBLookupCombo3: TcxDBLookupComboBox
                Left = 68
                Top = 89
                DataBinding.DataField = 'JEZIK_SK'
                DataBinding.DataSource = dmGlaveRezervacij.dsGlaveRezervacij
                Properties.KeyFieldNames = 'JEZIKOVNA_SKUPINA'
                Properties.ListColumns = <
                  item
                    FieldName = 'JEZIKOVNA_SKUPINA'
                  end
                  item
                    FieldName = 'NAZIV'
                  end>
                Properties.ListFieldIndex = 1
                Properties.ListSource = dmGosti.ds_JS
                TabOrder = 6
                Width = 165
              end
            end
            object catPnl_CRM: TCategoryPanel
              Top = 460
              Height = 123
              Caption = 'CRM'
              TabOrder = 10
              ExplicitWidth = 798
              object lbl_K: TcxLabel
                Left = 14
                Top = 42
                Caption = 'Stanje :'
                ParentColor = False
                ParentFont = False
                Style.Color = clWindow
                Style.TextColor = clGreen
                Transparent = True
              end
              object lbl_K_vr: TcxLabel
                Left = 55
                Top = 42
                Caption = '---'
                ParentColor = False
                ParentFont = False
                Style.Color = clWindow
                Style.TextColor = clGreen
                Transparent = True
              end
              object lbl_R: TcxLabel
                Left = 14
                Top = 16
                Caption = 'PZ :'
                ParentColor = False
                ParentFont = False
                Style.Color = clWindow
                Style.TextColor = clGreen
                Transparent = True
              end
              object lbl_R_vr: TcxLabel
                Left = 55
                Top = 16
                Caption = '---'
                ParentColor = False
                ParentFont = False
                Style.Color = clWindow
                Style.TextColor = clGreen
                Transparent = True
              end
              object SpeedButton5: TcxButton
                Left = 12
                Top = 65
                Width = 167
                Height = 22
                Caption = 'PZ - opomba'
                OptionsImage.Glyph.Data = {
                  76010000424D7601000000000000760000002800000020000000100000000100
                  0400000000000001000000000000000000001000000000000000000000000000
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
                OptionsImage.NumGlyphs = 2
                TabOrder = 4
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'MS Sans Serif'
                Font.Style = []
                ParentFont = False
                OnClick = SpeedButton5Click
              end
            end
            object catPnl_NosilecRezervacije: TCategoryPanel
              Top = 235
              Height = 225
              Caption = 'Nosilec Rezervacije'
              TabOrder = 11
              ExplicitWidth = 798
              object DBEdit3: TcxDBTextEdit
                Left = 66
                Top = 110
                DataBinding.DataField = 'EMAIL'
                DataBinding.DataSource = dmGlaveRezervacij.dsGlaveRezervacij
                Properties.CharCase = ecUpperCase
                TabOrder = 0
                OnExit = DBEdit3Exit
                Width = 211
              end
              object DBEdit4: TcxDBTextEdit
                Left = 176
                Top = 164
                DataBinding.DataField = 'DOKUMENT'
                DataBinding.DataSource = dmGlaveRezervacij.dsGlaveRezervacij
                TabOrder = 1
                Width = 76
              end
              object DBLookupComboBox1: TcxDBLookupComboBox
                Left = 65
                Top = 164
                DataBinding.DataField = 'PLACILO_ID'
                DataBinding.DataSource = dmGlaveRezervacij.dsGlaveRezervacij
                Properties.KeyFieldNames = 'TIP_PLACILO_ID'
                Properties.ListColumns = <
                  item
                    FieldName = 'TIP_PLACILO_ID'
                  end
                  item
                    FieldName = 'TIP_PLACILO'
                  end>
                Properties.ListFieldIndex = 1
                Properties.ListSource = dsDokument
                TabOrder = 2
                Width = 111
              end
              object edDrzava: TcxDBTextEdit
                Left = 377
                Top = 56
                DataBinding.DataField = 'DRZAVA_ID'
                DataBinding.DataSource = dmGlaveRezervacij.dsGlaveRezervacij
                TabOrder = 3
                OnExit = edDrzavaExit
                OnKeyDown = edDrzavaKeyDown
                Width = 61
              end
              object edFAX: TcxDBTextEdit
                Left = 65
                Top = 137
                DataBinding.DataField = 'FAX'
                DataBinding.DataSource = dmGlaveRezervacij.dsGlaveRezervacij
                TabOrder = 4
                Width = 211
              end
              object edGSM: TcxDBTextEdit
                Left = 65
                Top = 83
                DataBinding.DataField = 'TEL_GSM'
                DataBinding.DataSource = dmGlaveRezervacij.dsGlaveRezervacij
                TabOrder = 5
                Width = 211
              end
              object edNaslov: TcxDBTextEdit
                Left = 377
                Top = 2
                DataBinding.DataField = 'NAS_ULICA'
                DataBinding.DataSource = dmGlaveRezervacij.dsGlaveRezervacij
                Properties.CharCase = ecUpperCase
                TabOrder = 6
                Width = 211
              end
              object edNazivDrzava: TcxButtonEdit
                Left = 437
                Top = 56
                TabStop = False
                Enabled = False
                Properties.Buttons = <
                  item
                    Default = True
                    Kind = bkEllipsis
                  end>
                Properties.CharCase = ecUpperCase
                Properties.OnButtonClick = btnDrzavaClick
                TabOrder = 7
                Width = 151
              end
              object edOseba: TcxDBButtonEdit
                Left = 66
                Top = 2
                DataBinding.DataField = 'NAZIV_OSEBA'
                DataBinding.DataSource = dmGlaveRezervacij.dsGlaveRezervacij
                Properties.Buttons = <
                  item
                    Default = True
                    Kind = bkEllipsis
                  end>
                Properties.CharCase = ecUpperCase
                Properties.OnButtonClick = btnGostClick
                Properties.OnChange = edOsebaChange
                Properties.OnEditValueChanged = edOsebaPropertiesEditValueChanged
                TabOrder = 8
                OnEnter = edOsebaEnter
                OnExit = edOsebaExit
                OnKeyDown = edOsebaKeyDown
                Width = 211
              end
              object edPosta: TcxDBButtonEdit
                Left = 437
                Top = 29
                TabStop = False
                DataBinding.DataField = 'NAS_POSTA'
                DataBinding.DataSource = dmGlaveRezervacij.dsGlaveRezervacij
                Properties.Buttons = <
                  item
                    Default = True
                    Kind = bkEllipsis
                  end>
                Properties.CharCase = ecUpperCase
                Properties.OnButtonClick = btnPostaClick
                TabOrder = 9
                OnKeyDown = edPostaIDKeyDown
                Width = 151
              end
              object edPostaID: TcxDBTextEdit
                Left = 377
                Top = 29
                DataBinding.DataField = 'POSTA_ID'
                DataBinding.DataSource = dmGlaveRezervacij.dsGlaveRezervacij
                TabOrder = 10
                OnKeyDown = edPostaIDKeyDown
                Width = 61
              end
              object edSpol: TcxDBRadioGroup
                Left = 329
                Top = 83
                Caption = 'Spol'
                DataBinding.DataField = 'SPOL'
                DataBinding.DataSource = dmGlaveRezervacij.dsGlaveRezervacij
                Properties.DefaultValue = ''
                Properties.Items = <
                  item
                    Caption = 'Mo'#353'ki'
                    Value = 'M'
                  end
                  item
                    Caption = #381'enska'
                    Value = 'Z'
                  end
                  item
                    Caption = 'Nepodan'
                  end>
                TabOrder = 11
                Transparent = True
                Height = 102
                Width = 111
              end
              object edTelefon: TcxDBTextEdit
                Left = 66
                Top = 56
                DataBinding.DataField = 'TEL'
                DataBinding.DataSource = dmGlaveRezervacij.dsGlaveRezervacij
                TabOrder = 12
                Width = 211
              end
              object lblDokument: TcxLabel
                Left = 3
                Top = 164
                Caption = 'Dokument:'
                Transparent = True
              end
              object lblDrzava: TcxLabel
                Left = 329
                Top = 57
                Caption = 'Dr'#382'ava:'
                Transparent = True
              end
              object lblEmail: TcxLabel
                Left = 6
                Top = 111
                Caption = 'Email:'
                Transparent = True
              end
              object lblFax: TcxLabel
                Left = 8
                Top = 138
                Caption = 'FAX:'
                Transparent = True
              end
              object lblGSM: TcxLabel
                Left = 6
                Top = 84
                Caption = 'GSM:'
                Transparent = True
              end
              object lblNaslov: TcxLabel
                Left = 329
                Top = 3
                Caption = 'Naslov:'
                Transparent = True
              end
              object lblOseba: TcxLabel
                Left = 3
                Top = 3
                Caption = 'Oseba:'
                Transparent = True
              end
              object lblPosta: TcxLabel
                Left = 329
                Top = 30
                Caption = 'Po'#353'ta:'
                Transparent = True
              end
              object lblTelefon: TcxLabel
                Left = 4
                Top = 57
                Caption = 'Telefon:'
                Transparent = True
              end
              object SpeedButton1: TcxButton
                Left = 257
                Top = 164
                Width = 22
                Height = 21
                Cursor = crHandPoint
                Hint = 'Dodatni podatki dokumenta'
                OptionsImage.Glyph.Data = {
                  76010000424D7601000000000000760000002800000020000000100000000100
                  0400000000000001000000000000000000001000000000000000000000000000
                  800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
                  FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333000003
                  333333333F777773FF333333008888800333333377333F3773F3333077870787
                  7033333733337F33373F3308888707888803337F33337F33337F330777880887
                  7703337F33337FF3337F3308888000888803337F333777F3337F330777700077
                  7703337F33377733337FB3088888888888033373FFFFFFFFFF733B3000000000
                  0033333777777777773333BBBB3333080333333333F3337F7F33BBBB707BB308
                  03333333373F337F7F3333BB08033308033333337F7F337F7F333B3B08033308
                  033333337F73FF737F33B33B778000877333333373F777337333333B30888880
                  33333333373FFFF73333333B3300000333333333337777733333}
                OptionsImage.NumGlyphs = 2
                ParentShowHint = False
                ShowHint = True
                TabOrder = 22
                Visible = False
                OnClick = SpeedButton1Click
              end
              object grdSubGost: TwwDBGrid
                Left = 66
                Top = 26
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
                IniAttributes.UnicodeIniFile = False
                TitleColor = clBtnFace
                FixedCols = 0
                ShowHorzScrollBar = True
                BorderStyle = bsNone
                KeyOptions = []
                Options = [dgIndicator, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit, dgWordWrap]
                TabOrder = 23
                TitleAlignment = taLeftJustify
                TitleFont.Charset = DEFAULT_CHARSET
                TitleFont.Color = clWindowText
                TitleFont.Height = -11
                TitleFont.Name = 'Tahoma'
                TitleFont.Style = []
                TitleLines = 1
                TitleButtons = False
                Visible = False
                OnCalcCellColors = grdSubGostCalcCellColors
                OnExit = grdSubGostExit
                OnKeyDown = grdSubGostKeyDown
              end
            end
            object catPnl_OsnovniPodatkiRezervacije: TCategoryPanel
              Top = 0
              Height = 235
              Caption = 'Podatki Rezervacije'
              TabOrder = 12
              ExplicitWidth = 185
              object opombaSplitter: TcxSplitter
                Left = 305
                Top = 0
                Width = 8
                Height = 209
                Cursor = crHandPoint
                HotZoneClassName = 'TcxSimpleStyle'
                AlignSplitter = salRight
                AllowHotZoneDrag = False
                InvertDirection = True
                Control = edOpomba
              end
              object cbObrat: TComboBox
                Left = 79
                Top = 1
                Width = 149
                Height = 21
                TabOrder = 1
                OnChange = cbObratChange
              end
              object cbStatus: TComboBox
                Left = 79
                Top = 24
                Width = 149
                Height = 21
                TabOrder = 2
                OnChange = cbStatusChange
                OnExit = cbStatusExit
              end
              object edDatum: TcxDBDateEdit
                Left = 79
                Top = 48
                DataBinding.DataField = 'DAT_REZERVACIJA'
                DataBinding.DataSource = dmGlaveRezervacij.dsGlaveRezervacij
                Properties.DateButtons = [btnToday]
                Properties.MaxDate = 109574.000000000000000000
                Properties.MinDate = 2.000000000000000000
                Properties.SaveTime = False
                Properties.ShowTime = False
                TabOrder = 3
                OnExit = edDatumExit
                Width = 149
              end
              object edOpcija: TcxDBMaskEdit
                Left = 79
                Top = 94
                DataBinding.DataField = 'DAT_OPCIJA'
                DataBinding.DataSource = dmGlaveRezervacij.dsGlaveRezervacij
                Properties.HideSelection = False
                Properties.EditMask = '99.99.0000'
                Properties.OnChange = edOpcijaChange
                TabOrder = 4
                OnExit = edOpcijaExit
                Width = 149
              end
              object edSteviloDni: TcxDBTextEdit
                Left = 79
                Top = 71
                DataBinding.DataField = 'STEVILO_DNI'
                DataBinding.DataSource = dmGlaveRezervacij.dsGlaveRezervacij
                TabOrder = 5
                Width = 149
              end
              object Label10: TcxLabel
                Left = 3
                Top = 51
                Caption = 'Datum:'
                Transparent = True
              end
              object Label15: TcxLabel
                Left = 3
                Top = 74
                Caption = 'Odobrenih Dni:'
                Transparent = True
              end
              object lblObrat: TcxLabel
                Left = 3
                Top = 5
                Caption = 'Obrat:'
                Transparent = True
              end
              object lblOpcija: TcxLabel
                Left = 3
                Top = 94
                Caption = 'Opcija:'
                Transparent = True
              end
              object lblStatus: TcxLabel
                Left = 3
                Top = 28
                Caption = 'Status:'
                Transparent = True
              end
              object edOpomba: TcxDBMemo
                Left = 313
                Top = 0
                Align = alRight
                DataBinding.DataField = 'OPOMBA'
                DataBinding.DataSource = dmGlaveRezervacij.dsGlaveRezervacij
                Properties.ScrollBars = ssVertical
                Properties.WantTabs = True
                TabOrder = 11
                Height = 209
                Width = 466
              end
              object edTujaSif: TcxDBTextEdit
                Left = 79
                Top = 116
                DataBinding.DataField = 'TUJA_SIFRA'
                DataBinding.DataSource = dmGlaveRezervacij.dsGlaveRezervacij
                TabOrder = 12
                Width = 149
              end
              object lblReferenca: TcxLabel
                Left = 3
                Top = 116
                Caption = 'Referenca:'
                Transparent = True
              end
              object gb_Barva: TcxGroupBox
                Left = 4
                Top = 139
                Caption = 'Barva'
                RedrawOnResize = False
                TabOrder = 14
                Height = 68
                Width = 224
                object pnlBarva: TPanel
                  Left = 8
                  Top = 16
                  Width = 213
                  Height = 21
                  BevelKind = bkFlat
                  BevelOuter = bvNone
                  Caption = 'Izbor Barve'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'MS Sans Serif'
                  Font.Style = [fsBold]
                  ParentBackground = False
                  ParentFont = False
                  TabOrder = 0
                  OnClick = pnlBarvaClick
                end
                object btnBarva: TcxButton
                  Left = 8
                  Top = 42
                  Width = 213
                  Height = 23
                  Cursor = crHandPoint
                  Caption = 'Bri'#353'i barvo'
                  OptionsImage.Glyph.Data = {
                    76010000424D7601000000000000760000002800000020000000100000000100
                    0400000000000001000000000000000000001000000000000000000000000000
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
                  OptionsImage.NumGlyphs = 2
                  TabOrder = 1
                  OnClick = btnBarvaClick
                end
              end
              object CategoryButtons1: TCategoryButtons
                Left = 136
                Top = -16
                Width = 1
                Height = 17
                ButtonFlow = cbfVertical
                Categories = <>
                RegularButtonColor = clWhite
                SelectedButtonColor = 15132390
                TabOrder = 15
              end
            end
          end
        end
      end
    end
  end
  object pnlOpomba: TPanel
    Left = 350
    Top = 500
    Width = 211
    Height = 113
    BevelInner = bvRaised
    BevelWidth = 2
    Caption = 'pnlOpomba'
    TabOrder = 2
    Visible = False
    object Memo1: TMemo
      Left = 4
      Top = 27
      Width = 203
      Height = 82
      Align = alClient
      HideSelection = False
      Lines.Strings = (
        'Memo1')
      MaxLength = 500
      ReadOnly = True
      ScrollBars = ssVertical
      TabOrder = 0
      OnEnter = Memo1Enter
      OnExit = Memo1Exit
    end
    object Panel8: TPanel
      Left = 4
      Top = 4
      Width = 203
      Height = 23
      Align = alTop
      Caption = 'Podatki'
      TabOrder = 1
    end
  end
  object clr: TColorDialog
    Left = 1066
    Top = 272
  end
  object popWord: TPopupMenu
    Left = 968
    Top = 548
    object miObvestilo: TMenuItem
      Caption = 'Potrditev'
      Hint = 'Izpis obvestila o rezervaciji'
      OnClick = miObvestiloClick
    end
    object Obvestilorezervacija1: TMenuItem
      Caption = 'Potrditev - rezervacija'
      OnClick = Obvestilorezervacija1Click
    end
    object Obvestilodoloilo1: TMenuItem
      Caption = 'Potrditev - dolo'#269'ilo'
      OnClick = Obvestilodoloilo1Click
    end
    object Obvestilovsadoloilo1: TMenuItem
      Caption = 'Potrditev - vsa dolo'#269'ila'
      OnClick = Obvestilovsadoloilo1Click
    end
    object Ponudba1: TMenuItem
      Caption = 'Ponudba'
      OnClick = Ponudba1Click
    end
    object Storno1: TMenuItem
      Caption = 'Storno'
      OnClick = Storno1Click
    end
    object Opozorilo1: TMenuItem
      Caption = 'Ostalo'
      OnClick = Opozorilo1Click
    end
    object Potrdilo1: TMenuItem
      Caption = 'Potrdilo'
      Hint = 'Izpis potrdila - blagajni'#353'ki prejemek'
      OnClick = Potrdilo1Click
    end
    object Obvestilooplailu1: TMenuItem
      Caption = 'Obvestilo o pla'#269'ilu'
      OnClick = Obvestilooplailu1Click
    end
    object N1: TMenuItem
      Caption = '-'
    end
    object Polonica1: TMenuItem
      Caption = 'Polo'#382'nica - potrditev'
      OnClick = Polonica1Click
    end
    object Polonicaakajoi1: TMenuItem
      Caption = 'Polo'#382'nica - '#269'akajo'#269'i'
      OnClick = Polonicaakajoi1Click
    end
  end
  object sqlDokument: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select 0 as TIP_PLACILO_ID,'#39'----------'#39' as TIP_PLACILO from dual'
      'union'
      'select TIP_PLACILO_ID,TIP_PLACILO from PLACILO'
      'where ZAVEZANEC=1')
    Left = 918
    Top = 274
    object sqlDokumentTIP_PLACILO_ID: TFloatField
      FieldName = 'TIP_PLACILO_ID'
      Origin = 'PLACILO.TIP_PLACILO_ID'
    end
    object sqlDokumentTIP_PLACILO: TStringField
      FieldName = 'TIP_PLACILO'
      Origin = 'PLACILO.TIP_PLACILO'
    end
  end
  object sqlSubGost: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      
        'select GOST.NAZIV, GOST.SPOL, GOST.DAT_ROJSTVA, GOST.DRZAVA_ID, ' +
        'DRZAVA.OZNAKA, LPAD('#39' '#39',10) CRM,'
      
        '       SUBSTR(decode(GOST.STALNOST,1,null,decode(STATUS_GOSTA.NA' +
        'ZIV,'#39'Otrok'#39',null,STATUS_GOSTA.NAZIV)),1,8) as Status,'
      
        '       GOST.NAS_ULICA, GOST.NAS_POSTA, GOST.NAS_KRAJ, GOST.TEL, ' +
        'GOST.TEL_GSM, GOST.FAX, GOST.EMAIL,'
      
        '       GOST.GOST_ID, GOST.POPUST_ID, GOST.ODSTOTEK, SUBSTR(GOST.' +
        'OPOMBA,1,100) as OPOMBA,'
      '       GOST.PARTNER_ID, GOST.SPOROCILA, GOST.SPOROCILA_PREK,'
      
        '       case when STATUS_GOSTA.STATUS='#39'2'#39' then STATUS_GOSTA.STATU' +
        'S else '#39#39' end POZOR'
      'from GOST, DRZAVA, STATUS_GOSTA'
      'where GOST.STALNOST=STATUS_GOSTA.STATUS_GOSTA_ID'
      '  and GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID'
      '  and GOST.NAZIV like :Naz')
    Left = 1076
    Top = 324
    ParamData = <
      item
        Name = 'Naz'
        DataType = ftString
        ParamType = ptInput
        Value = #352'TANDEKER IGOR'
      end>
    object sqlSubGostNAZIV: TStringField
      DisplayWidth = 25
      FieldName = 'NAZIV'
      Origin = 'GOST.NAZIV'
      Size = 50
    end
    object sqlSubGostNAS_KRAJ: TStringField
      DisplayWidth = 16
      FieldName = 'NAS_KRAJ'
      Origin = 'GOST.NAS_KRAJ'
      Size = 30
    end
    object sqlSubGostNAS_ULICA: TStringField
      DisplayWidth = 20
      FieldName = 'NAS_ULICA'
      Origin = 'GOST.NAS_ULICA'
      Size = 30
    end
    object sqlSubGostDAT_ROJSTVA: TDateTimeField
      DisplayWidth = 10
      FieldName = 'DAT_ROJSTVA'
      Origin = 'GOST.DAT_ROJSTVA'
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
      Origin = 'DRZAVA.OZNAKA'
      Size = 5
    end
    object sqlSubGostTEL: TStringField
      DisplayWidth = 15
      FieldName = 'TEL'
      Origin = 'GOST.TEL'
      Size = 50
    end
    object sqlSubGostTEL_GSM: TStringField
      DisplayWidth = 100
      FieldName = 'TEL_GSM'
      Size = 100
    end
    object sqlSubGostEMAIL: TStringField
      DisplayWidth = 50
      FieldName = 'EMAIL'
      Origin = 'GOST.EMAIL'
      Size = 50
    end
    object sqlSubGostSPOL: TStringField
      DisplayWidth = 3
      FieldName = 'SPOL'
      Origin = 'GOST.SPOL'
      Visible = False
      Size = 1
    end
    object sqlSubGostNAS_POSTA: TStringField
      DisplayWidth = 8
      FieldName = 'NAS_POSTA'
      Origin = 'GOST.NAS_POSTA'
      Visible = False
      Size = 9
    end
    object sqlSubGostDRZAVA_ID: TFloatField
      DisplayWidth = 5
      FieldName = 'DRZAVA_ID'
      Origin = 'GOST.DRZAVA_ID'
      Visible = False
    end
    object sqlSubGostFAX: TStringField
      DisplayWidth = 50
      FieldName = 'FAX'
      Origin = 'GOST.FAX'
      Visible = False
      Size = 50
    end
    object sqlSubGostGOST_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'GOST_ID'
      Origin = 'GOST.GOST_ID'
      Visible = False
    end
    object sqlSubGostPOPUST_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'POPUST_ID'
      Origin = 'GOST.POPUST_ID'
      Visible = False
    end
    object sqlSubGostODSTOTEK: TFloatField
      DisplayWidth = 10
      FieldName = 'ODSTOTEK'
      Origin = 'GOST.ODSTOTEK'
      Visible = False
    end
    object sqlSubGostPARTNER_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'PARTNER_ID'
    end
    object sqlSubGostSPOROCILA: TStringField
      DisplayWidth = 1
      FieldName = 'SPOROCILA'
      Size = 1
    end
    object sqlSubGostSPOROCILA_PREK: TStringField
      DisplayWidth = 5
      FieldName = 'SPOROCILA_PREK'
      Size = 5
    end
    object sqlSubGostPOZOR: TStringField
      FieldName = 'POZOR'
      Origin = 'POZOR'
      Size = 1
    end
  end
  object dsDokument: TDataSource
    DataSet = sqlDokument
    Left = 688
    Top = 14
  end
  object wwDataSource1: TDataSource
    DataSet = sqlSubGost
    Left = 664
    Top = 120
  end
end
