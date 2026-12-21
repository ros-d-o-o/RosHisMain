object frmStatSobe: TfrmStatSobe
  Left = 140
  Top = 165
  Caption = 'Izbira prostora'
  ClientHeight = 343
  ClientWidth = 738
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  KeyPreview = True
  OldCreateOrder = True
  Position = poScreenCenter
  OnKeyDown = FormKeyDown
  OnKeyPress = FormKeyPress
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object StatusBar1: TStatusBar
    Left = 0
    Top = 324
    Width = 738
    Height = 19
    Panels = <>
  end
  object Panel1: TPanel
    Left = 0
    Top = 283
    Width = 738
    Height = 41
    Align = alBottom
    TabOrder = 1
    object Label1: TLabel
      Left = 58
      Top = 12
      Width = 207
      Height = 16
      Caption = 'Sprememba statusa VSEM sobam'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object BitBtn1: TBitBtn
      Left = 384
      Top = 8
      Width = 75
      Height = 25
      TabOrder = 0
      Kind = bkOK
    end
    object btnCancel: TBitBtn
      Left = 492
      Top = 8
      Width = 75
      Height = 25
      TabOrder = 1
      Kind = bkCancel
    end
  end
  object grdProstori: TDBGrid
    Left = 0
    Top = 41
    Width = 738
    Height = 242
    Align = alClient
    BorderStyle = bsNone
    DataSource = dsProstori
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit, dgMultiSelect]
    ParentFont = False
    TabOrder = 2
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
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
    Width = 738
    Height = 41
    Align = alTop
    TabOrder = 3
    object Label3: TLabel
      Left = 190
      Top = 13
      Width = 53
      Height = 13
      Caption = 'Razvrsti po'
    end
    object Panel3: TPanel
      Left = 1
      Top = 1
      Width = 164
      Height = 39
      Caption = 'Panel3'
      TabOrder = 0
      object edSearch: TEdit
        Left = 22
        Top = 8
        Width = 121
        Height = 21
        Enabled = False
        TabOrder = 0
        Text = 'edSearch'
        OnChange = edSearchChange
      end
    end
    object rgRazvrsti: TRadioGroup
      Left = 252
      Top = 0
      Width = 251
      Height = 33
      Columns = 3
      ItemIndex = 0
      Items.Strings = (
        'Sobah'
        'Nadstropjih'
        'Rajonih')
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
        DataType = ftInteger
        Name = 'Vrsta'
        ParamType = ptUnknown
        Value = 0
      end
      item
        DataType = ftInteger
        Name = 'Obrat'
        ParamType = ptUnknown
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
