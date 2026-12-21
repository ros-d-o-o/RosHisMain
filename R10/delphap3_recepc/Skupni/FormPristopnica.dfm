object frmPristopnica: TfrmPristopnica
  AlignWithMargins = True
  Left = 0
  Top = 0
  Width = 1101
  Height = 750
  Margins.Left = 1
  Margins.Top = 2
  Margins.Right = 1
  Margins.Bottom = 2
  AutoScroll = True
  Caption = 'PZ Pristopnica'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Tahoma'
  Font.Style = []
  KeyPreview = True
  Position = poMainFormCenter
  OnCreate = FormCreate
  OnKeyDown = FormKeyDown
  OnKeyPress = FormKeyPress
  OnShow = FormShow
  TextHeight = 16
  object CatPanelGroupPristopnica: TCategoryPanelGroup
    AlignWithMargins = True
    Left = 3
    Top = 36
    Width = 1083
    Height = 653
    VertScrollBar.Tracking = True
    Align = alTop
    HeaderFont.Charset = DEFAULT_CHARSET
    HeaderFont.Color = clWindowText
    HeaderFont.Height = -11
    HeaderFont.Name = 'Tahoma'
    HeaderFont.Style = []
    TabOrder = 0
    OnEnter = CatPanelGroupPristopnicaEnter
    ExplicitWidth = 1079
    object cpGostInteresi: TCategoryPanel
      Top = 380
      Height = 260
      Caption = 'Zanima me    / Stanje / Otroci'
      TabOrder = 0
      ExplicitWidth = 1075
      object cbZanimaMe: TCheckListBox
        Left = 0
        Top = 0
        Width = 505
        Height = 234
        Align = alLeft
        ItemHeight = 17
        TabOrder = 0
        OnClickCheck = cbZanimaMeClickCheck
      end
      object pnlOtroci: TPanel
        Left = 671
        Top = 0
        Width = 406
        Height = 234
        Align = alRight
        TabOrder = 1
        ExplicitLeft = 667
        object grdOtroci: TwwDBGrid
          Left = 1
          Top = 1
          Width = 404
          Height = 207
          ControlType.Strings = (
            'SPOL;CustomEdit;cbSpolOtroci;F')
          Selected.Strings = (
            'LETO_ROJSTVA'#9'10'#9'LETO_ROJSTVA'
            'SPOL'#9'30'#9'SPOL'#9'F')
          IniAttributes.Delimiter = ';;'
          IniAttributes.UnicodeIniFile = False
          TitleColor = clBtnFace
          FixedCols = 0
          ShowHorzScrollBar = True
          Align = alClient
          DataSource = dsOtroci
          TabOrder = 0
          TitleAlignment = taLeftJustify
          TitleFont.Charset = DEFAULT_CHARSET
          TitleFont.Color = clWindowText
          TitleFont.Height = -13
          TitleFont.Name = 'Tahoma'
          TitleFont.Style = []
          TitleLines = 1
          TitleButtons = False
          UseTFields = False
          DoubleBuffered = False
          ParentDoubleBuffered = False
        end
        object cbSpolOtroci: TwwDBComboBox
          AlignWithMargins = True
          Left = 111
          Top = 46
          Width = 138
          Height = 24
          ShowButton = True
          Style = csDropDown
          MapList = True
          AllowClearKey = False
          DataField = 'SPOL'
          DataSource = dsOtroci
          DropDownCount = 8
          ItemHeight = 0
          Items.Strings = (
            'Zenska'#9'Z'
            'Moski'#9'M'
            'Neopredeljen'#9'N')
          Sorted = False
          TabOrder = 1
          UnboundDataType = wwDefault
        end
        object DBNavigator2: TDBNavigator
          Left = 1
          Top = 208
          Width = 404
          Height = 25
          DataSource = dsOtroci
          Align = alBottom
          TabOrder = 2
        end
      end
    end
    object cpGostNaslovPosiljanje: TCategoryPanel
      Top = 260
      Height = 120
      Caption = 'Naslov za po'#353'iljanje'
      TabOrder = 1
      ExplicitWidth = 1075
      object StackPanel4: TPanel
        Left = 0
        Top = 0
        Width = 1077
        Height = 94
        Align = alClient
        TabOrder = 0
        ExplicitWidth = 1073
        object Label10: TLabel
          AlignWithMargins = True
          Left = 4
          Top = 2
          Width = 43
          Height = 16
          Caption = 'Dr'#382'ava '
        end
        object Label11: TLabel
          AlignWithMargins = True
          Left = 2
          Top = 46
          Width = 31
          Height = 16
          Caption = 'Po'#353'ta'
        end
        object Label12: TLabel
          AlignWithMargins = True
          Left = 171
          Top = 46
          Width = 23
          Height = 16
          Caption = 'Kraj'
        end
        object Label13: TLabel
          AlignWithMargins = True
          Left = 266
          Top = 2
          Width = 37
          Height = 16
          Caption = 'Naslov'
        end
        object cbDrzavaPosiljanje: TwwDBLookupComboDlg
          Left = 2
          Top = 21
          Width = 258
          Height = 24
          GridOptions = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgPerfectRowFit]
          GridColor = clWhite
          GridTitleAlignment = taLeftJustify
          Caption = 'Dr'#382'ava'
          MaxWidth = 0
          MaxHeight = 209
          Selected.Strings = (
            'NAZIV'#9'40'#9'NAZIV'#9#9
            'DRZAVA_ID'#9'10'#9'DRZAVA_ID'#9#9
            'OZNAKA'#9'5'#9'OZNAKA'#9#9
            'DRZAVA_ID_SURS'#9'10'#9'DRZAVA_ID_SURS'#9#9
            'REGIJA_ID'#9'10'#9'REGIJA_ID'#9#9)
          DataField = 'DRZAVA'
          DataSource = dsNaslovi
          LookupTable = sqlDrzave
          LookupField = 'DRZAVA_ID'
          TabOrder = 0
          AutoDropDown = False
          ShowButton = True
          AllowClearKey = False
          OnKeyDown = cbDrzavaPosiljanjeKeyDown
        end
        object edPostaPosiljanje: TDBEdit
          AlignWithMargins = True
          Left = 2
          Top = 64
          Width = 162
          Height = 24
          DataField = 'POSTA'
          DataSource = dsNaslovi
          TabOrder = 2
          OnExit = edPostaPosiljanjeExit
          OnKeyDown = edPostaPosiljanjeKeyDown
        end
        object edKrajPosiljanje: TDBEdit
          AlignWithMargins = True
          Left = 170
          Top = 64
          Width = 443
          Height = 24
          DataField = 'POSTA_KRAJ'
          DataSource = dsNaslovi
          TabOrder = 3
        end
        object edNaslovPosiljanje: TDBEdit
          AlignWithMargins = True
          Left = 266
          Top = 21
          Width = 555
          Height = 24
          DataField = 'NASLOV'
          DataSource = dsNaslovi
          TabOrder = 1
          OnExit = edNaslovPosiljanjeExit
        end
      end
    end
    object cpGostNaziv: TCategoryPanel
      Top = 0
      Height = 260
      Caption = 'Splo'#353'no'
      TabOrder = 2
      ExplicitWidth = 1075
      object SPsplosno2: TPanel
        Left = 0
        Top = 0
        Width = 1077
        Height = 300
        Align = alTop
        TabOrder = 0
        ExplicitWidth = 1073
        object Label2: TLabel
          AlignWithMargins = True
          Left = 128
          Top = 1
          Width = 46
          Height = 16
          Caption = ' Priimek'
        end
        object Label1: TLabel
          AlignWithMargins = True
          Left = 470
          Top = 1
          Width = 30
          Height = 16
          Caption = ' Ime '
        end
        object Label3: TLabel
          AlignWithMargins = True
          Left = 5
          Top = 1
          Width = 41
          Height = 16
          Caption = 'Gost ID'
        end
        object Label5: TLabel
          AlignWithMargins = True
          Left = 5
          Top = 180
          Width = 55
          Height = 16
          Caption = 'Jezik       '
        end
        object Label4: TLabel
          AlignWithMargins = True
          Left = 812
          Top = 1
          Width = 45
          Height = 16
          Caption = ' Spol    '
        end
        object Label15: TLabel
          AlignWithMargins = True
          Left = 5
          Top = 41
          Width = 84
          Height = 16
          Caption = 'Datum rojstva '
        end
        object Label9: TLabel
          AlignWithMargins = True
          Left = 472
          Top = 41
          Width = 43
          Height = 16
          Caption = 'Dr'#382'ava '
        end
        object Label8: TLabel
          AlignWithMargins = True
          Left = 5
          Top = 86
          Width = 37
          Height = 16
          Caption = 'Naslov'
        end
        object Label6: TLabel
          AlignWithMargins = True
          Left = 470
          Top = 86
          Width = 31
          Height = 16
          Caption = 'Po'#353'ta'
        end
        object Label7: TLabel
          AlignWithMargins = True
          Left = 575
          Top = 86
          Width = 23
          Height = 16
          Caption = 'Kraj'
        end
        object Label29: TLabel
          AlignWithMargins = True
          Left = 132
          Top = 41
          Width = 66
          Height = 16
          Caption = 'Kraj rojstva'
        end
        object Label21: TLabel
          AlignWithMargins = True
          Left = 5
          Top = 138
          Width = 43
          Height = 16
          Caption = 'Telefon'
        end
        object Label18: TLabel
          AlignWithMargins = True
          Left = 308
          Top = 134
          Width = 39
          Height = 16
          Caption = ' Email '
        end
        object Label16: TLabel
          AlignWithMargins = True
          Left = 308
          Top = 180
          Width = 142
          Height = 16
          Margins.Top = 7
          Caption = #352't. '#269'lanov gospodinjstva '
        end
        object Label26: TLabel
          AlignWithMargins = True
          Left = 462
          Top = 180
          Width = 65
          Height = 16
          Margins.Top = 7
          Caption = '  '#352't. otrok  '
        end
        object Label17: TLabel
          AlignWithMargins = True
          Left = 527
          Top = 180
          Width = 44
          Height = 16
          Margins.Top = 7
          Caption = ' Poklic  '
        end
        object Label14: TLabel
          AlignWithMargins = True
          Left = 746
          Top = 182
          Width = 48
          Height = 16
          Alignment = taCenter
          Caption = ' Vir       '
        end
        object dbPriimek: TDBEdit
          AlignWithMargins = True
          Left = 130
          Top = 16
          Width = 330
          Height = 24
          CharCase = ecUpperCase
          DataField = 'PRIIMEK'
          DataSource = dsGost
          TabOrder = 1
          OnExit = dbPriimekExit
        end
        object dbIme: TDBEdit
          AlignWithMargins = True
          Left = 470
          Top = 16
          Width = 330
          Height = 24
          CharCase = ecUpperCase
          DataField = 'IME'
          DataSource = dsGost
          TabOrder = 2
          OnExit = dbImeExit
        end
        object dbGostId: TDBEdit
          AlignWithMargins = True
          Left = 5
          Top = 16
          Width = 121
          Height = 24
          DataField = 'GOST_ID'
          DataSource = dsGost
          Enabled = False
          TabOrder = 0
        end
        object cbJezik: TwwDBLookupComboDlg
          Left = 5
          Top = 197
          Width = 255
          Height = 24
          GridOptions = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgPerfectRowFit]
          GridColor = clWhite
          GridTitleAlignment = taLeftJustify
          Caption = 'Jezikova skupina'
          MaxWidth = 0
          MaxHeight = 209
          Selected.Strings = (
            'NAZIV'#9'30'#9'NAZIV'#9#9
            'JEZIKOVNA_SKUPINA'#9'10'#9'JEZIKOVNA_SKUPINA'#9#9
            'SIFRA_JS'#9'4'#9'SIFRA_JS'#9#9)
          DataField = 'JEZIK_SK'
          DataSource = dsGost
          LookupTable = sqlJezikovnaSkupina
          LookupField = 'JEZIKOVNA_SKUPINA'
          TabOrder = 12
          AutoDropDown = False
          ShowButton = True
          AllowClearKey = False
          OnKeyDown = cbJezikKeyDown
        end
        object cbSpol: TwwDBComboBox
          AlignWithMargins = True
          Left = 812
          Top = 16
          Width = 153
          Height = 24
          ShowButton = True
          Style = csDropDown
          MapList = True
          AllowClearKey = False
          DataField = 'SPOL'
          DataSource = dsGost
          DropDownCount = 8
          ItemHeight = 0
          Items.Strings = (
            'Zenska'#9'Z'
            'Moski'#9'M'
            'Neopredeljen'#9'N')
          Sorted = False
          TabOrder = 3
          UnboundDataType = wwDefault
        end
        object dtDatRojstva: TwwDBDateTimePicker
          AlignWithMargins = True
          Left = 5
          Top = 60
          Width = 121
          Height = 24
          CalendarAttributes.Font.Charset = DEFAULT_CHARSET
          CalendarAttributes.Font.Color = clWindowText
          CalendarAttributes.Font.Height = -11
          CalendarAttributes.Font.Name = 'Tahoma'
          CalendarAttributes.Font.Style = []
          DataField = 'DAT_ROJSTVA'
          DataSource = dsGost
          Epoch = 1950
          ShowButton = True
          TabOrder = 4
          OnEnter = dtDatRojstvaEnter
          OnExit = dtDatRojstvaExit
        end
        object cbDrzavaNaslov: TwwDBLookupComboDlg
          Left = 470
          Top = 60
          Width = 330
          Height = 24
          GridOptions = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgPerfectRowFit]
          GridColor = clWhite
          GridTitleAlignment = taLeftJustify
          Caption = 'Dr'#382'ava'
          MaxWidth = 0
          MaxHeight = 209
          Selected.Strings = (
            'NAZIV'#9'40'#9'NAZIV'#9#9
            'DRZAVA_ID'#9'10'#9'DRZAVA_ID'#9#9
            'OZNAKA'#9'5'#9'OZNAKA'#9#9
            'DRZAVA_ID_SURS'#9'10'#9'DRZAVA_ID_SURS'#9#9
            'REGIJA_ID'#9'10'#9'REGIJA_ID'#9#9)
          DataField = 'DRZAVA_ID'
          DataSource = dsGost
          LookupTable = sqlDrzave
          LookupField = 'DRZAVA_ID'
          TabOrder = 6
          AutoDropDown = False
          ShowButton = True
          AllowClearKey = False
          OnExit = cbDrzavaNaslovExit
          OnKeyDown = cbDrzavaNaslovKeyDown
        end
        object edNaslov: TDBEdit
          AlignWithMargins = True
          Left = 5
          Top = 104
          Width = 455
          Height = 24
          DataField = 'NAS_ULICA'
          DataSource = dsGost
          TabOrder = 7
          OnExit = edNaslovExit
        end
        object edPosta: TDBEdit
          AlignWithMargins = True
          Left = 470
          Top = 104
          Width = 99
          Height = 24
          DataField = 'NAS_POSTA'
          DataSource = dsGost
          TabOrder = 8
          OnExit = edPostaExit
          OnKeyDown = edPostaKeyDown
        end
        object edKraj: TDBEdit
          AlignWithMargins = True
          Left = 574
          Top = 104
          Width = 391
          Height = 24
          CharCase = ecUpperCase
          DataField = 'NAS_KRAJ'
          DataSource = dsGost
          TabOrder = 9
        end
        object dbKrajRojstva: TDBEdit
          AlignWithMargins = True
          Left = 128
          Top = 60
          Width = 332
          Height = 24
          DataField = 'KRAJ_ROJSTVA'
          DataSource = dsGost
          TabOrder = 5
        end
        object edTelefon: TDBEdit
          AlignWithMargins = True
          Left = 5
          Top = 154
          Width = 300
          Height = 24
          DataField = 'TEL'
          DataSource = dsGost
          TabOrder = 10
        end
        object edEmail: TDBEdit
          AlignWithMargins = True
          Left = 311
          Top = 152
          Width = 592
          Height = 24
          DataField = 'EMAIL'
          DataSource = dsGost
          TabOrder = 11
          OnExit = edEmailExit
        end
        object dbSTclanovGospod: TDBEdit
          AlignWithMargins = True
          Left = 308
          Top = 197
          Width = 32
          Height = 24
          DataField = 'ST_CLANOV_G'
          DataSource = dsSDP
          TabOrder = 13
        end
        object DBstotrok: TDBEdit
          AlignWithMargins = True
          Left = 470
          Top = 197
          Width = 32
          Height = 24
          DataField = 'ST_OTROK'
          DataSource = dsSDP
          TabOrder = 14
        end
        object cbPoklic: TwwDBComboBox
          AlignWithMargins = True
          Left = 533
          Top = 197
          Width = 204
          Height = 24
          ShowButton = True
          Style = csDropDown
          MapList = True
          AllowClearKey = False
          DataField = 'POKLIC'
          DataSource = dsSDP
          DropDownCount = 8
          ItemHeight = 0
          Items.Strings = (
            'Zaposlen'#9'Z'
            'Nezaposlen'#9'N'
            'Dijak/'#353'tudent'#9'D'
            'Upokojenec'#9'U'
            'Zaposlen PZ Sava'#9'S'
            'Ostalo'#9'O')
          Sorted = False
          TabOrder = 15
          UnboundDataType = wwDefault
        end
        object cbVirPridobitve: TwwDBComboBox
          AlignWithMargins = True
          Left = 746
          Top = 197
          Width = 283
          Height = 24
          ShowButton = True
          Style = csDropDown
          MapList = True
          AllowClearKey = False
          DataField = 'VIR_PRIDOBITVE'
          DataSource = dsGost
          DropDownCount = 8
          ItemHeight = 0
          Items.Strings = (
            'Recepcija'#9'R'
            'Spletna stran'#9'S'
            'Kontaktni center'#9'K'
            'Prijavnica po posti'#9'P'
            'Clan pridobi clan'#9'C'
            'Posebne akcije'#9'A'
            'MICE'#9'M')
          Sorted = False
          TabOrder = 16
          UnboundDataType = wwDefault
        end
      end
    end
  end
  object pnlIskalnik: TPanel
    Left = 0
    Top = 0
    Width = 1089
    Height = 33
    Align = alTop
    TabOrder = 1
    ExplicitWidth = 1085
    object pnlIskalnikGumbi: TPanel
      Left = 1
      Top = 1
      Width = 1087
      Height = 33
      Align = alTop
      TabOrder = 0
      ExplicitWidth = 1083
      object gpISKALNIK: TGridPanel
        Left = 1
        Top = 1
        Width = 1085
        Height = 31
        Align = alClient
        ColumnCollection = <
          item
            SizeStyle = ssAbsolute
            Value = 600.000000000000000000
          end
          item
            Value = 25.289216536137290000
          end
          item
            Value = 24.965767141157040000
          end
          item
            Value = 24.848085225209840000
          end
          item
            Value = 24.896931097495830000
          end>
        ControlCollection = <
          item
            Column = 0
            Control = SearchBox1
            Row = 0
          end
          item
            Column = 2
            Control = btnNew
            Row = 0
          end
          item
            Column = 3
            Control = btnOk
            Row = 0
          end
          item
            Column = 4
            Control = btnCancel
            Row = 0
          end
          item
            Column = 1
            Control = btnIskanje
            Row = 0
          end>
        RowCollection = <
          item
            Value = 100.000000000000000000
          end
          item
            SizeStyle = ssAuto
          end>
        TabOrder = 0
        ExplicitWidth = 1081
        object SearchBox1: TSearchBox
          AlignWithMargins = True
          Left = 4
          Top = 2
          Width = 594
          Height = 27
          Margins.Top = 1
          Margins.Bottom = 1
          Align = alClient
          CharCase = ecUpperCase
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 0
          TextHint = 'I'#353#269'ite po Nazivu ali ID-ju...'
          OnChange = SearchBox1Change
          OnEnter = SearchBox1Enter
          OnExit = SearchBox1Exit
          OnKeyPress = SearchBox1KeyPress
        end
        object btnNew: TButton
          AlignWithMargins = True
          Left = 726
          Top = 2
          Width = 115
          Height = 27
          Margins.Top = 1
          Margins.Bottom = 1
          Align = alClient
          Caption = 'Dodaj'
          ImageIndex = 5
          ImageMargins.Left = 3
          Images = ilNaborIkon
          TabOrder = 1
          OnClick = btnNewClick
        end
        object btnOk: TButton
          Tag = 1
          AlignWithMargins = True
          Left = 847
          Top = 2
          Width = 114
          Height = 27
          Margins.Top = 1
          Margins.Bottom = 1
          Align = alClient
          Caption = 'Potrdi'
          ImageIndex = 13
          ImageMargins.Left = 3
          Images = ilNaborIkon
          TabOrder = 2
          OnClick = btnOkClick
        end
        object btnCancel: TButton
          AlignWithMargins = True
          Left = 967
          Top = 2
          Width = 114
          Height = 27
          Margins.Top = 1
          Margins.Bottom = 1
          Align = alClient
          Caption = 'Prekli'#269'i'
          ImageIndex = 14
          ImageMargins.Left = 3
          Images = ilNaborIkon
          TabOrder = 3
          OnClick = btnCancelClick
        end
        object btnIskanje: TButton
          AlignWithMargins = True
          Left = 604
          Top = 2
          Width = 116
          Height = 27
          Margins.Top = 1
          Margins.Bottom = 1
          Align = alClient
          Caption = 'Iskanje'
          ImageIndex = 11
          ImageMargins.Left = 3
          Images = ilNaborIkon
          TabOrder = 4
          OnClick = btnIskanjeClick
        end
      end
    end
    object pnlIskalnikGrid: TPanel
      Left = 1
      Top = 34
      Width = 1087
      Height = 209
      Align = alClient
      TabOrder = 1
      ExplicitWidth = 1083
      object DBGrid1: TwwDBGrid
        Left = 1
        Top = 1
        Width = 1085
        Height = 182
        IniAttributes.Delimiter = ';;'
        IniAttributes.UnicodeIniFile = False
        TitleColor = clBtnFace
        FixedCols = 0
        ShowHorzScrollBar = True
        Align = alClient
        DataSource = dsEntitete
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        ReadOnly = True
        TabOrder = 0
        TitleAlignment = taLeftJustify
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -13
        TitleFont.Name = 'Tahoma'
        TitleFont.Style = []
        TitleLines = 1
        TitleButtons = False
        OnCalcCellColors = DBGrid1CalcCellColors
        OnDblClick = DBGrid1DblClick
        OnKeyDown = DBGrid1KeyDown
        ExplicitWidth = 1081
      end
      object DBNavigator1: TDBNavigator
        Left = 1
        Top = 183
        Width = 1085
        Height = 25
        DataSource = dsEntitete
        VisibleButtons = [nbFirst, nbPrior, nbNext, nbLast]
        Align = alBottom
        TabOrder = 1
        ExplicitWidth = 1081
      end
    end
  end
  object dsJezikivnaSkupina: TDataSource
    DataSet = sqlJezikovnaSkupina
    Left = 844
    Top = 104
  end
  object sqlJezikovnaSkupina: TFDQuery
    IndexFieldNames = 'NAZIV'
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'SELECT JEZIKOVNA_SKUPINA, NAZIV,SIFRA_JS  FROM JEZIKOVNA_SKUPINA')
    Left = 912
    Top = 40
  end
  object sqlDrzave: TFDQuery
    IndexFieldNames = 'NAZIV'
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'SELECT DRZAVA_ID,'
      '       OZNAKA,'
      '       NAZIV,'
      '       PRIVZET_JEZIK_SK,'
      '       VALUTA_ID,'
      '       DRZAVA_ID_SURS,'
      '       NAZIV_SURS,'
      '       TITULA_M,'
      '       TITULA_Z,'
      '       NAGOVOR_M,'
      '       NAGOVOR_Z,'
      '       NARODNOST,'
      '       REGIJA_ID,'
      '       PRIJ_OBRAZEC,'
      '       EU,'
      '       SIFRANT_POST'
      '  FROM DRZAVA')
    Left = 816
    Top = 184
  end
  object dsDrzave: TDataSource
    DataSet = sqlDrzave
    Left = 888
    Top = 184
  end
  object TimerSearchBox: TTimer
    Enabled = False
    Interval = 1500
    OnTimer = TimerSearchBoxTimer
    Left = 472
    Top = 8
  end
  object dsEntitete: TDataSource
    DataSet = sqlGOSTIiskanje
    Left = 936
    Top = 176
  end
  object sqlGOSTIiskanje: TFDQuery
    AutoCalcFields = False
    BeforeOpen = sqlGOSTIiskanjeBeforeOpen
    Connection = dmBazeRos.dbRecepcija
    FetchOptions.AssignedValues = [evItems, evRowsetSize, evCursorKind]
    SQL.Strings = (
      'SELECT '
      
        'GOST_ID, SUBSTR(G.NAZIV,0,50) AS NAZIV , EMSO, DAT_ROJSTVA, ZZZS' +
        'STEV, D.NAZIV AS DRZAVA, SPOL,  NAS_ULICA,'
      '   NAS_POSTA, NAS_KRAJ,  '
      '   TEL, FAX, EMAIL, CRM'
      'FROM GOST G INNER JOIN DRZAVA D ON'
      'G.DRZAVA_ID = D.DRZAVA_ID '
      
        'WHERE (CAST(GOST_ID AS VARCHAR(14)) LIKE :PISKALNIK  OR UPPER(G.' +
        'NAZIV) LIKE UPPER(:PISKALNIK) OR UPPER(G.EMAIL) LIKE UPPER(:PISK' +
        'ALNIK)) AND G.V_UPORABI=1'
      ''
      ''
      ''
      '/*(CAST('#39' + FieldName +'
      '          '#39' AS VARCHAR(20)) LIKE :piskalnik)'#39';'
      
        '(CAST(CAST(GOST_ID as DECIMAL(10,0)) AS VARCHAR(10)) LIKE :PISKA' +
        'LNIK   OR UPPER( G.NAZIV) LIKE UPPER(:PISKALNIK))'
      '*/')
    Left = 1012
    Top = 112
    ParamData = <
      item
        Name = 'PISKALNIK'
        DataType = ftString
        ParamType = ptInput
      end>
  end
  object FDGUIxAsyncExecuteDialog1: TFDGUIxAsyncExecuteDialog
    Provider = 'Forms'
    Left = 984
    Top = 178
  end
  object ilNaborIkon: TImageList
    Left = 400
    Top = 8
    Bitmap = {
      494C01011F002100040010001000FFFFFFFFFF10FFFFFFFFFFFFFFFF424D3600
      0000000000003600000028000000400000008000000001002000000000000080
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000323232605F5F5FB87F7F7FF55F5F5FB832323260000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00004C543C810000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000032323260646464C23131315F0808080F3131315F646464C2323232600000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000097A776FF4C543C8100000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000002828284D223B484D72C4
      EEFF72C4EEFF72C4EEFF72C4EEFF72C4EEFF72C4EEFF72C4EEFF72C4EEFF72C4
      EEFF72C4EEFF72C4EEFF223B484D000000000000000000000000000000000000
      00005F5F5FB83131315F0000000000000000000000003131315F5F5F5FB80000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000097A776FF97A776FF97A7
      76FF97A776FF97A776FF4C543C81000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000848484FF2828284D223B
      484D72C4EEFF72C4EEFF72C4EEFF72C4EEFF72C4EEFF72C4EEFF72C4EEFF72C4
      EEFF72C4EEFF72C4EEFF72C4EEFF223B484D0000000000000000000000000000
      00007F7F7FF50808080F0000000000000000000000000808080F7F7F7FF50000
      000000000000000000000000000000000000835D37B7B8824DFFB8824DFFB882
      4DFFB8824DFFB8824DFFB8824DFFB8824DFF0000000097A776FF97A776FF97A7
      76FF97A776FF97A776FF97A776FF4B533A7E0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000848484FF848484FF2828
      284D223B484D72C4EEFF72C4EEFF72C4EEFF72C4EEFF72C4EEFF72C4EEFF72C4
      EEFF72C4EEFF72C4EEFF72C4EEFF72C4EEFF0000000000000000000000000000
      0000848484FF000000003A3A3A70747474E03A3A3A7000000000848484FF0000
      000000000000000000000000000000000000B8824DFF000000005B40267EB882
      4DFFB8824DFFB8824DFFB8824DFFB8824DFF0000000097A776FF97A776FF97A7
      76FF97A776FF97A776FF4B533A7E000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000848484FF848484FF8484
      84FF2828284D223B484D72C4EEFF72C4EEFF72C4EEFF72C4EEFF72C4EEFF72C4
      EEFF72C4EEFF72C4EEFF72C4EEFF72C4EEFF0000000000000000000000000000
      0000848484FF00000000747474E000000000747474E000000000848484FF0000
      000000000000000000000000000000000000B8824DFF5D422781000000005B40
      267EB8824DFFB8824DFFB8824DFF5B40267E0000000000000000000000000000
      000097A776FF4B533A7E00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000848484FF848484FF8484
      84FF848484FF2828284D000000000000000000000000223B484D72C4EEFF72C4
      EEFF72C4EEFF72C4EEFF72C4EEFF72C4EEFF0000000000000000000000000000
      0000848484FF00000000848484FF00000000848484FF00000000848484FF0000
      000000000000000000000000000000000000B8824DFFB8824DFF5D4227810000
      00005B40267EB8824DFF5B40267E000000005B40267EB8824DFF5B40267E0000
      00004B533A7E000000005D422781000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000848484FF848484FF8484
      84FF848484FF848484FF848484FF848484FF848484FF2828284D000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000848484FF00000000848484FF00000000848484FF00000000848484FF0000
      000000000000000000000000000000000000B8824DFFB8824DFFB8824DFF5D42
      2781000000005B40267E000000005D422781000000005B40267E000000000000
      0000000000005D422781B8824DFF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000848484FF848484FF8484
      84FF848484FF848484FF848484FF848484FF646464C2646464C2646464C28484
      84FF848484FF848484FF848484FF000000000000000000000000000000000000
      0000848484FF00000000848484FF00000000848484FF00000000848484FF0000
      000000000000000000000000000000000000B8824DFFB8824DFFB8824DFFB882
      4DFF5B40267E000000005D422781B8824DFF5D422781000000005B40267EB882
      4DFFB8824DFFB8824DFFB8824DFF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000848484FF848484FF8484
      84FF848484FF848484FF848484FF848484FF2D2D2D574E41357F2D2D2D578484
      84FF848484FF848484FF848484FF000000000000000000000000000000000000
      0000848484FF00000000848484FF00000000848484FF00000000848484FF0000
      000000000000000000000000000000000000B8824DFFB8824DFFB8824DFF5B40
      267E000000005D422781B8824DFFB8824DFFB8824DFF5D422781000000005B40
      267EB8824DFFB8824DFFB8824DFF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000848484FF848484FF8484
      84FF848484FF848484FF848484FF848484FF1010101F7E5B37B31010101F2121
      2140000000000000000000000000000000000000000000000000000000000000
      0000848484FF00000000848484FF00000000848484FF00000000848484FF0000
      000000000000000000000000000000000000B8824DFFB8824DFF5B40267E0000
      00005D422781B8824DFFB8824DFFB8824DFFB8824DFFB8824DFF5D4227810000
      00005B40267EB8824DFFB8824DFF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000848484FF848484FF8484
      84FF848484FF848484FF848484FF848484FF05050509A27144E08A613ABF3F2D
      1B58130E081BB8824DFF251A0F33000000000000000000000000000000000000
      0000848484FF00000000848484FF00000000848484FF00000000848484FF0000
      000000000000000000000000000000000000B8824DFF5B40267E000000005D42
      2781B8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFF5D42
      2781000000005B40267EB8824DFF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000002828284D848484FF8484
      84FF848484FF848484FF848484FF2828284D000000006E4D2E99B8824DFF9D70
      41DB9D7041DBB8824DFFB8824DFF251A0F330000000000000000000000000000
      0000848484FF000000000000000000000000848484FF00000000000000000000
      000000000000000000000000000000000000B8824DFF000000005D422781B882
      4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
      4DFF5D42278100000000B8824DFF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000092683ECCB882
      4DFFB8824DFFB8824DFFB8824DFFB8824DFF0000000000000000000000000000
      00007B7B7BF01010101F000000001010101F7B7B7BF000000000000000000000
      000000000000000000000000000000000000886038BDB8824DFFB8824DFFB882
      4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
      4DFFB8824DFFB8824DFF886038BD000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000005F43
      28838B623AC0B8824DFFB8824DFF251A0F330000000000000000000000000000
      0000535353A04949498F1010101F4949498F535353A000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000B8824DFF251A0F33000000000000000000000000000000000000
      00001D1D1D38535353A07B7B7BF0535353A01D1D1D3800000000000000000000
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
      0000848484FF0000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000251A0F33B882
      4DFFB8824DFFB8824DFFB8824DFF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000848484FF8484
      84FF848484FF848484FF848484FF848484FF848484FF848484FF848484FF8484
      84FF848484FF848484FF000000000000000000000000848484FF848484FF8484
      84FF0000000000000000848484FF848484FF848484FF848484FF000000000000
      0000848484FF848484FF848484FF000000000000000000000000000000000000
      0000848484FF0000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000251A0F33B8824DFFB882
      4DFFB8824DFFB8824DFF251A0F33000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000848484FFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFF848484FF000000000000000000000000848484FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000848484FF000000000000000000000000000000000000
      0000848484FF0000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000251A0F33B8824DFFB8824DFFB882
      4DFFB8824DFF251A0F33151E414D4463D8FF4463D8FF151E414D000000000000
      0000000000000000000000000000000000000000000000000000848484FFFFFF
      FFFFD4B494FFD4B494FFD4B494FFD4B494FFD4B494FFD4B494FFD4B494FFD4B4
      94FFFFFFFFFF848484FF000000000000000000000000848484FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000848484FF000000000000000000000000000000000000
      0000848484FF0000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000B8824DFFB8824DFFB8824DFFB882
      4DFF251A0F33151E414D4463D8FF4463D8FF4463D8FF4463D8FF151E414D0000
      0000000000000000000000000000000000000000000000000000848484FFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFF00000000000000000000000000000000000000000000
      0000B8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
      4DFF000000000000000000000000000000000000000000000000000000000000
      0000848484FF0000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000B8824DFFB8824DFFB8824DFF251A
      0F33151E414D4463D8FF4463D8FF4463D8FF4463D8FF4463D8FF4463D8FF151E
      414D000000000000000000000000000000000000000000000000848484FFFFFF
      FFFFD4B494FFD4B494FFD4B494FFD4B494FFD4B494FFD4B494FFD4B494FFFFFF
      FFFF97A776FF97A776FF00000000000000000000000000000000000000000000
      0000B8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
      4DFF000000000000000000000000000000000000000000000000000000000000
      0000848484FF0000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000251A0F33B8824DFF251A0F33151E
      414D4463D8FF4463D8FF4463D8FF4463D8FF4463D8FF4463D8FF4463D8FF4463
      D8FF151E414D0000000000000000000000000000000000000000848484FFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFF97A776FF97A776FF000000000000000000000000848484FF000000000000
      0000B8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
      4DFF0000000000000000848484FF000000000000000000000000000000000000
      0000848484FF00000000636D4DA70F100C190000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000004463
      D8FF4463D8FF4463D8FF4463D8FF4463D8FF4463D8FF4463D8FF4463D8FF4463
      D8FF4463D8FF151E414D00000000000000000000000000000000848484FFFFFF
      FFFF97A776FF97A776FF97A776FF97A776FF97A776FFFFFFFFFF97A776FF97A7
      76FF97A776FF97A776FF97A776FF97A776FF00000000848484FF000000000000
      0000B8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
      4DFF0000000000000000848484FF000000000000000000000000000000000000
      0000848484FF0000000097A776FF8E9D6FEF3F46326B01010102000000000000
      0000000000000000000000000000000000000000000000000000000000004463
      D8FF4463D8FF4463D8FF4463D8FF4463D8FF4463D8FF4463D8FF4463D8FF4463
      D8FF4463D8FF4463D8FF151E414D000000000000000000000000848484FFFFFF
      FFFF97A776FF97A776FF97A776FF97A776FF97A776FFFFFFFFFF97A776FF97A7
      76FF97A776FF97A776FF97A776FF97A776FF00000000848484FF000000000000
      0000B8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
      4DFF0000000000000000848484FF000000000000000000000000000000000000
      0000848484FF0000000097A776FF97A776FF97A776FF78835DCA1C1F16300000
      000000000000000000000000000000000000000000000000000000000000151E
      414D4463D8FF4463D8FF4463D8FF4463D8FF4463D8FF4463D8FF4463D8FF4463
      D8FF4463D8FF4463D8FF4463D8FF000000000000000000000000848484FFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFF97A776FF97A776FF000000000000000000000000848484FF000000000000
      0000B8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
      4DFF0000000000000000848484FF000000000000000000000000000000000000
      0000848484FF0000000097A776FF97A776FF97A776FF97A776FF95A373FB555E
      428F0708060C0000000000000000000000000000000000000000000000000000
      0000151E414D4463D8FF4463D8FF4463D8FF4463D8FF4463D8FF4463D8FF4463
      D8FF4463D8FF4463D8FF4463D8FF000000000000000000000000848484FFFFFF
      FFFFD4B494FFD4B494FFD4B494FFD4B494FFD4B494FFD4B494FFD4B494FFFFFF
      FFFF97A776FF97A776FF00000000000000000000000000000000000000000000
      0000B8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
      4DFF000000000000000000000000000000000000000000000000000000000000
      0000848484FF0000000097A776FF97A776FF97A776FF97A776FF97A776FF97A7
      76FF869568E32F34255000000000000000000000000000000000000000000000
      000000000000151E414D4463D8FF4463D8FF4463D8FF4463D8FF4463D8FF4463
      D8FF4463D8FF4463D8FF151E414D000000000000000000000000848484FFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFF00000000000000000000000000000000000000000000
      0000B8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
      4DFF000000000000000000000000000000000000000000000000000000000000
      0000848484FF0000000097A776FF97A776FF97A776FF97A776FF97A776FF97A7
      76FF859368E02E32244D00000000000000000000000000000000000000000000
      00000000000000000000151E414D4463D8FF4463D8FF4463D8FF4463D8FF4463
      D8FF4463D8FF151E414D00000000000000000000000000000000848484FFFFFF
      FFFFD4B494FFD4B494FFD4B494FFD4B494FFD4B494FFD4B494FFD4B494FFD4B4
      94FFFFFFFFFF848484FF000000000000000000000000848484FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000848484FF000000000000000000000000000000000000
      0000848484FF0000000097A776FF97A776FF97A776FF97A776FF95A373FB545D
      428E0708060C0000000000000000000000000000000000000000000000000000
      0000000000000000000000000000151E414D4463D8FF4463D8FF4463D8FF4463
      D8FF151E414D0000000000000000000000000000000000000000848484FFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFF848484FF000000000000000000000000848484FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000848484FF000000000000000000000000000000000000
      0000848484FF0000000097A776FF97A776FF97A776FF79865ECC1E2118330000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000151E414D4463D8FF4463D8FF151E
      414D000000000000000000000000000000000000000000000000848484FF8484
      84FF848484FF848484FF848484FF848484FF848484FF828282FE848484FF8484
      84FF848484FF848484FF000000000000000000000000848484FF848484FF8484
      84FF0000000000000000848484FF848484FF848484FF848484FF000000000000
      0000848484FF848484FF848484FF000000000000000000000000000000000000
      0000848484FF0000000097A776FF909E6FF34249336F02020103000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000848484FF00000000697552B211130D1D0000000000000000000000000000
      00000000000000000000000000000000000000000000848484FF848484FF8484
      84FF848484FF848484FF848484FF848484FF848484FF848484FF848484FF8484
      84FF000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000848484FF848484FF8484
      84FF848484FF848484FF848484FF848484FF848484FF848484FF848484FF8484
      84FF0000000000000000000000000000000000000000848484FF848484FF8484
      84FF848484FF848484FF848484FF848484FF848484FF848484FF848484FF8484
      84FF0000000000000000000000000000000000000000848484FFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8484
      84FF00000000000000000000000000000000B8824DFFB8824DFFB8824DFFB882
      4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
      4DFFB8824DFFB8824DFFB8824DFFB8824DFF00000000848484FFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8484
      84FF0000000000000000000000000000000000000000848484FFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8484
      84FF0000000000000000000000000000000000000000848484FFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8484
      84FF00000000000000000000000000000000B8824DFF0000000000000000B882
      4DFF0000000000000000B8824DFF0000000000000000B8824DFF000000000000
      0000B8824DFF0000000000000000B8824DFF00000000848484FFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE3CEB9FFBA8352FFB882
      4DFF7B5634AB0906040C00000000000000000000000098836EFFBA8352FFB882
      4DFFCFAA88FFFCF9F7FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8484
      84FF0000000000000000000000000000000000000000848484FFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8484
      84FF848484FF848484FF848484FF00000000B8824DFF0000000000000000B882
      4DFF0000000000000000B8824DFF0000000000000000B8824DFF000000000000
      0000B8824DFF0000000000000000B8824DFF00000000848484FFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFE3D7FFB381
      52FFB8824DFFAE8358FF8A837DFF0000000000000000848484FFEFE3D7FFBF8D
      5EFFB8824DFFC59A6FFFF7F0EAFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8484
      84FF848484FF848484FF848484FF0000000000000000848484FFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8484
      84FFFFFFFFFFFFFFFFFF848484FF00000000B8824DFFB8824DFFB8824DFFB882
      4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
      4DFFB8824DFFB8824DFFB8824DFFB8824DFF00000000848484FFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8984
      7EFFC69C73FFB8824DFFB2824FFF2A1E123A00000000848484FFFFFFFFFFF7F2
      ECFFC69C73FFB8824DFFBD8D5AFFEFE3D7FFFFFFFFFFFFFFFFFFFFFFFFFF8484
      84FFFFFFFFFFFFFFFFFF848484FF0000000000000000848484FFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8484
      84FFFFFFFFFFFFFFFFFF848484FF00000000B8824DFF0000000000000000B882
      4DFF0000000000000000B8824DFF0000000000000000B8824DFF000000000000
      0000B8824DFF0000000000000000B8824DFF00000000848484FFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFB8824DFFB8824DFFB8824DFFB882
      4DFFB8824DFFB8824DFFB8824DFFB37C4BF8B8824DFFB8824DFFB8824DFFB882
      4DFFB8824DFFB8824DFFB8824DFFBA8352FFFFFFFFFFFFFFFFFFFFFFFFFF8484
      84FFFFFFFFFFFFFFFFFF848484FF0000000000000000848484FFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8484
      84FFFFFFFFFFFFFFFFFF848484FF00000000B8824DFF0000000000000000B882
      4DFF0000000000000000B8824DFF0000000000000000B8824DFF000000000000
      0000B8824DFF0000000000000000B8824DFF00000000848484FFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFB8824DFFB8824DFFB8824DFFB882
      4DFFB8824DFFB8824DFFB8824DFFB47F49F9B8824DFFB8824DFFB8824DFFB882
      4DFFB8824DFFB8824DFFB8824DFFBA8550FFFFFFFFFFFFFFFFFFFFFFFFFF8484
      84FFFFFFFFFFFFFFFFFF848484FF0000000000000000848484FFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8484
      84FFFFFFFFFFFFFFFFFF848484FF00000000B8824DFFB8824DFFB8824DFFB882
      4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
      4DFFB8824DFFB8824DFFB8824DFFB8824DFF00000000848484FFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8A83
      7FFFC89D73FFB8824DFFB58151FF2E21134000000000848484FFFFFFFFFFF8F2
      EDFFC89D73FFB8824DFFBD8959FFEDE0D2FFFFFFFFFFFFFFFFFFFFFFFFFF8484
      84FFFFFFFFFFFFFFFFFF848484FF0000000000000000848484FFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8484
      84FFFFFFFFFFFFFFFFFF848484FF00000000B8824DFF0000000000000000B882
      4DFF0000000000000000B8824DFF0000000000000000B8824DFF000000000000
      0000B8824DFF0000000000000000B8824DFF00000000848484FFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFE4D8FFB182
      51FFB8824DFFC09163FF8D847BFF0000000000000000848484FFEFE4D8FFBE8F
      5EFFB8824DFFC09163FFF4EBE2FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8484
      84FFFFFFFFFFFFFFFFFF848484FF0000000000000000848484FFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF848484FF848484FF848484FF8484
      84FFFFFFFFFFFFFFFFFF848484FF00000000B8824DFF0000000000000000B882
      4DFF0000000000000000B8824DFF0000000000000000B8824DFF000000000000
      0000B8824DFF0000000000000000B8824DFF00000000848484FFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF848484FF98836FFFB7804FFFB882
      4DFFC69C73FFF9F4F0FF848484FF000000000000000098836FFFBA8352FFB882
      4DFFC69C73FFF9F4F0FFFFFFFFFFFFFFFFFF848484FF848484FF848484FF8484
      84FFFFFFFFFFFFFFFFFF848484FF0000000000000000848484FFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF848484FFFFFFFFFF9D9D9DFFE6E6
      E6FFFFFFFFFFFFFFFFFF848484FF00000000B8824DFFB8824DFFB8824DFFB882
      4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
      4DFFB8824DFFB8824DFFB8824DFFB8824DFF00000000848484FFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF848484FFFFFFFFFF9D9D9DFFE6E6
      E6FFFFFFFFFFFFFFFFFF848484FF0000000000000000848484FFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF848484FFFFFFFFFF9D9D9DFFE6E6
      E6FFFFFFFFFFFFFFFFFF848484FF0000000000000000848484FFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF848484FF9D9D9DFFE6E6E6FFFFFF
      FFFFFFFFFFFFFFFFFFFF848484FF00000000B8824DFF0000000000000000B882
      4DFF0000000000000000B8824DFF0000000000000000B8824DFF000000000000
      0000B8824DFF0000000000000000B8824DFF00000000848484FFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF848484FF9D9D9DFFE6E6E6FFFFFF
      FFFFFFFFFFFFFFFFFFFF848484FF0000000000000000848484FFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF848484FF9D9D9DFFE6E6E6FFFFFF
      FFFFFFFFFFFFFFFFFFFF848484FF0000000000000000848484FF848484FF8484
      84FF848484FF848484FF848484FF848484FF848484FFE6E6E6FFFFFFFFFF8484
      84FF848484FF848484FF848484FF00000000B8824DFF0000000000000000B882
      4DFF0000000000000000B8824DFF0000000000000000B8824DFF000000000000
      0000B8824DFF0000000000000000B8824DFF00000000848484FF848484FF8484
      84FF848484FF848484FF848484FF848484FF848484FFE6E6E6FFFFFFFFFF8484
      84FF848484FF848484FF848484FF0000000000000000848484FF848484FF8484
      84FF848484FF848484FF848484FF848484FF848484FFE6E6E6FFFFFFFFFF8484
      84FF848484FF848484FF848484FF000000000000000000000000000000000000
      0000848484FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8484
      84FFF9F9F9FA7A7A7ADD1A1A1A3300000000B8824DFFB8824DFFB8824DFFB882
      4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
      4DFFB8824DFFB8824DFFB8824DFFB8824DFF0000000000000000000000000000
      0000848484FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8484
      84FFF8F8F8FA797979DD1A1A1A33000000000000000000000000000000000000
      0000848484FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8484
      84FFF8F8F8FA797979DD1A1A1A33000000000000000000000000000000000000
      0000848484FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8484
      84FF7A7A7ADD1A1A1A330000000000000000B8824DFFB8824DFFB8824DFFB882
      4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
      4DFFB8824DFFB8824DFFB8824DFFB8824DFF0000000000000000000000000000
      0000848484FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8484
      84FF797979DD1A1A1A3300000000000000000000000000000000000000000000
      0000848484FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8484
      84FF797979DD1A1A1A3300000000000000000000000000000000000000000000
      0000848484FF848484FF848484FF848484FF848484FF848484FF828282FE8484
      84FF1A1A1A33000000000000000000000000B8824DFFB8824DFFB8824DFFB882
      4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
      4DFFB8824DFFB8824DFFB8824DFFB8824DFF0000000000000000000000000000
      0000848484FF848484FF848484FF848484FF848484FF848484FF818181FE8484
      84FF1A1A1A330000000000000000000000000000000000000000000000000000
      0000848484FF848484FF848484FF848484FF848484FF848484FF818181FE8484
      84FF1A1A1A330000000000000000000000000000000000000000000000000000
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
      0000000000000000000000000000000000000000000000000000F39621FFF396
      21FFE58B1DF03722083A000000000000000000000000000000003722083AE58B
      1DF0F39621FFF39621FF000000000000000000000000000000008754128E6C42
      0F71000000000000000000000000000000000000000000000000000000000000
      00006C420F718754128E00000000000000000000000000000000000000000000
      0000150F091D51392270835D37B7A97647EAA97647EA835D37B751392270150F
      091D00000000000000000000000000000000B8824DFFB8824DFFB8824DFFB882
      4DFFB8824DFFB8824DFF000000000000000000000000B8824DFFB8824DFFB882
      4DFFB8824DFFB8824DFFB8824DFF000000000000000000000000F39621FFF396
      21FF7B4C11810000000000000000000000000000000000000000000000008150
      1289F39621FFF39621FF000000000000000000000000000000006C420F71F396
      21FF6C420F710E09020F663F0E6B0000000000000000663F0E6B0E09020F6C42
      0F71F39621FF6C420F710000000000000000000000000000000000000000291D
      11397F5A34B0B8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFF3928
      184F00000000000000000000000000000000B8824DFFB8824DFFB8824DFFB882
      4DFFB8824DFFB8824DFF000000000000000000000000B8824DFFB8824DFFB882
      4DFFB8824DFFB8824DFFB8824DFF000000000000000000000000E58B1DF09A5F
      15A2EE9221FC4A2E0A4E00000000000000000000000000000000613C0D66F093
      21FE925B139BE58B1DF000000000000000000000000000000000000000006C42
      0F71F39621FFD5811DDF9D6015A500000000000000009D6015A5D5811DDFF396
      21FF6C420F710000000000000000000000000000000000000000150F091D7F5A
      34B0B8824DFF8A613ABF4A341F661610091F1610091F4A341F663E2C1A560000
      00003827174D000000000000000000000000B8824DFF4A341F66B8824DFFB882
      4DFFB8824DFFB8824DFF000000000000000000000000B8824DFFB8824DFFB882
      4DFFB8824DFF4A341F66B8824DFF0000000000000000000000003722083A0101
      000190591497E89120F61D12041E0000000000000000472C0A4AF09321FE774A
      107D000000003722083A00000000000000000000000000000000000000000E09
      020FD5811DDFF39621FFB97118C20000000000000000B97118C2F39621FFD581
      1DDF0E09020F000000000000000000000000000000000000000051392270B882
      4DFF8A613ABF21170E2E00000000000000000000000000000000000000003827
      174DB8824DFF3827174D0000000000000000B8824DFF4A341F66B8824DFFB882
      4DFFB8824DFFB8824DFF000000000000000000000000B8824DFFB8824DFFB882
      4DFFB8824DFF4A341F66B8824DFF000000000000000000000000000000000000
      000003020003482D0A4C0000000000000000000000000604010653330B570000
      0000000000000000000000000000000000000000000000000000000000006B42
      0E70A26416AABC7419C57D4D118400000000000000007E4E1184BC7419C5A264
      16AA6B420E700000000000000000000000000000000000000000835D37B7B882
      4DFF4A341F6600000000000000000000000000000000000000003827174DB882
      4DFFB8824DFFB8824DFF3827174D00000000B8824DFF4A341F66B8824DFFB882
      4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
      4DFFB8824DFF4A341F66B8824DFF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000B8824DFFB8824DFFB8824DFFB882
      4DFFB8824DFFB8824DFFB8824DFF00000000020302043827174DB8824DFFB882
      4DFFB8824DFFB8824DFFB8824DFF3827174DB8824DFF4A341F66B8824DFFB882
      4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
      4DFFB8824DFF4A341F66B8824DFF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000003827174DB8824DFFB8824DFFB882
      4DFFB8824DFFB8824DFF3827174D0000000000000000B8824DFFB8824DFFB882
      4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
      4DFFB8824DFFB8824DFFB8824DFF00000000B8824DFFB8824DFFB8824DFFB882
      4DFFB8824DFFB8824DFFB8824DFF000000000000000000000000000000000000
      0000000000004F310B530A06010A00000000000000000805010855340C590000
      0000000000000000000000000000000000000000000000000000000000006B42
      0E70A26416AABC7419C57D4D118400000000000000007C4D1182BC7419C5A264
      16AA6C420F71000000000000000000000000000000003827174DB8824DFFB882
      4DFFB8824DFF3827174D00000000000000000000000000000000000000004A34
      1F66B8824DFF835D37B7000000000000000000000000B8824DFF4A341F66B882
      4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
      4DFF4A341F66B8824DFF000000000000000000000000000000003722083A0000
      00006B420E70F39621FF52330B56000000000000000050310B54F09321FE784A
      107E000000003722083A00000000000000000000000000000000000000000E09
      020FD5811DDFF39621FFB97118C20000000000000000B97118C2F39621FFD584
      1DE00E09020F0000000000000000000000000000000000000000422E1B5BB882
      4DFF3827174D000000000000000000000000000000000000000021170E2E8A61
      3ABFB8824DFF51392270000000000000000000000000B8824DFFB8824DFFB882
      4DFFB8824DFFB8824DFFB8824DFF00000000B8824DFFB8824DFFB8824DFFB882
      4DFFB8824DFFB8824DFF00000000000000000000000000000000E58B1DF08954
      1390F09321FE6E440F730000000000000000000000000000000068400E6DF093
      21FE945B139BE58B1DF000000000000000000000000000000000000000007247
      1078F09321FED4831CDE9D6015A500000000000000009D6015A5D4821DDEF093
      21FE7247107800000000000000000000000000000000000000000C0805103827
      174D01010001563D24774A341F661610091F1610091F4A341F668A613ABFB882
      4DFF7F5A34B0150F091D00000000000000000000000000000000B8824DFF4A34
      1F66B8824DFFB8824DFFB8824DFF00000000B8824DFFB8824DFFB8824DFF4A34
      1F66B8824DFF0000000000000000000000000000000000000000F39621FFF396
      21FF8C5613940000000000000000000000000000000000000000000000008552
      138CF39621FFF39621FF000000000000000000000000000000007548107BF093
      21FE653E0E6A0E09020F663F0E6B000000000000000067400E6C0E09020F643E
      0E69F09321FE7649107C00000000000000000000000000000000000000000101
      00014F38216EB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFF7F5A
      34B0291D11390000000000000000000000000000000000000000B8824DFF4A34
      1F66B8824DFFB8824DFFB8824DFF00000000B8824DFFB8824DFFB8824DFF4A34
      1F66B8824DFF0000000000000000000000000000000000000000F39621FFF396
      21FFE58B1DF03722083A000000000000000000000000000000003722083AE58B
      1DF0F39621FFF39621FF00000000000000000000000000000000784A107E623D
      0D67000000000000000000000000000000000000000000000000000000000000
      0000613C0D66784A107E00000000000000000000000000000000000000000000
      0000150F091D51392270835D37B7A97647EAA97647EA835D37B751392270150F
      091D000000000000000000000000000000000000000000000000B8824DFFB882
      4DFFB8824DFFB8824DFFB8824DFF00000000B8824DFFB8824DFFB8824DFFB882
      4DFFB8824DFF0000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000B882
      4DFFB8824DFFB8824DFF000000000000000000000000B8824DFFB8824DFFB882
      4DFF000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000B882
      4DFFB8824DFFB8824DFF000000000000000000000000B8824DFFB8824DFFB882
      4DFF000000000000000000000000000000004463D8FF4463D8FF4463D8FF4463
      D8FF4463D8FF4463D8FF4463D8FF4463D8FF4463D8FF4463D8FF4463D8FF4463
      D8FF4463D8FF4463D8FF4463D8FF4463D8FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000131C3C471E2B5F700000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000001F2D6375131C3C47000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000004463D8FF4463D8FF4463D8FF4463
      D8FF4463D8FF4463D8FF4463D8FF4463D8FF4463D8FF4463D8FF4463D8FF4463
      D8FF4463D8FF4463D8FF4463D8FF4463D8FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000131C3C474260CFF64463D8FF1F2D
      6173000000000000000000000000000000000000000000000000000000000000
      0000202E65774463D8FF4260D0F7131C3C47000000007E4B69B7AF6A93FFAF6A
      93FFAF6A93FFAF6A93FFAF6A93FFAF6A93FFAF6A93FFAF6A93FFAF6A93FFAF6A
      93FFAF6A93FFAF6A93FF7E4B69B7000000004463D8FF4463D8FF4463D8FF3047
      9CB82638798F4463D8FF4463D8FF4463D8FF4463D8FF4463D8FF4463D8FF2536
      758A30479CB84463D8FF4463D8FF4463D8FF0000000000000000000000000000
      000000000000000000000C0E0A15000000000000000000000000000000000000
      0000000000000000000000000000000000002130687B4463D8FF4463D8FF4463
      D8FF1F2D6173000000000000000000000000000000000000000000000000202E
      65774463D8FF4463D8FF4463D8FF212F677A00000000AF6A93FFAF6A93FFAF6A
      93FFAF6A93FFAF6A93FFAF6A93FFAF6A93FFAF6A93FFAF6A93FFAF6A93FFAF6A
      93FFAF6A93FFAF6A93FFAF6A93FF000000004463D8FF4463D8FF30479CB80203
      0809000000002536778C4463D8FF4463D8FF4463D8FF4463D8FF243573880000
      00000203070830479CB84463D8FF4463D8FF0000000000000000000000000000
      00000000000031362652909E6FF32D32234C0000000000000000000000000000
      0000000000000000000000000000000000000000000022316C7F4463D8FF4463
      D8FF4463D8FF1F2D617300000000000000000000000000000000202E65774463
      D8FF4463D8FF4463D8FF22316B7E0000000000000000AF6A93FFAF6A93FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000AF6A93FFAF6A93FF000000004463D8FF4463D8FF233370840000
      000000000000000000002536778C4463D8FF4463D8FF24357388000000000000
      000000000000233471854463D8FF4463D8FF0000000000000000000000000000
      00003136265292A272F997A776FF92A272F92B30224900000000000000000000
      000000000000000000000000000000000000000000000000000022316C7F4463
      D8FF4463D8FF4463D8FF1F2D61730000000000000000202E65774463D8FF4463
      D8FF4463D8FF22316B7E000000000000000000000000AF6A93FFAF6A93FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000AF6A93FFAF6A93FF000000004463D8FF4463D8FF4463D8FF2232
      6C800000000000000000000000002536778C2435738800000000000000000000
      000022326D814463D8FF4463D8FF4463D8FF0000000000000000000000003136
      265292A272F997A776FF97A776FF97A776FF93A173F82B2F2148000000000000
      0000000000000000000000000000000000000000000000000000000000002231
      6C7F4463D8FF4463D8FF4463D8FF1F2D6173202E65774463D8FF4463D8FF4463
      D8FF22316B7E00000000000000000000000000000000AF6A93FFAF6A93FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000AF6A93FFAF6A93FF000000004463D8FF4463D8FF4463D8FF4463
      D8FF22326C800000000000000000000000000000000000000000000000002232
      6D814463D8FF4463D8FF4463D8FF4463D8FF00000000000000003136265392A2
      72F997A776FF909F70F54951397B93A173F897A776FF93A173F82B2F21480000
      0000000000000000000000000000000000000000000000000000000000000000
      000022316C7F4463D8FF4463D8FF4463D8FF4463D8FF4463D8FF4463D8FF2231
      6B7E0000000000000000000000000000000000000000AF6A93FFAF6A93FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000AF6A93FFAF6A93FF000000004463D8FF4463D8FF4463D8FF4463
      D8FF4463D8FF22326C800000000000000000000000000000000022326D814463
      D8FF4463D8FF4463D8FF4463D8FF4463D8FF0000000005060409839165DD97A7
      76FF909F70F5262A1E40000000002B2F214893A173F897A776FF93A173F82B30
      2249000000000000000000000000000000000000000000000000000000000000
      00000000000022316C7F4463D8FF4463D8FF4463D8FF4463D8FF22316B7E0000
      00000000000000000000000000000000000000000000AF6A93FFAF6A93FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000AF6A93FFAF6A93FF000000004463D8FF4463D8FF4463D8FF4463
      D8FF4463D8FF24357388000000000000000000000000000000002536768B4463
      D8FF4463D8FF4463D8FF4463D8FF4463D8FF000000000000000015171023808D
      64D8262A1E400000000000000000000000002B2F214893A173F897A776FF93A1
      73F82B3022490000000000000000000000000000000000000000000000000000
      000000000000202E65774463D8FF4463D8FF4463D8FF4463D8FF1F2D62740000
      00000000000000000000000000000000000000000000AF6A93FFAF6A93FFAF6A
      93FFAF6A93FFAF6A93FFAF6A93FFAF6A93FFAF6A93FFAF6A93FFAF6A93FFAF6A
      93FFAF6A93FFAF6A93FFAF6A93FF000000004463D8FF4463D8FF4463D8FF4463
      D8FF243573880000000000000000000000000000000000000000000000002536
      768B4463D8FF4463D8FF4463D8FF4463D8FF0000000000000000000000000202
      010300000000000000000000000000000000000000002B2F214893A173F897A7
      76FF93A173F82B30224900000000000000000000000000000000000000000000
      0000202E65774463D8FF4463D8FF4463D8FF4463D8FF4463D8FF4463D8FF1F2D
      62740000000000000000000000000000000000000000AF6A93FFAF6A93FFAF6A
      93FFAF6A93FFAF6A93FFAF6A93FFAF6A93FFAF6A93FFAF6A93FFAF6A93FFAF6A
      93FFAF6A93FFAF6A93FFAF6A93FF000000004463D8FF4463D8FF4463D8FF2435
      738800000000000000000000000022326D8122326C8000000000000000000000
      00002536768B4463D8FF4463D8FF4463D8FF0000000000000000000000000000
      00000000000000000000000000000000000000000000000000002B2F214893A1
      73F897A776FF93A173F82B30224900000000000000000000000000000000202E
      65774463D8FF4463D8FF4463D8FF22316B7E22316C7F4463D8FF4463D8FF4463
      D8FF1F2D627400000000000000000000000000000000AF6A93FFAF6A93FFAF6A
      93FF000000000000000000000000000000000000000000000000000000000000
      0000AF6A93FFAF6A93FFAF6A93FF000000004463D8FF4463D8FF2536758A0000
      0000000000000000000023326E824463D8FF4463D8FF22326C80000000000000
      0000000000002637778D4463D8FF4463D8FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000002B2F
      214893A173F897A776FF76825BC7010100010000000000000000202E65774463
      D8FF4463D8FF4463D8FF21316A7D000000000000000022316C7F4463D8FF4463
      D8FF4463D8FF1F2D6274000000000000000000000000AF6A93FFAF6A93FFAF6A
      93FF00000000AF6A93FFAF6A93FFAF6A93FFAF6A93FFAF6A93FFAF6A93FF0000
      0000AF6A93FFAF6A93FFAF6A93FF000000004463D8FF4463D8FF2F4497B20202
      05060000000023326E824463D8FF4463D8FF4463D8FF4463D8FF22326C800000
      0000020205062F4596B14463D8FF4463D8FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00002B2F214874825CC60B0C08120000000000000000202E65774463D8FF4463
      D8FF4463D8FF21316A7D0000000000000000000000000000000022316C7F4463
      D8FF4463D8FF4463D8FF1F2D62740000000000000000AF6A93FFAF6A93FFAF6A
      93FF00000000AF6A93FFAF6A93FFAF6A93FFAF6A93FF00000000AF6A93FF0000
      0000AF6A93FFAF6A93FFAF6A93FF000000004463D8FF4463D8FF4463D8FF2F44
      97B2233471854463D8FF4463D8FF4463D8FF4463D8FF4463D8FF4463D8FF2333
      70842F4497B24463D8FF4463D8FF4463D8FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000101000100000000000000001F2D63754463D8FF4463D8FF4463
      D8FF21316A7D0000000000000000000000000000000000000000000000002231
      6C7F4463D8FF4463D8FF4463D8FF1E2C617200000000AF6A93FFAF6A93FFAF6A
      93FF00000000AF6A93FFAF6A93FFAF6A93FFAF6A93FF00000000AF6A93FF0000
      0000AF6A93FFAF6A93FFAF6A93FF000000004463D8FF4463D8FF4463D8FF4463
      D8FF4463D8FF4463D8FF4463D8FF4463D8FF4463D8FF4463D8FF4463D8FF4463
      D8FF4463D8FF4463D8FF4463D8FF4463D8FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000151E414D4161D3F94463D8FF2131
      6A7D000000000000000000000000000000000000000000000000000000000000
      000022316C7F4463D8FF4161D3F9151E424E00000000824F6DBDAF6A93FFAF6A
      93FF00000000AF6A93FFAF6A93FFAF6A93FFAF6A93FFAF6A93FFAF6A93FF0000
      0000AF6A93FFAF6A93FF824F6DBD000000004463D8FF4463D8FF4463D8FF4463
      D8FF4463D8FF4463D8FF4463D8FF4463D8FF4463D8FF4463D8FF4463D8FF4463
      D8FF4463D8FF4463D8FF4463D8FF4463D8FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000151E414D212F677A0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000002130687B151E414D000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00004C543C810000000000000000000000000000000000000000000000000000
      00003324154666482B8D90653BC7AC7948F0AC7948F090653BC766482B8D3324
      1546000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000848484FF848484FF848484FF0000
      0000848484FF848484FF848484FF4F4F4F990000000000000000000000000000
      0000848484FF848484FF848484FF848484FF848484FF848484FF848484FF8484
      84FF000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000097A776FF4C543C810000000000000000000000000000000017100A206447
      2A8CAE7C48F3B8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFAE7C
      48F364472A8C17100A2000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000848484FF000000000000
      000000000000848484FF00000000848484FF0000000000000000000000000000
      0000848484FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8484
      84FF0000000000000000000000000000000000000000000000007E4B69B7AF6A
      93FFAF6A93FFAF6A93FFAF6A93FFAF6A93FF0000000097A776FF97A776FF97A7
      76FF97A776FF97A776FF4C543C81000000000000000017100A20765231A3B882
      4DFFB8824DFFB8824DFFB8824DFFB37D4BF8B47F4AF9B8824DFFB8824DFFB882
      4DFFB8824DFF765231A317100A2000000000B8824DFFB8824DFFB8824DFFB882
      4DFFB8824DFFB8824DFF000000000000000000000000848484FF000000000000
      000000000000848484FF00000000848484FF2626264A848484FF848484FF8484
      84FF848484FFFFFFFFFFB8824DFFB8824DFFB8824DFFB8824DFFFFFFFFFF8484
      84FF848484FF848484FF848484FF2626264A0000000000000000AF6A93FFAF6A
      93FFAF6A93FFAF6A93FFAF6A93FFAF6A93FF0000000097A776FF97A776FF97A7
      76FF97A776FF97A776FF97A776FF4B533A7E0000000064472A8CB8824DFFB882
      4DFFB8824DFFB8824DFFA17344E10C0905110D090512A67445E6B8824DFFB882
      4DFFB8824DFFB8824DFF64472A8C00000000B8824DFFB8824DFFB8824DFFB882
      4DFFB8824DFFB8824DFF0000000000000000848484FF848484FF848484FF0000
      0000848484FF848484FF848484FF4F4F4F99848484FF848484FF848484FF8484
      84FF848484FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8484
      84FF848484FF848484FF848484FF848484FF0000000000000000AF6A93FFAF6A
      93FF000000000000000000000000000000000000000097A776FF97A776FF97A7
      76FF97A776FF97A776FF4B533A7E0000000033241546AE7C48F3B8824DFFB882
      4DFFB8824DFFB8824DFF9F6F42DC060503090907040DA47445E3B8824DFFB882
      4DFFB8824DFFB8824DFFAE7C48F333241546B8824DFF4A341F66B8824DFFB882
      4DFFB8824DFFB8824DFF00000000000000000000000000000000000000000000
      000000000000000000000000000000000000848484FF848484FF848484FF8484
      84FF848484FF848484FF848484FF848484FF848484FF848484FF848484FF8484
      84FF848484FF0000000000000000848484FF0000000000000000AF6A93FFAF6A
      93FF000000000000000000000000000000000000000000000000000000000000
      000097A776FF4B533A7E000000000000000066482B8DB8824DFFB8824DFFB882
      4DFFB8824DFFB8824DFFB8824DFF92683ECC9A6D3FD5B8824DFFB8824DFFB882
      4DFFB8824DFFB8824DFFB8824DFF66482B8DB8824DFF4A341F66B8824DFFB882
      4DFFB8824DFFB8824DFF000000000000000000000000B8824DFFB8824DFFB882
      4DFFB8824DFF4A341F66B8824DFF00000000848484FF848484FF848484FF8484
      84FF848484FF848484FF848484FF848484FF848484FF848484FF848484FF8484
      84FF848484FF848484FF848484FF848484FF0000000000000000AF6A93FFAF6A
      93FF000000000000000000000000000000000000000000000000000000000000
      00004B533A7E00000000000000000000000090653BC7B8824DFFB8824DFFB882
      4DFFB8824DFFB8824DFFA27243E2000000003D2B1A55B8824DFFB8824DFFB882
      4DFFB8824DFFB8824DFFB8824DFF90653BC7B8824DFF4A341F66B8824DFFB882
      4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
      4DFFB8824DFF4A341F66B8824DFF00000000848484FF848484FF848484FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000848484FF848484FF848484FF0000000000000000AF6A93FFAF6A
      93FFAF6A93FFAF6A93FFAF6A93FFAF6A93FFAF6A93FFAF6A93FFAF6A93FFAF6A
      93FFAF6A93FFAF6A93FF0000000000000000AC7948F0B8824DFFB8824DFFB882
      4DFFB8824DFFB8824DFFAE7C48F30906040C0D0905129C6D40D8B8824DFFB882
      4DFFB8824DFFB8824DFFB8824DFFAC7948F0B8824DFF4A341F66B8824DFFB882
      4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
      4DFFB8824DFF4A341F66B8824DFF00000000767676E6848484FF848484FF0000
      0000B8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
      4DFF00000000848484FF848484FF767676E60000000000000000AF6A93FFAF6A
      93FFAF6A93FFAF6A93FFAF6A93FFAF6A93FFAF6A93FFAF6A93FFAF6A93FFAF6A
      93FFAF6A93FFAF6A93FF0000000000000000AC7948F0B8824DFFB8824DFFB882
      4DFFB8824DFFB8824DFFB8824DFF7D5834AD050402070F0B0615986A3FD2B882
      4DFFB8824DFFB8824DFFB8824DFFAC7948F0B8824DFFB8824DFFB8824DFFB882
      4DFFB8824DFFB8824DFFB8824DFF00000000B8824DFFB8824DFFB8824DFFB882
      4DFFB8824DFFB8824DFFB8824DFF0000000026262649848484FF848484FF0000
      0000B8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
      4DFF00000000848484FF848484FF262626490000000000000000AF6A93FFAF6A
      93FF000000000000000000000000000000000000000000000000000000000000
      0000AF6A93FFAF6A93FF000000000000000090653BC7B8824DFFB8824DFFB882
      4DFFB8824DFFB8824DFFB8824DFFB8824DFF735230A00000000020170E2DB882
      4DFFB8824DFFB8824DFFB8824DFF90653BC700000000B8824DFF4A341F66B882
      4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
      4DFF4A341F66B8824DFF00000000000000000000000000000000000000000000
      0000848484FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8484
      84FF000000000000000000000000000000000000000000000000AF6A93FFAF6A
      93FF00000000AF6A93FFAF6A93FFAF6A93FFAF6A93FFAF6A93FFAF6A93FF0000
      0000AF6A93FFAF6A93FF000000000000000066482B8DB8824DFFB8824DFFB882
      4DFFB8824DFF956A3FCF9C6E42DAB8824DFF94693ECD0000000000000000B47F
      4AF9B8824DFFB8824DFFB8824DFF66482B8D00000000B8824DFFB8824DFFB882
      4DFFB8824DFFB8824DFFB8824DFF00000000B8824DFFB8824DFFB8824DFFB882
      4DFFB8824DFFB8824DFF00000000000000000000000000000000000000000000
      0000848484FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8484
      84FF000000000000000000000000000000000000000000000000AF6A93FFAF6A
      93FF00000000AF6A93FFAF6A93FFAF6A93FFAF6A93FF00000000AF6A93FF0000
      0000AF6A93FFAF6A93FF000000000000000033241546AE7C48F3B8824DFFB882
      4DFFB8824DFF765332A5020201031E150C290D090512000000001B130B25B882
      4DFFB8824DFFB8824DFFAE7C48F3332415460000000000000000B8824DFF4A34
      1F66B8824DFFB8824DFFB8824DFF00000000B8824DFFB8824DFFB8824DFF4A34
      1F66B8824DFF0000000000000000000000000000000000000000000000000000
      0000848484FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8484
      84FF000000000000000000000000000000000000000000000000AF6A93FFAF6A
      93FF00000000AF6A93FFAF6A93FFAF6A93FFAF6A93FF00000000AF6A93FF0000
      0000AF6A93FFAF6A93FF00000000000000000000000064472A8CB8824DFFB882
      4DFFB8824DFF986A3FD22A1E123A0705030A060402082D20133F996B3FD4B882
      4DFFB8824DFFB8824DFF64472A8C000000000000000000000000B8824DFF4A34
      1F66B8824DFFB8824DFFB8824DFF00000000B8824DFFB8824DFFB8824DFF4A34
      1F66B8824DFF0000000000000000000000000000000000000000000000000000
      0000848484FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8484
      84FF000000000000000000000000000000000000000000000000824F6DBDAF6A
      93FF00000000AF6A93FFAF6A93FFAF6A93FFAF6A93FFAF6A93FFAF6A93FF0000
      0000AF6A93FF824F6DBD00000000000000000000000017100A20765231A3B882
      4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
      4DFFB8824DFF765231A317100A20000000000000000000000000B8824DFFB882
      4DFFB8824DFFB8824DFFB8824DFF00000000B8824DFFB8824DFFB8824DFFB882
      4DFFB8824DFF0000000000000000000000000000000000000000000000000000
      0000848484FF848484FF848484FF848484FF848484FF848484FF848484FF8484
      84FF000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000017100A206447
      2A8CAE7C48F3B8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFAE7C
      48F364472A8C17100A200000000000000000000000000000000000000000B882
      4DFFB8824DFFB8824DFF000000000000000000000000B8824DFFB8824DFFB882
      4DFF000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00003324154666482B8D90653BC7AC7948F0AC7948F090653BC766482B8D3324
      154600000000000000000000000000000000000000000000000000000000B882
      4DFFB8824DFFB8824DFF000000000000000000000000B8824DFFB8824DFFB882
      4DFF000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000B8824DFFB8824DFFB8824DFF251A
      0F33000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000003827174DB8824DFF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000B8824DFFB8824DFF00000000000000000000
      0000000000000000000000000000000000000000000000000000848484FF8484
      84FF848484FF848484FF848484FFFFFFFFFFB8824DFFB8824DFFF1E6DBFFB882
      4DFF251A0F330000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00003827174DB8824DFFB8824DFF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000B8824DFFB8824DFF00000000000000000000
      0000000000000000000000000000000000000000000000000000848484FFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFB8824DFFF1E6DBFFB8824DFFB882
      4DFFB8824DFF251A0F3300000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000003827
      174DB8824DFFB8824DFFB8824DFFB4804CFB9F6F42DC795432A747321E630E0A
      0614000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000B8824DFFB8824DFF00000000000000000000
      0000000000000000000000000000000000000000000000000000848484FFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF1E6DBFFB8824DFFB8824DFFB882
      4DFFB8824DFFB8824DFF251A0F33000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000003827174DB882
      4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFF7B58
      34AC2B1E123B0000000000000000000000000000000000000000000000000000
      0000000000000000000000000000B8824DFFB8824DFF00000000000000000000
      0000000000000000000000000000000000000000000000000000848484FFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF1E6DBFFB8824DFFB882
      4DFFB8824DFFB8824DFFB8824DFF251A0F330000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000003827
      174DB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
      4DFF855E38B91E150C2900000000000000000000000000000000000000000000
      0000000000000000000000000000B8824DFFB8824DFF00000000000000000000
      0000000000000000000000000000000000000000000000000000848484FFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF1E6DBFFB882
      4DFFB8824DFFB8824DFF251A0F33B8824DFF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000484F38792124
      19373827174DB8824DFFB8824DFF060402082A1E123A61442886A17344E1B882
      4DFFB8824DFF5D42278100000000000000000000000000000000000000000000
      0000000000000000000000000000B8824DFFB8824DFF00000000000000000000
      0000000000000000000000000000000000000000000000000000848484FFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF1E6
      DBFFB8824DFFF1E6DBFFB8824DFFB8824DFF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000076845CC98D9C
      6EF0212419373827174DB8824DFF0000000000000000000000004C36206AB882
      4DFFB8824DFF90663DC9000000000000000000000000B8824DFFB8824DFFB882
      4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
      4DFFB8824DFFB8824DFFB8824DFF000000000000000000000000848484FFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFF1E6DBFFB8824DFFB8824DFF251A0F33000000004463D8FF4463D8FF4463
      D8FF4463D8FF4463D8FF4463D8FF4463D8FF4463D8FF4463D8FF4463D8FF4463
      D8FF4463D8FF4463D8FF4463D8FF00000000000000000000000093A173F897A7
      76FF8D9C6EF0020302040000000000000000000000000000000003020104AC79
      48F0B8824DFFB37D4BF8000000000000000000000000B8824DFFB8824DFFB882
      4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
      4DFFB8824DFFB8824DFFB8824DFF000000000000000000000000848484FFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFF0000000000000000000000004463D8FF4463D8FF4463
      D8FF4463D8FF4463D8FF4463D8FF4463D8FF4463D8FF4463D8FF4463D8FF4463
      D8FF4463D8FF4463D8FF4463D8FF00000000000000000000000076845CC997A7
      76FF97A776FF3F45316A00000000000000000000000097A776FF2E32244D281C
      1137AC7948F090663DC900000000000000000000000000000000000000000000
      0000000000000000000000000000B8824DFFB8824DFF00000000000000000000
      0000000000000000000000000000000000000000000000000000848484FFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFF848484FF00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000004C543C8197A7
      76FF97A776FF849267E14F583D8622261B3A0505040897A776FF97A776FF2E32
      244D281C1137573E257900000000000000000000000000000000000000000000
      0000000000000000000000000000B8824DFFB8824DFF00000000000000000000
      0000000000000000000000000000000000000000000000000000848484FFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFF848484FF00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000181B13296E78
      56B997A776FF97A776FF97A776FF97A776FF97A776FF97A776FF97A776FF97A7
      76FF2E32244D0000000000000000000000000000000000000000000000000000
      0000000000000000000000000000B8824DFFB8824DFF00000000000000000000
      0000000000000000000000000000000000000000000000000000848484FFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF848484FF8484
      84FF848484FF848484FF00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000002327
      1B3B667150AC97A776FF97A776FF97A776FF97A776FF97A776FF97A776FF97A7
      76FF97A776FF2E32244D00000000000000000000000000000000000000000000
      0000000000000000000000000000B8824DFFB8824DFF00000000000000000000
      0000000000000000000000000000000000000000000000000000848484FFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF848484FFF9F9
      F9FA7A7A7ADD1A1A1A3300000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000C0D09143B412E63636D4DA7818F66DC95A373FB97A776FF97A776FF97A7
      76FF2E32244D0000000000000000000000000000000000000000000000000000
      0000000000000000000000000000B8824DFFB8824DFF00000000000000000000
      0000000000000000000000000000000000000000000000000000848484FFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF848484FF7A7A
      7ADD1A1A1A330000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000097A776FF97A776FF2E32
      244D000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000B8824DFFB8824DFF00000000000000000000
      0000000000000000000000000000000000000000000000000000848484FF8484
      84FF848484FF848484FF848484FF848484FF848484FF828282FE848484FF1A1A
      1A33000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000097A776FF2E32244D0000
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
      0000000000000000000000000000000000000000000000000000000000003827
      174D000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000003827174D0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000003827174D00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000003827
      174D000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000B882
      4DFFB8824DFF00000000000000000000000000000000000000003827174DB882
      4DFF000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000003827174DB8824DFF0000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000B8824DFF3827174D000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000B882
      4DFF3827174D0000000000000000000000000000000000000000B8824DFFB882
      4DFF00000000000000000000000000000000000000000000000000000000B882
      4DFFB8824DFF000000000000000000000000000000003827174DB8824DFFB882
      4DFF000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000003827174DB8824DFFB8824DFF0000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000B8824DFFB8824DFF3827174D0000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000B882
      4DFFB8824DFF3827174D00000000000000000000000000000000B8824DFFB882
      4DFF00000000000000000000000000000000000000000000000000000000B882
      4DFFB8824DFF0000000000000000000000003827174DB8824DFFB8824DFFB882
      4DFF000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000003827174DB8824DFFB8824DFFB8824DFF0000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000B8824DFFB8824DFFB8824DFF3827174D00000000000000000000
      000000000000000000000000000000000000000000000000000000000000B882
      4DFFB8824DFFB8824DFF3827174D000000000000000000000000B8824DFFB882
      4DFF00000000000000000000000000000000000000000000000000000000B882
      4DFFB8824DFF00000000000000003827174DB8824DFFB8824DFFB8824DFFB882
      4DFF000000000000000000000000000000000000000000000000000000000000
      000000000000000000003827174DB8824DFFB8824DFFB8824DFFB8824DFF0000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000B8824DFFB8824DFFB8824DFFB8824DFF3827174D000000000000
      000000000000000000000000000000000000000000000000000000000000B882
      4DFFB8824DFFB8824DFFB8824DFF3827174D0000000000000000B8824DFFB882
      4DFF00000000000000000000000000000000000000000000000000000000B882
      4DFFB8824DFF000000003827174DB8824DFFB8824DFFB8824DFFB8824DFFB882
      4DFF000000000000000000000000000000000000000000000000000000000000
      0000000000003827174DB8824DFFB8824DFFB8824DFFB8824DFFB8824DFF0000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000B8824DFFB8824DFFB8824DFFB8824DFFB8824DFF3827174D0000
      000000000000000000000000000000000000000000000000000000000000B882
      4DFFB8824DFFB8824DFFB8824DFFB8824DFF3827174D00000000B8824DFFB882
      4DFF00000000000000000000000000000000000000000000000000000000B882
      4DFFB8824DFF3827174DB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
      4DFF000000000000000000000000000000000000000000000000000000000000
      00003827174DB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFF0000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000B8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFF3827
      174D00000000000000000000000000000000000000000000000000000000B882
      4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFF3827174DB8824DFFB882
      4DFF00000000000000000000000000000000000000000000000000000000B882
      4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
      4DFF000000000000000000000000000000000000000000000000000000003827
      174DB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFF0000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000B8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
      4DFF3827174D000000000000000000000000000000000000000000000000B882
      4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
      4DFF00000000000000000000000000000000000000000000000000000000B882
      4DFFB8824DFF3827174DB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
      4DFF000000000000000000000000000000000000000000000000000000000000
      00003827174DB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFF0000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000B8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFF3827
      174D00000000000000000000000000000000000000000000000000000000B882
      4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFF3827174DB8824DFFB882
      4DFF00000000000000000000000000000000000000000000000000000000B882
      4DFFB8824DFF000000003827174DB8824DFFB8824DFFB8824DFFB8824DFFB882
      4DFF000000000000000000000000000000000000000000000000000000000000
      0000000000003827174DB8824DFFB8824DFFB8824DFFB8824DFFB8824DFF0000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000B8824DFFB8824DFFB8824DFFB8824DFFB8824DFF3827174D0000
      000000000000000000000000000000000000000000000000000000000000B882
      4DFFB8824DFFB8824DFFB8824DFFB8824DFF3827174D00000000B8824DFFB882
      4DFF00000000000000000000000000000000000000000000000000000000B882
      4DFFB8824DFF00000000000000003827174DB8824DFFB8824DFFB8824DFFB882
      4DFF000000000000000000000000000000000000000000000000000000000000
      000000000000000000003827174DB8824DFFB8824DFFB8824DFFB8824DFF0000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000B8824DFFB8824DFFB8824DFFB8824DFF3827174D000000000000
      000000000000000000000000000000000000000000000000000000000000B882
      4DFFB8824DFFB8824DFFB8824DFF3827174D0000000000000000B8824DFFB882
      4DFF00000000000000000000000000000000000000000000000000000000B882
      4DFFB8824DFF0000000000000000000000003827174DB8824DFFB8824DFFB882
      4DFF000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000003827174DB8824DFFB8824DFFB8824DFF0000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000B8824DFFB8824DFFB8824DFF3827174D00000000000000000000
      000000000000000000000000000000000000000000000000000000000000B882
      4DFFB8824DFFB8824DFF3827174D000000000000000000000000B8824DFFB882
      4DFF00000000000000000000000000000000000000000000000000000000B882
      4DFFB8824DFF000000000000000000000000000000003827174DB8824DFFB882
      4DFF000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000003827174DB8824DFFB8824DFF0000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000B8824DFFB8824DFF3827174D0000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000B882
      4DFFB8824DFF3827174D00000000000000000000000000000000B8824DFFB882
      4DFF00000000000000000000000000000000000000000000000000000000B882
      4DFFB8824DFF00000000000000000000000000000000000000003827174DB882
      4DFF000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000003827174DB8824DFF0000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000B8824DFF3827174D000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000B882
      4DFF3827174D0000000000000000000000000000000000000000B8824DFFB882
      4DFF000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000003827
      174D000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000003827174D0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000003827174D00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000003827
      174D000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000424D3E000000000000003E000000
      2800000040000000800000000100010000000000000400000000000000000000
      000000000000000000000000FFFFFF00FFFFF83FFFF70000FFFFF01FFFF30000
      8001F39FFF8100008000F39F008000008000F45F408100008000F55F20F30000
      8380F55F11150000803FF55F0AB900008001F55F044100008001F55F08210000
      800FF55F101100008001F55F200900008080F77F40050000FFC0F27F00010000
      FFE0F07FFFFF0000FFF9F07FFFFF0000FFFFFFFFFFFFF7FFC1FFC0038C31F7FF
      81FFC003BFFDF7FF003FC003BFFDF7FF001FC003F00FF7FF000FC003F00FF7FF
      0007C003B00DF4FFE003C000B00DF43FE001C000B00DF41FE001C003B00DF407
      F001C003F00FF403F801C003F00FF403FC03C003BFFDF407FE07C003BFFDF41F
      FF0FC0038C31F43FFFFFFFFFFFFFF4FF800FFFFF800F800F800F0000800F800F
      800F6DB68003800F80016DB680018001800100008000800180016DB680000001
      80016DB680000001800100008000800180016DB68001800180016DB680018001
      800100008001800180016DB68001800180016DB680018001F0010000F001F001
      F0030000F003F003F0070000F007F007FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      C3C3CFF3F00F0381C7E3C183E00F0381C3C3E187C0170381C18BE187C3E30381
      F39FE187C7C10001FFFFFFFF01000001FFFFFFFF01800101F99FE18783E38003
      D18BE187C7C38103C3C3E187C003C107C7E3C183E007C107C3C3CFF3F00FC107
      FFFFFFFFFFFFE38FFFFFFFFFFFFFE38F0000FFFF9FF9FFFF0000FFFF0FF08001
      0000FDFF07E080010000F8FF83C19FF90000F07FC1839FF90000E03FE0079FF9
      0000C01FF00F9FF90000820FF81F9FF90000C707F81F80010000EF83F00F8001
      0000FFC1E0078FF10000FFE0C18388110000FFF183C188510000FFFB07E08851
      0000FFFF0FF088110000FFFF9FF9FFFFFFFFFFF7F00FFF10F00FFFF3C003FFBA
      F00FC081800103BA0000C080800103100000CF81000003FF0006CFF300000381
      0000CFF7010000011FF8C003000000011008C003000001011008CFF300408003
      F00FC81300608103F00FC8530040C107F00FC8538001C107F00FC8138001C107
      F00FFFFFC003E38FFFFFFFFFF00FE38FFFFFFFFFFF0FFFFFF9FFFE7FC007FFFF
      F1FFFE7FC003FFFFE00FFE7FC001FFFFC007FE7FC000FFFFE003FE7FC000FFFF
      C003FE7FC000FFFFC1C38001C0008001C3C38001C0038001C383FE7FC003FFFF
      C003FE7FC003FFFFC007FE7FC003FFFFE003FE7FC003FFFFF007FE7FC007FFFF
      FF8FFE7FC00FFFFFFF9FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFFFDFFBFFEFFF
      E7CFFF9FF9FFE7CFE78FFF1FF8FFE3CFE70FFE1FF87FE1CFE60FFC1FF83FE0CF
      E40FF81FF81FE04FE00FF01FF80FE00FE00FE01FF807E00FE00FF01FF80FE00F
      E40FF81FF81FE04FE60FFC1FF83FE0CFE70FFE1FF87FE1CFE78FFF1FF8FFE3CF
      E7CFFF9FF9FFE7CFFFEFFFDFFBFFEFFF00000000000000000000000000000000
      000000000000}
  end
  object sqlGost: TFDQuery
    BeforeOpen = sqlGostBeforeOpen
    AfterOpen = sqlGostAfterOpen
    AfterInsert = sqlGostAfterInsert
    BeforeEdit = sqlGostBeforeEdit
    BeforePost = sqlGostBeforePost
    AfterPost = sqlGostAfterPost
    OnNewRecord = sqlGostNewRecord
    IndexFieldNames = 'NAZIV'
    Connection = dmBazeRos.dbRecepcija
    FetchOptions.AssignedValues = [evItems]
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    SQL.Strings = (
      'SELECT GOST_ID,'
      '       TIP_GOST,'
      '       STALNOST,'
      '       NAZIV,'
      '       SPOL,'
      '       DAT_ROJSTVA,'
      '       EMSO,'
      '       KRAJ_ROJSTVA,'
      '       NAS_ULICA,'
      '       NAS_POSTA,'
      '       NAS_KRAJ,'
      '       OBCINA_ID,'
      '       DRZAVA_ID,'
      '       POKLIC_ID,'
      '       DEJAVNOST_ID,'
      '       STOPNJA_IZOB,'
      '       STAN,'
      '       INTERES,'
      '       OPOMBA,'
      '       TEL,'
      '       FAX,'
      '       EMAIL,'
      '       TITULA,'
      '       PRIPADNOST,'
      '       PRIIMEK,'
      '       IME,'
      '       BONUS,'
      '       DRZAVLJAN_ID,'
      '       CRM_ID,'
      '       OPOMBA2,'
      '       OSEBA_ID_STAT,'
      '       CRM_RAZRED_ID,'
      '       DATUM_SPREMEMBE,'
      '       SPREJET_OBRAZEC,'
      '       DATUM_OBRAZEC,'
      '       JEZIK_SK,'
      '       CRM,'
      '       TEL_GSM,'
      '       PZ_KARTICA,'
      '       VIR_PRIDOBITVE,'
      '       STRM_PRISTOPA,'
      '       OPERATER_PRISTOPA,'
      '       DATUM_PRISTOPA,'
      '       SKUPAJ_TOCKE,'
      '       KORISCENE_TOCKE,'
      '       STANJE,'
      '       NIVO_CLANSTVA,'
      '       PARTNER_ID,'
      '       CRM_OBRAZEC_PODPISAN,'
      '       CRM_DATUM_PODPISA,'
      '       CRM_STATUS_CLANSTVA,'
      '       OSEBA_ID_SPREMEMBE,'
      '       SPOROCILA_PREK,'
      '       TIP_OBRAZEC,'
      '       WRM,'
      '       TIP_STALNOSTI_ID,'
      '       TIP_SPECIFIK_ID,'
      '       TIP_SLH_ID,'
      '       INDEKS,'
      '       PRISTOPNA_IZJAVA,'
      '       DATUM_VPISA,'
      '       TUJA_SIFRA,'
      '       DATUM_PREKLIC,'
      '       DATUM_CLAN,'
      '       ZZZSSTEV,'
      '       V_UPORABI'
      '  FROM GOST WHERE GOST_ID=:pgostid')
    Left = 696
    Top = 120
    ParamData = <
      item
        Name = 'PGOSTID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object sqlGostGOST_ID: TFloatField
      CustomConstraint = 'GOST_ID<>0'
      FieldName = 'GOST_ID'
      Origin = 'GOST_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlGostTIP_GOST: TStringField
      FieldName = 'TIP_GOST'
      Origin = 'TIP_GOST'
      Required = True
      Size = 1
    end
    object sqlGostNAZIV: TStringField
      FieldName = 'NAZIV'
      Origin = 'NAZIV'
      Required = True
      Size = 50
    end
    object sqlGostSPOL: TStringField
      FieldName = 'SPOL'
      Origin = 'SPOL'
      Size = 1
    end
    object sqlGostDAT_ROJSTVA: TDateTimeField
      FieldName = 'DAT_ROJSTVA'
      Origin = 'DAT_ROJSTVA'
    end
    object sqlGostEMSO: TStringField
      FieldName = 'EMSO'
      Origin = 'EMSO'
      Size = 13
    end
    object sqlGostKRAJ_ROJSTVA: TStringField
      FieldName = 'KRAJ_ROJSTVA'
      Origin = 'KRAJ_ROJSTVA'
      Size = 60
    end
    object sqlGostNAS_ULICA: TStringField
      FieldName = 'NAS_ULICA'
      Origin = 'NAS_ULICA'
      Size = 30
    end
    object sqlGostNAS_POSTA: TStringField
      FieldName = 'NAS_POSTA'
      Origin = 'NAS_POSTA'
      Size = 9
    end
    object sqlGostNAS_KRAJ: TStringField
      FieldName = 'NAS_KRAJ'
      Origin = 'NAS_KRAJ'
      Size = 30
    end
    object sqlGostOBCINA_ID: TFloatField
      FieldName = 'OBCINA_ID'
      Origin = 'OBCINA_ID'
    end
    object sqlGostDRZAVA_ID: TFloatField
      FieldName = 'DRZAVA_ID'
      Origin = 'DRZAVA_ID'
    end
    object sqlGostPOKLIC_ID: TStringField
      FieldName = 'POKLIC_ID'
      Origin = 'POKLIC_ID'
      Size = 2
    end
    object sqlGostDEJAVNOST_ID: TStringField
      FieldName = 'DEJAVNOST_ID'
      Origin = 'DEJAVNOST_ID'
      Size = 10
    end
    object sqlGostSTOPNJA_IZOB: TFloatField
      FieldName = 'STOPNJA_IZOB'
      Origin = 'STOPNJA_IZOB'
    end
    object sqlGostSTAN: TFloatField
      FieldName = 'STAN'
      Origin = 'STAN'
    end
    object sqlGostINTERES: TFloatField
      FieldName = 'INTERES'
      Origin = 'INTERES'
    end
    object sqlGostOPOMBA: TStringField
      FieldName = 'OPOMBA'
      Origin = 'OPOMBA'
      Size = 255
    end
    object sqlGostTEL: TStringField
      FieldName = 'TEL'
      Origin = 'TEL'
      Size = 50
    end
    object sqlGostFAX: TStringField
      FieldName = 'FAX'
      Origin = 'FAX'
      Size = 50
    end
    object sqlGostEMAIL: TStringField
      FieldName = 'EMAIL'
      Origin = 'EMAIL'
      Size = 50
    end
    object sqlGostTITULA: TStringField
      FieldName = 'TITULA'
      Origin = 'TITULA'
    end
    object sqlGostPRIPADNOST: TStringField
      FieldName = 'PRIPADNOST'
      Origin = 'PRIPADNOST'
    end
    object sqlGostPRIIMEK: TStringField
      FieldName = 'PRIIMEK'
      Origin = 'PRIIMEK'
      Size = 40
    end
    object sqlGostIME: TStringField
      FieldName = 'IME'
      Origin = 'IME'
      Size = 40
    end
    object sqlGostBONUS: TFloatField
      FieldName = 'BONUS'
      Origin = 'BONUS'
    end
    object sqlGostDRZAVLJAN_ID: TFloatField
      FieldName = 'DRZAVLJAN_ID'
      Origin = 'DRZAVLJAN_ID'
    end
    object sqlGostCRM_ID: TStringField
      FieldName = 'CRM_ID'
      Origin = 'CRM_ID'
      Size = 24
    end
    object sqlGostOPOMBA2: TStringField
      FieldName = 'OPOMBA2'
      Origin = 'OPOMBA2'
      Size = 1000
    end
    object sqlGostOSEBA_ID_STAT: TFloatField
      FieldName = 'OSEBA_ID_STAT'
      Origin = 'OSEBA_ID_STAT'
    end
    object sqlGostCRM_RAZRED_ID: TFloatField
      FieldName = 'CRM_RAZRED_ID'
      Origin = 'CRM_RAZRED_ID'
    end
    object sqlGostDATUM_SPREMEMBE: TDateTimeField
      FieldName = 'DATUM_SPREMEMBE'
      Origin = 'DATUM_SPREMEMBE'
    end
    object sqlGostSPREJET_OBRAZEC: TStringField
      FieldName = 'SPREJET_OBRAZEC'
      Origin = 'SPREJET_OBRAZEC'
      Size = 1
    end
    object sqlGostDATUM_OBRAZEC: TDateTimeField
      FieldName = 'DATUM_OBRAZEC'
      Origin = 'DATUM_OBRAZEC'
    end
    object sqlGostJEZIK_SK: TFloatField
      FieldName = 'JEZIK_SK'
      Origin = 'JEZIK_SK'
    end
    object sqlGostCRM: TFloatField
      FieldName = 'CRM'
      Origin = 'CRM'
    end
    object sqlGostTEL_GSM: TStringField
      FieldName = 'TEL_GSM'
      Origin = 'TEL_GSM'
      Size = 100
    end
    object sqlGostPZ_KARTICA: TStringField
      FieldName = 'PZ_KARTICA'
      Origin = 'PZ_KARTICA'
      Size = 255
    end
    object sqlGostVIR_PRIDOBITVE: TStringField
      FieldName = 'VIR_PRIDOBITVE'
      Origin = 'VIR_PRIDOBITVE'
      Size = 255
    end
    object sqlGostSTRM_PRISTOPA: TFloatField
      FieldName = 'STRM_PRISTOPA'
      Origin = 'STRM_PRISTOPA'
    end
    object sqlGostOPERATER_PRISTOPA: TFloatField
      FieldName = 'OPERATER_PRISTOPA'
      Origin = 'OPERATER_PRISTOPA'
    end
    object sqlGostDATUM_PRISTOPA: TDateTimeField
      FieldName = 'DATUM_PRISTOPA'
      Origin = 'DATUM_PRISTOPA'
    end
    object sqlGostSKUPAJ_TOCKE: TFloatField
      FieldName = 'SKUPAJ_TOCKE'
      Origin = 'SKUPAJ_TOCKE'
    end
    object sqlGostKORISCENE_TOCKE: TFloatField
      FieldName = 'KORISCENE_TOCKE'
      Origin = 'KORISCENE_TOCKE'
    end
    object sqlGostSTANJE: TFloatField
      FieldName = 'STANJE'
      Origin = 'STANJE'
    end
    object sqlGostNIVO_CLANSTVA: TFloatField
      FieldName = 'NIVO_CLANSTVA'
      Origin = 'NIVO_CLANSTVA'
    end
    object sqlGostPARTNER_ID: TFloatField
      FieldName = 'PARTNER_ID'
      Origin = 'PARTNER_ID'
    end
    object sqlGostCRM_DATUM_PODPISA: TDateTimeField
      FieldName = 'CRM_DATUM_PODPISA'
      Origin = 'CRM_DATUM_PODPISA'
    end
    object sqlGostCRM_STATUS_CLANSTVA: TFloatField
      FieldName = 'CRM_STATUS_CLANSTVA'
      Origin = 'CRM_STATUS_CLANSTVA'
    end
    object sqlGostOSEBA_ID_SPREMEMBE: TFloatField
      FieldName = 'OSEBA_ID_SPREMEMBE'
      Origin = 'OSEBA_ID_SPREMEMBE'
    end
    object sqlGostSPOROCILA_PREK: TStringField
      FieldName = 'SPOROCILA_PREK'
      Origin = 'SPOROCILA_PREK'
      Size = 5
    end
    object sqlGostTIP_OBRAZEC: TStringField
      FieldName = 'TIP_OBRAZEC'
      Origin = 'TIP_OBRAZEC'
      Size = 1
    end
    object sqlGostWRM: TStringField
      FieldName = 'WRM'
      Origin = 'WRM'
      Size = 1
    end
    object sqlGostTIP_STALNOSTI_ID: TFloatField
      FieldName = 'TIP_STALNOSTI_ID'
      Origin = 'TIP_STALNOSTI_ID'
    end
    object sqlGostTIP_SPECIFIK_ID: TFloatField
      FieldName = 'TIP_SPECIFIK_ID'
      Origin = 'TIP_SPECIFIK_ID'
    end
    object sqlGostTIP_SLH_ID: TFloatField
      FieldName = 'TIP_SLH_ID'
      Origin = 'TIP_SLH_ID'
    end
    object sqlGostINDEKS: TFloatField
      FieldName = 'INDEKS'
      Origin = 'INDEKS'
    end
    object sqlGostPRISTOPNA_IZJAVA: TStringField
      FieldName = 'PRISTOPNA_IZJAVA'
      Origin = 'PRISTOPNA_IZJAVA'
      Size = 250
    end
    object sqlGostDATUM_VPISA: TDateTimeField
      FieldName = 'DATUM_VPISA'
      Origin = 'DATUM_VPISA'
    end
    object sqlGostTUJA_SIFRA: TStringField
      FieldName = 'TUJA_SIFRA'
      Origin = 'TUJA_SIFRA'
    end
    object sqlGostDATUM_PREKLIC: TDateTimeField
      FieldName = 'DATUM_PREKLIC'
      Origin = 'DATUM_PREKLIC'
    end
    object sqlGostDATUM_CLAN: TDateTimeField
      FieldName = 'DATUM_CLAN'
      Origin = 'DATUM_CLAN'
    end
    object sqlGostV_UPORABI: TFloatField
      FieldName = 'V_UPORABI'
      Origin = 'V_UPORABI'
      Required = True
    end
    object sqlGostCRM_OBRAZEC_PODPISAN: TFloatField
      FieldName = 'CRM_OBRAZEC_PODPISAN'
      Origin = 'CRM_OBRAZEC_PODPISAN'
    end
    object sqlGostSTALNOST: TStringField
      FieldName = 'STALNOST'
      Origin = 'STALNOST'
      Required = True
      Size = 3
    end
    object sqlGostZZZSSTEV: TStringField
      FieldName = 'ZZZSSTEV'
      Origin = 'ZZZSSTEV'
      Size = 9
    end
  end
  object sqlPom: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    Left = 984
    Top = 56
  end
  object dsGost: TDataSource
    DataSet = sqlGost
    Left = 931
    Top = 250
  end
  object sqlOtroci: TFDQuery
    BeforeOpen = sqlOtrociBeforeOpen
    OnNewRecord = sqlOtrociNewRecord
    Connection = dmBazeRos.dbRecepcija
    FetchOptions.AssignedValues = [evItems]
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.KeyFields = 'OTROK_AI'
    SQL.Strings = (
      
        'SELECT OTROK_AI, CRM_ID, LETO_ROJSTVA, SPOL FROM CRM_GOST_OTROCI' +
        ' WHERE CRM_ID=:pgostid')
    Left = 912
    Top = 320
    ParamData = <
      item
        Name = 'PGOSTID'
        DataType = ftInteger
        ParamType = ptInput
      end>
  end
  object dsOtroci: TDataSource
    DataSet = sqlOtroci
    Left = 971
    Top = 314
  end
  object sqlNaslovi: TFDQuery
    BeforeOpen = sqlNasloviBeforeOpen
    OnNewRecord = sqlNasloviNewRecord
    Connection = dmBazeRos.dbRecepcija
    FetchOptions.AssignedValues = [evItems]
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    SQL.Strings = (
      'SELECT NASLOV_AI,'
      '       CRM_ID,'
      '       NASLOV,'
      '       POSTA,'
      '       REGIJA,'
      '       DRZAVA,'
      '       NZP,'
      '       POSTA_KRAJ'
      '  FROM CRM_GOST_NASLOV'
      '   WHERE CRM_ID=:pgostid')
    Left = 912
    Top = 376
    ParamData = <
      item
        Name = 'PGOSTID'
        DataType = ftInteger
        ParamType = ptInput
      end>
  end
  object dsNaslovi: TDataSource
    DataSet = sqlNaslovi
    Left = 971
    Top = 378
  end
  object sqlSDP: TFDQuery
    BeforeOpen = sqlSDPBeforeOpen
    OnNewRecord = sqlSDPNewRecord
    Connection = dmBazeRos.dbRecepcija
    FetchOptions.AssignedValues = [evItems]
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    SQL.Strings = (
      'SELECT SDP_AI,'
      '       CRM_ID,'
      '       SPOL,'
      '       DATUM_ROJSTVA,'
      '       ST_CLANOV_G,'
      '       ST_OTROK,'
      '       POKLIC'
      '  FROM CRM_GOST_SDP  WHERE CRM_ID=:pgostid')
    Left = 880
    Top = 464
    ParamData = <
      item
        Name = 'PGOSTID'
        DataType = ftInteger
        ParamType = ptInput
      end>
  end
  object dsSDP: TDataSource
    DataSet = sqlSDP
    Left = 987
    Top = 418
  end
  object sqlStatus: TFDQuery
    IndexFieldNames = 'NAZIV'
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'SELECT ID, NAZIV FROM CRM_STATUS_CLANSTVA')
    Left = 792
    Top = 360
  end
  object dsStatus: TDataSource
    DataSet = sqlStatus
    Left = 848
    Top = 368
  end
  object sqlZanimaMeCRM_PONUDBE: TFDQuery
    BeforeOpen = sqlNasloviBeforeOpen
    OnNewRecord = sqlSDPNewRecord
    Connection = dmBazeRos.dbRecepcija
    FetchOptions.AssignedValues = [evItems]
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    SQL.Strings = (
      'SELECT *   FROM CRM_PONUDBE ORDER BY IP'
      '')
    Left = 944
    Top = 504
  end
  object dsZanimaMe: TDataSource
    DataSet = sqlZanimaMeCRM_PONUDBE
    Left = 995
    Top = 498
  end
  object sqlCrm_Gost_Ponudbe: TFDQuery
    BeforeOpen = sqlNasloviBeforeOpen
    Connection = dmBazeRos.dbRecepcija
    FetchOptions.AssignedValues = [evItems]
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    SQL.Strings = (
      'SELECT *   FROM CRM_GOST_PONUDBE WHERE GOST_ID=:pgostid')
    Left = 860
    Top = 540
    ParamData = <
      item
        Name = 'PGOSTID'
        DataType = ftInteger
        ParamType = ptInput
      end>
  end
  object dsCrm_Gost_Ponudbe: TDataSource
    DataSet = sqlCrm_Gost_Ponudbe
    Left = 995
    Top = 546
  end
  object sqlStanjeTock: TFDQuery
    BeforeOpen = sqlStanjeTockBeforeOpen
    OnNewRecord = sqlSDPNewRecord
    Connection = dmBazeRos.dbRecepcija
    FetchOptions.AssignedValues = [evItems]
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    SQL.Strings = (
      
        'select  NVL(g.SKUPAJ_TOCKE,0) SKUPAJ_TOCKE, NVL(g.KORISCENE_TOCK' +
        'E,0) KORISCENE_TOCKE, NVL(g.STANJE,0) STANJE, g.NIVO_CLANSTVA,r.' +
        'OPIS'
      
        'from gost g,crmrazred r where R.CRM_RAZRED_ID(+)=g.nivo_clanstva' +
        ' AND G.GOST_ID=:pgostid')
    Left = 704
    Top = 448
    ParamData = <
      item
        Name = 'PGOSTID'
        DataType = ftInteger
        ParamType = ptInput
      end>
  end
  object dsStanjeTock: TDataSource
    DataSet = sqlStanjeTock
    Left = 827
    Top = 466
  end
  object sqlPoste: TFDQuery
    IndexFieldNames = 'NAZIVPOSTA'
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'SELECT POSTA_ID, NAZIVPOSTA, DRZAVA_ID, REGIJA_ID FROM POSTA')
    Left = 732
    Top = 192
  end
  object dsPoste: TDataSource
    DataSet = sqlPoste
    Left = 792
    Top = 196
  end
  object IsciPoste: TwwLookupDialog
    GridTitleAlignment = taLeftJustify
    GridColor = clWindow
    GridOptions = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgPerfectRowFit]
    LookupTable = sqlPoste
    Caption = 'Poste'
    MaxWidth = 0
    MaxHeight = 360
    CharCase = ecNormal
    Left = 547
    Top = 322
  end
  object sqlGdprGost: TFDQuery
    ConnectionName = 'DBRECEPC'
    ResourceOptions.AssignedValues = [rvDirectExecute]
    ResourceOptions.DirectExecute = True
    SQL.Strings = (
      'INSERT INTO GDPR_GOST ('
      '   VPISAL_OSEBA_ID,'
      '   GOST_ID,'
      '   IZVOR,'
      '   VRSTA_OPERACIJE,'
      '   OPIS)'
      '   VALUES ('
      '   :POSEBA_ID,'
      '   :PGOST_ID,'
      '   :PIZVOR,'
      '   :PVO,'
      '   :POPIS'
      '   )')
    Left = 708
    Top = 28
    ParamData = <
      item
        Name = 'POSEBA_ID'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'PGOST_ID'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'PIZVOR'
        DataType = ftString
        ParamType = ptInput
      end
      item
        Name = 'PVO'
        DataType = ftInteger
        ParamType = ptInput
        Value = '1'
      end
      item
        Name = 'POPIS'
        DataType = ftString
        ParamType = ptInput
      end>
  end
  object wwIntl1: TwwIntl
    Navigator.ConfirmDeleteMessage = 'Delete record?'
    Navigator.Hints.FirstHint = 'Move to first record'
    Navigator.Hints.PriorHint = 'Move to prior record'
    Navigator.Hints.NextHint = 'Move to next record'
    Navigator.Hints.LastHint = 'Move to last record'
    Navigator.Hints.InsertHint = 'Insert new record'
    Navigator.Hints.DeleteHint = 'Delete current record'
    Navigator.Hints.EditHint = 'Edit current record'
    Navigator.Hints.PostHint = 'Post changes of current record'
    Navigator.Hints.CancelHint = 'Cancel changes made to current record'
    Navigator.Hints.RefreshHint = 'Refresh the contents of the dataset'
    Navigator.Hints.PriorPageHint = 'Move backward %d records'
    Navigator.Hints.NextPageHint = 'Move forward %d records'
    Navigator.Hints.SaveBookmarkHint = 'Bookmark current record'
    Navigator.Hints.RestoreBookmarkHint = 'Go back to saved bookmark'
    Navigator.Hints.RecordViewDialogHint = 'View current record'
    Navigator.Hints.LocateDialogHint = 'Locate a specific record'
    Navigator.Hints.FilterDialogHint = 'Filter the dataset'
    Navigator.Hints.SearchDialogHint = 'Search the dataset'
    SearchDialog.SearchCharLabel = '&Search Characters'
    SearchDialog.SearchCharShortLabel = '&Search Char'
    SearchDialog.SearchByLabel = 'Search &By'
    SearchDialog.StatusRecLabel = 'Rec #'
    SearchDialog.StatusOfLabel = 'of'
    SearchDialog.SearchCharHint = 'Enter characters for incremental search'
    SearchDialog.SearchByHint = 'Incremental searching and sorting order'
    LocateDialog.FieldValueLabel = 'Field &Value'
    LocateDialog.SearchTypeLabel = '&Search Type'
    LocateDialog.CaseSensitiveLabel = '&Case-sensitive'
    LocateDialog.MatchExactLabel = '&Exact Match'
    LocateDialog.MatchStartLabel = '&Partial Match at Beginning'
    LocateDialog.MatchAnyLabel = 'Partial Match &Anywhere'
    LocateDialog.FieldsLabel = '&Fields'
    LocateDialog.BtnFirst = 'Fi&rst'
    LocateDialog.BtnNext = '&Next'
    LocateDialog.BtnCancel = 'Cancel'
    LocateDialog.BtnClose = 'Close'
    LocateDialog.FieldValueHint = 'Enter field'#39's search value'
    LocateDialog.CaseSensitiveHint = 'Searching is case-sensitive'
    LocateDialog.MatchExactHint = 'Match occurs only if there is an exact match'
    LocateDialog.MatchStartHint = 'Match occurs if the start of the field'#39's value matches'
    LocateDialog.MatchAnyHint = 'Match occurs if any part of the field matches'
    LocateDialog.BtnFirstHint = 'Find first match'
    LocateDialog.BtnNextHint = 'Find next match from current record'
    LocateDialog.FieldNameHint = 'Select the field to search on'
    MonthCalendar.PopupYearLabel = 'Edit Year'
    MonthCalendar.EnterYearPrompt = 'Enter Valid Year'
    GridTitlesAlwaysUseStyle = True
    FilterDialog.BtnViewSummary = 'Povzetek iskanja'
    FilterDialog.BtnViewSummaryHint = 'Povzetek iskanja'
    FilterDialog.BtnNewSearch = '&Novo iskanje'
    FilterDialog.BtnNewSearchHint = 'Za'#269'etek novega iskanja'
    FilterDialog.FieldOrderLabel = 'Field Order'
    FilterDialog.FieldOrderHint = 'Sort'
    FilterDialog.AlphabeticLabel = 'Po abecedi'
    FilterDialog.LogicalLabel = '&Logical'
    FilterDialog.AllFieldsLabel = '&All'
    FilterDialog.SearchedFieldsLabel = '&Iskanje'
    FilterDialog.StartingRangeLabel = '&Za'#269'. vrednost'
    FilterDialog.EndingRangeLabel = 'Kon'#269'na vrednost'
    FilterDialog.StartingRangeHint = 'Za'#269'etna vrednost'
    FilterDialog.EndingRangeHint = 'Kon'#269'na vrednost'
    FilterDialog.BtnClearMin = 'Brisanje'
    FilterDialog.BtnClearMax = 'Brisanje'
    FilterDialog.BtnClearFilterValue = 'Brisanje'
    FilterDialog.BtnClearMinHint = 'Brisanje'
    FilterDialog.BtnClearMaxHint = 'Brisanje'
    FilterDialog.BtnClearFilterValueHint = 'Brisanje'
    FilterDialog.ByValueLabel = 'Po &Vrednosti'
    FilterDialog.ByRangeLabel = 'Po &Obsegu'
    FilterDialog.FieldValueLabel = 'Vrednost'
    FilterDialog.FieldValueHint = 'Iskalna vrednost'
    FilterDialog.SearchTypeLabel = 'Tip iskanja'
    FilterDialog.SearchTypeHint = 'Kak'#353'na je primerjava'
    FilterDialog.MatchExactLabel = '&To'#269'no ujemanje'
    FilterDialog.MatchStartLabel = '&Delno na za'#269'etku'
    FilterDialog.MatchAnyLabel = 'Delno ujemanje'
    FilterDialog.CaseSensitiveLabel = 'Male/velike '#269'rke'
    FilterDialog.CaseSensitiveHint = 'Upo'#353'teva male/velike '#269'rke'
    FilterDialog.NonMatchingLabel = 'N&on-matching records'
    FilterDialog.NonMatchingHint = 'Prikaz tistih, ki se NE ujemajo s pogoji'
    FilterDialog.SummaryFieldLabel = 'Field'
    FilterDialog.SummarySearchLabel = 'Iskanje'
    FilterDialog.SummaryValueLabel = 'Vrednost'
    FilterDialog.FieldsLabel = '&Fields'
    FilterDialog.ValueRangeTabHint = 'Iskanje po vrednosti'
    FilterDialog.AllSearchedTabHint = 'Prikaz vseh ali izbranih'
    FilterDialog.ViewSummaryNotText = 'NOT'
    RichEdit.FontNameComboHint = 'Font | Changes the font of the selection'
    RichEdit.FontSizeComboHint = 'Font Size | Changes the font size of the selection'
    RichEdit.NewButtonHint = 'New | Creates a new document'
    RichEdit.LoadButtonHint = 'Load | Load from file'
    RichEdit.SaveAsButtonHint = 'Save As | Save to file'
    RichEdit.PrintButtonHint = 'Print | Prints the active document'
    RichEdit.PrintPreviewButtonHint = 'Print Preview | Print Preview the active document'
    RichEdit.FindButtonHint = 'Find | Finds the specified text'
    RichEdit.CutButtonHint = 'Cut | Cuts the selection and puts it on the Clipboard'
    RichEdit.CopyButtonHint = 'Copy | Copies the selection and puts it on the Clipboard'
    RichEdit.UndoButtonHint = 'Undo | Reverses the last action'
    RichEdit.RedoButtonHint = 'Redo | Reverses the last undo action'
    RichEdit.ZoomComboHint = #183#313#180#243' | '#183#313#180#243#206#196#177#318
    RichEdit.PasteButtonHint = 'Paste | Inserts Clipboard contents'
    RichEdit.BoldButtonHint = 'Bold | Makes the selection bold (toggle)'
    RichEdit.ColorButtonHint = 'Color | Formats the selection with a color'
    RichEdit.UnderlineButtonHint = 
      'Underline | Formats the selection with a continuous underline (t' +
      'oggle)'
    RichEdit.ItalicButtonHint = 'Italic | Makes the selection italic (toggle)'
    RichEdit.LeftButtonHint = 'Align Left | Left-justifies paragraph (toggle)'
    RichEdit.CenterButtonHint = 'Center | Center-justifies paragraph (toggle)'
    RichEdit.RightButtonHint = 'Align Right | Right-justifies paragraph (toggle)'
    RichEdit.JustifyButtonHint = 'Justify | Full Justification for paragraph (toggle)'
    RichEdit.BulletButtonHint = 'Bullets | Inserts a bullet on this line (toggle)'
    RichEdit.NumberingButtonHint = #280#253#215#214#177#341#351#313' | '#184#345#323#711#214#272#181#196#206#196#177#318#731#314#268#235#280#253#215#214#177#341#351#313
    RichEdit.HighlightButtonHint = 'Highlight Text | Makes the selection highlighted'
    RichEdit.FormatCaptionHint = #184#324#280#733#187#379' | '#184#324#280#733#187#379#323#711#214#272#181#196#206#196#177#318
    RichEdit.SaveExitHint = 'Save And Exit | Saves changes and exits editor'
    RichEdit.PageSetupHint = 'Page Setup | Changes page layout settings'
    RichEdit.ExitHint = 'Exit'
    RichEdit.ClearHint = 'Erases the Selection'
    RichEdit.SelectAllHint = 'Selects all of the text'
    RichEdit.FindNextHint = 'Repeats the last find'
    RichEdit.ReplaceHint = 'Replaces specific text with different text'
    RichEdit.InsertObjectHint = 'Inserts new embedded object'
    RichEdit.SpellCheckHint = 'Check spelling'
    RichEdit.ToolbarHint = 'Shows or hides the toolbar'
    RichEdit.FormatBarHint = 'Shows or hides the format bar'
    RichEdit.ViewStatusBarHint = 'Shows or hides the status bar'
    RichEdit.OptionsHint = 'Sets options'
    RichEdit.FontHint = 'Selects font for current selection'
    RichEdit.ParagraphHint = 'Formats current or selected paragraph(s)'
    RichEdit.TabsHint = 'Sets tabs'
    RichEdit.CAPLockCaption = 'CAP'
    RichEdit.NUMLockCaption = 'NUM'
    RichEdit.MenuLabels.FileCaption = '&File'
    RichEdit.MenuLabels.LoadCaption = '&Load'
    RichEdit.MenuLabels.SaveAsCaption = 'Save &As'
    RichEdit.MenuLabels.SaveExitCaption = '&Save and Exit'
    RichEdit.MenuLabels.PrintCaption = '&Print'
    RichEdit.MenuLabels.PrintPreviewCaption = '&Print Pre&view'
    RichEdit.MenuLabels.PageSetupCaption = 'Page Set&up'
    RichEdit.MenuLabels.ExitCaption = 'E&xit'
    RichEdit.MenuLabels.EditCaption = '&Edit'
    RichEdit.MenuLabels.UndoCaption = '&Undo'
    RichEdit.MenuLabels.CutCaption = 'Cu&t'
    RichEdit.MenuLabels.CopyCaption = '&Copy'
    RichEdit.MenuLabels.PasteCaption = '&Paste'
    RichEdit.MenuLabels.ClearCaption = 'Cle&ar'
    RichEdit.MenuLabels.SelectallCaption = 'Select A&ll'
    RichEdit.MenuLabels.FindCaption = '&Find'
    RichEdit.MenuLabels.FindNextCaption = 'Find &Next'
    RichEdit.MenuLabels.ReplaceCaption = 'R&eplace'
    RichEdit.MenuLabels.InsertObjectCaption = '&Object...'
    RichEdit.MenuLabels.ToolCaption = '&Tools'
    RichEdit.MenuLabels.SpellCheckCaption = 'Check &Spelling'
    RichEdit.MenuLabels.InsertCaption = '&Insert'
    RichEdit.MenuLabels.RulerCaption = '&Ruler'
    RichEdit.MenuLabels.ViewCaption = '&View'
    RichEdit.MenuLabels.ToolbarCaption = '&Toolbar'
    RichEdit.MenuLabels.FormatBarCaption = '&Format Bar'
    RichEdit.MenuLabels.ViewStatusBarCaption = '&Status Bar'
    RichEdit.MenuLabels.OptionsCaption = '&Options'
    RichEdit.MenuLabels.FormatCaption = 'F&ormat'
    RichEdit.MenuLabels.FontCaption = '&Font'
    RichEdit.MenuLabels.BulletStyleCaption = '&Bullet Style'
    RichEdit.MenuLabels.ParagraphCaption = '&Paragraph'
    RichEdit.MenuLabels.TabsCaption = '&Tabs'
    RichEdit.MenuLabels.HelpCaption = 'Help'
    RichEdit.PopupMenuLabels.EditCaption = '&Edit'
    RichEdit.PopupMenuLabels.ViewCaption = '&View'
    RichEdit.PopupMenuLabels.CutCaption = 'Cu&t'
    RichEdit.PopupMenuLabels.CopyCaption = '&Copy'
    RichEdit.PopupMenuLabels.PasteCaption = '&Paste'
    RichEdit.PopupMenuLabels.FontCaption = '&Font'
    RichEdit.PopupMenuLabels.BulletStyleCaption = '&Bullet Style'
    RichEdit.PopupMenuLabels.BoldCaption = 'B&old'
    RichEdit.PopupMenuLabels.ItalicCaption = '&Italic'
    RichEdit.PopupMenuLabels.UnderlineCaption = '&Underline'
    RichEdit.PopupMenuLabels.ParagraphCaption = 'P&aragraph'
    RichEdit.PopupMenuLabels.TabsCaption = '&Tabs'
    RichEdit.PopupMenuLabels.FindCaption = 'Fin&d'
    RichEdit.PopupMenuLabels.ReplaceCaption = '&Replace'
    RichEdit.PopupMenuLabels.InsertObjectCaption = 'Insert &Object...'
    RichEdit.PopupMenuLabels.ObjectPropertiesCaption = 'Object P&roperties'
    RichEdit.PopupMenuLabels.SpellCheckCaption = 'Check &Spelling'
    RichEdit.ParagraphDialog.ParagraphDlgCaption = 'Paragraph'
    RichEdit.ParagraphDialog.IndentationGroupBoxCaption = 'Indentation'
    RichEdit.ParagraphDialog.LeftEditHint = 'Left Indentation'
    RichEdit.ParagraphDialog.RightEditHint = 'Right Indentation'
    RichEdit.ParagraphDialog.FirstLineEditHint = 'First Line of Paragraph Indentation'
    RichEdit.ParagraphDialog.AlignmentHint = 'Changes Alignment of Paragraph'
    RichEdit.ParagraphDialog.LeftEditCaption = 'Left:'
    RichEdit.ParagraphDialog.RightEditCaption = 'Right:'
    RichEdit.ParagraphDialog.FirstLineEditCaption = 'First line:'
    RichEdit.ParagraphDialog.SpacingGroupCaption = 'Spacing'
    RichEdit.ParagraphDialog.BeforeParagraphCaption = '&Before'
    RichEdit.ParagraphDialog.AfterParagraphCaption = 'Aft&er'
    RichEdit.ParagraphDialog.WithinParagraphCaption = 'Li&ne Spacing'
    RichEdit.ParagraphDialog.WithinParagraphAtCaption = '&At'
    RichEdit.ParagraphDialog.AlignmentCaption = 'Alignment'
    RichEdit.ParagraphDialog.AlignLeft = 'Left'
    RichEdit.ParagraphDialog.AlignRight = 'Right'
    RichEdit.ParagraphDialog.AlignCenter = 'Center'
    RichEdit.ParagraphDialog.AlignJustify = 'Justify'
    RichEdit.TabDialog.TabDlgCaption = 'Tab'
    RichEdit.TabDialog.TabGroupBoxCaption = '&Tab Stop Position'
    RichEdit.TabDialog.SetTabButtonCaption = 'Set'
    RichEdit.TabDialog.ClearTabButtonCaption = 'Clear'
    RichEdit.TabDialog.ClearAllButtonCaption = 'Clear All'
    RichEdit.TabDialog.TabPositionEditHint = 'Tab Position Edit Box'
    RichEdit.TabDialog.ListBoxHint = 'List of tabs and their positions'
    RichEdit.TabDialog.SetButtonHint = 'Set a new tab position'
    RichEdit.TabDialog.ClearButtonHint = 'Clear the selected tab position'
    RichEdit.TabDialog.ClearAllButtonHint = 'Clear all the tabs'
    UserMessages.wwDBGridDiscardChanges = 'Discard changes to this record?'
    UserMessages.PictureValidateError = 'Invalid characters. Field : '
    UserMessages.LocateNoMatches = 'Ni'#269' najdenega !'
    UserMessages.LocateNoMoreMatches = 'Ni'#269' ve'#269' najdenega'
    UserMessages.MemoChangesWarning = 'Changes have been made!  Are you sure you wish to cancel?'
    UserMessages.RichEditExitWarning = 'Changes have been made!  Do you wish to save your changes?'
    UserMessages.RichEditClearWarning = 'Clear entire text?'
    UserMessages.RichEditSpellCheckComplete = 'The spell check is complete.'
    UserMessages.RichEditMSWordNotFound = 'Unable to start Microsoft Word'#39's Spell Checker.'
    UserMessages.FilterDlgNoCriteria = 'Ni bil izbran kriterij !'
    UserMessages.RecordViewExitWarning = 'Changes have been made!  Do you wish to save your changes?'
    Compatibilty.PaintNonEditableComboAsButton = False
    Compatibilty.RichEditEnableZoom = True
    OKCancelBitmapped = True
    BtnOKCaption = '&OK'
    BtnCancelCaption = 'Prekini'
    CheckBoxInGridStyle = cbStyleAuto
    VersionInfoPower = 'InfoPower 4K, 21.0.0.5'
    FilterMemoSize = 65536
    DialogFontStyle = []
    HiResSettings.FixTitleBar = False
    Connected = True
    Left = 376
    Top = 136
  end
  object dbRecepcija: TFDConnection
    ConnectionName = 'DBRECEPC'
    Params.Strings = (
      'Pooled='
      'Database=ROSXX'
      'User_Name=rcps'
      'Password=rcps'
      'DriverID=Ora')
    FetchOptions.AssignedValues = [evItems, evCursorKind, evAutoFetchAll]
    FetchOptions.CursorKind = ckDefault
    FetchOptions.Items = [fiBlobs, fiDetails]
    FormatOptions.AssignedValues = [fvMapRules]
    FormatOptions.OwnMapRules = True
    FormatOptions.MapRules = <
      item
        SourceDataType = dtDateTimeStamp
        TargetDataType = dtDateTime
      end
      item
        SourceDataType = dtFmtBCD
        TargetDataType = dtDouble
      end
      item
        SourceDataType = dtBCD
        TargetDataType = dtDouble
      end>
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate, uvUpdateChngFields, uvUpdateMode, uvLockMode, uvLockPoint, uvLockWait, uvRefreshMode, uvFetchGeneratorsPoint, uvCheckRequired, uvCheckReadOnly, uvCheckUpdatable]
    UpdateOptions.UpdateChangedFields = False
    UpdateOptions.LockWait = True
    UpdateOptions.RefreshMode = rmManual
    UpdateOptions.FetchGeneratorsPoint = gpNone
    UpdateOptions.CheckRequired = False
    UpdateOptions.CheckReadOnly = False
    UpdateOptions.CheckUpdatable = False
    LoginPrompt = False
    Left = 698
    Top = 74
  end
  object wc: TFDGUIxWaitCursor
    Provider = 'Forms'
    Left = 258
    Top = 92
  end
  object FDPhysOracleDriverLink1: TFDPhysOracleDriverLink
    Left = 340
    Top = 96
  end
  object sqlRazred: TFDQuery
    IndexFieldNames = 'OPIS'
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'SELECT CRM_RAZRED, CRM_RAZRED_ID, OPIS FROM CRMRAZRED ')
    Left = 636
    Top = 356
  end
  object dsRazred: TDataSource
    DataSet = sqlRazred
    Left = 692
    Top = 364
  end
  object IsciDrzavo: TwwLookupDialog
    Selected.Strings = (
      'NAZIV'#9'40'#9'NAZIV'#9#9
      'DRZAVA_ID'#9'10'#9'DRZAVA_ID'#9#9
      'OZNAKA'#9'5'#9'OZNAKA'#9#9
      'DRZAVA_ID_SURS'#9'10'#9'DRZAVA_ID_SURS'#9#9
      'NAZIV_SURS'#9'40'#9'NAZIV_SURS'#9#9
      'NARODNOST'#9'30'#9'NARODNOST'#9#9
      'REGIJA_ID'#9'10'#9'REGIJA_ID'#9#9
      'EU'#9'1'#9'EU'#9#9)
    GridTitleAlignment = taLeftJustify
    GridColor = clWhite
    GridOptions = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgPerfectRowFit]
    LookupTable = sqlDrzave
    Caption = 'Lookup'
    MaxWidth = 0
    MaxHeight = 209
    CharCase = ecNormal
    UseTFields = False
    Left = 857
    Top = 133
  end
end
