object GenericGPTApiDialog: TGenericGPTApiDialog
  Left = 0
  Top = 0
  BorderIcons = []
  Caption = 'Generate text using Ollama'
  ClientHeight = 388
  ClientWidth = 618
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
    Width = 38
    Height = 13
    Caption = 'Prompt:'
  end
  object Label2: TLabel
    Left = 8
    Top = 168
    Width = 34
    Height = 13
    Caption = 'Result:'
  end
  object prompt: TMemo
    Left = 8
    Top = 27
    Width = 593
    Height = 135
    TabOrder = 0
  end
  object ollamaresult: TMemo
    Left = 8
    Top = 187
    Width = 593
    Height = 126
    TabOrder = 1
  end
  object Button1: TButton
    Left = 432
    Top = 328
    Width = 75
    Height = 25
    Caption = 'OK'
    ModalResult = 1
    TabOrder = 2
  end
  object Button2: TButton
    Left = 513
    Top = 328
    Width = 75
    Height = 25
    Caption = 'Cancel'
    ModalResult = 2
    TabOrder = 3
  end
  object Button3: TButton
    Left = 8
    Top = 347
    Width = 75
    Height = 25
    Caption = 'Generate'
    TabOrder = 4
    OnClick = Button3Click
  end
  object striplinebreaks: TCheckBox
    Left = 89
    Top = 357
    Width = 241
    Height = 15
    Caption = 'Strip linebreaks from output'
    TabOrder = 5
  end
end
