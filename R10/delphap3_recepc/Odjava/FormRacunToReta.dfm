object frmRacunToReta: TfrmRacunToReta
  Left = 66
  Top = 238
  Caption = 'Racuni'
  ClientHeight = 385
  ClientWidth = 854
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poScreenCenter
  OnShow = FormShow
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 854
    Height = 41
    Align = alTop
    Caption = 'SEZNAM IZPISANIH RA'#268'UNOV'
    TabOrder = 0
    ExplicitWidth = 858
  end
  object Panel2: TPanel
    Left = 0
    Top = 325
    Width = 854
    Height = 41
    Align = alBottom
    TabOrder = 1
    ExplicitTop = 326
    ExplicitWidth = 858
    object btnGost: TBitBtn
      Left = 338
      Top = 8
      Width = 90
      Height = 25
      Caption = 'Izpis reta'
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
      TabOrder = 0
      OnClick = btnGostClick
    end
    object btnSoba: TBitBtn
      Left = 429
      Top = 8
      Width = 90
      Height = 25
      Caption = 'Reta = OK'
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000010000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00555555555555
        555555555555555555555555555555555555555555FF55555555555559055555
        55555555577FF5555555555599905555555555557777F5555555555599905555
        555555557777FF5555555559999905555555555777777F555555559999990555
        5555557777777FF5555557990599905555555777757777F55555790555599055
        55557775555777FF5555555555599905555555555557777F5555555555559905
        555555555555777FF5555555555559905555555555555777FF55555555555579
        05555555555555777FF5555555555557905555555555555777FF555555555555
        5990555555555555577755555555555555555555555555555555}
      NumGlyphs = 2
      TabOrder = 1
      OnClick = btnSobaClick
    end
    object BtnCancel: TBitBtn
      Left = 532
      Top = 8
      Width = 75
      Height = 25
      Kind = bkCancel
      NumGlyphs = 2
      TabOrder = 2
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 366
    Width = 854
    Height = 19
    Panels = <>
    ExplicitTop = 367
    ExplicitWidth = 858
  end
  object DBGrid1: TDBGrid
    Left = 0
    Top = 41
    Width = 854
    Height = 284
    Align = alClient
    BorderStyle = bsNone
    DataSource = dsRacToReta
    DrawingStyle = gdsClassic
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
    ParentFont = False
    TabOrder = 3
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    Columns = <
      item
        Expanded = False
        FieldName = 'DOKUMENT'
        Title.Caption = 'Dokument'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'RACUN'
        Title.Caption = 'Ra'#269'un'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'ZAPOREDNI'
        Title.Caption = 'Zaporedni'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'IME_GOSTA'
        Title.Caption = 'Ime gosta'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'SKUPINA'
        Title.Caption = 'Skupina'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'VRSTA'
        Title.Caption = 'Vrsta'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DATUM_RACUNA'
        Title.Caption = 'Datum ra'#269'una'
        Width = 94
        Visible = True
      end>
  end
  object sqlRacToReta: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select substr(RACUNI.DOKUMENT_ID,1,7) as DOKUMENT, RACUNI.RACUN_' +
        'ID as RACUN,'
      
        '       substr(decode(RACUNI.RACUN_ZAP,0,'#39'kon'#269'ni'#39',concat(RACUNI.R' +
        'ACUN_ZAP,'#39' vmesni'#39')),1,10) AS ZAPOREDNI,'
      
        '       substr(decode(RACUNI.GOST_ID,0,RACUNI.NAZIV_GOST,GOST.NAZ' +
        'IV),1,35) as IME_GOSTA,'
      '       substr(PARTNER.NAZIV,1,30) as SKUPINA,'
      
        '       decode(RACUNI.HOTEL_PROST,0,'#39'hotelski'#39',1,'#39'Prosti'#39',2,'#39'zuna' +
        'nji'#39','#39#39') as VRSTA,'
      '       RACUNI.DATUM_RACUNA, RACUNI.RACUN_ZAP,'
      
        '       ZNESEK_RACUNA, F_POS_ID, F_POSLOVNI_PROSTOR_ID, F_STEVILK' +
        'A_RACUNA'
      'from RACUNI, GOST, PARTNER'
      'where RACUNI.GOST_ID = GOST.GOST_ID(+)'
      '  and RACUNI.PARTNER_ID = PARTNER.PARTNER_ID(+)'
      '  and OBRAT_ID = :Obrat'
      '  and STATUS=1')
    Left = 470
    Top = 4
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
        Value = 1001011
      end>
    object sqlRacToRetaDOKUMENT: TStringField
      FieldName = 'DOKUMENT'
      Size = 7
    end
    object sqlRacToRetaRACUN: TFloatField
      FieldName = 'RACUN'
    end
    object sqlRacToRetaZAPOREDNI: TStringField
      FieldName = 'ZAPOREDNI'
      Size = 10
    end
    object sqlRacToRetaIME_GOSTA: TStringField
      FieldName = 'IME_GOSTA'
      Size = 35
    end
    object sqlRacToRetaSKUPINA: TStringField
      FieldName = 'SKUPINA'
      Size = 30
    end
    object sqlRacToRetaVRSTA: TStringField
      FieldName = 'VRSTA'
      Size = 8
    end
    object sqlRacToRetaDATUM_RACUNA: TDateTimeField
      FieldName = 'DATUM_RACUNA'
    end
    object sqlRacToRetaRACUN_ZAP: TFloatField
      FieldName = 'RACUN_ZAP'
      Visible = False
    end
    object sqlRacToRetaZNESEK_RACUNA: TFloatField
      FieldName = 'ZNESEK_RACUNA'
    end
    object sqlRacToRetaF_POS_ID: TFloatField
      FieldName = 'F_POS_ID'
    end
    object sqlRacToRetaF_POSLOVNI_PROSTOR_ID: TFloatField
      FieldName = 'F_POSLOVNI_PROSTOR_ID'
    end
    object sqlRacToRetaF_STEVILKA_RACUNA: TFloatField
      FieldName = 'F_STEVILKA_RACUNA'
    end
  end
  object dsRacToReta: TDataSource
    DataSet = sqlRacToReta
    Left = 548
    Top = 8
  end
end
