object MinimalMainForm: TMinimalMainForm
  Left = 0
  Top = 0
  Caption = 'ElektroMania Minimal'
  ClientHeight = 480
  ClientWidth = 640
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Menu = MainMenu1
  Position = poScreenCenter
  TextHeight = 13
  object MainMenu1: TMainMenu
    Left = 32
    Top = 8
    object FileMenu: TMenuItem
      Caption = '&File'
      object OpenEditorItem: TMenuItem
        Caption = 'Open &Editor'
        OnClick = OpenEditorItemClick
      end
      object N1: TMenuItem
        Caption = '-'
      end
      object ExitItem: TMenuItem
        Caption = 'E&xit'
        OnClick = ExitItemClick
      end
    end
  end
end
