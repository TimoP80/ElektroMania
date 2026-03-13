object DiscoGSMassImporter: TDiscoGSMassImporter
  Left = 392
  Top = 190
  BorderIcons = []
  Caption = 'DiscoGS Mass Artist Importer'
  ClientHeight = 664
  ClientWidth = 1130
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
    Top = 8
    Width = 90
    Height = 13
    Caption = 'Copy && Paste box:'
  end
  object Label2: TLabel
    Left = 704
    Top = 8
    Width = 103
    Height = 13
    Caption = 'Artist import indicator'
  end
  object Label3: TLabel
    Left = 16
    Top = 408
    Width = 56
    Height = 13
    Caption = 'Import Log:'
  end
  object Button1: TButton
    Left = 984
    Top = 632
    Width = 113
    Height = 25
    Caption = 'Close dialog'
    ModalResult = 1
    TabOrder = 0
  end
  object ArtistList: TMemo
    Left = 8
    Top = 24
    Width = 449
    Height = 337
    TabOrder = 1
    WordWrap = False
  end
  object Button2: TButton
    Left = 480
    Top = 24
    Width = 209
    Height = 25
    Caption = 'Add artists to search list'
    TabOrder = 2
    OnClick = Button2Click
  end
  object ArtistImportList: TListBox
    Left = 704
    Top = 24
    Width = 385
    Height = 329
    ItemHeight = 13
    TabOrder = 3
  end
  object Button3: TButton
    Left = 496
    Top = 376
    Width = 177
    Height = 25
    Caption = 'Start importing process'
    TabOrder = 4
    OnClick = Button3Click
  end
  object thelog: TMemo
    Left = 16
    Top = 424
    Width = 561
    Height = 209
    TabOrder = 5
    WordWrap = False
  end
  object Button4: TButton
    Left = 480
    Top = 56
    Width = 209
    Height = 25
    Caption = 'Set default genre'
    TabOrder = 6
    OnClick = Button4Click
  end
  object Button5: TButton
    Left = 480
    Top = 88
    Width = 209
    Height = 25
    Caption = 'Reset lists'
    TabOrder = 7
    OnClick = Button5Click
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
    Version = 'SkinAdapter Version 5.31'
    ButtonSkinDataName = 'resizebutton'
    SpeedButtonSkinDataName = 'resizetoolbutton'
    ButtonUseSkinSize = False
    SpeedButtonUseSkinSize = False
    PanelSkinDataName = 'panel'
    ToolBarSkinDataName = 'resizetoolpanel'
    CoolBarSkinDataName = 'panel'
    Left = 456
    Top = 112
  end
end
