object EditCharForm: TEditCharForm
  Left = 975
  Top = 359
  AutoScroll = False
  BorderIcons = []
  Caption = 'Edit character'
  ClientHeight = 600
  ClientWidth = 696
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
    Left = 8
    Top = 24
    Width = 54
    Height = 13
    Caption = 'First name:'
  end
  object Label2: TLabel
    Left = 8
    Top = 56
    Width = 53
    Height = 13
    Caption = 'Last name:'
  end
  object Label3: TLabel
    Left = 8
    Top = 88
    Width = 48
    Height = 13
    Caption = 'Birthyear:'
  end
  object Label4: TLabel
    Left = 8
    Top = 184
    Width = 37
    Height = 13
    Caption = 'Handle:'
  end
  object Label5: TLabel
    Left = 24
    Top = 344
    Width = 117
    Height = 13
    Caption = 'Location [Country/City]:'
  end
  object Label6: TLabel
    Left = 24
    Top = 424
    Width = 73
    Height = 13
    Caption = 'E-mail address:'
  end
  object Label7: TLabel
    Left = 24
    Top = 464
    Width = 61
    Height = 13
    Caption = 'Primary role:'
  end
  object Label8: TLabel
    Left = 24
    Top = 504
    Width = 76
    Height = 13
    Caption = 'Secondary role:'
  end
  object Label9: TLabel
    Left = 24
    Top = 544
    Width = 81
    Height = 13
    Caption = 'Favourite genre:'
  end
  object Label26: TLabel
    Left = 8
    Top = 152
    Width = 39
    Height = 13
    Caption = 'Gender:'
  end
  object Label13: TLabel
    Left = 216
    Top = 200
    Width = 32
    Height = 13
    Caption = 'Photo:'
  end
  object Label17: TLabel
    Left = 8
    Top = 120
    Width = 65
    Height = 13
    Caption = 'Date of Birth:'
  end
  object firstname: TEdit
    Left = 80
    Top = 16
    Width = 257
    Height = 21
    TabOrder = 0
  end
  object lastname: TEdit
    Left = 80
    Top = 48
    Width = 257
    Height = 21
    TabOrder = 1
  end
  object birthyear: TEdit
    Left = 80
    Top = 80
    Width = 89
    Height = 21
    TabOrder = 2
  end
  object handle: TEdit
    Left = 80
    Top = 176
    Width = 257
    Height = 21
    TabOrder = 3
  end
  object countrysel: TComboBox
    Left = 24
    Top = 360
    Width = 193
    Height = 21
    ItemHeight = 13
    TabOrder = 4
    OnClick = countryselClick
  end
  object citysel: TComboBox
    Left = 24
    Top = 384
    Width = 193
    Height = 21
    ItemHeight = 13
    TabOrder = 5
  end
  object email: TEdit
    Left = 112
    Top = 416
    Width = 233
    Height = 21
    TabOrder = 6
  end
  object primaryrole: TComboBox
    Left = 112
    Top = 456
    Width = 233
    Height = 21
    ItemHeight = 13
    TabOrder = 7
  end
  object secondaryrole: TComboBox
    Left = 112
    Top = 496
    Width = 233
    Height = 21
    ItemHeight = 13
    TabOrder = 8
  end
  object favgenre: TComboBox
    Left = 112
    Top = 536
    Width = 233
    Height = 21
    ItemHeight = 13
    TabOrder = 9
    OnClick = favgenreClick
  end
  object GroupBox1: TGroupBox
    Left = 352
    Top = 16
    Width = 321
    Height = 513
    Caption = 'Skills'
    TabOrder = 10
    object Label12: TLabel
      Left = 8
      Top = 24
      Width = 55
      Height = 13
      Caption = 'Turntables:'
    end
    object turntableval: TLabel
      Left = 288
      Top = 40
      Width = 7
      Height = 13
      Caption = 'X'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label14: TLabel
      Left = 8
      Top = 72
      Width = 38
      Height = 13
      Caption = 'Playing:'
    end
    object playingval: TLabel
      Left = 288
      Top = 88
      Width = 7
      Height = 13
      Caption = 'X'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label16: TLabel
      Left = 8
      Top = 120
      Width = 79
      Height = 13
      Caption = 'Stage Presence:'
    end
    object stagepresval: TLabel
      Left = 288
      Top = 136
      Width = 7
      Height = 13
      Caption = 'X'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label18: TLabel
      Left = 8
      Top = 168
      Width = 34
      Height = 13
      Caption = 'Mixing:'
    end
    object mixingval: TLabel
      Left = 288
      Top = 184
      Width = 7
      Height = 13
      Caption = 'X'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label20: TLabel
      Left = 8
      Top = 216
      Width = 56
      Height = 13
      Caption = 'Composing:'
    end
    object composingval: TLabel
      Left = 288
      Top = 232
      Width = 7
      Height = 13
      Caption = 'X'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label22: TLabel
      Left = 8
      Top = 264
      Width = 51
      Height = 13
      Caption = 'Hardware:'
    end
    object hardwareval: TLabel
      Left = 288
      Top = 280
      Width = 7
      Height = 13
      Caption = 'X'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label24: TLabel
      Left = 8
      Top = 312
      Width = 48
      Height = 13
      Caption = 'Software:'
    end
    object softwareval: TLabel
      Left = 288
      Top = 328
      Width = 7
      Height = 13
      Caption = 'X'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label27: TLabel
      Left = 8
      Top = 360
      Width = 45
      Height = 13
      Caption = 'Business:'
    end
    object businessval: TLabel
      Left = 288
      Top = 376
      Width = 7
      Height = 13
      Caption = 'X'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label15: TLabel
      Left = 8
      Top = 416
      Width = 29
      Height = 13
      Caption = 'Voice:'
    end
    object voiceval: TLabel
      Left = 288
      Top = 432
      Width = 7
      Height = 13
      Caption = 'X'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object turntables: TTrackBar
      Left = 8
      Top = 40
      Width = 273
      Height = 33
      Max = 100
      Frequency = 5
      TabOrder = 0
      ThumbLength = 15
      OnChange = turntablesChange
    end
    object playing: TTrackBar
      Left = 8
      Top = 88
      Width = 273
      Height = 33
      Max = 100
      Frequency = 5
      TabOrder = 1
      ThumbLength = 15
      OnChange = playingChange
    end
    object stagepres: TTrackBar
      Left = 8
      Top = 136
      Width = 273
      Height = 33
      Max = 100
      Frequency = 5
      TabOrder = 2
      ThumbLength = 15
      OnChange = stagepresChange
    end
    object mixing: TTrackBar
      Left = 8
      Top = 184
      Width = 273
      Height = 33
      Max = 100
      Frequency = 5
      TabOrder = 3
      ThumbLength = 15
      OnChange = mixingChange
    end
    object composing: TTrackBar
      Left = 8
      Top = 232
      Width = 273
      Height = 33
      Max = 100
      Frequency = 5
      TabOrder = 4
      ThumbLength = 15
      OnChange = composingChange
    end
    object hardware: TTrackBar
      Left = 8
      Top = 280
      Width = 273
      Height = 33
      Max = 100
      Frequency = 5
      TabOrder = 5
      ThumbLength = 15
      OnChange = hardwareChange
    end
    object software: TTrackBar
      Left = 8
      Top = 328
      Width = 273
      Height = 33
      Max = 100
      Frequency = 5
      TabOrder = 6
      ThumbLength = 15
      OnChange = softwareChange
    end
    object business: TTrackBar
      Left = 8
      Top = 376
      Width = 273
      Height = 33
      Max = 100
      Frequency = 5
      TabOrder = 7
      ThumbLength = 15
      OnChange = businessChange
    end
    object voiceskil: TTrackBar
      Left = 8
      Top = 432
      Width = 273
      Height = 33
      Max = 100
      Frequency = 5
      TabOrder = 8
      ThumbLength = 15
      OnChange = voiceskilChange
    end
  end
  object Button1: TButton
    Left = 488
    Top = 560
    Width = 97
    Height = 25
    Caption = 'OK'
    TabOrder = 11
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 592
    Top = 560
    Width = 89
    Height = 25
    Caption = 'Cancel'
    TabOrder = 12
    OnClick = Button2Click
  end
  object gendersel: TComboBox
    Left = 80
    Top = 144
    Width = 137
    Height = 21
    ItemHeight = 13
    TabOrder = 13
    OnClick = genderselClick
    Items.Strings = (
      'male'
      'female')
  end
  object Button3: TButton
    Left = 272
    Top = 80
    Width = 65
    Height = 17
    Caption = 'Generate'
    Enabled = False
    TabOrder = 14
    OnClick = Button3Click
  end
  object GroupBox2: TGroupBox
    Left = 24
    Top = 216
    Width = 185
    Height = 121
    Caption = 'Bandmember dynamics'
    TabOrder = 15
    object Label10: TLabel
      Left = 8
      Top = 28
      Width = 87
      Height = 13
      Caption = 'Member join year:'
    end
    object Label11: TLabel
      Left = 8
      Top = 84
      Width = 96
      Height = 13
      Caption = 'Member leave year:'
      Visible = False
    end
    object CheckBox1: TCheckBox
      Left = 8
      Top = 56
      Width = 113
      Height = 17
      Caption = 'Member will leave'
      TabOrder = 0
      OnClick = CheckBox1Click
    end
    object Edit1: TEdit
      Left = 112
      Top = 20
      Width = 57
      Height = 21
      TabOrder = 1
    end
    object Edit2: TEdit
      Left = 112
      Top = 80
      Width = 57
      Height = 21
      TabOrder = 2
      Visible = False
    end
  end
  object CheckBox2: TCheckBox
    Left = 24
    Top = 576
    Width = 217
    Height = 17
    Caption = 'Is the leader of this band'
    TabOrder = 16
    Visible = False
  end
  object Button4: TButton
    Left = 248
    Top = 352
    Width = 49
    Height = 25
    Caption = 'change'
    TabOrder = 17
    OnClick = Button4Click
  end
  object Panel1: TPanel
    Left = 216
    Top = 216
    Width = 129
    Height = 129
    BorderStyle = bsSingle
    Ctl3D = False
    ParentCtl3D = False
    TabOrder = 18
    object Image1: TImage
      Left = 0
      Top = 0
      Width = 127
      Height = 126
      Proportional = True
      Stretch = True
    end
  end
  object Button5: TButton
    Left = 304
    Top = 352
    Width = 41
    Height = 25
    Caption = 'clear'
    TabOrder = 19
    OnClick = Button5Click
  end
  object dateofbirth: TEdit
    Left = 80
    Top = 112
    Width = 89
    Height = 21
    TabOrder = 20
  end
  object btn1: TButton
    Left = 248
    Top = 384
    Width = 97
    Height = 25
    Caption = 'resize to 256px'
    TabOrder = 21
    OnClick = btn1Click
  end
  object OpenPictureDialog1: TOpenPictureDialog
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 128
    Top = 312
  end
  object dsaSkinAdapter1: TdsaSkinAdapter
    SkinData = Form1.spSkinData1
    AdapterType = dsaUseClasses
    TabsBGTransparent = False
    AutoAddNames = False
    AutoAddClasses = True
    LabelSubclass.Strings = (
      'tlabel'
      'ttntlabel')
    ScrollSubclass.Strings = (
      'tmemo'
      'ttntmemo'
      'tdbmemo'
      'tlistbox'
      'tdblistbox'
      'tchecklistbox'
      'ttntlistbox'
      'trichedit'
      'tdbrichedit'
      'ttreeview'
      'ttnttreeview'
      'tstringgrid'
      'tdrawgrid'
      'tadvgrid'
      'tdbadvgrid'
      'trichview'
      'trichviewedit'
      'tdbrichviewedit'
      'tdbrichview'
      'tprofgrid'
      'twwgrid'
      'twwdbgrid'
      'tdbgrid'
      'tdbgridex'
      'tscrollbox'
      'ttntdbrichedit'
      'ttntdbmemo'
      'tvirtualtreeview'
      'tvirtualstringtree'
      'tvirtualdrawtree')
    VScrollSkinDataName = 'vscrollbar'
    HScrollSkinDataName = 'hscrollbar'
    ButtonSubclass.Strings = (
      'tbutton'
      'ttntbutton'
      'tbitbtn'
      'ttntbitbtn')
    SpeedButtonSubclass.Strings = (
      'tspeedbutton'
      'ttntspeedbutton')
    CheckBoxSubclass.Strings = (
      'tcheckbox'
      'ttntcheckbox'
      'tdbcheckbox'
      'ttntdbcheckbox'
      'twwcheckbox')
    RadioButtonSubclass.Strings = (
      'tradiobutton'
      'ttntradiobutton')
    UpDownSubclass.Strings = (
      'tupdown'
      'ttntupdown')
    EditSubclass.Strings = (
      'tedit'
      'tdbedit'
      'ttntedit'
      'ttntdbedit'
      'tspinedit'
      'ttntspinedit')
    DateTimeSubclass.Strings = (
      'tdatetimepicker')
    ComboBoxSubclass.Strings = (
      'tcombobox'
      'ttntcombobox'
      'tdbcombobox'
      'ttntdbcombobox'
      'tdblookupcombobox')
    ListViewSubclass.Strings = (
      'tlistview'
      'ttntlistview')
    TabSubclass.Strings = (
      'tpagecontrol'
      'ttabcontrol'
      'ttntpagecontrol'
      'ttnttabcontrol')
    GroupBoxSubclass.Strings = (
      'tgroupbox'
      'ttntgroupbox'
      'tradiogroup'
      'tdbradiogroup'
      'ttntradiogroup'
      'ttntdbradiogroup')
    PanelSubclass.Strings = (
      'tpanel'
      'ttntpanel')
    ToolBarSubclass.Strings = (
      'ttoolbar'
      'ttnttoolbar')
    CoolBarSubclass.Strings = (
      'tcoolbar')
    ProgressBarSubclass.Strings = (
      'tprogressbar')
    TrackBarSubclass.Strings = (
      'ttrackbar')
    StatusBarSubclass.Strings = (
      'tstatusbar'
      'ttntstatusbar')
    Version = 'SkinAdapter Version 5.10'
    ButtonSkinDataName = 'resizebutton'
    SpeedButtonSkinDataName = 'resizetoolbutton'
    ButtonUseSkinSize = False
    SpeedButtonUseSkinSize = False
    PanelSkinDataName = 'panel'
    ToolBarSkinDataName = 'resizetoolpanel'
    CoolBarSkinDataName = 'panel'
    Left = 208
    Top = 32
  end
end
