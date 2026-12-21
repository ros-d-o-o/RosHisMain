object frmZasedenostSobe: TfrmZasedenostSobe
  Left = 1010
  Top = 155
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSizeToolWin
  Caption = 'Prikaz prostih sob'
  ClientHeight = 214
  ClientWidth = 262
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  FormStyle = fsStayOnTop
  OldCreateOrder = True
  Position = poScreenCenter
  OnActivate = FormActivate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object grdPodatki: TStringGrid
    Left = 0
    Top = 23
    Width = 262
    Height = 165
    Align = alClient
    DefaultRowHeight = 17
    RowCount = 9
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 0
    OnEnter = grdPodatkiEnter
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 262
    Height = 23
    Align = alTop
    TabOrder = 2
    object Label1: TLabel
      Left = 2
      Top = 5
      Width = 40
      Height = 13
      Caption = 'Odbobje'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label2: TLabel
      Left = 166
      Top = 5
      Width = 9
      Height = 13
      Caption = '---'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label3: TLabel
      Left = 129
      Top = 5
      Width = 9
      Height = 13
      Caption = '---'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object edDatumOd: TwwDBDateTimePicker
      Left = 44
      Top = 1
      Width = 85
      Height = 21
      CalendarAttributes.Font.Charset = DEFAULT_CHARSET
      CalendarAttributes.Font.Color = clWindowText
      CalendarAttributes.Font.Height = -11
      CalendarAttributes.Font.Name = 'MS Sans Serif'
      CalendarAttributes.Font.Style = []
      Epoch = 1950
      ShowButton = True
      TabOrder = 0
      UnboundDataType = wwDTEdtDate
      OnExit = edDatumOdExit
    end
    object edDatumDo: TwwDBDateTimePicker
      Left = 176
      Top = 1
      Width = 85
      Height = 21
      CalendarAttributes.Font.Charset = DEFAULT_CHARSET
      CalendarAttributes.Font.Color = clWindowText
      CalendarAttributes.Font.Height = -11
      CalendarAttributes.Font.Name = 'MS Sans Serif'
      CalendarAttributes.Font.Style = []
      Epoch = 1950
      ShowButton = True
      TabOrder = 2
      OnExit = edDatumOdExit
    end
    object edDni: TEdit
      Left = 139
      Top = 1
      Width = 26
      Height = 21
      TabOrder = 1
      Text = 'edDni'
      OnChange = edDniChange
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 188
    Width = 262
    Height = 26
    Align = alBottom
    TabOrder = 1
    object BitBtn1: TBitBtn
      Left = 20
      Top = 1
      Width = 75
      Height = 24
      TabOrder = 0
      Kind = bkClose
    end
    object ScrollBox1: TScrollBox
      Left = 156
      Top = 1
      Width = 105
      Height = 24
      HorzScrollBar.Visible = False
      VertScrollBar.Visible = False
      Align = alRight
      BorderStyle = bsNone
      TabOrder = 1
      object Edit1: TEdit
        Left = 11
        Top = 0
        Width = 44
        Height = 24
        TabStop = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
        ReadOnly = True
        TabOrder = 0
        Text = 'Edit1'
      end
      object Edit2: TEdit
        Left = 56
        Top = 0
        Width = 44
        Height = 24
        TabStop = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
        ReadOnly = True
        TabOrder = 1
        Text = 'Edit2'
      end
    end
  end
  object sqlTipiObr: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select TIP_PROSTOR.TIP_PROSTOR_ID,TIP_PROSTOR.NAZIV,INVERTI.KAPA' +
        'CITETA,INVERTI.KAPACITETA_L,'
      '       INVERTI.OBRAT_ID'
      'from INVERTI,TIP_PROSTOR'
      'where INVERTI.TIP_PROSTOR_ID=TIP_PROSTOR.TIP_PROSTOR_ID'
      '  and TIP_PROSTOR.VRSTA_PROSTORA=0'
      '  and INVERTI.PROSTOR_ID=0'
      '  and INVERTI.DATUM=:datum'
      '  and INVERTI.OBRAT_ID=:obrat'
      'order by TIP_PROSTOR.TIP_PROSTOR_ID')
    Left = 223
    Top = 44
    ParamData = <
      item
        DataType = ftDateTime
        Name = 'datum'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'obrat'
        ParamType = ptUnknown
      end>
    object sqlTipiObrTIP_PROSTOR_ID: TFloatField
      FieldName = 'TIP_PROSTOR_ID'

    end
    object sqlTipiObrNAZIV: TStringField
      FieldName = 'NAZIV'

      Size = 30
    end
    object sqlTipiObrKAPACITETA: TFloatField
      FieldName = 'KAPACITETA'

    end
    object sqlTipiObrKAPACITETA_L: TFloatField
      FieldName = 'KAPACITETA_L'

    end
    object sqlTipiObrOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'

    end
  end
end
