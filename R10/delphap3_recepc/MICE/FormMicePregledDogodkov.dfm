object frmMicePregledDog: TfrmMicePregledDog
  Left = 0
  Top = 0
  Caption = 'Pregled dogodkov'
  ClientHeight = 605
  ClientWidth = 968
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Tahoma'
  Font.Style = []
  OnCreate = FormCreate
  OnShow = FormShow
  TextHeight = 16
  object pnlIskalnik: TPanel
    Left = 0
    Top = 0
    Width = 968
    Height = 69
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 0
    ExplicitWidth = 964
    DesignSize = (
      968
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
      Left = 878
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
  end
  object pnlData: TPanel
    Left = 0
    Top = 69
    Width = 968
    Height = 501
    Align = alClient
    BevelOuter = bvNone
    TabOrder = 1
    ExplicitWidth = 964
    ExplicitHeight = 500
    object grdnew: TcxGrid
      Left = 0
      Top = 0
      Width = 968
      Height = 501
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
        DataController.DataSource = dsPregledDogodkov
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
        OptionsView.NoDataToDisplayInfoText = '<Ni podatkov za prikaz - klkni za osve'#382'itev prikaza>'
        OptionsView.GroupByBox = False
        OptionsView.GroupFooters = gfVisibleWhenExpanded
        OptionsView.Indicator = True
        Preview.AutoHeight = False
        object grdwMICEGL_AI: TcxGridDBColumn
          Caption = #352't.dog.'
          DataBinding.FieldName = 'MICEGL_AI'
          Width = 60
        end
        object grdwNAZIV: TcxGridDBColumn
          Caption = 'Naziv dogodka'
          DataBinding.FieldName = 'NAZIV'
          Width = 381
        end
        object grdwPOGODBA_ID: TcxGridDBColumn
          Caption = #352't.pogodbe'
          DataBinding.FieldName = 'POGODBA_ID'
        end
        object grdwDATUM: TcxGridDBColumn
          Caption = 'Datum'
          DataBinding.FieldName = 'DATUM'
        end
        object grdwST_OSEB: TcxGridDBColumn
          Caption = #352't.udele'#382'encev'
          DataBinding.FieldName = 'ST_OSEB'
          Width = 97
        end
        object grdwNOCITVE: TcxGridDBColumn
          Caption = #352't.no'#269'itev'
          DataBinding.FieldName = 'NOCITVE'
        end
        object grdwSTATUS: TcxGridDBColumn
          Caption = 'Status'
          DataBinding.FieldName = 'STATUS'
        end
        object grdwVRED_PP: TcxGridDBColumn
          Caption = 'Vrednost PP'
          DataBinding.FieldName = 'VRED_PP'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.DisplayFormat = ',0.00;-,0.00'
          Width = 80
        end
        object grdwVREDNOST_IP_GASTRO: TcxGridDBColumn
          Caption = 'Vrednost IP Gastro'
          DataBinding.FieldName = 'VREDNOST_IP_GASTRO'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.DisplayFormat = ',0.00;-,0.00'
          Width = 112
        end
        object grdwVRED_IP_KONGS: TcxGridDBColumn
          Caption = 'Vrednost IP KS'
          DataBinding.FieldName = 'VRED_IP_KONGS'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.DisplayFormat = ',0.00;-,0.00'
          Width = 102
        end
        object grdwVRED_IP_OSTALO: TcxGridDBColumn
          Caption = 'Vrednost IP Ostalo'
          DataBinding.FieldName = 'VRED_IP_OSTALO'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.DisplayFormat = ',0.00;-,0.00'
          Width = 115
        end
        object grdwVRED_SKUPAJ_PPIP: TcxGridDBColumn
          Caption = 'Vrednost SKUPAJ'
          DataBinding.FieldName = 'VRED_SKUPAJ_PPIP'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.DisplayFormat = ',0.00;-,0.00'
          Width = 118
        end
        object grdwDVORANE: TcxGridDBColumn
          Caption = 'Dvorane'
          DataBinding.FieldName = 'DVORANE'
          Width = 300
        end
        object grdwSTORITVE: TcxGridDBColumn
          Caption = 'Storitve'
          DataBinding.FieldName = 'STORITVE'
          Width = 300
        end
        object grdwNOSILEC: TcxGridDBColumn
          Caption = 'Nosilec'
          DataBinding.FieldName = 'NOSILEC'
          Width = 150
        end
        object grdwPLACNIK_ID: TcxGridDBColumn
          DataBinding.FieldName = 'PLACNIK_ID'
          Visible = False
        end
        object grdwSTRM_ID: TcxGridDBColumn
          DataBinding.FieldName = 'STRM_ID'
          Visible = False
        end
      end
      object grdnl: TcxGridLevel
        GridView = grdw
      end
    end
  end
  object pnlBottom: TPanel
    Left = 0
    Top = 570
    Width = 968
    Height = 35
    Align = alBottom
    BevelOuter = bvNone
    TabOrder = 2
    ExplicitTop = 569
    ExplicitWidth = 964
    DesignSize = (
      968
      35)
    object btnCancel: TcxButton
      Left = 878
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
  object sqlPregledDogodkov: TFDQuery
    OnCalcFields = sqlPregledDogodkovCalcFields
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'SELECT MGL.MICEGL_AI, MGL.NAZIV, MGL.POGODBA_ID, MGL.PLACNIK_ID,'
      
        '    CASE WHEN (TRUNC(DATUM_URA_DO) - TRUNC(DATUM_URA_OD)) = 0 TH' +
        'EN TO_CHAR(DATUM_URA_DO, '#39'DD.MM.YYYY'#39') --ENODNEVNI DOGODEK - ZAP' +
        'I'#352'EMO SAMO DATUM'
      
        '    ELSE TO_CHAR(DATUM_URA_OD, '#39'DD.MM.YYYY'#39') || '#39' - '#39' || TO_CHAR' +
        '(DATUM_URA_DO, '#39'DD.MM.YYYY'#39') END AS DATUM,'
      '    MGL.ST_OSEB,'
      '    NOC.NOCITVE,'
      '    CASE MGL.STATUS'
      '        WHEN 1 THEN '#39'Ponudba'#39
      '        WHEN 2 THEN '#39'V teku'#39
      '        WHEN 3 THEN '#39'Potrjena'#39
      '        WHEN 4 THEN '#39'Stornirano'#39
      '    END AS STATUS,'
      '    0 AS VRED_PP,'
      '    COALESCE(GA.GASTRO_ZNESEK,0) AS VREDNOST_IP_GASTRO,'
      '    COALESCE(IP_KS_ZNESEK,0) AS VRED_IP_KONGS,'
      '    COALESCE(IP_OSTALO_ZNESEK,0) AS VRED_IP_OSTALO,'
      '    0 AS VRED_SKUPAJ_PPIP,'
      '    PR.DVORANE,'
      '    ST.STORITVE, '
      '    OS.NAZIV AS NOSILEC,'
      '    MGL.STRM_ID'
      'FROM MICE_GL MGL'
      'INNER JOIN OSEBJE OS ON OS.OSEBA_ID = MGL.OSEBA_ID'
      'LEFT JOIN (SELECT '
      '            MICEGL_AI,'
      
        '            LISTAGG(NAZIV, '#39', '#39') WITHIN GROUP (ORDER BY NAZIV) A' +
        'S DVORANE'
      '        FROM ('
      
        '            SELECT DISTINCT MICE_VR.MICEGL_AI, MICE_VR.NAZIV FRO' +
        'M MICE_VR'
      
        '            INNER JOIN MICE_TIP ON MICE_TIP.MICE_TIP_ID = MICE_V' +
        'R.MICE_TIP_ID'
      '            WHERE MICE_TIP.TIP = 1 '
      '        ) t'
      '        GROUP BY MICEGL_AI) PR ON PR.MICEGL_AI = MGL.MICEGL_AI'
      'LEFT JOIN (SELECT '
      '            MICEGL_AI,'
      
        '            LISTAGG(NAZIV, '#39', '#39') WITHIN GROUP (ORDER BY NAZIV) A' +
        'S STORITVE'
      '        FROM ('
      
        '            SELECT DISTINCT MICE_VR.MICEGL_AI, MICE_VR.NAZIV FRO' +
        'M MICE_VR'
      
        '            INNER JOIN MICE_TIP ON MICE_TIP.MICE_TIP_ID = MICE_V' +
        'R.MICE_TIP_ID'
      '            WHERE MICE_TIP.TIP <> 1 '
      '        ) t'
      '        GROUP BY MICEGL_AI) ST ON ST.MICEGL_AI = MGL.MICEGL_AI'
      
        'LEFT JOIN (SELECT MICEGL_AI, (SUM(COALESCE(ZNESEK,0)) - SUM(COAL' +
        'ESCE(POPUST_ZNESEK,0))) AS GASTRO_ZNESEK FROM MICE_VR'
      
        '            INNER JOIN MICE_TIP ON MICE_TIP.MICE_TIP_ID = MICE_V' +
        'R.MICE_TIP_ID'
      '            WHERE MICE_TIP.TIP = 2 '
      
        '            GROUP BY MICEGL_AI) GA ON GA.MICEGL_AI = MGL.MICEGL_' +
        'AI  '
      
        'LEFT JOIN (SELECT MICEGL_AI, (SUM(COALESCE(ZNESEK,0)) - SUM(COAL' +
        'ESCE(POPUST_ZNESEK,0))) AS IP_KS_ZNESEK FROM MICE_VR'
      
        '            INNER JOIN MICE_TIP ON MICE_TIP.MICE_TIP_ID = MICE_V' +
        'R.MICE_TIP_ID'
      '            /*IP_KS_TIPI_REPLACE*/ WHERE MICE_TIP.TIP IN (1, 3) '
      
        '            GROUP BY MICEGL_AI) IP_KS ON IP_KS.MICEGL_AI = MGL.M' +
        'ICEGL_AI  '
      
        'LEFT JOIN (SELECT MICEGL_AI, (SUM(COALESCE(ZNESEK,0)) - SUM(COAL' +
        'ESCE(POPUST_ZNESEK,0))) AS IP_OSTALO_ZNESEK FROM MICE_VR'
      
        '            INNER JOIN MICE_TIP ON MICE_TIP.MICE_TIP_ID = MICE_V' +
        'R.MICE_TIP_ID'
      
        '            /*IP_OSTALO_TIPI_REPLACE*/ WHERE MICE_TIP.TIP IN (4,' +
        '99) '
      
        '            GROUP BY MICEGL_AI) IP_OSTALO ON IP_OSTALO.MICEGL_AI' +
        ' = MGL.MICEGL_AI  '
      'LEFT JOIN ('
      
        '            --/*?MSSQL*/ SELECT RD.POGODBA_ID, COALESCE(RD.NAR_PARTNER_ID, REZ.NAR_PARTNER_ID) AS PARTNER_ID, SUM(DATEDIFF(' +
        'DAY, RD.DATUM_ZAC, RD.DATUM_KON) * RD.KOLIKO_OSEB) AS NOCITVE'
      
        '            /*?ORACLE*/ SELECT RD.POGODBA_ID, COALESCE(RD.NAR_PA' +
        'RTNER_ID, REZ.NAR_PARTNER_ID) AS PARTNER_ID, SUM((RD.DATUM_KON -' +
        ' RD.DATUM_ZAC) * RD.KOLIKO_OSEB) AS NOCITVE'
      '            FROM REZERV_DOLOCILA RD '
      
        '            INNER JOIN REZERVACIJA REZ ON REZ.REZERVACIJA_ID = R' +
        'D.REZERVACIJA_ID '
      
        '            WHERE COALESCE(RD.STATUS,'#39' '#39') <> '#39'S'#39' --AND RD.POGODB' +
        'A_ID = 1019 AND COALESCE(RD.NAR_PARTNER_ID, REZ.NAR_PARTNER_ID) ' +
        '= 1304565'
      
        '            GROUP BY RD.POGODBA_ID, COALESCE(RD.NAR_PARTNER_ID, ' +
        'REZ.NAR_PARTNER_ID)) NOC ON NOC.POGODBA_ID = MGL.POGODBA_ID AND ' +
        'NOC.PARTNER_ID = MGL.PLACNIK_ID'
      
        'WHERE (MGL.DATUM_URA_DO >= :DATUM_OD AND MGL.DATUM_URA_OD <= :DA' +
        'TUM_DO) '
      
        '  AND (((0 = :DESTINACIJA_ID) /*DOVOLJENE_DESTINACIJE_REPLACE*/ ' +
        ') OR '
      
        '       (MGL.STRM_ID IN (SELECT STR_MESTO_ID FROM STR_MESTO WHERE' +
        ' FIRMA IN (SELECT FIRMA FROM DESTINACIJE WHERE DESTINACIJA_ID = ' +
        ':DESTINACIJA_ID))))')
    Left = 776
    Top = 152
    ParamData = <
      item
        Name = 'DATUM_OD'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DATUM_DO'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DESTINACIJA_ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object sqlPregledDogodkovNAZIV: TStringField
      FieldName = 'NAZIV'
      Origin = 'NAZIV'
      Required = True
      Size = 80
    end
    object sqlPregledDogodkovPOGODBA_ID: TFloatField
      FieldName = 'POGODBA_ID'
      Origin = 'POGODBA_ID'
    end
    object sqlPregledDogodkovDATUM: TStringField
      FieldName = 'DATUM'
      Origin = 'DATUM'
      Size = 23
    end
    object sqlPregledDogodkovST_OSEB: TFloatField
      FieldName = 'ST_OSEB'
      Origin = 'ST_OSEB'
    end
    object sqlPregledDogodkovNOCITVE: TFloatField
      FieldName = 'NOCITVE'
      Origin = 'NOCITVE'
    end
    object sqlPregledDogodkovSTATUS: TStringField
      FieldName = 'STATUS'
      Origin = 'STATUS'
      Size = 10
    end
    object sqlPregledDogodkovVRED_PP: TFloatField
      FieldKind = fkCalculated
      FieldName = 'VRED_PP'
      Origin = 'VRED_PP'
      Calculated = True
    end
    object sqlPregledDogodkovVREDNOST_IP_GASTRO: TFloatField
      FieldName = 'VREDNOST_IP_GASTRO'
      Origin = 'VREDNOST_IP_GASTRO'
    end
    object sqlPregledDogodkovVRED_IP_KONGS: TFloatField
      FieldName = 'VRED_IP_KONGS'
      Origin = 'VRED_IP_KONGS'
    end
    object sqlPregledDogodkovVRED_IP_OSTALO: TFloatField
      FieldName = 'VRED_IP_OSTALO'
      Origin = 'VRED_IP_OSTALO'
    end
    object sqlPregledDogodkovVRED_SKUPAJ_PPIP: TFloatField
      FieldName = 'VRED_SKUPAJ_PPIP'
      Origin = 'VRED_SKUPAJ_PPIP'
    end
    object sqlPregledDogodkovDVORANE: TStringField
      FieldName = 'DVORANE'
      Origin = 'DVORANE'
      Size = 4000
    end
    object sqlPregledDogodkovSTORITVE: TStringField
      FieldName = 'STORITVE'
      Origin = 'STORITVE'
      Size = 4000
    end
    object sqlPregledDogodkovNOSILEC: TStringField
      FieldName = 'NOSILEC'
      Origin = 'NOSILEC'
      Required = True
      Size = 50
    end
    object sqlPregledDogodkovMICEGL_AI: TFloatField
      FieldName = 'MICEGL_AI'
      Origin = 'MICEGL_AI'
      Required = True
    end
    object sqlPregledDogodkovPLACNIK_ID: TFloatField
      FieldName = 'PLACNIK_ID'
      Origin = 'PLACNIK_ID'
    end
    object sqlPregledDogodkovSTRM_ID: TFloatField
      FieldName = 'STRM_ID'
      Origin = 'STRM_ID'
    end
  end
  object dsPregledDogodkov: TDataSource
    DataSet = sqlPregledDogodkov
    Left = 900
    Top = 148
  end
  object sqlRezervacije: TFDQuery
    CachedUpdates = True
    Connection = dmBazeRos.dbRecepcija
    UpdateOptions.KeyFields = 'MICE_VIR_ID'
    SQL.Strings = (
      'SELECT DISTINCT RD.POGODBA_ID, REZ.REZERVACIJA_ID'
      'FROM REZERV_DOLOCILA RD '
      
        'INNER JOIN REZERVACIJA REZ ON REZ.REZERVACIJA_ID = RD.REZERVACIJ' +
        'A_ID '
      
        'WHERE RD.POGODBA_ID = :POGODBA_ID AND COALESCE(RD.STATUS,'#39' '#39') <>' +
        ' '#39'S'#39' AND COALESCE(RD.NAR_PARTNER_ID, REZ.NAR_PARTNER_ID) = :PLAC' +
        'NIK_ID')
    Left = 680
    Top = 152
    ParamData = <
      item
        Name = 'POGODBA_ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PLACNIK_ID'
        DataType = ftInteger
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
