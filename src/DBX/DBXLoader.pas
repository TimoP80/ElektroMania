unit DBXLoader;

interface

uses
  Windows, DiscoGSResponse, discogsapiOld, strutils_, NameGenerator,
  GameStructures,
  artistpool_predefined, Messages, System.SysUtils, System.Variants, System.Classes, VCL.Graphics,
  VCL.Controls, VCL.Forms,
  DiscoGSApiLocal, VCL.Dialogs, VCL.StdCtrls, VCL.CheckLst, DynamicSkinForm, dsaadapter,
  VCL.Menus;

type
  TfrmDBX = class(TForm)
    chklstreleases: TCheckListBox;
    lbl1: TLabel;
    lbl2: TLabel;
    lstlabels: TListBox;
    dskndptr1: TdsaSkinAdapter;
    btn1: TButton;
    lbl3: TLabel;
    lstartists: TListBox;
    dlgOpen1: TOpenDialog;
    btn2: TButton;
    grp1: TGroupBox;
    btn3: TButton;
    mmoselectedinfo: TMemo;
    lbl4: TLabel;
    btn4: TButton;
    pm1: TPopupMenu;
    DeselectAll1: TMenuItem;
    SelectAll1: TMenuItem;
    btn5: TButton;
    procedure btn1Click(Sender: TObject);
    procedure lstlabelsClick(Sender: TObject);
    procedure btn3Click(Sender: TObject);
    procedure chklstreleasesClick(Sender: TObject);
    procedure DeselectAll1Click(Sender: TObject);
    procedure SelectAll1Click(Sender: TObject);
    procedure btn5Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmDBX: TfrmDBX;
function GenerateDiscoGSReleaseXML(rel: dbrelease): IXMLResp;

implementation
uses Engine_DebugMessages, DataEditor, GameEngineConfig, MainForm,
  Editor_LabelPreGenDiscoGraphy;
{$R *.dfm}

procedure UpdateArtists;
var
 artistname: string;
  u: integer;
begin
  frmDBX.lstartists.Items.DefaultEncoding := TEncoding.UTF8;
  frmDBX.lstartists.Clear;
  for u := 0 to artistcount - 1 do
  begin
  artistname := artists[u].name;
  artistname := utf8decode(artistname);
    if (frmdbx.lstartists.Items.IndexOf(artistname) = -1)
    and (artistname<>'') then
      frmDBX.lstartists.Items.Add(artistname);
  end;
end;

procedure UpdateArtistSelections(labelind: integer);
var
  z, x, y, u: integer;
  index: integer;
begin
  frmDBX.lstartists.ClearSelection;
  for u := 0 to labels[labelind].releasecnt - 1 do
  begin
    for x := 0 to labels[labelind].releases[u].ReleaseArtistCount - 1 do
    begin
      index :=
        frmDBX.lstartists.Items.indexof(labels[labelind].releases[u].ReleaseArtists[x].Name);
      if index <> -1 then
        frmDBX.lstartists.Selected[index] := true;
    end;

        for x := 0 to labels[labelind].releases[u].ReleaseExtraArtistCount - 1 do
    begin
      index :=
        frmDBX.lstartists.Items.indexof(labels[labelind].releases[u].ReleaseextraArtists[x].Name);
      if index <> -1 then
        frmDBX.lstartists.Selected[index] := true;
    end;


    for z := 0 to labels[labelind].releases[u].TrackCount - 1 do
    begin
      if labels[labelind].releases[u].tracklist[z].TrackArtistCount > 0 then
      begin
        for y := 0 to labels[labelind].releases[u].tracklist[z].TrackArtistCount
          - 1 do
        begin
          index :=
            frmDBX.lstartists.Items.indexof(labels[labelind].releases[u].tracklist[z].trackartists[y].Name);
          if index <> -1 then
            frmDBX.lstartists.Selected[index] := true;

        end;
      end;

          if labels[labelind].releases[u].tracklist[z].ExtraArtistCount > 0 then
      begin
        for y := 0 to labels[labelind].releases[u].tracklist[z].ExtraArtistCount
          - 1 do
        begin
          index :=
            frmDBX.lstartists.Items.indexof(labels[labelind].releases[u].tracklist[z].extraartists[y].Name);
          if index <> -1 then
            frmDBX.lstartists.Selected[index] := true;

        end;
      end;


    end;
  end;
