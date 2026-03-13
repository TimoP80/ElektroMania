unit Game_CreateRelease;

interface

uses
  Winapi.Windows, GameStructures, Winapi.Messages, System.SysUtils, System.Variants, System.Classes,
GameEngineConfig,  RecordLabels, predefined_songs, Vcl.Graphics, Vcl.Controls, Vcl.Forms,
  Vcl.Dialogs, SkinCtrls, SkinBoxCtrls,GptApiLibrary,  Vcl.StdCtrls, Vcl.Mask, Vcl.Menus,
  SkinMenus, SkinData;

type
  TForm41 = class(TForm)
    spSkinStdLabel1:    TspSkinStdLabel;
    availsongs:         TspSkinListBox;
    spSkinButton1:      TspSkinButton;
    spSkinButton2:      TspSkinButton;
    spSkinStdLabel2:    TspSkinStdLabel;
    releasesongs:       TspSkinListBox;
    spSkinButton3:      TspSkinButton;
    spSkinButton4:      TspSkinButton;
    spSkinStdLabel3:    TspSkinStdLabel;
    releasename:        TspSkinEdit;
    spSkinStdLabel4:    TspSkinStdLabel;
    rellength:          TspSkinLabel;
    spSkinStdLabel5:    TspSkinStdLabel;
    relquality:         TspSkinLabel;
    spSkinRadioGroup1:  TspSkinRadioGroup;
    guestrelease:       TspSkinStdLabel;
    reclabellst:        TspSkinComboBox;
    userecordlabel:     TspSkinCheckRadioBox;
    spSkinStdLabel7:    TspSkinStdLabel;
    relgenre:           TspSkinLabel;
    usealias:           TspSkinCheckRadioBox;
    aliaslist:          TspSkinComboBox;
    spSkinStdLabel9:    TspSkinStdLabel;
    relsubmitlabel:     TspSkinLabel;
    spSkinStdLabel10:   TspSkinStdLabel;
    remixrequestlist:   TspSkinLabel;
    spSkinPopupMenu1:   TspSkinPopupMenu;
    Flagforremixing1:   TMenuItem;
    Removeremixrequest1: TMenuItem;
    spSkinTextLabel1:   TspSkinTextLabel;
    Chooseremixersforthistrack1: TMenuItem;
    spSkinStdLabel6:    TspSkinStdLabel;
    relinfotext: TspSkinMemo;
    spSkinScrollBar1: TspSkinScrollBar;
    spSkinButton5: TspSkinButton;
    procedure spSkinButton3Click(Sender: TObject);
    procedure spSkinButton4Click(Sender: TObject);
    procedure Flagforremixing1Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure Removeremixrequest1Click(Sender: TObject);
    procedure releasesongsListBoxClick(Sender: TObject);
    procedure reclabellstClick(Sender: TObject);
    procedure spSkinButton1Click(Sender: TObject);
    procedure spSkinButton5Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form41:           TForm41;
  releasesonglist:  TStrings;
  availsonguidlist: Tstrings;
  originaltext:     string;
  songquality:      integer;
  songqualitysum:   integer;
  recordquality:    integer;
  Recordqualitysum: integer;
  melodyquality:    integer;
  melodyqualitysum: integer;
  variationquality: integer;
  variationqualitysum: integer;
  originalityquality: integer;
  originalityqualitysum: integer;
  totallength:      integer;
  remixrequestslist: TStrings;

procedure RL_UpdateAliases;
procedure RL_UpdateAvailSongs;
procedure InitSongList;
procedure UpdateRecordLabels;
procedure GetLabelReleaseTypes(thelabel: IXMLRecordLabelType);

implementation

uses Game_MSGDialog, MainForm;

{$R *.dfm}

procedure RL_UpdateAliases;
var
  t: integer;
begin
  form41.aliaslist.items.Clear;
  for t := 0 to PlayerBand.Alt_Aliases.Count - 1 do
  begin
    Form41.aliaslist.Items.add(playerband.alt_aliases.Alias[t].Text);
  end;
end;

procedure GetLabelReleaseTypes(thelabel: IXMLRecordLabelType);
begin

(*

Valid types for artist release:
CD / Single
CD / Maxi
CD / Album
Vinyl / Single
Digital / Single
Digital / Album

*)
  form41.spSkinRadioGroup1.Items.Clear;
  if thelabel.releasesettings.Cd = True then
  begin
    form41.spSkinRadioGroup1.Items.Add('CD / Single');
    form41.spSkinRadioGroup1.Items.Add('CD / Maxi');
    form41.spSkinRadioGroup1.Items.Add('CD / Album');
  end;

  if thelabel.releasesettings.Vinyl = True then
  begin
    form41.spSkinRadioGroup1.Items.Add('Vinyl / Single');
  end;

  if thelabel.releasesettings.Digital = True then
  begin
    form41.spSkinRadioGroup1.Items.Add('Digital / Single');
    form41.spSkinRadioGroup1.Items.Add('Digital / Album');
  end;

