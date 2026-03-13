object ProgFRM: TProgFRM
  Left = 1114
  Top = 836
  BorderIcons = []
  BorderStyle = bsDialog
  Caption = 'Progress'
  ClientHeight = 136
  ClientWidth = 550
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 8
    Top = 80
    Width = 65
    Height = 13
    Caption = 'File progress:'
  end
  object Label2: TLabel
    Left = 248
    Top = 24
    Width = 35
    Height = 13
    Caption = 'Status:'
  end
  object StatusLabel: TLabel
    Left = 288
    Top = 24
    Width = 257
    Height = 13
    AutoSize = False
  end
  object Label3: TLabel
    Left = 8
    Top = 32
    Width = 82
    Height = 13
    Caption = 'Search progress:'
  end
  object Label4: TLabel
    Left = 112
    Top = 80
    Width = 23
    Height = 13
    Caption = 'URL:'
  end
  object url: TLabel
    Left = 144
    Top = 80
    Width = 401
    Height = 13
    AutoSize = False
  end
  object JvProgressBar1: TJvProgressBar
    Left = 8
    Top = 48
    Width = 537
    Height = 25
    TabOrder = 0
  end
  object JvProgressBar2: TJvProgressBar
    Left = 5
    Top = 96
    Width = 537
    Height = 25
    TabOrder = 1
  end
end
