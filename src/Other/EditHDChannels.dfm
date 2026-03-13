object HDChannelsEditor: THDChannelsEditor
  Left = 681
  Top = 547
  AutoScroll = False
  BorderIcons = []
  Caption = 'Edit harddrives'
  ClientHeight = 365
  ClientWidth = 983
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
    Width = 104
    Height = 13
    Caption = 'List of hard drives:'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label2: TLabel
    Left = 560
    Top = 80
    Width = 100
    Height = 13
    Caption = 'Hard drive model:'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label3: TLabel
    Left = 560
    Top = 40
    Width = 104
    Height = 13
    Caption = 'Channel Interface:'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label4: TLabel
    Left = 560
    Top = 128
    Width = 71
    Height = 13
    Caption = 'HD Capacity:'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object hdcapacity: TLabel
    Left = 560
    Top = 144
    Width = 193
    Height = 13
    AutoSize = False
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
  end
  object Label5: TLabel
    Left = 560
    Top = 280
    Width = 83
    Height = 13
    Caption = 'Total capacity:'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object totalcapacity: TLabel
    Left = 560
    Top = 296
    Width = 233
    Height = 17
    AutoSize = False
  end
  object hdlist: TListView
    Left = 16
    Top = 40
    Width = 529
    Height = 281
    Columns = <
      item
        Caption = 'Channel #'
        Width = 75
      end
      item
        Caption = 'Interface'
        Width = 120
      end
      item
        Caption = 'Hard drive model'
        Width = 250
      end
      item
        Caption = 'Capacity'
        Width = 80
      end>
    GridLines = True
    RowSelect = True
    TabOrder = 0
    ViewStyle = vsReport
    OnClick = hdlistClick
  end
  object Button1: TButton
    Left = 16
    Top = 328
    Width = 113
    Height = 25
    Caption = 'Add hard drive'
    TabOrder = 1
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 136
    Top = 328
    Width = 121
    Height = 25
    Caption = 'Delete hard drive'
    TabOrder = 2
    OnClick = Button2Click
  end
  object hdmodel: TComboBox
    Left = 560
    Top = 96
    Width = 345
    Height = 21
    ItemHeight = 13
    TabOrder = 3
    OnClick = hdmodelClick
  end
  object hdintf: TComboBox
    Left = 560
    Top = 56
    Width = 345
    Height = 21
    ItemHeight = 13
    TabOrder = 4
    OnClick = hdintfClick
    Items.Strings = (
      'IDE'
      'SCSI'
      'SATA'
      'SATA2'
      'SATA3'
      'USB'
      'FireWire'
      'M.2'
      'NVME')
  end
  object Button3: TButton
    Left = 856
    Top = 328
    Width = 113
    Height = 25
    Caption = 'Close'
    ModalResult = 1
    TabOrder = 5
  end
  object dsaSkinAdapter1: TdsaSkinAdapter
    SkinData = Form1.spSkinData1
    AdapterType = dsaUseNames
    TabsBGTransparent = False
    AutoAddNames = False
    AutoAddClasses = False
    VScrollSkinDataName = 'vscrollbar'
    HScrollSkinDataName = 'hscrollbar'
    Version = 'SkinAdapter Version 5.10'
    ButtonSkinDataName = 'resizebutton'
    SpeedButtonSkinDataName = 'resizetoolbutton'
    ButtonUseSkinSize = False
    SpeedButtonUseSkinSize = False
    PanelSkinDataName = 'panel'
    ToolBarSkinDataName = 'resizetoolpanel'
    CoolBarSkinDataName = 'panel'
    Left = 376
    Top = 160
  end
end
