object frmPrenosCRM: TfrmPrenosCRM
  Left = 372
  Top = 180
  Caption = 'Prenos'
  ClientHeight = 433
  ClientWidth = 435
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Tahoma'
  Font.Style = []
  KeyPreview = True
  Position = poScreenCenter
  OnKeyPress = FormKeyPress
  TextHeight = 16
  object pnlButtons: TPanel
    Left = 0
    Top = 384
    Width = 435
    Height = 30
    Align = alBottom
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 3
    ExplicitTop = 383
    ExplicitWidth = 431
    object btnCancel: TBitBtn
      Left = 206
      Top = 3
      Width = 95
      Height = 24
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      Kind = bkCancel
      NumGlyphs = 2
      ParentFont = False
      TabOrder = 1
    end
    object BitBtn1: TBitBtn
      Left = 99
      Top = 3
      Width = 95
      Height = 24
      Caption = 'OK'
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
      ModalResult = 1
      NumGlyphs = 2
      TabOrder = 0
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 414
    Width = 435
    Height = 19
    Panels = <>
    ExplicitTop = 413
    ExplicitWidth = 431
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 435
    Height = 145
    Align = alTop
    TabOrder = 0
    ExplicitWidth = 431
    object Label1: TLabel
      Left = 30
      Top = 29
      Width = 30
      Height = 16
      Caption = 'Gost:'
    end
    object Label2: TLabel
      Left = 30
      Top = 60
      Width = 63
      Height = 16
      Caption = #352't. kartice:'
    end
    object Label3: TLabel
      Left = 30
      Top = 86
      Width = 57
      Height = 16
      Caption = 'PZ status:'
    end
    object Label4: TLabel
      Left = 33
      Top = 112
      Width = 37
      Height = 16
      Caption = 'Stanje'
    end
    object Label5: TLabel
      Left = 10
      Top = 4
      Width = 181
      Height = 16
      Caption = 'Prenos PZ kapljic z gosta:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Edit1: TEdit
      Left = 90
      Top = 25
      Width = 250
      Height = 24
      TabStop = False
      ReadOnly = True
      TabOrder = 0
      Text = 'Edit1'
    end
    object Edit2: TEdit
      Left = 90
      Top = 56
      Width = 250
      Height = 24
      TabStop = False
      ReadOnly = True
      TabOrder = 1
      Text = 'Edit2'
    end
    object Edit3: TEdit
      Left = 90
      Top = 82
      Width = 250
      Height = 24
      TabStop = False
      ReadOnly = True
      TabOrder = 2
      Text = 'Edit3'
    end
    object Edit4: TEdit
      Left = 90
      Top = 108
      Width = 250
      Height = 24
      TabStop = False
      ReadOnly = True
      TabOrder = 3
      Text = 'Edit4'
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 145
    Width = 435
    Height = 158
    Align = alTop
    TabOrder = 1
    ExplicitWidth = 431
    object Label6: TLabel
      Left = 10
      Top = 4
      Width = 68
      Height = 16
      Caption = 'Na gosta:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label7: TLabel
      Left = 30
      Top = 29
      Width = 30
      Height = 16
      Caption = 'Gost:'
    end
    object Label8: TLabel
      Left = 30
      Top = 59
      Width = 63
      Height = 16
      Caption = #352't. kartice:'
    end
    object Label9: TLabel
      Left = 30
      Top = 85
      Width = 57
      Height = 16
      Caption = 'PZ status:'
    end
    object Label10: TLabel
      Left = 30
      Top = 111
      Width = 37
      Height = 16
      Caption = 'Stanje'
    end
    object Edit5: TEdit
      Left = 90
      Top = 25
      Width = 250
      Height = 24
      TabStop = False
      ReadOnly = True
      TabOrder = 0
      Text = 'Edit1'
    end
    object Edit6: TEdit
      Left = 90
      Top = 55
      Width = 250
      Height = 24
      TabStop = False
      ReadOnly = True
      TabOrder = 1
      Text = 'Edit2'
    end
    object Edit7: TEdit
      Left = 90
      Top = 81
      Width = 250
      Height = 24
      TabStop = False
      ReadOnly = True
      TabOrder = 2
      Text = 'Edit3'
    end
    object Edit8: TEdit
      Left = 90
      Top = 107
      Width = 250
      Height = 24
      TabStop = False
      ReadOnly = True
      TabOrder = 3
      Text = 'Edit4'
    end
  end
  object Panel3: TPanel
    Left = 0
    Top = 344
    Width = 435
    Height = 40
    Align = alClient
    TabOrder = 2
    ExplicitWidth = 431
    ExplicitHeight = 39
    object Label11: TLabel
      Left = 90
      Top = 9
      Width = 134
      Height = 16
      Caption = 'Prenos v vrednosti:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object edZnesek: TMaskEdit
      Left = 235
      Top = 6
      Width = 105
      Height = 24
      Alignment = taRightJustify
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      Text = 'edZnesek'
      OnExit = edZnesekExit
    end
  end
  object Panel4: TPanel
    Left = 0
    Top = 303
    Width = 435
    Height = 41
    Align = alTop
    TabOrder = 5
    ExplicitWidth = 431
    object Label12: TLabel
      Left = 90
      Top = 9
      Width = 123
      Height = 16
      Caption = 'Vrednost odbitka:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object edOdbitek: TMaskEdit
      Left = 235
      Top = 6
      Width = 105
      Height = 24
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      ReadOnly = True
      TabOrder = 0
      Text = 'edZnesek'
      OnExit = edZnesekExit
    end
  end
  object tocke: TFDStoredProc
    ConnectionName = 'DBRECEPC'
    StoredProcName = 'CRM_TOCKE_PRENOS'
    Left = 314
    Top = 10
    ParamData = <
      item
        Name = 'Result'
        DataType = ftFloat
        ParamType = ptResult
        Value = 0.000000000000000000
      end
      item
        Name = 'CRMID'
        DataType = ftFloat
        ParamType = ptInput
      end
      item
        Name = 'ZNESEK'
        DataType = ftFloat
        ParamType = ptInput
      end
      item
        Name = 'STR_MESTO_ID'
        DataType = ftFloat
        ParamType = ptInput
      end
      item
        Name = 'PODROCJE'
        DataType = ftFloat
        ParamType = ptInput
      end
      item
        Name = 'RACUN_ID'
        DataType = ftFloat
        ParamType = ptInput
      end
      item
        Name = 'DATUM_RACUNA'
        DataType = ftDateTime
        ParamType = ptInput
      end
      item
        Name = 'STORITEV_ID'
        DataType = ftFloat
        ParamType = ptInput
      end
      item
        Name = 'VRSTA_STORITVE'
        DataType = ftFloat
        ParamType = ptInput
      end
      item
        Name = 'RACUN_ZAP'
        DataType = ftFloat
        ParamType = ptInput
      end
      item
        Name = 'SIMULACIJA'
        DataType = ftFloat
        ParamType = ptInput
      end>
  end
end
