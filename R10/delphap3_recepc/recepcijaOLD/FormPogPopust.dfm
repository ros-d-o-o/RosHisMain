object frmPogPopust: TfrmPogPopust
  Left = 249
  Top = 344
  Caption = 'frmPopust'
  ClientHeight = 159
  ClientWidth = 574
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
  PixelsPerInch = 96
  TextHeight = 13
  object Label2: TLabel
    Left = 4
    Top = 14
    Width = 60
    Height = 13
    Alignment = taRightJustify
    AutoSize = False
    Caption = 'POPUST'
    FocusControl = DBEdit2
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
  end
  object Label4: TLabel
    Left = 403
    Top = 12
    Width = 73
    Height = 16
    Caption = '%    --- Vrsta:'
    FocusControl = DBEdit4
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
  end
  object Label5: TLabel
    Left = 4
    Top = 42
    Width = 60
    Height = 13
    Alignment = taRightJustify
    AutoSize = False
    Caption = 'Zneskovno'
    FocusControl = DBEdit5
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
  end
  object Label3: TLabel
    Left = 4
    Top = 95
    Width = 60
    Height = 13
    Alignment = taRightJustify
    AutoSize = False
    Caption = 'Na le'#382'i'#353#269'e'
    FocusControl = DBEdit5
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
  end
  object Label6: TLabel
    Left = 4
    Top = 68
    Width = 60
    Height = 13
    Alignment = taRightJustify
    AutoSize = False
    Caption = 'Od leta'
    FocusControl = DBEdit7
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
  end
  object Label7: TLabel
    Left = 119
    Top = 68
    Width = 34
    Height = 13
    Caption = 'Do leta'
    FocusControl = DBEdit8
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
  end
  object DBText1: TDBText
    Left = 481
    Top = 12
    Width = 73
    Height = 16
    DataField = 'VrstaPop'
    DataSource = dsPopust
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Panel1: TPanel
    Left = 0
    Top = 128
    Width = 574
    Height = 31
    Align = alBottom
    TabOrder = 8
    object btnOk: TBitBtn
      Left = 136
      Top = 3
      Width = 75
      Height = 25
      Caption = 'Dalje'
      ModalResult = 1
      TabOrder = 0
      Glyph.Data = {
        BE060000424DBE06000000000000360400002800000024000000120000000100
        0800000000008802000000000000000000000001000000010000000000000000
        80000080000000808000800000008000800080800000C0C0C000C0DCC000F0CA
        A600000000000000000000000000000000000000000000000000000000000000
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
        000000000000000000000000000000000000F0FBFF00A4A0A000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00030303030303
        0303030303030303030303030303030303030303030303030303030303030303
        03030303030303030303030303030303030303030303FF030303030303030303
        03030303030303040403030303030303030303030303030303F8F8FF03030303
        03030303030303030303040202040303030303030303030303030303F80303F8
        FF030303030303030303030303040202020204030303030303030303030303F8
        03030303F8FF0303030303030303030304020202020202040303030303030303
        0303F8030303030303F8FF030303030303030304020202FA0202020204030303
        0303030303F8FF0303F8FF030303F8FF03030303030303020202FA03FA020202
        040303030303030303F8FF03F803F8FF0303F8FF03030303030303FA02FA0303
        03FA0202020403030303030303F8FFF8030303F8FF0303F8FF03030303030303
        FA0303030303FA0202020403030303030303F80303030303F8FF0303F8FF0303
        0303030303030303030303FA0202020403030303030303030303030303F8FF03
        03F8FF03030303030303030303030303FA020202040303030303030303030303
        0303F8FF0303F8FF03030303030303030303030303FA02020204030303030303
        03030303030303F8FF0303F8FF03030303030303030303030303FA0202020403
        030303030303030303030303F8FF0303F8FF03030303030303030303030303FA
        0202040303030303030303030303030303F8FF03F8FF03030303030303030303
        03030303FA0202030303030303030303030303030303F8FFF803030303030303
        030303030303030303FA0303030303030303030303030303030303F803030303
        0303030303030303030303030303030303030303030303030303030303030303
        0303}
      NumGlyphs = 2
    end
    object btnCancel: TBitBtn
      Left = 228
      Top = 3
      Width = 75
      Height = 25
      Caption = 'Preklic'
      TabOrder = 1
      Kind = bkCancel
    end
  end
  object DBEdit2: TDBEdit
    Left = 68
    Top = 8
    Width = 70
    Height = 24
    DataField = 'POPUST_ID'
    DataSource = dsPopust
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    OnExit = DBEdit2Exit
    OnKeyDown = DBEdit2KeyDown
  end
  object DBEdit3: TDBEdit
    Left = 139
    Top = 8
    Width = 209
    Height = 24
    TabStop = False
    DataField = 'NazivPopusta'
    DataSource = dsPopust
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 1
  end
  object DBEdit4: TDBEdit
    Left = 351
    Top = 8
    Width = 49
    Height = 24
    DataField = 'ODSTOTEK'
    DataSource = dsPopust
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    OnExit = DBEdit4Exit
  end
  object DBEdit5: TDBEdit
    Left = 68
    Top = 36
    Width = 70
    Height = 24
    DataField = 'ZNESEK'
    DataSource = dsPopust
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 3
    OnExit = DBEdit5Exit
  end
  object DBLookupComboBox1: TDBLookupComboBox
    Left = 139
    Top = 36
    Width = 65
    Height = 24
    DataField = 'Valuta'
    DataSource = dsPopust
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 4
  end
  object DBEdit6: TDBEdit
    Left = 68
    Top = 89
    Width = 70
    Height = 24
    TabStop = False
    DataField = 'DodLezisce'
    DataSource = dsPopust
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 7
    OnExit = DBEdit5Exit
  end
  object DBEdit7: TDBEdit
    Left = 68
    Top = 62
    Width = 45
    Height = 24
    DataField = 'LETO_OD'
    DataSource = dsPopust
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 5
    OnExit = DBEdit5Exit
  end
  object DBEdit8: TDBEdit
    Left = 158
    Top = 62
    Width = 45
    Height = 24
    DataField = 'LETO_DO'
    DataSource = dsPopust
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 6
    OnExit = DBEdit5Exit
  end
  object sqlPopust: TFDQuery
    BeforePost = sqlPopustBeforePost
    BeforeDelete = sqlPopustBeforeDelete
    OnCalcFields = sqlPopustCalcFields
    ConnectionName = 'DBRECEPC'
    UpdateOptions.RequestLive = True
    SQL.Strings = (
      'SELECT * FROM REZERV_POPUSTI'
      'WHERE POG_REZ_ID = :Rez'
      'ORDER BY POZICIJA')
    UpdateOptions.UpdateMode = upWhereKeyOnly
    Left = 302
    Top = 56
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Rez'
        ParamType = ptUnknown
      end>
    object sqlPopustPOG_REZ_ID: TFloatField
      FieldName = 'POG_REZ_ID'

    end
    object sqlPopustPOPUST_ID: TFloatField
      FieldName = 'POPUST_ID'

    end
    object sqlPopustNazivPopusta: TStringField
      DisplayWidth = 30
      FieldKind = fkCalculated
      FieldName = 'NazivPopusta'
      Size = 30
      Calculated = True
    end
    object sqlPopustODSTOTEK: TFloatField
      FieldName = 'ODSTOTEK'

    end
    object sqlPopustZNESEK: TFloatField
      FieldName = 'ZNESEK'

    end
    object sqlPopustVALUTA_ID: TFloatField
      FieldName = 'VALUTA_ID'

    end
    object sqlPopustValuta: TStringField
      DisplayWidth = 3
      FieldKind = fkLookup
      FieldName = 'Valuta'
      LookupDataSet = dmValutaIzbira.sqlValuta
      LookupKeyFields = 'VALUTA_ID'
      LookupResultField = 'OZNAKA'
      KeyFields = 'VALUTA_ID'
      Size = 3
      Lookup = True
    end
    object sqlPopustPOZICIJA: TFloatField
      FieldName = 'POZICIJA'

    end
    object sqlPopustLETO_OD: TFloatField
      Alignment = taLeftJustify
      FieldName = 'LETO_OD'

    end
    object sqlPopustLETO_DO: TFloatField
      Alignment = taLeftJustify
      FieldName = 'LETO_DO'

    end
    object sqlPopustVrstaPop: TStringField
      FieldKind = fkCalculated
      FieldName = 'VrstaPop'
      Calculated = True
    end
    object sqlPopustDodLezisce: TStringField
      FieldKind = fkCalculated
      FieldName = 'DodLezisce'
      Calculated = True
    end
    object sqlPopustVrsta: TStringField
      FieldKind = fkCalculated
      FieldName = 'Vrsta'
      Calculated = True
    end
  end
  object dsPopust: TDataSource
    DataSet = sqlPopust
    Left = 380
    Top = 56
  end
end
