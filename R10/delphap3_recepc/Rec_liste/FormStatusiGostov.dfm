object frmStatusiGostov: TfrmStatusiGostov
  Left = 152
  Top = 127
  Caption = 'Statusi gostov'
  ClientHeight = 430
  ClientWidth = 1053
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poScreenCenter
  WindowState = wsMaximized
  OnCreate = FormCreate
  TextHeight = 13
  object StatusBar1: TStatusBar
    Left = 0
    Top = 411
    Width = 1053
    Height = 19
    Panels = <>
    ExplicitTop = 410
    ExplicitWidth = 1049
  end
  object pnlGlava: TPanel
    Left = 0
    Top = 0
    Width = 1053
    Height = 211
    Align = alTop
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    object Label2: TLabel
      Left = 86
      Top = 42
      Width = 37
      Height = 16
      Alignment = taRightJustify
      Caption = 'Obrat:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label3: TLabel
      Left = 55
      Top = 72
      Width = 68
      Height = 16
      Alignment = taRightJustify
      Caption = 'Od datuma:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label4: TLabel
      Left = 239
      Top = 74
      Width = 67
      Height = 16
      Caption = 'Do datuma:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label20: TLabel
      Left = 452
      Top = 154
      Width = 76
      Height = 16
      Alignment = taRightJustify
      Caption = 'Status gosta:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      Visible = False
    end
    object Label1: TLabel
      Left = 47
      Top = 99
      Width = 78
      Height = 16
      Alignment = taRightJustify
      Caption = 'Izbira gostov:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label5: TLabel
      Left = 865
      Top = 154
      Width = 81
      Height = 16
      Caption = '(F2 - seznam)'
      Visible = False
    end
    object Label8: TLabel
      Left = 280
      Top = 190
      Width = 15
      Height = 16
      Caption = '---'
      Visible = False
    end
    object rgStatus: TRadioGroup
      Left = 179
      Top = 151
      Width = 222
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
        'Vsi'
        'Izbrani')
      ParentFont = False
      TabOrder = 6
      OnClick = rgStatusClick
    end
    object EditObrat: TEdit
      Left = 131
      Top = 39
      Width = 318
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
      Left = 131
      Top = 69
      Width = 81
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
      OnExit = EditDatumOdExit
    end
    object EditDatumDo: TMaskEdit
      Left = 312
      Top = 69
      Width = 137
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
      TabOrder = 3
      Text = '  .  .    '
      OnExit = EditDatumDoExit
    end
    object cbVsiObrati: TCheckBox
      Left = 455
      Top = 42
      Width = 78
      Height = 17
      TabStop = False
      Alignment = taLeftJustify
      Caption = 'Vsi obrati'
      Checked = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      State = cbChecked
      TabOrder = 1
      OnClick = cbVsiObratiClick
    end
    object cb_S_G: TCheckBox
      Left = 50
      Top = 155
      Width = 98
      Height = 17
      TabStop = False
      Alignment = taLeftJustify
      Caption = 'Status gosta'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 5
    end
    object Panel4: TPanel
      Left = 1
      Top = 1
      Width = 1051
      Height = 32
      Align = alTop
      Caption = 'Seznam Statusov Gostov'
      Color = 12477460
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentBackground = False
      ParentFont = False
      TabOrder = 7
      ExplicitWidth = 1047
    end
    object rgIzbira: TRadioGroup
      Left = 131
      Top = 96
      Width = 318
      Height = 26
      Columns = 3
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
        'Vsi'
        'Prijavljeni'
        'Prihodi')
      ParentFont = False
      TabOrder = 4
    end
    object cbPZ: TCheckBox
      Left = 9
      Top = 128
      Width = 139
      Height = 17
      TabStop = False
      Alignment = taLeftJustify
      Caption = 'Prika'#382'i:    PZ status'
      Checked = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      State = cbChecked
      TabOrder = 8
    end
    object edStatG: TEdit
      Left = 534
      Top = 151
      Width = 325
      Height = 24
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      ReadOnly = True
      TabOrder = 9
      Visible = False
      OnKeyDown = edStatGKeyDown
    end
    object cb_rd: TCheckBox
      Left = 59
      Top = 185
      Width = 89
      Height = 17
      TabStop = False
      Alignment = taLeftJustify
      Caption = 'Rojstni dan '
      TabOrder = 10
      OnClick = cb_rdClick
    end
    object EditRdOd: TMaskEdit
      Left = 179
      Top = 182
      Width = 88
      Height = 24
      AutoSelect = False
      EditMask = '!99/99/;1; '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      MaxLength = 6
      ParentFont = False
      ReadOnly = True
      TabOrder = 11
      Text = '  . /.'
      Visible = False
      OnExit = EditDatumOdExit
    end
    object EditRdDo: TMaskEdit
      Left = 311
      Top = 182
      Width = 90
      Height = 24
      AutoSelect = False
      EditMask = '!99/99/;1; '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      MaxLength = 6
      ParentFont = False
      ReadOnly = True
      TabOrder = 12
      Text = '  . /.'
      Visible = False
      OnExit = EditDatumDoExit
    end
  end
  object pnlGumbi: TPanel
    Left = 0
    Top = 374
    Width = 1053
    Height = 37
    Align = alBottom
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    ExplicitTop = 373
    ExplicitWidth = 1049
    DesignSize = (
      1053
      37)
    object SpeedButton5: TSpeedButton
      Left = 633
      Top = 6
      Width = 112
      Height = 25
      Caption = 'PZ - opomba'
      ImageIndex = 123
      Images = frmStylesRcp.IkoneRcp
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      NumGlyphs = 2
      ParentFont = False
      OnClick = SpeedButton5Click
    end
    object btnCancel: TBitBtn
      Left = 968
      Top = 6
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Zapri'
      Kind = bkCancel
      NumGlyphs = 2
      TabOrder = 0
      ExplicitLeft = 964
    end
    object btnTiskaj: TBitBtn
      Left = 540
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
    object Panel1: TPanel
      Left = 0
      Top = 0
      Width = 453
      Height = 42
      TabOrder = 2
      object Label7: TLabel
        Left = 215
        Top = 8
        Width = 104
        Height = 16
        Caption = #352'TEVILO GOSTOV'
      end
      object SkupniZnesek: TEdit
        Left = 325
        Top = 6
        Width = 65
        Height = 24
        TabStop = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
        ReadOnly = True
        TabOrder = 0
        Text = '0'
      end
      object TPanel
        Left = 0
        Top = 1
        Width = 209
        Height = 40
        TabOrder = 1
        object Label14: TLabel
          Left = 33
          Top = 8
          Width = 41
          Height = 16
          Caption = 'Iskanje'
        end
        object edtSearch: TEdit
          Left = 80
          Top = 6
          Width = 121
          Height = 24
          CharCase = ecUpperCase
          Enabled = False
          TabOrder = 0
          Text = 'EDTSEARCH'
        end
      end
    end
    object BitBtn1: TBitBtn
      Left = 459
      Top = 6
      Width = 75
      Height = 25
      Caption = 'Excel'
      ImageIndex = 153
      Images = frmStylesRcp.IkoneRcp
      TabOrder = 3
      OnClick = BitBtn1Click
    end
  end
  object grdGosti: TwwDBGrid
    Left = 0
    Top = 211
    Width = 1053
    Height = 163
    Selected.Strings = (
      'PZ_STATUS'#9'20'#9'PZ status'#9'F'#9
      'STATUS'#9'20'#9'Status gosta'#9'F'#9
      'IMEGOSTA'#9'40'#9'Ime gosta'#9'F'#9
      'Datum_roj'#9'10'#9'Datum rojstva'#9'F'#9
      'OZNAKA'#9'5'#9'Dr'#382'ava'#9#9
      'OBLIKA'#9'10'#9' '#9#9
      'SOBA'#9'10'#9'Soba'#9#9
      'PRIHOD'#9'10'#9'Prihod'#9#9
      'ODHOD'#9'11'#9'Odhod'#9#9
      'NAZIV'#9'25'#9'Prodajni kanal'#9'F'#9
      'OBRAT'#9'30'#9'Obrat'#9#9
      'OPOMBA_R'#9'200'#9'Opomba recepcije'#9'F'#9
      'OPOMBA_G'#9'200'#9'Opomba gospodinjstvo'#9'F'#9
      'OPOMBA_Z'#9'160'#9'Opomba gostinstvo'#9'F')
    IniAttributes.Delimiter = ';;'
    IniAttributes.UnicodeIniFile = False
    TitleColor = clBtnFace
    FixedCols = 0
    ShowHorzScrollBar = True
    Align = alClient
    BorderStyle = bsNone
    DataSource = dsStatusiG
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit, dgWordWrap]
    ParentFont = False
    TabOrder = 1
    TitleAlignment = taLeftJustify
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -13
    TitleFont.Name = 'Tahoma'
    TitleFont.Style = []
    TitleLines = 1
    TitleButtons = True
    OnCalcCellColors = grdGostiCalcCellColors
    OnCalcTitleAttributes = grdGostiCalcTitleAttributes
    OnTitleButtonClick = grdGostiTitleButtonClick
    OnEnter = PostaviPregled
    OnKeyPress = grdGostiKeyPress
    ExplicitTop = 233
    ExplicitWidth = 1049
    ExplicitHeight = 140
  end
  object sqlStatusiG: TFDQuery
    OnCalcFields = sqlStatusiGCalcFields
    OnFilterRecord = sqlStatusiGFilterRecord
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'select * from ('
      'select STATUS_GOSTA.STATUS_GOSTA_ID,'
      
        '       case when STATUS_GOSTA.STATUS_GOSTA_ID<>1 and STATUS_GOST' +
        'A.STATUS is null then STATUS_GOSTA.NAZIV end as Status,'
      
        '       substr(case when GOST.CRM=1 then CRMRAZRED.OPIS end,1,30)' +
        ' as PZ_Status,'
      '       GOST.GOST_ID,'
      '       GOST.NAZIV as IMEGOSTA,'
      '       GOST.DAT_ROJSTVA,'
      '       DRZAVA.OZNAKA, '#39'Prijavljen'#39' as OBLIKA,'
      
        '       PREMESTITEV.PROSTOR_ID as SOBA, Trunc(PRIJAVA.DAT_PRI) PR' +
        'IHOD, PRIJAVA.DAT_ODH ODHOD,'
      '       PRIJAVA.TIP_PK_ID, TIP_PRODKANAL.NAZIV,'
      '       PRIJAVA.OBRAT_ID, STR_MESTO.NAZIV as OBRAT,'
      
        '       REZERV_DOLOCILA.OPOMBA || REZERV_DOLOCILA.OPOMBA2 as OPOM' +
        'BA_R,'
      '       REZERV_DOLOCILA.OPOMBA_G,'
      
        '       REZERV_DOLOCILA.OPOMBA_Z || REZERV_DOLOCILA.OPOMBA_Z2 as ' +
        'OPOMBA_Z'
      'FROM PRIJAVA'
      
        '     left outer join REZERV_DOLOCILA on REZERV_DOLOCILA.REZERVAC' +
        'IJA_ID = PRIJAVA.REZERVACIJA_ID'
      
        '                                    and REZERV_DOLOCILA.DOLOCILO' +
        '_ID = PRIJAVA.POSTAVKA_ID'
      
        '     left outer join TIP_PRODKANAL on TIP_PRODKANAL.TIP_PK_ID = ' +
        'PRIJAVA.TIP_PK_ID'
      
        '     inner join PREMESTITEV on PREMESTITEV.PRIJAVA_ID = PRIJAVA.' +
        'PRIJAVA_ID'
      '                           and PREMESTITEV.VRSTA_PROSTORA = 0'
      '                           and PREMESTITEV.VRSTA_STORITVE = 3'
      '                           and PREMESTITEV.STATUS = '#39'A'#39
      
        '     inner join STR_MESTO on STR_MESTO.STR_MESTO_ID = PRIJAVA.OB' +
        'RAT_ID'
      '     inner join GOST on GOST.GOST_ID = PRIJAVA.GOST_ID'
      '     left outer join DRZAVA on DRZAVA.DRZAVA_ID = GOST.DRZAVA_ID'
      
        '     left outer join STATUS_GOSTA on STATUS_GOSTA.STATUS_GOSTA_I' +
        'D = GOST.STALNOST'
      
        '     left outer join CRMRAZRED on CRMRAZRED.CRM_RAZRED_ID = GOST' +
        '.NIVO_CLANSTVA'
      
        'WHERE ( (STATUS_GOSTA.STATUS_GOSTA_ID <> 1 and STATUS_GOSTA.STAT' +
        'US is null) OR'
      '        (GOST.CRM = 1) ) AND'
      '      PRIJAVA.PRIJAVLJEN <> '#39'S'#39' AND'
      '      PRIJAVA.DAT_ODH >= :DatR_Od AND'
      '      PRIJAVA.DAT_PRI <  :DatR_Do + 1'
      'union all'
      'select STATUS_GOSTA.STATUS_GOSTA_ID,'
      
        '       case when STATUS_GOSTA.STATUS_GOSTA_ID <> 1 and STATUS_GO' +
        'STA.STATUS is null then STATUS_GOSTA.NAZIV end as Status,'
      
        '       substr(case when GOST.CRM=1 then CRMRAZRED.OPIS end,1,30)' +
        ' as PZ_Status,'
      '       REZERV_DOLOCILA.GOST_ID,'
      '       REZERV_DOLOCILA.NAZIV_OSEBA as IMEGOSTA,'
      '       GOST.DAT_ROJSTVA,'
      '       DRZAVA.OZNAKA, '#39'Prihod'#39' as OBLIKA,'
      
        '       nvl(MIN(REZERV_PROSTORI.PROSTOR_ID),0) as SOBA, REZERV_DO' +
        'LOCILA.DATUM_ZAC PRIHOD, REZERV_DOLOCILA.DATUM_KON ODHOD,'
      '       REZERV_DOLOCILA.TIP_PK_ID, TIP_PRODKANAL.NAZIV,'
      '       REZERV_DOLOCILA.OBRAT_ID, STR_MESTO.NAZIV as OBRAT,'
      
        '       REZERV_DOLOCILA.OPOMBA || REZERV_DOLOCILA.OPOMBA2 as Opom' +
        'ba_R,'
      '       REZERV_DOLOCILA.OPOMBA_G,'
      
        '       REZERV_DOLOCILA.OPOMBA_Z || REZERV_DOLOCILA.OPOMBA_Z2 as ' +
        'Opomba_Z'
      'from REZERV_DOLOCILA'
      
        '     left outer join REZERV_PROSTORI on REZERV_PROSTORI.REZERVAC' +
        'IJA_ID = REZERV_DOLOCILA.REZERVACIJA_ID'
      
        '                                    and REZERV_PROSTORI.DOLOCILO' +
        '_ID = REZERV_DOLOCILA.DOLOCILO_ID'
      
        '     inner join STR_MESTO on STR_MESTO.STR_MESTO_ID = REZERV_DOL' +
        'OCILA.OBRAT_ID'
      
        '     left outer join DRZAVA on DRZAVA.DRZAVA_ID = REZERV_DOLOCIL' +
        'A.DRZAVA_ID'
      
        '     left outer join TIP_PRODKANAL on TIP_PRODKANAL.TIP_PK_ID = ' +
        'REZERV_DOLOCILA.TIP_PK_ID'
      
        '     left outer join STATUS_GOSTA on STATUS_GOSTA.STATUS_GOSTA_I' +
        'D = REZERV_DOLOCILA.STATUS_GOSTA'
      
        '     left outer join GOST on GOST.GOST_ID = REZERV_DOLOCILA.GOST' +
        '_ID'
      
        '     left outer join CRMRAZRED on CRMRAZRED.CRM_RAZRED_ID = GOST' +
        '.NIVO_CLANSTVA'
      
        'where ( (STATUS_GOSTA.STATUS_GOSTA_ID <> 1 and STATUS_GOSTA.STAT' +
        'US is null) OR'
      '        (GOST.CRM = 1) ) AND'
      '      REZERV_DOLOCILA.DATUM_KON >= :DatR_Od AND'
      '      REZERV_DOLOCILA.DATUM_ZAC <= :DatR_Do AND'
      '      REZERV_DOLOCILA.DATUM_ZAC >= :DatDanes AND'
      '      nvl(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'S'#39
      'group by STATUS_GOSTA.STATUS_GOSTA_ID,'
      
        '         case when STATUS_GOSTA.STATUS_GOSTA_ID <> 1 and STATUS_' +
        'GOSTA.STATUS is null then STATUS_GOSTA.NAZIV end,'
      
        '         substr(case when GOST.CRM=1 then CRMRAZRED.OPIS end,1,3' +
        '0),'
      '         REZERV_DOLOCILA.NAZIV_OSEBA,'
      '         GOST.DAT_ROJSTVA,'
      '         REZERV_DOLOCILA.GOST_ID,'
      
        '         DRZAVA.OZNAKA,REZERV_DOLOCILA.DATUM_ZAC, REZERV_DOLOCIL' +
        'A.DATUM_KON,'
      '         REZERV_DOLOCILA.TIP_PK_ID, TIP_PRODKANAL.NAZIV,'
      '         REZERV_DOLOCILA.OBRAT_ID, STR_MESTO.NAZIV,'
      '         REZERV_DOLOCILA.OPOMBA, REZERV_DOLOCILA.OPOMBA2,'
      '       REZERV_DOLOCILA.OPOMBA_G,'
      '       REZERV_DOLOCILA.OPOMBA_Z, REZERV_DOLOCILA.OPOMBA_Z2'
      ')')
    Left = 594
    Top = 34
    ParamData = <
      item
        Name = 'DatR_Od'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DatR_Do'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DatDanes'
        DataType = ftDate
        ParamType = ptInput
      end>
    object sqlStatusiGPZ_STATUS: TStringField
      DisplayLabel = 'PZ status'
      DisplayWidth = 20
      FieldName = 'PZ_STATUS'
      Size = 30
    end
    object sqlStatusiGSTATUS: TStringField
      DisplayLabel = 'Status gosta'
      DisplayWidth = 20
      FieldName = 'STATUS'
      Size = 30
    end
    object sqlStatusiGIMEGOSTA: TStringField
      DisplayLabel = 'Ime gosta'
      DisplayWidth = 40
      FieldName = 'IMEGOSTA'
      Size = 50
    end
    object sqlStatusiGDatum_roj: TDateField
      DisplayLabel = 'Datum rojstva'
      DisplayWidth = 10
      FieldKind = fkCalculated
      FieldName = 'Datum_roj'
      Calculated = True
    end
    object sqlStatusiGOZNAKA: TStringField
      DisplayLabel = 'Dr'#382'ava'
      DisplayWidth = 5
      FieldName = 'OZNAKA'
      Size = 5
    end
    object sqlStatusiGOBLIKA: TStringField
      DisplayLabel = ' '
      DisplayWidth = 10
      FieldName = 'OBLIKA'
      Size = 10
    end
    object sqlStatusiGSOBA: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Soba'
      DisplayWidth = 10
      FieldName = 'SOBA'
    end
    object sqlStatusiGPRIHOD: TDateTimeField
      DisplayLabel = 'Prihod'
      DisplayWidth = 10
      FieldName = 'PRIHOD'
    end
    object sqlStatusiGODHOD: TDateTimeField
      DisplayLabel = 'Odhod'
      DisplayWidth = 11
      FieldName = 'ODHOD'
    end
    object sqlStatusiGNAZIV: TStringField
      DisplayLabel = 'Prodajni kanal'
      DisplayWidth = 25
      FieldName = 'NAZIV'
      Size = 30
    end
    object sqlStatusiGOBRAT: TStringField
      DisplayLabel = 'Obrat'
      DisplayWidth = 30
      FieldName = 'OBRAT'
      Size = 30
    end
    object sqlStatusiGOPOMBA_R: TStringField
      DisplayLabel = 'Opomba recepcije'
      DisplayWidth = 200
      FieldName = 'OPOMBA_R'
      Origin = 'OPOMBA_R'
      Size = 1255
    end
    object sqlStatusiGOPOMBA_G: TStringField
      DisplayLabel = 'Opomba gospodinjstvo'
      DisplayWidth = 200
      FieldName = 'OPOMBA_G'
      Origin = 'OPOMBA_G'
      Size = 1000
    end
    object sqlStatusiGOPOMBA_Z: TStringField
      DisplayLabel = 'Opomba gostinstvo'
      DisplayWidth = 160
      FieldName = 'OPOMBA_Z'
      Origin = 'OPOMBA_Z'
      Size = 1150
    end
    object sqlStatusiGDAT_ROJSTVA: TDateTimeField
      DisplayWidth = 18
      FieldName = 'DAT_ROJSTVA'
      Origin = 'DAT_ROJSTVA'
      Visible = False
    end
    object sqlStatusiGTIP_PK_ID: TFloatField
      FieldName = 'TIP_PK_ID'
      Visible = False
    end
    object sqlStatusiGOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
      Visible = False
    end
    object sqlStatusiGGOST_ID: TFloatField
      FieldName = 'GOST_ID'
      Visible = False
    end
    object sqlStatusiGSTATUS_GOSTA_ID: TStringField
      FieldName = 'STATUS_GOSTA_ID'
      Visible = False
      Size = 3
    end
  end
  object dsStatusiG: TwwDataSource
    DataSet = sqlStatusiG
    Left = 662
    Top = 34
  end
  object sqlSG_osnova: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select * from ('
      'select STATUS_GOSTA.STATUS_GOSTA_ID,'
      
        '       case when STATUS_GOSTA.STATUS_GOSTA_ID<>1 and STATUS_GOST' +
        'A.STATUS is null then STATUS_GOSTA.NAZIV end as Status,'
      '       '#39'                              '#39' as PZ_Status,'
      '       GOST.GOST_ID,'
      '       GOST.NAZIV as IMEGOSTA,'
      '       GOST.DAT_ROJSTVA,'
      '       DRZAVA.OZNAKA, '#39'Prijavljen'#39' as OBLIKA,'
      
        '       PREMESTITEV.PROSTOR_ID as SOBA, PRIJAVA.DAT_PRI PRIHOD,--' +
        'Trunc(PRIJAVA.DAT_PRI) PRIHOD,'
      '       PRIJAVA.DAT_ODH ODHOD,'
      '       PRIJAVA.TIP_PK_ID, TIP_PRODKANAL.NAZIV,'
      '       PRIJAVA.OBRAT_ID, STR_MESTO.NAZIV as OBRAT,'
      
        '       REZERV_DOLOCILA.OPOMBA || REZERV_DOLOCILA.OPOMBA2 as OPOM' +
        'BA_R,'
      '       REZERV_DOLOCILA.OPOMBA_G,'
      
        '       REZERV_DOLOCILA.OPOMBA_Z || REZERV_DOLOCILA.OPOMBA_Z2 as ' +
        'OPOMBA_Z'
      'FROM PRIJAVA'
      
        '     left outer join REZERV_DOLOCILA on REZERV_DOLOCILA.REZERVAC' +
        'IJA_ID = PRIJAVA.REZERVACIJA_ID'
      
        '                                    and REZERV_DOLOCILA.DOLOCILO' +
        '_ID = PRIJAVA.POSTAVKA_ID'
      
        '     left outer join TIP_PRODKANAL on TIP_PRODKANAL.TIP_PK_ID = ' +
        'PRIJAVA.TIP_PK_ID'
      
        '     inner join PREMESTITEV on PREMESTITEV.PRIJAVA_ID = PRIJAVA.' +
        'PRIJAVA_ID'
      '                           and PREMESTITEV.VRSTA_PROSTORA = 0'
      '                           and PREMESTITEV.VRSTA_STORITVE = 3'
      '                           and PREMESTITEV.STATUS = '#39'A'#39
      
        '     inner join STR_MESTO on STR_MESTO.STR_MESTO_ID = PRIJAVA.OB' +
        'RAT_ID'
      '     inner join GOST on GOST.GOST_ID = PRIJAVA.GOST_ID'
      '     left outer join DRZAVA on DRZAVA.DRZAVA_ID = GOST.DRZAVA_ID'
      
        '     left outer join STATUS_GOSTA on STATUS_GOSTA.STATUS_GOSTA_I' +
        'D = GOST.STALNOST'
      
        'WHERE STATUS_GOSTA.STATUS_GOSTA_ID <> 1 and STATUS_GOSTA.STATUS ' +
        'is null and'
      '      PRIJAVA.PRIJAVLJEN <> '#39'S'#39' AND'
      '      PRIJAVA.DAT_ODH >= :DatR_Od AND'
      '      PRIJAVA.DAT_PRI <= :DatR_Do'
      'union all'
      'select STATUS_GOSTA.STATUS_GOSTA_ID,'
      
        '       case when STATUS_GOSTA.STATUS_GOSTA_ID <> 1 and STATUS_GO' +
        'STA.STATUS is null then STATUS_GOSTA.NAZIV end as Status,'
      '       '#39'                              '#39' as PZ_Status,'
      '       REZERV_DOLOCILA.GOST_ID,'
      '       REZERV_DOLOCILA.NAZIV_OSEBA as IMEGOSTA,'
      '       GOST.DAT_ROJSTVA,'
      '       DRZAVA.OZNAKA, '#39'Prihod'#39' as OBLIKA,'
      
        '       nvl(MIN(REZERV_PROSTORI.PROSTOR_ID),0) as SOBA, REZERV_DO' +
        'LOCILA.DATUM_ZAC PRIHOD, REZERV_DOLOCILA.DATUM_KON ODHOD,'
      '       REZERV_DOLOCILA.TIP_PK_ID, TIP_PRODKANAL.NAZIV,'
      '       REZERV_DOLOCILA.OBRAT_ID, STR_MESTO.NAZIV as OBRAT,'
      
        '       REZERV_DOLOCILA.OPOMBA || REZERV_DOLOCILA.OPOMBA2 as Opom' +
        'ba_R,'
      '       REZERV_DOLOCILA.OPOMBA_G,'
      
        '       REZERV_DOLOCILA.OPOMBA_Z || REZERV_DOLOCILA.OPOMBA_Z2 as ' +
        'Opomba_Z'
      'from REZERV_DOLOCILA'
      
        '     left outer join REZERV_PROSTORI on REZERV_PROSTORI.REZERVAC' +
        'IJA_ID = REZERV_DOLOCILA.REZERVACIJA_ID'
      
        '                                    and REZERV_PROSTORI.DOLOCILO' +
        '_ID = REZERV_DOLOCILA.DOLOCILO_ID'
      
        '     inner join STR_MESTO on STR_MESTO.STR_MESTO_ID = REZERV_DOL' +
        'OCILA.OBRAT_ID'
      
        '     left outer join DRZAVA on DRZAVA.DRZAVA_ID = REZERV_DOLOCIL' +
        'A.DRZAVA_ID'
      
        '     left outer join TIP_PRODKANAL on TIP_PRODKANAL.TIP_PK_ID = ' +
        'REZERV_DOLOCILA.TIP_PK_ID'
      
        '     left outer join STATUS_GOSTA on STATUS_GOSTA.STATUS_GOSTA_I' +
        'D = REZERV_DOLOCILA.STATUS_GOSTA'
      
        '     left outer join GOST on GOST.GOST_ID = REZERV_DOLOCILA.GOST' +
        '_ID'
      
        'where STATUS_GOSTA.STATUS_GOSTA_ID <> 1 and STATUS_GOSTA.STATUS ' +
        'is null and'
      '      REZERV_DOLOCILA.DATUM_KON >= :DatR_Od AND'
      '      REZERV_DOLOCILA.DATUM_ZAC <= :DatR_Do AND'
      '      REZERV_DOLOCILA.DATUM_ZAC >= :DatDanes AND'
      '      nvl(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'S'#39
      'group by STATUS_GOSTA.STATUS_GOSTA_ID,'
      
        '         case when STATUS_GOSTA.STATUS_GOSTA_ID <> 1 and STATUS_' +
        'GOSTA.STATUS is null then STATUS_GOSTA.NAZIV end,'
      '         REZERV_DOLOCILA.NAZIV_OSEBA,'
      '         GOST.DAT_ROJSTVA,'
      '         REZERV_DOLOCILA.GOST_ID,'
      
        '         DRZAVA.OZNAKA,REZERV_DOLOCILA.DATUM_ZAC, REZERV_DOLOCIL' +
        'A.DATUM_KON,'
      '         REZERV_DOLOCILA.TIP_PK_ID, TIP_PRODKANAL.NAZIV,'
      '         REZERV_DOLOCILA.OBRAT_ID, STR_MESTO.NAZIV,'
      '         REZERV_DOLOCILA.OPOMBA, REZERV_DOLOCILA.OPOMBA2,'
      '       REZERV_DOLOCILA.OPOMBA_G,'
      '       REZERV_DOLOCILA.OPOMBA_Z, REZERV_DOLOCILA.OPOMBA_Z2'
      ') G')
    Left = 744
    Top = 34
    ParamData = <
      item
        Name = 'DatR_Od'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DatR_Do'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DatDanes'
        DataType = ftDate
        ParamType = ptInput
      end>
  end
  object sqlSG_osnova_CRM: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select * from ('
      'select STATUS_GOSTA.STATUS_GOSTA_ID,'
      
        '       case when STATUS_GOSTA.STATUS_GOSTA_ID<>1 and STATUS_GOST' +
        'A.STATUS is null then STATUS_GOSTA.NAZIV end as Status,'
      
        '       substr(case when GOST.CRM=1 then CRMRAZRED.OPIS end,1,30)' +
        ' as PZ_Status,'
      '       GOST.GOST_ID,'
      '       GOST.NAZIV as IMEGOSTA,'
      '       GOST.DAT_ROJSTVA,'
      '       DRZAVA.OZNAKA, '#39'Prijavljen'#39' as OBLIKA,'
      
        '       PREMESTITEV.PROSTOR_ID as SOBA, Trunc(PRIJAVA.DAT_PRI) PR' +
        'IHOD, PRIJAVA.DAT_ODH ODHOD,'
      '       PRIJAVA.TIP_PK_ID, TIP_PRODKANAL.NAZIV,'
      '       PRIJAVA.OBRAT_ID, STR_MESTO.NAZIV as OBRAT,'
      
        '       REZERV_DOLOCILA.OPOMBA || REZERV_DOLOCILA.OPOMBA2 as OPOM' +
        'BA_R,'
      '       REZERV_DOLOCILA.OPOMBA_G,'
      
        '       REZERV_DOLOCILA.OPOMBA_Z || REZERV_DOLOCILA.OPOMBA_Z2 as ' +
        'OPOMBA_Z'
      'FROM PRIJAVA'
      
        '     left outer join REZERV_DOLOCILA on REZERV_DOLOCILA.REZERVAC' +
        'IJA_ID = PRIJAVA.REZERVACIJA_ID'
      
        '                                    and REZERV_DOLOCILA.DOLOCILO' +
        '_ID = PRIJAVA.POSTAVKA_ID'
      
        '     left outer join TIP_PRODKANAL on TIP_PRODKANAL.TIP_PK_ID = ' +
        'PRIJAVA.TIP_PK_ID'
      
        '     inner join PREMESTITEV on PREMESTITEV.PRIJAVA_ID = PRIJAVA.' +
        'PRIJAVA_ID'
      '                           and PREMESTITEV.VRSTA_PROSTORA = 0'
      '                           and PREMESTITEV.VRSTA_STORITVE = 3'
      '                           and PREMESTITEV.STATUS = '#39'A'#39
      
        '     inner join STR_MESTO on STR_MESTO.STR_MESTO_ID = PRIJAVA.OB' +
        'RAT_ID'
      '     inner join GOST on GOST.GOST_ID = PRIJAVA.GOST_ID'
      '     left outer join DRZAVA on DRZAVA.DRZAVA_ID = GOST.DRZAVA_ID'
      
        '     left outer join STATUS_GOSTA on STATUS_GOSTA.STATUS_GOSTA_I' +
        'D = GOST.STALNOST'
      
        '     left outer join CRMRAZRED on CRMRAZRED.CRM_RAZRED_ID = GOST' +
        '.NIVO_CLANSTVA'
      
        'WHERE ( (STATUS_GOSTA.STATUS_GOSTA_ID <> 1 and STATUS_GOSTA.STAT' +
        'US is null) OR'
      '        (GOST.CRM = 1) ) AND'
      '      PRIJAVA.PRIJAVLJEN <> '#39'S'#39' AND'
      '      PRIJAVA.DAT_ODH >= :DatR_Od AND'
      '      PRIJAVA.DAT_PRI <  :DatR_Do + 1'
      'union all'
      'select STATUS_GOSTA.STATUS_GOSTA_ID,'
      
        '       case when STATUS_GOSTA.STATUS_GOSTA_ID <> 1 and STATUS_GO' +
        'STA.STATUS is null then STATUS_GOSTA.NAZIV end as Status,'
      
        '       substr(case when GOST.CRM=1 then CRMRAZRED.OPIS end,1,30)' +
        ' as PZ_Status,'
      '       REZERV_DOLOCILA.GOST_ID,'
      '       REZERV_DOLOCILA.NAZIV_OSEBA as IMEGOSTA,'
      '       GOST.DAT_ROJSTVA,'
      '       DRZAVA.OZNAKA, '#39'Prihod'#39' as OBLIKA,'
      
        '       nvl(MIN(REZERV_PROSTORI.PROSTOR_ID),0) as SOBA, REZERV_DO' +
        'LOCILA.DATUM_ZAC PRIHOD, REZERV_DOLOCILA.DATUM_KON ODHOD,'
      '       REZERV_DOLOCILA.TIP_PK_ID, TIP_PRODKANAL.NAZIV,'
      '       REZERV_DOLOCILA.OBRAT_ID, STR_MESTO.NAZIV as OBRAT,'
      
        '       REZERV_DOLOCILA.OPOMBA || REZERV_DOLOCILA.OPOMBA2 as Opom' +
        'ba_R,'
      '       REZERV_DOLOCILA.OPOMBA_G,'
      
        '       REZERV_DOLOCILA.OPOMBA_Z || REZERV_DOLOCILA.OPOMBA_Z2 as ' +
        'Opomba_Z'
      'from REZERV_DOLOCILA'
      
        '     left outer join REZERV_PROSTORI on REZERV_PROSTORI.REZERVAC' +
        'IJA_ID = REZERV_DOLOCILA.REZERVACIJA_ID'
      
        '                                    and REZERV_PROSTORI.DOLOCILO' +
        '_ID = REZERV_DOLOCILA.DOLOCILO_ID'
      
        '     inner join STR_MESTO on STR_MESTO.STR_MESTO_ID = REZERV_DOL' +
        'OCILA.OBRAT_ID'
      
        '     left outer join DRZAVA on DRZAVA.DRZAVA_ID = REZERV_DOLOCIL' +
        'A.DRZAVA_ID'
      
        '     left outer join TIP_PRODKANAL on TIP_PRODKANAL.TIP_PK_ID = ' +
        'REZERV_DOLOCILA.TIP_PK_ID'
      
        '     left outer join STATUS_GOSTA on STATUS_GOSTA.STATUS_GOSTA_I' +
        'D = REZERV_DOLOCILA.STATUS_GOSTA'
      
        '     left outer join GOST on GOST.GOST_ID = REZERV_DOLOCILA.GOST' +
        '_ID'
      
        '     left outer join CRMRAZRED on CRMRAZRED.CRM_RAZRED_ID = GOST' +
        '.NIVO_CLANSTVA'
      
        'where ( (STATUS_GOSTA.STATUS_GOSTA_ID <> 1 and STATUS_GOSTA.STAT' +
        'US is null) OR'
      '        (GOST.CRM = 1) ) AND'
      '      REZERV_DOLOCILA.DATUM_KON >= :DatR_Od AND'
      '      REZERV_DOLOCILA.DATUM_ZAC <= :DatR_Do AND'
      '      REZERV_DOLOCILA.DATUM_ZAC >= :DatDanes AND'
      '      nvl(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'S'#39
      'group by STATUS_GOSTA.STATUS_GOSTA_ID,'
      
        '         case when STATUS_GOSTA.STATUS_GOSTA_ID <> 1 and STATUS_' +
        'GOSTA.STATUS is null then STATUS_GOSTA.NAZIV end,'
      
        '         substr(case when GOST.CRM=1 then CRMRAZRED.OPIS end,1,3' +
        '0),'
      '         REZERV_DOLOCILA.NAZIV_OSEBA,'
      '         GOST.DAT_ROJSTVA,'
      '         REZERV_DOLOCILA.GOST_ID,'
      
        '         DRZAVA.OZNAKA,REZERV_DOLOCILA.DATUM_ZAC, REZERV_DOLOCIL' +
        'A.DATUM_KON,'
      '         REZERV_DOLOCILA.TIP_PK_ID, TIP_PRODKANAL.NAZIV,'
      '         REZERV_DOLOCILA.OBRAT_ID, STR_MESTO.NAZIV,'
      '         REZERV_DOLOCILA.OPOMBA, REZERV_DOLOCILA.OPOMBA2,'
      '       REZERV_DOLOCILA.OPOMBA_G,'
      '       REZERV_DOLOCILA.OPOMBA_Z, REZERV_DOLOCILA.OPOMBA_Z2'
      ')')
    Left = 892
    Top = 44
    ParamData = <
      item
        Name = 'DatR_Od'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DatR_Do'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DatDanes'
        DataType = ftDate
        ParamType = ptInput
      end>
  end
  object sqlStatus_gosta: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select * from STATUS_GOSTA')
    Left = 790
    Top = 94
    object sqlStatus_gostaNAZIV: TStringField
      DisplayWidth = 30
      FieldName = 'NAZIV'
      Size = 30
    end
    object sqlStatus_gostaSTATUS_GOSTA_ID: TStringField
      DisplayWidth = 3
      FieldName = 'STATUS_GOSTA_ID'
      Visible = False
      Size = 3
    end
  end
end
