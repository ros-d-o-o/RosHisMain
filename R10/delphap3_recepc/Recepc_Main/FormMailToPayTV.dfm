object frmMailToPayTV: TfrmMailToPayTV
  Left = 251
  Top = 189
  Caption = 'Sporo'#269'ilo - Pay TV'
  ClientHeight = 267
  ClientWidth = 618
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poScreenCenter
  OnCreate = FormCreate
  TextHeight = 13
  object pnlGlava: TPanel
    Left = 0
    Top = 0
    Width = 618
    Height = 35
    Align = alTop
    BevelOuter = bvNone
    Caption = 'Sporo'#269'ilo - Pay TV'
    Color = 12477460
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWhite
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentBackground = False
    ParentFont = False
    TabOrder = 0
    ExplicitWidth = 614
  end
  object pnlGumbi: TPanel
    Left = 0
    Top = 230
    Width = 618
    Height = 37
    Align = alBottom
    BevelOuter = bvNone
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 1
    ExplicitTop = 229
    ExplicitWidth = 614
    DesignSize = (
      618
      37)
    object BitBtn1: TBitBtn
      Left = 451
      Top = 6
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Potrdi'
      ImageIndex = 3
      Images = frmStylesRcp.IkoneRcp
      ModalResult = 1
      NumGlyphs = 2
      TabOrder = 0
      ExplicitLeft = 447
    end
    object BitBtn2: TBitBtn
      Left = 532
      Top = 6
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Prekli'#269'i'
      ImageIndex = 4
      Images = frmStylesRcp.IkoneRcp
      Kind = bkCancel
      NumGlyphs = 2
      TabOrder = 1
      ExplicitLeft = 528
    end
  end
  object ScrollBox1: TScrollBox
    Left = 0
    Top = 35
    Width = 618
    Height = 195
    Align = alClient
    BevelInner = bvNone
    BevelOuter = bvNone
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    ExplicitWidth = 614
    ExplicitHeight = 194
    object Panel1: TPanel
      Left = 0
      Top = 0
      Width = 614
      Height = 129
      Align = alTop
      BevelOuter = bvNone
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      ExplicitWidth = 610
      object Label1: TLabel
        Left = 44
        Top = 15
        Width = 62
        Height = 16
        Caption = 'Ime gosta:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Label2: TLabel
        Left = 72
        Top = 43
        Width = 34
        Height = 16
        Caption = 'Soba:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Label3: TLabel
        Left = 13
        Top = 75
        Width = 93
        Height = 16
        Caption = 'Blokada Pay TV:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Label5: TLabel
        Left = 8
        Top = 105
        Width = 97
        Height = 16
        Caption = 'Blokada ViewBill:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object edPriimek: TEdit
        Left = 112
        Top = 12
        Width = 238
        Height = 24
        Enabled = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 0
        Text = 'edPriimek'
      end
      object edIme: TEdit
        Left = 356
        Top = 12
        Width = 253
        Height = 24
        Enabled = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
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
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 2
        Text = 'edSoba'
      end
      object cbBlokada: TCheckBox
        Left = 112
        Top = 76
        Width = 18
        Height = 17
        Caption = 'cbBlokada'
        TabOrder = 4
        OnClick = cbBlokadaClick
      end
      object cbBlokadaVB: TCheckBox
        Left = 112
        Top = 106
        Width = 18
        Height = 17
        Caption = 'cbBlokada'
        TabOrder = 5
        OnClick = cbBlokadaVBClick
      end
      object rgBlokadaVB: TRadioGroup
        Left = 138
        Top = 102
        Width = 152
        Height = 26
        Columns = 2
        DefaultHeaderFont = False
        HeaderFont.Charset = DEFAULT_CHARSET
        HeaderFont.Color = clWindowText
        HeaderFont.Height = -1
        HeaderFont.Name = 'Tahoma'
        HeaderFont.Style = []
        Items.Strings = (
          'NE'
          'DA')
        TabOrder = 6
      end
      object rgBlokada: TRadioGroup
        Left = 138
        Top = 70
        Width = 225
        Height = 26
        Columns = 3
        DefaultHeaderFont = False
        HeaderFont.Charset = DEFAULT_CHARSET
        HeaderFont.Color = clWindowText
        HeaderFont.Height = -1
        HeaderFont.Name = 'Tahoma'
        HeaderFont.Style = []
        Items.Strings = (
          'NE'
          'VSI'
          'PORNO')
        TabOrder = 3
      end
    end
    object Panel2: TPanel
      Left = 0
      Top = 129
      Width = 614
      Height = 62
      Align = alClient
      BevelOuter = bvNone
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      ExplicitWidth = 610
      ExplicitHeight = 61
      object Label4: TLabel
        Left = 48
        Top = 6
        Width = 58
        Height = 16
        Caption = 'Sporo'#269'ilo:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object cbSporocilo: TCheckBox
        Left = 112
        Top = 6
        Width = 18
        Height = 17
        Checked = True
        State = cbChecked
        TabOrder = 0
        OnClick = cbSporociloClick
      end
      object edSporocilo: TEdit
        Left = 138
        Top = 5
        Width = 471
        Height = 24
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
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
        Font.Name = 'Tahoma'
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
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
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
        Name = 'Obrat'
        DataType = ftInteger
      end
      item
        Name = 'Skup'
        DataType = ftInteger
      end
      item
        Name = 'Rez'
        DataType = ftInteger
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
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
      end>
  end
end
