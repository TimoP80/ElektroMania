object DiscoGSNewImporter: TDiscoGSNewImporter
  Left = 0
  Top = 0
  BorderIcons = []
  Caption = 'Import DiscoGS Data'
  ClientHeight = 411
  ClientWidth = 852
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
    Left = 32
    Top = 64
    Width = 47
    Height = 13
    Caption = 'Releases:'
  end
  object Button1: TButton
    Left = 32
    Top = 24
    Width = 75
    Height = 25
    Caption = 'Load DAT file'
    TabOrder = 0
    OnClick = Button1Click
  end
  object dgreleaselist: TListBox
    Left = 32
    Top = 83
    Width = 812
    Height = 286
    ItemHeight = 13
    TabOrder = 1
  end
  object Button2: TButton
    Left = 688
    Top = 375
    Width = 75
    Height = 25
    Caption = 'OK'
    TabOrder = 2
  end
  object Button3: TButton
    Left = 769
    Top = 375
    Width = 75
    Height = 25
    Caption = 'Cancel'
    TabOrder = 3
  end
  object OpenDialog1: TOpenDialog
    Filter = 'Dat files (*.dat)|*.dat'
    Left = 584
    Top = 256
  end
  object dsaSkinAdapter1: TdsaSkinAdapter
    SkinData = Form1.spSkinData1
    AdapterType = dsaUseNames
    TabsBGTransparent = False
    AutoAddNames = True
    AutoAddClasses = False
    LabelSubclass.Strings = (
      'Label1'
      'Label1')
    ScrollSubclass.Strings = (
      'ListBox1')
    VScrollSkinDataName = 'vscrollbar'
    HScrollSkinDataName = 'hscrollbar'
    ButtonSubclass.Strings = (
      'Button1'
      'Button2'
      'Button3')
    Version = 'SkinAdapter Version 5.31'
    ButtonSkinDataName = 'resizebutton'
    SpeedButtonSkinDataName = 'resizetoolbutton'
    ButtonUseSkinSize = False
    SpeedButtonUseSkinSize = False
    PanelSkinDataName = 'panel'
    ToolBarSkinDataName = 'resizetoolpanel'
    CoolBarSkinDataName = 'panel'
    Left = 344
    Top = 248
  end
end
