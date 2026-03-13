unit MinimalMainForm;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Menus;

type
  TMinimalMainForm = class(TForm)
    MainMenu1: TMainMenu;
    FileMenu: TMenuItem;
    OpenEditorItem: TMenuItem;
    N1: TMenuItem;
    ExitItem: TMenuItem;
    procedure OpenEditorItemClick(Sender: TObject);
    procedure ExitItemClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  MainForm: TMinimalMainForm;

implementation

{$R *.dfm}

uses EditorForm; // Placeholder, will be created next

procedure TMinimalMainForm.OpenEditorItemClick(Sender: TObject);
begin
  // Create and show the editor form
  with TEditorForm.Create(Self) do
  try
    ShowModal;
  finally
    Free;
  end;
end;

procedure TMinimalMainForm.ExitItemClick(Sender: TObject);
begin
  Close;
end;

end.
