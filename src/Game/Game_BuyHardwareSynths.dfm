inherited BuyNewGear: TBuyNewGear
  Left = 295
  Top = 282
  Caption = 'Purchase new music gear'
  ClientHeight = 609
  ClientWidth = 1369
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  inherited spSkinBevel1: TspSkinBevel
    Left = 864
    Top = 16
  end
  inherited gearimage: TImage
    Left = 864
    Top = 16
  end
  inherited spSkinStdLabel1: TspSkinStdLabel
    Left = 384
    Top = 24
  end
  inherited spSkinStdLabel2: TspSkinStdLabel
    Left = 384
    Top = 64
  end
  inherited spSkinStdLabel3: TspSkinStdLabel
    Left = 384
    Top = 304
  end
  inherited spSkinStdLabel4: TspSkinStdLabel
    Left = 512
    Top = 184
  end
  inherited spSkinStdLabel5: TspSkinStdLabel
    Left = 384
    Top = 104
  end
  inherited spSkinStdLabel6: TspSkinStdLabel
    Left = 584
    Top = 24
  end
  inherited spSkinStdLabel7: TspSkinStdLabel
    Left = 464
    Top = 104
  end
  inherited spSkinStdLabel8: TspSkinStdLabel
    Left = 584
    Top = 64
  end
  inherited spSkinStdLabel9: TspSkinStdLabel
    Left = 864
    Top = 280
  end
  inherited spSkinStdLabel10: TspSkinStdLabel
    Left = 584
    Top = 104
  end
  inherited spSkinStdLabel11: TspSkinStdLabel
    Left = 1112
    Top = 280
  end
  inherited spSkinStdLabel12: TspSkinStdLabel
    Left = 384
    Top = 144
  end
  inherited spSkinStdLabel13: TspSkinStdLabel
    Left = 464
    Top = 144
  end
  inherited spSkinStdLabel14: TspSkinStdLabel
    Left = 384
    Top = 224
  end
  inherited spSkinStdLabel15: TspSkinStdLabel
    Left = 384
    Top = 184
  end
  inherited lfocount: TspSkinStdLabel
    Left = 464
    Top = 184
  end
  inherited spSkinStdLabel16: TspSkinStdLabel
    Left = 464
    Top = 224
  end
  inherited presetbanks: TspSkinStdLabel
    Left = 384
    Top = 264
  end
  inherited Keyboardtype: TspSkinStdLabel
    Left = 696
    Top = 264
  end
  object spSkinStdLabel17: TspSkinStdLabel [21]
    Left = 16
    Top = 8
    Width = 132
    Height = 13
    EllipsType = spetNone
    UseSkinFont = False
    UseSkinColor = True
    DefaultFont.Charset = DEFAULT_CHARSET
    DefaultFont.Color = clWindowText
    DefaultFont.Height = -11
    DefaultFont.Name = 'Tahoma'
    DefaultFont.Style = [fsBold]
    SkinData = Form1.spSkinData1
    SkinDataName = 'stdlabel'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    Caption = 'List of available synths:'
    ParentFont = False
  end
  object spSkinStdLabel18: TspSkinStdLabel [22]
    Left = 16
    Top = 320
    Width = 211
    Height = 13
    EllipsType = spetNone
    UseSkinFont = False
    UseSkinColor = True
    DefaultFont.Charset = DEFAULT_CHARSET
    DefaultFont.Color = clWindowText
    DefaultFont.Height = -11
    DefaultFont.Name = 'Tahoma'
    DefaultFont.Style = [fsBold]
    SkinData = Form1.spSkinData1
    SkinDataName = 'stdlabel'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    Caption = 'Synthesizers selected for purchasing:'
    ParentFont = False
  end
  object spSkinStdLabel19: TspSkinStdLabel [23]
    Left = 16
    Top = 568
    Width = 59
    Height = 13
    EllipsType = spetNone
    UseSkinFont = False
    UseSkinColor = True
    DefaultFont.Charset = DEFAULT_CHARSET
    DefaultFont.Color = clWindowText
    DefaultFont.Height = -11
    DefaultFont.Name = 'Tahoma'
    DefaultFont.Style = [fsBold]
    SkinData = Form1.spSkinData1
    SkinDataName = 'stdlabel'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    Caption = 'Total cost:'
    ParentFont = False
  end
  object notenoughmoney: TspSkinShadowLabel [24]
    Left = 384
    Top = 568
    Width = 340
    Height = 28
    HintImageIndex = 0
    Visible = False
    DrawDefault = True
    SkinData = Form1.spSkinData1
    SkinDataName = 'stdlabel'
    AlphaBlend = False
    AlphaBlendValue = 200
    UseSkinCursor = False
    AutoSize = True
    DoubleBuffered = False
    ShadowSize = 2
    ShadowOffset = 0
    ShadowColor = clBlack
    Caption = 'Warning! Not enough money to buy new equipment'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clMaroon
    Font.Height = 16
    Font.Name = 'Arial'
    Font.Style = [fsBold]
  end
  inherited spSkinLabel1: TspSkinLabel
    Left = 384
    Top = 40
  end
  inherited spSkinLabel2: TspSkinLabel
    Left = 384
    Top = 80
  end
  inherited spSkinButton1: TspSkinButton
    Left = 1048
    Top = 568
    Width = 161
    Caption = 'Purchase selected'
  end
  inherited spSkinMemo1: TspSkinMemo
    Left = 384
    Top = 320
  end
  inherited spSkinScrollBar1: TspSkinScrollBar
    Left = 840
    Top = 320
  end
  inherited synthesismethod: TspSkinLabel
    Left = 512
    Top = 200
  end
  inherited polyphony: TspSkinLabel
    Left = 384
    Top = 120
  end
  inherited spSkinCheckGroup1: TspSkinCheckGroup
    Left = 864
    Top = 416
  end
  inherited category: TspSkinLabel
    Left = 584
    Top = 40
  end
  inherited produced: TspSkinLabel
    Left = 464
    Top = 120
  end
  inherited subcategory: TspSkinLabel
    Left = 584
    Top = 80
  end
  inherited osclist: TspSkinListBox
    Left = 864
    Top = 296
  end
  inherited filterlist: TspSkinListBox
    Left = 1112
    Top = 296
  end
  inherited suitablegenres: TspSkinListBox
    Left = 584
    Top = 120
  end
  inherited multitimbral: TspSkinLabel
    Left = 384
    Top = 160
  end
  inherited romsize: TspSkinLabel
    Left = 464
    Top = 160
  end
  inherited aftertouch: TspSkinLabel
    Left = 384
    Top = 240
  end
  inherited velosens: TspSkinLabel
    Left = 384
    Top = 200
  end
  inherited lfos: TspSkinLabel
    Left = 464
    Top = 200
  end
  inherited subosc: TspSkinLabel
    Left = 464
    Top = 240
  end
  inherited presetmem: TspSkinLabel
    Left = 384
    Top = 280
  end
  inherited keybinfo: TspSkinLabel
    Left = 696
    Top = 280
  end
  object AvailGearList: TspSkinListBox [47]
    Left = 16
    Top = 24
    Width = 361
    Height = 273
    HintImageIndex = 0
    TabOrder = 22
    DrawDefault = True
    SkinData = Form1.spSkinData1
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
    Sorted = True
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = 14
    Font.Name = 'Arial'
    Font.Style = []
    OnListBoxClick = AvailGearListListBoxClick
  end
  object spSkinButton2: TspSkinButton [48]
    Left = 1216
    Top = 568
    Width = 137
    Height = 25
    HintImageIndex = 0
    TabOrder = 23
    DrawDefault = True
    SkinData = Form1.spSkinData1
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
    ImageIndex = 0
    AlwaysShowLayeredFrame = False
    UseSkinSize = True
    UseSkinFontColor = True
    RepeatMode = False
    RepeatInterval = 100
    AllowAllUp = False
    CanFocused = False
    Down = False
    GroupIndex = 0
    Caption = 'Cancel'
    NumGlyphs = 1
    Spacing = 1
    ModalResult = 1
    OnClick = spSkinButton1Click
  end
  object GearToPurchase: TspSkinListBox [49]
    Left = 16
    Top = 336
    Width = 361
    Height = 225
    HintImageIndex = 0
    TabOrder = 24
    DrawDefault = True
    SkinData = Form1.spSkinData1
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
    OnListBoxClick = GearToPurchaseListBoxClick
  end
  object geartotalcost: TspSkinLabel [50]
    Left = 88
    Top = 568
    Width = 97
    Height = 17
    HintImageIndex = 0
    TabOrder = 25
    DrawDefault = True
    SkinData = Form1.spSkinData1
    SkinDataName = 'label'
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
    ShadowEffect = False
    ShadowColor = clBlack
    ShadowOffset = 0
    ShadowSize = 3
    ReflectionEffect = False
    ReflectionOffset = -5
    EllipsType = spetNoneEllips
    UseSkinSize = True
    UseSkinFontColor = True
    BorderStyle = bvFrame
    Caption = '0 '#8364
    AutoSize = False
  end
  object addbutton: TspSkinButton [51]
    Left = 240
    Top = 304
    Width = 65
    Height = 25
    HintImageIndex = 0
    TabOrder = 26
    DrawDefault = True
    SkinData = Form1.spSkinData1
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
    Caption = 'Add'
    NumGlyphs = 1
    Spacing = 1
    OnClick = addbuttonClick
  end
  object removebutton: TspSkinButton [52]
    Left = 312
    Top = 304
    Width = 65
    Height = 25
    HintImageIndex = 0
    TabOrder = 27
    DrawDefault = True
    SkinData = Form1.spSkinData1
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
    Caption = 'Remove'
    NumGlyphs = 1
    Spacing = 1
    Enabled = False
    OnClick = removebuttonClick
  end
end
