object dlgROpombe: TdlgROpombe
  Left = 0
  Top = 0
  Caption = 'Urejanje opombe'
  ClientHeight = 583
  ClientWidth = 572
  Color = clBtnFace
  Constraints.MaxHeight = 800
  Constraints.MaxWidth = 1000
  Constraints.MinHeight = 570
  Constraints.MinWidth = 437
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Tahoma'
  Font.Style = []
  KeyPreview = True
  Position = poScreenCenter
  OnClose = FormClose
  OnCloseQuery = FormCloseQuery
  OnKeyDown = FormKeyDown
  OnKeyPress = FormKeyPress
  OnShow = FormShow
  TextHeight = 16
  object pnlMain: TPanel
    Left = 0
    Top = 0
    Width = 572
    Height = 550
    Align = alClient
    TabOrder = 0
    object pnlAlarm: TPanel
      Left = 1
      Top = 237
      Width = 570
      Height = 106
      Align = alTop
      BevelOuter = bvNone
      Color = 9470207
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentBackground = False
      ParentFont = False
      TabOrder = 4
      DesignSize = (
        570
        106)
      object lblAlarmDatum: TLabel
        Left = 36
        Top = 8
        Width = 86
        Height = 16
        Caption = 'Datum alarma:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Label3: TLabel
        Left = 13
        Top = 36
        Width = 109
        Height = 16
        Caption = 'Prejemniki alarma:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object dtDatumAlarma: TwwDBDateTimePicker
        Left = 128
        Top = 6
        Width = 121
        Height = 24
        CalendarAttributes.Font.Charset = DEFAULT_CHARSET
        CalendarAttributes.Font.Color = clWindowText
        CalendarAttributes.Font.Height = -11
        CalendarAttributes.Font.Name = 'Tahoma'
        CalendarAttributes.Font.Style = []
        DataField = 'ALARM_DATUM'
        DataSource = dmROpombe.dsHISOpomba
        Epoch = 1950
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        ShowButton = True
        TabOrder = 0
      end
      object chkAlarmAktiven: TDBCheckBox
        Left = 432
        Top = 6
        Width = 97
        Height = 17
        Anchors = [akTop, akRight]
        Caption = 'Alarm aktiven'
        DataField = 'ALARM_STATUS'
        DataSource = dmROpombe.dsHISOpomba
        TabOrder = 1
        ValueChecked = '1'
        ValueUnchecked = '0'
      end
      object btnAlarmPrejenikiAdd: TButton
        AlignWithMargins = True
        Left = 528
        Top = 36
        Width = 32
        Height = 25
        Margins.Left = 1
        Margins.Top = 1
        Margins.Right = 1
        Margins.Bottom = 1
        Anchors = [akTop, akRight]
        ImageIndex = 5
        ImageMargins.Left = 5
        Images = frmROpombe.ilNaborIkon
        TabOrder = 3
        OnClick = btnAlarmPrejenikiAddClick
      end
      object edtPrejemnikiAlarma: TdxDBTokenEdit
        Left = 128
        Top = 36
        Anchors = [akLeft, akTop, akRight, akBottom]
        AutoSize = False
        DataBinding.DataField = 'ALARM_PREJEMNIK'
        DataBinding.DataSource = dmROpombe.dsHISOpomba
        Properties.Tokens = <>
        Properties.OnEditValueChanged = edtPrejemnikiAlarmaPropertiesEditValueChanged
        Properties.OnTokenDelete = edtPrejemnikiAlarmaPropertiesTokenDelete
        StyleFocused.Color = clWindow
        TabOrder = 2
        OnDblClick = edtPrejemnikiAlarmaDblClick
        Height = 64
        Width = 396
      end
    end
    object pnlPonudba: TPanel
      Left = 1
      Top = 165
      Width = 570
      Height = 72
      Align = alTop
      BevelEdges = [beTop]
      BevelKind = bkFlat
      BevelOuter = bvNone
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 3
      object pnlPonudbaGlava: TPanel
        Left = 0
        Top = 0
        Width = 123
        Height = 70
        Align = alLeft
        BevelOuter = bvNone
        TabOrder = 0
        DesignSize = (
          123
          70)
        object chkPonudba: TDBCheckBox
          Left = 5
          Top = 4
          Width = 112
          Height = 17
          Anchors = [akTop, akRight]
          Caption = 'Ponudba'
          DataField = 'PONUDBA'
          DataSource = dmROpombe.dsHISOpomba
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 0
          ValueChecked = '1'
          ValueUnchecked = '0'
          OnClick = chkPonudbaClick
        end
      end
      object pnlPonudbaData: TPanel
        Left = 123
        Top = 0
        Width = 447
        Height = 70
        Align = alClient
        BevelOuter = bvNone
        TabOrder = 1
        object lblCena: TLabel
          Left = 106
          Top = 42
          Width = 42
          Height = 16
          Alignment = taRightJustify
          Caption = 'Cena:*'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object lblKolicina: TLabel
          Left = 92
          Top = 12
          Width = 56
          Height = 16
          Alignment = taRightJustify
          Caption = 'Koli'#269'ina:*'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object edCena: TDBEdit
          Left = 154
          Top = 38
          Width = 123
          Height = 24
          DataField = 'CENA'
          DataSource = dmROpombe.dsHISOpomba
          TabOrder = 1
        end
        object edKolicina: TDBEdit
          Left = 154
          Top = 8
          Width = 123
          Height = 24
          DataField = 'KOLICINA'
          DataSource = dmROpombe.dsHISOpomba
          TabOrder = 0
        end
      end
    end
    object pnlDelovniNalog: TPanel
      Left = 1
      Top = 93
      Width = 570
      Height = 72
      Align = alTop
      BevelEdges = [beTop]
      BevelKind = bkFlat
      BevelOuter = bvNone
      TabOrder = 2
      object pnlDelovniNalogGlava: TPanel
        Left = 0
        Top = 0
        Width = 129
        Height = 70
        Align = alLeft
        BevelOuter = bvNone
        TabOrder = 0
        DesignSize = (
          129
          70)
        object chkDelovniNalog: TDBCheckBox
          Left = 5
          Top = 4
          Width = 112
          Height = 17
          Anchors = [akTop, akRight]
          Caption = 'Delovni nalog'
          DataField = 'DELOVNI_NALOG'
          DataSource = dmROpombe.dsHISOpomba
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 0
          ValueChecked = '1'
          ValueUnchecked = '0'
          OnClick = chkDelovniNalogClick
        end
      end
      object pnlDelovniNalogData: TPanel
        Left = 129
        Top = 0
        Width = 441
        Height = 70
        Align = alClient
        BevelOuter = bvNone
        TabOrder = 1
        object lblStroskovnoMesto: TLabel
          Left = 69
          Top = 11
          Width = 73
          Height = 16
          Alignment = taRightJustify
          Caption = 'Str. mesto:*'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object lblVeljavnostDo: TLabel
          Left = 280
          Top = 41
          Width = 22
          Height = 16
          Alignment = taRightJustify
          Caption = 'do*'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object lblVeljavnostOd: TLabel
          Left = 52
          Top = 41
          Width = 90
          Height = 16
          Alignment = taRightJustify
          Caption = 'Veljavnost od:*'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object cbStroskovnoMesto: TcxExtLookupComboBox
          Left = 148
          Top = 8
          BeepOnEnter = False
          ParentFont = False
          Properties.AutoSelect = False
          Properties.ClearKey = 46
          Properties.DropDownWidth = 500
          Properties.FocusPopup = True
          Properties.View = tv_naborObrati
          Properties.KeyFieldNames = 'STR_MESTO_ID'
          Properties.ListFieldItem = tv_naborObratiNAZIV
          Properties.OnCloseUp = cbStroskovnoMestoPropertiesCloseUp
          Properties.OnEditValueChanged = cbStroskovnoMestoPropertiesEditValueChanged
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -13
          Style.Font.Name = 'Tahoma'
          Style.Font.Style = []
          Style.LookAndFeel.NativeStyle = True
          Style.LookAndFeel.ScrollbarMode = sbmClassic
          Style.IsFontAssigned = True
          StyleDisabled.LookAndFeel.NativeStyle = True
          StyleDisabled.LookAndFeel.ScrollbarMode = sbmClassic
          StyleFocused.Color = clWindow
          StyleFocused.LookAndFeel.NativeStyle = True
          StyleFocused.LookAndFeel.ScrollbarMode = sbmClassic
          StyleHot.LookAndFeel.NativeStyle = True
          StyleHot.LookAndFeel.ScrollbarMode = sbmClassic
          StyleReadOnly.LookAndFeel.NativeStyle = True
          StyleReadOnly.LookAndFeel.ScrollbarMode = sbmClassic
          TabOrder = 0
          Width = 287
        end
        object dtVeljavnostDo: TwwDBDateTimePicker
          Left = 309
          Top = 38
          Width = 126
          Height = 24
          CalendarAttributes.Font.Charset = DEFAULT_CHARSET
          CalendarAttributes.Font.Color = clWindowText
          CalendarAttributes.Font.Height = -11
          CalendarAttributes.Font.Name = 'Tahoma'
          CalendarAttributes.Font.Style = []
          DataField = 'DATUM_VELJ_DO'
          DataSource = dmROpombe.dsHISOpomba
          Epoch = 1950
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          ShowButton = True
          TabOrder = 2
        end
        object dtVeljavnostOd: TwwDBDateTimePicker
          Left = 148
          Top = 38
          Width = 124
          Height = 24
          CalendarAttributes.Font.Charset = DEFAULT_CHARSET
          CalendarAttributes.Font.Color = clWindowText
          CalendarAttributes.Font.Height = -11
          CalendarAttributes.Font.Name = 'Tahoma'
          CalendarAttributes.Font.Style = []
          DataField = 'DATUM_VELJ_OD'
          DataSource = dmROpombe.dsHISOpomba
          Epoch = 1950
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          ShowButton = True
          TabOrder = 1
        end
      end
    end
    object pnlOpomba: TPanel
      Left = 1
      Top = 343
      Width = 570
      Height = 162
      Align = alClient
      BevelOuter = bvNone
      TabOrder = 5
      DesignSize = (
        570
        162)
      object lblOpomba: TLabel
        Left = 5
        Top = 4
        Width = 61
        Height = 16
        Caption = 'Opomba:*'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object lblOpombaInfo: TLabel
        Left = 72
        Top = 4
        Width = 4
        Height = 16
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object DBMOpomba: TDBMemo
        Left = 5
        Top = 26
        Width = 555
        Height = 136
        Anchors = [akLeft, akTop, akRight, akBottom]
        DataField = 'OPOMBA'
        DataSource = dmROpombe.dsHISOpomba
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        ScrollBars = ssVertical
        TabOrder = 1
        OnChange = DBMOpombaChange
      end
      object chkReadOnly: TDBCheckBox
        Left = 440
        Top = 3
        Width = 112
        Height = 17
        Anchors = [akTop, akRight]
        Caption = 'Samo za branje'
        DataField = 'ZA_BRANJE'
        DataSource = dmROpombe.dsHISOpomba
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        ValueChecked = '1'
        ValueUnchecked = '0'
      end
    end
    object pnlInfo: TPanel
      Left = 1
      Top = 505
      Width = 570
      Height = 44
      Align = alBottom
      AutoSize = True
      BevelOuter = bvNone
      TabOrder = 6
      object pnlInfoVnos: TPanel
        Left = 0
        Top = 0
        Width = 570
        Height = 22
        Align = alBottom
        BevelOuter = bvNone
        TabOrder = 0
        object Label2: TLabel
          Left = 7
          Top = 6
          Width = 33
          Height = 16
          Caption = 'Vnos:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object lblCasVnosa: TLabel
          Left = 46
          Top = 6
          Width = 4
          Height = 16
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
      end
      object pnlInfoSprememba: TPanel
        Left = 0
        Top = 22
        Width = 570
        Height = 22
        Align = alBottom
        BevelOuter = bvNone
        TabOrder = 1
        object Label1: TLabel
          Left = 7
          Top = 4
          Width = 75
          Height = 16
          Caption = 'Sprememba:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object lblCasSpremembe: TLabel
          Left = 88
          Top = 4
          Width = 4
          Height = 16
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
      end
    end
    object pnlPrejemniki: TPanel
      Left = 1
      Top = 33
      Width = 570
      Height = 60
      Align = alTop
      BevelOuter = bvNone
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      DesignSize = (
        570
        60)
      object lblPrejemnikiAlarma: TLabel
        Left = 7
        Top = 1
        Width = 115
        Height = 16
        Caption = 'Prejemniki opombe:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object clbPrejemniki_new: TcxCheckListBox
        Left = 128
        Top = 2
        Width = 436
        Height = 54
        Anchors = [akLeft, akTop, akRight]
        Columns = 3
        Items = <>
        StyleFocused.Color = clWindow
        TabOrder = 0
        OnClickCheck = clbPrejemniki_newClickCheck
      end
    end
    object pnlVir: TPanel
      Left = 1
      Top = 1
      Width = 570
      Height = 32
      Align = alTop
      BevelOuter = bvNone
      TabOrder = 0
      DesignSize = (
        570
        32)
      object Label5: TLabel
        Left = 51
        Top = 8
        Width = 71
        Height = 16
        Caption = 'Vir opombe:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object cbVirOpombe: TDBLookupComboBox
        Left = 128
        Top = 4
        Width = 416
        Height = 24
        Anchors = [akLeft, akTop, akRight]
        DataField = 'IZVOR_ID'
        DataSource = dmROpombe.dsHISOpomba
        DropDownRows = 25
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        KeyField = 'IZVOR_ID'
        ListField = 'NAZIV;IZVOR_ID'
        ListSource = dmROpombe.dsVir
        ParentFont = False
        TabOrder = 0
        OnCloseUp = cbVirOpombeCloseUp
      end
    end
  end
  object pnlButtons: TPanel
    Left = 0
    Top = 550
    Width = 572
    Height = 33
    Align = alBottom
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 1
    DesignSize = (
      572
      33)
    object btnShrani: TButton
      AlignWithMargins = True
      Left = 395
      Top = 3
      Width = 80
      Height = 25
      Margins.Left = 1
      Margins.Top = 1
      Margins.Right = 1
      Margins.Bottom = 1
      Anchors = [akTop, akRight]
      Caption = 'Potrdi'
      ImageIndex = 13
      ImageMargins.Left = 5
      Images = frmROpombe.ilNaborIkon
      TabOrder = 0
      OnClick = btnShraniClick
    end
    object btnPreklici: TButton
      AlignWithMargins = True
      Left = 481
      Top = 3
      Width = 80
      Height = 25
      Margins.Left = 1
      Margins.Top = 1
      Margins.Right = 1
      Margins.Bottom = 1
      Anchors = [akTop, akRight]
      Caption = 'Prekli'#269'i'
      ImageIndex = 14
      ImageMargins.Left = 5
      Images = frmROpombe.ilNaborIkon
      TabOrder = 1
      OnClick = btnPrekliciClick
    end
  end
  object views: TcxGridViewRepository
    Left = 24
    Top = 401
    object tv_naborObrati: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      DataController.DataSource = dmROpombe.dsSTRM
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'STR_MESTO_ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding]
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      FilterRow.InfoText = 'Vnesite kriterije iskanja'
      FilterRow.Visible = True
      FilterRow.ApplyChanges = fracImmediately
      OptionsData.Deleting = False
      OptionsData.DeletingConfirmation = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsView.GroupByBox = False
      object tv_naborObratiSTR_MESTO_ID: TcxGridDBColumn
        Caption = 'Str. mesto'
        DataBinding.FieldName = 'STR_MESTO_ID'
        Width = 70
      end
      object tv_naborObratiNAZIV: TcxGridDBColumn
        Caption = 'Naziv str. mesta'
        DataBinding.FieldName = 'NAZIV'
        Width = 410
      end
    end
  end
end
