object frmRacunWS: TfrmRacunWS
  Left = 0
  Top = 0
  Caption = 'Tiskanje in po'#353'iljanje ra'#269'una'
  ClientHeight = 742
  ClientWidth = 1293
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Tahoma'
  Font.Style = []
  KeyPreview = True
  Scaled = False
  OnCreate = FormCreate
  OnHide = FormHide
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  TextHeight = 16
  object pnlTop: TPanel
    Left = 0
    Top = 0
    Width = 1293
    Height = 25
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 0
    Visible = False
  end
  object pnlBottom: TPanel
    Left = 0
    Top = 702
    Width = 1293
    Height = 40
    Align = alBottom
    BevelOuter = bvNone
    TabOrder = 1
    DesignSize = (
      1293
      40)
    object btPreklici: TButton
      Left = 1203
      Top = 6
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Cancel = True
      Caption = 'Zapri'
      ImageIndex = 4
      ImageMargins.Left = 5
      Images = frmStylesRcp.IkoneRcp
      ModalResult = 2
      TabOrder = 0
      OnClick = btPrekliciClick
    end
  end
  object pnlPredogled: TPanel
    Left = 185
    Top = 25
    Width = 688
    Height = 677
    Align = alClient
    BevelOuter = bvNone
    TabOrder = 2
    object cxSplitter1: TcxSplitter
      Left = 680
      Top = 37
      Width = 8
      Height = 640
      AlignSplitter = salRight
      Control = pnlRight
    end
    object Panel2: TPanel
      Left = 0
      Top = 0
      Width = 688
      Height = 37
      Align = alTop
      BevelOuter = bvNone
      TabOrder = 0
      object btJezik1: TButton
        Left = 0
        Top = 0
        Width = 169
        Height = 37
        Caption = 'Jezik1'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ImageMargins.Left = 5
        ParentFont = False
        TabOrder = 0
        Visible = False
        OnClick = btJezik1Click
      end
      object btJezik2: TButton
        Left = 167
        Top = 0
        Width = 169
        Height = 37
        Caption = 'Jezik2'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ImageMargins.Left = 5
        ParentFont = False
        TabOrder = 1
        Visible = False
        OnClick = btJezik2Click
      end
    end
  end
  object pnlRight: TPanel
    Left = 873
    Top = 25
    Width = 420
    Height = 677
    Align = alRight
    TabOrder = 3
    object pnlEmailSet: TPanel
      Left = 1
      Top = 129
      Width = 418
      Height = 471
      Align = alClient
      BevelOuter = bvNone
      TabOrder = 1
      object pnlEmailSetSender: TPanel
        Left = 0
        Top = 64
        Width = 418
        Height = 36
        Align = alTop
        BevelOuter = bvNone
        TabOrder = 2
        DesignSize = (
          418
          36)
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
          Top = 6
          Width = 332
          Height = 24
          Anchors = [akLeft, akTop, akRight]
          TabOrder = 0
        end
      end
      object pnlEmailSetReciver: TPanel
        Left = 0
        Top = 100
        Width = 418
        Height = 101
        Align = alTop
        BevelOuter = bvNone
        TabOrder = 3
        DesignSize = (
          418
          101)
        object Label2: TLabel
          Left = 9
          Top = 0
          Width = 65
          Height = 16
          Alignment = taRightJustify
          Caption = 'Prejemniki:'
        end
        object Label3: TLabel
          Left = 28
          Top = 72
          Width = 46
          Height = 16
          Alignment = taRightJustify
          Caption = 'Zadeva:'
        end
        object edtEmlSetRecList: TdxTokenEdit
          Left = 80
          Top = 0
          Hint = 'Prejemniki'
          Anchors = [akLeft, akTop, akRight, akBottom]
          AutoSize = False
          ParentFont = False
          ParentShowHint = False
          Properties.InputDelimiters = ',; '
          Properties.PostEditValueOnFocusLeave = True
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
          StyleReadOnly.LookAndFeel.NativeStyle = True
          TabOrder = 0
          OnExit = edtEmlSetRecListExit
          OnKeyDown = edtEmlSetRecListKeyDown
          Height = 66
          Width = 332
        end
        object edZadeva: TEdit
          Left = 80
          Top = 70
          Width = 332
          Height = 24
          Anchors = [akLeft, akRight, akBottom]
          TabOrder = 1
          OnExit = edZadevaExit
        end
      end
      object pnlEmailSetBody: TPanel
        Left = 0
        Top = 201
        Width = 418
        Height = 222
        Align = alClient
        BevelOuter = bvNone
        TabOrder = 4
        OnExit = pnlEmailSetBodyExit
      end
      object pnlEmailSetButtons: TPanel
        Left = 0
        Top = 423
        Width = 418
        Height = 48
        Align = alBottom
        BevelOuter = bvNone
        TabOrder = 5
        DesignSize = (
          418
          48)
        object btPoslji: TButton
          Left = 220
          Top = 6
          Width = 194
          Height = 37
          Anchors = [akRight, akBottom]
          Caption = 'Po'#353'lji ra'#269'un (F8)'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ImageIndex = 2
          ImageMargins.Left = 5
          Images = frmStylesRcp.IkoneLargeRcp
          ParentFont = False
          TabOrder = 0
          OnClick = btPosljiClick
        end
      end
      object pnlEmailSetHeader: TPanel
        Left = 0
        Top = 0
        Width = 418
        Height = 29
        Align = alTop
        BevelOuter = bvNone
        Color = 12477460
        ParentBackground = False
        TabOrder = 0
        object Label5: TLabel
          Left = 12
          Top = 5
          Width = 110
          Height = 16
          Caption = 'P O '#352' I L J A N J E'
          Color = clWhite
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
        end
      end
      object Panel1: TPanel
        Left = 0
        Top = 29
        Width = 418
        Height = 35
        Align = alTop
        TabOrder = 1
        object Label9: TLabel
          Left = 42
          Top = 9
          Width = 32
          Height = 16
          Caption = 'Jezik:'
        end
        object cbJSemail: TcxLookupComboBox
          Left = 80
          Top = 5
          Properties.DropDownAutoSize = True
          Properties.DropDownRows = 20
          Properties.KeyFieldNames = 'JEZIKOVNA_SKUPINA'
          Properties.ListColumns = <
            item
              Caption = 'Naziv'
              Width = 180
              FieldName = 'NAZIV'
            end
            item
              Caption = 'ISO oznaka'
              Width = 100
              FieldName = 'ISO_OZNAKA'
            end>
          Properties.ListOptions.SyncMode = True
          Properties.ListSource = dsJSvsi
          Properties.OnChange = cbJSemailPropertiesChange
          Style.LookAndFeel.NativeStyle = True
          Style.LookAndFeel.ScrollbarMode = sbmClassic
          StyleDisabled.LookAndFeel.NativeStyle = True
          StyleDisabled.LookAndFeel.ScrollbarMode = sbmClassic
          StyleFocused.Color = clWindow
          StyleFocused.LookAndFeel.NativeStyle = True
          StyleFocused.LookAndFeel.ScrollbarMode = sbmClassic
          StyleHot.LookAndFeel.NativeStyle = True
          StyleHot.LookAndFeel.ScrollbarMode = sbmClassic
          StyleReadOnly.LookAndFeel.NativeStyle = True
          StyleReadOnly.LookAndFeel.ScrollbarMode = sbmClassic
          TabOrder = 0
          Width = 281
        end
      end
    end
    object pnlPrintSet: TPanel
      Left = 1
      Top = 1
      Width = 418
      Height = 128
      Align = alTop
      BevelOuter = bvNone
      TabOrder = 0
      object Label8: TLabel
        Left = 20
        Top = 40
        Width = 52
        Height = 16
        Caption = #352't. kopij:'
      end
      object pnlPrintSetButtons: TPanel
        Left = 0
        Top = 80
        Width = 418
        Height = 48
        Align = alBottom
        BevelOuter = bvNone
        TabOrder = 3
        DesignSize = (
          418
          48)
        object lblPaperInfo: TLabel
          Left = 5
          Top = 5
          Width = 209
          Height = 37
          AutoSize = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          WordWrap = True
        end
        object btTiskaj: TButton
          Left = 220
          Top = 5
          Width = 194
          Height = 37
          Anchors = [akRight, akBottom]
          Caption = 'Natisni ra'#269'un (F6)'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ImageIndex = 1
          ImageMargins.Left = 5
          Images = frmStylesRcp.IkoneLargeRcp
          ParentFont = False
          TabOrder = 0
          OnClick = btTiskajClick
        end
      end
      object pnlPrintSetHeader: TPanel
        Left = 0
        Top = 0
        Width = 418
        Height = 29
        Align = alTop
        BevelOuter = bvNone
        Color = 12477460
        ParentBackground = False
        TabOrder = 0
        object Label4: TLabel
          Left = 12
          Top = 5
          Width = 87
          Height = 16
          Caption = 'T I S K A N J E'
          Color = clWhite
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
        end
        object Button1: TButton
          Left = 186
          Top = 5
          Width = 75
          Height = 25
          Caption = 'Set A4'
          TabOrder = 0
          Visible = False
          OnClick = Button1Click
        end
        object Button2: TButton
          Left = 105
          Top = 4
          Width = 75
          Height = 25
          Caption = 'Set LETTER'
          TabOrder = 1
          Visible = False
          OnClick = Button2Click
        end
        object Button3: TButton
          Left = 267
          Top = 5
          Width = 75
          Height = 25
          Caption = 'QR prep'
          TabOrder = 2
          Visible = False
          OnClick = Button3Click
        end
        object Button4: TButton
          Left = 348
          Top = 5
          Width = 56
          Height = 25
          Caption = 'QR prt'
          TabOrder = 3
          Visible = False
          OnClick = Button4Click
        end
      end
      object spStKopij: TcxSpinEdit
        Left = 88
        Top = 35
        TabOrder = 1
        Value = 1
        Width = 61
      end
      object cbPrintDirect: TCheckBox
        Left = 184
        Top = 41
        Width = 177
        Height = 17
        Caption = 'Tiskaj direktno na tiskalnik'
        Checked = True
        State = cbChecked
        TabOrder = 2
      end
    end
    object pnlSaveSet: TPanel
      Left = 1
      Top = 600
      Width = 418
      Height = 76
      Align = alBottom
      BevelOuter = bvNone
      TabOrder = 2
      DesignSize = (
        418
        76)
      object pnlSaveSetHeader: TPanel
        Left = 0
        Top = 0
        Width = 418
        Height = 29
        Align = alTop
        BevelOuter = bvNone
        Color = 12477460
        ParentBackground = False
        TabOrder = 0
        object Label6: TLabel
          Left = 12
          Top = 5
          Width = 141
          Height = 16
          Caption = 'S H R A N J E V A N J E'
          Color = clWhite
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
        end
      end
      object btShraniDomac: TButton
        Left = 5
        Top = 35
        Width = 208
        Height = 37
        Anchors = [akRight, akBottom]
        Caption = 'Shrani doma'#269'i ra'#269'un (F9)'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ImageIndex = 3
        ImageMargins.Left = 5
        Images = frmStylesRcp.IkoneLargeRcp
        ParentFont = False
        TabOrder = 2
        OnClick = btShraniDomacClick
      end
      object btShraniTuj: TButton
        Left = 219
        Top = 34
        Width = 194
        Height = 37
        Anchors = [akRight, akBottom]
        Caption = 'Shrani tuji ra'#269'un (F10)'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ImageIndex = 3
        ImageMargins.Left = 5
        Images = frmStylesRcp.IkoneLargeRcp
        ParentFont = False
        TabOrder = 1
        OnClick = btShraniTujClick
      end
    end
  end
  object pnlNastavitve: TPanel
    Left = 0
    Top = 25
    Width = 185
    Height = 677
    Align = alLeft
    TabOrder = 4
    object pnlNastavitveHeader: TPanel
      Left = 1
      Top = 1
      Width = 183
      Height = 29
      Align = alTop
      BevelOuter = bvNone
      Color = 12477460
      ParentBackground = False
      TabOrder = 0
      object Label7: TLabel
        Left = 12
        Top = 5
        Width = 116
        Height = 16
        Caption = 'N A S T A V I T V E'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
      end
    end
    object pnlNastavitveJezik: TPanel
      Left = 1
      Top = 30
      Width = 183
      Height = 171
      Margins.Bottom = 10
      Align = alTop
      BevelOuter = bvNone
      TabOrder = 1
      object rgRacunJezik: TRadioGroup
        Left = 4
        Top = 6
        Width = 174
        Height = 122
        Caption = 'Jezik ra'#269'una'
        ItemIndex = 0
        Items.Strings = (
          'Doma'#269'i ra'#269'un'
          'Doma'#269'i + Tuji ra'#269'un'
          'Tuji ra'#269'un')
        TabOrder = 1
        OnClick = rgRacunJezikClick
      end
      object cbJezikovnaSkupina: TcxLookupComboBox
        Left = 4
        Top = 127
        Properties.DropDownAutoSize = True
        Properties.DropDownRows = 20
        Properties.KeyFieldNames = 'JEZIKOVNA_SKUPINA'
        Properties.ListColumns = <
          item
            Caption = 'Naziv'
            Width = 180
            FieldName = 'NAZIV'
          end
          item
            Caption = 'ISO oznaka'
            Width = 100
            FieldName = 'ISO_OZNAKA'
          end>
        Properties.ListOptions.SyncMode = True
        Properties.ListSource = dsJS
        Properties.OnChange = cbJezikovnaSkupinaPropertiesChange
        Style.LookAndFeel.NativeStyle = True
        Style.LookAndFeel.ScrollbarMode = sbmClassic
        StyleDisabled.LookAndFeel.NativeStyle = True
        StyleDisabled.LookAndFeel.ScrollbarMode = sbmClassic
        StyleFocused.Color = clWindow
        StyleFocused.LookAndFeel.NativeStyle = True
        StyleFocused.LookAndFeel.ScrollbarMode = sbmClassic
        StyleHot.LookAndFeel.NativeStyle = True
        StyleHot.LookAndFeel.ScrollbarMode = sbmClassic
        StyleReadOnly.LookAndFeel.NativeStyle = True
        StyleReadOnly.LookAndFeel.ScrollbarMode = sbmClassic
        TabOrder = 0
        Width = 174
      end
    end
    object pnlNastavitveZdr: TPanel
      Left = 1
      Top = 201
      Width = 183
      Height = 475
      Align = alClient
      BevelOuter = bvNone
      TabOrder = 2
      object rgGroupBy: TRadioGroup
        Left = 4
        Top = -1
        Width = 174
        Height = 158
        Caption = ' Zdru'#382'evanje: '
        ItemIndex = 0
        Items.Strings = (
          'Brez'
          'Po sobi'
          'Po gostu'
          'Po rezervaciji')
        TabOrder = 0
        OnClick = rgGroupByClick
      end
      object chkEslog: TCheckBox
        Left = 4
        Top = 172
        Width = 145
        Height = 17
        Caption = 'Prilo'#382'i e-SLOG ra'#269'un'
        Checked = True
        State = cbChecked
        TabOrder = 1
      end
    end
  end
  object sqlJS: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'SELECT'
      'JEZIKOVNA_SKUPINA,'
      'NAZIV,'
      'UPPER(ISO_639_1) AS ISO_OZNAKA'
      'FROM'
      'JEZIKOVNA_SKUPINA'
      
        'WHERE JEZIKOVNA_SKUPINA <> 1 AND NULLIF(ISO_639_1,'#39#39') IS NOT NUL' +
        'L '
      'AND JEZIKOVNA_SKUPINA <> :DOMACI_JEZIK'
      'ORDER BY'
      'JEZIKOVNA_SKUPINA ASC')
    Left = 12
    Top = 460
    ParamData = <
      item
        Name = 'DOMACI_JEZIK'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object sqlJSJEZIKOVNA_SKUPINA: TFloatField
      FieldName = 'JEZIKOVNA_SKUPINA'
      Origin = 'JEZIKOVNA_SKUPINA'
      Required = True
    end
    object sqlJSNAZIV: TStringField
      FieldName = 'NAZIV'
      Origin = 'NAZIV'
      Required = True
      Size = 30
    end
    object sqlJSISO_OZNAKA: TStringField
      FieldName = 'ISO_OZNAKA'
      Origin = 'ISO_OZNAKA'
      FixedChar = True
      Size = 2
    end
  end
  object dsJS: TDataSource
    DataSet = sqlJS
    Left = 11
    Top = 512
  end
  object PrintDialog1: TPrintDialog
    Left = 989
    Top = 351
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    PreviewOptions.PreviewBoundsRect = {BC010000DD000000C405000032030000}
    Version = 0
    Left = 1137
    Top = 355
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxPDFViewerReportLink
      PrinterPage.CenterOnPageH = True
      PrinterPage.CenterOnPageV = True
      PrinterPage.DMPaper = 9
      PrinterPage.Footer = 4216
      PrinterPage.Header = 4216
      PrinterPage.Margins.Bottom = 4216
      PrinterPage.Margins.Left = 15000
      PrinterPage.Margins.Right = 4216
      PrinterPage.Margins.Top = 15000
      PrinterPage.Orientation = poAuto
      PrinterPage.PageSize.X = 210000
      PrinterPage.PageSize.Y = 297000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 2
      PrinterPage._dxLastMU_ = 2
      ReportDocument.CreationDate = 46372.524942569440000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
    object dxComponentPrinter1Link2: TdxPDFViewerReportLink
      PrinterPage.CenterOnPageH = True
      PrinterPage.CenterOnPageV = True
      PrinterPage.DMPaper = 9
      PrinterPage.Footer = 4216
      PrinterPage.Header = 4216
      PrinterPage.Margins.Bottom = 4216
      PrinterPage.Margins.Left = 15000
      PrinterPage.Margins.Right = 4216
      PrinterPage.Margins.Top = 15000
      PrinterPage.Orientation = poAuto
      PrinterPage.PageSize.X = 210000
      PrinterPage.PageSize.Y = 297000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 2
      PrinterPage._dxLastMU_ = 2
      ReportDocument.CreationDate = 46372.524942592590000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object sqlJSvsi: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'SELECT'
      'JEZIKOVNA_SKUPINA,'
      'NAZIV,'
      'UPPER(ISO_639_1) AS ISO_OZNAKA'
      'FROM'
      'JEZIKOVNA_SKUPINA'
      
        'WHERE JEZIKOVNA_SKUPINA <> 1 AND NULLIF(ISO_639_1,'#39#39') IS NOT NUL' +
        'L'
      'ORDER BY'
      'JEZIKOVNA_SKUPINA ASC')
    Left = 72
    Top = 464
    object sqlJSvsiJEZIKOVNA_SKUPINA: TFloatField
      FieldName = 'JEZIKOVNA_SKUPINA'
      Origin = 'JEZIKOVNA_SKUPINA'
      Required = True
    end
    object sqlJSvsiNAZIV: TStringField
      FieldName = 'NAZIV'
      Origin = 'NAZIV'
      Required = True
      Size = 30
    end
    object sqlJSvsiISO_OZNAKA: TStringField
      FieldName = 'ISO_OZNAKA'
      Origin = 'ISO_OZNAKA'
      FixedChar = True
      Size = 2
    end
  end
  object dsJSvsi: TDataSource
    DataSet = sqlJSvsi
    Left = 71
    Top = 516
  end
  object SaveDialogPDF: TSaveDialog
    Filter = 'PDF Dokument (*.pdf)|*.pdf'
    Left = 994
    Top = 431
  end
end
