object choosecountry: Tchoosecountry
  Left = 1297
  Top = 829
  BorderIcons = []
  BorderStyle = bsDialog
  Caption = 'Set Band City + Country'
  ClientHeight = 143
  ClientWidth = 367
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
    Top = 16
    Width = 48
    Height = 13
    Caption = 'Country:'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label2: TLabel
    Left = 8
    Top = 56
    Width = 25
    Height = 13
    Caption = 'City:'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object thecountrylist: TComboBox
    Left = 8
    Top = 32
    Width = 353
    Height = 21
    ItemHeight = 13
    TabOrder = 0
    OnClick = thecountrylistClick
  end
  object thecitylist: TComboBox
    Left = 8
    Top = 72
    Width = 353
    Height = 21
    ItemHeight = 13
    TabOrder = 1
    OnClick = thecitylistClick
  end
  object Button1: TButton
    Left = 208
    Top = 104
    Width = 73
    Height = 25
    Caption = 'Apply'
    ModalResult = 1
    TabOrder = 2
  end
  object Button2: TButton
    Left = 288
    Top = 104
    Width = 73
    Height = 25
    Caption = 'Cancel'
    ModalResult = 2
    TabOrder = 3
  end
end
