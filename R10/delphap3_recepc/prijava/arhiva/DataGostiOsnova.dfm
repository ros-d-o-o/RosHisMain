inherited dmGostiOsnova: TdmGostiOsnova
  Left = 472
  Top = 148
  Height = 149
  Width = 281
  object tblGosti: TwwTable
    AutoCalcFields = False
    ConnectionName = 'DBRECEPC'
    IndexFieldNames = 'GOST_ID'
    TableName = 'GOST'
    SyncSQLByRange = True
    NarrowSearch = False
    ValidateWithMask = True
    Left = 8
    Top = 8
    object tblGostiGOST_ID: TFloatField
      DisplayLabel = '`tevilka'
      DisplayWidth = 10
      FieldName = 'GOST_ID'
      Required = True
    end
    object tblGostiNAZIV: TStringField
      DisplayLabel = 'Priimek in ime'
      DisplayWidth = 50
      FieldName = 'NAZIV'
      Required = True
      Size = 50
    end
    object tblGostiNAS_ULICA: TStringField
      DisplayLabel = 'Naslov'
      DisplayWidth = 30
      FieldName = 'NAS_ULICA'
      Size = 30
    end
    object tblGostiNAS_KRAJ: TStringField
      DisplayLabel = 'Kraj'
      DisplayWidth = 30
      FieldName = 'NAS_KRAJ'
      Size = 30
    end
    object tblGostiDAT_ROJSTVA: TDateTimeField
      DisplayLabel = 'Rojen'
      DisplayWidth = 10
      FieldName = 'DAT_ROJSTVA'
      EditMask = '!90/90/0000;1;_'
    end
    object tblGostiTIP_GOST: TStringField
      DisplayWidth = 1
      FieldName = 'TIP_GOST'
      Required = True
      Visible = False
      Size = 1
    end
    object tblGostiSTALNOST: TStringField
      DisplayWidth = 1
      FieldName = 'STALNOST'
      Required = True
      Visible = False
      Size = 1
    end
    object tblGostiSPOL: TStringField
      DisplayWidth = 1
      FieldName = 'SPOL'
      Visible = False
      Size = 1
    end
    object tblGostiEMSO: TStringField
      DisplayWidth = 13
      FieldName = 'EMSO'
      Visible = False
      Size = 13
    end
    object tblGostiKRAJ_ROJSTVA: TStringField
      DisplayWidth = 30
      FieldName = 'KRAJ_ROJSTVA'
      Visible = False
      Size = 30
    end
    object tblGostiNAS_POSTA: TStringField
      DisplayWidth = 9
      FieldName = 'NAS_POSTA'
      Visible = False
      Size = 9
    end
    object tblGostiOBCINA_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'OBCINA_ID'
      Visible = False
    end
    object tblGostiDRZAVA_ID: TFloatField
      Alignment = taLeftJustify
      DisplayWidth = 10
      FieldName = 'DRZAVA_ID'
      Visible = False
    end
    object tblGostiPODJETJE: TStringField
      DisplayWidth = 40
      FieldName = 'PODJETJE'
      Visible = False
      Size = 40
    end
    object tblGostiPOKLIC_ID: TStringField
      DisplayWidth = 2
      FieldName = 'POKLIC_ID'
      Visible = False
      Size = 2
    end
    object tblGostiDEJAVNOST_ID: TStringField
      DisplayWidth = 10
      FieldName = 'DEJAVNOST_ID'
      Visible = False
      Size = 10
    end
    object tblGostiSTOPNJA_IZOB: TFloatField
      DisplayWidth = 10
      FieldName = 'STOPNJA_IZOB'
      Visible = False
    end
    object tblGostiSTAN: TFloatField
      DisplayWidth = 10
      FieldName = 'STAN'
      Visible = False
    end
    object tblGostiTIP_OS_DOK: TStringField
      DisplayWidth = 2
      FieldName = 'TIP_OS_DOK'
      Visible = False
      Size = 2
    end
    object tblGostiID_OS_DOK: TStringField
      DisplayWidth = 15
      FieldName = 'ID_OS_DOK'
      Visible = False
      Size = 15
    end
    object tblGostiIZD_OS_DOK: TStringField
      DisplayWidth = 25
      FieldName = 'IZD_OS_DOK'
      Visible = False
      Size = 25
    end
    object tblGostiDAT_IZD_OS_DOK: TDateTimeField
      DisplayWidth = 10
      FieldName = 'DAT_IZD_OS_DOK'
      Visible = False
      EditMask = '!90/90/0000;1;_'
    end
    object tblGostiDAT_VELJ_OS_DOK: TDateTimeField
      DisplayWidth = 10
      FieldName = 'DAT_VELJ_OS_DOK'
      Visible = False
      EditMask = '!90/90/0000;1;_'
    end
    object tblGostiSPOROCILA: TStringField
      DisplayWidth = 1
      FieldName = 'SPOROCILA'
      Visible = False
      Size = 1
    end
    object tblGostiINTERES: TFloatField
      DisplayWidth = 10
      FieldName = 'INTERES'
      Visible = False
    end
    object tblGostiOPOMBA: TStringField
      DisplayWidth = 30
      FieldName = 'OPOMBA'
      Visible = False
      Size = 30
    end
    object tblGostiSTEVILO_BIVANJ: TFloatField
      FieldName = 'STEVILO_BIVANJ'
    end
    object tblGostiTEL: TStringField
      FieldName = 'TEL'
      Size = 15
    end
    object tblGostiFAX: TStringField
      FieldName = 'FAX'
      Size = 15
    end
    object tblGostiEMAIL: TStringField
      FieldName = 'EMAIL'
      Size = 30
    end
    object tblGostiZZZSSTEV: TStringField
      FieldName = 'ZZZSSTEV'
      Size = 9
    end
    object tblGostiTITULA: TStringField
      FieldName = 'TITULA'
    end
    object tblGostiKREDIT_KARD: TStringField
      FieldName = 'KREDIT_KARD'
    end
    object tblGostiPRIPADNOST: TStringField
      FieldName = 'PRIPADNOST'
    end
    object tblGostiPOPUST_ID: TFloatField
      Alignment = taLeftJustify
      FieldName = 'POPUST_ID'
    end
    object tblGostiODSTOTEK: TFloatField
      FieldName = 'ODSTOTEK'
    end
    object tblGostiPRIIMEK: TStringField
      DisplayWidth = 40
      FieldName = 'PRIIMEK'
      Size = 40
    end
    object tblGostiIME: TStringField
      DisplayWidth = 40
      FieldName = 'IME'
      Size = 40
    end
  end
  object ldGosti: TwwLookupDialog
    Selected.Strings = (
      'GOST_ID'#9'10'#9'`tevilka'
      'NAZIV'#9'50'#9'Priimek in ime'
      'NAS_ULICA'#9'30'#9'Naslov'
      'NAS_KRAJ'#9'30'#9'Kraj'
      'DAT_ROJSTVA'#9'10'#9'Rojen')
    GridTitleAlignment = taLeftJustify
    GridColor = clWhite
    GridOptions = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgPerfectRowFit]
    LookupTable = sqlGosti
    Caption = 'Gostje'
    MaxWidth = 0
    MaxHeight = 209
    CharCase = ecUpperCase
    Left = 48
    Top = 8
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
    RichEdit.FindButtonHint = 'Find | Finds the specified text'
    RichEdit.CutButtonHint = 'Cut | Cuts the selection and puts it on the Clipboard'
    RichEdit.CopyButtonHint = 'Copy | Copies the selection and puts it on the Clipboard'
    RichEdit.UndoButtonHint = 'Undo | Reverses the last action'
    RichEdit.PasteButtonHint = 'Paste | Inserts Clipboard contents'
    RichEdit.BoldButtonHint = 'Bold | Makes the selection bold (toggle)'
    RichEdit.UnderlineButtonHint = 
      'Underline | Formats the selection with a continuous underline (t' +
      'oggle)'
    RichEdit.ItalicButtonHint = 'Italic | Makes the selection italic (toggle)'
    RichEdit.LeftButtonHint = 'Align Left | Left-justifies paragraph (toggle)'
    RichEdit.CenterButtonHint = 'Center | Center-justifies paragraph (toggle)'
    RichEdit.RightButtonHint = 'Align Right | Right-justifies paragraph (toggle)'
    RichEdit.BulletButtonHint = 'Bullets | Inserts a bullet on this line (toggle)'
    RichEdit.SaveExitHint = 'Save And Exit | Saves changes and exits editor'
    RichEdit.PageSetupHint = 'Page Setup | Changes page layout settings'
    RichEdit.ExitHint = 'Exit'
    RichEdit.ClearHint = 'Erases the Selection'
    RichEdit.SelectAllHint = 'Selects all of the text'
    RichEdit.FindNextHint = 'Repeats the last find'
    RichEdit.ReplaceHint = 'Replaces specific text with different text'
    RichEdit.InsertObjectHint = 'Inserts new embedded object'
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
    UserMessages.FilterDlgNoCriteria = 'You have not selected any search criteria'
    UserMessages.RecordViewExitWarning = 'Changes have been made!  Do you wish to save your changes?'
    OKCancelBitmapped = True
    BtnOKCaption = '&Izberi'
    BtnCancelCaption = 'Preklii'
    CheckBoxInGridStyle = cbStyleAuto
    VersionInfoPower = '4.04'
    FilterMemoSize = 65536
    DialogFontStyle = []
    RegistrationNo = '1538C91CD4785DD1'
    Connected = False
    Left = 196
    Top = 10
  end
  object sqlGosti: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT * FROM GOST')
    ValidateWithMask = True
    Left = 120
    Top = 8
    object sqlGostiGOST_ID: TFloatField
      DisplayLabel = '`tevilka'
      DisplayWidth = 10
      FieldName = 'GOST_ID'

    end
    object sqlGostiTIP_GOST: TStringField
      FieldName = 'TIP_GOST'

      Size = 1
    end
    object sqlGostiSTALNOST: TStringField
      FieldName = 'STALNOST'

      Size = 1
    end
    object sqlGostiNAZIV: TStringField
      DisplayLabel = 'Priimek in ime'
      DisplayWidth = 50
      FieldName = 'NAZIV'

      Size = 50
    end
    object sqlGostiSPOL: TStringField
      FieldName = 'SPOL'

      Size = 1
    end
    object sqlGostiDAT_ROJSTVA: TDateTimeField
      DisplayLabel = 'Rojen'
      DisplayWidth = 10
      FieldName = 'DAT_ROJSTVA'

    end
    object sqlGostiEMSO: TStringField
      FieldName = 'EMSO'

      Size = 13
    end
    object sqlGostiKRAJ_ROJSTVA: TStringField
      FieldName = 'KRAJ_ROJSTVA'

      Size = 30
    end
    object sqlGostiNAS_ULICA: TStringField
      DisplayLabel = 'Naslov'
      DisplayWidth = 30
      FieldName = 'NAS_ULICA'

      Size = 30
    end
    object sqlGostiNAS_POSTA: TStringField
      FieldName = 'NAS_POSTA'

      Size = 9
    end
    object sqlGostiNAS_KRAJ: TStringField
      DisplayLabel = 'Kraj'
      DisplayWidth = 30
      FieldName = 'NAS_KRAJ'

      Size = 30
    end
    object sqlGostiOBCINA_ID: TFloatField
      FieldName = 'OBCINA_ID'

    end
    object sqlGostiDRZAVA_ID: TFloatField
      FieldName = 'DRZAVA_ID'

    end
    object sqlGostiPODJETJE: TStringField
      FieldName = 'PODJETJE'

      Size = 40
    end
    object sqlGostiPOKLIC_ID: TStringField
      FieldName = 'POKLIC_ID'

      Size = 2
    end
    object sqlGostiDEJAVNOST_ID: TStringField
      FieldName = 'DEJAVNOST_ID'

      Size = 10
    end
    object sqlGostiSTOPNJA_IZOB: TFloatField
      FieldName = 'STOPNJA_IZOB'

    end
    object sqlGostiSTAN: TFloatField
      FieldName = 'STAN'

    end
    object sqlGostiTIP_OS_DOK: TStringField
      FieldName = 'TIP_OS_DOK'

      Size = 2
    end
    object sqlGostiID_OS_DOK: TStringField
      FieldName = 'ID_OS_DOK'

      Size = 15
    end
    object sqlGostiIZD_OS_DOK: TStringField
      FieldName = 'IZD_OS_DOK'

      Size = 25
    end
    object sqlGostiDAT_IZD_OS_DOK: TDateTimeField
      FieldName = 'DAT_IZD_OS_DOK'

    end
    object sqlGostiDAT_VELJ_OS_DOK: TDateTimeField
      FieldName = 'DAT_VELJ_OS_DOK'

    end
    object sqlGostiSPOROCILA: TStringField
      FieldName = 'SPOROCILA'

      Size = 1
    end
    object sqlGostiINTERES: TFloatField
      FieldName = 'INTERES'

    end
    object sqlGostiOPOMBA: TStringField
      FieldName = 'OPOMBA'

      Size = 30
    end
  end
end
