object ImageGeneratorDialogForm: TImageGeneratorDialogForm
  Left = 0
  Top = 0
  Caption = 'Image Generator'
  ClientHeight = 480
  ClientWidth = 640
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object PromptMemo: TMemo
    Left = 8
    Top = 8
    Width = 625
    Height = 121
    Lines.Strings = (
      'A futuristic cityscape with flying cars and neon signs.')
    TabOrder = 0
  end
  object GenerateButton: TButton
    Left = 8
    Top = 135
    Width = 75
    Height = 25
    Caption = 'Generate'
    TabOrder = 1
    OnClick = GenerateButtonClick
  end
  object Image1: TImage
    Left = 8
    Top = 166
    Width = 625
    Height = 306
  end
end
