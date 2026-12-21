object frmOpombeCRMGost: TfrmOpombeCRMGost
  Left = 216
  Top = 163
  Caption = 'Opombe'
  ClientHeight = 462
  ClientWidth = 767
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Tahoma'
  Font.Style = []
  KeyPreview = True
  OldCreateOrder = True
  Position = poScreenCenter
  OnKeyDown = FormKeyDown
  PixelsPerInch = 96
  TextHeight = 16
  object Splitter1: TSplitter
    Left = 0
    Top = 274
    Width = 767
    Height = 6
    Cursor = crVSplit
    Align = alBottom
    ExplicitLeft = 1
    ExplicitTop = 264
  end
  object wwDBGrid1: TwwDBGrid
    Left = 0
    Top = 36
    Width = 767
    Height = 238
    Selected.Strings = (
      'NAZIV'#9'15'#9'Vrsta opombe'
      'OpombaStr'#9'60'#9'Opomba'
      'DATUM_VNOSA'#9'14'#9'Datum vnosa'
      'VPISNIK'#9'25'#9'Vpisnik'
      'STR_MESTO'#9'25'#9'Str. mesto'
      'PODROCJE'#9'10'#9'Podro'#269'je')
    IniAttributes.Delimiter = ';;'
    IniAttributes.UnicodeIniFile = False
    TitleColor = clBtnFace
    FixedCols = 0
    ShowHorzScrollBar = True
    Align = alClient
    BorderStyle = bsNone
    DataSource = dsOpomba
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    KeyOptions = []
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit, dgWordWrap]
    ParentFont = False
    TabOrder = 0
    TitleAlignment = taLeftJustify
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    TitleLines = 1
    TitleButtons = False
    ExplicitHeight = 239
  end
  object pnlGlava: TPanel
    Left = 0
    Top = 0
    Width = 767
    Height = 36
    Align = alTop
    Color = 12477460
    ParentBackground = False
    TabOrder = 1
    object Label41: TLabel
      Left = 5
      Top = 8
      Width = 30
      Height = 16
      Caption = 'Gost:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label2: TLabel
      Left = 346
      Top = 8
      Width = 57
      Height = 16
      Caption = 'PZ status:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label3: TLabel
      Left = 582
      Top = 8
      Width = 82
      Height = 16
      Caption = 'Stanje kapljic:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object wwDBEdit2: TwwDBEdit
      Left = 41
      Top = 6
      Width = 72
      Height = 24
      TabStop = False
      DataField = 'CRM_ID'
      DataSource = dsOpomba
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      UnboundDataType = wwDefault
      WantReturns = False
      WordWrap = False
    end
    object wwDBEdit1: TwwDBEdit
      Left = 119
      Top = 6
      Width = 226
      Height = 24
      TabStop = False
      DataField = 'IME_GOSTA'
      DataSource = dsOpomba
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      UnboundDataType = wwDefault
      WantReturns = False
      WordWrap = False
    end
    object wwDBEdit3: TwwDBEdit
      Left = 409
      Top = 6
      Width = 165
      Height = 24
      TabStop = False
      DataField = 'OPIS'
      DataSource = dsOpomba
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 2
      UnboundDataType = wwDefault
      WantReturns = False
      WordWrap = False
    end
    object wwDBEdit4: TwwDBEdit
      Left = 670
      Top = 6
      Width = 90
      Height = 24
      TabStop = False
      DataField = 'STANJE'
      DataSource = dsOpomba
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 3
      UnboundDataType = wwDefault
      WantReturns = False
      WordWrap = False
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 443
    Width = 767
    Height = 19
    Panels = <>
  end
  object pnlButtons: TPanel
    Left = 0
    Top = 407
    Width = 767
    Height = 36
    Align = alBottom
    BevelOuter = bvNone
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 3
    DesignSize = (
      767
      36)
    object btnCancel: TButton
      Left = 686
      Top = 6
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Zapri'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ImageIndex = 4
      ImageMargins.Left = 3
      Images = frmStylesRcp.IkoneRcp
      ModalResult = 2
      ParentFont = False
      TabOrder = 0
      ExplicitTop = 5
    end
    object btnNova: TButton
      Left = 5
      Top = 5
      Width = 147
      Height = 27
      Anchors = [akLeft, akBottom]
      Caption = 'Dodaj novo opombo'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ImageIndex = 0
      ImageMargins.Left = 3
      Images = frmStylesRcp.IkoneRcp
      ParentFont = False
      TabOrder = 1
      OnClick = btnNovaClick
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 280
    Width = 767
    Height = 127
    Align = alBottom
    TabOrder = 4
    ExplicitTop = 281
    object Panel3: TPanel
      Left = 1
      Top = 1
      Width = 765
      Height = 125
      Align = alClient
      BevelOuter = bvNone
      TabOrder = 0
      object DBMemo1: TDBMemo
        Left = 0
        Top = 0
        Width = 557
        Height = 125
        Align = alClient
        DataField = 'OPOMBA'
        DataSource = dsOpomba
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        ScrollBars = ssBoth
        TabOrder = 0
      end
      object Panel5: TPanel
        Left = 557
        Top = 0
        Width = 208
        Height = 125
        Align = alRight
        BevelOuter = bvNone
        TabOrder = 1
        object Label5: TLabel
          Left = 10
          Top = 6
          Width = 89
          Height = 16
          Alignment = taRightJustify
          Caption = 'Vrsta opombe :'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object btnOK: TButton
          Left = 47
          Top = 84
          Width = 75
          Height = 27
          Caption = 'Potrdi'
          ImageIndex = 3
          ImageMargins.Left = 3
          Images = frmStylesRcp.IkoneRcp
          TabOrder = 0
          OnClick = btnOKClick
        end
        object btnCanc: TButton
          Left = 128
          Top = 84
          Width = 75
          Height = 27
          Caption = 'Prekli'#269'i'
          ImageIndex = 4
          ImageMargins.Left = 3
          Images = frmStylesRcp.IkoneRcp
          TabOrder = 1
          OnClick = btnCancClick
        end
        object cmbDrzava: TwwDBLookupCombo
          Left = 6
          Top = 28
          Width = 196
          Height = 21
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          DropDownAlignment = taLeftJustify
          Selected.Strings = (
            'NAZIV'#9'40'#9'Drzava'#9'F'
            'OZNAKA'#9'5'#9'Oznaka'#9'F')
          DataField = 'Vrsta_naziv'
          DataSource = dsOpomba_Ins
          LookupTable = sqlVrsta
          LookupField = 'ID'
          Options = [loColLines, loRowLines]
          Style = csDropDownList
          ParentFont = False
          TabOrder = 2
          AutoDropDown = False
          ShowButton = True
          PreciseEditRegion = False
          AllowClearKey = False
        end
      end
    end
  end
  object sqlOpomba: TFDQuery
    OnCalcFields = sqlOpombaCalcFields
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      
        'select CRM_GOST_OPOMBE.OPOMBA_AI, CRM_GOST_OPOMBE.CRM_ID, GOST.N' +
        'AZIV IME_GOSTA, '
      '       CRMRAZRED.OPIS, GOST.STANJE,  '
      '       CRM_GOST_OPOMBE.VRSTA_OPOMBE,CRM_VRSTA_OPOMBE.NAZIV, '
      '       CRM_GOST_OPOMBE.OPOMBA, '
      '       OSEBJE.NAZIV VPISNIK,  '
      '       CRM_GOST_OPOMBE.DATUM_VNOSA, '
      '       CRM_PODROCJE.PODROCJE, STR_MESTO.NAZIV STR_MESTO'
      
        ' from CRM_GOST_OPOMBE, GOST, OSEBJE, STR_MESTO, CRM_PODROCJE, CR' +
        'M_VRSTA_OPOMBE, CRMRAZRED '
      ' where CRM_GOST_OPOMBE.OPERATER_ID = OSEBJE.OSEBA_ID'
      '  and CRM_GOST_OPOMBE.CRM_ID = GOST.GOST_ID'
      '  and GOST.NIVO_CLANSTVA = CRMRAZRED.CRM_RAZRED_ID'
      '  and CRM_GOST_OPOMBE.PODROCJE = CRM_PODROCJE.AI'
      '  and CRM_GOST_OPOMBE.VRSTA_OPOMBE = CRM_VRSTA_OPOMBE.ID '
      '  and CRM_GOST_OPOMBE.STR_MESTO_ID = STR_MESTO.STR_MESTO_ID'
      '  and CRM_GOST_OPOMBE.CRM_ID = :GostId'
      'order by ID, CRM_GOST_OPOMBE.DATUM_VNOSA'
      '')
    Left = 278
    Top = 104
    ParamData = <
      item
        Name = 'GostId'
        DataType = ftFloat
        ParamType = ptInput
        Value = 613004.000000000000000000
      end>
    object sqlOpombaNAZIV: TStringField
      DisplayLabel = 'Vrsta opombe'
      DisplayWidth = 15
      FieldName = 'NAZIV'
      Size = 100
    end
    object sqlOpombaOpombaStr: TStringField
      DisplayLabel = 'Opomba'
      DisplayWidth = 60
      FieldKind = fkCalculated
      FieldName = 'OpombaStr'
      Size = 100
      Calculated = True
    end
    object sqlOpombaDATUM_VNOSA: TDateTimeField
      DisplayLabel = 'Datum vnosa'
      DisplayWidth = 14
      FieldName = 'DATUM_VNOSA'
    end
    object sqlOpombaVPISNIK: TStringField
      DisplayLabel = 'Vpisnik'
      DisplayWidth = 25
      FieldName = 'VPISNIK'
      Size = 50
    end
    object sqlOpombaSTR_MESTO: TStringField
      DisplayLabel = 'Str. mesto'
      DisplayWidth = 25
      FieldName = 'STR_MESTO'
      Size = 30
    end
    object sqlOpombaPODROCJE: TStringField
      DisplayLabel = 'Podro'#269'je'
      DisplayWidth = 10
      FieldName = 'PODROCJE'
      Size = 10
    end
    object sqlOpombaVRSTA_OPOMBE: TFloatField
      DisplayWidth = 10
      FieldName = 'VRSTA_OPOMBE'
      Visible = False
    end
    object sqlOpombaCRM_ID: TFloatField
      Alignment = taLeftJustify
      DisplayWidth = 10
      FieldName = 'CRM_ID'
      Visible = False
    end
    object sqlOpombaIME_GOSTA: TStringField
      DisplayWidth = 50
      FieldName = 'IME_GOSTA'
      Visible = False
      Size = 50
    end
    object sqlOpombaOPIS: TStringField
      FieldName = 'OPIS'
      Visible = False
      Size = 100
    end
    object sqlOpombaSTANJE: TFloatField
      Alignment = taLeftJustify
      FieldName = 'STANJE'
      Visible = False
    end
    object sqlOpombaOPOMBA_AI: TFloatField
      FieldName = 'OPOMBA_AI'
      Visible = False
    end
    object sqlOpombaOPOMBA: TMemoField
      FieldName = 'OPOMBA'
      Origin = 'OPOMBA'
      BlobType = ftOraClob
    end
  end
  object dsOpomba: TwwDataSource
    DataSet = sqlOpomba
    Left = 276
    Top = 150
  end
  object sqlOsnova: TFDQuery
    OnCalcFields = sqlOpombaCalcFields
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select CRM_GOST_OPOMBE.OPOMBA_AI, GOST.GOST_ID CRM_ID, GOST.NAZI' +
        'V IME_GOSTA, '
      '       CRMRAZRED.OPIS, GOST.STANJE,  '
      '       CRM_GOST_OPOMBE.VRSTA_OPOMBE,CRM_VRSTA_OPOMBE.NAZIV, '
      '       CRM_GOST_OPOMBE.OPOMBA, '
      '       OSEBJE.NAZIV VPISNIK,  '
      '       CRM_GOST_OPOMBE.DATUM_VNOSA, '
      '       CRM_PODROCJE.PODROCJE, STR_MESTO.NAZIV STR_MESTO'
      
        'from CRM_GOST_OPOMBE, GOST, OSEBJE, STR_MESTO, CRM_PODROCJE, CRM' +
        '_VRSTA_OPOMBE, CRMRAZRED '
      'where CRM_GOST_OPOMBE.OPERATER_ID = OSEBJE.OSEBA_ID(+)'
      '  and CRM_GOST_OPOMBE.PODROCJE = CRM_PODROCJE.AI(+)'
      '  and CRM_GOST_OPOMBE.VRSTA_OPOMBE = CRM_VRSTA_OPOMBE.ID(+) '
      '  and CRM_GOST_OPOMBE.STR_MESTO_ID = STR_MESTO.STR_MESTO_ID(+)'
      '  and GOST.GOST_ID = CRM_GOST_OPOMBE.CRM_ID(+)'
      '  and GOST.NIVO_CLANSTVA = CRMRAZRED.CRM_RAZRED_ID'
      '  and GOST.GOST_ID = :GostId')
    Left = 336
    Top = 106
    ParamData = <
      item
        Name = 'GostId'
        DataType = ftFloat
        Value = 613004.000000000000000000
      end>
  end
  object sqlVrsta: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select ID,NAZIV from CRM_VRSTA_OPOMBE'
      'order by NAZIV')
    Left = 396
    Top = 110
    object sqlVrstaID: TFloatField
      FieldName = 'ID'
    end
    object sqlVrstaNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 100
    end
  end
  object sqlPodrocje: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select AI,PODROCJE NAZIV from CRM_PODROCJE'
      'order by NAZIV')
    Left = 456
    Top = 110
    object sqlPodrocjeAI: TFloatField
      FieldName = 'AI'
    end
    object sqlPodrocjeNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 10
    end
  end
  object sqlOpomba_Ins: TFDQuery
    ConnectionName = 'DBRECEPC'
    FetchOptions.AssignedValues = [evItems]
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    SQL.Strings = (
      'select *'
      'from CRM_GOST_OPOMBE'
      'where CRM_ID = :GostId')
    Left = 588
    Top = 116
    ParamData = <
      item
        Name = 'GostId'
        DataType = ftFloat
        Value = 613004.000000000000000000
      end>
    object sqlOpomba_InsOPOMBA_AI: TFloatField
      FieldName = 'OPOMBA_AI'
    end
    object sqlOpomba_InsCRM_ID: TFloatField
      FieldName = 'CRM_ID'
    end
    object sqlOpomba_InsOPERATER_ID: TFloatField
      FieldName = 'OPERATER_ID'
    end
    object sqlOpomba_InsDATUM_VNOSA: TDateTimeField
      FieldName = 'DATUM_VNOSA'
    end
    object sqlOpomba_InsOPOMBA: TBlobField
      FieldName = 'OPOMBA'
      Size = 1
    end
    object sqlOpomba_InsSTR_MESTO_ID: TFloatField
      FieldName = 'STR_MESTO_ID'
    end
    object sqlOpomba_InsPODROCJE: TFloatField
      FieldName = 'PODROCJE'
    end
    object sqlOpomba_InsVRSTA_OPOMBE: TFloatField
      FieldName = 'VRSTA_OPOMBE'
    end
    object sqlOpomba_InsVrsta_naziv: TStringField
      FieldKind = fkLookup
      FieldName = 'Vrsta_naziv'
      LookupDataSet = sqlVrsta
      LookupKeyFields = 'ID'
      LookupResultField = 'NAZIV'
      KeyFields = 'VRSTA_OPOMBE'
      Lookup = True
    end
    object sqlOpomba_InsPodrocje_naziv: TStringField
      FieldKind = fkLookup
      FieldName = 'Podrocje_naziv'
      LookupDataSet = sqlPodrocje
      LookupKeyFields = 'AI'
      LookupResultField = 'NAZIV'
      KeyFields = 'PODROCJE'
      Lookup = True
    end
  end
  object dsOpomba_Ins: TwwDataSource
    DataSet = sqlOpomba_Ins
    Left = 586
    Top = 166
  end
  object spOpomba: TFDStoredProc
    Connection = dmBazeRos.dbRecepcija
    StoredProcName = 'CRM_INSERT_OPOMBA'
    Left = 168
    Top = 112
    ParamData = <
      item
        Name = 'CRMID'
        DataType = ftFloat
      end
      item
        Name = 'OPERATER'
        DataType = ftFloat
      end
      item
        Name = 'DATUM'
        DataType = ftDateTime
      end
      item
        Name = 'OPOMBA'
        DataType = ftString
      end
      item
        Name = 'STR_MESTO_ID'
        DataType = ftFloat
      end
      item
        Name = 'PODROCJE'
        DataType = ftFloat
      end
      item
        Name = 'VRSTA_OPOMBE'
        DataType = ftFloat
      end>
  end
end
