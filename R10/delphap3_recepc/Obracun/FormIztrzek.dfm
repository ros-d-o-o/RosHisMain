object frmIztrzek: TfrmIztrzek
  Left = 21
  Top = 37
  Caption = 'Iztr'#382'ek recepcije'
  ClientHeight = 580
  ClientWidth = 983
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poScreenCenter
  WindowState = wsMaximized
  OnShow = FormShow
  TextHeight = 13
  object StatusBar1: TStatusBar
    Left = 0
    Top = 561
    Width = 983
    Height = 19
    Panels = <>
  end
  object pnlGlava: TPanel
    Left = 0
    Top = 0
    Width = 983
    Height = 166
    Align = alTop
    BevelOuter = bvNone
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    object Label2: TLabel
      Left = 45
      Top = 42
      Width = 37
      Height = 16
      Caption = 'Obrat:'
    end
    object Label3: TLabel
      Left = 14
      Top = 72
      Width = 68
      Height = 16
      Caption = 'Od datuma:'
    end
    object Label4: TLabel
      Left = 15
      Top = 102
      Width = 67
      Height = 16
      Caption = 'Do datuma:'
    end
    object Label5: TLabel
      Left = 253
      Top = 72
      Width = 44
      Height = 16
      Caption = 'Od ure:'
    end
    object Label6: TLabel
      Left = 254
      Top = 102
      Width = 43
      Height = 16
      Caption = 'Do ure:'
    end
    object Label8: TLabel
      Left = 39
      Top = 135
      Width = 43
      Height = 16
      Caption = 'Iztr'#382'ek:'
    end
    object lblVezaniObrati: TLabel
      Left = 544
      Top = 38
      Width = 86
      Height = 16
      Caption = 'Vezani obrati'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object EditObrat: TEdit
      Left = 88
      Top = 39
      Width = 281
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
      Left = 88
      Top = 99
      Width = 129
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
      TabOrder = 3
      Text = '  .  .    '
      OnExit = EditDatumDoExit
    end
    object EditUraOd: TMaskEdit
      Left = 303
      Top = 69
      Width = 66
      Height = 24
      AutoSelect = False
      EditMask = '00:00;1; '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      MaxLength = 5
      ParentFont = False
      TabOrder = 2
      Text = '  :  '
      OnExit = EditDatumExit
    end
    object EditDatumOd: TMaskEdit
      Left = 88
      Top = 69
      Width = 129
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
      TabOrder = 1
      Text = '  .  .    '
      OnExit = EditDatumOdExit
    end
    object EditUraDo: TMaskEdit
      Left = 303
      Top = 99
      Width = 66
      Height = 24
      AutoSelect = False
      EditMask = '00:00;1; '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      MaxLength = 5
      ParentFont = False
      TabOrder = 4
      Text = '  :  '
      OnExit = EditDatumExit
    end
    object rgIztrzek: TRadioGroup
      Left = 88
      Top = 129
      Width = 281
      Height = 28
      Columns = 2
      DefaultHeaderFont = False
      HeaderFont.Charset = DEFAULT_CHARSET
      HeaderFont.Color = clWindowText
      HeaderFont.Height = -1
      HeaderFont.Name = 'Tahoma'
      HeaderFont.Style = []
      ItemIndex = 0
      Items.Strings = (
        'RECEPCIJE'
        'RECEPTORJEV')
      TabOrder = 5
      OnExit = rgIztrzekExit
    end
    object Panel4: TPanel
      Left = 0
      Top = 0
      Width = 987
      Height = 32
      Align = alTop
      Caption = 'Iztr'#382'ek recepcije'
      Color = 12477460
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentBackground = False
      ParentFont = False
      TabOrder = 6
      ExplicitWidth = 983
    end
    object cbVsiVezaniObrati: TCheckBox
      Left = 398
      Top = 38
      Width = 121
      Height = 17
      TabStop = False
      Caption = 'Vsi vezani obrati'
      Checked = True
      State = cbChecked
      TabOrder = 7
      OnClick = cbVsiVezaniObratiClick
    end
  end
  object pnlGumbi: TPanel
    Left = 0
    Top = 523
    Width = 983
    Height = 38
    Align = alBottom
    BevelOuter = bvNone
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    DesignSize = (
      983
      38)
    object btnTiskaj: TButton
      Left = 10
      Top = 6
      Width = 125
      Height = 25
      Caption = '&Tiskaj IZTR'#381'EK'
      ImageIndex = 271
      ImageMargins.Left = 3
      Images = frmStylesRcp.IkoneRcp
      TabOrder = 0
      OnClick = btnTiskajClick
    end
    object btnTiskZbirnik: TButton
      Left = 510
      Top = 6
      Width = 125
      Height = 25
      Caption = '&Zbirnik - sintet.'
      ImageIndex = 271
      ImageMargins.Left = 3
      Images = frmStylesRcp.IkoneRcp
      TabOrder = 4
      OnClick = btnTiskZbirnikClick
    end
    object btnPlacStor: TButton
      Left = 385
      Top = 6
      Width = 125
      Height = 25
      Caption = '&Pla'#269'ane storitve'
      ImageIndex = 271
      ImageMargins.Left = 3
      Images = frmStylesRcp.IkoneRcp
      TabOrder = 3
      OnClick = btnPlacStorClick
    end
    object btnTiskajR: TButton
      Left = 135
      Top = 6
      Width = 125
      Height = 25
      Caption = '&Tiskaj ra'#269'une'
      ImageIndex = 271
      ImageMargins.Left = 3
      Images = frmStylesRcp.IkoneRcp
      TabOrder = 1
      OnClick = btnTiskajRClick
    end
    object btnTiskajD: TButton
      Left = 260
      Top = 6
      Width = 125
      Height = 25
      Caption = '&Tiskaj dobavnice'
      ImageIndex = 271
      ImageMargins.Left = 3
      Images = frmStylesRcp.IkoneRcp
      TabOrder = 2
      OnClick = btnTiskajDClick
    end
    object BitBtn1: TButton
      Left = 635
      Top = 6
      Width = 125
      Height = 25
      Caption = '&Zbirnik - analit.'
      ImageIndex = 271
      ImageMargins.Left = 3
      Images = frmStylesRcp.IkoneRcp
      TabOrder = 5
      OnClick = BitBtn1Click
    end
    object btnCancel: TButton
      Left = 900
      Top = 6
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Cancel = True
      Caption = 'Zapri'
      ImageIndex = 4
      ImageMargins.Left = 3
      Images = frmStylesRcp.IkoneRcp
      ModalResult = 2
      TabOrder = 6
      ExplicitLeft = 904
    end
  end
  object ScrollBox1: TScrollBox
    Left = 0
    Top = 166
    Width = 983
    Height = 357
    Align = alClient
    BevelInner = bvNone
    BevelOuter = bvNone
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 1
    object Label7: TLabel
      Left = 457
      Top = 315
      Width = 53
      Height = 16
      Caption = 'SKUPAJ:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object grdPlacila_rec: TDBGrid
      Left = 16
      Top = 16
      Width = 633
      Height = 289
      BorderStyle = bsNone
      DataSource = dmObracun.dsSqlIztrzek_rec
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
      TabOrder = 1
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -13
      TitleFont.Name = 'Tahoma'
      TitleFont.Style = []
      Visible = False
      Columns = <
        item
          Expanded = False
          FieldName = 'NAZIV'
          Title.Caption = 'Naziv receptorja'
          Width = 300
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'TIP_PLACILO'
          Title.Caption = 'Vrsta pla'#269'ila'
          Width = 180
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'ZNESEK'
          Title.Caption = 'Znesek'
          Width = 114
          Visible = True
        end>
    end
    object SkupniZnesek: TMaskEdit
      Left = 516
      Top = 312
      Width = 105
      Height = 24
      Alignment = taRightJustify
      Enabled = False
      TabOrder = 2
      Text = '0,00'
    end
    object grdPlacila: TDBGrid
      Left = 317
      Top = 16
      Width = 331
      Height = 289
      BorderStyle = bsNone
      DataSource = dmObracun.dsSqlIztrzek
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -13
      TitleFont.Name = 'Tahoma'
      TitleFont.Style = []
      Columns = <
        item
          Expanded = False
          FieldName = 'TIP_PLACILO'
          Title.Caption = 'Vrsta pla'#269'ila'
          Width = 180
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'ZNESEK'
          Title.Caption = 'Znesek'
          Width = 114
          Visible = True
        end>
    end
    object Button1: TButton
      Left = 718
      Top = 47
      Width = 203
      Height = 26
      Caption = 'SixPay - zaklju'#269'ek + odjava'
      ImageIndex = 400
      ImageMargins.Left = 3
      Images = frmStylesRcp.IkoneRcp
      TabOrder = 3
      Visible = False
      OnClick = Button1Click
    end
    object Button2: TButton
      Left = 718
      Top = 16
      Width = 203
      Height = 25
      Caption = 'SixPay - zaklju'#269'ek'
      ImageIndex = 400
      ImageMargins.Left = 3
      Images = frmStylesRcp.IkoneRcp
      TabOrder = 4
      OnClick = Button2Click
    end
  end
  object SqlIztrzek_rec_osn: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'SELECT RACUNI_PLACILA.OSEBA_ID, OSEBJE.NAZIV,'
      '       RACUNI_PLACILA.TIP_PLACILO_ID, PLACILO.TIP_PLACILO,'
      '       sum(RACUNI_PLACILA.ZNESEK) as Znesek'
      'FROM RACUNI_PLACILA, OSEBJE, PLACILO'
      'WHERE RACUNI_PLACILA.OSEBA_ID = OSEBJE.OSEBA_ID(+) AND'
      '      RACUNI_PLACILA.TIP_PLACILO_ID = PLACILO.TIP_PLACILO_ID AND'
      '      RACUNI_PLACILA.OBRAT_ID :VezaniObrazi_replace AND'
      '      RACUNI_PLACILA.DATUM_PLAC >= :DatumOd AND'
      '      RACUNI_PLACILA.DATUM_PLAC <= :DatumDo AND'
      '      RACUNI_PLACILA.STATUS <> 0 AND'
      '      RACUNI_PLACILA.STATUS <> 3 AND'
      '      PLACILO.ZAVEZANEC < 9'
      'GROUP BY'
      '     RACUNI_PLACILA.OSEBA_ID,'
      '     OSEBJE.NAZIV,'
      '     RACUNI_PLACILA.TIP_PLACILO_ID,'
      '     PLACILO.TIP_PLACILO'
      'ORDER BY'
      '     OSEBJE.NAZIV,'
      '     RACUNI_PLACILA.TIP_PLACILO_ID')
    Left = 712
    Top = 280
    ParamData = <
      item
        Name = 'VEZANIOBRAZI_REPLACE'
        ParamType = ptInput
      end
      item
        Name = 'DatumOd'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 35796d
      end
      item
        Name = 'DatumDo'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 35797d
      end>
  end
end
