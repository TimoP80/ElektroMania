object Form30: TForm30
  Left = 745
  Top = 262
  BorderIcons = []
  Caption = 'Equipment Editor'
  ClientHeight = 475
  ClientWidth = 919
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
  object PageControl1: TPageControl
    Left = 8
    Top = 16
    Width = 897
    Height = 401
    ActivePage = TabSheet2
    TabOrder = 0
    object TabSheet1: TTabSheet
      Caption = 'Hardware'
      object Label1: TLabel
        Left = 16
        Top = 16
        Width = 51
        Height = 13
        Caption = 'Hardware:'
      end
      object Label2: TLabel
        Left = 384
        Top = 16
        Width = 52
        Height = 13
        Caption = 'Prototype:'
      end
      object Label3: TLabel
        Left = 384
        Top = 104
        Width = 55
        Height = 13
        Caption = 'Labeled as:'
      end
      object hwlist: TListBox
        Left = 16
        Top = 32
        Width = 361
        Height = 297
        ItemHeight = 13
        TabOrder = 0
        OnClick = hwlistClick
      end
      object hwproto: TComboBox
        Left = 384
        Top = 32
        Width = 265
        Height = 21
        TabOrder = 1
        OnClick = hwprotoClick
      end
      object hwlabeled: TEdit
        Left = 384
        Top = 120
        Width = 265
        Height = 21
        TabOrder = 2
        OnKeyUp = hwlabeledKeyUp
      end
      object GroupBox1: TGroupBox
        Left = 384
        Top = 152
        Width = 505
        Height = 201
        Caption = 'Device connections'
        TabOrder = 3
        object Label4: TLabel
          Left = 288
          Top = 32
          Width = 60
          Height = 13
          Caption = 'Source Port:'
        end
        object Label5: TLabel
          Left = 288
          Top = 88
          Width = 93
          Height = 13
          Caption = 'Destination Device:'
        end
        object Label6: TLabel
          Left = 288
          Top = 128
          Width = 81
          Height = 13
          Caption = 'Destination Port:'
        end
        object srcport: TComboBox
          Left = 288
          Top = 48
          Width = 185
          Height = 21
          TabOrder = 0
          OnClick = srcportClick
        end
        object destdevice: TComboBox
          Left = 288
          Top = 104
          Width = 185
          Height = 21
          TabOrder = 1
          OnClick = destdeviceClick
        end
        object destport: TComboBox
          Left = 288
          Top = 144
          Width = 185
          Height = 21
          TabOrder = 2
          OnClick = destportClick
        end
        object deviceconnlst: TListBox
          Left = 16
          Top = 24
          Width = 249
          Height = 137
          ItemHeight = 13
          TabOrder = 3
          OnClick = deviceconnlstClick
        end
        object Button3: TButton
          Left = 16
          Top = 168
          Width = 65
          Height = 17
          Caption = 'Add'
          TabOrder = 4
          OnClick = Button3Click
        end
        object Button4: TButton
          Left = 88
          Top = 168
          Width = 81
          Height = 17
          Caption = 'Delete'
          TabOrder = 5
          OnClick = Button4Click
        end
      end
      object Button1: TButton
        Left = 16
        Top = 336
        Width = 73
        Height = 17
        Caption = 'Add'
        TabOrder = 4
        OnClick = Button1Click
      end
      object Button2: TButton
        Left = 96
        Top = 336
        Width = 73
        Height = 17
        Caption = 'Delete'
        TabOrder = 5
        OnClick = Button2Click
      end
      object priceovrflag: TCheckBox
        Left = 384
        Top = 56
        Width = 209
        Height = 17
        Caption = 'Price override'
        TabOrder = 6
        OnClick = priceovrflagClick
      end
      object priceoverride: TEdit
        Left = 384
        Top = 80
        Width = 105
        Height = 21
        TabOrder = 7
      end
    end
    object TabSheet2: TTabSheet
      Caption = 'Sample Libraries'
      ImageIndex = 1
      object Label7: TLabel
        Left = 16
        Top = 16
        Width = 81
        Height = 13
        Caption = 'Sample Libraries:'
      end
      object Label8: TLabel
        Left = 384
        Top = 16
        Width = 37
        Height = 13
        Caption = 'Library:'
      end
      object Label9: TLabel
        Left = 384
        Top = 104
        Width = 113
        Height = 13
        AutoSize = False
        Caption = 'Name:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object libname: TLabel
        Left = 504
        Top = 104
        Width = 185
        Height = 13
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Label11: TLabel
        Left = 384
        Top = 120
        Width = 113
        Height = 13
        AutoSize = False
        Caption = 'Manufacturer:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object libmanu: TLabel
        Left = 504
        Top = 120
        Width = 185
        Height = 13
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Label13: TLabel
        Left = 384
        Top = 136
        Width = 113
        Height = 13
        AutoSize = False
        Caption = 'Price:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object libprice: TLabel
        Left = 504
        Top = 136
        Width = 185
        Height = 13
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Label15: TLabel
        Left = 384
        Top = 152
        Width = 113
        Height = 13
        AutoSize = False
        Caption = 'Size:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object libsize: TLabel
        Left = 504
        Top = 152
        Width = 185
        Height = 13
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Label17: TLabel
        Left = 384
        Top = 168
        Width = 113
        Height = 13
        AutoSize = False
        Caption = 'Format:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object libformat: TLabel
        Left = 504
        Top = 168
        Width = 185
        Height = 13
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Label10: TLabel
        Left = 384
        Top = 184
        Width = 113
        Height = 13
        AutoSize = False
        Caption = 'Description:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object libdesc: TLabel
        Left = 504
        Top = 184
        Width = 345
        Height = 153
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        WordWrap = True
      end
      object slibraries: TListBox
        Left = 16
        Top = 32
        Width = 361
        Height = 297
        ItemHeight = 13
        TabOrder = 0
        OnClick = slibrariesClick
      end
      object Button5: TButton
        Left = 16
        Top = 336
        Width = 73
        Height = 17
        Caption = 'Add'
        TabOrder = 1
        OnClick = Button5Click
      end
      object Button6: TButton
        Left = 96
        Top = 336
        Width = 73
        Height = 17
        Caption = 'Delete'
        TabOrder = 2
        OnClick = Button6Click
      end
      object sliblist: TComboBox
        Left = 384
        Top = 32
        Width = 289
        Height = 21
        Sorted = True
        TabOrder = 3
        OnClick = sliblistClick
      end
      object Edit3: TEdit
        Left = 384
        Top = 80
        Width = 137
        Height = 21
        TabOrder = 4
      end
      object CheckBox2: TCheckBox
        Left = 384
        Top = 56
        Width = 257
        Height = 17
        Caption = 'Price override'
        TabOrder = 5
      end
    end
    object TabSheet3: TTabSheet
      Caption = 'Software'
      ImageIndex = 2
      object Label14: TLabel
        Left = 16
        Top = 16
        Width = 48
        Height = 13
        Caption = 'Software:'
      end
      object ListBox4: TListBox
        Left = 16
        Top = 32
        Width = 361
        Height = 297
        ItemHeight = 13
        TabOrder = 0
      end
      object Button7: TButton
        Left = 16
        Top = 336
        Width = 73
        Height = 17
        Caption = 'Add'
        TabOrder = 1
      end
      object Button8: TButton
        Left = 96
        Top = 336
        Width = 73
        Height = 17
        Caption = 'Delete'
        TabOrder = 2
      end
    end
  end
  object Button9: TButton
    Left = 792
    Top = 424
    Width = 113
    Height = 33
    Caption = 'Close'
    ModalResult = 1
    TabOrder = 1
  end
  object dsaSkinAdapter1: TdsaSkinAdapter
    SkinData = Form1.spSkinData1
    AdapterType = dsaUseNames
    TabsBGTransparent = False
    AutoAddNames = True
    AutoAddClasses = False
    LabelSubclass.Strings = (
      'tlabel'
      'ttntlabel'
      'Label1'
      'Label2'
      'Label3'
      'Label4'
      'Label5'
      'Label6'
      'Label7'
      'Label8'
      'Label9'
      'libname'
      'Label11'
      'libmanu'
      'Label13'
      'libprice'
      'Label15'
      'libsize'
      'Label17'
      'libformat'
      'Label10'
      'libdesc'
      'Label14')
    ScrollSubclass.Strings = (
      'hwlist'
      'deviceconnlst'
      'slibraries'
      'ListBox4')
    VScrollSkinDataName = 'vscrollbar'
    HScrollSkinDataName = 'hscrollbar'
    ButtonSubclass.Strings = (
      'Button3'
      'Button4'
      'Button1'
      'Button2'
      'Button5'
      'Button6'
      'Button7'
      'Button8'
      'Button9')
    CheckBoxSubclass.Strings = (
      'priceovrflag'
      'CheckBox2')
    EditSubclass.Strings = (
      'hwlabeled'
      'priceoverride'
      'Edit3')
    ComboBoxSubclass.Strings = (
      'hwproto'
      'srcport'
      'destdevice'
      'destport'
      'sliblist')
    TabSubclass.Strings = (
      'PageControl1')
    GroupBoxSubclass.Strings = (
      'GroupBox1')
    Version = 'SkinAdapter Version 5.31'
    ButtonSkinDataName = 'resizebutton'
    SpeedButtonSkinDataName = 'resizetoolbutton'
    ButtonUseSkinSize = False
    SpeedButtonUseSkinSize = False
    PanelSkinDataName = 'panel'
    ToolBarSkinDataName = 'resizetoolpanel'
    CoolBarSkinDataName = 'panel'
    Left = 660
    Top = 64
  end
end
