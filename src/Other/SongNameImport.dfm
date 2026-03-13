object Form7: TForm7
  Left = 1181
  Top = 347
  Width = 499
  Height = 399
  Caption = 'Song name import'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 8
    Top = 8
    Width = 49
    Height = 13
    Caption = 'Genre list:'
  end
  object Label2: TLabel
    Left = 8
    Top = 48
    Width = 123
    Height = 13
    Caption = 'Song names in the genre:'
  end
  object linecounter: TLabel
    Left = 16
    Top = 336
    Width = 313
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
  object ComboBox1: TComboBox
    Left = 8
    Top = 24
    Width = 473
    Height = 21
    ItemHeight = 13
    TabOrder = 0
    OnClick = ComboBox1Click
  end
  object Memo1: TMemo
    Left = 8
    Top = 64
    Width = 473
    Height = 257
    TabOrder = 1
    OnChange = Memo1Change
  end
  object Button1: TButton
    Left = 344
    Top = 328
    Width = 65
    Height = 25
    Caption = 'OK'
    ModalResult = 1
    TabOrder = 2
  end
  object Button2: TButton
    Left = 416
    Top = 328
    Width = 65
    Height = 25
    Caption = 'Cancel'
    ModalResult = 2
    TabOrder = 3
  end
end