end;

procedure UpdateRecordLabels;
var
  i: integer;
  labelname: string;
  playerlabel: integer;
begin
  playerlabel := getartistlabelindex(playerband.Name, gamerecordlabels);

  if playerlabel <> -1 then
  begin
    labelname := gamerecordlabels.RecordLabel[playerlabel].Name;
  end;

  form41.reclabellst.items.Clear;
  for I := 0 to gamerecordlabels.Count - 1 do
  begin
  // Ignore inactive labels
    if (gamerecordlabels.RecordLabel[i].ReleasesMainGenre + ' / ' +
      gamerecordlabels.RecordLabel[i].ReleasesSubGenre =
      playerband.BandMainGenre + ' / ' + playerband.BandSubGenre) and
      (gamerecordlabels.RecordLabel[i].Name <> labelname)
      and (gamerecordlabels.RecordLabel[i].LabelActive = true) then
    begin
      form41.reclabellst.items.add(gamerecordlabels.RecordLabel[i].Name);
    end;

  end;

end;


procedure RL_UpdateAvailSongs;
var
  t: integer;
begin
  form41.availsongs.Clear;
  availsonguidlist.Clear;
  for t := 0 to gamesongs.Count - 1 do
  begin
    // SHOW REMIXES ALSO!
    if (gamesongs.Song[t].Artist = playerband.Name) then
    begin
      if Form41.releasesongs.items.indexof(buildtracktitlenoartist(gamesongs.song[t]) +
        ' / (' + FormatDuration(gamesongs.song[t].length) + ')') = -1 then
       begin
        form41.availsongs.Items.Add(BuildTrackTitle(gamesongs.song[t]) +
          ' / (' + FormatDuration(gamesongs.song[t].length) + ')');
        availsonguidlist.Add(gamesongs.song[t].songuid);

        end;
    end;
  end;
end;


procedure InitSongList;
begin
  releasesonglist := TStringList.Create;
  remixrequestslist := TStringList.Create;
  form41.releasesongs.Clear;

end;


procedure UpdateReleaseStats;
var
  qualitytemp: integer;
  totallength: integer;
  sngind, t: integer;
  tempsong:  IXMLSongType;
begin
  songqualitysum := 0;
  Recordqualitysum := 0;
  melodyqualitysum := 0;
  variationqualitysum := 0;
  originalityqualitysum := 0;

  totallength := 0;
  for t := 0 to releasesonglist.Count - 1 do
  begin
    sngind := FindTrackByUID(releasesonglist[t], gamesongs,
      gamesongs.Count - 1, 0);
    if sngind <> -1 then
    begin
      tempsong := gamesongs.Song[sngind];
      Inc(totallength, tempsong.Length);

      Inc(melodyqualitysum, tempsong.Melody);
      Inc(variationqualitysum, tempsong.Variation);
      Inc(originalityqualitysum, tempsong.Originality);
      Inc(Recordqualitysum, tempsong.RecordQuality);
      Inc(songqualitysum, tempsong.SongQuality);
    end;

  end;
  qualitytemp := (melodyqualitysum + variationqualitysum + originalityqualitysum +
    Recordqualitysum + songqualitysum) div 5;
  songquality := qualitytemp div releasesonglist.Count;
  form41.relquality.Caption := IntToStr(songquality);
  form41.rellength.Caption := FormatDurationHourMinSec(totallength);
end;

procedure TForm41.spSkinButton3Click(Sender: TObject);
var
  selsong: integer;
begin
  if availsongs.ItemIndex <> -1 then
  begin
    selsong := FindTrackByuid(availsonguidlist[availsongs.ItemIndex], gamesongs, gamesongs.Count - 1);
    if selsong <> -1 then
    begin
      releasesonglist.Add(gamesongs[selsong].SongUID);
      if gamesongs[selsong].VersionName <> '' then
      begin
        releasesongs.Items.Add(gamesongs[selsong].Name + ' (' +
          gamesongs[selsong].VersionName + ') / (' + formatduration(
          gamesongs[selsong].Length) + ')');
      end else
      begin
        releasesongs.Items.Add(gamesongs[selsong].Name + ' / (' +
          formatduration(gamesongs[selsong].Length) + ')');
      end;
    end;
    RL_UpdateAvailSongs;
    UpdateReleaseStats;
  end;

