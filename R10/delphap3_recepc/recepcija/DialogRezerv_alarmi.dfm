object dlgRezerv_alarmi: TdlgRezerv_alarmi
  Left = 0
  Top = 0
  Caption = 'Alarmi'
  ClientHeight = 238
  ClientWidth = 721
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Tahoma'
  Font.Style = []
  KeyPreview = True
  Position = poScreenCenter
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  OnShow = FormShow
  DesignSize = (
    721
    238)
  TextHeight = 16
  object Label1: TLabel
    Left = 8
    Top = 8
    Width = 70
    Height = 16
    Caption = 'Datum vpisa'
  end
  object Label4: TLabel
    Left = 8
    Top = 71
    Width = 60
    Height = 16
    Caption = 'Prejemniki'
  end
  object Label5: TLabel
    Left = 8
    Top = 126
    Width = 52
    Height = 16
    Caption = 'Obvestilo'
  end
  object btnOsebje: TSpeedButton
    Left = 687
    Top = 68
    Width = 27
    Height = 27
    Anchors = [akTop, akRight]
    ImageIndex = 0
    Images = frmStylesRcp.IkoneRcp
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBtnFace
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    OnClick = btnOsebjeClick
  end
  object Label2: TLabel
    Left = 8
    Top = 41
    Width = 81
    Height = 16
    Caption = 'Datum alarma'
  end
  object Panel1: TPanel
    Left = 0
    Top = 203
    Width = 721
    Height = 35
    Align = alBottom
    BevelOuter = bvNone
    TabOrder = 5
    ExplicitTop = 204
    DesignSize = (
      721
      35)
    object BitBtn1: TBitBtn
      Left = 561
      Top = 5
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Potrdi'
      ImageIndex = 3
      Images = frmStylesRcp.IkoneRcp
      ModalResult = 1
      NumGlyphs = 2
      TabOrder = 0
    end
    object btnCancel: TBitBtn
      Left = 642
      Top = 5
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Prekli'#269'i'
      ImageIndex = 3
      Kind = bkCancel
      NumGlyphs = 2
      TabOrder = 1
    end
  end
  object cxDBTextEdit1: TDBEdit
    Left = 231
    Top = 8
    Width = 486
    Height = 24
    Anchors = [akLeft, akTop, akRight]
    DataField = 'Vpisnik'
    DataSource = dmGlaveRezervacij.dsRezerv_alarmi
    Enabled = False
    TabOrder = 1
  end
  object edObdobjeOd: TwwDBDateTimePicker
    Left = 95
    Top = 8
    Width = 130
    Height = 24
    CalendarAttributes.Font.Charset = DEFAULT_CHARSET
    CalendarAttributes.Font.Color = clWindowText
    CalendarAttributes.Font.Height = -11
    CalendarAttributes.Font.Name = 'Tahoma'
    CalendarAttributes.Font.Style = []
    DataField = 'DATUM'
    DataSource = dmGlaveRezervacij.dsRezerv_alarmi
    Epoch = 1950
    ReadOnly = True
    ShowButton = True
    TabOrder = 0
    DisplayFormat = 'dd.mm.yyyy hh:mm'
  end
  object cxDBMemo1: TDBMemo
    Left = 95
    Top = 68
    Width = 586
    Height = 49
    Anchors = [akLeft, akTop, akRight]
    DataField = 'PREJEMNIK'
    DataSource = dmGlaveRezervacij.dsRezerv_alarmi
    TabOrder = 3
    OnKeyDown = cxDBMemo1KeyDown
  end
  object cxDBMemo2: TDBMemo
    Left = 95
    Top = 123
    Width = 620
    Height = 79
    Anchors = [akLeft, akTop, akRight, akBottom]
    DataField = 'OBVESTILO'
    DataSource = dmGlaveRezervacij.dsRezerv_alarmi
    TabOrder = 4
  end
  object wwDBDateTimePicker1: TwwDBDateTimePicker
    Left = 95
    Top = 38
    Width = 130
    Height = 24
    CalendarAttributes.Font.Charset = DEFAULT_CHARSET
    CalendarAttributes.Font.Color = clWindowText
    CalendarAttributes.Font.Height = -11
    CalendarAttributes.Font.Name = 'Tahoma'
    CalendarAttributes.Font.Style = []
    DataField = 'DATUM_ALARM'
    DataSource = dmGlaveRezervacij.dsRezerv_alarmi
    Epoch = 1950
    ShowButton = True
    TabOrder = 2
    DisplayFormat = 'dd.mm.yyyy hh:mm'
  end
end
