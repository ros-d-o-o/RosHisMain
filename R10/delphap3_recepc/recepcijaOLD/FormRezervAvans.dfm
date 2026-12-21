object frmAvans: TfrmAvans
  Left = 303
  Top = 259
  Caption = 'frmAvans'
  ClientHeight = 343
  ClientWidth = 642
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = True
  Position = poScreenCenter
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 642
    Height = 41
    Align = alTop
    Caption = 'AVANS'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 0
    ExplicitWidth = 592
  end
  object Panel2: TPanel
    Left = 0
    Top = 296
    Width = 642
    Height = 28
    Align = alBottom
    TabOrder = 1
    ExplicitTop = 242
    ExplicitWidth = 592
    object btnPrenos: TSpeedButton
      Left = 94
      Top = 2
      Width = 75
      Height = 25
      Caption = 'Prenos'
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000010000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333303
        333333333333337FF3333333333333903333333333333377FF33333333333399
        03333FFFFFFFFF777FF3000000999999903377777777777777FF0FFFF0999999
        99037F3337777777777F0FFFF099999999907F3FF777777777770F00F0999999
        99037F773777777777730FFFF099999990337F3FF777777777330F00FFFFF099
        03337F773333377773330FFFFFFFF09033337F3FF3FFF77733330F00F0000003
        33337F773777777333330FFFF0FF033333337F3FF7F3733333330F08F0F03333
        33337F7737F7333333330FFFF003333333337FFFF77333333333000000333333
        3333777777333333333333333333333333333333333333333333}
      NumGlyphs = 2
      OnClick = btnPrenosClick
    end
    object btnStorno: TSpeedButton
      Left = 171
      Top = 2
      Width = 75
      Height = 25
      Caption = 'Storno'
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000010000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00393333339333
        339933FF33338F3333F83993888998888993388FFFF88FFFF883339900000000
        9933338888888888883333399FFFFFF998333338F33333338F33333099FFFF99
        08333338F3FF3FFF8F333330F990099F08333338F88388838F333330FF9F99FF
        08333FF8F3FFFF3F8FFF9990F009900F09938888F8888383888F3990FFF99FFF
        09993888F3FF3FFF88883330F090090003333338F883888883333330F99F0990
        33333338F3FF8F38F3333330990F0F9933333338F8838F88FF3333399FFF0039
        93333338FFFF88388FF33399000003339933338888888F3388FF399333399333
        3993388333388333388399333339333333998333333833333338}
      NumGlyphs = 2
      OnClick = btnStornoClick
    end
    object btnDobropis: TSpeedButton
      Left = 248
      Top = 2
      Width = 75
      Height = 25
      Caption = 'Dobropis'
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000010000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF003333330B7FFF
        FFB0333333777F3333773333330B7FFFFFB0333333777F3333773333330B7FFF
        FFB0333333777F3333773333330B7FFFFFB03FFFFF777FFFFF77000000000077
        007077777777777777770FFFFFFFF00077B07F33333337FFFF770FFFFFFFF000
        7BB07F3FF3FFF77FF7770F00F000F00090077F77377737777F770FFFFFFFF039
        99337F3FFFF3F7F777FF0F0000F0F09999937F7777373777777F0FFFFFFFF999
        99997F3FF3FFF77777770F00F000003999337F773777773777F30FFFF0FF0339
        99337F3FF7F3733777F30F08F0F0337999337F7737F73F7777330FFFF0039999
        93337FFFF7737777733300000033333333337777773333333333}
      NumGlyphs = 2
      OnClick = btnDobropisClick
    end
    object btnIzpis: TSpeedButton
      Left = 17
      Top = 2
      Width = 75
      Height = 25
      Caption = 'Izpis ra'#269'.'
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000010000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00555555555555
        5555555FFFFFFFFFF5555550000000000555557777777777F5555550FFFFFFFF
        0555557F5FFFF557F5555550F0000FFF0555557F77775557F5555550FFFFFFFF
        0555557F5FFFFFF7F5555550F000000F0555557F77777757F5555550FFFFFFFF
        0555557F5FFFFFF7F5555550F000000F0555557F77777757F5555550FFFFFFFF
        0555557F5FFF5557F5555550F000FFFF0555557F77755FF7F5555550FFFFF000
        0555557F5FF5777755555550F00FF0F05555557F77557F7555555550FFFFF005
        5555557FFFFF7755555555500000005555555577777775555555555555555555
        5555555555555555555555555555555555555555555555555555}
      NumGlyphs = 2
      OnClick = btnIzpisClick
    end
    object btnCancel: TBitBtn
      Left = 459
      Top = 2
      Width = 75
      Height = 25
      TabOrder = 0
      Kind = bkCancel
    end
  end
  object DBGrid1: TDBGrid
    Left = 0
    Top = 41
    Width = 642
    Height = 186
    Align = alClient
    DataSource = dsAvRacuni
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 2
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    Columns = <
      item
        Expanded = False
        FieldName = 'DOKUMENT_ID'
        Title.Caption = 'Ra'#269'un'
        Width = 60
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DAT_RACUNA'
        Title.Caption = 'Datum ra'#269'.'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'IME_GOSTA'
        Title.Caption = 'Ime gosta'
        Width = 200
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NAZIV'
        Title.Caption = 'Nazin akontacije'
        Width = 150
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'ZNESEK'
        Title.Caption = 'Znesek'
        Width = 80
        Visible = True
      end>
  end
  object Panel3: TPanel
    Left = 0
    Top = 227
    Width = 642
    Height = 69
    Align = alBottom
    TabOrder = 3
    ExplicitTop = 173
    ExplicitWidth = 592
    object Label7: TLabel
      Left = 477
      Top = 7
      Width = 42
      Height = 13
      Caption = 'Vrednost'
    end
    object Label1: TLabel
      Left = 477
      Top = 28
      Width = 54
      Height = 13
      Caption = 'Izkori'#353#269'eno'
    end
    object Label2: TLabel
      Left = 477
      Top = 49
      Width = 32
      Height = 13
      Caption = 'Odprto'
    end
    object SkupniZnesek: TMaskEdit
      Left = 542
      Top = 3
      Width = 80
      Height = 21
      Alignment = taRightJustify
      Enabled = False
      TabOrder = 0
      Text = '0,00'
    end
    object SkupniIzkori: TMaskEdit
      Left = 542
      Top = 24
      Width = 80
      Height = 21
      Alignment = taRightJustify
      Enabled = False
      TabOrder = 1
      Text = '0,00'
    end
    object SkupniOdprto: TMaskEdit
      Left = 542
      Top = 45
      Width = 80
      Height = 21
      Alignment = taRightJustify
      Enabled = False
      TabOrder = 2
      Text = '0,00'
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 324
    Width = 642
    Height = 19
    Panels = <>
    ExplicitTop = 270
    ExplicitWidth = 592
  end
  object sqlAvRacuni: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select AKONT.DOKUMENT_ID, AKONT.DAT_RACUNA, AKONT.VRSTA, AKONT.S' +
        'TATUS, AKONT.IME_GOSTA,'
      
        '       AKONT.NAZIV, AKONT.ZNESEK, RACUNI.RACUN_ID, RACUNI.RACUN_' +
        'ZAP, RACUNI_PLACILA.POZICIJA, RACUNI.DAVCNASTEVILKA,'
      
        '       RACUNI.ZNESEK_RACUNA as VREDNOST, RACUNI.ZNESEK_RACUNA - ' +
        'AK.ZNESEK as IZKORISCENO, AK.ZNESEK as ODPRTO'
      'from RACUNI, RACUNI_PLACILA,'
      
        '     (select VEZA_ID, sum(KOLICINA*CENA_SIT) as ZNESEK from RACU' +
        'N_STORITVE'
      '      where VEZA_ID is not null'
      #9'    and STATUS<>3'
      '      group by VEZA_ID'
      '     ) AK,'
      
        '     (select RACUN_STORITVE.VEZA_ID, RACUNI.DOKUMENT_ID, RACUNI.' +
        'VRSTA, RACUNI.STATUS, RACUN_STORITVE.RACUN_ID, RACUN_STORITVE.RA' +
        'CUN_ZAP,'
      
        '             SUBSTR(decode(nvl(RACUNI.GOST_ID,0),0,RACUNI.NAZIV_' +
        'GOST,GOST.NAZIV),1,50) as IME_GOSTA,'
      
        '             Trunc(RACUNI.DATUM_RACUNA) as DAT_RACUNA, SUBSTR(ST' +
        'ORITEV.NAZIV,1,30) as NAZIV, RACUN_STORITVE.DAVEK_PROC,'
      
        '             (RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) a' +
        's ZNESEK'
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
      '  and RACUNI.STATUS <> 3'
      '  and RACUNI_PLACILA.REZERVACIJA_ID = :Rezerv'
      'order by RACUNI.RACUN_ID, LPAD(RACUNI.DOKUMENT_ID,9) desc')
    ValidateWithMask = True
    Left = 460
    Top = 2
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Rezerv'
        ParamType = ptUnknown
        Value = 3616
      end>
    object sqlAvRacuniDOKUMENT_ID: TStringField
      FieldName = 'DOKUMENT_ID'
    end
    object sqlAvRacuniDAT_RACUNA: TDateTimeField
      FieldName = 'DAT_RACUNA'
    end
    object sqlAvRacuniIME_GOSTA: TStringField
      FieldName = 'IME_GOSTA'
      Size = 50
    end
    object sqlAvRacuniNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 30
    end
    object sqlAvRacuniZNESEK: TFloatField
      FieldName = 'ZNESEK'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlAvRacuniVREDNOST: TFloatField
      FieldName = 'VREDNOST'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlAvRacuniIZKORISCENO: TFloatField
      FieldName = 'IZKORISCENO'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlAvRacuniODPRTO: TFloatField
      FieldName = 'ODPRTO'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlAvRacuniRACUN_ID: TFloatField
      FieldName = 'RACUN_ID'
    end
    object sqlAvRacuniRACUN_ZAP: TFloatField
      FieldName = 'RACUN_ZAP'
    end
    object sqlAvRacuniPOZICIJA: TFloatField
      FieldName = 'POZICIJA'
    end
    object sqlAvRacuniVRSTA: TStringField
      FieldName = 'VRSTA'
      Size = 1
    end
    object sqlAvRacuniSTATUS: TFloatField
      FieldName = 'STATUS'
    end
    object sqlAvRacuniDAVCNASTEVILKA: TFloatField
      FieldName = 'DAVCNASTEVILKA'
    end
  end
  object dsAvRacuni: TwwDataSource
    DataSet = sqlAvRacuni
    Left = 544
  end
end
