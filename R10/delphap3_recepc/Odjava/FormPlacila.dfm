object frmPlacila: TfrmPlacila
  Left = 306
  Top = 124
  Caption = 'Pla'#269'ila'
  ClientHeight = 865
  ClientWidth = 1109
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Tahoma'
  Font.Style = []
  KeyPreview = True
  Position = poDesigned
  OnActivate = FormActivate
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  OnKeyPress = FormKeyPress
  TextHeight = 16
  object StatusBar1: TStatusBar
    Left = 0
    Top = 476
    Width = 1109
    Height = 19
    Panels = <>
    SizeGrip = False
    ExplicitTop = 475
    ExplicitWidth = 1105
  end
  object grdPlacila: TDBGrid
    Left = 0
    Top = 0
    Width = 1109
    Height = 11
    Align = alClient
    BorderStyle = bsNone
    DataSource = dmOdjava.dsRacuni_plac
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -13
    TitleFont.Name = 'Tahoma'
    TitleFont.Style = []
    OnEnter = grdPlacilaEnter
    OnKeyDown = grdPlacilaKeyDown
    Columns = <
      item
        Expanded = False
        FieldName = 'NazivPlacila'
        Title.Caption = 'Vrsta pla'#269'ila'
        Width = 160
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NazivPartnerja'
        Title.Caption = 'Partner'
        Width = 265
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DEVIZNI_ZNESEK'
        Title.Caption = 'Znesek'
        Width = 90
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'OznakaValute'
        Title.Caption = 'Valuta'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DatumObroka'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NazivStatNalog'
        Title.Caption = 'Nalog'
        Width = 200
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'STEVILKA'
        Title.Caption = #352'tevilka'
        Visible = True
      end>
  end
  object pnlZneski: TPanel
    Left = 0
    Top = -19
    Width = 1109
    Height = 54
    Align = alBottom
    Enabled = False
    TabOrder = 1
    ExplicitTop = -20
    ExplicitWidth = 1105
    object Label1: TLabel
      Left = 184
      Top = 8
      Width = 54
      Height = 16
      Caption = 'Za pla'#269'ilo'
      FocusControl = DBEditZnesek_rac
    end
    object Label2: TLabel
      Left = 384
      Top = 8
      Width = 44
      Height = 16
      Caption = 'Pla'#269'ano'
      FocusControl = DBEditPlacano
    end
    object Label3: TLabel
      Left = 384
      Top = 32
      Width = 46
      Height = 16
      Caption = 'Ostanek'
      FocusControl = DBEditDolg_rac
    end
    object DBEditZnesek_rac: TDBEdit
      Left = 248
      Top = 4
      Width = 90
      Height = 24
      DataField = 'ZNESEK_RACUNA'
      DataSource = dmOdjava.dsRacuni
      Enabled = False
      TabOrder = 0
    end
    object DBEditPlacano: TDBEdit
      Left = 440
      Top = 4
      Width = 90
      Height = 24
      DataField = 'Placano'
      DataSource = dmOdjava.dsRacuni
      Enabled = False
      TabOrder = 1
    end
    object DBEditDolg_rac: TDBEdit
      Left = 440
      Top = 28
      Width = 90
      Height = 24
      DataField = 'DOLG_RACUNA'
      DataSource = dmOdjava.dsRacuni
      Enabled = False
      TabOrder = 2
    end
  end
  object pnlBally: TPanel
    Left = 0
    Top = 35
    Width = 1109
    Height = 50
    Align = alBottom
    BevelInner = bvRaised
    TabOrder = 2
    ExplicitTop = 34
    ExplicitWidth = 1105
    object btnPlacila: TBitBtn
      Left = 13
      Top = 6
      Width = 160
      Height = 35
      Caption = 'VRSTA PLA'#268'ILA'
      Glyph.Data = {
        F6060000424DF606000000000000360000002800000018000000180000000100
        180000000000C006000000000000000000000000000000000000FFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFECF6ECA4D3A4A7D6A7DBEEDBFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD6EAD6A6D4A6C3E7C3C6E9C6
        A9D7A9CCE5CCFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFB7DDB7A5D6A5BD
        E6BDBFE5BFC2E5C2C5E6C5ADD7ACB7E0AFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF9ACC
        9AADDDADBCE8BCB8E2B8BDE5BDC0E5C0BDE3BDC9E7C8BFE6B3B3B18657D6FCFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        DDEEDDA1D2A1B2E3B2BCE7BCB7E3B7B9E3B9BAE2BABAE2BABEE2BEC2E3C1D8F2
        C9C0C7AC2BBCEF01D8FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFCEE6CEA0D4A0B4E4B4B6E5B6B5E3B5B6E1B6B6E0B6BAE2BABCE2BC
        BDE2BDBFE3BED1EEC2C0CEB24AA6D633A2D816D9FFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFB3D8B3A3D8A3B4E8B4B3E7B3B4E4B4B6E2B6B4E2B4B9
        E3B9B1DCB1AEDAAEBAE1BABFE3BFD1EEC0BBCEB13DAADD3281BE3DA6D516CFFC
        90EFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF97CA97B0E5B0B5E7B5B2E2B2B3E2
        B3B5E2B5B3E0B3AFDCAFCBEBCBD8F3D8B2DBB2BBE0BAD0EFC1B7CBAF50B8E54C
        9ED14893C44897CA21C3FCFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF9CCC9CAFE2AF
        B1E7B1AFE2AFB3E1B3B0DFB0ACDBACC3EAC3D6F4D6E7FEE7D8F3D8B2D9B1C8EB
        BCAFC6AF60C0E970B4DC5BACD54D96C94FAFE288D3A7FFFFFFFFFFFFFFFFFFFF
        FFFF9DCD9DAFE3AFB3E6B3B0E3B0AEDEAEAEDEAEC3EDC3DBFADBE5FFE5D4F2D4
        E1F7E1E3F6E3C7E9B99EBEA36CC7EC96C6E67CBDDF67ACD95BB8E8BCE6BDADCE
        8EFFFFFFFFFFFFFFFFFF9BCC9BB0E3B0B2E5B2A9DEA9B4E3B4C7F3C7D9FFD9ED
        FFEDF3FFF3EFFFEFDBF7DBD9F2D8FCFFEDAFC8B576CCEBC2DDF1A4D0E692C2E3
        74C8F0B2E8CAD2E7BEAAD8A9DEEEDEFFFFFF9ECD9EACE1ACADE0ADB6E6B6C6F5
        C6D8FFD8E2FFE2C3E6C3C4E7C4E5FEE5F4FFF3E6FCE4F3FFD8A5BEB885D5EFE6
        ECF7C0DEEEB6D6EC8DD5F4A9E4C7D1E6BEC6E6C6AAD8AABEDFBE98CA98ABE0AB
        BEF4BEC3F7C3D0FCD0E6FFE6AFDAAF84B384AAD4AACFEECEFCFFF6FFFFF8C1C8
        BB6ABFD3C8FEFFE9F7FDE2EBF6D6E2F1A0DFFAA1DFC4CCE3B9C2E6C2C4E8C49C
        CF9C92C592BDF0BDCEFFCEC0F2C0D4FFD4E2FFE2C2EDC3A1CDA1BBE3BCEDFFE1
        FCFCE4B2C2BF6BC1DBA7F8FFBDF7FFCCF9FFF3FCFFFFF9FCC0ECFFA1DFC6CAE2
        B7C0E2C1C1E4C19CCE9CFAFDFA9BCE9BBDF0BDCAFDCAC4F6C4D0FCD0E3FFE4EC
        FFEAFDFFEEF6F5D695B8BB6DD8F583F5FF8AEAFFA0ECFFB2F0FFCDF7FFFFFFFF
        E7FCFF97DABEC8E1B7C0E3C0C0E4C09BCD9BFFFFFFFFFFFFAAD0AAA7DBA7C5F6
        C5CBFACBD3FFD3F2FFDBE7E6C598B5BB70DBF95CECFF59DEFF7EE5FF95EBFFA7
        ECFFC3F4FFE6FDFFA5EEFFA3DEC5C4DFB4BDE1BCC2E5C29CCD9CFFFFFFFFFFFF
        FFFFFFFFFFFF91C794BDEAB7E3FEC1D4DAB284B4C663E0FF31E0FF2ED4FF59DE
        FF70E2FF85E7FF98EBFFAAEEFF96EDFF7CE0F0DBF0D6CCE8C6BBE1BBBEE3BE9B
        CD9BFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD3E2B9C0D79F86CAE53BDDFF00CEFF
        00CDFF34D7FF47DBFF5BDEFF70E2FF74E4FF7BE6FEBFF4FDFFFDF2F3F7E3D4EE
        D4D2EED2C2E5C299CB99FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF1FCFF17
        D9FF4BE1FF0FCCFF00CAFF16D2FF30D6FF42DAFF4DDDFF68E2FADBF7F3FFFCE7
        ECF0DEEAF7EADDF3DDDEF5DEDEF6DE9BCC9BFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFE3FAFF2AD4FF4DDCFF3CD9FF07CEFF0BD1FF31D9FF81E9FDF1
        FEF9FFFFFAFBFEF4CDE5CEBADDBAFBFFFBE7FAE7B1DBB1A5D1A5FFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF95EAFF2BD6FF2FD7FF31D6
        FF9CEEF3FEFFE8FFFFEDFFFFFFFFFFFFFFFFFFEBF8EBCEE9CEA5D3A5BADDBAFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFF63E3FF2ECCE6C1D490F5F4CCECFCEAEFFEEFFFFFFFFFFFFFB4D9B499CD
        99FBFDFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFAFBF69EC88AB6DCB7EDFDEDDFF3DF
        9FD19FCEE6CEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE3
        F1E39ECF9F96C996FDFEFDFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
      TabOrder = 0
      OnClick = btnPlacilaClick
    end
    object btnKlubK: TBitBtn
      Left = 338
      Top = 6
      Width = 160
      Height = 35
      Caption = 'KLUBSKA KARTICA'
      Glyph.Data = {
        76060000424D7606000000000000360400002800000018000000180000000100
        08000000000040020000D30E0000D30E00000001000000010000845A63009463
        630084636B00846B73008C6B7300947373009C7373009C7B7300947B7B009C7B
        7B00947B8400948484009C848400A584840094848C009C848C00AD8C8C00948C
        94009C8C940094949C009C949C00A5949C009C9C9C00A59C9C00B59C9C008C94
        A5008C9CA500949CA5009C9CA500AD9CA500ADA5A500B5A5A500BDA5A5006B8C
        FD00848CAD008C94AD008C9CAD00949CAD0094A5AD009CA5AD00A5A5AD00ADA5
        FD00B5ADAD00BDADAD00424AB500848CB5008494B5008C94B5007B9CB5009C9C
        B5009CA5B500A5A5B5009CADB500A5ADB500ADADB500B5ADB500BDB5B500C6B5
        B500424ABD006394BD006B9CBD00A5ADBD00ADADBD00A5B5BD00ADB5BD00B5B5
        BD00BDB5BD00B5BDBD003142C600424AC6006B73C600ADB5C600ADBDC600B5BD
        C600BDBDC600BDC6C600C6C6C600D6C6C600394ACE004A7BCE004A84CE00B5C6
        CE00BDC6CE00C6C6CE00B5C6D600BDC6D600C6C6D600C6CED600CECED600CED6
        D600D6D6D600317BDE00399CDE00BDCEDE00C6D6DE00D6D6DE00D6DEDE00DEDE
        DE002194E70052A5E700C6D6E700DEDEE700E7DEE700DEE7E700E7E7E700CEE7
        EF00EFEFEF00FF00FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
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
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF006B6B6B6B6B6B
        6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B
        6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B
        6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B
        6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B
        6B6B6B6B6B6B6B6B6B6B6B6B6B271B1B1B1B1B1B1B1B1B1B1B1B1B1B1B1B1B1B
        6B6B6B6B274B615F58575353524A4941403535252224191A1B6B6B6B27615F4A
        414B4A53524949414035252C3A5062211B6B6B6B2765615A58534A3640403527
        40272246455B633C1B6B6B6B275A6165605A58524A4940404027233A444F5C3B
        1B6B6B6B27615A5858585349414A4935352827312F2E301B1B6B6B6B27585858
        5958524A4952494035283251514851341B6B6B6B27686861605F595753534A49
        41403F5D695E5D3F1B6B6B6B27686865615F595853524B49414035485E514725
        1B6B6B6B27686661615F5857534A4A49413635331C2727261B6B6B6B27614D39
        202B382A1D151E1E0F120A140A0E1B261B6B6B6B276106070D01090C05050A08
        150B0204000313261B6B6B6B276810182B4C421E2A412915141214141C111B26
        1B6B6B6B274B65615A5A5958534B534B40404940354040351B6B6B6B6B272727
        272727272727272727272727272727276B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B
        6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B
        6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B}
      TabOrder = 1
      OnClick = btnKlubKClick
    end
    object btnBonUgod: TBitBtn
      Left = 499
      Top = 6
      Width = 160
      Height = 35
      Caption = 'BON UGODNOSTI'
      Glyph.Data = {
        76060000424D7606000000000000360400002800000018000000180000000100
        08000000000040020000230B0000230B0000000100000001000042424200C6C6
        C600CECECE00DEDEDE00E7E7E700FF00FF00FFFFFF00FFFFFF00FFFFFF00FFFF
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
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00050505050505
        0505050505050505050505050505050505050505050505050505050505050505
        0505050505050505050505050505050505050505050505050505050505050505
        0505050504040404040404030303030303020202020101010505050406060604
        0404040404030303030302020202020101050504000600000006000000040000
        0103030300020200010505040006060006060006040404040004000000000300
        0105050400060600060601000006000001040003000303000205050400060000
        0606060600060604000400040403030002050504000606000606000000060000
        0104000404040300020505040006060606060606060606060604040404040300
        0305050400060000060006000000000600060004000004000305050400060000
        0600060000000006000600040000040003050504000600000600060000000006
        0006000600000400040505040006000006000600000000060006000600000400
        0405050400060000060006000000000600060006000004000405050400060000
        0600060000000006000600060000060004050504060606060606060606060606
        0606060606060606040505050404040404040404040404040404040404040404
        0505050505050505050505050505050505050505050505050505050505050505
        0505050505050505050505050505050505050505050505050505050505050505
        0505050505050505050505050505050505050505050505050505050505050505
        0505050505050505050505050505050505050505050505050505}
      TabOrder = 2
      OnClick = btnBonUgodClick
    end
    object btnTB: TBitBtn
      Left = 175
      Top = 6
      Width = 160
      Height = 35
      Caption = 'TURISTI'#268'NI BONI'
      Glyph.Data = {
        F6060000424DF606000000000000360000002800000018000000180000000100
        180000000000C006000000000000000000000000000000000000F2F2F2F2F2F2
        F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2
        F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2
        F2F2BDBDBD999999999999999999999999999999999999999999999999999999
        9999999999999999999999999999999999999999999999999999999999999999
        99999999999999CECECEBDBDBD99999999999999999999999999999999999999
        9999999999999999999999999999999999999999999999999999999999999999
        999999999999999999999999999999CECECEBDBDBD999999D6D6D5FEFEFDFEFE
        FDFEFEFDFEFEFDFEFEFDFEFEFDFEFEFDFEFEFDFEFEFDFEFEFDFEFEFDFEFEFDFE
        FEFDFEFEFDFEFEFDFEFEFDFEFEFDFEFEFDC1C1C1999999CECECEBDBDBD999999
        D6D6D5FEFEFDFEFEFDFEFEFDFEFEFDFEFEFDFEFEFDFEFEFDFEFEFDFEFEFDFEFE
        FDFEFEFDFEFEFDFEFEFDFEFEFDFEFEFDFEFEFDFEFEFDFEFEFDC1C1C1999999CE
        CECEBDBDBD999999D6D6D5FEFEFDFEFEFDFEFEFDFEFEFDFEFEFDFEFEFDF1EDE0
        DAD0B0D3C7A1D3C7A1E6E0CAF9F8F3FEFEFDFEFEFDFEFEFDFEFEFDFEFEFDFEFE
        FDC1C1C1999999CECECEBDBDBD999999D6D6D5FEFEFDFEFEFDFEFEFDFEFEFDFD
        FDFBE3DCC4CDC296D5CBA7DCD4B6DCD4B6D5CBA7D2C69FECE8D8FEFEFDFEFEFD
        FEFEFDFEFEFDFEFEFDC1C1C1999999CECECEBDBDBD999999D6D6D5FEFEFDFEFE
        FDFEFEFDFEFEFDE2DBC1CDC296E5DEC8FAF9F5FEFEFDFEFEFDEDE8D8D4CAA5D6
        CDAAF1EEE1FEFEFDFEFEFDFEFEFDFEFEFDC1C1C1999999CECECEBDBDBD999999
        D6D6D5FEFEFDFEFEFDFEFEFDEEEADBD3C9A3C8BB8BCFC39ACEC298CBBF92CBBF
        92D0C49BC9BC8DC8BC8CE5DEC7FAF9F5FEFEFDFEFEFDFEFEFDC1C1C1999999CE
        CECEBDBDBD999999D6D6D5FEFEFDFEFEFDFEFEFDE0D9BDCBBF91D3C9A3D0C59D
        D1C69FD4C9A4D4C9A4CEC399D4CAA5CFC39AD1C59DEEEADCFEFEFDFEFEFDFEFE
        FDC1C1C1999999CECECEBDBDBD999999D6D6D5FEFEFDFEFEFDFAF9F5DCD3B4DC
        D3B5F6F3EBFEFEFDFEFEFDFEFEFDFEFEFDFEFEFDFEFEFDE9E4D1D1C69EE9E4D2
        FEFEFDFEFEFDFEFEFDC1C1C1999999CECECEBDBDBD999999D6D6D5FEFEFDFEFE
        FDF9F7F2DBD1B1C4B582E2DAC1FBFAF6FEFDFCFEFEFDFEFEFDFDFDFBECE8D7CD
        C196C7BA8AE9E4D1FEFDFCFEFEFDFEFEFDC1C1C1999999CECECEBDBDBD999999
        D6D6D5FEFEFDFEFEFDF9F7F2DBD1B1C4B582E2DAC1FBFAF6FEFDFCFEFEFDFEFE
        FDFDFDFBECE8D7CDC196C7BA8AE9E4D1FEFDFCFEFEFDFEFEFDC1C1C1999999CE
        CECEBDBDBD999999D6D6D5FEFEFDFEFEFDF1EEE2D6CDA9BDAD74C4B683CCC094
        E4DDC6EDE8D9EDE8D9DCD3B4C8BB8BB9A86BC1B27BE7E1CCFDFCFAFEFEFDFEFE
        FDC1C1C1999999CECECEBDBDBD999999D6D6D5FEFEFDFEFEFDEDE8D8D3C8A1BC
        AC72B4A261B4A261C5B785CABD8FCABD8FBBAA6FB5A363B4A362C1B27BE3DCC5
        FAF9F5FEFEFDFEFEFDC1C1C1999999CECECEBDBDBD999999D6D6D5FEFEFDFEFE
        FDECE7D6D0C59DBBAB70B4A261B4A261B4A261B5A363B5A363B4A362B4A261B4
        A261C1B37DE4DDC6FAF9F5FEFEFDFEFEFDC1C1C1999999CECECEBDBDBD999999
        D6D6D5FEFEFDFEFEFDECE7D6CDC095B9A86BB4A261B4A261C2B480C7B989C7B9
        89BAAA6EB4A261B4A261C1B37DE4DDC6FAF9F5FEFEFDFEFEFDC1C1C1999999CE
        CECEBDBDBD999999D6D6D5FEFEFDFEFEFDEDE8D8CBBE91B7A668B4A261B5A363
        B5A464B5A464B5A464B5A464B4A362B4A261C2B480E5DEC8FAF9F5FEFEFDFEFE
        FDC1C1C1999999CECECEBDBDBD999999D6D6D5FEFEFDFEFEFDEAE5D3C7B988B6
        A464B5A363CFC49BC6B887BBAB71BBAB71CEC298C2B37FB4A261B4A261DBD2B3
        FAF9F5FEFEFDFEFEFDC1C1C1999999CECECEBDBDBD999999D6D6D5FEFEFDFEFE
        FDFEFEFDF7F6F0E0D9BFCABD8FBDAD74B7A667B4A362B4A362B7A668BFB079D0
        C59DECE7D6FCFBF8FEFEFDFEFEFDFEFEFDC1C1C1999999CECECEBDBDBD999999
        D6D6D5FEFEFDFEFEFDFEFEFDF7F6F0E0D9BFCABD8FBDAD74B7A667B4A362B4A3
        62B7A668BFB079D0C59DECE7D6FCFBF8FEFEFDFEFEFDFEFEFDC1C1C1999999CE
        CECEBDBDBD999999D6D6D5FEFEFDFEFEFDFEFEFDFEFEFDFEFEFDFEFEFDFEFEFD
        FDFDFBFCFBF9FCFBF9FDFDFBFEFEFDFEFEFDFEFEFDFEFEFDFEFEFDFEFEFDFEFE
        FDC1C1C1999999CECECEBDBDBD99999999999999999999999999999999999999
        9999999999999999999999999999999999999999999999999999999999999999
        999999999999999999999999999999CECECEBDBDBD9999999999999999999999
        9999999999999999999999999999999999999999999999999999999999999999
        9999999999999999999999999999999999999999999999CECECE}
      TabOrder = 3
      OnClick = btnTBClick
    end
  end
  object pnlBallyGost: TPanel
    Left = 0
    Top = 85
    Width = 1109
    Height = 137
    Align = alBottom
    BevelInner = bvLowered
    BevelOuter = bvLowered
    TabOrder = 3
    ExplicitTop = 84
    ExplicitWidth = 1105
    object Label4: TLabel
      Left = 14
      Top = 36
      Width = 39
      Height = 16
      Caption = 'Pla'#269'nik'
    end
    object Label5: TLabel
      Left = 14
      Top = 60
      Width = 81
      Height = 16
      Caption = 'Priimek in ime'
    end
    object Label6: TLabel
      Left = 14
      Top = 84
      Width = 66
      Height = 16
      Caption = 'Klubski nivo'
    end
    object Label7: TLabel
      Left = 14
      Top = 108
      Width = 37
      Height = 16
      Caption = 'Stanje'
    end
    object Label20: TLabel
      Left = 14
      Top = 12
      Width = 91
      Height = 16
      Caption = #352'tevilka awarda'
    end
    object Edit1: TEdit
      Left = 154
      Top = 32
      Width = 120
      Height = 24
      Color = clInfoBk
      TabOrder = 1
      OnExit = Edit1Exit
      OnKeyDown = Edit1KeyDown
    end
    object Edit2: TEdit
      Left = 154
      Top = 56
      Width = 240
      Height = 24
      TabStop = False
      Color = clInfoBk
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 2
    end
    object Edit3: TEdit
      Left = 154
      Top = 80
      Width = 120
      Height = 24
      TabStop = False
      Color = clInfoBk
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 3
    end
    object Edit4: TEdit
      Left = 154
      Top = 104
      Width = 120
      Height = 24
      TabStop = False
      Color = clInfoBk
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 4
    end
    object edAward: TEdit
      Left = 154
      Top = 8
      Width = 120
      Height = 24
      Color = clInfoBk
      TabOrder = 0
      OnExit = edAwardExit
      OnKeyDown = Edit1KeyDown
    end
    object SlikaGosta: TcxDBImage
      Left = 445
      Top = 14
      TabStop = False
      DataBinding.DataField = 'SLIKA_OSEBE'
      DataBinding.DataSource = dmOdjava.dsSlikaGosta
      Enabled = False
      Properties.GraphicClassName = 'TdxSmartImage'
      Style.BorderStyle = ebs3D
      TabOrder = 5
      Height = 109
      Width = 86
    end
  end
  object pnlBallyPay: TPanel
    Left = 0
    Top = 389
    Width = 1109
    Height = 87
    Align = alBottom
    BevelInner = bvRaised
    TabOrder = 5
    ExplicitTop = 388
    ExplicitWidth = 1105
    object Label11: TLabel
      Left = 14
      Top = 27
      Width = 40
      Height = 16
      Caption = 'Znesek'
    end
    object Label12: TLabel
      Left = 14
      Top = 51
      Width = 65
      Height = 16
      Caption = #352'tevilo to'#269'k'
    end
    object Label13: TLabel
      Left = 280
      Top = 27
      Width = 23
      Height = 16
      Caption = 'EUR'
    end
    object Label8: TLabel
      Left = 14
      Top = 4
      Width = 141
      Height = 16
      Caption = 'Gost - Privilege club'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object BtnOK: TBitBtn
      Left = 420
      Top = 18
      Width = 100
      Height = 25
      Caption = 'Potrdi'
      ImageIndex = 3
      Images = frmStylesRcp.IkoneRcp
      NumGlyphs = 2
      TabOrder = 2
      OnClick = BtnOKClick
    end
    object BtnCancel: TBitBtn
      Left = 420
      Top = 48
      Width = 100
      Height = 25
      Caption = 'Prekli'#269'i'
      ImageIndex = 4
      Images = frmStylesRcp.IkoneRcp
      NumGlyphs = 2
      TabOrder = 3
      OnClick = BtnCancelClick
    end
    object edPPCA: TEdit
      Left = 154
      Top = 23
      Width = 120
      Height = 24
      Color = clInfoBk
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnExit = edPPCAExit
      OnKeyDown = Edit1KeyDown
    end
    object Edit9: TEdit
      Left = 154
      Top = 47
      Width = 120
      Height = 24
      Color = clInfoBk
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 1
      OnKeyDown = Edit1KeyDown
    end
  end
  object pnlBallyBon: TPanel
    Left = 0
    Top = 222
    Width = 1109
    Height = 89
    Align = alBottom
    BevelInner = bvLowered
    BevelOuter = bvLowered
    TabOrder = 4
    ExplicitTop = 221
    ExplicitWidth = 1105
    object Label14: TLabel
      Left = 14
      Top = 12
      Width = 62
      Height = 16
      Caption = 'Naziv Prize'
    end
    object Label15: TLabel
      Left = 14
      Top = 36
      Width = 129
      Height = 16
      Caption = 'Prodajna cena awarda'
    end
    object Label16: TLabel
      Left = 14
      Top = 60
      Width = 77
      Height = 16
      Caption = 'Izana koli'#269'ina'
    end
    object Label17: TLabel
      Left = 336
      Top = 36
      Width = 53
      Height = 16
      Caption = 'Izdajatelj'
    end
    object Label18: TLabel
      Left = 336
      Top = 12
      Width = 75
      Height = 16
      Caption = 'Datum izdaje'
    end
    object Label19: TLabel
      Left = 335
      Top = 60
      Width = 25
      Height = 16
      Caption = 'Opis'
    end
    object Edit8: TEdit
      Left = 154
      Top = 8
      Width = 150
      Height = 24
      TabStop = False
      Color = clInfoBk
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 0
    end
    object Edit10: TEdit
      Left = 154
      Top = 32
      Width = 150
      Height = 24
      TabStop = False
      Color = clInfoBk
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 1
    end
    object Edit11: TEdit
      Left = 154
      Top = 56
      Width = 150
      Height = 24
      TabStop = False
      Color = clInfoBk
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 2
    end
    object Edit12: TEdit
      Left = 420
      Top = 32
      Width = 150
      Height = 24
      TabStop = False
      Color = clInfoBk
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 3
    end
    object Edit13: TEdit
      Left = 420
      Top = 8
      Width = 150
      Height = 24
      TabStop = False
      Color = clInfoBk
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 4
      OnKeyDown = Edit1KeyDown
    end
    object Edit14: TEdit
      Left = 420
      Top = 56
      Width = 150
      Height = 24
      TabStop = False
      Color = clInfoBk
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 5
    end
  end
  object pnlBallyKK: TPanel
    Left = 0
    Top = 311
    Width = 1109
    Height = 78
    Align = alBottom
    BevelInner = bvRaised
    TabOrder = 7
    ExplicitTop = 310
    ExplicitWidth = 1105
    object Label9: TLabel
      Left = 14
      Top = 4
      Width = 93
      Height = 16
      Caption = 'Saldo ra'#269'una'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label22: TLabel
      Left = 14
      Top = 27
      Width = 40
      Height = 16
      Caption = 'Znesek'
    end
    object Label21: TLabel
      Left = 280
      Top = 27
      Width = 23
      Height = 16
      Caption = 'EUR'
    end
    object Label10: TLabel
      Left = 14
      Top = 51
      Width = 65
      Height = 16
      Caption = #352'tevilo to'#269'k'
    end
    object btnRazdeliRac: TSpeedButton
      Left = 420
      Top = 18
      Width = 100
      Height = 30
      Hint = 'Razdelitev ra'#269'una'
      Caption = 'Razdeli ra'#269'.'
      ImageIndex = 390
      Images = frmStylesRcp.IkoneRcp
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      NumGlyphs = 2
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      OnClick = btnRazdeliRacClick
    end
    object Edit5: TEdit
      Left = 154
      Top = 23
      Width = 120
      Height = 24
      Color = clInfoBk
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 0
      OnExit = edPPCAExit
      OnKeyDown = Edit1KeyDown
    end
    object Edit7: TEdit
      Left = 154
      Top = 47
      Width = 120
      Height = 24
      Color = clInfoBk
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 1
      OnKeyDown = Edit1KeyDown
    end
  end
  object pnlTB: TPanel
    Left = 0
    Top = 495
    Width = 1109
    Height = 220
    Align = alBottom
    TabOrder = 8
    ExplicitTop = 494
    ExplicitWidth = 1105
    object cxGrid1: TcxGrid
      Left = 1
      Top = 42
      Width = 1107
      Height = 147
      Align = alClient
      TabOrder = 0
      ExplicitWidth = 1103
      object cxGrid1DBTableView1: TcxGridDBTableView
        OnKeyDown = cxGrid1DBTableView1KeyDown
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = cxGrid1DBTableView1Editing
        OnEditChanged = cxGrid1DBTableView1EditChanged
        OnEditValueChanged = cxGrid1DBTableView1EditValueChanged
        OnFocusedRecordChanged = cxGrid1DBTableView1FocusedRecordChanged
        DataController.DataSource = dmOdjava.dsGostiTB
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsBehavior.FocusCellOnCycle = True
        OptionsData.Deleting = False
        OptionsData.Inserting = False
        OptionsSelection.InvertSelect = False
        OptionsView.GroupByBox = False
        object cxGrid1DBTableView1emso: TcxGridDBColumn
          DataBinding.FieldName = 'emso'
          PropertiesClassName = 'TcxTextEditProperties'
          Width = 110
        end
        object cxGrid1DBTableView1ime: TcxGridDBColumn
          DataBinding.FieldName = 'ime'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.CharCase = ecUpperCase
        end
        object cxGrid1DBTableView1priimek: TcxGridDBColumn
          DataBinding.FieldName = 'priimek'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.CharCase = ecUpperCase
        end
        object cxGrid1DBTableView1Vr_TB: TcxGridDBColumn
          DataBinding.FieldName = 'Vr_TB'
          Options.Editing = False
          Options.Focusing = False
          Styles.Content = cxStyle20
          Width = 93
        end
        object cxGrid1DBTableView1znesek: TcxGridDBColumn
          DataBinding.FieldName = 'znesek'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Styles.Content = cxStyle20
          Width = 87
        end
        object cxGrid1DBTableView1docnumber: TcxGridDBColumn
          DataBinding.FieldName = 'docnumber'
          Options.Editing = False
          Options.Focusing = False
          Styles.Content = cxStyle20
        end
        object cxGrid1DBTableView1Vr_TB21: TcxGridDBColumn
          DataBinding.FieldName = 'Vr_TB21'
          Options.Editing = False
          Options.Focusing = False
          Styles.Content = cxStyle21
          Width = 93
        end
        object cxGrid1DBTableView1znesek21: TcxGridDBColumn
          DataBinding.FieldName = 'znesek21'
          Styles.Content = cxStyle21
          Width = 87
        end
        object cxGrid1DBTableView1docnumber21: TcxGridDBColumn
          DataBinding.FieldName = 'docnumber21'
          Options.Editing = False
          Options.Focusing = False
          Styles.Content = cxStyle21
        end
        object cxGrid1DBTableView1IsDonor: TcxGridDBColumn
          DataBinding.FieldName = 'IsDonor'
          Options.Editing = False
          Options.Focusing = False
          Width = 52
        end
        object cxGrid1DBTableView1prijava_id: TcxGridDBColumn
          DataBinding.FieldName = 'prijava_id'
          Visible = False
        end
        object cxGrid1DBTableView1gost_id: TcxGridDBColumn
          DataBinding.FieldName = 'gost_id'
          Visible = False
        end
        object cxGrid1DBTableView1IdNO: TcxGridDBColumn
          DataBinding.FieldName = 'IdNO'
          Visible = False
        end
      end
      object cxGrid1Level1: TcxGridLevel
        GridView = cxGrid1DBTableView1
      end
    end
    object Panel1: TPanel
      Left = 1
      Top = 189
      Width = 1107
      Height = 30
      Align = alBottom
      TabOrder = 1
      ExplicitWidth = 1103
      object btnDonator_vpisi: TSpeedButton
        Left = 108
        Top = 2
        Width = 80
        Height = 25
        ParentCustomHint = False
        Caption = 'Dodaj'
        ImageIndex = 0
        Images = frmStylesRcp.IkoneRcp
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        ParentShowHint = False
        ShowHint = False
        OnClick = btnDonator_vpisiClick
      end
      object Label23: TLabel
        Left = 49
        Top = 7
        Width = 53
        Height = 16
        Caption = 'Donator'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object btnDonator_brisi: TSpeedButton
        Left = 188
        Top = 2
        Width = 80
        Height = 25
        ParentCustomHint = False
        Caption = 'Bri'#353'i'
        ImageIndex = 10
        Images = frmStylesRcp.IkoneRcp
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        ParentShowHint = False
        ShowHint = False
        OnClick = btnDonator_brisiClick
      end
      object Label24: TLabel
        Left = 430
        Top = 6
        Width = 89
        Height = 16
        Caption = 'Turisti'#269'ni boni'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object BtnTBOK: TBitBtn
        Left = 532
        Top = 2
        Width = 80
        Height = 25
        Caption = 'Potrdi'
        ImageIndex = 3
        Images = frmStylesRcp.IkoneRcp
        NumGlyphs = 2
        TabOrder = 0
        OnClick = BtnTBOKClick
      end
      object BtnTBCancel: TBitBtn
        Left = 618
        Top = 2
        Width = 80
        Height = 25
        Caption = 'Prekli'#269'i'
        ImageIndex = 4
        Images = frmStylesRcp.IkoneRcp
        NumGlyphs = 2
        TabOrder = 1
        OnClick = BtnCancelClick
      end
    end
    object Panel2: TPanel
      Left = 1
      Top = 1
      Width = 1107
      Height = 41
      Align = alTop
      TabOrder = 2
      ExplicitWidth = 1103
      object cxLabel2: TcxLabel
        Left = 816
        Top = 16
        Caption = 'TB 2021'
        ParentFont = False
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -16
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
      end
      object cxLabel1: TcxLabel
        Left = 494
        Top = 16
        Caption = 'TB 2020'
        ParentFont = False
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -16
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
      end
    end
  end
  object pnlRez_KK: TPanel
    Left = 0
    Top = 715
    Width = 1109
    Height = 150
    Align = alBottom
    TabOrder = 9
    ExplicitTop = 714
    ExplicitWidth = 1105
    object pnlGlava: TPanel
      Left = 1
      Top = 1
      Width = 1107
      Height = 41
      Align = alTop
      Caption = 'Rezervacija sredstev kreditne kartice'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      ExplicitWidth = 1103
    end
    object Panel3: TPanel
      Left = 1020
      Top = 42
      Width = 88
      Height = 83
      Align = alRight
      TabOrder = 1
      ExplicitLeft = 1016
      object btnAktiviraj: TButton
        Left = 6
        Top = 6
        Width = 75
        Height = 25
        Caption = 'Aktiviraj'
        ImageIndex = 3
        ImageMargins.Left = 3
        Images = frmStylesRcp.IkoneRcp
        TabOrder = 0
        OnClick = btnAktivirajClick
      end
      object btnBrisanjePlacila: TButton
        Left = 6
        Top = 37
        Width = 75
        Height = 25
        Caption = 'Storno'
        ImageIndex = 4
        ImageMargins.Left = 3
        Images = frmStylesRcp.IkoneRcp
        TabOrder = 1
        OnClick = btnBrisanjePlacilaClick
      end
    end
    object cxGrid2: TcxGrid
      Left = 1
      Top = 42
      Width = 1019
      Height = 83
      Align = alClient
      TabOrder = 2
      ExplicitWidth = 1015
      object cxGridDBTableView1: TcxGridDBTableView
        OnKeyDown = cxGrid1DBTableView1KeyDown
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsRez_KK
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        OptionsData.Deleting = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        OptionsView.GroupByBox = False
        object cxGrid1DBTableView1NazivPlacila: TcxGridDBColumn
          DataBinding.FieldName = 'NazivPlacila'
          Width = 155
        end
        object cxGrid1DBTableView1NazivPartner: TcxGridDBColumn
          DataBinding.FieldName = 'NazivPartner'
          Width = 178
        end
        object cxGridDBColumn1: TcxGridDBColumn
          DataBinding.FieldName = 'ZNESEK'
          Width = 84
        end
        object cxGrid1DBTableView1DATUM_UPDATE: TcxGridDBColumn
          DataBinding.FieldName = 'DATUM_UPDATE'
        end
        object cxGridDBTableView1Vrsta_rezKK_opis: TcxGridDBColumn
          DataBinding.FieldName = 'Vrsta_rezKK_opis'
        end
        object cxGrid1DBTableView1STEVILKA: TcxGridDBColumn
          DataBinding.FieldName = 'STEVILKA'
          Width = 207
        end
        object cxGrid1DBTableView1RACUN_ID: TcxGridDBColumn
          DataBinding.FieldName = 'RACUN_ID'
        end
        object cxGrid1DBTableView1DATUM_PLAC: TcxGridDBColumn
          DataBinding.FieldName = 'DATUM_PLAC'
        end
        object cxGrid1DBTableView1RACUN_ZAP: TcxGridDBColumn
          DataBinding.FieldName = 'RACUN_ZAP'
          Visible = False
        end
        object cxGrid1DBTableView1POZICIJA: TcxGridDBColumn
          DataBinding.FieldName = 'POZICIJA'
          Visible = False
        end
        object cxGrid1DBTableView1REZERVACIJA_ID: TcxGridDBColumn
          DataBinding.FieldName = 'REZERVACIJA_ID'
          Visible = False
        end
        object cxGrid1DBTableView1TIP_PLACILO_ID: TcxGridDBColumn
          DataBinding.FieldName = 'TIP_PLACILO_ID'
          Visible = False
        end
        object cxGrid1DBTableView1PARTNER_ID: TcxGridDBColumn
          DataBinding.FieldName = 'PARTNER_ID'
          Visible = False
        end
        object cxGrid1DBTableView1NETO_ZNESEK: TcxGridDBColumn
          DataBinding.FieldName = 'NETO_ZNESEK'
          Visible = False
        end
        object cxGrid1DBTableView1DEVIZNI_ZNESEK: TcxGridDBColumn
          DataBinding.FieldName = 'DEVIZNI_ZNESEK'
          Visible = False
        end
        object cxGrid1DBTableView1DEVIZNI_NETO_ZNESEK: TcxGridDBColumn
          DataBinding.FieldName = 'DEVIZNI_NETO_ZNESEK'
          Visible = False
        end
        object cxGrid1DBTableView1PROVIZIJA: TcxGridDBColumn
          DataBinding.FieldName = 'PROVIZIJA'
          Visible = False
        end
        object cxGrid1DBTableView1STATUS: TcxGridDBColumn
          DataBinding.FieldName = 'STATUS'
          Visible = False
        end
        object cxGrid1DBTableView1OBRAT_ID: TcxGridDBColumn
          DataBinding.FieldName = 'OBRAT_ID'
          Visible = False
        end
        object cxGrid1DBTableView1OSEBA_ID: TcxGridDBColumn
          DataBinding.FieldName = 'OSEBA_ID'
          Visible = False
        end
        object cxGrid1DBTableView1VALUTA_ID: TcxGridDBColumn
          DataBinding.FieldName = 'VALUTA_ID'
          Visible = False
        end
        object cxGrid1DBTableView1TECAJ: TcxGridDBColumn
          DataBinding.FieldName = 'TECAJ'
          Visible = False
        end
        object cxGridDBTableView1STEVILKA_RACUNA_EMA: TcxGridDBColumn
          DataBinding.FieldName = 'STEVILKA_RACUNA_EMA'
          Visible = False
        end
        object cxGridDBTableView1ACQTRANSREF: TcxGridDBColumn
          DataBinding.FieldName = 'ACQTRANSREF'
          Visible = False
        end
        object cxGridDBTableView1PRIJAVA_ID: TcxGridDBColumn
          DataBinding.FieldName = 'PRIJAVA_ID'
          Visible = False
        end
        object cxGridDBTableView1VRSTA_REZKK: TcxGridDBColumn
          DataBinding.FieldName = 'VRSTA_REZKK'
          Visible = False
        end
      end
      object cxGridLevel1: TcxGridLevel
        GridView = cxGridDBTableView1
      end
    end
    object Panel4: TPanel
      Left = 1
      Top = 125
      Width = 1107
      Height = 24
      Align = alBottom
      TabOrder = 3
      ExplicitWidth = 1103
    end
  end
  object sqlGost: TFDQuery
    ConnectionName = 'DBRECEPC'
    Left = 652
    Top = 560
  end
  object cxStyleTB: TcxStyleRepository
    Left = 744
    Top = 112
    PixelsPerInch = 96
    object cxStyle20: TcxStyle
      AssignedValues = [svColor]
      Color = 15128573
    end
    object cxStyle21: TcxStyle
      AssignedValues = [svColor]
      Color = 14546364
    end
  end
  object sqlRez_KK: TFDQuery
    OnCalcFields = sqlRez_KKCalcFields
    Connection = dmBazeRos.dbRecepcija
    FetchOptions.AssignedValues = [evItems]
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.KeyFields = 'RACUN_ID;RACUN_ZAP;POZICIJA'
    SQL.Strings = (
      
        'select RP.RACUN_ID, RP.RACUN_ZAP, RP.POZICIJA, RP.REZERVACIJA_ID' +
        ','
      '       RP.TIP_PLACILO_ID, RP.PRIJAVA_ID, RP.VRSTA_REZKK,'
      '       RP.PARTNER_ID, RP.STEVILKA, RP.STEVILKA_RACUNA_EMA,'
      
        '       RP.ZNESEK, RP.NETO_ZNESEK, RP.DEVIZNI_ZNESEK, RP.DEVIZNI_' +
        'NETO_ZNESEK,'
      '       RP.PROVIZIJA, RP.STATUS,'
      '       RP.OBRAT_ID, RP.OSEBA_ID, RP.VALUTA_ID, RP.TECAJ,'
      '       RP.DATUM_UPDATE, RP.DATUM_PLAC, RP.ACQTRANSREF'
      'from RACUNI_PLACILA RP'
      
        'where RP.PRIJAVA_ID in (select PRIJAVA_ID from RACUNI where RACU' +
        'N_ID = :RacId'
      '                        union all'
      
        '                        select PRIJAVA_ID from RACUN_PRIJAVE whe' +
        're RACUN_ID = :RacId'
      '                        )'
      '  and RP.STATUS <> 3'
      '  and RP.RACUN_ID = 0'
      '')
    Left = 424
    Top = 746
    ParamData = <
      item
        Name = 'RACID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object sqlRez_KKRACUN_ID: TFloatField
      DisplayLabel = 'Ra'#269'un'
      FieldName = 'RACUN_ID'
      Origin = 'RACUN_ID'
      Required = True
    end
    object sqlRez_KKRACUN_ZAP: TFloatField
      DisplayLabel = 'Ra'#269'un zap.'
      FieldName = 'RACUN_ZAP'
      Origin = 'RACUN_ZAP'
      Required = True
      Visible = False
    end
    object sqlRez_KKPOZICIJA: TFloatField
      FieldName = 'POZICIJA'
      Origin = 'POZICIJA'
      Required = True
      Visible = False
    end
    object sqlRez_KKREZERVACIJA_ID: TFloatField
      DisplayLabel = #352't. rezervacije'
      FieldName = 'REZERVACIJA_ID'
      Origin = 'REZERVACIJA_ID'
      Visible = False
    end
    object sqlRez_KKTIP_PLACILO_ID: TFloatField
      FieldName = 'TIP_PLACILO_ID'
      Origin = 'TIP_PLACILO_ID'
      Visible = False
    end
    object sqlRez_KKNazivPlacila: TStringField
      DisplayLabel = 'Naziv pla'#269'ila'
      FieldKind = fkCalculated
      FieldName = 'NazivPlacila'
      Size = 30
      Calculated = True
    end
    object sqlRez_KKPARTNER_ID: TFloatField
      FieldName = 'PARTNER_ID'
      Origin = 'PARTNER_ID'
      Visible = False
    end
    object sqlRez_KKNazivPartner: TStringField
      DisplayLabel = 'Partner'
      FieldKind = fkCalculated
      FieldName = 'NazivPartner'
      Calculated = True
    end
    object sqlRez_KKSTEVILKA: TStringField
      DisplayLabel = #352'tevilka'
      FieldName = 'STEVILKA'
      Origin = 'STEVILKA'
      Size = 36
    end
    object sqlRez_KKZNESEK: TFloatField
      DisplayLabel = 'Znesek'
      FieldName = 'ZNESEK'
      Origin = 'ZNESEK'
      DisplayFormat = '#######0.00'
      EditFormat = '#######0.00'
    end
    object sqlRez_KKNETO_ZNESEK: TFloatField
      FieldName = 'NETO_ZNESEK'
      Origin = 'NETO_ZNESEK'
      Visible = False
    end
    object sqlRez_KKDEVIZNI_ZNESEK: TFloatField
      FieldName = 'DEVIZNI_ZNESEK'
      Origin = 'DEVIZNI_ZNESEK'
      Visible = False
    end
    object sqlRez_KKDEVIZNI_NETO_ZNESEK: TFloatField
      FieldName = 'DEVIZNI_NETO_ZNESEK'
      Origin = 'DEVIZNI_NETO_ZNESEK'
      Visible = False
    end
    object sqlRez_KKDATUM_UPDATE: TDateTimeField
      DisplayLabel = 'Datum vpisa'
      FieldName = 'DATUM_UPDATE'
      Origin = 'DATUM_UPDATE'
    end
    object sqlRez_KKDATUM_PLAC: TDateTimeField
      DisplayLabel = 'Datum ra'#269'una'
      FieldName = 'DATUM_PLAC'
      Origin = 'DATUM_PLAC'
    end
    object sqlRez_KKPROVIZIJA: TFloatField
      FieldName = 'PROVIZIJA'
      Origin = 'PROVIZIJA'
      Visible = False
    end
    object sqlRez_KKSTATUS: TFloatField
      FieldName = 'STATUS'
      Origin = 'STATUS'
      Visible = False
    end
    object sqlRez_KKOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
      Origin = 'OBRAT_ID'
      Visible = False
    end
    object sqlRez_KKOSEBA_ID: TFloatField
      FieldName = 'OSEBA_ID'
      Origin = 'OSEBA_ID'
      Visible = False
    end
    object sqlRez_KKVALUTA_ID: TFloatField
      FieldName = 'VALUTA_ID'
      Origin = 'VALUTA_ID'
      Visible = False
    end
    object sqlRez_KKTECAJ: TFloatField
      FieldName = 'TECAJ'
      Origin = 'TECAJ'
      Visible = False
    end
    object sqlRez_KKSTEVILKA_RACUNA_EMA: TFloatField
      FieldName = 'STEVILKA_RACUNA_EMA'
      Origin = 'STEVILKA_RACUNA_EMA'
    end
    object sqlRez_KKACQTRANSREF: TStringField
      FieldName = 'ACQTRANSREF'
      Origin = 'ACQTRANSREF'
      Size = 60
    end
    object sqlRez_KKPRIJAVA_ID: TFloatField
      FieldName = 'PRIJAVA_ID'
      Origin = 'PRIJAVA_ID'
    end
    object sqlRez_KKVRSTA_REZKK: TFloatField
      FieldName = 'VRSTA_REZKK'
      Origin = 'VRSTA_REZKK'
    end
    object sqlRez_KKVrsta_rezKK_opis: TStringField
      DisplayLabel = 'Vrsta rezervacije'
      FieldKind = fkCalculated
      FieldName = 'Vrsta_rezKK_opis'
      Calculated = True
    end
  end
  object dsRez_KK: TDataSource
    DataSet = sqlRez_KK
    Left = 600
    Top = 746
  end
end
