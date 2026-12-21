object frmRezerv_kreditor: TfrmRezerv_kreditor
  Left = 69
  Top = 25
  Caption = 'Prihodi skupin po dnevih'
  ClientHeight = 426
  ClientWidth = 900
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poScreenCenter
  WindowState = wsMaximized
  TextHeight = 13
  object StatusBar1: TStatusBar
    Left = 0
    Top = 407
    Width = 900
    Height = 19
    Panels = <>
    ExplicitTop = 406
    ExplicitWidth = 896
  end
  object pnlGumbi: TPanel
    Left = 0
    Top = 370
    Width = 900
    Height = 37
    Align = alBottom
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 3
    ExplicitTop = 364
    DesignSize = (
      900
      37)
    object btnCancel: TBitBtn
      Left = 816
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
      Left = 87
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
    object BitBtn1: TBitBtn
      Left = 6
      Top = 6
      Width = 75
      Height = 25
      Caption = 'Excel'
      ImageIndex = 153
      Images = frmStylesRcp.IkoneRcp
      TabOrder = 2
      OnClick = BitBtn1Click
    end
  end
  object pnlGlava: TPanel
    Left = 0
    Top = 0
    Width = 900
    Height = 99
    Align = alTop
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    object Label4: TLabel
      Left = 26
      Top = 72
      Width = 68
      Height = 16
      Caption = 'Od datuma:'
    end
    object Label5: TLabel
      Left = 213
      Top = 72
      Width = 67
      Height = 16
      Caption = 'Do datuma:'
    end
    object Label14: TLabel
      Left = 27
      Top = 42
      Width = 67
      Height = 16
      Caption = 'Destinacija:'
    end
    object EditDatumOd: TMaskEdit
      Left = 100
      Top = 69
      Width = 103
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
      Left = 286
      Top = 69
      Width = 101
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
    object cbDestinac: TComboBox
      Left = 100
      Top = 39
      Width = 287
      Height = 24
      Style = csDropDownList
      DropDownCount = 10
      TabOrder = 0
      OnChange = cbDestinacChange
    end
    object Panel4: TPanel
      Left = 1
      Top = 1
      Width = 898
      Height = 32
      Align = alTop
      Caption = 'Prihodi skupin po dnevih'
      Color = 12477460
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentBackground = False
      ParentFont = False
      TabOrder = 3
      ExplicitWidth = 894
    end
  end
  object pnlSkupaj: TPanel
    Left = 0
    Top = 329
    Width = 900
    Height = 41
    Align = alBottom
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    ExplicitTop = 322
    ExplicitWidth = 896
    object Label2: TLabel
      Left = 110
      Top = 14
      Width = 52
      Height = 16
      Caption = 'SKUPAJ -'
    end
    object Label11: TLabel
      Left = 175
      Top = 14
      Width = 45
      Height = 16
      Caption = #352't. sob:'
    end
    object Label12: TLabel
      Left = 304
      Top = 14
      Width = 52
      Height = 16
      Caption = #352't. oseb:'
    end
    object Label13: TLabel
      Left = 439
      Top = 14
      Width = 65
      Height = 16
      Caption = #352't. no'#269'itev:'
    end
    object SkupGostov: TEdit
      Left = 362
      Top = 12
      Width = 60
      Height = 24
      Enabled = False
      TabOrder = 0
    end
    object SkupNocitev: TEdit
      Left = 510
      Top = 11
      Width = 60
      Height = 24
      Enabled = False
      TabOrder = 1
    end
    object SkupSob: TEdit
      Left = 226
      Top = 11
      Width = 60
      Height = 24
      Enabled = False
      TabOrder = 2
    end
  end
  object grdRez_kred: TDBGrid
    Left = 0
    Top = 99
    Width = 900
    Height = 230
    Align = alClient
    BorderStyle = bsNone
    DataSource = dsRez_kred
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
    ParentFont = False
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -13
    TitleFont.Name = 'Tahoma'
    TitleFont.Style = []
    OnEnter = grdRez_kredEnter
    Columns = <
      item
        Expanded = False
        FieldName = 'OBRAT'
        Width = 154
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DATUM_ZAC'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DATUM_KON'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'KOLIKO_DNI'
        Width = 26
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'PARTNER'
        Width = 180
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'REZERVACIJA_ID'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'POSREDNIK'
        Width = 180
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'IME_SKUPINE'
        Width = 180
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NAZIV_TG'
        Width = 140
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NAZIV_TP'
        Width = 140
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'OZNAKA'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'TIP_OBROK_P'
        Title.Caption = 'Z. obrok'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'ENA'
        Title.Caption = '1/1'
        Width = 40
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DVA'
        Title.Caption = '1/2'
        Width = 40
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'VEC'
        Width = 40
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'KOLIKO_SOB'
        Width = 40
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'KOLIKO_OSEB'
        Width = 40
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'KOLIKO_NOCI'
        Width = 40
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'STATUS'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DAT_OPCIJA'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NOSILEC'
        Title.Caption = 'Nosilec'
        Visible = True
      end>
  end
  object sqlRez_kred: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select STR_MESTO.NAZIV as Obrat,'
      '       REZERV_DOLOCILA.DATUM_ZAC,REZERV_DOLOCILA.DATUM_KON,'
      
        '       REZERV_DOLOCILA.DATUM_KON-REZERV_DOLOCILA.DATUM_ZAC as KO' +
        'LIKO_DNI,'
      '       nvl(PARTNER.NAZIV,'#39' individualni'#39') as PARTNER,'
      '       REZERV_DOLOCILA.REZERVACIJA_ID,'
      '       POSREDNIK.NAZIV as POSREDNIK,'
      '       decode(REZERV_DOLOCILA.TIP_GOST_ID,'
      '              :TG_Skup, REZERV_DOLOCILA.NAZIV_OSEBA,'
      '              null) as IME_SKUPINE,'
      
        '       TIP_GOST.NAZIV as NAZIV_TG, TIP_PROGRAM.NAZIV as NAZIV_TP' +
        ','
      '       DRZAVA.OZNAKA,'
      '       REZERV_DOLOCILA.TIP_OBROK_P,'
      
        '       SUM(decode(sign(REZERV_DOLOCILA.KOLIKO_SOB-REZERV_DOLOCIL' +
        'A.KOLIKO_OSEB),0, REZERV_DOLOCILA.KOLIKO_SOB, 0)) AS ENA,'
      
        '       SUM(decode(sign(REZERV_DOLOCILA.KOLIKO_SOB-REZERV_DOLOCIL' +
        'A.KOLIKO_OSEB),-1,'
      
        '                  decode(sign((REZERV_DOLOCILA.KOLIKO_OSEB/2)-RE' +
        'ZERV_DOLOCILA.KOLIKO_SOB),1, 0, REZERV_DOLOCILA.KOLIKO_SOB), 0))' +
        ' AS DVA,'
      
        '       SUM(decode(sign(REZERV_DOLOCILA.KOLIKO_SOB-(REZERV_DOLOCI' +
        'LA.KOLIKO_OSEB/2)),-1, REZERV_DOLOCILA.KOLIKO_SOB, 0)) AS VEC,'
      '       SUM(REZERV_DOLOCILA.KOLIKO_SOB) as KOLIKO_SOB,'
      '       SUM(REZERV_DOLOCILA.KOLIKO_OSEB) as KOLIKO_OSEB,'
      
        '       SUM((REZERV_DOLOCILA.DATUM_KON-REZERV_DOLOCILA.DATUM_ZAC)' +
        '*REZERV_DOLOCILA.KOLIKO_OSEB) as KOLIKO_NOCI,'
      '       REZERVACIJA.STATUS, REZERVACIJA.DAT_OPCIJA,'
      '       OSEBJE.NAZIV as NOSILEC'
      
        'from REZERVACIJA,REZERV_DOLOCILA, STR_MESTO,TIP_GOST,TIP_PROGRAM' +
        ',PARTNER,DRZAVA,OSEBJE, DESTINACIJE,'
      '     (select POGODBA.POGODBA_ID, PARTNER.NAZIV'
      '        from POGODBA, PARTNER'
      
        '      where nvl(POGODBA.NAR_PARTNER_ID,POGODBA.POG_PARTNER_ID) =' +
        ' PARTNER.PARTNER_ID) POSREDNIK'
      'where REZERV_DOLOCILA.OBRAT_ID = STR_MESTO.STR_MESTO_ID and'
      '      REZERV_DOLOCILA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+) and'
      
        '      REZERV_DOLOCILA.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_I' +
        'D(+) and'
      '      REZERV_DOLOCILA.DRZAVA_ID = DRZAVA.DRZAVA_ID(+) and'
      '      REZERVACIJA.NOSILEC_ID = OSEBJE.OSEBA_ID(+) and'
      '      REZERVACIJA.POGODBA_ID = POSREDNIK.POGODBA_ID(+) and'
      '      REZERVACIJA.PARTNER_ID = PARTNER.PARTNER_ID(+) and'
      
        '      REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_I' +
        'D and'
      '      nvl(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'S'#39' and'
      '      nvl(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'V'#39' and'
      '      REZERV_DOLOCILA.DATUM_ZAC >= :DOd and'
      '      REZERV_DOLOCILA.DATUM_ZAC <= :DDo and'
      
        '      REZERV_DOLOCILA.OBRAT_ID between DESTINACIJE.STRM_ID_OD an' +
        'd DESTINACIJE.STRM_ID_DO and'
      '      (DESTINACIJE.DESTINACIJA_ID = :Destinac or 0 = :Destinac)'
      'group by REZERV_DOLOCILA.OBRAT_ID,STR_MESTO.NAZIV,'
      '         nvl(PARTNER.NAZIV,'#39' individualni'#39'),'
      '       REZERV_DOLOCILA.REZERVACIJA_ID,'
      '         REZERV_DOLOCILA.NAZIV_OSEBA,'
      '         POSREDNIK.NAZIV,'
      #9' REZERV_DOLOCILA.TIP_GOST_ID,TIP_GOST.NAZIV,'
      
        #9' REZERV_DOLOCILA.TIP_PROGRAM_ID,TIP_PROGRAM.NAZIV, DRZAVA.OZNAK' +
        'A,'
      
        '         REZERV_DOLOCILA.DATUM_ZAC,REZERV_DOLOCILA.DATUM_KON,REZ' +
        'ERV_DOLOCILA.TIP_OBROK_P,'
      
        '         REZERVACIJA.STATUS, REZERVACIJA.DAT_OPCIJA, OSEBJE.NAZI' +
        'V'
      'order by REZERV_DOLOCILA.DATUM_ZAC,'
      '         REZERV_DOLOCILA.OBRAT_ID,'
      '         nvl(PARTNER.NAZIV,'#39' individualni'#39'),'
      #9' REZERV_DOLOCILA.TIP_GOST_ID,'
      '         REZERV_DOLOCILA.TIP_PROGRAM_ID')
    Left = 572
    Top = 56
    ParamData = <
      item
        Name = 'TG_Skup'
        DataType = ftInteger
        ParamType = ptInput
        Value = 4
      end
      item
        Name = 'DOd'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 39083d
      end
      item
        Name = 'DDo'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 39173d
      end
      item
        Name = 'Destinac'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object sqlRez_kredOBRAT: TStringField
      DisplayLabel = 'Obrat'
      FieldName = 'OBRAT'
      Size = 30
    end
    object sqlRez_kredDATUM_ZAC: TDateTimeField
      DisplayLabel = 'Prihod'
      FieldName = 'DATUM_ZAC'
    end
    object sqlRez_kredDATUM_KON: TDateTimeField
      DisplayLabel = 'Odhod'
      FieldName = 'DATUM_KON'
    end
    object sqlRez_kredKOLIKO_DNI: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Dni'
      FieldName = 'KOLIKO_DNI'
    end
    object sqlRez_kredPARTNER: TStringField
      DisplayLabel = 'Skupina'
      FieldName = 'PARTNER'
      Size = 80
    end
    object sqlRez_kredREZERVACIJA_ID: TFloatField
      DisplayLabel = 'Rezervacija'
      FieldName = 'REZERVACIJA_ID'
    end
    object sqlRez_kredPOSREDNIK: TStringField
      DisplayLabel = 'Posrednik'
      FieldName = 'POSREDNIK'
      Size = 80
    end
    object sqlRez_kredIME_SKUPINE: TStringField
      DisplayLabel = 'Ime skupine'
      FieldName = 'IME_SKUPINE'
      Size = 50
    end
    object sqlRez_kredNAZIV_TG: TStringField
      DisplayLabel = 'Tip gosta'
      FieldName = 'NAZIV_TG'
      Size = 30
    end
    object sqlRez_kredNAZIV_TP: TStringField
      DisplayLabel = 'Tip programa'
      FieldName = 'NAZIV_TP'
      Size = 30
    end
    object sqlRez_kredOZNAKA: TStringField
      DisplayLabel = 'Dr'#382'ava'
      FieldName = 'OZNAKA'
      Size = 5
    end
    object sqlRez_kredTIP_OBROK_P: TStringField
      DisplayLabel = 'Za'#269'.obrok'
      FieldName = 'TIP_OBROK_P'
      Size = 1
    end
    object sqlRez_kredENA: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = '1/1_'
      FieldName = 'ENA'
    end
    object sqlRez_kredDVA: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = '1/2_'
      FieldName = 'DVA'
    end
    object sqlRez_kredVEC: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = '1/3+'
      FieldName = 'VEC'
    end
    object sqlRez_kredKOLIKO_SOB: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Sob'
      FieldName = 'KOLIKO_SOB'
    end
    object sqlRez_kredKOLIKO_OSEB: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Oseb'
      FieldName = 'KOLIKO_OSEB'
    end
    object sqlRez_kredKOLIKO_NOCI: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'No'#269'itev'
      FieldName = 'KOLIKO_NOCI'
    end
    object sqlRez_kredSTATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'STATUS'
      Size = 1
    end
    object sqlRez_kredDAT_OPCIJA: TDateTimeField
      DisplayLabel = 'Opcija'
      FieldName = 'DAT_OPCIJA'
    end
    object sqlRez_kredNOSILEC: TStringField
      FieldName = 'NOSILEC'
      Size = 50
    end
  end
  object dsRez_kred: TDataSource
    DataSet = sqlRez_kred
    Left = 632
    Top = 56
  end
  object sqlRez_kred_org: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select STR_MESTO.NAZIV as Obrat,'
      '       REZERV_DOLOCILA.DATUM_ZAC,REZERV_DOLOCILA.DATUM_KON,'
      
        '       REZERV_DOLOCILA.DATUM_KON-REZERV_DOLOCILA.DATUM_ZAC as KO' +
        'LIKO_DNI,'
      '       nvl(PARTNER.NAZIV,'#39' individualni'#39') as PARTNER,'
      '       POSREDNIK.NAZIV as POSREDNIK,'
      '       decode(REZERV_DOLOCILA.TIP_GOST_ID,'
      '              :TG_Skup, REZERV_DOLOCILA.NAZIV_OSEBA,'
      '              null) as IME_SKUPINE,'
      
        '       TIP_GOST.NAZIV as NAZIV_TG, TIP_PROGRAM.NAZIV as NAZIV_TP' +
        ','
      '       DRZAVA.OZNAKA,'
      '       REZERV_DOLOCILA.TIP_OBROK_P,'
      
        '       SUM(decode(sign(REZERV_DOLOCILA.KOLIKO_SOB-REZERV_DOLOCIL' +
        'A.KOLIKO_OSEB),0, REZERV_DOLOCILA.KOLIKO_SOB, 0)) AS ENA,'
      
        '       SUM(decode(sign(REZERV_DOLOCILA.KOLIKO_SOB-REZERV_DOLOCIL' +
        'A.KOLIKO_OSEB),-1,'
      
        '                  decode(sign((REZERV_DOLOCILA.KOLIKO_OSEB/2)-RE' +
        'ZERV_DOLOCILA.KOLIKO_SOB),1, 0, REZERV_DOLOCILA.KOLIKO_SOB), 0))' +
        ' AS DVA,'
      
        '       SUM(decode(sign(REZERV_DOLOCILA.KOLIKO_SOB-(REZERV_DOLOCI' +
        'LA.KOLIKO_OSEB/2)),-1, REZERV_DOLOCILA.KOLIKO_SOB, 0)) AS VEC,'
      '       SUM(REZERV_DOLOCILA.KOLIKO_SOB) as KOLIKO_SOB,'
      '       SUM(REZERV_DOLOCILA.KOLIKO_OSEB) as KOLIKO_OSEB,'
      
        '       SUM((REZERV_DOLOCILA.DATUM_KON-REZERV_DOLOCILA.DATUM_ZAC)' +
        '*REZERV_DOLOCILA.KOLIKO_OSEB) as KOLIKO_NOCI,'
      '       REZERVACIJA.STATUS, REZERVACIJA.DAT_OPCIJA,'
      '       OSEBJE.NAZIV as NOSILEC'
      
        'from REZERVACIJA,REZERV_DOLOCILA, STR_MESTO,TIP_GOST,TIP_PROGRAM' +
        ',PARTNER,DRZAVA,OSEBJE,'
      '     (select POGODBA.POGODBA_ID, PARTNER.NAZIV'
      '        from POGODBA, PARTNER'
      
        '      where nvl(POGODBA.NAR_PARTNER_ID,POGODBA.POG_PARTNER_ID) =' +
        ' PARTNER.PARTNER_ID) POSREDNIK'
      'where REZERV_DOLOCILA.OBRAT_ID = STR_MESTO.STR_MESTO_ID and'
      '      REZERV_DOLOCILA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+) and'
      
        '      REZERV_DOLOCILA.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_I' +
        'D(+) and'
      '      REZERV_DOLOCILA.DRZAVA_ID = DRZAVA.DRZAVA_ID(+) and'
      '      REZERVACIJA.NOSILEC_ID = OSEBJE.OSEBA_ID(+) and'
      '      REZERVACIJA.POGODBA_ID = POSREDNIK.POGODBA_ID(+) and'
      '      REZERVACIJA.PARTNER_ID = PARTNER.PARTNER_ID(+) and'
      
        '      REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_I' +
        'D and'
      '      nvl(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'S'#39' and'
      '      nvl(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'V'#39' and'
      '      REZERV_DOLOCILA.DATUM_ZAC >= :DOd and'
      '      REZERV_DOLOCILA.DATUM_ZAC <= :DDo'
      'group by REZERV_DOLOCILA.OBRAT_ID,STR_MESTO.NAZIV,'
      '         nvl(PARTNER.NAZIV,'#39' individualni'#39'),'
      '         REZERV_DOLOCILA.NAZIV_OSEBA,'
      '         POSREDNIK.NAZIV,'
      #9' REZERV_DOLOCILA.TIP_GOST_ID,TIP_GOST.NAZIV,'
      
        #9' REZERV_DOLOCILA.TIP_PROGRAM_ID,TIP_PROGRAM.NAZIV, DRZAVA.OZNAK' +
        'A,'
      
        '         REZERV_DOLOCILA.DATUM_ZAC,REZERV_DOLOCILA.DATUM_KON,REZ' +
        'ERV_DOLOCILA.TIP_OBROK_P,'
      
        '         REZERVACIJA.STATUS, REZERVACIJA.DAT_OPCIJA, OSEBJE.NAZI' +
        'V'
      'order by REZERV_DOLOCILA.DATUM_ZAC,'
      '         REZERV_DOLOCILA.OBRAT_ID,'
      '         nvl(PARTNER.NAZIV,'#39' individualni'#39'),'
      #9' REZERV_DOLOCILA.TIP_GOST_ID,'
      '         REZERV_DOLOCILA.TIP_PROGRAM_ID')
    Left = 704
    Top = 56
    ParamData = <
      item
        Name = 'TG_Skup'
        DataType = ftInteger
        Value = 4
      end
      item
        Name = 'DOd'
        DataType = ftDateTime
        Value = 39083d
      end
      item
        Name = 'DDo'
        DataType = ftDateTime
        Value = 39173d
      end>
    object StringField1: TStringField
      DisplayLabel = 'Obrat'
      FieldName = 'OBRAT'
      Size = 30
    end
    object DateTimeField1: TDateTimeField
      DisplayLabel = 'Prihod'
      FieldName = 'DATUM_ZAC'
    end
    object DateTimeField2: TDateTimeField
      DisplayLabel = 'Odhod'
      FieldName = 'DATUM_KON'
    end
    object FloatField1: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Dni'
      FieldName = 'KOLIKO_DNI'
    end
    object StringField2: TStringField
      DisplayLabel = 'Skupina'
      FieldName = 'PARTNER'
      Size = 80
    end
    object StringField3: TStringField
      DisplayLabel = 'Posrednik'
      FieldName = 'POSREDNIK'
      Size = 80
    end
    object StringField4: TStringField
      DisplayLabel = 'Ime skupine'
      FieldName = 'IME_SKUPINE'
      Size = 50
    end
    object StringField5: TStringField
      DisplayLabel = 'Tip gosta'
      FieldName = 'NAZIV_TG'
      Size = 30
    end
    object StringField6: TStringField
      DisplayLabel = 'Tip programa'
      FieldName = 'NAZIV_TP'
      Size = 30
    end
    object StringField7: TStringField
      DisplayLabel = 'Dr'#382'ava'
      FieldName = 'OZNAKA'
      Size = 5
    end
    object StringField8: TStringField
      DisplayLabel = 'Za'#269'.obrok'
      FieldName = 'TIP_OBROK_P'
      Size = 1
    end
    object FloatField2: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = '1/1_'
      FieldName = 'ENA'
    end
    object FloatField3: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = '1/2_'
      FieldName = 'DVA'
    end
    object FloatField4: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = '1/3+'
      FieldName = 'VEC'
    end
    object FloatField5: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Sob'
      FieldName = 'KOLIKO_SOB'
    end
    object FloatField6: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Oseb'
      FieldName = 'KOLIKO_OSEB'
    end
    object FloatField7: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'No'#269'itev'
      FieldName = 'KOLIKO_NOCI'
    end
    object StringField9: TStringField
      DisplayLabel = 'Status'
      FieldName = 'STATUS'
      Size = 1
    end
    object DateTimeField3: TDateTimeField
      DisplayLabel = 'Opcija'
      FieldName = 'DAT_OPCIJA'
    end
    object StringField10: TStringField
      FieldName = 'NOSILEC'
      Size = 50
    end
  end
  object sqlRK_MsSql: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select STR_MESTO.NAZIV as Obrat,'
      '       REZERV_DOLOCILA.DATUM_ZAC,REZERV_DOLOCILA.DATUM_KON,'
      
        '       CAST(REZERV_DOLOCILA.DATUM_KON AS FLOAT) - CAST(REZERV_DO' +
        'LOCILA.DATUM_ZAC AS FLOAT) as KOLIKO_DNI,'
      '       ISNULL(PARTNER.NAZIV,'#39' individualni'#39') as PARTNER,'
      '       REZERV_DOLOCILA.REZERVACIJA_ID,'
      '       POSREDNIK.NAZIV as POSREDNIK,'
      '       CASE REZERV_DOLOCILA.TIP_GOST_ID WHEN'
      '              :TG_Skup  THEN  REZERV_DOLOCILA.NAZIV_OSEBA  ELSE'
      '              null END  as IME_SKUPINE,'
      
        '       TIP_GOST.NAZIV as NAZIV_TG, TIP_PROGRAM.NAZIV as NAZIV_TP' +
        ','
      '       DRZAVA.OZNAKA,'
      '       REZERV_DOLOCILA.TIP_OBROK_P,'
      
        '       SUM(CASE sign(REZERV_DOLOCILA.KOLIKO_SOB-REZERV_DOLOCILA.' +
        'KOLIKO_OSEB) WHEN 0  THEN  REZERV_DOLOCILA.KOLIKO_SOB  ELSE  0 E' +
        'ND ) AS ENA,'
      
        '       SUM(CASE sign(REZERV_DOLOCILA.KOLIKO_SOB-REZERV_DOLOCILA.' +
        'KOLIKO_OSEB) WHEN -1  THEN'
      
        '                  CASE sign((REZERV_DOLOCILA.KOLIKO_OSEB/2)-REZE' +
        'RV_DOLOCILA.KOLIKO_SOB) WHEN 1  THEN  0  ELSE  REZERV_DOLOCILA.K' +
        'OLIKO_SOB END   ELSE  0 END ) AS DVA,'
      
        '       SUM(CASE sign(REZERV_DOLOCILA.KOLIKO_SOB-(REZERV_DOLOCILA' +
        '.KOLIKO_OSEB/2)) WHEN -1  THEN  REZERV_DOLOCILA.KOLIKO_SOB  ELSE' +
        '  0 END ) AS VEC,'
      '       SUM(REZERV_DOLOCILA.KOLIKO_SOB) as KOLIKO_SOB,'
      '       SUM(REZERV_DOLOCILA.KOLIKO_OSEB) as KOLIKO_OSEB,'
      
        '       SUM((CAST(REZERV_DOLOCILA.DATUM_KON AS FLOAT) - CAST(REZE' +
        'RV_DOLOCILA.DATUM_ZAC AS FLOAT))*REZERV_DOLOCILA.KOLIKO_OSEB) as' +
        ' KOLIKO_NOCI,'
      '       REZERVACIJA.STATUS, REZERVACIJA.DAT_OPCIJA,'
      '       OSEBJE.NAZIV as NOSILEC'
      
        'from REZERVACIJA LEFT OUTER JOIN OSEBJE ON REZERVACIJA.NOSILEC_I' +
        'D=OSEBJE.OSEBA_ID'
      
        '                 LEFT OUTER JOIN PARTNER ON REZERVACIJA.PARTNER_' +
        'ID=PARTNER.PARTNER_ID'
      
        '                 LEFT OUTER JOIN (select POGODBA.POGODBA_ID, PAR' +
        'TNER.NAZIV'
      '                                  from POGODBA, PARTNER'
      
        '                                  where ISNULL(POGODBA.NAR_PARTN' +
        'ER_ID,POGODBA.POG_PARTNER_ID) = PARTNER.PARTNER_ID)'
      
        '                                 POSREDNIK ON REZERVACIJA.POGODB' +
        'A_ID=POSREDNIK.POGODBA_ID,'
      
        '     REZERV_DOLOCILA LEFT OUTER JOIN TIP_GOST ON REZERV_DOLOCILA' +
        '.TIP_GOST_ID=TIP_GOST.TIP_GOST_ID'
      
        '                     LEFT OUTER JOIN TIP_PROGRAM ON REZERV_DOLOC' +
        'ILA.TIP_PROGRAM_ID=TIP_PROGRAM.TIP_PROGRAM_ID'
      
        '                     LEFT OUTER JOIN DRZAVA ON REZERV_DOLOCILA.D' +
        'RZAVA_ID=DRZAVA.DRZAVA_ID,'
      '     STR_MESTO,DESTINACIJE'
      'where REZERV_DOLOCILA.OBRAT_ID = STR_MESTO.STR_MESTO_ID and'
      
        '      REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_I' +
        'D and'
      '      ISNULL(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'S'#39' and'
      '      ISNULL(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'V'#39' and'
      '      REZERV_DOLOCILA.DATUM_ZAC >= :DOd and'
      '      REZERV_DOLOCILA.DATUM_ZAC <= :DDo and'
      
        '      REZERV_DOLOCILA.OBRAT_ID between DESTINACIJE.STRM_ID_OD an' +
        'd DESTINACIJE.STRM_ID_DO and'
      '      (DESTINACIJE.DESTINACIJA_ID = :Destinac or 0 = :Destinac)'
      'group by REZERV_DOLOCILA.OBRAT_ID,STR_MESTO.NAZIV,'
      '         ISNULL(PARTNER.NAZIV,'#39' individualni'#39'),'
      '       REZERV_DOLOCILA.REZERVACIJA_ID,'
      '         REZERV_DOLOCILA.NAZIV_OSEBA,'
      '         POSREDNIK.NAZIV,'
      '         REZERV_DOLOCILA.TIP_GOST_ID,TIP_GOST.NAZIV,'
      
        '         REZERV_DOLOCILA.TIP_PROGRAM_ID,TIP_PROGRAM.NAZIV, DRZAV' +
        'A.OZNAKA,'
      
        '         REZERV_DOLOCILA.DATUM_ZAC,REZERV_DOLOCILA.DATUM_KON,REZ' +
        'ERV_DOLOCILA.TIP_OBROK_P,'
      
        '         REZERVACIJA.STATUS, REZERVACIJA.DAT_OPCIJA, OSEBJE.NAZI' +
        'V'
      'order by REZERV_DOLOCILA.DATUM_ZAC,'
      '         REZERV_DOLOCILA.OBRAT_ID,'
      '         ISNULL(PARTNER.NAZIV,'#39' individualni'#39'),'
      '         REZERV_DOLOCILA.TIP_GOST_ID,'
      '         REZERV_DOLOCILA.TIP_PROGRAM_ID'
      '')
    Left = 794
    Top = 54
    ParamData = <
      item
        Name = 'TG_Skup'
        DataType = ftInteger
        ParamType = ptInput
        Value = 4
      end
      item
        Name = 'DOd'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 39083d
      end
      item
        Name = 'DDo'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 39173d
      end
      item
        Name = 'Destinac'
        ParamType = ptInput
      end>
    object StringField11: TStringField
      DisplayLabel = 'Obrat'
      FieldName = 'OBRAT'
      Size = 30
    end
    object DateTimeField4: TDateTimeField
      DisplayLabel = 'Prihod'
      FieldName = 'DATUM_ZAC'
    end
    object DateTimeField5: TDateTimeField
      DisplayLabel = 'Odhod'
      FieldName = 'DATUM_KON'
    end
    object FloatField8: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Dni'
      FieldName = 'KOLIKO_DNI'
    end
    object StringField12: TStringField
      DisplayLabel = 'Skupina'
      FieldName = 'PARTNER'
      Size = 80
    end
    object StringField13: TStringField
      DisplayLabel = 'Posrednik'
      FieldName = 'POSREDNIK'
      Size = 80
    end
    object StringField14: TStringField
      DisplayLabel = 'Ime skupine'
      FieldName = 'IME_SKUPINE'
      Size = 50
    end
    object StringField15: TStringField
      DisplayLabel = 'Tip gosta'
      FieldName = 'NAZIV_TG'
      Size = 30
    end
    object StringField16: TStringField
      DisplayLabel = 'Tip programa'
      FieldName = 'NAZIV_TP'
      Size = 30
    end
    object StringField17: TStringField
      DisplayLabel = 'Dr'#382'ava'
      FieldName = 'OZNAKA'
      Size = 5
    end
    object StringField18: TStringField
      DisplayLabel = 'Za'#269'.obrok'
      FieldName = 'TIP_OBROK_P'
      Size = 1
    end
    object FloatField9: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = '1/1_'
      FieldName = 'ENA'
    end
    object FloatField10: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = '1/2_'
      FieldName = 'DVA'
    end
    object FloatField11: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = '1/3+'
      FieldName = 'VEC'
    end
    object FloatField12: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Sob'
      FieldName = 'KOLIKO_SOB'
    end
    object FloatField13: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Oseb'
      FieldName = 'KOLIKO_OSEB'
    end
    object FloatField14: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'No'#269'itev'
      FieldName = 'KOLIKO_NOCI'
    end
    object StringField19: TStringField
      DisplayLabel = 'Status'
      FieldName = 'STATUS'
      Size = 1
    end
    object DateTimeField6: TDateTimeField
      DisplayLabel = 'Opcija'
      FieldName = 'DAT_OPCIJA'
    end
    object StringField20: TStringField
      FieldName = 'NOSILEC'
      Size = 50
    end
  end
end
