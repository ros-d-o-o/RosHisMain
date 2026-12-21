object frmKronologija: TfrmKronologija
  Left = 144
  Top = 77
  Caption = 'Kronologija'
  ClientHeight = 418
  ClientWidth = 963
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poScreenCenter
  WindowState = wsMaximized
  TextHeight = 13
  object StatusBar1: TStatusBar
    Left = 0
    Top = 399
    Width = 963
    Height = 19
    Panels = <>
    ExplicitTop = 398
    ExplicitWidth = 959
  end
  object pnlGumbi: TPanel
    Left = 0
    Top = 362
    Width = 963
    Height = 37
    Align = alBottom
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    ExplicitTop = 356
    DesignSize = (
      963
      37)
    object btnCancel: TBitBtn
      Left = 880
      Top = 6
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Zapri'
      Kind = bkCancel
      NumGlyphs = 2
      TabOrder = 0
    end
    object btnTiskaj: TBitBtn
      Left = 88
      Top = 6
      Width = 75
      Height = 25
      Caption = '&Tiskaj'
      ImageIndex = 271
      Images = frmStylesRcp.IkoneRcp
      NumGlyphs = 2
      TabOrder = 1
      OnClick = btnTiskajClick
    end
    object BitBtn1: TBitBtn
      Left = 7
      Top = 6
      Width = 75
      Height = 25
      Caption = 'Excel'
      ImageIndex = 153
      Images = frmStylesRcp.IkoneRcp
      TabOrder = 2
      OnClick = BitBtn1Click
    end
  end
  object grdKronolog: TDBGrid
    Left = 0
    Top = 187
    Width = 963
    Height = 175
    Align = alClient
    DataSource = dsKronolog
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
    ParentFont = False
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -13
    TitleFont.Name = 'Tahoma'
    TitleFont.Style = []
    OnEnter = PostaviPregled
    Columns = <
      item
        Expanded = False
        FieldName = 'DATUM_URA'
        Title.Caption = 'Datum in ura'
        Width = 110
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NAZIV'
        Title.Caption = 'Oseba'
        Width = 170
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'OPIS_OPERACIJE'
        Title.Caption = 'Opis operacije'
        Width = 600
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'OBRAT_ID'
        Title.Caption = 'Obrat'
        Visible = True
      end>
  end
  object pnlGlava: TPanel
    Left = 0
    Top = 0
    Width = 963
    Height = 187
    Align = alTop
    TabOrder = 0
    object Label2: TLabel
      Left = 45
      Top = 41
      Width = 37
      Height = 16
      Alignment = taRightJustify
      Caption = 'Obrat:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label3: TLabel
      Left = 14
      Top = 72
      Width = 68
      Height = 16
      Alignment = taRightJustify
      Caption = 'Od datuma:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label5: TLabel
      Left = 208
      Top = 72
      Width = 44
      Height = 16
      Alignment = taRightJustify
      Caption = 'Od ure:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label4: TLabel
      Left = 15
      Top = 102
      Width = 67
      Height = 16
      Alignment = taRightJustify
      Caption = 'Do datuma:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label6: TLabel
      Left = 209
      Top = 102
      Width = 43
      Height = 16
      Alignment = taRightJustify
      Caption = 'Do ure:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label7: TLabel
      Left = 14
      Top = 132
      Width = 68
      Height = 16
      Caption = 'Iskanje niza'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label8: TLabel
      Left = 152
      Top = 131
      Width = 22
      Height = 16
      Alignment = taRightJustify
      Caption = 'Niz:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      Visible = False
    end
    object Label9: TLabel
      Left = 3
      Top = 162
      Width = 79
      Height = 16
      Caption = 'Iskanje osebe'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label10: TLabel
      Left = 133
      Top = 162
      Width = 41
      Height = 16
      Alignment = taRightJustify
      Caption = 'Oseba:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      Visible = False
    end
    object EditObrat: TEdit
      Left = 88
      Top = 39
      Width = 338
      Height = 24
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      Text = 'EditObrat'
    end
    object EditDatumOd: TMaskEdit
      Left = 88
      Top = 69
      Width = 102
      Height = 24
      AutoSelect = False
      EditMask = '!99/99/0000;1; '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      MaxLength = 10
      ParentFont = False
      TabOrder = 1
      Text = '  .  .    '
      OnExit = EditDatumExit
    end
    object EditUraOd: TMaskEdit
      Left = 258
      Top = 69
      Width = 41
      Height = 24
      AutoSelect = False
      EditMask = '00:00;1; '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      MaxLength = 5
      ParentFont = False
      TabOrder = 2
      Text = '  :  '
      OnExit = EditDatumExit
    end
    object EditDatumDo: TMaskEdit
      Left = 88
      Top = 99
      Width = 102
      Height = 24
      AutoSelect = False
      EditMask = '!99/99/0000;1; '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      MaxLength = 10
      ParentFont = False
      TabOrder = 3
      Text = '  .  .    '
      OnExit = EditDatumExit
    end
    object EditUraDo: TMaskEdit
      Left = 258
      Top = 99
      Width = 41
      Height = 24
      AutoSelect = False
      EditMask = '00:00;1; '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      MaxLength = 5
      ParentFont = False
      TabOrder = 4
      Text = '  :  '
      OnExit = EditDatumExit
    end
    object cbIskanjeNiza: TCheckBox
      Left = 88
      Top = 132
      Width = 17
      Height = 17
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 5
      OnClick = cbIskanjeNizaClick
    end
    object edtIskaniNiz: TEdit
      Left = 180
      Top = 129
      Width = 241
      Height = 24
      CharCase = ecUpperCase
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 6
      Visible = False
    end
    object cbDatum: TCheckBox
      Left = 755
      Top = 133
      Width = 112
      Height = 17
      Alignment = taLeftJustify
      Caption = 'Upo'#353'tevaj datum'
      Checked = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      State = cbChecked
      TabOrder = 7
    end
    object cbVsiObrati: TCheckBox
      Left = 432
      Top = 42
      Width = 74
      Height = 17
      TabStop = False
      Alignment = taLeftJustify
      Caption = 'Vsi obrati'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 8
      OnClick = cbVsiObratiClick
    end
    object CBIskanjeOsebe: TCheckBox
      Left = 88
      Top = 163
      Width = 17
      Height = 17
      Caption = 'CBIskanjeOsebe'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 9
      OnClick = CBIskanjeOsebeClick
    end
    object EdtIskanaOseba: TEdit
      Left = 180
      Top = 159
      Width = 241
      Height = 24
      CharCase = ecUpperCase
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 10
      Visible = False
      OnExit = PostaviPregled
    end
    object Label12: TComboBox
      Left = 427
      Top = 129
      Width = 75
      Height = 24
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 11
      Text = 'AND'
      Items.Strings = (
        'AND'
        'OR'
        'AND NOT')
    end
    object edtIskaniNiz2: TEdit
      Left = 508
      Top = 129
      Width = 241
      Height = 24
      CharCase = ecUpperCase
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 12
      Visible = False
      OnExit = PostaviPregled
    end
    object Panel4: TPanel
      Left = 1
      Top = 1
      Width = 961
      Height = 32
      Align = alTop
      Caption = 'Kronologija'
      Color = 12477460
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentBackground = False
      ParentFont = False
      TabOrder = 13
      ExplicitWidth = 957
    end
  end
  object dsKronolog: TDataSource
    DataSet = sqlKronolog
    Left = 600
    Top = 48
  end
  object sqlKronolog: TFDQuery
    ConnectionName = 'dbRecepc'
    Left = 672
    Top = 40
  end
end
