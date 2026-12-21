object frmTerminiObrokov: TfrmTerminiObrokov
  Left = 479
  Top = 235
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSizeToolWin
  Caption = 'Prikaz terminov'
  ClientHeight = 152
  ClientWidth = 730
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
    Width = 730
    Height = 32
    Align = alTop
    Caption = 'T e r m i n i    o b r o k o v'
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
      Visible = False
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
      Visible = False
      OnExit = edDatumOdExit
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 124
    Width = 730
    Height = 28
    Align = alBottom
    TabOrder = 2
    object BitBtn2: TBitBtn
      Left = 323
      Top = 3
      Width = 65
      Height = 23
      Kind = bkOK
      NumGlyphs = 2
      TabOrder = 0
    end
    object BitBtn1: TBitBtn
      Left = 402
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
    Width = 730
    Height = 92
    Align = alClient
    BorderStyle = bsNone
    DataSource = dsTerminiObr
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -13
    TitleFont.Name = 'Tahoma'
    TitleFont.Style = []
    OnDblClick = grdPodatkiDblClick
    OnEnter = grdPodatkiEnter
    OnKeyDown = grdPodatkiKeyDown
  end
  object dsTerminiObr: TDataSource
    DataSet = sqlTerminiObr
    Left = 440
    Top = 69
  end
  object sqlTerminiObr: TFDQuery
    ConnectionName = 'DBRECEPC'
    UpdateOptions.AssignedValues = [uvEDelete, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'select ID, NAZIV,'
      '       sum(Z1) Zaj_1,'
      '       sum(Z2) Zaj_2,'
      '       sum(Z3) Zaj_3,'
      '       sum(K1) Kos_1,'
      '       sum(K2) Kos_2,'
      '       sum(K3) Kos_3,'
      '       sum(V1) Vec_1,'
      '       sum(V2) Vec_2,'
      '       sum(V3) Vec_3'
      'from ('
      'select KUHINJA_ID ID, OBRAT_Z NAZIV,'
      '       case when coalesce(URA_Z,1)=1 then sum(Z) else 0 end Z1,'
      '       case when coalesce(URA_Z,1)=2 then sum(Z) else 0 end Z2,'
      '       case when coalesce(URA_Z,1)=3 then sum(Z) else 0 end Z3,'
      '       null K1,'
      '       null K2,'
      '       null K3,'
      '       null V1,'
      '       null V2,'
      '       null V3'
      'from KUHINJA_DAN'
      'where datum = :DatumZ'
      '  and OBRAT_ID between :ObratOd and :ObratDo'
      'group by KUHINJA_ID, OBRAT_Z, URA_Z'
      'having sum(Z) <> 0'
      'union all'
      'select KUHINJA_ID_K ID, OBRAT_K NAZIV,'
      '       null Z1,'
      '       null Z2,'
      '       null Z3,'
      '       case when coalesce(URA_K,1)=1 then sum(K) else 0 end K1,'
      '       case when coalesce(URA_K,1)=2 then sum(K) else 0 end K2,'
      '       case when coalesce(URA_K,1)=3 then sum(K) else 0 end K3,'
      '       null V1,'
      '       null V2,'
      '       null V3'
      'from KUHINJA_DAN'
      'where datum = :DatumK'
      '  and OBRAT_ID between :ObratOd and :ObratDo'
      'group by KUHINJA_ID_K, OBRAT_K, URA_K'
      'having sum(K) <> 0'
      'union all'
      'select KUHINJA_ID_V ID, OBRAT_V NAZIV,'
      '       null Z1,'
      '       null Z2,'
      '       null Z3,'
      '       null K1,'
      '       null K2,'
      '       null K3,'
      '       case when coalesce(URA_V,1)=1 then sum(V) else 0 end V1,'
      '       case when coalesce(URA_V,1)=2 then sum(V) else 0 end V2,'
      '       case when coalesce(URA_V,1)=3 then sum(V) else 0 end V3'
      'from  KUHINJA_DAN'
      'where datum = :DatumV'
      '  and OBRAT_ID between :ObratOd and :ObratDo'
      'group by KUHINJA_ID_V, OBRAT_V, URA_V'
      'having sum(V) <> 0'
      ')'
      'group by ID, NAZIV'
      'order by ID')
    Left = 352
    Top = 56
    ParamData = <
      item
        Name = 'DATUMZ'
        ParamType = ptInput
      end
      item
        Name = 'OBRATOD'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'OBRATDO'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DATUMK'
        ParamType = ptInput
      end
      item
        Name = 'DATUMV'
        ParamType = ptInput
      end>
    object sqlTerminiObrID: TFloatField
      FieldName = 'ID'
      Origin = 'ID'
      Visible = False
    end
    object sqlTerminiObrNAZIV: TStringField
      DisplayLabel = 'Restavracija'
      FieldName = 'NAZIV'
      Origin = 'NAZIV'
      ReadOnly = True
      Size = 30
    end
    object sqlTerminiObrZAJ_1: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Zaj.1'
      DisplayWidth = 7
      FieldName = 'ZAJ_1'
      Origin = 'ZAJ_1'
    end
    object sqlTerminiObrZAJ_2: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Zaj.2'
      DisplayWidth = 7
      FieldName = 'ZAJ_2'
      Origin = 'ZAJ_2'
    end
    object sqlTerminiObrZAJ_3: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Zaj.3'
      DisplayWidth = 7
      FieldName = 'ZAJ_3'
      Origin = 'ZAJ_3'
    end
    object sqlTerminiObrKOS_1: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Kos. 1'
      DisplayWidth = 7
      FieldName = 'KOS_1'
      Origin = 'KOS_1'
    end
    object sqlTerminiObrKOS_2: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Kos. 2'
      DisplayWidth = 7
      FieldName = 'KOS_2'
      Origin = 'KOS_2'
    end
    object sqlTerminiObrKOS_3: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Kos. 3'
      DisplayWidth = 7
      FieldName = 'KOS_3'
      Origin = 'KOS_3'
    end
    object sqlTerminiObrVEC_1: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Ve'#269'. 1'
      DisplayWidth = 7
      FieldName = 'VEC_1'
      Origin = 'VEC_1'
    end
    object sqlTerminiObrVEC_2: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Ve'#269'. 2'
      DisplayWidth = 7
      FieldName = 'VEC_2'
      Origin = 'VEC_2'
    end
    object sqlTerminiObrVEC_3: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Ve'#269'. 3'
      DisplayWidth = 7
      FieldName = 'VEC_3'
      Origin = 'VEC_3'
    end
  end
end
