object frmMailToPayTV: TfrmMailToPayTV
  Left = 251
  Top = 189
  Caption = 'frmMailToPayTV'
  ClientHeight = 267
  ClientWidth = 618
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = True
  Position = poScreenCenter
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object pnlGlava: TPanel
    Left = 0
    Top = 0
    Width = 618
    Height = 35
    Align = alTop
    Caption = 'Sporo'#269'ilo - Pay TV'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
  end
  object pnlGumbi: TPanel
    Left = 0
    Top = 226
    Width = 618
    Height = 41
    Align = alBottom
    TabOrder = 1
    object BitBtn1: TBitBtn
      Left = 224
      Top = 8
      Width = 75
      Height = 25
      Caption = 'OK'
      ModalResult = 1
      TabOrder = 0
      Glyph.Data = {
        DE010000424DDE01000000000000760000002800000024000000120000000100
        0400000000006801000000000000000000001000000010000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        3333333333333333333333330000333333333333333333333333F33333333333
        00003333344333333333333333388F3333333333000033334224333333333333
        338338F3333333330000333422224333333333333833338F3333333300003342
        222224333333333383333338F3333333000034222A22224333333338F338F333
        8F33333300003222A3A2224333333338F3838F338F33333300003A2A333A2224
        33333338F83338F338F33333000033A33333A222433333338333338F338F3333
        0000333333333A222433333333333338F338F33300003333333333A222433333
        333333338F338F33000033333333333A222433333333333338F338F300003333
        33333333A222433333333333338F338F00003333333333333A22433333333333
        3338F38F000033333333333333A223333333333333338F830000333333333333
        333A333333333333333338330000333333333333333333333333333333333333
        0000}
      NumGlyphs = 2
    end
    object BitBtn2: TBitBtn
      Left = 320
      Top = 8
      Width = 75
      Height = 25
      TabOrder = 1
      Kind = bkCancel
    end
  end
  object ScrollBox1: TScrollBox
    Left = 0
    Top = 35
    Width = 618
    Height = 191
    Align = alClient
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    object Panel1: TPanel
      Left = 0
      Top = 0
      Width = 614
      Height = 126
      Align = alTop
      BevelOuter = bvNone
      TabOrder = 0
      object Label1: TLabel
        Left = 8
        Top = 18
        Width = 59
        Height = 16
        Caption = 'Ime gosta'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
      end
      object Label2: TLabel
        Left = 8
        Top = 46
        Width = 25
        Height = 13
        Caption = 'Soba'
      end
      object Label3: TLabel
        Left = 8
        Top = 78
        Width = 102
        Height = 16
        Caption = 'Blokada Pay TV '
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
      end
      object Label5: TLabel
        Left = 8
        Top = 105
        Width = 101
        Height = 16
        Caption = 'Blokada ViewBill'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
      end
      object edPriimek: TEdit
        Left = 112
        Top = 12
        Width = 245
        Height = 24
        Enabled = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 0
        Text = 'edPriimek'
      end
      object edIme: TEdit
        Left = 356
        Top = 12
        Width = 233
        Height = 24
        Enabled = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 1
        Text = 'edIme'
      end
      object edSoba: TEdit
        Left = 112
        Top = 40
        Width = 109
        Height = 24
        Enabled = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 2
        Text = 'edSoba'
      end
      object cbBlokada: TCheckBox
        Left = 112
        Top = 78
        Width = 15
        Height = 17
        Caption = 'cbBlokada'
        TabOrder = 4
        OnClick = cbBlokadaClick
      end
      object cbBlokadaVB: TCheckBox
        Left = 112
        Top = 105
        Width = 15
        Height = 17
        Caption = 'cbBlokada'
        TabOrder = 5
        OnClick = cbBlokadaVBClick
      end
      object rgBlokadaVB: TRadioGroup
        Left = 130
        Top = 93
        Width = 152
        Height = 33
        Columns = 2
        Items.Strings = (
          'NE'
          'DA')
        TabOrder = 6
      end
      object rgBlokada: TRadioGroup
        Left = 130
        Top = 66
        Width = 225
        Height = 33
        Columns = 3
        Items.Strings = (
          'NE'
          'VSI'
          'PORNO')
        TabOrder = 3
      end
    end
    object Panel2: TPanel
      Left = 0
      Top = 126
      Width = 614
      Height = 61
      Align = alClient
      BevelOuter = bvNone
      TabOrder = 1
      object Label4: TLabel
        Left = 8
        Top = 13
        Width = 58
        Height = 16
        Caption = 'Sporo'#269'ilo'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
      end
      object cbSporocilo: TCheckBox
        Left = 112
        Top = 13
        Width = 15
        Height = 17
        Caption = 'cbSporocilo'
        Checked = True
        State = cbChecked
        TabOrder = 0
        OnClick = cbSporociloClick
      end
      object edSporocilo: TEdit
        Left = 130
        Top = 9
        Width = 463
        Height = 24
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        TabOrder = 1
        Text = 'edSporocilo'
      end
      object cbSkupina: TCheckBox
        Left = 112
        Top = 38
        Width = 165
        Height = 17
        Caption = 'Obdelava cele skupine'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        TabOrder = 2
      end
    end
  end
  object sqlPrijSobe: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select S.PROSTOR_ID, P.PRIJAVA from'
      '(select PROSTOR.PROSTOR_ID'
      '   from PROSTOR'
      '  where PROSTOR.VRSTA_PROSTORA=0'
      '    and OBRAT_ID = :Obrat'
      ') S,'
      '(select PROSTOR_ID, Min(PRIJAVA_ID) PRIJAVA'
      '   from PREMESTITEV'
      '  where VRSTA_PROSTORA = 0'
      '    and VRSTA_STORITVE = 3'
      '    and STATUS = '#39'A'#39
      '    and PRIJAVLJEN = '#39'D'#39
      '    and OBRAT_ID = :Obrat'
      ' group by PROSTOR_ID'
      ') P'
      'where S.PROSTOR_ID=P.PROSTOR_ID(+)'
      '')
    Left = 50
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Obrat'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Obrat'
        ParamType = ptUnknown
      end>
    object sqlPrijSobePROSTOR_ID: TFloatField
      FieldName = 'PROSTOR_ID'
    end
    object sqlPrijSobePRIJAVA: TFloatField
      FieldName = 'PRIJAVA'
    end
  end
  object sqlPrijave_v_skupini: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'select PREMESTITEV.PROSTOR_ID,Min(PRIJAVA.PRIJAVA_ID) PRIJAVA '
      'from PRIJAVA,PREMESTITEV'
      'where PREMESTITEV.VRSTA_STORITVE = 3 AND'
      '      PREMESTITEV.STATUS = '#39'A'#39' AND'
      '      PREMESTITEV.OBRAT_ID = PRIJAVA.OBRAT_ID AND'
      '      PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID AND'
      '      PRIJAVA.OBRAT_ID=:Obrat and'
      '      PRIJAVA.SKUPINA_ID=:Skup and'
      '      PRIJAVA.REZERVACIJA_ID=:Rez and'
      '      PRIJAVA.PRIJAVLJEN = '#39'D'#39
      'group by PREMESTITEV.PROSTOR_ID'#9'  '
      '')
    Left = 218
    Top = 4
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Obrat'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Skup'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Rez'
        ParamType = ptUnknown
      end>
    object sqlPrijave_v_skupiniPROSTOR_ID: TFloatField
      FieldName = 'PROSTOR_ID'

    end
    object sqlPrijave_v_skupiniPRIJAVA: TFloatField
      FieldName = 'PRIJAVA'

    end
  end
  object sqlPS_MsSql: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select S.PROSTOR_ID, P.PRIJAVA from'
      '(select PROSTOR.PROSTOR_ID'
      '   from PROSTOR'
      '  where PROSTOR.VRSTA_PROSTORA=0'
      '    and OBRAT_ID = :Obrat'
      ') S LEFT OUTER JOIN'
      '(select PROSTOR_ID, Min(PRIJAVA_ID) PRIJAVA'
      '   from PREMESTITEV'
      '  where VRSTA_PROSTORA = 0'
      '    and VRSTA_STORITVE = 3'
      '    and STATUS = '#39'A'#39
      '    and PRIJAVLJEN = '#39'D'#39
      '    and OBRAT_ID = :Obrat'
      ' group by PROSTOR_ID'
      ') P ON S.PROSTOR_ID=P.PROSTOR_ID'
      '')
    Left = 114
    Top = 4
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Obrat'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Obrat'
        ParamType = ptUnknown
      end>
  end
end
