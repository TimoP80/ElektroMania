object Form1: TForm1
  Left = 486
  Top = 207
  AlphaBlend = True
  BorderIcons = []
  BorderStyle = bsDialog
  Caption = 'Elektromania - Main Menu'
  ClientHeight = 727
  ClientWidth = 1185
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Bitstream Vera Sans'
  Font.Style = []
  Menu = MainMenu1
  OldCreateOrder = False
  Position = poScreenCenter
  OnClose = FormClose
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 14
  object spSkinButton1: TButton
    Left = 950
    Top = 9
    Width = 104
    Height = 27
    Caption = 'Editor'
    TabOrder = 4
    OnClick = spSkinButton1Click
  end
  object spSkinButton2: TButton
    Left = 17
    Top = 681
    Width = 105
    Height = 27
    Caption = 'Quit'
    TabOrder = 3
    OnClick = spSkinButton2Click
  end
  object selectmod: TButton
    Left = 17
    Top = 146
    Width = 105
    Height = 27
    Caption = 'Select Mod'
    TabOrder = 2
    OnClick = selectmodClick
  end
  object spSkinButton4: TButton
    Left = 17
    Top = 78
    Width = 105
    Height = 26
    Caption = 'Load Game'
    TabOrder = 1
    OnClick = spSkinButton4Click
  end
  object spSkinButton5: TButton
    Left = 17
    Top = 45
    Width = 105
    Height = 27
    Caption = 'Start New Game'
    TabOrder = 0
    OnClick = spSkinButton5Click
  end
  object spSkinButton6: TButton
    Left = 17
    Top = 336
    Width = 105
    Height = 27
    Caption = 'Change Skin'
    TabOrder = 5
    OnClick = spSkinButton6Click
  end
  object spSkinXFormButton1: TButton
    Left = 1060
    Top = 9
    Width = 104
    Height = 27
    Caption = 'Preferences'
    TabOrder = 6
    OnClick = spSkinXFormButton1Click
  end
  object spSkinButton7: TButton
    Left = 17
    Top = 113
    Width = 105
    Height = 27
    Caption = 'Credits'
    TabOrder = 7
    OnClick = spSkinButton7Click
  end
  object modinstaller: TButton
    Left = 17
    Top = 181
    Width = 105
    Height = 27
    Caption = 'Mod Installer'
    TabOrder = 8
    OnClick = modinstallerClick
  end
  object WebBrowser1: TWebBrowser
    Left = 128
    Top = 42
    Width = 1036
    Height = 666
    TabOrder = 9
    ControlData = {
      4C000000136B0000D54400000000000000000000000000000000000000000000
      000000004C000000000000000000000001000000E0D057007335CF11AE690800
      2B2E126208000000000000004C0000000114020000000000C000000000000046
      8000000000000000000000000000000000000000000000000000000000000000
      00000000000000000100000000000000000000000000000000000000}
  end
  object spSkinButton3: TButton
    Left = 17
    Top = 392
    Width = 105
    Height = 25
    Caption = 'Register App'
    TabOrder = 10
    OnClick = spSkinButton3Click
  end
  object MainMenu1: TMainMenu
    Left = 416
    Top = 312
  end
  object genreXML: TXMLDocument
    Left = 384
    Top = 472
    DOMVendorDesc = 'Omni XML'
  end
  object countryXML: TXMLDocument
    Left = 288
    Top = 304
    DOMVendorDesc = 'MSXML'
  end
  object predefartistXML: TXMLDocument
    Left = 288
    Top = 512
    DOMVendorDesc = 'Omni XML'
  end
  object artistrandomXML: TXMLDocument
    Left = 328
    Top = 392
    DOMVendorDesc = 'Omni XML'
  end
  object songnamesXML: TXMLDocument
    Left = 384
    Top = 328
    DOMVendorDesc = 'Omni XML'
  end
  object ReleaseFormatsXML: TXMLDocument
    ParseOptions = [poAsyncLoad]
    Left = 320
    Top = 320
    DOMVendorDesc = 'MSXML'
  end
  object predefsongsXML: TXMLDocument
    Left = 256
    Top = 272
    DOMVendorDesc = 'MSXML'
  end
  object recordlabelsXML: TXMLDocument
    Left = 272
    Top = 456
    DOMVendorDesc = 'Omni XML'
  end
  object releasesXML: TXMLDocument
    Left = 312
    Top = 232
    DOMVendorDesc = 'Omni XML'
  end
  object ReleaseTemplatesXML: TXMLDocument
    Left = 408
    Top = 424
    DOMVendorDesc = 'Omni XML'
  end
  object equipmentcategoryXML: TXMLDocument
    Left = 352
    Top = 272
    DOMVendorDesc = 'MSXML'
  end
  object hardwareXML: TXMLDocument
    Left = 384
    Top = 272
    DOMVendorDesc = 'MSXML'
  end
  object Timer1: TTimer
    Interval = 100
    OnTimer = Timer1Timer
    Left = 416
    Top = 208
  end
  object CompilationNamesXML: TXMLDocument
    Left = 480
    Top = 448
    DOMVendorDesc = 'Omni XML'
  end
  object NameDatabaseXML: TXMLDocument
    Left = 448
    Top = 272
  end
  object SoftwareEquipmentXML: TXMLDocument
    ParseOptions = [poAsyncLoad]
    Left = 464
    Top = 504
    DOMVendorDesc = 'MSXML'
  end
  object MusicShopsXML: TXMLDocument
    ParseOptions = [poAsyncLoad]
    Left = 544
    Top = 528
    DOMVendorDesc = 'MSXML'
  end
  object SampleLibrariesXML: TXMLDocument
    ParseOptions = [poAsyncLoad]
    Left = 504
    Top = 504
    DOMVendorDesc = 'MSXML'
  end
  object savegameinfoXML: TXMLDocument
    ParseOptions = [poAsyncLoad]
    Left = 16
    Top = 8
    DOMVendorDesc = 'MSXML'
  end
  object GameArtistsXML: TXMLDocument
    ParseOptions = [poAsyncLoad]
    Left = 16
    Top = 64
    DOMVendorDesc = 'MSXML'
  end
  object GameRecordLabelsXML: TXMLDocument
    ParseOptions = [poAsyncLoad]
    Left = 40
    Top = 120
    DOMVendorDesc = 'MSXML'
  end
  object GameReleasesXML: TXMLDocument
    ParseOptions = [poAsyncLoad]
    Left = 80
    Top = 168
    DOMVendorDesc = 'MSXML'
  end
  object GameSongsXML: TXMLDocument
    ParseOptions = [poAsyncLoad]
    Left = 128
    Top = 160
    DOMVendorDesc = 'MSXML'
  end
  object GamePlayerDiaryXML: TXMLDocument
    ParseOptions = [poAsyncLoad]
    Left = 176
    Top = 184
    DOMVendorDesc = 'MSXML'
  end
  object GamePlayerEmailXML: TXMLDocument
    Left = 232
    Top = 176
    DOMVendorDesc = 'MSXML'
  end
  object gamemusicshopsXML: TXMLDocument
    ParseOptions = [poAsyncLoad]
    Left = 304
    Top = 168
    DOMVendorDesc = 'MSXML'
  end
  object EditorSceneGroupsXML: TXMLDocument
    Left = 480
    Top = 272
    DOMVendorDesc = 'Omni XML'
  end
  object EditorSceneReleasesXML: TXMLDocument
    Left = 448
    Top = 272
    DOMVendorDesc = 'Omni XML'
  end
  object GameSceneGroupsXML: TXMLDocument
    Left = 304
    Top = 96
    DOMVendorDesc = 'MSXML'
  end
  object GameSceneReleasesXML: TXMLDocument
    Left = 256
    Top = 8
    DOMVendorDesc = 'MSXML'
  end
  object BlogComments: TXMLDocument
    Left = 432
    Top = 144
    DOMVendorDesc = 'MSXML'
  end
  object LiveSetsXML: TXMLDocument
    Left = 416
    Top = 248
    DOMVendorDesc = 'MSXML'
  end
  object GameLivesetsXML: TXMLDocument
    Left = 352
    Top = 40
    DOMVendorDesc = 'MSXML'
  end
  object ModInfoXML: TXMLDocument
    Left = 576
    Top = 32
    DOMVendorDesc = 'MSXML'
  end
  object RecordLabelExport: TXMLDocument
    Left = 16
    Top = 640
    DOMVendorDesc = 'MSXML'
  end
  object releaseschedulesXML: TXMLDocument
    Left = 408
    DOMVendorDesc = 'MSXML'
  end
  object RadioShowsXML: TXMLDocument
    Left = 496
    Top = 24
    DOMVendorDesc = 'Omni XML'
  end
end
