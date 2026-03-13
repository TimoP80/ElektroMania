object Form10: TForm10
  Left = 1168
  Top = 511
  AutoScroll = False
  BorderIcons = []
  Caption = 'Mass import track names'
  ClientHeight = 352
  ClientWidth = 496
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
  object linecounter: TLabel
    Left = 16
    Top = 233
    Width = 281
    Height = 13
    AutoSize = False
    Caption = 'Number of names to be added: 0'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Verdana'
    Font.Style = []
    ParentFont = False
  end
  object Bevel1: TBevel
    Left = 16
    Top = 288
    Width = 465
    Height = 17
    Shape = bsBottomLine
  end
  object Memo1: TMemo
    Left = 16
    Top = 16
    Width = 449
    Height = 201
    TabOrder = 0
    OnChange = Memo1Change
  end
  object Button1: TButton
    Left = 344
    Top = 312
    Width = 65
    Height = 25
    Caption = 'OK'
    ModalResult = 1
    TabOrder = 1
  end
  object Button2: TButton
    Left = 416
    Top = 312
    Width = 65
    Height = 25
    Caption = 'Cancel'
    ModalResult = 2
    TabOrder = 2
  end
  object Button3: TButton
    Left = 16
    Top = 264
    Width = 137
    Height = 25
    Caption = 'Convert string to items'
    TabOrder = 3
    OnClick = Button3Click
  end
  object Button4: TButton
    Left = 160
    Top = 264
    Width = 113
    Height = 25
    Caption = 'strip remixtitles'
    TabOrder = 4
    OnClick = Button4Click
  end
  object Button5: TButton
    Left = 280
    Top = 232
    Width = 121
    Height = 25
    Caption = 'Delete lines with dash'
    TabOrder = 5
    OnClick = Button5Click
  end
  object Button6: TButton
    Left = 408
    Top = 232
    Width = 57
    Height = 25
    Caption = 'DiscoGS'
    TabOrder = 6
    OnClick = Button6Click
  end
  object Button7: TButton
    Left = 280
    Top = 264
    Width = 185
    Height = 25
    Caption = 'XML Import'
    TabOrder = 7
    OnClick = Button7Click
  end
end
