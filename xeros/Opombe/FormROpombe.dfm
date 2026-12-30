object frmROpombe: TfrmROpombe
  Left = 0
  Top = 0
  Caption = 'Opombe'
  ClientHeight = 748
  ClientWidth = 739
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  KeyPreview = True
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  OnKeyDown = FormKeyDown
  TextHeight = 13
  object pnlAplikacija: TPanel
    Left = 0
    Top = 0
    Width = 739
    Height = 713
    Align = alClient
    Caption = 'Opombe'
    TabOrder = 0
    object Splitter1: TSplitter
      Left = 227
      Top = 1
      Width = 8
      Height = 711
      Color = clInactiveCaption
      ParentColor = False
      ExplicitLeft = 233
      ExplicitHeight = 588
    end
    object pnlTest: TPanel
      Left = 1
      Top = 1
      Width = 226
      Height = 711
      Align = alLeft
      TabOrder = 0
      object Label3: TLabel
        Left = 8
        Top = 8
        Width = 59
        Height = 13
        Caption = 'Tip opombe:'
      end
      object Label4: TLabel
        Left = 53
        Top = 32
        Width = 15
        Height = 13
        Caption = 'ID:'
      end
      object imgLocked: TImage
        Left = 115
        Top = 200
        Width = 16
        Height = 16
        Picture.Data = {
          0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
          0000001008060000001FF3FF61000000017352474200AECE1CE9000000046741
          4D410000B18F0BFC6105000000097048597300000B1100000B11017F645F9100
          00014849444154384FAD923D2F05411486774542A752E8763B898644EBA34424
          54F80974A2A7524A243A95FA6AE4464114425488AF4E22D99528D4120515CF3B
          CE1DB3B304893779EE999D39E7DD33676FF26FCAF3DC56DF2BCBB25A5E9B7E6C
          F39638AA452CF653584DD3F499C7FB30CF199465A9300F8DD844C5840D98D423
          2CC096BA919C8184C9116116BC49503C043DD00717D00D4E4AA8C88A1B20B357
          5883091800ED3FC22E2F5C267E76D0927532074DE88061F69E8857A0E2635801
          A7AF3A88DB562727C6392C62F84674AA1804C5833006FDB00D3279E12B9C1645
          E18B257F059BEA3AB8626BFB1AD4B6AED319174BDE0077BD6D0A5C31DD74B1DE
          07DD59FBB54F2C85431C8766547C06BAB3063B0335133F030E0E0997D00ED3B0
          034BE1C0C81921B89998E98701070A0F700707B007372411AA32934DE8AD9CB7
          FE9ABFD15F727F5092BC03D68A700B667FB1C30000000049454E44AE426082}
      end
      object btnOpombe: TButton
        Left = 8
        Top = 57
        Width = 212
        Height = 25
        Caption = 'Prika'#382'i Opombe'
        ImageIndex = 0
        TabOrder = 3
        OnClick = btnOpombeClick
      end
      object edTip: TEdit
        Left = 73
        Top = 5
        Width = 65
        Height = 21
        TabOrder = 0
        Text = '3'
      end
      object edTipID: TEdit
        Left = 74
        Top = 30
        Width = 65
        Height = 21
        TabOrder = 1
        Text = '366443'
      end
      object edTipID_ID: TEdit
        Left = 145
        Top = 30
        Width = 40
        Height = 21
        TabOrder = 2
      end
    end
    object pnlCtrlOpombeMain: TPanel
      Left = 235
      Top = 1
      Width = 503
      Height = 711
      Align = alClient
      BevelOuter = bvNone
      TabOrder = 1
      Visible = False
      OnEnter = pnlCtrlOpombeMainEnter
      OnExit = pnlCtrlOpombeMainEnter
      OnResize = pnlCtrlOpombeMainResize
      object pnlOpombeGrid: TPanel
        Left = 0
        Top = 109
        Width = 503
        Height = 602
        Align = alClient
        AutoSize = True
        TabOrder = 4
        object grdOpomba: TcxGrid
          Left = 1
          Top = 1
          Width = 501
          Height = 600
          Align = alClient
          BevelOuter = bvNone
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 0
          LookAndFeel.NativeStyle = True
          LookAndFeel.ScrollbarMode = sbmClassic
          object grdOpomba_cv: TcxGridDBCardView
            OnDblClick = grdOpomba_cvDblClick
            Navigator.Buttons.CustomButtons = <>
            Navigator.Buttons.First.Visible = True
            Navigator.Buttons.PriorPage.Visible = True
            Navigator.Buttons.Prior.Visible = True
            Navigator.Buttons.Next.Visible = True
            Navigator.Buttons.NextPage.Visible = True
            Navigator.Buttons.Last.Visible = True
            Navigator.Buttons.Insert.Visible = True
            Navigator.Buttons.Append.Visible = False
            Navigator.Buttons.Delete.Visible = True
            Navigator.Buttons.Edit.Visible = True
            Navigator.Buttons.Post.Visible = True
            Navigator.Buttons.Cancel.Visible = True
            Navigator.Buttons.Refresh.Visible = True
            Navigator.Buttons.SaveBookmark.Visible = True
            Navigator.Buttons.GotoBookmark.Visible = True
            Navigator.Buttons.Filter.Visible = True
            FilterBox.Visible = fvNever
            ScrollbarAnnotations.CustomAnnotations = <>
            OnCustomDrawCell = grdOpomba_cvCustomDrawCell
            OnFocusedRecordChanged = grdOpomba_cvFocusedRecordChanged
            DataController.DataSource = dmROpombe.dsHISOpomba
            DataController.DetailKeyFieldNames = 'None selected'
            DataController.KeyFieldNames = 'AI'
            DataController.Summary.DefaultGroupSummaryItems = <>
            DataController.Summary.FooterSummaryItems = <>
            DataController.Summary.SummaryGroups = <>
            LayoutDirection = ldVertical
            OptionsBehavior.CellHints = True
            OptionsCustomize.CardExpanding = True
            OptionsCustomize.RowFiltering = False
            OptionsData.Deleting = False
            OptionsData.Inserting = False
            OptionsSelection.HideFocusRectOnExit = False
            OptionsView.CellEndEllipsis = True
            OptionsView.FocusRect = False
            OptionsView.NoDataToDisplayInfoText = '<Nobena opomba ne obstaja>'
            OptionsView.CaptionSeparator = #0
            OptionsView.CardAutoWidth = True
            OptionsView.CardBorderWidth = 2
            OptionsView.CardIndent = 2
            OptionsView.CardWidth = 400
            OptionsView.SeparatorWidth = 1
            OptionsView.ShowRowFilterButtons = sfbWhenSelected
            RowLayout = rlVertical
            object grdOpomba_cvAI: TcxGridDBCardViewRow
              DataBinding.FieldName = 'AI'
              Visible = False
              Options.ShowCaption = False
              Position.BeginsLayer = True
            end
            object grdOpomba_cvGLAVA1: TcxGridDBCardViewRow
              DataBinding.FieldName = 'GLAVA1'
              PropertiesClassName = 'TcxTextEditProperties'
              Kind = rkCaption
              Options.Editing = False
              Options.Filtering = False
              Options.Moving = False
              Options.ShowCaption = False
              Position.BeginsLayer = False
              IsCaptionAssigned = True
            end
            object grdOpomba_cvINFO1: TcxGridDBCardViewRow
              DataBinding.FieldName = 'INFO_1'
              Visible = False
              Options.Editing = False
              Options.Focusing = False
              Options.Moving = False
              Options.ShowCaption = False
              Position.BeginsLayer = False
              IsCaptionAssigned = True
            end
            object grdOpomba_cvINFO2: TcxGridDBCardViewRow
              DataBinding.FieldName = 'INFO_2'
              Options.Editing = False
              Options.Focusing = False
              Options.Moving = False
              Options.ShowCaption = False
              Position.BeginsLayer = False
              IsCaptionAssigned = True
            end
            object grdOpomba_cvINFO3: TcxGridDBCardViewRow
              DataBinding.FieldName = 'INFO_3'
              Options.Editing = False
              Options.Filtering = False
              Options.Focusing = False
              Options.Moving = False
              Options.ShowCaption = False
              Position.BeginsLayer = False
            end
            object grdOpomba_cvINFO4: TcxGridDBCardViewRow
              DataBinding.FieldName = 'INFO_4'
              PropertiesClassName = 'TcxLabelProperties'
              Options.Editing = False
              Options.Filtering = False
              Options.Focusing = False
              Options.Moving = False
              Options.ShowCaption = False
              Position.BeginsLayer = False
              Styles.Content = styleOpombaGlava
            end
            object grdOpomba_cvOPOMBA_CAPTION: TcxGridDBCardViewRow
              DataBinding.FieldName = 'OPOMBA_CAPTION'
              Options.Editing = False
              Options.Filtering = False
              Options.Focusing = False
              Options.Moving = False
              Options.ShowCaption = False
              Position.BeginsLayer = False
              Styles.Content = styleOpombaGlava
              IsCaptionAssigned = True
            end
            object grdOpomba_cvOPOMBA: TcxGridDBCardViewRow
              DataBinding.FieldName = 'OPOMBA'
              PropertiesClassName = 'TcxMemoProperties'
              Properties.ScrollBars = ssVertical
              Options.Filtering = False
              Options.Moving = False
              Options.ShowCaption = False
              Position.BeginsLayer = False
              Position.LineCount = 8
              IsCaptionAssigned = True
            end
            object grdOpomba_cvIZVOR_BARVA: TcxGridDBCardViewRow
              DataBinding.FieldName = 'IZVOR_BARVA'
              Visible = False
              Position.BeginsLayer = False
            end
            object grdOpomba_cvZA_BRANJE: TcxGridDBCardViewRow
              DataBinding.FieldName = 'ZA_BRANJE'
              Visible = False
              Position.BeginsLayer = False
            end
            object grdOpomba_cvOSEBA_ID: TcxGridDBCardViewRow
              DataBinding.FieldName = 'OSEBA_ID'
              Visible = False
              Position.BeginsLayer = False
            end
            object grdOpomba_cvSPREMENIL_OSEBA_ID: TcxGridDBCardViewRow
              DataBinding.FieldName = 'SPREMENIL_OSEBA_ID'
              Visible = False
              Position.BeginsLayer = False
            end
          end
          object grdOpomba_lv: TcxGridLevel
            GridView = grdOpomba_cv
          end
        end
      end
      object pnlOpombeKontrole: TPanel
        Left = 0
        Top = 0
        Width = 503
        Height = 30
        Align = alTop
        BevelOuter = bvNone
        TabOrder = 0
        object gpKontrole: TGridPanel
          Left = 0
          Top = 0
          Width = 503
          Height = 30
          Align = alClient
          ColumnCollection = <
            item
              Value = 16.064257028112440000
            end
            item
              Value = 16.064257028112440000
            end
            item
              Value = 16.064257028112460000
            end
            item
              Value = 51.807228915662660000
            end>
          ControlCollection = <
            item
              Column = 3
              Control = DBNavROpomba
              Row = 0
            end
            item
              Column = 0
              Control = btnODodaj
              Row = 0
            end
            item
              Column = 1
              Control = btnOUredi
              Row = 0
            end
            item
              Column = 2
              Control = btnOBrisi
              Row = 0
            end>
          RowCollection = <
            item
              Value = 100.000000000000000000
            end>
          TabOrder = 0
          object DBNavROpomba: TDBNavigator
            AlignWithMargins = True
            Left = 243
            Top = 2
            Width = 258
            Height = 26
            Margins.Left = 1
            Margins.Top = 1
            Margins.Right = 1
            Margins.Bottom = 1
            DataSource = dmROpombe.dsHISOpomba
            VisibleButtons = [nbFirst, nbPrior, nbNext, nbLast, nbRefresh]
            Align = alClient
            TabOrder = 3
            TabStop = True
          end
          object btnODodaj: TButton
            AlignWithMargins = True
            Left = 2
            Top = 2
            Width = 78
            Height = 26
            Margins.Left = 1
            Margins.Top = 1
            Margins.Right = 1
            Margins.Bottom = 1
            Align = alClient
            Caption = 'Dodaj'
            ImageIndex = 5
            ImageMargins.Left = 1
            Images = ilNaborIkon
            TabOrder = 0
            OnClick = btnODodajClick
          end
          object btnOUredi: TButton
            Tag = 1
            AlignWithMargins = True
            Left = 82
            Top = 2
            Width = 79
            Height = 26
            Margins.Left = 1
            Margins.Top = 1
            Margins.Right = 1
            Margins.Bottom = 1
            Align = alClient
            Caption = 'Uredi'
            ImageIndex = 6
            ImageMargins.Left = 1
            Images = ilNaborIkon
            TabOrder = 1
            OnClick = btnODodajClick
          end
          object btnOBrisi: TButton
            AlignWithMargins = True
            Left = 163
            Top = 2
            Width = 78
            Height = 26
            Margins.Left = 1
            Margins.Top = 1
            Margins.Right = 1
            Margins.Bottom = 1
            Align = alClient
            Caption = 'Bri'#353'i'
            ImageIndex = 7
            ImageMargins.Left = 1
            Images = ilNaborIkon
            TabOrder = 2
            OnClick = btnOBrisiClick
          end
        end
      end
      object pnlTools: TPanel
        Left = 0
        Top = 84
        Width = 503
        Height = 25
        Align = alTop
        BevelOuter = bvNone
        TabOrder = 3
        object gpTools: TGridPanel
          Left = 0
          Top = 0
          Width = 503
          Height = 25
          Align = alClient
          ColumnCollection = <
            item
              SizeStyle = ssAbsolute
              Value = 70.000000000000000000
            end
            item
              Value = 66.666666666666660000
            end
            item
              SizeStyle = ssAbsolute
              Value = 30.000000000000000000
            end
            item
              SizeStyle = ssAbsolute
              Value = 30.000000000000000000
            end
            item
              Value = 33.333333333333340000
            end
            item
              SizeStyle = ssAbsolute
              Value = 90.000000000000000000
            end
            item
              SizeStyle = ssAbsolute
              Value = 25.000000000000000000
            end>
          ControlCollection = <
            item
              Column = 1
              Control = edSearch
              Row = 0
            end
            item
              Column = 0
              Control = Label1
              Row = 0
            end
            item
              Column = 2
              Control = btSearch
              Row = 0
            end
            item
              Column = 3
              Control = btSearchReset
              Row = 0
            end
            item
              Column = 4
              Control = lblFilterInfo
              Row = 0
            end
            item
              Column = 6
              Control = sbCondensedView
              Row = 0
            end
            item
              Column = 5
              Control = pnlMinusDni
              Row = 0
            end>
          Padding.Right = 3
          RowCollection = <
            item
              Value = 100.000000000000000000
            end>
          TabOrder = 0
          object edSearch: TEdit
            Left = 71
            Top = 1
            Width = 166
            Height = 23
            Align = alClient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 0
            Text = 'edSearch'
            ExplicitHeight = 24
          end
          object Label1: TLabel
            Left = 1
            Top = 1
            Width = 67
            Height = 23
            Align = alClient
            Caption = ' Iskalni niz:'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            Layout = tlCenter
            ExplicitWidth = 63
            ExplicitHeight = 13
          end
          object btSearch: TButton
            Left = 240
            Top = 1
            Width = 27
            Height = 23
            Align = alClient
            ImageIndex = 19
            ImageMargins.Left = 2
            Images = ilNaborIkon
            TabOrder = 1
            OnClick = btSearchClick
          end
          object btSearchReset: TButton
            Left = 270
            Top = 1
            Width = 27
            Height = 23
            Align = alClient
            ImageIndex = 24
            ImageMargins.Left = 2
            Images = ilNaborIkon
            TabOrder = 2
            OnClick = btSearchResetClick
          end
          object lblFilterInfo: TLabel
            Left = 300
            Top = 1
            Width = 81
            Height = 23
            Align = alClient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -9
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            Layout = tlCenter
            ExplicitWidth = 3
            ExplicitHeight = 11
          end
          object sbCondensedView: TSpeedButton
            Left = 474
            Top = 1
            Width = 22
            Height = 23
            Hint = 'Skr'#269'i/raz'#353'iri pogled'
            Align = alClient
            AllowAllUp = True
            GroupIndex = 1
            Glyph.Data = {
              36100000424D3610000000000000360000002800000040000000100000000100
              2000000000000010000000000000000000000000000000000000000000000000
              0000000000000000000000000000B8824DFFB8824DFFB8824DFFB8824DFFB882
              4DFFB8824DFFB8824DFF00000000000000000000000000000000000000000000
              0000000000000000000029292950848484FF848484FF848484FF848484FF8484
              84FF848484FF848484FF29292950000000000000000000000000000000000000
              0000000000000000000000000000B8824DFFB8824DFFB8824DFFB8824DFFB882
              4DFFB8824DFFB8824DFF00000000000000000000000000000000000000008484
              84FF848484FF848484FF848484FF848484FF848484FF848484FF848484FF8484
              84FF848484FF848484FF848484FF848484FF848484FF848484FF000000000000
              00000000000000000000000000003827174DB8824DFFB8824DFFB8824DFFB882
              4DFFB8824DFF3827174D00000000000000000000000000000000000000000000
              000000000000000000000C0C0C1876726FDE848484FF848484FF848484FF8484
              84FF848484FF76726FDE0C0C0C18000000000000000000000000000000000000
              00000000000000000000000000003827174DB8824DFFB8824DFFB8824DFFB882
              4DFFB8824DFF3827174D00000000000000000000000000000000000000008484
              84FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEAD9C9FFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF848484FF000000000000
              0000000000000000000000000000000000003827174DB8824DFFB8824DFFB882
              4DFF3827174D0000000000000000000000000000000000000000000000000000
              00000000000000000000000000000C0C0C1876726FDE848484FF848484FF8484
              84FF76726FDE0C0C0C1800000000000000000000000000000000000000000000
              0000000000000000000000000000000000003827174DB8824DFFB8824DFFB882
              4DFF3827174D0000000000000000000000000000000000000000000000008484
              84FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEAD9C9FFB8824DFFEAD9
              C9FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF848484FF000000000000
              000000000000000000000000000000000000000000003827174DB8824DFF3827
              174D000000000000000000000000000000000000000000000000000000000000
              0000000000000000000000000000000000000C0C0C1876726FDE848484FF7672
              6FDE0C0C0C180000000000000000000000000000000000000000000000000000
              000000000000000000000000000000000000000000003827174DB8824DFF3827
              174D000000000000000000000000000000000000000000000000000000008484
              84FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEAD9C9FFB8824DFFB8824DFFB882
              4DFFEAD9C9FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF848484FF000000000000
              00000000000000000000000000000000000000000000000000003827174D0000
              0000000000000000000000000000000000000000000000000000000000000000
              000000000000000000000000000000000000000000000C0C0C1869635EC10C0C
              0C18000000000000000000000000000000000000000000000000000000000000
              00000000000000000000000000000000000000000000000000003827174D0000
              0000000000000000000000000000000000000000000000000000000000008484
              84FFFFFFFFFFFFFFFFFFFFFFFFFFEAD9C9FFB8824DFFB8824DFFB8824DFFB882
              4DFFB8824DFFEAD9C9FFFFFFFFFFFFFFFFFFFFFFFFFF848484FF000000008484
              84FF848484FF848484FF848484FF848484FF848484FF848484FF848484FF8484
              84FF848484FF848484FF848484FF848484FF848484FF848484FF000000008484
              84FF848484FF848484FF848484FF848484FF848484FF848484FF848484FF8484
              84FF848484FF848484FF848484FF848484FF848484FF848484FF000000008484
              84FF848484FF848484FF848484FF848484FF848484FF848484FF848484FF8484
              84FF848484FF848484FF848484FF848484FF848484FF848484FF000000008484
              84FFFFFFFFFFFFFFFFFFFFFFFFFFB8824DFFB8824DFFB8824DFFB8824DFFB882
              4DFFB8824DFFB8824DFFFFFFFFFFFFFFFFFFFFFFFFFF848484FF000000008484
              84FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF848484FF000000008484
              84FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF848484FF000000008484
              84FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF848484FF000000008484
              84FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF848484FF000000008484
              84FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF848484FF000000008484
              84FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF848484FF000000008484
              84FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF848484FF000000008484
              84FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF848484FF000000008484
              84FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF848484FF000000008484
              84FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF848484FF000000008484
              84FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF848484FF000000008484
              84FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF848484FF000000008484
              84FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF848484FF000000008484
              84FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF848484FF000000008484
              84FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF848484FF000000008484
              84FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF848484FF000000008484
              84FF848484FF848484FF848484FF848484FF848484FF848484FF848484FF8484
              84FF848484FF848484FF848484FF848484FF848484FF848484FF000000008484
              84FF848484FF848484FF848484FF848484FF848484FF848484FF848484FF8484
              84FF848484FF848484FF848484FF848484FF848484FF848484FF000000008484
              84FF848484FF848484FF848484FF848484FF848484FF848484FF848484FF8484
              84FF848484FF848484FF848484FF848484FF848484FF848484FF000000008484
              84FFFFFFFFFFFFFFFFFFFFFFFFFFB8824DFFB8824DFFB8824DFFB8824DFFB882
              4DFFB8824DFFB8824DFFFFFFFFFFFFFFFFFFFFFFFFFF848484FF000000000000
              00000000000000000000000000000000000000000000000000003827174D0000
              0000000000000000000000000000000000000000000000000000000000000000
              000000000000000000000000000000000000000000000C0C0C1869635EC10C0C
              0C18000000000000000000000000000000000000000000000000000000000000
              00000000000000000000000000000000000000000000000000003827174D0000
              0000000000000000000000000000000000000000000000000000000000008484
              84FFFFFFFFFFFFFFFFFFFFFFFFFFEAD9C9FFB8824DFFB8824DFFB8824DFFB882
              4DFFB8824DFFEAD9C9FFFFFFFFFFFFFFFFFFFFFFFFFF848484FF000000000000
              000000000000000000000000000000000000000000003827174DB8824DFF3827
              174D000000000000000000000000000000000000000000000000000000000000
              0000000000000000000000000000000000000C0C0C1876726FDE848484FF7672
              6FDE0C0C0C180000000000000000000000000000000000000000000000000000
              000000000000000000000000000000000000000000003827174DB8824DFF3827
              174D000000000000000000000000000000000000000000000000000000008484
              84FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEAD9C9FFB8824DFFB8824DFFB882
              4DFFEAD9C9FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF848484FF000000000000
              0000000000000000000000000000000000003827174DB8824DFFB8824DFFB882
              4DFF3827174D0000000000000000000000000000000000000000000000000000
              00000000000000000000000000000C0C0C1876726FDE848484FF848484FF8484
              84FF76726FDE0C0C0C1800000000000000000000000000000000000000000000
              0000000000000000000000000000000000003827174DB8824DFFB8824DFFB882
              4DFF3827174D0000000000000000000000000000000000000000000000008484
              84FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEAD9C9FFB8824DFFEAD9
              C9FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF848484FF000000000000
              00000000000000000000000000003827174DB8824DFFB8824DFFB8824DFFB882
              4DFFB8824DFF3827174D00000000000000000000000000000000000000000000
              000000000000000000000C0C0C1876726FDE848484FF848484FF848484FF8484
              84FF848484FF76726FDE0C0C0C18000000000000000000000000000000000000
              00000000000000000000000000003827174DB8824DFFB8824DFFB8824DFFB882
              4DFFB8824DFF3827174D00000000000000000000000000000000000000008484
              84FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEAD9C9FFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF848484FF000000000000
              0000000000000000000000000000B8824DFFB8824DFFB8824DFFB8824DFFB882
              4DFFB8824DFFB8824DFF00000000000000000000000000000000000000000000
              0000000000000000000029292950848484FF848484FF848484FF848484FF8484
              84FF848484FF848484FF29292950000000000000000000000000000000000000
              0000000000000000000000000000B8824DFFB8824DFFB8824DFFB8824DFFB882
              4DFFB8824DFFB8824DFF00000000000000000000000000000000000000008484
              84FF848484FF848484FF848484FF848484FF848484FF848484FF848484FF8484
              84FF848484FF848484FF848484FF848484FF848484FF848484FF}
            NumGlyphs = 4
            ParentShowHint = False
            ShowHint = True
            Spacing = 0
            OnClick = sbCondensedViewClick
            ExplicitLeft = 466
            ExplicitWidth = 31
            ExplicitHeight = 22
          end
          object pnlMinusDni: TPanel
            Left = 384
            Top = 1
            Width = 87
            Height = 23
            Align = alClient
            AutoSize = True
            BevelOuter = bvNone
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 3
            object Label6: TLabel
              Left = 3
              Top = 5
              Width = 37
              Height = 13
              Caption = 'Danes -'
            end
            object Label7: TLabel
              Left = 70
              Top = 5
              Width = 14
              Height = 13
              Caption = 'dni'
            end
            object edMinusDni: TEdit
              Left = 42
              Top = 1
              Width = 25
              Height = 21
              NumbersOnly = True
              TabOrder = 0
              Text = '0'
              OnExit = edMinusDniExit
            end
          end
        end
      end
      object pnlPrikaziTipOpombe: TPanel
        Left = 0
        Top = 57
        Width = 503
        Height = 27
        Align = alTop
        BevelOuter = bvNone
        TabOrder = 2
        object grdTipOpombe: TGridPanel
          Left = 0
          Top = 0
          Width = 503
          Height = 27
          Align = alClient
          ColumnCollection = <
            item
              SizeStyle = ssAbsolute
              Value = 70.000000000000000000
            end
            item
              Value = 100.000000000000000000
            end>
          ControlCollection = <
            item
              Column = 0
              Control = Label2
              Row = 0
            end
            item
              Column = 1
              Control = cmbTipiOpomb
              Row = 0
            end>
          Padding.Right = 3
          RowCollection = <
            item
              Value = 100.000000000000000000
            end>
          TabOrder = 0
          object Label2: TLabel
            Left = 1
            Top = 1
            Width = 67
            Height = 25
            Align = alClient
            Caption = ' Prejemniki:'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            Layout = tlCenter
            ExplicitHeight = 13
          end
          object cmbTipiOpomb: TDBLookupComboBox
            Left = 71
            Top = 1
            Width = 425
            Height = 24
            Align = alClient
            DropDownRows = 10
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            KeyField = 'TIP_ID'
            ListField = 'NAZIV'
            ListSource = dmROpombe.dsSelectedOpombeTipiAll
            ParentFont = False
            TabOrder = 0
            OnCloseUp = cmbTipiOpombCloseUp
          end
        end
      end
      object pnlPrikaziVir: TPanel
        Left = 0
        Top = 30
        Width = 503
        Height = 27
        Align = alTop
        BevelOuter = bvNone
        TabOrder = 1
        object grdVirOpombe: TGridPanel
          Left = 0
          Top = 0
          Width = 503
          Height = 27
          Align = alClient
          ColumnCollection = <
            item
              SizeStyle = ssAbsolute
              Value = 70.000000000000000000
            end
            item
              Value = 100.000000000000000000
            end>
          ControlCollection = <
            item
              Column = 0
              Control = Label5
              Row = 0
            end
            item
              Column = 1
              Control = cbVirOpombe
              Row = 0
            end>
          Padding.Right = 3
          RowCollection = <
            item
              Value = 100.000000000000000000
            end>
          TabOrder = 0
          object Label5: TLabel
            Left = 1
            Top = 1
            Width = 67
            Height = 25
            Align = alClient
            Caption = ' Viri opomb:'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            Layout = tlCenter
            ExplicitWidth = 66
            ExplicitHeight = 13
          end
          object cbVirOpombe: TDBLookupComboBox
            Left = 71
            Top = 1
            Width = 425
            Height = 24
            Align = alClient
            DropDownRows = 9
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            KeyField = 'IZVOR_ID'
            ListField = 'NAZIV'
            ListSource = dmROpombe.dsVirAll
            ParentFont = False
            TabOrder = 0
            OnCloseUp = cbVirOpombeCloseUp
          end
        end
      end
    end
  end
  object pnlButtons: TPanel
    Left = 0
    Top = 713
    Width = 739
    Height = 35
    Align = alBottom
    BevelOuter = bvNone
    TabOrder = 1
    DesignSize = (
      739
      35)
    object btnPreklici: TButton
      AlignWithMargins = True
      Left = 656
      Top = 3
      Width = 80
      Height = 25
      Margins.Left = 1
      Margins.Top = 1
      Margins.Right = 1
      Margins.Bottom = 1
      Anchors = [akTop, akRight]
      Caption = 'Zapri'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ImageIndex = 14
      ImageMargins.Left = 5
      Images = ilNaborIkon
      ParentFont = False
      TabOrder = 0
      OnClick = btnPrekliciClick
    end
  end
  object ilNaborIkon: TImageList
    Left = 156
    Top = 140
    Bitmap = {
      494C010121004800040010001000FFFFFFFFFF10FFFFFFFFFFFFFFFF424D3600
      0000000000003600000028000000400000009000000001002000000000000090
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000B8824D00B8824D00B8824D00B8824D00B8824D00B8824D00B882
      4D00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000E8D7C700B8824D00B8824D00B8824D00B8824D00B8824D00E8D7
      C700000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000E8D7C700B8824D00B8824D00B8824D00E8D7C7000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000E8D7C700B8824D00E8D7C700000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000E8D7C70000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000084848400848484008484
      8400848484008484840084848400848484008484840084848400848484008484
      8400848484008484840084848400848484000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000084848400FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00848484000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000084848400FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00848484000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000084848400FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00848484000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000084848400FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00848484000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000084848400848484008484
      8400848484008484840084848400848484008484840084848400848484008484
      8400848484008484840084848400848484000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000E8D7C70000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000E8D7C700B8824D00E8D7C700000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000E8D7C700B8824D00B8824D00B8824D00E8D7C7000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000E8D7C700B8824D00B8824D00B8824D00B8824D00B8824D00E8D7
      C700000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000B8824D00B8824D00B8824D00B8824D00B8824D00B8824D00B882
      4D00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000CFCFCF00A4A4A40087878700A4A4A400CFCFCF00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000C8D0B8000000000000000000000000000000000084848400848484008484
      8400848484008484840084848400848484008484840084848400848484008484
      8400848484008484840084848400848484000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000CFCFCF009F9F9F00CFCFCF0000000000CFCFCF009F9F9F00CFCFCF000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000097A77600C8D0B80000000000000000000000000084848400FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00EAD9C900FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF008484840000000000D8D8D800D2EBF80072C4
      EE0072C4EE0072C4EE0072C4EE0072C4EE0072C4EE0072C4EE0072C4EE0072C4
      EE0072C4EE0072C4EE00D2EBF800000000000000000000000000000000000000
      0000A4A4A400CFCFCF00000000000000000000000000CFCFCF00A4A4A4000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000097A7760097A7760097A7
      760097A7760097A77600C8D0B800000000000000000084848400FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00EAD9C900B8824D00EAD9C900FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00848484000000000084848400D8D8D800D2EB
      F80072C4EE0072C4EE0072C4EE0072C4EE0072C4EE0072C4EE0072C4EE0072C4
      EE0072C4EE0072C4EE0072C4EE00D2EBF8000000000000000000000000000000
      0000878787000000000000000000000000000000000000000000878787000000
      000000000000000000000000000000000000C9A37E00B8824D00B8824D00B882
      4D00B8824D00B8824D00B8824D00B8824D000000000097A7760097A7760097A7
      760097A7760097A7760097A77600CAD2B9000000000084848400FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00EAD9C900B8824D00B8824D00B8824D00EAD9C900FFFF
      FF00FFFFFF00FFFFFF00FFFFFF0084848400000000008484840084848400D8D8
      D800D2EBF80072C4EE0072C4EE0072C4EE0072C4EE0072C4EE0072C4EE0072C4
      EE0072C4EE0072C4EE0072C4EE0072C4EE000000000000000000000000000000
      00008484840000000000C7C7C70091919100C7C7C70000000000848484000000
      000000000000000000000000000000000000B8824D0000000000DABFA500B882
      4D00B8824D00B8824D00B8824D00B8824D000000000097A7760097A7760097A7
      760097A7760097A77600CAD2B900000000000000000084848400FFFFFF00FFFF
      FF00FFFFFF00EAD9C900B8824D00B8824D00B8824D00B8824D00B8824D00EAD9
      C900FFFFFF00FFFFFF00FFFFFF00848484000000000084848400848484008484
      8400D8D8D800D2EBF80072C4EE0072C4EE0072C4EE0072C4EE0072C4EE0072C4
      EE0072C4EE0072C4EE0072C4EE0072C4EE000000000000000000000000000000
      0000848484000000000091919100000000009191910000000000848484000000
      000000000000000000000000000000000000B8824D00D9BEA30000000000DABF
      A500B8824D00B8824D00B8824D00DABFA5000000000000000000000000000000
      000097A77600CAD2B90000000000000000000000000084848400FFFFFF00FFFF
      FF00FFFFFF00B8824D00B8824D00B8824D00B8824D00B8824D00B8824D00B882
      4D00FFFFFF00FFFFFF00FFFFFF00848484000000000084848400848484008484
      840084848400D8D8D800000000000000000000000000D2EBF80072C4EE0072C4
      EE0072C4EE0072C4EE0072C4EE0072C4EE000000000000000000000000000000
      0000848484000000000084848400000000008484840000000000848484000000
      000000000000000000000000000000000000B8824D00B8824D00D9BEA3000000
      0000DABFA500B8824D00DABFA50000000000DABFA500B8824D00DABFA5000000
      0000CAD2B90000000000D9BEA300000000000000000084848400FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00848484000000000084848400848484008484
      84008484840084848400848484008484840084848400D8D8D800000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000848484000000000084848400000000008484840000000000848484000000
      000000000000000000000000000000000000B8824D00B8824D00B8824D00D9BE
      A30000000000DABFA50000000000D9BEA30000000000DABFA500000000000000
      000000000000D9BEA300B8824D00000000000000000084848400FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00848484000000000084848400848484008484
      8400848484008484840084848400848484009F9F9F009F9F9F009F9F9F008484
      8400848484008484840084848400000000000000000000000000000000000000
      0000848484000000000084848400000000008484840000000000848484000000
      000000000000000000000000000000000000B8824D00B8824D00B8824D00B882
      4D00DABFA50000000000D9BEA300B8824D00D9BEA30000000000DABFA500B882
      4D00B8824D00B8824D00B8824D00000000000000000084848400FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00848484000000000084848400848484008484
      840084848400848484008484840084848400D3D3D300CCBFB300D3D3D3008484
      8400848484008484840084848400000000000000000000000000000000000000
      0000848484000000000084848400000000008484840000000000848484000000
      000000000000000000000000000000000000B8824D00B8824D00B8824D00DABF
      A50000000000D9BEA300B8824D00B8824D00B8824D00D9BEA30000000000DABF
      A500B8824D00B8824D00B8824D00000000000000000084848400FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00848484000000000084848400848484008484
      84008484840084848400848484008484840000000000C8A5810000000000DEDE
      DE00000000000000000000000000000000000000000000000000000000000000
      0000848484000000000084848400000000008484840000000000848484000000
      000000000000000000000000000000000000B8824D00B8824D00DABFA5000000
      0000D9BEA300B8824D00B8824D00B8824D00B8824D00B8824D00D9BEA3000000
      0000DABFA500B8824D00B8824D00000000000000000084848400FFFFFF00FFFF
      FF00FFFFFF00B8824D00B8824D00B8824D00B8824D00B8824D00B8824D00B882
      4D00FFFFFF00FFFFFF00FFFFFF00848484000000000084848400848484008484
      84008484840084848400848484008484840000000000BF8E6100C89F7800E4D2
      C00000000000B8824D00EFE4D900000000000000000000000000000000000000
      0000848484000000000084848400000000008484840000000000848484000000
      000000000000000000000000000000000000B8824D00DABFA50000000000D9BE
      A300B8824D00B8824D00B8824D00B8824D00B8824D00B8824D00B8824D00D9BE
      A30000000000DABFA500B8824D00000000000000000084848400FFFFFF00FFFF
      FF00FFFFFF00EAD9C900B8824D00B8824D00B8824D00B8824D00B8824D00EAD9
      C900FFFFFF00FFFFFF00FFFFFF008484840000000000D8D8D800848484008484
      8400848484008484840084848400D8D8D80000000000D2B19300B8824D00BF92
      6400BF926400B8824D00B8824D00EFE4D9000000000000000000000000000000
      0000848484000000000000000000000000008484840000000000000000000000
      000000000000000000000000000000000000B8824D0000000000D9BEA300B882
      4D00B8824D00B8824D00B8824D00B8824D00B8824D00B8824D00B8824D00B882
      4D00D9BEA30000000000B8824D00000000000000000084848400FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00EAD9C900B8824D00B8824D00B8824D00EAD9C900FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00848484000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000C3997000B882
      4D00B8824D00B8824D00B8824D00B8824D000000000000000000000000000000
      0000888888000000000000000000000000008888880000000000000000000000
      000000000000000000000000000000000000C8A07900B8824D00B8824D00B882
      4D00B8824D00B8824D00B8824D00B8824D00B8824D00B8824D00B8824D00B882
      4D00B8824D00B8824D00C8A07900000000000000000084848400FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00EAD9C900B8824D00EAD9C900FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00848484000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000D9BD
      A200C89F7700B8824D00B8824D00EFE4D9000000000000000000000000000000
      0000B0B0B000B7B7B70000000000B7B7B700B0B0B00000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000084848400FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00EAD9C900FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00848484000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000B8824D00EFE4D900000000000000000000000000000000000000
      0000E2E2E200B0B0B00088888800B0B0B000E2E2E20000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000084848400848484008484
      8400848484008484840084848400848484008484840084848400848484008484
      8400848484008484840084848400848484000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000848484000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000EFE4D900B882
      4D00B8824D00B8824D00B8824D00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000848484008484
      8400848484008484840084848400848484008484840084848400848484008484
      8400848484008484840000000000000000000000000084848400848484008484
      8400000000000000000084848400848484008484840084848400000000000000
      0000848484008484840084848400000000000000000000000000000000000000
      0000848484000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000EFE4D900B8824D00B882
      4D00B8824D00B8824D00EFE4D900000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000084848400FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF008484840000000000000000000000000084848400000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000084848400000000000000000000000000000000000000
      0000848484000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000EFE4D900B8824D00B8824D00B882
      4D00B8824D00EFE4D900C6CEF1004463D8004463D800C6CEF100000000000000
      000000000000000000000000000000000000000000000000000084848400FFFF
      FF00D4B49400D4B49400D4B49400D4B49400D4B49400D4B49400D4B49400D4B4
      9400FFFFFF008484840000000000000000000000000084848400000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000084848400000000000000000000000000000000000000
      0000848484000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000B8824D00B8824D00B8824D00B882
      4D00EFE4D900C6CEF1004463D8004463D8004463D8004463D800C6CEF1000000
      000000000000000000000000000000000000000000000000000084848400FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF0000000000000000000000000000000000000000000000
      0000B8824D00B8824D00B8824D00B8824D00B8824D00B8824D00B8824D00B882
      4D00000000000000000000000000000000000000000000000000000000000000
      0000848484000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000B8824D00B8824D00B8824D00EFE4
      D900C6CEF1004463D8004463D8004463D8004463D8004463D8004463D800C6CE
      F10000000000000000000000000000000000000000000000000084848400FFFF
      FF00D4B49400D4B49400D4B49400D4B49400D4B49400D4B49400D4B49400FFFF
      FF0097A7760097A7760000000000000000000000000000000000000000000000
      0000B8824D00B8824D00B8824D00B8824D00B8824D00B8824D00B8824D00B882
      4D00000000000000000000000000000000000000000000000000000000000000
      0000848484000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000EFE4D900B8824D00EFE4D900C6CE
      F1004463D8004463D8004463D8004463D8004463D8004463D8004463D8004463
      D800C6CEF100000000000000000000000000000000000000000084848400FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF0097A7760097A7760000000000000000000000000084848400000000000000
      0000B8824D00B8824D00B8824D00B8824D00B8824D00B8824D00B8824D00B882
      4D00000000000000000084848400000000000000000000000000000000000000
      00008484840000000000B9C3A300000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000004463
      D8004463D8004463D8004463D8004463D8004463D8004463D8004463D8004463
      D8004463D800C6CEF1000000000000000000000000000000000084848400FFFF
      FF0097A7760097A7760097A7760097A7760097A77600FFFFFF0097A7760097A7
      760097A7760097A7760097A7760097A776000000000084848400000000000000
      0000B8824D00B8824D00B8824D00B8824D00B8824D00B8824D00B8824D00B882
      4D00000000000000000084848400000000000000000000000000000000000000
      0000848484000000000097A776009CAB7D00D1D8C40000000000000000000000
      0000000000000000000000000000000000000000000000000000000000004463
      D8004463D8004463D8004463D8004463D8004463D8004463D8004463D8004463
      D8004463D8004463D800C6CEF10000000000000000000000000084848400FFFF
      FF0097A7760097A7760097A7760097A7760097A77600FFFFFF0097A7760097A7
      760097A7760097A7760097A7760097A776000000000084848400000000000000
      0000B8824D00B8824D00B8824D00B8824D00B8824D00B8824D00B8824D00B882
      4D00000000000000000084848400000000000000000000000000000000000000
      0000848484000000000097A7760097A7760097A77600ABB69000E9ECE3000000
      000000000000000000000000000000000000000000000000000000000000C6CE
      F1004463D8004463D8004463D8004463D8004463D8004463D8004463D8004463
      D8004463D8004463D8004463D80000000000000000000000000084848400FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF0097A7760097A7760000000000000000000000000084848400000000000000
      0000B8824D00B8824D00B8824D00B8824D00B8824D00B8824D00B8824D00B882
      4D00000000000000000084848400000000000000000000000000000000000000
      0000848484000000000097A7760097A7760097A7760097A7760097A57500C3CC
      B000000000000000000000000000000000000000000000000000000000000000
      0000C6CEF1004463D8004463D8004463D8004463D8004463D8004463D8004463
      D8004463D8004463D8004463D80000000000000000000000000084848400FFFF
      FF00D4B49400D4B49400D4B49400D4B49400D4B49400D4B49400D4B49400FFFF
      FF0097A7760097A7760000000000000000000000000000000000000000000000
      0000B8824D00B8824D00B8824D00B8824D00B8824D00B8824D00B8824D00B882
      4D00000000000000000000000000000000000000000000000000000000000000
      0000848484000000000097A7760097A7760097A7760097A7760097A7760097A7
      7600A0AF8200DCE1D20000000000000000000000000000000000000000000000
      000000000000C6CEF1004463D8004463D8004463D8004463D8004463D8004463
      D8004463D8004463D800C6CEF10000000000000000000000000084848400FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF0000000000000000000000000000000000000000000000
      0000B8824D00B8824D00B8824D00B8824D00B8824D00B8824D00B8824D00B882
      4D00000000000000000000000000000000000000000000000000000000000000
      0000848484000000000097A7760097A7760097A7760097A7760097A7760097A7
      7600A2B08500DEE2D40000000000000000000000000000000000000000000000
      00000000000000000000C6CEF1004463D8004463D8004463D8004463D8004463
      D8004463D800C6CEF1000000000000000000000000000000000084848400FFFF
      FF00D4B49400D4B49400D4B49400D4B49400D4B49400D4B49400D4B49400D4B4
      9400FFFFFF008484840000000000000000000000000084848400000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000084848400000000000000000000000000000000000000
      0000848484000000000097A7760097A7760097A7760097A7760097A57500C3CC
      B200000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000C6CEF1004463D8004463D8004463D8004463
      D800C6CEF100000000000000000000000000000000000000000084848400FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF008484840000000000000000000000000084848400000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000084848400000000000000000000000000000000000000
      0000848484000000000097A7760097A7760097A77600AAB79000E8EBE2000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000C6CEF1004463D8004463D800C6CE
      F100000000000000000000000000000000000000000000000000848484008484
      8400848484008484840084848400848484008484840081818100848484008484
      8400848484008484840000000000000000000000000084848400848484008484
      8400000000000000000084848400848484008484840084848400000000000000
      0000848484008484840084848400000000000000000000000000000000000000
      0000848484000000000097A776009AA87900D0D7C10000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00008484840000000000B4C09D00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000084848400848484008484
      8400848484008484840084848400848484008484840084848400848484008484
      8400000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000084848400848484008484
      8400848484008484840084848400848484008484840084848400848484008484
      8400000000000000000000000000000000000000000084848400848484008484
      8400848484008484840084848400848484008484840084848400848484008484
      8400000000000000000000000000000000000000000084848400FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF008484
      840000000000000000000000000000000000B8824D00B8824D00B8824D00B882
      4D00B8824D00B8824D00B8824D00B8824D00B8824D00B8824D00B8824D00B882
      4D00B8824D00B8824D00B8824D00B8824D000000000084848400FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF008484
      8400000000000000000000000000000000000000000084848400FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF008484
      8400000000000000000000000000000000000000000084848400FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF008484
      840000000000000000000000000000000000B8824D000000000000000000B882
      4D000000000000000000B8824D000000000000000000B8824D00000000000000
      0000B8824D000000000000000000B8824D000000000084848400FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00E3CEB900BA835200B882
      4D00CDA887000000000000000000000000000000000098836E00BA835200B882
      4D00CFAA8800FCF9F700FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF008484
      8400000000000000000000000000000000000000000084848400FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF008484
      840084848400848484008484840000000000B8824D000000000000000000B882
      4D000000000000000000B8824D000000000000000000B8824D00000000000000
      0000B8824D000000000000000000B8824D000000000084848400FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00EFE3D700B381
      5200B8824D00AE8358008A837D00000000000000000084848400EFE3D700BF8D
      5E00B8824D00C59A6F00F7F0EA00FFFFFF00FFFFFF00FFFFFF00FFFFFF008484
      8400848484008484840084848400000000000000000084848400FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF008484
      8400FFFFFF00FFFFFF008484840000000000B8824D00B8824D00B8824D00B882
      4D00B8824D00B8824D00B8824D00B8824D00B8824D00B8824D00B8824D00B882
      4D00B8824D00B8824D00B8824D00B8824D000000000084848400FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF008984
      7E00C69C7300B8824D00B2824F00EDE1D5000000000084848400FFFFFF00F7F2
      EC00C69C7300B8824D00BD8D5A00EFE3D700FFFFFF00FFFFFF00FFFFFF008484
      8400FFFFFF00FFFFFF0084848400000000000000000084848400FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF008484
      8400FFFFFF00FFFFFF008484840000000000B8824D000000000000000000B882
      4D000000000000000000B8824D000000000000000000B8824D00000000000000
      0000B8824D000000000000000000B8824D000000000084848400FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00B8824D00B8824D00B8824D00B882
      4D00B8824D00B8824D00B8824D00B8825000B8824D00B8824D00B8824D00B882
      4D00B8824D00B8824D00B8824D00BA835200FFFFFF00FFFFFF00FFFFFF008484
      8400FFFFFF00FFFFFF0084848400000000000000000084848400FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF008484
      8400FFFFFF00FFFFFF008484840000000000B8824D000000000000000000B882
      4D000000000000000000B8824D000000000000000000B8824D00000000000000
      0000B8824D000000000000000000B8824D000000000084848400FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00B8824D00B8824D00B8824D00B882
      4D00B8824D00B8824D00B8824D00B7834D00B8824D00B8824D00B8824D00B882
      4D00B8824D00B8824D00B8824D00BA855000FFFFFF00FFFFFF00FFFFFF008484
      8400FFFFFF00FFFFFF0084848400000000000000000084848400FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF008484
      8400FFFFFF00FFFFFF008484840000000000B8824D00B8824D00B8824D00B882
      4D00B8824D00B8824D00B8824D00B8824D00B8824D00B8824D00B8824D00B882
      4D00B8824D00B8824D00B8824D00B8824D000000000084848400FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF008A83
      7F00C89D7300B8824D00B5815100EBDED1000000000084848400FFFFFF00F8F2
      ED00C89D7300B8824D00BD895900EDE0D200FFFFFF00FFFFFF00FFFFFF008484
      8400FFFFFF00FFFFFF0084848400000000000000000084848400FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF008484
      8400FFFFFF00FFFFFF008484840000000000B8824D000000000000000000B882
      4D000000000000000000B8824D000000000000000000B8824D00000000000000
      0000B8824D000000000000000000B8824D000000000084848400FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00EFE4D800B182
      5100B8824D00C09163008D847B00000000000000000084848400EFE4D800BE8F
      5E00B8824D00C0916300F4EBE200FFFFFF00FFFFFF00FFFFFF00FFFFFF008484
      8400FFFFFF00FFFFFF0084848400000000000000000084848400FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF008484840084848400848484008484
      8400FFFFFF00FFFFFF008484840000000000B8824D000000000000000000B882
      4D000000000000000000B8824D000000000000000000B8824D00000000000000
      0000B8824D000000000000000000B8824D000000000084848400FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF008484840098836F00B7804F00B882
      4D00C69C7300F9F4F00084848400000000000000000098836F00BA835200B882
      4D00C69C7300F9F4F000FFFFFF00FFFFFF008484840084848400848484008484
      8400FFFFFF00FFFFFF0084848400000000000000000084848400FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0084848400FFFFFF009D9D9D00E6E6
      E600FFFFFF00FFFFFF008484840000000000B8824D00B8824D00B8824D00B882
      4D00B8824D00B8824D00B8824D00B8824D00B8824D00B8824D00B8824D00B882
      4D00B8824D00B8824D00B8824D00B8824D000000000084848400FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0084848400FFFFFF009D9D9D00E6E6
      E600FFFFFF00FFFFFF0084848400000000000000000084848400FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0084848400FFFFFF009D9D9D00E6E6
      E600FFFFFF00FFFFFF0084848400000000000000000084848400FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00848484009D9D9D00E6E6E600FFFF
      FF00FFFFFF00FFFFFF008484840000000000B8824D000000000000000000B882
      4D000000000000000000B8824D000000000000000000B8824D00000000000000
      0000B8824D000000000000000000B8824D000000000084848400FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00848484009D9D9D00E6E6E600FFFF
      FF00FFFFFF00FFFFFF0084848400000000000000000084848400FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00848484009D9D9D00E6E6E600FFFF
      FF00FFFFFF00FFFFFF0084848400000000000000000084848400848484008484
      84008484840084848400848484008484840084848400E6E6E600FFFFFF008484
      840084848400848484008484840000000000B8824D000000000000000000B882
      4D000000000000000000B8824D000000000000000000B8824D00000000000000
      0000B8824D000000000000000000B8824D000000000084848400848484008484
      84008484840084848400848484008484840084848400E6E6E600FFFFFF008484
      8400848484008484840084848400000000000000000084848400848484008484
      84008484840084848400848484008484840084848400E6E6E600FFFFFF008484
      8400848484008484840084848400000000000000000000000000000000000000
      000084848400FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF008484
      8400FCFCFC009A9A9A00E4E4E40000000000B8824D00B8824D00B8824D00B882
      4D00B8824D00B8824D00B8824D00B8824D00B8824D00B8824D00B8824D00B882
      4D00B8824D00B8824D00B8824D00B8824D000000000000000000000000000000
      000084848400FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF008484
      8400FBFBFB0099999900E4E4E400000000000000000000000000000000000000
      000084848400FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF008484
      8400FBFBFB0099999900E4E4E400000000000000000000000000000000000000
      000084848400FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF008484
      84009A9A9A00E4E4E4000000000000000000B8824D00B8824D00B8824D00B882
      4D00B8824D00B8824D00B8824D00B8824D00B8824D00B8824D00B8824D00B882
      4D00B8824D00B8824D00B8824D00B8824D000000000000000000000000000000
      000084848400FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF008484
      840099999900E4E4E40000000000000000000000000000000000000000000000
      000084848400FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF008484
      840099999900E4E4E40000000000000000000000000000000000000000000000
      0000848484008484840084848400848484008484840084848400818181008484
      8400E4E4E400000000000000000000000000B8824D00B8824D00B8824D00B882
      4D00B8824D00B8824D00B8824D00B8824D00B8824D00B8824D00B8824D00B882
      4D00B8824D00B8824D00B8824D00B8824D000000000000000000000000000000
      0000848484008484840084848400848484008484840084848400808080008484
      8400E4E4E4000000000000000000000000000000000000000000000000000000
      0000848484008484840084848400848484008484840084848400808080008484
      8400E4E4E4000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000F3962100F396
      2100F1982B00FAE5CB0000000000000000000000000000000000FAE5CB00F198
      2B00F3962100F396210000000000000000000000000000000000F6C38100F8CE
      9C00000000000000000000000000000000000000000000000000000000000000
      0000F8CE9C00F6C3810000000000000000000000000000000000000000000000
      000000000000DEC6AF00C9A37E00BC895A00BC895A00C9A37E00DEC6AF000000
      000000000000000000000000000000000000B8824D00B8824D00B8824D00B882
      4D00B8824D00B8824D00000000000000000000000000B8824D00B8824D00B882
      4D00B8824D00B8824D00B8824D00000000000000000000000000F3962100F396
      2100F7C88E00000000000000000000000000000000000000000000000000F5C4
      8700F3962100F396210000000000000000000000000000000000F8CE9C00F396
      2100F8CE9C0000000000F8D1A0000000000000000000F8D1A00000000000F8CE
      9C00F3962100F8CE9C000000000000000000000000000000000000000000EDE1
      D500CCA78100B8824D00B8824D00B8824D00B8824D00B8824D00B8824D00E7D6
      C60000000000000000000000000000000000B8824D00B8824D00B8824D00B882
      4D00B8824D00B8824D00000000000000000000000000B8824D00B8824D00B882
      4D00B8824D00B8824D00B8824D00000000000000000000000000F1982B00F5BA
      7000EF932200F9DDBA0000000000000000000000000000000000F8D3A500EF92
      2000F4BD7500F1982B000000000000000000000000000000000000000000F8CE
      9C00F3962100F39F3B00F5B86D000000000000000000F5B86D00F39F3B00F396
      2100F8CE9C00000000000000000000000000000000000000000000000000CCA7
      8100B8824D00C89F7800E1CBB7000000000000000000E1CBB700E5D3C1000000
      0000E8D7C700000000000000000000000000B8824D00E1CBB700B8824D00B882
      4D00B8824D00B8824D00000000000000000000000000B8824D00B8824D00B882
      4D00B8824D00E1CBB700B8824D00000000000000000000000000FAE5CB000000
      0000F6BF7B00EE982700000000000000000000000000FADFBD00EF922000F7CA
      910000000000FAE5CB0000000000000000000000000000000000000000000000
      0000F39F3B00F3962100F4AC54000000000000000000F4AC5400F3962100F39F
      3B00000000000000000000000000000000000000000000000000DEC6AF00B882
      4D00C89F7800F0E7DE000000000000000000000000000000000000000000E8D7
      C700B8824D00E8D7C7000000000000000000B8824D00E1CBB700B8824D00B882
      4D00B8824D00B8824D00000000000000000000000000B8824D00B8824D00B882
      4D00B8824D00E1CBB700B8824D00000000000000000000000000000000000000
      000000000000F9DEBC0000000000000000000000000000000000F9D9B1000000
      000000000000000000000000000000000000000000000000000000000000F8CF
      9C00F5B76900F3AC5100F6C68B000000000000000000F7C78B00F3AC5100F5B7
      6900F8CF9C000000000000000000000000000000000000000000C9A37E00B882
      4D00E1CBB7000000000000000000000000000000000000000000E8D7C700B882
      4D00B8824D00B8824D00E8D7C70000000000B8824D00E1CBB700B8824D00B882
      4D00B8824D00B8824D00B8824D00B8824D00B8824D00B8824D00B8824D00B882
      4D00B8824D00E1CBB700B8824D00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000B8824D00B8824D00B8824D00B882
      4D00B8824D00B8824D00B8824D000000000000000000E8D7C700B8824D00B882
      4D00B8824D00B8824D00B8824D00E8D7C700B8824D00E1CBB700B8824D00B882
      4D00B8824D00B8824D00B8824D00B8824D00B8824D00B8824D00B8824D00B882
      4D00B8824D00E1CBB700B8824D00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000E8D7C700B8824D00B8824D00B882
      4D00B8824D00B8824D00E8D7C7000000000000000000B8824D00B8824D00B882
      4D00B8824D00B8824D00B8824D00B8824D00B8824D00B8824D00B8824D00B882
      4D00B8824D00B8824D00B8824D0000000000B8824D00B8824D00B8824D00B882
      4D00B8824D00B8824D00B8824D00000000000000000000000000000000000000
      000000000000F9DBB60000000000000000000000000000000000F9D8B0000000
      000000000000000000000000000000000000000000000000000000000000F8CF
      9C00F5B76900F3AC5100F6C68B000000000000000000F7C88C00F3AC5100F5B7
      6900F8CE9C0000000000000000000000000000000000E8D7C700B8824D00B882
      4D00B8824D00E8D7C7000000000000000000000000000000000000000000E1CB
      B700B8824D00C9A37E00000000000000000000000000B8824D00E1CBB700B882
      4D00B8824D00B8824D00B8824D00B8824D00B8824D00B8824D00B8824D00B882
      4D00E1CBB700B8824D0000000000000000000000000000000000FAE5CB000000
      0000F8CF9C00F3962100F9DAB3000000000000000000F9DAB400EF922000F7C9
      8F0000000000FAE5CB0000000000000000000000000000000000000000000000
      0000F39F3B00F3962100F4AC54000000000000000000F4AC5400F3962100F1A1
      3A00000000000000000000000000000000000000000000000000E4D0BE00B882
      4D00E8D7C7000000000000000000000000000000000000000000F0E7DE00C89F
      7800B8824D00DEC6AF00000000000000000000000000B8824D00B8824D00B882
      4D00B8824D00B8824D00B8824D0000000000B8824D00B8824D00B8824D00B882
      4D00B8824D00B8824D0000000000000000000000000000000000F1982B00F6C1
      8100EF922000F8CE990000000000000000000000000000000000F8D09F00EF92
      2000F6BD7500F1982B000000000000000000000000000000000000000000F7CC
      9500EF922000F3A23B00F5B86D000000000000000000F5B86D00F3A13C00EF92
      2000F7CC9500000000000000000000000000000000000000000000000000E8D7
      C70000000000DCC3AA00E1CBB7000000000000000000E1CBB700C89F7800B882
      4D00CCA781000000000000000000000000000000000000000000B8824D00E1CB
      B700B8824D00B8824D00B8824D0000000000B8824D00B8824D00B8824D00E1CB
      B700B8824D000000000000000000000000000000000000000000F3962100F396
      2100F5BF7D00000000000000000000000000000000000000000000000000F6C3
      8500F3962100F396210000000000000000000000000000000000F7CA9200EF92
      2000F8D1A20000000000F8D1A0000000000000000000F8D19F0000000000F8D2
      A200EF922000F7CA910000000000000000000000000000000000000000000000
      0000DEC7B100B8824D00B8824D00B8824D00B8824D00B8824D00B8824D00CCA7
      8100EDE1D5000000000000000000000000000000000000000000B8824D00E1CB
      B700B8824D00B8824D00B8824D0000000000B8824D00B8824D00B8824D00E1CB
      B700B8824D000000000000000000000000000000000000000000F3962100F396
      2100F1982B00FAE5CB0000000000000000000000000000000000FAE5CB00F198
      2B00F3962100F396210000000000000000000000000000000000F7C98F00F8D3
      A300000000000000000000000000000000000000000000000000000000000000
      0000F8D3A500F7C98F0000000000000000000000000000000000000000000000
      000000000000DEC6AF00C9A37E00BC895A00BC895A00C9A37E00DEC6AF000000
      0000000000000000000000000000000000000000000000000000B8824D00B882
      4D00B8824D00B8824D00B8824D0000000000B8824D00B8824D00B8824D00B882
      4D00B8824D000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000B882
      4D00B8824D00B8824D00000000000000000000000000B8824D00B8824D00B882
      4D00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000B882
      4D00B8824D00B8824D00000000000000000000000000B8824D00B8824D00B882
      4D00000000000000000000000000000000004463D8004463D8004463D8004463
      D8004463D8004463D8004463D8004463D8004463D8004463D8004463D8004463
      D8004463D8004463D8004463D8004463D8000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000C9D3F200ABB8EC000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000A8B5EB00C9D3F200000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000004463D8004463D8004463D8004463
      D8004463D8004463D8004463D8004463D8004463D8004463D8004463D8004463
      D8004463D8004463D8004463D8004463D8000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000C9D3F2004968D6004463D800A9B7
      EB00000000000000000000000000000000000000000000000000000000000000
      0000A7B5EB004463D8004866D600C9D3F20000000000C492AF00AF6A9300AF6A
      9300AF6A9300AF6A9300AF6A9300AF6A9300AF6A9300AF6A9300AF6A9300AF6A
      9300AF6A9300AF6A9300C492AF00000000004463D8004463D8004463D800768C
      E10094A6E7004463D8004463D8004463D8004463D8004463D8004463D80098A9
      E800768CE1004463D8004463D8004463D8000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000A3B3EA004463D8004463D8004463
      D800A9B7EB00000000000000000000000000000000000000000000000000A7B5
      EB004463D8004463D8004463D800A4B2EA0000000000AF6A9300AF6A9300AF6A
      9300AF6A9300AF6A9300AF6A9300AF6A9300AF6A9300AF6A9300AF6A9300AF6A
      9300AF6A9300AF6A9300AF6A9300000000004463D8004463D800768CE1000000
      00000000000096A7E8004463D8004463D8004463D8004463D8009AAAE8000000
      000000000000768CE1004463D8004463D8000000000000000000000000000000
      000000000000DCE1D1009AA87900DEE3D4000000000000000000000000000000
      00000000000000000000000000000000000000000000A0AFEA004463D8004463
      D8004463D800A9B7EB0000000000000000000000000000000000A7B5EB004463
      D8004463D8004463D800A1B0EA000000000000000000AF6A9300AF6A93000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000AF6A9300AF6A9300000000004463D8004463D8009DADE9000000
      0000000000000000000096A7E8004463D8004463D8009AAAE800000000000000
      0000000000009BACE9004463D8004463D8000000000000000000000000000000
      0000DCE1D10096A6760097A7760096A67600DFE4D60000000000000000000000
      0000000000000000000000000000000000000000000000000000A0AFEA004463
      D8004463D8004463D800A9B7EB000000000000000000A7B5EB004463D8004463
      D8004463D800A1B0EA00000000000000000000000000AF6A9300AF6A93000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000AF6A9300AF6A9300000000004463D8004463D8004463D800A0B0
      E90000000000000000000000000096A7E8009AAAE80000000000000000000000
      00009EAEE9004463D8004463D8004463D800000000000000000000000000DCE1
      D10096A6760097A7760097A7760097A7760098A67800E0E4D600000000000000
      000000000000000000000000000000000000000000000000000000000000A0AF
      EA004463D8004463D8004463D800A9B7EB00A7B5EB004463D8004463D8004463
      D800A1B0EA0000000000000000000000000000000000AF6A9300AF6A93000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000AF6A9300AF6A9300000000004463D8004463D8004463D8004463
      D800A0B0E9000000000000000000000000000000000000000000000000009EAE
      E9004463D8004463D8004463D8004463D8000000000000000000DBE0D00096A6
      760097A7760098A67800CBD3BB0098A6780097A7760098A67800E0E4D6000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000A0AFEA004463D8004463D8004463D8004463D8004463D8004463D800A1B0
      EA000000000000000000000000000000000000000000AF6A9300AF6A93000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000AF6A9300AF6A9300000000004463D8004463D8004463D8004463
      D8004463D800A0B0E900000000000000000000000000000000009EAEE9004463
      D8004463D8004463D8004463D8004463D8000000000000000000A3B1860097A7
      760098A67800E3E7DC0000000000E0E4D60098A6780097A7760098A67800DFE4
      D600000000000000000000000000000000000000000000000000000000000000
      000000000000A0AFEA004463D8004463D8004463D8004463D800A1B0EA000000
      00000000000000000000000000000000000000000000AF6A9300AF6A93000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000AF6A9300AF6A9300000000004463D8004463D8004463D8004463
      D8004463D8009AAAE8000000000000000000000000000000000097A8E8004463
      D8004463D8004463D8004463D8004463D8000000000000000000EFF1EA00A5B2
      8900E3E7DC00000000000000000000000000E0E4D60098A6780097A7760098A6
      7800DFE4D6000000000000000000000000000000000000000000000000000000
      000000000000A7B5EB004463D8004463D8004463D8004463D800A8B6EB000000
      00000000000000000000000000000000000000000000AF6A9300AF6A9300AF6A
      9300AF6A9300AF6A9300AF6A9300AF6A9300AF6A9300AF6A9300AF6A9300AF6A
      9300AF6A9300AF6A9300AF6A9300000000004463D8004463D8004463D8004463
      D8009AAAE80000000000000000000000000000000000000000000000000097A8
      E8004463D8004463D8004463D8004463D8000000000000000000000000000000
      00000000000000000000000000000000000000000000E0E4D60098A6780097A7
      760098A67800DFE4D60000000000000000000000000000000000000000000000
      0000A7B5EB004463D8004463D8004463D8004463D8004463D8004463D800A8B6
      EB000000000000000000000000000000000000000000AF6A9300AF6A9300AF6A
      9300AF6A9300AF6A9300AF6A9300AF6A9300AF6A9300AF6A9300AF6A9300AF6A
      9300AF6A9300AF6A9300AF6A9300000000004463D8004463D8004463D8009AAA
      E8000000000000000000000000009EAEE900A0B0E90000000000000000000000
      000097A8E8004463D8004463D8004463D8000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000E0E4D60098A6
      780097A7760098A67800DFE4D60000000000000000000000000000000000A7B5
      EB004463D8004463D8004463D800A1B0EA00A0AFEA004463D8004463D8004463
      D800A8B6EB0000000000000000000000000000000000AF6A9300AF6A9300AF6A
      9300000000000000000000000000000000000000000000000000000000000000
      0000AF6A9300AF6A9300AF6A9300000000004463D8004463D80098A9E8000000
      000000000000000000009FADE9004463D8004463D800A0B0E900000000000000
      00000000000097A7E7004463D8004463D8000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000E0E4
      D60098A6780097A77600ACB89100000000000000000000000000A7B5EB004463
      D8004463D8004463D800A1B1EA000000000000000000A0AFEA004463D8004463
      D8004463D800A8B6EB00000000000000000000000000AF6A9300AF6A9300AF6A
      930000000000AF6A9300AF6A9300AF6A9300AF6A9300AF6A9300AF6A93000000
      0000AF6A9300AF6A9300AF6A9300000000004463D8004463D8007A8FE2000000
      0000000000009FADE9004463D8004463D8004463D8004463D800A0B0E9000000
      0000000000007C91E2004463D8004463D8000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000E0E4D600ABB99300000000000000000000000000A7B5EB004463D8004463
      D8004463D800A1B1EA0000000000000000000000000000000000A0AFEA004463
      D8004463D8004463D800A8B6EB000000000000000000AF6A9300AF6A9300AF6A
      930000000000AF6A9300AF6A9300AF6A9300AF6A930000000000AF6A93000000
      0000AF6A9300AF6A9300AF6A9300000000004463D8004463D8004463D8007A8F
      E2009BACE9004463D8004463D8004463D8004463D8004463D8004463D8009DAD
      E9007A8FE2004463D8004463D8004463D8000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000A8B5EB004463D8004463D8004463
      D800A1B1EA00000000000000000000000000000000000000000000000000A0AF
      EA004463D8004463D8004463D800A9B7EC0000000000AF6A9300AF6A9300AF6A
      930000000000AF6A9300AF6A9300AF6A9300AF6A930000000000AF6A93000000
      0000AF6A9300AF6A9300AF6A9300000000004463D8004463D8004463D8004463
      D8004463D8004463D8004463D8004463D8004463D8004463D8004463D8004463
      D8004463D8004463D8004463D8004463D8000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000C6CEF1004665D7004463D800A1B1
      EA00000000000000000000000000000000000000000000000000000000000000
      0000A0AFEA004463D8004665D700C5CDF10000000000C28FAD00AF6A9300AF6A
      930000000000AF6A9300AF6A9300AF6A9300AF6A9300AF6A9300AF6A93000000
      0000AF6A9300AF6A9300C28FAD00000000004463D8004463D8004463D8004463
      D8004463D8004463D8004463D8004463D8004463D8004463D8004463D8004463
      D8004463D8004463D8004463D8004463D8000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000C6CEF100A4B2EA000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000A3B3EA00C6CEF100000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000C8D0B8000000000000000000000000000000000000000000000000000000
      0000EADBCD00D6B89B00C69B7200B9865600B9865600C69B7200D6B89B00EADB
      CD00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000008484840084848400848484000000
      0000848484008484840084848400B3B3B3000000000000000000000000000000
      0000848484008484840084848400848484008484840084848400848484008484
      8400000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000097A77600C8D0B80000000000000000000000000000000000F4EEE800D5B8
      9C00B8865300B8824D00B8824D00B8824D00B8824D00B8824D00B8824D00B886
      5300D5B89C00F4EEE80000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000084848400000000000000
      0000000000008484840000000000848484000000000000000000000000000000
      000084848400FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF008484
      8400000000000000000000000000000000000000000000000000C492AF00AF6A
      9300AF6A9300AF6A9300AF6A9300AF6A93000000000097A7760097A7760097A7
      760097A7760097A77600C8D0B8000000000000000000F4EEE800D0AC8C00B882
      4D00B8824D00B8824D00B8824D00B8825000B7834E00B8824D00B8824D00B882
      4D00B8824D00D0AC8C00F4EEE80000000000B8824D00B8824D00B8824D00B882
      4D00B8824D00B8824D0000000000000000000000000084848400000000000000
      000000000000848484000000000084848400D9D9D90084848400848484008484
      840084848400FFFFFF00B8824D00B8824D00B8824D00B8824D00FFFFFF008484
      8400848484008484840084848400D9D9D9000000000000000000AF6A9300AF6A
      9300AF6A9300AF6A9300AF6A9300AF6A93000000000097A7760097A7760097A7
      760097A7760097A7760097A77600CAD2B90000000000D5B89C00B8824D00B882
      4D00B8824D00B8824D00BC8F60000000000000000000BD8B5D00B8824D00B882
      4D00B8824D00B8824D00D5B89C0000000000B8824D00B8824D00B8824D00B882
      4D00B8824D00B8824D0000000000000000008484840084848400848484000000
      0000848484008484840084848400B3B3B3008484840084848400848484008484
      840084848400FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF008484
      8400848484008484840084848400848484000000000000000000AF6A9300AF6A
      9300000000000000000000000000000000000000000097A7760097A7760097A7
      760097A7760097A77600CAD2B90000000000EADBCD00B8865300B8824D00B882
      4D00B8824D00B8824D00C09064000000000000000000BE8E6000B8824D00B882
      4D00B8824D00B8824D00B8865300EADBCD00B8824D00E1CBB700B8824D00B882
      4D00B8824D00B8824D0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000008484840084848400848484008484
      8400848484008484840084848400848484008484840084848400848484008484
      8400848484000000000000000000848484000000000000000000AF6A9300AF6A
      9300000000000000000000000000000000000000000000000000000000000000
      000097A77600CAD2B9000000000000000000D6B89B00B8824D00B8824D00B882
      4D00B8824D00B8824D00B8824D00C3997000C2956700B8824D00B8824D00B882
      4D00B8824D00B8824D00B8824D00D6B89B00B8824D00E1CBB700B8824D00B882
      4D00B8824D00B8824D00000000000000000000000000B8824D00B8824D00B882
      4D00B8824D00E1CBB700B8824D00000000008484840084848400848484008484
      8400848484008484840084848400848484008484840084848400848484008484
      8400848484008484840084848400848484000000000000000000AF6A9300AF6A
      9300000000000000000000000000000000000000000000000000000000000000
      0000CAD2B900000000000000000000000000C69B7200B8824D00B8824D00B882
      4D00B8824D00B8824D00BD8D5F0000000000E5D3C200B8824D00B8824D00B882
      4D00B8824D00B8824D00B8824D00C69B7200B8824D00E1CBB700B8824D00B882
      4D00B8824D00B8824D00B8824D00B8824D00B8824D00B8824D00B8824D00B882
      4D00B8824D00E1CBB700B8824D00000000008484840084848400848484000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000008484840084848400848484000000000000000000AF6A9300AF6A
      9300AF6A9300AF6A9300AF6A9300AF6A9300AF6A9300AF6A9300AF6A9300AF6A
      9300AF6A9300AF6A93000000000000000000B9865600B8824D00B8824D00B882
      4D00B8824D00B8824D00B88653000000000000000000C1926600B8824D00B882
      4D00B8824D00B8824D00B8824D00B9865600B8824D00E1CBB700B8824D00B882
      4D00B8824D00B8824D00B8824D00B8824D00B8824D00B8824D00B8824D00B882
      4D00B8824D00E1CBB700B8824D00000000008D8D8D0084848400848484000000
      0000B8824D00B8824D00B8824D00B8824D00B8824D00B8824D00B8824D00B882
      4D000000000084848400848484008D8D8D000000000000000000AF6A9300AF6A
      9300AF6A9300AF6A9300AF6A9300AF6A9300AF6A9300AF6A9300AF6A9300AF6A
      9300AF6A9300AF6A93000000000000000000B9865600B8824D00B8824D00B882
      4D00B8824D00B8824D00B8824D00CDA885000000000000000000C3956B00B882
      4D00B8824D00B8824D00B8824D00B9865600B8824D00B8824D00B8824D00B882
      4D00B8824D00B8824D00B8824D0000000000B8824D00B8824D00B8824D00B882
      4D00B8824D00B8824D00B8824D0000000000DADADA0084848400848484000000
      0000B8824D00B8824D00B8824D00B8824D00B8824D00B8824D00B8824D00B882
      4D00000000008484840084848400DADADA000000000000000000AF6A9300AF6A
      9300000000000000000000000000000000000000000000000000000000000000
      0000AF6A9300AF6A93000000000000000000C69B7200B8824D00B8824D00B882
      4D00B8824D00B8824D00B8824D00B8824D00D0AF8E0000000000F0E7DE00B882
      4D00B8824D00B8824D00B8824D00C69B720000000000B8824D00E1CBB700B882
      4D00B8824D00B8824D00B8824D00B8824D00B8824D00B8824D00B8824D00B882
      4D00E1CBB700B8824D0000000000000000000000000000000000000000000000
      000084848400FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF008484
      8400000000000000000000000000000000000000000000000000AF6A9300AF6A
      930000000000AF6A9300AF6A9300AF6A9300AF6A9300AF6A9300AF6A93000000
      0000AF6A9300AF6A93000000000000000000D6B89B00B8824D00B8824D00B882
      4D00B8824D00C3986E00BE916500B8824D00C4996E000000000000000000B783
      4E00B8824D00B8824D00B8824D00D6B89B0000000000B8824D00B8824D00B882
      4D00B8824D00B8824D00B8824D0000000000B8824D00B8824D00B8824D00B882
      4D00B8824D00B8824D0000000000000000000000000000000000000000000000
      000084848400FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF008484
      8400000000000000000000000000000000000000000000000000AF6A9300AF6A
      930000000000AF6A9300AF6A9300AF6A9300AF6A930000000000AF6A93000000
      0000AF6A9300AF6A93000000000000000000EADBCD00B8865300B8824D00B882
      4D00B8824D00CEAB8A0000000000F2E9E1000000000000000000F3EBE300B882
      4D00B8824D00B8824D00B8865300EADBCD000000000000000000B8824D00E1CB
      B700B8824D00B8824D00B8824D0000000000B8824D00B8824D00B8824D00E1CB
      B700B8824D000000000000000000000000000000000000000000000000000000
      000084848400FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF008484
      8400000000000000000000000000000000000000000000000000AF6A9300AF6A
      930000000000AF6A9300AF6A9300AF6A9300AF6A930000000000AF6A93000000
      0000AF6A9300AF6A9300000000000000000000000000D5B89C00B8824D00B882
      4D00B8824D00C3956B00EDE1D5000000000000000000EBDED100C2946800B882
      4D00B8824D00B8824D00D5B89C00000000000000000000000000B8824D00E1CB
      B700B8824D00B8824D00B8824D0000000000B8824D00B8824D00B8824D00E1CB
      B700B8824D000000000000000000000000000000000000000000000000000000
      000084848400FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF008484
      8400000000000000000000000000000000000000000000000000C28FAD00AF6A
      930000000000AF6A9300AF6A9300AF6A9300AF6A9300AF6A9300AF6A93000000
      0000AF6A9300C28FAD00000000000000000000000000F4EEE800D0AC8C00B882
      4D00B8824D00B8824D00B8824D00B8824D00B8824D00B8824D00B8824D00B882
      4D00B8824D00D0AC8C00F4EEE800000000000000000000000000B8824D00B882
      4D00B8824D00B8824D00B8824D0000000000B8824D00B8824D00B8824D00B882
      4D00B8824D000000000000000000000000000000000000000000000000000000
      0000848484008484840084848400848484008484840084848400848484008484
      8400000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000F4EEE800D5B8
      9C00B8865300B8824D00B8824D00B8824D00B8824D00B8824D00B8824D00B886
      5300D5B89C00F4EEE8000000000000000000000000000000000000000000B882
      4D00B8824D00B8824D00000000000000000000000000B8824D00B8824D00B882
      4D00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000EADBCD00D6B89B00C69B7200B9865600B9865600C69B7200D6B89B00EADB
      CD0000000000000000000000000000000000000000000000000000000000B882
      4D00B8824D00B8824D00000000000000000000000000B8824D00B8824D00B882
      4D00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000FF000000FF000000FF0000
      00FF000000FF000000FF000000FF000000FFB8824D00B8824D00B8824D00EFE4
      D900000000FF000000FF000000FF000000FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000E8D7C700B8824D00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000B8824D00B8824D0000000000000000000000
      000000000000000000000000000000000000000000FF000000FF848484008484
      8400848484008484840084848400FFFFFF00B8824D00B8824D00F1E6DB00B882
      4D00EFE4D900000000FF000000FF000000FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000E8D7C700B8824D00B8824D00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000B8824D00B8824D0000000000000000000000
      000000000000000000000000000000000000000000FF000000FF84848400FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00B8824D00F1E6DB00B8824D00B882
      4D00B8824D00EFE4D900000000FF000000FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000E8D7
      C700B8824D00B8824D00B8824D00B6824E00C0906400CFAA8800E1CCB8000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000B8824D00B8824D0000000000000000000000
      000000000000000000000000000000000000000000FF000000FF84848400FFFF
      FF0084848400848484008484840084848400F1E6DB00B8824D00B8824D00B882
      4D00B8824D00B8824D00EFE4D900000000FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000E8D7C700B882
      4D00B8824D00B8824D00B8824D00B8824D00B8824D00B8824D00B8824D00CCA9
      8500EDE0D4000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000B8824D00B8824D0000000000000000000000
      000000000000000000000000000000000000000000FF000000FF84848400FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F1E6DB00B8824D00B882
      4D00B8824D00B8824D00B8824D00EFE4D9000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000E8D7
      C700B8824D00B8824D00B8824D00B8824D00B8824D00B8824D00B8824D00B882
      4D00C9A27C00F2E9E10000000000000000000000000000000000000000000000
      0000000000000000000000000000B8824D00B8824D0000000000000000000000
      000000000000000000000000000000000000000000FF000000FF84848400FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F1E6DB00B882
      4D00B8824D00B8824D00EFE4D900B8824D000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000CCD3BC00E7EA
      DF00E8D7C700B8824D00B8824D0000000000EDE1D500D8BB9F00BC8F6000B882
      4D00B8824D00D9BEA30000000000000000000000000000000000000000000000
      0000000000000000000000000000B8824D00B8824D0000000000000000000000
      000000000000000000000000000000000000000000FF000000FF84848400FFFF
      FF0084848400848484008484840084848400848484008484840084848400F1E6
      DB00B8824D00F1E6DB00B8824D00B8824D000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000AAB890009AA9
      7B00E7EADF00E8D7C700B8824D00000000000000000000000000DFC9B300B882
      4D00B8824D00C49A7100000000000000000000000000B8824D00B8824D00B882
      4D00B8824D00B8824D00B8824D00B8824D00B8824D00B8824D00B8824D00B882
      4D00B8824D00B8824D00B8824D0000000000000000FF000000FF84848400FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00F1E6DB00B8824D00B8824D00EFE4D900000000004463D8004463D8004463
      D8004463D8004463D8004463D8004463D8004463D8004463D8004463D8004463
      D8004463D8004463D8004463D80000000000000000000000000098A6780097A7
      76009AA97B00000000000000000000000000000000000000000000000000B986
      5600B8824D00B8825000000000000000000000000000B8824D00B8824D00B882
      4D00B8824D00B8824D00B8824D00B8824D00B8824D00B8824D00B8824D00B882
      4D00B8824D00B8824D00B8824D0000000000000000FF000000FF84848400FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00000000FF000000FF000000004463D8004463D8004463
      D8004463D8004463D8004463D8004463D8004463D8004463D8004463D8004463
      D8004463D8004463D8004463D800000000000000000000000000AAB8900097A7
      760097A77600D2D8C40000000000000000000000000097A77600DEE2D400EEE2
      D700B9865600C49A710000000000000000000000000000000000000000000000
      0000000000000000000000000000B8824D00B8824D0000000000000000000000
      000000000000000000000000000000000000000000FF000000FF84848400FFFF
      FF00848484008484840084848400848484008484840084848400848484008484
      8400FFFFFF0084848400000000FF000000FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000C8D0B80097A7
      760097A77600A0AE8300C6CFB400E5E9DE000000000097A7760097A77600DEE2
      D400EEE2D700DBC2A90000000000000000000000000000000000000000000000
      0000000000000000000000000000B8824D00B8824D0000000000000000000000
      000000000000000000000000000000000000000000FF000000FF84848400FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF0084848400000000FF000000FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000ECEFE700B2BC
      9A0097A7760097A7760097A7760097A7760097A7760097A7760097A7760097A7
      7600DEE2D4000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000B8824D00B8824D0000000000000000000000
      000000000000000000000000000000000000000000FF000000FF84848400FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00848484008484
      84008484840084848400000000FF000000FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000E5E9
      DD00B7C2A10097A7760097A7760097A7760097A7760097A7760097A7760097A7
      760097A77600DEE2D40000000000000000000000000000000000000000000000
      0000000000000000000000000000B8824D00B8824D0000000000000000000000
      000000000000000000000000000000000000000000FF000000FF84848400FFFF
      FF008484840084848400848484008484840084848400FFFFFF0084848400FCFC
      FC009A9A9A00E4E4E400000000FF000000FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000D5DBC800B9C3A300A2B0870097A5750097A7760097A7760097A7
      7600DEE2D4000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000B8824D00B8824D0000000000000000000000
      000000000000000000000000000000000000000000FF000000FF84848400FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00848484009A9A
      9A00E4E4E400000000FF000000FF000000FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000097A7760097A77600DEE2
      D400000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000B8824D00B8824D0000000000000000000000
      000000000000000000000000000000000000000000FF000000FF848484008484
      840084848400848484008484840084848400848484008181810084848400E4E4
      E400000000FF000000FF000000FF000000FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000097A77600DEE2D4000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000FF000000FF000000FF0000
      00FF000000FF000000FF000000FF000000FF000000FF000000FF000000FF0000
      00FF000000FF000000FF000000FF000000FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000E8D7
      C700000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000E8D7C7000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000E8D7C70000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000E8D7
      C700000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000B882
      4D00B8824D000000000000000000000000000000000000000000E8D7C700B882
      4D00000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000E8D7C700B8824D000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000B8824D00E8D7C700000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000B882
      4D00E8D7C7000000000000000000000000000000000000000000B8824D00B882
      4D0000000000000000000000000000000000000000000000000000000000B882
      4D00B8824D0000000000000000000000000000000000E8D7C700B8824D00B882
      4D00000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000E8D7C700B8824D00B8824D000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000B8824D00B8824D00E8D7C7000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000B882
      4D00B8824D00E8D7C70000000000000000000000000000000000B8824D00B882
      4D0000000000000000000000000000000000000000000000000000000000B882
      4D00B8824D00000000000000000000000000E8D7C700B8824D00B8824D00B882
      4D00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000E8D7C700B8824D00B8824D00B8824D000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000B8824D00B8824D00B8824D00E8D7C70000000000000000000000
      000000000000000000000000000000000000000000000000000000000000B882
      4D00B8824D00B8824D00E8D7C700000000000000000000000000B8824D00B882
      4D0000000000000000000000000000000000000000000000000000000000B882
      4D00B8824D000000000000000000E8D7C700B8824D00B8824D00B8824D00B882
      4D00000000000000000000000000000000000000000000000000000000000000
      00000000000000000000E8D7C700B8824D00B8824D00B8824D00B8824D000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000B8824D00B8824D00B8824D00B8824D00E8D7C700000000000000
      000000000000000000000000000000000000000000000000000000000000B882
      4D00B8824D00B8824D00B8824D00E8D7C7000000000000000000B8824D00B882
      4D0000000000000000000000000000000000000000000000000000000000B882
      4D00B8824D0000000000E8D7C700B8824D00B8824D00B8824D00B8824D00B882
      4D00000000000000000000000000000000000000000000000000000000000000
      000000000000E8D7C700B8824D00B8824D00B8824D00B8824D00B8824D000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000B8824D00B8824D00B8824D00B8824D00B8824D00E8D7C7000000
      000000000000000000000000000000000000000000000000000000000000B882
      4D00B8824D00B8824D00B8824D00B8824D00E8D7C70000000000B8824D00B882
      4D0000000000000000000000000000000000000000000000000000000000B882
      4D00B8824D00E8D7C700B8824D00B8824D00B8824D00B8824D00B8824D00B882
      4D00000000000000000000000000000000000000000000000000000000000000
      0000E8D7C700B8824D00B8824D00B8824D00B8824D00B8824D00B8824D000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000B8824D00B8824D00B8824D00B8824D00B8824D00B8824D00E8D7
      C70000000000000000000000000000000000000000000000000000000000B882
      4D00B8824D00B8824D00B8824D00B8824D00B8824D00E8D7C700B8824D00B882
      4D0000000000000000000000000000000000000000000000000000000000B882
      4D00B8824D00B8824D00B8824D00B8824D00B8824D00B8824D00B8824D00B882
      4D0000000000000000000000000000000000000000000000000000000000E8D7
      C700B8824D00B8824D00B8824D00B8824D00B8824D00B8824D00B8824D000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000B8824D00B8824D00B8824D00B8824D00B8824D00B8824D00B882
      4D00E8D7C700000000000000000000000000000000000000000000000000B882
      4D00B8824D00B8824D00B8824D00B8824D00B8824D00B8824D00B8824D00B882
      4D0000000000000000000000000000000000000000000000000000000000B882
      4D00B8824D00E8D7C700B8824D00B8824D00B8824D00B8824D00B8824D00B882
      4D00000000000000000000000000000000000000000000000000000000000000
      0000E8D7C700B8824D00B8824D00B8824D00B8824D00B8824D00B8824D000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000B8824D00B8824D00B8824D00B8824D00B8824D00B8824D00E8D7
      C70000000000000000000000000000000000000000000000000000000000B882
      4D00B8824D00B8824D00B8824D00B8824D00B8824D00E8D7C700B8824D00B882
      4D0000000000000000000000000000000000000000000000000000000000B882
      4D00B8824D0000000000E8D7C700B8824D00B8824D00B8824D00B8824D00B882
      4D00000000000000000000000000000000000000000000000000000000000000
      000000000000E8D7C700B8824D00B8824D00B8824D00B8824D00B8824D000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000B8824D00B8824D00B8824D00B8824D00B8824D00E8D7C7000000
      000000000000000000000000000000000000000000000000000000000000B882
      4D00B8824D00B8824D00B8824D00B8824D00E8D7C70000000000B8824D00B882
      4D0000000000000000000000000000000000000000000000000000000000B882
      4D00B8824D000000000000000000E8D7C700B8824D00B8824D00B8824D00B882
      4D00000000000000000000000000000000000000000000000000000000000000
      00000000000000000000E8D7C700B8824D00B8824D00B8824D00B8824D000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000B8824D00B8824D00B8824D00B8824D00E8D7C700000000000000
      000000000000000000000000000000000000000000000000000000000000B882
      4D00B8824D00B8824D00B8824D00E8D7C7000000000000000000B8824D00B882
      4D0000000000000000000000000000000000000000000000000000000000B882
      4D00B8824D00000000000000000000000000E8D7C700B8824D00B8824D00B882
      4D00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000E8D7C700B8824D00B8824D00B8824D000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000B8824D00B8824D00B8824D00E8D7C70000000000000000000000
      000000000000000000000000000000000000000000000000000000000000B882
      4D00B8824D00B8824D00E8D7C700000000000000000000000000B8824D00B882
      4D0000000000000000000000000000000000000000000000000000000000B882
      4D00B8824D0000000000000000000000000000000000E8D7C700B8824D00B882
      4D00000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000E8D7C700B8824D00B8824D000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000B8824D00B8824D00E8D7C7000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000B882
      4D00B8824D00E8D7C70000000000000000000000000000000000B8824D00B882
      4D0000000000000000000000000000000000000000000000000000000000B882
      4D00B8824D000000000000000000000000000000000000000000E8D7C700B882
      4D00000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000E8D7C700B8824D000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000B8824D00E8D7C700000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000B882
      4D00E8D7C7000000000000000000000000000000000000000000B8824D00B882
      4D00000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000E8D7
      C700000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000E8D7C7000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000E8D7C70000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000E8D7
      C700000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000424D3E000000000000003E000000
      2800000040000000900000000100010000000000800400000000000000000000
      000000000000000000000000FFFFFF00F80F000000000000F80F000000000000
      FC1F000000000000FE3F000000000000FF7F0000000000008000000000000000
      8000000000000000800000000000000080000000000000008000000000000000
      8000000000000000FF7F000000000000FE3F000000000000FC1F000000000000
      F80F000000000000F80F000000000000FFFFF83FFFF78000FFFFF11FFFF38000
      8001F39FFF8180008000F7DF008080008000F45F408180008000F55F20F38000
      8380F55F11158000803FF55F0AB980008001F55F044180008001F55F08218000
      80AFF55F101180008089F55F200980008080F77F40058000FFC0F77F00018000
      FFE0F27FFFFF8000FFF9F07FFFFF8000FFFFFFFFFFFFF7FFC1FFC0038C31F7FF
      81FFC003BFFDF7FF003FC003BFFDF7FF001FC003F00FF7FF000FC003F00FF7FF
      0007C003B00DF5FFE003C000B00DF47FE001C000B00DF41FE001C003B00DF40F
      F001C003F00FF403F801C003F00FF403FC03C003BFFDF40FFE07C003BFFDF41F
      FF0FC0038C31F47FFFFFFFFFFFFFF5FF800FFFFF800F800F800F0000800F800F
      800F6DB68007800F80016DB680018001800100008000800180016DB680000001
      80016DB680000001800100008000800180016DB68001800180016DB680018001
      800100008001800180016DB68001800180016DB680018001F0010000F001F001
      F0030000F003F003F0070000F007F007FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      C3C3CFF3F81F0381C7E3C5A3E00F0381C3C3E187E1970381D38BF18FC3E30381
      FBDFE187C7C10001FFFFFFFF01800001FFFFFFFF01800101FBDFE18783E38003
      D18BF18FC7C38103C3C3E187E987C107C7E3C5A3F007C107C3C3CFF3F81FC107
      FFFFFFFFFFFFE38FFFFFFFFFFFFFE38F0000FFFF9FF9FFFF0000FFFF0FF08001
      0000FFFF07E080011818F8FF83C19FF91C38F07FC1839FF90E70E03FE0079FF9
      07E0C01FF00F9FF903C0C20FF81F9FF903C0C707F81F800107E0FF83F00F8001
      0E70FFC1E0078FF11C38FFE1C18388111818FFF383C188510000FFFF07E08851
      0000FFFF0FF088110000FFFF9FF9FFFFFFFFFFF7F00FFF10F00FFFF3C003FFBA
      F00FC081800103BA0000C080818103100000CF81018003FF0006CFF300000381
      0000CFF7010000011FF8C003018000011008C00300C001011008CFF300408003
      F00FC81300608103F00FC85302C0C107F00FC8538181C107F00FC8138001C107
      F00FFFFFC003E38FFFFFFFFFF00FE38FFFFFFFFFFF0FFFFFF9FFFE7FC007FFFF
      F1FFFE7FC003FFFFE01FFE7FC001FFFFC007FE7FC000FFFFE003FE7FC000FFFF
      C103FE7FC000FFFFC1C38001C0008001C7E38001C0038001C383FE7FC003FFFF
      C083FE7FC003FFFFC007FE7FC003FFFFE003FE7FC003FFFFF807FE7FC007FFFF
      FF8FFE7FC00FFFFFFF9FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFFFDFFBFFEFFF
      E7CFFF9FF9FFE7CFE78FFF1FF8FFE3CFE70FFE1FF87FE1CFE60FFC1FF83FE0CF
      E40FF81FF81FE04FE00FF01FF80FE00FE00FE01FF807E00FE00FF01FF80FE00F
      E40FF81FF81FE04FE60FFC1FF83FE0CFE70FFE1FF87FE1CFE78FFF1FF8FFE3CF
      E7CFFF9FF9FFE7CFFFEFFFDFFBFFEFFF00000000000000000000000000000000
      000000000000}
  end
  object cxStyleRepository1: TcxStyleRepository
    Left = 80
    Top = 128
    PixelsPerInch = 96
    object styleOpombaGlava: TcxStyle
      AssignedValues = [svColor, svFont]
      Color = clGradientInactiveCaption
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
    end
  end
end
