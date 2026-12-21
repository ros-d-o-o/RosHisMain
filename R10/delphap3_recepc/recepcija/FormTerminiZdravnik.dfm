object frmTerminiZdravnik: TfrmTerminiZdravnik
  Left = 479
  Top = 235
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSizeToolWin
  Caption = 'Prikaz terminov'
  ClientHeight = 256
  ClientWidth = 394
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Tahoma'
  Font.Style = []
  FormStyle = fsStayOnTop
  OldCreateOrder = True
  Position = poScreenCenter
  OnActivate = FormActivate
  PixelsPerInch = 96
  TextHeight = 16
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 394
    Height = 32
    Align = alTop
    Color = 12477460
    ParentBackground = False
    TabOrder = 1
    object Label1: TLabel
      Left = 6
      Top = 6
      Width = 64
      Height = 16
      Caption = 'Za odbobje'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object edDatumOd: TwwDBDateTimePicker
      Left = 90
      Top = 4
      Width = 100
      Height = 24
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
    Top = 228
    Width = 394
    Height = 28
    Align = alBottom
    TabOrder = 2
    ExplicitTop = 188
    ExplicitWidth = 385
    object BitBtn2: TBitBtn
      Left = 203
      Top = 3
      Width = 65
      Height = 23
      Kind = bkOK
      NumGlyphs = 2
      TabOrder = 0
    end
    object BitBtn1: TBitBtn
      Left = 290
      Top = 3
      Width = 65
      Height = 23
      Kind = bkCancel
      NumGlyphs = 2
      TabOrder = 1
    end
  end
  object grdPodatki: TDBGrid
    Left = 0
    Top = 32
    Width = 394
    Height = 196
    Align = alClient
    BorderStyle = bsNone
    DataSource = dsZdravniki
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -13
    TitleFont.Name = 'Tahoma'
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
        Width = 100
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'USED2'
        Title.Caption = 'Mesto 2'
        Width = 100
        Visible = True
      end>
  end
  object sqlZdravniki: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select datum_ura, decode(USED,0,'#39#39','#39'  X'#39') USED1, decode(USED,0,'#39 +
        #39',decode(USED,1,'#39#39','#39'  X'#39')) USED2 from('
      'select DATUM_URA,'
      'count(USED) USED'
      'from ('
      'select EVENTDANURA.DATUM_URA,'
      
        '       decode(NAPOTNICA.STATUS,0,decode(NAPOTNICA.NAPOTNICA_ID,n' +
        'ull,null,1),decode(REZERVACIJA.REZERVACIJA_ID,null,null,1)) USED'
      'from EVENTDANURA,'
      
        '     (select distinct REZERVACIJA.REZERVACIJA_ID, REZERVACIJA.DA' +
        'T_ZDRAVNIK from REZERVACIJA, REZERV_DOLOCILA'
      
        '       where REZERVACIJA.REZERVACIJA_ID = REZERV_DOLOCILA.REZERV' +
        'ACIJA_ID'
      '         and nvl(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'S'#39
      '         and REZERVACIJA.DAT_ZDRAVNIK is not null'
      '         and REZERVACIJA.STATUS = '#39'Z'#39
      '     ) REZERVACIJA,'
      '     NAPOTNICA'
      'where EVENTDANURA.DATUM_URA = REZERVACIJA.DAT_ZDRAVNIK(+)'
      '  and EVENTDANURA.DATUM_URA = NAPOTNICA.DAT_ZDRAVNIK(+)'
      '  and Trunc(EVENTDANURA.DATUM_URA) = :DatumOd'
      ')'
      'group by DATUM_URA'
      ') where mod(to_number(to_char(datum_ura,'#39'mi'#39')),20) = 0'
      'order by  DATUM_URA')
    Left = 320
    Top = 65
    ParamData = <
      item
        Name = 'DatumOd'
        DataType = ftDate
        Value = 38107d
      end>
    object sqlZdravnikiDATUM_URA: TDateTimeField
      FieldName = 'DATUM_URA'
    end
    object sqlZdravnikiUSED1: TStringField
      DisplayWidth = 3
      FieldName = 'USED1'
      Size = 3
    end
    object sqlZdravnikiUSED2: TStringField
      DisplayWidth = 3
      FieldName = 'USED2'
      Size = 3
    end
  end
  object dsZdravniki: TDataSource
    DataSet = sqlZdravniki
    Left = 320
    Top = 117
  end
end
