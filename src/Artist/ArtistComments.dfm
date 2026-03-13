object Form18: TForm18
  Left = 903
  Top = 678
  Width = 622
  Height = 292
  Caption = 'Artist comments editor'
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
    Top = 8
    Width = 54
    Height = 13
    Caption = 'Comments:'
  end
  object Label2: TLabel
    Left = 288
    Top = 8
    Width = 39
    Height = 13
    Caption = 'Speaker'
  end
  object Label3: TLabel
    Left = 288
    Top = 48
    Width = 26
    Height = 13
    Caption = 'Text:'
  end
  object ListBox1: TListBox
    Left = 8
    Top = 24
    Width = 273
    Height = 201
    ItemHeight = 13
    TabOrder = 0
    OnClick = ListBox1Click
  end
  object memberlist: TComboBox
    Left = 288
    Top = 24
    Width = 305
    Height = 21
    ItemHeight = 13
    TabOrder = 1
    OnClick = memberlistClick
  end
  object Memo1: TMemo
    Left = 288
    Top = 64
    Width = 305
    Height = 161
    TabOrder = 2
    OnKeyUp = Memo1KeyUp
  end
  object Button1: TButton
    Left = 24
    Top = 232
    Width = 73
    Height = 17
    Caption = 'Add'
    TabOrder = 3
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 104
    Top = 232
    Width = 89
    Height = 17
    Caption = 'Delete'
    TabOrder = 4
    OnClick = Button2Click
  end
  object Button3: TButton
    Left = 512
    Top = 232
    Width = 81
    Height = 17
    Caption = 'Close'
    ModalResult = 1
    TabOrder = 5
  end
end
