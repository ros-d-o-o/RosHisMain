object frmSobarice: TfrmSobarice
  Left = 48
  Top = 51
  Caption = 'Poro'#269'ilo sobarici'
  ClientHeight = 571
  ClientWidth = 1144
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poScreenCenter
  WindowState = wsMaximized
  TextHeight = 13
  object StatusBar1: TStatusBar
    Left = 0
    Top = 552
    Width = 1144
    Height = 19
    Panels = <>
    ExplicitTop = 551
    ExplicitWidth = 1140
  end
  object pnlGlava: TPanel
    Left = 0
    Top = 0
    Width = 1144
    Height = 201
    Align = alTop
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    ExplicitWidth = 1140
    object Label2: TLabel
      Left = 27
      Top = 42
      Width = 80
      Height = 13
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Obrat:'
    end
    object Label3: TLabel
      Left = 27
      Top = 121
      Width = 80
      Height = 13
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Od datuma:'
    end
    object Label4: TLabel
      Left = 227
      Top = 121
      Width = 67
      Height = 16
      Caption = 'Do datuma:'
    end
    object Label5: TLabel
      Left = 243
      Top = 91
      Width = 51
      Height = 16
      Caption = 'Do sobe:'
    end
    object Label6: TLabel
      Left = 27
      Top = 94
      Width = 80
      Height = 13
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Od sobe:'
    end
    object Label7: TLabel
      Left = 11
      Top = 148
      Width = 97
      Height = 17
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Oblika pregleda:'
    end
    object Label8: TLabel
      Left = 65
      Top = 178
      Width = 44
      Height = 13
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Prikaz:'
    end
    object Label13: TLabel
      Left = 39
      Top = 68
      Width = 68
      Height = 24
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Kategorija:'
    end
    object rgPrikaz: TRadioGroup
      Left = 113
      Top = 171
      Width = 295
      Height = 26
      Columns = 2
      DefaultHeaderFont = False
      HeaderFont.Charset = DEFAULT_CHARSET
      HeaderFont.Color = clWindowText
      HeaderFont.Height = -1
      HeaderFont.Name = 'Tahoma'
      HeaderFont.Style = []
      ItemIndex = 0
      Items.Strings = (
        'Zasedene sobe'
        'Vse sobe')
      TabOrder = 7
    end
    object rgOblika: TRadioGroup
      Left = 113
      Top = 144
      Width = 295
      Height = 26
      Columns = 2
      DefaultHeaderFont = False
      HeaderFont.Charset = DEFAULT_CHARSET
      HeaderFont.Color = clWindowText
      HeaderFont.Height = -1
      HeaderFont.Name = 'Tahoma'
      HeaderFont.Style = []
      ItemIndex = 0
      Items.Strings = (
        'Po sobah'
        'Po rajonih')
      TabOrder = 6
    end
    object EditObrat: TEdit
      Left = 113
      Top = 39
      Width = 295
      Height = 24
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      Text = 'EditObrat'
    end
    object EditDatumDo: TMaskEdit
      Left = 300
      Top = 118
      Width = 108
      Height = 24
      AutoSelect = False
      EditMask = '!99/99/0000;1; '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      MaxLength = 10
      ParentFont = False
      TabOrder = 5
      Text = '  .  .    '
      OnExit = EditDatumExit
    end
    object EditDatumOd: TMaskEdit
      Left = 113
      Top = 118
      Width = 103
      Height = 24
      AutoSelect = False
      EditMask = '!99/99/0000;1; '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      MaxLength = 10
      ParentFont = False
      TabOrder = 4
      Text = '  .  .    '
      OnExit = EditDatumExit
    end
    object edtDoSobe: TEdit
      Left = 300
      Top = 91
      Width = 108
      Height = 24
      TabOrder = 3
      Text = 'edtDoSobe'
      OnExit = EditDatumExit
    end
    object edtOdSobe: TEdit
      Left = 113
      Top = 91
      Width = 103
      Height = 24
      TabOrder = 2
      Text = 'edtOdSobe'
      OnExit = EditDatumExit
    end
    object cbKategorija: TComboBox
      Left = 113
      Top = 65
      Width = 295
      Height = 24
      Style = csDropDownList
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      OnChange = cbKategorijaChange
    end
    object Panel4: TPanel
      Left = 1
      Top = 1
      Width = 1142
      Height = 32
      Align = alTop
      Caption = 'Poro'#269'ilo Sobarici'
      Color = 12477460
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentBackground = False
      ParentFont = False
      TabOrder = 8
      ExplicitWidth = 1138
    end
  end
  object pnlGumbi: TPanel
    Left = 0
    Top = 515
    Width = 1144
    Height = 37
    Align = alBottom
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    ExplicitTop = 514
    ExplicitWidth = 1140
    DesignSize = (
      1144
      37)
    object btnCancel: TBitBtn
      Left = 1060
      Top = 6
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Zapri'
      Kind = bkCancel
      NumGlyphs = 2
      TabOrder = 2
      ExplicitLeft = 1056
    end
    object btnTiskaj_S: TBitBtn
      Left = 10
      Top = 6
      Width = 121
      Height = 25
      Caption = 'Tiskaj &sobarici'
      ImageIndex = 271
      Images = frmStylesRcp.IkoneRcp
      NumGlyphs = 2
      TabOrder = 0
      OnClick = btnTiskaj_SClick
    end
    object btnTiskaj_P: TBitBtn
      Left = 285
      Top = 6
      Width = 123
      Height = 25
      Caption = 'Tiskaj &pregled'
      ImageIndex = 271
      Images = frmStylesRcp.IkoneRcp
      NumGlyphs = 2
      TabOrder = 1
      OnClick = btnTiskaj_PClick
    end
    object BitBtn1: TBitBtn
      Left = 414
      Top = 6
      Width = 147
      Height = 25
      Caption = 'Tiskaj (brez gosta)'
      ImageIndex = 271
      Images = frmStylesRcp.IkoneRcp
      NumGlyphs = 2
      TabOrder = 3
      OnClick = BitBtn1Click
    end
    object BitBtn2: TBitBtn
      Left = 137
      Top = 6
      Width = 142
      Height = 25
      Caption = 'Tiskaj brez opombe'
      ImageIndex = 271
      Images = frmStylesRcp.IkoneRcp
      NumGlyphs = 2
      TabOrder = 4
      OnClick = BitBtn2Click
    end
  end
  object grdSobarice: TStringGrid
    Left = 0
    Top = 201
    Width = 1144
    Height = 246
    Align = alClient
    ColCount = 20
    DefaultRowHeight = 18
    DrawingStyle = gdsClassic
    RowCount = 2
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRowSelect]
    ParentFont = False
    TabOrder = 1
    OnDrawCell = grdSobariceDrawCell
    OnEnter = grdSobariceEnter
    ExplicitWidth = 1140
    ExplicitHeight = 245
    ColWidths = (
      64
      64
      64
      64
      64
      64
      64
      64
      64
      64
      64
      64
      64
      64
      64
      64
      64
      64
      64
      64)
    RowHeights = (
      18
      18)
  end
  object pnlSkupaj: TPanel
    Left = 0
    Top = 447
    Width = 1144
    Height = 68
    Align = alBottom
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 4
    ExplicitTop = 446
    ExplicitWidth = 1140
    object Label9: TLabel
      Left = 10
      Top = 39
      Width = 101
      Height = 16
      Caption = #352'tevilo vseh sob :'
    end
    object Label10: TLabel
      Left = 399
      Top = 39
      Width = 114
      Height = 16
      Caption = #352'tevilo prostih sob :'
    end
    object Label15: TLabel
      Left = 182
      Top = 39
      Width = 132
      Height = 16
      Caption = #352'tevilo zasedenih sob :'
    end
    object Label11: TLabel
      Left = 40
      Top = 6
      Width = 71
      Height = 16
      Caption = #352'tevilo sob :'
    end
    object Label12: TLabel
      Left = 226
      Top = 6
      Width = 88
      Height = 16
      Caption = #352'tevilo gostov :'
    end
    object SpeedButton5: TSpeedButton
      Left = 592
      Top = 36
      Width = 105
      Height = 25
      Caption = 'PZ - opomba'
      ImageIndex = 123
      Images = frmStylesRcp.IkoneRcp
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      NumGlyphs = 2
      ParentFont = False
      OnClick = SpeedButton5Click
    end
    object S_VseSobe: TEdit
      Left = 117
      Top = 36
      Width = 50
      Height = 24
      TabStop = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 0
      Text = '0'
    end
    object S_ZasSobe: TEdit
      Left = 320
      Top = 36
      Width = 50
      Height = 24
      TabStop = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 1
      Text = '0'
    end
    object S_ProstSobe: TEdit
      Left = 519
      Top = 36
      Width = 50
      Height = 24
      TabStop = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 2
      Text = '0'
    end
    object S_Sobe: TEdit
      Left = 117
      Top = 6
      Width = 50
      Height = 24
      TabStop = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 3
      Text = '0'
    end
    object S_Osebe: TEdit
      Left = 320
      Top = 6
      Width = 50
      Height = 24
      TabStop = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 4
      Text = '0'
    end
  end
  object sqlProstor: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select PROSTOR.PROSTOR_ID, PROSTOR.STATUS_PROSTOR, TIP_PROSTOR.N' +
        'AZIV,'
      
        '       PROSTOR.NADSTROPJE, PROSTOR.OPIS_LEGE, PROSTOR.RAJON, PRO' +
        'STOR.STATUS_Z'
      'from PROSTOR, TIP_PROSTOR'
      'where PROSTOR.VRSTA_PROSTORA=TIP_PROSTOR.VRSTA_PROSTORA and'
      '      PROSTOR.TIP_PROSTOR_ID=TIP_PROSTOR.TIP_PROSTOR_ID and'
      '      PROSTOR.OBRAT_ID=:Obr and'
      '      PROSTOR.VRSTA_PROSTORA=0 and'
      '      PROSTOR.PROSTOR_ID>:OdSobe and'
      '      PROSTOR.PROSTOR_ID<:DoSobe'
      'order by PROSTOR.PROSTOR_ID')
    Left = 404
    Top = 28
    ParamData = <
      item
        Name = 'Obr'
        DataType = ftInteger
      end
      item
        Name = 'OdSobe'
        DataType = ftInteger
      end
      item
        Name = 'DoSobe'
        DataType = ftInteger
      end>
    object sqlProstorPROSTOR_ID: TFloatField
      FieldName = 'PROSTOR_ID'
    end
    object sqlProstorSTATUS_PROSTOR: TFloatField
      FieldName = 'STATUS_PROSTOR'
    end
    object sqlProstorNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 30
    end
    object sqlProstorNADSTROPJE: TFloatField
      FieldName = 'NADSTROPJE'
    end
    object sqlProstorOPIS_LEGE: TStringField
      FieldName = 'OPIS_LEGE'
      Size = 30
    end
    object sqlProstorRAJON: TStringField
      FieldName = 'RAJON'
      Size = 5
    end
    object sqlProstorSTATUS_Z: TFloatField
      FieldName = 'STATUS_Z'
    end
  end
  object sqlGostiVSobi: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      
        'select premestitev.prijava_id, premestitev.storitev_id, premesti' +
        'tev.cenik_ai,'
      '       premestitev.dat_zac, premestitev.dat_kon'
      'from premestitev'
      'where (premestitev.prijavljen='#39'D'#39' or'
      
        '       (premestitev.prijavljen='#39'N'#39' and premestitev.dat_placilo>=' +
        ':DatOd and premestitev.dat_placilo<=:DatDo)'
      '       ) and'
      '      premestitev.dat_kon >= :DatOd and'
      '      premestitev.dat_zac < :DatDo and'
      '      premestitev.status='#39'A'#39' and'
      '      premestitev.vrsta_storitve=3 and'
      '      premestitev.obrat_id = :Obrat and'
      '      premestitev.prostor_id = :Soba'
      'order by premestitev.prijavljen,premestitev.prijava_id'
      '')
    Left = 476
    Top = 28
    ParamData = <
      item
        Name = 'DatOd'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 35915d
      end
      item
        Name = 'DatDo'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 35915d
      end
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'Soba'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object sqlGostiVSobiPRIJAVA_ID: TFloatField
      FieldName = 'PRIJAVA_ID'
    end
    object sqlGostiVSobiSTORITEV_ID: TFloatField
      FieldName = 'STORITEV_ID'
    end
    object sqlGostiVSobiDAT_ZAC: TDateTimeField
      FieldName = 'DAT_ZAC'
    end
    object sqlGostiVSobiDAT_KON: TDateTimeField
      FieldName = 'DAT_KON'
    end
    object sqlGostiVSobiCENIK_AI: TFloatField
      FieldName = 'CENIK_AI'
    end
  end
end
