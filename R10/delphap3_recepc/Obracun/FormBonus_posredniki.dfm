object frmBonus_posredniki: TfrmBonus_posredniki
  Left = 49
  Top = 146
  Caption = 'Analiza Bonus Sistema'
  ClientHeight = 528
  ClientWidth = 833
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = True
  Position = poScreenCenter
  WindowState = wsMaximized
  PixelsPerInch = 96
  TextHeight = 13
  object StatusBar1: TStatusBar
    Left = 0
    Top = 509
    Width = 833
    Height = 19
    Panels = <>
  end
  object pnlGumbi: TPanel
    Left = 0
    Top = 466
    Width = 833
    Height = 43
    Align = alBottom
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 3
    object btnCancel: TBitBtn
      Left = 440
      Top = 8
      Width = 75
      Height = 25
      Kind = bkCancel
      NumGlyphs = 2
      TabOrder = 0
    end
    object btnTiskaj: TBitBtn
      Left = 312
      Top = 8
      Width = 75
      Height = 25
      Caption = 'Tiskaj'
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
      TabOrder = 1
      OnClick = btnTiskajClick
    end
  end
  object grdPromet: TDBGrid
    Left = 0
    Top = 81
    Width = 833
    Height = 355
    Align = alClient
    DataSource = dsPosredniki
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
    OnEnter = grdPrometEnter
    OnKeyPress = grdPrometKeyPress
  end
  object pnlGlava: TPanel
    Left = 0
    Top = 0
    Width = 833
    Height = 81
    Align = alTop
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    object Label3: TLabel
      Left = 24
      Top = 48
      Width = 65
      Height = 13
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Izbira gosta'
    end
    object Label8: TLabel
      Left = 416
      Top = 48
      Width = 81
      Height = 16
      Caption = '(F2 - seznam)'
    end
    object edOdKred: TEdit
      Left = 103
      Top = 45
      Width = 61
      Height = 24
      ReadOnly = True
      TabOrder = 0
      Text = 'edOdKred'
      OnKeyDown = edOdKredKeyDown
    end
    object NazivOdKred: TEdit
      Left = 170
      Top = 45
      Width = 240
      Height = 24
      Enabled = False
      TabOrder = 1
      Text = 'NazivOdKred'
    end
    object Panel4: TPanel
      Left = 1
      Top = 1
      Width = 831
      Height = 32
      Align = alTop
      Caption = 'Analiza Bonus Sistema'
      Color = 12477460
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentBackground = False
      ParentFont = False
      TabOrder = 2
    end
  end
  object pnlSkupaj: TPanel
    Left = 0
    Top = 436
    Width = 833
    Height = 30
    Align = alBottom
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    object Label7: TLabel
      Left = 518
      Top = 9
      Width = 43
      Height = 16
      Caption = 'SKUPAJ'
    end
    object Panel1: TPanel
      Left = 0
      Top = 0
      Width = 305
      Height = 30
      TabOrder = 1
      object Label14: TLabel
        Left = 31
        Top = 8
        Width = 133
        Height = 16
        Caption = 'Iskanje gosta po imenu'
      end
      object edtSearch: TEdit
        Left = 170
        Top = 6
        Width = 121
        Height = 24
        CharCase = ecUpperCase
        Enabled = False
        TabOrder = 0
        Text = 'EDTSEARCH'
      end
    end
    object SkupniNoci: TEdit
      Left = 572
      Top = 5
      Width = 57
      Height = 24
      Enabled = False
      TabOrder = 0
      Text = '0'
    end
    object SkupniZnesek: TMaskEdit
      Left = 632
      Top = 5
      Width = 90
      Height = 24
      Alignment = taRightJustify
      Enabled = False
      TabOrder = 2
      Text = '0,00'
    end
  end
  object dsPosredniki: TDataSource
    DataSet = sqlPosredniki
    Left = 644
    Top = 36
  end
  object sqlPosredniki: TFDQuery
    OnCalcFields = sqlPosrednikiCalcFields
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      
        'select PRIJAVA_POSREDNIK.GOST_ID Posred_ID, G_P.NAZIV Naziv_posr' +
        'ed,'
      
        '       G_P.NAS_ULICA Ulica_posred, G_P.NAS_POSTA Posta_posred, G' +
        '_P.NAS_KRAJ Kraj_posred,'
      
        '       D_P.OZNAKA Drzava_posred, SG_P.NAZIV Status_posred, G_P.B' +
        'ONUS,'
      '       PRIJAVA_POSREDNIK.PRIJAVA_ID, GOST.GOST_ID, GOST.NAZIV,'
      '       GOST.NAS_ULICA, GOST.NAS_POSTA, GOST.NAS_KRAJ,'
      '       DRZAVA.OZNAKA Drzava, STATUS_GOSTA.NAZIV as Status'
      'from PRIJAVA_POSREDNIK, GOST G_P, PRIJAVA, GOST,'
      '     DRZAVA D_P, STATUS_GOSTA SG_P, DRZAVA,STATUS_GOSTA'
      'where PRIJAVA_POSREDNIK.GOST_ID = G_P.GOST_ID'
      '  and G_P.DRZAVA_ID = D_P.DRZAVA_ID'
      '  and G_P.STALNOST = SG_P.STATUS_GOSTA_ID'
      '  and GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID'
      '  and GOST.STALNOST = STATUS_GOSTA.STATUS_GOSTA_ID'
      '  and PRIJAVA_POSREDNIK.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID'
      '  and PRIJAVA.GOST_ID = GOST.GOST_ID'
      '')
    Left = 572
    Top = 34
    object sqlPosrednikiPOSRED_ID: TFloatField
      FieldName = 'POSRED_ID'
    end
    object sqlPosrednikiNAZIV_POSRED: TStringField
      FieldName = 'NAZIV_POSRED'
      Size = 50
    end
    object sqlPosrednikiULICA_POSRED: TStringField
      FieldName = 'ULICA_POSRED'
      Size = 30
    end
    object sqlPosrednikiPOSTA_POSRED: TStringField
      FieldName = 'POSTA_POSRED'
      Size = 9
    end
    object sqlPosrednikiKRAJ_POSRED: TStringField
      FieldName = 'KRAJ_POSRED'
      Size = 30
    end
    object sqlPosrednikiDRZAVA_POSRED: TStringField
      FieldName = 'DRZAVA_POSRED'
      Size = 5
    end
    object sqlPosrednikiSTATUS_POSRED: TStringField
      FieldName = 'STATUS_POSRED'
      Size = 30
    end
    object sqlPosrednikiBONUS: TFloatField
      FieldName = 'BONUS'
    end
    object sqlPosrednikiPRIJAVA_ID: TFloatField
      FieldName = 'PRIJAVA_ID'
    end
    object sqlPosrednikiGOST_ID: TFloatField
      FieldName = 'GOST_ID'
    end
    object sqlPosrednikiNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 50
    end
    object sqlPosrednikiNAS_ULICA: TStringField
      FieldName = 'NAS_ULICA'
      Size = 30
    end
    object sqlPosrednikiNAS_POSTA: TStringField
      FieldName = 'NAS_POSTA'
      Size = 9
    end
    object sqlPosrednikiNAS_KRAJ: TStringField
      FieldName = 'NAS_KRAJ'
      Size = 30
    end
    object sqlPosrednikiDRZAVA: TStringField
      FieldName = 'DRZAVA'
      Size = 5
    end
    object sqlPosrednikiSTATUS: TStringField
      FieldName = 'STATUS'
      Size = 30
    end
  end
  object sql_osn: TFDQuery
    OnCalcFields = sqlPosrednikiCalcFields
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'select NAZIV_GOSTA, NAZIV_TIPA, NAZIV_PARTNER,'
      '       Sum(ZNESEK_RACUNA) as Znesek, Sum(Popust) as Popust,'
      '       Sum(NOCITVE) as Nocitve, Sum(PROMET_H) as Promet_H,'
      '       Sum(PROMET_D) as Promet_D,Sum(PROMET_TT) as Promet_TT'
      'from ('
      
        'select Decode(RACUNI.GOST_ID,0,RACUNI.NAZIV_GOST,GOST.NAZIV) as ' +
        'NAZIV_GOSTA,'
      
        '       TIP_GOST.NAZIV as NAZIV_TIPA,PARTNER.NAZIV as NAZIV_PARTN' +
        'ER,'
      '       RACUNI.ZNESEK_RACUNA,RACUNI.DOLG_RACUNA,'
      
        '       (nvl(RACUNI.VR_PROC_POPUST_1,0)+nvl(RACUNI.VR_PROC_POPUST' +
        '_2,0)+'
      
        '        nvl(RACUNI.VR_PROC_POPUST_3,0)+nvl(RACUNI.VR_PROC_POPUST' +
        '_4,0)+'
      
        '        nvl(RACUNI.ZNESEK_POPUST_1,0)+nvl(RACUNI.ZNESEK_POPUST_2' +
        ',0)+'
      
        '        nvl(RACUNI.ZNESEK_POPUST_3,0)+nvl(RACUNI.ZNESEK_POPUST_4' +
        ',0)) as Popust,'
      
        '       nvl(S.NOCITVE,0) as NOCITVE,nvl(S.PROMET_H,0) as PROMET_H' +
        ','
      
        '       nvl(S.PROMET_D,0) as PROMET_D,nvl(S.PROMET_TT,0) as PROME' +
        'T_TT'
      'from RACUNI, GOST, PRIJAVA, TIP_GOST, PARTNER,'
      '  (select RACUN_STORITVE.RACUN_ID,RACUN_STORITVE.RACUN_ZAP,'
      
        '          sum(decode(RACUN_STORITVE.VRSTA_STORITVE,3,RACUN_STORI' +
        'TVE.KOLICINA,0)) as Nocitve,'
      
        '          sum(decode(RACUN_STORITVE.VRSTA_STORITVE,3,RACUN_STORI' +
        'TVE.KOLICINA*RACUN_STORITVE.CENA_SIT,0)) as Promet_H,'
      
        '          sum(decode(sign(RACUN_STORITVE.VRSTA_STORITVE-4),1,RAC' +
        'UN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT,0)) as Promet_D,'
      
        '          sum(decode(RACUN_STORITVE.VRSTA_STORITVE,4,RACUN_STORI' +
        'TVE.KOLICINA*RACUN_STORITVE.CENA_SIT,0)) as Promet_TT'
      '   from RACUN_STORITVE'
      '   where RACUN_STORITVE.STATUS <> 3'
      '   group by RACUN_STORITVE.RACUN_ID,RACUN_STORITVE.RACUN_ZAP) S'
      'where RACUNI.GOST_ID = GOST.GOST_ID(+)'
      '  and RACUNI.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID(+)'
      '  and PRIJAVA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+)'
      '  and RACUNI.PARTNER_ID = PARTNER.PARTNER_ID(+)'
      '  and RACUNI.RACUN_ID = S.RACUN_ID(+)'
      '  and RACUNI.RACUN_ZAP = S.RACUN_ZAP(+)'
      '  and RACUNI.STATUS <> 3'
      '  and RACUNI.OBRAT_ID = :Obrat'
      '  and RACUNI.DATUM_RACUNA >= :Dat_od'
      '  and RACUNI.DATUM_RACUNA <= :Dat_do'
      ') Rac')
    Left = 720
    Top = 36
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
      end
      item
        Name = 'Dat_od'
        DataType = ftDateTime
      end
      item
        Name = 'Dat_do'
        DataType = ftDateTime
      end>
  end
end
