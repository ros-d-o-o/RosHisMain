object frmNeplacDS: TfrmNeplacDS
  Left = 0
  Top = 0
  ClientHeight = 246
  ClientWidth = 480
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poScreenCenter
  OnShow = FormShow
  TextHeight = 13
  object Panel2: TPanel
    Left = 0
    Top = 167
    Width = 480
    Height = 79
    Align = alBottom
    TabOrder = 0
    ExplicitTop = 166
    ExplicitWidth = 476
    DesignSize = (
      480
      79)
    object Label2: TLabel
      Left = 10
      Top = 6
      Width = 215
      Height = 16
      Caption = 'Gosti imajo nepla'#269'ane storitve.'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label1: TLabel
      Left = 10
      Top = 26
      Width = 336
      Height = 16
      Caption = 'Sestava ra'#269'una je mo'#382'na samo za vmesni ra'#269'un!'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clRed
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label3: TLabel
      Left = 10
      Top = 52
      Width = 78
      Height = 16
      Caption = 'Prekinitev?'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object cxButton1: TcxButton
      Left = 305
      Top = 44
      Width = 81
      Height = 28
      Anchors = [akRight, akBottom]
      Cancel = True
      Caption = 'Prekini'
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
    object cxButton3: TcxButton
      Left = 392
      Top = 44
      Width = 81
      Height = 28
      Anchors = [akRight, akBottom]
      Caption = 'Nadaljuj'
      ModalResult = 1
      OptionsImage.ImageIndex = 3
      OptionsImage.Images = frmStylesRcp.IkoneRcp
      TabOrder = 1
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
    Width = 480
    Height = 167
    Align = alClient
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 1
    ExplicitWidth = 476
    ExplicitHeight = 166
    object grdNeplacDSDBTableView1: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      FilterBox.Visible = fvNever
      ScrollbarAnnotations.CustomAnnotations = <>
      DataController.DataSource = dmOdjava.dsNeplacDS
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      OptionsData.CancelOnExit = False
      OptionsData.Deleting = False
      OptionsData.DeletingConfirmation = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsSelection.MultiSelect = True
      OptionsView.GroupByBox = False
      OptionsView.Indicator = True
      object grdNeplacDSDBTableView1PRIJAVA_ID: TcxGridDBColumn
        DataBinding.FieldName = 'PRIJAVA_ID'
      end
      object grdNeplacDSDBTableView1NAZIV: TcxGridDBColumn
        DataBinding.FieldName = 'NAZIV'
        Width = 300
      end
      object grdNeplacDSDBTableView1PROSTOR_ID: TcxGridDBColumn
        DataBinding.FieldName = 'PROSTOR_ID'
      end
    end
    object grdNeplacDSLevel1: TcxGridLevel
      GridView = grdNeplacDSDBTableView1
    end
  end
end
