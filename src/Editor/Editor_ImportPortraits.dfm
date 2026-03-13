object ImportPortraitsForm: TImportPortraitsForm
  Left = 0
  Top = 0
  BorderIcons = []
  Caption = 'Import portraits'
  ClientHeight = 358
  ClientWidth = 1015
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
    Top = 48
    Width = 90
    Height = 13
    Caption = 'List of source files:'
  end
  object Label2: TLabel
    Left = 16
    Top = 296
    Width = 39
    Height = 13
    Caption = 'Gender:'
  end
  object Label3: TLabel
    Left = 160
    Top = 24
    Width = 53
    Height = 13
    Caption = 'Start from:'
  end
  object Label4: TLabel
    Left = 150
    Top = 48
    Width = 65
    Height = 13
    Caption = 'Target width:'
  end
  object Label5: TLabel
    Left = 304
    Top = 48
    Width = 27
    Height = 13
    Caption = 'pixels'
  end
  object ListBox1: TListBox
    Left = 8
    Top = 67
    Width = 369
    Height = 206
    ItemHeight = 13
    TabOrder = 0
  end
  object Button1: TButton
    Left = 302
    Top = 12
    Width = 75
    Height = 25
    Caption = 'Select files'
    TabOrder = 1
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 221
    Top = 279
    Width = 75
    Height = 36
    Caption = 'OK'
    ModalResult = 1
    TabOrder = 2
  end
  object Button3: TButton
    Left = 302
    Top = 279
    Width = 75
    Height = 36
    Caption = 'Cancel'
    ModalResult = 2
    TabOrder = 3
  end
  object ComboBox1: TComboBox
    Left = 70
    Top = 294
    Width = 145
    Height = 21
    ItemIndex = 0
    TabOrder = 4
    Text = 'Male'
    OnClick = ComboBox1Click
    Items.Strings = (
      'Male'
      'Female')
  end
  object start: TEdit
    Left = 219
    Top = 16
    Width = 77
    Height = 21
    TabOrder = 5
  end
  object targetwidth: TEdit
    Left = 221
    Top = 40
    Width = 75
    Height = 21
    TabOrder = 6
  end
  object JvThumbView1: TJvThumbView
    Left = 383
    Top = 8
    Width = 624
    Height = 342
    HorzScrollBar.Tracking = True
    VertScrollBar.Tracking = True
    TabOrder = 7
    TabStop = True
    AlignView = vtNormal
    AutoScrolling = True
    ThumbGap = 4
    AutoHandleKeyb = True
    MinMemory = True
    MaxWidth = 200
    MaxHeight = 200
    Size = 100
    ScrollMode = smHorizontal
    Sorted = True
    AsButtons = False
    Filter = 
      'All (*.gif;*.cur;*.pcx;*.ani;*.gif;*.png;*.jpg;*.jpeg;*.bmp;*.ic' +
      'o;*.emf;*.wmf;*.tif;*.tiff)|*.gif;*.cur;*.pcx;*.ani;*.gif;*.png;' +
      '*.jpg;*.jpeg;*.bmp;*.ico;*.emf;*.wmf;*.tif;*.tiff|CompuServe GIF' +
      ' Image (*.gif)|*.gif|Cursor files (*.cur)|*.cur|PCX Image (*.pcx' +
      ')|*.pcx|ANI Image (*.ani)|*.ani|GIF Image (*.gif)|*.gif|Portable' +
      ' Network Graphics (*.png)|*.png|JPEG Image File (*.jpg)|*.jpg|JP' +
      'EG Image File (*.jpeg)|*.jpeg|Bitmaps (*.bmp)|*.bmp|Icons (*.ico' +
      ')|*.ico|Enhanced Metafiles (*.emf)|*.emf|Metafiles (*.wmf)|*.wmf' +
      '|TIFF Images (*.tif)|*.tif|TIFF Images (*.tiff)|*.tiff'
    ThumbColor = clNone
    ShowShadow = False
    ShadowColor = clBlack
  end
  object OpenPictureDialog1: TOpenPictureDialog
    Options = [ofHideReadOnly, ofAllowMultiSelect, ofEnableSizing]
    Left = 160
    Top = 104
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
    Left = 288
    Top = 112
  end
end