end;

procedure UpdateReleases(labelind: integer);
var
  u: integer;
begin
  frmDBX.chklstreleases.Clear;
  for u := 0 to labels[labelind].releasecnt - 1 do
  begin
    if labels[labelind].releases[u].ReleaseDate <> '' then

      frmDBX.chklstreleases.Items.Add(Format('[%s] ',
        [ListCatNo(labels[labelind].releases[u])]) +
        labels[labelind].releases[u].JoinedArtists + ' - ' +
        labels[labelind].releases[u].Name + ' (' +
        ListFormats(labels[labelind].releases[u]) + ') ' +
        labels[labelind].releases[u].ReleaseDate)
    else

      frmDBX.chklstreleases.Items.Add(Format('[%s] ',
        [ListCatNo(labels[labelind].releases[u])]) +
        labels[labelind].releases[u].JoinedArtists + ' - ' +
        labels[labelind].releases[u].Name + ' (' +
        ListFormats(labels[labelind].releases[u]) + ')');

  end;
end;

function GenerateDiscoGSReleaseXML(rel: dbrelease): IXMLResp;
var
  u: integer;
  i: Integer;
  newartist: IXMLArtistInfo;
  newlabelinfo: IXMLLabelInfo;
  newimage: IXMLImageInfo;
  newformat: IXMLFormatInfo;
  newtrack: IXMLTrackInfo;
  newartistinfo: IXMLArtistInfo;
  newdesc: IXMLFormatDescription;
begin
  result := Newresp;

  result.Release.Id := rel.Id;
  result.Release.Status := '';
  result.Release.Title := rel.Name;
  result.Release.Notes := rel.Notes;
  result.Release.Released := rel.ReleaseDate;

  for u := 0 to rel.LabelCount - 1 do
  begin
    newlabelinfo := result.Release.Labels.Add;
    newlabelinfo.Name := rel.labels[u].Name;
    newlabelinfo.Catno := rel.labels[u].catno;
  end;

  for u := 0 to rel.ImageCount - 1 do
  begin
    newimage := result.Release.Images.Add;
    if rel.images[u].ImageType = '0' then
      newimage.Type_ := 'primary'
    else if rel.images[u].ImageType = '1' then
      newimage.Type_ := 'secondary';
    newimage.Uri := rel.images[u].ImageURL;
    newimage.Uri150 := rel.images[u].ImageURL150;
  end;

  for u := 0 to rel.GenreCount - 1 do
  begin
    result.Release.Genres.Add(rel.genres[u]);
  end;

  for u := 0 to rel.StyleCount - 1 do
  begin
    result.Release.Styles.Add(rel.styles[u]);
  end;

  for u := 0 to rel.TrackCount - 1 do
  begin
    newtrack := result.Release.Tracklist.Add;
    for i := 0 to rel.tracklist[u].TrackArtistCount - 1 do
    begin
      newartist := newtrack.Artists.Add;
      newartist.Name := rel.tracklist[u].trackartists[i].Name;
      newartist.Join := rel.tracklist[u].trackartists[i].Join;
      newartist.Anv := rel.tracklist[u].trackartists[i].Anv;
    end;

    for i := 0 to rel.tracklist[u].ExtraArtistCount - 1 do
    begin
      newartist := newtrack.Extraartists.Add;
      newartist.Name := rel.tracklist[u].extraartists[i].Name;
      newartist.Role := rel.tracklist[u].extraartists[i].Role;
      newartist.Anv := rel.tracklist[u].extraartists[i].Anv;
    end;
    newtrack.Position := rel.tracklist[u].Position;
    newtrack.Title := rel.tracklist[u].Title;
    if rel.tracklist[u].Duration <> '' then
      newtrack.Duration := FormatDuration(StrToInt(rel.tracklist[u].Duration));
  end;

  for u := 0 to rel.FormatCount - 1 do
  begin
    newformat := result.Release.Formats.Add;
    newformat.Name := rel.formats[u].Name;
    newformat.Qty := rel.formats[u].Qty;
    for i := 0 to rel.formats[u].DescriptionCount - 1 do
    begin
      newdesc := newformat.Add;
      newdesc.Add(rel.formats[u].descriptions[i]);
    end;
  end;

  for u := 0 to rel.ReleaseArtistCount - 1 do
  begin
    newartist := result.Release.Artists.Add;
    newartist.Name := rel.releaseartists[u].Name;
    newartist.Join := rel.releaseartists[u].Join;
    newartist.Anv := rel.releaseartists[u].Anv;
  end;

  //  result.Release.Tracklist.Track[0].
