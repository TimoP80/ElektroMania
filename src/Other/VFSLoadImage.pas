(*

This unit is a replacement for the editor image loading so
that the images are not required to be present in folders but
just in GlobalGFX.packfile or the mod specific GFX pack

*)
unit VFSLoadImage;

interface

uses
  gameengineconfig, md5, engine_filesystemfunctions, Windows, Messages,
GameStructures,  SysUtils, vfsengine, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, GR32_Image, GR32, GR32_Layers, GR32_RangeBars, GR32_LowLevel,
  GR32_System, GR32_Containers, GR32_RepaintOpt, GR32_Resamplers, Vcl.ExtCtrls;

type
  TForm4 = class(TForm)
    Label1:          TLabel;
    Label2:          TLabel;
    folderslist:     TListBox;
    fileslist:       TListBox;
    Button1:         TButton;
    Button2:         TButton;
    fileinfo:        TGroupBox;
    Label3:          TLabel;
    fullpath:        TLabel;
    Label5:          TLabel;
    uncmpsize:       TLabel;
    cmpsize:         TLabel;
    Label8:          TLabel;
    Label4:          TLabel;
    fileofs:         TLabel;
    Label6:          TLabel;
    filemd5:         TLabel;
    Label7:          TLabel;
    add_date:        TLabel;
    Label9:          TLabel;
    orig_date:       TLabel;
    pinuse_lbl:      TLabel;
    portrait_in_use: TLabel;
    Label10: TLabel;
    vfsloc: TLabel;
    dimensions: TLabel;
    Label12: TLabel;
    Image321: TImage32;
    procedure folderslistClick(Sender: TObject);
    procedure fileslistClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form4:        TForm4;
  pathrequired: boolean;
  checkportraitusage: boolean;
  filterfolder: string;
  selectedfilename: string;
  selectedfullname: string;

procedure GFXLoader_RefreshVFSFolderList;
procedure GFXLoader_RefreshVFSFolderContents(path: string);
procedure GFXLoader_RestrictFolder(filter: string);
procedure GFXLoader_ToggleCharacterCheck(state: boolean);
procedure GFXLoader_SetCurrentSelection(filename: string);

implementation

uses MainForm, dataeditor, artistpool_predefined;

{$R *.dfm}

procedure GFXLoader_SetCurrentSelection(filename: string);
begin
  form4.fileslist.ItemIndex := form4.fileslist.items.IndexOf(filename);
  if form4.fileslist.ItemIndex <> -1 then
    Form4.fileslistClick(nil);
end;

procedure GFXLoader_ToggleCharacterCheck(state: boolean);
begin
  case state of
    False:
    begin
      form4.pinuse_lbl.Visible := False;
      form4.portrait_in_use.Visible := False;
      checkportraitusage := False;
    end;
    True:
    begin
      form4.pinuse_lbl.Visible := True;
      form4.portrait_in_use.Visible := True;
      checkportraitusage := True;
    end;
  end;

end;

procedure GFXLoader_RestrictFolder(filter: string);
begin
  filterfolder := filter;
end;

procedure GFXLoader_RefreshVFSFolderContents(path: string);
var
  z, t: integer;
begin
  form4.Image321.Bitmap.Assign(nil);
  form4.fileslist.Clear;


  for z := 0 to Modgfxcnt - 1 do
  begin
    for t := 0 to Modgfx[z].vfsrec.numfiles - 1 do
    begin
      if extractfilepath(Modgfx[z].vfsrec.files[t].filename) = path then
      begin
        if form4.fileslist.items.IndexOf(extractfilename(Modgfx[z].vfsrec.files[t].filename)) = -1 then
        form4.fileslist.items.add(extractfilename(Modgfx[z].vfsrec.files[t].filename));
      end;
    end;
  end;


    for t := 0 to photos.numfiles - 1 do
  begin
    if extractfilepath(photos.files[t].filename) = path then
    begin
      form4.fileslist.items.add(extractfilename(photos.files[t].filename));
    end;
  end;


  for t := 0 to globalgfx.numfiles - 1 do
  begin
    if extractfilepath(GlobalGFX.files[t].filename) = path then
    begin
      form4.fileslist.items.add(extractfilename(GlobalGFX.files[t].filename));
    end;
  end;

end;

procedure GFXLoader_RefreshVFSFolderList;
var
  z,t: integer;
