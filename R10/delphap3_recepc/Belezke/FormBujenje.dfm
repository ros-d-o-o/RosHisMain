object frmBujenje: TfrmBujenje
  Left = 100
  Top = 109
  Caption = 'Bujenje'
  ClientHeight = 611
  ClientWidth = 924
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Tahoma'
  Font.Style = []
  KeyPreview = True
  Position = poScreenCenter
  OnKeyPress = FormKeyPress
  OnShow = FormShow
  TextHeight = 16
  object pnlGlava: TPanel
    Left = 0
    Top = 0
    Width = 924
    Height = 99
    Align = alTop
    TabOrder = 0
    object Label2: TLabel
      Left = 38
      Top = 41
      Width = 37
      Height = 16
      Alignment = taRightJustify
      Caption = 'Obrat:'
    end
    object Label3: TLabel
      Left = 7
      Top = 72
      Width = 68
      Height = 16
      Alignment = taRightJustify
      Caption = 'Od datuma:'
    end
    object Label4: TLabel
      Left = 248
      Top = 72
      Width = 67
      Height = 16
      Alignment = taRightJustify
      Caption = 'Do datuma:'
    end
    object EditObrat: TEdit
      Left = 81
      Top = 39
      Width = 377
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
      Left = 81
      Top = 69
      Width = 137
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
    object EditDatumDo: TMaskEdit
      Left = 321
      Top = 69
      Width = 137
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
      OnExit = EditDatumExit
    end
    object Panel1: TPanel
      Left = 1
      Top = 1
      Width = 922
      Height = 32
      Align = alTop
      Caption = 'Bujenje'
      Color = 12477460
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentBackground = False
      ParentFont = False
      TabOrder = 3
      ExplicitWidth = 918
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 592
    Width = 924
    Height = 19
    Panels = <>
    ExplicitTop = 591
    ExplicitWidth = 920
  end
  object grdBujenje: TDBGrid
    Left = 0
    Top = 137
    Width = 924
    Height = 417
    Align = alClient
    BorderStyle = bsNone
    DataSource = dmBelezke.dsBujenje
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 2
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -13
    TitleFont.Name = 'Tahoma'
    TitleFont.Style = []
    OnDblClick = btnSpremembaClick
    OnKeyDown = grdBujenjeKeyDown
    Columns = <
      item
        Expanded = False
        FieldName = 'DATUM_URA'
        Title.Caption = 'Datum in ura'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'PROSTOR_ID'
        Title.Caption = 'Soba'
        Width = 71
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'ImeGosta'
        Title.Caption = 'Ime gosta'
        Width = 266
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'STATUS'
        Title.Caption = 'Status'
        Width = 64
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'OpisStatus'
        Width = 64
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'PRENOS'
        Title.Caption = 'Prenos centrali'
        Width = 64
        Visible = True
      end>
  end
  object pnlGumbi: TPanel
    Left = 0
    Top = 554
    Width = 924
    Height = 38
    Align = alBottom
    TabOrder = 3
    DesignSize = (
      924
      38)
    object btnCancel: TBitBtn
      Left = 840
      Top = 6
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Zapri'
      ImageIndex = 4
      Images = frmStylesRcp.IkoneRcp
      Kind = bkCancel
      NumGlyphs = 2
      TabOrder = 0
    end
    object btnTiskaj: TBitBtn
      Left = 7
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
  end
  object Panel2: TPanel
    Left = 0
    Top = 99
    Width = 924
    Height = 38
    Align = alTop
    TabOrder = 4
    DesignSize = (
      924
      38)
    object btnNovi: TSpeedButton
      Left = 7
      Top = 6
      Width = 80
      Height = 25
      Caption = 'Nova'
      ImageIndex = 2
      Images = frmStylesRcp.IkoneRcp
      NumGlyphs = 2
      OnClick = btnNoviClick
    end
    object btnSprememba: TSpeedButton
      Left = 93
      Top = 6
      Width = 80
      Height = 25
      Caption = 'Vsebina'
      ImageIndex = 137
      Images = frmStylesRcp.IkoneRcp
      NumGlyphs = 2
      OnClick = btnSpremembaClick
    end
    object btnBrisanje: TSpeedButton
      Left = 179
      Top = 6
      Width = 80
      Height = 25
      Caption = 'Brisanje'
      ImageIndex = 10
      Images = frmStylesRcp.IkoneRcp
      NumGlyphs = 2
      OnClick = btnBrisanjeClick
    end
    object btnStorno: TSpeedButton
      Left = 274
      Top = 6
      Width = 75
      Height = 25
      Hint = 'Storniranje ozna'#269'ene vrstice'
      Caption = '&Storno'
      ImageIndex = 364
      Images = frmStylesRcp.IkoneRcp
      NumGlyphs = 2
      ParentShowHint = False
      ShowHint = True
      OnClick = btnStornoClick
    end
    object btnCentrala: TSpeedButton
      Left = 355
      Top = 6
      Width = 75
      Height = 25
      Hint = 'Prenos podatkov o bujenju telefonski centrali'
      Caption = '&Telefon'
      ImageIndex = 399
      Images = frmStylesRcp.IkoneRcp
      NumGlyphs = 2
      ParentShowHint = False
      ShowHint = True
      OnClick = btnCentralaClick
    end
    object btnRefresh: TSpeedButton
      Left = 840
      Top = 6
      Width = 75
      Height = 25
      Hint = 'Osve'#382'i pregled zasedenosti po tipih prostorov'
      Anchors = [akRight, akBottom]
      Caption = 'Osve'#382'i'
      ImageIndex = 22
      Images = frmStylesRcp.IkoneRcp
      NumGlyphs = 2
      ParentShowHint = False
      ShowHint = True
      OnClick = btnRefreshClick
    end
  end
  object sqlPrijave_v_skupini: TFDQuery
    ConnectionName = 'dbRecepc'
    UpdateOptions.AssignedValues = [uvUpdateMode]
    UpdateOptions.UpdateMode = upWhereAll
    SQL.Strings = (
      
        'select min(PRIJAVA.PRIJAVA_ID) as PRIJAVA_ID, PREMESTITEV.PROSTO' +
        'R_ID'
      'from PRIJAVA, PREMESTITEV'
      'where PREMESTITEV.STATUS = '#39'A'#39' and'
      '      PREMESTITEV.VRSTA_STORITVE = 3 and'
      '      PRIJAVA.PRIJAVA_ID = PREMESTITEV.PRIJAVA_ID and'
      '      PRIJAVA.OBRAT_ID=:Obrat and'
      '      PRIJAVA.SKUPINA_ID=:Skup and'
      '      PRIJAVA.REZERVACIJA_ID=:Rez and'
      '      PRIJAVA.PRIJAVLJEN = '#39'D'#39
      'group by PREMESTITEV.PROSTOR_ID'
      '')
    Left = 768
    Top = 252
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
      end
      item
        Name = 'Skup'
        DataType = ftInteger
      end
      item
        Name = 'Rez'
        DataType = ftInteger
      end>
    object sqlPrijave_v_skupiniPRIJAVA_ID: TFloatField
      FieldName = 'PRIJAVA_ID'
    end
    object sqlPrijave_v_skupiniPROSTOR_ID: TFloatField
      FieldName = 'PROSTOR_ID'
    end
  end
end
