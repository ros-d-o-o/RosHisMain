object frmPrikazUporabe: TfrmPrikazUporabe
  Left = 41
  Top = 62
  Width = 748
  Height = 448
  Caption = 'frmPrikazUporabe'
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  WindowState = wsMaximized
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object dgrid: TDecisionGrid
    Left = 0
    Top = 49
    Width = 740
    Height = 353
    DefaultColWidth = 80
    DefaultRowHeight = 19
    CaptionColor = clActiveCaption
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clCaptionText
    CaptionFont.Height = -11
    CaptionFont.Name = 'MS Sans Serif'
    CaptionFont.Style = []
    DataColor = clInfoBk
    DataSumColor = clNone
    DataFont.Charset = DEFAULT_CHARSET
    DataFont.Color = clWindowText
    DataFont.Height = -11
    DataFont.Name = 'MS Sans Serif'
    DataFont.Style = []
    LabelFont.Charset = DEFAULT_CHARSET
    LabelFont.Color = clWindowText
    LabelFont.Height = -11
    LabelFont.Name = 'MS Sans Serif'
    LabelFont.Style = []
    LabelColor = clBtnFace
    LabelSumColor = clInactiveCaption
    DecisionSource = dsZakupi
    Dimensions = <
      item
        FieldName = 'Partner'
        Color = clNone
        Alignment = taCenter
        Subtotals = False
      end
      item
        FieldName = 'Vrsta'
        Color = clNone
        Alignment = taCenter
        Subtotals = False
      end
      item
        FieldName = '`tevilo'
        Color = clNone
        Alignment = taCenter
        Subtotals = False
      end>
    Totals = False
    ShowCubeEditor = False
    Align = alClient
    Color = clBtnFace
    GridLineWidth = 1
    GridLineColor = clWindowText
    TabOrder = 0
    OnDecisionDrawCell = dgridDecisionDrawCell
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 402
    Width = 740
    Height = 19
    Panels = <>
    SimplePanel = False
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 740
    Height = 49
    Align = alTop
    Caption = 'Panel1'
    TabOrder = 2
    object dpZakupi: TDecisionPivot
      Left = 8
      Top = 4
      Width = 481
      Height = 41
      ButtonAutoSize = True
      DecisionSource = dsZakupi
      GroupLayout = xtHorizontal
      Groups = [xtRows, xtColumns]
      ButtonSpacing = 3
      ButtonWidth = 64
      ButtonHeight = 24
      GroupSpacing = 10
      BorderWidth = 3
      BorderStyle = bsNone
      TabOrder = 0
    end
  end
  object tblPartnerji: TFDTable
    ConnectionName = 'DBRECEPC'
    IndexFieldNames = 'PARTNER_ID'
    TableName = 'PARTNER'
    Left = 560
    Top = 12
    object tblPartnerjiPARTNER_ID: TFloatField
      FieldName = 'PARTNER_ID'
    end
    object tblPartnerjiNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 40
    end
  end
  object sqlZakupi: TDecisionQuery
    Active = True
    ConnectionName = 'DBLOKALNO'
    SQL.Strings = (
      'SELECT PARTNER_ID, TIP, SUM( STEVILO )'
      'FROM "PREGLED_REZERV.DB"'
      'GROUP BY PARTNER_ID, TIP')
    Left = 612
    Top = 8
  end
  object dcZakupi: TDecisionCube
    DataSet = sqlZakupi
    DimensionMap = <
      item
        ActiveFlag = diAsNeeded
        FieldType = ftFloat
        Fieldname = 'PARTNER_ID'
        BaseName = '"PREGLED_REZERV.DB".PARTNER_ID'
        Name = 'Partner'
        DerivedFrom = -1
        DimensionType = dimDimension
        BinType = binNone
        ValueCount = 15
        Active = True
      end
      item
        ActiveFlag = diAsNeeded
        FieldType = ftString
        Fieldname = 'TIP'
        BaseName = '"PREGLED_REZERV.DB".TIP'
        Name = 'Vrsta'
        DerivedFrom = -1
        DimensionType = dimDimension
        BinType = binNone
        ValueCount = 4
        Active = True
      end
      item
        ActiveFlag = diAsNeeded
        Format = '###,###,##0'
        FieldType = ftFloat
        Fieldname = 'SUM OF STEVILO'
        BaseName = '"PREGLED_REZERV.DB".STEVILO'
        Name = '`tevilo'
        DerivedFrom = -1
        DimensionType = dimSum
        BinType = binNone
        ValueCount = -1
        Active = True
      end>
    ShowProgressDialog = True
    MaxDimensions = 5
    MaxSummaries = 10
    MaxCells = 0
    Left = 644
    Top = 8
  end
  object dsZakupi: TDecisionSource
    DecisionCube = dcZakupi
    ControlType = xtCheck
    SparseRows = False
    SparseCols = False
    OnLayoutChange = dsZakupiLayoutChange
    Left = 676
    Top = 8
    DimensionCount = 2
    SummaryCount = 1
    CurrentSummary = 0
    SparseRows = False
    SparseCols = False
    DimensionInfo = (
      1
      0
      1
      0
      0
      2
      0
      1
      0
      0)
  end
end