end;

procedure UpdateRemixRequestList;
var
  lst: string;
  songind: integer;
  trackname: string;
  tempsong: IXMLSongType;
  t: integer;
begin
  lst := '';
  for t := 0 to remixrequestslist.Count - 1 do
  begin
    songind := findtrackbyuid(releasesonglist[StrToInt(remixrequestslist[t])], gamesongs, 0);
    if songind<>-1 then
    begin
    tempsong := gamesongs.Song[songind];
    trackname := tempsong.Name;

    lst := lst + trackname;
    if t < remixrequestslist.Count - 1 then
      lst := lst + ', ';
    end else
    begin
    debug('HOMO ERROR WITH SONG '+releasesonglist[StrToInt(remixrequestslist[t])]);
    enD;

  end;
  Form41.remixrequestlist.Caption := lst;

end;

procedure TForm41.spSkinButton4Click(Sender: TObject);
begin
  releasesonglist.Delete(Releasesongs.ItemIndex);
  releasesongs.items.Delete(Releasesongs.ItemIndex);
  RL_UpdateAvailSongs;
  UpdateReleaseStats;

end;

function GenerateAIPromptForCurrentRelease: string;
var
  i: integer;
begin
    Result := 'Generate a release description for a %GENRE% %FORMAT% release named %TITLE% by %ARTIST%. It was released by %RECORDLABEL%. It contains the tracks: %LISTTRACKS%.';
    Result := StringReplace(Result, '%GENRE%',
      ReturnSecondStringFromPath(form41.relgenre.caption), [rfReplaceAll]);
    Result := StringReplace(Result, '%TITLE%', form41.releasename.Text,
      [rfReplaceAll]);
    Result := StringReplace(Result, '%RECORDLABEL%', form41.relsubmitlabel.Caption,
      [rfReplaceAll]);
    Result := StringReplace(Result, '%FORMAT%', lowercase(form41.spSkinRadioGroup1.Items[form41.spSkinRadioGroup1.itemindex]),
      [rfReplaceAll]);
    if form41.usealias.Checked = True then
    Result := StringReplace(Result, '%ARTIST%', form41.aliaslist.text,
      [rfReplaceAll]) else

    Result := StringReplace(Result, '%ARTIST%', playerband.name,
      [rfReplaceAll]);

    Result := StringReplace(Result, '%LISTTRACKS%', form41.releasesongs.items.text,
      [rfReplaceAll]);


end;


procedure TForm41.spSkinButton5Click(Sender: TObject);
var prompt :string;
begin
    prompt := generateaipromptforcurrentrelease;
    debug('Generation prompt: '+prompt);
    form41.relinfotext.Text := ollamaresponse.generatetext(ollamamodel, prompt);
          debug('text generation finished');
end;

procedure TForm41.Flagforremixing1Click(Sender: TObject);
begin
  if releasesongs.ItemIndex <> -1 then
  begin
    remixrequestslist.add(IntToStr(releasesongs.ItemIndex));
    UpdateRemixRequestList;
  end;

end;

procedure TForm41.FormCreate(Sender: TObject);
begin
  originaltext := spSkinTextLabel1.Lines.Text;
  availsonguidlist := Tstringlist.create;
end;

procedure TForm41.Removeremixrequest1Click(Sender: TObject);
begin
  remixrequestslist.Delete(releasesongs.ItemIndex);
  UpdateRemixRequestList;
end;

procedure TForm41.releasesongsListBoxClick(Sender: TObject);
begin
  if remixrequestslist.IndexOf(IntToStr(releasesongs.ItemIndex)) <> -1 then
  begin
    Flagforremixing1.Enabled := False;
    Removeremixrequest1.Enabled := True;
  end else
  begin
    Flagforremixing1.Enabled := True;
    Removeremixrequest1.Enabled := False;
  end;

end;

procedure TForm41.reclabellstClick(Sender: TObject);
begin
GetLabelReleaseTypes(FindRecordLabel(reclabellst.Text,gamerecordlabels));
  form41.relsubmitlabel.Caption := reclabellst.text;
end;

procedure TForm41.spSkinButton1Click(Sender: TObject);
begin
 if (reclabellst.itemindex=-1) and
 (userecordlabel.Checked = true) then
 begin
  DisplayGameMessageAutoSize('No record label selected!');
  exit;
 end;
  modalresult:=mrOk;
  
end;

end.
