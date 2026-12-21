inherited dlgSobe: TdlgSobe
  Left = 2
  Top = 96
  Caption = 'Preglednica prostorov'
  ClientHeight = 397
  ClientWidth = 788
  OnActivate = FormActivate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 16
  inherited StatusBar: TStatusBar
    Top = 378
    Width = 788
    Panels = <
      item
        Width = 250
      end
      item
        Width = 250
      end
      item
        Width = 50
      end>
  end
  inherited pnlButtons: TPanel
    Top = 330
    Width = 788
    Height = 48
    object Label2: TLabel [0]
      Left = 16
      Top = 4
      Width = 85
      Height = 13
      AutoSize = False
      Caption = 'Zasedena soba'
      Color = clRed
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentColor = False
      ParentFont = False
    end
    object Label3: TLabel [1]
      Left = 16
      Top = 18
      Width = 85
      Height = 13
      AutoSize = False
      Caption = 'Prosta soba'
      Color = clLime
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentColor = False
      ParentFont = False
    end
    object Label4: TLabel [2]
      Left = 16
      Top = 32
      Width = 85
      Height = 13
      AutoSize = False
      Caption = 'Neoiaena soba'
      Color = clYellow
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentColor = False
      ParentFont = False
    end
    inherited btnOk: TBitBtn
      Left = 576
      Top = 11
    end
    inherited btnCancel: TBitBtn
      Left = 680
      Top = 11
    end
    object cbOdhod: TCheckBox
      Left = 144
      Top = 15
      Width = 121
      Height = 17
      Caption = 'Prikaz odhodov'
      TabOrder = 2
      OnClick = cbOdhodClick
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 788
    Height = 33
    Align = alTop
    Enabled = False
    TabOrder = 2
    object Label1: TLabel
      Left = 104
      Top = 8
      Width = 37
      Height = 16
      Caption = 'soba :'
    end
    object oknosobe: TEdit
      Left = 152
      Top = 4
      Width = 73
      Height = 24
      TabOrder = 0
    end
  end
  object ScrollBox1: TScrollBox
    Left = 0
    Top = 33
    Width = 788
    Height = 297
    Align = alClient
    TabOrder = 3
    object mreza: TStringGrid
      Left = 0
      Top = 0
      Width = 784
      Height = 293
      Align = alClient
      ColCount = 2
      Ctl3D = True
      DefaultColWidth = 50
      DefaultRowHeight = 35
      DefaultDrawing = False
      RowCount = 1
      FixedRows = 0
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      GridLineWidth = 2
      Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine]
      ParentCtl3D = False
      ParentFont = False
      TabOrder = 0
      OnDblClick = mrezaDblClick
      OnDrawCell = mrezaDrawCell
      OnKeyDown = mrezaKeyDown
      OnKeyPress = mrezaKeyPress
    end
  end
  object sqlsobe: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select NADSTROPJE, PROSTOR_ID, STATUS_PROSTOR,'
      '   TIP_PROSTOR_ID'
      ' from  prostor'
      ' where obrat_id=:OBRAT'
      '   and vrsta_prostora=0'
      ' order by nadstropje, prostor_id')
    Params.Data = {01000100054F4252415400030400010000000001}
    ValidateWithMask = True
    Left = 656
    Top = 64
    object sqlsobeNADSTROPJE: TFloatField
      FieldName = 'NADSTROPJE'

    end
    object sqlsobePROSTOR_ID: TFloatField
      FieldName = 'PROSTOR_ID'

    end
    object sqlsobeSTATUS_PROSTOR: TFloatField
      FieldName = 'STATUS_PROSTOR'

    end
    object sqlsobeTIP_PROSTOR_ID: TFloatField
      FieldName = 'TIP_PROSTOR_ID'

    end
  end
end
