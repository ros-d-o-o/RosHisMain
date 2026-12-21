object frmOdhodiSaldo: TfrmOdhodiSaldo
  Left = 101
  Top = 24
  Caption = 'Odhodi Saldo'
  ClientHeight = 727
  ClientWidth = 1057
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poScreenCenter
  WindowState = wsMaximized
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  OnShow = FormShow
  TextHeight = 16
  object StatusBar1: TStatusBar
    Left = 0
    Top = 708
    Width = 1057
    Height = 19
    Panels = <>
  end
  object grdOdhodi: TDBGrid
    Left = 0
    Top = 201
    Width = 1057
    Height = 413
    Align = alClient
    BorderStyle = bsNone
    DataSource = dssqlSaldoOdhodi
    DrawingStyle = gdsClassic
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit, dgTitleClick]
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -13
    TitleFont.Name = 'Tahoma'
    TitleFont.Style = []
    OnDrawColumnCell = grdOdhodiDrawColumnCell
    OnEnter = grdOdhodiEnter
    OnTitleClick = grdOdhodiTitleClick
    Columns = <
      item
        Expanded = False
        FieldName = 'IMEGOSTA'
        Title.Caption = 'Ime gosta'
        Width = 180
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'PROSTOR_ID'
        Title.Color = clHighlightText
        Width = 44
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'PRIPADNOST'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'STATUS_CRM'
        Title.Caption = 'Status gosta'
        Width = 140
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'OZNAKA'
        Title.Caption = 'Dr'#382'ava'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NAZIV'
        Title.Caption = 'Storitev'
        Width = 145
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Cenik'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'SKUPINA'
        Title.Caption = 'Skupina'
        Width = 145
        Visible = True
      end
      item
        Alignment = taLeftJustify
        Expanded = False
        FieldName = 'REZERVACIJA_ID'
        Title.Caption = 'Rezervacija'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DatumPrih'
        Title.Caption = 'Prihod'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NOSILEC'
        Title.Caption = 'Gostitelj'
        Width = 150
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'TIP_OBROK_O'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'PRIJAVLJEN'
        Title.Caption = 'Prijavljen'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Dolg'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Znesek_prosti'
        Title.Caption = 'Zn.posami'#269'nih'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Placilo'
        Title.Caption = 'Na'#269'in pla'#269'ila'
        Width = 180
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'OPOMBA'
        Title.Caption = 'Opomba'
        Width = 180
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Koristi'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Placa'
        Title.Caption = 'Pla'#269'ano'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Popust'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'OpisRacuna'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'PRIJAVA_ID'
        Visible = True
      end>
  end
  object pnlGlava: TPanel
    Left = 0
    Top = 0
    Width = 1057
    Height = 201
    Align = alTop
    TabOrder = 0
    object Label16: TLabel
      Left = 65
      Top = 93
      Width = 39
      Height = 16
      Caption = 'Prikaz:'
    end
    object Label2: TLabel
      Left = 67
      Top = 41
      Width = 37
      Height = 16
      Caption = 'Obrat:'
    end
    object Label3: TLabel
      Left = 62
      Top = 66
      Width = 42
      Height = 16
      Caption = 'Datum:'
    end
    object Label11: TLabel
      Left = 36
      Top = 123
      Width = 68
      Height = 16
      Caption = 'Od skupine:'
    end
    object Label12: TLabel
      Left = 37
      Top = 149
      Width = 67
      Height = 16
      Caption = 'Do skupine:'
    end
    object Label13: TLabel
      Left = 655
      Top = 122
      Width = 81
      Height = 16
      Caption = '(F2 - seznam)'
    end
    object Label14: TLabel
      Left = 24
      Top = 174
      Width = 80
      Height = 16
      Caption = 'Prikaz gostov:'
    end
    object lblVezaniObrati: TLabel
      Left = 578
      Top = 41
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
    object rgOblika: TRadioGroup
      Left = 110
      Top = 90
      Width = 300
      Height = 26
      Columns = 3
      DefaultHeaderFont = False
      HeaderFont.Charset = DEFAULT_CHARSET
      HeaderFont.Color = clWindowText
      HeaderFont.Height = -1
      HeaderFont.Name = 'Tahoma'
      HeaderFont.Style = []
      ItemIndex = 0
      Items.Strings = (
        'Vsi gosti'
        'Individualni'
        'Agencijski')
      TabOrder = 2
    end
    object rgPrikaz: TRadioGroup
      Left = 110
      Top = 171
      Width = 300
      Height = 26
      Columns = 2
      DefaultHeaderFont = False
      HeaderFont.Charset = DEFAULT_CHARSET
      HeaderFont.Color = clWindowText
      HeaderFont.Height = -1
      HeaderFont.Name = 'Tahoma'
      HeaderFont.Style = []
      ItemIndex = 0
      Items.Strings = (
        'Samo prijavljeni'
        'Vsi gosti')
      TabOrder = 7
    end
    object EditObrat: TEdit
      Left = 110
      Top = 38
      Width = 300
      Height = 24
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      Text = 'EditObrat'
    end
    object EditDatum: TMaskEdit
      Left = 110
      Top = 64
      Width = 123
      Height = 24
      AutoSelect = False
      EditMask = '!99/99/0000;1; '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      MaxLength = 10
      ParentFont = False
      TabOrder = 1
      Text = '  .  .    '
      OnExit = EditDatumExit
    end
    object edOdKred: TEdit
      Left = 110
      Top = 119
      Width = 90
      Height = 24
      ReadOnly = True
      TabOrder = 3
      OnKeyDown = edOdKredKeyDown
    end
    object NazivOdKred: TEdit
      Left = 206
      Top = 119
      Width = 443
      Height = 24
      Enabled = False
      TabOrder = 4
    end
    object edDoKred: TEdit
      Left = 110
      Top = 145
      Width = 90
      Height = 24
      ReadOnly = True
      TabOrder = 5
      OnKeyDown = edDoKredKeyDown
    end
    object NazivDoKred: TEdit
      Left = 206
      Top = 145
      Width = 443
      Height = 24
      Enabled = False
      TabOrder = 6
    end
    object Panel1: TPanel
      Left = 1
      Top = 1
      Width = 1055
      Height = 34
      Align = alTop
      Caption = 'Saldo Gostov v Odhodu'
      Color = 12477460
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentBackground = False
      ParentFont = False
      TabOrder = 8
    end
    object cbVsiVezaniObrati: TCheckBox
      Left = 432
      Top = 42
      Width = 121
      Height = 17
      TabStop = False
      Caption = 'Vsi vezani obrati'
      Checked = True
      State = cbChecked
      TabOrder = 9
      OnClick = cbVsiVezaniObratiClick
    end
  end
  object pnlGumbi: TPanel
    Left = 0
    Top = 671
    Width = 1057
    Height = 37
    Align = alBottom
    TabOrder = 3
    DesignSize = (
      1057
      37)
    object btnCancel: TBitBtn
      Left = 972
      Top = 6
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Zapri'
      Kind = bkCancel
      NumGlyphs = 2
      TabOrder = 0
    end
    object btnTiskaj: TBitBtn
      Left = 11
      Top = 6
      Width = 75
      Height = 25
      Caption = '&Tiskaj'
      ImageIndex = 271
      Images = frmStylesRcp.IkoneRcp
      NumGlyphs = 2
      TabOrder = 1
      OnClick = btnTiskajClick
    end
    object btnTiskajStor: TBitBtn
      Left = 92
      Top = 6
      Width = 134
      Height = 25
      Caption = 'Tiskaj - storitve'
      ImageIndex = 271
      Images = frmStylesRcp.IkoneRcp
      NumGlyphs = 2
      TabOrder = 2
      OnClick = btnTiskajStorClick
    end
  end
  object pnlSkupaj: TPanel
    Left = 0
    Top = 614
    Width = 1057
    Height = 57
    Align = alBottom
    TabOrder = 2
    object Label7: TLabel
      Left = 8
      Top = 26
      Width = 79
      Height = 16
      Caption = #352'T. GOSTOV:'
    end
    object Label4: TLabel
      Left = 328
      Top = 26
      Width = 48
      Height = 16
      Caption = 'SKUPAJ:'
    end
    object Label5: TLabel
      Left = 384
      Top = 5
      Width = 55
      Height = 16
      Caption = 'Kori'#353#269'eno'
    end
    object Label6: TLabel
      Left = 464
      Top = 5
      Width = 44
      Height = 16
      Caption = 'Pla'#269'ano'
    end
    object Label8: TLabel
      Left = 544
      Top = 5
      Width = 41
      Height = 16
      Caption = 'Popusti'
    end
    object Label9: TLabel
      Left = 624
      Top = 5
      Width = 25
      Height = 16
      Caption = 'Dolg'
    end
    object Label10: TLabel
      Left = 704
      Top = 5
      Width = 79
      Height = 16
      Caption = 'Zn.posami'#269'ne'
    end
    object Label15: TLabel
      Left = 185
      Top = 26
      Width = 53
      Height = 16
      Caption = #352'T. SOB:'
    end
    object SkupajKoristi: TEdit
      Left = 384
      Top = 22
      Width = 73
      Height = 24
      TabStop = False
      ReadOnly = True
      TabOrder = 0
      Text = '0'
    end
    object SkupajPlaca: TEdit
      Left = 464
      Top = 22
      Width = 73
      Height = 24
      TabStop = False
      ReadOnly = True
      TabOrder = 1
      Text = '0'
    end
    object SkupajPopust: TEdit
      Left = 544
      Top = 22
      Width = 73
      Height = 24
      TabStop = False
      ReadOnly = True
      TabOrder = 2
      Text = '0'
    end
    object SkupajDolg: TEdit
      Left = 624
      Top = 22
      Width = 73
      Height = 24
      TabStop = False
      ReadOnly = True
      TabOrder = 3
      Text = '0'
    end
    object SkupajGostov: TEdit
      Left = 93
      Top = 22
      Width = 65
      Height = 24
      TabStop = False
      ReadOnly = True
      TabOrder = 4
      Text = '0'
    end
    object SkupajPosam: TEdit
      Left = 704
      Top = 22
      Width = 73
      Height = 24
      TabStop = False
      ReadOnly = True
      TabOrder = 5
      Text = '0'
    end
    object SkupajSob: TEdit
      Left = 244
      Top = 22
      Width = 65
      Height = 24
      TabStop = False
      ReadOnly = True
      TabOrder = 6
      Text = '0'
    end
  end
  object sqlSaldoOdhodi: TFDQuery
    OnCalcFields = sqlSaldoOdhodiCalcFields
    OnFilterRecord = sqlSaldoOdhodiFilterRecord
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      
        'SELECT PRIJAVA.PRIJAVA_ID, GOST.NAZIV as ImeGosta, PREMESTITEV.P' +
        'ROSTOR_ID, PREMESTITEV.TIP_PROSTOR_ID, PREMESTITEV.POGODBA_ID,'
      
        '       STORITEV.NAZIV, DRZAVA.OZNAKA, PARTNER.NAZIV as Skupina, ' +
        'PRIJAVA.REZERVACIJA_ID,'
      
        '       PRIJAVA.DAT_PRI, PRIJAVA.DAT_ODH, PRIJAVA.TIP_OBROK_O, PR' +
        'IJAVA.PRIJAVLJEN,'
      '       sum(decode(PREMEST.OBLIKA_STORITVE,'
      
        '                  1, Trunc(PREMEST.DAT_KON)-Trunc(PREMEST.DAT_ZA' +
        'C),'
      #9#9'  decode(PREMEST.VRSTA_STORITVE,'
      
        '                         4, Trunc(PREMEST.DAT_KON)-Trunc(PREMEST' +
        '.DAT_ZAC),'
      '                         PREMEST.KOLICINA))'
      
        '           * decode(PREMEST.VALUTA_ID,:VValuta,PREMEST.CENA_SIT,' +
        'PREMEST.CENA_VLT))  as Znes_posamicnih,'
      '       PRIJAVA.OPOMBA, PRIJAVA.PRIPADNOST, '
      
        '       PLACNIK.PLACNIK, PLACNIK.TIP_PLACILO, PLACNIK.DOKUMENT, O' +
        'SEBJE.NAZIV NOSILEC,'
      
        '       decode(GOST.STALNOST,1,null,decode(STATUS_GOSTA.NAZIV,'#39'Ot' +
        'rok'#39',null,STATUS_GOSTA.NAZIV)) as Status,'
      
        '       GOST.CRM, GOST.NIVO_CLANSTVA, GOST.WRM, GOST.TIP_STALNOST' +
        'I_ID, GOST.STEVILO_BIVANJ'
      
        'FROM PRIJAVA, PREMESTITEV, STORITEV, TIP_GOST, GOST, STATUS_GOST' +
        'A, DRZAVA, PARTNER, OSEBJE, PREMESTITEV PREMEST,'
      
        '    (select REZERVACIJA.REZERVACIJA_ID, PARTNER.NAZIV PLACNIK, P' +
        'LACILO.TIP_PLACILO,REZERVACIJA.DOKUMENT'
      '       from REZERVACIJA,PLACILO,PARTNER'
      '      where REZERVACIJA.NAR_PARTNER_ID=PARTNER.PARTNER_ID(+)'
      '        and REZERVACIJA.PLACILO_ID=PLACILO.TIP_PLACILO_ID(+)'
      '    ) PLACNIK'
      'WHERE GOST.STALNOST = STATUS_GOSTA.STATUS_GOSTA_ID(+) and'
      '      PRIJAVA.GOST_ID = GOST.GOST_ID(+) AND'
      '      PRIJAVA.NOSILEC_ID = OSEBJE.OSEBA_ID(+) AND'
      '      PRIJAVA.SKUPINA_ID = PARTNER.PARTNER_ID(+) AND'
      '      PRIJAVA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID AND'
      '      GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID AND'
      '      PRIJAVA.REZERVACIJA_ID = PLACNIK.REZERVACIJA_ID(+) AND'
      '      PRIJAVA.PRIJAVA_ID = PREMESTITEV.PRIJAVA_ID  AND'
      '      PREMESTITEV.STORITEV_ID = STORITEV.STORITEV_ID AND'
      '      PREMESTITEV.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE AND'
      '      PREMESTITEV.VRSTA_STORITVE = 3  AND'
      '      PREMESTITEV.STATUS = '#39'A'#39' AND'
      '      PRIJAVA.PRIJAVLJEN <> '#39'S'#39' AND'
      '      nvl(PRIJAVA.SKUPINA_ID,0) >= :OdKred AND'
      '      nvl(PRIJAVA.SKUPINA_ID,0) <= :DoKred AND'
      '      PRIJAVA.OBRAT_ID =:Obrat AND'
      '      PRIJAVA.DAT_ODH =:Datum AND'
      '      PRIJAVA.PRIJAVA_ID = PREMEST.PRIJAVA_ID(+)  AND'
      '      1 = PREMEST.NAC_OBR_STORITEV(+)  AND'
      '      0 = PREMEST.IZPIS_DANE(+) AND'
      '      PREMEST.RACUN_ZAP_PLACILO(+) is NULL AND'
      '      4 <= PREMEST.VRSTA_STORITVE(+) AND'
      '      TIP_GOST.NAC_OBR_STORITEV<>:Tip'
      
        'GROUP BY PRIJAVA.PRIJAVA_ID, GOST.NAZIV, PREMESTITEV.PROSTOR_ID,' +
        'PREMESTITEV.TIP_PROSTOR_ID, PREMESTITEV.POGODBA_ID,'
      
        '       STORITEV.NAZIV, DRZAVA.OZNAKA, PARTNER.NAZIV , PRIJAVA.RE' +
        'ZERVACIJA_ID,'
      
        '       PRIJAVA.DAT_PRI, PRIJAVA.DAT_ODH, PRIJAVA.TIP_OBROK_O, PR' +
        'IJAVA.PRIJAVLJEN,PREMEST.PRIJAVA_ID,'
      
        '       PRIJAVA.OPOMBA, PLACNIK.PLACNIK, PLACNIK.TIP_PLACILO,PLAC' +
        'NIK.DOKUMENT, OSEBJE.NAZIV,'
      
        '       decode(GOST.STALNOST,1,null,decode(STATUS_GOSTA.NAZIV,'#39'Ot' +
        'rok'#39',null,STATUS_GOSTA.NAZIV)),'
      
        '       PRIJAVA.PRIPADNOST, GOST.CRM, GOST.NIVO_CLANSTVA, GOST.WR' +
        'M, GOST.TIP_STALNOSTI_ID, GOST.STEVILO_BIVANJ'
      'ORDER BY PREMESTITEV.PROSTOR_ID')
    Left = 256
    Top = 24
    ParamData = <
      item
        Name = 'VValuta'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'OdKred'
        DataType = ftInteger
        ParamType = ptInput
        Value = 0
      end
      item
        Name = 'DoKred'
        DataType = ftInteger
        ParamType = ptInput
        Value = 9999999
      end
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
        Value = 2101011
      end
      item
        Name = 'Datum'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 37061d
      end
      item
        Name = 'Tip'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object sqlSaldoOdhodiPRIJAVA_ID: TFloatField
      DisplayLabel = 'Prijava'
      FieldName = 'PRIJAVA_ID'
    end
    object sqlSaldoOdhodiPROSTOR_ID: TFloatField
      DisplayLabel = 'Soba'
      FieldName = 'PROSTOR_ID'
    end
    object sqlSaldoOdhodiOZNAKA: TStringField
      DisplayLabel = 'Oznaka'
      FieldName = 'OZNAKA'
      Size = 5
    end
    object sqlSaldoOdhodiDAT_PRI: TDateTimeField
      DisplayLabel = 'Prihod'
      FieldName = 'DAT_PRI'
    end
    object sqlSaldoOdhodiDAT_ODH: TDateTimeField
      DisplayLabel = 'Odhod'
      FieldName = 'DAT_ODH'
    end
    object sqlSaldoOdhodiTIP_OBROK_O: TStringField
      DisplayLabel = 'Kon'#269'a z'
      FieldName = 'TIP_OBROK_O'
      Size = 1
    end
    object sqlSaldoOdhodiPRIJAVLJEN: TStringField
      FieldName = 'PRIJAVLJEN'
      Size = 1
    end
    object sqlSaldoOdhodiDatumPrih: TDateTimeField
      FieldKind = fkCalculated
      FieldName = 'DatumPrih'
      Calculated = True
    end
    object sqlSaldoOdhodiKoristi: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Koristi'
      LookupDataSet = dmListe.sql_Obr_vse_sobe
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlSaldoOdhodiPlaca: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Placa'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlSaldoOdhodiPopust: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Popust'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlSaldoOdhodiDolg: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Dolg'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlSaldoOdhodiOpisRacuna: TStringField
      FieldKind = fkCalculated
      FieldName = 'OpisRacuna'
      Calculated = True
    end
    object sqlSaldoOdhodiZNES_POSAMICNIH: TFloatField
      FieldName = 'ZNES_POSAMICNIH'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlSaldoOdhodiREZERVACIJA_ID: TFloatField
      FieldName = 'REZERVACIJA_ID'
    end
    object sqlSaldoOdhodiOPOMBA: TStringField
      FieldName = 'OPOMBA'
      Size = 255
    end
    object sqlSaldoOdhodiIMEGOSTA: TStringField
      FieldName = 'IMEGOSTA'
      Size = 50
    end
    object sqlSaldoOdhodiSKUPINA: TStringField
      FieldName = 'SKUPINA'
      Size = 80
    end
    object sqlSaldoOdhodiZnesek_prosti: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Znesek_prosti'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlSaldoOdhodiPlacilo: TStringField
      DisplayWidth = 40
      FieldKind = fkCalculated
      FieldName = 'Placilo'
      Size = 40
      Calculated = True
    end
    object sqlSaldoOdhodiTIP_PROSTOR_ID: TFloatField
      FieldName = 'TIP_PROSTOR_ID'
    end
    object sqlSaldoOdhodiNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 30
    end
    object sqlSaldoOdhodiPLACNIK: TStringField
      FieldName = 'PLACNIK'
      Size = 80
    end
    object sqlSaldoOdhodiTIP_PLACILO: TStringField
      FieldName = 'TIP_PLACILO'
    end
    object sqlSaldoOdhodiDOKUMENT: TStringField
      FieldName = 'DOKUMENT'
      Size = 30
    end
    object sqlSaldoOdhodiPOGODBA_ID: TFloatField
      FieldName = 'POGODBA_ID'
    end
    object sqlSaldoOdhodiCenik: TStringField
      DisplayWidth = 20
      FieldKind = fkCalculated
      FieldName = 'Cenik'
      Size = 30
      Calculated = True
    end
    object sqlSaldoOdhodiNOSILEC: TStringField
      FieldName = 'NOSILEC'
      Size = 50
    end
    object sqlSaldoOdhodiSTATUS: TStringField
      FieldName = 'STATUS'
      Size = 30
    end
    object sqlSaldoOdhodiCRM: TFloatField
      FieldName = 'CRM'
    end
    object sqlSaldoOdhodiNIVO_CLANSTVA: TFloatField
      FieldName = 'NIVO_CLANSTVA'
    end
    object sqlSaldoOdhodiSTATUS_CRM: TStringField
      FieldKind = fkCalculated
      FieldName = 'STATUS_CRM'
      Calculated = True
    end
    object sqlSaldoOdhodiPRIPADNOST: TStringField
      DisplayLabel = 'Pripadnost'
      FieldName = 'PRIPADNOST'
      Size = 10
    end
    object sqlSaldoOdhodiWRM: TStringField
      FieldName = 'WRM'
      Size = 1
    end
    object sqlSaldoOdhodiSTEVILO_BIVANJ: TFloatField
      FieldName = 'STEVILO_BIVANJ'
    end
    object sqlSaldoOdhodiTIP_STALNOSTI_ID: TFloatField
      FieldName = 'TIP_STALNOSTI_ID'
      Origin = 'TIP_STALNOSTI_ID'
    end
  end
  object dssqlSaldoOdhodi: TDataSource
    DataSet = sqlSaldoOdhodi
    Left = 344
    Top = 24
  end
  object sqlRacun: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'select RACUN_ID,DATUM_RACUNA,HOTEL_PROST,OBRAT_ID,'
      '       ZNESEK_RACUNA,DOLG_RACUNA,'
      
        '       VR_PROC_POPUST_1,VR_PROC_POPUST_2,VR_PROC_POPUST_3,VR_PRO' +
        'C_POPUST_4,'
      
        '       ZNESEK_POPUST_1,ZNESEK_POPUST_2,ZNESEK_POPUST_3,ZNESEK_PO' +
        'PUST_4'
      'from RACUNI'
      'where (STATUS = 1 or STATUS = 2) and'
      '      PRIJAVA_ID = :Prijava')
    Left = 500
    Top = 26
    ParamData = <
      item
        Name = 'Prijava'
        DataType = ftInteger
      end>
    object sqlRacunRACUN_ID: TFloatField
      FieldName = 'RACUN_ID'
    end
    object sqlRacunDATUM_RACUNA: TDateTimeField
      FieldName = 'DATUM_RACUNA'
    end
    object sqlRacunZNESEK_RACUNA: TFloatField
      FieldName = 'ZNESEK_RACUNA'
    end
    object sqlRacunDOLG_RACUNA: TFloatField
      FieldName = 'DOLG_RACUNA'
    end
    object sqlRacunVR_PROC_POPUST_1: TFloatField
      FieldName = 'VR_PROC_POPUST_1'
    end
    object sqlRacunVR_PROC_POPUST_2: TFloatField
      FieldName = 'VR_PROC_POPUST_2'
    end
    object sqlRacunVR_PROC_POPUST_3: TFloatField
      FieldName = 'VR_PROC_POPUST_3'
    end
    object sqlRacunVR_PROC_POPUST_4: TFloatField
      FieldName = 'VR_PROC_POPUST_4'
    end
    object sqlRacunZNESEK_POPUST_1: TFloatField
      FieldName = 'ZNESEK_POPUST_1'
    end
    object sqlRacunZNESEK_POPUST_2: TFloatField
      FieldName = 'ZNESEK_POPUST_2'
    end
    object sqlRacunZNESEK_POPUST_3: TFloatField
      FieldName = 'ZNESEK_POPUST_3'
    end
    object sqlRacunZNESEK_POPUST_4: TFloatField
      FieldName = 'ZNESEK_POPUST_4'
    end
    object sqlRacunHOTEL_PROST: TFloatField
      FieldName = 'HOTEL_PROST'
    end
    object sqlRacunOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
    end
  end
  object sqlRacunPrij: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'select RACUN_ID'
      'from RACUN_PRIJAVE'
      'where STATUS <> 3 and'
      '      PRIJAVA_ID = :Prijava'
      '')
    Left = 556
    Top = 26
    ParamData = <
      item
        Name = 'Prijava'
        DataType = ftInteger
      end>
  end
  object sqlPrijava: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'select VRSTA_STORITVE,PRIJAVLJEN,STATUS,NAC_OBR_STORITEV,'
      '       DAT_ZAC,DAT_KON,OBLIKA_STORITVE,'
      '       CENA_SIT,CENA_VLT,VALUTA_ID,KOLICINA'
      'from PREMESTITEV'
      'where PRIJAVLJEN <> '#39'S'#39' and'
      '      PRIJAVA_ID = :Prijava'
      '')
    Left = 488
    Top = 88
    ParamData = <
      item
        Name = 'Prijava'
        DataType = ftInteger
      end>
    object sqlPrijavaVRSTA_STORITVE: TFloatField
      FieldName = 'VRSTA_STORITVE'
    end
    object sqlPrijavaPRIJAVLJEN: TStringField
      FieldName = 'PRIJAVLJEN'
      Size = 1
    end
    object sqlPrijavaSTATUS: TStringField
      FieldName = 'STATUS'
      Size = 1
    end
    object sqlPrijavaNAC_OBR_STORITEV: TFloatField
      FieldName = 'NAC_OBR_STORITEV'
    end
    object sqlPrijavaDAT_ZAC: TDateTimeField
      FieldName = 'DAT_ZAC'
    end
    object sqlPrijavaDAT_KON: TDateTimeField
      FieldName = 'DAT_KON'
    end
    object sqlPrijavaCENA_SIT: TFloatField
      FieldName = 'CENA_SIT'
    end
    object sqlPrijavaKOLICINA: TFloatField
      FieldName = 'KOLICINA'
    end
    object sqlPrijavaCENA_VLT: TFloatField
      FieldName = 'CENA_VLT'
    end
    object sqlPrijavaVALUTA_ID: TFloatField
      FieldName = 'VALUTA_ID'
    end
    object sqlPrijavaOBLIKA_STORITVE: TFloatField
      FieldName = 'OBLIKA_STORITVE'
    end
  end
  object sqlSO_mssql: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      
        'SELECT PRIJAVA.PRIJAVA_ID, GOST.NAZIV as ImeGosta, PREMESTITEV.P' +
        'ROSTOR_ID,PREMESTITEV.TIP_PROSTOR_ID, PREMESTITEV.POGODBA_ID,'
      
        '       STORITEV.NAZIV, DRZAVA.OZNAKA, PARTNER.NAZIV as Skupina, ' +
        'PRIJAVA.REZERVACIJA_ID,'
      
        '       PRIJAVA.DAT_PRI, PRIJAVA.DAT_ODH, PRIJAVA.TIP_OBROK_O, PR' +
        'IJAVA.PRIJAVLJEN,'
      
        '       sum(CASE WHEN PREMEST.OBLIKA_STORITVE=1 OR PREMEST.VRSTA_' +
        'STORITVE <= 4'
      
        '                THEN ROUND(CAST(PREMEST.DAT_KON AS FLOAT),0,1) -' +
        'ROUND(CAST(PREMEST.DAT_ZAC AS FLOAT),0,1)'
      '                ELSE PREMEST.KOLICINA'
      '                END'
      
        '           * CASE WHEN PREMEST.VALUTA_ID = :VValuta THEN PREMEST' +
        '.CENA_SIT ELSE PREMEST.CENA_VLT END)  as Znes_posamicnih,'
      '       PRIJAVA.OPOMBA, PRIJAVA.PRIPADNOST,'
      
        '       PLACNIK.PLACNIK, PLACNIK.TIP_PLACILO, PLACNIK.DOKUMENT, O' +
        'SEBJE.NAZIV NOSILEC,'
      
        '       case when GOST.STALNOST=1 then null else case when STATUS' +
        '_GOSTA.NAZIV='#39'Otrok'#39' then null else STATUS_GOSTA.NAZIV end end a' +
        's Status,'
      
        '       GOST.CRM, GOST.NIVO_CLANSTVA, GOST.WRM, GOST.TIP_STALNOST' +
        'I_ID, GOST.STEVILO_BIVANJ'
      
        'FROM  PRIJAVA LEFT OUTER JOIN GOST ON PRIJAVA.GOST_ID = GOST.GOS' +
        'T_ID'
      
        '              LEFT OUTER JOIN STATUS_GOSTA ON GOST.STALNOST = ST' +
        'ATUS_GOSTA.STATUS_GOSTA_ID'
      
        '              LEFT OUTER JOIN OSEBJE ON PRIJAVA.NOSILEC_ID = OSE' +
        'BJE.OSEBA_ID'
      
        '              LEFT OUTER JOIN PARTNER ON PRIJAVA.SKUPINA_ID = PA' +
        'RTNER.PARTNER_ID'
      
        '              LEFT OUTER JOIN PREMESTITEV PREMEST ON PRIJAVA.PRI' +
        'JAVA_ID = PREMEST.PRIJAVA_ID'
      
        '                                      AND 4 <= PREMEST.VRSTA_STO' +
        'RITVE'
      
        '                                      AND PREMEST.RACUN_ZAP_PLAC' +
        'ILO is NULL'
      
        '                                      AND 1 = PREMEST.NAC_OBR_ST' +
        'ORITEV'
      '                                      AND 0 = PREMEST.IZPIS_DANE'
      
        '              LEFT OUTER JOIN (select REZERVACIJA.REZERVACIJA_ID' +
        ', PARTNER.NAZIV PLACNIK, PLACILO.TIP_PLACILO, REZERVACIJA.DOKUME' +
        'NT'
      
        '                                 from REZERVACIJA LEFT OUTER JOI' +
        'N PARTNER ON REZERVACIJA.NAR_PARTNER_ID=PARTNER.PARTNER_ID'
      
        '                                                  LEFT OUTER JOI' +
        'N PLACILO ON REZERVACIJA.PLACILO_ID=PLACILO.TIP_PLACILO_ID'
      
        '                               ) PLACNIK ON PRIJAVA.REZERVACIJA_' +
        'ID = PLACNIK.REZERVACIJA_ID,'
      'PREMESTITEV, STORITEV, TIP_GOST, DRZAVA'
      'WHERE'
      '      PRIJAVA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID AND'
      '      GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID AND'
      '      PRIJAVA.PRIJAVA_ID = PREMESTITEV.PRIJAVA_ID  AND'
      '      PREMESTITEV.STORITEV_ID = STORITEV.STORITEV_ID AND'
      '      PREMESTITEV.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE AND'
      '      PREMESTITEV.VRSTA_STORITVE = 3  AND'
      '      PREMESTITEV.STATUS = '#39'A'#39' AND'
      '      PRIJAVA.PRIJAVLJEN <> '#39'S'#39' AND'
      '      ISNULL(PRIJAVA.SKUPINA_ID,0) >= :OdKred AND'
      '      ISNULL(PRIJAVA.SKUPINA_ID,0) <= :DoKred AND'
      '      PRIJAVA.OBRAT_ID :VezaniObrazi_replace AND'
      '      PRIJAVA.DAT_ODH =:Datum AND'
      '      TIP_GOST.NAC_OBR_STORITEV<>:Tip'
      
        'GROUP BY PRIJAVA.PRIJAVA_ID, GOST.NAZIV, PREMESTITEV.PROSTOR_ID,' +
        'PREMESTITEV.TIP_PROSTOR_ID, PREMESTITEV.POGODBA_ID,'
      
        '       STORITEV.NAZIV, DRZAVA.OZNAKA, PARTNER.NAZIV , PRIJAVA.RE' +
        'ZERVACIJA_ID,'
      
        '       PRIJAVA.DAT_PRI, PRIJAVA.DAT_ODH, PRIJAVA.TIP_OBROK_O, PR' +
        'IJAVA.PRIJAVLJEN,PREMEST.PRIJAVA_ID,'
      '       PRIJAVA.OPOMBA, PRIJAVA.PRIPADNOST,'
      
        '       PLACNIK.PLACNIK, PLACNIK.TIP_PLACILO,PLACNIK.DOKUMENT, OS' +
        'EBJE.NAZIV,'
      
        '       case when GOST.STALNOST=1 then null else case when STATUS' +
        '_GOSTA.NAZIV='#39'Otrok'#39' then null else STATUS_GOSTA.NAZIV end end,'
      
        '       GOST.CRM, GOST.NIVO_CLANSTVA, GOST.WRM, GOST.TIP_STALNOST' +
        'I_ID, GOST.STEVILO_BIVANJ')
    Left = 656
    Top = 78
    ParamData = <
      item
        Name = 'VValuta'
        ParamType = ptInput
      end
      item
        Name = 'OdKred'
        DataType = ftInteger
        ParamType = ptInput
        Value = 0
      end
      item
        Name = 'DoKred'
        DataType = ftInteger
        ParamType = ptInput
        Value = 9999999
      end
      item
        Name = 'VEZANIOBRAZI_REPLACE'
        ParamType = ptInput
      end
      item
        Name = 'Datum'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 37061d
      end
      item
        Name = 'Tip'
        ParamType = ptInput
      end>
  end
  object sqlSO_osn: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      
        'SELECT PRIJAVA.PRIJAVA_ID, GOST.NAZIV as ImeGosta, PREMESTITEV.P' +
        'ROSTOR_ID, PREMESTITEV.TIP_PROSTOR_ID, PREMESTITEV.POGODBA_ID,'
      
        '       STORITEV.NAZIV, DRZAVA.OZNAKA, PARTNER.NAZIV as Skupina, ' +
        'PRIJAVA.REZERVACIJA_ID,'
      
        '       PRIJAVA.DAT_PRI, PRIJAVA.DAT_ODH, PRIJAVA.TIP_OBROK_O, PR' +
        'IJAVA.PRIJAVLJEN,'
      
        '       sum(CASE WHEN PREMEST.OBLIKA_STORITVE = 1 OR PREMEST.VRST' +
        'A_STORITVE <= 4'
      
        '                THEN Trunc(PREMEST.DAT_KON) - Trunc(PREMEST.DAT_' +
        'ZAC)'
      '                ELSE PREMEST.KOLICINA'
      '                END'
      
        '           * CASE WHEN PREMEST.VALUTA_ID = :VValuta THEN PREMEST' +
        '.CENA_SIT ELSE PREMEST.CENA_VLT END)  as Znes_posamicnih,'
      '       PRIJAVA.OPOMBA, PRIJAVA.PRIPADNOST,'
      
        '       PLACNIK.NAZIV PLACNIK, PLACILO.TIP_PLACILO, REZERVACIJA.D' +
        'OKUMENT,'
      '       OSEBJE.NAZIV NOSILEC,'
      
        '       decode(GOST.STALNOST,1,null,decode(STATUS_GOSTA.NAZIV,'#39'Ot' +
        'rok'#39',null,STATUS_GOSTA.NAZIV)) as Status,'
      
        '       GOST.CRM, GOST.NIVO_CLANSTVA, GOST.WRM, GOST.TIP_STALNOST' +
        'I_ID, GOST.STEVILO_BIVANJ'
      'FROM  PRIJAVA'
      
        '      inner join PREMESTITEV on PREMESTITEV.PRIJAVA_ID = PRIJAVA' +
        '.PRIJAVA_ID'
      '                            and PREMESTITEV.VRSTA_STORITVE = 3'
      '                            and PREMESTITEV.STATUS = '#39'A'#39
      
        '      inner join STORITEV on STORITEV.STORITEV_ID = PREMESTITEV.' +
        'STORITEV_ID'
      
        '                         and STORITEV.VRSTA_STORITVE = PREMESTIT' +
        'EV.VRSTA_STORITVE'
      
        '      inner join TIP_GOST on TIP_GOST.TIP_GOST_ID = PRIJAVA.TIP_' +
        'GOST_ID'
      '      left outer join GOST ON GOST.GOST_ID = PRIJAVA.GOST_ID'
      
        '      left outer join DRZAVA on DRZAVA.DRZAVA_ID = GOST.DRZAVA_I' +
        'D'
      
        '      left outer join STATUS_GOSTA ON GOST.STALNOST = STATUS_GOS' +
        'TA.STATUS_GOSTA_ID'
      
        '      left outer join OSEBJE ON PRIJAVA.NOSILEC_ID = OSEBJE.OSEB' +
        'A_ID'
      
        '      left outer join PARTNER ON PRIJAVA.SKUPINA_ID = PARTNER.PA' +
        'RTNER_ID'
      
        '      left outer join PREMESTITEV PREMEST ON PREMEST.PRIJAVA_ID ' +
        '= PRIJAVA.PRIJAVA_ID'
      
        '                                         and PREMEST.VRSTA_STORI' +
        'TVE >= 4'
      
        '                                         and PREMEST.RACUN_ZAP_P' +
        'LACILO IS NULL'
      
        '                                         and PREMEST.NAC_OBR_STO' +
        'RITEV = 1'
      
        '                                         and PREMEST.IZPIS_DANE ' +
        '= 0'
      
        '      left outer join REZERVACIJA on REZERVACIJA.REZERVACIJA_ID ' +
        '= PRIJAVA.REZERVACIJA_ID'
      
        '      left outer join REZERV_DOLOCILA on REZERV_DOLOCILA.REZERVA' +
        'CIJA_ID = PRIJAVA.REZERVACIJA_ID'
      
        '                                     and REZERV_DOLOCILA.DOLOCIL' +
        'O_ID = PRIJAVA.POSTAVKA_ID'
      
        '      left outer join PLACILO on REZERVACIJA.PLACILO_ID=PLACILO.' +
        'TIP_PLACILO_ID'
      
        '      left outer join PARTNER PLACNIK on PLACNIK.PARTNER_ID = co' +
        'alesce(REZERV_DOLOCILA.NAR_PARTNER_ID,REZERVACIJA.NAR_PARTNER_ID' +
        ')'
      'WHERE'
      '      PRIJAVA.OBRAT_ID :VezaniObrazi_replace AND'
      '      trunc(PRIJAVA.DATUM_ODHODA) =:Datum AND'
      '      --PRIJAVA.DAT_ODH =:Datum AND'
      '      PRIJAVA.PRIJAVLJEN <> '#39'S'#39' AND'
      '      nvl(PRIJAVA.SKUPINA_ID,0) >= :OdKred AND'
      '      nvl(PRIJAVA.SKUPINA_ID,0) <= :DoKred AND'
      '      TIP_GOST.NAC_OBR_STORITEV<>:Tip'
      
        'GROUP BY PRIJAVA.PRIJAVA_ID, GOST.NAZIV, PREMESTITEV.PROSTOR_ID,' +
        'PREMESTITEV.TIP_PROSTOR_ID, PREMESTITEV.POGODBA_ID,'
      
        '       STORITEV.NAZIV, DRZAVA.OZNAKA, PARTNER.NAZIV , PRIJAVA.RE' +
        'ZERVACIJA_ID,'
      
        '       PRIJAVA.DAT_PRI, PRIJAVA.DAT_ODH, PRIJAVA.TIP_OBROK_O, PR' +
        'IJAVA.PRIJAVLJEN,PREMEST.PRIJAVA_ID,'
      '       PRIJAVA.OPOMBA, PRIJAVA.PRIPADNOST,'
      '       PLACNIK.NAZIV, PLACILO.TIP_PLACILO, REZERVACIJA.DOKUMENT,'
      '       OSEBJE.NAZIV,'
      
        '       decode(GOST.STALNOST,1,null,decode(STATUS_GOSTA.NAZIV,'#39'Ot' +
        'rok'#39',null,STATUS_GOSTA.NAZIV)),'
      
        '       GOST.CRM, GOST.NIVO_CLANSTVA, GOST.WRM, GOST.TIP_STALNOST' +
        'I_ID, GOST.STEVILO_BIVANJ')
    Left = 654
    Top = 22
    ParamData = <
      item
        Name = 'VValuta'
        ParamType = ptInput
      end
      item
        Name = 'VEZANIOBRAZI_REPLACE'
        ParamType = ptInput
      end
      item
        Name = 'Datum'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 37061d
      end
      item
        Name = 'OdKred'
        DataType = ftInteger
        ParamType = ptInput
        Value = 0
      end
      item
        Name = 'DoKred'
        DataType = ftInteger
        ParamType = ptInput
        Value = 9999999
      end
      item
        Name = 'Tip'
        DataType = ftInteger
        ParamType = ptInput
      end>
  end
  object sqlStoritveGosta: TFDQuery
    OnCalcFields = sqlStoritveGostaCalcFields
    MasterSource = dssqlSaldoOdhodi
    MasterFields = 'PRIJAVA_ID'
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select PREMESTITEV.VRSTA_STORITVE,PREMESTITEV.STORITEV_ID,'
      
        '       VRSTA_STORITVE.NAZIV as Vrsta,STORITEV.NAZIV as Storitev,' +
        ' TARIFA.DAVEK_PROC,'
      '       SUM(decode(sign(PREMESTITEV.VRSTA_STORITVE-4),'
      '                  1,decode(PREMESTITEV.OBLIKA_STORITVE,'
      
        '                           1, Trunc(PREMESTITEV.DAT_KON)-Trunc(P' +
        'REMESTITEV.DAT_ZAC),'
      '                           PREMESTITEV.KOLICINA),'
      
        '                  Trunc(PREMESTITEV.DAT_KON)-Trunc(PREMESTITEV.D' +
        'AT_ZAC)'
      '                  )) as Kolicina,'
      '       sum(decode(sign(PREMESTITEV.VRSTA_STORITVE-4),'
      '                  1,decode(PREMESTITEV.OBLIKA_STORITVE,'
      
        '                           1, Trunc(PREMESTITEV.DAT_KON)-Trunc(P' +
        'REMESTITEV.DAT_ZAC),'
      '                           PREMESTITEV.KOLICINA),'
      
        '                  Trunc(PREMESTITEV.DAT_KON)-Trunc(PREMESTITEV.D' +
        'AT_ZAC)'
      '                  )'
      
        '           * decode(PREMESTITEV.VALUTA_ID,:VValuta,PREMESTITEV.C' +
        'ENA_SIT,PREMESTITEV.CENA_VLT)) as Znesek,'
      '       PREMESTITEV.VALUTA_ID,VALUTA.OZNAKA,'
      '      PREMESTITEV.NAC_OBR_STORITEV,'
      
        '      PREMESTITEV.RACUN_ID_PLACILO||'#39'/'#39'||RACUN_ZAP_PLACILO as RA' +
        'CUN_PLACILO'
      'from PREMESTITEV,VRSTA_STORITVE,STORITEV,VALUTA,TARIFA'
      'where STORITEV.TARIFA_ID = TARIFA.TARIFA_ID(+) and'
      
        '      PREMESTITEV.VRSTA_STORITVE = VRSTA_STORITVE.VRSTA_STORITVE' +
        '(+) and'
      '      PREMESTITEV.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE and'
      '      PREMESTITEV.STORITEV_ID = STORITEV.STORITEV_ID(+) and'
      '      PREMESTITEV.VALUTA_ID = VALUTA.VALUTA_ID and'
      '      PREMESTITEV.PRIJAVA_ID = :PRIJAVA_ID'
      'group by PREMESTITEV.PRIJAVA_ID,'
      '         PREMESTITEV.VRSTA_STORITVE,PREMESTITEV.STORITEV_ID,'
      '         VRSTA_STORITVE.NAZIV,STORITEV.NAZIV,TARIFA.DAVEK_PROC,'
      '         PREMESTITEV.VALUTA_ID,VALUTA.OZNAKA,'
      '         PREMESTITEV.NAC_OBR_STORITEV,'
      '         PREMESTITEV.RACUN_ID_PLACILO||'#39'/'#39'||RACUN_ZAP_PLACILO'
      'order by PREMESTITEV.VRSTA_STORITVE,PREMESTITEV.STORITEV_ID'
      '')
    Left = 748
    Top = 26
    ParamData = <
      item
        Name = 'VValuta'
        DataType = ftInteger
      end
      item
        Name = 'PRIJAVA_ID'
        DataType = ftFloat
      end>
    object sqlStoritveGostaVRSTA_STORITVE: TFloatField
      FieldName = 'VRSTA_STORITVE'
    end
    object sqlStoritveGostaSTORITEV_ID: TFloatField
      FieldName = 'STORITEV_ID'
    end
    object sqlStoritveGostaVRSTA: TStringField
      FieldName = 'VRSTA'
      Size = 30
    end
    object sqlStoritveGostaSTORITEV: TStringField
      FieldName = 'STORITEV'
      Size = 30
    end
    object sqlStoritveGostaKOLICINA: TFloatField
      FieldName = 'KOLICINA'
    end
    object sqlStoritveGostaZNESEK: TFloatField
      FieldName = 'ZNESEK'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlStoritveGostaObracun: TStringField
      FieldKind = fkCalculated
      FieldName = 'Obracun'
      Calculated = True
    end
    object sqlStoritveGostaCena: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Cena'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlStoritveGostaDAVEK_PROC: TFloatField
      FieldName = 'DAVEK_PROC'
    end
    object sqlStoritveGostaVALUTA_ID: TFloatField
      FieldName = 'VALUTA_ID'
    end
    object sqlStoritveGostaOZNAKA: TStringField
      FieldName = 'OZNAKA'
      Size = 5
    end
    object sqlStoritveGostaNAC_OBR_STORITEV: TFloatField
      FieldName = 'NAC_OBR_STORITEV'
    end
    object sqlStoritveGostaRACUN_PLACILO: TStringField
      FieldName = 'RACUN_PLACILO'
      Size = 81
    end
    object sqlStoritveGostaOsnova: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Osnova'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlStoritveGostaV_Davek: TFloatField
      FieldKind = fkCalculated
      FieldName = 'V_Davek'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
  end
  object sqlStoritveGosta_mssql: TFDQuery
    OnCalcFields = sqlStoritveGostaCalcFields
    MasterSource = dssqlSaldoOdhodi
    MasterFields = 'PRIJAVA_ID'
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select PREMESTITEV.VRSTA_STORITVE,PREMESTITEV.STORITEV_ID,'
      
        '       VRSTA_STORITVE.NAZIV as Vrsta,STORITEV.NAZIV as Storitev,' +
        ' TARIFA.DAVEK_PROC,'
      
        '       SUM( CASE WHEN PREMESTITEV.VRSTA_STORITVE<=3 OR PREMESTIT' +
        'EV.OBLIKA_STORITVE = 1'
      
        '                  THEN ROUND(CAST(PREMESTITEV.DAT_KON AS FLOAT),' +
        '0,1)  - ROUND(CAST(PREMESTITEV.DAT_ZAC AS FLOAT),0,1)'
      '                 ELSE PREMESTITEV.KOLICINA END ) as Kolicina,'
      
        '       sum( CASE WHEN PREMESTITEV.VRSTA_STORITVE<=3 OR PREMESTIT' +
        'EV.OBLIKA_STORITVE = 1'
      
        '                 THEN ROUND(CAST(PREMESTITEV.DAT_KON AS FLOAT),0' +
        ',1)  - ROUND(CAST(PREMESTITEV.DAT_ZAC AS FLOAT),0,1)'
      '                 ELSE PREMESTITEV.KOLICINA END'
      
        '            * CASE PREMESTITEV.VALUTA_ID WHEN :VValuta THEN PREM' +
        'ESTITEV.CENA_SIT  ELSE PREMESTITEV.CENA_VLT END ) as Znesek,'
      '       PREMESTITEV.VALUTA_ID,VALUTA.OZNAKA,'
      '      PREMESTITEV.NAC_OBR_STORITEV,'
      
        '      Cast(PREMESTITEV.RACUN_ID_PLACILO as Char)+'#39'/'#39'+Cast(PREMES' +
        'TITEV.RACUN_ZAP_PLACILO as Char) as RACUN_PLACILO'
      'from PREMESTITEV'
      
        '     LEFT OUTER JOIN VRSTA_STORITVE ON PREMESTITEV.VRSTA_STORITV' +
        'E=VRSTA_STORITVE.VRSTA_STORITVE'
      
        #9'  LEFT OUTER JOIN STORITEV ON PREMESTITEV.VRSTA_STORITVE = STOR' +
        'ITEV.VRSTA_STORITVE'
      
        #9'                          and PREMESTITEV.STORITEV_ID=STORITEV.' +
        'STORITEV_ID'
      #9'  LEFT OUTER JOIN TARIFA ON STORITEV.TARIFA_ID=TARIFA.TARIFA_ID'
      #9'  inner join VALUTA ON PREMESTITEV.VALUTA_ID = VALUTA.VALUTA_ID'
      'WHERE PREMESTITEV.PRIJAVA_ID = :PRIJAVA_ID'
      'group by PREMESTITEV.PRIJAVA_ID,'
      '         PREMESTITEV.VRSTA_STORITVE,PREMESTITEV.STORITEV_ID,'
      '         VRSTA_STORITVE.NAZIV,STORITEV.NAZIV,TARIFA.DAVEK_PROC,'
      '         PREMESTITEV.VALUTA_ID,VALUTA.OZNAKA,'
      '         PREMESTITEV.NAC_OBR_STORITEV,'
      
        '         Cast(PREMESTITEV.RACUN_ID_PLACILO as Char)+'#39'/'#39'+Cast(PRE' +
        'MESTITEV.RACUN_ZAP_PLACILO as Char)'
      'order by PREMESTITEV.VRSTA_STORITVE,PREMESTITEV.STORITEV_ID')
    Left = 868
    Top = 18
    ParamData = <
      item
        Name = 'VValuta'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'PRIJAVA_ID'
        DataType = ftFloat
        ParamType = ptInput
      end>
  end
end
