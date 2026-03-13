unit Game_ImageSelector;

interface

uses
  System.Masks, Engine_FileSystemFunctions, Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms,
GameStructures,  Vcl.Dialogs, Vcl.StdCtrls, SkinCtrls, SkinBoxCtrls, Vcl.ExtCtrls;

type
  TForm36 = class(TForm)
    spSkinListBox1: TspSkinListBox;
    spSkinStdLabel1: TspSkinStdLabel;
    Image1:        TImage;
    spSkinButton1: TspSkinButton;
    spSkinButton2: TspSkinButton;
    chosenimage:   TspSkinLabel;
    procedure spSkinListBox1ListBoxClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form36:         TForm36;
  path:           string;
  photolist:      TStrings;
  // implement this later
  coverimagelist: TStrings;

procedure BuildList(var lst: TStrings; const msk: string);
procedure ListImages(lst: TStrings; checkinuse: boolean = False);

implementation

uses MainForm, Math;

function CheckIfImageInUse(const img: string): boolean;
var
  u, t: integer;
begin
  Result := False;
  for t := 0 to gameartists.Count - 1 do
  begin
    for u := 0 to gameartists.Band[t].Members.Count - 1 do
    begin
      if gameartists.Band[t].Members.Artist[u].MemberPhoto = img then
      begin
        Result := True;
        exit;
      end;

    end;
  end;

end;

procedure BuildList(var lst: TStrings; const msk: string);
var
  t: integer;
begin
  lst := TStringList.Create;

  lst.Clear;
  for t := 0 to  Photos.numfiles - 1 do
  begin
    if MatchesMask(Photos.files[t].filename, msk) then
    begin
      lst.Add(extractfilename(Photos.files[t].filename));
    end;

  end;

end;

procedure ListImages(lst: TStrings; checkinuse: boolean = False);
var
  t: integer;
  f, z, x: integer;
  inuselist: TStrings;
begin
  inuselist := TStringList.Create;
  inuselist.Clear;
  for z := 0 to predefartists.Count - 1 do
  begin
    for f := 0 to predefartists.band[z].members.Count - 1 do
    begin
      if predefartists.band[z].Members.Artist[f].MemberPhoto <> '' then
      begin
       // debug(predefartists.band[z].Members.Artist[f].firstname + ' ' +
       //   predefartists.band[z].Members.Artist[f].LastName + ' is using photo ' +
       //   predefartists.band[z].Members.Artist[f].MemberPhoto);
        inuselist.add(predefartists.band[z].Members.Artist[f].MemberPhoto);
      end;
    end;
  end;

  form36.spSkinListBox1.Clear;
  for t := 0 to lst.Count - 1 do
  begin
    if checkinuse = True then
    begin
      if inuselist.IndexOf(lst[t]) = -1 then
        form36.spSkinListBox1.Items.Add(lst[t]);

    end else
      form36.spSkinListBox1.Items.Add(lst[t]);
  end;
end;

{$R *.dfm}

procedure TForm36.spSkinListBox1ListBoxClick(Sender: TObject);
begin
  LoadImageFromVFS(path + '\' + spskinlistbox1.items[spskinlistbox1.ItemIndex],
    image1.picture);
  chosenimage.Caption := spskinlistbox1.Items[spskinlistbox1.ItemIndex];
end;

end.
