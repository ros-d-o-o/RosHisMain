object frmTB: TfrmTB
  Left = 479
  Top = 235
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSizeToolWin
  Caption = 'Turisti'#269'ni boni'
  ClientHeight = 489
  ClientWidth = 940
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Tahoma'
  Font.Style = []
  FormStyle = fsStayOnTop
  OldCreateOrder = True
  Position = poScreenCenter
  PixelsPerInch = 96
  TextHeight = 16
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 940
    Height = 32
    Align = alTop
    Alignment = taLeftJustify
    Caption = '     R e z e r v a c i j e    t u r i s t i '#269' n i h    b o nov'
    Color = 12477460
    ParentBackground = False
    TabOrder = 0
    ExplicitWidth = 730
  end
  object Panel2: TPanel
    Left = 0
    Top = 237
    Width = 940
    Height = 32
    Align = alBottom
    Alignment = taLeftJustify
    Caption = '     G o s t i'
    Color = 12477460
    ParentBackground = False
    TabOrder = 1
    ExplicitTop = 240
  end
  object grdPlacila: TDBGrid
    Left = 0
    Top = 32
    Width = 940
    Height = 205
    Align = alClient
    BorderStyle = bsNone
    DataSource = dmOdjava.dsRacuni_plac
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 2
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -13
    TitleFont.Name = 'Tahoma'
    TitleFont.Style = []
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
  object pnlTB: TPanel
    Left = 0
    Top = 269
    Width = 940
    Height = 220
    Align = alBottom
    TabOrder = 3
    ExplicitTop = 285
    ExplicitWidth = 868
    object cxGrid1: TcxGrid
      Left = 1
      Top = 1
      Width = 938
      Height = 188
      Align = alClient
      TabOrder = 0
      ExplicitWidth = 866
      object cxGrid1DBTableView1: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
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
        end
        object cxGrid1DBTableView1priimek: TcxGridDBColumn
          DataBinding.FieldName = 'priimek'
          PropertiesClassName = 'TcxTextEditProperties'
        end
        object cxGrid1DBTableView1Vr_TB: TcxGridDBColumn
          DataBinding.FieldName = 'Vr_TB'
          Options.Editing = False
          Options.Focusing = False
          Width = 93
        end
        object cxGrid1DBTableView1znesek: TcxGridDBColumn
          DataBinding.FieldName = 'znesek'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Width = 87
        end
        object cxGrid1DBTableView1docnumber: TcxGridDBColumn
          DataBinding.FieldName = 'docnumber'
          Options.Editing = False
          Options.Focusing = False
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
    object Panel3: TPanel
      Left = 1
      Top = 189
      Width = 938
      Height = 30
      Align = alBottom
      TabOrder = 1
      ExplicitWidth = 866
      object btnDonator_vpisi: TSpeedButton
        Left = 108
        Top = 2
        Width = 80
        Height = 25
        ParentCustomHint = False
        Caption = 'Vpi'#353'i'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        Glyph.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          0000000000020000000A170D0738542D1894814626D193502AEA924F2AE87F45
          25D0522C17931209053000000009000000010000000000000000000000000000
          00030201011159311B97A96239FAC58957FFD6A36DFFDDAF75FFDDAF74FFD6A4
          6BFFC58956FFA46137F53C2112730000000F0000000300000000000000020201
          0110744226B9BC7C4DFFDDAE77FFDEB076FFE2B782FFE3BB87FFE3BC86FFE1B7
          82FFDEAF74FFDBAB72FFBD7E4EFF6F3E24B50000001000000002000000085C36
          2095BE8053FFE0B37CFFDFB076FFDEB177FFB78254FFAA7144FFAB7245FFBC88
          59FFDFB279FFDFB277FFDEB077FFC08253FF55321D920000000A190F0932B070
          47FADFB27DFFDFB27AFFE0B37BFFE0B57DFFA56B3FFFF5EFEAFFF8F3EEFFAB72
          45FFE2B67EFFE0B47CFFE0B47BFFDEB079FFB3734AFB130B072F613C2795CD9B
          6FFFE2B780FFE5BD89FFE7C291FFE8C393FFA56B3FFFF1E6DEFFF9F5F1FFAA71
          44FFE8C494FFE8C393FFE5BF8CFFE1B77FFFD09C6EFF5434218B935E3DD2DCB3
          83FFE3B781FFBA8659FFA97043FFAB7245FFAC7346FFF5EDE6FFFAF6F3FFAD75
          47FFB0784AFFB17A4BFFC29162FFE4B983FFDEB17EFF8E5B3BD0B0744CF2E3BF
          8FFFE4BB84FFA56B3FFFF3EBE6FFFAF6F3FFF6EFE8FFF7F0EAFFFBF7F5FFFAF7
          F4FFFAF7F3FFFAF6F2FFAB7245FFE5BD87FFE5BE8BFFAB714CEEAE764FECE9C9
          A0FFE5BE89FFA56B3FFFE0D2CAFFE1D3CCFFE3D5CFFFF2EAE4FFF8F3EFFFEADF
          D9FFE6DAD4FFE9DED9FFAA7144FFE7C08CFFEACA9DFFAE764FEE9A6A49D0E9CD
          ACFFEAC796FFB78456FFA56B3FFFA56B3FFFA56B3FFFF1EAE5FFFAF6F3FFA56B
          3FFFA56B3FFFA56B3FFFB78457FFEACA99FFEBD1ADFF996A49D46E4E3697DDBB
          9DFFEED3A9FFEECFA2FFEED2A5FFF0D6A9FFA56B3FFFF0EAE7FFFDFCFBFFA56B
          3FFFF1D6AAFFF0D5A8FFEED2A5FFEFD4A7FFE0C2A2FF6246318F1C140E2BC794
          6CFCF5E8CCFFEFD6ABFFF1D8AEFFF2DAB0FFA56B3FFFDECFC9FFDFD1CBFFA56B
          3FFFF3DCB2FFF1DBB0FFF1D8ADFFF7EACDFFC69470FA1A120D2E000000036F52
          3C92D7B08CFFF8EFD3FFF3E0B9FFF3DFB7FFB98A5FFFA56B3FFFA56B3FFFBA8A
          5FFFF4E1B9FFF4E2BDFFFAF1D5FFD9B390FF664B368C00000006000000010202
          0107906C4EB8D9B38FFFF7EDD3FFF8EED0FFF7EBC9FFF6E8C4FFF6E8C5FFF7EC
          CAFFF8EED0FFF4E8CDFFD7AF8BFF88664AB30202010B00000001000000000000
          00010202010770543F8FCFA078FCE2C4A2FFEBD7B8FFF4E9CDFFF4EACEFFECD8
          B9FFE3C5A3FFC59973F24C392A67000000060000000100000000000000000000
          000000000001000000022019122C6C543E89A47E5FCCC59770F1C19570EEA47E
          60CD6C543F8B16110D2200000003000000010000000000000000}
        ParentFont = False
        ParentShowHint = False
        ShowHint = False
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
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        Glyph.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          0000000000020000000A170D0738542D1894814626D193502AEA924F2AE87F45
          25D0522C17931209053000000009000000010000000000000000000000000000
          00030201011159311B97A96239FAC58957FFD6A36DFFDDAF75FFDDAF74FFD6A4
          6BFFC58956FFA46137F53C2112730000000F0000000300000000000000020201
          0110744226B9BC7C4DFFDDAE77FFDEB076FFDEAF75FFDEAF75FFDEB074FFDDAF
          75FFDEAF74FFDBAB72FFBD7E4EFF6F3E24B50000001000000002000000085C36
          2095BE8053FFE0B37CFFDFB076FFDEB177FFDFB279FFE0B379FFE0B27AFFE0B2
          79FFDFB279FFDFB277FFDEB077FFC08253FF55321D920000000A190F0932B070
          47FADFB27DFFDFB27AFFE0B37BFFE0B57DFFE1B67EFFE2B67FFFE2B77FFFE2B7
          7FFFE2B67EFFE0B47CFFE0B47BFFDEB079FFB3734AFB130B072F613C2795CD9B
          6FFFE2B780FFE5BD89FFE7C291FFE8C393FFE8C494FFE8C594FFE8C495FFE8C4
          95FFE8C494FFE8C393FFE5BF8CFFE1B77FFFD09C6EFF5434218B935E3DD2DCB3
          83FFE3B781FFBA8659FFA97043FFAB7245FFAC7346FFB0794AFFAB7245FFAD75
          47FFB0784AFFB17A4BFFC29162FFE4B983FFDEB17EFF8E5B3BD0B0744CF2E3BF
          8FFFE4BB84FFA56B3FFFF5EEE9FFFAF6F3FFFAF7F3FFFBF7F4FFFBF7F5FFFAF7
          F4FFFAF7F3FFFAF6F2FFAB7245FFE5BD87FFE5BE8BFFAB714CEEAE764FECE9C9
          A0FFE5BE89FFA56B3FFFE6D9D2FFE7DBD4FFE9DED7FFEAE0D9FFEAE0DAFFEBE1
          DBFFEBE0DBFFEEE5E1FFAA7144FFE7C08CFFEACA9DFFAE764FEE9A6A49D0E9CD
          ACFFEAC796FFB78456FFA56B3FFFA56B3FFFA56B3FFFA56B3FFFA56B3FFFA56B
          3FFFA56B3FFFA56B3FFFB78457FFEACA99FFEBD1ADFF996A49D46E4E3697DDBB
          9DFFEED3A9FFEECFA2FFEED2A5FFF0D6A9FFF1D7ABFFF1D8ADFFF1D8ADFFF1D8
          ADFFF1D6AAFFF0D5A8FFEED2A5FFEFD4A7FFE0C2A2FF6246318F1C140E2BC794
          6CFCF5E8CCFFEFD6ABFFF1D8AEFFF2DAB0FFF3DCB3FFF3DEB4FFF3DEB4FFF3DE
          B4FFF3DCB2FFF1DBB0FFF1D8ADFFF7EACDFFC69470FA1A120D2E000000036F52
          3C92D7B08CFFF8EFD3FFF3E0B9FFF3DFB7FFF4E1B9FFF5E3BBFFF5E2BBFFF5E2
          BBFFF4E1B9FFF4E2BDFFFAF1D5FFD9B390FF664B368C00000006000000010202
          0107906C4EB8D9B38FFFF7EDD3FFF8EED0FFF7EBC9FFF6E8C4FFF6E8C5FFF7EC
          CAFFF8EED0FFF4E8CDFFD7AF8BFF88664AB30202010B00000001000000000000
          00010202010770543F8FCFA078FCE2C4A2FFEBD7B8FFF4E9CDFFF4EACEFFECD8
          B9FFE3C5A3FFC59973F24C392A67000000060000000100000000000000000000
          000000000001000000022019122C6C543E89A47E5FCCC59770F1C19570EEA47E
          60CD6C543F8B16110D2200000003000000010000000000000000}
        ParentFont = False
        ParentShowHint = False
        ShowHint = False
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
        Glyph.Data = {
          DE010000424DDE01000000000000760000002800000024000000120000000100
          0400000000006801000000000000000000001000000010000000000000000000
          8000008000000080800080000000800080008080000080808000C0C0C0000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
          3333333333333333333333330000333333333333333333333333F33333333333
          00003333344333333333333333377F3333333333000033334224333333333333
          337337F3333333330000333422224333333333333733337F3333333300003342
          222224333333333373333337F3333333000034222A22224333333337F337F333
          7F33333300003222A3A2224333333337F3737F337F33333300003A2A333A2224
          33333337F73337F337F33333000033A33333A222433333337333337F337F3333
          0000333333333A222433333333333337F337F33300003333333333A222433333
          333333337F337F33000033333333333A222433333333333337F337F300003333
          33333333A222433333333333337F337F00003333333333333A22433333333333
          3337F37F000033333333333333A223333333333333337F730000333333333333
          333A333333333333333337330000333333333333333333333333333333333333
          0000}
        NumGlyphs = 2
        TabOrder = 0
      end
      object BtnTBCancel: TBitBtn
        Left = 613
        Top = 2
        Width = 80
        Height = 25
        Caption = 'Prekini'
        Glyph.Data = {
          DE010000424DDE01000000000000760000002800000024000000120000000100
          0400000000006801000000000000000000001000000010000000000000000000
          8000008000000080800080000000800080008080000080808000C0C0C0000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
          333333333333333333333333000033337733333333333333333F333333333333
          0000333911733333973333333377F333333F3333000033391117333911733333
          37F37F333F77F33300003339111173911117333337F337F3F7337F3300003333
          911117111117333337F3337F733337F3000033333911111111733333337F3337
          3333F7330000333333911111173333333337F333333F73330000333333311111
          7333333333337F3333373333000033333339111173333333333337F333733333
          00003333339111117333333333333733337F3333000033333911171117333333
          33337333337F333300003333911173911173333333373337F337F33300003333
          9117333911173333337F33737F337F33000033333913333391113333337FF733
          37F337F300003333333333333919333333377333337FFF730000333333333333
          3333333333333333333777330000333333333333333333333333333333333333
          0000}
        NumGlyphs = 2
        TabOrder = 1
      end
    end
  end
end