end;

procedure UpdateLabels;
var
  u: integer;
begin
  frmDBX.lstlabels.Clear;
  for u := 0 to labelcount - 1 do
  begin
    frmDBX.lstlabels.Items.Add(labels[u].name);
  end;
end;

procedure TfrmDBX.btn1Click(Sender: TObject);
begin
  dlgOpen1.InitialDir := gamepath + '\DBX';
  logger := Engine_DebugWND.Memo1;
  if dlgOpen1.Execute then
  begin
    LoadDBX(dlgOpen1.FileName);
    UpdateArtists;
    UpdateLabels;
    lstlabels.itemindex := lstlabels.items.indexof(therecordlabel.name);
    if lstlabels.itemindex <> -1 then
    begin
      lstlabels.SetFocus;
      lstlabelsClick(nil);
    end;
  end;
end;

function FindAliasFromDBX(alias: string; var artistfound: boolean): DBArtist;
var
  u: integer;
begin
  artistfound := false;
  for u := 0 to artistcount - 1 do
  begin
    if artists[u].name = alias then
    begin
      Result := artists[u];
      artistfound := true;
      Exit;
    end;
  end;

end;

function BandMemberExists(name: string; artist: IXMLBandType): boolean;
var
  i: integer;
begin

  Result := false;
  for i := 0 to artist.Members.count - 1 do
  begin
    if artist.Members.Artist[i].FirstName + ' ' +
      artist.Members.Artist[i].LastName = name then
    begin
      result := true;
      exit;
    end;
  end;
end;

function ArtistAliasExists(alias: string; artist: IXMLBandType): boolean;
var
  i: integer;
begin
  Result := false;
  for i := 0 to artist.Alt_Aliases.count - 1 do
  begin
    if artist.Alt_Aliases.Alias[i].text = ConvertDiscoGSArtistNameString(alias)
      then
    begin
      result := true;
      exit;
    end;
  end;

end;

procedure DBXGenerateArtist(genre: string; artistdata: DBArtist);
var
  newband: IXMLBandType;
  newartist: IXMLArtistType;
  cnt: integer;
  x, s: integer;
  yearlist: array of integer;
  dbxaliasfound, foundwithalias: Boolean;
  artistind, aliasind: integer;
  yearlistcnt: integer;
  acountry: integer;
  filecount, z, ind, y: integer;
  appendingdata, labelwasnew: boolean;
  newalias: IXMLAliasType;
  aliastemp: DBArtist;
  artistname, maingenre, subgenre: string;
  fixedname: string;
