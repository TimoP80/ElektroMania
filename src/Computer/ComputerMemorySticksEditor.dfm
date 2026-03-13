object MemSlotEditor: TMemSlotEditor
  Left = 941
  Top = 430
  BorderIcons = []
  Caption = 'Edit Memory slots'
  ClientHeight = 283
  ClientWidth = 749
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
    Width = 101
    Height = 13
    Caption = 'Memory bank list:'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label2: TLabel
    Left = 416
    Top = 56
    Width = 118
    Height = 13
    Caption = 'Memory stick model:'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label3: TLabel
    Left = 416
    Top = 216
    Width = 134
    Height = 13
    Caption = 'Total memory installed:'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object TotalMemcount: TLabel
    Left = 560
    Top = 216
    Width = 137
    Height = 13
    AutoSize = False
    Caption = '0 mb'
  end
  object MemorySlots: TListView
    Left = 16
    Top = 32
    Width = 385
    Height = 193
    Columns = <
      item
        Caption = 'Slot #'
      end
      item
        Caption = 'Memory installed?'
        Width = 100
      end
      item
        Caption = 'Memory stick model'
        Width = 231
      end>
    GridLines = True
    RowSelect = True
    TabOrder = 0
    ViewStyle = vsReport
    OnClick = MemorySlotsClick
  end
  object memstickmodel: TComboBox
    Left = 416
    Top = 72
    Width = 305
    Height = 21
    TabOrder = 1
    OnClick = memstickmodelClick
  end
  object Button1: TButton
    Left = 344
    Top = 240
    Width = 145
    Height = 33
    Caption = 'Close'
    ModalResult = 1
    TabOrder = 2
  end
  object dsaSkinAdapter1: TdsaSkinAdapter
    SkinData = Form1.spSkinData1
    AdapterType = dsaUseNames
    TabsBGTransparent = False
    AutoAddNames = True
    AutoAddClasses = False
    LabelSubclass.Strings = (
      'Label1'
      'Label2'
      'Label3'
      'TotalMemcount')
    VScrollSkinDataName = 'vscrollbar'
    HScrollSkinDataName = 'hscrollbar'
    ButtonSubclass.Strings = (
      'Button1')
    ComboBoxSubclass.Strings = (
      'memstickmodel')
    ListViewSubclass.Strings = (
      'MemorySlots')
    Version = 'SkinAdapter Version 5.31'
    ButtonSkinDataName = 'resizebutton'
    SpeedButtonSkinDataName = 'resizetoolbutton'
    ButtonUseSkinSize = False
    SpeedButtonUseSkinSize = False
    PanelSkinDataName = 'panel'
    ToolBarSkinDataName = 'resizetoolpanel'
    CoolBarSkinDataName = 'panel'
    Left = 264
    Top = 176
  end
end
