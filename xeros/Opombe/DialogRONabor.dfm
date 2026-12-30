inherited dlgRONabor: TdlgRONabor
  BorderStyle = bsSizeable
  Caption = 'Iskanje prejemnikov alarma'
  KeyPreview = True
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  TextHeight = 13
  inherited Panel1: TPanel
    Visible = False
    inherited lblNaslov: TLabel
      Width = 888
      Height = 24
    end
  end
  inherited Panel2: TPanel
    Top = 73
    Height = 281
    ExplicitHeight = 401
    inherited grdnew: TcxGrid
      Width = 898
      Height = 281
      Hint = 'Naredite dvoklik za dodajanje prejemnika'
      ExplicitWidth = 949
      ExplicitHeight = 401
      inherited grdw: TcxGridDBTableView
        OnDblClick = grdwDblClick
        DataController.DataModeController.SyncMode = False
        DataController.DataSource = dmROpombe.dsOsebje
        FilterRow.Visible = False
        object grdwNAZIV: TcxGridDBColumn
          Caption = 'Naziv osebe'
          DataBinding.FieldName = 'NAZIV'
          Width = 256
        end
        object grdwEMAIL: TcxGridDBColumn
          Caption = 'E-mail naslov'
          DataBinding.FieldName = 'EMAIL'
          Width = 299
        end
        object grdwSIFRA: TcxGridDBColumn
          Caption = 'ID osebe'
          DataBinding.FieldName = 'SIFRA'
        end
      end
    end
  end
  inherited Panel3: TPanel
    inherited btnIzberi: TcxButton
      Top = 6
      Anchors = [akRight, akBottom]
      Caption = 'Potrdi'
      OptionsImage.Images = frmROpombe.ilNaborIkon
      OnClick = btnIzberiClick
    end
    inherited btnPreklici: TcxButton
      Top = 6
      Anchors = [akRight, akBottom]
      OptionsImage.Images = frmROpombe.ilNaborIkon
    end
  end
  object Panel4: TPanel
    Left = 0
    Top = 36
    Width = 898
    Height = 37
    Align = alTop
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 4
    ExplicitWidth = 949
    object Label1: TLabel
      Left = 8
      Top = 10
      Width = 106
      Height = 16
      Caption = 'Vnesite iskalni niz:'
    end
    object edIskalniText: TEdit
      Left = 120
      Top = 6
      Width = 197
      Height = 24
      TabOrder = 0
    end
    object btIsci: TcxButton
      Left = 323
      Top = 6
      Width = 75
      Height = 25
      Caption = 'Iskanje'
      LookAndFeel.NativeStyle = False
      OptionsImage.ImageIndex = 13
      OptionsImage.Images = frmROpombe.ilNaborIkon
      OptionsImage.Margin = 5
      TabOrder = 1
      OnClick = btIsciClick
    end
    object btCleanIsci: TcxButton
      Left = 402
      Top = 6
      Width = 26
      Height = 25
      LookAndFeel.NativeStyle = False
      OptionsImage.ImageIndex = 24
      OptionsImage.Images = frmROpombe.ilNaborIkon
      OptionsImage.Margin = 5
      TabOrder = 2
      OnClick = btCleanIsciClick
    end
  end
  object Panel5: TPanel
    Left = 0
    Top = 376
    Width = 898
    Height = 64
    Align = alBottom
    BevelOuter = bvNone
    TabOrder = 3
    ExplicitTop = 496
    ExplicitWidth = 949
    object edtPrejemnikiAlarma: TdxTokenEdit
      Left = 0
      Top = 0
      Hint = 'Prejemniki'
      Align = alClient
      AutoSize = False
      ParentFont = False
      ParentShowHint = False
      Properties.Tokens = <>
      ShowHint = True
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -13
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = []
      Style.LookAndFeel.NativeStyle = False
      Style.IsFontAssigned = True
      StyleDisabled.LookAndFeel.NativeStyle = False
      StyleFocused.Color = clWindow
      StyleFocused.LookAndFeel.NativeStyle = False
      StyleHot.LookAndFeel.NativeStyle = False
      StyleReadOnly.LookAndFeel.NativeStyle = False
      TabOrder = 0
      ExplicitWidth = 949
      Height = 64
      Width = 898
    end
  end
  object Panel6: TPanel
    Left = 0
    Top = 354
    Width = 898
    Height = 22
    Align = alBottom
    BevelOuter = bvNone
    TabOrder = 5
    ExplicitTop = 474
    ExplicitWidth = 949
    object Label2: TLabel
      Left = 5
      Top = 6
      Width = 73
      Height = 13
      Caption = 'Izbrani naslovi:'
    end
  end
end
