object frmIzbiraCenikOdbitek: TfrmIzbiraCenikOdbitek
  Left = 493
  Top = 92
  Caption = 'Izbira cenika'
  ClientHeight = 291
  ClientWidth = 354
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  KeyPreview = True
  OldCreateOrder = True
  Position = poScreenCenter
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 354
    Height = 47
    Align = alTop
    TabOrder = 0
    object Label3: TLabel
      Left = 16
      Top = 16
      Width = 26
      Height = 13
      Caption = 'Obrat'
    end
    object cbObrat: TComboBox
      Left = 48
      Top = 12
      Width = 150
      Height = 21
      Style = csDropDownList
      ItemHeight = 13
      TabOrder = 0
      OnChange = cbObratChange
    end
  end
  object btnPrikaz: TBitBtn
    Left = 220
    Top = 58
    Width = 110
    Height = 25
    Caption = 'Prikaz cenika'
    TabOrder = 1
    OnClick = btnPrikazClick
  end
  object btnKopiranje: TBitBtn
    Left = 220
    Top = 86
    Width = 110
    Height = 25
    Caption = 'Kopiranje'
    TabOrder = 2
    OnClick = btnKopiranjeClick
  end
  object btnNoviPrazni: TBitBtn
    Left = 220
    Top = 114
    Width = 110
    Height = 25
    Caption = 'Novi Prazni'
    TabOrder = 3
    OnClick = btnNoviPrazniClick
  end
  object btnBrisanje: TBitBtn
    Left = 220
    Top = 142
    Width = 110
    Height = 25
    Caption = 'Brisanje'
    TabOrder = 4
    OnClick = btnBrisanjeClick
  end
  object DBGrid1: TDBGrid
    Left = 48
    Top = 58
    Width = 150
    Height = 197
    BorderStyle = bsNone
    DataSource = dsDatCenika
    Options = [dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 5
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    Columns = <
      item
        Expanded = False
        FieldName = 'DAT_VELJ_OD'
        Width = 70
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'VELJA'
        Width = 59
        Visible = True
      end>
  end
  object sqlDatCenika: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select distinct DAT_VELJ_OD, '#39'--->'#39' as VELJA'
      'from CENIK_ODBITEK'
      'where OBRAT_ID=:Obrat'
      'order by DAT_VELJ_OD')
    Left = 246
    Top = 176
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Obrat'
        ParamType = ptUnknown
        Value = 1001011
      end>
    object sqlDatCenikaDAT_VELJ_OD: TDateTimeField
      FieldName = 'DAT_VELJ_OD'

    end
    object sqlDatCenikaVELJA: TStringField
      FieldName = 'VELJA'
      Size = 4
    end
  end
  object dsDatCenika: TDataSource
    DataSet = sqlDatCenika
    Left = 248
    Top = 224
  end
end
