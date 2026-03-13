unit FolderViewer;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms,
  Vcl.Dialogs, strutils_, Vcl.StdCtrls, Vcl.ComCtrls, Vcl.ImgList, Samplelibraries, Vcl.Menus,
  System.ImageList;

type
  TForm26 = class(TForm)
    TreeView1:     TTreeView;
    ListView1:     TListView;
    Button1:       TButton;
    ImageList1:    TImageList;
    ImageList2:    TImageList;
    ImageList3:    TImageList;
    PopupMenu1:    TPopupMenu;
    AddFolder1:    TMenuItem;
    InsertFolder1: TMenuItem;
    RemoveFolder1: TMenuItem;
    PopupMenu2:    TPopupMenu;
    AddFile1:      TMenuItem;
    DeleteFile1:   TMenuItem;
    procedure Button1Click(Sender: TObject);
    procedure TreeView1Click(Sender: TObject);
    procedure AddFolder1Click(Sender: TObject);
    procedure InsertFolder1Click(Sender: TObject);
    procedure RemoveFolder1Click(Sender: TObject);
    procedure AddFile1Click(Sender: TObject);
    procedure DeleteFile1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form26:    TForm26;
  selfolder: IXMLFolderType;

procedure refreshFoldercontents;
function FmtFileSize(Size: int64): string;
function FmtFileSizeBinary(Size: int64): string;

implementation

uses DataEditor, Gamestructures;

function FindTreeNode(Name: string): TTreeNode;
var
  t: integer;
begin
  debug('Find tree homo node '+name);
  Result := nil;
  for t := 0 to Form26.TreeView1.Items.Count - 1 do
  begin
    if form26.TreeView1.Items[t].Text = Name then
    begin
      Result := form26.TreeView1.Items[t];
      exit;
    end;

  end;
  debug('bullshit man not found');
end;

procedure refreshFoldercontents;
var
  root: TTreeNode;
  newnode, findnode: TTreeNode;
  str: string;
  parent, rootfolder, subfolder: string;
  cnt, x, s: integer;
  z: TTreenode;
