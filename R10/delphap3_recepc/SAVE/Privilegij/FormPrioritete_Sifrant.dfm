object FrmPrioritete_Sifrant: TFrmPrioritete_Sifrant
  Left = 302
  Top = 146
  Width = 396
  Height = 457
  Caption = 'Prioritete'
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poScreenCenter
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object PnlIzbira: TPanel
    Left = 0
    Top = 0
    Width = 388
    Height = 49
    Align = alTop
    TabOrder = 0
    object Label1: TLabel
      Left = 8
      Top = 8
      Width = 50
      Height = 16
      Caption = 'Projekt'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object SpinEdit1: TSpinEdit
      Left = 64
      Top = 8
      Width = 49
      Height = 26
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      MaxValue = 100
      MinValue = 1
      ParentFont = False
      TabOrder = 0
      Value = 1
      OnKeyDown = SpinEdit1KeyDown
    end
  end
  object PnlOK: TPanel
    Left = 0
    Top = 389
    Width = 388
    Height = 41
    Align = alBottom
    TabOrder = 1
    object BitBtn1: TBitBtn
      Left = 168
      Top = 8
      Width = 75
      Height = 25
      Caption = '&Zapri'
      TabOrder = 0
      Kind = bkCancel
    end
  end
  object PnlSredina: TPanel
    Left = 0
    Top = 49
    Width = 388
    Height = 340
    Align = alClient
    TabOrder = 2
    object DBGrid1: TDBGrid
      Left = 1
      Top = 1
      Width = 386
      Height = 338
      Align = alClient
      DataSource = DSPrioritete_OSebja
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -11
      TitleFont.Name = 'MS Sans Serif'
      TitleFont.Style = []
      OnDblClick = DBGrid1DblClick
      OnKeyDown = DBGrid1KeyDown
      Columns = <
        item
          Alignment = taLeftJustify
          FieldName = 'OSEBA_ID'
          Title.Caption = 'OSEBA'
          Width = 40
        end
        item
          FieldName = 'naziv'
          Title.Caption = 'NAZIV'
        end>
    end
  end
  object sqlPrioritete_Osebja: TFDQuery
    BeforeOpen = sqlPrioritete_OsebjaBeforeOpen
    BeforePost = sqlPrioritete_OsebjaBeforePost
    AfterPost = sqlPrioritete_OsebjaAfterPost
    OnNewRecord = sqlPrioritete_OsebjaNewRecord
    ConnectionName = 'DBRECEPC'
    UpdateOptions.RequestLive = True
    SQL.Strings = (
      'SELECT * FROM PRIORITETE_OSEBJA'
      'WHERE PROJEKT_ID=:Projekt_id')
    Params.Data = {010001000A50726F6A656B745F6964000304004B0000000001}
    Left = 32
    Top = 81
    object sqlPrioritete_OsebjaPROJEKT_ID: TFloatField
      FieldName = 'PROJEKT_ID'

    end
    object sqlPrioritete_OsebjaOSEBA_ID: TFloatField
      FieldName = 'OSEBA_ID'

    end
    object sqlPrioritete_OsebjaPRIVILEGIJ_STRING: TMemoField
      FieldName = 'PRIVILEGIJ_STRING'

      BlobType = ftMemo
      Size = 500
    end
    object sqlPrioritete_OsebjaSTR_MESTO_ID: TFloatField
      FieldName = 'STR_MESTO_ID'

    end
    object sqlPrioritete_OsebjaSTATUS: TFloatField
      FieldName = 'STATUS'

    end
    object sqlPrioritete_Osebjanaziv: TStringField
      FieldName = 'naziv'
      LookupDataSet = sqlOsebje
      LookupKeyFields = 'OSEBA_ID'
      LookupResultField = 'NAZIV'
      KeyFields = 'OSEBA_ID'
      Size = 50
      Lookup = True
    end
  end
  object DSPrioritete_OSebja: TDataSource
    DataSet = sqlPrioritete_Osebja
    Left = 32
    Top = 121
  end
  object sqlOsebje: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT OSEBA_ID, NAZIV  FROM OSEBJE')
    Left = 112
    Top = 81
    object sqlOsebjeOSEBA_ID: TFloatField
      FieldName = 'OSEBA_ID'

    end
    object sqlOsebjeNAZIV: TStringField
      FieldName = 'NAZIV'

      Size = 50
    end
  end
end
