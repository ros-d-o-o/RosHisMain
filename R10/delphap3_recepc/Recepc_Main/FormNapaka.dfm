object frmNapaka: TfrmNapaka
  Left = 0
  Top = 0
  Caption = 'Napaka'
  ClientHeight = 281
  ClientWidth = 967
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poScreenCenter
  OnCreate = FormCreate
  OnShow = FormShow
  TextHeight = 13
  object SpeedButton1: TSpeedButton
    Left = 560
    Top = 152
    Width = 23
    Height = 22
  end
  object cxGrid1: TcxGrid
    Left = 0
    Top = 40
    Width = 967
    Height = 201
    Align = alClient
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    ExplicitWidth = 1372
    ExplicitHeight = 200
    object cxGrid1DBTableView1: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      DataController.DataSource = dsNapaka
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      OptionsCustomize.ColumnFiltering = False
      OptionsCustomize.ColumnGrouping = False
      OptionsData.Deleting = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsSelection.CellSelect = False
      OptionsView.GroupByBox = False
      object cxGrid1DBTableView1DATUM_NAPAKE: TcxGridDBColumn
        DataBinding.FieldName = 'DATUM_NAPAKE'
        Width = 79
      end
      object cxGrid1DBTableView1OBRAT: TcxGridDBColumn
        DataBinding.FieldName = 'OBRAT'
        Width = 157
      end
      object cxGrid1DBTableView1PRIJAVA_ID: TcxGridDBColumn
        DataBinding.FieldName = 'PRIJAVA_ID'
        Width = 60
      end
      object cxGrid1DBTableView1GOST: TcxGridDBColumn
        DataBinding.FieldName = 'GOST'
        Width = 169
      end
      object cxGrid1DBTableView1SOBA: TcxGridDBColumn
        DataBinding.FieldName = 'SOBA'
        Width = 48
      end
      object cxGrid1DBTableView1OPIS_NAPAKE: TcxGridDBColumn
        DataBinding.FieldName = 'OPIS_NAPAKE'
      end
    end
    object cxGrid1Level1: TcxGridLevel
      GridView = cxGrid1DBTableView1
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 241
    Width = 967
    Height = 40
    Align = alBottom
    TabOrder = 1
    ExplicitTop = 240
    ExplicitWidth = 1372
    DesignSize = (
      967
      40)
    object btnPodatGosta: TSpeedButton
      Left = 5
      Top = 6
      Width = 100
      Height = 25
      Caption = 'Podatki gosta'
      ImageIndex = 386
      Images = frmStylesRcp.IkoneRcp
      NumGlyphs = 2
      OnClick = btnPodatGostaClick
    end
    object btnBrisanjeStor: TSpeedButton
      Left = 111
      Top = 6
      Width = 142
      Height = 25
      Hint = 'Zabele'#382'i, da je napaka odpravljena'
      Caption = 'Napaka je odpravljena'
      ImageIndex = 3
      Images = frmStylesRcp.IkoneRcp
      NumGlyphs = 2
      ParentShowHint = False
      ShowHint = True
      OnClick = btnBrisanjeStorClick
    end
    object BitBtn1: TBitBtn
      Left = 886
      Top = 6
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Zapri'
      ImageIndex = 4
      Images = frmStylesRcp.IkoneRcp
      Kind = bkCancel
      NumGlyphs = 2
      TabOrder = 0
      ExplicitLeft = 1296
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 0
    Width = 967
    Height = 40
    Align = alTop
    Caption = 
      'Ajpes-eTurizem je pri po'#353'iljanju knjige gostov javil napake v po' +
      'datkih.'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 2
    ExplicitWidth = 1372
  end
  object sqlNapaka: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select N.VPISANO_DANURA DATUM_NAPAKE,'
      '       SM.NAZIV OBRAT,'
      '       N.PRIJAVA_ID,'
      '       G.GOST_ID,'
      '       G.NAZIV GOST,'
      '       PR.PROSTOR_ID SOBA,'
      '       cast(N.TEKST as varchar(400)) OPIS_NAPAKE,'
      '       NAPAKA_ID'
      'from NAPAKA N'
      '     left outer join PRIJAVA P on P.PRIJAVA_ID = N.PRIJAVA_ID'
      
        '     left outer join PREMESTITEV PR on PR.PRIJAVA_ID = P.PRIJAVA' +
        '_ID'
      '                                   and PR.VRSTA_STORITVE = 3'
      '                                   and PR.STATUS = '#39'A'#39
      '     left outer join GOST G on G.GOST_ID = P.GOST_ID'
      
        '     left outer join STR_MESTO SM on SM.STR_MESTO_ID = P.OBRAT_I' +
        'D'
      'where N.UREJENO_OSEBA_ID is null'
      '  and P.OBRAT_ID >= :OdObr'
      '  and P.OBRAT_ID <= :DoObr')
    Left = 368
    Top = 88
    ParamData = <
      item
        Name = 'ODOBR'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DOOBR'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object sqlNapakaDATUM_NAPAKE: TDateTimeField
      DisplayLabel = 'Datum'
      FieldName = 'DATUM_NAPAKE'
      Origin = 'DATUM_NAPAKE'
      Required = True
      DisplayFormat = 'dd.mm.yyyy hh:nn'
    end
    object sqlNapakaOBRAT: TStringField
      DisplayLabel = 'Obrat'
      FieldName = 'OBRAT'
      Origin = 'OBRAT'
      Size = 30
    end
    object sqlNapakaPRIJAVA_ID: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Prijava'
      FieldName = 'PRIJAVA_ID'
      Origin = 'PRIJAVA_ID'
    end
    object sqlNapakaGOST_ID: TFloatField
      FieldName = 'GOST_ID'
      Origin = 'GOST_ID'
      Visible = False
    end
    object sqlNapakaGOST: TStringField
      DisplayLabel = 'Ime gosta'
      FieldName = 'GOST'
      Origin = 'GOST'
      Size = 50
    end
    object sqlNapakaSOBA: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Soba'
      FieldName = 'SOBA'
      Origin = 'SOBA'
    end
    object sqlNapakaOPIS_NAPAKE: TStringField
      DisplayLabel = 'Opis napake'
      FieldName = 'OPIS_NAPAKE'
      Origin = 'OPIS_NAPAKE'
      Size = 400
    end
    object sqlNapakaNAPAKA_ID: TFloatField
      FieldName = 'NAPAKA_ID'
      Origin = 'NAPAKA_ID'
      Required = True
      Visible = False
    end
  end
  object dsNapaka: TDataSource
    DataSet = sqlNapaka
    Left = 464
    Top = 88
  end
  object sqlOsnMS: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select N.VPISANO_DANURA DATUM_NAPAKE,'
      '       SM.NAZIV OBRAT,'
      '       cast(N.PRIJAVA_ID as float) PRIJAVA_ID,'
      '       G.GOST_ID,'
      '       G.NAZIV GOST,'
      '       PR.PROSTOR_ID SOBA,'
      '       cast(N.TEKST as varchar(400)) OPIS_NAPAKE,'
      '       cast(N.NAPAKA_ID as float) NAPAKA_ID'
      'from NAPAKA N'
      '     left outer join PRIJAVA P on P.PRIJAVA_ID = N.PRIJAVA_ID'
      
        '     left outer join PREMESTITEV PR on PR.PRIJAVA_ID = P.PRIJAVA' +
        '_ID'
      '                                   and PR.VRSTA_STORITVE = 3'
      '                                   and PR.STATUS = '#39'A'#39
      '     left outer join GOST G on G.GOST_ID = P.GOST_ID'
      
        '     left outer join STR_MESTO SM on SM.STR_MESTO_ID = P.OBRAT_I' +
        'D'
      'where N.UREJENO_OSEBA_ID is null'
      '  and P.OBRAT_ID >= :OdObr'
      '  and P.OBRAT_ID <= :DoObr')
    Left = 568
    Top = 88
    ParamData = <
      item
        Name = 'ODOBR'
        ParamType = ptInput
      end
      item
        Name = 'DOOBR'
        ParamType = ptInput
      end>
  end
end
