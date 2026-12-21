object frmOpombeCRMGost: TfrmOpombeCRMGost
  Left = 216
  Top = 163
  Caption = 'Opombe'
  ClientHeight = 381
  ClientWidth = 708
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = True
  Position = poScreenCenter
  PixelsPerInch = 96
  TextHeight = 13
  object Splitter1: TSplitter
    Left = 0
    Top = 221
    Width = 708
    Height = 6
    Cursor = crVSplit
    Align = alBottom
  end
  object wwDBGrid1: TwwDBGrid
    Left = 0
    Top = 31
    Width = 708
    Height = 190
    Selected.Strings = (
      'NAZIV'#9'15'#9'Vrsta opombe'
      'OpombaStr'#9'60'#9'Opomba'
      'DATUM_VNOSA'#9'14'#9'Datum vnosa'
      'VPISNIK'#9'25'#9'Vpisnik'
      'STR_MESTO'#9'25'#9'Str. mesto'
      'PODROCJE'#9'10'#9'Podro'#269'je')
    IniAttributes.Delimiter = ';;'
    TitleColor = clBtnFace
    FixedCols = 0
    ShowHorzScrollBar = True
    Align = alClient
    BorderStyle = bsNone
    DataSource = dsOpomba
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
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
  end
  object pnlGlava: TPanel
    Left = 0
    Top = 0
    Width = 708
    Height = 31
    Align = alTop
    TabOrder = 1
    object Label41: TLabel
      Left = 10
      Top = 8
      Width = 22
      Height = 13
      Caption = 'Gost'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label2: TLabel
      Left = 297
      Top = 8
      Width = 45
      Height = 13
      Caption = 'PZ status'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label3: TLabel
      Left = 525
      Top = 8
      Width = 63
      Height = 13
      Caption = 'Stanje kapljic'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object wwDBEdit2: TwwDBEdit
      Left = 40
      Top = 5
      Width = 64
      Height = 21
      TabStop = False
      DataField = 'CRM_ID'
      DataSource = dsOpomba
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      UnboundDataType = wwDefault
      WantReturns = False
      WordWrap = False
    end
    object wwDBEdit1: TwwDBEdit
      Left = 104
      Top = 5
      Width = 180
      Height = 21
      TabStop = False
      DataField = 'IME_GOSTA'
      DataSource = dsOpomba
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      UnboundDataType = wwDefault
      WantReturns = False
      WordWrap = False
    end
    object wwDBEdit3: TwwDBEdit
      Left = 346
      Top = 5
      Width = 165
      Height = 21
      TabStop = False
      DataField = 'OPIS'
      DataSource = dsOpomba
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 2
      UnboundDataType = wwDefault
      WantReturns = False
      WordWrap = False
    end
    object wwDBEdit4: TwwDBEdit
      Left = 593
      Top = 6
      Width = 90
      Height = 21
      TabStop = False
      DataField = 'STANJE'
      DataSource = dsOpomba
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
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
    Top = 362
    Width = 708
    Height = 19
    Panels = <>
  end
  object pnlButtons: TPanel
    Left = 0
    Top = 332
    Width = 708
    Height = 30
    Align = alBottom
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 3
    object btnCancel: TBitBtn
      Left = 609
      Top = 3
      Width = 95
      Height = 24
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      Kind = bkCancel
    end
    object btnNova: TBitBtn
      Left = 6
      Top = 3
      Width = 95
      Height = 25
      Caption = 'Nova opomba'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      OnClick = btnNovaClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000010000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF0033333333B333
        333B33FF33337F3333F73BB3777BB7777BB3377FFFF77FFFF77333B000000000
        0B3333777777777777333330FFFFFFFF07333337F33333337F333330FFFFFFFF
        07333337F33333337F333330FFFFFFFF07333337F33333337F333330FFFFFFFF
        07333FF7F33333337FFFBBB0FFFFFFFF0BB37777F3333333777F3BB0FFFFFFFF
        0BBB3777F3333FFF77773330FFFF000003333337F333777773333330FFFF0FF0
        33333337F3337F37F3333330FFFF0F0B33333337F3337F77FF333330FFFF003B
        B3333337FFFF77377FF333B000000333BB33337777777F3377FF3BB3333BB333
        3BB33773333773333773B333333B3333333B7333333733333337}
      NumGlyphs = 2
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 227
    Width = 708
    Height = 105
    Align = alBottom
    TabOrder = 4
    object Panel3: TPanel
      Left = 1
      Top = 1
      Width = 706
      Height = 103
      Align = alClient
      BevelOuter = bvNone
      TabOrder = 0
      object DBMemo1: TDBMemo
        Left = 0
        Top = 0
        Width = 498
        Height = 103
        Align = alClient
        DataField = 'OPOMBA'
        DataSource = dsOpomba
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        ScrollBars = ssBoth
        TabOrder = 0
      end
      object Panel5: TPanel
        Left = 498
        Top = 0
        Width = 208
        Height = 103
        Align = alRight
        BevelOuter = bvNone
        TabOrder = 1
        object Label1: TLabel
          Left = 22
          Top = 9
          Width = 157
          Height = 16
          Caption = 'VPIS  NOVE  OPOMBE'
          Color = clBtnFace
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clHighlight
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
        end
        object Label5: TLabel
          Left = 3
          Top = 29
          Width = 71
          Height = 13
          Alignment = taRightJustify
          Caption = 'Vrsta opombe :'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object btnOK: TBitBtn
          Left = 12
          Top = 71
          Width = 75
          Height = 22
          Caption = 'OK'
          TabOrder = 0
          OnClick = btnOKClick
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
          NumGlyphs = 2
        end
        object btnCanc: TBitBtn
          Left = 124
          Top = 71
          Width = 75
          Height = 22
          Caption = 'Cancel'
          TabOrder = 1
          OnClick = btnCancClick
          Glyph.Data = {
            DE010000424DDE01000000000000760000002800000024000000120000000100
            0400000000006801000000000000000000001000000010000000000000000000
            80000080000000808000800000008000800080800000C0C0C000808080000000
            FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
            333333333333333333333333000033338833333333333333333F333333333333
            0000333911833333983333333388F333333F3333000033391118333911833333
            38F38F333F88F33300003339111183911118333338F338F3F8338F3300003333
            911118111118333338F3338F833338F3000033333911111111833333338F3338
            3333F8330000333333911111183333333338F333333F83330000333333311111
            8333333333338F3333383333000033333339111183333333333338F333833333
            00003333339111118333333333333833338F3333000033333911181118333333
            33338333338F333300003333911183911183333333383338F338F33300003333
            9118333911183333338F33838F338F33000033333913333391113333338FF833
            38F338F300003333333333333919333333388333338FFF830000333333333333
            3333333333333333333888330000333333333333333333333333333333333333
            0000}
          NumGlyphs = 2
        end
        object cmbDrzava: TwwDBLookupCombo
          Left = 4
          Top = 45
          Width = 200
          Height = 21
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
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
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select CRM_GOST_OPOMBE.OPOMBA_AI, CRM_GOST_OPOMBE.CRM_ID, GOST.N' +
        'AZIV IME_GOSTA, '
      '       CRMRAZRED.OPIS, GOST.STANJE,  '
      '       CRM_GOST_OPOMBE.VRSTA_OPOMBE,CRM_VRSTA_OPOMBE.NAZIV, '
      '       CRM_GOST_OPOMBE.OPOMBA, '
      '       OSEBJE.NAZIV VPISNIK,  '
      '       CRM_GOST_OPOMBE.DATUM_VNOSA, '
      '       CRM_PODROCJE.PODROCJE, STR_MESTO.NAZIV STR_MESTO'
      
        'from CRM_GOST_OPOMBE, GOST, OSEBJE, STR_MESTO, CRM_PODROCJE, CRM' +
        '_VRSTA_OPOMBE, CRMRAZRED '
      'where CRM_GOST_OPOMBE.OPERATER_ID = OSEBJE.OSEBA_ID'
      '  and CRM_GOST_OPOMBE.CRM_ID = GOST.GOST_ID'
      '  and GOST.NIVO_CLANSTVA = CRMRAZRED.CRM_RAZRED_ID'
      '  and CRM_GOST_OPOMBE.PODROCJE = CRM_PODROCJE.AI'
      '  and CRM_GOST_OPOMBE.VRSTA_OPOMBE = CRM_VRSTA_OPOMBE.ID '
      '  and CRM_GOST_OPOMBE.STR_MESTO_ID = STR_MESTO.STR_MESTO_ID'
      '  and CRM_GOST_OPOMBE.CRM_ID = :GostId'
      'order by ID, CRM_GOST_OPOMBE.DATUM_VNOSA'
      '')
    ValidateWithMask = True
    Left = 278
    Top = 104
    ParamData = <
      item
        DataType = ftFloat
        Name = 'GostId'
        ParamType = ptUnknown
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
    object sqlOpombaOPOMBA: TBlobField
      DisplayWidth = 50
      FieldName = 'OPOMBA'

      Visible = False
      BlobType = ftMemo
      Size = 1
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
    ValidateWithMask = True
    Left = 336
    Top = 106
    ParamData = <
      item
        DataType = ftFloat
        Name = 'GostId'
        ParamType = ptUnknown
        Value = 613004.000000000000000000
      end>
  end
  object sqlVrsta: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select ID,NAZIV from CRM_VRSTA_OPOMBE'
      'order by NAZIV')
    ValidateWithMask = True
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
    ValidateWithMask = True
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
    UpdateOptions.RequestLive = True
    SQL.Strings = (
      'select *'
      'from CRM_GOST_OPOMBE'
      'where CRM_ID = :GostId')
    ValidateWithMask = True
    Left = 588
    Top = 116
    ParamData = <
      item
        DataType = ftFloat
        Name = 'GostId'
        ParamType = ptUnknown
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
  object spOpomba: TwwStoredProc
    ConnectionName = 'DBRECEPC'
    StoredProcName = 'CRM_INSERT_OPOMBA'
    ValidateWithMask = True
    Left = 338
    Top = 156
    ParamData = <
      item
        DataType = ftFloat
        Name = 'CRMID'
        ParamType = ptInput
      end
      item
        DataType = ftFloat
        Name = 'OPERATER'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'DATUM'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = 'OPOMBA'
        ParamType = ptInput
      end
      item
        DataType = ftFloat
        Name = 'STR_MESTO_ID'
        ParamType = ptInput
      end
      item
        DataType = ftFloat
        Name = 'PODROCJE'
        ParamType = ptInput
      end
      item
        DataType = ftFloat
        Name = 'VRSTA_OPOMBE'
        ParamType = ptInput
      end>
  end
end
