object Form13: TForm13
  Left = 1143
  Top = 712
  Width = 537
  Height = 298
  Caption = 'Digital file formats'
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
    Top = 32
    Width = 71
    Height = 13
    Caption = 'File format list:'
  end
  object Label2: TLabel
    Left = 264
    Top = 40
    Width = 89
    Height = 13
    Caption = ' Descriptive name:'
  end
  object Label3: TLabel
    Left = 264
    Top = 88
    Width = 83
    Height = 13
    Caption = 'Bytes per second'
  end
  object Label4: TLabel
    Left = 368
    Top = 88
    Width = 32
    Height = 13
    Caption = 'Bitrate'
  end
  object Label5: TLabel
    Left = 264
    Top = 128
    Width = 47
    Height = 13
    Caption = 'Bit depth:'
  end
  object Label6: TLabel
    Left = 368
    Top = 128
    Width = 61
    Height = 13
    Caption = 'Sample rate:'
  end
  object Label7: TLabel
    Left = 16
    Top = 8
    Width = 481
    Height = 13
    AutoSize = False
    Caption = 'Editing: '
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Bevel1: TBevel
    Left = 8
    Top = 192
    Width = 489
    Height = 17
    Shape = bsBottomLine
  end
  object Bevel2: TBevel
    Left = 8
    Top = 24
    Width = 489
    Height = 17
    Shape = bsTopLine
  end
  object Label9: TLabel
    Left = 264
    Top = 176
    Width = 131
    Height = 13
    Caption = 'Example size, 4 minute clip:'
  end
  object example: TLabel
    Left = 264
    Top = 192
    Width = 233
    Height = 13
    AutoSize = False
    Caption = '0 bytes'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Bitratelist: TListBox
    Left = 16
    Top = 48
    Width = 233
    Height = 145
    ItemHeight = 13
    TabOrder = 0
    OnClick = BitratelistClick
  end
  object descname: TEdit
    Left = 264
    Top = 56
    Width = 233
    Height = 21
    TabOrder = 1
    OnKeyUp = descnameKeyUp
  end
  object bps: TEdit
    Left = 264
    Top = 104
    Width = 97
    Height = 21
    TabOrder = 2
    OnKeyUp = bpsKeyUp
  end
  object bitrate: TEdit
    Left = 368
    Top = 104
    Width = 129
    Height = 21
    TabOrder = 3
    OnKeyUp = bitrateKeyUp
  end
  object bitdepth: TComboBox
    Left = 264
    Top = 144
    Width = 97
    Height = 21
    ItemHeight = 13
    ItemIndex = 0
    TabOrder = 4
    Text = '16'
    Items.Strings = (
      '16'
      '24'
      '32')
  end
  object samplerate: TEdit
    Left = 368
    Top = 144
    Width = 129
    Height = 21
    TabOrder = 5
    OnKeyUp = samplerateKeyUp
  end
  object Button1: TButton
    Left = 416
    Top = 224
    Width = 81
    Height = 17
    Caption = 'Close'
    ModalResult = 1
    TabOrder = 6
  end
  object Button2: TButton
    Left = 16
    Top = 224
    Width = 57
    Height = 17
    Caption = 'Add'
    TabOrder = 7
    OnClick = Button2Click
  end
  object Button3: TButton
    Left = 80
    Top = 224
    Width = 73
    Height = 17
    Caption = 'Delete'
    TabOrder = 8
    OnClick = Button3Click
  end
end
