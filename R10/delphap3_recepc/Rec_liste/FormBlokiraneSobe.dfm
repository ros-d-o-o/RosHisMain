object frmBlokiraneSobe: TfrmBlokiraneSobe
  Left = 124
  Top = 191
  Caption = 'Blokirane sobe'
  ClientHeight = 379
  ClientWidth = 776
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poScreenCenter
  WindowState = wsMaximized
  OnShow = FormShow
  TextHeight = 13
  object StatusBar1: TStatusBar
    Left = 0
    Top = 360
    Width = 776
    Height = 19
    Panels = <>
    ExplicitTop = 359
    ExplicitWidth = 772
  end
  object pnlGlava: TPanel
    Left = 0
    Top = 0
    Width = 776
    Height = 73
    Align = alTop
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    ExplicitWidth = 772
    object Label2: TLabel
      Left = 25
      Top = 41
      Width = 37
      Height = 16
      Caption = 'Obrat:'
    end
    object EditObrat: TEdit
      Left = 68
      Top = 39
      Width = 277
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
    object Panel4: TPanel
      Left = 1
      Top = 1
      Width = 774
      Height = 32
      Align = alTop
      Caption = 'Blokirane sobe - Fizi'#269'ne rezervacije sob'
      Color = 12477460
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentBackground = False
      ParentFont = False
      TabOrder = 1
      ExplicitWidth = 770
    end
  end
  object pnlGumbi: TPanel
    Left = 0
    Top = 323
    Width = 776
    Height = 37
    Align = alBottom
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    ExplicitTop = 322
    ExplicitWidth = 772
    DesignSize = (
      776
      37)
    object btnCancel: TBitBtn
      Left = 692
      Top = 6
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Zapri'
      Kind = bkCancel
      NumGlyphs = 2
      TabOrder = 0
      ExplicitLeft = 688
    end
    object btnTiskaj: TBitBtn
      Left = 5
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
  end
  object grdBlokirane: TwwDBGrid
    Left = 0
    Top = 73
    Width = 776
    Height = 250
    Selected.Strings = (
      'PROSTOR_ID'#9'10'#9'Soba'
      'ImeGosta'#9'40'#9'Ime gosta'
      'DATUM_ZAC'#9'12'#9'Prihod'
      'DATUM_KON'#9'12'#9'Odhod'
      'Opis'#9'20'#9'Opis'
      'OPOMBA'#9'150'#9'Opomba')
    IniAttributes.Delimiter = ';;'
    IniAttributes.UnicodeIniFile = False
    TitleColor = clBtnFace
    FixedCols = 0
    ShowHorzScrollBar = True
    Align = alClient
    BorderStyle = bsNone
    DataSource = dsBlokirane
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    Options = [dgEditing, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit, dgWordWrap]
    ParentFont = False
    TabOrder = 1
    TitleAlignment = taLeftJustify
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -13
    TitleFont.Name = 'Tahoma'
    TitleFont.Style = []
    TitleLines = 1
    TitleButtons = False
    ExplicitWidth = 772
    ExplicitHeight = 249
  end
  object dsBlokirane: TwwDataSource
    DataSet = sqlBlokirane
    Left = 474
    Top = 32
  end
  object sqlBlokirane: TFDQuery
    OnCalcFields = sqlBlokiraneCalcFields
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select PROSTOR_ID, DATUM_ZAC, DATUM_KON,'
      '       Naziv_dol,'
      '       Naziv_sob,'
      '       REZERVACIJA_ID,'
      '       OPOMBA'
      'from ('
      
        'select BLOKIRANE_SOBE.PROSTOR_ID, BLOKIRANE_SOBE.DATUM_ZAC, BLOK' +
        'IRANE_SOBE.DATUM_KON,'
      
        '       BLOKIRANE_SOBE.NAZIV_OSEBA as Naziv_dol,'#39#39' as Naziv_sob, ' +
        '-2.0 as REZERVACIJA_ID,BLOKIRANE_SOBE.OPOMBA'
      'from BLOKIRANE_SOBE'
      'where BLOKIRANE_SOBE.OBRAT_ID = :Obrat'
      
        '  and ((BLOKIRANE_SOBE.OBLIKA=0 AND BLOKIRANE_SOBE.DATUM_ZAC >= ' +
        ':Danes) OR'
      
        '       (BLOKIRANE_SOBE.OBLIKA=1 AND BLOKIRANE_SOBE.DATUM_KON > :' +
        'Danes))'
      'union all'
      
        'select REZERV_PROSTORI.PROSTOR_ID,REZERV_DOLOCILA.DATUM_ZAC,REZE' +
        'RV_DOLOCILA.DATUM_KON,'
      
        '       REZERV_DOLOCILA.NAZIV_OSEBA as Naziv_dol,REZERV_PROSTORI.' +
        'NAZIV_OSEBA as Naziv_sob,'
      
        '       REZERV_PROSTORI.REZERVACIJA_ID,substr(REZERV_DOLOCILA.OPO' +
        'MBA,1,150) OPOMBA'
      'from REZERV_PROSTORI,REZERV_DOLOCILA'
      
        'where REZERV_PROSTORI.REZERVACIJA_ID = REZERV_DOLOCILA.REZERVACI' +
        'JA_ID'
      '  and REZERV_PROSTORI.DOLOCILO_ID = REZERV_DOLOCILA.DOLOCILO_ID'
      '  and nvl(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'S'#39
      '  and REZERV_PROSTORI.KOLIKO_OSEB>REZERV_PROSTORI.KORISTI_OSEB'
      '  and REZERV_DOLOCILA.DATUM_ZAC >= :Danes'
      '  and REZERV_DOLOCILA.OBRAT_ID = :Obrat'
      'union all'
      
        'select PREMESTITEV.PROSTOR_ID,PREMESTITEV.DAT_ZAC as DATUM_ZAC,P' +
        'REMESTITEV.DAT_KON as DATUM_KON,'
      
        '       GOST.NAZIV as Naziv_dol,'#39#39' as Naziv_sob, -1.0 as REZERVAC' +
        'IJA_ID, substr(PRIJAVA.OPOMBA,1,150)'
      'from PREMESTITEV, PRIJAVA, GOST'
      'where PRIJAVA.PRIJAVA_ID = PREMESTITEV.PRIJAVA_ID'
      '  and PRIJAVA.OBRAT_ID = PREMESTITEV.OBRAT_ID'
      '  and PRIJAVA.GOST_ID = GOST.GOST_ID'
      '  and PREMESTITEV.PRIJAVLJEN = '#39'D'#39
      '  and PREMESTITEV.STATUS = '#39'B'#39
      '  and PREMESTITEV.VRSTA_STORITVE = 3'
      '  and PREMESTITEV.OBRAT_ID = :Obrat'
      '  and PREMESTITEV.DAT_ZAC > :Danes'
      ') B'
      'order by PROSTOR_ID,DATUM_ZAC'
      '')
    Left = 404
    Top = 32
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1001011
      end
      item
        Name = 'Danes'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 37500d
      end>
    object sqlBlokiranePROSTOR_ID: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Soba'
      DisplayWidth = 10
      FieldName = 'PROSTOR_ID'
    end
    object sqlBlokiraneImeGosta: TStringField
      DisplayLabel = 'Ime gosta'
      DisplayWidth = 40
      FieldKind = fkCalculated
      FieldName = 'ImeGosta'
      Size = 30
      Calculated = True
    end
    object sqlBlokiraneDATUM_ZAC: TDateTimeField
      DisplayLabel = 'Prihod'
      DisplayWidth = 12
      FieldName = 'DATUM_ZAC'
    end
    object sqlBlokiraneDATUM_KON: TDateTimeField
      DisplayLabel = 'Odhod'
      DisplayWidth = 12
      FieldName = 'DATUM_KON'
    end
    object sqlBlokiraneOpis: TStringField
      DisplayWidth = 20
      FieldKind = fkCalculated
      FieldName = 'Opis'
      Calculated = True
    end
    object sqlBlokiraneOPOMBA: TStringField
      DisplayLabel = 'Opomba'
      DisplayWidth = 150
      FieldName = 'OPOMBA'
      Size = 150
    end
    object sqlBlokiraneREZERVACIJA_ID: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Rezervacija'
      DisplayWidth = 12
      FieldName = 'REZERVACIJA_ID'
      Visible = False
    end
    object sqlBlokiraneNAZIV_DOL: TStringField
      FieldName = 'NAZIV_DOL'
      Visible = False
      Size = 50
    end
    object sqlBlokiraneNAZIV_SOB: TStringField
      FieldName = 'NAZIV_SOB'
      Visible = False
      Size = 50
    end
  end
end
