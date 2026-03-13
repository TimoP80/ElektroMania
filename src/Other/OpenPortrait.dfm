object Form21: TForm21
  Left = 1105
  Top = 281
  Caption = 'Choose portrait'
  ClientHeight = 335
  ClientWidth = 559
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
    Top = 16
    Width = 91
    Height = 13
    Caption = 'Available portraits:'
  end
  object JvThumbnail1: TJvThumbnail
    Left = 280
    Top = 16
    Width = 256
    Height = 256
    Ctl3D = True
    ParentCtl3D = False
    TabOrder = 0
    Title = 'Image Preview'
    TitleColor = clBtnFace
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'Tahoma'
    TitleFont.Style = []
    ClientWidth = 248
    ClientHeight = 233
    AsButton = False
    MinimizeMemory = True
    StreamFileType = grJPG
    ShowTitle = True
    TitlePlacement = tpUp
    AutoLoad = False
    ShadowColor = clSilver
    ShowShadow = True
  end
  object Button1: TButton
    Left = 368
    Top = 288
    Width = 81
    Height = 25
    Caption = 'OK'
    ModalResult = 1
    TabOrder = 1
  end
  object Button2: TButton
    Left = 456
    Top = 288
    Width = 73
    Height = 25
    Caption = 'Cancel'
    ModalResult = 2
    TabOrder = 2
  end
  object JvListBox1: TJvListBox
    Left = 8
    Top = 32
    Width = 265
    Height = 241
    ItemHeight = 13
    Background.FillMode = bfmTile
    Background.Visible = False
    TabOrder = 3
    OnClick = JvListBox1Click
  end
end
