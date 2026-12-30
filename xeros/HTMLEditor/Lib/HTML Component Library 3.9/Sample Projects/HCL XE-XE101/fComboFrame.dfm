object ComboFrame: TComboFrame
  Left = 0
  Top = 0
  Width = 1023
  Height = 688
  PopupMenu = HtPopupMenu1
  TabOrder = 0
  object StartPanel: THtPanel
    Left = 0
    Top = 0
    Width = 1023
    Height = 198
    Align = alTop
    Caption = 'StartPanel'
    Color = clGray
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = 16
    Font.Name = 'Times'
    Font.Style = []
    ParentBackground = False
    ParentFont = False
    TabOrder = 0
    Touch.InteractiveGestures = [igZoom, igPan, igPressAndTap]
    Touch.InteractiveGestureOptions = [igoPanSingleFingerHorizontal, igoPanSingleFingerVertical, igoPanInertia]
    Touch.ParentTabletOptions = False
    Touch.TabletOptions = [toPressAndHold, toSmoothScrolling]
    AutoHeight = True
    HTML.Strings = (
      '<h3>HTML ComboBox Component</h3>'
      
        'This page contains <span color="yellow">THtColorCombo and THtCom' +
        'boList</span> components based on TCombobox descendant: <span co' +
        'lor="yellow">THtComboBox</span><br>'
      
        'Also there are HTML versions of <span color="yellow">TCheckBox</' +
        'span>, <span color="yellow">TRadioButton</span>, <span color="ye' +
        'llow">TSpeedButton</span> and <span color="yellow">TPopupMenu</s' +
        'pan>.'
      
        '<p>You can use any HTML tag in a component caption and define st' +
        'yle for each state (checked, active, etc.).<br>'
      
        'CheckBox and RadioButton has <b>HTMLHint</b> property for defini' +
        'ng HTML-enabled hint.'
      ''
      ''
      ''
      ''
      '')
    Styles.Strings = (
      'body {font-family: '#39'Segoe UI'#39'; color: white; padding: 10 10}'
      'a {color: yellow !important}'
      
        'pre {background: white; color: black; margin: 10 20; padding: 5 ' +
        '5; border: dashed black 1px}}')
    HighlightTextColor = 0
  end
  object Panel1: TPanel
    Left = 0
    Top = 198
    Width = 1023
    Height = 490
    Align = alClient
    BevelOuter = bvNone
    TabOrder = 1
    object Label1: TLabel
      Left = 280
      Top = 27
      Width = 67
      Height = 13
      Caption = 'SpeedButtons'
    end
    object HtSpeedButton1: THtSpeedButton
      Left = 280
      Top = 58
      Width = 226
      Height = 35
      Caption = 'Normal <b>bold</b> <i>italic</i> text'
    end
    object HtSpeedButton2: THtSpeedButton
      Left = 280
      Top = 106
      Width = 225
      Height = 33
      Caption = '<img src="glyph" style="vertical-align: bottom"> Glyph image'
      Glyph.Data = {
        36050000424D3605000000000000360400002800000010000000100000000100
        08000000000000010000220B0000220B00000001000000000000003100000042
        0000004A000000520000006B0000004A080000630800006B0800007B0800008C
        080000940800009C080000A50800006B10000873100000A51000089C180000A5
        180008A5180008AD180008842100109C210008A5210010AD2100108C290008A5
        290008AD290008B5290010A5310018A5310021A5310008AD310010AD3100189C
        390010AD390010A5420010B5420029A54A0010AD4A0018B54A0021BD4A0042BD
        4A0018B5520021B5520039B5520029BD520042BD52004AC6520029BD5A0039BD
        5A0042BD5A0042C65A0031BD630039BD630042BD63004ABD630039BD6B004ABD
        6B0042C673004AC6730052C673004AC67B0052C67B0073D67B0063CE8C006BCE
        8C006BD68C0084D68C0073D694007BDE9C0084DEA5008CDEAD0094DEB50094E7
        B5009CE7B500ADE7B500B5E7B500A5E7BD00B5E7BD00A5E7C600ADE7C600B5EF
        C600BDEFCE00BDEFD600C6F7DE00D6F7DE00D6F7E700E7F7EF00EFFFEF00F7FF
        F700FF00FF00F7FFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF005A5A5A5A5A00
        01030301005A5A5A5A5A5A5A5A0101080B0B0B0B0802025A5A5A5A5A05060F0C
        0B0B0B0B0C0C07005A5A5A050D16120B0B0B0B0B0B0B0C07025A5A05201A120F
        2F5755170B0B0B0C025A0314241C1029595C430F0B0B0B0C0801032327202959
        5C3F0B0B0B0B0B0C0A010D2B2B44585C59514E4B4B4B4B0B0B020E3830525C5C
        5C5C5C5C5C5C5C0B0B030E3E3A304D5C59463232323232120B010E39462B2B48
        5C573C202020191209015A1E50412627475C592D1C191613075A5A1E3C53402B
        2A48502B22202015075A5A5A1541564A3E35303434281C065A5A5A5A5A373748
        534F47453D21215A5A5A5A5A5A5A5A1E2C363625185A5A5A5A5A}
    end
    object HtSpeedButton3: THtSpeedButton
      Left = 280
      Top = 154
      Width = 225
      Height = 36
      Caption = 
        '<img src="0"> <span style="border: solid green 1px; display: inl' +
        'ine-block; border-radius: 3px; padding: 2px 2px; margin: 1px 1px' +
        '"> Image from ImageList </span>'
      Images = ImageList1
    end
    object Label2: TLabel
      Left = 280
      Top = 216
      Width = 49
      Height = 13
      Caption = 'ComboList'
    end
    object Label3: TLabel
      Left = 600
      Top = 130
      Width = 170
      Height = 13
      Caption = 'Right-click  on a form to show menu'
    end
    object HtColorCombo1: THtColorCombo
      Left = 24
      Top = 24
      Width = 137
      Height = 21
      Style = csOwnerDrawVariable
      DropDownCount = 30
      ItemHeight = 186
      ItemIndex = 0
      TabOrder = 0
      TabStop = False
      Text = 'z'
      Items.Strings = (
        'z')
      HTML.Strings = (
        
          '<style>.colors div {float: left; border: solid silver 1px; width' +
          ': 12px; height: 12px; margin: 0px 2px;}'
        
          ' .colors div:hover {z-index: 2; border-color: orange; aborder-wi' +
          'dth: 2px; box-shadow: 0px 0px 2px orange; }'
        ' .colors2 div {margin-top: -1px; margin-bottom: -1px}'
        ' .colors2 {clear: both}'
        
          ' .title {clear: both; background: #dde7ee; color: navy; font-siz' +
          'e: 13px; font-family: '#39'Arial'#39'; padding: 2px 3px; margin: 2px 0px' +
          '}'
        
          ' .auto {color: navy; font-size: 13px; font-family: '#39'Arial'#39'; padd' +
          'ing: 3px 3px}'
        
          ' .auto:hover {background: linear-gradient(top, #fff6d4, #ffe08c)' +
          '}'
        
          '</style><div class="colors auto" id="auto"><div style="width: 14' +
          'px; height: 14px; background-color: #000"/>Auto</div>'
        '<div class="title">Theme colors</div>'
        '<div class="colors colors2">'
        ' <div style="background-color: #FFFFFF" id="c"></div>'
        ' <div style="background-color: #000000" id="c"></div>'
        ' <div style="background-color: #EEECE1" id="c"></div>'
        ' <div style="background-color: #1F497D" id="c"></div>'
        ' <div style="background-color: #4F81BD" id="c"></div>'
        ' <div style="background-color: #C0504D" id="c"></div>'
        ' <div style="background-color: #9BBB59" id="c"></div>'
        ' <div style="background-color: #8064A2" id="c"></div>'
        ' <div style="background-color: #4BACC6" id="c"></div>'
        ' <div style="background-color: #F79646" id="c"></div>'
        ' </div>'
        '<div class="colors colors2">'
        ' <div style="background-color: #F2F2F2" id="c"/>'
        ' <div style="background-color: #7F7F7F" id="c"/>'
        ' <div style="background-color: #DDD9C3" id="c"/>'
        ' <div style="background-color: #C6D9F0" id="c"/>'
        ' <div style="background-color: #DBE5F1" id="c"/>'
        ' <div style="background-color: #F2DCDB" id="c"/>'
        ' <div style="background-color: #EBF1DD" id="c"/>'
        ' <div style="background-color: #E5E0EC" id="c"/>'
        ' <div style="background-color: #DBEEF3" id="c"/>'
        ' <div style="background-color: #FDEADA" id="c"/>'
        '</div>'
        '<div class="colors colors2">'
        ' <div style="background-color: #D8D8D8" id="c"/>'
        ' <div style="background-color: #595959" id="c"/>'
        ' <div style="background-color: #C4BD97" id="c"/>'
        ' <div style="background-color: #8DB3E2" id="c"/>'
        ' <div style="background-color: #B8CCE4" id="c"/>'
        ' <div style="background-color: #E5B9B7" id="c"/>'
        ' <div style="background-color: #D7E3BC" id="c"/>'
        ' <div style="background-color: #CCC1D9" id="c"/>'
        ' <div style="background-color: #B7DDE8" id="c"/>'
        ' <div style="background-color: #FBD5B5" id="c"/>'
        '</div>'
        '<div class="colors colors2">'
        ' <div style="background-color: #BFBFBF" id="c"/>'
        ' <div style="background-color: #3F3F3F" id="c"/>'
        ' <div style="background-color: #938953" id="c"/>'
        ' <div style="background-color: #548DD4" id="c"/>'
        ' <div style="background-color: #95B3D7" id="c"/>'
        ' <div style="background-color: #D99694" id="c"/>'
        ' <div style="background-color: #C3D69B" id="c"/>'
        ' <div style="background-color: #B2A2C7" id="c"/>'
        ' <div style="background-color: #92CDDC" id="c"/>'
        ' <div style="background-color: #FAC08F" id="c"/>'
        '</div>'
        '<div class="colors colors2">'
        ' <div style="background-color: #A5A5A5" id="c"/>'
        ' <div style="background-color: #262626" id="c"/>'
        ' <div style="background-color: #494429" id="c"/>'
        ' <div style="background-color: #17365D" id="c"/>'
        ' <div style="background-color: #366092" id="c"/>'
        ' <div style="background-color: #953734" id="c"/>'
        ' <div style="background-color: #76923C" id="c"/>'
        ' <div style="background-color: #5F497A" id="c"/>'
        ' <div style="background-color: #31859B" id="c"/>'
        ' <div style="background-color: #E36C09" id="c"/>'
        '</div>'
        '<div class="colors colors2">'
        ' <div style="background-color: #7F7F7F" id="c"/>'
        ' <div style="background-color: #0C0C0C" id="c"/>'
        ' <div style="background-color: #1D1B10" id="c"/>'
        ' <div style="background-color: #0F243E" id="c"/>'
        ' <div style="background-color: #244061" id="c"/>'
        ' <div style="background-color: #632423" id="c"/>'
        ' <div style="background-color: #4F6128" id="c"/>'
        ' <div style="background-color: #3F3151" id="c"/>'
        ' <div style="background-color: #205867" id="c"/>'
        ' <div style="background-color: #974806" id="c"/>'
        '</div>'
        '<div class="title">Standard colors</div>'
        '<div class="colors colors2">'
        ' <div style="background-color: #C00000" id="c"/>'
        ' <div style="background-color: #FF0000" id="c"/>'
        ' <div style="background-color: #FFC000" id="c"/>'
        ' <div style="background-color: #FFFF00" id="c"/>'
        ' <div style="background-color: #92D050" id="c"/>'
        ' <div style="background-color: #00B050" id="c"/>'
        ' <div style="background-color: #00B0F0" id="c"/>'
        ' <div style="background-color: #0070C0" id="c"/>'
        ' <div style="background-color: #002060" id="c"/>'
        ' <div style="background-color: #7030C0" id="c"/>'
        ' <br/></div>'
        
          '<div class="auto colors2" id="other" style="border: solid #eee 1' +
          'px; border-radius: 3px">Other colors...</div>')
      ComboHTML.Strings = (
        '<style>'
        
          '.colors div {float: left; border: solid silver 1px; width: 12px;' +
          ' height: 12px; margin: -3px 2px 0px 2px;}'
        
          '.auto {color: navy; font-size: 13px; font-family: '#39'Arial'#39'; paddi' +
          'ng: 1px 3px}'
        '</style>'
        
          '<div class="colors auto"><div style="width: 14px; height: 13px; ' +
          'background-color: lime; margin-right: 5px; margin-top: -1px"></d' +
          'iv>Color</div>')
      DropDownWidth = 190
      Images = ImageList1
    end
    object HtColorCombo2: THtColorCombo
      Left = 24
      Top = 184
      Width = 201
      Height = 21
      Style = csOwnerDrawVariable
      DropDownCount = 30
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Segoe UI'
      Font.Style = []
      ItemHeight = 67
      ItemIndex = 0
      ParentFont = False
      TabOrder = 1
      TabStop = False
      Text = 'Z'
      Visible = False
      Items.Strings = (
        'Z')
      HTML.Strings = (
        '<style>'
        ' body {font-family: '#39'Segoe UI'#39'; font-size: 10px}'
        '</style>'
        '<table>'
        '<tr>'
        '<td><input type="check">Aqua <br></td>'
        '<td><input type="check">Brown <br></td>'
        '<td><input type="check">Lime <br></td>'
        '</tr>'
        '<tr>'
        '<td><input type="check">Black <br></td>'
        '<td><input type="check">Green <br></td>'
        '<td><input type="check">Orange <br></td>'
        '</tr>'
        '<tr>'
        '<td><input type="check">Blue <br></td>'
        '<td><input type="check">Maroon <br></td>'
        '<td><input type="check">Yellow <br></td>'
        '</tr>'
        ''
        '</table>'
        '')
      ComboHTML.Strings = (
        '<style>'
        '.body {padding: 0px 0px; margin: 0px 0px}'
        '.item {background: linear-gradient(top, #f5f5fa, #c0c0e5);'
        '  font-size: 9pt;'
        '  font-face: '#39'Segoe UI'#39';'
        '  border: solid #eaeaf0 1px;'
        '  padding: 1px 1px;'
        '  border-radius: 3px;'
        '  display: inline-block;'
        '  color: navy;'
        '  margin: 0px 2px;'
        '  position: relative;'
        ''
        ' }'
        
          ' .close {border-radius: 3px; aborder: solid white 1px; height: 1' +
          '6px; color: #8080d0; display: inline-block; font-size: 10px;'
        '  margin: 0px 2px 0px 5px;'
        ' }'
        ''
        ' .close:hover {color: red}'
        '</style>'
        '<div class="item">Green<div class="close">X</div></div>'
        '<div class="item">Lime<div class="close">X</div></div>'
        '<div class="item">Yellow<div class="close">X</div></div>')
      DropDownWidth = 313
      Images = ImageList1
    end
    object HtComboList2: THtComboList
      Left = 280
      Top = 235
      Width = 225
      Height = 26
      Style = csOwnerDrawVariable
      ItemHeight = 20
      ItemIndex = 0
      TabOrder = 2
      Text = 'Simple Text'
      Items.Strings = (
        'Simple Text'
        '<b>Bold</b> <i>Italic</i> <u>Underline</u> text'
        '<span style="color: green">Colored text</span>'
        '<img src="0"> Image from list'
        '<div style="font-size: 14pt">Big Text</div>')
      Images = ImageList1
    end
    object HtCheckBox1: THtCheckBox
      Left = 24
      Top = 74
      Width = 137
      Height = 20
      Caption = 'Check <b>Box</b>'
      TabOrder = 3
      Styles.Strings = (
        '.checkbox:checked {text-decoration: underline}')
    end
    object HtRadioButton2: THtRadioButton
      Left = 24
      Top = 122
      Width = 137
      Height = 16
      Caption = 'Radio <span color="navy">button</span>'
      TabOrder = 4
      Styles.Strings = (
        '.radio:checked {font-weight: bold;}')
    end
  end
  object ImageList1: TImageList
    ColorDepth = cd32Bit
    DrawingStyle = dsTransparent
    Left = 24
    Top = 472
    Bitmap = {
      494C010102000800500010001000FFFFFFFF2110FFFFFFFFFFFFFFFF424D3600
      0000000000003600000028000000400000001000000001002000000000000010
      00000000000000000000000000000000000000000000320099FF323299FF3232
      65FF320065FF320065FF320065FF320065FF320065FF320065FF320065FF3232
      65FF323265FF0000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000996565FF996565FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000003232CCFF807BFFFF9999FFFF9999
      FFFF9965FFFF9965CCFF9965CCFF9965CCFF6565CCFF6565CCFF6565CCFF6565
      CCFF6565CCFF6532CCFF00000000000000000000000000000000000000000000
      0000000000000000000000000000996565FF868686FF996565FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000003232CCFFC6D6EFFFF8F8F8FFEAEA
      EAFFDDDDDDFFCCCCCCFFCCCCCCFFC0C0C0FFC0C0C0FFB2B2B2FFB2B2B2FFB2B2
      B2FF9999CCFF6565CCFF00000000000000000000000000000000000000000000
      00000000000000000000996565FFCCCCCCFF868686FF996565FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000003232CCFFC6D6EFFFEAEAEAFFD7D7
      D7FFCBCBCBFFCCCCCCFFCCCCCCFFCBCBCBFFCBCBCBFFCBCBCBFFCBCBCBFFC0C0
      C0FF9999CCFF6565CCFF00000000000000000000000000000000000000000000
      00000000000000000000996565FFF1F1F1FF868686FF996565FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000003232CCFFC6D6EFFFDDDDDDFF9999
      CCFF6565CCFF9999CCFFCCCCCCFFCCCCCCFFD7D7D7FFD7D7D7FFD7D7D7FFCCCC
      CCFFC0C0C0FF6565CCFF00000000000000000000000000000000000000000000
      00000000000000000000996565FFF1F1F1FF868686FF996565FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000003232CCFF9999CCFFCCCCCCFFC0C0
      C0FF6565CCFF6565CCFFCBCBCBFFDDDDDDFFEAEAEAFFF1F1F1FFEAEAEAFFDDDD
      DDFFC6D6EFFF6565CCFF00000000000000000000000000000000000000000000
      00000000000000000000996565FFF1F1F1FF868686FF996565FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000003232CCFF9999CCFFCBCBCBFFCCCC
      CCFFCBCBCBFF9999FFFF6565CCFFEAEAEAFFF8F8F8FFFFFFFFFFF8F8F8FFF1F1
      F1FFCCCCFFFF9999CCFF9999CCFFEAEAEAFF0000000000000000000000000000
      00000000000000000000CC9965FFF1F1F1FF868686FF996565FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000003232CCFF9999CCFFC0C0C0FFCBCB
      CBFFCCCCCCFFDDDDDDFF9999FFFF9999FFFF9999FFFF9999FFFF9999FFFF9999
      FFFF9999FFFF6565CCFF6565CCFF323299FF0000000000000000000000000000
      00000000000000000000CC9965FFF1F1F1FF868686FF996565FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000003232CCFF9999CCFFB2B2B2FFCBCB
      CBFFD7D7D7FFEAEAEAFFF1F1F1FF6565FFFFF8F8F8FFF1F1F1FF9999FFFF4F4F
      FFFF6565FFFF6565CCFF6565FFFFCCCCFFFF0000000000000000000000000000
      000000000000CC6565FFF1F1F1FFCCCCCCFF868686FF414141FF996565FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000003232CCFF9999CCFFB2B2B2FFCBCB
      CBFFD7D7D7FFEAEAEAFFF1F1F1FF9999FFFF9999FFFFCCCCFFFF807BFFFFF8F8
      F8FFF1F1F1FF9999CCFF00000000000000000000000000000000000000000000
      0000CC6565FFF1F1F1FFCCCCCCFFC0C0C0FF868686FF545454FF414141FF9965
      65FF000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000006532CCFF969696FFA4A0A0FFC0C0
      C0FFD7D7D7FFDDDDDDFFF1F1F1FFF1F1F1FF6565FFFF807BFFFFF8F8F8FFFFFF
      FFFFCCCCFFFF6565CCFF0000000000000000000000000000000000000000CC65
      65FFF1F1F1FFF1F1F1FFCBCBCBFFB2B2B2FF868686FF767676FF545454FF4141
      41FF996565FF0000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000006532CCFF969696FF999999FFB2B2
      B2FFCBCBCBFFD7D7D7FFDDDDDDFFF1F1F1FF807BFFFF9999FFFFF8F8F8FFF1F1
      F1FFC6D6EFFF6565CCFF00000000000000000000000000000000CC6565FFF1F1
      F1FFF1F1F1FFCCCCCCFFC0C0C0FF999999FF868686FF868686FF767676FF5454
      54FF414141FF996565FF00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000006532CCFF6565CCFF996599FF9965
      99FF9999CCFF9999CCFF9999CCFF9999CCFF807BFFFF9999FFFF9999CCFF9999
      CCFF807BFFFF6565CCFF000000000000000000000000CC6565FFF1F1F1FFF1F1
      F1FFCCCCCCFFCBCBCBFFCBCBCBFF868686FF868686FF868686FF868686FF7676
      76FF545454FF414141FF996565FF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000006565CCFF6565CCFF6565
      CCFF6565CCFF6565CCFF6565CCFF9999FFFF3232CCFF6565CCFF6565CCFF6565
      CCFF6565CCFF000000000000000000000000CC9965FFCC9965FFCC9965FFCC99
      65FFCC9965FFCC9965FFCC9965FFCC9965FFCC9965FFCC9965FFCC9965FFCC99
      65FFCC9965FFCC9965FFCC9965FFCC9965FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000807BFFFF9999FFFF6565CCFF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000006565FFFF807BFFFF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000424D3E000000000000003E000000
      2800000040000000100000000100010000000000800000000000000000000000
      000000000000000000000000FFFFFF0000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000}
  end
  object HtPopupMenu1: THtPopupMenu
    AutoHotkeys = maManual
    Images = ImageList1
    OwnerDraw = True
    Left = 592
    Top = 240
    object Normalitem1: TMenuItem
      Caption = 'Normal item'
    end
    object Itemwithbboldbiitalicitext1: TMenuItem
      Caption = 
        '<span style="color: green"> Item with <b>bold</b> <i>italic</i> ' +
        'text'
    end
    object Itemwithimgsrc1image1: TMenuItem
      Caption = 'Item with <img src="1"> image'
    end
    object spanstylefontsize14ptItemwithlargetextspan1: TMenuItem
      Caption = '<span style="font-size: 14pt">Item with large text</span>'
    end
  end
end
