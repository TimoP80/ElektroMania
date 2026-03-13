object StatsForm: TStatsForm
  Left = 0
  Top = 0
  Caption = 'ElektroMania - Game Data Statistics'
  ClientHeight = 700
  ClientWidth = 900
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poScreenCenter
  OnCreate = FormCreate
  TextHeight = 13
  object PanelTop: TPanel
    Left = 0
    Top = 0
    Width = 900
    Height = 60
    Align = alTop
    BevelOuter = bvNone
    Color = clNavy
    ParentBackground = False
    TabOrder = 0
    object LabelTitle: TLabel
      Left = 0
      Top = 0
      Width = 900
      Height = 60
      Align = alClient
      Alignment = taCenter
      Caption = 'ElektroMania - Game Data Statistics'
      Color = clNavy
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -21
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Layout = tlCenter
    end
  end
  object MemoStats: TMemo
    Left = 10
    Top = 70
    Width = 300
    Height = 200
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'Courier New'
    Font.Style = []
    ParentFont = False
    ReadOnly = True
    ScrollBars = ssVertical
    TabOrder = 1
  end
  object ListBoxReleases: TListBox
    Left = 10
    Top = 300
    Width = 300
    Height = 300
    ItemHeight = 13
    TabOrder = 2
    OnClick = ListBoxReleasesClick
  end
  object LabelReleases: TLabel
    Left = 10
    Top = 280
    Width = 51
    Height = 13
    Caption = 'Releases:'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object LabelDetails: TLabel
    Left = 320
    Top = 70
    Width = 82
    Height = 13
    Caption = 'Release Details:'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object MemoDetails: TMemo
    Left = 320
    Top = 90
    Width = 550
    Height = 510
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'Courier New'
    Font.Style = []
    ParentFont = False
    ReadOnly = True
    ScrollBars = ssBoth
    TabOrder = 3
    WordWrap = False
  end
  object ButtonClose: TButton
    Left = 10
    Top = 610
    Width = 100
    Height = 30
    Caption = 'Close'
    TabOrder = 4
    OnClick = ButtonCloseClick
  end
end

