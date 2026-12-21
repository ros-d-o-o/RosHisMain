object frmPrevodi: TfrmPrevodi
  Left = 295
  Top = 175
  Caption = 'frmPrevodi'
  ClientHeight = 475
  ClientWidth = 1228
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = True
  Position = poScreenCenter
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object StatusBar1: TStatusBar
    Left = 0
    Top = 456
    Width = 1228
    Height = 19
    Panels = <>
  end
  object pnlGlava: TPanel
    Left = 0
    Top = 30
    Width = 1228
    Height = 41
    Align = alTop
    TabOrder = 2
    object JS: TLabel
      Left = 16
      Top = 14
      Width = 24
      Height = 13
      Caption = 'Vrsta'
    end
    object Label1: TLabel
      Left = 304
      Top = 14
      Width = 88
      Height = 13
      Caption = 'Jezikovna skupina'
    end
    object cbJS: TDBLookupComboBox
      Left = 396
      Top = 10
      Width = 200
      Height = 21
      KeyField = 'JEZIKOVNA_SKUPINA'
      ListField = 'NAZIV'
      ListSource = dmJS.dsJS
      TabOrder = 1
      OnClick = cbJSClick
    end
    object cbVrsta: TComboBox
      Left = 70
      Top = 10
      Width = 200
      Height = 21
      DropDownCount = 20
      ItemHeight = 13
      TabOrder = 0
      Text = 'cbVrsta'
      OnChange = cbVrstaChange
      Items.Strings = (
        'Nazivi tipov prostorov'
        'Nazivi dav'#269'nih stopenj'
        'Nazivi pla'#269'ilnih sredstev'
        'Nazivi popustov'
        'Opis label na ra'#269'unu'
        'Naziv cenikov / pogodb'
        'Nazivi bivanj'
        'Nazivi dajatev'
        'Nazivi dodatnih storitev'
        'Nazivi zdr, storitev'
        'Naziv vrste storitve - RoomBill'
        'Email telo'
        'Nazivi obratov'
        'Nazivi skupine storitev'
        'Destinacije'
        'Kontakti obrata'
        'Opombe, obvestila'
        'Email obvestilo'
        'Ponudbe')
    end
  end
  object grdKrit: TDBGrid
    Left = 0
    Top = 71
    Width = 1228
    Height = 385
    Align = alClient
    BorderStyle = bsNone
    DataSource = dsPrevodi
    TabOrder = 3
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    OnDblClick = grdKritDblClick
    Columns = <
      item
        Expanded = False
        FieldName = 'STORITEV_ID'
        Width = 60
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Naziv_Slo'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Destinacija'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NAZIV'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NAZIV_REZ'
        Width = 450
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'OPIS'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'URL'
        Width = 450
        Visible = True
      end>
  end
  object pnlOpis: TPanel
    Left = 690
    Top = 164
    Width = 247
    Height = 235
    BevelInner = bvRaised
    BevelWidth = 2
    TabOrder = 4
    Visible = False
    OnExit = pnlOpisExit
    object Memo1: TMemo
      Left = 4
      Top = 27
      Width = 239
      Height = 176
      Align = alClient
      Lines.Strings = (
        'Memo1')
      ScrollBars = ssVertical
      TabOrder = 0
      OnEnter = Memo1Enter
    end
    object Panel1: TPanel
      Left = 4
      Top = 4
      Width = 239
      Height = 23
      Align = alTop
      Caption = 'OPIS'
      TabOrder = 1
    end
    object Panel2: TPanel
      Left = 4
      Top = 203
      Width = 239
      Height = 28
      Align = alBottom
      TabOrder = 2
      object btnOk: TBitBtn
        Left = 121
        Top = 2
        Width = 63
        Height = 24
        Caption = 'OK'
        Default = True
        TabOrder = 1
        OnClick = btnOkClick
        Glyph.Data = {
          DE010000424DDE01000000000000760000002800000024000000120000000100
          0400000000006801000000000000000000001000000010000000000000000000
          80000080000000808000800000008000800080800000C0C0C000808080000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
          3333333333333333333333330000333333333333333333333333F33333333333
          00003333344333333333333333388F3333333333000033334224333333333333
          338338F3333333330000333422224333333333333833338F3333333300003342
          222224333333333383333338F3333333000034222A22224333333338F338F333
          8F33333300003222A3A2224333333338F3838F338F33333300003A2A333A2224
          33333338F83338F338F33333000033A33333A222433333338333338F338F3333
          0000333333333A222433333333333338F338F33300003333333333A222433333
          333333338F338F33000033333333333A222433333333333338F338F300003333
          33333333A222433333333333338F338F00003333333333333A22433333333333
          3338F38F000033333333333333A223333333333333338F830000333333333333
          333A333333333333333338330000333333333333333333333333333333333333
          0000}
        NumGlyphs = 2
      end
      object btnCancel: TBitBtn
        Left = 53
        Top = 2
        Width = 63
        Height = 24
        Cancel = True
        Caption = 'Cancel'
        TabOrder = 0
        OnClick = btnCancelClick
        Glyph.Data = {
          DE010000424DDE01000000000000760000002800000024000000120000000100
          0400000000006801000000000000000000001000000010000000000000000000
          80000080000000808000800000008000800080800000C0C0C000808080000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
          333333333333333333333333000033338833333333333333333F333333333333
          0000333911833333983333333388F333333F3333000033391118333911833333
          38F38F333F88F33300003339111183911118333338F338F3F8338F3300003333
          911118111118333338F3338F833338F3000033333911111111833333338F3338
          3333F8330000333333911111183333333338F333333F83330000333333311111
          8333333333338F3333383333000033333339111183333333333338F333833333
          00003333339111118333333333333833338F3333000033333911181118333333
          33338333338F333300003333911183911183333333383338F338F33300003333
          9118333911183333338F33838F338F33000033333913333391113333338FF833
          38F338F300003333333333333919333333388333338FFF830000333333333333
          3333333333333333333888330000333333333333333333333333333333333333
          0000}
        NumGlyphs = 2
      end
    end
  end
  object pnlDestinac: TPanel
    Left = 0
    Top = 0
    Width = 1228
    Height = 30
    Align = alTop
    TabOrder = 1
    object Label26: TLabel
      Left = 16
      Top = 9
      Width = 52
      Height = 13
      Alignment = taRightJustify
      Caption = 'Destinacija'
    end
    object cbDestinac: TComboBox
      Left = 70
      Top = 5
      Width = 200
      Height = 21
      Style = csDropDownList
      ItemHeight = 13
      TabOrder = 0
      TabStop = False
      OnChange = cbDestinacChange
    end
  end
  object sqlPrevodi: TFDQuery
    AfterPost = sqlPrevodiAfterPost
    OnCalcFields = sqlPrevodiCalcFields
    OnNewRecord = sqlPrevodiNewRecord
    ConnectionName = 'DBRECEPC'
    UpdateOptions.RequestLive = True
    SQL.Strings = (
      'select * from STORITEV_NAZIVI '
      'where JEZIKOVNA_SKUPINA = :JS'
      '  and VRSTA_STORITVE = :Vrsta'
      
        '  and (STORITEV_NAZIVI.FIRMA = :Firma OR STORITEV_NAZIVI.FIRMA =' +
        ' 0 OR  0 = :Firma) '
      'order by STORITEV_ID, FIRMA')
    Left = 450
    Top = 88
    ParamData = <
      item
        DataType = ftInteger
        Name = 'JS'
        ParamType = ptUnknown
        Value = 2
      end
      item
        DataType = ftInteger
        Name = 'Vrsta'
        ParamType = ptUnknown
        Value = 99
      end
      item
        DataType = ftInteger
        Name = 'Firma'
        ParamType = ptUnknown
        Value = 1
      end
      item
        DataType = ftInteger
        Name = 'Firma'
        ParamType = ptUnknown
        Value = 1
      end>
    object sqlPrevodiJEZIKOVNA_SKUPINA: TFloatField
      FieldName = 'JEZIKOVNA_SKUPINA'

    end
    object sqlPrevodiVRSTA_STORITVE: TFloatField
      FieldName = 'VRSTA_STORITVE'

    end
    object sqlPrevodiSTORITEV_ID: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'ID'
      FieldName = 'STORITEV_ID'

    end
    object sqlPrevodiNaziv_Slo: TStringField
      DisplayLabel = 'Osnovni naziv'
      DisplayWidth = 30
      FieldKind = fkCalculated
      FieldName = 'Naziv_Slo'
      Size = 30
      Calculated = True
    end
    object sqlPrevodiNAZIV: TStringField
      DisplayLabel = 'Naziv za ra'#269'un'
      DisplayWidth = 40
      FieldName = 'NAZIV'

      Size = 40
    end
    object sqlPrevodiNAZIV_REZ: TStringField
      DisplayLabel = 'Naziv za rezervacije'
      DisplayWidth = 80
      FieldName = 'NAZIV_REZ'

      Size = 255
    end
    object sqlPrevodiURL: TStringField
      FieldName = 'URL'

      Size = 255
    end
    object sqlPrevodiOPIS: TBlobField
      DisplayLabel = 'Opis'
      FieldName = 'OPIS'

      Size = 1
    end
    object sqlPrevodiFIRMA: TStringField
      FieldName = 'FIRMA'

      Size = 15
    end
    object sqlPrevodiDestinacija: TStringField
      FieldKind = fkLookup
      FieldName = 'Destinacija'
      LookupDataSet = sqlDest
      LookupKeyFields = 'FIRMA'
      LookupResultField = 'NAZIV'
      KeyFields = 'FIRMA'
      Lookup = True
    end
  end
  object dsPrevodi: TDataSource
    DataSet = sqlPrevodi
    Left = 524
    Top = 88
  end
  object sqlDest: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select '#39'0'#39' as FIRMA, '#39'Vse destinacije'#39' as NAZIV from dual'
      'union all'
      'select FIRMA, NAZIV from DESTINACIJE'
      'where (FIRMA = :Firma OR 0 = :Firma)'
      '')
    Left = 504
    Top = 184
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Firma'
        ParamType = ptUnknown
        Value = 0
      end
      item
        DataType = ftInteger
        Name = 'Firma'
        ParamType = ptUnknown
        Value = 0
      end>
  end
  object sqlDest_ms: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select '#39'0'#39' as FIRMA, '#39'Vse destinacije'#39' as NAZIV'
      'union all'
      'select FIRMA, NAZIV from DESTINACIJE'
      'where (FIRMA = :Firma OR 0 = :Firma)'
      '')
    Left = 562
    Top = 184
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Firma'
        ParamType = ptUnknown
        Value = 0
      end
      item
        DataType = ftInteger
        Name = 'Firma'
        ParamType = ptUnknown
        Value = 0
      end>
  end
end
