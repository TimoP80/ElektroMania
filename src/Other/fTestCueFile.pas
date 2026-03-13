unit fTestCueFile;

interface

uses
  Classes,
  ComCtrls,
  Forms,
  Buttons,
  ExtCtrls,
  StdCtrls,
  Dialogs,
  Controls,
  SysUtils,
  CueFile;

type
  TfmTestCueFile = class(TForm)
    pnlButtons: TPanel;
    pnlSource: TPanel;
    pnlOutput: TPanel;
    OpenDialog: TOpenDialog;
    SaveDialog: TSaveDialog;
    memSource: TMemo;
    memOutput: TMemo;
    splSourceOutput: TSplitter;
    btnOpen: TButton;
    btnSave: TButton;
    btnExecute: TButton;
    procedure btnExecuteClick(Sender: TObject);
    procedure btnSaveClick(Sender: TObject);
    procedure btnOpenClick(Sender: TObject);
    procedure memSourceChange(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
  private
    FCueFile: TCueFile;
  public
    property CueFile : TCueFile read FCueFile write FCueFile;
  end;

var
  fmTestCueFile: TfmTestCueFile;

implementation

{$R *.DFM}


procedure TfmTestCueFile.FormCreate(Sender: TObject);
begin
  FCueFile := TCueFile.Create(nil);
end;

procedure TfmTestCueFile.FormDestroy(Sender: TObject);
begin
  if Assigned(FCueFile) then
    FCueFile.Free;
end;

procedure TfmTestCueFile.btnOpenClick(Sender: TObject);
begin
  if OpenDialog.Execute then
  begin
    memSource.Clear;
    memSource.Lines.LoadFromFile(OpenDialog.FileName);
  end;
end;

procedure TfmTestCueFile.btnSaveClick(Sender: TObject);
begin
  if SaveDialog.Execute then
    memSource.Lines.SaveToFile(SaveDialog.FileName);
end;

procedure TfmTestCueFile.btnExecuteClick(Sender: TObject);
begin
  memSource.Lines.SaveToStream(CueFile.SourceStream);
  CueFile.Execute;
  memOutput.Clear;
  memOutput.Lines.LoadFromStream(CueFile.ListStream);
end;

procedure TfmTestCueFile.memSourceChange(Sender: TObject);
begin
  btnSave.Enabled := memSource.Text > '';
end;

end.    