begin
  form4.folderslist.Clear;


  for z := 0 to Modgfxcnt - 1 do
  begin
    for t := 0 to Modgfx[z].vfsrec.numfiles - 1 do
    begin
      (*if extractfilepath(Modgfx[z].vfsrec.files[t].filename) = path then
      begin
        form4.filelist.items.add(extractfilename(Modgfx[z].vfsrec.files[t].filename));
      end;  *)
       if filterfolder <> '' then
    begin
      if (Form4.folderslist.Items.IndexOf(extractfilepath(Modgfx[z].vfsrec.files[t].filename)) =
        -1) and (extractfilepath(Modgfx[z].vfsrec.files[t].filename) = filterfolder) then
      begin
        form4.folderslist.items.add(extractfilepath(Modgfx[z].vfsrec.files[t].filename));
      end;
    end else
    begin
      if (Form4.folderslist.Items.IndexOf(extractfilepath(Modgfx[z].vfsrec.files[t].filename)) =
        -1) then
      begin
        form4.folderslist.items.add(extractfilepath(Modgfx[z].vfsrec.files[t].filename));
      end;
    end;

    end;
  end;


  for t := 0 to GlobalGFX.numfiles - 1 do
  begin
    if filterfolder <> '' then
    begin
      if (Form4.folderslist.Items.IndexOf(extractfilepath(GlobalGFX.files[t].filename)) =
        -1) and (extractfilepath(GlobalGFX.files[t].filename) = filterfolder) then
      begin
        form4.folderslist.items.add(extractfilepath(GlobalGFX.files[t].filename));
      end;
    end else
    begin
      if (Form4.folderslist.Items.IndexOf(extractfilepath(GlobalGFX.files[t].filename)) =
        -1) then
      begin
        form4.folderslist.items.add(extractfilepath(GlobalGFX.files[t].filename));
      end;
    end;

  end;


  for t := 0 to photos.numfiles - 1 do
  begin
    if filterfolder <> '' then
    begin
      if (Form4.folderslist.Items.IndexOf(extractfilepath(photos.files[t].filename)) =
        -1) and (extractfilepath(photos.files[t].filename) = filterfolder) then
      begin
        form4.folderslist.items.add(extractfilepath(photos.files[t].filename));
      end;
    end else
    begin
      if (Form4.folderslist.Items.IndexOf(extractfilepath(photos.files[t].filename)) =
        -1) then
      begin
        form4.folderslist.items.add(extractfilepath(photos.files[t].filename));
      end;
    end;

  end;


  if filterfolder <> '' then
  begin
    form4.folderslist.ItemIndex := 0;
    form4.folderslistClick(nil);
  end;

end;


procedure TForm4.folderslistClick(Sender: TObject);
begin
  GFXLoader_RefreshVFSFolderContents(folderslist.items[folderslist.ItemIndex]);
end;

procedure TForm4.fileslistClick(Sender: TObject);
var
  x, Y: integer;
  location: string;
  thepackfile: vfs_header_rec;
  fileind: integer;
  portraitwasinuse: boolean;
begin
  fileinfo.Enabled := True;
  vfs_cleanup(GlobalGFX, gamepath + '\Data\Temp');
 // GetImageFromDatabaseIMG32(folderslist.Items[folderslist.ItemIndex] +
 //   fileslist.Items[fileslist.ItemIndex], Image321, Image321);
  fullpath.Caption := folderslist.Items[folderslist.ItemIndex] +
    fileslist.Items[fileslist.ItemIndex];
  selectedfilename := fileslist.Items[fileslist.ItemIndex];
  selectedfullname := folderslist.Items[folderslist.ItemIndex] +
    fileslist.Items[fileslist.ItemIndex];
  for x:=0 to Modgfxcnt-1 do
  begin
    fileind := vfs_get_file_index(modgfx[x].vfsrec, selectedfullname);
   if fileind<>-1 then
   begin
   location := modgfx[x].vfsrec.packfilename;
   thepackfile := modgfx[x].vfsrec;
   break;
   end;

  end;

   if fileind=-1 then
  begin
  fileind := vfs_get_file_index(photos, selectedfullname);
   location := photos.packfilename;
   thepackfile := photos;
  end;


 if fileind=-1 then
  begin
  fileind := vfs_get_file_index(GlobalGFX, selectedfullname);
   location := GlobalGFX.packfilename;
   thepackfile := globalgfx;
  end;

  if fileind <> -1 then
  begin
  vfsloc.Caption := location;
    debug('Thepackfile        : '+thepackfile.packfilename);
    debug('data block size    : '+inttostr(thepackfile.datablocksize));

    cmpsize.Caption  := format('%d bytes', [thepackfile.files[fileind].size_compressed]);
    uncmpsize.Caption := format('%d bytes',
      [thepackfile.files[fileind].size_uncompressed]);
    dimensions.Caption := inttostr(Image321.Bitmap.width)+'x'+inttostr(Image321.Bitmap.Height);
    fileofs.Caption  := format('%d', [thepackfile.files[fileind].file_offset]);
    filemd5.Caption  := lowercase(MD5DigestToStr(thepackfile.files[fileind].md5checksum));
    add_date.Caption := datetimetostr(thepackfile.files[fileind].file_added);
    orig_date.Caption := datetimetostr(thepackfile.files[fileind].file_date);
  end;
  if checkportraitusage = True then
  begin
    portraitwasinuse := False;
    for x := 0 to predefartists.Count - 1 do
    begin
      for y := 0 to predefartists.Band[x].Members.Count - 1 do
      begin
        if predefartists.Band[x].Members.Artist[y].MemberPhoto = selectedfilename then
        begin
          portrait_in_use.Caption :=
            'In use: ' + predefartists.Band[x].Members.Artist[y].FirstName +
            ' ' + predefartists.Band[x].Members.Artist[y].LastName +
            ' of ' + predefartists.Band[x].Name;
          portraitwasinuse := True;
        end;
      end;
    end;
    if portraitwasinuse = False then
      portrait_in_Use.Caption := 'Not used';
  end;

end;

end.