begin
  fixedname := ConvertDiscoGSArtistNameString(artistdata.name);
  Debug('---------------------( IMPORT BEGINS! ) => ' + artistdata.name);
  maingenre := returnfirststringfrompath(genre);
  subgenre := returnsecondstringfrompath(genre);
  appendingdata := false;

  if artistdata.aliascount > 0 then
  begin
    Debug('checking alias data to see if it could be found first');
    for z := 0 to artistdata.aliascount - 1 do
    begin
      //aliastemp := FindAliasFromDBX(artistdata.aliases[s].alias, dbxaliasfound);
      artistind :=
        GetArtistIndex(ConvertDiscoGSArtistNameString(artistdata.aliases[z].alias), predefartists, foundwithalias,
        aliasind);
      if artistind <> -1 then
      begin
        Debug('ARTIST FOUND WITH ALIAS! ' + artistdata.aliases[z].alias);
        newband := predefartists.Band[artistind];
        Debug('Band data is now appended to ' + newband.name);
        appendingdata := true;
        Break;
      end;
    end;
    if appendingdata = false then
    begin
      Debug('double checking artist ...');
      artistind := GetArtistIndex(fixedname, predefartists, foundwithalias,
        aliasind);
      if artistind <> -1 then
      begin
        debug('Already exists: ' + fixedname + ', exit!');
        if foundwithalias = true then
          Debug('Alias of ' + predefartists.Band[artistind].name);
        exit;
      end;

      newband := predefartists.Add;
    end;

  end
  else
  begin
    artistind := GetArtistIndex(fixedname, predefartists, foundwithalias,
      aliasind);
    if artistind <> -1 then
    begin
      debug('Already exists: ' + fixedname + ', exit!');
      if foundwithalias = true then
        Debug('Alias of ' + predefartists.Band[artistind].name);
      exit;
    end;
    newband := predefartists.Add;
  end;

  if appendingdata = false then
  begin
    newband.Name := fixedname;
    newband.BandMainGenre := maingenre;
    newband.BandSubGenre := subgenre;
    newband.BandFixedSubGenre := True;
    newband.VocalistOnlyFlag := False;
    newband.SoloProject := 1;
    newband.IsPlayerBand := False;
    newband.PreferAliases := False;
    //  newband.BandStartYear :=
    //   StrToInt(inputbox('Start year', 'Enter which year the band "' +
    //    newband.Name + '" was started:', ''));
    newband.BandStartYear := 2000;
    newband.Cash := 1500 + random(2500);
    newband.ExcludeMainAliasFromWebsite := False;
    newband.BandBiographyText := artistdata.profile + ' [Generated by DBX]';
    newband.UseCustomNames := False;
  end
  else
  begin
    debug('Not overwriting existing data jumalauta!');
    newband.BandBiographyText := newband.BandBiographyText +
      ' [Generated by DBX]';
  end;
  // set this for the predefined bands
  if artistdata.aliascount > 0 then
  begin
    for s := 0 to artistdata.aliascount - 1 do
    begin
      aliastemp := FindAliasFromDBX(artistdata.aliases[s].alias, dbxaliasfound);
      if (ArtistAliasExists(artistdata.aliases[s].alias, newband) = false)
        and (newband.name <>
        ConvertDiscoGSArtistNameString(artistdata.aliases[s].alias)) then
      begin
        newalias := newband.Alt_Aliases.Add;
        newalias.Text := artistdata.aliases[s].alias;
        newalias.Diff_genre := False;
        newalias.AliasIsGroup := False;
        if dbxaliasfound then
        begin
          Debug('Found alias from data -- ' + aliastemp.name);
          newalias.AliasProfile := aliastemp.profile;
        end;
        newalias.text := ConvertDiscoGSArtistNameString(newalias.text);
        newalias.HideMembersInTitle := false;
        Debug('Added alias ' + newalias.text + ', COMPARE ' + newband.name +
          ' vs ' + artistdata.aliases[s].alias);
      end;

    end;
  end;

  if appendingdata = true then
  begin

    if (ArtistAliasExists(ConvertDiscoGSArtistNameString(artistdata.name),
      newband) = false)
      and (newband.Name <> artistdata.name) then
    begin
      newalias := newband.Alt_Aliases.Add;
      newalias.Text := artistdata.name;
      newalias.Diff_genre := False;
      newalias.AliasIsGroup := False;
      newalias.AliasProfile := artistdata.profile;
      newalias.text := ConvertDiscoGSArtistNameString(newalias.text);
      newalias.HideMembersInTitle := false;
      Debug('Appended alias ' + newalias.text + ', from passed DBX artistdata');
    end;

  end;

  newband.BandFame := 0;
  //  debug('Assuming solo project since 1 member is listed.');
  if artistdata.membercount = 0 then
  begin
    acountry := getcountryindex('United States');
    if artistdata.realname <> '' then
    begin
      artistname := artistdata.realname;
    end
    else
    begin
      if (MessageDlg(Format('Realname not found, use ''%s''?' + #13 + #10 + '' +
        #13 +
        #10 + 'Yes - use %s' + #13 + #10 + 'No - Generate name',
        [ConvertDiscoGSArtistNameString(artistdata.name), ConvertDiscoGSArtistNameString(artistdata.name)]), mtConfirmation,
        [mbYes, mbNo], 0) = mrYes) then
      begin
        artistname := ConvertDiscoGSArtistNameString(artistdata.name);
      end
      else
      begin
        Debug('Real name not found, generating');

        artistname := Generatefirstname('male',
          country.Country[acountry].Countryid) + ' ' +
          Generatelastname('male',
          country.Country[acountry].Lastnamesid);
      end;

    end;
    debug('Realname is ' + artistname);
    if BandMemberExists(artistname, newband) = false then
    begin
      newband.SoloProject := 1;
      newartist := newband.Members.Add;
      newartist.gender := 'male';

      newartist := xmlgenerateartist(newband.BandStartYear, 'United States',
        '');
      newartist.FirstName := extractword(1, artistname, [' ']);
      newartist.LastName := Copy(artistname, pos(' ', artistname) + 1,
        Length(artistname));
      newartist.Gender := DetectGenderFromFirstName(newartist.firstname);
      newartist.Handle := newartist.FirstName;
      newartist.Email := '';
      // City should be set manually
      newartist.City := '';
      newartist.Country := '';
    end;
  end
  else
  begin
    newband.SoloProject := 0;
    for s := 0 to artistdata.membercount - 1 do
    begin
      Debug('Members: ' + artistdata.members[s].member);
      if BandMemberExists(artistdata.members[s].member, newband) = false then
      begin
        newartist := newband.Members.Add;
        newartist.gender := 'male';
        acountry := getcountryindex('United States');
        artistname := artistdata.members[s].member;
        //if artistdata.realname <> '' then
        //else
        //  artistname := Generatefirstname(newartist.gender,
         //   country.Country[acountry].Countryid) + ' ' +
         //   Generatelastname(newartist.gender,
         //   country.Country[acountry].Lastnamesid);
        debug('Realname is ' + artistname);
        newartist := xmlgenerateartist(newband.BandStartYear, 'United States',
          '');
        newartist.FirstName := extractword(1, artistname, [' ']);
        newartist.LastName := extractword(2, artistname, [' ']);
        newartist.Gender := DetectGenderFromFirstName(newartist.firstname);
        newartist.Handle := newartist.FirstName;
        newartist.Email := '';
        // City should be set manually
        newartist.City := '';
        newartist.Country := '';
      end
      else
      begin
        Debug('Member ' + artistdata.members[s].member + ' already exists!');
      end;
    end;
  end;

  UpdatePreDefBands;
  UpdateArtistCache(predefartists);
  Debug('---------------------( IMPORT DONE! )');
