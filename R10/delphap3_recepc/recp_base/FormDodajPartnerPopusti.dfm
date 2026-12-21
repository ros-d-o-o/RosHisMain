object frmDodajPartner_P: TfrmDodajPartner_P
  Left = 321
  Top = 200
  Caption = 'Dodajanje / Spreminjanje Partnerskega Popusta'
  ClientHeight = 275
  ClientWidth = 500
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  KeyPreview = True
  OldCreateOrder = True
  Position = poScreenCenter
  OnKeyPress = FormKeyPress
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 16
  object StatusBar1: TStatusBar
    Left = 0
    Top = 256
    Width = 500
    Height = 19
    Panels = <>
  end
  object pnlGumbi: TPanel
    Left = 0
    Top = 215
    Width = 500
    Height = 41
    Align = alBottom
    Caption = 'pnlGumbi'
    TabOrder = 2
    object BitBtn1: TBitBtn
      Left = 224
      Top = 8
      Width = 75
      Height = 25
      Caption = 'OK'
      Glyph.Data = {
        DE010000424DDE01000000000000760000002800000024000000120000000100
        0400000000006801000000000000000000001000000010000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        3333333333333333333333330000333333333333333333333333F33333333333
        00003333344333333333333333388F3333333333000033334224333333333333
        338338F3333333330000333422224333333333333833338F3333333300003342
        222224333333333383333338F3333333000034222A22224333333338F338F333
        8F33333300003222A3A2224333333338F3838F338F33333300003A2A333A2224
        33333338F83338F338F33333000033A33333A222433333338333338F338F3333
        0000333333333A222433333333333338F338F33300003333333333A222433333
        333333338F338F33000033333333333A222433333333333338F338F300003333
        33333333A222433333333333338F338F00003333333333333A22433333333333
        3338F38F000033333333333333A223333333333333338F830000333333333333
        333A333333333333333338330000333333333333333333333333333333333333
        0000}
      ModalResult = 1
      NumGlyphs = 2
      TabOrder = 0
    end
    object BitBtn2: TBitBtn
      Left = 320
      Top = 8
      Width = 75
      Height = 25
      Kind = bkCancel
      NumGlyphs = 2
      TabOrder = 1
    end
  end
  object pnlGlava: TPanel
    Left = 0
    Top = 0
    Width = 500
    Height = 30
    Align = alTop
    Caption = 'Dodajanje / spreminjanje'
    Color = 12477460
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWhite
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentBackground = False
    ParentFont = False
    TabOrder = 0
  end
  object ScrollBox1: TScrollBox
    Left = 0
    Top = 30
    Width = 500
    Height = 185
    Align = alClient
    TabOrder = 1
    object Label1: TLabel
      Left = 76
      Top = 16
      Width = 51
      Height = 16
      Caption = 'Partner'
      FocusControl = DBEdit1
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label2: TLabel
      Left = 78
      Top = 56
      Width = 49
      Height = 16
      Caption = 'Popust'
      FocusControl = DBEdit2
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label4: TLabel
      Left = 96
      Top = 84
      Width = 31
      Height = 16
      Caption = 'Vrsta'
      FocusControl = DBEdit4
    end
    object Label5: TLabel
      Left = 209
      Top = 84
      Width = 12
      Height = 16
      Caption = '%'
      FocusControl = DBEdit5
    end
    object Label3: TLabel
      Left = 73
      Top = 120
      Width = 54
      Height = 16
      Caption = 'Odstotek'
      FocusControl = DBEdit8
    end
    object Label6: TLabel
      Left = 209
      Top = 120
      Width = 12
      Height = 16
      Caption = '%'
      FocusControl = DBEdit5
    end
    object Label8: TLabel
      Left = 94
      Top = 148
      Width = 33
      Height = 16
      Caption = 'Obrat'
      FocusControl = DBEdit9
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object DBEdit1: TDBEdit
      Left = 138
      Top = 12
      Width = 68
      Height = 24
      DataField = 'PARTNER_ID'
      DataSource = dsPartner_popust
      TabOrder = 0
      OnExit = DBEdit1Exit
      OnKeyDown = DBEdit1KeyDown
    end
    object DBEdit2: TDBEdit
      Left = 138
      Top = 52
      Width = 68
      Height = 24
      DataField = 'POPUST_ID'
      DataSource = dsPartner_popust
      TabOrder = 1
      OnExit = DBEdit2Exit
      OnKeyDown = DBEdit2KeyDown
    end
    object DBEdit3: TDBEdit
      Left = 209
      Top = 52
      Width = 214
      Height = 24
      TabStop = False
      DataField = 'NazivPopusta'
      DataSource = dsPartner_popust
      ReadOnly = True
      TabOrder = 2
    end
    object DBEdit4: TDBEdit
      Left = 138
      Top = 80
      Width = 68
      Height = 24
      TabStop = False
      DataField = 'Procent'
      DataSource = dsPartner_popust
      ReadOnly = True
      TabOrder = 3
    end
    object DBEdit5: TDBEdit
      Left = 228
      Top = 80
      Width = 144
      Height = 24
      TabStop = False
      DataField = 'Stratus'
      DataSource = dsPartner_popust
      ReadOnly = True
      TabOrder = 4
    end
    object DBEdit6: TDBEdit
      Left = 209
      Top = 12
      Width = 214
      Height = 24
      TabStop = False
      DataField = 'NazivPartner'
      DataSource = dsPartner_popust
      ReadOnly = True
      TabOrder = 5
    end
    object DBEdit8: TDBEdit
      Left = 138
      Top = 116
      Width = 68
      Height = 24
      DataField = 'ODSTOTEK'
      DataSource = dsPartner_popust
      TabOrder = 6
    end
    object DBEdit9: TDBEdit
      Left = 138
      Top = 144
      Width = 68
      Height = 24
      DataField = 'OBRAT_ID'
      DataSource = dsPartner_popust
      TabOrder = 7
      OnExit = DBEdit9Exit
      OnKeyDown = DBEdit9KeyDown
    end
    object DBEdit10: TDBEdit
      Left = 209
      Top = 144
      Width = 214
      Height = 24
      TabStop = False
      DataField = 'NazivObrata'
      DataSource = dsPartner_popust
      ReadOnly = True
      TabOrder = 8
    end
  end
  object sqlPartner_Popust: TFDQuery
    OnCalcFields = sqlPartner_PopustCalcFields
    OnNewRecord = sqlPartner_PopustNewRecord
    ConnectionName = 'DBRECEPC'
    FetchOptions.AssignedValues = [evItems]
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.KeyFields = 'PARTNER_ID;POPUST_ID;OBRAT_ID'
    SQL.Strings = (
      'select * from PARTNER_POPUST'
      'where PARTNER_ID =:Part'
      'order by PARTNER_ID')
    Left = 442
    Top = 38
    ParamData = <
      item
        Name = 'Part'
        DataType = ftInteger
        Value = 99
      end>
    object sqlPartner_PopustPARTNER_ID: TFloatField
      FieldName = 'PARTNER_ID'
    end
    object sqlPartner_PopustNazivPartner: TStringField
      FieldKind = fkCalculated
      FieldName = 'NazivPartner'
      Size = 30
      Calculated = True
    end
    object sqlPartner_PopustPOPUST_ID: TFloatField
      FieldName = 'POPUST_ID'
    end
    object StringField1: TStringField
      DisplayWidth = 30
      FieldKind = fkCalculated
      FieldName = 'NazivPopusta'
      Size = 30
      Calculated = True
    end
    object FloatField3: TFloatField
      Alignment = taLeftJustify
      FieldKind = fkCalculated
      FieldName = 'Procent'
      Calculated = True
    end
    object StringField3: TStringField
      FieldKind = fkCalculated
      FieldName = 'Stratus'
      Calculated = True
    end
    object sqlPartner_PopustODSTOTEK: TFloatField
      FieldName = 'ODSTOTEK'
    end
    object StringField6: TStringField
      DisplayWidth = 30
      FieldKind = fkCalculated
      FieldName = 'NazivObrata'
      Size = 30
      Calculated = True
    end
    object sqlPartner_PopustOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
    end
    object sqlPartner_PopustPART_GOST: TStringField
      FieldName = 'PART_GOST'
      Size = 1
    end
  end
  object dsPartner_popust: TDataSource
    DataSet = sqlPartner_Popust
    Left = 442
    Top = 86
  end
end
