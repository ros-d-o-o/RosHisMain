object frmTerminiDragon: TfrmTerminiDragon
  Left = 479
  Top = 235
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSizeToolWin
  Caption = 'Prikaz terminov'
  ClientHeight = 297
  ClientWidth = 404
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Tahoma'
  Font.Style = []
  FormStyle = fsStayOnTop
  Position = poScreenCenter
  OnActivate = FormActivate
  TextHeight = 16
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 404
    Height = 32
    Align = alTop
    Color = 12477460
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentBackground = False
    ParentFont = False
    TabOrder = 0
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
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      ShowButton = True
      TabOrder = 0
      UnboundDataType = wwDTEdtDate
      OnExit = edDatumOdExit
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 260
    Width = 404
    Height = 37
    Align = alBottom
    TabOrder = 2
    ExplicitTop = 272
    ExplicitWidth = 412
    object BitBtn2: TBitBtn
      Left = 203
      Top = 3
      Width = 75
      Height = 26
      Kind = bkOK
      NumGlyphs = 2
      TabOrder = 1
    end
    object BitBtn1: TBitBtn
      Left = 290
      Top = 3
      Width = 75
      Height = 26
      Kind = bkCancel
      NumGlyphs = 2
      TabOrder = 2
    end
    object BitBtn3: TBitBtn
      Left = 16
      Top = 2
      Width = 75
      Height = 25
      Caption = 'BitBtn3'
      TabOrder = 0
      OnClick = BitBtn3Click
    end
  end
  object grdPodatki: TDBGrid
    Left = 0
    Top = 32
    Width = 404
    Height = 228
    Align = alClient
    BorderStyle = bsNone
    DataSource = dsTime
    TabOrder = 1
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
        FieldName = 'URA'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'KAPACITETA'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'KOLIKO'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NOVO'
        Visible = True
      end>
  end
  object sqlRezerv_tran: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'select RT.REZ_TRAN_ID,'
      '       RT.REZERVACIJA_ID,'
      '       RT.ID_TRAN,'
      '       RT.ID_ORG,'
      '       RT.DATUM_VPISA,'
      '       RT.ID_CLIENT,'
      '       RT.ID_PRICE,'
      '       RT.VRSTA_STORITVE,'
      '       RT.STORITEV_ID,'
      '       S.NAZIV,'
      '       RT.ID_TIMETABLE,'
      '       RT.DATUM_ZAC,'
      '       RT.CENA,'
      '       RT.KOLICINA,'
      '       RTS.SUM_KOL'
      'from REZERV_TRAN RT'
      
        '     left outer join STORITEV S on RT.VRSTA_STORITVE = S.VRSTA_S' +
        'TORITVE'
      
        '                               and RT.STORITEV_ID = S.STORITEV_I' +
        'D'
      
        '     left outer join (select REZERVACIJA_ID, sum(KOLICINA) SUM_K' +
        'OL from REZERV_TRAN group by REZERVACIJA_ID) RTS'
      
        '                                on RT.REZERVACIJA_ID = RTS.REZER' +
        'VACIJA_ID'
      'where RT.REZERVACIJA_ID = :Rez'
      '')
    Left = 320
    Top = 65
    ParamData = <
      item
        Name = 'Rez'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object sqlRezerv_tranREZ_TRAN_ID: TFloatField
      FieldName = 'REZ_TRAN_ID'
      Origin = 'DBRECEPC.REZERV_TRAN.REZ_TRAN_ID'
    end
    object sqlRezerv_tranREZERVACIJA_ID: TFloatField
      FieldName = 'REZERVACIJA_ID'
      Origin = 'DBRECEPC.REZERV_TRAN.REZERVACIJA_ID'
    end
    object sqlRezerv_tranID_TRAN: TFloatField
      DisplayLabel = 'ID rezervacije'
      FieldName = 'ID_TRAN'
      Origin = 'DBRECEPC.REZERV_TRAN.ID_TRAN'
    end
    object sqlRezerv_tranID_ORG: TFloatField
      FieldName = 'ID_ORG'
      Origin = 'DBRECEPC.REZERV_TRAN.ID_ORG'
    end
    object sqlRezerv_tranDATUM_VPISA: TDateTimeField
      DisplayLabel = 'Datum vpisa'
      FieldName = 'DATUM_VPISA'
      Origin = 'DBRECEPC.REZERV_TRAN.DATUM_VPISA'
    end
    object sqlRezerv_tranID_CLIENT: TFloatField
      FieldName = 'ID_CLIENT'
      Origin = 'DBRECEPC.REZERV_TRAN.ID_CLIENT'
    end
    object sqlRezerv_tranVRSTA_STORITVE: TFloatField
      FieldName = 'VRSTA_STORITVE'
      Origin = 'DBRECEPC.REZERV_TRAN.VRSTA_STORITVE'
    end
    object sqlRezerv_tranSTORITEV_ID: TFloatField
      FieldName = 'STORITEV_ID'
      Origin = 'DBRECEPC.REZERV_TRAN.STORITEV_ID'
    end
    object sqlRezerv_tranNAZIV: TStringField
      DisplayLabel = 'Naziv storitve'
      FieldName = 'NAZIV'
      Origin = 'DBRECEPC.STORITEV.NAZIV'
      Size = 30
    end
    object sqlRezerv_tranID_TIMETABLE: TFloatField
      FieldName = 'ID_TIMETABLE'
      Origin = 'ID_TIMETABLE'
    end
    object sqlRezerv_tranDATUM_ZAC: TDateTimeField
      DisplayLabel = 'Datum in ura'
      FieldName = 'DATUM_ZAC'
      Origin = 'DBRECEPC.REZERV_TRAN.DATUM_ZAC'
    end
    object sqlRezerv_tranCENA: TFloatField
      DisplayLabel = 'Cena'
      FieldName = 'CENA'
      Origin = 'DBRECEPC.REZERV_TRAN.CENA'
    end
    object sqlRezerv_tranKOLICINA: TFloatField
      DisplayLabel = 'Koli'#269'ina'
      FieldName = 'KOLICINA'
      Origin = 'DBRECEPC.REZERV_TRAN.KOLICINA'
    end
    object sqlRezerv_tranID_PRICE: TFloatField
      FieldName = 'ID_PRICE'
      Origin = 'ID_PRICE'
    end
    object sqlRezerv_tranSUM_KOL: TFloatField
      FieldName = 'SUM_KOL'
      Origin = 'SUM_KOL'
    end
  end
  object dsRezerv_tran: TDataSource
    DataSet = sqlRezerv_tran
    Left = 320
    Top = 117
  end
  object tblTime: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'pTime'
    Left = 130
    Top = 78
    object tblTimeTIMETBL: TFloatField
      FieldName = 'TIMETBL'
      Origin = 'TIMETBL'
    end
    object tblTimeURA: TDateTimeField
      FieldName = 'URA'
      Origin = 'URA'
    end
    object tblTimeKAPACITETA: TFloatField
      FieldName = 'KAPACITETA'
      Origin = 'KAPACITETA'
    end
    object tblTimeKOLIKO: TFloatField
      FieldName = 'KOLIKO'
      Origin = 'KOLIKO'
    end
    object tblTimeNOVO: TFloatField
      FieldName = 'NOVO'
      Origin = 'NOVO'
    end
  end
  object dsTime: TDataSource
    DataSet = tblTime
    Left = 190
    Top = 78
  end
  object sqlTime: TFDQuery
    Filtered = True
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      
        'select 0.0 as TimeTbl, SysDate as URA, 0.0 as KAPACITETA, 0.0 as' +
        ' KOLIKO, 0.0 as NOVO from dual')
    Left = 34
    Top = 78
    object sqlTimeTIMETBL: TFloatField
      FieldName = 'TIMETBL'
      Origin = 'TIMETBL'
    end
    object sqlTimeURA: TDateTimeField
      FieldName = 'URA'
      Origin = 'URA'
    end
    object sqlTimeKAPACITETA: TFloatField
      FieldName = 'KAPACITETA'
      Origin = 'KAPACITETA'
    end
    object sqlTimeKOLIKO: TFloatField
      FieldName = 'KOLIKO'
      Origin = 'KOLIKO'
    end
    object sqlTimeNOVO: TFloatField
      FieldName = 'NOVO'
      Origin = 'NOVO'
    end
  end
  object pTime: TDataSetProvider
    DataSet = sqlTime
    Left = 82
    Top = 78
  end
  object sqlStoritev_tran: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'with'
      'REZ as'
      '('
      'select VRSTA_STORITVE, STORITEV_ID, NAZIV, VEZNASIFRA_ID,'
      '       sum(KOLICINA) as KOLICINA, CENA'
      'from ('
      
        'select S.VRSTA_STORITVE, S.STORITEV_ID, S.NAZIV, S.VEZNASIFRA_ID' +
        ','
      '       RD.KOLIKO_OSEB * CS.KOLICINA as KOLICINA, CC.CENA'
      
        'from REZERV_DOLOCILA RD, REZERV_STORITVE RS, CENIK_SEST CS, CENI' +
        'K_SESTAV_VR CC, STORITEV S'
      'where S.LISTEK = 1'
      '  and coalesce(S.VEZNASIFRA_ID, '#39'0'#39') <> '#39'0'#39
      '  and CC.VALUTA_ID = 978'
      '  and CS.SES_CENIK_AI = CC.SES_CENIK_AI'
      '  and CS.VRSTA_STORITVE = S.VRSTA_STORITVE'
      '  and CS.STORITEV_ID = S.STORITEV_ID'
      '  and CS.VRSTA_STORITVE >= 5'
      '  and RS.CENIK_AI = CS.CENIK_AI'
      '  and RS.VRSTA_STORITVE >= 3'
      '  and RD.REZERVACIJA_ID = RS.REZERVACIJA_ID'
      '  and RD.DOLOCILO_ID = RS.DOLOCILO_ID'
      '  and coalesce(RD.STATUS,'#39' '#39') <> '#39'S'#39
      '  and RD.REZERVACIJA_ID = :Rez'
      'union all'
      
        'select S.VRSTA_STORITVE, S.STORITEV_ID, S.NAZIV, S.VEZNASIFRA_ID' +
        ','
      '       RS.KOLICINA, RS.CENA'
      'from REZERV_DOLOCILA RD, REZERV_STORITVE RS, STORITEV S'
      'where S.LISTEK = 1'
      '  and coalesce(S.VEZNASIFRA_ID,'#39'0'#39') <> '#39'0'#39
      '  and RS.VRSTA_STORITVE = S.VRSTA_STORITVE'
      '  and RS.STORITEV_ID = S.STORITEV_ID'
      '  and RS.VRSTA_STORITVE >= 5'
      '  and RD.REZERVACIJA_ID = RS.REZERVACIJA_ID'
      '  and RD.DOLOCILO_ID = RS.DOLOCILO_ID'
      '  and coalesce(RD.STATUS,'#39' '#39') <> '#39'S'#39
      '  and RD.REZERVACIJA_ID = :Rez'
      ')'
      'group by VRSTA_STORITVE, STORITEV_ID, NAZIV, VEZNASIFRA_ID, CENA'
      ')'
      'select REZ.VRSTA_STORITVE,'
      '       REZ.STORITEV_ID,'
      '       REZ.NAZIV,'
      '       REZ.VEZNASIFRA_ID,'
      '       REZ.KOLICINA,'
      '       REZ.CENA,'
      '       RSS.SUM_KOL'
      'from REZ,'
      '    (select sum(KOLICINA) SUM_KOL'
      '    from REZ) RSS'
      '')
    Left = 322
    Top = 174
    ParamData = <
      item
        Name = 'Rez'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object sqlStoritev_tranVRSTA_STORITVE: TFloatField
      FieldName = 'VRSTA_STORITVE'
    end
    object sqlStoritev_tranSTORITEV_ID: TFloatField
      FieldName = 'STORITEV_ID'
    end
    object sqlStoritev_tranNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 30
    end
    object sqlStoritev_tranVEZNASIFRA_ID: TStringField
      FieldName = 'VEZNASIFRA_ID'
      Size = 15
    end
    object sqlStoritev_tranKOLICINA: TFloatField
      FieldName = 'KOLICINA'
    end
    object sqlStoritev_tranCENA: TFloatField
      FieldName = 'CENA'
    end
    object sqlStoritev_tranSUM_KOL: TFloatField
      FieldName = 'SUM_KOL'
      Origin = 'SUM_KOL'
    end
  end
end
