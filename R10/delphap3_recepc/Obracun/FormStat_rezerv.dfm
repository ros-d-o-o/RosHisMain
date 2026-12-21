object frmStat_rezerv: TfrmStat_rezerv
  Left = 118
  Top = 20
  Caption = 'Prihodi po dnevih'
  ClientHeight = 562
  ClientWidth = 940
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poScreenCenter
  WindowState = wsMaximized
  TextHeight = 13
  object pnlGlava: TPanel
    Left = 0
    Top = 0
    Width = 940
    Height = 101
    Align = alTop
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    object Label2: TLabel
      Left = 37
      Top = 41
      Width = 37
      Height = 16
      Caption = 'Obrat:'
    end
    object Label4: TLabel
      Left = 6
      Top = 72
      Width = 68
      Height = 16
      Caption = 'Od datuma:'
    end
    object Label5: TLabel
      Left = 215
      Top = 72
      Width = 67
      Height = 16
      Caption = 'Do datuma:'
    end
    object EditObrat: TEdit
      Left = 80
      Top = 39
      Width = 312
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
    object EditDatumOd: TMaskEdit
      Left = 80
      Top = 69
      Width = 107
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
      Left = 288
      Top = 69
      Width = 104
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
    object btnPrikaz: TBitBtn
      Left = 408
      Top = 69
      Width = 75
      Height = 25
      Caption = 'Prika'#382'i'
      ImageIndex = 322
      Images = frmStylesRcp.IkoneRcp
      NumGlyphs = 2
      TabOrder = 3
      OnClick = btnPrikazClick
    end
    object cbVsiObrati: TCheckBox
      Left = 408
      Top = 42
      Width = 75
      Height = 17
      TabStop = False
      Alignment = taLeftJustify
      Caption = 'Vsi obrati'
      TabOrder = 4
      OnClick = cbVsiObratiClick
    end
    object Panel4: TPanel
      Left = 1
      Top = 1
      Width = 938
      Height = 32
      Align = alTop
      Caption = 'Predvidene rezervacije po dnevih'
      Color = 12477460
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentBackground = False
      ParentFont = False
      TabOrder = 5
      ExplicitWidth = 934
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 543
    Width = 940
    Height = 19
    Panels = <>
    ExplicitTop = 542
    ExplicitWidth = 936
  end
  object pnlGumbi: TPanel
    Left = 0
    Top = 506
    Width = 940
    Height = 37
    Align = alBottom
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    ExplicitTop = 500
    DesignSize = (
      940
      37)
    object btnCancel: TBitBtn
      Left = 852
      Top = 6
      Width = 81
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Zapri'
      Kind = bkCancel
      NumGlyphs = 2
      TabOrder = 0
    end
    object btnTiskaj: TBitBtn
      Left = 93
      Top = 6
      Width = 117
      Height = 25
      Caption = '&Tiskaj - dnevi'
      ImageIndex = 271
      Images = frmStylesRcp.IkoneRcp
      NumGlyphs = 2
      TabOrder = 1
      OnClick = btnTiskajClick
    end
    object btnTiskaj_S: TBitBtn
      Left = 216
      Top = 6
      Width = 122
      Height = 25
      Caption = '&Tiskaj - skupine'
      ImageIndex = 271
      Images = frmStylesRcp.IkoneRcp
      NumGlyphs = 2
      TabOrder = 2
      OnClick = btnTiskaj_SClick
    end
    object BitBtn1: TBitBtn
      Left = 6
      Top = 6
      Width = 81
      Height = 25
      Caption = 'Excel'
      ImageIndex = 153
      Images = frmStylesRcp.IkoneRcp
      TabOrder = 3
      OnClick = BitBtn1Click
    end
  end
  object sqlStat_rezerv: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select STR_MESTO.NAZIV as NAZIV_OBR,'
      '       TIP_PROSTOR.NAZIV, REZERV_DOLOCILA.NAZIV_OSEBA,'
      
        '       TIP_GOST.NAZIV as NAZIV_TG, TIP_PROGRAM.NAZIV as NAZIV_TP' +
        ','
      '       DRZAVA.NAZIV as NAZIV_DRZ,'
      '       nvl(PARTNER.NAZIV,'#39' individualni'#39') as PARTNER,'
      '       nvl(STORITEV.NAZIV,'#39'ni storitve'#39') as STORITEV,'
      
        '       nvl(VRSTA_CENIKA.NAZIV,decode(nvl(REZERV_STORITVE.POGODBA' +
        '_ID,0),0,'#39'ni storitve'#39','#39'Pogodba '#39'||REZERV_STORITVE.POGODBA_ID)) ' +
        'as CENIK,'
      '       REZERV_DOLOCILA.DATUM_ZAC,REZERV_DOLOCILA.TIP_OBROK_P,'
      '       SUM(REZERV_DOLOCILA.KOLIKO_SOB) as KOLIKO_SOB,'
      '       SUM(REZERV_DOLOCILA.KOLIKO_OSEB) as KOLIKO_OSEB'
      
        'from REZERV_DOLOCILA,TIP_PROSTOR,REZERV_STORITVE,STORITEV,VRSTA_' +
        'CENIKA,TIP_GOST,TIP_PROGRAM,PARTNER,STR_MESTO,DRZAVA'
      
        'where REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID ' +
        'and'
      '      REZERV_DOLOCILA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+) and'
      
        '      REZERV_DOLOCILA.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_I' +
        'D(+) and'
      '      REZERV_DOLOCILA.PARTNER_ID = PARTNER.PARTNER_ID(+) and'
      
        '      REZERV_DOLOCILA.REZERVACIJA_ID = REZERV_STORITVE.REZERVACI' +
        'JA_ID(+) and'
      
        '      REZERV_DOLOCILA.DOLOCILO_ID = REZERV_STORITVE.DOLOCILO_ID(' +
        '+) and'
      '      VRSTA_CENIKA.REC_ZDR(+) = 1 and'
      '      REZERV_STORITVE.POGODBA_ID = VRSTA_CENIKA.CENIK_ID(+) and'
      '      REZERV_STORITVE.VRSTA_STORITVE(+) = 3 AND'
      
        '      REZERV_STORITVE.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+' +
        ') and'
      '      REZERV_STORITVE.STORITEV_ID = STORITEV.STORITEV_ID(+) and'
      '      REZERV_DOLOCILA.DRZAVA_ID = DRZAVA.DRZAVA_ID(+) and'
      '      REZERV_DOLOCILA.OBRAT_ID = STR_MESTO.STR_MESTO_ID and'
      '      nvl(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'S'#39' and'
      '      nvl(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'V'#39' and'
      '      REZERV_DOLOCILA.DATUM_ZAC >= :DOd and'
      '      REZERV_DOLOCILA.DATUM_ZAC <= :DDo and'
      '      REZERV_DOLOCILA.OBRAT_ID >= :ObrOd and'
      '      REZERV_DOLOCILA.OBRAT_ID <= :ObrDo'
      
        'group by STR_MESTO.NAZIV, TIP_PROSTOR.NAZIV, REZERV_DOLOCILA.NAZ' +
        'IV_OSEBA,'
      '         TIP_GOST.NAZIV,TIP_PROGRAM.NAZIV, DRZAVA.NAZIV,'
      '         nvl(PARTNER.NAZIV,'#39' individualni'#39'),'
      '         nvl(STORITEV.NAZIV,'#39'ni storitve'#39'),'
      
        '         nvl(VRSTA_CENIKA.NAZIV,decode(nvl(REZERV_STORITVE.POGOD' +
        'BA_ID,0),0,'#39'ni storitve'#39','#39'Pogodba '#39'||REZERV_STORITVE.POGODBA_ID)' +
        '),'
      '         REZERV_DOLOCILA.DATUM_ZAC,REZERV_DOLOCILA.TIP_OBROK_P'
      'union'
      
        'select distinct '#39' '#39','#39' '#39','#39' '#39','#39' '#39','#39' '#39','#39' '#39','#39' '#39','#39' '#39','#39' '#39',sysdate,'#39' '#39',' +
        '0,0 from tip_gost')
    Left = 542
    Top = 48
    ParamData = <
      item
        Name = 'DOd'
        DataType = ftDateTime
        Value = 40057d
      end
      item
        Name = 'DDo'
        DataType = ftDateTime
        Value = 40178d
      end
      item
        Name = 'ObrOd'
        DataType = ftInteger
        Value = 1001011
      end
      item
        Name = 'ObrDo'
        DataType = ftInteger
        Value = 1001011
      end>
    object sqlStat_rezervNAZIV_OBR: TStringField
      DisplayLabel = 'Obrat'
      FieldName = 'NAZIV_OBR'
      Size = 30
    end
    object sqlStat_rezervNAZIV_TG: TStringField
      DisplayLabel = 'Tip gosta'
      FieldName = 'NAZIV_TG'
      Size = 30
    end
    object sqlStat_rezervNAZIV_TP: TStringField
      DisplayLabel = 'Tip programa'
      FieldName = 'NAZIV_TP'
      Size = 30
    end
    object sqlStat_rezervPARTNER: TStringField
      DisplayLabel = 'Skupina'
      FieldName = 'PARTNER'
      Size = 80
    end
    object sqlStat_rezervNAZIV_DRZ: TStringField
      DisplayLabel = 'Drzava'
      FieldName = 'NAZIV_DRZ'
      Size = 40
    end
    object sqlStat_rezervNAZIV: TStringField
      DisplayLabel = 'Tip prostora'
      FieldName = 'NAZIV'
      Size = 30
    end
    object sqlStat_rezervNAZIV_OSEBA: TStringField
      DisplayLabel = 'Ime gosta'
      FieldName = 'NAZIV_OSEBA'
      Size = 50
    end
    object sqlStat_rezervSTORITEV: TStringField
      DisplayLabel = 'Storitev'
      FieldName = 'STORITEV'
      Size = 30
    end
    object sqlStat_rezervCENIK: TStringField
      DisplayLabel = 'Cenik'
      FieldName = 'CENIK'
      Size = 48
    end
    object sqlStat_rezervDATUM_ZAC: TDateTimeField
      DisplayLabel = 'Prihod'
      FieldName = 'DATUM_ZAC'
    end
    object sqlStat_rezervKOLIKO_SOB: TFloatField
      DisplayLabel = '`tevilo sob'
      FieldName = 'KOLIKO_SOB'
    end
    object sqlStat_rezervKOLIKO_OSEB: TFloatField
      DisplayLabel = '`tevilo oseb'
      FieldName = 'KOLIKO_OSEB'
    end
    object sqlStat_rezervTIP_OBROK_P: TStringField
      DisplayLabel = 'Prvi obrok'
      FieldName = 'TIP_OBROK_P'
      Size = 1
    end
  end
  object sqlStat_kat: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select STR_MESTO.NAZIV as NAZIV_OBR,'
      '       TIP_PROSTOR.NAZIV, REZERV_DOLOCILA.NAZIV_OSEBA,'
      
        '       TIP_GOST.NAZIV as NAZIV_TG, TIP_PROGRAM.NAZIV as NAZIV_TP' +
        ','
      '       DRZAVA.NAZIV as NAZIV_DRZ,'
      '       nvl(PARTNER.NAZIV,'#39' individualni'#39') as PARTNER,'
      '       nvl(STORITEV.NAZIV,'#39'ni storitve'#39') as STORITEV,'
      
        '       nvl(VRSTA_CENIKA.NAZIV,decode(nvl(REZERV_STORITVE.POGODBA' +
        '_ID,0),0,'#39'ni storitve'#39','#39'Pogodba '#39'||REZERV_STORITVE.POGODBA_ID)) ' +
        'as CENIK,'
      '       REZERV_DOLOCILA.DATUM_ZAC,REZERV_DOLOCILA.TIP_OBROK_P,'
      '       SUM(REZERV_DOLOCILA.KOLIKO_SOB) as KOLIKO_SOB,'
      '       SUM(REZERV_DOLOCILA.KOLIKO_OSEB) as KOLIKO_OSEB'
      
        'from REZERV_DOLOCILA,TIP_PROSTOR,REZERV_STORITVE,STORITEV,VRSTA_' +
        'CENIKA,TIP_GOST,TIP_PROGRAM,PARTNER,STR_MESTO,DRZAVA'
      
        'where REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID ' +
        'and'
      '      REZERV_DOLOCILA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+) and'
      
        '      REZERV_DOLOCILA.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_I' +
        'D(+) and'
      '      REZERV_DOLOCILA.PARTNER_ID = PARTNER.PARTNER_ID(+) and'
      
        '      REZERV_DOLOCILA.REZERVACIJA_ID = REZERV_STORITVE.REZERVACI' +
        'JA_ID(+) and'
      
        '      REZERV_DOLOCILA.DOLOCILO_ID = REZERV_STORITVE.DOLOCILO_ID(' +
        '+) and'
      '      VRSTA_CENIKA.REC_ZDR(+) = 1 and'
      '      REZERV_STORITVE.POGODBA_ID = VRSTA_CENIKA.CENIK_ID(+) and'
      '      REZERV_STORITVE.VRSTA_STORITVE(+) = 3 AND'
      
        '      REZERV_STORITVE.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+' +
        ') and'
      '      REZERV_STORITVE.STORITEV_ID = STORITEV.STORITEV_ID(+) and'
      '      REZERV_DOLOCILA.DRZAVA_ID = DRZAVA.DRZAVA_ID(+) and'
      '      REZERV_DOLOCILA.OBRAT_ID = STR_MESTO.STR_MESTO_ID and'
      '      nvl(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'S'#39' and'
      '      nvl(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'V'#39' and'
      '      TIP_PROSTOR.KATEGORIJA_ID >= :KatOd and'
      '      TIP_PROSTOR.KATEGORIJA_ID <= :KatDo and'
      '      REZERV_DOLOCILA.DATUM_ZAC >= :DOd and'
      '      REZERV_DOLOCILA.DATUM_ZAC <= :DDo and'
      '      REZERV_DOLOCILA.OBRAT_ID >= :ObrOd and'
      '      REZERV_DOLOCILA.OBRAT_ID <= :ObrDo'
      
        'group by STR_MESTO.NAZIV, TIP_PROSTOR.NAZIV, REZERV_DOLOCILA.NAZ' +
        'IV_OSEBA,'
      '         TIP_GOST.NAZIV,TIP_PROGRAM.NAZIV, DRZAVA.NAZIV,'
      '         nvl(PARTNER.NAZIV,'#39' individualni'#39'),'
      '         nvl(STORITEV.NAZIV,'#39'ni storitve'#39'),'
      
        '         nvl(VRSTA_CENIKA.NAZIV,decode(nvl(REZERV_STORITVE.POGOD' +
        'BA_ID,0),0,'#39'ni storitve'#39','#39'Pogodba '#39'||REZERV_STORITVE.POGODBA_ID)' +
        '),'
      '         REZERV_DOLOCILA.DATUM_ZAC,REZERV_DOLOCILA.TIP_OBROK_P'
      'union'
      
        'select distinct '#39' '#39','#39' '#39','#39' '#39','#39' '#39','#39' '#39','#39' '#39','#39' '#39','#39' '#39','#39' '#39',sysdate,'#39' '#39',' +
        '0,0 from tip_gost')
    Left = 692
    Top = 48
    ParamData = <
      item
        Name = 'KatOd'
      end
      item
        Name = 'KatDo'
      end
      item
        Name = 'DOd'
        DataType = ftDateTime
        Value = 37834d
      end
      item
        Name = 'DDo'
        DataType = ftDateTime
        Value = 37843d
      end
      item
        Name = 'ObrOd'
      end
      item
        Name = 'ObrDo'
      end>
    object StringField1: TStringField
      FieldName = 'NAZIV'
      Size = 30
    end
    object StringField2: TStringField
      FieldName = 'NAZIV_TG'
      Size = 30
    end
    object StringField3: TStringField
      FieldName = 'NAZIV_TP'
      Size = 30
    end
    object StringField4: TStringField
      FieldName = 'STORITEV'
      Size = 30
    end
    object DateTimeField1: TDateTimeField
      FieldName = 'DATUM_ZAC'
    end
    object FloatField1: TFloatField
      FieldName = 'KOLIKO_SOB'
    end
    object FloatField2: TFloatField
      FieldName = 'KOLIKO_OSEB'
    end
    object StringField5: TStringField
      FieldName = 'PARTNER'
      Size = 80
    end
    object StringField6: TStringField
      FieldName = 'TIP_OBROK_P'
      Size = 1
    end
  end
  object sqlStatExcel: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select STR_MESTO.NAZIV as NAZIV_OBR,'
      '       TIP_PROSTOR.NAZIV, REZERV_DOLOCILA.NAZIV_OSEBA,'
      
        '       TIP_GOST.NAZIV as NAZIV_TG, TIP_PROGRAM.NAZIV as NAZIV_TP' +
        ','
      '       DRZAVA.NAZIV as NAZIV_DRZ,'
      '       nvl(PARTNER.NAZIV,'#39' individualni'#39') as PARTNER,'
      '       nvl(STORITEV.NAZIV,'#39'ni storitve'#39') as STORITEV,'
      
        '       nvl(VRSTA_CENIKA.NAZIV,decode(nvl(REZERV_STORITVE.POGODBA' +
        '_ID,0),0,'#39'ni storitve'#39','#39'Pogodba '#39'||REZERV_STORITVE.POGODBA_ID)) ' +
        'as CENIK,'
      '       REZERV_DOLOCILA.DATUM_ZAC,REZERV_DOLOCILA.TIP_OBROK_P,'
      '       SUM(REZERV_DOLOCILA.KOLIKO_SOB) as KOLIKO_SOB,'
      '       SUM(REZERV_DOLOCILA.KOLIKO_OSEB) as KOLIKO_OSEB'
      
        'from REZERV_DOLOCILA,TIP_PROSTOR,REZERV_STORITVE,STORITEV,VRSTA_' +
        'CENIKA,TIP_GOST,TIP_PROGRAM,PARTNER,STR_MESTO,DRZAVA'
      
        'where REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID ' +
        'and'
      '      REZERV_DOLOCILA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+) and'
      
        '      REZERV_DOLOCILA.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_I' +
        'D(+) and'
      '      REZERV_DOLOCILA.PARTNER_ID = PARTNER.PARTNER_ID(+) and'
      
        '      REZERV_DOLOCILA.REZERVACIJA_ID = REZERV_STORITVE.REZERVACI' +
        'JA_ID(+) and'
      
        '      REZERV_DOLOCILA.DOLOCILO_ID = REZERV_STORITVE.DOLOCILO_ID(' +
        '+) and'
      '      REZERV_STORITVE.POGODBA_ID = VRSTA_CENIKA.CENIK_ID(+) and'
      '      REZERV_STORITVE.VRSTA_STORITVE(+) = 3 AND'
      
        '      REZERV_STORITVE.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+' +
        ') and'
      '      REZERV_STORITVE.STORITEV_ID = STORITEV.STORITEV_ID(+) and'
      '      REZERV_DOLOCILA.DRZAVA_ID = DRZAVA.DRZAVA_ID(+) and'
      '      REZERV_DOLOCILA.OBRAT_ID = STR_MESTO.STR_MESTO_ID and'
      '      nvl(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'S'#39' and'
      '      nvl(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'V'#39' and'
      '      REZERV_DOLOCILA.DATUM_ZAC >= :DOd and'
      '      REZERV_DOLOCILA.DATUM_ZAC <= :DDo and'
      '      REZERV_DOLOCILA.OBRAT_ID >= :ObrOd and'
      '      REZERV_DOLOCILA.OBRAT_ID <= :ObrDo'
      
        'group by STR_MESTO.NAZIV, TIP_PROSTOR.NAZIV, REZERV_DOLOCILA.NAZ' +
        'IV_OSEBA,'
      '         TIP_GOST.NAZIV,TIP_PROGRAM.NAZIV, DRZAVA.NAZIV,'
      '         nvl(PARTNER.NAZIV,'#39' individualni'#39'),'
      '         nvl(STORITEV.NAZIV,'#39'ni storitve'#39'),'
      
        '         nvl(VRSTA_CENIKA.NAZIV,decode(nvl(REZERV_STORITVE.POGOD' +
        'BA_ID,0),0,'#39'ni storitve'#39','#39'Pogodba '#39'||REZERV_STORITVE.POGODBA_ID)' +
        '),'
      '         REZERV_DOLOCILA.DATUM_ZAC,REZERV_DOLOCILA.TIP_OBROK_P'
      '')
    Left = 808
    Top = 48
    ParamData = <
      item
        Name = 'DOd'
        DataType = ftDateTime
        Value = 40057d
      end
      item
        Name = 'DDo'
        DataType = ftDateTime
        Value = 40178d
      end
      item
        Name = 'ObrOd'
        DataType = ftInteger
        Value = 1001011
      end
      item
        Name = 'ObrDo'
        DataType = ftInteger
        Value = 1001011
      end>
    object sqlStatExcelNAZIV_OBR: TStringField
      DisplayLabel = 'Obrat'
      FieldName = 'NAZIV_OBR'
      Size = 30
    end
    object sqlStatExcelNAZIV_TG: TStringField
      DisplayLabel = 'Tip gosta'
      FieldName = 'NAZIV_TG'
      Size = 30
    end
    object sqlStatExcelNAZIV_DRZ: TStringField
      DisplayLabel = 'Drzava'
      FieldName = 'NAZIV_DRZ'
      Size = 40
    end
    object sqlStatExcelDATUM_ZAC: TDateTimeField
      DisplayLabel = 'Prihod'
      FieldName = 'DATUM_ZAC'
    end
    object sqlStatExcelKOLIKO_SOB: TFloatField
      DisplayLabel = '`tevilo sob'
      FieldName = 'KOLIKO_SOB'
    end
    object sqlStatExcelKOLIKO_OSEB: TFloatField
      DisplayLabel = '`tevilo oseb'
      FieldName = 'KOLIKO_OSEB'
    end
  end
end
