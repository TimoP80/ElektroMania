object DiscoGImport: TDiscoGImport
  Left = 410
  Top = 311
  AutoScroll = False
  BorderIcons = []
  Caption = 'DiscoGImport'
  ClientHeight = 660
  ClientWidth = 1123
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
    Left = 16
    Top = 16
    Width = 76
    Height = 13
    Caption = 'List of releases:'
  end
  object Label2: TLabel
    Left = 504
    Top = 16
    Width = 65
    Height = 13
    Caption = 'Release Info:'
  end
  object CheckListBox1: TCheckListBox
    Left = 16
    Top = 32
    Width = 481
    Height = 577
    ItemHeight = 13
    TabOrder = 0
    OnClick = CheckListBox1Click
  end
  object Memo1: TMemo
    Left = 504
    Top = 32
    Width = 609
    Height = 577
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Lucida Console'
    Font.Style = []
    ParentFont = False
    TabOrder = 1
  end
  object Button1: TButton
    Left = 440
    Top = 616
    Width = 137
    Height = 33
    Caption = 'Import selected releases'
    TabOrder = 2
  end
  object Button2: TButton
    Left = 584
    Top = 616
    Width = 153
    Height = 33
    Caption = 'Cancel'
    TabOrder = 3
  end
end
