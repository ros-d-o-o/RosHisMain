inherited frmT_BON: TfrmT_BON
  Caption = 'Turisti'#269'ni boni'
  ClientHeight = 629
  ClientWidth = 1211
  Font.Height = -13
  Font.Name = 'Tahoma'
  WindowState = wsMaximized
  ExplicitWidth = 1223
  ExplicitHeight = 667
  TextHeight = 16
  inherited StatusBar: TStatusBar
    Top = 610
    Width = 1211
    ExplicitTop = 609
    ExplicitWidth = 1207
  end
  inherited pnlButtons: TPanel
    Top = 575
    Width = 1211
    TabOrder = 2
    ExplicitTop = 574
    ExplicitWidth = 1207
    inherited btnOk: TButton
      Visible = False
    end
    inherited btnCancel: TButton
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
    Top = 161
    Width = 1211
    Height = 414
    Align = alClient
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 1
    OnEnter = cxGrid2Enter
    LookAndFeel.NativeStyle = True
    ExplicitWidth = 1207
    ExplicitHeight = 413
    object cxGrid2DBTableView1: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      DataController.DataSource = dsT_BON
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      FilterRow.InfoText = '< filter >'
      FilterRow.Visible = True
      FilterRow.ApplyChanges = fracImmediately
      OptionsData.Deleting = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsView.GroupByBox = False
      object cxGrid2DBTableView1OBRAT_ID: TcxGridDBColumn
        DataBinding.FieldName = 'OBRAT_ID'
        Visible = False
      end
      object cxGrid2DBTableView1OBRAT: TcxGridDBColumn
        DataBinding.FieldName = 'OBRAT'
        Width = 180
      end
      object cxGrid2DBTableView1PROSTOR_ID: TcxGridDBColumn
        DataBinding.FieldName = 'PROSTOR_ID'
        Width = 60
      end
      object cxGrid2DBTableView1PRIJAVA: TcxGridDBColumn
        DataBinding.FieldName = 'PRIJAVA'
        Visible = False
        Width = 80
      end
      object cxGrid2DBTableView1PRIHOD: TcxGridDBColumn
        DataBinding.FieldName = 'PRIHOD'
        Width = 80
      end
      object cxGrid2DBTableView1ODHOD: TcxGridDBColumn
        DataBinding.FieldName = 'ODHOD'
        Width = 80
      end
      object cxGrid2DBTableView1PRIIMEK: TcxGridDBColumn
        DataBinding.FieldName = 'PRIIMEK'
        Width = 140
      end
      object cxGrid2DBTableView1IME: TcxGridDBColumn
        DataBinding.FieldName = 'IME'
        Width = 140
      end
      object cxGrid2DBTableView1DONATOR_EMSO: TcxGridDBColumn
        DataBinding.FieldName = 'DONATOR_EMSO'
        Width = 130
      end
      object cxGrid2DBTableView1DONATOR_PRIMEK: TcxGridDBColumn
        DataBinding.FieldName = 'DONATOR_PRIMEK'
        Width = 130
      end
      object cxGrid2DBTableView1DONATOR_IME: TcxGridDBColumn
        DataBinding.FieldName = 'DONATOR_IME'
        Width = 130
      end
      object cxGrid2DBTableView1TIP_PLACILO: TcxGridDBColumn
        DataBinding.FieldName = 'TIP_PLACILO'
        Width = 120
      end
      object cxGrid2DBTableView1ZNESEK: TcxGridDBColumn
        DataBinding.FieldName = 'ZNESEK'
      end
      object cxGrid2DBTableView1STEVILKA: TcxGridDBColumn
        DataBinding.FieldName = 'STEVILKA'
        Width = 140
      end
      object cxGrid2DBTableView1DATUM_REZERVACIJE: TcxGridDBColumn
        DataBinding.FieldName = 'DATUM_REZERVACIJE'
        Width = 120
      end
      object cxGrid2DBTableView1DOKUMENT: TcxGridDBColumn
        DataBinding.FieldName = 'DOKUMENT'
        Width = 180
      end
      object cxGrid2DBTableView1RACUN_ID: TcxGridDBColumn
        DataBinding.FieldName = 'RACUN_ID'
      end
      object cxGrid2DBTableView1RACUN_ZAP: TcxGridDBColumn
        DataBinding.FieldName = 'RACUN_ZAP'
        Visible = False
      end
      object cxGrid2DBTableView1Opis_zapored: TcxGridDBColumn
        DataBinding.FieldName = 'Opis_zapored'
        Width = 80
      end
      object cxGrid2DBTableView1DATUM_UNOVCITVE: TcxGridDBColumn
        DataBinding.FieldName = 'DATUM_UNOVCITVE'
        Width = 120
      end
      object cxGrid2DBTableView1TIP_PLACILO_ID: TcxGridDBColumn
        DataBinding.FieldName = 'TIP_PLACILO_ID'
        Visible = False
      end
      object cxGrid2DBTableView1TB_DN_R: TcxGridDBColumn
        DataBinding.FieldName = 'TB_DN_R'
        Visible = False
      end
      object cxGrid2DBTableView1TB_DN_D: TcxGridDBColumn
        DataBinding.FieldName = 'TB_DN_D'
        Width = 140
      end
      object cxGrid2DBTableView1NOSILEC: TcxGridDBColumn
        DataBinding.FieldName = 'NOSILEC'
        Visible = False
      end
      object cxGrid2DBTableView1DONATOR: TcxGridDBColumn
        DataBinding.FieldName = 'DONATOR'
        Visible = False
      end
    end
    object cxGrid2Level1: TcxGridLevel
      GridView = cxGrid2DBTableView1
    end
  end
  object pnlGlava: TPanel
    Left = 0
    Top = 34
    Width = 1211
    Height = 127
    Align = alTop
    TabOrder = 0
    ExplicitWidth = 1207
    object Label3: TLabel
      Left = 26
      Top = 88
      Width = 63
      Height = 16
      Caption = 'Od datuma'
    end
    object Label4: TLabel
      Left = 241
      Top = 88
      Width = 62
      Height = 16
      Caption = 'Do datuma'
    end
    object Label5: TLabel
      Left = 26
      Top = 19
      Width = 32
      Height = 16
      Caption = 'Obrat'
    end
    object lblVezaniObrati: TLabel
      Left = 577
      Top = 19
      Width = 86
      Height = 16
      Caption = 'Vezani obrati'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label6: TLabel
      Left = 26
      Top = 59
      Width = 32
      Height = 16
      Caption = 'Izbira'
    end
    object EditDatumDo: TMaskEdit
      Left = 315
      Top = 87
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
      TabOrder = 4
      Text = '  .  .    '
      OnExit = EditDatumOdExit
    end
    object EditDatumOd: TMaskEdit
      Left = 99
      Top = 87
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
      TabOrder = 3
      Text = '  .  .    '
      OnExit = EditDatumOdExit
    end
    object cbObrat: TComboBox
      Left = 99
      Top = 16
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
    object cbVsiVezaniObrati: TCheckBox
      Left = 431
      Top = 20
      Width = 121
      Height = 17
      TabStop = False
      Caption = 'Vsi vezani obrati'
      Checked = True
      State = cbChecked
      TabOrder = 1
      OnClick = cbVsiVezaniObratiClick
    end
    object rgIzbira: TRadioGroup
      Left = 99
      Top = 40
      Width = 297
      Height = 41
      Columns = 2
      ItemIndex = 0
      Items.Strings = (
        'Datum rezervacije'
        'Datum unov'#269'itve')
      TabOrder = 2
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 1211
    Height = 34
    Align = alTop
    Caption = 'TURISTI'#268'NI BONI'
    Color = 12477460
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWhite
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentBackground = False
    ParentFont = False
    TabOrder = 4
    ExplicitWidth = 1207
  end
  object sqlT_BON: TFDQuery
    BeforePost = sqlT_BONBeforePost
    OnCalcFields = sqlT_BONCalcFields
    Connection = dmBazeRos.dbRecepcija
    FetchOptions.AssignedValues = [evItems]
    FetchOptions.Items = [fiBlobs, fiDetails]
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate, uvUpdateMode]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'select RP.OBRAT_ID,'
      '       SM.NAZIV as OBRAT,'
      '       PR.PROSTOR_ID,'
      '       abs(RP.REZERVACIJA_ID) PRIJAVA,'
      '       KG.PRIHOD, KG.ODHOD,'
      '       KG.PRIIMEK, KG.IME,'
      '       RP.TB_1 as DONATOR_EMSO,'
      '       RP.TB_3 as DONATOR_PRIMEK,'
      '       RP.TB_2 as DONATOR_IME,'
      '       RP.ZNESEK,'
      '       RP.STEVILKA,'
      
        '       coalesce(RP.DATUM_UPDATE, RP.DATUM_PLAC) as DATUM_REZERVA' +
        'CIJE,'
      
        '       R.F_POSLOVNI_PROSTOR_ID||'#39'-'#39'||R.F_POS_ID||'#39'-'#39'||R.DOKUMENT' +
        '_ID Dokument,'
      '       RP.RACUN_ID, RP.RACUN_ZAP,'
      '       R.DATUM_RACUNA as DATUM_UNOVCITVE,'
      '       RP.TIP_PLACILO_ID, PL.TIP_PLACILO,'
      '       RP.TB_DN_R, RP.TB_DN_D,'
      '       RP.CMP_GOST_ID as NOSILEC,'
      '       RP.LIKVIDATOR as DONATOR'
      'from RACUNI_PLACILA RP'
      
        '     inner join PLACILO PL on PL.TIP_PLACILO_ID = RP.TIP_PLACILO' +
        '_ID'
      '     inner join (select PRIJAVA_ID, PRI as Priimek, IME as Ime,'
      '                        Min(Trunc(CASPRIHODA)) as Prihod,'
      '                        Max(Trunc(CASODHODA)) as Odhod'
      '                 from KNJIGA_GOSTOV'
      
        '                 group by PRIJAVA_ID, PRI, IME) KG on KG.PRIJAVA' +
        '_ID = abs(RP.REZERVACIJA_ID)'
      
        '     left outer join PREMESTITEV PR on PR.PRIJAVA_ID = KG.PRIJAV' +
        'A_ID'
      '                                   and PR.VRSTA_STORITVE = 3'
      '                                   and PR.STATUS = '#39'A'#39
      
        '     left outer join RACUNI R on R.RACUN_ID = RP.RACUN_ID AND R.' +
        'RACUN_ZAP = RP.RACUN_ZAP'
      '     inner join STR_MESTO SM on SM.STR_MESTO_ID = RP.OBRAT_ID'
      'where RP.REZERVACIJA_ID<>0'
      '  and (RP.TB_DN_R is not null or RP.TB_DN_D is not null)'
      '  and RP.STATUS <> 3'
      'order by PRIJAVA, DONATOR'
      '')
    Left = 778
    Top = 44
    object sqlT_BONOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
      Origin = 'OBRAT_ID'
      Visible = False
    end
    object sqlT_BONOBRAT: TStringField
      DisplayLabel = 'Obrat'
      FieldName = 'OBRAT'
      Origin = 'OBRAT'
      Size = 30
    end
    object sqlT_BONPROSTOR_ID: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Soba'
      FieldName = 'PROSTOR_ID'
      Origin = 'PROSTOR_ID'
    end
    object sqlT_BONPRIJAVA: TFloatField
      FieldName = 'PRIJAVA'
      Origin = 'PRIJAVA'
      Visible = False
    end
    object sqlT_BONPRIHOD: TDateTimeField
      DisplayLabel = 'Prihod'
      FieldName = 'PRIHOD'
      Origin = 'PRIHOD'
    end
    object sqlT_BONODHOD: TDateTimeField
      DisplayLabel = 'Odhod'
      FieldName = 'ODHOD'
      Origin = 'ODHOD'
    end
    object sqlT_BONPRIIMEK: TStringField
      DisplayLabel = 'Priimek'
      FieldName = 'PRIIMEK'
      Origin = 'PRIIMEK'
      Size = 50
    end
    object sqlT_BONIME: TStringField
      DisplayLabel = 'Ime'
      FieldName = 'IME'
      Origin = 'IME'
      Size = 50
    end
    object sqlT_BONDONATOR_EMSO: TStringField
      DisplayLabel = 'Donator EMSO'
      FieldName = 'DONATOR_EMSO'
      Origin = 'DONATOR_EMSO'
      Size = 13
    end
    object sqlT_BONDONATOR_PRIMEK: TStringField
      DisplayLabel = 'Donator - priimek'
      FieldName = 'DONATOR_PRIMEK'
      Origin = 'DONATOR_PRIMEK'
      Size = 50
    end
    object sqlT_BONDONATOR_IME: TStringField
      DisplayLabel = 'Donator - Ime'
      FieldName = 'DONATOR_IME'
      Origin = 'DONATOR_IME'
      Size = 50
    end
    object sqlT_BONTIP_PLACILO: TStringField
      DisplayLabel = 'Pla'#269'ilo'
      FieldName = 'TIP_PLACILO'
      Origin = 'TIP_PLACILO'
      Required = True
    end
    object sqlT_BONZNESEK: TFloatField
      DisplayLabel = 'Znesek'
      FieldName = 'ZNESEK'
      Origin = 'ZNESEK'
    end
    object sqlT_BONSTEVILKA: TStringField
      DisplayLabel = #352'tevilka TB'
      FieldName = 'STEVILKA'
      Origin = 'STEVILKA'
      Size = 36
    end
    object sqlT_BONDATUM_REZERVACIJE: TDateTimeField
      DisplayLabel = 'Datum rezervacije'
      FieldName = 'DATUM_REZERVACIJE'
      Origin = 'DATUM_REZERVACIJE'
    end
    object sqlT_BONDOKUMENT: TStringField
      DisplayLabel = 'Dokument'
      FieldName = 'DOKUMENT'
      Origin = 'DOKUMENT'
      Size = 102
    end
    object sqlT_BONRACUN_ID: TFloatField
      DisplayLabel = 'Ra'#269'un'
      FieldName = 'RACUN_ID'
      Origin = 'RACUN_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlT_BONRACUN_ZAP: TFloatField
      FieldName = 'RACUN_ZAP'
      Origin = 'RACUN_ZAP'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Visible = False
    end
    object sqlT_BONOpis_zapored: TStringField
      DisplayLabel = 'Zaporedni'
      FieldKind = fkCalculated
      FieldName = 'Opis_zapored'
      ProviderFlags = []
      ReadOnly = True
      Calculated = True
    end
    object sqlT_BONDATUM_UNOVCITVE: TDateTimeField
      DisplayLabel = 'Datum unov'#269'itve'
      FieldName = 'DATUM_UNOVCITVE'
      Origin = 'DATUM_UNOVCITVE'
    end
    object sqlT_BONTIP_PLACILO_ID: TFloatField
      FieldName = 'TIP_PLACILO_ID'
      Origin = 'TIP_PLACILO_ID'
      Visible = False
    end
    object sqlT_BONTB_DN_R: TStringField
      FieldName = 'TB_DN_R'
      Origin = 'TB_DN_R'
      Visible = False
      Size = 50
    end
    object sqlT_BONTB_DN_D: TStringField
      DisplayLabel = #352'tevika TB unov'#269'itve'
      FieldName = 'TB_DN_D'
      Origin = 'TB_DN_D'
      Size = 50
    end
    object sqlT_BONNOSILEC: TFloatField
      FieldName = 'NOSILEC'
      Origin = 'NOSILEC'
      Visible = False
    end
    object sqlT_BONDONATOR: TFloatField
      FieldName = 'DONATOR'
      Origin = 'DONATOR'
      Visible = False
    end
  end
  object dsT_BON: TDataSource
    DataSet = sqlT_BON
    Left = 880
    Top = 48
  end
  object sqlOsn: TFDQuery
    BeforePost = sqlT_BONBeforePost
    OnCalcFields = sqlT_BONCalcFields
    Connection = dmBazeRos.dbRecepcija
    FetchOptions.AssignedValues = [evItems]
    FetchOptions.Items = [fiBlobs, fiDetails]
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate, uvUpdateMode]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'select RP.OBRAT_ID,'
      '       SM.NAZIV as OBRAT,'
      '       PR.PROSTOR_ID,'
      '       abs(RP.REZERVACIJA_ID) PRIJAVA,'
      '       KG.PRIHOD, KG.ODHOD,'
      '       KG.PRIIMEK, KG.IME,'
      '       RP.TB_1 as DONATOR_EMSO,'
      '       RP.TB_3 as DONATOR_PRIMEK,'
      '       RP.TB_2 as DONATOR_IME,'
      '       RP.ZNESEK,'
      '       RP.STEVILKA,'
      
        '       coalesce(RP.DATUM_UPDATE, RP.DATUM_PLAC) as DATUM_REZERVA' +
        'CIJE,'
      
        '       R.F_POSLOVNI_PROSTOR_ID||'#39'-'#39'||R.F_POS_ID||'#39'-'#39'||R.DOKUMENT' +
        '_ID Dokument,'
      '       RP.RACUN_ID, RP.RACUN_ZAP,'
      '       R.DATUM_RACUNA as DATUM_UNOVCITVE,'
      '       RP.TIP_PLACILO_ID, PL.TIP_PLACILO,'
      '       RP.TB_DN_R, RP.TB_DN_D,'
      '       RP.CMP_GOST_ID as NOSILEC,'
      '       RP.LIKVIDATOR as DONATOR'
      'from RACUNI_PLACILA RP'
      
        '     inner join PLACILO PL on PL.TIP_PLACILO_ID = RP.TIP_PLACILO' +
        '_ID'
      '     inner join (select PRIJAVA_ID, PRI as Priimek, IME as Ime,'
      '                        Min(Trunc(CASPRIHODA)) as Prihod,'
      '                        Max(Trunc(CASODHODA)) as Odhod'
      '                 from KNJIGA_GOSTOV'
      
        '                 group by PRIJAVA_ID, PRI, IME) KG on KG.PRIJAVA' +
        '_ID = abs(RP.REZERVACIJA_ID)'
      
        '     left outer join PREMESTITEV PR on PR.PRIJAVA_ID = KG.PRIJAV' +
        'A_ID'
      '                                   and PR.VRSTA_STORITVE = 3'
      '                                   and PR.STATUS = '#39'A'#39
      
        '     left outer join RACUNI R on R.RACUN_ID = RP.RACUN_ID AND R.' +
        'RACUN_ZAP = RP.RACUN_ZAP'
      '     inner join STR_MESTO SM on SM.STR_MESTO_ID = RP.OBRAT_ID'
      'where RP.REZERVACIJA_ID<>0'
      '  and (RP.TB_DN_R is not null or RP.TB_DN_D is not null)'
      '  and RP.STATUS <> 3')
    Left = 962
    Top = 44
    object FloatField1: TFloatField
      FieldName = 'OBRAT_ID'
      Origin = 'OBRAT_ID'
      Visible = False
    end
    object StringField1: TStringField
      DisplayLabel = 'Obrat'
      FieldName = 'OBRAT'
      Origin = 'OBRAT'
      Size = 30
    end
    object FloatField2: TFloatField
      DisplayLabel = 'Soba'
      FieldName = 'PROSTOR_ID'
      Origin = 'PROSTOR_ID'
    end
    object FloatField3: TFloatField
      FieldName = 'PRIJAVA'
      Origin = 'PRIJAVA'
      Visible = False
    end
    object DateTimeField1: TDateTimeField
      DisplayLabel = 'Prihod'
      FieldName = 'PRIHOD'
      Origin = 'PRIHOD'
    end
    object DateTimeField2: TDateTimeField
      DisplayLabel = 'Odhod'
      FieldName = 'ODHOD'
      Origin = 'ODHOD'
    end
    object StringField2: TStringField
      DisplayLabel = 'Priimek'
      FieldName = 'PRIIMEK'
      Origin = 'PRIIMEK'
      Size = 50
    end
    object StringField3: TStringField
      DisplayLabel = 'Ime'
      FieldName = 'IME'
      Origin = 'IME'
      Size = 50
    end
    object StringField4: TStringField
      DisplayLabel = 'Donator EMSO'
      FieldName = 'DONATOR_EMSO'
      Origin = 'DONATOR_EMSO'
      Size = 13
    end
    object StringField5: TStringField
      DisplayLabel = 'Donator - priimek'
      FieldName = 'DONATOR_PRIMEK'
      Origin = 'DONATOR_PRIMEK'
      Size = 50
    end
    object StringField6: TStringField
      DisplayLabel = 'Donator - Ime'
      FieldName = 'DONATOR_IME'
      Origin = 'DONATOR_IME'
      Size = 50
    end
    object FloatField4: TFloatField
      DisplayLabel = 'Znesek'
      FieldName = 'ZNESEK'
      Origin = 'ZNESEK'
    end
    object StringField7: TStringField
      DisplayLabel = #352'tevilka TB'
      FieldName = 'STEVILKA'
      Origin = 'STEVILKA'
      Size = 36
    end
    object DateTimeField3: TDateTimeField
      DisplayLabel = 'Datum rezervacije'
      FieldName = 'DATUM_REZERVACIJE'
      Origin = 'DATUM_REZERVACIJE'
    end
    object StringField8: TStringField
      DisplayLabel = 'Dokument'
      FieldName = 'DOKUMENT'
      Origin = 'DOKUMENT'
      Size = 102
    end
    object FloatField5: TFloatField
      DisplayLabel = 'Ra'#269'un'
      FieldName = 'RACUN_ID'
      Origin = 'RACUN_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object FloatField6: TFloatField
      FieldName = 'RACUN_ZAP'
      Origin = 'RACUN_ZAP'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Visible = False
    end
    object StringField9: TStringField
      DisplayLabel = 'Zaporedni'
      FieldKind = fkCalculated
      FieldName = 'Opis_zapored'
      ProviderFlags = []
      ReadOnly = True
      Calculated = True
    end
    object DateTimeField4: TDateTimeField
      DisplayLabel = 'Datum unov'#269'itve'
      FieldName = 'DATUM_UNOVCITVE'
      Origin = 'DATUM_UNOVCITVE'
    end
    object FloatField7: TFloatField
      FieldName = 'TIP_PLACILO_ID'
      Origin = 'TIP_PLACILO_ID'
      Visible = False
    end
    object StringField10: TStringField
      FieldName = 'TIP_PLACILO'
      Origin = 'TIP_PLACILO'
      Required = True
      Visible = False
    end
    object StringField11: TStringField
      FieldName = 'TB_DN_R'
      Origin = 'TB_DN_R'
      Visible = False
      Size = 50
    end
    object StringField12: TStringField
      FieldName = 'TB_DN_D'
      Origin = 'TB_DN_D'
      Visible = False
      Size = 50
    end
    object FloatField8: TFloatField
      FieldName = 'NOSILEC'
      Origin = 'NOSILEC'
      Visible = False
    end
    object FloatField9: TFloatField
      FieldName = 'DONATOR'
      Origin = 'DONATOR'
      Visible = False
    end
  end
  object sqlOsn_ms: TFDQuery
    BeforePost = sqlT_BONBeforePost
    OnCalcFields = sqlT_BONCalcFields
    Connection = dmBazeRos.dbRecepcija
    FetchOptions.AssignedValues = [evItems]
    FetchOptions.Items = [fiBlobs, fiDetails]
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate, uvUpdateMode]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'select RP.OBRAT_ID,'
      '       SM.NAZIV as OBRAT,'
      '       PR.PROSTOR_ID,'
      '       abs(RP.REZERVACIJA_ID) PRIJAVA,'
      '       KG.PRIHOD, KG.ODHOD,'
      '       KG.PRIIMEK, KG.IME,'
      '       RP.TB_1 as DONATOR_EMSO,'
      '       RP.TB_3 as DONATOR_PRIMEK,'
      '       RP.TB_2 as DONATOR_IME,'
      '       RP.ZNESEK,'
      '       RP.STEVILKA,'
      
        '       coalesce(RP.DATUM_UPDATE, RP.DATUM_PLAC) as DATUM_REZERVA' +
        'CIJE,'
      
        '       CAST(R.F_POSLOVNI_PROSTOR_ID as char)+'#39'-'#39'+CAST(R.F_POS_ID' +
        ' as char)+'#39'-'#39'+R.DOKUMENT_ID Dokument,'
      '       RP.RACUN_ID, RP.RACUN_ZAP,'
      '       R.DATUM_RACUNA as DATUM_UNOVCITVE,'
      '       RP.TIP_PLACILO_ID, PL.TIP_PLACILO,'
      '       RP.TB_DN_R, RP.TB_DN_D,'
      '       RP.CMP_GOST_ID as NOSILEC,'
      '       RP.LIKVIDATOR as DONATOR'
      'from RACUNI_PLACILA RP'
      
        '     inner join PLACILO PL on PL.TIP_PLACILO_ID = RP.TIP_PLACILO' +
        '_ID'
      '     inner join (select PRIJAVA_ID, PRI as Priimek, IME as Ime,'
      
        '                        Min(CAST(ROUND(CAST(CASPRIHODA AS FLOAT)' +
        ',0,1) AS DATETIME)) as Prihod,'
      
        '                        Max(CAST(ROUND(CAST(CASODHODA AS FLOAT),' +
        '0,1) AS DATETIME)) as Odhod'
      '                 from KNJIGA_GOSTOV'
      
        '                 group by PRIJAVA_ID, PRI, IME) KG on KG.PRIJAVA' +
        '_ID = abs(RP.REZERVACIJA_ID)'
      
        '     left outer join PREMESTITEV PR on PR.PRIJAVA_ID = KG.PRIJAV' +
        'A_ID'
      '                                   and PR.VRSTA_STORITVE = 3'
      '                                   and PR.STATUS = '#39'A'#39
      
        '     left outer join RACUNI R on R.RACUN_ID = RP.RACUN_ID AND R.' +
        'RACUN_ZAP = RP.RACUN_ZAP'
      '     inner join STR_MESTO SM on SM.STR_MESTO_ID = RP.OBRAT_ID'
      'where RP.REZERVACIJA_ID<>0'
      '  and (RP.TB_DN_R is not null or RP.TB_DN_D is not null)'
      '  and RP.STATUS <> 3')
    Left = 1026
    Top = 44
    object FloatField10: TFloatField
      FieldName = 'OBRAT_ID'
      Origin = 'OBRAT_ID'
      Visible = False
    end
    object StringField13: TStringField
      DisplayLabel = 'Obrat'
      FieldName = 'OBRAT'
      Origin = 'OBRAT'
      Size = 30
    end
    object FloatField11: TFloatField
      DisplayLabel = 'Soba'
      FieldName = 'PROSTOR_ID'
      Origin = 'PROSTOR_ID'
    end
    object FloatField12: TFloatField
      FieldName = 'PRIJAVA'
      Origin = 'PRIJAVA'
      Visible = False
    end
    object DateTimeField5: TDateTimeField
      DisplayLabel = 'Prihod'
      FieldName = 'PRIHOD'
      Origin = 'PRIHOD'
    end
    object DateTimeField6: TDateTimeField
      DisplayLabel = 'Odhod'
      FieldName = 'ODHOD'
      Origin = 'ODHOD'
    end
    object StringField14: TStringField
      DisplayLabel = 'Priimek'
      FieldName = 'PRIIMEK'
      Origin = 'PRIIMEK'
      Size = 50
    end
    object StringField15: TStringField
      DisplayLabel = 'Ime'
      FieldName = 'IME'
      Origin = 'IME'
      Size = 50
    end
    object StringField16: TStringField
      DisplayLabel = 'Donator EMSO'
      FieldName = 'DONATOR_EMSO'
      Origin = 'DONATOR_EMSO'
      Size = 13
    end
    object StringField17: TStringField
      DisplayLabel = 'Donator - priimek'
      FieldName = 'DONATOR_PRIMEK'
      Origin = 'DONATOR_PRIMEK'
      Size = 50
    end
    object StringField18: TStringField
      DisplayLabel = 'Donator - Ime'
      FieldName = 'DONATOR_IME'
      Origin = 'DONATOR_IME'
      Size = 50
    end
    object FloatField13: TFloatField
      DisplayLabel = 'Znesek'
      FieldName = 'ZNESEK'
      Origin = 'ZNESEK'
    end
    object StringField19: TStringField
      DisplayLabel = #352'tevilka TB'
      FieldName = 'STEVILKA'
      Origin = 'STEVILKA'
      Size = 36
    end
    object DateTimeField7: TDateTimeField
      DisplayLabel = 'Datum rezervacije'
      FieldName = 'DATUM_REZERVACIJE'
      Origin = 'DATUM_REZERVACIJE'
    end
    object StringField20: TStringField
      DisplayLabel = 'Dokument'
      FieldName = 'DOKUMENT'
      Origin = 'DOKUMENT'
      Size = 102
    end
    object FloatField14: TFloatField
      DisplayLabel = 'Ra'#269'un'
      FieldName = 'RACUN_ID'
      Origin = 'RACUN_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object FloatField15: TFloatField
      FieldName = 'RACUN_ZAP'
      Origin = 'RACUN_ZAP'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Visible = False
    end
    object StringField21: TStringField
      DisplayLabel = 'Zaporedni'
      FieldKind = fkCalculated
      FieldName = 'Opis_zapored'
      ProviderFlags = []
      ReadOnly = True
      Calculated = True
    end
    object DateTimeField8: TDateTimeField
      DisplayLabel = 'Datum unov'#269'itve'
      FieldName = 'DATUM_UNOVCITVE'
      Origin = 'DATUM_UNOVCITVE'
    end
    object FloatField16: TFloatField
      FieldName = 'TIP_PLACILO_ID'
      Origin = 'TIP_PLACILO_ID'
      Visible = False
    end
    object StringField22: TStringField
      FieldName = 'TIP_PLACILO'
      Origin = 'TIP_PLACILO'
      Required = True
      Visible = False
    end
    object StringField23: TStringField
      FieldName = 'TB_DN_R'
      Origin = 'TB_DN_R'
      Visible = False
      Size = 50
    end
    object StringField24: TStringField
      FieldName = 'TB_DN_D'
      Origin = 'TB_DN_D'
      Visible = False
      Size = 50
    end
    object FloatField17: TFloatField
      FieldName = 'NOSILEC'
      Origin = 'NOSILEC'
      Visible = False
    end
    object FloatField18: TFloatField
      FieldName = 'DONATOR'
      Origin = 'DONATOR'
      Visible = False
    end
  end
end
