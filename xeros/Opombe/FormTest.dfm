object frmTestSplitter: TfrmTestSplitter
  Left = 0
  Top = 0
  Caption = 'frmTestSplitter'
  ClientHeight = 688
  ClientWidth = 1039
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object Splitter1: TSplitter
    Left = 0
    Top = 41
    Width = 1039
    Height = 12
    Cursor = crVSplit
    Align = alTop
    ExplicitTop = 35
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 1039
    Height = 41
    Align = alTop
    Caption = 'Panel1'
    TabOrder = 0
    ExplicitWidth = 635
  end
  object Panel2: TPanel
    Left = 0
    Top = 53
    Width = 1039
    Height = 635
    Align = alClient
    Caption = 'Panel1'
    TabOrder = 1
    ExplicitWidth = 635
    ExplicitHeight = 246
    DesignSize = (
      1039
      635)
    object DBNavigator1: TDBNavigator
      Left = 48
      Top = 16
      Width = 240
      Height = 25
      DataSource = DataSource1
      TabOrder = 0
    end
    object DBMemo1: TDBMemo
      Left = 24
      Top = 47
      Width = 337
      Height = 161
      DataField = 'OPOMBA'
      DataSource = DataSource1
      TabOrder = 1
    end
    object Button1: TButton
      Left = 376
      Top = 33
      Width = 75
      Height = 25
      Caption = 'Button1'
      TabOrder = 2
      OnClick = Button1Click
      OnEnter = Button1Enter
    end
    object Edit1: TEdit
      Left = 376
      Top = 6
      Width = 105
      Height = 21
      TabOrder = 3
      Text = 'Edit1'
    end
    object PageControl1: TPageControl
      Left = 536
      Top = 6
      Width = 503
      Height = 627
      ActivePage = TabSheet1
      Anchors = [akLeft, akTop, akRight, akBottom]
      TabOrder = 4
      object TabSheet1: TTabSheet
        Caption = 'Opomba 1'
        ExplicitLeft = 0
        ExplicitTop = 0
        ExplicitWidth = 483
        ExplicitHeight = 317
        object Panel3: TPanel
          Left = 0
          Top = 0
          Width = 495
          Height = 41
          Align = alTop
          Caption = 'Panel3'
          TabOrder = 0
          ExplicitLeft = 96
          ExplicitTop = 16
          ExplicitWidth = 185
          object Button2: TButton
            Left = 8
            Top = 8
            Width = 75
            Height = 25
            Caption = 'Button2'
            TabOrder = 0
            OnClick = Button2Click
          end
          object Button4: TButton
            Left = 416
            Top = 10
            Width = 75
            Height = 25
            Caption = 'Button2'
            TabOrder = 1
            OnClick = Button4Click
          end
        end
        object PanelOpomba1: TPanel
          Left = 0
          Top = 41
          Width = 495
          Height = 558
          Align = alClient
          Caption = 'PanelOpomba1'
          TabOrder = 1
          ExplicitLeft = 32
          ExplicitTop = 88
          ExplicitWidth = 185
          ExplicitHeight = 41
        end
      end
      object TabSheet2: TTabSheet
        Caption = 'Opomba2'
        ImageIndex = 1
        ExplicitLeft = 0
        ExplicitTop = 0
        ExplicitWidth = 483
        ExplicitHeight = 317
        object Panel5: TPanel
          Left = 0
          Top = 0
          Width = 495
          Height = 41
          Align = alTop
          Caption = 'Panel5'
          TabOrder = 0
          ExplicitTop = 8
          ExplicitWidth = 483
          object Button3: TButton
            Left = 8
            Top = 8
            Width = 75
            Height = 25
            Caption = 'Button3'
            TabOrder = 0
            OnClick = Button3Click
          end
        end
        object PanelOpomba2: TPanel
          Left = 0
          Top = 41
          Width = 495
          Height = 558
          Align = alClient
          Caption = 'PanelOpomba2'
          TabOrder = 1
          ExplicitLeft = 32
          ExplicitTop = 88
          ExplicitWidth = 185
          ExplicitHeight = 41
        end
      end
    end
  end
  object sqlHISOpomba: TFDQuery
    Active = True
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'SELECT '
      ' HIS_OPOMBE.ZA_BRANJE, '
      ' HIS_OPOMBE.V_UPORABI,  '
      ' HIS_OPOMBE.KOLICINA,  '
      ' HIS_OPOMBE.DATUM_SPREMEMBE, '
      ' HIS_OPOMBE.CENA,'
      ' obv.ALARM_PREJEMNIK,   '
      ' HIS_OPOMBE.ALARM_STATUS,  '
      
        ' CASE WHEN COALESCE(HIS_OPOMBE.ALARM_STATUS,0) = 0 THEN '#39'Neaktiv' +
        'en'#39' ELSE '#39'Aktiven'#39' END AS ALARM_STATUS_OPIS,  '
      ' HIS_OPOMBE.ALARM_DATUM,'
      ' HIS_OPOMBE.ZA_STRM_ID,'
      ' STR_MESTO.NAZIV AS STR_MESTO_NAZIV,'
      ' HIS_OPOMBE.AI,HIS_OPOMBE.IZVOR_ID, '
      ' HIS_IZVOR_OPOMBE.NAZIV AS NAZIV_IZVOR, '
      ' HIS_IZVOR_OPOMBE.BARVA AS IZVOR_BARVA, '
      ' HIS_OPOMBE.ID, HIS_OPOMBE.ID_D,  '
      ' HIS_OPOMBE.OPOMBA,'
      ' HIS_OPOMBE.DATUM_VPISA, '
      ' HIS_OPOMBE.DATUM_VELJ_OD,'
      ' HIS_OPOMBE.DATUM_VELJ_DO, '
      ' HIS_OPOMBE.OSEBA_ID, OSEBJE.NAZIV AS NAZIV_OSEBA,'
      ' HIS_OPOMBE.TIP_ID'
      'FROM HIS_OPOMBE '
      
        ' LEFT OUTER JOIN HIS_IZVOR_OPOMBE ON HIS_IZVOR_OPOMBE.IZVOR_ID =' +
        ' HIS_OPOMBE.IZVOR_ID'
      ' LEFT OUTER JOIN OSEBJE ON OSEBJE.OSEBA_ID = HIS_OPOMBE.OSEBA_ID'
      
        ' LEFT OUTER JOIN HIS_DOSTOP_OPOMBE ON HIS_DOSTOP_OPOMBE.TIP_ID =' +
        ' HIS_OPOMBE.TIP_ID AND HIS_DOSTOP_OPOMBE.IZVOR_ID = HIS_OPOMBE.I' +
        'ZVOR_ID '
      
        ' LEFT OUTER JOIN STR_MESTO ON STR_MESTO.STR_MESTO_ID = HIS_OPOMB' +
        'E.ZA_STRM_ID'
      ' LEFT JOIN ('
      
        '    SELECT HIS_OPOMBE_TIP_VR.AI, LISTAGG(HIS_TIP_OPOMBE.NAZIV, '#39 +
        ', '#39') WITHIN GROUP (ORDER BY HIS_TIP_OPOMBE.TIP_ID) AS ALARM_PREJ' +
        'EMNIK    --HIS_TIP_OPOMBE.NAZIV, '
      '    FROM HIS_OPOMBE_TIP_VR '
      
        '    LEFT JOIN HIS_TIP_OPOMBE ON HIS_OPOMBE_TIP_VR.TIP_ID = HIS_T' +
        'IP_OPOMBE.TIP_ID'
      '    GROUP BY HIS_OPOMBE_TIP_VR.AI'
      ' ) obv ON HIS_OPOMBE.AI = obv.AI'
      'WHERE (HIS_OPOMBE.IZVOR_ID = :IZVOR_OPERACIJE) AND'
      ' ((HIS_OPOMBE.IZVOR_ID = 1 AND HIS_OPOMBE.ID = :CENIK) OR '
      ' (HIS_OPOMBE.IZVOR_ID = 2 AND HIS_OPOMBE.ID = :POGODBA) OR'
      
        ' (HIS_OPOMBE.IZVOR_ID = 3 AND HIS_OPOMBE.ID = :REZERVACIJA AND C' +
        'OALESCE(HIS_OPOMBE.ID_D,0)=0) OR '
      
        ' (HIS_OPOMBE.IZVOR_ID = 4 AND HIS_OPOMBE.ID = :REZERVACIJA AND H' +
        'IS_OPOMBE.ID_D = :DOLOCILO) OR  '
      ' (HIS_OPOMBE.IZVOR_ID = 5 AND HIS_OPOMBE.ID = :PRIJAVA) OR  '
      ' (HIS_OPOMBE.IZVOR_ID = 6 AND HIS_OPOMBE.ID = :GOST) OR  '
      ' (HIS_OPOMBE.IZVOR_ID = 7 AND HIS_OPOMBE.ID = :RACUN))'
      'ORDER BY HIS_OPOMBE.DATUM_VPISA DESC')
    Left = 591
    Top = 8
    ParamData = <
      item
        Name = 'IZVOR_OPERACIJE'
        DataType = ftInteger
        ParamType = ptInput
        Value = 3
      end
      item
        Name = 'CENIK'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'POGODBA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'REZERVACIJA'
        DataType = ftInteger
        ParamType = ptInput
        Value = 366443
      end
      item
        Name = 'DOLOCILO'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PRIJAVA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'GOST'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'RACUN'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object sqlHISOpombaZA_BRANJE: TFloatField
      FieldName = 'ZA_BRANJE'
      Origin = 'ZA_BRANJE'
    end
    object sqlHISOpombaV_UPORABI: TFloatField
      FieldName = 'V_UPORABI'
      Origin = 'V_UPORABI'
    end
    object sqlHISOpombaKOLICINA: TFloatField
      FieldName = 'KOLICINA'
      Origin = 'KOLICINA'
    end
    object sqlHISOpombaDATUM_SPREMEMBE: TDateTimeField
      FieldName = 'DATUM_SPREMEMBE'
      Origin = 'DATUM_SPREMEMBE'
    end
    object sqlHISOpombaCENA: TFloatField
      FieldName = 'CENA'
      Origin = 'CENA'
    end
    object sqlHISOpombaALARM_PREJEMNIK: TStringField
      FieldName = 'ALARM_PREJEMNIK'
      Origin = 'ALARM_PREJEMNIK'
      Size = 4000
    end
    object sqlHISOpombaALARM_STATUS: TFloatField
      FieldName = 'ALARM_STATUS'
      Origin = 'ALARM_STATUS'
    end
    object sqlHISOpombaALARM_STATUS_OPIS: TStringField
      FieldName = 'ALARM_STATUS_OPIS'
      Origin = 'ALARM_STATUS_OPIS'
      Size = 9
    end
    object sqlHISOpombaALARM_DATUM: TDateTimeField
      FieldName = 'ALARM_DATUM'
      Origin = 'ALARM_DATUM'
    end
    object sqlHISOpombaZA_STRM_ID: TFloatField
      FieldName = 'ZA_STRM_ID'
      Origin = 'ZA_STRM_ID'
    end
    object sqlHISOpombaSTR_MESTO_NAZIV: TStringField
      FieldName = 'STR_MESTO_NAZIV'
      Origin = 'STR_MESTO_NAZIV'
      Size = 30
    end
    object sqlHISOpombaAI: TFloatField
      FieldName = 'AI'
      Origin = 'AI'
      Required = True
    end
    object sqlHISOpombaIZVOR_ID: TFloatField
      FieldName = 'IZVOR_ID'
      Origin = 'IZVOR_ID'
      Required = True
    end
    object sqlHISOpombaNAZIV_IZVOR: TStringField
      FieldName = 'NAZIV_IZVOR'
      Origin = 'NAZIV_IZVOR'
      Size = 30
    end
    object sqlHISOpombaIZVOR_BARVA: TFloatField
      FieldName = 'IZVOR_BARVA'
      Origin = 'IZVOR_BARVA'
    end
    object sqlHISOpombaID: TFloatField
      FieldName = 'ID'
      Origin = 'ID'
      Required = True
    end
    object sqlHISOpombaID_D: TFloatField
      FieldName = 'ID_D'
      Origin = 'ID_D'
    end
    object sqlHISOpombaOPOMBA: TMemoField
      FieldName = 'OPOMBA'
      Origin = 'OPOMBA'
      BlobType = ftOraClob
    end
    object sqlHISOpombaDATUM_VPISA: TDateTimeField
      FieldName = 'DATUM_VPISA'
      Origin = 'DATUM_VPISA'
    end
    object sqlHISOpombaDATUM_VELJ_OD: TDateTimeField
      FieldName = 'DATUM_VELJ_OD'
      Origin = 'DATUM_VELJ_OD'
    end
    object sqlHISOpombaDATUM_VELJ_DO: TDateTimeField
      FieldName = 'DATUM_VELJ_DO'
      Origin = 'DATUM_VELJ_DO'
    end
    object sqlHISOpombaOSEBA_ID: TFloatField
      FieldName = 'OSEBA_ID'
      Origin = 'OSEBA_ID'
    end
    object sqlHISOpombaNAZIV_OSEBA: TStringField
      FieldName = 'NAZIV_OSEBA'
      Origin = 'NAZIV_OSEBA'
      Size = 50
    end
    object sqlHISOpombaTIP_ID: TFloatField
      FieldName = 'TIP_ID'
      Origin = 'TIP_ID'
      Required = True
    end
  end
  object DataSource1: TDataSource
    DataSet = sqlHISOpomba
    Left = 664
    Top = 5
  end
end
