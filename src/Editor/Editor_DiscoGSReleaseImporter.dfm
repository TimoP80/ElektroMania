object DiscoGSReleaseImporter: TDiscoGSReleaseImporter
  Left = 812
  Top = 169
  BorderIcons = []
  Caption = 'DiscoGSReleaseImporter'
  ClientHeight = 785
  ClientWidth = 852
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 16
    Top = 16
    Width = 255
    Height = 13
    Caption = 'Type release URL here: (Auto conversion to XML link)'
  end
  object Label3: TLabel
    Left = 24
    Top = 376
    Width = 39
    Height = 13
    Caption = 'Images:'
  end
  object Label4: TLabel
    Left = 448
    Top = 376
    Width = 38
    Height = 13
    Caption = 'Preview'
  end
  object Image1: TImage
    Left = 448
    Top = 397
    Width = 393
    Height = 337
    Center = True
    Proportional = True
    Stretch = True
  end
  object Edit1: TEdit
    Left = 16
    Top = 40
    Width = 673
    Height = 21
    TabOrder = 0
  end
  object Button1: TButton
    Left = 720
    Top = 40
    Width = 121
    Height = 25
    Caption = 'Load data'
    TabOrder = 1
    OnClick = Button1Click
  end
  object Memo1: TMemo
    Left = 8
    Top = 71
    Width = 817
    Height = 289
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -9
    Font.Name = 'Lucida Console'
    Font.Style = []
    ParentFont = False
    ScrollBars = ssBoth
    TabOrder = 2
  end
  object Button2: TButton
    Left = 616
    Top = 744
    Width = 105
    Height = 25
    Caption = 'OK'
    ModalResult = 1
    TabOrder = 3
    OnClick = Button2Click
  end
  object Button3: TButton
    Left = 736
    Top = 744
    Width = 105
    Height = 25
    Caption = 'Cancel'
    ModalResult = 2
    TabOrder = 4
  end
  object CheckListBox1: TCheckListBox
    Left = 24
    Top = 392
    Width = 401
    Height = 345
    ItemHeight = 13
    TabOrder = 5
    OnClick = CheckListBox1Click
  end
  object dsaSkinAdapter1: TdsaSkinAdapter
    SkinData = Form1.spSkinData1
    AdapterType = dsaUseNames
    TabsBGTransparent = False
    AutoAddNames = True
    AutoAddClasses = False
    LabelSubclass.Strings = (
      'Label1'
      'Label3'
      'Label4'
      'Label1'
      'Label3'
      'Label4')
    ScrollSubclass.Strings = (
      'Memo1'
      'CheckListBox1')
    VScrollSkinDataName = 'vscrollbar'
    HScrollSkinDataName = 'hscrollbar'
    ButtonSubclass.Strings = (
      'Button1'
      'Button2'
      'Button3')
    EditSubclass.Strings = (
      'Edit1')
    Version = 'SkinAdapter Version 5.31'
    ButtonSkinDataName = 'resizebutton'
    SpeedButtonSkinDataName = 'resizetoolbutton'
    ButtonUseSkinSize = True
    SpeedButtonUseSkinSize = False
    PanelSkinDataName = 'panel'
    ToolBarSkinDataName = 'resizetoolpanel'
    CoolBarSkinDataName = 'panel'
    Left = 400
    Top = 64
  end
end
