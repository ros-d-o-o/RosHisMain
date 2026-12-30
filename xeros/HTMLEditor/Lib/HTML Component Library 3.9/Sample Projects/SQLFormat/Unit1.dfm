object SQLDemoForm: TSQLDemoForm
  Left = 0
  Top = 0
  Caption = 'SQL Framework Demo'
  ClientHeight = 943
  ClientWidth = 1211
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object Panel2: TPanel
    Left = 0
    Top = 0
    Width = 698
    Height = 943
    Align = alClient
    BevelOuter = bvNone
    TabOrder = 0
    object Splitter1: TSplitter
      Left = 0
      Top = 0
      Width = 698
      Height = 3
      Cursor = crVSplit
      Align = alTop
      ExplicitTop = 449
      ExplicitWidth = 424
    end
    object HtPanel1: THtPanel
      Left = 0
      Top = 696
      Width = 698
      Height = 247
      Align = alBottom
      Caption = 'HtPanel1'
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
      Styles.Strings = (
        'body {background: white; font-size: 12px; padding: 5px 5px }')
      HighlightTextColor = 0
    end
  end
  object PageControl1: TPageControl
    Left = 698
    Top = 0
    Width = 513
    Height = 943
    ActivePage = TabSheet3
    Align = alRight
    TabOrder = 1
    OnChange = PageControl1Change
    object TabSheet1: TTabSheet
      Caption = 'Format'
      ExplicitLeft = 0
      ExplicitTop = 0
      ExplicitWidth = 0
      ExplicitHeight = 0
      object Panel1: TPanel
        Left = 0
        Top = 0
        Width = 505
        Height = 915
        Align = alClient
        TabOrder = 0
        object Label1: TLabel
          Left = 24
          Top = 24
          Width = 57
          Height = 13
          Caption = 'Block indent'
        end
        object BlockIndent: TSpinEdit
          Left = 85
          Top = 14
          Width = 76
          Height = 22
          MaxValue = 0
          MinValue = 0
          TabOrder = 0
          Value = 2
          OnChange = FormatBtnClick
        end
        object SpacesAfterComma: TCheckBox
          Left = 24
          Top = 54
          Width = 121
          Height = 17
          Caption = 'Spaces after comma'
          Checked = True
          State = cbChecked
          TabOrder = 1
          OnClick = FormatBtnClick
        end
        object GroupBox1: TGroupBox
          Left = 24
          Top = 88
          Width = 305
          Height = 273
          Caption = 'Case'
          TabOrder = 2
          object Label2: TLabel
            Left = 24
            Top = 32
            Width = 46
            Height = 13
            Caption = 'Reserved'
          end
          object Label3: TLabel
            Left = 24
            Top = 66
            Width = 31
            Height = 13
            Caption = 'Tables'
          end
          object Label4: TLabel
            Left = 24
            Top = 101
            Width = 61
            Height = 13
            Caption = 'Table aliases'
          end
          object Label5: TLabel
            Left = 24
            Top = 136
            Width = 27
            Height = 13
            Caption = 'Fields'
          end
          object Label6: TLabel
            Left = 24
            Top = 170
            Width = 57
            Height = 13
            Caption = 'Field aliases'
          end
          object Label7: TLabel
            Left = 24
            Top = 205
            Width = 55
            Height = 13
            Caption = 'Parameters'
          end
          object Label8: TLabel
            Left = 24
            Top = 240
            Width = 46
            Height = 13
            Caption = 'Functions'
          end
          object CaseReserved: TComboBox
            Left = 96
            Top = 24
            Width = 145
            Height = 21
            Style = csDropDownList
            ItemIndex = 0
            TabOrder = 0
            Text = 'Unchanged'
            OnChange = FormatBtnClick
            Items.Strings = (
              'Unchanged'
              'Upper'
              'Lower'
              'NameCase'
              'Capitalize first')
          end
          object CaseTables: TComboBox
            Left = 96
            Top = 58
            Width = 145
            Height = 21
            Style = csDropDownList
            ItemIndex = 0
            TabOrder = 1
            Text = 'Unchanged'
            OnChange = FormatBtnClick
            Items.Strings = (
              'Unchanged'
              'Upper'
              'Lower'
              'NameCase'
              'Capitalize first')
          end
          object CaseTableAliases: TComboBox
            Left = 96
            Top = 93
            Width = 145
            Height = 21
            Style = csDropDownList
            ItemIndex = 0
            TabOrder = 2
            Text = 'Unchanged'
            OnChange = FormatBtnClick
            Items.Strings = (
              'Unchanged'
              'Upper'
              'Lower'
              'NameCase'
              'Capitalize first')
          end
          object CaseFields: TComboBox
            Left = 96
            Top = 128
            Width = 145
            Height = 21
            Style = csDropDownList
            ItemIndex = 0
            TabOrder = 3
            Text = 'Unchanged'
            OnChange = FormatBtnClick
            Items.Strings = (
              'Unchanged'
              'Upper'
              'Lower'
              'NameCase'
              'Capitalize first')
          end
          object CaseFieldAliases: TComboBox
            Left = 96
            Top = 162
            Width = 145
            Height = 21
            Style = csDropDownList
            ItemIndex = 0
            TabOrder = 4
            Text = 'Unchanged'
            OnChange = FormatBtnClick
            Items.Strings = (
              'Unchanged'
              'Upper'
              'Lower'
              'NameCase'
              'Capitalize first')
          end
          object CaseParams: TComboBox
            Left = 96
            Top = 197
            Width = 145
            Height = 21
            Style = csDropDownList
            ItemIndex = 0
            TabOrder = 5
            Text = 'Unchanged'
            OnChange = FormatBtnClick
            Items.Strings = (
              'Unchanged'
              'Upper'
              'Lower'
              'NameCase'
              'Capitalize first')
          end
          object CaseFunctions: TComboBox
            Left = 96
            Top = 232
            Width = 145
            Height = 21
            Style = csDropDownList
            ItemIndex = 0
            TabOrder = 6
            Text = 'Unchanged'
            OnChange = FormatBtnClick
            Items.Strings = (
              'Unchanged'
              'Upper'
              'Lower'
              'NameCase'
              'Capitalize first')
          end
        end
        object GroupBox2: TGroupBox
          Left = 24
          Top = 367
          Width = 305
          Height = 58
          Caption = 'Quote'
          TabOrder = 3
          object QuoteSchema: TCheckBox
            Left = 16
            Top = 26
            Width = 97
            Height = 17
            Caption = 'Schema'
            TabOrder = 0
            OnClick = FormatBtnClick
          end
          object QuoteTables: TCheckBox
            Left = 89
            Top = 26
            Width = 97
            Height = 17
            Caption = 'Tables'
            TabOrder = 1
            OnClick = FormatBtnClick
          end
          object QuoteFields: TCheckBox
            Left = 168
            Top = 26
            Width = 97
            Height = 17
            Caption = 'Fields'
            TabOrder = 2
            OnClick = FormatBtnClick
          end
        end
        object GroupBox3: TGroupBox
          Left = 24
          Top = 440
          Width = 305
          Height = 353
          Caption = 'Line feed'
          TabOrder = 4
          object Label9: TLabel
            Left = 24
            Top = 32
            Width = 29
            Height = 13
            Caption = 'Select'
          end
          object Label10: TLabel
            Left = 24
            Top = 98
            Width = 24
            Height = 13
            Caption = 'From'
          end
          object Label11: TLabel
            Left = 24
            Top = 163
            Width = 19
            Height = 13
            Caption = 'Join'
          end
          object Label12: TLabel
            Left = 24
            Top = 197
            Width = 32
            Height = 13
            Caption = 'Where'
          end
          object Label13: TLabel
            Left = 24
            Top = 230
            Width = 29
            Height = 13
            Caption = 'Group'
          end
          object Label14: TLabel
            Left = 24
            Top = 263
            Width = 33
            Height = 13
            Caption = 'Having'
          end
          object Label15: TLabel
            Left = 24
            Top = 296
            Width = 28
            Height = 13
            Caption = 'Order'
          end
          object Label16: TLabel
            Left = 24
            Top = 330
            Width = 27
            Height = 13
            Caption = 'Union'
          end
          object Label17: TLabel
            Left = 24
            Top = 65
            Width = 22
            Height = 13
            Caption = 'Field'
          end
          object Label18: TLabel
            Left = 24
            Top = 130
            Width = 26
            Height = 13
            Caption = 'Table'
          end
          object LFSelect: TComboBox
            Left = 96
            Top = 24
            Width = 145
            Height = 21
            Style = csDropDownList
            ItemIndex = 1
            TabOrder = 0
            Text = 'Before'
            OnChange = FormatBtnClick
            Items.Strings = (
              'None'
              'Before'
              'After'
              'Before and after')
          end
          object LFFrom: TComboBox
            Left = 96
            Top = 90
            Width = 145
            Height = 21
            Style = csDropDownList
            ItemIndex = 1
            TabOrder = 1
            Text = 'Before'
            OnChange = FormatBtnClick
            Items.Strings = (
              'None'
              'Before'
              'After'
              'Before and after')
          end
          object LFJoin: TComboBox
            Left = 96
            Top = 155
            Width = 145
            Height = 21
            Style = csDropDownList
            ItemIndex = 0
            TabOrder = 2
            Text = 'None'
            OnChange = FormatBtnClick
            Items.Strings = (
              'None'
              'Before'
              'After'
              'Before and after')
          end
          object LFWhere: TComboBox
            Left = 96
            Top = 189
            Width = 145
            Height = 21
            Style = csDropDownList
            ItemIndex = 3
            TabOrder = 3
            Text = 'Before and after'
            OnChange = FormatBtnClick
            Items.Strings = (
              'None'
              'Before'
              'After'
              'Before and after')
          end
          object LFGroup: TComboBox
            Left = 96
            Top = 222
            Width = 145
            Height = 21
            Style = csDropDownList
            ItemIndex = 1
            TabOrder = 4
            Text = 'Before'
            OnChange = FormatBtnClick
            Items.Strings = (
              'None'
              'Before'
              'After'
              'Before and after')
          end
          object LFHaving: TComboBox
            Left = 96
            Top = 255
            Width = 145
            Height = 21
            Style = csDropDownList
            ItemIndex = 1
            TabOrder = 5
            Text = 'Before'
            OnChange = FormatBtnClick
            Items.Strings = (
              'None'
              'Before'
              'After'
              'Before and after')
          end
          object LFOrder: TComboBox
            Left = 96
            Top = 288
            Width = 145
            Height = 21
            Style = csDropDownList
            ItemIndex = 1
            TabOrder = 6
            Text = 'Before'
            OnChange = FormatBtnClick
            Items.Strings = (
              'None'
              'Before'
              'After'
              'Before and after')
          end
          object LFUnion: TComboBox
            Left = 96
            Top = 322
            Width = 145
            Height = 21
            Style = csDropDownList
            ItemIndex = 3
            TabOrder = 7
            Text = 'Before and after'
            OnChange = FormatBtnClick
            Items.Strings = (
              'None'
              'Before'
              'After'
              'Before and after')
          end
          object LFField: TComboBox
            Left = 96
            Top = 57
            Width = 145
            Height = 21
            Style = csDropDownList
            ItemIndex = 0
            TabOrder = 8
            Text = 'None'
            OnChange = FormatBtnClick
            Items.Strings = (
              'None'
              'Before'
              'After'
              'Before and after')
          end
          object LFTable: TComboBox
            Left = 96
            Top = 122
            Width = 145
            Height = 21
            Style = csDropDownList
            ItemIndex = 1
            TabOrder = 9
            Text = 'Before'
            OnChange = FormatBtnClick
            Items.Strings = (
              'None'
              'Before'
              'After'
              'Before and after')
          end
        end
        object FormatBtn: TButton
          Left = 24
          Top = 816
          Width = 75
          Height = 25
          Caption = 'Format'
          TabOrder = 5
          OnClick = FormatBtnClick
        end
        object AsBeforeFieldAlias: TCheckBox
          Left = 160
          Top = 54
          Width = 145
          Height = 17
          Caption = '"As" before field alias'
          TabOrder = 6
          OnClick = FormatBtnClick
        end
      end
    end
    object TabSheet2: TTabSheet
      Caption = 'Schema'
      ImageIndex = 1
      object SchemaPanel: THtReportPanel
        Left = 0
        Top = 0
        Width = 505
        Height = 915
        Align = alClient
        Caption = 'SchemaPanel'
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
        HorizontalScrollBar = hsbAlways
        VerticalScrollBar = hsbAlways
        HighlightTextColor = 0
        Template.Strings = (
          '<style>'
          
            'body {font-size: 12px; font-family: '#39'Segoe UI'#39'; margin: 5px 5px;' +
            ' color: #888}'
          'h3 {color: navy; font-size: 18px}'
          
            '.field {margin-left: 20px; position: relative; display: inline-b' +
            'lock;}'
          
            '.table {margin: 5px 5px; padding: 5px 6px;  background: white; b' +
            'order-radius: 8px; abox-shadow: 0px 0px 3px #aaa; border: solid ' +
            'silver 1px}'
          '.table-name {font-weight: bold; font-size: 14px; }'
          '.fa:before {position: relative; }'
          '.field {padding: 2px 4px; position: relative}'
          '.field:hover {color: black}'
          
            '.buttons {position: absolute; top: -10px; left: 100%; padding-le' +
            'ft: 10px; width: 300px}'
          'button {display: none; margin-left: 1px}'
          '.field:hover button.add {display: inline-block}'
          '.field[USED=true]:hover button.remove {display: inline-block}'
          '.table[USED=true] {background: lightyellow}'
          '.field[USED=true] .field_name  {font-weight: bold; color: navy}'
          '.desc {color: green}'
          '.field:hover .desc {opacity: 0.3}'
          '</style>'
          '<script type="passcript">'
          '</script>'
          ''
          '{{#TABLES_IN_QUERY}}'
          ' <div class="table" used="{{USED}}">'
          
            ' <div class="table-name"><i class="fa fa-table"></i> {{NAME}}</d' +
            'iv>'
          ' {{#FIELDS}} '
          
            '   <div class="field" used="{{USED}}"><span class="field_name">{' +
            '{NAME}}</span> '
          '    <div class="buttons">'
          
            '      <button class="add" onclick="form.AddField('#39'{{FULLNAME}}'#39')' +
            ';">Add</button>'
          
            '      <button class="remove" onclick="form.RemoveField('#39'{{FULLNA' +
            'ME}}'#39');">Remove</button>'
          
            '      <button class="remove" onclick="form.OrderByField('#39'{{FULLN' +
            'AME}}'#39');">Order</button>'
          '    </div>'
          '   <span class="desc">{{DESCRIPTION}}</span>'
          ' </div><br>'
          ' {{/FIELDS}}'
          ' </div>'
          '{{/TABLES_IN_QUERY}}'
          ''
          '')
      end
    end
    object TabSheet3: TTabSheet
      Caption = 'Transforms'
      ImageIndex = 2
      object CountBtn: TButton
        Left = 16
        Top = 24
        Width = 281
        Height = 25
        Caption = 'count(*)'
        TabOrder = 0
        OnClick = CountBtnClick
      end
      object RowLimitClick: TButton
        Left = 16
        Top = 64
        Width = 281
        Height = 25
        Caption = 'First 100'
        TabOrder = 1
        OnClick = RowLimitClickClick
      end
      object ExpandAsterisk: TButton
        Left = 16
        Top = 104
        Width = 281
        Height = 25
        Caption = 'Expand *'
        TabOrder = 2
        OnClick = ExpandAsteriskClick
      end
      object ReplaceFieldBtn: TButton
        Left = 16
        Top = 144
        Width = 281
        Height = 25
        Caption = 'Replace Field'
        TabOrder = 3
        OnClick = ReplaceFieldBtnClick
      end
      object ReplaceSourceField: TEdit
        Left = 40
        Top = 184
        Width = 153
        Height = 21
        TabOrder = 4
        TextHint = 'Original'
      end
      object ReplaceDestField: TEdit
        Left = 215
        Top = 184
        Width = 153
        Height = 21
        TabOrder = 5
        TextHint = 'Replace with'
      end
      object SourceDialect: TComboBox
        Left = 16
        Top = 232
        Width = 113
        Height = 21
        Style = csDropDownList
        ItemIndex = 0
        TabOrder = 6
        Text = 'SQL 92'
        Items.Strings = (
          'SQL 92'
          'FireBird'
          'Oracle'
          'Oracle 12'
          'MS SQL Server'
          'Postgres'
          'MySQL')
      end
      object DestDialect: TComboBox
        Left = 152
        Top = 232
        Width = 113
        Height = 21
        Style = csDropDownList
        ItemIndex = 0
        TabOrder = 7
        Text = 'SQL 92'
        Items.Strings = (
          'SQL 92'
          'FireBird'
          'Oracle'
          'Oracle 12'
          'MS SQL Server'
          'Postgres'
          'MySQL')
      end
      object ConvertDialect: TButton
        Left = 288
        Top = 230
        Width = 75
        Height = 25
        Caption = 'Convert'
        TabOrder = 8
        OnClick = ConvertDialectClick
      end
    end
  end
  object Timer1: TTimer
    Enabled = False
    Interval = 500
    OnTimer = Timer1Timer
    Left = 144
    Top = 152
  end
  object PopupMenu1: TPopupMenu
    Left = 72
    Top = 272
    object Createqueryfortable1: TMenuItem
      Tag = 1
      Caption = 'Create query for table (1 level)'
      OnClick = Createqueryfortable1Click
    end
    object Createqueryfortable2: TMenuItem
      Tag = 2
      Caption = 'Create query for table (2 levels)'
      OnClick = Createqueryfortable1Click
    end
  end
end
