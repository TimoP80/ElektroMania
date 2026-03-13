object catalogselector: Tcatalogselector
  Left = 676
  Top = 482
  Width = 317
  Height = 229
  Caption = 'Selector'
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
  object lbl1: TLabel
    Left = 8
    Top = 8
    Width = 222
    Height = 13
    Caption = 'Select catalog number format for LABELNAME:'
  end
  object lst1: TListBox
    Left = 8
    Top = 24
    Width = 281
    Height = 121
    ItemHeight = 13
    TabOrder = 0
    OnClick = lst1Click
    OnDblClick = lst1DblClick
  end
  object btn1: TButton
    Left = 96
    Top = 152
    Width = 89
    Height = 25
    Caption = 'OK'
    ModalResult = 1
    TabOrder = 1
  end
end
