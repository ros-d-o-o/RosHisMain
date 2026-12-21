object frmPrenos: TfrmPrenos
  Left = 411
  Top = 6
  Caption = 'Prenos'
  ClientHeight = 263
  ClientWidth = 762
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Tahoma'
  Font.Style = []
  KeyPreview = True
  OldCreateOrder = True
  Position = poScreenCenter
  OnKeyDown = FormKeyDown
  PixelsPerInch = 96
  TextHeight = 16
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 762
    Height = 77
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 0
    ExplicitWidth = 587
    object Label1: TLabel
      Left = 8
      Top = 44
      Width = 340
      Height = 16
      Caption = 'Gost ima nepla'#269'ane dodatne storitve iz prej'#353'njega obdobja!'
    end
    object DBEdit1: TDBEdit
      Left = 8
      Top = 8
      Width = 309
      Height = 24
      DataField = 'IMEGOSTA'
      DataSource = dmPremestitve.dsPrenosNPL
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 227
    Width = 762
    Height = 36
    Align = alBottom
    BevelOuter = bvNone
    TabOrder = 1
    ExplicitWidth = 587
    DesignSize = (
      762
      36)
    object Label2: TLabel
      Left = 4
      Top = 10
      Width = 285
      Height = 16
      Alignment = taCenter
      AutoSize = False
      Caption = 'Prenos storitev novi prijavi?'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object btnClose: TButton
      Left = 682
      Top = 5
      Width = 75
      Height = 25
      Anchors = [akTop, akRight]
      Caption = '&Zapri'
      ImageIndex = 4
      ImageMargins.Left = 3
      Images = frmStylesRcp.IkoneRcp
      TabOrder = 6
      OnClick = btnCloseClick
      ExplicitLeft = 507
    end
    object btnNovi_s: TButton
      Left = 576
      Top = 5
      Width = 100
      Height = 25
      Hint = 'Izbira novega gosta preko seznama sob'
      Anchors = [akTop, akRight]
      Caption = 'Novi - soba'
      ImageIndex = 372
      ImageMargins.Left = 3
      Images = frmStylesRcp.IkoneRcp
      ParentShowHint = False
      ShowHint = True
      TabOrder = 5
      OnClick = btnNovi_sClick
      ExplicitLeft = 401
    end
    object btnNovi_g: TButton
      Left = 470
      Top = 5
      Width = 100
      Height = 25
      Hint = 'Izbira novega gosta preko seznama gostov'
      Anchors = [akTop, akRight]
      Caption = 'Novi - gost'
      ImageIndex = 371
      ImageMargins.Left = 3
      Images = frmStylesRcp.IkoneRcp
      ParentShowHint = False
      ShowHint = True
      TabOrder = 4
      OnClick = btnNovi_gClick
      ExplicitLeft = 295
    end
    object btnOk: TButton
      Left = 601
      Top = 5
      Width = 75
      Height = 25
      Anchors = [akTop, akRight]
      Caption = 'Potrdi'
      ImageIndex = 3
      ImageMargins.Left = 3
      Images = frmStylesRcp.IkoneRcp
      ModalResult = 1
      TabOrder = 0
      ExplicitLeft = 426
    end
    object btnCancel: TButton
      Left = 682
      Top = 5
      Width = 75
      Height = 25
      Anchors = [akTop, akRight]
      Caption = 'Prekli'#269'i'
      ImageIndex = 4
      ImageMargins.Left = 3
      Images = frmStylesRcp.IkoneRcp
      ModalResult = 2
      TabOrder = 1
      ExplicitLeft = 507
    end
    object btnAll: TButton
      Left = 520
      Top = 5
      Width = 75
      Height = 25
      Anchors = [akTop, akRight]
      Caption = '&Celotna'
      ImageIndex = 373
      ImageMargins.Left = 3
      Images = frmStylesRcp.IkoneRcp
      ModalResult = 12
      TabOrder = 2
      ExplicitLeft = 345
    end
    object btnDeli: TButton
      Left = 601
      Top = 5
      Width = 75
      Height = 25
      Anchors = [akTop, akRight]
      Caption = '&Delitev'
      ImageIndex = 325
      ImageMargins.Left = 3
      Images = frmStylesRcp.IkoneRcp
      ModalResult = 4
      TabOrder = 3
      ExplicitLeft = 426
    end
  end
  object grdPrenos: TDBGrid
    Left = 0
    Top = 77
    Width = 762
    Height = 150
    Align = alClient
    DataSource = dmPremestitve.dsPrenosNPL
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgConfirmDelete, dgCancelOnExit, dgMultiSelect]
    TabOrder = 2
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -13
    TitleFont.Name = 'Tahoma'
    TitleFont.Style = []
    Columns = <
      item
        Expanded = False
        FieldName = 'STORITEV'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DAT_ZAC'
        Width = 60
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DatumDo'
        Width = 60
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Koliko'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Cena'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Znesek'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Oznaka'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Oblika'
        Width = 70
        Visible = True
      end>
  end
end
