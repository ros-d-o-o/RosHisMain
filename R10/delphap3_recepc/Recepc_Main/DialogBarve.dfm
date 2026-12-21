object dlgBarveTabela: TdlgBarveTabela
  Left = 583
  Top = 124
  HorzScrollBar.Visible = False
  VertScrollBar.Visible = False
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Barvanje tabele'
  ClientHeight = 599
  ClientWidth = 570
  Color = clWindow
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poScreenCenter
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  OnShow = FormShow
  TextHeight = 13
  object grdB: TDrawGrid
    Left = 0
    Top = 0
    Width = 570
    Height = 562
    Hint = 'Uredite barve z gumbi v tabeli ali z desnim klikom'
    Align = alClient
    DefaultColWidth = 66
    FixedCols = 0
    RowCount = 17
    FixedRows = 0
    Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine]
    ParentShowHint = False
    PopupMenu = PopupMenu1
    ScrollBars = ssVertical
    ShowHint = True
    TabOrder = 0
    OnClick = grdBClick
    OnDrawCell = grdBDrawCell
    OnKeyPress = grdBKeyPress
    OnMouseDown = grdBMouseDown
    ColWidths = (
      274
      66
      66
      66
      66)
  end
  object pnlGumbi: TPanel
    Left = 0
    Top = 562
    Width = 570
    Height = 37
    Align = alBottom
    TabOrder = 1
    object btnIzvozi: TBitBtn
      Left = 6
      Top = 6
      Width = 75
      Height = 25
      Hint = 'Izgled tabele shrani v datoteko'
      Caption = 'Izvoz'
      Images = frmStylesRcp.IkoneRcp
      TabOrder = 0
      OnClick = btnIzvoziClick
    end
    object btnUvozi: TBitBtn
      Left = 87
      Top = 6
      Width = 75
      Height = 25
      Hint = 'Odpre datoteko z zapisom izgleda tabele'
      Caption = 'Uvoz'
      Images = frmStylesRcp.IkoneRcp
      TabOrder = 1
      OnClick = btnUvoziClick
    end
    object btnPonastavi: TButton
      Left = 168
      Top = 6
      Width = 115
      Height = 25
      Hint = 
        'Ponastavi na privzete vrednosti in ob potrditvi pobri'#353'e nastavit' +
        've iz baze'
      Caption = 'Ponastavi (default)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 2
      OnClick = btnPonastaviClick
    end
    object btnBeriIzBaze: TButton
      Left = 289
      Top = 6
      Width = 59
      Height = 25
      Hint = 'Obnovi izgled tabele glede na zapis v bazi'
      Caption = 'Preberi iz baze'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 3
      Visible = False
      OnClick = btnBeriIzBazeClick
    end
    object btnPotrdi: TButton
      Left = 406
      Top = 6
      Width = 75
      Height = 25
      Hint = 'Potrdi in shrani spremembe v bazo'
      Caption = 'Potrdi'
      Default = True
      ImageIndex = 3
      ImageMargins.Left = 5
      Images = frmStylesRcp.IkoneRcp
      TabOrder = 4
      OnClick = btnPotrdiClick
    end
    object btnPreklici: TButton
      Left = 487
      Top = 6
      Width = 75
      Height = 25
      Hint = 'Prekli'#269'i spremembe in zapre okno'
      Cancel = True
      Caption = 'Prekli'#269'i'
      ImageIndex = 4
      ImageMargins.Left = 5
      Images = frmStylesRcp.IkoneRcp
      TabOrder = 5
      OnClick = btnPrekliciClick
    end
  end
  object PopupMenu1: TPopupMenu
    OnPopup = PopupMenu1Popup
    Left = 62
    Top = 54
    object Obroba1: TMenuItem
      Caption = 'Obroba celice'
      OnClick = Obroba1Click
    end
    object FillRect1: TMenuItem
      Caption = 'Notranjost celice'
      OnClick = FillRect1Click
    end
    object Font1: TMenuItem
      Caption = 'Pisava'
      OnClick = Font1Click
    end
    object Aktivno1: TMenuItem
      Caption = 'Aktivna celica - obroba'
      Enabled = False
      Visible = False
      OnClick = Aktivno1Click
    end
  end
  object dlgSaveFile: TSaveDialog
    DefaultExt = 'dat'
    Filter = 'Datoteke z barvami (*.dat)|*.dat|Vse datoteke (*.*)|*.*'
    Left = 28
    Top = 384
  end
  object dlgOpen: TOpenDialog
    DefaultExt = 'dat'
    Filter = 'Datoteke z barvami (*.dat)|*.dat|Vse datoteke (*.*)|*.*'
    Left = 306
    Top = 398
  end
  object clr: TColorDialog
    Left = 66
    Top = 178
  end
end
