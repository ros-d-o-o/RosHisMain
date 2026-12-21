object dlgStatSobe: TdlgStatSobe
  Left = 437
  Top = 175
  Caption = 'Status sobe'
  ClientHeight = 321
  ClientWidth = 470
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = True
  Position = poScreenCenter
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 16
  object pnlGumbi: TPanel
    Left = 0
    Top = 280
    Width = 470
    Height = 41
    Align = alBottom
    TabOrder = 0
    object BitBtn1: TBitBtn
      Left = 170
      Top = 8
      Width = 75
      Height = 25
      Caption = 'OK'
      ModalResult = 1
      TabOrder = 0
      Glyph.Data = {
        DE010000424DDE01000000000000760000002800000024000000120000000100
        0400000000006801000000000000000000001000000010000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        3333333333333333333333330000333333333333333333333333F33333333333
        00003333344333333333333333388F3333333333000033334224333333333333
        338338F3333333330000333422224333333333333833338F3333333300003342
        222224333333333383333338F3333333000034222A22224333333338F338F333
        8F33333300003222A3A2224333333338F3838F338F33333300003A2A333A2224
        33333338F83338F338F33333000033A33333A222433333338333338F338F3333
        0000333333333A222433333333333338F338F33300003333333333A222433333
        333333338F338F33000033333333333A222433333333333338F338F300003333
        33333333A222433333333333338F338F00003333333333333A22433333333333
        3338F38F000033333333333333A223333333333333338F830000333333333333
        333A333333333333333338330000333333333333333333333333333333333333
        0000}
      NumGlyphs = 2
    end
    object BitBtn2: TBitBtn
      Left = 266
      Top = 8
      Width = 75
      Height = 25
      TabOrder = 1
      Kind = bkCancel
    end
  end
  object pnlGlava: TPanel
    Left = 0
    Top = 0
    Width = 470
    Height = 41
    Align = alTop
    Caption = 'Podatki o sobi'
    TabOrder = 1
  end
  object ScrollBox1: TScrollBox
    Left = 0
    Top = 41
    Width = 470
    Height = 239
    Align = alClient
    TabOrder = 2
    object Panel1: TPanel
      Left = 0
      Top = 0
      Width = 450
      Height = 80
      Align = alTop
      BevelOuter = bvNone
      TabOrder = 0
      object Label1: TLabel
        Left = 14
        Top = 20
        Width = 82
        Height = 16
        Caption = #352'tevilka sobe'
        FocusControl = DBEdit1
      end
      object Label3: TLabel
        Left = 14
        Top = 51
        Width = 37
        Height = 16
        Caption = 'Status'
      end
      object btnNeuporabna: TSpeedButton
        Left = 283
        Top = 47
        Width = 170
        Height = 25
        Hint = 'Preklop statusa neuporabne sobe'
        AllowAllUp = True
        GroupIndex = 1
        Caption = 'Postavi v neuporabno'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        Glyph.Data = {
          76010000424D7601000000000000760000002800000020000000100000000100
          0400000000000001000000000000000000001000000010000000000000000000
          800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
          333333333333333333333333333333333333333FFF33FF333FFF339993370733
          999333777FF37FF377733339993000399933333777F777F77733333399970799
          93333333777F7377733333333999399933333333377737773333333333990993
          3333333333737F73333333333331013333333333333777FF3333333333910193
          333333333337773FF3333333399000993333333337377737FF33333399900099
          93333333773777377FF333399930003999333337773777F777FF339993370733
          9993337773337333777333333333333333333333333333333333333333333333
          3333333333333333333333333333333333333333333333333333}
        NumGlyphs = 2
        ParentFont = False
        ParentShowHint = False
        ShowHint = True
        OnClick = btnNeuporabnaClick
      end
      object DBEdit1: TDBEdit
        Left = 112
        Top = 16
        Width = 50
        Height = 24
        DataField = 'PROSTOR_ID'
        DataSource = dsSoba
        ReadOnly = True
        TabOrder = 0
      end
      object DBEdit7: TDBEdit
        Left = 172
        Top = 16
        Width = 281
        Height = 24
        DataField = 'NazivTipaSobe'
        DataSource = dsSoba
        TabOrder = 1
      end
      object cmbStatus: TwwDBComboBox
        Left = 112
        Top = 47
        Width = 167
        Height = 24
        ShowButton = True
        Style = csDropDownList
        MapList = True
        AllowClearKey = False
        DataField = 'STATUS_PROSTOR'
        DataSource = dsSoba
        DropDownCount = 8
        ItemHeight = 0
        Items.Strings = (
          'Prosta'#9'0'
          'Zasedena'#9'1'
          'Neo'#269'i'#353#269'ena'#9'2'
          'Neuporabna'#9'3')
        Sorted = False
        TabOrder = 2
        UnboundDataType = wwDefault
        OnEnter = cmbStatusEnter
        OnExit = cmbStatusExit
      end
    end
    object pnlNeuporabna: TPanel
      Left = 0
      Top = 80
      Width = 450
      Height = 68
      Align = alTop
      BevelOuter = bvLowered
      BorderStyle = bsSingle
      TabOrder = 1
      ExplicitWidth = 449
      object Label2: TLabel
        Left = 189
        Top = 11
        Width = 19
        Height = 16
        Caption = 'do '
        FocusControl = DBEdit2
      end
      object Label7: TLabel
        Left = 12
        Top = 36
        Width = 53
        Height = 16
        Caption = 'Opomba'
        FocusControl = DBEdit3
      end
      object Label8: TLabel
        Left = 12
        Top = 9
        Width = 98
        Height = 16
        Caption = 'Neuporabna od '
        FocusControl = DBEdit8
      end
      object DBEdit2: TDBEdit
        Left = 212
        Top = 7
        Width = 74
        Height = 24
        AutoSelect = False
        Color = clInfoBk
        DataField = 'DAT_NEUPORAB_DO'
        DataSource = dsSoba
        TabOrder = 1
      end
      object DBEdit3: TDBEdit
        Left = 110
        Top = 32
        Width = 340
        Height = 24
        Color = clInfoBk
        DataField = 'OPOMBA'
        DataSource = dsSoba
        TabOrder = 2
      end
      object DBEdit8: TDBEdit
        Left = 110
        Top = 5
        Width = 74
        Height = 24
        AutoSelect = False
        Color = clInfoBk
        DataField = 'DAT_NEUPORAB_OD'
        DataSource = dsSoba
        TabOrder = 0
      end
    end
    object Panel3: TPanel
      Left = 0
      Top = 148
      Width = 450
      Height = 93
      Align = alBottom
      BevelOuter = bvNone
      TabOrder = 2
      ExplicitWidth = 449
      object Label4: TLabel
        Left = 14
        Top = 10
        Width = 67
        Height = 16
        Caption = 'Nadstropje'
        FocusControl = DBEdit4
      end
      object Label5: TLabel
        Left = 14
        Top = 37
        Width = 58
        Height = 16
        Caption = 'Opis lege'
        FocusControl = DBEdit5
      end
      object Label6: TLabel
        Left = 14
        Top = 64
        Width = 49
        Height = 16
        Caption = 'Oprema'
        FocusControl = DBEdit6
      end
      object DBEdit4: TDBEdit
        Left = 112
        Top = 6
        Width = 50
        Height = 24
        DataField = 'NADSTROPJE'
        DataSource = dsSoba
        TabOrder = 0
      end
      object DBEdit5: TDBEdit
        Left = 112
        Top = 33
        Width = 340
        Height = 24
        DataField = 'OPIS_LEGE'
        DataSource = dsSoba
        TabOrder = 1
      end
      object DBEdit6: TDBEdit
        Left = 112
        Top = 60
        Width = 340
        Height = 24
        DataField = 'OPREMA'
        DataSource = dsSoba
        TabOrder = 2
      end
    end
  end
  object sqlSoba: TFDQuery
    OnCalcFields = sqlSobaCalcFields
    ConnectionName = 'DBRECEPC'
    UpdateOptions.RequestLive = True
    SQL.Strings = (
      'select * from PROSTOR'
      'where VRSTA_PROSTORA<=1 and'
      '      OBRAT_ID=:Obr and'
      '      PROSTOR_ID=:Soba')
    ValidateWithMask = True
    Left = 302
    Top = 8
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Obr'
        ParamType = ptUnknown
        Value = 2101011
      end
      item
        DataType = ftInteger
        Name = 'Soba'
        ParamType = ptUnknown
        Value = 101
      end>
    object sqlSobaOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'

    end
    object sqlSobaVRSTA_PROSTORA: TFloatField
      FieldName = 'VRSTA_PROSTORA'

    end
    object sqlSobaPROSTOR_ID: TFloatField
      Alignment = taLeftJustify
      FieldName = 'PROSTOR_ID'

    end
    object sqlSobaTIP_PROSTOR_ID: TFloatField
      FieldName = 'TIP_PROSTOR_ID'

    end
    object sqlSobaSTATUS_PROSTOR: TFloatField
      FieldName = 'STATUS_PROSTOR'

    end
    object sqlSobaNADSTROPJE: TFloatField
      Alignment = taLeftJustify
      FieldName = 'NADSTROPJE'

      ReadOnly = True
    end
    object sqlSobaOPIS_LEGE: TStringField
      FieldName = 'OPIS_LEGE'

      ReadOnly = True
      Size = 30
    end
    object sqlSobaOPREMA: TStringField
      FieldName = 'OPREMA'

      ReadOnly = True
      Size = 30
    end
    object sqlSobaBIVANJE: TFloatField
      FieldName = 'BIVANJE'

    end
    object sqlSobaTEL: TFloatField
      FieldName = 'TEL'

    end
    object sqlSobaKAPACITETA: TFloatField
      FieldName = 'KAPACITETA'

    end
    object sqlSobaNazivTipaSobe: TStringField
      FieldKind = fkCalculated
      FieldName = 'NazivTipaSobe'
      Calculated = True
    end
    object sqlSobaDAT_NEUPORAB_OD: TDateTimeField
      FieldName = 'DAT_NEUPORAB_OD'

      EditMask = '!90/90/0000;1;_'
    end
    object sqlSobaDAT_NEUPORAB_DO: TDateTimeField
      FieldName = 'DAT_NEUPORAB_DO'

      EditMask = '!90/90/0000;1;_'
    end
    object sqlSobaRAJON: TStringField
      FieldName = 'RAJON'

      Size = 5
    end
    object sqlSobaOPOMBA: TStringField
      FieldName = 'OPOMBA'

      Size = 100
    end
    object sqlSobaSTATUS_Z: TFloatField
      FieldName = 'STATUS_Z'

    end
    object sqlSobaSTATUS_N: TFloatField
      FieldName = 'STATUS_N'

    end
  end
  object dsSoba: TwwDataSource
    DataSet = sqlSoba
    Left = 376
    Top = 13
  end
end
