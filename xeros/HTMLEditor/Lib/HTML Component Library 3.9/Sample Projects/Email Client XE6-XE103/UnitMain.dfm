object MainForm: TMainForm
  Left = 0
  Top = 0
  Caption = 'Email Client Demo - http://delphihtmlcomponents.com'
  ClientHeight = 971
  ClientWidth = 1518
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  PixelsPerInch = 96
  TextHeight = 13
  object Splitter2: TSplitter
    Left = 225
    Top = 41
    Height = 911
    ExplicitTop = -304
    ExplicitHeight = 1042
  end
  object Panel4: TPanel
    Left = 0
    Top = 41
    Width = 225
    Height = 911
    Align = alLeft
    BevelOuter = bvNone
    TabOrder = 0
    object AccountTree: THtVirtualXMLTree
      Left = 0
      Top = 0
      Width = 225
      Height = 911
      Align = alClient
      DefaultNodeHeight = 20
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Segoe UI Light'
      Font.Style = []
      Header.AutoSizeIndex = 0
      Header.Font.Charset = DEFAULT_CHARSET
      Header.Font.Color = clWindowText
      Header.Font.Height = -11
      Header.Font.Name = 'Tahoma'
      Header.Font.Style = []
      Header.Options = [hoAutoResize, hoColumnResize, hoDrag, hoShowSortGlyphs, hoHeaderClickAutoSort]
      Images = ImageList2
      ParentFont = False
      TabOrder = 0
      TreeOptions.AnimationOptions = [toAnimatedToggle, toAdvancedAnimatedToggle]
      TreeOptions.MiscOptions = [toAcceptOLEDrop, toFullRepaintOnResize, toGridExtensions, toInitOnSave, toToggleOnDblClick, toWheelPanning, toVariableNodeHeight, toEditOnClick]
      TreeOptions.PaintOptions = [toShowButtons, toShowDropmark, toShowRoot, toThemeAware, toUseBlendedImages, toUseExplorerTheme]
      TreeOptions.SelectionOptions = [toExtendedFocus]
      OnFocusChanged = AccountTreeFocusChanged
      HTMLMultiline = True
      Styles.Strings = (
        
          '.virtualtreehint {padding: 5 5 5 5; font-family: "Segoe UI"; fon' +
          't-size: 12px}'
        '.folder {font-size: 12pt}'
        
          '.stop {display: none; vertical-align: middle; float: right; curs' +
          'or: pointer; padding: 0px 2px 0px 2px; margin: 0px 2px 0px 2px; ' +
          ' opacity: 0; border-radius: 50%; }'
        'div:hover .stop {display: inline-block; opacity: 0.5}'
        '.stop:hover {opacity: 1; abackground: orange}'
        '.count {color: blue; font-size: 8pt; display: inline-block; }'
        
          '.info {text-align: center; font-weight: bold; font-size: 8pt; bo' +
          'rder-radius: 50%; background: #60cc30; color: white; padding: 1p' +
          'x 3px 0px 3px; display: inline-block; min-width: 15px}'
        '[data-hint]:hover:before, [data-hint]:hover:after {opacity: 0.7}')
      Active = False
      Scale = 1.000000000000000000
      ColorColDelta = 0
      ImageIndexAttr = 'IMAGEINDEX'
      SQL.Strings = (
        
          'select 0 KEY, 0 email_account_id, '#39'All'#39' name, 0 childcount, 23 i' +
          'mageindex,  '#39'@ACCOUNTALL'#39' name_template'
        'from {iif (Oracle, dual, FIREBIRD, rdb$database)}'
        'union'
        
          'select a.email_account_id KEY, a.email_account_id, a.name, 1 chi' +
          'ldcount, 15 imageindex, '#39'@ACCOUNT'#39' name_template'
        ' from email_accounts a')
      SQLChild.Strings = (
        
          'select email_account_id, folder_id, folder_name  name, 0 childco' +
          'unt, 10 imageindex, '#39'il1'#39' as "_IMAGELIST", '#39'@FOLDER'#39' name_templa' +
          'te, message_count, unread_count, case when unread_count > 0 then' +
          ' '#39'true'#39' else '#39'false'#39' end hasnew, folder_id KEY'
        'from email_folders e where email_account_id={{EMAIL_ACCOUNT_ID}}')
      Templates = <
        item
          Name = 'ACCOUNT'
          Template.Strings = (
            '<div style="line-height: 28px; font-size: 16pt;">{{NAME}}   '
            
              '<a class="stop hint--left   hint--success" data-hint="edit accou' +
              'nt" id="edit"><img src=0 width="18" height="18" /></a>'
            
              '<a class="stop hint--left hint--success" data-hint="get mail" id' +
              '="check"><img src=7 width="18" height="18"/></a>'
            '</div>')
        end
        item
          Name = 'FOLDER'
          Template.Strings = (
            
              '<div style="font-size: 12pt;{{#HASNEW}}font-weight: bold;{{/HASN' +
              'EW}}">{{NAME}}  <span class="count">{{MESSAGE_COUNT}}</span> {{#' +
              'HASNEW}}<span class="info">{{UNREAD_COUNT}}</span>{{/HASNEW}}</d' +
              'iv>')
        end
        item
          Name = 'ACCOUNTALL'
          Template.Strings = (
            '<div style="line-height: 28px; font-size: 16pt;">{{NAME}}   '
            '</div>')
        end>
      OnUrlClick = AccountTreeUrlClick
      AsyncLoading = False
      LoadingImageIndex = 22
      KeyField = 'KEY'
      Columns = <
        item
          Position = 0
          Width = 221
          DataType = ftString
          FieldName = 'NAME'
        end>
    end
  end
  object Panel1: TPanel
    Left = 228
    Top = 41
    Width = 1290
    Height = 911
    Align = alClient
    TabOrder = 1
    object Splitter1: TSplitter
      Left = 1
      Top = 289
      Width = 1288
      Height = 3
      Cursor = crVSplit
      Align = alTop
      ExplicitWidth = 508
    end
    object MailTree: THtVirtualXMLTree
      Left = 1
      Top = 1
      Width = 1288
      Height = 288
      Align = alTop
      Colors.GridLineColor = clHighlight
      DefaultNodeHeight = 50
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Verdana'
      Font.Style = []
      Header.AutoSizeIndex = 1
      Header.Font.Charset = DEFAULT_CHARSET
      Header.Font.Color = clWindowText
      Header.Font.Height = -11
      Header.Font.Name = 'Tahoma'
      Header.Font.Style = []
      Header.Options = [hoAutoResize, hoColumnResize, hoDrag, hoShowSortGlyphs, hoVisible, hoAutoSpring, hoHeaderClickAutoSort]
      Images = ImageList2
      ParentFont = False
      TabOrder = 0
      TreeOptions.MiscOptions = [toAcceptOLEDrop, toFullRepaintOnResize, toGridExtensions, toInitOnSave, toToggleOnDblClick, toWheelPanning, toEditOnClick]
      TreeOptions.PaintOptions = [toShowButtons, toShowDropmark, toThemeAware, toUseBlendedImages, toUseBlendedSelection]
      TreeOptions.SelectionOptions = [toExtendedFocus, toFullRowSelect, toRightClickSelect]
      OnFocusChanged = MailTreeFocusChanged
      Styles.Strings = (
        
          '.virtualtreehint {padding: 5 5 5 5; font-family: "Segoe UI"; fon' +
          't-size: 12px}'
        
          '.info {text-align: center; border-radius: 50%; background: #aabb' +
          'dd; color: white; padding: 2px 0px 0px 0px; display: inline-bloc' +
          'k; min-width: 16px}'
        'a {text-decoration: none; color: inherit;}'
        'a:hover {text-decoration: underline}')
      OnGetImage = MailViewGetImage
      Active = False
      Scale = 1.000000000000000000
      OddRowColor = 16449535
      EvenRowColor = 16777210
      ColorColDelta = 0
      SQL.Strings = (
        
          'select m.msg_id, m.mail_uid, mail_from, mail_to, mail_subject, r' +
          'eceived, m.annotation,'
        
          'mail_from_name, sent, message_size, state, folder, attachment_co' +
          'unt, body_format, decode(state, 0, '#39'true'#39', '#39'false'#39') unread'
        'from email_messages m where folder=1'
        'order by sent desc')
      Templates = <
        item
          Name = 'BODY'
          Template.Strings = (
            
              '<div style="max-width: 900px; min-width: 900px; max-height: 700p' +
              'x">'
            '{{{MAIL_BODY}}}'
            '</div>')
        end
        item
          Name = 'ATTACH'
          Template.Strings = (
            '<style>'
            ''
            
              'td {white-space: nowrap; text-overflow: ellipsis; padding: 3px 1' +
              'px}'
            'a {text-decoration: none}'
            'a:hover {text-decoration: underline}'
            ' input[type=checkbox]{'
            '  width   : 28px;'
            '  margin  : 0;'
            '  padding : 0;'
            '  opacity : 0;'
            ' }'
            ' input[type=checkbox] + label{'
            '  display: inline-block;'
            '  margin-left  : -28px;'
            '  padding-left : 28px;'
            '  background   : url('#39'9'#39') no-repeat;'
            '  line-height  : 17px;'
            ' }'
            ' input[type=checkbox]:checked + label{'
            '  background-position : 0 0;'
            '  background   : url('#39'8'#39') no-repeat;'
            ' }'
            ' .info {'
            ' margin: 5 5 5 5;'
            '  width: auto;'
            '  padding: 0 0;'
            '  height: auto;'
            '  overflow: hidden;'
            '  position: relative;'
            '  top: 0px;'
            '  left: 0px;'
            '  transition: 0.5s ease;'
            '  vertical-align: bottom;'
            ' }'
            'label {'
            'font-size: 15px;'
            'cursor: pointer;'
            '}'
            'label:hover {text-decoration: underline}'
            
              ' input:checked + label +div .info {height: 0px;   left: -50px; t' +
              'op: -50px; }'
            ''
            '</style>'
            ''
            '<datapacket width="150" >'
            '<metadata autosort="true" header="false">'
            '   <FIELDS>'
            
              '     <FIELD name="FILE_NAME" caption="'#1060#1072#1081#1083'" template="<a href='#39' ' +
              #39'><img src=/form/il1/6> #</a>  <span color=gray>@FILE_SIZE@</spa' +
              'n>"/>'
            '   </FIELDS>'
            '   <SQL>'
            '    select  file_name, file_size/1024 file_size '
            '    from email_attachments'
            '    where msg_id={{MSG_ID}}  and file_name <> '#39#39
            '   </SQL>'
            '  </metadata>'
            '</datapacket>')
        end
        item
          Name = 'SAMESENDER'
          Template.Strings = (
            '<report-objects>'
            
              ' <object name="MAILS" sql="select  msg_id, sent, mail_subject, a' +
              'nnotation from email_messages where mail_from='#39'{{MAIL_FROM}}'#39'  o' +
              'rder by sent desc" />'
            '</report-objects>'
            ''
            '<style>'
            
              '.mail {min-width: 800px; aborder: solid silver 1px;  margin: 8px' +
              ' 8px; padding: 5px 5px; background: white; box-shadow: 0px 0px 3' +
              'px #aaa;}'
            '.date {color: navy; font-size: 11pt;}'
            '.subject {white-space: pre; font-weight: bold; font-size: 11pt;}'
            '.hr {border-bottom: solid silver 1px; margin: 10px 0px 10px 0px}'
            '</style>'
            ''
            '<script type="passcript">'
            'procedure viewbody(E: TElement; Msg: integer);'
            'begin'
            
              '  E.InnerHTML := '#39'<div class="hr"></div>'#39'+ SQLAdapter.Select('#39'se' +
              'lect mail_body from email_messages where msg_id=:1'#39', [Msg]);'
            'end;'
            '</script>'
            ''
            '{{#MAILS.ROWDATA}}'
            '<div class="mail">'
            
              ' <span class="date">{{SENT}}</span> <span class="subject">{{MAIL' +
              '_SUBJECT}}</span>'
            ' <div>'
            
              ' <span class="annotation">{{ANNOTATION}} <a href="#" onClick="vi' +
              'ewbody(this.parent.parent, {{MSG_ID}})">More...</a></span>'
            ' </div>'
            '</div>'
            '{{/MAILS.ROWDATA}}'
            ' '
            ' ')
        end>
      OnUrlClick = MailTreeUrlClick
      AsyncLoading = False
      LoadingImageIndex = -1
      KeyField = 'MSG_ID'
      Columns = <
        item
          Position = 0
          Width = 225
          DataType = ftString
          FieldName = 'MAIL_FROM_NAME'
          Template = 
            '<div  style="white-space: nowrap"><a  href="{{MAIL_FROM}}">{{MAI' +
            'L_FROM_NAME}}</a></div><div color="gray" style="white-space: now' +
            'rap"><a href="{{MAIL_FROM}}" title="{{HINTS.SAMESENDER}}">{{MAIL' +
            '_FROM}}</a></div>'
          ImageExpression = 'iif(state=0, 16, 17)'
          WideText = 'From'
        end
        item
          MaxWidth = 600
          MinWidth = 200
          Position = 1
          Width = 600
          DataType = ftString
          FieldName = 'MAIL_SUBJECT'
          Template = 
            '<div style="white-space: pre; margin-bottom: 2px;{{#UNREAD}}font' +
            '-weight: bold;{{/UNREAD}}">{{MAIL_SUBJECT}}</div><div style="col' +
            'or: gray; font-size: 8pt; max-height: 28px; overflow: hidden;">{' +
            '{_VALUE}}</span>'
          Expression = 'trim(ANNOTATION)'
          WideText = 'Subject'
        end
        item
          Alignment = taCenter
          MaxWidth = 150
          MinWidth = 100
          Position = 2
          Width = 143
          DataType = ftString
          Expression = 
            'iif(StrtoDateFmt(Sent, '#39'yyyy-mm-dd'#39')=Date(), '#39#39' , iif(Startofthe' +
            'Year(StrtoDateFmt(Sent, '#39'yyyy-mm-dd'#39'))=StartoftheYear(Date()),  ' +
            'FormatDateTime( '#39'dd-MMMM'#39', StrtoDateFmt(Sent, '#39'yyyy-mm-dd'#39')) + '#39 +
            '<br>'#39','#13#10'   FormatDateTime( '#39'dd-mm-yyyy'#39', StrtoDateFmt(Sent, '#39'yyy' +
            'y-mm-dd'#39')) + '#39'<br>'#39')) '#13#10'+ '#39'<c:navy>'#39'+copy(Sent, pos('#39' '#39', Sent)+1' +
            ', 10)'
          SortExpression = 'StrtoDateFmt(Sent, '#39'yyyy-mm-dd'#39')'
          WideText = 'Sent'
        end
        item
          MaxWidth = 150
          MinWidth = 100
          Position = 3
          Width = 128
          DataType = ftFloat
          FieldName = 'MESSAGE_SIZE'
          Expression = 
            'iif(Message_Size='#39#39', '#39#39', iif(iStrtoFloat(Message_Size)<1024, Mes' +
            'sage_Size+'#39' bytes'#39', iif(iStrtoFloat(Message_Size)<1024*1024, For' +
            'matFloat('#39'0.#'#39', iStrtoFloat(Message_Size)/1024)+'#39' KB'#39', FormatFlo' +
            'at('#39'0.#'#39', iStrtoFloat(Message_Size)/(1024*1024))+'#39' MB'#39')))'
          SortExpression = 'iStrtoFloat(Message_Size)'
          WideText = 'Size'
        end
        item
          MaxWidth = 130
          MinWidth = 100
          Position = 4
          Width = 130
          DataType = ftString
          FieldName = 'ATTACHMENTS'
          TemplateExpression = 
            'iif(attachment_count='#39'0'#39', '#39#39', '#39'<img src="/form/il1/6">  <span cl' +
            'ass="info" title="{{HINTS.ATTACH}}">{{ATTACHMENT_COUNT}}</span>'#39 +
            ')'
          SortExpression = 'istrtofloat(attach_count)'
          WideText = 'Files'
        end>
    end
    object pnl1: TPanel
      Left = 1
      Top = 292
      Width = 1288
      Height = 618
      Align = alClient
      BevelOuter = bvNone
      TabOrder = 1
      object spl2: TSplitter
        Left = 1076
        Top = 0
        Height = 618
        Align = alRight
        ExplicitLeft = 272
        ExplicitTop = 272
        ExplicitHeight = 100
      end
      object AttachPanel: THtPanel
        Left = 1079
        Top = 0
        Width = 209
        Height = 618
        Align = alRight
        BevelInner = bvLowered
        Caption = 'AttachPanel'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = 17
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        Touch.InteractiveGestures = [igZoom, igPan, igPressAndTap]
        Touch.InteractiveGestureOptions = [igoPanSingleFingerHorizontal, igoPanSingleFingerVertical, igoPanInertia]
        Touch.ParentTabletOptions = False
        Touch.TabletOptions = [toPressAndHold, toSmoothScrolling]
        Visible = False
        Styles.Strings = (
          'body {padding: 5px 5px; background: white}'
          'img {margin: 0px 5px; vertical-align: baseline  }'
          '.file {margin: 3px 3px; '
          '         padding: 2px 3px; '
          '         width: 90%; '
          '         min-width: 120px; '
          '         overflow: hidden;'
          '         font-size: 8pt; '
          '         border-radius: 5px; '
          '        white-space: pre;'
          '}'
          
            '.desc {font-size: 12px; text-align: center; display: inline; ver' +
            'tical-align: middle}'
          
            '.file:hover {border: solid #aaccff 1px; background: linear-gradi' +
            'ent(top, #eff9ff %0, #d0e0f0 30%, #d5e5ff);   }'
          
            '.file:active {background: linear-gradient(top, #ddeef0, #e5f5ff)' +
            '; }')
        VerticalScrollBar = hsbAlways
        HighlightTextColor = 0
      end
      object pnl2: TPanel
        Left = 0
        Top = 0
        Width = 1076
        Height = 618
        Align = alClient
        BevelOuter = bvNone
        TabOrder = 1
        object Panel2: TPanel
          Left = 0
          Top = 0
          Width = 1076
          Height = 45
          Align = alTop
          BevelOuter = bvNone
          TabOrder = 0
          object Panel3: TPanel
            Left = 0
            Top = 0
            Width = 137
            Height = 45
            Align = alLeft
            BevelOuter = bvNone
            TabOrder = 0
            object MsgToolbar: TToolBar
              Left = 0
              Top = 0
              Width = 137
              Height = 75
              ButtonHeight = 38
              ButtonWidth = 39
              Caption = 'MsgToolbar'
              Enabled = False
              Images = ImageList2
              List = True
              ParentShowHint = False
              ShowHint = True
              TabOrder = 0
              object SearchBtn: TToolButton
                Left = 0
                Top = 0
                Hint = 'Search in message text'
                Caption = 'SearchBtn'
                ImageIndex = 8
                OnClick = SearchBtnClick
              end
              object PrintBtn: TToolButton
                Left = 39
                Top = 0
                Hint = 'Print message'
                Caption = 'PrintBtn'
                ImageIndex = 10
                OnClick = PrintBtnClick
              end
              object TrashBtn: TToolButton
                Left = 78
                Top = 0
                Hint = 'Delete message'
                Caption = 'TrashBtn'
                ImageIndex = 11
                OnClick = TrashBtnClick
              end
            end
          end
          object FromToPanel: THtReportPanel
            Left = 137
            Top = 0
            Width = 939
            Height = 45
            Align = alClient
            BevelOuter = bvNone
            Caption = 'FromToPanel'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Segoe UI'
            Font.Style = []
            ParentFont = False
            TabOrder = 1
            Touch.InteractiveGestures = [igZoom, igPan, igPressAndTap]
            Touch.InteractiveGestureOptions = [igoPanSingleFingerHorizontal, igoPanSingleFingerVertical, igoPanInertia]
            Touch.ParentTabletOptions = False
            Touch.TabletOptions = [toPressAndHold, toSmoothScrolling]
            Styles.Strings = (
              'a {text-decoration: none; color: inherit;}'
              'a:hover {text-decoration: underline}')
            HighlightTextColor = 0
            Template.Strings = (
              '<table><tr>'
              
                '<td><b>From:</b></td><td><a> {{MAIL_FROM_NAME}}</a> <span color=' +
                '"gray"> {{MAIL_FROM}} </span>  <b>To:</b> {{MAIL_TO_NAME}} <span' +
                ' color="gray"> {{MAIL_TO}} </span> </td></tr>'
              '<tr><td>'
              '<b>Subject:</b></td><td> {{MAIL_SUBJECT}} </td></tr>'
              '</table>')
            MasterTree = MailTree
          end
        end
        object Tabs: TTabControl
          Left = 0
          Top = 45
          Width = 1076
          Height = 573
          Align = alClient
          TabOrder = 1
          TabPosition = tpBottom
          Tabs.Strings = (
            'Main')
          TabIndex = 0
          OnChange = TabsChange
          object MailView: THtmlEditor
            Left = 4
            Top = 4
            Width = 1068
            Height = 547
            Cursor = crIBeam
            Align = alClient
            Color = clWindow
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = 16
            Font.Name = 'Segoe UI'
            Font.Style = []
            ParentBackground = False
            ParentFont = False
            TabOrder = 0
            TabStop = True
            Touch.InteractiveGestures = [igZoom, igPan, igPressAndTap]
            Touch.InteractiveGestureOptions = [igoPanSingleFingerHorizontal, igoPanSingleFingerVertical, igoPanInertia]
            Touch.ParentTabletOptions = False
            Touch.TabletOptions = [toPressAndHold, toSmoothScrolling]
            BackgroundImageLoading = True
            HTML.Strings = (
              '<style>'
              '.fa {color: #eee; font-size: 500pt;}'
              '</style>'
              '<body>'
              
                '<div style="position: fixed; text-align: center; width: 100%"><i' +
                ' class="fa fa-envelope-o"></i></div>'
              
                '<p style="color: silver; font-size: 18pt;text-align: center;">No' +
                ' message selected</p>'
              '</body>')
            OnGetImage = MailViewGetImage
            OnURLEnter = MailViewURLEnter
            OnURLExit = MailViewURLExit
            Styles.Strings = (
              'body {margin: 8 8} td, th {resize: horizontal}')
            TouchScroll = False
            HighlightTextColor = 0
            ReadOnly = True
            BlockHighlightColor = 1356914784
            Encoding = heDefault
            Options = []
            DefaultParaTag = 'p'
          end
        end
      end
    end
  end
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 1518
    Height = 41
    ButtonHeight = 38
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Images = ImageList2
    ParentShowHint = False
    ShowHint = True
    TabOrder = 2
    object AddAccountBtn: TToolButton
      Left = 0
      Top = 0
      Hint = 'Add account'
      Caption = 'AddAccountBtn'
      ImageIndex = 4
      OnClick = AddAccountBtnClick
    end
    object LoadMailBtn: TToolButton
      Left = 39
      Top = 0
      Hint = 'Get new mail'
      Caption = 'LoadMailBtn'
      ImageIndex = 7
      OnClick = LoadMailBtnClick
    end
    object ToolButton1: TToolButton
      Left = 78
      Top = 0
      Hint = 'Close application'
      Caption = 'ToolButton1'
      ImageIndex = 3
      OnClick = ToolButton1Click
    end
    object ToolButton6: TToolButton
      Left = 117
      Top = 0
      Width = 8
      Caption = 'ToolButton6'
      ImageIndex = 4
      Style = tbsSeparator
    end
    object SearchEdit: TButtonedEdit
      Left = 125
      Top = 0
      Width = 313
      Height = 38
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -19
      Font.Name = 'Tahoma'
      Font.Style = []
      Images = ImageList2
      LeftButton.ImageIndex = 3
      ParentFont = False
      RightButton.ImageIndex = 8
      RightButton.Visible = True
      TabOrder = 0
      OnChange = SearchEditChange
    end
  end
  object HtStatusBar1: THtStatusBar
    Left = 0
    Top = 952
    Width = 1518
    Height = 19
    Panels = <
      item
        Style = psOwnerDraw
        Width = 500
      end>
  end
  object ImageList2: TImageList
    ColorDepth = cd32Bit
    Height = 32
    Width = 32
    Left = 160
    Top = 80
    Bitmap = {
      494C010119007800D00120002000FFFFFFFF2110FFFFFFFFFFFFFFFF424D3600
      000000000000360000002800000080000000E0000000010020000000000000C0
      0100000000000000000000000000000000000000000000000000000000000000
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
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000005F387F01BF70FF00BE6FFF00BD6FFF00BC6EFF00BB6DFF00BA6CFF00B9
      6BFF00B86AFF00B769FF00B668FF00B567FF00B467FF00B366FF00B365FF00B2
      65FF00B164FF00B163FF00B063FF00AF62FF00AF62FF00AF62FF00AF62FF0057
      307F000000000000000000000000000000000000000000000000000000000000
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
      00000000000000000000000000000000000000000000000000000000000003C1
      73FF02C072FF01BF71FF01BF70FF00BE6FFF00BD6FFF00BC6EFF00BB6DFF00BA
      6CFF00B96BFF00B86AFF00B769FF00B668FF00B567FF00B467FF00B366FF00B3
      65FF00B265FF00B164FF00B163FF00B063FF00AF62FF00AF62FF00AF62FF00AF
      62FF00AF62FF0000000000000000000000000000000000000000000000000000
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
      000000000000000000000000000000000000000000000000000002613A7F05C2
      74FF03C173FF02C072FF01BF71FF01BF70FF00BE6FFF00BD6FFF00BC6EFF00BB
      6DFF00BA6CFF00B96BFF00B86AFF00B769FF00B668FF00B567FF00B467FF00B3
      66FF00B365FF00B265FF00B164FF00B163FF00B063FF00AF62FF00AF62FF00AF
      62FF00AF62FF0057307F00000000000000000000000000000000000000000000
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
      000000000000000000000000000000000000000000000000000007C476FF06C3
      75FF05C274FF03C173FF02C072FF01BF71FF01BF70FF00BE6FFF00BD6FFF00BC
      6EFF00BB6DFF00BA6CFF00B96BFF00B86AFF00B769FF00B668FF00B567FF00B4
      67FF00B366FF00B365FF00B265FF00B164FF00B163FF00B063FF00AF62FF00AF
      62FF00AF62FF00AF62FF00000000000000000000000000000000000000000000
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
      000000000000000000000000000000000000000000000000000009C477FF07C4
      76FF06C375FF05C274FF03C173FF02C072FF01BF71FF01BF70FF00BE6FFF00BD
      6FFF00BC6EFF00BB6DFF00BA6CFF00B96BFF00B86AFF00B769FF00B668FF00B5
      67FF00B467FF00B366FF00B365FF00B265FF00B164FF00B163FF00B063FF00AF
      62FF00AF62FF00AF62FF00000000000000000000000000000000000000000000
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
      00000000000000000000000000000000000000000000000000000BC577FF09C4
      77FF07C476FF06C375FF05C274FF03C173FF02C072FF01BF71FF01BF70FF00BE
      6FFF00BD6FFF00BC6EFF00BB6DFF00BA6CFF00B96BFF00B86AFF00B769FF00B6
      68FF00B567FF00B467FF00B366FF00B365FF00B265FF00B164FF00B163FF00B0
      63FF00AF62FF00AF62FF00000000000000000000000000000000000000000000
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
      00000000000000000000000000000000000000000000000000000EC678FF0BC5
      77FF09C477FF07C476FF06C375FF05C274FF83E6BEFFD8FFEFFFD8FFEFFFD8FF
      EFFFD8FFEFFFD8FFEFFFD8FFEFFFD8FFEFFFD8FFEFFFD8FFEFFFD8FFEFFFD8FF
      EFFFD8FFEFFFD8FFEFFFD8FFEFFF82E1B9FF00B365FF00B265FF00B164FF00B1
      63FF00B063FF00AF62FF00000000000000000000000000000000000000000000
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
      000000000000000000000000000000000000000000000000000010C779FF0EC6
      78FF0BC577FF09C477FF07C476FF06C375FFD9FFEFFFD9FFEFFFD9FFEFFFD9FF
      EFFFD9FFEFFFD9FFEFFFD9FFEFFFD9FFEFFFD9FFEFFFD9FFEFFFD9FFEFFFD9FF
      EFFFD9FFEFFFD9FFEFFFD9FFEFFFD9FFEFFF00B366FF00B365FF00B265FF00B1
      64FF00B163FF00B063FF00000000000000000000000000000000000000000000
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
      000000000000000000000000000000000000000000000000000013C77AFF10C7
      79FF0EC678FF0BC577FF09C477FF07C476FFDCFFF0FFDCFFF0FFDCFFF0FFDCFF
      F0FFDCFFF0FFDCFFF0FFDCFFF0FFDCFFF0FFDCFFF0FFDCFFF0FFDCFFF0FFDCFF
      F0FFDCFFF0FFDCFFF0FFDCFFF0FFDCFFF0FF00B467FF00B366FF00B365FF00B2
      65FF00B164FF00B163FF00000000000000000000000000000000000000000000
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
      000000000000000000000000000000000000000000000000000016C87BFF13C7
      7AFF10C779FF0EC678FF0BC577FF09C477FFDEFFF1FFDEFFF1FFDEFFF1FFDEFF
      F1FFDEFFF1FFDEFFF1FFDEFFF1FFDEFFF1FFDEFFF1FFDEFFF1FFDEFFF1FFDEFF
      F1FFDEFFF1FFDEFFF1FFDEFFF1FFDEFFF1FF00B567FF00B467FF00B366FF00B3
      65FF00B265FF00B164FF00000000000000000000000000000000000000000000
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
      000000000000000000000000000000000000000000000000000019C97CFF16C8
      7BFF13C77AFF10C779FF0EC678FF0BC577FFE1FFF3FFE1FFF3FFE1FFF3FFE1FF
      F3FFE1FFF3FFE1FFF3FFE1FFF3FFE1FFF3FFE1FFF3FFE1FFF3FFE1FFF3FFE1FF
      F3FFE1FFF3FFE1FFF3FFE1FFF3FFE1FFF3FF00B668FF00B567FF00B467FF00B3
      66FF00B365FF00B265FF00000000000000000000000000000000000000000000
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
      00000000000000000000000000000000000000000000000000001CC97DFF19C9
      7CFF16C87BFF13C77AFF10C779FF0EC678FFE4FFF4FFE4FFF4FFE4FFF4FFE4FF
      F4FFE4FFF4FFE4FFF4FFE4FFF4FFE4FFF4FFE4FFF4FFE4FFF4FFE4FFF4FFE4FF
      F4FFE4FFF4FFE4FFF4FFE4FFF4FFE4FFF4FF00B769FF00B668FF00B567FF00B4
      67FF00B366FF00B365FF00000000000000000000000000000000000000000000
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
      000000000000000000000000000000000000000000000000000020CA7EFF1CC9
      7DFF19C97CFF16C87BFF13C77AFF10C779FFE7FFF5FFE7FFF5FFE7FFF5FFE7FF
      F5FFE7FFF5FFE7FFF5FFE7FFF5FFE7FFF5FFE7FFF5FFE7FFF5FFE7FFF5FFE7FF
      F5FFE7FFF5FFE7FFF5FFE7FFF5FFE7FFF5FF00B86AFF00B769FF00B668FF00B5
      67FF00B467FF00B366FF00000000000000000000000000000000000000000000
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
      000000000000000000000000000000000000000000000000000023CB80FF20CA
      7EFF1CC97DFF19C97CFF16C87BFF13C77AFFEAFFF7FFEAFFF7FFEAFFF7FFEAFF
      F7FFEAFFF7FFEAFFF7FFEAFFF7FFEAFFF7FFEAFFF7FFEAFFF7FFEAFFF7FFEAFF
      F7FFEAFFF7FFEAFFF7FFEAFFF7FFEAFFF7FF00B96BFF00B86AFF00B769FF00B6
      68FF00B567FF00B467FF00000000000000000000000000000000000000000000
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
      000000000000000000000000000000000000000000000000000027CB81FF23CB
      80FF20CA7EFF1CC97DFF19C97CFF16C87BFFEEFFF8FFEEFFF8FFEEFFF8FFEEFF
      F8FFEEFFF8FFEEFFF8FFEEFFF8FFEEFFF8FFEEFFF8FFEEFFF8FFEEFFF8FFEEFF
      F8FFEEFFF8FFEEFFF8FFEEFFF8FFEEFFF8FF00BA6CFF00B96BFF00B86AFF00B7
      69FF00B668FF00B567FF00000000000000000000000000000000000000000000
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
      00000000000000000000000000000000000000000000000000002BCC82FF27CB
      81FF23CB80FF20CA7EFF1CC97DFF19C97CFFF1FFF9FFF1FFF9FFF1FFF9FFF1FF
      F9FFF1FFF9FFF1FFF9FFF1FFF9FFF1FFF9FFF1FFF9FFF1FFF9FFF1FFF9FFF1FF
      F9FFF1FFF9FFF1FFF9FFF1FFF9FFF1FFF9FF00BB6DFF00BA6CFF00B96BFF00B8
      6AFF00B769FF00B668FF00000000000000000000000000000000000000000000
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
      00000000000000000000000000000000000000000000000000002ECD83FF2BCC
      82FF27CB81FF23CB80FF20CA7EFF1CC97DFFF4FFFAFFF4FFFAFFF4FFFAFFF4FF
      FAFFF4FFFAFFF4FFFAFFF4FFFAFFF4FFFAFFF4FFFAFFF4FFFAFFF4FFFAFFF4FF
      FAFFF4FFFAFFF4FFFAFFF4FFFAFFF4FFFAFF00BC6EFF00BB6DFF00BA6CFF00B9
      6BFF00B86AFF00B769FF00000000000000000000000000000000000000000000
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
      000000000000000000000000000000000000000000000000000032CD84FF2ECD
      83FF2BCC82FF27CB81FF23CB80FF20CA7EFFF7FFFCFFF7FFFCFFF7FFFCFFF7FF
      FCFFF7FFFCFFF7FFFCFFF7FFFCFFF7FFFCFFF7FFFCFFF7FFFCFFF7FFFCFFF7FF
      FCFFF7FFFCFFF7FFFCFFF7FFFCFFF7FFFCFF00BD6FFF00BC6EFF00BB6DFF00BA
      6CFF00B96BFF00B86AFF00000000000000000000000000000000000000000000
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
      000000000000000000000000000000000000000000000000000036CE85FF32CD
      84FF2ECD83FF2BCC82FF27CB81FF23CB80FFF9FFFDFFF9FFFDFFF9FFFDFFF9FF
      FDFFF9FFFDFFF9FFFDFFF9FFFDFFF9FFFDFFF9FFFDFFF9FFFDFFF9FFFDFFF9FF
      FDFFF9FFFDFFF9FFFDFFF9FFFDFFF9FFFDFF00BE6FFF00BD6FFF00BC6EFF00BB
      6DFF00BA6CFF00B96BFF00000000000000000000000000000000000000000000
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
      00000000000000000000000000000000000000000000000000003ACF86FF36CE
      85FF32CD84FF2ECD83FF2BCC82FF27CB81FFFCFFFEFFFCFFFEFFFCFFFEFFFCFF
      FEFFFCFFFEFFFCFFFEFFFCFFFEFFFCFFFEFFFCFFFEFFFCFFFEFFFCFFFEFFFCFF
      FEFFFCFFFEFFFCFFFEFFFCFFFEFFFCFFFEFF01BF70FF00BE6FFF00BD6FFF00BC
      6EFF00BB6DFF00BA6CFF00000000000000000000000000000000000000000000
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
      00000000000000000000000000000000000000000000000000003DCF87FF3ACF
      86FF36CE85FF32CD84FF2ECD83FF2BCC82FFFDFFFEFFFDFFFEFFFDFFFEFFFDFF
      FEFFFDFFFEFFFDFFFEFFFDFFFEFFFDFFFEFFFDFFFEFFFDFFFEFFFDFFFEFFFDFF
      FEFFFDFFFEFFFDFFFEFFFDFFFEFFFDFFFEFF01BF71FF01BF70FF00BE6FFF00BD
      6FFF00BC6EFF00BB6DFF00000000000000000000000000000000000000000000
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
      000000000000000000000000000000000000000000000000000041D088FF3DCF
      87FF3ACF86FF36CE85FF32CD84FF2ECD83FFABEBCDFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF9BE6C7FF02C072FF01BF71FF01BF70FF00BE
      6FFF00BD6FFF00BC6EFF00000000000000000000000000000000000000000000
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
      000000000000000000000000000000000000000000000000000044D188FF41D0
      88FF3DCF87FF3ACF86FF36CE85FF32CD84FF2ECD83FF2BCC82FF27CB81FF23CB
      80FF20CA7EFF1CC97DFF19C97CFF16C87BFF13C77AFF10C779FF0EC678FF0BC5
      77FF09C477FF07C476FF06C375FF05C274FF03C173FF02C072FF01BF71FF01BF
      70FF00BE6FFF00BD6FFF00000000000000000000000000000000000000000000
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
      000000000000000000000000000000000000000000000000000048D189FF44D1
      88FF41D088FF3DCF87FF3ACF86FF36CE85FF32CD84FF2ECD83FF2BCC82FF27CB
      81FF23CB80FF20CA7EFF1CC97DFF19C97CFF16C87BFF13C77AFF10C779FF0EC6
      78FF0BC577FF09C477FF07C476FF06C375FF05C274FF03C173FF02C072FF01BF
      71FF01BF70FF00BE6FFF00000000000000000000000000000000000000000000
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
      00000000000000000000000000000000000000000000000000004BD28AFF48D1
      89FF44D188FF41D088FF3DCF87FF3ACF86FF36CE85FF32CD84FF2ECD83FF2BCC
      82FF27CB81FF23CB80FF20CA7EFF1CC97DFF19C97CFF16C87BFF13C77AFF10C7
      79FF0EC678FF0BC577FF09C477FF07C476FF06C375FF05C274FF03C173FF02C0
      72FF01BF71FF01BF70FF00000000000000000000000000000000000000000000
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
      00000000000000000000000000000000000000000000000000002669457F4BD2
      8AFF48D189FF44D188FF41D088FF3DCF87FF3ACF86FF36CE85FF32CD84FF2ECD
      83FF2BCC82FF27CB81FF23CB80FF20CA7EFF1CC97DFF19C97CFF16C87BFF13C7
      7AFF10C779FF0EC678FF0BC577FF09C477FF07C476FF06C375FF05C274FF03C1
      73FF02C072FF005F387F00000000000000000000000000000000000000000000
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
      0000000000000000000000000000000000000000000000000000000000004ED2
      8BFF4BD28AFF48D189FF44D188FF41D088FF3DCF87FF3ACF86FF36CE85FF32CD
      84FF2ECD83FF2BCC82FF27CB81FF23CB80FF20CA7EFF1CC97DFF19C97CFF16C8
      7BFF13C77AFF10C779FF0EC678FF0BC577FF09C477FF07C476FF06C375FF05C2
      74FF03C173FF0000000000000000000000000000000000000000000000000000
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
      00002669457F4BD28AFF48D189FF44D188FF41D088FF3DCF87FF3ACF86FF36CE
      85FF32CD84FF2ECD83FF2BCC82FF27CB81FF23CB80FF20CA7EFF1CC97DFF19C9
      7CFF16C87BFF13C77AFF10C779FF0EC678FF0BC577FF09C477FF07C476FF0261
      3A7F000000000000000000000000000000000000000000000000000000000000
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
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000070D1215243C
      57643C6491A64E80BCD65A93D8F65D99E0FF5D99E0FF5A93D8F64E80BCD63C64
      91A6243C5764070D121500000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000E3E3E3FFB2B2B2FFB2B2B2FFE3E3E3FF000000000000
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
      000000000000000000000000000000000000121D2A303E6593A95B96DBFA5D99
      E0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5D99
      E0FF5D99E0FF5B96DBFA3E6593A9121D2A300000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000F8F8F8FF000000000000
      000000000000F1F1F1FF999999FF999999FFA4A0A0FF999999FFF1F1F1FF0000
      00000000000000000000F8F8F8FF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000DBC9B0FFE0D3C0FFE0D3C0FFE0D3C0FFE0D3C0FFE0D3C0FFE0D3C0FFE0D3
      C0FFE0D3C0FFDED1BEFFDCCFBCFFD7CBB8FFD4C7B5FFCFC3B2FFC7B8A3FF8784
      7EB9000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000004080C0E385C879A5C98DEFD5D99E0FF5D99E0FF5D99
      E0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5D99
      E0FF5D99E0FF5D99E0FF5D99E0FF5C98DEFD385C879A04080C0E000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000E3E3E3FFA4A0A0FF999999FFC0C0C0FF0000
      000000000000E3E3E3FF999999FFA4A0A0FF999999FFA4A0A0FFDDDDDDFF0000
      000000000000C0C0C0FFA4A0A0FFA4A0A0FFDDDDDDFF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000007AA3B200AFE9FF00AFE9FF00AFE9FF00AFE9FF00AF
      E9FF00A9E1FF009CD0FF009ACDFF009ACDFF009ACDFF009ACDFF009CD0FF00A9
      E1FF00AFE9FF00AFE9FF00AFE9FF00AFE9FF00AFE9FF007AA3B2000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000E1D4C1FFE8E1D7FFE8E1D7FFE8E1D7FFE8E1D7FFE8E1D7FFE8E1D7FFE8E1
      D7FFE8E1D7FFE8E1D7FFE7E0D6FFE3DDD3FFE0D9CFFFDBD5CBFFD5CDC1FFD1CA
      C1FFC9C3BAFF0000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000101C282E5084C2DD5D99E0FF5D99E0FF5D99E0FF5D99E0FF5D99
      E0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5D99
      E0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5084C2DD101C282E0000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000F8F8F8FFA4A0A0FF999999FFA4A0A0FF999999FFDDDD
      DDFF00000000F1F1F1FFA4A0A0FF999999FF999999FFA4A0A0FFF8F8F8FF0000
      0000D7D7D7FF999999FFA4A0A0FF999999FFA4A0A0FFF8F8F8FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000AFE9FF00AFE9FF00AFE9FF00AFE9FF00AFE9FF00AF
      E9FF009CD0FFD3ECF0FFD3ECF0FFD3ECF0FFD3ECF0FFD3ECF0FFD3ECF0FF009C
      D0FF00AFE9FF00AFE9FF00AFE9FF00AFE9FF00AFE9FF00AFE9FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000E2D4C2FFE9E2D8FFE9E2D8FFE9E2D8FFE9E2D8FFE9E2D8FFE9E2D8FFE9E2
      D8FFE9E2D8FFE9E2D8FFE9E2D8FFE8E1D7FFE4DED4FFE1DAD0FFDCD6CCFFDED8
      CFFFD7D0C7FFCFC9BFFF00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00001523343B5890D2F05D99E0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5D99
      E0FF5D99E0FF5D99E0FF5D99E0FF5992D5FF5992D5FF5D99E0FF5D99E0FF5D99
      E0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5890D2F01523
      343B000000000000000000000000000000000000000000000000000000000000
      00000000000000000000F8F8F8FF999999FFA4A0A0FF999999FF999999FFCCCC
      CCFF0000000000000000EAEAEAFFC0C0C0FFC0C0C0FFEAEAEAFF000000000000
      0000CBCBCBFF999999FFA4A0A0FF999999FFA4A0A0FFF8F8F8FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000AFE9FF00AFE9FF00AFE9FF00AFE9FF00AFE9FF00AF
      E9FF009ACDFFD6EDF1FFD6EDF1FFD6EDF1FFD6EDF1FFD6EDF1FFD6EDF1FF009A
      CDFF00AFE9FF00AFE9FF00AFE9FF00AFE9FF00AFE9FF00AFE9FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000E2D5C2FFE9E3D9FFE9E3D9FFE9E3D9FFE9E3D9FFE9E3D9FFE9E3D9FFE9E3
      D9FFE9E3D9FFE9E3D9FFE9E3D9FFE9E3D9FFE8E2D8FFE5DFD6FFE2DCD2FFE9E3
      DAFFE3DDD4FFDCD6CDFFD5CEC5FF000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000101C
      282E5890D2F05D99E0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5C97DDFF5C97
      DDFF5D99E0FF5D99E0FF5D99E0FF86ABD7FF86AAD6FF5D99E0FF5D99E0FF5D99
      E0FF5C97DDFF5C97DDFF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5890
      D2F0101C282E0000000000000000000000000000000000000000000000000000
      0000000000000000000000000000C0C0C0FF999999FF999999FFA4A0A0FFEAEA
      EAFF000000000000000000000000000000000000000000000000000000000000
      0000EAEAEAFFA4A0A0FF999999FF999999FFC0C0C0FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000001B0EAFF01B0EAFF01B0EAFF01B0EAFF01B0EAFF01B0
      EAFF019BCEFFDBF0F3FFDBF0F3FFDBF0F3FFDBF0F3FFDBF0F3FFDBF0F3FF019B
      CEFF01B0EAFF01B0EAFF01B0EAFF01B0EAFF01B0EAFF01B0EAFF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000E2D6C3FFEAE4DAFFEAE4DAFFEAE4DAFFEAE4DAFFEAE4DAFFEAE4DAFFEAE4
      DAFFEAE4DAFFEAE4DAFFEAE4DAFFEAE4DAFFEAE4DAFFE9E3D9FFE6E0D7FFF6F0
      E8FFEEE8DFFFE8E2D9FFE2DBD2FFDAD4CBFF0000000000000000000000000000
      000000000000000000000000000000000000000000000000000004080C0E5084
      C2DD5D99E0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF6090C9FF5F8D
      C4FF5C98DFFF5D99E0FF5D99E0FFD6E5F7FFD8E6F7FF5D99E0FF5D99E0FF5C98
      DFFF5F8DC4FF6090C9FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5D99
      E0FF5084C2DD04080C0E0000000000000000000000000000000000000000F8F8
      F8FFF8F8F8FF0000000000000000F8F8F8FFD7D7D7FFCBCBCBFFEAEAEAFF0000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000EAEAEAFFCBCBCBFFD7D7D7FFF8F8F8FF0000000000000000F8F8
      F8FFF8F8F8FF0000000000000000000000000000000000000000000000000000
      0000000000000000000006B2EBFF06B2EBFF06B2EBFF06B2EBFF06B2EBFF06B2
      EBFF059CCEFFE1F2F5FFE1F2F5FFE1F2F5FFE1F2F5FFE1F2F5FFE1F2F5FF059C
      CEFF06B2EBFF06B2EBFF06B2EBFF06B2EBFF06B2EBFF06B2EBFF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000E3D7C5FFEBE5DCFFEBE5DCFFEBE5DCFFEBE5DCFFEBE5DCFFEBE5DCFFEBE5
      DCFFEBE5DCFFEBE5DCFFEBE5DCFFEBE5DCFFEBE5DCFFEBE5DCFFEBE5DCFFFDF8
      F1FFF9F4EDFFF4EEE6FFECE6DDFFE6E0D7FFE0DAD1FF00000000000000000000
      0000000000000000000000000000000000000000000000000000385C879A5D99
      E0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FFD2E2F6FFE3EB
      F4FF5B91D0FF5D99E0FF5D99E0FFD6E5F7FFD6E5F7FF5D99E0FF5D99E0FF5B91
      D0FFE3EBF4FFD3E3F6FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5D99
      E0FF5D99E0FF385C879A00000000000000000000000000000000E3E3E3FFA4A0
      A0FF999999FFC0C0C0FFF8F8F8FF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000F8F8F8FFC0C0C0FF9999
      99FFA4A0A0FFE3E3E3FF00000000000000000000000000000000000000000000
      000000000000000000000BB4ECFF0BB4ECFF0BB4ECFF0BB4ECFF0BB4ECFF0BB4
      ECFF0A9ECFFFE8F5F7FFE8F5F7FFE8F5F7FFE8F5F7FF79CAE3FFE8F5F7FF0A9E
      CFFF0BB4ECFF0BB4ECFF0BB4ECFF0BB4ECFF0BB4ECFF0BB4ECFF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000E4D7C5FFECE6DDFFECE6DDFFECE6DDFFECE6DDFFECE6DDFFECE6DDFFECE6
      DDFFECE6DDFFECE6DDFFECE6DDFFECE6DDFFECE6DDFFECE6DDFFECE6DDFFFFFA
      F4FFFFFAF4FFFCF7F0FFF8F3EBFFF2ECE4FFEAE4DCFFA09B94B8000000000000
      00000000000000000000000000000000000000000000121D2A305C98DEFD5D99
      E0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF9CC0ECFFFFFF
      FFFF9EB9DAFF5C97DCFF5D99E0FFD6E5F7FFD6E5F7FF5D99E0FF5C97DCFF9EB9
      DAFFFFFFFFFF9CC0ECFF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5D99
      E0FF5D99E0FF5C98DEFD121D2A30000000000000000000000000A4A0A0FFA4A0
      A0FF999999FFA4A0A0FFD7D7D7FF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000D7D7D7FF999999FF9999
      99FF999999FFA4A0A0FF00000000000000000000000000000000000000000000
      0000000000000000000011B7EEFF11B7EEFF11B7EEFF11B7EEFF11B7EEFF11B7
      EEFF0FA1D1FFECF7F9FFECF7F9FFECF7F9FFECF7F9FF7DCCE5FFECF7F9FF0FA1
      D1FF11B7EEFF11B7EEFF11B7EEFF11B7EEFF11B7EEFF11B7EEFF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000E5D8C7FFEDE7DFFFEDE7DFFFEDE7DFFFEDE7DFFFEDE7DFFFEDE7DFFFEDE7
      DFFFEDE7DFFFEDE7DFFFEDE7DFFFEDE7DFFFEDE7DFFFEDE7DFFFEDE7DFFFEDE7
      DFFFEDE7DFFFE9E3DCFFE6E0D8FFE2DCD5FFDBD4CBFFCEBFABFF000000000000
      000000000000000000000000000000000000000000003E6593A95D99E0FF5D99
      E0FF5D99E0FF5D99E0FF5B96DBFF578DCEFF5C97DDFF5D99E0FF5E99E0FFDFEB
      F9FFF4F7FAFF6495CFFF5D99E0FFD6E5F7FFD6E5F7FF5D99E0FF6495CFFFF4F7
      FAFFDFEBF9FF5E99E0FF5D99E0FF5C97DDFF578DCEFF5B96DBFF5D99E0FF5D99
      E0FF5D99E0FF5D99E0FF3E6593A90000000000000000F8F8F8FF999999FFA4A0
      A0FF999999FF999999FFCBCBCBFF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000CBCBCBFF999999FFA4A0
      A0FFA4A0A0FF999999FFF8F8F8FF000000000000000000000000000000000000
      0000000000000000000017B9F0FF17B9F0FF17B9F0FF17B9F0FF17B9F0FF17B9
      F0FF14A3D3FFF0F9FAFFF0F9FAFFF0F9FAFFF0F9FAFFF0F9FAFFF0F9FAFF14A3
      D3FF17B9F0FF17B9F0FF17B9F0FF17B9F0FF17B9F0FF17B9F0FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000E5D9C8FFEEE8E0FFEEE8E0FFEEE8E0FFEEE8E0FFEEE8E0FFEEE8E0FFEEE8
      E0FFEEE8E0FFEEE8E0FFEEE8E0FFEEE8E0FFEEE8E0FFEEE8E0FFEEE8E0FFEEE8
      E0FFEEE8E0FFEEE8E0FFEAE4DCFFE7E2DAFFE3DDD5FFD6CBBBFF000000000000
      000000000000000000000000000000000000070D12155B96DBFA5D99E0FF5D99
      E0FF5D99E0FF5D99E0FF6D9ED9FFA2BBDAFF5E8BC1FF588FD0FF5C98DFFF84B1
      E7FFFEFEFEFFB9D0ECFF5D99E0FFC8DCF4FFC8DCF4FF5D99E0FFBAD0ECFFFEFE
      FEFF84B1E7FF5C98DFFF588FD0FF5E8BC1FFA2BBDAFF6D9ED9FF5D99E0FF5D99
      E0FF5D99E0FF5D99E0FF5B96DBFA070D12150000000000000000C0C0C0FFA4A0
      A0FF999999FFA4A0A0FFEAEAEAFF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000EAEAEAFFA4A0A0FF9999
      99FF999999FFC0C0C0FF00000000000000000000000000000000000000000000
      000000000000000000001EBCF2FF1EBCF2FF1EBCF2FF1EBCF2FF1EBCF2FF1EBC
      F2FF1AA5D5FFF4FAFBFFF4FAFBFFF4FAFBFFF4FAFBFFF4FAFBFFF4FAFBFF1AA5
      D5FF1EBCF2FF1EBCF2FF1EBCF2FF1EBCF2FF1EBCF2FF1EBCF2FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000E6DAC9FFEFEAE2FFEFEAE2FFEFEAE2FFEFEAE2FFEFEAE2FFEFEAE2FFEFEA
      E2FFEFEAE2FFEFEAE2FFEFEAE2FFEFEAE2FFEFEAE2FFEFEAE2FFEFEAE2FFEFEA
      E2FFEFEAE2FFEFEAE2FFEFEAE2FFECE7DFFFE8E4DCFFDBD0C0FF000000000000
      000000000000000000000000000000000000243C57645D99E0FF5D99E0FF5D99
      E0FF5D99E0FF5D99E0FF94BBEAFFFFFFFFFFF2F5F9FF9AB5D6FF5587C1FF5A94
      D8FFB7D1F1FFB2CEF0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FFB2CEF0FFB7D1
      F1FF5A94D8FF5587C1FF9AB5D6FFF2F5F9FFFFFFFFFF94BBEAFF5D99E0FF5D99
      E0FF5D99E0FF5D99E0FF5D99E0FF243C5764000000000000000000000000D7D7
      D7FFCCCCCCFFEAEAEAFF00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000EAEAEAFFCCCC
      CCFFDDDDDDFFF8F8F8FF00000000000000000000000000000000000000000000
      0000000000000000000025BFF4FF25BFF4FF25BFF4FF25BFF4FF25BFF4FF25BF
      F4FF20A8D6FFF8FCFDFFF8FCFDFFF8FCFDFFF8FCFDFFF8FCFDFFF8FCFDFF20A8
      D6FF25BFF4FF25BFF4FF25BFF4FF25BFF4FF25BFF4FF25BFF4FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000E7DBCBFFF0EBE4FFF0EBE4FFF0EBE4FFF0EBE4FFF0EBE4FFF0EBE4FFF0EB
      E4FFF0EBE4FFF0EBE4FFF0EBE4FFF0EBE4FFF0EBE4FFF0EBE4FFF0EBE4FFF0EB
      E4FFF0EBE4FFF0EBE4FFF0EBE4FFF0EBE4FFEDE8E1FFE1D5C5FF000000000000
      0000000000000000000000000000000000003C6491A65D99E0FF5D99E0FF5D99
      E0FF5D99E0FF5D99E0FF5D99E0FF87B3E8FFE2ECF9FFFFFFFFFFE0E8F2FF78A4
      D9FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5D99
      E0FF78A4D9FFE0E8F2FFFFFFFFFFE2ECF9FF87B3E8FF5D99E0FF5D99E0FF5D99
      E0FF5D99E0FF5D99E0FF5D99E0FF3C6491A60000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000002DC2F6FF2DC2F6FF2DC2F6FF2DC2F6FF2DC2F6FF2DC2
      F6FF28ADDCFFFBFDFEFFFBFDFEFFFBFDFEFFFBFDFEFFFBFDFEFFFBFDFEFF28AD
      DCFF2DC2F6FF2DC2F6FF2DC2F6FF2DC2F6FF2DC2F6FF2DC2F6FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000E8DCCBFFF1ECE5FFF1ECE5FFF1ECE5FFF1ECE5FFF1ECE5FFF1ECE5FFF1EC
      E5FFF1ECE5FFF1ECE5FFF1ECE5FFF1ECE5FFF1ECE5FFF1ECE5FFF1ECE5FFF1EC
      E5FFF1ECE5FFF1ECE5FFF1ECE5FFF1ECE5FFF1ECE5FFE5D9C9FF000000000000
      0000000000000000000000000000000000004E80BCD65D99E0FF5D99E0FF5D99
      E0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5F9AE0FFA0C2ECFFF3F7FCFFAAC9
      EEFF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5D99
      E0FFAAC9EEFFF2F7FCFFA0C2ECFF5F9AE0FF5D99E0FF5D99E0FF5D99E0FF5D99
      E0FF5D99E0FF5D99E0FF5D99E0FF4E80BCD600000000F1F1F1FFDDDDDDFFF8F8
      F8FF000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000F8F8F8FFE3E3E3FFF1F1F1FF000000000000000000000000000000000000
      0000000000000000000035C5F8FF35C5F8FF35C5F8FF35C5F8FF35C5F8FF35C5
      F8FF33BEEFFF2FB0DEFF2EADDAFF2EADDAFF2EADDAFF2EADDAFF2FB0DEFF33BE
      EFFF35C5F8FF35C5F8FF35C5F8FF35C5F8FF35C5F8FF35C5F8FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000E9DDCDFFF3EEE7FFF3EEE7FFF3EEE7FFF3EEE7FFF3EEE7FFF3EEE7FFF3EE
      E7FFF3EEE7FFF3EEE7FFF3EEE7FFF3EEE7FFF3EEE7FFF3EEE7FFF3EEE7FFF3EE
      E7FFF3EEE7FFF3EEE7FFF3EEE7FFF3EEE7FFF3EEE7FFE9DDCDFF000000000000
      0000000000000000000000000000000000005A93D8F65D99E0FF5D99E0FF5D99
      E0FF5D99E0FF5992D5FF578DCDFF578DCDFF578DCDFF578DCDFF5A93D5FF5D99
      E0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5D99
      E0FF5D99E0FF5A91D3FF578DCDFF578DCDFF578DCDFF578DCDFF5992D5FF5D99
      E0FF5D99E0FF5D99E0FF5D99E0FF5A93D8F6DDDDDDFFA4A0A0FF999999FFA4A0
      A0FFEAEAEAFF0000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000EAEA
      EAFFA4A0A0FF999999FFA4A0A0FFE3E3E3FF0000000000000000000000000000
      000000000000000000003DC8FAFF3DC8FAFF3DC8FAFF3DC8FAFF3DC8FAFF3DC8
      FAFF3DC8FAFF3DC8FAFF3DC8FAFF3DC8FAFF3DC8FAFF3DC8FAFF3DC8FAFF3DC8
      FAFF3DC8FAFF3DC8FAFF3DC8FAFF3DC8FAFF3DC8FAFF3DC8FAFF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000EADECEFFF4EFE9FFF4EFE9FFF4EFE9FFF4EFE9FFF4EFE9FFF4EFE9FFF4EF
      E9FFF4EFE9FFF4EFE9FFF4EFE9FFF4EFE9FFF4EFE9FFF4EFE9FFF4EFE9FFF4EF
      E9FFF4EFE9FFF4EFE9FFF4EFE9FFF4EFE9FFF4EFE9FFEADECEFF000000000000
      0000000000000000000000000000000000005D99E0FF5D99E0FF5D99E0FF5D99
      E0FF5D99E0FF86ABD8FFA8C0DCFFA8C0DCFFA8C0DCFFA8C0DCFF86ABD8FF5D99
      E0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5D99
      E0FF5D99E0FF8EAFD8FFA8C0DCFFA8C0DCFFA8C0DCFFA8C0DCFF86ABD8FF5D99
      E0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FFB2B2B2FFA4A0A0FF999999FFA4A0
      A0FFC0C0C0FF0000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000C0C0
      C0FF999999FF999999FFA4A0A0FFB2B2B2FF0000000000000000A87D42FF0000
      0000000000000000000044CBFCFF44CBFCFF44CBFCFF44CBFCFF44CBFCFF44CB
      FCFF44CBFCFF44CBFCFF44CBFCFF44CBFCFF44CBFCFF44CBFCFF44CBFCFF44CB
      FCFF44CBFCFF44CBFCFF44CBFCFF44CBFCFF44CBFCFF44CBFCFF000000000000
      000000000000A87D42FF00000000000000000000000000000000000000000000
      0000EBDFCFFFF5F0EAFFF5F0EAFFF5F0EAFFF5F0EAFFF5F0EAFFF5F0EAFFF5F0
      EAFFF5F0EAFFF5F0EAFFF5F0EAFFF5F0EAFFF5F0EAFFF5F0EAFFF5F0EAFFF5F0
      EAFFF5F0EAFFF5F0EAFFF5F0EAFFF5F0EAFFF5F0EAFFEBDFCFFF000000000000
      0000000000000000000000000000000000005D99E0FF5D99E0FF5D99E0FF5D99
      E0FF5D99E0FFC8DCF4FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFC9DDF4FF5D99
      E0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5D99
      E0FF5D99E0FFD9E7F7FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFC9DDF4FF5D99
      E0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FFB2B2B2FFA4A0A0FF999999FF9999
      99FFC0C0C0FF0000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000C0C0
      C0FF999999FFA4A0A0FF999999FFB2B2B2FF0000000000000000AC8349FFAC83
      49FF00000000000000004BCEFEFF4BCEFEFF4BCEFEFF4BCEFEFF4BCEFEFF4BCE
      FEFF4BCEFEFF4BCEFEFF4BCEFEFF4BCEFEFF4BCEFEFF4BCEFEFF4BCEFEFF4BCE
      FEFF4BCEFEFF4BCEFEFF4BCEFEFF4BCEFEFF4BCEFEFF4BCEFEFF000000000000
      0000AC8349FFAC8349FF00000000000000000000000000000000000000000000
      0000EBE0D1FFF6F2ECFFF6F2ECFFF6F2ECFFF6F2ECFFF6F2ECFFF6F2ECFFF6F2
      ECFFF6F2ECFFF6F2ECFFF6F2ECFFF6F2ECFFF6F2ECFFF6F2ECFFF6F2ECFFF6F2
      ECFFF6F2ECFFF6F2ECFFF6F2ECFFF6F2ECFFF6F2ECFFEBE0D1FF000000000000
      0000000000000000000000000000000000005A93D8F65D99E0FF5D99E0FF5D99
      E0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5C98DEFF578ECEFF5A92
      D6FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5D99
      E0FF5A92D6FF578ECEFF5C98DEFF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5D99
      E0FF5D99E0FF5D99E0FF5D99E0FF5A93D8F6DDDDDDFFA4A0A0FF999999FFA4A0
      A0FFEAEAEAFF0000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000EAEA
      EAFFA4A0A0FF999999FFA4A0A0FFDDDDDDFF0000000000000000B08950FFB089
      50FFB08950FF0000000052D0FFFF52D0FFFF52D0FFFF52D0FFFF52D0FFFF52D0
      FFFF52D0FFFF52D0FFFF52D0FFFF52D0FFFF52D0FFFF52D0FFFF52D0FFFF52D0
      FFFF52D0FFFF52D0FFFF52D0FFFF52D0FFFF52D0FFFF52D0FFFF00000000B089
      50FFB08950FFB08950FF00000000000000000000000000000000000000000000
      0000ECE1D2FFF7F3EEFFF7F3EEFFF7F3EEFFF7F3EEFFF7F3EEFFF7F3EEFFF7F3
      EEFFF7F3EEFFF7F3EEFFF7F3EEFFF7F3EEFFF7F3EEFFF7F3EEFFF7F3EEFFF7F3
      EEFFF7F3EEFFF7F3EEFFF7F3EEFFF7F3EEFFF7F3EEFFECE1D2FF000000000000
      0000000000000000000000000000000000004E80BCD65D99E0FF5D99E0FF5D99
      E0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5991D3FF5888C1FF9FB9D9FF83AA
      DAFF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5D99
      E0FF83AADAFF9FB9D9FF5888C1FF5991D3FF5D99E0FF5D99E0FF5D99E0FF5D99
      E0FF5D99E0FF5D99E0FF5D99E0FF4E80BCD600000000F1F1F1FFDDDDDDFFF8F8
      F8FF000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000F8F8F8FFE3E3E3FFF1F1F1FF00000000000000000000000000000000B590
      59FFB59059FFB59059FF46A8CCFF58D2FFFF58D2FFFF58D2FFFF58D2FFFF58D2
      FFFF58D2FFFF58D2FFFF58D2FFFF58D2FFFF58D2FFFF58D2FFFF58D2FFFF58D2
      FFFF58D2FFFF58D2FFFF58D2FFFF58D1FEFE58D2FFFF46A8CCFFB59059FFB590
      59FFB59059FF0000000000000000000000000000000000000000000000000000
      0000EDE2D3FFF8F4EFFFF8F4EFFFF8F4EFFFF8F4EFFFF8F4EFFFF8F4EFFFF8F4
      EFFFF8F4EFFFF8F4EFFFF8F4EFFFF8F4EFFFF8F4EFFFF8F4EFFFF8F4EFFFF8F4
      EFFFF8F4EFFFF8F4EFFFF8F4EFFFF8F4EFFFF8F4EFFFEDE2D3FF000000000000
      0000000000000000000000000000000000003C6491A65D99E0FF5D99E0FF5D99
      E0FF5D99E0FF5D99E0FF5B96DBFF5386C3FF8CABD1FFE9EFF6FFFFFFFFFFB4CF
      F0FF5A94D8FF5A93D7FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5A93D7FF5A94
      D8FFB4CFF0FFFFFFFFFFE9EFF6FF8CABD1FF5386C3FF5B96DBFF5D99E0FF5D99
      E0FF5D99E0FF5D99E0FF5D99E0FF3C6491A60000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000B99560FFB99560FFB99560FF4AAACCFF5DD4FFFF5DD4FFFF5DD4FFFF5DD4
      FFFF5DD4FFFF5DD4FFFF5DD4FFFF5DD4FFFF5DD4FFFF5DD4FFFF5DD4FFFF5DD4
      FFFF5DD4FFFF5DD4FFFF5DD4FFFF5DD4FFFF4AAACCFFB99560FFB99560FFB995
      60FF000000000000000000000000000000000000000000000000000000000000
      0000EEE3D4FFF9F5F1FFF9F5F1FFF9F5F1FFF9F5F1FFF9F5F1FFF9F5F1FFF9F5
      F1FFF9F5F1FFF9F5F1FFF9F5F1FFF9F5F1FFF9F5F1FFF9F5F1FFF9F5F1FFF9F5
      F1FFF9F5F1FFF9F5F1FFF9F5F1FFF9F5F1FFF9F5F1FFEEE3D4FF000000000000
      000000000000000000000000000000000000243C57645D99E0FF5D99E0FF5D99
      E0FF5D99E0FF5D99E0FF6D9ED9FFD5E0EEFFFFFFFFFFECF3FBFF94BBEAFF5D98
      DEFF729BCAFF7AA2D2FF5D99E0FF5890D2FF5890D2FF5D99E0FF7BA3D2FF729B
      CAFF5D98DEFF94BBEAFFECF3FBFFFFFFFFFFD5E0EEFF6D9ED9FF5D99E0FF5D99
      E0FF5D99E0FF5D99E0FF5D99E0FF243C5764000000000000000000000000DDDD
      DDFFCBCBCBFFEAEAEAFF00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000EAEAEAFFCCCC
      CCFFDDDDDDFFF8F8F8FF00000000000000000000000000000000000000000000
      000000000000BC9863FFBC9863FFBC9863FF4DA5C5F863D6FFFF63D6FFFF63D6
      FFFF63D6FFFF63D6FFFF63D6FFFF63D6FFFF63D6FFFF63D6FFFF63D6FFFF63D6
      FFFF63D6FFFF63D6FFFF63D6FFFF4FABCCFFBC9863FFBC9863FFBC9863FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000EEE4D5FFF9F7F2FFF9F7F2FFF9F7F2FFF9F7F2FFF9F7F2FFF9F7F2FFF9F7
      F2FFF9F7F2FFF9F7F2FFF9F7F2FFF9F7F2FFF9F7F2FFF9F7F2FFF9F7F2FFF9F7
      F2FFF9F7F2FFF9F7F2FFF9F7F2FFF9F7F2FFF9F7F2FFEEE4D5FF000000000000
      000000000000000000000000000000000000070D12155B96DBFA5D99E0FF5D99
      E0FF5D99E0FF5D99E0FF94BBEAFFF8FBFDFFADCBEFFF629CE1FF5D99E0FF5E92
      CFFFEDF2F8FFD9E7F7FF5D99E0FF93B4DCFF93B4DCFF5D99E0FFD8E6F7FFEDF2
      F8FF5E92CFFF5D99E0FF629CE1FFADCBEFFFF8FBFDFF94BBEAFF5D99E0FF5D99
      E0FF5D99E0FF5D99E0FF5B96DBFA070D12150000000000000000C0C0C0FF9999
      99FFA4A0A0FFA4A0A0FFEAEAEAFF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000EAEAEAFF999999FF9999
      99FFA4A0A0FFC0C0C0FF00000000000000000000000000000000000000000000
      00000000000000000000BE9B67FFBE9B67FFBE9B67FF4C9CB9EC69D7FFFF69D7
      FFFF69D7FFFF69D7FFFF69D7FFFF69D7FFFF69D7FFFF69D7FFFF69D7FFFF69D7
      FFFF69D7FFFF69D7FFFF54ACCCFFBE9B67FFBE9B67FFBE9B67FF0000000D0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000EEE5D7FFFAF8F4FFFAF8F4FFFAF8F4FFFAF8F4FFFAF8F4FFFAF8F4FFFAF8
      F4FFFAF8F4FFFAF8F4FFFAF8F4FFFAF8F4FFFAF8F4FFFAF8F4FFFAF8F4FFFAF8
      F4FFFAF8F4FFFAF8F4FFFAF8F4FFFAF8F4FFFAF8F4FFEEE5D7FF000000000000
      000000000000000000000000000000000000000000003E6593A95D99E0FF5D99
      E0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5B95DBFFADC4
      DFFFFFFFFFFF8FB8E9FF5D99E0FFD6E5F7FFD8E6F7FF5D99E0FF8FB8E9FFFFFF
      FFFFADC4DFFF5B95DBFF5D99E0FF5D99E0FF5E9AE0FF5D99E0FF5D99E0FF5D99
      E0FF5D99E0FF5D99E0FF3E6593A90000000000000000F8F8F8FF999999FFA4A0
      A0FF999999FF999999FFCBCBCBFF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000CBCBCBFF999999FFA4A0
      A0FF999999FF999999FFF8F8F8FF000000000000000000000000000000000000
      0000000000000000000000000000C09E6BFFC09E6BFFC09E6BFF488FA8DB6ED9
      FFFF6ED9FFFF6ED9FFFF6ED9FFFF6ED9FFFF6ED9FFFF6ED9FFFF6ED9FFFF6ED9
      FFFF6ED9FFFF57ADCBFEC09E6BFFC09E6BFFC09E6BFF40CAFBFF0000000D0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000EFE6D7FFFBF9F5FFFBF9F5FFFBF9F5FFFBF9F5FFFBF9F5FFFBF9F5FFFBF9
      F5FFFBF9F5FFFBF9F5FFFBF9F5FFFBF9F5FFFBF9F5FFFBF9F5FFFBF9F5FFFBF9
      F5FFFBF9F5FFFBF9F5FFFBF9F5FFFBF9F5FFFBF9F5FFEFE6D7FF000000000000
      00000000000000000000000000000000000000000000121D2A305C98DEFD5D99
      E0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF6B99D0FFF9FB
      FCFFD3E3F6FF5D99E0FF5D99E0FFD6E5F7FFD6E5F7FF5D99E0FF5D99E0FFD3E3
      F6FFF9FBFCFF6B99D0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5D99
      E0FF5D99E0FF5C98DEFD121D2A30000000000000000000000000A4A0A0FF9999
      99FFA4A0A0FF999999FFD7D7D7FF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000D7D7D7FF999999FF9999
      99FFA4A0A0FFA4A0A0FF00000000000000000000000000000000000000000000
      000000000000000000000000000000000000C3A06FFFC3A06FFFC3A06FFF5197
      B1E474DAFFFF74DAFFFF74DAFFFF74DAFFFF74DAFFFF74DAFFFF74DAFFFF74DA
      FFFF5299B1E7C3A06FFFC3A06FFFC3A06FFF58D2FFFF58D2FFFF0000000D0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000F0E6D8FFFCFAF6FFFCFAF6FFFCFAF6FFFCFAF6FFFCFAF6FFFCFAF6FFFCFA
      F6FFFCFAF6FFFCFAF6FFFCFAF6FFFCFAF6FFFCFAF6FFFCFAF6FFFCFAF6FFFCFA
      F6FFFCFAF6FFFCFAF6FFFCFAF6FFFCFAF6FFFCFAF6FFF0E6D8FF000000000000
      0000000000000000000000000000000000000000000000000000385C879A5D99
      E0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FFC5D9F0FFFCFD
      FEFF78AAE5FF5D99E0FF5D99E0FFD6E5F7FFD6E5F7FF5D99E0FF5D99E0FF78AA
      E5FFFCFDFEFFC4D8F0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5D99
      E0FF5D99E0FF385C879A00000000000000000000000000000000E3E3E3FFA4A0
      A0FF999999FFC0C0C0FFF8F8F8FF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000F8F8F8FFC0C0C0FF9999
      99FFA4A0A0FFE3E3E3FF00000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000C5A372FFC5A372FFC5A3
      72FF61B0CCFF7ADCFFFF7ADCFFFF7ADCFFFF7ADCFFFF7ADCFFFF7ADCFFFF58A0
      B9ECC5A372FFC5A372FFC5A372FF6CD8FFFF6CD8FFFF6CD8FFFF0000000D0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000F1E7D9FFFDFBF7FFFDFBF7FFFDFBF7FFFDFBF7FFFDFBF7FFFDFBF7FFFDFB
      F7FFFDFBF7FFFDFBF7FFFDFBF7FFFDFBF7FFFDFBF7FFFDFBF7FFFDFBF7FFFDFB
      F7FFFDFBF7FFFDFBF7FFFDFBF7FFFDFBF7FFFDFBF7FFF1E7D9FF000000000000
      000000000000000000000000000000000000000000000000000004080C0E5084
      C2DD5D99E0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FFA1C3ECFFA3C4
      EDFF5D99E0FF5D99E0FF5D99E0FFD6E5F7FFD6E5F7FF5D99E0FF5D99E0FF5D99
      E0FFA3C4EDFFA1C3ECFF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5D99
      E0FF5084C2DD04080C0E00000000000000000000000000000000000000000000
      0000F8F8F8FF0000000000000000F8F8F8FFD7D7D7FFCBCBCBFFEAEAEAFF0000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000EAEAEAFFCBCBCBFFD7D7D7FFF8F8F8FF0000000000000000F8F8
      F8FF000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000C6A575FFC6A5
      75FFC6A575FF65B1CCFF80DDFFFF80DDFFFF80DDFFFF80DDFFFF4C8599CCC6A5
      75FFC6A575FFC6A575FF80DDFFFF80DDFFFF80DDFFFF80DDFFFF0000000A0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000F1E7DAFFFDFBF8FFFDFBF8FFFDFBF8FFFDFBF8FFFDFBF8FFFDFBF8FFFDFB
      F8FFFDFBF8FFFDFBF8FFFDFBF8FFFDFBF8FFFDFBF8FFFDFBF8FFFDFBF8FFFDFB
      F8FFFDFBF8FFFDFBF8FFFDFBF8FFFDFBF8FFFDFBF8FFF1E7DAFF000000000000
      000000000000000000000000000000000000000000000000000000000000101C
      282E5890D2F05D99E0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5D99
      E0FF5D99E0FF5D99E0FF5D99E0FFC8DCF4FFC8DCF4FF5D99E0FF5D99E0FF5D99
      E0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5890
      D2F0101C282E0000000000000000000000000000000000000000000000000000
      0000000000000000000000000000C0C0C0FF999999FFA4A0A0FFA4A0A0FFEAEA
      EAFF000000000000000000000000000000000000000000000000000000000000
      0000EAEAEAFFA4A0A0FF999999FFA4A0A0FFC0C0C0FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000C8A8
      78FFC8A878FFC8A878FF69B2CCFF85DFFFFF85DFFFFF69B2CCFFC8A878FFC8A8
      78FFC8A878FF91E1FFFF91E1FFFF91E1FFFF91E1FFFF91E1FFFF000000030000
      0000000000000000000000000000000000000000000000000000000000000000
      0000F1E8DAFFFEFCF9FFFEFCF9FFFEFCF9FFFEFCF9FFFEFCF9FFFEFCF9FFFEFC
      F9FFFEFCF9FFFEFCF9FFFEFCF9FFFEFCF9FFFEFCF9FFFEFCF9FFFEFCF9FFFEFC
      F9FFFEFCF9FFFEFCF9FFFEFCF9FFFEFCF9FFFEFCF9FFF1E8DAFF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00001523343B5890D2F05D99E0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5D99
      E0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5D99
      E0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5890D2F01523
      343B000000000000000000000000000000000000000000000000000000000000
      00000000000000000000F8F8F8FF999999FFA4A0A0FF999999FF999999FFCCCC
      CCFF0000000000000000EAEAEAFFC0C0C0FFC0C0C0FFE3E3E3FF000000000000
      0000CCCCCCFF999999FFA4A0A0FF999999FF999999FFF8F8F8FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000CAAA7BFFCAAA7BFFCAAA7CFF6DB3CCFF6DB3CCFFCAAA7CFFCAAA7BFFCAAA
      7BFF000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000F2E9DBFFFFFDFAFFFFFDFAFFFFFDFAFFFFFDFAFFFFFDFAFFFFFDFAFFFFFD
      FAFFFFFDFAFFFFFDFAFFFFFDFAFFFFFDFAFFFFFDFAFFFFFDFAFFFFFDFAFFFFFD
      FAFFFFFDFAFFFFFDFAFFFFFDFAFFFFFDFAFFFFFDFAFFF2E9DBFF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000101C282E5084C2DD5D99E0FF5D99E0FF5D99E0FF5D99E0FF5D99
      E0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5D99
      E0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5084C2DD101C282E0000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000F8F8F8FFA4A0A0FF999999FFA4A0A0FFA4A0A0FFD7D7
      D7FF00000000F1F1F1FFA4A0A0FF999999FF999999FFA4A0A0FFF8F8F8FF0000
      0000D7D7D7FFA4A0A0FF999999FFA4A0A0FFA4A0A0FFF8F8F8FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000CBAB7DFFCCAD81FFCDAF84FFCDAF84FFCCAD81FFCBAB7DFF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000E9DAC5FFF2E9DCFFF2E9DCFFF2E9DCFFF2E9DCFFF2E9DCFFF2E9DCFFF2E9
      DCFFF2E9DCFFF2E9DCFFF2E9DCFFF2E9DCFFF2E9DCFFF2E9DCFFF2E9DCFFF2E9
      DCFFF2E9DCFFF2E9DCFFF2E9DCFFF2E9DCFFF2E9DCFFE9DAC5FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000004080C0E385C879A5C98DEFD5D99E0FF5D99E0FF5D99
      E0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5D99
      E0FF5D99E0FF5D99E0FF5D99E0FF5C98DEFD385C879A04080C0E000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000E3E3E3FFA4A0A0FF999999FFC0C0C0FF0000
      000000000000E3E3E3FF999999FF999999FFA4A0A0FF999999FFE3E3E3FF0000
      0000F8F8F8FFC0C0C0FF999999FFA4A0A0FFE3E3E3FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000CCAC7EFFCDAE82FFCDAE82FFCCAC7EFF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000121D2A303E6593A95B96DBFA5D99
      E0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5D99E0FF5D99
      E0FF5D99E0FF5B96DBFA3E6593A9121D2A300000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000F8F8F8FF000000000000
      000000000000F1F1F1FFA4A0A0FFA4A0A0FF999999FFA4A0A0FFF1F1F1FF0000
      00000000000000000000F8F8F8FF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000CCAC7EFFCCAC7EFF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000070D1215243C
      57643C6491A64E80BCD65A93D8F65D99E0FF5D99E0FF5A93D8F64E80BCD63C64
      91A6243C5764070D121500000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000DDDDDDFFB2B2B2FFB2B2B2FFE3E3E3FF000000000000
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
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000826846B2C09E6FFFC8A87DFFD1B48DFFD9BE9AFFDFC6A3FFE4CD
      ADFFE9D3B5FFEDD8BBFFF0DBBFFFF1DDC1FFF1DCC0FFEFDABEFFECD6B9FFE8D2
      B3FFE3CCABFFDFC6A3FFD9BE9AFFD2B690FFCAAB81FFC1A071FF816846B20000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000644A2699A67C40FFA67C
      40FFA67C40FFA67C40FFA67C40FFA67C40FFA67C40FFA67C40FFA67C40FFA67C
      40FFA67C40FFA67C40FF644A2699000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00007E6540B2C29F6FFFCCAD80FFD4B890FFDEC5A1FFE6D0B0FFECD8BBFFF2E0
      C6FFF7E6CFFFFBECD6FFFEEFDBFFFFF1DDFFFFF0DCFFFDEED9FFFAEAD4FFF6E5
      CDFFF1DFC4FFECD8BBFFE6D0B0FFDFC7A5FFD6BB94FFCDAF83FFC1A06FFF7D63
      3FB2000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000A87E43FFA87E43FFA87E
      43FFA87E43FFA87E43FFA87E43FFA87E43FFA87E43FFA87E43FFA87E43FFA87E
      43FFA87E43FFA87E43FFA87E43FF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000BD9966FFC5A373FFCCAD80FFD4B890FFDEC5A1FFE6D0B0FFECD8BBFFF2E0
      C6FFF7E6CFFFFBECD6FFFEEFDBFFFFF1DDFFFFF0DCFFFDEED9FFFAEAD4FFF6E5
      CDFFF1DFC4FFECD8BBFFE6D0B0FFDFC7A5FFD6BB94FFCDAF83FFC4A473FFBB97
      63FF000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000AA8146FFAA8146FFAA81
      46FFAA8146FFAA8146FFAA8146FFAA8146FFAA8146FFAA8146FFAA8146FFAA81
      46FFAA8146FFAA8146FFAA8146FF000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000AFE9FF00AF
      E9FF00AFE9FF00AFE9FF00AFE9FF00AFE9FF00AFE9FF00AFE9FF00AFE9FF00AF
      E9FF00AFE9FF00AFE9FF00AFE9FF00AFE9FF00AFE9FF00AFE9FF00AFE9FF00AF
      E9FF00AFE9FF00AFE9FF00AFE9FF00AFE9FF00AFE9FF00AFE9FF00AFE9FF00AF
      E9FF00AFE9FF00AFE9FF00000000000000000000000000000000DCC9B0FFE1D3
      C0FFE1D3C0FFE1D3C0FFE1D3C0FFE1D3C0FFE1D3C0FFE1D3C0FFE1D3C0FFE1D3
      C0FFE1D3C0FFE1D3C0FFE1D3C0FFE1D3C0FFE1D3C0FFE1D3C0FFE1D3C0FFE1D3
      C0FFE1D3C0FFE1D3C0FFE1D3C0FFE1D3C0FFE1D3C0FFE1D3C0FFE1D3C0FFE1D3
      C0FFE1D3C0FFDCC9B0FF00000000000000000000000000000000000000000000
      0000C09D6AFFC5A373FFCCAD80FFD4B890FFDEC5A1FFE6D0B0FFECD8BBFFF2E0
      C6FFF7E6CFFFFBECD6FFFEEFDBFFFFF1DDFFFFF0DCFFFDEED9FFFAEAD4FFF6E5
      CDFFF1DFC4FFECD8BBFFE6D0B0FFDFC7A5FFD6BB94FFCDAF83FFC4A473FFBE9B
      67FF000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000AC844AFFAC844AFFAC84
      4AFFAC844AFFAC844AFFAC844AFFAC844AFFAC844AFFAC844AFFAC844AFFAC84
      4AFFAC844AFFAC844AFFAC844AFF000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000AFE9FF00AF
      E9FF00AFE9FF00AFE9FF00AFE9FF00AFE9FF00AFE9FF00AFE9FF00AFE9FF00AF
      E9FF00AFE9FF00AFE9FF00AFE9FF00AFE9FF00AFE9FF00AFE9FF00AFE9FF00AF
      E9FF00AFE9FF00AFE9FF00AFE9FF00AFE9FF00AFE9FF00AFE9FF00AFE9FF00AF
      E9FF00AFE9FF00AFE9FF00000000000000000000000000000000E1D4C1FFE8E1
      D7FFE8E1D7FFE8E1D7FFE8E1D7FFE8E1D7FFE8E1D7FFE8E1D7FFE8E1D7FFE8E1
      D7FFE8E1D7FFE8E1D7FFE8E1D7FFE8E1D7FFE8E1D7FFE8E1D7FFE8E1D7FFE8E1
      D7FFE8E1D7FFE8E1D7FFE8E1D7FFE8E1D7FFE8E1D7FFE8E1D7FFE8E1D7FFE8E1
      D7FFE8E1D7FFE1D4C1FF00000000000000000000000000000000000000000000
      0000C09D6AFFC5A373FFCCAD80FFD4B890FFDEC5A1FFE6D0B0FFECD8BBFFF2E0
      C6FFF7E6CFFFFBECD6FFFEEFDBFFFFF1DDFFFFF0DCFFFDEED9FFFAEAD4FFF6E5
      CDFFF1DFC4FFECD8BBFFE6D0B0FFDFC7A5FFD6BB94FFCDAF83FFC4A473FFBE9B
      67FF000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000AF884EFFAF884EFFAF88
      4EFFAF884EFFAF884EFFAF884EFFAF884EFFAF884EFFAF884EFFAF884EFFAF88
      4EFFAF884EFFAF884EFFAF884EFF000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000AFE9FF00AF
      E9FF00AFE9FF00AFE9FF00AFE9FF00AFE9FF00AFE9FF00AFE9FF00AFE9FF00AF
      E9FF00AFE9FF00AFE9FF00AFE9FF00AFE9FF00AFE9FF00AFE9FF00AFE9FF00AF
      E9FF00AFE9FF00AFE9FF00AFE9FF00AFE9FF00AFE9FF00AFE9FF00AFE9FF00AF
      E9FF00AFE9FF00AFE9FF00000000000000000000000000000000E2D4C2FFE9E2
      D9FFE9E2D9FFE9E2D9FFE9E2D9FFE9E2D9FFE9E2D9FFE9E2D9FFE9E2D9FFE9E2
      D9FFE9E2D9FFE9E2D9FFE9E2D9FFE9E2D9FFE9E2D9FFE9E2D9FFE9E2D9FFE9E2
      D9FFE9E2D9FFE9E2D9FFE9E2D9FFE9E2D9FFE9E2D9FFE9E2D9FFE9E2D9FFE9E2
      D9FFE9E2D9FFE2D4C2FF00000000000000000000000000000000000000000000
      0000C09D6AFFC5A373FFCCAD80FFD4B890FFDEC5A1FFE6D0B0FFECD8BBFFF2E0
      C6FFF7E6CFFFFBECD6FFFEEFDBFFFFF1DDFFFFF0DCFFFDEED9FFFAEAD4FFF6E5
      CDFFF1DFC4FFECD8BBFFE6D0B0FFDFC7A5FFD6BB94FFCDAF83FFC4A473FFBE9B
      67FF000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000B28B53FFB28B53FFB28B
      53FFB28B53FFB28B53FFB28B53FFB28B53FFB28B53FFB28B53FFB28B53FFB28B
      53FFB28B53FFB28B53FFB28B53FF000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000003B1EAFF03B1
      EAFF03B1EAFF03B1EAFF03B1EAFF03B1EAFF03B1EAFF03B1EAFF03B1EAFF03B1
      EAFF03B1EAFF03B1EAFF03B1EAFF03B1EAFF03B1EAFF03B1EAFF03B1EAFF03B1
      EAFF03B1EAFF03B1EAFF03B1EAFF03B1EAFF03B1EAFF03B1EAFF03B1EAFF03B1
      EAFF03B1EAFF03B1EAFF00000000000000000000000000000000E2D6C3FFEAE4
      DAFFEAE4DAFFEAE4DAFFEAE4DAFFEAE4DAFFEAE4DAFFEAE4DAFFEAE4DAFFEAE4
      DAFFEAE4DAFFEAE4DAFFEAE4DAFFEAE4DAFFEAE4DAFFEAE4DAFFEAE4DAFFEAE4
      DAFFEAE4DAFFEAE4DAFFEAE4DAFFEAE4DAFFEAE4DAFFEAE4DAFFEAE4DAFFEAE4
      DAFFEAE4DAFFE2D6C3FF00000000000000000000000000000000000000000000
      0000C3A579FFC6A980FFCBB088FFD1B792FFD8C09DFFDFC9A9FFE6D2B5FFEDDA
      C0FFF3E2CBFFF8E9D4FFFCEFDBFFFFF2E0FFFFF3E1FFFDF1DFFFFAEDDBFFF5E8
      D5FFEFE1CDFFE8D9C4FFE1D1BAFFD9C7AEFFCFBCA1FFC6B294FFBEA889FFB8A1
      80FF000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000B58F57FFB58F57FFB58F
      57FFB58F57FFB58F57FFB58F57FFB58F57FFB58F57FFB58F57FFB58F57FFB58F
      57FFB58F57FFB58F57FFB58F57FF000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000009B3ECFF09B3
      ECFF09B3ECFF09B3ECFF09B3ECFF09B3ECFF09B3ECFF09B3ECFF09B3ECFF09B3
      ECFF09B3ECFF09B3ECFF09B3ECFF09B3ECFF09B3ECFF09B3ECFF09B3ECFF09B3
      ECFF09B3ECFF09B3ECFF09B3ECFF09B3ECFF09B3ECFF09B3ECFF09B3ECFF09B3
      ECFF09B3ECFF09B3ECFF00000000000000000000000000000000E4D7C5FFECE5
      DCFFECE5DCFFECE5DCFFECE5DCFFECE5DCFFECE5DCFFECE5DCFFECE5DCFFECE5
      DCFFECE5DCFFECE5DCFFECE5DCFFECE5DCFFECE5DCFFECE5DCFFECE5DCFFECE5
      DCFFECE5DCFFECE5DCFFECE5DCFFECE5DCFFECE5DCFFECE5DCFFECE5DCFFECE5
      DCFFECE5DCFFE4D7C5FF00000000000000000000000000000000000000000000
      00000E07002BB08D5FFFB69569FFBD9F77FFC6AA86FFCDB492FFD2BB9BFFD8C1
      A5FFDCC7ACFFE0CCB2FFE3CEB6FFE3D0B8FFE3CFB7FFE2CEB4FFDFCAB0FFDBC6
      AAFFD7C1A3FFD2BB9BFFCDB492FFC7AC89FFBFA27AFFB7976CFFAF8E5FFF0E07
      002B000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000B7925CFFB7925CFFB792
      5CFFB7925CFFB7925CFFB7925CFFB7925CFFB7925CFFB7925CFFB7925CFFB792
      5CFFB7925CFFB7925CFFB7925CFF000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000010B6EEFF10B6
      EEFF10B6EEFF10B6EEFF10B6EEFF10B6EEFF10B6EEFF10B6EEFF10B6EEFF10B6
      EEFF10B6EEFF10B6EEFF10B4ECFF0FAFE7FF0FAFE7FF10B4ECFF10B6EEFF10B6
      EEFF10B6EEFF10B6EEFF10B6EEFF10B6EEFF10B6EEFF10B6EEFF10B6EEFF10B6
      EEFF10B6EEFF10B6EEFF00000000000000000000000000000000E5D8C6FFEDE7
      DEFFEDE7DEFFEDE7DEFFEDE7DEFFEDE7DEFFEDE7DEFFEDE7DEFFEDE7DEFFEDE7
      DEFFEDE7DEFFEDE7DEFFEAE4DBFFE4DED5FFE4DED5FFEAE4DBFFEDE7DEFFEDE7
      DEFFEDE7DEFFEDE7DEFFEDE7DEFFEDE7DEFFEDE7DEFFEDE7DEFFEDE7DEFFEDE7
      DEFFEDE7DEFFE5D8C6FF00000000000000000000000000000000000000000000
      00007E6540B2C5A373FFCCAD80FFD4B890FFDEC5A1FFE6D0B0FFECD8BBFFF2E0
      C6FFF7E6CFFFFBECD6FFFEEFDBFFFFF1DDFFFFF0DCFFFDEED9FFFAEAD4FFF6E5
      CDFFF1DFC4FFECD8BBFFE6D0B0FFDFC7A5FFD6BB94FFCDAF83FFC4A473FF7D63
      3FB2000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000B9955FFFB9955FFFB995
      5FFFB9955FFFB9955FFFB9955FFFB9955FFFB9955FFFB9955FFFB9955FFFB995
      5FFFB9955FFFB9955FFFB9955FFF000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000018BAF0FF18BA
      F0FF18BAF0FF18BAF0FF18BAF0FF18BAF0FF18BAF0FF18BAF0FF18BAF0FF18BA
      F0FF18BAF0FF18B8EEFF16AEE4FF15A3D9FF15A3D9FF16AEE4FF18B8EEFF18BA
      F0FF18BAF0FF18BAF0FF18BAF0FF18BAF0FF18BAF0FF18BAF0FF18BAF0FF18BA
      F0FF18BAF0FF18BAF0FF00000000000000000000000000000000E5D9C8FFEEE8
      E0FFEEE8E0FFEEE8E0FFEEE8E0FFEEE8E0FFEEE8E0FFEEE8E0FFEEE8E0FFEEE8
      E0FFEEE8E0FFEBE5DDFFDED9D1FFCEC9C2FFCEC9C2FFDED9D1FFEBE5DDFFEEE8
      E0FFEEE8E0FFEEE8E0FFEEE8E0FFEEE8E0FFEEE8E0FFEEE8E0FFEEE8E0FFEEE8
      E0FFEEE8E0FFE5D9C8FF00000000000000000000000000000000000000000000
      0000BD9966FFC5A373FFCCAD80FFD4B890FFDEC5A1FFE6D0B0FFECD8BBFFF2E0
      C6FFF7E6CFFFFBECD6FFFEEFDBFFFFF1DDFFFFF0DCFFFDEED9FFFAEAD4FFF6E5
      CDFFF1DFC4FFECD8BBFFE6D0B0FFDFC7A5FFD6BB94FFCDAF83FFC4A473FFBB97
      63FF000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000BB9662FFBB9662FFBB96
      62FFBB9662FFBB9662FFBB9662FFBB9662FFBB9662FFBB9662FFBB9662FFBB96
      62FFBB9662FFBB9662FFBB9662FF000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000021BDF3FF21BD
      F3FF21BDF3FF21BDF3FF21BDF3FF21BDF3FF21BDF3FF21BDF3FF21BDF3FF21BD
      F3FF21BBF1FF1FB1E7FF1CA3D9FF1A9AD0FF1A9AD0FF1CA3D9FF1FB1E7FF21BB
      F1FF21BDF3FF21BDF3FF21BDF3FF21BDF3FF21BDF3FF21BDF3FF21BDF3FF21BD
      F3FF21BDF3FF21BDF3FF00000000000000000000000000000000E6DAC9FFEFEA
      E2FFEFEAE2FFEFEAE2FFEFEAE2FFEFEAE2FFEFEAE2FFEFEAE2FFEFEAE2FFEFEA
      E2FFECE7DFFFDFDAD3FFCCC8C1FFBFBBB5FFBFBBB5FFCCC8C1FFDFDAD3FFECE7
      DFFFEFEAE2FFEFEAE2FFEFEAE2FFEFEAE2FFEFEAE2FFEFEAE2FFEFEAE2FFEFEA
      E2FFEFEAE2FFE6DAC9FF00000000000000000000000000000000000000000000
      0000C09D6AFFC5A373FFCCAD80FFD4B890FFDEC5A1FFE6D0B0FFECD8BBFFF2E0
      C6FFF7E6CFFFFBECD6FFFEEFDBFFFFF1DDFFFFF0DCFFFDEED9FFFAEAD4FFF6E5
      CDFFF1DFC4FFECD8BBFFE6D0B0FFDFC7A5FFD6BB94FFCDAF83FFC4A473FFBE9B
      67FF000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000BC9864FFBC9864FFBC98
      64FFBC9864FFBC9864FFBC9864FFBC9864FFBC9864FFBC9864FFBC9864FFBC98
      64FFBC9864FFBC9864FFBC9864FF000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000002AC1F5FF2AC1
      F5FF2AC1F5FF2AC1F5FF2AC1F5FF2AC1F5FF2AC1F5FF2AC1F5FF2AC1F5FF29BF
      F3FF27B5E9FF24A7DBFF219DD1FF30C7FFFF30C7FFFF219DD1FF24A7DBFF27B5
      E9FF29BFF3FF2AC1F5FF2AC1F5FF2AC1F5FF2AC1F5FF2AC1F5FF2AC1F5FF2AC1
      F5FF2AC1F5FF2AC1F5FF00000000000000000000000000000000E8DCCBFFF1EC
      E4FFF1ECE4FFF1ECE4FFF1ECE4FFF1ECE4FFF1ECE4FFF1ECE4FFF1ECE4FFEEE9
      E1FFE1DCD5FFCECAC3FFC1BDB6FFD5CEC5FFD5CEC5FFC1BDB6FFCECAC3FFE1DC
      D5FFEEE9E1FFF1ECE4FFF1ECE4FFF1ECE4FFF1ECE4FFF1ECE4FFF1ECE4FFF1EC
      E4FFF1ECE4FFE8DCCBFF00000000000000000000000000000000000000000000
      0000C09D6AFFC5A373FFCCAD80FFD4B890FFDEC5A1FFE6D0B0FFECD8BBFFF2E0
      C6FFF7E6CFFFFBECD6FFFEEFDBFFFFF1DDFFFFF0DCFFFDEED9FFFAEAD4FFF6E5
      CDFFF1DFC4FFECD8BBFFE6D0B0FFDFC7A5FFD6BB94FFCDAF83FFC4A473FFBE9B
      67FF000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000BD9A66FFBD9A66FFBD9A
      66FFBD9A66FFBD9A66FFBD9A66FFBD9A66FFBD9A66FFBD9A66FFBD9A66FFBD9A
      66FFBD9A66FFBD9A66FFBD9A66FF000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000034C5F8FF34C5
      F8FF34C5F8FF34C5F8FF34C5F8FF34C5F8FF34C5F8FF34C5F8FF33C3F6FF30B9
      ECFF2CAADEFF29A0D4FF30C7FFFF30C7FFFF30C7FFFF30C7FFFF29A0D4FF2CAA
      DEFF30B9ECFF33C3F6FF34C5F8FF34C5F8FF34C5F8FF34C5F8FF34C5F8FF34C5
      F8FF34C5F8FF34C5F8FF00000000000000000000000000000000E8DDCDFFF2ED
      E7FFF2EDE7FFF2EDE7FFF2EDE7FFF2EDE7FFF2EDE7FFF2EDE7FFEFEAE4FFE2DD
      D8FFCFCBC5FFC2BEB9FFD9D4CBFFE5DFD6FFE5DFD6FFD9D4CBFFC2BEB9FFCFCB
      C5FFE2DDD8FFEFEAE4FFF2EDE7FFF2EDE7FFF2EDE7FFF2EDE7FFF2EDE7FFF2ED
      E7FFF2EDE7FFE8DDCDFF00000000000000000000000000000000000000000000
      0000C09D6AFFC5A373FFCCAD80FFD4B890FFDEC5A1FFE6D0B0FFECD8BBFFF2E0
      C6FFF7E6CFFFFBECD6FFFEEFDBFFFFF1DDFFFFF0DCFFFDEED9FFFAEAD4FFF6E5
      CDFFF1DFC4FFECD8BBFFE6D0B0FFDFC7A5FFD6BB94FFCDAF83FFC4A473FFBE9B
      67FF000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000BF9B68FFBF9B68FFBF9B
      68FFBF9B68FFBF9B68FFBF9B68FFBF9B68FFBF9B68FFBF9B68FFBF9B68FFBF9B
      68FFBF9B68FFBF9B68FFBF9B68FF000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000003EC9FBFF3EC9
      FBFF3EC9FBFF3EC9FBFF3EC9FBFF3EC9FBFF3EC9FBFF3DC7F9FF3ABDEFFF35AE
      E0FF31A4D6FF31C9FFFF31C9FFFF31C9FFFF31C9FFFF31C9FFFF31C9FFFF31A4
      D6FF35AEE0FF3ABDEFFF3DC7F9FF3EC9FBFF3EC9FBFF3EC9FBFF3EC9FBFF3EC9
      FBFF3EC9FBFF3EC9FBFF00000000000000000000000000000000EADECEFFF4EF
      E9FFF4EFE9FFF4EFE9FFF4EFE9FFF4EFE9FFF4EFE9FFF1ECE6FFE4DFD9FFD1CC
      C7FFC3BFBAFFDBD6CDFFE7E1D9FFEBE5DCFFEBE5DCFFE7E1D9FFDBD6CDFFC3BF
      BAFFD1CCC7FFE4DFD9FFF1ECE6FFF4EFE9FFF4EFE9FFF4EFE9FFF4EFE9FFF4EF
      E9FFF4EFE9FFEADECEFF00000000000000000000000000000000000000000000
      0000C3A579FFC6A980FFCBB088FFD1B792FFD8C09DFFDFC9A9FFE6D2B5FFEDDA
      C0FFF3E2CBFFF8E9D4FFFCEFDBFFFFF2E0FFFFF3E1FFFDF1DFFFFAEDDBFFF5E8
      D5FFEFE1CDFFE8D9C4FFE1D1BAFFD9C7AEFFCFBCA1FFC6B294FFBEA889FFB8A1
      80FF000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000C09D6AFFC09D6AFFC09D
      6AFFC09D6AFFC09D6AFFC09D6AFFC09D6AFFC09D6AFFC09D6AFFC09D6AFFC09D
      6AFFC09D6AFFC09D6AFFC09D6AFF000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000048CCFDFF48CC
      FDFF48CCFDFF48CCFDFF48CCFDFF48CCFDFF47CAFBFF43BFF1FF3DB0E2FF39A6
      D8FF32CBFFFF32CBFFFF32CBFFFF32CBFFFF32CBFFFF32CBFFFF32CBFFFF32CB
      FFFF39A6D8FF3DB0E2FF43BFF1FF47CAFBFF48CCFDFF48CCFDFF48CCFDFF48CC
      FDFF48CCFDFF48CCFDFF00000000000000000000000000000000EBE0D0FFF5F1
      EBFFF5F1EBFFF5F1EBFFF5F1EBFFF5F1EBFFF2EEE8FFE5E1DBFFD1CEC9FFC4C1
      BCFFDDD8D0FFE9E3DCFFEDE7DFFFEDE7DFFFEDE7DFFFEDE7DFFFE9E3DCFFDDD8
      D0FFC4C1BCFFD1CEC9FFE5E1DBFFF2EEE8FFF5F1EBFFF5F1EBFFF5F1EBFFF5F1
      EBFFF5F1EBFFEBE0D0FF00000000000000000000000000000000000000000000
      00000E07002BB08D5FFFB69569FFBD9F77FFC6AA86FFCDB492FFD2BB9BFFD8C1
      A5FFDCC7ACFFE0CCB2FFE3CEB6FFE3D0B8FFE3CFB7FFE2CEB4FFDFCAB0FFDBC6
      AAFFD7C1A3FFD2BB9BFFCDB492FFC7AC89FFBFA27AFFB7976CFFAF8E5FFF0E07
      002B000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000C19E6CFFC19E6CFFC19E
      6CFFC19E6CFFC19E6CFFC19E6CFFC19E6CFFC19E6CFFC19E6CFFC19E6CFFC19E
      6CFFC19E6CFFC19E6CFFC19E6CFF000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000050D0FEFF50D0
      FEFF50D0FEFF50D0FEFF50D0FEFF4FCEFCFF4BC3F2FF44B4E3FF40A9D9FF33CE
      FFFF33CEFFFF33CEFFFF33CEFFFF33CEFFFF33CEFFFF33CEFFFF33CEFFFF33CE
      FFFF33CEFFFF40A9D9FF44B4E3FF4BC3F2FF4FCEFCFF50D0FEFF50D0FEFF50D0
      FEFF50D0FEFF50D0FEFF00000000000000000000000000000000EBE0D1FFF6F2
      EDFFF6F2EDFFF6F2EDFFF6F2EDFFF3EFEAFFE6E2DDFFD2CFCBFFC5C2BEFFDFDA
      D3FFEBE6DEFFEFEAE2FFEFEAE2FFEFEAE2FFEFEAE2FFEFEAE2FFEFEAE2FFEBE6
      DEFFDFDAD3FFC5C2BEFFD2CFCBFFE6E2DDFFF3EFEAFFF6F2EDFFF6F2EDFFF6F2
      EDFFF6F2EDFFEBE0D1FF00000000000000000000000000000000000000000000
      00007E6540B2C5A373FFCCAD80FFD4B890FFDEC5A1FFE6D0B0FFECD8BBFFF2E0
      C6FFF7E6CFFFFBECD6FFFEEFDBFFFFF1DDFFFFF0DCFFFDEED9FFFAEAD4FFF6E5
      CDFFF1DFC4FFECD8BBFFE6D0B0FFDFC7A5FFD6BB94FFCDAF83FFC4A473FF7D63
      3FB200000000000000000000000000000000000000000000000000000000866F
      4CB2C2A06EFFC2A06EFFC2A06EFFC2A06EFFC2A06EFFC2A06EFFC2A06EFFC2A0
      6EFFC2A06EFFC2A06EFFC2A06EFFC2A06EFFC2A06EFFC2A06EFFC2A06EFFC2A0
      6EFFC2A06EFFC2A06EFFC2A06EFFC2A06EFFC2A06EFFC2A06EFFC2A06EFFC2A0
      6EFF866F4CB2000000000000000000000000000000000000000058D2FFFF58D2
      FFFF58D2FFFF58D2FFFF57D0FDFF52C5F3FF4BB6E4FF46ABDAFF34D1FFFF34D1
      FFFF34D1FFFF34D1FFFF34D1FFFF34D1FFFF34D1FFFF34D1FFFF34D1FFFF34D1
      FFFF34D1FFFF34D1FFFF46ABDAFF4BB6E4FF52C5F3FF57D0FDFF58D2FFFF58D2
      FFFF58D2FFFF58D2FFFF00000000000000000000000000000000ECE2D3FFF7F4
      EFFFF7F4EFFFF7F4EFFFF4F1ECFFE7E4DFFFD3D1CCFFC6C3BFFFE1DCD6FFEDE8
      E1FFF1ECE5FFF1ECE5FFF1ECE5FFF1ECE5FFF1ECE5FFF1ECE5FFF1ECE5FFF1EC
      E5FFEDE8E1FFE1DCD6FFC6C3BFFFD3D1CCFFE7E4DFFFF4F1ECFFF7F4EFFFF7F4
      EFFFF7F4EFFFECE2D3FF00000000000000000000000000000000000000000000
      0000BD9966FFC5A373FFCCAD80FFD4B890FFDEC5A1FFE6D0B0FFECD8BBFFF2E0
      C6FFF7E6CFFFFBECD6FFFEEFDBFFFFF1DDFFFFF0DCFFFDEED9FFFAEAD4FFF6E5
      CDFFF1DFC4FFECD8BBFFE6D0B0FFDFC7A5FFD6BB94FFCDAF83FFC4A473FFBB97
      63FF00000000000000000000000000000000000000000000000000000000C3A1
      70FFC3A170FFC3A170FFC3A170FFC3A170FFC3A170FFC3A170FFC3A170FFC3A1
      70FFC3A170FFC3A170FFC3A170FFC3A170FFC3A170FFC3A170FFC3A170FFC3A1
      70FFC3A170FFC3A170FFC3A170FFC3A170FFC3A170FFC3A170FFC3A170FFC3A1
      70FFC3A170FF00000000000000000000000000000000000000005FD4FFFF5FD4
      FFFF5FD4FFFF5ED2FDFF59C7F3FF51B7E4FF4CADDAFF36D5FFFF36D5FFFF36D5
      FFFF36D5FFFF36D5FFFF36D5FFFF36D5FFFF36D5FFFF36D5FFFF36D5FFFF36D5
      FFFF36D5FFFF36D5FFFF36D5FFFF4CADDAFF51B7E4FF59C7F3FF5ED2FDFF5FD4
      FFFF5FD4FFFF5FD4FFFF00000000000000000000000000000000EEE3D4FFF9F5
      F1FFF9F5F1FFF6F2EEFFE8E5E1FFD5D1CEFFC7C4C1FFE4DFD9FFF0EBE5FFF4EF
      E9FFF4EFE9FFF4EFE9FFF4EFE9FFF4EFE9FFF4EFE9FFF4EFE9FFF4EFE9FFF4EF
      E9FFF4EFE9FFF0EBE5FFE4DFD9FFC7C4C1FFD5D1CEFFE8E5E1FFF6F2EEFFF9F5
      F1FFF9F5F1FFEEE3D4FF00000000000000000000000000000000000000000000
      0000C09D6AFFC5A373FFCCAD80FFD4B890FFDEC5A1FFE6D0B0FFECD8BBFFF2E0
      C6FFF7E6CFFFFBECD6FFFEEFDBFFFFF1DDFFFFF0DCFFFDEED9FFFAEAD4FFF6E5
      CDFFF1DFC4FFECD8BBFFE6D0B0FFDFC7A5FFD6BB94FFCDAF83FFC4A473FFBE9B
      67FF000000000000000000000000000000000000000000000000000000000000
      0000C4A372FFC4A372FFC4A372FFC4A372FFC4A372FFC4A372FFC4A372FFC4A3
      72FFC4A372FFC4A372FFC4A372FFC4A372FFC4A372FFC4A372FFC4A372FFC4A3
      72FFC4A372FFC4A372FFC4A372FFC4A372FFC4A372FFC4A372FFC4A372FFC4A3
      72FF00000000000000000000000000000000000000000000000066D7FFFF66D7
      FFFF65D5FDFF5FCAF3FF57BAE4FF51AFDAFF3AD8FFFF3AD8FFFF3AD8FFFF3AD8
      FFFF3AD8FFFF3AD8FFFF3AD8FFFF3AD8FFFF3AD8FFFF3AD8FFFF3AD8FFFF3AD8
      FFFF3AD8FFFF3AD8FFFF3AD8FFFF3AD8FFFF51AFDAFF57BAE4FF5FCAF3FF65D5
      FDFF66D7FFFF66D7FFFF00000000000000000000000000000000EEE4D6FFFAF7
      F3FFF7F4F0FFE9E7E3FFD6D3D0FFC8C6C2FFE6E2DCFFF2EEE8FFF6F2ECFFF6F2
      ECFFF6F2ECFFF6F2ECFFF6F2ECFFF6F2ECFFF6F2ECFFF6F2ECFFF6F2ECFFF6F2
      ECFFF6F2ECFFF6F2ECFFF2EEE8FFE6E2DCFFC8C6C2FFD6D3D0FFE9E7E3FFF7F4
      F0FFFAF7F3FFEEE4D6FF00000000000000000000000000000000000000000000
      0000C09D6AFFC5A373FFCCAD80FFD4B890FFDEC5A1FFE6D0B0FFECD8BBFFF2E0
      C6FFF7E6CFFFFBECD6FFFEEFDBFFFFF1DDFFFFF0DCFFFDEED9FFFAEAD4FFF6E5
      CDFFF1DFC4FFECD8BBFFE6D0B0FFDFC7A5FFD6BB94FFCDAF83FFC4A473FFBE9B
      67FF000000000000000000000000000000000000000000000000000000000000
      000000000000C6A474FFC6A474FFC6A474FFC6A474FFC6A474FFC6A474FFC6A4
      74FFC6A474FFC6A474FFC6A474FFC6A474FFC6A474FFC6A474FFC6A474FFC6A4
      74FFC6A474FFC6A474FFC6A474FFC6A474FFC6A474FFC6A474FFC6A474FF0000
      00000000000000000000000000000000000000000000000000006DD9FFFF6CD7
      FDFF67CDF4FF5DBCE5FF57B1DAFF3FDBFFFF3FDBFFFF3FDBFFFF3FDBFFFF3FDB
      FFFF3FDBFFFF3FDBFFFF3FDBFFFF3FDBFFFF3FDBFFFF3FDBFFFF3FDBFFFF3FDB
      FFFF3FDBFFFF3FDBFFFF3FDBFFFF3FDBFFFF3FDBFFFF57B1DAFF5DBCE5FF67CD
      F4FF6CD7FDFF6DD9FFFF00000000000000000000000000000000EFE5D7FFF8F5
      F1FFECE9E6FFD8D5D2FFC9C6C3FFE7E4DFFFF4F0EBFFF8F4EFFFF8F4EFFFF8F4
      EFFFF8F4EFFFF8F4EFFFF8F4EFFFF8F4EFFFF8F4EFFFF8F4EFFFF8F4EFFFF8F4
      EFFFF8F4EFFFF8F4EFFFF8F4EFFFF4F0EBFFE7E4DFFFC9C6C3FFD8D5D2FFECE9
      E6FFF8F5F1FFEFE5D7FF00000000000000000000000000000000000000000000
      0000C09D6AFFC5A373FFCCAD80FFD4B890FFDEC5A1FFE6D0B0FFECD8BBFFF2E0
      C6FFF7E6CFFFFBECD6FFFEEFDBFFFFF1DDFFFFF0DCFFFDEED9FFFAEAD4FFF6E5
      CDFFF1DFC4FFECD8BBFFE6D0B0FFDFC7A5FFD6BB94FFCDAF83FFC4A473FFBE9B
      67FF000000000000000000000000000000000000000000000000000000000000
      00000000000000000000C7A575FFC7A575FFC7A575FFC7A575FFC7A575FFC7A5
      75FFC7A575FFC7A575FFC7A575FFC7A575FFC7A575FFC7A575FFC7A575FFC7A5
      75FFC7A575FFC7A575FFC7A575FFC7A575FFC7A575FFC7A575FF000000000000
      000000000000000000000000000000000000000000000000000074D9FDFF6ECF
      F4FF65C0E6FF5EB4DBFF47DFFFFF47DFFFFF47DFFFFF47DFFFFF47DFFFFF47DF
      FFFF47DFFFFF47DFFFFF47DFFFFF47DFFFFF47DFFFFF47DFFFFF47DFFFFF47DF
      FFFF47DFFFFF47DFFFFF47DFFFFF47DFFFFF47DFFFFF47DFFFFF5EB4DBFF65C0
      E6FF6ECFF4FF74D9FDFF00000000000000000000000000000000EDE3D5FFEDEB
      E8FFDAD9D5FFCCCAC7FFE8E7E2FFF5F3EEFFF9F7F2FFF9F7F2FFF9F7F2FFF9F7
      F2FFF9F7F2FFF9F7F2FFF9F7F2FFF9F7F2FFF9F7F2FFF9F7F2FFF9F7F2FFF9F7
      F2FFF9F7F2FFF9F7F2FFF9F7F2FFF9F7F2FFF5F3EEFFE8E7E2FFCCCAC7FFDAD9
      D5FFEDEBE8FFEDE3D5FF00000000000000000000000000000000000000000000
      0000C3A579FFC6A980FFCBB088FFD1B792FFD8C09DFFDFC9A9FFE6D2B5FFEDDA
      C0FFF3E2CBFFF8E9D4FFFCEFDBFFFFF2E0FFFFF3E1FFFDF1DFFFFAEDDBFFF5E8
      D5FFEFE1CDFFE8D9C4FFE1D1BAFFD9C7AEFFCFBCA1FFC6B294FFBEA889FFB8A1
      80FF000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000C8A777FFC8A777FFC8A777FFC8A777FFC8A7
      77FFC8A777FFC8A777FFC8A777FFC8A777FFC8A777FFC8A777FFC8A777FFC8A7
      77FFC8A777FFC8A777FFC8A777FFC8A777FFC8A777FF00000000000000000000
      000000000000000000000000000000000000000000000000000374CEF3FF6ABF
      E5FF64B5DBFF56E2FFFF56E2FFFF56E2FFFF56E2FFFF56E2FFFF56E2FFFF56E2
      FFFF56E2FFFF56E2FFFF56E2FFFF56E2FFFF56E2FFFF56E2FFFF56E2FFFF56E2
      FFFF56E2FFFF56E2FFFF56E2FFFF56E2FFFF56E2FFFF56E2FFFF56E2FFFF64B5
      DBFF6ABFE5FF74CEF3FF00000003000000000000000000000003E1D8CBFFD9D8
      D5FFCCCBC8FFE9E7E4FFF7F5F1FFFBF9F5FFFBF9F5FFFBF9F5FFFBF9F5FFFBF9
      F5FFFBF9F5FFFBF9F5FFFBF9F5FFFBF9F5FFFBF9F5FFFBF9F5FFFBF9F5FFFBF9
      F5FFFBF9F5FFFBF9F5FFFBF9F5FFFBF9F5FFFBF9F5FFF7F5F1FFE9E7E4FFCCCB
      C8FFD9D8D5FFE1D8CBFF00000003000000000000000000000000000000000000
      00000E07002BB08D5FFFB69569FFBD9F77FFC6AA86FFCDB492FFD2BB9BFFD8C1
      A5FFDCC7ACFFE0CCB2FFE3CEB6FFE3D0B8FFE3CFB7FFE2CEB4FFDFCAB0FFDBC6
      AAFFD7C1A3FFD2BB9BFFCDB492FFC7AC89FFBFA27AFFB7976CFFAF8E5FFF0E07
      002B000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000C8A878FFC8A878FFC8A878FFC8A8
      78FFC8A878FFC8A878FFC8A878FFC8A878FFC8A878FFC8A878FFC8A878FFC8A8
      78FFC8A878FFC8A878FFC8A878FFC8A878FF0000000000000000000000000000
      000000000000000000000000000000000000000000000000010776CBEDFF6FC0
      E4FF6DDDF8FF6DE7FFFF6DE7FFFF6DE7FFFF6DE7FFFF6DE7FFFF6DE7FFFF6DE7
      FFFF6DE7FFFF6DE7FFFF6DE7FFFF6DE7FFFF6DE7FFFF6DE7FFFF6DE7FFFF6DE7
      FFFF6DE7FFFF6DE7FFFF6DE7FFFF6DE7FFFF6DE7FFFF6DE7FFFF6DE7FFFF6DDD
      F8FF6FC0E4FF76CBEDFF00000107000000000000000000000007DAD2C5FFD9D7
      D5FFE4E2DFFFF8F6F2FFFDFBF7FFFDFBF7FFFDFBF7FFFDFBF7FFFDFBF7FFFDFB
      F7FFFDFBF7FFFDFBF7FFFDFBF7FFFDFBF7FFFDFBF7FFFDFBF7FFFDFBF7FFFDFB
      F7FFFDFBF7FFFDFBF7FFFDFBF7FFFDFBF7FFFDFBF7FFFDFBF7FFF8F6F2FFE4E2
      DFFFD9D7D5FFDAD2C5FF00000007000000000000000000000000000000000000
      00007E6540B2C5A373FFCCAD80FFD4B890FFDEC5A1FFE6D0B0FFECD8BBFFF2E0
      C6FFF7E6CFFFFBECD6FFFEEFDBFFFFF1DDFFFFF0DCFFFDEED9FFFAEAD4FFF6E5
      CDFFF1DFC4FFECD8BBFFE6D0B0FFDFC7A5FFD6BB94FFCDAF83FFC4A473FF7D63
      3FB2000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000C9A97AFFC9A97AFFC9A9
      7AFFC9A97AFFC9A97AFFC9A97AFFC9A97AFFC9A97AFFC9A97AFFC9A97AFFC9A9
      7AFFC9A97AFFC9A97AFFC9A97AFF000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000385D8F8FF87EB
      FFFF87EBFFFF87EBFFFF87EBFFFF87EBFFFF87EBFFFF87EBFFFF87EBFFFF87EB
      FFFF87EBFFFF87EBFFFF87EBFFFF87EBFFFF87EBFFFF87EBFFFF87EBFFFF87EB
      FFFF87EBFFFF87EBFFFF87EBFFFF87EBFFFF87EBFFFF87EBFFFF87EBFFFF87EB
      FFFF87EBFFFF85D8F8FF00000003000000000000000000000003E8E0D2FFECEA
      E7FFF9F7F4FFFDFBF8FFFEFCF9FFFEFCF9FFFEFCF9FFFEFCF9FFFEFCF9FFFEFC
      F9FFFEFCF9FFFEFCF9FFFEFCF9FFFEFCF9FFFEFCF9FFFEFCF9FFFEFCF9FFFEFC
      F9FFFEFCF9FFFEFCF9FFFEFCF9FFFEFCF9FFFEFCF9FFFEFCF9FFFDFBF8FFF9F7
      F4FFECEAE7FFE8E0D2FF00000003000000000000000000000000000000000000
      0000BD9966FFC5A373FFCCAD80FFD4B890FFDEC5A1FFE6D0B0FFECD8BBFFF2E0
      C6FFF7E6CFFFFBECD6FFFEEFDBFFFFF1DDFFFFF0DCFFFDEED9FFFAEAD4FFF6E5
      CDFFF1DFC4FFECD8BBFFE6D0B0FFDFC7A5FFD6BB94FFCDAF83FFC4A473FFBB97
      63FF000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000CAAA7BFFCAAA
      7BFFCAAA7BFFCAAA7BFFCAAA7BFFCAAA7BFFCAAA7BFFCAAA7BFFCAAA7BFFCAAA
      7BFFCAAA7BFFCAAA7BFF00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000A0EFFFFFA0EF
      FFFFA0EFFFFFA0EFFFFFA0EFFFFFA0EFFFFFA0EFFFFFA0EFFFFFA0EFFFFFA0EF
      FFFFA0EFFFFFA0EFFFFFA0EFFFFFA0EFFFFFA0EFFFFFA0EFFFFFA0EFFFFFA0EF
      FFFFA0EFFFFFA0EFFFFFA0EFFFFFA0EFFFFFA0EFFFFFA0EFFFFFA0EFFFFFA0EF
      FFFFA0EFFFFFA0EFFFFF00000000000000000000000000000000E3E1DFFFEEEC
      EAFFF1EFEDFFF1EFEDFFF1EFEDFFF1EFEDFFF1EFEDFFF1EFEDFFF1EFEDFFF1EF
      EDFFF1EFEDFFF1EFEDFFF1EFEDFFF1EFEDFFF1EFEDFFF1EFEDFFF1EFEDFFF1EF
      EDFFF1EFEDFFF1EFEDFFF1EFEDFFF1EFEDFFF1EFEDFFF1EFEDFFF1EFEDFFF1EF
      EDFFEEECEAFFE3E1DFFF00000000000000000000000000000000000000000000
      0000C09D6AFFC5A373FFCCAD80FFD4B890FFDEC5A1FFE6D0B0FFECD8BBFFF2E0
      C6FFF7E6CFFFFBECD6FFFEEFDBFFFFF1DDFFFFF0DCFFFDEED9FFFAEAD4FFF6E5
      CDFFF1DFC4FFECD8BBFFE6D0B0FFDFC7A5FFD6BB94FFCDAF83FFC4A473FFBE9B
      67FF000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000CBAB
      7CFFCBAB7CFFCBAB7CFFCBAB7CFFCBAB7CFFCBAB7CFFCBAB7CFFCBAB7CFFCBAB
      7CFFCBAB7CFF0000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000C09D6AFFC5A373FFCCAD80FFD4B890FFDEC5A1FFE6D0B0FFECD8BBFFF2E0
      C6FFF7E6CFFFFBECD6FFFEEFDBFFFFF1DDFFFFF0DCFFFDEED9FFFAEAD4FFF6E5
      CDFFF1DFC4FFECD8BBFFE6D0B0FFDFC7A5FFD6BB94FFCDAF83FFC4A473FFBE9B
      67FF000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000CBAC7DFFCBAC7DFFCBAC7DFFCBAC7DFFCBAC7DFFCBAC7DFFCBAC7DFFCBAC
      7DFF000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000866E4AB2C5A373FFCCAD80FFD4B890FFDEC5A1FFE6D0B0FFECD8BBFFF2E0
      C6FFF7E6CFFFFBECD6FFFEEFDBFFFFF1DDFFFFF0DCFFFDEED9FFFAEAD4FFF6E5
      CDFFF1DFC4FFECD8BBFFE6D0B0FFDFC7A5FFD6BB94FFCDAF83FFC4A473FF856C
      49B2000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000CCAC7EFFCCAC7EFFCCAC7EFFCCAC7EFFCCAC7EFFCCAC7EFF0000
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
      0000000000008A7250B2CCAD80FFD4B890FFDEC5A1FFE6D0B0FFECD8BBFFF2E0
      C6FFF7E6CFFFFBECD6FFFEEFDBFFFFF1DDFFFFF0DCFFFDEED9FFFAEAD4FFF6E5
      CDFFF1DFC4FFECD8BBFFE6D0B0FFDFC7A5FFD6BB94FFCDAF83FF887250B20000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000CCAC7EFFCCAC7EFFCCAC7EFFCCAC7EFF000000000000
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
      0000000000000000000000000000CCAC7EFFCCAC7EFF00000000000000000000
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
      00000000000000000000000000000000000000000000634A2699A57B3FFFA57B
      3FFFA57B3FFFA57B3FFFA57B3FFFA57B3FFFA57B3FFFA57B3FFFA57B3FFF634A
      26990000000000000000000000000000000000000000A67C40FFA67C40FFA67C
      40FFA67C40FFA67C40FFA67C40FFA67C40FFA67C40FFA67C40FFA67C40FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000655F567FC4B8A7FF5D564D7F000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000655F567FC4B8A7FF5D564D7F000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000A77D42FFA77D42FFA77D
      42FFA77D42FFA77D42FFA77D42FFA77D42FFA77D42FFA77D42FFA77D42FFA77D
      42FF0000000000000000000000000000000000000000A98145FFA98145FFA981
      45FFA98145FFA98145FFA98145FFA98145FFA98145FFA98145FFA98145FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      00000058758000AFE9FF00AFE9FF00AFE9FF00AFE9FF00AFE9FF00AFE9FF00AF
      E9FF00AFE9FF00AFE9FF00AFE9FF00AFE9FF00AFE9FF00AFE9FF00AFE9FF00AF
      E9FF00AFE9FF00AFE9FF00AFE9FF00AFE9FF00AFE9FF00AFE9FF00AFE9FF0084
      AEC0000000000000000000000000000000000000000000000000000000000000
      0000CBBFAEFFC4B8A7FFBBAE9BFF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000CBBFAEFFC4B8A7FFBBAE9BFF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000A98146FFA98146FFA981
      46FFA98146FFA98146FFA98146FFA98146FFA98146FFA98146FFA98146FFA981
      46FF00000000000000000000000000000000000000000000000000000000AD85
      4CFFAD854CFFAD854CFFAD854CFFAD854CFFAD854CFF00000000040301060000
      0000000000000000000000000000000000000000000000000000000000000063
      829300AFE9FF00AFE9FF00AFE9FF00AFE9FF00AFE9FF00AFE9FF00AFE9FF00AF
      E9FF00AFE9FF00AFE9FF00AFE9FF00AFE9FF00AFE9FF00AFE9FF00AFE9FF00AF
      E9FF00AFE9FF00AFE9FF00AFE9FF00AFE9FF00AFE9FF00AFE9FF00AFE9FF00AF
      E9FF0084AEC00000000000000000000000000000000000000000000000000000
      0000CBBFAEFFC4B8A7FFBBAE9BFF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000CBBFAEFFC4B8A7FFBBAE9BFF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000AC844AFFAC844AFFAC84
      4AFFAC844AFFF0E7D3FFF0E7D3FFF0E7D3FFAC844AFFAC844AFFAC844AFFAC84
      4AFF00000000000000000000000000000000000000000000000000000000B18A
      52FFB18A52FFB18A52FFB18A52FFB18A52FFB18A52FF00000000000000000000
      000000000000000000000000000000000000000000000000000000AAE0FF03B1
      EAFF03B1EAFF01ABE0FF03B1EAFF03B1EAFF03B1EAFF03B1EAFF03B1EAFF03B1
      EAFF03B1EAFF03B1EAFF03B1EAFF03B1EAFF03B1EAFF03B1EAFF03B1EAFF03B1
      EAFF03B1EAFF03B1EAFF03B1EAFF03B1EAFF03B1EAFF03B1EAFF03B1EAFF03B1
      EAFF03B1EAFF0000000000000000000000000000000000000000000000000000
      0000CBBFAEFFC4B8A7FFBBAE9BFF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000CBBFAEFFC4B8A7FFBBAE9BFF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000AE874EFFAE874EFFAE87
      4EFFAE874EFFF0E7D3FFF0E7D3FFF0E7D3FFAE874EFFAE874EFFAE874EFFAE87
      4EFF00000000B5905AFFB5905AFFB5905AFFB5905AFFB5905AFFB5905AFFB590
      5AFFB5905AFFB5905AFFB5905AFFB5905AFFB5905AFFB5905AFFB5905AFFB590
      5AFFB5905AFFB5905AFFB5905AFF00000000000000000000000000A6D7FF00A6
      D7FF00AAE0FF00A6D7FF0BB4ECFF0BB4ECFF0BB4ECFF0BB4ECFF0BB4ECFF0BB4
      ECFF0BB4ECFF0BB4ECFF0BB4ECFF0BB4ECFF0BB4ECFF0BB4ECFF0BB4ECFF0BB4
      ECFF0BB4ECFF0BB4ECFF0BB4ECFF0BB4ECFF0BB4ECFF0BB4ECFF0BB4ECFF0BB4
      ECFF0BB4ECFF0000000000000000000000000000000000000000000000000000
      0000CBBFAEFFC4B8A7FFBBAE9BFF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000CBBFAEFFC4B8A7FFBBAE9BFF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000B18B53FFB18B53FFB18B
      53FFB18B53FFB18B53FFB18B53FFB18B53FFB18B53FFB18B53FFB18B53FFB18B
      53FF00000000B9945FFFB9945FFFB9945FFFB9945FFFB9945FFFB9945FFFB994
      5FFFB9945FFFF0E7D3FFF0E7D3FFB9945FFFB9945FFFB9945FFFB9945FFFB994
      5FFFB9945FFFB9945FFFB9945FFF00000000000000000000000000AFE9FF00AF
      E9FF00AFE9FF00A6D7FF14B8EFFF14B8EFFF14B8EFFF14B8EFFF14B8EFFF14B8
      EFFF14B8EFFF14B8EFFF14B8EFFF14B8EFFF14B8EFFF14B8EFFF14B8EFFF14B8
      EFFF14B8EFFF14B8EFFF14B8EFFF14B8EFFF14B8EFFF14B8EFFF14B8EFFF14B8
      EFFF14B8EFFF0000000000000000000000000000000000000000000000000000
      0000CBBFAEFFC4B8A7FFBBAE9BFF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000CBBFAEFFC4B8A7FFBBAE9BFF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000B48F58FFB48F58FFB48F
      58FFB48F58FFB48F58FFB48F58FFB48F58FFB48F58FFB48F58FFB48F58FFB48F
      58FF00000000BB9762FFBB9762FFBB9762FFBB9762FFBB9762FFBB9762FFBB97
      62FFBB9762FFBB9762FFBB9762FFBB9762FFBB9762FFBB9762FFBB9762FFBB97
      62FFBB9762FFBB9762FFBB9762FF00000000000000000000000002B1EAFF02B1
      EAFF02B1EAFF01A7D8FF1DBCF2FF1DBCF2FF1DBCF2FF1DBCF2FF1DBCF2FF1DBC
      F2FF1DBCF2FF1DBCF2FF1DBCF2FF1DBCF2FF1DBCF2FF1DBCF2FF1DBCF2FF1DBC
      F2FF1DBCF2FF1DBCF2FF1DBCF2FF1DBCF2FF1DBCF2FF1DBCF2FF1DBCF2FF1DBC
      F2FF1DBCF2FF0000000000000000000000000000000000000000000000000000
      0000CBBFAEFFC4B8A7FFBBAE9BFF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000016
      0C1E023B234E0E503363112C1E33040805090000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000CBBFAEFFC4B8A7FFBBAE9BFF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000001816
      141E43403B4E5A575263302E2C33080807090000000000000000000000000000
      00000000000000000000000000000000000000000000B7925DFFB7925DFFB792
      5DFFB7925DFFB7925DFFB7925DFFB7925DFFB7925DFFB7925DFFB7925DFFB792
      5DFF00000000BD9965FFBD9965FFF2E9D7FFF2E9D7FFF2E9D7FFF2E9D7FFF2E9
      D7FFF2E9D7FFF2E9D7FFF2E9D7FFF2E9D7FFF2E9D7FFF2E9D7FFF2E9D7FFF2E9
      D7FFF2E9D7FFBD9965FFBD9965FF00000000000000000000000007B2EBFF07B2
      EBFF07B2EBFF05A8D9FF28C0F5FF28C0F5FF28C0F5FF28C0F5FF28C0F5FF28C0
      F5FF28C0F5FF28C0F5FF28C0F5FF28C0F5FF28C0F5FF28C0F5FF28C0F5FF28C0
      F5FF28C0F5FF28C0F5FF28C0F5FF28C0F5FF28C0F5FF28C0F5FF28C0F5FF28C0
      F5FF28C0F5FF0000000000000000000000000000000000000000000000000000
      0000CBBFAEFFC4B8A7FFBBAE9BFF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000311B4800A15AE400BB
      6CFF06C274FF25CF85FF56DD9AFF75DEA2F642835D960B1B1221000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000CBBFAEFFC4B8A7FFBBAE9BFF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000036322D48AFA495E4CEC2
      B2FFDCD2C3FFE9E0D4FFF1EAE0FFE6DED4F6868079961B1A1821000000000000
      00000000000000000000000000000000000000000000B9945FFFB9945FFFB994
      5FFFB9945FFFB9945FFFB9945FFFB9945FFFB9945FFFB9945FFFB9945FFFB994
      5FFF00000000BE9B68FFBE9B68FFF3EBDAFFF3EBDAFFF3EBDAFFF3EBDAFFF3EB
      DAFFF3EBDAFFF3EBDAFFF3EBDAFFF3EBDAFFF3EBDAFFF3EBDAFFF3EBDAFFF3EB
      DAFFF3EBDAFFBE9B68FFBE9B68FF0000000000000000000000000CB5EDFF0CB5
      EDFF0CB5EDFF08AADAFF34C5F8FF34C5F8FF34C5F8FF34C5F8FF34C5F8FF34C5
      F8FF34C5F8FF34C5F8FF34C5F8FF34C5F8FF34C5F8FF34C5F8FF34C5F8FF34C5
      F8FF34C5F8FF34C5F8FF34C5F8FF34C5F8FF34C5F8FF34C5F8FF34C5F8FF34C5
      F8FF34C5F8FF0000000000000000000000000000000000000000000000000000
      0000CBBFAEFFC4B8A7FFBBAE9BFF000000000000000000000000000000000000
      0000000000000000000000000000000A050F00683A9900AF61FF00B465FF00BB
      6CFF06C274FF25CF85FF56DD9AFF79E7A8FF71E09FFF54CA86F3204D335D0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000CBBFAEFFC4B8A7FFBBAE9BFF000000000000000000000000000000000000
      00000000000000000000000000000B0A090F736C6299C0B4A2FFC4B8A7FFCEC2
      B2FFDCD2C3FFE9E0D4FFF1EAE0FFEFE7DCFFE4DBCEFFCDC3B5F349453F5D0000
      00000000000000000000000000000000000000000000BA9661FFBA9661FFBA96
      61FFBA9661FFBA9661FFBA9661FFBA9661FFBA9661FFBA9661FFBA9661FFBA96
      61FF00000000C09E6CFFC09E6CFFF4EDDEFFF4EDDEFFF4EDDEFFF4EDDEFFF4ED
      DEFFF4EDDEFFF4EDDEFFF4EDDEFFF4EDDEFFF4EDDEFFF4EDDEFFF4EDDEFFF4ED
      DEFFF4EDDEFFC09E6CFFC09E6CFF00000000000000000000000013B7EFFF13B7
      EFFF13B7EFFF0DABDCFF3FC9FBFF3FC9FBFF3FC9FBFF3FC9FBFF3FC9FBFF3FC9
      FBFF3FC9FBFF3FC9FBFF3FC9FBFF3FC9FBFF3FC9FBFF3FC9FBFF3FC9FBFF3FC9
      FBFF3FC9FBFF3FC9FBFF3FC9FBFF3FC9FBFF3FC9FBFF3FC9FBFF3FC9FBFF3FC9
      FBFF3FC9FBFF0000000000000000000000000000000000000000000000000000
      00004DBB83FFB2BBA3FFBBAE9BFF000000000000000000000000000000000000
      0000000000000000000003211330059956DE00AE61FF00AF61FF00B465FF00BB
      6CFF06C274FF25CF85FF56DD9AFF79E7A8FF71E09FFF58D48DFF58D48DFF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000C3B7A6FFC5B9A8FFBBAE9BFF000000000000000000000000000000000000
      0000000000000000000025232030A99F90DEC1B5A3FFC0B4A2FFC4B8A7FFCEC2
      B2FFDCD2C3FFE9E0D4FFF1EAE0FFEFE7DCFFE4DBCEFFD8CDBEFFCABEAEFF0000
      00000000000000000000000000000000000000000000BB9864FFBB9864FFBB98
      64FFBB9864FFBB9864FFBB9864FFBB9864FFBB9864FFBB9864FFBB9864FFBB98
      64FF00000000C2A06EFFC2A06EFFF6EFE2FFF6EFE2FFF6EFE2FFF6EFE2FFF6EF
      E2FFF6EFE2FFF6EFE2FFF6EFE2FFF6EFE2FFF6EFE2FFF6EFE2FFF6EFE2FFF6EF
      E2FFF6EFE2FFC2A06EFFC2A06EFF0000000000000000000000001ABAF1FF1ABA
      F1FF1ABAF1FF12ADDDFF4ACDFDFF4ACDFDFF4ACDFDFF4ACDFDFF4ACDFDFF4ACD
      FDFF4ACDFDFF4ACDFDFF4ACDFDFF4ACDFDFF4ACDFDFF4ACDFDFF4ACDFDFF4ACD
      FDFF4ACDFDFF4ACDFDFF4ACDFDFF4ACDFDFF4ACDFDFF4ACDFDFF4ACDFDFF4ACD
      FDFF4ACDFDFF0000000000000000000000000000000000000000000000000000
      000019BA70FF46CC89FF85CD9DFF22412F480205030600000000000000000104
      02060A281936126B409311B066F905B063FF00AE61FF00AF61FF00B465FF00BB
      6CFF06C274FF25CF85FF56DD9AFF79E7A8FF71E09FFF58D48DFF58D48DFF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000C0B4A2FFCDC1B1FFD0C4B4FF403D3A480505040600000000000000000504
      04062C2A2636766F6693C3B7A7F9C3B7A6FFC1B5A3FFC0B4A2FFC4B8A7FFCEC2
      B2FFDCD2C3FFE9E0D4FFF1EAE0FFEFE7DCFFE4DBCEFFD8CDBEFFCABEAEFF0000
      00000000000000000000000000000000000000000000BD9966FFBD9966FFBD99
      66FFBD9966FFBD9966FFBD9966FFBD9966FFBD9966FFBD9966FFBD9966FFBD99
      66FF00000000C4A271FFC4A271FFF7F2E6FFF7F2E6FFF7F2E6FFF7F2E6FFF7F2
      E6FFF7F2E6FFF7F2E6FFF7F2E6FFF7F2E6FFF7F2E6FFF7F2E6FFF7F2E6FFF7F2
      E6FFF7F2E6FFC4A271FFC4A271FF00000000000000000000000021BEF3FF21BE
      F3FF21BEF3FF17B0DEFF54D1FFFF54D1FFFF54D1FFFF54D1FFFF54D1FFFF54D1
      FFFF54D1FFFF54D1FFFF54D1FFFF54D1FFFF54D1FFFF54D1FFFF54D1FFFF54D1
      FFFF54D1FFFF54D1FFFF54D1FFFF54D1FFFF54D1FFFF54D1FFFF54D1FFFF54D1
      FFFF54D1FFFF0000000000000000000000000000000000000000000000000000
      000019BA70FF41CD88FF66DE9EFF7AE7A8FF75E3A1FF51C080E740AD71D53FC9
      7EFF2FC176FF1FBA6FFF11B468FF05B063FF00AE61FF00AF61FF00B465FF00BB
      6CFF06C274FF25CF85FF56DD9AFF79E7A8FF71E09FFF58D48DFF58D48DFF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000C0B4A2FFCDC1B1FFDBD1C2FFE4DBCEFFE9E1D4FFD3CBC0E7BDB6AAD5DAD0
      C0FFD2C8B7FFCDC1B1FFC8BCABFFC3B7A6FFC1B5A3FFC0B4A2FFC4B8A7FFCEC2
      B2FFDCD2C3FFE9E0D4FFF1EAE0FFEFE7DCFFE4DBCEFFD8CDBEFFCABEAEFF0000
      00000000000000000000000000000000000000000000BE9B68FFBE9B68FFBE9B
      68FFBE9B68FFBE9B68FFBE9B68FFBE9B68FFBE9B68FFBE9B68FFBE9B68FFBE9B
      68FF00000000C5A474FFC5A474FFF8F3E9FFF8F3E9FFF8F3E9FFF8F3E9FFF8F3
      E9FFF8F3E9FFF8F3E9FFF8F3E9FFF8F3E9FFF8F3E9FFF8F3E9FFF8F3E9FFF8F3
      E9FFF8F3E9FFC5A474FFC5A474FF0000000000000000000000002AC1F5FF2AC1
      F5FF2AC1F5FF1DB2E0FF5CD3FFFF5CD3FFFF5CD3FFFF5CD3FFFF5CD3FFFF5CD3
      FFFF5CD3FFFF5CD3FFFF5CD3FFFF5CD3FFFF5CD3FFFF5CD3FFFF5CD3FFFF5CD3
      FFFF5CD3FFFF5CD3FFFF5CD3FFFF5CD3FFFF5CD3FFFF5CD3FFFF5CD3FFFF5CD3
      FFFF5CD3FFFF0000000000000000000000000000000000000000000000000000
      000019BA70FF41CD88FF66DE9EFF7AE7A8FF75E3A1FF59D48DFF4DCF87FF3FC9
      7EFF2FC176FF1FBA6FFF11B468FF05B063FF00AE61FF00AF61FF00B465FF00BB
      6CFF06C274FF25CF85FF56DD9AFF79E7A8FF71E09FFF58D48DFF58D48DFF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000C0B4A2FFCDC1B1FFDBD1C2FFE4DBCEFFE9E1D4FFE9E0D4FFE3DACCFFDAD0
      C0FFD2C8B7FFCDC1B1FFC8BCABFFC3B7A6FFC1B5A3FFC0B4A2FFC4B8A7FFCEC2
      B2FFDCD2C3FFE9E0D4FFF1EAE0FFEFE7DCFFE4DBCEFFD8CDBEFFCABEAEFF0000
      00000000000000000000000000000000000000000000BF9D6AFFBF9D6AFFBF9D
      6AFFBF9D6AFFBF9D6AFFBF9D6AFFBF9D6AFFBF9D6AFFBF9D6AFFBF9D6AFFBF9D
      6AFF00000000C8A676FFC8A676FFF9F5EBFFF9F5EBFFF9F5EBFFF9F5EBFFF9F5
      EBFFF9F5EBFFF9F5EBFFF9F5EBFFF9F5EBFFF9F5EBFFF9F5EBFFF9F5EBFFF9F5
      EBFFF9F5EBFFC8A676FFC8A676FF00000000000000000000000032C4F8FF32C4
      F8FF32C4F8FF23B4E2FF64D6FFFF64D6FFFF64D6FFFF64D6FFFF64D6FFFF64D6
      FFFF64D6FFFF64D6FFFF64D6FFFF64D6FFFF64D6FFFF64D6FFFF64D6FFFF64D6
      FFFF64D6FFFF64D6FFFF64D6FFFF64D6FFFF64D6FFFF64D6FFFF64D6FFFF64D6
      FFFF64D6FFFF0000000000000000000000000000000000000000000000000000
      000019BA70FF41CD88FF66DE9EFF7AE7A8FF75E3A1FF59D48DFF4DCF87FF3FC9
      7EFF2FC176FF1FBA6FFF11B468FF05B063FF00AE61FF00AF61FF00B465FF00BB
      6CFF06C274FF25CF85FF56DD9AFF79E7A8FF71E09FFF58D48DFF58D48DFF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000C0B4A2FFCDC1B1FFDBD1C2FFE4DBCEFFE9E1D4FFE9E0D4FFE3DACCFFDAD0
      C0FFD2C8B7FFCDC1B1FFC8BCABFFC3B7A6FFC1B5A3FFC0B4A2FFC4B8A7FFCEC2
      B2FFDCD2C3FFE9E0D4FFF1EAE0FFEFE7DCFFE4DBCEFFD8CDBEFFCABEAEFF0000
      00000000000000000000000000000000000000000000C19E6CFFC19E6CFFC19E
      6CFFC19E6CFFC19E6CFFC19E6CFFC19E6CFFC19E6CFFC19E6CFFC19E6CFFC19E
      6CFF00000000C9A879FFC9A879FFFAF6EDFFFAF6EDFFFAF6EDFFFAF6EDFFFAF6
      EDFFFAF6EDFFFAF6EDFFFAF6EDFFFAF6EDFFFAF6EDFFFAF6EDFFFAF6EDFFFAF6
      EDFFFAF6EDFFC9A879FFC9A879FF0000000000000000000000003AC7FAFF3AC7
      FAFF3AC7FAFF28B6E3FF6DD8FFFF6DD8FFFF6DD8FFFF6DD8FFFF6DD8FFFF6DD8
      FFFF6DD8FFFF6DD8FFFF6DD8FFFF6DD8FFFF6DD8FFFF6DD8FFFF6DD8FFFF6DD8
      FFFF6DD8FFFF6DD8FFFF6DD8FFFF6DD8FFFF6DD8FFFF6DD8FFFF6DD8FFFF6DD8
      FFFF6DD8FFFF0000000000000000000000000000000000000000000000000000
      000019BA70FF41CD88FF66DE9EFF7AE7A8FF75E3A1FF59D48DFF4DCF87FF3FC9
      7EFF2FC176FF1FBA6FFF11B468FF05B063FF00AE61FF00AF61FF00B465FF00BB
      6CFF06C274FF25CF85FF56DD9AFF79E7A8FF71E09FFF58D48DFF58D48DFF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000C0B4A2FFCDC1B1FFDBD1C2FFE4DBCEFFE9E1D4FFE9E0D4FFE3DACCFFDAD0
      C0FFD2C8B7FFCDC1B1FFC8BCABFFC3B7A6FFC1B5A3FFC0B4A2FFC4B8A7FFCEC2
      B2FFDCD2C3FFE9E0D4FFF1EAE0FFEFE7DCFFE4DBCEFFD8CDBEFFCABEAEFF0000
      00000000000000000000000000000000000000000000C2A06EFFC2A06EFFC2A0
      6EFFC2A06EFFC2A06EFFC2A06EFFC2A06EFFC2A06EFFC2A06EFFC2A06EFFC2A0
      6EFF00000000CAA97BFFCAA97BFFFBF7F0FFFBF7F0FFFBF7F0FFFBF7F0FFFBF7
      F0FFFBF7F0FFFBF7F0FFFBF7F0FFFBF7F0FFFBF7F0FFFBF7F0FFFBF7F0FFFBF7
      F0FFFBF7F0FFCAA97BFFCAA97BFF00000000000000000000000042CBFCFF42CB
      FCFF42CBFCFF2EB9E5FF75DBFFFF75DBFFFF75DBFFFF75DBFFFF75DBFFFF75DB
      FFFF75DBFFFF75DBFFFF75DBFFFF75DBFFFF75DBFFFF75DBFFFF75DBFFFF75DB
      FFFF75DBFFFF75DBFFFF75DBFFFF75DBFFFF75DBFFFF75DBFFFF75DBFFFF75DB
      FFFF75DBFFFF0000000000000000000000000000000000000000000000000000
      000019BA70FF41CD88FF66DE9EFF7AE7A8FF75E3A1FF59D48DFF4DCF87FF3FC9
      7EFF2FC176FF1FBA6FFF11B468FF05B063FF00AE61FF00AF61FF00B465FF00BB
      6CFF06C274FF25CF85FF56DD9AFF79E7A8FF71E09FFF58D48DFF58D48DFF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000C0B4A2FFCDC1B1FFDBD1C2FFE4DBCEFFE9E1D4FFE9E0D4FFE3DACCFFDAD0
      C0FFD2C8B7FFCDC1B1FFC8BCABFFC3B7A6FFC1B5A3FFC0B4A2FFC4B8A7FFCEC2
      B2FFDCD2C3FFE9E0D4FFF1EAE0FFEFE7DCFFE4DBCEFFD8CDBEFFCABEAEFF0000
      00000000000000000000000000000000000000000000C3A170FFC3A170FFC3A1
      70FFC3A170FFC3A170FFC3A170FFC3A170FFC3A170FFC3A170FFC3A170FFC3A1
      70FF00000000CBAB7CFFCBAB7CFFFCF9F2FFFCF9F2FFFCF9F2FFFCF9F2FFFCF9
      F2FFFCF9F2FFFCF9F2FFFCF9F2FFFCF9F2FFFCF9F2FFFCF9F2FFFCF9F2FFFCF9
      F2FFFCF9F2FFCBAB7CFFCBAB7CFF0000000000000000000000004ACDFDFF4ACD
      FDFF4ACDFDFF33BBE5FF7DDDFFFF7DDDFFFF7DDDFFFF7DDDFFFF7DDDFFFF7DDD
      FFFF7DDDFFFF7DDDFFFF7DDDFFFF7DDDFFFF7DDDFFFF7DDDFFFF7DDDFFFF7DDD
      FFFF7DDDFFFF7DDDFFFF7DDDFFFF7DDDFFFF7DDDFFFF7DDDFFFF7DDDFFFF7DDD
      FFFF7DDDFFFF0000000000000000000000000000000000000000000000000000
      000019BA70FF41CD88FF66DE9EFF7AE7A8FF75E3A1FF59D48DFF4DCF87FF3FC9
      7EFF2FC176FF1FBA6FFF11B468FF05B063FF00AE61FF00AF61FF00B465FF00BB
      6CFF06C274FF25CF85FF56DD9AFF79E7A8FF71E09FFF58D48DFF58D48DFF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000C0B4A2FFCDC1B1FFDBD1C2FFE4DBCEFFE9E1D4FFE9E0D4FFE3DACCFFDAD0
      C0FFD2C8B7FFCDC1B1FFC8BCABFFC3B7A6FFC1B5A3FFC0B4A2FFC4B8A7FFCEC2
      B2FFDCD2C3FFE9E0D4FFF1EAE0FFEFE7DCFFE4DBCEFFD8CDBEFFCABEAEFF0000
      00000000000000000000000000000000000000000000C4A372FFF9F4EAFFF9F4
      EAFFF9F4EAFFF9F4EAFFF9F4EAFFF9F4EAFFF9F4EAFFF9F4EAFFF9F4EAFFC4A3
      72FF00000000CCAB7DFFCCAB7DFFCCAB7DFFCCAB7DFFCCAB7DFFCCAB7DFFCCAB
      7DFFCCAB7DFFCCAB7DFFCCAB7DFFCCAB7DFFCCAB7DFFCCAB7DFFCCAB7DFFCCAB
      7DFFCCAB7DFFCCAB7DFFCCAB7DFF00000000000000000000000052D0FFFF52D0
      FFFF52D0FFFF39BDE7FF86DFFFFF86DFFFFF86DFFFFF86DFFFFF86DFFFFF86DF
      FFFF86DFFFFF86DFFFFF86DFFFFF86DFFFFF86DFFFFF86DFFFFF86DFFFFF86DF
      FFFF86DFFFFF86DFFFFF86DFFFFF86DFFFFF86DFFFFF86DFFFFF86DFFFFF86DF
      FFFF86DFFFFF0000000000000000000000000000000000000000000000000000
      000019BA70FF41CD88FF66DE9EFF7AE7A8FF75E3A1FF59D48DFF4DCF87FF3FC9
      7EFF2FC176FF1FBA6FFF11B468FF05B063FF00AE61FF00AF61FF00B465FF00BB
      6CFF06C274FF25CF85FF56DD9AFF79E7A8FF71E09FFF58D48DFF58D48DFF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000C0B4A2FFCDC1B1FFDBD1C2FFE4DBCEFFE9E1D4FFE9E0D4FFE3DACCFFDAD0
      C0FFD2C8B7FFCDC1B1FFC8BCABFFC3B7A6FFC1B5A3FFC0B4A2FFC4B8A7FFCEC2
      B2FFDCD2C3FFE9E0D4FFF1EAE0FFEFE7DCFFE4DBCEFFD8CDBEFFCABEAEFF0000
      00000000000000000000000000000000000000000000C5A474FFF9F5EBFFF9F5
      EBFFF9F5EBFFF9F5EBFFF9F5EBFFF9F5EBFFF9F5EBFFF9F5EBFFF9F5EBFFC5A4
      74FF00000000CCAB7DFFCCAB7DFFCCAB7DFFCCAB7DFFCCAB7DFFCCAB7DFFCCAB
      7DFFCCAB7DFFCCAB7DFFCCAB7DFFCCAB7DFFCCAB7DFFCCAB7DFFCCAB7DFFCCAB
      7DFFCCAB7DFFCCAB7DFFCCAB7DFF00000000000000000000000058D2FFFF58D2
      FFFF58D2FFFF3DBEE7FF78D8F9FF8DE0FFFF8DE0FFFF8DE0FFFF8DE0FFFF8DE0
      FFFF8DE0FFFF8DE0FFFF8DE0FFFF8DE0FFFF8DE0FFFF8DE0FFFF8DE0FFFF8DE0
      FFFF8DE0FFFF8DE0FFFF8DE0FFFF8DE0FFFF8DE0FFFF8DE0FFFF8DE0FFFF8DE0
      FFFF6AA8C0C00000000000000000000000000000000000000000000000000000
      000019BA70FF41CD88FF66DE9EFF7AE7A8FF75E3A1FF59D48DFF4DCF87FF3FC9
      7EFF2FC176FF1FBA6FFF11B468FF05B063FF00AE61FF00AF61FF00B465FF00BB
      6CFF06C274FF25CF85FF56DD9AFF79E7A8FF71E09FFF58D48DFF58D48DFF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000C0B4A2FFCDC1B1FFDBD1C2FFE4DBCEFFE9E1D4FFE9E0D4FFE3DACCFFDAD0
      C0FFD2C8B7FFCDC1B1FFC8BCABFFC3B7A6FFC1B5A3FFC0B4A2FFC4B8A7FFCEC2
      B2FFDCD2C3FFE9E0D4FFF1EAE0FFEFE7DCFFE4DBCEFFD8CDBEFFCABEAEFF0000
      00000000000000000000000000000000000000000000C7A575FFC7A575FFC7A5
      75FFC7A575FFC7A575FFC7A575FFC7A575FFC7A575FFC7A575FFC7A575FFC7A5
      75FF000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000005ED4FFFF5ED4
      FFFF5ED4FFFF48C5EDFF41BFE7FF7ED9F9FF93E2FFFF93E2FFFF93E2FFFF93E2
      FFFF93E2FFFF93E2FFFF93E2FFFF93E2FFFF93E2FFFF93E2FFFF93E2FFFF93E2
      FFFF93E2FFFF93E2FFFF93E2FFFF93E2FFFF93E2FFFF93E2FFFF93E2FFFF6FB3
      C9CE000000000000000000000000000000000000000000000000000000000000
      000019BA70FF41CD88FF66DE9EFF7AE7A8FF75E3A1FF59D48DFF4DCF87FF3FC9
      7EFF2FC176FF1FBA6FFF11B468FF05B063FF00AE61FF00AF61FF00B465FF00BB
      6CFF06C274FF25CF85FF56DD9AFF79E7A8FF71E09FFF58D48DFF58D48DFF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000C0B4A2FFCDC1B1FFDBD1C2FFE4DBCEFFE9E1D4FFE9E0D4FFE3DACCFFDAD0
      C0FFD2C8B7FFCDC1B1FFC8BCABFFC3B7A6FFC1B5A3FFC0B4A2FFC4B8A7FFCEC2
      B2FFDCD2C3FFE9E0D4FFF1EAE0FFEFE7DCFFE4DBCEFFD8CDBEFFCABEAEFF0000
      00000000000000000000000000000000000000000000C8A777FFFAF6EEFFFAF6
      EEFFFAF6EEFFFAF6EEFFFAF6EEFFFAF6EEFFFAF6EEFFFAF6EEFFFAF6EEFFC8A7
      77FF000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000064D6FFFF64D6
      FFFF64D6FFFF64D6FFFF4DC6EDFF46C1E7FF46C1E7FF46C1E7FF46C1E7FF46C1
      E7FF46C1E7FF46C1E7FF46C1E7FF46C1E7FF46C1E7FF46C1E7FF46C1E7FF46C1
      E7FF46C1E7FF46C1E7FF46C1E7FF46C1E7FF46C1E7FF46C1E7FF0021283A0000
      0000000000000000000000000000000000000000000000000000000000000000
      000019BA70FF41CD88FF66DE9EFF7AE7A8FF75E3A1FF59D48DFF4DCF87FF3FC9
      7EFF2FC176FF1FBA6FFF11B468FF05B063FF00AE61FF00AF61FF00B465FF00BB
      6CFF06C274FF25CF85FF56DD9AFF79E7A8FF71E09FFF58D48DFF58D48DFF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000C0B4A2FFCDC1B1FFDBD1C2FFE4DBCEFFE9E1D4FFE9E0D4FFE3DACCFFDAD0
      C0FFD2C8B7FFCDC1B1FFC8BCABFFC3B7A6FFC1B5A3FFC0B4A2FFC4B8A7FFCEC2
      B2FFDCD2C3FFE9E0D4FFF1EAE0FFEFE7DCFFE4DBCEFFD8CDBEFFCABEAEFF0000
      00000000000000000000000000000000000000000000C9A878FFFBF7EFFFFBF7
      EFFFFBF7EFFFFBF7EFFFFBF7EFFFFBF7EFFFFBF7EFFFFBF7EFFFFBF7EFFFC9A8
      78FF000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000006AD8FFFF6AD8
      FFFF6AD8FFFF6AD8FFFF6AD8FFFF6AD8FFFF6AD8FFFF6AD8FFFF6AD8FFFF6AD8
      FFFF6AD8FFFF6AD8FFFF6AD8FFFF6AD8FFFF6AD8FFFF6AD8FFFF6AD8FFFF6AD8
      FFFF6AD8FFFF6AD8FFFF6AD8FFFF6AD8FFFF6AD8FFFF6AD8FFFF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000019BA70FF41CD88FF66DE9EFF7AE7A8FF75E3A1FF59D48DFF4DCF87FF3FC9
      7EFF2FC176FF1FBA6FFF11B468FF05B063FF00AE61FF00AF61FF00B465FF00BB
      6CFF06C274FF25CF85FF56DD9AFF79E7A8FF71E09FFF58D48DFF58D48DFF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000C0B4A2FFCDC1B1FFDBD1C2FFE4DBCEFFE9E1D4FFE9E0D4FFE3DACCFFDAD0
      C0FFD2C8B7FFCDC1B1FFC8BCABFFC3B7A6FFC1B5A3FFC0B4A2FFC4B8A7FFCEC2
      B2FFDCD2C3FFE9E0D4FFF1EAE0FFEFE7DCFFE4DBCEFFD8CDBEFFCABEAEFF0000
      00000000000000000000000000000000000000000000CAA97AFFCAA97AFFCAA9
      7AFFCAA97AFFCAA97AFFCAA97AFFCAA97AFFCAA97AFFCAA97AFFCAA97AFFCAA9
      7AFF000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000070D9FFFF70D9
      FFFF70D9FFFF70D9FFFF70D9FFFF70D9FFFF70D9FFFF70D9FFFF70D9FFFF70D9
      FFFF70D9FFFF70D9FFFF70D9FFFF70D9FFFF70D9FFFF70D9FFFF70D9FFFF70D9
      FFFF70D9FFFF70D9FFFF70D9FFFF70D9FFFF70D9FFFF54A2C0C0000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000019BA70FF41CD88FF66DE9EFF7AE7A8FF75E3A1FF59D48DFF4DCF87FF3FC9
      7EFF2FC176FF1FBA6FFF11B468FF05B063FF00AE61FF00AF61FF00AB60F3008A
      50BD03663D870F5235662B6F4E81529D72AE70DD9DFC58D48DFF58D48DFF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000C0B4A2FFCDC1B1FFDBD1C2FFE4DBCEFFE9E1D4FFE9E0D4FFE3DACCFFDAD0
      C0FFD2C8B7FFCDC1B1FFC8BCABFFC3B7A6FFC1B5A3FFC0B4A2FFBAAF9FF3988F
      84BD746F67875D59546679767181A39D96AEE1D8CBFCD8CDBEFFCABEAEFF0000
      00000000000000000000000000000000000000000000CBAA7BFFFCF8F1FFFCF8
      F1FFFCF8F1FFFCF8F1FFFCF8F1FFFCF8F1FFFCF8F1FFFCF8F1FFFCF8F1FFCBAA
      7BFF000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000076DBFFFF76DB
      FFFF76DBFFFF76DBFFFF76DBFFFF76DBFFFF76DBFFFF76DBFFFF76DBFFFF76DB
      FFFF76DBFFFF76DBFFFF76DBFFFF76DBFFFF76DBFFFF76DBFFFF76DBFFFF76DB
      FFFF76DBFFFF76DBFFFF76DBFFFF76DBFFFF5AA5C0C000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000019BA70FF41CD88FF66DE9EFF7AE7A8FF75E3A1FF59D48DFF4DCF87FF3FC9
      7EFF2FC176FF1FBA6FFF11B468FF05B063FF00AE61FF00693A99001009180000
      000000000000000000000000000000000000101F16243D9362B158D48DFF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000C0B4A2FFCDC1B1FFDBD1C2FFE4DBCEFFE9E1D4FFE9E0D4FFE3DACCFFDAD0
      C0FFD2C8B7FFCDC1B1FFC8BCABFFC3B7A6FFC1B5A3FF736C619912110F180000
      000000000000000000000000000000000000201E1D24968E84B1CABEAEFF0000
      00000000000000000000000000000000000000000000CBAB7CFFFCF9F2FFFCF9
      F2FFFCF9F2FFFCF9F2FFFCF9F2FFFCF9F2FFFCF9F2FFFCF9F2FFFCF9F2FFCBAB
      7CFF000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000007CDCFFFF7CDC
      FFFF7CDCFFFF7CDCFFFF7CDCFFFF7CDCFFFF7CDCFFFF7CDCFFFF7CDCFFFF7CDC
      FFFF5496AEAE0000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000019BA70FF41CD88FF66DE9EFF7AE7A8FF75E3A1FF59D48DFF4DCF87FF3FC9
      7EFF2FC176FF1FBA6FFF11B468FF05A85EF300371F5100000000000000000000
      000000000000000000000000000000000000000000000000000031754E8D0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000C0B4A2FFCDC1B1FFDBD1C2FFE4DBCEFFE9E1D4FFE9E0D4FFE3DACCFFDAD0
      C0FFD2C8B7FFCDC1B1FFC8BCABFFBAAE9EF33D39335100000000000000000000
      00000000000000000000000000000000000000000000000000006F69608D0000
      00000000000000000000000000000000000000000000CCAB7DFFCCAB7DFFCCAB
      7DFFCCAB7DFFCCAB7DFFCCAB7DFFCCAB7DFFCCAB7DFFCCAB7DFFCCAB7DFFCCAB
      7DFF000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000083DEFFFF83DE
      FFFF83DEFFFF83DEFFFF83DEFFFF83DEFFFF83DEFFFF83DEFFFF83DEFFFF83DE
      FFFF83DEFFFF0000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00004D7B5EA650CB8CFF66DE9EFF7AE7A8FF75E3A1FF59D48DFF4DCF87FF3FC9
      7EFF2FC176FF1FBA6FFF0F9858D8001A0F270000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000080796DA6CCC0B0FFDBD1C2FFE4DBCEFFE9E1D4FFE9E0D4FFE3DACCFFDAD0
      C0FFD2C8B7FFCDC1B1FFA99F91D81D1C19270000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000CCAB7DFFC9A97CFCCCAB
      7DFFCCAB7DFFCCAB7DFFCCAB7DFFCCAB7DFFCCAB7DFFCCAB7DFFCCAB7DFFCCAB
      7DFF000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000088DFFFFF88DF
      FFFF88DFFFFF88DFFFFF88DFFFFF88DFFFFF88DFFFFF88DFFFFF88DFFFFF88DF
      FFFF88DFFFFF0000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000309060C27563D635FB382C675E3A1FF59D48DFF4DCF87FF3FC9
      7EFF279F61D20E53317200060309000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000909080C55514B63B1AAA0C6E9E1D4FFE9E0D4FFE3DACCFFDAD0
      C0FFADA496D25B564F7207060609000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000007A664B99CCAB7DFFCCAB
      7DFFCCAB7DFFCCAB7DFFCCAB7DFFCCAB7DFFCCAB7DFFCCAB7DFFCCAB7DFF7A66
      4B99000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000006BA8C0C08EE1
      FFFF8EE1FFFF8EE1FFFF8EE1FFFF8EE1FFFF8EE1FFFF8EE1FFFF8EE1FFFF8EE1
      FFFF6BA8C0C00000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000D2015270F291B330000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000232220272D2B28330000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000006EAA
      C0C092E2FFFF92E2FFFF92E2FFFF92E2FFFF92E2FFFF92E2FFFF92E2FFFF6EAA
      C0C0000000000000000000000000000000000000000000000000000000000000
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
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000001D150B2D6A5432997B6646A2443B
      2D54000000000000000000000000000000000000000000000000000000000000
      0000005F387F01BF70FF00BE6FFF00BD6FFF00BC6EFF00BB6DFF00BA6CFF00B9
      6BFF00B86AFF00B769FF00B668FF00B567FF00B467FF00B366FF00B365FF00B2
      65FF00B164FF00B163FF00B063FF00AF62FF00AF62FF00AF62FF00AF62FF0057
      307F000000000000000000000000000000000000000000000000000000000000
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
      00000000000000000000000000003B2B175AB08A53FCC1A06FFFD0B389FFDCC2
      9EFF887B679900000000000000000000000000000000000000000000000003C1
      73FF02C072FF01BF71FF01BF70FF00BE6FFF00BD6FFF00BC6EFF00BB6DFF00BA
      6CFF00B96BFF00B86AFF00B769FF00B668FF00B567FF00B467FF00B366FF00B3
      65FF00B265FF00B164FF00B163FF00B063FF00AF62FF00AF62FF00AF62FF00AF
      62FF00AF62FF0000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000D2CBC2FFDBD4CAFFDBD4CAFFDBD4
      CAFFDBD4CAFFDBD4CAFFDBD4CAFFDBD4CAFFDBD4CAFFDBD4CAFFC3BDB4FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000004134215CBB9867FFC4A376FFD0B289FFD9BE9AFFE1C8
      A7FFE7D1B1FFEDD7BAFFF0DCBFFFF1DDC1FFF0DBBEFFECD7B9FFE7D1B1FFE2C9
      A8FFDBC09CFFD3B790FFC8A87DFFBE9C6BFF4134215C00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000003B2B175AB08A53FCC1A06FFFD0B389FFDCC29EFFE4CD
      ACFFE7D0B0FF5B5142690000000000000000000000000000000002613A7F05C2
      74FF03C173FF02C072FF01BF71FF01BF70FF00BE6FFF00BD6FFF00BC6EFF00BB
      6DFF00BA6CFF00B96BFF00B86AFF00B769FF00B668FF00B567FF00B467FF00B3
      66FF00B365FF00B265FF00B164FF00B163FF00B063FF00AF62FF00AF62FF00AF
      62FF00AF62FF0057307F00000000000000000000000000000000000000000000
      000000000000000000000000000000000000DCD5CBFFE9E1D7FFE9E1D7FFE7DF
      D5FFE5DDD4FFE2DAD0FFDFD7CEFFDBD4CAFFD8D0C7FFDAD2C9FFD5CFC6FFCAC4
      BBFF000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000B99461FFC6A676FFD0B288FFDCC29DFFE6D0B0FFEEDB
      BFFFF5E4CBFFFBEBD5FFFEF0DBFFFFF1DDFFFEEFDAFFFAEBD4FFF5E4CBFFEFDC
      C0FFE8D2B3FFE0C8A5FFD4B890FFC9AA7BFFB89461FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000003B2B175AB08A53FCC1A06FFFD0B389FFDCC29EFFE4CDACFFE7D0
      B0FFDEC5A1FF978060BD0000000000000000000000000000000007C476FF06C3
      75FF05C274FF03C173FF02C072FF01BF71FF01BF70FF00BE6FFF00BD6FFF00BC
      6EFF00BB6DFF00BA6CFF00B96BFF00B86AFF00B769FF00B668FF00B567FF00B4
      67FF00B366FF00B365FF00B265FF00B164FF00B163FF00B063FF00AF62FF00AF
      62FF00AF62FF00AF62FF00000000000000000000000000000000000000000000
      000000000000000000000000000000000000DCD7CDFFE9E3D9FFE9E3D9FFE9E3
      D9FFE8E2D8FFE5DFD6FFE3DDD3FFDFD9D0FFDBD6CCFFD8D2C9FFE6E0D7FFDCD6
      CDFFD1CBC2FF0000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000C09D6AFFC6A676FFD0B288FFDCC29DFFE6D0B0FFEEDB
      BFFFF5E4CBFFFBEBD5FFFEF0DBFFFFF1DDFFFEEFDAFFFAEBD4FFF5E4CBFFEFDC
      C0FFE8D2B3FFE0C8A5FFD4B890FFC9AA7BFFBF9D6AFF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00003B2B175AB08A53FCC1A06FFFD0B389FFDCC29EFFE4CDACFFE7D0B0FFDEC5
      A1FFCCAD82FF8F7249C60000000000000000000000000000000009C477FF07C4
      76FF06C375FF05C274FF03C173FF02C072FF01BF71FF01BF70FF00BE6FFF00BD
      6FFF00BC6EFF00BB6DFF00BA6CFF00B96BFF00B86AFF00B769FF00B668FF00B5
      67FF00B467FF00B366FF00B365FF00B265FF00B164FF00B163FF00B063FF00AF
      62FF00AF62FF00AF62FF00000000000000000000000000000000000000000000
      000000000000000000000000000000000000DED7CFFFEBE4DBFFEBE4DBFFEBE4
      DBFFEBE4DBFFEAE3DAFFE7E0D8FFE5DED5FFE1DAD2FFDDD7CEFFF6F1E9FFEBE5
      DCFFE3DDD4FFD9D3CAFF00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000B08040FC09D6AFFC6A676FFD0B288FFDCC29DFFE6D0B0FFEEDB
      BFFFF5E4CBFFFBEBD5FFFEF0DBFFFFF1DDFFFEEFDAFFFAEBD4FFF5E4CBFFEFDC
      C0FFE8D2B3FFE0C8A5FFD4B890FFC9AA7BFFBF9D6AFF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000001D15
      0A2D21180C3321180C3306030209000000000000000000000000000000003B2B
      175AB08A53FCC1A06FFFD0B389FFDCC29EFFE4CDACFFE7D0B0FFDEC5A1FFCCAD
      82FFB8935EFF43331B66000000000000000000000000000000000BC577FF09C4
      77FF07C476FF06C375FF05C274FF03C173FF02C072FF01BF71FF97ECC9FFD7FF
      EFFFD7FFEFFF96EBC8FF00BB6DFF00BA6CFF00B96BFF00B86AFF96E9C7FFD7FF
      EFFFD7FFEFFF96E8C6FF00B366FF00B365FF00B265FF00B164FF00B163FF00B0
      63FF00AF62FF00AF62FF00000000000000000000000000000000000000000000
      000000000000000000000000000000000000DFD9D1FFECE6DDFFECE6DDFFECE6
      DDFFECE6DDFFECE6DDFFEBE5DCFFE9E3DAFFE6E1D8FFE2DCD3FFFFFAF4FFFBF6
      EEFFF3EDE5FFE9E3DAFFD9D3CBFF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000B09050FC09D6AFFC6A676FFD0B288FFDCC29DFFE6D0B0FFEEDB
      BFFFF5E4CBFFFBEBD5FFFEF0DBFFFFF1DDFFFEEFDAFFFAEBD4FFF5E4CBFFEFDC
      C0FFE8D2B3FFE0C8A5FFD4B890FFC9AA7BFFBF9D6AFF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000A06030F4D381D757E5D31C0A77C41FFA77C
      41FFA77C41FFA77C41FFA77C41FF8C6937D856402284181209243D2D175DB08A
      53FCC1A06FFFD0B389FFDCC29EFFE4CDACFFE7D0B0FFDEC5A1FFCCAD82FFB893
      5EFF634B279600000000000000000000000000000000000000000EC678FF0BC5
      77FF09C477FF07C476FF06C375FF05C274FF03C173FF02C072FFD9FFEFFFD9FF
      EFFFD9FFEFFFD9FFEFFF00BC6EFF00BB6DFF00BA6CFF00B96BFFD9FFEFFFD9FF
      EFFFD9FFEFFFD9FFEFFF00B467FF00B366FF00B365FF00B265FF00B164FF00B1
      63FF00B063FF00AF62FF00000000000000000000000000000000000000000000
      000000000000000000000000000000000000E0DAD3FFEDE7DFFFEDE7DFFFEDE7
      DFFFEDE7DFFFEDE7DFFFEDE7DFFFECE6DEFFEAE4DCFFE7E2DAFFE4DED6FFE0DA
      D3FFDCD7CFFFD8D2CBFFE0DAD3FF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000B09050FC09D6AFFC6A676FFD0B288FFDCC29DFFE6D0B0FFEEDB
      BFFFF5E4CBFFFBEBD5FFFEF0DBFFFFF1DDFFFEEFDAFFFAEBD4FFF5E4CBFFEFDC
      C0FFE8D2B3FFE0C8A5FFD4B890FFC9AA7BFFBF9D6AFF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000020200034C391E729D7740EDA98045FFA98045FFA98045FFA980
      45FFB18C56FFA98045FFA98045FFA98045FFA98045FFA87F45FDAC844BFEBF9E
      6CFFD0B389FFDCC29EFFE4CDACFFE7D0B0FFDEC5A1FFCCAD82FFB8935EFF634B
      279600000000000000000000000000000000000000000000000010C779FF0EC6
      78FF0BC577FF09C477FF07C476FF06C375FF05C274FF03C173FFDBFFF0FFDBFF
      F0FFDBFFF0FFDBFFF0FF00BD6FFF00BC6EFF00BB6DFF00BA6CFFDBFFF0FFDBFF
      F0FFDBFFF0FFDBFFF0FF00B567FF00B467FF00B366FF00B365FF00B265FF00B1
      64FF00B163FF00B063FF0000000000000000000000000000000069533499AF8B
      58FFAF8B58FFAF8B58FFAF8B58FFAF8B58FFE1DCD5FFEEE9E1FFEEE9E1FFEEE9
      E1FFEEE9E1FFEEE9E1FFEEE9E1FFEEE9E1FFEEE9E1FFEBE6DEFFE7E3DBFFE5E0
      D8FFE1DCD5FFDDD9D1FFCDC8C2FFAF8B58FFAF8B58FFAF8B58FFAF8B58FFAF8B
      58FF695334990000000000000000000000000000000000000000000000000000
      0000000000000B09050FC09D6AFFC6A676FFD0B288FFDCC29DFFE6D0B0FFEEDB
      BFFFF5E4CBFFFBEBD5FFFEF0DBFFFFF1DDFFFEEFDAFFFAEBD4FFF5E4CBFFEFDC
      C0FFE8D2B3FFE0C8A5FFD4B890FFC9AA7BFFBF9D6AFF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000806030C7A5F34B7AC8449FFAC8449FFB79460FFD2BB96FFE8DBC3FFF1E8
      D5FFF3EBDBFFF3EBDBFFEEE5D2FFD9C6A5FFBC9B69FFAC8449FFAC8449FFB18B
      52FFD5B992FFE4CDACFFE7D0B0FFDEC5A1FFCCAD82FFB8935EFF634B27960000
      000000000000000000000000000000000000000000000000000013C77AFF10C7
      79FF0EC678FF0BC577FF09C477FF07C476FF06C375FF05C274FFDDFFF1FFDDFF
      F1FFDDFFF1FFDDFFF1FF00BE6FFF00BD6FFF00BC6EFF00BB6DFFDDFFF1FFDDFF
      F1FFDDFFF1FFDDFFF1FF00B668FF00B567FF00B467FF00B366FF00B365FF00B2
      65FF00B164FF00B163FF00000000000000000000000000000000AF8B58FFAF8B
      58FFAF8B58FFAF8B58FFAF8B58FFAF8B58FFE3DED7FFF0EBE3FFF0EBE3FFF0EB
      E3FFF0EBE3FFF0EBE3FFF0EBE3FFF0EBE3FFF0EBE3FFF0EBE3FFEDE8E0FFEAE5
      DEFFE8E3DBFFE4DFD7FFD3CEC8FFAF8B58FFAF8B58FFAF8B58FFAF8B58FFAF8B
      58FFAF8B58FF0000000000000000000000000000000000000000000000000000
      0000000000000B09050FC09D6AFFC6A676FFD0B288FFDCC29DFFE6D0B0FFEEDB
      BFFFF5E4CBFFFBEBD5FFFEF0DBFFFFF1DDFFFEEFDAFFFAEBD4FFF5E4CBFFEFDC
      C0FFE8D2B3FFE0C8A5FFD4B890FFC9AA7BFFBF9D6AFF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000605
      02098A6B3EC9AF884FFFB18B54FFD6C19FFFEFE7D2FFF3ECDDFFF8F3E9FFFCFA
      F5FFFEFDFCFFFFFFFFFFFEFDFCFFFCFAF5FFF8F3E9FFE5D7C0FFB7945FFFAF88
      4FFFB38E57FFDFC6A2FFDEC5A1FFCCAD82FFB8935EFF634B2796000000000000
      000000000000000000000000000000000000000000000000000016C87BFF13C7
      7AFF10C779FF0EC678FF0BC577FF09C477FF07C476FF06C375FFE0FFF2FFE0FF
      F2FFE0FFF2FFE0FFF2FF01BF70FF00BE6FFF00BD6FFF00BC6EFFE0FFF2FFE0FF
      F2FFE0FFF2FFE0FFF2FF00B769FF00B668FF00B567FF00B467FF00B366FF00B3
      65FF00B265FF00B164FF00000000000000000000000000000000AF8B58FFAF8B
      58FFAF8B58FFAF8B58FFAF8B58FFAF8B58FFE4DFD8FFF1ECE5FFF1ECE5FFF1EC
      E5FFF1ECE5FFF1ECE5FFF1ECE5FFF1ECE5FFF1ECE5FFF1ECE5FFF1ECE5FFEEE9
      E2FFEBE6E0FFE8E4DDFFD8D4CDFFAF8B58FFAF8B58FFAF8B58FFAF8B58FFAF8B
      58FFAF8B58FF0000000000000000000000000000000000000000000000000000
      00000000000015100A1DC09D6AFFC6A676FFD0B288FFDCC29DFFE6D0B0FFEEDB
      BFFFF5E4CBFFFBEBD5FFFEF0DBFFFFF1DDFFFEEFDAFFFAEBD4FFF5E4CBFFEFDC
      C0FFE8D2B3FFE0C8A5FFD4B890FFC9AA7BFFBF9D6AFF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000007159
      35A2B38C54FFB8945FFFE4D5BAFFF2EAD8FFF5EEE0FFF7F2E7FFF9F6EEFFFCF9
      F5FFFDFCFAFFFEFDFCFFFDFCFAFFFCF9F5FFF9F6EEFFF7F2E7FFEFE6D5FFC1A2
      73FFB38C54FFBA9561FFCBAB80FFB8935EFF634B279600000000000000000000
      000000000000000000000000000000000000000000000000000019C97CFF16C8
      7BFF13C77AFF10C779FF0EC678FF0BC577FF09C477FF07C476FFE2FFF3FFE2FF
      F3FFE2FFF3FFE2FFF3FF01BF71FF01BF70FF00BE6FFF00BD6FFFE2FFF3FFE2FF
      F3FFE2FFF3FFE2FFF3FF00B86AFF00B769FF00B668FF00B567FF00B467FF00B3
      66FF00B365FF00B265FF00000000000000000000000000000000AF8B58FFAF8B
      58FFAF8B58FFAF8B58FFAF8B58FFAF8B58FFE6E1DBFFF3EEE8FFF3EEE8FFF3EE
      E8FFF3EEE8FFF3EEE8FFF3EEE8FFF3EEE8FFF3EEE8FFF3EEE8FFF3EEE8FFF3EE
      E8FFF0EBE5FFEEE9E3FFDED9D3FFAF8B58FFAF8B58FFAF8B58FFAF8B58FFAF8B
      58FFAF8B58FF0000000000000000000000000000000000000000000000000000
      00000000000015100A1DC09D6AFFC6A676FFD0B288FFDCC29DFFE6D0B0FFEEDB
      BFFFF5E4CBFFFBEBD5FFFEF0DBFFFFF1DDFFFEEFDAFFFAEBD4FFF5E4CBFFEFDC
      C0FFE8D2B3FFE0C8A5FFD4B890FFC9AA7BFFBF9D6AFF00000000000000000000
      000000000000000000000000000000000000000000000000000033291948B691
      5AFFB7935DFFE2D3B8FFF1E9D7FFF2EBDAFFF4EEDFFFF6F1E5FFF8F5ECFFFAF8
      F1FFFCFAF5FFFCFAF6FFFCFAF5FFFAF8F1FFF8F5ECFFF6F1E5FFF4EEDFFFECE2
      CEFFBC9966FFB6915AFFB7925CFF634B27960000000000000000000000000000
      00000000000000000000000000000000000000000000000000001CC97DFF19C9
      7CFF16C87BFF13C77AFF10C779FF0EC678FF0BC577FF09C477FFE5FFF4FFE5FF
      F4FFE5FFF4FFE5FFF4FF02C072FF01BF71FF01BF70FF00BE6FFFE5FFF4FFE5FF
      F4FFE5FFF4FFE5FFF4FF00B96BFF00B86AFF00B769FF00B668FF00B567FF00B4
      67FF00B366FF00B365FF00000000000000000000000000000000AF8B58FFAF8B
      58FFAF8B58FFAF8B58FFAF8B58FFAF8B58FFAF8B58FFAF8B58FFAF8B58FFAF8B
      58FFAF8B58FFAF8B58FFAF8B58FFAF8B58FFAF8B58FFAF8B58FFAF8B58FFAF8B
      58FFAF8B58FFAF8B58FFAF8B58FFAF8B58FFAF8B58FFAF8B58FFAF8B58FFAF8B
      58FFAF8B58FF0000000000000000000000000000000000000000000000000000
      0000000000000B09050FC09D6AFFC6A676FFD0B288FFDCC29DFFE6D0B0FFEEDB
      BFFFF5E4CBFFFBEBD5FFFEF0DBFFFFF1DDFFFEEFDAFFFAEBD4FFF5E4CBFFEFDC
      C0FFE8D2B3FFE0C8A5FFD4B890FFC9AA7BFFBF9D6AFF00000000000000000000
      000000000000000000000000000000000000000000000000000096784DCFB994
      5FFFD4BC98FFF2EAD8FFF2EAD8FFF3EBDAFFF4EDDEFFF6F0E3FFF7F3E8FFF9F5
      ECFFFAF7EFFFFAF7F0FFFAF7EFFFF9F5ECFFF7F3E8FFF6F0E3FFF4EDDEFFF3EB
      DAFFDECCAFFFB9945FFFB6925DFB110E09180000000000000000000000000000
      000000000000000000000000000000000000000000000000000020CA7EFF1CC9
      7DFF19C97CFF16C87BFF13C77AFF10C779FF0EC678FF0BC577FFE8FFF5FFE8FF
      F5FFE8FFF5FFE8FFF5FF03C173FF02C072FF01BF71FF01BF70FFE8FFF5FFE8FF
      F5FFE8FFF5FFE8FFF5FF00BA6CFF00B96BFF00B86AFF00B769FF00B668FF00B5
      67FF00B467FF00B366FF00000000000000000000000000000000B89058FFB890
      58FFB89058FFB89058FFB89058FFB89058FFB89058FFB89058FFB89058FFB890
      58FFB89058FFB89058FFB89058FFB89058FFB89058FFB89058FFB89058FFB890
      58FFB89058FFB89058FFB89058FFB89058FFB89058FFB89058FFB89058FFB890
      58FFB89058FF0000000000000000000000000000000000000000000000000000
      0000000000000B09050FC09D6AFFC6A676FFD0B288FFDCC29DFFE6D0B0FFEEDB
      BFFFF5E4CBFFFBEBD5FFFEF0DBFFFFF1DDFFFEEFDAFFFAEBD4FFF5E4CBFFEFDC
      C0FFE8D2B3FFE0C8A5FFD4B890FFC9AA7BFFBF9D6AFF00000000000000000000
      000000000000000000000000000000000000000000002C24163CBB9762FFBE9C
      69FFEFE5D2FFF3EBDAFFF3EBDAFFF3EBDBFFF4EDDDFFF5EFE1FFF6F1E5FFF7F2
      E8FFF8F4EAFFF8F4EBFFF8F4EAFFF7F2E8FFF6F1E5FFF5EFE1FFF4EDDDFFF3EB
      DBFFF3EBDAFFC5A677FFBB9762FF55452C750000000000000000000000000000
      000000000000000000000000000000000000000000000000000023CB80FF20CA
      7EFF1CC97DFF19C97CFF16C87BFF13C77AFF10C779FF0EC678FFEAFFF7FFEAFF
      F7FFEAFFF7FFEAFFF7FF05C274FF03C173FF02C072FF01BF71FFEAFFF7FFEAFF
      F7FFEAFFF7FFEAFFF7FF00BB6DFF00BA6CFF00B96BFF00B86AFF00B769FF00B6
      68FF00B567FF00B467FF00000000000000000000000000000000BF9860FFBF98
      60FFBF9860FFBF9860FFBF9860FFBF9860FFBF9860FFBF9860FFBF9860FFBF98
      60FFBF9860FFBF9860FFBF9860FFBF9860FFBF9860FFBF9860FFBF9860FFBF98
      60FFBF9860FFBF9860FFBF9860FFBF9860FFBF9860FFBF9860FFBF9860FFBF98
      60FFBF9860FF0000000000000000000000000000000000000000000000000000
      0000000000000B09050FC09D6AFFC6A676FFD0B288FFDCC29DFFE6D0B0FFEEDB
      BFFFF5E4CBFFFBEBD5FFFEF0DBFFFFF1DDFFFEEFDAFFFAEBD4FFF5E4CBFFEFDC
      C0FFE8D2B3FFE0C8A5FFD4B890FFC9AA7BFFBF9D6AFF00000000000000000000
      0000000000000000000000000000000000000000000064513487BC9964FFD1B8
      92FFF4ECDDFFF4ECDDFFF4ECDDFFF4ECDDFFF4EDDEFFF5EEE0FFF6EFE3FFF7F1
      E5FFF7F1E6FFF7F2E7FFF7F1E6FFF7F0E5FFF6EFE3FFF5EEE0FFF4EDDEFFF4EC
      DDFFF4ECDDFFDCC9AAFFBC9964FF8F754CC30000000000000000000000000000
      000000000000000000000000000000000000000000000000000027CB81FF23CB
      80FF20CA7EFF1CC97DFF19C97CFF16C87BFF13C77AFF10C779FFEDFFF8FFEDFF
      F8FFEDFFF8FFEDFFF8FF06C375FF05C274FF03C173FF02C072FFEDFFF8FFEDFF
      F8FFEDFFF8FFEDFFF8FF00BC6EFF00BB6DFF00BA6CFF00B96BFF00B86AFF00B7
      69FF00B668FF00B567FF00000000000000000000000000000000C39E69FFC39E
      69FFC39E69FFC39E69FFC39E69FFC39E69FFC39E69FFC39E69FFC39E69FFC39E
      69FFC39E69FFC39E69FFC39E69FFC39E69FFC39E69FFC39E69FFC39E69FFC39E
      69FFC39E69FFC39E69FFC39E69FFC39E69FFF0E7D3FFF0E7D3FFF0E7D3FFC39E
      69FFC39E69FF0000000000000000000000000000000000000000000000000000
      0000000000000B09050FC09D6AFFC6A676FFD0B288FFDCC29DFFE6D0B0FFEEDB
      BFFFF5E4CBFFFBEBD5FFFEF0DBFFFFF1DDFFFEEFDAFFFAEBD4FFF5E4CBFFEFDC
      C0FFE8D2B3FFE0C8A5FFD4B890FFC9AA7BFFBF9D6AFF00000000000000000000
      00000000000000000000000000000000000000000000886F4BB7BE9B67FFE0CE
      B1FFF5EEDFFFF5EEDFFFF5EEDFFFF5EEDFFFF5EEDFFFF5EEE0FFF6EFE1FFF6F0
      E3FFF6F0E4FFF6F1E4FFF6F0E4FFF6F0E3FFF6EFE1FFF5EEE0FFF5EEDFFFF5EE
      DFFFF5EEDFFFEBDEC9FFBE9B67FFB99765F90202000300000000000000000000
      00000000000000000000000000000000000000000000000000002BCC82FF27CB
      81FF23CB80FF20CA7EFF1CC97DFF19C97CFF16C87BFF13C77AFFF0FFF9FFF0FF
      F9FFF0FFF9FFF0FFF9FF07C476FF06C375FF05C274FF03C173FFF0FFF9FFF0FF
      F9FFF0FFF9FFF0FFF9FF00BD6FFF00BC6EFF00BB6DFF00BA6CFF00B96BFF00B8
      6AFF00B769FF00B668FF00000000000000000000000000000000C8A674FFC8A6
      74FFC8A674FFC8A674FFC8A674FFC8A674FFC8A674FFC8A674FFC8A674FFC8A6
      74FFC8A674FFC8A674FFC8A674FFC8A674FFC8A674FFC8A674FFC8A674FFC8A6
      74FFC8A674FFC8A674FFC8A674FFC8A674FFF9F5EBFFF9F5EBFFF9F5EBFFC8A6
      74FFC8A674FF0000000000000000000000000000000000000000000000000000
      0000000000000B09050FC09D6AFFC6A676FFD0B288FFDCC29DFFE6D0B0FFEEDB
      BFFFF5E4CBFFFBEBD5FFFEF0DBFFFFF1DDFFFEEFDAFFFAEBD4FFF5E4CBFFEFDC
      C0FFE8D2B3FFE0C8A5FFD4B890FFC9AA7BFFBF9D6AFF00000000000000000000
      00000000000000000000000000000000000000000000A08359D5C09D6AFFE7D9
      C2FFF6EFE2FFF6EFE2FFF6EFE2FFF6EFE2FFF6EFE2FFF6EFE2FFF6EFE2FFF6EF
      E3FFF6EFE3FFF6EFE3FFF6EFE3FFF6EFE3FFF6EFE2FFF6EFE2FFF6EFE2FFF6EF
      E2FFF6EFE2FFF2E8D8FFC09D6AFFC09D6AFF120F091800000000000000000000
      00000000000000000000000000000000000000000000000000002ECD83FF2BCC
      82FF27CB81FF23CB80FF20CA7EFF1CC97DFF19C97CFF16C87BFFF3FFFAFFF3FF
      FAFFF3FFFAFFF3FFFAFF09C477FF07C476FF06C375FF05C274FFF3FFFAFFF3FF
      FAFFF3FFFAFFF3FFFAFF00BE6FFF00BD6FFF00BC6EFF00BB6DFF00BA6CFF00B9
      6BFF00B86AFF00B769FF00000000000000000000000000000000CEAE80FFCEAE
      80FFCEAE80FFCEAE80FFCEAE80FFCEAE80FFCEAE80FFCEAE80FFCEAE80FFCEAE
      80FFCEAE80FFCEAE80FFCEAE80FFCEAE80FFCEAE80FFCEAE80FFCEAE80FFCEAE
      80FFCEAE80FFCEAE80FFCEAE80FFCEAE80FFCEAE80FFCEAE80FFCEAE80FFCEAE
      80FFCEAE80FF0000000000000000000000000000000000000000000000000000
      0000000000000B09050FC09D6AFFC6A676FFD0B288FFDCC29DFFE6D0B0FFEEDB
      BFFFF5E4CBFFFBEBD5FFFEF0DBFFFFF1DDFFFEEFDAFFFAEBD4FFF5E4CBFFEFDC
      C0FFE8D2B3FFE0C8A5FFD4B890FFC9AA7BFFBF9D6AFF00000000000000000000
      00000000000000000000000000000000000000000000A5895DDBC19F6CFFEBDF
      C9FFF7F1E4FFF7F1E4FFF7F1E4FFF7F1E4FFF7F1E4FFF7F1E4FFF7F1E4FFF7F1
      E4FFF7F1E4FFF7F1E4FFF7F1E4FFF7F1E4FFF7F1E4FFF7F1E4FFF7F1E4FFF7F1
      E4FFF7F1E4FFF6F0E3FFC19F6CFFC19F6CFF17130D1E00000000000000000000
      000000000000000000000000000000000000000000000000000032CD84FF2ECD
      83FF2BCC82FF27CB81FF23CB80FF20CA7EFF1CC97DFF19C97CFFF5FFFBFFF5FF
      FBFFF5FFFBFFF5FFFBFF0BC577FF09C477FF07C476FF06C375FFF5FFFBFFF5FF
      FBFFF5FFFBFFF5FFFBFF01BF70FF00BE6FFF00BD6FFF00BC6EFF00BB6DFF00BA
      6CFF00B96BFF00B86AFF00000000000000000000000000000000D6B990FFD6B9
      90FFD6B990FFD6B990FFD6B990FFD6B990FFD6B990FFD6B990FFD6B990FFD6B9
      90FFD6B990FFD6B990FFD6B990FFD6B990FFD6B990FFD6B990FFD6B990FFD6B9
      90FFD6B990FFD6B990FFD6B990FFD6B990FFD6B990FFD6B990FFD6B990FFD6B9
      90FFD6B990FF0000000000000000000000000000000000000000000000000000
      0000000000000B09050FC09D6AFFC6A676FFD0B288FFDCC29DFFE6D0B0FFEEDB
      BFFFF5E4CBFFFBEBD5FFFEF0DBFFFFF1DDFFFEEFDAFFFAEBD4FFF5E4CBFFEFDC
      C0FFE8D2B3FFE0C8A5FFD4B890FFC9AA7BFFBF9D6AFF00000000000000000000
      000000000000000000000000000000000000000000009C815ACCC3A16FFFE7D8
      C1FFF8F2E7FFF8F2E7FFF8F2E7FFF8F2E7FFF8F2E7FFF8F2E7FFF8F2E7FFF8F2
      E7FFF8F2E7FFF8F2E7FFF8F2E7FFF8F2E7FFF8F2E7FFF8F2E7FFF8F2E7FFF8F2
      E7FFF8F2E7FFF3EADCFFC3A16FFFC3A16FFF0606030900000000000000000000
      000000000000000000000000000000000000000000000000000036CE85FF32CD
      84FF2ECD83FF2BCC82FF27CB81FF23CB80FF20CA7EFF1CC97DFFF8FFFCFFF8FF
      FCFFF8FFFCFFF8FFFCFF0EC678FF0BC577FF09C477FF07C476FFF8FFFCFFF8FF
      FCFFF8FFFCFFF8FFFCFF01BF71FF01BF70FF00BE6FFF00BD6FFF00BC6EFF00BB
      6DFF00BA6CFF00B96BFF00000000000000000000000000000000E0C9A7FFE0C9
      A7FFE0C9A7FFE0C9A7FFE0C9A7FFE0C9A7FFE1DBD4FFEEE8E0FFEEE8E0FFEEE8
      E0FFEEE8E0FFEEE8E0FFEEE8E0FFEEE8E0FFEEE8E0FFEEE8E0FFEEE8E0FFEEE8
      E0FFEEE8E0FFEEE8E0FFE1DBD4FFE0C9A7FFE0C9A7FFE0C9A7FFE0C9A7FFE0C9
      A7FFE0C9A7FF0000000000000000000000000000000000000000000000000000
      0000000000000B09050FC09D6AFFC6A676FFD0B288FFDCC29DFFE6D0B0FFEEDB
      BFFFF5E4CBFFFBEBD5FFFEF0DBFFFFF1DDFFFEEFDAFFFAEBD4FFF5E4CBFFEFDC
      C0FFE8D2B3FFE0C8A5FFD4B890FFC9AA7BFFBF9D6AFF00000000000000000000
      000000000000000000000000000000000000000000007D6747A2C4A271FFE0CD
      B0FFF8F3E8FFF8F3E8FFF8F3E9FFF9F5EBFFF9F5ECFFF9F5EBFFF8F4E9FFF8F3
      E8FFF8F3E8FFF8F3E8FFF8F3E8FFF8F3E8FFF8F3E8FFF8F3E8FFF8F3E8FFF8F3
      E8FFF8F3E8FFE9DBC5FFC4A271FFAF9165E40000000000000000000000000000
      00000000000000000000000000000000000000000000000000003ACF86FF36CE
      85FF32CD84FF2ECD83FF2BCC82FF27CB81FF23CB80FF20CA7EFFFAFFFDFFFAFF
      FDFFFAFFFDFFFAFFFDFF10C779FF0EC678FF0BC577FF09C477FFFAFFFDFFFAFF
      FDFFFAFFFDFFFAFFFDFF02C072FF01BF71FF01BF70FF00BE6FFF00BD6FFF00BC
      6EFF00BB6DFF00BA6CFF00000000000000000000000000000000E4CFB0FFE4CF
      B0FFE4CFB0FFE4CFB0FFE4CFB0FFE4CFB0FFE3DED7FFF0EBE3FFF0EBE3FFF0EB
      E3FFF0EBE3FFF0EBE3FFF0EBE3FFF0EBE3FFF0EBE3FFF0EBE3FFF0EBE3FFF0EB
      E3FFF0EBE3FFF0EBE3FFE3DED7FFE4CFB0FFE4CFB0FFE4CFB0FFE4CFB0FFE4CF
      B0FFE4CFB0FF0000000000000000000000000000000000000000000000000000
      00000000000000000000C09D6AFFC6A676FFD0B288FFDCC29DFFE6D0B0FFEEDB
      BFFFF5E4CBFFFBEBD5FFFEF0DBFFFFF1DDFFFEEFDAFFFAEBD4FFF5E4CBFFEFDC
      C0FFE8D2B3FFE0C8A5FFD4B890FFC9AA7BFFBF9D6AFF00000000000000000000
      0000000000000000000000000000000000000000000051442F69C5A473FFD0B5
      8DFFF9F4EAFFF9F4EAFFFAF6EEFFFCF9F3FFFCFAF5FFFCF9F3FFFAF7EFFFF9F4
      EBFFF9F4EAFFF9F4EAFFF9F4EAFFF9F4EAFFF9F4EAFFF9F4EAFFF9F4EAFFF9F4
      EAFFF9F4EAFFDAC5A5FFC5A473FF7E6A4AA50000000000000000000000000000
      00000000000000000000000000000000000000000000000000003DCF87FF3ACF
      86FF36CE85FF32CD84FF2ECD83FF2BCC82FF27CB81FF23CB80FFFCFFFEFFFCFF
      FEFFFCFFFEFFFCFFFEFF13C77AFF10C779FF0EC678FF0BC577FFFCFFFEFFFCFF
      FEFFFCFFFEFFFCFFFEFF03C173FF02C072FF01BF71FF01BF70FF00BE6FFF00BD
      6FFF00BC6EFF00BB6DFF00000000000000000000000000000000D9C09BFFD9C0
      9BFFD9C09BFFD9C09BFFD9C09BFFD9C09BFFE5E1DAFFF2EEE7FFF2EEE7FFF2EE
      E7FFF2EEE7FFF2EEE7FFF2EEE7FFF2EEE7FFF2EEE7FFF2EEE7FFF2EEE7FFF2EE
      E7FFF2EEE7FFF2EEE7FFE5E1DAFFD9C09BFFD9C09BFFD9C09BFFD9C09BFFD9C0
      9BFFD9C09BFF0000000000000000000000000000000000000000000000000000
      00000000000000000000C09D6AFFC6A676FFD0B288FFDCC29DFFE6D0B0FFEEDB
      BFFFF5E4CBFFFBEBD5FFFEF0DBFFFFF1DDFFFEEFDAFFFAEBD4FFF5E4CBFFEFDC
      C0FFE8D2B3FFE0C8A5FFD4B890FFC9AA7BFFBF9D6AFF00000000000000000000
      000000000000000000000000000000000000000000000D0C0712C2A272F9C7A6
      75FFEDE2CFFFFAF6EDFFFBF9F2FFFDFCF9FFFEFEFCFFFDFCF9FFFBF9F3FFFAF6
      EDFFF9F5EBFFF9F5EBFFF9F5EBFFF9F5EBFFF9F5EBFFF9F5EBFFF9F5EBFFF9F5
      EBFFF4EDDFFFC9AA7BFFC7A675FF3B31224B0000000000000000000000000000
      000000000000000000000000000000000000000000000000000041D088FF3DCF
      87FF3ACF86FF36CE85FF32CD84FF2ECD83FF2BCC82FF27CB81FFFEFFFEFFFEFF
      FEFFFEFFFEFFFEFFFEFF16C87BFF13C77AFF10C779FF0EC678FFFEFFFEFFFEFF
      FEFFFEFFFEFFFEFFFEFF05C274FF03C173FF02C072FF01BF71FF01BF70FF00BE
      6FFF00BD6FFF00BC6EFF0000000000000000000000000000000079674B99CCAC
      7EFFCCAC7EFFCCAC7EFFCCAC7EFFCCAC7EFFE8E4DEFFF5F1EBFFF5F1EBFFF5F1
      EBFFF5F1EBFFF5F1EBFFF5F1EBFFF5F1EBFFF5F1EBFFF5F1EBFFF5F1EBFFF5F1
      EBFFF5F1EBFFF5F1EBFFE8E4DEFFCCAC7EFFCCAC7EFFCCAC7EFFCCAC7EFFCCAC
      7EFF79674B990000000000000000000000000000000000000000000000000000
      00000000000000000000B38D55FFB6915BFFBB9763FFC19F6EFFC6A677FFCAAC
      80FFCDB086FFD0B48BFFD2B68EFFD2B78FFFD2B68DFFD0B48AFFCDB086FFCAAC
      80FFC7A779FFC3A272FFBD9A67FFB7935DFFB28D55FF00000000000000000000
      00000000000000000000000000000000000000000000000000006C5A408AC8A7
      77FFD3B891FFF9F5ECFFFCFAF4FFFEFDFAFFFFFFFEFFFEFDFBFFFCFAF5FFFBF7
      F0FFFAF6EDFFFAF6EDFFFAF6EDFFFAF6EDFFFAF6EDFFFAF6EDFFFAF6EDFFFAF6
      EDFFDBC6A5FFC8A777FFA0865FCC000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000044D188FF41D0
      88FF3DCF87FF3ACF86FF36CE85FF32CD84FF2ECD83FF2BCC82FFBEEFD9FFFFFF
      FFFFFFFFFFFFBBEFD8FF19C97CFF16C87BFF13C77AFF10C779FFB7EED7FFFFFF
      FFFFFFFFFFFFB4EDD6FF06C375FF05C274FF03C173FF02C072FF01BF71FF01BF
      70FF00BE6FFF00BD6FFF00000000000000000000000000000000000000000000
      000000000000000000000000000000000000E9E6E1FFF7F3EEFFF7F3EEFFF7F3
      EEFFF7F3EEFFF7F3EEFFF7F3EEFFF7F3EEFFF7F3EEFFF7F3EEFFF7F3EEFFF7F3
      EEFFF7F3EEFFF7F3EEFFE9E6E1FF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000B5905CFFBB9765FFC2A172FFCCAD84FFD6BB95FFDEC4A1FFE3CC
      ABFFE9D3B5FFEED8BCFFF0DCC0FFF1DDC1FFF0DBBFFFEDD7BAFFE8D3B4FFE3CC
      ABFFDEC5A2FFD7BD97FFCFB289FFC5A578FFBC9968FFB48F5CFF000000000000
      00000000000000000000000000000000000000000000000000000D0C0912B89B
      6FEAC9A979FFDDC9ABFFFBF8F3FFFDFBF8FFFDFCFAFFFDFBF8FFFCF9F4FFFAF7
      EFFFFAF6EEFFFAF6EEFFFAF6EEFFFAF6EEFFFAF6EEFFFAF6EEFFFAF6EEFFE6D7
      C0FFC9A979FFC6A778FC2F281C3C000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000048D189FF44D1
      88FF41D088FF3DCF87FF3ACF86FF36CE85FF32CD84FF2ECD83FF2BCC82FF27CB
      81FF23CB80FF20CA7EFF1CC97DFF19C97CFF16C87BFF13C77AFF10C779FF0EC6
      78FF0BC577FF09C477FF07C476FF06C375FF05C274FF03C173FF02C072FF01BF
      71FF01BF70FF00BE6FFF00000000000000000000000000000000000000000000
      000000000000000000000000000000000000EBE8E4FFF9F6F1FFF9F6F1FFF9F6
      F1FFF9F6F1FFF9F6F1FFF9F6F1FFF9F6F1FFF9F6F1FFF9F6F1FFF9F6F1FFF9F6
      F1FFF9F6F1FFF9F6F1FFEBE8E4FF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000C09D6AFFC6A574FFCEB084FFD8BD97FFE3CCAAFFEBD6B8FFF1DF
      C4FFF7E6CFFFFCECD7FFFEF0DCFFFFF1DDFFFEEFDBFFFBEBD5FFF6E6CEFFF1DF
      C4FFEBD7B9FFE4CEADFFDBC29DFFD1B48AFFC7A777FFBF9C69FF000000000000
      000000000000000000000000000000000000000000000000000000000000312A
      1E3FC5A678F9CAAA7BFFDDC8A8FFFBF7F0FFFCFAF5FFFCF9F4FFFCF8F1FFFBF7
      EFFFFBF7EFFFFBF7EFFFFBF7EFFFFBF7EFFFFBF7EFFFFBF7EFFFE4D3B9FFCBAB
      7CFFCAAA7BFF61523B7B00000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000004BD28AFF48D1
      89FF44D188FF41D088FF3DCF87FF3ACF86FF36CE85FF32CD84FF2ECD83FF2BCC
      82FF27CB81FF23CB80FF20CA7EFF1CC97DFF19C97CFF16C87BFF13C77AFF10C7
      79FF0EC678FF0BC577FF09C477FF07C476FF06C375FF05C274FF03C173FF02C0
      72FF01BF71FF01BF70FF00000000000000000000000000000000000000000000
      000000000000000000000000000000000000EDEAE7FFFBF8F4FFFBF8F4FFFBF8
      F4FFFBF8F4FFFBF8F4FFFBF8F4FFFBF8F4FFFBF8F4FFFBF8F4FFFBF8F4FFFBF8
      F4FFFBF8F4FFFBF8F4FFEDEAE7FF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000051422C6BC6A574FFCEB084FFD8BD97FFE3CCAAFFEBD6B8FFF1DF
      C4FFF7E6CFFFFCECD7FFFEF0DCFFFFF1DDFFFEEFDBFFFBEBD5FFF6E6CEFFF1DF
      C4FFEBD7B9FFE4CEADFFD8BF9BFCD1B48AFFC7A777FF50412B6B000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000483C2B5AC6A779F9CBAB7CFFD3B890FFEDE2D0FFFBF8F1FFFBF8F1FFFBF8
      F1FFFBF8F1FFFBF8F1FFFBF8F1FFFBF8F1FFF2EADBFFD7BE9AFFCBAB7CFFCBAB
      7CFF756347930000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000002669457F4BD2
      8AFF48D189FF44D188FF41D088FF3DCF87FF3ACF86FF36CE85FF32CD84FF2ECD
      83FF2BCC82FF27CB81FF23CB80FF20CA7EFF1CC97DFF19C97CFF16C87BFF13C7
      7AFF10C779FF0EC678FF0BC577FF09C477FF07C476FF06C375FF05C274FF03C1
      73FF02C072FF005F387F00000000000000000000000000000000000000000000
      000000000000000000000000000000000000EFECE9FFFDFAF7FFFDFAF7FFFDFA
      F7FFFDFAF7FFFDFAF7FFFDFAF7FFFDFAF7FFFDFAF7FFFDFAF7FFFDFAF7FFFDFA
      F7FFFDFAF7FFFDFAF7FFEFECE9FF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000C09D6AFFD8BD97FFF1DFC4FFFEF0DCFFFBEBD5FFEBD7B9FFD1B48AFF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000030281E3CB69A72E4CCAC7EFFCCAC7EFFD2B58DFFE1CEB1FFE9DA
      C4FFE9DAC4FFE9DAC4FFE3D1B6FFD4BA93FFCCAC7EFFCCAC7EFFC4A67BF65648
      366C000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000004ED2
      8BFF4BD28AFF48D189FF44D188FF41D088FF3DCF87FF3ACF86FF36CE85FF32CD
      84FF2ECD83FF2BCC82FF27CB81FF23CB80FF20CA7EFF1CC97DFF19C97CFF16C8
      7BFF13C77AFF10C779FF0EC678FF0BC577FF09C477FF07C476FF06C375FF05C2
      74FF03C173FF0000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000EDEBE8FFFDFBF8FFFEFCF9FFFEFC
      F9FFFEFCF9FFFEFCF9FFFEFCF9FFFEFCF9FFFEFCF9FFFEFCF9FFFEFCF9FFFEFC
      F9FFFEFCF9FFFDFBF8FFEDEBE8FF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000C09D6AFFD8BD97FFF1DFC4FFFEF0DCFFFBEBD5FFEBD7B9FFD1B48AFF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000A08060C62533C7BBDA075EDCCAC7EFFCCAC7EFFCCAC
      7EFFCCAC7EFFCCAC7EFFCCAC7EFFCCAC7EFFC9AA7EFC7C694E9C18140F1E0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00002669457F4BD28AFF48D189FF44D188FF41D088FF3DCF87FF3ACF86FF36CE
      85FF32CD84FF2ECD83FF2BCC82FF27CB81FF23CB80FF20CA7EFF1CC97DFF19C9
      7CFF16C87BFF13C77AFF10C779FF0EC678FF0BC577FF09C477FF07C476FF0261
      3A7F000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000088878599EEECEAFFF1EFEDFFF1EF
      EDFFF1EFEDFFF1EFEDFFF1EFEDFFF1EFEDFFF1EFEDFFF1EFEDFFF1EFEDFFF1EF
      EDFFF1EFEDFFEEECEAFF88878599000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00004539265CD8BD97FFF1DFC4FFFEF0DCFFFBEBD5FFEBD7B9FF4B41325C0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000362F21456D5D458A7967
      4B999C8460C37C694E9C78654B96413727510C0A060F00000000000000000000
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
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000005F387F01BF70FF00BE6FFF00BD6FFF00BC6EFF00BB6DFF00BA6CFF00B9
      6BFF00B86AFF00B769FF00B668FF00B567FF00B467FF00B366FF00B365FF00B2
      65FF00B164FF00B163FF00B063FF00AF62FF00AF62FF00AF62FF00AF62FF0057
      307F000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000857C6F99A67A3EFFA67A3EFFA67A
      3EFFA67A3EFFA67A3EFFA67A3EFFA67A3EFFA67A3EFFA67A3EFFA67A3EFFA67A
      3EFFA67A3EFF857C6F9900000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000857C6F99A67A3EFFA67A
      3EFFA67A3EFFA67A3EFFA67A3EFFA67A3EFFA67A3EFFA67A3EFFA67A3EFF857C
      6F990000000000000000000000000000000000000000A77B3FFFA77B3FFFA77B
      3FFFA77B3FFFA77B3FFFA77B3FFFA77B3FFFA77B3FFFA77B3FFFA77B3FFF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000A1B1B00143333001B454500143333000E2626000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000000000000003C1
      73FF02C072FF01BF71FF01BF70FF00BE6FFF00BD6FFF00BC6EFF00BB6DFF00BA
      6CFF00B96BFF00B86AFF00B769FF00B668FF00B567FF00B467FF00B366FF00B3
      65FF00B265FF00B164FF00B163FF00B063FF00AF62FF00AF62FF00AF62FF00AF
      62FF00AF62FF0000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000A87C41FFA87C41FFA87C41FFA87C
      41FFA87C41FFA87C41FFA87C41FFA87C41FFA87C41FFA87C41FFA87C41FFA87C
      41FFA87C41FFA87C41FF00000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000A87C41FFA87C41FFA87C
      41FFA87C41FFA87C41FFA87C41FFA87C41FFA87C41FFA87C41FFA87C41FFA87C
      41FF0000000000000000000000000000000000000000AA8244FFAA8244FFAA82
      44FFAA8244FFAA8244FFAA8244FFAA8244FFAA8244FFAA8244FFAA8244FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000173C3C003A
      9393005AE4E40065FFFF0065FFFF0065FFFF0065FFFF0064FBFB005AE3E3003C
      9898001B45450000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000002613A7F05C2
      74FF03C173FF02C072FF01BF71FF01BF70FF00BE6FFF00BD6FFF00BC6EFF00BB
      6DFF00BA6CFF00B96BFF00B86AFF00B769FF00B668FF00B567FF00B467FF00B3
      66FF00B365FF00B265FF00B164FF00B163FF00B063FF00AF62FF00AF62FF00AF
      62FF00AF62FF0057307F00000000000000000000000000000000000000000000
      000000000000000000000000000000000000867E7199AA8245FFAA8245FFAA82
      45FFAA8245FFAA8245FFAA8245FFAA8245FFAA8245FFAA8245FFAA8245FFAA82
      45FFAA8245FF867E719900000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000AA8245FFAA8245FFAA82
      45FFAA8245FFAA8245FFAA8245FFAA8245FFAA8245FFAA8245FFAA8245FFAA82
      45FF00000000000000000000000000000000000000000000000000000000AE86
      4BFFAE864BFFAE864BFFAE864BFFAE864BFFAE864BFF00000000050505060000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000112A2A0049B4B40067FFFF0067
      FFFF0067FFFF0067FFFF0067FFFF0067FFFF0067FFFF0065FAFA0061EFEF005B
      E2E20056D4D40041A2A200143232000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000007C476FF06C3
      75FF05C274FF03C173FF02C072FF01BF71FF01BF70FF00BE6FFF00BD6FFF00BC
      6EFF00BB6DFF00BA6CFF00B96BFF00B86AFF00B769FF00B668FF00B567FF00B4
      67FF00B366FF00B365FF00B265FF00B164FF00B163FF00B063FF00AF62FF00AF
      62FF00AF62FF00AF62FF00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000AD8549FFAD8549FFAD8549FFAD8549FFAD8549FFAD8549FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000AD8549FFAD8549FFAD85
      49FFAD8549FFF0E7D3FFF0E7D3FFF0E7D3FFAD8549FFAD8549FFAD8549FFAD85
      49FF00000000000000000000000000000000000000000000000000000000B28B
      51FFB28B51FFB28B51FFB28B51FFB28B51FFB28B51FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000265D5D0065F6F60069FFFF0069FFFF0069
      FFFF0069FFFF0069FFFF0069FFFF0069FFFF0069FFFF0066F8F80061ECEC005B
      DEDE0055CECE004FBFBF0049B2B2002457570000000000000000000000000000
      000000000000000000000000000000000000000000000000000009C477FF07C4
      76FF06C375FF05C274FF03C173FF02C072FF01BF71FF01BF70FF00BE6FFF00BD
      6FFF00BC6EFF00BB6DFF00BA6CFF00B96BFF00B86AFF00B769FF00B668FF00B5
      67FF00B467FF00B366FF00B365FF00B265FF00B164FF00B163FF00B063FF00AF
      62FF00AF62FF00AF62FF00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000AF884DFFAF884DFFAF884DFFAF884DFFAF884DFFAF884DFF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000AF884DFFAF884DFFAF88
      4DFFAF884DFFF0E7D3FFF0E7D3FFF0E7D3FFAF884DFFAF884DFFAF884DFFAF88
      4DFF00000000B69159FFB69159FFB69159FFB69159FFB69159FFB69159FFB691
      59FFB69159FFB69159FFB69159FFB69159FFB69159FFB69159FFB69159FFB691
      59FFB69159FFB69159FFB69159FF000000000000000000000000000000000000
      0000000000000000000000337B7B006BFFFF006BFFFF006BFFFF006BFFFF006B
      FFFF006BFFFF006BFFFF006BFFFF006BFFFF006BFFFF0068F7F70061E7E7005A
      D7D70053C5C5004CB5B50046A6A60040989800275E5E00000202000000000000
      00000000000000000000000000000000000000000000000000000BC577FF09C4
      77FF07C476FF06C375FF05C274FF03C173FF02C072FF01BF71FF01BF70FF00BE
      6FFF00BD6FFF00BC6EFF00BB6DFF00BA6CFF00B96BFF00B86AFF00B769FF00B6
      68FF00B567FF00B467FF00B366FF00B365FF00B265FF00B164FF00B163FF00B0
      63FF00AF62FF00AF62FF00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000B28C52FFB28C52FFB28C52FFB28C52FFB28C52FFB28C52FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000B28C52FFB28C52FFB28C
      52FFB28C52FFB28C52FFB28C52FFB28C52FFB28C52FFB28C52FFB28C52FFB28C
      52FF00000000BA955EFFBA955EFFBA955EFFBA955EFFBA955EFFBA955EFFBA95
      5EFFBA955EFFF0E7D3FFF0E7D3FFBA955EFFBA955EFFBA955EFFBA955EFFBA95
      5EFFBA955EFFBA955EFFBA955EFF000000000000000000000000000000000000
      00000000000000265A5A006DFFFF006DFFFF006DFFFF006DFFFF006DFFFF006D
      FFFF006DFFFF006DFFFF006DFFFF006DFFFF006DFFFF0069F5F50061E2E20058
      CECE0050BBBB0048A8A800419898003B8B8B00367E7E001B3F3F000000000000
      00000000000000000000000000000000000000000000000000000EC678FF0BC5
      77FF09C477FF07C476FF06C375FF05C274FF03C173FF02C072FF01BF71FF01BF
      70FF00BE6FFF00BD6FFF97EBC8FFD8FFEFFFD8FFEFFF97EAC7FF00B86AFF00B7
      69FF00B668FF00B567FF00B467FF00B366FF00B365FF00B265FF00B164FF00B1
      63FF00B063FF00AF62FF00000000000000000000000000000000B59057FFB590
      57FFB59057FFB59057FFB59057FFB59057FFB59057FFB59057FFB59057FFB590
      57FFB59057FFB59057FFB59057FFB59057FFB59057FFB59057FFB59057FFB590
      57FFB59057FFB59057FFB59057FFB59057FFB59057FFB59057FFB59057FFB590
      57FF0000000000000000000000000000000000000000B59057FFB59057FFB590
      57FFB59057FFB59057FFB59057FFB59057FFB59057FFB59057FFB59057FFB590
      57FF00000000BC9861FFBC9861FFBC9861FFBC9861FFBC9861FFBC9861FFBC98
      61FFBC9861FFBC9861FFBC9861FFBC9861FFBC9861FFBC9861FFBC9861FFBC98
      61FFBC9861FFBC9861FFBC9861FF000000000000000000000000000000000000
      0000000F2424006CF6F60070FFFF0070FFFF0070FFFF0070FFFF0070FFFF0070
      FFFF0070FFFF0070FFFF0070FFFF0070FFFF0070FFFF006AF1F10060DBDB0055
      C2C2004BABAB00439898003C888800357A7A00306F6F002C6565000C1D1D0000
      000000000000000000000000000000000000000000000000000010C779FF0EC6
      78FF0BC577FF09C477FF07C476FF06C375FF05C274FF03C173FF02C072FF01BF
      71FF01BF70FF00BE6FFFD9FFEFFFD9FFEFFFD9FFEFFFD9FFEFFF00B96BFF00B8
      6AFF00B769FF00B668FF00B567FF00B467FF00B366FF00B365FF00B265FF00B1
      64FF00B163FF00B063FF00000000000000000000000000000000B8935CFFB893
      5CFFB8935CFFB8935CFFB8935CFFB8935CFFB8935CFFB8935CFFB8935CFFB893
      5CFFB8935CFFB8935CFFF0E7D3FFF0E7D3FFB8935CFFB8935CFFB8935CFFB893
      5CFFB8935CFFB8935CFFB8935CFFB8935CFFB8935CFFB8935CFFB8935CFFB893
      5CFF0000000000000000000000000000000000000000B8935CFFB8935CFFB893
      5CFFB8935CFFB8935CFFB8935CFFB8935CFFB8935CFFB8935CFFB8935CFFB893
      5CFF00000000BE9A64FFBE9A64FFF2E9D7FFF2E9D7FFF2E9D7FFF2E9D7FFF2E9
      D7FFF2E9D7FFF2E9D7FFF2E9D7FFF2E9D7FFF2E9D7FFF2E9D7FFF2E9D7FFF2E9
      D7FFF2E9D7FFBE9A64FFBE9A64FF000000000000000000000000000000000000
      0000004BA8A80072FFFF0072FFFF0072FFFF0072FFFF0072FFFF0072FFFF0072
      FFFF0072FFFF0072FFFF0072FFFF0072FFFF0072FFFF006AECEC005CCECE004F
      B2B200449898003B848400347474002E6868002A5E5E00275757001E44440000
      010100000000000000000000000000000000000000000000000013C77AFF10C7
      79FF0EC678FF0BC577FF09C477FF07C476FF06C375FF05C274FF03C173FF02C0
      72FF01BF71FF01BF70FFDCFFF0FFDCFFF0FFDCFFF0FFDCFFF0FF00BA6CFF00B9
      6BFF00B86AFF00B769FF00B668FF00B567FF00B467FF00B366FF00B365FF00B2
      65FF00B164FF00B163FF00000000000000000000000000000000BA955EFFBA95
      5EFFBA955EFFBA955EFFBA955EFFBA955EFFBA955EFFBA955EFFBA955EFFBA95
      5EFFBA955EFFBA955EFFF9F5EBFFF9F5EBFFBA955EFFBA955EFFBA955EFFBA95
      5EFFBA955EFFBA955EFFBA955EFFBA955EFFBA955EFFBA955EFFBA955EFFBA95
      5EFF0000000000000000000000000000000000000000BA955EFFBA955EFFBA95
      5EFFBA955EFFBA955EFFBA955EFFBA955EFFBA955EFFBA955EFFBA955EFFBA95
      5EFF00000000BF9C67FFBF9C67FFF3EBDAFFF3EBDAFFF3EBDAFFF3EBDAFFF3EB
      DAFFF3EBDAFFF3EBDAFFF3EBDAFFF3EBDAFFF3EBDAFFF3EBDAFFF3EBDAFFF3EB
      DAFFF3EBDAFFBF9C67FFBF9C67FF000000000000000000000000000000000017
      33330075FFFF0075FFFF0075FFFF0075FFFF0075FFFF0075FFFF0075FFFF0075
      FFFF0075FFFF006DEDED0054B7B700459696004EABAB005BC7C70055BABA0046
      9898003A7E7E00316C6C002B5E5E0026545400234C4C00204646001D4141000A
      171700000000000000000000000000000000000000000000000016C87BFF13C7
      7AFF10C779FF0EC678FF0BC577FF09C477FF07C476FF06C375FF05C274FF03C1
      73FF02C072FF01BF71FFDEFFF1FFDEFFF1FFDEFFF1FFDEFFF1FF00BB6DFF00BA
      6CFF00B96BFF00B86AFF00B769FF00B668FF00B567FF00B467FF00B366FF00B3
      65FF00B265FF00B164FF00000000000000000000000000000000B7996BF0BB97
      60FFBB9760FFBB9760FFBB9760FFBB9760FFBB9760FFBB9760FFBB9760FFBB97
      60FFBB9760FFBB9760FFBB9760FFBB9760FFBB9760FFBB9760FFBB9760FFBB97
      60FFBB9760FFBB9760FFBB9760FFBB9760FFBB9760FFBB9760FFBB9760FFBB97
      60FF0000000000000000000000000000000000000000BB9760FFBB9760FFBB97
      60FFBB9760FFBB9760FFBB9760FFBB9760FFBB9760FFBB9760FFBB9760FFBB97
      60FF00000000C19F6BFFC19F6BFFF4EDDEFFF4EDDEFFF4EDDEFFF4EDDEFFF4ED
      DEFFF4EDDEFFF4EDDEFFF4EDDEFFF4EDDEFFF4EDDEFFF4EDDEFFF4EDDEFFF4ED
      DEFFF4EDDEFFC19F6BFFC19F6BFF000000000000000000000000000000000045
      93930078FFFF0078FFFF0078FFFF0078FFFF0078FFFF0078FFFF0078FFFF0078
      FFFF0050ABAB000915150000000000000000000000000002050500254F4F0036
      7373002C5E5E0025505000214646001D3F3F001A393900193535001731310011
      242400000000000000000000000000000000000000000000000019C97CFF16C8
      7BFF13C77AFF10C779FF0EC678FF0BC577FF09C477FF07C476FF06C375FF05C2
      74FF03C173FF02C072FFE1FFF3FFE1FFF3FFE1FFF3FFE1FFF3FF00BC6EFF00BB
      6DFF00BA6CFF00B96BFF00B86AFF00B769FF00B668FF00B567FF00B467FF00B3
      66FF00B365FF00B265FF00000000000000000000000000000000BC9963FFBC99
      63FFE3D3B8FFF0E7D3FFF0E7D3FFF0E7D3FFF0E7D3FFF0E7D3FFF0E7D3FFF0E7
      D3FFF0E7D3FFF0E7D3FFF0E7D3FFF0E7D3FFF0E7D3FFF0E7D3FFF0E7D3FFF0E7
      D3FFF0E7D3FFF0E7D3FFF0E7D3FFF0E7D3FFF0E7D3FFE3D3B8FFBC9963FFBC99
      63FF0000000000000000000000000000000000000000BC9963FFBC9963FFBC99
      63FFBC9963FFBC9963FFBC9963FFBC9963FFBC9963FFBC9963FFBC9963FFBC99
      63FF00000000C3A16DFFC3A16DFFF6EFE2FFF6EFE2FFF6EFE2FFF6EFE2FFF6EF
      E2FFF6EFE2FFF6EFE2FFF6EFE2FFF6EFE2FFF6EFE2FFF6EFE2FFF6EFE2FFF6EF
      E2FFF6EFE2FFC3A16DFFC3A16DFF00000000000000000000000000000000006A
      DBDB007BFFFF007BFFFF007BFFFF007BFFFF007BFFFF007BFFFF007BFFFF0055
      B1B1000000000000000000000000000000000000000000000000000000000010
      2222001B39390018323200152D2D00142A2A0012272700112525001124240010
      23230000020200000000000000000000000000000000000000001CC97DFF19C9
      7CFF16C87BFF13C77AFF10C779FF0EC678FF0BC577FF09C477FF07C476FF06C3
      75FF05C274FF03C173FFE4FFF4FFE4FFF4FFE4FFF4FFE4FFF4FF00BD6FFF00BC
      6EFF00BB6DFF00BA6CFF00B96BFF00B86AFF00B769FF00B668FF00B567FF00B4
      67FF00B366FF00B365FF00000000000000000000000000000000BE9A65FFBE9A
      65FFF0E7D4FFF0E7D4FFF0E7D4FFF0E7D4FFF0E7D4FFF0E7D4FFF0E7D4FFF0E7
      D4FFF0E7D4FFF0E7D4FFF0E7D4FFF0E7D4FFF0E7D4FFF0E7D4FFF0E7D4FFF0E7
      D4FFF0E7D4FFF0E7D4FFF0E7D4FFF0E7D4FFF0E7D4FFF0E7D4FFBE9A65FFBE9A
      65FF0000000000000000000000000000000000000000BE9A65FFBE9A65FFBE9A
      65FFBE9A65FFBE9A65FFBE9A65FFBE9A65FFBE9A65FFBE9A65FFBE9A65FFBE9A
      65FF00000000C5A370FFC5A370FFF7F2E6FFF7F2E6FFF7F2E6FFF7F2E6FFF7F2
      E6FFF7F2E6FFF7F2E6FFF7F2E6FFF7F2E6FFF7F2E6FFF7F2E6FFF7F2E6FFF7F2
      E6FFF7F2E6FFC5A370FFC5A370FF00000000000000000000000000050C0C007E
      FFFF007EFFFF007EFFFF007EFFFF007EFFFF007EFFFF007EFFFF007AF6F6000B
      1818000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000060E0E00060D0D00060E0E00060E0E0006
      0D0D00010303000000000000000000000000000000000000000020CA7EFF1CC9
      7DFF19C97CFF16C87BFF13C77AFF10C779FFA6EED0FFE7FFF5FFE7FFF5FFE7FF
      F5FFE7FFF5FFE7FFF5FFE7FFF5FFE7FFF5FFE7FFF5FFE7FFF5FFE7FFF5FFE7FF
      F5FFE7FFF5FFE7FFF5FFE7FFF5FFA1EACCFF00B86AFF00B769FF00B668FF00B5
      67FF00B467FF00B366FF00000000000000000000000000000000BF9C67FFBF9C
      67FFF1E8D5FFF1E8D5FFF1E8D5FFF1E8D5FFF1E8D5FFF1E8D5FFF1E8D5FFF1E8
      D5FFF1E8D5FFF1E8D5FFF1E8D5FFF1E8D5FFF1E8D5FFF1E8D5FFF1E8D5FFF1E8
      D5FFF1E8D5FFF1E8D5FFF1E8D5FFF1E8D5FFF1E8D5FFF1E8D5FFBF9C67FFBF9C
      67FF0000000000000000000000000000000000000000BF9C67FFBF9C67FFBF9C
      67FFBF9C67FFBF9C67FFBF9C67FFBF9C67FFBF9C67FFBF9C67FFBF9C67FFBF9C
      67FF00000000C6A573FFC6A573FFF8F3E9FFF8F3E9FFF8F3E9FFF8F3E9FFF8F3
      E9FFF8F3E9FFF8F3E9FFF8F3E9FFF8F3E9FFF8F3E9FFF8F3E9FFF8F3E9FFF8F3
      E9FFF8F3E9FFC6A573FFC6A573FF00000000000000000000000000152A2A0081
      FFFF0081FFFF0081FFFF0081FFFF0081FFFF0081FFFF0081FFFF005CB7B70000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000023CB80FF20CA
      7EFF1CC97DFF19C97CFF16C87BFF13C77AFFEAFFF7FFEAFFF7FFEAFFF7FFEAFF
      F7FFEAFFF7FFEAFFF7FFEAFFF7FFEAFFF7FFEAFFF7FFEAFFF7FFEAFFF7FFEAFF
      F7FFEAFFF7FFEAFFF7FFEAFFF7FFEAFFF7FF00B96BFF00B86AFF00B769FF00B6
      68FF00B567FF00B467FF00000000000000000000000000000000C09E69FFC09E
      69FFF2E9D7FFF2E9D7FFF2E9D7FFF2E9D7FFF2E9D7FFF2E9D7FFF2E9D7FFF2E9
      D7FFF2E9D7FFF2E9D7FFF2E9D7FFF2E9D7FFF2E9D7FFF2E9D7FFF2E9D7FFF2E9
      D7FFF2E9D7FFF2E9D7FFF2E9D7FFF2E9D7FFF2E9D7FFF2E9D7FFC09E69FFC09E
      69FF0000000000000000000000000000000000000000C09E69FFC09E69FFC09E
      69FFC09E69FFC09E69FFC09E69FFC09E69FFC09E69FFC09E69FFC09E69FFC09E
      69FF00000000C8A775FFC8A775FFF9F5EBFFF9F5EBFFF9F5EBFFF9F5EBFFF9F5
      EBFFF9F5EBFFF9F5EBFFF9F5EBFFF9F5EBFFF9F5EBFFF9F5EBFFF9F5EBFFF9F5
      EBFFF9F5EBFFC8A775FFC8A775FF000000000000000000000000001C36360084
      FFFF0084FFFF0084FFFF0084FFFF0084FFFF0084FFFF0084FFFF00519C9C0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000027CB81FF23CB
      80FF20CA7EFF1CC97DFF19C97CFF16C87BFFEEFFF8FFEEFFF8FFEEFFF8FFEEFF
      F8FFEEFFF8FFEEFFF8FFEEFFF8FFEEFFF8FFEEFFF8FFEEFFF8FFEEFFF8FFEEFF
      F8FFEEFFF8FFEEFFF8FFEEFFF8FFEEFFF8FF00BA6CFF00B96BFF00B86AFF00B7
      69FF00B668FF00B567FF00000000000000000000000000000000C29F6BFFC29F
      6BFFF3EBDAFFF3EBDAFFF3EBDAFFF3EBDAFFF3EBDAFFF3EBDAFFF3EBDAFFF3EB
      DAFFF3EBDAFFF3EBDAFFF3EBDAFFF3EBDAFFF3EBDAFFF3EBDAFFF3EBDAFFF3EB
      DAFFF3EBDAFFF3EBDAFFF3EBDAFFF3EBDAFFF3EBDAFFF3EBDAFFC29F6BFFC29F
      6BFF0000000000000000000000000000000000000000C29F6BFFC29F6BFFC29F
      6BFFC29F6BFFC29F6BFFC29F6BFFC29F6BFFC29F6BFFC29F6BFFC29F6BFFC29F
      6BFF00000000C9A978FFC9A978FFFAF6EDFFFAF6EDFFFAF6EDFFFAF6EDFFFAF6
      EDFFFAF6EDFFFAF6EDFFFAF6EDFFFAF6EDFFFAF6EDFFFAF6EDFFFAF6EDFFFAF6
      EDFFFAF6EDFFC9A978FFC9A978FF00000000000000000000000000162A2A0087
      FFFF0087FFFF0087FFFF0087FFFF0087FFFF0087FFFF0087FFFF0061B7B70000
      000000000000000000000000000000000000005EB2B20087FFFF0087FFFF0087
      FFFF0087FFFF0087FFFF0087FFFF0087FFFF0087FFFF0087FFFF0087FFFF005E
      B2B20000000000000000000000000000000000000000000000002BCC82FF27CB
      81FF23CB80FF20CA7EFF1CC97DFF19C97CFFAFEED3FFF1FFF9FFF1FFF9FFF1FF
      F9FFF1FFF9FFF1FFF9FFF1FFF9FFF1FFF9FFF1FFF9FFF1FFF9FFF1FFF9FFF1FF
      F9FFF1FFF9FFF1FFF9FFF1FFF9FFA8EBCFFF00BB6DFF00BA6CFF00B96BFF00B8
      6AFF00B769FF00B668FF00000000000000000000000000000000C3A16DFFC3A1
      6DFFF4ECDCFFF4ECDCFFF4ECDCFFF4ECDCFFF4ECDCFFF4ECDCFFF4ECDCFFF4EC
      DCFFF4ECDCFFF4ECDCFFF4ECDCFFF4ECDCFFF4ECDCFFF4ECDCFFF4ECDCFFF4EC
      DCFFF4ECDCFFF4ECDCFFF4ECDCFFF4ECDCFFF4ECDCFFF4ECDCFFC3A16DFFC3A1
      6DFF0000000000000000000000000000000000000000C3A16DFFC3A16DFFC3A1
      6DFFC3A16DFFC3A16DFFC3A16DFFC3A16DFFC3A16DFFC3A16DFFC3A16DFFC3A1
      6DFF00000000CAAA7AFFCAAA7AFFFBF7F0FFFBF7F0FFFBF7F0FFFBF7F0FFFBF7
      F0FFFBF7F0FFFBF7F0FFFBF7F0FFFBF7F0FFFBF7F0FFFBF7F0FFFBF7F0FFFBF7
      F0FFFBF7F0FFCAAA7AFFCAAA7AFF00000000000000000000000000060C0C008A
      FFFF008AFFFF008AFFFF008AFFFF008AFFFF008AFFFF008AFFFF0085F6F6000D
      18180000000000000000000000000000000000000000008AFFFF008AFFFF008A
      FFFF008AFFFF008AFFFF008AFFFF008AFFFF008AFFFF008AFFFF008AFFFF008A
      FFFF0000000000000000000000000000000000000000000000002ECD83FF2BCC
      82FF27CB81FF23CB80FF20CA7EFF1CC97DFF19C97CFF16C87BFF13C77AFF10C7
      79FF0EC678FF0BC577FFF4FFFAFFF4FFFAFFF4FFFAFFF4FFFAFF03C173FF02C0
      72FF01BF71FF01BF70FF00BE6FFF00BD6FFF00BC6EFF00BB6DFF00BA6CFF00B9
      6BFF00B86AFF00B769FF00000000000000000000000000000000C4A26FFFC4A2
      6FFFF5EEDFFFF5EEDFFFF5EEDFFFF5EEDFFFF5EEDFFFF5EEDFFFF5EEDFFFF5EE
      DFFFF5EEDFFFF5EEDFFFF5EEDFFFF5EEDFFFF5EEDFFFF5EEDFFFF5EEDFFFF5EE
      DFFFF5EEDFFFF5EEDFFFF5EEDFFFF5EEDFFFF5EEDFFFF5EEDFFFC4A26FFFC4A2
      6FFF0000000000000000000000000000000000000000C4A26FFFC4A26FFFC4A2
      6FFFC4A26FFFC4A26FFFC4A26FFFC4A26FFFC4A26FFFC4A26FFFC4A26FFFC4A2
      6FFF00000000CBAC7BFFCBAC7BFFFCF9F2FFFCF9F2FFFCF9F2FFFCF9F2FFFCF9
      F2FFFCF9F2FFFCF9F2FFFCF9F2FFFCF9F2FFFCF9F2FFFCF9F2FFFCF9F2FFFCF9
      F2FFFCF9F2FFCBAC7BFFCBAC7BFF000000000000000000000000000000000077
      D8D8008DFFFF008DFFFF008DFFFF008DFFFF008DFFFF008DFFFF008DFFFF0063
      B4B40000000000000000000000000000000000000000000000000086F3F3008D
      FFFF008DFFFF008DFFFF008DFFFF008DFFFF008DFFFF008DFFFF008DFFFF008D
      FFFF00000000000000000000000000000000000000000000000032CD84FF2ECD
      83FF2BCC82FF27CB81FF23CB80FF20CA7EFF1CC97DFF19C97CFF16C87BFF13C7
      7AFF10C779FF0EC678FFF7FFFCFFF7FFFCFFF7FFFCFFF7FFFCFF05C274FF03C1
      73FF02C072FF01BF71FF01BF70FF00BE6FFF00BD6FFF00BC6EFF00BB6DFF00BA
      6CFF00B96BFF00B86AFF00000000000000000000000000000000C5A471FFC5A4
      71FFF6F0E2FFF6F0E2FFF6F0E2FFF6F0E2FFF6F0E2FFF6F0E2FFF6F0E2FFF6F0
      E2FFF6F0E2FFF6F0E2FFF6F0E2FFF6F0E2FFF6F0E2FFF6F0E2FFF6F0E2FFF6F0
      E2FFF6F0E2FFF6F0E2FFF6F0E2FFF6F0E2FFF6F0E2FFF6F0E2FFC5A471FFC5A4
      71FF0000000000000000000000000000000000000000C5A471FFF9F4EAFFF9F4
      EAFFF9F4EAFFF9F4EAFFF9F4EAFFF9F4EAFFF9F4EAFFF9F4EAFFF9F4EAFFC5A4
      71FF00000000CCAC7CFFCCAC7CFFCCAC7CFFCCAC7CFFCCAC7CFFCCAC7CFFCCAC
      7CFFCCAC7CFFCCAC7CFFCCAC7CFFCCAC7CFFCCAC7CFFCCAC7CFFCCAC7CFFCCAC
      7CFFCCAC7CFFCCAC7CFFCCAC7CFF000000000000000000000000000000000051
      90900090FFFF0090FFFF0090FFFF0090FFFF0090FFFF0090FFFF0090FFFF0090
      FFFF0062AEAE000B1515000000000000000000000000000509090069BABA0090
      FFFF0090FFFF0090FFFF0090FFFF0090FFFF0090FFFF0090FFFF0090FFFF0090
      FFFF00000000000000000000000000000000000000000000000036CE85FF32CD
      84FF2ECD83FF2BCC82FF27CB81FF23CB80FF20CA7EFF1CC97DFF19C97CFF16C8
      7BFF13C77AFF10C779FFF9FFFDFFF9FFFDFFF9FFFDFFF9FFFDFF06C375FF05C2
      74FF03C173FF02C072FF01BF71FF01BF70FF00BE6FFF00BD6FFF00BC6EFF00BB
      6DFF00BA6CFF00B96BFF00000000000000000000000000000000C6A573FFC6A5
      73FFF7F1E5FFF7F1E5FFF7F1E5FFF7F1E5FFF7F1E5FFF7F1E5FFF7F1E5FFF7F1
      E5FFF7F1E5FFF7F1E5FFF7F1E5FFF7F1E5FFF7F1E5FFF7F1E5FFF7F1E5FFF7F1
      E5FFF7F1E5FFF7F1E5FFF7F1E5FFF7F1E5FFF7F1E5FFF7F1E5FFC6A573FFC6A5
      73FF0000000000000000000000000000000000000000C6A573FFF9F5EBFFF9F5
      EBFFF9F5EBFFF9F5EBFFF9F5EBFFF9F5EBFFF9F5EBFFF9F5EBFFF9F5EBFFC6A5
      73FF00000000CCAC7CFFCCAC7CFFCCAC7CFFCCAC7CFFCCAC7CFFCCAC7CFFCCAC
      7CFFCCAC7CFFCCAC7CFFCCAC7CFFCCAC7CFFCCAC7CFFCCAC7CFFCCAC7CFFCCAC
      7CFFCCAC7CFFCCAC7CFFCCAC7CFF00000000000000000000000000000000001B
      30300093FFFF0093FFFF0093FFFF0093FFFF0093FFFF0093FFFF0093FFFF0093
      FFFF0093FFFF0089EDED006BBABA005899990064AEAE0083E4E40093FFFF0093
      FFFF0093FFFF0093FFFF0093FFFF0093FFFF0093FFFF0093FFFF0093FFFF0093
      FFFF0000000000000000000000000000000000000000000000003ACF86FF36CE
      85FF32CD84FF2ECD83FF2BCC82FF27CB81FF23CB80FF20CA7EFF1CC97DFF19C9
      7CFF16C87BFF13C77AFFFCFFFEFFFCFFFEFFFCFFFEFFFCFFFEFF07C476FF06C3
      75FF05C274FF03C173FF02C072FF01BF71FF01BF70FF00BE6FFF00BD6FFF00BC
      6EFF00BB6DFF00BA6CFF00000000000000000000000000000000C7A674FFC7A6
      74FFF8F3E8FFF8F3E8FFF8F3E8FFF8F3E8FFF8F3E8FFF8F3E8FFF8F3E8FFF8F3
      E8FFF8F3E8FFF8F3E8FFF8F3E8FFF8F3E8FFF8F3E8FFF8F3E8FFF8F3E8FFF8F3
      E8FFF8F3E8FFF8F3E8FFF8F3E8FFF8F3E8FFF8F3E8FFF8F3E8FFC7A674FFC7A6
      74FF0000000000000000000000000000000000000000C7A674FFC7A674FFC7A6
      74FFC7A674FFC7A674FFC7A674FFC7A674FFC7A674FFC7A674FFC7A674FFC7A6
      74FF000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000060A5A50095FFFF0095FFFF0095FFFF0094FEFE0095FFFF0095FFFF0095
      FFFF0095FFFF0095FFFF0095FFFF0095FFFF0095FFFF0095FFFF0095FFFF0095
      FFFF0095FFFF0095FFFF0095FFFF0095FFFF0095FFFF0095FFFF0095FFFF0095
      FFFF0000000000000000000000000000000000000000000000003DCF87FF3ACF
      86FF36CE85FF32CD84FF2ECD83FF2BCC82FF27CB81FF23CB80FF20CA7EFF1CC9
      7DFF19C97CFF16C87BFFFDFFFEFFFDFFFEFFFDFFFEFFFDFFFEFF09C477FF07C4
      76FF06C375FF05C274FF03C173FF02C072FF01BF71FF01BF70FF00BE6FFF00BD
      6FFF00BC6EFF00BB6DFF00000000000000000000000000000000C8A876FFC8A8
      76FFF9F4E9FFF9F4E9FFF9F4E9FFF9F4E9FFF9F4E9FFF9F4E9FFF9F4E9FFF9F4
      E9FFF9F4E9FFF9F4E9FFF9F4E9FFF9F4E9FFF9F4E9FFF9F4E9FFF9F4E9FFF9F4
      E9FFF9F4E9FFF9F4E9FFF9F4E9FFF9F4E9FFF9F4E9FFF9F4E9FFC8A876FFC8A8
      76FF0000000000000000000000000000000000000000C8A876FFFAF6EEFFFAF6
      EEFFFAF6EEFFFAF6EEFFFAF6EEFFFAF6EEFFFAF6EEFFFAF6EEFFFAF6EEFFC8A8
      76FF000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000001524240093F6F60098FFFF0098FFFF0098FFFF0098FFFF0098FFFF0098
      FFFF0098FFFF0098FFFF0098FFFF0098FFFF0098FFFF0098FFFF0098FFFF0098
      FFFF0098FFFF0098FFFF0098FFFF0098FFFF0098FFFF0098FFFF0098FFFF0098
      FFFF00000000000000000000000000000000000000000000000041D088FF3DCF
      87FF3ACF86FF36CE85FF32CD84FF2ECD83FF2BCC82FF27CB81FF23CB80FF20CA
      7EFF1CC97DFF19C97CFFB9EED7FFFFFFFFFFFFFFFFFFB7EED7FF0BC577FF09C4
      77FF07C476FF06C375FF05C274FF03C173FF02C072FF01BF71FF01BF70FF00BE
      6FFF00BD6FFF00BC6EFF00000000000000000000000000000000C9A977FFC9A9
      77FFF9F5EBFFF9F5EBFFF9F5EBFFF9F5EBFFF9F5EBFFF9F5EBFFF9F5EBFFF9F5
      EBFFF9F5EBFFF9F5EBFFF9F5EBFFF9F5EBFFF9F5EBFFF9F5EBFFF9F5EBFFF9F5
      EBFFF9F5EBFFF9F5EBFFF9F5EBFFF9F5EBFFF9F5EBFFF9F5EBFFC9A977FFC9A9
      77FF0000000000000000000000000000000000000000C9A977FFFBF7EFFFFBF7
      EFFFFBF7EFFFFBF7EFFFFBF7EFFFFBF7EFFFFBF7EFFFFBF7EFFFFBF7EFFFC9A9
      77FF000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000325454009AFFFF009AFFFF009AFFFF009AFFFF009AFFFF009A
      FFFF009AFFFF009AFFFF009AFFFF009AFFFF009AFFFF009AFFFF009AFFFF009A
      FFFF009AFFFF009AFFFF009AFFFF009AFFFF009AFFFF009AFFFF009AFFFF009A
      FFFF00000000000000000000000000000000000000000000000044D188FF41D0
      88FF3DCF87FF3ACF86FF36CE85FF32CD84FF2ECD83FF2BCC82FF27CB81FF23CB
      80FF20CA7EFF1CC97DFF19C97CFF16C87BFF13C77AFF10C779FF0EC678FF0BC5
      77FF09C477FF07C476FF06C375FF05C274FF03C173FF02C072FF01BF71FF01BF
      70FF00BE6FFF00BD6FFF00000000000000000000000000000000CAAA79FFCAAA
      79FFFAF6EDFFFAF6EDFFFAF6EDFFFAF6EDFFFAF6EDFFFAF6EDFFFAF6EDFFFAF6
      EDFFFAF6EDFFFAF6EDFFFAF6EDFFFAF6EDFFFAF6EDFFFAF6EDFFFAF6EDFFFAF6
      EDFFFAF6EDFFFAF6EDFFFAF6EDFFFAF6EDFFFAF6EDFFFAF6EDFFCAAA79FFCAAA
      79FF0000000000000000000000000000000000000000CAAA79FFCAAA79FFCAAA
      79FFCAAA79FFCAAA79FFCAAA79FFCAAA79FFCAAA79FFCAAA79FFCAAA79FFCAAA
      79FF000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000497878009CFFFF009CFFFF009CFFFF009CFFFF009C
      FFFF009CFFFF009CFFFF009CFFFF009CFFFF009CFFFF009CFFFF009CFFFF009C
      FFFF009CFFFF009CFFFF009CFFFF009CFFFF009CFFFF009CFFFF009CFFFF009C
      FFFF00000000000000000000000000000000000000000000000048D189FF44D1
      88FF41D088FF3DCF87FF3ACF86FF36CE85FF32CD84FF2ECD83FF2BCC82FF27CB
      81FF23CB80FF20CA7EFF1CC97DFF19C97CFF16C87BFF13C77AFF10C779FF0EC6
      78FF0BC577FF09C477FF07C476FF06C375FF05C274FF03C173FF02C072FF01BF
      71FF01BF70FF00BE6FFF00000000000000000000000000000000CBAB7AFFCBAB
      7AFFFBF7EFFFFBF7EFFFFBF7EFFFFBF7EFFFFBF7EFFFFBF7EFFFFBF7EFFFFBF7
      EFFFFBF7EFFFFBF7EFFFFBF7EFFFFBF7EFFFFBF7EFFFFBF7EFFFFBF7EFFFFBF7
      EFFFFBF7EFFFFBF7EFFFFBF7EFFFFBF7EFFFFBF7EFFFFBF7EFFFCBAB7AFFCBAB
      7AFF0000000000000000000000000000000000000000CBAB7AFFFCF8F1FFFCF8
      F1FFFCF8F1FFFCF8F1FFFCF8F1FFFCF8F1FFFCF8F1FFFCF8F1FFFCF8F1FFCBAB
      7AFF000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000003657570098F6F6009EFFFF009EFFFF009E
      FFFF009EFFFF009EFFFF009EFFFF009EFFFF009EFFFF009EFFFF009EFFFF009E
      FFFF009EFFFF009EFFFF009EFFFF009EFFFF00000000009EFFFF009EFFFF009E
      FFFF0000000000000000000000000000000000000000000000004BD28AFF48D1
      89FF44D188FF41D088FF3DCF87FF3ACF86FF36CE85FF32CD84FF2ECD83FF2BCC
      82FF27CB81FF23CB80FF20CA7EFF1CC97DFF19C97CFF16C87BFF13C77AFF10C7
      79FF0EC678FF0BC577FF09C477FF07C476FF06C375FF05C274FF03C173FF02C0
      72FF01BF71FF01BF70FF00000000000000000000000000000000C8AC80F9CBAC
      7BFFFBF8F0FFFBF8F0FFFBF8F0FFFBF8F0FFFBF8F0FFFBF8F0FFFBF8F0FFFBF8
      F0FFFBF8F0FFFBF8F0FFFBF8F0FFFBF8F0FFFBF8F0FFFBF8F0FFFBF8F0FFFBF8
      F0FFFBF8F0FFFBF8F0FFFBF8F0FFFBF8F0FFFBF8F0FFFBF8F0FFCBAC7BFFC8AC
      80F90000000000000000000000000000000000000000CBAC7BFFFCF9F2FFFCF9
      F2FFFCF9F2FFFCF9F2FFFCF9F2FFFCF9F2FFFCF9F2FFFCF9F2FFFCF9F2FFCBAC
      7BFF000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000001A2A2A006FB1B100A0FFFF00A0
      FFFF00A0FFFF00A0FFFF00A0FFFF00A0FFFF00A0FFFF00A0FFFF00A0FFFF00A0
      FFFF00A0FFFF0082CFCF0040666600000000000000000000000000A0FFFF00A0
      FFFF0000000000000000000000000000000000000000000000002669457F4BD2
      8AFF48D189FF44D188FF41D088FF3DCF87FF3ACF86FF36CE85FF32CD84FF2ECD
      83FF2BCC82FF27CB81FF23CB80FF20CA7EFF1CC97DFF19C97CFF16C87BFF13C7
      7AFF10C779FF0EC678FF0BC577FF09C477FF07C476FF06C375FF05C274FF03C1
      73FF02C072FF005F387F00000000000000000000000000000000CCAC7CFFCCAC
      7CFFF0E6D5FFFCF9F2FFFCF9F2FFFCF9F2FFFCF9F2FFFCF9F2FFFCF9F2FFFCF9
      F2FFFCF9F2FFFCF9F2FFFCF9F2FFFCF9F2FFFCF9F2FFFCF9F2FFFCF9F2FFFCF9
      F2FFFCF9F2FFFCF9F2FFFCF9F2FFFCF9F2FFFCF9F2FFF0E6D5FFCCAC7CFFCCAC
      7CFF0000000000000000000000000000000000000000CCAC7CFFCCAC7CFFCCAC
      7CFFCCAC7CFFCCAC7CFFCCAC7CFFCCAC7CFFCCAC7CFFCCAC7CFFCCAC7CFFCCAC
      7CFF000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000253C3C005D
      93930090E4E400A1FFFF00A1FFFF00A1FFFF00A1FFFF00A1FFFF0095EDED0068
      A5A500314E4E0000000000000000000000000000000000000000000000000070
      B2B2000000000000000000000000000000000000000000000000000000004ED2
      8BFF4BD28AFF48D189FF44D188FF41D088FF3DCF87FF3ACF86FF36CE85FF32CD
      84FF2ECD83FF2BCC82FF27CB81FF23CB80FF20CA7EFF1CC97DFF19C97CFF16C8
      7BFF13C77AFF10C779FF0EC678FF0BC577FF09C477FF07C476FF06C375FF05C2
      74FF03C173FF0000000000000000000000000000000000000000CCAC7CFFCCAC
      7CFFCCAC7CFFCCAC7CFFCCAC7CFFCCAC7CFFCCAC7CFFCCAC7CFFCCAC7CFFCCAC
      7CFFCCAC7CFFCCAC7CFFCCAC7CFFCCAC7CFFCCAC7CFFCCAC7CFFCCAC7CFFCCAC
      7CFFCCAC7CFFCCAC7CFFCCAC7CFFCCAC7CFFCCAC7CFFCCAC7CFFCCAC7CFFCCAC
      7CFF0000000000000000000000000000000000000000CCAC7CFFC9AC80FCCCAC
      7CFFCCAC7CFFCCAC7CFFCCAC7CFFCCAC7CFFCCAC7CFFCCAC7CFFCCAC7CFFCCAC
      7CFF000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000D151500203333002439390020333300142121000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00002669457F4BD28AFF48D189FF44D188FF41D088FF3DCF87FF3ACF86FF36CE
      85FF32CD84FF2ECD83FF2BCC82FF27CB81FF23CB80FF20CA7EFF1CC97DFF19C9
      7CFF16C87BFF13C77AFF10C779FF0EC678FF0BC577FF09C477FF07C476FF0261
      3A7F000000000000000000000000000000000000000000000000CCAC7CFFCCAC
      7CFFCCAC7CFFCCAC7CFFCCAC7CFFCCAC7CFFCCAC7CFFCCAC7CFFCCAC7CFFCCAC
      7CFFCCAC7CFFCCAC7CFFCCAC7CFFCCAC7CFFCCAC7CFFCCAC7CFFCCAC7CFFCCAC
      7CFFCCAC7CFFCCAC7CFFCCAC7CFFCCAC7CFFCCAC7CFFCCAC7CFFCCAC7CFFCCAC
      7CFF00000000000000000000000000000000000000008D877C99CCAC7CFFCCAC
      7CFFCCAC7CFFCCAC7CFFCCAC7CFFCCAC7CFFCCAC7CFFCCAC7CFFCCAC7CFF8D87
      7C99000000000000000000000000000000000000000000000000000000000000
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
      0000005F387F01BF70FF00BE6FFF00BD6FFF00BC6EFF00BB6DFF00BA6CFF00B9
      6BFF00B86AFF00B769FF00B668FF00B567FF00B467FF00B366FF00B365FF00B2
      65FF00B164FF00B163FF00B063FF00AF62FF00AF62FF00AF62FF00AF62FF0057
      307F000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000003030617616F071F8599071F
      8599071F8599071F8599071F8599071F8599071F8599071F8599071F8599071F
      8599071F8599040E3C4500000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000440000
      0030000000060000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000000000000003C1
      73FF02C072FF01BF71FF01BF70FF00BE6FFF00BD6FFF00BC6EFF00BB6DFF00BA
      6CFF00B96BFF00B86AFF00B769FF00B668FF00B567FF00B467FF00B366FF00B3
      65FF00B265FF00B164FF00B163FF00B063FF00AF62FF00AF62FF00AF62FF00AF
      62FF00AF62FF0000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000208090927A6BD0D35E0FF0D35E0FF0D35
      E0FF0D35E0FF0D35E0FF0D35E0FF0D35E0FF0D35E0FF0D35E0FF0D35E0FF0D35
      E0FF0D35E0FF0D35E0FF061B6F7E000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000071F85990D35E0FF071F859900000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000071F85990D35E0FF071F8599000000000000
      0000000000000000000000000000000000000000000000000000000000452140
      5BE318354BCB050B124400000001000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000002613A7F05C2
      74FF03C173FF02C072FF01BF71FF01BF70FF00BE6FFF00BD6FFF00BC6EFF00BB
      6DFF00BA6CFF00B96BFF00B86AFF00B769FF00B668FF00B567FF00B467FF00B3
      66FF00B365FF00B265FF00B164FF00B163FF00B063FF00AF62FF00AF62FF00AF
      62FF00AF62FF0057307F00000000000000000000000000000000000000000000
      00000000000000000000000208090927A6BD0D35E0FF0D35E0FF0D35E0FF0D35
      E0FF0D35E0FF0D35E0FF0D35E0FF0D35E0FF0D35E0FF0D35E0FF0D35E0FF0D35
      E0FF0D35E0FF0D35E0FF0D35E0FF071A70810000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000D35E0FF0D35E0FF0D35E0FF0D35E0FF0D33D5F3000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000D35E0FF0D35E0FF0D35E0FF0D35E0FF0D35E0FF0000
      0000000000000000000000000000000000000000000000000000000000272642
      5CE4597EAFFF5394E5FE4086C9DB1A466D770000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000007C476FF06C3
      75FF05C274FF03C173FF02C072FF01BF71FF01BF70FF00BE6FFF00BD6FFF00BC
      6EFF00BB6DFF00BA6CFF00B96BFF00B86AFF00B769FF00B668FF00B567FF00B4
      67FF00B366FF00B365FF00B265FF00B164FF00B163FF00B063FF00AF62FF00AF
      62FF00AF62FF00AF62FF00000000000000000000000000000000000000000000
      000000000000000208090A26A2BA0D35E0FF0D35E0FF0D35E0FF0D35E0FF0D35
      E0FF0D35E0FF0D35E0FF0D35E0FF0D35E0FF0D35E0FF0D35E0FF0D35E0FF0D35
      E0FF0D35E0FF0D35E0FF0D35E0FF0D35E0FF071A708100000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000E36E1FF0E36E1FF0E36E1FF0E36E1FF0E36E1FF0E36E1FF0E36E1FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000E36E1FF0E36E1FF0E36E1FF0E36E1FF0E36E1FF0E36E1FF0E36
      E1FF000000000000000000000000000000000000000000000000000000092D49
      629E9CC2F3FFA9CAF6FF649DE8FF5493E5FF4D92E3FC2B6DAEC10C243B430000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000009C477FF07C4
      76FF06C375FF05C274FF03C173FF02C072FF01BF71FF01BF70FF00BE6FFF00BD
      6FFF00BC6EFF00BB6DFF00BA6CFF00B96BFF00B86AFF00B769FF00B668FF00B5
      67FF00B467FF00B366FF00B365FF00B265FF00B164FF00B163FF00B063FF00AF
      62FF00AF62FF00AF62FF00000000000000000000000000000000000000000000
      0000000208090A26A0B70E36E1FF0E36E1FF0E36E1FF0E36E1FF0E36E1FF0E36
      E1FF0E36E1FF0E36E1FF0E36E1FF0E36E1FF0E36E1FF0E36E1FF0E36E1FF0E36
      E1FF0E36E1FF0E36E1FF0E36E1FF0E36E1FF0E36E1FF081B7181000000000000
      0000000000000000000000000000000000000000000000000000000000000822
      87990E37E1FF0E37E1FF0E37E1FF0E37E1FF0E37E1FF0E37E1FF0E37E1FF0E37
      E1FF000000000000000000000000000000000000000000000000000000000000
      00000E37E1FF0E37E1FF0E37E1FF0E37E1FF0E37E1FF0E37E1FF0E37E1FF0E37
      E1FF082287990000000000000000000000000000000000000000000000000F19
      202382B1EEFFC9E0FCFFBED8FAFF85B2EEFF5493E5FF5493E5FF4E92E5FF007D
      E7FF000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000000BC577FF09C4
      77FF07C476FF06C375FF05C274FF03C173FF02C072FF01BF71FF01BF70FF00BE
      6FFF96EBC9FFD7FFEFFFD7FFEFFF00BA6CFF00B96BFF00B86AFF00B769FF00B6
      68FF00B567FF00B467FF00B366FF00B365FF00B265FF00B164FF00B163FF00B0
      63FF00AF62FF00AF62FF00000000000000000000000000000000000000000002
      08090A28A2B70E37E2FF0E37E2FF0E37E2FF0E37E2FF0E37E2FF0E37E2FF0E37
      E2FF0E37E2FF0E37E2FF0E37E2FF0E37E2FF0E37E2FF0E37E2FF0E37E2FF0E37
      E2FF0E37E2FF0E37E2FF0E37E2FF0E37E2FF0E37E2FF0E37E2FF081B71810000
      0000000000000000000000000000000000000000000000000000000000000F38
      E2FF0F38E2FF0F38E2FF0F38E2FF0F38E2FF0F38E2FF0F38E2FF0F38E2FF0F38
      E2FF0F38E2FF0000000000000000000000000000000000000000000000000F38
      E2FF0F38E2FF0F38E2FF0F38E2FF0F38E2FF0F38E2FF0F38E2FF0F38E2FF0F38
      E2FF0F38E2FF0000000000000000000000000000000000000000000000000000
      00005F9BE3F8BBD7F9FFD7E9FFFFCBE0FCFFA2C6F4FF5195E6FF209BEFFF038A
      EBFF007DE7FF0000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000000EC678FF0BC5
      77FF09C477FF07C476FF06C375FF05C274FF03C173FF02C072FF01BF71FF01BF
      70FFD9FFEFFFD9FFEFFFD9FFEFFFD9FFEFFF00BA6CFF00B96BFF00B86AFF00B7
      69FF00B668FF00B567FF00B467FF00B366FF00B365FF00B265FF00B164FF00B1
      63FF00B063FF00AF62FF00000000000000000000000000000000000208090A28
      A2B70F38E2FF0F38E2FF0F38E2FF0F38E2FF0F38E2FF0F38E2FF0F38E2FF0F38
      E2FF0F38E2FF0F38E2FF0F38E2FF0F38E2FF0F38E2FF0F38E2FF0F38E2FF0F38
      E2FF0F38E2FF0F38E2FF0F38E2FF0F38E2FF0F38E2FF0F38E2FF0F38E2FF081C
      7181000000000000000000000000000000000000000000000000000000000A22
      88990F39E3FF0F39E3FF0F39E3FF0F39E3FF0F39E3FF0F39E3FF0F39E3FF0F39
      E3FF0F39E3FF0F39E3FF000000000000000000000000000000000F39E3FF0F39
      E3FF0F39E3FF0F39E3FF0F39E3FF0F39E3FF0F39E3FF0F39E3FF0F39E3FF0F39
      E3FF0A2288990000000000000000000000000000000000000000000000000000
      0000538BC5D6A2C5F4FFD6E8FEFFD9EAFFFFCAE1FCFF71C9FAFF2CB2F7FF149D
      F1FF038AEBFF007DE7FF00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000010C779FF0EC6
      78FF0BC577FF09C477FF07C476FF06C375FF05C274FF03C173FF02C072FF01BF
      71FFDBFFF0FFDBFFF0FFDBFFF0FFDBFFF0FFDBFFF0FF00BA6CFF00B96BFF00B8
      6AFF00B769FF00B668FF00B567FF00B467FF00B366FF00B365FF00B265FF00B1
      64FF00B163FF00B063FF000000000000000000000000000208090A2AA2B70F3A
      E3FF0F3AE3FF0F3AE3FF0F3AE3FF0F3AE3FF0F3AE3FF0F3AE3FF0F3AE3FF0F3A
      E3FF0F3AE3FF0F3AE3FF0F3AE3FF0F3AE3FF0F3AE3FF0F3AE3FF0F3AE3FF0F3A
      E3FF0F3AE3FF0F3AE3FF0F3AE3FF0F3AE3FF0F3AE3FF0F3AE3FF0F3AE3FF0F3A
      E3FF081D72810000000000000000000000000000000000000000000000000000
      0000103BE3FF103BE3FF103BE3FF103BE3FF103BE3FF103BE3FF103BE3FF103B
      E3FF103BE3FF103BE3FF103BE3FF0000000000000000103BE3FF103BE3FF103B
      E3FF103BE3FF103BE3FF103BE3FF103BE3FF103BE3FF103BE3FF103BE3FF103B
      E3FF000000000000000000000000000000000000000000000000000000000000
      0000305E879477AAECFFCBE1FCFFD8EAFFFFC0E4FEFF5FD6FFFF45C6FCFF2CB2
      F7FF149DF1FF038AEBFF007DE7FF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000013C77AFF10C7
      79FF0EC678FF0BC577FF09C477FF07C476FF06C375FF05C274FF03C173FF02C0
      72FFDDFFF1FFDDFFF1FFDDFFF1FFDDFFF1FFDDFFF1FFDDFFF1FF00BA6CFF00B9
      6BFF00B86AFF00B769FF00B668FF00B567FF00B467FF00B366FF00B365FF00B2
      65FF00B164FF00B163FF00000000000000000000000009238293103BE4FF103B
      E4FF103BE4FF103BE4FF103BE4FF103BE4FF103BE4FF3458E9FFAAB9F9FFB9C6
      FBFF90A4F5FF1B44E5FF103BE4FF103BE4FF103BE4FF1B44E5FF90A4F5FFB9C6
      FBFFAAB9F9FF3458E9FF103BE4FF103BE4FF103BE4FF103BE4FF103BE4FF103B
      E4FF103BE4FF0411464E00000000000000000000000000000000000000000000
      000000000000103CE4FF103CE4FF103CE4FF103CE4FF103CE4FF103CE4FF103C
      E4FF103CE4FF103CE4FF103CE4FF103CE4FF103CE4FF103CE4FF103CE4FF103C
      E4FF103CE4FF103CE4FF103CE4FF103CE4FF103CE4FF103CE4FF103CE4FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000081825285493E5FFB6D3F8FFCEE7FEFFAAE6FFFF79E1FFFF5BD5FFFF45C6
      FCFF2CB2F7FF149DF1FF038AEBFF007DE7FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000016C87BFF13C7
      7AFF10C779FF0EC678FF0BC577FF09C477FF07C476FF06C375FF05C274FF03C1
      73FFE0FFF2FFE0FFF2FFE0FFF2FFE0FFF2FFE0FFF2FFE0FFF2FFE0FFF2FF00BA
      6CFF00B96BFF00B86AFF00B769FF00B668FF00B567FF00B467FF00B366FF00B3
      65FF00B265FF00B164FF0000000000000000000000001139D9F3113CE4FF113C
      E4FF113CE4FF113CE4FF113CE4FF113CE4FF113CE4FFB0BFF9FFD9E0FFFFD9E0
      FFFFD9E0FFFFADBCF9FF1B44E5FF113CE4FF1B44E5FFADBCF9FFD9E0FFFFD9E0
      FFFFD9E0FFFFB0BFF9FF113CE4FF113CE4FF113CE4FF113CE4FF113CE4FF113C
      E4FF113CE4FF0C2A9CAE00000000000000000000000000000000000000000000
      00000000000000000000113EE5FF113EE5FF113EE5FF113EE5FF113EE5FF113E
      E5FF113EE5FF113EE5FF113EE5FF113EE5FF113EE5FF113EE5FF113EE5FF113E
      E5FF113EE5FF113EE5FF113EE5FF113EE5FF113EE5FF113EE5FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000209CEDFF6DBDF4FF99DBFCFF9DE4FFFF95E4FFFF79E1FFFF5BD5
      FFFF45C6FCFF2CB2F7FF149DF1FF038AEBFF007DE7FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000019C97CFF16C8
      7BFF13C77AFF10C779FF0EC678FF0BC577FF09C477FF07C476FF06C375FF05C2
      74FFE2FFF3FFE2FFF3FFE2FFF3FFE2FFF3FFE2FFF3FFE2FFF3FFE2FFF3FFE2FF
      F3FF00BA6CFF00B96BFF00B86AFF00B769FF00B668FF00B567FF00B467FF00B3
      66FF00B365FF00B265FF000000000000000000000000113EE5FF113EE5FF113E
      E5FF113EE5FF113EE5FF113EE5FF113EE5FF113EE5FFBFCBFBFFDEE4FFFFDEE4
      FFFFDEE4FFFFDEE4FFFFAFBEF9FF3259E9FFAFBEF9FFDEE4FFFFDEE4FFFFDEE4
      FFFFDEE4FFFFBFCBFBFF113EE5FF113EE5FF113EE5FF113EE5FF113EE5FF113E
      E5FF113EE5FF0D2FAFC300000000000000000000000000000000000000000000
      00000000000000000000000000001240E6FF1240E6FF1240E6FF1240E6FF1240
      E6FF1240E6FF1240E6FF1240E6FF1240E6FF1240E6FF1240E6FF1240E6FF1240
      E6FF1240E6FF1240E6FF1240E6FF1240E6FF1240E6FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000209CEDFF55BAF4FF88D7FBFF9DE4FFFF95E4FFFF79E1
      FFFF5BD5FFFF45C6FCFF2CB2F7FF149DF1FF038AEBFF007DE7FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000001CC97DFF19C9
      7CFF16C87BFF13C77AFF10C779FF0EC678FF0BC577FF09C477FF07C476FF06C3
      75FFE5FFF4FFE5FFF4FFE5FFF4FFE5FFF4FFE5FFF4FFE5FFF4FFE5FFF4FFE5FF
      F4FFE5FFF4FF00BA6CFF00B96BFF00B86AFF00B769FF00B668FF00B567FF00B4
      67FF00B366FF00B365FF000000000000000000000000123FE6FF123FE6FF123F
      E6FF123FE6FF123FE6FF123FE6FF123FE6FF123FE6FF4A6CEDFFDCE2FEFFE3E8
      FFFFE3E8FFFFE3E8FFFFE3E8FFFFD4DBFDFFE3E8FFFFE3E8FFFFE3E8FFFFE3E8
      FFFFDCE2FEFF4A6CEDFF123FE6FF123FE6FF123FE6FF123FE6FF123FE6FF123F
      E6FF123FE6FF0F30AFC300000000000000000000000000000000000000000000
      0000000000000000000000000000000000001342E7FF1342E7FF1342E7FF1342
      E7FF1342E7FF1342E7FF1342E7FF1342E7FF1342E7FF1342E7FF1342E7FF1342
      E7FF1342E7FF1342E7FF1342E7FF1342E7FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000209CEDFF55BAF4FF88D7FBFF9DE4FFFF95E4
      FFFF79E1FFFF5BD5FFFF45C6FCFF2CB2F7FF149DF1FF038AEBFF007DE7FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000020CA7EFF1CC9
      7DFF19C97CFF16C87BFF13C77AFF10C779FF0EC678FF0BC577FF09C477FF07C4
      76FFE8FFF5FFE8FFF5FFE8FFF5FFE8FFF5FFE8FFF5FFE8FFF5FFE8FFF5FFE8FF
      F5FFE8FFF5FFE8FFF5FF00BA6CFF00B96BFF00B86AFF00B769FF00B668FF00B5
      67FF00B467FF00B366FF0000000000000000000000001341E7FF1341E7FF1341
      E7FF1341E7FF1341E7FF1341E7FF1341E7FF1341E7FF1341E7FF4E70EEFFE4E9
      FFFFE8ECFFFFE7EBFFFFE8ECFFFFE8ECFFFFE8ECFFFFE8ECFFFFE8ECFFFFE4E9
      FFFF4E70EEFF1341E7FF1341E7FF1341E7FF1341E7FF1341E7FF1341E7FF1341
      E7FF1341E7FF0F31B0C300000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000001443E8FF1443E8FF1443
      E8FF1443E8FF1443E8FF1443E8FF1443E8FF1443E8FF1443E8FF1443E8FF1443
      E8FF1443E8FF1443E8FF1443E8FF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000209CEDFF55BAF4FF88D7FBFF9DE4
      FFFF95E4FFFF79E1FFFF5BD5FFFF45C6FCFF2CB2F7FF149DF1FF038AEBFF007D
      E7FF000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000023CB80FF20CA
      7EFF1CC97DFF19C97CFF16C87BFF13C77AFF10C779FF0EC678FF0BC577FF09C4
      77FFEAFFF7FFEAFFF7FFEAFFF7FFEAFFF7FFEAFFF7FFEAFFF7FFEAFFF7FFEAFF
      F7FFEAFFF7FFEAFFF7FFEAFFF7FF00BA6CFF00B96BFF00B86AFF00B769FF00B6
      68FF00B567FF00B467FF0000000000000000000000001343E8FF1343E8FF1343
      E8FF1343E8FF1343E8FF1343E8FF1343E8FF1343E8FF1343E8FF1343E8FF5174
      EFFFDFE5FDFFEAEDFFFFECEFFFFFEDF0FFFFEDF0FFFFEDF0FFFFDFE5FDFF5174
      EFFF1343E8FF1343E8FF1343E8FF1343E8FF1343E8FF1343E8FF1343E8FF1343
      E8FF1343E8FF0F33B0C300000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000001445E9FF1445
      E9FF1445E9FF1445E9FF1445E9FF1445E9FF1445E9FF1445E9FF1445E9FF1445
      E9FF1445E9FF1445E9FF00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000209CEDFF55BAF4FF88D7
      FBFF9DE4FFFF95E4FFFF79E1FFFF5BD5FFFF45C6FCFF2CB2F7FF149DF1FF038A
      EBFF007DE7FF0000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000027CB81FF23CB
      80FF20CA7EFF1CC97DFF19C97CFF16C87BFF13C77AFF10C779FF0EC678FF0BC5
      77FFEDFFF8FFEDFFF8FFEDFFF8FFEDFFF8FFEDFFF8FFEDFFF8FFEDFFF8FFEDFF
      F8FFEDFFF8FFEDFFF8FFEDFFF8FF00BB6DFF00BA6CFF00B96BFF00B86AFF00B7
      69FF00B668FF00B567FF0000000000000000000000001445E9FF1445E9FF1445
      E9FF1445E9FF1445E9FF1445E9FF1445E9FF1445E9FF1445E9FF1445E9FF1445
      E9FF7694F3FFF1F4FFFFF1F4FFFFF1F4FFFFF1F4FFFFF1F4FFFF7694F3FF1445
      E9FF1445E9FF1445E9FF1445E9FF1445E9FF1445E9FF1445E9FF1445E9FF1445
      E9FF1445E9FF0F36B2C300000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000001547EAFF1547
      EAFF1547EAFF1547EAFF1547EAFF1547EAFF1547EAFF1547EAFF1547EAFF1547
      EAFF1547EAFF1547EAFF00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000209CEDFF55BA
      F4FF88D7FBFF9DE4FFFF95E4FFFF79E1FFFF5BD5FFFF45C6FCFF2CB2F7FF149D
      F1FF038AEBFF007DE7FF00000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000002BCC82FF27CB
      81FF23CB80FF20CA7EFF1CC97DFF19C97CFF16C87BFF13C77AFF10C779FF0EC6
      78FFF0FFF9FFF0FFF9FFF0FFF9FFF0FFF9FFF0FFF9FFF0FFF9FFF0FFF9FFF0FF
      F9FFF0FFF9FFF0FFF9FF00BD6FFF00BC6EFF00BB6DFF00BA6CFF00B96BFF00B8
      6AFF00B769FF00B668FF0000000000000000000000001546EAFF1546EAFF1546
      EAFF1546EAFF1546EAFF1546EAFF1546EAFF1546EAFF1546EAFF1546EAFF5578
      F0FFE6EBFEFFF2F4FFFFF4F6FFFFF5F7FFFFF5F7FFFFF5F7FFFFE6EBFEFF5578
      F0FF1546EAFF1546EAFF1546EAFF1546EAFF1546EAFF1546EAFF1546EAFF1546
      EAFF1546EAFF1036B3C300000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000001649EBFF1649EBFF1649
      EBFF1649EBFF1649EBFF1649EBFF1649EBFF1649EBFF1649EBFF1649EBFF1649
      EBFF1649EBFF1649EBFF1649EBFF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000209C
      EDFF55BAF4FF88D7FBFF9DE4FFFF95E4FFFF79E1FFFF5BD5FFFF45C6FCFF2CB2
      F7FF149DF1FF038AEBFF007DE7FF000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000002ECD83FF2BCC
      82FF27CB81FF23CB80FF20CA7EFF1CC97DFF19C97CFF16C87BFF13C77AFF10C7
      79FFF3FFFAFFF3FFFAFFF3FFFAFFF3FFFAFFF3FFFAFFF3FFFAFFF3FFFAFFF3FF
      FAFFF3FFFAFF01BF70FF00BE6FFF00BD6FFF00BC6EFF00BB6DFF00BA6CFF00B9
      6BFF00B86AFF00B769FF0000000000000000000000001648EBFF1648EBFF1648
      EBFF1648EBFF1648EBFF1648EBFF1648EBFF1648EBFF1648EBFF5579F1FFF5F7
      FFFFF9FAFFFFF8F9FFFFF9FAFFFFF9FAFFFFF9FAFFFFF9FAFFFFF9FAFFFFF5F7
      FFFF5579F1FF1648EBFF1648EBFF1648EBFF1648EBFF1648EBFF1648EBFF1648
      EBFF1648EBFF1237B3C300000000000000000000000000000000000000000000
      000000000000000000000000000000000000174CEDFF174CEDFF174CEDFF174C
      EDFF174CEDFF174CEDFF174CEDFF174CEDFF174CEDFF174CEDFF174CEDFF174C
      EDFF174CEDFF174CEDFF174CEDFF174CEDFF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000209CEDFF55BAF4FF88D7FBFF9DE4FFFF95E4FFFF79E1FFFF5BD5FFFF45C6
      FCFF2CB2F7FF149DF1FF038AEBFF007DE7FF0000000000000000000000000000
      000000000000000000000000000000000000000000000000000032CD84FF2ECD
      83FF2BCC82FF27CB81FF23CB80FF20CA7EFF1CC97DFF19C97CFF16C87BFF13C7
      7AFFF5FFFBFFF5FFFBFFF5FFFBFFF5FFFBFFF5FFFBFFF5FFFBFFF5FFFBFFF5FF
      FBFF02C072FF01BF71FF01BF70FF00BE6FFF00BD6FFF00BC6EFF00BB6DFF00BA
      6CFF00B96BFF00B86AFF000000000000000000000000164AECFF164AECFF164A
      ECFF164AECFF164AECFF164AECFF164AECFF164AECFF547AF1FFF4F7FEFFFCFD
      FFFFFCFDFFFFFCFDFFFFFCFDFFFFEBF0FEFFFCFDFFFFFCFDFFFFFCFDFFFFFCFD
      FFFFF4F7FEFF547AF1FF164AECFF164AECFF164AECFF164AECFF164AECFF164A
      ECFF164AECFF1239B3C300000000000000000000000000000000000000000000
      0000000000000000000000000000184EEEFF184EEEFF184EEEFF184EEEFF184E
      EEFF184EEEFF184EEEFF184EEEFF184EEEFF184EEEFF184EEEFF184EEEFF184E
      EEFF184EEEFF184EEEFF184EEEFF184EEEFF184EEEFF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000209CEDFF55BAF4FF88D7FBFF9DE4FFFF95E4FFFF79E1FFFF5BD5
      FFFF45C6FCFF2CB2F7FF149DF1FF038AEBFF007DE7FF00000000000000000000
      000000000000000000000000000000000000000000000000000036CE85FF32CD
      84FF2ECD83FF2BCC82FF27CB81FF23CB80FF20CA7EFF1CC97DFF19C97CFF16C8
      7BFFF8FFFCFFF8FFFCFFF8FFFCFFF8FFFCFFF8FFFCFFF8FFFCFFF8FFFCFF05C2
      74FF03C173FF02C072FF01BF71FF01BF70FF00BE6FFF00BD6FFF00BC6EFF00BB
      6DFF00BA6CFF00B96BFF000000000000000000000000174CEDFF174CEDFF174C
      EDFF174CEDFF174CEDFF174CEDFF174CEDFF174CEDFFDCE4FCFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFCAD6FBFF3C69F0FFCAD6FBFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFDCE4FCFF174CEDFF174CEDFF174CEDFF174CEDFF174CEDFF174C
      EDFF174CEDFF123AB5C300000000000000000000000000000000000000000000
      000000000000000000001950EFFF1950EFFF1950EFFF1950EFFF1950EFFF1950
      EFFF1950EFFF1950EFFF1950EFFF1950EFFF1950EFFF1950EFFF1950EFFF1950
      EFFF1950EFFF1950EFFF1950EFFF1950EFFF1950EFFF1950EFFF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000209CEDFF55BAF4FF88D7FBFF9DE4FFFF95E4FFFF79E1
      FFFF5BD5FFFF45C6FCFF2CB2F7FF149DF1FF611CDDFF5400D5FF000000000000
      00000000000000000000000000000000000000000000000000003ACF86FF36CE
      85FF32CD84FF2ECD83FF2BCC82FF27CB81FF23CB80FF20CA7EFF1CC97DFF19C9
      7CFFFAFFFDFFFAFFFDFFFAFFFDFFFAFFFDFFFAFFFDFFFAFFFDFF07C476FF06C3
      75FF05C274FF03C173FF02C072FF01BF71FF01BF70FF00BE6FFF00BD6FFF00BC
      6EFF00BB6DFF00BA6CFF000000000000000000000000184BE5F6184EEEFF184E
      EEFF184EEEFF184EEEFF184EEEFF184EEEFF184EEEFFD0DBFCFFFFFFFFFFFFFF
      FFFFFFFFFFFFCCD8FBFF2457EFFF184EEEFF2457EFFFCCD8FBFFFFFFFFFFFFFF
      FFFFFFFFFFFFD0DBFCFF184EEEFF184EEEFF184EEEFF184EEEFF184EEEFF184E
      EEFF184EEEFF1138AAB700000000000000000000000000000000000000000000
      0000000000001B53F1FF1B53F1FF1B53F1FF1B53F1FF1B53F1FF1B53F1FF1B53
      F1FF1B53F1FF1B53F1FF1B53F1FF1B53F1FF1B53F1FF1B53F1FF1B53F1FF1B53
      F1FF1B53F1FF1B53F1FF1B53F1FF1B53F1FF1B53F1FF1B53F1FF1B53F1FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000209CEDFF55BAF4FF88D7FBFF9DE4FFFF95E4
      FFFF79E1FFFF5BD5FFFF45C6FCFF8263F0FF7547E9FF611CDDFF5400D5FF0000
      00000000000000000000000000000000000000000000000000003DCF87FF3ACF
      86FF36CE85FF32CD84FF2ECD83FF2BCC82FF27CB81FF23CB80FF20CA7EFF1CC9
      7DFFFCFFFEFFFCFFFEFFFCFFFEFFFCFFFEFFFCFFFEFF0BC577FF09C477FF07C4
      76FF06C375FF05C274FF03C173FF02C072FF01BF71FF01BF70FF00BE6FFF00BD
      6FFF00BC6EFF00BB6DFF000000000000000000000000143CB4C01950EFFF1950
      EFFF1950EFFF1950EFFF1950EFFF1950EFFF1950EFFF426FF2FFCCD8FBFFDEE6
      FDFFAEC2F9FF265AF0FF1950EFFF1950EFFF1950EFFF265AF0FFAEC2F9FFDEE6
      FDFFCCD8FBFF426FF2FF1950EFFF1950EFFF1950EFFF1950EFFF1950EFFF1950
      EFFF1950EFFF0C27767E00000000000000000000000000000000000000000000
      00001D58F3FF1D58F3FF1D58F3FF1D58F3FF1D58F3FF1D58F3FF1D58F3FF1D58
      F3FF1D58F3FF1D58F3FF1D58F3FF00000000000000001D58F3FF1D58F3FF1D58
      F3FF1D58F3FF1D58F3FF1D58F3FF1D58F3FF1D58F3FF1D58F3FF1D58F3FF1D58
      F3FF000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000209CEDFF55BAF4FF88D7FBFF9DE4
      FFFF95E4FFFF79E1FFFF9286F9FF8B75F5FF8263F0FF7547E9FF611CDDFF5400
      D5FF00000000000000000000000000000000000000000000000041D088FF3DCF
      87FF3ACF86FF36CE85FF32CD84FF2ECD83FF2BCC82FF27CB81FF23CB80FF20CA
      7EFFFEFFFEFFFEFFFEFFFEFFFEFFFEFFFEFF10C779FF0EC678FF0BC577FF09C4
      77FF07C476FF06C375FF05C274FF03C173FF02C072FF01BF71FF01BF70FF00BE
      6FFF00BD6FFF00BC6EFF000000000000000000000000050F2D30194DE1F01A52
      F0FF1A52F0FF1A52F0FF1A52F0FF1A52F0FF1A52F0FF1A52F0FF1A52F0FF1A52
      F0FF1A52F0FF1A52F0FF1A52F0FF1A52F0FF1A52F0FF1A52F0FF1A52F0FF1A52
      F0FF1A52F0FF1A52F0FF1A52F0FF1A52F0FF1A52F0FF1A52F0FF1A52F0FF1A52
      F0FF1644C5D200030B0C00000000000000000000000000000000000000001337
      94991F5CF6FF1F5CF6FF1F5CF6FF1F5CF6FF1F5CF6FF1F5CF6FF1F5CF6FF1F5C
      F6FF1F5CF6FF1F5CF6FF000000000000000000000000000000001F5CF6FF1F5C
      F6FF1F5CF6FF1F5CF6FF1F5CF6FF1F5CF6FF1F5CF6FF1F5CF6FF1F5CF6FF1F5C
      F6FF133794990000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000209CEDFF55BAF4FF88D7
      FBFF9DE4FFFF9A99FFFF9792FDFF9286F9FF8B75F5FF8263F0FF7547E9FF611C
      DDFF15003540000000000000000000000000000000000000000044D188FF41D0
      88FF3DCF87FF3ACF86FF36CE85FF32CD84FF2ECD83FF2BCC82FF27CB81FF23CB
      80FFBCEFD8FFFFFFFFFFFFFFFFFF16C87BFF13C77AFF10C779FF0EC678FF0BC5
      77FF09C477FF07C476FF06C375FF05C274FF03C173FF02C072FF01BF71FF01BF
      70FF00BE6FFF00BD6FFF00000000000000000000000000000000051233361B52
      E4F01C57F3FF1C57F3FF1C57F3FF1C57F3FF1C57F3FF1C57F3FF1C57F3FF1C57
      F3FF1C57F3FF1C57F3FF1C57F3FF1C57F3FF1C57F3FF1C57F3FF1C57F3FF1C57
      F3FF1C57F3FF1C57F3FF1C57F3FF1C57F3FF1C57F3FF1C57F3FF1C57F3FF1846
      C5CF010614150000000000000000000000000000000000000000000000002061
      F8FF2061F8FF2061F8FF2061F8FF2061F8FF2061F8FF2061F8FF2061F8FF2061
      F8FF2061F8FF0000000000000000000000000000000000000000000000002061
      F8FF2061F8FF2061F8FF2061F8FF2061F8FF2061F8FF2061F8FF2061F8FF2061
      F8FF2061F8FF0000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000209CEDFF55BA
      F4FF958DFBFF9B9AFFFF9A99FFFF9792FDFF9286F9FF8B75F5FF8263F0FF7547
      E9FF19073740000000000000000000000000000000000000000048D189FF44D1
      88FF41D088FF3DCF87FF3ACF86FF36CE85FF32CD84FF2ECD83FF2BCC82FF27CB
      81FF23CB80FF20CA7EFF1CC97DFF19C97CFF16C87BFF13C77AFF10C779FF0EC6
      78FF0BC577FF09C477FF07C476FF06C375FF05C274FF03C173FF02C072FF01BF
      71FF01BF70FF00BE6FFF00000000000000000000000000000000000000000511
      31331C56E3ED1E5BF5FF1E5BF5FF1E5BF5FF1E5BF5FF1E5BF5FF1E5BF5FF1E5B
      F5FF1E5BF5FF1E5BF5FF1E5BF5FF1E5BF5FF1E5BF5FF1E5BF5FF1E5BF5FF1E5B
      F5FF1E5BF5FF1E5BF5FF1E5BF5FF1E5BF5FF1E5BF5FF1E5BF5FF194AC6CF0207
      141500000000000000000000000000000000000000000000000000000000143C
      96992265FAFF2265FAFF2265FAFF2265FAFF2265FAFF2265FAFF2265FAFF2265
      FAFF000000000000000000000000000000000000000000000000000000000000
      00002265FAFF2265FAFF2265FAFF2265FAFF2265FAFF2265FAFF2265FAFF2265
      FAFF143C96990000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000007950
      EBFF8971F4FF958DFBFF9B9AFFFF9A99FFFF9792FDFF9286F9FF8B75F5FF8263
      F0FF0000000000000000000000000000000000000000000000004BD28AFF48D1
      89FF44D188FF41D088FF3DCF87FF3ACF86FF36CE85FF32CD84FF2ECD83FF2BCC
      82FF27CB81FF23CB80FF20CA7EFF1CC97DFF19C97CFF16C87BFF13C77AFF10C7
      79FF0EC678FF0BC577FF09C477FF07C476FF06C375FF05C274FF03C173FF02C0
      72FF01BF71FF01BF70FF00000000000000000000000000000000000000000000
      0000061231331E58E5ED205FF7FF205FF7FF205FF7FF205FF7FF205FF7FF205F
      F7FF205FF7FF205FF7FF205FF7FF205FF7FF205FF7FF205FF7FF205FF7FF205F
      F7FF205FF7FF205FF7FF205FF7FF205FF7FF205FF7FF1A4CC6CC010611120000
      0000000000000000000000000000000000000000000000000000000000000000
      00002468FCFF2468FCFF2468FCFF2468FCFF2468FCFF2468FCFF2468FCFF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000002468FCFF2468FCFF2468FCFF2468FCFF2468FCFF2468FCFF2468
      FCFF000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00007950EBFF8971F4FF958DFBFF9B9AFFFF9A99FFFF9792FDFF9286F9FF0000
      00000000000000000000000000000000000000000000000000002669457F4BD2
      8AFF48D189FF44D188FF41D088FF3DCF87FF3ACF86FF36CE85FF32CD84FF2ECD
      83FF2BCC82FF27CB81FF23CB80FF20CA7EFF1CC97DFF19C97CFF16C87BFF13C7
      7AFF10C779FF0EC678FF0BC577FF09C477FF07C476FF06C375FF05C274FF03C1
      73FF02C072FF005F387F00000000000000000000000000000000000000000000
      000000000000061332331F5BE7ED2162F9FF2162F9FF2162F9FF2162F9FF2162
      F9FF2162F9FF2162F9FF2162F9FF2162F9FF2162F9FF2162F9FF2162F9FF2162
      F9FF2162F9FF2162F9FF2162F9FF2162F9FF1B4EC7CC01061212000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000256BFEFF256BFEFF256BFEFF256BFEFF256BFEFF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000001C53C2C3256BFEFF256BFEFF256BFEFF256BFEFF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000007950EBFF8971F4FF958DFBFF9B9AFFFF9A99FFFF000000000000
      0000000000000000000000000000000000000000000000000000000000004ED2
      8BFF4BD28AFF48D189FF44D188FF41D088FF3DCF87FF3ACF86FF36CE85FF32CD
      84FF2ECD83FF2BCC82FF27CB81FF23CB80FF20CA7EFF1CC97DFF19C97CFF16C8
      7BFF13C77AFF10C779FF0EC678FF0BC577FF09C477FF07C476FF06C375FF05C2
      74FF03C173FF0000000000000000000000000000000000000000000000000000
      00000000000000000000061432332160ECF02366FBFF2366FBFF2366FBFF2366
      FBFF2366FBFF2366FBFF2366FBFF2366FBFF2366FBFF2366FBFF2366FBFF2366
      FBFF2366FBFF2366FBFF2366FBFF1C52C8CC0306121200000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000016419999266DFFFF1641999900000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000016419999266DFFFF16419999000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000007950EBFF8971F4FF958DFBFF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00002669457F4BD28AFF48D189FF44D188FF41D088FF3DCF87FF3ACF86FF36CE
      85FF32CD84FF2ECD83FF2BCC82FF27CB81FF23CB80FF20CA7EFF1CC97DFF19C9
      7CFF16C87BFF13C77AFF10C779FF0EC678FF0BC577FF09C477FF07C476FF0261
      3A7F000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000061433332263EEF02469FDFF2469FDFF2469
      FDFF2469FDFF2469FDFF2469FDFF2469FDFF2469FDFF2469FDFF2469FDFF2469
      FDFF2469FDFF2469FDFF1E54CACC030612120000000000000000000000000000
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
      00000000000000000000000000000000000005112A2A1E53C5C6256BFEFF256B
      FEFF256BFEFF256BFEFF256BFEFF256BFEFF256BFEFF256BFEFF256BFEFF256B
      FEFF256AFBFC1844A0A201050F0F000000000000000000000000000000000000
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
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000424D3E000000000000003E000000
      2800000080000000E00000000100010000000000000E00000000000000000000
      000000000000000000000000FFFFFF00FFFFFFFF000000000000000000000000
      FFFFFFFF000000000000000000000000F000000F000000000000000000000000
      E0000007000000000000000000000000C0000003000000000000000000000000
      C0000003000000000000000000000000C0000003000000000000000000000000
      C0000003000000000000000000000000C0000003000000000000000000000000
      C0000003000000000000000000000000C0000003000000000000000000000000
      C0000003000000000000000000000000C0000003000000000000000000000000
      C0000003000000000000000000000000C0000003000000000000000000000000
      C0000003000000000000000000000000C0000003000000000000000000000000
      C0000003000000000000000000000000C0000003000000000000000000000000
      C0000003000000000000000000000000C0000003000000000000000000000000
      C0000003000000000000000000000000C0000003000000000000000000000000
      C0000003000000000000000000000000C0000003000000000000000000000000
      C0000003000000000000000000000000C0000003000000000000000000000000
      C0000003000000000000000000000000E0000007000000000000000000000000
      F000000F000000000000000000000000FFFFFFFF000000000000000000000000
      FFFFFFFF000000000000000000000000FFFFFFFFFFC003FF00000000FFFFFFFF
      FFFFFFFFFF0000FF00000000FFFFFFFFF0000FFFFC00003F00000000FC00003F
      F00007FFF800001F00000000FC00003FF00003FFF000000F00000000FC00003F
      F00001FFE000000700000000FC00003FF00000FFC000000300000000FC00003F
      F000007FC000000300000000FC00003FF000003F8000000100000000FC00003F
      F000003F8000000100000000FC00003FF000003F0000000000000000FC00003F
      F000003F0000000000000000FC00003FF000003F0000000000000000FC00003F
      F000003F0000000000000000FC00003FF000003F0000000000000000FC00003F
      F000003F0000000000000000DC00003BF000003F0000000000000000CC000033
      F000003F0000000000000000C4000023F000003F0000000000000000E0000007
      F000003F0000000000000000F000000FF000003F0000000000000000F800001F
      F000003F0000000000000000FC00001FF000003F8000000100000000FE00001F
      F000003F8000000100000000FF00001FF000003FC000000300000000FF80001F
      F000003FC000000300000000FFC0001FF000003FE000000700000000FFE0001F
      F000003FF000000F00000000FFF00FFFF000003FF800001F00000000FFF81FFF
      F000003FFC00003F00000000FFFC3FFFFFFFFFFFFF0000FF00000000FFFE7FFF
      FFFFFFFFFFC003FF00000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF800001FFF8001FF
      FFFFFFFFFFFFFFFFF000000FFF8001FFFFFFFFFFFFFFFFFFF000000FFF8001FF
      C0000003C0000003F000000FFF8001FFC0000003C0000003F000000FFF8001FF
      C0000003C0000003F000000FFF8001FFC0000003C0000003F000000FFF8001FF
      C0000003C0000003F000000FFF8001FFC0000003C0000003F000000FFF8001FF
      C0000003C0000003F000000FFF8001FFC0000003C0000003F000000FFF8001FF
      C0000003C0000003F000000FFF8001FFC0000003C0000003F000000FFF8001FF
      C0000003C0000003F000000FFF8001FFC0000003C0000003F000000FFF8001FF
      C0000003C0000003F000000FE0000007C0000003C0000003F000000FE0000007
      C0000003C0000003F000000FF000000FC0000003C0000003F000000FF800001F
      C0000003C0000003F000000FFC00003FC0000003C0000003F000000FFE00007F
      8000000180000001F000000FFF0000FF8000000180000001F000000FFF8001FF
      8000000180000001F000000FFFC003FFC0000003C0000003F000000FFFE007FF
      FFFFFFFFFFFFFFFFF000000FFFF00FFFFFFFFFFFFFFFFFFFF000000FFFF81FFF
      FFFFFFFFFFFFFFFFF800001FFFFC3FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE7FFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF800F801FFFFFFFFF
      F1FFFFFFF1FFFFFF800F801FF000000FF1FFFFFFF1FFFFFF800FE05FE0000007
      F1FFFFFFF1FFFFFF800FE07FC0000007F1FFFFFFF1FFFFFF80080001C0000007
      F1FFFFFFF1FFFFFF80080001C0000007F1FFFFFFF1FFFFFF80080001C0000007
      F1FFE0FFF1FFE0FF80080001C0000007F1FF803FF1FF803F80080001C0000007
      F1FE001FF1FE001F80080001C0000007F1FC001FF1FC001F80080001C0000007
      F060001FF060001F80080001C0000007F000001FF000001F80080001C0000007
      F000001FF000001F80080001C0000007F000001FF000001F80080001C0000007
      F000001FF000001F80080001C0000007F000001FF000001F80080001C0000007
      F000001FF000001F80080001C0000007F000001FF000001F80080001C0000007
      F000001FF000001F800FFFFFC000000FF000001FF000001F800FFFFFC000001F
      F000001FF000001F800FFFFFC000003FF000001FF000001F800FFFFFC000003F
      F000001FF000001F800FFFFFC000007FF0001F1FF0001F1F800FFFFFC007FFFF
      F0007FDFF0007FDF800FFFFFC007FFFFF000FFFFF000FFFF800FFFFFC007FFFF
      F801FFFFF801FFFF800FFFFFC007FFFFFF9FFFFFFF9FFFFFFFFFFFFFE00FFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0FF000000FFFFFFFFFFFFFFFFF
      FFFFFE07E0000007FF001FFFFC00007FFFFFFC03C0000003FF000FFFFC00007F
      FFFFF803C0000003FF0007FFFC00007FFFFFF003C0000003FF0003FFF800007F
      FFE1E003C0000003FF0001FFF800007FFE000007C0000003FF0001FFF800007F
      F800000FC0000003C0000007F800007FF000001FC0000003C0000007F800007F
      E000003FC0000003C0000007F800007FE000007FC0000003C0000007F800007F
      C00000FFC0000003C0000007F800007FC00000FFC0000003C0000007F800007F
      800000FFC0000003C0000007F800007F800000FFC0000003C0000007F800007F
      8000007FC0000003C0000007F800007F8000007FC0000003C0000007F800007F
      8000007FC0000003C0000007F800007F8000007FC0000003C0000007F800007F
      800000FFC0000003C0000007FC00007F800000FFC0000003C0000007FC00007F
      800000FFC0000003C0000007FC00007FC00001FFC0000003FF0001FFF800003F
      C00001FFC0000003FF0001FFF800003FE00003FFC0000003FF0001FFF800003F
      F00007FFC0000003FF0001FFFFF01FFFF8000FFFE0000007FF0001FFFFF01FFF
      FC001FFFF000000FFF0001FFFFF01FFFFF807FFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFF0003FF800F801FFFF83FFF
      E0000007FF0003FF800F801FFFC007FFC0000003FF0003FF800FE05FFF0001FF
      C0000003FFF03FFF800FE07FFE0000FFC0000003FFF03FFF80080001FC00003F
      C0000003FFF03FFF80080001F800003FC0000003C000000F80080001F000001F
      C0000003C000000F80080001F000000FC0000003C000000F80080001E000000F
      C0000003C000000F80080001E003800FC0000003C000000F80080001E00FE007
      C0000003C000000F80080001C00FFE07C0000003C000000F80080001C01FFFFF
      C0000003C000000F80080001C01FFFFFC0000003C000000F80080001C01F000F
      C0000003C000000F80080001C00F800FC0000003C000000F80080001E00FC00F
      C0000003C000000F80080001E003800FC0000003C000000F80080001E000000F
      C0000003C000000F800FFFFFF000000FC0000003C000000F800FFFFFF000000F
      C0000003C000000F800FFFFFF800000FC0000003C000000F800FFFFFFC00000F
      C0000003C000000F800FFFFFFE00008FC0000003C000000F800FFFFFFF0001CF
      C0000003C000000F800FFFFFFFC007EFE0000007C000000F800FFFFFFFF83FFF
      F000000FC000000F800FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF00000000FFFFFFFFFFFFFFFFFFFFFFFF
      00000000FFFFFFFFFFFFFFFFFFFFFFFF00000000F000000FFF0003FFFFFFFFFF
      00000000E0000007FE0001FFFC7FFE3F00000000C0000003FC0000FFF83FFC1F
      00000000C0000003F800007FF01FF80F00000000C0000003F000003FE00FF007
      00000000C0000003E000001FE007E00700000000C0000003C000000FE003C007
      00000000C000000380000007F001800F00000000C000000380000003F800001F
      00000000C000000380000003FC00003F00000000C000000380000003FE00007F
      00000000C000000380000003FF0000FF00000000C000000380000003FF8001FF
      00000000C000000380000003FFC003FF00000000C000000380000003FFC003FF
      00000000C000000380000003FF8001FF00000000C000000380000003FF0000FF
      00000000C000000380000003FE00007F00000000C000000380000003FC00003F
      00000000C000000380000003F800001F00000000C000000380000003F001800F
      00000000C000000380000003E003C00700000000C0000003C0000007E007E007
      00000000C0000003E000000FE00FF00700000000C0000003F000001FF01FF80F
      00000000C0000003F800003FF83FFC1F00000000E0000007FC00007FFC7FFE3F
      00000000F000000FFE0000FFFFFFFFFF00000000FFFFFFFFFF0001FFFFFFFFFF
      00000000FFFFFFFFFFFFFFFFFFFFFFFF00000000000000000000000000000000
      000000000000}
  end
  object FDGUIxWaitCursor1: TFDGUIxWaitCursor
    Provider = 'Forms'
    Left = 304
    Top = 88
  end
  object FDConnection1: TFDConnection
    Params.Strings = (
      'DriverID=FB'
      'User_Name=sysdba'
      'Password=masterkey'
      'CharacterSet=UTF8')
    LoginPrompt = False
    Left = 408
    Top = 88
  end
  object FDTransaction1: TFDTransaction
    Connection = FDConnection1
    Left = 500
    Top = 89
  end
  object il1: TImageList
    ColorDepth = cd32Bit
    Left = 80
    Top = 80
    Bitmap = {
      494C01010B00C800AC0110001000FFFFFFFF2110FFFFFFFFFFFFFFFF424D3600
      0000000000003600000028000000400000003000000001002000000000000030
      0000000000000000000000000000000000000000000000000000000000000000
      000001011F650000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000002024FF80000257600000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000002024FF8020251FD0000236F000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000063829300AFE9FF00AF
      E9FF00AFE9FF00AFE9FF00AFE9FF00AFE9FF00AFE9FF00AFE9FF00AFE9FF00AF
      E9FF00AFE9FF00AFE9FF00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000002024EF4020251FF020251FF000024740000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000A6D7FF00A6D7FF0BB4
      ECFF0BB4ECFF0BB4ECFF0BB4ECFF0BB4ECFF0BB4ECFF0BB4ECFF0BB4ECFF0BB4
      ECFF0BB4ECFF0BB4ECFF00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000002024EF4020251FF020251FF020251FD0000236F00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000001A5500000A2000000000000000000000
      0000000000000000000000000000000000000000000002B1EAFF01A7D8FF1DBC
      F2FF1DBCF2FF1DBCF2FF1DBCF2FF1DBCF2FF1DBCF2FF1DBCF2FF1DBCF2FF1DBC
      F2FF1DBCF2FF1DBCF2FF00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000002024EF4020251FF020251FF020251FF020251FF00002473000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000236F020251FF02023FC50000081C000000000000
      000000000000000000000000000000000000000000000CB5EDFF08AADAFF34C5
      F8FF34C5F8FF34C5F8FF34C5F8FF34C5F8FF34C5F8FF34C5F8FF34C5F8FF34C5
      F8FF34C5F8FF34C5F8FF00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000002024EF4020251FF020251FF020251FF020251FF020251FE0000236F0000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000002473020251FE020251FF020251FF02023BB600000A210000
      000000000000000000000000000000000000000000001ABAF1FF12ADDDFF4ACD
      FDFF4ACDFDFF4ACDFDFF4ACDFDFF4ACDFDFF4ACDFDFF4ACDFDFF4ACDFDFF4ACD
      FDFF4ACDFDFF4ACDFDFF00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000002024EF4020251FF020251FF020251FF020251FF020251FF020251FF0000
      1A55000000000000000000000000000000000000000000000000000000000000
      00000000236F020251FF020251FF020251FF020251FF020251FF02023DC00000
      061500000000000000000000000000000000000000002AC1F5FF1DB2E0FF5CD3
      FFFF5CD3FFFF5CD3FFFF5CD3FFFF5CD3FFFF5CD3FFFF5CD3FFFF5CD3FFFF5CD3
      FFFF5CD3FFFF5CD3FFFF00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000002024EF4020251FF020251FF020251FF020251FF020251FF02023FC50000
      0A20000000000000000000000000000000000000000000000000000000000000
      2474020251FD020251FF020251FF020251FF020251FF020251FF020251FF0202
      3CBF00000C26000000000000000000000000000000003AC7FAFF28B6E3FF6DD8
      FFFF6DD8FFFF6DD8FFFF6DD8FFFF6DD8FFFF6DD8FFFF6DD8FFFF6DD8FFFF6DD8
      FFFF6DD8FFFF6DD8FFFF00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000002024EF4020251FF020251FF020251FF020251FF02023BB60000081C0000
      00000000000000000000000000000000000000000000000000000000236F0202
      51FF020251FF020251FF020251FF020251FF020251FF020251FF020251FF0202
      51FF020238AF000008190000000000000000000000004ACDFDFF33BBE5FF7DDD
      FFFF7DDDFFFF7DDDFFFF7DDDFFFF7DDDFFFF7DDDFFFF7DDDFFFF7DDDFFFF7DDD
      FFFF7DDDFFFF7DDDFFFF00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000002024EF4020251FF020251FF020251FF02023DC000000A21000000000000
      0000000000000000000000000000000000000000000000002576020251FD0202
      51FF020251FF020251FF020251FF020251FF020251FF020251FF020251FF0202
      51FF020251FF02023FC700000A20000000000000000058D2FFFF3DBEE7FF8DE0
      FFFF8DE0FFFF8DE0FFFF8DE0FFFF8DE0FFFF8DE0FFFF8DE0FFFF8DE0FFFF8DE0
      FFFF8DE0FFFF8DE0FFFF00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000002024EF4020251FF020251FF02023CBF0000061500000000000000000000
      00000000000000000000000000000000000001011F6502024FF802024FF80202
      4EF402024EF402024EF402024EF402024EF402024EF402024EF402024EF40202
      4EF402024EF6020250FB010135A700000B220000000064D6FFFF64D6FFFF46C1
      E7FF46C1E7FF46C1E7FF46C1E7FF46C1E7FF46C1E7FF46C1E7FF46C1E7FF46C1
      E7FF46C1E7FF0000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000002024EF6020251FF020238AF00000C260000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000070D9FFFF70D9FFFF70D9
      FFFF70D9FFFF70D9FFFF70D9FFFF70D9FFFF70D9FFFF70D9FFFF70D9FFFF70D9
      FFFF54A2C0C00000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000020250FB02023FC700000819000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000007CDCFFFF7CDCFFFF7CDC
      FFFF7CDCFFFF7CDCFFFF00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000010135A700000A2000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000088DFFFFF88DFFFFF88DF
      FFFF88DFFFFF88DFFFFF00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000B220000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000006EAAC0C092E2FFFF92E2
      FFFF92E2FFFF6EAAC0C000000000000000000000000000000000000000000000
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
      0000000000000000000000000000000000000000000000000000000000009385
      70B2F0E7D3FFF0E7D3FFA5793DFFA5793DFFF0E7D3FFF0E7D3FFF0E7D3FFF0E7
      D3FFA5793DFFA5793DFF736E677F00000000634A2699A57B3FFFA57B3FFFA57B
      3FFFA57B3FFF634A26990000000000000000A67C40FFA67C40FFA67C40FFA67C
      40FFA67C40FF0000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000A98144FFA981
      44FFF3EBDBFFF3EBDBFFA98144FFA98144FFF3EBDBFFF3EBDBFFF3EBDBFFF3EB
      DBFFA98144FFA98144FFA98144FF00000000A98146FFA98146FFA98146FFA981
      46FFA98146FFA98146FF000000000000000000000000AD854CFFAD854CFFAD85
      4CFF000000000000000000000000000000000000000000AEE9FF00AEE9FF00AE
      E9FF00AEE9FF00AEE9FF00AEE9FF00AEE9FF00AEE9FF00AEE9FF00AEE9FF00AE
      E9FF00AEE9FF00AEE9FF00AEE9FF0000000000000000E8E1D7FFE8E1D7FFE8E1
      D7FFE8E1D7FFE8E1D7FFE8E1D7FFE8E1D7FFE8E1D7FFE8E1D7FFE8E1D7FFE8E1
      D7FFE8E1D7FFE8E1D7FFE1D4C0FF0000000000000000968875B2AE874CFFAE87
      4CFFF8F2E7FFF8F2E7FFAE874CFFAE874CFFF8F2E7FFF8F2E7FFF8F2E7FFF8F2
      E7FFAE874CFF968875B2AE874CFF00000000AE874EFFAE874EFFF0E7D3FFF0E7
      D3FFAE874EFFAE874EFFB5905AFFB5905AFFB5905AFFB5905AFFB5905AFFB590
      5AFFB5905AFFB5905AFFB5905AFF000000000000000003B0EAFF03B0EAFF03B0
      EAFF03B0EAFF03B0EAFF03B0EAFF03B0EAFF03B0EAFF03B0EAFF03B0EAFF03B0
      EAFF03B0EAFF03B0EAFF03B0EAFF0000000000000000EAE4DAFFEAE4DAFFEAE4
      DAFFEAE4DAFFEAE4DAFFEAE4DAFFEAE4DAFFEAE4DAFFEAE4DAFFEAE4DAFFEAE4
      DAFFEAE4DAFFEAE4DAFFE2D6C2FF0000000000000000B48F56FFB48F56FFB48F
      56FFFBF7EFFFFBF7EFFFFBF7EFFFFBF7EFFFFBF7EFFFFBF7EFFFFBF7EFFFFBF7
      EFFFB48F56FF988B78B2B48F56FF00000000B48F58FFB48F58FFB48F58FFB48F
      58FFB48F58FFB48F58FFBB9762FFBB9762FFBB9762FFBB9762FFBB9762FFBB97
      62FFBB9762FFBB9762FFBB9762FF000000000000000010B5EEFF10B5EEFF10B5
      EEFF10B5EEFF10B5EEFF10B5EEFF0FAEE7FF10B3ECFF10B5EEFF10B5EEFF10B5
      EEFF10B5EEFF10B5EEFF10B5EEFF0000000000000000EDE7DEFFEDE7DEFFEDE7
      DEFFEDE7DEFFEDE7DEFFEDE7DEFFE4DED5FFEAE4DBFFEDE7DEFFEDE7DEFFEDE7
      DEFFEDE7DEFFEDE7DEFFE5D8C5FF0000000000000000B9945DFFB9945DFFB994
      5DFFB9945DFFB9945DFFB9945DFFB9945DFFB9945DFFB9945DFFB9945DFFB994
      5DFFB9945DFFB9945DFFB9945DFF00000000B9945FFFB9945FFFB9945FFFB994
      5FFFB9945FFFB9945FFFBE9B68FFF3EBDAFFF3EBDAFFF3EBDAFFF3EBDAFFF3EB
      DAFFF3EBDAFFF3EBDAFFBE9B68FF000000000000000020BCF3FF20BCF3FF20BC
      F3FF20BCF3FF20BCF3FF1EB0E7FF1999D0FF1BA2D9FF20BAF1FF20BCF3FF20BC
      F3FF20BCF3FF20BCF3FF20BCF3FF0000000000000000EFEAE2FFEFEAE2FFEFEA
      E2FFEFEAE2FFEFEAE2FFDFDAD3FFBEBAB4FFCCC8C0FFECE7DFFFEFEAE2FFEFEA
      E2FFEFEAE2FFEFEAE2FFE6DAC9FF0000000000000000BB9862FFBB9862FFBB98
      62FFBB9862FFBB9862FFBB9862FFBB9862FFBB9862FFBB9862FFBB9862FFBB98
      62FFBB9862FFBB9862FFBB9862FF00000000BB9864FFBB9864FFBB9864FFBB98
      64FFBB9864FFBB9864FFC2A06EFFF6EFE2FFF6EFE2FFF6EFE2FFF6EFE2FFF6EF
      E2FFF6EFE2FFF6EFE2FFC2A06EFF000000000000000033C4F8FF33C4F8FF33C4
      F8FF33C4F8FF2FB8ECFF289FD4FF2FC7FFFF2FC7FFFF2BA9DEFF32C2F6FF33C4
      F8FF33C4F8FF33C4F8FF33C4F8FF0000000000000000F2EDE7FFF2EDE7FFF2ED
      E7FFF2EDE7FFE2DDD8FFC1BDB8FFE5DFD6FFD9D4CBFFCFCBC4FFEFEAE4FFF2ED
      E7FFF2EDE7FFF2EDE7FFE8DDCDFF0000000000000000BE9B66FFBE9B66FFBE9B
      66FFBE9B66FFBE9B66FFBE9B66FFBE9B66FFBE9B66FFBE9B66FFBE9B66FFBE9B
      66FFBE9B66FFBE9B66FFBE9B66FF00000000BE9B68FFBE9B68FFBE9B68FFBE9B
      68FFBE9B68FFBE9B68FFC5A474FFF8F3E9FFF8F3E9FFF8F3E9FFF8F3E9FFF8F3
      E9FFF8F3E9FFF8F3E9FFC5A474FF000000000000000047CCFDFF47CCFDFF47CC
      FDFF42BEF1FF38A5D8FF31CBFFFF31CBFFFF31CBFFFF31CBFFFF3CAFE2FF46CA
      FBFF47CCFDFF47CCFDFF47CCFDFF0000000000000000F5F1EBFFF5F1EBFFF5F1
      EBFFE5E1DBFFC3C0BBFFE9E3DCFFEDE7DFFFEDE7DFFFDDD8D0FFD1CEC9FFF2EE
      E8FFF5F1EBFFF5F1EBFFEBE0D0FF0000000000000000C19E6AFFC19E6AFFC19E
      6AFFF0E7D3FFF0E7D3FFF0E7D3FFF0E7D3FFF0E7D3FFF0E7D3FFF0E7D3FFF0E7
      D3FFC19E6AFFC19E6AFFC19E6AFF00000000C19E6CFFC19E6CFFC19E6CFFC19E
      6CFFC19E6CFFC19E6CFFC9A879FFFAF6EDFFFAF6EDFFFAF6EDFFFAF6EDFFFAF6
      EDFFFAF6EDFFFAF6EDFFC9A879FF000000000000000057D2FFFF57D2FFFF51C4
      F3FF45AADAFF33D1FFFF33D1FFFF33D1FFFF33D1FFFF33D1FFFF33D1FFFF4AB5
      E4FF56D0FDFF57D2FFFF57D2FFFF0000000000000000F7F4EFFFF7F4EFFFE7E4
      DFFFC5C2BEFFEDE8E1FFF1ECE5FFF1ECE5FFF1ECE5FFF1ECE5FFE1DCD6FFD3D1
      CCFFF4F1ECFFF7F4EFFFECE2D3FF0000000000000000C3A16EFFC3A16EFFC3A1
      6EFFF1E9D6FFF1E9D6FFF1E9D6FFF1E9D6FFF1E9D6FFF1E9D6FFF1E9D6FFF1E9
      D6FFC3A16EFFC3A16EFFC3A16EFF00000000C3A170FFC3A170FFC3A170FFC3A1
      70FFC3A170FFC3A170FFCBAB7CFFFCF9F2FFFCF9F2FFFCF9F2FFFCF9F2FFFCF9
      F2FFFCF9F2FFFCF9F2FFCBAB7CFF000000000000000065D7FFFF5ECAF3FF50AE
      DAFF39D8FFFF39D8FFFF39D8FFFF39D8FFFF39D8FFFF39D8FFFF39D8FFFF39D8
      FFFF56B9E4FF64D5FDFF65D7FFFF0000000000000000FAF7F3FFE9E7E3FFC8C5
      C1FFF2EEE8FFF6F2ECFFF6F2ECFFF6F2ECFFF6F2ECFFF6F2ECFFF6F2ECFFE6E2
      DCFFD6D3D0FFF7F4F0FFEEE4D6FF0000000000000000C5A472FFC5A472FFC5A4
      72FFF4ECDCFFF4ECDCFFF4ECDCFFF4ECDCFFF4ECDCFFF4ECDCFFF4ECDCFFF4EC
      DCFFC5A472FFC5A472FFC5A472FF00000000C5A474FFF9F5EBFFF9F5EBFFF9F5
      EBFFF9F5EBFFC5A474FFCCAB7DFFCCAB7DFFCCAB7DFFCCAB7DFFCCAB7DFFCCAB
      7DFFCCAB7DFFCCAB7DFFCCAB7DFF00000000000000006DCFF4FF5DB3DBFF46DF
      FFFF46DFFFFF46DFFFFF46DFFFFF46DFFFFF46DFFFFF46DFFFFF46DFFFFF46DF
      FFFF46DFFFFF64BFE6FF73D9FDFF0000000000000000EDEBE8FFCCCAC7FFF5F3
      EEFFF9F7F2FFF9F7F2FFF9F7F2FFF9F7F2FFF9F7F2FFF9F7F2FFF9F7F2FFF9F7
      F2FFE8E7E2FFDAD9D5FFEDE3D5FF0000000000000000C8A775FFC8A775FFC8A7
      75FFF6F0E3FFF6F0E3FFF6F0E3FFF6F0E3FFF6F0E3FFF6F0E3FFF6F0E3FFF6F0
      E3FFC8A775FFC8A775FFC8A775FF00000000C8A777FFFAF6EEFFFAF6EEFFFAF6
      EEFFFAF6EEFFC8A777FF00000000000000000000000000000000000000000000
      000000000000000000000000000000000000000001076EBFE4FF6CE7FFFF6CE7
      FFFF6CE7FFFF6CE7FFFF6CE7FFFF6CE7FFFF6CE7FFFF6CE7FFFF6CE7FFFF6CE7
      FFFF6CE7FFFF6CDDF8FF75CBEDFF0000000006060607D9D7D5FFF8F6F2FFFDFB
      F7FFFDFBF7FFFDFBF7FFFDFBF7FFFDFBF7FFFDFBF7FFFDFBF7FFFDFBF7FFFDFB
      F7FFFDFBF7FFE4E2DFFFDAD2C4FF0000000000000000CAA978FFCAA978FFCAA9
      78FFF8F3E9FFF8F3E9FFF8F3E9FFF8F3E9FFF8F3E9FFF8F3E9FFF8F3E9FFF8F3
      E9FFCAA978FFCAA978FFCAA978FF00000000CAA97AFFCAA97AFFCAA97AFFCAA9
      7AFFCAA97AFFCAA97AFF00000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000009FEFFFFF9FEFFFFF9FEF
      FFFF9FEFFFFF9FEFFFFF9FEFFFFF9FEFFFFF9FEFFFFF9FEFFFFF9FEFFFFF9FEF
      FFFF9FEFFFFF9FEFFFFF9FEFFFFF0000000000000000EEECEAFFF1EFEDFFF1EF
      EDFFF1EFEDFFF1EFEDFFF1EFEDFFF1EFEDFFF1EFEDFFF1EFEDFFF1EFEDFFF1EF
      EDFFF1EFEDFFF1EFEDFFE3E1DFFF0000000000000000CBAB7AFFCBAB7AFFCBAB
      7AFFFAF6EDFFFAF6EDFFFAF6EDFFFAF6EDFFFAF6EDFFFAF6EDFFFAF6EDFFFAF6
      EDFFCBAB7AFFCBAB7AFFCBAB7AFF00000000CBAB7CFFFCF9F2FFFCF9F2FFFCF9
      F2FFFCF9F2FFCBAB7CFF00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000CCAB7BFFCCAB7BFFCCAB
      7BFFFCF8F1FFFCF8F1FFFCF8F1FFFCF8F1FFFCF8F1FFFCF8F1FFFCF8F1FFFCF8
      F1FFCCAB7BFFCCAB7BFFCCAB7BFF00000000CCAB7DFFCCAB7DFFCCAB7DFFCCAB
      7DFFCCAB7DFFCCAB7DFF00000000000000000000000000000000000000000000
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
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00006A533299443A2C5400000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000AF89
      52FCD0B288FFE4CDABFF5B504269000000000000000000000000000000000000
      0000E9E1D7FFE7DFD5FFE2DAD0FFDBD4CAFFDAD2C9FFCAC3BAFF000000000000
      0000000000000000000000000000000000000000000000000000C4B8A7FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000C4B8A7FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000AF8952FCD0B2
      88FFE4CDABFFDEC4A0FF8E7148C6000000000000000000000000000000000000
      0000EBE4DBFFEBE4DBFFEAE3DAFFE5DED5FFDDD7CEFFEBE5DCFFD9D3CAFF0000
      0000000000000000000000000000000000000000000000000000C4B8A7FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000C4B8A7FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000907
      030F7D5D30C0A67B40FFA67B40FF8C6836D817110924AF8952FCD0B288FFE4CD
      ABFFDEC4A0FFB7925DFF00000000000000000000000000000000000000000000
      0000EDE7DFFFEDE7DFFFEDE7DFFFECE6DEFFE7E2DAFFE0DAD3FFD8D2CBFF0000
      0000000000000000000000000000000000000000000000000000C4B8A7FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000C4B8A7FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000007A5E34B7AB83
      48FFD2BA95FFF1E8D5FFF3EBDBFFD9C5A4FFAB8348FFB08A51FFE4CDABFFDEC4
      A0FFB7925DFF00000000000000000000000000000000AE8A57FFAE8A57FFAE8A
      57FFF0EBE3FFF0EBE3FFF0EBE3FFF0EBE3FFF0EBE3FFEAE5DEFFE4DFD7FFAE8A
      57FFAE8A57FFAE8A57FF00000000000000000000000000000000C4B8A7FF0000
      00000000000000000000000000000000000000311B4800BB6CFF25CF85FF75DE
      A2F60B1B12210000000000000000000000000000000000000000C4B8A7FF0000
      00000000000000000000000000000000000036322D48CEC2B2FFE9E0D4FFE6DE
      D4F61B1A182100000000000000000000000000000000715835A2B7935EFFF2EA
      D8FFF7F2E7FFFCF9F5FFFEFDFCFFFCF9F5FFF7F2E7FFC0A172FFB99460FFB792
      5DFF0000000000000000000000000000000000000000AE8A57FFAE8A57FFAE8A
      57FFF3EEE8FFF3EEE8FFF3EEE8FFF3EEE8FFF3EEE8FFF3EEE8FFEEE9E3FFAE8A
      57FFAE8A57FFAE8A57FF00000000000000000000000000000000B2BBA3FF0000
      0000000000000000000000000000059956DE00AF61FF00BB6CFF25CF85FF79E7
      A8FF58D48DFF0000000000000000000000000000000000000000C5B9A8FF0000
      0000000000000000000000000000A99F90DEC0B4A2FFCEC2B2FFE9E0D4FFEFE7
      DCFFD8CDBEFF00000000000000000000000000000000B8935EFFF2EAD8FFF3EB
      DAFFF6F0E3FFF9F5ECFFFAF7F0FFF9F5ECFFF6F0E3FFF3EBDAFFB8935EFF110D
      08180000000000000000000000000000000000000000B78F57FFB78F57FFB78F
      57FFB78F57FFB78F57FFB78F57FFB78F57FFB78F57FFB78F57FFB78F57FFB78F
      57FFB78F57FFB78F57FF0000000000000000000000000000000041CD88FF7AE7
      A8FF51C080E73FC97EFF1FBA6FFF05B063FF00AF61FF00BB6CFF25CF85FF79E7
      A8FF58D48DFF0000000000000000000000000000000000000000CDC1B1FFE4DB
      CEFFD3CBC0E7DAD0C0FFCDC1B1FFC3B7A6FFC0B4A2FFCEC2B2FFE9E0D4FFEFE7
      DCFFD8CDBEFF00000000000000000000000063503487D1B791FFF4ECDDFFF4EC
      DDFFF5EEE0FFF7F1E5FFF7F2E7FFF7F0E5FFF5EEE0FFF4ECDDFFDCC9A9FF8F74
      4CC30000000000000000000000000000000000000000C29D68FFC29D68FFC29D
      68FFC29D68FFC29D68FFC29D68FFC29D68FFC29D68FFC29D68FFC29D68FFC29D
      68FFF0E7D3FFC29D68FF0000000000000000000000000000000041CD88FF7AE7
      A8FF59D48DFF3FC97EFF1FBA6FFF05B063FF00AF61FF00BB6CFF25CF85FF79E7
      A8FF58D48DFF0000000000000000000000000000000000000000CDC1B1FFE4DB
      CEFFE9E0D4FFDAD0C0FFCDC1B1FFC3B7A6FFC0B4A2FFCEC2B2FFE9E0D4FFEFE7
      DCFFD8CDBEFF0000000000000000000000009F8258D5E7D9C1FFF6EFE2FFF6EF
      E2FFF6EFE2FFF6EFE3FFF6EFE3FFF6EFE3FFF6EFE2FFF6EFE2FFF2E8D8FFBF9C
      69FF0000000000000000000000000000000000000000CEAD7EFFCEAD7EFFCEAD
      7EFFCEAD7EFFCEAD7EFFCEAD7EFFCEAD7EFFCEAD7EFFCEAD7EFFCEAD7EFFCEAD
      7EFFCEAD7EFFCEAD7EFF0000000000000000000000000000000041CD88FF7AE7
      A8FF59D48DFF3FC97EFF1FBA6FFF05B063FF00AF61FF00BB6CFF25CF85FF79E7
      A8FF58D48DFF0000000000000000000000000000000000000000CDC1B1FFE4DB
      CEFFE9E0D4FFDAD0C0FFCDC1B1FFC3B7A6FFC0B4A2FFCEC2B2FFE9E0D4FFEFE7
      DCFFD8CDBEFF0000000000000000000000009B8058CCE7D8C0FFF8F2E7FFF8F2
      E7FFF8F2E7FFF8F2E7FFF8F2E7FFF8F2E7FFF8F2E7FFF8F2E7FFF3EADCFFC2A0
      6EFF0000000000000000000000000000000000000000E0C9A6FFE0C9A6FFE0C9
      A6FFEEE8E0FFEEE8E0FFEEE8E0FFEEE8E0FFEEE8E0FFEEE8E0FFEEE8E0FFE0C9
      A6FFE0C9A6FFE0C9A6FF0000000000000000000000000000000041CD88FF7AE7
      A8FF59D48DFF3FC97EFF1FBA6FFF05B063FF00AF61FF00BB6CFF25CF85FF79E7
      A8FF58D48DFF0000000000000000000000000000000000000000CDC1B1FFE4DB
      CEFFE9E0D4FFDAD0C0FFCDC1B1FFC3B7A6FFC0B4A2FFCEC2B2FFE9E0D4FFEFE7
      DCFFD8CDBEFF00000000000000000000000050432F69D0B48CFFF9F4EAFFFCF9
      F3FFFCF9F3FFF9F4EBFFF9F4EAFFF9F4EAFFF9F4EAFFF9F4EAFFDAC4A4FF7E69
      4AA50000000000000000000000000000000000000000D9BF9AFFD9BF9AFFD9BF
      9AFFF2EEE7FFF2EEE7FFF2EEE7FFF2EEE7FFF2EEE7FFF2EEE7FFF2EEE7FFD9BF
      9AFFD9BF9AFFD9BF9AFF0000000000000000000000000000000041CD88FF7AE7
      A8FF59D48DFF3FC97EFF1FBA6FFF05B063FF00AF61FF00BB6CFF25CF85FF79E7
      A8FF58D48DFF0000000000000000000000000000000000000000CDC1B1FFE4DB
      CEFFE9E0D4FFDAD0C0FFCDC1B1FFC3B7A6FFC0B4A2FFCEC2B2FFE9E0D4FFEFE7
      DCFFD8CDBEFF00000000000000000000000000000000C8A676FFF9F5ECFFFEFD
      FAFFFEFDFBFFFBF7F0FFFAF6EDFFFAF6EDFFFAF6EDFFFAF6EDFFC8A676FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000F7F3EEFFF7F3EEFFF7F3EEFFF7F3EEFFF7F3EEFFF7F3EEFFF7F3EEFF0000
      000000000000000000000000000000000000000000000000000041CD88FF7AE7
      A8FF59D48DFF3FC97EFF1FBA6FFF05B063FF00AF61FF00BB6CFF25CF85FF79E7
      A8FF58D48DFF0000000000000000000000000000000000000000CDC1B1FFE4DB
      CEFFE9E0D4FFDAD0C0FFCDC1B1FFC3B7A6FFC0B4A2FFCEC2B2FFE9E0D4FFEFE7
      DCFFD8CDBEFF0000000000000000000000000000000031291E3FCAA97AFFFBF7
      F0FFFCF9F4FFFBF7EFFFFBF7EFFFFBF7EFFFFBF7EFFFCBAA7BFF61513B7B0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000FBF8F4FFFBF8F4FFFBF8F4FFFBF8F4FFFBF8F4FFFBF8F4FFFBF8F4FF0000
      000000000000000000000000000000000000000000000000000041CD88FF7AE7
      A8FF59D48DFF3FC97EFF1FBA6FFF05B063FF00693A9900000000000000000000
      00003D9362B10000000000000000000000000000000000000000CDC1B1FFE4DB
      CEFFE9E0D4FFDAD0C0FFCDC1B1FFC3B7A6FF736C619900000000000000000000
      0000968E84B1000000000000000000000000000000000000000030281D3CCCAB
      7DFFD2B48CFFE9DAC3FFE9DAC3FFD4B992FFCCAB7DFF5648356C000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000FDFBF8FFFEFCF9FFFEFCF9FFFEFCF9FFFEFCF9FFFEFCF9FFFDFBF8FF0000
      000000000000000000000000000000000000000000000000000050CB8CFF7AE7
      A8FF59D48DFF3FC97EFF1FBA6FFF001A0F270000000000000000000000000000
      0000000000000000000000000000000000000000000000000000CCC0B0FFE4DB
      CEFFE9E0D4FFDAD0C0FFCDC1B1FF1D1C19270000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000372E21457A664B997C684C9C403627510000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000D2015270000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000232220270000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000424D3E000000000000003E000000
      2800000040000000300000000100010000000000800100000000000000000000
      000000000000000000000000FFFFFF00F7FFFFFFFFFF0000F3FFFFFFFFFF0000
      F1FFFFFF80030000F0FFFFFF80030000F07FFE7F80030000F03FFC3F80030000
      F01FF81F80030000F00FF00F80030000F00FE00780030000F01FC00380030000
      F03F800180030000F07F000080070000F0FFFFFF80070000F1FFFFFF83FF0000
      F3FFFFFF83FF0000F7FFFFFF83FF0000FFFFFFFFFFFFFFFFFFFFFFFFE0010303
      80018001C0010383800180018001000080018001800100008001800180010000
      8001800180010000800180018001000080018001800100008001800180010000
      800180018001000000000000800103FF00000000800103FF80018001800103FF
      FFFFFFFF800103FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE1F03FCFFFCFFF
      FFC1F01FCFFFCFFFF881F00FCFFFCFFFC0018001CF8FCF8F80038001CE03CE03
      80078001C003C003000F8001C003C00300078001C003C00300078001C003C003
      00078001C003C003000F8001C003C003800FF00FC003C003801FF00FC033C033
      C03FF00FC0FFC0FFF07FFFFFF3FFF3FF00000000000000000000000000000000
      000000000000}
  end
  object SearchTimer: TTimer
    Enabled = False
    Interval = 300
    OnTimer = SearchTimerTimer
    Left = 464
  end
  object FDQuery1: TFDQuery
    Connection = FDConnection1
    Left = 604
    Top = 89
  end
  object FDQuery2: TFDQuery
    Connection = FDConnection1
    Left = 668
    Top = 89
  end
  object ReadTimer: TTimer
    Enabled = False
    Interval = 3000
    OnTimer = ReadTimerTimer
    Left = 308
    Top = 161
  end
end
