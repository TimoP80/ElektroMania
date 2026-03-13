object EditorForm: TEditorForm
  Left = 0
  Top = 0
  Caption = 'JSON Editor'
  ClientHeight = 480
  ClientWidth = 640
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poScreenCenter
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 640
    Height = 41
    Align = alTop
    TabOrder = 0
    object LoadButton: TButton
      Left = 8
      Top = 8
      Width = 75
      Height = 25
      Caption = 'Load JSON'
      TabOrder = 0
      OnClick = LoadButtonClick
    end
  end
  object TreeView1: TTreeView
    Left = 0
    Top = 41
    Width = 640
    Height = 439
    Align = alClient
    Indent = 19
    TabOrder = 1
  end
  object OpenDialog1: TOpenDialog
    DefaultExt = '.json'
    Filter = 'JSON files (*.json)|*.json'
    InitialDir = '..\ArtistData'
    Left = 120
    Top = 8
  end
end