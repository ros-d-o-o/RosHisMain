object dmStor_Cenik: TdmStor_Cenik
  OnCreate = dmStor_CenikCreate
  Height = 621
  Width = 1051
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
    SearchDialog.SearchCharLabel = 'Search'
    SearchDialog.SearchCharShortLabel = 'Iskanje'
    SearchDialog.SearchByLabel = 'Iskanje &Po'
    SearchDialog.StatusRecLabel = 'Rec #'
    SearchDialog.StatusOfLabel = 'of'
    SearchDialog.SearchCharHint = 'Vpi'#353'i znak za iskanje'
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
    BtnOKCaption = '&OK'
    BtnCancelCaption = 'Cancel'
    CheckBoxInGridStyle = cbStyleAuto
    VersionInfoPower = 'InfoPower 4K, 21.0.0.5'
    FilterMemoSize = 65536
    DialogFontStyle = []
    HiResSettings.FixTitleBar = False
    Connected = True
    Left = 280
    Top = 128
  end
  object sqlZadnjiCenik: TFDQuery
    ConnectionName = 'DBrecepc'
    Left = 152
    Top = 28
    object sqlZadnjiCenikZADNJI_DATUM: TDateTimeField
      FieldName = 'ZADNJI_DATUM'
    end
  end
  object sqlCenik_ses: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'select CENIK_SEST.CENIK_AI, CENIK_SEST.SES_CENIK_AI,'
      '       CENIK_SEST.VRSTA_STORITVE, CENIK_SEST.STORITEV_ID,'
      
        '       CENIK_SEST.KOLICINA, CENIK_SEST.IZPIS_DANE, CENIK_SEST.DO' +
        'VOLJEN_POPUST, CENIK_SEST.PER_STAY,'
      '       CENIK_SESTAV_VR.CENA, STORITEV.TARIFA_ID'
      
        'from CENIK_SEST left outer join CENIK_SESTAV_VR on CENIK_SEST.SE' +
        'S_CENIK_AI = CENIK_SESTAV_VR.SES_CENIK_AI'
      
        '                                               and CENIK_SESTAV_' +
        'VR.VALUTA_ID = :Val'
      
        '                left outer join STORITEV on CENIK_SEST.VRSTA_STO' +
        'RITVE = STORITEV.VRSTA_STORITVE'
      
        '                                        and CENIK_SEST.STORITEV_' +
        'ID = STORITEV.STORITEV_ID'
      'where CENIK_SEST.VRSTA_STORITVE >= :OdVrste'
      '  and CENIK_SEST.VRSTA_STORITVE <= :DoVrste'
      '  and CENIK_SEST.CENIK_AI = :CenikAi'
      'order by CENIK_SEST.VRSTA_STORITVE desc, CENIK_SEST.STORITEV_ID')
    Left = 32
    Top = 24
    ParamData = <
      item
        Name = 'Val'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'OdVrste'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DoVrste'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'CenikAi'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object sqlCenik_sesCENIK_AI: TFloatField
      FieldName = 'CENIK_AI'
    end
    object sqlCenik_sesVRSTA_STORITVE: TFloatField
      FieldName = 'VRSTA_STORITVE'
    end
    object sqlCenik_sesSTORITEV_ID: TFloatField
      FieldName = 'STORITEV_ID'
    end
    object sqlCenik_sesKOLICINA: TFloatField
      FieldName = 'KOLICINA'
    end
    object sqlCenik_sesIZPIS_DANE: TFloatField
      FieldName = 'IZPIS_DANE'
    end
    object sqlCenik_sesSES_CENIK_AI: TFloatField
      FieldName = 'SES_CENIK_AI'
    end
    object sqlCenik_sesDOVOLJEN_POPUST: TFloatField
      FieldName = 'DOVOLJEN_POPUST'
    end
    object sqlCenik_sesTARIFA_ID: TFloatField
      FieldName = 'TARIFA_ID'
    end
    object sqlCenik_sesCENA: TFloatField
      FieldName = 'CENA'
    end
    object sqlCenik_sesPER_STAY: TFloatField
      FieldName = 'PER_STAY'
      Origin = 'PER_STAY'
    end
  end
  object sqlDnevniCenik: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      
        'select CENIK.NAZIV, CENIK.STORITEV_ID, CENIK.VRSTA_STORITVE, CEN' +
        'IK.CENIK_AI,'
      
        '       VRSTA_STORITVE.NAZIV as NazivVrste, CENIK_VR.CENA as Cena' +
        'Storitve, VALUTA.OZNAKA, CENIK_VR.VALUTA_ID,'
      '       CENIK.DAT_VELJ_OD, CENIK.DAT_VELJ_DO,'
      '       '#39' '#39' as BC_1,'
      '       '#39' '#39' as ID_GASTRO,'
      '       '#39' '#39' as NAZIV_GASTRO,'
      '       '#39' '#39' as STR_MESTO,'
      '       '#39' '#39' as POGODBA,'
      '       '#39' '#39' as TIP_PROSTORA'
      'from CENIK, CENIK_VR, VALUTA, VRSTA_STORITVE'
      'where CENIK.CENIK_AI = CENIK_VR.SES_CENIK_AI and'
      '      CENIK_VR.VALUTA_ID = :Valuta and'
      '      VALUTA.VALUTA_ID = :Valuta and'
      '      CENIK.VRSTA_STORITVE = VRSTA_STORITVE.VRSTA_STORITVE and'
      '      CENIK.POGODBA_ID = :Pogodba and'
      '      CENIK.OBRAT_ID = :Obrat and'
      '      CENIK.DAT_VELJ_OD = :Datum and'
      '      CENIK.VRSTA_STORITVE >= 5'
      'order by CENIK.NAZIV')
    Left = 282
    Top = 72
    ParamData = <
      item
        Name = 'Valuta'
        DataType = ftInteger
        ParamType = ptInput
        Value = 705
      end
      item
        Name = 'Pogodba'
        DataType = ftInteger
        ParamType = ptInput
        Value = 999999
      end
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end
      item
        Name = 'Datum'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 35805d
      end>
    object sqlDnevniCenikNAZIV: TStringField
      DisplayLabel = 'Naziv storitve'
      DisplayWidth = 45
      FieldName = 'NAZIV'
      Size = 45
    end
    object sqlDnevniCenikSTORITEV_ID: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = #352'ifra'
      DisplayWidth = 10
      FieldName = 'STORITEV_ID'
    end
    object sqlDnevniCenikNAZIVVRSTE: TStringField
      DisplayLabel = 'Vrsta'
      DisplayWidth = 15
      FieldName = 'NAZIVVRSTE'
      Size = 30
    end
    object sqlDnevniCenikCENASTORITVE: TFloatField
      DisplayLabel = 'Cena'
      DisplayWidth = 10
      FieldName = 'CENASTORITVE'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlDnevniCenikOZNAKA: TStringField
      DisplayLabel = 'Valuta'
      DisplayWidth = 6
      FieldName = 'OZNAKA'
      Size = 5
    end
    object sqlDnevniCenikID_GASTRO: TStringField
      DisplayLabel = 'ID gastro'
      DisplayWidth = 10
      FieldName = 'ID_GASTRO'
      Origin = 'ID_GASTRO'
      FixedChar = True
      Size = 10
    end
    object sqlDnevniCenikNAZIV_GASTRO: TStringField
      DisplayLabel = 'Naziv gastro'
      DisplayWidth = 30
      FieldName = 'NAZIV_GASTRO'
      Origin = 'NAZIV_GASTRO'
      FixedChar = True
      Size = 30
    end
    object sqlDnevniCenikSTR_MESTO: TStringField
      DisplayLabel = 'Str. mesto'
      DisplayWidth = 30
      FieldName = 'STR_MESTO'
      Origin = 'STR_MESTO'
      FixedChar = True
      Size = 30
    end
    object sqlDnevniCenikBC_1: TStringField
      DisplayWidth = 20
      FieldName = 'BC_1'
      Visible = False
      FixedChar = True
    end
    object sqlDnevniCenikVRSTA_STORITVE: TFloatField
      FieldName = 'VRSTA_STORITVE'
      Visible = False
    end
    object sqlDnevniCenikCENIK_AI: TFloatField
      FieldName = 'CENIK_AI'
      Visible = False
    end
    object sqlDnevniCenikVALUTA_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'VALUTA_ID'
      Visible = False
    end
    object sqlDnevniCenikDAT_VELJ_OD: TDateTimeField
      FieldName = 'DAT_VELJ_OD'
      Origin = 'DAT_VELJ_OD'
      Required = True
      Visible = False
    end
    object sqlDnevniCenikDAT_VELJ_DO: TDateTimeField
      FieldName = 'DAT_VELJ_DO'
      Origin = 'DAT_VELJ_DO'
      Visible = False
    end
    object sqlDnevniCenikPOGODBA: TStringField
      DisplayLabel = 'Pogodba'
      DisplayWidth = 10
      FieldName = 'POGODBA'
      Origin = 'POGODBA'
      FixedChar = True
      Size = 10
    end
    object sqlDnevniCenikTIP_PROSTORA: TStringField
      DisplayLabel = 'Tip prostora'
      DisplayWidth = 20
      FieldName = 'TIP_PROSTORA'
      Origin = 'TIP_PROSTORA'
      FixedChar = True
    end
  end
  object ListaCenika: TwwLookupDialog
    Selected.Strings = (
      'NAZIV'#9'45'#9'Naziv storitve'#9#9
      'STORITEV_ID'#9'10'#9#352'ifra'#9#9
      'NAZIVVRSTE'#9'15'#9'Vrsta'#9#9
      'CENASTORITVE'#9'10'#9'Cena'#9#9
      'OZNAKA'#9'6'#9'Valuta'#9#9
      'ID_GASTRO'#9'10'#9'ID gastro'#9'F'#9
      'NAZIV_GASTRO'#9'30'#9'Naziv gastro'#9'F'#9
      'STR_MESTO'#9'30'#9'Str. mesto'#9'F'#9
      'POGODBA'#9'10'#9'Pogodba'#9'F'#9
      'TIP_PROSTORA'#9'20'#9'Tip prostora'#9'F'#9)
    GridTitleAlignment = taLeftJustify
    GridColor = clWhite
    Options = [opShowOKCancel, opGroupControls]
    GridOptions = [dgTitles, dgIndicator, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgPerfectRowFit]
    LookupTable = sqlDnevniCenik
    Caption = 'Cenik storitev'
    MaxWidth = 0
    MaxHeight = 209
    CharCase = ecUpperCase
    OnUserButton1Click = ListaCenikaUserButton1Click
    OnUserButton2Click = ListaCenikaUserButton2Click
    OnInitDialog = ListaCenikaInitDialog
    OnPerformCustomSearch = ListaCenikaPerformCustomSearch
    Left = 288
    Top = 16
  end
  object sqlOdbitek: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select sum(CENA) VREDNOST from ('
      'select D.DATUM,'
      '       decode(:Vikend,'
      '              1,'
      '              decode(PRAZNIKI.DATUM,null,'
      
        '              decode(RTrim(TO_CHAR(D.DATUM,'#39'Day'#39')),'#39'Saturday'#39',C.' +
        'CENA2,'
      
        '              decode(RTrim(TO_CHAR(D.DATUM,'#39'Day'#39')),'#39'Sunday'#39',C.CE' +
        'NA2,'
      
        '              decode(RTrim(TO_CHAR(D.DATUM,'#39'Day'#39')),'#39'Sobota'#39',C.CE' +
        'NA2,'
      
        '              decode(RTrim(TO_CHAR(D.DATUM,'#39'Day'#39')),'#39'Nedelja'#39',C.C' +
        'ENA2,'
      '              C.CENA1)))),'
      '              C.CENA2),'
      '              2,'
      '              decode(PRAZNIKI.DATUM,null,'
      
        '              decode(RTrim(TO_CHAR(D.DATUM,'#39'Day'#39')),'#39'Saturday'#39',C.' +
        'CENA2,'
      
        '              decode(RTrim(TO_CHAR(D.DATUM,'#39'Day'#39')),'#39'Sunday'#39',C.CE' +
        'NA2,'
      
        '              decode(RTrim(TO_CHAR(D.DATUM,'#39'Day'#39')),'#39'Sobota'#39',C.CE' +
        'NA2,'
      
        '              decode(RTrim(TO_CHAR(D.DATUM,'#39'Day'#39')),'#39'Nedelja'#39',C.C' +
        'ENA2,'
      
        '              decode(RTrim(TO_CHAR(D.DATUM,'#39'Day'#39')),'#39'Ponedeljek'#39',' +
        'C.CENA2,'
      
        '              decode(RTrim(TO_CHAR(D.DATUM,'#39'Day'#39')),'#39'Monday'#39',C.CE' +
        'NA2,'
      '              C.CENA1)))))),'
      '              C.CENA2),'
      
        '              decode(RTrim(TO_CHAR(D.DATUM,'#39'Day'#39')),'#39'Sunday'#39',C.CE' +
        'NA2,'
      
        '              decode(RTrim(TO_CHAR(D.DATUM,'#39'Day'#39')),'#39'Nedelja'#39',C.C' +
        'ENA2,'
      '              C.CENA1))'
      '       ) as CENA'
      'from'
      '(SELECT DATUM FROM PRAZNIKI'
      ' WHERE DATUM >= :DatOd'
      '  AND DATUM <= :DatDo'
      '  AND coalesce(OBRACUN_ODBITKA,1) = 1'
      '  AND (OBRAT_ID is null OR OBRAT_ID = :Obrat)'
      ') PRAZNIKI,'
      '('
      'select PRVA.DAT_VELJ_OD as DAT_VELJ_OD,'
      '       MIN(NVL(DRUGA.DAT_VELJ_OD-1,:DatDo)) as DAT_VELJ_DO,'
      '       PRVA.CENA1 as CENA1, PRVA.CENA2 as CENA2'
      'from'
      '('
      
        'select To_date(:DatOd) as DAT_VELJ_OD,CENA1,CENA2 from CENIK_ODB' +
        'ITEK'
      'where OBRAT_ID = :Obrat'
      '  and VRSTA_STORITVE = :Vrsta'
      '  and STORITEV_ID = :Stor'
      '  and VALUTA_ID = :Val'
      '  and DAT_VELJ_OD = (select Max(DAT_VELJ_OD) from CENIK_ODBITEK'
      '                      where OBRAT_ID = :Obrat'
      '                        and VRSTA_STORITVE = :Vrsta'
      '                        and STORITEV_ID = :Stor'
      '                        and VALUTA_ID = :Val'
      '                           and DAT_VELJ_OD < :DatOd)'
      'union'
      
        'select DAT_VELJ_OD+1 as DAT_VELJ_OD,CENA1,CENA2 from CENIK_ODBIT' +
        'EK'
      'where OBRAT_ID = :obrat'
      '  and VRSTA_STORITVE = :Vrsta'
      '  and STORITEV_ID =:Stor'
      '  and VALUTA_ID = :Val'
      '  and DAT_VELJ_OD >= :DatOd'
      '  and DAT_VELJ_OD < :DatDo'
      ') PRVA,'
      '('
      
        'select DAT_VELJ_OD+1 as DAT_VELJ_OD,CENA1,CENA2 from CENIK_ODBIT' +
        'EK'
      'where OBRAT_ID = :Obrat'
      '  and VRSTA_STORITVE = :Vrsta'
      '  and STORITEV_ID = :Stor'
      '  and VALUTA_ID = :Val'
      '  and DAT_VELJ_OD >= :DatOd'
      '  and DAT_VELJ_OD < :DatDo'
      ') DRUGA'
      'WHERE DRUGA.DAT_VELJ_OD(+) > PRVA.DAT_VELJ_OD'
      'GROUP BY PRVA.DAT_VELJ_OD, PRVA.CENA1, PRVA.CENA2'
      ') C,'
      '('
      'select DATUM from ('
      'select DAT.DATUM,DAT.KOLICINA, ROWNUM RN from ('
      'select distinct DATUM,'
      
        '      (P.KOLICINA/decode(nvl(D.KOLICINA,0),0,P.KOLICINA,D.KOLICI' +
        'NA)) KOLICINA'
      'from ('
      'select KOLICINA,DOVOLJEN_POPUST'
      'from CENIK_SEST'
      'where CENIK_AI=:C_Ai'
      '  and VRSTA_STORITVE>4'
      '  and STORITEV_ID=:Stor'
      ') D,'
      '('
      'select KOLICINA'
      'from CENIK_SEST'
      'where CENIK_AI=:C_Ai'
      '  and VRSTA_STORITVE=1'
      ') P, DATUM'
      'where DATUM > :DatOd AND DATUM <= :DatDo'
      'order by DATUM'
      ') DAT'
      ')'
      'where (:Povp_C = 1 AND RN>=KOLICINA) OR'
      '      (:Povp_C <>1 AND Mod(RN,KOLICINA)=0)'
      ') D'
      'where D.DATUM BETWEEN C.DAT_VELJ_OD AND C.DAT_VELJ_DO'
      '  and D.DATUM = PRAZNIKI.DATUM(+)'
      ')'
      '')
    Left = 36
    Top = 144
    ParamData = <
      item
        Name = 'Vikend'
        ParamType = ptInput
      end
      item
        Name = 'DatOd'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DatDo'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'Vrsta'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'Stor'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'Val'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'C_Ai'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'Povp_C'
        ParamType = ptInput
      end>
    object sqlOdbitekVREDNOST: TFloatField
      FieldName = 'VREDNOST'
    end
  end
  object sqlCeniki: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select NAZIV,CENIK_ID'
      'from VRSTA_CENIKA'
      'where VRSTA=0'
      '  and REC_ZDR=1'
      '  and (CENIK_ID in (999999) OR'
      '       CENIK_ID in (select distinct POGODBA_ID from CENIK'
      '                     where CENIK.OBRAT_ID = :Obrat'
      '                       and CENIK.DAT_VELJ_OD <= :DatDo'
      '                       and CENIK.DAT_VELJ_DO >= :DatOd'
      '                       and CENIK.VRSTA_STORITVE >= 5'
      '                       and CENIK.POGODBA_ID >= :MaxPogCen))'
      'UNION ALL'
      'select KON_OSEBA as NAZIV, POGODBA_ID as CENIK_ID'
      'from POGODBA'
      'where POGODBA_ID in (select distinct POGODBA_ID from CENIK'
      '                     where CENIK.OBRAT_ID = :Obrat'
      '                       and CENIK.DAT_VELJ_OD <= :DatDo'
      '                       and CENIK.DAT_VELJ_DO >= :DatOd'
      '                       and CENIK.VRSTA_STORITVE >= 5'
      '                       and CENIK.POGODBA_ID < :MaxPogCen)'
      'order by NAZIV')
    Left = 280
    Top = 175
    ParamData = <
      item
        Name = 'Obrat'
        ParamType = ptInput
      end
      item
        Name = 'DatDo'
        ParamType = ptInput
      end
      item
        Name = 'DatOd'
        ParamType = ptInput
      end
      item
        Name = 'MaxPogCen'
        ParamType = ptInput
      end>
    object sqlCenikiNAZIV: TStringField
      DisplayWidth = 20
      FieldName = 'NAZIV'
      Size = 30
    end
    object sqlCenikiCENIK_ID: TFloatField
      FieldName = 'CENIK_ID'
      Visible = False
    end
  end
  object LookUpCeniki: TwwLookupDialog
    Selected.Strings = (
      'NAZIV'#9'20'#9'NAZIV'#9'F')
    GridTitleAlignment = taLeftJustify
    GridColor = clWhite
    Options = []
    GridOptions = [dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgPerfectRowFit]
    LookupTable = sqlCeniki
    Caption = 'Ceniki'
    MaxWidth = 0
    MaxHeight = 150
    CharCase = ecNormal
    OnInitDialog = LookUpCenikiInitDialog
    Left = 208
    Top = 178
  end
  object sqlSM_Kategor: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      
        'select KATEGORIJA.KATEGORIJA_ID, nvl(KAT_OBRAT.STROSKOVNO_MESTO,' +
        'KATEGORIJA.STROSKOVNO_MESTO) as STROSKOVNO_MESTO '
      'from KATEGORIJA, '
      
        '     (select KATEGORIJA_ID, STROSKOVNO_MESTO from KATEGORIJA_OBR' +
        'AT where KATEGORIJA_OBRAT.OBRAT_ID=:Obrat) KAT_OBRAT'
      'where KATEGORIJA.KATEGORIJA_ID = KAT_OBRAT.KATEGORIJA_ID(+)'
      'order by KATEGORIJA_ID'
      '')
    Left = 132
    Top = 138
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
      end>
    object sqlSM_KategorKATEGORIJA_ID: TFloatField
      FieldName = 'KATEGORIJA_ID'
    end
    object sqlSM_KategorSTROSKOVNO_MESTO: TFloatField
      FieldName = 'STROSKOVNO_MESTO'
    end
  end
  object sqlVrednostStor: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'select sum((DAT_VELJ_DO - DAT_VELJ_OD) * CENA) as VR'
      'from ('
      'SELECT  PRVA.CENIK_AI, PRVA.DAT_VELJ_OD as DAT_VELJ_OD,'
      '  MIN(coalesce(DRUGA.DAT_VELJ_OD,:Dat_do)) as DAT_VELJ_DO,'
      
        '  case when :Vrsta=3 then PRVA.CENA/coalesce(CENIK_SEST.KOLICINA' +
        ',1) else PRVA.CENA end CENA'
      'FROM'
      '('
      'select CENIK.CENIK_AI,:Dat_od as dat_velj_od,CENIK_VR.CENA'
      'from CENIK,CENIK_VR'
      'where CENIK_VR.SES_CENIK_AI = CENIK.CENIK_AI'
      '  and CENIK_VR.VALUTA_ID = :Val'
      '  and CENIK.POGODBA_ID = :Pog'
      '  and CENIK.OBRAT_ID = :Obrat'
      '  and CENIK.VRSTA_STORITVE = :Vrsta'
      '  and CENIK.STORITEV_ID = :Stor'
      '  and CENIK.DAT_VELJ_OD = (select MAX(DAT_VELJ_OD) from CENIK'
      '                           where DAT_VELJ_OD <= :Dat_od'
      '                           and OBRAT_ID = :Obrat'
      '                           and POGODBA_ID=:Pog'
      '                           and VRSTA_STORITVE = :Vrsta'
      '                           and STORITEV_ID = :Stor)'
      'union'
      'select CENIK.CENIK_AI,CENIK.DAT_VELJ_OD,CENIK_VR.CENA'
      'from CENIK,CENIK_VR'
      'where CENIK_VR.SES_CENIK_AI = CENIK.CENIK_AI'
      '  and CENIK_VR.VALUTA_ID = :Val'
      '  and CENIK.POGODBA_ID = :Pog'
      '  and CENIK.OBRAT_ID = :Obrat'
      '  and CENIK.VRSTA_STORITVE = :Vrsta'
      '  and CENIK.STORITEV_ID = :Stor'
      '  and CENIK.DAT_VELJ_OD >= :Dat_od'
      '  and CENIK.DAT_VELJ_OD <  :Dat_do'
      ') PRVA'
      'left outer join'
      '('
      'select CENIK.CENIK_AI,CENIK.DAT_VELJ_OD,CENIK_VR.CENA'
      'from CENIK,CENIK_VR'
      'where CENIK_VR.SES_CENIK_AI = CENIK.CENIK_AI'
      '  and CENIK_VR.VALUTA_ID = :Val'
      '  and CENIK.POGODBA_ID = :Pog'
      '  and CENIK.OBRAT_ID = :Obrat'
      '  and CENIK.VRSTA_STORITVE = :Vrsta'
      '  and CENIK.STORITEV_ID = :Stor'
      '  and CENIK.DAT_VELJ_OD >= :Dat_od'
      '  and CENIK.DAT_VELJ_OD <  :Dat_do'
      ') DRUGA on DRUGA.DAT_VELJ_OD > PRVA.DAT_VELJ_OD'
      
        '  left outer join CENIK_SEST on PRVA.CENIK_AI = CENIK_SEST.CENIK' +
        '_AI'
      '                             and CENIK_SEST.VRSTA_STORITVE = 1'
      
        'GROUP BY PRVA.DAT_VELJ_OD, PRVA.CENA, PRVA.CENIK_AI,CENIK_SEST.K' +
        'OLICINA'
      ')')
    Left = 36
    Top = 210
    ParamData = <
      item
        Name = 'DAT_DO'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'VRSTA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DAT_OD'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'VAL'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'POG'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'STOR'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object sqlVrednostStorVR: TFloatField
      FieldName = 'VR'
      Origin = 'VR'
    end
  end
  object sqlVrStor_MsSql: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      
        'select sum( datediff(day, DAT_VELJ_OD, DAT_VELJ_DO) * CENA) as V' +
        'R'
      'from ('
      'SELECT  PRVA.CENIK_AI, PRVA.DAT_VELJ_OD as DAT_VELJ_OD,'
      
        '  MIN(ISNULL(DRUGA.DAT_VELJ_OD,CONVERT(DATETIME,:Dat_do,104))) a' +
        's DAT_VELJ_DO,'
      
        '  CASE :Vrsta WHEN 3  THEN PRVA.CENA/ISNULL(CENIK_SEST.KOLICINA,' +
        '1)  ELSE PRVA.CENA END  CENA'
      'FROM'
      '('
      
        'select CENIK.CENIK_AI, CONVERT(DATETIME,:Dat_od,104) as dat_velj' +
        '_od,CENIK_VR.CENA'
      'from CENIK,CENIK_VR'
      'where CENIK_VR.SES_CENIK_AI = CENIK.CENIK_AI'
      '  and CENIK_VR.VALUTA_ID = :Val'
      '  and CENIK.POGODBA_ID = :Pog'
      '  and CENIK.OBRAT_ID = :Obrat'
      '  and CENIK.VRSTA_STORITVE = :Vrsta'
      '  and CENIK.STORITEV_ID = :Stor'
      '  and CENIK.DAT_VELJ_OD = (select MAX(DAT_VELJ_OD) from CENIK'
      '                           where DAT_VELJ_OD <= :Dat_od'
      '                           and OBRAT_ID = :Obrat'
      '                           and POGODBA_ID=:Pog'
      '                           and VRSTA_STORITVE = :Vrsta'
      '                           and STORITEV_ID = :Stor)'
      'union'
      'select CENIK.CENIK_AI,CENIK.DAT_VELJ_OD,CENIK_VR.CENA'
      'from CENIK,CENIK_VR'
      'where CENIK_VR.SES_CENIK_AI = CENIK.CENIK_AI'
      '  and CENIK_VR.VALUTA_ID = :Val'
      '  and CENIK.POGODBA_ID = :Pog'
      '  and CENIK.OBRAT_ID = :Obrat'
      '  and CENIK.VRSTA_STORITVE = :Vrsta'
      '  and CENIK.STORITEV_ID = :Stor'
      '  and CENIK.DAT_VELJ_OD >= :Dat_od'
      '  and CENIK.DAT_VELJ_OD <  :Dat_do'
      ') PRVA left outer join'
      '('
      'select CENIK.CENIK_AI,CENIK.DAT_VELJ_OD,CENIK_VR.CENA'
      'from CENIK,CENIK_VR'
      'where CENIK_VR.SES_CENIK_AI = CENIK.CENIK_AI'
      '  and CENIK_VR.VALUTA_ID = :Val'
      '  and CENIK.POGODBA_ID = :Pog'
      '  and CENIK.OBRAT_ID = :Obrat'
      '  and CENIK.VRSTA_STORITVE = :Vrsta'
      '  and CENIK.STORITEV_ID = :Stor'
      '  and CENIK.DAT_VELJ_OD >= :Dat_od'
      '  and CENIK.DAT_VELJ_OD <  :Dat_do'
      ') DRUGA on DRUGA.DAT_VELJ_OD > PRVA.DAT_VELJ_OD'
      
        '  LEFT OUTER JOIN CENIK_SEST ON PRVA.CENIK_AI=CENIK_SEST.CENIK_A' +
        'I'
      'WHERE ISNULL(CENIK_SEST.VRSTA_STORITVE,1) = 1'
      
        'GROUP BY PRVA.DAT_VELJ_OD, PRVA.CENA, PRVA.CENIK_AI,CENIK_SEST.K' +
        'OLICINA'
      ') A'
      '')
    Left = 116
    Top = 210
    ParamData = <
      item
        Name = 'DAT_DO'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'VRSTA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DAT_OD'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'VAL'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'POG'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'STOR'
        DataType = ftInteger
        ParamType = ptInput
      end>
  end
  object sqlInsertPRIJ_Dnevni: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'INSERT INTO PREMESTITEV'
      
        '(PRIJAVA_ID, PREMESTITEV_ID, OBRAT_ID, VRSTA_PROSTORA, TIP_PROST' +
        'OR_ID,'
      
        ' PROSTOR_ID, STATUS, DAT_ZAC, DAT_KON, VRSTA_STORITVE, STORITEV_' +
        'ID, CENIK_AI, CENA_SIT, CENA_VLT, PAKET_DS,'
      
        ' JEZIKOVNA_SKUPINA, VALUTA_ID, POPUST_ID, POPUST_ODS, AG_POPUST_' +
        'ID, AG_POPUST_ODS,'
      ' PRIJAVLJEN, KOLICINA, IZPIS_DANE, NAC_OBR_STORITEV, POGODBA_ID,'
      
        ' OSEBA_ID, OBLIKA_STORITVE, OBROKI, KUHINJA_ID, KUHINJA_ID_K, KU' +
        'HINJA_ID_V, RECEPTOR_ID )'
      'SELECT   :P_Id as PRIJAVA_ID,'
      '         rownum + :Pr_Id PREMESTITEV_ID,'
      '         CENIK.OBRAT_ID,'
      '         :VP_Id as VRSTA_PROSTORA,'
      '         :TP_Id as TIP_PROSTOR_ID,'
      '         :Prostor_Id as PROSTOR_ID,'
      '         case when DATUM.DATUM < :DatObr then '#39'N'#39
      '              when DATUM.DATUM > :DatObr then '#39'B'#39
      '              else '#39'A'#39' end STATUS,'
      '         DATUM.DATUM as DAT_ZAC,'
      '         DATUM.DATUM+1 as DAT_KON,'
      '         CENIK.VRSTA_STORITVE,'
      '         CENIK.STORITEV_ID,'
      '         coalesce(CD.CENIK_AI,CENIK.CENIK_AI) as CENIK_AI,'
      '         case when :Fiks_cena<>0 then :Fiks_cena else'
      
        '         ((coalesce(CD.CENA_IZHODNA,case when (mod(to_char(DATUM' +
        '.DATUM, '#39'J'#39'), 7) + 1 in (5,6)) OR (PRAZ.DATUM is not null)'
      
        '                                       then case when CENIK_VR.C' +
        'ENA2=0 then CENIK_VR.CENA else CENIK_VR.CENA2 end / coalesce(CS.' +
        'KOLICINA,1)'
      
        '                                       else CENIK_VR.CENA / coal' +
        'esce(CS.KOLICINA,1)'
      '                                       end)'
      '         )'
      
        '         * ((100-:PopAg_ods) / 100) * ((100-:Pop_ods) / 100)) - ' +
        ':Korekcija_cene end as CENA_SIT,'
      '         0 as CENA_VLT,'
      '         0.0 PAKET_DS,'
      '         :JS_Id as JEZIKOVNA_SKUPINA,'
      '         CENIK_VR.VALUTA_ID,'
      '         :Pop_Id as POPUST_ID,'
      '         :Pop_ods as POPUST_ODS,'
      '         :PopAg_Id as AG_POPUST_ID,'
      '         :PopAg_ods as AG_POPUST_ODS,'
      '         :Prijavlen as PRIJAVLJEN,'
      '         :Kol as KOLICINA,'
      '         :Izpis as IZPIS_DANE,'
      '         :Nac_obr as NAC_OBR_STORITEV,'
      '         CENIK.POGODBA_ID,'
      '         :SM_Id as OSEBA_ID,'
      '         :Oblika as OBLIKA_STORITVE,'
      '         :Obroki as OBROKI,'
      '         SK_Z.STR_MESTO_ID as KUHINJA_ID,'
      '         SK_K.STR_MESTO_ID as KUHINJA_ID_K,'
      '         SK_V.STR_MESTO_ID as KUHINJA_ID_V,'
      '         :Oseba_Id as RECEPTOR_ID'
      'from DATUM'
      
        '     inner join CENIK on DATUM.DATUM between CENIK.DAT_VELJ_OD a' +
        'nd CENIK.DAT_VELJ_DO'
      '                     and CENIK.POGODBA_ID=:PogId'
      '                     and CENIK.OBRAT_ID=:ObrId'
      '                     and CENIK.VRSTA_STORITVE=:VS'
      '                     and CENIK.STORITEV_ID=:Sid'
      
        '     inner join CENIK_VR on CENIK_VR.SES_CENIK_AI = CENIK.CENIK_' +
        'AI'
      '                        and CENIK_VR.VALUTA_ID=:ValId'
      
        '     left outer join CENIK_SEST CS on CS.CENIK_AI = CENIK.CENIK_' +
        'AI'
      '                                  and CS.VRSTA_STORITVE = 1'
      
        '     left outer join CENIK_DNEVNI CD on CD.CENIK_ID = CENIK.CENI' +
        'K_ID'
      
        '                                    and CD.VRSTA_STORITVE = CENI' +
        'K.VRSTA_STORITVE'
      
        '                                    and CD.STORITEV_ID = CENIK.S' +
        'TORITEV_ID'
      
        '                                    and CD.VALUTA_ID = CENIK_VR.' +
        'VALUTA_ID'
      '                                    and CD.DATUM = DATUM.DATUM'
      
        '                                    and (TIP_PROSTOR_ID=:TP_Id o' +
        'r TIP_PROSTOR_ID=0)'
      '     left outer join PRAZNIKI PRAZ on PRAZ.DATUM = DATUM.DATUM'
      
        '                                  and coalesce(PRAZ.OBRACUN_ODBI' +
        'TKA,0) = 1'
      
        '                                  and (PRAZ.OBRAT_ID = CENIK.OBR' +
        'AT_ID OR PRAZ.OBRAT_ID is null)'
      
        '     left outer join (select C.CENIK_AI, MIN(CS.STORITEV_ID) OBR' +
        'OK_ID,'
      
        '                             MAX(CASE STORITEV.TIP_OBROK WHEN '#39'Z' +
        #39' THEN CS.STORITEV_ID END) Z_ID,'
      
        '                             MAX(CASE STORITEV.TIP_OBROK WHEN '#39'K' +
        #39' THEN CS.STORITEV_ID END) K_ID,'
      
        '                             MAX(CASE STORITEV.TIP_OBROK WHEN '#39'V' +
        #39' THEN CS.STORITEV_ID END) V_ID,'
      
        '                             SUM(CASE STORITEV.TIP_OBROK WHEN '#39'Z' +
        #39' THEN 1 ELSE 0 END) ||'
      
        '                             SUM(CASE STORITEV.TIP_OBROK WHEN '#39'K' +
        #39' THEN 1 ELSE 0 END) ||'
      
        '                             SUM(CASE STORITEV.TIP_OBROK WHEN '#39'V' +
        #39' THEN 1 ELSE 0 END) AS OBROKI'
      '                      from CENIK C'
      
        '                           inner join CENIK_SEST CS on CS.CENIK_' +
        'AI = C.CENIK_AI'
      
        '                                                   and CS.VRSTA_' +
        'STORITVE = 2'
      
        '                           inner join STORITEV on STORITEV.STORI' +
        'TEV_ID = CS.STORITEV_ID'
      
        '                                              and STORITEV.VRSTA' +
        '_STORITVE = CS.VRSTA_STORITVE'
      '                      group by C.CENIK_AI'
      
        '                     ) OBROKI on OBROKI.CENIK_AI = CENIK.CENIK_A' +
        'I'
      
        '     left outer join STORITEV S_Z on S_Z.STORITEV_ID = coalesce(' +
        'OBROKI.Z_ID,OBROKI.OBROK_ID)'
      '                                 and S_Z.VRSTA_STORITVE = 2'
      
        '     left outer join STORITEV_KRITERIJ SK_Z on SK_Z.KRITERIJ_ID ' +
        '= S_Z.KRITERIJ_ID_1'
      
        '                                           and SK_Z.SKUPINA_ID =' +
        ' 1'
      
        '                                         and (coalesce(SK_Z.OBRA' +
        'T_ID,0)=0 OR SK_Z.OBRAT_ID=CENIK.OBRAT_ID)'
      
        '     left outer join STORITEV S_K on S_K.STORITEV_ID = coalesce(' +
        'OBROKI.K_ID,OBROKI.OBROK_ID)'
      '                                 and S_K.VRSTA_STORITVE = 2'
      
        '     left outer join STORITEV_KRITERIJ SK_K on SK_K.KRITERIJ_ID ' +
        '= S_K.KRITERIJ_ID_1'
      
        '                                           and SK_K.SKUPINA_ID =' +
        ' 1'
      
        '                                           and (coalesce(SK_K.OB' +
        'RAT_ID,0)=0 OR SK_K.OBRAT_ID=CENIK.OBRAT_ID)'
      
        '     left outer join STORITEV S_V on S_V.STORITEV_ID = coalesce(' +
        'OBROKI.V_ID,OBROKI.OBROK_ID)'
      '                                 and S_V.VRSTA_STORITVE = 2'
      
        '     left outer join STORITEV_KRITERIJ SK_V on SK_V.KRITERIJ_ID ' +
        '= S_V.KRITERIJ_ID_1'
      
        '                                           and SK_V.SKUPINA_ID =' +
        ' 1'
      
        '                                           and (coalesce(SK_V.OB' +
        'RAT_ID,0)=0 OR SK_V.OBRAT_ID=CENIK.OBRAT_ID)'
      'where DATUM.DATUM between :DatOd and :DatDo')
    Left = 48
    Top = 362
    ParamData = <
      item
        Name = 'P_ID'
        ParamType = ptInput
      end
      item
        Name = 'PR_ID'
        ParamType = ptInput
      end
      item
        Name = 'VP_ID'
        ParamType = ptInput
      end
      item
        Name = 'TP_ID'
        ParamType = ptInput
      end
      item
        Name = 'PROSTOR_ID'
        ParamType = ptInput
      end
      item
        Name = 'DATOBR'
        ParamType = ptInput
      end
      item
        Name = 'FIKS_CENA'
        ParamType = ptInput
      end
      item
        Name = 'POPAG_ODS'
        ParamType = ptInput
      end
      item
        Name = 'POP_ODS'
        ParamType = ptInput
      end
      item
        Name = 'KOREKCIJA_CENE'
        ParamType = ptInput
      end
      item
        Name = 'JS_ID'
        ParamType = ptInput
      end
      item
        Name = 'POP_ID'
        ParamType = ptInput
      end
      item
        Name = 'POPAG_ID'
        ParamType = ptInput
      end
      item
        Name = 'PRIJAVLEN'
        ParamType = ptInput
      end
      item
        Name = 'KOL'
        ParamType = ptInput
      end
      item
        Name = 'IZPIS'
        ParamType = ptInput
      end
      item
        Name = 'NAC_OBR'
        ParamType = ptInput
      end
      item
        Name = 'SM_ID'
        ParamType = ptInput
      end
      item
        Name = 'OBLIKA'
        ParamType = ptInput
      end
      item
        Name = 'OBROKI'
        ParamType = ptInput
      end
      item
        Name = 'OSEBA_ID'
        ParamType = ptInput
      end
      item
        Name = 'POGID'
        ParamType = ptInput
      end
      item
        Name = 'OBRID'
        ParamType = ptInput
      end
      item
        Name = 'VS'
        ParamType = ptInput
      end
      item
        Name = 'SID'
        ParamType = ptInput
      end
      item
        Name = 'VALID'
        ParamType = ptInput
      end
      item
        Name = 'DATOD'
        ParamType = ptInput
      end
      item
        Name = 'DATDO'
        ParamType = ptInput
      end>
  end
  object sqlInsertPRIJ_REZERV: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'INSERT INTO PREMESTITEV'
      
        '(PRIJAVA_ID, PREMESTITEV_ID, OBRAT_ID, VRSTA_PROSTORA, TIP_PROST' +
        'OR_ID,'
      
        ' PROSTOR_ID, STATUS, DAT_ZAC, DAT_KON, VRSTA_STORITVE, STORITEV_' +
        'ID, CENIK_AI, CENA_SIT, CENA_VLT, PAKET_DS,'
      
        ' JEZIKOVNA_SKUPINA, VALUTA_ID, POPUST_ID, POPUST_ODS, AG_POPUST_' +
        'ID, AG_POPUST_ODS,'
      ' PRIJAVLJEN, KOLICINA, IZPIS_DANE, NAC_OBR_STORITEV, POGODBA_ID,'
      ' OSEBA_ID, OBLIKA_STORITVE, OBROKI, RECEPTOR_ID,'
      ' KUHINJA_ID, KUHINJA_ID_K, KUHINJA_ID_V)'
      'SELECT   :P_Id as PRIJAVA_ID,'
      '         rownum + :Pr_Id PREMESTITEV_ID,'
      '         :ObrId,'
      '         :VP_Id as VRSTA_PROSTORA,'
      '         :TP_Id as TIP_PROSTOR_ID,'
      '         :Prostor_Id as PROSTOR_ID,'
      '         case when DATUM.DATUM < :DatObr then '#39'N'#39
      '              when DATUM.DATUM > :DatObr then '#39'B'#39
      '              else '#39'A'#39' end STATUS,'
      '         DATUM.DATUM as DAT_ZAC,'
      '         DATUM.DATUM+1 as DAT_KON,'
      '         CENIK.VRSTA_STORITVE,'
      '         CENIK.STORITEV_ID,'
      '         coalesce(CD.CENIK_AI,CENIK.CENIK_AI) as CENIK_AI,'
      '         case when :Fiks_cena<>0 then :Fiks_cena'
      '              when :PopAg_ods=100 then 0.0 else'
      
        '         (coalesce(RSD.CENA, case when coalesce(RS.FIKSNA_CENA,'#39 +
        'N'#39')='#39'D'#39' and RS.CENA is not null'
      
        '                                 then RS.CENA / coalesce(CS.KOLI' +
        'CINA,1)'
      '                                 else (coalesce(CD.CENA_IZHODNA,'
      
        '                                              case when (mod(to_' +
        'char(DATUM.DATUM, '#39'J'#39'), 7) + 1 in (5,6)) OR (PRAZ.DATUM is not n' +
        'ull)'
      
        '                                                   then case whe' +
        'n CENIK_VR.CENA2=0 then CENIK_VR.CENA else CENIK_VR.CENA2 end / ' +
        'coalesce(CS.KOLICINA,1)'
      
        '                                                   else CENIK_VR' +
        '.CENA / coalesce(CS.KOLICINA,1)'
      '                                                   end)'
      '                                       )'
      
        '                                       * ((100-coalesce(RSD.AG_P' +
        'OPUST_ODS,RS.AG_POPUST_ODS,0)) / 100)'
      '                                 end)'
      
        '          * ((100-:Pop_ods) / 100)) - :Korekcija_cene end as CEN' +
        'A_SIT,'
      '         0.0 as CENA_VLT,'
      
        '         case when mod((DATUM.DATUM-:DatOd) + case when (DATUM.D' +
        'ATUM-:DatOd) < CS.KOLICINA then 0 else 1 end, coalesce(CS.KOLICI' +
        'NA,1))=0 AND'
      
        '                   case when ((DATUM.DATUM-:DatOd) < CS.KOLICINA' +
        ') OR (coalesce(DS.PER_STAY,0)=0) then 1 else 0 end = 1'
      '              then coalesce(DS.CENA,0) else 0 end'
      
        '         * ((100-coalesce(RSD.AG_POPUST_ODS,RS.AG_POPUST_ODS,0))' +
        ' / 100) * ((100-:Pop_ods) / 100) as PAKET_DS,'
      '--         0.0 as PAKET_DS,'
      '         :JS_Id as JEZIKOVNA_SKUPINA,'
      '         CENIK_VR.VALUTA_ID,'
      '         :Pop_Id as POPUST_ID,'
      '         :Pop_ods as POPUST_ODS,'
      '         :PopAg_Id as AG_POPUST_ID,'
      
        '         case when :PopAg_ods=100 then 100 else coalesce(RSD.AG_' +
        'POPUST_ODS,RS.AG_POPUST_ODS,:PopAg_ods) end as AG_POPUST_ODS,'
      '         :Prijavlen as PRIJAVLJEN,'
      '         :Kol as KOLICINA,'
      '         :Izpis as IZPIS_DANE,'
      '         :Nac_obr as NAC_OBR_STORITEV,'
      '         CENIK.POGODBA_ID,'
      '         :SM_Id as OSEBA_ID,'
      '         :Oblika as OBLIKA_STORITVE,'
      '         coalesce(RSD.OBROKI,:Obroki) as OBROKI,'
      '         :Oseba_Id as RECEPTOR_ID,'
      '         RSD.KUHINJA_ID,'
      '         RSD.KUHINJA_ID_K,'
      '         RSD.KUHINJA_ID_V'
      'from DATUM'
      
        '     left outer join REZERV_STORITVE_DNEVNI RSD on RSD.DATUM = D' +
        'ATUM.DATUM'
      
        '                                          --     and RSD.POGODBA' +
        '_ID=:PogId'
      
        '                                               and RSD.VRSTA_STO' +
        'RITVE=:VS'
      
        '                                               and RSD.REZERVACI' +
        'JA_ID = :RezId'
      
        '                                               and RSD.DOLOCILO_' +
        'ID = :DolId'
      
        '                                               and RSD.ID_PROFIL' +
        ' = :ProfilId'
      
        '     left outer join REZERV_STORITVE RS on RS.REZERVACIJA_ID = :' +
        'RezId'
      '                                  and RS.DOLOCILO_ID = :DolId'
      '                                  and RS.VRSTA_STORITVE = :VS'
      '                                  and RS.STORITEV_ID = :Sid'
      
        '     inner join CENIK on DATUM.DATUM between CENIK.DAT_VELJ_OD a' +
        'nd CENIK.DAT_VELJ_DO'
      
        '                     and CENIK.POGODBA_ID = coalesce(RSD.POGODBA' +
        '_ID,RS.POGODBA_ID,:PogId)'
      
        '                     and CENIK.OBRAT_ID = coalesce(RSD.OBRAT_ID,' +
        'RS.OBRAT_ID,:ObrId)'
      
        '                     and CENIK.VRSTA_STORITVE = coalesce(RSD.VRS' +
        'TA_STORITVE,RS.VRSTA_STORITVE,:VS)'
      
        '                     and CENIK.STORITEV_ID = coalesce(RSD.STORIT' +
        'EV_ID,RS.STORITEV_ID,:Sid)'
      
        '     inner join CENIK_VR on CENIK_VR.SES_CENIK_AI = CENIK.CENIK_' +
        'AI'
      
        '                        and CENIK_VR.VALUTA_ID = coalesce(RSD.VA' +
        'LUTA_ID,RS.VALUTA_ID,:ValId)'
      
        '     left outer join CENIK_SEST CS on CS.CENIK_AI = CENIK.CENIK_' +
        'AI'
      '                                  and CS.VRSTA_STORITVE = 1'
      
        '     left outer join (select CSD.CENIK_AI, max(PER_STAY) PER_STA' +
        'Y, sum(CSD.KOLICINA*CSV.CENA) CENA'
      '                        from CENIK_SEST CSD'
      
        '                             inner join CENIK_SESTAV_VR CSV on C' +
        'SV.SES_CENIK_AI = CSD.SES_CENIK_AI'
      '                       where CSD.VRSTA_STORITVE>=5'
      
        '                      group by CSD.CENIK_AI) DS on DS.CENIK_AI =' +
        ' CENIK.CENIK_AI'
      
        '     left outer join CENIK_DNEVNI CD on CD.CENIK_ID = CENIK.CENI' +
        'K_ID'
      
        '                                    and CD.VRSTA_STORITVE = CENI' +
        'K.VRSTA_STORITVE'
      
        '                                    and CD.STORITEV_ID = CENIK.S' +
        'TORITEV_ID'
      
        '                                    and CD.VALUTA_ID = CENIK_VR.' +
        'VALUTA_ID'
      '                                    and CD.DATUM = DATUM.DATUM'
      
        '                                    and (TIP_PROSTOR_ID=:TP_Id o' +
        'r TIP_PROSTOR_ID=0)'
      '     left outer join PRAZNIKI PRAZ on PRAZ.DATUM = DATUM.DATUM'
      
        '                                  and coalesce(PRAZ.OBRACUN_ODBI' +
        'TKA,0) = 1'
      
        '                                  and (PRAZ.OBRAT_ID = CENIK.OBR' +
        'AT_ID OR PRAZ.OBRAT_ID is null)'
      'where DATUM.DATUM between :DatOd and :DatDo')
    Left = 320
    Top = 362
    ParamData = <
      item
        Name = 'P_ID'
        ParamType = ptInput
      end
      item
        Name = 'PR_ID'
        ParamType = ptInput
      end
      item
        Name = 'OBRID'
        ParamType = ptInput
      end
      item
        Name = 'VP_ID'
        ParamType = ptInput
      end
      item
        Name = 'TP_ID'
        ParamType = ptInput
      end
      item
        Name = 'PROSTOR_ID'
        ParamType = ptInput
      end
      item
        Name = 'DATOBR'
        ParamType = ptInput
      end
      item
        Name = 'FIKS_CENA'
        ParamType = ptInput
      end
      item
        Name = 'POPAG_ODS'
        ParamType = ptInput
      end
      item
        Name = 'POP_ODS'
        ParamType = ptInput
      end
      item
        Name = 'KOREKCIJA_CENE'
        ParamType = ptInput
      end
      item
        Name = 'DATOD'
        ParamType = ptInput
      end
      item
        Name = 'JS_ID'
        ParamType = ptInput
      end
      item
        Name = 'POP_ID'
        ParamType = ptInput
      end
      item
        Name = 'POPAG_ID'
        ParamType = ptInput
      end
      item
        Name = 'PRIJAVLEN'
        ParamType = ptInput
      end
      item
        Name = 'KOL'
        ParamType = ptInput
      end
      item
        Name = 'IZPIS'
        ParamType = ptInput
      end
      item
        Name = 'NAC_OBR'
        ParamType = ptInput
      end
      item
        Name = 'SM_ID'
        ParamType = ptInput
      end
      item
        Name = 'OBLIKA'
        ParamType = ptInput
      end
      item
        Name = 'OBROKI'
        ParamType = ptInput
      end
      item
        Name = 'OSEBA_ID'
        ParamType = ptInput
      end
      item
        Name = 'VS'
        ParamType = ptInput
      end
      item
        Name = 'REZID'
        ParamType = ptInput
      end
      item
        Name = 'DOLID'
        ParamType = ptInput
      end
      item
        Name = 'PROFILID'
        ParamType = ptInput
      end
      item
        Name = 'SID'
        ParamType = ptInput
      end
      item
        Name = 'POGID'
        ParamType = ptInput
      end
      item
        Name = 'VALID'
        ParamType = ptInput
      end
      item
        Name = 'DATDO'
        ParamType = ptInput
      end>
  end
  object sqlInsertPRIJ_save_paket: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'INSERT INTO PREMESTITEV'
      
        '(PRIJAVA_ID, PREMESTITEV_ID, OBRAT_ID, VRSTA_PROSTORA, TIP_PROST' +
        'OR_ID,'
      
        ' PROSTOR_ID, STATUS, DAT_ZAC, DAT_KON, VRSTA_STORITVE, STORITEV_' +
        'ID, CENIK_AI, CENA_SIT, CENA_VLT, PAKET_DS,'
      
        ' JEZIKOVNA_SKUPINA, VALUTA_ID, POPUST_ID, POPUST_ODS, AG_POPUST_' +
        'ID, AG_POPUST_ODS,'
      ' PRIJAVLJEN, KOLICINA, IZPIS_DANE, NAC_OBR_STORITEV, POGODBA_ID,'
      ' OSEBA_ID, OBLIKA_STORITVE, OBROKI, RECEPTOR_ID )'
      'SELECT   :P_Id as PRIJAVA_ID,'
      '         rownum + :Pr_Id PREMESTITEV_ID,'
      '         CENIK.OBRAT_ID,'
      '         :VP_Id as VRSTA_PROSTORA,'
      '         :TP_Id as TIP_PROSTOR_ID,'
      '         :Prostor_Id as PROSTOR_ID,'
      '         case when DATUM.DATUM < :DatObr then '#39'N'#39
      '              when DATUM.DATUM > :DatObr then '#39'B'#39
      '              else '#39'A'#39' end STATUS,'
      '         DATUM.DATUM as DAT_ZAC,'
      '         DATUM.DATUM+1 as DAT_KON,'
      '         CENIK.VRSTA_STORITVE,'
      '         CENIK.STORITEV_ID,'
      '         coalesce(CD.CENIK_AI,CENIK.CENIK_AI) as CENIK_AI,'
      
        '         (coalesce(CD.CENA_IZHODNA,case when (mod(to_char(DATUM.' +
        'DATUM, '#39'J'#39'), 7) + 1 in (5,6)) OR (PRAZ.DATUM is not null)'
      
        '                                       then case when CENIK_VR.C' +
        'ENA2=0 then CENIK_VR.CENA else CENIK_VR.CENA2 end / coalesce(CS.' +
        'KOLICINA,1)'
      
        '                                       else CENIK_VR.CENA / coal' +
        'esce(CS.KOLICINA,1)'
      '                                       end)'
      '         - (coalesce(DS.CENA,0) / coalesce(CS.KOLICINA,1))'
      
        'PAKET!         + case when remainder((DATUM.DATUM-:DatOd), coale' +
        'sce(CS.KOLICINA,1))=0 then coalesce(DS.CENA,0) else 0 end'
      '         )'
      
        '         * ((100-:PopAg_ods) / 100) * ((100-:Pop_ods) / 100) as ' +
        'CENA_SIT,'
      '         0 as CENA_VLT,'
      
        '         case when remainder((DATUM.DATUM-:DatOd), coalesce(CS.K' +
        'OLICINA,1))=0 then coalesce(DS.CENA,0) else 0 end'
      
        '         * ((100-:PopAg_ods) / 100) * ((100-:Pop_ods) / 100) as ' +
        'PAKET_DS,'
      '         :JS_Id as JEZIKOVNA_SKUPINA,'
      '         CENIK_VR.VALUTA_ID,'
      '         :Pop_Id as POPUST_ID,'
      '         :Pop_ods as POPUST_ODS,'
      '         :PopAg_Id as AG_POPUST_ID,'
      '         :PopAg_ods as AG_POPUST_ODS,'
      '         :Prijavlen as PRIJAVLJEN,'
      '         :Kol as KOLICINA,'
      '         :Izpis as IZPIS_DANE,'
      '         :Nac_obr as NAC_OBR_STORITEV,'
      '         CENIK.POGODBA_ID,'
      '         :SM_Id as OSEBA_ID,'
      '         :Oblika as OBLIKA_STORITVE,'
      '         :Obroki as OBROKI,'
      '         :Oseba_Id as RECEPTOR_ID'
      'from DATUM'
      
        '     inner join CENIK on DATUM.DATUM between CENIK.DAT_VELJ_OD a' +
        'nd CENIK.DAT_VELJ_DO'
      '                     and CENIK.POGODBA_ID=:PogId'
      '                     and CENIK.OBRAT_ID=:ObrId'
      '                     and CENIK.VRSTA_STORITVE=:VS'
      '                     and CENIK.STORITEV_ID=:Sid'
      
        '     inner join CENIK_VR on CENIK_VR.SES_CENIK_AI = CENIK.CENIK_' +
        'AI'
      '                        and CENIK_VR.VALUTA_ID=:ValId'
      
        '     left outer join CENIK_SEST CS on CS.CENIK_AI = CENIK.CENIK_' +
        'AI'
      '                                  and CS.VRSTA_STORITVE = 1'
      
        '     left outer join (select CSD.CENIK_AI, sum(CSD.KOLICINA*CSV.' +
        'CENA) CENA'
      '                        from CENIK_SEST CSD'
      
        '                             inner join CENIK_SESTAV_VR CSV on C' +
        'SV.SES_CENIK_AI = CSD.SES_CENIK_AI'
      '                       where CSD.VRSTA_STORITVE>=5'
      
        '                      group by CSD.CENIK_AI) DS on DS.CENIK_AI =' +
        ' CENIK.CENIK_AI'
      
        '     left outer join CENIK_DNEVNI CD on CD.CENIK_ID = CENIK.CENI' +
        'K_ID'
      
        '                                    and CD.VRSTA_STORITVE = CENI' +
        'K.VRSTA_STORITVE'
      
        '                                    and CD.STORITEV_ID = CENIK.S' +
        'TORITEV_ID'
      
        '                                    and CD.VALUTA_ID = CENIK_VR.' +
        'VALUTA_ID'
      '                                    and CD.DATUM = DATUM.DATUM'
      
        '                                    and (TIP_PROSTOR_ID=:TP_Id o' +
        'r TIP_PROSTOR_ID=0)'
      '     left outer join PRAZNIKI PRAZ on PRAZ.DATUM = DATUM.DATUM'
      
        '                                  and (PRAZ.OBRAT_ID = CENIK.OBR' +
        'AT_ID OR PRAZ.OBRAT_ID is null)'
      'where DATUM.DATUM between :DatOd and :DatDo')
    Left = 824
    Top = 418
    ParamData = <
      item
        Name = 'P_ID'
        ParamType = ptInput
      end
      item
        Name = 'PR_ID'
        ParamType = ptInput
      end
      item
        Name = 'VP_ID'
        ParamType = ptInput
      end
      item
        Name = 'TP_ID'
        ParamType = ptInput
      end
      item
        Name = 'PROSTOR_ID'
        ParamType = ptInput
      end
      item
        Name = 'DATOBR'
        ParamType = ptInput
      end
      item
        Name = 'DATOD'
        ParamType = ptInput
      end
      item
        Name = 'POPAG_ODS'
        ParamType = ptInput
      end
      item
        Name = 'POP_ODS'
        ParamType = ptInput
      end
      item
        Name = 'JS_ID'
        ParamType = ptInput
      end
      item
        Name = 'POP_ID'
        ParamType = ptInput
      end
      item
        Name = 'POPAG_ID'
        ParamType = ptInput
      end
      item
        Name = 'PRIJAVLEN'
        ParamType = ptInput
      end
      item
        Name = 'KOL'
        ParamType = ptInput
      end
      item
        Name = 'IZPIS'
        ParamType = ptInput
      end
      item
        Name = 'NAC_OBR'
        ParamType = ptInput
      end
      item
        Name = 'SM_ID'
        ParamType = ptInput
      end
      item
        Name = 'OBLIKA'
        ParamType = ptInput
      end
      item
        Name = 'OBROKI'
        ParamType = ptInput
      end
      item
        Name = 'OSEBA_ID'
        ParamType = ptInput
      end
      item
        Name = 'POGID'
        ParamType = ptInput
      end
      item
        Name = 'OBRID'
        ParamType = ptInput
      end
      item
        Name = 'VS'
        ParamType = ptInput
      end
      item
        Name = 'SID'
        ParamType = ptInput
      end
      item
        Name = 'VALID'
        ParamType = ptInput
      end
      item
        Name = 'DATDO'
        ParamType = ptInput
      end>
  end
  object sqlInsertPodaljsaj: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'INSERT INTO PREMESTITEV'
      
        '(PRIJAVA_ID, PREMESTITEV_ID, OBRAT_ID, VRSTA_PROSTORA, TIP_PROST' +
        'OR_ID,'
      
        ' PROSTOR_ID, STATUS, DAT_ZAC, DAT_KON, VRSTA_STORITVE, STORITEV_' +
        'ID, CENIK_AI, CENA_SIT, CENA_VLT, PAKET_DS,'
      
        ' JEZIKOVNA_SKUPINA, VALUTA_ID, POPUST_ID, POPUST_ODS, AG_POPUST_' +
        'ID, AG_POPUST_ODS,'
      ' PRIJAVLJEN, KOLICINA, IZPIS_DANE, NAC_OBR_STORITEV, POGODBA_ID,'
      
        ' OSEBA_ID, OBLIKA_STORITVE, OBROKI, DIETA_ID, KUHINJA_ID, KUHINJ' +
        'A_ID_K, KUHINJA_ID_V, RECEPTOR_ID )'
      ' select    P.PRIJAVA_ID, rownum + :Zap_Id,'
      '           P.OBRAT_ID,'
      '           P.VRSTA_PROSTORA,'
      '           P.TIP_PROSTOR_ID,'
      '           P.PROSTOR_ID,'
      '           case when DATUM.DATUM < :DatObr then '#39'N'#39
      '                when DATUM.DATUM > :DatObr then '#39'B'#39
      '                else '#39'A'#39' end STATUS,'
      '           DATUM.DATUM,'
      '           DATUM.DATUM+1,'
      '           P.VRSTA_STORITVE,'
      '           P.STORITEV_ID,'
      
        '           coalesce(CD.CENIK_AI,CENIK.CENIK_AI,P.CENIK_AI) as CE' +
        'NIK_AI,'
      
        '           case when P.VRSTA_STORITVE=3 AND :FiksCena='#39'D'#39' then P' +
        '.CENA_SIT else'
      
        '           ((coalesce(CD.CENA_IZHODNA,case when (mod(to_char(DAT' +
        'UM.DATUM, '#39'J'#39'), 7) + 1 in (5,6)) OR (PRAZ.DATUM is not null)'
      
        '                                         then case when CENIK_VR' +
        '.CENA2=0 then CENIK_VR.CENA else CENIK_VR.CENA2 end / coalesce(C' +
        'S.KOLICINA,1)'
      
        '                                         else CENIK_VR.CENA / co' +
        'alesce(CS.KOLICINA,1)'
      '                                         end)'
      '           )'
      
        '           * ((100-case when RD.REZERVACIJA_ID is not null then ' +
        'case when coalesce(RSD.CENIK_AI,0)<>0 or P.AG_POPUST_ODS=100 the' +
        'n P.AG_POPUST_ODS else 0 end else P.AG_POPUST_ODS end) / 100) * ' +
        '((100-P.POPUST_ODS) / 100)) - :Korekcija_cene end as CENA_SIT,'
      '           CENA_VLT,'
      '           0.0 as PAKET_DS,'
      '           JEZIKOVNA_SKUPINA,'
      '           P.VALUTA_ID,'
      '           P.POPUST_ID,'
      '           P.POPUST_ODS,'
      '           P.AG_POPUST_ID,'
      '           case when RD.REZERVACIJA_ID is not null'
      
        '                then case when coalesce(RSD.CENIK_AI,0)<>0 or P.' +
        'AG_POPUST_ODS=100'
      '                          then P.AG_POPUST_ODS'
      '                          else 0 end'
      '                else P.AG_POPUST_ODS end as AG_POPUST_ODS,'
      '           P.PRIJAVLJEN,'
      '           P.KOLICINA,'
      '           P.IZPIS_DANE,'
      '           P.NAC_OBR_STORITEV,'
      '           P.POGODBA_ID,'
      '           P.OSEBA_ID,'
      '           P.OBLIKA_STORITVE,'
      '           P.OBROKI,'
      '           P.DIETA_ID,'
      '           P.KUHINJA_ID,'
      '           P.KUHINJA_ID_K,'
      '           P.KUHINJA_ID_V,'
      '           :Oseba_Id'
      '  from PREMESTITEV P'
      '       inner join PRIJAVA PR on PR.PRIJAVA_ID = P.PRIJAVA_ID'
      
        '       inner join DATUM on DATUM.DATUM between P.DAT_KON and :Da' +
        'tDo'
      '       inner join CENIK CC on CC.CENIK_AI = P.CENIK_AI'
      
        '       left outer join CENIK on DATUM.DATUM between CENIK.DAT_VE' +
        'LJ_OD and CENIK.DAT_VELJ_DO'
      '                       and CENIK.POGODBA_ID = P.POGODBA_ID'
      '                       and CENIK.OBRAT_ID = P.OBRAT_ID'
      
        '                       and CENIK.VRSTA_STORITVE = P.VRSTA_STORIT' +
        'VE'
      '                       and CENIK.STORITEV_ID = P.STORITEV_ID'
      
        '       inner join CENIK_VR on CENIK_VR.SES_CENIK_AI = coalesce(C' +
        'ENIK.CENIK_AI,CC.CENIK_AI)'
      '                          and CENIK_VR.VALUTA_ID = P.VALUTA_ID'
      
        '       left outer join CENIK_SEST CS ON CS.CENIK_AI = coalesce(C' +
        'ENIK.CENIK_AI,CC.CENIK_AI)'
      '                                    and CS.VRSTA_STORITVE = 1'
      
        '       left outer join CENIK_DNEVNI CD on CD.POGODBA_ID = P.POGO' +
        'DBA_ID'
      
        '                                     and CD.OBRAT_ID = P.OBRAT_I' +
        'D'
      
        '                                     and CD.VRSTA_STORITVE = P.V' +
        'RSTA_STORITVE'
      
        '                                     and CD.STORITEV_ID = P.STOR' +
        'ITEV_ID'
      
        '                                     and CD.VALUTA_ID = P.VALUTA' +
        '_ID'
      '                                     and CD.DATUM = DATUM.DATUM'
      
        '                                     and (CD.TIP_PROSTOR_ID=P.TI' +
        'P_PROSTOR_ID or CD.TIP_PROSTOR_ID=0)'
      '       left outer join PRAZNIKI PRAZ on PRAZ.DATUM = DATUM.DATUM'
      
        '                                    and coalesce(PRAZ.OBRACUN_OD' +
        'BITKA,0) = 1'
      
        '                                    and (PRAZ.OBRAT_ID = coalesc' +
        'e(CENIK.CENIK_AI,CC.CENIK_AI) OR PRAZ.OBRAT_ID is null)'
      
        '       left outer join REZERV_STORITVE_DNEVNI RSD on RSD.REZERVA' +
        'CIJA_ID = PR.REZERVACIJA_ID and RSD.DOLOCILO_ID = PR.POSTAVKA_ID'
      
        '                                                 and RSD.CENIK_A' +
        'I = P.CENIK_AI'
      
        '                                                 and RSD.DATUM =' +
        ' DATUM.DATUM'
      
        '       left outer join REZERV_DOLOCILA RD on RD.REZERVACIJA_ID =' +
        ' PR.REZERVACIJA_ID and RD.DOLOCILO_ID = PR.POSTAVKA_ID'
      'WHERE P.PREMESTITEV_ID=:Pr_Id'
      '    AND P.PRIJAVA_ID=:P_Id')
    Left = 40
    Top = 426
    ParamData = <
      item
        Name = 'ZAP_ID'
        ParamType = ptInput
      end
      item
        Name = 'DATOBR'
        ParamType = ptInput
      end
      item
        Name = 'FIKSCENA'
        ParamType = ptInput
      end
      item
        Name = 'KOREKCIJA_CENE'
        ParamType = ptInput
      end
      item
        Name = 'OSEBA_ID'
        ParamType = ptInput
      end
      item
        Name = 'DATDO'
        ParamType = ptInput
      end
      item
        Name = 'PR_ID'
        ParamType = ptInput
      end
      item
        Name = 'P_ID'
        ParamType = ptInput
      end>
  end
  object sqlUpdatePRIJ_Dnevni: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'UPDATE PREMESTITEV SET OBRAT_ID = :ObrId'
      
        '                     , OSEBA_ID = case when OSEBA_ID=OBRAT_ID th' +
        'en :ObrId else OSEBA_ID end'
      '                     , TIP_PROSTOR_ID = :TP_Id'
      '                     , PROSTOR_ID = :Prostor_Id'
      '                     , STORITEV_ID = :Sid'
      '                     , POGODBA_ID = :PogId'
      '                     , CENIK_AI ='
      
        '                               ( select   coalesce(CD.CENIK_AI,C' +
        'ENIK.CENIK_AI)'
      '                                from DATUM'
      
        '                                     inner join CENIK on DATUM.D' +
        'ATUM between CENIK.DAT_VELJ_OD and CENIK.DAT_VELJ_DO'
      
        '                                                     and CENIK.P' +
        'OGODBA_ID=:PogId'
      
        '                                                     and CENIK.O' +
        'BRAT_ID=:ObrId'
      
        '                                                     and CENIK.V' +
        'RSTA_STORITVE=:VS'
      
        '                                                     and CENIK.S' +
        'TORITEV_ID=:Sid'
      
        '                                     inner join CENIK_VR on CENI' +
        'K_VR.SES_CENIK_AI = CENIK.CENIK_AI'
      
        '                                                        and CENI' +
        'K_VR.VALUTA_ID=:ValId'
      
        '                                     left outer join CENIK_SEST ' +
        'CS on CS.CENIK_AI = CENIK.CENIK_AI'
      
        '                                                                ' +
        '  and CS.VRSTA_STORITVE = 1'
      
        '                                     left outer join CENIK_DNEVN' +
        'I CD on CD.CENIK_ID = CENIK.CENIK_ID'
      
        '                                                                ' +
        '    and CD.VRSTA_STORITVE = CENIK.VRSTA_STORITVE'
      
        '                                                                ' +
        '    and CD.STORITEV_ID = CENIK.STORITEV_ID'
      
        '                                                                ' +
        '    and CD.VALUTA_ID = CENIK_VR.VALUTA_ID'
      
        '                                                                ' +
        '    and CD.DATUM = DATUM.DATUM'
      
        '                                                                ' +
        '    and (TIP_PROSTOR_ID=:TP_Id or TIP_PROSTOR_ID=0)'
      
        '                                     left outer join PRAZNIKI PR' +
        'AZ on PRAZ.DATUM = DATUM.DATUM'
      
        '                                                                ' +
        '  and coalesce(PRAZ.OBRACUN_ODBITKA,0) = 1'
      
        '                                                                ' +
        '  and (PRAZ.OBRAT_ID = CENIK.OBRAT_ID OR PRAZ.OBRAT_ID is null)'
      
        '                                where DATUM.DATUM = PREMESTITEV.' +
        'DAT_ZAC'
      '                                )'
      '                     , CENA_SIT ='
      
        '                               ( select (coalesce(CD.CENA_IZHODN' +
        'A,case when (mod(to_char(DATUM.DATUM, '#39'J'#39'), 7) + 1 in (5,6)) OR ' +
        '(PRAZ.DATUM is not null)'
      
        '                                                                ' +
        '       then case when CENIK_VR.CENA2=0 then CENIK_VR.CENA else C' +
        'ENIK_VR.CENA2 end / coalesce(CS.KOLICINA,1)'
      
        '                                                                ' +
        '       else CENIK_VR.CENA / coalesce(CS.KOLICINA,1)'
      
        '                                                                ' +
        '       end)'
      '                                         )'
      
        '                                         * ((100-:PopAg_ods) / 1' +
        '00) * ((100-:Pop_ods) / 100) as CENA_SIT'
      '                                from DATUM'
      
        '                                     inner join CENIK on DATUM.D' +
        'ATUM between CENIK.DAT_VELJ_OD and CENIK.DAT_VELJ_DO'
      
        '                                                     and CENIK.P' +
        'OGODBA_ID=:PogId'
      
        '                                                     and CENIK.O' +
        'BRAT_ID=:ObrId'
      
        '                                                     and CENIK.V' +
        'RSTA_STORITVE=:VS'
      
        '                                                     and CENIK.S' +
        'TORITEV_ID=:Sid'
      
        '                                     inner join CENIK_VR on CENI' +
        'K_VR.SES_CENIK_AI = CENIK.CENIK_AI'
      
        '                                                        and CENI' +
        'K_VR.VALUTA_ID=:ValId'
      
        '                                     left outer join CENIK_SEST ' +
        'CS on CS.CENIK_AI = CENIK.CENIK_AI'
      
        '                                                                ' +
        '  and CS.VRSTA_STORITVE = 1'
      
        '                                     left outer join CENIK_DNEVN' +
        'I CD on CD.CENIK_ID = CENIK.CENIK_ID'
      
        '                                                                ' +
        '    and CD.VRSTA_STORITVE = CENIK.VRSTA_STORITVE'
      
        '                                                                ' +
        '    and CD.STORITEV_ID = CENIK.STORITEV_ID'
      
        '                                                                ' +
        '    and CD.VALUTA_ID = CENIK_VR.VALUTA_ID'
      
        '                                                                ' +
        '    and CD.DATUM = DATUM.DATUM'
      
        '                                                                ' +
        '    and (TIP_PROSTOR_ID=:TP_Id or TIP_PROSTOR_ID=0)'
      
        '                                     left outer join PRAZNIKI PR' +
        'AZ on PRAZ.DATUM = DATUM.DATUM'
      
        '                                                                ' +
        '  and coalesce(PRAZ.OBRACUN_ODBITKA,0) = 1'
      
        '                                                                ' +
        '  and (PRAZ.OBRAT_ID = CENIK.OBRAT_ID OR PRAZ.OBRAT_ID is null)'
      
        '                                where DATUM.DATUM = PREMESTITEV.' +
        'DAT_ZAC'
      '                                ) - :Korekcija_cene'
      '                     , CENA_VLT = 0'
      '                     , VALUTA_ID = :ValId'
      '                     , POPUST_ID = :Pop_Id'
      '                     , POPUST_ODS = :Pop_ods'
      '                     , AG_POPUST_ODS = :PopAg_ods'
      '                     , OBROKI = :Obroki'
      '                     , KUHINJA_ID = :SM_Z'
      '                     , KUHINJA_ID_K = :SM_K'
      '                     , KUHINJA_ID_V = :SM_V'
      'WHERE PREMESTITEV.PRIJAVA_ID = :P_id'
      '  AND PREMESTITEV.DAT_KON >= :DatOd'
      '  AND VRSTA_STORITVE = :VS')
    Left = 64
    Top = 498
    ParamData = <
      item
        Name = 'OBRID'
        ParamType = ptInput
      end
      item
        Name = 'TP_ID'
        ParamType = ptInput
      end
      item
        Name = 'PROSTOR_ID'
        ParamType = ptInput
      end
      item
        Name = 'SID'
        ParamType = ptInput
      end
      item
        Name = 'POGID'
        ParamType = ptInput
      end
      item
        Name = 'VS'
        ParamType = ptInput
      end
      item
        Name = 'VALID'
        ParamType = ptInput
      end
      item
        Name = 'POPAG_ODS'
        ParamType = ptInput
      end
      item
        Name = 'POP_ODS'
        ParamType = ptInput
      end
      item
        Name = 'KOREKCIJA_CENE'
        ParamType = ptInput
      end
      item
        Name = 'POP_ID'
        ParamType = ptInput
      end
      item
        Name = 'OBROKI'
        ParamType = ptInput
      end
      item
        Name = 'SM_Z'
        ParamType = ptInput
      end
      item
        Name = 'SM_K'
        ParamType = ptInput
      end
      item
        Name = 'SM_V'
        ParamType = ptInput
      end
      item
        Name = 'P_ID'
        ParamType = ptInput
      end
      item
        Name = 'DATOD'
        ParamType = ptInput
      end>
  end
  object sqlCena_dnevni: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select   DATUM.DATUM,'
      '         coalesce(CD.CENIK_AI,CENIK.CENIK_AI) as CENIK_AI,'
      
        '         (coalesce(CD.CENA_IZHODNA,case when (mod(to_char(DATUM.' +
        'DATUM, '#39'J'#39'), 7) + 1 in (5,6)) OR (PRAZ.DATUM is not null)'
      
        '                                       then case when CENIK_VR.C' +
        'ENA2=0 then CENIK_VR.CENA else CENIK_VR.CENA2 end / coalesce(CS.' +
        'KOLICINA,1)'
      
        '                                       else CENIK_VR.CENA / coal' +
        'esce(CS.KOLICINA,1)'
      '                                       end)'
      '         ) as CENA_SIT,'
      '         0.0 as PAKET_DS'
      'from DATUM'
      
        '     inner join CENIK on DATUM.DATUM between CENIK.DAT_VELJ_OD a' +
        'nd CENIK.DAT_VELJ_DO'
      '                     and CENIK.POGODBA_ID=:PogId'
      '                     and CENIK.OBRAT_ID=:ObrId'
      '                     and CENIK.VRSTA_STORITVE=:VS'
      '                     and CENIK.STORITEV_ID=:Sid'
      
        '     inner join CENIK_VR on CENIK_VR.SES_CENIK_AI = CENIK.CENIK_' +
        'AI'
      '                        and CENIK_VR.VALUTA_ID=:ValId'
      
        '     left outer join CENIK_SEST CS on CS.CENIK_AI = CENIK.CENIK_' +
        'AI'
      '                                  and CS.VRSTA_STORITVE = 1'
      
        '     left outer join CENIK_DNEVNI CD on CD.CENIK_ID = CENIK.CENI' +
        'K_ID'
      
        '                                    and CD.VRSTA_STORITVE = CENI' +
        'K.VRSTA_STORITVE'
      
        '                                    and CD.STORITEV_ID = CENIK.S' +
        'TORITEV_ID'
      
        '                                    and CD.VALUTA_ID = CENIK_VR.' +
        'VALUTA_ID'
      '                                    and CD.DATUM = DATUM.DATUM'
      
        '                                    and (TIP_PROSTOR_ID=:TP_Id o' +
        'r TIP_PROSTOR_ID=0)'
      '     left outer join PRAZNIKI PRAZ on PRAZ.DATUM = DATUM.DATUM'
      
        '                                  and coalesce(PRAZ.OBRACUN_ODBI' +
        'TKA,0) = 1'
      
        '                                  and (PRAZ.OBRAT_ID = CENIK.OBR' +
        'AT_ID OR PRAZ.OBRAT_ID is null)'
      'where DATUM.DATUM = :Datum')
    Left = 40
    Top = 287
    ParamData = <
      item
        Name = 'POGID'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'OBRID'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'VS'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'SID'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'VALID'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'TP_ID'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DATUM'
        DataType = ftDate
        ParamType = ptInput
      end>
    object sqlCena_dnevniDATUM: TDateTimeField
      FieldName = 'DATUM'
      Origin = 'DATUM'
      Required = True
    end
    object sqlCena_dnevniCENIK_AI: TFloatField
      FieldName = 'CENIK_AI'
      Origin = 'CENIK_AI'
    end
    object sqlCena_dnevniCENA_SIT: TFloatField
      FieldName = 'CENA_SIT'
      Origin = 'CENA_SIT'
    end
    object sqlCena_dnevniPAKET_DS: TFloatField
      FieldName = 'PAKET_DS'
      Origin = 'PAKET_DS'
    end
  end
  object sqlInsertPRIJ_REZERV_save_paket: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'INSERT INTO PREMESTITEV'
      
        '(PRIJAVA_ID, PREMESTITEV_ID, OBRAT_ID, VRSTA_PROSTORA, TIP_PROST' +
        'OR_ID,'
      
        ' PROSTOR_ID, STATUS, DAT_ZAC, DAT_KON, VRSTA_STORITVE, STORITEV_' +
        'ID, CENIK_AI, CENA_SIT, CENA_VLT, PAKET_DS,'
      
        ' JEZIKOVNA_SKUPINA, VALUTA_ID, POPUST_ID, POPUST_ODS, AG_POPUST_' +
        'ID, AG_POPUST_ODS,'
      ' PRIJAVLJEN, KOLICINA, IZPIS_DANE, NAC_OBR_STORITEV, POGODBA_ID,'
      ' OSEBA_ID, OBLIKA_STORITVE, OBROKI, RECEPTOR_ID,'
      ' KUHINJA_ID, KUHINJA_ID_K, KUHINJA_ID_V)'
      'SELECT   :P_Id as PRIJAVA_ID,'
      '         rownum + :Pr_Id PREMESTITEV_ID,'
      '         CENIK.OBRAT_ID,'
      '         :VP_Id as VRSTA_PROSTORA,'
      '         :TP_Id as TIP_PROSTOR_ID,'
      '         :Prostor_Id as PROSTOR_ID,'
      '         case when DATUM.DATUM < :DatObr then '#39'N'#39
      '              when DATUM.DATUM > :DatObr then '#39'B'#39
      '              else '#39'A'#39' end STATUS,'
      '         DATUM.DATUM as DAT_ZAC,'
      '         DATUM.DATUM+1 as DAT_KON,'
      '         CENIK.VRSTA_STORITVE,'
      '         CENIK.STORITEV_ID,'
      '         coalesce(CD.CENIK_AI,CENIK.CENIK_AI) as CENIK_AI,'
      
        '         coalesce(RSD.CENA, case when coalesce(RS.FIKSNA_CENA,'#39'N' +
        #39')='#39'D'#39
      '                                 then RS.CENA'
      '                                 else (coalesce(CD.CENA_IZHODNA,'
      
        '                                              case when (mod(to_' +
        'char(DATUM.DATUM, '#39'J'#39'), 7) + 1 in (5,6)) OR (PRAZ.DATUM is not n' +
        'ull)'
      
        '                                                   then case whe' +
        'n CENIK_VR.CENA2=0 then CENIK_VR.CENA else CENIK_VR.CENA2 end / ' +
        'coalesce(CS.KOLICINA,1)'
      
        '                                                   else CENIK_VR' +
        '.CENA / coalesce(CS.KOLICINA,1)'
      '                                                   end)'
      
        '                                       - (coalesce(DS.CENA,0) / ' +
        'coalesce(CS.KOLICINA,1))'
      
        '                                       + case when remainder((DA' +
        'TUM.DATUM-:DatOd), coalesce(CS.KOLICINA,1))=0 then coalesce(DS.C' +
        'ENA,0) else 0 end'
      '                                       )'
      
        '                                       * ((100-RS.AG_POPUST_ODS)' +
        ' / 100)'
      '                                 end)'
      '          * ((100-:Pop_ods) / 100) as CENA_SIT,'
      '         0 as CENA_VLT,'
      
        '         case when remainder((DATUM.DATUM-:DatOd), coalesce(CS.K' +
        'OLICINA,1))=0 then coalesce(DS.CENA,0) else 0 end'
      
        '         * ((100-RS.AG_POPUST_ODS) / 100) * ((100-:Pop_ods) / 10' +
        '0) as PAKET_DS,'
      '         :JS_Id as JEZIKOVNA_SKUPINA,'
      '         CENIK_VR.VALUTA_ID,'
      '         :Pop_Id as POPUST_ID,'
      '         :Pop_ods as POPUST_ODS,'
      '         :PopAg_Id as AG_POPUST_ID,'
      '         :PopAg_ods as AG_POPUST_ODS,'
      '         :Prijavlen as PRIJAVLJEN,'
      '         :Kol as KOLICINA,'
      '         :Izpis as IZPIS_DANE,'
      '         :Nac_obr as NAC_OBR_STORITEV,'
      '         CENIK.POGODBA_ID,'
      '         :SM_Id as OSEBA_ID,'
      '         :Oblika as OBLIKA_STORITVE,'
      '         :Obroki as OBROKI,'
      '         :Oseba_Id as RECEPTOR_ID,'
      '         RSD.KUHINJA_ID,'
      '         RSD.KUHINJA_ID_K,'
      '         RSD.KUHINJA_ID_V'
      'from DATUM'
      
        '     left outer join REZERV_STORITVE_DNEVNI RSD on RSD.DATUM = D' +
        'ATUM.DATUM'
      
        '                                               and RSD.POGODBA_I' +
        'D=:PogId'
      
        '                                               and RSD.OBRAT_ID=' +
        ':ObrId'
      
        '                                               and RSD.VRSTA_STO' +
        'RITVE=:VS'
      
        '                                               and RSD.REZERVACI' +
        'JA_ID = :RezId'
      
        '                                               and RSD.DOLOCILO_' +
        'ID = :DolId'
      
        '                                               and RSD.ID_PROFIL' +
        ' = :ProfilId'
      
        '     left outer join REZERV_STORITVE RS on RS.REZERVACIJA_ID = :' +
        'RezId'
      '                                  and RS.DOLOCILO_ID = :DolId'
      '                                  and RS.VRSTA_STORITVE = :VS'
      '                                  and RS.STORITEV_ID = :Sid'
      
        '     inner join CENIK on DATUM.DATUM between CENIK.DAT_VELJ_OD a' +
        'nd CENIK.DAT_VELJ_DO'
      
        '                     and CENIK.POGODBA_ID = coalesce(RSD.POGODBA' +
        '_ID,RS.POGODBA_ID)'
      
        '                     and CENIK.OBRAT_ID = coalesce(RSD.OBRAT_ID,' +
        'RS.OBRAT_ID)'
      
        '                     and CENIK.VRSTA_STORITVE = coalesce(RSD.VRS' +
        'TA_STORITVE,RS.VRSTA_STORITVE)'
      
        '                     and CENIK.STORITEV_ID = coalesce(RSD.STORIT' +
        'EV_ID,RS.STORITEV_ID)'
      
        '     inner join CENIK_VR on CENIK_VR.SES_CENIK_AI = CENIK.CENIK_' +
        'AI'
      
        '                        and CENIK_VR.VALUTA_ID = coalesce(RSD.VA' +
        'LUTA_ID,RS.VALUTA_ID)'
      
        '     left outer join CENIK_SEST CS on CS.CENIK_AI = CENIK.CENIK_' +
        'AI'
      '                                  and CS.VRSTA_STORITVE = 1'
      
        '     left outer join (select CSD.CENIK_AI, sum(CSD.KOLICINA*CSV.' +
        'CENA) CENA'
      '                        from CENIK_SEST CSD'
      
        '                             inner join CENIK_SESTAV_VR CSV on C' +
        'SV.SES_CENIK_AI = CSD.SES_CENIK_AI'
      '                       where CSD.VRSTA_STORITVE>=5'
      
        '                      group by CSD.CENIK_AI) DS on DS.CENIK_AI =' +
        ' CENIK.CENIK_AI'
      
        '     left outer join CENIK_DNEVNI CD on CD.CENIK_ID = CENIK.CENI' +
        'K_ID'
      
        '                                    and CD.VRSTA_STORITVE = CENI' +
        'K.VRSTA_STORITVE'
      
        '                                    and CD.STORITEV_ID = CENIK.S' +
        'TORITEV_ID'
      
        '                                    and CD.VALUTA_ID = CENIK_VR.' +
        'VALUTA_ID'
      '                                    and CD.DATUM = DATUM.DATUM'
      
        '                                    and (TIP_PROSTOR_ID=:TP_Id o' +
        'r TIP_PROSTOR_ID=0)'
      '     left outer join PRAZNIKI PRAZ on PRAZ.DATUM = DATUM.DATUM'
      
        '                                  and (PRAZ.OBRAT_ID = CENIK.OBR' +
        'AT_ID OR PRAZ.OBRAT_ID is null)'
      'where DATUM.DATUM between :DatOd and :DatDo')
    Left = 832
    Top = 362
    ParamData = <
      item
        Name = 'P_ID'
        ParamType = ptInput
      end
      item
        Name = 'PR_ID'
        ParamType = ptInput
      end
      item
        Name = 'VP_ID'
        ParamType = ptInput
      end
      item
        Name = 'TP_ID'
        ParamType = ptInput
      end
      item
        Name = 'PROSTOR_ID'
        ParamType = ptInput
      end
      item
        Name = 'DATOBR'
        ParamType = ptInput
      end
      item
        Name = 'DATOD'
        ParamType = ptInput
      end
      item
        Name = 'POP_ODS'
        ParamType = ptInput
      end
      item
        Name = 'JS_ID'
        ParamType = ptInput
      end
      item
        Name = 'POP_ID'
        ParamType = ptInput
      end
      item
        Name = 'POPAG_ID'
        ParamType = ptInput
      end
      item
        Name = 'POPAG_ODS'
        ParamType = ptInput
      end
      item
        Name = 'PRIJAVLEN'
        ParamType = ptInput
      end
      item
        Name = 'KOL'
        ParamType = ptInput
      end
      item
        Name = 'IZPIS'
        ParamType = ptInput
      end
      item
        Name = 'NAC_OBR'
        ParamType = ptInput
      end
      item
        Name = 'SM_ID'
        ParamType = ptInput
      end
      item
        Name = 'OBLIKA'
        ParamType = ptInput
      end
      item
        Name = 'OBROKI'
        ParamType = ptInput
      end
      item
        Name = 'OSEBA_ID'
        ParamType = ptInput
      end
      item
        Name = 'POGID'
        ParamType = ptInput
      end
      item
        Name = 'OBRID'
        ParamType = ptInput
      end
      item
        Name = 'VS'
        ParamType = ptInput
      end
      item
        Name = 'REZID'
        ParamType = ptInput
      end
      item
        Name = 'DOLID'
        ParamType = ptInput
      end
      item
        Name = 'PROFILID'
        ParamType = ptInput
      end
      item
        Name = 'SID'
        ParamType = ptInput
      end
      item
        Name = 'DATDO'
        ParamType = ptInput
      end>
  end
  object sqlCena_dnevni_save_paket: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select   DATUM.DATUM,'
      '         coalesce(CD.CENIK_AI,CENIK.CENIK_AI) as CENIK_AI,'
      
        '         (coalesce(CD.CENA_IZHODNA,case when (mod(to_char(DATUM.' +
        'DATUM, '#39'J'#39'), 7) + 1 in (5,6)) OR (PRAZ.DATUM is not null)'
      
        '                                       then case when CENIK_VR.C' +
        'ENA2=0 then CENIK_VR.CENA else CENIK_VR.CENA2 end / coalesce(CS.' +
        'KOLICINA,1)'
      
        '                                       else CENIK_VR.CENA / coal' +
        'esce(CS.KOLICINA,1)'
      '                                       end)'
      '         - (coalesce(DS.CENA,0) / coalesce(CS.KOLICINA,1))'
      
        '         + case when remainder((DATUM.DATUM-:DatPak), coalesce(C' +
        'S.KOLICINA,1))=0 then coalesce(DS.CENA,0) else 0 end'
      '         ) as CENA_SIT,'
      
        '         case when remainder((DATUM.DATUM-:DatPak), coalesce(CS.' +
        'KOLICINA,1))=0 then coalesce(DS.CENA,0) else 0 end PAKET_DS'
      'from DATUM'
      
        '     inner join CENIK on DATUM.DATUM between CENIK.DAT_VELJ_OD a' +
        'nd CENIK.DAT_VELJ_DO'
      '                     and CENIK.POGODBA_ID=:PogId'
      '                     and CENIK.OBRAT_ID=:ObrId'
      '                     and CENIK.VRSTA_STORITVE=:VS'
      '                     and CENIK.STORITEV_ID=:Sid'
      
        '     inner join CENIK_VR on CENIK_VR.SES_CENIK_AI = CENIK.CENIK_' +
        'AI'
      '                        and CENIK_VR.VALUTA_ID=:ValId'
      
        '     left outer join CENIK_SEST CS on CS.CENIK_AI = CENIK.CENIK_' +
        'AI'
      '                                  and CS.VRSTA_STORITVE = 1'
      
        '     left outer join (select CSD.CENIK_AI, sum(CSD.KOLICINA*CSV.' +
        'CENA) CENA'
      '                        from CENIK_SEST CSD'
      
        '                             inner join CENIK_SESTAV_VR CSV on C' +
        'SV.SES_CENIK_AI = CSD.SES_CENIK_AI'
      '                       where CSD.VRSTA_STORITVE>=5'
      
        '                      group by CSD.CENIK_AI) DS on DS.CENIK_AI =' +
        ' CENIK.CENIK_AI'
      
        '     left outer join CENIK_DNEVNI CD on CD.CENIK_ID = CENIK.CENI' +
        'K_ID'
      
        '                                    and CD.VRSTA_STORITVE = CENI' +
        'K.VRSTA_STORITVE'
      
        '                                    and CD.STORITEV_ID = CENIK.S' +
        'TORITEV_ID'
      
        '                                    and CD.VALUTA_ID = CENIK_VR.' +
        'VALUTA_ID'
      '                                    and CD.DATUM = DATUM.DATUM'
      
        '                                    and (TIP_PROSTOR_ID=:TP_Id o' +
        'r TIP_PROSTOR_ID=0)'
      '     left outer join PRAZNIKI PRAZ on PRAZ.DATUM = DATUM.DATUM'
      
        '                                  and (PRAZ.OBRAT_ID = CENIK.OBR' +
        'AT_ID OR PRAZ.OBRAT_ID is null)'
      'where DATUM.DATUM = :Datum')
    Left = 616
    Top = 271
    ParamData = <
      item
        Name = 'DATPAK'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'POGID'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'OBRID'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'VS'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'SID'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'VALID'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'TP_ID'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DATUM'
        DataType = ftDate
        ParamType = ptInput
      end>
  end
  object sqlRazbijPrijDnevi: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'INSERT INTO PREMESTITEV'
      
        '(PRIJAVA_ID, PREMESTITEV_ID, OBRAT_ID, VRSTA_PROSTORA, TIP_PROST' +
        'OR_ID,'
      
        ' PROSTOR_ID, STATUS, DAT_ZAC, DAT_KON, VRSTA_STORITVE, STORITEV_' +
        'ID, CENIK_AI, CENA_SIT, CENA_VLT, PAKET_DS,'
      
        ' JEZIKOVNA_SKUPINA, VALUTA_ID, POPUST_ID, POPUST_ODS, AG_POPUST_' +
        'ID, AG_POPUST_ODS,'
      
        ' DAT_PLACILO, PRIJAVLJEN, KOLICINA, IZPIS_DANE, NAC_OBR_STORITEV' +
        ', RACUN_ID_PLACILO, RACUN_ZAP_PLACILO,'
      
        ' POGODBA_ID, OSEBA_ID, OBLIKA_STORITVE, OBROKI, RECEPTOR_ID, WLA' +
        'N_ID,'
      ' KUHINJA_ID, KUHINJA_ID_K, KUHINJA_ID_V)'
      'SELECT PR.PRIJAVA_ID,'
      '       rownum + :Zap_Id PREMESTITEV_ID,'
      '       PR.OBRAT_ID,'
      '       PR.VRSTA_PROSTORA,'
      '       PR.TIP_PROSTOR_ID,'
      '       PR.PROSTOR_ID,'
      '       case when DATUM.DATUM < :DatObr then '#39'N'#39
      '            when DATUM.DATUM > :DatObr then '#39'B'#39
      '            else '#39'A'#39' end STATUS,'
      '       DATUM.DATUM DAT_ZAC,'
      '       DATUM.DATUM+1 DAT_KON,'
      '       PR.VRSTA_STORITVE,'
      '       PR.STORITEV_ID,'
      '       PR.CENIK_AI,'
      '       PR.CENA_SIT,'
      '       PR.CENA_VLT,'
      '       PR.PAKET_DS,'
      '       PR.JEZIKOVNA_SKUPINA,'
      '       PR.VALUTA_ID,'
      '       PR.POPUST_ID,'
      '       PR.POPUST_ODS,'
      '       PR.AG_POPUST_ID,'
      '       PR.AG_POPUST_ODS,'
      '       PR.DAT_PLACILO,'
      '       PR.PRIJAVLJEN,'
      '       PR.KOLICINA,'
      '       PR.IZPIS_DANE,'
      '       PR.NAC_OBR_STORITEV,'
      '       PR.RACUN_ID_PLACILO,'
      '       PR.RACUN_ZAP_PLACILO,'
      '       PR.POGODBA_ID,'
      '       PR.OSEBA_ID,'
      '       PR.OBLIKA_STORITVE,'
      '       PR.OBROKI,'
      '       PR.RECEPTOR_ID,'
      '       PR.WLAN_ID,'
      '       PR.KUHINJA_ID,'
      '       PR.KUHINJA_ID_K,'
      '       PR.KUHINJA_ID_V'
      '  from PREMESTITEV PR'
      
        '       inner join DATUM on DATUM.DATUM between trunc(PR.DAT_ZAC)' +
        ' and PR.DAT_KON-1'
      'where PR.PRIJAVA_ID = :P_id'
      '  and PR.STATUS = '#39'A'#39
      '  and PR.VRSTA_STORITVE in (3,4)'
      '  and PR.DAT_KON - trunc(DAT_ZAC) > 1')
    Left = 64
    Top = 562
    ParamData = <
      item
        Name = 'ZAP_ID'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DATOBR'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'P_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
  end
  object sqlObroki_SM: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'select'
      '  coalesce(OBROKI.OBROKI,'#39'000'#39') as OBROKI,'
      '  SK_Z.STR_MESTO_ID as KUHINJA_ID,'
      '  SK_K.STR_MESTO_ID as KUHINJA_ID_K,'
      '  SK_V.STR_MESTO_ID as KUHINJA_ID_V'
      'from CENIK'
      '     left outer join ('
      '          select C.CENIK_AI, MIN(CS.STORITEV_ID) OBROK_ID,'
      
        '                             MAX(CASE STORITEV.TIP_OBROK WHEN '#39'Z' +
        #39' THEN CS.STORITEV_ID END) Z_ID,'
      
        '                             MAX(CASE STORITEV.TIP_OBROK WHEN '#39'K' +
        #39' THEN CS.STORITEV_ID END) K_ID,'
      
        '                             MAX(CASE STORITEV.TIP_OBROK WHEN '#39'V' +
        #39' THEN CS.STORITEV_ID END) V_ID,'
      
        '                             cast(SUM(CASE STORITEV.TIP_OBROK WH' +
        'EN '#39'Z'#39' THEN 1 ELSE 0 END) as varchar(1)) ||'
      
        '                             cast(SUM(CASE STORITEV.TIP_OBROK WH' +
        'EN '#39'K'#39' THEN 1 ELSE 0 END) as varchar(1)) ||'
      
        '                             cast(SUM(CASE STORITEV.TIP_OBROK WH' +
        'EN '#39'V'#39' THEN 1 ELSE 0 END) as varchar(1)) AS OBROKI'
      '                      from CENIK C'
      
        '                           inner join CENIK_SEST CS on CS.CENIK_' +
        'AI = C.CENIK_AI'
      
        '                                                   and CS.VRSTA_' +
        'STORITVE = 2'
      
        '                           inner join STORITEV on STORITEV.STORI' +
        'TEV_ID = CS.STORITEV_ID'
      
        '                                              and STORITEV.VRSTA' +
        '_STORITVE = CS.VRSTA_STORITVE'
      '                      group by C.CENIK_AI'
      
        '                     ) OBROKI on OBROKI.CENIK_AI = CENIK.CENIK_A' +
        'I'
      
        '     left outer join STORITEV S_Z on S_Z.STORITEV_ID = coalesce(' +
        'OBROKI.Z_ID,OBROKI.OBROK_ID)'
      '                                 and S_Z.VRSTA_STORITVE = 2'
      
        '     left outer join STORITEV_KRITERIJ SK_Z on SK_Z.KRITERIJ_ID ' +
        '= S_Z.KRITERIJ_ID_1'
      
        '                                           and SK_Z.SKUPINA_ID =' +
        ' 1'
      
        '                                         and (coalesce(SK_Z.OBRA' +
        'T_ID,0)=0 OR SK_Z.OBRAT_ID=CENIK.OBRAT_ID)'
      
        '     left outer join STORITEV S_K on S_K.STORITEV_ID = coalesce(' +
        'OBROKI.K_ID,OBROKI.OBROK_ID)'
      '                                 and S_K.VRSTA_STORITVE = 2'
      
        '     left outer join STORITEV_KRITERIJ SK_K on SK_K.KRITERIJ_ID ' +
        '= S_K.KRITERIJ_ID_1'
      
        '                                           and SK_K.SKUPINA_ID =' +
        ' 1'
      
        '                                           and (coalesce(SK_K.OB' +
        'RAT_ID,0)=0 OR SK_K.OBRAT_ID=CENIK.OBRAT_ID)'
      
        '     left outer join STORITEV S_V on S_V.STORITEV_ID = coalesce(' +
        'OBROKI.V_ID,OBROKI.OBROK_ID)'
      '                                 and S_V.VRSTA_STORITVE = 2'
      
        '     left outer join STORITEV_KRITERIJ SK_V on SK_V.KRITERIJ_ID ' +
        '= S_V.KRITERIJ_ID_1'
      
        '                                           and SK_V.SKUPINA_ID =' +
        ' 1'
      
        '                                           and (coalesce(SK_V.OB' +
        'RAT_ID,0)=0 OR SK_V.OBRAT_ID=CENIK.OBRAT_ID)'
      'where CENIK.CENIK_AI = :Cenik_ai')
    Left = 410
    Top = 72
    ParamData = <
      item
        Name = 'CENIK_AI'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object sqlObroki_SMOBROKI: TStringField
      FieldName = 'OBROKI'
      Origin = 'OBROKI'
      Size = 120
    end
    object sqlObroki_SMKUHINJA_ID: TFloatField
      FieldName = 'KUHINJA_ID'
      Origin = 'KUHINJA_ID'
    end
    object sqlObroki_SMKUHINJA_ID_K: TFloatField
      FieldName = 'KUHINJA_ID_K'
      Origin = 'KUHINJA_ID_K'
    end
    object sqlObroki_SMKUHINJA_ID_V: TFloatField
      FieldName = 'KUHINJA_ID_V'
      Origin = 'KUHINJA_ID_V'
    end
  end
  object sqlCena_dnevni_OldDS: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select   DATUM.DATUM,'
      '         coalesce(CD.CENIK_AI,CENIK.CENIK_AI) as CENIK_AI,'
      
        '         (coalesce(CD.CENA_IZHODNA,case when (mod(to_char(DATUM.' +
        'DATUM, '#39'J'#39'), 7) + 1 in (5,6)) OR (PRAZ.DATUM is not null)'
      
        '                                       then case when CENIK_VR.C' +
        'ENA2=0 then CENIK_VR.CENA else CENIK_VR.CENA2 end / coalesce(CS.' +
        'KOLICINA,1)'
      
        '                                       else CENIK_VR.CENA / coal' +
        'esce(CS.KOLICINA,1)'
      '                                       end)'
      '         - (coalesce(DS.CENA,0) / coalesce(CS.KOLICINA,1))'
      
        '--         + case when mod((DATUM.DATUM-:DatPak) + case when (DA' +
        'TUM.DATUM-:DatPak) < CS.KOLICINA then 0 else 1 end, coalesce(CS.' +
        'KOLICINA,1))=0 AND'
      
        '--                     case when ((DATUM.DATUM-:DatPak) < CS.KOL' +
        'ICINA) OR (coalesce(DS.PER_STAY,0)=0) then 1 else 0 end = 1'
      '--                then coalesce(DS.CENA,0) else 0 end'
      '         ) as CENA_SIT,'
      
        '         case when mod((DATUM.DATUM-:DatPak) + case when (DATUM.' +
        'DATUM-:DatPak) < CS.KOLICINA then 0 else 1 end, coalesce(CS.KOLI' +
        'CINA,1))=0 AND'
      
        '                   case when ((DATUM.DATUM-:DatPak) < CS.KOLICIN' +
        'A) OR (coalesce(DS.PER_STAY,0)=0) then 1 else 0 end = 1'
      '              then coalesce(DS.CENA,0) else 0 end as PAKET_DS'
      'from DATUM'
      
        '     inner join CENIK on DATUM.DATUM between CENIK.DAT_VELJ_OD a' +
        'nd CENIK.DAT_VELJ_DO'
      '                     and CENIK.POGODBA_ID=:PogId'
      '                     and CENIK.OBRAT_ID=:ObrId'
      '                     and CENIK.VRSTA_STORITVE=:VS'
      '                     and CENIK.STORITEV_ID=:Sid'
      
        '     inner join CENIK_VR on CENIK_VR.SES_CENIK_AI = CENIK.CENIK_' +
        'AI'
      '                        and CENIK_VR.VALUTA_ID=:ValId'
      
        '     left outer join CENIK_SEST CS on CS.CENIK_AI = CENIK.CENIK_' +
        'AI'
      '                                  and CS.VRSTA_STORITVE = 1'
      
        '     left outer join (select CSD.CENIK_AI, max(PER_STAY) PER_STA' +
        'Y, sum(CSD.KOLICINA*CSV.CENA) CENA'
      '                        from CENIK_SEST CSD'
      
        '                             inner join CENIK_SESTAV_VR CSV on C' +
        'SV.SES_CENIK_AI = CSD.SES_CENIK_AI'
      '                       where CSD.VRSTA_STORITVE>=5'
      
        '                      group by CSD.CENIK_AI) DS on DS.CENIK_AI =' +
        ' CENIK.CENIK_AI'
      
        '     left outer join CENIK_DNEVNI CD on CD.CENIK_ID = CENIK.CENI' +
        'K_ID'
      
        '                                    and CD.VRSTA_STORITVE = CENI' +
        'K.VRSTA_STORITVE'
      
        '                                    and CD.STORITEV_ID = CENIK.S' +
        'TORITEV_ID'
      
        '                                    and CD.VALUTA_ID = CENIK_VR.' +
        'VALUTA_ID'
      '                                    and CD.DATUM = DATUM.DATUM'
      
        '                                    and (TIP_PROSTOR_ID=:TP_Id o' +
        'r TIP_PROSTOR_ID=0)'
      '     left outer join PRAZNIKI PRAZ on PRAZ.DATUM = DATUM.DATUM'
      
        '                                  and coalesce(PRAZ.OBRACUN_ODBI' +
        'TKA,0) = 1'
      
        '                                  and (PRAZ.OBRAT_ID = CENIK.OBR' +
        'AT_ID OR PRAZ.OBRAT_ID is null)'
      'where DATUM.DATUM = :Datum')
    Left = 528
    Top = 255
    ParamData = <
      item
        Name = 'DATPAK'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'POGID'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'OBRID'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'VS'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'SID'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'VALID'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'TP_ID'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DATUM'
        DataType = ftDate
        ParamType = ptInput
      end>
  end
  object sqlInsertPRIJ_REZERV_OldDS: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'INSERT INTO PREMESTITEV'
      
        '(PRIJAVA_ID, PREMESTITEV_ID, OBRAT_ID, VRSTA_PROSTORA, TIP_PROST' +
        'OR_ID,'
      
        ' PROSTOR_ID, STATUS, DAT_ZAC, DAT_KON, VRSTA_STORITVE, STORITEV_' +
        'ID, CENIK_AI, CENA_SIT, CENA_VLT, PAKET_DS,'
      
        ' JEZIKOVNA_SKUPINA, VALUTA_ID, POPUST_ID, POPUST_ODS, AG_POPUST_' +
        'ID, AG_POPUST_ODS,'
      ' PRIJAVLJEN, KOLICINA, IZPIS_DANE, NAC_OBR_STORITEV, POGODBA_ID,'
      ' OSEBA_ID, OBLIKA_STORITVE, OBROKI, RECEPTOR_ID,'
      ' KUHINJA_ID, KUHINJA_ID_K, KUHINJA_ID_V)'
      'SELECT   :P_Id as PRIJAVA_ID,'
      '         rownum + :Pr_Id PREMESTITEV_ID,'
      '         :ObrId,'
      '         :VP_Id as VRSTA_PROSTORA,'
      '         :TP_Id as TIP_PROSTOR_ID,'
      '         :Prostor_Id as PROSTOR_ID,'
      '         case when DATUM.DATUM < :DatObr then '#39'N'#39
      '              when DATUM.DATUM > :DatObr then '#39'B'#39
      '              else '#39'A'#39' end STATUS,'
      '         DATUM.DATUM as DAT_ZAC,'
      '         DATUM.DATUM+1 as DAT_KON,'
      '         CENIK.VRSTA_STORITVE,'
      '         CENIK.STORITEV_ID,'
      '         coalesce(CD.CENIK_AI,CENIK.CENIK_AI) as CENIK_AI,'
      '         case when :Fiks_cena<>0 then :Fiks_cena else'
      
        '         coalesce(RSD.CENA, case when coalesce(RS.FIKSNA_CENA,'#39'N' +
        #39')='#39'D'#39' and RS.CENA is not null'
      
        '                                 then RS.CENA / coalesce(CS.KOLI' +
        'CINA,1)'
      '                                 else (coalesce(CD.CENA_IZHODNA,'
      
        '                                              case when (mod(to_' +
        'char(DATUM.DATUM, '#39'J'#39'), 7) + 1 in (5,6)) OR (PRAZ.DATUM is not n' +
        'ull)'
      
        '                                                   then case whe' +
        'n CENIK_VR.CENA2=0 then CENIK_VR.CENA else CENIK_VR.CENA2 end / ' +
        'coalesce(CS.KOLICINA,1)'
      
        '                                                   else CENIK_VR' +
        '.CENA / coalesce(CS.KOLICINA,1)'
      '                                                   end)'
      
        '                                       - (coalesce(DS.CENA,0) / ' +
        'coalesce(CS.KOLICINA,1))'
      
        '                                       + case when mod((DATUM.DA' +
        'TUM-:DatOd) + case when (DATUM.DATUM-:DatOd) < CS.KOLICINA then ' +
        '0 else 1 end, coalesce(CS.KOLICINA,1))=0 AND'
      
        '                                                   case when ((D' +
        'ATUM.DATUM-:DatOd) < CS.KOLICINA) OR (coalesce(DS.PER_STAY,0)=0)' +
        ' then 1 else 0 end = 1'
      
        '                                              then coalesce(DS.C' +
        'ENA,0) else 0 end'
      '                                       )'
      
        '                                       * ((100-coalesce(RSD.AG_P' +
        'OPUST_ODS,RS.AG_POPUST_ODS,0)) / 100)'
      '                                 end)'
      '          * ((100-:Pop_ods) / 100)'
      
        '          - (case when mod((DATUM.DATUM-:DatOd) + case when (DAT' +
        'UM.DATUM-:DatOd) < CS.KOLICINA then 0 else 1 end, coalesce(CS.KO' +
        'LICINA,1))=0 AND'
      
        '                       case when ((DATUM.DATUM-:DatOd) < CS.KOLI' +
        'CINA) OR (coalesce(DS.PER_STAY,0)=0) then 1 else 0 end = 1'
      '                  then coalesce(DS.CENA,0) else 0 end'
      
        '             * ((100-case when coalesce(RS.FIKSNA_CENA,'#39'N'#39')='#39'D'#39' ' +
        'then 0 else coalesce(RSD.AG_POPUST_ODS,RS.AG_POPUST_ODS,0) end) ' +
        '/ 100) * ((100-:Pop_ods) / 100))'
      '         end as CENA_SIT,'
      '         0.0 as CENA_VLT,'
      
        '         case when mod((DATUM.DATUM-:DatOd) + case when (DATUM.D' +
        'ATUM-:DatOd) < CS.KOLICINA then 0 else 1 end, coalesce(CS.KOLICI' +
        'NA,1))=0 AND'
      
        '                   case when ((DATUM.DATUM-:DatOd) < CS.KOLICINA' +
        ') OR (coalesce(DS.PER_STAY,0)=0) then 1 else 0 end = 1'
      '              then coalesce(DS.CENA,0) else 0 end'
      
        '         * ((100-coalesce(RSD.AG_POPUST_ODS,RS.AG_POPUST_ODS,0))' +
        ' / 100) * ((100-:Pop_ods) / 100) as PAKET_DS,'
      '         :JS_Id as JEZIKOVNA_SKUPINA,'
      '         CENIK_VR.VALUTA_ID,'
      '         :Pop_Id as POPUST_ID,'
      '         :Pop_ods as POPUST_ODS,'
      '         :PopAg_Id as AG_POPUST_ID,'
      
        '         coalesce(RSD.AG_POPUST_ODS,RS.AG_POPUST_ODS,:PopAg_ods)' +
        ' as AG_POPUST_ODS,'
      '         :Prijavlen as PRIJAVLJEN,'
      '         :Kol as KOLICINA,'
      '         :Izpis as IZPIS_DANE,'
      '         :Nac_obr as NAC_OBR_STORITEV,'
      '         CENIK.POGODBA_ID,'
      '         :SM_Id as OSEBA_ID,'
      '         :Oblika as OBLIKA_STORITVE,'
      '         coalesce(RSD.OBROKI,:Obroki) as OBROKI,'
      '         :Oseba_Id as RECEPTOR_ID,'
      '         RSD.KUHINJA_ID,'
      '         RSD.KUHINJA_ID_K,'
      '         RSD.KUHINJA_ID_V'
      'from DATUM'
      
        '     left outer join REZERV_STORITVE_DNEVNI RSD on RSD.DATUM = D' +
        'ATUM.DATUM'
      
        '                                          --     and RSD.POGODBA' +
        '_ID=:PogId'
      
        '                                               and RSD.VRSTA_STO' +
        'RITVE=:VS'
      
        '                                               and RSD.REZERVACI' +
        'JA_ID = :RezId'
      
        '                                               and RSD.DOLOCILO_' +
        'ID = :DolId'
      
        '                                               and RSD.ID_PROFIL' +
        ' = :ProfilId'
      
        '     left outer join REZERV_STORITVE RS on RS.REZERVACIJA_ID = :' +
        'RezId'
      '                                  and RS.DOLOCILO_ID = :DolId'
      '                                  and RS.VRSTA_STORITVE = :VS'
      '                                  and RS.STORITEV_ID = :Sid'
      
        '     inner join CENIK on DATUM.DATUM between CENIK.DAT_VELJ_OD a' +
        'nd CENIK.DAT_VELJ_DO'
      
        '                     and CENIK.POGODBA_ID = coalesce(RSD.POGODBA' +
        '_ID,RS.POGODBA_ID,:PogId)'
      
        '                     and CENIK.OBRAT_ID = coalesce(RSD.OBRAT_ID,' +
        'RS.OBRAT_ID,:ObrId)'
      
        '                     and CENIK.VRSTA_STORITVE = coalesce(RSD.VRS' +
        'TA_STORITVE,RS.VRSTA_STORITVE,:VS)'
      
        '                     and CENIK.STORITEV_ID = coalesce(RSD.STORIT' +
        'EV_ID,RS.STORITEV_ID,:Sid)'
      
        '     inner join CENIK_VR on CENIK_VR.SES_CENIK_AI = CENIK.CENIK_' +
        'AI'
      
        '                        and CENIK_VR.VALUTA_ID = coalesce(RSD.VA' +
        'LUTA_ID,RS.VALUTA_ID,:ValId)'
      
        '     left outer join CENIK_SEST CS on CS.CENIK_AI = CENIK.CENIK_' +
        'AI'
      '                                  and CS.VRSTA_STORITVE = 1'
      
        '     left outer join (select CSD.CENIK_AI, max(PER_STAY) PER_STA' +
        'Y, sum(CSD.KOLICINA*CSV.CENA) CENA'
      '                        from CENIK_SEST CSD'
      
        '                             inner join CENIK_SESTAV_VR CSV on C' +
        'SV.SES_CENIK_AI = CSD.SES_CENIK_AI'
      '                       where CSD.VRSTA_STORITVE>=5'
      
        '                      group by CSD.CENIK_AI) DS on DS.CENIK_AI =' +
        ' CENIK.CENIK_AI'
      
        '     left outer join CENIK_DNEVNI CD on CD.CENIK_ID = CENIK.CENI' +
        'K_ID'
      
        '                                    and CD.VRSTA_STORITVE = CENI' +
        'K.VRSTA_STORITVE'
      
        '                                    and CD.STORITEV_ID = CENIK.S' +
        'TORITEV_ID'
      
        '                                    and CD.VALUTA_ID = CENIK_VR.' +
        'VALUTA_ID'
      '                                    and CD.DATUM = DATUM.DATUM'
      
        '                                    and (TIP_PROSTOR_ID=:TP_Id o' +
        'r TIP_PROSTOR_ID=0)'
      '     left outer join PRAZNIKI PRAZ on PRAZ.DATUM = DATUM.DATUM'
      
        '                                  and coalesce(PRAZ.OBRACUN_ODBI' +
        'TKA,0) = 1'
      
        '                                  and (PRAZ.OBRAT_ID = CENIK.OBR' +
        'AT_ID OR PRAZ.OBRAT_ID is null)'
      'where DATUM.DATUM between :DatOd and :DatDo')
    Left = 616
    Top = 370
    ParamData = <
      item
        Name = 'P_ID'
        ParamType = ptInput
      end
      item
        Name = 'PR_ID'
        ParamType = ptInput
      end
      item
        Name = 'OBRID'
        ParamType = ptInput
      end
      item
        Name = 'VP_ID'
        ParamType = ptInput
      end
      item
        Name = 'TP_ID'
        ParamType = ptInput
      end
      item
        Name = 'PROSTOR_ID'
        ParamType = ptInput
      end
      item
        Name = 'DATOBR'
        ParamType = ptInput
      end
      item
        Name = 'FIKS_CENA'
        ParamType = ptInput
      end
      item
        Name = 'DATOD'
        ParamType = ptInput
      end
      item
        Name = 'POP_ODS'
        ParamType = ptInput
      end
      item
        Name = 'JS_ID'
        ParamType = ptInput
      end
      item
        Name = 'POP_ID'
        ParamType = ptInput
      end
      item
        Name = 'POPAG_ID'
        ParamType = ptInput
      end
      item
        Name = 'POPAG_ODS'
        ParamType = ptInput
      end
      item
        Name = 'PRIJAVLEN'
        ParamType = ptInput
      end
      item
        Name = 'KOL'
        ParamType = ptInput
      end
      item
        Name = 'IZPIS'
        ParamType = ptInput
      end
      item
        Name = 'NAC_OBR'
        ParamType = ptInput
      end
      item
        Name = 'SM_ID'
        ParamType = ptInput
      end
      item
        Name = 'OBLIKA'
        ParamType = ptInput
      end
      item
        Name = 'OBROKI'
        ParamType = ptInput
      end
      item
        Name = 'OSEBA_ID'
        ParamType = ptInput
      end
      item
        Name = 'VS'
        ParamType = ptInput
      end
      item
        Name = 'REZID'
        ParamType = ptInput
      end
      item
        Name = 'DOLID'
        ParamType = ptInput
      end
      item
        Name = 'PROFILID'
        ParamType = ptInput
      end
      item
        Name = 'SID'
        ParamType = ptInput
      end
      item
        Name = 'POGID'
        ParamType = ptInput
      end
      item
        Name = 'VALID'
        ParamType = ptInput
      end
      item
        Name = 'DATDO'
        ParamType = ptInput
      end>
  end
  object sqlInsertPRIJ_Dnevni_OldDS: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'INSERT INTO PREMESTITEV'
      
        '(PRIJAVA_ID, PREMESTITEV_ID, OBRAT_ID, VRSTA_PROSTORA, TIP_PROST' +
        'OR_ID,'
      
        ' PROSTOR_ID, STATUS, DAT_ZAC, DAT_KON, VRSTA_STORITVE, STORITEV_' +
        'ID, CENIK_AI, CENA_SIT, CENA_VLT, PAKET_DS,'
      
        ' JEZIKOVNA_SKUPINA, VALUTA_ID, POPUST_ID, POPUST_ODS, AG_POPUST_' +
        'ID, AG_POPUST_ODS,'
      ' PRIJAVLJEN, KOLICINA, IZPIS_DANE, NAC_OBR_STORITEV, POGODBA_ID,'
      
        ' OSEBA_ID, OBLIKA_STORITVE, OBROKI, KUHINJA_ID, KUHINJA_ID_K, KU' +
        'HINJA_ID_V, RECEPTOR_ID )'
      'SELECT   :P_Id as PRIJAVA_ID,'
      '         rownum + :Pr_Id PREMESTITEV_ID,'
      '         CENIK.OBRAT_ID,'
      '         :VP_Id as VRSTA_PROSTORA,'
      '         :TP_Id as TIP_PROSTOR_ID,'
      '         :Prostor_Id as PROSTOR_ID,'
      '         case when DATUM.DATUM < :DatObr then '#39'N'#39
      '              when DATUM.DATUM > :DatObr then '#39'B'#39
      '              else '#39'A'#39' end STATUS,'
      '         DATUM.DATUM as DAT_ZAC,'
      '         DATUM.DATUM+1 as DAT_KON,'
      '         CENIK.VRSTA_STORITVE,'
      '         CENIK.STORITEV_ID,'
      '         coalesce(CD.CENIK_AI,CENIK.CENIK_AI) as CENIK_AI,'
      '         case when :Fiks_cena<>0 then :Fiks_cena else'
      
        '         (coalesce(CD.CENA_IZHODNA,case when (mod(to_char(DATUM.' +
        'DATUM, '#39'J'#39'), 7) + 1 in (5,6)) OR (PRAZ.DATUM is not null)'
      
        '                                       then case when CENIK_VR.C' +
        'ENA2=0 then CENIK_VR.CENA else CENIK_VR.CENA2 end / coalesce(CS.' +
        'KOLICINA,1)'
      
        '                                       else CENIK_VR.CENA / coal' +
        'esce(CS.KOLICINA,1)'
      '                                       end)'
      '         - (coalesce(DS.CENA,0) / coalesce(CS.KOLICINA,1))'
      
        '--         + case when mod((DATUM.DATUM-:DatOd) + case when (DAT' +
        'UM.DATUM-:DatOd) < CS.KOLICINA then 0 else 1 end, coalesce(CS.KO' +
        'LICINA,1))=0 AND'
      
        '--                     case when ((DATUM.DATUM-:DatOd) < CS.KOLI' +
        'CINA) OR (coalesce(DS.PER_STAY,0)=0) then 1 else 0 end = 1'
      '--                then coalesce(DS.CENA,0) else 0 end'
      '         )'
      '         * ((100-:PopAg_ods) / 100) * ((100-:Pop_ods) / 100)'
      '         end as CENA_SIT,'
      '         0 as CENA_VLT,'
      
        '         case when mod((DATUM.DATUM-:DatOd) + case when (DATUM.D' +
        'ATUM-:DatOd) < CS.KOLICINA then 0 else 1 end, coalesce(CS.KOLICI' +
        'NA,1))=0 AND'
      
        '                   case when ((DATUM.DATUM-:DatOd) < CS.KOLICINA' +
        ') OR (coalesce(DS.PER_STAY,0)=0) then 1 else 0 end = 1'
      '              then coalesce(DS.CENA,0) else 0 end'
      
        '         * ((100-:PopAg_ods) / 100) * ((100-:Pop_ods) / 100) as ' +
        'PAKET_DS,'
      '         :JS_Id as JEZIKOVNA_SKUPINA,'
      '         CENIK_VR.VALUTA_ID,'
      '         :Pop_Id as POPUST_ID,'
      '         :Pop_ods as POPUST_ODS,'
      '         :PopAg_Id as AG_POPUST_ID,'
      '         :PopAg_ods as AG_POPUST_ODS,'
      '         :Prijavlen as PRIJAVLJEN,'
      '         :Kol as KOLICINA,'
      '         :Izpis as IZPIS_DANE,'
      '         :Nac_obr as NAC_OBR_STORITEV,'
      '         CENIK.POGODBA_ID,'
      '         :SM_Id as OSEBA_ID,'
      '         :Oblika as OBLIKA_STORITVE,'
      '         :Obroki as OBROKI,'
      '         SK_Z.STR_MESTO_ID as KUHINJA_ID,'
      '         SK_K.STR_MESTO_ID as KUHINJA_ID_K,'
      '         SK_V.STR_MESTO_ID as KUHINJA_ID_V,'
      '         :Oseba_Id as RECEPTOR_ID'
      'from DATUM'
      
        '     inner join CENIK on DATUM.DATUM between CENIK.DAT_VELJ_OD a' +
        'nd CENIK.DAT_VELJ_DO'
      '                     and CENIK.POGODBA_ID=:PogId'
      '                     and CENIK.OBRAT_ID=:ObrId'
      '                     and CENIK.VRSTA_STORITVE=:VS'
      '                     and CENIK.STORITEV_ID=:Sid'
      
        '     inner join CENIK_VR on CENIK_VR.SES_CENIK_AI = CENIK.CENIK_' +
        'AI'
      '                        and CENIK_VR.VALUTA_ID=:ValId'
      
        '     left outer join CENIK_SEST CS on CS.CENIK_AI = CENIK.CENIK_' +
        'AI'
      '                                  and CS.VRSTA_STORITVE = 1'
      
        '     left outer join (select CSD.CENIK_AI, max(PER_STAY) PER_STA' +
        'Y, sum(CSD.KOLICINA*CSV.CENA) CENA'
      '                        from CENIK_SEST CSD'
      
        '                             inner join CENIK_SESTAV_VR CSV on C' +
        'SV.SES_CENIK_AI = CSD.SES_CENIK_AI'
      '                       where CSD.VRSTA_STORITVE>=5'
      
        '                      group by CSD.CENIK_AI) DS on DS.CENIK_AI =' +
        ' CENIK.CENIK_AI'
      
        '     left outer join CENIK_DNEVNI CD on CD.CENIK_ID = CENIK.CENI' +
        'K_ID'
      
        '                                    and CD.VRSTA_STORITVE = CENI' +
        'K.VRSTA_STORITVE'
      
        '                                    and CD.STORITEV_ID = CENIK.S' +
        'TORITEV_ID'
      
        '                                    and CD.VALUTA_ID = CENIK_VR.' +
        'VALUTA_ID'
      '                                    and CD.DATUM = DATUM.DATUM'
      
        '                                    and (TIP_PROSTOR_ID=:TP_Id o' +
        'r TIP_PROSTOR_ID=0)'
      '     left outer join PRAZNIKI PRAZ on PRAZ.DATUM = DATUM.DATUM'
      
        '                                  and coalesce(PRAZ.OBRACUN_ODBI' +
        'TKA,0) = 1'
      
        '                                  and (PRAZ.OBRAT_ID = CENIK.OBR' +
        'AT_ID OR PRAZ.OBRAT_ID is null)'
      
        '     left outer join (select C.CENIK_AI, MIN(CS.STORITEV_ID) OBR' +
        'OK_ID,'
      
        '                             MAX(CASE STORITEV.TIP_OBROK WHEN '#39'Z' +
        #39' THEN CS.STORITEV_ID END) Z_ID,'
      
        '                             MAX(CASE STORITEV.TIP_OBROK WHEN '#39'K' +
        #39' THEN CS.STORITEV_ID END) K_ID,'
      
        '                             MAX(CASE STORITEV.TIP_OBROK WHEN '#39'V' +
        #39' THEN CS.STORITEV_ID END) V_ID,'
      
        '                             SUM(CASE STORITEV.TIP_OBROK WHEN '#39'Z' +
        #39' THEN 1 ELSE 0 END) ||'
      
        '                             SUM(CASE STORITEV.TIP_OBROK WHEN '#39'K' +
        #39' THEN 1 ELSE 0 END) ||'
      
        '                             SUM(CASE STORITEV.TIP_OBROK WHEN '#39'V' +
        #39' THEN 1 ELSE 0 END) AS OBROKI'
      '                      from CENIK C'
      
        '                           inner join CENIK_SEST CS on CS.CENIK_' +
        'AI = C.CENIK_AI'
      
        '                                                   and CS.VRSTA_' +
        'STORITVE = 2'
      
        '                           inner join STORITEV on STORITEV.STORI' +
        'TEV_ID = CS.STORITEV_ID'
      
        '                                              and STORITEV.VRSTA' +
        '_STORITVE = CS.VRSTA_STORITVE'
      '                      group by C.CENIK_AI'
      
        '                     ) OBROKI on OBROKI.CENIK_AI = CENIK.CENIK_A' +
        'I'
      
        '     left outer join STORITEV S_Z on S_Z.STORITEV_ID = coalesce(' +
        'OBROKI.Z_ID,OBROKI.OBROK_ID)'
      '                                 and S_Z.VRSTA_STORITVE = 2'
      
        '     left outer join STORITEV_KRITERIJ SK_Z on SK_Z.KRITERIJ_ID ' +
        '= S_Z.KRITERIJ_ID_1'
      
        '                                           and SK_Z.SKUPINA_ID =' +
        ' 1'
      
        '                                         and (coalesce(SK_Z.OBRA' +
        'T_ID,0)=0 OR SK_Z.OBRAT_ID=CENIK.OBRAT_ID)'
      
        '     left outer join STORITEV S_K on S_K.STORITEV_ID = coalesce(' +
        'OBROKI.K_ID,OBROKI.OBROK_ID)'
      '                                 and S_K.VRSTA_STORITVE = 2'
      
        '     left outer join STORITEV_KRITERIJ SK_K on SK_K.KRITERIJ_ID ' +
        '= S_K.KRITERIJ_ID_1'
      
        '                                           and SK_K.SKUPINA_ID =' +
        ' 1'
      
        '                                           and (coalesce(SK_K.OB' +
        'RAT_ID,0)=0 OR SK_K.OBRAT_ID=CENIK.OBRAT_ID)'
      
        '     left outer join STORITEV S_V on S_V.STORITEV_ID = coalesce(' +
        'OBROKI.V_ID,OBROKI.OBROK_ID)'
      '                                 and S_V.VRSTA_STORITVE = 2'
      
        '     left outer join STORITEV_KRITERIJ SK_V on SK_V.KRITERIJ_ID ' +
        '= S_V.KRITERIJ_ID_1'
      
        '                                           and SK_V.SKUPINA_ID =' +
        ' 1'
      
        '                                           and (coalesce(SK_V.OB' +
        'RAT_ID,0)=0 OR SK_V.OBRAT_ID=CENIK.OBRAT_ID)'
      'where DATUM.DATUM between :DatOd and :DatDo')
    Left = 584
    Top = 354
    ParamData = <
      item
        Name = 'P_ID'
        ParamType = ptInput
      end
      item
        Name = 'PR_ID'
        ParamType = ptInput
      end
      item
        Name = 'VP_ID'
        ParamType = ptInput
      end
      item
        Name = 'TP_ID'
        ParamType = ptInput
      end
      item
        Name = 'PROSTOR_ID'
        ParamType = ptInput
      end
      item
        Name = 'DATOBR'
        ParamType = ptInput
      end
      item
        Name = 'FIKS_CENA'
        ParamType = ptInput
      end
      item
        Name = 'POPAG_ODS'
        ParamType = ptInput
      end
      item
        Name = 'POP_ODS'
        ParamType = ptInput
      end
      item
        Name = 'DATOD'
        ParamType = ptInput
      end
      item
        Name = 'JS_ID'
        ParamType = ptInput
      end
      item
        Name = 'POP_ID'
        ParamType = ptInput
      end
      item
        Name = 'POPAG_ID'
        ParamType = ptInput
      end
      item
        Name = 'PRIJAVLEN'
        ParamType = ptInput
      end
      item
        Name = 'KOL'
        ParamType = ptInput
      end
      item
        Name = 'IZPIS'
        ParamType = ptInput
      end
      item
        Name = 'NAC_OBR'
        ParamType = ptInput
      end
      item
        Name = 'SM_ID'
        ParamType = ptInput
      end
      item
        Name = 'OBLIKA'
        ParamType = ptInput
      end
      item
        Name = 'OBROKI'
        ParamType = ptInput
      end
      item
        Name = 'OSEBA_ID'
        ParamType = ptInput
      end
      item
        Name = 'POGID'
        ParamType = ptInput
      end
      item
        Name = 'OBRID'
        ParamType = ptInput
      end
      item
        Name = 'VS'
        ParamType = ptInput
      end
      item
        Name = 'SID'
        ParamType = ptInput
      end
      item
        Name = 'VALID'
        ParamType = ptInput
      end
      item
        Name = 'DATDO'
        ParamType = ptInput
      end>
  end
  object sqlInsertPodaljsaj_OldDS: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'INSERT INTO PREMESTITEV'
      
        '(PRIJAVA_ID, PREMESTITEV_ID, OBRAT_ID, VRSTA_PROSTORA, TIP_PROST' +
        'OR_ID,'
      
        ' PROSTOR_ID, STATUS, DAT_ZAC, DAT_KON, VRSTA_STORITVE, STORITEV_' +
        'ID, CENIK_AI, CENA_SIT, CENA_VLT, PAKET_DS,'
      
        ' JEZIKOVNA_SKUPINA, VALUTA_ID, POPUST_ID, POPUST_ODS, AG_POPUST_' +
        'ID, AG_POPUST_ODS,'
      ' PRIJAVLJEN, KOLICINA, IZPIS_DANE, NAC_OBR_STORITEV, POGODBA_ID,'
      
        ' OSEBA_ID, OBLIKA_STORITVE, OBROKI, KUHINJA_ID, KUHINJA_ID_K, KU' +
        'HINJA_ID_V, RECEPTOR_ID )'
      ' select    P.PRIJAVA_ID, rownum + :Zap_Id,'
      '           P.OBRAT_ID,'
      '           P.VRSTA_PROSTORA,'
      '           P.TIP_PROSTOR_ID,'
      '           P.PROSTOR_ID,'
      '           case when DATUM.DATUM < :DatObr then '#39'N'#39
      '                when DATUM.DATUM > :DatObr then '#39'B'#39
      '                else '#39'A'#39' end STATUS,'
      '           DATUM.DATUM,'
      '           DATUM.DATUM+1,'
      '           P.VRSTA_STORITVE,'
      '           P.STORITEV_ID,'
      
        '           coalesce(CD.CENIK_AI,CENIK.CENIK_AI,P.CENIK_AI) as CE' +
        'NIK_AI,'
      
        '           case when P.VRSTA_STORITVE=3 AND :FiksCena='#39'D'#39' then P' +
        '.CENA_SIT else'
      
        '           (coalesce(CD.CENA_IZHODNA,case when (mod(to_char(DATU' +
        'M.DATUM, '#39'J'#39'), 7) + 1 in (5,6)) OR (PRAZ.DATUM is not null)'
      
        '                                         then case when CENIK_VR' +
        '.CENA2=0 then CENIK_VR.CENA else CENIK_VR.CENA2 end / coalesce(C' +
        'S.KOLICINA,1)'
      
        '                                         else CENIK_VR.CENA / co' +
        'alesce(CS.KOLICINA,1)'
      '                                         end)'
      '           - (coalesce(DS.CENA,0) / coalesce(CS.KOLICINA,1))'
      
        '--         + case when mod((DATUM.DATUM-:DatOd) + case when (DAT' +
        'UM.DATUM-:DatOd) < CS.KOLICINA then 0 else 1 end, coalesce(CS.KO' +
        'LICINA,1))=0 AND'
      
        '--                     case when ((DATUM.DATUM-:DatOd) < CS.KOLI' +
        'CINA) OR (coalesce(DS.PER_STAY,0)=0) then 1 else 0 end = 1'
      '--                then coalesce(DS.CENA,0) else 0 end'
      '           )'
      
        '           * ((100-P.AG_POPUST_ODS) / 100) * ((100-P.POPUST_ODS)' +
        ' / 100) end as CENA_SIT,'
      '           CENA_VLT,'
      
        '           case when mod((DATUM.DATUM-:DatOd) + case when (DATUM' +
        '.DATUM-:DatOd) < CS.KOLICINA then 0 else 1 end, coalesce(CS.KOLI' +
        'CINA,1))=0 AND'
      
        '                     case when ((DATUM.DATUM-:DatOd) < CS.KOLICI' +
        'NA) OR (coalesce(DS.PER_STAY,0)=0) then 1 else 0 end = 1'
      '                then coalesce(DS.CENA,0) else 0 end'
      
        '           * ((100-P.AG_POPUST_ODS) / 100) * ((100-P.POPUST_ODS)' +
        ' / 100) as PAKET_DS,'
      '           JEZIKOVNA_SKUPINA,'
      '           P.VALUTA_ID,'
      '           P.POPUST_ID,'
      '           P.POPUST_ODS,'
      '           P.AG_POPUST_ID,'
      '           P.AG_POPUST_ODS,'
      '           P.PRIJAVLJEN,'
      '           P.KOLICINA,'
      '           P.IZPIS_DANE,'
      '           P.NAC_OBR_STORITEV,'
      '           P.POGODBA_ID,'
      '           P.OSEBA_ID,'
      '           P.OBLIKA_STORITVE,'
      '           P.OBROKI,'
      '           P.KUHINJA_ID,'
      '           P.KUHINJA_ID_K,'
      '           P.KUHINJA_ID_V,'
      '           :Oseba_Id'
      '  from PREMESTITEV P'
      
        '       inner join DATUM on DATUM.DATUM between P.DAT_KON and :Da' +
        'tDo'
      '       inner join CENIK CC on CC.CENIK_AI = P.CENIK_AI'
      
        '       left outer join CENIK on DATUM.DATUM between CENIK.DAT_VE' +
        'LJ_OD and CENIK.DAT_VELJ_DO'
      '                       and CENIK.POGODBA_ID = P.POGODBA_ID'
      '                       and CENIK.OBRAT_ID = P.OBRAT_ID'
      
        '                       and CENIK.VRSTA_STORITVE = P.VRSTA_STORIT' +
        'VE'
      '                       and CENIK.STORITEV_ID = P.STORITEV_ID'
      
        '       inner join CENIK_VR on CENIK_VR.SES_CENIK_AI = coalesce(C' +
        'ENIK.CENIK_AI,CC.CENIK_AI)'
      '                          and CENIK_VR.VALUTA_ID = P.VALUTA_ID'
      
        '       left outer join CENIK_SEST CS ON CS.CENIK_AI = coalesce(C' +
        'ENIK.CENIK_AI,CC.CENIK_AI)'
      '                                    and CS.VRSTA_STORITVE = 1'
      
        '       left outer join (select CSD.CENIK_AI, max(PER_STAY) PER_S' +
        'TAY, sum(CSD.KOLICINA*CSV.CENA) CENA'
      '                          from CENIK_SEST CSD'
      
        '                               inner join CENIK_SESTAV_VR CSV on' +
        ' CSV.SES_CENIK_AI = CSD.SES_CENIK_AI'
      '                         where CSD.VRSTA_STORITVE>=5'
      
        '                        group by CSD.CENIK_AI) DS on DS.CENIK_AI' +
        ' = coalesce(CENIK.CENIK_AI,CC.CENIK_AI)'
      
        '       left outer join CENIK_DNEVNI CD on CD.POGODBA_ID = P.POGO' +
        'DBA_ID'
      
        '                                     and CD.OBRAT_ID = P.OBRAT_I' +
        'D'
      
        '                                     and CD.VRSTA_STORITVE = P.V' +
        'RSTA_STORITVE'
      
        '                                     and CD.STORITEV_ID = P.STOR' +
        'ITEV_ID'
      
        '                                     and CD.VALUTA_ID = P.VALUTA' +
        '_ID'
      '                                     and CD.DATUM = DATUM.DATUM'
      
        '                                     and (CD.TIP_PROSTOR_ID=P.TI' +
        'P_PROSTOR_ID or CD.TIP_PROSTOR_ID=0)'
      '       left outer join PRAZNIKI PRAZ on PRAZ.DATUM = DATUM.DATUM'
      
        '                                    and coalesce(PRAZ.OBRACUN_OD' +
        'BITKA,0) = 1'
      
        '                                    and (PRAZ.OBRAT_ID = coalesc' +
        'e(CENIK.CENIK_AI,CC.CENIK_AI) OR PRAZ.OBRAT_ID is null)'
      'WHERE P.PREMESTITEV_ID=:Pr_Id'
      '    AND P.PRIJAVA_ID=:P_Id')
    Left = 600
    Top = 426
    ParamData = <
      item
        Name = 'ZAP_ID'
        ParamType = ptInput
      end
      item
        Name = 'DATOBR'
        ParamType = ptInput
      end
      item
        Name = 'FIKSCENA'
        ParamType = ptInput
      end
      item
        Name = 'DATOD'
        ParamType = ptInput
      end
      item
        Name = 'OSEBA_ID'
        ParamType = ptInput
      end
      item
        Name = 'DATDO'
        ParamType = ptInput
      end
      item
        Name = 'PR_ID'
        ParamType = ptInput
      end
      item
        Name = 'P_ID'
        ParamType = ptInput
      end>
  end
  object sqlUpdatePRIJ_Dnevni_OldDS: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'UPDATE PREMESTITEV SET OBRAT_ID = :ObrId'
      
        '                     , OSEBA_ID = case when OSEBA_ID=OBRAT_ID th' +
        'en :ObrId else OSEBA_ID end'
      '                     , TIP_PROSTOR_ID = :TP_Id'
      '                     , PROSTOR_ID = :Prostor_Id'
      '                     , STORITEV_ID = :Sid'
      '                     , POGODBA_ID = :PogId'
      '                     , CENIK_AI ='
      
        '                               ( select   coalesce(CD.CENIK_AI,C' +
        'ENIK.CENIK_AI)'
      '                                from DATUM'
      
        '                                     inner join CENIK on DATUM.D' +
        'ATUM between CENIK.DAT_VELJ_OD and CENIK.DAT_VELJ_DO'
      
        '                                                     and CENIK.P' +
        'OGODBA_ID=:PogId'
      
        '                                                     and CENIK.O' +
        'BRAT_ID=:ObrId'
      
        '                                                     and CENIK.V' +
        'RSTA_STORITVE=:VS'
      
        '                                                     and CENIK.S' +
        'TORITEV_ID=:Sid'
      
        '                                     inner join CENIK_VR on CENI' +
        'K_VR.SES_CENIK_AI = CENIK.CENIK_AI'
      
        '                                                        and CENI' +
        'K_VR.VALUTA_ID=:ValId'
      
        '                                     left outer join CENIK_SEST ' +
        'CS on CS.CENIK_AI = CENIK.CENIK_AI'
      
        '                                                                ' +
        '  and CS.VRSTA_STORITVE = 1'
      
        '                                     left outer join (select CSD' +
        '.CENIK_AI, sum(CSD.KOLICINA*CSV.CENA) CENA'
      
        '                                                        from CEN' +
        'IK_SEST CSD'
      
        '                                                             inn' +
        'er join CENIK_SESTAV_VR CSV on CSV.SES_CENIK_AI = CSD.SES_CENIK_' +
        'AI'
      
        '                                                       where CSD' +
        '.VRSTA_STORITVE>=5'
      
        '                                                      group by C' +
        'SD.CENIK_AI) DS on DS.CENIK_AI = CENIK.CENIK_AI'
      
        '                                     left outer join CENIK_DNEVN' +
        'I CD on CD.CENIK_ID = CENIK.CENIK_ID'
      
        '                                                                ' +
        '    and CD.VRSTA_STORITVE = CENIK.VRSTA_STORITVE'
      
        '                                                                ' +
        '    and CD.STORITEV_ID = CENIK.STORITEV_ID'
      
        '                                                                ' +
        '    and CD.VALUTA_ID = CENIK_VR.VALUTA_ID'
      
        '                                                                ' +
        '    and CD.DATUM = DATUM.DATUM'
      
        '                                                                ' +
        '    and (TIP_PROSTOR_ID=:TP_Id or TIP_PROSTOR_ID=0)'
      
        '                                     left outer join PRAZNIKI PR' +
        'AZ on PRAZ.DATUM = DATUM.DATUM'
      
        '                                                                ' +
        '  and coalesce(PRAZ.OBRACUN_ODBITKA,0) = 1'
      
        '                                                                ' +
        '  and (PRAZ.OBRAT_ID = CENIK.OBRAT_ID OR PRAZ.OBRAT_ID is null)'
      
        '                                where DATUM.DATUM = PREMESTITEV.' +
        'DAT_ZAC'
      '                                )'
      '                     , CENA_SIT ='
      
        '                               ( select   (coalesce(CD.CENA_IZHO' +
        'DNA,case when (mod(to_char(DATUM.DATUM, '#39'J'#39'), 7) + 1 in (5,6)) O' +
        'R (PRAZ.DATUM is not null)'
      
        '                                                                ' +
        '       then case when CENIK_VR.CENA2=0 then CENIK_VR.CENA else C' +
        'ENIK_VR.CENA2 end / coalesce(CS.KOLICINA,1)'
      
        '                                                                ' +
        '       else CENIK_VR.CENA / coalesce(CS.KOLICINA,1)'
      
        '                                                                ' +
        '       end)'
      
        '                                         - (coalesce(DS.CENA,0) ' +
        '/ coalesce(CS.KOLICINA,1))'
      
        '                                         + case when mod((DATUM.' +
        'DATUM-:DatOd) + case when (DATUM.DATUM-:DatOd) < CS.KOLICINA the' +
        'n 0 else 1 end, coalesce(CS.KOLICINA,1))=0 AND'
      
        '                                                     case when (' +
        '(DATUM.DATUM-:DatOd) < CS.KOLICINA) OR (coalesce(DS.PER_STAY,0)=' +
        '0) then 1 else 0 end = 1'
      
        '                                                then coalesce(DS' +
        '.CENA,0) else 0 end'
      '                                         )'
      
        '                                         * ((100-:PopAg_ods) / 1' +
        '00) * ((100-:Pop_ods) / 100) as CENA_SIT'
      '                                from DATUM'
      
        '                                     inner join CENIK on DATUM.D' +
        'ATUM between CENIK.DAT_VELJ_OD and CENIK.DAT_VELJ_DO'
      
        '                                                     and CENIK.P' +
        'OGODBA_ID=:PogId'
      
        '                                                     and CENIK.O' +
        'BRAT_ID=:ObrId'
      
        '                                                     and CENIK.V' +
        'RSTA_STORITVE=:VS'
      
        '                                                     and CENIK.S' +
        'TORITEV_ID=:Sid'
      
        '                                     inner join CENIK_VR on CENI' +
        'K_VR.SES_CENIK_AI = CENIK.CENIK_AI'
      
        '                                                        and CENI' +
        'K_VR.VALUTA_ID=:ValId'
      
        '                                     left outer join CENIK_SEST ' +
        'CS on CS.CENIK_AI = CENIK.CENIK_AI'
      
        '                                                                ' +
        '  and CS.VRSTA_STORITVE = 1'
      
        '                                     left outer join (select CSD' +
        '.CENIK_AI, max(PER_STAY) PER_STAY, sum(CSD.KOLICINA*CSV.CENA) CE' +
        'NA'
      
        '                                                        from CEN' +
        'IK_SEST CSD'
      
        '                                                             inn' +
        'er join CENIK_SESTAV_VR CSV on CSV.SES_CENIK_AI = CSD.SES_CENIK_' +
        'AI'
      
        '                                                       where CSD' +
        '.VRSTA_STORITVE>=5'
      
        '                                                      group by C' +
        'SD.CENIK_AI) DS on DS.CENIK_AI = CENIK.CENIK_AI'
      
        '                                     left outer join CENIK_DNEVN' +
        'I CD on CD.CENIK_ID = CENIK.CENIK_ID'
      
        '                                                                ' +
        '    and CD.VRSTA_STORITVE = CENIK.VRSTA_STORITVE'
      
        '                                                                ' +
        '    and CD.STORITEV_ID = CENIK.STORITEV_ID'
      
        '                                                                ' +
        '    and CD.VALUTA_ID = CENIK_VR.VALUTA_ID'
      
        '                                                                ' +
        '    and CD.DATUM = DATUM.DATUM'
      
        '                                                                ' +
        '    and (TIP_PROSTOR_ID=:TP_Id or TIP_PROSTOR_ID=0)'
      
        '                                     left outer join PRAZNIKI PR' +
        'AZ on PRAZ.DATUM = DATUM.DATUM'
      
        '                                                                ' +
        '  and coalesce(PRAZ.OBRACUN_ODBITKA,0) = 1'
      
        '                                                                ' +
        '  and (PRAZ.OBRAT_ID = CENIK.OBRAT_ID OR PRAZ.OBRAT_ID is null)'
      
        '                                where DATUM.DATUM = PREMESTITEV.' +
        'DAT_ZAC'
      '                                )'
      '                     , CENA_VLT = 0'
      '                     , VALUTA_ID = :ValId'
      '                     , POPUST_ID = :Pop_Id'
      '                     , POPUST_ODS = :Pop_ods'
      '                     , AG_POPUST_ODS = :PopAg_ods'
      '                     , OBROKI = :Obroki'
      '                     , KUHINJA_ID = :SM_Z'
      '                     , KUHINJA_ID_K = :SM_K'
      '                     , KUHINJA_ID_V = :SM_V'
      'WHERE PREMESTITEV.PRIJAVA_ID = :P_id'
      '  AND PREMESTITEV.DAT_KON >= :DatOd'
      '  AND VRSTA_STORITVE = :VS')
    Left = 640
    Top = 442
    ParamData = <
      item
        Name = 'OBRID'
        ParamType = ptInput
      end
      item
        Name = 'TP_ID'
        ParamType = ptInput
      end
      item
        Name = 'PROSTOR_ID'
        ParamType = ptInput
      end
      item
        Name = 'SID'
        ParamType = ptInput
      end
      item
        Name = 'POGID'
        ParamType = ptInput
      end
      item
        Name = 'VS'
        ParamType = ptInput
      end
      item
        Name = 'VALID'
        ParamType = ptInput
      end
      item
        Name = 'DATOD'
        ParamType = ptInput
      end
      item
        Name = 'POPAG_ODS'
        ParamType = ptInput
      end
      item
        Name = 'POP_ODS'
        ParamType = ptInput
      end
      item
        Name = 'POP_ID'
        ParamType = ptInput
      end
      item
        Name = 'OBROKI'
        ParamType = ptInput
      end
      item
        Name = 'SM_Z'
        ParamType = ptInput
      end
      item
        Name = 'SM_K'
        ParamType = ptInput
      end
      item
        Name = 'SM_V'
        ParamType = ptInput
      end
      item
        Name = 'P_ID'
        ParamType = ptInput
      end>
  end
  object sqlRazbijPaket_ID: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select  distinct'
      '  cast(nivo as float) as n,'
      '  s.*'
      
        '  ,case when nivo = max(nivo) over (partition by 1) then 1.0 + s' +
        '.kolicina - nivo else 1.0 end x'
      'from'
      '('
      'select S.TARIFA_ID as Tarifa_B,'
      '       CS.KOLICINA Kol_paket,'
      
        '       CSD.VRSTA_STORITVE, CSD.STORITEV_ID, CSD.KOLICINA , CSD.P' +
        'ER_STAY,'
      '       CSD_VR.CENA,'
      '       DSS.TARIFA_ID,'
      #9'   enum.I as nivo'
      'from CENIK'
      
        '     inner join STORITEV S on S.VRSTA_STORITVE = CENIK.VRSTA_STO' +
        'RITVE'
      '                          and S.STORITEV_ID = CENIK.STORITEV_ID'
      
        '     left outer join CENIK_SEST CS on CS.CENIK_AI = CENIK.CENIK_' +
        'AI'
      '                                  and CS.VRSTA_STORITVE = 1'
      
        '     left outer join CENIK_SEST CSD on CSD.CENIK_AI = CENIK.CENI' +
        'K_AI'
      '                                   and CSD.VRSTA_STORITVE = :VS'
      '                                   and CSD.STORITEV_ID = :S_ID'
      
        '     inner join CENIK_SESTAV_VR CSD_VR on CSD_VR.SES_CENIK_AI = ' +
        'CSD.SES_CENIK_AI'
      
        '                                     and CSD_VR.VALUTA_ID = :Val' +
        '_id'
      
        '     inner join STORITEV DSS on DSS.VRSTA_STORITVE = CSD.VRSTA_S' +
        'TORITVE'
      
        '                            and DSS.STORITEV_ID = CSD.STORITEV_I' +
        'D'
      
        #9' inner join enum on enum.I > 0 and enum.I <= CS.KOLICINA and en' +
        'um.I <= CSD.KOLICINA'
      'where CENIK.CENIK_AI = :C_AI'
      ') s'
      'order by n'
      '')
    Left = 348
    Top = 262
    ParamData = <
      item
        Name = 'VS'
        ParamType = ptInput
      end
      item
        Name = 'S_ID'
        ParamType = ptInput
      end
      item
        Name = 'VAL_ID'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'C_AI'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object sqlRazbijPaket_IDN: TFloatField
      FieldName = 'N'
      Origin = 'N'
    end
    object sqlRazbijPaket_IDTARIFA_B: TFloatField
      FieldName = 'TARIFA_B'
      Origin = 'TARIFA_B'
    end
    object sqlRazbijPaket_IDKOL_PAKET: TFloatField
      FieldName = 'KOL_PAKET'
      Origin = 'KOL_PAKET'
    end
    object sqlRazbijPaket_IDVRSTA_STORITVE: TFloatField
      FieldName = 'VRSTA_STORITVE'
      Origin = 'VRSTA_STORITVE'
      Required = True
    end
    object sqlRazbijPaket_IDSTORITEV_ID: TFloatField
      FieldName = 'STORITEV_ID'
      Origin = 'STORITEV_ID'
      Required = True
    end
    object sqlRazbijPaket_IDKOLICINA: TFloatField
      FieldName = 'KOLICINA'
      Origin = 'KOLICINA'
    end
    object sqlRazbijPaket_IDPER_STAY: TFloatField
      FieldName = 'PER_STAY'
      Origin = 'PER_STAY'
    end
    object sqlRazbijPaket_IDCENA: TFloatField
      FieldName = 'CENA'
      Origin = 'CENA'
    end
    object sqlRazbijPaket_IDTARIFA_ID: TFloatField
      FieldName = 'TARIFA_ID'
      Origin = 'TARIFA_ID'
    end
    object sqlRazbijPaket_IDX: TFloatField
      FieldName = 'X'
      Origin = 'X'
    end
  end
  object sqlInsertPodaljsaj_mssql: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'INSERT INTO PREMESTITEV'
      
        '(PRIJAVA_ID, PREMESTITEV_ID, OBRAT_ID, VRSTA_PROSTORA, TIP_PROST' +
        'OR_ID,'
      
        ' PROSTOR_ID, STATUS, DAT_ZAC, DAT_KON, VRSTA_STORITVE, STORITEV_' +
        'ID, CENIK_AI, CENA_SIT, CENA_VLT, PAKET_DS,'
      
        ' JEZIKOVNA_SKUPINA, VALUTA_ID, POPUST_ID, POPUST_ODS, AG_POPUST_' +
        'ID, AG_POPUST_ODS,'
      ' PRIJAVLJEN, KOLICINA, IZPIS_DANE, NAC_OBR_STORITEV, POGODBA_ID,'
      
        ' OSEBA_ID, OBLIKA_STORITVE, OBROKI, DIETA_ID, KUHINJA_ID, KUHINJ' +
        'A_ID_K, KUHINJA_ID_V, RECEPTOR_ID )'
      
        ' select    P.PRIJAVA_ID, ROW_NUMBER() OVER(ORDER BY DATUM.DATUM ' +
        'ASC) + :Zap_Id,'
      '           P.OBRAT_ID,'
      '           P.VRSTA_PROSTORA,'
      '           P.TIP_PROSTOR_ID,'
      '           P.PROSTOR_ID,'
      '           case when DATUM.DATUM < :DatObr then '#39'N'#39
      '                when DATUM.DATUM > :DatObr then '#39'B'#39
      '                else '#39'A'#39' end STATUS,'
      '           DATUM.DATUM,'
      '           DATUM.DATUM+1,'
      '           P.VRSTA_STORITVE,'
      '           P.STORITEV_ID,'
      
        '           coalesce(CD.CENIK_AI,CENIK.CENIK_AI,P.CENIK_AI) as CE' +
        'NIK_AI,'
      
        '           case when P.VRSTA_STORITVE=3 AND :FiksCena='#39'D'#39' then P' +
        '.CENA_SIT else'
      
        '           ((coalesce(CD.CENA_IZHODNA,case when (DATEPART(weekda' +
        'y, DATUM.DATUM) in (5,6)) OR (PRAZ.DATUM is not null)'
      
        '                                         then case when CENIK_VR' +
        '.CENA2=0 then CENIK_VR.CENA else CENIK_VR.CENA2 end / coalesce(C' +
        'S.KOLICINA,1)'
      
        '                                         else CENIK_VR.CENA / co' +
        'alesce(CS.KOLICINA,1)'
      '                                         end)'
      '           )'
      
        '           * ((100-P.AG_POPUST_ODS) / 100) * ((100-P.POPUST_ODS)' +
        ' / 100)) - :Korekcija_cene end as CENA_SIT,'
      '           CENA_VLT,'
      '           0.0 as PAKET_DS,'
      '           JEZIKOVNA_SKUPINA,'
      '           P.VALUTA_ID,'
      '           P.POPUST_ID,'
      '           P.POPUST_ODS,'
      '           P.AG_POPUST_ID,'
      '           P.AG_POPUST_ODS,'
      '           P.PRIJAVLJEN,'
      '           P.KOLICINA,'
      '           P.IZPIS_DANE,'
      '           P.NAC_OBR_STORITEV,'
      '           P.POGODBA_ID,'
      '           P.OSEBA_ID,'
      '           P.OBLIKA_STORITVE,'
      '           P.OBROKI,'
      '           P.DIETA_ID,'
      '           P.KUHINJA_ID,'
      '           P.KUHINJA_ID_K,'
      '           P.KUHINJA_ID_V,'
      '           :Oseba_Id'
      '  from PREMESTITEV P'
      
        '       inner join DATUM on DATUM.DATUM between P.DAT_KON and :Da' +
        'tDo'
      '       inner join CENIK CC on CC.CENIK_AI = P.CENIK_AI'
      
        '       left outer join CENIK on DATUM.DATUM between CENIK.DAT_VE' +
        'LJ_OD and CENIK.DAT_VELJ_DO'
      '                       and CENIK.POGODBA_ID = P.POGODBA_ID'
      '                       and CENIK.OBRAT_ID = P.OBRAT_ID'
      
        '                       and CENIK.VRSTA_STORITVE = P.VRSTA_STORIT' +
        'VE'
      '                       and CENIK.STORITEV_ID = P.STORITEV_ID'
      
        '       left outer join CENIK_VR on CENIK_VR.SES_CENIK_AI = coale' +
        'sce(CENIK.CENIK_AI,CC.CENIK_AI)'
      
        '                               and CENIK_VR.VALUTA_ID = P.VALUTA' +
        '_ID'
      
        '       left outer join CENIK_SEST CS ON CS.CENIK_AI = coalesce(C' +
        'ENIK.CENIK_AI,CC.CENIK_AI)'
      '                                    and CS.VRSTA_STORITVE = 1'
      
        '       left outer join CENIK_DNEVNI CD on CD.POGODBA_ID = P.POGO' +
        'DBA_ID'
      
        '                                     and CD.OBRAT_ID = P.OBRAT_I' +
        'D'
      
        '                                     and CD.VRSTA_STORITVE = P.V' +
        'RSTA_STORITVE'
      
        '                                     and CD.STORITEV_ID = P.STOR' +
        'ITEV_ID'
      
        '                                     and CD.VALUTA_ID = P.VALUTA' +
        '_ID'
      '                                     and CD.DATUM = DATUM.DATUM'
      
        '                                     and (CD.TIP_PROSTOR_ID=P.TI' +
        'P_PROSTOR_ID or CD.TIP_PROSTOR_ID=0)'
      '       left outer join PRAZNIKI PRAZ on PRAZ.DATUM = DATUM.DATUM'
      
        '                                    and coalesce(PRAZ.OBRACUN_OD' +
        'BITKA,0) = 1'
      
        '                                    and (PRAZ.OBRAT_ID = coalesc' +
        'e(CENIK.CENIK_AI,CC.CENIK_AI) OR PRAZ.OBRAT_ID is null)'
      'WHERE P.PREMESTITEV_ID=:Pr_Id'
      '    AND P.PRIJAVA_ID=:P_Id')
    Left = 168
    Top = 426
    ParamData = <
      item
        Name = 'ZAP_ID'
        ParamType = ptInput
      end
      item
        Name = 'DATOBR'
        ParamType = ptInput
      end
      item
        Name = 'FIKSCENA'
        ParamType = ptInput
      end
      item
        Name = 'KOREKCIJA_CENE'
        ParamType = ptInput
      end
      item
        Name = 'OSEBA_ID'
        ParamType = ptInput
      end
      item
        Name = 'DATDO'
        ParamType = ptInput
      end
      item
        Name = 'PR_ID'
        ParamType = ptInput
      end
      item
        Name = 'P_ID'
        ParamType = ptInput
      end>
  end
  object sqlCena_dnevni_mssql: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select   DATUM.DATUM,'
      '         coalesce(CD.CENIK_AI,CENIK.CENIK_AI) as CENIK_AI,'
      
        '         (coalesce(CD.CENA_IZHODNA,case when (DATEPART(weekday, ' +
        'DATUM.DATUM) in (5,6)) OR (PRAZ.DATUM is not null)'
      
        '                                       then case when CENIK_VR.C' +
        'ENA2=0 then CENIK_VR.CENA else CENIK_VR.CENA2 end / coalesce(CS.' +
        'KOLICINA,1)'
      
        '                                       else CENIK_VR.CENA / coal' +
        'esce(CS.KOLICINA,1)'
      '                                       end)'
      '         ) as CENA_SIT,'
      '         0.0 as PAKET_DS'
      'from DATUM'
      
        '     inner join CENIK on DATUM.DATUM between CENIK.DAT_VELJ_OD a' +
        'nd CENIK.DAT_VELJ_DO'
      '                     and CENIK.POGODBA_ID=:PogId'
      '                     and CENIK.OBRAT_ID=:ObrId'
      '                     and CENIK.VRSTA_STORITVE=:VS'
      '                     and CENIK.STORITEV_ID=:Sid'
      
        '     inner join CENIK_VR on CENIK_VR.SES_CENIK_AI = CENIK.CENIK_' +
        'AI'
      '                        and CENIK_VR.VALUTA_ID=:ValId'
      
        '     left outer join CENIK_SEST CS on CS.CENIK_AI = CENIK.CENIK_' +
        'AI'
      '                                  and CS.VRSTA_STORITVE = 1'
      
        '     left outer join CENIK_DNEVNI CD on CD.CENIK_ID = CENIK.CENI' +
        'K_ID'
      
        '                                    and CD.VRSTA_STORITVE = CENI' +
        'K.VRSTA_STORITVE'
      
        '                                    and CD.STORITEV_ID = CENIK.S' +
        'TORITEV_ID'
      
        '                                    and CD.VALUTA_ID = CENIK_VR.' +
        'VALUTA_ID'
      '                                    and CD.DATUM = DATUM.DATUM'
      
        '                                    and (TIP_PROSTOR_ID=:TP_Id o' +
        'r TIP_PROSTOR_ID=0)'
      '     left outer join PRAZNIKI PRAZ on PRAZ.DATUM = DATUM.DATUM'
      
        '                                  and coalesce(PRAZ.OBRACUN_ODBI' +
        'TKA,0) = 1'
      
        '                                  and (PRAZ.OBRAT_ID = CENIK.OBR' +
        'AT_ID OR PRAZ.OBRAT_ID is null)'
      'where DATUM.DATUM = :Datum')
    Left = 160
    Top = 287
    ParamData = <
      item
        Name = 'POGID'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'OBRID'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'VS'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'SID'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'VALID'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'TP_ID'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DATUM'
        DataType = ftDate
        ParamType = ptInput
      end>
  end
  object sqlInsertPRIJ_Dnevni_mssql: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'INSERT INTO PREMESTITEV'
      
        '(PRIJAVA_ID, PREMESTITEV_ID, OBRAT_ID, VRSTA_PROSTORA, TIP_PROST' +
        'OR_ID,'
      
        ' PROSTOR_ID, STATUS, DAT_ZAC, DAT_KON, VRSTA_STORITVE, STORITEV_' +
        'ID, CENIK_AI, CENA_SIT, CENA_VLT, PAKET_DS,'
      
        ' JEZIKOVNA_SKUPINA, VALUTA_ID, POPUST_ID, POPUST_ODS, AG_POPUST_' +
        'ID, AG_POPUST_ODS,'
      ' PRIJAVLJEN, KOLICINA, IZPIS_DANE, NAC_OBR_STORITEV, POGODBA_ID,'
      
        ' OSEBA_ID, OBLIKA_STORITVE, OBROKI, KUHINJA_ID, KUHINJA_ID_K, KU' +
        'HINJA_ID_V, RECEPTOR_ID )'
      'SELECT   :P_Id as PRIJAVA_ID,'
      
        '         ROW_NUMBER() OVER(ORDER BY DATUM.DATUM ASC) + :Pr_Id PR' +
        'EMESTITEV_ID,'
      '         CENIK.OBRAT_ID,'
      '         :VP_Id as VRSTA_PROSTORA,'
      '         :TP_Id as TIP_PROSTOR_ID,'
      '         :Prostor_Id as PROSTOR_ID,'
      '         case when DATUM.DATUM < :DatObr then '#39'N'#39
      '              when DATUM.DATUM > :DatObr then '#39'B'#39
      '              else '#39'A'#39' end STATUS,'
      '         DATUM.DATUM as DAT_ZAC,'
      '         DATUM.DATUM+1 as DAT_KON,'
      '         CENIK.VRSTA_STORITVE,'
      '         CENIK.STORITEV_ID,'
      '         coalesce(CD.CENIK_AI,CENIK.CENIK_AI) as CENIK_AI,'
      '         case when :Fiks_cena<>0 then :Fiks_cena else'
      
        '         ((coalesce(CD.CENA_IZHODNA,case when (DATEPART(weekday,' +
        ' DATUM.DATUM) in (5,6)) OR (PRAZ.DATUM is not null)'
      
        '                                       then case when CENIK_VR.C' +
        'ENA2=0 then CENIK_VR.CENA else CENIK_VR.CENA2 end / coalesce(CS.' +
        'KOLICINA,1)'
      
        '                                       else CENIK_VR.CENA / coal' +
        'esce(CS.KOLICINA,1)'
      '                                       end)'
      '         )'
      
        '         * ((100-:PopAg_ods) / 100) * ((100-:Pop_ods) / 100)) - ' +
        ':Korekcija_cene end as CENA_SIT,'
      '         0 as CENA_VLT,'
      '         0.0 PAKET_DS,'
      '         :JS_Id as JEZIKOVNA_SKUPINA,'
      '         CENIK_VR.VALUTA_ID,'
      '         :Pop_Id as POPUST_ID,'
      '         :Pop_ods as POPUST_ODS,'
      '         :PopAg_Id as AG_POPUST_ID,'
      '         :PopAg_ods as AG_POPUST_ODS,'
      '         :Prijavlen as PRIJAVLJEN,'
      '         :Kol as KOLICINA,'
      '         :Izpis as IZPIS_DANE,'
      '         :Nac_obr as NAC_OBR_STORITEV,'
      '         CENIK.POGODBA_ID,'
      '         :SM_Id as OSEBA_ID,'
      '         :Oblika as OBLIKA_STORITVE,'
      '         :Obroki as OBROKI,'
      '         SK_Z.STR_MESTO_ID as KUHINJA_ID,'
      '         SK_K.STR_MESTO_ID as KUHINJA_ID_K,'
      '         SK_V.STR_MESTO_ID as KUHINJA_ID_V,'
      '         :Oseba_Id as RECEPTOR_ID'
      'from DATUM'
      
        '     inner join CENIK on DATUM.DATUM between CENIK.DAT_VELJ_OD a' +
        'nd CENIK.DAT_VELJ_DO'
      '                     and CENIK.POGODBA_ID=:PogId'
      '                     and CENIK.OBRAT_ID=:ObrId'
      '                     and CENIK.VRSTA_STORITVE=:VS'
      '                     and CENIK.STORITEV_ID=:Sid'
      
        '     inner join CENIK_VR on CENIK_VR.SES_CENIK_AI = CENIK.CENIK_' +
        'AI'
      '                        and CENIK_VR.VALUTA_ID=:ValId'
      
        '     left outer join CENIK_SEST CS on CS.CENIK_AI = CENIK.CENIK_' +
        'AI'
      '                                  and CS.VRSTA_STORITVE = 1'
      
        '     left outer join CENIK_DNEVNI CD on CD.CENIK_ID = CENIK.CENI' +
        'K_ID'
      
        '                                    and CD.VRSTA_STORITVE = CENI' +
        'K.VRSTA_STORITVE'
      
        '                                    and CD.STORITEV_ID = CENIK.S' +
        'TORITEV_ID'
      
        '                                    and CD.VALUTA_ID = CENIK_VR.' +
        'VALUTA_ID'
      '                                    and CD.DATUM = DATUM.DATUM'
      
        '                                    and (TIP_PROSTOR_ID=:TP_Id o' +
        'r TIP_PROSTOR_ID=0)'
      '     left outer join PRAZNIKI PRAZ on PRAZ.DATUM = DATUM.DATUM'
      
        '                                  and coalesce(PRAZ.OBRACUN_ODBI' +
        'TKA,0) = 1'
      
        '                                  and (PRAZ.OBRAT_ID = CENIK.OBR' +
        'AT_ID OR PRAZ.OBRAT_ID is null)'
      
        '     left outer join (select C.CENIK_AI, MIN(CS.STORITEV_ID) OBR' +
        'OK_ID,'
      
        '                             MAX(CASE STORITEV.TIP_OBROK WHEN '#39'Z' +
        #39' THEN CS.STORITEV_ID END) Z_ID,'
      
        '                             MAX(CASE STORITEV.TIP_OBROK WHEN '#39'K' +
        #39' THEN CS.STORITEV_ID END) K_ID,'
      
        '                             MAX(CASE STORITEV.TIP_OBROK WHEN '#39'V' +
        #39' THEN CS.STORITEV_ID END) V_ID,'
      
        '                             SUM(CASE STORITEV.TIP_OBROK WHEN '#39'Z' +
        #39' THEN 1 ELSE 0 END) ||'
      
        '                             SUM(CASE STORITEV.TIP_OBROK WHEN '#39'K' +
        #39' THEN 1 ELSE 0 END) ||'
      
        '                             SUM(CASE STORITEV.TIP_OBROK WHEN '#39'V' +
        #39' THEN 1 ELSE 0 END) AS OBROKI'
      '                      from CENIK C'
      
        '                           inner join CENIK_SEST CS on CS.CENIK_' +
        'AI = C.CENIK_AI'
      
        '                                                   and CS.VRSTA_' +
        'STORITVE = 2'
      
        '                           inner join STORITEV on STORITEV.STORI' +
        'TEV_ID = CS.STORITEV_ID'
      
        '                                              and STORITEV.VRSTA' +
        '_STORITVE = CS.VRSTA_STORITVE'
      '                      group by C.CENIK_AI'
      
        '                     ) OBROKI on OBROKI.CENIK_AI = CENIK.CENIK_A' +
        'I'
      
        '     left outer join STORITEV S_Z on S_Z.STORITEV_ID = coalesce(' +
        'OBROKI.Z_ID,OBROKI.OBROK_ID)'
      '                                 and S_Z.VRSTA_STORITVE = 2'
      
        '     left outer join STORITEV_KRITERIJ SK_Z on SK_Z.KRITERIJ_ID ' +
        '= S_Z.KRITERIJ_ID_1'
      
        '                                           and SK_Z.SKUPINA_ID =' +
        ' 1'
      
        '                                         and (coalesce(SK_Z.OBRA' +
        'T_ID,0)=0 OR SK_Z.OBRAT_ID=CENIK.OBRAT_ID)'
      
        '     left outer join STORITEV S_K on S_K.STORITEV_ID = coalesce(' +
        'OBROKI.K_ID,OBROKI.OBROK_ID)'
      '                                 and S_K.VRSTA_STORITVE = 2'
      
        '     left outer join STORITEV_KRITERIJ SK_K on SK_K.KRITERIJ_ID ' +
        '= S_K.KRITERIJ_ID_1'
      
        '                                           and SK_K.SKUPINA_ID =' +
        ' 1'
      
        '                                           and (coalesce(SK_K.OB' +
        'RAT_ID,0)=0 OR SK_K.OBRAT_ID=CENIK.OBRAT_ID)'
      
        '     left outer join STORITEV S_V on S_V.STORITEV_ID = coalesce(' +
        'OBROKI.V_ID,OBROKI.OBROK_ID)'
      '                                 and S_V.VRSTA_STORITVE = 2'
      
        '     left outer join STORITEV_KRITERIJ SK_V on SK_V.KRITERIJ_ID ' +
        '= S_V.KRITERIJ_ID_1'
      
        '                                           and SK_V.SKUPINA_ID =' +
        ' 1'
      
        '                                           and (coalesce(SK_V.OB' +
        'RAT_ID,0)=0 OR SK_V.OBRAT_ID=CENIK.OBRAT_ID)'
      'where DATUM.DATUM between :DatOd and :DatDo')
    Left = 168
    Top = 370
    ParamData = <
      item
        Name = 'P_ID'
        ParamType = ptInput
      end
      item
        Name = 'PR_ID'
        ParamType = ptInput
      end
      item
        Name = 'VP_ID'
        ParamType = ptInput
      end
      item
        Name = 'TP_ID'
        ParamType = ptInput
      end
      item
        Name = 'PROSTOR_ID'
        ParamType = ptInput
      end
      item
        Name = 'DATOBR'
        ParamType = ptInput
      end
      item
        Name = 'FIKS_CENA'
        ParamType = ptInput
      end
      item
        Name = 'POPAG_ODS'
        ParamType = ptInput
      end
      item
        Name = 'POP_ODS'
        ParamType = ptInput
      end
      item
        Name = 'KOREKCIJA_CENE'
        ParamType = ptInput
      end
      item
        Name = 'JS_ID'
        ParamType = ptInput
      end
      item
        Name = 'POP_ID'
        ParamType = ptInput
      end
      item
        Name = 'POPAG_ID'
        ParamType = ptInput
      end
      item
        Name = 'PRIJAVLEN'
        ParamType = ptInput
      end
      item
        Name = 'KOL'
        ParamType = ptInput
      end
      item
        Name = 'IZPIS'
        ParamType = ptInput
      end
      item
        Name = 'NAC_OBR'
        ParamType = ptInput
      end
      item
        Name = 'SM_ID'
        ParamType = ptInput
      end
      item
        Name = 'OBLIKA'
        ParamType = ptInput
      end
      item
        Name = 'OBROKI'
        ParamType = ptInput
      end
      item
        Name = 'OSEBA_ID'
        ParamType = ptInput
      end
      item
        Name = 'POGID'
        ParamType = ptInput
      end
      item
        Name = 'OBRID'
        ParamType = ptInput
      end
      item
        Name = 'VS'
        ParamType = ptInput
      end
      item
        Name = 'SID'
        ParamType = ptInput
      end
      item
        Name = 'VALID'
        ParamType = ptInput
      end
      item
        Name = 'DATOD'
        ParamType = ptInput
      end
      item
        Name = 'DATDO'
        ParamType = ptInput
      end>
  end
  object sqlInsertPRIJ_REZERV_mssql: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'INSERT INTO PREMESTITEV'
      
        '(PRIJAVA_ID, PREMESTITEV_ID, OBRAT_ID, VRSTA_PROSTORA, TIP_PROST' +
        'OR_ID,'
      
        ' PROSTOR_ID, STATUS, DAT_ZAC, DAT_KON, VRSTA_STORITVE, STORITEV_' +
        'ID, CENIK_AI, CENA_SIT, CENA_VLT, PAKET_DS,'
      
        ' JEZIKOVNA_SKUPINA, VALUTA_ID, POPUST_ID, POPUST_ODS, AG_POPUST_' +
        'ID, AG_POPUST_ODS,'
      ' PRIJAVLJEN, KOLICINA, IZPIS_DANE, NAC_OBR_STORITEV, POGODBA_ID,'
      ' OSEBA_ID, OBLIKA_STORITVE, OBROKI, RECEPTOR_ID,'
      ' KUHINJA_ID, KUHINJA_ID_K, KUHINJA_ID_V)'
      'SELECT   :P_Id as PRIJAVA_ID,'
      
        '         ROW_NUMBER() OVER(ORDER BY DATUM.DATUM ASC) + :Pr_Id PR' +
        'EMESTITEV_ID,'
      '         :ObrId,'
      '         :VP_Id as VRSTA_PROSTORA,'
      '         :TP_Id as TIP_PROSTOR_ID,'
      '         :Prostor_Id as PROSTOR_ID,'
      '         case when DATUM.DATUM < :DatObr then '#39'N'#39
      '              when DATUM.DATUM > :DatObr then '#39'B'#39
      '              else '#39'A'#39' end STATUS,'
      '         DATUM.DATUM as DAT_ZAC,'
      '         DATUM.DATUM+1 as DAT_KON,'
      '         CENIK.VRSTA_STORITVE,'
      '         CENIK.STORITEV_ID,'
      '         coalesce(CD.CENIK_AI,CENIK.CENIK_AI) as CENIK_AI,'
      '         case when :Fiks_cena<>0 then :Fiks_cena else'
      
        '         (coalesce(RSD.CENA, case when coalesce(RS.FIKSNA_CENA,'#39 +
        'N'#39')='#39'D'#39' and RS.CENA is not null'
      
        '                                 then RS.CENA / coalesce(CS.KOLI' +
        'CINA,1)'
      '                                 else (coalesce(CD.CENA_IZHODNA,'
      
        '                                              case when (DATEPAR' +
        'T(weekday, DATUM.DATUM) in (5,6)) OR (PRAZ.DATUM is not null)'
      
        '                                                   then case whe' +
        'n CENIK_VR.CENA2=0 then CENIK_VR.CENA else CENIK_VR.CENA2 end / ' +
        'coalesce(CS.KOLICINA,1)'
      
        '                                                   else CENIK_VR' +
        '.CENA / coalesce(CS.KOLICINA,1)'
      '                                                   end)'
      '                                       )'
      
        '                                       * ((100-coalesce(RSD.AG_P' +
        'OPUST_ODS,RS.AG_POPUST_ODS,0)) / 100)'
      '                                 end)'
      
        '          * ((100-:Pop_ods) / 100)) - :Korekcija_cene end as CEN' +
        'A_SIT,'
      '         0.0 as CENA_VLT,'
      
        '--         case when mod((DATUM.DATUM-:DatOd) + case when (DATUM' +
        '.DATUM-:DatOd) < CS.KOLICINA then 0 else 1 end, coalesce(CS.KOLI' +
        'CINA,1))=0 AND'
      
        '--                   case when ((DATUM.DATUM-:DatOd) < CS.KOLICI' +
        'NA) OR (coalesce(DS.PER_STAY,0)=0) then 1 else 0 end = 1'
      '--              then coalesce(DS.CENA,0) else 0 end'
      
        '--         * ((100-coalesce(RSD.AG_POPUST_ODS,RS.AG_POPUST_ODS,0' +
        ')) / 100) * ((100-:Pop_ods) / 100) as PAKET_DS,'
      '         0.0 as PAKET_DS,'
      '         :JS_Id as JEZIKOVNA_SKUPINA,'
      '         CENIK_VR.VALUTA_ID,'
      '         :Pop_Id as POPUST_ID,'
      '         :Pop_ods as POPUST_ODS,'
      '         :PopAg_Id as AG_POPUST_ID,'
      
        '         coalesce(RSD.AG_POPUST_ODS,RS.AG_POPUST_ODS,:PopAg_ods)' +
        ' as AG_POPUST_ODS,'
      '         :Prijavlen as PRIJAVLJEN,'
      '         :Kol as KOLICINA,'
      '         :Izpis as IZPIS_DANE,'
      '         :Nac_obr as NAC_OBR_STORITEV,'
      '         CENIK.POGODBA_ID,'
      '         :SM_Id as OSEBA_ID,'
      '         :Oblika as OBLIKA_STORITVE,'
      
        '         coalesce(NULLIF(:Obroki,'#39#39'),RSD.OBROKI,:Obroki) as OBRO' +
        'KI,'
      '         :Oseba_Id as RECEPTOR_ID,'
      '         RSD.KUHINJA_ID,'
      '         RSD.KUHINJA_ID_K,'
      '         RSD.KUHINJA_ID_V'
      'from DATUM'
      
        '     left outer join REZERV_STORITVE_DNEVNI RSD on RSD.DATUM = D' +
        'ATUM.DATUM'
      
        '                                          --     and RSD.POGODBA' +
        '_ID=:PogId'
      
        '                                               and RSD.VRSTA_STO' +
        'RITVE=:VS'
      
        '                                               and RSD.REZERVACI' +
        'JA_ID = :RezId'
      
        '                                               and RSD.DOLOCILO_' +
        'ID = :DolId'
      
        '                                               and RSD.ID_PROFIL' +
        ' = :ProfilId'
      
        '     left outer join REZERV_STORITVE RS on RS.REZERVACIJA_ID = :' +
        'RezId'
      '                                  and RS.DOLOCILO_ID = :DolId'
      '                                  and RS.VRSTA_STORITVE = :VS'
      '                                  and RS.STORITEV_ID = :Sid'
      
        '     inner join CENIK on DATUM.DATUM between CENIK.DAT_VELJ_OD a' +
        'nd CENIK.DAT_VELJ_DO'
      
        '                     and CENIK.POGODBA_ID = coalesce(RSD.POGODBA' +
        '_ID,RS.POGODBA_ID,:PogId)'
      
        '                     and CENIK.OBRAT_ID = coalesce(RSD.OBRAT_ID,' +
        'RS.OBRAT_ID,:ObrId)'
      
        '                     and CENIK.VRSTA_STORITVE = coalesce(RSD.VRS' +
        'TA_STORITVE,RS.VRSTA_STORITVE,:VS)'
      
        '                     and CENIK.STORITEV_ID = coalesce(RSD.STORIT' +
        'EV_ID,RS.STORITEV_ID,:Sid)'
      
        '     inner join CENIK_VR on CENIK_VR.SES_CENIK_AI = CENIK.CENIK_' +
        'AI'
      
        '                        and CENIK_VR.VALUTA_ID = coalesce(RSD.VA' +
        'LUTA_ID,RS.VALUTA_ID,:ValId)'
      
        '     left outer join CENIK_SEST CS on CS.CENIK_AI = CENIK.CENIK_' +
        'AI'
      '                                  and CS.VRSTA_STORITVE = 1'
      
        '     left outer join (select CSD.CENIK_AI, max(PER_STAY) PER_STA' +
        'Y, sum(CSD.KOLICINA*CSV.CENA) CENA'
      '                        from CENIK_SEST CSD'
      
        '                             inner join CENIK_SESTAV_VR CSV on C' +
        'SV.SES_CENIK_AI = CSD.SES_CENIK_AI'
      '                       where CSD.VRSTA_STORITVE>=5'
      
        '                      group by CSD.CENIK_AI) DS on DS.CENIK_AI =' +
        ' CENIK.CENIK_AI'
      
        '     left outer join CENIK_DNEVNI CD on CD.CENIK_ID = CENIK.CENI' +
        'K_ID'
      
        '                                    and CD.VRSTA_STORITVE = CENI' +
        'K.VRSTA_STORITVE'
      
        '                                    and CD.STORITEV_ID = CENIK.S' +
        'TORITEV_ID'
      
        '                                    and CD.VALUTA_ID = CENIK_VR.' +
        'VALUTA_ID'
      '                                    and CD.DATUM = DATUM.DATUM'
      
        '                                    and (TIP_PROSTOR_ID=:TP_Id o' +
        'r TIP_PROSTOR_ID=0)'
      '     left outer join PRAZNIKI PRAZ on PRAZ.DATUM = DATUM.DATUM'
      
        '                                  and coalesce(PRAZ.OBRACUN_ODBI' +
        'TKA,0) = 1'
      
        '                                  and (PRAZ.OBRAT_ID = CENIK.OBR' +
        'AT_ID OR PRAZ.OBRAT_ID is null)'
      'where DATUM.DATUM between :DatOd and :DatDo')
    Left = 400
    Top = 386
    ParamData = <
      item
        Name = 'P_ID'
        ParamType = ptInput
      end
      item
        Name = 'PR_ID'
        ParamType = ptInput
      end
      item
        Name = 'OBRID'
        ParamType = ptInput
      end
      item
        Name = 'VP_ID'
        ParamType = ptInput
      end
      item
        Name = 'TP_ID'
        ParamType = ptInput
      end
      item
        Name = 'PROSTOR_ID'
        ParamType = ptInput
      end
      item
        Name = 'DATOBR'
        ParamType = ptInput
      end
      item
        Name = 'FIKS_CENA'
        ParamType = ptInput
      end
      item
        Name = 'POP_ODS'
        ParamType = ptInput
      end
      item
        Name = 'KOREKCIJA_CENE'
        ParamType = ptInput
      end
      item
        Name = 'JS_ID'
        ParamType = ptInput
      end
      item
        Name = 'POP_ID'
        ParamType = ptInput
      end
      item
        Name = 'POPAG_ID'
        ParamType = ptInput
      end
      item
        Name = 'POPAG_ODS'
        ParamType = ptInput
      end
      item
        Name = 'PRIJAVLEN'
        ParamType = ptInput
      end
      item
        Name = 'KOL'
        ParamType = ptInput
      end
      item
        Name = 'IZPIS'
        ParamType = ptInput
      end
      item
        Name = 'NAC_OBR'
        ParamType = ptInput
      end
      item
        Name = 'SM_ID'
        ParamType = ptInput
      end
      item
        Name = 'OBLIKA'
        ParamType = ptInput
      end
      item
        Name = 'OBROKI'
        ParamType = ptInput
      end
      item
        Name = 'OSEBA_ID'
        ParamType = ptInput
      end
      item
        Name = 'VS'
        ParamType = ptInput
      end
      item
        Name = 'REZID'
        ParamType = ptInput
      end
      item
        Name = 'DOLID'
        ParamType = ptInput
      end
      item
        Name = 'PROFILID'
        ParamType = ptInput
      end
      item
        Name = 'SID'
        ParamType = ptInput
      end
      item
        Name = 'POGID'
        ParamType = ptInput
      end
      item
        Name = 'VALID'
        ParamType = ptInput
      end
      item
        Name = 'DATOD'
        ParamType = ptInput
      end
      item
        Name = 'DATDO'
        ParamType = ptInput
      end>
  end
  object sqlRazbijPrijDnevi_mssql: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'INSERT INTO PREMESTITEV'
      
        '(PRIJAVA_ID, PREMESTITEV_ID, OBRAT_ID, VRSTA_PROSTORA, TIP_PROST' +
        'OR_ID,'
      
        ' PROSTOR_ID, STATUS, DAT_ZAC, DAT_KON, VRSTA_STORITVE, STORITEV_' +
        'ID, CENIK_AI, CENA_SIT, CENA_VLT, PAKET_DS,'
      
        ' JEZIKOVNA_SKUPINA, VALUTA_ID, POPUST_ID, POPUST_ODS, AG_POPUST_' +
        'ID, AG_POPUST_ODS,'
      
        ' DAT_PLACILO, PRIJAVLJEN, KOLICINA, IZPIS_DANE, NAC_OBR_STORITEV' +
        ', RACUN_ID_PLACILO, RACUN_ZAP_PLACILO,'
      
        ' POGODBA_ID, OSEBA_ID, OBLIKA_STORITVE, OBROKI, RECEPTOR_ID, WLA' +
        'N_ID,'
      ' KUHINJA_ID, KUHINJA_ID_K, KUHINJA_ID_V)'
      'SELECT PR.PRIJAVA_ID,'
      '       ROW_NUMBER() OVER(ORDER BY DATUM.DATUM ASC) + :Zap_Id,'
      '       PR.OBRAT_ID,'
      '       PR.VRSTA_PROSTORA,'
      '       PR.TIP_PROSTOR_ID,'
      '       PR.PROSTOR_ID,'
      '       case when DATUM.DATUM < :DatObr then '#39'N'#39
      '            when DATUM.DATUM > :DatObr then '#39'B'#39
      '            else '#39'A'#39' end STATUS,'
      '       DATUM.DATUM DAT_ZAC,'
      '       DATUM.DATUM+1 DAT_KON,'
      '       PR.VRSTA_STORITVE,'
      '       PR.STORITEV_ID,'
      '       PR.CENIK_AI,'
      '       PR.CENA_SIT,'
      '       PR.CENA_VLT,'
      '       PR.PAKET_DS,'
      '       PR.JEZIKOVNA_SKUPINA,'
      '       PR.VALUTA_ID,'
      '       PR.POPUST_ID,'
      '       PR.POPUST_ODS,'
      '       PR.AG_POPUST_ID,'
      '       PR.AG_POPUST_ODS,'
      '       PR.DAT_PLACILO,'
      '       PR.PRIJAVLJEN,'
      '       PR.KOLICINA,'
      '       PR.IZPIS_DANE,'
      '       PR.NAC_OBR_STORITEV,'
      '       PR.RACUN_ID_PLACILO,'
      '       PR.RACUN_ZAP_PLACILO,'
      '       PR.POGODBA_ID,'
      '       PR.OSEBA_ID,'
      '       PR.OBLIKA_STORITVE,'
      '       PR.OBROKI,'
      '       PR.RECEPTOR_ID,'
      '       PR.WLAN_ID,'
      '       PR.KUHINJA_ID,'
      '       PR.KUHINJA_ID_K,'
      '       PR.KUHINJA_ID_V'
      '  from PREMESTITEV PR'
      
        '       inner join DATUM on DATUM.DATUM between trunc(PR.DAT_ZAC)' +
        ' and PR.DAT_KON-1'
      'where PR.PRIJAVA_ID = :P_id'
      '  and PR.STATUS = '#39'A'#39
      '  and PR.VRSTA_STORITVE in (3,4)'
      '  and PR.DAT_KON - trunc(DAT_ZAC) > 1')
    Left = 216
    Top = 562
    ParamData = <
      item
        Name = 'ZAP_ID'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DATOBR'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'P_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
  end
  object sqlUpdatePRIJ_Dnevni_mssql: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'UPDATE PREMESTITEV SET OBRAT_ID = :ObrId'
      
        '                     , OSEBA_ID = case when OSEBA_ID=OBRAT_ID th' +
        'en :ObrId else OSEBA_ID end'
      '                     , TIP_PROSTOR_ID = :TP_Id'
      '                     , PROSTOR_ID = :Prostor_Id'
      '                     , STORITEV_ID = :Sid'
      '                     , POGODBA_ID = :PogId'
      '                     , CENIK_AI ='
      
        '                               ( select   coalesce(CD.CENIK_AI,C' +
        'ENIK.CENIK_AI)'
      '                                from DATUM'
      
        '                                     inner join CENIK on DATUM.D' +
        'ATUM between CENIK.DAT_VELJ_OD and CENIK.DAT_VELJ_DO'
      
        '                                                     and CENIK.P' +
        'OGODBA_ID=:PogId'
      
        '                                                     and CENIK.O' +
        'BRAT_ID=:ObrId'
      
        '                                                     and CENIK.V' +
        'RSTA_STORITVE=:VS'
      
        '                                                     and CENIK.S' +
        'TORITEV_ID=:Sid'
      
        '                                     inner join CENIK_VR on CENI' +
        'K_VR.SES_CENIK_AI = CENIK.CENIK_AI'
      
        '                                                        and CENI' +
        'K_VR.VALUTA_ID=:ValId'
      
        '                                     left outer join CENIK_SEST ' +
        'CS on CS.CENIK_AI = CENIK.CENIK_AI'
      
        '                                                                ' +
        '  and CS.VRSTA_STORITVE = 1'
      
        '                                     left outer join CENIK_DNEVN' +
        'I CD on CD.CENIK_ID = CENIK.CENIK_ID'
      
        '                                                                ' +
        '    and CD.VRSTA_STORITVE = CENIK.VRSTA_STORITVE'
      
        '                                                                ' +
        '    and CD.STORITEV_ID = CENIK.STORITEV_ID'
      
        '                                                                ' +
        '    and CD.VALUTA_ID = CENIK_VR.VALUTA_ID'
      
        '                                                                ' +
        '    and CD.DATUM = DATUM.DATUM'
      
        '                                                                ' +
        '    and (TIP_PROSTOR_ID=:TP_Id or TIP_PROSTOR_ID=0)'
      
        '                                     left outer join PRAZNIKI PR' +
        'AZ on PRAZ.DATUM = DATUM.DATUM'
      
        '                                                                ' +
        '  and coalesce(PRAZ.OBRACUN_ODBITKA,0) = 1'
      
        '                                                                ' +
        '  and (PRAZ.OBRAT_ID = CENIK.OBRAT_ID OR PRAZ.OBRAT_ID is null)'
      
        '                                where DATUM.DATUM = PREMESTITEV.' +
        'DAT_ZAC'
      '                                )'
      '                     , CENA_SIT ='
      
        '                               ( select (coalesce(CD.CENA_IZHODN' +
        'A,case when (DATEPART(weekday, DATUM.DATUM) in (5,6)) OR (PRAZ.D' +
        'ATUM is not null)'
      
        '                                                                ' +
        '       then case when CENIK_VR.CENA2=0 then CENIK_VR.CENA else C' +
        'ENIK_VR.CENA2 end / coalesce(CS.KOLICINA,1)'
      
        '                                                                ' +
        '       else CENIK_VR.CENA / coalesce(CS.KOLICINA,1)'
      
        '                                                                ' +
        '       end)'
      '                                         )'
      
        '                                         * ((100-:PopAg_ods) / 1' +
        '00) * ((100-:Pop_ods) / 100) as CENA_SIT'
      '                                from DATUM'
      
        '                                     inner join CENIK on DATUM.D' +
        'ATUM between CENIK.DAT_VELJ_OD and CENIK.DAT_VELJ_DO'
      
        '                                                     and CENIK.P' +
        'OGODBA_ID=:PogId'
      
        '                                                     and CENIK.O' +
        'BRAT_ID=:ObrId'
      
        '                                                     and CENIK.V' +
        'RSTA_STORITVE=:VS'
      
        '                                                     and CENIK.S' +
        'TORITEV_ID=:Sid'
      
        '                                     inner join CENIK_VR on CENI' +
        'K_VR.SES_CENIK_AI = CENIK.CENIK_AI'
      
        '                                                        and CENI' +
        'K_VR.VALUTA_ID=:ValId'
      
        '                                     left outer join CENIK_SEST ' +
        'CS on CS.CENIK_AI = CENIK.CENIK_AI'
      
        '                                                                ' +
        '  and CS.VRSTA_STORITVE = 1'
      
        '                                     left outer join CENIK_DNEVN' +
        'I CD on CD.CENIK_ID = CENIK.CENIK_ID'
      
        '                                                                ' +
        '    and CD.VRSTA_STORITVE = CENIK.VRSTA_STORITVE'
      
        '                                                                ' +
        '    and CD.STORITEV_ID = CENIK.STORITEV_ID'
      
        '                                                                ' +
        '    and CD.VALUTA_ID = CENIK_VR.VALUTA_ID'
      
        '                                                                ' +
        '    and CD.DATUM = DATUM.DATUM'
      
        '                                                                ' +
        '    and (TIP_PROSTOR_ID=:TP_Id or TIP_PROSTOR_ID=0)'
      
        '                                     left outer join PRAZNIKI PR' +
        'AZ on PRAZ.DATUM = DATUM.DATUM'
      
        '                                                                ' +
        '  and coalesce(PRAZ.OBRACUN_ODBITKA,0) = 1'
      
        '                                                                ' +
        '  and (PRAZ.OBRAT_ID = CENIK.OBRAT_ID OR PRAZ.OBRAT_ID is null)'
      
        '                                where DATUM.DATUM = PREMESTITEV.' +
        'DAT_ZAC'
      '                                ) - :Korekcija_cene'
      '                     , CENA_VLT = 0'
      '                     , VALUTA_ID = :ValId'
      '                     , POPUST_ID = :Pop_Id'
      '                     , POPUST_ODS = :Pop_ods'
      '                     , AG_POPUST_ODS = :PopAg_ods'
      '                     , OBROKI = :Obroki'
      '                     , KUHINJA_ID = :SM_Z'
      '                     , KUHINJA_ID_K = :SM_K'
      '                     , KUHINJA_ID_V = :SM_V'
      'WHERE PREMESTITEV.PRIJAVA_ID = :P_id'
      '  AND PREMESTITEV.DAT_KON >= :DatOd'
      '  AND VRSTA_STORITVE = :VS')
    Left = 216
    Top = 498
    ParamData = <
      item
        Name = 'OBRID'
        ParamType = ptInput
      end
      item
        Name = 'TP_ID'
        ParamType = ptInput
      end
      item
        Name = 'PROSTOR_ID'
        ParamType = ptInput
      end
      item
        Name = 'SID'
        ParamType = ptInput
      end
      item
        Name = 'POGID'
        ParamType = ptInput
      end
      item
        Name = 'VS'
        ParamType = ptInput
      end
      item
        Name = 'VALID'
        ParamType = ptInput
      end
      item
        Name = 'POPAG_ODS'
        ParamType = ptInput
      end
      item
        Name = 'POP_ODS'
        ParamType = ptInput
      end
      item
        Name = 'KOREKCIJA_CENE'
        ParamType = ptInput
      end
      item
        Name = 'POP_ID'
        ParamType = ptInput
      end
      item
        Name = 'OBROKI'
        ParamType = ptInput
      end
      item
        Name = 'SM_Z'
        ParamType = ptInput
      end
      item
        Name = 'SM_K'
        ParamType = ptInput
      end
      item
        Name = 'SM_V'
        ParamType = ptInput
      end
      item
        Name = 'P_ID'
        ParamType = ptInput
      end
      item
        Name = 'DATOD'
        ParamType = ptInput
      end>
  end
  object sqlInsertPodaljsaj14102025: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'INSERT INTO PREMESTITEV'
      
        '(PRIJAVA_ID, PREMESTITEV_ID, OBRAT_ID, VRSTA_PROSTORA, TIP_PROST' +
        'OR_ID,'
      
        ' PROSTOR_ID, STATUS, DAT_ZAC, DAT_KON, VRSTA_STORITVE, STORITEV_' +
        'ID, CENIK_AI, CENA_SIT, CENA_VLT, PAKET_DS,'
      
        ' JEZIKOVNA_SKUPINA, VALUTA_ID, POPUST_ID, POPUST_ODS, AG_POPUST_' +
        'ID, AG_POPUST_ODS,'
      ' PRIJAVLJEN, KOLICINA, IZPIS_DANE, NAC_OBR_STORITEV, POGODBA_ID,'
      
        ' OSEBA_ID, OBLIKA_STORITVE, OBROKI, DIETA_ID, KUHINJA_ID, KUHINJ' +
        'A_ID_K, KUHINJA_ID_V, RECEPTOR_ID )'
      ' select    P.PRIJAVA_ID, rownum + :Zap_Id,'
      '           P.OBRAT_ID,'
      '           P.VRSTA_PROSTORA,'
      '           P.TIP_PROSTOR_ID,'
      '           P.PROSTOR_ID,'
      '           case when DATUM.DATUM < :DatObr then '#39'N'#39
      '                when DATUM.DATUM > :DatObr then '#39'B'#39
      '                else '#39'A'#39' end STATUS,'
      '           DATUM.DATUM,'
      '           DATUM.DATUM+1,'
      '           P.VRSTA_STORITVE,'
      '           P.STORITEV_ID,'
      
        '           coalesce(CD.CENIK_AI,CENIK.CENIK_AI,P.CENIK_AI) as CE' +
        'NIK_AI,'
      
        '           case when P.VRSTA_STORITVE=3 AND :FiksCena='#39'D'#39' then P' +
        '.CENA_SIT else'
      
        '           ((coalesce(CD.CENA_IZHODNA,case when (mod(to_char(DAT' +
        'UM.DATUM, '#39'J'#39'), 7) + 1 in (5,6)) OR (PRAZ.DATUM is not null)'
      
        '                                         then case when CENIK_VR' +
        '.CENA2=0 then CENIK_VR.CENA else CENIK_VR.CENA2 end / coalesce(C' +
        'S.KOLICINA,1)'
      
        '                                         else CENIK_VR.CENA / co' +
        'alesce(CS.KOLICINA,1)'
      '                                         end)'
      '           )'
      
        '           * ((100-P.AG_POPUST_ODS) / 100) * ((100-P.POPUST_ODS)' +
        ' / 100)) - :Korekcija_cene end as CENA_SIT,'
      '           CENA_VLT,'
      '           0.0 as PAKET_DS,'
      '           JEZIKOVNA_SKUPINA,'
      '           P.VALUTA_ID,'
      '           P.POPUST_ID,'
      '           P.POPUST_ODS,'
      '           P.AG_POPUST_ID,'
      '           P.AG_POPUST_ODS,'
      '           P.PRIJAVLJEN,'
      '           P.KOLICINA,'
      '           P.IZPIS_DANE,'
      '           P.NAC_OBR_STORITEV,'
      '           P.POGODBA_ID,'
      '           P.OSEBA_ID,'
      '           P.OBLIKA_STORITVE,'
      '           P.OBROKI,'
      '           P.DIETA_ID,'
      '           P.KUHINJA_ID,'
      '           P.KUHINJA_ID_K,'
      '           P.KUHINJA_ID_V,'
      '           :Oseba_Id'
      '  from PREMESTITEV P'
      
        '       inner join DATUM on DATUM.DATUM between P.DAT_KON and :Da' +
        'tDo'
      '       inner join CENIK CC on CC.CENIK_AI = P.CENIK_AI'
      
        '       left outer join CENIK on DATUM.DATUM between CENIK.DAT_VE' +
        'LJ_OD and CENIK.DAT_VELJ_DO'
      '                       and CENIK.POGODBA_ID = P.POGODBA_ID'
      '                       and CENIK.OBRAT_ID = P.OBRAT_ID'
      
        '                       and CENIK.VRSTA_STORITVE = P.VRSTA_STORIT' +
        'VE'
      '                       and CENIK.STORITEV_ID = P.STORITEV_ID'
      
        '       inner join CENIK_VR on CENIK_VR.SES_CENIK_AI = coalesce(C' +
        'ENIK.CENIK_AI,CC.CENIK_AI)'
      '                          and CENIK_VR.VALUTA_ID = P.VALUTA_ID'
      
        '       left outer join CENIK_SEST CS ON CS.CENIK_AI = coalesce(C' +
        'ENIK.CENIK_AI,CC.CENIK_AI)'
      '                                    and CS.VRSTA_STORITVE = 1'
      
        '       left outer join CENIK_DNEVNI CD on CD.POGODBA_ID = P.POGO' +
        'DBA_ID'
      
        '                                     and CD.OBRAT_ID = P.OBRAT_I' +
        'D'
      
        '                                     and CD.VRSTA_STORITVE = P.V' +
        'RSTA_STORITVE'
      
        '                                     and CD.STORITEV_ID = P.STOR' +
        'ITEV_ID'
      
        '                                     and CD.VALUTA_ID = P.VALUTA' +
        '_ID'
      '                                     and CD.DATUM = DATUM.DATUM'
      
        '                                     and (CD.TIP_PROSTOR_ID=P.TI' +
        'P_PROSTOR_ID or CD.TIP_PROSTOR_ID=0)'
      '       left outer join PRAZNIKI PRAZ on PRAZ.DATUM = DATUM.DATUM'
      
        '                                    and coalesce(PRAZ.OBRACUN_OD' +
        'BITKA,0) = 1'
      
        '                                    and (PRAZ.OBRAT_ID = coalesc' +
        'e(CENIK.CENIK_AI,CC.CENIK_AI) OR PRAZ.OBRAT_ID is null)'
      'WHERE P.PREMESTITEV_ID=:Pr_Id'
      '    AND P.PRIJAVA_ID=:P_Id')
    Left = 592
    Top = 498
    ParamData = <
      item
        Name = 'ZAP_ID'
        ParamType = ptInput
      end
      item
        Name = 'DATOBR'
        ParamType = ptInput
      end
      item
        Name = 'FIKSCENA'
        ParamType = ptInput
      end
      item
        Name = 'KOREKCIJA_CENE'
        ParamType = ptInput
      end
      item
        Name = 'OSEBA_ID'
        ParamType = ptInput
      end
      item
        Name = 'DATDO'
        ParamType = ptInput
      end
      item
        Name = 'PR_ID'
        ParamType = ptInput
      end
      item
        Name = 'P_ID'
        ParamType = ptInput
      end>
  end
end
