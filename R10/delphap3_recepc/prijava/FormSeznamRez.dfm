object frmSeznamRez: TfrmSeznamRez
  Left = 66
  Top = 262
  Caption = 'Lista prihodov - rezervacije'
  ClientHeight = 717
  ClientWidth = 1340
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poScreenCenter
  OnCreate = FormCreate
  OnShow = FormShow
  TextHeight = 16
  object StatusBar1: TStatusBar
    Left = 0
    Top = 698
    Width = 1340
    Height = 19
    Panels = <>
    ExplicitTop = 697
    ExplicitWidth = 1336
  end
  object grdRezervac: TDBGrid
    Left = 0
    Top = 161
    Width = 1340
    Height = 500
    Align = alClient
    BorderStyle = bsNone
    DataSource = dsRezerv_doloc
    DrawingStyle = gdsClassic
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -13
    TitleFont.Name = 'Tahoma'
    TitleFont.Style = []
    OnDrawColumnCell = grdRezervacDrawColumnCell
    OnDblClick = grdRezervacDblClick
    OnKeyDown = grdRezervacKeyDown
    OnKeyPress = grdRezervacKeyPress
    Columns = <
      item
        Alignment = taLeftJustify
        Expanded = False
        FieldName = 'REZERVACIJA_ID'
        Title.Caption = 'Rezerv.'
        Width = 50
        Visible = True
      end
      item
        Alignment = taLeftJustify
        Expanded = False
        FieldName = 'DOLOCILO_ID'
        Title.Caption = 'Dol.'
        Width = 25
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Stat_Rez'
        Title.Caption = 'Status'
        Width = 40
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'STATUS'
        Title.Caption = 'Storno'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NAZIV_OSEBA'
        Title.Caption = 'Za osebo'
        Width = 200
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'OpisStatG'
        Title.Caption = 'Status gosta'
        Width = 140
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'IMESKUPINE'
        Title.Caption = 'Skupina'
        Width = 130
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DATUM_ZAC'
        Title.Caption = 'Prihod'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DATUM_KON'
        Title.Caption = 'Odhod'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NAZIVTIPPROSTOR'
        Title.Caption = 'Tip prostora'
        Width = 130
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'FizicnaSoba'
        Title.Caption = 'Soba'
        Width = 45
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'KOLIKO_SOB'
        Title.Caption = #352't. sob'
        Width = 45
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'SteviloOseb'
        Title.Caption = #352't. oseb'
        Width = 55
        Visible = True
      end
      item
        Alignment = taLeftJustify
        Expanded = False
        FieldName = 'Kljuci'
        Title.Caption = 'Klju'#269'i'
        Width = 45
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'KORISTI_OSEB'
        Title.Caption = 'Kori'#353#269'eno'
        Width = 45
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'OPOMBA'
        Title.Caption = 'Opomba'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'OsnovnaStoritev'
        Title.Caption = 'Osnovna storitev'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'TIP_OBROK_P'
        Title.Caption = 'Obrok'
        Visible = True
      end>
  end
  object pnlGlava: TPanel
    Left = 0
    Top = 0
    Width = 1340
    Height = 161
    Align = alTop
    TabOrder = 0
    ExplicitWidth = 1336
    object Label2: TLabel
      Left = 67
      Top = 42
      Width = 37
      Height = 16
      Caption = 'Obrat:'
    end
    object Label3: TLabel
      Left = 36
      Top = 69
      Width = 68
      Height = 16
      Caption = 'Od datuma:'
    end
    object Label4: TLabel
      Left = 241
      Top = 68
      Width = 67
      Height = 16
      Caption = 'Do datuma:'
    end
    object Label5: TLabel
      Left = 10
      Top = 100
      Width = 94
      Height = 16
      Caption = 'Oblika preglada:'
    end
    object Label8: TLabel
      Left = 65
      Top = 132
      Width = 39
      Height = 16
      Caption = 'Prikaz:'
    end
    object rgPrikaz: TRadioGroup
      Left = 110
      Top = 128
      Width = 515
      Height = 26
      Columns = 2
      DefaultHeaderFont = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      HeaderFont.Charset = DEFAULT_CHARSET
      HeaderFont.Color = clWindowText
      HeaderFont.Height = -1
      HeaderFont.Name = 'Tahoma'
      HeaderFont.Style = []
      ItemIndex = 0
      Items.Strings = (
        'Aktivne rezervacije'
        'Vse rezervacije')
      ParentFont = False
      TabOrder = 4
      OnExit = rgOblikaExit
    end
    object EditObrat: TEdit
      Left = 110
      Top = 36
      Width = 294
      Height = 24
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      Text = 'EditObrat'
    end
    object EditDatumOd: TMaskEdit
      Left = 110
      Top = 66
      Width = 90
      Height = 24
      AutoSelect = False
      EditMask = '!99/99/0000;1; '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      MaxLength = 10
      ParentFont = False
      TabOrder = 1
      Text = '  .  .    '
      OnExit = EditDatumOdExit
    end
    object EditDatumDo: TMaskEdit
      Left = 314
      Top = 66
      Width = 90
      Height = 24
      AutoSelect = False
      EditMask = '!99/99/0000;1; '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      MaxLength = 10
      ParentFont = False
      TabOrder = 2
      Text = '  .  .    '
      OnExit = EditDatumDoExit
    end
    object rgOblika: TRadioGroup
      Left = 110
      Top = 96
      Width = 515
      Height = 26
      Columns = 4
      DefaultHeaderFont = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      HeaderFont.Charset = DEFAULT_CHARSET
      HeaderFont.Color = clWindowText
      HeaderFont.Height = -1
      HeaderFont.Name = 'Tahoma'
      HeaderFont.Style = []
      ItemIndex = 0
      Items.Strings = (
        'Po imenu gosta'
        'Po skupinah'
        'Po datumu'
        'Po tipu prostora')
      ParentFont = False
      TabOrder = 3
      OnExit = rgOblikaExit
    end
    object Panel5: TPanel
      Left = 1
      Top = 1
      Width = 1338
      Height = 29
      Align = alTop
      Caption = 'Lista prihodov - rezervacije'
      Color = 12477460
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentBackground = False
      ParentFont = False
      TabOrder = 5
      ExplicitWidth = 1334
    end
  end
  object pnlGumbi: TPanel
    Left = 0
    Top = 661
    Width = 1340
    Height = 37
    Align = alBottom
    TabOrder = 2
    ExplicitTop = 660
    ExplicitWidth = 1336
    DesignSize = (
      1340
      37)
    object SpeedButton5: TSpeedButton
      Left = 1048
      Top = 6
      Width = 100
      Height = 25
      Caption = 'PZ - opomba'
      ImageIndex = 123
      Images = frmStylesRcp.IkoneRcp
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      NumGlyphs = 2
      ParentFont = False
      OnClick = SpeedButton5Click
    end
    object btnCancel: TBitBtn
      Left = 1258
      Top = 6
      Width = 76
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Zapri'
      Kind = bkCancel
      NumGlyphs = 2
      TabOrder = 0
      ExplicitLeft = 1254
    end
    object Panel1: TPanel
      Left = 188
      Top = 1
      Width = 126
      Height = 35
      Align = alLeft
      TabOrder = 1
      object btnNovi: TSpeedButton
        Left = 8
        Top = 3
        Width = 110
        Height = 28
        Hint = 'Prijava novega gosta'
        Caption = 'Prijava gosta'
        ImageIndex = 371
        Images = frmStylesRcp.IkoneRcp
        NumGlyphs = 2
        ParentShowHint = False
        ShowHint = True
        OnClick = btnNoviClick
      end
    end
    object Panel2: TPanel
      Left = 314
      Top = 1
      Width = 126
      Height = 35
      Align = alLeft
      TabOrder = 2
      object btnRooming: TSpeedButton
        Left = 8
        Top = 2
        Width = 110
        Height = 28
        Hint = 'Seznam rezerviranih sob izbrane rezervacije'
        Caption = 'Rooming lista'
        ImageIndex = 349
        Images = frmStylesRcp.IkoneRcp
        NumGlyphs = 2
        ParentShowHint = False
        ShowHint = True
        OnClick = btnRoomingClick
      end
    end
    object Panel3: TPanel
      Left = 1
      Top = 1
      Width = 187
      Height = 35
      Align = alLeft
      TabOrder = 3
      object Label7: TLabel
        Left = 8
        Top = 8
        Width = 46
        Height = 16
        Caption = 'Iskanje:'
      end
      object edtSearch: TEdit
        Left = 60
        Top = 5
        Width = 121
        Height = 24
        CharCase = ecUpperCase
        Enabled = False
        TabOrder = 0
      end
    end
    object pnlKljuc: TPanel
      Left = 440
      Top = 1
      Width = 126
      Height = 35
      Align = alLeft
      TabOrder = 4
      object btnKljuc: TSpeedButton
        Left = 8
        Top = 3
        Width = 110
        Height = 28
        Hint = 'Izdelana klju'#269'ev sob'
        Caption = 'Klju'#269'i sobe'
        ImageIndex = 401
        Images = frmStylesRcp.IkoneRcp
        NumGlyphs = 2
        ParentShowHint = False
        ShowHint = True
        OnClick = btnKljucClick
      end
    end
    object pnlPrijavnica: TPanel
      Left = 566
      Top = 1
      Width = 238
      Height = 35
      Align = alLeft
      TabOrder = 5
      object SpeedButton1: TSpeedButton
        Left = 8
        Top = 3
        Width = 110
        Height = 28
        Hint = 'Prijavnica'
        Caption = 'Prijavnica'
        ImageIndex = 271
        Images = frmStylesRcp.IkoneRcp
        NumGlyphs = 2
        ParentShowHint = False
        ShowHint = True
        OnClick = SpeedButton1Click
      end
      object SpeedButton2: TSpeedButton
        Left = 120
        Top = 3
        Width = 110
        Height = 28
        Hint = 'Prijavnica'
        Caption = 'PZ prijavnica'
        ImageIndex = 17
        Images = frmStylesRcp.IkoneRcp
        NumGlyphs = 2
        ParentShowHint = False
        ShowHint = True
        OnClick = SpeedButton2Click
      end
    end
    object Panel4: TPanel
      Left = 804
      Top = 1
      Width = 238
      Height = 35
      Align = alLeft
      TabOrder = 6
      object btnSpreminjanjeR: TSpeedButton
        Left = 8
        Top = 3
        Width = 110
        Height = 28
        Hint = 'Vsebina rezervacije'
        Caption = 'Vsebina rez.'
        ImageIndex = 21
        Images = frmStylesRcp.IkoneRcp
        NumGlyphs = 2
        ParentShowHint = False
        ShowHint = True
        OnClick = btnSpreminjanjeRClick
      end
      object btnSpreminjanjeDolocila: TSpeedButton
        Left = 120
        Top = 3
        Width = 110
        Height = 28
        Hint = 'Vsebina dolo'#269'ila rezervacije'
        Caption = 'Vsebina dol.'
        ImageIndex = 21
        Images = frmStylesRcp.IkoneRcp
        NumGlyphs = 2
        ParentShowHint = False
        ShowHint = True
        OnClick = btnSpreminjanjeDolocilaClick
      end
    end
  end
  object sqlRezerv_doloc: TFDQuery
    OnCalcFields = sqlRezerv_dolocCalcFields
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      
        'select REZERV_DOLOCILA.REZERVACIJA_ID,REZERV_DOLOCILA.DOLOCILO_I' +
        'D,'
      
        '       REZERV_DOLOCILA.NAZIV_OSEBA,REZERV_DOLOCILA.DATUM_ZAC,REZ' +
        'ERV_DOLOCILA.DATUM_KON,'
      
        '       REZERV_DOLOCILA.PARTNER_ID,REZERV_DOLOCILA.TIP_PROSTORA,R' +
        'EZERV_DOLOCILA.TIP_GOST_ID,'
      
        '       PARTNER.NAZIV as ImeSkupine,TIP_PROSTOR.NAZIV as NazivTip' +
        'Prostor,'
      
        '       REZERV_DOLOCILA.KOLIKO_SOB,REZERV_DOLOCILA.KOLIKO_OSEB,RE' +
        'ZERV_DOLOCILA.KORISTI_OSEB,'
      
        '       coalesce(REZERV_DOLOCILA.KOLIKO_OTROK,0) + coalesce(REZER' +
        'V_DOLOCILA.KOLIKO_OTROK_1,0) + coalesce(REZERV_DOLOCILA.KOLIKO_O' +
        'TROK_2,0) as KOLIKO_OTROK,'
      
        '       REZERV_DOLOCILA.TIP_OBROK_P,REZERV_DOLOCILA.TIP_OBROK_O,R' +
        'EZERVACIJA.STATUS as STATUS_R, REZERV_DOLOCILA.STATUS,'
      
        '       REZERV_DOLOCILA.OPOMBA,REZERV_DOLOCILA.STATUS_GOSTA, REZE' +
        'RV_DOLOCILA.GOST_ID, REZERVACIJA.OSEBA_ID, REZERV_DOLOCILA.AKONT' +
        'ACIJA,'
      
        '       RS.NAZIV_STORITEV, RP.PROSTOR_ID, PROSTOR.STATUS_PROSTOR,' +
        ' 0.0 CNT'
      
        'from REZERV_DOLOCILA left outer join PARTNER on REZERV_DOLOCILA.' +
        'PARTNER_ID = PARTNER.PARTNER_ID'
      
        '                     left outer join TIP_PROSTOR on REZERV_DOLOC' +
        'ILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID AND'
      
        '                                                    REZERV_DOLOC' +
        'ILA.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA'
      
        '                     join REZERVACIJA on REZERV_DOLOCILA.REZERVA' +
        'CIJA_ID = REZERVACIJA.REZERVACIJA_ID'
      
        '                     left outer join (select RS.REZERVACIJA_ID, ' +
        'RS.DOLOCILO_ID, min(S.NAZIV) NAZIV_STORITEV from REZERV_STORITVE' +
        ' RS, STORITEV S'
      
        '                                        where RS.VRSTA_STORITVE ' +
        '= S.VRSTA_STORITVE'
      
        '                                          and RS.STORITEV_ID = S' +
        '.STORITEV_ID'
      
        '                                          and RS.VRSTA_STORITVE ' +
        '= 3'
      
        '                                        group by RS.REZERVACIJA_' +
        'ID, RS.DOLOCILO_ID'
      
        '                                        ) RS on REZERV_DOLOCILA.' +
        'REZERVACIJA_ID = RS.REZERVACIJA_ID AND'
      
        '                                                REZERV_DOLOCILA.' +
        'DOLOCILO_ID = RS.DOLOCILO_ID'
      
        '                     left outer join (select REZERVACIJA_ID, DOL' +
        'OCILO_ID, min(PROSTOR_ID) PROSTOR_ID from REZERV_PROSTORI'
      
        '                                      group by REZERVACIJA_ID, D' +
        'OLOCILO_ID) RP on REZERV_DOLOCILA.REZERVACIJA_ID = RP.REZERVACIJ' +
        'A_ID AND'
      
        '                                                                ' +
        '                  REZERV_DOLOCILA.DOLOCILO_ID = RP.DOLOCILO_ID'
      
        '                     left outer join PROSTOR on REZERV_DOLOCILA.' +
        'OBRAT_ID = PROSTOR.OBRAT_ID and'
      
        '                                                RP.PROSTOR_ID = ' +
        'PROSTOR.PROSTOR_ID'
      'where REZERVACIJA.STATUS not in ('#39'W'#39','#39'X'#39','#39'L'#39','#39'Y'#39') AND'
      '      coalesce(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = 0 AND'
      '      REZERV_DOLOCILA.DATUM_ZAC >= :OdDatuma AND'
      '      REZERV_DOLOCILA.DATUM_ZAC <= :DoDatuma AND'
      '      REZERV_DOLOCILA.OBRAT_ID =:Obrat'
      '')
    Left = 472
    Top = 8
    ParamData = <
      item
        Name = 'OdDatuma'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 35796d
      end
      item
        Name = 'DoDatuma'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 35797d
      end
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end>
    object sqlRezerv_dolocREZERVACIJA_ID: TFloatField
      FieldName = 'REZERVACIJA_ID'
    end
    object sqlRezerv_dolocDOLOCILO_ID: TFloatField
      FieldName = 'DOLOCILO_ID'
    end
    object sqlRezerv_dolocNAZIV_OSEBA: TStringField
      FieldName = 'NAZIV_OSEBA'
      Size = 50
    end
    object sqlRezerv_dolocDATUM_ZAC: TDateTimeField
      FieldName = 'DATUM_ZAC'
    end
    object sqlRezerv_dolocDATUM_KON: TDateTimeField
      FieldName = 'DATUM_KON'
    end
    object sqlRezerv_dolocPARTNER_ID: TFloatField
      FieldName = 'PARTNER_ID'
    end
    object sqlRezerv_dolocTIP_PROSTORA: TFloatField
      FieldName = 'TIP_PROSTORA'
    end
    object sqlRezerv_dolocTIP_GOST_ID: TFloatField
      FieldName = 'TIP_GOST_ID'
    end
    object sqlRezerv_dolocKOLIKO_SOB: TFloatField
      Alignment = taLeftJustify
      FieldName = 'KOLIKO_SOB'
    end
    object sqlRezerv_dolocKOLIKO_OSEB: TFloatField
      Alignment = taLeftJustify
      FieldName = 'KOLIKO_OSEB'
    end
    object sqlRezerv_dolocKOLIKO_OTROK: TFloatField
      Alignment = taLeftJustify
      FieldName = 'KOLIKO_OTROK'
    end
    object sqlRezerv_dolocSteviloOseb: TStringField
      FieldKind = fkCalculated
      FieldName = 'SteviloOseb'
      Calculated = True
    end
    object sqlRezerv_dolocKORISTI_OSEB: TFloatField
      Alignment = taLeftJustify
      FieldName = 'KORISTI_OSEB'
    end
    object sqlRezerv_dolocTIP_OBROK_P: TStringField
      FieldName = 'TIP_OBROK_P'
      Size = 1
    end
    object sqlRezerv_dolocTIP_OBROK_O: TStringField
      FieldName = 'TIP_OBROK_O'
      Size = 1
    end
    object sqlRezerv_dolocSTATUS: TStringField
      FieldName = 'STATUS'
      Size = 1
    end
    object sqlRezerv_dolocOPOMBA: TStringField
      DisplayWidth = 255
      FieldName = 'OPOMBA'
      Size = 255
    end
    object sqlRezerv_dolocIMESKUPINE: TStringField
      FieldName = 'IMESKUPINE'
      Size = 80
    end
    object sqlRezerv_dolocNAZIVTIPPROSTOR: TStringField
      FieldName = 'NAZIVTIPPROSTOR'
      Size = 30
    end
    object sqlRezerv_dolocNAZIV_STORITEV: TStringField
      DisplayLabel = 'Osnovna Storitev'
      FieldName = 'NAZIV_STORITEV'
      Size = 30
    end
    object sqlRezerv_dolocSif_OsnStoritev: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'Sif_OsnStoritev'
      Calculated = True
    end
    object sqlRezerv_dolocOsnovnaStoritev: TStringField
      FieldKind = fkCalculated
      FieldName = 'OsnovnaStoritev'
      Size = 50
      Calculated = True
    end
    object sqlRezerv_dolocKljuci: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'Kljuci'
      Calculated = True
    end
    object sqlRezerv_dolocPROSTOR_ID: TFloatField
      DisplayLabel = 'Soba'
      FieldName = 'PROSTOR_ID'
    end
    object sqlRezerv_dolocFizicnaSoba: TStringField
      FieldKind = fkCalculated
      FieldName = 'FizicnaSoba'
      Size = 15
      Calculated = True
    end
    object sqlRezerv_dolocSTATUS_GOSTA: TStringField
      FieldName = 'STATUS_GOSTA'
      Size = 3
    end
    object sqlRezerv_dolocOpisStatG: TStringField
      FieldKind = fkCalculated
      FieldName = 'OpisStatG'
      Calculated = True
    end
    object sqlRezerv_dolocStat_Rez2: TStringField
      FieldKind = fkCalculated
      FieldName = 'Stat_Rez'
      Calculated = True
    end
    object sqlRezerv_dolocSTATUS_R: TStringField
      FieldName = 'STATUS_R'
      Size = 1
    end
    object sqlRezerv_dolocGOST_ID: TFloatField
      FieldName = 'GOST_ID'
    end
    object sqlRezerv_dolocJeCRM: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'JeCRM'
      Calculated = True
    end
    object sqlRezerv_dolocOSEBA_ID: TFloatField
      FieldName = 'OSEBA_ID'
    end
    object sqlRezerv_dolocAKONTACIJA: TFloatField
      FieldName = 'AKONTACIJA'
    end
    object sqlRezerv_dolocCNT: TFloatField
      FieldName = 'CNT'
    end
    object sqlRezerv_dolocSTATUS_PROSTOR: TFloatField
      FieldName = 'STATUS_PROSTOR'
      Origin = 'STATUS_PROSTOR'
    end
    object sqlRezerv_dolocStatusSoba: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'StatusSoba'
      Calculated = True
    end
  end
  object dsRezerv_doloc: TDataSource
    DataSet = sqlRezerv_doloc
    Left = 472
    Top = 56
  end
  object sqlRezerv_stor: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'select VRSTA_STORITVE,STORITEV_ID'
      'from REZERV_STORITVE'
      'where REZERVACIJA_ID = :Rezervacija AND'
      '      DOLOCILO_ID = :Dolocilo AND'
      '      VRSTA_STORITVE = :VrstaStor')
    Left = 658
    Top = 12
    ParamData = <
      item
        Name = 'Rezervacija'
        DataType = ftInteger
      end
      item
        Name = 'Dolocilo'
        DataType = ftInteger
      end
      item
        Name = 'VrstaStor'
        DataType = ftInteger
      end>
    object sqlRezerv_storVRSTA_STORITVE: TFloatField
      FieldName = 'VRSTA_STORITVE'
    end
    object sqlRezerv_storSTORITEV_ID: TFloatField
      FieldName = 'STORITEV_ID'
    end
  end
  object sqlRezerv_sobe: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'select PROSTOR_ID'
      'from REZERV_PROSTORI'
      'where REZERVACIJA_ID = :Rezervacija AND'
      '      DOLOCILO_ID = :Dolocilo')
    Left = 658
    Top = 60
    ParamData = <
      item
        Name = 'Rezervacija'
        DataType = ftInteger
      end
      item
        Name = 'Dolocilo'
        DataType = ftInteger
      end>
    object sqlRezerv_sobePROSTOR_ID: TFloatField
      FieldName = 'PROSTOR_ID'
    end
  end
  object sql_osn: TFDQuery
    OnCalcFields = sqlRezerv_dolocCalcFields
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      
        'select REZERV_DOLOCILA.REZERVACIJA_ID,REZERV_DOLOCILA.DOLOCILO_I' +
        'D,'
      
        '       REZERV_DOLOCILA.NAZIV_OSEBA,REZERV_DOLOCILA.DATUM_ZAC,REZ' +
        'ERV_DOLOCILA.DATUM_KON,'
      
        '       REZERV_DOLOCILA.PARTNER_ID,REZERV_DOLOCILA.TIP_PROSTORA,R' +
        'EZERV_DOLOCILA.TIP_GOST_ID,'
      
        '       PARTNER.NAZIV as ImeSkupine,TIP_PROSTOR.NAZIV as NazivTip' +
        'Prostor,'
      
        '       REZERV_DOLOCILA.KOLIKO_SOB,REZERV_DOLOCILA.KOLIKO_OSEB,RE' +
        'ZERV_DOLOCILA.KORISTI_OSEB,'
      
        '       coalesce(REZERV_DOLOCILA.KOLIKO_OTROK,0) + coalesce(REZER' +
        'V_DOLOCILA.KOLIKO_OTROK_1,0) + coalesce(REZERV_DOLOCILA.KOLIKO_O' +
        'TROK_2,0) as KOLIKO_OTROK,'
      
        '       REZERV_DOLOCILA.TIP_OBROK_P,REZERV_DOLOCILA.TIP_OBROK_O,R' +
        'EZERVACIJA.STATUS as STATUS_R, REZERV_DOLOCILA.STATUS,'
      
        '       :Opomba_replace,REZERV_DOLOCILA.STATUS_GOSTA, REZERV_DOLO' +
        'CILA.GOST_ID, REZERVACIJA.OSEBA_ID, REZERV_DOLOCILA.AKONTACIJA,'
      
        '       RS.NAZIV_STORITEV, RP.PROSTOR_ID, PROSTOR.STATUS_PROSTOR,' +
        ' 0.0 CNT'
      
        'from REZERV_DOLOCILA left outer join PARTNER on REZERV_DOLOCILA.' +
        'PARTNER_ID = PARTNER.PARTNER_ID'
      
        '                     left outer join TIP_PROSTOR on REZERV_DOLOC' +
        'ILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID AND'
      
        '                                                    coalesce(REZ' +
        'ERV_DOLOCILA.VRSTA_PROSTORA,0) = TIP_PROSTOR.VRSTA_PROSTORA'
      
        '                     join REZERVACIJA on REZERV_DOLOCILA.REZERVA' +
        'CIJA_ID = REZERVACIJA.REZERVACIJA_ID'
      
        '                     left outer join (select RS.REZERVACIJA_ID, ' +
        'RS.DOLOCILO_ID, min(S.NAZIV) NAZIV_STORITEV from REZERV_STORITVE' +
        ' RS, STORITEV S'
      
        '                                        where RS.VRSTA_STORITVE ' +
        '= S.VRSTA_STORITVE'
      
        '                                          and RS.STORITEV_ID = S' +
        '.STORITEV_ID'
      
        '                                          and RS.VRSTA_STORITVE ' +
        '= 3'
      
        '                                        group by RS.REZERVACIJA_' +
        'ID, RS.DOLOCILO_ID'
      
        '                                        ) RS on REZERV_DOLOCILA.' +
        'REZERVACIJA_ID = RS.REZERVACIJA_ID AND'
      
        '                                                REZERV_DOLOCILA.' +
        'DOLOCILO_ID = RS.DOLOCILO_ID'
      
        '                     left outer join (select REZERVACIJA_ID, DOL' +
        'OCILO_ID, min(PROSTOR_ID) PROSTOR_ID from REZERV_PROSTORI'
      
        '                                      group by REZERVACIJA_ID, D' +
        'OLOCILO_ID) RP on REZERV_DOLOCILA.REZERVACIJA_ID = RP.REZERVACIJ' +
        'A_ID AND'
      
        '                                                                ' +
        '                  REZERV_DOLOCILA.DOLOCILO_ID = RP.DOLOCILO_ID'
      
        '                     left outer join PROSTOR on REZERV_DOLOCILA.' +
        'OBRAT_ID = PROSTOR.OBRAT_ID and'
      
        '                                                RP.PROSTOR_ID = ' +
        'PROSTOR.PROSTOR_ID'
      'where REZERVACIJA.STATUS not in ('#39'W'#39','#39'X'#39','#39'L'#39','#39'Y'#39') AND'
      '      coalesce(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = 0 AND'
      '      REZERV_DOLOCILA.DATUM_ZAC >= :OdDatuma AND'
      '      REZERV_DOLOCILA.DATUM_ZAC <= :DoDatuma AND'
      '      REZERV_DOLOCILA.OBRAT_ID =:Obrat')
    Left = 570
    Top = 10
    ParamData = <
      item
        Name = 'OPOMBA_REPLACE'
        ParamType = ptInput
      end
      item
        Name = 'OdDatuma'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 35796d
      end
      item
        Name = 'DoDatuma'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 35797d
      end
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end>
  end
  object sql_osnK: TFDQuery
    OnCalcFields = sqlRezerv_dolocCalcFields
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      
        'select REZERV_DOLOCILA.REZERVACIJA_ID,REZERV_DOLOCILA.DOLOCILO_I' +
        'D,'
      
        '       REZERV_DOLOCILA.NAZIV_OSEBA,REZERV_DOLOCILA.DATUM_ZAC,REZ' +
        'ERV_DOLOCILA.DATUM_KON,'
      
        '       REZERV_DOLOCILA.PARTNER_ID,REZERV_DOLOCILA.TIP_PROSTORA,R' +
        'EZERV_DOLOCILA.TIP_GOST_ID,'
      
        '       PARTNER.NAZIV as ImeSkupine,TIP_PROSTOR.NAZIV as NazivTip' +
        'Prostor,'
      
        '       REZERV_DOLOCILA.KOLIKO_SOB,REZERV_DOLOCILA.KOLIKO_OSEB,RE' +
        'ZERV_DOLOCILA.KORISTI_OSEB,'
      
        '       coalesce(REZERV_DOLOCILA.KOLIKO_OTROK,0) + coalesce(REZER' +
        'V_DOLOCILA.KOLIKO_OTROK_1,0) + coalesce(REZERV_DOLOCILA.KOLIKO_O' +
        'TROK_2,0) as KOLIKO_OTROK,'
      
        '       REZERV_DOLOCILA.TIP_OBROK_P,REZERV_DOLOCILA.TIP_OBROK_O,R' +
        'EZERVACIJA.STATUS as STATUS_R, REZERV_DOLOCILA.STATUS,'
      
        '       :Opomba_replace,REZERV_DOLOCILA.STATUS_GOSTA, REZERV_DOLO' +
        'CILA.GOST_ID, REZERVACIJA.OSEBA_ID, REZERV_DOLOCILA.AKONTACIJA,'
      
        '       RS.NAZIV_STORITEV, RP.PROSTOR_ID, PROSTOR.STATUS_PROSTOR,' +
        ' K.CNT'
      
        'from REZERV_DOLOCILA left outer join PARTNER on REZERV_DOLOCILA.' +
        'PARTNER_ID = PARTNER.PARTNER_ID'
      
        '                     left outer join TIP_PROSTOR on REZERV_DOLOC' +
        'ILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID AND'
      
        '                                                    coalesce(REZ' +
        'ERV_DOLOCILA.VRSTA_PROSTORA,0) = TIP_PROSTOR.VRSTA_PROSTORA'
      
        '                     join REZERVACIJA on REZERV_DOLOCILA.REZERVA' +
        'CIJA_ID = REZERVACIJA.REZERVACIJA_ID'
      
        '                     left outer join (select RS.REZERVACIJA_ID, ' +
        'RS.DOLOCILO_ID, min(S.NAZIV) NAZIV_STORITEV from REZERV_STORITVE' +
        ' RS, STORITEV S'
      
        '                                        where RS.VRSTA_STORITVE ' +
        '= S.VRSTA_STORITVE'
      
        '                                          and RS.STORITEV_ID = S' +
        '.STORITEV_ID'
      
        '                                          and RS.VRSTA_STORITVE ' +
        '= 3'
      
        '                                        group by RS.REZERVACIJA_' +
        'ID, RS.DOLOCILO_ID'
      
        '                                        ) RS on REZERV_DOLOCILA.' +
        'REZERVACIJA_ID = RS.REZERVACIJA_ID AND'
      
        '                                                REZERV_DOLOCILA.' +
        'DOLOCILO_ID = RS.DOLOCILO_ID'
      
        '                     left outer join (select REZERVACIJA_ID, DOL' +
        'OCILO_ID, min(PROSTOR_ID) PROSTOR_ID from REZERV_PROSTORI'
      
        '                                      group by REZERVACIJA_ID, D' +
        'OLOCILO_ID) RP on REZERV_DOLOCILA.REZERVACIJA_ID = RP.REZERVACIJ' +
        'A_ID AND'
      
        '                                                                ' +
        '                  REZERV_DOLOCILA.DOLOCILO_ID = RP.DOLOCILO_ID'
      
        '                     left outer join PROSTOR on REZERV_DOLOCILA.' +
        'OBRAT_ID = PROSTOR.OBRAT_ID and'
      
        '                                                RP.PROSTOR_ID = ' +
        'PROSTOR.PROSTOR_ID'
      
        '                     left outer join (select REZERVACIJA_ID, DOL' +
        'OCILO_ID, count(1) as CNT'
      '                                        from KARTPRIJ'
      '                                        where TIP_KART<>'#39'X'#39
      
        '                                          and REZERVACIJA_ID is ' +
        'not null'
      
        '                                        group by REZERVACIJA_ID,' +
        ' DOLOCILO_ID'
      
        '                                        ) K on REZERV_DOLOCILA.R' +
        'EZERVACIJA_ID = K.REZERVACIJA_ID AND'
      
        '                                               REZERV_DOLOCILA.D' +
        'OLOCILO_ID = K.DOLOCILO_ID'
      'where REZERVACIJA.STATUS not in ('#39'W'#39','#39'X'#39','#39'L'#39','#39'Y'#39') AND'
      '      coalesce(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = 0 AND'
      '      REZERV_DOLOCILA.DATUM_ZAC >= :OdDatuma AND'
      '      REZERV_DOLOCILA.DATUM_ZAC <= :DoDatuma AND'
      '      REZERV_DOLOCILA.OBRAT_ID =:Obrat'
      '')
    Left = 592
    Top = 58
    ParamData = <
      item
        Name = 'OPOMBA_REPLACE'
        ParamType = ptInput
      end
      item
        Name = 'OdDatuma'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 35796d
      end
      item
        Name = 'DoDatuma'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 35797d
      end
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end>
  end
end
