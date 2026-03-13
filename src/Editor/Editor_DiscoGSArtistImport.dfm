object DiscoGSImportForm: TDiscoGSImportForm
  Left = 251
  Top = 0
  BorderIcons = []
  Caption = 'DiscoGS Importer'
  ClientHeight = 971
  ClientWidth = 848
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 16
    Top = 16
    Width = 116
    Height = 13
    Caption = 'Enter search string here'
  end
  object Label2: TLabel
    Left = 16
    Top = 336
    Width = 109
    Height = 13
    Caption = 'Import these releases:'
  end
  object Label3: TLabel
    Left = 16
    Top = 664
    Width = 39
    Height = 13
    Caption = 'Images:'
  end
  object Label4: TLabel
    Left = 576
    Top = 664
    Width = 38
    Height = 13
    Caption = 'Preview'
  end
  object Image1: TImage
    Left = 576
    Top = 680
    Width = 257
    Height = 257
    Center = True
    Proportional = True
    Stretch = True
  end
  object fancyrellist: TAdvPolyList
    Left = 16
    Top = 352
    Width = 585
    Height = 297
    HorzScrollBar.Visible = False
    VertScrollBar.Visible = False
    List.Appearance.Normal.Color = clWhite
    List.Appearance.Normal.ColorTo = clWhite
    List.Appearance.Normal.ColorMirror = clWhite
    List.Appearance.Normal.ColorMirrorTo = clWhite
    List.Appearance.Normal.GradientType = gtVertical
    List.Appearance.Normal.GradientMirrorType = gtVertical
    List.Appearance.Normal.Opacity = 86
    List.Appearance.Normal.OpacityTo = 25
    List.Appearance.Normal.OpacityMirror = 83
    List.Appearance.Normal.OpacityMirrorTo = 0
    List.Appearance.Normal.BorderColor = clSilver
    List.Appearance.Normal.Rounding = 2
    List.Appearance.Normal.RoundingType = rtNone
    List.Appearance.Normal.ShadowColor = clWhite
    List.Appearance.Normal.ShadowOffset = 0
    List.Appearance.Normal.Glow = gmGradient
    List.Appearance.ButtonNormal.Color = clWhite
    List.Appearance.ButtonNormal.ColorTo = 15855597
    List.Appearance.ButtonNormal.ColorMirror = clNone
    List.Appearance.ButtonNormal.ColorMirrorTo = clNone
    List.Appearance.ButtonNormal.GradientType = gtVertical
    List.Appearance.ButtonNormal.GradientMirrorType = gtNone
    List.Appearance.ButtonNormal.BorderColor = 15592940
    List.Appearance.ButtonNormal.Rounding = 2
    List.Appearance.ButtonNormal.ShadowOffset = 0
    List.Appearance.ButtonNormal.Glow = gmNone
    List.Appearance.Down.Color = 16710128
    List.Appearance.Down.ColorTo = 16642263
    List.Appearance.Down.ColorMirror = clNone
    List.Appearance.Down.ColorMirrorTo = clNone
    List.Appearance.Down.GradientType = gtVertical
    List.Appearance.Down.GradientMirrorType = gtVertical
    List.Appearance.Down.BorderColor = 267254187
    List.Appearance.Down.Rounding = 2
    List.Appearance.Down.ShadowOffset = 0
    List.Appearance.Down.Glow = gmGradient
    List.Appearance.ButtonDown.Color = 16710128
    List.Appearance.ButtonDown.ColorTo = 16642263
    List.Appearance.ButtonDown.ColorMirror = clNone
    List.Appearance.ButtonDown.ColorMirrorTo = clNone
    List.Appearance.ButtonDown.GradientType = gtVertical
    List.Appearance.ButtonDown.GradientMirrorType = gtVertical
    List.Appearance.ButtonDown.BorderColor = 267254187
    List.Appearance.ButtonDown.Rounding = 2
    List.Appearance.ButtonDown.ShadowOffset = 0
    List.Appearance.ButtonDown.Glow = gmGradient
    List.Appearance.Disabled.Color = clWhite
    List.Appearance.Disabled.ColorTo = clWhite
    List.Appearance.Disabled.ColorMirror = clNone
    List.Appearance.Disabled.ColorMirrorTo = clNone
    List.Appearance.Disabled.GradientType = gtVertical
    List.Appearance.Disabled.GradientMirrorType = gtVertical
    List.Appearance.Disabled.BorderColor = 5800032
    List.Appearance.Disabled.Rounding = 2
    List.Appearance.Disabled.ShadowOffset = 0
    List.Appearance.Disabled.Glow = gmGradient
    List.Appearance.ButtonDisabled.Color = clWhite
    List.Appearance.ButtonDisabled.ColorTo = clWhite
    List.Appearance.ButtonDisabled.ColorMirror = clNone
    List.Appearance.ButtonDisabled.ColorMirrorTo = clNone
    List.Appearance.ButtonDisabled.GradientType = gtVertical
    List.Appearance.ButtonDisabled.GradientMirrorType = gtVertical
    List.Appearance.ButtonDisabled.BorderColor = 5800032
    List.Appearance.ButtonDisabled.Rounding = 2
    List.Appearance.ButtonDisabled.ShadowOffset = 0
    List.Appearance.ButtonDisabled.Glow = gmGradient
    List.Appearance.Hovered.Color = 16776697
    List.Appearance.Hovered.ColorTo = 16775920
    List.Appearance.Hovered.ColorMirror = clNone
    List.Appearance.Hovered.ColorMirrorTo = clNone
    List.Appearance.Hovered.GradientType = gtVertical
    List.Appearance.Hovered.GradientMirrorType = gtVertical
    List.Appearance.Hovered.BorderColor = 16577242
    List.Appearance.Hovered.Rounding = 2
    List.Appearance.Hovered.ShadowOffset = 0
    List.Appearance.Hovered.Glow = gmGradient
    List.Appearance.ButtonHovered.Color = 16776697
    List.Appearance.ButtonHovered.ColorTo = 16775920
    List.Appearance.ButtonHovered.ColorMirror = clNone
    List.Appearance.ButtonHovered.ColorMirrorTo = clNone
    List.Appearance.ButtonHovered.GradientType = gtVertical
    List.Appearance.ButtonHovered.GradientMirrorType = gtVertical
    List.Appearance.ButtonHovered.BorderColor = 16577242
    List.Appearance.ButtonHovered.Rounding = 2
    List.Appearance.ButtonHovered.ShadowOffset = 0
    List.Appearance.ButtonHovered.Glow = gmGradient
    List.Appearance.Selected.Color = 16710128
    List.Appearance.Selected.ColorTo = 16642263
    List.Appearance.Selected.ColorMirror = clNone
    List.Appearance.Selected.ColorMirrorTo = clNone
    List.Appearance.Selected.GradientType = gtVertical
    List.Appearance.Selected.GradientMirrorType = gtVertical
    List.Appearance.Selected.BorderColor = 16703386
    List.Appearance.Selected.Rounding = 2
    List.Appearance.Selected.ShadowOffset = 0
    List.Appearance.Selected.Glow = gmGradient
    List.Appearance.ButtonSelected.Color = 16710128
    List.Appearance.ButtonSelected.ColorTo = 16642263
    List.Appearance.ButtonSelected.ColorMirror = clNone
    List.Appearance.ButtonSelected.ColorMirrorTo = clNone
    List.Appearance.ButtonSelected.GradientType = gtVertical
    List.Appearance.ButtonSelected.GradientMirrorType = gtVertical
    List.Appearance.ButtonSelected.BorderColor = 16703386
    List.Appearance.ButtonSelected.Rounding = 2
    List.Appearance.ButtonSelected.ShadowOffset = 0
    List.Appearance.ButtonSelected.Glow = gmGradient
    List.Appearance.NormalFont.Charset = ANSI_CHARSET
    List.Appearance.NormalFont.Color = clWindowText
    List.Appearance.NormalFont.Height = -11
    List.Appearance.NormalFont.Name = 'Courier New'
    List.Appearance.NormalFont.Style = []
    List.Appearance.DownFont.Charset = ANSI_CHARSET
    List.Appearance.DownFont.Color = clWindowText
    List.Appearance.DownFont.Height = -11
    List.Appearance.DownFont.Name = 'Courier New'
    List.Appearance.DownFont.Style = []
    List.Appearance.DisabledFont.Charset = ANSI_CHARSET
    List.Appearance.DisabledFont.Color = 6579300
    List.Appearance.DisabledFont.Height = -11
    List.Appearance.DisabledFont.Name = 'Courier New'
    List.Appearance.DisabledFont.Style = []
    List.Appearance.HoveredFont.Charset = ANSI_CHARSET
    List.Appearance.HoveredFont.Color = clWindowText
    List.Appearance.HoveredFont.Height = -11
    List.Appearance.HoveredFont.Name = 'Courier New'
    List.Appearance.HoveredFont.Style = []
    List.Appearance.SelectedFont.Charset = ANSI_CHARSET
    List.Appearance.SelectedFont.Color = clWindowText
    List.Appearance.SelectedFont.Height = -11
    List.Appearance.SelectedFont.Name = 'Courier New'
    List.Appearance.SelectedFont.Style = []
    List.Appearance.PictureContainer = GDIPPictureContainer1
    Fill.Color = clWhite
    Fill.ColorTo = clWhite
    Fill.ColorMirror = clNone
    Fill.ColorMirrorTo = clNone
    Fill.GradientType = gtVertical
    Fill.GradientMirrorType = gtSolid
    Fill.BorderColor = 9934743
    Fill.Rounding = 0
    Fill.ShadowOffset = 0
    Fill.Glow = gmNone
    Reorder = False
    PictureContainer = GDIPPictureContainer1
    BorderStyle = bsSingle
    PopupMenu = PopupMenu1
    TabOrder = 8
    OnClick = fancyrellistClick
    DoubleBuffered = True
    TMSStyle = 0
  end
  object Edit1: TEdit
    Left = 16
    Top = 40
    Width = 673
    Height = 21
    TabOrder = 0
  end
  object Button1: TButton
    Left = 712
    Top = 40
    Width = 121
    Height = 25
    Caption = 'Search'
    TabOrder = 1
    OnClick = Button1Click
  end
  object Memo1: TMemo
    Left = 16
    Top = 80
    Width = 825
    Height = 257
    ScrollBars = ssVertical
    TabOrder = 2
  end
  object Button2: TButton
    Left = 617
    Top = 943
    Width = 105
    Height = 25
    Caption = 'OK'
    ModalResult = 1
    TabOrder = 3
  end
  object Button3: TButton
    Left = 728
    Top = 944
    Width = 105
    Height = 25
    Caption = 'Cancel'
    ModalResult = 2
    TabOrder = 4
  end
  object ImportOptions: TGroupBox
    Left = 608
    Top = 352
    Width = 233
    Height = 129
    Caption = 'Import Options'
    TabOrder = 5
    object ImportMainData: TCheckBox
      Left = 8
      Top = 24
      Width = 201
      Height = 17
      Caption = 'Import artist main data'
      Checked = True
      State = cbChecked
      TabOrder = 0
    end
    object ImportAliases: TCheckBox
      Left = 8
      Top = 48
      Width = 201
      Height = 17
      Caption = 'Import artist aliases'
      Checked = True
      State = cbChecked
      TabOrder = 1
    end
    object ImportReleases: TCheckBox
      Left = 8
      Top = 72
      Width = 201
      Height = 17
      Caption = 'Import releases'
      TabOrder = 2
    end
    object ImportImages: TCheckBox
      Left = 8
      Top = 96
      Width = 201
      Height = 17
      Caption = 'Import images'
      TabOrder = 3
    end
  end
  object JvgCheckListBox1: TJvgCheckListBox
    Left = 16
    Top = 680
    Width = 545
    Height = 257
    TabOrder = 6
    OnClick = JvgCheckListBox1Click
    ItemStyle.Gradient.Active = False
    ItemStyle.Gradient.Orientation = fgdHorizontal
    ItemStyle.Color = clBtnFace
    ItemStyle.DelineateColor = clBlack
    ItemStyle.Font.Charset = DEFAULT_CHARSET
    ItemStyle.Font.Color = clWindowText
    ItemStyle.Font.Height = -11
    ItemStyle.Font.Name = 'Tahoma'
    ItemStyle.Font.Style = []
    ItemStyle.Bevel.Inner = bvNone
    ItemStyle.Bevel.Outer = bvNone
    ItemStyle.Bevel.Bold = False
    ItemStyle.TextStyle = fstNone
    ItemSelStyle.Gradient.Active = False
    ItemSelStyle.Gradient.Orientation = fgdHorizontal
    ItemSelStyle.Color = clBtnShadow
    ItemSelStyle.DelineateColor = clBlack
    ItemSelStyle.Font.Charset = DEFAULT_CHARSET
    ItemSelStyle.Font.Color = clWindowText
    ItemSelStyle.Font.Height = -11
    ItemSelStyle.Font.Name = 'Tahoma'
    ItemSelStyle.Font.Style = []
    ItemSelStyle.Bevel.Inner = bvNone
    ItemSelStyle.Bevel.Outer = bvNone
    ItemSelStyle.Bevel.Bold = False
    ItemSelStyle.TextStyle = fstNone
    TransparentColor = clOlive
    Options = [fboExcludeGlyphs, fboHotTrack, fboWordWrap]
    ChangeGlyphColor.FromColor = clBlack
    ChangeGlyphColor.ToColor = clWhite
  end
  object searchmode: TComboBox
    Left = 248
    Top = 8
    Width = 249
    Height = 21
    ItemIndex = 0
    TabOrder = 7
    Text = 'artist'
    Items.Strings = (
      'artist'
      'label'
      'release'
      'master')
  end
  object PopupMenu1: TPopupMenu
    Left = 440
    Top = 424
    object Selectall1: TMenuItem
      Caption = 'Select all'
      OnClick = Selectall1Click
    end
    object Selectnone1: TMenuItem
      Caption = 'Select none'
      OnClick = Selectnone1Click
    end
  end
  object GDIPPictureContainer1: TGDIPPictureContainer
    Items = <>
    Version = '1.0.0.0'
    Left = 520
    Top = 368
  end
  object CoverImages: TGDIPPictureContainer
    Items = <>
    Version = '1.0.0.0'
    Left = 240
    Top = 136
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
    Left = 192
    Top = 336
  end
end
