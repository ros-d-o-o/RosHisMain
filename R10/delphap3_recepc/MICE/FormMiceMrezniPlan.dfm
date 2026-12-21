object frmMiceMrezniPlan: TfrmMiceMrezniPlan
  Left = 0
  Top = 0
  Caption = 'Mre'#382'ni plan dogodkov'
  ClientHeight = 621
  ClientWidth = 1194
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Tahoma'
  Font.Style = []
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  OnShow = FormShow
  TextHeight = 16
  object pnlIskalnik: TPanel
    Left = 0
    Top = 0
    Width = 1194
    Height = 69
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 0
    ExplicitWidth = 964
    DesignSize = (
      1194
      69)
    object Label5: TLabel
      Left = 16
      Top = 41
      Width = 60
      Height = 16
      Alignment = taRightJustify
      Caption = 'Datum od:'
    end
    object Label6: TLabel
      Left = 185
      Top = 41
      Width = 19
      Height = 16
      Caption = 'do:'
      Transparent = True
    end
    object Label1: TLabel
      Left = 9
      Top = 11
      Width = 67
      Height = 16
      Alignment = taRightJustify
      Caption = 'Destinacija:'
    end
    object cbDestinacija: TcxLookupComboBox
      Left = 82
      Top = 8
      Margins.Right = 10
      Properties.KeyFieldNames = 'DESTINACIJA_ID'
      Properties.ListColumns = <
        item
          FieldName = 'NAZIV'
        end>
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dmMICE.dsDestinacijeFilteredAll
      Properties.OnEditValueChanged = cbDestinacijaPropertiesEditValueChanged
      StyleFocused.Color = clWhite
      TabOrder = 0
      Width = 225
    end
    object dtDatumOd: TcxDateEdit
      Left = 82
      Top = 38
      Properties.DisplayFormat = 'dd.mm.yyyy'
      Properties.SaveTime = False
      Properties.ShowTime = False
      Properties.OnEditValueChanged = dtDatumOdPropertiesEditValueChanged
      Style.LookAndFeel.NativeStyle = False
      StyleDisabled.LookAndFeel.NativeStyle = False
      StyleFocused.Color = clWindow
      StyleFocused.LookAndFeel.NativeStyle = False
      StyleHot.LookAndFeel.NativeStyle = False
      TabOrder = 1
      Width = 97
    end
    object dtDatumDo: TcxDateEdit
      Left = 210
      Top = 38
      Properties.DisplayFormat = 'dd.mm.yyyy'
      Properties.ReadOnly = True
      Properties.SaveTime = False
      Properties.ShowTime = False
      Style.LookAndFeel.NativeStyle = False
      StyleDisabled.LookAndFeel.NativeStyle = False
      StyleFocused.Color = clWindow
      StyleFocused.LookAndFeel.NativeStyle = False
      StyleHot.LookAndFeel.NativeStyle = False
      TabOrder = 2
      Width = 97
    end
    object btnMiceVrIzvoz: TcxButton
      Left = 1104
      Top = 38
      Width = 79
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Izvoz'
      DropDownMenu = izvoz
      Kind = cxbkOfficeDropDown
      LookAndFeel.NativeStyle = True
      OptionsImage.ImageIndex = 41
      OptionsImage.Images = frmStyles.ikoneOffice16
      TabOrder = 3
      ExplicitLeft = 874
    end
    object btPrev: TcxButton
      Left = 313
      Top = 38
      Width = 104
      Height = 25
      Caption = 'Teden nazaj'
      LookAndFeel.NativeStyle = True
      OptionsImage.ImageIndex = 1
      OptionsImage.Images = frmStyles.ikoneOffice16
      OptionsImage.Spacing = 2
      TabOrder = 4
      OnClick = btPrevClick
    end
    object btNext: TcxButton
      Left = 423
      Top = 38
      Width = 104
      Height = 25
      Caption = 'Teden naprej'
      LookAndFeel.NativeStyle = True
      OptionsImage.ImageIndex = 2
      OptionsImage.Images = frmStyles.ikoneOffice16
      OptionsImage.Layout = blGlyphRight
      OptionsImage.Spacing = 2
      TabOrder = 5
      OnClick = btNextClick
    end
    object cbSkrijPrazne: TcxCheckBox
      Left = 539
      Top = 43
      Caption = 'Skrij prazne'
      Properties.Alignment = taLeftJustify
      Properties.DisplayGrayed = 'False'
      Properties.NullStyle = nssUnchecked
      Properties.OnEditValueChanged = cbSkrijPraznePropertiesEditValueChanged
      Style.LookAndFeel.NativeStyle = False
      Style.TransparentBorder = False
      StyleDisabled.LookAndFeel.NativeStyle = False
      StyleFocused.LookAndFeel.NativeStyle = False
      StyleHot.LookAndFeel.NativeStyle = False
      TabOrder = 6
      Transparent = True
    end
  end
  object pnlData: TPanel
    Left = 0
    Top = 69
    Width = 1194
    Height = 517
    Align = alClient
    BevelOuter = bvNone
    TabOrder = 1
    ExplicitWidth = 964
    ExplicitHeight = 500
    object grdnew: TcxGrid
      Left = 0
      Top = 0
      Width = 1194
      Height = 517
      Margins.Left = 10
      Margins.Right = 10
      Align = alClient
      BorderStyle = cxcbsNone
      TabOrder = 0
      OnEnter = grdnewEnter
      LookAndFeel.NativeStyle = False
      LookAndFeel.ScrollbarMode = sbmClassic
      ExplicitWidth = 964
      ExplicitHeight = 500
      object grdw: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        Navigator.Buttons.First.Visible = True
        Navigator.Buttons.PriorPage.Visible = True
        Navigator.Buttons.Prior.Visible = True
        Navigator.Buttons.Next.Visible = True
        Navigator.Buttons.NextPage.Visible = True
        Navigator.Buttons.Last.Visible = True
        Navigator.Buttons.Insert.Visible = True
        Navigator.Buttons.Delete.Visible = True
        Navigator.Buttons.Edit.Visible = True
        Navigator.Buttons.Post.Visible = True
        Navigator.Buttons.Cancel.Visible = True
        Navigator.Buttons.Refresh.Visible = True
        Navigator.Buttons.SaveBookmark.Visible = True
        Navigator.Buttons.GotoBookmark.Visible = True
        Navigator.Buttons.Filter.Visible = True
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsMrezniPlanCore
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        Filtering.MRUItemsList = False
        FilterRow.InfoText = 'Vnestite kriterije iskanja'
        FilterRow.Visible = True
        FilterRow.ApplyChanges = fracImmediately
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.CancelOnExit = False
        OptionsData.Deleting = False
        OptionsData.DeletingConfirmation = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        OptionsView.NoDataToDisplayInfoText = '<Ni podatkov za prikaz>'
        OptionsView.CellAutoHeight = True
        OptionsView.ColumnAutoWidth = True
        OptionsView.GroupByBox = False
        OptionsView.GroupFooters = gfVisibleWhenExpanded
        OptionsView.Indicator = True
        Preview.AutoHeight = False
        object grdwTIP: TcxGridDBColumn
          DataBinding.FieldName = 'TIP'
          Width = 64
        end
        object grdwID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          Width = 61
        end
        object grdwNAZIV: TcxGridDBColumn
          DataBinding.FieldName = 'NAZIV'
          Width = 284
        end
        object grdwDAN1: TcxGridDBColumn
          DataBinding.FieldName = 'DAN1'
          Width = 79
        end
        object grdwDAN2: TcxGridDBColumn
          DataBinding.FieldName = 'DAN2'
          Width = 77
        end
        object grdwDAN3: TcxGridDBColumn
          DataBinding.FieldName = 'DAN3'
          Width = 78
        end
        object grdwDAN4: TcxGridDBColumn
          DataBinding.FieldName = 'DAN4'
          Width = 79
        end
        object grdwDAN5: TcxGridDBColumn
          DataBinding.FieldName = 'DAN5'
          Width = 79
        end
        object grdwDAN6: TcxGridDBColumn
          DataBinding.FieldName = 'DAN6'
          Width = 76
        end
        object grdwDAN7: TcxGridDBColumn
          DataBinding.FieldName = 'DAN7'
          Width = 79
        end
      end
      object grdnewDBCardView1: TcxGridDBCardView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        OptionsView.CardIndent = 7
      end
      object grdwbnd_tv: TcxGridDBBandedTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsMrezniPlanCore
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        OptionsData.CancelOnExit = False
        OptionsData.Deleting = False
        OptionsData.DeletingConfirmation = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        OptionsView.NoDataToDisplayInfoText = '<Ni podatkov za prikaz - klikni za osve'#382'itev prikaza>'
        OptionsView.CellAutoHeight = True
        OptionsView.ColumnAutoWidth = True
        OptionsView.GroupByBox = False
        Bands = <
          item
            Caption = 'Prostor/Lokacija'
            Width = 443
          end
          item
            Caption = 'Ponedeljek'
            Width = 150
          end
          item
            Caption = 'Torek'
            Width = 150
          end
          item
            Caption = 'Sreda'
            Width = 150
          end
          item
            Caption = #268'etrtek'
            Width = 150
          end
          item
            Caption = 'Petek'
            Width = 150
          end
          item
            Caption = 'Sobota'
            Width = 150
          end
          item
            Caption = 'Nedelja'
            Width = 150
          end>
        object grdwbnd_tvTIP: TcxGridDBBandedColumn
          Caption = 'Tip'
          DataBinding.FieldName = 'TIP'
          Visible = False
          Position.BandIndex = 0
          Position.ColIndex = 0
          Position.RowIndex = 0
        end
        object grdwbnd_tvTIP_OPIS: TcxGridDBBandedColumn
          Caption = 'Tip'
          DataBinding.FieldName = 'TIP_OPIS'
          Width = 63
          Position.BandIndex = 0
          Position.ColIndex = 1
          Position.RowIndex = 0
        end
        object grdwbnd_tvID: TcxGridDBBandedColumn
          Caption = 'ID storitve'
          DataBinding.FieldName = 'ID'
          Width = 64
          Position.BandIndex = 0
          Position.ColIndex = 2
          Position.RowIndex = 0
        end
        object grdwbnd_tvNAZIV: TcxGridDBBandedColumn
          Caption = 'Naziv storitve'
          DataBinding.FieldName = 'NAZIV'
          Width = 229
          Position.BandIndex = 0
          Position.ColIndex = 3
          Position.RowIndex = 0
        end
        object grdwbnd_tvDAN1: TcxGridDBBandedColumn
          DataBinding.FieldName = 'DAN1'
          PropertiesClassName = 'TcxMemoProperties'
          HeaderAlignmentHorz = taCenter
          Position.BandIndex = 1
          Position.ColIndex = 0
          Position.RowIndex = 0
        end
        object grdwbnd_tvDAN2: TcxGridDBBandedColumn
          DataBinding.FieldName = 'DAN2'
          PropertiesClassName = 'TcxMemoProperties'
          HeaderAlignmentHorz = taCenter
          Position.BandIndex = 2
          Position.ColIndex = 0
          Position.RowIndex = 0
        end
        object grdwbnd_tvDAN3: TcxGridDBBandedColumn
          DataBinding.FieldName = 'DAN3'
          PropertiesClassName = 'TcxMemoProperties'
          HeaderAlignmentHorz = taCenter
          Position.BandIndex = 3
          Position.ColIndex = 0
          Position.RowIndex = 0
        end
        object grdwbnd_tvDAN4: TcxGridDBBandedColumn
          DataBinding.FieldName = 'DAN4'
          PropertiesClassName = 'TcxMemoProperties'
          HeaderAlignmentHorz = taCenter
          Position.BandIndex = 4
          Position.ColIndex = 0
          Position.RowIndex = 0
        end
        object grdwbnd_tvDAN5: TcxGridDBBandedColumn
          DataBinding.FieldName = 'DAN5'
          PropertiesClassName = 'TcxMemoProperties'
          HeaderAlignmentHorz = taCenter
          Position.BandIndex = 5
          Position.ColIndex = 0
          Position.RowIndex = 0
        end
        object grdwbnd_tvDAN6: TcxGridDBBandedColumn
          DataBinding.FieldName = 'DAN6'
          PropertiesClassName = 'TcxMemoProperties'
          HeaderAlignmentHorz = taCenter
          Position.BandIndex = 6
          Position.ColIndex = 0
          Position.RowIndex = 0
        end
        object grdwbnd_tvDAN7: TcxGridDBBandedColumn
          DataBinding.FieldName = 'DAN7'
          PropertiesClassName = 'TcxMemoProperties'
          HeaderAlignmentHorz = taCenter
          Position.BandIndex = 7
          Position.ColIndex = 0
          Position.RowIndex = 0
        end
        object grdwbnd_tvVIDNO: TcxGridDBBandedColumn
          DataBinding.FieldName = 'VIDNO'
          Visible = False
          Position.BandIndex = 0
          Position.ColIndex = 4
          Position.RowIndex = 0
        end
      end
      object grdnewLevel2: TcxGridLevel
        GridView = grdwbnd_tv
      end
    end
  end
  object pnlBottom: TPanel
    Left = 0
    Top = 586
    Width = 1194
    Height = 35
    Align = alBottom
    BevelOuter = bvNone
    TabOrder = 2
    ExplicitTop = 569
    ExplicitWidth = 964
    DesignSize = (
      1194
      35)
    object btnCancel: TcxButton
      Left = 1104
      Top = 4
      Width = 80
      Height = 24
      Anchors = [akRight, akBottom]
      Cancel = True
      Caption = 'Zapri'
      LookAndFeel.NativeStyle = True
      ModalResult = 2
      OptionsImage.Glyph.SourceDPI = 96
      OptionsImage.Glyph.Data = {
        89504E470D0A1A0A0000000D49484452000000100000001008060000001FF3FF
        610000001974455874536F6674776172650041646F626520496D616765526561
        647971C9653C00000023744558745469746C650043616E63656C3B53746F703B
        457869743B426172733B526962626F6E3B4C9696B20000009449444154785E95
        93410A834010047D5C2027F3093F104C6461C5CD37F312C5D3641AD27810BAF1
        5030CC587510B68B88EE3BDCFAA46236F0FB190E66CA7B12C9125EFE24F1771E
        584C9009234626230FE514F1F21B2E8E22A2650654A42999011951320322A265
        E0FFF6411301219B88935F49511129F3A622567611C8B3905DA462794FD693EC
        231B5C2C19795E78CE131CCC3FD2409CCC2C3656140000000049454E44AE4260
        82}
      TabOrder = 0
      OnClick = btnCancelClick
      ExplicitLeft = 874
    end
  end
  object sqlMrezniPlanCore: TFDQuery
    OnCalcFields = sqlMrezniPlanCoreCalcFields
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      
        ' SELECT 10 AS TIP, '#39'Prostor'#39' AS TIP_OPIS, MICE_VIR_ID AS ID, NAZ' +
        'IV, '#39' '#39' AS DAN1, '#39' '#39' AS DAN2, '#39' '#39' AS DAN3, '#39' '#39' AS DAN4, '#39' '#39' AS D' +
        'AN5, '#39' '#39' AS DAN6, '#39' '#39' AS DAN7, 0 AS VIDNO FROM ( '
      '    SELECT MV.MICE_VIR_ID, MV.NAZIV FROM MICE_VIR MV'
      
        '    INNER JOIN MICE_TIP MT ON MT.MICE_TIP_ID = MV.MICE_TIP_ID AN' +
        'D MT.TIP = 1'
      
        '    WHERE (((0 = :DESTINACIJA_ID) /*DOVOLJENE_DESTINACIJE_REPLAC' +
        'E*/ ) OR '
      
        '           (MV.STRM_ID IN (SELECT STR_MESTO_ID FROM STR_MESTO WH' +
        'ERE FIRMA IN (SELECT FIRMA FROM DESTINACIJE WHERE DESTINACIJA_ID' +
        ' = :DESTINACIJA_ID))))'
      '    ORDER BY MV.SORT'
      ') TBL_PROSTORI       '
      'UNION ALL'
      
        'SELECT 20 AS TIP, '#39'Lokacija'#39' AS TIP_OPIS, MICE_LOKACIJA_ID AS ID' +
        ', NAZIV, '#39' '#39' AS DAN1, '#39' '#39' AS DAN2, '#39' '#39' AS DAN3, '#39' '#39' AS DAN4, '#39' '#39 +
        ' AS DAN5, '#39' '#39' AS DAN6, '#39' '#39' AS DAN7, 0 AS VIDNO FROM (   '
      
        '    SELECT * FROM MICE_LOKACIJA ML WHERE COALESCE(ML.V_UPORABI,0' +
        ') = 1 AND ((0 = :DESTINACIJA_ID /*DOVOLJENE_LOKACIJE_REPLACE*/ )' +
        ' OR (ML.DESTINACIJA_ID = :DESTINACIJA_ID))'
      ') TBL_LOKACIJE'
      '')
    Left = 768
    Top = 152
    ParamData = <
      item
        Name = 'DESTINACIJA_ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object sqlMrezniPlanCoreTIP: TFloatField
      FieldName = 'TIP'
      Origin = 'TIP'
    end
    object sqlMrezniPlanCoreID: TFloatField
      FieldName = 'ID'
      Origin = 'ID'
    end
    object sqlMrezniPlanCoreNAZIV: TStringField
      FieldName = 'NAZIV'
      Origin = 'NAZIV'
      Size = 80
    end
    object sqlMrezniPlanCoreDAN1: TStringField
      FieldKind = fkCalculated
      FieldName = 'DAN1'
      Origin = 'DAN1'
      Size = 1000
      Calculated = True
    end
    object sqlMrezniPlanCoreDAN2: TStringField
      FieldKind = fkCalculated
      FieldName = 'DAN2'
      Origin = 'DAN2'
      Size = 1000
      Calculated = True
    end
    object sqlMrezniPlanCoreDAN3: TStringField
      FieldKind = fkCalculated
      FieldName = 'DAN3'
      Origin = 'DAN3'
      Size = 1000
      Calculated = True
    end
    object sqlMrezniPlanCoreDAN4: TStringField
      FieldKind = fkCalculated
      FieldName = 'DAN4'
      Origin = 'DAN4'
      Size = 1000
      Calculated = True
    end
    object sqlMrezniPlanCoreDAN5: TStringField
      FieldKind = fkCalculated
      FieldName = 'DAN5'
      Origin = 'DAN5'
      Size = 1000
      Calculated = True
    end
    object sqlMrezniPlanCoreDAN6: TStringField
      FieldKind = fkCalculated
      FieldName = 'DAN6'
      Origin = 'DAN6'
      Size = 1000
      Calculated = True
    end
    object sqlMrezniPlanCoreDAN7: TStringField
      FieldKind = fkCalculated
      FieldName = 'DAN7'
      Origin = 'DAN7'
      Size = 1000
      Calculated = True
    end
    object sqlMrezniPlanCoreVIDNO: TFloatField
      FieldName = 'VIDNO'
      Origin = 'VIDNO'
    end
    object sqlMrezniPlanCoreTIP_OPIS: TStringField
      FieldName = 'TIP_OPIS'
      Origin = 'TIP_OPIS'
      Size = 8
    end
  end
  object dsMrezniPlanCore: TDataSource
    DataSet = sqlMrezniPlanCore
    Left = 900
    Top = 148
  end
  object sqlMrezniPlanStoritve: TFDQuery
    CachedUpdates = True
    Connection = dmBazeRos.dbRecepcija
    UpdateOptions.KeyFields = 'MICE_VIR_ID'
    SQL.Strings = (
      '--STORITVE PROSTOROV'
      
        'SELECT PR.TIP, PR.ID, GL.MICEGL_AI, GL.NAZIV AS NAZIV_DOGODKA, M' +
        'V.NAZIV, MV.DATUM_URA_OD , MV.DATUM_URA_DO FROM MICE_VR MV '
      'INNER JOIN ('
      '    SELECT 10 AS TIP, MICE_VIR_ID AS ID, NAZIV FROM ('
      '        SELECT MV.MICE_VIR_ID, MV.NAZIV FROM MICE_VIR MV'
      
        '        INNER JOIN MICE_TIP MT ON MT.MICE_TIP_ID = MV.MICE_TIP_I' +
        'D AND MT.TIP = 1'
      
        '        WHERE (((0 = :DESTINACIJA_ID) /*DOVOLJENE_DESTINACIJE_RE' +
        'PLACE*/ ) OR '
      
        '               (MV.STRM_ID IN (SELECT STR_MESTO_ID FROM STR_MEST' +
        'O WHERE FIRMA IN (SELECT FIRMA FROM DESTINACIJE WHERE DESTINACIJ' +
        'A_ID = :DESTINACIJA_ID))))'
      '        ORDER BY MV.SORT)'
      '    ) PR ON PR.ID = MV.MICE_VIR_ID'
      'INNER JOIN MICE_GL GL ON GL.MICEGL_AI = MV.MICEGL_AI  '
      
        'WHERE (MV.DATUM_URA_DO >= :DATUM_OD AND MV.DATUM_URA_OD <= :DATU' +
        'M_DO) '
      'UNION ALL'
      '--POVEZANE STORITVE PROSTOROV'
      
        'SELECT PR.TIP, PR.ID, GL.MICEGL_AI, GL.NAZIV AS NAZIV_DOGODKA, M' +
        'V.NAZIV, MV.DATUM_URA_OD, MV.DATUM_URA_DO FROM MICE_VR MV '
      'INNER JOIN MICE_VR_POVEZANE MVP ON MVP.MICEVR_AI = MV.MICEVR_AI'
      'INNER JOIN ('
      '    SELECT 11 AS TIP, MICE_VIR_ID AS ID, NAZIV FROM ('
      '        SELECT MV.MICE_VIR_ID, MV.NAZIV FROM MICE_VIR MV'
      
        '        INNER JOIN MICE_TIP MT ON MT.MICE_TIP_ID = MV.MICE_TIP_I' +
        'D AND MT.TIP = 1'
      
        '        WHERE (((0 = :DESTINACIJA_ID) /*DOVOLJENE_DESTINACIJE_RE' +
        'PLACE*/ ) OR '
      
        '               (MV.STRM_ID IN (SELECT STR_MESTO_ID FROM STR_MEST' +
        'O WHERE FIRMA IN (SELECT FIRMA FROM DESTINACIJE WHERE DESTINACIJ' +
        'A_ID = :DESTINACIJA_ID))))'
      '        ORDER BY MV.SORT)'
      '    ) PR ON PR.ID = MVP.MICE_VIR_ID'
      'INNER JOIN MICE_GL GL ON GL.MICEGL_AI = MV.MICEGL_AI   '
      
        'WHERE (MV.DATUM_URA_DO >= :DATUM_OD AND MV.DATUM_URA_OD <= :DATU' +
        'M_DO) '
      'UNION ALL    '
      '--STORITVE LOKACIJ'
      
        'SELECT LO.TIP, LO.ID, GL.MICEGL_AI, GL.NAZIV AS NAZIV_DOGODKA, M' +
        'V.NAZIV, MV.DATUM_URA_OD , MV.DATUM_URA_DO FROM MICE_VR MV '
      'INNER JOIN ('
      
        '    SELECT 20 AS TIP, MICE_LOKACIJA_ID AS ID, NAZIV FROM (      ' +
        ' '
      
        '        SELECT * FROM MICE_LOKACIJA ML WHERE COALESCE(ML.V_UPORA' +
        'BI,0) = 1 AND ((0 = :DESTINACIJA_ID /*DOVOLJENE_LOKACIJE_REPLACE*/ ) ' +
        'OR (ML.DESTINACIJA_ID = :DESTINACIJA_ID))'
      '    )) LO ON LO.ID = MV.MICE_LOKACIJA_ID '
      'INNER JOIN MICE_GL GL ON GL.MICEGL_AI = MV.MICEGL_AI  '
      
        'WHERE (MV.DATUM_URA_DO >= :DATUM_OD AND MV.DATUM_URA_OD <= :DATU' +
        'M_DO)')
    Left = 624
    Top = 148
    ParamData = <
      item
        Name = 'DESTINACIJA_ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DATUM_OD'
        DataType = ftDate
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DATUM_DO'
        DataType = ftDate
        ParamType = ptInput
        Value = Null
      end>
  end
  object izvoz: TPopupMenu
    Left = 804
    Top = 17
    object Excel1: TMenuItem
      Caption = 'Excel'
      OnClick = Excel1Click
    end
    object CSV1: TMenuItem
      Caption = 'CSV'
      OnClick = CSV1Click
    end
    object HTML1: TMenuItem
      Caption = 'HTML'
      OnClick = HTML1Click
    end
  end
end
