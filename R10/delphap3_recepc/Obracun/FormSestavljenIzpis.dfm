object frmSestavljenIzpis: TfrmSestavljenIzpis
  Left = 428
  Top = 27
  Caption = 'SESTAVLJENI IZPISI'
  ClientHeight = 865
  ClientWidth = 993
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  KeyPreview = True
  Position = poScreenCenter
  Scaled = False
  OnCreate = FormCreate
  OnKeyPress = FormKeyPress
  OnShow = FormShow
  TextHeight = 13
  object PnlSPodaj: TPanel
    Left = 0
    Top = 824
    Width = 993
    Height = 41
    Align = alBottom
    TabOrder = 7
    ExplicitTop = 823
    ExplicitWidth = 989
    DesignSize = (
      993
      41)
    object CBPreview: TCheckBox
      Left = 16
      Top = 3
      Width = 121
      Height = 17
      Caption = 'Predogled tiskanja'
      Checked = True
      State = cbChecked
      TabOrder = 2
    end
    object cbLandscape: TCheckBox
      Left = 16
      Top = 22
      Width = 121
      Height = 17
      Caption = 'Landscape'
      TabOrder = 4
    end
    object OKBtn: TcxButton
      Left = 511
      Top = 10
      Width = 75
      Height = 25
      Anchors = [akTop, akRight]
      Caption = 'Prika'#382'i'
      OptionsImage.Glyph.SourceDPI = 96
      OptionsImage.Glyph.Data = {
        424D360400000000000036000000280000001000000010000000010020000000
        000000000000C40E0000C40E00000000000000000000FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00C9D8
        C9FF2E672EFFBECFBEFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0083A7
        83FF007800FF156C15FFB7C9B7FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00417D
        41FF00B200FF00AC00FF116B11FF9EB79EFFFFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00D7E3D7FF1679
        16FF00CA00FF00CF00FF00BE00FF087308FF9AB79AFFFFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009DBD9DFF039D
        03FF00DB00FF00DA00FF00E000FF00CF00FF008300FF8BB08BFFFFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0068A068FF00CA
        00FF00F100FF00D300FF00D500FF00EE00FF00E900FF049504FF75A775FFFCFD
        FCFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00E9F2E9FF329B32FF00F3
        00FF00DD00FF238E23FF369136FF00B100FF00E900FF00FE00FF00AE00FF70A7
        70FFF0F6F0FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00C1DBC1FF0CB30CFF08ED
        08FF219721FFCDE1CDFFF7FAF7FF97C197FF37A037FF01C001FF0AF50AFF0BBE
        0BFF55A255FFEFF6EFFFFFFFFF00FFFFFF00FFFFFF008CC38CFF18B918FF23A4
        23FFC6DFC6FFFFFFFF00FFFFFF00FFFFFF00E8F2E8FF97C697FF2AA22AFF1BCE
        1BFF1FBD1FFF4BA64BFFE5F2E5FFFFFFFF00FFFFFF0038A238FF189718FFBEDD
        BEFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00ECF5ECFF88C4
        88FF35AF35FF19A719FF3BA03BFFE3F2E3FFFFFFFF0031A231FFB6DDB6FFFFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00E5F2E5FF83C783FF1D9A1DFF259E25FFD0EBD0FFE2F2E2FFFFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00DCF0DCFF79C97CFF4CB952FFFFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00}
      OptionsImage.Margin = 2
      TabOrder = 0
      OnClick = OKBtnClick
      ExplicitLeft = 507
    end
    object RzButton1: TcxButton
      Left = 791
      Top = 10
      Width = 75
      Height = 25
      Anchors = [akTop, akRight]
      Caption = 'Natisni'
      OptionsImage.Glyph.SourceDPI = 96
      OptionsImage.Glyph.Data = {
        424D360400000000000036000000280000001000000010000000010020000000
        000000000000C40E0000C40E00000000000000000000FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF009C9C9CFFFF00FF00FF00FF00FF00FF008484
        84FF848484FF8C8C8CFFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF009C9C9CFF9C9C9CFFD6CECEFF949494FF393939FF525252FF9C94
        94FFC6C6C6FFD6D6D6FF848484FFFF00FF00FF00FF00FF00FF00FF00FF009C9C
        9CFF9C9C9CFFF7F7F7FFFFFFFFFFD6D6D6FF9C9C9CFF424242FF211821FF2118
        21FF313131FF636363FF848484FF8C8C8CFFFF00FF00948C8CFF9C9C9CFFEFEF
        EFFFFFFFFFFFEFE7E7FFC6C6C6FF9C9C9CFF8C8C8CFF949494FF848484FF6363
        63FF393939FF182121FF211821FF737373FFFF00FF009C9C9CFFE7E7E7FFE7E7
        E7FFBDBDBDFFA5A5A5FFB5ADADFFC6BDBDFFA5A5A5FF949494FF948C8CFF9494
        94FF9C9494FF8C8C8CFF6B6B6BFF848484FFFF00FF00949494FFADADADFFA5A5
        A5FFADADADFFC6C6C6FFD6D6D6FFEFEFEFFFEFEFEFFFDEDEDEFFC6C6C6FFADAD
        ADFF9C9C9CFF948C8CFF949494FF8C8C8CFFFF00FF00948C8CFFADADADFFC6C6
        C6FFCECECEFFC6C6C6FFDEDEDEFFCECECEFFA5ADA5FFBDBDBDFFCECECEFFD6D6
        D6FFD6D6D6FFC6C6C6FFB5B5B5FF949494FFFF00FF00FF00FF009C9C9CFFCECE
        CEFFCECECEFFDEDEDEFFC6C6C6FFB5B5B5FFA5D6A5FFBDC6BDFFC6A5A5FFADA5
        A5FFA5A5A5FFB5B5B5FFC6BDBDFFA5A5A5FFFF00FF00FF00FF00FF00FF009C9C
        9CFFBDBDBDFFADADADFFADADADFFE7E7E7FFF7EFEFFFEFEFEFFFEFE7DEFFD6D6
        D6FFCECECEFFB5B5B5FF949494FFFF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF009C9C9CFFD6D6D6FFCECECEFF9C9C9CFFBDBDBDFFD6D6D6FFD6D6D6FFD6D6
        D6FFC6C6C6FFADADADFFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FFE7E7FFFFDECEFFE7C6BDFFE7C6BDFFE7CEC6FFDED6CEFFCECE
        CEFF949494FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00CE9C9CFFFFDECEFFFFCEBDFFFFC6ADFFFFBDA5FFFFAD9CFFFF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00CE9C9CFFFFDECEFFFFCEBDFFFFC6ADFFFFBDA5FFF7AD94FFFF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00CE9C9CFFFFDECEFFFFCEBDFFFFC6ADFFFFBDA5FFF7AD9CFFFF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00CE9C9CFFFFE7D6FFFFDECEFFFFCEBDFFFFC6ADFFFFBDA5FFF7AD9CFFFF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00CE9C9CFFCE9C9CFFCE9C9CFFCE9C9CFFF7AD9CFFF7AD9CFFFF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
      OptionsImage.Margin = 2
      TabOrder = 5
      OnClick = RzButton1Click
      ExplicitLeft = 787
    end
    object CancelBtn: TcxButton
      Left = 885
      Top = 10
      Width = 75
      Height = 25
      Anchors = [akTop, akRight]
      Cancel = True
      Caption = 'Zapri'
      ModalResult = 2
      OptionsImage.Glyph.SourceDPI = 96
      OptionsImage.Glyph.Data = {
        424D360400000000000036000000280000001000000010000000010020000000
        000000000000C40E0000C40E00000000000000000000FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF008C6363FF424242FFFF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF008C6363FF9A6666FFB96666FFBB6868FF424242FFFF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF008C63
        63FF9A6666FFC66A6BFFD26869FFD26869FFC36869FF424242FF9A6666FF9A66
        66FF9A6666FF9A6666FF9A6666FF9A6666FFFF00FF00FF00FF00FF00FF009A66
        66FFD16D6EFFD16D6EFFD16D6EFFCF6C6EFFC76A6DFF424242FFC0797AFFDF89
        8AFFF29394FFF5A7A5FFF5A7A5FF9A6666FFFF00FF00FF00FF00FF00FF009A66
        66FFD16D6EFFD16D6EFFD47071FFD27072FFCC6E71FF424242FF009600FF0096
        00FF009600FF009600FFF5A7A5FF9A6666FFFF00FF00FF00FF00FF00FF009A66
        66FFD57273FFD57273FFD97576FFD87677FFD07275FF424242FF009600FF0096
        00FF009600FF009600FFF5A7A5FF9A6666FFFF00FF00FF00FF00FF00FF009A66
        66FFE37D7EFFE37D7EFFE37D7EFFE68081FFD37476FF424242FF009600FF0080
        00FF008000FF008000FFF5A7A5FF9A6666FFFF00FF00FF00FF00FF00FF009A66
        66FFF08788FFE98182FFEC9697FFFADCDCFFD8888AFF424242FF008000FF0080
        00FF006400FF006400FFF5A7A5FF9A6666FFFF00FF00FF00FF00FF00FF009A66
        66FFF08788FFEE8687FFF0999AFFFFFFFFFFDA888AFF424242FFFACCAAFFF7B5
        84FFF7B584FFF7B584FFF5A7A5FF9A6666FFFF00FF00FF00FF00FF00FF009A66
        66FFF18B8CFFF48E8FFFF28B8CFFF48C8DFFDC7F80FF424242FFFACCAAFFFBD6
        BBFFFBD6BBFFFBD6BBFFF5A7A5FF9A6666FFFF00FF00FF00FF00FF00FF009A66
        66FFF18B8CFFF79091FFF79192FFF18D8EFFE08585FF424242FFFACCAAFFFBD6
        BBFFFBD6BBFFFBD6BBFFF5A7A5FF9A6666FFFF00FF00FF00FF00FF00FF009A66
        66FFF18B8CFFF99495FFFA9495FFF39192FFE38889FF424242FFFACCAAFFFBD6
        BBFFFBD6BBFFFBD6BBFFF5A7A5FF9A6666FFFF00FF00FF00FF00FF00FF009A66
        66FFF18B8CFFF99092FFFC999AFFF99697FFE78C8DFF424242FFFACCAAFFFBD6
        BBFFFBD6BBFFFBD6BBFFF5A7A5FF9A6666FFFF00FF00FF00FF00FF00FF009A66
        66FF9A6666FFE49A98FFF99092FFFF9D9EFFEB8F90FF424242FFFACCAAFFFBD6
        BBFFFBD6BBFFFBD6BBFFF5A7A5FF9A6666FFFF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF009A6666FFB07172FFD78687FFDA8888FF424242FF9A6666FF9A66
        66FF9A6666FF9A6666FF9A6666FF9A6666FFFF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF009A6666FF9A6666FF424242FFFF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
      OptionsImage.Margin = 2
      TabOrder = 1
      ExplicitLeft = 881
    end
    object BitBtn1: TcxButton
      Left = 595
      Top = 10
      Width = 90
      Height = 25
      Anchors = [akTop, akRight]
      Caption = 'Excel - CSV'
      OptionsImage.Glyph.SourceDPI = 96
      OptionsImage.Glyph.Data = {
        424D360400000000000036000000280000001000000010000000010020000000
        000000000000C40E0000C40E00000000000000000000FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FFEFDEFFDEC6B5FFDEBDA5FFE7B594FFE7B594FFE7B58CFFEFAD84FFEFAD
        7BFFEFA573FFF7A56BFFF79C6BFFF79C63FFFF00FF00FF00FF00FF00FF00FF00
        FF00FFEFE7FFFFEFE7FFFFEFE7FFFFEFE7FFFFEFDEFFFFEFDEFFFFE7DEFFFFE7
        DEFFFFE7D6FFFFE7D6FFFFDECEFFF79C63FFFF00FF00FF00FF00FF00FF00FF00
        FF00FFF7EFFFDEB594FFFFF7EFFFFFEFEFFFFFEFE7FFD6AD8CFFB58C6BFFFFEF
        DEFFFFFFF7FFFFE7D6FFFFE7D6FFF7A56BFFFF00FF00FF00FF00FF00FF00FF00
        FF00FFF7EFFFDEB59CFFDEB59CFFDEB594FFD6AD94FFD6AD8CFFB58C6BFFFFEF
        E7FFFFFFF7FFFFEFDEFFFFE7DEFFEFA573FFFF00FF00FF00FF00FF00FF00FF00
        FF00FFFFF7FFDEBDA5FFFFF7F7FFFFF7F7FFFFF7F7FFDEB594FFB58C6BFFFFF7
        EFFFFFFFF7FFFFEFE7FFFFEFDEFFEFA57BFFFF00FF00FF00FF00FF00FF00FF00
        FF00FFFFF7FFE7BDA5FFFFFFF7FFFFFFF7FFFFFFF7FFFFFFF7FFFFF7F7FFFFF7
        EFFFD6AD94FFFFEFE7FFFFEFE7FFEFAD84FFFF00FF0039734AFF6BA573FF639C
        73FF5A9C6BFF4A9463FF42945AFF398C52FF318C52FFDEBD9CFFDEB59CFFDEB5
        94FFDEB594FFFFF7EFFFFFEFE7FFE7AD8CFFFF00FF00427B52FFEFF7EFFFEFF7
        EFFFE7EFE7FFE7EFE7FFDEEFDEFFDEEFDEFF398C52FFFFFFFFFFDEBD9CFFFFFF
        F7FFFFF7F7FFFFF7EFFFFFF7EFFFE7B594FFFF00FF004A845AFFF7FFF7FF2952
        29FF295229FF217B21FF429C5AFF216339FF42945AFFFFFFFFFFE7BDA5FFFFFF
        FFFFFFFFF7FFFFF7F7FFFFF7EFFFE7B59CFFFF00FF0052946BFFF7FFF7FFF7FF
        F7FF298431FF429C5AFF216339FF63A563FF4A9463FFE7C6ADFFE7C6FDFFE7BD
        A5FFE7BDA5FFFFFFF7FFFFF7F7FFE7BD9CFFFF00FF00639C73FFFFFFFFFF4294
        42FF6BB573FF427B4AFF318C31FFE7F7E7FF5A9C6BFFFFFFFFFFE7C6FDFFFFFF
        FFFFFFFFFFFFDEC6ADFFDEBDA5FFDEBDA5FFFF00FF006BAD84FFFFFFFFFF63AD
        6BFF5A945AFFF7FFF7FF52845AFF52845AFF639C73FFFFFFFFFFFFFFFFFFFFFF
        FFFFBDAD9CFFEFCEBDFFE7C6ADFF634A31FFFF00FF007BB58CFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFF7FFF7FFEFF7EFFF6BA57BFFEFCEBDFFFFFFFFFFFFFF
        FFFFC6B5A5FFFFEFDEFF634A31FF18FF10FFFF00FF007BBD8CFF73B584FF6BA5
        7BFF639C73FF528C6BFF4A845AFF427B52FF39734AFFFFFFFFFFFFFFFFFFFFFF
        FFFFC6B5A5FF846B5AFF18FF10FFFF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00D6BDB5FFD6BDB5FFCEBDADFFCEBDADFFCEBDADFFCEBDADFFCEB5FDFFCEB5
        A5FFCEB5A5FF10FF10FFFF00FF00FF00FF00FF00FF00}
      OptionsImage.Margin = 2
      TabOrder = 3
      OnClick = BitBtn1Click
      ExplicitLeft = 591
    end
    object RzButton2: TcxButton
      Left = 691
      Top = 10
      Width = 94
      Height = 25
      Anchors = [akTop, akRight]
      Caption = 'Excel - XLS'
      OptionsImage.Glyph.SourceDPI = 96
      OptionsImage.Glyph.Data = {
        424D360400000000000036000000280000001000000010000000010020000000
        000000000000C40E0000C40E00000000000000000000FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00214A39FF214A
        39FF214A39FF184231FF184231FF184231FF103129FF103129FF103129FF0821
        18FF082118FF082118FF081818FF081818FFFF00FF00FF00FF005AAD63FF5273
        63FF527363FF527363FF527363FF4A6B5AFF4A6B5AFF4A6B5AFF425A5AFF425A
        5AFF425A5AFF425A5AFF425A5AFF081818FFFF00FF00FF00FF0063B573FFEFF7
        EFFFEFF7EFFFE7EFE7FFE7EFE7FFDEEFDEFFDEEFDEFFDEEFDEFFDEE7DEFFD6E7
        D6FFD6E7D6FFD6E7D6FF425A5AFF082118FFFF00FF00FF00FF0073BD84FFEFF7
        EFFFEFF7EFFFEFF7EFFFE7EFE7FFE7EFE7FFDEEFDEFFDEEFDEFFDEEFDEFFDEE7
        DEFFD6E7D6FFD6E7D6FF425A5AFF082118FFFF00FF00FF00FF007BC684FFEFF7
        EFFF214229FF214229FF214229FF214229FF214229FF085A10FF318431FF186B
        39FF296342FF213921FF425A5AFF082118FFFF00FF00FF00FF008CC694FFF7FF
        F7FF4A944AFF73BD7BFF6BB573FF5AAD63FF006B00FF9CD6A5FF399442FF2984
        42FF006B00FFDEE7DEFF425A5AFF103129FFFF00FF00FF00FF0094C69CFFF7FF
        F7FFF7FFF7FF4A944AFF63B56BFF006B00FF9CD6A5FF52A55AFF4A9C52FF006B
        00FF217B39FFDEEFDEFF4A6B5AFF103129FFFF00FF00FF00FF009CD6A5FFF7FF
        F7FFF7FFF7FFF7FFF7FF187318FFADD6B5FF5AAD63FF52A55AFF39734AFFE7EF
        E7FFDEEFDEFFDEEFDEFF4A6B5AFF103129FFFF00FF00FF00FF00ADD6B5FFFFFF
        FFFFF7FFF7FF94C69CFFBDDEC6FF6BB573FF63AD6BFF52845AFF52845AFFCEDE
        CEFFE7EFE7FFDEEFDEFF4A6B5AFF184231FFFF00FF00FF00FF00BDDEC6FFFFFF
        FFFF94C69CFFC6E7CEFF7BC684FF73BD7BFF52845AFF73BD7BFF6BB573FF5284
        5AFFCEDECEFFE7EFE7FF527363FF184231FFFF00FF00FF00FF00BDDEC6FFFFFF
        FFFFC6E7CEFF8CC694FF8CC694FF639C63FFF7FFF7FF639C63FF73BD7BFF6BB5
        73FF52845AFFE7EFE7FF527363FF184231FFFF00FF00FF00FF00C6E7CEFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFF7FFF7FFF7FFF7FFF7FFF7FFEFF7EFFFEFF7
        EFFFEFF7EFFFEFF7EFFF527363FF214A39FFFF00FF00FF00FF00CEEFD6FFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF7FFF7FFF7FFF7FFF7FFF7FFEFF7
        EFFFEFF7EFFFEFF7EFFF527363FF214A39FFFF00FF00FF00FF00CEEFD6FFCEEF
        D6FFC6E7CEFFBDDEC6FFBDDEC6FFADD6B5FF9CD6A5FF94C69CFF8CC694FF7BC6
        84FF73BD84FF63B573FF5AAD63FF214A39FFFF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
      OptionsImage.Margin = 2
      TabOrder = 6
      OnClick = RzButton2Click
      ExplicitLeft = 687
    end
  end
  object grd: TcxGrid
    Left = 0
    Top = 690
    Width = 993
    Height = 134
    Align = alClient
    BorderStyle = cxcbsNone
    TabOrder = 8
    Visible = False
    ExplicitWidth = 989
    ExplicitHeight = 133
    object w: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      FilterBox.Visible = fvAlways
      ScrollbarAnnotations.CustomAnnotations = <>
      DataController.DataSource = dss
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      Filtering.ColumnPopupMode = fpmExcel
      OptionsData.CancelOnExit = False
      OptionsData.Deleting = False
      OptionsData.DeletingConfirmation = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsView.Footer = True
      OptionsView.FooterMultiSummaries = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.GroupRowStyle = grsOffice11
      object wColumn1: TcxGridDBColumn
        GroupIndex = 0
      end
      object wColumn2: TcxGridDBColumn
        GroupIndex = 1
      end
    end
    object grdLevel1: TcxGridLevel
      GridView = w
    end
  end
  object tb1: TRzToolbar
    Left = 0
    Top = 661
    Width = 993
    Height = 29
    Images = ImageList1
    BorderInner = fsNone
    BorderOuter = fsGroove
    BorderSides = [sdTop]
    BorderWidth = 0
    Color = 15987699
    TabOrder = 9
    Visible = False
    ExplicitWidth = 989
    ToolbarControls = (
      RzToolButton2
      RzToolButton1)
    object RzToolButton1: TRzToolButton
      Left = 29
      Top = 2
      ImageIndex = 0
      OnClick = RzToolButton1Click
    end
    object RzToolButton2: TRzToolButton
      Left = 4
      Top = 2
      ImageIndex = 1
      OnClick = RzToolButton2Click
    end
  end
  object s1: TcxSplitter
    Left = 0
    Top = 653
    Width = 993
    Height = 8
    HotZoneClassName = 'TcxXPTaskBarStyle'
    AlignSplitter = salTop
    Control = GBPolja
    ExplicitWidth = 989
  end
  object g1: TRzGroupBox
    Left = 0
    Top = 0
    Width = 993
    Height = 41
    Align = alTop
    Caption = 'Izbor po'
    Color = 15987699
    TabOrder = 0
    Transparent = True
    ExplicitWidth = 989
    object CBStrm: TRzCheckBox
      Left = 94
      Top = 16
      Width = 116
      Height = 19
      Caption = 'Stro'#353'kovnem mestu'
      Checked = True
      FrameColor = 8409372
      HighlightColor = 2203937
      HotTrack = True
      State = cbChecked
      TabOrder = 1
      Transparent = True
      OnClick = CBStrmClick
      OnExit = CBStrmExit
    end
    object CBDne: TRzCheckBox
      Left = 10
      Top = 16
      Width = 60
      Height = 19
      Caption = 'Datumu'
      Checked = True
      Color = clBtnFace
      FrameColor = 8409372
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      HighlightColor = 2203937
      HotTrack = True
      ParentColor = False
      ParentFont = False
      State = cbChecked
      TabOrder = 0
      Transparent = True
      OnClick = CBDneClick
      OnExit = CBDneExit
    end
    object CBPar: TRzCheckBox
      Left = 230
      Top = 16
      Width = 58
      Height = 19
      Caption = 'Skupini'
      FrameColor = 8409372
      HighlightColor = 2203937
      HotTrack = True
      State = cbUnchecked
      TabOrder = 2
      Transparent = True
      OnClick = CBParClick
      OnExit = CBParExit
    end
    object CBPlac: TRzCheckBox
      Left = 318
      Top = 16
      Width = 64
      Height = 19
      Caption = 'Pla'#269'niku'
      FrameColor = 8409372
      HighlightColor = 2203937
      HotTrack = True
      State = cbUnchecked
      TabOrder = 3
      Transparent = True
      OnClick = CBParClick
      OnExit = CBParExit
    end
    object CBKat: TRzCheckBox
      Left = 407
      Top = 16
      Width = 66
      Height = 19
      Caption = 'Kategoriji'
      FrameColor = 8409372
      HighlightColor = 2203937
      HotTrack = True
      State = cbUnchecked
      TabOrder = 4
      Transparent = True
      OnClick = CBParClick
      OnExit = CBParExit
    end
  end
  object GBDne: TRzGroupBox
    Left = 0
    Top = 41
    Width = 993
    Height = 56
    Align = alTop
    Color = 15987699
    TabOrder = 1
    Transparent = True
    ExplicitWidth = 989
    object Label12: TLabel
      Left = 16
      Top = 12
      Width = 35
      Height = 13
      Caption = 'Od dne'
      Transparent = True
    end
    object Label11: TLabel
      Left = 280
      Top = 12
      Width = 35
      Height = 13
      Caption = 'Do dne'
      Transparent = True
    end
    object MEOdDne: TcxDateEdit
      Left = 5
      Top = 28
      EditValue = 0d
      Properties.AutoSelect = False
      Properties.DateButtons = [btnToday]
      Properties.InputKind = ikMask
      TabOrder = 0
      Width = 121
    end
    object MEDoDne: TcxDateEdit
      Left = 269
      Top = 28
      EditValue = 0d
      Properties.AutoSelect = False
      Properties.DateButtons = [btnToday]
      Properties.InputKind = ikMask
      TabOrder = 1
      Width = 121
    end
  end
  object GBStrm: TRzGroupBox
    Left = 0
    Top = 97
    Width = 993
    Height = 54
    Align = alTop
    Color = 15987699
    TabOrder = 2
    Transparent = True
    ExplicitWidth = 989
    object Label3: TLabel
      Left = 5
      Top = 8
      Width = 112
      Height = 13
      Caption = 'Od stro'#353'kovnega mesta'
      Transparent = True
    end
    object Label4: TLabel
      Left = 269
      Top = 8
      Width = 112
      Height = 13
      Caption = 'Do stro'#353'kovnega mesta'
      Transparent = True
    end
    object STOdStrm: TStaticText
      Left = 77
      Top = 27
      Width = 185
      Height = 18
      AutoSize = False
      BorderStyle = sbsSunken
      Caption = 'STOdStrm'
      Color = clBtnFace
      Font.Charset = EASTEUROPE_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentColor = False
      ParentFont = False
      TabOrder = 1
    end
    object STDoStrm: TStaticText
      Left = 341
      Top = 27
      Width = 185
      Height = 18
      AutoSize = False
      BorderStyle = sbsSunken
      Caption = 'STDoStrm'
      Color = clBtnFace
      Font.Charset = EASTEUROPE_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentColor = False
      ParentFont = False
      TabOrder = 3
    end
    object MEOdStrm: TRzMaskEdit
      Left = 5
      Top = 24
      Width = 63
      Height = 21
      Hint = 'Od stro'#353'kovnega mesta'
      EditMask = '!99999999;1; '
      FlatButtons = True
      Font.Charset = EASTEUROPE_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      FrameColor = 12164479
      FrameHotTrack = True
      FrameVisible = True
      FramingPreference = fpCustomFraming
      MaxLength = 8
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      Text = '        '
      OnChange = MEOdStrmChange
      OnExit = MEOdStrmExit
      OnKeyDown = MEOdStrmKeyDown
    end
    object MEDoStrm: TRzMaskEdit
      Left = 269
      Top = 24
      Width = 63
      Height = 21
      Hint = 'Do stro'#353'kovnega mesta'
      EditMask = '!99999999;1; '
      FlatButtons = True
      Font.Charset = EASTEUROPE_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      FrameColor = 12164479
      FrameHotTrack = True
      FrameVisible = True
      FramingPreference = fpCustomFraming
      MaxLength = 8
      ParentFont = False
      TabOrder = 2
      Text = '        '
      OnChange = MEDoStrmChange
      OnExit = MEDoStrmExit
      OnKeyDown = MEDoStrmKeyDown
    end
  end
  object GBPar: TRzGroupBox
    Left = 0
    Top = 151
    Width = 993
    Height = 52
    Align = alTop
    Color = 15987699
    TabOrder = 3
    Transparent = True
    ExplicitWidth = 989
    object Label10: TLabel
      Left = 5
      Top = 8
      Width = 54
      Height = 13
      Caption = 'Od skupine'
      Transparent = True
    end
    object Label9: TLabel
      Left = 269
      Top = 8
      Width = 54
      Height = 13
      Caption = 'Do skupine'
      Transparent = True
    end
    object STOdPar: TStaticText
      Left = 77
      Top = 27
      Width = 185
      Height = 18
      AutoSize = False
      BorderStyle = sbsSunken
      Caption = 'STOdPar'
      Color = clBtnFace
      Font.Charset = EASTEUROPE_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentColor = False
      ParentFont = False
      TabOrder = 1
    end
    object STDoPar: TStaticText
      Left = 341
      Top = 27
      Width = 185
      Height = 18
      AutoSize = False
      BorderStyle = sbsSunken
      Caption = 'STDoPar'
      Color = clBtnFace
      Font.Charset = EASTEUROPE_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentColor = False
      ParentFont = False
      TabOrder = 3
    end
    object MEOdPar: TRzMaskEdit
      Left = 5
      Top = 24
      Width = 63
      Height = 21
      Hint = 'Do stro'#353'kovnega mesta'
      EditMask = '!9999999999;1; '
      FlatButtons = True
      Font.Charset = EASTEUROPE_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      FrameColor = 12164479
      FrameHotTrack = True
      FrameVisible = True
      FramingPreference = fpCustomFraming
      MaxLength = 10
      ParentFont = False
      TabOrder = 0
      Text = '          '
      OnChange = MEOdParChange
      OnExit = MEOdParExit
      OnKeyDown = MEOdParKeyDown
    end
    object MEDoPar: TRzMaskEdit
      Left = 270
      Top = 25
      Width = 63
      Height = 21
      Hint = 'Do stro'#353'kovnega mesta'
      EditMask = '!9999999999;1; '
      Font.Charset = EASTEUROPE_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      FrameVisible = True
      FramingPreference = fpCustomFraming
      MaxLength = 10
      ParentFont = False
      TabOrder = 2
      Text = '          '
      OnChange = MEDoParChange
      OnExit = MEDoParExit
      OnKeyDown = MEDoParKeyDown
    end
  end
  object GBPlac: TRzGroupBox
    Left = 0
    Top = 203
    Width = 993
    Height = 56
    Align = alTop
    Color = 15987699
    TabOrder = 4
    Transparent = True
    ExplicitWidth = 989
    object Label1: TLabel
      Left = 5
      Top = 10
      Width = 57
      Height = 13
      Caption = 'Od pla'#269'nika'
      Transparent = True
    end
    object Label2: TLabel
      Left = 269
      Top = 10
      Width = 57
      Height = 13
      Caption = 'Do pla'#269'nika'
      Transparent = True
    end
    object STOdPlac: TStaticText
      Left = 77
      Top = 29
      Width = 185
      Height = 18
      AutoSize = False
      BorderStyle = sbsSunken
      Caption = 'STOdPar'
      Color = clBtnFace
      Font.Charset = EASTEUROPE_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentColor = False
      ParentFont = False
      TabOrder = 1
    end
    object STDoPlac: TStaticText
      Left = 341
      Top = 29
      Width = 185
      Height = 18
      AutoSize = False
      BorderStyle = sbsSunken
      Caption = 'STDoPar'
      Color = clBtnFace
      Font.Charset = EASTEUROPE_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentColor = False
      ParentFont = False
      TabOrder = 3
    end
    object MEOdPlac: TRzMaskEdit
      Left = 5
      Top = 26
      Width = 63
      Height = 21
      Hint = 'Do stro'#353'kovnega mesta'
      EditMask = '!9999999999;1; '
      FlatButtons = True
      Font.Charset = EASTEUROPE_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      FrameColor = 12164479
      FrameHotTrack = True
      FrameVisible = True
      FramingPreference = fpCustomFraming
      MaxLength = 10
      ParentFont = False
      TabOrder = 0
      Text = '          '
      OnChange = MEOdPlacChange
      OnExit = MEOdPlacExit
      OnKeyDown = MEOdPlacKeyDown
    end
    object MEDoPlac: TRzMaskEdit
      Left = 269
      Top = 26
      Width = 63
      Height = 21
      Hint = 'Do stro'#353'kovnega mesta'
      EditMask = '!9999999999;1; '
      FlatButtons = True
      Font.Charset = EASTEUROPE_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      FrameColor = 12164479
      FrameVisible = True
      FramingPreference = fpCustomFraming
      MaxLength = 10
      ParentFont = False
      TabOrder = 2
      Text = '          '
      OnChange = MEDoPlacChange
      OnExit = MEDoPlacExit
      OnKeyDown = MEDoPlacKeyDown
    end
  end
  object GBKat: TRzGroupBox
    Left = 0
    Top = 259
    Width = 993
    Height = 56
    Align = alTop
    Color = 15987699
    TabOrder = 5
    Transparent = True
    ExplicitWidth = 989
    object Label5: TLabel
      Left = 5
      Top = 10
      Width = 63
      Height = 13
      Caption = 'Od kategorije'
      Transparent = True
    end
    object Label6: TLabel
      Left = 269
      Top = 10
      Width = 63
      Height = 13
      Caption = 'Do kategorije'
      Transparent = True
    end
    object STOdKat: TStaticText
      Left = 77
      Top = 29
      Width = 185
      Height = 18
      AutoSize = False
      BorderStyle = sbsSunken
      Caption = 'STOdKat'
      Color = clBtnFace
      Font.Charset = EASTEUROPE_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentColor = False
      ParentFont = False
      TabOrder = 1
    end
    object STDoKat: TStaticText
      Left = 341
      Top = 29
      Width = 185
      Height = 18
      AutoSize = False
      BorderStyle = sbsSunken
      Caption = 'STDoKat'
      Color = clBtnFace
      Font.Charset = EASTEUROPE_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentColor = False
      ParentFont = False
      TabOrder = 3
    end
    object MEOdKat: TRzMaskEdit
      Left = 5
      Top = 26
      Width = 63
      Height = 21
      Hint = 'Od stro'#353'kovnega mesta'
      EditMask = '!99999999;1; '
      Font.Charset = EASTEUROPE_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      FrameVisible = True
      FramingPreference = fpCustomFraming
      MaxLength = 8
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      Text = '        '
      OnChange = MEOdKatChange
      OnExit = MEOdKatExit
      OnKeyDown = MEOdKatKeyDown
    end
    object MEDoKat: TRzMaskEdit
      Left = 269
      Top = 26
      Width = 63
      Height = 21
      Hint = 'Do stro'#353'kovnega mesta'
      EditMask = '!99999999;1; '
      Font.Charset = EASTEUROPE_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      FrameVisible = True
      FramingPreference = fpCustomFraming
      MaxLength = 8
      ParentFont = False
      TabOrder = 2
      Text = '        '
      OnChange = MEDoKatChange
      OnExit = MEDoKatExit
      OnKeyDown = MEDoKatKeyDown
    end
  end
  object GBPolja: TRzGroupBox
    Left = 0
    Top = 315
    Width = 993
    Height = 338
    Align = alTop
    Color = 15987699
    TabOrder = 6
    Transparent = True
    ExplicitWidth = 989
    object Label15: TLabel
      Left = 11
      Top = 310
      Width = 69
      Height = 13
      Caption = 'Naslov reporta'
      Transparent = True
    end
    object Label7: TLabel
      Left = 3
      Top = 10
      Width = 77
      Height = 13
      Caption = 'Sortiraj po poljih:'
      Transparent = True
    end
    object Label8: TLabel
      Left = 373
      Top = 6
      Width = 59
      Height = 13
      Caption = 'Prika'#382'i polja:'
      Transparent = True
    end
    object CBPolja: TCheckListBox
      Left = 370
      Top = 22
      Width = 383
      Height = 260
      BorderStyle = bsNone
      ItemHeight = 13
      TabOrder = 0
    end
    object ListSort: TCheckListBox
      Left = 3
      Top = 23
      Width = 328
      Height = 260
      BorderStyle = bsNone
      ItemHeight = 13
      TabOrder = 1
    end
    object EdNaslov: TRzEdit
      Left = 86
      Top = 304
      Width = 667
      Height = 21
      Text = ''
      FrameVisible = True
      FramingPreference = fpCustomFraming
      TabOrder = 2
    end
    object cbPromet: TRzCheckBox
      Left = 772
      Top = 34
      Width = 77
      Height = 19
      Hint = 'Promet samo recepcija ( promet DA )'
      Caption = 'Promet rec.'
      ParentShowHint = False
      ShowHint = True
      State = cbUnchecked
      TabOrder = 3
      Transparent = True
    end
    object ShraniBtn: TcxButton
      Left = 772
      Top = 60
      Width = 73
      Height = 25
      Caption = '&Shrani'
      OptionsImage.Glyph.SourceDPI = 96
      OptionsImage.Glyph.Data = {
        424D360400000000000036000000280000001000000010000000010020000000
        000000000000C40E0000C40E00000000000000000000FF00FF00FF00FF00AD5A
        5AFFAD5252FFA54A4AFFAD9494FFC6CEC6FFCECEC6FFCECEC6FFC6CEC6FFC6CE
        C6FFB59C9CFF9C4242FF9C4242FFA55252FFFF00FF00FF00FF00BD7B73FFCE63
        63FFCE6B6BFFB55A5AFF9C8484FFBDA5A5FFE7CECEFFFFF7F7FFFFFFF7FFF7F7
        F7FFCEB5B5FF942929FF9C3131FFC65A5AFFAD5A5AFFFF00FF00BD7B73FFCE63
        63FFCE6363FFB55A5AFF9C7B7BFF9C4242FFB57373FFE7DEDEFFFFF7F7FFFFFF
        FFFFD6B5B5FF943131FF9C3131FFBD5A5AFFAD5A5AFFFF00FF00BD7B73FFCE63
        63FFCE6363FFB55A5AFFAD8484FF9C3939FF9C3939FFCEBDBDFFEFEFEFFFFFFF
        FFFFE7C6C6FF942929FF943131FFBD5A5AFFAD5A5AFFFF00FF00BD7B73FFCE63
        63FFCE6363FFB55A5AFFB58C8CFF9C4A4AFF943131FFA59C9CFFD6D6D6FFFFFF
        FFFFE7C6C6FF942929FF943131FFBD5A5AFFAD5A5AFFFF00FF00BD7B73FFCE63
        63FFCE6363FFBD5A5AFFC6948CFFC69494FFB58484FFAD8C8CFFBDA5A5FFE7C6
        C6FFDEADADFFA53939FFA53939FFC65A5AFFAD5A5AFFFF00FF00BD7B73FFCE63
        63FFCE6363FFCE6363FFCE6363FFCE6363FFCE6363FFCE6363FFC65A5AFFC65A
        5AFFCE6363FFCE6363FFCE6363FFCE6B6BFFAD525AFFFF00FF00BD7B73FFB552
        52FFB55A5AFFC68484FFD6A5A5FFD6ADADFFD6ADA5FFD6ADADFFD6A5A5FFD6A5
        A5FFD6ADA5FFD6ADADFFD69C9CFFCE6363FFAD5252FFFF00FF00BD7B73FFAD52
        4AFFE7CECEFFF7F7F7FFF7F7EFFFF7F7F7FFF7F7F7FFF7F7F7FFF7F7F7FFF7F7
        F7FFF7F7F7FFF7F7F7FFDEBDBDFFC65A5AFFAD525AFFFF00FF00BD7B73FFB552
        4AFFEFD6D6FFFFF7F7FFF7EFEFFFF7EFEFFFF7EFEFFFF7EFEFFFF7EFEFFFF7EF
        EFFFF7EFEFFFF7F7F7FFDEBDBDFFC65A5AFFAD525AFFFF00FF00BD7B73FFB552
        4AFFEFD6D6FFEFEFEFFFD6D6D6FFD6D6D6FFD6D6D6FFD6D6D6FFD6D6D6FFD6D6
        D6FFD6D6D6FFEFEFEFFFDEBDBDFFC65A5AFFAD525AFFFF00FF00BD7B73FFB552
        4AFFEFD6D6FFEFEFEFFFDED6D6FFDEDEDEFFDEDEDEFFDEDEDEFFDEDEDEFFDEDE
        DEFFDED6D6FFEFEFEFFFDEBDBDFFC65A5AFFAD525AFFFF00FF00BD7B73FFB552
        4AFFEFD6D6FFF7F7EFFFE7DEDEFFE7DEDEFFE7DEDEFFE7DEDEFFE7DEDEFFE7DE
        DEFFE7DEDEFFEFEFEFFFDEBDBDFFC65A5AFFAD525AFFFF00FF00BD7B73FFB552
        4AFFEFD6D6FFEFEFEFFFD6D6D6FFD6D6D6FFD6D6D6FFD6D6D6FFD6D6D6FFD6D6
        D6FFD6D6D6FFEFEFEFFFDEBDBDFFC65A5AFFAD525AFFFF00FF00BD7B73FFB552
        4AFFE7D6CEFFFFF7F7FFF7EFEFFFF7EFEFFFF7EFEFFFF7EFEFFFF7EFEFFFF7EF
        EFFFF7EFEFFFFFF7F7FFDEBDBDFFC65A5AFFAD525AFFFF00FF00FF00FF00AD52
        4AFFCEB5B5FFD6D6D6FFCECECEFFCECECEFFCECECEFFCECECEFFCECECEFFCECE
        CEFFCECECEFFD6D6D6FFCEADADFFA54A4AFFFF00FF00}
      TabOrder = 7
      OnClick = ShraniBtnClick
    end
    object NaloziBtn: TcxButton
      Left = 772
      Top = 92
      Width = 73
      Height = 25
      Caption = '&Nalo'#382'i'
      OptionsImage.Glyph.SourceDPI = 96
      OptionsImage.Glyph.Data = {
        424D360400000000000036000000280000001000000010000000010020000000
        000000000000C40E0000C40E00000000000000000000FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF0029ADD6FF31B5
        DEFF21ADD6FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF0029ADD6FF9CDE
        EFFF84EFFFFF4AC6E7FF21ADD6FF18A5C6FF18A5C6FF18A5C6FFFF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF0029ADD6FF52BD
        E7FF9CFFFFFF94FFFFFF73DEF7FF73DEF7FF73DEF7FF73DEF7FF4AC6E7FF21AD
        D6FF18A5C6FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF0029ADD6FF52BD
        E7FFADFFFFFF8CF7FFFF8CEFFFFF8CEFFFFF8CEFFFFF73DEF7FF73DEF7FF73DE
        F7FF4AC6EFFF21ADD6FFFF00FF00FF00FF00FF00FF00FF00FF0029ADD6FF29AD
        D6FFADDEEFFF94F7FFFF94F7FFFF8CEFFFFF8CEFFFFF8CEFFFFF8CEFFFFF73DE
        F7FF73DEF7FF4AC6EFFFFF00FF00FF00FF00FF00FF00FF00FF0029ADD6FF73DE
        F7FF29ADD6FF9CFFFFFF8CF7FFFF8CF7FFFF8CF7FFFF8CEFFFFF8CEFFFFF8CEF
        FFFF73DEF7FF73DEF7FF18A5C6FFFF00FF00FF00FF00FF00FF0029ADD6FF94F7
        FFFF29ADD6FFADDEEFFFA5EFF7FFA5EFF7FFA5F7FFFF8CEFFFFF8CEFFFFF8CEF
        FFFF73DEF7FF007308FF18A5C6FFFF00FF00FF00FF00FF00FF0029ADD6FF9CFF
        FFFF73DEF7FF29ADD6FF18A5C6FF18A5C6FF18A5C6FFADDEEFFF8CF7FFFF84EF
        FFFF007308FF5AE78CFF007308FF18A5C6FFFF00FF00FF00FF0029ADD6FF9CFF
        FFFF94F7FFFF73DEF7FF73DEF7FF73DEF7FF6BDEF7FF29ADD6FFADDEEFFF0073
        08FF52D67BFF42D66BFF31C64AFF007308FFFF00FF00FF00FF0029ADD6FF9CFF
        FFFF94F7FFFF94F7FFFF94F7FFFF94F7FFFF73DEF7FF73DEF7FF29ADD6FF18A5
        C6FF108C21FF31C64AFF109C21FF18A5C6FFFF00FF00FF00FF0029ADD6FFC6FF
        FFFF94FFFFFF9CFFFFFFD6FFFFFFD6FFFFFF8CEFFFFF94EFFFFF73DEF7FF73DE
        F7FF088410FF18AD29FF088410FFFF00FF00FF00FF00FF00FF0021ADD6FF9CDE
        EFFFC6FFFFFFC6FFFFFF9CDEEFFF18ADD6FF18A5C6FF18A5C6FF18A5C6FF18A5
        C6FF088C10FF08A518FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF0031B5
        DEFF29ADD6FF18A5C6FF18A5C6FFFF00FF00FF00FF00FF00FF00FF00FF00088C
        10FF08A518FF088410FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00007308FF087B08FF088C10FF088C
        10FF087B08FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
      TabOrder = 8
      OnClick = NaloziBtnClick
    end
    object SpeedButton1: TcxButton
      Left = 337
      Top = 24
      Width = 25
      Height = 32
      Caption = '<'
      TabOrder = 4
      OnClick = SpeedButton1Click
    end
    object SpeedButton2: TcxButton
      Left = 337
      Top = 56
      Width = 25
      Height = 32
      Caption = '>'
      TabOrder = 5
      OnClick = SpeedButton2Click
    end
    object SpeedButton3: TcxButton
      Left = 337
      Top = 88
      Width = 25
      Height = 32
      Caption = '>>'
      TabOrder = 6
      OnClick = SpeedButton3Click
    end
  end
  object sqlOsnova: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'SELECT KATEGORIJA, KATEGORIJA_ID, OBRAT_ID, STRMESTO, A.STR_MEST' +
        'O_ID, SM_I.NAZIV as STRMESTO_IZVOR, KONTO,'
      '       DATUM, DAN, DAN_V_TEDNU, MESEC, LETO,'
      '       TIP_PROSTOR_ID, TIP_PROSTORA,'
      '       TIP_GOST, TIP_PROGRAM, PROD_KANAL,'
      '       PARTNER_ID, SKUPINA, GOSTI,'
      '       DRZ, DRZAVA, REGIJA,'
      '       POGODBA_ID, CENIK,'
      
        '       KRITERIJ_ID,KRITERIJ, VRSTA_STORITVE, cast(VRSTA_STORITVE' +
        ' as char)||'#39'-'#39'||VRSTA_STOR as VRSTA_STOR, STORITEV_ID, STORITEV,'
      '       PROMET_DA_NE, DAVEK_PROC,'
      '       sum(St_Nocitev) AS St_Nocitev,'
      '       sum(St_sob) AS St_sob,'
      '       1.0 as Cena,'
      '       sum(KOLICINA) as Kolicina,'
      '       sum(ZNESEK) as Znesek,'
      '       sum(POPUST) as Popust,'
      '       sum(POPUST) / ((100 + DAVEK_PROC)/100) AS Popust_N,'
      '       sum(ZNESEK)-sum(POPUST) as Promet,'
      
        '       (sum(ZNESEK)-sum(POPUST)) / ((100 + DAVEK_PROC)/100) AS O' +
        'snova,'
      
        '       (sum(ZNESEK)-sum(POPUST)) - ((sum(ZNESEK)-sum(POPUST)) / ' +
        '((100 + DAVEK_PROC)/100)) as Davek'
      'from ('
      'SELECT KATEGORIJA.NAZIV AS KATEGORIJA, KATEGORIJA.KATEGORIJA_ID,'
      '       SINT_STORITVE.OBRAT_ID, STR_MESTO.NAZIV as STRMESTO,'
      
        '       decode(nvl(STORITEV_KRITERIJ.STR_MESTO_ID,0),0,SINT_STORI' +
        'TVE.STR_MESTO_ID,STORITEV_KRITERIJ.STR_MESTO_ID) as STR_MESTO_ID' +
        ','
      '       STORITEV_KRITERIJ.KONTO_ID AS KONTO,'
      '       SINT_STORITVE.DATUM,'
      
        '       RPAD(SUBSTR(TO_CHAR(SINT_STORITVE.DATUM,'#39'D'#39'),1,1),1) as D' +
        'AN,'
      
        '       RPAD(SUBSTR(TO_CHAR(SINT_STORITVE.DATUM,'#39'Day'#39'),1,12),12) ' +
        'as DAN_V_TEDNU,'
      
        '       RPAD(SUBSTR(TO_CHAR(SINT_STORITVE.DATUM,'#39'MM'#39')||'#39'-'#39'||TO_CH' +
        'AR(SINT_STORITVE.DATUM,'#39'MON'#39'),1,6),6) AS MESEC,'
      
        '       RPAD(SUBSTR(TO_CHAR(SINT_STORITVE.DATUM,'#39'YYYY'#39'),1,4),4) a' +
        's LETO,'
      
        '       SINT_STORITVE.TIP_PROSTOR_ID, TIP_PROSTOR.NAZIV TIP_PROST' +
        'ORA,'
      
        '       TIP_GOST.NAZIV AS TIP_GOST, TIP_PROGRAM.NAZIV AS TIP_PROG' +
        'RAM, TIP_PRODKANAL.NAZIV AS PROD_KANAL,'
      
        '       PARTNER_ID, PARTNER.NAZIV AS SKUPINA, decode(SINT_STORITV' +
        'E.DOMACI_TUJ,0,'#39'Doma?i'#39','#39'Tuji'#39') as GOSTI,'
      
        '       DRZAVA.OZNAKA AS DRZ, DRZAVA.NAZIV AS DRZAVA, REGIJA.NAZI' +
        'V AS REGIJA,'
      
        '       decode(SIGN(999000-SINT_STORITVE.POGODBA_ID),1,TO_CHAR(SI' +
        'NT_STORITVE.POGODBA_ID)||'#39'-'#39'||POGODBA.KON_OSEBA,VRSTA_CENIKA.NAZ' +
        'IV) as POGODBA_ID,'
      '       VRSTA_CENIKA.NAZIV as CENIK,'
      
        '       STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV AS ' +
        'KRITERIJ,'
      
        '       SINT_STORITVE.VRSTA_STORITVE AS VRSTA_STORITVE, VRSTA_STO' +
        'RITVE.NAZIV AS VRSTA_STOR,'
      
        '       SINT_STORITVE.STORITEV_ID, STORITEV.NAZIV AS STORITEV, ST' +
        'ORITEV_KRITERIJ.PROMET_DA_NE,'
      '       SINT_STORITVE.DAVEK_PROC,'
      
        '       sum(decode(STORITEV.VRSTA_STORITVE,1,SINT_STORITVE.KOLICI' +
        'NA,0)) AS St_Nocitev,'
      '       0.0 AS ST_SOB,'
      '       1.0 as Cena,'
      '       sum(SINT_STORITVE.KOLICINA) as Kolicina,'
      '       sum(SINT_STORITVE.ZNESEK) as Znesek,'
      '       0.0 as Popust,'
      '       sum(SINT_STORITVE.ZNESEK) as Promet,'
      
        '       round(sum(SINT_STORITVE.ZNESEK) / ((100 + SINT_STORITVE.D' +
        'AVEK_PROC)/100),2) AS Osnova,'
      
        '       (sum(SINT_STORITVE.ZNESEK) - round(sum(SINT_STORITVE.ZNES' +
        'EK) / ((100 + SINT_STORITVE.DAVEK_PROC)/100),2)) as Davek'
      
        'FROM SINT_STORITVE, KATEGORIJA, TIP_PROSTOR, STORITEV, VRSTA_STO' +
        'RITVE, STORITEV_KRITERIJ, STR_MESTO, TIP_GOST, TIP_PROGRAM, TIP_' +
        'PRODKANAL,'
      '     PARTNER, DRZAVA, VRSTA_CENIKA, POGODBA, REGIJA'
      'WHERE SINT_STORITVE.OBRAT_ID=STR_MESTO.STR_MESTO_ID and'
      
        '      SINT_STORITVE.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+) ' +
        'and'
      
        '      SINT_STORITVE.VRSTA_STORITVE = VRSTA_STORITVE.VRSTA_STORIT' +
        'VE(+) and'
      '      SINT_STORITVE.STORITEV_ID = STORITEV.STORITEV_ID(+) and'
      '      NVL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1 and'
      
        '      (NVL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITERIJ.' +
        'OBRAT_ID=SINT_STORITVE.OBRAT_ID) and'
      
        '      STORITEV.KRITERIJ_ID_1 = STORITEV_KRITERIJ.KRITERIJ_ID(+) ' +
        'and'
      '      DRZAVA.REGIJA_ID = REGIJA.REGIJA_ID(+) and'
      
        '      SINT_STORITVE.KATEGORIJA_ID = KATEGORIJA.KATEGORIJA_ID(+) ' +
        'and'
      
        '      SINT_STORITVE.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID(' +
        '+) and'
      '      SINT_STORITVE.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+) and'
      
        '      SINT_STORITVE.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID(' +
        '+) and'
      '      SINT_STORITVE.TIP_PK_ID = TIP_PRODKANAL.TIP_PK_ID(+) and'
      '      SINT_STORITVE.SKUPINA_ID = PARTNER.PARTNER_ID(+) and'
      '      SINT_STORITVE.DRZAVA_ID = DRZAVA.DRZAVA_ID(+) and'
      '      SINT_STORITVE.POGODBA_ID = POGODBA.POGODBA_ID(+) and'
      
        '      decode(SIGN(999000-SINT_STORITVE.POGODBA_ID),1,999000,SINT' +
        '_STORITVE.POGODBA_ID) = VRSTA_CENIKA.CENIK_ID(+) and'
      '      nvl(VRSTA_CENIKA.REC_ZDR,1) = 1 and'
      '      SINT_STORITVE.DATUM >= :DATUMOD and'
      '      SINT_STORITVE.DATUM <= :DATUMDO'
      'GROUP BY'
      '       KATEGORIJA.NAZIV, KATEGORIJA.KATEGORIJA_ID,'
      '       SINT_STORITVE.OBRAT_ID, STR_MESTO.NAZIV,'
      
        '       decode(nvl(STORITEV_KRITERIJ.STR_MESTO_ID,0),0,SINT_STORI' +
        'TVE.STR_MESTO_ID,STORITEV_KRITERIJ.STR_MESTO_ID),'
      '       STORITEV_KRITERIJ.KONTO_ID,'
      '       SINT_STORITVE.DATUM,'
      '       SINT_STORITVE.TIP_PROSTOR_ID, TIP_PROSTOR.NAZIV,'
      '       TIP_GOST.NAZIV, TIP_PROGRAM.NAZIV, TIP_PRODKANAL.NAZIV,'
      '       PARTNER_ID, PARTNER.NAZIV, SINT_STORITVE.DOMACI_TUJ,'
      '       DRZAVA.OZNAKA, DRZAVA.NAZIV, REGIJA.NAZIV,'
      
        '       decode(SIGN(999000-SINT_STORITVE.POGODBA_ID),1,TO_CHAR(SI' +
        'NT_STORITVE.POGODBA_ID)||'#39'-'#39'||POGODBA.KON_OSEBA,VRSTA_CENIKA.NAZ' +
        'IV),'
      '       VRSTA_CENIKA.NAZIV,'
      '       STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV,'
      '       SINT_STORITVE.VRSTA_STORITVE, VRSTA_STORITVE.NAZIV,'
      
        '       SINT_STORITVE.STORITEV_ID, STORITEV.NAZIV, STORITEV_KRITE' +
        'RIJ.PROMET_DA_NE,'
      '       SINT_STORITVE.DAVEK_PROC'
      'union all'
      'SELECT KATEGORIJA.NAZIV AS KATEGORIJA, KATEGORIJA.KATEGORIJA_ID,'
      '       PLACANE_STOR.OBRAT_ID, STR_MESTO.NAZIV as STRMESTO,'
      
        '       decode(nvl(STORITEV_KRITERIJ.STR_MESTO_ID,0),0,PLACANE_ST' +
        'OR.STR_MESTO_ID,STORITEV_KRITERIJ.STR_MESTO_ID) as STR_MESTO_ID,'
      '       STORITEV_KRITERIJ.KONTO_ID AS KONTO,'
      '       PLACANE_STOR.DATUM,'
      
        '       RPAD(SUBSTR(TO_CHAR(PLACANE_STOR.DATUM,'#39'D'#39'),1,1),1) as DA' +
        'N,'
      
        '       RPAD(SUBSTR(TO_CHAR(PLACANE_STOR.DATUM,'#39'Day'#39'),1,12),12) a' +
        's DAN_V_TEDNU,'
      
        '       RPAD(SUBSTR(TO_CHAR(PLACANE_STOR.DATUM,'#39'MM'#39')||'#39'-'#39'||TO_CHA' +
        'R(PLACANE_STOR.DATUM,'#39'MON'#39'),1,6),6) AS MESEC,'
      
        '       RPAD(SUBSTR(TO_CHAR(PLACANE_STOR.DATUM,'#39'YYYY'#39'),1,4),4) as' +
        ' LETO,'
      
        '       PLACANE_STOR.TIP_PROSTOR_ID, TIP_PROSTOR.NAZIV TIP_PROSTO' +
        'RA,'
      
        '       TIP_GOST.NAZIV AS TIP_GOST, TIP_PROGRAM.NAZIV AS TIP_PROG' +
        'RAM, TIP_PRODKANAL.NAZIV AS PROD_KANAL,'
      '       PARTNER.PARTNER_ID, PARTNER.NAZIV AS SKUPINA,'
      
        '       decode(PLACANE_STOR.DRZAVA_ID,1,'#39'Doma?i'#39','#39'Tuji'#39') as GOSTI' +
        ','
      
        '       DRZAVA.OZNAKA AS DRZ, DRZAVA.NAZIV AS DRZAVA, REGIJA.NAZI' +
        'V AS REGIJA,'
      
        '       decode(SIGN(999000-PLACANE_STOR.POGODBA_ID),1,TO_CHAR(PLA' +
        'CANE_STOR.POGODBA_ID)||'#39'-'#39'||POGODBA.KON_OSEBA,VRSTA_CENIKA.NAZIV' +
        ') as POGODBA_ID,'
      '       VRSTA_CENIKA.NAZIV as CENIK,'
      
        '       STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV AS ' +
        'KRITERIJ,'
      
        '       PLACANE_STOR.VRSTA_STORITVE AS VRSTA_STORITVE, VRSTA_STOR' +
        'ITVE.NAZIV AS VRSTA_STOR,'
      
        '       PLACANE_STOR.STORITEV_ID, STORITEV.NAZIV AS STORITEV, STO' +
        'RITEV_KRITERIJ.PROMET_DA_NE,'
      '       PLACANE_STOR.DAVEK,'
      '       0.0 AS St_Nocitev,'
      '       0.0 AS ST_SOB,'
      '       1.0 as CENA,'
      '       0.0 as Kolicina,'
      '       0.0 as Storitve,'
      '       sum(PLACANE_STOR.POPUST) as Popust,'
      '       0.0 as Promet,'
      '       0.0 AS Osnova,'
      '       0.0 as davek'
      
        'FROM PLACANE_STOR, KATEGORIJA, TIP_PROSTOR, STORITEV, VRSTA_STOR' +
        'ITVE, STORITEV_KRITERIJ, STR_MESTO, TIP_GOST, TIP_PROGRAM, TIP_P' +
        'RODKANAL,'
      '     PARTNER, DRZAVA, VRSTA_CENIKA, POGODBA,'
      '     REGIJA, OSEBJE'
      'WHERE PLACANE_STOR.OBRAT_ID=STR_MESTO.STR_MESTO_ID and'
      
        '      PLACANE_STOR.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+) a' +
        'nd'
      
        '      PLACANE_STOR.VRSTA_STORITVE = VRSTA_STORITVE.VRSTA_STORITV' +
        'E(+) and'
      '      PLACANE_STOR.STORITEV_ID = STORITEV.STORITEV_ID(+) and'
      '      NVL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1 and'
      
        '      (NVL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITERIJ.' +
        'OBRAT_ID=PLACANE_STOR.OBRAT_ID) and'
      
        '      STORITEV.KRITERIJ_ID_1 = STORITEV_KRITERIJ.KRITERIJ_ID(+) ' +
        'and'
      '      PLACANE_STOR.KATEGORIJA = KATEGORIJA.KATEGORIJA_ID(+) and'
      
        '      PLACANE_STOR.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID(+' +
        ') and'
      '      PLACANE_STOR.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+) and'
      
        '      PLACANE_STOR.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID(+' +
        ') and'
      '      PLACANE_STOR.TIP_PK_ID = TIP_PRODKANAL.TIP_PK_ID(+) and'
      '      PLACANE_STOR.SKUPINA_ID = PARTNER.PARTNER_ID(+) and'
      '      PLACANE_STOR.DRZAVA_ID = DRZAVA.DRZAVA_ID(+) and'
      '      PLACANE_STOR.POGODBA_ID = POGODBA.POGODBA_ID(+) and'
      
        '      decode(SIGN(999000-PLACANE_STOR.POGODBA_ID),1,999000,PLACA' +
        'NE_STOR.POGODBA_ID) = VRSTA_CENIKA.CENIK_ID(+) and'
      '      DRZAVA.REGIJA_ID = REGIJA.REGIJA_ID(+) and'
      '      PLACANE_STOR.NOSILEC_ID = OSEBJE.OSEBA_ID(+) and'
      '      nvl(VRSTA_CENIKA.REC_ZDR,1) = 1 and'
      '      PLACANE_STOR.DATUM >= :DATUMOD and'
      '      PLACANE_STOR.DATUM <= :DATUMDO'
      'GROUP BY'
      '       KATEGORIJA.NAZIV, KATEGORIJA.KATEGORIJA_ID,'
      '       PLACANE_STOR.OBRAT_ID, STR_MESTO.NAZIV,'
      
        '       decode(nvl(STORITEV_KRITERIJ.STR_MESTO_ID,0),0,PLACANE_ST' +
        'OR.STR_MESTO_ID,STORITEV_KRITERIJ.STR_MESTO_ID),'
      '       STORITEV_KRITERIJ.KONTO_ID,'
      '       PLACANE_STOR.DATUM,'
      '       RPAD(SUBSTR(TO_CHAR(PLACANE_STOR.DATUM,'#39'D'#39'),1,1),1),'
      '       RPAD(SUBSTR(TO_CHAR(PLACANE_STOR.DATUM,'#39'Day'#39'),1,12),12),'
      
        '       RPAD(SUBSTR(TO_CHAR(PLACANE_STOR.DATUM,'#39'MM'#39')||'#39'-'#39'||TO_CHA' +
        'R(PLACANE_STOR.DATUM,'#39'MON'#39'),1,6),6),'
      '       RPAD(SUBSTR(TO_CHAR(PLACANE_STOR.DATUM,'#39'YYYY'#39'),1,4),4),'
      '       PLACANE_STOR.TIP_PROSTOR_ID, TIP_PROSTOR.NAZIV,'
      '       TIP_GOST.NAZIV, TIP_PROGRAM.NAZIV, TIP_PRODKANAL.NAZIV,'
      '       PARTNER.PARTNER_ID, PARTNER.NAZIV,'
      
        '       PLACANE_STOR.DRZAVA_ID, DRZAVA.OZNAKA, DRZAVA.NAZIV, REGI' +
        'JA.NAZIV,'
      
        '       decode(SIGN(999000-PLACANE_STOR.POGODBA_ID),1,TO_CHAR(PLA' +
        'CANE_STOR.POGODBA_ID)||'#39'-'#39'||POGODBA.KON_OSEBA,VRSTA_CENIKA.NAZIV' +
        '),'
      '       VRSTA_CENIKA.NAZIV,'
      '       STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV,'
      '       PLACANE_STOR.VRSTA_STORITVE, VRSTA_STORITVE.NAZIV,'
      
        '       PLACANE_STOR.STORITEV_ID, STORITEV.NAZIV, STORITEV_KRITER' +
        'IJ.PROMET_DA_NE,'
      '       PLACANE_STOR.DAVEK, PLACANE_STOR.GOT_NEGOT, OSEBJE.NAZIV'
      'union all'
      'SELECT KATEGORIJA.NAZIV AS KATEGORIJA, KATEGORIJA.KATEGORIJA_ID,'
      '       P.OBRAT_ID, STR_MESTO.NAZIV as STRMESTO,'
      
        '       decode(nvl(STORITEV_KRITERIJ.STR_MESTO_ID,0),0,P.OBRAT_ID' +
        ',STORITEV_KRITERIJ.STR_MESTO_ID) as STR_MESTO_ID,'
      '       STORITEV_KRITERIJ.KONTO_ID AS KONTO,'
      '       P.DATUM,'
      '       RPAD(SUBSTR(TO_CHAR(P.DATUM,'#39'D'#39'),1,1),1) as DAN,'
      
        '       RPAD(SUBSTR(TO_CHAR(P.DATUM,'#39'Day'#39'),1,12),12) as DAN_V_TED' +
        'NU,'
      
        '       RPAD(SUBSTR(TO_CHAR(P.DATUM,'#39'MM'#39')||'#39'-'#39'||TO_CHAR(P.DATUM,'#39 +
        'MON'#39'),1,6),6) AS MESEC,'
      '       RPAD(SUBSTR(TO_CHAR(P.DATUM,'#39'YYYY'#39'),1,4),4) as LETO,'
      '       P.TIP_PROSTOR_ID, P.NAZIV as TIP_PROSTORA,'
      
        '       TIP_GOST.NAZIV AS TIP_GOST, TIP_PROGRAM.NAZIV AS TIP_PROG' +
        'RAM, TIP_PRODKANAL.NAZIV AS PROD_KANAL,'
      '       P.PARTNER_ID, PARTNER.NAZIV AS SKUPINA,'
      '       decode(P.DRZAVA_ID,1,'#39'Doma?i'#39','#39'Tuji'#39') as GOSTI,'
      
        '       DRZAVA.OZNAKA AS DRZ, DRZAVA.NAZIV AS DRZAVA, REGIJA.NAZI' +
        'V AS REGIJA,'
      
        '       decode(SIGN(999000-P.POGODBA_ID),1,TO_CHAR(P.POGODBA_ID)|' +
        '|'#39'-'#39'||POGODBA.KON_OSEBA,VRSTA_CENIKA.NAZIV) as POGODBA_ID,'
      '       VRSTA_CENIKA.NAZIV as CENIK,'
      
        '       STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV AS ' +
        'KRITERIJ,'
      
        '       VRSTA_STORITVE.VRSTA_STORITVE, VRSTA_STORITVE.NAZIV AS VR' +
        'STA_STOR,'
      
        '       P.STORITEV_ID, STORITEV.NAZIV AS STORITEV, STORITEV_KRITE' +
        'RIJ.PROMET_DA_NE,'
      '       TARIFA.DAVEK_PROC,'
      '       0.0 AS St_Nocitev,'
      '       sum(st_sob) as ST_SOB,'
      '       1.0 as Cena,'
      '       0.0 as Kolicina,'
      '       0.0 as Znesek,'
      '       0.0 as Popust,'
      '       0.0 as Promet,'
      '       0.0 AS Osnova,'
      '       0.0 as Davek'
      'from ('
      'select P.DATUM, P.OBRAT_ID, TIP_PROSTOR.KATEGORIJA_ID,'
      '       TIP_PROSTOR.TIP_PROSTOR_ID, TIP_PROSTOR.NAZIV,'
      '       P.VRSTA_STORITVE,'
      '       P.TIP_GOST_ID,'
      '       P.TIP_PROGRAM_ID,'
      '       P.TIP_PK_ID,'
      '       P.DRZAVA_ID,'
      '       P.PARTNER_ID,'
      '       P.POGODBA_ID,'
      '       P.STORITEV_ID,'
      '       sum(P.ST_SOB) ST_SOB'
      'from ('
      'select distinct'
      '       DATUM, OBRAT_ID, PROSTOR_ID, VRSTA_STORITVE,'
      
        '       min(TIP_GOST_ID) over (partition by DATUM, OBRAT_ID, PROS' +
        'TOR_ID, ST_SOB, VRSTA_STORITVE) as TIP_GOST_ID,'
      
        '       min(TIP_PROGRAM_ID) over (partition by DATUM, OBRAT_ID, P' +
        'ROSTOR_ID, ST_SOB, VRSTA_STORITVE) as TIP_PROGRAM_ID,'
      
        '       min(TIP_PK_ID) over (partition by DATUM, OBRAT_ID, PROSTO' +
        'R_ID, ST_SOB, VRSTA_STORITVE) as TIP_PK_ID,'
      
        '       min(DRZAVA_ID) over (partition by DATUM, OBRAT_ID, PROSTO' +
        'R_ID, ST_SOB, VRSTA_STORITVE) as DRZAVA_ID,'
      
        '       min(SKUPINA_ID) over (partition by DATUM, OBRAT_ID, PROST' +
        'OR_ID, ST_SOB, VRSTA_STORITVE) as PARTNER_ID,'
      
        '       min(POGODBA_ID) over (partition by DATUM, OBRAT_ID, PROST' +
        'OR_ID, ST_SOB, VRSTA_STORITVE) as POGODBA_ID,'
      
        '       min(STORITEV_ID) over (partition by DATUM, OBRAT_ID, PROS' +
        'TOR_ID, ST_SOB, VRSTA_STORITVE) as STORITEV_ID,'
      '       ST_SOB'
      'from ('
      '                          SELECT   OBRACUN.DATUM,'
      '                                   premestitev.obrat_id,'
      '                                   prijava.tip_gost_id,'
      '                                   prijava.tip_program_id,'
      '                                   prijava.tip_pk_id,'
      
        '                                   NVL (prijava.skupina_id, 0) A' +
        'S skupina_id,'
      '                                   gost.drzava_id,'
      '                                   DECODE (SIGN (  999000'
      
        '                                                 - premestitev.p' +
        'ogodba_id'
      '                                                ),'
      '                                           1, 999000,'
      
        '                                           premestitev.pogodba_i' +
        'd'
      '                                          ) AS pogodba_id,'
      '                                   premestitev.vrsta_storitve,'
      '                                   premestitev.storitev_id,'
      '                                   PREMESTITEV.PROSTOR_ID,'
      '                                   COUNT'
      
        '                                      (DISTINCT DECODE (  OBRACU' +
        'N.datum'
      
        '                                                        - prijav' +
        'a.dat_odh,'
      '                                                        0, NULL,'
      
        '                                                        premesti' +
        'tev.prostor_id'
      '                                                       )'
      '                                      ) AS st_sob,'
      
        '                                   0.0 AS kolicina, 0.0 AS stori' +
        'tve,'
      '                                   0.0 AS popust, 0.0 AS promet,'
      '                                   0.0 AS osnova, 0.0 AS davek'
      '                              FROM OBRACUN,'
      '                                   premestitev,'
      '                                   prijava,'
      '                                   gost'
      
        '                             WHERE prijava.gost_id = gost.gost_i' +
        'd(+)'
      
        '                               AND premestitev.prijava_id = prij' +
        'ava.prijava_id'
      
        '                               AND (   (    premestitev.status =' +
        ' '#39'N'#39
      '                                        AND (OBRACUN.datum'
      '                                                BETWEEN TRUNC'
      
        '                                                          (preme' +
        'stitev.dat_zac)'
      
        '                                                    AND premesti' +
        'tev.dat_kon'
      '                                                        - 1'
      '                                            )'
      '                                       )'
      
        '                                    OR (    premestitev.status =' +
        ' '#39'B'#39
      '                                        AND (OBRACUN.datum'
      '                                                BETWEEN   TRUNC'
      
        '                                                             (pr' +
        'emestitev.dat_zac'
      '                                                             )'
      '                                                        + 1'
      
        '                                                    AND premesti' +
        'tev.dat_kon'
      '                                            )'
      '                                       )'
      
        '                                    OR (    premestitev.status =' +
        ' '#39'A'#39
      '                                        AND (OBRACUN.datum'
      '                                                BETWEEN TRUNC'
      
        '                                                          (preme' +
        'stitev.dat_zac)'
      
        '                                                    AND premesti' +
        'tev.dat_kon'
      '                                            )'
      '                                       )'
      '                                   )'
      
        '                               AND PREMESTITEV.DAT_KON >= :DATUM' +
        'OD'
      
        '                               AND Trunc(PREMESTITEV.DAT_ZAC) <=' +
        ' :DATUMDO'
      '                               AND premestitev.prijavljen <> '#39'S'#39
      
        '                               AND premestitev.vrsta_prostora = ' +
        '0'
      
        '                               AND premestitev.vrsta_storitve = ' +
        '3'
      
        '                               and OBRACUN.OBRAT_ID = premestite' +
        'v.obrat_id'
      '                               and OBRACUN.DATUM >= :DATUMOD'
      '                               and OBRACUN.DATUM <= :DATUMDO'
      '                          GROUP BY OBRACUN.DATUM,'
      '                                   premestitev.obrat_id,'
      '                                   prijava.tip_gost_id,'
      '                                   prijava.tip_program_id,'
      '                                   prijava.tip_pk_id,'
      '                                   NVL (prijava.skupina_id, 0),'
      '                                   gost.drzava_id,'
      '                                   DECODE (SIGN (  999000'
      
        '                                                 - premestitev.p' +
        'ogodba_id'
      '                                                ),'
      '                                           1, 999000,'
      
        '                                           premestitev.pogodba_i' +
        'd'
      '                                          ),'
      '                                   premestitev.vrsta_storitve,'
      '                                   premestitev.storitev_id,'
      '                                   PREMESTITEV.PROSTOR_ID'
      '  )) P, PROSTOR, TIP_PROSTOR'
      '  where PROSTOR.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID'
      '    and PROSTOR.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA'
      '    and P.PROSTOR_ID = PROSTOR.PROSTOR_ID'
      '    and P.OBRAT_ID = PROSTOR.OBRAT_ID'
      '  group by P.DATUM, P.OBRAT_ID, TIP_PROSTOR.KATEGORIJA_ID,'
      '       TIP_PROSTOR.TIP_PROSTOR_ID, TIP_PROSTOR.NAZIV,'
      '       P.VRSTA_STORITVE,'
      '       P.TIP_GOST_ID,'
      '       P.TIP_PROGRAM_ID,'
      '       P.TIP_PK_ID,'
      '       P.DRZAVA_ID,'
      '       P.PARTNER_ID,'
      '       P.POGODBA_ID,'
      '       P.STORITEV_ID'
      '  ) P'
      
        '  ,KATEGORIJA, STORITEV, TARIFA, VRSTA_STORITVE, STORITEV_KRITER' +
        'IJ, STR_MESTO, TIP_GOST, TIP_PROGRAM, TIP_PRODKANAL,'
      '     PARTNER, DRZAVA, VRSTA_CENIKA, POGODBA, REGIJA'
      'WHERE P.OBRAT_ID=STR_MESTO.STR_MESTO_ID and'
      '      STORITEV.TARIFA_ID = TARIFA.TARIFA_ID(+) and'
      '      P.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+) and'
      '      1 = VRSTA_STORITVE.VRSTA_STORITVE(+) and'
      '      P.STORITEV_ID = STORITEV.STORITEV_ID(+) and'
      '      NVL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1 and'
      
        '      (NVL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITERIJ.' +
        'OBRAT_ID=P.OBRAT_ID) and'
      
        '      STORITEV.KRITERIJ_ID_1 = STORITEV_KRITERIJ.KRITERIJ_ID(+) ' +
        'and'
      '      DRZAVA.REGIJA_ID = REGIJA.REGIJA_ID(+) and'
      '      P.KATEGORIJA_ID = KATEGORIJA.KATEGORIJA_ID(+) and'
      '      P.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+) and'
      '      P.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID(+) and'
      '      P.TIP_PK_ID = TIP_PRODKANAL.TIP_PK_ID(+) and'
      '      P.PARTNER_ID = PARTNER.PARTNER_ID(+) and'
      '      P.DRZAVA_ID = DRZAVA.DRZAVA_ID(+) and'
      '      P.POGODBA_ID = POGODBA.POGODBA_ID(+) and'
      '      P.POGODBA_ID = VRSTA_CENIKA.CENIK_ID(+) and'
      '      nvl(VRSTA_CENIKA.REC_ZDR,1) = 1'
      'GROUP BY'
      '       KATEGORIJA.NAZIV, KATEGORIJA.KATEGORIJA_ID,'
      '       P.OBRAT_ID, STR_MESTO.NAZIV,'
      
        '       decode(nvl(STORITEV_KRITERIJ.STR_MESTO_ID,0),0,P.OBRAT_ID' +
        ',STORITEV_KRITERIJ.STR_MESTO_ID),'
      '       STORITEV_KRITERIJ.KONTO_ID,'
      '       P.DATUM,'
      '       P.TIP_PROSTOR_ID, P.NAZIV,'
      '       TIP_GOST.NAZIV, TIP_PROGRAM.NAZIV, TIP_PRODKANAL.NAZIV,'
      '       P.PARTNER_ID, PARTNER.NAZIV,'
      
        '       decode(P.DRZAVA_ID,1,'#39'Doma?i'#39','#39'Tuji'#39'), DRZAVA.OZNAKA, DRZ' +
        'AVA.NAZIV, REGIJA.NAZIV,'
      
        '       decode(SIGN(999000-P.POGODBA_ID),1,TO_CHAR(P.POGODBA_ID)|' +
        '|'#39'-'#39'||POGODBA.KON_OSEBA,VRSTA_CENIKA.NAZIV),'
      '       VRSTA_CENIKA.NAZIV,'
      '       STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV,'
      '       VRSTA_STORITVE.VRSTA_STORITVE, VRSTA_STORITVE.NAZIV,'
      
        '       P.STORITEV_ID, STORITEV.NAZIV, STORITEV_KRITERIJ.PROMET_D' +
        'A_NE,'
      '       TARIFA.DAVEK_PROC'
      ') A, STR_MESTO SM_I'
      'where A.STR_MESTO_ID = SM_I.STR_MESTO_ID(+)'
      'group by'
      
        '       KATEGORIJA, KATEGORIJA_ID, OBRAT_ID, STRMESTO, A.STR_MEST' +
        'O_ID, SM_I.NAZIV, KONTO,'
      '       DATUM, DAN, DAN_V_TEDNU, MESEC, LETO,'
      '       TIP_PROSTOR_ID, TIP_PROSTORA,'
      '       TIP_GOST, TIP_PROGRAM, PROD_KANAL,'
      '       PARTNER_ID, SKUPINA, GOSTI,'
      '       DRZ, DRZAVA, REGIJA,'
      '       POGODBA_ID, CENIK,'
      
        '       KRITERIJ_ID,KRITERIJ, VRSTA_STORITVE, VRSTA_STOR,  STORIT' +
        'EV_ID, STORITEV,'
      '       PROMET_DA_NE, DAVEK_PROC'
      'having sum(St_Nocitev) <> 0'
      '    or sum(St_sob) <> 0'
      '    OR sum(KOLICINA) <> 0'
      '    OR sum(ZNESEK) <> 0'
      '    OR sum(POPUST) <> 0')
    Left = 783
    Top = 453
    ParamData = <
      item
        Name = 'DATUMOD'
        DataType = ftDate
        ParamType = ptInput
        Value = 37987d
      end
      item
        Name = 'DATUMDO'
        DataType = ftDate
        ParamType = ptInput
        Value = 38009d
      end>
  end
  object OpenSettings: TOpenDialog
    DefaultExt = 'tom'
    Filter = 'Nastavitve za dinami'#269'ne izpise|*.ssr'
    Left = 894
    Top = 31
  end
  object SaveSettings: TSaveDialog
    DefaultExt = 'tom'
    Filter = 'Nastavitve za dinami'#269'ne izpise|*.ssr'
    Left = 814
    Top = 25
  end
  object sqlOsnovaP: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select KATEGORIJA, KATEGORIJA_ID, OBRAT_ID, STRMESTO, A.STR_MEST' +
        'O_ID, SM_I.NAZIV as STRMESTO_IZVOR, KONTO,'
      '       DATUM, DAN, DAN_V_TEDNU, MESEC, LETO,'
      '       TIP_PROSTOR_ID, TIP_PROSTORA,'
      '       TIP_GOST, TIP_PROGRAM, PROD_KANAL,'
      '       PARTNER_ID, SKUPINA, PLACNIK_ID, PLACNIK, GOSTI,'
      '       DRZ, DRZAVA, REGIJA,'
      '       POGODBA_ID, CENIK,'
      
        '       KRITERIJ_ID,KRITERIJ, VRSTA_STORITVE, cast(VRSTA_STORITVE' +
        ' as char)||'#39'-'#39'||VRSTA_STOR as VRSTA_STOR,  STORITEV_ID, STORITEV' +
        ','
      
        '       PROMET_DA_NE, DAVEK_PROC, ZAVEZANEC, ZAVEZANEC as VRSTA_P' +
        'LACILA, ZAVEZANEC as TIP_PLACILA, OSEBJE,'
      
        '       case OSEBJE_PODROCJE when 2 then '#39'Rezervacija'#39' when 3 the' +
        'n '#39'Prijava'#39' else '#39'Odjava'#39' end OSEBJE_PODROCJE,'
      '       St_Nocitev,'
      '       St_Sob,'
      '       Cena,'
      '       Kolicina,'
      '       Storitve,'
      '       Popust,'
      '       Popust_N,'
      '       Promet,'
      '       Osnova,'
      '       Davek'
      'from ('
      'SELECT KATEGORIJA.NAZIV AS KATEGORIJA, KATEGORIJA.KATEGORIJA_ID,'
      '       PLACANE_STOR.OBRAT_ID, STR_MESTO.NAZIV as STRMESTO,'
      
        '       decode(nvl(STORITEV_KRITERIJ.STR_MESTO_ID,0),0,PLACANE_ST' +
        'OR.STR_MESTO_ID,STORITEV_KRITERIJ.STR_MESTO_ID) as STR_MESTO_ID,'
      '       STORITEV_KRITERIJ.KONTO_ID AS KONTO,'
      '       PLACANE_STOR.DATUM,'
      
        '       RPAD(SUBSTR(TO_CHAR(PLACANE_STOR.DATUM,'#39'D'#39'),1,1),1) as DA' +
        'N,'
      
        '       RPAD(SUBSTR(TO_CHAR(PLACANE_STOR.DATUM,'#39'Day'#39'),1,12),12) a' +
        's DAN_V_TEDNU,'
      
        '       RPAD(SUBSTR(TO_CHAR(PLACANE_STOR.DATUM,'#39'MM'#39')||'#39'-'#39'||TO_CHA' +
        'R(PLACANE_STOR.DATUM,'#39'MON'#39'),1,6),6) AS MESEC,'
      
        '       RPAD(SUBSTR(TO_CHAR(PLACANE_STOR.DATUM,'#39'YYYY'#39'),1,4),4) as' +
        ' LETO,'
      
        '       PLACANE_STOR.TIP_PROSTOR_ID, TIP_PROSTOR.NAZIV TIP_PROSTO' +
        'RA,'
      
        '       TIP_GOST.NAZIV AS TIP_GOST, TIP_PROGRAM.NAZIV AS TIP_PROG' +
        'RAM, TIP_PRODKANAL.NAZIV AS PROD_KANAL,'
      
        '       PARTNER.PARTNER_ID, PARTNER.NAZIV AS SKUPINA, P1.PARTNER_' +
        'ID AS PLACNIK_ID, P1.NAZIV AS PLACNIK,'
      
        '       decode(PLACANE_STOR.DRZAVA_ID,1,'#39'Doma'#269'i'#39','#39'Tuji'#39') as GOSTI' +
        ','
      
        '       DRZAVA.OZNAKA AS DRZ, DRZAVA.NAZIV AS DRZAVA, REGIJA.NAZI' +
        'V AS REGIJA,'
      
        '       decode(SIGN(999000-PLACANE_STOR.POGODBA_ID),1,TO_CHAR(PLA' +
        'CANE_STOR.POGODBA_ID)||'#39'-'#39'||POGODBA.KON_OSEBA,VRSTA_CENIKA.NAZIV' +
        ') as POGODBA_ID,'
      '       VRSTA_CENIKA.NAZIV as CENIK,'
      
        '       STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV AS ' +
        'KRITERIJ,'
      
        '       PLACANE_STOR.VRSTA_STORITVE AS VRSTA_STORITVE, VRSTA_STOR' +
        'ITVE.NAZIV AS VRSTA_STOR,'
      
        '       PLACANE_STOR.STORITEV_ID, STORITEV.NAZIV AS STORITEV, STO' +
        'RITEV_KRITERIJ.PROMET_DA_NE,'
      '       PLACANE_STOR.DAVEK as DAVEK_PROC,'
      
        '       decode(PLACANE_STOR.GOT_NEGOT,0,'#39'DAV'#268'NI NEZAVEZANCI'#39','#39'DAV' +
        #268'NI ZAVEZANCI'#39') AS ZAVEZANEC,'
      
        '       OSEBJE.NAZIV AS OSEBJE, PLACANE_STOR.NOSILEC_PODROCJE AS ' +
        'OSEBJE_PODROCJE,'
      
        '       sum(decode(STORITEV.VRSTA_STORITVE,1,PLACANE_STOR.KOLICIN' +
        'A,0)) AS St_Nocitev,'
      
        '       sum(decode(STORITEV.VRSTA_STORITVE,1,PLACANE_STOR.ST_SOB,' +
        '0)) AS St_Sob,'
      '       1.0 as CENA,'
      '       sum(PLACANE_STOR.KOLICINA) as Kolicina,'
      '       sum(PLACANE_STOR.ZNESEK) as Storitve,'
      '       sum(PLACANE_STOR.POPUST) as Popust,'
      
        '       sum(PLACANE_STOR.POPUST) / ((100 + PLACANE_STOR.DAVEK)/10' +
        '0) AS Popust_N,'
      
        '       sum(PLACANE_STOR.ZNESEK)-sum(PLACANE_STOR.POPUST) as Prom' +
        'et,'
      
        '       (sum(PLACANE_STOR.ZNESEK)-sum(PLACANE_STOR.POPUST)) / ((1' +
        '00 + PLACANE_STOR.DAVEK)/100) AS Osnova,'
      
        '       (sum(PLACANE_STOR.ZNESEK)-sum(PLACANE_STOR.POPUST)) - ((s' +
        'um(PLACANE_STOR.ZNESEK)-sum(PLACANE_STOR.POPUST)) / ((100 + PLAC' +
        'ANE_STOR.DAVEK)/100)) as davek'
      
        'FROM PLACANE_STOR, KATEGORIJA, TIP_PROSTOR, STORITEV, VRSTA_STOR' +
        'ITVE, STORITEV_KRITERIJ, STR_MESTO,'
      '     TIP_GOST, TIP_PROGRAM, TIP_PRODKANAL,'
      '     PARTNER, PARTNER P1,DRZAVA, VRSTA_CENIKA, POGODBA,'
      '     REGIJA, OSEBJE'
      'WHERE PLACANE_STOR.OBRAT_ID=STR_MESTO.STR_MESTO_ID and'
      
        '      PLACANE_STOR.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+) a' +
        'nd'
      
        '      PLACANE_STOR.VRSTA_STORITVE = VRSTA_STORITVE.VRSTA_STORITV' +
        'E(+) and'
      '      PLACANE_STOR.STORITEV_ID = STORITEV.STORITEV_ID(+) and'
      '      NVL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1 and'
      
        '      (NVL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITERIJ.' +
        'OBRAT_ID=PLACANE_STOR.OBRAT_ID) and'
      
        '      STORITEV.KRITERIJ_ID_1 = STORITEV_KRITERIJ.KRITERIJ_ID(+) ' +
        'and'
      '      PLACANE_STOR.KATEGORIJA = KATEGORIJA.KATEGORIJA_ID(+) and'
      
        '      PLACANE_STOR.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID(+' +
        ') and'
      '      PLACANE_STOR.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+) and'
      '      PLACANE_STOR.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+) and'
      
        '      PLACANE_STOR.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID(+' +
        ') and'
      '      PLACANE_STOR.TIP_PK_ID = TIP_PRODKANAL.TIP_PK_ID(+) and'
      '      PLACANE_STOR.SKUPINA_ID = PARTNER.PARTNER_ID(+) and'
      '      PLACANE_STOR.PARTNER_ID = P1.PARTNER_ID(+) and'
      '      PLACANE_STOR.DRZAVA_ID = DRZAVA.DRZAVA_ID(+) and'
      '      PLACANE_STOR.POGODBA_ID = POGODBA.POGODBA_ID(+) and'
      
        '      decode(SIGN(999000-PLACANE_STOR.POGODBA_ID),1,999000,PLACA' +
        'NE_STOR.POGODBA_ID) = VRSTA_CENIKA.CENIK_ID(+) and'
      '      DRZAVA.REGIJA_ID = REGIJA.REGIJA_ID(+) and'
      '      PLACANE_STOR.NOSILEC_ID = OSEBJE.OSEBA_ID(+) and'
      '      nvl(VRSTA_CENIKA.REC_ZDR,1) = 1 and'
      '      PLACANE_STOR.DATUM >= :DATUMOD and'
      '      PLACANE_STOR.DATUM <= :DATUMDO'
      'GROUP BY'
      '       KATEGORIJA.NAZIV, KATEGORIJA.KATEGORIJA_ID,'
      '       PLACANE_STOR.OBRAT_ID, STR_MESTO.NAZIV,'
      
        '       decode(nvl(STORITEV_KRITERIJ.STR_MESTO_ID,0),0,PLACANE_ST' +
        'OR.STR_MESTO_ID,STORITEV_KRITERIJ.STR_MESTO_ID),'
      '       STORITEV_KRITERIJ.KONTO_ID,'
      '       PLACANE_STOR.DATUM,'
      '       RPAD(SUBSTR(TO_CHAR(PLACANE_STOR.DATUM,'#39'D'#39'),1,1),1),'
      '       RPAD(SUBSTR(TO_CHAR(PLACANE_STOR.DATUM,'#39'Day'#39'),1,12),12),'
      '       RPAD(SUBSTR(TO_CHAR(PLACANE_STOR.DATUM,'#39'YYYY'#39'),1,4),4),'
      '       PLACANE_STOR.TIP_PROSTOR_ID, TIP_PROSTOR.NAZIV,'
      '       TIP_GOST.NAZIV, TIP_PROGRAM.NAZIV, TIP_PRODKANAL.NAZIV,'
      
        '       PARTNER.PARTNER_ID, PARTNER.NAZIV, P1.PARTNER_ID, P1.NAZI' +
        'V,'
      
        '       PLACANE_STOR.DRZAVA_ID, DRZAVA.OZNAKA, DRZAVA.NAZIV, REGI' +
        'JA.NAZIV,'
      
        '       decode(SIGN(999000-PLACANE_STOR.POGODBA_ID),1,TO_CHAR(PLA' +
        'CANE_STOR.POGODBA_ID)||'#39'-'#39'||POGODBA.KON_OSEBA,VRSTA_CENIKA.NAZIV' +
        '),'
      '       VRSTA_CENIKA.NAZIV,'
      '       STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV,'
      '       PLACANE_STOR.VRSTA_STORITVE, VRSTA_STORITVE.NAZIV,'
      
        '       PLACANE_STOR.STORITEV_ID, STORITEV.NAZIV, STORITEV_KRITER' +
        'IJ.PROMET_DA_NE,'
      
        '       PLACANE_STOR.DAVEK, decode(PLACANE_STOR.GOT_NEGOT,0,'#39'DAV'#268 +
        'NI NEZAVEZANCI'#39','#39'DAV'#268'NI ZAVEZANCI'#39'),'
      '       OSEBJE.NAZIV, PLACANE_STOR.NOSILEC_PODROCJE'
      ') A, STR_MESTO SM_I'
      'where A.STR_MESTO_ID = SM_I.STR_MESTO_ID(+)')
    Left = 788
    Top = 507
    ParamData = <
      item
        Name = 'DATUMOD'
        DataType = ftDate
        ParamType = ptInput
        Value = 37987d
      end
      item
        Name = 'DATUMDO'
        DataType = ftDate
        ParamType = ptInput
        Value = 38009d
      end>
  end
  object sqlOsnovaKat: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT KATEGORIJA.NAZIV AS KATEGORIJA, KATEGORIJA.KATEGORIJA_ID,'
      '       SM.KATEGORIJA_ID as OBRAT_ID, SM.NAZIV as STRMESTO,'
      '       SINT_STORITVE.STR_MESTO_ID as STR_MESTO_ID,'
      '       SM_I.NAZIV as STRMESTO_IZVOR,'
      '       STORITEV_KRITERIJ.KONTO_ID AS KONTO,'
      '       SINT_STORITVE.DATUM,'
      
        '       RPAD(SUBSTR(TO_CHAR(SINT_STORITVE.DATUM,'#39'D'#39'),1,1),1) as D' +
        'AN,'
      
        '       RPAD(SUBSTR(TO_CHAR(SINT_STORITVE.DATUM,'#39'Day'#39'),1,12),12) ' +
        'as DAN_V_TEDNU,'
      
        '       RPAD(SUBSTR(TO_CHAR(SINT_STORITVE.DATUM,'#39'MM'#39')||'#39'-'#39'||TO_CH' +
        'AR(SINT_STORITVE.DATUM,'#39'MON'#39'),1,6),6) AS MESEC,'
      
        '       RPAD(SUBSTR(TO_CHAR(SINT_STORITVE.DATUM,'#39'YYYY'#39'),1,4),4) a' +
        's LETO,'
      
        '       SINT_STORITVE.TIP_PROSTOR_ID, TIP_PROSTOR.NAZIV TIP_PROST' +
        'ORA,'
      
        '       TIP_GOST.NAZIV AS TIP_GOST, TIP_PROGRAM.NAZIV AS TIP_PROG' +
        'RAM, TIP_PRODKANAL.NAZIV AS PROD_KANAL,'
      
        '       PARTNER_ID, PARTNER.NAZIV AS SKUPINA, decode(SINT_STORITV' +
        'E.DOMACI_TUJ,0,'#39'Doma?i'#39','#39'Tuji'#39') as Gosti,'
      
        '       DRZAVA.OZNAKA AS DRZ, DRZAVA.NAZIV AS DRZAVA, REGIJA.NAZI' +
        'V AS REGIJA,'
      
        '       decode(SIGN(999000-SINT_STORITVE.POGODBA_ID),1,TO_CHAR(SI' +
        'NT_STORITVE.POGODBA_ID)||'#39'-'#39'||POGODBA.KON_OSEBA,VRSTA_CENIKA.NAZ' +
        'IV) as POGODBA_ID,'
      '       VRSTA_CENIKA.NAZIV as CENIK,'
      
        '       STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV AS ' +
        'KRITERIJ,'
      
        '       SINT_STORITVE.VRSTA_STORITVE AS VRSTA_STORITVE, cast(SINT' +
        '_STORITVE.VRSTA_STORITVE as char)||'#39'-'#39'||VRSTA_STORITVE.NAZIV as ' +
        'VRSTA_STOR,'
      
        '       SINT_STORITVE.STORITEV_ID, STORITEV.NAZIV AS STORITEV, ST' +
        'ORITEV_KRITERIJ.PROMET_DA_NE,'
      '       SINT_STORITVE.DAVEK_PROC,'
      
        '       sum(decode(STORITEV.VRSTA_STORITVE,1,SINT_STORITVE.KOLICI' +
        'NA,0)) AS St_Nocitev,'
      '       1.0 as CENA,'
      '       sum(SINT_STORITVE.KOLICINA) as Kolicina,'
      '       sum(SINT_STORITVE.ZNESEK) as Znesek,'
      '       0.0 as Popust,'
      '       0.0 AS Popust_N,'
      '       sum(SINT_STORITVE.ZNESEK) as Promet,'
      
        '       sum(SINT_STORITVE.ZNESEK) / ((100 + SINT_STORITVE.DAVEK_P' +
        'ROC)/100) AS Osnova,'
      
        '       sum(SINT_STORITVE.ZNESEK) - (sum(SINT_STORITVE.ZNESEK) / ' +
        '((100 + SINT_STORITVE.DAVEK_PROC)/100)) as Davek'
      
        'FROM SINT_STORITVE, KATEGORIJA, TIP_PROSTOR, STORITEV, VRSTA_STO' +
        'RITVE, STORITEV_KRITERIJ, KATEGORIJA SM, TIP_GOST, TIP_PROGRAM, ' +
        'TIP_PRODKANAL,'
      
        '     PARTNER, DRZAVA, VRSTA_CENIKA, POGODBA, REGIJA, STR_MESTO S' +
        'M_I'
      
        'WHERE SINT_STORITVE.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+) ' +
        'and'
      
        '      SINT_STORITVE.VRSTA_STORITVE = VRSTA_STORITVE.VRSTA_STORIT' +
        'VE(+) and'
      '      SINT_STORITVE.STORITEV_ID = STORITEV.STORITEV_ID(+) and'
      '      NVL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1 and'
      
        '      (NVL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITERIJ.' +
        'OBRAT_ID=SINT_STORITVE.OBRAT_ID) and'
      
        '      STORITEV.KRITERIJ_ID_1 = STORITEV_KRITERIJ.KRITERIJ_ID(+) ' +
        'and'
      '      DRZAVA.REGIJA_ID = REGIJA.REGIJA_ID(+) and'
      '      SINT_STORITVE.KATEGORIJA_ID = SM.KATEGORIJA_ID(+) and'
      '      SINT_STORITVE.STR_MESTO_ID = SM_I.STR_MESTO_ID(+) and'
      
        '      decode(STORITEV_KRITERIJ.STR_MESTO_ID,null,SINT_STORITVE.K' +
        'ATEGORIJA_ID,STORITEV_KRITERIJ.STR_MESTO_ID) = KATEGORIJA.KATEGO' +
        'RIJA_ID and'
      
        '      SINT_STORITVE.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID(' +
        '+) and'
      '      SINT_STORITVE.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+) and'
      
        '      SINT_STORITVE.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID(' +
        '+) and'
      '      SINT_STORITVE.TIP_PK_ID = TIP_PRODKANAL.TIP_PK_ID(+) and'
      '      SINT_STORITVE.SKUPINA_ID = PARTNER.PARTNER_ID(+) and'
      '      SINT_STORITVE.DRZAVA_ID = DRZAVA.DRZAVA_ID(+) and'
      '      SINT_STORITVE.POGODBA_ID = POGODBA.POGODBA_ID(+) and'
      
        '      decode(SIGN(999000-SINT_STORITVE.POGODBA_ID),1,999000,SINT' +
        '_STORITVE.POGODBA_ID) = VRSTA_CENIKA.CENIK_ID(+) and'
      '      nvl(VRSTA_CENIKA.REC_ZDR,1) = 1 and'
      '      SINT_STORITVE.DATUM >= :DATUMOD and'
      '      SINT_STORITVE.DATUM <= :DATUMDO'
      'GROUP BY'
      '       KATEGORIJA.NAZIV, KATEGORIJA.KATEGORIJA_ID,'
      '       SM.KATEGORIJA_ID, SM.NAZIV,'
      '       SINT_STORITVE.STR_MESTO_ID, SM_I.NAZIV,'
      '       SINT_STORITVE.OBRAT_ID,'
      '       STORITEV_KRITERIJ.STR_MESTO_ID,'
      '       STORITEV_KRITERIJ.KONTO_ID,'
      '       SINT_STORITVE.DATUM,'
      '       SINT_STORITVE.TIP_PROSTOR_ID, TIP_PROSTOR.NAZIV,'
      '       TIP_GOST.NAZIV, TIP_PROGRAM.NAZIV, TIP_PRODKANAL.NAZIV,'
      '       PARTNER_ID, PARTNER.NAZIV, SINT_STORITVE.DOMACI_TUJ,'
      '       DRZAVA.OZNAKA, DRZAVA.NAZIV, REGIJA.NAZIV,'
      
        '       decode(SIGN(999000-SINT_STORITVE.POGODBA_ID),1,TO_CHAR(SI' +
        'NT_STORITVE.POGODBA_ID)||'#39'-'#39'||POGODBA.KON_OSEBA,VRSTA_CENIKA.NAZ' +
        'IV),'
      '       VRSTA_CENIKA.NAZIV,'
      '       STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV,'
      '       SINT_STORITVE.VRSTA_STORITVE, VRSTA_STORITVE.NAZIV,'
      
        '       SINT_STORITVE.STORITEV_ID, STORITEV.NAZIV, STORITEV_KRITE' +
        'RIJ.PROMET_DA_NE,'
      '       SINT_STORITVE.DAVEK_PROC')
    Left = 872
    Top = 455
    ParamData = <
      item
        Name = 'DATUMOD'
        DataType = ftDate
        ParamType = ptInput
        Value = 37987d
      end
      item
        Name = 'DATUMDO'
        DataType = ftDate
        ParamType = ptInput
        Value = 38009d
      end>
  end
  object sqlOsnovaPKat: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select KATEGORIJA, KATEGORIJA_ID, OBRAT_ID, STRMESTO, A.STR_MEST' +
        'O_ID, SM_I.NAZIV as STRMESTO_IZVOR, KONTO,'
      '       DATUM, DAN, DAN_V_TEDNU, MESEC, LETO,'
      '       TIP_PROSTOR_ID, TIP_PROSTORA,'
      '       TIP_GOST, TIP_PROGRAM, PROD_KANAL,'
      '       PARTNER_ID, SKUPINA, PLACNIK_ID, PLACNIK, GOSTI,'
      '       DRZ, DRZAVA, REGIJA,'
      '       POGODBA_ID, CENIK,'
      
        '       KRITERIJ_ID,KRITERIJ, VRSTA_STORITVE, cast(VRSTA_STORITVE' +
        ' as char)||'#39'-'#39'||VRSTA_STOR as VRSTA_STOR, STORITEV_ID, STORITEV,'
      
        '       PROMET_DA_NE, DAVEK_PROC, ZAVEZANEC, ZAVEZANEC as VRSTA_P' +
        'LACILA, ZAVEZANEC as TIP_PLACILA, OSEBJE,'
      
        '       case OSEBJE_PODROCJE when 2 then '#39'Rezervacija'#39' when 3 the' +
        'n '#39'Prijava'#39' else '#39'Odjava'#39' end OSEBJE_PODROCJE,'
      '       St_Nocitev,'
      '       St_Sob,'
      '       Cena,'
      '       Kolicina,'
      '       Storitve,'
      '       Popust,'
      '       Popust_N,'
      '       Promet,'
      '       Osnova,'
      '       Davek'
      'from ('
      
        'SELECT KATEGORIJA.NAZIV AS KATEGORIJA, KATEGORIJA.KATEGORIJA_ID,' +
        ' SM.KATEGORIJA_ID as OBRAT_ID, SM.NAZIV as STRMESTO,'
      
        '       decode(nvl(STORITEV_KRITERIJ.STR_MESTO_ID,0),0,PLACANE_ST' +
        'OR.STR_MESTO_ID,STORITEV_KRITERIJ.STR_MESTO_ID) as STR_MESTO_ID,'
      '       STORITEV_KRITERIJ.KONTO_ID AS KONTO,'
      '       PLACANE_STOR.DATUM,'
      
        '       RPAD(SUBSTR(TO_CHAR(PLACANE_STOR.DATUM,'#39'D'#39'),1,1),1) as DA' +
        'N,'
      
        '       RPAD(SUBSTR(TO_CHAR(PLACANE_STOR.DATUM,'#39'Day'#39'),1,12),12) a' +
        's DAN_V_TEDNU,'
      
        '       RPAD(SUBSTR(TO_CHAR(PLACANE_STOR.DATUM,'#39'MM'#39')||'#39'-'#39'||TO_CHA' +
        'R(PLACANE_STOR.DATUM,'#39'MON'#39'),1,6),6) AS MESEC,'
      
        '       RPAD(SUBSTR(TO_CHAR(PLACANE_STOR.DATUM,'#39'YYYY'#39'),1,4),4) as' +
        ' LETO,'
      
        '       PLACANE_STOR.TIP_PROSTOR_ID, TIP_PROSTOR.NAZIV TIP_PROSTO' +
        'RA,'
      
        '       TIP_GOST.NAZIV AS TIP_GOST, TIP_PROGRAM.NAZIV AS TIP_PROG' +
        'RAM, TIP_PRODKANAL.NAZIV AS PROD_KANAL,'
      
        '       PARTNER.PARTNER_ID, PARTNER.NAZIV AS SKUPINA, P1.PARTNER_' +
        'ID AS PLACNIK_ID, P1.NAZIV AS PLACNIK,'
      
        '       decode(PLACANE_STOR.DRZAVA_ID,1,'#39'Doma'#269'i'#39','#39'Tuji'#39') as GOSTI' +
        ','
      
        '       DRZAVA.OZNAKA AS DRZ, DRZAVA.NAZIV AS DRZAVA, REGIJA.NAZI' +
        'V AS REGIJA,'
      
        '       decode(SIGN(999000-PLACANE_STOR.POGODBA_ID),1,TO_CHAR(PLA' +
        'CANE_STOR.POGODBA_ID)||'#39'-'#39'||POGODBA.KON_OSEBA,VRSTA_CENIKA.NAZIV' +
        ') as POGODBA_ID,'
      '       VRSTA_CENIKA.NAZIV as CENIK,'
      
        '       STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV AS ' +
        'KRITERIJ,'
      
        '       PLACANE_STOR.VRSTA_STORITVE AS VRSTA_STORITVE, VRSTA_STOR' +
        'ITVE.NAZIV AS VRSTA_STOR,'
      
        '       PLACANE_STOR.STORITEV_ID, STORITEV.NAZIV AS STORITEV, STO' +
        'RITEV_KRITERIJ.PROMET_DA_NE,'
      '       PLACANE_STOR.DAVEK as DAVEK_PROC,'
      
        '       decode(PLACANE_STOR.GOT_NEGOT,0,'#39'DAV'#268'NI NEZAVEZANCI'#39','#39'DAV' +
        #268'NI ZAVEZANCI'#39') AS ZAVEZANEC,'
      
        '       OSEBJE.NAZIV AS OSEBJE, PLACANE_STOR.NOSILEC_PODROCJE AS ' +
        'OSEBJE_PODROCJE,'
      
        '       sum(decode(STORITEV.VRSTA_STORITVE,1,PLACANE_STOR.KOLICIN' +
        'A,0)) AS St_Nocitev,'
      
        '       sum(decode(STORITEV.VRSTA_STORITVE,1,PLACANE_STOR.ST_SOB,' +
        '0)) AS St_Sob,'
      '       1.0 as CENA,'
      '       sum(PLACANE_STOR.KOLICINA) as Kolicina,'
      '       sum(PLACANE_STOR.ZNESEK) as Storitve,'
      '       sum(PLACANE_STOR.POPUST) as Popust,'
      
        '       sum(PLACANE_STOR.POPUST) / ((100 + PLACANE_STOR.DAVEK)/10' +
        '0) AS Popust_N,'
      
        '       sum(PLACANE_STOR.ZNESEK)-sum(PLACANE_STOR.POPUST) as Prom' +
        'et,'
      
        '       (sum(PLACANE_STOR.ZNESEK)-sum(PLACANE_STOR.POPUST)) / ((1' +
        '00 + PLACANE_STOR.DAVEK)/100) AS Osnova,'
      
        '       (sum(PLACANE_STOR.ZNESEK)-sum(PLACANE_STOR.POPUST)) - ((s' +
        'um(PLACANE_STOR.ZNESEK)-sum(PLACANE_STOR.POPUST)) / ((100 + PLAC' +
        'ANE_STOR.DAVEK)/100)) as davek'
      
        'FROM PLACANE_STOR, KATEGORIJA, TIP_PROSTOR, STORITEV, VRSTA_STOR' +
        'ITVE, STORITEV_KRITERIJ, KATEGORIJA SM, TIP_GOST, TIP_PROGRAM, T' +
        'IP_PRODKANAL,'
      '     PARTNER, PARTNER P1,DRZAVA, VRSTA_CENIKA, POGODBA,'
      '     REGIJA, OSEBJE'
      
        'WHERE PLACANE_STOR.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+) a' +
        'nd'
      
        '      PLACANE_STOR.VRSTA_STORITVE = VRSTA_STORITVE.VRSTA_STORITV' +
        'E(+) and'
      '      PLACANE_STOR.STORITEV_ID = STORITEV.STORITEV_ID(+) and'
      '      NVL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1 and'
      
        '      (NVL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITERIJ.' +
        'OBRAT_ID=PLACANE_STOR.OBRAT_ID) and'
      
        '      STORITEV.KRITERIJ_ID_1 = STORITEV_KRITERIJ.KRITERIJ_ID(+) ' +
        'and'
      '      PLACANE_STOR.KATEGORIJA = SM.KATEGORIJA_ID and'
      
        '      decode(STORITEV_KRITERIJ.STR_MESTO_ID,null,PLACANE_STOR.KA' +
        'TEGORIJA,STORITEV_KRITERIJ.STR_MESTO_ID) = KATEGORIJA.KATEGORIJA' +
        '_ID and'
      
        '      PLACANE_STOR.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID(+' +
        ') and'
      '      PLACANE_STOR.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+) and'
      '      PLACANE_STOR.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+) and'
      
        '      PLACANE_STOR.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID(+' +
        ') and'
      '      PLACANE_STOR.TIP_PK_ID = TIP_PRODKANAL.TIP_PK_ID(+) and'
      '      PLACANE_STOR.SKUPINA_ID = PARTNER.PARTNER_ID(+) and'
      '      PLACANE_STOR.PARTNER_ID = P1.PARTNER_ID(+) and'
      '      PLACANE_STOR.DRZAVA_ID = DRZAVA.DRZAVA_ID(+) and'
      '      PLACANE_STOR.POGODBA_ID = POGODBA.POGODBA_ID(+) and'
      
        '      decode(SIGN(999000-PLACANE_STOR.POGODBA_ID),1,999000,PLACA' +
        'NE_STOR.POGODBA_ID) = VRSTA_CENIKA.CENIK_ID(+) and'
      '      DRZAVA.REGIJA_ID = REGIJA.REGIJA_ID(+) and'
      '      PLACANE_STOR.NOSILEC_ID = OSEBJE.OSEBA_ID(+) and'
      '      nvl(VRSTA_CENIKA.REC_ZDR,1) = 1 and'
      '      PLACANE_STOR.DATUM >= :DATUMOD and'
      '      PLACANE_STOR.DATUM <= :DATUMDO'
      'GROUP BY'
      
        '       KATEGORIJA.NAZIV, KATEGORIJA.KATEGORIJA_ID, SM.KATEGORIJA' +
        '_ID, SM.NAZIV,'
      
        '       decode(nvl(STORITEV_KRITERIJ.STR_MESTO_ID,0),0,PLACANE_ST' +
        'OR.STR_MESTO_ID,STORITEV_KRITERIJ.STR_MESTO_ID),'
      '       STORITEV_KRITERIJ.KONTO_ID,'
      '       PLACANE_STOR.DATUM,'
      '       RPAD(SUBSTR(TO_CHAR(PLACANE_STOR.DATUM,'#39'D'#39'),1,1),1),'
      '       RPAD(SUBSTR(TO_CHAR(PLACANE_STOR.DATUM,'#39'Day'#39'),1,12),12),'
      
        '       RPAD(SUBSTR(TO_CHAR(PLACANE_STOR.DATUM,'#39'MM'#39')||'#39'-'#39'||TO_CHA' +
        'R(PLACANE_STOR.DATUM,'#39'MON'#39'),1,6),6),'
      '       RPAD(SUBSTR(TO_CHAR(PLACANE_STOR.DATUM,'#39'YYYY'#39'),1,4),4),'
      '       PLACANE_STOR.TIP_PROSTOR_ID, TIP_PROSTOR.NAZIV,'
      '       TIP_GOST.NAZIV, TIP_PROGRAM.NAZIV, TIP_PRODKANAL.NAZIV,'
      
        '       PARTNER.PARTNER_ID, PARTNER.NAZIV, P1.PARTNER_ID, P1.NAZI' +
        'V,'
      
        '       PLACANE_STOR.DRZAVA_ID, DRZAVA.OZNAKA, DRZAVA.NAZIV, REGI' +
        'JA.NAZIV,'
      
        '       decode(SIGN(999000-PLACANE_STOR.POGODBA_ID),1,TO_CHAR(PLA' +
        'CANE_STOR.POGODBA_ID)||'#39'-'#39'||POGODBA.KON_OSEBA,VRSTA_CENIKA.NAZIV' +
        '),'
      '       VRSTA_CENIKA.NAZIV,'
      '       STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV,'
      '       PLACANE_STOR.VRSTA_STORITVE, VRSTA_STORITVE.NAZIV,'
      
        '       PLACANE_STOR.STORITEV_ID, STORITEV.NAZIV, STORITEV_KRITER' +
        'IJ.PROMET_DA_NE,'
      
        '       PLACANE_STOR.DAVEK, decode(PLACANE_STOR.GOT_NEGOT,0,'#39'DAV'#268 +
        'NI NEZAVEZANCI'#39','#39'DAV'#268'NI ZAVEZANCI'#39'),'
      '       OSEBJE.NAZIV, PLACANE_STOR.NOSILEC_PODROCJE'
      ') A, STR_MESTO SM_I'
      'where A.STR_MESTO_ID = SM_I.STR_MESTO_ID(+)')
    Left = 880
    Top = 505
    ParamData = <
      item
        Name = 'DATUMOD'
        DataType = ftDate
        ParamType = ptInput
        Value = 37987d
      end
      item
        Name = 'DATUMDO'
        DataType = ftDate
        ParamType = ptInput
        Value = 38009d
      end>
  end
  object sqlOsnovaKat_MS: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'SELECT KATEGORIJA.NAZIV AS KATEGORIJA, KATEGORIJA.KATEGORIJA_ID,' +
        ' SM.KATEGORIJA_ID as OBRAT_ID, SM.NAZIV as STRMESTO,'
      '     SINT_STORITVE.DATUM,'
      
        '       SUBSTRING(CAST(DATEPART(DW,SINT_STORITVE.DATUM) AS VARCHA' +
        'R),1,1) as DAN,'
      
        '       SUBSTRING(CAST(DATEPART(DW,SINT_STORITVE.DATUM) AS VARCHA' +
        'R),1,12) as DAN_V_TEDNU,'
      
        '       RIGHT('#39'0'#39'+LTRIM(STR(DATEPART(MM,SINT_STORITVE.DATUM))),2)' +
        ' AS MESEC,'
      
        '       SUBSTRING(CAST(DATEPART(YYYY,SINT_STORITVE.DATUM) AS VARC' +
        'HAR),1,4) as LETO,'
      
        '       SINT_STORITVE.TIP_PROSTOR_ID, TIP_PROSTOR.NAZIV TIP_PROST' +
        'ORA,'
      
        #9'   STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV AS KRI' +
        'TERIJ,SINT_STORITVE.VRSTA_STORITVE AS VRSTA_STORITVE, VRSTA_STOR' +
        'ITVE.NAZIV AS VRSTA_STOR,'
      
        #9'   TIP_GOST.NAZIV AS TIP_GOST, TIP_PROGRAM.NAZIV AS TIP_PROGRAM' +
        ', PARTNER_ID, PARTNER.NAZIV AS SKUPINA, DRZAVA.OZNAKA AS DRZ, DR' +
        'ZAVA.NAZIV AS DRZAVA,'
      '       '#9'   0 as STR_MESTO_ID, 1.1 as CENA,'
      
        #9'   CASE VRSTA_CENIKA.NAZIV WHEN null THEN CONVERT(VARCHAR(40),S' +
        'INT_STORITVE.POGODBA_ID) ELSE VRSTA_CENIKA.NAZIV END as POGODBA_' +
        'ID,'
      
        #9'   SINT_STORITVE.STORITEV_ID, STORITEV.NAZIV AS STORITEV, STORI' +
        'TEV_KRITERIJ.PROMET_DA_NE,'
      
        #9'   sum(CASE STORITEV.VRSTA_STORITVE WHEN 1  THEN SINT_STORITVE.' +
        'KOLICINA  ELSE 0 END ) AS St_Nocitev,'
      '       SINT_STORITVE.DAVEK_PROC,'
      #9'   sum(SINT_STORITVE.KOLICINA) as Kolicina,'
      '       sum(SINT_STORITVE.ZNESEK) as Znesek,'
      
        #9'   round(sum(SINT_STORITVE.ZNESEK) / ((100 + SINT_STORITVE.DAVE' +
        'K_PROC)/100),2) AS Osnova,'
      
        #9'   (sum(SINT_STORITVE.ZNESEK) - round(sum(SINT_STORITVE.ZNESEK)' +
        ' / ((100 + SINT_STORITVE.DAVEK_PROC)/100),2)) as Davek'
      
        'FROM SINT_STORITVE, KATEGORIJA, STORITEV, VRSTA_STORITVE, STORIT' +
        'EV_KRITERIJ, KATEGORIJA SM, TIP_PROSTOR, TIP_GOST, TIP_PROGRAM, ' +
        'PARTNER, DRZAVA, VRSTA_CENIKA'
      'WHERE SINT_STORITVE.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE and'
      
        #9'  SINT_STORITVE.VRSTA_STORITVE = VRSTA_STORITVE.VRSTA_STORITVE ' +
        'and'
      '      SINT_STORITVE.STORITEV_ID = STORITEV.STORITEV_ID and'
      '      ISNULL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1 and'
      
        '      (ISNULL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITER' +
        'IJ.OBRAT_ID=SINT_STORITVE.OBRAT_ID) and'
      '      STORITEV.KRITERIJ_ID_1 = STORITEV_KRITERIJ.KRITERIJ_ID and'
      #9'  SINT_STORITVE.KATEGORIJA_ID = SM.KATEGORIJA_ID and'
      
        #9'  CASE STORITEV_KRITERIJ.STR_MESTO_ID WHEN null THEN SINT_STORI' +
        'TVE.KATEGORIJA_ID ELSE STORITEV_KRITERIJ.STR_MESTO_ID END = KATE' +
        'GORIJA.KATEGORIJA_ID and'
      
        '    SINT_STORITVE.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID an' +
        'd'
      #9'  SINT_STORITVE.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID and'
      #9'  SINT_STORITVE.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID and'
      #9'  SINT_STORITVE.SKUPINA_ID = PARTNER.PARTNER_ID and'
      #9'  SINT_STORITVE.DRZAVA_ID = DRZAVA.DRZAVA_ID and'
      #9'  SINT_STORITVE.POGODBA_ID = VRSTA_CENIKA.CENIK_ID and'
      #9'  ISNULL(VRSTA_CENIKA.REC_ZDR,1) = 1 and'
      '      SINT_STORITVE.DATUM >= :DATUMOD and'
      '      SINT_STORITVE.DATUM <= :DATUMDO'
      'GROUP BY'
      
        '      SINT_STORITVE.OBRAT_ID,KATEGORIJA.NAZIV,KATEGORIJA.KATEGOR' +
        'IJA_ID,SM.KATEGORIJA_ID, SM.NAZIV,'
      
        '      STORITEV_KRITERIJ.STR_MESTO_ID,STORITEV_KRITERIJ.KRITERIJ_' +
        'ID,SINT_STORITVE.DATUM,'
      
        '         CASE VRSTA_CENIKA.NAZIV WHEN null THEN CONVERT(VARCHAR(' +
        '40),SINT_STORITVE.POGODBA_ID) ELSE VRSTA_CENIKA.NAZIV END,'
      '      SINT_STORITVE.TIP_PROSTOR_ID, TIP_PROSTOR.NAZIV,'
      
        #9'  STORITEV_KRITERIJ.NAZIV,VRSTA_STORITVE.NAZIV,STORITEV_KRITERI' +
        'J.PROMET_DA_NE,SINT_STORITVE.STORITEV_ID,'
      
        #9'  SINT_STORITVE.DAVEK_PROC,TIP_GOST.NAZIV,TIP_PROGRAM.NAZIV,PAR' +
        'TNER.PARTNER_ID,'
      
        #9'  PARTNER.NAZIV,DRZAVA.OZNAKA,DRZAVA.NAZIV,STORITEV.NAZIV,SINT_' +
        'STORITVE.VRSTA_STORITVE'
      '')
    Left = 669
    Top = 83
    ParamData = <
      item
        Name = 'DATUMOD'
        ParamType = ptInput
      end
      item
        Name = 'DATUMDO'
        ParamType = ptInput
      end>
  end
  object sqlOsnova_MS: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'SELECT KATEGORIJA, KATEGORIJA_ID, OBRAT_ID, STRMESTO, A.STR_MEST' +
        'O_ID, SM_I.NAZIV as STRMESTO_IZVOR, KONTO,'
      '       DATUM, DAN, DAN_V_TEDNU, MESEC, LETO,'
      '       TIP_PROSTOR_ID, TIP_PROSTORA,'
      '       TIP_GOST, TIP_PROGRAM, PROD_KANAL,'
      '       PARTNER_ID, SKUPINA, GOSTI,'
      '       DRZ, DRZAVA, REGIJA,'
      '       POGODBA_ID, CENIK,'
      
        '       KRITERIJ_ID,KRITERIJ, VRSTA_STORITVE, VRSTA_STOR,  STORIT' +
        'EV_ID, STORITEV,'
      '       PROMET_DA_NE, DAVEK_PROC,'
      '       sum(St_Nocitev) AS St_Nocitev,'
      '       0.0 AS St_sob,'
      '       1.0 as Cena,'
      '       sum(KOLICINA) as Kolicina,'
      '       sum(ZNESEK) as Znesek,'
      '       sum(POPUST) as Popust,'
      
        '       round(sum(POPUST) / ((100 + DAVEK_PROC)/100),2) AS Popust' +
        '_N,'
      '       sum(ZNESEK)-sum(POPUST) as Promet,'
      
        '       round((sum(ZNESEK)-sum(POPUST)) / ((100 + DAVEK_PROC)/100' +
        '),2) AS Osnova,'
      
        '       (sum(ZNESEK)-sum(POPUST)) - round((sum(ZNESEK)-sum(POPUST' +
        ')) / ((100 + DAVEK_PROC)/100),2) as Davek'
      'from ('
      'SELECT KATEGORIJA.NAZIV AS KATEGORIJA, KATEGORIJA.KATEGORIJA_ID,'
      '       SINT_STORITVE.OBRAT_ID, STR_MESTO.NAZIV as STRMESTO,'
      
        '       CASE ISNULL(STORITEV_KRITERIJ.STR_MESTO_ID,0) WHEN 0 THEN' +
        ' SINT_STORITVE.STR_MESTO_ID ELSE STORITEV_KRITERIJ.STR_MESTO_ID ' +
        'END  as STR_MESTO_ID,'
      '       STORITEV_KRITERIJ.KONTO_ID AS KONTO,'
      '       SINT_STORITVE.DATUM,'
      
        '       SUBSTRING(CAST(DATEPART(DW,SINT_STORITVE.DATUM) AS VARCHA' +
        'R),1,1) as DAN,'
      
        '       SUBSTRING(CAST(DATEPART(DW,SINT_STORITVE.DATUM) AS VARCHA' +
        'R),1,12) as DAN_V_TEDNU,'
      
        '       RIGHT('#39'0'#39'+LTRIM(STR(DATEPART(MM,SINT_STORITVE.DATUM))),2)' +
        ' AS MESEC,'
      
        '       SUBSTRING(CAST(DATEPART(YYYY,SINT_STORITVE.DATUM) AS VARC' +
        'HAR),1,4) as LETO,'
      
        '       SINT_STORITVE.TIP_PROSTOR_ID, TIP_PROSTOR.NAZIV TIP_PROST' +
        'ORA,'
      
        '       TIP_GOST.NAZIV AS TIP_GOST, TIP_PROGRAM.NAZIV AS TIP_PROG' +
        'RAM, TIP_PRODKANAL.NAZIV AS PROD_KANAL,'
      
        '       PARTNER_ID, PARTNER.NAZIV AS SKUPINA, CASE SINT_STORITVE.' +
        'DOMACI_TUJ WHEN 0  THEN '#39'Doma'#269'i'#39'  ELSE '#39'Tuji'#39' END  as GOSTI,'
      
        '       DRZAVA.OZNAKA AS DRZ, DRZAVA.NAZIV AS DRZAVA, REGIJA.NAZI' +
        'V AS REGIJA,'
      
        '       CASE WHEN 999000>SINT_STORITVE.POGODBA_ID THEN CONVERT(VA' +
        'RCHAR(40),SINT_STORITVE.POGODBA_ID) ELSE VRSTA_CENIKA.NAZIV END ' +
        'as POGODBA_ID,'
      '       VRSTA_CENIKA.NAZIV as CENIK,'
      
        '       STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV AS ' +
        'KRITERIJ,'
      
        '       SINT_STORITVE.VRSTA_STORITVE AS VRSTA_STORITVE, VRSTA_STO' +
        'RITVE.NAZIV AS VRSTA_STOR,'
      
        '       SINT_STORITVE.STORITEV_ID, STORITEV.NAZIV AS STORITEV, ST' +
        'ORITEV_KRITERIJ.PROMET_DA_NE,'
      '       SINT_STORITVE.DAVEK_PROC,'
      
        '       sum(CASE STORITEV.VRSTA_STORITVE WHEN 1 THEN SINT_STORITV' +
        'E.KOLICINA ELSE 0 END ) AS St_Nocitev,'
      '       1.0 as Cena,'
      '       sum(SINT_STORITVE.KOLICINA) as Kolicina,'
      '       sum(SINT_STORITVE.ZNESEK) as Znesek,'
      '       0.0 as Popust,'
      '       sum(SINT_STORITVE.ZNESEK) as Promet,'
      
        '       ROUND(sum(SINT_STORITVE.ZNESEK) / ((100 + SINT_STORITVE.D' +
        'AVEK_PROC)/100),2)  AS Osnova,'
      
        '       (sum(SINT_STORITVE.ZNESEK) - ROUND(sum(SINT_STORITVE.ZNES' +
        'EK) / ((100 + SINT_STORITVE.DAVEK_PROC)/100),2)) as Davek'
      'FROM STR_MESTO, SINT_STORITVE'
      
        '            LEFT OUTER JOIN STORITEV ON SINT_STORITVE.STORITEV_I' +
        'D = STORITEV.STORITEV_ID'
      
        #9#9#9#9#9#9'                        AND SINT_STORITVE.VRSTA_STORITVE =' +
        ' STORITEV.VRSTA_STORITVE'
      
        #9#9#9'      LEFT OUTER JOIN VRSTA_STORITVE ON SINT_STORITVE.VRSTA_S' +
        'TORITVE = VRSTA_STORITVE.VRSTA_STORITVE'
      
        #9#9#9'      LEFT OUTER JOIN STORITEV_KRITERIJ ON STORITEV.KRITERIJ_' +
        'ID_1 = STORITEV_KRITERIJ.KRITERIJ_ID'
      
        #9#9#9'      LEFT OUTER JOIN KATEGORIJA ON SINT_STORITVE.KATEGORIJA_' +
        'ID = KATEGORIJA.KATEGORIJA_ID'
      
        '            LEFT OUTER JOIN TIP_PROSTOR ON SINT_STORITVE.TIP_PRO' +
        'STOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID'
      
        #9#9#9'      LEFT OUTER JOIN TIP_GOST ON SINT_STORITVE.TIP_GOST_ID =' +
        ' TIP_GOST.TIP_GOST_ID'
      
        #9#9#9'      LEFT OUTER JOIN TIP_PROGRAM ON SINT_STORITVE.TIP_PROGRA' +
        'M_ID = TIP_PROGRAM.TIP_PROGRAM_ID'
      
        #9#9#9'      LEFT OUTER JOIN TIP_PRODKANAL ON SINT_STORITVE.TIP_PK_I' +
        'D = TIP_PRODKANAL.TIP_PK_ID'
      
        #9#9#9'      LEFT OUTER JOIN PARTNER ON SINT_STORITVE.SKUPINA_ID = P' +
        'ARTNER.PARTNER_ID'
      
        ' '#9#9#9'      LEFT OUTER JOIN DRZAVA ON SINT_STORITVE.DRZAVA_ID = DR' +
        'ZAVA.DRZAVA_ID'
      
        '                              LEFT OUTER JOIN VRSTA_CENIKA ON ca' +
        'se when 999000>SINT_STORITVE.POGODBA_ID then 999000 else SINT_ST' +
        'ORITVE.POGODBA_ID end = VRSTA_CENIKA.CENIK_ID AND VRSTA_CENIKA.R' +
        'EC_ZDR = 1'
      
        #9#9#9'      LEFT OUTER JOIN REGIJA ON DRZAVA.REGIJA_ID = REGIJA.REG' +
        'IJA_ID'
      'WHERE SINT_STORITVE.OBRAT_ID=STR_MESTO.STR_MESTO_ID and'
      '      ISNULL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1 and'
      
        '      (ISNULL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITER' +
        'IJ.OBRAT_ID=SINT_STORITVE.OBRAT_ID) and'
      '      SINT_STORITVE.DATUM >= :DATUMOD and'
      '      SINT_STORITVE.DATUM <= :DATUMDO'
      'GROUP BY'
      '       KATEGORIJA.NAZIV, KATEGORIJA.KATEGORIJA_ID,'
      '       SINT_STORITVE.OBRAT_ID, STR_MESTO.NAZIV,'
      
        '       CASE ISNULL(STORITEV_KRITERIJ.STR_MESTO_ID,0) WHEN 0 THEN' +
        ' SINT_STORITVE.STR_MESTO_ID ELSE STORITEV_KRITERIJ.STR_MESTO_ID ' +
        'END,'
      '       STORITEV_KRITERIJ.KONTO_ID,'
      '       SINT_STORITVE.DATUM,'
      '       SINT_STORITVE.TIP_PROSTOR_ID, TIP_PROSTOR.NAZIV,'
      '       TIP_GOST.NAZIV, TIP_PROGRAM.NAZIV, TIP_PRODKANAL.NAZIV,'
      
        '       PARTNER_ID, PARTNER.NAZIV, CASE SINT_STORITVE.DOMACI_TUJ ' +
        'WHEN 0  THEN '#39'Doma'#269'i'#39'  ELSE '#39'Tuji'#39' END,'
      '       DRZAVA.OZNAKA, DRZAVA.NAZIV, REGIJA.NAZIV,'
      
        '       CASE WHEN 999000>SINT_STORITVE.POGODBA_ID THEN CONVERT(VA' +
        'RCHAR(40),SINT_STORITVE.POGODBA_ID) ELSE VRSTA_CENIKA.NAZIV END,'
      '       VRSTA_CENIKA.NAZIV,'
      '       STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV,'
      '       SINT_STORITVE.VRSTA_STORITVE, VRSTA_STORITVE.NAZIV,'
      
        '       SINT_STORITVE.STORITEV_ID, STORITEV.NAZIV, STORITEV_KRITE' +
        'RIJ.PROMET_DA_NE,'
      '       SINT_STORITVE.DAVEK_PROC'
      'union all'
      'SELECT KATEGORIJA.NAZIV AS KATEGORIJA, KATEGORIJA.KATEGORIJA_ID,'
      '       PLACANE_STOR.OBRAT_ID, STR_MESTO.NAZIV as STRMESTO,'
      
        '       CASE ISNULL(STORITEV_KRITERIJ.STR_MESTO_ID,0) WHEN 0 THEN' +
        ' PLACANE_STOR.STR_MESTO_ID ELSE STORITEV_KRITERIJ.STR_MESTO_ID E' +
        'ND as STR_MESTO_ID,'
      '       STORITEV_KRITERIJ.KONTO_ID AS KONTO,'
      '       PLACANE_STOR.DATUM,'
      
        '       SUBSTRING(CAST(DATEPART(DW,PLACANE_STOR.DATUM) AS VARCHAR' +
        '),1,1) as DAN,'
      
        '       SUBSTRING(CAST(DATEPART(DW,PLACANE_STOR.DATUM) AS VARCHAR' +
        '),1,12) as DAN_V_TEDNU,'
      
        '       RIGHT('#39'0'#39'+LTRIM(STR(DATEPART(MM,PLACANE_STOR.DATUM))),2) ' +
        'AS MESEC,'
      
        '       SUBSTRING(CAST(DATEPART(YYYY,PLACANE_STOR.DATUM) AS VARCH' +
        'AR),1,4) as LETO,'
      
        '       PLACANE_STOR.TIP_PROSTOR_ID, TIP_PROSTOR.NAZIV TIP_PROSTO' +
        'RA,'
      
        '       TIP_GOST.NAZIV AS TIP_GOST, TIP_PROGRAM.NAZIV AS TIP_PROG' +
        'RAM, TIP_PRODKANAL.NAZIV AS PROD_KANAL,'
      '       PARTNER.PARTNER_ID, PARTNER.NAZIV AS SKUPINA,'
      
        '       CASE PLACANE_STOR.DRZAVA_ID WHEN 1 THEN '#39'Doma'#269'i'#39' ELSE '#39'Tu' +
        'ji'#39' END  as GOSTI,'
      
        '       DRZAVA.OZNAKA AS DRZ, DRZAVA.NAZIV AS DRZAVA, REGIJA.NAZI' +
        'V AS REGIJA,'
      
        '       CASE WHEN 999000>PLACANE_STOR.POGODBA_ID THEN CONVERT(VAR' +
        'CHAR(40),PLACANE_STOR.POGODBA_ID) ELSE VRSTA_CENIKA.NAZIV END as' +
        ' POGODBA_ID,'
      '       VRSTA_CENIKA.NAZIV as CENIK,'
      
        '       STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV AS ' +
        'KRITERIJ,'
      
        '       PLACANE_STOR.VRSTA_STORITVE, VRSTA_STORITVE.NAZIV AS VRST' +
        'A_STOR,'
      
        '       PLACANE_STOR.STORITEV_ID, STORITEV.NAZIV AS STORITEV, STO' +
        'RITEV_KRITERIJ.PROMET_DA_NE,'
      '       PLACANE_STOR.DAVEK AS DAVEK_PROC,'
      '       0.0 AS St_Nocitev,'
      '       1.0 as CENA,'
      '       0.0 as Kolicina,'
      '       0.0 as Storitve,'
      '       sum(PLACANE_STOR.POPUST) as Popust,'
      '       0.0 as Promet,'
      '       0.0 AS Osnova,'
      '       0.0 as davek'
      
        'FROM STR_MESTO,PLACANE_STOR LEFT OUTER JOIN STORITEV ON PLACANE_' +
        'STOR.STORITEV_ID = STORITEV.STORITEV_ID'
      
        #9#9#9'    '#9#9#9'     AND PLACANE_STOR.VRSTA_STORITVE = STORITEV.VRSTA_' +
        'STORITVE'
      
        #9#9#9'    LEFT OUTER JOIN VRSTA_STORITVE ON PLACANE_STOR.VRSTA_STOR' +
        'ITVE = VRSTA_STORITVE.VRSTA_STORITVE'
      
        #9#9#9'    LEFT OUTER JOIN STORITEV_KRITERIJ ON STORITEV.KRITERIJ_ID' +
        '_1 = STORITEV_KRITERIJ.KRITERIJ_ID'
      
        #9#9#9'    LEFT OUTER JOIN KATEGORIJA ON PLACANE_STOR.KATEGORIJA = K' +
        'ATEGORIJA.KATEGORIJA_ID'
      
        '          LEFT OUTER JOIN TIP_PROSTOR ON PLACANE_STOR.TIP_PROSTO' +
        'R_ID = TIP_PROSTOR.TIP_PROSTOR_ID'
      
        #9#9#9'    LEFT OUTER JOIN TIP_GOST ON PLACANE_STOR.TIP_GOST_ID = TI' +
        'P_GOST.TIP_GOST_ID'
      
        #9#9#9'    LEFT OUTER JOIN TIP_PROGRAM ON PLACANE_STOR.TIP_PROGRAM_I' +
        'D = TIP_PROGRAM.TIP_PROGRAM_ID'
      
        '                            LEFT OUTER JOIN TIP_PRODKANAL ON PLA' +
        'CANE_STOR.TIP_PK_ID = TIP_PRODKANAL.TIP_PK_ID'
      
        #9#9#9'    LEFT OUTER JOIN DRZAVA ON PLACANE_STOR.DRZAVA_ID = DRZAVA' +
        '.DRZAVA_ID'
      
        '                            LEFT OUTER JOIN VRSTA_CENIKA ON case' +
        ' when 999000>PLACANE_STOR.POGODBA_ID then 999000 else PLACANE_ST' +
        'OR.POGODBA_ID end = VRSTA_CENIKA.CENIK_ID AND VRSTA_CENIKA.REC_Z' +
        'DR = 1'
      
        #9#9#9'    LEFT OUTER JOIN PARTNER ON PLACANE_STOR.SKUPINA_ID = PART' +
        'NER.PARTNER_ID'
      
        #9#9#9'    LEFT OUTER JOIN REGIJA ON DRZAVA.REGIJA_ID = REGIJA.REGIJ' +
        'A_ID'
      'WHERE PLACANE_STOR.OBRAT_ID=STR_MESTO.STR_MESTO_ID and'
      '      ISNULL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1 and'
      
        '      (ISNULL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITER' +
        'IJ.OBRAT_ID=PLACANE_STOR.OBRAT_ID) and'
      '      PLACANE_STOR.DATUM >= :DATUMOD and'
      '      PLACANE_STOR.DATUM <= :DATUMDO'
      'GROUP BY'
      '      KATEGORIJA.NAZIV, KATEGORIJA.KATEGORIJA_ID,'
      '      PLACANE_STOR.OBRAT_ID, STR_MESTO.NAZIV,'
      
        '      CASE ISNULL(STORITEV_KRITERIJ.STR_MESTO_ID,0) WHEN 0 THEN ' +
        'PLACANE_STOR.STR_MESTO_ID ELSE STORITEV_KRITERIJ.STR_MESTO_ID EN' +
        'D,'
      '      STORITEV_KRITERIJ.KONTO_ID,'
      '      PLACANE_STOR.DATUM,'
      '      PLACANE_STOR.TIP_PROSTOR_ID, TIP_PROSTOR.NAZIV,'
      '      TIP_GOST.NAZIV, TIP_PROGRAM.NAZIV, TIP_PRODKANAL.NAZIV,'
      '      PARTNER.PARTNER_ID, PARTNER.NAZIV,'
      
        '      CASE PLACANE_STOR.DRZAVA_ID WHEN 1 THEN '#39'Doma'#269'i'#39' ELSE '#39'Tuj' +
        'i'#39' END,'
      '      DRZAVA.OZNAKA, DRZAVA.NAZIV, REGIJA.NAZIV,'
      
        '      CASE WHEN 999000>PLACANE_STOR.POGODBA_ID THEN CONVERT(VARC' +
        'HAR(40),PLACANE_STOR.POGODBA_ID) ELSE VRSTA_CENIKA.NAZIV END,'
      '      VRSTA_CENIKA.NAZIV,'
      '      STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV,'
      '      PLACANE_STOR.VRSTA_STORITVE, VRSTA_STORITVE.NAZIV,'
      
        '      PLACANE_STOR.STORITEV_ID, STORITEV.NAZIV, STORITEV_KRITERI' +
        'J.PROMET_DA_NE,'
      '      PLACANE_STOR.DAVEK'
      
        ') A LEFT OUTER JOIN STR_MESTO SM_I on A.STR_MESTO_ID = SM_I.STR_' +
        'MESTO_ID'
      'group by'
      
        '       KATEGORIJA, KATEGORIJA_ID, OBRAT_ID, STRMESTO, A.STR_MEST' +
        'O_ID, SM_I.NAZIV, KONTO,'
      '       DATUM, DAN, DAN_V_TEDNU, MESEC, LETO,'
      '       TIP_PROSTOR_ID, TIP_PROSTORA,'
      '       TIP_GOST, TIP_PROGRAM, PROD_KANAL,'
      '       PARTNER_ID, SKUPINA, GOSTI,'
      '       DRZ, DRZAVA, REGIJA,'
      '       POGODBA_ID, CENIK,'
      
        '       KRITERIJ_ID,KRITERIJ, VRSTA_STORITVE, VRSTA_STOR,  STORIT' +
        'EV_ID, STORITEV,'
      '       PROMET_DA_NE, DAVEK_PROC'
      'having sum(St_Nocitev) <> 0'
      '    OR sum(KOLICINA) <> 0'
      '    OR sum(ZNESEK) <> 0'
      '    OR sum(POPUST) <> 0'
      '')
    Left = 590
    Top = 83
    ParamData = <
      item
        Name = 'DATUMOD'
        ParamType = ptInput
      end
      item
        Name = 'DATUMDO'
        ParamType = ptInput
      end>
  end
  object sqlOsnovaP_MS: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select KATEGORIJA, KATEGORIJA_ID, OBRAT_ID, STRMESTO, A.STR_MEST' +
        'O_ID, SM_I.NAZIV as STRMESTO_IZVOR, KONTO,'
      '       A.DATUM, A.DAN, A.DAN_V_TEDNU, A.MESEC, A.LETO,'
      '       TIP_PROSTOR_ID, TIP_PROSTORA,'
      '       TIP_GOST, TIP_PROGRAM, PROD_KANAL,'
      '       PARTNER_ID, SKUPINA, PLACNIK_ID, PLACNIK, GOSTI,'
      '       DRZ, DRZAVA, REGIJA,'
      '       POGODBA_ID, CENIK,'
      
        '       KRITERIJ_ID,KRITERIJ, VRSTA_STORITVE, VRSTA_STOR,  STORIT' +
        'EV_ID, STORITEV,'
      
        '       PROMET_DA_NE, DAVEK_PROC, ZAVEZANEC, ZAVEZANEC as VRSTA_P' +
        'LACILA, ZAVEZANEC as TIP_PLACILA,'
      '       OSEBJE, SKRBNIK, AGENT,'
      '       St_Nocitev,'
      '       St_Sob,'
      '       Cena,'
      '       Kolicina,'
      '       Storitve,'
      '       Popust,'
      '       Popust_N,'
      '       Promet,'
      '       Osnova,'
      '       Davek'
      'from ('
      
        'SELECT KATEGORIJA.NAZIV AS KATEGORIJA, KATEGORIJA.KATEGORIJA_ID,' +
        ' PLACANE_STOR.OBRAT_ID, STR_MESTO.NAZIV as STRMESTO,'
      '       PLACANE_STOR.DATUM,'
      
        '       SUBSTRING(CAST(DATEPART(DW,PLACANE_STOR.DATUM) AS VARCHAR' +
        '),1,1) as DAN,'
      
        '       SUBSTRING(CAST(DATEPART(DW,PLACANE_STOR.DATUM) AS VARCHAR' +
        '),1,12) as DAN_V_TEDNU,'
      
        '       RIGHT('#39'0'#39'+LTRIM(STR(DATEPART(MM,PLACANE_STOR.DATUM))),2) ' +
        'AS MESEC,'
      
        '       SUBSTRING(CAST(DATEPART(YYYY,PLACANE_STOR.DATUM) AS VARCH' +
        'AR),1,4) as LETO,'
      
        '       STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV AS ' +
        'KRITERIJ,'
      '       STORITEV_KRITERIJ.KONTO_ID AS KONTO,'
      
        '       PLACANE_STOR.VRSTA_STORITVE, VRSTA_STORITVE.NAZIV AS VRST' +
        'A_STOR,'
      
        '       PLACANE_STOR.TIP_PROSTOR_ID, TIP_PROSTOR.NAZIV TIP_PROSTO' +
        'RA,'
      
        '       TIP_GOST.NAZIV AS TIP_GOST, TIP_PROGRAM.NAZIV AS TIP_PROG' +
        'RAM, TIP_PRODKANAL.NAZIV AS PROD_KANAL,'
      '       PARTNER.PARTNER_ID, P1.PARTNER_ID AS PLACNIK_ID,'
      '       PARTNER.NAZIV AS SKUPINA, P1.NAZIV AS PLACNIK,'
      '       DRZAVA.OZNAKA AS DRZ, DRZAVA.NAZIV AS DRZAVA,'
      
        '       CASE ISNULL(STORITEV_KRITERIJ.STR_MESTO_ID,0) WHEN 0 THEN' +
        ' PLACANE_STOR.STR_MESTO_ID ELSE STORITEV_KRITERIJ.STR_MESTO_ID E' +
        'ND  as STR_MESTO_ID,'
      
        '       CASE WHEN 999000>PLACANE_STOR.POGODBA_ID THEN CONVERT(VAR' +
        'CHAR(40),PLACANE_STOR.POGODBA_ID) ELSE VRSTA_CENIKA.NAZIV END as' +
        ' POGODBA_ID,'
      '       VRSTA_CENIKA.NAZIV as CENIK,'
      
        '       PLACANE_STOR.STORITEV_ID, STORITEV.NAZIV AS STORITEV, STO' +
        'RITEV_KRITERIJ.PROMET_DA_NE,'
      '       REGIJA.NAZIV AS REGIJA,'
      '       OSEBJE.NAZIV AS OSEBJE,'
      '       SKRBNIK.NAZIV AS SKRBNIK,'
      '       AGENT.NAZIV AS AGENT,'
      
        '       case PLACANE_STOR.DRZAVA_ID when 1 then '#39'Doma'#269'i'#39' else '#39'Tu' +
        'ji'#39' end as GOSTI,'
      
        '       case PLACANE_STOR.GOT_NEGOT when 0 then '#39'DAV'#268'NI NEZAVEZAN' +
        'CI'#39' else '#39'DAV'#268'NI ZAVEZANCI'#39' end AS ZAVEZANEC,'
      
        '       sum(CASE STORITEV.VRSTA_STORITVE WHEN 1 THEN PLACANE_STOR' +
        '.KOLICINA ELSE 0 END) AS St_Nocitev,'
      
        '       sum(CASE STORITEV.VRSTA_STORITVE WHEN 1 THEN PLACANE_STOR' +
        '.ST_SOB ELSE 0 END) AS St_Sob,'
      '       PLACANE_STOR.DAVEK AS DAVEK_PROC,'
      '       1.1 as CENA,'
      '       sum(PLACANE_STOR.KOLICINA) as Kolicina,'
      '       sum(PLACANE_STOR.ZNESEK) as Storitve,'
      '       sum(PLACANE_STOR.POPUST) as Popust,'
      
        '       round(sum(PLACANE_STOR.POPUST) / ((100 + PLACANE_STOR.DAV' +
        'EK)/100),2) AS Popust_N,'
      
        '       sum(PLACANE_STOR.ZNESEK)-sum(PLACANE_STOR.POPUST) as Prom' +
        'et,'
      
        '       round((sum(PLACANE_STOR.ZNESEK)-sum(PLACANE_STOR.POPUST))' +
        ' / ((100 + PLACANE_STOR.DAVEK)/100),2) AS Osnova,'
      
        '       (sum(PLACANE_STOR.ZNESEK)-sum(PLACANE_STOR.POPUST) - roun' +
        'd((sum(PLACANE_STOR.ZNESEK)-sum(PLACANE_STOR.POPUST)) / ((100 + ' +
        'PLACANE_STOR.DAVEK)/100),2)) as davek'
      
        'FROM STR_MESTO,PLACANE_STOR LEFT OUTER JOIN STORITEV ON PLACANE_' +
        'STOR.STORITEV_ID = STORITEV.STORITEV_ID'
      
        #9#9#9'    '#9#9#9'     AND PLACANE_STOR.VRSTA_STORITVE = STORITEV.VRSTA_' +
        'STORITVE'
      
        #9#9#9'    LEFT OUTER JOIN VRSTA_STORITVE ON PLACANE_STOR.VRSTA_STOR' +
        'ITVE = VRSTA_STORITVE.VRSTA_STORITVE'
      
        #9#9#9'    LEFT OUTER JOIN STORITEV_KRITERIJ ON STORITEV.KRITERIJ_ID' +
        '_1 = STORITEV_KRITERIJ.KRITERIJ_ID'
      
        #9#9#9'    LEFT OUTER JOIN KATEGORIJA ON PLACANE_STOR.KATEGORIJA = K' +
        'ATEGORIJA.KATEGORIJA_ID'
      
        '          LEFT OUTER JOIN TIP_PROSTOR ON PLACANE_STOR.TIP_PROSTO' +
        'R_ID = TIP_PROSTOR.TIP_PROSTOR_ID'
      
        #9#9#9'    LEFT OUTER JOIN TIP_GOST ON PLACANE_STOR.TIP_GOST_ID = TI' +
        'P_GOST.TIP_GOST_ID'
      
        #9#9#9'    LEFT OUTER JOIN TIP_PROGRAM ON PLACANE_STOR.TIP_PROGRAM_I' +
        'D = TIP_PROGRAM.TIP_PROGRAM_ID'
      
        '                            LEFT OUTER JOIN TIP_PRODKANAL ON PLA' +
        'CANE_STOR.TIP_PK_ID = TIP_PRODKANAL.TIP_PK_ID'
      
        #9#9#9'    LEFT OUTER JOIN DRZAVA ON PLACANE_STOR.DRZAVA_ID = DRZAVA' +
        '.DRZAVA_ID'
      
        '                            LEFT OUTER JOIN VRSTA_CENIKA ON case' +
        ' when 999000>PLACANE_STOR.POGODBA_ID then 999000 else PLACANE_ST' +
        'OR.POGODBA_ID end = VRSTA_CENIKA.CENIK_ID AND VRSTA_CENIKA.REC_Z' +
        'DR = 1'
      
        #9#9#9'    LEFT OUTER JOIN PARTNER ON PLACANE_STOR.SKUPINA_ID = PART' +
        'NER.PARTNER_ID'
      
        #9#9#9'    LEFT OUTER JOIN PARTNER P1 ON PLACANE_STOR.PARTNER_ID = P' +
        '1.PARTNER_ID'
      
        #9#9#9'    LEFT OUTER JOIN REGIJA ON DRZAVA.REGIJA_ID = REGIJA.REGIJ' +
        'A_ID'
      
        #9#9#9'    LEFT OUTER JOIN OSEBJE ON PLACANE_STOR.NOSILEC_ID = OSEBJ' +
        'E.OSEBA_ID'
      
        #9#9#9'    LEFT OUTER JOIN OSEBJE SKRBNIK ON PLACANE_STOR.SKRBNIK_ID' +
        ' = SKRBNIK.OSEBA_ID'
      
        #9#9#9'    LEFT OUTER JOIN OSEBJE AGENT ON PLACANE_STOR.AGENT_ID = A' +
        'GENT.OSEBA_ID'
      'WHERE PLACANE_STOR.OBRAT_ID=STR_MESTO.STR_MESTO_ID and'
      '      ISNULL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1 and'
      
        '      (ISNULL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITER' +
        'IJ.OBRAT_ID=PLACANE_STOR.OBRAT_ID) and'
      '      PLACANE_STOR.DATUM >= :DATUMOD and'
      '      PLACANE_STOR.DATUM <= :DATUMDO'
      'GROUP BY'
      
        '      PLACANE_STOR.OBRAT_ID,STR_MESTO.NAZIV,KATEGORIJA.NAZIV,KAT' +
        'EGORIJA.KATEGORIJA_ID,'
      '      STORITEV_KRITERIJ.KONTO_ID,'
      
        '      CASE ISNULL(STORITEV_KRITERIJ.STR_MESTO_ID,0) WHEN 0 THEN ' +
        'PLACANE_STOR.STR_MESTO_ID ELSE STORITEV_KRITERIJ.STR_MESTO_ID EN' +
        'D,'
      '      STORITEV_KRITERIJ.KRITERIJ_ID,PLACANE_STOR.DATUM,'
      '      PLACANE_STOR.TIP_PROSTOR_ID, TIP_PROSTOR.NAZIV,'
      '      REGIJA.NAZIV,'
      '      OSEBJE.NAZIV, SKRBNIK.NAZIV, AGENT.NAZIV,'
      
        '      CASE WHEN 999000>PLACANE_STOR.POGODBA_ID THEN CONVERT(VARC' +
        'HAR(40),PLACANE_STOR.POGODBA_ID) ELSE VRSTA_CENIKA.NAZIV END,'
      '      VRSTA_CENIKA.NAZIV,'
      
        '      STORITEV_KRITERIJ.NAZIV,VRSTA_STORITVE.NAZIV,STORITEV_KRIT' +
        'ERIJ.PROMET_DA_NE,PLACANE_STOR.STORITEV_ID,'
      
        '      PLACANE_STOR.DAVEK,TIP_GOST.NAZIV,TIP_PROGRAM.NAZIV,TIP_PR' +
        'ODKANAL.NAZIV,'
      
        '      case PLACANE_STOR.DRZAVA_ID when 1 then '#39'Doma'#269'i'#39' else '#39'Tuj' +
        'i'#39' end,'
      
        '      case PLACANE_STOR.GOT_NEGOT when 0 then '#39'DAV'#268'NI NEZAVEZANC' +
        'I'#39' else '#39'DAV'#268'NI ZAVEZANCI'#39' end,'
      '      PARTNER.PARTNER_ID,P1.PARTNER_ID,'
      
        '      PARTNER.NAZIV,P1.NAZIV,DRZAVA.OZNAKA,DRZAVA.NAZIV,STORITEV' +
        '.NAZIV,PLACANE_STOR.VRSTA_STORITVE'
      
        ') A LEFT OUTER JOIN STR_MESTO SM_I on A.STR_MESTO_ID = SM_I.STR_' +
        'MESTO_ID'
      '')
    Left = 586
    Top = 141
    ParamData = <
      item
        Name = 'DATUMOD'
        ParamType = ptInput
      end
      item
        Name = 'DATUMDO'
        ParamType = ptInput
      end>
  end
  object sqlOsnovaPKat_MS: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT KATEGORIJA.NAZIV AS KATEGORIJA, SM.NAZIV as STRMESTO,'
      '     PLACANE_STOR.DATUM,'
      
        '     SUBSTRING(CAST(DATEPART(DW,PLACANE_STOR.DATUM) AS VARCHAR),' +
        '1,1) as DAN,'
      
        '     SUBSTRING(CAST(DATEPART(DW,PLACANE_STOR.DATUM) AS VARCHAR),' +
        '1,12) as DAN_V_TEDNU,'
      
        '     RIGHT('#39'0'#39'+LTRIM(STR(DATEPART(MM,PLACANE_STOR.DATUM))),2) AS' +
        ' MESEC,'
      
        '     SUBSTRING(CAST(DATEPART(YYYY,PLACANE_STOR.DATUM) AS VARCHAR' +
        '),1,4) as LETO,'
      
        #9'   STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV AS KRI' +
        'TERIJ, PLACANE_STOR.VRSTA_STORITVE, VRSTA_STORITVE.NAZIV AS VRST' +
        'A_STOR,'
      '     TIP_PROSTOR_ID, TIP_PROSTORA,'
      
        #9'   TIP_GOST.NAZIV AS TIP_GOST, TIP_PROGRAM.NAZIV AS TIP_PROGRAM' +
        ', PARTNER.PARTNER_ID, P1.PARTNER_ID AS PLACNIK_ID, PARTNER.NAZIV' +
        ' AS SKUPINA, P1.NAZIV AS PLACNIK, DRZAVA.OZNAKA AS DRZ, DRZAVA.N' +
        'AZIV AS DRZAVA,'
      '     0 as STR_MESTO_ID, 1.1 as CENA,'
      
        #9'   CASE PLACANE_STOR.GOT_NEGOT WHEN 0 THEN '#39'DAV'#268'NI NEZAVEZANCI'#39 +
        ' ELSE '#39'DAV'#268'NI ZAVEZANCI'#39' END AS ZAVEZANEC,'
      
        #9'   CASE PLACANE_STOR.GOT_NEGOT WHEN 0 THEN '#39'DAV'#268'NI NEZAVEZANCI'#39 +
        ' ELSE '#39'DAV'#268'NI ZAVEZANCI'#39' END AS VRSTA_PLACILA,'
      
        #9'   CASE PLACANE_STOR.GOT_NEGOT WHEN 0 THEN '#39'DAV'#268'NI NEZAVEZANCI'#39 +
        ' ELSE '#39'DAV'#268'NI ZAVEZANCI'#39' END AS TIP_PLACILA,'
      
        #9'   CASE VRSTA_CENIKA.NAZIV WHEN null THEN CONVERT(VARCHAR(40),P' +
        'LACANE_STOR.POGODBA_ID) ELSE VRSTA_CENIKA.NAZIV END as POGODBA_I' +
        'D,'
      
        #9'   PLACANE_STOR.STORITEV_ID, STORITEV.NAZIV AS STORITEV, STORIT' +
        'EV_KRITERIJ.PROMET_DA_NE,'
      
        #9'   sum(CASE STORITEV.VRSTA_STORITVE WHEN 1 THEN PLACANE_STOR.KO' +
        'LICINA  ELSE 0 END ) AS St_Nocitev,'
      
        '     sum(CASE STORITEV.VRSTA_STORITVE WHEN 1 THEN PLACANE_STOR.S' +
        'T_SOB ELSE 0 END) AS St_Sob,'
      '     PLACANE_STOR.DAVEK AS DAVEK_PROC,'
      #9'   sum(PLACANE_STOR.KOLICINA) as Kolicina,'
      '     sum(PLACANE_STOR.ZNESEK) as Storitve,'
      #9'   sum(PLACANE_STOR.POPUST) as Popust,'
      
        '     round(sum(PLACANE_STOR.POPUST) / ((100 + PLACANE_STOR.DAVEK' +
        ')/100),2) AS Popust_N,'
      #9'   sum(PLACANE_STOR.ZNESEK)-sum(PLACANE_STOR.POPUST) as Promet,'
      
        #9'   round((sum(PLACANE_STOR.ZNESEK)-sum(PLACANE_STOR.POPUST)) / ' +
        '((100 + PLACANE_STOR.DAVEK)/100),2) AS Osnova,'
      
        #9'   (sum(PLACANE_STOR.ZNESEK)-sum(PLACANE_STOR.POPUST) - round((' +
        'sum(PLACANE_STOR.ZNESEK)-sum(PLACANE_STOR.POPUST)) / ((100 + PLA' +
        'CANE_STOR.DAVEK)/100),2)) as davek'
      
        'FROM PLACANE_STOR, KATEGORIJA, STORITEV, VRSTA_STORITVE, STORITE' +
        'V_KRITERIJ, KATEGORIJA SM, TIP_PROSTOR, TIP_GOST, TIP_PROGRAM, P' +
        'ARTNER, PARTNER P1,DRZAVA, VRSTA_CENIKA'
      'WHERE PLACANE_STOR.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE and'
      
        #9'  PLACANE_STOR.VRSTA_STORITVE = VRSTA_STORITVE.VRSTA_STORITVE a' +
        'nd'
      '      PLACANE_STOR.STORITEV_ID = STORITEV.STORITEV_ID and'
      '      ISNULL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1 and'
      
        '      (ISNULL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITER' +
        'IJ.OBRAT_ID=PLACANE_STOR.OBRAT_ID) and'
      '      STORITEV.KRITERIJ_ID_1 = STORITEV_KRITERIJ.KRITERIJ_ID and'
      #9'  PLACANE_STOR.KATEGORIJA = SM.KATEGORIJA_ID and'
      
        #9'  CASE STORITEV_KRITERIJ.STR_MESTO_ID WHEN null THEN PLACANE_ST' +
        'OR.KATEGORIJA ELSE STORITEV_KRITERIJ.STR_MESTO_ID END = KATEGORI' +
        'JA.KATEGORIJA_ID and'
      '    PLACANE_STOR.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID and'
      #9'  PLACANE_STOR.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID and'
      #9'  PLACANE_STOR.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID and'
      #9'  PLACANE_STOR.SKUPINA_ID = PARTNER.PARTNER_ID and'
      #9'  PLACANE_STOR.PARTNER_ID = P1.PARTNER_ID and'
      #9'  PLACANE_STOR.DRZAVA_ID = DRZAVA.DRZAVA_ID and'
      #9'  PLACANE_STOR.POGODBA_ID = VRSTA_CENIKA.CENIK_ID and'
      #9'  ISNULL(VRSTA_CENIKA.REC_ZDR,1) = 1 and'
      '      PLACANE_STOR.DATUM >= :DATUMOD and'
      '      PLACANE_STOR.DATUM <= :DATUMDO'
      'GROUP BY'
      
        '      PLACANE_STOR.OBRAT_ID,KATEGORIJA.NAZIV,KATEGORIJA.KATEGORI' +
        'JA_ID,SM.KATEGORIJA_ID, SM.NAZIV,PLACANE_STOR.DATUM,'
      
        '      STORITEV_KRITERIJ.STR_MESTO_ID,STORITEV_KRITERIJ.KRITERIJ_' +
        'ID,PLACANE_STOR.STORITEV_ID,'
      
        '      CASE VRSTA_CENIKA.NAZIV WHEN null THEN CONVERT(VARCHAR(40)' +
        ',PLACANE_STOR.POGODBA_ID) ELSE VRSTA_CENIKA.NAZIV END,'
      '      PLACANE_STOR.TIP_PROSTOR_ID, TIP_PROSTOR.NAZIV,'
      
        #9'  STORITEV_KRITERIJ.NAZIV,VRSTA_STORITVE.NAZIV,STORITEV_KRITERI' +
        'J.PROMET_DA_NE,PLACANE_STOR.GOT_NEGOT,'
      
        #9'  PLACANE_STOR.DAVEK,TIP_GOST.NAZIV,TIP_PROGRAM.NAZIV,PARTNER.P' +
        'ARTNER_ID,P1.PARTNER_ID,'
      
        #9'  PARTNER.NAZIV,P1.NAZIV,DRZAVA.OZNAKA,DRZAVA.NAZIV,STORITEV.NA' +
        'ZIV,PLACANE_STOR.VRSTA_STORITVE'
      '')
    Left = 690
    Top = 141
    ParamData = <
      item
        Name = 'DATUMOD'
        ParamType = ptInput
      end
      item
        Name = 'DATUMDO'
        ParamType = ptInput
      end>
  end
  object sqlOsnovaPP: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select KATEGORIJA, KATEGORIJA_ID, OBRAT_ID, STRMESTO, A.STR_MEST' +
        'O_ID, SM_I.NAZIV as STRMESTO_IZVOR, KONTO,'
      '       DATUM, DAN, DAN_V_TEDNU, MESEC, LETO,'
      '       TIP_PROSTOR_ID, TIP_PROSTORA,'
      '       TIP_GOST, TIP_PROGRAM, PROD_KANAL,'
      '       PARTNER_ID, SKUPINA, PLACNIK_ID, PLACNIK, GOSTI,'
      '       DRZ, DRZAVA, REGIJA,'
      '       POGODBA_ID, CENIK,'
      
        '       KRITERIJ_ID,KRITERIJ, VRSTA_STORITVE, cast(VRSTA_STORITVE' +
        ' as char)||'#39'-'#39'||VRSTA_STOR as VRSTA_STOR, STORITEV_ID, STORITEV,'
      
        '       PROMET_DA_NE, DAVEK_PROC, ZAVEZANEC, VRSTA_PLACILA, TIP_P' +
        'LACILA, OSEBJE,'
      
        '       case OSEBJE_PODROCJE when 2 then '#39'Rezervacija'#39' when 3 the' +
        'n '#39'Prijava'#39' else '#39'Odjava'#39' end OSEBJE_PODROCJE,'
      '       St_Nocitev,'
      '       St_Sob,'
      '       Cena,'
      '       Kolicina,'
      '       Storitve,'
      '       Popust,'
      '       Popust_N,'
      '       Promet,'
      '       Osnova,'
      '       Davek'
      'from ('
      'SELECT KATEGORIJA.NAZIV AS KATEGORIJA, KATEGORIJA.KATEGORIJA_ID,'
      '       PLACANE_STOR.OBRAT_ID, STR_MESTO.NAZIV as STRMESTO,'
      
        '       decode(nvl(STORITEV_KRITERIJ.STR_MESTO_ID,0),0,PLACANE_ST' +
        'OR.STR_MESTO_ID,STORITEV_KRITERIJ.STR_MESTO_ID) as STR_MESTO_ID,'
      '       STORITEV_KRITERIJ.KONTO_ID AS KONTO,'
      '       PLACANE_STOR.DATUM,'
      
        '       RPAD(SUBSTR(TO_CHAR(PLACANE_STOR.DATUM,'#39'D'#39'),1,1),1) as DA' +
        'N,'
      
        '       RPAD(SUBSTR(TO_CHAR(PLACANE_STOR.DATUM,'#39'Day'#39'),1,12),12) a' +
        's DAN_V_TEDNU,'
      
        '       RPAD(SUBSTR(TO_CHAR(PLACANE_STOR.DATUM,'#39'MM'#39')||'#39'-'#39'||TO_CHA' +
        'R(PLACANE_STOR.DATUM,'#39'MON'#39'),1,6),6) AS MESEC,'
      
        '       RPAD(SUBSTR(TO_CHAR(PLACANE_STOR.DATUM,'#39'YYYY'#39'),1,4),4) as' +
        ' LETO,'
      
        '       PLACANE_STOR.TIP_PROSTOR_ID, TIP_PROSTOR.NAZIV TIP_PROSTO' +
        'RA,'
      
        '       TIP_GOST.NAZIV AS TIP_GOST, TIP_PROGRAM.NAZIV AS TIP_PROG' +
        'RAM, TIP_PRODKANAL.NAZIV AS PROD_KANAL,'
      
        '       PARTNER.PARTNER_ID, PARTNER.NAZIV AS SKUPINA, P1.PARTNER_' +
        'ID AS PLACNIK_ID, P1.NAZIV AS PLACNIK,'
      
        '       decode(PLACANE_STOR.DRZAVA_ID,1,'#39'Doma'#269'i'#39','#39'Tuji'#39') as GOSTI' +
        ','
      
        '       DRZAVA.OZNAKA AS DRZ, DRZAVA.NAZIV AS DRZAVA, REGIJA.NAZI' +
        'V AS REGIJA,'
      
        '       decode(SIGN(999000-PLACANE_STOR.POGODBA_ID),1,TO_CHAR(PLA' +
        'CANE_STOR.POGODBA_ID)||'#39'-'#39'||POGODBA.KON_OSEBA,VRSTA_CENIKA.NAZIV' +
        ') as POGODBA_ID,'
      '       VRSTA_CENIKA.NAZIV as CENIK,'
      
        '       STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV AS ' +
        'KRITERIJ,'
      
        '       PLACANE_STOR.VRSTA_STORITVE AS VRSTA_STORITVE, VRSTA_STOR' +
        'ITVE.NAZIV AS VRSTA_STOR,'
      
        '       PLACANE_STOR.STORITEV_ID, STORITEV.NAZIV AS STORITEV, STO' +
        'RITEV_KRITERIJ.PROMET_DA_NE,'
      '       PLACANE_STOR.DAVEK as DAVEK_PROC,'
      
        '       decode(PLACILO.ZAVEZANEC,0,'#39'DAV'#268'NI NEZAVEZANCI'#39','#39'DAV'#268'NI Z' +
        'AVEZANCI'#39') AS ZAVEZANEC,'
      '       case PLACILO.VRSTA_PLACILA when 0 then '#39'Eksterno pla'#269'ilo'#39
      '                                  when 1 then '#39'Interno pla'#269'ilo'#39
      
        '                                  when 2 then '#39'Eviden'#269'ni voucher' +
        #39
      
        '                                  else '#39'??'#39' end as VRSTA_PLACILA' +
        ','
      '       PLACILO.TIP_PLACILO as TIP_PLACILA,'
      
        '       OSEBJE.NAZIV AS OSEBJE, PLACANE_STOR.NOSILEC_PODROCJE AS ' +
        'OSEBJE_PODROCJE,'
      
        '       sum(decode(STORITEV.VRSTA_STORITVE,1,PLACANE_STOR.KOLICIN' +
        'A,0)) AS St_Nocitev,'
      
        '       sum(decode(STORITEV.VRSTA_STORITVE,1,PLACANE_STOR.ST_SOB,' +
        '0)) AS St_Sob,'
      '       1.0 as CENA,'
      '       sum(PLACANE_STOR.KOLICINA) as Kolicina,'
      '       sum(PLACANE_STOR.ZNESEK) as Storitve,'
      '       sum(PLACANE_STOR.POPUST) as Popust,'
      
        '       sum(PLACANE_STOR.POPUST) / ((100 + PLACANE_STOR.DAVEK)/10' +
        '0) AS Popust_N,'
      
        '       sum(PLACANE_STOR.ZNESEK)-sum(PLACANE_STOR.POPUST) as Prom' +
        'et,'
      
        '       (sum(PLACANE_STOR.ZNESEK)-sum(PLACANE_STOR.POPUST)) / ((1' +
        '00 + PLACANE_STOR.DAVEK)/100) AS Osnova,'
      
        '       (sum(PLACANE_STOR.ZNESEK)-sum(PLACANE_STOR.POPUST)) - ((s' +
        'um(PLACANE_STOR.ZNESEK)-sum(PLACANE_STOR.POPUST)) / ((100 + PLAC' +
        'ANE_STOR.DAVEK)/100)) as davek'
      
        'FROM PLACANE_STOR, KATEGORIJA, TIP_PROSTOR, STORITEV, VRSTA_STOR' +
        'ITVE, STORITEV_KRITERIJ, STR_MESTO, TIP_GOST, TIP_PROGRAM, TIP_P' +
        'RODKANAL,'
      '     PARTNER, PARTNER P1,DRZAVA, VRSTA_CENIKA, POGODBA, PLACILO,'
      '     REGIJA, OSEBJE'
      'WHERE PLACANE_STOR.OBRAT_ID=STR_MESTO.STR_MESTO_ID and'
      
        '      PLACANE_STOR.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+) a' +
        'nd'
      
        '      PLACANE_STOR.VRSTA_STORITVE = VRSTA_STORITVE.VRSTA_STORITV' +
        'E(+) and'
      '      PLACANE_STOR.STORITEV_ID = STORITEV.STORITEV_ID(+) and'
      '      NVL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1 and'
      
        '      (NVL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITERIJ.' +
        'OBRAT_ID=PLACANE_STOR.OBRAT_ID) and'
      
        '      STORITEV.KRITERIJ_ID_1 = STORITEV_KRITERIJ.KRITERIJ_ID(+) ' +
        'and'
      '      PLACANE_STOR.KATEGORIJA = KATEGORIJA.KATEGORIJA_ID(+) and'
      
        '      PLACANE_STOR.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID(+' +
        ') and'
      '      PLACANE_STOR.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+) and'
      '      PLACANE_STOR.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+) and'
      
        '      PLACANE_STOR.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID(+' +
        ') and'
      '      PLACANE_STOR.TIP_PK_ID = TIP_PRODKANAL.TIP_PK_ID(+) and'
      '      PLACANE_STOR.SKUPINA_ID = PARTNER.PARTNER_ID(+) and'
      '      PLACANE_STOR.PARTNER_ID = P1.PARTNER_ID(+) and'
      '      PLACANE_STOR.DRZAVA_ID = DRZAVA.DRZAVA_ID(+) and'
      '      PLACANE_STOR.POGODBA_ID = POGODBA.POGODBA_ID(+) and'
      
        '      decode(SIGN(999000-PLACANE_STOR.POGODBA_ID),1,999000,PLACA' +
        'NE_STOR.POGODBA_ID) = VRSTA_CENIKA.CENIK_ID(+) and'
      '      PLACANE_STOR.GOT_NEGOT = PLACILO.TIP_PLACILO_ID(+) and'
      '      DRZAVA.REGIJA_ID = REGIJA.REGIJA_ID(+) and'
      '      PLACANE_STOR.NOSILEC_ID = OSEBJE.OSEBA_ID(+) and'
      '      nvl(VRSTA_CENIKA.REC_ZDR,1) = 1 and'
      '      PLACANE_STOR.DATUM >= :DATUMOD and'
      '      PLACANE_STOR.DATUM <= :DATUMDO'
      'GROUP BY'
      '       KATEGORIJA.NAZIV, KATEGORIJA.KATEGORIJA_ID,'
      '       PLACANE_STOR.OBRAT_ID, STR_MESTO.NAZIV,'
      
        '       decode(nvl(STORITEV_KRITERIJ.STR_MESTO_ID,0),0,PLACANE_ST' +
        'OR.STR_MESTO_ID,STORITEV_KRITERIJ.STR_MESTO_ID),'
      '       STORITEV_KRITERIJ.KONTO_ID,'
      '       PLACANE_STOR.DATUM,'
      '       RPAD(SUBSTR(TO_CHAR(PLACANE_STOR.DATUM,'#39'D'#39'),1,1),1),'
      '       RPAD(SUBSTR(TO_CHAR(PLACANE_STOR.DATUM,'#39'Day'#39'),1,12),12),'
      
        '       RPAD(SUBSTR(TO_CHAR(PLACANE_STOR.DATUM,'#39'MM'#39')||'#39'-'#39'||TO_CHA' +
        'R(PLACANE_STOR.DATUM,'#39'MON'#39'),1,6),6),'
      '       RPAD(SUBSTR(TO_CHAR(PLACANE_STOR.DATUM,'#39'YYYY'#39'),1,4),4),'
      '       PLACANE_STOR.TIP_PROSTOR_ID, TIP_PROSTOR.NAZIV,'
      '       TIP_GOST.NAZIV, TIP_PROGRAM.NAZIV, TIP_PRODKANAL.NAZIV,'
      
        '       PARTNER.PARTNER_ID, PARTNER.NAZIV, P1.PARTNER_ID, P1.NAZI' +
        'V,'
      
        '       PLACANE_STOR.DRZAVA_ID, DRZAVA.OZNAKA, DRZAVA.NAZIV, REGI' +
        'JA.NAZIV,'
      
        '       decode(SIGN(999000-PLACANE_STOR.POGODBA_ID),1,TO_CHAR(PLA' +
        'CANE_STOR.POGODBA_ID)||'#39'-'#39'||POGODBA.KON_OSEBA,VRSTA_CENIKA.NAZIV' +
        '),'
      '       VRSTA_CENIKA.NAZIV,'
      '       STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV,'
      '       PLACANE_STOR.VRSTA_STORITVE, VRSTA_STORITVE.NAZIV,'
      
        '       PLACANE_STOR.STORITEV_ID, STORITEV.NAZIV, STORITEV_KRITER' +
        'IJ.PROMET_DA_NE,'
      
        '       PLACANE_STOR.DAVEK, decode(PLACILO.ZAVEZANEC,0,'#39'DAV'#268'NI NE' +
        'ZAVEZANCI'#39','#39'DAV'#268'NI ZAVEZANCI'#39'),'
      '       case PLACILO.VRSTA_PLACILA when 0 then '#39'Eksterno pla'#269'ilo'#39
      '                                  when 1 then '#39'Interno pla'#269'ilo'#39
      
        '                                  when 2 then '#39'Eviden'#269'ni voucher' +
        #39
      '                                  else '#39'??'#39' end,'
      
        '       PLACILO.TIP_PLACILO, OSEBJE.NAZIV, PLACANE_STOR.NOSILEC_P' +
        'ODROCJE'
      ') A, STR_MESTO SM_I'
      'where A.STR_MESTO_ID = SM_I.STR_MESTO_ID(+)')
    Left = 790
    Top = 559
    ParamData = <
      item
        Name = 'DATUMOD'
        DataType = ftDate
        ParamType = ptInput
        Value = 37987d
      end
      item
        Name = 'DATUMDO'
        DataType = ftDate
        ParamType = ptInput
        Value = 38009d
      end>
  end
  object sqlOsnovaPPKat: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select KATEGORIJA, KATEGORIJA_ID, OBRAT_ID, STRMESTO, A.STR_MEST' +
        'O_ID, SM_I.NAZIV as STRMESTO_IZVOR, KONTO,'
      '       DATUM, DAN, DAN_V_TEDNU, MESEC, LETO,'
      '       TIP_PROSTOR_ID, TIP_PROSTORA,'
      '       TIP_GOST, TIP_PROGRAM, PROD_KANAL,'
      '       PARTNER_ID, SKUPINA, PLACNIK_ID, PLACNIK, GOSTI,'
      '       DRZ, DRZAVA, REGIJA,'
      '       POGODBA_ID, CENIK,'
      
        '       KRITERIJ_ID,KRITERIJ, VRSTA_STORITVE, cast(VRSTA_STORITVE' +
        ' as char)||'#39'-'#39'||VRSTA_STOR as VRSTA_STOR, STORITEV_ID, STORITEV,'
      
        '       PROMET_DA_NE, DAVEK_PROC, ZAVEZANEC, VRSTA_PLACILA, TIP_P' +
        'LACILA, OSEBJE,'
      
        '       case OSEBJE_PODROCJE when 2 then '#39'Rezervacija'#39' when 3 the' +
        'n '#39'Prijava'#39' else '#39'Odjava'#39' end OSEBJE_PODROCJE,'
      '       St_Nocitev,'
      '       St_Sob,'
      '       Cena,'
      '       Kolicina,'
      '       Storitve,'
      '       Popust,'
      '       Popust_N,'
      '       Promet,'
      '       Osnova,'
      '       Davek'
      'from ('
      
        'SELECT KATEGORIJA.NAZIV AS KATEGORIJA, KATEGORIJA.KATEGORIJA_ID,' +
        ' SM.KATEGORIJA_ID as OBRAT_ID, SM.NAZIV as STRMESTO,'
      
        '       decode(nvl(STORITEV_KRITERIJ.STR_MESTO_ID,0),0,PLACANE_ST' +
        'OR.STR_MESTO_ID,STORITEV_KRITERIJ.STR_MESTO_ID) as STR_MESTO_ID,'
      '       STORITEV_KRITERIJ.KONTO_ID AS KONTO,'
      '       PLACANE_STOR.DATUM,'
      
        '       RPAD(SUBSTR(TO_CHAR(PLACANE_STOR.DATUM,'#39'D'#39'),1,1),1) as DA' +
        'N,'
      
        '       RPAD(SUBSTR(TO_CHAR(PLACANE_STOR.DATUM,'#39'Day'#39'),1,12),12) a' +
        's DAN_V_TEDNU,'
      
        '       RPAD(SUBSTR(TO_CHAR(PLACANE_STOR.DATUM,'#39'MM'#39')||'#39'-'#39'||TO_CHA' +
        'R(PLACANE_STOR.DATUM,'#39'MON'#39'),1,6),6) AS MESEC,'
      
        '       RPAD(SUBSTR(TO_CHAR(PLACANE_STOR.DATUM,'#39'YYYY'#39'),1,4),4) as' +
        ' LETO,'
      
        '       PLACANE_STOR.TIP_PROSTOR_ID, TIP_PROSTOR.NAZIV TIP_PROSTO' +
        'RA,'
      
        '       TIP_GOST.NAZIV AS TIP_GOST, TIP_PROGRAM.NAZIV AS TIP_PROG' +
        'RAM, TIP_PRODKANAL.NAZIV AS PROD_KANAL,'
      
        '       PARTNER.PARTNER_ID, PARTNER.NAZIV AS SKUPINA, P1.PARTNER_' +
        'ID AS PLACNIK_ID, P1.NAZIV AS PLACNIK,'
      
        '       decode(PLACANE_STOR.DRZAVA_ID,1,'#39'Doma'#269'i'#39','#39'Tuji'#39') as GOSTI' +
        ','
      
        '       DRZAVA.OZNAKA AS DRZ, DRZAVA.NAZIV AS DRZAVA, REGIJA.NAZI' +
        'V AS REGIJA,'
      
        '       decode(SIGN(999000-PLACANE_STOR.POGODBA_ID),1,TO_CHAR(PLA' +
        'CANE_STOR.POGODBA_ID)||'#39'-'#39'||POGODBA.KON_OSEBA,VRSTA_CENIKA.NAZIV' +
        ') as POGODBA_ID,'
      '       VRSTA_CENIKA.NAZIV as CENIK,'
      
        '       STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV AS ' +
        'KRITERIJ,'
      
        '       PLACANE_STOR.VRSTA_STORITVE AS VRSTA_STORITVE, VRSTA_STOR' +
        'ITVE.NAZIV AS VRSTA_STOR,'
      
        '       PLACANE_STOR.STORITEV_ID, STORITEV.NAZIV AS STORITEV, STO' +
        'RITEV_KRITERIJ.PROMET_DA_NE,'
      '       PLACANE_STOR.DAVEK as DAVEK_PROC,'
      
        '       decode(PLACILO.ZAVEZANEC,0,'#39'DAV'#268'NI NEZAVEZANCI'#39','#39'DAV'#268'NI Z' +
        'AVEZANCI'#39') AS ZAVEZANEC,'
      '       case PLACILO.VRSTA_PLACILA when 0 then '#39'Eksterno pla'#269'ilo'#39
      '                                  when 1 then '#39'Interno pla'#269'ilo'#39
      
        '                                  when 2 then '#39'Eviden'#269'ni voucher' +
        #39
      
        '                                  else '#39'??'#39' end as VRSTA_PLACILA' +
        ','
      '       PLACILO.TIP_PLACILO as TIP_PLACILA,'
      
        '       OSEBJE.NAZIV AS OSEBJE, PLACANE_STOR.NOSILEC_PODROCJE AS ' +
        'OSEBJE_PODROCJE,'
      
        '       sum(decode(STORITEV.VRSTA_STORITVE,1,PLACANE_STOR.KOLICIN' +
        'A,0)) AS St_Nocitev,'
      
        '       sum(decode(STORITEV.VRSTA_STORITVE,1,PLACANE_STOR.ST_SOB,' +
        '0)) AS St_Sob,'
      '       1.0 as CENA,'
      '       sum(PLACANE_STOR.KOLICINA) as Kolicina,'
      '       sum(PLACANE_STOR.ZNESEK) as Storitve,'
      '       sum(PLACANE_STOR.POPUST) as Popust,'
      
        '       sum(PLACANE_STOR.POPUST) / ((100 + PLACANE_STOR.DAVEK)/10' +
        '0) AS Popust_N,'
      
        '       sum(PLACANE_STOR.ZNESEK)-sum(PLACANE_STOR.POPUST) as Prom' +
        'et,'
      
        '       (sum(PLACANE_STOR.ZNESEK)-sum(PLACANE_STOR.POPUST)) / ((1' +
        '00 + PLACANE_STOR.DAVEK)/100) AS Osnova,'
      
        '       (sum(PLACANE_STOR.ZNESEK)-sum(PLACANE_STOR.POPUST)) - ((s' +
        'um(PLACANE_STOR.ZNESEK)-sum(PLACANE_STOR.POPUST)) / ((100 + PLAC' +
        'ANE_STOR.DAVEK)/100)) as davek'
      
        'FROM PLACANE_STOR, KATEGORIJA, TIP_PROSTOR, STORITEV, VRSTA_STOR' +
        'ITVE, STORITEV_KRITERIJ, KATEGORIJA SM, TIP_GOST, TIP_PROGRAM, T' +
        'IP_PRODKANAL,'
      '     PARTNER, PARTNER P1,DRZAVA, VRSTA_CENIKA, POGODBA, PLACILO,'
      '     REGIJA, OSEBJE'
      
        'WHERE PLACANE_STOR.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+) a' +
        'nd'
      
        '      PLACANE_STOR.VRSTA_STORITVE = VRSTA_STORITVE.VRSTA_STORITV' +
        'E(+) and'
      '      PLACANE_STOR.STORITEV_ID = STORITEV.STORITEV_ID(+) and'
      '      NVL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1 and'
      
        '      (NVL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITERIJ.' +
        'OBRAT_ID=PLACANE_STOR.OBRAT_ID) and'
      
        '      STORITEV.KRITERIJ_ID_1 = STORITEV_KRITERIJ.KRITERIJ_ID(+) ' +
        'and'
      '      PLACANE_STOR.KATEGORIJA = SM.KATEGORIJA_ID and'
      
        '      decode(STORITEV_KRITERIJ.STR_MESTO_ID,null,PLACANE_STOR.KA' +
        'TEGORIJA,STORITEV_KRITERIJ.STR_MESTO_ID) = KATEGORIJA.KATEGORIJA' +
        '_ID and'
      
        '      PLACANE_STOR.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID(+' +
        ') and'
      '      PLACANE_STOR.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+) and'
      
        '      PLACANE_STOR.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID(+' +
        ') and'
      '      PLACANE_STOR.TIP_PK_ID = TIP_PRODKANAL.TIP_PK_ID(+) and'
      '      PLACANE_STOR.SKUPINA_ID = PARTNER.PARTNER_ID(+) and'
      '      PLACANE_STOR.PARTNER_ID = P1.PARTNER_ID(+) and'
      '      PLACANE_STOR.DRZAVA_ID = DRZAVA.DRZAVA_ID(+) and'
      '      PLACANE_STOR.POGODBA_ID = POGODBA.POGODBA_ID(+) and'
      
        '      decode(SIGN(999000-PLACANE_STOR.POGODBA_ID),1,999000,PLACA' +
        'NE_STOR.POGODBA_ID) = VRSTA_CENIKA.CENIK_ID(+) and'
      '      PLACANE_STOR.GOT_NEGOT = PLACILO.TIP_PLACILO_ID(+) and'
      '      DRZAVA.REGIJA_ID = REGIJA.REGIJA_ID(+) and'
      '      PLACANE_STOR.NOSILEC_ID = OSEBJE.OSEBA_ID(+) and'
      '      nvl(VRSTA_CENIKA.REC_ZDR,1) = 1 and'
      '      PLACANE_STOR.DATUM >= :DATUMOD and'
      '      PLACANE_STOR.DATUM <= :DATUMDO'
      'GROUP BY'
      
        '       KATEGORIJA.NAZIV, KATEGORIJA.KATEGORIJA_ID, SM.KATEGORIJA' +
        '_ID, SM.NAZIV,'
      
        '       decode(nvl(STORITEV_KRITERIJ.STR_MESTO_ID,0),0,PLACANE_ST' +
        'OR.STR_MESTO_ID,STORITEV_KRITERIJ.STR_MESTO_ID),'
      '       STORITEV_KRITERIJ.KONTO_ID,'
      '       PLACANE_STOR.DATUM,'
      '       RPAD(SUBSTR(TO_CHAR(PLACANE_STOR.DATUM,'#39'D'#39'),1,1),1),'
      '       RPAD(SUBSTR(TO_CHAR(PLACANE_STOR.DATUM,'#39'Day'#39'),1,12),12),'
      
        '       RPAD(SUBSTR(TO_CHAR(PLACANE_STOR.DATUM,'#39'MM'#39')||'#39'-'#39'||TO_CHA' +
        'R(PLACANE_STOR.DATUM,'#39'MON'#39'),1,6),6),'
      '       RPAD(SUBSTR(TO_CHAR(PLACANE_STOR.DATUM,'#39'YYYY'#39'),1,4),4),'
      '       PLACANE_STOR.TIP_PROSTOR_ID, TIP_PROSTOR.NAZIV,'
      '       TIP_GOST.NAZIV, TIP_PROGRAM.NAZIV, TIP_PRODKANAL.NAZIV,'
      
        '       PARTNER.PARTNER_ID, PARTNER.NAZIV, P1.PARTNER_ID, P1.NAZI' +
        'V,'
      
        '       PLACANE_STOR.DRZAVA_ID, DRZAVA.OZNAKA, DRZAVA.NAZIV, REGI' +
        'JA.NAZIV,'
      
        '       decode(SIGN(999000-PLACANE_STOR.POGODBA_ID),1,TO_CHAR(PLA' +
        'CANE_STOR.POGODBA_ID)||'#39'-'#39'||POGODBA.KON_OSEBA,VRSTA_CENIKA.NAZIV' +
        '),'
      '       VRSTA_CENIKA.NAZIV,'
      '       STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV,'
      '       PLACANE_STOR.VRSTA_STORITVE, VRSTA_STORITVE.NAZIV,'
      
        '       PLACANE_STOR.STORITEV_ID, STORITEV.NAZIV, STORITEV_KRITER' +
        'IJ.PROMET_DA_NE,'
      
        '       PLACANE_STOR.DAVEK, decode(PLACILO.ZAVEZANEC,0,'#39'DAV'#268'NI NE' +
        'ZAVEZANCI'#39','#39'DAV'#268'NI ZAVEZANCI'#39'),'
      '       case PLACILO.VRSTA_PLACILA when 0 then '#39'Eksterno pla'#269'ilo'#39
      '                                  when 1 then '#39'Interno pla'#269'ilo'#39
      
        '                                  when 2 then '#39'Eviden'#269'ni voucher' +
        #39
      '                                  else '#39'??'#39' end,'
      
        '       PLACILO.TIP_PLACILO, OSEBJE.NAZIV, PLACANE_STOR.NOSILEC_P' +
        'ODROCJE'
      ') A, STR_MESTO SM_I'
      'where A.STR_MESTO_ID = SM_I.STR_MESTO_ID(+)')
    Left = 880
    Top = 557
    ParamData = <
      item
        Name = 'DATUMOD'
        DataType = ftDate
        ParamType = ptInput
        Value = 37987d
      end
      item
        Name = 'DATUMDO'
        DataType = ftDate
        ParamType = ptInput
        Value = 38009d
      end>
  end
  object wwQuery1: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'SELECT KATEGORIJA, KATEGORIJA_ID, OBRAT_ID, STRMESTO, A.STR_MEST' +
        'O_ID, SM_I.NAZIV as STRMESTO_IZVOR, KONTO,'
      '       DATUM, DAN, DAN_V_TEDNU, MESEC, LETO,'
      '       TIP_GOST, TIP_PROGRAM, PROD_KANAL,'
      '       PARTNER_ID, SKUPINA, GOSTI,'
      '       DRZ, DRZAVA, REGIJA,'
      '       POGODBA_ID, CENIK,'
      
        '       KRITERIJ_ID,KRITERIJ, VRSTA_STORITVE, VRSTA_STOR,  STORIT' +
        'EV_ID, STORITEV,'
      '       PROMET_DA_NE, DAVEK_PROC,'
      '       sum(St_Nocitev) AS St_Nocitev,'
      '       1.0 as Cena,'
      '       sum(KOLICINA) as Kolicina,'
      '       sum(ZNESEK) as Znesek,'
      '       sum(POPUST) as Popust,'
      '       sum(ZNESEK)-sum(POPUST) as Promet,'
      
        '       round((sum(ZNESEK)-sum(POPUST)) / ((100 + DAVEK_PROC)/100' +
        '),2) AS Osnova,'
      
        '       (sum(ZNESEK)-sum(POPUST)) - round((sum(ZNESEK)-sum(POPUST' +
        ')) / ((100 + DAVEK_PROC)/100),2) as Davek'
      'from ('
      'SELECT KATEGORIJA.NAZIV AS KATEGORIJA, KATEGORIJA.KATEGORIJA_ID,'
      '       SINT_STORITVE.OBRAT_ID, STR_MESTO.NAZIV as STRMESTO,'
      
        '       decode(nvl(STORITEV_KRITERIJ.STR_MESTO_ID,0),0,SINT_STORI' +
        'TVE.STR_MESTO_ID,STORITEV_KRITERIJ.STR_MESTO_ID) as STR_MESTO_ID' +
        ','
      '       STORITEV_KRITERIJ.KONTO_ID AS KONTO,'
      '       SINT_STORITVE.DATUM,'
      
        '       RPAD(SUBSTR(TO_CHAR(SINT_STORITVE.DATUM,'#39'D'#39'),1,1),1) as D' +
        'AN,'
      
        '       RPAD(SUBSTR(TO_CHAR(SINT_STORITVE.DATUM,'#39'Day'#39'),1,12),12) ' +
        'as DAN_V_TEDNU,'
      
        '       RPAD(SUBSTR(TO_CHAR(SINT_STORITVE.DATUM,'#39'MM'#39')||'#39'-'#39'||TO_CH' +
        'AR(SINT_STORITVE.DATUM,'#39'MON'#39'),1,6),6) AS MESEC,'
      
        '       RPAD(SUBSTR(TO_CHAR(SINT_STORITVE.DATUM,'#39'YYYY'#39'),1,4),4) a' +
        's LETO,'
      
        '       TIP_GOST.NAZIV AS TIP_GOST, TIP_PROGRAM.NAZIV AS TIP_PROG' +
        'RAM, TIP_PRODKANAL.NAZIV AS PROD_KANAL,'
      
        '       PARTNER_ID, PARTNER.NAZIV AS SKUPINA, decode(SINT_STORITV' +
        'E.DOMACI_TUJ,0,'#39'Doma?i'#39','#39'Tuji'#39') as GOSTI,'
      
        '       DRZAVA.OZNAKA AS DRZ, DRZAVA.NAZIV AS DRZAVA, REGIJA.NAZI' +
        'V AS REGIJA,'
      
        '       decode(SIGN(999000-SINT_STORITVE.POGODBA_ID),1,TO_CHAR(SI' +
        'NT_STORITVE.POGODBA_ID)||'#39'-'#39'||POGODBA.KON_OSEBA,VRSTA_CENIKA.NAZ' +
        'IV) as POGODBA_ID,'
      '       VRSTA_CENIKA.NAZIV as CENIK,'
      
        '       STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV AS ' +
        'KRITERIJ,'
      
        '       SINT_STORITVE.VRSTA_STORITVE AS VRSTA_STORITVE, VRSTA_STO' +
        'RITVE.NAZIV AS VRSTA_STOR,'
      
        '       SINT_STORITVE.STORITEV_ID, STORITEV.NAZIV AS STORITEV, ST' +
        'ORITEV_KRITERIJ.PROMET_DA_NE,'
      '       SINT_STORITVE.DAVEK_PROC,'
      
        '       sum(decode(STORITEV.VRSTA_STORITVE,1,SINT_STORITVE.KOLICI' +
        'NA,0)) AS St_Nocitev,'
      '       1.0 as Cena,'
      '       sum(SINT_STORITVE.KOLICINA) as Kolicina,'
      '       sum(SINT_STORITVE.ZNESEK) as Znesek,'
      '       0.0 as Popust,'
      '       sum(SINT_STORITVE.ZNESEK) as Promet,'
      
        '       round(sum(SINT_STORITVE.ZNESEK) / ((100 + SINT_STORITVE.D' +
        'AVEK_PROC)/100),2) AS Osnova,'
      
        '       (sum(SINT_STORITVE.ZNESEK) - round(sum(SINT_STORITVE.ZNES' +
        'EK) / ((100 + SINT_STORITVE.DAVEK_PROC)/100),2)) as Davek'
      
        'FROM SINT_STORITVE, KATEGORIJA, STORITEV, VRSTA_STORITVE, STORIT' +
        'EV_KRITERIJ, STR_MESTO, TIP_GOST, TIP_PROGRAM, TIP_PRODKANAL,'
      '     PARTNER, DRZAVA, VRSTA_CENIKA, POGODBA, REGIJA'
      'WHERE SINT_STORITVE.OBRAT_ID=STR_MESTO.STR_MESTO_ID and'
      
        '      SINT_STORITVE.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+) ' +
        'and'
      
        '      SINT_STORITVE.VRSTA_STORITVE = VRSTA_STORITVE.VRSTA_STORIT' +
        'VE(+) and'
      '      SINT_STORITVE.STORITEV_ID = STORITEV.STORITEV_ID(+) and'
      '      NVL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1 and'
      
        '      (NVL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITERIJ.' +
        'OBRAT_ID=SINT_STORITVE.OBRAT_ID) and'
      
        '      STORITEV.KRITERIJ_ID_1 = STORITEV_KRITERIJ.KRITERIJ_ID(+) ' +
        'and'
      '      DRZAVA.REGIJA_ID = REGIJA.REGIJA_ID(+) and'
      
        '      SINT_STORITVE.KATEGORIJA_ID = KATEGORIJA.KATEGORIJA_ID(+) ' +
        'and'
      '      SINT_STORITVE.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+) and'
      
        '      SINT_STORITVE.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID(' +
        '+) and'
      '      SINT_STORITVE.TIP_PK_ID = TIP_PRODKANAL.TIP_PK_ID(+) and'
      '      SINT_STORITVE.SKUPINA_ID = PARTNER.PARTNER_ID(+) and'
      '      SINT_STORITVE.DRZAVA_ID = DRZAVA.DRZAVA_ID(+) and'
      '      SINT_STORITVE.POGODBA_ID = POGODBA.POGODBA_ID(+) and'
      
        '      decode(SIGN(999000-SINT_STORITVE.POGODBA_ID),1,999000,SINT' +
        '_STORITVE.POGODBA_ID) = VRSTA_CENIKA.CENIK_ID(+) and'
      '      nvl(VRSTA_CENIKA.REC_ZDR,1) = 1 and'
      '      SINT_STORITVE.DATUM >= :DATUMOD and'
      '      SINT_STORITVE.DATUM <= :DATUMDO'
      'GROUP BY'
      '       KATEGORIJA.NAZIV, KATEGORIJA.KATEGORIJA_ID,'
      '       SINT_STORITVE.OBRAT_ID, STR_MESTO.NAZIV,'
      
        '       decode(nvl(STORITEV_KRITERIJ.STR_MESTO_ID,0),0,SINT_STORI' +
        'TVE.STR_MESTO_ID,STORITEV_KRITERIJ.STR_MESTO_ID),'
      '       STORITEV_KRITERIJ.KONTO_ID,'
      '       SINT_STORITVE.DATUM,'
      '       TIP_GOST.NAZIV, TIP_PROGRAM.NAZIV, TIP_PRODKANAL.NAZIV,'
      '       PARTNER_ID, PARTNER.NAZIV, SINT_STORITVE.DOMACI_TUJ,'
      '       DRZAVA.OZNAKA, DRZAVA.NAZIV, REGIJA.NAZIV,'
      
        '       decode(SIGN(999000-SINT_STORITVE.POGODBA_ID),1,TO_CHAR(SI' +
        'NT_STORITVE.POGODBA_ID)||'#39'-'#39'||POGODBA.KON_OSEBA,VRSTA_CENIKA.NAZ' +
        'IV),'
      '       VRSTA_CENIKA.NAZIV,'
      '       STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV,'
      '       SINT_STORITVE.VRSTA_STORITVE, VRSTA_STORITVE.NAZIV,'
      
        '       SINT_STORITVE.STORITEV_ID, STORITEV.NAZIV, STORITEV_KRITE' +
        'RIJ.PROMET_DA_NE,'
      '       SINT_STORITVE.DAVEK_PROC'
      'union all'
      'SELECT KATEGORIJA.NAZIV AS KATEGORIJA, KATEGORIJA.KATEGORIJA_ID,'
      '       PLACANE_STOR.OBRAT_ID, STR_MESTO.NAZIV as STRMESTO,'
      
        '       decode(nvl(STORITEV_KRITERIJ.STR_MESTO_ID,0),0,PLACANE_ST' +
        'OR.STR_MESTO_ID,STORITEV_KRITERIJ.STR_MESTO_ID) as STR_MESTO_ID,'
      '       STORITEV_KRITERIJ.KONTO_ID AS KONTO,'
      '       PLACANE_STOR.DATUM,'
      
        '       RPAD(SUBSTR(TO_CHAR(PLACANE_STOR.DATUM,'#39'D'#39'),1,1),1) as DA' +
        'N,'
      
        '       RPAD(SUBSTR(TO_CHAR(PLACANE_STOR.DATUM,'#39'Day'#39'),1,12),12) a' +
        's DAN_V_TEDNU,'
      
        '       RPAD(SUBSTR(TO_CHAR(PLACANE_STOR.DATUM,'#39'MM'#39')||'#39'-'#39'||TO_CHA' +
        'R(PLACANE_STOR.DATUM,'#39'MON'#39'),1,6),6) AS MESEC,'
      
        '       RPAD(SUBSTR(TO_CHAR(PLACANE_STOR.DATUM,'#39'YYYY'#39'),1,4),4) as' +
        ' LETO,'
      
        '       TIP_GOST.NAZIV AS TIP_GOST, TIP_PROGRAM.NAZIV AS TIP_PROG' +
        'RAM, TIP_PRODKANAL.NAZIV AS PROD_KANAL,'
      '       PARTNER.PARTNER_ID, PARTNER.NAZIV AS SKUPINA,'
      
        '       decode(PLACANE_STOR.DRZAVA_ID,1,'#39'Doma?i'#39','#39'Tuji'#39') as GOSTI' +
        ','
      
        '       DRZAVA.OZNAKA AS DRZ, DRZAVA.NAZIV AS DRZAVA, REGIJA.NAZI' +
        'V AS REGIJA,'
      
        '       decode(SIGN(999000-PLACANE_STOR.POGODBA_ID),1,TO_CHAR(PLA' +
        'CANE_STOR.POGODBA_ID)||'#39'-'#39'||POGODBA.KON_OSEBA,VRSTA_CENIKA.NAZIV' +
        ') as POGODBA_ID,'
      '       VRSTA_CENIKA.NAZIV as CENIK,'
      
        '       STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV AS ' +
        'KRITERIJ,'
      
        '       PLACANE_STOR.VRSTA_STORITVE AS VRSTA_STORITVE, VRSTA_STOR' +
        'ITVE.NAZIV AS VRSTA_STOR,'
      
        '       PLACANE_STOR.STORITEV_ID, STORITEV.NAZIV AS STORITEV, STO' +
        'RITEV_KRITERIJ.PROMET_DA_NE,'
      '       PLACANE_STOR.DAVEK,'
      '       0.0 AS St_Nocitev,'
      '       1.0 as CENA,'
      '       0.0 as Kolicina,'
      '       0.0 as Storitve,'
      '       sum(PLACANE_STOR.POPUST) as Popust,'
      '       0.0 as Promet,'
      '       0.0 AS Osnova,'
      '       0.0 as davek'
      
        'FROM PLACANE_STOR, KATEGORIJA, STORITEV, VRSTA_STORITVE, STORITE' +
        'V_KRITERIJ, STR_MESTO, TIP_GOST, TIP_PROGRAM, TIP_PRODKANAL,'
      '     PARTNER, DRZAVA, VRSTA_CENIKA, POGODBA,'
      '     REGIJA, OSEBJE'
      'WHERE PLACANE_STOR.OBRAT_ID=STR_MESTO.STR_MESTO_ID and'
      
        '      PLACANE_STOR.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+) a' +
        'nd'
      
        '      PLACANE_STOR.VRSTA_STORITVE = VRSTA_STORITVE.VRSTA_STORITV' +
        'E(+) and'
      '      PLACANE_STOR.STORITEV_ID = STORITEV.STORITEV_ID(+) and'
      '      NVL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1 and'
      
        '      (NVL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITERIJ.' +
        'OBRAT_ID=PLACANE_STOR.OBRAT_ID) and'
      
        '      STORITEV.KRITERIJ_ID_1 = STORITEV_KRITERIJ.KRITERIJ_ID(+) ' +
        'and'
      '      PLACANE_STOR.KATEGORIJA = KATEGORIJA.KATEGORIJA_ID(+) and'
      '      PLACANE_STOR.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+) and'
      
        '      PLACANE_STOR.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID(+' +
        ') and'
      '      PLACANE_STOR.TIP_PK_ID = TIP_PRODKANAL.TIP_PK_ID(+) and'
      '      PLACANE_STOR.SKUPINA_ID = PARTNER.PARTNER_ID(+) and'
      '      PLACANE_STOR.DRZAVA_ID = DRZAVA.DRZAVA_ID(+) and'
      '      PLACANE_STOR.POGODBA_ID = POGODBA.POGODBA_ID(+) and'
      
        '      decode(SIGN(999000-PLACANE_STOR.POGODBA_ID),1,999000,PLACA' +
        'NE_STOR.POGODBA_ID) = VRSTA_CENIKA.CENIK_ID(+) and'
      '      DRZAVA.REGIJA_ID = REGIJA.REGIJA_ID(+) and'
      '      PLACANE_STOR.NOSILEC_ID = OSEBJE.OSEBA_ID(+) and'
      '      nvl(VRSTA_CENIKA.REC_ZDR,1) = 1 and'
      '      PLACANE_STOR.DATUM >= :DATUMOD and'
      '      PLACANE_STOR.DATUM <= :DATUMDO'
      'GROUP BY'
      '       KATEGORIJA.NAZIV, KATEGORIJA.KATEGORIJA_ID,'
      '       PLACANE_STOR.OBRAT_ID, STR_MESTO.NAZIV,'
      
        '       decode(nvl(STORITEV_KRITERIJ.STR_MESTO_ID,0),0,PLACANE_ST' +
        'OR.STR_MESTO_ID,STORITEV_KRITERIJ.STR_MESTO_ID),'
      '       STORITEV_KRITERIJ.KONTO_ID,'
      '       PLACANE_STOR.DATUM,'
      '       RPAD(SUBSTR(TO_CHAR(PLACANE_STOR.DATUM,'#39'D'#39'),1,1),1),'
      '       RPAD(SUBSTR(TO_CHAR(PLACANE_STOR.DATUM,'#39'Day'#39'),1,12),12),'
      
        '       RPAD(SUBSTR(TO_CHAR(PLACANE_STOR.DATUM,'#39'MM'#39')||'#39'-'#39'||TO_CHA' +
        'R(PLACANE_STOR.DATUM,'#39'MON'#39'),1,6),6),'
      '       RPAD(SUBSTR(TO_CHAR(PLACANE_STOR.DATUM,'#39'YYYY'#39'),1,4),4),'
      '       TIP_GOST.NAZIV, TIP_PROGRAM.NAZIV, TIP_PRODKANAL.NAZIV,'
      '       PARTNER.PARTNER_ID, PARTNER.NAZIV,'
      
        '       PLACANE_STOR.DRZAVA_ID, DRZAVA.OZNAKA, DRZAVA.NAZIV, REGI' +
        'JA.NAZIV,'
      
        '       decode(SIGN(999000-PLACANE_STOR.POGODBA_ID),1,TO_CHAR(PLA' +
        'CANE_STOR.POGODBA_ID)||'#39'-'#39'||POGODBA.KON_OSEBA,VRSTA_CENIKA.NAZIV' +
        '),'
      '       VRSTA_CENIKA.NAZIV,'
      '       STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV,'
      '       PLACANE_STOR.VRSTA_STORITVE, VRSTA_STORITVE.NAZIV,'
      
        '       PLACANE_STOR.STORITEV_ID, STORITEV.NAZIV, STORITEV_KRITER' +
        'IJ.PROMET_DA_NE,'
      '       PLACANE_STOR.DAVEK, PLACANE_STOR.GOT_NEGOT, OSEBJE.NAZIV'
      ') A, STR_MESTO SM_I'
      'where A.STR_MESTO_ID = SM_I.STR_MESTO_ID(+)'
      'group by'
      
        '       KATEGORIJA, KATEGORIJA_ID, OBRAT_ID, STRMESTO, A.STR_MEST' +
        'O_ID, SM_I.NAZIV, KONTO,'
      '       DATUM, DAN, DAN_V_TEDNU, MESEC, LETO,'
      '       TIP_GOST, TIP_PROGRAM, PROD_KANAL,'
      '       PARTNER_ID, SKUPINA, GOSTI,'
      '       DRZ, DRZAVA, REGIJA,'
      '       POGODBA_ID, CENIK,'
      
        '       KRITERIJ_ID,KRITERIJ, VRSTA_STORITVE, VRSTA_STOR,  STORIT' +
        'EV_ID, STORITEV,'
      '       PROMET_DA_NE, DAVEK_PROC'
      'having sum(St_Nocitev) <> 0'
      '    OR sum(KOLICINA) <> 0'
      '    OR sum(ZNESEK) <> 0'
      '    OR sum(POPUST) <> 0')
    Left = 727
    Top = 213
    ParamData = <
      item
        Name = 'DATUMOD'
        DataType = ftDate
        ParamType = ptInput
        Value = 37987d
      end
      item
        Name = 'DATUMDO'
        DataType = ftDate
        ParamType = ptInput
        Value = 38009d
      end>
  end
  object dss: TDataSource
    DataSet = sqlSestavljen
    Left = 668
    Top = 16
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = grd
    PopupMenus = <>
    Left = 902
    Top = 230
  end
  object sqlSestavljen: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'SELECT KATEGORIJA.NAZIV AS KATEGORIJA, KATEGORIJA.KATEGORIJA_ID,' +
        ' SINT_STORITVE.OBRAT_ID, STR_MESTO.NAZIV as STRMESTO, SINT_STORI' +
        'TVE.DATUM,'
      
        #9'   STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV AS KRI' +
        'TERIJ,SINT_STORITVE.VRSTA_STORITVE AS VRSTA_STORITVE, VRSTA_STOR' +
        'ITVE.NAZIV AS VRSTA_STOR,'
      
        #9'   TIP_GOST.NAZIV AS TIP_GOST, TIP_PROGRAM.NAZIV AS TIP_PROGRAM' +
        ', PARTNER_ID, PARTNER.NAZIV AS SKUPINA, DRZAVA.OZNAKA AS DRZ, DR' +
        'ZAVA.NAZIV AS DRZAVA,'
      
        '       decode(STORITEV_KRITERIJ.STR_MESTO_ID,null,STR_MESTO.KNJI' +
        'G_SIFRA,TO_CHAR(STORITEV_KRITERIJ.STR_MESTO_ID)) as STR_MESTO_ID' +
        ','
      
        #9'   SINT_STORITVE.POGODBA_ID, SINT_STORITVE.STORITEV_ID, STORITE' +
        'V.NAZIV AS STORITEV, STORITEV_KRITERIJ.PROMET_DA_NE,'
      
        #9'   sum(decode(STORITEV.VRSTA_STORITVE,1,SINT_STORITVE.KOLICINA,' +
        '0)) AS St_Nocitev,'
      '       SINT_STORITVE.DAVEK_PROC,'
      #9'   sum(SINT_STORITVE.KOLICINA) as Kolicina,'
      '       sum(SINT_STORITVE.ZNESEK) as Znesek,'
      
        #9'   round(sum(SINT_STORITVE.ZNESEK) / ((100 + SINT_STORITVE.DAVE' +
        'K_PROC)/100),2) AS Osnova,'
      
        #9'   (sum(SINT_STORITVE.ZNESEK) - round(sum(SINT_STORITVE.ZNESEK)' +
        ' / ((100 + SINT_STORITVE.DAVEK_PROC)/100),2)) as Davek'
      
        'FROM SINT_STORITVE, KATEGORIJA, STORITEV, VRSTA_STORITVE, STORIT' +
        'EV_KRITERIJ, STR_MESTO, TIP_GOST, TIP_PROGRAM, PARTNER, DRZAVA'
      'WHERE SINT_STORITVE.OBRAT_ID=STR_MESTO.STR_MESTO_ID and'
      
        '      SINT_STORITVE.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+) ' +
        'and'
      
        #9'  SINT_STORITVE.VRSTA_STORITVE = VRSTA_STORITVE.VRSTA_STORITVE(' +
        '+) and'
      '      SINT_STORITVE.STORITEV_ID = STORITEV.STORITEV_ID(+) and'
      '      NVL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1 and'
      
        '      (NVL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITERIJ.' +
        'OBRAT_ID=SINT_STORITVE.OBRAT_ID) and'
      
        '      STORITEV.KRITERIJ_ID_1 = STORITEV_KRITERIJ.KRITERIJ_ID(+) ' +
        'and'
      #9'  SINT_STORITVE.KATEGORIJA_ID = KATEGORIJA.KATEGORIJA_ID(+) and'
      #9'  SINT_STORITVE.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+) and'
      
        #9'  SINT_STORITVE.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID(+) ' +
        'and'
      #9'  SINT_STORITVE.SKUPINA_ID = PARTNER.PARTNER_ID(+) and'
      #9'  SINT_STORITVE.DRZAVA_ID = DRZAVA.DRZAVA_ID(+) and'
      '      SINT_STORITVE.DATUM >= :DATUMOD and'
      '      SINT_STORITVE.DATUM <= :DATUMDO'
      'GROUP BY'
      
        '      SINT_STORITVE.OBRAT_ID,STR_MESTO.NAZIV,KATEGORIJA.NAZIV,KA' +
        'TEGORIJA.KATEGORIJA_ID,STR_MESTO.KNJIG_SIFRA,'
      
        '      STORITEV_KRITERIJ.STR_MESTO_ID,STORITEV_KRITERIJ.KRITERIJ_' +
        'ID,SINT_STORITVE.POGODBA_ID,SINT_STORITVE.STORITEV_ID,'
      
        #9'  STORITEV_KRITERIJ.NAZIV,VRSTA_STORITVE.NAZIV,STORITEV_KRITERI' +
        'J.PROMET_DA_NE,SINT_STORITVE.DATUM,'
      
        #9'  SINT_STORITVE.DAVEK_PROC,TIP_GOST.NAZIV,TIP_PROGRAM.NAZIV,PAR' +
        'TNER.PARTNER_ID,'
      
        #9'  PARTNER.NAZIV,DRZAVA.OZNAKA,DRZAVA.NAZIV,STORITEV.NAZIV,SINT_' +
        'STORITVE.VRSTA_STORITVE')
    Left = 587
    Top = 15
    ParamData = <
      item
        Name = 'DATUMOD'
        DataType = ftDate
      end
      item
        Name = 'DATUMDO'
        DataType = ftDate
      end>
  end
  object cp: TdxComponentPrinter
    CurrentLink = pl
    PreviewOptions.EnableOptions = [peoCanChangeMargins, peoPageSetup, peoPreferences, peoPrint, peoReportDesign]
    PreviewOptions.VisibleOptions = [pvoPageSetup, pvoPreferences, pvoPrint, pvoReportDesign, pvoPageMargins]
    PreviewOptions.Caption = 'Pregled sestavljenega izpisa'
    PreviewOptions.WindowState = wsMaximized
    Version = 0
    Left = 900
    Top = 134
    PixelsPerInch = 96
    object pl: TdxGridReportLink
      Active = True
      Component = grd
      PrinterPage.DMPaper = 9
      PrinterPage.Footer = 6350
      PrinterPage.GrayShading = True
      PrinterPage.Header = 6350
      PrinterPage.Margins.Bottom = 12700
      PrinterPage.Margins.Left = 12700
      PrinterPage.Margins.Right = 12700
      PrinterPage.Margins.Top = 12700
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageSize.X = 210000
      PrinterPage.PageSize.Y = 297000
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 2
      ReportDocument.CreationDate = 46310.545490208340000000
      OptionsExpanding.ExpandCards = True
      OptionsExpanding.ExpandGroupRows = True
      OptionsExpanding.ExpandMasterRows = True
      OptionsFormatting.UseNativeStyles = True
      OptionsOnEveryPage.FilterBar = False
      OptionsView.Footers = False
      OptionsView.Caption = False
      OptionsView.FilterBar = False
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object ImageList1: TImageList
    Left = 562
    Top = 480
    Bitmap = {
      494C01010F001100040010001000FFFFFFFFFF10FFFFFFFFFFFFFFFF424D3600
      0000000000003600000028000000400000004000000001002000000000000040
      00000000000000000000000000000000000000000000FFFFFF0000000000FFFF
      FF00FFFFFF000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000E2EFF100000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000E2EFF100000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000E2EF
      F100E5E5E500CCCCCC00E5E5E500E2EFF1000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000E2EF
      F10000000000CCCCCC00E5E5E500E2EFF1000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF008080800066666600666666006666660000000000000000000000
      00000000000000000000000000000000000000000000E2EFF100E5E5E500B2B2
      B200CC9999009966660099666600B2B2B200CCCCCC00E5E5E500E2EFF1000000
      00000000000000000000000000000000000000000000E2EFF10000000000B2B2
      B200999999009999990099999900B2B2B200CCCCCC0000000000E2EFF1000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00808080009999990066666600666666006666660066666600000000000000
      000000000000000000000000000000000000E5E5E500CC99990099666600CC99
      9900CC999900FFFFFF00996666009999990099999900B2B2B200E5E5E5000000
      0000000000000000000000000000000000000000000099999900999999009999
      990099999900FFFFFF00999999009999990099999900B2B2B200000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00999999009999990099999900666666006666660066666600666666000000
      00000000000000000000000000000000000099666600CC999900FFCC9900FFCC
      9900FFCCCC00FFFFFF0099666600336699003366990033669900E2EFF1000000
      0000000000000000000000000000000000009999990099999900C0C0C000C0C0
      C000CCCCCC00FFFFFF0099999900999999009999990099999900E2EFF1000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFFFFF0000000000FFFFFF000000
      0000CCCCCC009999990099999900999999006666660066666600666666006666
      66000000000000000000000000000000000099666600FFCC9900FFCC9900FFCC
      9900FFCCCC00FFFFFF009966660066CCCC0066CCCC000099CC00FFFFFF00FFCC
      CC000000000000000000000000000000000099999900C0C0C000C0C0C000C0C0
      C000CCCCCC00FFFFFF0099999900C0C0C000C0C0C00099999900FFFFFF00CCCC
      CC00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000CCCCCC00CCCCCC0099999900999999009999990066666600666666009999
      99006666660000000000000000000000000099666600FFCC9900FFCC9900FFCC
      9900FFCCCC00FFFFFF009966660066CCCC0066CCFF003399CC00FFCCCC00CC66
      00000000000000000000000000000000000099999900C0C0C000C0C0C000C0C0
      C000CCCCCC00FFFFFF0099999900C0C0C000CCCCCC0099999900CCCCCC009999
      9900000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000CCCCCC00CCCCCC00999999009999990066666600999999009999
      99009999990066666600000000000000000099666600FFCC9900CC999900CC99
      6600FFCCCC00FFFFFF009966660099CCCC0099CCFF00B2B2B200FF660000CC66
      00000000000000000000000000000000000099999900C0C0C000999999009999
      9900CCCCCC00FFFFFF0099999900CCCCCC00CCCCCC00B2B2B200999999009999
      9900000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000CCCCCC006666660099999900CCCCCC00CCCCCC009999
      99009999990099999900666666000000000099666600FFCC990099666600FFFF
      FF00FFCCCC00FFFFFF009966660099CCCC00C0C0C000CC660000CC660000CC66
      0000CC660000CC660000CC6600000000000099999900C0C0C00066666600FFFF
      FF00CCCCCC00FFFFFF0099999900CCCCCC00C0C0C00099999900999999009999
      9900999999009999990099999900000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000099999900CCCCCC00FFFFFF00C0C0C000CCCC
      CC009999990099999900999999006666660099666600FFCC9900CC9999009966
      6600FFCCCC00FFFFFF009966660000000000CC660000CC660000CC660000CC66
      0000CC660000CC660000CC6600000000000099999900C0C0C000999999006666
      6600CCCCCC00FFFFFF0099999900E5E5E5009999990099999900999999009999
      9900999999009999990099999900000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000099999900CCCCCC00FFFFFF00C0C0
      C000CCCCCC0099999900666666006666660099666600FFCC9900FFCC9900FFCC
      9900FFCCCC00FFFFFF009966660000000000CC999900CC660000CC660000CC66
      0000CC660000CC660000CC6600000000000099999900C0C0C000C0C0C000C0C0
      C000CCCCCC00FFFFFF0099999900E5E5E5009999990099999900999999009999
      9900999999009999990099999900000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000099999900CCCCCC00FFFF
      FF00CCCCCC0066666600999999006666660099666600FFCC9900FFCC9900FFCC
      9900FFCCCC00FFFFFF0099666600CCCCCC00E2EFF100CC999900FF660000CC66
      00000000000000000000000000000000000099999900C0C0C000C0C0C000C0C0
      C000CCCCCC00FFFFFF0099999900CCCCCC00E2EFF10099999900999999009999
      9900000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000099999900CCCC
      CC009999990099999900999999009999990099666600FFCC9900FFCC9900FFCC
      9900FFCCCC00FFFFFF009966660099CCCC000000000099CCCC00FFCC9900CC66
      00000000000000000000000000000000000099999900C0C0C000C0C0C000C0C0
      C000CCCCCC00FFFFFF0099999900CCCCCC00E5E5E500CCCCCC00C0C0C0009999
      9900000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000009999
      9900CCCCCC00CCCCCC00999999009999990099666600CC999900FFCC9900FFCC
      9900FFCCCC00FFFFFF0099666600CCCCCC00000000003399CC0000000000FFCC
      9900000000000000000000000000000000009999990099999900C0C0C000C0C0
      C000CCCCCC00FFFFFF0099999900CCCCCC00E5E5E5009999990000000000C0C0
      C000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000066666600CCCCCC00CCCCCC009999990000000000C0C0C000CC996600CC99
      9900CCCC9900FFFFFF00996666000099CC000099CC000099CC00000000000000
      00000000000000000000000000000000000000000000C0C0C000999999009999
      9900C0C0C000FFFFFF0099999900999999009999990099999900000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000066666600CCCCCC00CCCCCC00000000000000000000000000CCCC
      CC00CC9999009966660099666600000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000CCCC
      CC00999999009999990099999900000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFFFF0000000000FFFF
      FF00FFFFFF000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFFFF0000000000FFFF
      FF00FFFFFF000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFFFF0000000000FFFF
      FF00FFFFFF000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000214A3900214A3900214A
      3900184231001842310018423100103129001031290010312900082118000821
      180008211800081818000818180000000000FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00000000000000000000000000000000000000
      000000000000000000000000000000000000FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00000000000000000000000000000000000000
      000000000000000000000000000000000000FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00000000000000000000000000000000000000
      000000000000000000000000000000000000000000005AAD6300527363005273
      630052736300527363004A6B5A004A6B5A004A6B5A00425A5A00425A5A00425A
      5A00425A5A00425A5A000818180000000000FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF008080800000009900000099000000990000000000000000000000
      000000000000000000000000000000000000FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF008080800066666600666666006666660000000000000000000000
      000000000000000000000000000000000000FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF008080800000009900000099000000990000000000000000000000
      0000000000000000000000000000000000000000000063B57300EFF7EF00EFF7
      EF00E7EFE700E7EFE700DEEFDE00DEEFDE00DEEFDE00DEE7DE00D6E7D600D6E7
      D600D6E7D600425A5A000821180000000000FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00808080000000CC0000009900000099000000990000009900000000000000
      000000000000000000000000000000000000FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00808080009999990066666600666666006666660066666600000000000000
      000000000000000000000000000000000000FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00808080000000CC0000009900000099000000990000009900000000000000
      0000000000000000000000000000000000000000000073BD8400EFF7EF00EFF7
      EF00EFF7EF00E7EFE700E7EFE700DEEFDE00DEEFDE00DEEFDE00DEE7DE00D6E7
      D600D6E7D600425A5A000821180000000000FFFFFF00FFFFFF00FFFFFF00FFFF
      FF000000CC000000CC000000CC00000099000000990000009900000099000000
      000000000000000000000000000000000000FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00999999009999990099999900666666006666660066666600666666000000
      000000000000000000000000000000000000FFFFFF00FFFFFF00FFFFFF00FFFF
      FF000000CC000000CC000000CC00000099000000990000009900000099000000
      000000000000000000000000000000000000000000007BC68400EFF7EF002142
      290021422900214229002142290021422900085A100031843100186B39002963
      420021392100425A5A000821180000000000FFFFFF0000000000FFFFFF000000
      00000000FF000000CC000000CC000000CC000000990000009900000099000099
      990000000000000000000000000000000000FFFFFF0000000000FFFFFF000000
      0000CCCCCC009999990099999900999999006666660066666600666666006666
      660000000000000000000000000000000000FFFFFF0000000000FFFFFF000000
      00000000FF000000CC000000CC000000CC000000990000009900000099000099
      990000000000000000000000000000000000000000008CC69400F7FFF7004A94
      4A0073BD7B006BB573005AAD6300006B00009CD6A5003994420029844200006B
      0000DEE7DE00425A5A0010312900000000000000000000000000000000000000
      00000000FF000000FF000000CC000000CC000000CC00000099000099990000CC
      CC00009999000000000000000000000000000000000000000000000000000000
      0000CCCCCC00CCCCCC0099999900999999009999990066666600666666009999
      9900666666000000000000000000000000000000000000000000000000000000
      00000000FF000000FF000000CC000000CC000000CC00000099000099990000CC
      CC00009999000000000000000000000000000000000094C69C00F7FFF700F7FF
      F7004A944A0063B56B00006B00009CD6A50052A55A004A9C5200006B0000217B
      3900DEEFDE004A6B5A0010312900000000000000000000000000000000000000
      0000000000000000FF000000FF000000CC000000CC000099990000CCCC0000CC
      CC0000CCCC000099990000000000000000000000000000000000000000000000
      000000000000CCCCCC00CCCCCC00999999009999990066666600999999009999
      9900999999006666660000000000000000000000000000000000000000000000
      0000000000000000FF000000FF000000CC000000CC000099990000CCCC0000CC
      CC0000CCCC00009999000000000000000000000000009CD6A500F7FFF700F7FF
      F700F7FFF70018731800ADD6B5005AAD630052A55A0039734A00E7EFE700DEEF
      DE00DEEFDE004A6B5A0010312900000000000000000000000000000000000000
      000000000000000000000000FF000000800000CCCC0000FFFF0000FFFF0000CC
      CC0000CCCC0000CCCC0000999900000000000000000000000000000000000000
      00000000000000000000CCCCCC006666660099999900CCCCCC00CCCCCC009999
      9900999999009999990066666600000000000000000000000000000000000000
      000000000000000000000000FF000000800000CCCC0000FFFF0000FFFF0000CC
      CC0000CCCC0000CCCC00009999000000000000000000ADD6B500FFFFFF00F7FF
      F70094C69C00BDDEC6006BB5730063AD6B0052845A0052845A00CEDECE00E7EF
      E700DEEFDE004A6B5A0018423100000000000000000000000000000000000000
      000000000000000000000000000000CCCC0000FFFF00FFFFFF00C0C0C00000FF
      FF0000CCCC0000CCCC0000CCCC00009999000000000000000000000000000000
      000000000000000000000000000099999900CCCCCC00FFFFFF00C0C0C000CCCC
      CC00999999009999990099999900666666000000000000000000000000000000
      000000000000000000000000000000CCCC0000FFFF00FFFFFF00C0C0C00000FF
      FF0000CCCC0000CCCC0000CCCC000099990000000000BDDEC600FFFFFF0094C6
      9C00C6E7CE007BC6840073BD7B0052845A0073BD7B006BB5730052845A00CEDE
      CE00E7EFE7005273630018423100000000000000000000000000000000000000
      00000000000000000000000000000000000000CCCC0000FFFF00FFFFFF00C0C0
      C00000FFFF0000CCCC0000999900993300000000000000000000000000000000
      00000000000000000000000000000000000099999900CCCCCC00FFFFFF00C0C0
      C000CCCCCC009999990066666600666666000000000000000000000000000000
      00000000000000000000000000000000000000CCCC0000FFFF00FFFFFF00C0C0
      C00000FFFF0000CCCC00009999009933000000000000BDDEC600FFFFFF00C6E7
      CE008CC694008CC69400639C6300F7FFF700639C630073BD7B006BB573005284
      5A00E7EFE7005273630018423100000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000CCCC0000FFFF00FFFF
      FF0000FFFF0000999900CC660000993300000000000000000000000000000000
      0000000000000000000000000000000000000000000099999900CCCCCC00FFFF
      FF00CCCCCC006666660099999900666666000000000000000000000000000000
      0000000000000000000000000000000000000000000000CCCC0000FFFF00FFFF
      FF0000FFFF0000999900CC6600009933000000000000C6E7CE00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00F7FFF700F7FFF700F7FFF700EFF7EF00EFF7EF00EFF7
      EF00EFF7EF0052736300214A3900000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000CCCC0000FF
      FF0000CCCC00CC660000CC660000CC6600000000000000000000000000000000
      000000000000000000000000000000000000000000000000000099999900CCCC
      CC00999999009999990099999900999999000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000CCCC0000FF
      FF0000CCCC00CC660000CC660000CC66000000000000CEEFD600FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00F7FFF700F7FFF700F7FFF700EFF7EF00EFF7
      EF00EFF7EF0052736300214A3900000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000000000000000CC
      CC00FF990000FF990000CC660000CC6600000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000009999
      9900CCCCCC00CCCCCC0099999900999999000000000000000000000000000000
      00000000000000000000000000000000000000000000000000000000000000CC
      CC00FF990000FF990000CC660000CC66000000000000CEEFD600CEEFD600C6E7
      CE00BDDEC600BDDEC600ADD6B5009CD6A50094C69C008CC694007BC6840073BD
      840063B573005AAD6300214A3900000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000099330000FF990000FF990000CC6600000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000066666600CCCCCC00CCCCCC00999999000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000099330000FF990000FF990000CC6600000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000099330000FF990000FF9900000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000066666600CCCCCC00CCCCCC000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000099330000FF990000FF9900000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FCEA
      DFFFDDC5B7FFDEB8A2FFE5B390FFE5B390FFE6B08BFFE9AD85FFEBAA7FFFEEA5
      77FFF1A16FFFF39E68FFF49B63FF000000000000000000000000000000000000
      000000000000E7C6B500E7C6B500E7C6B500E7C6B500E7C6B500E7C6B500E7C6
      B500000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FCEE
      E4FFFCEDE4FFFBECE3FFFBEBE2FFFBEADFFFFBE9DDFFFAE7DAFFFAE4D8FFF9E2
      D4FFA88877FFF9DECDFFF39D67FF000000000000000000000000000000000000
      000042182100E7C6B500F7F7F700FFEFDE00F7DEC600F7DEC600FFFFFF00E7C6
      B50042182100000000000000000000000000000000000000FF00000099000000
      99000000990000000000000000000000000000000000000000000000FF000000
      99000000990000009900000000000000000000000000B2B2B200808080008080
      8000808080000000000000000000000000000000000000000000B2B2B2008080
      800080808000808080000000000000000000000000000000000000000000FCF1
      EAFFFCF1EAFFFCF0E9FFFDEFE8FFFCEEE6FFF2E2D8FFE8D5C9FFFCE9DEFFFBE7
      DBFFF9E4D7FFD5B9A9FFF1A06DFF000000000000000000000000000000005252
      520042182100E7C6B500F7F7F700FFD6A500FECC9A00FECC9A00FFFFFF00E7C6
      B50042182100525252000000000000000000000000000000FF000000CC000000
      CC000000CC00000099000000000000000000000000000000FF000000CC000000
      CC000000CC0000009900000000000000000000000000B2B2B200999999009999
      99009999990080808000000000000000000000000000B2B2B200999999009999
      990099999900808080000000000000000000000000000000000000000000FDF5
      EFFFFDF4EFFFFDF4EEFFFDF3EDFFFCF2EBFF66412EFFFCF0E7FF7E5D4BFF6641
      2EFFFBE8DCFF6C4835FFEFA373FF00000000000000006B6B6B004A4A4A004A4A
      4A004A4A4A00E7C6B500F7F7F700FFEFDE00F7DEC600F7DEC600F7F7F700E7C6
      B5004A4A4A004A4A4A00421821000000000000000000000000000000FF000000
      CC000000CC000000CC0000009900000000000000FF000000CC000000CC000000
      CC00000099000000000000000000000000000000000000000000B2B2B2009999
      990099999900999999008080800000000000B2B2B20099999900999999009999
      990080808000000000000000000000000000000000000000000000000000FDF8
      F3FFFEF7F3FFFEF7F3FFFDF7F2FFFDF6F1FF694431FFFDF3EDFFFCF1EAFF6641
      2EFFFCEBE2FFFBE9DDFFEDA77BFF000000007B7B7B004A4A4A005A5252005252
      52004A4A4A009C9C9C00ADADAD00ADB5B500B5B5B500B5B5B500A5A5A5009494
      9C004A4A4A0052525A004A5252004A4A4A000000000000000000000000000000
      FF000000CC000000CC000000CC00000099000000CC000000CC000000CC000000
      990000000000000000000000000000000000000000000000000000000000B2B2
      B200999999009999990099999900808080009999990099999900999999008080
      800000000000000000000000000000000000000000000000000000000000FEFA
      F7FFFEFAF7FFFEF9F7FFFEF9F7FFFEF9F6FFEAE0DAFF714E3CFF7E5E4DFF6641
      2EFFFCEFE7FFFCECE3FFE9AB83FF0000000052525200847B8400949C9C008C9C
      9C008C9C9400949C9C00949494008C8C8C007B847B0084948C008C949400949C
      9C008C849C00B5B5B5008CFF7B00421821000000000000000000000000000000
      00000000FF000000CC000000CC000000CC000000CC000000CC00000099000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000B2B2B2009999990099999900999999009999990099999900808080000000
      00000000000000000000000000000000000039744EFF68A277FF619F71FF589A
      6BFF4D9563FF42905CFF388B55FF318951FF917668FFFEF9F6FFFEF7F3FF6641
      2EFFFDF2ECFFFDEFE7FFE6AF8BFF00000000525252009C9C9C00BDBDBD00ADAD
      FD00948C8C00846B7300846B6B0084636B00845A6B007B636B008C6B6B008C63
      7300A57BA5008C4A5A00B5B5B500421821000000000000000000000000000000
      0000000000000000FF000000CC000000CC000000CC0000009900000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000B2B2B20099999900999999009999990080808000000000000000
      000000000000000000000000000000000000427C55FFEDF4EDFFE9F1E9FFE4EF
      E4FFE0ECE0FFDDEADCFFD9E9DAFF388C55FFE0D7D2FF66412EFF66412EFFDFD3
      CCFFFDF4EFFFFCF1EAFFE5B392FF0000000063636300ADADAD00D6DEDE008C6B
      73009C6B7300A57B7B00BD8C8C00C68C9400BD8C9400BD8C9400C68C8C00A573
      7B00A56B7B008C4A5A00BDD6BD00525252000000000000000000000000000000
      00000000FF000000CC000000CC000000CC000000CC000000CC00000099000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000B2B2B2009999990099999900999999009999990099999900808080000000
      0000000000000000000000000000000000004B875FFFF3F8F3FF2B512FFF2B51
      2FFF217825FF47985CFF266139FF42905CFFFFFDFDFFFEFCFBFFFEFBF9FFFEF9
      F5FFFEF6F2FFFDF4EEFFE2B79AFF000000008C8C8C00B5B5B500CECECE007B4A
      5200844A52004A4A4A0042182100421821004218210042182100421821004A4A
      4A00844A52008C4A5A00C6C6CE00525252000000000000000000000000000000
      FF000000CC000000CC000000CC00000099000000CC000000CC000000CC000000
      990000000000000000000000000000000000000000000000000000000000B2B2
      B200999999009999990099999900808080009999990099999900999999008080
      80000000000000000000000000000000000057926AFFF7FAF7FFF3F8F3FF2E83
      31FF47985CFF266139FF60A061FF4C9563FFFFFEFEFFFFFDFCFFFFFCFAFFFEFA
      F8FFFEF8F4FFFDF6F0FFE1BA9FFF000000008C8C8C00B5B5B500CECECE004218
      21004A4A4A00A5A5A500DEDEDE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00A5A5
      A500393939004A212100CECECE006363630000000000000000000000FF000000
      CC000000CC000000CC0000009900000000000000FF000000CC000000CC000000
      CC00000099000000000000000000000000000000000000000000B2B2B2009999
      990099999900999999008080800000000000B2B2B20099999900999999009999
      990080808000000000000000000000000000629E75FFFBFCFBFF429446FF6AB1
      73FF427F4BFF308B33FFE6F0E6FF589A6BFFFFFEFEFFFFFDFDFFFFFCFBFFFEFB
      F9FFDBC2AFFFDEBBA5FFDFBCA3FF0000000000000000A5A5A500ADB5B5009C94
      940084737300E7C6B500FFFFFF00FFFFFF00F7F7F700F7F7F700F7F7F700B584
      84007B636B009C8C8C00ADB5B50000000000000000000000FF000000CC000000
      CC000000CC00000099000000000000000000000000000000FF000000CC000000
      CC000000CC0000009900000000000000000000000000B2B2B200999999009999
      99009999990080808000000000000000000000000000B2B2B200999999009999
      9900999999008080800000000000000000006EA980FFFEFEFEFF67AA6BFF5997
      5BFFF3F8F3FF568159FF568159FF619E72FFFFFEFEFFFFFDFDFFFFFDFCFFBFAD
      9DFFEACEBBFFE4C4AEFF604830FF000000000000000000000000000000000000
      000000000000E7C6B500FFFFFF00FFFFFF00F7F7F700C6A59400C6A59400C6A5
      940000000000000000000000000000000000000000000000FF000000FF000000
      FF000000FF0000000000000000000000000000000000000000000000FF000000
      FF000000FF000000FF00000000000000000000000000B2B2B200B2B2B200B2B2
      B200B2B2B2000000000000000000000000000000000000000000B2B2B200B2B2
      B200B2B2B200B2B2B200000000000000000079B48AFFFFFFFFFFFEFFFEFFFBFD
      FBFFF8FBF8FFF4F9F4FFEFF6EFFF68A278FFFFFEFEFFFFFEFDFFFFFDFCFFC2B0
      A0FFFBE8DCFF654E36FFF0EDEBFF000000000000000000000000000000000000
      000000000000E7C6B500F7FFFF00FFFFFF00F7F7F700C6A59400FFFFFF00C6A5
      9400000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000007DB98FFF75B086FF6BA67DFF609B
      73FF548F68FF4A855DFF417B55FF39734EFFFFFEFEFFFFFEFEFFFFFDFDFFC6B4
      A4FF836E59FFF0EDEBFF00000000000000000000000000000000000000000000
      000000000000E7C6B500F7F7F700F7F7F700F7F7F700C6A59400C6A594000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000D1BF
      B1FFD1BFB1FFCFBDAFFFCFBCAEFFCDBBACFFCCB9ABFFCAB7A9FFC9B6A7FFC9B6
      A6FFF0EEECFF0000000000000000000000000000000000000000000000000000
      000000000000E7C6B500E7C6B500E7C6B500E7C6B500C6A59400000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000CE63
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000CE63
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000CC00000066000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000B2B2B2008080800000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000CE63
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000CE63
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000000000000000CC
      0000009900000099000000660000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000B2B2
      B200999999009999990080808000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000CE63
      00000000000000000000CE630000CE630000CE630000CE630000CE6300000000
      000000000000000000000000000000000000000000000000000000000000CE63
      00000000000000000000CE630000CE630000CE630000CE630000CE6300000000
      000000000000000000000000000000000000000000000000000000CC00000099
      0000009900000099000000990000006600000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000B2B2B2009999
      9900999999009999990099999900808080000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000CE63
      0000CE630000CE630000CE630000FFFFFF00FFFFFF00FFDEB500CE6300000000
      000000000000000000000000000000000000000000000000000000000000CE63
      0000CE630000CE630000CE630000FFFFFF00FFFFFF00FFDEB500CE6300000000
      0000000000000000000000000000000000000000000000CC0000009900000099
      0000009900000099000000990000009900000066000000000000000000000000
      00000000000000000000000000000000000000000000B2B2B200999999009999
      9900999999009999990099999900999999008080800000000000000000000000
      000000000000000000000000000000000000000000000000000000000000CE63
      00000000000000000000CE630000CE630000CE630000CE630000CE6300000000
      000000000000000000000000000000000000000000000000000000000000CE63
      00000000000000000000CE630000CE630000CE630000CE630000CE6300000000
      0000000000000000000000000000000000000000000000CC0000009900000099
      00000066000000CC000000990000009900000099000000660000000000000000
      00000000000000000000000000000000000000000000B2B2B200999999009999
      990080808000B2B2B20099999900999999009999990080808000000000000000
      000000000000000000000000000000000000000000000000000000000000CE63
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000CE63
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000CC0000009900000066
      0000000000000000000000CC0000009900000099000000990000006600000000
      00000000000000000000000000000000000000000000B2B2B200999999008080
      80000000000000000000B2B2B200999999009999990099999900808080000000
      000000000000000000000000000000000000000000000000000000000000CE63
      00000000000000000000CE630000CE630000CE630000CE630000CE6300000000
      000000000000000000000000000000000000000000000000000000000000CE63
      00000000000000000000CE630000CE630000CE630000CE630000CE6300000000
      0000000000000000000000000000000000000000000000CC0000006600000000
      000000000000000000000000000000CC00000099000000990000009900000066
      00000000000000000000000000000000000000000000B2B2B200808080000000
      0000000000000000000000000000B2B2B2009999990099999900999999008080
      800000000000000000000000000000000000000000000000000000000000CE63
      0000CE630000CE630000CE630000FFFFFF00FFFFFF00FFDEB500CE6300000000
      000000000000000000000000000000000000000000000000000000000000CE63
      0000CE630000CE630000CE630000FFFFFF00FFFFFF00FFDEB500CE6300000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000CC000000990000009900000099
      0000006600000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000B2B2B20099999900999999009999
      990080808000000000000000000000000000000000000000000000000000CE63
      00000000000000000000CE630000CE630000CE630000CE630000CE6300000000
      000000000000000000000000000000000000000000000000000000000000CE63
      00000000000000000000CE630000CE630000CE630000CE630000CE6300000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000CC0000009900000099
      0000009900000066000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000B2B2B200999999009999
      990099999900808080000000000000000000000000000000000000000000CE63
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000CE63
      0000000000000000000000000000000000000000000000000000000000000000
      0000218429000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000CC00000099
      0000009900000066000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000B2B2B2009999
      99009999990080808000000000000000000000000000CE630000CE630000CE63
      0000CE630000CE63000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000CE630000CE630000CE63
      0000CE630000CE63000000000000000000000000000000000000000000000000
      0000218429000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000000000000000CC
      0000009900000066000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000B2B2
      B2009999990080808000000000000000000000000000CE630000FFFFFF00FFFF
      FF00FFDEB500CE630000000000000000000000000000000000000021A5000021
      A5000021A5000021A5000021A5000000000000000000CE630000FFFFFF00FFFF
      FF00FFDEB500CE63000000000000000000000000000000000000218429002184
      2900218429002184290021842900000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000CC00000066000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000B2B2B20080808000000000000000000000000000CE630000CE630000CE63
      0000CE630000CE630000000000000000000000000000000000000029E7000029
      E7000029E7000029E7000029E7000000000000000000CE630000CE630000CE63
      0000CE630000CE63000000000000000000000000000000000000000000000000
      0000218429000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000218429000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000424D3E000000000000003E000000
      2800000040000000400000000100010000000000000200000000000000000000
      000000000000000000000000FFFFFF00A7FFFDFFFDFF000001FFE0FFE8FF0000
      007F801FA05F0000003F001F803F0000001F001F001F0000500F000F000F0000
      F007000F000F0000F803000F000F0000FC01000100010000FE00010100010000
      FF00010100010000FF80000F000F0000FFC0008F000F0000FFE000AF002F0000
      FFF0803F803F0000FFF8E1FFE1FF0000FFFFA7FFA7FFA7FF800101FF01FF01FF
      8001007F007F007F8001003F003F003F8001001F001F001F8001500F500F500F
      8001F007F007F0078001F803F803F8038001FC01FC01FC018001FE00FE00FE00
      8001FF00FF00FF008001FF80FF80FF808001FFC0FFC0FFC08001FFE0FFE0FFE0
      8001FFF0FFF0FFF0FFFFFFF8FFF8FFF8FFFFFFFFFFFFFFFFFFFFFFFFE001F80F
      FFFFFFFFE001F00787C387C3E001E00383838383E0018001C107C107E0010000
      E00FE00FE0010000F01FF01F00010000F83FF83F00010000F01FF01F00010000
      E00FE00F00010000C107C10700018001838383830001F80F87C387C30001F80F
      FFFFFFFF0003F81FFFFFFFFFE007F83FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      EFFFEFFFF3FFF3FFEFFFEFFFE1FFE1FFEC1FEC1FC0FFC0FFE01FE01F807F807F
      EC1FEC1F803F803FEFFFEFFF8C1F8C1FEC1FEC1F9E0F9E0FE01FE01FFF07FF07
      EC1FEC1FFF83FF83EFFFEFF7FFC3FFC383FF83F7FFE3FFE383C183C1FFF3FFF3
      83C183F7FFFFFFFFFFFFFFF7FFFFFFFF00000000000000000000000000000000
      000000000000}
  end
  object save: TRzSaveDialog
    Left = 820
    Top = 90
  end
  object sqlOsnovaPP_MS: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select KATEGORIJA, KATEGORIJA_ID, OBRAT_ID, STRMESTO, A.STR_MEST' +
        'O_ID, SM_I.NAZIV as STRMESTO_IZVOR, KONTO,'
      '       A.DATUM, A.DAN, A.DAN_V_TEDNU, A.MESEC, A.LETO,'
      '       TIP_PROSTOR_ID, TIP_PROSTORA,'
      '       TIP_GOST, TIP_PROGRAM, PROD_KANAL,'
      '       PARTNER_ID, SKUPINA, PLACNIK_ID, PLACNIK, GOSTI,'
      '       DRZ, DRZAVA, REGIJA,'
      '       POGODBA_ID, CENIK,'
      
        '       KRITERIJ_ID,KRITERIJ, VRSTA_STORITVE, VRSTA_STOR,  STORIT' +
        'EV_ID, STORITEV,'
      
        '       PROMET_DA_NE, DAVEK_PROC, ZAVEZANEC, VRSTA_PLACILA, TIP_P' +
        'LACILA,'
      '       OSEBJE, SKRBNIK, AGENT,'
      '       St_Nocitev,'
      '       St_Sob,'
      '       Cena,'
      '       Kolicina,'
      '       Storitve,'
      '       Popust,'
      '       Popust_N,'
      '       Promet,'
      '       Osnova,'
      '       Davek'
      'from ('
      
        'SELECT KATEGORIJA.NAZIV AS KATEGORIJA, KATEGORIJA.KATEGORIJA_ID,' +
        ' PLACANE_STOR.OBRAT_ID, STR_MESTO.NAZIV as STRMESTO,'
      '       PLACANE_STOR.DATUM,'
      
        '       SUBSTRING(CAST(DATEPART(DW,PLACANE_STOR.DATUM) AS VARCHAR' +
        '),1,1) as DAN,'
      
        '       SUBSTRING(CAST(DATEPART(DW,PLACANE_STOR.DATUM) AS VARCHAR' +
        '),1,12) as DAN_V_TEDNU,'
      
        '       RIGHT('#39'0'#39'+LTRIM(STR(DATEPART(MM,PLACANE_STOR.DATUM))),2) ' +
        'AS MESEC,'
      
        '       SUBSTRING(CAST(DATEPART(YYYY,PLACANE_STOR.DATUM) AS VARCH' +
        'AR),1,4) as LETO,'
      
        '       STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV AS ' +
        'KRITERIJ,'
      '       STORITEV_KRITERIJ.KONTO_ID AS KONTO,'
      
        '       PLACANE_STOR.VRSTA_STORITVE, VRSTA_STORITVE.NAZIV AS VRST' +
        'A_STOR,'
      
        '       PLACANE_STOR.TIP_PROSTOR_ID, TIP_PROSTOR.NAZIV TIP_PROSTO' +
        'RA,'
      
        '       TIP_GOST.NAZIV AS TIP_GOST, TIP_PROGRAM.NAZIV AS TIP_PROG' +
        'RAM, TIP_PRODKANAL.NAZIV AS PROD_KANAL,'
      '       PARTNER.PARTNER_ID, P1.PARTNER_ID AS PLACNIK_ID,'
      '       PARTNER.NAZIV AS SKUPINA, P1.NAZIV AS PLACNIK,'
      '       DRZAVA.OZNAKA AS DRZ, DRZAVA.NAZIV AS DRZAVA,'
      
        '       CASE ISNULL(STORITEV_KRITERIJ.STR_MESTO_ID,0) WHEN 0 THEN' +
        ' PLACANE_STOR.STR_MESTO_ID ELSE STORITEV_KRITERIJ.STR_MESTO_ID E' +
        'ND  as STR_MESTO_ID,'
      
        '       CASE WHEN 999000>PLACANE_STOR.POGODBA_ID THEN CONVERT(VAR' +
        'CHAR(40),PLACANE_STOR.POGODBA_ID) ELSE VRSTA_CENIKA.NAZIV END as' +
        ' POGODBA_ID,'
      '       VRSTA_CENIKA.NAZIV as CENIK,'
      
        '       PLACANE_STOR.STORITEV_ID, STORITEV.NAZIV AS STORITEV, STO' +
        'RITEV_KRITERIJ.PROMET_DA_NE,'
      '       REGIJA.NAZIV AS REGIJA,'
      '       OSEBJE.NAZIV AS OSEBJE,'
      '       SKRBNIK.NAZIV AS SKRBNIK,'
      '       AGENT.NAZIV AS AGENT,'
      
        '       case PLACANE_STOR.DRZAVA_ID when 1 then '#39'Doma'#269'i'#39' else '#39'Tu' +
        'ji'#39' end as GOSTI,'
      
        '       case PLACILO.ZAVEZANEC when 0 then '#39'DAV'#268'NI NEZAVEZANCI'#39' e' +
        'lse '#39'DAV'#268'NI ZAVEZANCI'#39' end AS ZAVEZANEC,'
      '       case PLACILO.VRSTA_PLACILA when 0 then '#39'Eksterno pla'#269'ilo'#39
      '                                  when 1 then '#39'Interno pla'#269'ilo'#39
      
        '                                  when 2 then '#39'Eviden'#269'ni voucher' +
        #39
      
        '                                  else '#39'??'#39' end as VRSTA_PLACILA' +
        ','
      '       PLACILO.TIP_PLACILO as TIP_PLACILA,'
      
        '       sum(CASE STORITEV.VRSTA_STORITVE WHEN 1 THEN PLACANE_STOR' +
        '.KOLICINA ELSE 0 END) AS St_Nocitev,'
      
        '       sum(CASE STORITEV.VRSTA_STORITVE WHEN 1 THEN PLACANE_STOR' +
        '.ST_SOB ELSE 0 END) AS St_Sob,'
      '       PLACANE_STOR.DAVEK AS DAVEK_PROC,'
      '       1.1 as CENA,'
      '       sum(PLACANE_STOR.KOLICINA) as Kolicina,'
      '       sum(PLACANE_STOR.ZNESEK) as Storitve,'
      '       sum(PLACANE_STOR.POPUST) as Popust,'
      
        '       round(sum(PLACANE_STOR.POPUST) / ((100 + PLACANE_STOR.DAV' +
        'EK)/100),2) AS Popust_N,'
      
        '       sum(PLACANE_STOR.ZNESEK)-sum(PLACANE_STOR.POPUST) as Prom' +
        'et,'
      
        '       round((sum(PLACANE_STOR.ZNESEK)-sum(PLACANE_STOR.POPUST))' +
        ' / ((100 + PLACANE_STOR.DAVEK)/100),2) AS Osnova,'
      
        '       (sum(PLACANE_STOR.ZNESEK)-sum(PLACANE_STOR.POPUST) - roun' +
        'd((sum(PLACANE_STOR.ZNESEK)-sum(PLACANE_STOR.POPUST)) / ((100 + ' +
        'PLACANE_STOR.DAVEK)/100),2)) as davek'
      
        'FROM STR_MESTO,PLACANE_STOR LEFT OUTER JOIN STORITEV ON PLACANE_' +
        'STOR.STORITEV_ID = STORITEV.STORITEV_ID'
      
        #9#9#9'    '#9#9#9'     AND PLACANE_STOR.VRSTA_STORITVE = STORITEV.VRSTA_' +
        'STORITVE'
      
        #9#9#9'    LEFT OUTER JOIN VRSTA_STORITVE ON PLACANE_STOR.VRSTA_STOR' +
        'ITVE = VRSTA_STORITVE.VRSTA_STORITVE'
      
        #9#9#9'    LEFT OUTER JOIN STORITEV_KRITERIJ ON STORITEV.KRITERIJ_ID' +
        '_1 = STORITEV_KRITERIJ.KRITERIJ_ID'
      
        #9#9#9'    LEFT OUTER JOIN KATEGORIJA ON PLACANE_STOR.KATEGORIJA = K' +
        'ATEGORIJA.KATEGORIJA_ID'
      
        '          LEFT OUTER JOIN TIP_PROSTOR ON PLACANE_STOR.TIP_PROSTO' +
        'R_ID = TIP_PROSTOR.TIP_PROSTOR_ID'
      
        #9#9#9'    LEFT OUTER JOIN TIP_GOST ON PLACANE_STOR.TIP_GOST_ID = TI' +
        'P_GOST.TIP_GOST_ID'
      
        #9#9#9'    LEFT OUTER JOIN TIP_PROGRAM ON PLACANE_STOR.TIP_PROGRAM_I' +
        'D = TIP_PROGRAM.TIP_PROGRAM_ID'
      
        '                            LEFT OUTER JOIN TIP_PRODKANAL ON PLA' +
        'CANE_STOR.TIP_PK_ID = TIP_PRODKANAL.TIP_PK_ID'
      
        #9#9#9'    LEFT OUTER JOIN DRZAVA ON PLACANE_STOR.DRZAVA_ID = DRZAVA' +
        '.DRZAVA_ID'
      
        '                            LEFT OUTER JOIN VRSTA_CENIKA ON case' +
        ' when 999000>PLACANE_STOR.POGODBA_ID then 999000 else PLACANE_ST' +
        'OR.POGODBA_ID end = VRSTA_CENIKA.CENIK_ID AND VRSTA_CENIKA.REC_Z' +
        'DR = 1'
      
        #9#9#9'    LEFT OUTER JOIN PARTNER ON PLACANE_STOR.SKUPINA_ID = PART' +
        'NER.PARTNER_ID'
      
        #9#9#9'    LEFT OUTER JOIN PARTNER P1 ON PLACANE_STOR.PARTNER_ID = P' +
        '1.PARTNER_ID'
      
        #9#9#9'    LEFT OUTER JOIN REGIJA ON DRZAVA.REGIJA_ID = REGIJA.REGIJ' +
        'A_ID'
      
        #9#9#9'    LEFT OUTER JOIN OSEBJE ON PLACANE_STOR.NOSILEC_ID = OSEBJ' +
        'E.OSEBA_ID'
      
        #9#9#9'    LEFT OUTER JOIN OSEBJE SKRBNIK ON PLACANE_STOR.SKRBNIK_ID' +
        ' = SKRBNIK.OSEBA_ID'
      
        #9#9#9'    LEFT OUTER JOIN OSEBJE AGENT ON PLACANE_STOR.AGENT_ID = A' +
        'GENT.OSEBA_ID'
      
        #9#9#9'    LEFT OUTER JOIN PLACILO ON PLACANE_STOR.GOT_NEGOT = PLACI' +
        'LO.TIP_PLACILO_ID'
      'WHERE PLACANE_STOR.OBRAT_ID=STR_MESTO.STR_MESTO_ID and'
      '      ISNULL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1 and'
      
        '      (ISNULL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITER' +
        'IJ.OBRAT_ID=PLACANE_STOR.OBRAT_ID) and'
      '      PLACANE_STOR.DATUM >= :DATUMOD and'
      '      PLACANE_STOR.DATUM <= :DATUMDO'
      'GROUP BY'
      
        '      PLACANE_STOR.OBRAT_ID,STR_MESTO.NAZIV,KATEGORIJA.NAZIV,KAT' +
        'EGORIJA.KATEGORIJA_ID,'
      '      STORITEV_KRITERIJ.KONTO_ID,'
      
        '      CASE ISNULL(STORITEV_KRITERIJ.STR_MESTO_ID,0) WHEN 0 THEN ' +
        'PLACANE_STOR.STR_MESTO_ID ELSE STORITEV_KRITERIJ.STR_MESTO_ID EN' +
        'D,'
      '      STORITEV_KRITERIJ.KRITERIJ_ID,PLACANE_STOR.DATUM,'
      '      REGIJA.NAZIV,'
      '      OSEBJE.NAZIV, SKRBNIK.NAZIV, AGENT.NAZIV,'
      
        '      CASE WHEN 999000>PLACANE_STOR.POGODBA_ID THEN CONVERT(VARC' +
        'HAR(40),PLACANE_STOR.POGODBA_ID) ELSE VRSTA_CENIKA.NAZIV END,'
      '      VRSTA_CENIKA.NAZIV,'
      
        '      STORITEV_KRITERIJ.NAZIV,VRSTA_STORITVE.NAZIV,STORITEV_KRIT' +
        'ERIJ.PROMET_DA_NE,PLACANE_STOR.STORITEV_ID,'
      '      PLACANE_STOR.TIP_PROSTOR_ID, TIP_PROSTOR.NAZIV,'
      
        '      PLACANE_STOR.DAVEK,TIP_GOST.NAZIV,TIP_PROGRAM.NAZIV,TIP_PR' +
        'ODKANAL.NAZIV,'
      
        '      case PLACANE_STOR.DRZAVA_ID when 1 then '#39'Doma'#269'i'#39' else '#39'Tuj' +
        'i'#39' end,'
      
        '      case PLACILO.ZAVEZANEC when 0 then '#39'DAV'#268'NI NEZAVEZANCI'#39' el' +
        'se '#39'DAV'#268'NI ZAVEZANCI'#39' end,'
      '      case PLACILO.VRSTA_PLACILA when 0 then '#39'Eksterno pla'#269'ilo'#39
      '                                 when 1 then '#39'Interno pla'#269'ilo'#39
      '                                 when 2 then '#39'Eviden'#269'ni voucher'#39
      '                                 else '#39'??'#39' end,'
      '      PLACILO.TIP_PLACILO,'
      '      PARTNER.PARTNER_ID,P1.PARTNER_ID,'
      
        '      PARTNER.NAZIV,P1.NAZIV,DRZAVA.OZNAKA,DRZAVA.NAZIV,STORITEV' +
        '.NAZIV,PLACANE_STOR.VRSTA_STORITVE'
      
        ') A LEFT OUTER JOIN STR_MESTO SM_I on A.STR_MESTO_ID = SM_I.STR_' +
        'MESTO_ID'
      '')
    Left = 588
    Top = 199
    ParamData = <
      item
        Name = 'DATUMOD'
        ParamType = ptInput
      end
      item
        Name = 'DATUMDO'
        ParamType = ptInput
      end>
  end
  object FDQuery1: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'SELECT KATEGORIJA, KATEGORIJA_ID, OBRAT_ID, STRMESTO, A.STR_MEST' +
        'O_ID, SM_I.NAZIV as STRMESTO_IZVOR, KONTO,'
      '       DATUM, DAN, DAN_V_TEDNU, MESEC, LETO,'
      '       TIP_PROSTOR_ID, TIP_PROSTORA,'
      '       TIP_GOST, TIP_PROGRAM, PROD_KANAL,'
      '       PARTNER_ID, SKUPINA, GOSTI,'
      '       DRZ, DRZAVA, REGIJA,'
      '       POGODBA_ID, CENIK,'
      
        '       KRITERIJ_ID,KRITERIJ, VRSTA_STORITVE, cast(VRSTA_STORITVE' +
        ' as char)||'#39'-'#39'||VRSTA_STOR as VRSTA_STOR, STORITEV_ID, STORITEV,'
      '       PROMET_DA_NE, DAVEK_PROC,'
      '       sum(St_Nocitev) AS St_Nocitev,'
      '       sum(St_sob) AS St_sob,'
      '       1.0 as Cena,'
      '       sum(KOLICINA) as Kolicina,'
      '       sum(ZNESEK) as Znesek,'
      '       sum(POPUST) as Popust,'
      
        '       round(sum(POPUST) / ((100 + DAVEK_PROC)/100),2) AS Popust' +
        '_N,'
      '       sum(ZNESEK)-sum(POPUST) as Promet,'
      
        '       round((sum(ZNESEK)-sum(POPUST)) / ((100 + DAVEK_PROC)/100' +
        '),2) AS Osnova,'
      
        '       (sum(ZNESEK)-sum(POPUST)) - round((sum(ZNESEK)-sum(POPUST' +
        ')) / ((100 + DAVEK_PROC)/100),2) as Davek'
      'from ('
      'SELECT KATEGORIJA.NAZIV AS KATEGORIJA, KATEGORIJA.KATEGORIJA_ID,'
      '       SINT_STORITVE.OBRAT_ID, STR_MESTO.NAZIV as STRMESTO,'
      
        '       decode(nvl(STORITEV_KRITERIJ.STR_MESTO_ID,0),0,SINT_STORI' +
        'TVE.STR_MESTO_ID,STORITEV_KRITERIJ.STR_MESTO_ID) as STR_MESTO_ID' +
        ','
      '       STORITEV_KRITERIJ.KONTO_ID AS KONTO,'
      '       SINT_STORITVE.DATUM,'
      
        '       RPAD(SUBSTR(TO_CHAR(SINT_STORITVE.DATUM,'#39'D'#39'),1,1),1) as D' +
        'AN,'
      
        '       RPAD(SUBSTR(TO_CHAR(SINT_STORITVE.DATUM,'#39'Day'#39'),1,12),12) ' +
        'as DAN_V_TEDNU,'
      
        '       RPAD(SUBSTR(TO_CHAR(SINT_STORITVE.DATUM,'#39'MM'#39')||'#39'-'#39'||TO_CH' +
        'AR(SINT_STORITVE.DATUM,'#39'MON'#39'),1,6),6) AS MESEC,'
      
        '       RPAD(SUBSTR(TO_CHAR(SINT_STORITVE.DATUM,'#39'YYYY'#39'),1,4),4) a' +
        's LETO,'
      
        '       SINT_STORITVE.TIP_PROSTOR_ID, TIP_PROSTOR.NAZIV TIP_PROST' +
        'ORA,'
      
        '       TIP_GOST.NAZIV AS TIP_GOST, TIP_PROGRAM.NAZIV AS TIP_PROG' +
        'RAM, TIP_PRODKANAL.NAZIV AS PROD_KANAL,'
      
        '       PARTNER_ID, PARTNER.NAZIV AS SKUPINA, decode(SINT_STORITV' +
        'E.DOMACI_TUJ,0,'#39'Doma?i'#39','#39'Tuji'#39') as GOSTI,'
      
        '       DRZAVA.OZNAKA AS DRZ, DRZAVA.NAZIV AS DRZAVA, REGIJA.NAZI' +
        'V AS REGIJA,'
      
        '       decode(SIGN(999000-SINT_STORITVE.POGODBA_ID),1,TO_CHAR(SI' +
        'NT_STORITVE.POGODBA_ID)||'#39'-'#39'||POGODBA.KON_OSEBA,VRSTA_CENIKA.NAZ' +
        'IV) as POGODBA_ID,'
      '       VRSTA_CENIKA.NAZIV as CENIK,'
      
        '       STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV AS ' +
        'KRITERIJ,'
      
        '       SINT_STORITVE.VRSTA_STORITVE AS VRSTA_STORITVE, VRSTA_STO' +
        'RITVE.NAZIV AS VRSTA_STOR,'
      
        '       SINT_STORITVE.STORITEV_ID, STORITEV.NAZIV AS STORITEV, ST' +
        'ORITEV_KRITERIJ.PROMET_DA_NE,'
      '       SINT_STORITVE.DAVEK_PROC,'
      
        '       sum(decode(STORITEV.VRSTA_STORITVE,1,SINT_STORITVE.KOLICI' +
        'NA,0)) AS St_Nocitev,'
      '       0.0 AS ST_SOB,'
      '       1.0 as Cena,'
      '       sum(SINT_STORITVE.KOLICINA) as Kolicina,'
      '       sum(SINT_STORITVE.ZNESEK) as Znesek,'
      '       0.0 as Popust,'
      '       sum(SINT_STORITVE.ZNESEK) as Promet,'
      
        '       round(sum(SINT_STORITVE.ZNESEK) / ((100 + SINT_STORITVE.D' +
        'AVEK_PROC)/100),2) AS Osnova,'
      
        '       (sum(SINT_STORITVE.ZNESEK) - round(sum(SINT_STORITVE.ZNES' +
        'EK) / ((100 + SINT_STORITVE.DAVEK_PROC)/100),2)) as Davek'
      
        'FROM SINT_STORITVE, KATEGORIJA, TIP_PROSTOR, STORITEV, VRSTA_STO' +
        'RITVE, STORITEV_KRITERIJ, STR_MESTO, TIP_GOST, TIP_PROGRAM, TIP_' +
        'PRODKANAL,'
      '     PARTNER, DRZAVA, VRSTA_CENIKA, POGODBA, REGIJA'
      'WHERE SINT_STORITVE.OBRAT_ID=STR_MESTO.STR_MESTO_ID and'
      
        '      SINT_STORITVE.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+) ' +
        'and'
      
        '      SINT_STORITVE.VRSTA_STORITVE = VRSTA_STORITVE.VRSTA_STORIT' +
        'VE(+) and'
      '      SINT_STORITVE.STORITEV_ID = STORITEV.STORITEV_ID(+) and'
      '      NVL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1 and'
      
        '      (NVL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITERIJ.' +
        'OBRAT_ID=SINT_STORITVE.OBRAT_ID) and'
      
        '      STORITEV.KRITERIJ_ID_1 = STORITEV_KRITERIJ.KRITERIJ_ID(+) ' +
        'and'
      '      DRZAVA.REGIJA_ID = REGIJA.REGIJA_ID(+) and'
      
        '      SINT_STORITVE.KATEGORIJA_ID = KATEGORIJA.KATEGORIJA_ID(+) ' +
        'and'
      
        '      SINT_STORITVE.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID(' +
        '+) and'
      '      SINT_STORITVE.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+) and'
      
        '      SINT_STORITVE.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID(' +
        '+) and'
      '      SINT_STORITVE.TIP_PK_ID = TIP_PRODKANAL.TIP_PK_ID(+) and'
      '      SINT_STORITVE.SKUPINA_ID = PARTNER.PARTNER_ID(+) and'
      '      SINT_STORITVE.DRZAVA_ID = DRZAVA.DRZAVA_ID(+) and'
      '      SINT_STORITVE.POGODBA_ID = POGODBA.POGODBA_ID(+) and'
      
        '      decode(SIGN(999000-SINT_STORITVE.POGODBA_ID),1,999000,SINT' +
        '_STORITVE.POGODBA_ID) = VRSTA_CENIKA.CENIK_ID(+) and'
      '      nvl(VRSTA_CENIKA.REC_ZDR,1) = 1 and'
      '      SINT_STORITVE.DATUM >= :DATUMOD and'
      '      SINT_STORITVE.DATUM <= :DATUMDO'
      'GROUP BY'
      '       KATEGORIJA.NAZIV, KATEGORIJA.KATEGORIJA_ID,'
      '       SINT_STORITVE.OBRAT_ID, STR_MESTO.NAZIV,'
      
        '       decode(nvl(STORITEV_KRITERIJ.STR_MESTO_ID,0),0,SINT_STORI' +
        'TVE.STR_MESTO_ID,STORITEV_KRITERIJ.STR_MESTO_ID),'
      '       STORITEV_KRITERIJ.KONTO_ID,'
      '       SINT_STORITVE.DATUM,'
      '       SINT_STORITVE.TIP_PROSTOR_ID, TIP_PROSTOR.NAZIV,'
      '       TIP_GOST.NAZIV, TIP_PROGRAM.NAZIV, TIP_PRODKANAL.NAZIV,'
      '       PARTNER_ID, PARTNER.NAZIV, SINT_STORITVE.DOMACI_TUJ,'
      '       DRZAVA.OZNAKA, DRZAVA.NAZIV, REGIJA.NAZIV,'
      
        '       decode(SIGN(999000-SINT_STORITVE.POGODBA_ID),1,TO_CHAR(SI' +
        'NT_STORITVE.POGODBA_ID)||'#39'-'#39'||POGODBA.KON_OSEBA,VRSTA_CENIKA.NAZ' +
        'IV),'
      '       VRSTA_CENIKA.NAZIV,'
      '       STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV,'
      '       SINT_STORITVE.VRSTA_STORITVE, VRSTA_STORITVE.NAZIV,'
      
        '       SINT_STORITVE.STORITEV_ID, STORITEV.NAZIV, STORITEV_KRITE' +
        'RIJ.PROMET_DA_NE,'
      '       SINT_STORITVE.DAVEK_PROC'
      'union all'
      'SELECT KATEGORIJA.NAZIV AS KATEGORIJA, KATEGORIJA.KATEGORIJA_ID,'
      '       PLACANE_STOR.OBRAT_ID, STR_MESTO.NAZIV as STRMESTO,'
      
        '       decode(nvl(STORITEV_KRITERIJ.STR_MESTO_ID,0),0,PLACANE_ST' +
        'OR.STR_MESTO_ID,STORITEV_KRITERIJ.STR_MESTO_ID) as STR_MESTO_ID,'
      '       STORITEV_KRITERIJ.KONTO_ID AS KONTO,'
      '       PLACANE_STOR.DATUM,'
      
        '       RPAD(SUBSTR(TO_CHAR(PLACANE_STOR.DATUM,'#39'D'#39'),1,1),1) as DA' +
        'N,'
      
        '       RPAD(SUBSTR(TO_CHAR(PLACANE_STOR.DATUM,'#39'Day'#39'),1,12),12) a' +
        's DAN_V_TEDNU,'
      
        '       RPAD(SUBSTR(TO_CHAR(PLACANE_STOR.DATUM,'#39'MM'#39')||'#39'-'#39'||TO_CHA' +
        'R(PLACANE_STOR.DATUM,'#39'MON'#39'),1,6),6) AS MESEC,'
      
        '       RPAD(SUBSTR(TO_CHAR(PLACANE_STOR.DATUM,'#39'YYYY'#39'),1,4),4) as' +
        ' LETO,'
      
        '       PLACANE_STOR.TIP_PROSTOR_ID, TIP_PROSTOR.NAZIV TIP_PROSTO' +
        'RA,'
      
        '       TIP_GOST.NAZIV AS TIP_GOST, TIP_PROGRAM.NAZIV AS TIP_PROG' +
        'RAM, TIP_PRODKANAL.NAZIV AS PROD_KANAL,'
      '       PARTNER.PARTNER_ID, PARTNER.NAZIV AS SKUPINA,'
      
        '       decode(PLACANE_STOR.DRZAVA_ID,1,'#39'Doma?i'#39','#39'Tuji'#39') as GOSTI' +
        ','
      
        '       DRZAVA.OZNAKA AS DRZ, DRZAVA.NAZIV AS DRZAVA, REGIJA.NAZI' +
        'V AS REGIJA,'
      
        '       decode(SIGN(999000-PLACANE_STOR.POGODBA_ID),1,TO_CHAR(PLA' +
        'CANE_STOR.POGODBA_ID)||'#39'-'#39'||POGODBA.KON_OSEBA,VRSTA_CENIKA.NAZIV' +
        ') as POGODBA_ID,'
      '       VRSTA_CENIKA.NAZIV as CENIK,'
      
        '       STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV AS ' +
        'KRITERIJ,'
      
        '       PLACANE_STOR.VRSTA_STORITVE AS VRSTA_STORITVE, VRSTA_STOR' +
        'ITVE.NAZIV AS VRSTA_STOR,'
      
        '       PLACANE_STOR.STORITEV_ID, STORITEV.NAZIV AS STORITEV, STO' +
        'RITEV_KRITERIJ.PROMET_DA_NE,'
      '       PLACANE_STOR.DAVEK,'
      '       0.0 AS St_Nocitev,'
      '       0.0 AS ST_SOB,'
      '       1.0 as CENA,'
      '       0.0 as Kolicina,'
      '       0.0 as Storitve,'
      '       sum(PLACANE_STOR.POPUST) as Popust,'
      '       0.0 as Promet,'
      '       0.0 AS Osnova,'
      '       0.0 as davek'
      
        'FROM PLACANE_STOR, KATEGORIJA, TIP_PROSTOR, STORITEV, VRSTA_STOR' +
        'ITVE, STORITEV_KRITERIJ, STR_MESTO, TIP_GOST, TIP_PROGRAM, TIP_P' +
        'RODKANAL,'
      '     PARTNER, DRZAVA, VRSTA_CENIKA, POGODBA,'
      '     REGIJA, OSEBJE'
      'WHERE PLACANE_STOR.OBRAT_ID=STR_MESTO.STR_MESTO_ID and'
      
        '      PLACANE_STOR.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+) a' +
        'nd'
      
        '      PLACANE_STOR.VRSTA_STORITVE = VRSTA_STORITVE.VRSTA_STORITV' +
        'E(+) and'
      '      PLACANE_STOR.STORITEV_ID = STORITEV.STORITEV_ID(+) and'
      '      NVL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1 and'
      
        '      (NVL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITERIJ.' +
        'OBRAT_ID=PLACANE_STOR.OBRAT_ID) and'
      
        '      STORITEV.KRITERIJ_ID_1 = STORITEV_KRITERIJ.KRITERIJ_ID(+) ' +
        'and'
      '      PLACANE_STOR.KATEGORIJA = KATEGORIJA.KATEGORIJA_ID(+) and'
      
        '      PLACANE_STOR.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID(+' +
        ') and'
      '      PLACANE_STOR.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+) and'
      
        '      PLACANE_STOR.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID(+' +
        ') and'
      '      PLACANE_STOR.TIP_PK_ID = TIP_PRODKANAL.TIP_PK_ID(+) and'
      '      PLACANE_STOR.SKUPINA_ID = PARTNER.PARTNER_ID(+) and'
      '      PLACANE_STOR.DRZAVA_ID = DRZAVA.DRZAVA_ID(+) and'
      '      PLACANE_STOR.POGODBA_ID = POGODBA.POGODBA_ID(+) and'
      
        '      decode(SIGN(999000-PLACANE_STOR.POGODBA_ID),1,999000,PLACA' +
        'NE_STOR.POGODBA_ID) = VRSTA_CENIKA.CENIK_ID(+) and'
      '      DRZAVA.REGIJA_ID = REGIJA.REGIJA_ID(+) and'
      '      PLACANE_STOR.NOSILEC_ID = OSEBJE.OSEBA_ID(+) and'
      '      nvl(VRSTA_CENIKA.REC_ZDR,1) = 1 and'
      '      PLACANE_STOR.DATUM >= :DATUMOD and'
      '      PLACANE_STOR.DATUM <= :DATUMDO'
      'GROUP BY'
      '       KATEGORIJA.NAZIV, KATEGORIJA.KATEGORIJA_ID,'
      '       PLACANE_STOR.OBRAT_ID, STR_MESTO.NAZIV,'
      
        '       decode(nvl(STORITEV_KRITERIJ.STR_MESTO_ID,0),0,PLACANE_ST' +
        'OR.STR_MESTO_ID,STORITEV_KRITERIJ.STR_MESTO_ID),'
      '       STORITEV_KRITERIJ.KONTO_ID,'
      '       PLACANE_STOR.DATUM,'
      '       RPAD(SUBSTR(TO_CHAR(PLACANE_STOR.DATUM,'#39'D'#39'),1,1),1),'
      '       RPAD(SUBSTR(TO_CHAR(PLACANE_STOR.DATUM,'#39'Day'#39'),1,12),12),'
      
        '       RPAD(SUBSTR(TO_CHAR(PLACANE_STOR.DATUM,'#39'MM'#39')||'#39'-'#39'||TO_CHA' +
        'R(PLACANE_STOR.DATUM,'#39'MON'#39'),1,6),6),'
      '       RPAD(SUBSTR(TO_CHAR(PLACANE_STOR.DATUM,'#39'YYYY'#39'),1,4),4),'
      '       PLACANE_STOR.TIP_PROSTOR_ID, TIP_PROSTOR.NAZIV,'
      '       TIP_GOST.NAZIV, TIP_PROGRAM.NAZIV, TIP_PRODKANAL.NAZIV,'
      '       PARTNER.PARTNER_ID, PARTNER.NAZIV,'
      
        '       PLACANE_STOR.DRZAVA_ID, DRZAVA.OZNAKA, DRZAVA.NAZIV, REGI' +
        'JA.NAZIV,'
      
        '       decode(SIGN(999000-PLACANE_STOR.POGODBA_ID),1,TO_CHAR(PLA' +
        'CANE_STOR.POGODBA_ID)||'#39'-'#39'||POGODBA.KON_OSEBA,VRSTA_CENIKA.NAZIV' +
        '),'
      '       VRSTA_CENIKA.NAZIV,'
      '       STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV,'
      '       PLACANE_STOR.VRSTA_STORITVE, VRSTA_STORITVE.NAZIV,'
      
        '       PLACANE_STOR.STORITEV_ID, STORITEV.NAZIV, STORITEV_KRITER' +
        'IJ.PROMET_DA_NE,'
      '       PLACANE_STOR.DAVEK, PLACANE_STOR.GOT_NEGOT, OSEBJE.NAZIV'
      'union all'
      'SELECT KATEGORIJA.NAZIV AS KATEGORIJA, KATEGORIJA.KATEGORIJA_ID,'
      '       P.OBRAT_ID, STR_MESTO.NAZIV as STRMESTO,'
      
        '       decode(nvl(STORITEV_KRITERIJ.STR_MESTO_ID,0),0,P.OBRAT_ID' +
        ',STORITEV_KRITERIJ.STR_MESTO_ID) as STR_MESTO_ID,'
      '       STORITEV_KRITERIJ.KONTO_ID AS KONTO,'
      '       P.DATUM,'
      '       RPAD(SUBSTR(TO_CHAR(P.DATUM,'#39'D'#39'),1,1),1) as DAN,'
      
        '       RPAD(SUBSTR(TO_CHAR(P.DATUM,'#39'Day'#39'),1,12),12) as DAN_V_TED' +
        'NU,'
      
        '       RPAD(SUBSTR(TO_CHAR(P.DATUM,'#39'MM'#39')||'#39'-'#39'||TO_CHAR(P.DATUM,'#39 +
        'MON'#39'),1,6),6) AS MESEC,'
      '       RPAD(SUBSTR(TO_CHAR(P.DATUM,'#39'YYYY'#39'),1,4),4) as LETO,'
      '       P.TIP_PROSTOR_ID, P.NAZIV as TIP_PROSTORA,'
      
        '       TIP_GOST.NAZIV AS TIP_GOST, TIP_PROGRAM.NAZIV AS TIP_PROG' +
        'RAM, TIP_PRODKANAL.NAZIV AS PROD_KANAL,'
      '       P.PARTNER_ID, PARTNER.NAZIV AS SKUPINA,'
      '       decode(P.DRZAVA_ID,1,'#39'Doma?i'#39','#39'Tuji'#39') as GOSTI,'
      
        '       DRZAVA.OZNAKA AS DRZ, DRZAVA.NAZIV AS DRZAVA, REGIJA.NAZI' +
        'V AS REGIJA,'
      
        '       decode(SIGN(999000-P.POGODBA_ID),1,TO_CHAR(P.POGODBA_ID)|' +
        '|'#39'-'#39'||POGODBA.KON_OSEBA,VRSTA_CENIKA.NAZIV) as POGODBA_ID,'
      '       VRSTA_CENIKA.NAZIV as CENIK,'
      
        '       STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV AS ' +
        'KRITERIJ,'
      
        '       VRSTA_STORITVE.VRSTA_STORITVE, VRSTA_STORITVE.NAZIV AS VR' +
        'STA_STOR,'
      
        '       P.STORITEV_ID, STORITEV.NAZIV AS STORITEV, STORITEV_KRITE' +
        'RIJ.PROMET_DA_NE,'
      '       TARIFA.DAVEK_PROC,'
      '       0.0 AS St_Nocitev,'
      '       sum(st_sob) as ST_SOB,'
      '       1.0 as Cena,'
      '       0.0 as Kolicina,'
      '       0.0 as Znesek,'
      '       0.0 as Popust,'
      '       0.0 as Promet,'
      '       0.0 AS Osnova,'
      '       0.0 as Davek'
      'from ('
      'select P.DATUM, P.OBRAT_ID, TIP_PROSTOR.KATEGORIJA_ID,'
      '       TIP_PROSTOR.TIP_PROSTOR_ID, TIP_PROSTOR.NAZIV,'
      '       P.VRSTA_STORITVE,'
      '       P.TIP_GOST_ID,'
      '       P.TIP_PROGRAM_ID,'
      '       P.TIP_PK_ID,'
      '       P.DRZAVA_ID,'
      '       P.PARTNER_ID,'
      '       P.POGODBA_ID,'
      '       P.STORITEV_ID,'
      '       sum(P.ST_SOB) ST_SOB'
      'from ('
      'select distinct'
      '       DATUM, OBRAT_ID, PROSTOR_ID, VRSTA_STORITVE,'
      
        '       min(TIP_GOST_ID) over (partition by DATUM, OBRAT_ID, PROS' +
        'TOR_ID, ST_SOB, VRSTA_STORITVE) as TIP_GOST_ID,'
      
        '       min(TIP_PROGRAM_ID) over (partition by DATUM, OBRAT_ID, P' +
        'ROSTOR_ID, ST_SOB, VRSTA_STORITVE) as TIP_PROGRAM_ID,'
      
        '       min(TIP_PK_ID) over (partition by DATUM, OBRAT_ID, PROSTO' +
        'R_ID, ST_SOB, VRSTA_STORITVE) as TIP_PK_ID,'
      
        '       min(DRZAVA_ID) over (partition by DATUM, OBRAT_ID, PROSTO' +
        'R_ID, ST_SOB, VRSTA_STORITVE) as DRZAVA_ID,'
      
        '       min(SKUPINA_ID) over (partition by DATUM, OBRAT_ID, PROST' +
        'OR_ID, ST_SOB, VRSTA_STORITVE) as PARTNER_ID,'
      
        '       min(POGODBA_ID) over (partition by DATUM, OBRAT_ID, PROST' +
        'OR_ID, ST_SOB, VRSTA_STORITVE) as POGODBA_ID,'
      
        '       min(STORITEV_ID) over (partition by DATUM, OBRAT_ID, PROS' +
        'TOR_ID, ST_SOB, VRSTA_STORITVE) as STORITEV_ID,'
      '       ST_SOB'
      'from ('
      '                          SELECT   OBRACUN.DATUM,'
      '                                   premestitev.obrat_id,'
      '                                   prijava.tip_gost_id,'
      '                                   prijava.tip_program_id,'
      '                                   prijava.tip_pk_id,'
      
        '                                   NVL (prijava.skupina_id, 0) A' +
        'S skupina_id,'
      '                                   gost.drzava_id,'
      '                                   DECODE (SIGN (  999000'
      
        '                                                 - premestitev.p' +
        'ogodba_id'
      '                                                ),'
      '                                           1, 999000,'
      
        '                                           premestitev.pogodba_i' +
        'd'
      '                                          ) AS pogodba_id,'
      '                                   premestitev.vrsta_storitve,'
      '                                   premestitev.storitev_id,'
      '                                   PREMESTITEV.PROSTOR_ID,'
      '                                   COUNT'
      
        '                                      (DISTINCT DECODE (  OBRACU' +
        'N.datum'
      
        '                                                        - prijav' +
        'a.dat_odh,'
      '                                                        0, NULL,'
      
        '                                                        premesti' +
        'tev.prostor_id'
      '                                                       )'
      '                                      ) AS st_sob,'
      
        '                                   0.0 AS kolicina, 0.0 AS stori' +
        'tve,'
      '                                   0.0 AS popust, 0.0 AS promet,'
      '                                   0.0 AS osnova, 0.0 AS davek'
      '                              FROM OBRACUN,'
      '                                   premestitev,'
      '                                   prijava,'
      '                                   gost'
      
        '                             WHERE prijava.gost_id = gost.gost_i' +
        'd(+)'
      
        '                               AND premestitev.prijava_id = prij' +
        'ava.prijava_id'
      
        '                               AND (   (    premestitev.status =' +
        ' '#39'N'#39
      '                                        AND (OBRACUN.datum'
      '                                                BETWEEN TRUNC'
      
        '                                                          (preme' +
        'stitev.dat_zac)'
      
        '                                                    AND premesti' +
        'tev.dat_kon'
      '                                                        - 1'
      '                                            )'
      '                                       )'
      
        '                                    OR (    premestitev.status =' +
        ' '#39'B'#39
      '                                        AND (OBRACUN.datum'
      '                                                BETWEEN   TRUNC'
      
        '                                                             (pr' +
        'emestitev.dat_zac'
      '                                                             )'
      '                                                        + 1'
      
        '                                                    AND premesti' +
        'tev.dat_kon'
      '                                            )'
      '                                       )'
      
        '                                    OR (    premestitev.status =' +
        ' '#39'A'#39
      '                                        AND (OBRACUN.datum'
      '                                                BETWEEN TRUNC'
      
        '                                                          (preme' +
        'stitev.dat_zac)'
      
        '                                                    AND premesti' +
        'tev.dat_kon'
      '                                            )'
      '                                       )'
      '                                   )'
      
        '                               AND PREMESTITEV.DAT_KON >= :DATUM' +
        'OD'
      
        '                               AND Trunc(PREMESTITEV.DAT_ZAC) <=' +
        ' :DATUMDO'
      '                               AND premestitev.prijavljen <> '#39'S'#39
      
        '                               AND premestitev.vrsta_prostora = ' +
        '0'
      
        '                               AND premestitev.vrsta_storitve = ' +
        '3'
      
        '                               and OBRACUN.OBRAT_ID = premestite' +
        'v.obrat_id'
      '                               and OBRACUN.DATUM >= :DATUMOD'
      '                               and OBRACUN.DATUM <= :DATUMDO'
      '                          GROUP BY OBRACUN.DATUM,'
      '                                   premestitev.obrat_id,'
      '                                   prijava.tip_gost_id,'
      '                                   prijava.tip_program_id,'
      '                                   prijava.tip_pk_id,'
      '                                   NVL (prijava.skupina_id, 0),'
      '                                   gost.drzava_id,'
      '                                   DECODE (SIGN (  999000'
      
        '                                                 - premestitev.p' +
        'ogodba_id'
      '                                                ),'
      '                                           1, 999000,'
      
        '                                           premestitev.pogodba_i' +
        'd'
      '                                          ),'
      '                                   premestitev.vrsta_storitve,'
      '                                   premestitev.storitev_id,'
      '                                   PREMESTITEV.PROSTOR_ID'
      '  )) P, PROSTOR, TIP_PROSTOR'
      '  where PROSTOR.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID'
      '    and PROSTOR.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA'
      '    and P.PROSTOR_ID = PROSTOR.PROSTOR_ID'
      '    and P.OBRAT_ID = PROSTOR.OBRAT_ID'
      '  group by P.DATUM, P.OBRAT_ID, TIP_PROSTOR.KATEGORIJA_ID,'
      '       TIP_PROSTOR.TIP_PROSTOR_ID, TIP_PROSTOR.NAZIV,'
      '       P.VRSTA_STORITVE,'
      '       P.TIP_GOST_ID,'
      '       P.TIP_PROGRAM_ID,'
      '       P.TIP_PK_ID,'
      '       P.DRZAVA_ID,'
      '       P.PARTNER_ID,'
      '       P.POGODBA_ID,'
      '       P.STORITEV_ID'
      '  ) P'
      
        '  ,KATEGORIJA, STORITEV, TARIFA, VRSTA_STORITVE, STORITEV_KRITER' +
        'IJ, STR_MESTO, TIP_GOST, TIP_PROGRAM, TIP_PRODKANAL,'
      '     PARTNER, DRZAVA, VRSTA_CENIKA, POGODBA, REGIJA'
      'WHERE P.OBRAT_ID=STR_MESTO.STR_MESTO_ID and'
      '      STORITEV.TARIFA_ID = TARIFA.TARIFA_ID(+) and'
      '      P.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+) and'
      '      1 = VRSTA_STORITVE.VRSTA_STORITVE(+) and'
      '      P.STORITEV_ID = STORITEV.STORITEV_ID(+) and'
      '      NVL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1 and'
      
        '      (NVL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITERIJ.' +
        'OBRAT_ID=P.OBRAT_ID) and'
      
        '      STORITEV.KRITERIJ_ID_1 = STORITEV_KRITERIJ.KRITERIJ_ID(+) ' +
        'and'
      '      DRZAVA.REGIJA_ID = REGIJA.REGIJA_ID(+) and'
      '      P.KATEGORIJA_ID = KATEGORIJA.KATEGORIJA_ID(+) and'
      '      P.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+) and'
      '      P.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID(+) and'
      '      P.TIP_PK_ID = TIP_PRODKANAL.TIP_PK_ID(+) and'
      '      P.PARTNER_ID = PARTNER.PARTNER_ID(+) and'
      '      P.DRZAVA_ID = DRZAVA.DRZAVA_ID(+) and'
      '      P.POGODBA_ID = POGODBA.POGODBA_ID(+) and'
      '      P.POGODBA_ID = VRSTA_CENIKA.CENIK_ID(+) and'
      '      nvl(VRSTA_CENIKA.REC_ZDR,1) = 1'
      'GROUP BY'
      '       KATEGORIJA.NAZIV, KATEGORIJA.KATEGORIJA_ID,'
      '       P.OBRAT_ID, STR_MESTO.NAZIV,'
      
        '       decode(nvl(STORITEV_KRITERIJ.STR_MESTO_ID,0),0,P.OBRAT_ID' +
        ',STORITEV_KRITERIJ.STR_MESTO_ID),'
      '       STORITEV_KRITERIJ.KONTO_ID,'
      '       P.DATUM,'
      '       P.TIP_PROSTOR_ID, P.NAZIV,'
      '       TIP_GOST.NAZIV, TIP_PROGRAM.NAZIV, TIP_PRODKANAL.NAZIV,'
      '       P.PARTNER_ID, PARTNER.NAZIV,'
      
        '       decode(P.DRZAVA_ID,1,'#39'Doma?i'#39','#39'Tuji'#39'), DRZAVA.OZNAKA, DRZ' +
        'AVA.NAZIV, REGIJA.NAZIV,'
      
        '       decode(SIGN(999000-P.POGODBA_ID),1,TO_CHAR(P.POGODBA_ID)|' +
        '|'#39'-'#39'||POGODBA.KON_OSEBA,VRSTA_CENIKA.NAZIV),'
      '       VRSTA_CENIKA.NAZIV,'
      '       STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV,'
      '       VRSTA_STORITVE.VRSTA_STORITVE, VRSTA_STORITVE.NAZIV,'
      
        '       P.STORITEV_ID, STORITEV.NAZIV, STORITEV_KRITERIJ.PROMET_D' +
        'A_NE,'
      '       TARIFA.DAVEK_PROC'
      ') A, STR_MESTO SM_I'
      'where A.STR_MESTO_ID = SM_I.STR_MESTO_ID(+)'
      'group by'
      
        '       KATEGORIJA, KATEGORIJA_ID, OBRAT_ID, STRMESTO, A.STR_MEST' +
        'O_ID, SM_I.NAZIV, KONTO,'
      '       DATUM, DAN, DAN_V_TEDNU, MESEC, LETO,'
      '       TIP_PROSTOR_ID, TIP_PROSTORA,'
      '       TIP_GOST, TIP_PROGRAM, PROD_KANAL,'
      '       PARTNER_ID, SKUPINA, GOSTI,'
      '       DRZ, DRZAVA, REGIJA,'
      '       POGODBA_ID, CENIK,'
      
        '       KRITERIJ_ID,KRITERIJ, VRSTA_STORITVE, VRSTA_STOR,  STORIT' +
        'EV_ID, STORITEV,'
      '       PROMET_DA_NE, DAVEK_PROC'
      'having sum(St_Nocitev) <> 0'
      '    or sum(St_sob) <> 0'
      '    OR sum(KOLICINA) <> 0'
      '    OR sum(ZNESEK) <> 0'
      '    OR sum(POPUST) <> 0'
      '')
    Left = 911
    Top = 381
    ParamData = <
      item
        Name = 'DATUMOD'
        DataType = ftDate
        ParamType = ptInput
        Value = 37987d
      end
      item
        Name = 'DATUMDO'
        DataType = ftDate
        ParamType = ptInput
        Value = 38009d
      end>
  end
end
