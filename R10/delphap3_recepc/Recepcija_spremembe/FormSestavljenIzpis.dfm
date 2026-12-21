object frmSestavljenIzpis: TfrmSestavljenIzpis
  Left = 428
  Top = 27
  Width = 526
  Height = 771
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
    Top = 373
    Width = 518
    Height = 330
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
      Top = 304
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
      Left = 440
      Top = 56
      Width = 73
      Height = 25
      Caption = '&Shrani'
      OnClick = ShraniBtnClick
    end
    object NaloziBtn: TSpeedButton
      Left = 440
      Top = 88
      Width = 73
      Height = 25
      Caption = '&Nalo~i'
      OnClick = NaloziBtnClick
    end
    object CBPolja: TCheckListBox
      Left = 235
      Top = 23
      Width = 182
      Height = 275
      ItemHeight = 13
      TabOrder = 0
    end
    object ListSort: TCheckListBox
      Left = 15
      Top = 23
      Width = 186
      Height = 275
      ItemHeight = 13
      TabOrder = 1
    end
    object EdNaslov: TEdit
      Left = 86
      Top = 302
      Width = 331
      Height = 21
      TabOrder = 2
      Text = 'EdNaslov'
    end
    object cbPromet: TCheckBox
      Left = 440
      Top = 30
      Width = 75
      Height = 17
      Hint = 'Promet samo recepcija ( promet DA )'
      Caption = 'Promet rec.'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 3
    end
  end
  object GroupBox1: TGroupBox
    Left = 0
    Top = 0
    Width = 518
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
    Width = 518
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
    Width = 518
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
    Width = 518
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
    Top = 703
    Width = 518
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
    Width = 518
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
    Width = 518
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
    Left = 395
    Top = 73
  end
  object sqlOsnova: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'SELECT KATEGORIJA, KATEGORIJA_ID, OBRAT_ID, STRMESTO, A.STR_MEST' +
        'O_ID, SM_I.NAZIV as STRMESTO_IZVOR, KONTO,'
      '       DATUM, DAN, DAN_V_TEDNU, MESEC, LETO,'
      '       TIP_GOST, TIP_PROGRAM, PROD_KANAL,'
      '       PARTNER_ID, SKUPINA, GOSTI,'
      '       DRZ, DRZAVA, REGIJA,'
      '       POGODBA_ID, CENIK,'
      
        '       KRITERIJ_ID,KRITERIJ, VRSTA_STORITVE, VRSTA_STOR,  STORIT' +
        'EV_ID, STORITEV,'
      '       PROMET_DA_NE, DAVEK_PROC,'
      '       sum(St_Nocitev) AS St_Nocitev,'
      '       sum(St_sob) AS St_sob,'
      '       1.0 as Cena,'
      '       sum(KOLICINA) as Kolicina,'
      '       sum(ZNESEK) as Znesek,'
      '       sum(POPUST) as Popust,'
      
        '       round(sum(POPUST) / ((100 + DAVEK_PROC)/100),2) AS Popust' +
        '_N,'
      '       sum(ZNESEK)-sum(POPUST) as Promet,'
      
        '       round((sum(ZNESEK)-sum(POPUST)) / ((100 + DAVEK_PROC)/100' +
        '),2) AS Osnova,'
      
        '       (sum(ZNESEK)-sum(POPUST)) - round((sum(ZNESEK)-sum(POPUST' +
        ')) / ((100 + DAVEK_PROC)/100),2) as Davek'
      'from ('
      'SELECT KATEGORIJA.NAZIV AS KATEGORIJA, KATEGORIJA.KATEGORIJA_ID,'
      '       SINT_STORITVE.OBRAT_ID, STR_MESTO.NAZIV as STRMESTO,'
      
        '       decode(nvl(STORITEV_KRITERIJ.STR_MESTO_ID,0),0,SINT_STORI' +
        'TVE.STR_MESTO_ID,STORITEV_KRITERIJ.STR_MESTO_ID) as STR_MESTO_ID' +
        ','
      '       STORITEV_KRITERIJ.KONTO_ID AS KONTO,'
      '       SINT_STORITVE.DATUM,'
      
        '       RPAD(SUBSTR(TO_CHAR(SINT_STORITVE.DATUM,'#39'D'#39'),1,1),1) as D' +
        'AN,'
      
        '       RPAD(SUBSTR(TO_CHAR(SINT_STORITVE.DATUM,'#39'Day'#39'),1,12),12) ' +
        'as DAN_V_TEDNU,'
      
        '       RPAD(SUBSTR(TO_CHAR(SINT_STORITVE.DATUM,'#39'MM'#39')||'#39'-'#39'||TO_CH' +
        'AR(SINT_STORITVE.DATUM,'#39'MON'#39'),1,6),6) AS MESEC,'
      
        '       RPAD(SUBSTR(TO_CHAR(SINT_STORITVE.DATUM,'#39'YYYY'#39'),1,4),4) a' +
        's LETO,'
      
        '       TIP_GOST.NAZIV AS TIP_GOST, TIP_PROGRAM.NAZIV AS TIP_PROG' +
        'RAM, TIP_PRODKANAL.NAZIV AS PROD_KANAL,'
      
        '       PARTNER_ID, PARTNER.NAZIV AS SKUPINA, decode(SINT_STORITV' +
        'E.DOMACI_TUJ,0,'#39'Doma?i'#39','#39'Tuji'#39') as GOSTI,'
      
        '       DRZAVA.OZNAKA AS DRZ, DRZAVA.NAZIV AS DRZAVA, REGIJA.NAZI' +
        'V AS REGIJA,'
      
        '       decode(SIGN(999000-SINT_STORITVE.POGODBA_ID),1,TO_CHAR(SI' +
        'NT_STORITVE.POGODBA_ID)||'#39'-'#39'||POGODBA.KON_OSEBA,VRSTA_CENIKA.NAZ' +
        'IV) as POGODBA_ID,'
      '       VRSTA_CENIKA.NAZIV as CENIK,'
      
        '       STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV AS ' +
        'KRITERIJ,'
      
        '       SINT_STORITVE.VRSTA_STORITVE AS VRSTA_STORITVE, VRSTA_STO' +
        'RITVE.NAZIV AS VRSTA_STOR,'
      
        '       SINT_STORITVE.STORITEV_ID, STORITEV.NAZIV AS STORITEV, ST' +
        'ORITEV_KRITERIJ.PROMET_DA_NE,'
      '       SINT_STORITVE.DAVEK_PROC,'
      
        '       sum(decode(STORITEV.VRSTA_STORITVE,1,SINT_STORITVE.KOLICI' +
        'NA,0)) AS St_Nocitev,'
      #9'   0.0 AS ST_SOB,'
      '       1.0 as Cena,'
      '       sum(SINT_STORITVE.KOLICINA) as Kolicina,'
      '       sum(SINT_STORITVE.ZNESEK) as Znesek,'
      '       0.0 as Popust,'
      '       sum(SINT_STORITVE.ZNESEK) as Promet,'
      
        '       round(sum(SINT_STORITVE.ZNESEK) / ((100 + SINT_STORITVE.D' +
        'AVEK_PROC)/100),2) AS Osnova,'
      
        '       (sum(SINT_STORITVE.ZNESEK) - round(sum(SINT_STORITVE.ZNES' +
        'EK) / ((100 + SINT_STORITVE.DAVEK_PROC)/100),2)) as Davek'
      
        'FROM SINT_STORITVE, KATEGORIJA, STORITEV, VRSTA_STORITVE, STORIT' +
        'EV_KRITERIJ, STR_MESTO, TIP_GOST, TIP_PROGRAM, TIP_PRODKANAL,'
      '     PARTNER, DRZAVA, VRSTA_CENIKA, POGODBA, REGIJA'
      'WHERE SINT_STORITVE.OBRAT_ID=STR_MESTO.STR_MESTO_ID and'
      
        '      SINT_STORITVE.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+) ' +
        'and'
      
        '      SINT_STORITVE.VRSTA_STORITVE = VRSTA_STORITVE.VRSTA_STORIT' +
        'VE(+) and'
      '      SINT_STORITVE.STORITEV_ID = STORITEV.STORITEV_ID(+) and'
      '      NVL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1 and'
      
        '      (NVL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITERIJ.' +
        'OBRAT_ID=SINT_STORITVE.OBRAT_ID) and'
      
        '      STORITEV.KRITERIJ_ID_1 = STORITEV_KRITERIJ.KRITERIJ_ID(+) ' +
        'and'
      '      DRZAVA.REGIJA_ID = REGIJA.REGIJA_ID(+) and'
      
        '      SINT_STORITVE.KATEGORIJA_ID = KATEGORIJA.KATEGORIJA_ID(+) ' +
        'and'
      '      SINT_STORITVE.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+) and'
      
        '      SINT_STORITVE.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID(' +
        '+) and'
      '      SINT_STORITVE.TIP_PK_ID = TIP_PRODKANAL.TIP_PK_ID(+) and'
      '      SINT_STORITVE.SKUPINA_ID = PARTNER.PARTNER_ID(+) and'
      '      SINT_STORITVE.DRZAVA_ID = DRZAVA.DRZAVA_ID(+) and'
      '      SINT_STORITVE.POGODBA_ID = POGODBA.POGODBA_ID(+) and'
      
        '      decode(SIGN(999000-SINT_STORITVE.POGODBA_ID),1,999000,SINT' +
        '_STORITVE.POGODBA_ID) = VRSTA_CENIKA.CENIK_ID(+) and'
      '      nvl(VRSTA_CENIKA.REC_ZDR,1) = 1 and'
      '      SINT_STORITVE.DATUM >= :DATUMOD and'
      '      SINT_STORITVE.DATUM <= :DATUMDO'
      'GROUP BY'
      '       KATEGORIJA.NAZIV, KATEGORIJA.KATEGORIJA_ID,'
      '       SINT_STORITVE.OBRAT_ID, STR_MESTO.NAZIV,'
      
        '       decode(nvl(STORITEV_KRITERIJ.STR_MESTO_ID,0),0,SINT_STORI' +
        'TVE.STR_MESTO_ID,STORITEV_KRITERIJ.STR_MESTO_ID),'
      '       STORITEV_KRITERIJ.KONTO_ID,'
      '       SINT_STORITVE.DATUM,'
      '       TIP_GOST.NAZIV, TIP_PROGRAM.NAZIV, TIP_PRODKANAL.NAZIV,'
      '       PARTNER_ID, PARTNER.NAZIV, SINT_STORITVE.DOMACI_TUJ,'
      '       DRZAVA.OZNAKA, DRZAVA.NAZIV, REGIJA.NAZIV,'
      
        '       decode(SIGN(999000-SINT_STORITVE.POGODBA_ID),1,TO_CHAR(SI' +
        'NT_STORITVE.POGODBA_ID)||'#39'-'#39'||POGODBA.KON_OSEBA,VRSTA_CENIKA.NAZ' +
        'IV),'
      '       VRSTA_CENIKA.NAZIV,'
      '       STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV,'
      '       SINT_STORITVE.VRSTA_STORITVE, VRSTA_STORITVE.NAZIV,'
      
        '       SINT_STORITVE.STORITEV_ID, STORITEV.NAZIV, STORITEV_KRITE' +
        'RIJ.PROMET_DA_NE,'
      '       SINT_STORITVE.DAVEK_PROC'
      'union all'
      'SELECT KATEGORIJA.NAZIV AS KATEGORIJA, KATEGORIJA.KATEGORIJA_ID,'
      '       PLACANE_STOR.OBRAT_ID, STR_MESTO.NAZIV as STRMESTO,'
      
        '       decode(nvl(STORITEV_KRITERIJ.STR_MESTO_ID,0),0,PLACANE_ST' +
        'OR.STR_MESTO_ID,STORITEV_KRITERIJ.STR_MESTO_ID) as STR_MESTO_ID,'
      '       STORITEV_KRITERIJ.KONTO_ID AS KONTO,'
      '       PLACANE_STOR.DATUM,'
      
        '       RPAD(SUBSTR(TO_CHAR(PLACANE_STOR.DATUM,'#39'D'#39'),1,1),1) as DA' +
        'N,'
      
        '       RPAD(SUBSTR(TO_CHAR(PLACANE_STOR.DATUM,'#39'Day'#39'),1,12),12) a' +
        's DAN_V_TEDNU,'
      
        '       RPAD(SUBSTR(TO_CHAR(PLACANE_STOR.DATUM,'#39'MM'#39')||'#39'-'#39'||TO_CHA' +
        'R(PLACANE_STOR.DATUM,'#39'MON'#39'),1,6),6) AS MESEC,'
      
        '       RPAD(SUBSTR(TO_CHAR(PLACANE_STOR.DATUM,'#39'YYYY'#39'),1,4),4) as' +
        ' LETO,'
      
        '       TIP_GOST.NAZIV AS TIP_GOST, TIP_PROGRAM.NAZIV AS TIP_PROG' +
        'RAM, TIP_PRODKANAL.NAZIV AS PROD_KANAL,'
      '       PARTNER.PARTNER_ID, PARTNER.NAZIV AS SKUPINA,'
      
        '       decode(PLACANE_STOR.DRZAVA_ID,1,'#39'Doma?i'#39','#39'Tuji'#39') as GOSTI' +
        ','
      
        '       DRZAVA.OZNAKA AS DRZ, DRZAVA.NAZIV AS DRZAVA, REGIJA.NAZI' +
        'V AS REGIJA,'
      
        '       decode(SIGN(999000-PLACANE_STOR.POGODBA_ID),1,TO_CHAR(PLA' +
        'CANE_STOR.POGODBA_ID)||'#39'-'#39'||POGODBA.KON_OSEBA,VRSTA_CENIKA.NAZIV' +
        ') as POGODBA_ID,'
      '       VRSTA_CENIKA.NAZIV as CENIK,'
      
        '       STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV AS ' +
        'KRITERIJ,'
      
        '       PLACANE_STOR.VRSTA_STORITVE AS VRSTA_STORITVE, VRSTA_STOR' +
        'ITVE.NAZIV AS VRSTA_STOR,'
      
        '       PLACANE_STOR.STORITEV_ID, STORITEV.NAZIV AS STORITEV, STO' +
        'RITEV_KRITERIJ.PROMET_DA_NE,'
      '       PLACANE_STOR.DAVEK,'
      '       0.0 AS St_Nocitev,'
      #9'   0.0 AS ST_SOB,'
      '       1.0 as CENA,'
      '       0.0 as Kolicina,'
      '       0.0 as Storitve,'
      '       sum(PLACANE_STOR.POPUST) as Popust,'
      '       0.0 as Promet,'
      '       0.0 AS Osnova,'
      '       0.0 as davek'
      
        'FROM PLACANE_STOR, KATEGORIJA, STORITEV, VRSTA_STORITVE, STORITE' +
        'V_KRITERIJ, STR_MESTO, TIP_GOST, TIP_PROGRAM, TIP_PRODKANAL,'
      '     PARTNER, DRZAVA, VRSTA_CENIKA, POGODBA,'
      '     REGIJA, OSEBJE'
      'WHERE PLACANE_STOR.OBRAT_ID=STR_MESTO.STR_MESTO_ID and'
      
        '      PLACANE_STOR.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+) a' +
        'nd'
      
        '      PLACANE_STOR.VRSTA_STORITVE = VRSTA_STORITVE.VRSTA_STORITV' +
        'E(+) and'
      '      PLACANE_STOR.STORITEV_ID = STORITEV.STORITEV_ID(+) and'
      '      NVL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1 and'
      
        '      (NVL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITERIJ.' +
        'OBRAT_ID=PLACANE_STOR.OBRAT_ID) and'
      
        '      STORITEV.KRITERIJ_ID_1 = STORITEV_KRITERIJ.KRITERIJ_ID(+) ' +
        'and'
      '      PLACANE_STOR.KATEGORIJA = KATEGORIJA.KATEGORIJA_ID(+) and'
      '      PLACANE_STOR.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+) and'
      
        '      PLACANE_STOR.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID(+' +
        ') and'
      '      PLACANE_STOR.TIP_PK_ID = TIP_PRODKANAL.TIP_PK_ID(+) and'
      '      PLACANE_STOR.SKUPINA_ID = PARTNER.PARTNER_ID(+) and'
      '      PLACANE_STOR.DRZAVA_ID = DRZAVA.DRZAVA_ID(+) and'
      '      PLACANE_STOR.POGODBA_ID = POGODBA.POGODBA_ID(+) and'
      
        '      decode(SIGN(999000-PLACANE_STOR.POGODBA_ID),1,999000,PLACA' +
        'NE_STOR.POGODBA_ID) = VRSTA_CENIKA.CENIK_ID(+) and'
      '      DRZAVA.REGIJA_ID = REGIJA.REGIJA_ID(+) and'
      '      PLACANE_STOR.NOSILEC_ID = OSEBJE.OSEBA_ID(+) and'
      '      nvl(VRSTA_CENIKA.REC_ZDR,1) = 1 and'
      '      PLACANE_STOR.DATUM >= :DATUMOD and'
      '      PLACANE_STOR.DATUM <= :DATUMDO'
      'GROUP BY'
      '       KATEGORIJA.NAZIV, KATEGORIJA.KATEGORIJA_ID,'
      '       PLACANE_STOR.OBRAT_ID, STR_MESTO.NAZIV,'
      
        '       decode(nvl(STORITEV_KRITERIJ.STR_MESTO_ID,0),0,PLACANE_ST' +
        'OR.STR_MESTO_ID,STORITEV_KRITERIJ.STR_MESTO_ID),'
      '       STORITEV_KRITERIJ.KONTO_ID,'
      '       PLACANE_STOR.DATUM,'
      '       RPAD(SUBSTR(TO_CHAR(PLACANE_STOR.DATUM,'#39'D'#39'),1,1),1),'
      '       RPAD(SUBSTR(TO_CHAR(PLACANE_STOR.DATUM,'#39'Day'#39'),1,12),12),'
      
        '       RPAD(SUBSTR(TO_CHAR(PLACANE_STOR.DATUM,'#39'MM'#39')||'#39'-'#39'||TO_CHA' +
        'R(PLACANE_STOR.DATUM,'#39'MON'#39'),1,6),6),'
      '       RPAD(SUBSTR(TO_CHAR(PLACANE_STOR.DATUM,'#39'YYYY'#39'),1,4),4),'
      '       TIP_GOST.NAZIV, TIP_PROGRAM.NAZIV, TIP_PRODKANAL.NAZIV,'
      '       PARTNER.PARTNER_ID, PARTNER.NAZIV,'
      
        '       PLACANE_STOR.DRZAVA_ID, DRZAVA.OZNAKA, DRZAVA.NAZIV, REGI' +
        'JA.NAZIV,'
      
        '       decode(SIGN(999000-PLACANE_STOR.POGODBA_ID),1,TO_CHAR(PLA' +
        'CANE_STOR.POGODBA_ID)||'#39'-'#39'||POGODBA.KON_OSEBA,VRSTA_CENIKA.NAZIV' +
        '),'
      '       VRSTA_CENIKA.NAZIV,'
      '       STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV,'
      '       PLACANE_STOR.VRSTA_STORITVE, VRSTA_STORITVE.NAZIV,'
      
        '       PLACANE_STOR.STORITEV_ID, STORITEV.NAZIV, STORITEV_KRITER' +
        'IJ.PROMET_DA_NE,'
      '       PLACANE_STOR.DAVEK, PLACANE_STOR.GOT_NEGOT, OSEBJE.NAZIV'
      'union all'
      'SELECT KATEGORIJA.NAZIV AS KATEGORIJA, KATEGORIJA.KATEGORIJA_ID,'
      '       P.OBRAT_ID, STR_MESTO.NAZIV as STRMESTO,'
      
        '       decode(nvl(STORITEV_KRITERIJ.STR_MESTO_ID,0),0,P.OBRAT_ID' +
        ',STORITEV_KRITERIJ.STR_MESTO_ID) as STR_MESTO_ID,'
      '       STORITEV_KRITERIJ.KONTO_ID AS KONTO,'
      '       P.DATUM,'
      '       RPAD(SUBSTR(TO_CHAR(P.DATUM,'#39'D'#39'),1,1),1) as DAN,'
      
        '       RPAD(SUBSTR(TO_CHAR(P.DATUM,'#39'Day'#39'),1,12),12) as DAN_V_TED' +
        'NU,'
      
        '       RPAD(SUBSTR(TO_CHAR(P.DATUM,'#39'MM'#39')||'#39'-'#39'||TO_CHAR(P.DATUM,'#39 +
        'MON'#39'),1,6),6) AS MESEC,'
      '       RPAD(SUBSTR(TO_CHAR(P.DATUM,'#39'YYYY'#39'),1,4),4) as LETO,'
      
        '       TIP_GOST.NAZIV AS TIP_GOST, TIP_PROGRAM.NAZIV AS TIP_PROG' +
        'RAM, TIP_PRODKANAL.NAZIV AS PROD_KANAL,'
      '       P.PARTNER_ID, PARTNER.NAZIV AS SKUPINA, '
      #9'   decode(P.DRZAVA_ID,1,'#39'Doma?i'#39','#39'Tuji'#39') as GOSTI,'
      
        '       DRZAVA.OZNAKA AS DRZ, DRZAVA.NAZIV AS DRZAVA, REGIJA.NAZI' +
        'V AS REGIJA,'
      
        '       decode(SIGN(999000-P.POGODBA_ID),1,TO_CHAR(P.POGODBA_ID)|' +
        '|'#39'-'#39'||POGODBA.KON_OSEBA,VRSTA_CENIKA.NAZIV) as POGODBA_ID,'
      '       VRSTA_CENIKA.NAZIV as CENIK,'
      
        '       STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV AS ' +
        'KRITERIJ,'
      
        '       VRSTA_STORITVE.VRSTA_STORITVE, VRSTA_STORITVE.NAZIV AS VR' +
        'STA_STOR,'
      
        '       P.STORITEV_ID, STORITEV.NAZIV AS STORITEV, STORITEV_KRITE' +
        'RIJ.PROMET_DA_NE,'
      '       TARIFA.DAVEK_PROC,'
      '       0.0 AS St_Nocitev,'
      #9'   sum(st_sob) as ST_SOB,'
      '       1.0 as Cena,'
      '       0.0 as Kolicina,'
      '       0.0 as Znesek,'
      '       0.0 as Popust,'
      '       0.0 as Promet,'
      '       0.0 AS Osnova,'
      '       0.0 as Davek'
      'from ('
      
        'select P.DATUM, P.OBRAT_ID, TIP_PROSTOR.KATEGORIJA_ID, P.VRSTA_S' +
        'TORITVE, '
      '       P.TIP_GOST_ID,'
      '       P.TIP_PROGRAM_ID,'
      '       P.TIP_PK_ID,'
      '       P.DRZAVA_ID,'
      '       P.PARTNER_ID,'
      '       P.POGODBA_ID,'
      '       P.STORITEV_ID,'
      '       sum(P.ST_SOB) ST_SOB'
      'from ('
      'select distinct'
      '       DATUM, OBRAT_ID, PROSTOR_ID, VRSTA_STORITVE, '
      
        '       min(TIP_GOST_ID) over (partition by DATUM, OBRAT_ID, PROS' +
        'TOR_ID, ST_SOB, VRSTA_STORITVE) as TIP_GOST_ID,'
      
        '       min(TIP_PROGRAM_ID) over (partition by DATUM, OBRAT_ID, P' +
        'ROSTOR_ID, ST_SOB, VRSTA_STORITVE) as TIP_PROGRAM_ID,'
      
        '       min(TIP_PK_ID) over (partition by DATUM, OBRAT_ID, PROSTO' +
        'R_ID, ST_SOB, VRSTA_STORITVE) as TIP_PK_ID,'
      
        '       min(DRZAVA_ID) over (partition by DATUM, OBRAT_ID, PROSTO' +
        'R_ID, ST_SOB, VRSTA_STORITVE) as DRZAVA_ID,'
      
        '       min(SKUPINA_ID) over (partition by DATUM, OBRAT_ID, PROST' +
        'OR_ID, ST_SOB, VRSTA_STORITVE) as PARTNER_ID,'
      
        '       min(POGODBA_ID) over (partition by DATUM, OBRAT_ID, PROST' +
        'OR_ID, ST_SOB, VRSTA_STORITVE) as POGODBA_ID,'
      
        '       min(STORITEV_ID) over (partition by DATUM, OBRAT_ID, PROS' +
        'TOR_ID, ST_SOB, VRSTA_STORITVE) as STORITEV_ID,'
      '       ST_SOB'
      'from ('
      '                          SELECT   OBRACUN.DATUM,'
      '                                   premestitev.obrat_id,'
      '                                   prijava.tip_gost_id,'
      '                                   prijava.tip_program_id, '
      '                                   prijava.tip_pk_id,'
      
        '                                   NVL (prijava.skupina_id, 0) A' +
        'S skupina_id,'
      '                                   gost.drzava_id,'
      #9#9#9#9#9#9#9#9'   DECODE (SIGN (  999000'
      
        '                                                 - premestitev.p' +
        'ogodba_id'
      '                                                ),'
      '                                           1, 999000,'
      
        '                                           premestitev.pogodba_i' +
        'd'
      '                                          ) AS pogodba_id,'
      '                                   premestitev.vrsta_storitve,'
      '                                   premestitev.storitev_id,'
      '                                   PREMESTITEV.PROSTOR_ID,'
      '                                   COUNT'
      
        '                                      (DISTINCT DECODE (  OBRACU' +
        'N.datum'
      
        '                                                        - prijav' +
        'a.dat_odh,'
      '                                                        0, NULL,'
      
        '                                                        premesti' +
        'tev.prostor_id'
      '                                                       )'
      '                                      ) AS st_sob,'
      
        '                                   0.0 AS kolicina, 0.0 AS stori' +
        'tve,'
      '                                   0.0 AS popust, 0.0 AS promet,'
      '                                   0.0 AS osnova, 0.0 AS davek'
      '                              FROM OBRACUN,'
      '                                   premestitev,'
      '                                   prijava,'
      '                                   gost'
      
        '                             WHERE prijava.gost_id = gost.gost_i' +
        'd(+)'
      
        '                               AND premestitev.prijava_id = prij' +
        'ava.prijava_id'
      
        '                               AND (   (    premestitev.status =' +
        ' '#39'N'#39
      '                                        AND (OBRACUN.datum'
      '                                                BETWEEN TRUNC'
      
        '                                                          (preme' +
        'stitev.dat_zac)'
      
        '                                                    AND premesti' +
        'tev.dat_kon'
      '                                                        - 1'
      '                                            )'
      '                                       )'
      
        '                                    OR (    premestitev.status =' +
        ' '#39'B'#39
      '                                        AND (OBRACUN.datum'
      '                                                BETWEEN   TRUNC'
      
        '                                                             (pr' +
        'emestitev.dat_zac'
      '                                                             )'
      '                                                        + 1'
      
        '                                                    AND premesti' +
        'tev.dat_kon'
      '                                            )'
      '                                       )'
      
        '                                    OR (    premestitev.status =' +
        ' '#39'A'#39
      '                                        AND (OBRACUN.datum'
      '                                                BETWEEN TRUNC'
      
        '                                                          (preme' +
        'stitev.dat_zac)'
      
        '                                                    AND premesti' +
        'tev.dat_kon'
      '                                            )'
      '                                       )'
      '                                   )'
      
        '                               AND PREMESTITEV.DAT_KON >= :DATUM' +
        'OD'
      
        '                               AND Trunc(PREMESTITEV.DAT_ZAC) <=' +
        ' :DATUMDO'
      '                               AND premestitev.prijavljen <> '#39'S'#39
      
        '                               AND premestitev.vrsta_prostora = ' +
        '0'
      
        '                               AND premestitev.vrsta_storitve = ' +
        '3'
      
        '                               and OBRACUN.OBRAT_ID = premestite' +
        'v.obrat_id'
      '                               and OBRACUN.DATUM >= :DATUMOD'
      '                               and OBRACUN.DATUM <= :DATUMDO'
      '                          GROUP BY OBRACUN.DATUM,'
      '                                   premestitev.obrat_id,'
      '                                   prijava.tip_gost_id,'
      '                                   prijava.tip_program_id, '
      '                                   prijava.tip_pk_id,'
      '                                   NVL (prijava.skupina_id, 0),'
      '                                   gost.drzava_id,'
      #9#9#9#9#9#9#9#9'   DECODE (SIGN (  999000'
      
        '                                                 - premestitev.p' +
        'ogodba_id'
      '                                                ),'
      '                                           1, 999000,'
      
        '                                           premestitev.pogodba_i' +
        'd'
      '                                          ),'
      '                                   premestitev.vrsta_storitve,'
      '                                   premestitev.storitev_id,'
      '                                   PREMESTITEV.PROSTOR_ID'
      '  )) P, PROSTOR, TIP_PROSTOR'
      '  where PROSTOR.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID'
      '    and PROSTOR.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA'
      '    and P.PROSTOR_ID = PROSTOR.PROSTOR_ID'
      '    and P.OBRAT_ID = PROSTOR.OBRAT_ID'
      '  group by P.DATUM, P.OBRAT_ID, TIP_PROSTOR.KATEGORIJA_ID, '
      '       P.VRSTA_STORITVE,'
      '       P.TIP_GOST_ID,'
      '       P.TIP_PROGRAM_ID,'
      '       P.TIP_PK_ID,'
      '       P.DRZAVA_ID,'
      '       P.PARTNER_ID,'
      '       P.POGODBA_ID,'
      '       P.STORITEV_ID'
      '  ) P'
      
        '  ,KATEGORIJA, STORITEV, TARIFA, VRSTA_STORITVE, STORITEV_KRITER' +
        'IJ, STR_MESTO, TIP_GOST, TIP_PROGRAM, TIP_PRODKANAL,'
      '     PARTNER, DRZAVA, VRSTA_CENIKA, POGODBA, REGIJA'
      'WHERE P.OBRAT_ID=STR_MESTO.STR_MESTO_ID and'
      '      STORITEV.TARIFA_ID = TARIFA.TARIFA_ID(+) and'
      '      P.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+) and'
      '      1 = VRSTA_STORITVE.VRSTA_STORITVE(+) and'
      '      P.STORITEV_ID = STORITEV.STORITEV_ID(+) and'
      '      NVL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1 and'
      
        '      (NVL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITERIJ.' +
        'OBRAT_ID=P.OBRAT_ID) and'
      
        '      STORITEV.KRITERIJ_ID_1 = STORITEV_KRITERIJ.KRITERIJ_ID(+) ' +
        'and'
      '      DRZAVA.REGIJA_ID = REGIJA.REGIJA_ID(+) and'
      '      P.KATEGORIJA_ID = KATEGORIJA.KATEGORIJA_ID(+) and'
      '      P.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+) and'
      '      P.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID(+) and'
      '      P.TIP_PK_ID = TIP_PRODKANAL.TIP_PK_ID(+) and'
      '      P.PARTNER_ID = PARTNER.PARTNER_ID(+) and'
      '      P.DRZAVA_ID = DRZAVA.DRZAVA_ID(+) and'
      '      P.POGODBA_ID = POGODBA.POGODBA_ID(+) and'
      '      P.POGODBA_ID = VRSTA_CENIKA.CENIK_ID(+) and'
      '      nvl(VRSTA_CENIKA.REC_ZDR,1) = 1'
      'GROUP BY'
      '       KATEGORIJA.NAZIV, KATEGORIJA.KATEGORIJA_ID,'
      '       P.OBRAT_ID, STR_MESTO.NAZIV,'
      
        '       decode(nvl(STORITEV_KRITERIJ.STR_MESTO_ID,0),0,P.OBRAT_ID' +
        ',STORITEV_KRITERIJ.STR_MESTO_ID),'
      '       STORITEV_KRITERIJ.KONTO_ID,'
      '       P.DATUM,'
      '       TIP_GOST.NAZIV, TIP_PROGRAM.NAZIV, TIP_PRODKANAL.NAZIV,'
      '       P.PARTNER_ID, PARTNER.NAZIV,'
      
        '       decode(P.DRZAVA_ID,1,'#39'Doma?i'#39','#39'Tuji'#39'), DRZAVA.OZNAKA, DRZ' +
        'AVA.NAZIV, REGIJA.NAZIV,'
      
        '       decode(SIGN(999000-P.POGODBA_ID),1,TO_CHAR(P.POGODBA_ID)|' +
        '|'#39'-'#39'||POGODBA.KON_OSEBA,VRSTA_CENIKA.NAZIV),'
      '       VRSTA_CENIKA.NAZIV,'
      '       STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV,'
      '       VRSTA_STORITVE.VRSTA_STORITVE, VRSTA_STORITVE.NAZIV,'
      
        '       P.STORITEV_ID, STORITEV.NAZIV, STORITEV_KRITERIJ.PROMET_D' +
        'A_NE,'
      '       TARIFA.DAVEK_PROC'
      ') A, STR_MESTO SM_I'
      'where A.STR_MESTO_ID = SM_I.STR_MESTO_ID(+)'
      'group by'
      
        '       KATEGORIJA, KATEGORIJA_ID, OBRAT_ID, STRMESTO, A.STR_MEST' +
        'O_ID, SM_I.NAZIV, KONTO,'
      '       DATUM, DAN, DAN_V_TEDNU, MESEC, LETO,'
      '       TIP_GOST, TIP_PROGRAM, PROD_KANAL,'
      '       PARTNER_ID, SKUPINA, GOSTI,'
      '       DRZ, DRZAVA, REGIJA,'
      '       POGODBA_ID, CENIK,'
      
        '       KRITERIJ_ID,KRITERIJ, VRSTA_STORITVE, VRSTA_STOR,  STORIT' +
        'EV_ID, STORITEV,'
      '       PROMET_DA_NE, DAVEK_PROC'
      'having sum(St_Nocitev) <> 0'
      '    or sum(St_sob) <> 0'
      '    OR sum(KOLICINA) <> 0'
      '    OR sum(ZNESEK) <> 0'
      '    OR sum(POPUST) <> 0')
    Params.Data = {
      0100080007444154554D4F4400090400BD290B00000107444154554D444F0009
      0400D3290B00000107444154554D4F4400090400BD290B00000107444154554D
      444F00090400D3290B00000107444154554D4F4400090400BD290B0000010744
      4154554D444F00090400D3290B00000107444154554D4F4400090400BD290B00
      000107444154554D444F00090400D3290B000001}
    ValidateWithMask = True
    Left = 313
    Top = 375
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
      
        'select KATEGORIJA, KATEGORIJA_ID, OBRAT_ID, STRMESTO, A.STR_MEST' +
        'O_ID, SM_I.NAZIV as STRMESTO_IZVOR, KONTO,'
      '       DATUM, DAN, DAN_V_TEDNU, MESEC, LETO,'
      '       TIP_GOST, TIP_PROGRAM, PROD_KANAL,'
      '       PARTNER_ID, SKUPINA, PLACNIK_ID, PLACNIK, GOSTI,'
      '       DRZ, DRZAVA, REGIJA,'
      '       POGODBA_ID, CENIK,'
      
        '       KRITERIJ_ID,KRITERIJ, VRSTA_STORITVE, VRSTA_STOR,  STORIT' +
        'EV_ID, STORITEV,'
      
        '       PROMET_DA_NE, DAVEK_PROC, ZAVEZANEC, ZAVEZANEC as TIP_PLA' +
        'CILA, OSEBJE, OSEBJE_PODROCJE,'
      '       St_Nocitev,'
      '       Cena,'
      '       Kolicina,'
      '       Storitve,'
      '       Popust,'
      '       Popust_N,'
      '       Promet,'
      '       Osnova,'
      '       Davek'
      'from ('
      'SELECT KATEGORIJA.NAZIV AS KATEGORIJA, KATEGORIJA.KATEGORIJA_ID,'
      '       PLACANE_STOR.OBRAT_ID, STR_MESTO.NAZIV as STRMESTO,'
      
        '       decode(nvl(STORITEV_KRITERIJ.STR_MESTO_ID,0),0,PLACANE_ST' +
        'OR.STR_MESTO_ID,STORITEV_KRITERIJ.STR_MESTO_ID) as STR_MESTO_ID,'
      '       STORITEV_KRITERIJ.KONTO_ID AS KONTO,'
      '       PLACANE_STOR.DATUM,'
      
        '       RPAD(SUBSTR(TO_CHAR(PLACANE_STOR.DATUM,'#39'D'#39'),1,1),1) as DA' +
        'N,'
      
        '       RPAD(SUBSTR(TO_CHAR(PLACANE_STOR.DATUM,'#39'Day'#39'),1,12),12) a' +
        's DAN_V_TEDNU,'
      
        '       RPAD(SUBSTR(TO_CHAR(PLACANE_STOR.DATUM,'#39'MM'#39')||'#39'-'#39'||TO_CHA' +
        'R(PLACANE_STOR.DATUM,'#39'MON'#39'),1,6),6) AS MESEC,'
      
        '       RPAD(SUBSTR(TO_CHAR(PLACANE_STOR.DATUM,'#39'YYYY'#39'),1,4),4) as' +
        ' LETO,'
      
        '       TIP_GOST.NAZIV AS TIP_GOST, TIP_PROGRAM.NAZIV AS TIP_PROG' +
        'RAM, TIP_PRODKANAL.NAZIV AS PROD_KANAL,'
      
        '       PARTNER.PARTNER_ID, PARTNER.NAZIV AS SKUPINA, P1.PARTNER_' +
        'ID AS PLACNIK_ID, P1.NAZIV AS PLACNIK,'
      
        '       decode(PLACANE_STOR.DRZAVA_ID,1,'#39'Domai'#39','#39'Tuji'#39') as GOSTI' +
        ','
      
        '       DRZAVA.OZNAKA AS DRZ, DRZAVA.NAZIV AS DRZAVA, REGIJA.NAZI' +
        'V AS REGIJA,'
      
        '       decode(SIGN(999000-PLACANE_STOR.POGODBA_ID),1,TO_CHAR(PLA' +
        'CANE_STOR.POGODBA_ID)||'#39'-'#39'||POGODBA.KON_OSEBA,VRSTA_CENIKA.NAZIV' +
        ') as POGODBA_ID,'
      '       VRSTA_CENIKA.NAZIV as CENIK,'
      
        '       STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV AS ' +
        'KRITERIJ,'
      
        '       PLACANE_STOR.VRSTA_STORITVE AS VRSTA_STORITVE, VRSTA_STOR' +
        'ITVE.NAZIV AS VRSTA_STOR,'
      
        '       PLACANE_STOR.STORITEV_ID, STORITEV.NAZIV AS STORITEV, STO' +
        'RITEV_KRITERIJ.PROMET_DA_NE,'
      '       PLACANE_STOR.DAVEK as DAVEK_PROC,'
      
        '       decode(PLACANE_STOR.GOT_NEGOT,0,'#39'DAVNI NEZAVEZANCI'#39','#39'DAV' +
        'NI ZAVEZANCI'#39') AS ZAVEZANEC, OSEBJE.NAZIV AS OSEBJE,'
      
        '       case PLACANE_STOR.NOSILEC_PODROCJE when 1 then '#39'Pogodba'#39' ' +
        'when 2 then '#39'Rezervacija'#39' when 3 then '#39'Prijava'#39' else '#39'Odjava'#39' en' +
        'd as OSEBJE_PODROCJE,'
      
        '       sum(decode(STORITEV.VRSTA_STORITVE,1,PLACANE_STOR.KOLICIN' +
        'A,0)) AS St_Nocitev,'
      '       1.0 as CENA,'
      '       sum(PLACANE_STOR.KOLICINA) as Kolicina,'
      '       sum(PLACANE_STOR.ZNESEK) as Storitve,'
      '       sum(PLACANE_STOR.POPUST) as Popust,'
      
        '       round(sum(PLACANE_STOR.POPUST) / ((100 + PLACANE_STOR.DAV' +
        'EK)/100),2) AS Popust_N,'
      
        '       sum(PLACANE_STOR.ZNESEK)-sum(PLACANE_STOR.POPUST) as Prom' +
        'et,'
      
        '       round((sum(PLACANE_STOR.ZNESEK)-sum(PLACANE_STOR.POPUST))' +
        ' / ((100 + PLACANE_STOR.DAVEK)/100),2) AS Osnova,'
      
        '       (sum(PLACANE_STOR.ZNESEK)-sum(PLACANE_STOR.POPUST) - roun' +
        'd((sum(PLACANE_STOR.ZNESEK)-sum(PLACANE_STOR.POPUST)) / ((100 + ' +
        'PLACANE_STOR.DAVEK)/100),2)) as davek'
      
        'FROM PLACANE_STOR, KATEGORIJA, STORITEV, VRSTA_STORITVE, STORITE' +
        'V_KRITERIJ, STR_MESTO,'
      '     TIP_GOST, TIP_PROGRAM, TIP_PRODKANAL,'
      '     PARTNER, PARTNER P1,DRZAVA, VRSTA_CENIKA, POGODBA,'
      '     REGIJA, OSEBJE'
      'WHERE PLACANE_STOR.OBRAT_ID=STR_MESTO.STR_MESTO_ID and'
      
        '      PLACANE_STOR.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+) a' +
        'nd'
      
        '      PLACANE_STOR.VRSTA_STORITVE = VRSTA_STORITVE.VRSTA_STORITV' +
        'E(+) and'
      '      PLACANE_STOR.STORITEV_ID = STORITEV.STORITEV_ID(+) and'
      '      NVL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1 and'
      
        '      (NVL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITERIJ.' +
        'OBRAT_ID=PLACANE_STOR.OBRAT_ID) and'
      
        '      STORITEV.KRITERIJ_ID_1 = STORITEV_KRITERIJ.KRITERIJ_ID(+) ' +
        'and'
      '      PLACANE_STOR.KATEGORIJA = KATEGORIJA.KATEGORIJA_ID(+) and'
      '      PLACANE_STOR.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+) and'
      
        '      PLACANE_STOR.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID(+' +
        ') and'
      '      PLACANE_STOR.TIP_PK_ID = TIP_PRODKANAL.TIP_PK_ID(+) and'
      '      PLACANE_STOR.SKUPINA_ID = PARTNER.PARTNER_ID(+) and'
      '      PLACANE_STOR.PARTNER_ID = P1.PARTNER_ID(+) and'
      '      PLACANE_STOR.DRZAVA_ID = DRZAVA.DRZAVA_ID(+) and'
      '      PLACANE_STOR.POGODBA_ID = POGODBA.POGODBA_ID(+) and'
      
        '      decode(SIGN(999000-PLACANE_STOR.POGODBA_ID),1,999000,PLACA' +
        'NE_STOR.POGODBA_ID) = VRSTA_CENIKA.CENIK_ID(+) and'
      '      DRZAVA.REGIJA_ID = REGIJA.REGIJA_ID(+) and'
      '      PLACANE_STOR.NOSILEC_ID = OSEBJE.OSEBA_ID(+) and'
      '      nvl(VRSTA_CENIKA.REC_ZDR,1) = 1 and'
      '      PLACANE_STOR.DATUM >= :DATUMOD and'
      '      PLACANE_STOR.DATUM <= :DATUMDO'
      'GROUP BY'
      '       KATEGORIJA.NAZIV, KATEGORIJA.KATEGORIJA_ID,'
      '       PLACANE_STOR.OBRAT_ID, STR_MESTO.NAZIV,'
      
        '       decode(nvl(STORITEV_KRITERIJ.STR_MESTO_ID,0),0,PLACANE_ST' +
        'OR.STR_MESTO_ID,STORITEV_KRITERIJ.STR_MESTO_ID),'
      '       STORITEV_KRITERIJ.KONTO_ID,'
      '       PLACANE_STOR.DATUM,'
      '       RPAD(SUBSTR(TO_CHAR(PLACANE_STOR.DATUM,'#39'D'#39'),1,1),1),'
      '       RPAD(SUBSTR(TO_CHAR(PLACANE_STOR.DATUM,'#39'Day'#39'),1,12),12),'
      
        '       RPAD(SUBSTR(TO_CHAR(PLACANE_STOR.DATUM,'#39'MM'#39')||'#39'-'#39'||TO_CHA' +
        'R(PLACANE_STOR.DATUM,'#39'MON'#39'),1,6),6),'
      '       RPAD(SUBSTR(TO_CHAR(PLACANE_STOR.DATUM,'#39'YYYY'#39'),1,4),4),'
      '       TIP_GOST.NAZIV, TIP_PROGRAM.NAZIV, TIP_PRODKANAL.NAZIV,'
      
        '       PARTNER.PARTNER_ID, PARTNER.NAZIV, P1.PARTNER_ID, P1.NAZI' +
        'V,'
      
        '       PLACANE_STOR.DRZAVA_ID, DRZAVA.OZNAKA, DRZAVA.NAZIV, REGI' +
        'JA.NAZIV,'
      
        '       decode(SIGN(999000-PLACANE_STOR.POGODBA_ID),1,TO_CHAR(PLA' +
        'CANE_STOR.POGODBA_ID)||'#39'-'#39'||POGODBA.KON_OSEBA,VRSTA_CENIKA.NAZIV' +
        '),'
      '       VRSTA_CENIKA.NAZIV,'
      '       STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV,'
      '       PLACANE_STOR.VRSTA_STORITVE, VRSTA_STORITVE.NAZIV,'
      
        '       PLACANE_STOR.STORITEV_ID, STORITEV.NAZIV, STORITEV_KRITER' +
        'IJ.PROMET_DA_NE,'
      
        '       PLACANE_STOR.DAVEK, decode(PLACANE_STOR.GOT_NEGOT,0,'#39'DAV' +
        'NI NEZAVEZANCI'#39','#39'DAVNI ZAVEZANCI'#39'),'
      '       OSEBJE.NAZIV,'
      
        '       case PLACANE_STOR.NOSILEC_PODROCJE when 1 then '#39'Pogodba'#39' ' +
        'when 2 then '#39'Rezervacija'#39' when 3 then '#39'Prijava'#39' else '#39'Odjava'#39' en' +
        'd'
      ') A, STR_MESTO SM_I'
      'where A.STR_MESTO_ID = SM_I.STR_MESTO_ID(+)')
    Params.Data = {
      0100020007444154554D4F4400090400BD290B00000107444154554D444F0009
      0400D3290B000001}
    ValidateWithMask = True
    Left = 304
    Top = 493
  end
  object sqlOsnovaKat: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT KATEGORIJA.NAZIV AS KATEGORIJA, KATEGORIJA.KATEGORIJA_ID,'
      '       SM.KATEGORIJA_ID as OBRAT_ID, SM.NAZIV as STRMESTO,'
      '       SINT_STORITVE.STR_MESTO_ID as STR_MESTO_ID,'
      '       SM_I.NAZIV as STRMESTO_IZVOR,'
      '       STORITEV_KRITERIJ.KONTO_ID AS KONTO,'
      '       SINT_STORITVE.DATUM,'
      
        '       RPAD(SUBSTR(TO_CHAR(SINT_STORITVE.DATUM,'#39'D'#39'),1,1),1) as D' +
        'AN,'
      
        '       RPAD(SUBSTR(TO_CHAR(SINT_STORITVE.DATUM,'#39'Day'#39'),1,12),12) ' +
        'as DAN_V_TEDNU,'
      
        '       RPAD(SUBSTR(TO_CHAR(SINT_STORITVE.DATUM,'#39'MM'#39')||'#39'-'#39'||TO_CH' +
        'AR(SINT_STORITVE.DATUM,'#39'MON'#39'),1,6),6) AS MESEC,'
      
        '       RPAD(SUBSTR(TO_CHAR(SINT_STORITVE.DATUM,'#39'YYYY'#39'),1,4),4) a' +
        's LETO,'
      
        '       TIP_GOST.NAZIV AS TIP_GOST, TIP_PROGRAM.NAZIV AS TIP_PROG' +
        'RAM, TIP_PRODKANAL.NAZIV AS PROD_KANAL,'
      
        '       PARTNER_ID, PARTNER.NAZIV AS SKUPINA, decode(SINT_STORITV' +
        'E.DOMACI_TUJ,0,'#39'Doma?i'#39','#39'Tuji'#39') as Gosti,'
      
        '       DRZAVA.OZNAKA AS DRZ, DRZAVA.NAZIV AS DRZAVA, REGIJA.NAZI' +
        'V AS REGIJA,'
      
        '       decode(SIGN(999000-SINT_STORITVE.POGODBA_ID),1,TO_CHAR(SI' +
        'NT_STORITVE.POGODBA_ID)||'#39'-'#39'||POGODBA.KON_OSEBA,VRSTA_CENIKA.NAZ' +
        'IV) as POGODBA_ID,'
      '       VRSTA_CENIKA.NAZIV as CENIK,'
      
        '       STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV AS ' +
        'KRITERIJ,'
      
        '       SINT_STORITVE.VRSTA_STORITVE AS VRSTA_STORITVE, VRSTA_STO' +
        'RITVE.NAZIV AS VRSTA_STOR,'
      
        '       SINT_STORITVE.STORITEV_ID, STORITEV.NAZIV AS STORITEV, ST' +
        'ORITEV_KRITERIJ.PROMET_DA_NE,'
      '       SINT_STORITVE.DAVEK_PROC,'
      
        '       sum(decode(STORITEV.VRSTA_STORITVE,1,SINT_STORITVE.KOLICI' +
        'NA,0)) AS St_Nocitev,'
      '       1.0 as CENA,'
      '       sum(SINT_STORITVE.KOLICINA) as Kolicina,'
      '       sum(SINT_STORITVE.ZNESEK) as Znesek,'
      '       0.0 as Popust,'
      '       0.0 AS Popust_N,'
      '       sum(SINT_STORITVE.ZNESEK) as Promet,'
      
        '       round(sum(SINT_STORITVE.ZNESEK) / ((100 + SINT_STORITVE.D' +
        'AVEK_PROC)/100),2) AS Osnova,'
      
        '       (sum(SINT_STORITVE.ZNESEK) - round(sum(SINT_STORITVE.ZNES' +
        'EK) / ((100 + SINT_STORITVE.DAVEK_PROC)/100),2)) as Davek'
      
        'FROM SINT_STORITVE, KATEGORIJA, STORITEV, VRSTA_STORITVE, STORIT' +
        'EV_KRITERIJ, KATEGORIJA SM, TIP_GOST, TIP_PROGRAM, TIP_PRODKANAL' +
        ','
      
        '     PARTNER, DRZAVA, VRSTA_CENIKA, POGODBA, REGIJA, STR_MESTO S' +
        'M_I'
      
        'WHERE SINT_STORITVE.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+) ' +
        'and'
      
        '      SINT_STORITVE.VRSTA_STORITVE = VRSTA_STORITVE.VRSTA_STORIT' +
        'VE(+) and'
      '      SINT_STORITVE.STORITEV_ID = STORITEV.STORITEV_ID(+) and'
      '      NVL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1 and'
      
        '      (NVL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITERIJ.' +
        'OBRAT_ID=SINT_STORITVE.OBRAT_ID) and'
      
        '      STORITEV.KRITERIJ_ID_1 = STORITEV_KRITERIJ.KRITERIJ_ID(+) ' +
        'and'
      '      DRZAVA.REGIJA_ID = REGIJA.REGIJA_ID(+) and'
      '      SINT_STORITVE.KATEGORIJA_ID = SM.KATEGORIJA_ID(+) and'
      '      SINT_STORITVE.STR_MESTO_ID = SM_I.STR_MESTO_ID(+) and'
      
        '      decode(STORITEV_KRITERIJ.STR_MESTO_ID,null,SINT_STORITVE.K' +
        'ATEGORIJA_ID,STORITEV_KRITERIJ.STR_MESTO_ID) = KATEGORIJA.KATEGO' +
        'RIJA_ID and'
      '      SINT_STORITVE.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+) and'
      
        '      SINT_STORITVE.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID(' +
        '+) and'
      '      SINT_STORITVE.TIP_PK_ID = TIP_PRODKANAL.TIP_PK_ID(+) and'
      '      SINT_STORITVE.SKUPINA_ID = PARTNER.PARTNER_ID(+) and'
      '      SINT_STORITVE.DRZAVA_ID = DRZAVA.DRZAVA_ID(+) and'
      '      SINT_STORITVE.POGODBA_ID = POGODBA.POGODBA_ID(+) and'
      
        '      decode(SIGN(999000-SINT_STORITVE.POGODBA_ID),1,999000,SINT' +
        '_STORITVE.POGODBA_ID) = VRSTA_CENIKA.CENIK_ID(+) and'
      '      nvl(VRSTA_CENIKA.REC_ZDR,1) = 1 and'
      '      SINT_STORITVE.DATUM >= :DATUMOD and'
      '      SINT_STORITVE.DATUM <= :DATUMDO'
      'GROUP BY'
      '       KATEGORIJA.NAZIV, KATEGORIJA.KATEGORIJA_ID,'
      '       SM.KATEGORIJA_ID, SM.NAZIV,'
      '       SINT_STORITVE.STR_MESTO_ID, SM_I.NAZIV,'
      '       SINT_STORITVE.OBRAT_ID,'
      '       STORITEV_KRITERIJ.STR_MESTO_ID,'
      '       STORITEV_KRITERIJ.KONTO_ID,'
      '       SINT_STORITVE.DATUM,'
      '       TIP_GOST.NAZIV, TIP_PROGRAM.NAZIV, TIP_PRODKANAL.NAZIV,'
      '       PARTNER_ID, PARTNER.NAZIV, SINT_STORITVE.DOMACI_TUJ,'
      '       DRZAVA.OZNAKA, DRZAVA.NAZIV, REGIJA.NAZIV,'
      
        '       decode(SIGN(999000-SINT_STORITVE.POGODBA_ID),1,TO_CHAR(SI' +
        'NT_STORITVE.POGODBA_ID)||'#39'-'#39'||POGODBA.KON_OSEBA,VRSTA_CENIKA.NAZ' +
        'IV),'
      '       VRSTA_CENIKA.NAZIV,'
      '       STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV,'
      '       SINT_STORITVE.VRSTA_STORITVE, VRSTA_STORITVE.NAZIV,'
      
        '       SINT_STORITVE.STORITEV_ID, STORITEV.NAZIV, STORITEV_KRITE' +
        'RIJ.PROMET_DA_NE,'
      '       SINT_STORITVE.DAVEK_PROC'
      '')
    Params.Data = {
      0100020007444154554D4F4400090400BD290B00000107444154554D444F0009
      0400D3290B000001}
    ValidateWithMask = True
    Left = 422
    Top = 377
  end
  object sqlOsnovaPKat: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select KATEGORIJA, KATEGORIJA_ID, OBRAT_ID, STRMESTO, A.STR_MEST' +
        'O_ID, SM_I.NAZIV as STRMESTO_IZVOR, KONTO,'
      '       DATUM, DAN, DAN_V_TEDNU, MESEC, LETO,'
      '       TIP_GOST, TIP_PROGRAM, PROD_KANAL,'
      '       PARTNER_ID, SKUPINA, PLACNIK_ID, PLACNIK, GOSTI,'
      '       DRZ, DRZAVA, REGIJA,'
      '       POGODBA_ID, CENIK,'
      
        '       KRITERIJ_ID,KRITERIJ, VRSTA_STORITVE, VRSTA_STOR,  STORIT' +
        'EV_ID, STORITEV,'
      
        '       PROMET_DA_NE, DAVEK_PROC, ZAVEZANEC, ZAVEZANEC as TIP_PLA' +
        'CILA, OSEBJE, OSEBJE_PODROCJE,'
      '       St_Nocitev,'
      '       Cena,'
      '       Kolicina,'
      '       Storitve,'
      '       Popust,'
      '       Popust_N,'
      '       Promet,'
      '       Osnova,'
      '       Davek'
      'from ('
      
        'SELECT KATEGORIJA.NAZIV AS KATEGORIJA, KATEGORIJA.KATEGORIJA_ID,' +
        ' SM.KATEGORIJA_ID as OBRAT_ID, SM.NAZIV as STRMESTO,'
      
        '       decode(nvl(STORITEV_KRITERIJ.STR_MESTO_ID,0),0,PLACANE_ST' +
        'OR.STR_MESTO_ID,STORITEV_KRITERIJ.STR_MESTO_ID) as STR_MESTO_ID,'
      '       STORITEV_KRITERIJ.KONTO_ID AS KONTO,'
      '       PLACANE_STOR.DATUM,'
      
        '       RPAD(SUBSTR(TO_CHAR(PLACANE_STOR.DATUM,'#39'D'#39'),1,1),1) as DA' +
        'N,'
      
        '       RPAD(SUBSTR(TO_CHAR(PLACANE_STOR.DATUM,'#39'Day'#39'),1,12),12) a' +
        's DAN_V_TEDNU,'
      
        '       RPAD(SUBSTR(TO_CHAR(PLACANE_STOR.DATUM,'#39'MM'#39')||'#39'-'#39'||TO_CHA' +
        'R(PLACANE_STOR.DATUM,'#39'MON'#39'),1,6),6) AS MESEC,'
      
        '       RPAD(SUBSTR(TO_CHAR(PLACANE_STOR.DATUM,'#39'YYYY'#39'),1,4),4) as' +
        ' LETO,'
      
        '       TIP_GOST.NAZIV AS TIP_GOST, TIP_PROGRAM.NAZIV AS TIP_PROG' +
        'RAM, TIP_PRODKANAL.NAZIV AS PROD_KANAL,'
      
        '       PARTNER.PARTNER_ID, PARTNER.NAZIV AS SKUPINA, P1.PARTNER_' +
        'ID AS PLACNIK_ID, P1.NAZIV AS PLACNIK,'
      
        '       decode(PLACANE_STOR.DRZAVA_ID,1,'#39'Domai'#39','#39'Tuji'#39') as GOSTI' +
        ','
      
        '       DRZAVA.OZNAKA AS DRZ, DRZAVA.NAZIV AS DRZAVA, REGIJA.NAZI' +
        'V AS REGIJA,'
      
        '       decode(SIGN(999000-PLACANE_STOR.POGODBA_ID),1,TO_CHAR(PLA' +
        'CANE_STOR.POGODBA_ID)||'#39'-'#39'||POGODBA.KON_OSEBA,VRSTA_CENIKA.NAZIV' +
        ') as POGODBA_ID,'
      '       VRSTA_CENIKA.NAZIV as CENIK,'
      
        '       STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV AS ' +
        'KRITERIJ,'
      
        '       PLACANE_STOR.VRSTA_STORITVE AS VRSTA_STORITVE, VRSTA_STOR' +
        'ITVE.NAZIV AS VRSTA_STOR,'
      
        '       PLACANE_STOR.STORITEV_ID, STORITEV.NAZIV AS STORITEV, STO' +
        'RITEV_KRITERIJ.PROMET_DA_NE,'
      '       PLACANE_STOR.DAVEK as DAVEK_PROC,'
      
        '       decode(PLACANE_STOR.GOT_NEGOT,0,'#39'DAVNI NEZAVEZANCI'#39','#39'DAV' +
        'NI ZAVEZANCI'#39') AS ZAVEZANEC, OSEBJE.NAZIV AS OSEBJE,'
      
        '       case PLACANE_STOR.NOSILEC_PODROCJE when 1 then '#39'Pogodba'#39' ' +
        'when 2 then '#39'Rezervacija'#39' when 3 then '#39'Prijava'#39' else '#39'Odjava'#39' en' +
        'd as OSEBJE_PODROCJE,'
      
        '       sum(decode(STORITEV.VRSTA_STORITVE,1,PLACANE_STOR.KOLICIN' +
        'A,0)) AS St_Nocitev,'
      '       1.0 as CENA,'
      '       sum(PLACANE_STOR.KOLICINA) as Kolicina,'
      '       sum(PLACANE_STOR.ZNESEK) as Storitve,'
      '       sum(PLACANE_STOR.POPUST) as Popust,'
      
        '       round(sum(PLACANE_STOR.POPUST) / ((100 + PLACANE_STOR.DAV' +
        'EK)/100),2) AS Popust_N,'
      
        '       sum(PLACANE_STOR.ZNESEK)-sum(PLACANE_STOR.POPUST) as Prom' +
        'et,'
      
        '       round((sum(PLACANE_STOR.ZNESEK)-sum(PLACANE_STOR.POPUST))' +
        ' / ((100 + PLACANE_STOR.DAVEK)/100),2) AS Osnova,'
      
        '       (sum(PLACANE_STOR.ZNESEK)-sum(PLACANE_STOR.POPUST) - roun' +
        'd((sum(PLACANE_STOR.ZNESEK)-sum(PLACANE_STOR.POPUST)) / ((100 + ' +
        'PLACANE_STOR.DAVEK)/100),2)) as davek'
      
        'FROM PLACANE_STOR, KATEGORIJA, STORITEV, VRSTA_STORITVE, STORITE' +
        'V_KRITERIJ, KATEGORIJA SM, TIP_GOST, TIP_PROGRAM, TIP_PRODKANAL,'
      '     PARTNER, PARTNER P1,DRZAVA, VRSTA_CENIKA, POGODBA,'
      '     REGIJA, OSEBJE'
      
        'WHERE PLACANE_STOR.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+) a' +
        'nd'
      
        '      PLACANE_STOR.VRSTA_STORITVE = VRSTA_STORITVE.VRSTA_STORITV' +
        'E(+) and'
      '      PLACANE_STOR.STORITEV_ID = STORITEV.STORITEV_ID(+) and'
      '      NVL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1 and'
      
        '      (NVL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITERIJ.' +
        'OBRAT_ID=PLACANE_STOR.OBRAT_ID) and'
      
        '      STORITEV.KRITERIJ_ID_1 = STORITEV_KRITERIJ.KRITERIJ_ID(+) ' +
        'and'
      '      PLACANE_STOR.KATEGORIJA = SM.KATEGORIJA_ID and'
      
        '      decode(STORITEV_KRITERIJ.STR_MESTO_ID,null,PLACANE_STOR.KA' +
        'TEGORIJA,STORITEV_KRITERIJ.STR_MESTO_ID) = KATEGORIJA.KATEGORIJA' +
        '_ID and'
      '      PLACANE_STOR.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+) and'
      
        '      PLACANE_STOR.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID(+' +
        ') and'
      '      PLACANE_STOR.TIP_PK_ID = TIP_PRODKANAL.TIP_PK_ID(+) and'
      '      PLACANE_STOR.SKUPINA_ID = PARTNER.PARTNER_ID(+) and'
      '      PLACANE_STOR.PARTNER_ID = P1.PARTNER_ID(+) and'
      '      PLACANE_STOR.DRZAVA_ID = DRZAVA.DRZAVA_ID(+) and'
      '      PLACANE_STOR.POGODBA_ID = POGODBA.POGODBA_ID(+) and'
      
        '      decode(SIGN(999000-PLACANE_STOR.POGODBA_ID),1,999000,PLACA' +
        'NE_STOR.POGODBA_ID) = VRSTA_CENIKA.CENIK_ID(+) and'
      '      DRZAVA.REGIJA_ID = REGIJA.REGIJA_ID(+) and'
      '      PLACANE_STOR.NOSILEC_ID = OSEBJE.OSEBA_ID(+) and'
      '      nvl(VRSTA_CENIKA.REC_ZDR,1) = 1 and'
      '      PLACANE_STOR.DATUM >= :DATUMOD and'
      '      PLACANE_STOR.DATUM <= :DATUMDO'
      'GROUP BY'
      
        '       KATEGORIJA.NAZIV, KATEGORIJA.KATEGORIJA_ID, SM.KATEGORIJA' +
        '_ID, SM.NAZIV,'
      
        '       decode(nvl(STORITEV_KRITERIJ.STR_MESTO_ID,0),0,PLACANE_ST' +
        'OR.STR_MESTO_ID,STORITEV_KRITERIJ.STR_MESTO_ID),'
      '       STORITEV_KRITERIJ.KONTO_ID,'
      '       PLACANE_STOR.DATUM,'
      '       RPAD(SUBSTR(TO_CHAR(PLACANE_STOR.DATUM,'#39'D'#39'),1,1),1),'
      '       RPAD(SUBSTR(TO_CHAR(PLACANE_STOR.DATUM,'#39'Day'#39'),1,12),12),'
      
        '       RPAD(SUBSTR(TO_CHAR(PLACANE_STOR.DATUM,'#39'MM'#39')||'#39'-'#39'||TO_CHA' +
        'R(PLACANE_STOR.DATUM,'#39'MON'#39'),1,6),6),'
      '       RPAD(SUBSTR(TO_CHAR(PLACANE_STOR.DATUM,'#39'YYYY'#39'),1,4),4),'
      '       TIP_GOST.NAZIV, TIP_PROGRAM.NAZIV, TIP_PRODKANAL.NAZIV,'
      
        '       PARTNER.PARTNER_ID, PARTNER.NAZIV, P1.PARTNER_ID, P1.NAZI' +
        'V,'
      
        '       PLACANE_STOR.DRZAVA_ID, DRZAVA.OZNAKA, DRZAVA.NAZIV, REGI' +
        'JA.NAZIV,'
      
        '       decode(SIGN(999000-PLACANE_STOR.POGODBA_ID),1,TO_CHAR(PLA' +
        'CANE_STOR.POGODBA_ID)||'#39'-'#39'||POGODBA.KON_OSEBA,VRSTA_CENIKA.NAZIV' +
        '),'
      '       VRSTA_CENIKA.NAZIV,'
      '       STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV,'
      '       PLACANE_STOR.VRSTA_STORITVE, VRSTA_STORITVE.NAZIV,'
      
        '       PLACANE_STOR.STORITEV_ID, STORITEV.NAZIV, STORITEV_KRITER' +
        'IJ.PROMET_DA_NE,'
      
        '       PLACANE_STOR.DAVEK, decode(PLACANE_STOR.GOT_NEGOT,0,'#39'DAV' +
        'NI NEZAVEZANCI'#39','#39'DAVNI ZAVEZANCI'#39'), OSEBJE.NAZIV,'
      
        '       case PLACANE_STOR.NOSILEC_PODROCJE when 1 then '#39'Pogodba'#39' ' +
        'when 2 then '#39'Rezervacija'#39' when 3 then '#39'Prijava'#39' else '#39'Odjava'#39' en' +
        'd'
      ') A, STR_MESTO SM_I'
      'where A.STR_MESTO_ID = SM_I.STR_MESTO_ID(+)')
    Params.Data = {
      0100020007444154554D4F4400090400BD290B00000107444154554D444F0009
      0400D3290B000001}
    ValidateWithMask = True
    Left = 440
    Top = 485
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
    Left = 335
    Top = 239
  end
  object sqlOsnova_MS: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'SELECT KATEGORIJA, KATEGORIJA_ID, OBRAT_ID, STRMESTO, A.STR_MEST' +
        'O_ID, SM_I.NAZIV as STRMESTO_IZVOR, KONTO,'
      '       DATUM, DAN, DAN_V_TEDNU, MESEC, LETO,'
      '       TIP_GOST, TIP_PROGRAM, PROD_KANAL,'
      '       PARTNER_ID, SKUPINA, GOSTI,'
      '       DRZ, DRZAVA, REGIJA,'
      '       POGODBA_ID, CENIK,'
      
        '       KRITERIJ_ID,KRITERIJ, VRSTA_STORITVE, VRSTA_STOR,  STORIT' +
        'EV_ID, STORITEV,'
      '       PROMET_DA_NE, DAVEK_PROC,'
      '       sum(St_Nocitev) AS St_Nocitev,'
      '       0.0 AS St_sob,'
      '       1.0 as Cena,'
      '       sum(KOLICINA) as Kolicina,'
      '       sum(ZNESEK) as Znesek,'
      '       sum(POPUST) as Popust,'
      
        '       round(sum(POPUST) / ((100 + DAVEK_PROC)/100),2) AS Popust' +
        '_N,'
      '       sum(ZNESEK)-sum(POPUST) as Promet,'
      
        '       round((sum(ZNESEK)-sum(POPUST)) / ((100 + DAVEK_PROC)/100' +
        '),2) AS Osnova,'
      
        '       (sum(ZNESEK)-sum(POPUST)) - round((sum(ZNESEK)-sum(POPUST' +
        ')) / ((100 + DAVEK_PROC)/100),2) as Davek'
      'from ('
      'SELECT KATEGORIJA.NAZIV AS KATEGORIJA, KATEGORIJA.KATEGORIJA_ID,'
      '       SINT_STORITVE.OBRAT_ID, STR_MESTO.NAZIV as STRMESTO,'
      
        '       CASE ISNULL(STORITEV_KRITERIJ.STR_MESTO_ID,0) WHEN 0 THEN' +
        ' SINT_STORITVE.STR_MESTO_ID ELSE STORITEV_KRITERIJ.STR_MESTO_ID ' +
        'END  as STR_MESTO_ID,'
      '       STORITEV_KRITERIJ.KONTO_ID AS KONTO,'
      '       SINT_STORITVE.DATUM,'
      
        '       SUBSTRING(CAST(DATEPART(DW,SINT_STORITVE.DATUM) AS VARCHA' +
        'R),1,1) as DAN,'
      
        '       SUBSTRING(DATENAME(DW,SINT_STORITVE.DATUM),1,12) as DAN_V' +
        '_TEDNU,'
      
        '       SUBSTRING(RIGHT('#39'0'#39'+LTRIM(STR(DATEPART(MM,SINT_STORITVE.D' +
        'ATUM))),2)+'#39'-'#39'+DATENAME(month,SINT_STORITVE.DATUM),1,6) AS MESEC' +
        ','
      
        '       SUBSTRING(CAST(DATEPART(YYYY,SINT_STORITVE.DATUM) AS VARC' +
        'HAR),1,4) as LETO,'
      
        '       TIP_GOST.NAZIV AS TIP_GOST, TIP_PROGRAM.NAZIV AS TIP_PROG' +
        'RAM, TIP_PRODKANAL.NAZIV AS PROD_KANAL,'
      
        '       PARTNER_ID, PARTNER.NAZIV AS SKUPINA, CASE SINT_STORITVE.' +
        'DOMACI_TUJ WHEN 0  THEN '#39'Doma?i'#39'  ELSE '#39'Tuji'#39' END  as GOSTI,'
      
        '       DRZAVA.OZNAKA AS DRZ, DRZAVA.NAZIV AS DRZAVA, REGIJA.NAZI' +
        'V AS REGIJA,'
      
        '       CASE WHEN 999000>SINT_STORITVE.POGODBA_ID THEN CONVERT(VA' +
        'RCHAR(40),SINT_STORITVE.POGODBA_ID) ELSE VRSTA_CENIKA.NAZIV END ' +
        'as POGODBA_ID,'
      '       VRSTA_CENIKA.NAZIV as CENIK,'
      
        '       STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV AS ' +
        'KRITERIJ,'
      
        '       SINT_STORITVE.VRSTA_STORITVE AS VRSTA_STORITVE, VRSTA_STO' +
        'RITVE.NAZIV AS VRSTA_STOR,'
      
        '       SINT_STORITVE.STORITEV_ID, STORITEV.NAZIV AS STORITEV, ST' +
        'ORITEV_KRITERIJ.PROMET_DA_NE,'
      '       SINT_STORITVE.DAVEK_PROC,'
      
        '       sum(CASE STORITEV.VRSTA_STORITVE WHEN 1 THEN SINT_STORITV' +
        'E.KOLICINA ELSE 0 END ) AS St_Nocitev,'
      '       1.0 as Cena,'
      '       sum(SINT_STORITVE.KOLICINA) as Kolicina,'
      '       sum(SINT_STORITVE.ZNESEK) as Znesek,'
      '       0.0 as Popust,'
      '       sum(SINT_STORITVE.ZNESEK) as Promet,'
      
        '       ROUND(sum(SINT_STORITVE.ZNESEK) / ((100 + SINT_STORITVE.D' +
        'AVEK_PROC)/100),2)  AS Osnova,'
      
        '       (sum(SINT_STORITVE.ZNESEK) - ROUND(sum(SINT_STORITVE.ZNES' +
        'EK) / ((100 + SINT_STORITVE.DAVEK_PROC)/100),2)) as Davek'
      
        'FROM STR_MESTO, SINT_STORITVE LEFT OUTER JOIN STORITEV ON SINT_S' +
        'TORITVE.STORITEV_ID = STORITEV.STORITEV_ID'
      
        #9#9#9#9#9#9'       AND SINT_STORITVE.VRSTA_STORITVE = STORITEV.VRSTA_S' +
        'TORITVE'
      
        #9#9#9'      LEFT OUTER JOIN VRSTA_STORITVE ON SINT_STORITVE.VRSTA_S' +
        'TORITVE = VRSTA_STORITVE.VRSTA_STORITVE'
      
        #9#9#9'      LEFT OUTER JOIN STORITEV_KRITERIJ ON STORITEV.KRITERIJ_' +
        'ID_1 = STORITEV_KRITERIJ.KRITERIJ_ID'
      
        #9#9#9'      LEFT OUTER JOIN KATEGORIJA ON SINT_STORITVE.KATEGORIJA_' +
        'ID = KATEGORIJA.KATEGORIJA_ID'
      
        #9#9#9'      LEFT OUTER JOIN TIP_GOST ON SINT_STORITVE.TIP_GOST_ID =' +
        ' TIP_GOST.TIP_GOST_ID'
      
        #9#9#9'      LEFT OUTER JOIN TIP_PROGRAM ON SINT_STORITVE.TIP_PROGRA' +
        'M_ID = TIP_PROGRAM.TIP_PROGRAM_ID'
      
        #9#9#9'      LEFT OUTER JOIN TIP_PRODKANAL ON SINT_STORITVE.TIP_PK_I' +
        'D = TIP_PRODKANAL.TIP_PK_ID'
      
        #9#9#9'      LEFT OUTER JOIN PARTNER ON SINT_STORITVE.SKUPINA_ID = P' +
        'ARTNER.PARTNER_ID'
      
        ' '#9#9#9'      LEFT OUTER JOIN DRZAVA ON SINT_STORITVE.DRZAVA_ID = DR' +
        'ZAVA.DRZAVA_ID'
      
        '                              LEFT OUTER JOIN VRSTA_CENIKA ON ca' +
        'se when 999000>SINT_STORITVE.POGODBA_ID then 999000 else SINT_ST' +
        'ORITVE.POGODBA_ID end = VRSTA_CENIKA.CENIK_ID AND VRSTA_CENIKA.R' +
        'EC_ZDR = 1'
      
        #9#9#9'      LEFT OUTER JOIN REGIJA ON DRZAVA.REGIJA_ID = REGIJA.REG' +
        'IJA_ID'
      'WHERE SINT_STORITVE.OBRAT_ID=STR_MESTO.STR_MESTO_ID and'
      '      ISNULL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1 and'
      
        '      (ISNULL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITER' +
        'IJ.OBRAT_ID=SINT_STORITVE.OBRAT_ID) and'
      '      SINT_STORITVE.DATUM >= :DATUMOD and'
      '      SINT_STORITVE.DATUM <= :DATUMDO'
      'GROUP BY'
      '       KATEGORIJA.NAZIV, KATEGORIJA.KATEGORIJA_ID,'
      '       SINT_STORITVE.OBRAT_ID, STR_MESTO.NAZIV,'
      
        '       CASE ISNULL(STORITEV_KRITERIJ.STR_MESTO_ID,0) WHEN 0 THEN' +
        ' SINT_STORITVE.STR_MESTO_ID ELSE STORITEV_KRITERIJ.STR_MESTO_ID ' +
        'END,'
      '       STORITEV_KRITERIJ.KONTO_ID,'
      '       SINT_STORITVE.DATUM,'
      '       TIP_GOST.NAZIV, TIP_PROGRAM.NAZIV, TIP_PRODKANAL.NAZIV,'
      
        '       PARTNER_ID, PARTNER.NAZIV, CASE SINT_STORITVE.DOMACI_TUJ ' +
        'WHEN 0  THEN '#39'Doma?i'#39'  ELSE '#39'Tuji'#39' END,'
      '       DRZAVA.OZNAKA, DRZAVA.NAZIV, REGIJA.NAZIV,'
      
        '       CASE WHEN 999000>SINT_STORITVE.POGODBA_ID THEN CONVERT(VA' +
        'RCHAR(40),SINT_STORITVE.POGODBA_ID) ELSE VRSTA_CENIKA.NAZIV END,'
      '       VRSTA_CENIKA.NAZIV,'
      '       STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV,'
      '       SINT_STORITVE.VRSTA_STORITVE, VRSTA_STORITVE.NAZIV,'
      
        '       SINT_STORITVE.STORITEV_ID, STORITEV.NAZIV, STORITEV_KRITE' +
        'RIJ.PROMET_DA_NE,'
      '       SINT_STORITVE.DAVEK_PROC'
      'union all'
      
        'SELECT KATEGORIJA.NAZIV AS KATEGORIJA, KATEGORIJA.KATEGORIJA_ID,' +
        ' '
      '       PLACANE_STOR.OBRAT_ID, STR_MESTO.NAZIV as STRMESTO,'
      
        '       CASE ISNULL(STORITEV_KRITERIJ.STR_MESTO_ID,0) WHEN 0 THEN' +
        ' PLACANE_STOR.STR_MESTO_ID ELSE STORITEV_KRITERIJ.STR_MESTO_ID E' +
        'ND as STR_MESTO_ID,'
      '       STORITEV_KRITERIJ.KONTO_ID AS KONTO,'
      '       PLACANE_STOR.DATUM,'
      
        '       SUBSTRING(CAST(DATEPART(DW,PLACANE_STOR.DATUM) AS VARCHAR' +
        '),1,1) as DAN,'
      
        '       SUBSTRING(LEFT(DATENAME(DW,PLACANE_STOR.DATUM)+'#39'         ' +
        '   '#39',12),1,12) as DAN_V_TEDNU,'
      
        '       SUBSTRING(RIGHT('#39'0'#39'+LTRIM(STR(DATEPART(MM,PLACANE_STOR.DA' +
        'TUM))),2)+'#39'-'#39'+DATENAME(month,PLACANE_STOR.DATUM),1,6) AS MESEC,'
      
        '       SUBSTRING(CAST(DATEPART(YYYY,PLACANE_STOR.DATUM) AS VARCH' +
        'AR),1,4) as LETO,'
      
        '       TIP_GOST.NAZIV AS TIP_GOST, TIP_PROGRAM.NAZIV AS TIP_PROG' +
        'RAM, TIP_PRODKANAL.NAZIV AS PROD_KANAL,'
      '       PARTNER.PARTNER_ID, PARTNER.NAZIV AS SKUPINA, '
      
        '       CASE PLACANE_STOR.DRZAVA_ID WHEN 1 THEN '#39'Doma?i'#39' ELSE '#39'Tu' +
        'ji'#39' END  as GOSTI,'
      
        '       DRZAVA.OZNAKA AS DRZ, DRZAVA.NAZIV AS DRZAVA, REGIJA.NAZI' +
        'V AS REGIJA, '
      
        '       CASE WHEN 999000>PLACANE_STOR.POGODBA_ID THEN CONVERT(VAR' +
        'CHAR(40),PLACANE_STOR.POGODBA_ID) ELSE VRSTA_CENIKA.NAZIV END as' +
        ' POGODBA_ID,'
      '       VRSTA_CENIKA.NAZIV as CENIK,'
      
        '       STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV AS ' +
        'KRITERIJ, '
      
        '       PLACANE_STOR.VRSTA_STORITVE, VRSTA_STORITVE.NAZIV AS VRST' +
        'A_STOR,'
      
        '       PLACANE_STOR.STORITEV_ID, STORITEV.NAZIV AS STORITEV, STO' +
        'RITEV_KRITERIJ.PROMET_DA_NE, '
      '       PLACANE_STOR.DAVEK AS DAVEK_PROC,'
      '       0.0 AS St_Nocitev,'
      '       1.0 as CENA,'
      '       0.0 as Kolicina,'
      '       0.0 as Storitve,'
      '       sum(PLACANE_STOR.POPUST) as Popust,'
      '       0.0 as Promet,'
      '       0.0 AS Osnova,'
      '       0.0 as davek'
      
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
      
        '                            LEFT OUTER JOIN TIP_PRODKANAL ON PLA' +
        'CANE_STOR.TIP_PK_ID = TIP_PRODKANAL.TIP_PK_ID'
      
        #9#9#9'    LEFT OUTER JOIN DRZAVA ON PLACANE_STOR.DRZAVA_ID = DRZAVA' +
        '.DRZAVA_ID'
      
        '                            LEFT OUTER JOIN VRSTA_CENIKA ON case' +
        ' when 999000>PLACANE_STOR.POGODBA_ID then 999000 else PLACANE_ST' +
        'OR.POGODBA_ID end = VRSTA_CENIKA.CENIK_ID AND VRSTA_CENIKA.REC_Z' +
        'DR = 1'
      
        #9#9#9'    LEFT OUTER JOIN PARTNER ON PLACANE_STOR.SKUPINA_ID = PART' +
        'NER.PARTNER_ID'
      
        #9#9#9'    LEFT OUTER JOIN REGIJA ON DRZAVA.REGIJA_ID = REGIJA.REGIJ' +
        'A_ID'
      'WHERE PLACANE_STOR.OBRAT_ID=STR_MESTO.STR_MESTO_ID and'
      '      ISNULL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1 and'
      
        '      (ISNULL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITER' +
        'IJ.OBRAT_ID=PLACANE_STOR.OBRAT_ID) and'
      '      PLACANE_STOR.DATUM >= :DATUMOD and'
      '      PLACANE_STOR.DATUM <= :DATUMDO'
      'GROUP BY'
      '      KATEGORIJA.NAZIV, KATEGORIJA.KATEGORIJA_ID, '
      '      PLACANE_STOR.OBRAT_ID, STR_MESTO.NAZIV,'
      
        '      CASE ISNULL(STORITEV_KRITERIJ.STR_MESTO_ID,0) WHEN 0 THEN ' +
        'PLACANE_STOR.STR_MESTO_ID ELSE STORITEV_KRITERIJ.STR_MESTO_ID EN' +
        'D,'
      '      STORITEV_KRITERIJ.KONTO_ID,'
      '      PLACANE_STOR.DATUM, '
      
        '      SUBSTRING(CAST(DATEPART(DW,PLACANE_STOR.DATUM) AS VARCHAR)' +
        ',1,1),'
      
        '      SUBSTRING(LEFT(DATENAME(DW,PLACANE_STOR.DATUM)+'#39'          ' +
        '  '#39',12),1,12),'
      
        '      SUBSTRING(RIGHT('#39'0'#39'+LTRIM(STR(DATEPART(MM,PLACANE_STOR.DAT' +
        'UM))),2)+'#39'-'#39'+DATENAME(month,PLACANE_STOR.DATUM),1,6),'
      
        '      SUBSTRING(CAST(DATEPART(YYYY,PLACANE_STOR.DATUM) AS VARCHA' +
        'R),1,4),'
      '      TIP_GOST.NAZIV, TIP_PROGRAM.NAZIV, TIP_PRODKANAL.NAZIV,'
      '      PARTNER.PARTNER_ID, PARTNER.NAZIV,'
      
        '      CASE PLACANE_STOR.DRZAVA_ID WHEN 1 THEN '#39'Doma?i'#39' ELSE '#39'Tuj' +
        'i'#39' END,'
      '      DRZAVA.OZNAKA, DRZAVA.NAZIV, REGIJA.NAZIV, '
      
        '      CASE WHEN 999000>PLACANE_STOR.POGODBA_ID THEN CONVERT(VARC' +
        'HAR(40),PLACANE_STOR.POGODBA_ID) ELSE VRSTA_CENIKA.NAZIV END,'
      '      VRSTA_CENIKA.NAZIV,'
      '      STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV, '
      '      PLACANE_STOR.VRSTA_STORITVE, VRSTA_STORITVE.NAZIV,'
      
        '      PLACANE_STOR.STORITEV_ID, STORITEV.NAZIV, STORITEV_KRITERI' +
        'J.PROMET_DA_NE, '
      '      PLACANE_STOR.DAVEK'
      
        ') A LEFT OUTER JOIN STR_MESTO SM_I on A.STR_MESTO_ID = SM_I.STR_' +
        'MESTO_ID'
      'group by'
      
        '       KATEGORIJA, KATEGORIJA_ID, OBRAT_ID, STRMESTO, A.STR_MEST' +
        'O_ID, SM_I.NAZIV, KONTO,'
      '       DATUM, DAN, DAN_V_TEDNU, MESEC, LETO,'
      '       TIP_GOST, TIP_PROGRAM, PROD_KANAL,'
      '       PARTNER_ID, SKUPINA, GOSTI,'
      '       DRZ, DRZAVA, REGIJA,'
      '       POGODBA_ID, CENIK,'
      
        '       KRITERIJ_ID,KRITERIJ, VRSTA_STORITVE, VRSTA_STOR,  STORIT' +
        'EV_ID, STORITEV,'
      '       PROMET_DA_NE, DAVEK_PROC'
      'having sum(St_Nocitev) <> 0'
      '    OR sum(KOLICINA) <> 0'
      '    OR sum(ZNESEK) <> 0'
      '    OR sum(POPUST) <> 0'
      ''
      '')
    Params.Data = {
      0100040007444154554D4F440000000007444154554D444F0000000007444154
      554D4F440000000007444154554D444F00000000}
    ValidateWithMask = True
    Left = 324
    Top = 167
  end
  object sqlOsnovaP_MS: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select KATEGORIJA, KATEGORIJA_ID, OBRAT_ID, STRMESTO, A.STR_MEST' +
        'O_ID, SM_I.NAZIV as STRMESTO_IZVOR, KONTO,'
      '       DATUM, DAN, DAN_V_TEDNU, MESEC, LETO,'
      '       TIP_GOST, TIP_PROGRAM, PROD_KANAL,'
      '       PARTNER_ID, SKUPINA, PLACNIK_ID, PLACNIK, GOSTI,'
      '       DRZ, DRZAVA, REGIJA,'
      '       POGODBA_ID, CENIK,'
      
        '       KRITERIJ_ID,KRITERIJ, VRSTA_STORITVE, VRSTA_STOR,  STORIT' +
        'EV_ID, STORITEV,'
      
        '       PROMET_DA_NE, DAVEK_PROC, ZAVEZANEC, ZAVEZANEC as TIP_PLA' +
        'CILA,'
      '       OSEBJE, OSEBJE_PODROCJE,'
      '       St_Nocitev,'
      '       Cena,'
      '       Kolicina,'
      '       Storitve,'
      '       Popust,'
      '       Popust_N,'
      '       Promet,'
      '       Osnova,'
      '       Davek'
      'from ('
      
        'SELECT KATEGORIJA.NAZIV AS KATEGORIJA, KATEGORIJA.KATEGORIJA_ID,' +
        ' PLACANE_STOR.OBRAT_ID, STR_MESTO.NAZIV as STRMESTO,'
      '       PLACANE_STOR.DATUM,'
      
        '       SUBSTRING(CAST(DATEPART(DW,PLACANE_STOR.DATUM) AS VARCHAR' +
        '),1,1) as DAN,'
      
        '       SUBSTRING(LEFT(DATENAME(DW,PLACANE_STOR.DATUM)+'#39'         ' +
        '   '#39',12),1,12) as DAN_V_TEDNU,'
      
        '       SUBSTRING(RIGHT('#39'0'#39'+LTRIM(STR(DATEPART(MM,PLACANE_STOR.DA' +
        'TUM))),2)+'#39'-'#39'+DATENAME(month,PLACANE_STOR.DATUM),1,6) AS MESEC,'
      
        '       SUBSTRING(CAST(DATEPART(YYYY,PLACANE_STOR.DATUM) AS VARCH' +
        'AR),1,4) as LETO,'
      
        '       STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV AS ' +
        'KRITERIJ,'
      '       STORITEV_KRITERIJ.KONTO_ID AS KONTO,'
      
        '       PLACANE_STOR.VRSTA_STORITVE, VRSTA_STORITVE.NAZIV AS VRST' +
        'A_STOR,'
      
        '       TIP_GOST.NAZIV AS TIP_GOST, TIP_PROGRAM.NAZIV AS TIP_PROG' +
        'RAM, TIP_PRODKANAL.NAZIV AS PROD_KANAL,'
      '       PARTNER.PARTNER_ID, P1.PARTNER_ID AS PLACNIK_ID,'
      '       PARTNER.NAZIV AS SKUPINA, P1.NAZIV AS PLACNIK,'
      '       DRZAVA.OZNAKA AS DRZ, DRZAVA.NAZIV AS DRZAVA,'
      
        '       CASE ISNULL(STORITEV_KRITERIJ.STR_MESTO_ID,0) WHEN 0 THEN' +
        ' PLACANE_STOR.STR_MESTO_ID ELSE STORITEV_KRITERIJ.STR_MESTO_ID E' +
        'ND  as STR_MESTO_ID,'
      
        '       CASE WHEN 999000>PLACANE_STOR.POGODBA_ID THEN CONVERT(VAR' +
        'CHAR(40),PLACANE_STOR.POGODBA_ID) ELSE VRSTA_CENIKA.NAZIV END as' +
        ' POGODBA_ID,'
      '       VRSTA_CENIKA.NAZIV as CENIK,'
      
        '       PLACANE_STOR.STORITEV_ID, STORITEV.NAZIV AS STORITEV, STO' +
        'RITEV_KRITERIJ.PROMET_DA_NE,'
      '       REGIJA.NAZIV AS REGIJA, OSEBJE.NAZIV AS OSEBJE,'
      
        '       case PLACANE_STOR.NOSILEC_PODROCJE when 1 then '#39'Pogodba'#39' ' +
        'when 2 then '#39'Rezervacija'#39' when 3 then '#39'Prijava'#39' else '#39'Odjava'#39' en' +
        'd as OSEBJE_PODROCJE,'
      
        '       case PLACANE_STOR.DRZAVA_ID when 1 then '#39'Domai'#39' else '#39'Tu' +
        'ji'#39' end as GOSTI,'
      
        '       case PLACANE_STOR.GOT_NEGOT when 0 then '#39'DAVNI NEZAVEZAN' +
        'CI'#39' else '#39'DAVNI ZAVEZANCI'#39' end AS ZAVEZANEC,'
      
        '       sum(CASE STORITEV.VRSTA_STORITVE WHEN 1  THEN PLACANE_STO' +
        'R.KOLICINA  ELSE 0 END ) AS St_Nocitev,'
      '       PLACANE_STOR.DAVEK AS DAVEK_PROC,'
      '       1.1 as CENA,'
      '       sum(PLACANE_STOR.KOLICINA) as Kolicina,'
      '       sum(PLACANE_STOR.ZNESEK) as Storitve,'
      '       sum(PLACANE_STOR.POPUST) as Popust,'
      
        '       round(sum(PLACANE_STOR.POPUST) / ((100 + PLACANE_STOR.DAV' +
        'EK)/100),2) AS Popust_N,'
      
        '       sum(PLACANE_STOR.ZNESEK)-sum(PLACANE_STOR.POPUST) as Prom' +
        'et,'
      
        '       round((sum(PLACANE_STOR.ZNESEK)-sum(PLACANE_STOR.POPUST))' +
        ' / ((100 + PLACANE_STOR.DAVEK)/100),2) AS Osnova,'
      
        '       (sum(PLACANE_STOR.ZNESEK)-sum(PLACANE_STOR.POPUST) - roun' +
        'd((sum(PLACANE_STOR.ZNESEK)-sum(PLACANE_STOR.POPUST)) / ((100 + ' +
        'PLACANE_STOR.DAVEK)/100),2)) as davek'
      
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
      
        '                            LEFT OUTER JOIN TIP_PRODKANAL ON PLA' +
        'CANE_STOR.TIP_PK_ID = TIP_PRODKANAL.TIP_PK_ID'
      
        #9#9#9'    LEFT OUTER JOIN DRZAVA ON PLACANE_STOR.DRZAVA_ID = DRZAVA' +
        '.DRZAVA_ID'
      
        '                            LEFT OUTER JOIN VRSTA_CENIKA ON case' +
        ' when 999000>PLACANE_STOR.POGODBA_ID then 999000 else PLACANE_ST' +
        'OR.POGODBA_ID end = VRSTA_CENIKA.CENIK_ID AND VRSTA_CENIKA.REC_Z' +
        'DR = 1'
      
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
      '      PLACANE_STOR.DATUM >= :DATUMOD and'
      '      PLACANE_STOR.DATUM <= :DATUMDO'
      'GROUP BY'
      
        '      PLACANE_STOR.OBRAT_ID,STR_MESTO.NAZIV,KATEGORIJA.NAZIV,KAT' +
        'EGORIJA.KATEGORIJA_ID,'
      '      STORITEV_KRITERIJ.KONTO_ID,'
      
        '      CASE ISNULL(STORITEV_KRITERIJ.STR_MESTO_ID,0) WHEN 0 THEN ' +
        'PLACANE_STOR.STR_MESTO_ID ELSE STORITEV_KRITERIJ.STR_MESTO_ID EN' +
        'D,'
      '      STORITEV_KRITERIJ.KRITERIJ_ID,PLACANE_STOR.DATUM,'
      
        '      SUBSTRING(CAST(DATEPART(DW,PLACANE_STOR.DATUM) AS VARCHAR)' +
        ',1,1),'
      
        '      SUBSTRING(LEFT(DATENAME(DW,PLACANE_STOR.DATUM)+'#39'          ' +
        '  '#39',12),1,12),'
      
        '      SUBSTRING(RIGHT('#39'0'#39'+LTRIM(STR(DATEPART(MM,PLACANE_STOR.DAT' +
        'UM))),2)+'#39'-'#39'+DATENAME(month,PLACANE_STOR.DATUM),1,6),'
      
        '      SUBSTRING(CAST(DATEPART(YYYY,PLACANE_STOR.DATUM) AS VARCHA' +
        'R),1,4),'
      '      REGIJA.NAZIV,OSEBJE.NAZIV,'
      
        '      CASE WHEN 999000>PLACANE_STOR.POGODBA_ID THEN CONVERT(VARC' +
        'HAR(40),PLACANE_STOR.POGODBA_ID) ELSE VRSTA_CENIKA.NAZIV END,'
      '      VRSTA_CENIKA.NAZIV,'
      
        '      STORITEV_KRITERIJ.NAZIV,VRSTA_STORITVE.NAZIV,STORITEV_KRIT' +
        'ERIJ.PROMET_DA_NE,PLACANE_STOR.STORITEV_ID,'
      
        '      PLACANE_STOR.DAVEK,TIP_GOST.NAZIV,TIP_PROGRAM.NAZIV,TIP_PR' +
        'ODKANAL.NAZIV,'
      
        '      case PLACANE_STOR.NOSILEC_PODROCJE when 1 then '#39'Pogodba'#39' w' +
        'hen 2 then '#39'Rezervacija'#39' when 3 then '#39'Prijava'#39' else '#39'Odjava'#39' end' +
        ','
      
        '      case PLACANE_STOR.DRZAVA_ID when 1 then '#39'Domai'#39' else '#39'Tuj' +
        'i'#39' end,'
      
        '      case PLACANE_STOR.GOT_NEGOT when 0 then '#39'DAVNI NEZAVEZANC' +
        'I'#39' else '#39'DAVNI ZAVEZANCI'#39' end,'
      '      PARTNER.PARTNER_ID,P1.PARTNER_ID,'
      
        '      PARTNER.NAZIV,P1.NAZIV,DRZAVA.OZNAKA,DRZAVA.NAZIV,STORITEV' +
        '.NAZIV,PLACANE_STOR.VRSTA_STORITVE'
      
        ') A LEFT OUTER JOIN STR_MESTO SM_I on A.STR_MESTO_ID = SM_I.STR_' +
        'MESTO_ID'
      '')
    Params.Data = {0100020007444154554D4F440000000007444154554D444F00000000}
    ValidateWithMask = True
    Left = 434
    Top = 165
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
      
        #9'   CASE PLACANE_STOR.GOT_NEGOT WHEN 0 THEN '#39'DAVNI NEZAVEZANCI'#39 +
        ' ELSE '#39'DAVNI ZAVEZANCI'#39' END AS TIP_PLACILA,'
      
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
      
        '       round(sum(PLACANE_STOR.POPUST) / ((100 + PLACANE_STOR.DAV' +
        'EK)/100),2) AS Popust_N,'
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
    Left = 442
    Top = 239
  end
  object sqlOsnovaPP: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select KATEGORIJA, KATEGORIJA_ID, OBRAT_ID, STRMESTO, A.STR_MEST' +
        'O_ID, SM_I.NAZIV as STRMESTO_IZVOR, KONTO,'
      '       DATUM, DAN, DAN_V_TEDNU, MESEC, LETO,'
      '       TIP_GOST, TIP_PROGRAM, PROD_KANAL,'
      '       PARTNER_ID, SKUPINA, PLACNIK_ID, PLACNIK, GOSTI,'
      '       DRZ, DRZAVA, REGIJA,'
      '       POGODBA_ID, CENIK,'
      
        '       KRITERIJ_ID,KRITERIJ, VRSTA_STORITVE, VRSTA_STOR,  STORIT' +
        'EV_ID, STORITEV,'
      
        '       PROMET_DA_NE, DAVEK_PROC, ZAVEZANEC, TIP_PLACILA, OSEBJE,' +
        ' OSEBJE_PODROCJE,'
      '       St_Nocitev,'
      '       Cena,'
      '       Kolicina,'
      '       Storitve,'
      '       Popust,'
      '       Popust_N,'
      '       Promet,'
      '       Osnova,'
      '       Davek'
      'from ('
      'SELECT KATEGORIJA.NAZIV AS KATEGORIJA, KATEGORIJA.KATEGORIJA_ID,'
      '       PLACANE_STOR.OBRAT_ID, STR_MESTO.NAZIV as STRMESTO,'
      
        '       decode(nvl(STORITEV_KRITERIJ.STR_MESTO_ID,0),0,PLACANE_ST' +
        'OR.STR_MESTO_ID,STORITEV_KRITERIJ.STR_MESTO_ID) as STR_MESTO_ID,'
      '       STORITEV_KRITERIJ.KONTO_ID AS KONTO,'
      '       PLACANE_STOR.DATUM,'
      
        '       RPAD(SUBSTR(TO_CHAR(PLACANE_STOR.DATUM,'#39'D'#39'),1,1),1) as DA' +
        'N,'
      
        '       RPAD(SUBSTR(TO_CHAR(PLACANE_STOR.DATUM,'#39'Day'#39'),1,12),12) a' +
        's DAN_V_TEDNU,'
      
        '       RPAD(SUBSTR(TO_CHAR(PLACANE_STOR.DATUM,'#39'MM'#39')||'#39'-'#39'||TO_CHA' +
        'R(PLACANE_STOR.DATUM,'#39'MON'#39'),1,6),6) AS MESEC,'
      
        '       RPAD(SUBSTR(TO_CHAR(PLACANE_STOR.DATUM,'#39'YYYY'#39'),1,4),4) as' +
        ' LETO,'
      
        '       TIP_GOST.NAZIV AS TIP_GOST, TIP_PROGRAM.NAZIV AS TIP_PROG' +
        'RAM, TIP_PRODKANAL.NAZIV AS PROD_KANAL,'
      
        '       PARTNER.PARTNER_ID, PARTNER.NAZIV AS SKUPINA, P1.PARTNER_' +
        'ID AS PLACNIK_ID, P1.NAZIV AS PLACNIK,'
      
        '       decode(PLACANE_STOR.DRZAVA_ID,1,'#39'Domai'#39','#39'Tuji'#39') as GOSTI' +
        ','
      
        '       DRZAVA.OZNAKA AS DRZ, DRZAVA.NAZIV AS DRZAVA, REGIJA.NAZI' +
        'V AS REGIJA,'
      
        '       decode(SIGN(999000-PLACANE_STOR.POGODBA_ID),1,TO_CHAR(PLA' +
        'CANE_STOR.POGODBA_ID)||'#39'-'#39'||POGODBA.KON_OSEBA,VRSTA_CENIKA.NAZIV' +
        ') as POGODBA_ID,'
      '       VRSTA_CENIKA.NAZIV as CENIK,'
      
        '       STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV AS ' +
        'KRITERIJ,'
      
        '       PLACANE_STOR.VRSTA_STORITVE AS VRSTA_STORITVE, VRSTA_STOR' +
        'ITVE.NAZIV AS VRSTA_STOR,'
      
        '       PLACANE_STOR.STORITEV_ID, STORITEV.NAZIV AS STORITEV, STO' +
        'RITEV_KRITERIJ.PROMET_DA_NE,'
      '       PLACANE_STOR.DAVEK as DAVEK_PROC,'
      
        '       decode(PLACILO.ZAVEZANEC,0,'#39'DAVNI NEZAVEZANCI'#39','#39'DAVNI Z' +
        'AVEZANCI'#39') AS ZAVEZANEC,'
      '       PLACILO.TIP_PLACILO as TIP_PLACILA,'
      '       OSEBJE.NAZIV AS OSEBJE,'
      
        '       case PLACANE_STOR.NOSILEC_PODROCJE when 1 then '#39'Pogodba'#39' ' +
        'when 2 then '#39'Rezervacija'#39' when 3 then '#39'Prijava'#39' else '#39'Odjava'#39' en' +
        'd as OSEBJE_PODROCJE,'
      
        '       sum(decode(STORITEV.VRSTA_STORITVE,1,PLACANE_STOR.KOLICIN' +
        'A,0)) AS St_Nocitev,'
      '       1.0 as CENA,'
      '       sum(PLACANE_STOR.KOLICINA) as Kolicina,'
      '       sum(PLACANE_STOR.ZNESEK) as Storitve,'
      '       sum(PLACANE_STOR.POPUST) as Popust,'
      
        '       round(sum(PLACANE_STOR.POPUST) / ((100 + PLACANE_STOR.DAV' +
        'EK)/100),2) AS Popust_N,'
      
        '       sum(PLACANE_STOR.ZNESEK)-sum(PLACANE_STOR.POPUST) as Prom' +
        'et,'
      
        '       round((sum(PLACANE_STOR.ZNESEK)-sum(PLACANE_STOR.POPUST))' +
        ' / ((100 + PLACANE_STOR.DAVEK)/100),2) AS Osnova,'
      
        '       (sum(PLACANE_STOR.ZNESEK)-sum(PLACANE_STOR.POPUST) - roun' +
        'd((sum(PLACANE_STOR.ZNESEK)-sum(PLACANE_STOR.POPUST)) / ((100 + ' +
        'PLACANE_STOR.DAVEK)/100),2)) as davek'
      
        'FROM PLACANE_STOR, KATEGORIJA, STORITEV, VRSTA_STORITVE, STORITE' +
        'V_KRITERIJ, STR_MESTO, TIP_GOST, TIP_PROGRAM, TIP_PRODKANAL,'
      '     PARTNER, PARTNER P1,DRZAVA, VRSTA_CENIKA, POGODBA, PLACILO,'
      '     REGIJA, OSEBJE'
      'WHERE PLACANE_STOR.OBRAT_ID=STR_MESTO.STR_MESTO_ID and'
      
        '      PLACANE_STOR.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+) a' +
        'nd'
      
        '      PLACANE_STOR.VRSTA_STORITVE = VRSTA_STORITVE.VRSTA_STORITV' +
        'E(+) and'
      '      PLACANE_STOR.STORITEV_ID = STORITEV.STORITEV_ID(+) and'
      '      NVL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1 and'
      
        '      (NVL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITERIJ.' +
        'OBRAT_ID=PLACANE_STOR.OBRAT_ID) and'
      
        '      STORITEV.KRITERIJ_ID_1 = STORITEV_KRITERIJ.KRITERIJ_ID(+) ' +
        'and'
      '      PLACANE_STOR.KATEGORIJA = KATEGORIJA.KATEGORIJA_ID(+) and'
      '      PLACANE_STOR.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+) and'
      
        '      PLACANE_STOR.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID(+' +
        ') and'
      '      PLACANE_STOR.TIP_PK_ID = TIP_PRODKANAL.TIP_PK_ID(+) and'
      '      PLACANE_STOR.SKUPINA_ID = PARTNER.PARTNER_ID(+) and'
      '      PLACANE_STOR.PARTNER_ID = P1.PARTNER_ID(+) and'
      '      PLACANE_STOR.DRZAVA_ID = DRZAVA.DRZAVA_ID(+) and'
      '      PLACANE_STOR.POGODBA_ID = POGODBA.POGODBA_ID(+) and'
      
        '      decode(SIGN(999000-PLACANE_STOR.POGODBA_ID),1,999000,PLACA' +
        'NE_STOR.POGODBA_ID) = VRSTA_CENIKA.CENIK_ID(+) and'
      '      PLACANE_STOR.GOT_NEGOT = PLACILO.TIP_PLACILO_ID(+) and'
      '      DRZAVA.REGIJA_ID = REGIJA.REGIJA_ID(+) and'
      '      PLACANE_STOR.NOSILEC_ID = OSEBJE.OSEBA_ID(+) and'
      '      nvl(VRSTA_CENIKA.REC_ZDR,1) = 1 and'
      '      PLACANE_STOR.DATUM >= :DATUMOD and'
      '      PLACANE_STOR.DATUM <= :DATUMDO'
      'GROUP BY'
      '       KATEGORIJA.NAZIV, KATEGORIJA.KATEGORIJA_ID,'
      '       PLACANE_STOR.OBRAT_ID, STR_MESTO.NAZIV,'
      
        '       decode(nvl(STORITEV_KRITERIJ.STR_MESTO_ID,0),0,PLACANE_ST' +
        'OR.STR_MESTO_ID,STORITEV_KRITERIJ.STR_MESTO_ID),'
      '       STORITEV_KRITERIJ.KONTO_ID,'
      '       PLACANE_STOR.DATUM,'
      '       RPAD(SUBSTR(TO_CHAR(PLACANE_STOR.DATUM,'#39'D'#39'),1,1),1),'
      '       RPAD(SUBSTR(TO_CHAR(PLACANE_STOR.DATUM,'#39'Day'#39'),1,12),12),'
      
        '       RPAD(SUBSTR(TO_CHAR(PLACANE_STOR.DATUM,'#39'MM'#39')||'#39'-'#39'||TO_CHA' +
        'R(PLACANE_STOR.DATUM,'#39'MON'#39'),1,6),6),'
      '       RPAD(SUBSTR(TO_CHAR(PLACANE_STOR.DATUM,'#39'YYYY'#39'),1,4),4),'
      '       TIP_GOST.NAZIV, TIP_PROGRAM.NAZIV, TIP_PRODKANAL.NAZIV,'
      
        '       PARTNER.PARTNER_ID, PARTNER.NAZIV, P1.PARTNER_ID, P1.NAZI' +
        'V,'
      
        '       PLACANE_STOR.DRZAVA_ID, DRZAVA.OZNAKA, DRZAVA.NAZIV, REGI' +
        'JA.NAZIV,'
      
        '       decode(SIGN(999000-PLACANE_STOR.POGODBA_ID),1,TO_CHAR(PLA' +
        'CANE_STOR.POGODBA_ID)||'#39'-'#39'||POGODBA.KON_OSEBA,VRSTA_CENIKA.NAZIV' +
        '),'
      '       VRSTA_CENIKA.NAZIV,'
      '       STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV,'
      '       PLACANE_STOR.VRSTA_STORITVE, VRSTA_STORITVE.NAZIV,'
      
        '       PLACANE_STOR.STORITEV_ID, STORITEV.NAZIV, STORITEV_KRITER' +
        'IJ.PROMET_DA_NE,'
      
        '       PLACANE_STOR.DAVEK, decode(PLACILO.ZAVEZANEC,0,'#39'DAVNI NE' +
        'ZAVEZANCI'#39','#39'DAVNI ZAVEZANCI'#39'), PLACILO.TIP_PLACILO, OSEBJE.NAZI' +
        'V,'
      
        '       case PLACANE_STOR.NOSILEC_PODROCJE when 1 then '#39'Pogodba'#39' ' +
        'when 2 then '#39'Rezervacija'#39' when 3 then '#39'Prijava'#39' else '#39'Odjava'#39' en' +
        'd'
      ') A, STR_MESTO SM_I'
      'where A.STR_MESTO_ID = SM_I.STR_MESTO_ID(+)')
    Params.Data = {
      0100020007444154554D4F4400090400BD290B00000107444154554D444F0009
      0400D3290B000001}
    ValidateWithMask = True
    Left = 308
    Top = 549
  end
  object sqlOsnovaPPKat: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select KATEGORIJA, KATEGORIJA_ID, OBRAT_ID, STRMESTO, A.STR_MEST' +
        'O_ID, SM_I.NAZIV as STRMESTO_IZVOR, KONTO,'
      '       DATUM, DAN, DAN_V_TEDNU, MESEC, LETO,'
      '       TIP_GOST, TIP_PROGRAM, PROD_KANAL,'
      '       PARTNER_ID, SKUPINA, PLACNIK_ID, PLACNIK, GOSTI,'
      '       DRZ, DRZAVA, REGIJA,'
      '       POGODBA_ID, CENIK,'
      
        '       KRITERIJ_ID,KRITERIJ, VRSTA_STORITVE, VRSTA_STOR,  STORIT' +
        'EV_ID, STORITEV,'
      
        '       PROMET_DA_NE, DAVEK_PROC, ZAVEZANEC, TIP_PLACILA, OSEBJE,' +
        ' OSEBJE_PODROCJE,'
      '       St_Nocitev,'
      '       Cena,'
      '       Kolicina,'
      '       Storitve,'
      '       Popust,'
      '       Popust_N,'
      '       Promet,'
      '       Osnova,'
      '       Davek'
      'from ('
      
        'SELECT KATEGORIJA.NAZIV AS KATEGORIJA, KATEGORIJA.KATEGORIJA_ID,' +
        ' SM.KATEGORIJA_ID as OBRAT_ID, SM.NAZIV as STRMESTO,'
      
        '       decode(nvl(STORITEV_KRITERIJ.STR_MESTO_ID,0),0,PLACANE_ST' +
        'OR.STR_MESTO_ID,STORITEV_KRITERIJ.STR_MESTO_ID) as STR_MESTO_ID,'
      '       STORITEV_KRITERIJ.KONTO_ID AS KONTO,'
      '       PLACANE_STOR.DATUM,'
      
        '       RPAD(SUBSTR(TO_CHAR(PLACANE_STOR.DATUM,'#39'D'#39'),1,1),1) as DA' +
        'N,'
      
        '       RPAD(SUBSTR(TO_CHAR(PLACANE_STOR.DATUM,'#39'Day'#39'),1,12),12) a' +
        's DAN_V_TEDNU,'
      
        '       RPAD(SUBSTR(TO_CHAR(PLACANE_STOR.DATUM,'#39'MM'#39')||'#39'-'#39'||TO_CHA' +
        'R(PLACANE_STOR.DATUM,'#39'MON'#39'),1,6),6) AS MESEC,'
      
        '       RPAD(SUBSTR(TO_CHAR(PLACANE_STOR.DATUM,'#39'YYYY'#39'),1,4),4) as' +
        ' LETO,'
      
        '       TIP_GOST.NAZIV AS TIP_GOST, TIP_PROGRAM.NAZIV AS TIP_PROG' +
        'RAM, TIP_PRODKANAL.NAZIV AS PROD_KANAL,'
      
        '       PARTNER.PARTNER_ID, PARTNER.NAZIV AS SKUPINA, P1.PARTNER_' +
        'ID AS PLACNIK_ID, P1.NAZIV AS PLACNIK,'
      
        '       decode(PLACANE_STOR.DRZAVA_ID,1,'#39'Domai'#39','#39'Tuji'#39') as GOSTI' +
        ','
      
        '       DRZAVA.OZNAKA AS DRZ, DRZAVA.NAZIV AS DRZAVA, REGIJA.NAZI' +
        'V AS REGIJA,'
      
        '       decode(SIGN(999000-PLACANE_STOR.POGODBA_ID),1,TO_CHAR(PLA' +
        'CANE_STOR.POGODBA_ID)||'#39'-'#39'||POGODBA.KON_OSEBA,VRSTA_CENIKA.NAZIV' +
        ') as POGODBA_ID,'
      '       VRSTA_CENIKA.NAZIV as CENIK,'
      
        '       STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV AS ' +
        'KRITERIJ,'
      
        '       PLACANE_STOR.VRSTA_STORITVE AS VRSTA_STORITVE, VRSTA_STOR' +
        'ITVE.NAZIV AS VRSTA_STOR,'
      
        '       PLACANE_STOR.STORITEV_ID, STORITEV.NAZIV AS STORITEV, STO' +
        'RITEV_KRITERIJ.PROMET_DA_NE,'
      '       PLACANE_STOR.DAVEK as DAVEK_PROC,'
      
        '       decode(PLACILO.ZAVEZANEC,0,'#39'DAVNI NEZAVEZANCI'#39','#39'DAVNI Z' +
        'AVEZANCI'#39') AS ZAVEZANEC,'
      '       PLACILO.TIP_PLACILO as TIP_PLACILA,'
      '       OSEBJE.NAZIV AS OSEBJE,'
      
        '       case PLACANE_STOR.NOSILEC_PODROCJE when 1 then '#39'Pogodba'#39' ' +
        'when 2 then '#39'Rezervacija'#39' when 3 then '#39'Prijava'#39' else '#39'Odjava'#39' en' +
        'd as OSEBJE_PODROCJE,'
      
        '       sum(decode(STORITEV.VRSTA_STORITVE,1,PLACANE_STOR.KOLICIN' +
        'A,0)) AS St_Nocitev,'
      '       1.0 as CENA,'
      '       sum(PLACANE_STOR.KOLICINA) as Kolicina,'
      '       sum(PLACANE_STOR.ZNESEK) as Storitve,'
      '       sum(PLACANE_STOR.POPUST) as Popust,'
      
        '       round(sum(PLACANE_STOR.POPUST) / ((100 + PLACANE_STOR.DAV' +
        'EK)/100),2) AS Popust_N,'
      
        '       sum(PLACANE_STOR.ZNESEK)-sum(PLACANE_STOR.POPUST) as Prom' +
        'et,'
      
        '       round((sum(PLACANE_STOR.ZNESEK)-sum(PLACANE_STOR.POPUST))' +
        ' / ((100 + PLACANE_STOR.DAVEK)/100),2) AS Osnova,'
      
        '       (sum(PLACANE_STOR.ZNESEK)-sum(PLACANE_STOR.POPUST) - roun' +
        'd((sum(PLACANE_STOR.ZNESEK)-sum(PLACANE_STOR.POPUST)) / ((100 + ' +
        'PLACANE_STOR.DAVEK)/100),2)) as davek'
      
        'FROM PLACANE_STOR, KATEGORIJA, STORITEV, VRSTA_STORITVE, STORITE' +
        'V_KRITERIJ, KATEGORIJA SM, TIP_GOST, TIP_PROGRAM, TIP_PRODKANAL,'
      '     PARTNER, PARTNER P1,DRZAVA, VRSTA_CENIKA, POGODBA, PLACILO,'
      '     REGIJA, OSEBJE'
      
        'WHERE PLACANE_STOR.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+) a' +
        'nd'
      
        '      PLACANE_STOR.VRSTA_STORITVE = VRSTA_STORITVE.VRSTA_STORITV' +
        'E(+) and'
      '      PLACANE_STOR.STORITEV_ID = STORITEV.STORITEV_ID(+) and'
      '      NVL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1 and'
      
        '      (NVL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITERIJ.' +
        'OBRAT_ID=PLACANE_STOR.OBRAT_ID) and'
      
        '      STORITEV.KRITERIJ_ID_1 = STORITEV_KRITERIJ.KRITERIJ_ID(+) ' +
        'and'
      '      PLACANE_STOR.KATEGORIJA = SM.KATEGORIJA_ID and'
      
        '      decode(STORITEV_KRITERIJ.STR_MESTO_ID,null,PLACANE_STOR.KA' +
        'TEGORIJA,STORITEV_KRITERIJ.STR_MESTO_ID) = KATEGORIJA.KATEGORIJA' +
        '_ID and'
      '      PLACANE_STOR.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+) and'
      
        '      PLACANE_STOR.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID(+' +
        ') and'
      '      PLACANE_STOR.TIP_PK_ID = TIP_PRODKANAL.TIP_PK_ID(+) and'
      '      PLACANE_STOR.SKUPINA_ID = PARTNER.PARTNER_ID(+) and'
      '      PLACANE_STOR.PARTNER_ID = P1.PARTNER_ID(+) and'
      '      PLACANE_STOR.DRZAVA_ID = DRZAVA.DRZAVA_ID(+) and'
      '      PLACANE_STOR.POGODBA_ID = POGODBA.POGODBA_ID(+) and'
      
        '      decode(SIGN(999000-PLACANE_STOR.POGODBA_ID),1,999000,PLACA' +
        'NE_STOR.POGODBA_ID) = VRSTA_CENIKA.CENIK_ID(+) and'
      '      PLACANE_STOR.GOT_NEGOT = PLACILO.TIP_PLACILO_ID(+) and'
      '      DRZAVA.REGIJA_ID = REGIJA.REGIJA_ID(+) and'
      '      PLACANE_STOR.NOSILEC_ID = OSEBJE.OSEBA_ID(+) and'
      '      nvl(VRSTA_CENIKA.REC_ZDR,1) = 1 and'
      '      PLACANE_STOR.DATUM >= :DATUMOD and'
      '      PLACANE_STOR.DATUM <= :DATUMDO'
      'GROUP BY'
      
        '       KATEGORIJA.NAZIV, KATEGORIJA.KATEGORIJA_ID, SM.KATEGORIJA' +
        '_ID, SM.NAZIV,'
      
        '       decode(nvl(STORITEV_KRITERIJ.STR_MESTO_ID,0),0,PLACANE_ST' +
        'OR.STR_MESTO_ID,STORITEV_KRITERIJ.STR_MESTO_ID),'
      '       STORITEV_KRITERIJ.KONTO_ID,'
      '       PLACANE_STOR.DATUM,'
      '       RPAD(SUBSTR(TO_CHAR(PLACANE_STOR.DATUM,'#39'D'#39'),1,1),1),'
      '       RPAD(SUBSTR(TO_CHAR(PLACANE_STOR.DATUM,'#39'Day'#39'),1,12),12),'
      
        '       RPAD(SUBSTR(TO_CHAR(PLACANE_STOR.DATUM,'#39'MM'#39')||'#39'-'#39'||TO_CHA' +
        'R(PLACANE_STOR.DATUM,'#39'MON'#39'),1,6),6),'
      '       RPAD(SUBSTR(TO_CHAR(PLACANE_STOR.DATUM,'#39'YYYY'#39'),1,4),4),'
      '       TIP_GOST.NAZIV, TIP_PROGRAM.NAZIV, TIP_PRODKANAL.NAZIV,'
      
        '       PARTNER.PARTNER_ID, PARTNER.NAZIV, P1.PARTNER_ID, P1.NAZI' +
        'V,'
      
        '       PLACANE_STOR.DRZAVA_ID, DRZAVA.OZNAKA, DRZAVA.NAZIV, REGI' +
        'JA.NAZIV,'
      
        '       decode(SIGN(999000-PLACANE_STOR.POGODBA_ID),1,TO_CHAR(PLA' +
        'CANE_STOR.POGODBA_ID)||'#39'-'#39'||POGODBA.KON_OSEBA,VRSTA_CENIKA.NAZIV' +
        '),'
      '       VRSTA_CENIKA.NAZIV,'
      '       STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV,'
      '       PLACANE_STOR.VRSTA_STORITVE, VRSTA_STORITVE.NAZIV,'
      
        '       PLACANE_STOR.STORITEV_ID, STORITEV.NAZIV, STORITEV_KRITER' +
        'IJ.PROMET_DA_NE,'
      
        '       PLACANE_STOR.DAVEK, decode(PLACILO.ZAVEZANEC,0,'#39'DAVNI NE' +
        'ZAVEZANCI'#39','#39'DAVNI ZAVEZANCI'#39'), PLACILO.TIP_PLACILO, OSEBJE.NAZI' +
        'V,'
      
        '       case PLACANE_STOR.NOSILEC_PODROCJE when 1 then '#39'Pogodba'#39' ' +
        'when 2 then '#39'Rezervacija'#39' when 3 then '#39'Prijava'#39' else '#39'Odjava'#39' en' +
        'd'
      ') A, STR_MESTO SM_I'
      'where A.STR_MESTO_ID = SM_I.STR_MESTO_ID(+)')
    Params.Data = {
      0100020007444154554D4F4400090400BD290B00000107444154554D444F0009
      0400D3290B000001}
    ValidateWithMask = True
    Left = 444
    Top = 547
  end
  object wwQuery1: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'SELECT KATEGORIJA, KATEGORIJA_ID, OBRAT_ID, STRMESTO, A.STR_MEST' +
        'O_ID, SM_I.NAZIV as STRMESTO_IZVOR, KONTO,'
      '       DATUM, DAN, DAN_V_TEDNU, MESEC, LETO,'
      '       TIP_GOST, TIP_PROGRAM, PROD_KANAL,'
      '       PARTNER_ID, SKUPINA, GOSTI,'
      '       DRZ, DRZAVA, REGIJA,'
      '       POGODBA_ID, CENIK,'
      
        '       KRITERIJ_ID,KRITERIJ, VRSTA_STORITVE, VRSTA_STOR,  STORIT' +
        'EV_ID, STORITEV,'
      '       PROMET_DA_NE, DAVEK_PROC,'
      '       sum(St_Nocitev) AS St_Nocitev,'
      '       1.0 as Cena,'
      '       sum(KOLICINA) as Kolicina,'
      '       sum(ZNESEK) as Znesek,'
      '       sum(POPUST) as Popust,'
      '       sum(ZNESEK)-sum(POPUST) as Promet,'
      
        '       round((sum(ZNESEK)-sum(POPUST)) / ((100 + DAVEK_PROC)/100' +
        '),2) AS Osnova,'
      
        '       (sum(ZNESEK)-sum(POPUST)) - round((sum(ZNESEK)-sum(POPUST' +
        ')) / ((100 + DAVEK_PROC)/100),2) as Davek'
      'from ('
      'SELECT KATEGORIJA.NAZIV AS KATEGORIJA, KATEGORIJA.KATEGORIJA_ID,'
      '       SINT_STORITVE.OBRAT_ID, STR_MESTO.NAZIV as STRMESTO,'
      
        '       decode(nvl(STORITEV_KRITERIJ.STR_MESTO_ID,0),0,SINT_STORI' +
        'TVE.STR_MESTO_ID,STORITEV_KRITERIJ.STR_MESTO_ID) as STR_MESTO_ID' +
        ','
      '       STORITEV_KRITERIJ.KONTO_ID AS KONTO,'
      '       SINT_STORITVE.DATUM,'
      
        '       RPAD(SUBSTR(TO_CHAR(SINT_STORITVE.DATUM,'#39'D'#39'),1,1),1) as D' +
        'AN,'
      
        '       RPAD(SUBSTR(TO_CHAR(SINT_STORITVE.DATUM,'#39'Day'#39'),1,12),12) ' +
        'as DAN_V_TEDNU,'
      
        '       RPAD(SUBSTR(TO_CHAR(SINT_STORITVE.DATUM,'#39'MM'#39')||'#39'-'#39'||TO_CH' +
        'AR(SINT_STORITVE.DATUM,'#39'MON'#39'),1,6),6) AS MESEC,'
      
        '       RPAD(SUBSTR(TO_CHAR(SINT_STORITVE.DATUM,'#39'YYYY'#39'),1,4),4) a' +
        's LETO,'
      
        '       TIP_GOST.NAZIV AS TIP_GOST, TIP_PROGRAM.NAZIV AS TIP_PROG' +
        'RAM, TIP_PRODKANAL.NAZIV AS PROD_KANAL,'
      
        '       PARTNER_ID, PARTNER.NAZIV AS SKUPINA, decode(SINT_STORITV' +
        'E.DOMACI_TUJ,0,'#39'Doma?i'#39','#39'Tuji'#39') as GOSTI,'
      
        '       DRZAVA.OZNAKA AS DRZ, DRZAVA.NAZIV AS DRZAVA, REGIJA.NAZI' +
        'V AS REGIJA,'
      
        '       decode(SIGN(999000-SINT_STORITVE.POGODBA_ID),1,TO_CHAR(SI' +
        'NT_STORITVE.POGODBA_ID)||'#39'-'#39'||POGODBA.KON_OSEBA,VRSTA_CENIKA.NAZ' +
        'IV) as POGODBA_ID,'
      '       VRSTA_CENIKA.NAZIV as CENIK,'
      
        '       STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV AS ' +
        'KRITERIJ,'
      
        '       SINT_STORITVE.VRSTA_STORITVE AS VRSTA_STORITVE, VRSTA_STO' +
        'RITVE.NAZIV AS VRSTA_STOR,'
      
        '       SINT_STORITVE.STORITEV_ID, STORITEV.NAZIV AS STORITEV, ST' +
        'ORITEV_KRITERIJ.PROMET_DA_NE,'
      '       SINT_STORITVE.DAVEK_PROC,'
      
        '       sum(decode(STORITEV.VRSTA_STORITVE,1,SINT_STORITVE.KOLICI' +
        'NA,0)) AS St_Nocitev,'
      '       1.0 as Cena,'
      '       sum(SINT_STORITVE.KOLICINA) as Kolicina,'
      '       sum(SINT_STORITVE.ZNESEK) as Znesek,'
      '       0.0 as Popust,'
      '       sum(SINT_STORITVE.ZNESEK) as Promet,'
      
        '       round(sum(SINT_STORITVE.ZNESEK) / ((100 + SINT_STORITVE.D' +
        'AVEK_PROC)/100),2) AS Osnova,'
      
        '       (sum(SINT_STORITVE.ZNESEK) - round(sum(SINT_STORITVE.ZNES' +
        'EK) / ((100 + SINT_STORITVE.DAVEK_PROC)/100),2)) as Davek'
      
        'FROM SINT_STORITVE, KATEGORIJA, STORITEV, VRSTA_STORITVE, STORIT' +
        'EV_KRITERIJ, STR_MESTO, TIP_GOST, TIP_PROGRAM, TIP_PRODKANAL,'
      '     PARTNER, DRZAVA, VRSTA_CENIKA, POGODBA, REGIJA'
      'WHERE SINT_STORITVE.OBRAT_ID=STR_MESTO.STR_MESTO_ID and'
      
        '      SINT_STORITVE.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+) ' +
        'and'
      
        '      SINT_STORITVE.VRSTA_STORITVE = VRSTA_STORITVE.VRSTA_STORIT' +
        'VE(+) and'
      '      SINT_STORITVE.STORITEV_ID = STORITEV.STORITEV_ID(+) and'
      '      NVL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1 and'
      
        '      (NVL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITERIJ.' +
        'OBRAT_ID=SINT_STORITVE.OBRAT_ID) and'
      
        '      STORITEV.KRITERIJ_ID_1 = STORITEV_KRITERIJ.KRITERIJ_ID(+) ' +
        'and'
      '      DRZAVA.REGIJA_ID = REGIJA.REGIJA_ID(+) and'
      
        '      SINT_STORITVE.KATEGORIJA_ID = KATEGORIJA.KATEGORIJA_ID(+) ' +
        'and'
      '      SINT_STORITVE.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+) and'
      
        '      SINT_STORITVE.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID(' +
        '+) and'
      '      SINT_STORITVE.TIP_PK_ID = TIP_PRODKANAL.TIP_PK_ID(+) and'
      '      SINT_STORITVE.SKUPINA_ID = PARTNER.PARTNER_ID(+) and'
      '      SINT_STORITVE.DRZAVA_ID = DRZAVA.DRZAVA_ID(+) and'
      '      SINT_STORITVE.POGODBA_ID = POGODBA.POGODBA_ID(+) and'
      
        '      decode(SIGN(999000-SINT_STORITVE.POGODBA_ID),1,999000,SINT' +
        '_STORITVE.POGODBA_ID) = VRSTA_CENIKA.CENIK_ID(+) and'
      '      nvl(VRSTA_CENIKA.REC_ZDR,1) = 1 and'
      '      SINT_STORITVE.DATUM >= :DATUMOD and'
      '      SINT_STORITVE.DATUM <= :DATUMDO'
      'GROUP BY'
      '       KATEGORIJA.NAZIV, KATEGORIJA.KATEGORIJA_ID,'
      '       SINT_STORITVE.OBRAT_ID, STR_MESTO.NAZIV,'
      
        '       decode(nvl(STORITEV_KRITERIJ.STR_MESTO_ID,0),0,SINT_STORI' +
        'TVE.STR_MESTO_ID,STORITEV_KRITERIJ.STR_MESTO_ID),'
      '       STORITEV_KRITERIJ.KONTO_ID,'
      '       SINT_STORITVE.DATUM,'
      '       TIP_GOST.NAZIV, TIP_PROGRAM.NAZIV, TIP_PRODKANAL.NAZIV,'
      '       PARTNER_ID, PARTNER.NAZIV, SINT_STORITVE.DOMACI_TUJ,'
      '       DRZAVA.OZNAKA, DRZAVA.NAZIV, REGIJA.NAZIV,'
      
        '       decode(SIGN(999000-SINT_STORITVE.POGODBA_ID),1,TO_CHAR(SI' +
        'NT_STORITVE.POGODBA_ID)||'#39'-'#39'||POGODBA.KON_OSEBA,VRSTA_CENIKA.NAZ' +
        'IV),'
      '       VRSTA_CENIKA.NAZIV,'
      '       STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV,'
      '       SINT_STORITVE.VRSTA_STORITVE, VRSTA_STORITVE.NAZIV,'
      
        '       SINT_STORITVE.STORITEV_ID, STORITEV.NAZIV, STORITEV_KRITE' +
        'RIJ.PROMET_DA_NE,'
      '       SINT_STORITVE.DAVEK_PROC'
      'union all'
      'SELECT KATEGORIJA.NAZIV AS KATEGORIJA, KATEGORIJA.KATEGORIJA_ID,'
      '       PLACANE_STOR.OBRAT_ID, STR_MESTO.NAZIV as STRMESTO,'
      
        '       decode(nvl(STORITEV_KRITERIJ.STR_MESTO_ID,0),0,PLACANE_ST' +
        'OR.STR_MESTO_ID,STORITEV_KRITERIJ.STR_MESTO_ID) as STR_MESTO_ID,'
      '       STORITEV_KRITERIJ.KONTO_ID AS KONTO,'
      '       PLACANE_STOR.DATUM,'
      
        '       RPAD(SUBSTR(TO_CHAR(PLACANE_STOR.DATUM,'#39'D'#39'),1,1),1) as DA' +
        'N,'
      
        '       RPAD(SUBSTR(TO_CHAR(PLACANE_STOR.DATUM,'#39'Day'#39'),1,12),12) a' +
        's DAN_V_TEDNU,'
      
        '       RPAD(SUBSTR(TO_CHAR(PLACANE_STOR.DATUM,'#39'MM'#39')||'#39'-'#39'||TO_CHA' +
        'R(PLACANE_STOR.DATUM,'#39'MON'#39'),1,6),6) AS MESEC,'
      
        '       RPAD(SUBSTR(TO_CHAR(PLACANE_STOR.DATUM,'#39'YYYY'#39'),1,4),4) as' +
        ' LETO,'
      
        '       TIP_GOST.NAZIV AS TIP_GOST, TIP_PROGRAM.NAZIV AS TIP_PROG' +
        'RAM, TIP_PRODKANAL.NAZIV AS PROD_KANAL,'
      '       PARTNER.PARTNER_ID, PARTNER.NAZIV AS SKUPINA,'
      
        '       decode(PLACANE_STOR.DRZAVA_ID,1,'#39'Doma?i'#39','#39'Tuji'#39') as GOSTI' +
        ','
      
        '       DRZAVA.OZNAKA AS DRZ, DRZAVA.NAZIV AS DRZAVA, REGIJA.NAZI' +
        'V AS REGIJA,'
      
        '       decode(SIGN(999000-PLACANE_STOR.POGODBA_ID),1,TO_CHAR(PLA' +
        'CANE_STOR.POGODBA_ID)||'#39'-'#39'||POGODBA.KON_OSEBA,VRSTA_CENIKA.NAZIV' +
        ') as POGODBA_ID,'
      '       VRSTA_CENIKA.NAZIV as CENIK,'
      
        '       STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV AS ' +
        'KRITERIJ,'
      
        '       PLACANE_STOR.VRSTA_STORITVE AS VRSTA_STORITVE, VRSTA_STOR' +
        'ITVE.NAZIV AS VRSTA_STOR,'
      
        '       PLACANE_STOR.STORITEV_ID, STORITEV.NAZIV AS STORITEV, STO' +
        'RITEV_KRITERIJ.PROMET_DA_NE,'
      '       PLACANE_STOR.DAVEK,'
      '       0.0 AS St_Nocitev,'
      '       1.0 as CENA,'
      '       0.0 as Kolicina,'
      '       0.0 as Storitve,'
      '       sum(PLACANE_STOR.POPUST) as Popust,'
      '       0.0 as Promet,'
      '       0.0 AS Osnova,'
      '       0.0 as davek'
      
        'FROM PLACANE_STOR, KATEGORIJA, STORITEV, VRSTA_STORITVE, STORITE' +
        'V_KRITERIJ, STR_MESTO, TIP_GOST, TIP_PROGRAM, TIP_PRODKANAL,'
      '     PARTNER, DRZAVA, VRSTA_CENIKA, POGODBA,'
      '     REGIJA, OSEBJE'
      'WHERE PLACANE_STOR.OBRAT_ID=STR_MESTO.STR_MESTO_ID and'
      
        '      PLACANE_STOR.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+) a' +
        'nd'
      
        '      PLACANE_STOR.VRSTA_STORITVE = VRSTA_STORITVE.VRSTA_STORITV' +
        'E(+) and'
      '      PLACANE_STOR.STORITEV_ID = STORITEV.STORITEV_ID(+) and'
      '      NVL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1 and'
      
        '      (NVL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITERIJ.' +
        'OBRAT_ID=PLACANE_STOR.OBRAT_ID) and'
      
        '      STORITEV.KRITERIJ_ID_1 = STORITEV_KRITERIJ.KRITERIJ_ID(+) ' +
        'and'
      '      PLACANE_STOR.KATEGORIJA = KATEGORIJA.KATEGORIJA_ID(+) and'
      '      PLACANE_STOR.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+) and'
      
        '      PLACANE_STOR.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID(+' +
        ') and'
      '      PLACANE_STOR.TIP_PK_ID = TIP_PRODKANAL.TIP_PK_ID(+) and'
      '      PLACANE_STOR.SKUPINA_ID = PARTNER.PARTNER_ID(+) and'
      '      PLACANE_STOR.DRZAVA_ID = DRZAVA.DRZAVA_ID(+) and'
      '      PLACANE_STOR.POGODBA_ID = POGODBA.POGODBA_ID(+) and'
      
        '      decode(SIGN(999000-PLACANE_STOR.POGODBA_ID),1,999000,PLACA' +
        'NE_STOR.POGODBA_ID) = VRSTA_CENIKA.CENIK_ID(+) and'
      '      DRZAVA.REGIJA_ID = REGIJA.REGIJA_ID(+) and'
      '      PLACANE_STOR.NOSILEC_ID = OSEBJE.OSEBA_ID(+) and'
      '      nvl(VRSTA_CENIKA.REC_ZDR,1) = 1 and'
      '      PLACANE_STOR.DATUM >= :DATUMOD and'
      '      PLACANE_STOR.DATUM <= :DATUMDO'
      'GROUP BY'
      '       KATEGORIJA.NAZIV, KATEGORIJA.KATEGORIJA_ID,'
      '       PLACANE_STOR.OBRAT_ID, STR_MESTO.NAZIV,'
      
        '       decode(nvl(STORITEV_KRITERIJ.STR_MESTO_ID,0),0,PLACANE_ST' +
        'OR.STR_MESTO_ID,STORITEV_KRITERIJ.STR_MESTO_ID),'
      '       STORITEV_KRITERIJ.KONTO_ID,'
      '       PLACANE_STOR.DATUM,'
      '       RPAD(SUBSTR(TO_CHAR(PLACANE_STOR.DATUM,'#39'D'#39'),1,1),1),'
      '       RPAD(SUBSTR(TO_CHAR(PLACANE_STOR.DATUM,'#39'Day'#39'),1,12),12),'
      
        '       RPAD(SUBSTR(TO_CHAR(PLACANE_STOR.DATUM,'#39'MM'#39')||'#39'-'#39'||TO_CHA' +
        'R(PLACANE_STOR.DATUM,'#39'MON'#39'),1,6),6),'
      '       RPAD(SUBSTR(TO_CHAR(PLACANE_STOR.DATUM,'#39'YYYY'#39'),1,4),4),'
      '       TIP_GOST.NAZIV, TIP_PROGRAM.NAZIV, TIP_PRODKANAL.NAZIV,'
      '       PARTNER.PARTNER_ID, PARTNER.NAZIV,'
      
        '       PLACANE_STOR.DRZAVA_ID, DRZAVA.OZNAKA, DRZAVA.NAZIV, REGI' +
        'JA.NAZIV,'
      
        '       decode(SIGN(999000-PLACANE_STOR.POGODBA_ID),1,TO_CHAR(PLA' +
        'CANE_STOR.POGODBA_ID)||'#39'-'#39'||POGODBA.KON_OSEBA,VRSTA_CENIKA.NAZIV' +
        '),'
      '       VRSTA_CENIKA.NAZIV,'
      '       STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV,'
      '       PLACANE_STOR.VRSTA_STORITVE, VRSTA_STORITVE.NAZIV,'
      
        '       PLACANE_STOR.STORITEV_ID, STORITEV.NAZIV, STORITEV_KRITER' +
        'IJ.PROMET_DA_NE,'
      '       PLACANE_STOR.DAVEK, PLACANE_STOR.GOT_NEGOT, OSEBJE.NAZIV'
      ') A, STR_MESTO SM_I'
      'where A.STR_MESTO_ID = SM_I.STR_MESTO_ID(+)'
      'group by'
      
        '       KATEGORIJA, KATEGORIJA_ID, OBRAT_ID, STRMESTO, A.STR_MEST' +
        'O_ID, SM_I.NAZIV, KONTO,'
      '       DATUM, DAN, DAN_V_TEDNU, MESEC, LETO,'
      '       TIP_GOST, TIP_PROGRAM, PROD_KANAL,'
      '       PARTNER_ID, SKUPINA, GOSTI,'
      '       DRZ, DRZAVA, REGIJA,'
      '       POGODBA_ID, CENIK,'
      
        '       KRITERIJ_ID,KRITERIJ, VRSTA_STORITVE, VRSTA_STOR,  STORIT' +
        'EV_ID, STORITEV,'
      '       PROMET_DA_NE, DAVEK_PROC'
      'having sum(St_Nocitev) <> 0'
      '    OR sum(KOLICINA) <> 0'
      '    OR sum(ZNESEK) <> 0'
      '    OR sum(POPUST) <> 0')
    Params.Data = {
      0100040007444154554D4F4400090400BD290B00000107444154554D444F0009
      0400D3290B00000107444154554D4F4400090400BD290B00000107444154554D
      444F00090400D3290B000001}
    ValidateWithMask = True
    Left = 313
    Top = 431
  end
end
