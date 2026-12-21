inherited frmTipiProstorov_S: TfrmTipiProstorov_S
  Caption = 'Tipi prostorov'
  ClientWidth = 1178
  OnCreate = FormCreate
  ExplicitWidth = 1190
  ExplicitHeight = 372
  TextHeight = 13
  inherited StatusBar: TStatusBar
    Width = 1178
    ExplicitWidth = 1174
  end
  inherited pnlButtons: TPanel
    Width = 1178
    ExplicitWidth = 1174
    inherited btnOk: TButton
      Left = 1012
      Top = 6
      Anchors = [akRight, akBottom]
      ExplicitLeft = 1012
      ExplicitTop = 6
    end
    inherited btnCancel: TButton
      Left = 1095
      Top = 6
      Anchors = [akRight, akBottom]
      ExplicitLeft = 1095
      ExplicitTop = 6
    end
  end
  object pnlGlava: TPanel
    Left = 0
    Top = 0
    Width = 1178
    Height = 33
    Align = alTop
    Caption = 'Tipi prostorov'
    Color = 12477460
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWhite
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentBackground = False
    ParentFont = False
    TabOrder = 2
    ExplicitWidth = 1174
    object Label1: TLabel
      Left = 496
      Top = 6
      Width = 79
      Height = 13
      Caption = 'Tipi prostorov'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      Visible = False
    end
  end
  object cxGrid2: TcxGrid
    Left = 0
    Top = 33
    Width = 1178
    Height = 247
    Align = alClient
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 3
    ExplicitWidth = 1174
    ExplicitHeight = 246
    object cxGrid2DBTableView1: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      DataController.DataSource = dsTipProstor
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      FilterRow.Visible = True
      FilterRow.ApplyChanges = fracImmediately
      OptionsBehavior.FocusCellOnTab = True
      OptionsBehavior.FocusCellOnCycle = True
      OptionsView.GroupByBox = False
      object cxGrid2DBTableView1VRSTA_PROSTORA: TcxGridDBColumn
        DataBinding.FieldName = 'VRSTA_PROSTORA'
        PropertiesClassName = 'TcxExtLookupComboBoxProperties'
        Properties.DropDownAutoSize = True
        Properties.View = v_VP
        Properties.KeyFieldNames = 'VRSTA_PROSTORA'
        Properties.ListFieldItem = v_VPNAZIV
        Width = 100
      end
      object cxGrid2DBTableView1TIP_PROSTOR_ID: TcxGridDBColumn
        DataBinding.FieldName = 'TIP_PROSTOR_ID'
      end
      object cxGrid2DBTableView1NAZIV: TcxGridDBColumn
        DataBinding.FieldName = 'NAZIV'
      end
      object cxGrid2DBTableView1KATEGORIJA_ID: TcxGridDBColumn
        DataBinding.FieldName = 'KATEGORIJA_ID'
        PropertiesClassName = 'TcxExtLookupComboBoxProperties'
        Properties.DropDownAutoSize = True
        Properties.DropDownWidth = 250
        Properties.View = v_Kat
        Properties.KeyFieldNames = 'KATEGORIJA_ID'
        Properties.ListFieldItem = v_KatNAZIV
        Width = 162
      end
      object cxGrid2DBTableView1ST_LEZISC: TcxGridDBColumn
        DataBinding.FieldName = 'ST_LEZISC'
      end
      object cxGrid2DBTableView1ST_POM_LEZISC: TcxGridDBColumn
        DataBinding.FieldName = 'ST_POM_LEZISC'
      end
      object cxGrid2DBTableView1SORT_ID: TcxGridDBColumn
        DataBinding.FieldName = 'SORT_ID'
      end
      object cxGrid2DBTableView1NAZIV_POTRD: TcxGridDBColumn
        DataBinding.FieldName = 'NAZIV_POTRD'
      end
      object cxGrid2DBTableView1STORITEV_ID_SU: TcxGridDBColumn
        DataBinding.FieldName = 'STORITEV_ID_SU'
      end
      object cxGrid2DBTableView1STORITEV_ID_DPL: TcxGridDBColumn
        DataBinding.FieldName = 'STORITEV_ID_DPL'
      end
      object cxGrid2DBTableView1BLOKADA_CENE_0: TcxGridDBColumn
        DataBinding.FieldName = 'BLOKADA_CENE_0'
        Visible = False
      end
      object cxGrid2DBTableView1M_HOTEL: TcxGridDBColumn
        DataBinding.FieldName = 'M_HOTEL'
        Visible = False
      end
      object cxGrid2DBTableView1POGLED: TcxGridDBColumn
        DataBinding.FieldName = 'POGLED'
        Visible = False
      end
      object cxGrid2DBTableView1M_ACCESS: TcxGridDBColumn
        DataBinding.FieldName = 'M_ACCESS'
        Visible = False
      end
      object cxGrid2DBTableView1SKUPINA_ID: TcxGridDBColumn
        DataBinding.FieldName = 'SKUPINA_ID'
        Visible = False
      end
      object cxGrid2DBTableView1LEGA_ID: TcxGridDBColumn
        DataBinding.FieldName = 'LEGA_ID'
        Visible = False
      end
      object cxGrid2DBTableView1LEGA: TcxGridDBColumn
        DataBinding.FieldName = 'LEGA'
        Visible = False
      end
    end
    object cxGrid2Level1: TcxGridLevel
      GridView = cxGrid2DBTableView1
    end
  end
  object sqlVP: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'select VRSTA_PROSTORA, NAZIV from VRSTA_PROSTORA')
    Left = 1056
    Top = 16
    object sqlVPVRSTA_PROSTORA: TFloatField
      FieldName = 'VRSTA_PROSTORA'
      Origin = 'VRSTA_PROSTORA'
      Required = True
    end
    object sqlVPNAZIV: TStringField
      FieldName = 'NAZIV'
      Origin = 'NAZIV'
      Size = 30
    end
  end
  object dsVP: TDataSource
    DataSet = sqlVP
    Left = 1112
    Top = 16
  end
  object sqlTipProstor: TFDQuery
    OnNewRecord = sqlTipProstorNewRecord
    Connection = dmBazeRos.dbRecepcija
    FetchOptions.AssignedValues = [evItems]
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate, uvUpdateMode]
    UpdateOptions.KeyFields = 'VRSTA_PROSTORA;TIP_PROSTOR_ID'
    SQL.Strings = (
      'select *'
      'from TIP_PROSTOR'
      'order by VRSTA_PROSTORA,TIP_PROSTOR_ID')
    Left = 698
    Top = 12
    object sqlTipProstorVRSTA_PROSTORA: TFloatField
      DisplayLabel = 'Vrsta'
      FieldName = 'VRSTA_PROSTORA'
      Origin = 'VRSTA_PROSTORA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlTipProstorTIP_PROSTOR_ID: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = #352'ifra'
      FieldName = 'TIP_PROSTOR_ID'
      Origin = 'TIP_PROSTOR_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlTipProstorNAZIV: TStringField
      DisplayLabel = 'Naziv'
      FieldName = 'NAZIV'
      Origin = 'NAZIV'
      Required = True
      Size = 30
    end
    object sqlTipProstorKATEGORIJA_ID: TFloatField
      DisplayLabel = 'Kategorija'
      FieldName = 'KATEGORIJA_ID'
      Origin = 'KATEGORIJA_ID'
    end
    object sqlTipProstorST_LEZISC: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = #352't. le'#382'i'#353#269
      FieldName = 'ST_LEZISC'
      Origin = 'ST_LEZISC'
    end
    object sqlTipProstorST_POM_LEZISC: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = #352't. pom. le'#382'i'#353#269
      FieldName = 'ST_POM_LEZISC'
      Origin = 'ST_POM_LEZISC'
    end
    object sqlTipProstorSORT_ID: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Sort'
      FieldName = 'SORT_ID'
      Origin = 'SORT_ID'
    end
    object sqlTipProstorNAZIV_POTRD: TStringField
      DisplayLabel = 'Naziv za potrditev'
      FieldName = 'NAZIV_POTRD'
      Origin = 'NAZIV_POTRD'
      Size = 40
    end
    object sqlTipProstorSTORITEV_ID_SU: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Id - dopla'#269'ilo SU'
      FieldName = 'STORITEV_ID_SU'
      Origin = 'STORITEV_ID_SU'
    end
    object sqlTipProstorSTORITEV_ID_DPL: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Id - dopla'#269'ilo soba'
      FieldName = 'STORITEV_ID_DPL'
      Origin = 'STORITEV_ID_DPL'
    end
    object sqlTipProstorBLOKADA_CENE_0: TFloatField
      FieldName = 'BLOKADA_CENE_0'
      Origin = 'BLOKADA_CENE_0'
      Visible = False
    end
    object sqlTipProstorM_HOTEL: TFloatField
      FieldName = 'M_HOTEL'
      Origin = 'M_HOTEL'
      Visible = False
    end
    object sqlTipProstorPOGLED: TFloatField
      FieldName = 'POGLED'
      Origin = 'POGLED'
      Visible = False
    end
    object sqlTipProstorM_ACCESS: TFloatField
      FieldName = 'M_ACCESS'
      Origin = 'M_ACCESS'
      Visible = False
    end
    object sqlTipProstorSKUPINA_ID: TFloatField
      FieldName = 'SKUPINA_ID'
      Origin = 'SKUPINA_ID'
      Visible = False
    end
    object sqlTipProstorLEGA_ID: TFloatField
      FieldName = 'LEGA_ID'
      Origin = 'LEGA_ID'
      Visible = False
    end
  end
  object dsTipProstor: TDataSource
    DataSet = sqlTipProstor
    Left = 792
    Top = 16
  end
  object Views: TcxGridViewRepository
    Left = 944
    Top = 8
    object v_VP: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      DataController.DataSource = dsVP
      DataController.KeyFieldNames = 'VRSTA_PROSTORA'
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      OptionsCustomize.ColumnFiltering = False
      OptionsCustomize.ColumnGrouping = False
      OptionsData.CancelOnExit = False
      OptionsData.Deleting = False
      OptionsData.DeletingConfirmation = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsSelection.CellSelect = False
      OptionsSelection.InvertSelect = False
      OptionsView.GroupByBox = False
      OptionsView.Header = False
      object v_VPVRSTA_PROSTORA: TcxGridDBColumn
        DataBinding.FieldName = 'VRSTA_PROSTORA'
        Visible = False
      end
      object v_VPNAZIV: TcxGridDBColumn
        DataBinding.FieldName = 'NAZIV'
        Width = 180
      end
    end
    object v_Kat: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      DataController.DataSource = dsKat
      DataController.KeyFieldNames = 'KATEGORIJA_ID'
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      OptionsCustomize.ColumnFiltering = False
      OptionsCustomize.ColumnGrouping = False
      OptionsData.CancelOnExit = False
      OptionsData.Deleting = False
      OptionsData.DeletingConfirmation = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsSelection.CellSelect = False
      OptionsSelection.InvertSelect = False
      OptionsView.GroupByBox = False
      OptionsView.Header = False
      object v_KatNAZIV: TcxGridDBColumn
        DataBinding.FieldName = 'NAZIV'
      end
      object v_KatKATEGORIJA_ID: TcxGridDBColumn
        DataBinding.FieldName = 'KATEGORIJA_ID'
      end
    end
  end
  object sqlKat: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'select KATEGORIJA_ID, NAZIV  from KATEGORIJA')
    Left = 1056
    Top = 72
    object sqlKatKATEGORIJA_ID: TFloatField
      Alignment = taLeftJustify
      FieldName = 'KATEGORIJA_ID'
      Origin = 'KATEGORIJA_ID'
      Required = True
    end
    object sqlKatNAZIV: TStringField
      FieldName = 'NAZIV'
      Origin = 'NAZIV'
      Size = 30
    end
  end
  object dsKat: TDataSource
    DataSet = sqlKat
    Left = 1112
    Top = 72
  end
end
