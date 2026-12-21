object dlgRezerv_obroki: TdlgRezerv_obroki
  Left = 322
  Top = 173
  BorderIcons = [biSystemMenu]
  Caption = 'Obroki rezervacije'
  ClientHeight = 279
  ClientWidth = 467
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  KeyPreview = True
  OldCreateOrder = True
  Position = poScreenCenter
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 246
    Width = 467
    Height = 33
    Align = alBottom
    TabOrder = 0
    object btnBrisanjeSobe: TSpeedButton
      Left = 93
      Top = 4
      Width = 70
      Height = 25
      Caption = 'Brisanje'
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
      OnClick = btnBrisanjeSobeClick
    end
    object btnPonastavi: TSpeedButton
      Left = 14
      Top = 4
      Width = 78
      Height = 25
      Caption = 'Ponastavi'
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000010000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00555555555555
        555555FFFFFFFFFF5F5557777777777505555777777777757F55555555555555
        055555555555FF5575F555555550055030555555555775F7F7F55555550FB000
        005555555575577777F5555550FB0BF0F05555555755755757F555550FBFBF0F
        B05555557F55557557F555550BFBF0FB005555557F55575577F555500FBFBFB0
        305555577F555557F7F5550E0BFBFB003055557575F55577F7F550EEE0BFB0B0
        305557FF575F5757F7F5000EEE0BFBF03055777FF575FFF7F7F50000EEE00000
        30557777FF577777F7F500000E05555BB05577777F75555777F5500000555550
        3055577777555557F7F555000555555999555577755555577755}
      NumGlyphs = 2
      OnClick = btnPonastaviClick
    end
    object btnCancel: TBitBtn
      Left = 373
      Top = 4
      Width = 75
      Height = 25
      Kind = bkClose
      NumGlyphs = 2
      TabOrder = 0
    end
  end
  object mreza: TwwDBGrid
    Left = 0
    Top = 0
    Width = 467
    Height = 246
    Selected.Strings = (
      'DATUM'#9'16'#9'Datum'#9'F'
      'KOLICINA_Z'#9'10'#9'Zajtrki'#9'F'
      'KOLICINA_K'#9'10'#9'Kosila'#9'F'
      'KOLICINA_V'#9'10'#9'Ve'#269'erje'#9'F')
    IniAttributes.Delimiter = ';;'
    IniAttributes.UnicodeIniFile = False
    TitleColor = clBtnFace
    FixedCols = 0
    ShowHorzScrollBar = True
    EditControlOptions = [ecoSearchOwnerForm, ecoDisableDateTimePicker]
    Align = alClient
    BorderStyle = bsNone
    DataSource = dsObroki
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    KeyOptions = []
    Options = [dgEditing, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit, dgWordWrap]
    ParentFont = False
    TabOrder = 1
    TitleAlignment = taLeftJustify
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -13
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    TitleLines = 1
    TitleButtons = False
  end
  object sqlObroki: TFDQuery
    ConnectionName = 'DBRECEPC'
    UpdateOptions.KeyFields = 'REZERVACIJA_ID;DOLOCILO_ID;DATUM'
    SQL.Strings = (
      'select REZERVACIJA_ID, DOLOCILO_ID,'
      '       DATUM,KOLICINA_Z,KOLICINA_K,KOLICINA_V,'
      '       STORITEV_ID_Z,STORITEV_ID_K,STORITEV_ID_V,'
      '       DIETA,FLAMBE,DIETA_ID'
      'from PRIJAVA_OBROKI'
      'where REZERVACIJA_ID=:Rez'
      '  and DOLOCILO_ID=:Dol'
      'order by DATUM'
      '')
    Left = 40
    Top = 60
    ParamData = <
      item
        Name = 'Rez'
        DataType = ftInteger
        ParamType = ptInput
        Value = 2696
      end
      item
        Name = 'Dol'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end>
    object sqlObrokiDATUM: TDateTimeField
      DisplayLabel = 'Datum'
      DisplayWidth = 16
      FieldName = 'DATUM'
      ReadOnly = True
    end
    object sqlObrokiKOLICINA_Z: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Zajtrki'
      DisplayWidth = 10
      FieldName = 'KOLICINA_Z'
    end
    object sqlObrokiKOLICINA_K: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Kosila'
      DisplayWidth = 10
      FieldName = 'KOLICINA_K'
    end
    object sqlObrokiKOLICINA_V: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Ve'#269'erje'
      DisplayWidth = 10
      FieldName = 'KOLICINA_V'
    end
    object sqlObrokiSTORITEV_ID_Z: TFloatField
      DisplayWidth = 10
      FieldName = 'STORITEV_ID_Z'
      Visible = False
    end
    object sqlObrokiSTORITEV_ID_K: TFloatField
      DisplayWidth = 10
      FieldName = 'STORITEV_ID_K'
      Visible = False
    end
    object sqlObrokiSTORITEV_ID_V: TFloatField
      FieldName = 'STORITEV_ID_V'
      Visible = False
    end
    object sqlObrokiDIETA: TStringField
      FieldName = 'DIETA'
      Visible = False
      Size = 1
    end
    object sqlObrokiFLAMBE: TStringField
      FieldName = 'FLAMBE'
      Visible = False
      Size = 1
    end
    object sqlObrokiDIETA_ID: TFloatField
      FieldName = 'DIETA_ID'
      Visible = False
    end
    object sqlObrokiREZERVACIJA_ID: TFloatField
      FieldName = 'REZERVACIJA_ID'
      Origin = 'REZERVACIJA_ID'
    end
    object sqlObrokiDOLOCILO_ID: TFloatField
      FieldName = 'DOLOCILO_ID'
      Origin = 'DOLOCILO_ID'
    end
  end
  object dsObroki: TwwDataSource
    DataSet = sqlObroki
    Left = 40
    Top = 116
  end
end
