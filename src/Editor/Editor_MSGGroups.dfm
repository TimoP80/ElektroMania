object MSGGroupsEditor: TMSGGroupsEditor
  Left = 860
  Top = 187
  Width = 975
  Height = 411
  Caption = 'Message group editor'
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
    Width = 67
    Height = 13
    Caption = 'Editing group:'
  end
  object groupname: TLabel
    Left = 83
    Top = 16
    Width = 446
    Height = 13
    AutoSize = False
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label3: TLabel
    Left = 8
    Top = 40
    Width = 83
    Height = 13
    Caption = 'List of messages:'
  end
  object Label4: TLabel
    Left = 640
    Top = 40
    Width = 86
    Height = 13
    Caption = 'Message content:'
  end
  object msglist: TListBox
    Left = 8
    Top = 56
    Width = 617
    Height = 273
    ItemHeight = 13
    TabOrder = 0
    OnClick = msglistClick
  end
  object msgtext: TMemo
    Left = 640
    Top = 56
    Width = 313
    Height = 273
    TabOrder = 1
    OnChange = msgtextChange
  end
  object Button1: TButton
    Left = 744
    Top = 336
    Width = 97
    Height = 33
    Caption = 'Save data'
    ModalResult = 1
    TabOrder = 2
  end
  object Button2: TButton
    Left = 856
    Top = 336
    Width = 97
    Height = 33
    Caption = 'Cancel'
    ModalResult = 2
    TabOrder = 3
  end
  object Button3: TButton
    Left = 16
    Top = 336
    Width = 89
    Height = 33
    Caption = 'Add'
    TabOrder = 4
    OnClick = Button3Click
  end
  object Button4: TButton
    Left = 112
    Top = 336
    Width = 89
    Height = 33
    Caption = 'Delete'
    TabOrder = 5
    OnClick = Button4Click
  end
end
