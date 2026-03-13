unit Game_ModSelector;

interface

uses
  GameEngineConfig, Engine_ModManager, JclFileUtils, Winapi.Windows, Winapi.Messages,
  System.SysUtils, ModInfo, ModInfoJSON, System.Variants,
  Engine_FileSystemFunctions, System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms,
  Vcl.Dialogs, SkinCtrls, Vcl.ExtCtrls, GR32_Image, Vcl.StdCtrls, SkinBoxCtrls,
  SkinData;

type
  TModSelector = class(TForm)
    spSkinData1:     TspSkinData;
    spCompressedStoredSkin1: TspCompressedStoredSkin;
    modlist:         TspSkinListBox;
    spSkinStdLabel1: TspSkinStdLabel;
    spSkinButton1:   TspSkinButton;
    spSkinButton2:   TspSkinButton;
    spSkinGroupBox1: TspSkinGroupBox;
    spSkinStdLabel2: TspSkinStdLabel;
    modtitle:        TspSkinLabel;
    spSkinStdLabel3: TspSkinStdLabel;
    modauthor:       TspSkinLabel;
    spSkinStdLabel4: TspSkinStdLabel;
    spSkinBevel1:    TspSkinBevel;
    moddescription:  TspSkinTextLabel;
    spSkinGroupBox2: TspSkinGroupBox;
    modimage: TImage32;
    procedure modlistListBoxClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  ModSelector: TModSelector;
  chosenmod:   string;
  themodinfo:  IXMLModInfoDBType;

procedure ModViewer_ListMods;

implementation
       uses Mainform, FormFactory;
{$R *.dfm}

procedure ModViewer_ListMods;
var
  i: integer;
  dirlist: TStrings;
begin
  chdir(gamepath + '\Data\Mods');
  dirlist := TStringList.Create;
  (GetFormInstance(TModSelector) as TModSelector).modlist.Clear;
  advbuildfilelist('*.', faDirectory, dirlist, amAny, []);
  for I := 0 to dirlist.Count - 1 do
  begin
    if (dirlist[i] <> '.') and (dirlist[i] <> '..') then
      (GetFormInstance(TModSelector) as TModSelector).modlist.Items.Add(dirlist[i]);
  end;
  chdir(gamepath);

end;


procedure TModSelector.modlistListBoxClick(Sender: TObject);
begin
  chosenmod  := modlist.Items[modlist.ItemIndex];
  themodinfo := GetModInfo(chosenmod);
  modtitle.Caption := themodinfo.Title;
  modauthor.Caption := themodinfo.Author;
  moddescription.Lines.Text := themodinfo.Description;
  if themodinfo.ModPic <> '' then
  begin
    //GetImageFromDatabaseIMG32('GFX\ModImages\' + themodinfo.ModPic, modimage, modimage);
  end else
  begin
    modimage.Bitmap.Assign(nil);
  end;
end;

end.
