object frmReportToEmail: TfrmReportToEmail
  Left = 0
  Top = 0
  AutoSize = True
  Caption = 'Po'#353'iljanje poro'#269'ila na Email'
  ClientHeight = 265
  ClientWidth = 496
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Tahoma'
  Font.Style = []
  KeyPreview = True
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  TextHeight = 16
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 496
    Height = 29
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 0
    Visible = False
    ExplicitWidth = 492
    object Label1: TLabel
      Left = 14
      Top = 8
      Width = 60
      Height = 16
      Alignment = taRightJustify
      Caption = 'Po'#353'iljatelj:'
    end
    object edPosiljatelj: TEdit
      Left = 80
      Top = 5
      Width = 406
      Height = 24
      TabOrder = 0
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 29
    Width = 496
    Height = 203
    Align = alClient
    BevelOuter = bvNone
    TabOrder = 1
    ExplicitWidth = 492
    ExplicitHeight = 202
    object Label2: TLabel
      Left = 9
      Top = 34
      Width = 65
      Height = 16
      Alignment = taRightJustify
      Caption = 'Prejemniki:'
    end
    object Label3: TLabel
      Left = 9
      Top = 148
      Width = 46
      Height = 16
      Alignment = taRightJustify
      Caption = 'Zadeva:'
    end
    object btAdd: TButton
      Left = 352
      Top = 6
      Width = 133
      Height = 25
      Hint = 'Dodaj prejemnika'
      Caption = 'Dodaj prejemnika'
      ImageIndex = 0
      ImageMargins.Left = 2
      Images = frmStylesRcp.IkoneRcp
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      OnClick = btAddClick
    end
    object edPrejemnik: TEdit
      Left = 8
      Top = 6
      Width = 338
      Height = 24
      TabOrder = 1
      TextHint = 'Vnesi email naslov prejemnika, ki ga '#382'eli'#353' dodati...'
      OnKeyDown = edPrejemnikKeyDown
    end
    object edtEmlSetRecList: TdxTokenEdit
      Left = 9
      Top = 56
      Hint = 'Prejemniki'
      AutoSize = False
      ParentFont = False
      ParentShowHint = False
      Properties.Tokens = <
        item
          DisplayText = #382#382#382
          Text = 'Token0'
        end
        item
          DisplayText = 'aaa'
          Text = 'Token1'
        end>
      Properties.OnTokenAdd = edtEmlSetRecListPropertiesTokenAdd
      Properties.OnTokenDelete = edtEmlSetRecListPropertiesTokenDelete
      ShowHint = True
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -13
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = []
      Style.LookAndFeel.NativeStyle = True
      Style.IsFontAssigned = True
      StyleDisabled.LookAndFeel.NativeStyle = True
      StyleFocused.Color = clWindow
      StyleFocused.LookAndFeel.NativeStyle = True
      StyleHot.LookAndFeel.NativeStyle = True
      TabOrder = 2
      Height = 86
      Width = 477
    end
    object edZadeva: TEdit
      Left = 9
      Top = 170
      Width = 477
      Height = 24
      TabOrder = 3
    end
  end
  object Panel3: TPanel
    Left = 0
    Top = 232
    Width = 496
    Height = 33
    Align = alBottom
    BevelOuter = bvNone
    TabOrder = 2
    ExplicitTop = 231
    ExplicitWidth = 492
    DesignSize = (
      496
      33)
    object btPoslji: TButton
      Left = 334
      Top = 2
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Po'#353'lji'
      ImageIndex = 226
      ImageMargins.Left = 5
      Images = frmStylesRcp.IkoneRcp
      TabOrder = 1
      OnClick = btPosljiClick
      ExplicitLeft = 330
    end
    object btPreklici: TButton
      Left = 415
      Top = 2
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Prekli'#269'i'
      ImageIndex = 4
      ImageMargins.Left = 5
      Images = frmStylesRcp.IkoneRcp
      ModalResult = 2
      TabOrder = 2
      OnClick = btPrekliciClick
      ExplicitLeft = 411
    end
    object btTiskaj: TButton
      Left = 253
      Top = 2
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Tiskaj'
      ImageIndex = 271
      ImageMargins.Left = 5
      Images = frmStylesRcp.IkoneRcp
      TabOrder = 0
      OnClick = btTiskajClick
      ExplicitLeft = 249
    end
    object btPosljiInNatisni: TButton
      Left = 143
      Top = 2
      Width = 104
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Po'#353'lji in natisni'
      ImageIndex = 4
      ImageMargins.Left = 5
      TabOrder = 3
      Visible = False
      ExplicitLeft = 139
    end
  end
end
