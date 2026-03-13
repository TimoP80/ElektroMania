object Form20: TForm20
  Left = 335
  Top = 122
  AutoScroll = False
  BorderIcons = []
  Caption = 'Recording Contract Editor'
  ClientHeight = 481
  ClientWidth = 721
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
  object Image1: TImage
    Left = 15
    Top = 8
    Width = 698
    Height = 121
    Center = True
    Transparent = True
  end
  object Label1: TLabel
    Left = 16
    Top = 152
    Width = 72
    Height = 13
    Caption = 'Contract start:'
  end
  object Label2: TLabel
    Left = 24
    Top = 184
    Width = 67
    Height = 13
    Caption = 'Contract end:'
  end
  object contractstart: TEdit
    Left = 104
    Top = 144
    Width = 185
    Height = 21
    TabOrder = 0
  end
  object contractend: TEdit
    Left = 104
    Top = 176
    Width = 185
    Height = 21
    TabOrder = 1
  end
  object GroupBox1: TGroupBox
    Left = 16
    Top = 208
    Width = 313
    Height = 113
    Caption = 'Release royalty rates:'
    TabOrder = 2
    object Label3: TLabel
      Left = 8
      Top = 32
      Width = 54
      Height = 13
      Caption = 'Artist gets:'
    end
    object Label4: TLabel
      Left = 136
      Top = 32
      Width = 153
      Height = 13
      Caption = '% of all sales (digital, CD, Vinyl)'
    end
    object Label5: TLabel
      Left = 8
      Top = 64
      Width = 124
      Height = 13
      Caption = 'Label keeps the remaining'
    end
    object Label6: TLabel
      Left = 208
      Top = 64
      Width = 51
      Height = 13
      Caption = '% of sales'
    end
    object artistpercentage: TEdit
      Left = 72
      Top = 24
      Width = 57
      Height = 21
      TabOrder = 0
      OnKeyUp = artistpercentageKeyUp
    end
    object labelpercentage: TEdit
      Left = 144
      Top = 56
      Width = 57
      Height = 21
      TabOrder = 1
      OnKeyUp = labelpercentageKeyUp
    end
  end
  object GroupBox2: TGroupBox
    Left = 16
    Top = 328
    Width = 313
    Height = 105
    Caption = 'Live performance royalty rates'
    TabOrder = 3
    object Label7: TLabel
      Left = 8
      Top = 32
      Width = 54
      Height = 13
      Caption = 'Artist gets:'
    end
    object Label8: TLabel
      Left = 136
      Top = 32
      Width = 149
      Height = 13
      Caption = '% of ticket sales (live, DJ sets)'
    end
    object Label9: TLabel
      Left = 8
      Top = 72
      Width = 49
      Height = 13
      Caption = 'Remaining'
    end
    object Label10: TLabel
      Left = 136
      Top = 72
      Width = 128
      Height = 13
      Caption = '% goes to the record label'
    end
    object artistperclive: TEdit
      Left = 72
      Top = 24
      Width = 57
      Height = 21
      TabOrder = 0
    end
    object labelperclive: TEdit
      Left = 72
      Top = 64
      Width = 57
      Height = 21
      TabOrder = 1
    end
  end
  object GroupBox3: TGroupBox
    Left = 336
    Top = 208
    Width = 377
    Height = 113
    Caption = 'Release production advance payments'
    TabOrder = 4
    object Label11: TLabel
      Left = 8
      Top = 24
      Width = 156
      Height = 13
      Caption = 'The band will receive minimum of'
    end
    object Label12: TLabel
      Left = 8
      Top = 64
      Width = 46
      Height = 13
      Caption = 'and up to'
    end
    object Label13: TLabel
      Left = 192
      Top = 56
      Width = 152
      Height = 39
      Caption = 
        #8364' of monetary assistance for '#13#10'buying equipment and software'#13#10'on' +
        ' each new production'
    end
    object minassistance: TEdit
      Left = 168
      Top = 16
      Width = 121
      Height = 21
      TabOrder = 0
    end
    object maxassistance: TEdit
      Left = 64
      Top = 56
      Width = 121
      Height = 21
      TabOrder = 1
    end
  end
  object Button1: TButton
    Left = 552
    Top = 448
    Width = 81
    Height = 25
    Caption = 'OK'
    ModalResult = 1
    TabOrder = 5
  end
  object Button2: TButton
    Left = 640
    Top = 448
    Width = 73
    Height = 25
    Caption = 'Cancel'
    ModalResult = 2
    TabOrder = 6
  end
  object GroupBox4: TGroupBox
    Left = 336
    Top = 328
    Width = 377
    Height = 105
    Caption = 'Releases'
    TabOrder = 7
    object Label14: TLabel
      Left = 8
      Top = 32
      Width = 104
      Height = 13
      Caption = 'The artist can release'
    end
    object Label15: TLabel
      Left = 208
      Top = 32
      Width = 53
      Height = 13
      Caption = 'singles and'
    end
    object Label16: TLabel
      Left = 8
      Top = 56
      Width = 353
      Height = 41
      AutoSize = False
      Caption = 
        'during the duration of this contract. Any additional tracks requ' +
        'ire a new'#13#10'contract to be written.'
      WordWrap = True
    end
    object Label17: TLabel
      Left = 328
      Top = 32
      Width = 33
      Height = 13
      Caption = 'albums'
    end
    object singlereq: TEdit
      Left = 136
      Top = 24
      Width = 65
      Height = 21
      TabOrder = 0
    end
    object albumreq: TEdit
      Left = 272
      Top = 24
      Width = 49
      Height = 21
      TabOrder = 1
    end
  end
  object dsaSkinAdapter1: TdsaSkinAdapter
    SkinData = Form1.spSkinData1
    AdapterType = dsaUseNames
    TabsBGTransparent = False
    AutoAddNames = True
    AutoAddClasses = False
    LabelSubclass.Strings = (
      'Label1'
      'Label2'
      'Label3'
      'Label4'
      'Label5'
      'Label6'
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
      'Label1'
      'Label2'
      'Label3'
      'Label4'
      'Label5'
      'Label6'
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
      'Label17')
    VScrollSkinDataName = 'vscrollbar'
    HScrollSkinDataName = 'hscrollbar'
    ButtonSubclass.Strings = (
      'Button1'
      'Button2')
    EditSubclass.Strings = (
      'contractstart'
      'contractend'
      'artistpercentage'
      'labelpercentage'
      'artistperclive'
      'labelperclive'
      'minassistance'
      'maxassistance'
      'singlereq'
      'albumreq')
    GroupBoxSubclass.Strings = (
      'GroupBox1'
      'GroupBox2'
      'GroupBox3'
      'GroupBox4')
    Version = 'SkinAdapter Version 5.10'
    ButtonSkinDataName = 'resizebutton'
    SpeedButtonSkinDataName = 'resizetoolbutton'
    ButtonUseSkinSize = False
    SpeedButtonUseSkinSize = False
    PanelSkinDataName = 'panel'
    ToolBarSkinDataName = 'resizetoolpanel'
    CoolBarSkinDataName = 'panel'
    Left = 512
    Top = 88
  end
end
