object Form5: TForm5
  Left = 466
  Top = 681
  Width = 701
  Height = 291
  Caption = 'Mass import from list'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object linecounter: TLabel
    Left = 16
    Top = 217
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
  object Memo1: TMemo
    Left = 208
    Top = 8
    Width = 449
    Height = 201
    TabOrder = 0
    OnChange = Memo1Change
  end
  object Button1: TButton
    Left = 520
    Top = 216
    Width = 65
    Height = 25
    Caption = 'OK'
    ModalResult = 1
    TabOrder = 1
  end
  object GroupBox1: TGroupBox
    Left = 16
    Top = 8
    Width = 185
    Height = 201
    Caption = 'List import options'
    TabOrder = 2
    object Label1: TLabel
      Left = 8
      Top = 32
      Width = 121
      Height = 13
      Caption = 'Set gender restriction to:'
    end
    object Label2: TLabel
      Left = 8
      Top = 80
      Width = 132
      Height = 13
      Caption = 'Set subgenre restriction to:'
    end
    object Label3: TLabel
      Left = 8
      Top = 128
      Width = 124
      Height = 13
      Caption = 'Set country restriction to:'
    end
    object gender: TComboBox
      Left = 8
      Top = 48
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
      Top = 96
      Width = 169
      Height = 21
      ItemHeight = 13
      TabOrder = 1
    end
    object countryrestr: TComboBox
      Left = 8
      Top = 144
      Width = 169
      Height = 21
      ItemHeight = 13
      TabOrder = 2
    end
  end
  object Button2: TButton
    Left = 592
    Top = 216
    Width = 65
    Height = 25
    Caption = 'Cancel'
    ModalResult = 2
    TabOrder = 3
  end
end
