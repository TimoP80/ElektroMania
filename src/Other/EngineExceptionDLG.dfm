object EngineExDLG: TEngineExDLG
  Left = 210
  Top = 168
  BorderIcons = []
  BorderStyle = bsDialog
  Caption = 'EngineExDLG'
  ClientHeight = 407
  ClientWidth = 652
  Color = clBtnFace
  Constraints.MinWidth = 200
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  KeyPreview = True
  OldCreateOrder = False
  Position = poScreenCenter
  ShowHint = True
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  OnKeyDown = FormKeyDown
  OnPaint = FormPaint
  OnResize = FormResize
  OnShow = FormShow
  DesignSize = (
    652
    407)
  PixelsPerInch = 96
  TextHeight = 13
  object BevelDetails: TBevel
    Left = 3
    Top = 91
    Width = 642
    Height = 9
    Anchors = [akLeft, akTop, akRight]
    Shape = bsTopLine
  end
  object OkBtn: TButton
    Left = 548
    Top = 12
    Width = 75
    Height = 25
    Anchors = [akTop, akRight]
    TabOrder = 1
    Caption = '&OK'
    Default = True
    ModalResult = 1
  end
  object DetailsBtn: TButton
    Left = 548
    Top = 42
    Width = 75
    Height = 25
    Hint = 'Show or hide additional information|'
    Anchors = [akTop, akRight]
    TabOrder = 3
    Caption = '&Details'
    Enabled = False
    OnClick = DetailsBtnClick
  end
  object TextLabel: TMemo
    Left = 56
    Top = 8
    Width = 486
    Height = 75
    Hint = 'Use Ctrl+C to copy the report to the clipboard'
    Anchors = [akLeft, akTop, akRight]
    BorderStyle = bsNone
    Ctl3D = True
    Lines.Strings = (
      'TextLabel')
    ParentColor = True
    ParentCtl3D = False
    ReadOnly = True
    TabOrder = 0
    WantReturns = False
  end
  object DetailsMemo: TMemo
    Left = 4
    Top = 101
    Width = 618
    Height = 274
    Anchors = [akLeft, akTop, akRight, akBottom]
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Courier New'
    Font.Style = []
    ParentColor = True
    ParentFont = False
    ReadOnly = True
    ScrollBars = ssBoth
    TabOrder = 2
    WantReturns = False
    WordWrap = False
    ScrollBars = ssBoth
  end
  object spSkinScrollBar1: TScrollBar
    Left = 4
    Top = 376
    Width = 613
    Height = 17
    TabOrder = 4
    Kind = sbHorizontal
  end
  object spSkinScrollBar2: TScrollBar
    Left = 616
    Top = 103
    Width = 17
    Height = 274
    TabOrder = 5
    Kind = sbVertical
  end
  end
  object Panel1: TPanel
    Left = 120
    Top = 88
    Width = 185
    Height = 41
    TabOrder = 6
  end
end
