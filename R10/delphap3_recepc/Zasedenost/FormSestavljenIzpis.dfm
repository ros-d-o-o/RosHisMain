object frmSestavljenIzpis: TfrmSestavljenIzpis
  Left = 413
  Top = 229
  Width = 538
  Height = 634
  Caption = 'frmSestavljenIzpis'
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  KeyPreview = True
  Scaled = False
  OnCreate = FormCreate
  OnKeyPress = FormKeyPress
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object GBPolja: TGroupBox
    Left = 0
    Top = 359
    Width = 530
    Height = 200
    Align = alBottom
    TabOrder = 6
    object SpeedButton1: TSpeedButton
      Left = 206
      Top = 28
      Width = 25
      Height = 32
      Caption = '<'
      OnClick = SpeedButton1Click
    end
    object SpeedButton2: TSpeedButton
      Left = 206
      Top = 60
      Width = 25
      Height = 32
      Caption = '>'
      OnClick = SpeedButton2Click
    end
    object SpeedButton3: TSpeedButton
      Left = 206
      Top = 92
      Width = 25
      Height = 32
      Caption = '>>'
      OnClick = SpeedButton3Click
    end
    object Label15: TLabel
      Left = 14
      Top = 173
      Width = 69
      Height = 13
      Caption = 'Naslov reporta'
    end
    object Label7: TLabel
      Left = 16
      Top = 9
      Width = 77
      Height = 13
      Caption = 'Sortiraj po poljih:'
    end
    object Label8: TLabel
      Left = 237
      Top = 9
      Width = 59
      Height = 13
      Caption = 'Prika~i polja:'
    end
    object ShraniBtn: TSpeedButton
      Left = 441
      Top = 56
      Width = 73
      Height = 25
      Caption = '&Shrani'
      OnClick = ShraniBtnClick
    end
    object NaloziBtn: TSpeedButton
      Left = 441
      Top = 88
      Width = 73
      Height = 25
      Caption = '&Nalo~i'
      OnClick = NaloziBtnClick
    end
    object CBPolja: TCheckListBox
      Left = 235
      Top = 24
      Width = 182
      Height = 142
      ItemHeight = 13
      TabOrder = 0
    end
    object ListSort: TCheckListBox
      Left = 15
      Top = 24
      Width = 186
      Height = 142
      ItemHeight = 13
      TabOrder = 1
    end
    object EdNaslov: TEdit
      Left = 86
      Top = 171
      Width = 331
      Height = 21
      TabOrder = 2
      Text = 'EdNaslov'
    end
    object cbPromet: TCheckBox
      Left = 442
      Top = 26
      Width = 70
      Height = 17
      Caption = 'Promet'
      TabOrder = 3
    end
  end
  object GroupBox1: TGroupBox
    Left = 0
    Top = 0
    Width = 530
    Height = 41
    Align = alTop
    Caption = 'Izbor po'
    Color = clBtnFace
    ParentColor = False
    TabOrder = 0
    object CBStrm: TCheckBox
      Left = 94
      Top = 16
      Width = 116
      Height = 17
      Caption = 'Stroakovnem mestu'
      State = cbChecked
      TabOrder = 1
      OnClick = CBStrmClick
      OnExit = CBStrmExit
    end
    object CBDne: TCheckBox
      Left = 10
      Top = 16
      Width = 61
      Height = 17
      Caption = 'Datumu'
      Color = clBtnFace
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentColor = False
      ParentFont = False
      State = cbChecked
      TabOrder = 0
      OnClick = CBDneClick
      OnExit = CBDneExit
    end
    object CBPar: TCheckBox
      Left = 230
      Top = 16
      Width = 61
      Height = 17
      Caption = 'Skupini'
      TabOrder = 2
      OnClick = CBParClick
      OnExit = CBParExit
    end
    object CBPlac: TCheckBox
      Left = 318
      Top = 16
      Width = 66
      Height = 17
      Caption = 'Planiku'
      TabOrder = 3
      OnClick = CBParClick
      OnExit = CBParExit
    end
    object CBKat: TCheckBox
      Left = 407
      Top = 16
      Width = 66
      Height = 17
      Caption = 'Kategoriji'
      TabOrder = 4
      OnClick = CBParClick
      OnExit = CBParExit
    end
  end
  object GBStrm: TGroupBox
    Left = 0
    Top = 106
    Width = 530
    Height = 65
    Align = alTop
    TabOrder = 2
    object Label3: TLabel
      Left = 5
      Top = 20
      Width = 112
      Height = 13
      Caption = 'Od stroakovnega mesta'
    end
    object Label4: TLabel
      Left = 269
      Top = 20
      Width = 112
      Height = 13
      Caption = 'Do stroakovnega mesta'
    end
    object MEOdStrm: TMaskEdit
      Left = 5
      Top = 36
      Width = 65
      Height = 21
      Hint = 'Od stroakovnega mesta'
      EditMask = '!99999999;1; '
      Font.Charset = EASTEUROPE_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      MaxLength = 8
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      Text = '        '
      OnChange = MEOdStrmChange
      OnExit = MEOdStrmExit
      OnKeyDown = MEOdStrmKeyDown
    end
    object STOdStrm: TStaticText
      Left = 77
      Top = 39
      Width = 185
      Height = 18
      AutoSize = False
      BorderStyle = sbsSunken
      Caption = 'STOdStrm'
      Color = clBtnFace
      Font.Charset = EASTEUROPE_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentColor = False
      ParentFont = False
      TabOrder = 1
    end
    object MEDoStrm: TMaskEdit
      Left = 269
      Top = 36
      Width = 65
      Height = 21
      Hint = 'Do stroakovnega mesta'
      EditMask = '!99999999;1; '
      Font.Charset = EASTEUROPE_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      MaxLength = 8
      ParentFont = False
      TabOrder = 2
      Text = '        '
      OnChange = MEDoStrmChange
      OnExit = MEDoStrmExit
      OnKeyDown = MEDoStrmKeyDown
    end
    object STDoStrm: TStaticText
      Left = 341
      Top = 39
      Width = 185
      Height = 18
      AutoSize = False
      BorderStyle = sbsSunken
      Caption = 'STDoStrm'
      Color = clBtnFace
      Font.Charset = EASTEUROPE_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentColor = False
      ParentFont = False
      TabOrder = 3
    end
  end
  object GBDne: TGroupBox
    Left = 0
    Top = 41
    Width = 530
    Height = 65
    Align = alTop
    TabOrder = 1
    object Label12: TLabel
      Left = 16
      Top = 20
      Width = 35
      Height = 13
      Caption = 'Od dne'
    end
    object Label11: TLabel
      Left = 280
      Top = 20
      Width = 35
      Height = 13
      Caption = 'Do dne'
    end
    object MEOdDne: TwwDBDateTimePicker
      Left = 5
      Top = 36
      Width = 121
      Height = 21
      CalendarAttributes.Font.Charset = DEFAULT_CHARSET
      CalendarAttributes.Font.Color = clWindowText
      CalendarAttributes.Font.Height = -11
      CalendarAttributes.Font.Name = 'MS Sans Serif'
      CalendarAttributes.Font.Style = []
      Epoch = 1950
      ShowButton = True
      TabOrder = 0
    end
    object MEDoDne: TwwDBDateTimePicker
      Left = 269
      Top = 36
      Width = 121
      Height = 21
      CalendarAttributes.Font.Charset = DEFAULT_CHARSET
      CalendarAttributes.Font.Color = clWindowText
      CalendarAttributes.Font.Height = -11
      CalendarAttributes.Font.Name = 'MS Sans Serif'
      CalendarAttributes.Font.Style = []
      Epoch = 1950
      ShowButton = True
      TabOrder = 1
    end
  end
  object GBPar: TGroupBox
    Left = 0
    Top = 171
    Width = 530
    Height = 65
    Align = alTop
    TabOrder = 3
    object Label10: TLabel
      Left = 5
      Top = 20
      Width = 54
      Height = 13
      Caption = 'Od skupine'
    end
    object Label9: TLabel
      Left = 269
      Top = 20
      Width = 54
      Height = 13
      Caption = 'Do skupine'
    end
    object MEOdPar: TMaskEdit
      Left = 5
      Top = 36
      Width = 65
      Height = 21
      Hint = 'Do stroakovnega mesta'
      EditMask = '!9999999999;1; '
      Font.Charset = EASTEUROPE_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      MaxLength = 10
      ParentFont = False
      TabOrder = 0
      Text = '          '
      OnChange = MEOdParChange
      OnExit = MEOdParExit
      OnKeyDown = MEOdParKeyDown
    end
    object STOdPar: TStaticText
      Left = 77
      Top = 39
      Width = 185
      Height = 18
      AutoSize = False
      BorderStyle = sbsSunken
      Caption = 'STOdPar'
      Color = clBtnFace
      Font.Charset = EASTEUROPE_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentColor = False
      ParentFont = False
      TabOrder = 1
    end
    object MEDoPar: TMaskEdit
      Left = 269
      Top = 36
      Width = 65
      Height = 21
      Hint = 'Do stroakovnega mesta'
      EditMask = '!9999999999;1; '
      Font.Charset = EASTEUROPE_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      MaxLength = 10
      ParentFont = False
      TabOrder = 2
      Text = '          '
      OnChange = MEDoParChange
      OnExit = MEDoParExit
      OnKeyDown = MEDoParKeyDown
    end
    object STDoPar: TStaticText
      Left = 341
      Top = 39
      Width = 185
      Height = 18
      AutoSize = False
      BorderStyle = sbsSunken
      Caption = 'STDoPar'
      Color = clBtnFace
      Font.Charset = EASTEUROPE_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentColor = False
      ParentFont = False
      TabOrder = 3
    end
  end
  object PnlSPodaj: TPanel
    Left = 0
    Top = 559
    Width = 530
    Height = 41
    Align = alBottom
    TabOrder = 7
    object OKBtn: TBitBtn
      Left = 160
      Top = 8
      Width = 75
      Height = 25
      Caption = '&Dalje'
      TabOrder = 0
      OnClick = OKBtnClick
      Glyph.Data = {
        BE060000424DBE06000000000000360400002800000024000000120000000100
        0800000000008802000000000000000000000001000000010000000000000000
        80000080000000808000800000008000800080800000C0C0C000C0DCC000F0CA
        A600000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        000000000000000000000000000000000000F0FBFF00A4A0A000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00030303030303
        0303030303030303030303030303030303030303030303030303030303030303
        03030303030303030303030303030303030303030303FF030303030303030303
        03030303030303040403030303030303030303030303030303F8F8FF03030303
        03030303030303030303040202040303030303030303030303030303F80303F8
        FF030303030303030303030303040202020204030303030303030303030303F8
        03030303F8FF0303030303030303030304020202020202040303030303030303
        0303F8030303030303F8FF030303030303030304020202FA0202020204030303
        0303030303F8FF0303F8FF030303F8FF03030303030303020202FA03FA020202
        040303030303030303F8FF03F803F8FF0303F8FF03030303030303FA02FA0303
        03FA0202020403030303030303F8FFF8030303F8FF0303F8FF03030303030303
        FA0303030303FA0202020403030303030303F80303030303F8FF0303F8FF0303
        0303030303030303030303FA0202020403030303030303030303030303F8FF03
        03F8FF03030303030303030303030303FA020202040303030303030303030303
        0303F8FF0303F8FF03030303030303030303030303FA02020204030303030303
        03030303030303F8FF0303F8FF03030303030303030303030303FA0202020403
        030303030303030303030303F8FF0303F8FF03030303030303030303030303FA
        0202040303030303030303030303030303F8FF03F8FF03030303030303030303
        03030303FA0202030303030303030303030303030303F8FFF803030303030303
        030303030303030303FA0303030303030303030303030303030303F803030303
        0303030303030303030303030303030303030303030303030303030303030303
        0303}
      NumGlyphs = 2
    end
    object CancelBtn: TBitBtn
      Left = 240
      Top = 8
      Width = 75
      Height = 25
      Caption = 'Preklic'
      TabOrder = 1
      Kind = bkCancel
    end
    object CBPreview: TCheckBox
      Left = 16
      Top = 3
      Width = 121
      Height = 17
      Caption = 'Predogled tiskanja'
      State = cbChecked
      TabOrder = 2
    end
    object BitBtn1: TBitBtn
      Left = 322
      Top = 8
      Width = 75
      Height = 25
      Caption = 'Excel'
      TabOrder = 3
      OnClick = BitBtn1Click
      Glyph.Data = {
        F6000000424DF600000000000000760000002800000010000000100000000100
        0400000000008000000000000000000000001000000010000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777777777777
        77777777777777700000000000000006666008888888806EEF0770E6666606EE
        F077770E66606EEF06077770E606EEF000077777006EEF077777777706EEF007
        777777706EEF068077777706EEF0E6680777706EEF070E6680770FFFF07770EE
        EE07000007777700000777777777777777777777777777777777}
    end
    object cbLandscape: TCheckBox
      Left = 16
      Top = 22
      Width = 121
      Height = 17
      Caption = 'Landscape'
      TabOrder = 4
    end
  end
  object GBPlac: TGroupBox
    Left = 0
    Top = 236
    Width = 530
    Height = 65
    Align = alTop
    TabOrder = 4
    object Label1: TLabel
      Left = 5
      Top = 20
      Width = 57
      Height = 13
      Caption = 'Od planika'
    end
    object Label2: TLabel
      Left = 269
      Top = 20
      Width = 57
      Height = 13
      Caption = 'Do planika'
    end
    object MEOdPlac: TMaskEdit
      Left = 5
      Top = 36
      Width = 65
      Height = 21
      Hint = 'Do stroakovnega mesta'
      EditMask = '!9999999999;1; '
      Font.Charset = EASTEUROPE_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      MaxLength = 10
      ParentFont = False
      TabOrder = 0
      Text = '          '
      OnChange = MEOdPlacChange
      OnExit = MEOdPlacExit
      OnKeyDown = MEOdPlacKeyDown
    end
    object STOdPlac: TStaticText
      Left = 77
      Top = 39
      Width = 185
      Height = 18
      AutoSize = False
      BorderStyle = sbsSunken
      Caption = 'STOdPar'
      Color = clBtnFace
      Font.Charset = EASTEUROPE_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentColor = False
      ParentFont = False
      TabOrder = 1
    end
    object MEDoPlac: TMaskEdit
      Left = 269
      Top = 36
      Width = 65
      Height = 21
      Hint = 'Do stroakovnega mesta'
      EditMask = '!9999999999;1; '
      Font.Charset = EASTEUROPE_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      MaxLength = 10
      ParentFont = False
      TabOrder = 2
      Text = '          '
      OnChange = MEDoPlacChange
      OnExit = MEDoPlacExit
      OnKeyDown = MEDoPlacKeyDown
    end
    object STDoPlac: TStaticText
      Left = 341
      Top = 39
      Width = 185
      Height = 18
      AutoSize = False
      BorderStyle = sbsSunken
      Caption = 'STDoPar'
      Color = clBtnFace
      Font.Charset = EASTEUROPE_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentColor = False
      ParentFont = False
      TabOrder = 3
    end
  end
  object GBKat: TGroupBox
    Left = 0
    Top = 301
    Width = 530
    Height = 65
    Align = alTop
    TabOrder = 5
    object Label5: TLabel
      Left = 5
      Top = 20
      Width = 63
      Height = 13
      Caption = 'Od kategorije'
    end
    object Label6: TLabel
      Left = 269
      Top = 20
      Width = 63
      Height = 13
      Caption = 'Do kategorije'
    end
    object MEOdKat: TMaskEdit
      Left = 5
      Top = 36
      Width = 65
      Height = 21
      Hint = 'Od stroakovnega mesta'
      EditMask = '!99999999;1; '
      Font.Charset = EASTEUROPE_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      MaxLength = 8
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      Text = '        '
      OnChange = MEOdKatChange
      OnExit = MEOdKatExit
      OnKeyDown = MEOdKatKeyDown
    end
    object STOdKat: TStaticText
      Left = 77
      Top = 39
      Width = 185
      Height = 18
      AutoSize = False
      BorderStyle = sbsSunken
      Caption = 'STOdKat'
      Color = clBtnFace
      Font.Charset = EASTEUROPE_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentColor = False
      ParentFont = False
      TabOrder = 1
    end
    object MEDoKat: TMaskEdit
      Left = 269
      Top = 36
      Width = 65
      Height = 21
      Hint = 'Do stroakovnega mesta'
      EditMask = '!99999999;1; '
      Font.Charset = EASTEUROPE_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      MaxLength = 8
      ParentFont = False
      TabOrder = 2
      Text = '        '
      OnChange = MEDoKatChange
      OnExit = MEDoKatExit
      OnKeyDown = MEDoKatKeyDown
    end
    object STDoKat: TStaticText
      Left = 341
      Top = 39
      Width = 185
      Height = 18
      AutoSize = False
      BorderStyle = sbsSunken
      Caption = 'STDoKat'
      Color = clBtnFace
      Font.Charset = EASTEUROPE_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentColor = False
      ParentFont = False
      TabOrder = 3
    end
  end
  object sqlSestavljen: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'SELECT KATEGORIJA.NAZIV AS KATEGORIJA, KATEGORIJA.KATEGORIJA_ID,' +
        ' SINT_STORITVE.OBRAT_ID, STR_MESTO.NAZIV as STRMESTO, SINT_STORI' +
        'TVE.DATUM,'
      
        #9'   STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV AS KRI' +
        'TERIJ,SINT_STORITVE.VRSTA_STORITVE AS VRSTA_STORITVE, VRSTA_STOR' +
        'ITVE.NAZIV AS VRSTA_STOR,'
      
        #9'   TIP_GOST.NAZIV AS TIP_GOST, TIP_PROGRAM.NAZIV AS TIP_PROGRAM' +
        ', PARTNER_ID, PARTNER.NAZIV AS SKUPINA, DRZAVA.OZNAKA AS DRZ, DR' +
        'ZAVA.NAZIV AS DRZAVA,'
      
        '       decode(STORITEV_KRITERIJ.STR_MESTO_ID,null,STR_MESTO.KNJI' +
        'G_SIFRA,TO_CHAR(STORITEV_KRITERIJ.STR_MESTO_ID)) as STR_MESTO_ID' +
        ','
      
        #9'   SINT_STORITVE.POGODBA_ID, SINT_STORITVE.STORITEV_ID, STORITE' +
        'V.NAZIV AS STORITEV, STORITEV_KRITERIJ.PROMET_DA_NE,'
      
        #9'   sum(decode(STORITEV.VRSTA_STORITVE,1,SINT_STORITVE.KOLICINA,' +
        '0)) AS St_Nocitev,'
      '       SINT_STORITVE.DAVEK_PROC,'
      #9'   sum(SINT_STORITVE.KOLICINA) as Kolicina,'
      '       sum(SINT_STORITVE.ZNESEK) as Znesek,'
      
        #9'   round(sum(SINT_STORITVE.ZNESEK) / ((100 + SINT_STORITVE.DAVE' +
        'K_PROC)/100),2) AS Osnova,'
      
        #9'   (sum(SINT_STORITVE.ZNESEK) - round(sum(SINT_STORITVE.ZNESEK)' +
        ' / ((100 + SINT_STORITVE.DAVEK_PROC)/100),2)) as Davek'
      
        'FROM SINT_STORITVE, KATEGORIJA, STORITEV, VRSTA_STORITVE, STORIT' +
        'EV_KRITERIJ, STR_MESTO, TIP_GOST, TIP_PROGRAM, PARTNER, DRZAVA'
      'WHERE SINT_STORITVE.OBRAT_ID=STR_MESTO.STR_MESTO_ID and'
      
        '      SINT_STORITVE.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+) ' +
        'and'
      
        #9'  SINT_STORITVE.VRSTA_STORITVE = VRSTA_STORITVE.VRSTA_STORITVE(' +
        '+) and'
      '      SINT_STORITVE.STORITEV_ID = STORITEV.STORITEV_ID(+) and'
      '      NVL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1 and'
      
        '      (NVL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITERIJ.' +
        'OBRAT_ID=SINT_STORITVE.OBRAT_ID) and'
      
        '      STORITEV.KRITERIJ_ID_1 = STORITEV_KRITERIJ.KRITERIJ_ID(+) ' +
        'and'
      #9'  SINT_STORITVE.KATEGORIJA_ID = KATEGORIJA.KATEGORIJA_ID(+) and'
      #9'  SINT_STORITVE.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+) and'
      
        #9'  SINT_STORITVE.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID(+) ' +
        'and'
      #9'  SINT_STORITVE.SKUPINA_ID = PARTNER.PARTNER_ID(+) and'
      #9'  SINT_STORITVE.DRZAVA_ID = DRZAVA.DRZAVA_ID(+) and'
      '      SINT_STORITVE.DATUM >= :DATUMOD and'
      '      SINT_STORITVE.DATUM <= :DATUMDO'
      'GROUP BY'
      
        '      SINT_STORITVE.OBRAT_ID,STR_MESTO.NAZIV,KATEGORIJA.NAZIV,KA' +
        'TEGORIJA.KATEGORIJA_ID,STR_MESTO.KNJIG_SIFRA,'
      
        '      STORITEV_KRITERIJ.STR_MESTO_ID,STORITEV_KRITERIJ.KRITERIJ_' +
        'ID,SINT_STORITVE.POGODBA_ID,SINT_STORITVE.STORITEV_ID,'
      
        #9'  STORITEV_KRITERIJ.NAZIV,VRSTA_STORITVE.NAZIV,STORITEV_KRITERI' +
        'J.PROMET_DA_NE,SINT_STORITVE.DATUM,'
      
        #9'  SINT_STORITVE.DAVEK_PROC,TIP_GOST.NAZIV,TIP_PROGRAM.NAZIV,PAR' +
        'TNER.PARTNER_ID,'
      
        #9'  PARTNER.NAZIV,DRZAVA.OZNAKA,DRZAVA.NAZIV,STORITEV.NAZIV,SINT_' +
        'STORITVE.VRSTA_STORITVE')
    Params.Data = {
      0100020007444154554D4F44000904005A950A00000007444154554D444F0009
      04005A950A000000}
    ValidateWithMask = True
    Left = 457
    Top = 521
  end
  object sqlOsnova: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'SELECT KATEGORIJA.NAZIV AS KATEGORIJA, KATEGORIJA.KATEGORIJA_ID,' +
        ' SINT_STORITVE.OBRAT_ID, STR_MESTO.NAZIV as STRMESTO,SINT_STORIT' +
        'VE.DATUM,'
      
        #9'   STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV AS KRI' +
        'TERIJ,SINT_STORITVE.VRSTA_STORITVE AS VRSTA_STORITVE, VRSTA_STOR' +
        'ITVE.NAZIV AS VRSTA_STOR,'
      
        #9'   TIP_GOST.NAZIV AS TIP_GOST, TIP_PROGRAM.NAZIV AS TIP_PROGRAM' +
        ', PARTNER_ID, PARTNER.NAZIV AS SKUPINA, DRZAVA.OZNAKA AS DRZ, DR' +
        'ZAVA.NAZIV AS DRZAVA,'
      
        '       decode(STORITEV_KRITERIJ.STR_MESTO_ID,null,STR_MESTO.KNJI' +
        'G_SIFRA,TO_CHAR(STORITEV_KRITERIJ.STR_MESTO_ID)) as STR_MESTO_ID' +
        ',REGIJA.NAZIV AS REGIJA,'
      
        #9'   decode(VRSTA_CENIKA.NAZIV,null,TO_CHAR(SINT_STORITVE.POGODBA' +
        '_ID),VRSTA_CENIKA.NAZIV) as POGODBA_ID,'
      
        #9'   SINT_STORITVE.STORITEV_ID, STORITEV.NAZIV AS STORITEV, STORI' +
        'TEV_KRITERIJ.PROMET_DA_NE,'
      
        #9'   sum(decode(STORITEV.VRSTA_STORITVE,1,SINT_STORITVE.KOLICINA,' +
        '0)) AS St_Nocitev,'
      '       SINT_STORITVE.DAVEK_PROC,1.1 as CENA,'
      #9'   sum(SINT_STORITVE.KOLICINA) as Kolicina,'
      '       sum(SINT_STORITVE.ZNESEK) as Znesek,'
      
        #9'   round(sum(SINT_STORITVE.ZNESEK) / ((100 + SINT_STORITVE.DAVE' +
        'K_PROC)/100),2) AS Osnova,'
      
        '           decode(SINT_STORITVE.DOMACI_TUJ,0,'#39'Doma?i'#39','#39'Tuji'#39') as' +
        ' Gosti,'
      
        #9'   (sum(SINT_STORITVE.ZNESEK) - round(sum(SINT_STORITVE.ZNESEK)' +
        ' / ((100 + SINT_STORITVE.DAVEK_PROC)/100),2)) as Davek'
      
        'FROM SINT_STORITVE, KATEGORIJA, STORITEV, VRSTA_STORITVE, STORIT' +
        'EV_KRITERIJ, STR_MESTO, TIP_GOST, TIP_PROGRAM, PARTNER, DRZAVA, ' +
        'VRSTA_CENIKA, REGIJA'
      'WHERE SINT_STORITVE.OBRAT_ID=STR_MESTO.STR_MESTO_ID and'
      
        '      SINT_STORITVE.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+) ' +
        'and'
      
        #9'  SINT_STORITVE.VRSTA_STORITVE = VRSTA_STORITVE.VRSTA_STORITVE(' +
        '+) and'
      '      SINT_STORITVE.STORITEV_ID = STORITEV.STORITEV_ID(+) and'
      '      NVL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1 and'
      
        '      (NVL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITERIJ.' +
        'OBRAT_ID=SINT_STORITVE.OBRAT_ID) and'
      
        '      STORITEV.KRITERIJ_ID_1 = STORITEV_KRITERIJ.KRITERIJ_ID(+) ' +
        'and'
      #9'  DRZAVA.REGIJA_ID = REGIJA.REGIJA_ID(+) and'
      #9'  SINT_STORITVE.KATEGORIJA_ID = KATEGORIJA.KATEGORIJA_ID(+) and'
      #9'  SINT_STORITVE.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+) and'
      
        #9'  SINT_STORITVE.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID(+) ' +
        'and'
      #9'  SINT_STORITVE.SKUPINA_ID = PARTNER.PARTNER_ID(+) and'
      #9'  SINT_STORITVE.DRZAVA_ID = DRZAVA.DRZAVA_ID(+) and'
      #9'  SINT_STORITVE.POGODBA_ID = VRSTA_CENIKA.CENIK_ID(+) and'
      #9'  nvl(VRSTA_CENIKA.REC_ZDR,1) = 1 and'
      '      SINT_STORITVE.DATUM >= :DATUMOD and'
      '      SINT_STORITVE.DATUM <= :DATUMDO'
      'GROUP BY'
      
        '      SINT_STORITVE.OBRAT_ID,STR_MESTO.NAZIV,KATEGORIJA.NAZIV,KA' +
        'TEGORIJA.KATEGORIJA_ID,STR_MESTO.KNJIG_SIFRA,'
      
        '      STORITEV_KRITERIJ.STR_MESTO_ID,STORITEV_KRITERIJ.KRITERIJ_' +
        'ID,SINT_STORITVE.DOMACI_TUJ,'
      
        #9'  decode(VRSTA_CENIKA.NAZIV,null,TO_CHAR(SINT_STORITVE.POGODBA_' +
        'ID),VRSTA_CENIKA.NAZIV),'#9'  '
      
        #9'  SINT_STORITVE.POGODBA_ID,VRSTA_CENIKA.NAZIV,SINT_STORITVE.DAT' +
        'UM,REGIJA.NAZIV,'
      
        #9'  STORITEV_KRITERIJ.NAZIV,VRSTA_STORITVE.NAZIV,STORITEV_KRITERI' +
        'J.PROMET_DA_NE,SINT_STORITVE.STORITEV_ID,'
      
        #9'  SINT_STORITVE.DAVEK_PROC,TIP_GOST.NAZIV,TIP_PROGRAM.NAZIV,PAR' +
        'TNER.PARTNER_ID,'
      
        #9'  PARTNER.NAZIV,DRZAVA.OZNAKA,DRZAVA.NAZIV,STORITEV.NAZIV,SINT_' +
        'STORITVE.VRSTA_STORITVE')
    Params.Data = {
      0100020007444154554D4F4400090400BD290B00000107444154554D444F0009
      0400D3290B000001}
    ValidateWithMask = True
    Left = 433
    Top = 481
  end
  object OpenSettings: TOpenDialog
    DefaultExt = 'tom'
    Filter = 'Nastavitve za dinamine izpise|*.ssr'
    Left = 470
    Top = 55
  end
  object SaveSettings: TSaveDialog
    DefaultExt = 'tom'
    Filter = 'Nastavitve za dinamine izpise|*.ssr'
    Left = 470
    Top = 113
  end
  object sqlOsnovaP: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'SELECT KATEGORIJA.NAZIV AS KATEGORIJA, KATEGORIJA.KATEGORIJA_ID,' +
        ' PLACANE_STOR.OBRAT_ID, STR_MESTO.NAZIV as STRMESTO, PLACANE_STO' +
        'R.DATUM,'
      
        #9'   STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV AS KRI' +
        'TERIJ, PLACANE_STOR.VRSTA_STORITVE, VRSTA_STORITVE.NAZIV AS VRST' +
        'A_STOR,'
      
        #9'   TIP_GOST.NAZIV AS TIP_GOST, TIP_PROGRAM.NAZIV AS TIP_PROGRAM' +
        ', PARTNER.PARTNER_ID, P1.PARTNER_ID AS PLACNIK_ID, PARTNER.NAZIV' +
        ' AS SKUPINA, P1.NAZIV AS PLACNIK, DRZAVA.OZNAKA AS DRZ, DRZAVA.N' +
        'AZIV AS DRZAVA,'
      
        '       decode(STORITEV_KRITERIJ.STR_MESTO_ID,null,STR_MESTO.KNJI' +
        'G_SIFRA,TO_CHAR(STORITEV_KRITERIJ.STR_MESTO_ID)) as STR_MESTO_ID' +
        ',REGIJA.NAZIV AS REGIJA,'
      
        #9'   decode(PLACANE_STOR.GOT_NEGOT,0,'#39'DAV?NI NEZAVEZANCI'#39','#39'DAV?NI' +
        ' ZAVEZANCI'#39') AS ZAVEZANEC, OSEBJE.NAZIV AS OSEBJE,'
      
        #9'   decode(VRSTA_CENIKA.NAZIV,null,TO_CHAR(PLACANE_STOR.POGODBA_' +
        'ID),VRSTA_CENIKA.NAZIV) as POGODBA_ID,'
      
        #9'   PLACANE_STOR.STORITEV_ID, STORITEV.NAZIV AS STORITEV, STORIT' +
        'EV_KRITERIJ.PROMET_DA_NE,'
      
        #9'   sum(decode(STORITEV.VRSTA_STORITVE,1,PLACANE_STOR.KOLICINA,0' +
        ')) AS St_Nocitev,'
      '       PLACANE_STOR.DAVEK AS DAVEK_PROC,1.1 as CENA,'
      #9'   sum(PLACANE_STOR.KOLICINA) as Kolicina,'
      '       sum(PLACANE_STOR.ZNESEK) as Storitve,'
      #9'   sum(PLACANE_STOR.POPUST) as Popust,'
      #9'   sum(PLACANE_STOR.ZNESEK)-sum(PLACANE_STOR.POPUST) as Promet,'
      
        #9'   round((sum(PLACANE_STOR.ZNESEK)-sum(PLACANE_STOR.POPUST)) / ' +
        '((100 + PLACANE_STOR.DAVEK)/100),2) AS Osnova,'
      
        #9'   (sum(PLACANE_STOR.ZNESEK)-sum(PLACANE_STOR.POPUST) - round((' +
        'sum(PLACANE_STOR.ZNESEK)-sum(PLACANE_STOR.POPUST)) / ((100 + PLA' +
        'CANE_STOR.DAVEK)/100),2)) as davek,'
      #9'   decode(PLACANE_STOR.DRZAVA_ID,1,'#39'Doma?i'#39','#39'Tuji'#39') as Gosti'
      
        'FROM PLACANE_STOR, KATEGORIJA, STORITEV, VRSTA_STORITVE, STORITE' +
        'V_KRITERIJ, STR_MESTO, TIP_GOST, TIP_PROGRAM, PARTNER, PARTNER P' +
        '1,DRZAVA, VRSTA_CENIKA,'
      #9' REGIJA, OSEBJE'
      'WHERE PLACANE_STOR.OBRAT_ID=STR_MESTO.STR_MESTO_ID and'
      
        '      PLACANE_STOR.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+) a' +
        'nd'
      
        #9'  PLACANE_STOR.VRSTA_STORITVE = VRSTA_STORITVE.VRSTA_STORITVE(+' +
        ') and'
      '      PLACANE_STOR.STORITEV_ID = STORITEV.STORITEV_ID(+) and'
      '      NVL(STORITEV_KRITERIJ.SKUPINA_ID,2) = 2 and'
      
        '      (NVL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITERIJ.' +
        'OBRAT_ID=PLACANE_STOR.OBRAT_ID) and'
      
        '      STORITEV.KRITERIJ_ID_2 = STORITEV_KRITERIJ.KRITERIJ_ID(+) ' +
        'and'
      #9'  PLACANE_STOR.KATEGORIJA = KATEGORIJA.KATEGORIJA_ID(+) and'
      #9'  PLACANE_STOR.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+) and'
      
        #9'  PLACANE_STOR.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID(+) a' +
        'nd'
      #9'  PLACANE_STOR.SKUPINA_ID = PARTNER.PARTNER_ID(+) and'
      #9'  PLACANE_STOR.PARTNER_ID = P1.PARTNER_ID(+) and'
      #9'  PLACANE_STOR.DRZAVA_ID = DRZAVA.DRZAVA_ID(+) and'
      #9'  PLACANE_STOR.POGODBA_ID = VRSTA_CENIKA.CENIK_ID(+) and'
      #9'  DRZAVA.REGIJA_ID = REGIJA.REGIJA_ID(+) and'
      #9'  PLACANE_STOR.NOSILEC_ID = OSEBJE.OSEBA_ID(+) and'
      #9'  nvl(VRSTA_CENIKA.REC_ZDR,1) = 1 and'
      '      PLACANE_STOR.DATUM >= :DATUMOD and'
      '      PLACANE_STOR.DATUM <= :DATUMDO'
      'GROUP BY'
      
        '      PLACANE_STOR.OBRAT_ID,STR_MESTO.NAZIV,KATEGORIJA.NAZIV,KAT' +
        'EGORIJA.KATEGORIJA_ID,STR_MESTO.KNJIG_SIFRA,'
      
        '      STORITEV_KRITERIJ.STR_MESTO_ID,STORITEV_KRITERIJ.KRITERIJ_' +
        'ID,PLACANE_STOR.DATUM,PLACANE_STOR.DRZAVA_ID,'
      
        #9'  decode(VRSTA_CENIKA.NAZIV,null,TO_CHAR(PLACANE_STOR.POGODBA_I' +
        'D),VRSTA_CENIKA.NAZIV),PLACANE_STOR.GOT_NEGOT,'
      
        #9'  STORITEV_KRITERIJ.NAZIV,VRSTA_STORITVE.NAZIV,STORITEV_KRITERI' +
        'J.PROMET_DA_NE,PLACANE_STOR.STORITEV_ID,'
      
        #9'  PLACANE_STOR.DAVEK,TIP_GOST.NAZIV,TIP_PROGRAM.NAZIV,PARTNER.P' +
        'ARTNER_ID,P1.PARTNER_ID,REGIJA.NAZIV,'
      
        #9'  PARTNER.NAZIV,P1.NAZIV,DRZAVA.OZNAKA,DRZAVA.NAZIV,STORITEV.NA' +
        'ZIV,PLACANE_STOR.VRSTA_STORITVE,OSEBJE.NAZIV')
    Params.Data = {
      0100020007444154554D4F4400090400BD290B00000107444154554D444F0009
      0400D3290B000001}
    ValidateWithMask = True
    Left = 484
    Top = 481
  end
  object sqlOsnovaKat: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'SELECT KATEGORIJA.NAZIV AS KATEGORIJA, KATEGORIJA.KATEGORIJA_ID,' +
        ' SM.KATEGORIJA_ID as OBRAT_ID, SM.NAZIV as STRMESTO, SINT_STORIT' +
        'VE.DATUM,'
      
        #9'   STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV AS KRI' +
        'TERIJ,SINT_STORITVE.VRSTA_STORITVE AS VRSTA_STORITVE, VRSTA_STOR' +
        'ITVE.NAZIV AS VRSTA_STOR,'
      
        #9'   TIP_GOST.NAZIV AS TIP_GOST, TIP_PROGRAM.NAZIV AS TIP_PROGRAM' +
        ', PARTNER_ID, PARTNER.NAZIV AS SKUPINA, DRZAVA.OZNAKA AS DRZ, DR' +
        'ZAVA.NAZIV AS DRZAVA,'
      '       0 as STR_MESTO_ID, 1.1 as CENA, REGIJA.NAZIV AS REGIJA,'
      
        '         decode(SINT_STORITVE.DOMACI_TUJ,0,'#39'Doma?i'#39','#39'Tuji'#39') as G' +
        'osti,'
      
        '--       decode(STORITEV_KRITERIJ.STR_MESTO_ID,null,STR_MESTO.KN' +
        'JIG_SIFRA,TO_CHAR(STORITEV_KRITERIJ.STR_MESTO_ID)) as STR_MESTO_' +
        'ID,'
      
        #9'   decode(VRSTA_CENIKA.NAZIV,null,TO_CHAR(SINT_STORITVE.POGODBA' +
        '_ID),VRSTA_CENIKA.NAZIV) as POGODBA_ID,'
      
        #9'   SINT_STORITVE.STORITEV_ID, STORITEV.NAZIV AS STORITEV, STORI' +
        'TEV_KRITERIJ.PROMET_DA_NE,'
      
        #9'   sum(decode(STORITEV.VRSTA_STORITVE,1,SINT_STORITVE.KOLICINA,' +
        '0)) AS St_Nocitev,'
      '       SINT_STORITVE.DAVEK_PROC,'
      #9'   sum(SINT_STORITVE.KOLICINA) as Kolicina,'
      '       sum(SINT_STORITVE.ZNESEK) as Znesek,'
      
        #9'   round(sum(SINT_STORITVE.ZNESEK) / ((100 + SINT_STORITVE.DAVE' +
        'K_PROC)/100),2) AS Osnova,'
      
        #9'   (sum(SINT_STORITVE.ZNESEK) - round(sum(SINT_STORITVE.ZNESEK)' +
        ' / ((100 + SINT_STORITVE.DAVEK_PROC)/100),2)) as Davek'
      
        'FROM SINT_STORITVE, KATEGORIJA, STORITEV, VRSTA_STORITVE, STORIT' +
        'EV_KRITERIJ, KATEGORIJA SM, TIP_GOST, TIP_PROGRAM, PARTNER, DRZA' +
        'VA, VRSTA_CENIKA, REGIJA'
      
        'WHERE SINT_STORITVE.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+) ' +
        'and'
      
        #9'  SINT_STORITVE.VRSTA_STORITVE = VRSTA_STORITVE.VRSTA_STORITVE(' +
        '+) and'
      '      SINT_STORITVE.STORITEV_ID = STORITEV.STORITEV_ID(+) and'
      '      NVL(STORITEV_KRITERIJ.SKUPINA_ID,2) = 2 and'
      
        '      (NVL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITERIJ.' +
        'OBRAT_ID=SINT_STORITVE.OBRAT_ID) and'
      
        '      STORITEV.KRITERIJ_ID_2 = STORITEV_KRITERIJ.KRITERIJ_ID(+) ' +
        'and'
      #9'  DRZAVA.REGIJA_ID = REGIJA.REGIJA_ID(+) and'
      #9'  SINT_STORITVE.KATEGORIJA_ID = SM.KATEGORIJA_ID and'
      
        #9'  decode(STORITEV_KRITERIJ.STR_MESTO_ID,null,SINT_STORITVE.KATE' +
        'GORIJA_ID,STORITEV_KRITERIJ.STR_MESTO_ID) = KATEGORIJA.KATEGORIJ' +
        'A_ID and'
      #9'  SINT_STORITVE.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+) and'
      
        #9'  SINT_STORITVE.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID(+) ' +
        'and'
      #9'  SINT_STORITVE.SKUPINA_ID = PARTNER.PARTNER_ID(+) and'
      #9'  SINT_STORITVE.DRZAVA_ID = DRZAVA.DRZAVA_ID(+) and'
      #9'  SINT_STORITVE.POGODBA_ID = VRSTA_CENIKA.CENIK_ID(+) and'
      #9'  nvl(VRSTA_CENIKA.REC_ZDR,1) = 1 and'
      '      SINT_STORITVE.DATUM >= :DATUMOD and'
      '      SINT_STORITVE.DATUM <= :DATUMDO'
      'GROUP BY'
      
        '      SINT_STORITVE.OBRAT_ID,KATEGORIJA.NAZIV,KATEGORIJA.KATEGOR' +
        'IJA_ID,SM.KATEGORIJA_ID, SM.NAZIV,'
      
        '      STORITEV_KRITERIJ.STR_MESTO_ID,STORITEV_KRITERIJ.KRITERIJ_' +
        'ID,SINT_STORITVE.DATUM,SINT_STORITVE.DOMACI_TUJ,'
      
        #9'  decode(VRSTA_CENIKA.NAZIV,null,TO_CHAR(SINT_STORITVE.POGODBA_' +
        'ID),VRSTA_CENIKA.NAZIV),REGIJA.NAZIV,'
      
        #9'  STORITEV_KRITERIJ.NAZIV,VRSTA_STORITVE.NAZIV,STORITEV_KRITERI' +
        'J.PROMET_DA_NE,SINT_STORITVE.STORITEV_ID,'
      
        #9'  SINT_STORITVE.DAVEK_PROC,TIP_GOST.NAZIV,TIP_PROGRAM.NAZIV,PAR' +
        'TNER.PARTNER_ID,'
      
        #9'  PARTNER.NAZIV,DRZAVA.OZNAKA,DRZAVA.NAZIV,STORITEV.NAZIV,SINT_' +
        'STORITVE.VRSTA_STORITVE')
    Params.Data = {
      0100020007444154554D4F4400090400BD290B00000107444154554D444F0009
      0400D3290B000001}
    ValidateWithMask = True
    Left = 430
    Top = 561
  end
  object sqlOsnovaPKat: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'SELECT KATEGORIJA.NAZIV AS KATEGORIJA, KATEGORIJA.KATEGORIJA_ID,' +
        ' SM.KATEGORIJA_ID as OBRAT_ID, SM.NAZIV as STRMESTO, PLACANE_STO' +
        'R.DATUM,'
      
        #9'   STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV AS KRI' +
        'TERIJ, PLACANE_STOR.VRSTA_STORITVE, VRSTA_STORITVE.NAZIV AS VRST' +
        'A_STOR,'
      
        #9'   TIP_GOST.NAZIV AS TIP_GOST, TIP_PROGRAM.NAZIV AS TIP_PROGRAM' +
        ', PARTNER.PARTNER_ID, P1.PARTNER_ID AS PLACNIK_ID, PARTNER.NAZIV' +
        ' AS SKUPINA, P1.NAZIV AS PLACNIK, DRZAVA.OZNAKA AS DRZ, DRZAVA.N' +
        'AZIV AS DRZAVA,'
      
        '       0 as STR_MESTO_ID, 1.1 as CENA, REGIJA.NAZIV AS REGIJA, O' +
        'SEBJE.NAZIV AS OSEBJE,'
      
        #9'   decode(PLACANE_STOR.GOT_NEGOT,0,'#39'DAVNI NEZAVEZANCI'#39','#39'DAVNI' +
        ' ZAVEZANCI'#39') AS ZAVEZANEC,'
      
        '--       decode(STORITEV_KRITERIJ.STR_MESTO_ID,null,STR_MESTO.KN' +
        'JIG_SIFRA,TO_CHAR(STORITEV_KRITERIJ.STR_MESTO_ID)) as STR_MESTO_' +
        'ID,'
      
        #9'   decode(VRSTA_CENIKA.NAZIV,null,TO_CHAR(PLACANE_STOR.POGODBA_' +
        'ID),VRSTA_CENIKA.NAZIV) as POGODBA_ID,'
      
        #9'   PLACANE_STOR.STORITEV_ID, STORITEV.NAZIV AS STORITEV, STORIT' +
        'EV_KRITERIJ.PROMET_DA_NE,'
      
        #9'   sum(decode(STORITEV.VRSTA_STORITVE,1,PLACANE_STOR.KOLICINA,0' +
        ')) AS St_Nocitev,'
      '       PLACANE_STOR.DAVEK AS DAVEK_PROC,'
      #9'   sum(PLACANE_STOR.KOLICINA) as Kolicina,'
      '       sum(PLACANE_STOR.ZNESEK) as Storitve,'
      #9'   sum(PLACANE_STOR.POPUST) as Popust,'
      #9'   sum(PLACANE_STOR.ZNESEK)-sum(PLACANE_STOR.POPUST) as Promet,'
      
        #9'   round((sum(PLACANE_STOR.ZNESEK)-sum(PLACANE_STOR.POPUST)) / ' +
        '((100 + PLACANE_STOR.DAVEK)/100),2) AS Osnova,'
      
        #9'   (sum(PLACANE_STOR.ZNESEK)-sum(PLACANE_STOR.POPUST) - round((' +
        'sum(PLACANE_STOR.ZNESEK)-sum(PLACANE_STOR.POPUST)) / ((100 + PLA' +
        'CANE_STOR.DAVEK)/100),2)) as davek,'
      #9'   decode(PLACANE_STOR.DRZAVA_ID,1,'#39'Domai'#39','#39'Tuji'#39') as Gosti'
      
        'FROM PLACANE_STOR, KATEGORIJA, STORITEV, VRSTA_STORITVE, STORITE' +
        'V_KRITERIJ, KATEGORIJA SM, TIP_GOST, TIP_PROGRAM, PARTNER, PARTN' +
        'ER P1,DRZAVA, VRSTA_CENIKA,'
      #9' REGIJA, OSEBJE'
      
        'WHERE PLACANE_STOR.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+) a' +
        'nd'
      
        #9'  PLACANE_STOR.VRSTA_STORITVE = VRSTA_STORITVE.VRSTA_STORITVE(+' +
        ') and'
      '      PLACANE_STOR.STORITEV_ID = STORITEV.STORITEV_ID(+) and'
      '      NVL(STORITEV_KRITERIJ.SKUPINA_ID,2) = 2 and'
      
        '      (NVL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITERIJ.' +
        'OBRAT_ID=PLACANE_STOR.OBRAT_ID) and'
      
        '      STORITEV.KRITERIJ_ID_2 = STORITEV_KRITERIJ.KRITERIJ_ID(+) ' +
        'and'
      #9'  PLACANE_STOR.KATEGORIJA = SM.KATEGORIJA_ID and'
      
        #9'  decode(STORITEV_KRITERIJ.STR_MESTO_ID,null,PLACANE_STOR.KATEG' +
        'ORIJA,STORITEV_KRITERIJ.STR_MESTO_ID) = KATEGORIJA.KATEGORIJA_ID' +
        ' and'
      #9'  PLACANE_STOR.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+) and'
      
        #9'  PLACANE_STOR.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID(+) a' +
        'nd'
      #9'  PLACANE_STOR.SKUPINA_ID = PARTNER.PARTNER_ID(+) and'
      #9'  PLACANE_STOR.PARTNER_ID = P1.PARTNER_ID(+) and'
      #9'  PLACANE_STOR.DRZAVA_ID = DRZAVA.DRZAVA_ID(+) and'
      #9'  PLACANE_STOR.POGODBA_ID = VRSTA_CENIKA.CENIK_ID(+) and'
      #9'  PLACANE_STOR.NOSILEC_ID = OSEBJE.OSEBA_ID(+) and'
      #9'  DRZAVA.REGIJA_ID = REGIJA.REGIJA_ID(+) and'
      #9'  nvl(VRSTA_CENIKA.REC_ZDR,1) = 1 and'
      '      PLACANE_STOR.DATUM >= :DATUMOD and'
      '      PLACANE_STOR.DATUM <= :DATUMDO'
      'GROUP BY'
      
        '      PLACANE_STOR.OBRAT_ID,KATEGORIJA.NAZIV,KATEGORIJA.KATEGORI' +
        'JA_ID,SM.KATEGORIJA_ID, SM.NAZIV,PLACANE_STOR.DATUM,'
      
        '      STORITEV_KRITERIJ.STR_MESTO_ID,STORITEV_KRITERIJ.KRITERIJ_' +
        'ID,PLACANE_STOR.STORITEV_ID,OSEBJE.NAZIV,'
      
        #9'  decode(VRSTA_CENIKA.NAZIV,null,TO_CHAR(PLACANE_STOR.POGODBA_I' +
        'D),VRSTA_CENIKA.NAZIV),PLACANE_STOR.DRZAVA_ID,'
      
        #9'  STORITEV_KRITERIJ.NAZIV,VRSTA_STORITVE.NAZIV,STORITEV_KRITERI' +
        'J.PROMET_DA_NE,PLACANE_STOR.GOT_NEGOT,'
      
        #9'  PLACANE_STOR.DAVEK,TIP_GOST.NAZIV,TIP_PROGRAM.NAZIV,PARTNER.P' +
        'ARTNER_ID,P1.PARTNER_ID,REGIJA.NAZIV,'
      
        #9'  PARTNER.NAZIV,P1.NAZIV,DRZAVA.OZNAKA,DRZAVA.NAZIV,STORITEV.NA' +
        'ZIV,PLACANE_STOR.VRSTA_STORITVE')
    Params.Data = {
      0100020007444154554D4F4400090400BD290B00000107444154554D444F0009
      0400D3290B000001}
    ValidateWithMask = True
    Left = 490
    Top = 561
  end
  object sqlOsnovaKat_MS: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'SELECT KATEGORIJA.NAZIV AS KATEGORIJA, KATEGORIJA.KATEGORIJA_ID,' +
        ' SM.KATEGORIJA_ID as OBRAT_ID, SM.NAZIV as STRMESTO, SINT_STORIT' +
        'VE.DATUM,'
      
        #9'   STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV AS KRI' +
        'TERIJ,SINT_STORITVE.VRSTA_STORITVE AS VRSTA_STORITVE, VRSTA_STOR' +
        'ITVE.NAZIV AS VRSTA_STOR,'
      
        #9'   TIP_GOST.NAZIV AS TIP_GOST, TIP_PROGRAM.NAZIV AS TIP_PROGRAM' +
        ', PARTNER_ID, PARTNER.NAZIV AS SKUPINA, DRZAVA.OZNAKA AS DRZ, DR' +
        'ZAVA.NAZIV AS DRZAVA,'
      '       '#9'   0 as STR_MESTO_ID, 1.1 as CENA,'
      
        #9'   CASE VRSTA_CENIKA.NAZIV WHEN null THEN CONVERT(VARCHAR(40),S' +
        'INT_STORITVE.POGODBA_ID) ELSE VRSTA_CENIKA.NAZIV END as POGODBA_' +
        'ID,'
      
        #9'   SINT_STORITVE.STORITEV_ID, STORITEV.NAZIV AS STORITEV, STORI' +
        'TEV_KRITERIJ.PROMET_DA_NE,'
      
        #9'   sum(CASE STORITEV.VRSTA_STORITVE WHEN 1  THEN SINT_STORITVE.' +
        'KOLICINA  ELSE 0 END ) AS St_Nocitev,'
      '       SINT_STORITVE.DAVEK_PROC,'
      #9'   sum(SINT_STORITVE.KOLICINA) as Kolicina,'
      '       sum(SINT_STORITVE.ZNESEK) as Znesek,'
      
        #9'   round(sum(SINT_STORITVE.ZNESEK) / ((100 + SINT_STORITVE.DAVE' +
        'K_PROC)/100),2) AS Osnova,'
      
        #9'   (sum(SINT_STORITVE.ZNESEK) - round(sum(SINT_STORITVE.ZNESEK)' +
        ' / ((100 + SINT_STORITVE.DAVEK_PROC)/100),2)) as Davek'
      
        'FROM SINT_STORITVE, KATEGORIJA, STORITEV, VRSTA_STORITVE, STORIT' +
        'EV_KRITERIJ, KATEGORIJA SM, TIP_GOST, TIP_PROGRAM, PARTNER, DRZA' +
        'VA, VRSTA_CENIKA'
      'WHERE SINT_STORITVE.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE and'
      
        #9'  SINT_STORITVE.VRSTA_STORITVE = VRSTA_STORITVE.VRSTA_STORITVE ' +
        'and'
      '      SINT_STORITVE.STORITEV_ID = STORITEV.STORITEV_ID and'
      '      ISNULL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1 and'
      
        '      (ISNULL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITER' +
        'IJ.OBRAT_ID=SINT_STORITVE.OBRAT_ID) and'
      '      STORITEV.KRITERIJ_ID_1 = STORITEV_KRITERIJ.KRITERIJ_ID and'
      #9'  SINT_STORITVE.KATEGORIJA_ID = SM.KATEGORIJA_ID and'
      
        #9'  CASE STORITEV_KRITERIJ.STR_MESTO_ID WHEN null THEN SINT_STORI' +
        'TVE.KATEGORIJA_ID ELSE STORITEV_KRITERIJ.STR_MESTO_ID END = KATE' +
        'GORIJA.KATEGORIJA_ID and'
      #9'  SINT_STORITVE.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID and'
      #9'  SINT_STORITVE.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID and'
      #9'  SINT_STORITVE.SKUPINA_ID = PARTNER.PARTNER_ID and'
      #9'  SINT_STORITVE.DRZAVA_ID = DRZAVA.DRZAVA_ID and'
      #9'  SINT_STORITVE.POGODBA_ID = VRSTA_CENIKA.CENIK_ID and'
      #9'  ISNULL(VRSTA_CENIKA.REC_ZDR,1) = 1 and'
      '      SINT_STORITVE.DATUM >= :DATUMOD and'
      '      SINT_STORITVE.DATUM <= :DATUMDO'
      'GROUP BY'
      
        '      SINT_STORITVE.OBRAT_ID,KATEGORIJA.NAZIV,KATEGORIJA.KATEGOR' +
        'IJA_ID,SM.KATEGORIJA_ID, SM.NAZIV,'
      
        '      STORITEV_KRITERIJ.STR_MESTO_ID,STORITEV_KRITERIJ.KRITERIJ_' +
        'ID,SINT_STORITVE.DATUM,'
      
        '         CASE VRSTA_CENIKA.NAZIV WHEN null THEN CONVERT(VARCHAR(' +
        '40),SINT_STORITVE.POGODBA_ID) ELSE VRSTA_CENIKA.NAZIV END,'
      
        #9'  STORITEV_KRITERIJ.NAZIV,VRSTA_STORITVE.NAZIV,STORITEV_KRITERI' +
        'J.PROMET_DA_NE,SINT_STORITVE.STORITEV_ID,'
      
        #9'  SINT_STORITVE.DAVEK_PROC,TIP_GOST.NAZIV,TIP_PROGRAM.NAZIV,PAR' +
        'TNER.PARTNER_ID,'
      
        #9'  PARTNER.NAZIV,DRZAVA.OZNAKA,DRZAVA.NAZIV,STORITEV.NAZIV,SINT_' +
        'STORITVE.VRSTA_STORITVE')
    Params.Data = {0100020007444154554D4F440000000007444154554D444F00000000}
    ValidateWithMask = True
    Left = 413
    Top = 291
  end
  object sqlOsnova_MS: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'SELECT KATEGORIJA.NAZIV AS KATEGORIJA, KATEGORIJA.KATEGORIJA_ID,' +
        ' SINT_STORITVE.OBRAT_ID, STR_MESTO.NAZIV as STRMESTO,SINT_STORIT' +
        'VE.DATUM,'
      
        #9'   STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV AS KRI' +
        'TERIJ,SINT_STORITVE.VRSTA_STORITVE AS VRSTA_STORITVE, VRSTA_STOR' +
        'ITVE.NAZIV AS VRSTA_STOR,'
      
        #9'   TIP_GOST.NAZIV AS TIP_GOST, TIP_PROGRAM.NAZIV AS TIP_PROGRAM' +
        ', PARTNER_ID, PARTNER.NAZIV AS SKUPINA, DRZAVA.OZNAKA AS DRZ, DR' +
        'ZAVA.NAZIV AS DRZAVA,'
      
        #9'   CASE STORITEV_KRITERIJ.STR_MESTO_ID WHEN null  THEN STR_MEST' +
        'O.KNJIG_SIFRA  ELSE CONVERT(VARCHAR(40),STORITEV_KRITERIJ.STR_ME' +
        'STO_ID) END  as STR_MESTO_ID,'
      
        #9'   CASE VRSTA_CENIKA.NAZIV WHEN null THEN CONVERT(VARCHAR(40),S' +
        'INT_STORITVE.POGODBA_ID) ELSE VRSTA_CENIKA.NAZIV END as POGODBA_' +
        'ID,'
      
        #9'   SINT_STORITVE.STORITEV_ID, STORITEV.NAZIV AS STORITEV, STORI' +
        'TEV_KRITERIJ.PROMET_DA_NE, REGIJA.NAZIV AS REGIJA,'
      
        #9'   sum(CASE STORITEV.VRSTA_STORITVE WHEN 1  THEN SINT_STORITVE.' +
        'KOLICINA  ELSE 0 END ) AS St_Nocitev,'
      '       SINT_STORITVE.DAVEK_PROC,1.1 as CENA,'
      #9'   sum(SINT_STORITVE.KOLICINA) as Kolicina,'
      '       sum(SINT_STORITVE.ZNESEK) as Znesek,'
      
        #9'   round(sum(SINT_STORITVE.ZNESEK) / ((100 + SINT_STORITVE.DAVE' +
        'K_PROC)/100),2) AS Osnova,'
      
        #9'   (sum(SINT_STORITVE.ZNESEK) - round(sum(SINT_STORITVE.ZNESEK)' +
        ' / ((100 + SINT_STORITVE.DAVEK_PROC)/100),2)) as Davek'
      
        'FROM STR_MESTO, SINT_STORITVE LEFT OUTER JOIN STORITEV ON SINT_S' +
        'TORITVE.STORITEV_ID = STORITEV.STORITEV_ID'
      
        #9#9#9#9#9#9'       AND SINT_STORITVE.VRSTA_STORITVE = STORITEV.VRSTA_S' +
        'TORITVE'
      
        #9#9#9'      LEFT OUTER JOIN VRSTA_STORITVE ON SINT_STORITVE.VRSTA_S' +
        'TORITVE = VRSTA_STORITVE.VRSTA_STORITVE'
      
        #9#9#9'      LEFT OUTER JOIN STORITEV_KRITERIJ ON STORITEV.KRITERIJ_' +
        'ID_1 = STORITEV_KRITERIJ.KRITERIJ_ID'#9
      
        #9#9#9'      LEFT OUTER JOIN KATEGORIJA ON SINT_STORITVE.KATEGORIJA_' +
        'ID = KATEGORIJA.KATEGORIJA_ID'
      
        #9#9#9'      LEFT OUTER JOIN TIP_GOST ON SINT_STORITVE.TIP_GOST_ID =' +
        ' TIP_GOST.TIP_GOST_ID'
      
        #9#9#9'      LEFT OUTER JOIN TIP_PROGRAM ON SINT_STORITVE.TIP_PROGRA' +
        'M_ID = TIP_PROGRAM.TIP_PROGRAM_ID'
      
        #9#9#9'      LEFT OUTER JOIN PARTNER ON SINT_STORITVE.SKUPINA_ID = P' +
        'ARTNER.PARTNER_ID'
      
        ' '#9#9#9'      LEFT OUTER JOIN DRZAVA ON SINT_STORITVE.DRZAVA_ID = DR' +
        'ZAVA.DRZAVA_ID'
      
        '    '#9#9'              LEFT OUTER JOIN VRSTA_CENIKA ON SINT_STORITV' +
        'E.POGODBA_ID = VRSTA_CENIKA.CENIK_ID'
      
        #9#9#9'      LEFT OUTER JOIN REGIJA ON DRZAVA.REGIJA_ID = REGIJA.REG' +
        'IJA_ID'
      'WHERE SINT_STORITVE.OBRAT_ID=STR_MESTO.STR_MESTO_ID and'
      '      ISNULL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1 and'
      
        '      (ISNULL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITER' +
        'IJ.OBRAT_ID=SINT_STORITVE.OBRAT_ID) and'
      #9'  ISNULL(VRSTA_CENIKA.REC_ZDR,1) = 1 and'
      '      SINT_STORITVE.DATUM >= :DATUMOD and'
      '      SINT_STORITVE.DATUM <= :DATUMDO'
      'GROUP BY'
      
        '      SINT_STORITVE.OBRAT_ID,STR_MESTO.NAZIV,KATEGORIJA.NAZIV,KA' +
        'TEGORIJA.KATEGORIJA_ID,STR_MESTO.KNJIG_SIFRA,'
      
        '      STORITEV_KRITERIJ.STR_MESTO_ID,STORITEV_KRITERIJ.KRITERIJ_' +
        'ID,'
      
        #9'  CASE VRSTA_CENIKA.NAZIV WHEN null THEN CONVERT(VARCHAR(40),SI' +
        'NT_STORITVE.POGODBA_ID) ELSE VRSTA_CENIKA.NAZIV END,'
      
        #9'  SINT_STORITVE.POGODBA_ID,VRSTA_CENIKA.NAZIV,SINT_STORITVE.DAT' +
        'UM,REGIJA.NAZIV,'
      
        #9'  STORITEV_KRITERIJ.NAZIV,VRSTA_STORITVE.NAZIV,STORITEV_KRITERI' +
        'J.PROMET_DA_NE,SINT_STORITVE.STORITEV_ID,'
      
        #9'  SINT_STORITVE.DAVEK_PROC,TIP_GOST.NAZIV,TIP_PROGRAM.NAZIV,PAR' +
        'TNER.PARTNER_ID,'
      
        #9'  PARTNER.NAZIV,DRZAVA.OZNAKA,DRZAVA.NAZIV,STORITEV.NAZIV,SINT_' +
        'STORITVE.VRSTA_STORITVE'
      '')
    Params.Data = {0100020007444154554D4F440000000007444154554D444F00000000}
    ValidateWithMask = True
    Left = 412
    Top = 209
  end
  object sqlOsnovaP_MS: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'SELECT KATEGORIJA.NAZIV AS KATEGORIJA, KATEGORIJA.KATEGORIJA_ID,' +
        ' PLACANE_STOR.OBRAT_ID, STR_MESTO.NAZIV as STRMESTO, PLACANE_STO' +
        'R.DATUM,'
      
        #9'   STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV AS KRI' +
        'TERIJ, PLACANE_STOR.VRSTA_STORITVE, VRSTA_STORITVE.NAZIV AS VRST' +
        'A_STOR,'
      
        #9'   TIP_GOST.NAZIV AS TIP_GOST, TIP_PROGRAM.NAZIV AS TIP_PROGRAM' +
        ', PARTNER.PARTNER_ID, P1.PARTNER_ID AS PLACNIK_ID, PARTNER.NAZIV' +
        ' AS SKUPINA, P1.NAZIV AS PLACNIK, DRZAVA.OZNAKA AS DRZ, DRZAVA.N' +
        'AZIV AS DRZAVA,'
      
        #9'   CASE STORITEV_KRITERIJ.STR_MESTO_ID WHEN null  THEN STR_MEST' +
        'O.KNJIG_SIFRA  ELSE CONVERT(VARCHAR(40),STORITEV_KRITERIJ.STR_ME' +
        'STO_ID) END  as STR_MESTO_ID,'#9'   '
      
        #9'   CASE VRSTA_CENIKA.NAZIV WHEN null THEN CONVERT(VARCHAR(40),P' +
        'LACANE_STOR.POGODBA_ID) ELSE VRSTA_CENIKA.NAZIV END as POGODBA_I' +
        'D,'
      
        #9'   PLACANE_STOR.STORITEV_ID, STORITEV.NAZIV AS STORITEV, STORIT' +
        'EV_KRITERIJ.PROMET_DA_NE, REGIJA.NAZIV AS REGIJA, OSEBJE.NAZIV A' +
        'S OSEBJE,'
      
        #9'   sum(CASE STORITEV.VRSTA_STORITVE WHEN 1  THEN PLACANE_STOR.K' +
        'OLICINA  ELSE 0 END ) AS St_Nocitev,'
      '           PLACANE_STOR.DAVEK AS DAVEK_PROC,1.1 as CENA,'
      #9'   sum(PLACANE_STOR.KOLICINA) as Kolicina,'
      '           sum(PLACANE_STOR.ZNESEK) as Storitve,'
      #9'   sum(PLACANE_STOR.POPUST) as Popust,'
      #9'   sum(PLACANE_STOR.ZNESEK)-sum(PLACANE_STOR.POPUST) as Promet,'
      
        #9'   round((sum(PLACANE_STOR.ZNESEK)-sum(PLACANE_STOR.POPUST)) / ' +
        '((100 + PLACANE_STOR.DAVEK)/100),2) AS Osnova,'
      
        #9'   (sum(PLACANE_STOR.ZNESEK)-sum(PLACANE_STOR.POPUST) - round((' +
        'sum(PLACANE_STOR.ZNESEK)-sum(PLACANE_STOR.POPUST)) / ((100 + PLA' +
        'CANE_STOR.DAVEK)/100),2)) as davek'
      
        'FROM STR_MESTO,PLACANE_STOR LEFT OUTER JOIN STORITEV ON PLACANE_' +
        'STOR.STORITEV_ID = STORITEV.STORITEV_ID'
      
        #9#9#9'    '#9#9#9'     AND PLACANE_STOR.VRSTA_STORITVE = STORITEV.VRSTA_' +
        'STORITVE'
      
        #9#9#9'    LEFT OUTER JOIN VRSTA_STORITVE ON PLACANE_STOR.VRSTA_STOR' +
        'ITVE = VRSTA_STORITVE.VRSTA_STORITVE'
      
        #9#9#9'    LEFT OUTER JOIN STORITEV_KRITERIJ ON STORITEV.KRITERIJ_ID' +
        '_1 = STORITEV_KRITERIJ.KRITERIJ_ID'
      
        #9#9#9'    LEFT OUTER JOIN KATEGORIJA ON PLACANE_STOR.KATEGORIJA = K' +
        'ATEGORIJA.KATEGORIJA_ID'
      
        #9#9#9'    LEFT OUTER JOIN TIP_GOST ON PLACANE_STOR.TIP_GOST_ID = TI' +
        'P_GOST.TIP_GOST_ID'
      
        #9#9#9'    LEFT OUTER JOIN TIP_PROGRAM ON PLACANE_STOR.TIP_PROGRAM_I' +
        'D = TIP_PROGRAM.TIP_PROGRAM_ID'
      
        #9#9#9'    LEFT OUTER JOIN DRZAVA ON PLACANE_STOR.DRZAVA_ID = DRZAVA' +
        '.DRZAVA_ID'
      
        #9#9#9'    LEFT OUTER JOIN VRSTA_CENIKA ON PLACANE_STOR.POGODBA_ID =' +
        ' VRSTA_CENIKA.CENIK_ID'
      
        #9#9#9'    LEFT OUTER JOIN PARTNER ON PLACANE_STOR.SKUPINA_ID = PART' +
        'NER.PARTNER_ID'
      
        #9#9#9'    LEFT OUTER JOIN PARTNER P1 ON PLACANE_STOR.PARTNER_ID = P' +
        '1.PARTNER_ID'
      
        #9#9#9'    LEFT OUTER JOIN REGIJA ON DRZAVA.REGIJA_ID = REGIJA.REGIJ' +
        'A_ID'
      
        #9#9#9'    LEFT OUTER JOIN OSEBJE ON PLACANE_STOR.NOSILEC_ID = OSEBJ' +
        'E.OSEBA_ID'
      'WHERE PLACANE_STOR.OBRAT_ID=STR_MESTO.STR_MESTO_ID and'
      '      ISNULL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1 and'
      
        '      (ISNULL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITER' +
        'IJ.OBRAT_ID=PLACANE_STOR.OBRAT_ID) and'
      #9'  ISNULL(VRSTA_CENIKA.REC_ZDR,1) = 1 and'
      '      PLACANE_STOR.DATUM >= :DATUMOD and'
      '      PLACANE_STOR.DATUM <= :DATUMDO'
      'GROUP BY'
      
        '      PLACANE_STOR.OBRAT_ID,STR_MESTO.NAZIV,KATEGORIJA.NAZIV,KAT' +
        'EGORIJA.KATEGORIJA_ID,STR_MESTO.KNJIG_SIFRA,'
      
        '      STORITEV_KRITERIJ.STR_MESTO_ID,STORITEV_KRITERIJ.KRITERIJ_' +
        'ID,PLACANE_STOR.DATUM,REGIJA.NAZIV,OSEBJE.NAZIV,'#9' '
      
        #9'  CASE VRSTA_CENIKA.NAZIV WHEN null THEN CONVERT(VARCHAR(40),PL' +
        'ACANE_STOR.POGODBA_ID) ELSE VRSTA_CENIKA.NAZIV END,'
      
        #9'  STORITEV_KRITERIJ.NAZIV,VRSTA_STORITVE.NAZIV,STORITEV_KRITERI' +
        'J.PROMET_DA_NE,PLACANE_STOR.STORITEV_ID,'
      
        #9'  PLACANE_STOR.DAVEK,TIP_GOST.NAZIV,TIP_PROGRAM.NAZIV,PARTNER.P' +
        'ARTNER_ID,P1.PARTNER_ID,'
      
        #9'  PARTNER.NAZIV,P1.NAZIV,DRZAVA.OZNAKA,DRZAVA.NAZIV,STORITEV.NA' +
        'ZIV,PLACANE_STOR.VRSTA_STORITVE')
    Params.Data = {0100020007444154554D4F440000000007444154554D444F00000000}
    ValidateWithMask = True
    Left = 488
    Top = 209
  end
  object sqlOsnovaPKat_MS: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'SELECT KATEGORIJA.NAZIV AS KATEGORIJA, SM.NAZIV as STRMESTO, PLA' +
        'CANE_STOR.DATUM,'
      
        #9'   STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV AS KRI' +
        'TERIJ, PLACANE_STOR.VRSTA_STORITVE, VRSTA_STORITVE.NAZIV AS VRST' +
        'A_STOR,'
      
        #9'   TIP_GOST.NAZIV AS TIP_GOST, TIP_PROGRAM.NAZIV AS TIP_PROGRAM' +
        ', PARTNER.PARTNER_ID, P1.PARTNER_ID AS PLACNIK_ID, PARTNER.NAZIV' +
        ' AS SKUPINA, P1.NAZIV AS PLACNIK, DRZAVA.OZNAKA AS DRZ, DRZAVA.N' +
        'AZIV AS DRZAVA,'
      '       0 as STR_MESTO_ID, 1.1 as CENA,'
      
        #9'   CASE PLACANE_STOR.GOT_NEGOT WHEN 0 THEN '#39'DAVNI NEZAVEZANCI'#39 +
        ' ELSE '#39'DAVNI ZAVEZANCI'#39' END AS ZAVEZANEC,'
      
        #9'   CASE VRSTA_CENIKA.NAZIV WHEN null THEN CONVERT(VARCHAR(40),P' +
        'LACANE_STOR.POGODBA_ID) ELSE VRSTA_CENIKA.NAZIV END as POGODBA_I' +
        'D,'
      
        #9'   PLACANE_STOR.STORITEV_ID, STORITEV.NAZIV AS STORITEV, STORIT' +
        'EV_KRITERIJ.PROMET_DA_NE,'
      
        #9'   sum(CASE STORITEV.VRSTA_STORITVE WHEN 1 THEN PLACANE_STOR.KO' +
        'LICINA  ELSE 0 END ) AS St_Nocitev,'
      '       PLACANE_STOR.DAVEK AS DAVEK_PROC,'
      #9'   sum(PLACANE_STOR.KOLICINA) as Kolicina,'
      '       sum(PLACANE_STOR.ZNESEK) as Storitve,'
      #9'   sum(PLACANE_STOR.POPUST) as Popust,'
      #9'   sum(PLACANE_STOR.ZNESEK)-sum(PLACANE_STOR.POPUST) as Promet,'
      
        #9'   round((sum(PLACANE_STOR.ZNESEK)-sum(PLACANE_STOR.POPUST)) / ' +
        '((100 + PLACANE_STOR.DAVEK)/100),2) AS Osnova,'
      
        #9'   (sum(PLACANE_STOR.ZNESEK)-sum(PLACANE_STOR.POPUST) - round((' +
        'sum(PLACANE_STOR.ZNESEK)-sum(PLACANE_STOR.POPUST)) / ((100 + PLA' +
        'CANE_STOR.DAVEK)/100),2)) as davek'
      
        'FROM PLACANE_STOR, KATEGORIJA, STORITEV, VRSTA_STORITVE, STORITE' +
        'V_KRITERIJ, KATEGORIJA SM, TIP_GOST, TIP_PROGRAM, PARTNER, PARTN' +
        'ER P1,DRZAVA, VRSTA_CENIKA'
      'WHERE PLACANE_STOR.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE and'
      
        #9'  PLACANE_STOR.VRSTA_STORITVE = VRSTA_STORITVE.VRSTA_STORITVE a' +
        'nd'
      '      PLACANE_STOR.STORITEV_ID = STORITEV.STORITEV_ID and'
      '      ISNULL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1 and'
      
        '      (ISNULL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITER' +
        'IJ.OBRAT_ID=PLACANE_STOR.OBRAT_ID) and'
      '      STORITEV.KRITERIJ_ID_1 = STORITEV_KRITERIJ.KRITERIJ_ID and'
      #9'  PLACANE_STOR.KATEGORIJA = SM.KATEGORIJA_ID and'
      
        #9'  CASE STORITEV_KRITERIJ.STR_MESTO_ID WHEN null THEN PLACANE_ST' +
        'OR.KATEGORIJA ELSE STORITEV_KRITERIJ.STR_MESTO_ID END = KATEGORI' +
        'JA.KATEGORIJA_ID and'
      #9'  PLACANE_STOR.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID and'
      #9'  PLACANE_STOR.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID and'
      #9'  PLACANE_STOR.SKUPINA_ID = PARTNER.PARTNER_ID and'
      #9'  PLACANE_STOR.PARTNER_ID = P1.PARTNER_ID and'
      #9'  PLACANE_STOR.DRZAVA_ID = DRZAVA.DRZAVA_ID and'
      #9'  PLACANE_STOR.POGODBA_ID = VRSTA_CENIKA.CENIK_ID and'
      #9'  ISNULL(VRSTA_CENIKA.REC_ZDR,1) = 1 and'
      '      PLACANE_STOR.DATUM >= :DATUMOD and'
      '      PLACANE_STOR.DATUM <= :DATUMDO'
      'GROUP BY'
      
        '      PLACANE_STOR.OBRAT_ID,KATEGORIJA.NAZIV,KATEGORIJA.KATEGORI' +
        'JA_ID,SM.KATEGORIJA_ID, SM.NAZIV,PLACANE_STOR.DATUM,'
      
        '      STORITEV_KRITERIJ.STR_MESTO_ID,STORITEV_KRITERIJ.KRITERIJ_' +
        'ID,PLACANE_STOR.STORITEV_ID,'
      
        #9'   CASE VRSTA_CENIKA.NAZIV WHEN null THEN CONVERT(VARCHAR(40),P' +
        'LACANE_STOR.POGODBA_ID) ELSE VRSTA_CENIKA.NAZIV END,'
      
        #9'  STORITEV_KRITERIJ.NAZIV,VRSTA_STORITVE.NAZIV,STORITEV_KRITERI' +
        'J.PROMET_DA_NE,PLACANE_STOR.GOT_NEGOT,'
      
        #9'  PLACANE_STOR.DAVEK,TIP_GOST.NAZIV,TIP_PROGRAM.NAZIV,PARTNER.P' +
        'ARTNER_ID,P1.PARTNER_ID,'
      
        #9'  PARTNER.NAZIV,P1.NAZIV,DRZAVA.OZNAKA,DRZAVA.NAZIV,STORITEV.NA' +
        'ZIV,PLACANE_STOR.VRSTA_STORITVE')
    Params.Data = {0100020007444154554D4F440000000007444154554D444F00000000}
    ValidateWithMask = True
    Left = 490
    Top = 289
  end
  object sqlOsnovaPP: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'SELECT KATEGORIJA.NAZIV AS KATEGORIJA, KATEGORIJA.KATEGORIJA_ID,' +
        ' PLACANE_STOR.OBRAT_ID, STR_MESTO.NAZIV as STRMESTO, PLACANE_STO' +
        'R.DATUM,'
      
        #9'   STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV AS KRI' +
        'TERIJ, PLACANE_STOR.VRSTA_STORITVE, VRSTA_STORITVE.NAZIV AS VRST' +
        'A_STOR,'
      
        #9'   TIP_GOST.NAZIV AS TIP_GOST, TIP_PROGRAM.NAZIV AS TIP_PROGRAM' +
        ', PARTNER.PARTNER_ID, P1.PARTNER_ID AS PLACNIK_ID, PARTNER.NAZIV' +
        ' AS SKUPINA, P1.NAZIV AS PLACNIK, DRZAVA.OZNAKA AS DRZ, DRZAVA.N' +
        'AZIV AS DRZAVA,'
      
        '       decode(STORITEV_KRITERIJ.STR_MESTO_ID,null,STR_MESTO.KNJI' +
        'G_SIFRA,TO_CHAR(STORITEV_KRITERIJ.STR_MESTO_ID)) as STR_MESTO_ID' +
        ','
      
        #9'   decode(PLACILO.ZAVEZANEC,0,'#39'DAV?NI NEZAVEZANCI'#39','#39'DAV?NI ZAVE' +
        'ZANCI'#39') AS ZAVEZANEC,REGIJA.NAZIV AS REGIJA, OSEBJE.NAZIV AS OSE' +
        'BJE,'
      
        #9'   decode(VRSTA_CENIKA.NAZIV,null,TO_CHAR(PLACANE_STOR.POGODBA_' +
        'ID),VRSTA_CENIKA.NAZIV) as POGODBA_ID,'
      
        #9'   PLACANE_STOR.STORITEV_ID, STORITEV.NAZIV AS STORITEV, STORIT' +
        'EV_KRITERIJ.PROMET_DA_NE,'
      
        #9'   sum(decode(STORITEV.VRSTA_STORITVE,1,PLACANE_STOR.KOLICINA,0' +
        ')) AS St_Nocitev,'
      '       PLACANE_STOR.DAVEK AS DAVEK_PROC,1.1 as CENA,'
      #9'   sum(PLACANE_STOR.KOLICINA) as Kolicina,'
      '       sum(PLACANE_STOR.ZNESEK) as Storitve,'
      #9'   sum(PLACANE_STOR.POPUST) as Popust,'
      #9'   sum(PLACANE_STOR.ZNESEK)-sum(PLACANE_STOR.POPUST) as Promet,'
      
        #9'   round((sum(PLACANE_STOR.ZNESEK)-sum(PLACANE_STOR.POPUST)) / ' +
        '((100 + PLACANE_STOR.DAVEK)/100),2) AS Osnova,'
      
        #9'   (sum(PLACANE_STOR.ZNESEK)-sum(PLACANE_STOR.POPUST) - round((' +
        'sum(PLACANE_STOR.ZNESEK)-sum(PLACANE_STOR.POPUST)) / ((100 + PLA' +
        'CANE_STOR.DAVEK)/100),2)) as davek,'
      #9'   decode(PLACANE_STOR.DRZAVA_ID,1,'#39'Doma?i'#39','#39'Tuji'#39') as Gosti'
      
        'FROM PLACANE_STOR, KATEGORIJA, STORITEV, VRSTA_STORITVE, STORITE' +
        'V_KRITERIJ, STR_MESTO, TIP_GOST,'
      
        #9' TIP_PROGRAM, PARTNER, PARTNER P1,DRZAVA, VRSTA_CENIKA, PLACILO' +
        ', REGIJA, OSEBJE'
      'WHERE PLACANE_STOR.OBRAT_ID=STR_MESTO.STR_MESTO_ID and'
      
        '      PLACANE_STOR.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+) a' +
        'nd'
      
        #9'  PLACANE_STOR.VRSTA_STORITVE = VRSTA_STORITVE.VRSTA_STORITVE(+' +
        ') and'
      '      PLACANE_STOR.STORITEV_ID = STORITEV.STORITEV_ID(+) and'
      '      NVL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1 and'
      
        '      (NVL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITERIJ.' +
        'OBRAT_ID=PLACANE_STOR.OBRAT_ID) and'
      
        '      STORITEV.KRITERIJ_ID_1 = STORITEV_KRITERIJ.KRITERIJ_ID(+) ' +
        'and'
      #9'  PLACANE_STOR.KATEGORIJA = KATEGORIJA.KATEGORIJA_ID(+) and'
      #9'  PLACANE_STOR.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+) and'
      
        #9'  PLACANE_STOR.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID(+) a' +
        'nd'
      #9'  PLACANE_STOR.SKUPINA_ID = PARTNER.PARTNER_ID(+) and'
      #9'  PLACANE_STOR.PARTNER_ID = P1.PARTNER_ID(+) and'
      #9'  PLACANE_STOR.DRZAVA_ID = DRZAVA.DRZAVA_ID(+) and'
      #9'  PLACANE_STOR.POGODBA_ID = VRSTA_CENIKA.CENIK_ID(+) and'
      #9'  PLACANE_STOR.GOT_NEGOT = PLACILO.TIP_PLACILO_ID and'
      #9'  PLACANE_STOR.NOSILEC_ID = OSEBJE.OSEBA_ID(+) and'
      #9'  DRZAVA.REGIJA_ID = REGIJA.REGIJA_ID(+) and'
      #9'  nvl(VRSTA_CENIKA.REC_ZDR,1) = 1 and'
      '      PLACANE_STOR.DATUM >= :DATUMOD and'
      '      PLACANE_STOR.DATUM <= :DATUMDO'
      'GROUP BY'
      
        '      PLACANE_STOR.OBRAT_ID,STR_MESTO.NAZIV,KATEGORIJA.NAZIV,KAT' +
        'EGORIJA.KATEGORIJA_ID,STR_MESTO.KNJIG_SIFRA,'
      
        '      STORITEV_KRITERIJ.STR_MESTO_ID,STORITEV_KRITERIJ.KRITERIJ_' +
        'ID,PLACANE_STOR.DATUM,PLACANE_STOR.DRZAVA_ID,'
      
        #9'  decode(VRSTA_CENIKA.NAZIV,null,TO_CHAR(PLACANE_STOR.POGODBA_I' +
        'D),VRSTA_CENIKA.NAZIV),PLACILO.ZAVEZANEC,'
      
        #9'  STORITEV_KRITERIJ.NAZIV,VRSTA_STORITVE.NAZIV,STORITEV_KRITERI' +
        'J.PROMET_DA_NE,PLACANE_STOR.STORITEV_ID,'
      
        #9'  PLACANE_STOR.DAVEK,TIP_GOST.NAZIV,TIP_PROGRAM.NAZIV,PARTNER.P' +
        'ARTNER_ID,P1.PARTNER_ID,REGIJA.NAZIV,'
      
        #9'  PARTNER.NAZIV,P1.NAZIV,DRZAVA.OZNAKA,DRZAVA.NAZIV,STORITEV.NA' +
        'ZIV,PLACANE_STOR.VRSTA_STORITVE,OSEBJE.NAZIV')
    Params.Data = {
      0100020007444154554D4F4400090400BD290B00000107444154554D444F0009
      0400D3290B000001}
    ValidateWithMask = True
    Left = 468
    Top = 347
  end
  object sqlOsnovaPPKat: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'SELECT KATEGORIJA.NAZIV AS KATEGORIJA, KATEGORIJA.KATEGORIJA_ID,' +
        ' SM.KATEGORIJA_ID as OBRAT_ID, SM.NAZIV as STRMESTO, PLACANE_STO' +
        'R.DATUM,'
      
        #9'   STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV AS KRI' +
        'TERIJ, PLACANE_STOR.VRSTA_STORITVE, VRSTA_STORITVE.NAZIV AS VRST' +
        'A_STOR,'
      
        #9'   TIP_GOST.NAZIV AS TIP_GOST, TIP_PROGRAM.NAZIV AS TIP_PROGRAM' +
        ', PARTNER.PARTNER_ID, P1.PARTNER_ID AS PLACNIK_ID, PARTNER.NAZIV' +
        ' AS SKUPINA, P1.NAZIV AS PLACNIK, DRZAVA.OZNAKA AS DRZ, DRZAVA.N' +
        'AZIV AS DRZAVA,'
      
        '       0 as STR_MESTO_ID, 1.1 as CENA, REGIJA.NAZIV AS REGIJA, O' +
        'SEBJE.NAZIV OA OSEBJE,'
      
        #9'   decode(PLACILO.ZAVEZANEC,0,'#39'DAV?NI NEZAVEZANCI'#39','#39'DAV?NI ZAVE' +
        'ZANCI'#39') AS ZAVEZANEC,'
      
        '--       decode(STORITEV_KRITERIJ.STR_MESTO_ID,null,STR_MESTO.KN' +
        'JIG_SIFRA,TO_CHAR(STORITEV_KRITERIJ.STR_MESTO_ID)) as STR_MESTO_' +
        'ID,'
      
        #9'   decode(VRSTA_CENIKA.NAZIV,null,TO_CHAR(PLACANE_STOR.POGODBA_' +
        'ID),VRSTA_CENIKA.NAZIV) as POGODBA_ID,'
      
        #9'   PLACANE_STOR.STORITEV_ID, STORITEV.NAZIV AS STORITEV, STORIT' +
        'EV_KRITERIJ.PROMET_DA_NE,'
      
        #9'   sum(decode(STORITEV.VRSTA_STORITVE,1,PLACANE_STOR.KOLICINA,0' +
        ')) AS St_Nocitev,'
      '       PLACANE_STOR.DAVEK AS DAVEK_PROC,'
      #9'   sum(PLACANE_STOR.KOLICINA) as Kolicina,'
      '       sum(PLACANE_STOR.ZNESEK) as Storitve,'
      #9'   sum(PLACANE_STOR.POPUST) as Popust,'
      #9'   sum(PLACANE_STOR.ZNESEK)-sum(PLACANE_STOR.POPUST) as Promet,'
      
        #9'   round((sum(PLACANE_STOR.ZNESEK)-sum(PLACANE_STOR.POPUST)) / ' +
        '((100 + PLACANE_STOR.DAVEK)/100),2) AS Osnova,'
      
        #9'   (sum(PLACANE_STOR.ZNESEK)-sum(PLACANE_STOR.POPUST) - round((' +
        'sum(PLACANE_STOR.ZNESEK)-sum(PLACANE_STOR.POPUST)) / ((100 + PLA' +
        'CANE_STOR.DAVEK)/100),2)) as davek,'
      #9'   decode(PLACANE_STOR.DRZAVA_ID,1,'#39'Doma?i'#39','#39'Tuji'#39') as Gosti'
      
        'FROM PLACANE_STOR, KATEGORIJA, STORITEV, VRSTA_STORITVE, STORITE' +
        'V_KRITERIJ, KATEGORIJA SM, TIP_GOST,'
      
        #9' TIP_PROGRAM, PARTNER, PARTNER P1,DRZAVA, VRSTA_CENIKA, PLACILO' +
        ', REGIJA, OSEBJE'
      
        'WHERE PLACANE_STOR.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+) a' +
        'nd'
      
        #9'  PLACANE_STOR.VRSTA_STORITVE = VRSTA_STORITVE.VRSTA_STORITVE(+' +
        ') and'
      '      PLACANE_STOR.STORITEV_ID = STORITEV.STORITEV_ID(+) and'
      '      NVL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1 and'
      
        '      (NVL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITERIJ.' +
        'OBRAT_ID=PLACANE_STOR.OBRAT_ID) and'
      
        '      STORITEV.KRITERIJ_ID_1 = STORITEV_KRITERIJ.KRITERIJ_ID(+) ' +
        'and'
      #9'  PLACANE_STOR.KATEGORIJA = SM.KATEGORIJA_ID and'
      
        #9'  decode(STORITEV_KRITERIJ.STR_MESTO_ID,null,PLACANE_STOR.KATEG' +
        'ORIJA,STORITEV_KRITERIJ.STR_MESTO_ID) = KATEGORIJA.KATEGORIJA_ID' +
        ' and'
      #9'  PLACANE_STOR.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+) and'
      
        #9'  PLACANE_STOR.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID(+) a' +
        'nd'
      #9'  PLACANE_STOR.SKUPINA_ID = PARTNER.PARTNER_ID(+) and'
      #9'  PLACANE_STOR.PARTNER_ID = P1.PARTNER_ID(+) and'
      #9'  PLACANE_STOR.DRZAVA_ID = DRZAVA.DRZAVA_ID(+) and'
      #9'  PLACANE_STOR.POGODBA_ID = VRSTA_CENIKA.CENIK_ID(+) and'
      #9'  PLACANE_STOR.GOT_NEGOT = PLACILO.TIP_PLACILO_ID and'
      #9'  PLACANE_STOR.NOSILEC_ID = OSEBJE.OSEBA_ID(+) and'
      #9'  DRZAVA.REGIJA_ID = REGIJA.REGIJA_ID(+) and'
      #9'  nvl(VRSTA_CENIKA.REC_ZDR,1) = 1 and'
      '      PLACANE_STOR.DATUM >= :DATUMOD and'
      '      PLACANE_STOR.DATUM <= :DATUMDO'
      'GROUP BY'
      
        '      PLACANE_STOR.OBRAT_ID,KATEGORIJA.NAZIV,KATEGORIJA.KATEGORI' +
        'JA_ID,SM.KATEGORIJA_ID, SM.NAZIV,PLACANE_STOR.DATUM,'
      
        '      STORITEV_KRITERIJ.STR_MESTO_ID,STORITEV_KRITERIJ.KRITERIJ_' +
        'ID,PLACANE_STOR.STORITEV_ID,'
      
        #9'  decode(VRSTA_CENIKA.NAZIV,null,TO_CHAR(PLACANE_STOR.POGODBA_I' +
        'D),VRSTA_CENIKA.NAZIV),PLACANE_STOR.DRZAVA_ID,'
      
        #9'  STORITEV_KRITERIJ.NAZIV,VRSTA_STORITVE.NAZIV,STORITEV_KRITERI' +
        'J.PROMET_DA_NE,PLACILO.ZAVEZANEC,'
      
        #9'  PLACANE_STOR.DAVEK,TIP_GOST.NAZIV,TIP_PROGRAM.NAZIV,PARTNER.P' +
        'ARTNER_ID,P1.PARTNER_ID,'
      
        #9'  PARTNER.NAZIV,P1.NAZIV,DRZAVA.OZNAKA,DRZAVA.NAZIV,STORITEV.NA' +
        'ZIV,PLACANE_STOR.VRSTA_STORITVE')
    Params.Data = {
      0100020007444154554D4F4400090400BD290B00000107444154554D444F0009
      0400D3290B000001}
    ValidateWithMask = True
    Left = 470
    Top = 407
  end
end
