object frmPonudbe: TfrmPonudbe
  Left = 28
  Top = 92
  ActiveControl = pnl_infopaket
  Caption = 'Ponudbe'
  ClientHeight = 694
  ClientWidth = 1413
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  KeyPreview = True
  OldCreateOrder = False
  Position = poScreenCenter
  WindowState = wsMaximized
  OnCreate = FormCreate
  OnKeyPress = FormKeyPress
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 242
    Top = 604
    Width = 3
    Height = 13
    Caption = 'I'
  end
  object grd: TcxGrid
    Left = 0
    Top = 378
    Width = 1413
    Height = 316
    Align = alClient
    BevelInner = bvNone
    BevelOuter = bvNone
    BorderStyle = cxcbsNone
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Arial'
    Font.Style = []
    ParentFont = False
    TabOrder = 1
    LookAndFeel.Kind = lfOffice11
    object grdw: TcxGridDBTableView
      FilterBox.Visible = fvNever
      DataController.DataSource = dsPonudbe
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      OptionsBehavior.ShowHourglassCursor = False
      OptionsData.CancelOnExit = False
      OptionsData.Deleting = False
      OptionsData.DeletingConfirmation = False
      OptionsData.Inserting = False
      OptionsView.GroupRowStyle = grsOffice11
      OptionsView.GroupSummaryLayout = gslAlignWithColumnsAndDistribute
      OptionsView.Indicator = True
      Styles.ContentEven = cxStyle2
      Styles.ContentOdd = cxStyle3
      Styles.Selection = cxStyle1
      object grdwcponudba: TcxGridDBColumn
        Caption = 'PON.'
        PropertiesClassName = 'TcxButtonEditProperties'
        Properties.Buttons = <
          item
            Caption = 'PONUDBA'
            Default = True
            Glyph.Data = {
              FA010000424DFA01000000000000FA0000002800000010000000100000000100
              08000000000000010000120B0000120B0000310000003100000000000000FFFF
              FF00FF00FF008ACFFF008BD0FF00A6DBFF00D5EEFF0070C0FE007AC5FF007AC6
              FF0082CAFF0084CBFE0065B8FE0066B9FE0065B8FD0066B9FD0070BFFE007FC4
              FB0046A5FD004BA8FD004CA8FD004FA7F80050A7F80053ADFE0053ADFD0053AE
              FD005CB2FE005CB2FD00449FF700377CD9003C80DB006CA2E8006CA2E70070A5
              E9006EA1E800406ED50011298900132B8B00152E8F00183092001C3597002A44
              AB002D48B000304BB500344FB9003752BD00334BAB003D59C600435CC1000202
              0202020225240202020202020202020202020202251225020202020202020202
              0202020226121226020202020202020202020202271212122702020202020202
              2828282828121212122828280202022E1D1C12121212121212121C1D28022E1E
              131314132F23232F141414131E282E1618181818182F2F17171818191528291A
              1B1A1A1A1A2F2F1A1B1A1B1A1B292A0D0D0D0D0F2F2F2F0D0D0C0E0C0D2A2B10
              1007101018232F1010101010072B2C08090808080809080909080808082C2D0B
              050A0A0A222F2F0B0B0B0A0511302F1F06050303222F2F0303040506202F022F
              2106010101010101010106212F0202022F2F2F2F2F2F2F2F2F2F2F2F0202}
            Hint = 'Izdelaj ponudbo'
            Kind = bkGlyph
          end>
        Properties.IncrementalSearch = False
        Properties.ViewStyle = vsButtonsOnly
        Properties.OnButtonClick = grdwcponudbaPropertiesButtonClick
        Visible = False
        HeaderHint = 'PONUDBA'
        MinWidth = 50
        Options.Filtering = False
        Options.FilteringFilteredItemsList = False
        Options.FilteringMRUItemsList = False
        Options.FilteringPopup = False
        Options.FilteringPopupMultiSelect = False
        Options.IgnoreTimeForFiltering = False
        Options.IncSearch = False
        Options.ShowEditButtons = isebAlways
        Options.GroupFooters = False
        Options.Grouping = False
        Options.HorzSizing = False
        Options.Moving = False
        Options.Sorting = False
        Width = 50
      end
      object grdwcrezervacija: TcxGridDBColumn
        Caption = 'REZ.'
        PropertiesClassName = 'TcxButtonEditProperties'
        Properties.Buttons = <
          item
            Caption = 'REZERVIRAJ'
            Default = True
            Glyph.Data = {
              DE010000424DDE01000000000000DE0000002800000010000000100000000100
              08000000000000010000120B0000120B00002A0000002A00000000000000FFFF
              FF00FF00FF00D1D0D100B3403100B8453300B8463300B7463300B8463400BD4B
              3600BF4E3600C7563A00C4523900CB5B3C00D0603E00CF613E00D86A4100D769
              4100D8694200D86A4200E0734500E1734600DF714500DF724500DC6E4400DB72
              4700E37C5200E4774700D36F4300E6805300FFDFBC00F3B86F00F3B87000EDAD
              5700EEAD5800EDAD5800F4B96F00E6A03B00E6A03C004042A7008E8E8E006767
              6700020202022828020202020228280202020202292803032829292928030328
              0202020202290303290202022903032929020202020229290202020202292902
              2902020202020202020202020202020229020202020204040404040404040404
              04020202020B0505060505060507080705020202020B0A260A250A260A250A26
              090202021C0B0B0B0B0B0B0B0B0B0B0B0C0202021C230F210E230E220E230E21
              0D0202191312101313131213131313100E020219161F1724161F141F1620161F
              11021B1B1B1B1B1B1B1B1B1B1B1B1B1B1802151E1E1E1E1E1E1E1E1E1E1E1E1E
              1A021B1B1B1B1B1B1B1B1B1B1B1B1B1D27270202020202020202020202020202
              2727}
            Hint = 'REZERVIRAJ'
            Kind = bkGlyph
          end>
        Properties.ViewStyle = vsButtonsOnly
        Properties.OnButtonClick = grdwcrezervacijaPropertiesButtonClick
        HeaderHint = 'REZERVACIJA'
        MinWidth = 50
        Options.Filtering = False
        Options.FilteringFilteredItemsList = False
        Options.FilteringMRUItemsList = False
        Options.FilteringPopup = False
        Options.FilteringPopupMultiSelect = False
        Options.IgnoreTimeForFiltering = False
        Options.IncSearch = False
        Options.ShowEditButtons = isebAlways
        Options.GroupFooters = False
        Options.Grouping = False
        Options.HorzSizing = False
        Options.Moving = False
        Options.Sorting = False
        Width = 50
      end
      object grdwDEST: TcxGridDBColumn
        DataBinding.FieldName = 'DEST'
        Width = 50
      end
      object grdwNAZIV_OBRAT: TcxGridDBColumn
        DataBinding.FieldName = 'NAZIV_OBRAT'
        Options.Editing = False
        Width = 140
      end
      object grdwNATIV_TIP_PROSTORA: TcxGridDBColumn
        DataBinding.FieldName = 'NATIV_TIP_PROSTORA'
        Options.Editing = False
      end
      object grdwSERVICE: TcxGridDBColumn
        Caption = 'Postre'#382'ba'
        DataBinding.FieldName = 'SERVICE'
        Options.Editing = False
        Width = 70
      end
      object grdwOpisStor: TcxGridDBColumn
        Caption = 'Opis S.'
        PropertiesClassName = 'TcxButtonEditProperties'
        Properties.Buttons = <
          item
            Caption = 'Opis Stor.'
            Default = True
            Glyph.Data = {
              36050000424D3605000000000000360400002800000010000000100000000100
              08000000000000010000230B0000230B00000001000000010000BF694C00C469
              5200C46E5200CA7A5700D0805D00E1A27400FF00FF00BFB9B900E7AE8500D6B9
              AE00E1C4B300E7C4B300CAD0D600EDD0C400F8E1CA00F8E1D600E7EDED00F2E7
              E100F8EDE700FEFEFE00FFFFFF00000000000000000000000000000000000000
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
              0000000000000000000000000000000000000000000000000000060606060606
              060606060606060606060606060606060B0B0B0906060606060606060606060B
              110C0C11090606060606060606060B11130401071109060606060606060B1113
              0402000107110906060606060B1113040212120F000711090606060B11130402
              02021202020007110906060D1304030202021202020200070906060D140E0503
              020212020202040C0906060B11140E050312120202041011090606060B11140E
              050308020413110A06060606060B11140E05120413110A060606060606060B11
              140E0413110A0606060606060606060B111413110A0606060606060606060606
              0B0B0A0A06060606060606060606060606060606060606060606}
            Kind = bkGlyph
          end>
        Properties.ViewStyle = vsButtonsOnly
        Properties.OnButtonClick = grdwOpisStorPropertiesButtonClick
        HeaderHint = 'Opis Storitve'
        Options.ShowEditButtons = isebAlways
        Width = 50
      end
      object grdwSTORITEV_ID: TcxGridDBColumn
        DataBinding.FieldName = 'STORITEV_ID'
        Options.Editing = False
      end
      object grdwNAZIV_STORITVE: TcxGridDBColumn
        DataBinding.FieldName = 'NAZIV_STORITVE'
        Options.Editing = False
      end
      object grdwCENA: TcxGridDBColumn
        DataBinding.FieldName = 'CENA'
        Options.Editing = False
      end
      object grdwCENA_IZ_CENIKA: TcxGridDBColumn
        DataBinding.FieldName = 'CENA_IZ_CENIKA'
        Options.Editing = False
      end
      object grdwVrednost: TcxGridDBColumn
        DataBinding.FieldName = 'Vrednost'
        Options.Editing = False
      end
      object grdwCENIK_OPIS: TcxGridDBColumn
        DataBinding.FieldName = 'CENIK_OPIS'
        Options.Editing = False
        Width = 173
      end
      object grdwpaket: TcxGridDBColumn
        Caption = 'Opis C.'
        PropertiesClassName = 'TcxButtonEditProperties'
        Properties.Buttons = <
          item
            Caption = 'PAKETINFO'
            Default = True
            Glyph.Data = {
              36050000424D3605000000000000360400002800000010000000100000000100
              08000000000000010000230B0000230B00000001000000010000BF694C00C469
              5200C46E5200CA7A5700D0805D00E1A27400FF00FF00BFB9B900E7AE8500D6B9
              AE00E1C4B300E7C4B300CAD0D600EDD0C400F8E1CA00F8E1D600E7EDED00F2E7
              E100F8EDE700FEFEFE00FFFFFF00000000000000000000000000000000000000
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
              0000000000000000000000000000000000000000000000000000060606060606
              060606060606060606060606060606060B0B0B0906060606060606060606060B
              110C0C11090606060606060606060B11130401071109060606060606060B1113
              0402000107110906060606060B1113040212120F000711090606060B11130402
              02021202020007110906060D1304030202021202020200070906060D140E0503
              020212020202040C0906060B11140E050312120202041011090606060B11140E
              050308020413110A06060606060B11140E05120413110A060606060606060B11
              140E0413110A0606060606060606060B111413110A0606060606060606060606
              0B0B0A0A06060606060606060606060606060606060606060606}
            Hint = 'Opis Paketa'
            Kind = bkGlyph
          end>
        Properties.HideSelection = False
        Properties.ViewStyle = vsButtonsOnly
        Properties.OnButtonClick = grdwpaketPropertiesButtonClick
        HeaderHint = 'Informacije o Ceniku'
        MinWidth = 50
        Options.ShowEditButtons = isebAlways
        Width = 50
      end
      object grdwVELJA_OD: TcxGridDBColumn
        DataBinding.FieldName = 'VELJA_OD'
        Options.Editing = False
      end
      object grdwVELJA_DO: TcxGridDBColumn
        DataBinding.FieldName = 'VELJA_DO'
        Options.Editing = False
      end
      object grdwPROSTIH: TcxGridDBColumn
        DataBinding.FieldName = 'PROSTIH'
        Options.Editing = False
      end
      object grdwMIN_OSEB: TcxGridDBColumn
        DataBinding.FieldName = 'MIN_OSEB'
        Visible = False
        Options.Editing = False
      end
      object grdwMAX_OSEB: TcxGridDBColumn
        DataBinding.FieldName = 'MAX_OSEB'
        Visible = False
        Options.Editing = False
      end
      object grdwOBRAT_ID: TcxGridDBColumn
        DataBinding.FieldName = 'OBRAT_ID'
        Visible = False
        Options.Editing = False
      end
      object grdwPOGODBA_ID: TcxGridDBColumn
        DataBinding.FieldName = 'POGODBA_ID'
        Visible = False
        Options.Editing = False
      end
      object grdwPARTNER_ID: TcxGridDBColumn
        DataBinding.FieldName = 'PARTNER_ID'
        Visible = False
        Options.Editing = False
      end
      object grdwVRSTA_STORITVE: TcxGridDBColumn
        DataBinding.FieldName = 'VRSTA_STORITVE'
        Visible = False
        Options.Editing = False
      end
      object grdwTIP_PROSTOR_ID: TcxGridDBColumn
        DataBinding.FieldName = 'TIP_PROSTOR_ID'
        Visible = False
        Options.Editing = False
      end
      object grdwCENIK_AI: TcxGridDBColumn
        DataBinding.FieldName = 'CENIK_AI'
        Visible = False
        Options.Editing = False
      end
      object grdwCENA_NA_SOBO: TcxGridDBColumn
        DataBinding.FieldName = 'CENA_NA_SOBO'
        Visible = False
        Options.Editing = False
      end
      object grdwKATEGORIJA_ID: TcxGridDBColumn
        DataBinding.FieldName = 'KATEGORIJA_ID'
        Visible = False
        Options.Editing = False
      end
      object grdwSKUPINA_ID: TcxGridDBColumn
        DataBinding.FieldName = 'SKUPINA_ID'
        Visible = False
        Options.Editing = False
      end
      object grdwLEGA_ID: TcxGridDBColumn
        DataBinding.FieldName = 'LEGA_ID'
        Visible = False
        Options.Editing = False
      end
      object grdwOBROKI: TcxGridDBColumn
        DataBinding.FieldName = 'OBROKI'
        Visible = False
        Options.Editing = False
      end
      object grdwHOTEL_ID: TcxGridDBColumn
        DataBinding.FieldName = 'HOTEL_ID'
        Visible = False
        Options.Editing = False
      end
      object grdwTIP_GOST_ID: TcxGridDBColumn
        DataBinding.FieldName = 'TIP_GOST_ID'
        Visible = False
        Options.Editing = False
      end
      object grdwTIP_PROGRAM_ID: TcxGridDBColumn
        DataBinding.FieldName = 'TIP_PROGRAM_ID'
        Visible = False
        Options.Editing = False
      end
      object grdwTIP_PK_ID: TcxGridDBColumn
        DataBinding.FieldName = 'TIP_PK_ID'
        Visible = False
        Options.Editing = False
      end
      object grdwKOL_PAKET: TcxGridDBColumn
        DataBinding.FieldName = 'KOL_PAKET'
        Visible = False
        Options.Editing = False
      end
    end
    object grdLevel1: TcxGridLevel
      GridView = grdw
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 52
    Width = 1413
    Height = 326
    Align = alTop
    TabOrder = 0
    object Panel3: TPanel
      Left = 1
      Top = 1
      Width = 660
      Height = 294
      Align = alLeft
      BevelOuter = bvNone
      TabOrder = 0
      object pnlCenik: TRzPanel
        Left = 0
        Top = 264
        Width = 660
        Height = 30
        Align = alBottom
        BorderOuter = fsFlatRounded
        TabOrder = 3
        Transparent = True
        object Label11: TLabel
          Left = 10
          Top = 8
          Width = 87
          Height = 16
          Caption = 'Individualni c.+'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          Transparent = True
        end
        object cbPog: TcxCheckBox
          Left = 115
          Top = 4
          Caption = 'Pogodbe'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -13
          Style.Font.Name = 'Tahoma'
          Style.Font.Style = []
          Style.LookAndFeel.Kind = lfOffice11
          Style.LookAndFeel.SkinName = 'Office2010Blue'
          Style.IsFontAssigned = True
          StyleDisabled.LookAndFeel.Kind = lfOffice11
          StyleDisabled.LookAndFeel.SkinName = 'Office2010Blue'
          StyleFocused.LookAndFeel.Kind = lfOffice11
          StyleFocused.LookAndFeel.SkinName = 'Office2010Blue'
          StyleHot.LookAndFeel.Kind = lfOffice11
          StyleHot.LookAndFeel.SkinName = 'Office2010Blue'
          TabOrder = 0
          Transparent = True
          Width = 122
        end
        object cbSkup: TcxCheckBox
          Left = 243
          Top = 4
          Caption = 'Skupinski ceniki'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -13
          Style.Font.Name = 'Tahoma'
          Style.Font.Style = []
          Style.LookAndFeel.Kind = lfOffice11
          Style.LookAndFeel.SkinName = 'Office2010Blue'
          Style.IsFontAssigned = True
          StyleDisabled.LookAndFeel.Kind = lfOffice11
          StyleDisabled.LookAndFeel.SkinName = 'Office2010Blue'
          StyleFocused.LookAndFeel.Kind = lfOffice11
          StyleFocused.LookAndFeel.SkinName = 'Office2010Blue'
          StyleHot.LookAndFeel.Kind = lfOffice11
          StyleHot.LookAndFeel.SkinName = 'Office2010Blue'
          TabOrder = 1
          Transparent = True
          Width = 135
        end
        object cbRazsiri: TcxCheckBox
          Left = 523
          Top = 4
          Caption = 'Raz'#353'irjena ponudba'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -13
          Style.Font.Name = 'Tahoma'
          Style.Font.Style = []
          Style.LookAndFeel.Kind = lfOffice11
          Style.LookAndFeel.SkinName = 'Office2010Blue'
          Style.IsFontAssigned = True
          StyleDisabled.LookAndFeel.Kind = lfOffice11
          StyleDisabled.LookAndFeel.SkinName = 'Office2010Blue'
          StyleFocused.LookAndFeel.Kind = lfOffice11
          StyleFocused.LookAndFeel.SkinName = 'Office2010Blue'
          StyleHot.LookAndFeel.Kind = lfOffice11
          StyleHot.LookAndFeel.SkinName = 'Office2010Blue'
          TabOrder = 2
          Transparent = True
          Width = 135
        end
        object cbPonudbe: TcxCheckBox
          Left = 383
          Top = 4
          Caption = 'Ceniki v ponudbi'
          ParentFont = False
          State = cbsChecked
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -13
          Style.Font.Name = 'Tahoma'
          Style.Font.Style = []
          Style.LookAndFeel.Kind = lfOffice11
          Style.LookAndFeel.SkinName = 'Office2010Blue'
          Style.IsFontAssigned = True
          StyleDisabled.LookAndFeel.Kind = lfOffice11
          StyleDisabled.LookAndFeel.SkinName = 'Office2010Blue'
          StyleFocused.LookAndFeel.Kind = lfOffice11
          StyleFocused.LookAndFeel.SkinName = 'Office2010Blue'
          StyleHot.LookAndFeel.Kind = lfOffice11
          StyleHot.LookAndFeel.SkinName = 'Office2010Blue'
          TabOrder = 3
          Transparent = True
          Width = 135
        end
      end
      object RzGroupBox1: TRzGroupBox
        Left = 362
        Top = 0
        Width = 181
        Height = 264
        Align = alLeft
        Caption = 'Nastanitev '
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clWindowText
        CaptionFont.Height = -13
        CaptionFont.Name = 'MS Sans Serif'
        CaptionFont.Style = []
        GroupStyle = gsBanner
        TabOrder = 2
        Transparent = True
        DesignSize = (
          181
          264)
        object grdtipnast: TcxGrid
          Left = 2
          Top = 24
          Width = 175
          Height = 236
          Align = alCustom
          BorderStyle = cxcbsNone
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          TabOrder = 0
          object grdtipnastW: TcxGridDBTableView
            FilterBox.CustomizeDialog = False
            FilterBox.Visible = fvNever
            OnCustomDrawCell = grdtipnastWCustomDrawCell
            DataController.DataSource = dsskupine
            DataController.Summary.DefaultGroupSummaryItems = <>
            DataController.Summary.FooterSummaryItems = <>
            DataController.Summary.SummaryGroups = <>
            Filtering.MRUItemsList = False
            Filtering.ColumnMRUItemsList = False
            OptionsCustomize.ColumnFiltering = False
            OptionsCustomize.ColumnGrouping = False
            OptionsCustomize.ColumnHidingOnGrouping = False
            OptionsCustomize.ColumnHorzSizing = False
            OptionsCustomize.ColumnMoving = False
            OptionsCustomize.ColumnSorting = False
            OptionsData.CancelOnExit = False
            OptionsData.Deleting = False
            OptionsData.DeletingConfirmation = False
            OptionsData.Inserting = False
            OptionsView.GroupByBox = False
            OptionsView.Header = False
            Styles.Inactive = cxStyle3
            Styles.Selection = cxStyle3
            object grdtipnastWSKUPINA_ID: TcxGridDBColumn
              DataBinding.FieldName = 'SKUPINA_ID'
              Visible = False
              Options.Filtering = False
            end
            object grdtipnastWSKUPINA_NAZIV: TcxGridDBColumn
              Caption = 'TIP NASTANITVE'
              DataBinding.FieldName = 'SKUPINA_NAZIV'
              Options.Editing = False
              Width = 150
            end
            object grdtipnastWI: TcxGridDBColumn
              DataBinding.FieldName = 'I'
              PropertiesClassName = 'TcxCheckBoxProperties'
              Properties.ImmediatePost = True
              Properties.ValueChecked = '1'
              Properties.ValueUnchecked = '0'
              Width = 25
              IsCaptionAssigned = True
            end
          end
          object cxGridLevel2: TcxGridLevel
            GridView = grdtipnastW
          end
        end
        object cxButton3: TcxButton
          Left = 135
          Top = 2
          Width = 20
          Height = 20
          Hint = 'Izberi vse'
          Anchors = [akTop, akRight]
          TabOrder = 1
          TabStop = False
          OnClick = cxButton3Click
          Glyph.Data = {
            76010000424D7601000000000000760000002800000020000000100000000100
            0400000000000001000000000000000000001000000000000000000000000000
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
        end
        object cxButton4: TcxButton
          Left = 156
          Top = 2
          Width = 20
          Height = 20
          Hint = 'Izberi ni'#269
          Anchors = [akTop, akRight]
          TabOrder = 2
          TabStop = False
          OnClick = cxButton4Click
          Glyph.Data = {
            76010000424D7601000000000000760000002800000020000000100000000100
            0400000000000001000000000000000000001000000000000000000000000000
            800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
            FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
            3333333333FFFFF3333333333999993333333333F77777FFF333333999999999
            3333333777333777FF3333993333339993333377FF3333377FF3399993333339
            993337777FF3333377F3393999333333993337F777FF333337FF993399933333
            399377F3777FF333377F993339993333399377F33777FF33377F993333999333
            399377F333777FF3377F993333399933399377F3333777FF377F993333339993
            399377FF3333777FF7733993333339993933373FF3333777F7F3399933333399
            99333773FF3333777733339993333339933333773FFFFFF77333333999999999
            3333333777333777333333333999993333333333377777333333}
          NumGlyphs = 2
        end
      end
      object RzGroupBox2: TRzGroupBox
        Left = 181
        Top = 0
        Width = 181
        Height = 264
        Align = alLeft
        Caption = 'Hotel'
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clWindowText
        CaptionFont.Height = -13
        CaptionFont.Name = 'MS Sans Serif'
        CaptionFont.Style = []
        GroupStyle = gsBanner
        TabOrder = 1
        Transparent = True
        DesignSize = (
          181
          264)
        object grdnastanitev: TcxGrid
          Left = 2
          Top = 24
          Width = 175
          Height = 236
          Align = alCustom
          BorderStyle = cxcbsNone
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          TabOrder = 0
          object grdnastanitevW: TcxGridDBTableView
            FilterBox.CustomizeDialog = False
            FilterBox.Visible = fvNever
            OnCustomDrawCell = grdnastanitevWCustomDrawCell
            DataController.DataSource = dshoteli
            DataController.Summary.DefaultGroupSummaryItems = <>
            DataController.Summary.FooterSummaryItems = <>
            DataController.Summary.SummaryGroups = <>
            Filtering.MRUItemsList = False
            Filtering.ColumnMRUItemsList = False
            OptionsCustomize.ColumnFiltering = False
            OptionsCustomize.ColumnGrouping = False
            OptionsCustomize.ColumnHidingOnGrouping = False
            OptionsCustomize.ColumnHorzSizing = False
            OptionsCustomize.ColumnMoving = False
            OptionsCustomize.ColumnSorting = False
            OptionsData.CancelOnExit = False
            OptionsData.Deleting = False
            OptionsData.DeletingConfirmation = False
            OptionsData.Inserting = False
            OptionsView.GroupByBox = False
            OptionsView.Header = False
            Styles.Inactive = cxStyle3
            Styles.Selection = cxStyle3
            object grdnastanitevWHOTEL_ID: TcxGridDBColumn
              DataBinding.FieldName = 'HOTEL_ID'
              Visible = False
              Options.Editing = False
            end
            object grdnastanitevWHOTEL_NAZIV: TcxGridDBColumn
              Caption = 'NASTANITEV'
              DataBinding.FieldName = 'HOTEL_NAZIV'
              Options.Editing = False
              Width = 150
            end
            object grdnastanitevWI: TcxGridDBColumn
              DataBinding.FieldName = 'I'
              PropertiesClassName = 'TcxCheckBoxProperties'
              Properties.ImmediatePost = True
              Properties.ValueChecked = '1'
              Properties.ValueUnchecked = '0'
              Properties.OnChange = cxGridDBTableView1IPropertiesChange
              Width = 25
              IsCaptionAssigned = True
            end
          end
          object cxGridLevel1: TcxGridLevel
            GridView = grdnastanitevW
          end
        end
        object cxButton1: TcxButton
          Left = 135
          Top = 2
          Width = 20
          Height = 20
          Hint = 'Izberi vse'
          Anchors = [akTop, akRight]
          TabOrder = 1
          TabStop = False
          OnClick = cxButton1Click
          Glyph.Data = {
            76010000424D7601000000000000760000002800000020000000100000000100
            0400000000000001000000000000000000001000000000000000000000000000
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
        end
        object cxButton2: TcxButton
          Left = 156
          Top = 2
          Width = 20
          Height = 20
          Hint = 'Izberi ni'#269
          Anchors = [akTop, akRight]
          TabOrder = 2
          TabStop = False
          OnClick = cxButton2Click
          Glyph.Data = {
            76010000424D7601000000000000760000002800000020000000100000000100
            0400000000000001000000000000000000001000000000000000000000000000
            800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
            FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
            3333333333FFFFF3333333333999993333333333F77777FFF333333999999999
            3333333777333777FF3333993333339993333377FF3333377FF3399993333339
            993337777FF3333377F3393999333333993337F777FF333337FF993399933333
            399377F3777FF333377F993339993333399377F33777FF33377F993333999333
            399377F333777FF3377F993333399933399377F3333777FF377F993333339993
            399377FF3333777FF7733993333339993933373FF3333777F7F3399933333399
            99333773FF3333777733339993333339933333773FFFFFF77333333999999999
            3333333777333777333333333999993333333333377777333333}
          NumGlyphs = 2
        end
      end
      object RzGroupBox3: TRzGroupBox
        Left = 0
        Top = 0
        Width = 181
        Height = 264
        Align = alLeft
        Caption = 'Destinacija '
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clWindowText
        CaptionFont.Height = -13
        CaptionFont.Name = 'MS Sans Serif'
        CaptionFont.Style = []
        GroupStyle = gsBanner
        TabOrder = 0
        Transparent = True
        VisualStyle = vsClassic
        DesignSize = (
          181
          264)
        object grddestinac: TcxGrid
          Left = 2
          Top = 24
          Width = 175
          Height = 236
          Align = alCustom
          BorderStyle = cxcbsNone
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          TabOrder = 0
          object grddestinacW: TcxGridDBTableView
            FilterBox.CustomizeDialog = False
            FilterBox.Visible = fvNever
            OnCustomDrawCell = grddestinacWCustomDrawCell
            DataController.DataSource = dsdest
            DataController.Summary.DefaultGroupSummaryItems = <>
            DataController.Summary.FooterSummaryItems = <>
            DataController.Summary.SummaryGroups = <>
            Filtering.MRUItemsList = False
            Filtering.ColumnMRUItemsList = False
            OptionsCustomize.ColumnFiltering = False
            OptionsCustomize.ColumnGrouping = False
            OptionsCustomize.ColumnHidingOnGrouping = False
            OptionsCustomize.ColumnHorzSizing = False
            OptionsCustomize.ColumnMoving = False
            OptionsCustomize.ColumnSorting = False
            OptionsData.CancelOnExit = False
            OptionsData.Deleting = False
            OptionsData.DeletingConfirmation = False
            OptionsData.Inserting = False
            OptionsView.GroupByBox = False
            OptionsView.Header = False
            Styles.Inactive = cxStyle3
            Styles.Selection = cxStyle3
            object grddestinacWDESTINACIJA_ID: TcxGridDBColumn
              DataBinding.FieldName = 'DESTINACIJA_ID'
              Visible = False
              Options.Editing = False
              Width = 102
            end
            object grddestinacWNAZIV: TcxGridDBColumn
              Caption = 'DESTINACIJA'
              DataBinding.FieldName = 'NAZIV'
              Options.Editing = False
              Width = 150
            end
            object grddestinacWI: TcxGridDBColumn
              DataBinding.FieldName = 'I'
              PropertiesClassName = 'TcxCheckBoxProperties'
              Properties.ImmediatePost = True
              Properties.NullStyle = nssUnchecked
              Properties.ValueChecked = '1'
              Properties.ValueUnchecked = '0'
              Properties.OnChange = cxGrid2DBTableView1IPropertiesChange
              Width = 25
              IsCaptionAssigned = True
            end
          end
          object grddestinacLevel1: TcxGridLevel
            GridView = grddestinacW
          end
        end
        object SpeedButton3: TcxButton
          Left = 135
          Top = 2
          Width = 20
          Height = 20
          Hint = 'Izberi vse'
          Anchors = [akTop, akRight]
          TabOrder = 1
          TabStop = False
          OnClick = SpeedButton3Click
          Glyph.Data = {
            76010000424D7601000000000000760000002800000020000000100000000100
            0400000000000001000000000000000000001000000000000000000000000000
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
        end
        object SpeedButton4: TcxButton
          Left = 156
          Top = 2
          Width = 20
          Height = 20
          Hint = 'Izberi ni'#269
          Anchors = [akTop, akRight]
          TabOrder = 2
          TabStop = False
          OnClick = SpeedButton4Click
          Glyph.Data = {
            76010000424D7601000000000000760000002800000020000000100000000100
            0400000000000001000000000000000000001000000000000000000000000000
            800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
            FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
            3333333333FFFFF3333333333999993333333333F77777FFF333333999999999
            3333333777333777FF3333993333339993333377FF3333377FF3399993333339
            993337777FF3333377F3393999333333993337F777FF333337FF993399933333
            399377F3777FF333377F993339993333399377F33777FF33377F993333999333
            399377F333777FF3377F993333399933399377F3333777FF377F993333339993
            399377FF3333777FF7733993333339993933373FF3333777F7F3399933333399
            99333773FF3333777733339993333339933333773FFFFFF77333333999999999
            3333333777333777333333333999993333333333377777333333}
          NumGlyphs = 2
        end
      end
      object RzGroupBox4: TRzGroupBox
        Left = 543
        Top = 0
        Width = 116
        Height = 264
        Align = alLeft
        Caption = 'Postre'#382'ba'
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clWindowText
        CaptionFont.Height = -13
        CaptionFont.Name = 'MS Sans Serif'
        CaptionFont.Style = []
        GroupStyle = gsBanner
        TabOrder = 4
        Transparent = True
        DesignSize = (
          116
          264)
        object grdService: TcxGrid
          Left = 2
          Top = 24
          Width = 110
          Height = 236
          Align = alCustom
          BorderStyle = cxcbsNone
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          TabOrder = 0
          object grdServiceW: TcxGridDBTableView
            FilterBox.CustomizeDialog = False
            FilterBox.Visible = fvNever
            OnCustomDrawCell = grdServiceWCustomDrawCell
            DataController.DataSource = dsService
            DataController.Summary.DefaultGroupSummaryItems = <>
            DataController.Summary.FooterSummaryItems = <>
            DataController.Summary.SummaryGroups = <>
            Filtering.MRUItemsList = False
            Filtering.ColumnMRUItemsList = False
            OptionsCustomize.ColumnFiltering = False
            OptionsCustomize.ColumnGrouping = False
            OptionsCustomize.ColumnHidingOnGrouping = False
            OptionsCustomize.ColumnHorzSizing = False
            OptionsCustomize.ColumnMoving = False
            OptionsCustomize.ColumnSorting = False
            OptionsData.CancelOnExit = False
            OptionsData.Deleting = False
            OptionsData.DeletingConfirmation = False
            OptionsData.Inserting = False
            OptionsView.GroupByBox = False
            OptionsView.Header = False
            Styles.Inactive = cxStyle3
            Styles.Selection = cxStyle3
            object grdServiceWSERVICE_ID: TcxGridDBColumn
              DataBinding.FieldName = 'SERVICE_ID'
              Visible = False
            end
            object grdServiceWSERVICE_NAZIV: TcxGridDBColumn
              DataBinding.FieldName = 'SERVICE_NAZIV'
              Options.Editing = False
              Width = 85
            end
            object grdServiceWI: TcxGridDBColumn
              DataBinding.FieldName = 'I'
              PropertiesClassName = 'TcxCheckBoxProperties'
              Properties.ImmediatePost = True
              Properties.ValueChecked = '1'
              Properties.ValueUnchecked = '0'
              Width = 25
            end
          end
          object cxGridLevel3: TcxGridLevel
            GridView = grdServiceW
          end
        end
        object cxButton5: TcxButton
          Left = 69
          Top = 2
          Width = 20
          Height = 20
          Hint = 'Izberi vse'
          Anchors = [akTop, akRight]
          TabOrder = 1
          TabStop = False
          OnClick = cxButton5Click
          Glyph.Data = {
            76010000424D7601000000000000760000002800000020000000100000000100
            0400000000000001000000000000000000001000000000000000000000000000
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
        end
        object cxButton6: TcxButton
          Left = 90
          Top = 2
          Width = 20
          Height = 20
          Hint = 'Izberi ni'#269
          Anchors = [akTop, akRight]
          TabOrder = 2
          TabStop = False
          OnClick = cxButton6Click
          Glyph.Data = {
            76010000424D7601000000000000760000002800000020000000100000000100
            0400000000000001000000000000000000001000000000000000000000000000
            800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
            FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
            3333333333FFFFF3333333333999993333333333F77777FFF333333999999999
            3333333777333777FF3333993333339993333377FF3333377FF3399993333339
            993337777FF3333377F3393999333333993337F777FF333337FF993399933333
            399377F3777FF333377F993339993333399377F33777FF33377F993333999333
            399377F333777FF3377F993333399933399377F3333777FF377F993333339993
            399377FF3333777FF7733993333339993933373FF3333777F7F3399933333399
            99333773FF3333777733339993333339933333773FFFFFF77333333999999999
            3333333777333777333333333999993333333333377777333333}
          NumGlyphs = 2
        end
      end
    end
    object Panel6: TPanel
      Left = 1
      Top = 295
      Width = 1411
      Height = 30
      Align = alBottom
      TabOrder = 2
      object btnPonudba: TcxButton
        Left = 386
        Top = 2
        Width = 177
        Height = 25
        Caption = 'PRIKA'#381'I PONUDBE'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 1
        OnClick = btnPonudbaClick
        Colors.Default = clMoneyGreen
        Colors.Pressed = clMoneyGreen
        Glyph.Data = {
          76010000424D7601000000000000760000002800000020000000100000000100
          0400000000000001000000000000000000001000000000000000000000000000
          800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333303333
          333333333337FF3333333333330003333333333333777F333333333333080333
          3333333F33777FF33F3333B33B000B33B3333373F777773F7333333BBB0B0BBB
          33333337737F7F77F333333BBB0F0BBB33333337337373F73F3333BBB0F7F0BB
          B333337F3737F73F7F3333BB0FB7BF0BB3333F737F37F37F73FFBBBB0BF7FB0B
          BBB3773F7F37337F377333BB0FBFBF0BB333337F73F333737F3333BBB0FBF0BB
          B3333373F73FF7337333333BBB000BBB33333337FF777337F333333BBBBBBBBB
          3333333773FF3F773F3333B33BBBBB33B33333733773773373333333333B3333
          333333333337F33333333333333B333333333333333733333333}
        LookAndFeel.Kind = lfOffice11
        NumGlyphs = 2
      end
      object RadioGroup1: TRzRadioGroup
        Left = 1027
        Top = 0
        Width = 370
        Height = 26
        Align = alCustom
        Columns = 5
        ItemHeight = 10
        Items.Strings = (
          '-----------'
          'RULE'
          'CHOOSE'
          'ALL_ROWS'
          'FIRST_ROWS')
        ParentColor = True
        StartYPos = -5
        TabOrder = 0
        Transparent = True
        VerticalSpacing = 1
        OnClick = RadioGroup1Click
      end
      object btnSeznamRez: TcxButton
        Left = 789
        Top = 2
        Width = 115
        Height = 25
        Hint = 'Seznam rezervacij'
        Caption = 'Seznam rezervacij'
        ParentShowHint = False
        ShowHint = True
        TabOrder = 2
        OnClick = btnSeznamRezClick
        Glyph.Data = {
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
        LookAndFeel.Kind = lfOffice11
        NumGlyphs = 2
      end
      object btnNovaRez: TcxButton
        Left = 672
        Top = 2
        Width = 115
        Height = 25
        Hint = 'Nova rezervacija'
        Caption = 'Nova rezervacija'
        ParentShowHint = False
        ShowHint = True
        TabOrder = 3
        OnClick = btnNovaRezClick
        Glyph.Data = {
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
        LookAndFeel.Kind = lfOffice11
        NumGlyphs = 2
      end
      object cbCheckZased: TcxCheckBox
        Left = 115
        Top = 4
        Caption = 'Upo'#353'tevanje zasedenosti'
        ParentFont = False
        Properties.Alignment = taLeftJustify
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -13
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.LookAndFeel.Kind = lfOffice11
        Style.LookAndFeel.SkinName = 'Office2010Blue'
        Style.IsFontAssigned = True
        StyleDisabled.LookAndFeel.Kind = lfOffice11
        StyleDisabled.LookAndFeel.SkinName = 'Office2010Blue'
        StyleFocused.LookAndFeel.Kind = lfOffice11
        StyleFocused.LookAndFeel.SkinName = 'Office2010Blue'
        StyleHot.LookAndFeel.Kind = lfOffice11
        StyleHot.LookAndFeel.SkinName = 'Office2010Blue'
        TabOrder = 4
        Transparent = True
        Width = 180
      end
    end
    object Panel4: TRzPanel
      Left = 661
      Top = 1
      Width = 751
      Height = 294
      Align = alClient
      BorderOuter = fsFlatRounded
      TabOrder = 1
      Transparent = True
      object Label18: TLabel
        Left = 12
        Top = 9
        Width = 59
        Height = 16
        Caption = 'Ime gosta'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        Transparent = True
      end
      object Naslov: TLabel
        Left = 388
        Top = 109
        Width = 43
        Height = 16
        Caption = 'Naslov'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        Transparent = True
        Visible = False
      end
      object Label8: TLabel
        Left = 386
        Top = 131
        Width = 35
        Height = 16
        Caption = 'Po'#353'ta'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        Transparent = True
        Visible = False
      end
      object Label24: TLabel
        Left = 386
        Top = 155
        Width = 43
        Height = 16
        Caption = 'Dr'#382'ava'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        Transparent = True
        Visible = False
      end
      object Label16: TLabel
        Left = 386
        Top = 184
        Width = 28
        Height = 16
        Caption = 'Spol'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        Transparent = True
        Visible = False
      end
      object Label9: TLabel
        Left = 386
        Top = 207
        Width = 46
        Height = 16
        Caption = 'Telefon'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        Transparent = True
        Visible = False
      end
      object Label13: TLabel
        Left = 569
        Top = 207
        Width = 45
        Height = 16
        Caption = 'Telefax'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        Transparent = True
        Visible = False
      end
      object Label14: TLabel
        Left = 386
        Top = 227
        Width = 38
        Height = 16
        Caption = 'E-mail'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        Transparent = True
        Visible = False
      end
      object edRojen: TcxTextEdit
        Left = 367
        Top = 52
        TabStop = False
        ParentFont = False
        Properties.ReadOnly = True
        Style.Font.Charset = EASTEUROPE_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -11
        Style.Font.Name = 'Arial'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        TabOrder = 5
        Width = 110
      end
      object edOpomba: TcxMemo
        Left = 483
        Top = 5
        TabStop = False
        Lines.Strings = (
          'edOpomba')
        Properties.ReadOnly = True
        TabOrder = 18
        Height = 69
        Width = 266
      end
      object edStatus: TcxTextEdit
        Left = 74
        Top = 52
        TabStop = False
        AutoSize = False
        BeepOnEnter = False
        ParentFont = False
        Properties.CharCase = ecUpperCase
        Properties.ReadOnly = True
        Style.BorderStyle = ebsOffice11
        Style.Font.Charset = EASTEUROPE_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -11
        Style.Font.Name = 'Arial'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        TabOrder = 4
        Height = 22
        Width = 291
      end
      object edPodatkiG: TcxTextEdit
        Left = 74
        Top = 29
        TabStop = False
        AutoSize = False
        BeepOnEnter = False
        ParentFont = False
        Properties.CharCase = ecUpperCase
        Properties.ReadOnly = True
        Style.BorderStyle = ebsOffice11
        Style.Font.Charset = EASTEUROPE_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -11
        Style.Font.Name = 'Arial'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        TabOrder = 3
        Height = 22
        Width = 403
      end
      object Panel5: TRzPanel
        Left = 2
        Top = 262
        Width = 747
        Height = 30
        Align = alBottom
        BorderOuter = fsFlatRounded
        TabOrder = 16
        Transparent = True
        object btnPodatGosta: TcxButton
          Left = 10
          Top = 3
          Width = 115
          Height = 25
          Caption = 'Podatki gosta'
          TabOrder = 0
          OnClick = btnPodatGostaClick
          Glyph.Data = {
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
          LookAndFeel.Kind = lfOffice11
          NumGlyphs = 2
        end
        object btnVsebinaGosta: TcxButton
          Left = 127
          Top = 3
          Width = 115
          Height = 25
          Caption = 'Vsebina gosta'
          TabOrder = 1
          OnClick = btnVsebinaGostaClick
          Glyph.Data = {
            76010000424D7601000000000000760000002800000020000000100000000100
            0400000000000001000000000000000000001000000000000000000000000000
            800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
            FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00555555555555
            55555555FFFFFFFF5555555000000005555555577777777FF555550999999900
            55555575555555775F55509999999901055557F55555557F75F5001111111101
            105577FFFFFFFF7FF75F00000000000011057777777777775F755070FFFFFF0F
            01105777F555557F7FF75500FFFFFF0F00105577F555FF7F77575550FF70000F
            0F0055575FF777757F775555000FFFFF0F005555777555FF7F77555550FF7000
            0F055555575FF777757F555555000FFFFF05555555777555FF7F55555550FF70
            0005555555575FF7777555555555000555555555555577755555555555555555
            5555555555555555555555555555555555555555555555555555}
          LookAndFeel.Kind = lfOffice11
          NumGlyphs = 2
        end
        object btnPocisti: TcxButton
          Left = 244
          Top = 3
          Width = 115
          Height = 25
          Caption = 'Po'#269'isti'
          TabOrder = 2
          OnClick = btnPocistiClick
          Glyph.Data = {
            76010000424D7601000000000000760000002800000020000000100000000100
            0400000000000001000000000000000000001000000000000000000000000000
            800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
            FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00500005000555
            555557777F777555F55500000000555055557777777755F75555005500055055
            555577F5777F57555555005550055555555577FF577F5FF55555500550050055
            5555577FF77577FF555555005050110555555577F757777FF555555505099910
            555555FF75777777FF555005550999910555577F5F77777775F5500505509990
            3055577F75F77777575F55005055090B030555775755777575755555555550B0
            B03055555F555757575755550555550B0B335555755555757555555555555550
            BBB35555F55555575F555550555555550BBB55575555555575F5555555555555
            50BB555555555555575F555555555555550B5555555555555575}
          LookAndFeel.Kind = lfOffice11
          NumGlyphs = 2
        end
      end
      object Panel9: TRzPanel
        Left = 483
        Top = 7
        Width = 127
        Height = 90
        BorderOuter = fsButtonUp
        TabOrder = 17
        Transparent = True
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
          Transparent = True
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
          Transparent = True
        end
        object lbl_K: TLabel
          Left = 4
          Top = 36
          Width = 36
          Height = 13
          Caption = 'Stanje :'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clGreen
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          Transparent = True
        end
        object lbl_K_vr: TLabel
          Left = 45
          Top = 36
          Width = 13
          Height = 13
          Caption = '---'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clGreen
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
          Transparent = True
        end
        object SpeedButton5: TcxButton
          Left = 0
          Top = 67
          Width = 126
          Height = 22
          Caption = 'PZ - opomba'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          TabOrder = 0
          OnClick = SpeedButton5Click
          Glyph.Data = {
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
          LookAndFeel.Kind = lfOffice11
          LookAndFeel.NativeStyle = False
          NumGlyphs = 2
        end
      end
      object edSpol: TRzRadioGroup
        Left = 448
        Top = 170
        Width = 290
        Height = 32
        Columns = 2
        ItemFrameColor = 8409372
        ItemHotTrack = True
        ItemHighlightColor = 2203937
        Items.Strings = (
          'Mo'#353'ki'
          #381'enski')
        ParentColor = True
        StartYPos = 0
        TabOrder = 11
        Transparent = True
        Visible = False
      end
      object edNaslov: TcxTextEdit
        Left = 448
        Top = 103
        ParentFont = False
        Properties.CharCase = ecUpperCase
        Style.BorderStyle = ebsOffice11
        Style.Font.Charset = EASTEUROPE_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -13
        Style.Font.Name = 'Arial'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        TabOrder = 6
        Visible = False
        Width = 290
      end
      object edPosta: TcxTextEdit
        Left = 508
        Top = 127
        ParentFont = False
        Properties.CharCase = ecUpperCase
        Style.BorderStyle = ebsOffice11
        Style.Font.Charset = EASTEUROPE_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -13
        Style.Font.Name = 'Arial'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        TabOrder = 8
        Visible = False
        OnKeyDown = edPosta_idKeyDown
        Width = 230
      end
      object edDrz_id: TcxTextEdit
        Left = 448
        Top = 151
        ParentFont = False
        Properties.CharCase = ecUpperCase
        Style.BorderStyle = ebsOffice11
        Style.Font.Charset = EASTEUROPE_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -13
        Style.Font.Name = 'Arial'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        TabOrder = 9
        Visible = False
        OnExit = edDrz_idExit
        OnKeyDown = edDrz_idKeyDown
        Width = 59
      end
      object edDrzava: TcxTextEdit
        Left = 508
        Top = 151
        TabStop = False
        ParentFont = False
        Properties.CharCase = ecUpperCase
        Style.BorderStyle = ebsOffice11
        Style.Font.Charset = EASTEUROPE_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -13
        Style.Font.Name = 'Arial'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        TabOrder = 10
        Visible = False
        Width = 230
      end
      object edPosta_id: TcxTextEdit
        Left = 448
        Top = 127
        ParentFont = False
        Properties.CharCase = ecUpperCase
        Style.BorderStyle = ebsOffice11
        Style.Font.Charset = EASTEUROPE_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -13
        Style.Font.Name = 'Arial'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        TabOrder = 7
        Visible = False
        OnExit = edPosta_idExit
        OnKeyDown = edPosta_idKeyDown
        Width = 59
      end
      object edTel: TcxTextEdit
        Left = 448
        Top = 203
        ParentFont = False
        Properties.CharCase = ecUpperCase
        Style.BorderStyle = ebsOffice11
        Style.Font.Charset = EASTEUROPE_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -13
        Style.Font.Name = 'Arial'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        TabOrder = 12
        Visible = False
        Width = 120
      end
      object edMail: TcxTextEdit
        Left = 448
        Top = 227
        ParentFont = False
        Style.BorderStyle = ebsOffice11
        Style.Font.Charset = EASTEUROPE_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -13
        Style.Font.Name = 'Arial'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        TabOrder = 14
        Visible = False
        Width = 290
      end
      object edFax: TcxTextEdit
        Left = 614
        Top = 203
        ParentFont = False
        Properties.CharCase = ecUpperCase
        Style.BorderStyle = ebsOffice11
        Style.Font.Charset = EASTEUROPE_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -13
        Style.Font.Name = 'Arial'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        TabOrder = 13
        Visible = False
        Width = 124
      end
      object edGost_id: TcxTextEdit
        Left = 367
        Top = 5
        TabStop = False
        ParentFont = False
        Properties.OnChange = edGost_idPropertiesChange
        Style.BorderStyle = ebsOffice11
        Style.Font.Charset = EASTEUROPE_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -13
        Style.Font.Name = 'Arial'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        TabOrder = 1
        Width = 110
      end
      object edGost: TcxTextEdit
        Left = 74
        Top = 5
        AutoSize = False
        BeepOnEnter = False
        ParentFont = False
        Properties.CharCase = ecUpperCase
        Properties.OnChange = edGostChange
        Style.BorderStyle = ebsOffice11
        Style.Font.Charset = EASTEUROPE_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -13
        Style.Font.Name = 'Arial'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        TabOrder = 0
        OnEnter = edGostEnter
        OnExit = edGostExit
        OnKeyDown = edGostKeyDown
        Height = 24
        Width = 290
      end
      object grdPromGost: TcxGrid
        Left = 2
        Top = 99
        Width = 747
        Height = 163
        Align = alBottom
        TabOrder = 15
        Visible = False
        object grdPromGostDBTableView1: TcxGridDBTableView
          FilterBox.Visible = fvNever
          OnCustomDrawCell = grdPromGostDBTableView1CustomDrawCell
          DataController.DataSource = dsPromGost
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          OptionsData.CancelOnExit = False
          OptionsData.Deleting = False
          OptionsData.DeletingConfirmation = False
          OptionsData.Inserting = False
          OptionsView.GroupByBox = False
          OptionsView.Indicator = True
          object grdPromGostDBTableView1OPERACIJA: TcxGridDBColumn
            DataBinding.FieldName = 'OPERACIJA'
            PropertiesClassName = 'TcxButtonEditProperties'
            Properties.Buttons = <
              item
                ContentAlignment = taRightJustify
                Default = True
                Glyph.Data = {
                  36050000424D3605000000000000360400002800000010000000100000000100
                  08000000000000010000330B0000330B00000001000000000000840000006B18
                  00008C21000084291000B54A10008C3921009C422100734A290094633900B563
                  390094634200CE734200CEAD8C00E7C6AD00FFDEB500FFE7CE00FFEFD600FFEF
                  E700FFF7EF00FF00FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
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
                  FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00131313131313
                  1313131313131313131313131313080713131313131313131313131313131007
                  0713131313131313131313131313110C0707131313131313131313131313110F
                  0C070707070713131313131308070F10100E0E0F0C080707131313080D0D0F10
                  0A0504090F0E0C070713080D0F11101010050210100F0E0C07070D0F11101010
                  1005021010100F0E0C07121111101010030502101010100F0F07121211111010
                  0A0301101010100F0F070F12121111101010101010100F120C08130F12121111
                  11060B10100F120C081313130F141212120000100F100C081313131313130F12
                  1210100E0C081313131313131313131313131313131313131313}
                Kind = bkGlyph
              end>
            Properties.OnButtonClick = grdPromGostDBTableView1OPERACIJAPropertiesButtonClick
            Options.ShowEditButtons = isebAlways
            Width = 40
          end
          object grdPromGostDBTableView1R_ID: TcxGridDBColumn
            DataBinding.FieldName = 'R_ID'
            FooterAlignmentHorz = taRightJustify
            Options.Editing = False
          end
          object grdPromGostDBTableView1D_ID: TcxGridDBColumn
            DataBinding.FieldName = 'D_ID'
            Visible = False
            Options.Editing = False
          end
          object grdPromGostDBTableView1P_ID: TcxGridDBColumn
            DataBinding.FieldName = 'P_ID'
            Visible = False
            Options.Editing = False
          end
          object grdPromGostDBTableView1HOTEL: TcxGridDBColumn
            DataBinding.FieldName = 'HOTEL'
            Options.Editing = False
            Width = 150
          end
          object grdPromGostDBTableView1PRIHOD: TcxGridDBColumn
            DataBinding.FieldName = 'PRIHOD'
            Options.Editing = False
            Width = 65
          end
          object grdPromGostDBTableView1ODHOD: TcxGridDBColumn
            DataBinding.FieldName = 'ODHOD'
            Options.Editing = False
            Width = 65
          end
          object grdPromGostDBTableView1DNI: TcxGridDBColumn
            DataBinding.FieldName = 'DNI'
            Options.Editing = False
            Width = 30
          end
          object grdPromGostDBTableView1CENA: TcxGridDBColumn
            DataBinding.FieldName = 'CENA'
            Options.Editing = False
            Width = 45
          end
          object grdPromGostDBTableView1OPOMBA: TcxGridDBColumn
            DataBinding.FieldName = 'OPOMBA'
            Options.Editing = False
            Width = 300
          end
          object grdPromGostDBTableView1TIP_PROSTOR: TcxGridDBColumn
            DataBinding.FieldName = 'TIP_PROSTOR'
            Options.Editing = False
            Width = 160
          end
          object grdPromGostDBTableView1SOB: TcxGridDBColumn
            DataBinding.FieldName = 'SOB'
            Options.Editing = False
            Width = 30
          end
          object grdPromGostDBTableView1OSEB: TcxGridDBColumn
            DataBinding.FieldName = 'OSEB'
            Options.Editing = False
            Width = 30
          end
          object grdPromGostDBTableView1PRIJ: TcxGridDBColumn
            DataBinding.FieldName = 'PRIJ'
            Options.Editing = False
            Width = 30
          end
          object grdPromGostDBTableView1STORITEV: TcxGridDBColumn
            DataBinding.FieldName = 'STORITEV'
            Options.Editing = False
            Width = 160
          end
          object grdPromGostDBTableView1CENIK: TcxGridDBColumn
            DataBinding.FieldName = 'CENIK'
            Options.Editing = False
            Width = 150
          end
          object grdPromGostDBTableView1S_ID: TcxGridDBColumn
            DataBinding.FieldName = 'S_ID'
            Options.Editing = False
            Width = 60
          end
          object grdPromGostDBTableView1POG: TcxGridDBColumn
            DataBinding.FieldName = 'POG'
            Options.Editing = False
            Width = 60
          end
          object grdPromGostDBTableView1IME_GOSTA: TcxGridDBColumn
            DataBinding.FieldName = 'IME_GOSTA'
            Options.Editing = False
            Width = 200
          end
          object grdPromGostDBTableView1PARTNER: TcxGridDBColumn
            DataBinding.FieldName = 'PARTNER'
            Options.Editing = False
            Width = 200
          end
          object grdPromGostDBTableView1STATUS_R: TcxGridDBColumn
            DataBinding.FieldName = 'STATUS_R'
            Options.Editing = False
          end
          object grdPromGostDBTableView1STATUS: TcxGridDBColumn
            DataBinding.FieldName = 'STATUS'
            Options.Editing = False
          end
        end
        object grdPromGostLevel1: TcxGridLevel
          GridView = grdPromGostDBTableView1
        end
      end
      object grdSubGost: TcxGrid
        Left = 298
        Top = 245
        Width = 750
        Height = 163
        TabOrder = 2
        OnExit = grdSubGostExit
        LookAndFeel.Kind = lfUltraFlat
        object grdSubGostDBTableView1: TcxGridDBTableView
          OnDblClick = grdSubGostDBTableView1DblClick
          OnKeyDown = grdSubGostDBTableView1KeyDown
          FilterBox.CustomizeDialog = False
          FilterBox.Visible = fvNever
          OnCustomDrawCell = grdSubGostDBTableView1CustomDrawCell
          DataController.DataSource = dssubgost
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          Filtering.MRUItemsList = False
          Filtering.ColumnMRUItemsList = False
          OptionsBehavior.IncSearch = True
          OptionsSelection.CellSelect = False
          OptionsView.GroupByBox = False
          object grdSubGostDBTableView1NAZIV: TcxGridDBColumn
            Caption = 'Ime gosta'
            DataBinding.FieldName = 'NAZIV'
          end
          object grdSubGostDBTableView1NAS_ULICA: TcxGridDBColumn
            Caption = 'Naslov'
            DataBinding.FieldName = 'NAS_ULICA'
          end
          object grdSubGostDBTableView1NAS_KRAJ: TcxGridDBColumn
            Caption = 'Kraj'
            DataBinding.FieldName = 'NAS_KRAJ'
          end
          object grdSubGostDBTableView1DAT_ROJSTVA: TcxGridDBColumn
            Caption = 'Rojen'
            DataBinding.FieldName = 'DAT_ROJSTVA'
          end
          object grdSubGostDBTableView1CRM: TcxGridDBColumn
            DataBinding.FieldName = 'CRM'
            Visible = False
          end
          object grdSubGostDBTableView1STATUS: TcxGridDBColumn
            Caption = 'Status'
            DataBinding.FieldName = 'STATUS'
          end
          object grdSubGostDBTableView1OPOMBA: TcxGridDBColumn
            Caption = 'Opomba'
            DataBinding.FieldName = 'OPOMBA'
          end
          object grdSubGostDBTableView1OZNAKA: TcxGridDBColumn
            Caption = 'Dr'#382'.'
            DataBinding.FieldName = 'OZNAKA'
          end
          object grdSubGostDBTableView1TEL: TcxGridDBColumn
            Caption = 'Tel.'
            DataBinding.FieldName = 'TEL'
          end
          object grdSubGostDBTableView1EMAIL: TcxGridDBColumn
            Caption = 'Email'
            DataBinding.FieldName = 'EMAIL'
          end
          object grdSubGostDBTableView1SPOL: TcxGridDBColumn
            Caption = 'Spol'
            DataBinding.FieldName = 'SPOL'
            Visible = False
          end
          object grdSubGostDBTableView1GOST_ID: TcxGridDBColumn
            DataBinding.FieldName = 'GOST_ID'
            Visible = False
          end
        end
        object grdSubGostLevel1: TcxGridLevel
          GridView = grdSubGostDBTableView1
        end
      end
    end
  end
  object pnl_zasedenost: TROS_L_okno
    Left = 762
    Top = 482
    Width = 1019
    Height = 540
    Caption = 'Zasedenost po tipih prostorov'
    TabOrder = 8
    object cxDBPivotGrid1: TcxDBPivotGrid
      Left = 1
      Top = 27
      Width = 1013
      Height = 492
      Align = alClient
      DataSource = dmZasedenost.dsZasedenost
      Groups = <
        item
          IsCaptionAssigned = True
          Caption = 'FieldGroup 1'
        end
        item
          IsCaptionAssigned = True
          Caption = 'FieldGroup 2'
        end
        item
          IsCaptionAssigned = True
          Caption = 'FieldGroup 3'
        end>
      OptionsDataField.Width = 100
      OptionsPrefilter.Visible = pfvNever
      OptionsView.ColumnFields = False
      OptionsView.ColumnGrandTotals = False
      OptionsView.ColumnTotals = False
      OptionsView.DataFields = False
      OptionsView.RowGrandTotalWidth = 203
      TabOrder = 0
      OnCustomDrawColumnHeader = cxDBPivotGrid1CustomDrawColumnHeader
      OnCustomDrawCell = cxDBPivotGrid1CustomDrawCell
      object cxDBPivotGrid1NAZIV_HOT: TcxDBPivotGridField
        Area = faRow
        AreaIndex = 0
        IsCaptionAssigned = True
        Caption = 'Obrat'
        DataBinding.FieldName = 'NAZIV_HOT'
        GroupIndex = 0
        GroupExpanded = False
        Visible = True
        Width = 135
      end
      object cxDBPivotGrid1NAZIV_KAT: TcxDBPivotGridField
        Area = faRow
        AreaIndex = 1
        IsCaptionAssigned = True
        Caption = 'Hotel'
        DataBinding.FieldName = 'NAZIV_KAT'
        GroupIndex = 1
        GroupExpanded = False
        Visible = True
        Width = 125
      end
      object cxDBPivotGrid1NAZIV_TIP: TcxDBPivotGridField
        Area = faRow
        AreaIndex = 2
        IsCaptionAssigned = True
        Caption = 'Tip prostora'
        DataBinding.FieldName = 'NAZIV_TIP'
        GroupIndex = 2
        GroupExpanded = False
        Visible = True
        Width = 136
      end
      object cxDBPivotGrid1DATUM: TcxDBPivotGridField
        Area = faColumn
        AreaIndex = 0
        IsCaptionAssigned = True
        Caption = 'Datum'
        DataBinding.FieldName = 'DATUM'
        DisplayFormat = 'ddd dd.mm'
        Visible = True
        Width = 59
      end
      object cxDBPivotGrid1PROSTO: TcxDBPivotGridField
        Area = faData
        AreaIndex = 0
        IsCaptionAssigned = True
        Caption = 'Prosto'
        DataBinding.FieldName = 'PROSTO'
        Visible = True
      end
    end
    object Panel10: TPanel
      Left = 1
      Top = 1
      Width = 1013
      Height = 26
      Align = alTop
      TabOrder = 1
      object Label7: TLabel
        Left = 20
        Top = 5
        Width = 52
        Height = 13
        Caption = 'Od datuma'
        Color = clBtnFace
        ParentColor = False
      end
      object Label10: TLabel
        Left = 225
        Top = 5
        Width = 52
        Height = 13
        Caption = 'Do datuma'
      end
      object btnRefresh: TSpeedButton
        Left = 452
        Top = 1
        Width = 21
        Height = 22
        Hint = 'Osve'#382'i pregled zasedenosti po tipih prostorov'
        Glyph.Data = {
          76010000424D7601000000000000760000002800000020000000100000000100
          0400000000000001000000000000000000001000000010000000000000000000
          800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
          3333333333FFFFF3333333333999993333333333F77777FFF333333999999999
          3333333777333777FF33339993707399933333773337F3777FF3399933000339
          9933377333777F3377F3399333707333993337733337333337FF993333333333
          399377F33333F333377F993333303333399377F33337FF333373993333707333
          333377F333777F333333993333101333333377F333777F3FFFFF993333000399
          999377FF33777F77777F3993330003399993373FF3777F37777F399933000333
          99933773FF777F3F777F339993707399999333773F373F77777F333999999999
          3393333777333777337333333999993333333333377777333333}
        NumGlyphs = 2
        ParentShowHint = False
        ShowHint = True
        OnClick = btnRefreshClick
      end
      object cxDateEdit1: TcxDateEdit
        Left = 78
        Top = 2
        Properties.OnEditValueChanged = cxDateEdit1PropertiesEditValueChanged
        TabOrder = 0
        Width = 121
      end
      object cxDateEdit2: TcxDateEdit
        Left = 283
        Top = 2
        Properties.OnEditValueChanged = cxDateEdit1PropertiesEditValueChanged
        TabOrder = 1
        Width = 121
      end
      object cxButton8: TcxButton
        Left = 899
        Top = 1
        Width = 113
        Height = 24
        Align = alRight
        Cancel = True
        Caption = 'Zapri Informacije'
        TabOrder = 2
        OnClick = cxButton8Click
        Glyph.Data = {
          36050000424D3605000000000000360400002800000010000000100000000100
          08000000000000010000120B0000120B0000000100000000000000000000FFFF
          FF00FF00FF00D2D6D6008AA6FE009AB2FE005276FA007A96FE0092AAFA004266
          F2006A86F600869EFA004662E6005E76E600768AEA003652E200263ACE002E42
          CE004A5AD2005262D20002029A003636CA00EAEAEA00AAAAAA00000000000000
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
          0000000000000000000000000000000000000000000000000000020202020214
          141414141402020202020202021414100F09090F101414020202020214100909
          0909090909091014020202141009151509090909151509101402021409151616
          1509091516161509140214110615171616151516161715061114140C06061517
          16161616171506060C1414060A0A0A1503030303150A0A0A0614140A0A0A0A15
          03030303150A0A0A0A14140D0707150303171703031507070D1414120B150303
          171515170303150B121402140B151717150404151717150B1402021412081515
          0808080815150812140202021413080505050505050813140202020202141413
          0E04040E13141402020202020202021414141414140202020202}
      end
    end
  end
  object pnlCall_C: TROS_L_okno
    Left = 65
    Top = 371
    Width = 660
    Height = 445
    Caption = 'CALL CENTER - LOG'
    TabOrder = 3
    object Panel7: TPanel
      Left = 1
      Top = 394
      Width = 654
      Height = 30
      Align = alBottom
      TabOrder = 0
      object cxButton7: TcxButton
        Left = 540
        Top = 1
        Width = 113
        Height = 28
        Align = alRight
        Cancel = True
        Caption = 'Zapri Informacije'
        TabOrder = 0
        OnClick = cxButton7Click
        Glyph.Data = {
          36050000424D3605000000000000360400002800000010000000100000000100
          08000000000000010000120B0000120B0000000100000000000000000000FFFF
          FF00FF00FF00D2D6D6008AA6FE009AB2FE005276FA007A96FE0092AAFA004266
          F2006A86F600869EFA004662E6005E76E600768AEA003652E200263ACE002E42
          CE004A5AD2005262D20002029A003636CA00EAEAEA00AAAAAA00000000000000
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
          0000000000000000000000000000000000000000000000000000020202020214
          141414141402020202020202021414100F09090F101414020202020214100909
          0909090909091014020202141009151509090909151509101402021409151616
          1509091516161509140214110615171616151516161715061114140C06061517
          16161616171506060C1414060A0A0A1503030303150A0A0A0614140A0A0A0A15
          03030303150A0A0A0A14140D0707150303171703031507070D1414120B150303
          171515170303150B121402140B151717150404151717150B1402021412081515
          0808080815150812140202021413080505050505050813140202020202141413
          0E04040E13141402020202020202021414141414140202020202}
      end
    end
    object Panel8: TPanel
      Left = 1
      Top = 1
      Width = 654
      Height = 144
      Align = alTop
      TabOrder = 1
      object Label2: TLabel
        Left = 12
        Top = 43
        Width = 59
        Height = 16
        Caption = 'Ime gosta'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        Transparent = True
      end
      object Label3: TLabel
        Left = 12
        Top = 17
        Width = 80
        Height = 16
        Caption = 'Telefonsta '#353't.'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        Transparent = True
      end
      object Label4: TLabel
        Left = 343
        Top = 17
        Width = 39
        Height = 16
        Caption = 'Datum'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        Transparent = True
      end
      object Label5: TLabel
        Left = 12
        Top = 65
        Width = 53
        Height = 16
        Caption = 'Opomba'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        Transparent = True
      end
      object edLogGost: TcxTextEdit
        Left = 100
        Top = 39
        AutoSize = False
        BeepOnEnter = False
        ParentFont = False
        Properties.CharCase = ecUpperCase
        Properties.ReadOnly = True
        Style.BorderStyle = ebsOffice11
        Style.Font.Charset = EASTEUROPE_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -13
        Style.Font.Name = 'Arial'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        TabOrder = 0
        Height = 24
        Width = 290
      end
      object edLogGostId: TcxTextEdit
        Left = 396
        Top = 39
        TabStop = False
        ParentFont = False
        Properties.ReadOnly = True
        Style.BorderStyle = ebsOffice11
        Style.Font.Charset = EASTEUROPE_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -13
        Style.Font.Name = 'Arial'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        TabOrder = 1
        Width = 110
      end
      object edLogOpomba: TcxMemo
        Left = 100
        Top = 64
        TabStop = False
        Lines.Strings = (
          '')
        Properties.ReadOnly = False
        TabOrder = 2
        OnExit = edLogOpombaExit
        Height = 71
        Width = 405
      end
      object edLogTel: TcxTextEdit
        Left = 100
        Top = 14
        TabStop = False
        ParentFont = False
        Properties.ReadOnly = True
        Style.BorderStyle = ebsOffice11
        Style.Font.Charset = EASTEUROPE_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -13
        Style.Font.Name = 'Arial'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        TabOrder = 3
        Width = 110
      end
      object edLogDat: TcxTextEdit
        Left = 396
        Top = 14
        TabStop = False
        ParentFont = False
        Properties.ReadOnly = True
        Style.BorderStyle = ebsOffice11
        Style.Font.Charset = EASTEUROPE_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -13
        Style.Font.Name = 'Arial'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        TabOrder = 4
        Width = 110
      end
    end
    object grdCall_LOG: TcxGrid
      Left = 1
      Top = 145
      Width = 654
      Height = 249
      Align = alClient
      TabOrder = 2
      object grdCall_LOGDBTableView1: TcxGridDBTableView
        FilterBox.Visible = fvNever
        DataController.DataSource = dsCall_LOG
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        OptionsData.CancelOnExit = False
        OptionsData.Deleting = False
        OptionsData.DeletingConfirmation = False
        OptionsData.Inserting = False
        OptionsView.GroupByBox = False
        object grdCall_LOGDBTableView1DATUM: TcxGridDBColumn
          DataBinding.FieldName = 'DATUM'
          Options.Editing = False
          Width = 105
        end
        object grdCall_LOGDBTableView1IME_GOSTA: TcxGridDBColumn
          DataBinding.FieldName = 'IME_GOSTA'
          Options.Editing = False
          Width = 160
        end
        object grdCall_LOGDBTableView1OPOMBA: TcxGridDBColumn
          DataBinding.FieldName = 'OPOMBA'
          Options.Editing = False
          Width = 280
        end
        object grdCall_LOGDBTableView1NAZIV: TcxGridDBColumn
          DataBinding.FieldName = 'NAZIV'
          Options.Editing = False
          Width = 180
        end
      end
      object grdCall_LOGLevel1: TcxGridLevel
        GridView = grdCall_LOGDBTableView1
      end
    end
  end
  object pnl_infopaket: TROS_L_okno
    Left = 166
    Top = 447
    Width = 697
    Height = 380
    OnShow = pnl_infopaketShow
    TabOrder = 2
    object WB: TWebBrowser
      Left = 1
      Top = 1
      Width = 691
      Height = 328
      Align = alClient
      TabOrder = 2
      ExplicitLeft = 35
      ExplicitTop = 6
      ExplicitWidth = 408
      ExplicitHeight = 211
      ControlData = {
        4C0000006B470000E62100000000000000000000000000000000000000000000
        000000004C000000000000000000000001000000E0D057007335CF11AE690800
        2B2E126208000000000000004C0000000114020000000000C000000000000046
        8000000000000000000000000000000000000000000000000000000000000000
        00000000000000000100000000000000000000000000000000000000}
    end
    object memo_paketinfo: TMemo
      Left = 1
      Top = 1
      Width = 691
      Height = 328
      Align = alClient
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      ReadOnly = True
      TabOrder = 0
    end
    object Panel1: TPanel
      Left = 1
      Top = 329
      Width = 691
      Height = 30
      Align = alBottom
      TabOrder = 1
      object Label6: TLabel
        Left = 12
        Top = 5
        Width = 111
        Height = 16
        Caption = 'Jezikovna skupina'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        Transparent = True
      end
      object btn_zapripaketinfo: TcxButton
        Left = 577
        Top = 1
        Width = 113
        Height = 28
        Align = alRight
        Cancel = True
        Caption = 'Zapri Informacije'
        TabOrder = 0
        OnClick = btn_zapripaketinfoClick
        Glyph.Data = {
          36050000424D3605000000000000360400002800000010000000100000000100
          08000000000000010000120B0000120B0000000100000000000000000000FFFF
          FF00FF00FF00D2D6D6008AA6FE009AB2FE005276FA007A96FE0092AAFA004266
          F2006A86F600869EFA004662E6005E76E600768AEA003652E200263ACE002E42
          CE004A5AD2005262D20002029A003636CA00EAEAEA00AAAAAA00000000000000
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
          0000000000000000000000000000000000000000000000000000020202020214
          141414141402020202020202021414100F09090F101414020202020214100909
          0909090909091014020202141009151509090909151509101402021409151616
          1509091516161509140214110615171616151516161715061114140C06061517
          16161616171506060C1414060A0A0A1503030303150A0A0A0614140A0A0A0A15
          03030303150A0A0A0A14140D0707150303171703031507070D1414120B150303
          171515170303150B121402140B151717150404151717150B1402021412081515
          0808080815150812140202021413080505050505050813140202020202141413
          0E04040E13141402020202020202021414141414140202020202}
      end
      object cxLookupComboBox1: TcxLookupComboBox
        Left = 133
        Top = 4
        Properties.KeyFieldNames = 'NAZIV'
        Properties.ListColumns = <
          item
            FieldName = 'NAZIV'
          end>
        Properties.ListOptions.ShowHeader = False
        Properties.ListOptions.SyncMode = True
        Properties.ListSource = dmGosti.ds_JS
        Properties.OnEditValueChanged = cxLookupComboBox1PropertiesEditValueChanged
        TabOrder = 1
        Width = 180
      end
    end
  end
  object Query1: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT'
      '    CENIK.OBRAT_ID, '
      '    H.NAZIV AS NAZIV_OBRAT,'
      '    CENIK.POGODBA_ID, '
      '    COALESCE(POGODBA.POG_PARTNER_ID, 0) AS PARTNER_ID, '
      '    STORITEV.VRSTA_STORITVE,'
      '    STORITEV.STORITEV_ID,'
      
        '    DECODE(SIGN(:MAX_POG_CENIK - CENIK.POGODBA_ID),1,TO_CHAR(CEN' +
        'IK.POGODBA_ID)||'#39'-'#39'||POGODBA.KON_OSEBA,VCE.NAZIV) as CENIK_OPIS,'
      '    STORITEV.NAZIV AS NAZIV_STORITVE, '
      '    TIP_PROSTOR.TIP_PROSTOR_ID, '
      '    TIP_PROSTOR.NAZIV NATIV_TIP_PROSTORA, '
      #9'MIN(CENIK.CENIK_AI) AS CENIK_AI, '
      
        '    ROUND(AVG(CENIK_VR.CENA) / COALESCE(CENIK_SEST.KOLICINA, 1),' +
        '4) AS CENA, --povpre'#269'na, ker je cenik lahko lomljen '
      '    ROUND(AVG(CENIK_VR.CENA),4) CENA_IZ_CENIKA,'
      '    COALESCE(STORITEV.CENA_NA_SOBO, 0) AS CENA_NA_SOBO,'
      '    TIP_PROSTOR.KATEGORIJA_ID,'
      '    COALESCE(TIP_PROSTOR.SKUPINA_ID, 0) AS SKUPINA_ID,'
      '    COALESCE(TIP_PROSTOR.LEGA_ID, 0) AS LEGA_ID,'
      '    S.SERVICE, S.OBROKI,'
      '    HSK.HOTEL_ID,'
      '    P.PROSTIH,'
      '    COALESCE(STORITEV.CENA_SU, 1) AS MIN_OSEB,'
      '    CASE'
      '      WHEN COALESCE(STORITEV.CENA_SU, 1) = 1 THEN 1'
      '      ELSE TIP_PROSTOR.ST_LEZISC + TIP_PROSTOR.ST_POM_LEZISC'
      '    END AS MAX_OSEB '
      '  FROM '
      '    (/* DAN ****************************************/'
      '    SELECT '
      '      :DatumOd + I AS DATUM'
      '    FROM ENUM '
      '    WHERE I < :StNocitev'
      '    ) DAN '
      '    /* end DAN ***************************************/'
      '    INNER JOIN (('
      
        '                SELECT CENIK.POGODBA_ID, CENIK.OBRAT_ID, CENIK.D' +
        'AT_VELJ_OD, CENIK.VRSTA_STORITVE, CENIK.STORITEV_ID, CENIK.NAZIV' +
        ', '
      
        '                       CTERM.DAT_VELJ_DO, CENIK.CENIK_AI, CENIK.' +
        'TT_VKLJUCENA, CENIK.WEB, CENIK.M_ACCESS '
      '                FROM CENIK,'
      '                (SELECT  PRVA.POGODBA_ID, PRVA.OBRAT_ID,'
      '                        PRVA.DAT_VELJ_OD AS DAT_VELJ_OD,'
      
        '                        MIN(NVL(DRUGA.DAT_VELJ_OD-1,:DatumOd + :' +
        'StNocitev - 1)) as DAT_VELJ_DO'
      '                FROM'
      '                ('
      
        '                SELECT POGODBA_ID,OBRAT_ID,MAX(DAT_VELJ_OD) AS D' +
        'AT_VELJ_OD FROM CENIK'
      '                WHERE DAT_VELJ_OD <= :DatumOd'
      '                  AND (WEB = :WEB OR -1 = :WEB)'
      '                  AND VRSTA_STORITVE = 3'
      '                  AND POGODBA_ID IN (999999,999998)'
      
        '                  AND (POGODBA_ID IN (:POGODBA_ID_replace) OR -1' +
        ' IN (:POGODBA_ID_replace))'
      '                GROUP BY POGODBA_ID,OBRAT_ID'
      '                UNION'
      
        '                SELECT DISTINCT POGODBA_ID,OBRAT_ID,DAT_VELJ_OD ' +
        'FROM CENIK'
      
        '                WHERE DAT_VELJ_OD BETWEEN :DatumOd + 1 AND :Datu' +
        'mOd + :StNocitev - 1'
      '                  AND (WEB = :WEB OR -1 = :WEB)'
      '                  AND VRSTA_STORITVE = 3'
      '                  AND POGODBA_ID IN (999999,999998)'
      
        '                  AND (POGODBA_ID IN (:POGODBA_ID_replace) OR -1' +
        ' IN (:POGODBA_ID_replace))'
      '                ) PRVA,'
      '                ('
      
        '                SELECT DISTINCT POGODBA_ID,OBRAT_ID,DAT_VELJ_OD ' +
        'FROM CENIK '
      
        '                WHERE DAT_VELJ_OD BETWEEN :DatumOd + 1 AND :Datu' +
        'mOd + :StNocitev - 1 '
      '                  AND (WEB = :WEB OR -1 = :WEB) '
      '                  AND VRSTA_STORITVE = 3 '
      '                  AND POGODBA_ID IN (999999,999998) '
      
        '                  AND (POGODBA_ID IN (:POGODBA_ID_replace) OR -1' +
        ' IN (:POGODBA_ID_replace))'
      '                ) DRUGA'
      '                WHERE DRUGA.DAT_VELJ_OD(+) > PRVA.DAT_VELJ_OD'
      '                  AND PRVA.POGODBA_ID = DRUGA.POGODBA_ID(+)  '
      '                  AND PRVA.OBRAT_ID = DRUGA.OBRAT_ID(+)'
      
        '                GROUP BY PRVA.POGODBA_ID, PRVA.OBRAT_ID, PRVA.DA' +
        'T_VELJ_OD'
      '                ) CTERM'
      '                WHERE CENIK.POGODBA_ID = CTERM.POGODBA_ID'
      '                  AND CENIK.OBRAT_ID = CTERM.OBRAT_ID'
      '                  AND CENIK.DAT_VELJ_OD = CTERM.DAT_VELJ_OD'
      
        '                  AND (CENIK.WEB = :WEB OR -1 = :WEB)           ' +
        '                         --Marker, da se cenik uporablja za WebR' +
        'ezervacije '
      
        '                  AND CENIK.VRSTA_STORITVE = 3                  ' +
        '                         --Bivanja '
      '                  AND CENIK.POGODBA_ID IN (999999,999998)'
      
        '                  AND (CENIK.POGODBA_ID IN (:POGODBA_ID_replace)' +
        ' OR -1 IN (:POGODBA_ID_replace))'
      '                )'
      #9#9#9#9'UNION'
      
        #9#9#9#9'SELECT CENIK.POGODBA_ID, CENIK.OBRAT_ID, CENIK.DAT_VELJ_OD, ' +
        'CENIK.VRSTA_STORITVE, CENIK.STORITEV_ID, CENIK.NAZIV, '
      
        '                       CENIK.DAT_VELJ_DO, CENIK.CENIK_AI, CENIK.' +
        'TT_VKLJUCENA, CENIK.WEB, CENIK.M_ACCESS '
      '                FROM CENIK'
      
        #9#9#9#9'WHERE (CENIK.WEB = :WEB OR -1 = :WEB)                       ' +
        '             --Marker, da se cenik uporablja za WebRezervacije '
      
        '                  AND CENIK.VRSTA_STORITVE = 3                  ' +
        '                         --Bivanja '
      '                  AND CENIK.POGODBA_ID NOT IN (999999,999998)'
      
        '                  AND (CENIK.POGODBA_ID IN (:POGODBA_ID_replace)' +
        ' OR -1 IN (:POGODBA_ID_replace))'
      #9#9#9#9') CENIK'
      '           ON CENIK.DAT_VELJ_OD <= DAN.DATUM '
      '          AND CENIK.DAT_VELJ_DO >= DAN.DATUM'
      '    INNER JOIN VRSTA_CENIKA VCE'
      
        '      ON VCE.CENIK_ID = DECODE(SIGN(:MAX_POG_CENIK - CENIK.POGOD' +
        'BA_ID),1,:MAX_POG_CENIK,CENIK.POGODBA_ID)'
      
        '        AND VCE.REC_ZDR = 1                                     ' +
        '               --Cenik za recepcijo'
      
        '        AND ((VCE.VELJA_OD IS NULL)                             ' +
        '               --'#268'e ni omejitve prodaje '
      
        '          OR (TRUNC(SYSDATE) BETWEEN VCE.VELJA_OD AND VCE.VELJA_' +
        'DO))           --ali samo '#269'e je trenutno v prodaji.'
      
        '        AND ((VCE.PRIHODI_OB IS NULL)                           ' +
        '               --Prihod ni omejen na posamezne dni.  '
      
        '          OR (VCE.PRIHODI_OB LIKE '#39'%'#39'||DECODE(TO_CHAR(TO_DATE('#39'2' +
        '9.06.2005'#39','#39'DD.MM.YYYY'#39'),'#39'D'#39'),'#39'3'#39',TO_CHAR(:DatumOd,'#39'D'#39'),DECODE(T' +
        'O_CHAR(TO_NUMBER(TO_CHAR(:DatumOd,'#39'D'#39'))-1),'#39'0'#39','#39'7'#39',TO_CHAR(TO_NU' +
        'MBER(TO_CHAR(:DatumOd,'#39'D'#39'))-1)))||'#39'%'#39'))--29.6.05 je sreda'
      
        '        AND (:DatumDo - :DatumOd + 1) BETWEEN COALESCE(VCE.NOCIT' +
        'EV_MIN, 1) AND COALESCE(VCE.NOCITEV_MAX, 60)                    ' +
        ' '
      '    INNER JOIN CENIK_VR '
      '      ON CENIK_VR.SES_CENIK_AI = CENIK.CENIK_AI'
      '        AND CENIK_VR.VALUTA_ID = 978'
      '    INNER JOIN CENIK_SEST '
      '      ON CENIK_SEST.CENIK_AI = CENIK.CENIK_AI'
      
        '        AND CENIK_SEST.VRSTA_STORITVE = 1                       ' +
        '               --1=Prostor (Samo dele'#382' na noeitev)'
      '    INNER JOIN STORITEV '
      '      ON STORITEV.STORITEV_ID = CENIK.STORITEV_ID '
      
        '        AND STORITEV.VRSTA_STORITVE = CENIK.VRSTA_STORITVE      ' +
        '               --3=Bivanje'
      '    LEFT OUTER JOIN POGODBA'
      '      ON POGODBA.POGODBA_ID = CENIK.POGODBA_ID'
      '    LEFT OUTER JOIN'
      '      (/* S - storitev ****************************************/'
      '      SELECT'
      '        CASE O.ZAJTRK + O.KOSILO + O.VECERJA'
      '          WHEN 3 THEN '#39'FB'#39
      '          WHEN 2 THEN '#39'HB'#39
      '          WHEN 1 THEN '#39'BB'#39
      '          WHEN 0 THEN '#39'RE'#39
      '          ELSE NULL '
      '        END AS SERVICE,'
      '        O.ZAJTRK || O.KOSILO || O.VECERJA AS OBROKI,'
      '        O.CENIK_AI'
      '      FROM '
      '        (/* O - obroki ****************************************/'
      '        SELECT '
      
        '          SUM(CASE STORITEV.TIP_OBROK WHEN '#39'Z'#39' THEN 1 ELSE 0 END' +
        ') AS ZAJTRK,'
      
        '          SUM(CASE STORITEV.TIP_OBROK WHEN '#39'K'#39' THEN 1 ELSE 0 END' +
        ') AS KOSILO,'
      
        '          SUM(CASE STORITEV.TIP_OBROK WHEN '#39'V'#39' THEN 1 ELSE 0 END' +
        ') AS VECERJA,'
      '          C.CENIK_AI'
      '        FROM'
      '          CENIK C'
      '          INNER JOIN CENIK_SEST CS'
      '            ON CS.CENIK_AI = C.CENIK_AI'
      '              AND CS.VRSTA_STORITVE = 2'
      '          INNER JOIN STORITEV'
      '            ON STORITEV.STORITEV_ID = CS.STORITEV_ID'
      '              AND STORITEV.VRSTA_STORITVE = CS.VRSTA_STORITVE'
      '        WHERE (C.WEB = :WEB OR -1 = :WEB)'
      '        GROUP BY C.CENIK_AI '
      '        ) O'
      
        '        /* end O - obroki **************************************' +
        '**/                 '
      '      ) S'
      
        '      /* end S - storitev **************************************' +
        '**/'
      '      ON S.CENIK_AI = CENIK.CENIK_AI'
      
        '    INNER JOIN (SELECT DISTINCT STORITEV_ID, TIP_PROSTOR_ID FROM' +
        ' TIP_PROSTOR_STORITEV) TIP_PROSTOR_STORITEV'
      '      ON TIP_PROSTOR_STORITEV.STORITEV_ID = CENIK.STORITEV_ID '
      
        '        AND (TIP_PROSTOR_STORITEV.TIP_PROSTOR_ID IN (:TIP_PROSTO' +
        'R_ID_replace) OR -1 IN (:TIP_PROSTOR_ID_replace))'
      '    INNER JOIN TIP_PROSTOR'
      
        '      ON TIP_PROSTOR.TIP_PROSTOR_ID = TIP_PROSTOR_STORITEV.TIP_P' +
        'ROSTOR_ID'
      
        '        AND TIP_PROSTOR.VRSTA_PROSTORA = 0                      ' +
        '                   --Sobe'
      
        '        AND (TIP_PROSTOR.SKUPINA_ID IN (:SKUPINA_ID_replace) OR ' +
        '-1 IN (:SKUPINA_ID_replace))'
      '    INNER JOIN'
      
        '      (/* P - proste kapacitete *******************************/' +
        ' '
      '      SELECT'
      '        P1.OBRAT_ID,'
      '        P1.TIP_PROSTOR_ID,'
      '        MIN(P1.PROSTIH) AS PROSTIH'
      '      FROM        '
      '        ( /* P1 **********************/'
      '        SELECT '
      '          TI1.OBRAT_ID, '
      '          TI1.TIP_PROSTOR_ID,'
      '          LEAST(TI1.PROSTO, SO.PROSTO)'
      
        '          - CASE WHEN COALESCE(R1.KOLIKO_S, 0) > COALESCE(Z1.KOL' +
        'IKO_S, 0) THEN 0'
      
        '                 ELSE COALESCE(Z1.KOLIKO_S, 0) - COALESCE(R1.KOL' +
        'IKO_S, 0)'
      '            END '
      '          AS PROSTIH'
      '        FROM'
      
        '          (/* TI1 Proste kapacitete po tipih prostorov  ********' +
        '******/'
      '          SELECT '
      '            OBRAT_ID,'
      '            TIP_PROSTOR_ID, '
      '            KAPACITETA '
      
        '            - ( (ZASEDENO + ((ZASEDENO_M + ZASEDENO_Z) / KAPACIT' +
        'ETA_L)) '
      
        '            + (REZERVIRANO + ((REZERVIRANO_M + REZERVIRANO_Z) / ' +
        'KAPACITETA_L)) '
      
        '            + (POTRJENO + ((POTRJENO_M + POTRJENO_Z) / KAPACITET' +
        'A_L)) ) '
      '            AS PROSTO,'
      '            DATUM'
      '          FROM '
      '            INVERTI '
      '          WHERE PROSTOR_ID = 0'
      '            AND DATUM >= :DatumOd'
      '            AND DATUM <= :DatumDo '
      '          ) TI1'
      '          /* end TI1 **************/'
      '          INNER JOIN'
      
        '          (/* SO - proste kapacitete po sobah ******************' +
        '******************/'
      '          SELECT '
      '            OBRAT_ID, '
      '            TIP_PROSTOR_ID, '
      '            COUNT(PROSTOR_ID) AS PROSTO '
      '          FROM '
      '            (/* SO1 *******************/'
      '            SELECT '
      '              I.OBRAT_ID, '
      '              I.TIP_PROSTOR_ID, '
      '              I.PROSTOR_ID'
      '            FROM '
      '              INVERTI I'
      '              LEFT OUTER JOIN BLOKIRANE_SOBE BS '
      '                ON BS.OBRAT_ID = I.OBRAT_ID '
      '                  AND BS.TIP_PROSTOR_ID =  I.TIP_PROSTOR_ID '
      '                  AND BS.PROSTOR_ID = I.PROSTOR_ID'
      '                  AND BS.VRSTA_PROSTORA = 0 '
      
        '                  AND I.DATUM BETWEEN BS.DATUM_ZAC AND BS.DATUM_' +
        'KON'
      
        '                  AND ( (BS.OBLIKA=0 AND BS.DATUM_ZAC >= TRUNC(S' +
        'YSDATE)) OR (BS.OBLIKA=1) )'
      '            WHERE I.DATUM BETWEEN :DatumOd AND :DatumDo'
      '              AND I.PROSTOR_ID > 0'
      '              AND BS.BLOKIRANA_AI IS NULL'
      '            GROUP BY '
      '              I.OBRAT_ID,'
      '              I.TIP_PROSTOR_ID, '
      '              I.PROSTOR_ID'
      
        '            HAVING MAX(I.ZASEDENO) + MAX(I.REZERVIRANO) + MAX(I.' +
        'POTRJENO) = 0'
      '            )'
      '            /* end SO1 *******************/'
      '          GROUP BY '
      '            OBRAT_ID,'
      '            TIP_PROSTOR_ID'
      '          ) SO'
      
        '          /* end SO - proste kapacitete po sobah ***************' +
        '*********************/'
      '            ON SO.OBRAT_ID = TI1.OBRAT_ID '
      '              AND SO.TIP_PROSTOR_ID = TI1.TIP_PROSTOR_ID '
      '          LEFT OUTER JOIN'
      '          (/* Z1 **********************/  '
      '          SELECT '
      '            OBRAT_ID, '
      '            DATUM, '
      '            TIP_PROSTOR_ID, '
      
        '            SUM(DECODE(SIGN(DAN.DATUM - TRUNC(SYSDATE) - OPCIJA ' +
        '+ 1), 1, STEVILO, 0)) AS KOLIKO_S '
      '          FROM '
      '            (/* DAN ******************/'
      '            SELECT '
      '              :DatumOd + I AS DATUM'
      '            FROM ENUM '
      '            WHERE I < :StNocitev'
      '            ) DAN'
      '            /* end DAN ******************/            '
      '            INNER JOIN ZAKUP '
      
        '              ON DAN.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATU' +
        'M_DO - 1 '
      '          WHERE DATUM_DO >= :DatumOd'
      '            AND DATUM_OD <= :DatumDo '
      '            AND COALESCE(ZAKUP.PROSTOR_ID, 0) = 0 '
      '          GROUP BY '
      '            OBRAT_ID, '
      '            DATUM, '
      '            TIP_PROSTOR_ID'
      '          ) Z1'
      '          /* end Z1 **********************/'
      '            ON Z1.OBRAT_ID = TI1.OBRAT_ID '
      '              AND Z1.TIP_PROSTOR_ID = TI1.TIP_PROSTOR_ID '
      '              AND Z1.DATUM = TI1.DATUM'
      '          LEFT OUTER JOIN                '
      '          (/* R1 *****************************/   '
      '          SELECT '
      '            DAN.DATUM, '
      '            REZERV_DOLOCILA.OBRAT_ID AS OBRAT_ID, '
      '            REZERV_DOLOCILA.TIP_PROSTORA AS TIP_PROSTOR_ID, '
      '            SUM(REZERV_DOLOCILA.KOLIKO_SOB) AS KOLIKO_S '
      '          FROM '
      '            REZERVACIJA '
      '            INNER JOIN REZERV_DOLOCILA '
      
        '              ON REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.RE' +
        'ZERVACIJA_ID'
      '            INNER JOIN '
      '            (/* DAN **************/'
      '            SELECT '
      '              :DatumOd + I AS DATUM'
      '            FROM ENUM '
      '            WHERE I < :StNocitev'
      '            ) DAN            '
      '            /* end DAN **************/'
      
        '              ON DAN.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND' +
        ' REZERV_DOLOCILA.DATUM_KON - 1'
      
        '          WHERE REZERVACIJA.POGODBA_ID = (SELECT DISTINCT ZAKUP.' +
        'POGODBA_ID FROM ZAKUP WHERE ZAKUP.POGODBA_ID = REZERVACIJA.POGOD' +
        'BA_ID AND REZERV_DOLOCILA.DATUM_ZAC BETWEEN DATUM_OD AND DATUM_D' +
        'O) '
      '            AND REZERV_DOLOCILA.DATUM_KON >= :DatumOd'
      '            AND REZERV_DOLOCILA.DATUM_ZAC <= :DatumDo'
      '            AND COALESCE(REZERV_DOLOCILA.STATUS, '#39' '#39') <> '#39'S'#39' '
      '          GROUP BY '
      '            DAN.DATUM, '
      '            REZERV_DOLOCILA.OBRAT_ID, '
      '            REZERV_DOLOCILA.TIP_PROSTORA '
      '          ) R1'
      '          /* end R1 *****************************/ '
      '            ON R1.OBRAT_ID = TI1.OBRAT_ID '
      '              AND R1.TIP_PROSTOR_ID = TI1.TIP_PROSTOR_ID '
      '              AND R1.DATUM = TI1.DATUM'
      '        ) P1'
      '        /* end P1 **********************/'
      '      WHERE PROSTIH > 0'
      '      GROUP BY'
      '        OBRAT_ID, '
      '        TIP_PROSTOR_ID'
      #9'  ) P '
      
        '      /* end P - proste kapacitete *****************************' +
        '**/'
      '      ON P.OBRAT_ID = CENIK.OBRAT_ID '
      '        AND P.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID'
      '    INNER JOIN HOTEL_STRM_KAT HSK'
      '      ON HSK.KATEGORIJA_ID = TIP_PROSTOR.KATEGORIJA_ID'
      '        AND HSK.STR_MESTO_ID = CENIK.OBRAT_ID'
      
        '        AND (HSK.HOTEL_ID IN (:HOTEL_ID_replace) OR -1 IN (:HOTE' +
        'L_ID_replace))'
      '    INNER JOIN HOTELI H'
      '      ON H.HOTEL_ID = HSK.HOTEL_ID'
      
        '        AND (H.DESTINACIJA_ID = :DESTINACIJA_ID OR -1 = :DESTINA' +
        'CIJA_ID)'
      
        '  WHERE :StNocitev BETWEEN CENIK_SEST.KOLICINA AND CASE WHEN CEN' +
        'IK_SEST.KOLICINA = 1 THEN 255 ELSE CENIK_SEST.KOLICINA END'
      '    AND P.PROSTIH > 0             '
      '  GROUP BY '
      '    CENIK.OBRAT_ID, '
      '    H.NAZIV,'
      '    CENIK.POGODBA_ID,'
      
        '    COALESCE(POGODBA.POG_PARTNER_ID, 0),                        ' +
        '       '
      '    STORITEV.VRSTA_STORITVE,'
      '    STORITEV.STORITEV_ID,'
      
        '    DECODE(SIGN(:MAX_POG_CENIK - CENIK.POGODBA_ID),1,TO_CHAR(CEN' +
        'IK.POGODBA_ID)||'#39'-'#39'||POGODBA.KON_OSEBA,VCE.NAZIV),'
      '    STORITEV.NAZIV, '
      '    CENIK_SEST.KOLICINA, '
      '    STORITEV.CENA_NA_SOBO, '
      '    STORITEV.ODBITEK_DAN, '
      '    TIP_PROSTOR.STORITEV_ID_DPL, '
      '    TIP_PROSTOR.TIP_PROSTOR_ID,'
      #9'TIP_PROSTOR.NAZIV, '
      '    TIP_PROSTOR.KATEGORIJA_ID, '
      '    TIP_PROSTOR.SKUPINA_ID,'
      '    TIP_PROSTOR.LEGA_ID,     '
      '    S.SERVICE, S.OBROKI,'
      '    HSK.HOTEL_ID,'
      '    P.PROSTIH,'
      '    STORITEV.CENA_SU,'
      '    TIP_PROSTOR.ST_LEZISC,'
      '    TIP_PROSTOR.ST_POM_LEZISC'
      '  HAVING COUNT(1) = :StNocitev  --za vsaki dan mora najti ceno'
      '')
    Left = 1136
    Top = 378
    ParamData = <
      item
        DataType = ftInteger
        Name = 'MAX_POG_CENIK'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'StNocitev'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'StNocitev'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'WEB'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'WEB'
        ParamType = ptUnknown
      end
      item
        DataType = ftString
        Name = 'POGODBA_ID_replace'
        ParamType = ptUnknown
      end
      item
        DataType = ftString
        Name = 'POGODBA_ID_replace'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'StNocitev'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'WEB'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'WEB'
        ParamType = ptUnknown
      end
      item
        DataType = ftString
        Name = 'POGODBA_ID_replace'
        ParamType = ptUnknown
      end
      item
        DataType = ftString
        Name = 'POGODBA_ID_replace'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'StNocitev'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'WEB'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'WEB'
        ParamType = ptUnknown
      end
      item
        DataType = ftString
        Name = 'POGODBA_ID_replace'
        ParamType = ptUnknown
      end
      item
        DataType = ftString
        Name = 'POGODBA_ID_replace'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'WEB'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'WEB'
        ParamType = ptUnknown
      end
      item
        DataType = ftString
        Name = 'POGODBA_ID_replace'
        ParamType = ptUnknown
      end
      item
        DataType = ftString
        Name = 'POGODBA_ID_replace'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'WEB'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'WEB'
        ParamType = ptUnknown
      end
      item
        DataType = ftString
        Name = 'POGODBA_ID_replace'
        ParamType = ptUnknown
      end
      item
        DataType = ftString
        Name = 'POGODBA_ID_replace'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'MAX_POG_CENIK'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'MAX_POG_CENIK'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumDo'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'WEB'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'WEB'
        ParamType = ptUnknown
      end
      item
        DataType = ftString
        Name = 'TIP_PROSTOR_ID_replace'
        ParamType = ptUnknown
      end
      item
        DataType = ftString
        Name = 'TIP_PROSTOR_ID_replace'
        ParamType = ptUnknown
      end
      item
        DataType = ftString
        Name = 'SKUPINA_ID_replace'
        ParamType = ptUnknown
      end
      item
        DataType = ftString
        Name = 'SKUPINA_ID_replace'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumDo'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumDo'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'StNocitev'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumDo'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'StNocitev'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumDo'
        ParamType = ptUnknown
      end
      item
        DataType = ftString
        Name = 'HOTEL_ID_replace'
        ParamType = ptUnknown
      end
      item
        DataType = ftString
        Name = 'HOTEL_ID_replace'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'DESTINACIJA_ID'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'DESTINACIJA_ID'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'StNocitev'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'MAX_POG_CENIK'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'StNocitev'
        ParamType = ptUnknown
      end>
  end
  object sqlHoteli: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT DISTINCT'
      '  D.DESTINACIJA_ID, '
      '  H.HOTEL_ID,'
      '  H.NAZIV AS HOTEL_NAZIV,'
      '  I.OBRAT_ID,'
      '  0.0 AS I'
      'FROM'
      '  INVERTI I'
      '  JOIN TIP_PROSTOR T'
      '    ON T.TIP_PROSTOR_ID = I.TIP_PROSTOR_ID'
      '    AND T.VRSTA_PROSTORA = 0'
      '  JOIN SKUPINA_PROSTOR S'
      '    ON S.SKUPINA_ID = T.SKUPINA_ID'
      '  JOIN HOTEL_STRM_KAT HSK'
      '    ON HSK.STR_MESTO_ID = I.OBRAT_ID'
      '    AND HSK.KATEGORIJA_ID = T.KATEGORIJA_ID'
      '  JOIN HOTELI H'
      '    ON H.HOTEL_ID = HSK.HOTEL_ID'
      '  JOIN DESTINACIJE D '
      '    ON D.DESTINACIJA_ID = H.DESTINACIJA_ID'
      '    AND H.DESTINACIJA_ID in (:DESTINACIJA_ID_replace)'
      'WHERE I.DATUM >= TRUNC(SYSDATE) '
      '  AND I.PROSTOR_ID = 0 '
      'ORDER BY '
      '  H.HOTEL_ID '
      '')
    Left = 232
    Top = 490
    ParamData = <
      item
        DataType = ftString
        Name = 'DESTINACIJA_ID_replace'
        ParamType = ptUnknown
        Value = '0'
      end>
  end
  object sqlH_osn: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT :HINT_replace'
      '  DISTINCT'
      '  D.DESTINACIJA_ID,'
      '  H.HOTEL_ID,'
      '  H.NAZIV AS HOTEL_NAZIV,'
      '  I.OBRAT_ID,'
      '  0.0 AS I'
      'FROM'
      '  INVERTI I'
      '  JOIN TIP_PROSTOR T'
      '    ON T.TIP_PROSTOR_ID = I.TIP_PROSTOR_ID'
      '    AND T.VRSTA_PROSTORA = 0'
      '  JOIN SKUPINA_PROSTOR S'
      '    ON S.SKUPINA_ID = T.SKUPINA_ID'
      '  JOIN HOTEL_STRM_KAT HSK'
      '    ON HSK.STR_MESTO_ID = I.OBRAT_ID'
      '    AND HSK.KATEGORIJA_ID = T.KATEGORIJA_ID'
      '  JOIN HOTELI H'
      '    ON H.HOTEL_ID = HSK.HOTEL_ID'
      '  JOIN DESTINACIJE D '
      '    ON D.DESTINACIJA_ID = H.DESTINACIJA_ID'
      '    AND H.DESTINACIJA_ID in (:DESTINACIJA_ID_replace)'
      'WHERE I.DATUM >= SYSDATE - 1'
      '  AND I.PROSTOR_ID = 0 '
      'ORDER BY '
      '  H.HOTEL_ID '
      '')
    Left = 300
    Top = 490
    ParamData = <
      item
        DataType = ftUnknown
        Name = 'HINT_replace'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'DESTINACIJA_ID_replace'
        ParamType = ptUnknown
      end>
  end
  object sqlSkupine: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT DISTINCT '
      '  S.SKUPINA_ID, '
      '  S.NAZIV AS SKUPINA_NAZIV,'
      '  0.0 AS I'
      'FROM '
      '  INVERTI I '
      '  JOIN TIP_PROSTOR T '
      '    ON T.TIP_PROSTOR_ID = I.TIP_PROSTOR_ID '
      '    AND T.VRSTA_PROSTORA = 0 '
      '  JOIN SKUPINA_PROSTOR S '
      '    ON S.SKUPINA_ID = T.SKUPINA_ID '
      '  JOIN HOTEL_STRM_KAT HSK '
      '    ON HSK.STR_MESTO_ID = I.OBRAT_ID '
      '    AND HSK.KATEGORIJA_ID = T.KATEGORIJA_ID '
      '  JOIN HOTELI H '
      '    ON H.HOTEL_ID = HSK.HOTEL_ID '
      '    AND H.HOTEL_ID in (:HOTEL_ID_replace)'
      'WHERE I.DATUM >= TRUNC(SYSDATE) '
      '  AND I.PROSTOR_ID = 0 '
      'ORDER BY '
      '  S.SKUPINA_ID '
      '')
    Left = 228
    Top = 540
    ParamData = <
      item
        DataType = ftString
        Name = 'HOTEL_ID_replace'
        ParamType = ptUnknown
        Value = '0'
      end>
  end
  object sqlS_osn: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT :HINT_replace'
      '  DISTINCT'
      '  S.SKUPINA_ID, '
      '  S.NAZIV AS SKUPINA_NAZIV,'
      '  1.0 AS I'
      'FROM '
      '  INVERTI I '
      '  JOIN TIP_PROSTOR T '
      '    ON T.TIP_PROSTOR_ID = I.TIP_PROSTOR_ID '
      '    AND T.VRSTA_PROSTORA = 0 '
      '  JOIN SKUPINA_PROSTOR S '
      '    ON S.SKUPINA_ID = T.SKUPINA_ID '
      '  JOIN HOTEL_STRM_KAT HSK '
      '    ON HSK.STR_MESTO_ID = I.OBRAT_ID '
      '    AND HSK.KATEGORIJA_ID = T.KATEGORIJA_ID '
      '  JOIN HOTELI H '
      '    ON H.HOTEL_ID = HSK.HOTEL_ID '
      '    AND H.HOTEL_ID in (:HOTEL_ID_replace)'
      'WHERE I.DATUM >= SYSDATE - 1'
      '  AND I.PROSTOR_ID = 0 '
      'ORDER BY '
      '  S.SKUPINA_ID '
      '')
    Left = 300
    Top = 540
    ParamData = <
      item
        DataType = ftUnknown
        Name = 'HINT_replace'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'HOTEL_ID_replace'
        ParamType = ptUnknown
      end>
  end
  object sqlPonudbe: TFDQuery
    OnCalcFields = sqlPonudbeCalcFields
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT'
      '    CENIK.OBRAT_ID,'
      '    SUBSTR(STR_MESTO.NAZIV,1,3) as DEST,'
      '    H.NAZIV AS NAZIV_OBRAT,'
      '    CENIK.POGODBA_ID,'
      '    COALESCE(POGODBA.POG_PARTNER_ID, 0) AS PARTNER_ID,'
      '    STORITEV.VRSTA_STORITVE,'
      '    STORITEV.STORITEV_ID,'
      
        '    DECODE(SIGN(999000 - CENIK.POGODBA_ID),1,TO_CHAR(CENIK.POGOD' +
        'BA_ID)||'#39'-'#39'||POGODBA.KON_OSEBA,VCE.NAZIV) as CENIK_OPIS,'
      '    VCE.TIP_GOST_ID, VCE.TIP_PROGRAM_ID, VCE.TIP_PK_ID,'
      
        '    COALESCE(NAZIVI_STOR.NAZIV, STORITEV.NAZIV) AS NAZIV_STORITV' +
        'E,'
      '    TIP_PROSTOR.TIP_PROSTOR_ID,'
      
        '    COALESCE(NAZIVI_TP.NAZIV, TIP_PROSTOR.NAZIV) AS NATIV_TIP_PR' +
        'OSTORA,'
      '    MIN(CENIK.CENIK_AI) AS CENIK_AI,'
      
        '    MIN(CENIK.DAT_VELJ_OD) VELJA_OD, MAX(CENIK.DAT_VELJ_DO) VELJ' +
        'A_DO,'
      '    COALESCE(CENIK_SEST.KOLICINA, 1) AS KOL_PAKET,'
      
        '    ROUND(AVG(CENIK_VR.CENA) / COALESCE(CENIK_SEST.KOLICINA, 1),' +
        '4) AS CENA, --povpre'#269'na, ker je cenik lahko lomljen '
      '    ROUND(AVG(CENIK_VR.CENA),4) CENA_IZ_CENIKA,'
      '    COALESCE(STORITEV.CENA_NA_SOBO, 0) AS CENA_NA_SOBO,'
      '    COALESCE(STORITEV.ODBITEK_DAN, 0) AS ODBITEK_DAN,'
      '    COALESCE(STORITEV.OBLIKA_PAKETA, 0) AS OBLIKA_PAKETA,'
      '    TIP_PROSTOR.KATEGORIJA_ID,'
      '    COALESCE(TIP_PROSTOR.SKUPINA_ID, 0) AS SKUPINA_ID,'
      '    COALESCE(TIP_PROSTOR.LEGA_ID, 0) AS LEGA_ID,'
      '    COALESCE(S.SERVICE,'#39'--'#39') AS SERVICE,'
      '    COALESCE(S.OBROKI,'#39'000'#39') AS OBROKI,'
      '    HSK.HOTEL_ID,'
      '    P.PROSTIH,'
      '    COALESCE(STORITEV.CENA_SU, 1) AS MIN_OSEB,'
      '    CASE'
      '      WHEN COALESCE(STORITEV.CENA_SU, 1) = 1 THEN 1'
      '      ELSE TIP_PROSTOR.ST_LEZISC + TIP_PROSTOR.ST_POM_LEZISC'
      '    END AS MAX_OSEB '
      '  FROM '
      '    (/* DAN ****************************************/'
      '    SELECT '
      '      :DatumOd + I AS DATUM'
      '    FROM ENUM '
      '    WHERE I < :StNocitev'
      '    ) DAN '
      '    /* end DAN ***************************************/'
      '    INNER JOIN (('
      
        '                SELECT CENIK.POGODBA_ID, CENIK.OBRAT_ID, CENIK.D' +
        'AT_VELJ_OD, CENIK.VRSTA_STORITVE, CENIK.STORITEV_ID, CENIK.NAZIV' +
        ', '
      
        '                       CTERM.DAT_VELJ_DO, CENIK.CENIK_AI, CENIK.' +
        'TT_VKLJUCENA, CENIK.WEB, CENIK.M_ACCESS '
      '                FROM CENIK,'
      '                (SELECT  PRVA.POGODBA_ID, PRVA.OBRAT_ID,'
      '                        PRVA.DAT_VELJ_OD AS DAT_VELJ_OD,'
      
        '                        MIN(NVL(DRUGA.DAT_VELJ_OD-1,:DatumOd + :' +
        'StNocitev - 1)) as DAT_VELJ_DO'
      '                FROM'
      '                ('
      
        '                SELECT POGODBA_ID,OBRAT_ID,MAX(DAT_VELJ_OD) AS D' +
        'AT_VELJ_OD FROM CENIK'
      '                WHERE DAT_VELJ_OD <= :DatumOd'
      '                  AND (WEB = :WEB OR -1 = :WEB)'
      '                  AND VRSTA_STORITVE = 3'
      '                  AND POGODBA_ID IN (999999,999998)'
      
        '                  AND (POGODBA_ID IN (:POGODBA_ID_replace) OR -1' +
        ' IN (:POGODBA_ID_replace))'
      '                  AND POGODBA_ID > :MEJNI_CENIK_ID'
      '                GROUP BY POGODBA_ID,OBRAT_ID'
      '                UNION'
      
        '                SELECT DISTINCT POGODBA_ID,OBRAT_ID,DAT_VELJ_OD ' +
        'FROM CENIK'
      
        '                WHERE DAT_VELJ_OD BETWEEN :DatumOd + 1 AND :Datu' +
        'mOd + :StNocitev - 1'
      '                  AND (WEB = :WEB OR -1 = :WEB)'
      '                  AND VRSTA_STORITVE = 3'
      '                  AND POGODBA_ID IN (999999,999998)'
      
        '                  AND (POGODBA_ID IN (:POGODBA_ID_replace) OR -1' +
        ' IN (:POGODBA_ID_replace))'
      '                  AND POGODBA_ID > :MEJNI_CENIK_ID'
      '                ) PRVA,'
      '                ('
      
        '                SELECT DISTINCT POGODBA_ID,OBRAT_ID,DAT_VELJ_OD ' +
        'FROM CENIK '
      
        '                WHERE DAT_VELJ_OD BETWEEN :DatumOd + 1 AND :Datu' +
        'mOd + :StNocitev - 1 '
      '                  AND (WEB = :WEB OR -1 = :WEB) '
      '                  AND VRSTA_STORITVE = 3 '
      '                  AND POGODBA_ID IN (999999,999998) '
      
        '                  AND (POGODBA_ID IN (:POGODBA_ID_replace) OR -1' +
        ' IN (:POGODBA_ID_replace))'
      '                  AND POGODBA_ID > :MEJNI_CENIK_ID'
      '                ) DRUGA'
      '                WHERE DRUGA.DAT_VELJ_OD(+) > PRVA.DAT_VELJ_OD'
      '                  AND PRVA.POGODBA_ID = DRUGA.POGODBA_ID(+)  '
      '                  AND PRVA.OBRAT_ID = DRUGA.OBRAT_ID(+)'
      
        '                GROUP BY PRVA.POGODBA_ID, PRVA.OBRAT_ID, PRVA.DA' +
        'T_VELJ_OD'
      '                ) CTERM'
      '                WHERE CENIK.POGODBA_ID = CTERM.POGODBA_ID'
      '                  AND CENIK.OBRAT_ID = CTERM.OBRAT_ID'
      '                  AND CENIK.DAT_VELJ_OD = CTERM.DAT_VELJ_OD'
      
        '                  AND (CENIK.WEB = :WEB OR -1 = :WEB)           ' +
        '                         --Marker, da se cenik uporablja za WebR' +
        'ezervacije '
      
        '                  AND CENIK.VRSTA_STORITVE = 3                  ' +
        '                         --Bivanja '
      '                  AND CENIK.POGODBA_ID IN (999999,999998)'
      
        '                  AND (CENIK.POGODBA_ID IN (:POGODBA_ID_replace)' +
        ' OR -1 IN (:POGODBA_ID_replace))'
      '                  AND CENIK.POGODBA_ID > :MEJNI_CENIK_ID'
      '                )'
      #9#9#9#9'UNION'
      
        #9#9#9#9'SELECT CENIK.POGODBA_ID, CENIK.OBRAT_ID, CENIK.DAT_VELJ_OD, ' +
        'CENIK.VRSTA_STORITVE, CENIK.STORITEV_ID, CENIK.NAZIV, '
      
        '                       CENIK.DAT_VELJ_DO, CENIK.CENIK_AI, CENIK.' +
        'TT_VKLJUCENA, CENIK.WEB, CENIK.M_ACCESS '
      '                FROM CENIK'
      
        #9#9#9#9'WHERE (CENIK.WEB = :WEB OR -1 = :WEB)                       ' +
        '             --Marker, da se cenik uporablja za WebRezervacije '
      
        '                  AND CENIK.VRSTA_STORITVE = 3                  ' +
        '                         --Bivanja '
      '                  AND CENIK.POGODBA_ID NOT IN (999999,999998)'
      
        '                  AND (CENIK.POGODBA_ID IN (:POGODBA_ID_replace)' +
        ' OR -1 IN (:POGODBA_ID_replace))'
      '                  AND CENIK.POGODBA_ID > :MEJNI_CENIK_ID'
      #9#9#9#9') CENIK'
      '           ON CENIK.DAT_VELJ_OD <= DAN.DATUM '
      '          AND CENIK.DAT_VELJ_DO >= DAN.DATUM'
      '    INNER JOIN VRSTA_CENIKA VCE'
      
        '      ON VCE.CENIK_ID = DECODE(SIGN(:MAX_POG_CENIK - CENIK.POGOD' +
        'BA_ID),1,:MAX_POG_CENIK,CENIK.POGODBA_ID)'
      
        '        AND VCE.REC_ZDR = 1                                     ' +
        '               --Cenik za recepcijo'
      '        AND VCE.VRSTA in (:VRSTA_CENIKA_replace)'
      '        AND (VCE.PONUDBA = :PONUDBA OR 0 = :PONUDBA)'
      
        '        AND ((VCE.VELJA_OD IS NULL)                             ' +
        '               --'#268'e ni omejitve prodaje'
      
        '          OR (TRUNC(SYSDATE) BETWEEN VCE.VELJA_OD AND VCE.VELJA_' +
        'DO))           --ali samo '#269'e je trenutno v prodaji.'
      
        '        AND ((VCE.PRIHODI_OB IS NULL)                           ' +
        '               --Prihod ni omejen na posamezne dni.  '
      
        '          OR (VCE.PRIHODI_OB LIKE '#39'%'#39'||DECODE(TO_CHAR(TO_DATE('#39'2' +
        '9.06.2005'#39','#39'DD.MM.YYYY'#39'),'#39'D'#39'),'#39'3'#39',TO_CHAR(:DatumOd,'#39'D'#39'),DECODE(T' +
        'O_CHAR(TO_NUMBER(TO_CHAR(:DatumOd,'#39'D'#39'))-1),'#39'0'#39','#39'7'#39',TO_CHAR(TO_NU' +
        'MBER(TO_CHAR(:DatumOd,'#39'D'#39'))-1)))||'#39'%'#39'))--29.6.05 je sreda'
      
        '        AND (:DatumDo - :DatumOd + 1) BETWEEN COALESCE(VCE.NOCIT' +
        'EV_MIN, 1) AND COALESCE(VCE.NOCITEV_MAX, 60)                    ' +
        ' '
      '    INNER JOIN CENIK_VR '
      '      ON CENIK_VR.SES_CENIK_AI = CENIK.CENIK_AI'
      '        AND CENIK_VR.VALUTA_ID = 978'
      '    INNER JOIN CENIK_SEST '
      '      ON CENIK_SEST.CENIK_AI = CENIK.CENIK_AI'
      
        '        AND CENIK_SEST.VRSTA_STORITVE = 1                       ' +
        '               --1=Prostor (Samo dele'#382' na noeitev)'
      '    INNER JOIN STORITEV '
      '      ON STORITEV.STORITEV_ID = CENIK.STORITEV_ID '
      
        '        AND STORITEV.VRSTA_STORITVE = CENIK.VRSTA_STORITVE      ' +
        '               --3=Bivanje'
      '    LEFT OUTER JOIN STR_MESTO'
      '      ON STR_MESTO.STR_MESTO_ID = CENIK.OBRAT_ID'
      '    LEFT OUTER JOIN STORITEV_NAZIVI NAZIVI_STOR'
      #9'  ON NAZIVI_STOR.JEZIKOVNA_SKUPINA = 2'
      #9'   AND NAZIVI_STOR.VRSTA_STORITVE = CENIK.VRSTA_STORITVE'
      #9'   AND NAZIVI_STOR.STORITEV_ID = CENIK.STORITEV_ID'
      
        #9'   AND (NAZIVI_STOR.FIRMA = 0 OR NAZIVI_STOR.FIRMA = STR_MESTO.' +
        'FIRMA)'
      '    LEFT OUTER JOIN POGODBA'
      '      ON POGODBA.POGODBA_ID = CENIK.POGODBA_ID'
      '    LEFT OUTER JOIN'
      '      (/* S - storitev ****************************************/'
      '      SELECT'
      '        CASE O.ZAJTRK + O.KOSILO + O.VECERJA'
      '          WHEN 3 THEN '#39'FB'#39
      '          WHEN 2 THEN '#39'HB'#39
      '          WHEN 1 THEN '#39'BB'#39
      '          WHEN 0 THEN '#39'RE'#39
      '          ELSE NULL '
      '        END AS SERVICE,'
      '        O.ZAJTRK || O.KOSILO || O.VECERJA AS OBROKI,'
      '        O.CENIK_AI'
      '      FROM '
      '        (/* O - obroki ****************************************/'
      '        SELECT '
      
        '          SUM(CASE STORITEV.TIP_OBROK WHEN '#39'Z'#39' THEN 1 ELSE 0 END' +
        ') AS ZAJTRK,'
      
        '          SUM(CASE STORITEV.TIP_OBROK WHEN '#39'K'#39' THEN 1 ELSE 0 END' +
        ') AS KOSILO,'
      
        '          SUM(CASE STORITEV.TIP_OBROK WHEN '#39'V'#39' THEN 1 ELSE 0 END' +
        ') AS VECERJA,'
      '          C.CENIK_AI'
      '        FROM'
      '          CENIK C'
      '          INNER JOIN CENIK_SEST CS'
      '            ON CS.CENIK_AI = C.CENIK_AI'
      '              AND CS.VRSTA_STORITVE = 2'
      '          INNER JOIN STORITEV'
      '            ON STORITEV.STORITEV_ID = CS.STORITEV_ID'
      '              AND STORITEV.VRSTA_STORITVE = CS.VRSTA_STORITVE'
      '        WHERE (C.WEB = :WEB OR -1 = :WEB)'
      '        GROUP BY C.CENIK_AI '
      '        ) O'
      
        '        /* end O - obroki **************************************' +
        '**/                 '
      '      ) S'
      
        '      /* end S - storitev **************************************' +
        '**/'
      '      ON S.CENIK_AI = CENIK.CENIK_AI'
      
        '    INNER JOIN (SELECT DISTINCT STORITEV_ID, TIP_PROSTOR_ID FROM' +
        ' TIP_PROSTOR_STORITEV) TIP_PROSTOR_STORITEV'
      '      ON TIP_PROSTOR_STORITEV.STORITEV_ID = CENIK.STORITEV_ID '
      
        '        AND (TIP_PROSTOR_STORITEV.TIP_PROSTOR_ID IN (:TIP_PROSTO' +
        'R_ID_replace) OR -1 IN (:TIP_PROSTOR_ID_replace))'
      '    INNER JOIN TIP_PROSTOR'
      
        '      ON TIP_PROSTOR.TIP_PROSTOR_ID = TIP_PROSTOR_STORITEV.TIP_P' +
        'ROSTOR_ID'
      
        '        AND TIP_PROSTOR.VRSTA_PROSTORA = 0                      ' +
        '                   --Sobe'
      '        AND TIP_PROSTOR.SKUPINA_ID IN (:SKUPINA_ID_replace)'
      '    INNER JOIN'
      
        '      (/* P - proste kapacitete *******************************/' +
        ' '
      '      SELECT'
      '        P1.OBRAT_ID,'
      '        P1.TIP_PROSTOR_ID,'
      '        MIN(P1.PROSTIH) AS PROSTIH'
      '      FROM        '
      '        ( /* P1 **********************/'
      '        SELECT '
      '          TI1.OBRAT_ID, '
      '          TI1.TIP_PROSTOR_ID,'
      '          LEAST(TI1.PROSTO, SO.PROSTO)'
      
        '          - CASE WHEN COALESCE(R1.KOLIKO_S, 0) > COALESCE(Z1.KOL' +
        'IKO_S, 0) THEN 0'
      
        '                 ELSE COALESCE(Z1.KOLIKO_S, 0) - COALESCE(R1.KOL' +
        'IKO_S, 0)'
      '            END '
      '          AS PROSTIH'
      '        FROM'
      
        '          (/* TI1 Proste kapacitete po tipih prostorov  ********' +
        '******/'
      '          SELECT '
      '            OBRAT_ID,'
      '            TIP_PROSTOR_ID, '
      '            KAPACITETA '
      
        '            - ( (ZASEDENO + ((ZASEDENO_M + ZASEDENO_Z) / KAPACIT' +
        'ETA_L)) '
      
        '            + (REZERVIRANO + ((REZERVIRANO_M + REZERVIRANO_Z) / ' +
        'KAPACITETA_L)) '
      
        '            + (POTRJENO + ((POTRJENO_M + POTRJENO_Z) / KAPACITET' +
        'A_L)) ) '
      '            AS PROSTO,'
      '            DATUM'
      '          FROM '
      '            INVERTI '
      '          WHERE PROSTOR_ID = 0'
      '            AND DATUM >= :DatumOd'
      '            AND DATUM <= :DatumDo '
      '          ) TI1'
      '          /* end TI1 **************/'
      '          INNER JOIN'
      
        '          (/* SO - proste kapacitete po sobah ******************' +
        '******************/'
      '          SELECT '
      '            OBRAT_ID, '
      '            TIP_PROSTOR_ID, '
      '            COUNT(PROSTOR_ID) AS PROSTO '
      '          FROM '
      '            (/* SO1 *******************/'
      '            SELECT '
      '              I.OBRAT_ID, '
      '              I.TIP_PROSTOR_ID, '
      '              I.PROSTOR_ID'
      '            FROM '
      '              INVERTI I'
      '              LEFT OUTER JOIN BLOKIRANE_SOBE BS '
      '                ON BS.OBRAT_ID = I.OBRAT_ID '
      '                  AND BS.TIP_PROSTOR_ID =  I.TIP_PROSTOR_ID '
      '                  AND BS.PROSTOR_ID = I.PROSTOR_ID'
      '                  AND BS.VRSTA_PROSTORA = 0 '
      
        '                  AND I.DATUM BETWEEN BS.DATUM_ZAC AND BS.DATUM_' +
        'KON'
      
        '                  AND ( (BS.OBLIKA=0 AND BS.DATUM_ZAC >= TRUNC(S' +
        'YSDATE)) OR (BS.OBLIKA=1) )'
      '            WHERE I.DATUM BETWEEN :DatumOd AND :DatumDo'
      '              AND I.PROSTOR_ID > 0'
      '              AND BS.BLOKIRANA_AI IS NULL'
      '            GROUP BY '
      '              I.OBRAT_ID,'
      '              I.TIP_PROSTOR_ID, '
      '              I.PROSTOR_ID'
      
        '            HAVING MAX(I.ZASEDENO) + MAX(I.REZERVIRANO) + MAX(I.' +
        'POTRJENO) = 0'
      '            )'
      '            /* end SO1 *******************/'
      '          GROUP BY '
      '            OBRAT_ID,'
      '            TIP_PROSTOR_ID'
      '          ) SO'
      
        '          /* end SO - proste kapacitete po sobah ***************' +
        '*********************/'
      '            ON SO.OBRAT_ID = TI1.OBRAT_ID '
      '              AND SO.TIP_PROSTOR_ID = TI1.TIP_PROSTOR_ID '
      '          LEFT OUTER JOIN'
      '          (/* Z1 **********************/  '
      '          SELECT '
      '            OBRAT_ID, '
      '            DATUM, '
      '            TIP_PROSTOR_ID, '
      
        '            SUM(DECODE(SIGN(DAN.DATUM - TRUNC(SYSDATE) - OPCIJA ' +
        '+ 1), 1, STEVILO, 0)) AS KOLIKO_S '
      '          FROM '
      '            (/* DAN ******************/'
      '            SELECT '
      '              :DatumOd + I AS DATUM'
      '            FROM ENUM '
      '            WHERE I < :StNocitev'
      '            ) DAN'
      '            /* end DAN ******************/            '
      '            INNER JOIN ZAKUP '
      
        '              ON DAN.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATU' +
        'M_DO - 1 '
      '          WHERE DATUM_DO >= :DatumOd'
      '            AND DATUM_OD <= :DatumDo '
      '            AND COALESCE(ZAKUP.PROSTOR_ID, 0) = 0 '
      '          GROUP BY '
      '            OBRAT_ID, '
      '            DATUM, '
      '            TIP_PROSTOR_ID'
      '          ) Z1'
      '          /* end Z1 **********************/'
      '            ON Z1.OBRAT_ID = TI1.OBRAT_ID '
      '              AND Z1.TIP_PROSTOR_ID = TI1.TIP_PROSTOR_ID '
      '              AND Z1.DATUM = TI1.DATUM'
      '          LEFT OUTER JOIN                '
      '          (/* R1 *****************************/   '
      '          SELECT '
      '            DAN.DATUM, '
      '            REZERV_DOLOCILA.OBRAT_ID AS OBRAT_ID, '
      '            REZERV_DOLOCILA.TIP_PROSTORA AS TIP_PROSTOR_ID, '
      '            SUM(REZERV_DOLOCILA.KOLIKO_SOB) AS KOLIKO_S '
      '          FROM '
      '            REZERVACIJA '
      '            INNER JOIN REZERV_DOLOCILA '
      
        '              ON REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.RE' +
        'ZERVACIJA_ID'
      '            INNER JOIN '
      '            (/* DAN **************/'
      '            SELECT '
      '              :DatumOd + I AS DATUM'
      '            FROM ENUM '
      '            WHERE I < :StNocitev'
      '            ) DAN            '
      '            /* end DAN **************/'
      
        '              ON DAN.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND' +
        ' REZERV_DOLOCILA.DATUM_KON - 1'
      
        '          WHERE REZERVACIJA.POGODBA_ID = (SELECT DISTINCT ZAKUP.' +
        'POGODBA_ID FROM ZAKUP WHERE ZAKUP.POGODBA_ID = REZERVACIJA.POGOD' +
        'BA_ID AND REZERV_DOLOCILA.DATUM_ZAC BETWEEN DATUM_OD AND DATUM_D' +
        'O) '
      '            AND REZERV_DOLOCILA.DATUM_KON >= :DatumOd'
      '            AND REZERV_DOLOCILA.DATUM_ZAC <= :DatumDo'
      '            AND COALESCE(REZERV_DOLOCILA.STATUS, '#39' '#39') <> '#39'S'#39' '
      '          GROUP BY '
      '            DAN.DATUM, '
      '            REZERV_DOLOCILA.OBRAT_ID, '
      '            REZERV_DOLOCILA.TIP_PROSTORA '
      '          ) R1'
      '          /* end R1 *****************************/ '
      '            ON R1.OBRAT_ID = TI1.OBRAT_ID '
      '              AND R1.TIP_PROSTOR_ID = TI1.TIP_PROSTOR_ID '
      '              AND R1.DATUM = TI1.DATUM'
      '        ) P1'
      '        /* end P1 **********************/'
      '      WHERE PROSTIH > 0'
      '      GROUP BY'
      '        OBRAT_ID, '
      '        TIP_PROSTOR_ID'
      #9'  ) P'
      
        '      /* end P - proste kapacitete *****************************' +
        '**/'
      '      ON P.OBRAT_ID = CENIK.OBRAT_ID '
      '        AND P.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID'
      '    LEFT OUTER JOIN STORITEV_NAZIVI NAZIVI_TP'
      #9'  ON NAZIVI_TP.JEZIKOVNA_SKUPINA = 2'
      #9'   AND NAZIVI_TP.VRSTA_STORITVE = 95'
      #9'   AND NAZIVI_TP.STORITEV_ID = TIP_PROSTOR.TIP_PROSTOR_ID'
      
        #9'   AND (NAZIVI_TP.FIRMA = 0 OR NAZIVI_TP.FIRMA = STR_MESTO.FIRM' +
        'A)'
      '    INNER JOIN HOTEL_STRM_KAT HSK'
      '      ON HSK.KATEGORIJA_ID = TIP_PROSTOR.KATEGORIJA_ID'
      '        AND HSK.STR_MESTO_ID = CENIK.OBRAT_ID'
      '        AND HSK.HOTEL_ID IN (:HOTEL_ID_replace)'
      '    INNER JOIN HOTELI H'
      '      ON H.HOTEL_ID = HSK.HOTEL_ID'
      '        AND H.DESTINACIJA_ID IN (:DESTINACIJA_ID_replace)'
      
        '  WHERE :StNocitev BETWEEN CENIK_SEST.KOLICINA AND CASE WHEN CEN' +
        'IK_SEST.KOLICINA = 1 THEN 255 ELSE CENIK_SEST.KOLICINA END'
      '    AND P.PROSTIH > 0'
      
        '    AND (COALESCE(S.SERVICE,'#39'--'#39') IN (:POSTREZBA_replace) OR '#39'-1' +
        #39' IN (:POSTREZBA_replace))'
      '  GROUP BY'
      '    CENIK.OBRAT_ID,'
      '    SUBSTR(STR_MESTO.NAZIV,1,3),'
      '    STR_MESTO.FIRMA,'
      '    H.NAZIV,'
      '    CENIK.POGODBA_ID,'
      '    COALESCE(POGODBA.POG_PARTNER_ID, 0),'
      '    STORITEV.VRSTA_STORITVE,'
      '    STORITEV.STORITEV_ID,'
      
        '    DECODE(SIGN(999000 - CENIK.POGODBA_ID),1,TO_CHAR(CENIK.POGOD' +
        'BA_ID)||'#39'-'#39'||POGODBA.KON_OSEBA,VCE.NAZIV),'
      '    VCE.TIP_GOST_ID, VCE.TIP_PROGRAM_ID, VCE.TIP_PK_ID,'
      '    COALESCE(NAZIVI_STOR.NAZIV, STORITEV.NAZIV),'
      '    CENIK_SEST.KOLICINA,'
      '    STORITEV.CENA_NA_SOBO,'
      '    STORITEV.ODBITEK_DAN,'
      '    STORITEV.OBLIKA_PAKETA,'
      '    TIP_PROSTOR.STORITEV_ID_DPL,'
      '    TIP_PROSTOR.TIP_PROSTOR_ID,'
      '    COALESCE(NAZIVI_TP.NAZIV, TIP_PROSTOR.NAZIV),'
      '    TIP_PROSTOR.KATEGORIJA_ID,'
      '    TIP_PROSTOR.SKUPINA_ID,'
      '    TIP_PROSTOR.LEGA_ID,'
      '    COALESCE(S.SERVICE,'#39'--'#39'),'
      '    COALESCE(S.OBROKI,'#39'000'#39'),'
      '    HSK.HOTEL_ID,'
      '    P.PROSTIH,'
      '    STORITEV.CENA_SU,'
      '    TIP_PROSTOR.ST_LEZISC,'
      '    TIP_PROSTOR.ST_POM_LEZISC'
      '  HAVING COUNT(1) = :StNocitev  --za vsaki dan mora najti ceno')
    Left = 830
    Top = 438
    ParamData = <
      item
        DataType = ftDateTime
        Name = 'DatumOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'StNocitev'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'StNocitev'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'WEB'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'WEB'
        ParamType = ptUnknown
      end
      item
        DataType = ftString
        Name = 'POGODBA_ID_replace'
        ParamType = ptUnknown
      end
      item
        DataType = ftString
        Name = 'POGODBA_ID_replace'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'MEJNI_CENIK_ID'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'StNocitev'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'WEB'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'WEB'
        ParamType = ptUnknown
      end
      item
        DataType = ftString
        Name = 'POGODBA_ID_replace'
        ParamType = ptUnknown
      end
      item
        DataType = ftString
        Name = 'POGODBA_ID_replace'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'MEJNI_CENIK_ID'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'StNocitev'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'WEB'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'WEB'
        ParamType = ptUnknown
      end
      item
        DataType = ftString
        Name = 'POGODBA_ID_replace'
        ParamType = ptUnknown
      end
      item
        DataType = ftString
        Name = 'POGODBA_ID_replace'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'MEJNI_CENIK_ID'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'WEB'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'WEB'
        ParamType = ptUnknown
      end
      item
        DataType = ftString
        Name = 'POGODBA_ID_replace'
        ParamType = ptUnknown
      end
      item
        DataType = ftString
        Name = 'POGODBA_ID_replace'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'MEJNI_CENIK_ID'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'WEB'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'WEB'
        ParamType = ptUnknown
      end
      item
        DataType = ftString
        Name = 'POGODBA_ID_replace'
        ParamType = ptUnknown
      end
      item
        DataType = ftString
        Name = 'POGODBA_ID_replace'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'MEJNI_CENIK_ID'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'MAX_POG_CENIK'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'MAX_POG_CENIK'
        ParamType = ptUnknown
      end
      item
        DataType = ftString
        Name = 'VRSTA_CENIKA_replace'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'PONUDBA'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'PONUDBA'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumDo'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'WEB'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'WEB'
        ParamType = ptUnknown
      end
      item
        DataType = ftString
        Name = 'TIP_PROSTOR_ID_replace'
        ParamType = ptUnknown
      end
      item
        DataType = ftString
        Name = 'TIP_PROSTOR_ID_replace'
        ParamType = ptUnknown
      end
      item
        DataType = ftString
        Name = 'SKUPINA_ID_replace'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumDo'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumDo'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'StNocitev'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumDo'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'StNocitev'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumDo'
        ParamType = ptUnknown
      end
      item
        DataType = ftString
        Name = 'HOTEL_ID_replace'
        ParamType = ptUnknown
      end
      item
        DataType = ftString
        Name = 'DESTINACIJA_ID_replace'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'StNocitev'
        ParamType = ptUnknown
      end
      item
        DataType = ftString
        Name = 'POSTREZBA_replace'
        ParamType = ptUnknown
      end
      item
        DataType = ftString
        Name = 'POSTREZBA_replace'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'StNocitev'
        ParamType = ptUnknown
      end>
    object sqlPonudbeDEST: TStringField
      DisplayLabel = 'Dest.'
      FieldName = 'DEST'
      Size = 3
    end
    object sqlPonudbeNAZIV_OBRAT: TStringField
      DisplayLabel = 'Hotel'
      DisplayWidth = 25
      FieldName = 'NAZIV_OBRAT'
      Size = 50
    end
    object sqlPonudbeCENIK_OPIS: TStringField
      DisplayLabel = 'Cenik'
      DisplayWidth = 40
      FieldName = 'CENIK_OPIS'
      Size = 71
    end
    object sqlPonudbeNATIV_TIP_PROSTORA: TStringField
      DisplayLabel = 'Tip prostora'
      DisplayWidth = 25
      FieldName = 'NATIV_TIP_PROSTORA'
      Size = 40
    end
    object sqlPonudbeNAZIV_STORITVE: TStringField
      DisplayLabel = 'Naziv storitve'
      DisplayWidth = 30
      FieldName = 'NAZIV_STORITVE'
      Size = 40
    end
    object sqlPonudbeSERVICE: TStringField
      DisplayLabel = 'Service'
      DisplayWidth = 2
      FieldName = 'SERVICE'
      Size = 2
    end
    object sqlPonudbeCENA: TFloatField
      DisplayLabel = 'Cena na dan'
      DisplayWidth = 12
      FieldName = 'CENA'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlPonudbeCENA_IZ_CENIKA: TFloatField
      DisplayLabel = 'Cena paketa'
      DisplayWidth = 12
      FieldName = 'CENA_IZ_CENIKA'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlPonudbeVrednost: TFloatField
      DisplayWidth = 12
      FieldKind = fkCalculated
      FieldName = 'Vrednost'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlPonudbeVELJA_OD: TDateTimeField
      DisplayLabel = 'Cenik od'
      DisplayWidth = 11
      FieldName = 'VELJA_OD'
      DisplayFormat = 'dd.mm.yyyy'
    end
    object sqlPonudbeVELJA_DO: TDateTimeField
      DisplayLabel = 'do'
      DisplayWidth = 11
      FieldName = 'VELJA_DO'
      DisplayFormat = 'dd.mm.yyyy'
    end
    object sqlPonudbePROSTIH: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Prosto'
      DisplayWidth = 8
      FieldName = 'PROSTIH'
    end
    object sqlPonudbeMIN_OSEB: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Min_oseb'
      DisplayWidth = 8
      FieldName = 'MIN_OSEB'
    end
    object sqlPonudbeMAX_OSEB: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Max_oseb'
      DisplayWidth = 8
      FieldName = 'MAX_OSEB'
    end
    object sqlPonudbeSTORITEV_ID: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Storitev'
      DisplayWidth = 8
      FieldName = 'STORITEV_ID'
      Visible = False
    end
    object sqlPonudbeOBRAT_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'OBRAT_ID'
      Visible = False
    end
    object sqlPonudbePOGODBA_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'POGODBA_ID'
      Visible = False
    end
    object sqlPonudbePARTNER_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'PARTNER_ID'
      Visible = False
    end
    object sqlPonudbeVRSTA_STORITVE: TFloatField
      DisplayWidth = 10
      FieldName = 'VRSTA_STORITVE'
      Visible = False
    end
    object sqlPonudbeTIP_PROSTOR_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'TIP_PROSTOR_ID'
      Visible = False
    end
    object sqlPonudbeCENIK_AI: TFloatField
      DisplayWidth = 10
      FieldName = 'CENIK_AI'
      Visible = False
    end
    object sqlPonudbeCENA_NA_SOBO: TFloatField
      DisplayWidth = 10
      FieldName = 'CENA_NA_SOBO'
      Visible = False
    end
    object sqlPonudbeKATEGORIJA_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'KATEGORIJA_ID'
      Visible = False
    end
    object sqlPonudbeSKUPINA_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'SKUPINA_ID'
      Visible = False
    end
    object sqlPonudbeLEGA_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'LEGA_ID'
      Visible = False
    end
    object sqlPonudbeOBROKI: TStringField
      DisplayWidth = 120
      FieldName = 'OBROKI'
      Visible = False
      Size = 120
    end
    object sqlPonudbeHOTEL_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'HOTEL_ID'
      Visible = False
    end
    object sqlPonudbeTIP_GOST_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'TIP_GOST_ID'
      Visible = False
    end
    object sqlPonudbeTIP_PROGRAM_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'TIP_PROGRAM_ID'
      Visible = False
    end
    object sqlPonudbeTIP_PK_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'TIP_PK_ID'
      Visible = False
    end
    object sqlPonudbeKOL_PAKET: TFloatField
      DisplayWidth = 10
      FieldName = 'KOL_PAKET'
      Visible = False
    end
    object sqlPonudbeODBITEK_DAN: TFloatField
      FieldName = 'ODBITEK_DAN'
    end
    object sqlPonudbeOBLIKA_PAKETA: TFloatField
      FieldName = 'OBLIKA_PAKETA'
    end
  end
  object dsPonudbe: TDataSource
    AutoEdit = False
    DataSet = tblPonudbe
    Left = 768
    Top = 440
  end
  object sqlSubGost: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select (trim(GOST.PRIIMEK)||'#39' '#39'||trim(GOST.IME)) AS NAZIV, GOST.' +
        'SPOL, GOST.DAT_ROJSTVA, GOST.DRZAVA_ID, DRZAVA.OZNAKA, LPAD('#39' '#39',' +
        '10) CRM,'
      
        '       SUBSTR(decode(GOST.STALNOST,1,null,decode(STATUS_GOSTA.NA' +
        'ZIV,'#39'Otrok'#39',null,STATUS_GOSTA.NAZIV)),1,20) as Status,'
      
        '       GOST.NAS_ULICA, GOST.NAS_POSTA, GOST.NAS_KRAJ, GOST.TEL, ' +
        'GOST.FAX, GOST.EMAIL,'
      
        '       GOST.GOST_ID, GOST.POPUST_ID, GOST.ODSTOTEK, SUBSTR(GOST.' +
        'OPOMBA,1,100) as OPOMBA, GOST.SPOROCILA, GOST.SPOROCILA_PREK'
      'from GOST, DRZAVA, STATUS_GOSTA'
      'where GOST.STALNOST=STATUS_GOSTA.STATUS_GOSTA_ID'
      '  and GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID'
      '  and GOST.NAZIV like :Naz')
    Left = 1134
    Top = 300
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

      DisplayFormat = 'dd.mm.yyyy'
    end
    object sqlSubGostCRM: TStringField
      DisplayWidth = 10
      FieldName = 'CRM'
      Size = 10
    end
    object sqlSubGostSTATUS: TStringField
      DisplayWidth = 8
      FieldName = 'STATUS'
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
      DisplayWidth = 50
      FieldName = 'FAX'

      Visible = False
      Size = 50
    end
    object sqlSubGostGOST_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'GOST_ID'

      Visible = False
    end
    object sqlSubGostPOPUST_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'POPUST_ID'

      Visible = False
    end
    object sqlSubGostODSTOTEK: TFloatField
      DisplayWidth = 10
      FieldName = 'ODSTOTEK'

      Visible = False
    end
    object sqlSubGostSPOROCILA: TStringField
      FieldName = 'SPOROCILA'
      Size = 1
    end
    object sqlSubGostSPOROCILA_PREK: TStringField
      FieldName = 'SPOROCILA_PREK'
      Size = 5
    end
  end
  object sqlPon_all: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT :HINT_replace'
      '    CENIK.OBRAT_ID,'
      '    SUBSTR(STR_MESTO.NAZIV,1,3) as DEST,'
      '    H.NAZIV AS NAZIV_OBRAT,'
      '    CENIK.POGODBA_ID,'
      '    COALESCE(POGODBA.POG_PARTNER_ID, 0) AS PARTNER_ID,'
      '    STORITEV.VRSTA_STORITVE,'
      '    STORITEV.STORITEV_ID,'
      
        '    DECODE(SIGN(999000 - CENIK.POGODBA_ID),1,TO_CHAR(CENIK.POGOD' +
        'BA_ID)||'#39'-'#39'||POGODBA.KON_OSEBA,VCE.NAZIV) as CENIK_OPIS,'
      '    VCE.TIP_GOST_ID, VCE.TIP_PROGRAM_ID, VCE.TIP_PK_ID,'
      
        '    COALESCE(NAZIVI_STOR.NAZIV, STORITEV.NAZIV) AS NAZIV_STORITV' +
        'E,'
      '    TIP_PROSTOR.TIP_PROSTOR_ID,'
      
        '    COALESCE(NAZIVI_TP.NAZIV, TIP_PROSTOR.NAZIV) AS NATIV_TIP_PR' +
        'OSTORA,'
      '    MIN(CENIK.CENIK_AI) AS CENIK_AI,'
      
        '    MIN(CENIK.DAT_VELJ_OD) VELJA_OD, MAX(CENIK.DAT_VELJ_DO) VELJ' +
        'A_DO,'
      '    COALESCE(CENIK_SEST.KOLICINA, 1) AS KOL_PAKET,'
      
        '    ROUND(AVG(CENIK_VR.CENA) / COALESCE(CENIK_SEST.KOLICINA, 1),' +
        '4) AS CENA, --povpre'#269'na, ker je cenik lahko lomljen'
      '    ROUND(AVG(CENIK_VR.CENA),4) CENA_IZ_CENIKA,'
      '    COALESCE(STORITEV.CENA_NA_SOBO, 0) AS CENA_NA_SOBO,'
      '    COALESCE(STORITEV.ODBITEK_DAN, 0) AS ODBITEK_DAN,'
      '    COALESCE(STORITEV.OBLIKA_PAKETA, 0) AS OBLIKA_PAKETA,'
      '    TIP_PROSTOR.KATEGORIJA_ID,'
      '    COALESCE(TIP_PROSTOR.SKUPINA_ID, 0) AS SKUPINA_ID,'
      '    COALESCE(TIP_PROSTOR.LEGA_ID, 0) AS LEGA_ID,'
      '    COALESCE(S.SERVICE,'#39'--'#39') AS SERVICE,'
      '    COALESCE(S.OBROKI,'#39'000'#39') AS OBROKI,'
      '    HSK.HOTEL_ID,'
      '    P.PROSTIH,'
      '    COALESCE(STORITEV.CENA_SU, 1) AS MIN_OSEB,'
      '    CASE'
      '      WHEN COALESCE(STORITEV.CENA_SU, 1) = 1 THEN 1'
      '      ELSE TIP_PROSTOR.ST_LEZISC + TIP_PROSTOR.ST_POM_LEZISC'
      '    END AS MAX_OSEB '
      '  FROM '
      '    (/* DAN ****************************************/'
      '    SELECT '
      '      :DatumOd + I AS DATUM'
      '    FROM ENUM '
      '    WHERE I < :StNocitev'
      '    ) DAN '
      '    /* end DAN ***************************************/'
      '    INNER JOIN (('
      
        '                SELECT CENIK.POGODBA_ID, CENIK.OBRAT_ID, CENIK.D' +
        'AT_VELJ_OD, CENIK.VRSTA_STORITVE, CENIK.STORITEV_ID, CENIK.NAZIV' +
        ', '
      
        '                       CTERM.DAT_VELJ_DO, CENIK.CENIK_AI, CENIK.' +
        'TT_VKLJUCENA, CENIK.WEB, CENIK.M_ACCESS '
      '                FROM CENIK,'
      '                (SELECT  PRVA.POGODBA_ID, PRVA.OBRAT_ID,'
      '                        PRVA.DAT_VELJ_OD AS DAT_VELJ_OD,'
      
        '                        MIN(NVL(DRUGA.DAT_VELJ_OD-1,:DatumOd + :' +
        'StNocitev - 1)) as DAT_VELJ_DO'
      '                FROM'
      '                ('
      
        '                SELECT POGODBA_ID,OBRAT_ID,MAX(DAT_VELJ_OD) AS D' +
        'AT_VELJ_OD FROM CENIK'
      '                WHERE DAT_VELJ_OD <= :DatumOd'
      '                  AND (WEB = :WEB OR -1 = :WEB)'
      '                  AND VRSTA_STORITVE = 3'
      '                  AND POGODBA_ID IN (999999,999998)'
      
        '                  AND (POGODBA_ID IN (:POGODBA_ID_replace) OR -1' +
        ' IN (:POGODBA_ID_replace))'
      '                  AND POGODBA_ID > :MEJNI_CENIK_ID'
      '                GROUP BY POGODBA_ID,OBRAT_ID'
      '                UNION'
      
        '                SELECT DISTINCT POGODBA_ID,OBRAT_ID,DAT_VELJ_OD ' +
        'FROM CENIK'
      
        '                WHERE DAT_VELJ_OD BETWEEN :DatumOd + 1 AND :Datu' +
        'mOd + :StNocitev - 1'
      '                  AND (WEB = :WEB OR -1 = :WEB)'
      '                  AND VRSTA_STORITVE = 3'
      '                  AND POGODBA_ID IN (999999,999998)'
      
        '                  AND (POGODBA_ID IN (:POGODBA_ID_replace) OR -1' +
        ' IN (:POGODBA_ID_replace))'
      '                  AND POGODBA_ID > :MEJNI_CENIK_ID'
      '                ) PRVA,'
      '                ('
      
        '                SELECT DISTINCT POGODBA_ID,OBRAT_ID,DAT_VELJ_OD ' +
        'FROM CENIK '
      
        '                WHERE DAT_VELJ_OD BETWEEN :DatumOd + 1 AND :Datu' +
        'mOd + :StNocitev - 1 '
      '                  AND (WEB = :WEB OR -1 = :WEB) '
      '                  AND VRSTA_STORITVE = 3 '
      '                  AND POGODBA_ID IN (999999,999998) '
      
        '                  AND (POGODBA_ID IN (:POGODBA_ID_replace) OR -1' +
        ' IN (:POGODBA_ID_replace))'
      '                  AND POGODBA_ID > :MEJNI_CENIK_ID'
      '                ) DRUGA'
      '                WHERE DRUGA.DAT_VELJ_OD(+) > PRVA.DAT_VELJ_OD'
      '                  AND PRVA.POGODBA_ID = DRUGA.POGODBA_ID(+)  '
      '                  AND PRVA.OBRAT_ID = DRUGA.OBRAT_ID(+)'
      
        '                GROUP BY PRVA.POGODBA_ID, PRVA.OBRAT_ID, PRVA.DA' +
        'T_VELJ_OD'
      '                ) CTERM'
      '                WHERE CENIK.POGODBA_ID = CTERM.POGODBA_ID'
      '                  AND CENIK.OBRAT_ID = CTERM.OBRAT_ID'
      '                  AND CENIK.DAT_VELJ_OD = CTERM.DAT_VELJ_OD'
      
        '                  AND (CENIK.WEB = :WEB OR -1 = :WEB)           ' +
        '                         --Marker, da se cenik uporablja za WebR' +
        'ezervacije '
      
        '                  AND CENIK.VRSTA_STORITVE = 3                  ' +
        '                         --Bivanja '
      '                  AND CENIK.POGODBA_ID IN (999999,999998)'
      
        '                  AND (CENIK.POGODBA_ID IN (:POGODBA_ID_replace)' +
        ' OR -1 IN (:POGODBA_ID_replace))'
      '                  AND CENIK.POGODBA_ID > :MEJNI_CENIK_ID'
      '                )'
      #9#9#9#9'UNION'
      
        #9#9#9#9'SELECT CENIK.POGODBA_ID, CENIK.OBRAT_ID, CENIK.DAT_VELJ_OD, ' +
        'CENIK.VRSTA_STORITVE, CENIK.STORITEV_ID, CENIK.NAZIV, '
      
        '                       CENIK.DAT_VELJ_DO, CENIK.CENIK_AI, CENIK.' +
        'TT_VKLJUCENA, CENIK.WEB, CENIK.M_ACCESS '
      '                FROM CENIK'
      
        #9#9#9#9'WHERE (CENIK.WEB = :WEB OR -1 = :WEB)                       ' +
        '             --Marker, da se cenik uporablja za WebRezervacije '
      
        '                  AND CENIK.VRSTA_STORITVE = 3                  ' +
        '                         --Bivanja '
      '                  AND CENIK.POGODBA_ID NOT IN (999999,999998)'
      
        '                  AND (CENIK.POGODBA_ID IN (:POGODBA_ID_replace)' +
        ' OR -1 IN (:POGODBA_ID_replace))'
      '                  AND CENIK.POGODBA_ID > :MEJNI_CENIK_ID'
      #9#9#9#9') CENIK'
      '           ON CENIK.DAT_VELJ_OD <= DAN.DATUM '
      '          AND CENIK.DAT_VELJ_DO >= DAN.DATUM'
      '    INNER JOIN VRSTA_CENIKA VCE'
      
        '      ON VCE.CENIK_ID = DECODE(SIGN(:MAX_POG_CENIK - CENIK.POGOD' +
        'BA_ID),1,:MAX_POG_CENIK,CENIK.POGODBA_ID)'
      
        '        AND VCE.REC_ZDR = 1                                     ' +
        '               --Cenik za recepcijo'
      '        AND VCE.VRSTA in (:VRSTA_CENIKA_replace)'
      '        AND (VCE.PONUDBA = :PONUDBA OR 0 = :PONUDBA)'
      
        '        AND ((VCE.VELJA_OD IS NULL)                             ' +
        '               --'#268'e ni omejitve prodaje '
      
        '          OR (TRUNC(SYSDATE) BETWEEN VCE.VELJA_OD AND VCE.VELJA_' +
        'DO))           --ali samo '#269'e je trenutno v prodaji.'
      
        '        AND ((VCE.PRIHODI_OB IS NULL)                           ' +
        '               --Prihod ni omejen na posamezne dni.  '
      
        '          OR (VCE.PRIHODI_OB LIKE '#39'%'#39'||DECODE(TO_CHAR(TO_DATE('#39'2' +
        '9.06.2005'#39','#39'DD.MM.YYYY'#39'),'#39'D'#39'),'#39'3'#39',TO_CHAR(:DatumOd,'#39'D'#39'),DECODE(T' +
        'O_CHAR(TO_NUMBER(TO_CHAR(:DatumOd,'#39'D'#39'))-1),'#39'0'#39','#39'7'#39',TO_CHAR(TO_NU' +
        'MBER(TO_CHAR(:DatumOd,'#39'D'#39'))-1)))||'#39'%'#39'))--29.6.05 je sreda'
      
        '        AND (:DatumDo - :DatumOd + 1) BETWEEN COALESCE(VCE.NOCIT' +
        'EV_MIN, 1) AND COALESCE(VCE.NOCITEV_MAX, 60)                    ' +
        ' '
      '    INNER JOIN CENIK_VR '
      '      ON CENIK_VR.SES_CENIK_AI = CENIK.CENIK_AI'
      '        AND CENIK_VR.VALUTA_ID = 978'
      '    INNER JOIN CENIK_SEST '
      '      ON CENIK_SEST.CENIK_AI = CENIK.CENIK_AI'
      
        '        AND CENIK_SEST.VRSTA_STORITVE = 1                       ' +
        '               --1=Prostor (Samo dele'#382' na noeitev)'
      '    INNER JOIN STORITEV '
      '      ON STORITEV.STORITEV_ID = CENIK.STORITEV_ID '
      
        '        AND STORITEV.VRSTA_STORITVE = CENIK.VRSTA_STORITVE      ' +
        '               --3=Bivanje'
      '    LEFT OUTER JOIN STR_MESTO'
      '      ON STR_MESTO.STR_MESTO_ID = CENIK.OBRAT_ID'
      '    LEFT OUTER JOIN STORITEV_NAZIVI NAZIVI_STOR'
      #9'  ON NAZIVI_STOR.JEZIKOVNA_SKUPINA = 2'
      #9'   AND NAZIVI_STOR.VRSTA_STORITVE = CENIK.VRSTA_STORITVE'
      #9'   AND NAZIVI_STOR.STORITEV_ID = CENIK.STORITEV_ID'
      
        #9'   AND (NAZIVI_STOR.FIRMA = 0 OR NAZIVI_STOR.FIRMA = STR_MESTO.' +
        'FIRMA)'
      '    LEFT OUTER JOIN POGODBA'
      '      ON POGODBA.POGODBA_ID = CENIK.POGODBA_ID'
      '    LEFT OUTER JOIN'
      '      (/* S - storitev ****************************************/'
      '      SELECT'
      '        CASE O.ZAJTRK + O.KOSILO + O.VECERJA'
      '          WHEN 3 THEN '#39'FB'#39
      '          WHEN 2 THEN '#39'HB'#39
      '          WHEN 1 THEN '#39'BB'#39
      '          WHEN 0 THEN '#39'RE'#39
      '          ELSE NULL '
      '        END AS SERVICE,'
      '        O.ZAJTRK || O.KOSILO || O.VECERJA AS OBROKI,'
      '        O.CENIK_AI'
      '      FROM '
      '        (/* O - obroki ****************************************/'
      '        SELECT '
      
        '          SUM(CASE STORITEV.TIP_OBROK WHEN '#39'Z'#39' THEN 1 ELSE 0 END' +
        ') AS ZAJTRK,'
      
        '          SUM(CASE STORITEV.TIP_OBROK WHEN '#39'K'#39' THEN 1 ELSE 0 END' +
        ') AS KOSILO,'
      
        '          SUM(CASE STORITEV.TIP_OBROK WHEN '#39'V'#39' THEN 1 ELSE 0 END' +
        ') AS VECERJA,'
      '          C.CENIK_AI'
      '        FROM'
      '          CENIK C'
      '          INNER JOIN CENIK_SEST CS'
      '            ON CS.CENIK_AI = C.CENIK_AI'
      '              AND CS.VRSTA_STORITVE = 2'
      '          INNER JOIN STORITEV'
      '            ON STORITEV.STORITEV_ID = CS.STORITEV_ID'
      '              AND STORITEV.VRSTA_STORITVE = CS.VRSTA_STORITVE'
      '        WHERE (C.WEB = :WEB OR -1 = :WEB)'
      '        GROUP BY C.CENIK_AI '
      '        ) O'
      
        '        /* end O - obroki **************************************' +
        '**/                 '
      '      ) S'
      
        '      /* end S - storitev **************************************' +
        '**/'
      '      ON S.CENIK_AI = CENIK.CENIK_AI'
      
        '    INNER JOIN (SELECT DISTINCT STORITEV_ID, TIP_PROSTOR_ID FROM' +
        ' TIP_PROSTOR_STORITEV) TIP_PROSTOR_STORITEV'
      '      ON TIP_PROSTOR_STORITEV.STORITEV_ID = CENIK.STORITEV_ID '
      
        '        AND (TIP_PROSTOR_STORITEV.TIP_PROSTOR_ID IN (:TIP_PROSTO' +
        'R_ID_replace) OR -1 IN (:TIP_PROSTOR_ID_replace))'
      '    INNER JOIN TIP_PROSTOR'
      
        '      ON TIP_PROSTOR.TIP_PROSTOR_ID = TIP_PROSTOR_STORITEV.TIP_P' +
        'ROSTOR_ID'
      
        '        AND TIP_PROSTOR.VRSTA_PROSTORA = 0                      ' +
        '                   --Sobe'
      '        AND TIP_PROSTOR.SKUPINA_ID IN (:SKUPINA_ID_replace)'
      '    INNER JOIN'
      
        '      (/* P - proste kapacitete *******************************/' +
        ' '
      '      SELECT'
      '        P1.OBRAT_ID,'
      '        P1.TIP_PROSTOR_ID,'
      '        MIN(P1.PROSTIH) AS PROSTIH'
      '      FROM        '
      '        ( /* P1 **********************/'
      '        SELECT '
      '          TI1.OBRAT_ID, '
      '          TI1.TIP_PROSTOR_ID,'
      '          LEAST(TI1.PROSTO, SO.PROSTO)'
      
        '          - CASE WHEN COALESCE(R1.KOLIKO_S, 0) > COALESCE(Z1.KOL' +
        'IKO_S, 0) THEN 0'
      
        '                 ELSE COALESCE(Z1.KOLIKO_S, 0) - COALESCE(R1.KOL' +
        'IKO_S, 0)'
      '            END '
      '          AS PROSTIH'
      '        FROM'
      
        '          (/* TI1 Proste kapacitete po tipih prostorov  ********' +
        '******/'
      '          SELECT '
      '            OBRAT_ID,'
      '            TIP_PROSTOR_ID, '
      '            KAPACITETA '
      
        '            - ( (ZASEDENO + ((ZASEDENO_M + ZASEDENO_Z) / KAPACIT' +
        'ETA_L)) '
      
        '            + (REZERVIRANO + ((REZERVIRANO_M + REZERVIRANO_Z) / ' +
        'KAPACITETA_L)) '
      
        '            + (POTRJENO + ((POTRJENO_M + POTRJENO_Z) / KAPACITET' +
        'A_L)) ) '
      '            AS PROSTO,'
      '            DATUM'
      '          FROM '
      '            INVERTI '
      '          WHERE PROSTOR_ID = 0'
      '            AND DATUM >= :DatumOd'
      '            AND DATUM <= :DatumDo '
      '          ) TI1'
      '          /* end TI1 **************/'
      '          INNER JOIN'
      
        '          (/* SO - proste kapacitete po sobah ******************' +
        '******************/'
      '          SELECT '
      '            OBRAT_ID, '
      '            TIP_PROSTOR_ID, '
      '            COUNT(PROSTOR_ID) AS PROSTO '
      '          FROM '
      '            (/* SO1 *******************/'
      '            SELECT '
      '              I.OBRAT_ID, '
      '              I.TIP_PROSTOR_ID, '
      '              I.PROSTOR_ID'
      '            FROM '
      '              INVERTI I'
      '              LEFT OUTER JOIN BLOKIRANE_SOBE BS '
      '                ON BS.OBRAT_ID = I.OBRAT_ID '
      '                  AND BS.TIP_PROSTOR_ID =  I.TIP_PROSTOR_ID '
      '                  AND BS.PROSTOR_ID = I.PROSTOR_ID'
      '                  AND BS.VRSTA_PROSTORA = 0 '
      
        '                  AND I.DATUM BETWEEN BS.DATUM_ZAC AND BS.DATUM_' +
        'KON'
      
        '                  AND ( (BS.OBLIKA=0 AND BS.DATUM_ZAC >= TRUNC(S' +
        'YSDATE)) OR (BS.OBLIKA=1) )'
      '            WHERE I.DATUM BETWEEN :DatumOd AND :DatumDo'
      '              AND I.PROSTOR_ID > 0'
      '              AND BS.BLOKIRANA_AI IS NULL'
      '            GROUP BY '
      '              I.OBRAT_ID,'
      '              I.TIP_PROSTOR_ID, '
      '              I.PROSTOR_ID'
      
        '            HAVING MAX(I.ZASEDENO) + MAX(I.REZERVIRANO) + MAX(I.' +
        'POTRJENO) = 0'
      '            )'
      '            /* end SO1 *******************/'
      '          GROUP BY '
      '            OBRAT_ID,'
      '            TIP_PROSTOR_ID'
      '          ) SO'
      
        '          /* end SO - proste kapacitete po sobah ***************' +
        '*********************/'
      '            ON SO.OBRAT_ID = TI1.OBRAT_ID '
      '              AND SO.TIP_PROSTOR_ID = TI1.TIP_PROSTOR_ID '
      '          LEFT OUTER JOIN'
      '          (/* Z1 **********************/  '
      '          SELECT '
      '            OBRAT_ID, '
      '            DATUM, '
      '            TIP_PROSTOR_ID, '
      
        '            SUM(DECODE(SIGN(DAN.DATUM - TRUNC(SYSDATE) - OPCIJA ' +
        '+ 1), 1, STEVILO, 0)) AS KOLIKO_S '
      '          FROM '
      '            (/* DAN ******************/'
      '            SELECT '
      '              :DatumOd + I AS DATUM'
      '            FROM ENUM '
      '            WHERE I < :StNocitev'
      '            ) DAN'
      '            /* end DAN ******************/            '
      '            INNER JOIN ZAKUP '
      
        '              ON DAN.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATU' +
        'M_DO - 1 '
      '          WHERE DATUM_DO >= :DatumOd'
      '            AND DATUM_OD <= :DatumDo '
      '            AND COALESCE(ZAKUP.PROSTOR_ID, 0) = 0 '
      '          GROUP BY '
      '            OBRAT_ID, '
      '            DATUM, '
      '            TIP_PROSTOR_ID'
      '          ) Z1'
      '          /* end Z1 **********************/'
      '            ON Z1.OBRAT_ID = TI1.OBRAT_ID '
      '              AND Z1.TIP_PROSTOR_ID = TI1.TIP_PROSTOR_ID '
      '              AND Z1.DATUM = TI1.DATUM'
      '          LEFT OUTER JOIN                '
      '          (/* R1 *****************************/   '
      '          SELECT '
      '            DAN.DATUM, '
      '            REZERV_DOLOCILA.OBRAT_ID AS OBRAT_ID, '
      '            REZERV_DOLOCILA.TIP_PROSTORA AS TIP_PROSTOR_ID, '
      '            SUM(REZERV_DOLOCILA.KOLIKO_SOB) AS KOLIKO_S '
      '          FROM '
      '            REZERVACIJA '
      '            INNER JOIN REZERV_DOLOCILA '
      
        '              ON REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.RE' +
        'ZERVACIJA_ID'
      '            INNER JOIN '
      '            (/* DAN **************/'
      '            SELECT '
      '              :DatumOd + I AS DATUM'
      '            FROM ENUM '
      '            WHERE I < :StNocitev'
      '            ) DAN            '
      '            /* end DAN **************/'
      
        '              ON DAN.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND' +
        ' REZERV_DOLOCILA.DATUM_KON - 1'
      
        '          WHERE REZERVACIJA.POGODBA_ID = (SELECT DISTINCT ZAKUP.' +
        'POGODBA_ID FROM ZAKUP WHERE ZAKUP.POGODBA_ID = REZERVACIJA.POGOD' +
        'BA_ID AND REZERV_DOLOCILA.DATUM_ZAC BETWEEN DATUM_OD AND DATUM_D' +
        'O) '
      '            AND REZERV_DOLOCILA.DATUM_KON >= :DatumOd'
      '            AND REZERV_DOLOCILA.DATUM_ZAC <= :DatumDo'
      '            AND COALESCE(REZERV_DOLOCILA.STATUS, '#39' '#39') <> '#39'S'#39' '
      '          GROUP BY '
      '            DAN.DATUM, '
      '            REZERV_DOLOCILA.OBRAT_ID, '
      '            REZERV_DOLOCILA.TIP_PROSTORA '
      '          ) R1'
      '          /* end R1 *****************************/ '
      '            ON R1.OBRAT_ID = TI1.OBRAT_ID '
      '              AND R1.TIP_PROSTOR_ID = TI1.TIP_PROSTOR_ID '
      '              AND R1.DATUM = TI1.DATUM'
      '        ) P1'
      '        /* end P1 **********************/'
      '      WHERE PROSTIH > 0'
      '      GROUP BY'
      '        OBRAT_ID, '
      '        TIP_PROSTOR_ID'
      #9'  ) P'
      
        '      /* end P - proste kapacitete *****************************' +
        '**/'
      '      ON P.OBRAT_ID = CENIK.OBRAT_ID '
      '        AND P.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID'
      '    LEFT OUTER JOIN STORITEV_NAZIVI NAZIVI_TP'
      #9'  ON NAZIVI_TP.JEZIKOVNA_SKUPINA = 2'
      #9'   AND NAZIVI_TP.VRSTA_STORITVE = 95'
      #9'   AND NAZIVI_TP.STORITEV_ID = TIP_PROSTOR.TIP_PROSTOR_ID'
      
        #9'   AND (NAZIVI_TP.FIRMA = 0 OR NAZIVI_TP.FIRMA = STR_MESTO.FIRM' +
        'A)'
      '    INNER JOIN HOTEL_STRM_KAT HSK'
      '      ON HSK.KATEGORIJA_ID = TIP_PROSTOR.KATEGORIJA_ID'
      '        AND HSK.STR_MESTO_ID = CENIK.OBRAT_ID'
      '        AND HSK.HOTEL_ID IN (:HOTEL_ID_replace)'
      '    INNER JOIN HOTELI H'
      '      ON H.HOTEL_ID = HSK.HOTEL_ID'
      '        AND H.DESTINACIJA_ID IN (:DESTINACIJA_ID_replace)'
      '  WHERE CENIK_SEST.KOLICINA BETWEEN 1 AND :StNocitev'
      '    AND P.PROSTIH > 0'
      
        '    AND (COALESCE(S.SERVICE,'#39'--'#39') IN (:POSTREZBA_replace) OR '#39'-1' +
        #39' IN (:POSTREZBA_replace))'
      '  GROUP BY'
      '    CENIK.OBRAT_ID,'
      '    SUBSTR(STR_MESTO.NAZIV,1,3),'
      '    STR_MESTO.FIRMA,'
      '    H.NAZIV,'
      '    CENIK.POGODBA_ID,'
      '    COALESCE(POGODBA.POG_PARTNER_ID, 0),'
      '    STORITEV.VRSTA_STORITVE,'
      '    STORITEV.STORITEV_ID,'
      
        '    DECODE(SIGN(999000 - CENIK.POGODBA_ID),1,TO_CHAR(CENIK.POGOD' +
        'BA_ID)||'#39'-'#39'||POGODBA.KON_OSEBA,VCE.NAZIV),'
      '    VCE.TIP_GOST_ID, VCE.TIP_PROGRAM_ID, VCE.TIP_PK_ID,'
      '    COALESCE(NAZIVI_STOR.NAZIV, STORITEV.NAZIV),'
      '    CENIK_SEST.KOLICINA,'
      '    STORITEV.CENA_NA_SOBO,'
      '    STORITEV.ODBITEK_DAN,'
      '    STORITEV.OBLIKA_PAKETA,'
      '    TIP_PROSTOR.STORITEV_ID_DPL,'
      '    TIP_PROSTOR.TIP_PROSTOR_ID,'
      '    COALESCE(NAZIVI_TP.NAZIV, TIP_PROSTOR.NAZIV),'
      '    TIP_PROSTOR.KATEGORIJA_ID,'
      '    TIP_PROSTOR.SKUPINA_ID,'
      '    TIP_PROSTOR.LEGA_ID,'
      '    COALESCE(S.SERVICE,'#39'--'#39'),'
      '    COALESCE(S.OBROKI,'#39'000'#39'),'
      '    HSK.HOTEL_ID,'
      '    P.PROSTIH,'
      '    STORITEV.CENA_SU,'
      '    TIP_PROSTOR.ST_LEZISC,'
      '    TIP_PROSTOR.ST_POM_LEZISC')
    Left = 970
    Top = 444
    ParamData = <
      item
        DataType = ftUnknown
        Name = 'HINT_replace'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'StNocitev'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'StNocitev'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'WEB'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'WEB'
        ParamType = ptUnknown
      end
      item
        DataType = ftString
        Name = 'POGODBA_ID_replace'
        ParamType = ptUnknown
      end
      item
        DataType = ftString
        Name = 'POGODBA_ID_replace'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'MEJNI_CENIK_ID'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'StNocitev'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'WEB'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'WEB'
        ParamType = ptUnknown
      end
      item
        DataType = ftString
        Name = 'POGODBA_ID_replace'
        ParamType = ptUnknown
      end
      item
        DataType = ftString
        Name = 'POGODBA_ID_replace'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'MEJNI_CENIK_ID'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'StNocitev'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'WEB'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'WEB'
        ParamType = ptUnknown
      end
      item
        DataType = ftString
        Name = 'POGODBA_ID_replace'
        ParamType = ptUnknown
      end
      item
        DataType = ftString
        Name = 'POGODBA_ID_replace'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'MEJNI_CENIK_ID'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'WEB'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'WEB'
        ParamType = ptUnknown
      end
      item
        DataType = ftString
        Name = 'POGODBA_ID_replace'
        ParamType = ptUnknown
      end
      item
        DataType = ftString
        Name = 'POGODBA_ID_replace'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'MEJNI_CENIK_ID'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'WEB'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'WEB'
        ParamType = ptUnknown
      end
      item
        DataType = ftString
        Name = 'POGODBA_ID_replace'
        ParamType = ptUnknown
      end
      item
        DataType = ftString
        Name = 'POGODBA_ID_replace'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'MEJNI_CENIK_ID'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'MAX_POG_CENIK'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'MAX_POG_CENIK'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'VRSTA_CENIKA_replace'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'PONUDBA'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'PONUDBA'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumDo'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'WEB'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'WEB'
        ParamType = ptUnknown
      end
      item
        DataType = ftString
        Name = 'TIP_PROSTOR_ID_replace'
        ParamType = ptUnknown
      end
      item
        DataType = ftString
        Name = 'TIP_PROSTOR_ID_replace'
        ParamType = ptUnknown
      end
      item
        DataType = ftString
        Name = 'SKUPINA_ID_replace'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumDo'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumDo'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'StNocitev'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumDo'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'StNocitev'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumDo'
        ParamType = ptUnknown
      end
      item
        DataType = ftString
        Name = 'HOTEL_ID_replace'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'DESTINACIJA_ID_replace'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'StNocitev'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'POSTREZBA_replace'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'POSTREZBA_replace'
        ParamType = ptUnknown
      end>
  end
  object sqlPon_exact: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT '
      '    CENIK.OBRAT_ID,'
      '    SUBSTR(D.NAZIV,1,3) as DEST,'
      '    H.NAZIV AS NAZIV_OBRAT,'
      '    CENIK.POGODBA_ID,'
      '    COALESCE(POGODBA.POG_PARTNER_ID, 0) AS PARTNER_ID,'
      '    STORITEV.VRSTA_STORITVE,'
      '    STORITEV.STORITEV_ID,'
      
        '    DECODE(SIGN(999000 - CENIK.POGODBA_ID),1,TO_CHAR(CENIK.POGOD' +
        'BA_ID)||'#39'-'#39'||POGODBA.KON_OSEBA,VCE.NAZIV) as CENIK_OPIS,'
      '    VCE.TIP_GOST_ID, VCE.TIP_PROGRAM_ID, VCE.TIP_PK_ID,'
      
        '    COALESCE(NAZIVI_STOR.NAZIV, STORITEV.NAZIV) AS NAZIV_STORITV' +
        'E,'
      '    TIP_PROSTOR.TIP_PROSTOR_ID,'
      
        '    COALESCE(NAZIVI_TP.NAZIV, TIP_PROSTOR.NAZIV) AS NATIV_TIP_PR' +
        'OSTORA,'
      '    MIN(CENIK.CENIK_AI) AS CENIK_AI,'
      
        '    MIN(CENIK.DAT_VELJ_OD) VELJA_OD, MAX(CENIK.DAT_VELJ_DO) VELJ' +
        'A_DO,'
      '    COALESCE(CENIK_SEST.KOLICINA, 1) AS KOL_PAKET,'
      
        '    ROUND(AVG(CENIK_VR.CENA) / COALESCE(CENIK_SEST.KOLICINA, 1),' +
        '4) AS CENA, --povpre'#269'na, ker je cenik lahko lomljen '
      '    ROUND(AVG(CENIK_VR.CENA),4) CENA_IZ_CENIKA,'
      '    COALESCE(STORITEV.CENA_NA_SOBO, 0) AS CENA_NA_SOBO,'
      '    COALESCE(STORITEV.ODBITEK_DAN, 0) AS ODBITEK_DAN,'
      '    COALESCE(STORITEV.OBLIKA_PAKETA, 0) AS OBLIKA_PAKETA,'
      '    TIP_PROSTOR.KATEGORIJA_ID,'
      '    COALESCE(TIP_PROSTOR.SKUPINA_ID, 0) AS SKUPINA_ID,'
      '    COALESCE(TIP_PROSTOR.LEGA_ID, 0) AS LEGA_ID,'
      '    COALESCE(S.SERVICE,'#39'--'#39') AS SERVICE,'
      '    COALESCE(S.OBROKI,'#39'000'#39') AS OBROKI,'
      '    HSK.HOTEL_ID,'
      '    P.PROSTIH,'
      '    COALESCE(STORITEV.CENA_SU, 1) AS MIN_OSEB,'
      '    CASE'
      '      WHEN COALESCE(STORITEV.CENA_SU, 1) = 1 THEN 1'
      '      ELSE TIP_PROSTOR.ST_LEZISC + TIP_PROSTOR.ST_POM_LEZISC'
      '    END AS MAX_OSEB '
      '  FROM '
      '    (/* DAN ****************************************/'
      '    SELECT '
      '      :DatumOd + I AS DATUM'
      '    FROM ENUM '
      '    WHERE I < :StNocitev'
      '    ) DAN '
      '    /* end DAN ***************************************/'
      '    INNER JOIN (('
      
        '                SELECT CENIK.POGODBA_ID, CENIK.OBRAT_ID, CENIK.D' +
        'AT_VELJ_OD, CENIK.VRSTA_STORITVE, CENIK.STORITEV_ID, CENIK.NAZIV' +
        ', '
      
        '                       CTERM.DAT_VELJ_DO, CENIK.CENIK_AI, CENIK.' +
        'TT_VKLJUCENA, CENIK.WEB, CENIK.M_ACCESS '
      '                FROM CENIK,'
      '                (SELECT  PRVA.POGODBA_ID, PRVA.OBRAT_ID,'
      '                        PRVA.DAT_VELJ_OD AS DAT_VELJ_OD,'
      
        '                        MIN(NVL(DRUGA.DAT_VELJ_OD-1,:DatumOd + :' +
        'StNocitev - 1)) as DAT_VELJ_DO'
      '                FROM'
      '                ('
      
        '                SELECT POGODBA_ID,OBRAT_ID,MAX(DAT_VELJ_OD) AS D' +
        'AT_VELJ_OD FROM CENIK'
      '                WHERE DAT_VELJ_OD <= :DatumOd'
      '                  AND VRSTA_STORITVE = 3'
      '                  AND POGODBA_ID IN (999999,999998)'
      '                  AND POGODBA_ID > :MEJNI_CENIK_ID'
      '                GROUP BY POGODBA_ID,OBRAT_ID'
      '                UNION'
      
        '                SELECT DISTINCT POGODBA_ID,OBRAT_ID,DAT_VELJ_OD ' +
        'FROM CENIK'
      
        '                WHERE DAT_VELJ_OD BETWEEN :DatumOd + 1 AND :Datu' +
        'mOd + :StNocitev - 1'
      '                  AND VRSTA_STORITVE = 3'
      '                  AND POGODBA_ID IN (999999,999998)'
      '                  AND POGODBA_ID > :MEJNI_CENIK_ID'
      '                ) PRVA,'
      '                ('
      
        '                SELECT DISTINCT POGODBA_ID,OBRAT_ID,DAT_VELJ_OD ' +
        'FROM CENIK '
      
        '                WHERE DAT_VELJ_OD BETWEEN :DatumOd + 1 AND :Datu' +
        'mOd + :StNocitev - 1 '
      '                  AND VRSTA_STORITVE = 3 '
      '                  AND POGODBA_ID IN (999999,999998) '
      '                  AND POGODBA_ID > :MEJNI_CENIK_ID'
      '                ) DRUGA'
      '                WHERE DRUGA.DAT_VELJ_OD(+) > PRVA.DAT_VELJ_OD'
      '                  AND PRVA.POGODBA_ID = DRUGA.POGODBA_ID(+)  '
      '                  AND PRVA.OBRAT_ID = DRUGA.OBRAT_ID(+)'
      
        '                GROUP BY PRVA.POGODBA_ID, PRVA.OBRAT_ID, PRVA.DA' +
        'T_VELJ_OD'
      '                ) CTERM'
      '                WHERE CENIK.POGODBA_ID = CTERM.POGODBA_ID'
      '                  AND CENIK.OBRAT_ID = CTERM.OBRAT_ID'
      '                  AND CENIK.DAT_VELJ_OD = CTERM.DAT_VELJ_OD'
      
        '                  AND CENIK.VRSTA_STORITVE = 3                  ' +
        '                         --Bivanja '
      '                  AND CENIK.POGODBA_ID IN (999999,999998)'
      '                  AND CENIK.POGODBA_ID > :MEJNI_CENIK_ID'
      '                )'
      '                UNION'
      
        '                SELECT CENIK.POGODBA_ID, CENIK.OBRAT_ID, CENIK.D' +
        'AT_VELJ_OD, CENIK.VRSTA_STORITVE, CENIK.STORITEV_ID, CENIK.NAZIV' +
        ', '
      
        '                       CENIK.DAT_VELJ_DO, CENIK.CENIK_AI, CENIK.' +
        'TT_VKLJUCENA, CENIK.WEB, CENIK.M_ACCESS '
      '                FROM CENIK'
      
        '                WHERE CENIK.VRSTA_STORITVE = 3                  ' +
        '                         --Bivanja '
      '                  AND CENIK.POGODBA_ID NOT IN (999999,999998)'
      '                  AND CENIK.POGODBA_ID > :MEJNI_CENIK_ID'
      '                ) CENIK'
      '           ON CENIK.DAT_VELJ_OD <= DAN.DATUM '
      '          AND CENIK.DAT_VELJ_DO >= DAN.DATUM'
      '    INNER JOIN VRSTA_CENIKA VCE'
      
        '      ON VCE.CENIK_ID = DECODE(SIGN(:MAX_POG_CENIK - CENIK.POGOD' +
        'BA_ID),1,:MAX_POG_CENIK,CENIK.POGODBA_ID)'
      
        '        AND VCE.REC_ZDR = 1                                     ' +
        '               --Cenik za recepcijo'
      '        AND VCE.VRSTA in (:VRSTA_CENIKA_replace)'
      '        AND (COALESCE(VCE.PONUDBA,1) = :PONUDBA OR 0 = :PONUDBA)'
      
        '        AND (:DatumDo - :DatumOd + 1) BETWEEN COALESCE(VCE.NOCIT' +
        'EV_MIN, 1) AND COALESCE(VCE.NOCITEV_MAX, 60)                    ' +
        '    '
      '    INNER JOIN CENIK_VR '
      '      ON CENIK_VR.SES_CENIK_AI = CENIK.CENIK_AI'
      '        AND CENIK_VR.VALUTA_ID = 978'
      '    INNER JOIN CENIK_SEST '
      '      ON CENIK_SEST.CENIK_AI = CENIK.CENIK_AI'
      
        '        AND CENIK_SEST.VRSTA_STORITVE = 1                       ' +
        '               --1=Prostor (Samo dele'#382' na noeitev)'
      '    INNER JOIN STORITEV '
      '      ON STORITEV.STORITEV_ID = CENIK.STORITEV_ID '
      
        '        AND STORITEV.VRSTA_STORITVE = CENIK.VRSTA_STORITVE      ' +
        '               --3=Bivanje'
      '    LEFT OUTER JOIN STR_MESTO'
      '      ON STR_MESTO.STR_MESTO_ID = CENIK.OBRAT_ID'
      '    LEFT OUTER JOIN STORITEV_NAZIVI NAZIVI_STOR'
      '      ON NAZIVI_STOR.JEZIKOVNA_SKUPINA = 2'
      '       AND NAZIVI_STOR.VRSTA_STORITVE = CENIK.VRSTA_STORITVE'
      '       AND NAZIVI_STOR.STORITEV_ID = CENIK.STORITEV_ID'
      
        '       AND (NAZIVI_STOR.FIRMA = 0 OR NAZIVI_STOR.FIRMA = STR_MES' +
        'TO.FIRMA)'
      '    LEFT OUTER JOIN POGODBA'
      '      ON POGODBA.POGODBA_ID = CENIK.POGODBA_ID'
      '    LEFT OUTER JOIN'
      '      (/* S - storitev ****************************************/'
      '      SELECT'
      '        CASE O.ZAJTRK + O.KOSILO + O.VECERJA'
      '          WHEN 3 THEN '#39'FB'#39
      '          WHEN 2 THEN '#39'HB'#39
      '          WHEN 1 THEN '#39'BB'#39
      '          WHEN 0 THEN '#39'RE'#39
      '          ELSE NULL '
      '        END AS SERVICE,'
      '        O.ZAJTRK || O.KOSILO || O.VECERJA AS OBROKI,'
      '        O.CENIK_AI'
      '      FROM '
      '        (/* O - obroki ****************************************/'
      '        SELECT '
      
        '          SUM(CASE STORITEV.TIP_OBROK WHEN '#39'Z'#39' THEN 1 ELSE 0 END' +
        ') AS ZAJTRK,'
      
        '          SUM(CASE STORITEV.TIP_OBROK WHEN '#39'K'#39' THEN 1 ELSE 0 END' +
        ') AS KOSILO,'
      
        '          SUM(CASE STORITEV.TIP_OBROK WHEN '#39'V'#39' THEN 1 ELSE 0 END' +
        ') AS VECERJA,'
      '          C.CENIK_AI'
      '        FROM'
      '          CENIK C'
      '          INNER JOIN CENIK_SEST CS'
      '            ON CS.CENIK_AI = C.CENIK_AI'
      '              AND CS.VRSTA_STORITVE = 2'
      '          INNER JOIN STORITEV'
      '            ON STORITEV.STORITEV_ID = CS.STORITEV_ID'
      '              AND STORITEV.VRSTA_STORITVE = CS.VRSTA_STORITVE'
      '        GROUP BY C.CENIK_AI '
      '        ) O'
      
        '        /* end O - obroki **************************************' +
        '**/                 '
      '      ) S'
      
        '      /* end S - storitev **************************************' +
        '**/'
      '      ON S.CENIK_AI = CENIK.CENIK_AI'
      
        '    INNER JOIN (SELECT DISTINCT STORITEV_ID, TIP_PROSTOR_ID FROM' +
        ' TIP_PROSTOR_STORITEV) TIP_PROSTOR_STORITEV'
      '      ON TIP_PROSTOR_STORITEV.STORITEV_ID = CENIK.STORITEV_ID '
      '    INNER JOIN TIP_PROSTOR'
      
        '      ON TIP_PROSTOR.TIP_PROSTOR_ID = TIP_PROSTOR_STORITEV.TIP_P' +
        'ROSTOR_ID'
      
        '        AND TIP_PROSTOR.VRSTA_PROSTORA = 0                      ' +
        '                   --Sobe'
      '        AND TIP_PROSTOR.SKUPINA_ID IN (:SKUPINA_ID_replace)'
      '    INNER JOIN'
      
        '      (/* P - proste kapacitete *******************************/' +
        ' '
      '    SELECT'
      '        P1.OBRAT_ID,'
      '        P1.TIP_PROSTOR_ID,'
      '        MIN(P1.PROSTIH) AS PROSTIH'
      '      FROM        '
      '        ( /* P1 **********************/'
      '        SELECT '
      '          TI1.OBRAT_ID, '
      '          TI1.TIP_PROSTOR_ID,'
      '          LEAST(TI1.PROSTO, SO.PROSTO)'
      
        '          - CASE WHEN COALESCE(R1.KOLIKO_S, 0) > COALESCE(Z1.KOL' +
        'IKO_S, 0) THEN 0'
      
        '                 ELSE COALESCE(Z1.KOLIKO_S, 0) - COALESCE(R1.KOL' +
        'IKO_S, 0)'
      '            END '
      '          AS PROSTIH'
      '        FROM'
      
        '          (/* TI1 Proste kapacitete po tipih prostorov  ********' +
        '******/'
      '          SELECT '
      '            OBRAT_ID,'
      '            TIP_PROSTOR_ID, '
      '            KAPACITETA '
      
        '            - ( (ZASEDENO + ((ZASEDENO_M + ZASEDENO_Z) / KAPACIT' +
        'ETA_L)) '
      
        '            + (REZERVIRANO + ((REZERVIRANO_M + REZERVIRANO_Z) / ' +
        'KAPACITETA_L)) '
      
        '            + (POTRJENO + ((POTRJENO_M + POTRJENO_Z) / KAPACITET' +
        'A_L)) ) '
      '            AS PROSTO,'
      '            DATUM'
      '          FROM '
      '            INVERTI '
      '          WHERE PROSTOR_ID = 0'
      '            AND DATUM >= :DatumOd'
      '            AND DATUM <= :DatumDo '
      '          ) TI1'
      '          /* end TI1 **************/'
      '          INNER JOIN'
      
        '          (/* SO - proste kapacitete po sobah ******************' +
        '******************/'
      '          SELECT '
      '            OBRAT_ID, '
      '            TIP_PROSTOR_ID, '
      '            COUNT(PROSTOR_ID) AS PROSTO '
      '          FROM '
      '            (/* SO1 *******************/'
      '            SELECT '
      '              I.OBRAT_ID, '
      '              I.TIP_PROSTOR_ID, '
      '              I.PROSTOR_ID'
      '            FROM '
      '              INVERTI I'
      '           /*   LEFT OUTER JOIN BLOKIRANE_SOBE BS'
      '                ON BS.OBRAT_ID = I.OBRAT_ID'
      '                  AND BS.TIP_PROSTOR_ID =  I.TIP_PROSTOR_ID'
      '                  AND BS.PROSTOR_ID = I.PROSTOR_ID'
      '                  AND BS.VRSTA_PROSTORA = 0'
      
        '                  AND I.DATUM BETWEEN BS.DATUM_ZAC AND BS.DATUM_' +
        'KON'
      
        '                  AND ( (BS.OBLIKA=0 AND BS.DATUM_ZAC >= TRUNC(S' +
        'YSDATE)) OR (BS.OBLIKA=1) )  */'
      '            WHERE I.DATUM BETWEEN :DatumOd AND :DatumDo'
      '              AND I.PROSTOR_ID > 0'
      '           /*   AND BS.BLOKIRANA_AI IS NULL  */'
      '            GROUP BY '
      '              I.OBRAT_ID,'
      '              I.TIP_PROSTOR_ID, '
      '              I.PROSTOR_ID'
      
        '            HAVING MAX(I.ZASEDENO) + MAX(I.REZERVIRANO) + MAX(I.' +
        'POTRJENO) = 0'
      '            )'
      '            /* end SO1 *******************/'
      '          GROUP BY '
      '            OBRAT_ID,'
      '            TIP_PROSTOR_ID'
      '          ) SO'
      
        '          /* end SO - proste kapacitete po sobah ***************' +
        '*********************/'
      '            ON SO.OBRAT_ID = TI1.OBRAT_ID '
      '              AND SO.TIP_PROSTOR_ID = TI1.TIP_PROSTOR_ID '
      '          LEFT OUTER JOIN'
      '          (/* Z1 **********************/  '
      '          SELECT '
      '            OBRAT_ID, '
      '            DATUM, '
      '            TIP_PROSTOR_ID, '
      
        '            SUM(DECODE(SIGN(DAN.DATUM - TRUNC(SYSDATE) - OPCIJA ' +
        '+ 1), 1, STEVILO, 0)) AS KOLIKO_S '
      '          FROM '
      '            (/* DAN ******************/'
      '            SELECT '
      '              :DatumOd + I AS DATUM'
      '            FROM ENUM '
      '            WHERE I < :StNocitev'
      '            ) DAN'
      '            /* end DAN ******************/            '
      '            INNER JOIN ZAKUP '
      
        '              ON DAN.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATU' +
        'M_DO - 1 '
      '          WHERE DATUM_DO >= :DatumOd'
      '            AND DATUM_OD <= :DatumDo '
      '            AND COALESCE(ZAKUP.PROSTOR_ID, 0) = 0 '
      '          GROUP BY '
      '            OBRAT_ID, '
      '            DATUM, '
      '            TIP_PROSTOR_ID'
      '          ) Z1'
      '          /* end Z1 **********************/'
      '            ON Z1.OBRAT_ID = TI1.OBRAT_ID '
      '              AND Z1.TIP_PROSTOR_ID = TI1.TIP_PROSTOR_ID '
      '              AND Z1.DATUM = TI1.DATUM'
      '          LEFT OUTER JOIN                '
      '          (/* R1 *****************************/   '
      '          SELECT '
      '            DAN.DATUM, '
      '            REZERV_DOLOCILA.OBRAT_ID AS OBRAT_ID, '
      '            REZERV_DOLOCILA.TIP_PROSTORA AS TIP_PROSTOR_ID, '
      '            SUM(REZERV_DOLOCILA.KOLIKO_SOB) AS KOLIKO_S '
      '          FROM '
      '            REZERVACIJA '
      '            INNER JOIN REZERV_DOLOCILA '
      
        '              ON REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.RE' +
        'ZERVACIJA_ID'
      '            INNER JOIN '
      '            (/* DAN **************/'
      '            SELECT '
      '              :DatumOd + I AS DATUM'
      '            FROM ENUM '
      '            WHERE I < :StNocitev'
      '            ) DAN            '
      '            /* end DAN **************/'
      
        '              ON DAN.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND' +
        ' REZERV_DOLOCILA.DATUM_KON - 1'
      
        '          WHERE REZERVACIJA.POGODBA_ID = (SELECT DISTINCT ZAKUP.' +
        'POGODBA_ID FROM ZAKUP WHERE ZAKUP.POGODBA_ID = REZERVACIJA.POGOD' +
        'BA_ID AND REZERV_DOLOCILA.DATUM_ZAC BETWEEN DATUM_OD AND DATUM_D' +
        'O) '
      '            AND REZERV_DOLOCILA.DATUM_KON >= :DatumOd'
      '            AND REZERV_DOLOCILA.DATUM_ZAC <= :DatumDo'
      '            AND COALESCE(REZERV_DOLOCILA.STATUS, '#39' '#39') <> '#39'S'#39' '
      '          GROUP BY '
      '            DAN.DATUM, '
      '            REZERV_DOLOCILA.OBRAT_ID, '
      '            REZERV_DOLOCILA.TIP_PROSTORA '
      '          ) R1'
      '          /* end R1 *****************************/ '
      '            ON R1.OBRAT_ID = TI1.OBRAT_ID '
      '              AND R1.TIP_PROSTOR_ID = TI1.TIP_PROSTOR_ID '
      '              AND R1.DATUM = TI1.DATUM'
      '        ) P1'
      '        /* end P1 **********************/'
      '      WHERE PROSTIH > 0'
      '      GROUP BY'
      '        OBRAT_ID, '
      '        TIP_PROSTOR_ID'
      '      ) P'
      
        '      /* end P - proste kapacitete *****************************' +
        '**/'
      '      ON P.OBRAT_ID = CENIK.OBRAT_ID'
      '        AND P.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID'
      '    LEFT OUTER JOIN STORITEV_NAZIVI NAZIVI_TP'
      '      ON NAZIVI_TP.JEZIKOVNA_SKUPINA = 2'
      '       AND NAZIVI_TP.VRSTA_STORITVE = 95'
      '       AND NAZIVI_TP.STORITEV_ID = TIP_PROSTOR.TIP_PROSTOR_ID'
      
        '       AND (NAZIVI_TP.FIRMA = 0 OR NAZIVI_TP.FIRMA = STR_MESTO.F' +
        'IRMA)'
      '    INNER JOIN HOTEL_STRM_KAT HSK'
      '      ON HSK.KATEGORIJA_ID = TIP_PROSTOR.KATEGORIJA_ID'
      '        AND HSK.STR_MESTO_ID = CENIK.OBRAT_ID'
      '        AND HSK.HOTEL_ID IN (:HOTEL_ID_replace)'
      '    INNER JOIN HOTELI H'
      '      ON H.HOTEL_ID = HSK.HOTEL_ID'
      '        AND H.DESTINACIJA_ID IN (:DESTINACIJA_ID_replace)'
      '    INNER JOIN DESTINACIJE D'
      '      ON D.DESTINACIJA_ID = H.DESTINACIJA_ID'
      
        '  WHERE :StNocitev BETWEEN CENIK_SEST.KOLICINA AND CASE WHEN CEN' +
        'IK_SEST.KOLICINA = 1 THEN 255 ELSE CENIK_SEST.KOLICINA END'
      '    AND P.PROSTIH > 0'
      
        '    AND (COALESCE(S.SERVICE,'#39'--'#39') IN (:POSTREZBA_replace) OR '#39'-1' +
        #39' IN (:POSTREZBA_replace))'
      '  GROUP BY'
      '    CENIK.OBRAT_ID,'
      '    SUBSTR(D.NAZIV,1,3),'
      '    STR_MESTO.FIRMA,'
      '    H.NAZIV,'
      '    CENIK.POGODBA_ID,'
      '    COALESCE(POGODBA.POG_PARTNER_ID, 0),'
      '    STORITEV.VRSTA_STORITVE,'
      '    STORITEV.STORITEV_ID,'
      
        '    DECODE(SIGN(999000 - CENIK.POGODBA_ID),1,TO_CHAR(CENIK.POGOD' +
        'BA_ID)||'#39'-'#39'||POGODBA.KON_OSEBA,VCE.NAZIV),'
      '    VCE.TIP_GOST_ID, VCE.TIP_PROGRAM_ID, VCE.TIP_PK_ID,'
      '    COALESCE(NAZIVI_STOR.NAZIV, STORITEV.NAZIV),'
      '    CENIK_SEST.KOLICINA,'
      '    STORITEV.CENA_NA_SOBO,'
      '    STORITEV.ODBITEK_DAN,'
      '    STORITEV.OBLIKA_PAKETA,'
      '    TIP_PROSTOR.STORITEV_ID_DPL,'
      '    TIP_PROSTOR.TIP_PROSTOR_ID,'
      '    COALESCE(NAZIVI_TP.NAZIV, TIP_PROSTOR.NAZIV),'
      '    TIP_PROSTOR.KATEGORIJA_ID,'
      '    TIP_PROSTOR.SKUPINA_ID,'
      '    TIP_PROSTOR.LEGA_ID,'
      '    COALESCE(S.SERVICE,'#39'--'#39'),'
      '    COALESCE(S.OBROKI,'#39'000'#39'),'
      '    HSK.HOTEL_ID,'
      '    P.PROSTIH,'
      '    STORITEV.CENA_SU,'
      '    TIP_PROSTOR.ST_LEZISC,'
      '    TIP_PROSTOR.ST_POM_LEZISC')
    Left = 898
    Top = 442
    ParamData = <
      item
        DataType = ftDateTime
        Name = 'DatumOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'StNocitev'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'StNocitev'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'MEJNI_CENIK_ID'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'StNocitev'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'MEJNI_CENIK_ID'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'StNocitev'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'MEJNI_CENIK_ID'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'MEJNI_CENIK_ID'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'MEJNI_CENIK_ID'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'MAX_POG_CENIK'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'MAX_POG_CENIK'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'VRSTA_CENIKA_replace'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'PONUDBA'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'PONUDBA'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumDo'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftString
        Name = 'SKUPINA_ID_replace'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumDo'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumDo'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'StNocitev'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumDo'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'StNocitev'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumDo'
        ParamType = ptUnknown
      end
      item
        DataType = ftString
        Name = 'HOTEL_ID_replace'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'DESTINACIJA_ID_replace'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'StNocitev'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'POSTREZBA_replace'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'POSTREZBA_replace'
        ParamType = ptUnknown
      end>
  end
  object tblPonudbe: TClientDataSet
    Aggregates = <>
    FieldDefs = <>
    IndexDefs = <>
    Params = <>
    StoreDefs = True
    OnCalcFields = tblPonudbeCalcFields
    Left = 708
    Top = 442
    object tblPonudbeDEST: TStringField
      DisplayLabel = 'Dest.'
      FieldName = 'DEST'
      Size = 3
    end
    object tblPonudbeNAZIV_OBRAT: TStringField
      DisplayLabel = 'Hotel'
      DisplayWidth = 25
      FieldName = 'NAZIV_OBRAT'
      Size = 50
    end
    object tblPonudbeCENIK_OPIS: TStringField
      DisplayLabel = 'Cenik'
      DisplayWidth = 40
      FieldName = 'CENIK_OPIS'
      Size = 71
    end
    object tblPonudbeSTORITEV_ID: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Storitev'
      DisplayWidth = 10
      FieldName = 'STORITEV_ID'
    end
    object tblPonudbeNAZIV_STORITVE: TStringField
      DisplayLabel = 'Naziv storitve'
      DisplayWidth = 30
      FieldName = 'NAZIV_STORITVE'
      Size = 40
    end
    object tblPonudbeSERVICE: TStringField
      DisplayLabel = 'Service'
      DisplayWidth = 2
      FieldName = 'SERVICE'
      Size = 2
    end
    object tblPonudbeCENA: TFloatField
      DisplayLabel = 'Cena/dan'
      DisplayWidth = 14
      FieldName = 'CENA'
      DisplayFormat = '##,###,##0.00'
    end
    object tblPonudbeCENA_IZ_CENIKA: TFloatField
      DisplayLabel = 'Cena paketa'
      DisplayWidth = 14
      FieldName = 'CENA_IZ_CENIKA'
      DisplayFormat = '##,###,##0.00'
    end
    object tblPonudbeVrednost: TFloatField
      DisplayWidth = 14
      FieldKind = fkCalculated
      FieldName = 'Vrednost'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object tblPonudbeNATIV_TIP_PROSTORA: TStringField
      DisplayLabel = 'Tip prostora'
      DisplayWidth = 20
      FieldName = 'NATIV_TIP_PROSTORA'
      Size = 40
    end
    object tblPonudbePROSTIH: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Prosto'
      DisplayWidth = 10
      FieldName = 'PROSTIH'
    end
    object tblPonudbeMIN_OSEB: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Min_oseb'
      DisplayWidth = 10
      FieldName = 'MIN_OSEB'
    end
    object tblPonudbeMAX_OSEB: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Max_oseb'
      DisplayWidth = 10
      FieldName = 'MAX_OSEB'
    end
    object tblPonudbeOBRAT_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'OBRAT_ID'
      Visible = False
    end
    object tblPonudbePOGODBA_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'POGODBA_ID'
      Visible = False
    end
    object tblPonudbePARTNER_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'PARTNER_ID'
      Visible = False
    end
    object tblPonudbeVRSTA_STORITVE: TFloatField
      DisplayWidth = 10
      FieldName = 'VRSTA_STORITVE'
      Visible = False
    end
    object tblPonudbeTIP_PROSTOR_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'TIP_PROSTOR_ID'
      Visible = False
    end
    object tblPonudbeCENIK_AI: TFloatField
      DisplayWidth = 10
      FieldName = 'CENIK_AI'
      Visible = False
    end
    object tblPonudbeCENA_NA_SOBO: TFloatField
      DisplayWidth = 10
      FieldName = 'CENA_NA_SOBO'
      Visible = False
    end
    object tblPonudbeKATEGORIJA_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'KATEGORIJA_ID'
      Visible = False
    end
    object tblPonudbeSKUPINA_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'SKUPINA_ID'
      Visible = False
    end
    object tblPonudbeLEGA_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'LEGA_ID'
      Visible = False
    end
    object tblPonudbeOBROKI: TStringField
      DisplayWidth = 120
      FieldName = 'OBROKI'
      Visible = False
      Size = 120
    end
    object tblPonudbeHOTEL_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'HOTEL_ID'
      Visible = False
    end
    object tblPonudbeTIP_GOST_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'TIP_GOST_ID'
      Visible = False
    end
    object tblPonudbeTIP_PROGRAM_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'TIP_PROGRAM_ID'
      Visible = False
    end
    object tblPonudbeTIP_PK_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'TIP_PK_ID'
      Visible = False
    end
    object tblPonudbeKOL_PAKET: TFloatField
      DisplayWidth = 10
      FieldName = 'KOL_PAKET'
    end
    object tblPonudbeVELJA_DO: TDateTimeField
      DisplayLabel = 'Do'
      DisplayWidth = 11
      FieldName = 'VELJA_DO'
      DisplayFormat = 'dd.mm.yyyy'
    end
    object tblPonudbeVELJA_OD: TDateTimeField
      DisplayLabel = 'Cenik od'
      DisplayWidth = 11
      FieldName = 'VELJA_OD'
      DisplayFormat = 'dd.mm.yyyy'
    end
  end
  object dssubgost: TDataSource
    DataSet = sqlSubGost
    Left = 1194
    Top = 302
  end
  object sqldestinacije: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select distinct D.DESTINACIJA_ID, D.NAZIV, 0.0 as I'
      ' from DESTINACIJE D, STR_MESTO SM'
      'where SM.STR_MESTO_ID between D.STRM_ID_OD and D.STRM_ID_DO'
      '  and SM.TIP_STR_MESTO = 14'
      '  and coalesce(SM.V_UPORABI,0)<>2'
      'order by D.DESTINACIJA_ID')
    Left = 234
    Top = 436
    object sqldestinacijeDESTINACIJA_ID: TFloatField
      FieldName = 'DESTINACIJA_ID'

    end
    object sqldestinacijeNAZIV: TStringField
      FieldName = 'NAZIV'

      Size = 50
    end
    object sqldestinacijeI: TFloatField
      FieldName = 'I'
    end
  end
  object dsdest: TDataSource
    DataSet = tbldestinacije
    Left = 172
    Top = 436
  end
  object pdestinacije: TDataSetProvider
    DataSet = sqldestinacije
    Left = 114
    Top = 436
  end
  object photeli: TDataSetProvider
    DataSet = sqlHoteli
    Constraints = False
    Exported = False
    Left = 112
    Top = 494
  end
  object dshoteli: TDataSource
    DataSet = tblhoteli
    Left = 168
    Top = 490
  end
  object pskupine: TDataSetProvider
    DataSet = sqlSkupine
    Left = 108
    Top = 536
  end
  object dsskupine: TDataSource
    DataSet = tblskupine
    Left = 166
    Top = 540
  end
  object cxStyleRepository1: TcxStyleRepository
    Left = 582
    Top = 122
    PixelsPerInch = 96
    object cxStyle1: TcxStyle
      AssignedValues = [svColor, svFont, svTextColor]
      Color = clMoneyGreen
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      TextColor = clBlack
    end
    object cxStyle2: TcxStyle
      AssignedValues = [svColor]
      Color = 14671839
    end
    object cxStyle3: TcxStyle
      AssignedValues = [svColor]
      Color = clBtnHighlight
    end
    object cxStyle4: TcxStyle
      AssignedValues = [svFont]
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = []
    end
  end
  object dxBarManager1: TdxBarManager
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = []
    Categories.Strings = (
      'Default')
    Categories.ItemsVisibles = (
      2)
    Categories.Visibles = (
      False)
    PopupMenuLinks = <>
    Style = bmsOffice11
    UseSystemFont = True
    Left = 1108
    Top = 8
    DockControlHeights = (
      0
      0
      52
      0)
    object dxBarManager1Bar1: TdxBar
      AllowClose = False
      AllowCustomizing = False
      AllowQuickCustomizing = False
      BorderStyle = bbsNone
      Caption = 'ZAPRI'
      CaptionButtons = <>
      DockedDockingStyle = dsTop
      DockedLeft = 1003
      DockedTop = 0
      DockingStyle = dsTop
      FloatLeft = 873
      FloatTop = 157
      FloatClientWidth = 51
      FloatClientHeight = 52
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxButtonDummy'
        end
        item
          BeginGroup = True
          Visible = True
          ItemName = 'btnzapri'
        end>
      OneOnRow = False
      Row = 0
      UseOwnFont = False
      Visible = True
      WholeRow = False
    end
    object dxBarManager1Bar2: TdxBar
      AllowClose = False
      AllowCustomizing = False
      AllowQuickCustomizing = False
      BorderStyle = bbsNone
      Caption = 'OBDOBJE'
      CaptionButtons = <>
      DockedDockingStyle = dsTop
      DockedLeft = 0
      DockedTop = 0
      DockingStyle = dsTop
      FloatLeft = 418
      FloatTop = 172
      FloatClientWidth = 162
      FloatClientHeight = 40
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ItemLinks = <
        item
          Visible = True
          ItemName = 'edDatumOd'
        end
        item
          BeginGroup = True
          UserDefine = [udWidth]
          UserWidth = 40
          Visible = True
          ItemName = 'edDni'
        end
        item
          BeginGroup = True
          Visible = True
          ItemName = 'edDatumDo'
        end
        item
          BeginGroup = True
          UserDefine = [udWidth]
          UserWidth = 53
          Visible = True
          ItemName = 'edOseb'
        end
        item
          BeginGroup = True
          Visible = True
          ItemName = 'dxTEL'
        end
        item
          Visible = True
          ItemName = 'dxStTel'
        end
        item
          Visible = True
          ItemName = 'dxTel_LOG'
        end
        item
          BeginGroup = True
          Visible = True
          ItemName = 'dxBarLargeButton1'
        end
        item
          Visible = True
          ItemName = 'dxBarLargeButton2'
        end
        item
          Visible = True
          ItemName = 'dxInfoBON'
        end>
      OneOnRow = False
      Row = 0
      UseOwnFont = True
      Visible = True
      WholeRow = False
    end
    object edDatumOd: TcxBarEditItem
      Caption = 'Od datuma'
      Category = 0
      Description = 'Od datuma'
      Hint = 'Od datuma'
      Visible = ivAlways
      OnExit = edDatumOdExit
      ShowCaption = True
      Width = 100
      PropertiesClassName = 'TcxDateEditProperties'
      Properties.AutoSelect = False
      Properties.DateButtons = [btnClear, btnNow, btnToday]
      Properties.InputKind = ikMask
      Properties.SaveTime = False
      Properties.ShowTime = False
      Properties.WeekNumbers = True
    end
    object edDni: TcxBarEditItem
      Caption = #352't. dni'
      Category = 0
      Hint = #352't. dni'
      Visible = ivAlways
      OnCurChange = edDniCurChange
      OnExit = edDniExit
      ShowCaption = True
      Width = 100
      PropertiesClassName = 'TcxComboBoxProperties'
      Properties.ImmediateDropDownWhenKeyPressed = False
      Properties.Items.Strings = (
        '1'
        '2'
        '3'
        '4'
        '5'
        '6'
        '7'
        '8'
        '9'
        '10'
        '11'
        '12'
        '13'
        '14'
        '15'
        '16'
        '17'
        '18'
        '19'
        '20'
        '21')
      Properties.MaxLength = 2
      InternalEditValue = 1
    end
    object edDatumDo: TcxBarEditItem
      Caption = 'Do datuma'
      Category = 0
      Description = 'Do datuma'
      Hint = 'Do datuma'
      Visible = ivAlways
      OnExit = edDatumOdExit
      ShowCaption = True
      Width = 100
      PropertiesClassName = 'TcxDateEditProperties'
      Properties.AutoSelect = False
      Properties.DateButtons = [btnClear, btnNow, btnToday]
      Properties.InputKind = ikMask
      Properties.SaveTime = False
      Properties.ShowTime = False
      Properties.WeekNumbers = True
    end
    object edOseb: TdxBarSpinEdit
      Caption = #352't. oseb'
      Category = 0
      Hint = #352't. oseb'
      Visible = ivAlways
      OnCurChange = edOsebChange
      OnExit = edOsebExit
      ShowCaption = True
      Width = 100
      MaxLength = 2
      MaxValue = 10.000000000000000000
      MinValue = 1.000000000000000000
      PrefixPlace = ppStart
      Value = 1.000000000000000000
    end
    object dxTEL: TdxBarLargeButton
      Caption = 'TEL'
      Category = 0
      Hint = 'Preberi telefonsko '#353'tevilko'
      Visible = ivAlways
      LargeGlyph.Data = {
        36040000424D3604000000000000360000002800000010000000100000000100
        2000000000000004000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        000000000000000000000000000000000000000000000000000000000000734A
        34D79F7255FFAA7A5AFFA67758FFA47556FFA17054FF9B6C53FF9A6851FF9767
        51FF93624EFF91614EFF8F5F4CFF835344FF331B188C0000000000000000B488
        5FFFCFAE8FFFCFB191FFCCAD8EFFCBAC8CFFC9A98AFFC5A586FFC4A485FFC1A1
        81FFC09E7FFFBE9D7EFFBC9B7BFFB38F71FF764C3FF80000000000000000BA8E
        67FFD5B798FFC89D74FFC4986FFFC3966CFFC09268FFBF8F66FFBB8B62FFB988
        5FFFB7865DFFB48259FFB28159FFB79376FF7C5243F80000000000000000BF93
        6BFFD7BA9DFFCCA17AFFE0BA97FFC8A17DFFC29974FFC09670FFBD9169FFB88C
        64FFB1845DFFAA7C57FFB88C67FFB69172FF654136D40000000000000000BF98
        72FDE7CEB6FFE6C19FFFF3D9C0FFFFFDFBFFFFFFFFFFFFFFFFFFFFFFFFFFFEFE
        FEFFF0DECEFFB2865FFFDEB48DFFD6AC84FF6E3E33D000000000010000017F59
        3BCAD6BEA5FFEBD1B8FFF5DBC3FFFEF8F2FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFEBD5C3FFBB8F67FFE1C1A0FFB89B7BFF391C187B0000000000000000150F
        0A1EB99879F7E7D0B8FFF3DAC3FFFDF0E4FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFDEC3ACFFC79E78FFD6B99CFF9F7757EE0000000000000000000000000000
        0000755C45A6D4BBA1FFF3DDC9FFFDE9D8FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFD1B398FFDABDA0FFC3A98BFF6A523EB400000000000000003C2B1A5C947E
        65E4A08D78E7CCB399FEEFD7C1FFC6AC93FFB39479FFB09073FFAD8C6FFFAB89
        6CFFAB8667FFE1C7ACFFC6AA8BFD7D6856D06B5441CE1B100D5CC6A380FFBD9F
        82FFBC9D84FFBF9F85FFE6D1BEFFECCBADFFEAC9AAFFE9C7A7FFE9C5A5FFE7C2
        A1FFE5C09DFFDBC4ABFFA68168FF937561FF8E6F5DFF805448FFCCAE8CFFE0CE
        BCFFD9C0A9FFD3B192FFB68963FFE2BD9BFFB2855EFFB0835EFFAE805BFFB07F
        59FFDCB38EFFAC7851FFAE8362FFBF9F81FFC5AE94FF8A6253FFCCAD8BFFE1CF
        BEFFD8BDA4FFD5BAA0FFB58D6DFFDDC0A5FFB78F70FFD5BBA0FFD3B69CFFB38A
        6BFFD3B394FFA67758FFBC9775FFBA9472FFC7B098FF896152FFAC8964E3DEC5
        A9FFF0DCCAFFF0DCCAFFEFDBC8FFEFDBC8FFEED9C5FFEDD7C3FFECD6C0FFEAD3
        BDFFE9D1BAFFE6CEB7FFE5CCB4FFE2C9AFFFB8997DFF694439EE0B0805109D7D
        59D1B89772EDB99672EDB79572EDB69470EDB28F6DEDAD8966EDA88462EDA27D
        5CED9B7656ED956E52ED8C664FED855E49ED684234D308040317000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000}
      OnClick = dxTELClick
      AutoGrayScale = False
    end
    object dxStTel: TdxBarEdit
      Category = 0
      Visible = ivAlways
      OnExit = dxStTelExit
      Width = 120
    end
    object dxTel_LOG: TdxBarLargeButton
      Caption = 'LOG'
      Category = 0
      Hint = 'LOG'
      Visible = ivAlways
      LargeGlyph.Data = {
        36040000424D3604000000000000360000002800000010000000100000000100
        2000000000000004000000000000000000000000000000000000000000000000
        000000000000000000030C0C0C30414141DF606060F4686868F7686868F92020
        205E17171743666666F2686868F7606060F4414141DF0C0C0C3000000000734A
        34D79F7255FF956D52FF5B544FFF8E8B8AFFA9A6A4FFAEAEAEFF979797FF7171
        71FF787878FF979797FFAEAEAEFFA7A4A3FF878686F8414141D700000000B488
        5FFFCFAE8FFF8C7B68FF6D6B69FFD3D3CEFF736A61FF444342FF464646FF5151
        51FF515151FF464646FF434342FF6D635BFFC4C4C4FF616161EF00000000BA8E
        67FFD5B798FF776350FF848381FFD3D3CEFFBC8F67FF454341FFBDBDBDFFCECE
        CEFFC2C2C2FFADADADFF444240FFB39074FFC4C4C4FF7E7E7EF700000000BF93
        6BFFD7BA9DFF9D7F64FF797775FFD3D3CEFF766B60FF4C4C4BFF656565FF9292
        92FF797979FF656565FF4C4C4BFF73685FFFC4C4C4FF6C6C6CF000000000BF98
        72FDE7CEB6FFE2BE9CFF998D81FF919191FFE8E8E8FFDDDDDDFFC1C1C1FF9191
        91FF97938FFFD8D7D6FFDDDDDDFFC4C4C4FF919191FF2929298A010000017F59
        3BCAD6BEA5FFEBD1B8FFEDD4BDFFBAB7B4FF8D8D8DFF9E9E9EFF8B8B8BFFDFDF
        DFFFDFCBBBFF847F79FF9E9E9EFF888684FF503F3EB80303030B00000000150F
        0A1EB99879F7E7D0B8FFF3DAC3FFFDF0E4FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFDEC3ACFFC79E78FFD6B99CFF9F7757EE0000000000000000000000000000
        0000755C45A6D4BBA1FFF3DDC9FFFDE9D8FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFD1B398FFDABDA0FFC3A98BFF6A523EB400000000000000003C2B1A5C947E
        65E4A08D78E7CCB399FEEFD7C1FFC6AC93FFB39479FFB09073FFAD8C6FFFAB89
        6CFFAB8667FFE1C7ACFFC6AA8BFD7D6856D06B5441CE1B100D5CC6A380FFBD9F
        82FFBC9D84FFBF9F85FFE6D1BEFFECCBADFFEAC9AAFFE9C7A7FFE9C5A5FFE7C2
        A1FFE5C09DFFDBC4ABFFA68168FF937561FF8E6F5DFF805448FFCCAE8CFFE0CE
        BCFFD9C0A9FFD3B192FFB68963FFE2BD9BFFB2855EFFB0835EFFAE805BFFB07F
        59FFDCB38EFFAC7851FFAE8362FFBF9F81FFC5AE94FF8A6253FFCCAD8BFFE1CF
        BEFFD8BDA4FFD5BAA0FFB58D6DFFDDC0A5FFB78F70FFD5BBA0FFD3B69CFFB38A
        6BFFD3B394FFA67758FFBC9775FFBA9472FFC7B098FF896152FFAC8964E3DEC5
        A9FFF0DCCAFFF0DCCAFFEFDBC8FFEFDBC8FFEED9C5FFEDD7C3FFECD6C0FFEAD3
        BDFFE9D1BAFFE6CEB7FFE5CCB4FFE2C9AFFFB8997DFF694439EE0B0805109D7D
        59D1B89772EDB99672EDB79572EDB69470EDB28F6DEDAD8966EDA88462EDA27D
        5CED9B7656ED956E52ED8C664FED855E49ED684234D308040317000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000}
      OnClick = dxTel_LOGClick
    end
    object dxBarLargeButton1: TdxBarLargeButton
      Caption = 'Gosti v hotelu'
      Category = 0
      Hint = 'Seznam gostov v hotelu'
      Visible = ivAlways
      LargeGlyph.Data = {
        36050000424D3605000000000000360400002800000010000000100000000100
        08000000000000010000120B0000120B0000000100000000000000000000FFFF
        FF00FF00FF005E2A0E00763E16008E561A00A2662200DA8A2A00B67A3200EAC2
        9200F6DABA00DE923200D28E3200E29E4200EABA7A00CE8E3200E2A24600E6C2
        8E00FAEAD200DAA24A00E6AE5200928A5E007E764200464E1A007A8E7A00166E
        1A000E5212001A7A22001E862A001EAA460032AA520036B25A00F2FEF60012C6
        52001AD65E001ED6620036CE6E0086EAAA0022DA6A0032DE76002ADA72004ED6
        860062DE960086EEB200DEFAEA0042E68A0096E6BA00A2F2C60056EE9E005EA6
        A6000A6E760066A6AE00166A82000A668A00126A96002A7EB2003286BA005272
        86001E6EA2002A7AAE004692CA005AA2DA005AA6E20046769E00426E92001A56
        8A0032628E006AB6FA0066AAE60076BEFE007EC2FE0086C6FE009ACEFE00A2D2
        FE007292AE00164A7E00326292004A7AAA007E9AB600365A8200123E7200224A
        7A000A326600122E5A001A3666000A265A000A1E4E00666A7600222232000000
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
        000000000000000000000000000000000000000000000000000002020202021A
        1A1A1A1A1A1A1A1A1A1A02020202021927272728252623222119020202020219
        1F2D2D2B202D27281D1902020202021B1B29302C202F2D241B1B030303030303
        171E2E2020202A1E1C02040C0B070709071633484349313202020508100D0E20
        0D0F3443453E350202020606131412200A15384647463B35020202060F112020
        20183C47474737360202020258574A404E39384748473B36020202025656423F
        4F563644473D36020202020256543F4D4D53413A3A3A3A020202020255514D4D
        4D545502020202020202020252514D4D4D4B520202020202020202025050424D
        4C5002020202020202020202024B4B4B4B4B0202020202020202}
      OnClick = dxBarLargeButton1Click
    end
    object dxBarLargeButton2: TdxBarLargeButton
      Caption = 'Zasedenost'
      Category = 0
      Hint = 'Zasedenost'
      Visible = ivAlways
      LargeGlyph.Data = {
        36040000424D3604000000000000360000002800000010000000100000000100
        2000000000000004000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000001020302090F1A000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        000001020406124268AD22679DFF09304E870000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000103
        04061D4A70AD558DBCFF89B5DDFF185F97FF0000000000000000000000000000
        0000000000000000000000000000000000000000000000000000020304062952
        78AD6497C5FF9DC1E4FF6699C7FF1D5D91EB0000000000000000000000000000
        00000201010280675297BF9676E3D1A47EFDCE9F7AFDB78B6AE48D8078DE75A2
        CCFFABCBE8FF76A4CEFF2C679BEB061019270000000000000000000000000201
        0102A98B71C0E8C9AEFFF5E1CDFFF7E5D3FFF7E5D1FFF3DDC8FFDFBA9CFFC7A8
        91FF86AED5FF3C73A7EB09121B27000000000000000000000000000000008973
        6097EDD0B7FFF8E8D9FFF5DEC8FFF3D8BDFFF3D6BBFFF4DBC2FFF7E4D2FFDFBB
        9DFF988F8DF70B141D270000000000000000000000000000000000000000D2B2
        96E3F7E7D7FFF6E1CCFFF4DBC2FFF4DAC0FFF3D8BDFFF3D7BBFFF4DBC2FFF3DE
        C9FFBA906FE7000000000000000000000000000000000000000000000000EECC
        FDFDF9ECDFFFF5DFC8FFF5DDC6FFF4DCC3FFF4DAC1FFF3D9BEFFF3D7BDFFF8E6
        D3FFD1A47EFD000000000000000000000000000000000000000000000000F2D1
        B3FDF9EDE1FFF6E1CCFFF5DFC9FFF5DEC7FFF4DCC4FFF4DBC2FFF4DAC0FFF8E7
        D6FFD5A985FD000000000000000000000000000000000000000000000000DCBF
        A5E3F9EBDEFFF7E7D6FFF6E1CCFFF5E0CAFFF5DEC8FFF5DDC5FFF6E1CBFFF5E2
        D0FFC39D7DE30000000000000000000000000000000000000000000000009482
        7097F8E2CCFFFAEEE3FFF7E7D6FFF6E2CEFFF6E1CBFFF6E3D0FFF9EADDFFECCF
        B5FF846C57970000000000000000000000000000000000000000000000000202
        0202BCA58FC0F9E2CDFFFAECDEFFF9EEE2FFF9EDE2FFF8E9DAFFF0D5BDFFAE91
        78C0020101020000000000000000000000000000000000000000000000000000
        00000202020294827197DEC1A6E3F4D4B7FDF2D1B3FDD7B89CE38D7865970202
        0102000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000}
      OnClick = dxBarLargeButton2Click
      AutoGrayScale = False
    end
    object dxInfoBON: TdxBarLargeButton
      Caption = 'Info BON'
      Category = 0
      Hint = 'Info BON'
      Visible = ivAlways
      LargeGlyph.Data = {
        36050000424D3605000000000000360400002800000010000000100000000100
        080000000000000100000000000000000000000100000000000000000000FFFF
        FF00FF00FF008ACFFF008BD0FF00A6DBFF00D5EEFF0070C0FE007AC5FF007AC6
        FF0082CAFF0084CBFE0065B8FE0066B9FE0065B8FD0066B9FD0070BFFE007FC4
        FB0046A5FD004BA8FD004CA8FD004FA7F80050A7F80053ADFE0053ADFD0053AE
        FD005CB2FE005CB2FD00449FF700377CD9003C80DB006CA2E8006CA2E70070A5
        E9006EA1E800406ED50011298900132B8B00152E8F00183092001C3597002A44
        AB002D48B000304BB500344FB9003752BD00334BAB003D59C600435CC1000000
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
        0000000000000000000000000000000000000000000000000000020202020202
        2524020202020202020202020202020225122502020202020202020202020202
        2612122602020202020202020202020227121212270202020202020228282828
        28121212122828280202022E1D1C12121212121212121C1D28022E1E13131413
        2F23232F141414131E282E1618181818182F2F17171818191528291A1B1A1A1A
        1A2F2F1A1B1A1B1A1B292A0D0D0D0D0F2F2F2F0D0D0C0E0C0D2A2B1010071010
        18232F1010101010072B2C08090808080809080909080808082C2D0B050A0A0A
        222F2F0B0B0B0A0511302F1F06050303222F2F0303040506202F022F21060101
        01010101010106212F0202022F2F2F2F2F2F2F2F2F2F2F2F0202}
      OnClick = dxInfoBonClick
      AutoGrayScale = False
    end
    object dxButtonDummy: TdxBarLargeButton
      Category = 0
      Enabled = False
      Visible = ivAlways
    end
    object btnzapri: TdxBarLargeButton
      Align = iaRight
      Caption = 'ZAPRI'
      Category = 0
      Hint = 'ZAPRI'
      Visible = ivAlways
      LargeGlyph.Data = {
        36080000424D3608000000000000360400002800000020000000200000000100
        08000000000000040000120B0000120B0000000100000000000000000000FFFF
        FF00FF00FF00F2F6F200CED2D20096B2FE007292FA008AA6FA00567AFA00869E
        F20092AAFA004266F6004E72FA004E6EEE006282FA003E5AE200526EEE006E82
        E6007E92EE00364EDE00425AE2005E72E200667AE6002236CA002E42CE007282
        E6004252D2005662D2001A26BA001E2AC2002A36BA003A46C2004652CA00363E
        BE0002029A003636CA00EAEAEA00DEDEDE00CECECE00AAAAAA00000000000000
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
        0000000000000000000000000000000000000000000000000000020202020202
        0202020202020202020202020202020202020202020202020202020202020202
        0202020202222222222222222222220202020202020202020202020202020202
        02020222221C17130F0B0B0F13171C2222020202020202020202020202020202
        022222170F0B0B0B0B0B0B0B0B0B0B0F17222202020202020202020202020202
        221D0F0B0B0B0B0B0B0B0B0B0B0B0B0B0B0F1D22020202020202020202020222
        170B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B17220202020202020202022217
        0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B172202020202020202221D0B
        0B0B0F23230F0B0B0B0B0B0B0B0B0F23230F0B0B0B1D22020202020202220F0B
        0B0F230303230F0B0B0B0B0B0B0F230303230F0B0B0F22020202020222170B0B
        0B2303030303230F0B0B0B0B0F2303030303230B0B0B172202020202220F0B0B
        0B232724242403230F0B0B0F230324242427230B0B0B0F22020202221C0C0B0C
        0B1423272424242423140F232424242427230F0C0C0C0C1C2202022218080808
        080814232724242424232324242424272314080808080818220202220F080808
        08080814232724242424242424242723140808080808080F2202022210080808
        080808080D232724242424242427230D080808080808080D22020222080E0E0E
        0E0E0E0E0E0D23242424242424230D0E0E0E0E0E0E0E0E08220202220E0E0E0E
        0E0E0E0E0E102325252525252523100E0E0E0E0E0E0E0E0E22020222150E0E0E
        0E0E0E0E1023252525252525252523100E0E0E0E0E0E0E152202022210060606
        060606102325252525272725252525231006060606060610220202221A060606
        06061523252525252723232725252525231506060606061A220202221E060606
        06162325252525272316162327252525252316060606061E2202020222110707
        0723252525252723160707162327252525252307070711220202020222200707
        0723270426272316070707071623272525272307070720220202020202221907
        0711232727231107070707070711232727231107071922020202020202221F07
        0A0A192323110A0A0A0A0A0A0A0A192323190A0A071F22020202020202022220
        05050A050A0A05050A0A050A0A050A0A0505050A202202020202020202020222
        200A050505050505050505050505050505050A20220202020202020202020202
        221F190505050505050505050505050505191F22020202020202020202020202
        0222222012050505050505050505051220222202020202020202020202020202
        0202022222211B19090A0A09191B212222020202020202020202020202020202
        0202020202222222222222222222220202020202020202020202020202020202
        0202020202020202020202020202020202020202020202020202}
      OnClick = btnzapriClick
    end
    object dxBarButton1: TdxBarButton
      Caption = 'LOG'
      Category = 0
      Hint = 'LOG'
      Visible = ivAlways
      Glyph.Data = {
        36040000424D3604000000000000360000002800000010000000100000000100
        2000000000000004000000000000000000000000000000000000000000000000
        000000000000000000030C0C0C30414141DF606060F4686868F7686868F92020
        205E17171743666666F2686868F7606060F4414141DF0C0C0C3000000000734A
        34D79F7255FF956D52FF5B544FFF8E8B8AFFA9A6A4FFAEAEAEFF979797FF7171
        71FF787878FF979797FFAEAEAEFFA7A4A3FF878686F8414141D700000000B488
        5FFFCFAE8FFF8C7B68FF6D6B69FFD3D3CEFF736A61FF444342FF464646FF5151
        51FF515151FF464646FF434342FF6D635BFFC4C4C4FF616161EF00000000BA8E
        67FFD5B798FF776350FF848381FFD3D3CEFFBC8F67FF454341FFBDBDBDFFCECE
        CEFFC2C2C2FFADADADFF444240FFB39074FFC4C4C4FF7E7E7EF700000000BF93
        6BFFD7BA9DFF9D7F64FF797775FFD3D3CEFF766B60FF4C4C4BFF656565FF9292
        92FF797979FF656565FF4C4C4BFF73685FFFC4C4C4FF6C6C6CF000000000BF98
        72FDE7CEB6FFE2BE9CFF998D81FF919191FFE8E8E8FFDDDDDDFFC1C1C1FF9191
        91FF97938FFFD8D7D6FFDDDDDDFFC4C4C4FF919191FF2929298A010000017F59
        3BCAD6BEA5FFEBD1B8FFEDD4BDFFBAB7B4FF8D8D8DFF9E9E9EFF8B8B8BFFDFDF
        DFFFDFCBBBFF847F79FF9E9E9EFF888684FF503F3EB80303030B00000000150F
        0A1EB99879F7E7D0B8FFF3DAC3FFFDF0E4FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFDEC3ACFFC79E78FFD6B99CFF9F7757EE0000000000000000000000000000
        0000755C45A6D4BBA1FFF3DDC9FFFDE9D8FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFD1B398FFDABDA0FFC3A98BFF6A523EB400000000000000003C2B1A5C947E
        65E4A08D78E7CCB399FEEFD7C1FFC6AC93FFB39479FFB09073FFAD8C6FFFAB89
        6CFFAB8667FFE1C7ACFFC6AA8BFD7D6856D06B5441CE1B100D5CC6A380FFBD9F
        82FFBC9D84FFBF9F85FFE6D1BEFFECCBADFFEAC9AAFFE9C7A7FFE9C5A5FFE7C2
        A1FFE5C09DFFDBC4ABFFA68168FF937561FF8E6F5DFF805448FFCCAE8CFFE0CE
        BCFFD9C0A9FFD3B192FFB68963FFE2BD9BFFB2855EFFB0835EFFAE805BFFB07F
        59FFDCB38EFFAC7851FFAE8362FFBF9F81FFC5AE94FF8A6253FFCCAD8BFFE1CF
        BEFFD8BDA4FFD5BAA0FFB58D6DFFDDC0A5FFB78F70FFD5BBA0FFD3B69CFFB38A
        6BFFD3B394FFA67758FFBC9775FFBA9472FFC7B098FF896152FFAC8964E3DEC5
        A9FFF0DCCAFFF0DCCAFFEFDBC8FFEFDBC8FFEED9C5FFEDD7C3FFECD6C0FFEAD3
        BDFFE9D1BAFFE6CEB7FFE5CCB4FFE2C9AFFFB8997DFF694439EE0B0805109D7D
        59D1B89772EDB99672EDB79572EDB69470EDB28F6DEDAD8966EDA88462EDA27D
        5CED9B7656ED956E52ED8C664FED855E49ED684234D308040317000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000}
    end
    object dxBarButton2: TdxBarButton
      Caption = 'LOG'
      Category = 0
      Description = 'LOG'
      Hint = 'LOG'
      Visible = ivAlways
      Glyph.Data = {
        36040000424D3604000000000000360000002800000010000000100000000100
        2000000000000004000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        00000000000000000000041204230D3E0F7D17691BDB196E1DF3196B1DF31761
        1BDB0D370F7D040F042300000000000000000000000000000000000000000000
        000000000000092D0B5318761CE642A052FF87CA9AFF9BD3ABFF9BD2ABFF83C7
        96FF3D974CFF17631BE609240A53000000000000000000000000000000000000
        0000092F0E531A841FF46DBE83FFA8DBB5FF87CC98FF66BC7DFF64BA7CFF86CB
        98FFA5D9B4FF66B77DFF19671CF409250A530000000000000000000000000415
        072219872AE572C287FFA8DBB2FF60BC77FF5CBA73FF59B870FF59B56FFF58B5
        6FFF5BB774FFA5D9B3FF69B87FFF17651BE5040F042200000000000000000F51
        1E7E4CB064FFAADDB4FF64C179FF5FBE71FF75C585FFD4ECD9FF8ACD99FF56B6
        6CFF58B56EFF5CB774FFA6DAB4FF419B4EFF0D3B0F7E00000000000000001B91
        39DB91D29FFF8DD49AFF64C374FF79C987FFF2FAF4FFFFFFFFFFFDFEFDFF86CB
        96FF57B76DFF5BB972FF85CC97FF87C79AFF17671BDB00000000000000001EA7
        40F6A6DCAFFF70CA7FFF73CA80FFF0F9F1FFFFFFFFFFEBF7EDFFFFFFFFFFFBFD
        FCFF88CD96FF5BB971FF67BE7DFFA0D7AFFF1A761DF6000000000000000025AE
        48F6A7DDB1FF72CC80FF66C773FFB0E1B7FFD2EED6FF63C170FFB8E3BFFFFFFF
        FFFFFBFDFCFF8CD099FF69C17EFFA1D7AEFF1A7B1DF6000000000000000027A1
        48DB95D7A1FF91D79BFF69C976FF64C66FFF61C46EFF61C36FFF61C26FFFB9E4
        C0FFFFFFFFFFE3F4E6FF8BD199FF8BCE9DFF18751BDB00000000000000001A5E
        2C7E57BF70FFAFE1B7FF6DCC7AFF68C872FF65C770FF63C56EFF62C46EFF63C4
        71FFB6E3BEFF6FC77EFFACDFB5FF48A95EFF0E47137E0000000000000000081A
        0C222FAB4CE57FCE90FFAEE1B5FF6DCC7AFF6ACA76FF68C872FF68C874FF68C8
        75FF6BC979FFACDFB4FF76C489FF198728E50414062200000000000000000000
        000013401F5332B851F47FCE90FFAFE1B7FF92D89DFF77CE83FF77CE83FF92D8
        9DFFAEE1B5FF78C88BFF1C9630F4093312530000000000000000000000000000
        00000000000014411F5331AF50E659C274FF96D7A3FFA5DCAEFFA5DCAEFF95D6
        A1FF50B96AFF1C9A3CE60A371553000000000000000000000000000000000000
        00000000000000000000091C0D231D612E7D31A74EDB2FB450F32BB24EF3259F
        46DB155A287D05190B2300000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000}
    end
  end
  object wr: TcxGridViewRepository
    Left = 54
    Top = 140
    object lgostov: TcxGridDBTableView
      FilterBox.Visible = fvNever
      OnCustomDrawCell = lgostovCustomDrawCell
      DataController.DataSource = dssubgost
      DataController.KeyFieldNames = 'GOST_ID'
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      FilterRow.ApplyChanges = fracDelayed
      object lgostovNAZIV: TcxGridDBColumn
        Caption = 'Ime gosta'
        DataBinding.FieldName = 'NAZIV'
      end
      object lgostovNAS_ULICA: TcxGridDBColumn
        Caption = 'Naslov'
        DataBinding.FieldName = 'NAS_ULICA'
      end
      object lgostovNAS_KRAJ: TcxGridDBColumn
        Caption = 'Kraj'
        DataBinding.FieldName = 'NAS_KRAJ'
      end
      object lgostovDAT_ROJSTVA: TcxGridDBColumn
        Caption = 'Rojen'
        DataBinding.FieldName = 'DAT_ROJSTVA'
      end
      object lgostovCRM: TcxGridDBColumn
        DataBinding.FieldName = 'CRM'
      end
      object lgostovSTATUS: TcxGridDBColumn
        Caption = 'Status'
        DataBinding.FieldName = 'STATUS'
      end
      object lgostovOPOMBA: TcxGridDBColumn
        Caption = 'Opomba'
        DataBinding.FieldName = 'OPOMBA'
      end
      object lgostovOZNAKA: TcxGridDBColumn
        Caption = 'Dr'#382'ava'
        DataBinding.FieldName = 'OZNAKA'
      end
      object lgostovTEL: TcxGridDBColumn
        Caption = 'Telefon'
        DataBinding.FieldName = 'TEL'
      end
      object lgostovEMAIL: TcxGridDBColumn
        Caption = 'Email'
        DataBinding.FieldName = 'EMAIL'
      end
      object lgostovSPOL: TcxGridDBColumn
        Caption = 'Spol'
        DataBinding.FieldName = 'SPOL'
        Visible = False
      end
      object lgostovNAS_POSTA: TcxGridDBColumn
        DataBinding.FieldName = 'NAS_POSTA'
        Visible = False
      end
      object lgostovDRZAVA_ID: TcxGridDBColumn
        DataBinding.FieldName = 'DRZAVA_ID'
        Visible = False
      end
      object lgostovFAX: TcxGridDBColumn
        DataBinding.FieldName = 'FAX'
        Visible = False
      end
      object lgostovGOST_ID: TcxGridDBColumn
        DataBinding.FieldName = 'GOST_ID'
        Visible = False
      end
      object lgostovPOPUST_ID: TcxGridDBColumn
        DataBinding.FieldName = 'POPUST_ID'
        Visible = False
      end
      object lgostovODSTOTEK: TcxGridDBColumn
        DataBinding.FieldName = 'ODSTOTEK'
        Visible = False
      end
    end
  end
  object tbldestinacije: TRefreshClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'pdestinacije'
    Left = 48
    Top = 432
    object tbldestinacijeDESTINACIJA_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'DESTINACIJA_ID'
    end
    object tbldestinacijeNAZIV: TStringField
      DisplayWidth = 50
      FieldName = 'NAZIV'
      Size = 50
    end
    object tbldestinacijeI: TFloatField
      DisplayWidth = 10
      FieldName = 'I'
    end
  end
  object tblhoteli: TRefreshClientDataSet
    Aggregates = <>
    FetchOnDemand = False
    Params = <>
    ProviderName = 'photeli'
    OnFilterRecord = tblhoteliFilterRecord
    Left = 46
    Top = 488
    object tblhoteliHOTEL_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'HOTEL_ID'
      ProviderFlags = []
    end
    object tblhoteliHOTEL_NAZIV: TStringField
      DisplayLabel = 'HOTEL'
      DisplayWidth = 50
      FieldName = 'HOTEL_NAZIV'
      ProviderFlags = []
      Size = 50
    end
    object tblhoteliI: TFloatField
      DefaultExpression = '0'
      FieldName = 'I'
      ProviderFlags = []
    end
    object tblhoteliDESTINACIJA_ID: TFloatField
      FieldName = 'DESTINACIJA_ID'
      ProviderFlags = []
      Visible = False
    end
    object tblhoteliOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
    end
  end
  object tblskupine: TRefreshClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'pskupine'
    Left = 44
    Top = 538
    object tblskupineSKUPINA_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'SKUPINA_ID'
    end
    object tblskupineSKUPINA_NAZIV: TStringField
      DisplayWidth = 30
      FieldName = 'SKUPINA_NAZIV'
      Size = 30
    end
    object tblskupineI: TFloatField
      DisplayWidth = 10
      FieldName = 'I'
    end
  end
  object sqlPon_exact_ms: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT'
      '    CENIK.OBRAT_ID,'
      '    SUBSTRING(STR_MESTO.NAZIV,1,3) as DEST, '
      '    H.NAZIV AS NAZIV_OBRAT,'
      '    CENIK.POGODBA_ID,'
      '    COALESCE(POGODBA.POG_PARTNER_ID, 0) AS PARTNER_ID,'
      '    STORITEV.VRSTA_STORITVE,'
      '    STORITEV.STORITEV_ID,'
      '    CASE WHEN SIGN(999000 - CENIK.POGODBA_ID) = 1'
      
        '         THEN CAST(CENIK.POGODBA_ID AS VARCHAR)+'#39'-'#39'+CAST(POGODBA' +
        '.KON_OSEBA AS VARCHAR)'
      '         ELSE VCE.NAZIV'
      '    END'#9'as CENIK_OPIS,'
      '    VCE.TIP_GOST_ID, VCE.TIP_PROGRAM_ID, VCE.TIP_PK_ID,'
      
        '    COALESCE(NAZIVI_STOR.NAZIV, STORITEV.NAZIV) AS NAZIV_STORITV' +
        'E,'
      '    TIP_PROSTOR.TIP_PROSTOR_ID,'
      
        '    COALESCE(NAZIVI_TP.NAZIV, TIP_PROSTOR.NAZIV) AS NATIV_TIP_PR' +
        'OSTORA,'
      '    MIN(CENIK.CENIK_AI) AS CENIK_AI,'
      
        '    MIN(CENIK.DAT_VELJ_OD) VELJA_OD, MAX(CENIK.DAT_VELJ_DO) VELJ' +
        'A_DO,'
      '    COALESCE(CENIK_SEST.KOLICINA, 1) AS KOL_PAKET,'
      
        '    ROUND(AVG(CENIK_VR.CENA) / COALESCE(CENIK_SEST.KOLICINA, 1),' +
        '4) AS CENA, --povpre'#269'na, ker je cenik lahko lomljen'
      '    ROUND(AVG(CENIK_VR.CENA),4) CENA_IZ_CENIKA,'
      '    COALESCE(STORITEV.CENA_NA_SOBO, 0) AS CENA_NA_SOBO,'
      '    COALESCE(STORITEV.ODBITEK_DAN, 0) AS ODBITEK_DAN,'
      '    COALESCE(STORITEV.OBLIKA_PAKETA, 0) AS OBLIKA_PAKETA,'
      '    TIP_PROSTOR.KATEGORIJA_ID,'
      '    COALESCE(TIP_PROSTOR.SKUPINA_ID, 0) AS SKUPINA_ID,'
      '    COALESCE(TIP_PROSTOR.LEGA_ID, 0) AS LEGA_ID,'
      '    COALESCE(S.SERVICE,'#39'--'#39') AS SERVICE,'
      '    COALESCE(S.OBROKI,'#39'000'#39') AS OBROKI,'
      '    HSK.HOTEL_ID,'
      '    P.PROSTIH,'
      '    COALESCE(STORITEV.CENA_SU, 1) AS MIN_OSEB,'
      '    CASE WHEN COALESCE(STORITEV.CENA_SU, 1) = 1 THEN 1'
      '         ELSE TIP_PROSTOR.ST_LEZISC + TIP_PROSTOR.ST_POM_LEZISC'
      '    END AS MAX_OSEB'
      '  FROM'
      '    (/* DAN ****************************************/'
      '    SELECT'
      '      :DatumOd + I AS DATUM'
      '    FROM ENUM'
      '    WHERE I < :StNocitev'
      '    ) DAN'
      '    /* end DAN ***************************************/'
      '    INNER JOIN (('
      
        '                SELECT CENIK.POGODBA_ID, CENIK.OBRAT_ID, CENIK.D' +
        'AT_VELJ_OD, CENIK.VRSTA_STORITVE, CENIK.STORITEV_ID, CENIK.NAZIV' +
        ','
      
        '                       CTERM.DAT_VELJ_DO, CENIK.CENIK_AI, CENIK.' +
        'TT_VKLJUCENA, CENIK.WEB, CENIK.M_ACCESS'
      '           FROM CENIK,'
      '                (SELECT  PRVA.POGODBA_ID, PRVA.OBRAT_ID,'
      '                        PRVA.DAT_VELJ_OD AS DAT_VELJ_OD,'
      
        '                        MIN(COALESCE(DRUGA.DAT_VELJ_OD-1, :Datum' +
        'Od + :StNocitev - 1)) as DAT_VELJ_DO'
      '                FROM'
      
        #9#9#9#9#9'(SELECT POGODBA_ID,OBRAT_ID,MAX(DAT_VELJ_OD) AS DAT_VELJ_OD' +
        ' FROM CENIK'
      #9#9#9#9#9'WHERE DAT_VELJ_OD <= :DatumOd'
      #9#9#9#9#9#9'AND (WEB = :WEB OR -1 = :WEB)'
      #9#9#9#9#9#9'AND VRSTA_STORITVE = 3'
      #9#9#9#9#9#9'AND POGODBA_ID IN (999999,999998)'
      
        #9#9#9#9#9#9'AND (POGODBA_ID IN (:POGODBA_ID_replace) OR -1 IN (:POGODB' +
        'A_ID_replace))'
      #9#9#9#9#9#9'AND POGODBA_ID > :MEJNI_CENIK_ID'
      #9#9#9#9#9'GROUP BY POGODBA_ID,OBRAT_ID'
      #9#9#9#9#9'UNION'
      #9#9#9#9#9'SELECT DISTINCT POGODBA_ID,OBRAT_ID,DAT_VELJ_OD FROM CENIK'
      
        #9#9#9#9#9'WHERE DAT_VELJ_OD BETWEEN :DatumOd + 1 AND :DatumOd + :StNo' +
        'citev - 1'
      #9#9#9#9#9#9'AND (WEB = :WEB OR -1 = :WEB)'
      #9#9#9#9#9#9'AND VRSTA_STORITVE = 3'
      #9#9#9#9#9#9'AND POGODBA_ID IN (999999,999998)'
      
        #9#9#9#9#9#9'AND (POGODBA_ID IN (:POGODBA_ID_replace) OR -1 IN (:POGODB' +
        'A_ID_replace))'
      #9#9#9#9#9#9'AND POGODBA_ID > :MEJNI_CENIK_ID'
      #9#9#9#9#9') PRVA LEFT OUTER JOIN'
      #9#9#9#9#9'('
      #9#9#9#9#9'SELECT DISTINCT POGODBA_ID,OBRAT_ID,DAT_VELJ_OD FROM CENIK'
      
        #9#9#9#9#9'WHERE DAT_VELJ_OD BETWEEN :DatumOd + 1 AND :DatumOd + :StNo' +
        'citev - 1'
      #9#9#9#9#9#9'AND (WEB = :WEB OR -1 = :WEB) '
      #9#9#9#9#9#9'AND VRSTA_STORITVE = 3 '
      #9#9#9#9#9#9'AND POGODBA_ID IN (999999,999998) '
      
        #9#9#9#9#9#9'AND (POGODBA_ID IN (:POGODBA_ID_replace) OR -1 IN (:POGODB' +
        'A_ID_replace))'
      #9#9#9#9#9#9'AND POGODBA_ID > :MEJNI_CENIK_ID'
      #9#9#9#9#9') DRUGA '
      #9#9#9#9#9'ON DRUGA.DAT_VELJ_OD > PRVA.DAT_VELJ_OD                '
      #9#9#9#9#9#9'AND PRVA.POGODBA_ID = DRUGA.POGODBA_ID'
      #9#9#9#9#9#9'AND PRVA.OBRAT_ID = DRUGA.OBRAT_ID                 '
      #9#9#9#9#9'GROUP BY PRVA.POGODBA_ID, PRVA.OBRAT_ID, PRVA.DAT_VELJ_OD'
      '                ) CTERM'
      '                WHERE CENIK.POGODBA_ID = CTERM.POGODBA_ID'
      '                  AND CENIK.OBRAT_ID = CTERM.OBRAT_ID'
      '                  AND CENIK.DAT_VELJ_OD = CTERM.DAT_VELJ_OD'
      
        '                  AND (CENIK.WEB = :WEB OR -1 = :WEB)           ' +
        '                         --Marker, da se cenik uporablja za WebR' +
        'ezervacije '
      
        '                  AND CENIK.VRSTA_STORITVE = 3                  ' +
        '                         --Bivanja '
      '                  AND CENIK.POGODBA_ID IN (999999,999998)'
      
        '                  AND (CENIK.POGODBA_ID IN (:POGODBA_ID_replace)' +
        ' OR -1 IN (:POGODBA_ID_replace))'
      '                  AND CENIK.POGODBA_ID > :MEJNI_CENIK_ID'
      '                ) '
      #9#9#9#9'UNION'
      
        #9#9#9#9'SELECT CENIK.POGODBA_ID, CENIK.OBRAT_ID, CENIK.DAT_VELJ_OD, ' +
        'CENIK.VRSTA_STORITVE, CENIK.STORITEV_ID, CENIK.NAZIV, '
      
        '                       CENIK.DAT_VELJ_DO, CENIK.CENIK_AI, CENIK.' +
        'TT_VKLJUCENA, CENIK.WEB, CENIK.M_ACCESS '
      '                FROM CENIK'
      
        #9#9#9#9'WHERE (CENIK.WEB = :WEB OR -1 = :WEB)                       ' +
        '             --Marker, da se cenik uporablja za WebRezervacije'
      
        '                  AND (COALESCE(CENIK.PONUDBA,1) = :PONUDBA OR 0' +
        ' = :PONUDBA)'
      
        '                  AND CENIK.VRSTA_STORITVE = 3                  ' +
        '                         --Bivanja'
      '                  AND CENIK.POGODBA_ID NOT IN (999999,999998)'
      
        '                  AND (CENIK.POGODBA_ID IN (:POGODBA_ID_replace)' +
        ' OR -1 IN (:POGODBA_ID_replace))'
      '                  AND CENIK.POGODBA_ID > :MEJNI_CENIK_ID'
      #9#9#9#9') CENIK'
      '           ON CENIK.DAT_VELJ_OD <= DAN.DATUM '
      '          AND CENIK.DAT_VELJ_DO >= DAN.DATUM'
      '    INNER JOIN VRSTA_CENIKA VCE'
      
        '      ON VCE.CENIK_ID = CASE WHEN SIGN(:MAX_POG_CENIK - CENIK.PO' +
        'GODBA_ID) = 1 THEN :MAX_POG_CENIK ELSE CENIK.POGODBA_ID'#9'END'
      
        '        AND VCE.REC_ZDR = 1                                     ' +
        '               --Cenik za recepcijo'
      '        AND VCE.VRSTA in (:VRSTA_CENIKA_replace)'
      '        AND (COALESCE(VCE.PONUDBA,1) = :PONUDBA OR 0 = :PONUDBA)'
      
        '        AND ((VCE.VELJA_OD IS NULL)                             ' +
        '               --'#268'e ni omejitve prodaje '
      
        #9#9#9'OR (CONVERT (DATE, GETDATE()) BETWEEN VCE.VELJA_OD AND VCE.VE' +
        'LJA_DO))         '
      
        '        AND ((VCE.PRIHODI_OB IS NULL)                           ' +
        '               --Prihod ni omejen na posamezne dni.  '
      #9#9#9'OR (1=1))  '
      
        '        AND (:DatumDo - :DatumOd + 1) BETWEEN COALESCE(VCE.NOCIT' +
        'EV_MIN, 1) AND COALESCE(VCE.NOCITEV_MAX, 60)                    ' +
        ' '
      '    INNER JOIN CENIK_VR '
      '      ON CENIK_VR.SES_CENIK_AI = CENIK.CENIK_AI'
      '        AND CENIK_VR.VALUTA_ID = 978'
      '    INNER JOIN CENIK_SEST '
      '      ON CENIK_SEST.CENIK_AI = CENIK.CENIK_AI'
      
        '        AND CENIK_SEST.VRSTA_STORITVE = 1                       ' +
        '               --1=Prostor (Samo dele'#382' na noeitev)'
      '    INNER JOIN STORITEV '
      '      ON STORITEV.STORITEV_ID = CENIK.STORITEV_ID '
      
        '        AND STORITEV.VRSTA_STORITVE = CENIK.VRSTA_STORITVE      ' +
        '               --3=Bivanje'
      '    LEFT OUTER JOIN STR_MESTO'
      '      ON STR_MESTO.STR_MESTO_ID = CENIK.OBRAT_ID'
      '    LEFT OUTER JOIN STORITEV_NAZIVI NAZIVI_STOR'
      #9'  ON NAZIVI_STOR.JEZIKOVNA_SKUPINA = 2'
      #9'   AND NAZIVI_STOR.VRSTA_STORITVE = CENIK.VRSTA_STORITVE'
      #9'   AND NAZIVI_STOR.STORITEV_ID = CENIK.STORITEV_ID'
      
        #9'   AND (NAZIVI_STOR.FIRMA = 0 OR NAZIVI_STOR.FIRMA = STR_MESTO.' +
        'FIRMA)'
      '    LEFT OUTER JOIN POGODBA'
      '      ON POGODBA.POGODBA_ID = CENIK.POGODBA_ID'
      '    LEFT OUTER JOIN'
      '      (/* S - storitev ****************************************/'
      '      SELECT'
      '        CASE O.ZAJTRK + O.KOSILO + O.VECERJA'
      '          WHEN 3 THEN '#39'FB'#39
      '          WHEN 2 THEN '#39'HB'#39
      '          WHEN 1 THEN '#39'BB'#39
      '          WHEN 0 THEN '#39'RE'#39
      '          ELSE NULL '
      '        END AS SERVICE,'
      
        #9#9'CAST(O.ZAJTRK AS VARCHAR) + CAST(O.KOSILO AS VARCHAR) + CAST(O' +
        '.VECERJA AS VARCHAR) AS OBROKI,'#9'        '
      '        O.CENIK_AI'
      '      FROM '
      '        (/* O - obroki ****************************************/'
      '        SELECT '
      
        '          SUM(CASE STORITEV.TIP_OBROK WHEN '#39'Z'#39' THEN 1 ELSE 0 END' +
        ') AS ZAJTRK,'
      
        '          SUM(CASE STORITEV.TIP_OBROK WHEN '#39'K'#39' THEN 1 ELSE 0 END' +
        ') AS KOSILO,'
      
        '          SUM(CASE STORITEV.TIP_OBROK WHEN '#39'V'#39' THEN 1 ELSE 0 END' +
        ') AS VECERJA,'
      '          C.CENIK_AI'
      '        FROM'
      '          CENIK C'
      '          INNER JOIN CENIK_SEST CS'
      '            ON CS.CENIK_AI = C.CENIK_AI'
      '              AND CS.VRSTA_STORITVE = 2'
      '          INNER JOIN STORITEV'
      '            ON STORITEV.STORITEV_ID = CS.STORITEV_ID'
      '              AND STORITEV.VRSTA_STORITVE = CS.VRSTA_STORITVE'
      '        WHERE (C.WEB = :WEB OR -1 = :WEB)'
      '        GROUP BY C.CENIK_AI '
      '        ) O'
      
        '        /* end O - obroki **************************************' +
        '**/                 '
      '      ) S'
      
        '      /* end S - storitev **************************************' +
        '**/'
      '      ON S.CENIK_AI = CENIK.CENIK_AI'
      
        '    INNER JOIN (SELECT DISTINCT STORITEV_ID, TIP_PROSTOR_ID FROM' +
        ' TIP_PROSTOR_STORITEV) TIP_PROSTOR_STORITEV'
      '      ON TIP_PROSTOR_STORITEV.STORITEV_ID = CENIK.STORITEV_ID '
      
        '        AND (TIP_PROSTOR_STORITEV.TIP_PROSTOR_ID IN (:TIP_PROSTO' +
        'R_ID_replace) OR -1 IN (:TIP_PROSTOR_ID_replace))'
      '    INNER JOIN TIP_PROSTOR'
      
        '      ON TIP_PROSTOR.TIP_PROSTOR_ID = TIP_PROSTOR_STORITEV.TIP_P' +
        'ROSTOR_ID'
      
        '        AND TIP_PROSTOR.VRSTA_PROSTORA = 0                      ' +
        '                   --Sobe'
      '        AND TIP_PROSTOR.SKUPINA_ID IN (:SKUPINA_ID_replace)'
      '    INNER JOIN'
      
        '      (/* P - proste kapacitete *******************************/' +
        ' '
      '      SELECT'
      '        P1.OBRAT_ID,'
      '        P1.TIP_PROSTOR_ID,'
      '        MIN(P1.PROSTIH) AS PROSTIH'
      '      FROM        '
      '        ( /* P1 **********************/'
      '        SELECT '
      '          TI1.OBRAT_ID, '
      '          TI1.TIP_PROSTOR_ID,'
      
        '          CASE WHEN TI1.PROSTO > SO.PROSTO THEN SO.PROSTO ELSE T' +
        'I1.PROSTO END'
      
        '          - CASE WHEN COALESCE(R1.KOLIKO_S, 0) > COALESCE(Z1.KOL' +
        'IKO_S, 0) THEN 0'
      
        '                 ELSE COALESCE(Z1.KOLIKO_S, 0) - COALESCE(R1.KOL' +
        'IKO_S, 0)'
      '            END '
      '          AS PROSTIH'
      '        FROM'
      
        '          (/* TI1 Proste kapacitete po tipih prostorov  ********' +
        '******/'
      '          SELECT '
      '            OBRAT_ID,'
      '            TIP_PROSTOR_ID, '
      '            KAPACITETA '
      
        '            - ( (ZASEDENO + ((ZASEDENO_M + ZASEDENO_Z) / KAPACIT' +
        'ETA_L)) '
      
        '            + (REZERVIRANO + ((REZERVIRANO_M + REZERVIRANO_Z) / ' +
        'KAPACITETA_L)) '
      
        '            + (POTRJENO + ((POTRJENO_M + POTRJENO_Z) / KAPACITET' +
        'A_L)) ) '
      '            AS PROSTO,'
      '            DATUM'
      '          FROM '
      '            INVERTI '
      '          WHERE PROSTOR_ID = 0'
      '            AND DATUM >= :DatumOd'
      '            AND DATUM <= :DatumDo '
      '          ) TI1'
      '          /* end TI1 **************/'
      '          INNER JOIN'
      
        '          (/* SO - proste kapacitete po sobah ******************' +
        '******************/'
      '          SELECT '
      '            OBRAT_ID, '
      '            TIP_PROSTOR_ID, '
      '            COUNT(PROSTOR_ID) AS PROSTO '
      '          FROM '
      '            (/* SO1 *******************/'
      '            SELECT '
      '              I.OBRAT_ID, '
      '              I.TIP_PROSTOR_ID, '
      '              I.PROSTOR_ID'
      '            FROM '
      '              INVERTI I'
      '              LEFT OUTER JOIN BLOKIRANE_SOBE BS'
      '                ON BS.OBRAT_ID = I.OBRAT_ID '
      '                  AND BS.TIP_PROSTOR_ID =  I.TIP_PROSTOR_ID '
      '                  AND BS.PROSTOR_ID = I.PROSTOR_ID'
      '                  AND BS.VRSTA_PROSTORA = 0 '
      
        '                  AND I.DATUM BETWEEN BS.DATUM_ZAC AND BS.DATUM_' +
        'KON'
      
        '                  AND ( (BS.OBLIKA=0 AND BS.DATUM_ZAC >= CONVERT' +
        ' (DATE, GETDATE())) OR (BS.OBLIKA=1) )'
      '            WHERE I.DATUM BETWEEN :DatumOd AND :DatumDo'
      '              AND I.PROSTOR_ID > 0'
      '              AND BS.BLOKIRANA_AI IS NULL'
      '            GROUP BY '
      '              I.OBRAT_ID,'
      '              I.TIP_PROSTOR_ID, '
      '              I.PROSTOR_ID'
      
        '            HAVING MAX(I.ZASEDENO) + MAX(I.REZERVIRANO) + MAX(I.' +
        'POTRJENO) = 0'
      '            ) SO1'
      '            /* end SO1 *******************/'
      '          GROUP BY '
      '            OBRAT_ID,'
      '            TIP_PROSTOR_ID'
      '          ) SO'
      
        '          /* end SO - proste kapacitete po sobah ***************' +
        '*********************/'
      '            ON SO.OBRAT_ID = TI1.OBRAT_ID '
      '              AND SO.TIP_PROSTOR_ID = TI1.TIP_PROSTOR_ID '
      '          LEFT OUTER JOIN'
      '          (/* Z1 **********************/  '
      '          SELECT '
      '            OBRAT_ID, '
      '            DATUM, '
      '            TIP_PROSTOR_ID, '
      
        '  '#9#9#9'SUM( CASE WHEN SIGN(CAST(DAN.DATUM AS FLOAT) - ROUND(CAST(G' +
        'ETDATE() AS FLOAT),0,1) - OPCIJA + 1) = 1 THEN STEVILO ELSE 0 EN' +
        'D) AS KOLIKO_S             '
      '          FROM '
      '            (/* DAN ******************/'
      '            SELECT '
      '              :DatumOd + I AS DATUM'
      '            FROM ENUM '
      '            WHERE I < :StNocitev'
      '            ) DAN'
      '            /* end DAN ******************/'
      '            INNER JOIN ZAKUP '
      
        '              ON DAN.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATU' +
        'M_DO - 1 '
      '          WHERE DATUM_DO >= :DatumOd'
      '            AND DATUM_OD <= :DatumDo '
      '            AND COALESCE(ZAKUP.PROSTOR_ID, 0) = 0 '
      '          GROUP BY '
      '            OBRAT_ID, '
      '            DATUM, '
      '            TIP_PROSTOR_ID'
      '          ) Z1'
      '          /* end Z1 **********************/'
      '            ON Z1.OBRAT_ID = TI1.OBRAT_ID '
      '              AND Z1.TIP_PROSTOR_ID = TI1.TIP_PROSTOR_ID '
      '              AND Z1.DATUM = TI1.DATUM'
      '          LEFT OUTER JOIN                '
      '          (/* R1 *****************************/   '
      '          SELECT '
      '            DAN.DATUM, '
      '            REZERV_DOLOCILA.OBRAT_ID AS OBRAT_ID, '
      '            REZERV_DOLOCILA.TIP_PROSTORA AS TIP_PROSTOR_ID, '
      '            SUM(REZERV_DOLOCILA.KOLIKO_SOB) AS KOLIKO_S '
      '          FROM '
      '            REZERVACIJA '
      '            INNER JOIN REZERV_DOLOCILA '
      
        '              ON REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.RE' +
        'ZERVACIJA_ID'
      '            INNER JOIN '
      '            (/* DAN **************/'
      '            SELECT '
      '              :DatumOd + I AS DATUM'
      '            FROM ENUM '
      '            WHERE I < :StNocitev'
      '            ) DAN            '
      '            /* end DAN **************/'
      
        '              ON DAN.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND' +
        ' REZERV_DOLOCILA.DATUM_KON - 1'
      
        '          WHERE REZERVACIJA.POGODBA_ID = (SELECT DISTINCT ZAKUP.' +
        'POGODBA_ID FROM ZAKUP WHERE ZAKUP.POGODBA_ID = REZERVACIJA.POGOD' +
        'BA_ID AND REZERV_DOLOCILA.DATUM_ZAC BETWEEN DATUM_OD AND DATUM_D' +
        'O) '
      '            AND REZERV_DOLOCILA.DATUM_KON >= :DatumOd'
      '            AND REZERV_DOLOCILA.DATUM_ZAC <= :DatumDo'
      '            AND COALESCE(REZERV_DOLOCILA.STATUS, '#39' '#39') <> '#39'S'#39
      '          GROUP BY '
      '            DAN.DATUM, '
      '            REZERV_DOLOCILA.OBRAT_ID, '
      '            REZERV_DOLOCILA.TIP_PROSTORA '
      '          ) R1'
      '          /* end R1 *****************************/ '
      '            ON R1.OBRAT_ID = TI1.OBRAT_ID '
      '              AND R1.TIP_PROSTOR_ID = TI1.TIP_PROSTOR_ID '
      '              AND R1.DATUM = TI1.DATUM'
      '        ) P1'
      '        /* end P1 **********************/'
      '      WHERE PROSTIH > 0'
      '      GROUP BY'
      '        OBRAT_ID,'
      '        TIP_PROSTOR_ID'
      #9'  ) P'
      
        '      /* end P - proste kapacitete *****************************' +
        '**/'
      '      ON P.OBRAT_ID = CENIK.OBRAT_ID '
      '        AND P.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID'
      '    LEFT OUTER JOIN STORITEV_NAZIVI NAZIVI_TP'
      #9'  ON NAZIVI_TP.JEZIKOVNA_SKUPINA = 2'
      #9'   AND NAZIVI_TP.VRSTA_STORITVE = 95'
      #9'   AND NAZIVI_TP.STORITEV_ID = TIP_PROSTOR.TIP_PROSTOR_ID'
      
        #9'   AND (NAZIVI_TP.FIRMA = 0 OR NAZIVI_TP.FIRMA = STR_MESTO.FIRM' +
        'A)'
      '    INNER JOIN HOTEL_STRM_KAT HSK'
      '      ON HSK.KATEGORIJA_ID = TIP_PROSTOR.KATEGORIJA_ID'
      '        AND HSK.STR_MESTO_ID = CENIK.OBRAT_ID'
      '        AND HSK.HOTEL_ID IN (:HOTEL_ID_replace)'
      '    INNER JOIN HOTELI H'
      '      ON H.HOTEL_ID = HSK.HOTEL_ID'
      '        AND H.DESTINACIJA_ID IN (:DESTINACIJA_ID_replace)'
      '  WHERE CENIK_SEST.KOLICINA BETWEEN 1 AND :StNocitev'
      
        '    AND :StNocitev BETWEEN 1 AND CASE WHEN COALESCE(CENIK_SEST.M' +
        'AX_KOLICINA, 0) = 0 THEN 255 ELSE CENIK_SEST.MAX_KOLICINA END'
      '    AND P.PROSTIH > 0'
      
        '    AND (COALESCE(S.SERVICE,'#39'--'#39') IN (:POSTREZBA_replace) OR '#39'-1' +
        #39' IN (:POSTREZBA_replace))'
      '  GROUP BY'
      '    CENIK.OBRAT_ID,'
      '    SUBSTRING(STR_MESTO.NAZIV,1,3), '
      '    STR_MESTO.FIRMA,'
      '    H.NAZIV,'
      '    CENIK.POGODBA_ID,'
      '    COALESCE(POGODBA.POG_PARTNER_ID, 0),'
      '    STORITEV.VRSTA_STORITVE,'
      '    STORITEV.STORITEV_ID,'
      '    CASE WHEN SIGN(999000 - CENIK.POGODBA_ID) = 1 '
      
        #9#9' THEN CAST(CENIK.POGODBA_ID AS VARCHAR)+'#39'-'#39'+CAST(POGODBA.KON_O' +
        'SEBA AS VARCHAR)'
      #9#9' ELSE VCE.NAZIV '
      #9'END,    '
      '    VCE.TIP_GOST_ID, VCE.TIP_PROGRAM_ID, VCE.TIP_PK_ID,'
      '    COALESCE(NAZIVI_STOR.NAZIV, STORITEV.NAZIV),'
      '    CENIK_SEST.KOLICINA,'
      '    STORITEV.CENA_NA_SOBO,'
      '    STORITEV.ODBITEK_DAN,'
      '    STORITEV.OBLIKA_PAKETA,'
      '    TIP_PROSTOR.STORITEV_ID_DPL,'
      '    TIP_PROSTOR.TIP_PROSTOR_ID,'
      '    COALESCE(NAZIVI_TP.NAZIV, TIP_PROSTOR.NAZIV),'
      '    TIP_PROSTOR.KATEGORIJA_ID,'
      '    TIP_PROSTOR.SKUPINA_ID,'
      '    TIP_PROSTOR.LEGA_ID,'
      '    COALESCE(S.SERVICE,'#39'--'#39'),'
      '    COALESCE(S.OBROKI,'#39'000'#39'),'
      '    HSK.HOTEL_ID,'
      '    P.PROSTIH,'
      '    STORITEV.CENA_SU,'
      '    TIP_PROSTOR.ST_LEZISC,'
      '    TIP_PROSTOR.ST_POM_LEZISC')
    Left = 1050
    Top = 446
    ParamData = <
      item
        DataType = ftDateTime
        Name = 'DatumOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'StNocitev'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'StNocitev'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'WEB'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'WEB'
        ParamType = ptUnknown
      end
      item
        DataType = ftString
        Name = 'POGODBA_ID_replace'
        ParamType = ptUnknown
      end
      item
        DataType = ftString
        Name = 'POGODBA_ID_replace'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'MEJNI_CENIK_ID'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'StNocitev'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'WEB'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'WEB'
        ParamType = ptUnknown
      end
      item
        DataType = ftString
        Name = 'POGODBA_ID_replace'
        ParamType = ptUnknown
      end
      item
        DataType = ftString
        Name = 'POGODBA_ID_replace'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'MEJNI_CENIK_ID'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'StNocitev'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'WEB'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'WEB'
        ParamType = ptUnknown
      end
      item
        DataType = ftString
        Name = 'POGODBA_ID_replace'
        ParamType = ptUnknown
      end
      item
        DataType = ftString
        Name = 'POGODBA_ID_replace'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'MEJNI_CENIK_ID'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'WEB'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'WEB'
        ParamType = ptUnknown
      end
      item
        DataType = ftString
        Name = 'POGODBA_ID_replace'
        ParamType = ptUnknown
      end
      item
        DataType = ftString
        Name = 'POGODBA_ID_replace'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'MEJNI_CENIK_ID'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'WEB'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'WEB'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'PONUDBA'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'PONUDBA'
        ParamType = ptUnknown
      end
      item
        DataType = ftString
        Name = 'POGODBA_ID_replace'
        ParamType = ptUnknown
      end
      item
        DataType = ftString
        Name = 'POGODBA_ID_replace'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'MEJNI_CENIK_ID'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'MAX_POG_CENIK'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'MAX_POG_CENIK'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'VRSTA_CENIKA_replace'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'PONUDBA'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'PONUDBA'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumDo'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'WEB'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'WEB'
        ParamType = ptUnknown
      end
      item
        DataType = ftString
        Name = 'TIP_PROSTOR_ID_replace'
        ParamType = ptUnknown
      end
      item
        DataType = ftString
        Name = 'TIP_PROSTOR_ID_replace'
        ParamType = ptUnknown
      end
      item
        DataType = ftString
        Name = 'SKUPINA_ID_replace'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumDo'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumDo'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'StNocitev'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumDo'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'StNocitev'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumDo'
        ParamType = ptUnknown
      end
      item
        DataType = ftString
        Name = 'HOTEL_ID_replace'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'DESTINACIJA_ID_replace'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'StNocitev'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'StNocitev'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'POSTREZBA_replace'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'POSTREZBA_replace'
        ParamType = ptUnknown
      end>
  end
  object sqlService: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select 1 as SERVICE_ID,'
      '       '#39'BB'#39' as SERVICE_NAZIV,'
      '       0.0 as I'
      'from dual'
      'union'
      'select 2 as SERVICE_ID,'
      '       '#39'HB'#39' as SERVICE_NAZIV,'
      '       1.0 as I'
      'from dual'
      'union'
      'select 3 as SERVICE_ID,'
      '       '#39'FB'#39' as SERVICE_NAZIV,'
      '       0.0 as I'
      'from dual'
      'union'
      'select 4 as SERVICE_ID,'
      '       '#39'Najem'#39' as SERVICE_NAZIV,'
      '       0.0 as I'
      'from dual'
      'order by SERVICE_ID')
    Left = 230
    Top = 598
  end
  object sqlService_ms: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select 1.0 as SERVICE_ID,'
      '       '#39'BB'#39' as SERVICE_NAZIV,'
      '       0.0 as I'
      'union'
      'select 2.0 as SERVICE_ID,'
      '       '#39'HB'#39' as SERVICE_NAZIV,'
      '       1.0 as I'
      'union'
      'select 3.0 as SERVICE_ID,'
      '       '#39'FB'#39' as SERVICE_NAZIV,'
      '       0.0 as I'
      'union'
      'select 4.0 as SERVICE_ID,'
      '       '#39'Najem'#39' as SERVICE_NAZIV,'
      '       0.0 as I'
      'order by SERVICE_ID')
    Left = 302
    Top = 600
  end
  object dsService: TDataSource
    DataSet = tblService
    Left = 164
    Top = 596
  end
  object psService: TDataSetProvider
    DataSet = sqlService
    Left = 106
    Top = 596
  end
  object tblService: TRefreshClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'psService'
    Left = 38
    Top = 602
    object tblServiceSERVICE_ID: TFloatField
      FieldName = 'SERVICE_ID'
    end
    object tblServiceSERVICE_NAZIV: TStringField
      FieldName = 'SERVICE_NAZIV'
      Size = 5
    end
    object tblServiceI: TFloatField
      FieldName = 'I'
    end
  end
  object sqlPromGost: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select  /*+ cursor_sharing_exact */'
      '       '#39'R'#39' Operacija,'
      '       RD.REZERVACIJA_ID R_ID, RD.DOLOCILO_ID D_ID, 0.0 P_ID,'
      '       SM.NAZIV Hotel, RD.NAZIV_OSEBA Ime_gosta,'
      
        '       RD.DATUM_ZAC Prihod, RD.DATUM_KON Odhod, RD.DATUM_KON - R' +
        'D.DATUM_ZAC Dni,'
      
        '       TP.NAZIV Tip_prostor, RD.KOLIKO_SOB Sob, RD.KOLIKO_OSEB O' +
        'seb, RD.KORISTI_OSEB Prij,'
      
        '       SubStr(LTrim(coalesce(R.OPOMBA,'#39#39') || '#39' '#39' || coalesce(RD.' +
        'OPOMBA,'#39#39')),1,200) Opomba, '
      
        '       case when RS.POGODBA_ID is not null then coalesce(VC.NAZI' +
        'V,'#39'Pogodbeni'#39') end Cenik, '
      '       RS.STORITEV_ID S_ID, S.NAZIV Storitev, RS.CENA Cena,'
      '       R.POGODBA_ID Pog, P.NAZIV Partner, RD.OBRAT_ID,'
      '       R.STATUS Status_R, RD.STATUS Status'
      
        'from REZERV_DOLOCILA RD left outer join REZERV_STORITVE RS on RD' +
        '.REZERVACIJA_ID = RS.REZERVACIJA_ID and'
      
        '                                                              RD' +
        '.DOLOCILO_ID = RS.DOLOCILO_ID and'
      
        '                                                              RS' +
        '.VRSTA_STORITVE = 3'
      
        '                        left outer join STORITEV S on RS.VRSTA_S' +
        'TORITVE = S.VRSTA_STORITVE and'
      
        '                                                      RS.STORITE' +
        'V_ID = S.STORITEV_ID'
      
        '                        left outer join VRSTA_CENIKA VC on RS.PO' +
        'GODBA_ID = VC.CENIK_ID and'
      
        '                                                           VC.RE' +
        'C_ZDR = 1'
      
        '     ,REZERVACIJA R left outer join PARTNER P on R.PARTNER_ID = ' +
        'P.PARTNER_ID'
      '     ,STR_MESTO SM, TIP_PROSTOR TP'
      
        '     ,(select REZERVACIJA_ID,DOLOCILO_ID from REZERV_DOLOCILA wh' +
        'ere GOST_ID = :G_id'
      '       union'
      
        '       select REZERVACIJA_ID,POSTAVKA_ID as DOLOCILO_ID from PRI' +
        'JAVA where GOST_ID = :G_id) RG'
      'where RD.REZERVACIJA_ID = R.REZERVACIJA_ID'
      '  and RD.OBRAT_ID = SM.STR_MESTO_ID'
      '  and RD.TIP_PROSTORA = TP.TIP_PROSTOR_ID'
      '  and RD.VRSTA_PROSTORA = TP.VRSTA_PROSTORA'
      '  and RD.REZERVACIJA_ID = RG.REZERVACIJA_ID'
      '  and RD.DOLOCILO_ID = RG.DOLOCILO_ID'
      'union'
      'select '#39'P'#39' Operacija,'
      
        '       PR.REZERVACIJA_ID R_ID, PR.POSTAVKA_ID D_ID, PR.PRIJAVA_I' +
        'D P_ID,'
      '       SM.NAZIV Hotel, G.NAZIV Ime_gosta,'
      
        '       Trunc(PR.DAT_PRI) Prihod, PR.DAT_ODH Odhod, PR.DAT_ODH - ' +
        'Trunc(PR.DAT_PRI) Dni,'
      '       TP.NAZIV Tip_prostor, 1.0 Sob, 1.0 Oseb, 1.0 Prij,'
      '       SubStr(coalesce(PR.OPOMBA,'#39#39'),1,200) Opomba,'
      
        '       coalesce(VC.NAZIV,'#39'Pogodbeni'#39') Cenik, PM.STORITEV_ID S_ID' +
        ', S.NAZIV Storitev, PM.CENA_SIT Cena,'
      '       PM.POGODBA_ID Pog, P.NAZIV Partner, PR.OBRAT_ID,'
      '       PR.PRIJAVLJEN Status_R, PM.PRIJAVLJEN Status'
      
        'from PRIJAVA PR left outer join PARTNER P on PR.SKUPINA_ID = P.P' +
        'ARTNER_ID'
      
        '     ,PREMESTITEV PM left outer join VRSTA_CENIKA VC on PM.POGOD' +
        'BA_ID = VC.CENIK_ID and VC.REC_ZDR = 1'
      '     ,GOST G, STR_MESTO SM, TIP_PROSTOR TP, STORITEV S'
      'where PR.OBRAT_ID = SM.STR_MESTO_ID'
      '  and PR.GOST_ID = G.GOST_ID'
      '  and PM.VRSTA_STORITVE = S.VRSTA_STORITVE'
      '  and PM.STORITEV_ID = S.STORITEV_ID'
      '  and PM.TIP_PROSTOR_ID = TP.TIP_PROSTOR_ID'
      '  and PM.VRSTA_PROSTORA = TP.VRSTA_PROSTORA'
      '  and PM.VRSTA_STORITVE = 3'
      '  and PM.STATUS = '#39'A'#39
      '  and PR.PRIJAVA_ID = PM.PRIJAVA_ID'
      '  and PR.GOST_ID = :G_id'
      'order by Prihod desc, Operacija')
    Left = 1164
    Top = 184
    ParamData = <
      item
        DataType = ftFloat
        Name = 'G_id'
        ParamType = ptUnknown
        Value = '308980'
      end
      item
        DataType = ftFloat
        Name = 'G_id'
        ParamType = ptUnknown
      end
      item
        DataType = ftFloat
        Name = 'G_id'
        ParamType = ptUnknown
      end>
    object sqlPromGostOPERACIJA: TStringField
      DisplayLabel = 'Op.'
      FieldName = 'OPERACIJA'
      Size = 1
    end
    object sqlPromGostR_ID: TFloatField
      Alignment = taLeftJustify
      FieldName = 'R_ID'
    end
    object sqlPromGostD_ID: TFloatField
      Alignment = taLeftJustify
      FieldName = 'D_ID'
      Visible = False
    end
    object sqlPromGostP_ID: TFloatField
      FieldName = 'P_ID'
      Visible = False
    end
    object sqlPromGostHOTEL: TStringField
      DisplayLabel = 'Hotel'
      FieldName = 'HOTEL'
      Size = 30
    end
    object sqlPromGostIME_GOSTA: TStringField
      DisplayLabel = 'Ime gosta'
      FieldName = 'IME_GOSTA'
      Size = 50
    end
    object sqlPromGostPRIHOD: TDateTimeField
      DisplayLabel = 'Prihod'
      DisplayWidth = 10
      FieldName = 'PRIHOD'
      DisplayFormat = 'dd.mm.yyyy'
    end
    object sqlPromGostODHOD: TDateTimeField
      DisplayLabel = 'Odhod'
      DisplayWidth = 10
      FieldName = 'ODHOD'
      DisplayFormat = 'dd.mm.yyyy'
    end
    object sqlPromGostDNI: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Dni'
      FieldName = 'DNI'
    end
    object sqlPromGostTIP_PROSTOR: TStringField
      DisplayLabel = 'Tip prostora'
      FieldName = 'TIP_PROSTOR'
      Size = 30
    end
    object sqlPromGostSOB: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Sob'
      FieldName = 'SOB'
    end
    object sqlPromGostOSEB: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Oseb'
      FieldName = 'OSEB'
    end
    object sqlPromGostPRIJ: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Prij'
      FieldName = 'PRIJ'
    end
    object sqlPromGostOPOMBA: TStringField
      DisplayLabel = 'Opomba'
      DisplayWidth = 200
      FieldName = 'OPOMBA'
      Size = 200
    end
    object sqlPromGostCENIK: TStringField
      DisplayLabel = 'Cenik'
      FieldName = 'CENIK'
      Size = 30
    end
    object sqlPromGostS_ID: TFloatField
      Alignment = taLeftJustify
      FieldName = 'S_ID'
    end
    object sqlPromGostSTORITEV: TStringField
      DisplayLabel = 'Storitev'
      FieldName = 'STORITEV'
      Size = 30
    end
    object sqlPromGostCENA: TFloatField
      DisplayLabel = 'Cena'
      FieldName = 'CENA'
    end
    object sqlPromGostPOG: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Pog.'
      FieldName = 'POG'
    end
    object sqlPromGostPARTNER: TStringField
      DisplayLabel = 'Partner'
      FieldName = 'PARTNER'
      Size = 80
    end
    object sqlPromGostSTATUS_R: TStringField
      DisplayLabel = 'Stat R.'
      FieldName = 'STATUS_R'
      Size = 1
    end
    object sqlPromGostSTATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'STATUS'
      Size = 1
    end
    object sqlPromGostOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
      Visible = False
    end
  end
  object dsPromGost: TDataSource
    DataSet = sqlPromGost
    Left = 1230
    Top = 188
  end
  object sqlPromGost_ms: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select '#39'R'#39' Operacija,'
      '       RD.REZERVACIJA_ID R_ID, RD.DOLOCILO_ID D_ID, 0.0 P_ID,'
      '       SM.NAZIV Hotel, RD.NAZIV_OSEBA Ime_gosta,'
      '       RD.DATUM_ZAC Prihod, RD.DATUM_KON Odhod,'
      
        '       CAST(RD.DATUM_KON as FLOAT) -  CAST(RD.DATUM_ZAC AS FLOAT' +
        ') Dni,'
      
        '       TP.NAZIV Tip_prostor, RD.KOLIKO_SOB Sob, RD.KOLIKO_OSEB O' +
        'seb, RD.KORISTI_OSEB Prij,'
      
        '       SUBSTRING(LTrim(coalesce(R.OPOMBA,'#39#39') + '#39' '#39' + coalesce(RD' +
        '.OPOMBA,'#39#39')),1,200) Opomba,'
      
        '       case when RS.POGODBA_ID is not null then coalesce(VC.NAZI' +
        'V,'#39'Pogodbeni'#39') end Cenik,'
      '       RS.STORITEV_ID S_ID, S.NAZIV Storitev, RS.CENA Cena,'
      '       R.POGODBA_ID Pog, P.NAZIV Partner, RD.OBRAT_ID,'
      '       R.STATUS Status_R, RD.STATUS Status'
      
        'from REZERV_DOLOCILA RD left outer join REZERV_STORITVE RS on RD' +
        '.REZERVACIJA_ID = RS.REZERVACIJA_ID and'
      
        '                                                              RD' +
        '.DOLOCILO_ID = RS.DOLOCILO_ID and'
      
        '                                                              RS' +
        '.VRSTA_STORITVE = 3'
      
        '                        left outer join STORITEV S on RS.VRSTA_S' +
        'TORITVE = S.VRSTA_STORITVE and'
      
        '                                                      RS.STORITE' +
        'V_ID = S.STORITEV_ID'
      
        '                        left outer join VRSTA_CENIKA VC on RS.PO' +
        'GODBA_ID = VC.CENIK_ID and'
      
        '                                                           VC.RE' +
        'C_ZDR = 1'
      
        '     ,REZERVACIJA R left outer join PARTNER P on R.PARTNER_ID = ' +
        'P.PARTNER_ID'
      '     ,STR_MESTO SM, TIP_PROSTOR TP'
      
        '     ,(select REZERVACIJA_ID,DOLOCILO_ID from REZERV_DOLOCILA wh' +
        'ere GOST_ID = :G_id'
      '       union'
      
        '       select REZERVACIJA_ID,POSTAVKA_ID as DOLOCILO_ID from PRI' +
        'JAVA where GOST_ID = :G_id) RG'
      'where RD.REZERVACIJA_ID = R.REZERVACIJA_ID'
      '  and RD.OBRAT_ID = SM.STR_MESTO_ID'
      '  and RD.TIP_PROSTORA = TP.TIP_PROSTOR_ID'
      '  and RD.VRSTA_PROSTORA = TP.VRSTA_PROSTORA'
      '  and RD.REZERVACIJA_ID = RG.REZERVACIJA_ID'
      '  and RD.DOLOCILO_ID = RG.DOLOCILO_ID'
      'union'
      'select '#39'P'#39' Operacija,'
      
        '       PR.REZERVACIJA_ID R_ID, PR.POSTAVKA_ID D_ID, PR.PRIJAVA_I' +
        'D P_ID,'
      '       SM.NAZIV Hotel, G.NAZIV Ime_gosta,'
      
        '       CAST(ROUND(CAST(PR.DAT_PRI AS FLOAT),0,1) AS DATETIME) Pr' +
        'ihod, PR.DAT_ODH Odhod,'
      
        '       CAST(PR.DAT_ODH as FLOAT) -  ROUND(CAST(PR.DAT_PRI AS FLO' +
        'AT),0,1)  Dni,'
      '       TP.NAZIV Tip_prostor, 1.0 Sob, 1.0 Oseb, 1.0 Prij,'
      '       SUBSTRING(coalesce(PR.OPOMBA,'#39#39'),1,200) Opomba,'
      
        '       coalesce(VC.NAZIV,'#39'Pogodbeni'#39') Cenik, PM.STORITEV_ID S_ID' +
        ', S.NAZIV Storitev, PM.CENA_SIT Cena,'
      '       PM.POGODBA_ID Pog, P.NAZIV Partner, PR.OBRAT_ID,'
      '       PR.PRIJAVLJEN Status_R, PM.PRIJAVLJEN Status'
      
        'from PRIJAVA PR left outer join PARTNER P on PR.SKUPINA_ID = P.P' +
        'ARTNER_ID'
      
        '     ,PREMESTITEV PM left outer join VRSTA_CENIKA VC on PM.POGOD' +
        'BA_ID = VC.CENIK_ID and VC.REC_ZDR = 1'
      '     ,GOST G, STR_MESTO SM, TIP_PROSTOR TP, STORITEV S'
      'where PR.OBRAT_ID = SM.STR_MESTO_ID'
      '  and PR.GOST_ID = G.GOST_ID'
      '  and PM.VRSTA_STORITVE = S.VRSTA_STORITVE'
      '  and PM.STORITEV_ID = S.STORITEV_ID'
      '  and PM.TIP_PROSTOR_ID = TP.TIP_PROSTOR_ID'
      '  and PM.VRSTA_PROSTORA = TP.VRSTA_PROSTORA'
      '  and PM.VRSTA_STORITVE = 3'
      '  and PM.STATUS = '#39'A'#39
      '  and PR.PRIJAVA_ID = PM.PRIJAVA_ID'
      '  and PR.GOST_ID = :G_id'
      'order by Prihod desc, Operacija')
    Left = 1314
    Top = 184
    ParamData = <
      item
        DataType = ftFloat
        Name = 'G_id'
        ParamType = ptUnknown
        Value = '308980'
      end
      item
        DataType = ftFloat
        Name = 'G_id'
        ParamType = ptUnknown
      end
      item
        DataType = ftFloat
        Name = 'G_id'
        ParamType = ptUnknown
      end>
  end
  object sqlCall_LOG: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select L.TEL, L.DATUM, L.IME_GOSTA, L.GOST_ID, L.OPOMBA,'
      '       O.NAZIV'
      
        'from CALL_C_LOG L left outer join OSEBJE O on L.OSEBA_ID = O.OSE' +
        'BA_ID'
      'where L.TEL = :Tel'
      'order by L.TEL, L.DATUM desc'
      '')
    Left = 1220
    Top = 448
    ParamData = <
      item
        DataType = ftString
        Name = 'Tel'
        ParamType = ptUnknown
      end>
    object sqlCall_LOGTEL: TStringField
      DisplayLabel = 'Telefon'
      DisplayWidth = 20
      FieldName = 'TEL'

      Size = 50
    end
    object sqlCall_LOGDATUM: TDateTimeField
      DisplayLabel = 'Datum'
      FieldName = 'DATUM'

      DisplayFormat = 'dd.mm.yyyy hh:nn'
    end
    object sqlCall_LOGIME_GOSTA: TStringField
      DisplayLabel = 'Ime gosta'
      DisplayWidth = 30
      FieldName = 'IME_GOSTA'

      Size = 50
    end
    object sqlCall_LOGGOST_ID: TFloatField
      DisplayLabel = 'Gost id'
      FieldName = 'GOST_ID'

    end
    object sqlCall_LOGOPOMBA: TMemoField
      DisplayLabel = 'Opomba'
      DisplayWidth = 50
      FieldName = 'OPOMBA'

      BlobType = ftMemo
      Size = 500
    end
    object sqlCall_LOGNAZIV: TStringField
      DisplayLabel = 'Oseba'
      DisplayWidth = 30
      FieldName = 'NAZIV'

      Size = 50
    end
  end
  object dsCall_LOG: TDataSource
    DataSet = sqlCall_LOG
    Left = 1300
    Top = 448
  end
  object cxPropertiesStore1: TcxPropertiesStore
    Components = <>
    StorageName = 'cxPropertiesStore1'
    Left = 552
    Top = 46
  end
  object sqlPon_brez_invr: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT '
      '    CENIK.OBRAT_ID,'
      '    SUBSTR(D.NAZIV,1,3) as DEST,'
      '    H.NAZIV AS NAZIV_OBRAT,'
      '    CENIK.POGODBA_ID,'
      '    COALESCE(POGODBA.POG_PARTNER_ID, 0) AS PARTNER_ID,'
      '    STORITEV.VRSTA_STORITVE,'
      '    STORITEV.STORITEV_ID,'
      
        '    DECODE(SIGN(999000 - CENIK.POGODBA_ID),1,TO_CHAR(CENIK.POGOD' +
        'BA_ID)||'#39'-'#39'||POGODBA.KON_OSEBA,VCE.NAZIV) as CENIK_OPIS,'
      '    VCE.TIP_GOST_ID, VCE.TIP_PROGRAM_ID, VCE.TIP_PK_ID,'
      
        '    COALESCE(NAZIVI_STOR.NAZIV, STORITEV.NAZIV) AS NAZIV_STORITV' +
        'E,'
      '    TIP_PROSTOR.TIP_PROSTOR_ID,'
      
        '    COALESCE(NAZIVI_TP.NAZIV, TIP_PROSTOR.NAZIV) AS NATIV_TIP_PR' +
        'OSTORA,'
      '    MIN(CENIK.CENIK_AI) AS CENIK_AI,'
      
        '    MIN(CENIK.DAT_VELJ_OD) VELJA_OD, MAX(CENIK.DAT_VELJ_DO) VELJ' +
        'A_DO,'
      '    COALESCE(CENIK_SEST.KOLICINA, 1) AS KOL_PAKET,'
      
        '    ROUND(AVG(CENIK_VR.CENA) / COALESCE(CENIK_SEST.KOLICINA, 1),' +
        '4) AS CENA, --povpre'#269'na, ker je cenik lahko lomljen '
      '    ROUND(AVG(CENIK_VR.CENA),4) CENA_IZ_CENIKA,'
      '    COALESCE(STORITEV.CENA_NA_SOBO, 0) AS CENA_NA_SOBO,'
      '    COALESCE(STORITEV.ODBITEK_DAN, 0) AS ODBITEK_DAN,'
      '    COALESCE(STORITEV.OBLIKA_PAKETA, 0) AS OBLIKA_PAKETA,'
      '    TIP_PROSTOR.KATEGORIJA_ID,'
      '    COALESCE(TIP_PROSTOR.SKUPINA_ID, 0) AS SKUPINA_ID,'
      '    COALESCE(TIP_PROSTOR.LEGA_ID, 0) AS LEGA_ID,'
      '    COALESCE(S.SERVICE,'#39'--'#39') AS SERVICE,'
      '    COALESCE(S.OBROKI,'#39'000'#39') AS OBROKI,'
      '    HSK.HOTEL_ID,'
      '    0.0 as PROSTIH,'
      '    COALESCE(STORITEV.CENA_SU, 1) AS MIN_OSEB,'
      '    CASE'
      '      WHEN COALESCE(STORITEV.CENA_SU, 1) = 1 THEN 1'
      '      ELSE TIP_PROSTOR.ST_LEZISC + TIP_PROSTOR.ST_POM_LEZISC'
      '    END AS MAX_OSEB '
      '  FROM '
      '    (/* DAN ****************************************/'
      '    SELECT '
      '      :DatumOd + I AS DATUM'
      '    FROM ENUM '
      '    WHERE I < :StNocitev'
      '    ) DAN '
      '    /* end DAN ***************************************/'
      '    INNER JOIN (('
      
        '                SELECT CENIK.POGODBA_ID, CENIK.OBRAT_ID, CENIK.D' +
        'AT_VELJ_OD, CENIK.VRSTA_STORITVE, CENIK.STORITEV_ID, CENIK.NAZIV' +
        ', '
      
        '                       CTERM.DAT_VELJ_DO, CENIK.CENIK_AI, CENIK.' +
        'TT_VKLJUCENA, CENIK.WEB, CENIK.M_ACCESS '
      '                FROM CENIK,'
      '                (SELECT  PRVA.POGODBA_ID, PRVA.OBRAT_ID,'
      '                        PRVA.DAT_VELJ_OD AS DAT_VELJ_OD,'
      
        '                        MIN(NVL(DRUGA.DAT_VELJ_OD-1,:DatumOd + :' +
        'StNocitev - 1)) as DAT_VELJ_DO'
      '                FROM'
      '                ('
      
        '                SELECT POGODBA_ID,OBRAT_ID,MAX(DAT_VELJ_OD) AS D' +
        'AT_VELJ_OD FROM CENIK'
      '                WHERE DAT_VELJ_OD <= :DatumOd'
      '                  AND VRSTA_STORITVE = 3'
      '                  AND POGODBA_ID IN (999999,999998)'
      '                  AND POGODBA_ID > :MEJNI_CENIK_ID'
      '                GROUP BY POGODBA_ID,OBRAT_ID'
      '                UNION'
      
        '                SELECT DISTINCT POGODBA_ID,OBRAT_ID,DAT_VELJ_OD ' +
        'FROM CENIK'
      
        '                WHERE DAT_VELJ_OD BETWEEN :DatumOd + 1 AND :Datu' +
        'mOd + :StNocitev - 1'
      '                  AND VRSTA_STORITVE = 3'
      '                  AND POGODBA_ID IN (999999,999998)'
      '                  AND POGODBA_ID > :MEJNI_CENIK_ID'
      '                ) PRVA,'
      '                ('
      
        '                SELECT DISTINCT POGODBA_ID,OBRAT_ID,DAT_VELJ_OD ' +
        'FROM CENIK '
      
        '                WHERE DAT_VELJ_OD BETWEEN :DatumOd + 1 AND :Datu' +
        'mOd + :StNocitev - 1 '
      '                  AND VRSTA_STORITVE = 3 '
      '                  AND POGODBA_ID IN (999999,999998) '
      '                  AND POGODBA_ID > :MEJNI_CENIK_ID'
      '                ) DRUGA'
      '                WHERE DRUGA.DAT_VELJ_OD(+) > PRVA.DAT_VELJ_OD'
      '                  AND PRVA.POGODBA_ID = DRUGA.POGODBA_ID(+)  '
      '                  AND PRVA.OBRAT_ID = DRUGA.OBRAT_ID(+)'
      
        '                GROUP BY PRVA.POGODBA_ID, PRVA.OBRAT_ID, PRVA.DA' +
        'T_VELJ_OD'
      '                ) CTERM'
      '                WHERE CENIK.POGODBA_ID = CTERM.POGODBA_ID'
      '                  AND CENIK.OBRAT_ID = CTERM.OBRAT_ID'
      '                  AND CENIK.DAT_VELJ_OD = CTERM.DAT_VELJ_OD'
      
        '                  AND CENIK.VRSTA_STORITVE = 3                  ' +
        '                         --Bivanja '
      '                  AND CENIK.POGODBA_ID IN (999999,999998)'
      '                  AND CENIK.POGODBA_ID > :MEJNI_CENIK_ID'
      '                )'
      '                UNION'
      
        '                SELECT CENIK.POGODBA_ID, CENIK.OBRAT_ID, CENIK.D' +
        'AT_VELJ_OD, CENIK.VRSTA_STORITVE, CENIK.STORITEV_ID, CENIK.NAZIV' +
        ', '
      
        '                       CENIK.DAT_VELJ_DO, CENIK.CENIK_AI, CENIK.' +
        'TT_VKLJUCENA, CENIK.WEB, CENIK.M_ACCESS '
      '                FROM CENIK'
      
        '                WHERE CENIK.VRSTA_STORITVE = 3                  ' +
        '                         --Bivanja '
      '                  AND CENIK.POGODBA_ID NOT IN (999999,999998)'
      '                  AND CENIK.POGODBA_ID > :MEJNI_CENIK_ID'
      '                ) CENIK'
      '           ON CENIK.DAT_VELJ_OD <= DAN.DATUM '
      '          AND CENIK.DAT_VELJ_DO >= DAN.DATUM'
      '    INNER JOIN VRSTA_CENIKA VCE'
      
        '      ON VCE.CENIK_ID = DECODE(SIGN(:MAX_POG_CENIK - CENIK.POGOD' +
        'BA_ID),1,:MAX_POG_CENIK,CENIK.POGODBA_ID)'
      
        '        AND VCE.REC_ZDR = 1                                     ' +
        '               --Cenik za recepcijo'
      '        AND VCE.VRSTA in (:VRSTA_CENIKA_replace)'
      '        AND (COALESCE(VCE.PONUDBA,1) = :PONUDBA OR 0 = :PONUDBA)'
      
        '        AND (:DatumDo - :DatumOd + 1) BETWEEN COALESCE(VCE.NOCIT' +
        'EV_MIN, 1) AND COALESCE(VCE.NOCITEV_MAX, 60)                    ' +
        '    '
      '    INNER JOIN CENIK_VR '
      '      ON CENIK_VR.SES_CENIK_AI = CENIK.CENIK_AI'
      '        AND CENIK_VR.VALUTA_ID = 978'
      '    INNER JOIN CENIK_SEST '
      '      ON CENIK_SEST.CENIK_AI = CENIK.CENIK_AI'
      
        '        AND CENIK_SEST.VRSTA_STORITVE = 1                       ' +
        '               --1=Prostor (Samo dele'#382' na noeitev)'
      '    INNER JOIN STORITEV '
      '      ON STORITEV.STORITEV_ID = CENIK.STORITEV_ID '
      
        '        AND STORITEV.VRSTA_STORITVE = CENIK.VRSTA_STORITVE      ' +
        '               --3=Bivanje'
      '    LEFT OUTER JOIN STR_MESTO'
      '      ON STR_MESTO.STR_MESTO_ID = CENIK.OBRAT_ID'
      '    LEFT OUTER JOIN STORITEV_NAZIVI NAZIVI_STOR'
      '      ON NAZIVI_STOR.JEZIKOVNA_SKUPINA = 2'
      '       AND NAZIVI_STOR.VRSTA_STORITVE = CENIK.VRSTA_STORITVE'
      '       AND NAZIVI_STOR.STORITEV_ID = CENIK.STORITEV_ID'
      
        '       AND (NAZIVI_STOR.FIRMA = 0 OR NAZIVI_STOR.FIRMA = STR_MES' +
        'TO.FIRMA)'
      '    LEFT OUTER JOIN POGODBA'
      '      ON POGODBA.POGODBA_ID = CENIK.POGODBA_ID'
      '    LEFT OUTER JOIN'
      '      (/* S - storitev ****************************************/'
      '      SELECT'
      '        CASE O.ZAJTRK + O.KOSILO + O.VECERJA'
      '          WHEN 3 THEN '#39'FB'#39
      '          WHEN 2 THEN '#39'HB'#39
      '          WHEN 1 THEN '#39'BB'#39
      '          WHEN 0 THEN '#39'RE'#39
      '          ELSE NULL '
      '        END AS SERVICE,'
      '        O.ZAJTRK || O.KOSILO || O.VECERJA AS OBROKI,'
      '        O.CENIK_AI'
      '      FROM '
      '        (/* O - obroki ****************************************/'
      '        SELECT '
      
        '          SUM(CASE STORITEV.TIP_OBROK WHEN '#39'Z'#39' THEN 1 ELSE 0 END' +
        ') AS ZAJTRK,'
      
        '          SUM(CASE STORITEV.TIP_OBROK WHEN '#39'K'#39' THEN 1 ELSE 0 END' +
        ') AS KOSILO,'
      
        '          SUM(CASE STORITEV.TIP_OBROK WHEN '#39'V'#39' THEN 1 ELSE 0 END' +
        ') AS VECERJA,'
      '          C.CENIK_AI'
      '        FROM'
      '          CENIK C'
      '          INNER JOIN CENIK_SEST CS'
      '            ON CS.CENIK_AI = C.CENIK_AI'
      '              AND CS.VRSTA_STORITVE = 2'
      '          INNER JOIN STORITEV'
      '            ON STORITEV.STORITEV_ID = CS.STORITEV_ID'
      '              AND STORITEV.VRSTA_STORITVE = CS.VRSTA_STORITVE'
      '        GROUP BY C.CENIK_AI '
      '        ) O'
      
        '        /* end O - obroki **************************************' +
        '**/                 '
      '      ) S'
      
        '      /* end S - storitev **************************************' +
        '**/'
      '      ON S.CENIK_AI = CENIK.CENIK_AI'
      
        '    INNER JOIN (SELECT DISTINCT STORITEV_ID, TIP_PROSTOR_ID FROM' +
        ' TIP_PROSTOR_STORITEV) TIP_PROSTOR_STORITEV'
      '      ON TIP_PROSTOR_STORITEV.STORITEV_ID = CENIK.STORITEV_ID '
      '    INNER JOIN TIP_PROSTOR'
      
        '      ON TIP_PROSTOR.TIP_PROSTOR_ID = TIP_PROSTOR_STORITEV.TIP_P' +
        'ROSTOR_ID'
      
        '        AND TIP_PROSTOR.VRSTA_PROSTORA = 0                      ' +
        '                   --Sobe'
      '        AND TIP_PROSTOR.SKUPINA_ID IN (:SKUPINA_ID_replace)'
      '    LEFT OUTER JOIN STORITEV_NAZIVI NAZIVI_TP'
      '      ON NAZIVI_TP.JEZIKOVNA_SKUPINA = 2'
      '       AND NAZIVI_TP.VRSTA_STORITVE = 95'
      '       AND NAZIVI_TP.STORITEV_ID = TIP_PROSTOR.TIP_PROSTOR_ID'
      
        '       AND (NAZIVI_TP.FIRMA = 0 OR NAZIVI_TP.FIRMA = STR_MESTO.F' +
        'IRMA)'
      '    INNER JOIN HOTEL_STRM_KAT HSK'
      '      ON HSK.KATEGORIJA_ID = TIP_PROSTOR.KATEGORIJA_ID'
      '        AND HSK.STR_MESTO_ID = CENIK.OBRAT_ID'
      '        AND HSK.HOTEL_ID IN (:HOTEL_ID_replace)'
      '    INNER JOIN HOTELI H'
      '      ON H.HOTEL_ID = HSK.HOTEL_ID'
      '        AND H.DESTINACIJA_ID IN (:DESTINACIJA_ID_replace)'
      '    INNER JOIN DESTINACIJE D'
      '      ON D.DESTINACIJA_ID = H.DESTINACIJA_ID'
      
        '  WHERE :StNocitev BETWEEN CENIK_SEST.KOLICINA AND CASE WHEN CEN' +
        'IK_SEST.KOLICINA = 1 THEN 255 ELSE CENIK_SEST.KOLICINA END'
      
        '    AND (COALESCE(S.SERVICE,'#39'--'#39') IN (:POSTREZBA_replace) OR '#39'-1' +
        #39' IN (:POSTREZBA_replace))'
      '  GROUP BY'
      '    CENIK.OBRAT_ID,'
      '    SUBSTR(D.NAZIV,1,3),'
      '    STR_MESTO.FIRMA,'
      '    H.NAZIV,'
      '    CENIK.POGODBA_ID,'
      '    COALESCE(POGODBA.POG_PARTNER_ID, 0),'
      '    STORITEV.VRSTA_STORITVE,'
      '    STORITEV.STORITEV_ID,'
      
        '    DECODE(SIGN(999000 - CENIK.POGODBA_ID),1,TO_CHAR(CENIK.POGOD' +
        'BA_ID)||'#39'-'#39'||POGODBA.KON_OSEBA,VCE.NAZIV),'
      '    VCE.TIP_GOST_ID, VCE.TIP_PROGRAM_ID, VCE.TIP_PK_ID,'
      '    COALESCE(NAZIVI_STOR.NAZIV, STORITEV.NAZIV),'
      '    CENIK_SEST.KOLICINA,'
      '    STORITEV.CENA_NA_SOBO,'
      '    STORITEV.ODBITEK_DAN,'
      '    STORITEV.OBLIKA_PAKETA,'
      '    TIP_PROSTOR.STORITEV_ID_DPL,'
      '    TIP_PROSTOR.TIP_PROSTOR_ID,'
      '    COALESCE(NAZIVI_TP.NAZIV, TIP_PROSTOR.NAZIV),'
      '    TIP_PROSTOR.KATEGORIJA_ID,'
      '    TIP_PROSTOR.SKUPINA_ID,'
      '    TIP_PROSTOR.LEGA_ID,'
      '    COALESCE(S.SERVICE,'#39'--'#39'),'
      '    COALESCE(S.OBROKI,'#39'000'#39'),'
      '    HSK.HOTEL_ID,'
      '    STORITEV.CENA_SU,'
      '    TIP_PROSTOR.ST_LEZISC,'
      '    TIP_PROSTOR.ST_POM_LEZISC')
    Left = 900
    Top = 502
    ParamData = <
      item
        DataType = ftDateTime
        Name = 'DatumOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'StNocitev'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'StNocitev'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'MEJNI_CENIK_ID'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'StNocitev'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'MEJNI_CENIK_ID'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'StNocitev'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'MEJNI_CENIK_ID'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'MEJNI_CENIK_ID'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'MEJNI_CENIK_ID'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'MAX_POG_CENIK'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'MAX_POG_CENIK'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'VRSTA_CENIKA_replace'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'PONUDBA'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'PONUDBA'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumDo'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatumOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftString
        Name = 'SKUPINA_ID_replace'
        ParamType = ptUnknown
      end
      item
        DataType = ftString
        Name = 'HOTEL_ID_replace'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'DESTINACIJA_ID_replace'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'StNocitev'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'POSTREZBA_replace'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'POSTREZBA_replace'
        ParamType = ptUnknown
      end>
  end
end
