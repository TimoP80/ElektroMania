object Form19: TForm19
  Left = 500
  Top = 254
  Width = 748
  Height = 477
  Caption = 'Import tracks'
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
    Left = 16
    Top = 16
    Width = 84
    Height = 13
    Caption = 'Song Artist Filter:'
  end
  object Label2: TLabel
    Left = 16
    Top = 88
    Width = 39
    Height = 13
    Caption = 'Results:'
  end
  object Label3: TLabel
    Left = 408
    Top = 88
    Width = 77
    Height = 13
    Caption = 'Selected tracks:'
  end
  object artistselector: TComboBox
    Left = 16
    Top = 32
    Width = 313
    Height = 21
    ItemHeight = 13
    TabOrder = 0
    OnClick = artistselectorClick
  end
  object showalltracks: TCheckBox
    Left = 16
    Top = 64
    Width = 313
    Height = 17
    Caption = 'Show All Tracks'
    TabOrder = 1
    OnClick = showalltracksClick
  end
  object availtracks: TListBox
    Left = 16
    Top = 104
    Width = 321
    Height = 289
    ItemHeight = 13
    MultiSelect = True
    TabOrder = 2
  end
  object Button1: TButton
    Left = 352
    Top = 184
    Width = 41
    Height = 25
    Caption = '>>'
    TabOrder = 3
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 352
    Top = 224
    Width = 41
    Height = 25
    Caption = '<<'
    TabOrder = 4
    OnClick = Button2Click
  end
  object selectedtracks: TListBox
    Left = 408
    Top = 104
    Width = 321
    Height = 289
    ItemHeight = 13
    TabOrder = 5
  end
  object Button3: TButton
    Left = 536
    Top = 408
    Width = 97
    Height = 25
    Caption = 'Create Tracklist'
    ModalResult = 1
    TabOrder = 6
  end
  object Button4: TButton
    Left = 640
    Top = 408
    Width = 89
    Height = 25
    Caption = 'Cancel'
    ModalResult = 2
    TabOrder = 7
  end
end
