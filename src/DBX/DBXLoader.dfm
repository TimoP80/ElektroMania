object frmDBX: TfrmDBX
  Left = 396
  Top = 88
  BorderIcons = []
  Caption = 'DBX Importer'
  ClientHeight = 806
  ClientWidth = 1275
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
  object lbl1: TLabel
    Left = 456
    Top = 16
    Width = 58
    Height = 13
    Caption = 'Release list:'
  end
  object lbl2: TLabel
    Left = 24
    Top = 16
    Width = 273
    Height = 13
    AutoSize = False
    Caption = 'Record Labels in the loaded DBX file'
  end
  object lbl3: TLabel
    Left = 456
    Top = 576
    Width = 265
    Height = 13
    AutoSize = False
    Caption = 'List of artists:'
  end
  object lbl4: TLabel
    Left = 24
    Top = 400
    Width = 104
    Height = 13
    Caption = 'Selected release info:'
  end
  object chklstreleases: TCheckListBox
    Left = 456
    Top = 32
    Width = 801
    Height = 361
    ItemHeight = 13
    PopupMenu = pm1
    TabOrder = 0
    OnClick = chklstreleasesClick
  end
  object lstlabels: TListBox
    Left = 24
    Top = 32
    Width = 401
    Height = 361
    ItemHeight = 13
    TabOrder = 1
    OnClick = lstlabelsClick
  end
  object btn1: TButton
    Left = 24
    Top = 760
    Width = 97
    Height = 33
    Caption = 'Load DBX File'
    TabOrder = 2
    OnClick = btn1Click
  end
  object lstartists: TListBox
    Left = 456
    Top = 592
    Width = 801
    Height = 169
    ItemHeight = 13
    MultiSelect = True
    TabOrder = 3
  end
  object btn2: TButton
    Left = 1032
    Top = 768
    Width = 97
    Height = 25
    Caption = 'OK'
    ModalResult = 1
    TabOrder = 4
  end
  object grp1: TGroupBox
    Left = 24
    Top = 584
    Width = 417
    Height = 169
    Caption = 'Settings && Tools'
    TabOrder = 5
    object btn3: TButton
      Left = 16
      Top = 24
      Width = 121
      Height = 25
      Caption = 'Pre-import artists'
      TabOrder = 0
      OnClick = btn3Click
    end
    object btn5: TButton
      Left = 144
      Top = 24
      Width = 129
      Height = 25
      Caption = 'Eliminate existing ones'
      TabOrder = 1
      OnClick = btn5Click
    end
  end
  object mmoselectedinfo: TMemo
    Left = 24
    Top = 416
    Width = 1233
    Height = 145
    Lines.Strings = (
      'mmoselectedinfo')
    TabOrder = 6
  end
  object btn4: TButton
    Left = 1144
    Top = 768
    Width = 97
    Height = 25
    Caption = 'Cancel'
    ModalResult = 2
    TabOrder = 7
  end
  object dlgOpen1: TOpenDialog
    Filter = 'Binary DiscoGS database files (*.dbx)|*.dbx'
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 272
    Top = 200
  end
  object pm1: TPopupMenu
    Left = 720
    Top = 144
    object SelectAll1: TMenuItem
      Caption = 'Select All'
      OnClick = SelectAll1Click
    end
    object DeselectAll1: TMenuItem
      Caption = 'Select None'
      OnClick = DeselectAll1Click
    end
  end
  object dskndptr1: TdsaSkinAdapter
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
    Left = 504
    Top = 200
  end
end
