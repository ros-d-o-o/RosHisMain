object frmDodajStor: TfrmDodajStor
  Left = 448
  Top = 93
  Caption = 'Dodajanje Storitve'
  ClientHeight = 419
  ClientWidth = 404
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  KeyPreview = True
  Position = poScreenCenter
  OnActivate = FormActivate
  OnCloseQuery = FormCloseQuery
  OnKeyPress = FormKeyPress
  TextHeight = 16
  object ScrollBox1: TScrollBox
    Left = 0
    Top = 89
    Width = 404
    Height = 270
    Align = alClient
    TabOrder = 0
    object Label3: TLabel
      Left = 8
      Top = 55
      Width = 58
      Height = 16
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Koli'#269'ina'
      FocusControl = DBEditKOLICINA
    end
    object Label4: TLabel
      Left = 8
      Top = 87
      Width = 58
      Height = 16
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Cena'
      FocusControl = DBEditCENA
    end
    object Label5: TLabel
      Left = 8
      Top = 118
      Width = 58
      Height = 16
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Znesek'
      FocusControl = DBEditZNESEK
    end
    object Label6: TLabel
      Left = 8
      Top = 24
      Width = 58
      Height = 16
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Naziv'
    end
    object Label1: TLabel
      Left = 168
      Top = 87
      Width = 21
      Height = 16
      Caption = 'SIT'
    end
    object Label2: TLabel
      Left = 168
      Top = 118
      Width = 21
      Height = 16
      Caption = 'SIT'
    end
    object Label7: TLabel
      Left = 260
      Top = 87
      Width = 12
      Height = 16
      Caption = '%'
    end
    object lblCrta: TLabel
      Left = 200
      Top = 87
      Width = 12
      Height = 16
      Caption = '---'
      Visible = False
    end
    object Label25: TLabel
      Left = 8
      Top = 148
      Width = 58
      Height = 20
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Str.mesto'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object DBEditKOLICINA: TDBEdit
      Left = 72
      Top = 51
      Width = 90
      Height = 24
      DataField = 'KOLICINA'
      DataSource = dmOdjava.dsRacuni_stor
      TabOrder = 1
      OnExit = DBEditKOLICINAExit
    end
    object DBEditCENA: TDBEdit
      Left = 72
      Top = 83
      Width = 90
      Height = 24
      DataField = 'CENA_VLT'
      DataSource = dmOdjava.dsRacuni_stor
      TabOrder = 2
      OnExit = DBEditCENAExit
    end
    object DBEditZNESEK: TDBEdit
      Left = 72
      Top = 114
      Width = 90
      Height = 24
      DataField = 'ZnesekStor_VLT'
      DataSource = dmOdjava.dsRacuni_stor
      Enabled = False
      TabOrder = 4
    end
    object DBEditNaivStor: TDBEdit
      Left = 72
      Top = 20
      Width = 230
      Height = 24
      TabStop = False
      DataField = 'NazivStoritve'
      DataSource = dmOdjava.dsRacuni_stor
      TabOrder = 0
    end
    object edProcent: TEdit
      Left = 216
      Top = 83
      Width = 37
      Height = 24
      TabOrder = 3
      OnExit = edProcentExit
    end
    object Panel1: TPanel
      Left = 0
      Top = 283
      Width = 408
      Height = 46
      Align = alBottom
      BevelOuter = bvLowered
      TabOrder = 8
      object Label12: TLabel
        Left = 12
        Top = 12
        Width = 55
        Height = 16
        Alignment = taRightJustify
        AutoSize = False
        Caption = 'Start'
      end
      object Label8: TLabel
        Left = 244
        Top = 12
        Width = 70
        Height = 16
        Caption = 'F2 - Termini'
      end
      object DatStart: TwwDBDateTimePicker
        Left = 72
        Top = 8
        Width = 90
        Height = 24
        CalendarAttributes.Font.Charset = DEFAULT_CHARSET
        CalendarAttributes.Font.Color = clWindowText
        CalendarAttributes.Font.Height = -11
        CalendarAttributes.Font.Name = 'MS Sans Serif'
        CalendarAttributes.Font.Style = []
        DataField = 'DATUM'
        DataSource = dmOdjava.dsRacuni_stor
        Epoch = 1950
        ShowButton = True
        TabOrder = 0
        UnboundDataType = wwDTEdtDate
        DisplayFormat = 'DD.MM.YYYY'
        OnKeyDown = DatStartKeyDown
      end
      object UraStart: TwwDBDateTimePicker
        Left = 168
        Top = 8
        Width = 65
        Height = 24
        CalendarAttributes.Font.Charset = DEFAULT_CHARSET
        CalendarAttributes.Font.Color = clWindowText
        CalendarAttributes.Font.Height = -11
        CalendarAttributes.Font.Name = 'MS Sans Serif'
        CalendarAttributes.Font.Style = []
        DataField = 'DATUM'
        DataSource = dmOdjava.dsRacuni_stor
        Epoch = 1950
        ShowButton = True
        TabOrder = 1
        UnboundDataType = wwDTEdtTime
        DisplayFormat = 'hh:mm'
        OnKeyDown = DatStartKeyDown
      end
    end
    object StrM_naziv: TEdit
      Left = 168
      Top = 145
      Width = 240
      Height = 24
      Enabled = False
      TabOrder = 6
      Text = 'StrM_naziv'
    end
    object StrM: TDBEdit
      Left = 72
      Top = 145
      Width = 90
      Height = 24
      DataField = 'STR_MESTO_ID'
      DataSource = dmOdjava.dsRacuni_stor
      TabOrder = 5
      OnExit = StrMExit
      OnKeyDown = StrMKeyDown
    end
    object Panel3: TPanel
      Left = 0
      Top = 237
      Width = 408
      Height = 46
      Align = alBottom
      BevelOuter = bvLowered
      TabOrder = 7
      object Label13: TLabel
        Left = 9
        Top = 12
        Width = 58
        Height = 16
        Alignment = taRightJustify
        AutoSize = False
        Caption = 'Bon / rez.'
      end
      object Label14: TLabel
        Left = 216
        Top = 12
        Width = 91
        Height = 16
        Caption = 'F2 - rezervacija'
      end
      object DBEdit1: TDBEdit
        Left = 72
        Top = 8
        Width = 140
        Height = 24
        DataField = 'BON_ID'
        DataSource = dmOdjava.dsRacuni_stor
        TabOrder = 0
        OnExit = DBEdit1Exit
        OnKeyDown = DBEdit1KeyDown
      end
    end
    object Panel4: TPanel
      Left = 0
      Top = 169
      Width = 408
      Height = 68
      Align = alBottom
      BevelOuter = bvLowered
      TabOrder = 9
      object Label15: TLabel
        Left = 9
        Top = 39
        Width = 58
        Height = 16
        Alignment = taRightJustify
        AutoSize = False
        Caption = 'Opis'
      end
      object Label16: TLabel
        Left = 12
        Top = 10
        Width = 58
        Height = 16
        Alignment = taRightJustify
        AutoSize = False
        Caption = #352'tevilka'
      end
      object DBEdit2: TDBEdit
        Left = 72
        Top = 35
        Width = 140
        Height = 24
        DataField = 'BON_ID'
        DataSource = dmOdjava.dsRacuni_stor
        TabOrder = 1
        OnExit = DBEdit1Exit
        OnKeyDown = DBEdit1KeyDown
      end
      object edStBona: TcxMaskEdit
        Left = 72
        Top = 6
        Properties.AutoSelect = False
        Properties.EditMask = '\50000000;1;_'
        Properties.MaxLength = 0
        Style.BorderStyle = ebsUltraFlat
        TabOrder = 0
        Text = '51      '
        OnEnter = edStBonaEnter
        OnExit = edStBonaExit
        Width = 140
      end
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 400
    Width = 404
    Height = 19
    Panels = <>
  end
  object pnlGumbi: TPanel
    Left = 0
    Top = 359
    Width = 404
    Height = 41
    Align = alBottom
    TabOrder = 2
    object btnRampe: TSpeedButton
      Left = 288
      Top = 8
      Width = 101
      Height = 25
      Caption = 'Palisada'
      Glyph.Data = {
        36040000424D3604000000000000360000002800000010000000100000000100
        2000000000000004000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000009A5B
        14ABE4871EFEE5881EFFE5881EFFE5881EFFE5881EFFE5881EFFE5881EFFE588
        1EFFE5881EFFE5881EFFE5881EFFE4871EFE9A5B14AB0000000000000000E487
        1EFEE5881EFFE5881EFFE5881EFFE5881EFFE5881EFFE5881EFFE5881EFFE588
        1EFFE5881EFFE5881EFFE5881EFFE5881EFFE4871EFE0000000000000000E588
        1EFFE5881EFFE5881EFFEFBF89FFFAFAFAFFEFBF89FFE5881EFFE5881EFFE588
        1EFFE5881EFFE5881EFFE5881EFFE5881EFFE5881EFF0000000000000000E588
        1EFFE5881EFFE5881EFFF0C18CFFFAFAFAFFF0C18CFFE5881EFFE5881EFFE588
        1EFFE5881EFFE5881EFFE5881EFFE5881EFFE5881EFF0000000000000000E588
        1EFFE5881EFFE5881EFFF0C18CFFFAFAFAFFF0C18CFFE5881EFFE5881EFFE588
        1EFFE5881EFFE5881EFFE5881EFFE5881EFFE5881EFF0000000000000000E588
        1EFFE5881EFFE5881EFFF0C18CFFFAFAFAFFF0C18CFFE5881EFFE5881EFFE588
        1EFFE5881EFFE5881EFFE5881EFFE5881EFFE5881EFF0000000000000000E588
        1EFFE5881EFFE5881EFFF0C18CFFFAFAFAFFFAFAFAFFFAFAFAFFFAF9F8FFF6E4
        D0FFEAA454FFE5881EFFE5881EFFE5881EFFE5881EFF0000000000000000E588
        1EFFE5881EFFE5881EFFF0C18CFFFAFAFAFFFAFAFAFFFAFAFAFFFAFAFAFFFAFA
        FAFFF9F5F1FFE79638FFE5881EFFE5881EFFE5881EFF0000000000000000E588
        1EFFE5881EFFE5881EFFF0C18CFFFAFAFAFFF0C18CFFE5881EFFE58B23FFF4D7
        B7FFFAFAFAFFEEBA7FFFE5881EFFE5881EFFE5881EFF0000000000000000E588
        1EFFE5881EFFE5881EFFF0C18CFFFAFAFAFFF0C18CFFE5881EFFE58B23FFF4D7
        B7FFFAFAFAFFEEBA7EFFE5881EFFE5881EFFE5881EFF0000000000000000E588
        1EFFE5881EFFE5881EFFF0C18CFFFAFAFAFFFAFAFAFFFAFAFAFFFAFAFAFFFAFA
        FAFFF9F4EEFFE79435FFE5881EFFE5881EFFE5881EFF0000000000000000E588
        1EFFE5881EFFE5881EFFEFBF89FFFAFAFAFFFAFAFAFFFAFAFAFFFAF9F8FFF6E2
        CDFFEAA14FFFE5881EFFE5881EFFE5881EFFE5881EFF0000000000000000E487
        1EFEE5881EFFE5881EFFE5881EFFE5881EFFE5881EFFE5881EFFE5881EFFE588
        1EFFE5881EFFE5881EFFE5881EFFE5881EFFE4871EFE00000000000000009A5B
        14ABE4871EFEE5881EFFE5881EFFE5881EFFE5881EFFE5881EFFE5881EFFE588
        1EFFE5881EFFE5881EFFE5881EFFE4871EFE9A5B14AB00000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000}
      OnClick = btnRampeClick
    end
    object BtnOK: TBitBtn
      Left = 40
      Top = 6
      Width = 75
      Height = 25
      Caption = 'OK'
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
      ModalResult = 1
      NumGlyphs = 2
      TabOrder = 0
    end
    object BtnCancel: TBitBtn
      Left = 176
      Top = 8
      Width = 75
      Height = 25
      Kind = bkCancel
      NumGlyphs = 2
      TabOrder = 1
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 0
    Width = 404
    Height = 89
    Align = alTop
    TabOrder = 1
    object Label9: TLabel
      Left = 10
      Top = 10
      Width = 60
      Height = 16
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Cenika'
    end
    object Label10: TLabel
      Left = 10
      Top = 35
      Width = 60
      Height = 16
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Valuta'
    end
    object Label11: TLabel
      Left = 10
      Top = 60
      Width = 60
      Height = 16
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Storitev'
    end
    object cbVrstaC: TwwDBLookupCombo
      Left = 74
      Top = 8
      Width = 182
      Height = 24
      DropDownAlignment = taLeftJustify
      Selected.Strings = (
        'NAZIV'#9'20'#9'NAZIV'#9'F')
      LookupTable = sqlCeniki
      LookupField = 'NAZIV'
      Style = csDropDownList
      TabOrder = 0
      AutoDropDown = True
      ShowButton = True
      PreciseEditRegion = False
      AllowClearKey = False
      OnChange = cbVrstaCChange
      OnExit = cbVrstaCExit
    end
    object cbValute: TDBLookupComboBox
      Left = 74
      Top = 33
      Width = 100
      Height = 24
      KeyField = 'VALUTA_ID'
      ListField = 'OZNAKA'
      ListSource = dmValutaIzbira.dsValuta
      TabOrder = 2
      OnExit = cbValuteExit
    end
    object edStoritev: TEdit
      Left = 74
      Top = 58
      Width = 100
      Height = 24
      TabOrder = 3
      Text = 'edStoritev'
      OnExit = edStoritevExit
      OnKeyDown = edStoritevKeyDown
    end
    object POGODBA_ID: TEdit
      Left = 262
      Top = 7
      Width = 55
      Height = 24
      TabStop = False
      TabOrder = 1
      Text = 'POGODBA_ID'
      OnExit = POGODBA_IDExit
    end
  end
  object sqlCeniki: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select NAZIV,CENIK_ID'
      'from VRSTA_CENIKA'
      'where VRSTA<=2'
      '  and REC_ZDR=1'
      '  and (CENIK_ID in (999999,999998,:MaxPogCen) OR'
      '       CENIK_ID in (select distinct POGODBA_ID from CENIK'
      '                     where CENIK.OBRAT_ID = :Obrat'
      '                       and CENIK.DAT_VELJ_OD <= :DatDo'
      '                       and CENIK.DAT_VELJ_DO >= :DatOd'
      '                       and CENIK.POGODBA_ID >= :MaxPogCen))'
      'order by NAZIV')
    Left = 224
    Top = 37
    ParamData = <
      item
        Name = 'MaxPogCen'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'Obrat'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DatDo'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DatOd'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end>
    object sqlCenikiNAZIV: TStringField
      DisplayWidth = 20
      FieldName = 'NAZIV'
      Size = 30
    end
    object sqlCenikiCENIK_ID: TFloatField
      FieldName = 'CENIK_ID'
      Visible = False
    end
  end
end
