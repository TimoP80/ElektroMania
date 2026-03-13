object Form2: TForm2
  Left = 182
  Top = 130
  Width = 698
  Height = 534
  Caption = 'Create character'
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
    Top = 24
    Width = 54
    Height = 13
    Caption = 'First name:'
  end
  object Label2: TLabel
    Left = 16
    Top = 56
    Width = 53
    Height = 13
    Caption = 'Last name:'
  end
  object Label3: TLabel
    Left = 16
    Top = 88
    Width = 23
    Height = 13
    Caption = 'Age:'
  end
  object Label4: TLabel
    Left = 16
    Top = 152
    Width = 37
    Height = 13
    Caption = 'Handle:'
  end
  object Label5: TLabel
    Left = 16
    Top = 192
    Width = 107
    Height = 13
    Caption = 'Starting Country/City:'
  end
  object Label6: TLabel
    Left = 16
    Top = 256
    Width = 73
    Height = 13
    Caption = 'E-mail address:'
  end
  object Label7: TLabel
    Left = 16
    Top = 296
    Width = 61
    Height = 13
    Caption = 'Primary role:'
  end
  object Label8: TLabel
    Left = 16
    Top = 336
    Width = 76
    Height = 13
    Caption = 'Secondary role:'
  end
  object Label9: TLabel
    Left = 16
    Top = 384
    Width = 81
    Height = 13
    Caption = 'Favourite genre:'
  end
  object Label10: TLabel
    Left = 360
    Top = 440
    Width = 72
    Height = 13
    Caption = 'Skill points left:'
  end
  object Label11: TLabel
    Left = 448
    Top = 440
    Width = 18
    Height = 13
    Caption = '##'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label26: TLabel
    Left = 16
    Top = 120
    Width = 39
    Height = 13
    Caption = 'Gender:'
  end
  object Label29: TLabel
    Left = 16
    Top = 424
    Width = 81
    Height = 13
    Caption = 'Name of project:'
  end
  object Edit1: TEdit
    Left = 80
    Top = 16
    Width = 257
    Height = 21
    TabOrder = 0
  end
  object Edit2: TEdit
    Left = 80
    Top = 48
    Width = 257
    Height = 21
    TabOrder = 1
  end
  object Edit3: TEdit
    Left = 80
    Top = 80
    Width = 65
    Height = 21
    TabOrder = 2
  end
  object Edit4: TEdit
    Left = 80
    Top = 144
    Width = 257
    Height = 21
    TabOrder = 3
  end
  object ComboBox1: TComboBox
    Left = 144
    Top = 184
    Width = 193
    Height = 21
    ItemHeight = 13
    TabOrder = 4
    OnClick = ComboBox1Click
  end
  object ComboBox2: TComboBox
    Left = 144
    Top = 216
    Width = 193
    Height = 21
    ItemHeight = 13
    TabOrder = 5
  end
  object Edit5: TEdit
    Left = 104
    Top = 248
    Width = 233
    Height = 21
    TabOrder = 6
  end
  object ComboBox3: TComboBox
    Left = 104
    Top = 288
    Width = 233
    Height = 21
    ItemHeight = 13
    TabOrder = 7
  end
  object ComboBox4: TComboBox
    Left = 104
    Top = 328
    Width = 233
    Height = 21
    ItemHeight = 13
    TabOrder = 8
  end
  object ComboBox5: TComboBox
    Left = 104
    Top = 376
    Width = 233
    Height = 21
    ItemHeight = 13
    TabOrder = 9
    OnClick = ComboBox5Click
  end
  object GroupBox1: TGroupBox
    Left = 360
    Top = 16
    Width = 321
    Height = 417
    Caption = 'Skills'
    TabOrder = 10
    object Label12: TLabel
      Left = 8
      Top = 24
      Width = 55
      Height = 13
      Caption = 'Turntables:'
    end
    object turntableval: TLabel
      Left = 288
      Top = 40
      Width = 7
      Height = 13
      Caption = 'X'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label14: TLabel
      Left = 8
      Top = 72
      Width = 38
      Height = 13
      Caption = 'Playing:'
    end
    object playingval: TLabel
      Left = 288
      Top = 88
      Width = 7
      Height = 13
      Caption = 'X'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label16: TLabel
      Left = 8
      Top = 120
      Width = 79
      Height = 13
      Caption = 'Stage Presence:'
    end
    object stagepresval: TLabel
      Left = 288
      Top = 136
      Width = 7
      Height = 13
      Caption = 'X'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label18: TLabel
      Left = 8
      Top = 168
      Width = 34
      Height = 13
      Caption = 'Mixing:'
    end
    object mixingval: TLabel
      Left = 288
      Top = 184
      Width = 7
      Height = 13
      Caption = 'X'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label20: TLabel
      Left = 8
      Top = 216
      Width = 56
      Height = 13
      Caption = 'Composing:'
    end
    object composingval: TLabel
      Left = 288
      Top = 232
      Width = 7
      Height = 13
      Caption = 'X'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label22: TLabel
      Left = 8
      Top = 264
      Width = 51
      Height = 13
      Caption = 'Hardware:'
    end
    object hardwareval: TLabel
      Left = 288
      Top = 280
      Width = 7
      Height = 13
      Caption = 'X'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label24: TLabel
      Left = 8
      Top = 312
      Width = 48
      Height = 13
      Caption = 'Software:'
    end
    object softwareval: TLabel
      Left = 288
      Top = 328
      Width = 7
      Height = 13
      Caption = 'X'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label27: TLabel
      Left = 8
      Top = 360
      Width = 45
      Height = 13
      Caption = 'Business:'
    end
    object businessval: TLabel
      Left = 288
      Top = 376
      Width = 7
      Height = 13
      Caption = 'X'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object turntables: TTrackBar
      Left = 8
      Top = 40
      Width = 273
      Height = 33
      Max = 100
      Frequency = 5
      TabOrder = 0
      ThumbLength = 15
    end
    object playing: TTrackBar
      Left = 8
      Top = 88
      Width = 273
      Height = 33
      Max = 100
      Frequency = 5
      TabOrder = 1
      ThumbLength = 15
    end
    object stagepres: TTrackBar
      Left = 8
      Top = 136
      Width = 273
      Height = 33
      Max = 100
      Frequency = 5
      TabOrder = 2
      ThumbLength = 15
    end
    object mixing: TTrackBar
      Left = 8
      Top = 184
      Width = 273
      Height = 33
      Max = 100
      Frequency = 5
      TabOrder = 3
      ThumbLength = 15
    end
    object composing: TTrackBar
      Left = 8
      Top = 232
      Width = 273
      Height = 33
      Max = 100
      Frequency = 5
      TabOrder = 4
      ThumbLength = 15
    end
    object hardware: TTrackBar
      Left = 8
      Top = 280
      Width = 273
      Height = 33
      Max = 100
      Frequency = 5
      TabOrder = 5
      ThumbLength = 15
    end
    object software: TTrackBar
      Left = 8
      Top = 328
      Width = 273
      Height = 33
      Max = 100
      Frequency = 5
      TabOrder = 6
      ThumbLength = 15
    end
    object business: TTrackBar
      Left = 8
      Top = 376
      Width = 273
      Height = 33
      Max = 100
      Frequency = 5
      TabOrder = 7
      ThumbLength = 15
    end
  end
  object Button1: TButton
    Left = 488
    Top = 464
    Width = 97
    Height = 25
    Caption = 'OK'
    TabOrder = 11
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 592
    Top = 464
    Width = 89
    Height = 25
    Caption = 'Cancel'
    TabOrder = 12
    OnClick = Button2Click
  end
  object ComboBox6: TComboBox
    Left = 80
    Top = 112
    Width = 137
    Height = 21
    ItemHeight = 13
    TabOrder = 13
    OnClick = ComboBox6Click
    Items.Strings = (
      'Male'
      'Female')
  end
  object Edit6: TEdit
    Left = 16
    Top = 440
    Width = 321
    Height = 21
    TabOrder = 14
  end
  object Button3: TButton
    Left = 272
    Top = 80
    Width = 65
    Height = 17
    Caption = 'Generate'
    Enabled = False
    TabOrder = 15
    OnClick = Button3Click
  end
end
