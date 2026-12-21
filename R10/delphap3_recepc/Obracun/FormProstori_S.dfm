inherited frmProstori_S: TfrmProstori_S
  Caption = 'Prostori'
  ClientHeight = 607
  ClientWidth = 1208
  OnCreate = FormCreate
  TextHeight = 13
  inherited StatusBar: TStatusBar
    Top = 588
    Width = 1208
  end
  inherited pnlButtons: TPanel
    Top = 553
    Width = 1208
    inherited btnOk: TButton
      Left = 1038
      Top = 6
      Anchors = [akRight, akBottom]
      ImageMargins.Left = 3
    end
    inherited btnCancel: TButton
      Left = 1121
      Top = 6
      Anchors = [akRight, akBottom]
      ImageMargins.Left = 3
    end
  end
  object pnlGlava: TPanel
    Left = 0
    Top = 0
    Width = 1208
    Height = 37
    Align = alTop
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    object Label5: TLabel
      Left = 178
      Top = 11
      Width = 37
      Height = 16
      Caption = 'Obrat:'
    end
    object cbObrat: TComboBox
      Left = 221
      Top = 7
      Width = 297
      Height = 24
      Style = csDropDownList
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      OnChange = cbObratChange
    end
    object btDodaj: TButton
      Left = 8
      Top = 6
      Width = 75
      Height = 25
      Caption = 'Dodaj'
      ImageIndex = 0
      ImageMargins.Left = 3
      Images = frmStylesRcp.IkoneRcp
      TabOrder = 1
      OnClick = btDodajClick
    end
    object btBrisi: TButton
      Left = 89
      Top = 6
      Width = 75
      Height = 25
      Caption = 'Bri'#353'i'
      ImageIndex = 10
      ImageMargins.Left = 3
      Images = frmStylesRcp.IkoneRcp
      TabOrder = 2
      OnClick = btBrisiClick
    end
  end
  object grdProstori: TcxGrid
    Left = 0
    Top = 37
    Width = 1208
    Height = 516
    Align = alClient
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 3
    object grdProstori_tv: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      DataController.DataSource = dsProstori
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      FilterRow.Visible = True
      FilterRow.ApplyChanges = fracImmediately
      OptionsBehavior.FocusCellOnTab = True
      OptionsBehavior.FocusCellOnCycle = True
      OptionsView.GroupByBox = False
      object grdProstori_tvOBRAT_ID: TcxGridDBColumn
        DataBinding.FieldName = 'OBRAT_ID'
        Visible = False
      end
      object grdProstori_tvVRSTA_PROSTORA: TcxGridDBColumn
        DataBinding.FieldName = 'VRSTA_PROSTORA'
        PropertiesClassName = 'TcxExtLookupComboBoxProperties'
        Properties.DropDownAutoSize = True
        Properties.View = v_VP
        Properties.KeyFieldNames = 'VRSTA_PROSTORA'
        Properties.ListFieldItem = v_VPNAZIV
        Width = 100
      end
      object grdProstori_tvPROSTOR_ID: TcxGridDBColumn
        DataBinding.FieldName = 'PROSTOR_ID'
      end
      object grdProstori_tvTIP_PROSTOR_ID: TcxGridDBColumn
        DataBinding.FieldName = 'TIP_PROSTOR_ID'
        PropertiesClassName = 'TcxExtLookupComboBoxProperties'
        Properties.DropDownAutoSize = True
        Properties.DropDownWidth = 300
        Properties.View = v_TP
        Properties.KeyFieldNames = 'TIP_PROSTOR_ID'
        Properties.ListFieldItem = v_TPNAZIV
        Width = 220
      end
      object grdProstori_tvOZNAKA: TcxGridDBColumn
        DataBinding.FieldName = 'OZNAKA'
        Width = 90
      end
      object grdProstori_tvSTATUS_PROSTOR: TcxGridDBColumn
        DataBinding.FieldName = 'STATUS_PROSTOR'
      end
      object grdProstori_tvNADSTROPJE: TcxGridDBColumn
        DataBinding.FieldName = 'NADSTROPJE'
      end
      object grdProstori_tvRAJON: TcxGridDBColumn
        DataBinding.FieldName = 'RAJON'
        Width = 40
      end
      object grdProstori_tvOPIS_LEGE: TcxGridDBColumn
        DataBinding.FieldName = 'OPIS_LEGE'
      end
      object grdProstori_tvOPREMA: TcxGridDBColumn
        DataBinding.FieldName = 'OPREMA'
      end
      object grdProstori_tvTEL: TcxGridDBColumn
        DataBinding.FieldName = 'TEL'
      end
      object grdProstori_tvSTATUS_Z: TcxGridDBColumn
        DataBinding.FieldName = 'STATUS_Z'
        Visible = False
      end
      object grdProstori_tvSTATUS_N: TcxGridDBColumn
        DataBinding.FieldName = 'STATUS_N'
        Visible = False
      end
      object grdProstori_tvDAT_NEUPORAB_OD: TcxGridDBColumn
        DataBinding.FieldName = 'DAT_NEUPORAB_OD'
        Visible = False
      end
      object grdProstori_tvDAT_NEUPORAB_DO: TcxGridDBColumn
        DataBinding.FieldName = 'DAT_NEUPORAB_DO'
        Visible = False
      end
      object grdProstori_tvOPOMBA: TcxGridDBColumn
        DataBinding.FieldName = 'OPOMBA'
        Width = 200
      end
      object grdProstori_tvIDNO_AJPES: TcxGridDBColumn
        DataBinding.FieldName = 'IDNO_AJPES'
      end
      object grdProstori_tvPAY_TV: TcxGridDBColumn
        DataBinding.FieldName = 'PAY_TV'
      end
      object grdProstori_tvBIVANJE: TcxGridDBColumn
        DataBinding.FieldName = 'BIVANJE'
      end
      object grdProstori_tvOBRACUN_SOBE: TcxGridDBColumn
        DataBinding.FieldName = 'OBRACUN_SOBE'
        Width = 90
      end
      object grdProstori_tvKAPACITETA: TcxGridDBColumn
        DataBinding.FieldName = 'KAPACITETA'
        Visible = False
      end
      object grdProstori_tvSISTEM: TcxGridDBColumn
        DataBinding.FieldName = 'SISTEM'
        Visible = False
      end
      object grdProstori_tvM_ACCESS: TcxGridDBColumn
        DataBinding.FieldName = 'M_ACCESS'
        Visible = False
      end
      object grdProstori_tvVEZANA: TcxGridDBColumn
        DataBinding.FieldName = 'VEZANA'
        PropertiesClassName = 'TcxExtLookupComboBoxProperties'
        Properties.View = v_Vezana
        Properties.KeyFieldNames = 'memVezanaID'
        Properties.ListFieldItem = v_VezanamemVezanaNaziv
      end
      object grdProstori_tvOZNAKA_KLJUC: TcxGridDBColumn
        DataBinding.FieldName = 'OZNAKA_KLJUC'
        Visible = False
      end
      object grdProstori_tvOPOMBA_RK: TcxGridDBColumn
        DataBinding.FieldName = 'OPOMBA_RK'
        Visible = False
      end
      object grdProstori_tvOZNAKA_PLAHTA: TcxGridDBColumn
        DataBinding.FieldName = 'OZNAKA_PLAHTA'
        Width = 150
      end
    end
    object grdProstori_lv: TcxGridLevel
      GridView = grdProstori_tv
    end
  end
  object sqlProstori: TFDQuery
    BeforeEdit = sqlProstoriBeforeEdit
    BeforePost = sqlProstoriBeforePost
    AfterPost = sqlProstoriAfterPost
    OnNewRecord = sqlProstoriNewRecord
    Connection = dmBazeRos.dbRecepcija
    FetchOptions.AssignedValues = [evItems]
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate, uvUpdateMode]
    UpdateOptions.KeyFields = 'OBRAT_ID;VRSTA_PROSTORA;PROSTOR_ID'
    SQL.Strings = (
      'select *'
      'from PROSTOR'
      'where OBRAT_ID = :Obrat'
      'order by VRSTA_PROSTORA,PROSTOR_ID')
    Left = 114
    Top = 116
    ParamData = <
      item
        Name = 'OBRAT'
        DataType = ftInteger
        ParamType = ptInput
        Value = 111001
      end>
    object sqlProstoriOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
      Origin = 'OBRAT_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Visible = False
    end
    object sqlProstoriVRSTA_PROSTORA: TFloatField
      DisplayLabel = 'Vrsta'
      FieldName = 'VRSTA_PROSTORA'
      Origin = 'VRSTA_PROSTORA'
      Required = True
    end
    object sqlProstoriPROSTOR_ID: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = #352'tevilka'
      FieldName = 'PROSTOR_ID'
      Origin = 'PROSTOR_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlProstoriOZNAKA: TStringField
      DisplayLabel = 'Oznaka'
      FieldName = 'OZNAKA'
      Origin = 'OZNAKA'
    end
    object sqlProstoriTIP_PROSTOR_ID: TFloatField
      DisplayLabel = 'Tip prostora'
      FieldName = 'TIP_PROSTOR_ID'
      Origin = 'TIP_PROSTOR_ID'
      Required = True
    end
    object sqlProstoriSTATUS_PROSTOR: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Status'
      FieldName = 'STATUS_PROSTOR'
      Origin = 'STATUS_PROSTOR'
    end
    object sqlProstoriNADSTROPJE: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Nadstropje'
      FieldName = 'NADSTROPJE'
      Origin = 'NADSTROPJE'
    end
    object sqlProstoriRAJON: TStringField
      DisplayLabel = 'Rajon'
      FieldName = 'RAJON'
      Origin = 'RAJON'
      Size = 5
    end
    object sqlProstoriOPIS_LEGE: TStringField
      DisplayLabel = 'Opis lege'
      FieldName = 'OPIS_LEGE'
      Origin = 'OPIS_LEGE'
      Size = 30
    end
    object sqlProstoriOPREMA: TStringField
      DisplayLabel = 'Oprema'
      FieldName = 'OPREMA'
      Origin = 'OPREMA'
      Size = 30
    end
    object sqlProstoriOPOMBA: TStringField
      DisplayLabel = 'Opomba'
      FieldName = 'OPOMBA'
      Origin = 'OPOMBA'
      Size = 100
    end
    object sqlProstoriIDNO_AJPES: TFloatField
      DisplayLabel = 'IdNo Ajpes'
      FieldName = 'IDNO_AJPES'
      Origin = 'IDNO_AJPES'
    end
    object sqlProstoriTEL: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Telefon'
      FieldName = 'TEL'
      Origin = 'TEL'
    end
    object sqlProstoriPAY_TV: TFloatField
      FieldName = 'PAY_TV'
      Origin = 'PAY_TV'
    end
    object sqlProstoriSTATUS_Z: TFloatField
      FieldName = 'STATUS_Z'
      Origin = 'STATUS_Z'
      Visible = False
    end
    object sqlProstoriSTATUS_N: TFloatField
      DisplayLabel = 'Neuporabna'
      FieldName = 'STATUS_N'
      Origin = 'STATUS_N'
      Visible = False
    end
    object sqlProstoriDAT_NEUPORAB_OD: TDateTimeField
      DisplayLabel = 'Neuporabna od'
      FieldName = 'DAT_NEUPORAB_OD'
      Origin = 'DAT_NEUPORAB_OD'
      Visible = False
    end
    object sqlProstoriDAT_NEUPORAB_DO: TDateTimeField
      DisplayLabel = 'Neuporabna do'
      FieldName = 'DAT_NEUPORAB_DO'
      Origin = 'DAT_NEUPORAB_DO'
      Visible = False
    end
    object sqlProstoriBIVANJE: TFloatField
      DisplayLabel = #352'if. bivanje'
      FieldName = 'BIVANJE'
      Origin = 'BIVANJE'
    end
    object sqlProstoriOBRACUN_SOBE: TStringField
      DisplayLabel = 'Obra'#269'un sobe'
      FieldName = 'OBRACUN_SOBE'
      Origin = 'OBRACUN_SOBE'
      Size = 1
    end
    object sqlProstoriKAPACITETA: TFloatField
      DisplayLabel = 'Kapaciteta'
      FieldName = 'KAPACITETA'
      Origin = 'KAPACITETA'
      Visible = False
    end
    object sqlProstoriSISTEM: TFloatField
      FieldName = 'SISTEM'
      Origin = 'SISTEM'
      Visible = False
    end
    object sqlProstoriM_ACCESS: TFloatField
      FieldName = 'M_ACCESS'
      Origin = 'M_ACCESS'
      Visible = False
    end
    object sqlProstoriVEZANA: TFloatField
      DisplayLabel = 'Vezana'
      FieldName = 'VEZANA'
      Origin = 'VEZANA'
    end
    object sqlProstoriOZNAKA_KLJUC: TStringField
      FieldName = 'OZNAKA_KLJUC'
      Origin = 'OZNAKA_KLJUC'
      Visible = False
      Size = 40
    end
    object sqlProstoriOPOMBA_RK: TStringField
      DisplayLabel = 'Opomba RK'
      FieldName = 'OPOMBA_RK'
      Origin = 'OPOMBA_RK'
      Visible = False
      Size = 30
    end
    object sqlProstoriOZNAKA_PLAHTA: TStringField
      DisplayLabel = 'Oznaka za plahto'
      FieldName = 'OZNAKA_PLAHTA'
      Origin = 'OZNAKA_PLAHTA'
      Visible = False
      Size = 50
    end
  end
  object dsProstori: TDataSource
    DataSet = sqlProstori
    Left = 112
    Top = 184
  end
  object dsVP: TDataSource
    DataSet = sqlVP
    Left = 240
    Top = 192
  end
  object sqlVP: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'select VRSTA_PROSTORA, NAZIV from VRSTA_PROSTORA')
    Left = 240
    Top = 120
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
  object Views: TcxGridViewRepository
    Left = 112
    Top = 264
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
    object v_TP: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      DataController.DataSource = dsTP
      DataController.KeyFieldNames = 'TIP_PROSTOR_ID'
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      OptionsData.CancelOnExit = False
      OptionsData.Deleting = False
      OptionsData.DeletingConfirmation = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsSelection.CellSelect = False
      OptionsSelection.InvertSelect = False
      OptionsView.GroupByBox = False
      OptionsView.Header = False
      object v_TPVRSTA_PROSTORA: TcxGridDBColumn
        DataBinding.FieldName = 'VRSTA_PROSTORA'
        Visible = False
      end
      object v_TPNAZIV: TcxGridDBColumn
        DataBinding.FieldName = 'NAZIV'
        Width = 180
      end
      object v_TPTIP_PROSTOR_ID: TcxGridDBColumn
        DataBinding.FieldName = 'TIP_PROSTOR_ID'
        Width = 50
      end
      object v_TPVRSTA: TcxGridDBColumn
        DataBinding.FieldName = 'VRSTA'
        Width = 70
      end
    end
    object v_Vezana: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      DataController.DataSource = dsVezana
      DataController.KeyFieldNames = 'memVezanaID'
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      OptionsView.ScrollBars = ssNone
      OptionsView.ColumnAutoWidth = True
      OptionsView.GroupByBox = False
      OptionsView.Header = False
      object v_VezanamemVezanaID: TcxGridDBColumn
        DataBinding.FieldName = 'memVezanaID'
        Visible = False
      end
      object v_VezanamemVezanaNaziv: TcxGridDBColumn
        DataBinding.FieldName = 'memVezanaNaziv'
      end
    end
  end
  object sqlTP: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'select TP.VRSTA_PROSTORA,'
      '       VP.NAZIV VRSTA, '
      '       TP.TIP_PROSTOR_ID, TP.NAZIV '
      'from TIP_PROSTOR TP '
      
        '     inner join VRSTA_PROSTORA VP on VP.VRSTA_PROSTORA = TP.VRST' +
        'A_PROSTORA')
    Left = 320
    Top = 120
    object sqlTPVRSTA_PROSTORA: TFloatField
      FieldName = 'VRSTA_PROSTORA'
      Origin = 'VRSTA_PROSTORA'
      Required = True
    end
    object sqlTPTIP_PROSTOR_ID: TFloatField
      Alignment = taLeftJustify
      FieldName = 'TIP_PROSTOR_ID'
      Origin = 'TIP_PROSTOR_ID'
      Required = True
    end
    object sqlTPNAZIV: TStringField
      FieldName = 'NAZIV'
      Origin = 'NAZIV'
      Required = True
      Size = 30
    end
    object sqlTPVRSTA: TStringField
      FieldName = 'VRSTA'
      Origin = 'VRSTA'
      Size = 30
    end
  end
  object dsTP: TDataSource
    DataSet = sqlTP
    Left = 320
    Top = 192
  end
  object sqlInvr_update: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    Left = 456
    Top = 120
  end
  object sqlUpdate_soba: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    FetchOptions.AssignedValues = [evItems]
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.KeyFields = 'KLJUCNO_POLJE'
    SQL.Strings = (
      'select KLJUCNO_POLJE,OBRAT_ID,TIP_PROSTOR_ID,PROSTOR_ID,DATUM,'
      '       KAPACITETA,KAPACITETA_L,'
      '       ZASEDENO,ZASEDENO_M,ZASEDENO_Z,'
      '       REZERVIRANO,REZERVIRANO_M,REZERVIRANO_Z,'
      '       POTRJENO,POTRJENO_M,POTRJENO_Z'
      'from INVERTI'
      'where OBRAT_ID = :Obrat and'
      '      TIP_PROSTOR_ID = :Tip and'
      '      PROSTOR_ID = :Soba and'
      '      DATUM >= :Datum')
    Left = 576
    Top = 120
    ParamData = <
      item
        Name = 'OBRAT'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'TIP'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'SOBA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DATUM'
        DataType = ftDate
        ParamType = ptInput
      end>
    object sqlUpdate_sobaKLJUCNO_POLJE: TFloatField
      FieldName = 'KLJUCNO_POLJE'
      Origin = 'KLJUCNO_POLJE'
      Required = True
    end
    object sqlUpdate_sobaOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
      Origin = 'OBRAT_ID'
      Required = True
    end
    object sqlUpdate_sobaTIP_PROSTOR_ID: TFloatField
      FieldName = 'TIP_PROSTOR_ID'
      Origin = 'TIP_PROSTOR_ID'
      Required = True
    end
    object sqlUpdate_sobaPROSTOR_ID: TFloatField
      FieldName = 'PROSTOR_ID'
      Origin = 'PROSTOR_ID'
      Required = True
    end
    object sqlUpdate_sobaDATUM: TDateTimeField
      FieldName = 'DATUM'
      Origin = 'DATUM'
      Required = True
    end
    object sqlUpdate_sobaKAPACITETA: TFloatField
      FieldName = 'KAPACITETA'
      Origin = 'KAPACITETA'
    end
    object sqlUpdate_sobaZASEDENO: TFloatField
      FieldName = 'ZASEDENO'
      Origin = 'ZASEDENO'
    end
    object sqlUpdate_sobaKAPACITETA_L: TFloatField
      FieldName = 'KAPACITETA_L'
      Origin = 'KAPACITETA_L'
    end
    object sqlUpdate_sobaZASEDENO_M: TFloatField
      FieldName = 'ZASEDENO_M'
      Origin = 'ZASEDENO_M'
    end
    object sqlUpdate_sobaZASEDENO_Z: TFloatField
      FieldName = 'ZASEDENO_Z'
      Origin = 'ZASEDENO_Z'
    end
    object sqlUpdate_sobaREZERVIRANO: TFloatField
      FieldName = 'REZERVIRANO'
      Origin = 'REZERVIRANO'
    end
    object sqlUpdate_sobaREZERVIRANO_M: TFloatField
      FieldName = 'REZERVIRANO_M'
      Origin = 'REZERVIRANO_M'
    end
    object sqlUpdate_sobaREZERVIRANO_Z: TFloatField
      FieldName = 'REZERVIRANO_Z'
      Origin = 'REZERVIRANO_Z'
    end
    object sqlUpdate_sobaPOTRJENO: TFloatField
      FieldName = 'POTRJENO'
      Origin = 'POTRJENO'
    end
    object sqlUpdate_sobaPOTRJENO_M: TFloatField
      FieldName = 'POTRJENO_M'
      Origin = 'POTRJENO_M'
    end
    object sqlUpdate_sobaPOTRJENO_Z: TFloatField
      FieldName = 'POTRJENO_Z'
      Origin = 'POTRJENO_Z'
    end
  end
  object sqlInvr_insert: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'insert into INVERTI'
      '  (KLJUCNO_POLJE,OBRAT_ID,TIP_PROSTOR_ID,PROSTOR_ID,DATUM,'
      '   KAPACITETA,ZASEDENO,KAPACITETA_L,ZASEDENO_M,ZASEDENO_Z,'
      '   REZERVIRANO,REZERVIRANO_M,REZERVIRANO_Z,'
      '   POTRJENO,POTRJENO_M,POTRJENO_Z)'
      'values'
      
        '  (round(:KLJUCNO_POLJE,0),:OBRAT_ID,:TIP_PROSTOR_ID,:PROSTOR_ID' +
        ',:DATUM,'
      '   :KAPACITETA,0,:KAPACITETA_L,0,0,0,0,0,0,0,0)')
    Left = 696
    Top = 120
    ParamData = <
      item
        Name = 'KLJUCNO_POLJE'
        ParamType = ptInput
      end
      item
        Name = 'OBRAT_ID'
        ParamType = ptInput
      end
      item
        Name = 'TIP_PROSTOR_ID'
        ParamType = ptInput
      end
      item
        Name = 'PROSTOR_ID'
        ParamType = ptInput
      end
      item
        Name = 'DATUM'
        ParamType = ptInput
      end
      item
        Name = 'KAPACITETA'
        ParamType = ptInput
      end
      item
        Name = 'KAPACITETA_L'
        ParamType = ptInput
      end>
  end
  object sqlWork: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      '')
    Left = 808
    Top = 120
  end
  object memVezana: TFDMemTable
    Active = True
    FieldDefs = <
      item
        Name = 'memVezanaID'
        DataType = ftInteger
      end
      item
        Name = 'memVezanaNaziv'
        DataType = ftString
        Size = 20
      end>
    IndexDefs = <>
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvPersistent, rvSilentMode]
    ResourceOptions.Persistent = True
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    StoreDefs = True
    Left = 112
    Top = 344
    Content = {
      4144425310000000A7010000FF00010001FF02FF030400120000006D0065006D
      00560065007A0061006E0061000500120000006D0065006D00560065007A0061
      006E006100060000000000070000080032000000090000FF0AFF0B0400160000
      006D0065006D00560065007A0061006E006100490044000500160000006D0065
      006D00560065007A0061006E006100490044000C00010000000E000D000F0001
      1000011100011200011300011400011500160000006D0065006D00560065007A
      0061006E00610049004400FEFF0B04001C0000006D0065006D00560065007A00
      61006E0061004E0061007A006900760005001C0000006D0065006D0056006500
      7A0061006E0061004E0061007A00690076000C00020000000E00160017001400
      00000F000110000111000112000113000114000115001C0000006D0065006D00
      560065007A0061006E0061004E0061007A0069007600180014000000FEFEFF19
      FEFF1AFEFF1BFF1C1D0000000000FF1E0000010000000100020000004441FEFE
      FF1C1D0001000000FF1E0100020000004E45FEFEFEFEFEFF1FFEFF2021000200
      0000FF22FEFEFE0E004D0061006E0061006700650072001E0055007000640061
      007400650073005200650067006900730074007200790012005400610062006C
      0065004C006900730074000A005400610062006C00650008004E0061006D0065
      00140053006F0075007200630065004E0061006D0065000A0054006100620049
      004400240045006E0066006F0072006300650043006F006E0073007400720061
      0069006E00740073001E004D0069006E0069006D0075006D0043006100700061
      006300690074007900180043006800650063006B004E006F0074004E0075006C
      006C00140043006F006C0075006D006E004C006900730074000C0043006F006C
      0075006D006E00100053006F007500720063006500490044000E006400740049
      006E007400330032001000440061007400610054007900700065001400530065
      006100720063006800610062006C006500120041006C006C006F0077004E0075
      006C006C000800420061007300650014004F0041006C006C006F0077004E0075
      006C006C0012004F0049006E0055007000640061007400650010004F0049006E
      00570068006500720065001A004F0072006900670069006E0043006F006C004E
      0061006D00650018006400740041006E007300690053007400720069006E0067
      000800530069007A006500140053006F007500720063006500530069007A0065
      001C0043006F006E00730074007200610069006E0074004C0069007300740010
      0056006900650077004C006900730074000E0052006F0077004C006900730074
      00060052006F0077000A0052006F0077004900440010004F0072006900670069
      006E0061006C001800520065006C006100740069006F006E004C006900730074
      001C0055007000640061007400650073004A006F00750072006E0061006C0012
      00530061007600650050006F0069006E0074000E004300680061006E00670065
      007300}
  end
  object dsVezana: TDataSource
    DataSet = memVezana
    Left = 112
    Top = 408
  end
end
