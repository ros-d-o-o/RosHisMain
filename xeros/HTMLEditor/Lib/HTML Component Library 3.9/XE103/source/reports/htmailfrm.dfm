object HtMailForm: THtMailForm
  Left = 0
  Top = 0
  Caption = 'Send Mail'
  ClientHeight = 503
  ClientWidth = 676
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnCloseQuery = FormCloseQuery
  PixelsPerInch = 96
  TextHeight = 13
  object PageControl1: TPageControl
    Left = 0
    Top = 0
    Width = 676
    Height = 463
    ActivePage = EmailPage
    Align = alClient
    TabOrder = 0
    object EmailPage: TTabSheet
      Caption = 'E-Mail'
      DesignSize = (
        668
        435)
      object ToLabel: TLabel
        Left = 16
        Top = 16
        Width = 12
        Height = 13
        Caption = 'To'
      end
      object SubjectLabel: TLabel
        Left = 16
        Top = 72
        Width = 36
        Height = 13
        Caption = 'Subject'
      end
      object AttachmentLabel: TLabel
        Left = 16
        Top = 374
        Width = 56
        Height = 13
        Anchors = [akBottom]
        Caption = 'Attachment'
      end
      object SendViaLabel: TLabel
        Left = 512
        Top = 374
        Width = 41
        Height = 13
        Caption = 'Send via'
      end
      object ToCombo: TComboBox
        Left = 16
        Top = 35
        Width = 426
        Height = 21
        Anchors = [akLeft, akTop, akRight]
        TabOrder = 0
      end
      object SubjectEdit: TEdit
        Left = 16
        Top = 91
        Width = 633
        Height = 21
        TabOrder = 1
      end
      object BodyMemo: TMemo
        Left = 16
        Top = 136
        Width = 633
        Height = 225
        Anchors = [akLeft, akTop, akRight, akBottom]
        TabOrder = 2
      end
      object FormatCombo: TComboBox
        Left = 16
        Top = 393
        Width = 145
        Height = 21
        Style = csDropDownList
        Anchors = [akBottom]
        ItemIndex = 0
        TabOrder = 3
        Text = 'HTML'
        Items.Strings = (
          'HTML'
          'PDF')
      end
      object SendViaCombo: TComboBox
        Left = 512
        Top = 393
        Width = 137
        Height = 21
        Style = csDropDownList
        ItemIndex = 0
        TabOrder = 4
        Text = 'MAPI'
        Items.Strings = (
          'MAPI'
          'SMTP')
      end
      object ConfirmBox: TCheckBox
        Left = 475
        Top = 37
        Width = 150
        Height = 17
        Caption = 'Confirm receipt'
        TabOrder = 5
      end
    end
    object AccountPage: TTabSheet
      Caption = 'Account Settings'
      ImageIndex = 1
      object SMTPServerLabel: TLabel
        Left = 16
        Top = 80
        Width = 61
        Height = 13
        Caption = 'SMTP Server'
      end
      object UserLabel: TLabel
        Left = 16
        Top = 136
        Width = 22
        Height = 13
        Caption = 'User'
      end
      object PasswordLabel: TLabel
        Left = 216
        Top = 136
        Width = 46
        Height = 13
        Caption = 'Password'
      end
      object FromLabel: TLabel
        Left = 16
        Top = 16
        Width = 24
        Height = 13
        Caption = 'From'
      end
      object PortLabel: TLabel
        Left = 450
        Top = 80
        Width = 20
        Height = 13
        Caption = 'Port'
      end
      object SMTPServerEdit: TEdit
        Left = 16
        Top = 99
        Width = 401
        Height = 21
        Hint = 'Address of SMTP server'
        TabOrder = 1
      end
      object UserEdit: TEdit
        Left = 16
        Top = 155
        Width = 177
        Height = 21
        TabOrder = 3
      end
      object FromEdit: TEdit
        Left = 16
        Top = 35
        Width = 521
        Height = 21
        Hint = 'Name and email address'
        TabOrder = 0
      end
      object PasswordEdit: TEdit
        Left = 215
        Top = 155
        Width = 169
        Height = 21
        PasswordChar = '*'
        TabOrder = 4
      end
      object SaveSettingsCheck: TCheckBox
        Left = 16
        Top = 216
        Width = 97
        Height = 17
        Caption = 'Save Settings'
        TabOrder = 5
      end
      object PortEdit: TSpinEdit
        Left = 449
        Top = 99
        Width = 87
        Height = 22
        MaxValue = 0
        MinValue = 0
        TabOrder = 2
        Value = 25
      end
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 463
    Width = 676
    Height = 40
    Align = alBottom
    BevelOuter = bvNone
    TabOrder = 1
    object ErrorLabel: TLabel
      Left = 4
      Top = 16
      Width = 3
      Height = 13
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clRed
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Panel2: TPanel
      Left = 430
      Top = 0
      Width = 246
      Height = 40
      Align = alRight
      BevelOuter = bvNone
      TabOrder = 0
      object OkBtn: TButton
        Left = 71
        Top = 8
        Width = 75
        Height = 25
        Caption = 'OK'
        ModalResult = 1
        TabOrder = 0
      end
      object CancelBtn: TButton
        Left = 160
        Top = 8
        Width = 75
        Height = 25
        Caption = 'Cancel'
        ModalResult = 2
        TabOrder = 1
      end
    end
  end
end
