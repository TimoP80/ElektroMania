unit Game_CreateNewSong;

interface

uses
  Genres, Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms,
  HardwareEquipment, GameStructures, Vcl.Dialogs, SkinCtrls, SkinBoxCtrls,
  Vcl.StdCtrls, Vcl.Mask;

type
  TForm35 = class(TForm)
    spSkinStdLabel1: TspSkinStdLabel;
    newsongname:     TspSkinEdit;
    newsongusealias: TspSkinCheckRadioBox;
    newsongalias:    TspSkinComboBox;
    genre:           TspSkinStdLabel;
    spSkinButton1:   TspSkinButton;
    spSkinButton2:   TspSkinButton;
    newsonggenre:    TspSkinComboBox;
    spSkinStdLabel2: TspSkinStdLabel;
    newsongversion:  TspSkinEdit;
    spSkinStdLabel3: TspSkinStdLabel;
    newsongattribs:  TspSkinListBox;
    newsongattriblist: TspSkinComboBox;
    spSkinButton3:   TspSkinButton;
    spSkinButton4:   TspSkinButton;
    spSkinStdLabel4: TspSkinStdLabel;
    spSkinButton5:   TspSkinButton;
    spSkinStdLabel5: TspSkinStdLabel;
    hwlist:          TspSkinCheckListBox;
    spSkinCheckRadioBox1: TspSkinCheckRadioBox;
    spSkinComboBox1: TspSkinComboBox;
    spSkinStdLabel6: TspSkinStdLabel;
    songwriters:     TspSkinCheckListBox;
    procedure spSkinButton5Click(Sender: TObject);
    procedure spSkinButton3Click(Sender: TObject);
    procedure spSkinButton4Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form35: TForm35;

procedure Songcreator_UpdateHardwarelist;
procedure UpdateAttribList;
procedure UpdateMembrlist;
implementation

uses MainForm;

{$R *.dfm}

procedure UpdateAttribList;
var
  thegenr: IXMLSubGenreType;
  genre, subgenre: integer;
var
  t: integer;
begin
  subgenre := GetSubGenreIndex(returnsecondstringfrompath(
    Form35.newsonggenre.Text), genre);
  thegenr  := genredata.Genre[genre].Subgenre[subgenre];
  form35.newsongattriblist.items.Clear;
  for t := 0 to thegenr.GenreAttributes.Count - 1 do
  begin
    if form35.newsongattribs.Items.IndexOf(thegenr.genreattributes.attrib[t]) = -1 then
      form35.newsongattriblist.Items.Add(thegenr.genreattributes.attrib[t]);
  end;

end;

function FindGearItem(gear: string): IXMLGearItemType;
var
  t: integer;
begin
  Result := nil;
  for t := 0 to thehardwareequipment.Count - 1 do
  begin
    if thehardwareequipment.GearItem[t].Manufacturer + ' ' +
      thehardwareequipment.GearItem[t].Name = gear then
    begin
      Result := thehardwareequipment.GearItem[t];
      exit;
    end;

  end;

end;

procedure UpdateMembrlist;
var
  t: integer;
begin
  form35.songwriters.Clear;

  for t := 0 to playerband.Members.Count - 1 do
  begin
    form35.songwriters.Items.Add(playerband.Members.Artist[t].FirstName +
      ' ' + playerband.Members.Artist[t].LastName);
    ;
  end;

end;

procedure TForm35.spSkinButton5Click(Sender: TObject);
begin
  newsongname.Text := GenerateTrackNameEX(ReturnFirstStringFromPath(newsonggenre.Text));
end;

procedure Songcreator_UpdateHardwarelist;
var
  t: integer;
  item: IXMLGearItemType;
begin
  form35.hwlist.Clear;
  for t := 0 to PlayerBand.GearList.Hardware.Count - 1 do
  begin
    item := FindGearItem(playerband.GearList.Hardware.HWItem[t].Proto);
   if item<>nil then
   begin

    if (item.EquipmentFlags.Synth = True) or (item.EquipmentFlags.Effect = True) then
      form35.hwlist.Items.Add(playerband.GearList.Hardware.HWItem[t].Title);
      end else
      begin
      debug('null hardware item on player???');
      end;
  end;
end;

procedure TForm35.spSkinButton3Click(Sender: TObject);
begin
  newsongattribs.Items.add(newsongattriblist.Text);
  UpdateAttribList;
end;

procedure TForm35.spSkinButton4Click(Sender: TObject);
begin
  newsongattribs.items.Delete(newsongattribs.ItemIndex);
  UpdateAttribList;
end;

end.
