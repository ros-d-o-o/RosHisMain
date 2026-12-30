object frmHtmlEdit: TfrmHtmlEdit
  Left = 0
  Top = 0
  Caption = 'HTML edit'
  ClientHeight = 458
  ClientWidth = 779
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 779
    Height = 422
    Align = alClient
    TabOrder = 0
    object memHTML: TMemo
      Left = 1
      Top = 1
      Width = 777
      Height = 420
      Align = alClient
      ScrollBars = ssBoth
      TabOrder = 0
      OnChange = memHTMLChange
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 422
    Width = 779
    Height = 36
    Align = alBottom
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 1
    DesignSize = (
      779
      36)
    object btCancel: TButton
      Left = 696
      Top = 6
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Prekli'#269'i'
      ImageIndex = 57
      ImageMargins.Left = 3
      Images = frmHtmlEditor.ImageList1
      ModalResult = 2
      TabOrder = 0
    end
    object btOK: TButton
      Left = 615
      Top = 6
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Potrdi'
      ImageIndex = 56
      ImageMargins.Left = 3
      Images = frmHtmlEditor.ImageList1
      ModalResult = 1
      TabOrder = 1
      OnClick = btOKClick
    end
  end
end
