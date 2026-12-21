object frmIzbiraCenikOdbitekKopiranje: TfrmIzbiraCenikOdbitekKopiranje
  Left = 147
  Top = 112
  Caption = 'frmIzbiraCenikOdbitekKopiranje'
  ClientHeight = 291
  ClientWidth = 354
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = True
  Position = poScreenCenter
  OnCreate = FormCreate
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
  object DBGrid1: TDBGrid
    Left = 48
    Top = 58
    Width = 150
    Height = 197
    BorderStyle = bsNone
    DataSource = dsDatCenika
    Options = [dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 1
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
  object btnKopiranje: TBitBtn
    Left = 224
    Top = 100
    Width = 75
    Height = 25
    Caption = 'Kopiraj'
    TabOrder = 2
    OnClick = btnKopiranjeClick
    Glyph.Data = {
      76010000424D7601000000000000760000002800000020000000100000000100
      0400000000000001000000000000000000001000000010000000000000000000
      800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
      FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF003333330B7FFF
      FFB0333333777F3333773333330B7FFFFFB0333333777F3333773333330B7FFF
      FFB0333333777F3333773333330B7FFFFFB03FFFFF777FFFFF77000000000077
      007077777777777777770FFFFFFFF00077B07F33333337FFFF770FFFFFFFF000
      7BB07F3FF3FFF77FF7770F00F000F00090077F77377737777F770FFFFFFFF039
      99337F3FFFF3F7F777FF0F0000F0F09999937F7777373777777F0FFFFFFFF999
      99997F3FF3FFF77777770F00F000003999337F773777773777F30FFFF0FF0339
      99337F3FF7F3733777F30F08F0F0337999337F7737F73F7777330FFFF0039999
      93337FFFF7737777733300000033333333337777773333333333}
    NumGlyphs = 2
  end
  object BitBtn2: TBitBtn
    Left = 224
    Top = 148
    Width = 75
    Height = 25
    TabOrder = 3
    Kind = bkCancel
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
