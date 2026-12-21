object frmAvansniRacuni: TfrmAvansniRacuni
  Left = 181
  Top = 49
  Caption = 'Pregled Avansnih Ra'#269'unov'
  ClientHeight = 495
  ClientWidth = 841
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = True
  Position = poScreenCenter
  WindowState = wsMaximized
  PixelsPerInch = 96
  TextHeight = 13
  object StatusBar1: TStatusBar
    Left = 0
    Top = 476
    Width = 841
    Height = 19
    Panels = <>
  end
  object pnlGumbi: TPanel
    Left = 0
    Top = 433
    Width = 841
    Height = 43
    Align = alBottom
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 1
    object btnCancel: TBitBtn
      Left = 440
      Top = 8
      Width = 75
      Height = 25
      Kind = bkCancel
      NumGlyphs = 2
      TabOrder = 0
    end
    object btnTiskaj: TBitBtn
      Left = 312
      Top = 8
      Width = 75
      Height = 25
      Caption = 'Tiskaj'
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
      TabOrder = 1
      OnClick = btnTiskajClick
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
  end
  object pnlGlava: TPanel
    Left = 0
    Top = 0
    Width = 841
    Height = 193
    Align = alTop
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    object Label2: TLabel
      Left = 59
      Top = 45
      Width = 32
      Height = 16
      Caption = 'Obrat'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label3: TLabel
      Left = 54
      Top = 110
      Width = 37
      Height = 16
      Caption = 'Avansi'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label4: TLabel
      Left = 28
      Top = 166
      Width = 63
      Height = 16
      Caption = 'Od datuma'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label5: TLabel
      Left = 253
      Top = 166
      Width = 62
      Height = 16
      Caption = 'Do datuma'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label6: TLabel
      Left = 56
      Top = 80
      Width = 35
      Height = 16
      Caption = 'Oblika'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object rgObdobje: TRadioGroup
      Left = 97
      Top = 127
      Width = 344
      Height = 33
      Columns = 2
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ItemIndex = 0
      Items.Strings = (
        'PREJETA AKONTACIJA'
        'KORI'#352#268'ENA AKONTACIJA')
      ParentFont = False
      TabOrder = 6
      OnClick = rgObdobjeClick
    end
    object rgKoristiAvans: TRadioGroup
      Left = 97
      Top = 96
      Width = 344
      Height = 33
      Columns = 3
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ItemIndex = 0
      Items.Strings = (
        'NEKORI'#352#268'ENI'
        'KORI'#352#268'ENI'
        'VSI')
      ParentFont = False
      TabOrder = 1
    end
    object rgS_A: TRadioGroup
      Left = 97
      Top = 66
      Width = 344
      Height = 33
      Columns = 2
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ItemIndex = 0
      Items.Strings = (
        'SINTETI'#268'NO'
        'ANALITI'#268'NO')
      ParentFont = False
      TabOrder = 4
    end
    object EditObrat: TEdit
      Left = 97
      Top = 42
      Width = 344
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
    object EditDatumDo: TMaskEdit
      Left = 321
      Top = 163
      Width = 120
      Height = 24
      AutoSelect = False
      Enabled = False
      EditMask = '!99/99/0000;1; '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      MaxLength = 10
      ParentFont = False
      TabOrder = 3
      Text = '  .  .    '
      OnExit = EditDatumDoExit
    end
    object cbObdobje: TCheckBox
      Left = 28
      Top = 140
      Width = 63
      Height = 17
      Alignment = taLeftJustify
      Caption = 'Obdobje'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 5
      OnClick = cbObdobjeClick
    end
    object EditDatumOd: TMaskEdit
      Left = 97
      Top = 163
      Width = 120
      Height = 24
      AutoSelect = False
      Enabled = False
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
      OnExit = EditDatumOdExit
    end
    object Panel4: TPanel
      Left = 1
      Top = 1
      Width = 839
      Height = 32
      Align = alTop
      Caption = 'Pregled Avansnih Ra'#269'unov'
      Color = 12477460
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentBackground = False
      ParentFont = False
      TabOrder = 7
    end
  end
  object pnlSkupaj: TPanel
    Left = 0
    Top = 392
    Width = 841
    Height = 41
    Align = alBottom
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 3
    object Label7: TLabel
      Left = 448
      Top = 16
      Width = 43
      Height = 16
      Caption = 'SKUPAJ'
    end
    object SkupniZnesek: TMaskEdit
      Left = 496
      Top = 12
      Width = 100
      Height = 24
      Alignment = taRightJustify
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      Text = '0,00'
    end
    object SkupniIzkori: TMaskEdit
      Left = 604
      Top = 12
      Width = 100
      Height = 24
      Alignment = taRightJustify
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
      Text = '0,00'
    end
    object SkupniOdprto: TMaskEdit
      Left = 710
      Top = 12
      Width = 100
      Height = 24
      Alignment = taRightJustify
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 2
      Text = '0,00'
    end
    object Panel1: TPanel
      Left = 0
      Top = 0
      Width = 361
      Height = 41
      TabOrder = 3
      object Label14: TLabel
        Left = 9
        Top = 13
        Width = 59
        Height = 16
        Caption = 'Iskanje po'
      end
      object edtSearch: TEdit
        Left = 218
        Top = 11
        Width = 121
        Height = 24
        CharCase = ecUpperCase
        Enabled = False
        TabOrder = 1
      end
      object cbSearch: TComboBox
        Left = 74
        Top = 11
        Width = 126
        Height = 24
        Style = csDropDownList
        Color = clBtnFace
        Ctl3D = False
        DropDownCount = 4
        ParentCtl3D = False
        TabOrder = 0
        TabStop = False
        OnChange = cbSearchChange
        Items.Strings = (
          'imenu gosta'
          #353'tevilki av. ra'#269'una'
          #353'tevilki rezervacije'
          #353'tevilki rec.ra'#269'una')
      end
    end
  end
  object wwDBGrid1: TwwDBGrid
    Left = 0
    Top = 193
    Width = 841
    Height = 199
    Selected.Strings = (
      'DOKUMENT_ID'#9'10'#9'Dokument'#9'F'
      'RACUN_ID'#9'10'#9'Av. ra'#269'un'#9'F'
      'DATUM_RACUNA'#9'12'#9'Datum ra'#269'una'#9'F'
      'REZERVACIJA_ID'#9'10'#9'Rezervacija'#9'F'
      'DATUM_OD'#9'12'#9'Datum prihoda'#9'F'
      'NAZIV_GOST'#9'30'#9'Pla'#269'nik'#9'F'
      'VREDNOST'#9'12'#9'Vrednost'#9'F'
      'IZKORISCENO'#9'12'#9'Izkori'#353#269'eno'#9'F'
      'ODPRTO'#9'12'#9'Odprto'#9'F'
      'Dokument'#9'10'#9'Ra'#269'un'#9'F'
      'DAT_RACUNA'#9'12'#9'Dat. pla'#269'/izkor.'#9'F'
      'IME_GOSTA'#9'30'#9'Ime gosta'#9'F'
      'NAZIV'#9'30'#9'Naziv akontacije'#9'F'
      'DAVEK_PROC'#9'7'#9'Procent'#9'F'
      'ZNESEK'#9'12'#9'Znesek'#9'F'
      'NETO'#9'12'#9'Neto'#9'F'
      'DDV'#9'12'#9'Davek'#9'F')
    IniAttributes.Delimiter = ';;'
    IniAttributes.UnicodeIniFile = False
    TitleColor = clBtnFace
    FixedCols = 0
    ShowHorzScrollBar = True
    Align = alClient
    BorderStyle = bsNone
    DataSource = dsAvRacuni
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    Options = [dgEditing, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit, dgWordWrap]
    ParentFont = False
    TabOrder = 4
    TitleAlignment = taLeftJustify
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -13
    TitleFont.Name = 'Tahoma'
    TitleFont.Style = []
    TitleLines = 1
    TitleButtons = False
    OnEnter = wwDBGrid1Enter
    OnKeyPress = wwDBGrid1KeyPress
  end
  object sqlAvRacuni: TFDQuery
    OnCalcFields = sqlAvRacuniCalcFields
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select RACUNI.RACUN_ID,RACUNI.DOKUMENT_ID,Trunc(RACUNI.DATUM_RAC' +
        'UNA) as DATUM_RACUNA, '#39'1'#39' as VRSTA,'
      
        '       RACUNI_PLACILA.REZERVACIJA_ID,RACUNI.DATUM_OD,RACUNI.NAZI' +
        'V_GOST,RACUNI.ZNESEK_RACUNA as VREDNOST,'
      
        '       RACUNI.ZNESEK_RACUNA + AKONT.ZNESEK as IZKORISCENO, AKONT' +
        '.ZNESEK as ODPRTO,'
      
        '       0.0 as RAC_ID, 0.0 as RAC_ZAP,  RPAD('#39' '#39', 40) as IME_GOST' +
        'A, SysDate as DAT_RACUNA,'
      
        '       RPAD('#39' '#39', 30) as NAZIV, 0.0 as DAVEK_PROC, 0.0 as ZNESEK,' +
        ' 0.0 as NETO'
      'from RACUNI, RACUNI_PLACILA,'
      
        '     (select VEZA_ID, sum(KOLICINA*CENA_SIT) as ZNESEK from RACU' +
        'N_STORITVE'
      '      where VEZA_ID is not null'
      #9'    and STATUS<>3'
      '      group by VEZA_ID'
      '     ) AKONT'
      'where RACUNI.RACUN_ID = RACUNI_PLACILA.RACUN_ID'
      '  and RACUNI.RACUN_ZAP = RACUNI_PLACILA.RACUN_ZAP'
      '  and RACUNI.RACUN_ID = AKONT.VEZA_ID'
      '  and RACUNI.VRSTA = 1'
      '  and RACUNI.STATUS <> 3'
      '--  and AKONT.ZNESEK <> 0'
      '')
    Left = 784
    Top = 38
    object sqlAvRacuniDOKUMENT_ID: TStringField
      DisplayLabel = 'Dokument'
      DisplayWidth = 10
      FieldName = 'DOKUMENT_ID'
    end
    object sqlAvRacuniRACUN_ID: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Av. ra'#269'un'
      DisplayWidth = 10
      FieldName = 'RACUN_ID'
    end
    object sqlAvRacuniDATUM_RACUNA: TDateTimeField
      DisplayLabel = 'Datum ra'#269'una'
      DisplayWidth = 12
      FieldName = 'DATUM_RACUNA'
    end
    object sqlAvRacuniREZERVACIJA_ID: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Rezervacija'
      DisplayWidth = 10
      FieldName = 'REZERVACIJA_ID'
    end
    object sqlAvRacuniDATUM_OD: TDateTimeField
      DisplayLabel = 'Datum prihoda'
      DisplayWidth = 12
      FieldName = 'DATUM_OD'
    end
    object sqlAvRacuniNAZIV_GOST: TStringField
      DisplayLabel = 'Pla'#269'nik'
      DisplayWidth = 30
      FieldName = 'NAZIV_GOST'
      Size = 50
    end
    object sqlAvRacuniVREDNOST: TFloatField
      DisplayLabel = 'Vrednost'
      DisplayWidth = 12
      FieldName = 'VREDNOST'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlAvRacuniIZKORISCENO: TFloatField
      DisplayLabel = 'Izkori'#353#269'eno'
      DisplayWidth = 12
      FieldName = 'IZKORISCENO'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlAvRacuniODPRTO: TFloatField
      DisplayLabel = 'Odprto'
      DisplayWidth = 12
      FieldName = 'ODPRTO'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlAvRacuniDokument: TStringField
      DisplayLabel = 'Ra'#269'un'
      DisplayWidth = 10
      FieldKind = fkCalculated
      FieldName = 'Dokument'
      Calculated = True
    end
    object sqlAvRacuniDAT_RACUNA: TDateTimeField
      DisplayLabel = 'Dat. pla'#269'/izkor.'
      DisplayWidth = 12
      FieldName = 'DAT_RACUNA'
    end
    object sqlAvRacuniIME_GOSTA: TStringField
      DisplayLabel = 'Ime gosta'
      DisplayWidth = 30
      FieldName = 'IME_GOSTA'
      Size = 40
    end
    object sqlAvRacuniNAZIV: TStringField
      DisplayLabel = 'Naziv akontacije'
      DisplayWidth = 30
      FieldName = 'NAZIV'
      Size = 30
    end
    object sqlAvRacuniDAVEK_PROC: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Procent'
      DisplayWidth = 7
      FieldName = 'DAVEK_PROC'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlAvRacuniZNESEK: TFloatField
      DisplayLabel = 'Znesek'
      DisplayWidth = 12
      FieldName = 'ZNESEK'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlAvRacuniNETO: TFloatField
      DisplayLabel = 'Neto'
      DisplayWidth = 12
      FieldName = 'NETO'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlAvRacuniDDV: TFloatField
      DisplayLabel = 'Davek'
      DisplayWidth = 12
      FieldKind = fkCalculated
      FieldName = 'DDV'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlAvRacuniRAC_ID: TFloatField
      FieldName = 'RAC_ID'
      Visible = False
    end
    object sqlAvRacuniRAC_ZAP: TFloatField
      FieldName = 'RAC_ZAP'
      Visible = False
    end
    object sqlAvRacuniVRSTA: TStringField
      FieldName = 'VRSTA'
      Visible = False
      Size = 1
    end
  end
  object dsAvRacuni: TwwDataSource
    DataSet = sqlAvRacuni
    Left = 552
    Top = 40
  end
  object sqlAvR_sint: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select RACUNI.RACUN_ID,RACUNI.DOKUMENT_ID,Trunc(RACUNI.DATUM_RAC' +
        'UNA) as DATUM_RACUNA, '#39'1'#39' as VRSTA,'
      
        '       RACUNI_PLACILA.REZERVACIJA_ID,RACUNI.DATUM_OD,RACUNI.NAZI' +
        'V_GOST,RACUNI.ZNESEK_RACUNA as VREDNOST,'
      
        '       RACUNI.ZNESEK_RACUNA - AK.ZNESEK as IZKORISCENO, AK.ZNESE' +
        'K as ODPRTO,'
      
        '       0.0 as RAC_ID, 0.0 as RAC_ZAP, RPAD('#39' '#39', 40) as IME_GOSTA' +
        ', SysDate as DAT_RACUNA,'
      
        '       RPAD('#39' '#39', 30) as NAZIV, 0.0 as DAVEK_PROC, 0.0 as ZNESEK,' +
        ' 0.0 as NETO'
      'from RACUNI, RACUNI_PLACILA,'
      
        '     (select VEZA_ID, sum(KOLICINA*CENA_SIT) as ZNESEK from RACU' +
        'N_STORITVE'
      '      where VEZA_ID is not null'
      #9'    and STATUS<>3'
      '      group by VEZA_ID'
      '     ) AK'
      'where RACUNI.RACUN_ID = RACUNI_PLACILA.RACUN_ID'
      '  and RACUNI.RACUN_ZAP = RACUNI_PLACILA.RACUN_ZAP'
      '  and RACUNI.RACUN_ID = AK.VEZA_ID'
      '  and RACUNI.VRSTA = 1'
      '  and RACUNI.STATUS <> 3')
    Left = 642
    Top = 42
  end
  object sqlAvR_anal: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select RACUNI.RACUN_ID,RACUNI.DOKUMENT_ID,Trunc(RACUNI.DATUM_RAC' +
        'UNA) as DATUM_RACUNA, AKONT.VRSTA,'
      
        '       RACUNI_PLACILA.REZERVACIJA_ID,RACUNI.DATUM_OD,RACUNI.NAZI' +
        'V_GOST,RACUNI.ZNESEK_RACUNA as VREDNOST,'
      
        '       RACUNI.ZNESEK_RACUNA - AK.ZNESEK as IZKORISCENO, AK.ZNESE' +
        'K as ODPRTO,'
      
        '       AKONT.RACUN_ID as RAC_ID, AKONT.RACUN_ZAP as RAC_ZAP, AKO' +
        'NT.IME_GOSTA, AKONT.DAT_RACUNA,'
      '       AKONT.NAZIV, AKONT.DAVEK_PROC, AKONT.ZNESEK, AKONT.NETO'
      'from RACUNI, RACUNI_PLACILA,'
      
        '     (select VEZA_ID, sum(KOLICINA*CENA_SIT) as ZNESEK from RACU' +
        'N_STORITVE'
      '      where VEZA_ID is not null'
      #9'    and STATUS<>3'
      '      group by VEZA_ID'
      '     ) AK,'
      
        '     (select RACUN_STORITVE.VEZA_ID, RACUN_STORITVE.RACUN_ID, RA' +
        'CUN_STORITVE.RACUN_ZAP, RACUNI.VRSTA,'
      
        '             SUBSTR(decode(nvl(RACUNI.GOST_ID,0),0,RACUNI.NAZIV_' +
        'GOST,GOST.NAZIV),1,40) as IME_GOSTA,'
      
        '             Trunc(RACUNI.DATUM_RACUNA) as DAT_RACUNA, SUBSTR(ST' +
        'ORITEV.NAZIV,1,30) as NAZIV, RACUN_STORITVE.DAVEK_PROC,'
      
        '             (RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) a' +
        's ZNESEK,'
      
        '             (RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT)*1' +
        '00/(100+RACUN_STORITVE.DAVEK_PROC) as NETO'
      '      from RACUN_STORITVE, RACUNI, STORITEV, GOST'
      '      where RACUNI.GOST_ID = GOST.GOST_ID(+)'
      
        '        and RACUN_STORITVE.VRSTA_STORITVE = STORITEV.VRSTA_STORI' +
        'TVE'
      '        and RACUN_STORITVE.STORITEV_ID = STORITEV.STORITEV_ID'
      '        and RACUN_STORITVE.RACUN_ID = RACUNI.RACUN_ID'
      '        and RACUN_STORITVE.RACUN_ZAP = RACUNI.RACUN_ZAP'
      '        and RACUN_STORITVE.VEZA_ID is not null'
      '        and RACUN_STORITVE.STATUS<>3'
      '           ) AKONT'
      '           where RACUNI.RACUN_ID = RACUNI_PLACILA.RACUN_ID'
      '  and RACUNI.RACUN_ZAP = RACUNI_PLACILA.RACUN_ZAP'
      '  and RACUNI.RACUN_ID = AK.VEZA_ID'
      '  and RACUNI.RACUN_ID = AKONT.VEZA_ID'
      '  and RACUNI.VRSTA = 1'
      '  and RACUNI.STATUS <> 3')
    Left = 714
    Top = 42
  end
end
