unit EditorForm;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ComCtrls, Vcl.ExtCtrls,
  System.JSON, ArtistBandData, ArtistBandJSON;

type
  TEditorForm = class(TForm)
    Panel1: TPanel;
    LoadButton: TButton;
    TreeView1: TTreeView;
    OpenDialog1: TOpenDialog;
    procedure LoadButtonClick(Sender: TObject);
  private
    procedure PopulateTree(const Artist: TArtistBandData);
  public
    { Public declarations }
  end;

var
  EditorFormInstance: TEditorForm;

implementation

{$R *.dfm}

procedure TEditorForm.LoadButtonClick(Sender: TObject);
var
  Artist: TArtistBandData;
  ErrorLog: TStringList;
begin
  if OpenDialog1.Execute then
  begin
    ErrorLog := TStringList.Create;
    try
      if LoadArtistFromJSON(OpenDialog1.FileName, Artist, ErrorLog) then
      begin
        PopulateTree(Artist);
      end
      else
      begin
        ShowMessage('Error loading JSON file: ' + ErrorLog.Text);
      end;
    finally
      ErrorLog.Free;
    end;
  end;
end;

procedure TEditorForm.PopulateTree(const Artist: TArtistBandData);
var
  RootNode, Node: TTreeNode;
  i: integer;
begin
  TreeView1.Items.Clear;
  RootNode := TreeView1.Items.Add(nil, Artist.Name);
  RootNode.Expand(False);

  TreeView1.Items.AddChild(RootNode, 'ID: ' + Artist.ID);
  TreeView1.Items.AddChild(RootNode, 'Real Name: ' + Artist.RealName);
  TreeView1.Items.AddChild(RootNode, 'Is a band: ' + BoolToStr(Artist.IsBand, True));
  TreeView1.Items.AddChild(RootNode, 'Country: ' + Artist.Country);
  TreeView1.Items.AddChild(RootNode, 'City: ' + Artist.City);

  Node := TreeView1.Items.AddChild(RootNode, 'Genres');
  for i := 0 to Artist.GenreCount - 1 do
  begin
    TreeView1.Items.AddChild(Node, Artist.Genres[i].Name + ' (' + Artist.Genres[i].SubGenre + ')');
  end;
  
  Node := TreeView1.Items.AddChild(RootNode, 'Members');
  for i := 0 to Artist.MemberCount - 1 do
  begin
    TreeView1.Items.AddChild(Node, Artist.Members[i].Name + ' (' + Artist.Members[i].Role + ')');
  end;
end;

end.