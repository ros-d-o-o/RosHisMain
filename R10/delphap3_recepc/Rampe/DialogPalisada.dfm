object dlgPalisada: TdlgPalisada
  Left = 0
  Top = 0
  ClientHeight = 338
  ClientWidth = 368
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poScreenCenter
  OnClose = FormClose
  OnShow = FormShow
  TextHeight = 16
  object GridPanel1: TGridPanel
    Left = 0
    Top = 41
    Width = 368
    Height = 256
    Align = alTop
    ColumnCollection = <
      item
        Value = 35.570165378499510000
      end
      item
        Value = 64.429834621500490000
      end>
    ControlCollection = <
      item
        Column = 0
        Control = Label1
        Row = 0
      end
      item
        Column = 0
        Control = Label2
        Row = 2
      end
      item
        Column = 0
        Control = Label3
        Row = 7
      end
      item
        Column = 1
        Control = edT4
        Row = 7
      end
      item
        Column = 0
        Control = Label4
        Row = 8
      end
      item
        Column = 1
        Control = edT5
        Row = 8
      end
      item
        Column = 0
        Control = Label5
        Row = 4
      end
      item
        Column = 1
        Control = edT1
        Row = 4
      end
      item
        Column = 0
        Control = Label6
        Row = 5
      end
      item
        Column = 1
        Control = edT2
        Row = 5
      end
      item
        Column = 0
        Control = Label7
        Row = 6
      end
      item
        Column = 1
        Control = edT3
        Row = 6
      end
      item
        Column = 0
        Control = Label8
        Row = 1
      end
      item
        Column = 0
        Control = Label9
        Row = 3
      end
      item
        Column = 1
        Control = uraOd
        Row = 1
      end
      item
        Column = 1
        Control = uraDo
        Row = 3
      end
      item
        Column = 1
        Control = dtOd
        Row = 0
      end
      item
        Column = 1
        Control = dtDo
        Row = 2
      end
      item
        Column = 0
        Control = Label10
        Row = 9
      end
      item
        Column = 1
        Control = cbStoritev
        Row = 9
      end>
    RowCollection = <
      item
        Value = 13.217386864988180000
      end
      item
        Value = 15.071894270021930000
      end
      item
        Value = 14.887217297266100000
      end
      item
        Value = 14.722341722676630000
      end
      item
        Value = 14.584598658754510000
      end
      item
        Value = 14.482775818280990000
      end
      item
        SizeStyle = ssAbsolute
      end
      item
        SizeStyle = ssAbsolute
      end
      item
        SizeStyle = ssAbsolute
      end
      item
        Value = 13.033785368011670000
      end>
    TabOrder = 0
    object Label1: TLabel
      AlignWithMargins = True
      Left = 4
      Top = 4
      Width = 124
      Height = 28
      Align = alClient
      Caption = 'Datum od:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      ExplicitTop = 9
    end
    object Label2: TLabel
      AlignWithMargins = True
      Left = 4
      Top = 76
      Width = 124
      Height = 32
      Align = alClient
      Caption = 'Datum do:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      ExplicitTop = 83
    end
    object Label3: TLabel
      AlignWithMargins = True
      Left = 4
      Top = 225
      Width = 124
      Height = -6
      Align = alClient
      Caption = 'Reg. tablica:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      Visible = False
      ExplicitWidth = 80
      ExplicitHeight = 18
    end
    object edT4: TEdit
      AlignWithMargins = True
      Left = 134
      Top = 225
      Width = 230
      Height = 0
      Hint = 'Vpis registracije'
      Align = alClient
      CharCase = ecUpperCase
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 7
      Visible = False
      ExplicitHeight = 26
    end
    object Label4: TLabel
      AlignWithMargins = True
      Left = 4
      Top = 225
      Width = 124
      Height = -6
      Align = alClient
      Caption = 'Reg. tablica:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      Visible = False
      ExplicitWidth = 80
      ExplicitHeight = 18
    end
    object edT5: TEdit
      AlignWithMargins = True
      Left = 134
      Top = 225
      Width = 230
      Height = 0
      Align = alClient
      CharCase = ecUpperCase
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 8
      Visible = False
      ExplicitHeight = 26
    end
    object Label5: TLabel
      AlignWithMargins = True
      Left = 4
      Top = 151
      Width = 124
      Height = 31
      Align = alClient
      Caption = 'Reg. tablica:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      ExplicitTop = 155
    end
    object edT1: TEdit
      AlignWithMargins = True
      Left = 134
      Top = 151
      Width = 230
      Height = 31
      Align = alClient
      CharCase = ecUpperCase
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 4
      Text = 'MB 10-345'
      ExplicitHeight = 26
    end
    object Label6: TLabel
      AlignWithMargins = True
      Left = 4
      Top = 188
      Width = 124
      Height = 31
      Align = alClient
      Caption = 'Reg. tablica:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      ExplicitTop = 192
    end
    object edT2: TEdit
      AlignWithMargins = True
      Left = 134
      Top = 188
      Width = 230
      Height = 31
      Align = alClient
      CharCase = ecUpperCase
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 5
      ExplicitHeight = 26
    end
    object Label7: TLabel
      AlignWithMargins = True
      Left = 4
      Top = 225
      Width = 124
      Height = -6
      Align = alClient
      Caption = 'Reg. tablica:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      Visible = False
      ExplicitWidth = 80
      ExplicitHeight = 18
    end
    object edT3: TEdit
      AlignWithMargins = True
      Left = 134
      Top = 225
      Width = 230
      Height = 0
      Align = alClient
      CharCase = ecUpperCase
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 6
      Visible = False
      ExplicitHeight = 26
    end
    object Label8: TLabel
      AlignWithMargins = True
      Left = 4
      Top = 38
      Width = 124
      Height = 32
      Align = alClient
      Caption = 'Ura od:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      ExplicitHeight = 19
    end
    object Label9: TLabel
      AlignWithMargins = True
      Left = 4
      Top = 114
      Width = 124
      Height = 31
      Align = alClient
      Caption = 'Ura do:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      ExplicitTop = 119
    end
    object uraOd: TDateTimePicker
      AlignWithMargins = True
      Left = 134
      Top = 38
      Width = 230
      Height = 32
      Align = alClient
      Date = 44477.000000000000000000
      Time = 0.562079305556835600
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = 'Tahoma'
      Font.Style = []
      Kind = dtkTime
      ParentFont = False
      TabOrder = 1
    end
    object uraDo: TDateTimePicker
      AlignWithMargins = True
      Left = 134
      Top = 114
      Width = 230
      Height = 31
      Align = alClient
      Date = 44477.000000000000000000
      Time = 0.562079305556835600
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = 'Tahoma'
      Font.Style = []
      Kind = dtkTime
      ParentFont = False
      TabOrder = 3
    end
    object dtOd: TcxDateEdit
      AlignWithMargins = True
      Left = 134
      Top = 4
      Align = alClient
      ParentFont = False
      Properties.ShowOnlyValidDates = True
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -15
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      TabOrder = 0
      Width = 230
    end
    object dtDo: TcxDateEdit
      AlignWithMargins = True
      Left = 134
      Top = 76
      Align = alClient
      ParentFont = False
      Properties.ShowOnlyValidDates = True
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -15
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      TabOrder = 2
      Width = 230
    end
    object Label10: TLabel
      AlignWithMargins = True
      Left = 4
      Top = 225
      Width = 124
      Height = 27
      Align = alClient
      Caption = 'Storitev:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      ExplicitTop = 229
    end
    object cbStoritev: TComboBox
      AlignWithMargins = True
      Left = 134
      Top = 225
      Width = 230
      Height = 26
      Align = alClient
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 9
      Text = 'cbStoritev'
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 368
    Height = 41
    Align = alTop
    Caption = 'Dodajanje podatkov za parkiri'#353#269'e'
    TabOrder = 1
  end
  object Panel2: TPanel
    Left = 0
    Top = 303
    Width = 368
    Height = 35
    Align = alBottom
    TabOrder = 2
    object BtnCancel: TBitBtn
      Left = 289
      Top = 4
      Width = 75
      Height = 25
      Caption = 'Prekli'#269'i'
      Kind = bkCancel
      NumGlyphs = 2
      TabOrder = 2
    end
    object BtnDel: TBitBtn
      Left = 4
      Top = 4
      Width = 75
      Height = 25
      Caption = 'Bri'#353'i'
      ImageIndex = 10
      Images = frmStylesRcp.IkoneRcp
      ModalResult = 1
      TabOrder = 1
      OnClick = BtnDelClick
    end
    object BtnOK: TBitBtn
      Left = 208
      Top = 4
      Width = 75
      Height = 25
      Caption = 'Potrdi'
      Default = True
      ImageIndex = 3
      Images = frmStylesRcp.IkoneRcp
      ModalResult = 1
      NumGlyphs = 2
      TabOrder = 0
      OnClick = Button1Click
    end
  end
end
