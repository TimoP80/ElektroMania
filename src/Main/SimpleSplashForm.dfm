object SimpleSplash: TSimpleSplash
  Left = 0
  Top = 0
  BorderStyle = bsNone
  Caption = 'ElektroMania'
  ClientHeight = 450
  ClientWidth = 720
  Color = clBlack
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = True
  Position = poScreenCenter
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object Image1: TImage
    Left = 0
    Top = 0
    Width = 720
    Height = 431
    Align = alClient
    Center = True
    ExplicitHeight = 410
  end
  object Label1: TLabel
    Left = 0
    Top = 431
    Width = 720
    Height = 19
    Align = alBottom
    Alignment = taCenter
    Caption = 'ElektroMania - Loading...'
    Color = clBlack
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWhite
    Font.Height = -16
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    ParentColor = False
    ParentFont = False
    Layout = tlCenter
    ExplicitWidth = 204
  end
end
