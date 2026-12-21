object frmListaRezAvans: TfrmListaRezAvans
  Left = 223
  Top = 210
  Caption = 'frmListaRezAvans'
  ClientHeight = 315
  ClientWidth = 795
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = True
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Panel2: TPanel
    Left = 0
    Top = 285
    Width = 795
    Height = 30
    Align = alBottom
    TabOrder = 0
    ExplicitTop = 290
    ExplicitWidth = 803
    object BitBtn2: TBitBtn
      Left = 340
      Top = 3
      Width = 65
      Height = 24
      Kind = bkOK
      NumGlyphs = 2
      TabOrder = 0
    end
    object BitBtn1: TBitBtn
      Left = 427
      Top = 3
      Width = 65
      Height = 24
      Kind = bkCancel
      NumGlyphs = 2
      TabOrder = 1
    end
  end
  object DBGrid1: TDBGrid
    Left = 0
    Top = 0
    Width = 795
    Height = 285
    Align = alClient
    DataSource = dsListaRez
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
    ParentFont = False
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
  end
  object cdsListaRez: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'Provider1'
    Left = 242
    Top = 50
    object cdsListaRezREZERVACIJA_ID: TFloatField
      DisplayLabel = 'Rezervacija'
      DisplayWidth = 10
      FieldName = 'REZERVACIJA_ID'
    end
    object cdsListaRezOSEBA: TStringField
      DisplayLabel = 'Ime osebe'
      DisplayWidth = 35
      FieldName = 'OSEBA'
      Size = 50
    end
    object cdsListaRezPARTNER_ID: TFloatField
      DisplayLabel = 'Partner'
      FieldName = 'PARTNER_ID'
    end
    object cdsListaRezPARTNER: TStringField
      DisplayLabel = 'Naziv'
      DisplayWidth = 30
      FieldName = 'PARTNER'
      Size = 40
    end
    object cdsListaRezVREDNOST: TFloatField
      DisplayLabel = 'Vrednost'
      FieldName = 'VREDNOST'
      DisplayFormat = '##,###,##0.00'
    end
    object cdsListaRezNETO_VREDNOST: TFloatField
      DisplayLabel = 'Neto vrednost'
      FieldName = 'NETO_VREDNOST'
      DisplayFormat = '##,###,##0.00'
    end
  end
  object dsListaRez: TDataSource
    DataSet = cdsListaRez
    Left = 376
    Top = 52
  end
  object Query1: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select * from ('
      
        'select distinct REZERVACIJA.REZERVACIJA_ID, Upper(LTrim(RTrim(RE' +
        'ZERVACIJA.NAZIV_OSEBA))) as OSEBA,'
      
        '                REZERVACIJA.PARTNER_ID, Upper(LTrim(RTrim(PARTNE' +
        'R.NAZIV))) as PARTNER, 0.0 as VREDNOST, 0.0 as NETO_VREDNOST '
      'from REZERVACIJA, REZERV_DOLOCILA, PARTNER'
      'where REZERVACIJA.PARTNER_ID = PARTNER.PARTNER_ID(+)'
      
        '  and REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_I' +
        'D'
      '  and nvl(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'S'#39
      '  and REZERV_DOLOCILA.DATUM_KON >= SysDate)')
    Left = 486
    Top = 44
    object Query1REZERVACIJA_ID: TFloatField
      FieldName = 'REZERVACIJA_ID'
    end
    object Query1OSEBA: TStringField
      FieldName = 'OSEBA'
      Size = 50
    end
    object Query1PARTNER_ID: TFloatField
      FieldName = 'PARTNER_ID'
    end
    object Query1PARTNER: TStringField
      FieldName = 'PARTNER'
      Size = 40
    end
    object Query1VREDNOST: TFloatField
      FieldName = 'VREDNOST'
    end
    object Query1NETO_VREDNOST: TFloatField
      FieldName = 'NETO_VREDNOST'
    end
  end
end
