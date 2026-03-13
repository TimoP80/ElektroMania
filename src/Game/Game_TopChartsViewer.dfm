object Form32: TForm32
  Left = 925
  Top = 370
  AutoScroll = False
  BorderIcons = []
  Caption = 'Music Charts'
  ClientHeight = 515
  ClientWidth = 739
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
  object spSkinStdLabel1: TLabel
    Left = 40
    Top = 16
    Width = 65
    Height = 13
    Caption = 'Select Genre:'
  end
  object spSkinStdLabel2: TLabel
    Left = 368
    Top = 424
    Width = 65
    Height = 13
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    Caption = 'Game date:'
    ParentFont = False
  end
  object spSkinStdLabel3: TLabel
    Left = 16
    Top = 416
    Width = 78
    Height = 13
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    Caption = 'Chart Legend:'
    ParentFont = False
  end
  object spSkinStdLabel4: TLabel
    Left = 48
    Top = 440
    Width = 89
    Height = 13
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBackground
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    Caption = 'LW = Last week'
    ParentFont = False
  end
  object spSkinStdLabel5: TLabel
    Left = 48
    Top = 456
    Width = 189
    Height = 13
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clGreen
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    Caption = 'Sales = Global sales since release'
    ParentFont = False
  end
  object spSkinStdLabel6: TLabel
    Left = 48
    Top = 472
    Width = 145
    Height = 13
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clMaroon
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    Caption = 'CW = # of weeks on chart'
    ParentFont = False
  end
  object spSkinStdLabel7: TLabel
    Left = 360
    Top = 448
    Width = 77
    Height = 13
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    Caption = 'Set new date:'
    ParentFont = False
  end
  object genreList: TComboBox
    Left = 40
    Top = 32
    Width = 289
    Height = 21
    TabOrder = 0
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = 14
    Font.Name = 'Arial'
    Font.Style = []
    ParentFont = False
    Style = csDropDownList
  end
  object spSkinListView1: TListView
    Left = 8
    Top = 64
    Width = 721
    Height = 337
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = 14
    Font.Name = 'Arial'
    Font.Style = []
    ParentFont = False
    TabOrder = 1
    ViewStyle = vsReport
    Columns = <
      item
        Caption = 'Pos.'
        Width = 35
      end
      item
        Caption = 'Artist'
        Width = 177
      end
      item
        Caption = 'Release'
        Width = 195
      end
      item
        Caption = 'LW'
        Width = 30
      end
      item
        Caption = 'Sales LW'
        Width = 90
      end
      item
        Caption = 'Record Label'
        Width = 142
      end
      item
        Caption = 'CW'
      end>
  end
  object spSkinButton1: TButton
    Left = 320
    Top = 472
    Width = 105
    Height = 33
    TabOrder = 2
    Caption = 'Close'
    ModalResult = 1
  end
  object spSkinButton2: TButton
    Left = 552
    Top = 24
    Width = 105
    Height = 25
    TabOrder = 3
    Caption = 'GenerateCharts'
    OnClick = spSkinButton2Click
  end
  object spSkinXFormButton1: TButton
    Left = 408
    Top = 24
    Width = 129
    Height = 25
    TabOrder = 4
    Caption = 'Simulate week Sales'
    OnClick = spSkinXFormButton1Click
  end
  object gamedate: TLabel
    Left = 440
    Top = 416
    Width = 169
    Height = 17
    TabOrder = 5
    BorderStyle = bvFrame
    AutoSize = False
  end
  object spSkinButton3: TButton
    Left = 344
    Top = 24
    Width = 57
    Height = 25
    TabOrder = 6
    Caption = 'testsave'
    OnClick = spSkinButton3Click
  end
  object spSkinButton4: TButton
    Left = 592
    Top = 472
    Width = 137
    Height = 33
    TabOrder = 7
    Caption = 'Clear all sales data!'
    OnClick = spSkinButton4Click
  end
  object spSkinDateEdit1: TDateTimePicker
    Left = 440
    Top = 448
    Width = 169
    Height = 21
    Date = 45960.000000000000000000
    Time = 0.600000000000000000
    TabOrder = 8
    OnDateChange = spSkinDateEdit1DateChange
  end
