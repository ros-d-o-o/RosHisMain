object frmMiniBar: TfrmMiniBar
  Left = 142
  Top = 144
  Caption = 'Minibar'
  ClientHeight = 384
  ClientWidth = 838
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  KeyPreview = True
  OldCreateOrder = True
  Position = poScreenCenter
  OnKeyPress = FormKeyPress
  PixelsPerInch = 96
  TextHeight = 16
  object StatusBar1: TStatusBar
    Left = 0
    Top = 365
    Width = 838
    Height = 19
    Panels = <>
  end
  object pnlGlava: TPanel
    Left = 0
    Top = 0
    Width = 838
    Height = 95
    Align = alTop
    TabOrder = 1
    object Label2: TLabel
      Left = 8
      Top = 16
      Width = 33
      Height = 16
      Caption = 'Soba'
    end
    object Label3: TLabel
      Left = 8
      Top = 40
      Width = 66
      Height = 16
      Caption = 'Od datuma'
    end
    object Label4: TLabel
      Left = 8
      Top = 64
      Width = 66
      Height = 16
      Caption = 'Do datuma'
    end
    object EditTelefon: TEdit
      Left = 80
      Top = 12
      Width = 81
      Height = 24
      TabOrder = 0
      Text = 'EditTelefon'
      OnExit = EditTelefonExit
    end
    object EditDatumOd: TMaskEdit
      Left = 80
      Top = 38
      Width = 81
      Height = 21
      AutoSelect = False
      EditMask = '!99/99/0000;1; '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      MaxLength = 10
      ParentFont = False
      TabOrder = 1
      Text = '  /  /    '
      OnExit = EditDatumOdExit
    end
    object EditUraOd: TMaskEdit
      Left = 176
      Top = 38
      Width = 41
      Height = 21
      AutoSelect = False
      EditMask = '00:00;1; '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      MaxLength = 5
      ParentFont = False
      TabOrder = 2
      Text = '  :  '
      OnExit = EditDatumOdExit
    end
    object EditDatumDo: TMaskEdit
      Left = 80
      Top = 62
      Width = 81
      Height = 21
      AutoSelect = False
      EditMask = '!99/99/0000;1; '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      MaxLength = 10
      ParentFont = False
      TabOrder = 3
      Text = '  /  /    '
      OnExit = EditDatumOdExit
    end
    object EditUraDo: TMaskEdit
      Left = 176
      Top = 62
      Width = 41
      Height = 21
      AutoSelect = False
      EditMask = '00:00;1; '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      MaxLength = 5
      ParentFont = False
      TabOrder = 4
      Text = '  :  '
      OnExit = EditDatumOdExit
    end
  end
  object pnlGumbi: TPanel
    Left = 0
    Top = 324
    Width = 838
    Height = 41
    Align = alBottom
    TabOrder = 2
    object Label1: TLabel
      Left = 24
      Top = 12
      Width = 47
      Height = 16
      Caption = 'Koli'#269'ina'
    end
    object Label5: TLabel
      Left = 168
      Top = 12
      Width = 54
      Height = 16
      Caption = 'Vrednost'
    end
    object BitBtn2: TBitBtn
      Left = 544
      Top = 8
      Width = 75
      Height = 25
      Kind = bkCancel
      NumGlyphs = 2
      TabOrder = 1
    end
    object EditKol: TEdit
      Left = 80
      Top = 8
      Width = 49
      Height = 24
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 2
      Text = 'EditKol'
    end
    object EditVred: TEdit
      Left = 232
      Top = 8
      Width = 89
      Height = 24
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 3
      Text = 'EditVred'
    end
    object btnTiskaj: TBitBtn
      Left = 460
      Top = 8
      Width = 75
      Height = 25
      Caption = '&Tiskaj'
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
    end
  end
  object grdImpulzi: TDBGrid
    Left = 0
    Top = 95
    Width = 838
    Height = 229
    Align = alClient
    BorderStyle = bsNone
    DataSource = dmMiniBar
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 3
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -13
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    OnDblClick = grdImpulziDblClick
    OnKeyDown = grdImpulziKeyDown
    Columns = <
      item
        Expanded = False
        FieldName = 'PROSTOR_ID'
        Width = 57
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DATUM'
        Width = 94
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'STORITEV_ID'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NAZIV'
        Width = 293
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'KOLICINA'
        Width = 88
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'CENA'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Vrednost'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'OznakaStatus'
        Width = 42
        Visible = True
      end>
  end
  object sqlMiniBar: TFDQuery
    OnCalcFields = sqlMiniBarCalcFields
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select cast(MB.MINIBAR_ID as float) MINIBAR_ID, '
      '       MB.OBRAT_ID, MB.PROSTOR_ID, MB.DATUM,'
      '       MB.VRSTA_STORITVE, MB.STORITEV_ID, MB.KOLICINA,'
      '       MB.OSEBA_ID, MB.PRIJAVA_ID, MB.STATUS,'
      '       S.NAZIV,'
      '       C.CENA, C.CENIK_AI '
      'from MINIBAR MB'
      
        '     left outer join STORITEV S on MB.VRSTA_STORITVE = S.VRSTA_S' +
        'TORITVE'
      
        '                               and MB.STORITEV_ID = S.STORITEV_I' +
        'D'
      '     left outer join (select CENIK.VRSTA_STORITVE, '
      '                             CENIK.STORITEV_ID,'
      '                             CENIK_VR.CENA as CENA,'
      '                             CENIK.CENIK_AI '
      '                        from CENIK_VR,CENIK '
      
        '                       where CENIK_VR.SES_CENIK_AI = CENIK.CENIK' +
        '_AI'
      '                         and CENIK_VR.VALUTA_ID = :Val'
      '                         and CENIK.POGODBA_ID = :Pog'
      '                         and CENIK.OBRAT_ID = :Obrat'
      
        '                         and CENIK.DAT_VELJ_OD = (select MAX(DAT' +
        '_VELJ_OD) from CENIK'
      
        '                                                   where DAT_VEL' +
        'J_OD <= :Danes'
      
        '                                                     and OBRAT_I' +
        'D=:Obrat'
      
        '                                                     and POGODBA' +
        '_ID=:Pog)) C on MB.VRSTA_STORITVE = C.VRSTA_STORITVE'
      
        '                                                                ' +
        '            and MB.STORITEV_ID = C.STORITEV_ID'
      'where (coalesce(MB.PRIJAVA_ID,0) = 0 OR MB.STATUS=1)'
      '  and MB.OBRAT_ID = :Obrat'
      '  and MB.PROSTOR_ID = :Soba'
      '  and MB.DATUM >= :OdDat '
      '  and MB.DATUM <= :DoDat  '
      '')
    Left = 602
    Top = 36
    ParamData = <
      item
        Name = 'Val'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'Pog'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'Danes'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'Soba'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'OdDat'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 35796d
      end
      item
        Name = 'DoDat'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 36161d
      end>
    object sqlMiniBarOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
    end
    object sqlMiniBarPROSTOR_ID: TFloatField
      DisplayLabel = 'Soba'
      FieldName = 'PROSTOR_ID'
    end
    object sqlMiniBarDATUM: TDateTimeField
      DisplayLabel = 'Datum'
      FieldName = 'DATUM'
    end
    object sqlMiniBarVRSTA_STORITVE: TFloatField
      FieldName = 'VRSTA_STORITVE'
    end
    object sqlMiniBarSTORITEV_ID: TFloatField
      DisplayLabel = 'Storitev'
      FieldName = 'STORITEV_ID'
    end
    object sqlMiniBarKOLICINA: TFloatField
      DisplayLabel = 'Koli'#269'ina'
      FieldName = 'KOLICINA'
    end
    object sqlMiniBarOSEBA_ID: TFloatField
      FieldName = 'OSEBA_ID'
    end
    object sqlMiniBarPRIJAVA_ID: TFloatField
      FieldName = 'PRIJAVA_ID'
    end
    object sqlMiniBarNAZIV: TStringField
      DisplayLabel = 'Naziv storitve'
      FieldName = 'NAZIV'
      Size = 30
    end
    object sqlMiniBarCENA: TFloatField
      DisplayLabel = 'Cena'
      FieldName = 'CENA'
    end
    object sqlMiniBarCENIK_AI: TFloatField
      FieldName = 'CENIK_AI'
    end
    object sqlMiniBarVrednost: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Vrednost'
      Calculated = True
    end
    object sqlMiniBarOznakaStatus: TStringField
      DisplayLabel = 'Status'
      FieldKind = fkCalculated
      FieldName = 'OznakaStatus'
      Calculated = True
    end
    object sqlMiniBarSTATUS: TFloatField
      FieldName = 'STATUS'
    end
    object sqlMiniBarMINIBAR_ID: TFloatField
      FieldName = 'MINIBAR_ID'
    end
  end
  object dmMiniBar: TDataSource
    DataSet = sqlMiniBar
    Left = 668
    Top = 36
  end
end