end;

procedure TfrmDBX.lstlabelsClick(Sender: TObject);
begin
  UpdateArtistSelections(lstlabels.itemindex);
  UpdateReleases(lstlabels.ItemIndex);
end;

function GetDBXArtistIndex(data: string): integer;
var
  i: integeR;
begin
  result := -1;
  for i := 0 to artistcount - 1 do
  begin
    if artists[i].name = data then
    begin
      Result := i;
      exit;
    end;
  end;
end;

procedure TfrmDBX.btn3Click(Sender: TObject);
var
  u: integer;
  artistind: integer;
begin
  for u := 0 to lstartists.Items.count - 1 do
  begin
    if lstartists.Selected[u]=true then
    begin
    artistind := GetDBXArtistIndex(lstartists.items[u]);
    DBXGenerateArtist(therecordlabel.ReleasesMainGenre + ' / ' +
      therecordlabel.ReleasesSubGenre, artists[artistind]);
      end;
  end;

end;

function BuildArtist(artists: array of ReleaseArtist; cnt: integer): string;
var
  h: integer;
begin
  result := '';
  Debug('Artist count: ' + inttostr(cnt));
  for H := 0 to cnt - 1 do
  begin
    if artists[h].anv <> '' then
      Result := result + artists[h].Anv
    else
      Result := result + artists[h].Name;
    if h < cnt - 1 then
      Result := result + ' ' + artists[h].Join;
    if h < cnt - 1 then
      result := result + ' ';
  end;
