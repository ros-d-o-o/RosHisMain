object dlgMicePlacila: TdlgMicePlacila
  Left = 0
  Top = 0
  Caption = 'MICE Pla'#269'ila'
  ClientHeight = 512
  ClientWidth = 582
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poMainFormCenter
  OnClose = FormClose
  OnCreate = FormCreate
  OnShow = FormShow
  TextHeight = 16
  object pnlPlacilo: TPanel
    Left = 0
    Top = 209
    Width = 582
    Height = 152
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 1
    object Label13: TLabel
      Left = 42
      Top = 33
      Width = 57
      Height = 16
      Alignment = taRightJustify
      Caption = 'Pla'#269'ano*:'
    end
    object Label1: TLabel
      Left = 40
      Top = 64
      Width = 60
      Height = 16
      Alignment = taRightJustify
      Caption = 'Kori'#353#269'eno:'
    end
    object Label2: TLabel
      Left = 9
      Top = 4
      Width = 90
      Height = 16
      Alignment = taRightJustify
      Caption = 'Datum pla'#269'ila*:'
    end
    object Label4: TLabel
      Left = 34
      Top = 93
      Width = 65
      Height = 16
      Alignment = taRightJustify
      Caption = #352't. fakture:'
    end
    object Label5: TLabel
      Left = 69
      Top = 123
      Width = 31
      Height = 16
      Alignment = taRightJustify
      Caption = 'Sklic:'
    end
    object edZnesekPlacilo: TcxDBCurrencyEdit
      Left = 105
      Top = 30
      DataBinding.DataField = 'ZNESEK'
      DataBinding.DataSource = dmMICE.dsMicePlacila
      Properties.DisplayFormat = ',0.00;-,0.00'
      Properties.EditFormat = ',0.00;-,0.00'
      StyleFocused.Color = clHighlightText
      TabOrder = 1
      Width = 121
    end
    object edZnesekKorisceno: TcxDBCurrencyEdit
      Left = 105
      Top = 60
      DataBinding.DataField = 'KORISCENO'
      DataBinding.DataSource = dmMICE.dsMicePlacila
      Enabled = False
      Properties.DisplayFormat = ',0.00;-,0.00'
      Properties.EditFormat = ',0.00;-,0.00'
      StyleFocused.Color = clHighlightText
      TabOrder = 2
      Width = 121
    end
    object dtDatumPlacila: TcxDBDateEdit
      Left = 105
      Top = 0
      DataBinding.DataField = 'DATUM_PLAC'
      DataBinding.DataSource = dmMICE.dsMicePlacila
      Properties.DateButtons = []
      Properties.DisplayFormat = 'dd.mm.yyyy'
      Properties.EditFormat = 'dd.mm.yyyy'
      StyleFocused.Color = clHighlightText
      TabOrder = 0
      Width = 121
    end
    object edFakturaID: TcxDBTextEdit
      Left = 105
      Top = 90
      DataBinding.DataField = 'FAKTURA_ID'
      DataBinding.DataSource = dmMICE.dsMicePlacila
      Properties.ReadOnly = True
      StyleFocused.Color = clWindow
      TabOrder = 3
      Width = 121
    end
    object edSklic: TcxDBTextEdit
      Left = 106
      Top = 120
      DataBinding.DataField = 'SKLIC'
      DataBinding.DataSource = dmMICE.dsMicePlacila
      Properties.ReadOnly = True
      StyleFocused.Color = clWindow
      TabOrder = 4
      Width = 121
    end
  end
  object pnlButtons: TPanel
    Left = 0
    Top = 476
    Width = 582
    Height = 36
    Align = alBottom
    BevelOuter = bvNone
    TabOrder = 3
    DesignSize = (
      582
      36)
    object btnPotrdi: TcxButton
      Left = 420
      Top = 6
      Width = 75
      Height = 25
      Anchors = [akTop, akRight]
      Caption = 'Potrdi'
      Default = True
      LookAndFeel.NativeStyle = True
      OptionsImage.ImageIndex = 13
      OptionsImage.Images = frmStyles.ikoneOffice16
      TabOrder = 0
      OnClick = btnPotrdiClick
    end
    object btnPreklici: TcxButton
      Left = 501
      Top = 6
      Width = 75
      Height = 25
      Anchors = [akTop, akRight]
      Cancel = True
      Caption = 'Prekli'#269'i'
      LookAndFeel.NativeStyle = True
      ModalResult = 2
      OptionsImage.ImageIndex = 14
      OptionsImage.Images = frmStyles.ikoneOffice16
      TabOrder = 1
      OnClick = btnPrekliciClick
    end
  end
  object pnlPartner: TPanel
    Left = 0
    Top = 0
    Width = 582
    Height = 209
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 0
    object Label3: TLabel
      Left = 47
      Top = 13
      Width = 52
      Height = 16
      Alignment = taRightJustify
      Caption = 'Pla'#269'nik*:'
    end
    object cbPartner: TcxDBLookupComboBox
      Left = 105
      Top = 10
      DataBinding.DataField = 'PARTNER_ID'
      DataBinding.DataSource = dmMICE.dsMicePlacila
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'PLACNIK_ID'
      Properties.ListColumns = <
        item
          FieldName = 'PLACNIK_NAZIV'
        end>
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dmMICE.dsPlacniki
      Properties.OnChange = cbPartnerPropertiesChange
      Style.LookAndFeel.NativeStyle = False
      StyleDisabled.LookAndFeel.NativeStyle = False
      StyleFocused.Color = clWindow
      StyleFocused.LookAndFeel.NativeStyle = False
      StyleHot.LookAndFeel.NativeStyle = False
      StyleReadOnly.LookAndFeel.NativeStyle = False
      TabOrder = 0
      Width = 471
    end
    object pnlInfoTrenPlac: TPanel
      Left = 106
      Top = 40
      Width = 233
      Height = 165
      TabOrder = 1
      object Label11: TLabel
        Left = 53
        Top = 97
        Width = 64
        Height = 16
        Alignment = taRightJustify
        Caption = 'Zahtevano:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Label12: TLabel
        Left = 68
        Top = 119
        Width = 49
        Height = 16
        Alignment = taRightJustify
        Caption = 'Pla'#269'ano:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Label14: TLabel
        Left = 67
        Top = 145
        Width = 50
        Height = 16
        Alignment = taRightJustify
        Caption = 'Razlika:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object lblTrenPlacZahtevano: TLabel
        Left = 210
        Top = 97
        Width = 7
        Height = 16
        Alignment = taRightJustify
        Caption = '0'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object lblTrenPlacPlacano: TLabel
        Left = 210
        Top = 119
        Width = 7
        Height = 16
        Alignment = taRightJustify
        Caption = '0'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object lblTrenPlacRazlika: TLabel
        Left = 210
        Top = 145
        Width = 8
        Height = 16
        Alignment = taRightJustify
        Caption = '0'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label18: TLabel
        Left = 37
        Top = 28
        Width = 80
        Height = 16
        Alignment = taRightJustify
        Caption = 'MICE storitve:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object lblTrenPlacStoritve: TLabel
        Left = 210
        Top = 28
        Width = 7
        Height = 16
        Alignment = taRightJustify
        Caption = '0'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Shape1: TShape
        Left = 9
        Top = 137
        Width = 216
        Height = 2
        Pen.Width = 2
      end
      object Label20: TLabel
        Left = 23
        Top = 48
        Width = 94
        Height = 16
        Alignment = taRightJustify
        Caption = 'Storitve bivanja:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Label22: TLabel
        Left = 13
        Top = 75
        Width = 104
        Height = 16
        Alignment = taRightJustify
        Caption = 'Skupaj storitve:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object lblTrenPlacStoritveBiv: TLabel
        Left = 210
        Top = 48
        Width = 7
        Height = 16
        Alignment = taRightJustify
        Caption = '0'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object lblTrenPlacStoritveSkupaj: TLabel
        Left = 210
        Top = 75
        Width = 8
        Height = 16
        Alignment = taRightJustify
        Caption = '0'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Shape3: TShape
        Left = 10
        Top = 70
        Width = 216
        Height = 1
      end
      object Panel1: TPanel
        Left = 1
        Top = 1
        Width = 231
        Height = 21
        Align = alTop
        BevelOuter = bvNone
        Color = 12477460
        ParentBackground = False
        TabOrder = 0
        object Label10: TLabel
          Left = 8
          Top = 3
          Width = 115
          Height = 16
          Caption = 'IZBRANI PLA'#268'NIK:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clHighlightText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
      end
    end
    object Panel2: TPanel
      Left = 344
      Top = 40
      Width = 232
      Height = 165
      TabOrder = 2
      object Label15: TLabel
        Left = 52
        Top = 97
        Width = 64
        Height = 16
        Alignment = taRightJustify
        Caption = 'Zahtevano:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Label16: TLabel
        Left = 67
        Top = 119
        Width = 49
        Height = 16
        Alignment = taRightJustify
        Caption = 'Pla'#269'ano:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Label17: TLabel
        Left = 67
        Top = 145
        Width = 50
        Height = 16
        Alignment = taRightJustify
        Caption = 'Razlika:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object lblVsiPlacZahtevano: TLabel
        Left = 210
        Top = 97
        Width = 7
        Height = 16
        Alignment = taRightJustify
        Caption = '0'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object lblVsiPlacPlacano: TLabel
        Left = 210
        Top = 119
        Width = 7
        Height = 16
        Alignment = taRightJustify
        Caption = '0'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object lblVsiPlacRazlika: TLabel
        Left = 210
        Top = 145
        Width = 8
        Height = 16
        Alignment = taRightJustify
        Caption = '0'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Shape2: TShape
        Left = 10
        Top = 70
        Width = 216
        Height = 1
      end
      object lblVsiPlacStoritve: TLabel
        Left = 210
        Top = 28
        Width = 7
        Height = 16
        Alignment = taRightJustify
        Caption = '0'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Shape4: TShape
        Left = 9
        Top = 136
        Width = 216
        Height = 2
        Pen.Width = 2
      end
      object Label19: TLabel
        Left = 37
        Top = 28
        Width = 80
        Height = 16
        Alignment = taRightJustify
        Caption = 'MICE storitve:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Label23: TLabel
        Left = 23
        Top = 48
        Width = 94
        Height = 16
        Alignment = taRightJustify
        Caption = 'Storitve bivanja:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Label24: TLabel
        Left = 13
        Top = 75
        Width = 104
        Height = 16
        Alignment = taRightJustify
        Caption = 'Skupaj storitve:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object lblVsiPlacStoritveBiv: TLabel
        Left = 210
        Top = 48
        Width = 7
        Height = 16
        Alignment = taRightJustify
        Caption = '0'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object lblVsiPlacStoritveSkupaj: TLabel
        Left = 210
        Top = 75
        Width = 8
        Height = 16
        Alignment = taRightJustify
        Caption = '0'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Panel3: TPanel
        Left = 1
        Top = 1
        Width = 230
        Height = 22
        Align = alTop
        BevelOuter = bvNone
        Color = 12477460
        ParentBackground = False
        TabOrder = 0
        object Label21: TLabel
          Left = 7
          Top = 3
          Width = 90
          Height = 16
          Caption = 'VSI PLA'#268'NIKI:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clHighlightText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
      end
    end
  end
  object pnlZahteva: TPanel
    Left = 0
    Top = 361
    Width = 582
    Height = 115
    Align = alClient
    BevelOuter = bvNone
    TabOrder = 2
    object Label6: TLabel
      Left = 25
      Top = 64
      Width = 74
      Height = 16
      Alignment = taRightJustify
      Caption = 'Rok pla'#269'ila*:'
    end
    object Label7: TLabel
      Left = 42
      Top = 2
      Width = 57
      Height = 16
      Alignment = taRightJustify
      Caption = '% pla'#269'ila:'
    end
    object Label8: TLabel
      Left = 6
      Top = 33
      Width = 93
      Height = 16
      Alignment = taRightJustify
      Caption = 'Znesek pla'#269'ila*:'
    end
    object Label9: TLabel
      Left = 63
      Top = 94
      Width = 36
      Height = 16
      Alignment = taRightJustify
      Caption = 'Tekst:'
    end
    object edRokPlacilaAvansa: TcxDBDateEdit
      Left = 105
      Top = 60
      DataBinding.DataField = 'DATUM_PLAC'
      DataBinding.DataSource = dmMICE.dsMicePlacila
      Properties.DateButtons = []
      Properties.DisplayFormat = 'dd.mm.yyyy'
      Properties.EditFormat = 'dd.mm.yyyy'
      StyleFocused.Color = clHighlightText
      TabOrder = 2
      Width = 121
    end
    object edProcentAvansa: TcxDBCurrencyEdit
      Left = 105
      Top = 0
      DataBinding.DataField = 'PROCENT'
      DataBinding.DataSource = dmMICE.dsMicePlacila
      Properties.DisplayFormat = '0'
      Properties.EditFormat = '0'
      Properties.MaxValue = 100.000000000000000000
      Properties.ValidationOptions = []
      StyleFocused.Color = clHighlightText
      TabOrder = 0
      OnExit = edProcentAvansaExit
      Width = 121
    end
    object edZnesekAvansa: TcxDBCurrencyEdit
      Left = 105
      Top = 30
      DataBinding.DataField = 'ZAHTEVANO'
      DataBinding.DataSource = dmMICE.dsMicePlacila
      Properties.DisplayFormat = ',0.00;-,0.00'
      Properties.EditFormat = ',0.00;-,0.00'
      Properties.Nullable = False
      StyleFocused.Color = clHighlightText
      TabOrder = 1
      Width = 121
    end
    object edTekst: TcxDBTextEdit
      Left = 105
      Top = 90
      DataBinding.DataField = 'TEKST'
      DataBinding.DataSource = dmMICE.dsMicePlacila
      StyleFocused.Color = clWindow
      TabOrder = 3
      Width = 471
    end
  end
  object sqlPlacila: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'SELECT SUM(STORITVE) AS STORITVE, SUM(ZAHTEVANO) AS ZAHTEVANO, S' +
        'UM(PLACANO) AS PLACANO, (SUM(ZAHTEVANO) - SUM(PLACANO)) AS RAZLI' +
        'KA_ZAHTEVANO_PLACANO, (SUM(STORITVE) - SUM(PLACANO)) AS RAZLIKA_' +
        'STORITVE_PLACANO'
      'FROM ('
      
        '    SELECT 0 AS STORITVE, COALESCE(SUM(ZAHTEVANO),0) AS ZAHTEVAN' +
        'O, COALESCE(SUM(PLACANO),0) AS PLACANO'
      '    FROM ('
      
        '      SELECT MICE_PLACILA.MICEGL_AI, MICE_PLACILA.PARTNER_ID, CO' +
        'ALESCE(MICE_PLACILA.ZAHTEVANO, 0) AS ZAHTEVANO, COALESCE(MICE_PL' +
        'ACILA.ZNESEK, 0) AS PLACANO, MICE_PLACILA.TIP_VNOSA'
      '      FROM MICE_PLACILA '
      
        '      WHERE MICE_PLACILA.MICEGL_AI = :MICEGL_AI AND (MICE_PLACIL' +
        'A.PARTNER_ID = :PLACNIK_ID OR 0 = :PLACNIK_ID)'
      '    ) X'
      '    UNION ALL'
      
        '    SELECT COALESCE(SUM(ZNESEK),0) AS STORITVE, 0 AS ZAHTEVANO, ' +
        '0 AS PLACANO'
      '    FROM MICE_VR'
      
        '    WHERE MICE_VR.MICEGL_AI = :MICEGL_AI AND (MICE_VR.PLACNIK_ID' +
        ' = :PLACNIK_ID OR 0 = :PLACNIK_ID)'
      ') Y ')
    Left = 520
    Top = 240
    ParamData = <
      item
        Name = 'MICEGL_AI'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PLACNIK_ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
end
