inherited frmDodajRez_KK: TfrmDodajRez_KK
  Caption = 'frmDodajRez_KK'
  ClientHeight = 195
  Font.Height = -13
  Font.Name = 'Tahoma'
  OnShow = FormShow
  ExplicitWidth = 534
  ExplicitHeight = 233
  TextHeight = 16
  object Label1: TLabel [0]
    Left = 32
    Top = 70
    Width = 40
    Height = 16
    Caption = 'Znesek'
    FocusControl = edZnesek
  end
  object Label2: TLabel [1]
    Left = 32
    Top = 100
    Width = 42
    Height = 16
    Caption = 'Partner'
    FocusControl = DBEdit2
  end
  object Label3: TLabel [2]
    Left = 32
    Top = 41
    Width = 58
    Height = 16
    Caption = 'Tip pla'#269'ila'
    FocusControl = DBEdit3
  end
  object Label4: TLabel [3]
    Left = 32
    Top = 11
    Width = 56
    Height = 16
    Caption = 'Vrsta rez.'
    FocusControl = DBEdit3
  end
  inherited StatusBar: TStatusBar
    Top = 176
    ExplicitTop = 175
  end
  inherited pnlButtons: TPanel
    Top = 148
    Height = 28
    TabOrder = 6
    ExplicitTop = 147
    ExplicitHeight = 28
    inherited btnOk: TButton
      Left = 169
      Top = 2
      ExplicitLeft = 169
      ExplicitTop = 2
    end
    inherited btnCancel: TButton
      Left = 252
      Top = 2
      ExplicitLeft = 252
      ExplicitTop = 2
    end
  end
  object edZnesek: TDBEdit
    Left = 112
    Top = 67
    Width = 100
    Height = 24
    DataField = 'ZNESEK'
    DataSource = frmRez_KK.dsRez_KK
    TabOrder = 1
    OnExit = edZnesekExit
    OnKeyDown = edZnesekKeyDown
  end
  object DBEdit2: TDBEdit
    Left = 215
    Top = 97
    Width = 254
    Height = 24
    TabStop = False
    DataField = 'NazivPartner'
    DataSource = frmRez_KK.dsRez_KK
    ReadOnly = True
    TabOrder = 3
  end
  object DBEdit3: TDBEdit
    Left = 112
    Top = 38
    Width = 250
    Height = 24
    TabStop = False
    DataField = 'NazivPlacila'
    DataSource = frmRez_KK.dsRez_KK
    ReadOnly = True
    TabOrder = 4
  end
  object edPartner: TDBEdit
    Left = 112
    Top = 97
    Width = 100
    Height = 24
    DataField = 'PARTNER_ID'
    DataSource = frmRez_KK.dsRez_KK
    TabOrder = 2
    OnEnter = edPartnerEnter
  end
  object cbVrstaRezKK: TwwDBComboBox
    Left = 112
    Top = 8
    Width = 250
    Height = 24
    ShowButton = True
    Style = csDropDownList
    MapList = True
    AllowClearKey = False
    DataField = 'VRSTA_REZKK'
    DataSource = frmRez_KK.dsRez_KK
    DropDownCount = 4
    ItemHeight = 0
    Items.Strings = (
      'Nastanitev'#9'0'
      'Dodatna'#9'1')
    Sorted = False
    TabOrder = 0
    UnboundDataType = wwDefault
  end
end
