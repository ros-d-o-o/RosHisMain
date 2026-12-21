object mdlZdruzevanjeGostov: TmdlZdruzevanjeGostov
  Left = 0
  Top = 0
  BorderStyle = bsNone
  ClientHeight = 338
  ClientWidth = 651
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object DynamicDB: TFDConnection
    ConnectionDefName = 'ROSC'
    ConnectionName = 'DynamicDB'
    LoginPrompt = False
    Params.Strings = (
      'USER NAME=ros'
      'PASSWORD=rosak')

    Left = 28
    Top = 20
  end
end
