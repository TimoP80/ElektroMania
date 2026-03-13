object Engine_DebugWND: TEngine_DebugWND
  Left = 1088
  Top = 0
  BorderIcons = []
  BorderStyle = bsToolWindow
  Caption = 'Debug Messages'
  ClientHeight = 310
  ClientWidth = 801
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  FormStyle = fsStayOnTop
  OldCreateOrder = False
  Visible = True
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  PixelsPerInch = 96
  TextHeight = 13
  object Memo1: TMemo
    Left = 8
    Top = 8
    Width = 785
    Height = 265
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlack
    Font.Height = -11
    Font.Name = 'Lucida Console'
    Font.Style = []
    ParentFont = False
    ReadOnly = True
    ScrollBars = ssBoth
    TabOrder = 0
    WordWrap = False
  end
  object autoscroll: TCheckBox
    Left = 8
    Top = 284
    Width = 97
    Height = 17
    Caption = 'autoscroll'
    Checked = True
    State = cbChecked
    TabOrder = 1
  end
  object Timer1: TTimer
    Interval = 250
    OnTimer = Timer1Timer
    Left = 24
    Top = 312
  end
end
