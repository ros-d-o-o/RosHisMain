object frmGostObvescanja: TfrmGostObvescanja
  Left = 0
  Top = 0
  ClientHeight = 277
  ClientWidth = 713
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Panel2: TPanel
    Left = 0
    Top = 242
    Width = 713
    Height = 35
    Align = alBottom
    TabOrder = 0
    DesignSize = (
      713
      35)
    object cxButton1: TcxButton
      Left = 633
      Top = 6
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Cancel = True
      Caption = 'Zapri'
      ModalResult = 2
      OptionsImage.ImageIndex = 4
      OptionsImage.Images = frmStylesRcp.IkoneRcp
      TabOrder = 0
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
  end
  object grdNeplacDS: TcxGrid
    Left = 0
    Top = 0
    Width = 713
    Height = 242
    Align = alClient
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 1
    LookAndFeel.ScrollbarMode = sbmClassic
    object grdNeplacDSDBTableView1: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      FilterBox.Visible = fvNever
      DataController.DataSource = dmGosti.dsGostObvescanja
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      OptionsData.CancelOnExit = False
      OptionsData.Deleting = False
      OptionsData.DeletingConfirmation = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsSelection.MultiSelect = True
      OptionsView.NoDataToDisplayInfoText = '<Ni podatkov za prikaz>'
      OptionsView.GroupByBox = False
      OptionsView.Indicator = True
      Styles.Selection = frmStylesRcp.styleCxGridSelected
      object grdNeplacDSDBTableView1DATUM: TcxGridDBColumn
        DataBinding.FieldName = 'DATUM'
      end
      object grdNeplacDSDBTableView1TIP_DOKUMENTA: TcxGridDBColumn
        DataBinding.FieldName = 'TIP_DOKUMENTA'
        Width = 100
      end
      object grdNeplacDSDBTableView1POSTA: TcxGridDBColumn
        DataBinding.FieldName = 'POSTA'
        Width = 50
      end
      object grdNeplacDSDBTableView1E_MAIL: TcxGridDBColumn
        DataBinding.FieldName = 'E_MAIL'
        Width = 50
      end
      object grdNeplacDSDBTableView1TELEFON: TcxGridDBColumn
        DataBinding.FieldName = 'TELEFON'
        Width = 50
      end
      object grdNeplacDSDBTableView1SMS: TcxGridDBColumn
        DataBinding.FieldName = 'SMS'
        Width = 50
      end
      object grdNeplacDSDBTableView1VRELCI: TcxGridDBColumn
        DataBinding.FieldName = 'VRELCI'
        Width = 50
      end
      object grdNeplacDSDBTableView1OSEBA: TcxGridDBColumn
        DataBinding.FieldName = 'OSEBA'
        Width = 200
      end
    end
    object grdNeplacDSLevel1: TcxGridLevel
      GridView = grdNeplacDSDBTableView1
    end
  end
end
