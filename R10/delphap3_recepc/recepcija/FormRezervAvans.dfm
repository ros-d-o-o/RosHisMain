object frmAvans: TfrmAvans
  Left = 303
  Top = 259
  Caption = 'Avans'
  ClientHeight = 349
  ClientWidth = 654
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poScreenCenter
  OnShow = FormShow
  TextHeight = 16
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 654
    Height = 41
    Align = alTop
    Caption = 'AVANS'
    Color = 12477460
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWhite
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentBackground = False
    ParentFont = False
    TabOrder = 0
    ExplicitWidth = 663
  end
  object Panel2: TPanel
    Left = 0
    Top = 292
    Width = 654
    Height = 38
    Align = alBottom
    BevelOuter = bvNone
    TabOrder = 1
    ExplicitTop = 303
    ExplicitWidth = 667
    DesignSize = (
      654
      38)
    object btnPrenos: TSpeedButton
      Left = 95
      Top = 6
      Width = 80
      Height = 25
      Caption = 'Prenos'
      ImageIndex = 403
      Images = frmStylesRcp.IkoneRcp
      NumGlyphs = 2
      OnClick = btnPrenosClick
    end
    object btnStorno: TSpeedButton
      Left = 181
      Top = 6
      Width = 80
      Height = 25
      Caption = 'Storno'
      ImageIndex = 364
      Images = frmStylesRcp.IkoneRcp
      NumGlyphs = 2
      OnClick = btnStornoClick
    end
    object btnDobropis: TSpeedButton
      Left = 267
      Top = 6
      Width = 80
      Height = 25
      Caption = 'Dobropis'
      ImageIndex = 404
      Images = frmStylesRcp.IkoneRcp
      NumGlyphs = 2
      OnClick = btnDobropisClick
    end
    object btnIzpis: TSpeedButton
      Left = 9
      Top = 6
      Width = 80
      Height = 25
      Caption = 'Izpis ra'#269'.'
      ImageIndex = 389
      Images = frmStylesRcp.IkoneRcp
      NumGlyphs = 2
      OnClick = btnIzpisClick
    end
    object btnCancel: TBitBtn
      Left = 569
      Top = 7
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Zapri'
      Kind = bkCancel
      NumGlyphs = 2
      TabOrder = 0
      ExplicitLeft = 582
    end
  end
  object DBGrid1: TDBGrid
    Left = 0
    Top = 41
    Width = 654
    Height = 164
    Align = alClient
    BorderStyle = bsNone
    DataSource = dsAvRacuni
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 2
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -13
    TitleFont.Name = 'Tahoma'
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
        Title.Caption = 'Naziv akontacije'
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
    Top = 205
    Width = 654
    Height = 87
    Align = alBottom
    TabOrder = 3
    ExplicitTop = 215
    ExplicitWidth = 663
    object Label7: TLabel
      Left = 491
      Top = 10
      Width = 56
      Height = 16
      Alignment = taRightJustify
      Caption = 'Vrednost:'
    end
    object Label1: TLabel
      Left = 479
      Top = 35
      Width = 69
      Height = 16
      Alignment = taRightJustify
      Caption = 'Izkori'#353#269'eno:'
    end
    object Label2: TLabel
      Left = 504
      Top = 60
      Width = 44
      Height = 16
      Alignment = taRightJustify
      Caption = 'Odprto:'
    end
    object SkupniZnesek: TMaskEdit
      Left = 554
      Top = 6
      Width = 90
      Height = 24
      Alignment = taRightJustify
      Enabled = False
      TabOrder = 0
      Text = '0,00'
    end
    object SkupniIzkori: TMaskEdit
      Left = 554
      Top = 32
      Width = 90
      Height = 24
      Alignment = taRightJustify
      Enabled = False
      TabOrder = 1
      Text = '0,00'
    end
    object SkupniOdprto: TMaskEdit
      Left = 554
      Top = 57
      Width = 90
      Height = 24
      Alignment = taRightJustify
      Enabled = False
      TabOrder = 2
      Text = '0,00'
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 330
    Width = 654
    Height = 19
    Panels = <>
    ExplicitWidth = 663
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
    Left = 460
    Top = 2
    ParamData = <
      item
        Name = 'Rezerv'
        DataType = ftInteger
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
