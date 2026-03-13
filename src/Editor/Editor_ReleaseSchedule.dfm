object RelSchedEditor: TRelSchedEditor
  Left = 540
  Top = 396
  AutoScroll = False
  BorderIcons = []
  Caption = 'Release Schedule Editor'
  ClientHeight = 523
  ClientWidth = 1124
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
    Top = 8
    Width = 83
    Height = 13
    Caption = 'Generator listing:'
  end
  object Label2: TLabel
    Left = 392
    Top = 24
    Width = 63
    Height = 13
    Caption = 'Trigger date:'
  end
  object Label3: TLabel
    Left = 664
    Top = 168
    Width = 38
    Height = 13
    Caption = 'Format:'
  end
  object Label4: TLabel
    Left = 392
    Top = 120
    Width = 74
    Height = 13
    Caption = 'Name override:'
  end
  object Label5: TLabel
    Left = 392
    Top = 168
    Width = 76
    Height = 13
    Caption = 'Minimum tracks:'
  end
  object Label6: TLabel
    Left = 480
    Top = 168
    Width = 80
    Height = 13
    Caption = 'Maximum tracks:'
  end
  object Label7: TLabel
    Left = 568
    Top = 168
    Width = 77
    Height = 13
    Caption = '# of exclusives:'
  end
  object Label8: TLabel
    Left = 392
    Top = 248
    Width = 95
    Height = 13
    Caption = 'Hype text override:'
  end
  object Label9: TLabel
    Left = 799
    Top = 16
    Width = 166
    Height = 13
    Caption = 'Cover Images and additional data:'
  end
  object Label10: TLabel
    Left = 504
    Top = 24
    Width = 39
    Height = 13
    Caption = 'mindays'
  end
  object Label11: TLabel
    Left = 576
    Top = 24
    Width = 43
    Height = 13
    Caption = 'maxdays'
  end
  object Label12: TLabel
    Left = 392
    Top = 72
    Width = 49
    Height = 13
    Caption = 'Generate:'
  end
  object lbl2: TLabel
    Left = 392
    Top = 208
    Width = 96
    Height = 13
    Caption = 'Disc count override:'
  end
  object lbl5: TLabel
    Left = 24
    Top = 272
    Width = 30
    Height = 13
    Caption = 'Disc #'
  end
  object ListView1: TListView
    Left = 8
    Top = 24
    Width = 369
    Height = 417
    Columns = <
      item
        Caption = 'Date'
        Width = 80
      end
      item
        Caption = 'Generation type'
        Width = 120
      end
      item
        Caption = 'Name override'
        Width = 165
      end>
    RowSelect = True
    TabOrder = 0
    ViewStyle = vsReport
    OnClick = ListView1Click
  end
  object generatetype: TComboBox
    Left = 392
    Top = 88
    Width = 185
    Height = 21
    ItemHeight = 13
    TabOrder = 2
    OnClick = generatetypeClick
    Items.Strings = (
      'Album'
      'Single'
      'Compilation')
  end
  object nameoverride: TEdit
    Left = 392
    Top = 136
    Width = 393
    Height = 21
    TabOrder = 3
    OnKeyUp = nameoverrideKeyUp
  end
  object mintracks: TEdit
    Left = 392
    Top = 184
    Width = 81
    Height = 21
    TabOrder = 4
    OnKeyUp = mintracksKeyUp
  end
  object maxtracks: TEdit
    Left = 480
    Top = 184
    Width = 81
    Height = 21
    TabOrder = 5
    OnKeyUp = maxtracksKeyUp
  end
  object exclusives: TEdit
    Left = 568
    Top = 184
    Width = 81
    Height = 21
    TabOrder = 6
    OnKeyUp = exclusivesKeyUp
  end
  object hypetext: TMemo
    Left = 392
    Top = 264
    Width = 401
    Height = 177
    TabOrder = 7
    OnKeyUp = hypetextKeyUp
  end
  object Button1: TButton
    Left = 8
    Top = 448
    Width = 89
    Height = 25
    Caption = 'Add'
    TabOrder = 8
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 104
    Top = 448
    Width = 89
    Height = 25
    Caption = 'Delete'
    TabOrder = 9
    OnClick = Button2Click
  end
  object Button3: TButton
    Left = 688
    Top = 448
    Width = 105
    Height = 25
    Caption = 'Close'
    ModalResult = 1
    TabOrder = 10
  end
  object LabelSamplerFlag: TCheckBox
    Left = 584
    Top = 88
    Width = 201
    Height = 17
    Caption = 'Label sampler override'
    TabOrder = 11
    OnClick = rFlagClick
  end
  object Button7: TButton
    Left = 296
    Top = 448
    Width = 81
    Height = 25
    Caption = 'Init new flags'
    TabOrder = 12
    OnClick = Button7Click
  end
  object PageControl1: TPageControl
    Left = 800
    Top = 32
    Width = 321
    Height = 401
    ActivePage = TabSheet3
    TabOrder = 13
    object TabSheet1: TTabSheet
      Caption = 'Front Cover'
      object FrontCover: TImage
        Left = 9
        Top = 16
        Width = 256
        Height = 256
      end
      object Button4: TButton
        Left = 32
        Top = 288
        Width = 105
        Height = 25
        Caption = 'Choose'
        TabOrder = 0
        OnClick = Button4Click
      end
      object Button5: TButton
        Left = 144
        Top = 288
        Width = 105
        Height = 25
        Caption = 'Import'
        TabOrder = 1
        OnClick = Button5Click
      end
      object Button6: TButton
        Left = 88
        Top = 320
        Width = 105
        Height = 25
        Caption = 'Clear'
        TabOrder = 2
        OnClick = Button6Click
      end
    end
    object TabSheet2: TTabSheet
      Caption = 'Back Cover'
      ImageIndex = 1
      object BackCover: TImage
        Left = 9
        Top = 16
        Width = 256
        Height = 256
      end
      object Button8: TButton
        Left = 32
        Top = 288
        Width = 105
        Height = 25
        Caption = 'Choose'
        TabOrder = 0
        OnClick = Button8Click
      end
      object Button9: TButton
        Left = 144
        Top = 288
        Width = 105
        Height = 25
        Caption = 'Import'
        TabOrder = 1
      end
      object Button10: TButton
        Left = 88
        Top = 320
        Width = 105
        Height = 25
        Caption = 'Clear'
        TabOrder = 2
        OnClick = Button10Click
      end
    end
    object TabSheet3: TTabSheet
      Caption = 'Misc Data'
      ImageIndex = 2
      object lbl1: TLabel
        Left = 16
        Top = 40
        Width = 69
        Height = 13
        Caption = 'Mixing credits:'
      end
      object lbl3: TLabel
        Left = 24
        Top = 248
        Width = 30
        Height = 13
        Caption = 'Disc #'
      end
      object lbl4: TLabel
        Left = 24
        Top = 272
        Width = 20
        Height = 13
        Caption = 'Title'
      end
      object lbl6: TLabel
        Left = 24
        Top = 296
        Width = 26
        Height = 13
        Caption = 'Artist'
      end
      object chkgenmixed: TCheckBox
        Left = 16
        Top = 16
        Width = 241
        Height = 17
        Caption = 'Gemerate mixed album / compilation'
        TabOrder = 0
        OnClick = chkgenmixedClick
      end
      object lstdiscinfolist: TListBox
        Left = 16
        Top = 56
        Width = 289
        Height = 129
        ItemHeight = 13
        TabOrder = 1
        OnClick = lstdiscinfolistClick
      end
      object btn1: TButton
        Left = 40
        Top = 200
        Width = 73
        Height = 25
        Caption = 'Add'
        TabOrder = 2
        OnClick = btn1Click
      end
      object btn2: TButton
        Left = 120
        Top = 200
        Width = 73
        Height = 25
        Caption = 'Delete'
        TabOrder = 3
        OnClick = btn2Click
      end
      object edt1: TEdit
        Left = 64
        Top = 240
        Width = 57
        Height = 21
        TabOrder = 4
        OnKeyUp = edt1KeyUp
      end
      object edt2: TEdit
        Left = 64
        Top = 264
        Width = 241
        Height = 21
        TabOrder = 5
        OnKeyUp = edt2KeyUp
      end
      object cbbmixartist: TComboBox
        Left = 64
        Top = 288
        Width = 241
        Height = 21
        ItemHeight = 13
        TabOrder = 6
        OnClick = cbbmixartistClick
      end
    end
  end
  object mindays: TEdit
    Left = 504
    Top = 40
    Width = 65
    Height = 21
    TabOrder = 14
    OnKeyUp = mindaysKeyUp
  end
  object maxdays: TEdit
    Left = 576
    Top = 40
    Width = 65
    Height = 21
    TabOrder = 15
    OnKeyUp = maxdaysKeyUp
  end
  object UpcomingFlag: TCheckBox
    Left = 584
    Top = 104
    Width = 209
    Height = 17
    Caption = 'Use upcoming releases only'
    TabOrder = 16
    OnClick = UpcomingFlagClick
  end
  object formatoverride: TComboBox
    Left = 664
    Top = 184
    Width = 113
    Height = 21
    ItemHeight = 13
    ItemIndex = 0
    TabOrder = 17
    Text = '(Random)'
    OnClick = formatoverrideClick
    Items.Strings = (
      '(Random)'
      'CD'
      'Digital'
      'Vinyl')
  end
  object edtdisccnt: TEdit
    Left = 392
    Top = 224
    Width = 81
    Height = 21
    TabOrder = 18
    OnKeyUp = edtdisccntKeyUp
  end
  object reldate: TJvDateEdit
    Left = 392
    Top = 40
    Width = 95
    Height = 21
    Date = 41065.000000000000000000
    Glyph.Data = {
      76020000424D760200000000000036000000280000000C0000000C0000000100
      2000000000004002000000000000000000000000000000000000C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D40000000000C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400000000000000
      000000000000C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D4000000000000000000000000000000000000000000C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D4000000000000000000000000000000
      0000000000000000000000000000C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400}
    ImageKind = ikCustom
    ButtonWidth = 16
    ShowNullDate = False
    TabOrder = 1
    OnClick = reldateClick
    DisabledColor = clSilver
  end
  object btn3: TButton
    Left = 8
    Top = 480
    Width = 185
    Height = 33
    Caption = 'Auto generate entries'
    TabOrder = 19
    OnClick = btn3Click
  end
  object btn4: TButton
    Left = 200
    Top = 448
    Width = 81
    Height = 25
    Caption = 'Clear'
    TabOrder = 20
    OnClick = btn4Click
  end
  object PictureChooser: TOpenPictureDialog
    Left = 668
    Top = 224
  end
end
