object dmStor_Cenik: TdmStor_Cenik
  OnCreate = dmStor_CenikCreate
  Left = 435
  Top = 155
  Height = 285
  Width = 361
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
    SearchDialog.SearchCharHint = 'Vpiai znak za iskanje'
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
    BtnOKCaption = '&OK'
    BtnCancelCaption = 'Cancel'
    CheckBoxInGridStyle = cbStyleAuto
    VersionInfoPower = '4.04'
    FilterMemoSize = 65536
    DialogFontStyle = []
    RegistrationNo = '1538C91CD4785DD1'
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
      'select CENIK_SEST.*,STORITEV.TARIFA_ID from CENIK_SEST,STORITEV'
      'where CENIK_SEST.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE'
      '  and CENIK_SEST.STORITEV_ID = STORITEV.STORITEV_ID'
      '  and CENIK_SEST.CENIK_AI = :CenikAi'
      '  and CENIK_SEST.VRSTA_STORITVE >= :OdVrste'
      '  and CENIK_SEST.VRSTA_STORITVE <= :DoVrste')
    Params.Data = {
      010003000743656E696B416900030400000000000000074F6456727374650003
      040000000000000007446F567273746500030400000000000000}
    Left = 32
    Top = 24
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
  end
  object sqlDnevniCenik: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      
        'select CENIK.NAZIV, CENIK.STORITEV_ID, CENIK.VRSTA_STORITVE, CEN' +
        'IK.CENIK_AI,'
      
        '       VRSTA_STORITVE.NAZIV as NazivVrste, CENIK_VR.CENA as Cena' +
        'Storitve, VALUTA.OZNAKA, CENIK_VR.VALUTA_ID'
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
    Params.Data = {
      010005000656616C75746100030400C102000000010656616C75746100030400
      C1020000000107506F676F646261000304003F420F000001054F627261740003
      040001000000000105446174756D000B08000000E28C80A8CC420001}
    ValidateWithMask = True
    Left = 280
    Top = 72
    object sqlDnevniCenikNAZIV: TStringField
      DisplayLabel = 'Naziv storitve'
      DisplayWidth = 40
      FieldName = 'NAZIV'

      Size = 30
    end
    object sqlDnevniCenikSTORITEV_ID: TFloatField
      DisplayLabel = '`ifra'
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
    object sqlDnevniCenikVRSTA_STORITVE: TFloatField
      FieldName = 'VRSTA_STORITVE'

      Visible = False
    end
    object sqlDnevniCenikCENIK_AI: TFloatField
      FieldName = 'CENIK_AI'

      Visible = False
    end
    object sqlDnevniCenikVALUTA_ID: TFloatField
      FieldName = 'VALUTA_ID'

    end
  end
  object ListaCenika: TwwLookupDialog
    Selected.Strings = (
      'NAZIV'#9'40'#9'Naziv storitve'
      'STORITEV_ID'#9'10'#9'`ifra'
      'NAZIVVRSTE'#9'15'#9'Vrsta'
      'CENASTORITVE'#9'10'#9'Cena'
      'OZNAKA'#9'6'#9'Valuta')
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
    Left = 280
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
      'from PRAZNIKI,'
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
      '       '#9'                and DAT_VELJ_OD < :DatOd)'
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
      'select distinct Trunc(DATUM_URA) DATUM,'
      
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
      ') P, EVENTDANURA'
      'where Trunc(DATUM_URA) > :DatOd AND Trunc(DATUM_URA) <= :DatDo'
      ') DAT'
      ')'
      'where Mod(RN,KOLICINA)=0'
      ') D'
      'where D.DATUM BETWEEN C.DAT_VELJ_OD AND C.DAT_VELJ_DO'
      '  and D.DATUM = PRAZNIKI.DATUM(+)'
      ')'
      '')
    Params.Data = {
      01001D000656696B656E640000000005446174446F000904005A950A00000005
      4461744F64000904005A950A000000054F627261740003040000000000000005
      5672737461000304000000000000000453746F72000304000000000000000356
      616C00030400000000000000054F627261740003040000000000000005567273
      7461000304000000000000000453746F72000304000000000000000356616C00
      030400000000000000054461744F64000904005A950A000000054F6272617400
      030400000000000000055672737461000304000000000000000453746F720003
      04000000000000000356616C00030400000000000000054461744F6400090400
      5A950A00000005446174446F000904005A950A000000054F6272617400030400
      000000000000055672737461000304000000000000000453746F720003040000
      00000000000356616C00030400000000000000054461744F64000904005A950A
      00000005446174446F000904005A950A00000004435F41690003040000000000
      00000453746F720003040000000000000004435F416900030400000000000000
      054461744F64000904005A950A00000005446174446F000904005A950A000000}
    Left = 36
    Top = 144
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
    Params.Data = {
      01000800054F627261740000000005446174446F00000000054461744F640000
      0000094D6178506F6743656E00000000054F627261740000000005446174446F
      00000000054461744F6400000000094D6178506F6743656E00000000}
    ValidateWithMask = True
    Left = 280
    Top = 175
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
    Params.Data = {01000100054F6272617400030400000000000000}
    Left = 132
    Top = 138
    object sqlSM_KategorKATEGORIJA_ID: TFloatField
      FieldName = 'KATEGORIJA_ID'

    end
    object sqlSM_KategorSTROSKOVNO_MESTO: TFloatField
      FieldName = 'STROSKOVNO_MESTO'

    end
  end
end
