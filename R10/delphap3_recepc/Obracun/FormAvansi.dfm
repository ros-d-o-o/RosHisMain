object frmAvansi: TfrmAvansi
  Left = 82
  Top = 80
  Caption = 'Pregled avansov'
  ClientHeight = 390
  ClientWidth = 1108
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
    Top = 371
    Width = 1108
    Height = 19
    Panels = <>
    ExplicitTop = 370
    ExplicitWidth = 1104
  end
  object pnlGumbi: TPanel
    Left = 0
    Top = 334
    Width = 1108
    Height = 37
    Align = alBottom
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    ExplicitTop = 333
    ExplicitWidth = 1104
    DesignSize = (
      1108
      37)
    object btnCancel: TBitBtn
      Left = 1028
      Top = 6
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Zapri'
      Kind = bkCancel
      NumGlyphs = 2
      TabOrder = 0
      ExplicitLeft = 1024
    end
    object btnTiskaj: TBitBtn
      Left = 84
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
      Left = 3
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
  object grdAvansi: TDBGrid
    Left = 0
    Top = 161
    Width = 1108
    Height = 132
    Align = alClient
    BorderStyle = bsNone
    DataSource = dmObracun.dsSqiAvansi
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
    OnEnter = grdAvansiEnter
    Columns = <
      item
        Expanded = False
        FieldName = 'Tip'
        Width = 50
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'VRSTA_PLACILA'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'STEVILKA'
        Visible = True
      end
      item
        Alignment = taLeftJustify
        Expanded = False
        FieldName = 'RACUN_ID'
        Visible = True
      end
      item
        Alignment = taLeftJustify
        Expanded = False
        FieldName = 'REZERVACIJA_ID'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NAZIV_OSEBA'
        Width = 250
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DEVIZNI_ZNESEK'
        Width = 70
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'OZNAKA'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'ZnesekSIT'
        Title.Caption = 'Znesek EUR'
        Width = 70
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DATUM_ZAC'
        Title.Caption = 'Datum prihoda'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DATUM_PLAC'
        Width = 110
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DATUM_UPDATE'
        Width = 110
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'PARTNER_ID'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'PARTNER'
        Width = 250
        Visible = True
      end>
  end
  object pnlGlava: TPanel
    Left = 0
    Top = 0
    Width = 1108
    Height = 161
    Align = alTop
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    ExplicitWidth = 1104
    object Label2: TLabel
      Left = 42
      Top = 43
      Width = 37
      Height = 16
      Caption = 'Obrat:'
    end
    object Label3: TLabel
      Left = 37
      Top = 73
      Width = 42
      Height = 16
      Caption = 'Avansi:'
    end
    object Label4: TLabel
      Left = 11
      Top = 104
      Width = 68
      Height = 16
      Caption = 'Od datuma:'
    end
    object Label5: TLabel
      Left = 176
      Top = 106
      Width = 67
      Height = 16
      Caption = 'Do datuma:'
    end
    object Label9: TLabel
      Left = 3
      Top = 133
      Width = 76
      Height = 16
      Caption = 'Oblika izpisa:'
    end
    object rgOblika: TRadioGroup
      Left = 85
      Top = 128
      Width = 420
      Height = 28
      Columns = 3
      DefaultHeaderFont = False
      HeaderFont.Charset = DEFAULT_CHARSET
      HeaderFont.Color = clWindowText
      HeaderFont.Height = -1
      HeaderFont.Name = 'Tahoma'
      HeaderFont.Style = []
      ItemIndex = 0
      Items.Strings = (
        'Analiti'#269'no'
        'Po tipu pla'#269'il'
        'Sumarno')
      TabOrder = 5
    end
    object rgKoristiAvans: TRadioGroup
      Left = 85
      Top = 67
      Width = 420
      Height = 28
      Columns = 3
      DefaultHeaderFont = False
      HeaderFont.Charset = DEFAULT_CHARSET
      HeaderFont.Color = clWindowText
      HeaderFont.Height = -1
      HeaderFont.Name = 'Tahoma'
      HeaderFont.Style = []
      ItemIndex = 0
      Items.Strings = (
        'NEKORI'#352#268'ENI'
        'KORI'#352#268'ENI'
        'Nekori'#353#269'eno na dan')
      TabOrder = 1
      OnExit = rgKoristiAvansExit
    end
    object EditObrat: TEdit
      Left = 85
      Top = 39
      Width = 420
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
      Left = 85
      Top = 101
      Width = 80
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
      TabOrder = 2
      Text = '  .  .    '
      OnExit = EditDatumOdExit
    end
    object EditDatumDo: TMaskEdit
      Left = 249
      Top = 101
      Width = 80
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
      OnExit = EditDatumDoExit
    end
    object Panel4: TPanel
      Left = 1
      Top = 1
      Width = 1106
      Height = 32
      Align = alTop
      Caption = 'Pregled avansov'
      Color = 12477460
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentBackground = False
      ParentFont = False
      TabOrder = 4
      ExplicitWidth = 1102
    end
  end
  object pnlSkupaj: TPanel
    Left = 0
    Top = 293
    Width = 1108
    Height = 41
    Align = alBottom
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 4
    ExplicitTop = 292
    ExplicitWidth = 1104
    object Label7: TLabel
      Left = 363
      Top = 16
      Width = 48
      Height = 16
      Caption = 'SKUPAJ:'
    end
    object SkupniZnesek: TMaskEdit
      Left = 417
      Top = 12
      Width = 105
      Height = 24
      Alignment = taRightJustify
      Enabled = False
      TabOrder = 0
      Text = '0,00'
    end
    object SkupniZnesekSIT: TMaskEdit
      Left = 527
      Top = 12
      Width = 105
      Height = 24
      Alignment = taRightJustify
      Enabled = False
      TabOrder = 1
      Text = '0,00'
    end
  end
end
