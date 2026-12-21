object frmInverti: TfrmInverti
  Left = 49
  Top = 59
  Width = 715
  Height = 464
  Caption = 'frmInverti'
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object DBGrid1: TDBGrid
    Left = 8
    Top = 64
    Width = 689
    Height = 225
    DataSource = dsInvert
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
  end
  object DBNavigator1: TDBNavigator
    Left = 40
    Top = 304
    Width = 240
    Height = 25
    DataSource = dsInvert
    TabOrder = 1
  end
  object edtZasedeno: TEdit
    Left = 32
    Top = 376
    Width = 657
    Height = 21
    TabOrder = 2
  end
  object Button1: TButton
    Left = 32
    Top = 344
    Width = 75
    Height = 25
    Caption = 'Button1'
    TabOrder = 3
    OnClick = Button1Click
  end
  object tblInvert: TFDTable
    ConnectionName = 'RECEPC_PROD'
    TableName = 'MINVERT'
    Left = 72
    Top = 16
    object tblInvertOBRAT_ID: TWordField
      FieldName = 'OBRAT_ID'
    end
    object tblInvertSKUPINA_ID: TWordField
      FieldName = 'SKUPINA_ID'
    end
    object tblInvertTIP_PROSTOR_ID: TWordField
      FieldName = 'TIP_PROSTOR_ID'
    end
    object tblInvertPROSTOR_ID: TWordField
      FieldName = 'PROSTOR_ID'
    end
    object tblInvertLETO: TWordField
      FieldName = 'LETO'
    end
    object tblInvertKAPACITETA: TWordField
      FieldName = 'KAPACITETA'
    end
    object tblInvertZASEDENO: TStringField
      FieldName = 'ZASEDENO'
      Size = 366
    end
    object tblInvertKAPACITETA_L: TWordField
      FieldName = 'KAPACITETA_L'
    end
    object tblInvertZASEDENO_LM: TStringField
      FieldName = 'ZASEDENO_LM'
      Size = 366
    end
    object tblInvertZASEDENO_LZ: TStringField
      FieldName = 'ZASEDENO_LZ'
      Size = 366
    end
    object tblInvertZASEDENO_ZAKUP: TStringField
      FieldName = 'ZASEDENO_ZAKUP'
      Size = 366
    end
  end
  object dsInvert: TDataSource
    DataSet = tblInvert
    Left = 136
    Top = 16
  end
end
