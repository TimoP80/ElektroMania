object LabelDiscography: TLabelDiscography
  Left = 527
  Top = 164
  BorderIcons = []
  Caption = 'Record label discography'
  ClientHeight = 583
  ClientWidth = 1137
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
  object spSkinStdLabel1: TspSkinStdLabel
    Left = 16
    Top = 16
    Width = 76
    Height = 13
    EllipsType = spetNone
    UseSkinFont = True
    UseSkinColor = True
    DefaultFont.Charset = DEFAULT_CHARSET
    DefaultFont.Color = clWindowText
    DefaultFont.Height = -11
    DefaultFont.Name = 'Tahoma'
    DefaultFont.Style = []
    SkinDataName = 'stdlabel'
    Caption = 'List of releases:'
  end
  object Label1: TLabel
    Left = 856
    Top = 552
    Width = 24
    Height = 13
    Caption = 'Tone'
  end
  object releaselist: TspSkinListBox
    Left = 16
    Top = 32
    Width = 377
    Height = 489
    HintImageIndex = 0
    TabOrder = 0
    DrawDefault = True
    SkinDataName = 'listbox'
    AlphaBlend = False
    AlphaBlendValue = 200
    UseSkinCursor = False
    DefaultFont.Charset = DEFAULT_CHARSET
    DefaultFont.Color = clWindowText
    DefaultFont.Height = 14
    DefaultFont.Name = 'Arial'
    DefaultFont.Style = []
    UseSkinFont = True
    DefaultWidth = 0
    DefaultHeight = 0
    ShowCaptionButtons = True
    UseSkinItemHeight = True
    HorizontalExtent = False
    Columns = 0
    RowCount = 0
    ImageIndex = -1
    NumGlyphs = 1
    Spacing = 2
    CaptionMode = False
    DefaultCaptionHeight = 20
    DefaultCaptionFont.Charset = DEFAULT_CHARSET
    DefaultCaptionFont.Color = clWindowText
    DefaultCaptionFont.Height = 14
    DefaultCaptionFont.Name = 'Arial'
    DefaultCaptionFont.Style = []
    DefaultItemHeight = 20
    ItemIndex = -1
    MultiSelect = False
    ListBoxFont.Charset = DEFAULT_CHARSET
    ListBoxFont.Color = clWindowText
    ListBoxFont.Height = 14
    ListBoxFont.Name = 'Arial'
    ListBoxFont.Style = []
    ListBoxTabOrder = 0
    ListBoxTabStop = True
    ListBoxDragMode = dmManual
    ListBoxDragKind = dkDrag
    ListBoxDragCursor = crDrag
    ExtandedSelect = True
    Sorted = False
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = 14
    Font.Name = 'Arial'
    Font.Style = []
    OnListBoxClick = releaselistListBoxClick
  end
  object spSkinButton1: TspSkinButton
    Left = 1024
    Top = 542
    Width = 105
    Height = 33
    HintImageIndex = 0
    TabOrder = 1
    DrawDefault = True
    SkinDataName = 'button'
    AlphaBlend = False
    AlphaBlendValue = 200
    UseSkinCursor = False
    DefaultFont.Charset = DEFAULT_CHARSET
    DefaultFont.Color = clWindowText
    DefaultFont.Height = 14
    DefaultFont.Name = 'Arial'
    DefaultFont.Style = []
    UseSkinFont = True
    DefaultWidth = 0
    DefaultHeight = 0
    Transparent = False
    CheckedMode = False
    ImageIndex = -1
    AlwaysShowLayeredFrame = False
    UseSkinSize = True
    UseSkinFontColor = True
    RepeatMode = False
    RepeatInterval = 100
    AllowAllUp = False
    TabStop = True
    CanFocused = True
    Down = False
    GroupIndex = 0
    Caption = 'Close'
    NumGlyphs = 1
    Spacing = 1
    ModalResult = 1
  end
  object dsaWebBrowser1: TdsaWebBrowser
    Left = 400
    Top = 32
    Width = 721
    Height = 489
    TabOrder = 2
    ControlData = {
      4C000000844A00008A3200000000000000000000000000000000000000000000
      000000004C000000000000000000000001000000E0D057007335CF11AE690800
      2B2E126208000000000000004C0000000114020000000000C000000000000046
      8000000000000000000000000000000000000000000000000000000000000000
      00000000000000000100000000000000000000000000000000000000}
  end
  object toneselector: TComboBox
    Left = 886
    Top = 548
    Width = 132
    Height = 21
    TabOrder = 3
    Text = 'toneselector'
    Items.Strings = (
      'positive'
      'negative'
      'neutral'
      'sarcastic'
      'funny'
      'professional'
      'silly')
  end
  object spSkinButton2: TspSkinButton
    Left = 720
    Top = 546
    Width = 113
    Height = 29
    HintImageIndex = 0
    TabOrder = 4
    DrawDefault = True
    SkinDataName = 'button'
    AlphaBlend = False
    AlphaBlendValue = 200
    UseSkinCursor = False
    DefaultFont.Charset = DEFAULT_CHARSET
    DefaultFont.Color = clWindowText
    DefaultFont.Height = 13
    DefaultFont.Name = 'Tahoma'
    DefaultFont.Style = []
    UseSkinFont = True
    DefaultWidth = 0
    DefaultHeight = 0
    Transparent = False
    CheckedMode = False
    ImageIndex = -1
    AlwaysShowLayeredFrame = False
    UseSkinSize = True
    UseSkinFontColor = True
    RepeatMode = False
    RepeatInterval = 100
    AllowAllUp = False
    TabStop = True
    CanFocused = True
    Down = False
    GroupIndex = 0
    Caption = 'Generate review'
    NumGlyphs = 1
    Spacing = 1
    OnClick = spSkinButton2Click
  end
end
