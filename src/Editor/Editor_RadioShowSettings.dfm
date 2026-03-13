object RadioShowSettings: TRadioShowSettings
  Left = 453
  Top = 180
  BorderIcons = []
  Caption = 'Radio Show editor'
  ClientHeight = 775
  ClientWidth = 923
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object lbl1: TLabel
    Left = 24
    Top = 8
    Width = 66
    Height = 13
    Caption = 'List of shows:'
  end
  object lbl2: TLabel
    Left = 320
    Top = 8
    Width = 31
    Height = 13
    Caption = 'Name:'
  end
  object lbl3: TLabel
    Left = 320
    Top = 63
    Width = 57
    Height = 13
    Caption = 'Description:'
  end
  object lstshows: TListBox
    Left = 24
    Top = 24
    Width = 281
    Height = 697
    ItemHeight = 13
    TabOrder = 0
    OnClick = lstshowsClick
  end
  object btn1: TButton
    Left = 16
    Top = 736
    Width = 57
    Height = 25
    Caption = 'Add'
    TabOrder = 1
    OnClick = btn1Click
  end
  object btn2: TButton
    Left = 80
    Top = 736
    Width = 65
    Height = 25
    Caption = 'Delete'
    TabOrder = 2
    OnClick = btn2Click
  end
  object btn3: TButton
    Left = 832
    Top = 744
    Width = 81
    Height = 25
    Caption = 'Close'
    ModalResult = 1
    TabOrder = 3
  end
  object edtname: TEdit
    Left = 320
    Top = 24
    Width = 593
    Height = 21
    TabOrder = 4
    OnKeyUp = edtnameKeyUp
  end
  object mmodesc: TMemo
    Left = 320
    Top = 82
    Width = 593
    Height = 103
    TabOrder = 5
    OnKeyUp = mmodescKeyUp
  end
  object grp1: TGroupBox
    Left = 320
    Top = 192
    Width = 593
    Height = 529
    Caption = 'Airing settings'
    TabOrder = 6
    object lbl4: TLabel
      Left = 24
      Top = 24
      Width = 64
      Height = 13
      Caption = 'Airing period:'
    end
    object lbl5: TLabel
      Left = 176
      Top = 24
      Width = 23
      Height = 13
      Caption = 'days'
    end
    object lbl6: TLabel
      Left = 24
      Top = 72
      Width = 65
      Height = 13
      Caption = 'First episode:'
    end
    object lbl7: TLabel
      Left = 24
      Top = 96
      Width = 64
      Height = 13
      Caption = 'Last episode:'
    end
    object lbl8: TLabel
      Left = 24
      Top = 48
      Width = 49
      Height = 13
      Caption = 'Weekday:'
    end
    object lblnumshows: TLabel
      Left = 352
      Top = 80
      Width = 153
      Height = 13
      AutoSize = False
      Caption = '<< not calculated yet >>'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object lbl10: TLabel
      Left = 272
      Top = 80
      Width = 71
      Height = 13
      Caption = 'Episode count:'
    end
    object lbl9: TLabel
      Left = 24
      Top = 120
      Width = 43
      Height = 13
      Caption = 'Channel:'
    end
    object lbl11: TLabel
      Left = 16
      Top = 192
      Width = 87
      Height = 13
      Caption = 'Episode Schedule:'
    end
    object lbl12: TLabel
      Left = 296
      Top = 192
      Width = 62
      Height = 13
      Caption = 'Episode title:'
    end
    object lbl13: TLabel
      Left = 368
      Top = 240
      Width = 80
      Height = 13
      Caption = 'Length override:'
    end
    object lbl14: TLabel
      Left = 296
      Top = 240
      Width = 41
      Height = 13
      Caption = 'Number:'
    end
    object lbl15: TLabel
      Left = 296
      Top = 288
      Width = 39
      Height = 13
      Caption = 'Airdate:'
    end
    object lbl16: TLabel
      Left = 24
      Top = 144
      Width = 74
      Height = 13
      Caption = 'Episode length:'
    end
    object lbl17: TLabel
      Left = 24
      Top = 168
      Width = 48
      Height = 13
      Caption = 'ShowUID:'
    end
    object lbl18: TLabel
      Left = 24
      Top = 400
      Width = 62
      Height = 13
      Caption = 'Valid genres:'
    end
    object lbl19: TLabel
      Left = 328
      Top = 400
      Width = 83
      Height = 13
      Caption = 'Available genres:'
    end
    object edtairperiod: TEdit
      Left = 104
      Top = 16
      Width = 65
      Height = 21
      TabOrder = 0
      OnKeyUp = edtairperiodKeyUp
    end
    object cbbweekday: TComboBox
      Left = 104
      Top = 40
      Width = 153
      Height = 21
      TabOrder = 3
      OnClick = cbbweekdayClick
      Items.Strings = (
        'Monday'
        'Tuesday'
        'Wednesday'
        'Thursday'
        'Friday'
        'Saturday'
        'Sunday')
    end
    object btn4: TButton
      Left = 296
      Top = 48
      Width = 145
      Height = 25
      Caption = 'Calculate # of episodes'
      TabOrder = 4
      OnClick = btn4Click
    end
    object edtchannel: TEdit
      Left = 104
      Top = 112
      Width = 265
      Height = 21
      TabOrder = 5
      OnKeyUp = edtchannelKeyUp
    end
    object edtdtpfirstep: TJvDateEdit
      Left = 104
      Top = 64
      Width = 152
      Height = 21
      Date = 42173.000000000000000000
      DateFormat = 'dfShort'
      ShowNullDate = False
      TabOrder = 1
      OnChange = edtdtpfirstepChange
    end
    object edtdtplastep: TJvDateEdit
      Left = 104
      Top = 88
      Width = 152
      Height = 21
      Date = 42173.000000000000000000
      DateFormat = 'dfShort'
      ShowNullDate = False
      TabOrder = 2
      OnClick = edtdtplastepClick
    end
    object lstepisodes: TListBox
      Left = 16
      Top = 208
      Width = 273
      Height = 153
      ItemHeight = 13
      TabOrder = 6
      OnClick = lstepisodesClick
    end
    object edteptitle: TEdit
      Left = 296
      Top = 208
      Width = 289
      Height = 21
      TabOrder = 7
      OnKeyUp = edteptitleKeyUp
    end
    object edtlength: TEdit
      Left = 368
      Top = 256
      Width = 81
      Height = 21
      TabOrder = 8
      OnKeyUp = edtlengthKeyUp
    end
    object edtnumber: TEdit
      Left = 296
      Top = 256
      Width = 57
      Height = 21
      TabOrder = 9
    end
    object edtairdate: TJvDateEdit
      Left = 296
      Top = 304
      Width = 153
      Height = 21
      ShowNullDate = False
      TabOrder = 10
    end
    object btn5: TButton
      Left = 16
      Top = 368
      Width = 73
      Height = 25
      Caption = 'Add'
      TabOrder = 11
      OnClick = btn5Click
    end
    object btn6: TButton
      Left = 96
      Top = 368
      Width = 81
      Height = 25
      Caption = 'Delete'
      TabOrder = 12
    end
    object edteplength: TEdit
      Left = 104
      Top = 136
      Width = 129
      Height = 21
      TabOrder = 13
      OnKeyUp = edteplengthKeyUp
    end
    object edtuid: TEdit
      Left = 104
      Top = 160
      Width = 249
      Height = 21
      TabOrder = 14
    end
    object btnGenerate: TButton
      Left = 360
      Top = 160
      Width = 113
      Height = 17
      Caption = 'Generate'
      TabOrder = 15
      OnClick = btnGenerateClick
    end
    object lstvalidgenres: TListBox
      Left = 16
      Top = 419
      Width = 265
      Height = 105
      ItemHeight = 13
      TabOrder = 16
    end
    object lstgenresavail: TListBox
      Left = 326
      Top = 419
      Width = 267
      Height = 105
      ItemHeight = 13
      TabOrder = 17
    end
    object btn7: TButton
      Left = 287
      Top = 441
      Width = 33
      Height = 25
      Caption = '<<'
      TabOrder = 18
      OnClick = btn7Click
    end
    object btn8: TButton
      Left = 287
      Top = 472
      Width = 33
      Height = 25
      Caption = '>>'
      TabOrder = 19
      OnClick = btn8Click
    end
  end
  object Button1: TButton
    Left = 840
    Top = 51
    Width = 75
    Height = 25
    Caption = 'Use Ollama'
    TabOrder = 7
    OnClick = Button1Click
  end
  object Panel1: TPanel
    Left = 464
    Top = 160
    Width = 185
    Height = 41
    TabOrder = 8
  end
end
