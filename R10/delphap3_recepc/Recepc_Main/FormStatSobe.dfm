object frmStatSobe: TfrmStatSobe
  Left = 140
  Top = 165
  Caption = 'Izbira prostora'
  ClientHeight = 343
  ClientWidth = 799
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Tahoma'
  Font.Style = []
  KeyPreview = True
  Position = poScreenCenter
  OnKeyDown = FormKeyDown
  OnKeyPress = FormKeyPress
  OnShow = FormShow
  TextHeight = 16
  object StatusBar1: TStatusBar
    Left = 0
    Top = 324
    Width = 799
    Height = 19
    Panels = <>
    ExplicitTop = 323
    ExplicitWidth = 795
  end
  object Panel1: TPanel
    Left = 0
    Top = 283
    Width = 799
    Height = 41
    Align = alBottom
    TabOrder = 1
    ExplicitTop = 282
    ExplicitWidth = 795
    DesignSize = (
      799
      41)
    object Label1: TLabel
      Left = 10
      Top = 12
      Width = 194
      Height = 16
      Caption = 'Sprememba statusa VSEM sobam'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object BitBtn1: TBitBtn
      Left = 635
      Top = 6
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Potrdi'
      ImageIndex = 3
      Images = frmStylesRcp.IkoneRcp
      Kind = bkOK
      NumGlyphs = 2
      TabOrder = 0
    end
    object btnCancel: TBitBtn
      Left = 716
      Top = 6
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Prekli'#269'i'
      ImageIndex = 4
      Images = frmStylesRcp.IkoneRcp
      Kind = bkCancel
      NumGlyphs = 2
      TabOrder = 1
    end
  end
  object grdProstori: TDBGrid
    Left = 0
    Top = 41
    Width = 799
    Height = 242
    Align = alClient
    BorderStyle = bsNone
    DataSource = dsProstori
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit, dgMultiSelect]
    ParentFont = False
    TabOrder = 2
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -13
    TitleFont.Name = 'Tahoma'
    TitleFont.Style = []
    OnDrawColumnCell = grdProstoriDrawColumnCell
    OnDblClick = grdProstoriDblClick
    Columns = <
      item
        Expanded = False
        FieldName = 'PROSTOR_ID'
        Title.Caption = 'Soba'
        Width = 70
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NAZIV'
        Title.Caption = 'Tip prostora'
        Width = 200
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NADSTROPJE'
        Title.Caption = 'Nadstropje'
        Width = 60
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'RAJON'
        Title.Caption = 'Rajon'
        Width = 50
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'OPIS_LEGE'
        Title.Caption = 'Opis lege'
        Width = 200
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'OPREMA'
        Title.Caption = 'Oprema'
        Width = 200
        Visible = True
      end>
  end
  object Panel2: TPanel
    Left = 0
    Top = 0
    Width = 799
    Height = 41
    Align = alTop
    ParentBackground = False
    TabOrder = 3
    ExplicitWidth = 795
    object Label3: TLabel
      AlignWithMargins = True
      Left = 168
      Top = 11
      Width = 63
      Height = 26
      Margins.Top = 10
      Align = alLeft
      Caption = 'Razvrsti po'
      ExplicitHeight = 16
    end
    object Panel3: TPanel
      Left = 1
      Top = 1
      Width = 164
      Height = 39
      Align = alLeft
      BevelOuter = bvNone
      Caption = 'Panel3'
      TabOrder = 0
      object edSearch: TEdit
        Left = 22
        Top = 8
        Width = 121
        Height = 24
        Enabled = False
        TabOrder = 0
        Text = 'edSearch'
        OnChange = edSearchChange
      end
    end
    object rgRazvrsti: TRadioGroup
      Left = 234
      Top = 1
      Width = 299
      Height = 39
      Align = alLeft
      Columns = 3
      DefaultHeaderFont = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      HeaderFont.Charset = DEFAULT_CHARSET
      HeaderFont.Color = clWindowText
      HeaderFont.Height = -1
      HeaderFont.Name = 'Tahoma'
      HeaderFont.Style = []
      ItemIndex = 0
      Items.Strings = (
        'Sobah'
        'Nadstropjih'
        'Rajonih')
      ParentFont = False
      TabOrder = 1
      OnExit = rgRazvrstiExit
    end
  end
  object sqlProstori: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select PROSTOR.PROSTOR_ID, TIP_PROSTOR.NAZIV, PROSTOR.NADSTROPJE' +
        ','
      '       PROSTOR.RAJON, PROSTOR.OPIS_LEGE, PROSTOR.OPREMA'
      'from PROSTOR, TIP_PROSTOR'
      'where PROSTOR.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA'
      '  and PROSTOR.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID'
      '  and PROSTOR.VRSTA_PROSTORA <= :Vrsta'
      '  and PROSTOR.STATUS_PROSTOR = 2'
      '  and PROSTOR.OBRAT_ID = :Obrat'
      'order by PROSTOR.PROSTOR_ID'
      '')
    Left = 602
    Top = 170
    ParamData = <
      item
        Name = 'Vrsta'
        DataType = ftInteger
        Value = 0
      end
      item
        Name = 'Obrat'
        DataType = ftInteger
        Value = 1102011
      end>
    object sqlProstoriPROSTOR_ID: TFloatField
      Alignment = taLeftJustify
      FieldName = 'PROSTOR_ID'
    end
    object sqlProstoriNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 30
    end
    object sqlProstoriNADSTROPJE: TFloatField
      Alignment = taLeftJustify
      FieldName = 'NADSTROPJE'
    end
    object sqlProstoriRAJON: TStringField
      FieldName = 'RAJON'
      Size = 5
    end
    object sqlProstoriOPIS_LEGE: TStringField
      FieldName = 'OPIS_LEGE'
      Size = 30
    end
    object sqlProstoriOPREMA: TStringField
      FieldName = 'OPREMA'
      Size = 30
    end
  end
  object dsProstori: TDataSource
    DataSet = sqlProstori
    Left = 662
    Top = 170
  end
end
