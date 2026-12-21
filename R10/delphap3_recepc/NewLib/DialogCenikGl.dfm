inherited dlgCenikGl: TdlgCenikGl
  Left = 168
  Top = 109
  Width = 634
  Height = 535
  Caption = 'dlgCenikGl'
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 16
  object Label1: TLabel [0]
    Left = 8
    Top = 0
    Width = 34
    Height = 16
    Caption = 'Cenik'
    FocusControl = DBEdit1
  end
  object Label2: TLabel [1]
    Left = 8
    Top = 48
    Width = 27
    Height = 16
    Caption = 'Strm'
    FocusControl = DBEdit2
  end
  object Label6: TLabel [2]
    Left = 88
    Top = 48
    Width = 62
    Height = 16
    Caption = 'Naziv strm'
    FocusControl = cbStrm
  end
  object Label5: TLabel [3]
    Left = 88
    Top = 0
    Width = 39
    Height = 16
    Caption = 'Datum'
    FocusControl = DBEdit2
  end
  object Label3: TLabel [4]
    Left = 184
    Top = 0
    Width = 34
    Height = 16
    Caption = 'Naziv'
    FocusControl = DBEdit3
  end
  object Label4: TLabel [5]
    Left = 344
    Top = 0
    Width = 28
    Height = 16
    Caption = 'Opis'
  end
  inherited StatusBar: TStatusBar
    Top = 489
    Width = 626
  end
  inherited pnlButtons: TPanel
    Top = 448
    Width = 626
    TabOrder = 9
  end
  inherited grdVr: TwwDBGrid
    Top = 128
    Width = 626
    Height = 320
    Selected.Strings = (
      'NIVO4_ID'#9'9'#9'Nivo 4'
      'nivo1'#9'5'#9'Nivo1'#9'F'
      'NAZIV'#9'40'#9'Naziv'
      'Em'#9'4'#9'Em'
      'Naziv em'#9'10'#9'Naziv em'
      'CENA1'#9'10'#9'Cena 1'
      'CENA2'#9'10'#9'Cena 2'
      'Plu'#9'5'#9'Plu'
      'TARIFA_ID'#9'4'#9'Tarifa'
      'naziv tarife'#9'20'#9'naziv tarife'
      'Receptura'#9'9'#9'Receptura')
    DataSource = dmCenikVr.dsCenikVr
    TabOrder = 7
    OnEnter = grdVrEnter
  end
  inherited Panel1: TPanel
    Top = 95
    Width = 626
    TabOrder = 6
    inherited btnNewVrstica: TSpeedButton
      Left = 289
    end
    inherited btnEditVrstica: TSpeedButton
      Left = 314
    end
    inherited btnDeleteVrstica: TSpeedButton
      Left = 338
    end
    inherited btnRefresh: TSpeedButton
      Left = 466
      Width = 50
    end
    inherited btnIsci: TSpeedButton
      Left = 516
      Width = 50
    end
    object btnPrenos: TSpeedButton [5]
      Left = 566
      Top = 4
      Width = 50
      Height = 26
      Caption = '&Prenos'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      OnClick = btnPrenosClick
    end
    object btnIzbiraKljuca: TSpeedButton [6]
      Left = 364
      Top = 4
      Width = 25
      Height = 26
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000010000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00555555555555
        5000555555555555577755555555555550B0555555555555F7F7555555555550
        00B05555555555577757555555555550B3B05555555555F7F557555555555000
        3B0555555555577755755555555500B3B0555555555577555755555555550B3B
        055555FFFF5F7F5575555700050003B05555577775777557555570BBB00B3B05
        555577555775557555550BBBBBB3B05555557F555555575555550BBBBBBB0555
        55557F55FF557F5555550BB003BB075555557F577F5575F5555577B003BBB055
        555575F7755557F5555550BB33BBB0555555575F555557F555555507BBBB0755
        55555575FFFF7755555555570000755555555557777775555555}
      NumGlyphs = 2
      ParentFont = False
      OnClick = btnIzbiraKljucaClick
    end
    object btnMerge: TSpeedButton [7]
      Left = 390
      Top = 4
      Width = 25
      Height = 26
      Hint = 'Kopiranje vsebine iz drugega cenika'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000010000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        3333333333333333333333333333333333333333333333333333333333333333
        3333333333333333333333333333333333333333333FF3333333333333003333
        3333333333773FF3333333333309003333333333337F773FF333333333099900
        33333FFFFF7F33773FF30000000999990033777777733333773F099999999999
        99007FFFFFFF33333F7700000009999900337777777F333F7733333333099900
        33333333337F3F77333333333309003333333333337F77333333333333003333
        3333333333773333333333333333333333333333333333333333333333333333
        3333333333333333333333333333333333333333333333333333}
      NumGlyphs = 2
      ParentFont = False
      OnClick = btnMergeClick
    end
    object btnPrint: TSpeedButton [8]
      Left = 440
      Top = 4
      Width = 25
      Height = 26
      Hint = 'Izpis|Izpis vsebine'
      Glyph.Data = {
        96090000424D9609000000000000360000002800000028000000140000000100
        1800000000006009000000000000000000000000000000000000008080008080
        0080800080800080800080800080800080800080800080800080800080800080
        8000808000808000808000808000808000808000808000808000808000808000
        8080008080008080008080008080008080008080008080008080008080008080
        0080800080800080800080800080800080800080800080800080800080800080
        8000808000808000808000808000808000808000808000808000808000808000
        8080008080008080008080008080008080008080008080FFFFFFFFFFFFFFFFFF
        008080008080008080008080008080008080008080008080008080008080FFFF
        FFFFFFFFFFFFFF00808000808000808000000000000000000000808000808000
        8080008080008080008080008080008080008080008080000000000000000000
        008080008080008080008080808080808080808080FFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF808080808080808080FFFFFFFF
        FFFF008080000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000080800080
        8080808080808080808080808080808080808080808080808080808080808080
        8080808080808080808080808080808080808080808080FFFFFF008080000000
        FFFFFFC0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
        C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0000000008080008080808080FFFFFF00
        8080008080008080008080008080008080008080008080008080008080008080
        008080008080008080008080808080FFFFFF008080000000FFFFFFC0C0C0C0C0
        C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
        C0C0C0C0C0C0C0C0000000008080008080808080FFFFFF008080008080008080
        0080800080800080800080800080800080800080800080800080800080800080
        80008080808080FFFFFF008080000000FFFFFFC0C0C0C0C0C0C0C0C0C0C0C0C0
        C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C00000FF0000FFC0C0C0C0C0C0
        000000008080008080808080FFFFFF0080800080800080800080800080800080
        80008080008080008080008080008080008080008080008080008080808080FF
        FFFF008080000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000000080800080
        80808080FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF808080FFFFFF008080808080
        0000000000008080808080808080808080808080808080808080808080808080
        8080808080808080808000000000000080808000808000808080808080808080
        8080808080808080808080808080808080808080808080808080808080808080
        8080808080808080808080808080800080800080800080800080800000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000008080008080008080008080008080008080808080808080808080
        8080808080808080808080808080808080808080808080808080808080808080
        80FFFFFF008080008080008080008080008080000000000000FFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000000000008080
        008080008080008080008080008080808080808080FFFFFF008080FFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF80808080808000808000808000
        8080008080008080008080008080000000FFFFFF000000000000000000000000
        000000000000000000000000FFFFFF0000000080800080800080800080800080
        80008080008080008080808080FFFFFF80808080808080808080808080808080
        8080808080808080008080808080FFFFFF008080008080008080008080008080
        008080008080000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFF00000000808000808000808000808000808000808000808000
        8080808080FFFFFF008080FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFF808080FFFFFF0080800080800080800080800080800080800080800000
        00FFFFFF000000000000000000000000000000000000000000000000FFFFFF00
        0000008080008080008080008080008080008080008080008080808080FFFFFF
        808080808080808080808080808080808080808080808080008080808080FFFF
        FF008080008080008080008080008080008080008080000000FFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000008080008080
        008080008080008080008080008080008080808080FFFFFF008080FFFFFFFFFF
        FF008080008080008080008080008080008080808080FFFFFF00808000808000
        8080008080008080008080008080000000FFFFFF000000000000FFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000000080800080800080800080800080
        80008080008080008080808080FFFFFF80808080808000808000808000808000
        8080008080008080008080808080FFFFFF008080008080008080008080008080
        008080008080000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFF00000000808000808000808000808000808000808000808000
        8080808080FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFF808080FFFFFF0080800080800080800080800080800080800080800000
        0000000000000000000000000000000000000000000000000000000000000000
        0000008080008080008080008080008080008080008080008080808080808080
        8080808080808080808080808080808080808080808080808080808080800080
        8000808000808000808000808000808000808000808000808000808000808000
        8080008080008080008080008080008080008080008080008080008080008080
        0080800080800080800080800080800080800080800080800080800080800080
        8000808000808000808000808000808000808000808000808000808000808000
        8080008080008080008080008080008080008080008080008080008080008080
        0080800080800080800080800080800080800080800080800080800080800080
        8000808000808000808000808000808000808000808000808000808000808000
        8080008080008080008080008080008080008080008080008080}
      NumGlyphs = 2
      OnClick = btnPrintClick
    end
    object btnUpdate: TSpeedButton [9]
      Left = 414
      Top = 4
      Width = 25
      Height = 26
      Hint = 'Update cen iz drugega cenika po NIVO1'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000010000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        33333FF3333333333333447333333333333377FFF33333333333744473333333
        333337773FF3333333333444447333333333373F773FF3333333334444447333
        33333373F3773FF3333333744444447333333337F333773FF333333444444444
        733333373F3333773FF333334444444444733FFF7FFFFFFF77FF999999999999
        999977777777777733773333CCCCCCCCCC3333337333333F7733333CCCCCCCCC
        33333337F3333F773333333CCCCCCC3333333337333F7733333333CCCCCC3333
        333333733F77333333333CCCCC333333333337FF7733333333333CCC33333333
        33333777333333333333CC333333333333337733333333333333}
      NumGlyphs = 2
      ParentFont = False
      OnClick = btnUpdateClick
    end
    inherited dbNavigator: TwwDBNavigator
      Width = 275
      DataSource = dmCenikVr.dsCenikVr
      Enabled = True
      object dbNavigatorFilterDialog: TwwNavButton
        Left = 200
        Top = 0
        Width = 25
        Height = 25
        Hint = 'Filter the dataset'
        ImageIndex = -1
        NumGlyphs = 2
        Spacing = 4
        Caption = 'dbNavigatorFilterDialog'
        Enabled = False
        Index = 8
        Style = nbsFilterDialog
      end
      object dbNavigatorLocateDialog: TwwNavButton
        Left = 225
        Top = 0
        Width = 25
        Height = 25
        Hint = 'Locate a specific record'
        ImageIndex = -1
        NumGlyphs = 2
        Spacing = 4
        Caption = 'dbNavigatorLocateDialog'
        Enabled = False
        Index = 9
        Style = nbsLocateDialog
      end
      object dbNavigatorSearchDialog: TwwNavButton
        Left = 250
        Top = 0
        Width = 25
        Height = 25
        Hint = 'Search the dataset'
        ImageIndex = -1
        NumGlyphs = 2
        Spacing = 4
        Caption = 'dbNavigatorSearchDialog'
        Enabled = False
        Index = 10
        Style = nbsSearchDialog
      end
    end
  end
  object DBEdit1: TDBEdit [10]
    Left = 8
    Top = 16
    Width = 73
    Height = 24
    DataField = 'CENIK_ID'
    DataSource = dmCenikGl.dsCenikGl
    TabOrder = 0
  end
  object DBEdit2: TDBEdit [11]
    Left = 8
    Top = 64
    Width = 74
    Height = 24
    DataField = 'STROSKOVNO_ID'
    DataSource = dmCenikGl.dsCenikGl
    TabOrder = 4
    OnKeyDown = DBEdit2KeyDown
  end
  object cbStrm: TDBLookupComboBox [12]
    Left = 88
    Top = 64
    Width = 249
    Height = 24
    DataField = 'Naziv strm'
    DataSource = dmCenikGl.dsCenikGl
    TabOrder = 5
    TabStop = False
  end
  object dtDatum: TwwDBDateTimePicker [13]
    Left = 88
    Top = 16
    Width = 89
    Height = 24
    TabStop = False
    CalendarAttributes.Font.Charset = DEFAULT_CHARSET
    CalendarAttributes.Font.Color = clWindowText
    CalendarAttributes.Font.Height = -11
    CalendarAttributes.Font.Name = 'MS Sans Serif'
    CalendarAttributes.Font.Style = []
    DataField = 'DATUM'
    DataSource = dmCenikGl.dsCenikGl
    Epoch = 1950
    ShowButton = True
    TabOrder = 1
  end
  object DBEdit3: TDBEdit [14]
    Left = 184
    Top = 16
    Width = 153
    Height = 24
    DataField = 'NAZIV'
    DataSource = dmCenikGl.dsCenikGl
    TabOrder = 2
  end
  object DBMemo1: TDBMemo [15]
    Left = 344
    Top = 16
    Width = 273
    Height = 73
    TabStop = False
    TabOrder = 3
  end
  inherited LocateVrstice: TwwLocateDialog
    DataSource = dmCenikVr.dsCenikVr
    Left = 416
    Top = 72
  end
  object IsciCenik: TwwLookupDialog
    GridTitleAlignment = taLeftJustify
    GridColor = clWhite
    GridOptions = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgPerfectRowFit]
    LookupTable = sqlCenikGl
    Caption = 'Iskanje'
    MaxWidth = 0
    MaxHeight = 209
    CharCase = ecNormal
    Left = 560
    Top = 72
  end
  object sqlCenikGl: TFDQuery
    ConnectionName = 'GASTRO'
    SQL.Strings = (
      'SELECT *  FROM CENIKGL')
    ValidateWithMask = True
    Left = 520
    Top = 72
    object sqlCenikGlCENIK_ID: TFloatField
      DisplayLabel = 'Cenik'
      FieldName = 'CENIK_ID'

    end
    object sqlCenikGlSTROSKOVNO_ID: TFloatField
      DisplayLabel = 'Strm'
      FieldName = 'STROSKOVNO_ID'

    end
    object sqlCenikGlnazivStrm: TStringField
      FieldName = 'naziv Strm'
      LookupDataSet = dmStrm.tblSTRM
      LookupKeyFields = 'STR_MESTO_ID'
      LookupResultField = 'NAZIV'
      KeyFields = 'STROSKOVNO_ID'
      Size = 30
      Lookup = True
    end
    object sqlCenikGlDATUM: TDateTimeField
      DisplayLabel = 'Datum'
      FieldName = 'DATUM'

    end
    object sqlCenikGlNAZIV: TStringField
      DisplayLabel = 'Naziv'
      FieldName = 'NAZIV'

    end
    object sqlCenikGlOPISCENIKA: TStringField
      DisplayLabel = 'Opis'
      FieldName = 'OPISCENIKA'

      Size = 240
    end
  end
  object PopPopravkiCenika: TPopupMenu
    Left = 464
    Top = 136
    object PopravekNivo1Cenik_id: TMenuItem
      Caption = 'Popravek po NIVO1 + CENIK_ID'
      Hint = 
        'Cene se bodo zamenjale na prodlagi izbranega cenika , samo za kr' +
        'iterij NIVO1'
      OnClick = PopravekNivo1Cenik_idClick
    end
    object PopravekCENIKID: TMenuItem
      Caption = 'Popravek po CENIK_ID'
      Hint = 'Cene se bodo zamenjale na prodlagi izbranega cenika'
      OnClick = PopravekCENIKIDClick
    end
    object Faktor: TMenuItem
      Caption = 'Sprememba cen za faktor'
      Hint = 'Vse cene se spremenijo za izbran faktor'
      OnClick = FaktorClick
    end
    object BrisanjepoNIVO11: TMenuItem
      Caption = 'Brisanje po NIVO1'
      Hint = 'Iz cenika se izbriaejo vsi materiali, ki spadajo v nek nivo'
      OnClick = BrisanjepoNIVO11Click
    end
    object BrisanjeenivNIVO41: TMenuItem
      Caption = 'Brisanje e ni v NIVO4'
      OnClick = BrisanjeenivNIVO41Click
    end
  end
end
