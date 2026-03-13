object Form12: TForm12
  Left = 1153
  Top = 634
  Width = 527
  Height = 256
  Caption = 'Set song collaborators'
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
    Width = 79
    Height = 13
    Caption = 'Collaborator list:'
  end
  object Label2: TLabel
    Left = 288
    Top = 16
    Width = 53
    Height = 13
    Caption = 'Artist pool:'
  end
  object ListBox1: TListBox
    Left = 16
    Top = 32
    Width = 257
    Height = 161
    ItemHeight = 13
    TabOrder = 0
    OnClick = ListBox1Click
  end
  object Button1: TButton
    Left = 16
    Top = 200
    Width = 73
    Height = 17
    Caption = 'Add'
    TabOrder = 1
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 96
    Top = 200
    Width = 81
    Height = 17
    Caption = 'Delete'
    TabOrder = 2
    OnClick = Button2Click
  end
  object Button3: TButton
    Left = 432
    Top = 200
    Width = 81
    Height = 17
    Caption = 'Close'
    ModalResult = 1
    TabOrder = 3
  end
  object ComboBox1: TComboBox
    Left = 288
    Top = 32
    Width = 225
    Height = 21
    ItemHeight = 13
    TabOrder = 4
    OnClick = ComboBox1Click
  end
  object GroupBox1: TGroupBox
    Left = 280
    Top = 64
    Width = 233
    Height = 129
    Caption = 'Info'
    TabOrder = 5
    object artistgenre: TLabel
      Left = 8
      Top = 40
      Width = 217
      Height = 13
      AutoSize = False
    end
    object membercnt: TLabel
      Left = 8
      Top = 16
      Width = 217
      Height = 17
      AutoSize = False
    end
    object memberlist: TMemo
      Left = 8
      Top = 64
      Width = 217
      Height = 57
      BorderStyle = bsNone
      Color = clMenuBar
      Ctl3D = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -9
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentCtl3D = False
      ParentFont = False
      TabOrder = 0
    end
  end
end
