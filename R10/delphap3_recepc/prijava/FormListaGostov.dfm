inherited frmListaGostov: TfrmListaGostov
  Left = 265
  Top = 122
  Caption = 'Gosti'
  ClientWidth = 958
  KeyPreview = False
  ExplicitWidth = 974
  TextHeight = 16
  inherited StatusBar: TStatusBar
    Width = 958
    ExplicitWidth = 958
  end
  inherited pnlEdit: TPanel
    Width = 958
    ExplicitWidth = 958
    inherited gp1: TGridPanel
      Width = 956
      Color = 12477460
      ParentBackground = False
      ExplicitWidth = 956
      inherited lblPrikaz: TLabel
        Font.Color = clWhite
        ParentFont = False
      end
      inherited edSearch: TMaskEdit
        Enabled = False
      end
      inherited Label1: TLabel
        Font.Color = clWhite
        ParentFont = False
      end
    end
  end
  inherited grd: TDBGrid
    Width = 958
    OnKeyDown = grdKeyDown
  end
  inherited pnlIzbira: TPanel
    Width = 958
    ExplicitWidth = 958
    object btnBrisanje: TSpeedButton [0]
      Left = 370
      Top = 4
      Width = 115
      Height = 25
      Caption = 'Brisanje gosta'
      ImageIndex = 10
      Images = frmStylesRcp.IkoneRcp
      NumGlyphs = 2
      OnClick = btnBrisanjeClick
    end
    object btnLista_KK: TSpeedButton [1]
      Left = 249
      Top = 4
      Width = 115
      Height = 25
      Caption = 'Podatki KK'
      ImageIndex = 369
      Images = frmStylesRcp.IkoneRcp
      ParentShowHint = False
      ShowHint = False
      OnClick = btnLista_KKClick
    end
    inherited btnOk: TButton
      Left = 615
      TabOrder = 3
      Visible = False
      ExplicitLeft = 615
    end
    inherited btnCancel: TButton
      Left = 691
      TabOrder = 4
      Visible = False
      ExplicitLeft = 691
    end
    inherited btnTiskaj: TButton
      Left = 491
      Top = 4
      TabOrder = 5
      ExplicitLeft = 491
      ExplicitTop = 4
    end
    object BitBtn1: TBitBtn
      Left = 875
      Top = 6
      Width = 77
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Zapri'
      ImageIndex = 4
      Images = frmStylesRcp.IkoneRcp
      Kind = bkClose
      NumGlyphs = 2
      TabOrder = 2
    end
    object BitBtn2: TBitBtn
      Left = 7
      Top = 4
      Width = 115
      Height = 25
      Caption = 'Podatki gosta'
      ImageIndex = 386
      Images = frmStylesRcp.IkoneRcp
      NumGlyphs = 2
      TabOrder = 0
      OnClick = btnSpremembaClick
    end
    object BitBtn3: TBitBtn
      Left = 128
      Top = 4
      Width = 115
      Height = 25
      Caption = 'Vsebina gosta'
      ImageIndex = 385
      Images = frmStylesRcp.IkoneRcp
      NumGlyphs = 2
      TabOrder = 1
      OnClick = btnVsebinaGostaClick
    end
  end
end
