object dmGosti: TdmGosti
  OnCreate = dmGostiCreate
  OnDestroy = DataModuleDestroy
  Height = 615
  Width = 567
  object tblGosti: TFDQuery
    BeforeOpen = tblGostiBeforeOpen
    BeforeEdit = tblGostiBeforeEdit
    BeforePost = tblGostiBeforePost
    AfterPost = tblGostiAfterPost
    BeforeCancel = tblGostiBeforeCancel
    BeforeDelete = tblGostiBeforeDelete
    OnCalcFields = tblGostiCalcFields
    OnNewRecord = tblGostiNewRecord
    ConnectionName = 'dbrecepc'
    FetchOptions.AssignedValues = [evItems]
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate, uvUpdateMode]
    UpdateOptions.KeyFields = 'GOST_ID'
    SQL.Strings = (
      
        'SELECT GOST_ID, TIP_GOST, STALNOST, NAZIV, SPOL, DAT_ROJSTVA, EM' +
        'SO,'
      
        '       KRAJ_ROJSTVA, NAS_ULICA, NAS_POSTA, NAS_KRAJ, OBCINA_ID, ' +
        'DRZAVA_ID,'
      '       PODJETJE, POKLIC_ID, DEJAVNOST_ID, STOPNJA_IZOB, STAN,'
      
        '       TIP_OS_DOK, ID_OS_DOK, IZD_OS_DOK, DAT_IZD_OS_DOK, DAT_VE' +
        'LJ_OS_DOK,'
      
        '       SPOROCILA, INTERES, OPOMBA, STEVILO_BIVANJ, TEL, TEL_GSM,' +
        ' FAX, EMAIL, ZZZSSTEV,'
      
        '       TITULA, KREDIT_KARD, KREDIT_KARD_2, PRIPADNOST, POPUST_ID' +
        ', ODSTOTEK,'
      '       PRIIMEK, IME, BONUS, DRZAVLJAN_ID,'
      '       OPOMBA2, OSEBA_ID_STAT, OSEBA_ID_SPREMEMBE,'
      
        '       DATUM_SPREMEMBE, SPREJET_OBRAZEC, DATUM_OBRAZEC, JEZIK_SK' +
        ', CRM, NIVO_CLANSTVA, STANJE, CRM_DATUM_BRISANJE,'
      
        '       PARTNER_ID, SPOROCILA_PREK, TIP_OBRAZEC, WRM, CRM_ID, TUJ' +
        'A_SIFRA,'
      
        '       V_UPORABI, DEAKTIVACIJA, DATUM_DEAKTIVACIJE, OPIS_DEAKTIV' +
        'ACIJE,'
      
        '       TIP_STALNOSTI_ID, TIP_SPECIFIK_ID, TIP_SLH_ID, DATUM_VPIS' +
        'A, DATUM_PREKLIC, DATUM_CLAN'
      'FROM GOST'
      'WHERE GOST_ID=:TekociGost')
    Left = 30
    Top = 44
    ParamData = <
      item
        Name = 'TekociGost'
        DataType = ftFloat
        ParamType = ptInput
        Value = 0.000000000000000000
      end>
    object tblGostiGOST_ID: TFloatField
      FieldName = 'GOST_ID'
    end
    object tblGostiTIP_GOST: TStringField
      FieldName = 'TIP_GOST'
      ProviderFlags = [pfInUpdate]
      Size = 1
    end
    object tblGostiSTALNOST: TStringField
      FieldName = 'STALNOST'
      ProviderFlags = [pfInUpdate]
      Size = 3
    end
    object tblGostiNAZIV: TStringField
      FieldName = 'NAZIV'
      ProviderFlags = [pfInUpdate]
      Size = 100
    end
    object tblGostiSPOL: TStringField
      FieldName = 'SPOL'
      ProviderFlags = [pfInUpdate]
      Size = 1
    end
    object tblGostiDAT_ROJSTVA: TDateTimeField
      FieldName = 'DAT_ROJSTVA'
      ProviderFlags = [pfInUpdate]
      EditMask = '!90/90/0000;1;_'
    end
    object tblGostiEMSO: TStringField
      FieldName = 'EMSO'
      ProviderFlags = [pfInUpdate]
      Size = 13
    end
    object tblGostiKRAJ_ROJSTVA: TStringField
      FieldName = 'KRAJ_ROJSTVA'
      ProviderFlags = [pfInUpdate]
      Size = 60
    end
    object tblGostiNAS_ULICA: TStringField
      FieldName = 'NAS_ULICA'
      ProviderFlags = [pfInUpdate]
      Size = 100
    end
    object tblGostiNAS_POSTA: TStringField
      FieldName = 'NAS_POSTA'
      ProviderFlags = [pfInUpdate]
      Size = 9
    end
    object tblGostiNAS_KRAJ: TStringField
      FieldName = 'NAS_KRAJ'
      ProviderFlags = [pfInUpdate]
      Size = 50
    end
    object tblGostiOBCINA_ID: TFloatField
      FieldName = 'OBCINA_ID'
      ProviderFlags = [pfInUpdate]
    end
    object tblGostiDRZAVA_ID: TFloatField
      FieldName = 'DRZAVA_ID'
      ProviderFlags = [pfInUpdate]
    end
    object tblGostiPODJETJE: TStringField
      FieldName = 'PODJETJE'
      ProviderFlags = [pfInUpdate]
      Size = 40
    end
    object tblGostiPOKLIC_ID: TStringField
      FieldName = 'POKLIC_ID'
      ProviderFlags = [pfInUpdate]
      Size = 2
    end
    object tblGostiDEJAVNOST_ID: TStringField
      FieldName = 'DEJAVNOST_ID'
      ProviderFlags = [pfInUpdate]
      Size = 10
    end
    object tblGostiSTOPNJA_IZOB: TFloatField
      FieldName = 'STOPNJA_IZOB'
      ProviderFlags = [pfInUpdate]
    end
    object tblGostiSTAN: TFloatField
      FieldName = 'STAN'
      ProviderFlags = [pfInUpdate]
    end
    object tblGostiTIP_OS_DOK: TStringField
      FieldName = 'TIP_OS_DOK'
      ProviderFlags = [pfInUpdate]
      Size = 2
    end
    object tblGostiID_OS_DOK: TStringField
      FieldName = 'ID_OS_DOK'
      ProviderFlags = [pfInUpdate]
      Size = 15
    end
    object tblGostiIZD_OS_DOK: TStringField
      FieldName = 'IZD_OS_DOK'
      ProviderFlags = [pfInUpdate]
      Size = 25
    end
    object tblGostiDAT_IZD_OS_DOK: TDateTimeField
      FieldName = 'DAT_IZD_OS_DOK'
      ProviderFlags = [pfInUpdate]
    end
    object tblGostiDAT_VELJ_OS_DOK: TDateTimeField
      FieldName = 'DAT_VELJ_OS_DOK'
      ProviderFlags = [pfInUpdate]
    end
    object tblGostiSPOROCILA: TStringField
      FieldName = 'SPOROCILA'
      ProviderFlags = [pfInUpdate]
      Size = 1
    end
    object tblGostiINTERES: TFloatField
      FieldName = 'INTERES'
      ProviderFlags = [pfInUpdate]
    end
    object tblGostiOPOMBA: TStringField
      DisplayWidth = 255
      FieldName = 'OPOMBA'
      ProviderFlags = [pfInUpdate]
      Size = 255
    end
    object tblGostiSTEVILO_BIVANJ: TFloatField
      FieldName = 'STEVILO_BIVANJ'
      ProviderFlags = [pfInUpdate]
    end
    object tblGostiTEL: TStringField
      FieldName = 'TEL'
      ProviderFlags = [pfInUpdate]
      Size = 50
    end
    object tblGostiTEL_GSM: TStringField
      FieldName = 'TEL_GSM'
      ProviderFlags = [pfInUpdate]
      Size = 50
    end
    object tblGostiFAX: TStringField
      FieldName = 'FAX'
      ProviderFlags = [pfInUpdate]
      Size = 50
    end
    object tblGostiEMAIL: TStringField
      DisplayWidth = 50
      FieldName = 'EMAIL'
      ProviderFlags = [pfInUpdate]
      Size = 50
    end
    object tblGostiZZZSSTEV: TStringField
      FieldName = 'ZZZSSTEV'
      ProviderFlags = [pfInUpdate]
      Size = 9
    end
    object tblGostiTITULA: TStringField
      FieldName = 'TITULA'
      ProviderFlags = [pfInUpdate]
    end
    object tblGostiKREDIT_KARD: TStringField
      FieldName = 'KREDIT_KARD'
      ProviderFlags = [pfInUpdate]
      Size = 150
    end
    object tblGostiPRIPADNOST: TStringField
      FieldName = 'PRIPADNOST'
      ProviderFlags = [pfInUpdate]
    end
    object tblGostiPOPUST_ID: TFloatField
      FieldName = 'POPUST_ID'
      ProviderFlags = [pfInUpdate]
    end
    object tblGostiODSTOTEK: TFloatField
      FieldName = 'ODSTOTEK'
      ProviderFlags = [pfInUpdate]
    end
    object tblGostiPRIIMEK: TStringField
      FieldName = 'PRIIMEK'
      ProviderFlags = [pfInUpdate]
      Size = 50
    end
    object tblGostiIME: TStringField
      FieldName = 'IME'
      ProviderFlags = [pfInUpdate]
      Size = 50
    end
    object tblGostiBONUS: TFloatField
      FieldName = 'BONUS'
      ProviderFlags = [pfInUpdate]
      DisplayFormat = '##,###,##0.00'
    end
    object tblGostiDRZAVLJAN_ID: TFloatField
      FieldName = 'DRZAVLJAN_ID'
      ProviderFlags = [pfInUpdate]
    end
    object tblGostiOSEBA_ID_STAT: TFloatField
      FieldName = 'OSEBA_ID_STAT'
      ProviderFlags = [pfInUpdate]
    end
    object tblGostiOPOMBA2: TStringField
      FieldName = 'OPOMBA2'
      Origin = 'OPOMBA2'
      ProviderFlags = [pfInUpdate]
      Size = 1000
    end
    object tblGostiDATUM_SPREMEMBE: TDateTimeField
      FieldName = 'DATUM_SPREMEMBE'
      ProviderFlags = [pfInUpdate]
    end
    object tblGostiSPREJET_OBRAZEC: TStringField
      FieldName = 'SPREJET_OBRAZEC'
      ProviderFlags = [pfInUpdate]
      Size = 1
    end
    object tblGostiDATUM_OBRAZEC: TDateTimeField
      FieldName = 'DATUM_OBRAZEC'
      ProviderFlags = [pfInUpdate]
    end
    object tblGostiJEZIK_SK: TFloatField
      FieldName = 'JEZIK_SK'
      ProviderFlags = [pfInUpdate]
    end
    object tblGostiCRM: TFloatField
      FieldName = 'CRM'
      ProviderFlags = [pfInUpdate]
    end
    object tblGostiNIVO_CLANSTVA: TFloatField
      FieldName = 'NIVO_CLANSTVA'
      ProviderFlags = [pfInUpdate]
      ReadOnly = True
    end
    object tblGostiSTANJE: TFloatField
      FieldName = 'STANJE'
      ProviderFlags = [pfInUpdate]
      ReadOnly = True
      DisplayFormat = '##,###,##0.00'
    end
    object tblGostiKREDIT_KARD_2: TStringField
      FieldName = 'KREDIT_KARD_2'
      ProviderFlags = [pfInUpdate]
      Size = 50
    end
    object tblGostiOSEBA_ID_SPREMEMBE: TFloatField
      FieldName = 'OSEBA_ID_SPREMEMBE'
      ProviderFlags = [pfInUpdate]
    end
    object tblGostiPARTNER_ID: TFloatField
      FieldName = 'PARTNER_ID'
      ProviderFlags = [pfInUpdate]
    end
    object tblGostiSPOROCILA_PREK: TStringField
      FieldName = 'SPOROCILA_PREK'
      ProviderFlags = [pfInUpdate]
      Size = 5
    end
    object tblGostiTIP_OBRAZEC: TStringField
      FieldName = 'TIP_OBRAZEC'
      ProviderFlags = [pfInUpdate]
      Size = 1
    end
    object tblGostiWRM: TStringField
      FieldName = 'WRM'
      ProviderFlags = [pfInUpdate]
      Size = 1
    end
    object tblGostiCRM_ID: TStringField
      FieldName = 'CRM_ID'
      ProviderFlags = [pfInUpdate]
      Size = 24
    end
    object tblGostiTIP_STALNOSTI_ID: TFloatField
      FieldName = 'TIP_STALNOSTI_ID'
      ProviderFlags = [pfInUpdate]
    end
    object tblGostiTIP_SPECIFIK_ID: TFloatField
      FieldName = 'TIP_SPECIFIK_ID'
      ProviderFlags = [pfInUpdate]
    end
    object tblGostiTIP_SLH_ID: TFloatField
      FieldName = 'TIP_SLH_ID'
      ProviderFlags = [pfInUpdate]
    end
    object tblGostiDATUM_CLAN: TDateTimeField
      FieldName = 'DATUM_CLAN'
    end
    object tblGostiDATUM_VPISA: TDateTimeField
      FieldName = 'DATUM_VPISA'
    end
    object tblGostiDATUM_PREKLIC: TDateTimeField
      FieldName = 'DATUM_PREKLIC'
    end
    object tblGostiTUJA_SIFRA: TStringField
      FieldName = 'TUJA_SIFRA'
      Origin = 'TUJA_SIFRA'
    end
    object tblGostiV_UPORABI: TFloatField
      FieldName = 'V_UPORABI'
      Origin = 'V_UPORABI'
      Required = True
    end
    object tblGostiZZZS_gost: TStringField
      FieldKind = fkCalculated
      FieldName = 'ZZZS_gost'
      Calculated = True
    end
    object tblGostiDEAKTIVACIJA: TFloatField
      FieldName = 'DEAKTIVACIJA'
      Origin = 'DEAKTIVACIJA'
    end
    object tblGostiDATUM_DEAKTIVACIJE: TDateTimeField
      FieldName = 'DATUM_DEAKTIVACIJE'
      Origin = 'DATUM_DEAKTIVACIJE'
    end
    object tblGostiOPIS_DEAKTIVACIJE: TStringField
      FieldName = 'OPIS_DEAKTIVACIJE'
      Origin = 'OPIS_DEAKTIVACIJE'
      Size = 200
    end
    object tblGostiCRM_DATUM_BRISANJE: TDateTimeField
      FieldName = 'CRM_DATUM_BRISANJE'
      Origin = 'CRM_DATUM_BRISANJE'
    end
  end
  object dsGosti: TwwDataSource
    DataSet = tblGosti
    Left = 86
    Top = 20
  end
  object wwIntl1: TwwIntl
    Navigator.ConfirmDeleteMessage = 'Delete record?'
    Navigator.Hints.FirstHint = 'Move to first record'
    Navigator.Hints.PriorHint = 'Move to prior record'
    Navigator.Hints.NextHint = 'Move to next record'
    Navigator.Hints.LastHint = 'Move to last record'
    Navigator.Hints.InsertHint = 'Insert new record'
    Navigator.Hints.DeleteHint = 'Delete current record'
    Navigator.Hints.EditHint = 'Edit current record'
    Navigator.Hints.PostHint = 'Post changes of current record'
    Navigator.Hints.CancelHint = 'Cancel changes made to current record'
    Navigator.Hints.RefreshHint = 'Refresh the contents of the dataset'
    Navigator.Hints.PriorPageHint = 'Move backward %d records'
    Navigator.Hints.NextPageHint = 'Move forward %d records'
    Navigator.Hints.SaveBookmarkHint = 'Bookmark current record'
    Navigator.Hints.RestoreBookmarkHint = 'Go back to saved bookmark'
    Navigator.Hints.RecordViewDialogHint = 'View current record'
    Navigator.Hints.LocateDialogHint = 'Locate a specific record'
    Navigator.Hints.FilterDialogHint = 'Filter the dataset'
    Navigator.Hints.SearchDialogHint = 'Search the dataset'
    SearchDialog.SearchCharLabel = 'Iskani tekst'
    SearchDialog.SearchCharShortLabel = 'Iskani'
    SearchDialog.SearchByLabel = 'Isci po'
    SearchDialog.StatusRecLabel = 'Rec #'
    SearchDialog.StatusOfLabel = 'of'
    SearchDialog.SearchCharHint = 'Enter characters for incremental search'
    SearchDialog.SearchByHint = 'Incremental searching and sorting order'
    LocateDialog.FieldValueLabel = 'Field &Value'
    LocateDialog.SearchTypeLabel = '&Search Type'
    LocateDialog.CaseSensitiveLabel = '&Case-sensitive'
    LocateDialog.MatchExactLabel = '&Exact Match'
    LocateDialog.MatchStartLabel = '&Partial Match at Beginning'
    LocateDialog.MatchAnyLabel = 'Partial Match &Anywhere'
    LocateDialog.FieldsLabel = '&Fields'
    LocateDialog.BtnFirst = 'Fi&rst'
    LocateDialog.BtnNext = '&Next'
    LocateDialog.BtnCancel = 'Cancel'
    LocateDialog.BtnClose = 'Close'
    LocateDialog.FieldValueHint = 'Enter field'#39's search value'
    LocateDialog.CaseSensitiveHint = 'Searching is case-sensitive'
    LocateDialog.MatchExactHint = 'Match occurs only if there is an exact match'
    LocateDialog.MatchStartHint = 'Match occurs if the start of the field'#39's value matches'
    LocateDialog.MatchAnyHint = 'Match occurs if any part of the field matches'
    LocateDialog.BtnFirstHint = 'Find first match'
    LocateDialog.BtnNextHint = 'Find next match from current record'
    LocateDialog.FieldNameHint = 'Select the field to search on'
    MonthCalendar.PopupYearLabel = 'Edit Year'
    MonthCalendar.EnterYearPrompt = 'Enter Valid Year'
    GridTitlesAlwaysUseStyle = True
    FilterDialog.BtnViewSummary = 'View Su&mmary'
    FilterDialog.BtnViewSummaryHint = 'View summary of current search criteria'
    FilterDialog.BtnNewSearch = '&New Search'
    FilterDialog.BtnNewSearchHint = 'Start a new search'
    FilterDialog.FieldOrderLabel = 'Field Order'
    FilterDialog.FieldOrderHint = 'Sort field list alphabetically or in their natural logical order'
    FilterDialog.AlphabeticLabel = 'Alpha&betic'
    FilterDialog.LogicalLabel = '&Logical'
    FilterDialog.AllFieldsLabel = '&All'
    FilterDialog.SearchedFieldsLabel = '&Searched'
    FilterDialog.StartingRangeLabel = '&Starting Range'
    FilterDialog.EndingRangeLabel = 'En&ding Range'
    FilterDialog.StartingRangeHint = 'Enter starting range for field'
    FilterDialog.EndingRangeHint = 'Enter ending range for field'
    FilterDialog.BtnClearMin = '&Clear'
    FilterDialog.BtnClearMax = 'Cl&ear'
    FilterDialog.BtnClearFilterValue = '&Clear'
    FilterDialog.BtnClearMinHint = 'Clear starting range for field'
    FilterDialog.BtnClearMaxHint = 'Clear ending range for field'
    FilterDialog.BtnClearFilterValueHint = 'Clear the current field'#39's search value'
    FilterDialog.ByValueLabel = 'By &Value'
    FilterDialog.ByRangeLabel = 'By &Range'
    FilterDialog.FieldValueLabel = 'Field &Value'
    FilterDialog.FieldValueHint = 'Enter field'#39's search value'
    FilterDialog.SearchTypeLabel = 'Search Type'
    FilterDialog.SearchTypeHint = 'Specify how the Field Value should be compared'
    FilterDialog.MatchExactLabel = '&Exact Match'
    FilterDialog.MatchStartLabel = '&Partial Match at Beginning'
    FilterDialog.MatchAnyLabel = 'Partial Match Any&where'
    FilterDialog.CaseSensitiveLabel = 'Case Sensi&tive'
    FilterDialog.CaseSensitiveHint = 'Searching is case-sensitive'
    FilterDialog.NonMatchingLabel = 'N&on-matching records'
    FilterDialog.NonMatchingHint = 'Show records that do not match the field value criteria'
    FilterDialog.SummaryFieldLabel = 'Field'
    FilterDialog.SummarySearchLabel = 'Search Type'
    FilterDialog.SummaryValueLabel = 'Value'
    FilterDialog.FieldsLabel = '&Fields'
    FilterDialog.ValueRangeTabHint = 'Search fields by value or by range'
    FilterDialog.AllSearchedTabHint = 'Show all fields or only currently searched fields'
    FilterDialog.ViewSummaryNotText = 'NOT'
    RichEdit.FontNameComboHint = 'Font | Changes the font of the selection'
    RichEdit.FontSizeComboHint = 'Font Size | Changes the font size of the selection'
    RichEdit.NewButtonHint = 'New | Creates a new document'
    RichEdit.LoadButtonHint = 'Load | Load from file'
    RichEdit.SaveAsButtonHint = 'Save As | Save to file'
    RichEdit.PrintButtonHint = 'Print | Prints the active document'
    RichEdit.PrintPreviewButtonHint = 'Print Preview | Print Preview the active document'
    RichEdit.FindButtonHint = 'Find | Finds the specified text'
    RichEdit.CutButtonHint = 'Cut | Cuts the selection and puts it on the Clipboard'
    RichEdit.CopyButtonHint = 'Copy | Copies the selection and puts it on the Clipboard'
    RichEdit.UndoButtonHint = 'Undo | Reverses the last action'
    RichEdit.RedoButtonHint = 'Redo | Reverses the last undo action'
    RichEdit.ZoomComboHint = #183#313#180#243' | '#183#313#180#243#206#196#177#318
    RichEdit.PasteButtonHint = 'Paste | Inserts Clipboard contents'
    RichEdit.BoldButtonHint = 'Bold | Makes the selection bold (toggle)'
    RichEdit.ColorButtonHint = 'Color | Formats the selection with a color'
    RichEdit.UnderlineButtonHint = 
      'Underline | Formats the selection with a continuous underline (t' +
      'oggle)'
    RichEdit.ItalicButtonHint = 'Italic | Makes the selection italic (toggle)'
    RichEdit.LeftButtonHint = 'Align Left | Left-justifies paragraph (toggle)'
    RichEdit.CenterButtonHint = 'Center | Center-justifies paragraph (toggle)'
    RichEdit.RightButtonHint = 'Align Right | Right-justifies paragraph (toggle)'
    RichEdit.JustifyButtonHint = 'Justify | Full Justification for paragraph (toggle)'
    RichEdit.BulletButtonHint = 'Bullets | Inserts a bullet on this line (toggle)'
    RichEdit.NumberingButtonHint = #280#253#215#214#177#341#351#313' | '#184#345#323#711#214#272#181#196#206#196#177#318#731#314#268#235#280#253#215#214#177#341#351#313
    RichEdit.HighlightButtonHint = 'Highlight Text | Makes the selection highlighted'
    RichEdit.FormatCaptionHint = #184#324#280#733#187#379' | '#184#324#280#733#187#379#323#711#214#272#181#196#206#196#177#318
    RichEdit.SaveExitHint = 'Save And Exit | Saves changes and exits editor'
    RichEdit.PageSetupHint = 'Page Setup | Changes page layout settings'
    RichEdit.ExitHint = 'Exit'
    RichEdit.ClearHint = 'Erases the Selection'
    RichEdit.SelectAllHint = 'Selects all of the text'
    RichEdit.FindNextHint = 'Repeats the last find'
    RichEdit.ReplaceHint = 'Replaces specific text with different text'
    RichEdit.InsertObjectHint = 'Inserts new embedded object'
    RichEdit.SpellCheckHint = 'Check spelling'
    RichEdit.ToolbarHint = 'Shows or hides the toolbar'
    RichEdit.FormatBarHint = 'Shows or hides the format bar'
    RichEdit.ViewStatusBarHint = 'Shows or hides the status bar'
    RichEdit.OptionsHint = 'Sets options'
    RichEdit.FontHint = 'Selects font for current selection'
    RichEdit.ParagraphHint = 'Formats current or selected paragraph(s)'
    RichEdit.TabsHint = 'Sets tabs'
    RichEdit.CAPLockCaption = 'CAP'
    RichEdit.NUMLockCaption = 'NUM'
    RichEdit.MenuLabels.FileCaption = '&File'
    RichEdit.MenuLabels.LoadCaption = '&Load'
    RichEdit.MenuLabels.SaveAsCaption = 'Save &As'
    RichEdit.MenuLabels.SaveExitCaption = '&Save and Exit'
    RichEdit.MenuLabels.PrintCaption = '&Print'
    RichEdit.MenuLabels.PrintPreviewCaption = '&Print Pre&view'
    RichEdit.MenuLabels.PageSetupCaption = 'Page Set&up'
    RichEdit.MenuLabels.ExitCaption = 'E&xit'
    RichEdit.MenuLabels.EditCaption = '&Edit'
    RichEdit.MenuLabels.UndoCaption = '&Undo'
    RichEdit.MenuLabels.CutCaption = 'Cu&t'
    RichEdit.MenuLabels.CopyCaption = '&Copy'
    RichEdit.MenuLabels.PasteCaption = '&Paste'
    RichEdit.MenuLabels.ClearCaption = 'Cle&ar'
    RichEdit.MenuLabels.SelectallCaption = 'Select A&ll'
    RichEdit.MenuLabels.FindCaption = '&Find'
    RichEdit.MenuLabels.FindNextCaption = 'Find &Next'
    RichEdit.MenuLabels.ReplaceCaption = 'R&eplace'
    RichEdit.MenuLabels.InsertObjectCaption = '&Object...'
    RichEdit.MenuLabels.ToolCaption = '&Tools'
    RichEdit.MenuLabels.SpellCheckCaption = 'Check &Spelling'
    RichEdit.MenuLabels.InsertCaption = '&Insert'
    RichEdit.MenuLabels.RulerCaption = '&Ruler'
    RichEdit.MenuLabels.ViewCaption = '&View'
    RichEdit.MenuLabels.ToolbarCaption = '&Toolbar'
    RichEdit.MenuLabels.FormatBarCaption = '&Format Bar'
    RichEdit.MenuLabels.ViewStatusBarCaption = '&Status Bar'
    RichEdit.MenuLabels.OptionsCaption = '&Options'
    RichEdit.MenuLabels.FormatCaption = 'F&ormat'
    RichEdit.MenuLabels.FontCaption = '&Font'
    RichEdit.MenuLabels.BulletStyleCaption = '&Bullet Style'
    RichEdit.MenuLabels.ParagraphCaption = '&Paragraph'
    RichEdit.MenuLabels.TabsCaption = '&Tabs'
    RichEdit.MenuLabels.HelpCaption = 'Help'
    RichEdit.PopupMenuLabels.EditCaption = '&Edit'
    RichEdit.PopupMenuLabels.ViewCaption = '&View'
    RichEdit.PopupMenuLabels.CutCaption = 'Cu&t'
    RichEdit.PopupMenuLabels.CopyCaption = '&Copy'
    RichEdit.PopupMenuLabels.PasteCaption = '&Paste'
    RichEdit.PopupMenuLabels.FontCaption = '&Font'
    RichEdit.PopupMenuLabels.BulletStyleCaption = '&Bullet Style'
    RichEdit.PopupMenuLabels.BoldCaption = 'B&old'
    RichEdit.PopupMenuLabels.ItalicCaption = '&Italic'
    RichEdit.PopupMenuLabels.UnderlineCaption = '&Underline'
    RichEdit.PopupMenuLabels.ParagraphCaption = 'P&aragraph'
    RichEdit.PopupMenuLabels.TabsCaption = '&Tabs'
    RichEdit.PopupMenuLabels.FindCaption = 'Fin&d'
    RichEdit.PopupMenuLabels.ReplaceCaption = '&Replace'
    RichEdit.PopupMenuLabels.InsertObjectCaption = 'Insert &Object...'
    RichEdit.PopupMenuLabels.ObjectPropertiesCaption = 'Object P&roperties'
    RichEdit.PopupMenuLabels.SpellCheckCaption = 'Check &Spelling'
    RichEdit.ParagraphDialog.ParagraphDlgCaption = 'Paragraph'
    RichEdit.ParagraphDialog.IndentationGroupBoxCaption = 'Indentation'
    RichEdit.ParagraphDialog.LeftEditHint = 'Left Indentation'
    RichEdit.ParagraphDialog.RightEditHint = 'Right Indentation'
    RichEdit.ParagraphDialog.FirstLineEditHint = 'First Line of Paragraph Indentation'
    RichEdit.ParagraphDialog.AlignmentHint = 'Changes Alignment of Paragraph'
    RichEdit.ParagraphDialog.LeftEditCaption = 'Left:'
    RichEdit.ParagraphDialog.RightEditCaption = 'Right:'
    RichEdit.ParagraphDialog.FirstLineEditCaption = 'First line:'
    RichEdit.ParagraphDialog.SpacingGroupCaption = 'Spacing'
    RichEdit.ParagraphDialog.BeforeParagraphCaption = '&Before'
    RichEdit.ParagraphDialog.AfterParagraphCaption = 'Aft&er'
    RichEdit.ParagraphDialog.WithinParagraphCaption = 'Li&ne Spacing'
    RichEdit.ParagraphDialog.WithinParagraphAtCaption = '&At'
    RichEdit.ParagraphDialog.AlignmentCaption = 'Alignment'
    RichEdit.ParagraphDialog.AlignLeft = 'Left'
    RichEdit.ParagraphDialog.AlignRight = 'Right'
    RichEdit.ParagraphDialog.AlignCenter = 'Center'
    RichEdit.ParagraphDialog.AlignJustify = 'Justify'
    RichEdit.TabDialog.TabDlgCaption = 'Tab'
    RichEdit.TabDialog.TabGroupBoxCaption = '&Tab Stop Position'
    RichEdit.TabDialog.SetTabButtonCaption = 'Set'
    RichEdit.TabDialog.ClearTabButtonCaption = 'Clear'
    RichEdit.TabDialog.ClearAllButtonCaption = 'Clear All'
    RichEdit.TabDialog.TabPositionEditHint = 'Tab Position Edit Box'
    RichEdit.TabDialog.ListBoxHint = 'List of tabs and their positions'
    RichEdit.TabDialog.SetButtonHint = 'Set a new tab position'
    RichEdit.TabDialog.ClearButtonHint = 'Clear the selected tab position'
    RichEdit.TabDialog.ClearAllButtonHint = 'Clear all the tabs'
    UserMessages.wwDBGridDiscardChanges = 'Discard changes to this record?'
    UserMessages.PictureValidateError = 'Invalid characters. Field : '
    UserMessages.LocateNoMatches = 'No matches found'
    UserMessages.LocateNoMoreMatches = 'No more matches found'
    UserMessages.MemoChangesWarning = 'Changes have been made!  Are you sure you wish to cancel?'
    UserMessages.RichEditExitWarning = 'Changes have been made!  Do you wish to save your changes?'
    UserMessages.RichEditClearWarning = 'Clear entire text?'
    UserMessages.RichEditSpellCheckComplete = 'The spell check is complete.'
    UserMessages.RichEditMSWordNotFound = 'Unable to start Microsoft Word'#39's Spell Checker.'
    UserMessages.FilterDlgNoCriteria = 'You have not selected any search criteria'
    UserMessages.RecordViewExitWarning = 'Changes have been made!  Do you wish to save your changes?'
    Compatibilty.PaintNonEditableComboAsButton = False
    Compatibilty.RichEditEnableZoom = True
    OKCancelBitmapped = True
    BtnOKCaption = '&Izberi'
    BtnCancelCaption = 'Prekli'#269'i'
    CheckBoxInGridStyle = cbStyleAuto
    VersionInfoPower = 'InfoPower 4K, 21.0.0.5'
    FilterMemoSize = 65536
    DialogFontStyle = []
    HiResSettings.FixTitleBar = False
    Connected = False
    Left = 154
    Top = 10
  end
  object sqlVnesen: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT GOST.GOST_ID,GOST.NAZIV,GOST.PRIIMEK,GOST.IME,'
      
        '       decode(GOST.STALNOST,1,null,decode(STATUS_GOSTA.NAZIV,'#39'Ot' +
        'rok'#39',null,STATUS_GOSTA.NAZIV)) as Status,'
      '       GOST.NAS_ULICA,GOST.NAS_KRAJ,'
      '       GOST.DAT_ROJSTVA,GOST.NAS_POSTA,GOST.KRAJ_ROJSTVA,'
      
        '       GOST.OPOMBA,DRZAVA.OZNAKA,DRZAVA.NAZIV as DRZAVA,DRZAVA.D' +
        'RZAVA_ID, GOST.SPOL, GOST.TIP_OS_DOK, GOST.ID_OS_DOK'
      'FROM GOST,DRZAVA,STATUS_GOSTA'
      'WHERE GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID(+) and'
      '      GOST.STALNOST = STATUS_GOSTA.STATUS_GOSTA_ID(+) and'
      '      GOST.V_UPORABI = 1 and'
      '      GOST.NAZIV LIKE :ime || '#39'%'#39
      'ORDER BY GOST.NAZIV,GOST.GOST_ID'
      '')
    Left = 210
    Top = 8
    ParamData = <
      item
        Name = 'ime'
        DataType = ftString
        ParamType = ptInput
      end>
    object sqlVnesenNAZIV: TStringField
      DisplayLabel = 'Ime gosta'
      DisplayWidth = 30
      FieldName = 'NAZIV'
      Size = 50
    end
    object sqlVnesenSTATUS: TStringField
      DisplayLabel = 'Status'
      DisplayWidth = 7
      FieldName = 'STATUS'
      Size = 30
    end
    object sqlVnesenOZNAKA: TStringField
      DisplayLabel = 'Dr'#382'ava'
      DisplayWidth = 5
      FieldName = 'OZNAKA'
      Size = 5
    end
    object sqlVnesenNAS_KRAJ: TStringField
      DisplayLabel = 'Kraj'
      DisplayWidth = 20
      FieldName = 'NAS_KRAJ'
      Size = 30
    end
    object sqlVnesenNAS_ULICA: TStringField
      DisplayLabel = 'Naslov'
      DisplayWidth = 20
      FieldName = 'NAS_ULICA'
      Size = 30
    end
    object sqlVnesenDAT_ROJSTVA: TDateTimeField
      DisplayLabel = 'Rojen'
      DisplayWidth = 10
      FieldName = 'DAT_ROJSTVA'
    end
    object sqlVnesenOPOMBA: TStringField
      DisplayLabel = 'Opomba'
      DisplayWidth = 255
      FieldName = 'OPOMBA'
      Size = 255
    end
    object sqlVnesenGOST_ID: TFloatField
      DisplayLabel = #352'tevilka'
      DisplayWidth = 10
      FieldName = 'GOST_ID'
    end
    object sqlVnesenDRZAVA: TStringField
      DisplayLabel = 'Dr'#382'ava'
      DisplayWidth = 15
      FieldName = 'DRZAVA'
      Visible = False
      Size = 40
    end
    object sqlVnesenDRZAVA_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'DRZAVA_ID'
      Visible = False
    end
    object sqlVnesenKRAJ_ROJSTVA: TStringField
      DisplayWidth = 30
      FieldName = 'KRAJ_ROJSTVA'
      Visible = False
      Size = 60
    end
    object sqlVnesenNAS_POSTA: TStringField
      DisplayWidth = 9
      FieldName = 'NAS_POSTA'
      Visible = False
      Size = 9
    end
    object sqlVnesenPRIIMEK: TStringField
      FieldName = 'PRIIMEK'
      Size = 40
    end
    object sqlVnesenIME: TStringField
      FieldName = 'IME'
      Size = 40
    end
    object sqlVnesenSPOL: TStringField
      FieldName = 'SPOL'
      Size = 1
    end
    object sqlVnesenTIP_OS_DOK: TStringField
      FieldName = 'TIP_OS_DOK'
      Size = 2
    end
    object sqlVnesenID_OS_DOK: TStringField
      FieldName = 'ID_OS_DOK'
      Size = 15
    end
  end
  object ldVnesen: TwwLookupDialog
    Selected.Strings = (
      'NAZIV'#9'30'#9'Ime gosta'#9'F'
      'STATUS'#9'7'#9'Status'#9'F'
      'OZNAKA'#9'5'#9'Dr'#382'ava'#9'F'
      'NAS_KRAJ'#9'20'#9'Kraj'#9'F'
      'NAS_ULICA'#9'20'#9'Naslov'#9'F'
      'DAT_ROJSTVA'#9'10'#9'Rojen'#9'F'
      'OPOMBA'#9'30'#9'Opomba'#9'F'
      'GOST_ID'#9'10'#9#352'tevilka'#9'F')
    GridTitleAlignment = taLeftJustify
    GridColor = clWhite
    GridOptions = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgPerfectRowFit]
    LookupTable = sqlVnesen
    Caption = 'Gostje'
    MaxWidth = 0
    MaxHeight = 150
    CharCase = ecNormal
    OnInitDialog = ldVnesenInitDialog
    Left = 208
    Top = 64
  end
  object tblStatusGosta: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select STATUS_GOSTA_ID, NAZIV'
      'from STATUS_GOSTA order by STATUS_GOSTA_ID')
    Left = 282
    Top = 64
  end
  object dsStatusGosta: TwwDataSource
    DataSet = tblStatusGosta
    Left = 284
    Top = 118
  end
  object sqlScan: TFDQuery
    OnNewRecord = sqlScanNewRecord
    ConnectionName = 'dbRecepc'
    FetchOptions.AssignedValues = [evItems]
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.KeyFields = 'SCAN_AI'
    SQL.Strings = (
      'select * from SCAN_GOST'
      'where coalesce(OBRAT_ID,:Obrat) :VezaniObrazi_replace'
      'order by NAZIV')
    Left = 34
    Top = 120
    ParamData = <
      item
        Name = 'OBRAT'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'VEZANIOBRAZI_REPLACE'
        ParamType = ptInput
      end>
    object sqlScanSCAN_AI: TFloatField
      FieldName = 'SCAN_AI'
    end
    object sqlScanSCAN_DATUM: TDateTimeField
      FieldName = 'SCAN_DATUM'
    end
    object sqlScanIME: TStringField
      FieldName = 'IME'
      Size = 40
    end
    object sqlScanPRIIMEK: TStringField
      FieldName = 'PRIIMEK'
      Size = 40
    end
    object sqlScanNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 50
    end
    object sqlScanDRZAVA_ID: TStringField
      FieldName = 'DRZAVA_ID'
      Size = 5
    end
    object sqlScanSPOL: TStringField
      FieldName = 'SPOL'
      Size = 5
    end
    object sqlScanDAT_ROJSTVA: TDateTimeField
      FieldName = 'DAT_ROJSTVA'
    end
    object sqlScanKRAJ_ROJSTVA: TStringField
      FieldName = 'KRAJ_ROJSTVA'
      Size = 60
    end
    object sqlScanTIP_OS_DOK: TStringField
      FieldName = 'TIP_OS_DOK'
      Size = 10
    end
    object sqlScanID_OS_DOK: TStringField
      FieldName = 'ID_OS_DOK'
      Size = 15
    end
    object sqlScanDAT_IZD_OS_DOK: TDateTimeField
      FieldName = 'DAT_IZD_OS_DOK'
    end
    object sqlScanDAT_VELJ_OS_DOK: TDateTimeField
      FieldName = 'DAT_VELJ_OS_DOK'
    end
    object sqlScanNAS_ULICA: TStringField
      FieldName = 'NAS_ULICA'
      Size = 30
    end
    object sqlScanNAS_KRAJ: TStringField
      FieldName = 'NAS_KRAJ'
      Size = 30
    end
    object sqlScanOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
      Origin = 'OBRAT_ID'
    end
  end
  object dsScan: TDataSource
    DataSet = sqlScan
    Left = 102
    Top = 118
  end
  object tbl_JS: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select JEZIKOVNA_SKUPINA, NAZIV '
      'from JEZIKOVNA_SKUPINA'
      'where JEZIKOVNA_SKUPINA between 2 and 10')
    Left = 368
    Top = 64
  end
  object ds_JS: TwwDataSource
    DataSet = tbl_JS
    Left = 370
    Top = 118
  end
  object sqlTipSpecifik: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select TIP_SPECIFIK_ID, NAZIV from TIP_SPECIFIK'
      'where coalesce(NEAKTIVNO,'#39'0'#39') <> '#39'1'#39
      'order by TIP_SPECIFIK_ID')
    Left = 130
    Top = 190
  end
  object dsTipSpecifik: TwwDataSource
    DataSet = sqlTipSpecifik
    Left = 130
    Top = 240
  end
  object sqlTipSLH: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select TIP_SLH_ID, NAZIV from TIP_SLH'
      'where coalesce(NEAKTIVNO,'#39'0'#39') <> '#39'1'#39
      'order by TIP_SLH_ID')
    Left = 228
    Top = 190
  end
  object dsTipSLH: TwwDataSource
    DataSet = sqlTipSLH
    Left = 228
    Top = 240
  end
  object sqlTipStalnosti: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select TIP_STALNOSTI_ID, NAZIV from TIP_STALNOSTI'
      'where coalesce(NEAKTIVNO,'#39'0'#39') <> '#39'1'#39
      'order by TIP_STALNOSTI_ID')
    Left = 34
    Top = 192
  end
  object dsTipStalnosti: TwwDataSource
    DataSet = sqlTipStalnosti
    Left = 34
    Top = 242
  end
  object sqlGostObvescanja: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select GO.GOST_ID as St_gosta,'
      '       G.NAZIV as Ime_gosta,'
      '       GO.DATUM as Datum,'
      '       GO.TIP_OBRAZEC as Tip_dokumenta,'
      '       GO.SPOROCILA_PREK,'
      '       coalesce(substr(GO.SPOROCILA_PREK,1,1),'#39'0'#39') as Posta,'
      '       coalesce(substr(GO.SPOROCILA_PREK,2,1),'#39'0'#39') as E_mail,'
      '       coalesce(substr(GO.SPOROCILA_PREK,3,1),'#39'0'#39') as Telefon,'
      '       coalesce(substr(GO.SPOROCILA_PREK,4,1),'#39'0'#39') as SMS,'
      '       coalesce(substr(GO.SPOROCILA_PREK,5,1),'#39'0'#39') as Vrelci,'
      '       O.NAZIV as Oseba'
      'from GOST_OBVESCANJA GO'
      '     inner join GOST G on G.GOST_ID = GO.GOST_ID'
      '     left outer join OSEBJE O on O.OSEBA_ID = GO.OSEBA_ID'
      'where GO.GOST_ID = :gost_id'
      'order by GO.DATUM desc')
    Left = 40
    Top = 304
    ParamData = <
      item
        Name = 'GOST_ID'
        DataType = ftFloat
        ParamType = ptInput
        Value = Null
      end>
    object sqlGostObvescanjaST_GOSTA: TFloatField
      DisplayLabel = #352't gosta'
      FieldName = 'ST_GOSTA'
      Origin = 'ST_GOSTA'
      Required = True
    end
    object sqlGostObvescanjaIME_GOSTA: TStringField
      DisplayLabel = 'Ime gosta'
      FieldName = 'IME_GOSTA'
      Origin = 'IME_GOSTA'
      Required = True
      Size = 50
    end
    object sqlGostObvescanjaDATUM: TDateTimeField
      DisplayLabel = 'Datum'
      FieldName = 'DATUM'
      Origin = 'DATUM'
      Required = True
    end
    object sqlGostObvescanjaTIP_DOKUMENTA: TStringField
      DisplayLabel = 'Tip dokumenta'
      FieldName = 'TIP_DOKUMENTA'
      Origin = 'TIP_DOKUMENTA'
      Size = 1
    end
    object sqlGostObvescanjaSPOROCILA_PREK: TStringField
      FieldName = 'SPOROCILA_PREK'
      Origin = 'SPOROCILA_PREK'
      Size = 5
    end
    object sqlGostObvescanjaPOSTA: TStringField
      DisplayLabel = 'Po'#353'ta'
      FieldName = 'POSTA'
      Origin = 'POSTA'
      Size = 1
    end
    object sqlGostObvescanjaE_MAIL: TStringField
      DisplayLabel = 'E-mail'
      FieldName = 'E_MAIL'
      Origin = 'E_MAIL'
      Size = 1
    end
    object sqlGostObvescanjaTELEFON: TStringField
      DisplayLabel = 'Telefon'
      FieldName = 'TELEFON'
      Origin = 'TELEFON'
      Size = 1
    end
    object sqlGostObvescanjaSMS: TStringField
      FieldName = 'SMS'
      Origin = 'SMS'
      Size = 1
    end
    object sqlGostObvescanjaVRELCI: TStringField
      DisplayLabel = 'Vrelci'
      FieldName = 'VRELCI'
      Origin = 'VRELCI'
      Size = 1
    end
    object sqlGostObvescanjaOSEBA: TStringField
      DisplayLabel = 'Vpisnik'
      FieldName = 'OSEBA'
      Origin = 'OSEBA'
      Size = 50
    end
  end
  object dsGostObvescanja: TDataSource
    DataSet = sqlGostObvescanja
    Left = 152
    Top = 304
  end
  object sqlGO_mssql: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select GO.GOST_ID as St_gosta,'
      '       G.NAZIV as Ime_gosta,'
      '       GO.DATUM as Datum,'
      '       GO.TIP_OBRAZEC as Tip_dokumenta,'
      '       GO.SPOROCILA_PREK,'
      '       coalesce(substring(GO.SPOROCILA_PREK,1,1),'#39'0'#39') as Posta,'
      '       coalesce(substring(GO.SPOROCILA_PREK,2,1),'#39'0'#39') as E_mail,'
      
        '       coalesce(substring(GO.SPOROCILA_PREK,3,1),'#39'0'#39') as Telefon' +
        ','
      '       coalesce(substring(GO.SPOROCILA_PREK,4,1),'#39'0'#39') as SMS,'
      '       coalesce(substring(GO.SPOROCILA_PREK,5,1),'#39'0'#39') as Vrelci,'
      '       O.NAZIV as Oseba'
      'from GOST_OBVESCANJA GO'
      '     inner join GOST G on G.GOST_ID = GO.GOST_ID'
      '     left outer join OSEBJE O on O.OSEBA_ID = GO.OSEBA_ID'
      'where GO.GOST_ID = :gost_id'
      'order by GO.DATUM desc')
    Left = 240
    Top = 304
    ParamData = <
      item
        Name = 'GOST_ID'
        DataType = ftFloat
        ParamType = ptInput
        Value = Null
      end>
  end
  object sqleTur_Gost: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'with'
      '  maxtt as ('
      '    select'
      '      MAX(DAT_VELJ_OD) as DAT_VELJ_OD,'
      '      OBRAT_ID,'
      '      KATEGORIJA_ID'
      '    from CENIK_TT'
      '    where DAT_VELJ_OD < Sysdate'
      '    group by obrat_id, KATEGORIJA_ID'
      '  )'
      'select distinct'
      '  coalesce(PROSTOR.IDNO_AJPES,H.IDNO_AJPES) as "idNO",'
      '  PRIJAVA.PRIJAVA_ID as "zst",'
      '  GOST.IME as "ime",'
      '  GOST.PRIIMEK as "pri",'
      '  case'
      '    when GOST.SPOL = '#39'Z'#39
      '    then '#39'F'#39
      '    else '#39'M'#39
      '  end as "sp",'
      '  GOST.DAT_ROJSTVA as "dtRoj",'
      '  DA.OZNAKA as "drzava",'
      '  GOST.TIP_OS_DOK as "vrstaDok",'
      '  GOST.ID_OS_DOK as "idStDok",'
      '  PRIJAVA.DAT_PRI as "casPrihoda",'
      '  PRIJAVA.DATUM_ODHODA as "casOdhoda",'
      '  TT.TTOBRACUN as "ttObracun",'
      '  coalesce(C_TT.CENA, C_TT2.CENA) as "ttVisina",'
      '  case'
      '    when PRIJAVA.PRIJAVLJEN = '#39'S'#39
      '    then '#39'2'#39
      '    else '#39'1'#39
      '  end as "status",'
      '  case'
      '    when GOST.DATUM_SPREMEMBE > PRIJAVA.DATUM_SPREMEMBE'
      '    then GOST.DATUM_SPREMEMBE'
      '    else PRIJAVA.DATUM_SPREMEMBE'
      '  end as DATUM_SPREMEMBE,'
      '  PRIJAVA.OBRAT_ID,'
      '  TIP_PROSTOR.KATEGORIJA_ID,'
      '  PROSTOR.PROSTOR_ID,'
      '  GOST.GOST_ID'
      'from PRIJAVA'
      'join PREMESTITEV'
      '  on PRIJAVA.PRIJAVA_ID = PREMESTITEV.PRIJAVA_ID'
      '  and PREMESTITEV.VRSTA_PROSTORA = 0'
      '  and PREMESTITEV.VRSTA_STORITVE = 3'
      '  and PREMESTITEV.STATUS = '#39'A'#39
      'join ('
      '  select'
      '    PREMESTITEV.PRIJAVA_ID,'
      '    min(STORITEV.TTOBRACUN) TTOBRACUN'
      '  from PREMESTITEV'
      '  join STORITEV'
      '    on STORITEV.VRSTA_STORITVE = PREMESTITEV.VRSTA_STORITVE'
      '    and STORITEV.STORITEV_ID = PREMESTITEV.STORITEV_ID'
      '    and STORITEV.TTOBRACUN is not null'
      '  where PREMESTITEV.VRSTA_PROSTORA = 0'
      '    and PREMESTITEV.VRSTA_STORITVE = 4'
      '    and PREMESTITEV.STATUS = '#39'A'#39
      '  group by PREMESTITEV.PRIJAVA_ID'
      ') TT'
      '  on PRIJAVA.PRIJAVA_ID = TT.PRIJAVA_ID'
      'left outer join GOST'
      '  on PRIJAVA.GOST_ID = GOST.GOST_ID'
      'left outer join DRZAVA DA'
      '  on coalesce(GOST.DRZAVLJAN_ID,GOST.DRZAVA_ID) = DA.DRZAVA_ID'
      'left outer join PROSTOR'
      '  on PREMESTITEV.TIP_PROSTOR_ID = PROSTOR.TIP_PROSTOR_ID'
      '  and PREMESTITEV.VRSTA_PROSTORA = PROSTOR.VRSTA_PROSTORA'
      '  and PREMESTITEV.PROSTOR_ID = PROSTOR.PROSTOR_ID'
      '  and PREMESTITEV.OBRAT_ID = PROSTOR.OBRAT_ID'
      'left outer join TIP_PROSTOR'
      '  on PREMESTITEV.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID'
      '  and PREMESTITEV.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA'
      'left outer join hotel_strm_kat HSK'
      '  on PRIJAVA.OBRAT_ID = HSK.STR_MESTO_ID'
      '  and TIP_PROSTOR.KATEGORIJA_ID = HSK.KATEGORIJA_ID'
      'left outer join HOTELI H'
      '  on HSK.HOTEL_ID = H.HOTEL_ID'
      'left outer join maxtt m1'
      '  on PRIJAVA.OBRAT_ID = m1.OBRAT_ID'
      '  and TIP_PROSTOR.KATEGORIJA_ID = m1.KATEGORIJA_ID'
      'left outer join CENIK_TT C_TT'
      '  on m1.DAT_VELJ_OD = C_TT.DAT_VELJ_OD'
      '  and m1.OBRAT_ID = C_TT.OBRAT_ID'
      '  and m1.KATEGORIJA_ID = C_TT.KATEGORIJA_ID'
      'left outer join maxtt m2'
      '  on m1.OBRAT_ID is null'
      '  and PRIJAVA.OBRAT_ID = m2.OBRAT_ID'
      '  and m2.KATEGORIJA_ID is null'
      'left outer join CENIK_TT C_TT2'
      '  on m2.DAT_VELJ_OD = C_TT2.DAT_VELJ_OD'
      '  and m2.OBRAT_ID = C_TT2.OBRAT_ID'
      'where PRIJAVA.PRIJAVA_ID = :Prijava_id'
      '')
    Left = 40
    Top = 368
    ParamData = <
      item
        Name = 'PRIJAVA_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object sqleTur_GostidNO: TFloatField
      FieldName = 'idNO'
      Origin = '"idNO"'
    end
    object sqleTur_Gostzst: TFloatField
      FieldName = 'zst'
      Origin = '"zst"'
      Required = True
    end
    object sqleTur_Gostime: TStringField
      FieldName = 'ime'
      Origin = '"ime"'
      Size = 50
    end
    object sqleTur_Gostpri: TStringField
      FieldName = 'pri'
      Origin = '"pri"'
      Size = 50
    end
    object sqleTur_Gostsp: TStringField
      FieldName = 'sp'
      Origin = '"sp"'
      FixedChar = True
      Size = 1
    end
    object sqleTur_GostdtRoj: TDateTimeField
      FieldName = 'dtRoj'
      Origin = '"dtRoj"'
    end
    object sqleTur_Gostdrzava: TStringField
      FieldName = 'drzava'
      Origin = '"drzava"'
      Size = 5
    end
    object sqleTur_GostvrstaDok: TStringField
      FieldName = 'vrstaDok'
      Origin = '"vrstaDok"'
      Size = 2
    end
    object sqleTur_GostidStDok: TStringField
      FieldName = 'idStDok'
      Origin = '"idStDok"'
      Size = 15
    end
    object sqleTur_GostcasPrihoda: TDateTimeField
      FieldName = 'casPrihoda'
      Origin = '"casPrihoda"'
      Required = True
    end
    object sqleTur_GostcasOdhoda: TDateTimeField
      FieldName = 'casOdhoda'
      Origin = '"casOdhoda"'
    end
    object sqleTur_GostttObracun: TFloatField
      FieldName = 'ttObracun'
      Origin = '"ttObracun"'
    end
    object sqleTur_GostttVisina: TFloatField
      FieldName = 'ttVisina'
      Origin = '"ttVisina"'
    end
    object sqleTur_Goststatus: TStringField
      FieldName = 'status'
      Origin = '"status"'
      FixedChar = True
      Size = 1
    end
    object sqleTur_GostDATUM_SPREMEMBE: TDateTimeField
      FieldName = 'DATUM_SPREMEMBE'
      Origin = 'DATUM_SPREMEMBE'
    end
    object sqleTur_GostOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
      Origin = 'OBRAT_ID'
      Required = True
    end
    object sqleTur_GostKATEGORIJA_ID: TFloatField
      FieldName = 'KATEGORIJA_ID'
      Origin = 'KATEGORIJA_ID'
    end
    object sqleTur_GostPROSTOR_ID: TFloatField
      FieldName = 'PROSTOR_ID'
      Origin = 'PROSTOR_ID'
    end
    object sqleTur_GostGOST_ID: TFloatField
      FieldName = 'GOST_ID'
      Origin = 'GOST_ID'
    end
  end
  object sqleTur_Gost_HIT: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'with'
      '  maxtt as ('
      '    select'
      '      MAX(DAT_VELJ_OD) as DAT_VELJ_OD,'
      '      OBRAT_ID,'
      '      KATEGORIJA_ID'
      '    from CENIK_TT'
      '    where DAT_VELJ_OD < Sysdate'
      '    group by obrat_id, KATEGORIJA_ID'
      '  )'
      'select distinct'
      '  coalesce(PROSTOR.IDNO_AJPES,H.IDNO_AJPES) as "idNO",'
      '  PRIJAVA.PRIJAVA_ID as "zst",'
      '  GOST.IME as "ime",'
      '  GOST.PRIIMEK as "pri",'
      '  case'
      '    when GOST.SPOL = '#39'Z'#39
      '    then '#39'F'#39
      '    else '#39'M'#39
      '  end as "sp",'
      '  GOST.DAT_ROJSTVA as "dtRoj",'
      '  DA.OZNAKA as "drzava",'
      
        '  coalesce(KG.TIP_DOKUMENTA_AJPES, GOST.TIP_OS_DOK) as "vrstaDok' +
        '",'
      '  coalesce(KG.STEVILKA_OS_DOK, GOST.ID_OS_DOK) as "idStDok",'
      '  PRIJAVA.DAT_PRI as "casPrihoda",'
      '  PRIJAVA.DATUM_ODHODA as "casOdhoda",'
      '  TT.TTOBRACUN as "ttObracun",'
      '  coalesce(C_TT.CENA, C_TT2.CENA) as "ttVisina",'
      '  case'
      '    when PRIJAVA.PRIJAVLJEN = '#39'S'#39
      '    then '#39'2'#39
      '    else '#39'1'#39
      '  end as "status",'
      '  case'
      '    when GOST.DATUM_SPREMEMBE > PRIJAVA.DATUM_SPREMEMBE'
      '    then GOST.DATUM_SPREMEMBE'
      '    else PRIJAVA.DATUM_SPREMEMBE'
      '  end as DATUM_SPREMEMBE,'
      '  PRIJAVA.OBRAT_ID,'
      '  TIP_PROSTOR.KATEGORIJA_ID,'
      '  PROSTOR.PROSTOR_ID,'
      '  GOST.GOST_ID'
      'from PRIJAVA'
      'join PREMESTITEV'
      '  on PRIJAVA.PRIJAVA_ID = PREMESTITEV.PRIJAVA_ID'
      '  and PREMESTITEV.VRSTA_PROSTORA = 0'
      '  and PREMESTITEV.VRSTA_STORITVE = 3'
      '  and PREMESTITEV.STATUS = '#39'A'#39
      'join ('
      '  select'
      '    PREMESTITEV.PRIJAVA_ID,'
      '    min(STORITEV.TTOBRACUN) TTOBRACUN'
      '  from PREMESTITEV'
      '  join STORITEV'
      '    on STORITEV.VRSTA_STORITVE = PREMESTITEV.VRSTA_STORITVE'
      '    and STORITEV.STORITEV_ID = PREMESTITEV.STORITEV_ID'
      '    and STORITEV.TTOBRACUN is not null'
      '  where PREMESTITEV.VRSTA_PROSTORA = 0'
      '    and PREMESTITEV.VRSTA_STORITVE = 4'
      '    and PREMESTITEV.STATUS = '#39'A'#39
      '  group by PREMESTITEV.PRIJAVA_ID'
      ') TT'
      '  on PRIJAVA.PRIJAVA_ID = TT.PRIJAVA_ID'
      'left outer join GOST'
      '  on PRIJAVA.GOST_ID = GOST.GOST_ID'
      'left outer join IR.V_ROS_KNJIGA_GOSTOV KG'
      '  on GOST.GOST_ID = KG.ID_GOSTA'
      'left outer join DRZAVA DA'
      '  on coalesce(GOST.DRZAVLJAN_ID,GOST.DRZAVA_ID) = DA.DRZAVA_ID'
      'left outer join PROSTOR'
      '  on PREMESTITEV.TIP_PROSTOR_ID = PROSTOR.TIP_PROSTOR_ID'
      '  and PREMESTITEV.VRSTA_PROSTORA = PROSTOR.VRSTA_PROSTORA'
      '  and PREMESTITEV.PROSTOR_ID = PROSTOR.PROSTOR_ID'
      '  and PREMESTITEV.OBRAT_ID = PROSTOR.OBRAT_ID'
      'left outer join TIP_PROSTOR'
      '  on PREMESTITEV.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID'
      '  and PREMESTITEV.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA'
      'left outer join hotel_strm_kat HSK'
      '  on PRIJAVA.OBRAT_ID = HSK.STR_MESTO_ID'
      '  and TIP_PROSTOR.KATEGORIJA_ID = HSK.KATEGORIJA_ID'
      'left outer join HOTELI H'
      '  on HSK.HOTEL_ID = H.HOTEL_ID'
      'left outer join maxtt m1'
      '  on PRIJAVA.OBRAT_ID = m1.OBRAT_ID'
      '  and TIP_PROSTOR.KATEGORIJA_ID = m1.KATEGORIJA_ID'
      'left outer join CENIK_TT C_TT'
      '  on m1.DAT_VELJ_OD = C_TT.DAT_VELJ_OD'
      '  and m1.OBRAT_ID = C_TT.OBRAT_ID'
      '  and m1.KATEGORIJA_ID = C_TT.KATEGORIJA_ID'
      'left outer join maxtt m2'
      '  on m1.OBRAT_ID is null'
      '  and PRIJAVA.OBRAT_ID = m2.OBRAT_ID'
      '  and m2.KATEGORIJA_ID is null'
      'left outer join CENIK_TT C_TT2'
      '  on m2.DAT_VELJ_OD = C_TT2.DAT_VELJ_OD'
      '  and m2.OBRAT_ID = C_TT2.OBRAT_ID'
      'where PRIJAVA.PRIJAVA_ID = :Prijava_id'
      '')
    Left = 40
    Top = 416
    ParamData = <
      item
        Name = 'PRIJAVA_ID'
        ParamType = ptInput
      end>
  end
  object sqleTur_Insert_KG: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'insert into KNJIGA_GOSTOV'
      
        '(IDNO, ZST, IME, PRI, SP, DTROJ, DRZAVA, VRSTADOK, IDSTDOK, CASP' +
        'RIHODA, CASODHODA, TTOBRACUN, TTVISINA, STATUS, OBRAT_ID, KATEGO' +
        'RIJA_ID, PROSTOR_ID, PRIJAVA_ID, GOST_ID, DATUM_SPREMEMBE)'
      'with'
      '  maxtt as ('
      '    select'
      '      MAX(DAT_VELJ_OD) as DAT_VELJ_OD,'
      '      OBRAT_ID,'
      '      KATEGORIJA_ID'
      '    from CENIK_TT'
      '    where DAT_VELJ_OD < SysDate'
      '    group by obrat_id, KATEGORIJA_ID'
      '  )'
      'select distinct'
      '  coalesce(PROSTOR.IDNO_AJPES,H.IDNO_AJPES) as "idNO",'
      '  coalesce(MaxZSt.Max_ZST, PRIJAVA.PRIJAVA_ID) as "zst",'
      '  GOST.IME as "ime",'
      '  GOST.PRIIMEK as "pri",'
      '  case'
      '    when GOST.SPOL = '#39'Z'#39
      '    then '#39'F'#39
      '    else '#39'M'#39
      '  end as "sp",'
      '  GOST.DAT_ROJSTVA as "dtRoj",'
      '  DA.OZNAKA as "drzava",'
      '  GOST.TIP_OS_DOK as "vrstaDok",'
      '  GOST.ID_OS_DOK as "idStDok",'
      '  case when :Novi = 1'
      '  then case when PRIJAVA.DAT_PRI < SysDate-0.5'
      '       then SysDate'
      '       else PRIJAVA.DAT_PRI end'
      '  else SysDate'
      '  end as "casPrihoda",'
      '  case when PRIJAVA.DATUM_ODHODA < SysDate'
      '       then SysDate+0.00001'
      '       else PRIJAVA.DATUM_ODHODA end as "casOdhoda",'
      '  TT.TTOBRACUN as "ttObracun",'
      '  coalesce(C_TT.CENA, C_TT2.CENA) as "ttVisina",'
      '  case'
      '    when PRIJAVA.PRIJAVLJEN = '#39'S'#39
      '    then '#39'2'#39
      '    else '#39'1'#39
      '  end as "status",'
      '  PRIJAVA.OBRAT_ID,'
      '  TIP_PROSTOR.KATEGORIJA_ID,'
      '  PROSTOR.PROSTOR_ID,'
      '  PRIJAVA.PRIJAVA_ID,'
      '  GOST.GOST_ID,'
      '  SysDate as DATUM_SPREMEMBE'
      'from PRIJAVA'
      'join PREMESTITEV'
      '  on PRIJAVA.PRIJAVA_ID = PREMESTITEV.PRIJAVA_ID'
      '  and PREMESTITEV.VRSTA_PROSTORA = 0'
      '  and PREMESTITEV.VRSTA_STORITVE = 3'
      '  and PREMESTITEV.STATUS = '#39'A'#39
      'join ('
      '  select'
      '    PREMESTITEV.PRIJAVA_ID,'
      '    min(STORITEV.TTOBRACUN) TTOBRACUN'
      '  from PREMESTITEV'
      '  join STORITEV'
      '    on STORITEV.VRSTA_STORITVE = PREMESTITEV.VRSTA_STORITVE'
      '    and STORITEV.STORITEV_ID = PREMESTITEV.STORITEV_ID'
      '    and STORITEV.TTOBRACUN is not null'
      '  where PREMESTITEV.VRSTA_PROSTORA = 0'
      '    and PREMESTITEV.VRSTA_STORITVE = 4'
      '    and PREMESTITEV.STATUS = '#39'A'#39
      '  group by PREMESTITEV.PRIJAVA_ID'
      ') TT'
      '  on PRIJAVA.PRIJAVA_ID = TT.PRIJAVA_ID'
      'left outer join GOST'
      '  on PRIJAVA.GOST_ID = GOST.GOST_ID'
      'left outer join DRZAVA DA'
      '  on coalesce(GOST.DRZAVLJAN_ID,GOST.DRZAVA_ID) = DA.DRZAVA_ID'
      'left outer join PROSTOR'
      '  on PREMESTITEV.TIP_PROSTOR_ID = PROSTOR.TIP_PROSTOR_ID'
      '  and PREMESTITEV.VRSTA_PROSTORA = PROSTOR.VRSTA_PROSTORA'
      '  and PREMESTITEV.PROSTOR_ID = PROSTOR.PROSTOR_ID'
      '  and PREMESTITEV.OBRAT_ID = PROSTOR.OBRAT_ID'
      'left outer join TIP_PROSTOR'
      '  on PREMESTITEV.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID'
      '  and PREMESTITEV.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA'
      'left outer join hotel_strm_kat HSK'
      '  on PRIJAVA.OBRAT_ID = HSK.STR_MESTO_ID'
      '  and TIP_PROSTOR.KATEGORIJA_ID = HSK.KATEGORIJA_ID'
      'left outer join HOTELI H'
      '  on HSK.HOTEL_ID = H.HOTEL_ID'
      'left outer join maxtt m1'
      '  on PRIJAVA.OBRAT_ID = m1.OBRAT_ID'
      '  and TIP_PROSTOR.KATEGORIJA_ID = m1.KATEGORIJA_ID'
      'left outer join CENIK_TT C_TT'
      '  on m1.DAT_VELJ_OD = C_TT.DAT_VELJ_OD'
      '  and m1.OBRAT_ID = C_TT.OBRAT_ID'
      '  and m1.KATEGORIJA_ID = C_TT.KATEGORIJA_ID'
      'left outer join maxtt m2'
      '  on m1.OBRAT_ID is null'
      '  and PRIJAVA.OBRAT_ID = m2.OBRAT_ID'
      '  and m2.KATEGORIJA_ID is null'
      'left outer join CENIK_TT C_TT2'
      '  on m2.DAT_VELJ_OD = C_TT2.DAT_VELJ_OD'
      '  and m2.OBRAT_ID = C_TT2.OBRAT_ID'
      
        'left outer join (select IDNO, Max(zst)+1 Max_ZST from KNJIGA_GOS' +
        'TOV group by IDNO) MaxZSt'
      '  on MaxZSt.IDNO = coalesce(PROSTOR.IDNO_AJPES,H.IDNO_AJPES)'
      'where PRIJAVA.PRIJAVA_ID = :Prijava_id')
    Left = 216
    Top = 368
    ParamData = <
      item
        Name = 'NOVI'
        ParamType = ptInput
      end
      item
        Name = 'PRIJAVA_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
  end
  object sqleTur_Insert_KG_save_maxZST: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'insert into KNJIGA_GOSTOV'
      
        '(IDNO, ZST, IME, PRI, SP, DTROJ, DRZAVA, VRSTADOK, IDSTDOK, CASP' +
        'RIHODA, CASODHODA, TTOBRACUN, TTVISINA, STATUS, OBRAT_ID, KATEGO' +
        'RIJA_ID, PROSTOR_ID, PRIJAVA_ID, GOST_ID, DATUM_SPREMEMBE)'
      'with'
      '  maxtt as ('
      '    select'
      '      MAX(DAT_VELJ_OD) as DAT_VELJ_OD,'
      '      OBRAT_ID,'
      '      KATEGORIJA_ID'
      '    from CENIK_TT'
      '    where DAT_VELJ_OD < Sysdate'
      '    group by obrat_id, KATEGORIJA_ID'
      '  )'
      'select distinct'
      '  coalesce(PROSTOR.IDNO_AJPES,H.IDNO_AJPES) as "idNO",'
      '  coalesce(MaxZSt.Max_ZST, PRIJAVA.PRIJAVA_ID) as "zst",'
      '  GOST.IME as "ime",'
      '  GOST.PRIIMEK as "pri",'
      '  case'
      '    when GOST.SPOL = '#39'Z'#39
      '    then '#39'F'#39
      '    else '#39'M'#39
      '  end as "sp",'
      '  GOST.DAT_ROJSTVA as "dtRoj",'
      '  DA.OZNAKA as "drzava",'
      '  GOST.TIP_OS_DOK as "vrstaDok",'
      '  GOST.ID_OS_DOK as "idStDok",'
      '  :Now as "casPrihoda",'
      '  PRIJAVA.DATUM_ODHODA as "casOdhoda",'
      '  TT.TTOBRACUN as "ttObracun",'
      '  coalesce(C_TT.CENA, C_TT2.CENA) as "ttVisina",'
      '  case'
      '    when PRIJAVA.PRIJAVLJEN = '#39'S'#39
      '    then '#39'2'#39
      '    else '#39'1'#39
      '  end as "status",'
      '  PRIJAVA.OBRAT_ID,'
      '  TIP_PROSTOR.KATEGORIJA_ID,'
      '  PROSTOR.PROSTOR_ID,'
      '  PRIJAVA.PRIJAVA_ID,'
      '  GOST.GOST_ID,'
      '  :Now as DATUM_SPREMEMBE'
      'from PRIJAVA'
      'join PREMESTITEV'
      '  on PRIJAVA.PRIJAVA_ID = PREMESTITEV.PRIJAVA_ID'
      '  and PREMESTITEV.VRSTA_PROSTORA = 0'
      '  and PREMESTITEV.VRSTA_STORITVE = 3'
      '  and PREMESTITEV.STATUS = '#39'A'#39
      'join ('
      '  select'
      '    PREMESTITEV.PRIJAVA_ID,'
      '    STORITEV.TTOBRACUN'
      '  from PREMESTITEV'
      '  join STORITEV'
      '    on STORITEV.VRSTA_STORITVE = PREMESTITEV.VRSTA_STORITVE'
      '    and STORITEV.STORITEV_ID = PREMESTITEV.STORITEV_ID'
      '    and STORITEV.TTOBRACUN is not null'
      '  where PREMESTITEV.VRSTA_PROSTORA = 0'
      '    and PREMESTITEV.VRSTA_STORITVE = 4'
      '    and PREMESTITEV.STATUS = '#39'A'#39
      ') TT'
      '  on PRIJAVA.PRIJAVA_ID = TT.PRIJAVA_ID'
      'left outer join GOST'
      '  on PRIJAVA.GOST_ID = GOST.GOST_ID'
      'left outer join DRZAVA DA'
      '  on coalesce(GOST.DRZAVLJAN_ID,GOST.DRZAVA_ID) = DA.DRZAVA_ID'
      'left outer join PROSTOR'
      '  on PREMESTITEV.TIP_PROSTOR_ID = PROSTOR.TIP_PROSTOR_ID'
      '  and PREMESTITEV.VRSTA_PROSTORA = PROSTOR.VRSTA_PROSTORA'
      '  and PREMESTITEV.PROSTOR_ID = PROSTOR.PROSTOR_ID'
      '  and PREMESTITEV.OBRAT_ID = PROSTOR.OBRAT_ID'
      'left outer join TIP_PROSTOR'
      '  on PREMESTITEV.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID'
      '  and PREMESTITEV.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA'
      'left outer join hotel_strm_kat HSK'
      '  on PRIJAVA.OBRAT_ID = HSK.STR_MESTO_ID'
      '  and TIP_PROSTOR.KATEGORIJA_ID = HSK.KATEGORIJA_ID'
      'left outer join HOTELI H'
      '  on HSK.HOTEL_ID = H.HOTEL_ID'
      'left outer join maxtt m1'
      '  on PRIJAVA.OBRAT_ID = m1.OBRAT_ID'
      '  and TIP_PROSTOR.KATEGORIJA_ID = m1.KATEGORIJA_ID'
      'left outer join CENIK_TT C_TT'
      '  on m1.DAT_VELJ_OD = C_TT.DAT_VELJ_OD'
      '  and m1.OBRAT_ID = C_TT.OBRAT_ID'
      '  and m1.KATEGORIJA_ID = C_TT.KATEGORIJA_ID'
      'left outer join maxtt m2'
      '  on m1.OBRAT_ID is null'
      '  and PRIJAVA.OBRAT_ID = m2.OBRAT_ID'
      '  and m2.KATEGORIJA_ID is null'
      'left outer join CENIK_TT C_TT2'
      '  on m2.DAT_VELJ_OD = C_TT2.DAT_VELJ_OD'
      '  and m2.OBRAT_ID = C_TT2.OBRAT_ID'
      
        'left outer join (select IDNO, Max(zst)+1 Max_ZST from KNJIGA_GOS' +
        'TOV group by IDNO) MaxZSt'
      '  on MaxZSt.IDNO = coalesce(PROSTOR.IDNO_AJPES,H.IDNO_AJPES)'
      'where PRIJAVA.PRIJAVA_ID = :Prijava_id'
      '')
    Left = 216
    Top = 536
    ParamData = <
      item
        Name = 'NOW'
        ParamType = ptInput
      end
      item
        Name = 'PRIJAVA_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
  end
  object sqleTur_KG: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'select Cast(kg_ai as float) as KG_AI,'
      
        '       IDNO, ZST, IME, PRI, SP, DTROJ, DRZAVA, VRSTADOK, IDSTDOK' +
        ', CASPRIHODA, CASODHODA, TTOBRACUN, TTVISINA, STATUS,'
      
        '       OBRAT_ID, KATEGORIJA_ID, PROSTOR_ID, PRIJAVA_ID, GOST_ID,' +
        ' POSLANO'
      'from KNJIGA_GOSTOV'
      'where PRIJAVA_ID = :Prijava_id'
      'order by CASPRIHODA')
    Left = 320
    Top = 368
    ParamData = <
      item
        Name = 'PRIJAVA_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object sqleTur_KGKG_AI: TFloatField
      FieldName = 'KG_AI'
      Origin = 'KG_AI'
      Required = True
    end
    object sqleTur_KGIDNO: TFloatField
      FieldName = 'IDNO'
      Origin = 'IDNO'
      Required = True
    end
    object sqleTur_KGZST: TFloatField
      FieldName = 'ZST'
      Origin = 'ZST'
      Required = True
    end
    object sqleTur_KGIME: TStringField
      FieldName = 'IME'
      Origin = 'IME'
      Size = 40
    end
    object sqleTur_KGPRI: TStringField
      FieldName = 'PRI'
      Origin = 'PRI'
      Size = 40
    end
    object sqleTur_KGSP: TStringField
      FieldName = 'SP'
      Origin = 'SP'
      Size = 1
    end
    object sqleTur_KGDTROJ: TDateTimeField
      FieldName = 'DTROJ'
      Origin = 'DTROJ'
    end
    object sqleTur_KGDRZAVA: TStringField
      FieldName = 'DRZAVA'
      Origin = 'DRZAVA'
      Size = 5
    end
    object sqleTur_KGVRSTADOK: TStringField
      FieldName = 'VRSTADOK'
      Origin = 'VRSTADOK'
      Size = 2
    end
    object sqleTur_KGIDSTDOK: TStringField
      FieldName = 'IDSTDOK'
      Origin = 'IDSTDOK'
      Size = 25
    end
    object sqleTur_KGCASPRIHODA: TDateTimeField
      FieldName = 'CASPRIHODA'
      Origin = 'CASPRIHODA'
    end
    object sqleTur_KGCASODHODA: TDateTimeField
      FieldName = 'CASODHODA'
      Origin = 'CASODHODA'
    end
    object sqleTur_KGTTOBRACUN: TFloatField
      FieldName = 'TTOBRACUN'
      Origin = 'TTOBRACUN'
    end
    object sqleTur_KGTTVISINA: TFloatField
      FieldName = 'TTVISINA'
      Origin = 'TTVISINA'
    end
    object sqleTur_KGSTATUS: TStringField
      FieldName = 'STATUS'
      Origin = 'STATUS'
      FixedChar = True
      Size = 1
    end
    object sqleTur_KGOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
      Origin = 'OBRAT_ID'
    end
    object sqleTur_KGKATEGORIJA_ID: TFloatField
      FieldName = 'KATEGORIJA_ID'
      Origin = 'KATEGORIJA_ID'
    end
    object sqleTur_KGPROSTOR_ID: TFloatField
      FieldName = 'PROSTOR_ID'
      Origin = 'PROSTOR_ID'
    end
    object sqleTur_KGPRIJAVA_ID: TFloatField
      FieldName = 'PRIJAVA_ID'
      Origin = 'PRIJAVA_ID'
    end
    object sqleTur_KGGOST_ID: TFloatField
      FieldName = 'GOST_ID'
      Origin = 'GOST_ID'
    end
    object sqleTur_KGPOSLANO: TDateTimeField
      FieldName = 'POSLANO'
      Origin = 'POSLANO'
    end
  end
  object sqleTur_Gost_mssql: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'with'
      '  maxtt as ('
      '    select'
      '      MAX(DAT_VELJ_OD) as DAT_VELJ_OD,'
      '      OBRAT_ID,'
      '      KATEGORIJA_ID'
      '    from CENIK_TT'
      '    where DAT_VELJ_OD < getDate()'
      '    group by obrat_id, KATEGORIJA_ID'
      '  )'
      'select distinct'
      '  coalesce(PROSTOR.IDNO_AJPES,H.IDNO_AJPES) as "idNO",'
      '  PRIJAVA.PRIJAVA_ID as "zst",'
      '  GOST.IME as "ime",'
      '  GOST.PRIIMEK as "pri",'
      '  case'
      '    when GOST.SPOL = '#39'Z'#39
      '    then '#39'F'#39
      '    else '#39'M'#39
      '  end as "sp",'
      '  GOST.DAT_ROJSTVA as "dtRoj",'
      '  DA.OZNAKA as "drzava",'
      '  GOST.TIP_OS_DOK as "vrstaDok",'
      '  GOST.ID_OS_DOK as "idStDok",'
      '  PRIJAVA.DAT_PRI as "casPrihoda",'
      '  PRIJAVA.DATUM_ODHODA as "casOdhoda",'
      '  TT.TTOBRACUN as "ttObracun",'
      '  coalesce(C_TT.CENA, C_TT2.CENA) as "ttVisina",'
      '  case'
      '    when PRIJAVA.PRIJAVLJEN = '#39'S'#39
      '    then '#39'2'#39
      '    else '#39'1'#39
      '  end as "status",'
      '  case'
      '    when GOST.DATUM_SPREMEMBE > PRIJAVA.DATUM_SPREMEMBE'
      '    then GOST.DATUM_SPREMEMBE'
      '    else PRIJAVA.DATUM_SPREMEMBE'
      '  end as DATUM_SPREMEMBE,'
      '  PRIJAVA.OBRAT_ID,'
      '  TIP_PROSTOR.KATEGORIJA_ID,'
      '  PROSTOR.PROSTOR_ID,'
      '  GOST.GOST_ID'
      'from PRIJAVA'
      'join PREMESTITEV'
      '  on PRIJAVA.PRIJAVA_ID = PREMESTITEV.PRIJAVA_ID'
      '  and PREMESTITEV.VRSTA_PROSTORA = 0'
      '  and PREMESTITEV.VRSTA_STORITVE = 3'
      '  and PREMESTITEV.STATUS = '#39'A'#39
      'join ('
      '  select'
      '    PREMESTITEV.PRIJAVA_ID,'
      '    min(STORITEV.TTOBRACUN) TTOBRACUN'
      '  from PREMESTITEV'
      '  join STORITEV'
      '    on STORITEV.VRSTA_STORITVE = PREMESTITEV.VRSTA_STORITVE'
      '    and STORITEV.STORITEV_ID = PREMESTITEV.STORITEV_ID'
      '    and STORITEV.TTOBRACUN is not null'
      '  where PREMESTITEV.VRSTA_PROSTORA = 0'
      '    and PREMESTITEV.VRSTA_STORITVE = 4'
      '    and PREMESTITEV.STATUS = '#39'A'#39
      '  group by PREMESTITEV.PRIJAVA_ID'
      ') TT'
      '  on PRIJAVA.PRIJAVA_ID = TT.PRIJAVA_ID'
      'left outer join GOST'
      '  on PRIJAVA.GOST_ID = GOST.GOST_ID'
      'left outer join DRZAVA DA'
      '  on coalesce(GOST.DRZAVLJAN_ID,GOST.DRZAVA_ID) = DA.DRZAVA_ID'
      'left outer join PROSTOR'
      '  on PREMESTITEV.TIP_PROSTOR_ID = PROSTOR.TIP_PROSTOR_ID'
      '  and PREMESTITEV.VRSTA_PROSTORA = PROSTOR.VRSTA_PROSTORA'
      '  and PREMESTITEV.PROSTOR_ID = PROSTOR.PROSTOR_ID'
      '  and PREMESTITEV.OBRAT_ID = PROSTOR.OBRAT_ID'
      'left outer join TIP_PROSTOR'
      '  on PREMESTITEV.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID'
      '  and PREMESTITEV.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA'
      'left outer join hotel_strm_kat HSK'
      '  on PRIJAVA.OBRAT_ID = HSK.STR_MESTO_ID'
      '  and TIP_PROSTOR.KATEGORIJA_ID = HSK.KATEGORIJA_ID'
      'left outer join HOTELI H'
      '  on HSK.HOTEL_ID = H.HOTEL_ID'
      'left outer join maxtt m1'
      '  on PRIJAVA.OBRAT_ID = m1.OBRAT_ID'
      '  and TIP_PROSTOR.KATEGORIJA_ID = m1.KATEGORIJA_ID'
      'left outer join CENIK_TT C_TT'
      '  on m1.DAT_VELJ_OD = C_TT.DAT_VELJ_OD'
      '  and m1.OBRAT_ID = C_TT.OBRAT_ID'
      '  and m1.KATEGORIJA_ID = C_TT.KATEGORIJA_ID'
      'left outer join maxtt m2'
      '  on m1.OBRAT_ID is null'
      '  and PRIJAVA.OBRAT_ID = m2.OBRAT_ID'
      '  and m2.KATEGORIJA_ID is null'
      'left outer join CENIK_TT C_TT2'
      '  on m2.DAT_VELJ_OD = C_TT2.DAT_VELJ_OD'
      '  and m2.OBRAT_ID = C_TT2.OBRAT_ID'
      'where PRIJAVA.PRIJAVA_ID = :Prijava_id'
      '')
    Left = 40
    Top = 480
    ParamData = <
      item
        Name = 'PRIJAVA_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object FloatField1: TFloatField
      FieldName = 'idNO'
      Origin = '"idNO"'
    end
    object FloatField2: TFloatField
      FieldName = 'zst'
      Origin = '"zst"'
      Required = True
    end
    object StringField1: TStringField
      FieldName = 'ime'
      Origin = '"ime"'
      Size = 50
    end
    object StringField2: TStringField
      FieldName = 'pri'
      Origin = '"pri"'
      Size = 50
    end
    object StringField3: TStringField
      FieldName = 'sp'
      Origin = '"sp"'
      FixedChar = True
      Size = 1
    end
    object DateTimeField1: TDateTimeField
      FieldName = 'dtRoj'
      Origin = '"dtRoj"'
    end
    object StringField4: TStringField
      FieldName = 'drzava'
      Origin = '"drzava"'
      Size = 5
    end
    object StringField5: TStringField
      FieldName = 'vrstaDok'
      Origin = '"vrstaDok"'
      Size = 2
    end
    object StringField6: TStringField
      FieldName = 'idStDok'
      Origin = '"idStDok"'
      Size = 15
    end
    object DateTimeField2: TDateTimeField
      FieldName = 'casPrihoda'
      Origin = '"casPrihoda"'
      Required = True
    end
    object DateTimeField3: TDateTimeField
      FieldName = 'casOdhoda'
      Origin = '"casOdhoda"'
    end
    object FloatField3: TFloatField
      FieldName = 'ttObracun'
      Origin = '"ttObracun"'
    end
    object FloatField4: TFloatField
      FieldName = 'ttVisina'
      Origin = '"ttVisina"'
    end
    object StringField7: TStringField
      FieldName = 'status'
      Origin = '"status"'
      FixedChar = True
      Size = 1
    end
    object DateTimeField4: TDateTimeField
      FieldName = 'DATUM_SPREMEMBE'
      Origin = 'DATUM_SPREMEMBE'
    end
    object FloatField5: TFloatField
      FieldName = 'OBRAT_ID'
      Origin = 'OBRAT_ID'
      Required = True
    end
    object FloatField6: TFloatField
      FieldName = 'KATEGORIJA_ID'
      Origin = 'KATEGORIJA_ID'
    end
    object FloatField7: TFloatField
      FieldName = 'PROSTOR_ID'
      Origin = 'PROSTOR_ID'
    end
    object FloatField8: TFloatField
      FieldName = 'GOST_ID'
      Origin = 'GOST_ID'
    end
  end
  object sqleTur_Insert_KG_mssql: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'with'
      '  maxtt as ('
      '    select'
      '      MAX(DAT_VELJ_OD) as DAT_VELJ_OD,'
      '      OBRAT_ID,'
      '      KATEGORIJA_ID'
      '    from CENIK_TT'
      '    where DAT_VELJ_OD < GetDate()'
      '    group by obrat_id, KATEGORIJA_ID'
      '  )'
      'insert into KNJIGA_GOSTOV'
      
        '(IDNO, ZST, IME, PRI, SP, DTROJ, DRZAVA, VRSTADOK, IDSTDOK, CASP' +
        'RIHODA, CASODHODA, TTOBRACUN, TTVISINA, STATUS, OBRAT_ID, KATEGO' +
        'RIJA_ID, PROSTOR_ID, PRIJAVA_ID, GOST_ID, DATUM_SPREMEMBE)'
      'select distinct'
      '  coalesce(PROSTOR.IDNO_AJPES,H.IDNO_AJPES) as "idNO",'
      '  coalesce(MaxZSt.Max_ZST, PRIJAVA.PRIJAVA_ID) as "zst",'
      '  GOST.IME as "ime",'
      '  GOST.PRIIMEK as "pri",'
      '  case'
      '    when GOST.SPOL = '#39'Z'#39
      '    then '#39'F'#39
      '    else '#39'M'#39
      '  end as "sp",'
      '  GOST.DAT_ROJSTVA as "dtRoj",'
      '  DA.OZNAKA as "drzava",'
      '  GOST.TIP_OS_DOK as "vrstaDok",'
      '  GOST.ID_OS_DOK as "idStDok",'
      '  case when :Novi = 1'
      '  then case when PRIJAVA.DAT_PRI < GetDate()-0.5'
      '       then GetDate()'
      '       else PRIJAVA.DAT_PRI end'
      '  else GetDate()'
      '  end as "casPrihoda",'
      '  case when PRIJAVA.DATUM_ODHODA < GetDate()'
      '       then GetDate()+0.00001'
      '       else PRIJAVA.DATUM_ODHODA end as "casOdhoda",'
      '  TT.TTOBRACUN as "ttObracun",'
      '  coalesce(C_TT.CENA, C_TT2.CENA) as "ttVisina",'
      '  case'
      '    when PRIJAVA.PRIJAVLJEN = '#39'S'#39
      '    then '#39'2'#39
      '    else '#39'1'#39
      '  end as "status",'
      '  PRIJAVA.OBRAT_ID,'
      '  TIP_PROSTOR.KATEGORIJA_ID,'
      '  PROSTOR.PROSTOR_ID,'
      '  PRIJAVA.PRIJAVA_ID,'
      '  GOST.GOST_ID,'
      '  GetDate() as DATUM_SPREMEMBE'
      'from PRIJAVA'
      'join PREMESTITEV'
      '  on PRIJAVA.PRIJAVA_ID = PREMESTITEV.PRIJAVA_ID'
      '  and PREMESTITEV.VRSTA_PROSTORA = 0'
      '  and PREMESTITEV.VRSTA_STORITVE = 3'
      '  and PREMESTITEV.STATUS = '#39'A'#39
      'join ('
      '  select'
      '    PREMESTITEV.PRIJAVA_ID,'
      '    min(STORITEV.TTOBRACUN) TTOBRACUN'
      '  from PREMESTITEV'
      '  join STORITEV'
      '    on STORITEV.VRSTA_STORITVE = PREMESTITEV.VRSTA_STORITVE'
      '    and STORITEV.STORITEV_ID = PREMESTITEV.STORITEV_ID'
      '    and STORITEV.TTOBRACUN is not null'
      '  where PREMESTITEV.VRSTA_PROSTORA = 0'
      '    and PREMESTITEV.VRSTA_STORITVE = 4'
      '    and PREMESTITEV.STATUS = '#39'A'#39
      '  group by PREMESTITEV.PRIJAVA_ID'
      ') TT'
      '  on PRIJAVA.PRIJAVA_ID = TT.PRIJAVA_ID'
      'left outer join GOST'
      '  on PRIJAVA.GOST_ID = GOST.GOST_ID'
      'left outer join DRZAVA DA'
      '  on coalesce(GOST.DRZAVLJAN_ID,GOST.DRZAVA_ID) = DA.DRZAVA_ID'
      'left outer join PROSTOR'
      '  on PREMESTITEV.TIP_PROSTOR_ID = PROSTOR.TIP_PROSTOR_ID'
      '  and PREMESTITEV.VRSTA_PROSTORA = PROSTOR.VRSTA_PROSTORA'
      '  and PREMESTITEV.PROSTOR_ID = PROSTOR.PROSTOR_ID'
      '  and PREMESTITEV.OBRAT_ID = PROSTOR.OBRAT_ID'
      'left outer join TIP_PROSTOR'
      '  on PREMESTITEV.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID'
      '  and PREMESTITEV.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA'
      'left outer join hotel_strm_kat HSK'
      '  on PRIJAVA.OBRAT_ID = HSK.STR_MESTO_ID'
      '  and TIP_PROSTOR.KATEGORIJA_ID = HSK.KATEGORIJA_ID'
      'left outer join HOTELI H'
      '  on HSK.HOTEL_ID = H.HOTEL_ID'
      'left outer join maxtt m1'
      '  on PRIJAVA.OBRAT_ID = m1.OBRAT_ID'
      '  and TIP_PROSTOR.KATEGORIJA_ID = m1.KATEGORIJA_ID'
      'left outer join CENIK_TT C_TT'
      '  on m1.DAT_VELJ_OD = C_TT.DAT_VELJ_OD'
      '  and m1.OBRAT_ID = C_TT.OBRAT_ID'
      '  and m1.KATEGORIJA_ID = C_TT.KATEGORIJA_ID'
      'left outer join maxtt m2'
      '  on m1.OBRAT_ID is null'
      '  and PRIJAVA.OBRAT_ID = m2.OBRAT_ID'
      '  and m2.KATEGORIJA_ID is null'
      'left outer join CENIK_TT C_TT2'
      '  on m2.DAT_VELJ_OD = C_TT2.DAT_VELJ_OD'
      '  and m2.OBRAT_ID = C_TT2.OBRAT_ID'
      
        'left outer join (select IDNO, Max(zst)+1 Max_ZST from KNJIGA_GOS' +
        'TOV group by IDNO) MaxZSt'
      '  on MaxZSt.IDNO = coalesce(PROSTOR.IDNO_AJPES,H.IDNO_AJPES)'
      'where PRIJAVA.PRIJAVA_ID = :Prijava_id')
    Left = 216
    Top = 416
    ParamData = <
      item
        Name = 'NOVI'
        ParamType = ptInput
      end
      item
        Name = 'PRIJAVA_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
  end
  object sqleTur_Insert_KG_HIT: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'insert into KNJIGA_GOSTOV'
      
        '(IDNO, ZST, IME, PRI, SP, DTROJ, DRZAVA, VRSTADOK, IDSTDOK, CASP' +
        'RIHODA, CASODHODA, TTOBRACUN, TTVISINA, STATUS, OBRAT_ID, KATEGO' +
        'RIJA_ID, PROSTOR_ID, PRIJAVA_ID, GOST_ID, DATUM_SPREMEMBE)'
      'with'
      '  maxtt as ('
      '    select'
      '      MAX(DAT_VELJ_OD) as DAT_VELJ_OD,'
      '      OBRAT_ID,'
      '      KATEGORIJA_ID'
      '    from CENIK_TT'
      '    where DAT_VELJ_OD < SysDate'
      '    group by obrat_id, KATEGORIJA_ID'
      '  )'
      'select distinct'
      '  coalesce(PROSTOR.IDNO_AJPES,H.IDNO_AJPES) as "idNO",'
      '  coalesce(MaxZSt.Max_ZST, PRIJAVA.PRIJAVA_ID) as "zst",'
      '  GOST.IME as "ime",'
      '  GOST.PRIIMEK as "pri",'
      '  case'
      '    when GOST.SPOL = '#39'Z'#39
      '    then '#39'F'#39
      '    else '#39'M'#39
      '  end as "sp",'
      '  GOST.DAT_ROJSTVA as "dtRoj",'
      '  DA.OZNAKA as "drzava",'
      
        '  coalesce(KG.TIP_DOKUMENTA_AJPES, GOST.TIP_OS_DOK) as "vrstaDok' +
        '",'
      '  coalesce(KG.STEVILKA_OS_DOK, GOST.ID_OS_DOK) as "idStDok",'
      '  case when :Novi = 1'
      '  then case when PRIJAVA.DAT_PRI < SysDate-0.5'
      '       then SysDate-0.5'
      '       else PRIJAVA.DAT_PRI end'
      '  else SysDate'
      '  end as "casPrihoda",'
      '  case when PRIJAVA.DATUM_ODHODA < SysDate'
      '       then SysDate+0.00001'
      '       else PRIJAVA.DATUM_ODHODA end as "casOdhoda",'
      '  TT.TTOBRACUN as "ttObracun",'
      '  coalesce(C_TT.CENA, C_TT2.CENA) as "ttVisina",'
      '  case'
      '    when PRIJAVA.PRIJAVLJEN = '#39'S'#39
      '    then '#39'2'#39
      '    else '#39'1'#39
      '  end as "status",'
      '  PRIJAVA.OBRAT_ID,'
      '  TIP_PROSTOR.KATEGORIJA_ID,'
      '  PROSTOR.PROSTOR_ID,'
      '  PRIJAVA.PRIJAVA_ID,'
      '  GOST.GOST_ID,'
      '  SysDate as DATUM_SPREMEMBE'
      'from PRIJAVA'
      'join PREMESTITEV'
      '  on PRIJAVA.PRIJAVA_ID = PREMESTITEV.PRIJAVA_ID'
      '  and PREMESTITEV.VRSTA_PROSTORA = 0'
      '  and PREMESTITEV.VRSTA_STORITVE = 3'
      '  and PREMESTITEV.STATUS = '#39'A'#39
      'join ('
      '  select'
      '    PREMESTITEV.PRIJAVA_ID,'
      '    min(STORITEV.TTOBRACUN) TTOBRACUN'
      '  from PREMESTITEV'
      '  join STORITEV'
      '    on STORITEV.VRSTA_STORITVE = PREMESTITEV.VRSTA_STORITVE'
      '    and STORITEV.STORITEV_ID = PREMESTITEV.STORITEV_ID'
      '    and STORITEV.TTOBRACUN is not null'
      '  where PREMESTITEV.VRSTA_PROSTORA = 0'
      '    and PREMESTITEV.VRSTA_STORITVE = 4'
      '    and PREMESTITEV.STATUS = '#39'A'#39
      '  group by PREMESTITEV.PRIJAVA_ID'
      ') TT'
      '  on PRIJAVA.PRIJAVA_ID = TT.PRIJAVA_ID'
      'left outer join GOST'
      '  on PRIJAVA.GOST_ID = GOST.GOST_ID'
      'left outer join IR.V_ROS_KNJIGA_GOSTOV KG'
      '  on GOST.GOST_ID = KG.ID_GOSTA'
      'left outer join DRZAVA DA'
      '  on coalesce(GOST.DRZAVLJAN_ID,GOST.DRZAVA_ID) = DA.DRZAVA_ID'
      'left outer join PROSTOR'
      '  on PREMESTITEV.TIP_PROSTOR_ID = PROSTOR.TIP_PROSTOR_ID'
      '  and PREMESTITEV.VRSTA_PROSTORA = PROSTOR.VRSTA_PROSTORA'
      '  and PREMESTITEV.PROSTOR_ID = PROSTOR.PROSTOR_ID'
      '  and PREMESTITEV.OBRAT_ID = PROSTOR.OBRAT_ID'
      'left outer join TIP_PROSTOR'
      '  on PREMESTITEV.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID'
      '  and PREMESTITEV.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA'
      'left outer join hotel_strm_kat HSK'
      '  on PRIJAVA.OBRAT_ID = HSK.STR_MESTO_ID'
      '  and TIP_PROSTOR.KATEGORIJA_ID = HSK.KATEGORIJA_ID'
      'left outer join HOTELI H'
      '  on HSK.HOTEL_ID = H.HOTEL_ID'
      'left outer join maxtt m1'
      '  on PRIJAVA.OBRAT_ID = m1.OBRAT_ID'
      '  and TIP_PROSTOR.KATEGORIJA_ID = m1.KATEGORIJA_ID'
      'left outer join CENIK_TT C_TT'
      '  on m1.DAT_VELJ_OD = C_TT.DAT_VELJ_OD'
      '  and m1.OBRAT_ID = C_TT.OBRAT_ID'
      '  and m1.KATEGORIJA_ID = C_TT.KATEGORIJA_ID'
      'left outer join maxtt m2'
      '  on m1.OBRAT_ID is null'
      '  and PRIJAVA.OBRAT_ID = m2.OBRAT_ID'
      '  and m2.KATEGORIJA_ID is null'
      'left outer join CENIK_TT C_TT2'
      '  on m2.DAT_VELJ_OD = C_TT2.DAT_VELJ_OD'
      '  and m2.OBRAT_ID = C_TT2.OBRAT_ID'
      
        'left outer join (select IDNO, Max(zst)+1 Max_ZST from KNJIGA_GOS' +
        'TOV group by IDNO) MaxZSt'
      '  on MaxZSt.IDNO = coalesce(PROSTOR.IDNO_AJPES,H.IDNO_AJPES)'
      'where PRIJAVA.PRIJAVA_ID = :Prijava_id')
    Left = 216
    Top = 464
    ParamData = <
      item
        Name = 'NOVI'
        ParamType = ptInput
      end
      item
        Name = 'PRIJAVA_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
  end
  object sqleTur_Insert_KG_save: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'insert into KNJIGA_GOSTOV'
      
        '(IDNO, ZST, IME, PRI, SP, DTROJ, DRZAVA, VRSTADOK, IDSTDOK, CASP' +
        'RIHODA, CASODHODA, TTOBRACUN, TTVISINA, STATUS, OBRAT_ID, KATEGO' +
        'RIJA_ID, PROSTOR_ID, PRIJAVA_ID, GOST_ID, DATUM_SPREMEMBE)'
      'with'
      '  maxtt as ('
      '    select'
      '      MAX(DAT_VELJ_OD) as DAT_VELJ_OD,'
      '      OBRAT_ID,'
      '      KATEGORIJA_ID'
      '    from CENIK_TT'
      '    where DAT_VELJ_OD < SysDate'
      '    group by obrat_id, KATEGORIJA_ID'
      '  )'
      'select distinct'
      '  coalesce(PROSTOR.IDNO_AJPES,H.IDNO_AJPES) as "idNO",'
      '  PRIJAVA.PRIJAVA_ID as "zst",'
      '  GOST.IME as "ime",'
      '  GOST.PRIIMEK as "pri",'
      '  case'
      '    when GOST.SPOL = '#39'Z'#39
      '    then '#39'F'#39
      '    else '#39'M'#39
      '  end as "sp",'
      '  GOST.DAT_ROJSTVA as "dtRoj",'
      '  DA.OZNAKA as "drzava",'
      '  GOST.TIP_OS_DOK as "vrstaDok",'
      '  GOST.ID_OS_DOK as "idStDok",'
      '  SysDate as "casPrihoda",'
      '  case when PRIJAVA.DATUM_ODHODA < SysDate'
      '       then SysDate+0.00001'
      '       else PRIJAVA.DATUM_ODHODA end as "casOdhoda",'
      '  TT.TTOBRACUN as "ttObracun",'
      '  coalesce(C_TT.CENA, C_TT2.CENA) as "ttVisina",'
      '  case'
      '    when PRIJAVA.PRIJAVLJEN = '#39'S'#39
      '    then '#39'2'#39
      '    else '#39'1'#39
      '  end as "status",'
      '  PRIJAVA.OBRAT_ID,'
      '  TIP_PROSTOR.KATEGORIJA_ID,'
      '  PROSTOR.PROSTOR_ID,'
      '  PRIJAVA.PRIJAVA_ID,'
      '  GOST.GOST_ID,'
      '  SysDate as DATUM_SPREMEMBE'
      'from PRIJAVA'
      'join PREMESTITEV'
      '  on PRIJAVA.PRIJAVA_ID = PREMESTITEV.PRIJAVA_ID'
      '  and PREMESTITEV.VRSTA_PROSTORA = 0'
      '  and PREMESTITEV.VRSTA_STORITVE = 3'
      '  and PREMESTITEV.STATUS = '#39'A'#39
      'join ('
      '  select'
      '    PREMESTITEV.PRIJAVA_ID,'
      '    min(STORITEV.TTOBRACUN) TTOBRACUN'
      '  from PREMESTITEV'
      '  join STORITEV'
      '    on STORITEV.VRSTA_STORITVE = PREMESTITEV.VRSTA_STORITVE'
      '    and STORITEV.STORITEV_ID = PREMESTITEV.STORITEV_ID'
      '    and STORITEV.TTOBRACUN is not null'
      '  where PREMESTITEV.VRSTA_PROSTORA = 0'
      '    and PREMESTITEV.VRSTA_STORITVE = 4'
      '    and PREMESTITEV.STATUS = '#39'A'#39
      '  group by PREMESTITEV.PRIJAVA_ID'
      ') TT'
      '  on PRIJAVA.PRIJAVA_ID = TT.PRIJAVA_ID'
      'left outer join GOST'
      '  on PRIJAVA.GOST_ID = GOST.GOST_ID'
      'left outer join DRZAVA DA'
      '  on coalesce(GOST.DRZAVLJAN_ID,GOST.DRZAVA_ID) = DA.DRZAVA_ID'
      'left outer join PROSTOR'
      '  on PREMESTITEV.TIP_PROSTOR_ID = PROSTOR.TIP_PROSTOR_ID'
      '  and PREMESTITEV.VRSTA_PROSTORA = PROSTOR.VRSTA_PROSTORA'
      '  and PREMESTITEV.PROSTOR_ID = PROSTOR.PROSTOR_ID'
      '  and PREMESTITEV.OBRAT_ID = PROSTOR.OBRAT_ID'
      'left outer join TIP_PROSTOR'
      '  on PREMESTITEV.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID'
      '  and PREMESTITEV.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA'
      'left outer join hotel_strm_kat HSK'
      '  on PRIJAVA.OBRAT_ID = HSK.STR_MESTO_ID'
      '  and TIP_PROSTOR.KATEGORIJA_ID = HSK.KATEGORIJA_ID'
      'left outer join HOTELI H'
      '  on HSK.HOTEL_ID = H.HOTEL_ID'
      'left outer join maxtt m1'
      '  on PRIJAVA.OBRAT_ID = m1.OBRAT_ID'
      '  and TIP_PROSTOR.KATEGORIJA_ID = m1.KATEGORIJA_ID'
      'left outer join CENIK_TT C_TT'
      '  on m1.DAT_VELJ_OD = C_TT.DAT_VELJ_OD'
      '  and m1.OBRAT_ID = C_TT.OBRAT_ID'
      '  and m1.KATEGORIJA_ID = C_TT.KATEGORIJA_ID'
      'left outer join maxtt m2'
      '  on m1.OBRAT_ID is null'
      '  and PRIJAVA.OBRAT_ID = m2.OBRAT_ID'
      '  and m2.KATEGORIJA_ID is null'
      'left outer join CENIK_TT C_TT2'
      '  on m2.DAT_VELJ_OD = C_TT2.DAT_VELJ_OD'
      '  and m2.OBRAT_ID = C_TT2.OBRAT_ID'
      'where PRIJAVA.PRIJAVA_ID = :Prijava_id'
      '')
    Left = 336
    Top = 528
    ParamData = <
      item
        Name = 'PRIJAVA_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
  end
end
