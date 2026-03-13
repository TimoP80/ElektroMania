object Form16: TForm16
  Left = 787
  Top = 118
  BorderIcons = []
  Caption = 'Biography Editor'
  ClientHeight = 832
  ClientWidth = 802
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 16
    Top = 8
    Width = 104
    Height = 13
    Caption = 'Band Biography Text:'
  end
  object Label2: TLabel
    Left = 416
    Top = 8
    Width = 113
    Height = 13
    Caption = 'Individual member bios:'
  end
  object Label3: TLabel
    Left = 416
    Top = 208
    Width = 41
    Height = 13
    Caption = 'Bio text:'
  end
  object Label4: TLabel
    Left = 16
    Top = 424
    Width = 64
    Height = 13
    Caption = 'Alias profiles:'
  end
  object Label5: TLabel
    Left = 424
    Top = 552
    Width = 57
    Height = 13
    Caption = 'Profile text:'
  end
  object Memo1: TMemo
    Left = 16
    Top = 24
    Width = 393
    Height = 353
    PopupMenu = BioContextMenu
    TabOrder = 0
    OnKeyUp = Memo1KeyUp
  end
  object ListBox1: TListBox
    Left = 415
    Top = 25
    Width = 369
    Height = 177
    ItemHeight = 13
    TabOrder = 1
    OnClick = ListBox1Click
  end
  object Memo2: TMemo
    Left = 416
    Top = 224
    Width = 369
    Height = 177
    TabOrder = 2
    OnKeyUp = Memo2KeyUp
  end
  object Button1: TButton
    Left = 680
    Top = 784
    Width = 89
    Height = 25
    Caption = 'Close'
    TabOrder = 3
    OnClick = Button1Click
  end
  object aliaslist: TListBox
    Left = 16
    Top = 440
    Width = 393
    Height = 329
    ItemHeight = 13
    TabOrder = 4
    OnClick = aliaslistClick
    OnKeyDown = aliaslistKeyDown
    OnMouseDown = aliaslistMouseDown
  end
  object GroupBox1: TGroupBox
    Left = 424
    Top = 440
    Width = 361
    Height = 105
    Caption = 'Alias details:'
    TabOrder = 5
    object Label6: TLabel
      Left = 16
      Top = 24
      Width = 129
      Height = 13
      AutoSize = False
      Caption = 'Group:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label7: TLabel
      Left = 16
      Top = 40
      Width = 129
      Height = 13
      AutoSize = False
      Caption = 'Genre:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label8: TLabel
      Left = 16
      Top = 56
      Width = 129
      Height = 13
      AutoSize = False
      Caption = 'Hide members in title:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label9: TLabel
      Left = 16
      Top = 72
      Width = 121
      Height = 13
      AutoSize = False
      Caption = 'Members:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object isGroup: TLabel
      Left = 152
      Top = 24
      Width = 193
      Height = 17
      AutoSize = False
    end
    object aGenre: TLabel
      Left = 152
      Top = 40
      Width = 193
      Height = 17
      AutoSize = False
    end
    object hideMembers: TLabel
      Left = 152
      Top = 56
      Width = 193
      Height = 17
      AutoSize = False
    end
    object grpMembers: TLabel
      Left = 152
      Top = 72
      Width = 193
      Height = 17
      AutoSize = False
    end
  end
  object aliasbio: TMemo
    Left = 424
    Top = 568
    Width = 361
    Height = 201
    TabOrder = 6
    OnKeyUp = aliasbioKeyUp
  end
  object Button2: TButton
    Left = 312
    Top = 784
    Width = 97
    Height = 33
    Caption = 'Preview Mode'
    TabOrder = 7
    OnClick = Button2Click
  end
  object Button3: TButton
    Left = 8
    Top = 383
    Width = 177
    Height = 25
    Caption = 'Generate bio using Ollama AI'
    TabOrder = 8
    OnClick = Button3Click
  end
  object Button4: TButton
    Left = 415
    Top = 409
    Width = 210
    Height = 25
    Caption = 'Generate Personal Bio using Ollama'
    TabOrder = 9
    OnClick = Button4Click
  end
  object Button5: TButton
    Left = 288
    Top = 384
    Width = 121
    Height = 25
    Caption = 'Convert ** to HTML'
    TabOrder = 10
    OnClick = Button5Click
  end
  object PopupMenu1: TPopupMenu
    Left = 320
    Top = 232
    object InsertTextMacro1: TMenuItem
      Caption = 'Insert Text Macro'
      object MemberFirstName1: TMenuItem
        Caption = 'MemberFirstName'
      end
      object MemberLastName1: TMenuItem
        Caption = 'MemberLastName'
      end
      object MemberAlias1: TMenuItem
        Caption = 'MemberAlias'
      end
      object MemberBirthDate1: TMenuItem
        Caption = 'MemberBirthDate'
      end
      object MemberCity1: TMenuItem
        Caption = 'MemberCity'
      end
      object MemberCountry1: TMenuItem
        Caption = 'MemberCountry'
      end
      object ListBandMembers1: TMenuItem
        Caption = 'ListBandMembers'
      end
      object AgeCalc1: TMenuItem
        Caption = 'AgeCalc'
      end
      object BandName1: TMenuItem
        Caption = 'BandName'
      end
    end
  end
  object spSkinTextDialog1: TForm
    Left = 272
    Top = 544
    ClientWidth = 350
    ClientHeight = 200
    Caption = 'Input text'
    TabOrder = 8
    Visible = False
  end
  object BioContextMenu: TPopupMenu
    Left = 248
    Top = 320
    object Wraparoundptag1: TMenuItem
      Caption = 'Wrap around <p> tag'
      OnClick = Wraparoundptag1Click
    end
  end
end
