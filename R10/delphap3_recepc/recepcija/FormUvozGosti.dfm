object frmUvozGosti: TfrmUvozGosti
  Left = 0
  Top = 0
  Caption = 'Uvoz rezervacij'
  ClientHeight = 849
  ClientWidth = 1496
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poMainFormCenter
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  OnResize = FormResize
  OnShow = FormShow
  DesignSize = (
    1496
    849)
  TextHeight = 15
  object Label1: TLabel
    Left = 8
    Top = 8
    Width = 148
    Height = 15
    Caption = 'Izberi Excel datoteko z gosti:'
  end
  object Label3: TLabel
    Left = 515
    Top = 655
    Width = 62
    Height = 15
    Anchors = [akLeft]
    Caption = 'Lista napak:'
  end
  object grd_seriali: TcxGrid
    Left = 515
    Top = 207
    Width = 966
    Height = 442
    Anchors = [akLeft, akTop, akRight, akBottom]
    TabOrder = 0
    LookAndFeel.NativeStyle = False
    LookAndFeel.ScrollbarMode = sbmClassic
    ExplicitWidth = 962
    ExplicitHeight = 441
    object grd_seriali_tv: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      FilterBox.CustomizeDialog = False
      ScrollbarAnnotations.CustomAnnotations = <>
      DataController.DataSource = dsUvoz
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      FilterRow.InfoText = 'Vnesite kriterije iskanja'
      FilterRow.Visible = True
      FilterRow.ApplyChanges = fracImmediately
      OptionsBehavior.CellHints = True
      OptionsData.Deleting = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsView.NoDataToDisplayInfoText = '<Ni podatkov za prikaz>'
      OptionsView.GroupByBox = False
      object grd_seriali_tvColumn1: TcxGridDBColumn
      end
    end
    object grd_seriali_lvl: TcxGridLevel
      GridView = grd_seriali_tv
    end
  end
  object filename: TcxButtonEdit
    Left = 166
    Top = 5
    Properties.Buttons = <
      item
        Default = True
        Kind = bkEllipsis
      end>
    Properties.OnButtonClick = filenamePropertiesButtonClick
    Style.LookAndFeel.Kind = lfOffice11
    Style.LookAndFeel.SkinName = 'Office2010Blue'
    StyleDisabled.LookAndFeel.Kind = lfOffice11
    StyleDisabled.LookAndFeel.SkinName = 'Office2010Blue'
    StyleFocused.Color = clWindow
    StyleFocused.LookAndFeel.Kind = lfOffice11
    StyleFocused.LookAndFeel.SkinName = 'Office2010Blue'
    StyleHot.LookAndFeel.Kind = lfOffice11
    StyleHot.LookAndFeel.SkinName = 'Office2010Blue'
    TabOrder = 1
    Width = 617
  end
  object btnFileImport: TButton
    Left = 1207
    Top = 3
    Width = 113
    Height = 25
    Caption = 'Uvozi datoteko'
    ImageMargins.Left = 5
    Images = frmStylesRcp.IkoneRcp
    TabOrder = 2
    Visible = False
    OnClick = btnFileImportClick
  end
  object grid: TdxSpreadSheet
    Left = 8
    Top = 34
    Width = 1473
    Height = 160
    Anchors = [akLeft, akTop, akRight]
    LookAndFeel.ScrollMode = scmClassic
    ExplicitWidth = 1469
    Data = {
      EC02000044585353763242461000000042465320000000000000000001000101
      010100000000000001004246532000000000424653200200000001000000200B
      00000007000000430061006C0069006200720069000000000000002000000020
      0000000020000000000020000000000020000000000020000007000000470045
      004E004500520041004C0000000000000200000000000000000101000000200B
      00000007000000430061006C0069006200720069000000000000002000000020
      0000000020000000000020000000000020000000000020000007000000470045
      004E004500520041004C00000000000002000000000000000001424653200100
      0000424653201700000054006400780053007000720065006100640053006800
      6500650074005400610062006C00650056006900650077000600000053006800
      650065007400310001FFFFFFFFFFFFFFFF640000000200000002000000020000
      0055000000140000000200000002000000000200000002000000000000010000
      0000000101000042465320550000000000000042465320000000004246532014
      0000000000000042465320000000000000000000000000010000000000000000
      0000000000000000000000424653200000000002020000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000064000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000200020200020000000000000000000000000000000000020000000000
      0000000000000000000000000000000000000000000000000000000000000202
      00000000000000004246532000000000000000000300000072006F0073000000
      0000000000000300000072006F0073000000000000000000918F8D69EFEDE540
      DF6C9A69EFEDE5400000000000000000}
  end
  object grd_stolpci: TcxGrid
    Left = 8
    Top = 231
    Width = 501
    Height = 577
    Anchors = [akLeft, akTop, akBottom]
    TabOrder = 4
    LookAndFeel.NativeStyle = False
    LookAndFeel.ScrollbarMode = sbmClassic
    ExplicitHeight = 576
    object grd_stolpci_tv: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      FilterBox.CustomizeDialog = False
      ScrollbarAnnotations.CustomAnnotations = <>
      OnEditValueChanged = grd_stolpci_tvEditValueChanged
      DataController.DataSource = dsPolja
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      FilterRow.InfoText = 'Vnesite kriterije iskanja'
      FilterRow.Visible = True
      FilterRow.ApplyChanges = fracImmediately
      OptionsBehavior.CellHints = True
      OptionsData.Deleting = False
      OptionsData.Inserting = False
      OptionsView.NoDataToDisplayInfoText = '<Ni podatkov za prikaz>'
      OptionsView.GroupByBox = False
      object grd_stolpci_tvRecId: TcxGridDBColumn
        DataBinding.FieldName = 'RecId'
        Visible = False
      end
      object grd_stolpci_tvOBVEZNO: TcxGridDBColumn
        Caption = 'Obvezno'
        DataBinding.FieldName = 'OBVEZNO'
        PropertiesClassName = 'TcxCheckBoxProperties'
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 59
      end
      object grd_stolpci_tvPOLJE: TcxGridDBColumn
        Caption = 'Podatek za uvoz'
        DataBinding.FieldName = 'POLJE'
        PropertiesClassName = 'TcxLabelProperties'
        Options.Editing = False
      end
      object grd_stolpci_tvXLS_STOLPEC: TcxGridDBColumn
        Caption = 'Excel solpec'
        DataBinding.FieldName = 'XLS_STOLPEC_ST'
        PropertiesClassName = 'TcxImageComboBoxProperties'
        Properties.Alignment.Horz = taLeftJustify
        Properties.DropDownRows = 20
        Properties.ImmediatePost = True
        Properties.Items = <>
        RepositoryItem = editReposCmbExcelPolja
        FooterAlignmentHorz = taLeftJustify
        Options.ShowEditButtons = isebAlways
        Width = 199
      end
      object grd_stolpci_tvXLS_STOLPEC_NAZIV: TcxGridDBColumn
        DataBinding.FieldName = 'XLS_STOLPEC_NAZIV'
        Visible = False
        Options.Editing = False
      end
    end
    object grd_stolpci_lvl: TcxGridLevel
      GridView = grd_stolpci_tv
    end
  end
  object chkPrvaJeNaslovna: TcxCheckBox
    Left = 159
    Top = 206
    Caption = 'Prva vrstica je naslovna'
    Properties.OnEditValueChanged = chkPrvaJeNaslovnaPropertiesEditValueChanged
    State = cbsChecked
    Style.TransparentBorder = False
    TabOrder = 5
  end
  object lvErrors: TListView
    Left = 515
    Top = 676
    Width = 831
    Height = 169
    Anchors = [akLeft, akRight, akBottom]
    Columns = <
      item
        AutoSize = True
        Caption = 'Celica'
      end
      item
        AutoSize = True
        Caption = 'Opis  napake'
      end>
    HotTrack = True
    Items.ItemData = {
      05580000000100000000000000FFFFFFFFFFFFFFFF02000000FFFFFFFF000000
      000C54006F0020006A00650020006E006100700061006B006100034100310030
      00C039F529096300760062006300760062006300760062004080FB52FFFFFFFF}
    ReadOnly = True
    TabOrder = 6
    ViewStyle = vsReport
    OnCustomDrawItem = lvErrorsCustomDrawItem
    OnCustomDrawSubItem = lvErrorsCustomDrawSubItem
    OnDblClick = lvErrorsDblClick
    ExplicitTop = 675
    ExplicitWidth = 843
  end
  object btClose: TcxButton
    Left = 1380
    Top = 814
    Width = 101
    Height = 30
    Anchors = [akRight, akBottom]
    Caption = 'Zapri'
    ModalResult = 8
    OptionsImage.ImageIndex = 4
    OptionsImage.Images = frmStylesRcp.IkoneRcp
    TabOrder = 7
    ExplicitLeft = 1376
    ExplicitTop = 813
  end
  object btnUvozPodatkov: TcxButton
    Left = 320
    Top = 814
    Width = 189
    Height = 30
    Anchors = [akLeft, akBottom]
    Caption = 'Uvoz podatkov iz Excela >>'
    OptionsImage.ImageIndex = 153
    OptionsImage.Images = frmStylesRcp.IkoneRcp
    OptionsImage.Margin = 4
    TabOrder = 8
    OnClick = btnUvozPodatkovClick
    ExplicitTop = 813
  end
  object btnPoveziPodatke: TcxButton
    Left = 8
    Top = 200
    Width = 145
    Height = 25
    Caption = 'Pove'#382'i podatke >>'
    OptionsImage.ImageIndex = 302
    OptionsImage.Images = frmStylesRcp.IkoneRcp
    OptionsImage.Margin = 3
    TabOrder = 9
    OnClick = btnPoveziPodatkeClick
  end
  object btUvozGostov: TcxButton
    Left = 1352
    Top = 676
    Width = 129
    Height = 32
    Anchors = [akRight, akBottom]
    Caption = 'Uvoz gostov'
    OptionsImage.ImageIndex = 262
    OptionsImage.Images = frmStylesRcp.IkoneRcp
    OptionsImage.Spacing = 3
    TabOrder = 10
    OnClick = btUvozGostovClick
    ExplicitLeft = 1348
    ExplicitTop = 675
  end
  object btOsvezi: TButton
    Left = 789
    Top = 3
    Width = 75
    Height = 25
    Caption = 'Osve'#382'i'
    ImageIndex = 22
    ImageMargins.Left = 5
    Images = frmStylesRcp.IkoneRcp
    TabOrder = 11
    OnClick = btOsveziClick
  end
  object chkOnlyErrors: TcxCheckBox
    Left = 616
    Top = 655
    Anchors = [akLeft]
    Caption = 'Prika'#382'i samo napake'
    Properties.OnEditValueChanged = chkOnlyErrorsPropertiesEditValueChanged
    Style.TransparentBorder = False
    TabOrder = 12
    ExplicitTop = 654
  end
  object cxGridViewRepository1: TcxGridViewRepository
    Left = 72
    Top = 528
  end
  object dsUvoz: TDataSource
    DataSet = memUvoz
    Left = 705
    Top = 254
  end
  object openFile: TOpenDialog
    DefaultExt = 'xlsx'
    Filter = 'EXCEL|*.xlsx|VSE|*.*'
    FilterIndex = 0
    Options = [ofHideReadOnly, ofPathMustExist, ofFileMustExist, ofNoTestFileCreate, ofEnableSizing]
    OnCanClose = openFileCanClose
    Left = 1097
    Top = 6
  end
  object memPolja: TdxMemData
    Indexes = <>
    SortOptions = []
    Left = 40
    Top = 312
    object memPoljaOBVEZNO: TBooleanField
      FieldName = 'OBVEZNO'
    end
    object memPoljaXLS_STOLPEC: TStringField
      FieldName = 'XLS_STOLPEC'
    end
    object memPoljaXLS_STOLPEC_NAZIV: TStringField
      DisplayWidth = 30
      FieldName = 'XLS_STOLPEC_NAZIV'
      Size = 100
    end
    object memPoljaPOLJE: TStringField
      DisplayWidth = 30
      FieldName = 'POLJE'
      Size = 100
    end
    object memPoljaXLS_STOLPEC_ST: TIntegerField
      FieldName = 'XLS_STOLPEC_ST'
    end
  end
  object dsPolja: TDataSource
    DataSet = memPolja
    Left = 120
    Top = 312
  end
  object editRepos: TcxEditRepository
    Left = 448
    Top = 328
    PixelsPerInch = 96
    object editReposCmbPolja: TcxEditRepositoryComboBoxItem
      Properties.Items.Strings = (
        'a'
        'b'
        'c')
    end
    object editReposCmbExcelPolja: TcxEditRepositoryImageComboBoxItem
      Properties.Alignment.Horz = taLeftJustify
      Properties.DropDownRows = 20
      Properties.ImmediatePost = True
      Properties.Items = <
        item
          Description = 'Stolpec 1'
          ImageIndex = 0
          Value = '1'
        end>
    end
  end
  object memUvoz: TdxMemData
    Indexes = <
      item
        FieldName = 'VRSTICA'
        SortOptions = []
      end>
    SortOptions = []
    SortedFields = 'VRSTICA:A'
    Left = 608
    Top = 256
    object memUvozVRSTICA: TIntegerField
      FieldName = 'VRSTICA'
    end
    object memUvozIME: TStringField
      FieldName = 'IME'
    end
    object memUvozPRIIMEK: TStringField
      FieldName = 'PRIIMEK'
    end
    object memUvozOBRAT_ID: TIntegerField
      DisplayLabel = 'Obrat ID'
      FieldName = 'OBRAT_ID'
    end
    object memUvozTIP_PROSTOR_ID: TIntegerField
      DisplayLabel = 'Tip prostor ID'
      FieldName = 'TIP_PROSTOR_ID'
    end
    object memUvozBIVA_OD: TDateField
      DisplayLabel = 'Biva od'
      FieldName = 'BIVA_OD'
    end
    object memUvozBIVA_DO: TDateField
      DisplayLabel = 'Biva do'
      FieldName = 'BIVA_DO'
    end
    object memUvozDRZAVA_ID: TIntegerField
      DisplayLabel = 'Dr'#382'ava ID'
      FieldName = 'DRZAVA_ID'
    end
    object memUvozPLACNIK_ID: TIntegerField
      FieldName = 'PLACNIK_ID'
    end
    object memUvozPLACNIK_NAZIV: TStringField
      FieldName = 'PLACNIK_NAZIV'
    end
    object memUvozDAT_ROJSTVA: TDateField
      FieldName = 'DAT_ROJSTVA'
    end
    object memUvozSPOL: TStringField
      FieldName = 'SPOL'
    end
    object memUvozTIP_OS_DOK: TStringField
      FieldName = 'TIP_OS_DOK'
    end
    object memUvozID_OS_DOK: TStringField
      FieldName = 'ID_OS_DOK'
    end
    object memUvozEMAIL: TStringField
      FieldName = 'EMAIL'
    end
    object memUvozTELEFON: TStringField
      FieldName = 'TELEFON'
    end
    object memUvozULICA: TStringField
      FieldName = 'ULICA'
    end
    object memUvozPOSTA_ID: TStringField
      FieldName = 'POSTA_ID'
    end
    object memUvozKRAJ: TStringField
      FieldName = 'KRAJ'
    end
  end
  object cds_import: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 928
    Top = 8
  end
  object sqlWork: TFDQuery
    ConnectionName = 'DBRECEPC'
    Left = 1144
    Top = 232
  end
  object sqlOsnovnaStoritev: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT '
      '    CENIK.OBRAT_ID,'
      '    CENIK.CENIK_AI,'
      '    CENIK.POGODBA_ID,'
      '    COALESCE(POGODBA.POG_PARTNER_ID, 0) AS PARTNER_ID,'
      '    STORITEV.VRSTA_STORITVE,'
      '    STORITEV.STORITEV_ID,'
      '    STORITEV.NAZIV AS NAZIV_STORITVE,'
      '    TIP_PROSTOR.TIP_PROSTOR_ID,'
      '    TIP_PROSTOR.NAZIV AS NAZIV_TIP_PROSTORA,'
      '    CENIK.CENIK_AI AS CENIK_AI,'
      '    CENIK.DAT_VELJ_OD AS VELJA_OD, '
      '    MAX(CENIK.DAT_VELJ_DO) AS VELJA_DO,'
      '    COALESCE(CENIK_SEST.KOLICINA, 1) AS KOL_PAKET,'
      
        '    AVG(coalesce(CD.CENA_IZHODNA,case when (mod(to_char(DAN.DATU' +
        'M, '#39'J'#39'), 7) + 1 in (5,6)) OR (PRAZ.DATUM is not null)'
      
        '                                 then case when CENIK_VR.CENA2=0' +
        ' then CENIK_VR.CENA else CENIK_VR.CENA2 end / coalesce(CENIK_SES' +
        'T.KOLICINA,1)'
      
        '                                 else CENIK_VR.CENA / coalesce(C' +
        'ENIK_SEST.KOLICINA,1)'
      '                                 end)) as CENA,'
      
        '    AVG(coalesce(CD.CENA_IZHODNA,case when (mod(to_char(DAN.DATU' +
        'M, '#39'J'#39'), 7) + 1 in (5,6)) OR (PRAZ.DATUM is not null)'
      
        '                                 then case when CENIK_VR.CENA2=0' +
        ' then CENIK_VR.CENA else CENIK_VR.CENA2 end'
      '                                 else CENIK_VR.CENA'
      '                                 end)) as CENA_IZ_CENIKA,'
      '    COALESCE(STORITEV.CENA_NA_SOBO, 0) AS CENA_NA_SOBO,'
      '    COALESCE(STORITEV.ODBITEK_DAN, 0) AS ODBITEK_DAN,'
      '    COALESCE(STORITEV.OBLIKA_PAKETA, 0) AS OBLIKA_PAKETA,'
      '    TIP_PROSTOR.KATEGORIJA_ID,'
      '    COALESCE(TIP_PROSTOR.SKUPINA_ID, 0) AS SKUPINA_ID,'
      '    COALESCE(TIP_PROSTOR.LEGA_ID, 0) AS LEGA_ID,'
      '    COALESCE(S.SERVICE,'#39'--'#39') AS SERVICE,'
      '    COALESCE(S.OBROKI,'#39'000'#39') AS OBROKI,'
      '    0.0 as PROSTIH,'
      '    COALESCE(STORITEV.CENA_SU, 1) AS MIN_OSEB,'
      '    CASE'
      '      WHEN COALESCE(STORITEV.CENA_SU, 1) = 1 THEN 1'
      '      ELSE TIP_PROSTOR.ST_LEZISC + TIP_PROSTOR.ST_POM_LEZISC'
      '    END AS MAX_OSEB '
      '  FROM '
      '    ('
      '        SELECT '
      '          :DatumOd + I AS DATUM'
      '        FROM ENUM '
      '        WHERE I < :StNocitev'
      '    ) DAN '
      '    INNER JOIN (('
      
        '                SELECT CENIK.CENIK_ID, CENIK.POGODBA_ID, CENIK.O' +
        'BRAT_ID, CENIK.DAT_VELJ_OD, CENIK.VRSTA_STORITVE, CENIK.STORITEV' +
        '_ID, CENIK.NAZIV,'
      
        '                       CTERM.DAT_VELJ_DO, CENIK.CENIK_AI, CENIK.' +
        'TT_VKLJUCENA, CENIK.WEB, CENIK.M_ACCESS '
      '                FROM CENIK'
      #9#9#9#9'LEFT JOIN'
      '                ('
      #9#9#9#9#9'SELECT  PRVA.POGODBA_ID, PRVA.OBRAT_ID,'
      #9#9#9#9#9#9#9'PRVA.DAT_VELJ_OD AS DAT_VELJ_OD,'
      
        #9#9#9#9#9#9#9'MIN(COALESCE(DRUGA.DAT_VELJ_OD-1,:DatumOd + :StNocitev - ' +
        '1)) as DAT_VELJ_DO'
      #9#9#9#9#9'FROM'
      #9#9#9#9#9'('
      
        #9#9#9#9#9'SELECT POGODBA_ID,OBRAT_ID,MAX(DAT_VELJ_OD) AS DAT_VELJ_OD ' +
        'FROM CENIK'
      #9#9#9#9#9'WHERE DAT_VELJ_OD <= :DatumOd'
      #9#9#9#9#9'  AND VRSTA_STORITVE = 3'
      #9#9#9#9#9'  --AND POGODBA_ID IN (999999,999998)'
      #9#9#9#9#9'  --AND POGODBA_ID > :MEJNI_CENIK_ID'
      #9#9#9#9#9'  AND POGODBA_ID = :POGODBA_ID'
      #9#9#9#9#9'  AND OBRAT_ID = :OBRAT_ID'
      #9#9#9#9#9'GROUP BY POGODBA_ID,OBRAT_ID'
      #9#9#9#9#9'UNION'
      #9#9#9#9#9'SELECT DISTINCT POGODBA_ID,OBRAT_ID,DAT_VELJ_OD FROM CENIK'
      
        #9#9#9#9#9'WHERE DAT_VELJ_OD BETWEEN :DatumOd + 1 AND :DatumOd + :StNo' +
        'citev - 1'
      #9#9#9#9#9'  AND VRSTA_STORITVE = 3'
      #9#9#9#9#9'  --AND POGODBA_ID IN (999999,999998)'
      #9#9#9#9#9'  --AND POGODBA_ID > :MEJNI_CENIK_ID'
      #9#9#9#9#9'  AND POGODBA_ID = :POGODBA_ID'
      #9#9#9#9#9'  AND OBRAT_ID = :OBRAT_ID'
      #9#9#9#9#9') PRVA'
      #9#9#9#9#9'LEFT OUTER JOIN'
      #9#9#9#9#9'('
      #9#9#9#9#9'SELECT DISTINCT POGODBA_ID,OBRAT_ID,DAT_VELJ_OD FROM CENIK '
      
        #9#9#9#9#9'WHERE DAT_VELJ_OD BETWEEN :DatumOd + 1 AND :DatumOd + :StNo' +
        'citev - 1 '
      #9#9#9#9#9'  AND VRSTA_STORITVE = 3 '
      #9#9#9#9#9'  --AND POGODBA_ID IN (999999,999998) '
      #9#9#9#9#9'  --AND POGODBA_ID > :MEJNI_CENIK_ID'
      #9#9#9#9#9'  AND POGODBA_ID = :POGODBA_ID'
      #9#9#9#9#9'  AND OBRAT_ID = :OBRAT_ID'
      #9#9#9#9#9') DRUGA ON  PRVA.DAT_VELJ_OD < DRUGA.DAT_VELJ_OD'
      #9#9#9#9#9#9#9'AND PRVA.POGODBA_ID = DRUGA.POGODBA_ID  '
      #9#9#9#9#9#9#9'AND PRVA.OBRAT_ID = DRUGA.OBRAT_ID'
      #9#9#9#9#9'GROUP BY PRVA.POGODBA_ID, PRVA.OBRAT_ID, PRVA.DAT_VELJ_OD'
      '                ) CTERM ON CENIK.POGODBA_ID = CTERM.POGODBA_ID'
      '                        AND CENIK.OBRAT_ID = CTERM.OBRAT_ID'
      
        '                        AND CENIK.DAT_VELJ_OD = CTERM.DAT_VELJ_O' +
        'D'
      
        '                WHERE CENIK.VRSTA_STORITVE = 3                  ' +
        '                          '
      '                  --AND CENIK.POGODBA_ID IN (999999,999998)'
      '                  --AND CENIK.POGODBA_ID > :MEJNI_CENIK_ID'
      '                  AND CENIK.POGODBA_ID = :POGODBA_ID'
      '                  AND CENIK.OBRAT_ID = :OBRAT_ID'
      '                )'
      '                UNION'
      
        '                SELECT CENIK.CENIK_ID, CENIK.POGODBA_ID, CENIK.O' +
        'BRAT_ID, CENIK.DAT_VELJ_OD, CENIK.VRSTA_STORITVE, CENIK.STORITEV' +
        '_ID, CENIK.NAZIV,'
      
        '                       CENIK.DAT_VELJ_DO, CENIK.CENIK_AI, CENIK.' +
        'TT_VKLJUCENA, CENIK.WEB, CENIK.M_ACCESS '
      '                FROM CENIK'
      
        '                WHERE CENIK.VRSTA_STORITVE = 3                  ' +
        '                          '
      '                  --AND CENIK.POGODBA_ID NOT IN (999999,999998)'
      '                  --AND CENIK.POGODBA_ID > :MEJNI_CENIK_ID'
      '                  AND CENIK.POGODBA_ID = :POGODBA_ID'
      '                  AND CENIK.OBRAT_ID = :OBRAT_ID'
      '                ) CENIK'
      '           ON CENIK.DAT_VELJ_OD <= DAN.DATUM '
      
        '          AND CENIK.DAT_VELJ_DO >= DAN.DATUM                    ' +
        '   '
      '    INNER JOIN CENIK_VR '
      '      ON CENIK_VR.SES_CENIK_AI = CENIK.CENIK_AI'
      '        AND CENIK_VR.VALUTA_ID = 978'
      '    INNER JOIN CENIK_SEST '
      '      ON CENIK_SEST.CENIK_AI = CENIK.CENIK_AI'
      
        '        AND CENIK_SEST.VRSTA_STORITVE = 1                       ' +
        '               '
      '    INNER JOIN STORITEV '
      '      ON STORITEV.STORITEV_ID = CENIK.STORITEV_ID '
      
        '        AND STORITEV.VRSTA_STORITVE = CENIK.VRSTA_STORITVE      ' +
        '               '
      '    LEFT OUTER JOIN STR_MESTO'
      '      ON STR_MESTO.STR_MESTO_ID = CENIK.OBRAT_ID'
      '    LEFT OUTER JOIN POGODBA'
      '      ON POGODBA.POGODBA_ID = CENIK.POGODBA_ID'
      '    LEFT OUTER JOIN'
      '      ('
      '      SELECT'
      '        CASE O.ZAJTRK + O.KOSILO + O.VECERJA'
      '          WHEN 3 THEN '#39'FB'#39
      '          WHEN 2 THEN '#39'HB'#39
      '          WHEN 1 THEN '#39'BB'#39
      '          WHEN 0 THEN '#39'RE'#39
      '          ELSE NULL '
      '        END AS SERVICE,'
      '        O.ZAJTRK || O.KOSILO || O.VECERJA AS OBROKI,'
      '        O.CENIK_AI'
      '      FROM '
      '        ( '
      '        SELECT '
      
        '          SUM(CASE STORITEV.TIP_OBROK WHEN '#39'Z'#39' THEN 1 ELSE 0 END' +
        ') AS ZAJTRK,'
      
        '          SUM(CASE STORITEV.TIP_OBROK WHEN '#39'K'#39' THEN 1 ELSE 0 END' +
        ') AS KOSILO,'
      
        '          SUM(CASE STORITEV.TIP_OBROK WHEN '#39'V'#39' THEN 1 ELSE 0 END' +
        ') AS VECERJA,'
      '          C.CENIK_AI'
      '        FROM'
      '          CENIK C'
      '          INNER JOIN CENIK_SEST CS'
      '            ON CS.CENIK_AI = C.CENIK_AI'
      '              AND CS.VRSTA_STORITVE = 2'
      '          INNER JOIN STORITEV'
      '            ON STORITEV.STORITEV_ID = CS.STORITEV_ID'
      '              AND STORITEV.VRSTA_STORITVE = CS.VRSTA_STORITVE'
      '        GROUP BY C.CENIK_AI '
      '        ) O                '
      '      ) S'
      '      ON S.CENIK_AI = CENIK.CENIK_AI'
      
        '    INNER JOIN STORITEV_TIP_PROSTOR STP ON STP.OBRAT_ID = CENIK.' +
        'OBRAT_ID'
      
        '                                       and STP.VRSTA_STORITVE = ' +
        'CENIK.VRSTA_STORITVE'
      
        '                                       and STP.STORITEV_ID = CEN' +
        'IK.STORITEV_ID'
      
        '    INNER JOIN TIP_PROSTOR ON TIP_PROSTOR.TIP_PROSTOR_ID = STP.T' +
        'IP_PROSTOR_ID'
      '                          AND TIP_PROSTOR.VRSTA_PROSTORA = 0'
      
        '                          --AND TIP_PROSTOR.SKUPINA_ID IN (:SKUP' +
        'INA_ID_replace)'
      
        '    LEFT OUTER JOIN CENIK_DNEVNI CD on CD.CENIK_ID = CENIK.CENIK' +
        '_ID'
      
        '                                    and CD.VRSTA_STORITVE = CENI' +
        'K.VRSTA_STORITVE'
      
        '                                    and CD.STORITEV_ID = CENIK.S' +
        'TORITEV_ID'
      
        '                                    and CD.VALUTA_ID = CENIK_VR.' +
        'VALUTA_ID'
      '                                    and CD.DATUM = DAN.DATUM'
      
        '                                    and (CD.TIP_PROSTOR_ID=TIP_P' +
        'ROSTOR.TIP_PROSTOR_ID or CD.TIP_PROSTOR_ID=0)'
      '    LEFT OUTER JOIN PRAZNIKI PRAZ on PRAZ.DATUM = DAN.DATUM'
      
        '                                  and coalesce(PRAZ.OBRACUN_ODBI' +
        'TKA,0) = 1'
      
        '                                  and (PRAZ.OBRAT_ID = CENIK.OBR' +
        'AT_ID OR PRAZ.OBRAT_ID is null)'
      '  WHERE CENIK_SEST.KOLICINA BETWEEN 1 AND :StNocitev'
      
        '    --AND (COALESCE(S.SERVICE,'#39'--'#39') IN (POSTREZBA_replace) OR '#39'-' +
        '1'#39' IN (POSTREZBA_replace)) --ni v uporabi '
      '    AND COALESCE(S.SERVICE,'#39'--'#39') = POSTREZBA_replace '
      '    AND TIP_PROSTOR.TIP_PROSTOR_ID = :TIP_PROSTOR_ID'
      '  GROUP BY'
      '    CENIK.OBRAT_ID,'
      '    CENIK.CENIK_AI,'
      '    STR_MESTO.FIRMA,'
      '    CENIK.POGODBA_ID,'
      '    CENIK.DAT_VELJ_OD,'
      '    COALESCE(POGODBA.POG_PARTNER_ID, 0),'
      '    STORITEV.VRSTA_STORITVE,'
      '    STORITEV.STORITEV_ID,'
      '    STORITEV.NAZIV,'
      '    CENIK_SEST.KOLICINA,'
      '    STORITEV.CENA_NA_SOBO,'
      '    STORITEV.ODBITEK_DAN,'
      '    STORITEV.OBLIKA_PAKETA,'
      '    TIP_PROSTOR.STORITEV_ID_DPL,'
      '    TIP_PROSTOR.TIP_PROSTOR_ID,'
      '    TIP_PROSTOR.NAZIV,'
      '    CENIK.CENIK_AI, '
      '    TIP_PROSTOR.KATEGORIJA_ID,'
      '    TIP_PROSTOR.SKUPINA_ID,'
      '    TIP_PROSTOR.LEGA_ID,'
      '    COALESCE(S.SERVICE,'#39'--'#39'),'
      '    COALESCE(S.OBROKI,'#39'000'#39'),'
      '    STORITEV.CENA_SU,'
      '    TIP_PROSTOR.ST_LEZISC,'
      '    TIP_PROSTOR.ST_POM_LEZISC')
    Left = 1240
    Top = 232
    ParamData = <
      item
        Name = 'DATUMOD'
        DataType = ftDate
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'STNOCITEV'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'POGODBA_ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'OBRAT_ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'TIP_PROSTOR_ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object sqlPogodba: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT * FROM POGODBA WHERE POGODBA_ID = :POGODBA_ID '
      '')
    Left = 712
    Top = 536
    ParamData = <
      item
        Name = 'POGODBA_ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object sqlPartner: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT * FROM PARTNER WHERE PARTNER_ID = :PARTNER_ID '
      '')
    Left = 712
    Top = 592
    ParamData = <
      item
        Name = 'PARTNER_ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object LocalDatasets: TFDLocalSQL
    Connection = ConnLocal
    DataSets = <
      item
        DataSet = memUvoz
      end>
    Left = 612
    Top = 318
  end
  object sqlLocUvozRezervacije: TFDQuery
    LocalSQL = LocalDatasets
    Connection = ConnLocal
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    SQL.Strings = (
      'SELECT DISTINCT * FROM memUvoz ORDER BY REZERVACIJA_ID')
    Left = 764
    Top = 414
  end
  object sqlLocUvozDolocila: TFDQuery
    LocalSQL = LocalDatasets
    Connection = ConnLocal
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    SQL.Strings = (
      
        'SELECT * FROM memUvoz --WHERE REZERVACIJA_ID = :REZERVACIJA_ID O' +
        'RDER BY REZERVACIJA_ID, DOLOCILO_ID')
    Left = 892
    Top = 414
  end
  object ConnLocal: TFDConnection
    Params.Strings = (
      'DriverID=SQLite'
      'DateTimeFormat=String')
    Connected = True
    LoginPrompt = False
    Left = 536
    Top = 320
  end
  object sqlPreveriStatus: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT * FROM STATUS_REZ WHERE STATUS = :STATUS'
      '')
    Left = 832
    Top = 600
    ParamData = <
      item
        Name = 'STATUS'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
  object sqlPopust: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'SELECT 0 AS POPUST_ID, '#39' BREZ POPUSTA'#39' AS NAZIV FROM DUAL'
      'UNION ALL'
      
        'SELECT P.POPUST_ID, P.NAZIV FROM POPUST P WHERE COALESCE(P.NEAKT' +
        'IVNO,'#39'0'#39')<>'#39'1'#39' ORDER BY NAZIV')
    Left = 1144
    Top = 304
    object sqlPopustPOPUST_ID: TFloatField
      FieldName = 'POPUST_ID'
      Origin = 'POPUST_ID'
    end
    object sqlPopustNAZIV: TStringField
      FieldName = 'NAZIV'
      Origin = 'NAZIV'
      Size = 30
    end
  end
  object Popust_GW: TcxGridViewRepository
    Left = 1314
    Top = 308
    object Popust_tv: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      FilterBox.CustomizeDialog = False
      ScrollbarAnnotations.CustomAnnotations = <>
      DataController.DataSource = dsPopust
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'POPUST_ID'
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      FilterRow.InfoText = 'Filter'
      FilterRow.Visible = True
      FilterRow.ApplyChanges = fracImmediately
      OptionsData.Deleting = False
      OptionsData.DeletingConfirmation = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsView.GroupByBox = False
      object Popust_tvPOPUST_ID: TcxGridDBColumn
        Caption = 'ID'
        DataBinding.FieldName = 'POPUST_ID'
      end
      object Popust_tvNAZIV: TcxGridDBColumn
        Caption = 'Naziv popusta'
        DataBinding.FieldName = 'NAZIV'
      end
    end
  end
  object dsPopust: TDataSource
    DataSet = sqlPopust
    Left = 1224
    Top = 304
  end
  object sqlLocWork: TFDQuery
    LocalSQL = LocalDatasets
    Connection = ConnLocal
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    SQL.Strings = (
      'SELECT * FROM memUvoz')
    Left = 652
    Top = 418
  end
  object sqlOsnovnaStoritev_ms: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT '
      '    CENIK.OBRAT_ID,'
      '    CENIK.CENIK_AI,'
      '    CENIK.POGODBA_ID,'
      '    COALESCE(POGODBA.POG_PARTNER_ID, 0) AS PARTNER_ID,'
      '    STORITEV.VRSTA_STORITVE,'
      '    STORITEV.STORITEV_ID,'
      '    STORITEV.NAZIV AS NAZIV_STORITVE,'
      '    TIP_PROSTOR.TIP_PROSTOR_ID,'
      '    TIP_PROSTOR.NAZIV AS NAZIV_TIP_PROSTORA,'
      '    CENIK.CENIK_AI AS CENIK_AI,'
      '    CENIK.DAT_VELJ_OD AS VELJA_OD, '
      '    MAX(CENIK.DAT_VELJ_DO) AS VELJA_DO,'
      '    COALESCE(CENIK_SEST.KOLICINA, 1) AS KOL_PAKET,'
      
        '--    AVG(coalesce(CD.CENA_IZHODNA,case when (mod(to_char(DAN.DA' +
        'TUM, '#39'J'#39'), 7) + 1 in (5,6)) OR (PRAZ.DATUM is not null)'
      
        '--                                 then case when CENIK_VR.CENA2' +
        '=0 then CENIK_VR.CENA else CENIK_VR.CENA2 end / coalesce(CENIK_S' +
        'EST.KOLICINA,1)'
      
        '--                                 else CENIK_VR.CENA / coalesce' +
        '(CENIK_SEST.KOLICINA,1)'
      '--                                 end)) as CENA,'
      
        '--    AVG(coalesce(CD.CENA_IZHODNA,case when (mod(to_char(DAN.DA' +
        'TUM, '#39'J'#39'), 7) + 1 in (5,6)) OR (PRAZ.DATUM is not null)'
      
        '                                 then case when CENIK_VR.CENA2=0' +
        ' then CENIK_VR.CENA else CENIK_VR.CENA2 end'
      '                                 else CENIK_VR.CENA'
      '                                 end)) as CENA_IZ_CENIKA,'
      
        #9'ROUND(AVG(CENIK_VR.CENA) / COALESCE(CENIK_SEST.KOLICINA, 1),4) ' +
        'AS CENA,'
      '    ROUND(AVG(CENIK_VR.CENA),4) CENA_IZ_CENIKA,'
      '    COALESCE(STORITEV.CENA_NA_SOBO, 0) AS CENA_NA_SOBO,'
      '    COALESCE(STORITEV.ODBITEK_DAN, 0) AS ODBITEK_DAN,'
      '    COALESCE(STORITEV.OBLIKA_PAKETA, 0) AS OBLIKA_PAKETA,'
      '    TIP_PROSTOR.KATEGORIJA_ID,'
      '    COALESCE(TIP_PROSTOR.SKUPINA_ID, 0) AS SKUPINA_ID,'
      '    COALESCE(TIP_PROSTOR.LEGA_ID, 0) AS LEGA_ID,'
      '    COALESCE(S.SERVICE,'#39'--'#39') AS SERVICE,'
      '    COALESCE(S.OBROKI,'#39'000'#39') AS OBROKI,'
      '    0.0 as PROSTIH,'
      '    COALESCE(STORITEV.CENA_SU, 1) AS MIN_OSEB,'
      '    CASE'
      '      WHEN COALESCE(STORITEV.CENA_SU, 1) = 1 THEN 1'
      '      ELSE TIP_PROSTOR.ST_LEZISC + TIP_PROSTOR.ST_POM_LEZISC'
      '    END AS MAX_OSEB '
      '  FROM '
      '    ('
      '        SELECT '
      '          :DatumOd + I AS DATUM'
      '        FROM ENUM '
      '        WHERE I < :StNocitev'
      '    ) DAN '
      '    INNER JOIN (('
      
        '                SELECT CENIK.CENIK_ID, CENIK.POGODBA_ID, CENIK.O' +
        'BRAT_ID, CENIK.DAT_VELJ_OD, CENIK.VRSTA_STORITVE, CENIK.STORITEV' +
        '_ID, CENIK.NAZIV,'
      
        '                       CTERM.DAT_VELJ_DO, CENIK.CENIK_AI, CENIK.' +
        'TT_VKLJUCENA, CENIK.WEB, CENIK.M_ACCESS '
      '                FROM CENIK'
      #9#9#9#9'LEFT JOIN'
      '                ('
      #9#9#9#9#9'SELECT  PRVA.POGODBA_ID, PRVA.OBRAT_ID,'
      #9#9#9#9#9#9#9'PRVA.DAT_VELJ_OD AS DAT_VELJ_OD,'
      
        #9#9#9#9#9#9#9'MIN(COALESCE(DRUGA.DAT_VELJ_OD-1,:DatumOd + :StNocitev - ' +
        '1)) as DAT_VELJ_DO'
      #9#9#9#9#9'FROM'
      #9#9#9#9#9'('
      
        #9#9#9#9#9'SELECT POGODBA_ID,OBRAT_ID,MAX(DAT_VELJ_OD) AS DAT_VELJ_OD ' +
        'FROM CENIK'
      #9#9#9#9#9'WHERE DAT_VELJ_OD <= :DatumOd'
      #9#9#9#9#9'  AND VRSTA_STORITVE = 3'
      #9#9#9#9#9'  --AND POGODBA_ID IN (999999,999998)'
      #9#9#9#9#9'  --AND POGODBA_ID > :MEJNI_CENIK_ID'
      #9#9#9#9#9'  AND POGODBA_ID = :POGODBA_ID'
      #9#9#9#9#9'  AND OBRAT_ID = :OBRAT_ID'
      #9#9#9#9#9'GROUP BY POGODBA_ID,OBRAT_ID'
      #9#9#9#9#9'UNION'
      #9#9#9#9#9'SELECT DISTINCT POGODBA_ID,OBRAT_ID,DAT_VELJ_OD FROM CENIK'
      
        #9#9#9#9#9'WHERE DAT_VELJ_OD BETWEEN :DatumOd + 1 AND :DatumOd + :StNo' +
        'citev - 1'
      #9#9#9#9#9'  AND VRSTA_STORITVE = 3'
      #9#9#9#9#9'  --AND POGODBA_ID IN (999999,999998)'
      #9#9#9#9#9'  --AND POGODBA_ID > :MEJNI_CENIK_ID'
      #9#9#9#9#9'  AND POGODBA_ID = :POGODBA_ID'
      #9#9#9#9#9'  AND OBRAT_ID = :OBRAT_ID'
      #9#9#9#9#9') PRVA'
      #9#9#9#9#9'LEFT OUTER JOIN'
      #9#9#9#9#9'('
      #9#9#9#9#9'SELECT DISTINCT POGODBA_ID,OBRAT_ID,DAT_VELJ_OD FROM CENIK '
      
        #9#9#9#9#9'WHERE DAT_VELJ_OD BETWEEN :DatumOd + 1 AND :DatumOd + :StNo' +
        'citev - 1 '
      #9#9#9#9#9'  AND VRSTA_STORITVE = 3 '
      #9#9#9#9#9'  --AND POGODBA_ID IN (999999,999998) '
      #9#9#9#9#9'  --AND POGODBA_ID > :MEJNI_CENIK_ID'
      #9#9#9#9#9'  AND POGODBA_ID = :POGODBA_ID'
      #9#9#9#9#9'  AND OBRAT_ID = :OBRAT_ID'
      #9#9#9#9#9') DRUGA ON  PRVA.DAT_VELJ_OD < DRUGA.DAT_VELJ_OD'
      #9#9#9#9#9#9#9'AND PRVA.POGODBA_ID = DRUGA.POGODBA_ID  '
      #9#9#9#9#9#9#9'AND PRVA.OBRAT_ID = DRUGA.OBRAT_ID'
      #9#9#9#9#9'GROUP BY PRVA.POGODBA_ID, PRVA.OBRAT_ID, PRVA.DAT_VELJ_OD'
      '                ) CTERM ON CENIK.POGODBA_ID = CTERM.POGODBA_ID'
      '                        AND CENIK.OBRAT_ID = CTERM.OBRAT_ID'
      
        '                        AND CENIK.DAT_VELJ_OD = CTERM.DAT_VELJ_O' +
        'D'
      
        '                WHERE CENIK.VRSTA_STORITVE = 3                  ' +
        '                          '
      '                  --AND CENIK.POGODBA_ID IN (999999,999998)'
      '                  --AND CENIK.POGODBA_ID > :MEJNI_CENIK_ID'
      '                  AND CENIK.POGODBA_ID = :POGODBA_ID'
      '                  AND CENIK.OBRAT_ID = :OBRAT_ID'
      '                )'
      '                UNION'
      
        '                SELECT CENIK.CENIK_ID, CENIK.POGODBA_ID, CENIK.O' +
        'BRAT_ID, CENIK.DAT_VELJ_OD, CENIK.VRSTA_STORITVE, CENIK.STORITEV' +
        '_ID, CENIK.NAZIV,'
      
        '                       CENIK.DAT_VELJ_DO, CENIK.CENIK_AI, CENIK.' +
        'TT_VKLJUCENA, CENIK.WEB, CENIK.M_ACCESS '
      '                FROM CENIK'
      
        '                WHERE CENIK.VRSTA_STORITVE = 3                  ' +
        '                          '
      '                  --AND CENIK.POGODBA_ID NOT IN (999999,999998)'
      '                  --AND CENIK.POGODBA_ID > :MEJNI_CENIK_ID'
      '                  AND CENIK.POGODBA_ID = :POGODBA_ID'
      '                  AND CENIK.OBRAT_ID = :OBRAT_ID'
      '                ) CENIK'
      '           ON CENIK.DAT_VELJ_OD <= DAN.DATUM '
      
        '          AND CENIK.DAT_VELJ_DO >= DAN.DATUM                    ' +
        '   '
      '    INNER JOIN CENIK_VR '
      '      ON CENIK_VR.SES_CENIK_AI = CENIK.CENIK_AI'
      '        AND CENIK_VR.VALUTA_ID = 978'
      '    INNER JOIN CENIK_SEST '
      '      ON CENIK_SEST.CENIK_AI = CENIK.CENIK_AI'
      
        '        AND CENIK_SEST.VRSTA_STORITVE = 1                       ' +
        '               '
      '    INNER JOIN STORITEV '
      '      ON STORITEV.STORITEV_ID = CENIK.STORITEV_ID '
      
        '        AND STORITEV.VRSTA_STORITVE = CENIK.VRSTA_STORITVE      ' +
        '               '
      '    LEFT OUTER JOIN STR_MESTO'
      '      ON STR_MESTO.STR_MESTO_ID = CENIK.OBRAT_ID'
      '    LEFT OUTER JOIN POGODBA'
      '      ON POGODBA.POGODBA_ID = CENIK.POGODBA_ID'
      '    LEFT OUTER JOIN'
      '      ('
      '      SELECT'
      '        CASE O.ZAJTRK + O.KOSILO + O.VECERJA'
      '          WHEN 3 THEN '#39'FB'#39
      '          WHEN 2 THEN '#39'HB'#39
      '          WHEN 1 THEN '#39'BB'#39
      '          WHEN 0 THEN '#39'RE'#39
      '          ELSE NULL '
      '        END AS SERVICE,'
      '        O.ZAJTRK || O.KOSILO || O.VECERJA AS OBROKI,'
      '        O.CENIK_AI'
      '      FROM '
      '        ( '
      '        SELECT '
      
        '          SUM(CASE STORITEV.TIP_OBROK WHEN '#39'Z'#39' THEN 1 ELSE 0 END' +
        ') AS ZAJTRK,'
      
        '          SUM(CASE STORITEV.TIP_OBROK WHEN '#39'K'#39' THEN 1 ELSE 0 END' +
        ') AS KOSILO,'
      
        '          SUM(CASE STORITEV.TIP_OBROK WHEN '#39'V'#39' THEN 1 ELSE 0 END' +
        ') AS VECERJA,'
      '          C.CENIK_AI'
      '        FROM'
      '          CENIK C'
      '          INNER JOIN CENIK_SEST CS'
      '            ON CS.CENIK_AI = C.CENIK_AI'
      '              AND CS.VRSTA_STORITVE = 2'
      '          INNER JOIN STORITEV'
      '            ON STORITEV.STORITEV_ID = CS.STORITEV_ID'
      '              AND STORITEV.VRSTA_STORITVE = CS.VRSTA_STORITVE'
      '        GROUP BY C.CENIK_AI '
      '        ) O                '
      '      ) S'
      '      ON S.CENIK_AI = CENIK.CENIK_AI'
      
        '    INNER JOIN STORITEV_TIP_PROSTOR STP ON STP.OBRAT_ID = CENIK.' +
        'OBRAT_ID'
      
        '                                       and STP.VRSTA_STORITVE = ' +
        'CENIK.VRSTA_STORITVE'
      
        '                                       and STP.STORITEV_ID = CEN' +
        'IK.STORITEV_ID'
      
        '    INNER JOIN TIP_PROSTOR ON TIP_PROSTOR.TIP_PROSTOR_ID = STP.T' +
        'IP_PROSTOR_ID'
      '                          AND TIP_PROSTOR.VRSTA_PROSTORA = 0'
      
        '                          --AND TIP_PROSTOR.SKUPINA_ID IN (:SKUP' +
        'INA_ID_replace)'
      
        '    LEFT OUTER JOIN CENIK_DNEVNI CD on CD.CENIK_ID = CENIK.CENIK' +
        '_ID'
      
        '                                    and CD.VRSTA_STORITVE = CENI' +
        'K.VRSTA_STORITVE'
      
        '                                    and CD.STORITEV_ID = CENIK.S' +
        'TORITEV_ID'
      
        '                                    and CD.VALUTA_ID = CENIK_VR.' +
        'VALUTA_ID'
      '                                    and CD.DATUM = DAN.DATUM'
      
        '                                    and (CD.TIP_PROSTOR_ID=TIP_P' +
        'ROSTOR.TIP_PROSTOR_ID or CD.TIP_PROSTOR_ID=0)'
      '    LEFT OUTER JOIN PRAZNIKI PRAZ on PRAZ.DATUM = DAN.DATUM'
      
        '                                  and coalesce(PRAZ.OBRACUN_ODBI' +
        'TKA,0) = 1'
      
        '                                  and (PRAZ.OBRAT_ID = CENIK.OBR' +
        'AT_ID OR PRAZ.OBRAT_ID is null)'
      '  WHERE CENIK_SEST.KOLICINA BETWEEN 1 AND :StNocitev'
      
        '    --AND (COALESCE(S.SERVICE,'#39'--'#39') IN (POSTREZBA_replace) OR '#39'-' +
        '1'#39' IN (POSTREZBA_replace)) --ni v uporabi '
      '    AND COALESCE(S.SERVICE,'#39'--'#39') = POSTREZBA_replace '
      '    AND TIP_PROSTOR.TIP_PROSTOR_ID = :TIP_PROSTOR_ID'
      '  GROUP BY'
      '    CENIK.OBRAT_ID,'
      '    CENIK.CENIK_AI,'
      '    STR_MESTO.FIRMA,'
      '    CENIK.POGODBA_ID,'
      '    CENIK.DAT_VELJ_OD,'
      '    COALESCE(POGODBA.POG_PARTNER_ID, 0),'
      '    STORITEV.VRSTA_STORITVE,'
      '    STORITEV.STORITEV_ID,'
      '    STORITEV.NAZIV,'
      '    CENIK_SEST.KOLICINA,'
      '    STORITEV.CENA_NA_SOBO,'
      '    STORITEV.ODBITEK_DAN,'
      '    STORITEV.OBLIKA_PAKETA,'
      '    TIP_PROSTOR.STORITEV_ID_DPL,'
      '    TIP_PROSTOR.TIP_PROSTOR_ID,'
      '    TIP_PROSTOR.NAZIV,'
      '    CENIK.CENIK_AI, '
      '    TIP_PROSTOR.KATEGORIJA_ID,'
      '    TIP_PROSTOR.SKUPINA_ID,'
      '    TIP_PROSTOR.LEGA_ID,'
      '    COALESCE(S.SERVICE,'#39'--'#39'),'
      '    COALESCE(S.OBROKI,'#39'000'#39'),'
      '    STORITEV.CENA_SU,'
      '    TIP_PROSTOR.ST_LEZISC,'
      '    TIP_PROSTOR.ST_POM_LEZISC')
    Left = 1384
    Top = 232
    ParamData = <
      item
        Name = 'DATUMOD'
        DataType = ftDate
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'STNOCITEV'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'POGODBA_ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'OBRAT_ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'TIP_PROSTOR_ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object sqlGetGostAi: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT NEXT VALUE FOR REZERV_GOSTI_AI')
    Left = 956
    Top = 236
  end
  object sqlGetPogodbaGostAi: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT NEXT VALUE FOR POGODBA_GOSTI_SEQ')
    Left = 956
    Top = 300
  end
end
