object dlgStatSobe: TdlgStatSobe
  Left = 437
  Top = 175
  Caption = 'Status sobe'
  ClientHeight = 508
  ClientWidth = 576
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poScreenCenter
  OnCreate = FormCreate
  OnShow = FormShow
  TextHeight = 16
  object pnlGumbi: TPanel
    Left = 0
    Top = 471
    Width = 576
    Height = 37
    Align = alBottom
    BevelOuter = bvNone
    TabOrder = 0
    ExplicitTop = 470
    ExplicitWidth = 572
    DesignSize = (
      576
      37)
    object BitBtn1: TBitBtn
      Left = 410
      Top = 6
      Width = 75
      Height = 25
      Anchors = [akTop, akRight]
      Caption = 'Potrdi'
      ImageIndex = 3
      Images = frmStylesRcp.IkoneRcp
      ModalResult = 1
      NumGlyphs = 2
      TabOrder = 0
      ExplicitLeft = 406
    end
    object BitBtn2: TBitBtn
      Left = 491
      Top = 6
      Width = 75
      Height = 25
      Anchors = [akTop, akRight]
      Caption = 'Prekli'#269'i'
      ImageIndex = 4
      Images = frmStylesRcp.IkoneRcp
      Kind = bkCancel
      NumGlyphs = 2
      TabOrder = 1
      ExplicitLeft = 487
    end
  end
  object pnlGlava: TPanel
    Left = 0
    Top = 0
    Width = 576
    Height = 41
    Align = alTop
    BevelOuter = bvNone
    Caption = 'Podatki o sobi'
    Color = 12477460
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWhite
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentBackground = False
    ParentFont = False
    TabOrder = 1
    ExplicitWidth = 572
  end
  object ScrollBox1: TScrollBox
    Left = 0
    Top = 41
    Width = 576
    Height = 430
    Align = alClient
    AutoSize = True
    TabOrder = 2
    ExplicitWidth = 572
    ExplicitHeight = 429
    object Panel1: TPanel
      Left = 0
      Top = 0
      Width = 572
      Height = 80
      Align = alTop
      BevelOuter = bvNone
      TabOrder = 0
      ExplicitWidth = 568
      object Label1: TLabel
        Left = 18
        Top = 19
        Width = 85
        Height = 16
        Alignment = taRightJustify
        Caption = #352'tevilka sobe:'
        FocusControl = DBEdit1
      end
      object Label3: TLabel
        Left = 63
        Top = 51
        Width = 40
        Height = 16
        Alignment = taRightJustify
        Caption = 'Status:'
      end
      object btnNeuporabna: TSpeedButton
        Left = 293
        Top = 46
        Width = 208
        Height = 27
        Hint = 'Preklop statusa neuporabne sobe'
        AllowAllUp = True
        GroupIndex = 1
        Caption = 'Postavi v neuporabno'
        ImageIndex = 364
        Images = frmStylesRcp.IkoneRcp
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        NumGlyphs = 2
        ParentFont = False
        ParentShowHint = False
        ShowHint = True
        OnClick = btnNeuporabnaClick
      end
      object DBEdit1: TDBEdit
        Left = 109
        Top = 16
        Width = 53
        Height = 24
        DataField = 'PROSTOR_ID'
        DataSource = dsSoba
        ReadOnly = True
        TabOrder = 0
      end
      object DBEdit7: TDBEdit
        Left = 168
        Top = 16
        Width = 401
        Height = 24
        DataField = 'NazivTipaSobe'
        DataSource = dsSoba
        TabOrder = 1
      end
      object cmbStatus: TwwDBComboBox
        Left = 109
        Top = 46
        Width = 167
        Height = 24
        ShowButton = True
        Style = csDropDownList
        MapList = True
        AllowClearKey = False
        DataField = 'STATUS_PROSTOR'
        DataSource = dsSoba
        DropDownCount = 8
        ItemHeight = 0
        Items.Strings = (
          'Prosta'#9'0'
          'Zasedena'#9'1'
          'Neo'#269'i'#353#269'ena'#9'2'
          'Neuporabna'#9'3')
        Sorted = False
        TabOrder = 2
        UnboundDataType = wwDefault
        OnEnter = cmbStatusEnter
        OnExit = cmbStatusExit
      end
    end
    object pnlNeuporabna: TPanel
      Left = 0
      Top = 80
      Width = 572
      Height = 68
      Align = alTop
      BevelOuter = bvNone
      TabOrder = 1
      ExplicitWidth = 568
      object Label2: TLabel
        Left = 189
        Top = 9
        Width = 19
        Height = 16
        Caption = 'do '
        FocusControl = DBEdit2
      end
      object Label7: TLabel
        Left = 48
        Top = 36
        Width = 56
        Height = 16
        Alignment = taRightJustify
        Caption = 'Opomba:'
        FocusControl = DBEdit3
      end
      object Label8: TLabel
        Left = 5
        Top = 9
        Width = 98
        Height = 16
        Alignment = taRightJustify
        Caption = 'Neuporabna od:'
        FocusControl = DBEdit8
      end
      object DBEdit2: TDBEdit
        Left = 212
        Top = 4
        Width = 74
        Height = 24
        AutoSelect = False
        Color = clInfoBk
        DataField = 'DAT_NEUPORAB_DO'
        DataSource = dsSoba
        TabOrder = 1
      end
      object DBEdit3: TDBEdit
        Left = 109
        Top = 34
        Width = 460
        Height = 24
        Color = clInfoBk
        DataField = 'OPOMBA'
        DataSource = dsSoba
        TabOrder = 2
      end
      object DBEdit8: TDBEdit
        Left = 109
        Top = 4
        Width = 74
        Height = 24
        AutoSelect = False
        Color = clInfoBk
        DataField = 'DAT_NEUPORAB_OD'
        DataSource = dsSoba
        TabOrder = 0
      end
    end
    object Panel3: TPanel
      Left = 0
      Top = 333
      Width = 572
      Height = 93
      Align = alBottom
      BevelOuter = bvNone
      TabOrder = 2
      ExplicitTop = 332
      ExplicitWidth = 568
      object Label4: TLabel
        Left = 36
        Top = 7
        Width = 70
        Height = 16
        Alignment = taRightJustify
        Caption = 'Nadstropje:'
        FocusControl = DBEdit4
      end
      object Label5: TLabel
        Left = 44
        Top = 37
        Width = 61
        Height = 16
        Alignment = taRightJustify
        Caption = 'Opis lege:'
        FocusControl = DBEdit5
      end
      object Label6: TLabel
        Left = 54
        Top = 66
        Width = 52
        Height = 16
        Alignment = taRightJustify
        Caption = 'Oprema:'
        FocusControl = DBEdit6
      end
      object DBEdit4: TDBEdit
        Left = 111
        Top = 4
        Width = 50
        Height = 24
        DataField = 'NADSTROPJE'
        DataSource = dsSoba
        TabOrder = 0
      end
      object DBEdit5: TDBEdit
        Left = 111
        Top = 34
        Width = 390
        Height = 24
        DataField = 'OPIS_LEGE'
        DataSource = dsSoba
        TabOrder = 1
      end
      object DBEdit6: TDBEdit
        Left = 111
        Top = 64
        Width = 390
        Height = 24
        DataField = 'OPREMA'
        DataSource = dsSoba
        TabOrder = 2
      end
    end
    object pnlNeuporabnaTbl: TPanel
      Left = 0
      Top = 148
      Width = 572
      Height = 183
      Align = alTop
      BevelOuter = bvNone
      TabOrder = 3
      ExplicitWidth = 568
      object Panel2: TPanel
        Left = 0
        Top = 0
        Width = 572
        Height = 35
        Align = alTop
        TabOrder = 0
        ExplicitWidth = 568
        object Label9: TLabel
          Left = 7
          Top = 9
          Width = 123
          Height = 16
          Alignment = taRightJustify
          Caption = 'Neuporabnost sobe:'
          FocusControl = DBEdit3
        end
        object btStanAdd: TcxButton
          Left = 135
          Top = 6
          Width = 81
          Height = 25
          Caption = 'Dodaj'
          OptionsImage.ImageIndex = 0
          OptionsImage.Images = frmStylesRcp.IkoneRcp
          TabOrder = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          OnClick = btStanAddClick
        end
        object btDelete: TcxButton
          Left = 222
          Top = 6
          Width = 81
          Height = 25
          Caption = 'Bri'#353'i'
          OptionsImage.ImageIndex = 10
          OptionsImage.Images = frmStylesRcp.IkoneRcp
          TabOrder = 1
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          OnClick = btDeleteClick
        end
      end
      object grdProstoriStanje: TcxGrid
        Left = 0
        Top = 35
        Width = 572
        Height = 148
        Align = alClient
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        TabOrder = 1
        OnExit = grdProstoriStanjeExit
        ExplicitWidth = 568
        object grdProstoriStanje_tv: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          ScrollbarAnnotations.CustomAnnotations = <>
          OnFocusedRecordChanged = grdProstoriStanje_tvFocusedRecordChanged
          DataController.DataSource = dsProstorStanje
          DataController.KeyFieldNames = 'PROSTOR_STANJE_AI'
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          OptionsData.Deleting = False
          OptionsData.DeletingConfirmation = False
          OptionsData.Inserting = False
          OptionsView.GroupByBox = False
          OptionsView.Indicator = True
          Styles.Inactive = frmStylesRcp.styleCxGridSelection
          object grdProstoriStanje_tvPROSTOR_STANJE_AI: TcxGridDBColumn
            DataBinding.FieldName = 'PROSTOR_STANJE_AI'
            Visible = False
          end
          object grdProstoriStanje_tvOBRAT_ID: TcxGridDBColumn
            DataBinding.FieldName = 'OBRAT_ID'
            Visible = False
          end
          object grdProstoriStanje_tvVRSTA_PROSTORA: TcxGridDBColumn
            DataBinding.FieldName = 'VRSTA_PROSTORA'
            Visible = False
          end
          object grdProstoriStanje_tvPROSTOR_ID: TcxGridDBColumn
            DataBinding.FieldName = 'PROSTOR_ID'
            Visible = False
          end
          object grdProstoriStanje_tvSTATUS: TcxGridDBColumn
            DataBinding.FieldName = 'STATUS'
            Visible = False
          end
          object grdProstoriStanje_tvDATUM_OD: TcxGridDBColumn
            Caption = 'Od datuma'
            DataBinding.FieldName = 'DATUM_OD'
            Width = 90
          end
          object grdProstoriStanje_tvDATUM_DO: TcxGridDBColumn
            Caption = 'Do datuma'
            DataBinding.FieldName = 'DATUM_DO'
            Width = 90
          end
          object grdProstoriStanje_tvRAZLOG: TcxGridDBColumn
            Caption = 'Razlog'
            DataBinding.FieldName = 'RAZLOG'
            Width = 241
          end
          object grdProstoriStanje_tvOSEBA_ID: TcxGridDBColumn
            DataBinding.FieldName = 'OSEBA_ID'
            Visible = False
          end
          object grdProstoriStanje_tvOSEBA_NAZIV: TcxGridDBColumn
            Caption = 'Vnesel/spremenil'
            DataBinding.FieldName = 'OSEBA_NAZIV'
            Width = 119
          end
        end
        object grdProstoriStanje_lv: TcxGridLevel
          GridView = grdProstoriStanje_tv
        end
      end
    end
  end
  object sqlSoba: TFDQuery
    OnCalcFields = sqlSobaCalcFields
    Connection = dmBazeRos.dbRecepcija
    UpdateOptions.KeyFields = 'OBRAT_ID;VRSTA_PROSTORA;PROSTOR_ID'
    SQL.Strings = (
      'select * from PROSTOR'
      'where VRSTA_PROSTORA<=1 and'
      '      OBRAT_ID=:Obr and'
      '      PROSTOR_ID=:Soba')
    Left = 302
    Top = 8
    ParamData = <
      item
        Name = 'Obr'
        DataType = ftInteger
        ParamType = ptInput
        Value = 2101011
      end
      item
        Name = 'Soba'
        DataType = ftInteger
        ParamType = ptInput
        Value = 101
      end>
    object sqlSobaOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
    end
    object sqlSobaVRSTA_PROSTORA: TFloatField
      FieldName = 'VRSTA_PROSTORA'
    end
    object sqlSobaPROSTOR_ID: TFloatField
      Alignment = taLeftJustify
      FieldName = 'PROSTOR_ID'
    end
    object sqlSobaTIP_PROSTOR_ID: TFloatField
      FieldName = 'TIP_PROSTOR_ID'
    end
    object sqlSobaSTATUS_PROSTOR: TFloatField
      FieldName = 'STATUS_PROSTOR'
    end
    object sqlSobaNADSTROPJE: TFloatField
      Alignment = taLeftJustify
      FieldName = 'NADSTROPJE'
      ReadOnly = True
    end
    object sqlSobaOPIS_LEGE: TStringField
      FieldName = 'OPIS_LEGE'
      ReadOnly = True
      Size = 30
    end
    object sqlSobaOPREMA: TStringField
      FieldName = 'OPREMA'
      ReadOnly = True
      Size = 30
    end
    object sqlSobaBIVANJE: TFloatField
      FieldName = 'BIVANJE'
    end
    object sqlSobaTEL: TFloatField
      FieldName = 'TEL'
    end
    object sqlSobaKAPACITETA: TFloatField
      FieldName = 'KAPACITETA'
    end
    object sqlSobaNazivTipaSobe: TStringField
      FieldKind = fkCalculated
      FieldName = 'NazivTipaSobe'
      Calculated = True
    end
    object sqlSobaDAT_NEUPORAB_OD: TDateTimeField
      FieldName = 'DAT_NEUPORAB_OD'
      EditMask = '!90/90/0000;1;_'
    end
    object sqlSobaDAT_NEUPORAB_DO: TDateTimeField
      FieldName = 'DAT_NEUPORAB_DO'
      EditMask = '!90/90/0000;1;_'
    end
    object sqlSobaRAJON: TStringField
      FieldName = 'RAJON'
      Size = 5
    end
    object sqlSobaOPOMBA: TStringField
      FieldName = 'OPOMBA'
      Size = 100
    end
    object sqlSobaSTATUS_Z: TFloatField
      FieldName = 'STATUS_Z'
    end
    object sqlSobaSTATUS_N: TFloatField
      FieldName = 'STATUS_N'
    end
    object sqlSobaOSEBA_ID: TFloatField
      FieldName = 'OSEBA_ID'
      Origin = 'OSEBA_ID'
    end
  end
  object dsSoba: TwwDataSource
    DataSet = sqlSoba
    Left = 376
    Top = 13
  end
  object sqlProstoriStanje: TFDQuery
    BeforePost = sqlProstoriStanjeBeforePost
    AfterPost = sqlProstoriStanjeAfterPost
    CachedUpdates = True
    Connection = dmBazeRos.dbRecepcija
    UpdateOptions.KeyFields = 'PROSTOR_STANJE_AI'
    SQL.Strings = (
      'SELECT A.*, OS.NAZIV AS OSEBA_NAZIV'
      'FROM ( '
      
        'SELECT PS.PROSTOR_STANJE_AI, PS.OBRAT_ID, PS.VRSTA_PROSTORA, PS.' +
        'PROSTOR_ID, PS.STATUS, PS.DATUM_OD, PS.DATUM_DO, PS.RAZLOG, PS.O' +
        'SEBA_ID'
      'FROM PROSTOR_STANJE PS'
      
        'WHERE PS.OBRAT_ID = :OBRAT_ID AND PS.VRSTA_PROSTORA = :VRSTA_PRO' +
        'STORA AND PS.PROSTOR_ID = :PROSTOR_ID AND PS.STATUS = :STATUS AN' +
        'D PS.DATUM_DO >= :PRIKAZ_OD_DATUMA'
      ') A'
      'LEFT JOIN OSEBJE OS ON OS.OSEBA_ID = A.OSEBA_ID'
      'ORDER BY OBRAT_ID, VRSTA_PROSTORA, PROSTOR_ID, DATUM_OD')
    Left = 222
    Top = 296
    ParamData = <
      item
        Name = 'OBRAT_ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'VRSTA_PROSTORA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PROSTOR_ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'STATUS'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PRIKAZ_OD_DATUMA'
        DataType = ftDate
        ParamType = ptInput
        Value = Null
      end>
    object sqlProstoriStanjePROSTOR_STANJE_AI: TFloatField
      FieldName = 'PROSTOR_STANJE_AI'
      Origin = 'PROSTOR_STANJE_AI'
      Required = True
    end
    object sqlProstoriStanjeOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
      Origin = 'OBRAT_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlProstoriStanjeVRSTA_PROSTORA: TFloatField
      FieldName = 'VRSTA_PROSTORA'
      Origin = 'VRSTA_PROSTORA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlProstoriStanjePROSTOR_ID: TFloatField
      FieldName = 'PROSTOR_ID'
      Origin = 'PROSTOR_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlProstoriStanjeSTATUS: TFloatField
      FieldName = 'STATUS'
      Origin = 'STATUS'
      Required = True
    end
    object sqlProstoriStanjeDATUM_OD: TDateTimeField
      FieldName = 'DATUM_OD'
      Origin = 'DATUM_OD'
      OnChange = sqlProstoriStanjeDATUM_ODChange
    end
    object sqlProstoriStanjeDATUM_DO: TDateTimeField
      FieldName = 'DATUM_DO'
      Origin = 'DATUM_DO'
    end
    object sqlProstoriStanjeRAZLOG: TStringField
      FieldName = 'RAZLOG'
      Origin = 'RAZLOG'
      Size = 250
    end
    object sqlProstoriStanjeOSEBA_ID: TFloatField
      FieldName = 'OSEBA_ID'
      Origin = 'OSEBA_ID'
    end
    object sqlProstoriStanjeOSEBA_NAZIV: TStringField
      FieldName = 'OSEBA_NAZIV'
      Origin = 'OSEBA_NAZIV'
      ProviderFlags = []
      Size = 50
    end
  end
  object dsProstorStanje: TDataSource
    DataSet = sqlProstoriStanje
    Left = 318
    Top = 296
  end
  object sqlProstoriStanjeNextAi: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'SELECT PROSTOR_STANJE_AI_SEQ.NEXTVAL FROM DUAL')
    Left = 430
    Top = 300
  end
end
