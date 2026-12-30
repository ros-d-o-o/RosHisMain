object dlgMiceVr: TdlgMiceVr
  Left = 0
  Top = 0
  Caption = 'Storitev dogodka'
  ClientHeight = 781
  ClientWidth = 905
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
    Top = 745
    Width = 905
    Height = 36
    Align = alBottom
    TabOrder = 4
    DesignSize = (
      905
      36)
    object btnPotrdi: TcxButton
      Left = 744
      Top = 6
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
      Left = 825
      Top = 6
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
    Top = 77
    Width = 905
    Height = 504
    Align = alTop
    TabOrder = 2
    DesignSize = (
      905
      504)
    object Label7: TLabel
      Left = 46
      Top = 39
      Width = 49
      Height = 16
      Alignment = taRightJustify
      Caption = 'Storitev:'
    end
    object lbTip: TLabel
      Left = 25
      Top = 9
      Width = 69
      Height = 16
      Alignment = taRightJustify
      Caption = 'Tip storitve:'
    end
    object Label8: TLabel
      Left = 9
      Top = 69
      Width = 84
      Height = 16
      Alignment = taRightJustify
      Caption = 'Opis storitve*:'
    end
    object Label9: TLabel
      Left = 36
      Top = 129
      Width = 57
      Height = 16
      Alignment = taRightJustify
      Caption = 'Za'#269'etek*:'
    end
    object Label10: TLabel
      Left = 245
      Top = 129
      Width = 47
      Height = 16
      Alignment = taRightJustify
      Caption = 'Konec*:'
    end
    object Label11: TLabel
      Left = 28
      Top = 159
      Width = 65
      Height = 16
      Alignment = taRightJustify
      Caption = 'Str. mesto:'
    end
    object Label12: TLabel
      Left = 43
      Top = 189
      Width = 51
      Height = 16
      Alignment = taRightJustify
      Caption = 'Lokacija:'
    end
    object Label16: TLabel
      Left = 45
      Top = 247
      Width = 48
      Height = 16
      Alignment = taRightJustify
      Caption = 'Koli'#269'ina:'
    end
    object Label13: TLabel
      Left = 59
      Top = 277
      Width = 34
      Height = 16
      Alignment = taRightJustify
      Caption = 'Cena:'
    end
    object Label14: TLabel
      Left = 50
      Top = 307
      Width = 43
      Height = 16
      Alignment = taRightJustify
      Caption = 'Popust:'
    end
    object Label1: TLabel
      Left = 48
      Top = 337
      Width = 45
      Height = 16
      Alignment = taRightJustify
      Caption = 'Znesek:'
    end
    object lblTarifa: TLabel
      Left = 54
      Top = 368
      Width = 39
      Height = 16
      Alignment = taRightJustify
      Caption = 'Davek:'
    end
    object Label2: TLabel
      Left = 38
      Top = 397
      Width = 55
      Height = 16
      Alignment = taRightJustify
      Caption = 'Partner*:'
      Transparent = True
    end
    object Label3: TLabel
      Left = 41
      Top = 427
      Width = 52
      Height = 16
      Alignment = taRightJustify
      Caption = 'Pla'#269'nik*:'
    end
    object Label4: TLabel
      Left = 9
      Top = 217
      Width = 84
      Height = 16
      Alignment = taRightJustify
      Caption = 'Tip postavitve:'
    end
    object Label5: TLabel
      Left = 226
      Top = 307
      Width = 16
      Height = 16
      Caption = '%,'
    end
    object Label6: TLabel
      Left = 375
      Top = 307
      Width = 23
      Height = 16
      Caption = 'EUR'
    end
    object Label18: TLabel
      Left = 28
      Top = 459
      Width = 65
      Height = 16
      Alignment = taRightJustify
      Caption = 'Prejemniki:'
    end
    object Label19: TLabel
      Left = 375
      Top = 216
      Width = 112
      Height = 16
      Alignment = taRightJustify
      Caption = #352't. sede'#382'ev/stoji'#353#269':'
    end
    object Label20: TLabel
      Left = 27
      Top = 99
      Width = 66
      Height = 16
      Alignment = taRightJustify
      Caption = 'Obr. enota:'
    end
    object cbVir: TcxDBLookupComboBox
      Left = 99
      Top = 36
      DataBinding.DataField = 'MICE_VIR_ID'
      DataBinding.DataSource = dmMICE.dsMICE_vr
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'MICE_VIR_ID'
      Properties.ListColumns = <
        item
          FieldName = 'NAZIV'
        end>
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dmMICE.dsVir
      Properties.OnChange = cbVirPropertiesChange
      Properties.OnEditValueChanged = cbVirPropertiesEditValueChanged
      Style.LookAndFeel.NativeStyle = False
      StyleDisabled.LookAndFeel.NativeStyle = False
      StyleFocused.Color = clWindow
      StyleFocused.LookAndFeel.NativeStyle = False
      StyleHot.LookAndFeel.NativeStyle = False
      StyleReadOnly.LookAndFeel.NativeStyle = False
      TabOrder = 2
      Width = 329
    end
    object edNaziv: TcxDBTextEdit
      Left = 99
      Top = 66
      DataBinding.DataField = 'NAZIV'
      DataBinding.DataSource = dmMICE.dsMICE_vr
      StyleFocused.Color = clWindow
      TabOrder = 3
      Width = 478
    end
    object cbTip: TcxDBLookupComboBox
      Left = 99
      Top = 6
      DataBinding.DataField = 'MICE_TIP_ID'
      DataBinding.DataSource = dmMICE.dsMICE_vr
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'MICE_TIP_ID'
      Properties.ListColumns = <
        item
          FieldName = 'NAZIV'
        end>
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dmMICE.dsTip
      Properties.OnEditValueChanged = cbTipPropertiesEditValueChanged
      Style.LookAndFeel.NativeStyle = False
      StyleDisabled.LookAndFeel.NativeStyle = False
      StyleFocused.Color = clWindow
      StyleFocused.LookAndFeel.NativeStyle = False
      StyleHot.LookAndFeel.NativeStyle = False
      StyleReadOnly.LookAndFeel.NativeStyle = False
      TabOrder = 0
      Width = 329
    end
    object dtEnd: TcxDBDateEdit
      Left = 298
      Top = 126
      DataBinding.DataField = 'DATUM_URA_DO'
      DataBinding.DataSource = dmMICE.dsMICE_vr
      Properties.DateButtons = []
      Properties.DisplayFormat = 'dd.mm.yyyy hh:nn'
      Properties.Kind = ckDateTime
      StyleFocused.Color = clHighlightText
      TabOrder = 5
      OnExit = dtEndExit
      Width = 140
    end
    object dtStart: TcxDBDateEdit
      Left = 99
      Top = 126
      DataBinding.DataField = 'DATUM_URA_OD'
      DataBinding.DataSource = dmMICE.dsMICE_vr
      Properties.DateButtons = []
      Properties.DisplayFormat = 'dd.mm.yyyy hh:nn'
      Properties.Kind = ckDateTime
      StyleFocused.Color = clHighlightText
      TabOrder = 4
      OnExit = dtStartExit
      Width = 140
    end
    object edKolicina: TcxDBCurrencyEdit
      Left = 99
      Top = 244
      DataBinding.DataField = 'KOLICINA'
      DataBinding.DataSource = dmMICE.dsMICE_vr
      Properties.DecimalPlaces = 2
      Properties.DisplayFormat = ',0.##;-,0.##'
      Properties.EditFormat = ',0.00;-,0.00'
      StyleFocused.Color = clHighlightText
      TabOrder = 8
      OnExit = edKolicinaExit
      Width = 121
    end
    object edCena: TcxDBCurrencyEdit
      Left = 99
      Top = 274
      DataBinding.DataField = 'CENA'
      DataBinding.DataSource = dmMICE.dsMICE_vr
      Properties.DisplayFormat = ',0.00;-,0.00'
      Properties.EditFormat = ',0.00;-,0.00'
      StyleFocused.Color = clHighlightText
      TabOrder = 9
      OnExit = edKolicinaExit
      Width = 121
    end
    object edPartner_ID: TcxTextEdit
      Left = 99
      Top = 395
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
      OnKeyDown = edPartner_IDKeyDown
      Width = 75
    end
    object edPartner_IME: TcxTextEdit
      Left = 176
      Top = 395
      TabStop = False
      Properties.ReadOnly = True
      Style.LookAndFeel.NativeStyle = False
      StyleDisabled.LookAndFeel.NativeStyle = False
      StyleFocused.Color = clWindow
      StyleFocused.LookAndFeel.NativeStyle = False
      StyleHot.LookAndFeel.NativeStyle = False
      StyleReadOnly.LookAndFeel.NativeStyle = False
      TabOrder = 15
      OnKeyDown = edPartner_IDKeyDown
      Width = 353
    end
    object btnSelectPARTNER: TcxButton
      Left = 531
      Top = 395
      Width = 22
      Height = 22
      Caption = 'Po'#269'isti'
      Enabled = False
      LookAndFeel.NativeStyle = False
      OptionsImage.ImageIndex = 374
      OptionsImage.Images = frmStylesRcp.IkoneRcp
      PaintStyle = bpsGlyph
      TabOrder = 16
      OnClick = btnSelectPARTNERClick
    end
    object btnClearPARTNER: TcxButton
      Left = 555
      Top = 395
      Width = 22
      Height = 22
      Caption = 'Po'#269'isti'
      Enabled = False
      LookAndFeel.NativeStyle = False
      OptionsImage.ImageIndex = 5
      OptionsImage.Images = frmStylesRcp.IkoneRcp
      PaintStyle = bpsGlyph
      TabOrder = 17
      OnClick = btnClearPARTNERClick
    end
    object edPlacnik_ID: TcxTextEdit
      Left = 99
      Top = 425
      TabStop = False
      Properties.Alignment.Horz = taRightJustify
      Properties.ReadOnly = True
      Style.LookAndFeel.NativeStyle = False
      StyleDisabled.LookAndFeel.NativeStyle = False
      StyleFocused.Color = clWindow
      StyleFocused.LookAndFeel.NativeStyle = False
      StyleHot.LookAndFeel.NativeStyle = False
      StyleReadOnly.LookAndFeel.NativeStyle = False
      TabOrder = 18
      OnKeyDown = edPlacnik_IDKeyDown
      Width = 75
    end
    object edPlacnik_IME: TcxTextEdit
      Left = 176
      Top = 425
      TabStop = False
      Properties.ReadOnly = True
      Style.LookAndFeel.NativeStyle = False
      StyleDisabled.LookAndFeel.NativeStyle = False
      StyleFocused.Color = clWindow
      StyleFocused.LookAndFeel.NativeStyle = False
      StyleHot.LookAndFeel.NativeStyle = False
      StyleReadOnly.LookAndFeel.NativeStyle = False
      TabOrder = 19
      OnKeyDown = edPlacnik_IDKeyDown
      Width = 353
    end
    object btnSelectPLACNIK: TcxButton
      Left = 531
      Top = 425
      Width = 22
      Height = 22
      Caption = 'Po'#269'isti'
      LookAndFeel.NativeStyle = False
      OptionsImage.ImageIndex = 374
      OptionsImage.Images = frmStylesRcp.IkoneRcp
      PaintStyle = bpsGlyph
      TabOrder = 20
      OnClick = btnSelectPLACNIKClick
    end
    object btnClearPLACNIK: TcxButton
      Left = 555
      Top = 425
      Width = 22
      Height = 22
      Caption = 'Po'#269'isti'
      LookAndFeel.NativeStyle = False
      OptionsImage.ImageIndex = 5
      OptionsImage.Images = frmStylesRcp.IkoneRcp
      PaintStyle = bpsGlyph
      TabOrder = 21
      OnClick = btnClearPLACNIKClick
    end
    object cbLokacija: TcxDBLookupComboBox
      Left = 99
      Top = 186
      DataBinding.DataField = 'MICE_LOKACIJA_ID'
      DataBinding.DataSource = dmMICE.dsMICE_vr
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'MICE_LOKACIJA_ID'
      Properties.ListColumns = <
        item
          FieldName = 'NAZIV'
        end>
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dmMICE.dsLokacija
      Style.LookAndFeel.NativeStyle = False
      StyleDisabled.LookAndFeel.NativeStyle = False
      StyleFocused.Color = clWindow
      StyleFocused.LookAndFeel.NativeStyle = False
      StyleHot.LookAndFeel.NativeStyle = False
      StyleReadOnly.LookAndFeel.NativeStyle = False
      TabOrder = 7
      Width = 394
    end
    object cbTarifa: TcxDBLookupComboBox
      Left = 99
      Top = 365
      DataBinding.DataField = 'TARIFA_ID'
      DataBinding.DataSource = dmMICE.dsMICE_vr
      Enabled = False
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'TARIFA_ID'
      Properties.ListColumns = <
        item
          FieldName = 'NAZIV'
        end>
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dmMICE.dsTarifa
      Style.LookAndFeel.NativeStyle = False
      StyleDisabled.LookAndFeel.NativeStyle = False
      StyleFocused.Color = clWindow
      StyleFocused.LookAndFeel.NativeStyle = False
      StyleHot.LookAndFeel.NativeStyle = False
      StyleReadOnly.LookAndFeel.NativeStyle = False
      TabOrder = 13
      Width = 479
    end
    object edPopustProc: TcxDBCurrencyEdit
      Left = 99
      Top = 304
      DataBinding.DataField = 'POPUST_PROCENT'
      DataBinding.DataSource = dmMICE.dsMICE_vr
      Properties.DisplayFormat = ',0.00;-,0.00'
      Properties.EditFormat = ',0.00;-,0.00'
      StyleFocused.Color = clHighlightText
      TabOrder = 10
      OnExit = edPopustProcExit
      Width = 121
    end
    object edPopustVred: TcxDBCurrencyEdit
      Left = 248
      Top = 304
      DataBinding.DataField = 'POPUST_ZNESEK'
      DataBinding.DataSource = dmMICE.dsMICE_vr
      Properties.DisplayFormat = ',0.00;-,0.00'
      Properties.EditFormat = ',0.00;-,0.00'
      StyleFocused.Color = clHighlightText
      TabOrder = 11
      OnExit = edPopustVredExit
      Width = 121
    end
    object edZnesek: TcxDBCurrencyEdit
      Left = 99
      Top = 334
      DataBinding.DataField = 'ZNESEK'
      DataBinding.DataSource = dmMICE.dsMICE_vr
      Properties.DisplayFormat = ',0.00;-,0.00'
      Properties.EditFormat = ',0.00;-,0.00'
      Properties.ReadOnly = True
      StyleFocused.Color = clHighlightText
      TabOrder = 12
      Width = 121
    end
    object Panel1: TPanel
      Left = 583
      Top = 6
      Width = 297
      Height = 59
      Anchors = [akLeft, akTop, akRight]
      TabOrder = 1
      object Label17: TLabel
        Left = 228
        Top = 9
        Width = 65
        Height = 16
        Alignment = taRightJustify
        Caption = #352't. fakture:'
        Visible = False
      end
      object chkFaktura: TcxDBCheckBox
        Left = 8
        Top = 31
        Caption = 'Faktura'
        DataBinding.DataField = 'FAKTURA_DANE'
        DataBinding.DataSource = dmMICE.dsMICE_vr
        Properties.Alignment = taLeftJustify
        Properties.NullStyle = nssUnchecked
        Properties.ValueChecked = '1'
        Properties.ValueUnchecked = '0'
        Style.TransparentBorder = False
        TabOrder = 2
      end
      object chkPonudba: TcxDBCheckBox
        Left = 8
        Top = 5
        Caption = 'Vidno na ponudbi'
        DataBinding.DataField = 'PONUDBA_DANE'
        DataBinding.DataSource = dmMICE.dsMICE_vr
        Properties.Alignment = taLeftJustify
        Properties.NullStyle = nssUnchecked
        Properties.ValueChecked = '1'
        Properties.ValueUnchecked = '0'
        Style.TransparentBorder = False
        TabOrder = 1
      end
      object chkVuporabi: TcxDBCheckBox
        Left = 240
        Top = 8
        Caption = 'V uporabi'
        DataBinding.DataField = 'V_UPORABI'
        DataBinding.DataSource = dmMICE.dsMICE_vr
        Properties.Alignment = taLeftJustify
        Properties.NullStyle = nssUnchecked
        Properties.ValueChecked = '1'
        Properties.ValueUnchecked = '0'
        Style.TransparentBorder = False
        TabOrder = 0
        Visible = False
      end
      object edFakturaID: TcxDBCurrencyEdit
        Left = 75
        Top = 31
        DataBinding.DataField = 'FAKTURA_ID'
        DataBinding.DataSource = dmMICE.dsMICE_vr
        Properties.DisplayFormat = '0'
        Properties.ReadOnly = True
        StyleFocused.Color = clHighlightText
        TabOrder = 3
        Width = 226
      end
    end
    object cbStrMesto: TcxDBExtLookupComboBox
      Left = 99
      Top = 156
      DataBinding.DataField = 'STRM_ID'
      DataBinding.DataSource = dmMICE.dsMICE_vr
      Properties.ClearKey = 46
      Properties.DropDownAutoSize = True
      Properties.DropDownListStyle = lsFixedList
      Properties.FocusPopup = True
      Properties.View = dmMICE.StrMestoDest_tv
      Properties.KeyFieldNames = 'STRM_ID'
      Properties.ListFieldItem = dmMICE.StrMestoDest_tvNAZIV
      Properties.OnEditValueChanged = cbStrMestoPropertiesEditValueChanged
      Style.LookAndFeel.NativeStyle = False
      StyleDisabled.LookAndFeel.NativeStyle = False
      StyleFocused.Color = clHighlightText
      StyleFocused.LookAndFeel.NativeStyle = False
      StyleHot.LookAndFeel.NativeStyle = False
      TabOrder = 6
      Width = 479
    end
    object edtPrejemnikiList: TdxDBTokenEdit
      Left = 99
      Top = 455
      Anchors = [akLeft, akTop, akRight, akBottom]
      AutoSize = False
      DataBinding.DataField = 'PREJEMNIKI'
      DataBinding.DataSource = dmMICE.dsMICE_vr
      ParentFont = False
      Properties.Tokens = <>
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -13
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = [fsBold]
      Style.IsFontAssigned = True
      StyleFocused.Color = clWindow
      TabOrder = 22
      OnKeyDown = edtPrejemnikiListKeyDown
      Height = 43
      Width = 745
    end
    object btnAlarmPrejenikiAdd: TButton
      AlignWithMargins = True
      Left = 848
      Top = 453
      Width = 32
      Height = 25
      Margins.Left = 1
      Margins.Top = 1
      Margins.Right = 1
      Margins.Bottom = 1
      Anchors = [akTop, akRight]
      ImageIndex = 0
      ImageMargins.Left = 5
      Images = frmStylesRcp.IkoneRcp
      TabOrder = 23
      OnClick = btnAlarmPrejenikiAddClick
    end
    object edStevilo: TcxDBCurrencyEdit
      Left = 493
      Top = 213
      DataBinding.DataField = 'STEVILO'
      DataBinding.DataSource = dmMICE.dsMICE_vr
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '0'
      StyleFocused.Color = clHighlightText
      TabOrder = 24
      OnExit = edKolicinaExit
      Width = 85
    end
    object cbKsPoDnevih: TCheckBox
      Left = 444
      Top = 120
      Width = 133
      Height = 30
      Caption = 'Kreiraj storitev po dnevih'
      TabOrder = 25
      WordWrap = True
    end
    object chkVseLokacije: TCheckBox
      Left = 495
      Top = 190
      Width = 82
      Height = 17
      Caption = 'Prika'#382'i vse'
      TabOrder = 26
      OnClick = chkVseLokacijeClick
    end
    object pnlLinkedStor: TPanel
      Left = 583
      Top = 67
      Width = 297
      Height = 382
      Anchors = [akLeft, akTop, akRight]
      TabOrder = 27
      DesignSize = (
        297
        382)
      object btLinkStorDodaj: TButton
        AlignWithMargins = True
        Left = 7
        Top = 5
        Width = 174
        Height = 25
        Margins.Left = 1
        Margins.Top = 1
        Margins.Right = 1
        Margins.Bottom = 1
        Caption = 'Dodaj povezano storitev'
        ImageIndex = 0
        ImageMargins.Left = 5
        Images = frmStylesRcp.IkoneRcp
        TabOrder = 0
        OnClick = btLinkStorDodajClick
      end
      object btLinkStorPocisti: TcxButton
        Left = 267
        Top = 6
        Width = 22
        Height = 22
        Anchors = [akTop, akRight]
        Caption = 'Po'#269'isti povezane storitve'
        LookAndFeel.NativeStyle = False
        OptionsImage.ImageIndex = 5
        OptionsImage.Images = frmStylesRcp.IkoneRcp
        PaintStyle = bpsGlyph
        TabOrder = 1
        OnClick = btLinkStorPocistiClick
      end
      object grdLinkedStor: TcxGrid
        Left = 5
        Top = 34
        Width = 287
        Height = 343
        Anchors = [akLeft, akTop, akRight, akBottom]
        TabOrder = 2
        LookAndFeel.NativeStyle = False
        LookAndFeel.ScrollbarMode = sbmClassic
        object grdLinkedStor_tv: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          ScrollbarAnnotations.CustomAnnotations = <>
          DataController.DataSource = dmMICE.dsPovezaneStoritve
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          OptionsBehavior.CellHints = True
          OptionsData.Deleting = False
          OptionsData.Editing = False
          OptionsData.Inserting = False
          OptionsSelection.CellSelect = False
          OptionsView.NoDataToDisplayInfoText = '<Nobena povezana storitev ni izbrana>'
          OptionsView.ShowEditButtons = gsebAlways
          OptionsView.GroupByBox = False
          OptionsView.Indicator = True
          object grdLinkedStor_tvMICEVR_AI: TcxGridDBColumn
            DataBinding.FieldName = 'MICEVR_AI'
            Visible = False
          end
          object grdLinkedStor_tvMICE_VIR_ID: TcxGridDBColumn
            Caption = 'Storitev ID'
            DataBinding.FieldName = 'MICE_VIR_ID'
          end
          object grdLinkedStor_tvNAZIV_STORITVE: TcxGridDBColumn
            Caption = 'Naziv storitve'
            DataBinding.FieldName = 'NAZIV_STORITVE'
            Width = 300
          end
        end
        object grdLinkedStor_lv: TcxGridLevel
          GridView = grdLinkedStor_tv
        end
      end
      object btLinkStorBrisi: TButton
        AlignWithMargins = True
        Left = 187
        Top = 5
        Width = 30
        Height = 25
        Margins.Left = 1
        Margins.Top = 1
        Margins.Right = 1
        Margins.Bottom = 1
        ImageIndex = 10
        ImageMargins.Left = 5
        Images = frmStylesRcp.IkoneRcp
        TabOrder = 3
        OnClick = btLinkStorBrisiClick
      end
    end
    object cbTipPostavitve: TcxDBLookupComboBox
      Left = 99
      Top = 214
      DataBinding.DataField = 'TIP_POSTAVITVE'
      DataBinding.DataSource = dmMICE.dsMICE_vr
      Properties.KeyFieldNames = 'NAZIV'
      Properties.ListColumns = <
        item
          FieldName = 'NAZIV'
        end>
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dmMICE.dsTipPostNull
      Style.LookAndFeel.NativeStyle = False
      StyleDisabled.LookAndFeel.NativeStyle = False
      StyleFocused.Color = clWindow
      StyleFocused.LookAndFeel.NativeStyle = False
      StyleHot.LookAndFeel.NativeStyle = False
      StyleReadOnly.LookAndFeel.NativeStyle = False
      TabOrder = 28
      Width = 270
    end
    object cbEnota: TcxDBLookupComboBox
      Left = 99
      Top = 96
      Hint = 
        'Glede na izbrano obra'#269'unsko enoto bo izra'#269'unal koli'#269'ini in znese' +
        'k'
      DataBinding.DataField = 'ENOTA'
      DataBinding.DataSource = dmMICE.dsMICE_vr
      ParentShowHint = False
      Properties.KeyFieldNames = 'ENOTA'
      Properties.ListColumns = <
        item
          FieldName = 'OPIS'
        end>
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsEnota
      ShowHint = True
      Style.LookAndFeel.NativeStyle = False
      StyleDisabled.LookAndFeel.NativeStyle = False
      StyleFocused.Color = clWindow
      StyleFocused.LookAndFeel.NativeStyle = False
      StyleHot.LookAndFeel.NativeStyle = False
      StyleReadOnly.LookAndFeel.NativeStyle = False
      TabOrder = 29
      OnExit = cbEnotaExit
      Width = 140
    end
  end
  object pnlKongres: TPanel
    Left = 0
    Top = 0
    Width = 905
    Height = 41
    Align = alTop
    Color = clInfoBk
    ParentBackground = False
    TabOrder = 0
    object Label15: TLabel
      Left = 31
      Top = 13
      Width = 62
      Height = 16
      Alignment = taRightJustify
      Caption = 'Dogodek*:'
    end
    object cbKongresi: TcxDBExtLookupComboBox
      Left = 99
      Top = 10
      DataBinding.DataField = 'MICEGL_AI'
      DataBinding.DataSource = dmMICE.dsMICE_vr
      Properties.DropDownAutoSize = True
      Properties.DropDownHeight = 600
      Properties.DropDownListStyle = lsFixedList
      Properties.DropDownRows = 10
      Properties.DropDownSizeable = True
      Properties.DropDownWidth = 600
      Properties.FocusPopup = True
      Properties.View = tv_kongresi
      Properties.KeyFieldNames = 'MICEGL_AI'
      Properties.ListFieldItem = tv_kongresiNAZIV
      Properties.OnChange = cbKongresiPropertiesChange
      Style.LookAndFeel.ScrollbarMode = sbmClassic
      StyleDisabled.LookAndFeel.ScrollbarMode = sbmClassic
      StyleFocused.Color = clHighlightText
      StyleFocused.LookAndFeel.ScrollbarMode = sbmClassic
      StyleHot.LookAndFeel.ScrollbarMode = sbmClassic
      TabOrder = 1
      Width = 478
    end
    object btDodajKongres: TcxButton
      Left = 583
      Top = 10
      Width = 114
      Height = 25
      Caption = 'Dodaj dogodek'
      LookAndFeel.NativeStyle = True
      OptionsImage.ImageIndex = 0
      OptionsImage.Images = frmStylesRcp.IkoneRcp
      TabOrder = 0
      OnClick = btDodajKongresClick
    end
  end
  object pnlOpombeHTML: TPanel
    Left = 0
    Top = 589
    Width = 905
    Height = 156
    Align = alClient
    TabOrder = 3
    DesignSize = (
      905
      156)
    object pcMiceVrNoga: TPageControl
      Left = 1
      Top = 1
      Width = 903
      Height = 154
      ActivePage = tsOpomba1
      Align = alClient
      TabOrder = 1
      object tsOpomba1: TTabSheet
        Caption = 'Opomba 1'
      end
      object tsOpomba2: TTabSheet
        Caption = 'Opomba 2'
        ImageIndex = 1
      end
    end
    object btRazsiriSkrci: TcxButton
      Left = 856
      Top = 2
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
    object btMiceVrDodajOp: TcxButton
      Left = 648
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
  end
  object pnlKongresInfo: TPanel
    Left = 0
    Top = 41
    Width = 905
    Height = 36
    Align = alTop
    BevelOuter = bvNone
    Color = clInfoBk
    ParentBackground = False
    TabOrder = 1
    DesignSize = (
      905
      36)
    object lblKOngresInfo: TLabel
      Left = 9
      Top = 1
      Width = 719
      Height = 35
      Anchors = [akLeft, akTop, akRight]
      AutoSize = False
      Caption = 
        'lblKOngresInfo sdjfjsfhsdf sdf sdfsf sdfdsfsdfs sdfsgdf j dfsf s' +
        'fshdfs fsdfdfsd lblKOngresInfo sdjfjsfhsdf sdf sdfsf sdfdsfsdfs ' +
        'sdfsgdf j dfsf sfshdfs fsdfdfsd hsfshdf shdfsdfsdf sdfsdhf'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      Layout = tlCenter
      WordWrap = True
      ExplicitWidth = 784
    end
    object btnUrediKongres: TcxButton
      Left = 762
      Top = 6
      Width = 123
      Height = 25
      Anchors = [akTop, akRight]
      Caption = 'Uredi dogodek'
      LookAndFeel.NativeStyle = True
      OptionsImage.ImageIndex = 137
      OptionsImage.Images = frmStylesRcp.IkoneRcp
      TabOrder = 0
      OnClick = btnUrediKongresClick
    end
  end
  object cxSplitter1: TcxSplitter
    Left = 0
    Top = 581
    Width = 905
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
    ExplicitWidth = 8
  end
  object cxGridViewRepository1: TcxGridViewRepository
    Left = 488
    Top = 361
    object tv_kongresi: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      DataController.DataSource = dmMICE.dsKongresiAktivni
      DataController.KeyFieldNames = 'MICEGL_AI'
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      OptionsSelection.CellSelect = False
      OptionsView.GroupByBox = False
      object tv_kongresiMICEGL_AI: TcxGridDBColumn
        DataBinding.FieldName = 'MICEGL_AI'
        Visible = False
      end
      object tv_kongresiNAZIV: TcxGridDBColumn
        Caption = 'Naziv kongresa'
        DataBinding.FieldName = 'NAZIV'
        Width = 200
      end
      object tv_kongresiDATUM_URA_OD: TcxGridDBColumn
        Caption = 'Za'#269'etek'
        DataBinding.FieldName = 'DATUM_URA_OD'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.DisplayFormat = 'dd.mm.yyyy hh:nn'
        Width = 110
      end
      object tv_kongresiDATUM_URA_DO: TcxGridDBColumn
        Caption = 'Konec'
        DataBinding.FieldName = 'DATUM_URA_DO'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.DisplayFormat = 'dd.mm.yyyy hh:nn'
        Width = 110
      end
      object tv_kongresiPOGODBA_ID: TcxGridDBColumn
        Caption = #352't.pogodbe'
        DataBinding.FieldName = 'POGODBA_ID'
        Width = 70
      end
      object tv_kongresiPARTNER_NAZIV: TcxGridDBColumn
        Caption = 'Partner'
        DataBinding.FieldName = 'PARTNER_NAZIV'
        Width = 200
      end
      object tv_kongresiSTATUS_NAZIV: TcxGridDBColumn
        Caption = 'Status kongresa'
        DataBinding.FieldName = 'STATUS_NAZIV'
        Width = 100
      end
    end
  end
  object sqlEnota: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '#39'D'#39' AS ENOTA, '#39'Dan'#39' AS OPIS FROM DUAL'
      'UNION ALL SELECT '#39'U'#39' AS ENOTA, '#39'Ura'#39' AS OPIS FROM DUAL'
      'UNION ALL SELECT '#39'K'#39' AS ENOTA, '#39'Kos'#39' AS OPIS FROM DUAL'
      'UNION ALL SELECT NULL AS ENOTA, '#39'Po meri'#39' AS OPIS FROM DUAL')
    Left = 838
    Top = 212
    object sqlEnotaENOTA: TStringField
      FieldName = 'ENOTA'
      Origin = 'ENOTA'
      Size = 1
    end
    object sqlEnotaOPIS: TStringField
      FieldName = 'OPIS'
      Origin = 'OPIS'
      Size = 8
    end
  end
  object dsEnota: TDataSource
    DataSet = sqlEnota
    Left = 839
    Top = 268
  end
  object pmOpombePredloga: TPopupMenu
    Left = 737
    Top = 210
    object pmOpombepredlogaNASLOV: TMenuItem
      Caption = '>>Naslov<<'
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