begin
  form26.TreeView1.Items.Clear;
  form26.listview1.Clear;
  root := Form26.TreeView1.Items.Add(nil, thesamplelib.Name);
  root.ImageIndex := 1;
  root.selectedIndex := 1;
  for s := 0 to thesamplelib.FileSystem.Count - 1 do
  begin
    str := thesamplelib.filesystem.folder[s].Name;
    if pos('\', str) <> 0 then
    begin
      cnt := wordcount(str, ['\']);
      rootfolder := extractword(1, str, ['\']);
      findnode := FindTreeNode(rootfolder);

      for x := 2 to cnt do
      begin
        subfolder := extractword(x, str, ['\']);
        parent := extractword(x - 1, str, ['\']);

        newnode := findtreenode(parent);
        if (x = 2) and (findnode <> nil) and (newnode = nil) then
        begin
          if findtreenode(subfolder) = nil then
          begin
            z := form26.TreeView1.Items.addchild(findnode, subfolder);
            z.imageindex := 0;
            z.selectedindex := 0;
          end;
        end else
        if (newnode <> nil) then
        begin
          if findtreenode(subfolder) = nil then
          begin
            z := form26.TreeView1.Items.addchild(newnode, subfolder);
            z.imageindex := 0;
            z.selectedindex := 0;
          end;

        end;

      end;

    end else
    begin
      z := form26.TreeView1.Items.addchild(root,
        thesamplelib.filesystem.folder[s].Name);
      z.imageindex := 0;
      z.selectedindex := 0;
    end;

  end;

  form26.treeview1.FullExpand;
end;

{$R *.dfm}

procedure TForm26.Button1Click(Sender: TObject);
begin
  modalresult := mrOk;
end;

function GetFolder(Name: string): IXMLFolderType;
var
  t: integer;
begin
  Result := nil;
  for t := 0 to thesamplelib.filesystem.Count - 1 do
  begin
    if thesamplelib.filesystem.folder[t].Name = Name then
    begin
      Result := thesamplelib.filesystem.folder[t];
      exit;
    end;

  end;

end;

function FmtFileSizeBinary(Size: int64): string;
begin
  if Size >= $10000000000 then
    Result := Format('%.2f', [Size / $10000000000]) + ' Tb'
  else

  if Size >= $40000000 then
    Result := Format('%.2f', [Size / $40000000]) + ' Gb'

  else if Size >= $400 then
    Result := Format('%.2f', [Size / $400]) + ' Mb'
  else
  if Size < 1000 then
    Result := IntToStr(Size) + ' bytes'
  else
    Result := Format('%.2f', [Size / 1000]) + ' Kb';
end;


function FmtFileSize(Size: int64): string;
begin
  if Size >= $E8D4A51000 then
    Result := Format('%.2f', [Size / $E8D4A51000]) + ' Tb'
  else

  if Size >= $3B9ACA00 then
    Result := Format('%.2f', [Size / $3B9ACA00]) + ' Gb'

  else if Size >= $F4240 then
    Result := Format('%.2f', [Size / $F4240]) + ' Mb'
  else
  if Size < 1000 then
    Result := IntToStr(Size) + ' bytes'
  else
    Result := Format('%.2f', [Size / 1000]) + ' Kb';
end;


procedure TForm26.TreeView1Click(Sender: TObject);

var
  g: integer;
  thefilename: string;
  path: string;
  size: int64;
  t: TListItem;
begin

  if treeview1.selected.Level >= 2 then
  begin
    if treeview1.selected.Level = 2 then
      path := treeview1.selected.Parent.Text + '\' + treeview1.selected.Text
    else
    if treeview1.selected.Level = 3 then
      path := treeview1.selected.Parent.Parent.Text + '\' +
        treeview1.selected.Parent.Text + '\' + treeview1.selected.Text;



    selfolder := GetFolder(path);
  end else

    selfolder := GetFolder(TreeView1.Selected.Text);

  listview1.Clear;
  listview1.Items.BeginUpdate;
  if selfolder <> nil then
  begin
    for g := 0 to selfolder.Count - 1 do
    begin
      t := ListView1.Items.add;
      thefilename := selfolder.File_[g].Text;
      if (extractfileext(thefilename) = '.wav') or
        (extractfileext(thefilename) = '.mp3') then
        t.ImageIndex := 0
      else
      if extractfileext(thefilename) = '.pdf' then
        t.ImageIndex := 1
      else
      if extractfileext(thefilename) = '.txt' then
        t.ImageIndex := 2
      else
      if extractfileext(thefilename) = '.jpg' then
        t.ImageIndex := 3
      else
      if extractfileext(thefilename) = '.png' then
        t.ImageIndex := 3
      else
      if (extractfileext(thefilename) = '.rar') or
        (extractfileext(thefilename) = '.zip') then
        t.ImageIndex := 4
      else
      if extractfileext(thefilename) = '.sf2' then
        t.ImageIndex := 5
      else
      if (extractfileext(thefilename) = '.avi') or
        (extractfileext(thefilename) = '.mpg') then
        t.ImageIndex := 7
      else
        t.ImageIndex := 6;
      t.Caption := thefilename;
      size := selfolder.file_[g].size;
      t.subitems.add(FmtFileSize(size));
    end;

  end;
  listview1.Items.EndUpdate;

end;

procedure TForm26.AddFolder1Click(Sender: TObject);

begin
  selfolder := thesamplelib.FileSystem.Add;
  selfolder.Name := inputbox('New folder', 'Enter name for the new folder:', '');
  refreshFoldercontents;
end;

procedure TForm26.InsertFolder1Click(Sender: TObject);
begin
  selfolder := thesamplelib.FileSystem.Insert(treeview1.Selected.index);
  selfolder.Name := inputbox('New folder', 'Enter name for the new folder:', '');
  refreshFoldercontents;

end;

procedure TForm26.RemoveFolder1Click(Sender: TObject);
begin
  //  MessageDlg('selected:' + IntToStr(treeview1.selected.index), mtWarning, [mbOK], 0);
  if treeview1.selected.index = -1 then
    exit;
  thesamplelib.FileSystem.Delete(treeview1.Selected.Index);
  Refreshfoldercontents;
end;

procedure TForm26.AddFile1Click(Sender: TObject);
var
  thefile: IXMLFileType;
begin
  thefile := selfolder.Add;
  thefile.Text := inputbox('New file', 'Enter name for the file:', '');
  thefile.Size := StrToInt(inputbox('New file', 'Enter size for file:', '0'));
  treeview1click(nil);
end;

procedure TForm26.DeleteFile1Click(Sender: TObject);
begin
  selfolder.Delete(ListView1.Selected.index);
  treeview1click(nil);

end;

end.
