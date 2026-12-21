object DBdlg: TDBdlg
  Left = 207
  Top = 116
  BorderStyle = bsDialog
  Caption = 'Spool Dialog'
  ClientHeight = 430
  ClientWidth = 563
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poScreenCenter
  OnKeyPress = FormKeyPress
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 563
    Height = 396
    Align = alClient
    BevelOuter = bvNone
    BorderWidth = 5
    ParentColor = True
    TabOrder = 0
    object TabDatabase: TPageControl
      Left = 5
      Top = 5
      Width = 553
      Height = 386
      ActivePage = PrenosPage
      Align = alClient
      TabOrder = 0
      object DBPage: TTabSheet
        Caption = 'Database'
        object GroupBox1: TGroupBox
          Left = 20
          Top = 20
          Width = 240
          Height = 330
          Caption = ' DB primary '
          TabOrder = 0
          object Label1: TLabel
            Left = 10
            Top = 20
            Width = 28
            Height = 13
            Caption = 'Alias :'
          end
          object Label2: TLabel
            Left = 10
            Top = 120
            Width = 39
            Height = 13
            Caption = 'Tabele :'
          end
          object ComboAlias1: TComboBox
            Left = 10
            Top = 40
            Width = 201
            Height = 21
            ItemHeight = 13
            TabOrder = 0
            Text = 'Alias'
            OnEnter = ComboAlias1Enter
            OnExit = ComboAlias1Exit
          end
          object ComboTabele1: TComboBox
            Left = 10
            Top = 140
            Width = 201
            Height = 21
            ItemHeight = 13
            TabOrder = 1
            Text = 'Ime tabele'
            OnEnter = ComboTabele1Enter
            OnExit = ComboTabele1Exit
          end
          object OKBtn1: TButton
            Left = 70
            Top = 220
            Width = 75
            Height = 25
            Caption = 'OK'
            Default = True
            ModalResult = 1
            TabOrder = 2
            OnClick = OKBtn1Click
          end
          object Button2: TButton
            Left = 70
            Top = 290
            Width = 75
            Height = 25
            Caption = 'Zapri'
            Default = True
            ModalResult = 1
            TabOrder = 3
            OnClick = Button2Click
          end
        end
        object GroupBox2: TGroupBox
          Left = 270
          Top = 20
          Width = 240
          Height = 330
          Caption = ' DB secondary '
          TabOrder = 1
          object Label3: TLabel
            Left = 10
            Top = 20
            Width = 28
            Height = 13
            Caption = 'Alias :'
          end
          object Label4: TLabel
            Left = 10
            Top = 120
            Width = 39
            Height = 13
            Caption = 'Tabele :'
          end
          object ComboAlias2: TComboBox
            Left = 10
            Top = 40
            Width = 201
            Height = 21
            ItemHeight = 13
            TabOrder = 0
            Text = 'Alias'
            OnEnter = ComboAlias2Enter
            OnExit = ComboAlias2Exit
          end
          object ComboTabele2: TComboBox
            Left = 10
            Top = 140
            Width = 201
            Height = 21
            ItemHeight = 13
            TabOrder = 1
            Text = 'Ime tabele'
            OnEnter = ComboTabele2Enter
            OnExit = ComboTabele2Exit
          end
          object OKBtn2: TButton
            Left = 75
            Top = 220
            Width = 75
            Height = 25
            Caption = 'OK'
            Default = True
            ModalResult = 1
            TabOrder = 2
            OnClick = OKBtn2Click
          end
          object Button3: TButton
            Left = 75
            Top = 290
            Width = 75
            Height = 25
            Caption = 'Zapri'
            Default = True
            ModalResult = 1
            TabOrder = 3
            OnClick = Button3Click
          end
        end
      end
      object PrenosPage: TTabSheet
        Caption = 'Prenos'
        OnEnter = PrenosPageEnter
        object GroupBoxPrimary: TGroupBox
          Left = 0
          Top = 20
          Width = 140
          Height = 171
          Caption = ' DB primary '
          TabOrder = 0
          object ListDB1: TListBox
            Left = 10
            Top = 20
            Width = 121
            Height = 141
            ItemHeight = 13
            MultiSelect = True
            TabOrder = 0
          end
        end
        object GroupBoxSecondary: TGroupBox
          Left = 150
          Top = 20
          Width = 140
          Height = 171
          Caption = ' DB secondary '
          TabOrder = 1
          object ListDB2: TListBox
            Left = 9
            Top = 20
            Width = 121
            Height = 141
            ItemHeight = 13
            MultiSelect = True
            TabOrder = 0
          end
        end
        object GroupBoxIzbrano: TGroupBox
          Left = 0
          Top = 220
          Width = 291
          Height = 138
          Caption = ' Izbrano '
          TabOrder = 6
          object ListMerge: TListBox
            Left = 9
            Top = 20
            Width = 272
            Height = 111
            ItemHeight = 13
            MultiSelect = True
            TabOrder = 0
          end
        end
        object ButtonDodaj: TButton
          Left = 5
          Top = 196
          Width = 60
          Height = 25
          Caption = 'Dodaj'
          Default = True
          ModalResult = 1
          TabOrder = 2
          OnClick = ButtonDodajClick
        end
        object GroupBoxMetode: TGroupBox
          Left = 300
          Top = 20
          Width = 241
          Height = 331
          Caption = ' Operacije '
          TabOrder = 7
          object Label5: TLabel
            Left = 10
            Top = 160
            Width = 67
            Height = 13
            Caption = 'Vrednost polja'
          end
          object Label6: TLabel
            Left = 140
            Top = 160
            Width = 69
            Height = 13
            Caption = 'Vrednosti polja'
          end
          object ButtonK2: TButton
            Left = 130
            Top = 26
            Width = 100
            Height = 25
            Caption = 'Kriterij Secondary'
            Default = True
            ModalResult = 1
            TabOrder = 0
            OnClick = ButtonK2Click
          end
          object ButtonK1: TButton
            Left = 15
            Top = 26
            Width = 100
            Height = 25
            Caption = 'Kriterij Primary'
            Default = True
            ModalResult = 1
            TabOrder = 1
            OnClick = ButtonK1Click
          end
          object ButtonBrisiTbl1: TButton
            Left = 15
            Top = 76
            Width = 75
            Height = 25
            Caption = 'Brisanje'
            Default = True
            ModalResult = 1
            TabOrder = 2
          end
          object ButtonBrisiTbl2: TButton
            Left = 155
            Top = 76
            Width = 75
            Height = 25
            Caption = 'Brisanje'
            Default = True
            ModalResult = 1
            TabOrder = 3
          end
          object ButtonPrenos: TButton
            Left = 85
            Top = 246
            Width = 75
            Height = 25
            Caption = 'Spool'
            Default = True
            ModalResult = 1
            TabOrder = 9
            OnClick = ButtonPrenosClick
          end
          object EditPogoj1: TMaskEdit
            Left = 10
            Top = 176
            Width = 91
            Height = 21
            Alignment = taLeftJustify
            MaxLength = 0
            ReadOnly = True
            TabOrder = 6
            Text = 'Vrednost 1 '
          end
          object EditPogoj2: TMaskEdit
            Left = 140
            Top = 176
            Width = 91
            Height = 21
            Alignment = taLeftJustify
            MaxLength = 0
            ReadOnly = True
            TabOrder = 8
            Text = 'Vrednost 1 '
            OnExit = EditPogoj2Exit
          end
          object ListOperand: TListBox
            Left = 108
            Top = 150
            Width = 25
            Height = 81
            ItemHeight = 13
            Items.Strings = (
              '<'
              '<='
              '='
              '>'
              '>=')
            TabOrder = 7
            OnExit = ListOperandExit
          end
          object ButtonDodatek: TButton
            Left = 85
            Top = 116
            Width = 75
            Height = 25
            Caption = 'Dodatek'
            Default = True
            ModalResult = 1
            TabOrder = 5
            OnClick = ButtonDodatekClick
          end
          object CheckNumeric: TCheckBox
            Left = 140
            Top = 200
            Width = 91
            Height = 21
            Caption = 'Vnos vrednosti'
            TabOrder = 4
            OnExit = CheckNumericExit
          end
          object Button4: TButton
            Left = 85
            Top = 286
            Width = 75
            Height = 25
            Caption = 'Refresh'
            Default = True
            ModalResult = 1
            TabOrder = 10
            OnClick = Button4Click
          end
        end
        object ButtonBrisi: TButton
          Left = 230
          Top = 196
          Width = 60
          Height = 25
          Caption = 'Briai Vse'
          Default = True
          ModalResult = 1
          TabOrder = 4
          OnClick = ButtonBrisiClick
        end
        object ButtonBrisiKom: TButton
          Left = 150
          Top = 196
          Width = 60
          Height = 25
          Caption = 'Briai '
          Default = True
          ModalResult = 1
          TabOrder = 5
          OnClick = ButtonBrisiKomClick
        end
        object ButtonDodajvse: TButton
          Left = 80
          Top = 196
          Width = 60
          Height = 25
          Caption = 'Dodaj vse'
          Default = True
          ModalResult = 1
          TabOrder = 3
          OnClick = ButtonDodajvseClick
        end
      end
      object BrowsePage: TTabSheet
        Caption = 'BrowsePage'
        object SpeedButton1: TSpeedButton
          Left = 220
          Top = 175
          Width = 21
          Height = 21
          Caption = 'é'
          Font.Color = clYellow
          Font.Height = -11
          Font.Name = 'Wingdings'
          Font.Style = []
          ParentFont = False
          OnClick = SpeedButton1Click
        end
        object SpeedButton2: TSpeedButton
          Left = 300
          Top = 175
          Width = 21
          Height = 21
          Caption = ''
          Font.Color = clYellow
          Font.Height = -11
          Font.Name = 'Wingdings'
          Font.Style = []
          ParentFont = False
          OnClick = SpeedButton2Click
        end
        object GroupBox3: TGroupBox
          Left = 5
          Top = 20
          Width = 531
          Height = 150
          Caption = ' DB primary '
          TabOrder = 0
          object DBGridTbl1: TwwDBGrid
            Left = 8
            Top = 12
            Width = 511
            Height = 130
            TitleColor = clBtnFace
            FixedCols = 0
            ShowHorzScrollBar = True
            DataSource = DSTbl1
            KeyOptions = [dgEnterToTab, dgAllowDelete, dgAllowInsert]
            TabOrder = 0
            TitleAlignment = taLeftJustify
            TitleFont.Color = clWindowText
            TitleFont.Height = -11
            TitleFont.Name = 'MS Sans Serif'
            TitleFont.Style = []
            TitleLines = 1
            TitleButtons = False
            IndicatorColor = icBlack
          end
        end
        object GroupBox4: TGroupBox
          Left = 5
          Top = 200
          Width = 531
          Height = 150
          Caption = ' DB Secondary '
          TabOrder = 1
          object DBGridTbl2: TwwDBGrid
            Left = 8
            Top = 12
            Width = 511
            Height = 130
            TitleColor = clBtnFace
            FixedCols = 0
            ShowHorzScrollBar = True
            DataSource = DSTbl2
            KeyOptions = [dgEnterToTab, dgAllowDelete, dgAllowInsert]
            TabOrder = 0
            TitleAlignment = taLeftJustify
            TitleFont.Color = clWindowText
            TitleFont.Height = -11
            TitleFont.Name = 'MS Sans Serif'
            TitleFont.Style = []
            TitleLines = 1
            TitleButtons = False
            IndicatorColor = icBlack
          end
        end
        object DBNavigator1: TDBNavigator
          Left = 10
          Top = 175
          Width = 200
          Height = 21
          DataSource = DSTbl1
          TabOrder = 2
        end
        object DBNavigator2: TDBNavigator
          Left = 330
          Top = 175
          Width = 200
          Height = 21
          DataSource = DSTbl2
          TabOrder = 3
        end
      end
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 396
    Width = 563
    Height = 34
    Align = alBottom
    BevelOuter = bvNone
    ParentColor = True
    TabOrder = 1
    object OKBtn: TButton
      Left = 187
      Top = 2
      Width = 75
      Height = 25
      Caption = 'OK'
      Default = True
      ModalResult = 1
      TabOrder = 0
      OnClick = OKBtnClick
    end
    object CancelBtn: TButton
      Left = 267
      Top = 2
      Width = 75
      Height = 25
      Cancel = True
      Caption = 'Cancel'
      ModalResult = 2
      TabOrder = 1
    end
    object HelpBtn: TButton
      Left = 347
      Top = 2
      Width = 75
      Height = 25
      Caption = '&Help'
      TabOrder = 2
    end
  end
  object Kriterij1: TwwFilterDialog
    DataSource = DSTbl1
    SortBy = fdSortByFieldNo
    Caption = 'Kriteriji za Primary'
    FilterMethod = fdByFilter
    DefaultMatchType = fdMatchStart
    DefaultFilterBy = fdSmartFilter
    Left = 439
    Top = 9
  end
  object Kriterij2: TwwFilterDialog
    DataSource = DSTbl2
    SortBy = fdSortByFieldNo
    Caption = 'Kriteriji za Secondary'
    FilterMethod = fdByFilter
    DefaultMatchType = fdMatchStart
    DefaultFilterBy = fdSmartFilter
    Left = 489
    Top = 9
  end
  object Tbl1: TwwTable
    SyncSQLByRange = True
    NarrowSearch = False
    ValidateWithMask = False
    Left = 200
  end
  object Tbl2: TwwTable
    SyncSQLByRange = True
    NarrowSearch = False
    ValidateWithMask = False
    Left = 320
  end
  object DSTbl1: TwwDataSource
    DataSet = Tbl1
    Left = 250
  end
  object DSTbl2: TwwDataSource
    DataSet = Tbl2
    Left = 370
  end
end
