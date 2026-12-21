object frmPogPopust: TfrmPogPopust
  Left = 249
  Top = 344
  Caption = 'Popust'
  ClientHeight = 206
  ClientWidth = 718
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Tahoma'
  Font.Style = []
  KeyPreview = True
  Position = poScreenCenter
  OnKeyPress = FormKeyPress
  TextHeight = 16
  object Label2: TLabel
    Left = 17
    Top = 51
    Width = 60
    Height = 21
    Alignment = taRightJustify
    AutoSize = False
    Caption = 'Popust:'
    FocusControl = DBEdit2
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
  end
  object Label4: TLabel
    Left = 449
    Top = 51
    Width = 63
    Height = 16
    Caption = '%    Vrsta:'
    FocusControl = DBEdit4
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
  end
  object Label5: TLabel
    Left = 8
    Top = 81
    Width = 69
    Height = 13
    Alignment = taRightJustify
    AutoSize = False
    Caption = 'Zneskovno:'
    FocusControl = DBEdit5
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
  end
  object Label3: TLabel
    Left = 8
    Top = 140
    Width = 69
    Height = 13
    Alignment = taRightJustify
    AutoSize = False
    Caption = 'Na le'#382'i'#353#269'e:'
    FocusControl = DBEdit5
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
  end
  object Label6: TLabel
    Left = 17
    Top = 110
    Width = 60
    Height = 13
    Alignment = taRightJustify
    AutoSize = False
    Caption = 'Od leta:'
    FocusControl = DBEdit7
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
  end
  object Label7: TLabel
    Left = 160
    Top = 111
    Width = 45
    Height = 16
    Caption = 'Do leta:'
    FocusControl = DBEdit8
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
  end
  object DBText1: TDBText
    Left = 518
    Top = 51
    Width = 158
    Height = 16
    DataField = 'VrstaPop'
    DataSource = dsPopust
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Panel1: TPanel
    Left = 0
    Top = 168
    Width = 718
    Height = 38
    Align = alBottom
    TabOrder = 9
    ExplicitTop = 167
    ExplicitWidth = 714
    DesignSize = (
      718
      38)
    object btnOk: TBitBtn
      Left = 555
      Top = 7
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Potrdi'
      ImageIndex = 3
      Images = frmStylesRcp.IkoneRcp
      ModalResult = 1
      NumGlyphs = 2
      TabOrder = 0
      ExplicitLeft = 551
    end
    object btnCancel: TBitBtn
      Left = 636
      Top = 7
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Prekli'#269'i'
      ImageIndex = 4
      Images = frmStylesRcp.IkoneRcp
      Kind = bkCancel
      NumGlyphs = 2
      TabOrder = 1
      ExplicitLeft = 632
    end
  end
  object DBEdit2: TDBEdit
    Left = 83
    Top = 48
    Width = 70
    Height = 24
    DataField = 'POPUST_ID'
    DataSource = dsPopust
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 1
    OnExit = DBEdit2Exit
    OnKeyDown = DBEdit2KeyDown
  end
  object DBEdit3: TDBEdit
    Left = 161
    Top = 48
    Width = 209
    Height = 24
    TabStop = False
    DataField = 'NazivPopusta'
    DataSource = dsPopust
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 2
  end
  object DBEdit4: TDBEdit
    Left = 373
    Top = 48
    Width = 70
    Height = 24
    DataField = 'ODSTOTEK'
    DataSource = dsPopust
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 3
    OnExit = DBEdit4Exit
  end
  object DBEdit5: TDBEdit
    Left = 83
    Top = 78
    Width = 70
    Height = 24
    DataField = 'ZNESEK'
    DataSource = dsPopust
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 4
    OnExit = DBEdit5Exit
  end
  object DBLookupComboBox1: TDBLookupComboBox
    Left = 161
    Top = 78
    Width = 70
    Height = 24
    DataField = 'Valuta'
    DataSource = dsPopust
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 5
  end
  object DBEdit6: TDBEdit
    Left = 83
    Top = 137
    Width = 70
    Height = 24
    TabStop = False
    DataField = 'DodLezisce'
    DataSource = dsPopust
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 8
    OnExit = DBEdit5Exit
  end
  object DBEdit7: TDBEdit
    Left = 83
    Top = 107
    Width = 70
    Height = 24
    DataField = 'LETO_OD'
    DataSource = dsPopust
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 6
    OnExit = DBEdit5Exit
  end
  object DBEdit8: TDBEdit
    Left = 211
    Top = 108
    Width = 70
    Height = 24
    DataField = 'LETO_DO'
    DataSource = dsPopust
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 7
    OnExit = DBEdit5Exit
  end
  object Panel2: TPanel
    Left = 0
    Top = 0
    Width = 718
    Height = 36
    Align = alTop
    Caption = 'Izberite popust'
    Color = 12477460
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWhite
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentBackground = False
    ParentFont = False
    TabOrder = 0
    ExplicitWidth = 714
  end
  object sqlPopust: TFDQuery
    BeforePost = sqlPopustBeforePost
    BeforeDelete = sqlPopustBeforeDelete
    OnCalcFields = sqlPopustCalcFields
    ConnectionName = 'DBRECEPC'
    FetchOptions.AssignedValues = [evItems]
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate, uvUpdateMode, uvRefreshDelete]
    UpdateOptions.KeyFields = 'POG_REZ_ID;POPUST_ID;ODSTOTEK;ZNESEK'
    SQL.Strings = (
      'SELECT * FROM REZERV_POPUSTI'
      'WHERE POG_REZ_ID = :Rez'
      'ORDER BY POZICIJA')
    Left = 526
    Top = 88
    ParamData = <
      item
        Name = 'Rez'
        DataType = ftInteger
      end>
    object sqlPopustPOG_REZ_ID: TFloatField
      FieldName = 'POG_REZ_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
    end
    object sqlPopustPOPUST_ID: TFloatField
      FieldName = 'POPUST_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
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
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      DisplayFormat = '##,###,##0.00'
      EditFormat = '#######0.00'
    end
    object sqlPopustZNESEK: TFloatField
      FieldName = 'ZNESEK'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      DisplayFormat = '##,###,##0.00'
      EditFormat = '#######0.00'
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
    object sqlPopustZnesekPrikaz: TFloatField
      FieldKind = fkCalculated
      FieldName = 'ZnesekPrikaz'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
  end
  object dsPopust: TDataSource
    DataSet = sqlPopust
    Left = 628
    Top = 88
  end
end
