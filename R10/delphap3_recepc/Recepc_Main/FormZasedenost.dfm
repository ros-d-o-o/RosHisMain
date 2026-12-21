object frmZasedenost: TfrmZasedenost
  Left = 0
  Top = 0
  Caption = 'Zasedenost po tipih prostorov - proste kapacitete'
  ClientHeight = 391
  ClientWidth = 677
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poScreenCenter
  WindowState = wsMaximized
  TextHeight = 13
  object Panel10: TPanel
    Left = 0
    Top = 0
    Width = 677
    Height = 32
    Align = alTop
    BevelOuter = bvNone
    Color = 12477460
    ParentBackground = False
    TabOrder = 0
    ExplicitWidth = 673
    object Label7: TLabel
      Left = 8
      Top = 7
      Width = 57
      Height = 13
      Caption = 'Od datuma:'
      Color = 12477460
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentColor = False
      ParentFont = False
    end
    object Label10: TLabel
      Left = 205
      Top = 7
      Width = 56
      Height = 13
      Caption = 'Do datuma:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object btnRefresh: TButton
      Left = 394
      Top = 5
      Width = 25
      Height = 22
      Hint = 'Osve'#382'i pregled zasedenosti po tipih prostorov'
      ImageIndex = 22
      ImageMargins.Left = 2
      Images = frmStylesRcp.IkoneRcp
      ParentShowHint = False
      ShowHint = True
      TabOrder = 2
      OnClick = btnRefreshClick
    end
    object cxDateEdit1: TcxDateEdit
      Left = 71
      Top = 5
      Properties.OnEditValueChanged = cxDateEdit1PropertiesEditValueChanged
      StyleFocused.Color = clWindow
      TabOrder = 0
      Width = 121
    end
    object cxDateEdit2: TcxDateEdit
      Left = 267
      Top = 5
      Properties.OnEditValueChanged = cxDateEdit1PropertiesEditValueChanged
      StyleFocused.Color = clWindow
      TabOrder = 1
      Width = 121
    end
  end
  object cxDBPivotGrid1: TcxDBPivotGrid
    Left = 0
    Top = 32
    Width = 677
    Height = 323
    Align = alClient
    DataSource = dmZasedenost.dsZasedenost
    Groups = <
      item
        IsCaptionAssigned = True
        Caption = 'FieldGroup 1'
        UniqueName = ''
      end
      item
        IsCaptionAssigned = True
        Caption = 'FieldGroup 2'
        UniqueName = ''
      end
      item
        IsCaptionAssigned = True
        Caption = 'FieldGroup 3'
        UniqueName = ''
      end>
    LookAndFeel.NativeStyle = False
    LookAndFeel.SkinName = 'Office2010Silver'
    OptionsDataField.Width = 100
    OptionsLockedStateImage.Text = 'Prosim po'#269'akajte...'
    OptionsPrefilter.Visible = pfvNever
    OptionsView.ColumnFields = False
    OptionsView.ColumnGrandTotals = False
    OptionsView.ColumnTotals = False
    OptionsView.DataFields = False
    OptionsView.RowGrandTotalWidth = 203
    TabOrder = 1
    OnCustomDrawColumnHeader = cxDBPivotGrid1CustomDrawColumnHeader
    OnCustomDrawRowHeader = cxDBPivotGrid1CustomDrawRowHeader
    OnCustomDrawCell = cxDBPivotGrid1CustomDrawCell
    ExplicitWidth = 673
    ExplicitHeight = 322
    object cxDBPivotGrid1NAZIV_HOT: TcxDBPivotGridField
      Area = faRow
      AreaIndex = 0
      IsCaptionAssigned = True
      Caption = 'Obrat'
      DataBinding.FieldName = 'NAZIV_HOT'
      GroupIndex = 0
      GroupExpanded = False
      Visible = True
      Width = 135
      UniqueName = 'Obrat'
    end
    object cxDBPivotGrid1NAZIV_KAT: TcxDBPivotGridField
      AreaIndex = 0
      IsCaptionAssigned = True
      Caption = 'Hotel'
      DataBinding.FieldName = 'NAZIV_KAT'
      GroupIndex = 1
      GroupExpanded = False
      Visible = True
      Width = 125
      UniqueName = 'Hotel'
    end
    object cxDBPivotGrid1NAZIV_TIP: TcxDBPivotGridField
      Area = faRow
      AreaIndex = 1
      IsCaptionAssigned = True
      Caption = 'Tip prostora'
      DataBinding.FieldName = 'NAZIV_TIP'
      GroupIndex = 2
      GroupExpanded = False
      Visible = True
      Width = 136
      UniqueName = 'Tip prostora'
    end
    object cxDBPivotGrid1DATUM: TcxDBPivotGridField
      Area = faColumn
      AreaIndex = 0
      IsCaptionAssigned = True
      Caption = 'Datum'
      DataBinding.FieldName = 'DATUM'
      DisplayFormat = 'ddd dd.mm'
      Visible = True
      Width = 59
      UniqueName = 'Datum'
    end
    object cxDBPivotGrid1PROSTO: TcxDBPivotGridField
      Area = faData
      AreaIndex = 0
      IsCaptionAssigned = True
      Caption = 'Prosto'
      DataBinding.FieldName = 'PROSTO'
      DisplayFormat = '0.##'
      PropertiesClassName = 'TcxTextEditProperties'
      Properties.Alignment.Horz = taCenter
      Visible = True
      UniqueName = 'Prosto'
    end
  end
  object pnlBottom: TPanel
    Left = 0
    Top = 355
    Width = 677
    Height = 36
    Align = alBottom
    BevelOuter = bvNone
    TabOrder = 2
    ExplicitTop = 354
    ExplicitWidth = 673
    DesignSize = (
      677
      36)
    object cxButton8: TcxButton
      Left = 583
      Top = 6
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Cancel = True
      Caption = 'Zapri'
      OptionsImage.ImageIndex = 4
      OptionsImage.Images = frmStylesRcp.IkoneRcp
      TabOrder = 0
      OnClick = cxButton8Click
      ExplicitLeft = 579
    end
    object btPrint: TButton
      Left = 55
      Top = 6
      Width = 76
      Height = 25
      Hint = 'Osve'#382'i pregled zasedenosti po tipih prostorov'
      Anchors = [akTop, akRight]
      Caption = 'Tiskaj'
      ImageIndex = 271
      ImageMargins.Left = 4
      Images = frmStylesRcp.IkoneRcp
      ParentShowHint = False
      ShowHint = True
      TabOrder = 1
      OnClick = btPrintClick
    end
    object RzButton2: TcxButton
      Left = 137
      Top = 6
      Width = 94
      Height = 25
      Anchors = [akTop, akRight]
      Caption = 'Excel - XLS'
      OptionsImage.Glyph.SourceDPI = 96
      OptionsImage.Glyph.Data = {
        424D360400000000000036000000280000001000000010000000010020000000
        000000000000C40E0000C40E00000000000000000000FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00214A39FF214A
        39FF214A39FF184231FF184231FF184231FF103129FF103129FF103129FF0821
        18FF082118FF082118FF081818FF081818FFFF00FF00FF00FF005AAD63FF5273
        63FF527363FF527363FF527363FF4A6B5AFF4A6B5AFF4A6B5AFF425A5AFF425A
        5AFF425A5AFF425A5AFF425A5AFF081818FFFF00FF00FF00FF0063B573FFEFF7
        EFFFEFF7EFFFE7EFE7FFE7EFE7FFDEEFDEFFDEEFDEFFDEEFDEFFDEE7DEFFD6E7
        D6FFD6E7D6FFD6E7D6FF425A5AFF082118FFFF00FF00FF00FF0073BD84FFEFF7
        EFFFEFF7EFFFEFF7EFFFE7EFE7FFE7EFE7FFDEEFDEFFDEEFDEFFDEEFDEFFDEE7
        DEFFD6E7D6FFD6E7D6FF425A5AFF082118FFFF00FF00FF00FF007BC684FFEFF7
        EFFF214229FF214229FF214229FF214229FF214229FF085A10FF318431FF186B
        39FF296342FF213921FF425A5AFF082118FFFF00FF00FF00FF008CC694FFF7FF
        F7FF4A944AFF73BD7BFF6BB573FF5AAD63FF006B00FF9CD6A5FF399442FF2984
        42FF006B00FFDEE7DEFF425A5AFF103129FFFF00FF00FF00FF0094C69CFFF7FF
        F7FFF7FFF7FF4A944AFF63B56BFF006B00FF9CD6A5FF52A55AFF4A9C52FF006B
        00FF217B39FFDEEFDEFF4A6B5AFF103129FFFF00FF00FF00FF009CD6A5FFF7FF
        F7FFF7FFF7FFF7FFF7FF187318FFADD6B5FF5AAD63FF52A55AFF39734AFFE7EF
        E7FFDEEFDEFFDEEFDEFF4A6B5AFF103129FFFF00FF00FF00FF00ADD6B5FFFFFF
        FFFFF7FFF7FF94C69CFFBDDEC6FF6BB573FF63AD6BFF52845AFF52845AFFCEDE
        CEFFE7EFE7FFDEEFDEFF4A6B5AFF184231FFFF00FF00FF00FF00BDDEC6FFFFFF
        FFFF94C69CFFC6E7CEFF7BC684FF73BD7BFF52845AFF73BD7BFF6BB573FF5284
        5AFFCEDECEFFE7EFE7FF527363FF184231FFFF00FF00FF00FF00BDDEC6FFFFFF
        FFFFC6E7CEFF8CC694FF8CC694FF639C63FFF7FFF7FF639C63FF73BD7BFF6BB5
        73FF52845AFFE7EFE7FF527363FF184231FFFF00FF00FF00FF00C6E7CEFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFF7FFF7FFF7FFF7FFF7FFF7FFEFF7EFFFEFF7
        EFFFEFF7EFFFEFF7EFFF527363FF214A39FFFF00FF00FF00FF00CEEFD6FFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF7FFF7FFF7FFF7FFF7FFF7FFEFF7
        EFFFEFF7EFFFEFF7EFFF527363FF214A39FFFF00FF00FF00FF00CEEFD6FFCEEF
        D6FFC6E7CEFFBDDEC6FFBDDEC6FFADD6B5FF9CD6A5FF94C69CFF8CC694FF7BC6
        84FF73BD84FF63B573FF5AAD63FF214A39FFFF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
      OptionsImage.Margin = 2
      TabOrder = 2
      OnClick = RzButton2Click
    end
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 404
    Top = 184
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TcxPivotGridReportLink
      Active = True
      Component = cxDBPivotGrid1
      PrinterPage.DMPaper = 9
      PrinterPage.Footer = 6350
      PrinterPage.GrayShading = True
      PrinterPage.Header = 6350
      PrinterPage.Margins.Bottom = 12700
      PrinterPage.Margins.Left = 12700
      PrinterPage.Margins.Right = 12700
      PrinterPage.Margins.Top = 12700
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageSize.X = 210000
      PrinterPage.PageSize.Y = 297000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 2
      ReportDocument.CreationDate = 46331.564158402780000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object save: TRzSaveDialog
    Left = 609
    Top = 10
  end
end