end;

procedure TfrmDBX.chklstreleasesClick(Sender: TObject);
var
  i, h: integer;
  labelind: integer;
begin
  h := chklstreleases.ItemIndex;
  labelind := lstlabels.ItemIndex;
  mmoselectedinfo.Lines.Clear;

  mmoselectedinfo.Lines.Add(labels[labelind].releases[h].JoinedArtists + ' - ' +
    labels[labelind].releases[h].Name);
  mmoselectedinfo.Lines.Add('Release date: ' +
    labels[labelind].releases[h].ReleaseDate);
  mmoselectedinfo.Lines.Add('');
if labels[labelind].releases[h].ReleaseExtraArtistCount>0 then
begin
  for i:=0 to labels[labelind].releases[h].ReleaseExtraArtistCount-1 do
  begin
    mmoselectedinfo.Lines.Add(labels[labelind].releases[h].releaseextraartists[i].Role+': '+labels[labelind].releases[h].releaseextraartists[i].Name);
  end;
end;
  mmoselectedinfo.Lines.Add('Notes:');
mmoselectedinfo.Lines.Add('');
mmoselectedinfo.Lines.Add(utf8decode(labels[labelind].releases[h].Notes));
mmoselectedinfo.Lines.Add('');

  for i := 0 to labels[labelind].releases[h].TrackCount - 1 do
  begin
    if labels[labelind].releases[h].tracklist[i].TrackArtistCount > 0 then
      mmoselectedinfo.Lines.add(labels[labelind].releases[h].tracklist[i].Position +
        '. ' +
          BuildArtist(labels[labelind].releases[h].tracklist[i].TrackArtists,
        labels[labelind].releases[h].tracklist[i].TrackArtistCount) + ' - ' +
        labels[labelind].releases[h].tracklist[i].Title + ' (' +
        formatduration(labels[labelind].releases[h].tracklist[i].DurationInt) +
        ')')
    else
      mmoselectedinfo.Lines.add(labels[labelind].releases[h].tracklist[i].Position +
        '. ' + labels[labelind].releases[h].tracklist[i].Title + ' (' +
        formatduration(labels[labelind].releases[h].tracklist[i].DurationInt) +
        ')');

  end;

end;

procedure TfrmDBX.DeselectAll1Click(Sender: TObject);
var
  u: integer;
begin
  for u := 0 to chklstreleases.Items.count - 1 do
  begin
    chklstreleases.Checked[u] := false;
  end;

end;

procedure TfrmDBX.SelectAll1Click(Sender: TObject);
var
  u: integer;
begin
  for u := 0 to chklstreleases.Items.count - 1 do
  begin
    chklstreleases.Checked[u] := true;
  end;

end;

procedure TfrmDBX.btn5Click(Sender: TObject);
var
  x: integer;
  foundwithalias: boolean;
  aliasind: integer;
  index: integer;
begin
  for x := 0 to artistcount - 1 do
  begin
    Debug('Finding artist: ' + ConvertDiscoGSArtistNameString(artists[x].name));
    index := GetArtistIndex(ConvertDiscoGSArtistNameString(artists[x].name),
      predefartists, foundwithalias, aliasind);
    if index <> -1 then
    begin
      lstartists.items.Delete(lstartists.items.indexof(artists[x].name));
    end;
  end;
end;

end.

