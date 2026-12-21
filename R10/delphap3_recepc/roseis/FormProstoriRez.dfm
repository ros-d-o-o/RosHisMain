object frmProstoriRez: TfrmProstoriRez
  Left = 384
  Top = 193
  Caption = 'Izbira prostora'
  ClientHeight = 261
  ClientWidth = 530
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  KeyPreview = True
  OldCreateOrder = True
  Position = poScreenCenter
  OnKeyPress = FormKeyPress
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object StatusBar1: TStatusBar
    Left = 0
    Top = 242
    Width = 530
    Height = 19
    Panels = <>
  end
  object Panel1: TPanel
    Left = 0
    Top = 201
    Width = 530
    Height = 41
    Align = alBottom
    TabOrder = 1
    object BitBtn1: TBitBtn
      Left = 129
      Top = 8
      Width = 75
      Height = 25
      Caption = 'Prenesi'
      Kind = bkOK
      NumGlyphs = 2
      TabOrder = 0
    end
    object btnCancel: TBitBtn
      Left = 292
      Top = 8
      Width = 75
      Height = 25
      Caption = 'Opusti'
      Kind = bkCancel
      NumGlyphs = 2
      TabOrder = 1
    end
    object BitBtn2: TBitBtn
      Left = 204
      Top = 8
      Width = 75
      Height = 25
      Caption = 'Pobri'#353'i'
      Kind = bkNo
      NumGlyphs = 2
      TabOrder = 2
    end
  end
  object DBGrid1: TDBGrid
    Left = 0
    Top = 41
    Width = 530
    Height = 160
    Align = alClient
    DataSource = dsProstori
    Options = [dgTitles, dgIndicator, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 2
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    OnDblClick = DBGrid1DblClick
    Columns = <
      item
        Alignment = taLeftJustify
        Expanded = False
        FieldName = 'PROSTOR_ID'
        Title.Caption = 'Soba'
        Width = 70
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NAZIV'
        Title.Caption = 'Tip'
        Width = 160
        Visible = True
      end
      item
        Alignment = taLeftJustify
        Expanded = False
        FieldName = 'KOLIKO_OSEB'
        Title.Caption = 'Oseb'
        Width = 70
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NAZIV_OSEBA'
        Title.Caption = 'Ime gosta'
        Width = 200
        Visible = True
      end>
  end
  object Panel2: TPanel
    Left = 0
    Top = 0
    Width = 530
    Height = 41
    Align = alTop
    TabOrder = 3
    object edSearch: TEdit
      Left = 24
      Top = 12
      Width = 121
      Height = 21
      Enabled = False
      TabOrder = 0
      OnChange = edSearchChange
    end
  end
  object sqlProstori: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'SELECT REZERV_PROSTORI.PROSTOR_ID, TIP_PROSTOR.NAZIV, REZERV_PRO' +
        'STORI.KOLIKO_OSEB, REZERV_PROSTORI.NAZIV_OSEBA  '
      'FROM REZERV_PROSTORI,TIP_PROSTOR'
      
        'WHERE REZERV_PROSTORI.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTOR' +
        'A'
      
        '  AND REZERV_PROSTORI.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_I' +
        'D'
      '  AND REZERVACIJA_ID = :Rez'
      '  AND DOLOCILO_ID = :Dol'
      'ORDER BY PROSTOR_ID')
    Left = 363
    Top = 10
    ParamData = <
      item
        Name = 'Rez'
        DataType = ftInteger
      end
      item
        Name = 'Dol'
        DataType = ftInteger
      end>
    object sqlProstoriPROSTOR_ID: TFloatField
      FieldName = 'PROSTOR_ID'
    end
    object sqlProstoriNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 30
    end
    object sqlProstoriKOLIKO_OSEB: TFloatField
      FieldName = 'KOLIKO_OSEB'
    end
    object sqlProstoriNAZIV_OSEBA: TStringField
      FieldName = 'NAZIV_OSEBA'
      Size = 50
    end
  end
  object dsProstori: TDataSource
    DataSet = sqlProstori
    Left = 424
    Top = 8
  end
end
