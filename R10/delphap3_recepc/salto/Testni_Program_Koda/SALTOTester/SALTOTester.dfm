object Form1: TForm1
  Left = 0
  Top = 0
  BorderStyle = bsToolWindow
  Caption = 'SALTO Tester'
  ClientHeight = 537
  ClientWidth = 959
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object cxPageControl1: TcxPageControl
    Left = 0
    Top = 0
    Width = 959
    Height = 537
    Align = alClient
    TabOrder = 0
    Properties.ActivePage = tab_CN
    Properties.CustomButtons.Buttons = <>
    ClientRectBottom = 533
    ClientRectLeft = 4
    ClientRectRight = 955
    ClientRectTop = 24
    object tab_CN: TcxTabSheet
      Caption = 'CN'
      ImageIndex = 0
      object Label1: TLabel
        Left = 6
        Top = 6
        Width = 45
        Height = 13
        Caption = 'Encoder*'
      end
      object Label2: TLabel
        Left = 6
        Top = 33
        Width = 53
        Height = 13
        Caption = 'Retention*'
      end
      object Label5: TLabel
        Left = 3
        Top = 65
        Width = 51
        Height = 13
        Caption = '1st Room*'
      end
      object Label6: TLabel
        Left = 6
        Top = 87
        Width = 48
        Height = 13
        Caption = '2nd Room'
      end
      object Label7: TLabel
        Left = 8
        Top = 114
        Width = 46
        Height = 13
        Caption = '3rd Room'
      end
      object Label8: TLabel
        Left = 8
        Top = 141
        Width = 46
        Height = 13
        Caption = '4th Room'
      end
      object Label9: TLabel
        Left = 9
        Top = 165
        Width = 108
        Height = 13
        Caption = 'AuthorisationsGranted'
      end
      object Label10: TLabel
        Left = 9
        Top = 192
        Width = 102
        Height = 13
        Caption = 'AuthorisationsDenied'
      end
      object Label11: TLabel
        Left = 9
        Top = 219
        Width = 50
        Height = 13
        Caption = 'Start Date'
      end
      object Label12: TLabel
        Left = 9
        Top = 246
        Width = 44
        Height = 13
        Caption = 'End Date'
      end
      object Label13: TLabel
        Left = 8
        Top = 273
        Width = 70
        Height = 13
        Caption = 'Operator Data'
      end
      object Label14: TLabel
        Left = 8
        Top = 300
        Width = 61
        Height = 13
        Caption = 'Track 1 Data'
      end
      object Label15: TLabel
        Left = 8
        Top = 327
        Width = 61
        Height = 13
        Caption = 'Track 2 Data'
      end
      object Label16: TLabel
        Left = 8
        Top = 354
        Width = 61
        Height = 13
        Caption = 'Track 3 Data'
      end
      object Label17: TLabel
        Left = 12
        Top = 381
        Width = 90
        Height = 13
        Caption = 'Serial Number Ret.'
      end
      object Label64: TLabel
        Left = 12
        Top = 408
        Width = 60
        Height = 13
        Caption = 'Num. Copies'
      end
      object ed_cn_encoder: TcxMaskEdit
        Left = 122
        Top = 3
        Properties.MaskKind = emkRegExpr
        TabOrder = 0
        Text = 'ENCODER_1'
        Width = 121
      end
      object btnSendCN: TcxButton
        Left = 3
        Top = 440
        Width = 75
        Height = 25
        Caption = 'Send'
        TabOrder = 1
        OnClick = btnSendCNClick
      end
      object cb_cn_RetentionMode: TcxComboBox
        Left = 122
        Top = 30
        Properties.Items.Strings = (
          'R'
          'E'
          'T')
        TabOrder = 2
        Text = 'E'
        Width = 121
      end
      object ed_cn_room1: TcxTextEdit
        Left = 123
        Top = 57
        TabOrder = 3
        Text = 'HGOLF_101'
        Width = 121
      end
      object ed_cn_room2: TcxTextEdit
        Left = 123
        Top = 84
        TabOrder = 4
        Width = 121
      end
      object ed_cn_room3: TcxTextEdit
        Left = 123
        Top = 111
        TabOrder = 5
        Width = 121
      end
      object ed_cn_room4: TcxTextEdit
        Left = 123
        Top = 138
        TabOrder = 6
        Width = 121
      end
      object ed_cn_authgranted: TcxTextEdit
        Left = 123
        Top = 162
        TabOrder = 7
        Width = 534
      end
      object ed_cn_authdenied: TcxTextEdit
        Left = 123
        Top = 189
        TabOrder = 8
        Width = 534
      end
      object cn_StartDate: TcxDateEdit
        Left = 123
        Top = 216
        EditValue = 0d
        Properties.DisplayFormat = 'dd.mm.yyyy hh:mm:ss'
        Properties.Kind = ckDateTime
        TabOrder = 9
        Width = 190
      end
      object cn_EndDate: TcxDateEdit
        Left = 123
        Top = 243
        EditValue = 0d
        Properties.DisplayFormat = 'dd.mm.yyyy hh:mm:ss'
        Properties.Kind = ckDateTime
        TabOrder = 10
        Width = 190
      end
      object ed_cn_Operator: TcxTextEdit
        Left = 123
        Top = 270
        TabOrder = 11
        Width = 121
      end
      object ed_cn_Track1Data: TcxTextEdit
        Left = 123
        Top = 297
        TabOrder = 12
        Width = 534
      end
      object ed_cn_Track2Data: TcxTextEdit
        Left = 123
        Top = 324
        TabOrder = 13
        Width = 534
      end
      object ed_cn_Track3Data: TcxTextEdit
        Left = 123
        Top = 351
        TabOrder = 14
        Width = 534
      end
      object cb_cn_serial: TcxComboBox
        Left = 123
        Top = 378
        Properties.Items.Strings = (
          '0'
          '1'
          '2')
        TabOrder = 15
        Text = '1'
        Width = 121
      end
      object cn_ed_NumCopies: TcxTextEdit
        Left = 122
        Top = 405
        TabOrder = 16
        Text = '0'
        Width = 121
      end
    end
    object tab_CC: TcxTabSheet
      Caption = 'CC'
      ImageIndex = 1
      object Label18: TLabel
        Left = 14
        Top = 14
        Width = 45
        Height = 13
        Caption = 'Encoder*'
      end
      object Label19: TLabel
        Left = 17
        Top = 200
        Width = 102
        Height = 13
        Caption = 'AuthorisationsDenied'
      end
      object Label20: TLabel
        Left = 17
        Top = 227
        Width = 50
        Height = 13
        Caption = 'Start Date'
      end
      object Label21: TLabel
        Left = 17
        Top = 254
        Width = 44
        Height = 13
        Caption = 'End Date'
      end
      object Label22: TLabel
        Left = 16
        Top = 281
        Width = 70
        Height = 13
        Caption = 'Operator Data'
      end
      object Label23: TLabel
        Left = 16
        Top = 308
        Width = 61
        Height = 13
        Caption = 'Track 1 Data'
      end
      object Label24: TLabel
        Left = 16
        Top = 335
        Width = 61
        Height = 13
        Caption = 'Track 2 Data'
      end
      object Label25: TLabel
        Left = 16
        Top = 362
        Width = 61
        Height = 13
        Caption = 'Track 3 Data'
      end
      object Label26: TLabel
        Left = 20
        Top = 389
        Width = 90
        Height = 13
        Caption = 'Serial Number Ret.'
      end
      object Label27: TLabel
        Left = 14
        Top = 41
        Width = 53
        Height = 13
        Caption = 'Retention*'
      end
      object Label28: TLabel
        Left = 11
        Top = 73
        Width = 51
        Height = 13
        Caption = '1st Room*'
      end
      object Label29: TLabel
        Left = 14
        Top = 95
        Width = 48
        Height = 13
        Caption = '2nd Room'
      end
      object Label30: TLabel
        Left = 16
        Top = 122
        Width = 46
        Height = 13
        Caption = '3rd Room'
      end
      object Label31: TLabel
        Left = 16
        Top = 149
        Width = 46
        Height = 13
        Caption = '4th Room'
      end
      object Label32: TLabel
        Left = 17
        Top = 173
        Width = 108
        Height = 13
        Caption = 'AuthorisationsGranted'
      end
      object cc_cb_retention: TcxComboBox
        Left = 130
        Top = 38
        Properties.Items.Strings = (
          'R'
          'E'
          'T')
        TabOrder = 0
        Text = 'E'
        Width = 121
      end
      object cc_cb_serial: TcxComboBox
        Left = 131
        Top = 386
        Properties.Items.Strings = (
          '0'
          '1'
          '2')
        TabOrder = 1
        Text = '2'
        Width = 121
      end
      object cc_EndDate: TcxDateEdit
        Left = 131
        Top = 251
        EditValue = 0d
        Properties.DisplayFormat = 'dd.mm.yyyy hh:mm:ss'
        Properties.Kind = ckDateTime
        TabOrder = 2
        Width = 190
      end
      object btnSendCC: TcxButton
        Left = 11
        Top = 432
        Width = 75
        Height = 25
        Caption = 'Send'
        TabOrder = 3
        OnClick = btnSendCCClick
      end
      object cc_StartDate: TcxDateEdit
        Left = 131
        Top = 224
        EditValue = 0d
        Properties.DisplayFormat = 'dd.mm.yyyy hh:mm:ss'
        Properties.Kind = ckDateTime
        TabOrder = 4
        Width = 190
      end
      object cc_ed_authdenied: TcxTextEdit
        Left = 131
        Top = 197
        TabOrder = 5
        Width = 534
      end
      object cc_ed_authgranted: TcxTextEdit
        Left = 131
        Top = 170
        TabOrder = 6
        Width = 534
      end
      object cc_ed_encoder: TcxMaskEdit
        Left = 130
        Top = 11
        Properties.MaskKind = emkRegExpr
        TabOrder = 7
        Text = 'ENCODER_1'
        Width = 121
      end
      object cc_ed_operator: TcxTextEdit
        Left = 131
        Top = 278
        TabOrder = 8
        Width = 121
      end
      object cc_ed_room1: TcxTextEdit
        Left = 131
        Top = 65
        TabOrder = 9
        Text = 'HGOLF_101'
        Width = 121
      end
      object cc_ed_room2: TcxTextEdit
        Left = 131
        Top = 92
        TabOrder = 10
        Width = 121
      end
      object cc_ed_room3: TcxTextEdit
        Left = 131
        Top = 119
        TabOrder = 11
        Width = 121
      end
      object cc_ed_room4: TcxTextEdit
        Left = 131
        Top = 146
        TabOrder = 12
        Width = 121
      end
      object cc_ed_track1data: TcxTextEdit
        Left = 131
        Top = 305
        TabOrder = 13
        Width = 534
      end
      object cc_ed_track2data: TcxTextEdit
        Left = 131
        Top = 332
        TabOrder = 14
        Width = 534
      end
      object cc_ed_track3data: TcxTextEdit
        Left = 131
        Top = 359
        TabOrder = 15
        Width = 534
      end
    end
    object tab_CA: TcxTabSheet
      Caption = 'CA'
      ImageIndex = 2
      object Label33: TLabel
        Left = 22
        Top = 22
        Width = 45
        Height = 13
        Caption = 'Encoder*'
      end
      object Label34: TLabel
        Left = 22
        Top = 49
        Width = 53
        Height = 13
        Caption = 'Retention*'
      end
      object Label35: TLabel
        Left = 19
        Top = 81
        Width = 51
        Height = 13
        Caption = '1st Room*'
      end
      object Label36: TLabel
        Left = 19
        Top = 100
        Width = 70
        Height = 13
        Caption = 'Operator Data'
      end
      object Label37: TLabel
        Left = 19
        Top = 130
        Width = 90
        Height = 13
        Caption = 'Serial Number Ret.'
      end
      object ca_ed_operator: TcxTextEdit
        Left = 138
        Top = 100
        TabOrder = 0
        Width = 121
      end
      object ca_cb_serial: TcxComboBox
        Left = 138
        Top = 127
        Properties.Items.Strings = (
          '0'
          '1'
          '2')
        TabOrder = 1
        Text = '2'
        Width = 121
      end
      object ca_ed_room1: TcxTextEdit
        Left = 139
        Top = 73
        TabOrder = 2
        Text = 'HGOLF_101'
        Width = 121
      end
      object ca_cb_retention: TcxComboBox
        Left = 138
        Top = 46
        Properties.Items.Strings = (
          'R'
          'E'
          'T')
        TabOrder = 3
        Text = 'E'
        Width = 121
      end
      object ca_ed_encoder: TcxMaskEdit
        Left = 138
        Top = 19
        Properties.MaskKind = emkRegExpr
        TabOrder = 4
        Text = 'ENCODER_1'
        Width = 121
      end
      object btnSendCA: TcxButton
        Left = 19
        Top = 168
        Width = 75
        Height = 25
        Caption = 'Send'
        TabOrder = 5
        OnClick = btnSendCAClick
      end
    end
    object tab_CO: TcxTabSheet
      Caption = 'CO'
      ImageIndex = 3
      object Label38: TLabel
        Left = 19
        Top = 19
        Width = 71
        Height = 13
        Caption = 'Room Number:'
      end
      object btnSendCO: TcxButton
        Left = 19
        Top = 43
        Width = 75
        Height = 25
        Caption = 'Send'
        TabOrder = 0
        OnClick = btnSendCOClick
      end
      object co_ed_room: TcxTextEdit
        Left = 96
        Top = 16
        TabOrder = 1
        Text = 'HGOLF_101'
        Width = 121
      end
    end
    object tab_CP: TcxTabSheet
      Caption = 'CP'
      ImageIndex = 4
      object Label39: TLabel
        Left = 19
        Top = 19
        Width = 71
        Height = 13
        Caption = 'Room Number:'
      end
      object cp_ed_room: TcxTextEdit
        Left = 96
        Top = 16
        TabOrder = 0
        Text = 'HGOLF_101'
        Width = 121
      end
      object btnSendCP: TcxButton
        Left = 19
        Top = 43
        Width = 75
        Height = 25
        Caption = 'Send'
        TabOrder = 1
        OnClick = btnSendCPClick
      end
    end
    object tab_LT: TcxTabSheet
      Caption = 'LT'
      ImageIndex = 5
      object Label40: TLabel
        Left = 30
        Top = 30
        Width = 45
        Height = 13
        Caption = 'Encoder*'
      end
      object Label41: TLabel
        Left = 30
        Top = 57
        Width = 53
        Height = 13
        Caption = 'Retention*'
      end
      object lt_ed_encoder: TcxMaskEdit
        Left = 146
        Top = 27
        Properties.MaskKind = emkRegExpr
        TabOrder = 0
        Text = 'ENCODER_1'
        Width = 121
      end
      object lt_cb_retention: TcxComboBox
        Left = 146
        Top = 54
        Properties.Items.Strings = (
          'R'
          'E'
          'T')
        TabOrder = 1
        Text = 'E'
        Width = 121
      end
      object btnSendLT: TcxButton
        Left = 30
        Top = 83
        Width = 75
        Height = 25
        Caption = 'Send'
        TabOrder = 2
        OnClick = btnSendLTClick
      end
    end
    object tab_CCM: TcxTabSheet
      Caption = 'CNM'
      ImageIndex = 6
      object Label43: TLabel
        Left = 14
        Top = 41
        Width = 65
        Height = 13
        Caption = 'Telephone #:'
      end
      object Label44: TLabel
        Left = 14
        Top = 65
        Width = 51
        Height = 13
        Caption = '1st Room*'
      end
      object Label45: TLabel
        Left = 14
        Top = 95
        Width = 48
        Height = 13
        Caption = '2nd Room'
      end
      object Label46: TLabel
        Left = 16
        Top = 122
        Width = 46
        Height = 13
        Caption = '3rd Room'
      end
      object Label47: TLabel
        Left = 16
        Top = 149
        Width = 46
        Height = 13
        Caption = '4th Room'
      end
      object Label48: TLabel
        Left = 3
        Top = 173
        Width = 108
        Height = 13
        Caption = 'AuthorisationsGranted'
      end
      object Label49: TLabel
        Left = 3
        Top = 200
        Width = 102
        Height = 13
        Caption = 'AuthorisationsDenied'
      end
      object Label50: TLabel
        Left = 23
        Top = 227
        Width = 50
        Height = 13
        Caption = 'Start Date'
      end
      object Label51: TLabel
        Left = 29
        Top = 246
        Width = 44
        Height = 13
        Caption = 'End Date'
      end
      object Label52: TLabel
        Left = 3
        Top = 281
        Width = 70
        Height = 13
        Caption = 'Operator Data'
      end
      object Label53: TLabel
        Left = 3
        Top = 308
        Width = 58
        Height = 13
        Caption = 'TxtMessage'
      end
      object cnm_ed_room1: TcxTextEdit
        Left = 138
        Top = 65
        TabOrder = 0
        Text = 'HGOLF_101'
        Width = 121
      end
      object cnm_ed_room2: TcxTextEdit
        Left = 138
        Top = 92
        TabOrder = 1
        Width = 121
      end
      object cnm_ed_room3: TcxTextEdit
        Left = 138
        Top = 119
        TabOrder = 2
        Width = 121
      end
      object cnm_ed_room4: TcxTextEdit
        Left = 138
        Top = 146
        TabOrder = 3
        Width = 121
      end
      object cnm_ed_authgranted: TcxTextEdit
        Left = 138
        Top = 170
        TabOrder = 4
        Width = 534
      end
      object cnm_ed_authdenied: TcxTextEdit
        Left = 138
        Top = 197
        TabOrder = 5
        Width = 534
      end
      object cnm_CardStart: TcxDateEdit
        Left = 138
        Top = 224
        EditValue = 0d
        Properties.DisplayFormat = 'dd.mm.yyyy hh:mm:ss'
        Properties.Kind = ckDateTime
        TabOrder = 6
        Width = 190
      end
      object cnm_CardEnd: TcxDateEdit
        Left = 138
        Top = 251
        EditValue = 0d
        Properties.DisplayFormat = 'dd.mm.yyyy hh:mm:ss'
        Properties.Kind = ckDateTime
        TabOrder = 7
        Width = 190
      end
      object cnm_operator: TcxTextEdit
        Left = 138
        Top = 278
        TabOrder = 8
        Width = 121
      end
      object btnSendCNM: TcxButton
        Left = 138
        Top = 337
        Width = 75
        Height = 25
        Caption = 'Send'
        TabOrder = 9
        OnClick = btnSendCNMClick
      end
      object cnm_tel: TcxTextEdit
        Left = 138
        Top = 38
        TabOrder = 10
        Text = '+38670164945'
        Width = 121
      end
      object cnm_txtmsg: TcxTextEdit
        Left = 138
        Top = 305
        TabOrder = 11
        Text = 'Test\nTest2\nTest3'
        Width = 534
      end
    end
    object tab_CNM: TcxTabSheet
      Caption = 'CCM'
      ImageIndex = 7
      object Label42: TLabel
        Left = 24
        Top = 54
        Width = 65
        Height = 13
        Caption = 'Telephone #:'
      end
      object Label54: TLabel
        Left = 22
        Top = 73
        Width = 51
        Height = 13
        Caption = '1st Room*'
      end
      object Label55: TLabel
        Left = 22
        Top = 103
        Width = 48
        Height = 13
        Caption = '2nd Room'
      end
      object Label56: TLabel
        Left = 24
        Top = 130
        Width = 46
        Height = 13
        Caption = '3rd Room'
      end
      object Label57: TLabel
        Left = 24
        Top = 157
        Width = 46
        Height = 13
        Caption = '4th Room'
      end
      object Label58: TLabel
        Left = 11
        Top = 181
        Width = 108
        Height = 13
        Caption = 'AuthorisationsGranted'
      end
      object Label59: TLabel
        Left = 11
        Top = 208
        Width = 102
        Height = 13
        Caption = 'AuthorisationsDenied'
      end
      object Label60: TLabel
        Left = 31
        Top = 235
        Width = 50
        Height = 13
        Caption = 'Start Date'
      end
      object Label61: TLabel
        Left = 37
        Top = 254
        Width = 44
        Height = 13
        Caption = 'End Date'
      end
      object Label62: TLabel
        Left = 11
        Top = 289
        Width = 70
        Height = 13
        Caption = 'Operator Data'
      end
      object Label63: TLabel
        Left = 11
        Top = 316
        Width = 58
        Height = 13
        Caption = 'TxtMessage'
      end
      object ccm_txtmsg: TcxTextEdit
        Left = 146
        Top = 313
        TabOrder = 0
        Text = 'Test\nTest2\nTest3'
        Width = 534
      end
      object ccm_operator: TcxTextEdit
        Left = 146
        Top = 286
        TabOrder = 1
        Width = 121
      end
      object ccm_CardEnd: TcxDateEdit
        Left = 146
        Top = 259
        EditValue = 0d
        Properties.DisplayFormat = 'dd.mm.yyyy hh:mm:ss'
        Properties.Kind = ckDateTime
        TabOrder = 2
        Width = 190
      end
      object ccm_CardStart: TcxDateEdit
        Left = 146
        Top = 232
        EditValue = 0d
        Properties.DisplayFormat = 'dd.mm.yyyy hh:mm:ss'
        Properties.Kind = ckDateTime
        TabOrder = 3
        Width = 190
      end
      object ccm_ed_authdenied: TcxTextEdit
        Left = 146
        Top = 205
        TabOrder = 4
        Width = 534
      end
      object ccm_ed_authgranted: TcxTextEdit
        Left = 146
        Top = 178
        TabOrder = 5
        Width = 534
      end
      object ccm_ed_room4: TcxTextEdit
        Left = 146
        Top = 154
        TabOrder = 6
        Width = 121
      end
      object ccm_ed_room3: TcxTextEdit
        Left = 146
        Top = 127
        TabOrder = 7
        Width = 121
      end
      object ccm_ed_room2: TcxTextEdit
        Left = 146
        Top = 100
        TabOrder = 8
        Width = 121
      end
      object ccm_ed_room1: TcxTextEdit
        Left = 146
        Top = 73
        TabOrder = 9
        Text = 'HGOLF_101'
        Width = 121
      end
      object ccm_tel: TcxTextEdit
        Left = 146
        Top = 46
        TabOrder = 10
        Text = '+38670164945'
        Width = 121
      end
      object btnSendCCM: TcxButton
        Left = 146
        Top = 345
        Width = 75
        Height = 25
        Caption = 'Send'
        TabOrder = 11
        OnClick = btnSendCCMClick
      end
    end
    object tab_P: TcxTabSheet
      Caption = 'P'
      ImageIndex = 9
      object Label65: TLabel
        Left = 8
        Top = 8
        Width = 41
        Height = 13
        Caption = 'St Linije:'
      end
      object Label66: TLabel
        Left = 8
        Top = 35
        Width = 43
        Height = 13
        Caption = 'Encoder:'
      end
      object Label69: TLabel
        Left = 3
        Top = 88
        Width = 66
        Height = 13
        Caption = 'Text To Write'
      end
      object Label70: TLabel
        Left = 6
        Top = 61
        Width = 53
        Height = 13
        Caption = 'Retention*'
      end
      object p_cb_stlinije: TcxComboBox
        Left = 88
        Top = 5
        Properties.Items.Strings = (
          '1'
          '2'
          '3')
        TabOrder = 0
        Text = '1'
        Width = 121
      end
      object P_ed_encoder: TcxTextEdit
        Left = 88
        Top = 32
        TabOrder = 1
        Text = 'ENCODER_1'
        Width = 121
      end
      object p_texttowrite: TcxTextEdit
        Left = 88
        Top = 85
        TabOrder = 2
        Width = 417
      end
      object btnSendP: TcxButton
        Left = 3
        Top = 120
        Width = 75
        Height = 25
        Caption = 'Send'
        TabOrder = 3
        OnClick = btnSendPClick
      end
      object p_cb_retention: TcxComboBox
        Left = 88
        Top = 59
        Properties.Items.Strings = (
          'R'
          'E'
          'T')
        TabOrder = 4
        Text = 'E'
        Width = 121
      end
    end
    object tab_L: TcxTabSheet
      Caption = 'L'
      ImageIndex = 10
      object Label67: TLabel
        Left = 16
        Top = 16
        Width = 41
        Height = 13
        Caption = 'St Linije:'
      end
      object Label68: TLabel
        Left = 16
        Top = 43
        Width = 43
        Height = 13
        Caption = 'Encoder:'
      end
      object Label71: TLabel
        Left = 14
        Top = 69
        Width = 53
        Height = 13
        Caption = 'Retention*'
      end
      object l_cb_stlinije: TcxComboBox
        Left = 96
        Top = 13
        Properties.Items.Strings = (
          '1'
          '2'
          '3')
        TabOrder = 0
        Text = '1'
        Width = 121
      end
      object l_ed_encoder: TcxTextEdit
        Left = 96
        Top = 40
        TabOrder = 1
        Text = 'ENCODER_1'
        Width = 121
      end
      object btnSendL: TcxButton
        Left = 11
        Top = 104
        Width = 75
        Height = 25
        Caption = 'Send'
        TabOrder = 2
        OnClick = btnSendLClick
      end
      object l_cb_retention: TcxComboBox
        Left = 96
        Top = 67
        Properties.Items.Strings = (
          'R'
          'E'
          'T')
        TabOrder = 3
        Text = 'E'
        Width = 121
      end
    end
    object tab_Settings: TcxTabSheet
      Caption = 'Settings'
      ImageIndex = 8
      object Label3: TLabel
        Left = 22
        Top = 6
        Width = 10
        Height = 13
        Caption = 'IP'
      end
      object Label4: TLabel
        Left = 22
        Top = 33
        Width = 27
        Height = 13
        Caption = 'PORT'
      end
      object edIP: TcxTextEdit
        Left = 72
        Top = 3
        TabOrder = 0
        Text = '192.168.1.176'
        Width = 121
      end
      object edPort: TcxTextEdit
        Left = 72
        Top = 30
        TabOrder = 1
        Text = '8200'
        Width = 121
      end
    end
  end
end
