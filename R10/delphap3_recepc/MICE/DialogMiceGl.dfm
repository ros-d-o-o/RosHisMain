object dlgMiceGl: TdlgMiceGl
  Left = 0
  Top = 0
  Caption = 'Glava dogodka'
  ClientHeight = 726
  ClientWidth = 901
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poScreenCenter
  OnClose = FormClose
  OnCreate = FormCreate
  OnShow = FormShow
  TextHeight = 16
  object pnlButtons: TPanel
    Left = 0
    Top = 690
    Width = 901
    Height = 36
    Align = alBottom
    TabOrder = 4
    DesignSize = (
      901
      36)
    object btnPotrdi: TcxButton
      Left = 740
      Top = 5
      Width = 75
      Height = 25
      Anchors = [akRight]
      Caption = 'Potrdi'
      LookAndFeel.NativeStyle = True
      OptionsImage.ImageIndex = 3
      OptionsImage.Images = frmStylesRcp.IkoneRcp
      TabOrder = 0
      OnClick = btnPotrdiClick
    end
    object btnPreklici: TcxButton
      Left = 821
      Top = 5
      Width = 75
      Height = 25
      Anchors = [akRight]
      Cancel = True
      Caption = 'Prekli'#269'i'
      LookAndFeel.NativeStyle = True
      ModalResult = 2
      OptionsImage.ImageIndex = 4
      OptionsImage.Images = frmStylesRcp.IkoneRcp
      TabOrder = 1
      OnClick = btnPrekliciClick
    end
  end
  object pnlData: TPanel
    Left = 0
    Top = 41
    Width = 901
    Height = 396
    Align = alTop
    TabOrder = 1
    object Label6: TLabel
      Left = 72
      Top = 9
      Width = 43
      Height = 16
      Caption = 'Naziv*:'
    end
    object Label1: TLabel
      Left = 7
      Top = 342
      Width = 106
      Height = 16
      Alignment = taRightJustify
      Caption = 'Jezikovna skupina:'
    end
    object Label7: TLabel
      Left = 56
      Top = 69
      Width = 57
      Height = 16
      Alignment = taRightJustify
      Caption = 'Za'#269'etek*:'
    end
    object Label8: TLabel
      Left = 297
      Top = 69
      Width = 47
      Height = 16
      Alignment = taRightJustify
      Caption = 'Konec*:'
    end
    object Label9: TLabel
      Left = 61
      Top = 252
      Width = 52
      Height = 16
      Alignment = taRightJustify
      Caption = 'Pla'#269'nik*:'
    end
    object Label10: TLabel
      Left = 58
      Top = 131
      Width = 55
      Height = 16
      Alignment = taRightJustify
      Caption = 'Partner*:'
      Transparent = True
    end
    object Label38: TLabel
      Left = 32
      Top = 311
      Width = 81
      Height = 16
      Alignment = taRightJustify
      Caption = 'Delovni nalog:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      Transparent = True
    end
    object Label4: TLabel
      Left = 73
      Top = 39
      Width = 41
      Height = 16
      Alignment = taRightJustify
      Caption = 'Status:'
    end
    object Label11: TLabel
      Left = 31
      Top = 373
      Width = 82
      Height = 16
      Alignment = taRightJustify
      Caption = 'Barva v plahti:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      Transparent = True
    end
    object Label12: TLabel
      Left = 13
      Top = 161
      Width = 99
      Height = 16
      Alignment = taRightJustify
      Caption = 'Kontaktna oseba:'
    end
    object Label13: TLabel
      Left = 69
      Top = 191
      Width = 44
      Height = 16
      Alignment = taRightJustify
      Caption = 'Email*:'
    end
    object Label14: TLabel
      Left = 65
      Top = 222
      Width = 48
      Height = 16
      Alignment = taRightJustify
      Caption = 'Telefon:'
    end
    object Label2: TLabel
      Left = 286
      Top = 39
      Width = 133
      Height = 16
      Alignment = taRightJustify
      Caption = 'Datum opcije ponudbe:'
    end
    object Label3: TLabel
      Left = 18
      Top = 102
      Width = 95
      Height = 16
      Alignment = taRightJustify
      Caption = #352't. udele'#382'encev:'
    end
    object Label15: TLabel
      Left = 5
      Top = 282
      Width = 108
      Height = 16
      Alignment = taRightJustify
      Caption = 'Nosilno str. mesto:'
    end
    object edNaziv: TcxDBTextEdit
      Left = 119
      Top = 6
      DataBinding.DataField = 'NAZIV'
      DataBinding.DataSource = dmMICE.dsMICE_gl
      StyleFocused.Color = clWindow
      TabOrder = 0
      Width = 399
    end
    object cbJS: TcxDBLookupComboBox
      Left = 119
      Top = 339
      DataBinding.DataField = 'JEZIKOVNA_SKUPINA'
      DataBinding.DataSource = dmMICE.dsMICE_gl
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'JEZIKOVNA_SKUPINA'
      Properties.ListColumns = <
        item
          Caption = 'ID'
          FieldName = 'JEZIKOVNA_SKUPINA'
        end
        item
          Caption = 'Naziv obrata'
          FieldName = 'NAZIV'
        end>
      Properties.ListFieldIndex = 1
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dmMICE.dsJS
      Style.LookAndFeel.NativeStyle = False
      StyleDisabled.LookAndFeel.NativeStyle = False
      StyleFocused.Color = clWindow
      StyleFocused.LookAndFeel.NativeStyle = False
      StyleHot.LookAndFeel.NativeStyle = False
      StyleReadOnly.LookAndFeel.NativeStyle = False
      TabOrder = 23
      Width = 140
    end
    object dtStart: TcxDBDateEdit
      Left = 119
      Top = 66
      DataBinding.DataField = 'DATUM_URA_OD'
      DataBinding.DataSource = dmMICE.dsMICE_gl
      Properties.DateButtons = [btnClear, btnNow]
      Properties.DisplayFormat = 'dd.mm.yyyy hh:nn'
      Properties.Kind = ckDateTime
      StyleFocused.Color = clHighlightText
      TabOrder = 4
      OnExit = dtStartExit
      OnKeyPress = dtStartKeyPress
      Width = 140
    end
    object dtEnd: TcxDBDateEdit
      Left = 350
      Top = 66
      DataBinding.DataField = 'DATUM_URA_DO'
      DataBinding.DataSource = dmMICE.dsMICE_gl
      Properties.DateButtons = [btnClear, btnNow]
      Properties.DisplayFormat = 'dd.mm.yyyy hh:nn'
      Properties.Kind = ckDateTime
      StyleFocused.Color = clHighlightText
      TabOrder = 5
      OnExit = dtEndExit
      OnKeyPress = dtStartKeyPress
      Width = 140
    end
    object edPlacnik_ID: TcxTextEdit
      Left = 119
      Top = 249
      TabStop = False
      Properties.Alignment.Horz = taRightJustify
      Properties.ReadOnly = True
      Style.LookAndFeel.NativeStyle = False
      StyleDisabled.LookAndFeel.NativeStyle = False
      StyleFocused.Color = clWindow
      StyleFocused.LookAndFeel.NativeStyle = False
      StyleHot.LookAndFeel.NativeStyle = False
      StyleReadOnly.LookAndFeel.NativeStyle = False
      TabOrder = 14
      OnKeyDown = edPlacnik_IDKeyDown
      Width = 75
    end
    object edPlacnik_IME: TcxTextEdit
      Left = 194
      Top = 249
      TabStop = False
      Properties.ReadOnly = True
      Style.LookAndFeel.NativeStyle = False
      StyleDisabled.LookAndFeel.NativeStyle = False
      StyleFocused.Color = clWindow
      StyleFocused.LookAndFeel.NativeStyle = False
      StyleHot.LookAndFeel.NativeStyle = False
      StyleReadOnly.LookAndFeel.NativeStyle = False
      TabOrder = 15
      OnKeyDown = edPlacnik_IDKeyDown
      Width = 270
    end
    object btnSelectPLACNIK: TcxButton
      Left = 468
      Top = 249
      Width = 22
      Height = 22
      Caption = 'Po'#269'isti'
      LookAndFeel.NativeStyle = False
      OptionsImage.ImageIndex = 374
      OptionsImage.Images = frmStylesRcp.IkoneRcp
      PaintStyle = bpsGlyph
      TabOrder = 16
      OnClick = btnSelectPLACNIKClick
    end
    object btnClearPLACNIK: TcxButton
      Left = 496
      Top = 249
      Width = 22
      Height = 22
      Caption = 'Po'#269'isti'
      LookAndFeel.NativeStyle = False
      OptionsImage.ImageIndex = 5
      OptionsImage.Images = frmStylesRcp.IkoneRcp
      PaintStyle = bpsGlyph
      TabOrder = 17
      OnClick = btnClearPLACNIKClick
    end
    object edPartner_ID: TcxTextEdit
      Left = 119
      Top = 128
      TabStop = False
      Properties.Alignment.Horz = taRightJustify
      Properties.ReadOnly = True
      Style.LookAndFeel.NativeStyle = False
      StyleDisabled.LookAndFeel.NativeStyle = False
      StyleFocused.Color = clWindow
      StyleFocused.LookAndFeel.NativeStyle = False
      StyleHot.LookAndFeel.NativeStyle = False
      StyleReadOnly.LookAndFeel.NativeStyle = False
      TabOrder = 7
      OnKeyDown = edPartner_IDKeyDown
      Width = 75
    end
    object edPartner_IME: TcxTextEdit
      Left = 194
      Top = 128
      TabStop = False
      Properties.ReadOnly = True
      Style.LookAndFeel.NativeStyle = False
      StyleDisabled.LookAndFeel.NativeStyle = False
      StyleFocused.Color = clWindow
      StyleFocused.LookAndFeel.NativeStyle = False
      StyleHot.LookAndFeel.NativeStyle = False
      StyleReadOnly.LookAndFeel.NativeStyle = False
      TabOrder = 8
      OnKeyDown = edPartner_IDKeyDown
      Width = 270
    end
    object btnSelectPARTNER: TcxButton
      Left = 468
      Top = 128
      Width = 22
      Height = 22
      Caption = 'Po'#269'isti'
      LookAndFeel.NativeStyle = False
      OptionsImage.ImageIndex = 374
      OptionsImage.Images = frmStylesRcp.IkoneRcp
      PaintStyle = bpsGlyph
      TabOrder = 9
      OnClick = btnSelectPARTNERClick
    end
    object btnClearPARTNER: TcxButton
      Left = 496
      Top = 128
      Width = 22
      Height = 22
      Caption = 'Po'#269'isti'
      LookAndFeel.NativeStyle = False
      OptionsImage.ImageIndex = 5
      OptionsImage.Images = frmStylesRcp.IkoneRcp
      PaintStyle = bpsGlyph
      TabOrder = 10
      OnClick = btnClearPARTNERClick
    end
    object cbStatus: TcxDBLookupComboBox
      Left = 119
      Top = 36
      DataBinding.DataField = 'STATUS'
      DataBinding.DataSource = dmMICE.dsMICE_gl
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'status_id'
      Properties.ListColumns = <
        item
          FieldName = 'status_opis'
        end>
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dmMICE.dsGlStatus
      Properties.OnChange = cbStatusPropertiesChange
      Style.LookAndFeel.NativeStyle = False
      StyleDisabled.LookAndFeel.NativeStyle = False
      StyleFocused.Color = clWindow
      StyleFocused.LookAndFeel.NativeStyle = False
      StyleHot.LookAndFeel.NativeStyle = False
      StyleReadOnly.LookAndFeel.NativeStyle = False
      TabOrder = 1
      Width = 140
    end
    object clrBarva: TcxDBColorComboBox
      Left = 119
      Top = 369
      DataBinding.DataField = 'BARVA'
      DataBinding.DataSource = dmMICE.dsMICE_gl
      Properties.CustomColors = <
        item
          Color = 16033476
        end
        item
          Color = 14982788
        end
        item
          Color = 8689404
        end
        item
          Color = 12897956
        end
        item
          Color = 7661308
        end
        item
          Color = 13952740
        end
        item
          Color = 8703700
        end
        item
          Color = 6610596
        end
        item
          Color = 13952740
        end
        item
          Color = 16051844
        end
        item
          Color = 7649020
        end>
      Properties.DefaultDescription = 'Barva ni izbrana'
      Properties.ShowDescriptions = False
      StyleFocused.Color = clHighlightText
      StyleHot.Color = clHighlightText
      TabOrder = 24
      Width = 140
    end
    object edKon_oseba: TcxDBTextEdit
      Left = 119
      Top = 158
      DataBinding.DataField = 'KON_OSEBA'
      DataBinding.DataSource = dmMICE.dsMICE_gl
      StyleFocused.Color = clWindow
      TabOrder = 11
      Width = 399
    end
    object edKon_email: TcxDBTextEdit
      Left = 119
      Top = 188
      DataBinding.DataField = 'KON_EMAIL'
      DataBinding.DataSource = dmMICE.dsMICE_gl
      StyleFocused.Color = clWindow
      TabOrder = 12
      OnExit = edKon_emailExit
      Width = 399
    end
    object edKon_telefon: TcxDBTextEdit
      Left = 119
      Top = 219
      DataBinding.DataField = 'KON_TEL'
      DataBinding.DataSource = dmMICE.dsMICE_gl
      StyleFocused.Color = clWindow
      TabOrder = 13
      OnExit = edKon_emailExit
      Width = 399
    end
    object edDN_ID: TcxTextEdit
      Left = 119
      Top = 309
      TabStop = False
      Properties.Alignment.Horz = taRightJustify
      Properties.ReadOnly = True
      Style.LookAndFeel.NativeStyle = False
      StyleDisabled.LookAndFeel.NativeStyle = False
      StyleFocused.Color = clWindow
      StyleFocused.LookAndFeel.NativeStyle = False
      StyleHot.LookAndFeel.NativeStyle = False
      StyleReadOnly.LookAndFeel.NativeStyle = False
      TabOrder = 19
      OnKeyDown = edDN_IDKeyDown
      Width = 75
    end
    object edDN_IME: TcxTextEdit
      Left = 194
      Top = 309
      TabStop = False
      Properties.ReadOnly = True
      Style.LookAndFeel.NativeStyle = False
      StyleDisabled.LookAndFeel.NativeStyle = False
      StyleFocused.Color = clWindow
      StyleFocused.LookAndFeel.NativeStyle = False
      StyleHot.LookAndFeel.NativeStyle = False
      StyleReadOnly.LookAndFeel.NativeStyle = False
      TabOrder = 20
      OnKeyDown = edDN_IDKeyDown
      Width = 270
    end
    object btnSelectDN: TcxButton
      Left = 468
      Top = 309
      Width = 22
      Height = 22
      Caption = 'Po'#269'isti'
      LookAndFeel.NativeStyle = False
      OptionsImage.ImageIndex = 374
      OptionsImage.Images = frmStylesRcp.IkoneRcp
      PaintStyle = bpsGlyph
      TabOrder = 21
      OnClick = btnSelectDNClick
    end
    object btnClearDN: TcxButton
      Left = 496
      Top = 309
      Width = 22
      Height = 22
      Caption = 'Po'#269'isti'
      LookAndFeel.NativeStyle = False
      OptionsImage.ImageIndex = 5
      OptionsImage.Images = frmStylesRcp.IkoneRcp
      PaintStyle = bpsGlyph
      TabOrder = 22
      OnClick = btnClearDNClick
    end
    object chkVidnoNaPlahti: TcxDBCheckBox
      Left = 273
      Top = 373
      Caption = 'Vidno na plahti'
      DataBinding.DataField = 'PRIKAZ_NA_PLAHTI_DANE'
      DataBinding.DataSource = dmMICE.dsMICE_gl
      Properties.Alignment = taLeftJustify
      Properties.DisplayChecked = '1'
      Properties.DisplayUnchecked = '0'
      Properties.NullStyle = nssUnchecked
      Properties.ValueChecked = '1'
      Properties.ValueUnchecked = '0'
      Style.TransparentBorder = False
      TabOrder = 25
    end
    object dtOpcija: TcxDBDateEdit
      Left = 425
      Top = 36
      DataBinding.DataField = 'DATUM_OPCIJE'
      DataBinding.DataSource = dmMICE.dsMICE_gl
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'dd.mm.yyyy'
      StyleFocused.Color = clHighlightText
      TabOrder = 2
      OnKeyPress = dtStartKeyPress
      Width = 93
    end
    object imgStatus: TcxImage
      Left = 262
      Top = 38
      TabStop = False
      Properties.GraphicClassName = 'TdxPNGImage'
      Properties.GraphicTransparency = gtTransparent
      TabOrder = 3
      Transparent = True
      Height = 20
      Width = 20
    end
    object edStOseb: TcxDBTextEdit
      Left = 119
      Top = 98
      DataBinding.DataField = 'ST_OSEB'
      DataBinding.DataSource = dmMICE.dsMICE_gl
      StyleFocused.Color = clWindow
      TabOrder = 6
      Width = 75
    end
    object cbStrMesto: TcxDBExtLookupComboBox
      Left = 119
      Top = 279
      DataBinding.DataField = 'STRM_ID'
      DataBinding.DataSource = dmMICE.dsMICE_gl
      Properties.ClearKey = 46
      Properties.DropDownAutoSize = True
      Properties.DropDownListStyle = lsFixedList
      Properties.FocusPopup = True
      Properties.View = dmMICE.StrMestoDest_tv
      Properties.KeyFieldNames = 'STRM_ID'
      Properties.ListFieldItem = dmMICE.StrMestoDest_tvNAZIV
      Style.LookAndFeel.NativeStyle = False
      StyleDisabled.LookAndFeel.NativeStyle = False
      StyleFocused.Color = clHighlightText
      StyleFocused.LookAndFeel.NativeStyle = False
      StyleHot.LookAndFeel.NativeStyle = False
      TabOrder = 18
      Width = 399
    end
    object btPopraviDatume: TcxButton
      Left = 496
      Top = 67
      Width = 22
      Height = 22
      Hint = 'Popravi za'#269'etek in konec dogodka, da bo ustrezal storitvam'
      Caption = 'Po'#269'isti'
      LookAndFeel.NativeStyle = False
      OptionsImage.ImageIndex = 376
      OptionsImage.Images = frmStylesRcp.IkoneRcp
      PaintStyle = bpsGlyph
      ParentShowHint = False
      ShowHint = True
      TabOrder = 26
      OnClick = btPopraviDatumeClick
    end
  end
  object pnlPogodba: TPanel
    Left = 0
    Top = 0
    Width = 901
    Height = 41
    Align = alTop
    TabOrder = 0
    object Label5: TLabel
      Left = 51
      Top = 11
      Width = 62
      Height = 16
      Alignment = taRightJustify
      Caption = 'Pogodba*:'
      Transparent = True
    end
    object lblSkrbnikInfo: TLabel
      Left = 528
      Top = 11
      Width = 77
      Height = 16
      Caption = 'lblSkrbnikInfo'
    end
    object edPogodba_ID: TcxTextEdit
      Left = 119
      Top = 9
      TabStop = False
      Properties.Alignment.Horz = taRightJustify
      Properties.ReadOnly = True
      Style.LookAndFeel.NativeStyle = False
      StyleDisabled.LookAndFeel.NativeStyle = False
      StyleFocused.Color = clWindow
      StyleFocused.LookAndFeel.NativeStyle = False
      StyleHot.LookAndFeel.NativeStyle = False
      StyleReadOnly.LookAndFeel.NativeStyle = False
      TabOrder = 0
      OnKeyDown = edPogodba_IDKeyDown
      Width = 75
    end
    object edPogodba_IME: TcxTextEdit
      Left = 194
      Top = 9
      TabStop = False
      Properties.ReadOnly = True
      Style.LookAndFeel.NativeStyle = False
      StyleDisabled.LookAndFeel.NativeStyle = False
      StyleFocused.Color = clWindow
      StyleFocused.LookAndFeel.NativeStyle = False
      StyleHot.LookAndFeel.NativeStyle = False
      StyleReadOnly.LookAndFeel.NativeStyle = False
      TabOrder = 1
      OnKeyDown = edPogodba_IDKeyDown
      Width = 270
    end
    object btnSelectPOGODBA: TcxButton
      Left = 468
      Top = 9
      Width = 22
      Height = 22
      Caption = 'Po'#269'isti'
      LookAndFeel.NativeStyle = False
      OptionsImage.ImageIndex = 374
      OptionsImage.Images = frmStylesRcp.IkoneRcp
      PaintStyle = bpsGlyph
      TabOrder = 2
      OnClick = btnSelectPOGODBAClick
    end
    object btnClearPOGODBA: TcxButton
      Left = 496
      Top = 9
      Width = 22
      Height = 22
      Caption = 'Po'#269'isti'
      LookAndFeel.NativeStyle = False
      OptionsImage.ImageIndex = 5
      OptionsImage.Images = frmStylesRcp.IkoneRcp
      PaintStyle = bpsGlyph
      TabOrder = 3
      OnClick = btnClearPOGODBAClick
    end
  end
  object cxSplitter1: TcxSplitter
    Left = 0
    Top = 437
    Width = 901
    Height = 8
    Cursor = crHandPoint
    ParentCustomHint = False
    HotZoneClassName = 'TcxSimpleStyle'
    AlignSplitter = salTop
    AllowHotZoneDrag = False
    PositionAfterOpen = 581
    Control = pnlData
    OnAfterOpen = cxSplitter1AfterOpen
    OnAfterClose = cxSplitter1AfterClose
    Color = clGradientActiveCaption
    ShowHint = True
    ParentColor = False
    ParentShowHint = False
  end
  object pnlOpombeHTML: TPanel
    Left = 0
    Top = 445
    Width = 901
    Height = 245
    Align = alClient
    TabOrder = 2
    DesignSize = (
      901
      245)
    object pcMiceGlNoga: TPageControl
      Left = 1
      Top = 1
      Width = 899
      Height = 243
      ActivePage = tsOpomba1
      Align = alClient
      TabOrder = 1
      OnChange = pcMiceGlNogaChange
      object tsOpomba1: TTabSheet
        Caption = 'Opomba 1'
      end
      object tsOpomba2: TTabSheet
        Caption = 'Opomba 2'
        ImageIndex = 1
      end
      object tsPlacniki: TTabSheet
        Caption = 'Pla'#269'niki'
        ImageIndex = 2
        object pnlMiceGlPlacniki: TPanel
          Left = 0
          Top = 0
          Width = 891
          Height = 212
          Align = alClient
          BevelOuter = bvNone
          TabOrder = 0
          object grd_mice_gl_placniki: TcxGrid
            Left = 0
            Top = 0
            Width = 891
            Height = 212
            Align = alClient
            TabOrder = 0
            LookAndFeel.NativeStyle = False
            LookAndFeel.ScrollbarMode = sbmClassic
            object grd_mice_gl_placniki_tv: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              FilterBox.CustomizeDialog = False
              ScrollbarAnnotations.CustomAnnotations = <>
              OnCustomDrawCell = grd_mice_gl_placniki_tvCustomDrawCell
              DataController.DataSource = dmMICE.dsMiceGlPlacniki
              DataController.KeyFieldNames = 'MICEGL_AI'
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <>
              DataController.Summary.SummaryGroups = <>
              FilterRow.InfoText = 'Vnesite kriterije iskanja'
              FilterRow.ApplyChanges = fracImmediately
              OptionsCustomize.ColumnFiltering = False
              OptionsCustomize.ColumnGrouping = False
              OptionsData.Deleting = False
              OptionsData.DeletingConfirmation = False
              OptionsData.Inserting = False
              OptionsSelection.HideFocusRectOnExit = False
              OptionsSelection.UnselectFocusedRecordOnExit = False
              OptionsView.NoDataToDisplayInfoText = '<Ni podatkov za prikaz>'
              OptionsView.GroupByBox = False
              OptionsView.Indicator = True
              object grd_mice_gl_placniki_tvMICEGL_AI: TcxGridDBColumn
                DataBinding.FieldName = 'MICEGL_AI'
                Visible = False
              end
              object grd_mice_gl_placniki_tvPLACNIK_ID: TcxGridDBColumn
                Caption = 'Pla'#269'nik ID'
                DataBinding.FieldName = 'PLACNIK_ID'
                Options.Editing = False
              end
              object grd_mice_gl_placniki_tvNAZIV: TcxGridDBColumn
                Caption = 'Pla'#269'nik'
                DataBinding.FieldName = 'NAZIV'
                Options.Editing = False
                Width = 277
              end
              object grd_mice_gl_placniki_tvKON_OSEBA: TcxGridDBColumn
                Caption = 'Kontaktna oseba'
                DataBinding.FieldName = 'KON_OSEBA'
                Width = 154
              end
              object grd_mice_gl_placniki_tvKON_EMAIL: TcxGridDBColumn
                Caption = 'Email naslov'
                DataBinding.FieldName = 'KON_EMAIL'
                Width = 246
              end
              object grd_mice_gl_placniki_tvKON_TEL: TcxGridDBColumn
                Caption = 'Telefon'
                DataBinding.FieldName = 'KON_TEL'
                Width = 119
              end
              object grd_mice_gl_placniki_tvV_UPORABI: TcxGridDBColumn
                DataBinding.FieldName = 'V_UPORABI'
                Visible = False
              end
            end
            object grd_mice_gl_placniki_lv: TcxGridLevel
              GridView = grd_mice_gl_placniki_tv
            end
          end
        end
      end
      object tsPlacila: TTabSheet
        Caption = 'Pla'#269'ila'
        ImageIndex = 3
        object pnlMiceGlPlacila: TPanel
          Left = 0
          Top = 0
          Width = 891
          Height = 212
          Align = alClient
          BevelOuter = bvNone
          TabOrder = 0
          object Panel1: TPanel
            Left = 0
            Top = 0
            Width = 891
            Height = 29
            Align = alTop
            BevelOuter = bvNone
            TabOrder = 0
            object btMicePlaciloUredi: TcxButton
              Left = 87
              Top = 0
              Width = 75
              Height = 25
              Caption = 'Uredi'
              LookAndFeel.NativeStyle = True
              OptionsImage.ImageIndex = 137
              OptionsImage.Images = frmStylesRcp.IkoneRcp
              TabOrder = 1
              OnClick = btMicePlaciloUrediClick
            end
            object btMicePlaciloBrisi: TcxButton
              Left = 168
              Top = 0
              Width = 75
              Height = 25
              Caption = 'Bri'#353'i'
              LookAndFeel.NativeStyle = True
              OptionsImage.ImageIndex = 10
              OptionsImage.Images = frmStylesRcp.IkoneRcp
              TabOrder = 2
              OnClick = btMicePlaciloBrisiClick
            end
            object btMicePlaciloDodaj: TcxButton
              Left = -1
              Top = 0
              Width = 82
              Height = 25
              Caption = 'Dodaj'
              DropDownMenu = pmMicePlacila
              Kind = cxbkOfficeDropDown
              OptionsImage.ImageIndex = 0
              OptionsImage.Images = frmStylesRcp.IkoneRcp
              OptionsImage.Margin = 5
              OptionsImage.Spacing = 5
              TabOrder = 0
              TabStop = False
            end
          end
          object grdPlacila: TcxGrid
            Left = 0
            Top = 29
            Width = 891
            Height = 183
            Align = alClient
            TabOrder = 1
            LookAndFeel.NativeStyle = False
            LookAndFeel.ScrollbarMode = sbmClassic
            object grdPlacila_tv: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              ScrollbarAnnotations.CustomAnnotations = <>
              DataController.DataSource = dmMICE.dsMicePlacila
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <>
              DataController.Summary.SummaryGroups = <>
              OptionsBehavior.CellHints = True
              OptionsData.Deleting = False
              OptionsData.Editing = False
              OptionsData.Inserting = False
              OptionsSelection.CellSelect = False
              OptionsView.NoDataToDisplayInfoText = '<Noben dokument ni bil poslan>'
              OptionsView.ShowEditButtons = gsebAlways
              OptionsView.GroupByBox = False
              OptionsView.Indicator = True
              object grdPlacila_tvTIP_VNOSA_NAZIV: TcxGridDBColumn
                Caption = 'Tip vnosa'
                DataBinding.FieldName = 'TIP_VNOSA_NAZIV'
                Width = 68
              end
              object grdPlacila_tvMICEPLACILO_AI: TcxGridDBColumn
                DataBinding.FieldName = 'MICEPLACILO_AI'
                Visible = False
              end
              object grdPlacila_tvMICEGL_AI: TcxGridDBColumn
                DataBinding.FieldName = 'MICEGL_AI'
                Visible = False
              end
              object grdPlacila_tvPOGODBA_ID: TcxGridDBColumn
                DataBinding.FieldName = 'POGODBA_ID'
                Visible = False
              end
              object grdPlacila_tvPARTNER_ID: TcxGridDBColumn
                Caption = 'Partner ID'
                DataBinding.FieldName = 'PARTNER_ID'
                Width = 71
              end
              object grdPlacila_tvPARTNER_NAZIV: TcxGridDBColumn
                Caption = 'Naziv partnerja'
                DataBinding.FieldName = 'PARTNER_NAZIV'
                Width = 237
              end
              object grdPlacila_tvZAHTEVANO: TcxGridDBColumn
                Caption = 'Zahtevano'
                DataBinding.FieldName = 'ZAHTEVANO'
              end
              object grdPlacila_tvZNESEK: TcxGridDBColumn
                Caption = 'Vpla'#269'ano'
                DataBinding.FieldName = 'ZNESEK'
              end
              object grdPlacila_tvKORISCENO: TcxGridDBColumn
                Caption = 'Kori'#353#269'eno'
                DataBinding.FieldName = 'KORISCENO'
              end
              object grdPlacila_tvDATUM_PLAC: TcxGridDBColumn
                Caption = 'Datum pla'#269'ila'
                DataBinding.FieldName = 'DATUM_PLAC'
                Width = 93
              end
              object grdPlacila_tvFAKTURA_ID: TcxGridDBColumn
                Caption = 'Faktura ID'
                DataBinding.FieldName = 'FAKTURA_ID'
              end
              object grdPlacila_tvVALUTA_ID: TcxGridDBColumn
                Caption = 'Valuta'
                DataBinding.FieldName = 'VALUTA_ID'
                Visible = False
              end
              object grdPlacila_tvSKLIC: TcxGridDBColumn
                Caption = 'Sklic'
                DataBinding.FieldName = 'SKLIC'
                Width = 131
              end
              object grdPlacila_tvOSEBA_ID: TcxGridDBColumn
                Caption = 'Vnesek'
                DataBinding.FieldName = 'OSEBA_ID'
              end
              object grdPlacila_tvDATUM_KREIRANJA: TcxGridDBColumn
                Caption = 'Datum vnosa'
                DataBinding.FieldName = 'DATUM_KREIRANJA'
                Width = 96
              end
              object grdPlacila_tvSPREMENIL_ID: TcxGridDBColumn
                Caption = 'Spremenil'
                DataBinding.FieldName = 'SPREMENIL_ID'
              end
              object grdPlacila_tvDATUM_SPREMEMBE: TcxGridDBColumn
                Caption = 'Datum spremembe'
                DataBinding.FieldName = 'DATUM_SPREMEMBE'
              end
              object grdPlacila_tvTIP_VNOSA: TcxGridDBColumn
                DataBinding.FieldName = 'TIP_VNOSA'
                Visible = False
              end
              object grdPlacila_tvPROCENT: TcxGridDBColumn
                Caption = '% Pla'#269'ila'
                DataBinding.FieldName = 'PROCENT'
              end
              object grdPlacila_tvTEKST: TcxGridDBColumn
                Caption = 'Tekst'
                DataBinding.FieldName = 'TEKST'
              end
              object grdPlacila_tvMGUID: TcxGridDBColumn
                DataBinding.FieldName = 'MGUID'
                Visible = False
              end
            end
            object grdPlacila_lv: TcxGridLevel
              GridView = grdPlacila_tv
            end
          end
        end
      end
    end
    object btMiceGlDodajOp1: TcxButton
      Left = 638
      Top = 1
      Width = 202
      Height = 25
      Anchors = [akTop, akRight]
      Caption = 'Dodaj opombo iz predloge'
      DropDownMenu = pmOpombePredloga
      Kind = cxbkOfficeDropDown
      OptionsImage.ImageIndex = 0
      OptionsImage.Images = frmStylesRcp.IkoneRcp
      OptionsImage.Margin = 5
      OptionsImage.Spacing = 5
      TabOrder = 2
      TabStop = False
    end
    object btRazsiriSkrci: TcxButton
      Left = 846
      Top = 1
      Width = 25
      Height = 22
      Hint = 'Skrij Iskalnik'
      Anchors = [akTop, akRight]
      LookAndFeel.NativeStyle = True
      OptionsImage.ImageIndex = 429
      OptionsImage.Images = frmStylesRcp.IkoneRcp
      TabOrder = 0
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      OnClick = btRazsiriSkrciClick
    end
  end
  object pmMicePlacila: TPopupMenu
    Left = 831
    Top = 58
    object pmniMiceDodajZahtevek: TMenuItem
      Caption = 'Dodaj zahtevek za avans/pla'#269'ilo'
      OnClick = pmniMiceDodajZahtevekClick
    end
    object pmniMiceDodajPlacilo: TMenuItem
      Caption = 'Dodaj pla'#269'ilo'
      OnClick = pmniMiceDodajPlaciloClick
    end
  end
  object pmOpombePredloga: TPopupMenu
    Left = 833
    Top = 118
    object pmOpombepredlogaNASLOV: TMenuItem
      Caption = '>>Naslov<<'
      OnClick = pmOpombepredlogaNASLOVClick
    end
    object MenuItem11: TMenuItem
      Caption = '-'
    end
    object M1: TMenuItem
      Caption = 'M1'
      GroupIndex = 1
    end
    object M2: TMenuItem
      Caption = 'M2'
      GroupIndex = 1
    end
  end
end
