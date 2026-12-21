inherited frmRacuni_TBON: TfrmRacuni_TBON
  Caption = 'Turisti'#269'ni boni'
  ClientHeight = 629
  ClientWidth = 1211
  WindowState = wsMaximized
  ExplicitWidth = 1227
  ExplicitHeight = 668
  PixelsPerInch = 96
  TextHeight = 13
  inherited StatusBar: TStatusBar
    Top = 610
    Width = 1211
    ExplicitTop = 555
    ExplicitWidth = 1112
  end
  inherited pnlButtons: TPanel
    Top = 569
    Width = 1211
    TabOrder = 2
    ExplicitTop = 514
    ExplicitWidth = 1112
    inherited btnOk: TBitBtn
      Visible = False
    end
    inherited btnCancel: TBitBtn
      Left = 436
      ExplicitLeft = 436
    end
    object BitBtn1: TBitBtn
      Left = 218
      Top = 8
      Width = 75
      Height = 25
      Caption = 'Excel'
      Glyph.Data = {
        F6000000424DF600000000000000760000002800000010000000100000000100
        0400000000008000000000000000000000001000000010000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777777777777
        77777777777777700000000000000006666008888888806EEF0770E6666606EE
        F077770E66606EEF06077770E606EEF000077777006EEF077777777706EEF007
        777777706EEF068077777706EEF0E6680777706EEF070E6680770FFFF07770EE
        EE07000007777700000777777777777777777777777777777777}
      TabOrder = 2
      OnClick = BitBtn1Click
    end
    object btnTiskaj: TBitBtn
      Left = 312
      Top = 8
      Width = 75
      Height = 25
      Caption = '&Tiskaj'
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000010000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00300000000000
        00033FFFFFFFFFFFFFFF0888888888888880777777777777777F088888888888
        8880777777777777777F0000000000000000FFFFFFFFFFFFFFFF0F8F8F8F8F8F
        8F80777777777777777F08F8F8F8F8F8F9F0777777777777777F0F8F8F8F8F8F
        8F807777777777777F7F0000000000000000777777777777777F3330FFFFFFFF
        03333337F3FFFF3F7F333330F0000F0F03333337F77773737F333330FFFFFFFF
        03333337F3FF3FFF7F333330F00F000003333337F773777773333330FFFF0FF0
        33333337F3FF7F3733333330F08F0F0333333337F7737F7333333330FFFF0033
        33333337FFFF7733333333300000033333333337777773333333}
      NumGlyphs = 2
      TabOrder = 3
      OnClick = btnTiskajClick
    end
  end
  object cxGrid2: TcxGrid
    Left = 0
    Top = 105
    Width = 1211
    Height = 464
    Align = alClient
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 1
    OnEnter = cxGrid2Enter
    ExplicitTop = 107
    ExplicitWidth = 1123
    object cxGrid2DBTableView1: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      DataController.DataSource = dsRacuni_TBON
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      FilterRow.Visible = True
      FilterRow.ApplyChanges = fracImmediately
      OptionsView.GroupByBox = False
      object cxGrid2DBTableView1DOKUMENT: TcxGridDBColumn
        DataBinding.FieldName = 'DOKUMENT'
        Width = 250
      end
      object cxGrid2DBTableView1RACUN_ID: TcxGridDBColumn
        DataBinding.FieldName = 'RACUN_ID'
      end
      object cxGrid2DBTableView1Opis_zapored: TcxGridDBColumn
        DataBinding.FieldName = 'Opis_zapored'
      end
      object cxGrid2DBTableView1RACUN_ZAP: TcxGridDBColumn
        DataBinding.FieldName = 'RACUN_ZAP'
        Visible = False
      end
      object cxGrid2DBTableView1POZICIJA: TcxGridDBColumn
        DataBinding.FieldName = 'POZICIJA'
        Visible = False
      end
      object cxGrid2DBTableView1PRIJAVA_ID: TcxGridDBColumn
        DataBinding.FieldName = 'PRIJAVA_ID'
        Visible = False
      end
      object cxGrid2DBTableView1NAZIV: TcxGridDBColumn
        DataBinding.FieldName = 'NAZIV'
        Width = 250
      end
      object cxGrid2DBTableView1DATUM_ODHODA: TcxGridDBColumn
        DataBinding.FieldName = 'DATUM_ODHODA'
      end
      object cxGrid2DBTableView1DATUM_PLACILA: TcxGridDBColumn
        DataBinding.FieldName = 'DATUM_PLACILA'
      end
      object cxGrid2DBTableView1ZNESEK: TcxGridDBColumn
        DataBinding.FieldName = 'ZNESEK'
      end
      object cxGrid2DBTableView1TB_UNOVCITEV: TcxGridDBColumn
        DataBinding.FieldName = 'TB_UNOVCITEV'
      end
      object cxGrid2DBTableView1Opis_vrsta: TcxGridDBColumn
        DataBinding.FieldName = 'Opis_vrsta'
        Visible = False
      end
      object cxGrid2DBTableView1StevilkaSobe: TcxGridDBColumn
        DataBinding.FieldName = 'StevilkaSobe'
        Visible = False
      end
    end
    object cxGrid2Level1: TcxGridLevel
      GridView = cxGrid2DBTableView1
    end
  end
  object pnlGlava: TPanel
    Left = 0
    Top = 0
    Width = 1211
    Height = 105
    Align = alTop
    TabOrder = 0
    ExplicitLeft = 8
    ExplicitTop = 8
    ExplicitWidth = 782
    object Label1: TLabel
      Left = 264
      Top = 8
      Width = 240
      Height = 13
      Caption = 'PREGLED RA'#268'UNOV - TURISTI'#268'NI BONI'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label2: TLabel
      Left = 29
      Top = 40
      Width = 26
      Height = 13
      Caption = 'Obrat'
    end
    object Label3: TLabel
      Left = 8
      Top = 64
      Width = 52
      Height = 13
      Caption = 'Od datuma'
    end
    object Label4: TLabel
      Left = 160
      Top = 64
      Width = 52
      Height = 13
      Caption = 'Do datuma'
    end
    object EditObrat: TEdit
      Left = 64
      Top = 36
      Width = 121
      Height = 21
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      Text = 'EditObrat'
    end
    object EditDatumDo: TMaskEdit
      Left = 216
      Top = 60
      Width = 81
      Height = 21
      AutoSelect = False
      EditMask = '!99/99/0000;1; '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      MaxLength = 10
      ParentFont = False
      TabOrder = 2
      Text = '  /  /    '
      OnExit = EditDatumOdExit
    end
    object EditDatumOd: TMaskEdit
      Left = 64
      Top = 60
      Width = 81
      Height = 21
      AutoSelect = False
      EditMask = '!99/99/0000;1; '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      MaxLength = 10
      ParentFont = False
      TabOrder = 1
      Text = '  /  /    '
      OnExit = EditDatumOdExit
    end
    object cbVsiObrati: TCheckBox
      Left = 231
      Top = 38
      Width = 65
      Height = 17
      TabStop = False
      Alignment = taLeftJustify
      Caption = 'Vsi obrati'
      TabOrder = 3
    end
  end
  object sqlRacuni_TBON: TFDQuery
    BeforePost = sqlRacuni_TBONBeforePost
    OnCalcFields = sqlRacuni_TBONCalcFields
    Connection = dmBazeRos.dbRecepcija
    FetchOptions.AssignedValues = [evItems]
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate, uvUpdateMode]
    UpdateOptions.KeyFields = 'RACUN_ID;RACUN_ZAP;POZICIJA'
    SQL.Strings = (
      
        'select RR.F_POSLOVNI_PROSTOR_ID||'#39'-'#39'||RR.F_POS_ID||'#39'-'#39'||RR.DOKUM' +
        'ENT_ID Dokument,'
      
        '       RACUNI_PLACILA.RACUN_ID, RACUNI_PLACILA.RACUN_ZAP, RACUNI' +
        '_PLACILA.POZICIJA,'
      '       R.DATUM_RACUNA Datum_Odhoda,'
      '       R.PRIJAVA_ID,'
      '       G.NAZIV,'
      '       RACUNI_PLACILA.DATUM_PLAC Datum_placila,'
      '       RACUNI_PLACILA.ZNESEK,'
      '       RACUNI_PLACILA.TB_UNOVCITEV'
      'from RACUNI_PLACILA'
      '     inner join RACUNI R on RACUNI_PLACILA.RACUN_ID = R.RACUN_ID'
      
        '                        and RACUNI_PLACILA.RACUN_ZAP = R.RACUN_Z' +
        'AP'
      '     inner join PRIJAVA P on R.PRIJAVA_ID = P.PRIJAVA_ID'
      
        '     inner join RACUNI RR on RR.RACUN_ID = RACUNI_PLACILA.RACUN_' +
        'ID'
      
        '                         and RR.RACUN_ZAP = RACUNI_PLACILA.RACUN' +
        '_ZAP'
      '     inner join GOST G on G.GOST_ID = R.GOST_ID'
      'where P.OBRAT_ID = :Obrat and'
      '      P.PRIJAVLJEN = '#39'N'#39' and'
      '      P.DAT_ODH >= :DatumOd and'
      '      P.DAT_ODH <= :DatumDo and'
      '      R.STATUS in (1,2) and'
      '      RACUNI_PLACILA.TIP_PLACILO_ID = 31'
      'order by G.NAZIV,R.DOKUMENT_ID'
      '')
    Left = 434
    Top = 44
    ParamData = <
      item
        Name = 'OBRAT'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DatumOd'
        DataType = ftDate
        ParamType = ptInput
        Value = 0.0425925925925926d
      end
      item
        Name = 'DatumDo'
        DataType = ftDate
        ParamType = ptInput
        Value = 0.508564814814815d
      end>
    object sqlRacuni_TBONDOKUMENT: TStringField
      DisplayLabel = #352'tevilka ra'#269'una'
      FieldName = 'DOKUMENT'
      Origin = 'DOKUMENT'
      ProviderFlags = []
      ReadOnly = True
      Size = 102
    end
    object sqlRacuni_TBONRACUN_ID: TFloatField
      DisplayLabel = 'Ra'#269'un id'
      FieldName = 'RACUN_ID'
      Origin = 'RACUN_ID'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
      Required = True
    end
    object sqlRacuni_TBONOpis_zapored: TStringField
      DisplayLabel = 'Zaporedni'
      FieldKind = fkCalculated
      FieldName = 'Opis_zapored'
      ProviderFlags = []
      ReadOnly = True
      Calculated = True
    end
    object sqlRacuni_TBONRACUN_ZAP: TFloatField
      FieldName = 'RACUN_ZAP'
      Origin = 'RACUN_ZAP'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
      Required = True
      Visible = False
    end
    object sqlRacuni_TBONPOZICIJA: TFloatField
      FieldName = 'POZICIJA'
      Origin = 'POZICIJA'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
      Required = True
      Visible = False
    end
    object sqlRacuni_TBONPRIJAVA_ID: TFloatField
      FieldName = 'PRIJAVA_ID'
      Origin = 'PRIJAVA_ID'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
    end
    object sqlRacuni_TBONNAZIV: TStringField
      DisplayLabel = 'Ime gosta'
      FieldName = 'NAZIV'
      Origin = 'NAZIV'
      ProviderFlags = []
      ReadOnly = True
      Required = True
      Size = 100
    end
    object sqlRacuni_TBONDATUM_ODHODA: TDateTimeField
      DisplayLabel = 'Datum odhoda'
      FieldName = 'DATUM_ODHODA'
      Origin = 'DATUM_ODHODA'
      ProviderFlags = []
      ReadOnly = True
    end
    object sqlRacuni_TBONDATUM_PLACILA: TDateTimeField
      DisplayLabel = 'Datum pla'#269'ila'
      FieldName = 'DATUM_PLACILA'
      Origin = 'DATUM_PLACILA'
      ProviderFlags = []
      ReadOnly = True
    end
    object sqlRacuni_TBONZNESEK: TFloatField
      DisplayLabel = 'Znesek'
      FieldName = 'ZNESEK'
      Origin = 'ZNESEK'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = '##,###,##0.00'
    end
    object sqlRacuni_TBONTB_UNOVCITEV: TDateTimeField
      DisplayLabel = 'Datum unov'#269'itve'
      FieldName = 'TB_UNOVCITEV'
      Origin = 'TB_UNOVCITEV'
      ProviderFlags = [pfInUpdate]
    end
    object sqlRacuni_TBONOpis_vrsta: TStringField
      FieldKind = fkCalculated
      FieldName = 'Opis_vrsta'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
      Calculated = True
    end
    object sqlRacuni_TBONStevilkaSobe: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'StevilkaSobe'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
      Calculated = True
    end
  end
  object dsRacuni_TBON: TDataSource
    DataSet = sqlRacuni_TBON
    Left = 568
    Top = 48
  end
end
