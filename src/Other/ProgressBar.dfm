object Form11: TForm11
  Left = 834
  Top = 828
  AutoScroll = False
  BorderIcons = []
  Caption = 'Progress'
  ClientHeight = 143
  ClientWidth = 688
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
  object descr: TLabel
    Left = 19
    Top = 16
    Width = 653
    Height = 13
    AutoSize = False
  end
  object subdescr: TLabel
    Left = 16
    Top = 80
    Width = 393
    Height = 13
    AutoSize = False
  end
  object subsubdesc: TLabel
    Left = 416
    Top = 80
    Width = 257
    Height = 17
    AutoSize = False
  end
  object ProgressBar1: TProgressBar
    Left = 16
    Top = 40
    Width = 657
    Height = 25
    TabOrder = 0
  end
  object ProgressBar2: TProgressBar
    Left = 16
    Top = 96
    Width = 657
    Height = 25
    TabOrder = 1
  end
  object Timer1: TTimer
    Enabled = False
    Interval = 300
    OnTimer = Timer1Timer
    Left = 96
    Top = 16
  end
end
