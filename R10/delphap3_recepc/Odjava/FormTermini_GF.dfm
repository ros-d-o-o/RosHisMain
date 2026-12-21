object frmTermini_GF: TfrmTermini_GF
  Left = 333
  Top = 212
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSizeToolWin
  Caption = 'Prikaz terminov'
  ClientHeight = 214
  ClientWidth = 431
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  FormStyle = fsStayOnTop
  OldCreateOrder = True
  OnActivate = FormActivate
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 431
    Height = 23
    Align = alTop
    TabOrder = 1
    object Label1: TLabel
      Left = 6
      Top = 3
      Width = 70
      Height = 16
      Caption = 'Za odbobje'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object edDatumOd: TwwDBDateTimePicker
      Left = 80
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
  end
  object Panel2: TPanel
    Left = 0
    Top = 186
    Width = 431
    Height = 28
    Align = alBottom
    TabOrder = 2
    object BitBtn2: TBitBtn
      Left = 203
      Top = 3
      Width = 65
      Height = 23
      TabOrder = 0
      Kind = bkOK
    end
    object BitBtn1: TBitBtn
      Left = 290
      Top = 3
      Width = 65
      Height = 23
      TabOrder = 1
      Kind = bkCancel
    end
  end
  object grdPodatki: TDBGrid
    Left = 0
    Top = 23
    Width = 431
    Height = 163
    Align = alClient
    DataSource = dsGF
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    OnDblClick = grdPodatkiDblClick
    OnEnter = grdPodatkiEnter
    OnKeyDown = grdPodatkiKeyDown
    Columns = <
      item
        Expanded = False
        FieldName = 'DATUM_URA'
        Title.Caption = 'Datum in ura'
        Width = 150
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'USED1'
        Title.Caption = 'Mesto 1'
        Width = 60
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'USED2'
        Title.Caption = 'Mesto 2'
        Width = 60
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'USED3'
        Title.Caption = 'Mesto 3'
        Width = 60
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'USED4'
        Title.Caption = 'Mesto 4'
        Width = 60
        Visible = True
      end>
  end
  object sqlGF: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select datum_ura,'
      '       decode(USED,0,'#39#39','#39'  X'#39') USED1,'
      '       decode(sign(USED-1),1,'#39'  X'#39','#39#39') USED2,'
      '       decode(sign(USED-2),1,'#39'  X'#39','#39#39') USED3,'
      '       decode(sign(USED-3),1,'#39'  X'#39','#39#39') USED4'
      'from('
      'select DATUM_URA, count(USED) USED'
      'from ('
      'select EVENTDANURA.DATUM_URA,'
      '       decode(RACUN_STORITVE.RACUN_ID,null,null,1) USED'
      'from EVENTDANURA,RACUN_STORITVE'
      'where EVENTDANURA.DATUM_URA = RACUN_STORITVE.DATUM(+)'
      '  and nvl(RACUN_STORITVE.VRSTA_STORITVE,5) = 5'
      '  and nvl(RACUN_STORITVE.STATUS,0) <> 3'
      '  and Trunc(EVENTDANURA.DATUM_URA) = :DatumOd'
      ')'
      'group by DATUM_URA'
      ') where mod(to_number(to_char(datum_ura,'#39'mi'#39')),10) = 0')
    Left = 320
    Top = 65
    ParamData = <
      item
        DataType = ftDate
        Name = 'DatumOd'
        ParamType = ptUnknown
        Value = 38107d
      end>
    object sqlGFDATUM_URA: TDateTimeField
      FieldName = 'DATUM_URA'
    end
    object sqlGFUSED1: TStringField
      DisplayWidth = 3
      FieldName = 'USED1'
      Size = 3
    end
    object sqlGFUSED2: TStringField
      DisplayWidth = 3
      FieldName = 'USED2'
      Size = 3
    end
    object sqlGFUSED3: TStringField
      FieldName = 'USED3'
      Size = 3
    end
    object sqlGFUSED4: TStringField
      FieldName = 'USED4'
      Size = 3
    end
  end
  object dsGF: TDataSource
    DataSet = sqlGF
    Left = 320
    Top = 117
  end
end
