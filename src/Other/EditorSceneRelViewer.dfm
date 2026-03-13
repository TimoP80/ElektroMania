object Form46: TForm46
  Left = 0
  Top = 151
  BorderIcons = []
  Caption = 'Scene Release Viewer'
  ClientHeight = 774
  ClientWidth = 1264
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 16
    Top = 16
    Width = 83
    Height = 13
    Caption = 'Release name:'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object relname: TLabel
    Left = 120
    Top = 16
    Width = 785
    Height = 17
    AutoSize = False
  end
  object relgrp: TLabel
    Left = 120
    Top = 48
    Width = 225
    Height = 21
    AutoSize = False
  end
  object Label4: TLabel
    Left = 16
    Top = 176
    Width = 24
    Height = 13
    Caption = 'NFO:'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label5: TLabel
    Left = 720
    Top = 176
    Width = 42
    Height = 13
    Caption = 'File list:'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label6: TLabel
    Left = 16
    Top = 80
    Width = 42
    Height = 13
    Caption = 'Source:'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object relsrc: TLabel
    Left = 120
    Top = 80
    Width = 225
    Height = 17
    AutoSize = False
  end
  object Image1: TImage
    Left = 16
    Top = 192
    Width = 673
    Height = 521
    Center = True
    Visible = False
  end
  object Label19: TLabel
    Left = 16
    Top = 112
    Width = 44
    Height = 13
    Caption = 'Format:'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object scenerelfmt: TLabel
    Left = 120
    Top = 112
    Width = 201
    Height = 17
    AutoSize = False
  end
  object Label20: TLabel
    Left = 16
    Top = 144
    Width = 93
    Height = 13
    Caption = 'Release Validity:'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object isproper: TLabel
    Left = 120
    Top = 144
    Width = 473
    Height = 17
    AutoSize = False
  end
  object Label2: TLabel
    Left = 16
    Top = 48
    Width = 72
    Height = 13
    Caption = 'Released by:'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object nfoviewer: TMemo
    Left = 16
    Top = 192
    Width = 697
    Height = 521
    Font.Charset = OEM_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Terminal'
    Font.Style = []
    ParentFont = False
    ScrollBars = ssBoth
    TabOrder = 0
    WordWrap = False
  end
  object GroupBox1: TGroupBox
    Left = 16
    Top = 192
    Width = 697
    Height = 521
    Caption = 'ID3 Tag Information'
    TabOrder = 3
    Visible = False
    object Label3: TLabel
      Left = 5
      Top = 64
      Width = 44
      Height = 13
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Title'
    end
    object Label7: TLabel
      Left = 8
      Top = 96
      Width = 41
      Height = 13
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Artist'
    end
    object Label8: TLabel
      Left = 16
      Top = 160
      Width = 33
      Height = 13
      Alignment = taRightJustify
      Caption = 'Length'
    end
    object Label9: TLabel
      Left = 128
      Top = 160
      Width = 41
      Height = 13
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'BPM'
    end
    object Label10: TLabel
      Left = 256
      Top = 160
      Width = 43
      Height = 13
      Caption = 'Publisher'
    end
    object Label11: TLabel
      Left = 8
      Top = 216
      Width = 45
      Height = 13
      Caption = 'Comment'
    end
    object Label12: TLabel
      Left = 16
      Top = 192
      Width = 29
      Height = 13
      Caption = 'Genre'
    end
    object Label13: TLabel
      Left = 8
      Top = 128
      Width = 41
      Height = 13
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Album'
    end
    object Label14: TLabel
      Left = 16
      Top = 32
      Width = 37
      Height = 13
      Caption = 'Track #'
    end
    object Label15: TLabel
      Left = 208
      Top = 32
      Width = 30
      Height = 13
      Caption = 'Disc #'
    end
    object Label16: TLabel
      Left = 275
      Top = 192
      Width = 22
      Height = 13
      Alignment = taRightJustify
      Caption = 'Year'
    end
    object Label17: TLabel
      Left = 393
      Top = 192
      Width = 32
      Height = 13
      Alignment = taRightJustify
      Caption = 'Bitrate'
    end
    object Label18: TLabel
      Left = 514
      Top = 192
      Width = 39
      Height = 13
      Alignment = taRightJustify
      Caption = 'Encoder'
    end
    object title: TEdit
      Left = 55
      Top = 61
      Width = 601
      Height = 21
      TabOrder = 0
    end
    object artist: TEdit
      Left = 56
      Top = 88
      Width = 601
      Height = 21
      TabOrder = 1
    end
    object len: TEdit
      Left = 56
      Top = 152
      Width = 73
      Height = 21
      TabOrder = 2
    end
    object bpm: TEdit
      Left = 176
      Top = 152
      Width = 65
      Height = 21
      TabOrder = 3
    end
    object publisher: TEdit
      Left = 304
      Top = 152
      Width = 353
      Height = 21
      TabOrder = 4
    end
    object comment: TMemo
      Left = 56
      Top = 216
      Width = 601
      Height = 145
      TabOrder = 5
    end
    object genre: TEdit
      Left = 56
      Top = 184
      Width = 153
      Height = 21
      TabOrder = 6
    end
    object album: TEdit
      Left = 56
      Top = 120
      Width = 601
      Height = 21
      TabOrder = 7
    end
    object tracknum: TEdit
      Left = 56
      Top = 24
      Width = 105
      Height = 21
      TabOrder = 8
    end
    object discnum: TEdit
      Left = 240
      Top = 24
      Width = 105
      Height = 21
      TabOrder = 9
    end
    object year: TEdit
      Left = 304
      Top = 184
      Width = 73
      Height = 21
      TabOrder = 10
    end
    object bitrate: TEdit
      Left = 432
      Top = 184
      Width = 73
      Height = 21
      TabOrder = 11
    end
    object encoder: TEdit
      Left = 560
      Top = 184
      Width = 97
      Height = 21
      TabOrder = 12
    end
  end
  object filelist: TListView
    Left = 719
    Top = 195
    Width = 521
    Height = 521
    Columns = <
      item
        Caption = 'Filename'
        Width = 350
      end
      item
        Caption = 'File size'
        Width = 90
      end
      item
        Caption = 'Type'
        Width = 75
      end>
    GridLines = True
    RowSelect = True
    TabOrder = 1
    ViewStyle = vsReport
    OnClick = filelistClick
  end
  object Button1: TButton
    Left = 624
    Top = 736
    Width = 145
    Height = 25
    Caption = 'Close window'
    ModalResult = 1
    TabOrder = 2
  end
  object dsaSkinAdapter1: TdsaSkinAdapter
    SkinData = Form1.spSkinData1
    AdapterType = dsaUseNames
    TabsBGTransparent = False
    AutoAddNames = True
    AutoAddClasses = False
    LabelSubclass.Strings = (
      'Label1'
      'relname'
      'Label2'
      'relgrp'
      'Label4'
      'Label5'
      'Label6'
      'relsrc'
      'Label3'
      'Label7'
      'Label8'
      'Label9'
      'Label10'
      'Label11'
      'Label12'
      'Label13'
      'Label14'
      'Label15'
      'Label16'
      'Label17'
      'Label18'
      'Label1'
      'relname'
      'Label2'
      'relgrp'
      'Label4'
      'Label5'
      'Label6'
      'relsrc'
      'Label3'
      'Label7'
      'Label8'
      'Label9'
      'Label10'
      'Label11'
      'Label12'
      'Label13'
      'Label14'
      'Label15'
      'Label16'
      'Label17'
      'Label18'
      'Label1'
      'relname'
      'Label2'
      'relgrp'
      'Label4'
      'Label5'
      'Label6'
      'relsrc'
      'Label3'
      'Label7'
      'Label8'
      'Label9'
      'Label10'
      'Label11'
      'Label12'
      'Label13'
      'Label14'
      'Label15'
      'Label16'
      'Label17'
      'Label18'
      'Label19'
      'scenerelfmt'
      'Label1'
      'relname'
      'Label2'
      'relgrp'
      'Label4'
      'Label5'
      'Label6'
      'relsrc'
      'Label3'
      'Label7'
      'Label8'
      'Label9'
      'Label10'
      'Label11'
      'Label12'
      'Label13'
      'Label14'
      'Label15'
      'Label16'
      'Label17'
      'Label18'
      'Label19'
      'scenerelfmt'
      'Label1'
      'relname'
      'Label2'
      'relgrp'
      'Label4'
      'Label5'
      'Label6'
      'relsrc'
      'Label3'
      'Label7'
      'Label8'
      'Label9'
      'Label10'
      'Label11'
      'Label12'
      'Label13'
      'Label14'
      'Label15'
      'Label16'
      'Label17'
      'Label18'
      'Label19'
      'scenerelfmt'
      'Label20'
      'isproper'
      'Label1'
      'relname'
      'Label2'
      'relgrp'
      'Label4'
      'Label5'
      'Label6'
      'relsrc'
      'Label3'
      'Label7'
      'Label8'
      'Label9'
      'Label10'
      'Label11'
      'Label12'
      'Label13'
      'Label14'
      'Label15'
      'Label16'
      'Label17'
      'Label18'
      'Label19'
      'scenerelfmt'
      'Label20'
      'isproper')
    ScrollSubclass.Strings = (
      'nfoviewer'
      'comment')
    VScrollSkinDataName = 'vscrollbar'
    HScrollSkinDataName = 'hscrollbar'
    ButtonSubclass.Strings = (
      'Button1')
    EditSubclass.Strings = (
      'title'
      'artist'
      'len'
      'bpm'
      'publisher'
      'genre'
      'album'
      'tracknum'
      'discnum'
      'year'
      'bitrate'
      'encoder')
    ListViewSubclass.Strings = (
      'filelist')
    GroupBoxSubclass.Strings = (
      'GroupBox1')
    Version = 'SkinAdapter Version 5.31'
    ButtonSkinDataName = 'resizebutton'
    SpeedButtonSkinDataName = 'resizetoolbutton'
    ButtonUseSkinSize = False
    SpeedButtonUseSkinSize = False
    PanelSkinDataName = 'panel'
    ToolBarSkinDataName = 'resizetoolpanel'
    CoolBarSkinDataName = 'panel'
    Left = 408
    Top = 200
  end
end
