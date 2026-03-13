object Form4: TForm4
  Left = 57
  Top = 192
  Width = 931
  Height = 619
  Caption = 'Web browser test'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object Button1: TButton
    Left = 16
    Top = 8
    Width = 137
    Height = 25
    Caption = 'Load page'
    TabOrder = 0
    OnClick = Button1Click
  end
  object EdgeBrowser1: TEdgeBrowser
    Left = 8
    Top = 40
    Width = 905
    Height = 513
    TabOrder = 1
    OnNavigationStarting = EdgeBrowser1NavigationStarting
    OnNavigationCompleted = EdgeBrowser1NavigationCompleted
    OnTitleChanged = EdgeBrowser1TitleChanged
  end
  object ProgressBar1: TProgressBar
    Left = 672
    Top = 560
    Width = 241
    Height = 17
    TabOrder = 2
  end
end
