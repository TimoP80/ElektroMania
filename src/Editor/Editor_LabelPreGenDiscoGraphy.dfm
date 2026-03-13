object LabelDiscoGraphyEditor: TLabelDiscoGraphyEditor
  Left = 733
  Top = 158
  BorderIcons = []
  Caption = 'Record Label Pre-generated discography editor'
  ClientHeight = 803
  ClientWidth = 938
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
    Width = 58
    Height = 13
    Caption = 'Release list:'
  end
  object Label2: TLabel
    Left = 416
    Top = 48
    Width = 63
    Height = 13
    Caption = 'Release title:'
  end
  object Label3: TLabel
    Left = 416
    Top = 96
    Width = 63
    Height = 13
    Caption = 'Record label:'
  end
  object Label4: TLabel
    Left = 416
    Top = 168
    Width = 26
    Height = 13
    Caption = 'Alias:'
  end
  object Label5: TLabel
    Left = 416
    Top = 216
    Width = 33
    Height = 13
    Caption = 'Genre:'
  end
  object Label6: TLabel
    Left = 416
    Top = 264
    Width = 67
    Height = 13
    Caption = 'Release date:'
  end
  object Label7: TLabel
    Left = 416
    Top = 312
    Width = 38
    Height = 13
    Caption = 'Format:'
  end
  object warninglabel: TLabel
    Left = 504
    Top = 96
    Width = 305
    Height = 13
    Caption = '-- Record label does not exist in the game database --'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clMaroon
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    ParentFont = False
    Visible = False
  end
  object Label22: TLabel
    Left = 416
    Top = 8
    Width = 70
    Height = 13
    Caption = 'Release artist:'
  end
  object discoglist: TListBox
    Left = 16
    Top = 32
    Width = 393
    Height = 673
    ItemHeight = 13
    TabOrder = 0
    OnClick = discoglistClick
  end
  object Button1: TButton
    Left = 8
    Top = 760
    Width = 81
    Height = 33
    Caption = 'Add'
    TabOrder = 1
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 96
    Top = 760
    Width = 81
    Height = 33
    Caption = 'Delete'
    TabOrder = 2
    OnClick = Button2Click
  end
  object pregentitle: TEdit
    Left = 416
    Top = 64
    Width = 393
    Height = 21
    TabOrder = 3
    OnKeyUp = pregentitleKeyUp
  end
  object pregenreclabel: TComboBox
    Left = 416
    Top = 112
    Width = 401
    Height = 21
    Sorted = True
    TabOrder = 4
    OnClick = pregenreclabelClick
  end
  object pregenusealias: TCheckBox
    Left = 416
    Top = 144
    Width = 145
    Height = 17
    Caption = 'Use alias:'
    TabOrder = 5
    OnClick = pregenusealiasClick
  end
  object genrelalias: TComboBox
    Left = 416
    Top = 184
    Width = 401
    Height = 21
    Enabled = False
    TabOrder = 6
    OnClick = genrelaliasClick
  end
  object pregengenre: TComboBox
    Left = 416
    Top = 232
    Width = 401
    Height = 21
    TabOrder = 7
    OnClick = pregengenreClick
  end
  object Button3: TButton
    Left = 800
    Top = 760
    Width = 121
    Height = 33
    Caption = 'Close discog. editor'
    ModalResult = 1
    TabOrder = 8
  end
  object pregenformat: TComboBox
    Left = 416
    Top = 328
    Width = 401
    Height = 21
    TabOrder = 9
    OnClick = pregenformatClick
  end
  object Button6: TButton
    Left = 296
    Top = 760
    Width = 97
    Height = 33
    Caption = 'Import from DAT'
    TabOrder = 10
    OnClick = Button6Click
  end
  object Button8: TButton
    Left = 416
    Top = 760
    Width = 121
    Height = 33
    Caption = 'Build all to DB'
    TabOrder = 11
    OnClick = Button8Click
  end
  object Button9: TButton
    Left = 840
    Top = 56
    Width = 81
    Height = 25
    Caption = 'Build to DB'
    TabOrder = 12
    OnClick = Button9Click
  end
  object isvarel: TCheckBox
    Left = 568
    Top = 144
    Width = 249
    Height = 17
    Caption = 'Contains tracks from more than one artist'
    TabOrder = 13
    OnClick = isvarelClick
  end
  object chooselabel: TButton
    Left = 840
    Top = 112
    Width = 81
    Height = 17
    Caption = 'enable'
    Enabled = False
    TabOrder = 14
    OnClick = chooselabelClick
  end
  object pregenreldate: TJvDateEdit
    Left = 416
    Top = 280
    Width = 169
    Height = 21
    ShowNullDate = False
    TabOrder = 15
    OnAcceptDate = pregenreldateAcceptDate
  end
  object PageControl1: TPageControl
    Left = 415
    Top = 355
    Width = 497
    Height = 385
    ActivePage = TabSheet3
    TabOrder = 16
    object tracklisttab: TTabSheet
      Caption = 'Tracklist'
      object Label8: TLabel
        Left = 16
        Top = 24
        Width = 28
        Height = 13
        Caption = 'DISC:'
      end
      object Label9: TLabel
        Left = 120
        Top = 24
        Width = 35
        Height = 13
        Caption = 'Tracks:'
      end
      object Label10: TLabel
        Left = 120
        Top = 160
        Width = 24
        Height = 13
        Caption = 'Title:'
      end
      object Label11: TLabel
        Left = 120
        Top = 184
        Width = 37
        Height = 13
        Caption = 'Length:'
      end
      object Label12: TLabel
        Left = 120
        Top = 232
        Width = 43
        Height = 13
        Caption = 'Remixer:'
      end
      object Label79: TLabel
        Left = 120
        Top = 312
        Width = 64
        Height = 13
        AutoSize = False
        Caption = 'Disc run time:'
      end
      object runtimelab: TLabel
        Left = 192
        Top = 312
        Width = 67
        Height = 13
        AutoSize = False
        BiDiMode = bdRightToLeft
        Caption = '[ 00:00:00 ] '
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentBiDiMode = False
        ParentFont = False
      end
      object maxlength: TLabel
        Left = 264
        Top = 312
        Width = 81
        Height = 13
        AutoSize = False
        Caption = '/ [ 00:00:00 ]'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label13: TLabel
        Left = 120
        Top = 256
        Width = 50
        Height = 13
        Caption = 'Featuring:'
      end
      object Label17: TLabel
        Left = 120
        Top = 208
        Width = 30
        Height = 13
        Caption = 'Artist:'
      end
      object Label18: TLabel
        Left = 376
        Top = 208
        Width = 50
        Height = 13
        Caption = 'Artist join:'
      end
      object Label23: TLabel
        Left = 120
        Top = 280
        Width = 76
        Height = 13
        Caption = 'Genre override:'
      end
      object gencdlist: TListBox
        Left = 16
        Top = 40
        Width = 89
        Height = 81
        ItemHeight = 13
        TabOrder = 0
        OnClick = gencdlistClick
        OnMouseDown = gencdlistMouseDown
      end
      object gentracklist: TListBox
        Left = 120
        Top = 40
        Width = 361
        Height = 105
        ItemHeight = 13
        TabOrder = 1
        OnClick = gentracklistClick
      end
      object Button4: TButton
        Left = 16
        Top = 128
        Width = 41
        Height = 17
        Caption = 'Add'
        TabOrder = 2
        OnClick = Button4Click
      end
      object Button5: TButton
        Left = 64
        Top = 128
        Width = 41
        Height = 17
        Caption = 'Del'
        TabOrder = 3
        OnClick = Button5Click
      end
      object gencurtitle: TEdit
        Left = 176
        Top = 152
        Width = 305
        Height = 21
        TabOrder = 4
        OnKeyUp = gencurtitleKeyUp
      end
      object gencurdur: TEdit
        Left = 176
        Top = 176
        Width = 49
        Height = 21
        TabOrder = 5
        OnKeyUp = gencurdurKeyUp
      end
      object edittracks: TButton
        Left = 8
        Top = 184
        Width = 89
        Height = 25
        Caption = 'Edit tracks'
        Enabled = False
        TabOrder = 6
        OnClick = edittracksClick
      end
      object remixer: TEdit
        Left = 176
        Top = 224
        Width = 177
        Height = 21
        TabOrder = 7
        OnKeyUp = remixerKeyUp
      end
      object cdmixflag: TCheckBox
        Left = 8
        Top = 152
        Width = 97
        Height = 17
        Caption = 'Digitally mixed'
        TabOrder = 8
        OnClick = cdmixflagClick
      end
      object feat: TEdit
        Left = 176
        Top = 248
        Width = 177
        Height = 21
        TabOrder = 9
        OnKeyUp = featKeyUp
      end
      object generatetracks: TButton
        Left = 8
        Top = 216
        Width = 89
        Height = 25
        Caption = 'Generate tracks'
        Enabled = False
        TabOrder = 10
        OnClick = generatetracksClick
      end
      object Button18: TButton
        Left = 8
        Top = 248
        Width = 89
        Height = 25
        Caption = 'Clear tracks'
        TabOrder = 11
      end
      object gentrkartist: TEdit
        Left = 176
        Top = 200
        Width = 193
        Height = 21
        TabOrder = 12
        OnKeyUp = gentrkartistKeyUp
      end
      object genartistjoin: TEdit
        Left = 432
        Top = 200
        Width = 49
        Height = 21
        TabOrder = 13
        OnKeyUp = genartistjoinKeyUp
      end
      object Button23: TButton
        Left = 368
        Top = 8
        Width = 105
        Height = 25
        Caption = 'Copy tracklist'
        TabOrder = 14
        OnClick = Button23Click
      end
      object GenreOverride: TComboBox
        Left = 200
        Top = 272
        Width = 281
        Height = 21
        TabOrder = 15
        OnClick = GenreOverrideClick
      end
      object Button10: TButton
        Left = 248
        Top = 8
        Width = 116
        Height = 25
        Caption = 'Copy as list for GPT3'
        TabOrder = 16
        OnClick = Button10Click
      end
    end
    object TabSheet2: TTabSheet
      Caption = 'Release notes text'
      ImageIndex = 1
      ExplicitLeft = 0
      ExplicitTop = 0
      ExplicitWidth = 0
      ExplicitHeight = 0
      object Label24: TLabel
        Left = 3
        Top = 204
        Width = 161
        Height = 13
        Caption = 'Prompt for description generator:'
      end
      object relnotes: TMemo
        Left = 3
        Top = 3
        Width = 478
        Height = 174
        TabOrder = 0
        OnKeyUp = relnotesKeyUp
      end
      object generatebutton: TButton
        Left = 355
        Top = 192
        Width = 113
        Height = 25
        Caption = 'Generate with AI'
        TabOrder = 1
        OnClick = generatebuttonClick
      end
      object prompt: TMemo
        Left = 3
        Top = 223
        Width = 470
        Height = 131
        TabOrder = 2
      end
      object autoprompt: TButton
        Left = 184
        Top = 192
        Width = 97
        Height = 25
        Caption = 'Auto set prompt'
        TabOrder = 3
        OnClick = autopromptClick
      end
    end
    object TabSheet3: TTabSheet
      Caption = 'Front cover'
      ImageIndex = 2
      ExplicitLeft = 0
      ExplicitTop = 0
      ExplicitWidth = 0
      ExplicitHeight = 0
      object Bevel2: TBevel
        Left = 8
        Top = 8
        Width = 256
        Height = 256
        Shape = bsFrame
      end
      object Image1: TImage
        Left = 8
        Top = 8
        Width = 256
        Height = 256
        AutoSize = True
        Center = True
        Proportional = True
        Stretch = True
      end
      object Button11: TButton
        Left = 280
        Top = 8
        Width = 89
        Height = 25
        Caption = 'Choose'
        TabOrder = 0
        OnClick = Button11Click
      end
      object Button13: TButton
        Left = 376
        Top = 8
        Width = 89
        Height = 25
        Caption = 'DiscoGS Import'
        TabOrder = 1
        OnClick = Button13Click
      end
      object Button20: TButton
        Left = 376
        Top = 40
        Width = 89
        Height = 25
        Caption = 'Local Import'
        TabOrder = 2
        OnClick = Button20Click
      end
    end
    object TabSheet4: TTabSheet
      Caption = 'Back cover (tracklist)'
      ImageIndex = 3
      ExplicitLeft = 0
      ExplicitTop = 0
      ExplicitWidth = 0
      ExplicitHeight = 0
      object Bevel1: TBevel
        Left = 8
        Top = 8
        Width = 256
        Height = 256
        Shape = bsFrame
      end
      object Image2: TImage
        Left = 8
        Top = 8
        Width = 256
        Height = 256
        AutoSize = True
        Center = True
        Proportional = True
        Stretch = True
      end
      object Button12: TButton
        Left = 280
        Top = 8
        Width = 89
        Height = 25
        Caption = 'Choose'
        TabOrder = 0
        OnClick = Button12Click
      end
      object Button14: TButton
        Left = 376
        Top = 8
        Width = 89
        Height = 25
        Caption = 'DiscoGS Import'
        TabOrder = 1
        OnClick = T
      end
    end
    object TabSheet5: TTabSheet
      Caption = 'Release artists'
      ImageIndex = 4
      object Label14: TLabel
        Left = 8
        Top = 32
        Width = 104
        Height = 13
        Caption = 'List of release artists:'
      end
      object Label15: TLabel
        Left = 256
        Top = 32
        Width = 30
        Height = 13
        Caption = 'Artist:'
      end
      object Label16: TLabel
        Left = 256
        Top = 120
        Width = 23
        Height = 13
        Caption = 'Join:'
      end
      object Label21: TLabel
        Left = 256
        Top = 72
        Width = 26
        Height = 13
        Caption = 'Alias:'
      end
      object relartistlist: TListBox
        Left = 8
        Top = 48
        Width = 241
        Height = 137
        ItemHeight = 13
        TabOrder = 0
        OnClick = relartistlistClick
      end
      object artistnamelist: TComboBox
        Left = 256
        Top = 48
        Width = 225
        Height = 21
        Sorted = True
        TabOrder = 1
        OnClick = artistnamelistClick
      end
      object Button16: TButton
        Left = 16
        Top = 192
        Width = 97
        Height = 25
        Caption = 'Add'
        TabOrder = 2
        OnClick = Button16Click
      end
      object Button17: TButton
        Left = 120
        Top = 192
        Width = 97
        Height = 25
        Caption = 'Delete'
        TabOrder = 3
        OnClick = Button17Click
      end
      object artistjoin: TEdit
        Left = 256
        Top = 136
        Width = 225
        Height = 21
        TabOrder = 4
        OnKeyUp = artistjoinKeyUp
      end
      object selaliaslist: TComboBox
        Left = 256
        Top = 88
        Width = 225
        Height = 21
        Sorted = True
        TabOrder = 5
        OnClick = selaliaslistClick
      end
    end
    object ManufacturingPage: TTabSheet
      Caption = 'Release distribution'
      ImageIndex = 5
      ExplicitLeft = 0
      ExplicitTop = 0
      ExplicitWidth = 0
      ExplicitHeight = 0
      object Label19: TLabel
        Left = 16
        Top = 16
        Width = 304
        Height = 13
        Caption = 'Maximum number of manufacturing passes: (1 = limited edition)'
      end
      object Label20: TLabel
        Left = 16
        Top = 48
        Width = 264
        Height = 13
        Caption = 'Number of items manufactured per pass: (-1 = no limit)'
      end
      object numpasses: TEdit
        Left = 344
        Top = 8
        Width = 105
        Height = 21
        TabOrder = 0
        OnKeyUp = numpassesKeyUp
      end
      object numitems: TEdit
        Left = 344
        Top = 40
        Width = 105
        Height = 21
        TabOrder = 1
        OnKeyUp = numitemsKeyUp
      end
    end
    object mechanix: TTabSheet
      Caption = 'Game Mechanics'
      ImageIndex = 6
      ExplicitLeft = 0
      ExplicitTop = 0
      ExplicitWidth = 0
      ExplicitHeight = 0
      object Label25: TLabel
        Left = 16
        Top = 16
        Width = 220
        Height = 13
        Caption = 'Release UID (leave blank for autogenerated):'
      end
      object Label26: TLabel
        Left = 16
        Top = 72
        Width = 242
        Height = 65
        Caption = 
          'Parent UID: (if digital release of another one)'#13#10#13#10'For UID acros' +
          's labels, just use the '#39'Browse'#39' button'#13#10'or find the UID of the d' +
          'esired release and'#13#10'copy&&paste it here'
      end
      object parentrelinfo: TLabel
        Left = 16
        Top = 176
        Width = 465
        Height = 25
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -9
        Font.Name = 'Lucida Console'
        Font.Style = []
        ParentFont = False
      end
      object reluid: TEdit
        Left = 16
        Top = 32
        Width = 409
        Height = 21
        TabOrder = 0
      end
      object Button26: TButton
        Left = 432
        Top = 32
        Width = 49
        Height = 25
        Caption = 'Generate'
        TabOrder = 1
        OnClick = Button26Click
      end
      object parentUID: TEdit
        Left = 16
        Top = 144
        Width = 409
        Height = 21
        TabOrder = 2
        OnChange = parentUIDChange
        OnKeyUp = parentUIDKeyUp
      end
      object Button27: TButton
        Left = 432
        Top = 144
        Width = 49
        Height = 25
        Caption = 'Browse'
        TabOrder = 3
      end
      object RandomRelease: TCheckBox
        Left = 16
        Top = 208
        Width = 305
        Height = 17
        Caption = 'Generate a random release for this artist'
        TabOrder = 4
      end
    end
  end
  object Button15: TButton
    Left = 192
    Top = 720
    Width = 97
    Height = 33
    Caption = 'Clear All'
    TabOrder = 17
    OnClick = Button15Click
  end
  object Button7: TButton
    Left = 712
    Top = 48
    Width = 97
    Height = 17
    Caption = 'Generate name'
    TabOrder = 18
    OnClick = Button7Click
  end
  object truecomp: TCheckBox
    Left = 568
    Top = 160
    Width = 329
    Height = 17
    Caption = 'Generate true compilation (Various Artists) [release.artist:='#39#39']'
    TabOrder = 19
    OnClick = truecompClick
  end
  object genrelartist: TComboBox
    Left = 416
    Top = 24
    Width = 401
    Height = 21
    Sorted = True
    TabOrder = 20
    OnClick = genrelartistClick
  end
  object genreartists: TCheckBox
    Left = 560
    Top = 8
    Width = 257
    Height = 17
    Caption = 'Show genre artists only'
    TabOrder = 21
    OnClick = genreartistsClick
  end
  object Button19: TButton
    Left = 576
    Top = 760
    Width = 129
    Height = 33
    Caption = 'Rename cover images'
    TabOrder = 22
    OnClick = Button19Click
  end
  object Button21: TButton
    Left = 296
    Top = 720
    Width = 97
    Height = 33
    Caption = 'Update GFXPack'
    TabOrder = 23
    OnClick = Button21Click
  end
  object Button22: TButton
    Left = 8
    Top = 720
    Width = 81
    Height = 33
    Caption = 'Fix errors'
    TabOrder = 24
    OnClick = Button22Click
  end
  object Button24: TButton
    Left = 96
    Top = 720
    Width = 81
    Height = 33
    Caption = 'Generate UID'
    TabOrder = 25
    OnClick = Button24Click
  end
  object btn1: TButton
    Left = 192
    Top = 760
    Width = 89
    Height = 33
    Caption = 'Validate Artists'
    TabOrder = 26
    OnClick = btn1Click
  end
  object chkcdrflag: TCheckBox
    Left = 632
    Top = 280
    Width = 169
    Height = 17
    Caption = 'Release Is CDR'
    TabOrder = 27
    OnClick = chkcdrflagClick
  end
  object ImageImportdlg: TOpenPictureDialog
    Filter = 
      'All (*.gif;*.png;*.jpg;*.jpeg;*.bmp;*.ico;*.emf;*.wmf;*.tif;*.ti' +
      'ff)|*.gif;*.png;*.jpg;*.jpeg;*.bmp;*.ico;*.emf;*.wmf;*.tif;*.tif' +
      'f|GIF Image (*.gif)|*.gif|Portable Network Graphics (*.png)|*.pn' +
      'g|JPEG Image File (*.jpg)|*.jpg|JPEG Image File (*.jpeg)|*.jpeg|' +
      'Bitmaps (*.bmp)|*.bmp|Icons (*.ico)|*.ico|Enhanced Metafiles (*.' +
      'emf)|*.emf|Metafiles (*.wmf)|*.wmf|TIFF Images (*.tif)|*.tif|TIF' +
      'F Images (*.tiff)|*.tiff'
    Left = 856
    Top = 264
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
    Left = 312
    Top = 80
  end
end
