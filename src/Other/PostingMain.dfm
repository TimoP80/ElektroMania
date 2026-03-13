object PostingToolMain: TPostingToolMain
  Left = 416
  Top = 123
  Width = 513
  Height = 319
  Caption = 'phpBB quick posting tool - strictly for Timbor'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 48
    Top = 48
    Width = 72
    Height = 13
    Caption = 'MySQL Server:'
  end
  object Label2: TLabel
    Left = 48
    Top = 80
    Width = 52
    Height = 13
    Caption = 'Username:'
  end
  object Label3: TLabel
    Left = 48
    Top = 104
    Width = 50
    Height = 13
    Caption = 'Password:'
  end
  object Label4: TLabel
    Left = 48
    Top = 160
    Width = 48
    Height = 13
    Caption = 'Select db:'
  end
  object Label5: TLabel
    Left = 48
    Top = 192
    Width = 61
    Height = 13
    Caption = 'Table Prefix:'
  end
  object dbhost: TEdit
    Left = 128
    Top = 40
    Width = 353
    Height = 21
    TabOrder = 0
  end
  object dbuser: TEdit
    Left = 128
    Top = 72
    Width = 193
    Height = 21
    TabOrder = 1
  end
  object dbpass: TEdit
    Left = 128
    Top = 96
    Width = 193
    Height = 21
    TabOrder = 2
  end
  object ComboBox1: TComboBox
    Left = 128
    Top = 152
    Width = 265
    Height = 21
    ItemHeight = 13
    TabOrder = 3
    OnClick = ComboBox1Click
  end
  object Button1: TButton
    Left = 128
    Top = 120
    Width = 105
    Height = 25
    Caption = 'Connect'
    TabOrder = 4
    OnClick = Button1Click
  end
  object tblprefix: TEdit
    Left = 128
    Top = 184
    Width = 265
    Height = 21
    TabOrder = 5
    OnKeyUp = tblprefixKeyUp
  end
  object Button2: TButton
    Left = 128
    Top = 216
    Width = 121
    Height = 33
    Caption = 'Show post editor'
    TabOrder = 6
    OnClick = Button2Click
  end
end
