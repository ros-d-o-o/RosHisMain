object dlgROSifrant: TdlgROSifrant
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = '_DLG_'
  ClientHeight = 476
  ClientWidth = 898
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poScreenCenter
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 898
    Height = 36
    Align = alTop
    BevelOuter = bvNone
    Color = 12477460
    Padding.Left = 5
    Padding.Top = 7
    Padding.Right = 5
    Padding.Bottom = 5
    ParentBackground = False
    TabOrder = 0
    ExplicitWidth = 902
    object lblNaslov: TLabel
      Left = 5
      Top = 7
      Width = 121
      Height = 19
      Align = alClient
      Alignment = taCenter
      Caption = 'Naslov Dialoga'
      Color = 12477460
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -16
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Transparent = True
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 36
    Width = 898
    Height = 404
    Align = alClient
    BevelOuter = bvNone
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 1
    ExplicitWidth = 902
    ExplicitHeight = 405
    object grdnew: TcxGrid
      Left = 0
      Top = 0
      Width = 902
      Height = 405
      Align = alClient
      TabOrder = 0
      LookAndFeel.NativeStyle = False
      LookAndFeel.ScrollbarMode = sbmClassic
      object grdw: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        FilterBox.CustomizeDialog = False
        ScrollbarAnnotations.CustomAnnotations = <>
        OnCustomDrawCell = grdwCustomDrawCell
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        Filtering.MRUItemsList = False
        Filtering.ColumnMRUItemsList = False
        FilterRow.InfoText = 'Filter'
        FilterRow.Visible = True
        OptionsCustomize.ColumnGrouping = False
        OptionsData.Deleting = False
        OptionsData.DeletingConfirmation = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        OptionsSelection.CellSelect = False
        OptionsView.NoDataToDisplayInfoText = '<Ni podatkov za prikaz>'
        OptionsView.GroupByBox = False
        OptionsView.Indicator = True
      end
      object grdlvl: TcxGridLevel
        GridView = grdw
      end
    end
  end
  object Panel3: TPanel
    Left = 0
    Top = 440
    Width = 898
    Height = 36
    Align = alBottom
    BevelOuter = bvNone
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    ExplicitTop = 441
    ExplicitWidth = 902
    DesignSize = (
      898
      36)
    object btnIzberi: TcxButton
      Left = 733
      Top = 5
      Width = 75
      Height = 25
      Anchors = [akTop, akRight]
      Caption = 'Izberi'
      LookAndFeel.NativeStyle = False
      OptionsImage.ImageIndex = 13
      TabOrder = 0
      ExplicitLeft = 741
    end
    object btnPreklici: TcxButton
      Left = 814
      Top = 5
      Width = 75
      Height = 25
      Anchors = [akTop, akRight]
      Caption = 'Prekli'#269'i'
      LookAndFeel.NativeStyle = False
      OptionsImage.ImageIndex = 14
      TabOrder = 1
      OnClick = btnPrekliciClick
      ExplicitLeft = 822
    end
  end
end
