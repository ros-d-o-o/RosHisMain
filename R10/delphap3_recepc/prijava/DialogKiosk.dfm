object dlgKiosk: TdlgKiosk
  Left = 0
  Top = 0
  Caption = 'dlgKiosk'
  ClientHeight = 126
  ClientWidth = 376
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  KeyPreview = True
  Position = poScreenCenter
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  OnKeyDown = FormKeyDown
  OnKeyPress = FormKeyPress
  OnShow = FormShow
  TextHeight = 13
  object Label1: TLabel
    Left = 80
    Top = 40
    Width = 210
    Height = 25
    Caption = 'PRIPRAVA PODATKOV'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -21
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    Visible = False
  end
  object Label6: TLabel
    Left = 56
    Top = 13
    Width = 32
    Height = 16
    Caption = 'Jezik:'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
  end
  object Button1: TButton
    Left = 56
    Top = 55
    Width = 265
    Height = 41
    Caption = 'PRIPRAVA PODATKOV'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -21
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    OnClick = Button1Click
  end
  object cbJezikovnaSkupina: TcxLookupComboBox
    Left = 104
    Top = 8
    ParentFont = False
    Properties.DropDownAutoSize = True
    Properties.DropDownRows = 20
    Properties.KeyFieldNames = 'JEZIKOVNA_SKUPINA'
    Properties.ListColumns = <
      item
        Caption = 'Naziv'
        Width = 180
        FieldName = 'NAZIV'
      end
      item
        Caption = 'ISO oznaka'
        Width = 100
        FieldName = 'ISO_OZNAKA'
      end>
    Properties.ListOptions.SyncMode = True
    Properties.ListSource = dsJS
    Properties.OnChange = cbJezikovnaSkupinaPropertiesChange
    Style.Font.Charset = DEFAULT_CHARSET
    Style.Font.Color = clWindowText
    Style.Font.Height = -13
    Style.Font.Name = 'Tahoma'
    Style.Font.Style = []
    Style.LookAndFeel.NativeStyle = True
    Style.LookAndFeel.ScrollbarMode = sbmClassic
    Style.IsFontAssigned = True
    StyleDisabled.LookAndFeel.NativeStyle = True
    StyleDisabled.LookAndFeel.ScrollbarMode = sbmClassic
    StyleFocused.Color = clWindow
    StyleFocused.LookAndFeel.NativeStyle = True
    StyleFocused.LookAndFeel.ScrollbarMode = sbmClassic
    StyleHot.LookAndFeel.NativeStyle = True
    StyleHot.LookAndFeel.ScrollbarMode = sbmClassic
    TabOrder = 1
    Width = 217
  end
  object Timer1: TTimer
    OnTimer = Timer1Timer
    Left = 311
    Top = 16
  end
  object sqlJS: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'SELECT'
      'JEZIKOVNA_SKUPINA,'
      'NAZIV,'
      'UPPER(ISO_639_1) AS ISO_OZNAKA'
      'FROM'
      'JEZIKOVNA_SKUPINA'
      
        'WHERE JEZIKOVNA_SKUPINA <> 1 AND NULLIF(ISO_639_1,'#39#39') IS NOT NUL' +
        'L'
      'ORDER BY'
      'JEZIKOVNA_SKUPINA ASC')
    Left = 348
    Top = 28
    object sqlJSJEZIKOVNA_SKUPINA: TFloatField
      FieldName = 'JEZIKOVNA_SKUPINA'
      Origin = 'JEZIKOVNA_SKUPINA'
      Required = True
    end
    object sqlJSNAZIV: TStringField
      FieldName = 'NAZIV'
      Origin = 'NAZIV'
      Required = True
      Size = 30
    end
    object sqlJSISO_OZNAKA: TStringField
      FieldName = 'ISO_OZNAKA'
      Origin = 'ISO_OZNAKA'
      FixedChar = True
      Size = 2
    end
  end
  object dsJS: TDataSource
    DataSet = sqlJS
    Left = 348
    Top = 84
  end
end
