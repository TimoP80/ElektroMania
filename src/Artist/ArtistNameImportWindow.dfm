object Form6: TForm6
  Left = 308
  Top = 236
  Width = 521
  Height = 405
  Caption = 'Artist name import'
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
    Top = 16
    Width = 65
    Height = 13
    Caption = 'Select Genre:'
  end
  object Label2: TLabel
    Left = 8
    Top = 64
    Width = 67
    Height = 13
    Caption = 'List of names:'
  end
  object ComboBox1: TComboBox
    Left = 8
    Top = 32
    Width = 297
    Height = 21
    ItemHeight = 13
    TabOrder = 0
    OnClick = ComboBox1Click
  end
  object Memo1: TMemo
    Left = 8
    Top = 88
    Width = 297
    Height = 233
    ReadOnly = True
    ScrollBars = ssVertical
    TabOrder = 1
  end
  object Button1: TButton
    Left = 352
    Top = 336
    Width = 73
    Height = 25
    Caption = 'OK'
    ModalResult = 1
    TabOrder = 2
  end
  object Button2: TButton
    Left = 424
    Top = 336
    Width = 73
    Height = 25
    Caption = 'Cancel'
    ModalResult = 2
    TabOrder = 3
  end
  object GroupBox1: TGroupBox
    Left = 320
    Top = 88
    Width = 185
    Height = 145
    Caption = 'List import options'
    TabOrder = 4
    object Label3: TLabel
      Left = 8
      Top = 16
      Width = 121
      Height = 13
      Caption = 'Set gender restriction to:'
    end
    object Label4: TLabel
      Left = 8
      Top = 56
      Width = 132
      Height = 13
      Caption = 'Set subgenre restriction to:'
    end
    object Label5: TLabel
      Left = 8
      Top = 96
      Width = 124
      Height = 13
      Caption = 'Set country restriction to:'
    end
    object gender: TComboBox
      Left = 8
      Top = 32
      Width = 169
      Height = 21
      ItemHeight = 13
      ItemIndex = 0
      TabOrder = 0
      Text = 'none'
      Items.Strings = (
        'none'
        'female_only'
        'male_only')
    end
    object subgenrerestr: TComboBox
      Left = 8
      Top = 72
      Width = 169
      Height = 21
      ItemHeight = 13
      TabOrder = 1
    end
    object countryrestr: TComboBox
      Left = 8
      Top = 112
      Width = 169
      Height = 21
      ItemHeight = 13
      TabOrder = 2
    end
  end
end
