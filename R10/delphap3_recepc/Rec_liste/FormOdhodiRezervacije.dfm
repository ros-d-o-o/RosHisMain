object frmOdhodiRezervacije: TfrmOdhodiRezervacije
  Left = 71
  Top = 139
  Caption = 'Seznam odhodov preko rezervacij'
  ClientHeight = 378
  ClientWidth = 624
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
    Top = 359
    Width = 624
    Height = 19
    Panels = <>
    ExplicitTop = 358
    ExplicitWidth = 620
  end
  object grdOdhodi: TDBGrid
    Left = 0
    Top = 145
    Width = 624
    Height = 177
    Align = alClient
    DataSource = dmListe.dsOdhodi_rez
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
    OnEnter = grdOdhodiEnter
    Columns = <
      item
        Expanded = False
        FieldName = 'ODHOD'
        Title.Caption = 'Datum odhoda'
        Width = 85
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'TIP'
        Title.Caption = 'Tip prostora'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NAZIV'
        Title.Caption = 'Naziv'
        Width = 202
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Opis'
        Title.Caption = 'Oznaka'
        Width = 80
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'OSEB'
        Title.Caption = #352'tevilo oseb'
        Width = 80
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'SOB'
        Title.Caption = #352'tevilo sob'
        Width = 80
        Visible = True
      end>
  end
  object pnlGlava: TPanel
    Left = 0
    Top = 0
    Width = 624
    Height = 145
    Align = alTop
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    object Label2: TLabel
      Left = 34
      Top = 42
      Width = 37
      Height = 16
      Caption = 'Obrat:'
    end
    object Label4: TLabel
      Left = 3
      Top = 69
      Width = 68
      Height = 16
      Caption = 'Od datuma:'
    end
    object Label5: TLabel
      Left = 228
      Top = 69
      Width = 67
      Height = 16
      Caption = 'Do datuma:'
    end
    object Label10: TLabel
      Left = 21
      Top = 96
      Width = 50
      Height = 16
      Caption = 'Razvrsti:'
    end
    object rgOblika: TRadioGroup
      Left = 77
      Top = 92
      Width = 340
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
        'Po tipih'
        'Po oznaki')
      TabOrder = 3
    end
    object EditObrat: TEdit
      Left = 77
      Top = 39
      Width = 340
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
      Left = 77
      Top = 66
      Width = 121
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
      OnExit = EditDatumExit
    end
    object EditDatumDo: TMaskEdit
      Left = 296
      Top = 66
      Width = 121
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
      OnExit = EditDatumExit
    end
    object cbPoTipih: TCheckBox
      Left = 0
      Top = 124
      Width = 150
      Height = 17
      Alignment = taLeftJustify
      Caption = 'Prika'#382'i tipe prostorov'
      Checked = True
      State = cbChecked
      TabOrder = 4
    end
    object Panel4: TPanel
      Left = 1
      Top = 1
      Width = 622
      Height = 32
      Align = alTop
      Caption = 'Seznam odhodov preko rezervacij'
      Color = 12477460
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentBackground = False
      ParentFont = False
      TabOrder = 5
      ExplicitWidth = 618
    end
  end
  object pnlGumbi: TPanel
    Left = 0
    Top = 322
    Width = 624
    Height = 37
    Align = alBottom
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    ExplicitTop = 321
    ExplicitWidth = 620
    DesignSize = (
      624
      37)
    object btnCancel: TBitBtn
      Left = 536
      Top = 6
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Zapri'
      Kind = bkCancel
      NumGlyphs = 2
      TabOrder = 0
      ExplicitLeft = 532
    end
    object btnTiskaj: TBitBtn
      Left = 3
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
  object sqlOdh_OLIMJE: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'FROM ('
      'SELECT PRIJAVA.DAT_ODH as Odhod,'
      
        '       PREMESTITEV.TIP_PROSTOR_ID as Tip, TIP_PROSTOR.NAZIV as N' +
        'aziv,'
      '       DECODE(nvl(ZAK.STEVILO,0),1,'#39'N'#39','#39'P'#39') as Oznaka,'
      '       COUNT(DISTINCT PRIJAVA.PRIJAVA_ID) as Oseb,'
      '       COUNT(DISTINCT PREMESTITEV.PROSTOR_ID) as Sob'
      'FROM PRIJAVA, PREMESTITEV, TIP_PROSTOR,'
      '     (select PROSTOR_ID,STEVILO from ZAKUP'
      '      where OBRAT_ID=:Obrat'
      '        and PROSTOR_ID<>0'
      '        and DATUM_OD < :DatDo'
      '        and DATUM_DO >= :DatOd) ZAK'
      'WHERE PRIJAVA.PRIJAVA_ID = PREMESTITEV.PRIJAVA_ID  and'
      
        '      PREMESTITEV.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID an' +
        'd'
      '      PREMESTITEV.PROSTOR_ID = ZAK.PROSTOR_ID(+) and'
      '      PREMESTITEV.VRSTA_PROSTORA = 0 and'
      '      PREMESTITEV.VRSTA_STORITVE = 3 and'
      '      PREMESTITEV.STATUS <> '#39'N'#39' and'
      '      PRIJAVA.PRIJAVLJEN <> '#39'S'#39' and'
      '      PRIJAVA.DAT_ODH >= :DatOd and'
      '      PRIJAVA.DAT_ODH <= :DatDo and'
      '      PRIJAVA.OBRAT_ID = :Obrat'
      
        'GROUP BY PRIJAVA.DAT_ODH,PREMESTITEV.TIP_PROSTOR_ID, TIP_PROSTOR' +
        '.NAZIV,ZAK.STEVILO'
      'UNION'
      'select REZERV_DOLOCILA.DATUM_KON as Odhod,'
      
        '       REZERV_DOLOCILA.TIP_PROSTORA as Tip, TIP_PROSTOR.NAZIV as' +
        ' Naziv,'
      '       '#39'R'#39' as Oznaka,'
      
        '       SUM(decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCI' +
        'LA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCIL' +
        'A.KORISTI_OSEB)) as Oseb,'
      
        '       SUM(REZERV_DOLOCILA.KOLIKO_SOB - Round(REZERV_DOLOCILA.KO' +
        'RISTI_OSEB /'
      
        #9#9#9#9'              (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.K' +
        'OLIKO_SOB))) as Sob'
      'from REZERV_DOLOCILA,TIP_PROSTOR'
      
        'where REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID ' +
        'and'
      '      nvl(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'S'#39' and'
      '      REZERV_DOLOCILA.DATUM_KON >= :DatOd and'
      '      REZERV_DOLOCILA.DATUM_KON <= :DatDo and'
      '      REZERV_DOLOCILA.DATUM_ZAC >= :Danes and'
      '      REZERV_DOLOCILA.OBRAT_ID = :Obrat'
      
        'group by REZERV_DOLOCILA.DATUM_KON,REZERV_DOLOCILA.TIP_PROSTORA,' +
        'TIP_PROSTOR.NAZIV'
      ') A'
      '')
    Left = 580
    Top = 32
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
        Value = 2101011
      end
      item
        Name = 'DatDo'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 36677d
      end
      item
        Name = 'DatOd'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 36636d
      end
      item
        Name = 'Danes'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 36650d
      end>
  end
  object sqlOdh_osn: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'FROM ('
      'SELECT PRIJAVA.DAT_ODH as Odhod,'
      
        '       PREMESTITEV.TIP_PROSTOR_ID as Tip, TIP_PROSTOR.NAZIV as N' +
        'aziv,'
      '       '#39'P'#39' as Oznaka,'
      '       COUNT(DISTINCT PRIJAVA.PRIJAVA_ID) as Oseb,'
      '       COUNT(DISTINCT PREMESTITEV.PROSTOR_ID) as Sob'
      'FROM PRIJAVA, PREMESTITEV, TIP_PROSTOR'
      'WHERE PRIJAVA.PRIJAVA_ID = PREMESTITEV.PRIJAVA_ID  and'
      
        '      PREMESTITEV.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID an' +
        'd'
      '      PREMESTITEV.VRSTA_PROSTORA = 0 and'
      '      PREMESTITEV.VRSTA_STORITVE = 3 and'
      '      PREMESTITEV.STATUS <> '#39'N'#39' and'
      '      PRIJAVA.PRIJAVLJEN <> '#39'S'#39' and'
      '      PRIJAVA.DAT_ODH >= :DatOd and'
      '      PRIJAVA.DAT_ODH <= :DatDo and'
      '      PRIJAVA.OBRAT_ID = :Obrat'
      
        'GROUP BY PRIJAVA.DAT_ODH,PREMESTITEV.TIP_PROSTOR_ID, TIP_PROSTOR' +
        '.NAZIV'
      'UNION'
      'select REZERV_DOLOCILA.DATUM_KON as Odhod,'
      
        '       REZERV_DOLOCILA.TIP_PROSTORA as Tip, TIP_PROSTOR.NAZIV as' +
        ' Naziv,'
      '       '#39'R'#39' as Oznaka,'
      
        '       SUM(decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCI' +
        'LA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCIL' +
        'A.KORISTI_OSEB)) as Oseb,'
      
        '       SUM(REZERV_DOLOCILA.KOLIKO_SOB - Round(REZERV_DOLOCILA.KO' +
        'RISTI_OSEB /'
      
        #9#9#9#9'              (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.K' +
        'OLIKO_SOB))) as Sob'
      'from REZERV_DOLOCILA,TIP_PROSTOR'
      
        'where REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID ' +
        'and'
      '      nvl(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'S'#39' and'
      '      REZERV_DOLOCILA.DATUM_KON >= :DatOd and'
      '      REZERV_DOLOCILA.DATUM_KON <= :DatDo and'
      '      REZERV_DOLOCILA.DATUM_ZAC >= :Danes and'
      '      REZERV_DOLOCILA.OBRAT_ID = :Obrat'
      
        'group by REZERV_DOLOCILA.DATUM_KON,REZERV_DOLOCILA.TIP_PROSTORA,' +
        'TIP_PROSTOR.NAZIV'
      ') A'
      '')
    Left = 526
    Top = 32
    ParamData = <
      item
        Name = 'DatOd'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 36636d
      end
      item
        Name = 'DatDo'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 36677d
      end
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
        Value = 2101011
      end
      item
        Name = 'Danes'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 36650d
      end>
  end
end
