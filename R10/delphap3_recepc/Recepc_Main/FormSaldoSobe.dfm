object frmPodatkiSobe: TfrmPodatkiSobe
  Left = 0
  Top = 0
  Caption = 'Podatki Sobe'
  ClientHeight = 876
  ClientWidth = 1288
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  KeyPreview = True
  Position = poDesigned
  WindowState = wsMaximized
  OnActivate = FormActivate
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  TextHeight = 13
  object Splitter1: TSplitter
    Left = 1271
    Top = 31
    Width = 5
    Height = 793
    Align = alRight
    ExplicitLeft = 1244
    ExplicitTop = 0
    ExplicitHeight = 787
  end
  object pnlOpomba: TPanel
    Left = 690
    Top = 200
    Width = 213
    Height = 113
    BevelWidth = 2
    Caption = 'pnlOpomba'
    TabOrder = 2
    Visible = False
    object Memo1: TMemo
      Left = 2
      Top = 25
      Width = 209
      Height = 86
      Align = alClient
      Lines.Strings = (
        'Memo1')
      ReadOnly = True
      ScrollBars = ssVertical
      TabOrder = 0
      OnEnter = Memo1Enter
      OnExit = Memo1Exit
    end
    object Panel13: TPanel
      Left = 2
      Top = 2
      Width = 209
      Height = 23
      Align = alTop
      BevelOuter = bvSpace
      Caption = 'OPOMBA IZ REZERVACIJE IN POGODBE'
      Color = 12477460
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clHighlightText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentBackground = False
      ParentFont = False
      TabOrder = 1
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 857
    Width = 1288
    Height = 19
    Panels = <>
  end
  object pnlFunkcijeSpodaj: TPanel
    Left = 0
    Top = 824
    Width = 1288
    Height = 33
    Align = alBottom
    TabOrder = 0
    object Label25: TLabel
      AlignWithMargins = True
      Left = 4
      Top = 7
      Width = 62
      Height = 22
      Margins.Top = 6
      Align = alLeft
      Caption = 'Po gostu'
      Color = clBtnFace
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clRed
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      ExplicitHeight = 16
    end
    object btnCancel: TButton
      Left = 1212
      Top = 1
      Width = 75
      Height = 31
      Align = alRight
      Caption = 'Zapri'
      ImageIndex = 4
      ImageMargins.Left = 3
      Images = frmStylesRcp.IkoneRcp
      ModalResult = 2
      TabOrder = 11
    end
    object btnOdjava: TButton
      Left = 69
      Top = 1
      Width = 100
      Height = 31
      Hint = 'Odjava gostov iz sobe'
      Align = alLeft
      Caption = 'Hotelski ra'#269'un'
      ImageIndex = 389
      ImageMargins.Left = 3
      Images = frmStylesRcp.IkoneRcp
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      OnClick = btnOdjavaClick
    end
    object btnProsti: TButton
      Left = 269
      Top = 1
      Width = 100
      Height = 31
      Hint = 'Prosti ra'#269'un po sobe (dodatne storitve)'
      Align = alLeft
      Caption = 'Prosti ra'#269'un'
      ImageIndex = 392
      ImageMargins.Left = 3
      Images = frmStylesRcp.IkoneRcp
      ParentShowHint = False
      ShowHint = True
      TabOrder = 2
      OnClick = btnProstiClick
    end
    object btnPosamStor: TButton
      Left = 369
      Top = 1
      Width = 100
      Height = 31
      Hint = 'Sestava ra'#269'una za posamezne dodatne storitve'
      Align = alLeft
      Caption = 'Posamezne stor.'
      ImageIndex = 393
      ImageMargins.Left = 3
      Images = frmStylesRcp.IkoneRcp
      ParentShowHint = False
      ShowHint = True
      TabOrder = 3
      OnClick = btnPosamStorClick
    end
    object btnOdjavaModul: TButton
      Left = 569
      Top = 1
      Width = 100
      Height = 31
      Hint = 'Vhod v modul odjava gosta'
      Align = alLeft
      Caption = 'Modul odjava'
      ImageIndex = 388
      ImageMargins.Left = 3
      Images = frmStylesRcp.IkoneRcp
      ParentShowHint = False
      ShowHint = True
      TabOrder = 5
      OnClick = btnOdjavaModulClick
    end
    object btnDeljeni: TButton
      Left = 169
      Top = 1
      Width = 100
      Height = 31
      Hint = 'Deljeni ra'#269'un in odjava gostov iz sobe'
      Align = alLeft
      Caption = 'Deljeni ra'#269'un'
      ImageIndex = 390
      ImageMargins.Left = 3
      Images = frmStylesRcp.IkoneRcp
      ParentShowHint = False
      ShowHint = True
      TabOrder = 1
      OnClick = btnDeljeniClick
    end
    object btnInfo: TButton
      Left = 469
      Top = 1
      Width = 100
      Height = 31
      Hint = 'Informativni ra'#269'un'
      Align = alLeft
      Caption = 'Info ra'#269'un'
      ImageIndex = 391
      ImageMargins.Left = 3
      Images = frmStylesRcp.IkoneRcp
      ParentShowHint = False
      ShowHint = True
      TabOrder = 4
      OnClick = btnInfoClick
    end
    object btnRacuniSobe: TButton
      Left = 849
      Top = 1
      Width = 90
      Height = 31
      Align = alLeft
      Caption = 'Pregled ra'#269'.'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ImageIndex = 396
      ImageMargins.Left = 3
      Images = frmStylesRcp.IkoneRcp
      ParentFont = False
      TabOrder = 8
      OnClick = btnRacuniSobeClick
    end
    object btnTiskaj: TButton
      Left = 759
      Top = 1
      Width = 90
      Height = 31
      Align = alLeft
      Caption = 'Tiskaj'
      ImageIndex = 271
      ImageMargins.Left = 3
      Images = frmStylesRcp.IkoneRcp
      TabOrder = 7
      OnClick = btnTiskajClick
    end
    object btnTiskajGosti: TButton
      Left = 669
      Top = 1
      Width = 90
      Height = 31
      Align = alLeft
      Caption = 'Gosti'
      ImageIndex = 271
      ImageMargins.Left = 3
      Images = frmStylesRcp.IkoneRcp
      TabOrder = 6
      OnClick = btnTiskajGostiClick
    end
    object btnVoucher: TButton
      Left = 1029
      Top = 1
      Width = 90
      Height = 31
      Align = alLeft
      Caption = 'VOUCHER'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ImageIndex = 397
      ImageMargins.Left = 3
      Images = frmStylesRcp.IkoneRcp
      ParentFont = False
      TabOrder = 10
      OnClick = btnVoucherClick
    end
    object btnKuponi: TButton
      Left = 939
      Top = 1
      Width = 90
      Height = 31
      Align = alLeft
      Caption = 'Kuponi'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 45056
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ImageIndex = 395
      ImageMargins.Left = 3
      Images = frmStylesRcp.IkoneRcp
      ParentFont = False
      TabOrder = 9
      OnClick = btnKuponiClick
    end
  end
  object ScrollBox1: TScrollBox
    Left = 0
    Top = 31
    Width = 1271
    Height = 793
    Align = alClient
    TabOrder = 3
    object pnlRekapitulacija: TPanel
      Left = 0
      Top = 726
      Width = 1267
      Height = 63
      Align = alBottom
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      object Panel_H: TPanel
        Left = 1
        Top = 1
        Width = 400
        Height = 61
        TabOrder = 0
        object Label18: TLabel
          Left = 5
          Top = 26
          Width = 106
          Height = 16
          Caption = 'HOTELSKI RA'#268'UN:'
        end
        object Label15: TLabel
          Left = 127
          Top = 8
          Width = 55
          Height = 16
          Caption = 'Kori'#353#269'eno'
        end
        object Label16: TLabel
          Left = 207
          Top = 8
          Width = 44
          Height = 16
          Caption = 'Pla'#269'ano'
        end
        object Label17: TLabel
          Left = 286
          Top = 8
          Width = 25
          Height = 16
          Caption = 'Dolg'
        end
        object edKoristi_H: TEdit
          Left = 127
          Top = 24
          Width = 73
          Height = 24
          TabStop = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          ReadOnly = True
          TabOrder = 0
          Text = '0'
        end
        object edPlaca_H: TEdit
          Left = 207
          Top = 24
          Width = 73
          Height = 24
          TabStop = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          ReadOnly = True
          TabOrder = 1
          Text = '0'
        end
        object edDolg_H: TEdit
          Left = 286
          Top = 24
          Width = 73
          Height = 24
          TabStop = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          ReadOnly = True
          TabOrder = 2
          Text = '0'
        end
      end
      object Panel_P: TPanel
        Left = 401
        Top = 1
        Width = 400
        Height = 61
        TabOrder = 1
        object Label19: TLabel
          Left = 6
          Top = 26
          Width = 93
          Height = 16
          Caption = 'PROSTI RA'#268'UN:'
        end
        object Label21: TLabel
          Left = 121
          Top = 8
          Width = 55
          Height = 16
          Caption = 'Kori'#353#269'eno'
        end
        object Label22: TLabel
          Left = 201
          Top = 8
          Width = 44
          Height = 16
          Caption = 'Pla'#269'ano'
        end
        object Label23: TLabel
          Left = 280
          Top = 8
          Width = 25
          Height = 16
          Caption = 'Dolg'
        end
        object edKoristi_P: TEdit
          Left = 121
          Top = 24
          Width = 73
          Height = 24
          TabStop = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          ReadOnly = True
          TabOrder = 0
          Text = '0'
        end
        object edPlaca_P: TEdit
          Left = 201
          Top = 24
          Width = 73
          Height = 24
          TabStop = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          ReadOnly = True
          TabOrder = 1
          Text = '0'
        end
        object edDolg_P: TEdit
          Left = 280
          Top = 24
          Width = 73
          Height = 24
          TabStop = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          ReadOnly = True
          TabOrder = 2
          Text = '0'
        end
      end
      object pnlBB: TPanel
        Left = 921
        Top = 1
        Width = 450
        Height = 61
        TabOrder = 2
        Visible = False
        object Label33: TLabel
          Left = 28
          Top = 26
          Width = 129
          Height = 16
          Caption = 'Informativni znesek BB'
        end
        object Label34: TLabel
          Left = 164
          Top = 8
          Width = 51
          Height = 16
          Caption = 'Vrednost'
        end
        object Label35: TLabel
          Left = 244
          Top = 8
          Width = 75
          Height = 16
          Caption = 'Odbiti popust'
        end
        object edVR_BB: TEdit
          Left = 164
          Top = 24
          Width = 73
          Height = 24
          TabStop = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          ReadOnly = True
          TabOrder = 0
          Text = '0'
        end
        object edN_VR_BB: TEdit
          Left = 243
          Top = 24
          Width = 73
          Height = 24
          TabStop = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          ReadOnly = True
          TabOrder = 1
          Text = '0'
        end
        object btnTB: TBitBtn
          Left = 325
          Top = 16
          Width = 120
          Height = 35
          Caption = 'Turisti'#269'ni boni'
          Glyph.Data = {
            F6060000424DF606000000000000360000002800000018000000180000000100
            180000000000C006000000000000000000000000000000000000F2F2F2F2F2F2
            F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2
            F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2
            F2F2BDBDBD999999999999999999999999999999999999999999999999999999
            9999999999999999999999999999999999999999999999999999999999999999
            99999999999999CECECEBDBDBD99999999999999999999999999999999999999
            9999999999999999999999999999999999999999999999999999999999999999
            999999999999999999999999999999CECECEBDBDBD999999D6D6D5FEFEFDFEFE
            FDFEFEFDFEFEFDFEFEFDFEFEFDFEFEFDFEFEFDFEFEFDFEFEFDFEFEFDFEFEFDFE
            FEFDFEFEFDFEFEFDFEFEFDFEFEFDFEFEFDC1C1C1999999CECECEBDBDBD999999
            D6D6D5FEFEFDFEFEFDFEFEFDFEFEFDFEFEFDFEFEFDFEFEFDFEFEFDFEFEFDFEFE
            FDFEFEFDFEFEFDFEFEFDFEFEFDFEFEFDFEFEFDFEFEFDFEFEFDC1C1C1999999CE
            CECEBDBDBD999999D6D6D5FEFEFDFEFEFDFEFEFDFEFEFDFEFEFDFEFEFDF1EDE0
            DAD0B0D3C7A1D3C7A1E6E0CAF9F8F3FEFEFDFEFEFDFEFEFDFEFEFDFEFEFDFEFE
            FDC1C1C1999999CECECEBDBDBD999999D6D6D5FEFEFDFEFEFDFEFEFDFEFEFDFD
            FDFBE3DCC4CDC296D5CBA7DCD4B6DCD4B6D5CBA7D2C69FECE8D8FEFEFDFEFEFD
            FEFEFDFEFEFDFEFEFDC1C1C1999999CECECEBDBDBD999999D6D6D5FEFEFDFEFE
            FDFEFEFDFEFEFDE2DBC1CDC296E5DEC8FAF9F5FEFEFDFEFEFDEDE8D8D4CAA5D6
            CDAAF1EEE1FEFEFDFEFEFDFEFEFDFEFEFDC1C1C1999999CECECEBDBDBD999999
            D6D6D5FEFEFDFEFEFDFEFEFDEEEADBD3C9A3C8BB8BCFC39ACEC298CBBF92CBBF
            92D0C49BC9BC8DC8BC8CE5DEC7FAF9F5FEFEFDFEFEFDFEFEFDC1C1C1999999CE
            CECEBDBDBD999999D6D6D5FEFEFDFEFEFDFEFEFDE0D9BDCBBF91D3C9A3D0C59D
            D1C69FD4C9A4D4C9A4CEC399D4CAA5CFC39AD1C59DEEEADCFEFEFDFEFEFDFEFE
            FDC1C1C1999999CECECEBDBDBD999999D6D6D5FEFEFDFEFEFDFAF9F5DCD3B4DC
            D3B5F6F3EBFEFEFDFEFEFDFEFEFDFEFEFDFEFEFDFEFEFDE9E4D1D1C69EE9E4D2
            FEFEFDFEFEFDFEFEFDC1C1C1999999CECECEBDBDBD999999D6D6D5FEFEFDFEFE
            FDF9F7F2DBD1B1C4B582E2DAC1FBFAF6FEFDFCFEFEFDFEFEFDFDFDFBECE8D7CD
            C196C7BA8AE9E4D1FEFDFCFEFEFDFEFEFDC1C1C1999999CECECEBDBDBD999999
            D6D6D5FEFEFDFEFEFDF9F7F2DBD1B1C4B582E2DAC1FBFAF6FEFDFCFEFEFDFEFE
            FDFDFDFBECE8D7CDC196C7BA8AE9E4D1FEFDFCFEFEFDFEFEFDC1C1C1999999CE
            CECEBDBDBD999999D6D6D5FEFEFDFEFEFDF1EEE2D6CDA9BDAD74C4B683CCC094
            E4DDC6EDE8D9EDE8D9DCD3B4C8BB8BB9A86BC1B27BE7E1CCFDFCFAFEFEFDFEFE
            FDC1C1C1999999CECECEBDBDBD999999D6D6D5FEFEFDFEFEFDEDE8D8D3C8A1BC
            AC72B4A261B4A261C5B785CABD8FCABD8FBBAA6FB5A363B4A362C1B27BE3DCC5
            FAF9F5FEFEFDFEFEFDC1C1C1999999CECECEBDBDBD999999D6D6D5FEFEFDFEFE
            FDECE7D6D0C59DBBAB70B4A261B4A261B4A261B5A363B5A363B4A362B4A261B4
            A261C1B37DE4DDC6FAF9F5FEFEFDFEFEFDC1C1C1999999CECECEBDBDBD999999
            D6D6D5FEFEFDFEFEFDECE7D6CDC095B9A86BB4A261B4A261C2B480C7B989C7B9
            89BAAA6EB4A261B4A261C1B37DE4DDC6FAF9F5FEFEFDFEFEFDC1C1C1999999CE
            CECEBDBDBD999999D6D6D5FEFEFDFEFEFDEDE8D8CBBE91B7A668B4A261B5A363
            B5A464B5A464B5A464B5A464B4A362B4A261C2B480E5DEC8FAF9F5FEFEFDFEFE
            FDC1C1C1999999CECECEBDBDBD999999D6D6D5FEFEFDFEFEFDEAE5D3C7B988B6
            A464B5A363CFC49BC6B887BBAB71BBAB71CEC298C2B37FB4A261B4A261DBD2B3
            FAF9F5FEFEFDFEFEFDC1C1C1999999CECECEBDBDBD999999D6D6D5FEFEFDFEFE
            FDFEFEFDF7F6F0E0D9BFCABD8FBDAD74B7A667B4A362B4A362B7A668BFB079D0
            C59DECE7D6FCFBF8FEFEFDFEFEFDFEFEFDC1C1C1999999CECECEBDBDBD999999
            D6D6D5FEFEFDFEFEFDFEFEFDF7F6F0E0D9BFCABD8FBDAD74B7A667B4A362B4A3
            62B7A668BFB079D0C59DECE7D6FCFBF8FEFEFDFEFEFDFEFEFDC1C1C1999999CE
            CECEBDBDBD999999D6D6D5FEFEFDFEFEFDFEFEFDFEFEFDFEFEFDFEFEFDFEFEFD
            FDFDFBFCFBF9FCFBF9FDFDFBFEFEFDFEFEFDFEFEFDFEFEFDFEFEFDFEFEFDFEFE
            FDC1C1C1999999CECECEBDBDBD99999999999999999999999999999999999999
            9999999999999999999999999999999999999999999999999999999999999999
            999999999999999999999999999999CECECEBDBDBD9999999999999999999999
            9999999999999999999999999999999999999999999999999999999999999999
            9999999999999999999999999999999999999999999999CECECE}
          TabOrder = 2
          TabStop = False
          OnClick = btnTBClick
        end
      end
      object BitBtn1: TBitBtn
        Left = 1185
        Top = 5
        Width = 90
        Height = 30
        Caption = 'TB'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        Glyph.Data = {
          76010000424D7601000000000000760000002800000020000000100000000100
          0400000000000001000000000000000000001000000010000000000000000000
          800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00303333333333
          333337F3333333333333303333333333333337F33FFFFF3FF3FF303300000300
          300337FF77777F77377330000BBB0333333337777F337F33333330330BB00333
          333337F373F773333333303330033333333337F3377333333333303333333333
          333337F33FFFFF3FF3FF303300000300300337FF77777F77377330000BBB0333
          333337777F337F33333330330BB00333333337F373F773333333303330033333
          333337F3377333333333303333333333333337FFFF3FF3FFF333000003003000
          333377777F77377733330BBB0333333333337F337F33333333330BB003333333
          333373F773333333333330033333333333333773333333333333}
        NumGlyphs = 2
        ParentFont = False
        TabOrder = 3
        Visible = False
        OnClick = BitBtn1Click
      end
      object pnlRez_KK: TPanel
        Left = 801
        Top = 1
        Width = 120
        Height = 61
        TabOrder = 4
        object btnRez_KK: TBitBtn
          Left = 5
          Top = 14
          Width = 108
          Height = 35
          Caption = 'Rezerv. KK'
          ImageIndex = 369
          Images = frmStylesRcp.IkoneRcp
          TabOrder = 0
          TabStop = False
          OnClick = btnRez_KKClick
        end
      end
    end
    object pnlGrdStoritve: TPanel
      Left = 0
      Top = 371
      Width = 1267
      Height = 355
      Align = alClient
      TabOrder = 1
      object grdStoritve1: TcxGrid
        Left = 1
        Top = 1
        Width = 1155
        Height = 353
        Align = alClient
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 1
        LookAndFeel.ScrollbarMode = sbmClassic
        object grdStoritve1_tv: TcxGridDBTableView
          OnDblClick = grdStoritve1_tvDblClick
          OnKeyDown = grdStoritve1_tvKeyDown
          Navigator.Buttons.CustomButtons = <>
          ScrollbarAnnotations.CustomAnnotations = <>
          OnCustomDrawCell = grdStoritve1_tvCustomDrawCell
          OnSelectionChanged = grdStoritve1_tvSelectionChanged
          DataController.DataSource = dsDodstor
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          OptionsBehavior.CellHints = True
          OptionsData.Deleting = False
          OptionsData.Editing = False
          OptionsData.Inserting = False
          OptionsSelection.CellSelect = False
          OptionsSelection.MultiSelect = True
          OptionsView.NoDataToDisplayInfoText = '<Nobena storitev ne obstaja>'
          OptionsView.ShowEditButtons = gsebAlways
          OptionsView.GroupByBox = False
          OptionsView.Indicator = True
          Styles.Inactive = styleCxGridStoritveSelectedInactive
          Styles.Selection = styleCxGridStoritveSelected
          object grdStoritve1_tvSTORITEV: TcxGridDBColumn
            DataBinding.FieldName = 'STORITEV'
            Width = 50
          end
          object grdStoritve1_tvNAZIV: TcxGridDBColumn
            DataBinding.FieldName = 'NAZIV'
          end
          object grdStoritve1_tvDATUM: TcxGridDBColumn
            DataBinding.FieldName = 'DATUM'
            PropertiesClassName = 'TcxLabelProperties'
            Width = 70
          end
          object grdStoritve1_tvDatumDo: TcxGridDBColumn
            DataBinding.FieldName = 'DatumDo'
            Width = 70
          end
          object grdStoritve1_tvKolicina: TcxGridDBColumn
            DataBinding.FieldName = 'Kolicina'
          end
          object grdStoritve1_tvCena: TcxGridDBColumn
            DataBinding.FieldName = 'Cena'
          end
          object grdStoritve1_tvZnesek: TcxGridDBColumn
            DataBinding.FieldName = 'Znesek'
          end
          object grdStoritve1_tvOZNAKA: TcxGridDBColumn
            DataBinding.FieldName = 'OZNAKA'
            Width = 44
          end
          object grdStoritve1_tvOBRACUN: TcxGridDBColumn
            DataBinding.FieldName = 'OBRACUN'
          end
          object grdStoritve1_tvImeGosta: TcxGridDBColumn
            DataBinding.FieldName = 'ImeGosta'
          end
          object grdStoritve1_tvObroki_ZKV: TcxGridDBColumn
            DataBinding.FieldName = 'Obroki_ZKV'
          end
          object grdStoritve1_tvOblika_stor: TcxGridDBColumn
            DataBinding.FieldName = 'Oblika_stor'
          end
          object grdStoritve1_tvCenik: TcxGridDBColumn
            DataBinding.FieldName = 'Cenik'
          end
          object grdStoritve1_tvOBRAT: TcxGridDBColumn
            DataBinding.FieldName = 'OBRAT'
          end
          object grdStoritve1_tvGastRac: TcxGridDBColumn
            DataBinding.FieldName = 'GastRac'
          end
          object grdStoritve1_tvOPOMBA: TcxGridDBColumn
            DataBinding.FieldName = 'OPOMBA'
            OnGetCellHint = grdStoritve1_tvOPOMBAGetCellHint
            Options.Editing = False
            Options.HorzSizing = False
            Width = 20
            IsCaptionAssigned = True
          end
          object grdStoritve1_tvPlacilo: TcxGridDBColumn
            DataBinding.FieldName = 'Placilo'
          end
          object grdStoritve1_tvVRSTA: TcxGridDBColumn
            DataBinding.FieldName = 'VRSTA'
          end
          object grdStoritve1_tvNAZIV_OSEBJE: TcxGridDBColumn
            DataBinding.FieldName = 'NAZIV_OSEBJE'
          end
          object grdStoritve1_tvAktivna: TcxGridDBColumn
            DataBinding.FieldName = 'Aktivna'
            Width = 49
          end
          object grdStoritve1_tvPREMESTITEV_ID: TcxGridDBColumn
            DataBinding.FieldName = 'PREMESTITEV_ID'
            Visible = False
          end
          object grdStoritve1_tvPRIJAVA_ID: TcxGridDBColumn
            DataBinding.FieldName = 'PRIJAVA_ID'
            Visible = False
          end
          object grdStoritve1_tvVRSTA_STORITVE: TcxGridDBColumn
            DataBinding.FieldName = 'VRSTA_STORITVE'
            Visible = False
          end
        end
        object grdStoritve1_lv: TcxGridLevel
          GridView = grdStoritve1_tv
        end
      end
      object Panel7: TPanel
        Left = 1156
        Top = 1
        Width = 110
        Height = 353
        Align = alRight
        BevelOuter = bvNone
        TabOrder = 0
        object gpGumbiStoritve: TGridPanel
          Left = 0
          Top = 0
          Width = 110
          Height = 351
          Align = alTop
          ColumnCollection = <
            item
              Value = 100.000000000000000000
            end>
          ControlCollection = <
            item
              Column = 0
              Control = btnSpremembeS
              Row = 0
            end
            item
              Column = 0
              Control = btnKljuc
              Row = 1
            end
            item
              Column = 0
              Control = btnNovaStor
              Row = 2
            end
            item
              Column = 0
              Control = btnSpremStor
              Row = 3
            end
            item
              Column = 0
              Control = btnBrisanjeStor
              Row = 4
            end
            item
              Column = 0
              Control = btnTelefon
              Row = 5
            end
            item
              Column = 0
              Control = btnPrenos
              Row = 6
            end
            item
              Column = 0
              Control = btnMiniBar
              Row = 7
            end
            item
              Column = 0
              Control = btnStornoS
              Row = 9
            end
            item
              Column = 0
              Control = btnZamenjaj
              Row = 8
            end
            item
              Column = 0
              Control = btnRampe
              Row = 10
            end
            item
              Column = 0
              Control = btnObroki
              Row = 11
            end>
          RowCollection = <
            item
              Value = 9.814929621333382000
            end
            item
              Value = 9.613041530004930000
            end
            item
              Value = 9.415306661710410000
            end
            item
              Value = 9.221637970228736000
            end
            item
              Value = 9.031951659334711000
            end
            item
              Value = 8.846166355008256000
            end
            item
              Value = 8.664202493603131000
            end
            item
              Value = 9.986360197672768000
            end
            item
              Value = 8.311427836524404000
            end
            item
              Value = 8.140464606942510000
            end
            item
              Value = 8.954511067636762000
            end
            item
              SizeStyle = ssAuto
            end>
          TabOrder = 0
          object btnSpremembeS: TButton
            Left = 1
            Top = 1
            Width = 108
            Height = 32
            Align = alClient
            Caption = 'SPREMEMBE   '
            ImageIndex = 137
            ImageMargins.Left = 3
            Images = frmStylesRcp.IkoneRcp
            TabOrder = 0
            TabStop = False
            Visible = False
            OnClick = btnSpremembeSClick
          end
          object btnKljuc: TSpeedButton
            Left = 1
            Top = 33
            Width = 108
            Height = 31
            Hint = 'Izdelana klju'#269'ev sobe'
            Align = alClient
            Caption = 'Klju'#269'i sobe       '
            ImageIndex = 401
            Images = frmStylesRcp.IkoneRcp
            NumGlyphs = 2
            ParentShowHint = False
            ShowHint = True
            OnClick = btnKljucClick
            ExplicitTop = 36
            ExplicitWidth = 96
            ExplicitHeight = 29
          end
          object btnNovaStor: TButton
            Left = 1
            Top = 64
            Width = 108
            Height = 30
            Align = alClient
            Caption = 'Nova storitev    '
            ImageIndex = 0
            ImageMargins.Left = 3
            Images = frmStylesRcp.IkoneRcp
            TabOrder = 1
            TabStop = False
            OnClick = btnNovaStorClick
          end
          object btnSpremStor: TButton
            Left = 1
            Top = 94
            Width = 108
            Height = 30
            Align = alClient
            Caption = 'Na'#269'in obra'#269'una'
            ImageIndex = 191
            ImageMargins.Left = 3
            Images = frmStylesRcp.IkoneRcp
            TabOrder = 2
            TabStop = False
            OnClick = btnSpremStorClick
          end
          object btnBrisanjeStor: TButton
            Left = 1
            Top = 124
            Width = 108
            Height = 30
            Align = alClient
            Caption = 'Brisanje storitve'
            ImageIndex = 10
            ImageMargins.Left = 3
            Images = frmStylesRcp.IkoneRcp
            TabOrder = 3
            TabStop = False
            OnClick = btnBrisanjeStorClick
          end
          object btnTelefon: TButton
            Left = 1
            Top = 154
            Width = 108
            Height = 28
            Align = alClient
            Caption = 'Telefon            '
            ImageIndex = 399
            ImageMargins.Left = 3
            Images = frmStylesRcp.IkoneRcp
            TabOrder = 4
            TabStop = False
            OnClick = btnTelefonClick
          end
          object btnPrenos: TButton
            Left = 1
            Top = 182
            Width = 108
            Height = 28
            Align = alClient
            Caption = 'Prenos storitve'
            ImageIndex = 394
            ImageMargins.Left = 3
            Images = frmStylesRcp.IkoneRcp
            TabOrder = 5
            TabStop = False
            OnClick = btnPrenosClick
          end
          object btnMiniBar: TButton
            Left = 1
            Top = 210
            Width = 108
            Height = 33
            Align = alClient
            Caption = 'Mini bar           '
            ImageIndex = 398
            ImageMargins.Left = 3
            Images = frmStylesRcp.IkoneRcp
            TabOrder = 6
            TabStop = False
            OnClick = btnMiniBarClick
          end
          object btnStornoS: TButton
            Left = 1
            Top = 270
            Width = 108
            Height = 26
            Hint = 'Storniranje operacije '#39'Odjava gosta in prenos stro'#353'kov'#39
            Align = alClient
            Caption = 'STORNO        '
            ImageIndex = 364
            ImageMargins.Left = 3
            Images = frmStylesRcp.IkoneRcp
            ParentShowHint = False
            ShowHint = True
            TabOrder = 8
            TabStop = False
            OnClick = btnStornoSClick
          end
          object btnZamenjaj: TButton
            Left = 1
            Top = 243
            Width = 108
            Height = 27
            Align = alClient
            Caption = 'Obra'#269'un skupine'
            ImageIndex = 191
            ImageMargins.Left = 3
            Images = frmStylesRcp.IkoneRcp
            TabOrder = 7
            TabStop = False
            Visible = False
            OnClick = btnZamenjajClick
          end
          object btnRampe: TButton
            Left = 1
            Top = 296
            Width = 108
            Height = 29
            Align = alClient
            Anchors = []
            Caption = 'Palisada         '
            ImageIndex = 384
            ImageMargins.Left = 3
            Images = frmStylesRcp.IkoneRcp
            TabOrder = 9
            TabStop = False
            OnClick = btnRampeClick
          end
          object btnObroki: TButton
            Left = 1
            Top = 325
            Width = 108
            Height = 25
            Align = alClient
            Anchors = []
            Caption = 'Obroki            '
            ImageIndex = 375
            ImageMargins.Left = 3
            Images = frmStylesRcp.IkoneRcp
            TabOrder = 10
            TabStop = False
            OnClick = btnObrokiClick
          end
        end
      end
    end
    object pnlKriterijS: TPanel
      Left = 0
      Top = 343
      Width = 1267
      Height = 28
      Align = alTop
      BevelOuter = bvNone
      TabOrder = 2
      object pnlStoritve: TPanel
        Left = 0
        Top = 0
        Width = 576
        Height = 28
        Align = alLeft
        TabOrder = 0
        object Label3: TLabel
          Left = 5
          Top = 7
          Width = 89
          Height = 13
          Caption = 'Prika'#382'i storitve:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object cbHotel: TCheckBox
          Left = 100
          Top = 5
          Width = 81
          Height = 17
          Caption = 'HOTELSKE'
          Checked = True
          State = cbChecked
          TabOrder = 0
          OnClick = cbHotelClick
        end
        object cbDodatne: TCheckBox
          Left = 187
          Top = 5
          Width = 81
          Height = 17
          Caption = 'DODATNE'
          Checked = True
          State = cbChecked
          TabOrder = 1
          OnClick = cbDodatneClick
        end
        object cbHotRac: TCheckBox
          Left = 361
          Top = 5
          Width = 100
          Height = 17
          Caption = 'HOTELSKI RA'#268'.'
          Checked = True
          State = cbChecked
          TabOrder = 3
          OnClick = cbHotRacClick
        end
        object cbProstRac: TCheckBox
          Left = 467
          Top = 5
          Width = 90
          Height = 17
          Caption = 'PROSTI RA'#268'.'
          Checked = True
          State = cbChecked
          TabOrder = 4
          OnClick = cbProstRacClick
        end
        object cbPaketne: TCheckBox
          Left = 274
          Top = 5
          Width = 81
          Height = 17
          Caption = 'PAKETNE'
          Checked = True
          State = cbChecked
          TabOrder = 2
          OnClick = cbPaketneClick
        end
      end
      object pnlStoritveZaGoste: TPanel
        Left = 576
        Top = 0
        Width = 691
        Height = 28
        Align = alClient
        TabOrder = 1
        object Label7: TLabel
          Left = 6
          Top = 7
          Width = 106
          Height = 13
          Caption = 'Prika'#382'i storitve za:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label12: TLabel
          Left = 229
          Top = 7
          Width = 43
          Height = 13
          Caption = 'Prika'#382'i:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object cbVsiGosti: TCheckBox
          Left = 118
          Top = 5
          Width = 81
          Height = 17
          Caption = 'VSE GOSTE'
          Checked = True
          State = cbChecked
          TabOrder = 0
          OnClick = cbVsiGostiClick
        end
        object cbImeGosta: TCheckBox
          Left = 278
          Top = 5
          Width = 81
          Height = 17
          Caption = 'IME GOSTA'
          TabOrder = 1
          OnClick = cbImeGostaClick
        end
        object cbPoDnevih: TCheckBox
          Left = 372
          Top = 5
          Width = 81
          Height = 17
          Caption = 'PO DNEVIH'
          TabOrder = 2
          OnClick = cbPoDnevihClick
        end
        object cbMultiSelect: TCheckBox
          Left = 604
          Top = 5
          Width = 89
          Height = 17
          Alignment = taLeftJustify
          Caption = 'Izbira ve'#269' vrstic'
          TabOrder = 3
          Visible = False
          OnClick = cbMultiSelectClick
        end
      end
    end
    object pnlPodatki: TPanel
      Left = 0
      Top = 121
      Width = 1267
      Height = 222
      Align = alTop
      BevelOuter = bvNone
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 3
      object pnlPZ: TPanel
        Left = 1111
        Top = 0
        Width = 156
        Height = 222
        Align = alRight
        BevelOuter = bvNone
        TabOrder = 0
        object lbl_R: TLabel
          Left = 4
          Top = 8
          Width = 57
          Height = 16
          Caption = 'PZ status:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clGreen
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object lbl_R_vr: TLabel
          Left = 4
          Top = 25
          Width = 18
          Height = 16
          Caption = '---'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clGreen
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object lbl_K: TLabel
          Left = 4
          Top = 48
          Width = 82
          Height = 16
          Caption = 'Stanje kapljic:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clGreen
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object lbl_K_vr: TLabel
          Left = 4
          Top = 65
          Width = 18
          Height = 16
          Caption = '---'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clGreen
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label37: TLabel
          Left = 3
          Top = 87
          Width = 51
          Height = 16
          Caption = 'Brisanje:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clGreen
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object lbl_B_date: TLabel
          Left = 3
          Top = 104
          Width = 18
          Height = 16
          Caption = '---'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clGreen
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
      end
      object pnlRez: TPanel
        Left = 880
        Top = 0
        Width = 238
        Height = 222
        Align = alLeft
        BevelInner = bvRaised
        BevelOuter = bvNone
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 1
        object pnlRezPodatki: TPanel
          Left = 1
          Top = 1
          Width = 236
          Height = 220
          Align = alClient
          BevelOuter = bvNone
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 0
          object Label28: TLabel
            Left = 5
            Top = 4
            Width = 75
            Height = 16
            Caption = 'Rezervacija :'
          end
          object lblRezOdDo: TLabel
            Left = 90
            Top = 4
            Width = 15
            Height = 16
            Caption = '---'
          end
          object Label29: TLabel
            Left = 5
            Top = 24
            Width = 79
            Height = 16
            Caption = 'Tip prostora :'
          end
          object lblRezTP: TLabel
            Left = 90
            Top = 24
            Width = 15
            Height = 16
            Caption = '---'
          end
          object Label30: TLabel
            Left = 5
            Top = 46
            Width = 71
            Height = 16
            Caption = #352'tevilo sob :'
          end
          object lblRezSob: TLabel
            Left = 90
            Top = 46
            Width = 15
            Height = 16
            Caption = '---'
          end
          object Label31: TLabel
            Left = 5
            Top = 68
            Width = 53
            Height = 16
            Caption = 'Storitev :'
          end
          object lblRezStor: TLabel
            Left = 90
            Top = 68
            Width = 15
            Height = 16
            Caption = '---'
          end
          object Label32: TLabel
            Left = 120
            Top = 46
            Width = 38
            Height = 16
            Caption = 'Oseb :'
          end
          object lblRezOseb: TLabel
            Left = 164
            Top = 46
            Width = 15
            Height = 16
            Caption = '---'
          end
          object btnSpreminjanjeDolocila: TcxButton
            AlignWithMargins = True
            Left = 3
            Top = 189
            Width = 230
            Height = 28
            Align = alBottom
            Caption = 'Vsebina dol.'
            OptionsImage.ImageIndex = 21
            OptionsImage.Images = frmStylesRcp.IkoneRcp
            SpeedButtonOptions.CanBeFocused = False
            TabOrder = 1
            OnClick = btnSpreminjanjeDolocilaClick
          end
          object btnSpreminjanjeR: TcxButton
            AlignWithMargins = True
            Left = 3
            Top = 158
            Width = 230
            Height = 28
            Margins.Bottom = 0
            Align = alBottom
            Caption = 'Vsebina rez.'
            OptionsImage.ImageIndex = 21
            OptionsImage.Images = frmStylesRcp.IkoneRcp
            SpeedButtonOptions.CanBeFocused = False
            TabOrder = 0
            OnClick = btnSpreminjanjeRClick
          end
        end
      end
      object pnlPodatkiGosta: TPanel
        Left = 0
        Top = 0
        Width = 880
        Height = 222
        Align = alLeft
        TabOrder = 2
        object DBText3: TDBText
          Left = 505
          Top = 58
          Width = 333
          Height = 17
          DataField = 'Veza'
          DataSource = dsGosti
        end
        object DBText4: TDBText
          Left = 287
          Top = 197
          Width = 367
          Height = 17
          DataField = 'NAZIV'
          DataSource = dsGosti
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label10: TLabel
          Left = 5
          Top = 34
          Width = 56
          Height = 16
          Caption = 'Skupina:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tagoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label11: TLabel
          Left = 5
          Top = 62
          Width = 62
          Height = 16
          Caption = 'Tip gosta:'
          FocusControl = TIP_GOST_ID
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tagoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label13: TLabel
          Left = 505
          Top = 5
          Width = 64
          Height = 16
          Caption = 'Dokument:'
          FocusControl = DBEdit5
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object Label14: TLabel
          Left = 506
          Top = 32
          Width = 39
          Height = 16
          Caption = 'Avans:'
          FocusControl = DBEdit6
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label20: TLabel
          Left = 505
          Top = 87
          Width = 46
          Height = 16
          Caption = 'Zaseda:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label27: TLabel
          Left = 5
          Top = 87
          Width = 82
          Height = 16
          Caption = 'Tip program:'
          FocusControl = TIP_PROGRAM_ID
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tagoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label36: TLabel
          Left = 6
          Top = 194
          Width = 55
          Height = 16
          Caption = 'Garancija'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tagoma'
          Font.Style = []
          ParentFont = False
        end
        object Label5: TLabel
          Left = 273
          Top = 143
          Width = 46
          Height = 16
          Caption = 'Odhod:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tagoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label6: TLabel
          Left = 5
          Top = 170
          Width = 53
          Height = 16
          Caption = 'Opomba:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tagoma'
          Font.Style = []
          ParentFont = False
        end
        object Label8: TLabel
          Left = 5
          Top = 6
          Width = 79
          Height = 16
          Caption = 'Rezervacije:'
          FocusControl = REZERVACIJA_ID
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tagoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label9: TLabel
          Left = 178
          Top = 6
          Width = 56
          Height = 16
          Caption = 'Dolo'#269'ilo:'
          FocusControl = POSTAVKA_ID
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tagoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object prihodOd: TLabel
          Left = 5
          Top = 143
          Width = 46
          Height = 16
          Caption = 'Prihod:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tagoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label38: TLabel
          Left = 5
          Top = 115
          Width = 77
          Height = 16
          Caption = 'Prod. kanal:'
          FocusControl = TIP_PK_ID
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tagoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object ALI_ZASEDA_LEZ: TwwDBComboBox
          Left = 572
          Top = 84
          Width = 120
          Height = 24
          TabStop = False
          ShowButton = True
          Style = csDropDownList
          MapList = True
          AllowClearKey = False
          DataField = 'ALI_ZASEDA_LEZ'
          DataSource = dsGosti
          DropDownCount = 2
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ItemHeight = 0
          Items.Strings = (
            'Sobo'#9'N'
            'Le'#382'i'#353#269'e'#9'D')
          ParentFont = False
          ReadOnly = True
          Sorted = False
          TabOrder = 10
          UnboundDataType = wwDefault
        end
        object DAT_ODH: TDBEdit
          Left = 327
          Top = 140
          Width = 74
          Height = 24
          TabStop = False
          AutoSelect = False
          DataField = 'ODHOD'
          DataSource = dsGosti
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 18
        end
        object DAT_PRI: TDBEdit
          Left = 98
          Top = 140
          Width = 74
          Height = 24
          TabStop = False
          AutoSelect = False
          DataField = 'PRIHOD'
          DataSource = dsGosti
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 16
        end
        object DBEdit1: TDBEdit
          Left = 176
          Top = 31
          Width = 319
          Height = 24
          TabStop = False
          DataField = 'SKUPINA'
          DataSource = dsGosti
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          ReadOnly = True
          TabOrder = 7
        end
        object DBEdit3: TDBEdit
          Left = 176
          Top = 58
          Width = 319
          Height = 24
          TabStop = False
          DataField = 'TIPGOSTA'
          DataSource = dsGosti
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          ReadOnly = True
          TabOrder = 9
        end
        object DBEdit5: TDBEdit
          Left = 572
          Top = 3
          Width = 270
          Height = 24
          TabStop = False
          DataField = 'Placilo'
          DataSource = dsGosti
          TabOrder = 1
        end
        object DBEdit6: TDBEdit
          Left = 572
          Top = 30
          Width = 270
          Height = 24
          DataField = 'Avans'
          DataSource = dsGosti
          TabOrder = 5
        end
        object DBEdit8: TDBEdit
          Left = 176
          Top = 85
          Width = 319
          Height = 24
          TabStop = False
          DataField = 'TIPPROGRAMA'
          DataSource = dsGosti
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          ReadOnly = True
          TabOrder = 12
        end
        object DBLookupComboBox1: TDBLookupComboBox
          Left = 98
          Top = 4
          Width = 180
          Height = 24
          DataField = 'PLACILO_ID'
          DataSource = dsGosti
          KeyField = 'TIP_PLACILO_ID'
          ListField = 'TIP_PLACILO'
          ListSource = dmPrijave.dsDokument
          TabOrder = 2
        end
        object POSTAVKA_ID: TDBEdit
          Left = 245
          Top = 4
          Width = 74
          Height = 24
          TabStop = False
          DataField = 'POSTAVKA_ID'
          DataSource = dsGosti
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          ReadOnly = True
          TabOrder = 4
        end
        object REZERVACIJA_ID: TDBEdit
          Left = 98
          Top = 4
          Width = 74
          Height = 24
          TabStop = False
          DataField = 'REZERVACIJA_ID'
          DataSource = dsGosti
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          ReadOnly = True
          TabOrder = 3
        end
        object SKUPINA_ID: TDBEdit
          Left = 98
          Top = 31
          Width = 74
          Height = 24
          TabStop = False
          DataField = 'SKUPINA_ID'
          DataSource = dsGosti
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          ReadOnly = True
          TabOrder = 6
          OnKeyDown = SKUPINA_IDKeyDown
        end
        object TIP_GOST_ID: TDBEdit
          Left = 98
          Top = 58
          Width = 74
          Height = 24
          DataField = 'TIP_GOST_ID'
          DataSource = dsGosti
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          ReadOnly = True
          TabOrder = 8
          OnKeyDown = TIP_GOST_IDKeyDown
        end
        object TIP_OBROK_O: TwwDBComboBox
          Left = 405
          Top = 140
          Width = 90
          Height = 24
          ShowButton = True
          Style = csDropDownList
          MapList = True
          AllowClearKey = False
          DataField = 'TIP_OBROK_O'
          DataSource = dsGosti
          DropDownCount = 4
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ItemHeight = 0
          Items.Strings = (
            'No'#269'itev'#9'N'
            'Zajtrk'#9'Z'
            'Kosilo'#9'K'
            'Ve'#269'erja'#9'V')
          ParentFont = False
          ReadOnly = True
          Sorted = False
          TabOrder = 19
          UnboundDataType = wwDefault
        end
        object TIP_OBROK_P: TwwDBComboBox
          Left = 176
          Top = 140
          Width = 90
          Height = 24
          ShowButton = True
          Style = csDropDownList
          MapList = True
          AllowClearKey = False
          DataField = 'TIP_OBROK_P'
          DataSource = dsGosti
          DropDownCount = 4
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ItemHeight = 0
          Items.Strings = (
            'No'#269'itev'#9'N'
            'Zajtrk'#9'Z'
            'Kosilo'#9'K'
            'Ve'#269'erja'#9'V')
          ParentFont = False
          ReadOnly = True
          Sorted = False
          TabOrder = 17
          UnboundDataType = wwDefault
        end
        object TIP_PROGRAM_ID: TDBEdit
          Left = 98
          Top = 85
          Width = 74
          Height = 24
          DataField = 'TIP_PROGRAM_ID'
          DataSource = dsGosti
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          ReadOnly = True
          TabOrder = 11
          OnKeyDown = TIP_PROGRAM_IDKeyDown
        end
        object pnlBonus: TPanel
          Left = 501
          Top = 110
          Width = 344
          Height = 28
          TabOrder = 13
          object Label24: TLabel
            Left = 4
            Top = 5
            Width = 62
            Height = 16
            Caption = 'Posrednik:'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tagoma'
            Font.Style = []
            ParentFont = False
          end
          object edPosrednik: TEdit
            Left = 72
            Top = 2
            Width = 270
            Height = 24
            Hint = 'Izbira posrednika:  ( F2 - seznam gostov;   F4 - podatki gosta )'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            ParentShowHint = False
            ReadOnly = True
            ShowHint = True
            TabOrder = 0
            OnKeyDown = edPosrednikKeyDown
          end
        end
        object pnlDokument: TPanel
          Left = 500
          Top = 3
          Width = 344
          Height = 25
          Caption = 'pnlDokument'
          TabOrder = 0
          object Label26: TLabel
            Left = 4
            Top = 6
            Width = 63
            Height = 16
            Caption = 'Dokument:'
            FocusControl = DBEdit5
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tagoma'
            Font.Style = []
            ParentFont = False
          end
          object edDokument: TEdit
            Left = 72
            Top = 2
            Width = 270
            Height = 21
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            ParentShowHint = False
            ReadOnly = True
            ShowHint = True
            TabOrder = 0
            OnKeyDown = edDokumentKeyDown
          end
        end
        object pnlOpomba1: TPanel
          Left = 98
          Top = 167
          Width = 747
          Height = 24
          BevelOuter = bvNone
          TabOrder = 20
          object btnOpomba1: TButton
            Left = 722
            Top = 0
            Width = 25
            Height = 24
            Hint = 'Opomba iz rezervacije in pogodbe'
            Margins.Right = 5
            Align = alRight
            ImageIndex = 123
            Images = frmStylesRcp.IkoneRcp
            ParentShowHint = False
            ShowHint = True
            TabOrder = 1
            OnClick = btnOpomba1Click
          end
          object edOpomba: TEdit
            Left = 0
            Top = 0
            Width = 722
            Height = 24
            Margins.Right = 5
            TabStop = False
            Align = alClient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            MaxLength = 255
            ParentFont = False
            ParentShowHint = False
            ShowHint = True
            TabOrder = 0
            OnExit = edOpombaExit
            ExplicitHeight = 21
          end
        end
        object TIP_PK_ID: TDBEdit
          Left = 98
          Top = 113
          Width = 74
          Height = 24
          DataField = 'TIP_PK_ID'
          DataSource = dsGosti
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          ReadOnly = True
          TabOrder = 14
          OnKeyDown = TIP_PK_IDKeyDown
        end
        object DBEdit7: TDBEdit
          Left = 176
          Top = 113
          Width = 319
          Height = 24
          TabStop = False
          DataField = 'TIP_PK'
          DataSource = dsGosti
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          ReadOnly = True
          TabOrder = 15
        end
      end
    end
    object pnlGosti: TPanel
      Left = 0
      Top = 0
      Width = 1267
      Height = 121
      Align = alTop
      BevelOuter = bvNone
      TabOrder = 4
      object grdGosti1: TcxGrid
        Left = 0
        Top = 0
        Width = 1157
        Height = 121
        Align = alClient
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        TabOrder = 1
        LookAndFeel.ScrollbarMode = sbmClassic
        object grdGosti1_tv: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          ScrollbarAnnotations.CustomAnnotations = <>
          OnCellClick = grdGosti1_tvCellClick
          OnCustomDrawCell = grdGosti1_tvCustomDrawCell
          OnFocusedRecordChanged = grdGosti1_tvFocusedRecordChanged
          OnSelectionChanged = grdGosti1_tvSelectionChanged
          DataController.DataSource = dsGosti
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          OptionsBehavior.CellHints = True
          OptionsData.Deleting = False
          OptionsData.Editing = False
          OptionsData.Inserting = False
          OptionsSelection.CellSelect = False
          OptionsView.NoDataToDisplayInfoText = '<Noben gost v tej sobi ne obstaja>'
          OptionsView.ShowEditButtons = gsebAlways
          OptionsView.ColumnAutoWidth = True
          OptionsView.GroupByBox = False
          OptionsView.Indicator = True
          Styles.Inactive = styleCxGridGostSelectedInactive
          Styles.Selection = styleCxGridGostSelected
          object grdGosti1_tvIMEGOSTA: TcxGridDBColumn
            DataBinding.FieldName = 'IMEGOSTA'
            Options.AutoWidthSizable = False
          end
          object grdGosti1_tvDRZAVA: TcxGridDBColumn
            DataBinding.FieldName = 'DRZAVA'
            Options.AutoWidthSizable = False
            Width = 52
          end
          object grdGosti1_tvCRM: TcxGridDBColumn
            DataBinding.FieldName = 'CRM'
            Options.AutoWidthSizable = False
          end
          object grdGosti1_tvSTATUS: TcxGridDBColumn
            DataBinding.FieldName = 'STATUS'
            Options.AutoWidthSizable = False
          end
          object grdGosti1_tvSTAROST: TcxGridDBColumn
            DataBinding.FieldName = 'STAROST'
            Options.AutoWidthSizable = False
            Width = 89
          end
          object grdGosti1_tvOPOMBAGOSTA: TcxGridDBColumn
            DataBinding.FieldName = 'OPOMBAGOSTA'
            Width = 855
          end
          object grdGosti1_tvPRIJAVA: TcxGridDBColumn
            DataBinding.FieldName = 'PRIJAVA'
            Options.AutoWidthSizable = False
          end
          object grdGosti1_tvGOST: TcxGridDBColumn
            DataBinding.FieldName = 'GOST'
            Options.AutoWidthSizable = False
          end
          object grdGosti1_tvPRIJAVLJEN: TcxGridDBColumn
            DataBinding.FieldName = 'PRIJAVLJEN'
            Visible = False
          end
        end
        object grdGosti1_lv: TcxGridLevel
          GridView = grdGosti1_tv
        end
      end
      object pnlGosti1: TPanel
        Left = 1157
        Top = 0
        Width = 110
        Height = 121
        Align = alRight
        TabOrder = 0
        object btnCNS: TSpeedButton
          AlignWithMargins = True
          Left = 2
          Top = 126
          Width = 106
          Height = 24
          Margins.Left = 1
          Margins.Top = 1
          Margins.Right = 1
          Margins.Bottom = 1
          Align = alTop
          Caption = 'C N S           '
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          Glyph.Data = {
            F6000000424DF600000000000000760000002800000010000000100000000100
            0400000000008000000000000000000000001000000010000000000000000000
            800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
            FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00555555000555
            55555555008880055555555088CCC880555555508C888C8055555508CCCCCCC8
            05555508CECCCCC805555508CEECCCC8055555508C444C805555555088FFF880
            5555555508FFF80555555555508F805555555555508F805555555555508F8055
            55555555508F8055555555550888880555555555500000555555}
          ParentFont = False
          OnClick = btnCNSClick
        end
        object btnVsebinaGosta: TButton
          AlignWithMargins = True
          Left = 2
          Top = 48
          Width = 106
          Height = 24
          Margins.Left = 1
          Margins.Top = 1
          Margins.Right = 1
          Margins.Bottom = 1
          Align = alTop
          Caption = 'Vsebina gosta'
          ImageIndex = 385
          ImageMargins.Left = 3
          Images = frmStylesRcp.IkoneRcp
          TabOrder = 1
          TabStop = False
          OnClick = btnVsebinaGostaClick
        end
        object btnPodatGosta: TButton
          AlignWithMargins = True
          Left = 2
          Top = 22
          Width = 106
          Height = 24
          Margins.Left = 1
          Margins.Top = 1
          Margins.Right = 1
          Margins.Bottom = 1
          Align = alTop
          Caption = 'Podatki gosta'
          ImageIndex = 386
          ImageMargins.Left = 3
          Images = frmStylesRcp.IkoneRcp
          TabOrder = 0
          TabStop = False
          OnClick = btnPodatGostaClick
        end
        object btnPayTV: TButton
          AlignWithMargins = True
          Left = 2
          Top = 100
          Width = 106
          Height = 24
          Margins.Left = 1
          Margins.Top = 1
          Margins.Right = 1
          Margins.Bottom = 1
          Align = alTop
          Caption = 'Pay TV         '
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ImageIndex = 382
          ImageMargins.Left = 3
          Images = frmStylesRcp.IkoneRcp
          ParentFont = False
          TabOrder = 2
          TabStop = False
          OnClick = btnPayTVClick
        end
        object pnlGosti2: TPanel
          Left = 1
          Top = 1
          Width = 108
          Height = 20
          Align = alTop
          BevelOuter = bvNone
          TabOrder = 3
          object SumSob: TLabel
            Left = 61
            Top = 2
            Width = 40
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
          object Label2: TLabel
            Left = 4
            Top = 2
            Width = 51
            Height = 13
            Caption = #352't. gostov:'
          end
        end
        object btnIdent: TButton
          AlignWithMargins = True
          Left = 2
          Top = 74
          Width = 106
          Height = 24
          Hint = 'Potrdi identifikacijo gosta'
          Margins.Left = 1
          Margins.Top = 1
          Margins.Right = 1
          Margins.Bottom = 1
          Align = alTop
          Caption = 'Identifikacija'
          ImageIndex = 385
          ImageMargins.Left = 3
          Images = frmStylesRcp.IkoneRcp
          ParentShowHint = False
          ShowHint = True
          TabOrder = 4
          TabStop = False
          OnClick = btnIdentClick
        end
      end
    end
  end
  object pnlGlava: TPanel
    Left = 0
    Top = 0
    Width = 1288
    Height = 31
    Align = alTop
    Color = 12477460
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWhite
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentBackground = False
    ParentFont = False
    TabOrder = 4
    object Label1: TLabel
      Left = 4
      Top = 6
      Width = 37
      Height = 16
      Caption = 'SOBA:'
    end
    object Label4: TLabel
      Left = 110
      Top = 6
      Width = 71
      Height = 16
      Caption = 'IME GOSTA:'
    end
    object dbOpomba: TDBText
      Left = 459
      Top = 6
      Width = 451
      Height = 24
      DataField = 'OPOMBAGOSTA'
      DataSource = dsGosti
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object dbSoba: TDBText
      Left = 45
      Top = 6
      Width = 62
      Height = 24
      DataField = 'SOBA'
      DataSource = dsGosti
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object btnBlokadaGis: TSpeedButton
      Left = 477
      Top = 1
      Width = 150
      Height = 29
      Hint = 'Preklop blokade sobe za gostinsko blagajno'
      Align = alRight
      AllowAllUp = True
      GroupIndex = 1
      Caption = 'Blokiraj GIS'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      Glyph.Data = {
        36040000424D3604000000000000360000002800000010000000100000000100
        2000000000000004000000000000000000000000000000000000000000000000
        00000000000000000000402D1AA4765331EF765331EF835D36F86B4F50F44F41
        88F8423BA4FB27289BC71D1E74930B0B29340000000000000000000000000000
        00000000000000000000000000000000000000000000503F69EA2D2DB4E81213
        47590404111504041115121245572C2DB3E21616546A00000000000000000000
        0000000000000000000000000000000000000A0A28323734B8FB110F29550000
        000000000000000000000E0F37462929A2CC2C2DB3E20B0B2934000000000000
        0000000000000000000000000000000000001D1D7290524062E80907042D0000
        0000000000000C0C303C2E2FBBEC0E0E35431313485B1E1E7594000000000000
        000000000000000000000000000000000000262798C05E4437DF0907042D0000
        000010103D4D292AA7D30C0C2D39000000000405111627289DC5000000000000
        000000000000000000000000000000000000262798BF5E4437DF0B0805300C0D
        303D292AA7D30F0F394800000000000000000505131827289DC5000000000000
        00000000000000000000000000000403021338317AD7654E6EFB503D53DF2F2F
        BBF20B0C2C380000000000000000000000001616546A1D1D7290000000000000
        000000000000000000000D0A06398A6139FB8A655AFF3D39BBFF473EAFFF8260
        63FF543B22C700000000000000000C0C2F3B2D2EB8E80A0A2731000000000000
        00000000000001000003815B35F79E7042FF9E7042FF785B72FF3D39BCFF7157
        7BFF926950FF1E17208117175A712E2FB9E914144A5E00000000000000000000
        000000000000150F09559E7042FF9E7042FF9E7042FF9E7042FF8B655AFF6550
        8AFF4E43A6FF433BA3FA1B1C6D89090A242E0000000000000000000000000000
        00000000000039281897855E37F9735230ED735230ED735230ED735230ED7352
        30ED735230ED835D36F800000000000000000000000000000000000000000000
        000000000000150F0958523A22C5000000000000000000000000000000000000
        000004030210745230ED00000000000000000000000000000000000000000000
        0000000000000302011071502FEB000000000000000000000000000000000000
        0000150F0958553C23C800000000000000000000000000000000000000000000
        00000000000000000000785532F0010000030000000000000000000000000000
        000048331EB41C140B7000000000000000000000000000000000000000000000
        000000000000000000005E4227D50D09053E0000000000000000000000000000
        00006A4B2CE40705032300000000000000000000000000000000000000000000
        000000000000000000001610096A0604024E0000000000000000000000000000
        00005E4327D60000000000000000000000000000000000000000}
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      OnClick = btnBlokadaGisClick
      ExplicitLeft = 529
    end
    object btnPrijavnica: TButton
      Left = 737
      Top = 1
      Width = 110
      Height = 29
      Align = alRight
      Caption = 'PZ prijavnica'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ImageIndex = 17
      ImageMargins.Left = 3
      Images = frmStylesRcp.IkoneRcp
      ParentFont = False
      TabOrder = 2
      OnClick = btnPrijavnicaClick
    end
    object btnZamenjajGosta: TButton
      Left = 847
      Top = 1
      Width = 110
      Height = 29
      Align = alRight
      Caption = 'Zamenjava gosta'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ImageIndex = 387
      ImageMargins.Left = 3
      Images = frmStylesRcp.IkoneRcp
      ParentFont = False
      TabOrder = 3
      OnClick = btnZamenjajGostaClick
    end
    object btnBujenje: TButton
      Left = 1177
      Top = 1
      Width = 110
      Height = 29
      Align = alRight
      Caption = 'Bujenje'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ImageIndex = 327
      ImageMargins.Left = 3
      Images = frmStylesRcp.IkoneRcp
      ParentFont = False
      TabOrder = 6
      OnClick = btnBujenjeClick
    end
    object btnOpomba: TButton
      Left = 1067
      Top = 1
      Width = 110
      Height = 29
      Align = alRight
      Caption = 'Opomba'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ImageIndex = 123
      ImageMargins.Left = 3
      Images = frmStylesRcp.IkoneRcp
      ParentFont = False
      TabOrder = 5
      Visible = False
      OnClick = btnOpombaClick
    end
    object btnPZopomba: TButton
      Left = 957
      Top = 1
      Width = 110
      Height = 29
      Align = alRight
      Caption = 'PZ - opomba'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ImageIndex = 123
      ImageMargins.Left = 3
      Images = frmStylesRcp.IkoneRcp
      ParentFont = False
      TabOrder = 4
      OnClick = btnPZopombaClick
    end
    object btnprintPrijavnica: TButton
      Left = 627
      Top = 1
      Width = 110
      Height = 29
      Align = alRight
      Caption = 'Prijavnica'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ImageIndex = 271
      ImageMargins.Left = 3
      Images = frmStylesRcp.IkoneRcp
      ParentFont = False
      TabOrder = 1
      OnClick = btnprintPrijavnicaClick
    end
    object DBEdit4: TDBEdit
      Left = 187
      Top = 4
      Width = 266
      Height = 24
      TabStop = False
      DataField = 'IMEGOSTA'
      DataSource = dsGosti
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
    end
  end
  object pnlOpombeSoba: TPanel
    Left = 1276
    Top = 31
    Width = 12
    Height = 793
    Align = alRight
    BevelOuter = bvNone
    TabOrder = 5
  end
  object sqlGosti: TFDQuery
    OnCalcFields = sqlGostiCalcFields
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      
        '(select '#39'D'#39' as PRIJ_ODJ, GOST.NAZIV ImeGosta, DRZAVA.OZNAKA Drza' +
        'va,'
      
        '       LPAD('#39' '#39',10) CRM, SUBSTR(decode(GOST.STALNOST,1,null,deco' +
        'de(STATUS_GOSTA.NAZIV,'#39'Otrok'#39',null,STATUS_GOSTA.NAZIV)),1,8) as ' +
        'Status,'
      '       PRIJAVA.SKUPINA_ID, PARTNER.NAZIV Skupina,'
      
        '       PREMESTITEV.PROSTOR_ID Soba, TRUNC(PRIJAVA.DAT_PRI) Priho' +
        'd, PRIJAVA.DAT_ODH Odhod,'
      '       PRIJAVA.TIP_OBROK_P, PRIJAVA.TIP_OBROK_O,'
      '       PRIJAVA.REZERVACIJA_ID, PRIJAVA.POSTAVKA_ID,'
      '       PRIJAVA.POGODBA_ID, PREMESTITEV.POGODBA_ID as CENIK_ID,'
      '       PRIJAVA.TIP_GOST_ID, TIP_GOST.NAZIV TipGosta,'
      '       PRIJAVA.TIP_PROGRAM_ID, TIP_PROGRAM.NAZIV TipPrograma,'
      
        '       GOST.NAS_ULICA Naslov, (GOST.NAS_POSTA || '#39' '#39' || GOST.NAS' +
        '_KRAJ) as Kraj,'
      
        '       SUBSTR((TO_CHAR(GOST.DAT_ROJSTVA,'#39'DD.MM.YYYY'#39') || '#39' '#39' || ' +
        'GOST.KRAJ_ROJSTVA),1,30) as Rojen, GOST.DAT_ROJSTVA,'
      
        '       case when Trunc(MONTHS_BETWEEN( SysDate, GOST.DAT_ROJSTVA' +
        ')/12)<=18 then Trunc(MONTHS_BETWEEN( SysDate, GOST.DAT_ROJSTVA)/' +
        '12) end as Starost,'
      
        '       PRIJAVA.OPOMBA OpombaPrij, GOST.OPOMBA OpombaGosta, PRIJA' +
        'VA.ALI_ZASEDA_LEZ, PRIJAVA.FIKSNA_CENA,'
      
        '       PRIJAVA.PRIJAVLJEN, PRIJAVA.PRIJAVA_ID Prijava, PRIJAVA.P' +
        'LACILO_ID, OSEBJE.NAZIV, GOST.GOST_ID Gost, 1.0 AS CNT, PRIJAVA.' +
        'TIP_PK_ID, TIP_PRODKANAL.NAZIV AS TIP_PK'
      
        'from PREMESTITEV,PRIJAVA, GOST, PARTNER, DRZAVA, TIP_GOST, TIP_P' +
        'ROGRAM, OSEBJE, STATUS_GOSTA,TIP_PRODKANAL'
      'where GOST.STALNOST=STATUS_GOSTA.STATUS_GOSTA_ID'
      '  AND nvl(GOST.DRZAVA_ID,0) = DRZAVA.DRZAVA_ID(+)'
      '  AND PRIJAVA.GOST_ID=GOST.GOST_ID(+)'
      '  AND PRIJAVA.SKUPINA_ID=PARTNER.PARTNER_ID(+)'
      '  AND PRIJAVA.TIP_GOST_ID=TIP_GOST.TIP_GOST_ID(+)'
      '  AND PRIJAVA.TIP_PROGRAM_ID=TIP_PROGRAM.TIP_PROGRAM_ID(+)'
      '  AND PRIJAVA.OSEBA_ID = OSEBJE.OSEBA_ID(+)'
      '  AND PRIJAVA.PRIJAVA_ID=PREMESTITEV.PRIJAVA_ID'
      '  AND PRIJAVA.OBRAT_ID=PREMESTITEV.OBRAT_ID'
      
        '  AND PREMESTITEV.VRSTA_STORITVE=3 AND PREMESTITEV.PRIJAVLJEN='#39'D' +
        #39
      '  AND PREMESTITEV.STATUS='#39'A'#39
      '  AND PREMESTITEV.PROSTOR_ID=:Soba'
      '  AND PREMESTITEV.OBRAT_ID=:Obrat'
      '  AND PRIJAVA.TIP_PK_ID = TIP_PRODKANAL.TIP_PK_ID(+))'
      'union all'
      
        '(select '#39'N'#39' as PRIJ_ODJ, GOST.NAZIV ImeGosta, DRZAVA.OZNAKA Drza' +
        'va,'
      
        '       LPAD('#39' '#39',10) CRM, SUBSTR(decode(GOST.STALNOST,1,null,deco' +
        'de(STATUS_GOSTA.NAZIV,'#39'Otrok'#39',null,STATUS_GOSTA.NAZIV)),1,8) as ' +
        'Status,'
      '       PRIJAVA.SKUPINA_ID, PARTNER.NAZIV Skupina,'
      
        '       PREMESTITEV.PROSTOR_ID Soba, TRUNC(PRIJAVA.DAT_PRI) Priho' +
        'd, PRIJAVA.DAT_ODH Odhod,'
      '       PRIJAVA.TIP_OBROK_P, PRIJAVA.TIP_OBROK_O,'
      '       PRIJAVA.REZERVACIJA_ID, PRIJAVA.POSTAVKA_ID,'
      '       PRIJAVA.POGODBA_ID, PREMESTITEV.POGODBA_ID as CENIK_ID,'
      '       PRIJAVA.TIP_GOST_ID, TIP_GOST.NAZIV TipGosta,'
      '       PRIJAVA.TIP_PROGRAM_ID, TIP_PROGRAM.NAZIV TipPrograma,'
      '       GOST.NAS_ULICA Naslov,'
      '       (GOST.NAS_POSTA || '#39' '#39' || GOST.NAS_KRAJ) as Kraj,'
      
        '       SUBSTR((TO_CHAR(GOST.DAT_ROJSTVA,'#39'DD.MM.YYYY'#39') || '#39' '#39' || ' +
        'GOST.KRAJ_ROJSTVA),1,30) as Rojen, GOST.DAT_ROJSTVA,'
      
        '       case when Trunc(MONTHS_BETWEEN( SysDate, GOST.DAT_ROJSTVA' +
        ')/12)<=18 then Trunc(MONTHS_BETWEEN( SysDate, GOST.DAT_ROJSTVA)/' +
        '12) end as Starost,'
      
        '       PRIJAVA.OPOMBA OpombaPrij, GOST.OPOMBA OpombaGosta, PRIJA' +
        'VA.ALI_ZASEDA_LEZ, PRIJAVA.FIKSNA_CENA,'
      
        '       PRIJAVA.PRIJAVLJEN, PRIJAVA.PRIJAVA_ID Prijava, PRIJAVA.P' +
        'LACILO_ID, OSEBJE.NAZIV, GOST.GOST_ID Gost, 1 AS CNT, PRIJAVA.TI' +
        'P_PK_ID, TIP_PRODKANAL.NAZIV AS TIP_PK'
      
        'from PRIJAVA_ODJAVA, PREMESTITEV,PRIJAVA, GOST, PARTNER, DRZAVA,' +
        ' TIP_GOST, TIP_PROGRAM, OSEBJE, STATUS_GOSTA,TIP_PRODKANAL'
      'where GOST.STALNOST=STATUS_GOSTA.STATUS_GOSTA_ID'
      '  AND PRIJAVA.SKUPINA_ID=PARTNER.PARTNER_ID(+)'
      '  AND PRIJAVA.TIP_GOST_ID=TIP_GOST.TIP_GOST_ID(+)'
      '  AND PRIJAVA.TIP_PROGRAM_ID=TIP_PROGRAM.TIP_PROGRAM_ID(+)'
      '  AND PRIJAVA.OSEBA_ID = OSEBJE.OSEBA_ID(+)'
      '  AND nvl(GOST.DRZAVA_ID,0) = DRZAVA.DRZAVA_ID(+)'
      '  AND PRIJAVA.GOST_ID=GOST.GOST_ID(+)'
      '  AND PRIJAVA.OBRAT_ID=PREMESTITEV.OBRAT_ID'
      '  AND PRIJAVA.PRIJAVA_ID=PREMESTITEV.PRIJAVA_ID'
      '  AND PREMESTITEV.VRSTA_STORITVE=3'
      '  AND PREMESTITEV.STATUS='#39'A'#39
      '  AND PRIJAVA_ODJAVA.PRIJAVA_ID_ODJ=PREMESTITEV.PRIJAVA_ID'
      '  AND PRIJAVA_ODJAVA.PRIJAVA_ID in (select PRIJAVA.PRIJAVA_ID'
      '                                    from PREMESTITEV,PRIJAVA'
      
        '                                    where PRIJAVA.PRIJAVA_ID=PRE' +
        'MESTITEV.PRIJAVA_ID'
      
        '                                      AND PRIJAVA.OBRAT_ID=PREME' +
        'STITEV.OBRAT_ID'
      
        '                                      AND PREMESTITEV.VRSTA_STOR' +
        'ITVE=3 AND PREMESTITEV.PRIJAVLJEN='#39'D'#39
      '                                      AND PREMESTITEV.STATUS='#39'A'#39
      
        '                                      AND PREMESTITEV.PROSTOR_ID' +
        '=:Soba'
      
        '                                      AND PREMESTITEV.OBRAT_ID=:' +
        'Obrat)'
      '  AND PRIJAVA.TIP_PK_ID = TIP_PRODKANAL.TIP_PK_ID(+))'
      'ORDER BY PRIJAVA')
    Left = 446
    Top = 36
    ParamData = <
      item
        Name = 'Soba'
        DataType = ftInteger
        ParamType = ptInput
        Value = 116
      end
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
        Value = 2101011
      end>
    object sqlGostiIMEGOSTA: TStringField
      DisplayLabel = 'Ime gosta'
      DisplayWidth = 30
      FieldName = 'IMEGOSTA'
      Size = 50
    end
    object sqlGostiDRZAVA: TStringField
      DisplayLabel = 'Dr'#382'ava'
      DisplayWidth = 5
      FieldName = 'DRZAVA'
      Size = 5
    end
    object sqlGostiCRM: TStringField
      DisplayLabel = 'PZ'
      DisplayWidth = 10
      FieldName = 'CRM'
      Size = 10
    end
    object sqlGostiSTATUS: TStringField
      DisplayLabel = 'Status'
      DisplayWidth = 20
      FieldName = 'STATUS'
    end
    object sqlGostiSTAROST: TFloatField
      DisplayLabel = 'Starost(otrok)'
      DisplayWidth = 10
      FieldName = 'STAROST'
      Origin = 'STAROST'
    end
    object sqlGostiOPOMBAGOSTA: TStringField
      DisplayLabel = 'Opomba'
      DisplayWidth = 180
      FieldName = 'OPOMBAGOSTA'
      Size = 255
    end
    object sqlGostiPRIJAVA: TFloatField
      DisplayLabel = 'Prijava'
      DisplayWidth = 10
      FieldName = 'PRIJAVA'
    end
    object sqlGostiGOST: TFloatField
      DisplayLabel = 'Gost'
      DisplayWidth = 10
      FieldName = 'GOST'
    end
    object sqlGostiNASLOV: TStringField
      DisplayLabel = 'Naslov'
      DisplayWidth = 28
      FieldName = 'NASLOV'
      Visible = False
      Size = 30
    end
    object sqlGostiKRAJ: TStringField
      DisplayLabel = 'Kraj'
      DisplayWidth = 28
      FieldName = 'KRAJ'
      Visible = False
      Size = 40
    end
    object sqlGostiROJEN: TStringField
      DisplayLabel = 'Rojen'
      DisplayWidth = 30
      FieldName = 'ROJEN'
      Visible = False
      Size = 30
    end
    object sqlGostiDAT_ROJSTVA: TDateTimeField
      FieldName = 'DAT_ROJSTVA'
      Origin = 'DAT_ROJSTVA'
      Visible = False
    end
    object sqlGostiSKUPINA_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'SKUPINA_ID'
      Visible = False
    end
    object sqlGostiSKUPINA: TStringField
      DisplayWidth = 40
      FieldName = 'SKUPINA'
      Visible = False
      Size = 80
    end
    object sqlGostiPRIHOD: TDateTimeField
      DisplayWidth = 10
      FieldName = 'PRIHOD'
      Visible = False
    end
    object sqlGostiODHOD: TDateTimeField
      DisplayWidth = 10
      FieldName = 'ODHOD'
      Visible = False
    end
    object sqlGostiREZERVACIJA_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'REZERVACIJA_ID'
      Visible = False
    end
    object sqlGostiPOSTAVKA_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'POSTAVKA_ID'
      Visible = False
    end
    object sqlGostiTIP_GOST_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'TIP_GOST_ID'
      Visible = False
    end
    object sqlGostiOPOMBAPRIJ: TStringField
      DisplayWidth = 255
      FieldName = 'OPOMBAPRIJ'
      Visible = False
      Size = 255
    end
    object sqlGostiSOBA: TFloatField
      FieldName = 'SOBA'
      Visible = False
    end
    object sqlGostiTIPGOSTA: TStringField
      FieldName = 'TIPGOSTA'
      Visible = False
      Size = 30
    end
    object sqlGostiCNT: TFloatField
      FieldName = 'CNT'
      Visible = False
    end
    object sqlGostiPRIJAVLJEN: TStringField
      FieldName = 'PRIJAVLJEN'
      Visible = False
      Size = 1
    end
    object sqlGostiPlacilo: TStringField
      FieldKind = fkCalculated
      FieldName = 'Placilo'
      Visible = False
      Size = 40
      Calculated = True
    end
    object sqlGostiAvans: TStringField
      FieldKind = fkCalculated
      FieldName = 'Avans'
      Visible = False
      Size = 40
      Calculated = True
    end
    object sqlGostiALI_ZASEDA_LEZ: TStringField
      FieldName = 'ALI_ZASEDA_LEZ'
      Visible = False
      Size = 1
    end
    object sqlGostiVeza: TStringField
      DisplayWidth = 100
      FieldKind = fkCalculated
      FieldName = 'Veza'
      Visible = False
      Size = 100
      Calculated = True
    end
    object sqlGostiFIKSNA_CENA: TStringField
      FieldName = 'FIKSNA_CENA'
      Visible = False
      Size = 1
    end
    object sqlGostiTIP_PROGRAM_ID: TFloatField
      FieldName = 'TIP_PROGRAM_ID'
      Visible = False
    end
    object sqlGostiTIPPROGRAMA: TStringField
      FieldName = 'TIPPROGRAMA'
      Visible = False
      Size = 30
    end
    object sqlGostiPRIJ_ODJ: TStringField
      FieldName = 'PRIJ_ODJ'
      Visible = False
      Size = 1
    end
    object sqlGostiPLACILO_ID: TFloatField
      FieldName = 'PLACILO_ID'
      Visible = False
    end
    object sqlGostiNAZIV: TStringField
      FieldName = 'NAZIV'
      Visible = False
      Size = 50
    end
    object sqlGostiTIP_OBROK_P: TStringField
      FieldName = 'TIP_OBROK_P'
      Visible = False
      Size = 1
    end
    object sqlGostiTIP_OBROK_O: TStringField
      FieldName = 'TIP_OBROK_O'
      Visible = False
      Size = 1
    end
    object sqlGostiPOGODBA_ID: TFloatField
      FieldName = 'POGODBA_ID'
      Visible = False
    end
    object sqlGostiCENIK_ID: TFloatField
      FieldName = 'CENIK_ID'
      Visible = False
    end
    object sqlGostiTIP_PK_ID: TFloatField
      FieldName = 'TIP_PK_ID'
      Origin = 'TIP_PK_ID'
    end
    object sqlGostiTIP_PK: TStringField
      FieldName = 'TIP_PK'
      Origin = 'TIP_PK'
      Size = 30
    end
  end
  object dsGosti: TwwDataSource
    DataSet = sqlGosti
    OnDataChange = dsGostiDataChange
    Left = 504
    Top = 36
  end
  object sqlDodStor: TFDQuery
    OnCalcFields = sqlDodStorCalcFields
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      
        'select PREMESTITEV.VRSTA_STORITVE, PREMESTITEV.STORITEV_ID STORI' +
        'TEV, STORITEV.NAZIV NAZIV,'
      '       PREMESTITEV.PRIJAVLJEN, PREMESTITEV.KOLICINA KOLIKO,'
      
        '       PREMESTITEV.CENA_SIT,PREMESTITEV.CENA_VLT,PREMESTITEV.VAL' +
        'UTA_ID,VALUTA.OZNAKA,'
      '       PREMESTITEV.DAT_ZAC DATUM, VRSTA_STORITVE.NAZIV VRSTA,'
      
        '       decode(PREMESTITEV.NAC_OBR_STORITEV,0,'#39'hotelski ra'#269'un'#39',1,' +
        #39'prosti ra'#269'un'#39','#39'---'#39') OBRACUN,'
      
        '       decode(nvl(PREMESTITEV.OBLIKA_STORITVE,0),0,'#39'koli'#269'inska'#39',' +
        '1,'#39'trajajo'#269'a'#39','#39'---'#39') OBLIKA,'
      
        '       PREMESTITEV.NAC_OBR_STORITEV NAC_OBR,PREMESTITEV.OBLIKA_S' +
        'TORITVE,PREMESTITEV.DAT_KON KONEC,'
      
        '       PREMESTITEV.PREMESTITEV_ID, PREMESTITEV.PRIJAVA_ID, PREME' +
        'STITEV.CENIK_AI, PREMESTITEV.POPUST_ODS,'
      
        '       PREMESTITEV.OSEBA_ID,PREMESTITEV.RECEPTOR_ID,PREMESTITEV.' +
        'POGODBA_ID,PREMESTITEV.STATUS , PREMESTITEV.IZPIS_DANE,'
      
        '       PREMESTITEV.DAT_PLACILO,PREMESTITEV.RACUN_ID_PLACILO,PREM' +
        'ESTITEV.RACUN_ZAP_PLACILO, PREMESTITEV.DAT_PLACILO as PLACANO_DO' +
        ','
      
        '       STR_MESTO.NAZIV OBRAT, OSEBJE.NAZIV NAZIV_OSEBJE, '#39'N'#39' as ' +
        'FIKSNA_CENA, PREMESTITEV.OBROKI, PREMESTITEV.OPOMBA'
      
        'from PREMESTITEV, VALUTA, VRSTA_STORITVE, STORITEV, STR_MESTO, O' +
        'SEBJE'
      'where PREMESTITEV.PRIJAVA_ID=1'
      '      and PREMESTITEV.VALUTA_ID = VALUTA.VALUTA_ID'
      
        '      and PREMESTITEV.VRSTA_STORITVE=VRSTA_STORITVE.VRSTA_STORIT' +
        'VE(+)'
      '      and PREMESTITEV.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE(+)'
      '      and PREMESTITEV.STORITEV_ID=STORITEV.STORITEV_ID(+)'
      '      and PREMESTITEV.OSEBA_ID=STR_MESTO.STR_MESTO_ID(+)'
      '      and PREMESTITEV.RECEPTOR_ID=OSEBJE.OSEBA_ID(+)'
      'order by PREMESTITEV.VRSTA_STORITVE, PREMESTITEV.STORITEV_ID')
    Left = 560
    Top = 484
    object sqlDodStorSTORITEV: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Storitev'
      DisplayWidth = 6
      FieldName = 'STORITEV'
      ProviderFlags = []
    end
    object sqlDodStorNAZIV: TStringField
      DisplayLabel = 'Naziv'
      DisplayWidth = 30
      FieldName = 'NAZIV'
      ProviderFlags = []
      Size = 30
    end
    object sqlDodStorDATUM: TDateTimeField
      DisplayLabel = 'Datum'
      DisplayWidth = 9
      FieldName = 'DATUM'
      ProviderFlags = []
    end
    object sqlDodStorDatumDo: TStringField
      DisplayLabel = 'Datum do'
      DisplayWidth = 9
      FieldKind = fkCalculated
      FieldName = 'DatumDo'
      ProviderFlags = []
      Calculated = True
    end
    object sqlDodStorKolicina: TFloatField
      DisplayLabel = 'Koli'#269'ina'
      DisplayWidth = 7
      FieldKind = fkCalculated
      FieldName = 'Kolicina'
      ProviderFlags = []
      Calculated = True
    end
    object sqlDodStorCena: TFloatField
      DisplayWidth = 10
      FieldKind = fkCalculated
      FieldName = 'Cena'
      ProviderFlags = []
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlDodStorZnesek: TFloatField
      DisplayWidth = 11
      FieldKind = fkCalculated
      FieldName = 'Znesek'
      ProviderFlags = []
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlDodStorOZNAKA: TStringField
      DisplayLabel = 'Valuta'
      DisplayWidth = 5
      FieldName = 'OZNAKA'
      ProviderFlags = []
      Size = 5
    end
    object sqlDodStorOBRACUN: TStringField
      DisplayLabel = 'Na'#269'in obra'#269'una'
      DisplayWidth = 14
      FieldName = 'OBRACUN'
      ProviderFlags = []
      Size = 14
    end
    object sqlDodStorImeGosta: TStringField
      DisplayLabel = 'Ime gosta'
      DisplayWidth = 30
      FieldKind = fkCalculated
      FieldName = 'ImeGosta'
      ProviderFlags = []
      Size = 30
      Calculated = True
    end
    object sqlDodStorObroki_ZKV: TStringField
      DisplayLabel = 'Obroki'
      DisplayWidth = 6
      FieldKind = fkCalculated
      FieldName = 'Obroki_ZKV'
      Size = 6
      Calculated = True
    end
    object sqlDodStorOblika_stor: TStringField
      DisplayLabel = 'Oblika'
      DisplayWidth = 10
      FieldKind = fkCalculated
      FieldName = 'Oblika_stor'
      ProviderFlags = []
      Calculated = True
    end
    object sqlDodStorAktivna: TStringField
      DisplayWidth = 5
      FieldKind = fkCalculated
      FieldName = 'Aktivna'
      ProviderFlags = []
      Calculated = True
    end
    object sqlDodStorVRSTA: TStringField
      DisplayLabel = 'Vrsta'
      DisplayWidth = 14
      FieldName = 'VRSTA'
      ProviderFlags = []
      Size = 30
    end
    object sqlDodStorCenik: TStringField
      DisplayWidth = 20
      FieldKind = fkCalculated
      FieldName = 'Cenik'
      ProviderFlags = []
      Calculated = True
    end
    object sqlDodStorOBRAT: TStringField
      DisplayLabel = 'Obrat'
      DisplayWidth = 25
      FieldName = 'OBRAT'
      ProviderFlags = []
      Size = 30
    end
    object sqlDodStorGastRac: TFloatField
      FieldKind = fkCalculated
      FieldName = 'GastRac'
      ProviderFlags = []
      Calculated = True
    end
    object sqlDodStorPlacilo: TStringField
      DisplayLabel = 'Pla'#269'ano'
      DisplayWidth = 30
      FieldKind = fkCalculated
      FieldName = 'Placilo'
      ProviderFlags = []
      Size = 30
      Calculated = True
    end
    object sqlDodStorNAZIV_OSEBJE: TStringField
      DisplayLabel = 'Receptor'
      DisplayWidth = 25
      FieldName = 'NAZIV_OSEBJE'
      ProviderFlags = []
      Size = 50
    end
    object sqlDodStorOBLIKA: TStringField
      DisplayLabel = 'Oblika'
      DisplayWidth = 10
      FieldName = 'OBLIKA'
      ProviderFlags = []
      Visible = False
      Size = 10
    end
    object sqlDodStorKONEC: TDateTimeField
      DisplayLabel = 'Datum do'
      DisplayWidth = 9
      FieldName = 'KONEC'
      ProviderFlags = []
      Visible = False
    end
    object sqlDodStorNAC_OBR: TFloatField
      DisplayWidth = 10
      FieldName = 'NAC_OBR'
      ProviderFlags = []
      Visible = False
    end
    object sqlDodStorPREMESTITEV_ID: TFloatField
      DisplayWidth = 16
      FieldName = 'PREMESTITEV_ID'
      ProviderFlags = []
      Visible = False
    end
    object sqlDodStorOSEBA_ID: TFloatField
      FieldName = 'OSEBA_ID'
      ProviderFlags = []
      Visible = False
    end
    object sqlDodStorPOGODBA_ID: TFloatField
      FieldName = 'POGODBA_ID'
      ProviderFlags = []
      Visible = False
    end
    object sqlDodStorDAT_PLACILO: TDateTimeField
      FieldName = 'DAT_PLACILO'
      ProviderFlags = []
      Visible = False
    end
    object sqlDodStorRACUN_ZAP_PLACILO: TFloatField
      FieldName = 'RACUN_ZAP_PLACILO'
      ProviderFlags = []
      Visible = False
    end
    object sqlDodStorRACUN_ID_PLACILO: TFloatField
      FieldName = 'RACUN_ID_PLACILO'
      ProviderFlags = []
      Visible = False
    end
    object sqlDodStorPLACANO_DO: TDateTimeField
      FieldName = 'PLACANO_DO'
      Origin = 'PLACANO_DO'
    end
    object sqlDodStorVRSTA_STORITVE: TFloatField
      FieldName = 'VRSTA_STORITVE'
      ProviderFlags = []
      Visible = False
    end
    object sqlDodStorPRIJAVLJEN: TStringField
      FieldName = 'PRIJAVLJEN'
      ProviderFlags = []
      Visible = False
      Size = 1
    end
    object sqlDodStorCENA_SIT: TFloatField
      FieldName = 'CENA_SIT'
      ProviderFlags = []
      Visible = False
    end
    object sqlDodStorCENA_VLT: TFloatField
      FieldName = 'CENA_VLT'
      ProviderFlags = []
      Visible = False
    end
    object sqlDodStorVALUTA_ID: TFloatField
      FieldName = 'VALUTA_ID'
      ProviderFlags = []
      Visible = False
    end
    object sqlDodStorKOLIKO: TFloatField
      FieldName = 'KOLIKO'
      ProviderFlags = []
      Visible = False
    end
    object sqlDodStorSTATUS: TStringField
      DisplayLabel = 'Oblika'
      FieldName = 'STATUS'
      ProviderFlags = []
      Visible = False
      Size = 1
    end
    object sqlDodStorOBLIKA_STORITVE: TFloatField
      FieldName = 'OBLIKA_STORITVE'
      ProviderFlags = []
      Visible = False
    end
    object sqlDodStorPRIJAVA_ID: TFloatField
      FieldName = 'PRIJAVA_ID'
      ProviderFlags = []
      Visible = False
    end
    object sqlDodStorCENIK_AI: TFloatField
      FieldName = 'CENIK_AI'
      ProviderFlags = []
      Visible = False
    end
    object sqlDodStorPOPUST_ODS: TFloatField
      FieldName = 'POPUST_ODS'
      ProviderFlags = []
      Visible = False
    end
    object sqlDodStorIZPIS_DANE: TFloatField
      FieldName = 'IZPIS_DANE'
      ProviderFlags = []
      Visible = False
    end
    object sqlDodStorRECEPTOR_ID: TFloatField
      FieldName = 'RECEPTOR_ID'
      ProviderFlags = []
      Visible = False
    end
    object sqlDodStorFIKSNA_CENA: TStringField
      FieldName = 'FIKSNA_CENA'
      ProviderFlags = []
      Visible = False
      FixedChar = True
      Size = 1
    end
    object sqlDodStorOBROKI: TStringField
      FieldName = 'OBROKI'
      Origin = 'OBROKI'
      Visible = False
      Size = 3
    end
    object sqlDodStorOPOMBA: TStringField
      FieldName = 'OPOMBA'
      Origin = 'OPOMBA'
      Size = 255
    end
  end
  object dsDodstor: TwwDataSource
    DataSet = cdsStor_prikaz
    Left = 646
    Top = 492
  end
  object sqlRacun: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'select RACUN_ID,DATUM_RACUNA,HOTEL_PROST,OBRAT_ID,'
      '       ZNESEK_RACUNA,DOLG_RACUNA,'
      
        '       VR_PROC_POPUST_1,VR_PROC_POPUST_2,VR_PROC_POPUST_3,VR_PRO' +
        'C_POPUST_4,'
      
        '       ZNESEK_POPUST_1,ZNESEK_POPUST_2,ZNESEK_POPUST_3,ZNESEK_PO' +
        'PUST_4'
      'from RACUNI'
      'where (STATUS = 1 or STATUS = 2) and'
      '      PRIJAVA_ID = :Prijava')
    Left = 560
    Top = 428
    ParamData = <
      item
        Name = 'Prijava'
        DataType = ftInteger
      end>
    object sqlRacunRACUN_ID: TFloatField
      FieldName = 'RACUN_ID'
    end
    object sqlRacunDATUM_RACUNA: TDateTimeField
      FieldName = 'DATUM_RACUNA'
    end
    object sqlRacunZNESEK_RACUNA: TFloatField
      FieldName = 'ZNESEK_RACUNA'
    end
    object sqlRacunDOLG_RACUNA: TFloatField
      FieldName = 'DOLG_RACUNA'
    end
    object sqlRacunVR_PROC_POPUST_1: TFloatField
      FieldName = 'VR_PROC_POPUST_1'
    end
    object sqlRacunVR_PROC_POPUST_2: TFloatField
      FieldName = 'VR_PROC_POPUST_2'
    end
    object sqlRacunVR_PROC_POPUST_3: TFloatField
      FieldName = 'VR_PROC_POPUST_3'
    end
    object sqlRacunVR_PROC_POPUST_4: TFloatField
      FieldName = 'VR_PROC_POPUST_4'
    end
    object sqlRacunZNESEK_POPUST_1: TFloatField
      FieldName = 'ZNESEK_POPUST_1'
    end
    object sqlRacunZNESEK_POPUST_2: TFloatField
      FieldName = 'ZNESEK_POPUST_2'
    end
    object sqlRacunZNESEK_POPUST_3: TFloatField
      FieldName = 'ZNESEK_POPUST_3'
    end
    object sqlRacunZNESEK_POPUST_4: TFloatField
      FieldName = 'ZNESEK_POPUST_4'
    end
    object sqlRacunHOTEL_PROST: TFloatField
      FieldName = 'HOTEL_PROST'
    end
    object sqlRacunOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
    end
  end
  object sqlPrijava: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'select VRSTA_STORITVE,PRIJAVLJEN,STATUS,NAC_OBR_STORITEV,'
      '       DAT_ZAC,DAT_KON,OBLIKA_STORITVE,'
      '       CENA_SIT,CENA_VLT,VALUTA_ID,KOLICINA'
      'from PREMESTITEV'
      'where PRIJAVLJEN <> '#39'S'#39' and'
      '      PRIJAVA_ID = :Prijava'
      '')
    Left = 644
    Top = 424
    ParamData = <
      item
        Name = 'Prijava'
        DataType = ftInteger
      end>
    object sqlPrijavaVRSTA_STORITVE: TFloatField
      FieldName = 'VRSTA_STORITVE'
    end
    object sqlPrijavaPRIJAVLJEN: TStringField
      FieldName = 'PRIJAVLJEN'
      Size = 1
    end
    object sqlPrijavaSTATUS: TStringField
      FieldName = 'STATUS'
      Size = 1
    end
    object sqlPrijavaNAC_OBR_STORITEV: TFloatField
      FieldName = 'NAC_OBR_STORITEV'
    end
    object sqlPrijavaDAT_ZAC: TDateTimeField
      FieldName = 'DAT_ZAC'
    end
    object sqlPrijavaDAT_KON: TDateTimeField
      FieldName = 'DAT_KON'
    end
    object sqlPrijavaCENA_SIT: TFloatField
      FieldName = 'CENA_SIT'
    end
    object sqlPrijavaKOLICINA: TFloatField
      FieldName = 'KOLICINA'
    end
    object sqlPrijavaCENA_VLT: TFloatField
      FieldName = 'CENA_VLT'
    end
    object sqlPrijavaVALUTA_ID: TFloatField
      FieldName = 'VALUTA_ID'
    end
    object sqlPrijavaOBLIKA_STORITVE: TFloatField
      FieldName = 'OBLIKA_STORITVE'
    end
  end
  object cdsStor_prikaz: TClientDataSet
    Aggregates = <>
    IndexFieldNames = 'VRSTA_STORITVE;DATUM;STORITEV;PRIJAVA_ID'
    Params = <>
    OnCalcFields = cdsStor_prikazCalcFields
    Left = 464
    Top = 479
    object cdsStor_prikazSTORITEV: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Storitev'
      DisplayWidth = 6
      FieldName = 'STORITEV'
    end
    object cdsStor_prikazNAZIV: TStringField
      DisplayLabel = 'Naziv'
      DisplayWidth = 30
      FieldName = 'NAZIV'
      Size = 30
    end
    object cdsStor_prikazDATUM: TDateTimeField
      DisplayLabel = 'Datum'
      DisplayWidth = 9
      FieldName = 'DATUM'
    end
    object cdsStor_prikazDatumDo: TStringField
      DisplayLabel = 'Datum do'
      DisplayWidth = 9
      FieldKind = fkCalculated
      FieldName = 'DatumDo'
      Calculated = True
    end
    object cdsStor_prikazKolicina: TFloatField
      DisplayLabel = 'Koli'#269'ina'
      DisplayWidth = 7
      FieldKind = fkCalculated
      FieldName = 'Kolicina'
      Calculated = True
    end
    object cdsStor_prikazCena: TFloatField
      DisplayWidth = 10
      FieldKind = fkCalculated
      FieldName = 'Cena'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object cdsStor_prikazZnesek: TFloatField
      DisplayWidth = 11
      FieldKind = fkCalculated
      FieldName = 'Znesek'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object cdsStor_prikazOZNAKA: TStringField
      DisplayLabel = 'Valuta'
      DisplayWidth = 5
      FieldName = 'OZNAKA'
      Size = 5
    end
    object cdsStor_prikazOBRACUN: TStringField
      DisplayLabel = 'Na'#269'in obra'#269'una'
      DisplayWidth = 14
      FieldName = 'OBRACUN'
      Size = 14
    end
    object cdsStor_prikazImeGosta: TStringField
      DisplayLabel = 'Ime gosta'
      DisplayWidth = 30
      FieldKind = fkCalculated
      FieldName = 'ImeGosta'
      Size = 30
      Calculated = True
    end
    object cdsStor_prikazObroki_ZKV: TStringField
      DisplayLabel = 'Obroki'
      DisplayWidth = 6
      FieldKind = fkCalculated
      FieldName = 'Obroki_ZKV'
      Size = 6
      Calculated = True
    end
    object cdsStor_prikazOblika_stor: TStringField
      DisplayLabel = 'Oblika'
      DisplayWidth = 10
      FieldKind = fkCalculated
      FieldName = 'Oblika_stor'
      Calculated = True
    end
    object cdsStor_prikazAktivna: TStringField
      DisplayWidth = 5
      FieldKind = fkCalculated
      FieldName = 'Aktivna'
      Calculated = True
    end
    object cdsStor_prikazVRSTA: TStringField
      DisplayLabel = 'Vrsta'
      DisplayWidth = 14
      FieldName = 'VRSTA'
      Size = 30
    end
    object cdsStor_prikazCenik: TStringField
      DisplayWidth = 20
      FieldKind = fkCalculated
      FieldName = 'Cenik'
      Size = 30
      Calculated = True
    end
    object cdsStor_prikazOBRAT: TStringField
      DisplayLabel = 'Obrat'
      DisplayWidth = 25
      FieldName = 'OBRAT'
      Size = 30
    end
    object cdsStor_prikazGastRac: TFloatField
      DisplayWidth = 10
      FieldKind = fkCalculated
      FieldName = 'GastRac'
      Calculated = True
    end
    object cdsStor_prikazPlacilo: TStringField
      DisplayLabel = 'Pla'#269'ano'
      DisplayWidth = 22
      FieldKind = fkCalculated
      FieldName = 'Placilo'
      Size = 30
      Calculated = True
    end
    object cdsStor_prikazNAZIV_OSEBJE: TStringField
      DisplayLabel = 'Receptor'
      DisplayWidth = 25
      FieldName = 'NAZIV_OSEBJE'
      Size = 50
    end
    object cdsStor_prikazOBLIKA: TStringField
      DisplayLabel = 'Oblika'
      DisplayWidth = 10
      FieldName = 'OBLIKA'
      Visible = False
      Size = 10
    end
    object cdsStor_prikazKONEC: TDateTimeField
      DisplayLabel = 'Datum do'
      DisplayWidth = 9
      FieldName = 'KONEC'
      Visible = False
    end
    object cdsStor_prikazNAC_OBR: TFloatField
      DisplayWidth = 10
      FieldName = 'NAC_OBR'
      Visible = False
    end
    object cdsStor_prikazPREMESTITEV_ID: TFloatField
      DisplayWidth = 16
      FieldName = 'PREMESTITEV_ID'
      Visible = False
    end
    object cdsStor_prikazOSEBA_ID: TFloatField
      FieldName = 'OSEBA_ID'
      Visible = False
    end
    object cdsStor_prikazPOGODBA_ID: TFloatField
      FieldName = 'POGODBA_ID'
      Visible = False
    end
    object cdsStor_prikazDAT_PLACILO: TDateTimeField
      FieldName = 'DAT_PLACILO'
      Visible = False
    end
    object cdsStor_prikazRACUN_ZAP_PLACILO: TFloatField
      FieldName = 'RACUN_ZAP_PLACILO'
      Visible = False
    end
    object cdsStor_prikazRACUN_ID_PLACILO: TFloatField
      FieldName = 'RACUN_ID_PLACILO'
      Visible = False
    end
    object cdsStor_prikazPLACANO_DO: TDateTimeField
      FieldName = 'PLACANO_DO'
      Origin = 'PLACANO_DO'
    end
    object cdsStor_prikazVRSTA_STORITVE: TFloatField
      FieldName = 'VRSTA_STORITVE'
      Visible = False
    end
    object cdsStor_prikazPRIJAVLJEN: TStringField
      FieldName = 'PRIJAVLJEN'
      Visible = False
      Size = 1
    end
    object cdsStor_prikazCENA_SIT: TFloatField
      FieldName = 'CENA_SIT'
      Visible = False
    end
    object cdsStor_prikazCENA_VLT: TFloatField
      FieldName = 'CENA_VLT'
      Visible = False
    end
    object cdsStor_prikazVALUTA_ID: TFloatField
      FieldName = 'VALUTA_ID'
      Visible = False
    end
    object cdsStor_prikazKOLIKO: TFloatField
      FieldName = 'KOLIKO'
      Visible = False
    end
    object cdsStor_prikazSTATUS: TStringField
      DisplayLabel = 'Oblika'
      FieldName = 'STATUS'
      Visible = False
      Size = 1
    end
    object cdsStor_prikazOBLIKA_STORITVE: TFloatField
      FieldName = 'OBLIKA_STORITVE'
      Visible = False
    end
    object cdsStor_prikazPRIJAVA_ID: TFloatField
      FieldName = 'PRIJAVA_ID'
      Visible = False
    end
    object cdsStor_prikazCENIK_AI: TFloatField
      FieldName = 'CENIK_AI'
      Visible = False
    end
    object cdsStor_prikazPOPUST_ODS: TFloatField
      FieldName = 'POPUST_ODS'
      Visible = False
    end
    object cdsStor_prikazIZPIS_DANE: TFloatField
      DisplayWidth = 10
      FieldName = 'IZPIS_DANE'
      Visible = False
    end
    object cdsStor_prikazRECEPTOR_ID: TFloatField
      FieldName = 'RECEPTOR_ID'
      Visible = False
    end
    object cdsStor_prikazFIKSNA_CENA: TStringField
      FieldName = 'FIKSNA_CENA'
      Visible = False
      FixedChar = True
      Size = 1
    end
    object cdsStor_prikazOBROKI: TStringField
      FieldName = 'OBROKI'
      Origin = 'OBROKI'
      Visible = False
      Size = 3
    end
    object cdsStor_prikazOPOMBA: TStringField
      FieldName = 'OPOMBA'
      Size = 255
    end
  end
  object sqlLomljenCenik: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'SELECT  PRVA.CENA as CENA, PRVA.CENIK_AI, PRVA.DAT_VELJ_OD as DA' +
        'T_VELJ_OD,'
      '  MIN(NVL(DRUGA.DAT_VELJ_OD,:Dat_do)) as DAT_VELJ_DO'
      'FROM'
      '('
      
        'select CENIK.CENIK_AI,To_date(:Dat_od) as dat_velj_od,CENIK_VR.C' +
        'ENA'
      'from CENIK,CENIK_VR'
      'where CENIK_VR.SES_CENIK_AI = CENIK.CENIK_AI'
      '  and CENIK_VR.VALUTA_ID = :Val'
      '  and CENIK.POGODBA_ID = :Pog'
      '  and CENIK.OBRAT_ID = :Obrat'
      '  and CENIK.VRSTA_STORITVE = :Vrsta'
      '  and CENIK.STORITEV_ID = :Stor'
      '  and CENIK.DAT_VELJ_OD = (select MAX(DAT_VELJ_OD) from CENIK'
      '                           where DAT_VELJ_OD <= :Dat_od'
      '                           and OBRAT_ID = :Obrat'
      '                           and POGODBA_ID=:Pog'
      '                           and VRSTA_STORITVE = :Vrsta'
      '                           and STORITEV_ID = :Stor)'
      'union'
      'select CENIK.CENIK_AI,CENIK.DAT_VELJ_OD,CENIK_VR.CENA'
      'from CENIK,CENIK_VR'
      'where CENIK_VR.SES_CENIK_AI = CENIK.CENIK_AI'
      '  and CENIK_VR.VALUTA_ID = :Val'
      '  and CENIK.POGODBA_ID = :Pog'
      '  and CENIK.OBRAT_ID = :Obrat'
      '  and CENIK.VRSTA_STORITVE = :Vrsta'
      '  and CENIK.STORITEV_ID = :Stor'
      '  and CENIK.DAT_VELJ_OD >= :Dat_od'
      '  and CENIK.DAT_VELJ_OD <  :Dat_do'
      ') PRVA,'
      '('
      'select CENIK.CENIK_AI,CENIK.DAT_VELJ_OD,CENIK_VR.CENA'
      'from CENIK,CENIK_VR'
      'where CENIK_VR.SES_CENIK_AI = CENIK.CENIK_AI'
      '  and CENIK_VR.VALUTA_ID = :Val'
      '  and CENIK.POGODBA_ID = :Pog'
      '  and CENIK.OBRAT_ID = :Obrat'
      '  and CENIK.VRSTA_STORITVE = :Vrsta'
      '  and CENIK.STORITEV_ID = :Stor'
      '  and CENIK.DAT_VELJ_OD >= :Dat_od'
      '  and CENIK.DAT_VELJ_OD <  :Dat_do'
      ') DRUGA'
      'WHERE DRUGA.DAT_VELJ_OD(+) > PRVA.DAT_VELJ_OD'
      'GROUP BY PRVA.DAT_VELJ_OD, PRVA.CENA, PRVA.CENIK_AI'
      'ORDER BY PRVA.DAT_VELJ_OD'
      '')
    Left = 462
    Top = 420
    ParamData = <
      item
        Name = 'Dat_do'
        DataType = ftDateTime
      end
      item
        Name = 'Dat_od'
        DataType = ftDateTime
      end
      item
        Name = 'Val'
        DataType = ftInteger
      end
      item
        Name = 'Pog'
        DataType = ftInteger
      end
      item
        Name = 'Obrat'
        DataType = ftInteger
      end
      item
        Name = 'Vrsta'
        DataType = ftInteger
      end
      item
        Name = 'Stor'
        DataType = ftInteger
      end
      item
        Name = 'Dat_od'
        DataType = ftDateTime
      end
      item
        Name = 'Obrat'
        DataType = ftInteger
      end
      item
        Name = 'Pog'
        DataType = ftInteger
      end
      item
        Name = 'Vrsta'
        DataType = ftInteger
      end
      item
        Name = 'Stor'
        DataType = ftInteger
      end
      item
        Name = 'Val'
        DataType = ftInteger
      end
      item
        Name = 'Pog'
        DataType = ftInteger
      end
      item
        Name = 'Obrat'
        DataType = ftInteger
      end
      item
        Name = 'Vrsta'
        DataType = ftInteger
      end
      item
        Name = 'Stor'
        DataType = ftInteger
      end
      item
        Name = 'Dat_od'
        DataType = ftDateTime
      end
      item
        Name = 'Dat_do'
        DataType = ftDateTime
      end
      item
        Name = 'Val'
        DataType = ftInteger
      end
      item
        Name = 'Pog'
        DataType = ftInteger
      end
      item
        Name = 'Obrat'
        DataType = ftInteger
      end
      item
        Name = 'Vrsta'
        DataType = ftInteger
      end
      item
        Name = 'Stor'
        DataType = ftInteger
      end
      item
        Name = 'Dat_od'
        DataType = ftDateTime
      end
      item
        Name = 'Dat_do'
        DataType = ftDateTime
      end>
    object sqlLomljenCenikCENA: TFloatField
      FieldName = 'CENA'
    end
    object sqlLomljenCenikCENIK_AI: TFloatField
      FieldName = 'CENIK_AI'
    end
    object sqlLomljenCenikDAT_VELJ_OD: TDateTimeField
      FieldName = 'DAT_VELJ_OD'
    end
    object sqlLomljenCenikDAT_VELJ_DO: TDateTimeField
      FieldName = 'DAT_VELJ_DO'
    end
  end
  object cdsStor_osnova: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 346
    Top = 483
    object cdsStor_osnovaSTORITEV: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Storitev'
      DisplayWidth = 6
      FieldName = 'STORITEV'
      ProviderFlags = []
    end
    object cdsStor_osnovaNAZIV: TStringField
      DisplayLabel = 'Naziv'
      DisplayWidth = 30
      FieldName = 'NAZIV'
      ProviderFlags = []
      Size = 30
    end
    object cdsStor_osnovaDATUM: TDateTimeField
      DisplayLabel = 'Datum'
      DisplayWidth = 9
      FieldName = 'DATUM'
      ProviderFlags = []
    end
    object cdsStor_osnovaDatumDo: TStringField
      DisplayLabel = 'Datum do'
      DisplayWidth = 9
      FieldKind = fkCalculated
      FieldName = 'DatumDo'
      ProviderFlags = []
      Calculated = True
    end
    object cdsStor_osnovaKolicina: TFloatField
      DisplayLabel = 'Koli'#269'ina'
      DisplayWidth = 7
      FieldKind = fkCalculated
      FieldName = 'Kolicina'
      ProviderFlags = []
      Calculated = True
    end
    object cdsStor_osnovaCena: TFloatField
      DisplayWidth = 10
      FieldKind = fkCalculated
      FieldName = 'Cena'
      ProviderFlags = []
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object cdsStor_osnovaZnesek: TFloatField
      DisplayWidth = 11
      FieldKind = fkCalculated
      FieldName = 'Znesek'
      ProviderFlags = []
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object cdsStor_osnovaOZNAKA: TStringField
      DisplayLabel = 'Valuta'
      DisplayWidth = 5
      FieldName = 'OZNAKA'
      ProviderFlags = []
      Size = 5
    end
    object cdsStor_osnovaOBRACUN: TStringField
      DisplayLabel = 'Na'#269'in obra'#269'una'
      DisplayWidth = 14
      FieldName = 'OBRACUN'
      ProviderFlags = []
      Size = 14
    end
    object cdsStor_osnovaImeGosta: TStringField
      DisplayLabel = 'Ime gosta'
      DisplayWidth = 30
      FieldKind = fkCalculated
      FieldName = 'ImeGosta'
      ProviderFlags = []
      Size = 30
      Calculated = True
    end
    object cdsStor_osnovaObroki_ZKV: TStringField
      DisplayLabel = 'Obroki'
      FieldKind = fkCalculated
      FieldName = 'Obroki_ZKV'
      Size = 6
      Calculated = True
    end
    object cdsStor_osnovaOblika_stor: TStringField
      DisplayLabel = 'Oblika'
      DisplayWidth = 10
      FieldKind = fkCalculated
      FieldName = 'Oblika_stor'
      ProviderFlags = []
      Calculated = True
    end
    object cdsStor_osnovaAktivna: TStringField
      DisplayWidth = 5
      FieldKind = fkCalculated
      FieldName = 'Aktivna'
      ProviderFlags = []
      Calculated = True
    end
    object cdsStor_osnovaVRSTA: TStringField
      DisplayLabel = 'Vrsta'
      DisplayWidth = 14
      FieldName = 'VRSTA'
      ProviderFlags = []
      Size = 30
    end
    object cdsStor_osnovaCenik: TStringField
      FieldKind = fkCalculated
      FieldName = 'Cenik'
      ProviderFlags = []
      Calculated = True
    end
    object cdsStor_osnovaOBRAT: TStringField
      DisplayLabel = 'Obrat'
      DisplayWidth = 25
      FieldName = 'OBRAT'
      ProviderFlags = []
      Size = 30
    end
    object cdsStor_osnovaGastRac: TFloatField
      FieldKind = fkCalculated
      FieldName = 'GastRac'
      ProviderFlags = []
      Calculated = True
    end
    object cdsStor_osnovaPlacilo: TStringField
      DisplayLabel = 'Pla'#269'ano'
      DisplayWidth = 30
      FieldKind = fkCalculated
      FieldName = 'Placilo'
      ProviderFlags = []
      Size = 30
      Calculated = True
    end
    object cdsStor_osnovaNAZIV_OSEBJE: TStringField
      DisplayLabel = 'Receptor'
      DisplayWidth = 25
      FieldName = 'NAZIV_OSEBJE'
      ProviderFlags = []
      Size = 50
    end
    object cdsStor_osnovaOBLIKA: TStringField
      DisplayLabel = 'Oblika'
      DisplayWidth = 10
      FieldName = 'OBLIKA'
      ProviderFlags = []
      Visible = False
      Size = 10
    end
    object cdsStor_osnovaKONEC: TDateTimeField
      DisplayLabel = 'Datum do'
      DisplayWidth = 9
      FieldName = 'KONEC'
      ProviderFlags = []
      Visible = False
    end
    object cdsStor_osnovaNAC_OBR: TFloatField
      DisplayWidth = 10
      FieldName = 'NAC_OBR'
      ProviderFlags = []
      Visible = False
    end
    object cdsStor_osnovaPREMESTITEV_ID: TFloatField
      DisplayWidth = 16
      FieldName = 'PREMESTITEV_ID'
      ProviderFlags = []
      Visible = False
    end
    object cdsStor_osnovaOSEBA_ID: TFloatField
      FieldName = 'OSEBA_ID'
      ProviderFlags = []
      Visible = False
    end
    object cdsStor_osnovaPOGODBA_ID: TFloatField
      FieldName = 'POGODBA_ID'
      ProviderFlags = []
      Visible = False
    end
    object cdsStor_osnovaDAT_PLACILO: TDateTimeField
      FieldName = 'DAT_PLACILO'
      ProviderFlags = []
      Visible = False
    end
    object cdsStor_osnovaRACUN_ZAP_PLACILO: TFloatField
      FieldName = 'RACUN_ZAP_PLACILO'
      ProviderFlags = []
      Visible = False
    end
    object cdsStor_osnovaRACUN_ID_PLACILO: TFloatField
      FieldName = 'RACUN_ID_PLACILO'
      ProviderFlags = []
      Visible = False
    end
    object cdsStor_osnovaPLACANO_DO: TDateTimeField
      FieldName = 'PLACANO_DO'
      Origin = 'PLACANO_DO'
    end
    object cdsStor_osnovaVRSTA_STORITVE: TFloatField
      FieldName = 'VRSTA_STORITVE'
      ProviderFlags = []
      Visible = False
    end
    object cdsStor_osnovaPRIJAVLJEN: TStringField
      FieldName = 'PRIJAVLJEN'
      ProviderFlags = []
      Visible = False
      Size = 1
    end
    object cdsStor_osnovaCENA_SIT: TFloatField
      FieldName = 'CENA_SIT'
      ProviderFlags = []
      Visible = False
    end
    object cdsStor_osnovaCENA_VLT: TFloatField
      FieldName = 'CENA_VLT'
      ProviderFlags = []
      Visible = False
    end
    object cdsStor_osnovaVALUTA_ID: TFloatField
      FieldName = 'VALUTA_ID'
      ProviderFlags = []
      Visible = False
    end
    object cdsStor_osnovaKOLIKO: TFloatField
      FieldName = 'KOLIKO'
      ProviderFlags = []
      Visible = False
    end
    object cdsStor_osnovaSTATUS: TStringField
      DisplayLabel = 'Oblika'
      FieldName = 'STATUS'
      ProviderFlags = []
      Visible = False
      Size = 1
    end
    object cdsStor_osnovaOBLIKA_STORITVE: TFloatField
      FieldName = 'OBLIKA_STORITVE'
      ProviderFlags = []
      Visible = False
    end
    object cdsStor_osnovaPRIJAVA_ID: TFloatField
      FieldName = 'PRIJAVA_ID'
      ProviderFlags = []
      Visible = False
    end
    object cdsStor_osnovaCENIK_AI: TFloatField
      FieldName = 'CENIK_AI'
      ProviderFlags = []
      Visible = False
    end
    object cdsStor_osnovaPOPUST_ODS: TFloatField
      FieldName = 'POPUST_ODS'
      ProviderFlags = []
      Visible = False
    end
    object cdsStor_osnovaIZPIS_DANE: TFloatField
      FieldName = 'IZPIS_DANE'
      ProviderFlags = []
      Visible = False
    end
    object cdsStor_osnovaRECEPTOR_ID: TFloatField
      FieldName = 'RECEPTOR_ID'
      ProviderFlags = []
      Visible = False
    end
    object cdsStor_osnovaFIKSNA_CENA: TStringField
      FieldName = 'FIKSNA_CENA'
      ProviderFlags = []
      Visible = False
      FixedChar = True
      Size = 1
    end
    object cdsStor_osnovaOBROKI: TStringField
      FieldName = 'OBROKI'
      Origin = 'OBROKI'
      Visible = False
      Size = 3
    end
    object cdsStor_osnovaOPOMBA: TStringField
      FieldName = 'OPOMBA'
      Size = 255
    end
  end
  object popRacuni: TPopupMenu
    Left = 842
    Top = 513
    object Recepcija1: TMenuItem
      Caption = 'RECEPCIJA'
      OnClick = Recepcija1Click
    end
    object Gastronomija1: TMenuItem
      Caption = 'GASTRONOMIJA'
      OnClick = Gastronomija1Click
    end
    object GASTRONOMIJAPAKETI1: TMenuItem
      Caption = 'GASTRONOMIJA - PAKETI'
      OnClick = GASTRONOMIJAPAKETI1Click
    end
  end
  object sqlJaGostiCRM: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        '(select '#39'D'#39' as PRIJ_ODJ, GOST.NAZIV ImeGosta, DRZAVA.OZNAKA Drza' +
        'va,'
      
        '       cast(SubStr(case when GOST.CRM=1 then CRMRAZRED.OPIS end,' +
        ' 1,10) as char(10)) CRM,'
      
        '       cast(SubStr(case when GOST.STALNOST=1 OR STATUS_GOSTA.NAZ' +
        'IV='#39'Otrok'#39' then null else STATUS_GOSTA.NAZIV end, 1,20) as char(' +
        '20)) as Status,'
      '       PRIJAVA.SKUPINA_ID, PARTNER.NAZIV Skupina,'
      
        '       PREMESTITEV.PROSTOR_ID Soba, TRUNC(PRIJAVA.DAT_PRI) Priho' +
        'd, PRIJAVA.DAT_ODH Odhod,'
      '       PRIJAVA.TIP_OBROK_P, PRIJAVA.TIP_OBROK_O,'
      '       PRIJAVA.REZERVACIJA_ID, PRIJAVA.POSTAVKA_ID,'
      '       PRIJAVA.POGODBA_ID, PREMESTITEV.POGODBA_ID as CENIK_ID,'
      '       PRIJAVA.TIP_GOST_ID, TIP_GOST.NAZIV TipGosta,'
      '       PRIJAVA.TIP_PROGRAM_ID, TIP_PROGRAM.NAZIV TipPrograma,'
      
        '       GOST.NAS_ULICA Naslov, (GOST.NAS_POSTA || '#39' '#39' || GOST.NAS' +
        '_KRAJ) as Kraj,'
      
        '       cast(SubStr(TO_CHAR(GOST.DAT_ROJSTVA,'#39'DD.MM.YYYY'#39') || '#39' '#39 +
        ' || GOST.KRAJ_ROJSTVA, 1,30) as char(30)) as Rojen, GOST.DAT_ROJ' +
        'STVA,'
      
        '       case when Trunc(MONTHS_BETWEEN( SysDate, GOST.DAT_ROJSTVA' +
        ')/12)<=18 then Trunc(MONTHS_BETWEEN( SysDate, GOST.DAT_ROJSTVA)/' +
        '12) end as Starost,'
      '       PRIJAVA.OPOMBA as OpombaPrij,'
      
        '       case when coalesce(PRIJAVA.PREPOZNAVA_OBRAZA,1)<>1 then '#39 +
        'Preveri dokument gosta'#39' end OpombaGosta, PRIJAVA.ALI_ZASEDA_LEZ,' +
        ' PRIJAVA.FIKSNA_CENA,'
      
        '       PRIJAVA.PRIJAVLJEN, PRIJAVA.PRIJAVA_ID Prijava, PRIJAVA.P' +
        'LACILO_ID, OSEBJE.NAZIV, GOST.GOST_ID Gost, 1.0 AS CNT, PRIJAVA.' +
        'TIP_PK_ID, TIP_PRODKANAL.NAZIV AS TIP_PK'
      
        'from PREMESTITEV,PRIJAVA, GOST, PARTNER, DRZAVA, TIP_GOST, TIP_P' +
        'ROGRAM, OSEBJE, STATUS_GOSTA,CRMRAZRED,TIP_PRODKANAL'
      
        'where GOST.STALNOST=STATUS_GOSTA.STATUS_GOSTA_ID and GOST.NIVO_C' +
        'LANSTVA=CRMRAZRED.CRM_RAZRED_ID(+)'
      '  AND nvl(GOST.DRZAVA_ID,0) = DRZAVA.DRZAVA_ID(+)'
      '  AND PRIJAVA.GOST_ID=GOST.GOST_ID(+)'
      '  AND PRIJAVA.SKUPINA_ID=PARTNER.PARTNER_ID(+)'
      '  AND PRIJAVA.TIP_GOST_ID=TIP_GOST.TIP_GOST_ID(+)'
      '  AND PRIJAVA.TIP_PROGRAM_ID=TIP_PROGRAM.TIP_PROGRAM_ID(+)'
      '  AND PRIJAVA.OSEBA_ID = OSEBJE.OSEBA_ID(+)'
      '  AND PRIJAVA.PRIJAVLJEN='#39'D'#39
      '  AND PRIJAVA.PRIJAVA_ID=PREMESTITEV.PRIJAVA_ID'
      '  AND PRIJAVA.OBRAT_ID=PREMESTITEV.OBRAT_ID'
      
        '  AND PREMESTITEV.VRSTA_STORITVE=3 AND PREMESTITEV.PRIJAVLJEN<>'#39 +
        'S'#39
      '  AND PREMESTITEV.STATUS='#39'A'#39
      '  AND PREMESTITEV.PROSTOR_ID=:Soba'
      '  AND PREMESTITEV.OBRAT_ID=:Obrat'
      '  AND PRIJAVA.TIP_PK_ID = TIP_PRODKANAL.TIP_PK_ID(+))'
      'union all'
      
        '(select '#39'N'#39' as PRIJ_ODJ, GOST.NAZIV ImeGosta, DRZAVA.OZNAKA Drza' +
        'va,'
      
        '       cast(SubStr(case when GOST.CRM=1 then CRMRAZRED.OPIS end,' +
        ' 1,10) as char(10)) CRM,'
      
        '       cast(SubStr(case when GOST.STALNOST=1 OR STATUS_GOSTA.NAZ' +
        'IV='#39'Otrok'#39' then null else STATUS_GOSTA.NAZIV end, 1,20) as char(' +
        '20)) as Status,'
      '       PRIJAVA.SKUPINA_ID, PARTNER.NAZIV Skupina,'
      
        '       PREMESTITEV.PROSTOR_ID Soba, TRUNC(PRIJAVA.DAT_PRI) Priho' +
        'd, PRIJAVA.DAT_ODH Odhod,'
      '       PRIJAVA.TIP_OBROK_P, PRIJAVA.TIP_OBROK_O,'
      '       PRIJAVA.REZERVACIJA_ID, PRIJAVA.POSTAVKA_ID,'
      '       PRIJAVA.POGODBA_ID, PREMESTITEV.POGODBA_ID as CENIK_ID,'
      '       PRIJAVA.TIP_GOST_ID, TIP_GOST.NAZIV TipGosta,'
      '       PRIJAVA.TIP_PROGRAM_ID, TIP_PROGRAM.NAZIV TipPrograma,'
      '       GOST.NAS_ULICA Naslov,'
      '       (GOST.NAS_POSTA || '#39' '#39' || GOST.NAS_KRAJ) as Kraj,'
      
        '       cast(SubStr(TO_CHAR(GOST.DAT_ROJSTVA,'#39'DD.MM.YYYY'#39') || '#39' '#39 +
        ' || GOST.KRAJ_ROJSTVA, 1,30) as char(30)) as Rojen, GOST.DAT_ROJ' +
        'STVA,'
      
        '       case when Trunc(MONTHS_BETWEEN( SysDate, GOST.DAT_ROJSTVA' +
        ')/12)<=18 then Trunc(MONTHS_BETWEEN( SysDate, GOST.DAT_ROJSTVA)/' +
        '12) end as Starost,'
      
        '       PRIJAVA.OPOMBA OpombaPrij, GOST.OPOMBA OpombaGosta, PRIJA' +
        'VA.ALI_ZASEDA_LEZ, PRIJAVA.FIKSNA_CENA,'
      
        '       PRIJAVA.PRIJAVLJEN, PRIJAVA.PRIJAVA_ID Prijava, PRIJAVA.P' +
        'LACILO_ID, OSEBJE.NAZIV, GOST.GOST_ID Gost, 1 AS CNT, PRIJAVA.TI' +
        'P_PK_ID, TIP_PRODKANAL.NAZIV AS TIP_PK'
      
        'from PRIJAVA_ODJAVA, PREMESTITEV,PRIJAVA, GOST, PARTNER, DRZAVA,' +
        ' TIP_GOST, TIP_PROGRAM, OSEBJE, STATUS_GOSTA,CRMRAZRED,TIP_PRODK' +
        'ANAL'
      
        'where GOST.STALNOST=STATUS_GOSTA.STATUS_GOSTA_ID and GOST.NIVO_C' +
        'LANSTVA=CRMRAZRED.CRM_RAZRED_ID(+)'
      '  AND PRIJAVA.SKUPINA_ID=PARTNER.PARTNER_ID(+)'
      '  AND PRIJAVA.TIP_GOST_ID=TIP_GOST.TIP_GOST_ID(+)'
      '  AND PRIJAVA.TIP_PROGRAM_ID=TIP_PROGRAM.TIP_PROGRAM_ID(+)'
      '  AND PRIJAVA.OSEBA_ID = OSEBJE.OSEBA_ID(+)'
      '  AND nvl(GOST.DRZAVA_ID,0) = DRZAVA.DRZAVA_ID(+)'
      '  AND PRIJAVA.GOST_ID=GOST.GOST_ID(+)'
      '  AND PRIJAVA.OBRAT_ID=PREMESTITEV.OBRAT_ID'
      '  AND PRIJAVA.PRIJAVA_ID=PREMESTITEV.PRIJAVA_ID'
      '  AND PREMESTITEV.VRSTA_STORITVE=3'
      '  AND PREMESTITEV.STATUS='#39'A'#39
      '  AND PRIJAVA_ODJAVA.PRIJAVA_ID_ODJ=PREMESTITEV.PRIJAVA_ID'
      '  AND PRIJAVA_ODJAVA.PRIJAVA_ID in (select PRIJAVA.PRIJAVA_ID'
      '                                    from PREMESTITEV,PRIJAVA'
      
        '                                    where PRIJAVA.PRIJAVA_ID=PRE' +
        'MESTITEV.PRIJAVA_ID'
      
        '                                      AND PRIJAVA.OBRAT_ID=PREME' +
        'STITEV.OBRAT_ID'
      '                                      AND PRIJAVA.PRIJAVLJEN='#39'D'#39
      
        '                                      AND PREMESTITEV.VRSTA_STOR' +
        'ITVE=3 AND PREMESTITEV.PRIJAVLJEN='#39'D'#39
      '                                      AND PREMESTITEV.STATUS='#39'A'#39
      
        '                                      AND PREMESTITEV.PROSTOR_ID' +
        '=:Soba'
      
        '                                      AND PREMESTITEV.OBRAT_ID=:' +
        'Obrat)'
      '  AND PRIJAVA.TIP_PK_ID = TIP_PRODKANAL.TIP_PK_ID(+))'
      'ORDER BY PRIJAVA')
    Left = 580
    Top = 42
    ParamData = <
      item
        Name = 'Soba'
        DataType = ftInteger
        ParamType = ptInput
        Value = 116
      end
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
        Value = 2101011
      end>
  end
  object sqlJaGosti_S: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        '(select '#39'D'#39' as PRIJ_ODJ, GOST.NAZIV ImeGosta, DRZAVA.OZNAKA Drza' +
        'va,'
      '       cast('#39' '#39' as char(10)) CRM,'
      
        '       cast(SubStr(case when GOST.STALNOST=1 OR STATUS_GOSTA.NAZ' +
        'IV='#39'Otrok'#39' then null else STATUS_GOSTA.NAZIV end, 1,20) as char(' +
        '20)) as Status,'
      '       PRIJAVA.SKUPINA_ID, PARTNER.NAZIV Skupina,'
      
        '       PREMESTITEV.PROSTOR_ID Soba, TRUNC(PRIJAVA.DAT_PRI) Priho' +
        'd, PRIJAVA.DAT_ODH Odhod,'
      '       PRIJAVA.TIP_OBROK_P, PRIJAVA.TIP_OBROK_O,'
      '       PRIJAVA.REZERVACIJA_ID, PRIJAVA.POSTAVKA_ID,'
      '       PRIJAVA.POGODBA_ID, PREMESTITEV.POGODBA_ID as CENIK_ID,'
      '       PRIJAVA.TIP_GOST_ID, TIP_GOST.NAZIV TipGosta,'
      '       PRIJAVA.TIP_PROGRAM_ID, TIP_PROGRAM.NAZIV TipPrograma,'
      
        '       GOST.NAS_ULICA Naslov, (GOST.NAS_POSTA || '#39' '#39' || GOST.NAS' +
        '_KRAJ) as Kraj,'
      
        '       cast(SubStr(TO_CHAR(GOST.DAT_ROJSTVA,'#39'DD.MM.YYYY'#39') || '#39' '#39 +
        ' || GOST.KRAJ_ROJSTVA, 1,30) as char(30)) as Rojen, GOST.DAT_ROJ' +
        'STVA,'
      
        '       case when Trunc(MONTHS_BETWEEN( SysDate, GOST.DAT_ROJSTVA' +
        ')/12)<=18 then Trunc(MONTHS_BETWEEN( SysDate, GOST.DAT_ROJSTVA)/' +
        '12) end as Starost,'
      
        '       PRIJAVA.OPOMBA OpombaPrij, GOST.OPOMBA OpombaGosta, PRIJA' +
        'VA.ALI_ZASEDA_LEZ, PRIJAVA.FIKSNA_CENA,'
      
        '       PRIJAVA.PRIJAVLJEN, PRIJAVA.PRIJAVA_ID Prijava, PRIJAVA.P' +
        'LACILO_ID, OSEBJE.NAZIV, GOST.GOST_ID Gost, 1.0 AS CNT, PRIJAVA.' +
        'TIP_PK_ID, TIP_PRODKANAL.NAZIV AS TIP_PK'
      
        'from PREMESTITEV,PRIJAVA, GOST, PARTNER, DRZAVA, TIP_GOST, TIP_P' +
        'ROGRAM, OSEBJE, STATUS_GOSTA,TIP_PRODKANAL'
      'where GOST.STALNOST=STATUS_GOSTA.STATUS_GOSTA_ID'
      '  AND nvl(GOST.DRZAVA_ID,0) = DRZAVA.DRZAVA_ID(+)'
      '  AND PRIJAVA.GOST_ID=GOST.GOST_ID(+)'
      '  AND PRIJAVA.SKUPINA_ID=PARTNER.PARTNER_ID(+)'
      '  AND PRIJAVA.TIP_GOST_ID=TIP_GOST.TIP_GOST_ID(+)'
      '  AND PRIJAVA.TIP_PROGRAM_ID=TIP_PROGRAM.TIP_PROGRAM_ID(+)'
      '  AND PRIJAVA.OSEBA_ID = OSEBJE.OSEBA_ID(+)'
      '  AND PRIJAVA.PRIJAVLJEN='#39'D'#39
      '  AND PRIJAVA.PRIJAVA_ID=PREMESTITEV.PRIJAVA_ID'
      '  AND PRIJAVA.OBRAT_ID=PREMESTITEV.OBRAT_ID'
      
        '  AND PREMESTITEV.VRSTA_STORITVE=3 AND PREMESTITEV.PRIJAVLJEN<>'#39 +
        'S'#39
      '  AND PREMESTITEV.STATUS='#39'A'#39
      '  AND PREMESTITEV.PROSTOR_ID=:Soba'
      '  AND PREMESTITEV.OBRAT_ID=:Obrat'
      '  AND PRIJAVA.TIP_PK_ID = TIP_PRODKANAL.TIP_PK_ID(+))'
      'union all'
      
        '(select '#39'N'#39' as PRIJ_ODJ, GOST.NAZIV ImeGosta, DRZAVA.OZNAKA Drza' +
        'va,'
      '       cast('#39' '#39' as char(10)) CRM,'
      
        '       cast(SubStr(case when GOST.STALNOST=1 OR STATUS_GOSTA.NAZ' +
        'IV='#39'Otrok'#39' then null else STATUS_GOSTA.NAZIV end, 1,20) as char(' +
        '20)) as Status,'
      '       PRIJAVA.SKUPINA_ID, PARTNER.NAZIV Skupina,'
      
        '       PREMESTITEV.PROSTOR_ID Soba, TRUNC(PRIJAVA.DAT_PRI) Priho' +
        'd, PRIJAVA.DAT_ODH Odhod,'
      '       PRIJAVA.TIP_OBROK_P, PRIJAVA.TIP_OBROK_O,'
      '       PRIJAVA.REZERVACIJA_ID, PRIJAVA.POSTAVKA_ID,'
      '       PRIJAVA.POGODBA_ID, PREMESTITEV.POGODBA_ID as CENIK_ID,'
      '       PRIJAVA.TIP_GOST_ID, TIP_GOST.NAZIV TipGosta,'
      '       PRIJAVA.TIP_PROGRAM_ID, TIP_PROGRAM.NAZIV TipPrograma,'
      '       GOST.NAS_ULICA Naslov,'
      '       (GOST.NAS_POSTA || '#39' '#39' || GOST.NAS_KRAJ) as Kraj,'
      
        '       cast(SubStr(TO_CHAR(GOST.DAT_ROJSTVA,'#39'DD.MM.YYYY'#39') || '#39' '#39 +
        ' || GOST.KRAJ_ROJSTVA, 1,30) as char(30)) as Rojen, GOST.DAT_ROJ' +
        'STVA,'
      
        '       case when Trunc(MONTHS_BETWEEN( SysDate, GOST.DAT_ROJSTVA' +
        ')/12)<=18 then Trunc(MONTHS_BETWEEN( SysDate, GOST.DAT_ROJSTVA)/' +
        '12) end as Starost,'
      
        '       PRIJAVA.OPOMBA OpombaPrij, GOST.OPOMBA OpombaGosta, PRIJA' +
        'VA.ALI_ZASEDA_LEZ, PRIJAVA.FIKSNA_CENA,'
      
        '       PRIJAVA.PRIJAVLJEN, PRIJAVA.PRIJAVA_ID Prijava, PRIJAVA.P' +
        'LACILO_ID, OSEBJE.NAZIV, GOST.GOST_ID Gost, 1 AS CNT, PRIJAVA.TI' +
        'P_PK_ID, TIP_PRODKANAL.NAZIV AS TIP_PK'
      
        'from PRIJAVA_ODJAVA, PREMESTITEV,PRIJAVA, GOST, PARTNER, DRZAVA,' +
        ' TIP_GOST, TIP_PROGRAM, OSEBJE, STATUS_GOSTA,TIP_PRODKANAL'
      'where GOST.STALNOST=STATUS_GOSTA.STATUS_GOSTA_ID'
      '  AND PRIJAVA.SKUPINA_ID=PARTNER.PARTNER_ID(+)'
      '  AND PRIJAVA.TIP_GOST_ID=TIP_GOST.TIP_GOST_ID(+)'
      '  AND PRIJAVA.TIP_PROGRAM_ID=TIP_PROGRAM.TIP_PROGRAM_ID(+)'
      '  AND PRIJAVA.OSEBA_ID = OSEBJE.OSEBA_ID(+)'
      '  AND nvl(GOST.DRZAVA_ID,0) = DRZAVA.DRZAVA_ID(+)'
      '  AND PRIJAVA.GOST_ID=GOST.GOST_ID(+)'
      '  AND PRIJAVA.OBRAT_ID=PREMESTITEV.OBRAT_ID'
      '  AND PRIJAVA.PRIJAVA_ID=PREMESTITEV.PRIJAVA_ID'
      '  AND PREMESTITEV.VRSTA_STORITVE=3'
      '  AND PREMESTITEV.STATUS='#39'A'#39
      '  AND PRIJAVA_ODJAVA.PRIJAVA_ID_ODJ=PREMESTITEV.PRIJAVA_ID'
      '  AND PRIJAVA_ODJAVA.PRIJAVA_ID in (select PRIJAVA.PRIJAVA_ID'
      '                                    from PREMESTITEV,PRIJAVA'
      
        '                                    where PRIJAVA.PRIJAVA_ID=PRE' +
        'MESTITEV.PRIJAVA_ID'
      
        '                                      AND PRIJAVA.OBRAT_ID=PREME' +
        'STITEV.OBRAT_ID'
      '                                      AND PRIJAVA.PRIJAVLJEN='#39'D'#39
      
        '                                      AND PREMESTITEV.VRSTA_STOR' +
        'ITVE=3 AND PREMESTITEV.PRIJAVLJEN='#39'D'#39
      '                                      AND PREMESTITEV.STATUS='#39'A'#39
      
        '                                      AND PREMESTITEV.PROSTOR_ID' +
        '=:Soba'
      
        '                                      AND PREMESTITEV.OBRAT_ID=:' +
        'Obrat)'
      '  AND PRIJAVA.TIP_PK_ID = TIP_PRODKANAL.TIP_PK_ID(+))'
      'ORDER BY PRIJAVA')
    Left = 664
    Top = 42
    ParamData = <
      item
        Name = 'Soba'
        DataType = ftInteger
        ParamType = ptInput
        Value = 116
      end
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
        Value = 2101011
      end>
  end
  object sqlJaGosti: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        '(select '#39'D'#39' as PRIJ_ODJ, GOST.NAZIV ImeGosta, DRZAVA.OZNAKA Drza' +
        'va,'
      
        '       cast('#39' '#39' as char(10)) CRM, cast('#39' '#39' as char(20)) as Statu' +
        's,'
      '       PRIJAVA.SKUPINA_ID, PARTNER.NAZIV Skupina,'
      
        '       PREMESTITEV.PROSTOR_ID Soba, TRUNC(PRIJAVA.DAT_PRI) Priho' +
        'd, PRIJAVA.DAT_ODH Odhod,'
      '       PRIJAVA.TIP_OBROK_P, PRIJAVA.TIP_OBROK_O,'
      '       PRIJAVA.REZERVACIJA_ID, PRIJAVA.POSTAVKA_ID,'
      '       PRIJAVA.POGODBA_ID, PREMESTITEV.POGODBA_ID as CENIK_ID,'
      '       PRIJAVA.TIP_GOST_ID, TIP_GOST.NAZIV TipGosta,'
      '       PRIJAVA.TIP_PROGRAM_ID, TIP_PROGRAM.NAZIV TipPrograma,'
      
        '       GOST.NAS_ULICA Naslov, (GOST.NAS_POSTA || '#39' '#39' || GOST.NAS' +
        '_KRAJ) as Kraj,'
      
        '       cast(SubStr(TO_CHAR(GOST.DAT_ROJSTVA,'#39'DD.MM.YYYY'#39') || '#39' '#39 +
        ' || GOST.KRAJ_ROJSTVA, 1,30) as char(30)) as Rojen, GOST.DAT_ROJ' +
        'STVA,'
      
        '       case when Trunc(MONTHS_BETWEEN( SysDate, GOST.DAT_ROJSTVA' +
        ')/12)<=18 then Trunc(MONTHS_BETWEEN( SysDate, GOST.DAT_ROJSTVA)/' +
        '12) end as Starost,'
      
        '       PRIJAVA.OPOMBA OpombaPrij, GOST.OPOMBA OpombaGosta, PRIJA' +
        'VA.ALI_ZASEDA_LEZ, PRIJAVA.FIKSNA_CENA,'
      
        '       PRIJAVA.PRIJAVLJEN, PRIJAVA.PRIJAVA_ID Prijava, PRIJAVA.P' +
        'LACILO_ID, OSEBJE.NAZIV, GOST.GOST_ID Gost, 1.0 AS CNT, PRIJAVA.' +
        'TIP_PK_ID, TIP_PRODKANAL.NAZIV AS TIP_PK'
      
        'from PREMESTITEV,PRIJAVA, GOST, PARTNER, DRZAVA, TIP_GOST, TIP_P' +
        'ROGRAM, OSEBJE,TIP_PRODKANAL'
      'where nvl(GOST.DRZAVA_ID,0) = DRZAVA.DRZAVA_ID(+)'
      '  AND PRIJAVA.GOST_ID=GOST.GOST_ID(+)'
      '  AND PRIJAVA.SKUPINA_ID=PARTNER.PARTNER_ID(+)'
      '  AND PRIJAVA.TIP_GOST_ID=TIP_GOST.TIP_GOST_ID(+)'
      '  AND PRIJAVA.TIP_PROGRAM_ID=TIP_PROGRAM.TIP_PROGRAM_ID(+)'
      '  AND PRIJAVA.OSEBA_ID = OSEBJE.OSEBA_ID(+)'
      '  AND PRIJAVA.PRIJAVLJEN='#39'D'#39
      '  AND PRIJAVA.PRIJAVA_ID=PREMESTITEV.PRIJAVA_ID'
      '  AND PRIJAVA.OBRAT_ID=PREMESTITEV.OBRAT_ID'
      
        '  AND PREMESTITEV.VRSTA_STORITVE=3 AND PREMESTITEV.PRIJAVLJEN<>'#39 +
        'S'#39
      '  AND PREMESTITEV.STATUS='#39'A'#39
      '  AND PREMESTITEV.PROSTOR_ID=:Soba'
      '  AND PREMESTITEV.OBRAT_ID=:Obrat'
      '  AND PRIJAVA.TIP_PK_ID = TIP_PRODKANAL.TIP_PK_ID(+))'
      'union all'
      
        '(select '#39'N'#39' as PRIJ_ODJ, GOST.NAZIV ImeGosta, DRZAVA.OZNAKA Drza' +
        'va,'
      
        '       cast('#39' '#39' as char(10)) CRM, cast('#39' '#39' as char(20)) as Statu' +
        's,'
      '       PRIJAVA.SKUPINA_ID, PARTNER.NAZIV Skupina,'
      
        '       PREMESTITEV.PROSTOR_ID Soba, TRUNC(PRIJAVA.DAT_PRI) Priho' +
        'd, PRIJAVA.DAT_ODH Odhod,'
      '       PRIJAVA.TIP_OBROK_P, PRIJAVA.TIP_OBROK_O,'
      '       PRIJAVA.REZERVACIJA_ID, PRIJAVA.POSTAVKA_ID,'
      '       PRIJAVA.POGODBA_ID, PREMESTITEV.POGODBA_ID as CENIK_ID,'
      '       PRIJAVA.TIP_GOST_ID, TIP_GOST.NAZIV TipGosta,'
      '       PRIJAVA.TIP_PROGRAM_ID, TIP_PROGRAM.NAZIV TipPrograma,'
      '       GOST.NAS_ULICA Naslov,'
      '       (GOST.NAS_POSTA || '#39' '#39' || GOST.NAS_KRAJ) as Kraj,'
      
        '       cast(SubStr(TO_CHAR(GOST.DAT_ROJSTVA,'#39'DD.MM.YYYY'#39') || '#39' '#39 +
        ' || GOST.KRAJ_ROJSTVA, 1,30) as char(30)) as Rojen, GOST.DAT_ROJ' +
        'STVA,'
      
        '       case when Trunc(MONTHS_BETWEEN( SysDate, GOST.DAT_ROJSTVA' +
        ')/12)<=18 then Trunc(MONTHS_BETWEEN( SysDate, GOST.DAT_ROJSTVA)/' +
        '12) end as Starost,'
      
        '       PRIJAVA.OPOMBA OpombaPrij, GOST.OPOMBA OpombaGosta, PRIJA' +
        'VA.ALI_ZASEDA_LEZ, PRIJAVA.FIKSNA_CENA,'
      
        '       PRIJAVA.PRIJAVLJEN, PRIJAVA.PRIJAVA_ID Prijava, PRIJAVA.P' +
        'LACILO_ID, OSEBJE.NAZIV, GOST.GOST_ID Gost, 1 AS CNT, PRIJAVA.TI' +
        'P_PK_ID, TIP_PRODKANAL.NAZIV AS TIP_PK'
      
        'from PRIJAVA_ODJAVA, PREMESTITEV,PRIJAVA, GOST, PARTNER, DRZAVA,' +
        ' TIP_GOST, TIP_PROGRAM, OSEBJE,TIP_PRODKANAL'
      'where PRIJAVA.SKUPINA_ID=PARTNER.PARTNER_ID(+)'
      '  AND PRIJAVA.TIP_GOST_ID=TIP_GOST.TIP_GOST_ID(+)'
      '  AND PRIJAVA.TIP_PROGRAM_ID=TIP_PROGRAM.TIP_PROGRAM_ID(+)'
      '  AND PRIJAVA.OSEBA_ID = OSEBJE.OSEBA_ID(+)'
      '  AND nvl(GOST.DRZAVA_ID,0) = DRZAVA.DRZAVA_ID(+)'
      '  AND PRIJAVA.GOST_ID=GOST.GOST_ID(+)'
      '  AND PRIJAVA.OBRAT_ID=PREMESTITEV.OBRAT_ID'
      '  AND PRIJAVA.PRIJAVA_ID=PREMESTITEV.PRIJAVA_ID'
      '  AND PREMESTITEV.VRSTA_STORITVE=3'
      '  AND PREMESTITEV.STATUS='#39'A'#39
      '  AND PRIJAVA_ODJAVA.PRIJAVA_ID_ODJ=PREMESTITEV.PRIJAVA_ID'
      '  AND PRIJAVA_ODJAVA.PRIJAVA_ID in (select PRIJAVA.PRIJAVA_ID'
      '                                    from PREMESTITEV,PRIJAVA'
      
        '                                    where PRIJAVA.PRIJAVA_ID=PRE' +
        'MESTITEV.PRIJAVA_ID'
      
        '                                      AND PRIJAVA.OBRAT_ID=PREME' +
        'STITEV.OBRAT_ID'
      '                                      AND PRIJAVA.PRIJAVLJEN='#39'D'#39
      
        '                                      AND PREMESTITEV.VRSTA_STOR' +
        'ITVE=3 AND PREMESTITEV.PRIJAVLJEN='#39'D'#39
      '                                      AND PREMESTITEV.STATUS='#39'A'#39
      
        '                                      AND PREMESTITEV.PROSTOR_ID' +
        '=:Soba'
      
        '                                      AND PREMESTITEV.OBRAT_ID=:' +
        'Obrat)'
      '  AND PRIJAVA.TIP_PK_ID = TIP_PRODKANAL.TIP_PK_ID(+))'
      'ORDER BY PRIJAVA')
    Left = 734
    Top = 40
    ParamData = <
      item
        Name = 'Soba'
        DataType = ftInteger
        ParamType = ptInput
        Value = 116
      end
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
        Value = 2101011
      end>
  end
  object sqlJaG_MsSQL: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select '#39'D'#39' as PRIJ_ODJ, GOST.NAZIV ImeGosta, DRZAVA.OZNAKA Drzav' +
        'a,'
      '       SUBSTRING(TIP_STALNOSTI.NAZIV,1,10) as CRM,'
      
        '       SUBSTRING(CASE GOST.STALNOST WHEN 1 THEN null ELSE CASE S' +
        'TATUS_GOSTA.NAZIV WHEN '#39'Otrok'#39' THEN null ELSE STATUS_GOSTA.NAZIV' +
        ' END END ,1,20) as Status,'
      '       PRIJAVA.SKUPINA_ID, PARTNER.NAZIV Skupina,'
      
        '       PREMESTITEV.PROSTOR_ID Soba, TRUNC(PRIJAVA.DAT_PRI) Priho' +
        'd, PRIJAVA.DAT_ODH Odhod,'
      '       PRIJAVA.TIP_OBROK_P, PRIJAVA.TIP_OBROK_O,'
      '       PRIJAVA.REZERVACIJA_ID, PRIJAVA.POSTAVKA_ID,'
      '       PRIJAVA.POGODBA_ID, PREMESTITEV.POGODBA_ID as CENIK_ID,'
      '       PRIJAVA.TIP_GOST_ID, TIP_GOST.NAZIV TipGosta,'
      '       PRIJAVA.TIP_PROGRAM_ID, TIP_PROGRAM.NAZIV TipPrograma,'
      
        '       GOST.NAS_ULICA Naslov, (GOST.NAS_POSTA || '#39' '#39' || GOST.NAS' +
        '_KRAJ) Kraj,'
      
        '       SUBSTR((TO_CHAR(GOST.DAT_ROJSTVA,'#39'DD.MM.YYYY'#39') || '#39' '#39' || ' +
        'GOST.KRAJ_ROJSTVA),1,30) Rojen, GOST.DAT_ROJSTVA,'
      
        '       cast(case when DATEDIFF(month, GOST.DAT_ROJSTVA, GetDate(' +
        '))/12<=18 then DATEDIFF(month, GOST.DAT_ROJSTVA, GetDate())/12 e' +
        'nd as float) as Starost,'
      
        '       PRIJAVA.OPOMBA OpombaPrij, GOST.OPOMBA OpombaGosta, PRIJA' +
        'VA.ALI_ZASEDA_LEZ, PRIJAVA.FIKSNA_CENA,'
      
        '       PRIJAVA.PRIJAVLJEN, PRIJAVA.PRIJAVA_ID Prijava, PRIJAVA.P' +
        'LACILO_ID, OSEBJE.NAZIV, GOST.GOST_ID Gost, 1.0 AS CNT,'
      '       PRIJAVA.TIP_PK_ID, TIP_PRODKANAL.NAZIV AS TIP_PK'
      'from   PRIJAVA'
      
        '        inner join PREMESTITEV on PREMESTITEV.OBRAT_ID = PRIJAVA' +
        '.OBRAT_ID'
      
        '                              AND PREMESTITEV.PRIJAVA_ID = PRIJA' +
        'VA.PRIJAVA_ID'
      '                              AND PREMESTITEV.VRSTA_STORITVE = 3'
      '                              AND PREMESTITEV.PRIJAVLJEN = '#39'D'#39
      '                              AND PREMESTITEV.STATUS = '#39'A'#39
      
        '        LEFT OUTER JOIN PARTNER ON PRIJAVA.SKUPINA_ID = PARTNER.' +
        'PARTNER_ID'
      
        '        LEFT OUTER JOIN TIP_GOST ON PRIJAVA.TIP_GOST_ID = TIP_GO' +
        'ST.TIP_GOST_ID'
      
        '        LEFT OUTER JOIN OSEBJE ON PRIJAVA.OSEBA_ID = OSEBJE.OSEB' +
        'A_ID'
      
        '        LEFT OUTER JOIN TIP_PROGRAM ON PRIJAVA.TIP_PROGRAM_ID = ' +
        'TIP_PROGRAM.TIP_PROGRAM_ID'
      
        #9#9'    LEFT OUTER JOIN TIP_PRODKANAL ON PRIJAVA.TIP_PK_ID = TIP_P' +
        'RODKANAL.TIP_PK_ID'
      '    '#9#9'INNER JOIN GOST ON GOST.GOST_ID = PRIJAVA.GOST_ID'
      
        #9#9'    LEFT OUTER JOIN TIP_STALNOSTI ON TIP_STALNOSTI.TIP_STALNOS' +
        'TI_ID = GOST.TIP_STALNOSTI_ID'
      
        '        LEFT OUTER JOIN DRZAVA ON GOST.DRZAVA_ID = DRZAVA.DRZAVA' +
        '_ID'
      
        #9#9'    INNER JOIN STATUS_GOSTA ON GOST.STALNOST = STATUS_GOSTA.ST' +
        'ATUS_GOSTA_ID'
      'where PRIJAVA.PRIJAVLJEN='#39'D'#39
      '  AND PREMESTITEV.OBRAT_ID=:Obrat'
      '  AND PREMESTITEV.PROSTOR_ID=:Soba'
      'union all'
      
        'select '#39'N'#39' as PRIJ_ODJ, GOST.NAZIV ImeGosta, DRZAVA.OZNAKA Drzav' +
        'a,'
      '       SUBSTRING(TIP_STALNOSTI.NAZIV,1,10) as CRM,'
      
        '       SUBSTRING(CASE GOST.STALNOST WHEN 1 THEN null ELSE CASE S' +
        'TATUS_GOSTA.NAZIV WHEN '#39'Otrok'#39' THEN null ELSE STATUS_GOSTA.NAZIV' +
        ' END END ,1,20) as Status,'
      '       PRIJAVA.SKUPINA_ID, PARTNER.NAZIV Skupina,'
      
        '       PREMESTITEV.PROSTOR_ID Soba, TRUNC(PRIJAVA.DAT_PRI) Priho' +
        'd, PRIJAVA.DAT_ODH Odhod,'
      '       PRIJAVA.TIP_OBROK_P, PRIJAVA.TIP_OBROK_O,'
      '       PRIJAVA.REZERVACIJA_ID, PRIJAVA.POSTAVKA_ID,'
      '       PRIJAVA.POGODBA_ID, PREMESTITEV.POGODBA_ID as CENIK_ID,'
      '       PRIJAVA.TIP_GOST_ID, TIP_GOST.NAZIV TipGosta,'
      '       PRIJAVA.TIP_PROGRAM_ID, TIP_PROGRAM.NAZIV TipPrograma,'
      
        '       GOST.NAS_ULICA Naslov, (GOST.NAS_POSTA || '#39' '#39' || GOST.NAS' +
        '_KRAJ) Kraj,'
      
        '       SUBSTR((TO_CHAR(GOST.DAT_ROJSTVA,'#39'DD.MM.YYYY'#39') || '#39' '#39' || ' +
        'GOST.KRAJ_ROJSTVA),1,30) Rojen, GOST.DAT_ROJSTVA,'
      
        '       cast(case when DATEDIFF(month, GOST.DAT_ROJSTVA, GetDate(' +
        '))/12<=18 then DATEDIFF(month, GOST.DAT_ROJSTVA, GetDate())/12 e' +
        'nd as float) as Starost,'
      
        '       PRIJAVA.OPOMBA OpombaPrij, GOST.OPOMBA OpombaGosta, PRIJA' +
        'VA.ALI_ZASEDA_LEZ, PRIJAVA.FIKSNA_CENA,'
      
        '       PRIJAVA.PRIJAVLJEN, PRIJAVA.PRIJAVA_ID Prijava, PRIJAVA.P' +
        'LACILO_ID, OSEBJE.NAZIV, GOST.GOST_ID Gost, 1.0 AS CNT,'
      '       PRIJAVA.TIP_PK_ID, TIP_PRODKANAL.NAZIV AS TIP_PK'
      'from   PRIJAVA_ODJAVA'
      
        '        inner join PRIJAVA on PRIJAVA_ODJAVA.PRIJAVA_ID_ODJ = PR' +
        'IJAVA.PRIJAVA_ID'
      
        '        inner join PREMESTITEV on PREMESTITEV.OBRAT_ID = PRIJAVA' +
        '.OBRAT_ID'
      
        '                              AND PREMESTITEV.PRIJAVA_ID = PRIJA' +
        'VA.PRIJAVA_ID'
      '            '#9#9#9#9#9#9'      AND PREMESTITEV.VRSTA_STORITVE = 3'
      '                              AND PREMESTITEV.STATUS = '#39'A'#39
      
        '        LEFT OUTER JOIN PARTNER ON PRIJAVA.SKUPINA_ID = PARTNER.' +
        'PARTNER_ID'
      
        '        LEFT OUTER JOIN TIP_GOST ON PRIJAVA.TIP_GOST_ID = TIP_GO' +
        'ST.TIP_GOST_ID'
      
        '        LEFT OUTER JOIN OSEBJE ON PRIJAVA.OSEBA_ID = OSEBJE.OSEB' +
        'A_ID'
      
        '        LEFT OUTER JOIN TIP_PROGRAM ON PRIJAVA.TIP_PROGRAM_ID = ' +
        'TIP_PROGRAM.TIP_PROGRAM_ID'
      
        '    '#9#9'LEFT OUTER JOIN TIP_PRODKANAL ON PRIJAVA.TIP_PK_ID = TIP_P' +
        'RODKANAL.TIP_PK_ID'
      #9#9'    INNER JOIN GOST ON GOST.GOST_ID = PRIJAVA.GOST_ID'
      
        #9#9'    LEFT OUTER JOIN TIP_STALNOSTI ON TIP_STALNOSTI.TIP_STALNOS' +
        'TI_ID = GOST.TIP_STALNOSTI_ID'
      
        '        LEFT OUTER JOIN DRZAVA ON GOST.DRZAVA_ID = DRZAVA.DRZAVA' +
        '_ID'
      
        #9#9'    INNER JOIN STATUS_GOSTA ON GOST.STALNOST = STATUS_GOSTA.ST' +
        'ATUS_GOSTA_ID'
      'where PRIJAVA_ODJAVA.PRIJAVA_ID in (select PRIJAVA.PRIJAVA_ID'
      '                                    from PREMESTITEV,PRIJAVA'
      
        '                                    where PRIJAVA.PRIJAVA_ID=PRE' +
        'MESTITEV.PRIJAVA_ID'
      
        '                                      AND PRIJAVA.OBRAT_ID=PREME' +
        'STITEV.OBRAT_ID'
      '                                      AND PRIJAVA.PRIJAVLJEN='#39'D'#39
      
        '                                      AND PREMESTITEV.VRSTA_STOR' +
        'ITVE=3 AND PREMESTITEV.PRIJAVLJEN='#39'D'#39
      '                                      AND PREMESTITEV.STATUS='#39'A'#39
      
        '                                      AND PREMESTITEV.PROSTOR_ID' +
        '=:Soba'
      
        '                                      AND PREMESTITEV.OBRAT_ID=:' +
        'Obrat)'
      ''
      ''
      ''
      ''
      ''
      
        'select '#39'D'#39' as PRIJ_ODJ, GOST.NAZIV ImeGosta, DRZAVA.OZNAKA Drzav' +
        'a,'
      '       SUBSTRING(TIP_STALNOSTI.NAZIV,1,10) as CRM,'
      
        '       SUBSTRING(CASE GOST.STALNOST WHEN 1 THEN null ELSE CASE S' +
        'TATUS_GOSTA.NAZIV WHEN '#39'Otrok'#39' THEN null ELSE STATUS_GOSTA.NAZIV' +
        ' END END ,1,20) as Status,'
      '       PRIJAVA.SKUPINA_ID, PARTNER.NAZIV Skupina,'
      
        '       PREMESTITEV.PROSTOR_ID Soba, TRUNC(PRIJAVA.DAT_PRI) Priho' +
        'd, PRIJAVA.DAT_ODH Odhod,'
      '       PRIJAVA.TIP_OBROK_P, PRIJAVA.TIP_OBROK_O,'
      '       PRIJAVA.REZERVACIJA_ID, PRIJAVA.POSTAVKA_ID,'
      '       PRIJAVA.POGODBA_ID, PREMESTITEV.POGODBA_ID as CENIK_ID,'
      '       PRIJAVA.TIP_GOST_ID, TIP_GOST.NAZIV TipGosta,'
      '       PRIJAVA.TIP_PROGRAM_ID, TIP_PROGRAM.NAZIV TipPrograma,'
      
        '       GOST.NAS_ULICA Naslov, (GOST.NAS_POSTA || '#39' '#39' || GOST.NAS' +
        '_KRAJ) Kraj,'
      
        '       SUBSTR((TO_CHAR(GOST.DAT_ROJSTVA,'#39'DD.MM.YYYY'#39') || '#39' '#39' || ' +
        'GOST.KRAJ_ROJSTVA),1,30) Rojen, GOST.DAT_ROJSTVA,'
      
        '       cast(case when DATEDIFF(month, GOST.DAT_ROJSTVA, GetDate(' +
        '))/12<=18 then DATEDIFF(month, GOST.DAT_ROJSTVA, GetDate())/12 e' +
        'nd as float) as Starost,'
      
        '       PRIJAVA.OPOMBA OpombaPrij, GOST.OPOMBA OpombaGosta, PRIJA' +
        'VA.ALI_ZASEDA_LEZ, PRIJAVA.FIKSNA_CENA,'
      
        '       PRIJAVA.PRIJAVLJEN, PRIJAVA.PRIJAVA_ID Prijava, PRIJAVA.P' +
        'LACILO_ID, OSEBJE.NAZIV, GOST.GOST_ID Gost, 1.0 AS CNT,'
      '       PRIJAVA.TIP_PK_ID, TIP_PRODKANAL.NAZIV AS TIP_PK'
      
        'from   PRIJAVA  LEFT OUTER JOIN PARTNER ON PRIJAVA.SKUPINA_ID=PA' +
        'RTNER.PARTNER_ID'
      
        '                LEFT OUTER JOIN TIP_GOST ON PRIJAVA.TIP_GOST_ID=' +
        'TIP_GOST.TIP_GOST_ID'
      
        '                LEFT OUTER JOIN OSEBJE ON PRIJAVA.OSEBA_ID=OSEBJ' +
        'E.OSEBA_ID'
      
        '                LEFT OUTER JOIN TIP_PROGRAM ON PRIJAVA.TIP_PROGR' +
        'AM_ID=TIP_PROGRAM.TIP_PROGRAM_ID'
      
        #9#9#9#9'LEFT OUTER JOIN TIP_PRODKANAL ON PRIJAVA.TIP_PK_ID = TIP_PRO' +
        'DKANAL.TIP_PK_ID,'
      
        '       GOST  LEFT OUTER JOIN TIP_STALNOSTI ON TIP_STALNOSTI.TIP_' +
        'STALNOSTI_ID = GOST.TIP_STALNOSTI_ID'
      
        '             LEFT OUTER JOIN DRZAVA ON GOST.DRZAVA_ID=DRZAVA.DRZ' +
        'AVA_ID ,PREMESTITEV, STATUS_GOSTA'
      'where GOST.STALNOST=STATUS_GOSTA.STATUS_GOSTA_ID'
      '  AND PREMESTITEV.OBRAT_ID=:Obrat'
      '  AND PRIJAVA.PRIJAVLJEN='#39'D'#39
      
        '  AND PREMESTITEV.VRSTA_STORITVE=3 AND PREMESTITEV.PRIJAVLJEN='#39'D' +
        #39
      '  AND PREMESTITEV.STATUS='#39'A'#39' AND PREMESTITEV.PROSTOR_ID=:Soba'
      '  AND PRIJAVA.OBRAT_ID=PREMESTITEV.OBRAT_ID'
      
        '  AND PRIJAVA.PRIJAVA_ID=PREMESTITEV.PRIJAVA_ID AND GOST.GOST_ID' +
        '=PRIJAVA.GOST_ID')
    Left = 818
    Top = 42
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
        Value = 2101011
      end
      item
        Name = 'Soba'
        DataType = ftInteger
        ParamType = ptInput
        Value = 116
      end>
  end
  object sqlNeG_MsSQL: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select * from ('
      
        'select '#39'D'#39' as PRIJ_ODJ, MAX(GOST.NAZIV) ImeGosta, MAX(DRZAVA.OZN' +
        'AKA) Drzava,'
      '       cast('#39' '#39' as char(10)) CRM,'
      
        '       Max(cast(CASE GOST.STALNOST WHEN 1 THEN null ELSE CASE ST' +
        'ATUS_GOSTA.NAZIV WHEN '#39'Otrok'#39' THEN null ELSE STATUS_GOSTA.NAZIV ' +
        'END END as char(20))) as Status,'
      
        '       MAX(PRIJAVA.SKUPINA_ID) SKUPINA_ID, MAX(PARTNER.NAZIV) Sk' +
        'upina,'
      
        '       MAX(PREMESTITEV.PROSTOR_ID) Soba, MAX( CAST(ROUND(CAST(PR' +
        'IJAVA.DAT_PRI AS DECIMAL),0,1) AS DATETIME) ) Prihod, MAX(PRIJAV' +
        'A.DAT_ODH) Odhod,'
      
        '       Max(PRIJAVA.TIP_OBROK_P) TIP_OBROK_P, Max(PRIJAVA.TIP_OBR' +
        'OK_O) TIP_OBROK_O,'
      
        '       MAX(PRIJAVA.REZERVACIJA_ID) REZERVACIJA_ID, MAX(PRIJAVA.P' +
        'OSTAVKA_ID) POSTAVKA_ID,'
      
        '       MAX(PRIJAVA.POGODBA_ID) POGODBA_ID, MAX(PREMESTITEV.POGOD' +
        'BA_ID) as CENIK_ID,'
      
        '       MAX(PRIJAVA.TIP_GOST_ID) TIP_GOST_ID, MAX(TIP_GOST.NAZIV)' +
        ' TipGosta,'
      
        '       MAX(PRIJAVA.TIP_PROGRAM_ID) TIP_PROGRAM_ID, MAX(TIP_PROGR' +
        'AM.NAZIV) TipPrograma,'
      
        '       MAX(GOST.NAS_ULICA) Naslov, MAX((GOST.NAS_POSTA + '#39' '#39' + G' +
        'OST.NAS_KRAJ)) Kraj,'
      
        '       MAX(SUBSTRING((CONVERT(VARCHAR,GOST.DAT_ROJSTVA,104) + '#39' ' +
        #39' + GOST.KRAJ_ROJSTVA),1,30)) Rojen, MAX(GOST.DAT_ROJSTVA) as DA' +
        'T_ROJSTVA,'
      
        '       MAX(cast(case when DATEDIFF(month, GOST.DAT_ROJSTVA, GetD' +
        'ate())/12<=18 then DATEDIFF(month, GOST.DAT_ROJSTVA, GetDate())/' +
        '12 end as float)) as Starost,'
      
        '       MAX(PRIJAVA.OPOMBA) OpombaPrij, MAX(GOST.OPOMBA) OpombaGo' +
        'sta, MAX(PRIJAVA.ALI_ZASEDA_LEZ) ALI_ZASEDA_LEZ, MAX(PRIJAVA.FIK' +
        'SNA_CENA) FIKSNA_CENA,'
      
        '       MAX(PRIJAVA.PRIJAVLJEN) Prijavljen, MAX(PRIJAVA.PRIJAVA_I' +
        'D) Prijava, MAX(PRIJAVA.PLACILO_ID) PLACILO_ID,'
      
        '       MAX(OSEBJE.NAZIV) NAZIV, GOST.GOST_ID Gost,  CAST(COUNT(*' +
        ') AS FLOAT ) AS CNT,'
      
        '       MAX(PRIJAVA.TIP_PK_ID) AS TIP_PK_ID, MAX(TIP_PRODKANAL.NA' +
        'ZIV) AS TIP_PK'
      
        'from   PRIJAVA  LEFT OUTER JOIN PARTNER ON PRIJAVA.SKUPINA_ID=PA' +
        'RTNER.PARTNER_ID'
      
        '                LEFT OUTER JOIN TIP_GOST ON PRIJAVA.TIP_GOST_ID=' +
        'TIP_GOST.TIP_GOST_ID'
      
        '                LEFT OUTER JOIN OSEBJE ON PRIJAVA.OSEBA_ID=OSEBJ' +
        'E.OSEBA_ID'
      
        '                LEFT OUTER JOIN TIP_PROGRAM ON PRIJAVA.TIP_PROGR' +
        'AM_ID=TIP_PROGRAM.TIP_PROGRAM_ID'
      
        #9#9#9#9'LEFT OUTER JOIN TIP_PRODKANAL ON PRIJAVA.TIP_PK_ID = TIP_PRO' +
        'DKANAL.TIP_PK_ID,'
      
        '       GOST  LEFT OUTER JOIN DRZAVA ON GOST.DRZAVA_ID=DRZAVA.DRZ' +
        'AVA_ID ,PREMESTITEV, STATUS_GOSTA'
      'WHERE GOST.STALNOST=STATUS_GOSTA.STATUS_GOSTA_ID'
      '  AND PREMESTITEV.OBRAT_ID=:Obrat'
      '  AND PREMESTITEV.VRSTA_STORITVE=3'
      '  AND (PREMESTITEV.PRIJAVLJEN='#39'D'#39' OR'
      '      (PREMESTITEV.PRIJAVLJEN='#39'N'#39' AND PRIJAVA.DAT_ODH>=:Danes))'
      '  AND PREMESTITEV.STATUS='#39'A'#39' AND PREMESTITEV.PROSTOR_ID=:Soba'
      '  AND PRIJAVA.OBRAT_ID=PREMESTITEV.OBRAT_ID'
      
        '  AND PRIJAVA.PRIJAVA_ID=PREMESTITEV.PRIJAVA_ID AND GOST.GOST_ID' +
        '=PRIJAVA.GOST_ID'
      'GROUP BY GOST.GOST_ID ) c'
      'WHERE C.CNT = 1 AND C.Prijavljen<>'#39'D'#39
      'ORDER BY C.PRIJAVA')
    Left = 816
    Top = 88
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
        Value = 2101011
      end
      item
        Name = 'Danes'
        DataType = ftDateTime
        ParamType = ptInput
      end
      item
        Name = 'Soba'
        DataType = ftInteger
        ParamType = ptInput
        Value = 116
      end>
  end
  object sqlNeGosti: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT * FROM'
      
        '(select cast('#39'D'#39' as varchar(1)) as PRIJ_ODJ, MAX(GOST.NAZIV) Ime' +
        'Gosta, MAX(DRZAVA.OZNAKA) Drzava,'
      '       LPAD('#39' '#39',10) CRM, LPAD('#39' '#39',20) as Status,'
      
        '       MAX(PRIJAVA.SKUPINA_ID) SKUPINA_ID, MAX(PARTNER.NAZIV) Sk' +
        'upina,'
      
        '       MAX(PREMESTITEV.PROSTOR_ID) Soba, MAX(TRUNC(PRIJAVA.DAT_P' +
        'RI)) Prihod, MAX(PRIJAVA.DAT_ODH) Odhod,'
      
        '       Max(PRIJAVA.TIP_OBROK_P) TIP_OBROK_P, Max(PRIJAVA.TIP_OBR' +
        'OK_O) TIP_OBROK_O,'
      
        '       MAX(PRIJAVA.REZERVACIJA_ID) REZERVACIJA_ID, MAX(PRIJAVA.P' +
        'OSTAVKA_ID) POSTAVKA_ID,'
      
        '       MAX(PRIJAVA.POGODBA_ID) POGODBA_ID, MAX(PREMESTITEV.POGOD' +
        'BA_ID) as CENIK_ID,'
      
        '       MAX(PRIJAVA.TIP_GOST_ID) TIP_GOST_ID, MAX(TIP_GOST.NAZIV)' +
        ' TipGosta,'
      
        '       MAX(PRIJAVA.TIP_PROGRAM_ID) TIP_PROGRAM_ID, MAX(TIP_PROGR' +
        'AM.NAZIV) TipPrograma,'
      '       MAX(GOST.NAS_ULICA) Naslov,'
      
        '       MAX(cast(SubStr(GOST.NAS_POSTA || '#39' '#39' || GOST.NAS_KRAJ, 1' +
        ',30) as varchar(40))) Kraj,'
      
        '       MAX(cast(SubStr(TO_CHAR(GOST.DAT_ROJSTVA,'#39'DD.MM.YYYY'#39') ||' +
        ' '#39' '#39' || GOST.KRAJ_ROJSTVA, 1,30) as char(30))) Rojen, MAX(GOST.D' +
        'AT_ROJSTVA) as DAT_ROJSTVA,'
      
        '       MAX(case when Trunc(MONTHS_BETWEEN( SysDate, GOST.DAT_ROJ' +
        'STVA)/12)<=18 then Trunc(MONTHS_BETWEEN( SysDate, GOST.DAT_ROJST' +
        'VA)/12) end) as Starost,'
      
        '       MAX(PRIJAVA.OPOMBA) OpombaPrij, MAX(GOST.OPOMBA) OpombaGo' +
        'sta, MAX(PRIJAVA.ALI_ZASEDA_LEZ) ALI_ZASEDA_LEZ,'
      '       MAX(PRIJAVA.FIKSNA_CENA) FIKSNA_CENA,'
      
        '       MAX(PRIJAVA.PRIJAVLJEN) Prijavljen, MAX(PRIJAVA.PRIJAVA_I' +
        'D) Prijava, MAX(PRIJAVA.PLACILO_ID) PLACILO_ID,'
      
        '       MAX(OSEBJE.NAZIV) NAZIV, GOST.GOST_ID Gost, COUNT(*) AS C' +
        'NT,'
      
        '       MAX(PRIJAVA.TIP_PK_ID) AS TIP_PK_ID, MAX(TIP_PRODKANAL.NA' +
        'ZIV) AS TIP_PK'
      
        'from PREMESTITEV,PRIJAVA, GOST, PARTNER, DRZAVA, TIP_GOST, TIP_P' +
        'ROGRAM, OSEBJE, TIP_PRODKANAL'
      'where PRIJAVA.SKUPINA_ID=PARTNER.PARTNER_ID(+)'
      '  AND PRIJAVA.TIP_GOST_ID=TIP_GOST.TIP_GOST_ID(+)'
      '  AND PRIJAVA.TIP_PROGRAM_ID=TIP_PROGRAM.TIP_PROGRAM_ID(+)'
      '  AND PRIJAVA.OSEBA_ID = OSEBJE.OSEBA_ID(+)'
      '  AND nvl(GOST.DRZAVA_ID,0) = DRZAVA.DRZAVA_ID(+)'
      '  AND PRIJAVA.GOST_ID=GOST.GOST_ID(+)'
      '  AND PREMESTITEV.OBRAT_ID=:Obrat'
      '  AND PREMESTITEV.VRSTA_STORITVE=3'
      '  AND PREMESTITEV.PRIJAVLJEN<>'#39'S'#39' AND PRIJAVA.DAT_ODH>=:Danes'
      '  AND PREMESTITEV.STATUS='#39'A'#39' AND PREMESTITEV.PROSTOR_ID=:Soba'
      '  AND PRIJAVA.OBRAT_ID=PREMESTITEV.OBRAT_ID'
      '  AND PRIJAVA.PRIJAVA_ID=PREMESTITEV.PRIJAVA_ID'
      '  AND PRIJAVA.TIP_PK_ID = TIP_PRODKANAL.TIP_PK_ID(+)'
      ' GROUP BY GOST.GOST_ID ) Tabela'
      'WHERE CNT = 1 AND Prijavljen<>'#39'D'#39
      'ORDER BY PRIJAVA')
    Left = 736
    Top = 96
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
        Value = 2101011
      end
      item
        Name = 'Danes'
        DataType = ftDateTime
        ParamType = ptInput
      end
      item
        Name = 'Soba'
        DataType = ftInteger
        ParamType = ptInput
        Value = 116
      end>
  end
  object sqlNeGosti_S: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT * FROM'
      
        '(select cast('#39'D'#39' as varchar(1)) as PRIJ_ODJ, MAX(GOST.NAZIV) Ime' +
        'Gosta, MAX(DRZAVA.OZNAKA) Drzava,'
      '       LPAD('#39' '#39',10) CRM,'
      
        '       MAX(cast(SubStr(case when GOST.STALNOST=1 OR STATUS_GOSTA' +
        '.NAZIV='#39'Otrok'#39' then null else STATUS_GOSTA.NAZIV end, 1,20) as c' +
        'har(20))) as Status,'
      
        '       MAX(PRIJAVA.SKUPINA_ID) SKUPINA_ID, MAX(PARTNER.NAZIV) Sk' +
        'upina,'
      
        '       MAX(PREMESTITEV.PROSTOR_ID) Soba, MAX(TRUNC(PRIJAVA.DAT_P' +
        'RI)) Prihod, MAX(PRIJAVA.DAT_ODH) Odhod,'
      
        '       Max(PRIJAVA.TIP_OBROK_P) TIP_OBROK_P, Max(PRIJAVA.TIP_OBR' +
        'OK_O) TIP_OBROK_O,'
      
        '       MAX(PRIJAVA.REZERVACIJA_ID) REZERVACIJA_ID, MAX(PRIJAVA.P' +
        'OSTAVKA_ID) POSTAVKA_ID,'
      
        '       MAX(PRIJAVA.POGODBA_ID) POGODBA_ID, MAX(PREMESTITEV.POGOD' +
        'BA_ID) as CENIK_ID,'
      
        '       MAX(PRIJAVA.TIP_GOST_ID) TIP_GOST_ID, MAX(TIP_GOST.NAZIV)' +
        ' TipGosta,'
      
        '       MAX(PRIJAVA.TIP_PROGRAM_ID) TIP_PROGRAM_ID, MAX(TIP_PROGR' +
        'AM.NAZIV) TipPrograma,'
      '       MAX(GOST.NAS_ULICA) Naslov,'
      
        '       MAX(cast(SubStr(GOST.NAS_POSTA || '#39' '#39' || GOST.NAS_KRAJ, 1' +
        ',30) as varchar(40))) Kraj,'
      
        '       MAX(cast(SubStr(TO_CHAR(GOST.DAT_ROJSTVA,'#39'DD.MM.YYYY'#39') ||' +
        ' '#39' '#39' || GOST.KRAJ_ROJSTVA, 1,30) as char(30))) Rojen, MAX(GOST.D' +
        'AT_ROJSTVA) as DAT_ROJSTVA,'
      
        '       MAX(case when Trunc(MONTHS_BETWEEN( SysDate, GOST.DAT_ROJ' +
        'STVA)/12)<=18 then Trunc(MONTHS_BETWEEN( SysDate, GOST.DAT_ROJST' +
        'VA)/12) end) as Starost,'
      
        '       MAX(PRIJAVA.OPOMBA) OpombaPrij, MAX(GOST.OPOMBA) OpombaGo' +
        'sta, MAX(PRIJAVA.ALI_ZASEDA_LEZ) ALI_ZASEDA_LEZ,'
      '       MAX(PRIJAVA.FIKSNA_CENA) FIKSNA_CENA,'
      
        '       MAX(PRIJAVA.PRIJAVLJEN) Prijavljen, MAX(PRIJAVA.PRIJAVA_I' +
        'D) Prijava, MAX(PRIJAVA.PLACILO_ID) PLACILO_ID,'
      
        '       MAX(OSEBJE.NAZIV) NAZIV, GOST.GOST_ID Gost, COUNT(*) AS C' +
        'NT,'
      
        '       MAX(PRIJAVA.TIP_PK_ID) AS TIP_PK_ID, MAX(TIP_PRODKANAL.NA' +
        'ZIV) AS TIP_PK'
      
        'from PREMESTITEV,PRIJAVA, GOST, PARTNER, DRZAVA, TIP_GOST, TIP_P' +
        'ROGRAM, OSEBJE, STATUS_GOSTA, TIP_PRODKANAL'
      'where GOST.STALNOST=STATUS_GOSTA.STATUS_GOSTA_ID'
      '  AND PRIJAVA.SKUPINA_ID=PARTNER.PARTNER_ID(+)'
      '  AND PRIJAVA.TIP_GOST_ID=TIP_GOST.TIP_GOST_ID(+)'
      '  AND PRIJAVA.TIP_PROGRAM_ID=TIP_PROGRAM.TIP_PROGRAM_ID(+)'
      '  AND PRIJAVA.OSEBA_ID = OSEBJE.OSEBA_ID(+)'
      '  AND nvl(GOST.DRZAVA_ID,0) = DRZAVA.DRZAVA_ID(+)'
      '  AND PRIJAVA.GOST_ID=GOST.GOST_ID(+)'
      '  AND PREMESTITEV.OBRAT_ID=:Obrat'
      '  AND PREMESTITEV.VRSTA_STORITVE=3'
      '  AND PREMESTITEV.PRIJAVLJEN<>'#39'S'#39' AND PRIJAVA.DAT_ODH>=:Danes'
      '  AND PREMESTITEV.STATUS='#39'A'#39' AND PREMESTITEV.PROSTOR_ID=:Soba'
      '  AND PRIJAVA.OBRAT_ID=PREMESTITEV.OBRAT_ID'
      '  AND PRIJAVA.PRIJAVA_ID=PREMESTITEV.PRIJAVA_ID'
      '  AND PRIJAVA.TIP_PK_ID = TIP_PRODKANAL.TIP_PK_ID(+)'
      ' GROUP BY GOST.GOST_ID ) Tabela'
      'WHERE CNT = 1 AND Prijavljen<>'#39'D'#39
      'ORDER BY PRIJAVA')
    Left = 666
    Top = 98
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
        Value = 2101011
      end
      item
        Name = 'Danes'
        DataType = ftDateTime
        ParamType = ptInput
      end
      item
        Name = 'Soba'
        DataType = ftInteger
        ParamType = ptInput
        Value = 116
      end>
  end
  object sqlNeGostiCRM: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT * FROM'
      
        '(select cast('#39'D'#39' as varchar(1)) as PRIJ_ODJ, MAX(GOST.NAZIV) Ime' +
        'Gosta, MAX(DRZAVA.OZNAKA) Drzava,'
      
        '       MAX(cast(SubStr(case when GOST.CRM=1 then CRMRAZRED.OPIS ' +
        'end, 1,10) as char(10))) CRM,'
      
        '       MAX(cast(SubStr(case when GOST.STALNOST=1 OR STATUS_GOSTA' +
        '.NAZIV='#39'Otrok'#39' then null else STATUS_GOSTA.NAZIV end, 1,20) as c' +
        'har(20))) as Status,'
      
        '       MAX(PRIJAVA.SKUPINA_ID) SKUPINA_ID, MAX(PARTNER.NAZIV) Sk' +
        'upina,'
      
        '       MAX(PREMESTITEV.PROSTOR_ID) Soba, MAX(TRUNC(PRIJAVA.DAT_P' +
        'RI)) Prihod, MAX(PRIJAVA.DAT_ODH) Odhod,'
      
        '       Max(PRIJAVA.TIP_OBROK_P) TIP_OBROK_P, Max(PRIJAVA.TIP_OBR' +
        'OK_O) TIP_OBROK_O,'
      
        '       MAX(PRIJAVA.REZERVACIJA_ID) REZERVACIJA_ID, MAX(PRIJAVA.P' +
        'OSTAVKA_ID) POSTAVKA_ID,'
      
        '       MAX(PRIJAVA.POGODBA_ID) POGODBA_ID, MAX(PREMESTITEV.POGOD' +
        'BA_ID) as CENIK_ID,'
      
        '       MAX(PRIJAVA.TIP_GOST_ID) TIP_GOST_ID, MAX(TIP_GOST.NAZIV)' +
        ' TipGosta,'
      
        '       MAX(PRIJAVA.TIP_PROGRAM_ID) TIP_PROGRAM_ID, MAX(TIP_PROGR' +
        'AM.NAZIV) TipPrograma,'
      '       MAX(GOST.NAS_ULICA) Naslov,'
      
        '       MAX(cast(SubStr(GOST.NAS_POSTA || '#39' '#39' || GOST.NAS_KRAJ, 1' +
        ',30) as varchar(40))) Kraj,'
      
        '       MAX(cast(SubStr(TO_CHAR(GOST.DAT_ROJSTVA,'#39'DD.MM.YYYY'#39') ||' +
        ' '#39' '#39' || GOST.KRAJ_ROJSTVA, 1,30) as char(30))) Rojen, MAX(GOST.D' +
        'AT_ROJSTVA) as DAT_ROJSTVA,'
      
        '       MAX(case when Trunc(MONTHS_BETWEEN( SysDate, GOST.DAT_ROJ' +
        'STVA)/12)<=18 then Trunc(MONTHS_BETWEEN( SysDate, GOST.DAT_ROJST' +
        'VA)/12) end) as Starost,'
      
        '       MAX(PRIJAVA.OPOMBA) OpombaPrij, MAX(GOST.OPOMBA) OpombaGo' +
        'sta, MAX(PRIJAVA.ALI_ZASEDA_LEZ) ALI_ZASEDA_LEZ,'
      '       MAX(PRIJAVA.FIKSNA_CENA) FIKSNA_CENA,'
      
        '       MAX(PRIJAVA.PRIJAVLJEN) Prijavljen, MAX(PRIJAVA.PRIJAVA_I' +
        'D) Prijava, MAX(PRIJAVA.PLACILO_ID) PLACILO_ID,'
      
        '       MAX(OSEBJE.NAZIV) NAZIV, GOST.GOST_ID Gost, COUNT(*) AS C' +
        'NT,'
      
        '       MAX(PRIJAVA.TIP_PK_ID) AS TIP_PK_ID, MAX(TIP_PRODKANAL.NA' +
        'ZIV) AS TIP_PK'
      
        'from PREMESTITEV,PRIJAVA, GOST, PARTNER, DRZAVA, TIP_GOST, TIP_P' +
        'ROGRAM, OSEBJE, STATUS_GOSTA,CRMRAZRED,TIP_PRODKANAL'
      
        'where GOST.STALNOST=STATUS_GOSTA.STATUS_GOSTA_ID and GOST.NIVO_C' +
        'LANSTVA=CRMRAZRED.CRM_RAZRED_ID(+)'
      '  AND PRIJAVA.SKUPINA_ID=PARTNER.PARTNER_ID(+)'
      '  AND PRIJAVA.TIP_GOST_ID=TIP_GOST.TIP_GOST_ID(+)'
      '  AND PRIJAVA.TIP_PROGRAM_ID=TIP_PROGRAM.TIP_PROGRAM_ID(+)'
      '  AND PRIJAVA.OSEBA_ID = OSEBJE.OSEBA_ID(+)'
      '  AND nvl(GOST.DRZAVA_ID,0) = DRZAVA.DRZAVA_ID(+)'
      '  AND PRIJAVA.GOST_ID=GOST.GOST_ID(+)'
      '  AND PREMESTITEV.OBRAT_ID=:Obrat'
      '  AND PREMESTITEV.VRSTA_STORITVE=3'
      
        '  AND PREMESTITEV.PRIJAVLJEN<>'#39'S'#39' AND trunc(PRIJAVA.DATUM_ODHODA' +
        ')>=:Danes -- PRIJAVA.DAT_ODH>=:Danes'
      '  AND PREMESTITEV.STATUS='#39'A'#39' AND PREMESTITEV.PROSTOR_ID=:Soba'
      '  AND PRIJAVA.OBRAT_ID=PREMESTITEV.OBRAT_ID'
      '  AND PRIJAVA.PRIJAVA_ID=PREMESTITEV.PRIJAVA_ID'
      '  AND PRIJAVA.TIP_PK_ID = TIP_PRODKANAL.TIP_PK_ID(+)'
      ' GROUP BY GOST.GOST_ID ) Tabela'
      'WHERE CNT = 1 AND Prijavljen<>'#39'D'#39
      'ORDER BY PRIJAVA')
    Left = 584
    Top = 98
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
        Value = 2101011
      end
      item
        Name = 'Danes'
        DataType = ftDateTime
        ParamType = ptInput
      end
      item
        Name = 'Soba'
        DataType = ftInteger
        ParamType = ptInput
        Value = 116
      end>
  end
  object sqlDnevneCene: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'with dnevna_cena as ('
      '    select'
      '      POGODBA_ID,'
      '      DATUM,'
      '      CENA_IZHODNA as CENA,'
      '      CENIK_AI'
      '    from CENIK_DNEVNI'
      '    where POGODBA_ID=:PogId'
      '      and OBRAT_ID=:ObrId'
      '      and DATUM between :DatOd and :DatDo'
      '      and VRSTA_STORITVE=:VS'
      '      and STORITEV_ID=:Sid'
      '      and VALUTA_ID=:ValId'
      '      and (TIP_PROSTOR_ID=:TPId or TIP_PROSTOR_ID=0)'
      '),'
      'sklop_sprememba as'
      '('
      '  select DATUM,'
      '         CENA,'
      
        '         case when CENIK_AI = lag(CENIK_AI) over (order by DATUM' +
        ') AND CENA = lag(CENA) over (order by DATUM)'
      '              then 0'
      '              else 1'
      '              end as flag_sprememba,'
      '         CENIK_AI'
      '  from DNEVNA_CENA'
      '),'
      'sklop as'
      '('
      '  select DATUM,'
      '         CENA,'
      '         sum(flag_sprememba) over (order by datum) as sum_sklop,'
      '         CENIK_AI'
      '  from sklop_sprememba'
      ')'
      'select CENA,'
      '       CENIK_AI,'
      '       min(DATUM) as DAT_VELJ_OD,'
      '       max(DATUM)+1 as DAT_VELJ_DO'
      'from sklop'
      'group by CENA, CENIK_AI, sum_sklop'
      'order by DAT_VELJ_OD'
      '')
    Left = 810
    Top = 396
    ParamData = <
      item
        Name = 'POGID'
        ParamType = ptInput
      end
      item
        Name = 'OBRID'
        ParamType = ptInput
      end
      item
        Name = 'DATOD'
        ParamType = ptInput
      end
      item
        Name = 'DATDO'
        ParamType = ptInput
      end
      item
        Name = 'VS'
        ParamType = ptInput
      end
      item
        Name = 'SID'
        ParamType = ptInput
      end
      item
        Name = 'VALID'
        ParamType = ptInput
      end
      item
        Name = 'TPID'
        ParamType = ptInput
      end>
  end
  object sqlHBFB_BB: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'select CS.CENIK_AI,'
      '       CS.VRSTA_STORITVE, CS.STORITEV_ID,'
      '       S.NAZIV, S.TIP_OBROK, S.TIP_OBROKA,'
      '       DS.VRSTA_STORITVE DS_VS, DS.STORITEV_ID DS_ID,'
      '       DS.NAZIV DS_NAZIV,'
      '       DS.TIP_OBROK DS_TIP_OBROK, DS.TIP_OBROKA DS_TIP_OBROKA,'
      '       DS.OBROKI DS_OBROKI,'
      '       SK.STR_MESTO_ID SM,'
      
        '       case when substr(coalesce(DS.OBROKI,'#39'000'#39'),1,1)<>'#39'0'#39' then' +
        ' SK.STR_MESTO_ID else 0 end KUHINJA_ID,'
      
        '       case when substr(coalesce(DS.OBROKI,'#39'000'#39'),2,1)<>'#39'0'#39' then' +
        ' SK.STR_MESTO_ID else 0 end KUHINJA_ID_K,'
      
        '       case when substr(coalesce(DS.OBROKI,'#39'000'#39'),3,1)<>'#39'0'#39' then' +
        ' SK.STR_MESTO_ID else 0 end KUHINJA_ID_V,'
      
        '       coalesce(CDS_DEF.POGODBA_ID, CDS_IND.POGODBA_ID) DS_POGOD' +
        'BA_ID,'
      '       coalesce(CDS_DEF.CENIK_AI, CDS_IND.CENIK_AI) DS_CENIK_AI,'
      '       CDS_VR.VALUTA_ID,'
      '       CDS_VR.CENA,'
      '       DS.PLANSKA_CENA OTROK'
      'from CENIK_SEST CS'
      '     inner join STORITEV S on S.STORITEV_ID = CS.STORITEV_ID'
      
        '                          and S.VRSTA_STORITVE = CS.VRSTA_STORIT' +
        'VE'
      '                          and S.TIP_OBROK  <> '#39'Z'#39
      '     inner join STORITEV DS on DS.TIP_OBROK = S.TIP_OBROK'
      '                           and DS.VRSTA_STORITVE = 5'
      
        '                           and case when coalesce(DS.PLANSKA_CEN' +
        'A,0) <> 0 then 1.0 else 0.0 end = :JeOtrok'
      
        '     left outer join STORITEV_KRITERIJ SK on SK.KRITERIJ_ID = DS' +
        '.KRITERIJ_ID_1'
      '                                         and SK.SKUPINA_ID = 1'
      
        '                                         and (coalesce(SK.OBRAT_' +
        'ID,0)=0 OR SK.OBRAT_ID=:Obrat)'
      
        '     left outer join CENIK CDS_DEF on CDS_DEF.VRSTA_STORITVE = D' +
        'S.VRSTA_STORITVE'
      
        '                                  and CDS_DEF.STORITEV_ID = DS.S' +
        'TORITEV_ID'
      '                                  and CDS_DEF.OBRAT_ID = :Obrat'
      
        '                                  and CDS_DEF.POGODBA_ID = :Def_' +
        'cenik'
      
        '                                  and :Danes between CDS_DEF.DAT' +
        '_VELJ_OD and CDS_DEF.DAT_VELJ_DO'
      
        '     left outer join CENIK CDS_IND on CDS_IND.VRSTA_STORITVE = D' +
        'S.VRSTA_STORITVE'
      
        '                                  and CDS_IND.STORITEV_ID = DS.S' +
        'TORITEV_ID'
      '                                  and CDS_IND.OBRAT_ID = :Obrat'
      
        '                                  and CDS_IND.POGODBA_ID = :Ind_' +
        'cenik'
      
        '                                  and :Danes between CDS_IND.DAT' +
        '_VELJ_OD and CDS_IND.DAT_VELJ_DO'
      
        '     inner join CENIK_VR CDS_VR on CDS_VR.SES_CENIK_AI = coalesc' +
        'e(CDS_DEF.CENIK_AI, CDS_IND.CENIK_AI)'
      '                               and CDS_VR.VALUTA_ID = 978'
      '                               and CDS_VR.CENA > 0'
      'where CS.VRSTA_STORITVE=2 and CS.CENIK_AI = :Cenik_ai'
      'order by S.TIP_OBROK, OTROK desc'
      '')
    Left = 1026
    Top = 474
    ParamData = <
      item
        Name = 'JEOTROK'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'OBRAT'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DEF_CENIK'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DANES'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'IND_CENIK'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'CENIK_AI'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object sqlHBFB_BBCENIK_AI: TFloatField
      FieldName = 'CENIK_AI'
      Origin = 'CENIK_AI'
      Required = True
    end
    object sqlHBFB_BBVRSTA_STORITVE: TFloatField
      FieldName = 'VRSTA_STORITVE'
      Origin = 'VRSTA_STORITVE'
      Required = True
    end
    object sqlHBFB_BBSTORITEV_ID: TFloatField
      FieldName = 'STORITEV_ID'
      Origin = 'STORITEV_ID'
      Required = True
    end
    object sqlHBFB_BBNAZIV: TStringField
      FieldName = 'NAZIV'
      Origin = 'NAZIV'
      Required = True
      Size = 30
    end
    object sqlHBFB_BBTIP_OBROK: TStringField
      FieldName = 'TIP_OBROK'
      Origin = 'TIP_OBROK'
      Size = 1
    end
    object sqlHBFB_BBTIP_OBROKA: TStringField
      FieldName = 'TIP_OBROKA'
      Origin = 'TIP_OBROKA'
    end
    object sqlHBFB_BBDS_VS: TFloatField
      FieldName = 'DS_VS'
      Origin = 'DS_VS'
      Required = True
    end
    object sqlHBFB_BBDS_ID: TFloatField
      FieldName = 'DS_ID'
      Origin = 'DS_ID'
      Required = True
    end
    object sqlHBFB_BBDS_NAZIV: TStringField
      FieldName = 'DS_NAZIV'
      Origin = 'DS_NAZIV'
      Required = True
      Size = 30
    end
    object sqlHBFB_BBDS_TIP_OBROK: TStringField
      FieldName = 'DS_TIP_OBROK'
      Origin = 'DS_TIP_OBROK'
      Size = 1
    end
    object sqlHBFB_BBDS_TIP_OBROKA: TStringField
      FieldName = 'DS_TIP_OBROKA'
      Origin = 'DS_TIP_OBROKA'
    end
    object sqlHBFB_BBDS_OBROKI: TStringField
      FieldName = 'DS_OBROKI'
      Origin = 'DS_OBROKI'
      Size = 3
    end
    object sqlHBFB_BBSM: TFloatField
      FieldName = 'SM'
      Origin = 'SM'
    end
    object sqlHBFB_BBKUHINJA_ID: TFloatField
      FieldName = 'KUHINJA_ID'
      Origin = 'KUHINJA_ID'
    end
    object sqlHBFB_BBKUHINJA_ID_K: TFloatField
      FieldName = 'KUHINJA_ID_K'
      Origin = 'KUHINJA_ID_K'
    end
    object sqlHBFB_BBKUHINJA_ID_V: TFloatField
      FieldName = 'KUHINJA_ID_V'
      Origin = 'KUHINJA_ID_V'
    end
    object sqlHBFB_BBDS_POGODBA_ID: TFloatField
      FieldName = 'DS_POGODBA_ID'
      Origin = 'DS_POGODBA_ID'
    end
    object sqlHBFB_BBDS_CENIK_AI: TFloatField
      FieldName = 'DS_CENIK_AI'
      Origin = 'DS_CENIK_AI'
    end
    object sqlHBFB_BBVALUTA_ID: TFloatField
      FieldName = 'VALUTA_ID'
      Origin = 'VALUTA_ID'
      Required = True
    end
    object sqlHBFB_BBCENA: TFloatField
      FieldName = 'CENA'
      Origin = 'CENA'
    end
    object sqlHBFB_BBOTROK: TFloatField
      FieldName = 'OTROK'
      Origin = 'OTROK'
    end
  end
  object sqlVR_BB: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'select sum(VR) VR,'
      '       sum(N_VR) N_VR'
      'from ('
      'select B.VRSTA_STORITVE, B.STORITEV_ID,'
      '       S.NAZIV,'
      '       sum(B.KOLICINA) KOLICINA,'
      '       sum(B.KOLICINA * B.CENA) VR,'
      '       sum(B.KOLICINA * B.N_CENA) N_VR'
      'from ('
      'select A.VRSTA_STORITVE, A.STORITEV_ID, A.CENA_BIV,'
      '       A.KOLICINA, A.DATUM,'
      '       sum(A.CENA) CENA,'
      '       sum(A.N_CENA) N_CENA'
      'from ('
      
        'select RS.VRSTA_STORITVE, RS.STORITEV_ID, Trunc(RS.DAT_KON)-Trun' +
        'c(RS.DAT_ZAC) as KOLICINA, RS.CENA_SIT CENA_BIV, RS.DAT_ZAC DATU' +
        'M,'
      '       CS.KOLICINA CS_KOL, CS.PER_STAY,'
      '       CSVR.CENA,'
      
        '       CSVR.CENA * (100 - coalesce(REZERV_POPUST.POPUST,0)) / 10' +
        '0 as N_CENA'
      'from PREMESTITEV RS'
      '     inner join PRIJAVA P on P.PRIJAVA_ID = RS.PRIJAVA_ID'
      '     inner join CENIK_SEST CS on CS.CENIK_AI = RS.CENIK_AI'
      '                             and CS.VRSTA_STORITVE in (1,2,5)'
      
        '     inner join CENIK_SESTAV_VR CSVR on CSVR.SES_CENIK_AI = CS.S' +
        'ES_CENIK_AI'
      
        '     inner join STORITEV S on S.VRSTA_STORITVE = CS.VRSTA_STORIT' +
        'VE and S.STORITEV_ID = CS.STORITEV_ID'
      '                          and ((S.VRSTA_STORITVE = 1) OR'
      
        '                               (S.VRSTA_STORITVE = 2 and S.TIP_O' +
        'BROK = '#39'Z'#39') OR'
      
        '                               (S.VRSTA_STORITVE = 5 and CS.PER_' +
        'STAY=1 and Trunc(P.DAT_PRI)<>Trunc(RS.DAT_ZAC)))'
      '     left outer join'
      '     ( select REZERVACIJA_ID,'
      
        '              P1 + (P2*(100-P1)/100) + (P3*(100-P1)/100*(100-P2)' +
        '/100) + (P4*(100-P3)/100*(100-P2)/100*(100-P1)/100) as Popust'
      '       from ('
      '       select REZERVACIJA_ID,'
      
        '              sum(case when POZICIJA=1 then ODSTOTEK else 0 end)' +
        ' as P1,'
      
        '              sum(case when POZICIJA=2 then ODSTOTEK else 0 end)' +
        ' as P2,'
      
        '              sum(case when POZICIJA=3 then ODSTOTEK else 0 end)' +
        ' as P3,'
      
        '              sum(case when POZICIJA=4 then ODSTOTEK else 0 end)' +
        ' as P4'
      '       from ('
      
        '       select REZERV_POPUSTI.POG_REZ_ID as REZERVACIJA_ID, REZER' +
        'V_POPUSTI.DOLOCILO_ID,'
      
        '              REZERV_POPUSTI.POPUST_ID, REZERV_POPUSTI.ODSTOTEK,' +
        ' REZERV_POPUSTI.ZNESEK, REZERV_POPUSTI.VALUTA_ID, REZERV_POPUSTI' +
        '.POZICIJA'
      '       from REZERV_POPUSTI,POPUST'
      '       where REZERV_POPUSTI.POPUST_ID = POPUST.POPUST_ID'
      '         and POPUST.VRSTA = '#39'R'#39
      '         and POPUST.STATUS = 3'
      '       ) A'
      '       group by REZERVACIJA_ID'
      '       ) B'
      
        '      ) REZERV_POPUST on REZERV_POPUST.REZERVACIJA_ID = P.REZERV' +
        'ACIJA_ID'
      'where RS.PRIJAVA_ID in (:Prijave)'
      '  and RS.VRSTA_STORITVE=3'
      ') A'
      
        'group by A.VRSTA_STORITVE, A.STORITEV_ID, A.CENA_BIV, A.KOLICINA' +
        ', A.DATUM'
      
        ') B left outer join STORITEV S on S.STORITEV_ID = B.STORITEV_ID ' +
        'AND S.VRSTA_STORITVE = B.VRSTA_STORITVE'
      'group by B.VRSTA_STORITVE, B.STORITEV_ID, S.NAZIV'
      ') C')
    Left = 994
    Top = 554
    ParamData = <
      item
        Name = 'PRIJAVE'
        ParamType = ptInput
      end>
    object sqlVR_BBVR: TFloatField
      FieldName = 'VR'
      Origin = 'VR'
    end
    object sqlVR_BBN_VR: TFloatField
      FieldName = 'N_VR'
      Origin = 'N_VR'
    end
  end
  object sqlVR_BB_osn: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'select sum(VR) VR,'
      '       sum(N_VR) N_VR'
      'from ('
      'select B.VRSTA_STORITVE, B.STORITEV_ID,'
      '       S.NAZIV,'
      '       sum(B.KOLICINA) KOLICINA,'
      '       sum(B.KOLICINA * B.CENA) VR,'
      '       sum(B.KOLICINA * B.N_CENA) N_VR'
      'from ('
      'select A.VRSTA_STORITVE, A.STORITEV_ID, A.CENA_BIV,'
      '       A.KOLICINA, A.DATUM,'
      '       (A.CENA_BIV - A.CENA_DS) CENA,'
      
        '       ((A.CENA_BIV - A.CENA_DS) * (100 - coalesce(REZERV_POPUST' +
        '.POPUST,0)) / 100) as N_CENA'
      'from ('
      
        'select RS.VRSTA_STORITVE, RS.STORITEV_ID, RS.PRIJAVA_ID, Trunc(R' +
        'S.DAT_KON)-Trunc(RS.DAT_ZAC) as KOLICINA, RS.CENA_SIT CENA_BIV, ' +
        'RS.DAT_ZAC DATUM,'
      '       P.REZERVACIJA_ID,'
      '       sum(case when (S.VRSTA_STORITVE = 3) OR'
      
        '                     (S.VRSTA_STORITVE = 2 and S.TIP_OBROK <> '#39'Z' +
        #39') OR'
      
        '                     (S.VRSTA_STORITVE >= 5 and CSN.KOLICINA=CS.' +
        'KOLICINA and'
      
        '                       ( (CS.PER_STAY=1 and Trunc(P.DAT_PRI)=Tru' +
        'nc(RS.DAT_ZAC)) OR CS.PER_STAY<>1 ) )'
      '                then coalesce(CSVR.CENA,0)'
      
        '                when (S.VRSTA_STORITVE >= 5 and CSN.KOLICINA<>CS' +
        '.KOLICINA and'
      
        '                       ( (CS.PER_STAY=0 and Mod(Trunc(RS.DAT_ZAC' +
        ')-Trunc(P.DAT_PRI)+1,CSN.KOLICINA)=0) ) or'
      
        '                         (CS.PER_STAY=1 and Trunc(RS.DAT_ZAC)-Tr' +
        'unc(P.DAT_PRI)+1=CSN.KOLICINA) )'
      '                then coalesce(CSVR.CENA,0)*CS.KOLICINA'
      '                else 0'
      '                end) CENA_DS'
      'from PREMESTITEV RS'
      '     inner join PRIJAVA P on P.PRIJAVA_ID = RS.PRIJAVA_ID'
      '     inner join CENIK_SEST CSN on CSN.CENIK_AI = RS.CENIK_AI'
      
        '                                      and CSN.VRSTA_STORITVE in ' +
        '(1)'
      '     left outer join CENIK_SEST CS on CS.CENIK_AI = RS.CENIK_AI'
      
        '                                  and CS.VRSTA_STORITVE in (2,3,' +
        '5)'
      
        '     left outer join CENIK_SESTAV_VR CSVR on CSVR.SES_CENIK_AI =' +
        ' CS.SES_CENIK_AI'
      
        '     left outer join STORITEV S on S.VRSTA_STORITVE = CS.VRSTA_S' +
        'TORITVE and S.STORITEV_ID = CS.STORITEV_ID'
      'where RS.PRIJAVA_ID in (:Prijave)'
      '  and RS.VRSTA_STORITVE=3'
      '--  and RS.POPUST_ODS<>100'
      
        'group by RS.VRSTA_STORITVE, RS.STORITEV_ID, RS.PRIJAVA_ID, Trunc' +
        '(RS.DAT_KON)-Trunc(RS.DAT_ZAC), RS.CENA_SIT, RS.DAT_ZAC, P.REZER' +
        'VACIJA_ID'
      ') A'
      '  left outer join'
      '     ( select REZERVACIJA_ID,'
      
        '              P1 + (P2*(100-P1)/100) + (P3*(100-P1)/100*(100-P2)' +
        '/100) + (P4*(100-P3)/100*(100-P2)/100*(100-P1)/100) as Popust'
      '       from ('
      '       select REZERVACIJA_ID,'
      
        '              sum(case when POZICIJA=1 then ODSTOTEK else 0 end)' +
        ' as P1,'
      
        '              sum(case when POZICIJA=2 then ODSTOTEK else 0 end)' +
        ' as P2,'
      
        '              sum(case when POZICIJA=3 then ODSTOTEK else 0 end)' +
        ' as P3,'
      
        '              sum(case when POZICIJA=4 then ODSTOTEK else 0 end)' +
        ' as P4'
      '       from ('
      
        '       select REZERV_POPUSTI.POG_REZ_ID as REZERVACIJA_ID, REZER' +
        'V_POPUSTI.DOLOCILO_ID,'
      
        '              REZERV_POPUSTI.POPUST_ID, REZERV_POPUSTI.ODSTOTEK,' +
        ' REZERV_POPUSTI.ZNESEK, REZERV_POPUSTI.VALUTA_ID, REZERV_POPUSTI' +
        '.POZICIJA'
      '       from REZERV_POPUSTI,POPUST'
      '       where REZERV_POPUSTI.POPUST_ID = POPUST.POPUST_ID'
      '         and POPUST.VRSTA = '#39'R'#39
      '         and POPUST.STATUS = 3'
      '       ) A'
      '       group by REZERVACIJA_ID'
      '       ) B'
      
        '      ) REZERV_POPUST on REZERV_POPUST.REZERVACIJA_ID = A.REZERV' +
        'ACIJA_ID'
      
        ') B left outer join STORITEV S on S.STORITEV_ID = B.STORITEV_ID ' +
        'AND S.VRSTA_STORITVE = B.VRSTA_STORITVE'
      'group by B.VRSTA_STORITVE, B.STORITEV_ID, S.NAZIV'
      ') C')
    Left = 1058
    Top = 554
    ParamData = <
      item
        Name = 'PRIJAVE'
        ParamType = ptInput
      end>
  end
  object FDQuery1: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'select sum(VR) VR,'
      '       sum(N_VR) N_VR'
      'from ('
      'select B.VRSTA_STORITVE, B.STORITEV_ID,'
      '       S.NAZIV,'
      '       sum(B.KOLICINA) KOLICINA,'
      '       sum(B.KOLICINA * B.CENA) VR,'
      '       sum(B.KOLICINA * B.N_CENA) N_VR'
      'from ('
      'select A.VRSTA_STORITVE, A.STORITEV_ID, A.CENA_BIV,'
      '       A.KOLICINA, A.DATUM,'
      '       sum(A.CENA) CENA,'
      '       sum(A.N_CENA) N_CENA'
      'from ('
      
        'select RS.VRSTA_STORITVE, RS.STORITEV_ID, Trunc(RS.DAT_KON)-Trun' +
        'c(RS.DAT_ZAC) as KOLICINA, RS.CENA_SIT CENA_BIV, RS.DAT_ZAC DATU' +
        'M,'
      '       CS.KOLICINA CS_KOL, CS.PER_STAY,'
      '       CSVR.CENA,'
      
        '       CSVR.CENA * (100 - coalesce(REZERV_POPUST.POPUST,0)) / 10' +
        '0 as N_CENA'
      'from PREMESTITEV RS'
      '     inner join PRIJAVA P on P.PRIJAVA_ID = RS.PRIJAVA_ID'
      '     inner join CENIK_SEST CS on CS.CENIK_AI = RS.CENIK_AI'
      '                             and CS.VRSTA_STORITVE in (1,2,5)'
      
        '     inner join CENIK_SESTAV_VR CSVR on CSVR.SES_CENIK_AI = CS.S' +
        'ES_CENIK_AI'
      
        '     inner join STORITEV S on S.VRSTA_STORITVE = CS.VRSTA_STORIT' +
        'VE and S.STORITEV_ID = CS.STORITEV_ID'
      '                          and ((S.VRSTA_STORITVE = 1) OR'
      
        '                               (S.VRSTA_STORITVE = 2 and S.TIP_O' +
        'BROK = '#39'Z'#39') OR'
      
        '                               (S.VRSTA_STORITVE = 5 and CS.PER_' +
        'STAY=1 and Trunc(P.DAT_PRI)<>Trunc(RS.DAT_ZAC)))'
      '     left outer join'
      '     ( select REZERVACIJA_ID,'
      
        '              P1 + (P2*(100-P1)/100) + (P3*(100-P1)/100*(100-P2)' +
        '/100) + (P4*(100-P3)/100*(100-P2)/100*(100-P1)/100) as Popust'
      '       from ('
      '       select REZERVACIJA_ID,'
      
        '              sum(case when POZICIJA=1 then ODSTOTEK else 0 end)' +
        ' as P1,'
      
        '              sum(case when POZICIJA=2 then ODSTOTEK else 0 end)' +
        ' as P2,'
      
        '              sum(case when POZICIJA=3 then ODSTOTEK else 0 end)' +
        ' as P3,'
      
        '              sum(case when POZICIJA=4 then ODSTOTEK else 0 end)' +
        ' as P4'
      '       from ('
      
        '       select REZERV_POPUSTI.POG_REZ_ID as REZERVACIJA_ID, REZER' +
        'V_POPUSTI.DOLOCILO_ID,'
      
        '              REZERV_POPUSTI.POPUST_ID, REZERV_POPUSTI.ODSTOTEK,' +
        ' REZERV_POPUSTI.ZNESEK, REZERV_POPUSTI.VALUTA_ID, REZERV_POPUSTI' +
        '.POZICIJA'
      '       from REZERV_POPUSTI,POPUST'
      '       where REZERV_POPUSTI.POPUST_ID = POPUST.POPUST_ID'
      '         and POPUST.VRSTA = '#39'R'#39
      '         and POPUST.STATUS = 3'
      '       ) A'
      '       group by REZERVACIJA_ID'
      '       ) B'
      
        '      ) REZERV_POPUST on REZERV_POPUST.REZERVACIJA_ID = P.REZERV' +
        'ACIJA_ID'
      'where RS.PRIJAVA_ID in (:Prijave)'
      '  and RS.VRSTA_STORITVE=3'
      ') A'
      
        'group by A.VRSTA_STORITVE, A.STORITEV_ID, A.CENA_BIV, A.KOLICINA' +
        ', A.DATUM'
      
        ') B left outer join STORITEV S on S.STORITEV_ID = B.STORITEV_ID ' +
        'AND S.VRSTA_STORITVE = B.VRSTA_STORITVE'
      'group by B.VRSTA_STORITVE, B.STORITEV_ID, S.NAZIV'
      ') C')
    Left = 1066
    Top = 626
    ParamData = <
      item
        Name = 'PRIJAVE'
        ParamType = ptInput
      end>
  end
  object stylesRepository: TcxStyleRepository
    Left = 44
    Top = 69
    PixelsPerInch = 96
    object styleCxGridGostSelectedInactive: TcxStyle
      AssignedValues = [svColor, svFont, svTextColor]
      Color = clHighlight
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clInactiveBorder
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      TextColor = clGradientInactiveCaption
    end
    object styleDefault: TcxStyle
      AssignedValues = [svFont]
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
    end
    object StyleRed: TcxStyle
      AssignedValues = [svFont, svTextColor]
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      TextColor = 6974207
    end
    object styleCxGridGostSelected: TcxStyle
      AssignedValues = [svColor, svFont, svTextColor]
      Color = clHighlight
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clHighlightText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      TextColor = clHighlightText
    end
    object styleCxGridStoritveSelectedInactive: TcxStyle
      AssignedValues = [svColor, svFont, svTextColor]
      Color = clHighlight
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clInactiveBorder
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      TextColor = clGradientInactiveCaption
    end
    object styleCxGridStoritveSelected: TcxStyle
      AssignedValues = [svColor, svFont, svTextColor]
      Color = clHighlight
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clHighlightText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      TextColor = clHighlightText
    end
  end
  object sqlJaG_MsSQL_old: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select '#39'D'#39' as PRIJ_ODJ, GOST.NAZIV ImeGosta, DRZAVA.OZNAKA Drzav' +
        'a,'
      '       SUBSTRING(TIP_STALNOSTI.NAZIV,1,10) as CRM,'
      
        '       SUBSTRING(CASE GOST.STALNOST WHEN 1 THEN null ELSE CASE S' +
        'TATUS_GOSTA.NAZIV WHEN '#39'Otrok'#39' THEN null ELSE STATUS_GOSTA.NAZIV' +
        ' END END ,1,20) as Status,'
      '       PRIJAVA.SKUPINA_ID, PARTNER.NAZIV Skupina,'
      
        '       PREMESTITEV.PROSTOR_ID Soba, TRUNC(PRIJAVA.DAT_PRI) Priho' +
        'd, PRIJAVA.DAT_ODH Odhod,'
      '       PRIJAVA.TIP_OBROK_P, PRIJAVA.TIP_OBROK_O,'
      '       PRIJAVA.REZERVACIJA_ID, PRIJAVA.POSTAVKA_ID,'
      '       PRIJAVA.POGODBA_ID, PREMESTITEV.POGODBA_ID as CENIK_ID,'
      '       PRIJAVA.TIP_GOST_ID, TIP_GOST.NAZIV TipGosta,'
      '       PRIJAVA.TIP_PROGRAM_ID, TIP_PROGRAM.NAZIV TipPrograma,'
      
        '       GOST.NAS_ULICA Naslov, (GOST.NAS_POSTA || '#39' '#39' || GOST.NAS' +
        '_KRAJ) Kraj,'
      
        '       SUBSTR((TO_CHAR(GOST.DAT_ROJSTVA,'#39'DD.MM.YYYY'#39') || '#39' '#39' || ' +
        'GOST.KRAJ_ROJSTVA),1,30) Rojen, GOST.DAT_ROJSTVA,'
      
        '       cast(case when DATEDIFF(month, GOST.DAT_ROJSTVA, GetDate(' +
        '))/12<=18 then DATEDIFF(month, GOST.DAT_ROJSTVA, GetDate())/12 e' +
        'nd as float) as Starost,'
      
        '       PRIJAVA.OPOMBA OpombaPrij, GOST.OPOMBA OpombaGosta, PRIJA' +
        'VA.ALI_ZASEDA_LEZ, PRIJAVA.FIKSNA_CENA,'
      
        '       PRIJAVA.PRIJAVLJEN, PRIJAVA.PRIJAVA_ID Prijava, PRIJAVA.P' +
        'LACILO_ID, OSEBJE.NAZIV, GOST.GOST_ID Gost, 1.0 AS CNT,'
      '       PRIJAVA.TIP_PK_ID, TIP_PRODKANAL.NAZIV AS TIP_PK'
      
        'from   PRIJAVA  LEFT OUTER JOIN PARTNER ON PRIJAVA.SKUPINA_ID=PA' +
        'RTNER.PARTNER_ID'
      
        '                LEFT OUTER JOIN TIP_GOST ON PRIJAVA.TIP_GOST_ID=' +
        'TIP_GOST.TIP_GOST_ID'
      
        '                LEFT OUTER JOIN OSEBJE ON PRIJAVA.OSEBA_ID=OSEBJ' +
        'E.OSEBA_ID'
      
        '                LEFT OUTER JOIN TIP_PROGRAM ON PRIJAVA.TIP_PROGR' +
        'AM_ID=TIP_PROGRAM.TIP_PROGRAM_ID'
      
        #9#9#9#9'LEFT OUTER JOIN TIP_PRODKANAL ON PRIJAVA.TIP_PK_ID = TIP_PRO' +
        'DKANAL.TIP_PK_ID,'
      
        '       GOST  LEFT OUTER JOIN TIP_STALNOSTI ON TIP_STALNOSTI.TIP_' +
        'STALNOSTI_ID = GOST.TIP_STALNOSTI_ID'
      
        '             LEFT OUTER JOIN DRZAVA ON GOST.DRZAVA_ID=DRZAVA.DRZ' +
        'AVA_ID ,PREMESTITEV, STATUS_GOSTA'
      'where GOST.STALNOST=STATUS_GOSTA.STATUS_GOSTA_ID'
      '  AND PREMESTITEV.OBRAT_ID=:Obrat'
      '  AND PRIJAVA.PRIJAVLJEN='#39'D'#39
      
        '  AND PREMESTITEV.VRSTA_STORITVE=3 AND PREMESTITEV.PRIJAVLJEN='#39'D' +
        #39
      '  AND PREMESTITEV.STATUS='#39'A'#39' AND PREMESTITEV.PROSTOR_ID=:Soba'
      '  AND PRIJAVA.OBRAT_ID=PREMESTITEV.OBRAT_ID'
      
        '  AND PRIJAVA.PRIJAVA_ID=PREMESTITEV.PRIJAVA_ID AND GOST.GOST_ID' +
        '=PRIJAVA.GOST_ID'
      '')
    Left = 914
    Top = 42
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
        Value = 2101011
      end
      item
        Name = 'Soba'
        DataType = ftInteger
        ParamType = ptInput
        Value = 116
      end>
  end
end
