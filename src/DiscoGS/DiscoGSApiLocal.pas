unit DiscoGSApiLocal;

interface
uses VCL.forms, discogsapi, System.Classes, DiscoGSResponse, DBXIOFunctions, VCL.dialogs, VCL.StdCtrls, SYstem.SysUtils;

var

 // APIClient: TMysqlClient;
  logger: TMemo;

type
  ReleaseLabel = record
    Name: string;
    catno: string;
  end;

type
  ReleaseArtist = record
    Name: string;
    Join: string;
    Anv: string;
  end;

type
  ReleaseFormat = record
    Name: string;
    Qty: integer;
    Descriptions: array of string;
    DescriptionCount: integer;
  end;

type
  DiscoGSImage = record
    ImageType: string;
    ImageURL: string;
    ImageURL150: string;
  end;

type
  ReleaseExtraArtist = record
    Name: string;
    Role: string;
    Anv: string;
  end;

type
  DiscoGSTrack = record
    Position: string;
    Title: string;
    Duration: string;
    DurationInt: integer;
    TrackArtists: array of ReleaseArtist;
    TrackArtistCount: integer;
    ExtraArtists: array of ReleaseExtraArtist;
    ExtraArtistCount: integer;
  end;

type
  DBRelease = record
    Id: integer;
    MasterId: integer;
    JoinedArtists: string;
    Name: string;
    ReleaseDate: string;
    Notes: string;
    Labels: array of ReleaseLabel;
    LabelCount: integer;
    Formats: array of ReleaseFormat;
    FormatCount: integer;
    Genres: array of string;
    GenreCount: integer;
    Styles: array of string;
    StyleCount: integer;
    ReleaseArtists: array of ReleaseArtist;
    ReleaseArtistCount: integer;
    ReleaseExtraArtists: array of ReleaseExtraArtist;
    ReleaseExtraArtistCount: integer;
    Images: array of DiscoGSImage;
    ImageCount: integer;
    TrackList: array of DiscoGSTrack;
    TrackCount: integer;
  end;

type
  DBArtistAlias = record
    id: integer;
    alias: string;
  end;

type
  DBArtistGroup = record
    id: integer;
    group: string;
  end;

type
  DBImage = record
    id: integer;
    imgtype: integer;
    width: integer;
    height: integer;
    uri: string;
    uri150: string;
  end;

type
  DBArtistMember = record
    id: integer;
    member: string;
  end;

type
  DBArtistNameVariation = record
    id: integer;
    namevar: string;
  end;

type
  DBUrl = record
    id: integer;
    url: string;
  end;

type
  DBArtist = record
    id: integer;
    name: string;
    realname: string;
    profile: string;
    aliases: array of DBArtistAlias;
    aliascount: integer;
    images: array of DBImage;
    imagecount: integer;
    members: array of DBArtistMember;
    membercount: Integer;
    namevariations: array of DBArtistNameVariation;
    namevarcount: integer;
    groups: array of DBArtistGroup;
    grpcount: Integer;
    urls: array of DBUrl;
    urlcount: integer;
  end;

type
  DBRecordLabel = record
    id: integer;
    name: string;
    contactinfo: string;
    profile: string;
    parentlabel: string;
    images: array of DBImage;
    imagecnt: integer;
    urls: array of DBUrl;
    urlcnt: integer;
    releases: array of DBRelease;
    releasecnt: integer;
  end;

type
  LabelSearchResult = record
    labelname: string;
    parentlabel: string;
    profile: string;
  end;

type
  LabelSearchResults = record
    results: array of LabelSearchResult;
    resultcnt: integer;
  end;


type
  ArtistSearchResult = record
    name: string;
    realname: string;
    profile: string;
  end;

type
  ArtistSearchResults = record
    results: array of ArtistSearchResult;
    resultcnt: integer;
  end;


var
  artist_index: Tstringlist;
  artist_reference_index: Tstringlist;
  artists: array of DBArtist;
  artistcount: integer;
  labels: array of DBRecordLabel;
  labelcount: integer;
  progress, progressmax: integer;
  release_progress: string;
  progress_string: string;

function SearchLabels(str: string): LabelSearchResults;
procedure InitAPI;
function BuildRecordLabelData(name: string): DBRecordLabel;
procedure SaveRecordLabelData(var f: file; labeldata: DBRecordLabel);
function GetSubLabels(str: string): LabelSearchResults;
function BuildArtistData(name: string): DBArtist;
function ConvertArtistToResp (artist: DBArtist): IXMLResp;
procedure SaveArtistDB(var f: file);
procedure SaveDBX(outputname: string);
procedure LoadDBX(outputname: string);
function ListFormats(src: DBRelease): string;
function ListCatNo(r: DBRelease): string;
function ConvertResultsToResp (srcresults: ArtistSearchResults):  IXMLResp;
 function SearchArtists(str: string): ArtistSearchResults;

implementation

function ListFormats(src: DBRelease): string;
var
  z, u: integer;
begin
  Result := '';
  for u := 0 to src.FormatCount - 1 do
  begin
    if src.Formats[u].Qty > 1 then
      Result := Result + IntToStr(src.Formats[u].Qty) + 'x' + src.formats[u].Name
    else
      Result := Result + src.formats[u].Name;
    if src.Formats[u].DescriptionCount > 0 then
    begin
      Result := Result + ', ';
      for z := 0 to src.formats[u].DescriptionCount - 1 do
      begin
        Result := Result + src.formats[u].descriptions[z];
        if z < src.formats[u].DescriptionCount - 1 then
          Result := Result + ', ';
      end;
    end;
    if u < src.Formatcount - 1 then
      Result := Result + ' / ';
  end;
end;


function ConvertArtistToResp (artist: DBArtist): IXMLResp;
var i: integer;

begin
  result:=Newresp;
  result.Artist.Name := artist.name;
  result.Artist.Realname := artist.realname;
  result.Artist.Profile := artist.profile;
//  result.Artist.Aliases := artist.profile;
   for i:=0 to artist.aliascount-1 do
   result.artist.Aliases.Add(artist.aliases[i].alias);

      for i:=0 to artist.membercount-1 do
   result.artist.Members.Add(artist.members[i].member);

      for i:=0 to artist.namevarcount-1 do
   result.artist.Namevariations.Add(artist.namevariations[i].namevar);

       for i:=0 to artist.grpcount-1 do
   result.artist.Groups.Add(artist.groups[i].group);

       for i:=0 to artist.urlcount-1 do
   result.artist.Urls.Add(artist.urls[i].url);


end;
function ListCatNo(r: DBRelease): string;
begin
  Result := '';
  if r.LabelCount > 0 then
  begin
    result := r.labels[0].catno;
  end else
  Result:='none';
end;

procedure SaveRelease(var f: file; rel: DBRelease);
var
  x, y: integer;
begin
  progress_string := 'Saving release "' + rel.JoinedArtists + ' - ' + rel.Name +
    '"';
  WriteString(f, rel.JoinedArtists);
  WriteString(f, rel.Name);
  WriteString(f, rel.ReleaseDate);
  WriteString(f, rel.Notes);
  WriteInt(f, rel.Id);
  WriteInt(f, rel.MasterId);
  WriteInt(f, rel.LabelCount);
  WriteInt(f, rel.FormatCount);
  WriteInt(f, rel.GenreCount);
  WriteInt(f, rel.StyleCount);
  WriteInt(f, rel.ReleaseArtistCount);
  WriteInt(f, rel.ReleaseExtraArtistCount);
  WriteInt(f, rel.ImageCount);
  WriteInt(f, rel.TrackCount);
  for x := 0 to rel.LabelCount - 1 do
  begin
    WriteString(f, rel.labels[x].Name);
    WriteString(f, rel.labels[x].catno);
  end;

  for x := 0 to rel.FormatCount - 1 do
  begin
    WriteString(f, rel.formats[x].Name);

    WriteInt(f, rel.formats[x].DescriptionCount);

    WriteInt(f, rel.formats[x].Qty);
    for y := 0 to rel.formats[x].descriptioncount - 1 do
      WriteString(f, rel.formats[x].descriptions[y]);

  end;

  for x := 0 to rel.GenreCount - 1 do
  begin
    WriteString(f, rel.genres[x]);
  end;

  for x := 0 to rel.StyleCount - 1 do
  begin
    WriteString(f, rel.styles[x]);
  end;

  for x := 0 to rel.ReleaseArtistCount - 1 do
  begin
    WriteString(f, rel.releaseartists[x].Name);
    WriteString(f, rel.releaseartists[x].Join);
    WriteString(f, rel.releaseartists[x].Anv);
  end;

  for x := 0 to rel.ReleaseExtraArtistCount - 1 do
  begin
    WriteString(f, rel.releaseextraartists[x].Name);
    WriteString(f, rel.releaseextraartists[x].Role);
    WriteString(f, rel.releaseextraartists[x].Anv);
  end;

  for x := 0 to rel.TrackCount - 1 do
  begin
    WriteString(f, rel.tracklist[x].Position);
    WriteString(f, rel.tracklist[x].Title);
    WriteString(f, rel.tracklist[x].Duration);
    WriteInt(f, rel.tracklist[x].DurationInt);
    WriteInt(f, rel.tracklist[x].TrackArtistCount);
    for y := 0 to rel.tracklist[x].trackartistcount - 1 do
    begin
      WriteString(f, rel.tracklist[x].trackartists[y].Name);
      WriteString(f, rel.tracklist[x].trackartists[y].Join);
      WriteString(f, rel.tracklist[x].trackartists[y].Anv);
    end;
    WriteInt(f, rel.tracklist[x].ExtraArtistCount);
    for y := 0 to rel.tracklist[x].ExtraArtistCount - 1 do
    begin
      WriteString(f, rel.tracklist[x].extraartists[y].Name);
      WriteString(f, rel.tracklist[x].extraartists[y].Role);
      WriteString(f, rel.tracklist[x].extraartists[y].Anv);
    end;
  end;

  for x := 0 to rel.ImageCount - 1 do
  begin
    WriteString(f, rel.images[x].ImageType);
    WriteString(f, rel.images[x].ImageURL);
    WriteString(f, rel.images[x].ImageURL150);
  end;

end;

procedure ReadRelease(var f: file; var rel: DBRelease);
var
  x, y: integer;
begin
  ReadString(f, rel.JoinedArtists);
  ReadString(f, rel.Name);
  ReadString(f, rel.ReleaseDate);
  ReadString(f, rel.Notes);
  ReadInt(f, rel.Id);
  ReadInt(f, rel.MasterId);
  ReadInt(f, rel.LabelCount);
  ReadInt(f, rel.FormatCount);
  ReadInt(f, rel.GenreCount);
  ReadInt(f, rel.StyleCount);
  ReadInt(f, rel.ReleaseArtistCount);
  ReadInt(f, rel.ReleaseExtraArtistCount);
  ReadInt(f, rel.ImageCount);
  ReadInt(f, rel.TrackCount);
  SetLength(rel.labels, rel.labelcount + 1);
  for x := 0 to rel.LabelCount - 1 do
  begin
    ReadString(f, rel.labels[x].Name);
    ReadString(f, rel.labels[x].catno);
  end;

  SetLength(rel.Formats, rel.FormatCount + 1);
  for x := 0 to rel.FormatCount - 1 do
  begin
    ReadString(f, rel.formats[x].Name);
    ReadInt(f, rel.formats[x].DescriptionCount);
    SetLength(rel.formats[x].Descriptions, rel.formats[x].DescriptionCount + 1);
    ReadInt(f, rel.formats[x].Qty);
    for y := 0 to rel.formats[x].descriptioncount - 1 do
      ReadString(f, rel.formats[x].descriptions[y]);
  end;

  SetLength(rel.Genres, rel.GenreCount + 1);
  for x := 0 to rel.GenreCount - 1 do
  begin
    ReadString(f, rel.genres[x]);
  end;

  SetLength(rel.Styles, rel.StyleCount + 1);
  for x := 0 to rel.StyleCount - 1 do
  begin
    ReadString(f, rel.styles[x]);
  end;

  SetLength(rel.ReleaseArtists, rel.ReleaseArtistCount + 1);
  for x := 0 to rel.ReleaseArtistCount - 1 do
  begin
    ReadString(f, rel.releaseartists[x].Name);
    ReadString(f, rel.releaseartists[x].Join);
    ReadString(f, rel.releaseartists[x].Anv);
  end;

  SetLength(rel.ReleaseExtraArtists, rel.ReleaseExtraArtistCount + 1);
  for x := 0 to rel.ReleaseExtraArtistCount - 1 do
  begin
    ReadString(f, rel.releaseextraartists[x].Name);
    ReadString(f, rel.releaseextraartists[x].Role);
    ReadString(f, rel.releaseextraartists[x].Anv);
  end;

  SetLength(rel.TrackList, rel.TrackCount + 1);
  for x := 0 to rel.TrackCount - 1 do
  begin
    ReadString(f, rel.tracklist[x].Position);
    ReadString(f, rel.tracklist[x].Title);
    ReadString(f, rel.tracklist[x].Duration);
    ReadInt(f, rel.tracklist[x].DurationInt);
    ReadInt(f, rel.tracklist[x].TrackArtistCount);
    SetLength(rel.TrackList[x].TrackArtists, rel.Tracklist[x].TrackArtistCount +
      1);
    for y := 0 to rel.tracklist[x].trackartistcount - 1 do
    begin
      ReadString(f, rel.tracklist[x].trackartists[y].Name);
      ReadString(f, rel.tracklist[x].trackartists[y].Join);
      ReadString(f, rel.tracklist[x].trackartists[y].Anv);
    end;
    ReadInt(f, rel.tracklist[x].ExtraArtistCount);
    SetLength(rel.TrackList[x].ExtraArtists, rel.Tracklist[x].ExtraArtistCount +
      1);
    for y := 0 to rel.tracklist[x].ExtraArtistCount - 1 do
    begin
      ReadString(f, rel.tracklist[x].extraartists[y].Name);
      ReadString(f, rel.tracklist[x].extraartists[y].Role);
      ReadString(f, rel.tracklist[x].extraartists[y].Anv);
    end;
  end;

  SetLength(rel.Images, rel.ImageCount + 1);
  for x := 0 to rel.ImageCount - 1 do
  begin
    ReadString(f, rel.images[x].ImageType);
    ReadString(f, rel.images[x].ImageURL);
    ReadString(f, rel.images[x].ImageURL150);
  end;

end;

procedure LoadArtist(var f: file; var artist: DBArtist);
var
  x, y: integer;
begin

  ReadString(f, artist.name);
  ReadString(f, artist.realname);
  ReadString(f, artist.profile);
  ReadInt(f, artist.aliascount);
  ReadInt(f, artist.imagecount);
  ReadInt(f, artist.membercount);
  ReadInt(f, artist.namevarcount);
  ReadInt(f, artist.grpcount);
  ReadInt(f, artist.urlcount);
  SetLength(artist.aliases, artist.aliascount + 1);
  for x := 0 to artist.aliascount - 1 do
  begin
    ReadInt(f, artist.aliases[x].id);
    ReadString(f, artist.aliases[x].alias);
  end;

  SetLength(artist.members, artist.membercount + 1);
  for x := 0 to artist.membercount - 1 do
  begin
    ReadInt(f, artist.members[x].id);
    ReadString(f, artist.members[x].member);
  end;

  SetLength(artist.namevariations, artist.namevarcount + 1);
  for x := 0 to artist.namevarcount - 1 do
  begin
    ReadInt(f, artist.namevariations[x].id);
    ReadString(f, artist.namevariations[x].namevar);
  end;

  SetLength(artist.groups, artist.grpcount + 1);
  for x := 0 to artist.grpcount - 1 do
  begin
    ReadInt(f, artist.groups[x].id);
    ReadString(f, artist.groups[x].group);
  end;

  SetLength(artist.urls, artist.urlcount + 1);
  for x := 0 to artist.urlcount - 1 do
  begin
    ReadInt(f, artist.urls[x].id);
    ReadString(f, artist.urls[x].url);
  end;

  SetLength(artist.images, artist.imagecount + 1);
  for x := 0 to artist.imagecount - 1 do
  begin
    ReadInt(f, artist.images[x].id);
    ReadInt(f, artist.images[x].imgtype);
    ReadInt(f, artist.images[x].width);
    ReadInt(f, artist.images[x].height);
    ReadString(f, artist.images[x].uri);
    ReadString(f, artist.images[x].uri150);
  end;

end;

procedure SaveArtist(var f: file; artist: DBArtist);
var
  x, y: integer;
begin

  WriteString(f, artist.name);
  WriteString(f, artist.realname);
  WriteString(f, artist.profile);
  WriteInt(f, artist.aliascount);
  WriteInt(f, artist.imagecount);
  WriteInt(f, artist.membercount);
  WriteInt(f, artist.namevarcount);
  WriteInt(f, artist.grpcount);
  WriteInt(f, artist.urlcount);
  for x := 0 to artist.aliascount - 1 do
  begin
    WriteInt(f, artist.aliases[x].id);
    WriteString(f, artist.aliases[x].alias);
  end;

  for x := 0 to artist.membercount - 1 do
  begin
    WriteInt(f, artist.members[x].id);
    WriteString(f, artist.members[x].member);
  end;

  for x := 0 to artist.namevarcount - 1 do
  begin
    WriteInt(f, artist.namevariations[x].id);
    WriteString(f, artist.namevariations[x].namevar);
  end;

  for x := 0 to artist.grpcount - 1 do
  begin
    WriteInt(f, artist.groups[x].id);
    WriteString(f, artist.groups[x].group);
  end;

  for x := 0 to artist.urlcount - 1 do
  begin
    WriteInt(f, artist.urls[x].id);
    WriteString(f, artist.urls[x].url);
  end;

  for x := 0 to artist.imagecount - 1 do
  begin
    WriteInt(f, artist.images[x].id);
    WriteInt(f, artist.images[x].imgtype);
    WriteInt(f, artist.images[x].width);
    WriteInt(f, artist.images[x].height);
    WriteString(f, artist.images[x].uri);
    WriteString(f, artist.images[x].uri150);
  end;

end;

procedure LoadArtistDB(var f: file);
var
  z, x, y: integer;
  nametemp: string;
begin
  SetLength(artists, artistcount + 1);
  for z := 0 to artistcount - 1 do
  begin
    LoadArtist(f, artists[z]);
  end;
end;

procedure SaveArtistDB(var f: file);
var
  z, x, y: integer;
  nametemp: string;
begin
  for z := 0 to artistcount - 1 do
  begin
    SaveArtist(f, artists[z]);
  end;
end;

procedure LoadRecordLabelData(var f: file; var labeldata: DBRecordLabel);
var
  z, x, y: integer;
  nametemp: string;
begin
  ReadInt(f, labeldata.id);
  ReadInt(f, labeldata.imagecnt);
  ReadInt(f, labeldata.urlcnt);
  ReadInt(f, labeldata.releasecnt);
  ReadString(f, labeldata.name);
  //labeldata.name := ConvertDiscoGSArtistNameString(labeldata.name);
  ReadString(f, labeldata.contactinfo);
  ReadString(f, labeldata.profile);
  ReadString(f, labeldata.parentlabel);
  SetLength(labeldata.urls, labeldata.urlcnt + 1);
  for z := 0 to labeldata.urlcnt - 1 do
  begin
    ReadString(f, labeldata.urls[z].url);
  end;

  SetLength(labeldata.images, labeldata.imagecnt + 1);
  for z := 0 to labeldata.imagecnt - 1 do
  begin
    ReadInt(f, labeldata.images[z].id);
    ReadInt(f, labeldata.images[z].imgtype);
    ReadInt(f, labeldata.images[z].width);
    ReadInt(f, labeldata.images[z].height);
    ReadString(f, labeldata.images[z].uri);
    ReadString(f, labeldata.images[z].uri150);
  end;
  SetLength(labeldata.releases, labeldata.releasecnt + 1);

  for z := 0 to labeldata.releasecnt - 1 do
  begin
    ReadRelease(f, labeldata.releases[z]);
  end;
end;

procedure SaveRecordLabelData(var f: file; labeldata: DBRecordLabel);
var
  z, x, y: integer;
  nametemp: string;
begin
  WriteInt(f, labeldata.id);
  WriteInt(f, labeldata.imagecnt);
  WriteInt(f, labeldata.urlcnt);
  WriteInt(f, labeldata.releasecnt);
  WriteString(f, labeldata.name);
  WriteString(f, labeldata.contactinfo);
  WriteString(f, labeldata.profile);
  WriteString(f, labeldata.parentlabel);
  for z := 0 to labeldata.urlcnt - 1 do
  begin
    WriteString(f, labeldata.urls[z].url);
  end;

  for z := 0 to labeldata.imagecnt - 1 do
  begin
    WriteInt(f, labeldata.images[z].id);
    WriteInt(f, labeldata.images[z].imgtype);
    WriteInt(f, labeldata.images[z].width);
    WriteInt(f, labeldata.images[z].height);
    WriteString(f, labeldata.images[z].uri);
    WriteString(f, labeldata.images[z].uri150);
  end;
  for z := 0 to labeldata.releasecnt - 1 do
  begin

    SaveRelease(f, labeldata.releases[z]);
  end;
end;

procedure LoadDBX(outputname: string);
var
  z, x, y: integer;
  nametemp: string;
  f: file;
begin
  nametemp := outputname;
  nametemp := StringReplace(nametemp, '*', '', [rfReplaceAll]);
  AssignFile(f, nametemp);
  reset(f, 1);
  ReadHeader(f, 'DBX v1.0');
  ReadInt(f, labelcount);
  ReadInt(f, artistcount);
  ReadHeader(f, '[RecordLabels]');

  SetLength(labels, labelcount + 1);
  for z := 0 to labelcount - 1 do
  begin
    LoadRecordLabelData(f, labels[z]);
  end;
  ReadHeader(f, '[Artists]');
  LoadArtistDB(f);
  CloseFile(f);
end;

procedure SaveDBX(outputname: string);
var
  z, x, y: integer;
  nametemp: string;
  f: file;
begin
  nametemp := outputname;
  nametemp := StringReplace(nametemp, '*', '', [rfReplaceAll]);
  logger.Lines.Add('Saving database "' + outputname + '"');
  AssignFile(f, nametemp);
  rewrite(f, 1);
  WriteStringNoLength(f, 'DBX v1.0');
  WriteInt(f, labelcount);
  WriteInt(f, artistcount);
  WriteStringNoLength(f, '[RecordLabels]');
  for z := 0 to labelcount - 1 do
  begin
    SaveRecordLabelData(f, labels[z]);
  end;
  WriteStringNoLength(f, '[Artists]');
  SaveArtistDB(f);
  CloseFile(f);
end;

function GetSubLabels(str: string): LabelSearchResults;
var
  x: integer;
  executed: boolean;
  query: string;
begin
  result.resultcnt := 0;
  query := 'SELECT * FROM labels WHERE parentlabel = ''' + str +
    ''' ORDER BY name ASC';
 (* mysqlres := APIClient.query(query, true, executed);
  if executed then
  begin
    for x := 0 to mysqlres.RowsCount - 1 do
    begin
      SetLength(Result.results, result.resultcnt + 1);
      result.results[x].labelname := mysqlres.FieldValueByName('name');
      result.results[x].profile := mysqlres.FieldValueByName('profile');
      result.results[x].profile := StringReplace(result.results[x].profile, #10,
        #13#10, [rfReplaceAll]);

      Inc(result.resultcnt);
      mysqlres.Next;
    end;

  end
  else
    showmessage('Error perkele: ' + APIClient.LastError);
   *)
end;

function ConvertResultsToResp (srcresults: ArtistSearchResults):  IXMLResp;
var u: integer;
searchdata: IXMLSearchResult;
begin
  result := Newresp;
  for u:=0 to  srcresults.resultcnt-1 do
  begin
    searchdata := result.Searchresults.Add;
    searchdata.Type_ := 'artist';
    searchdata.Title := srcresults.results[u].name;
   end;
end;
function SearchArtists(str: string): ArtistSearchResults;
var
  //mysqlres: TMysqlResult;
  x: integer;
  executed: boolean;
  quoted: string;
  query: string;
begin
  result.resultcnt := 0;
  quoted := quotedstr('%'+str+'%');
//  mysqlres := TMysqlResult.create(APIClient, rtUsed);
  query := 'SELECT * FROM artists WHERE (name LIKE ' + UTF8Encode(quoted) +
    ') ORDER BY name ASC';
 (* mysqlres := APIClient.query(query, true, executed);
  if executed then
  begin
    for x := 0 to mysqlres.RowsCount - 1 do
    begin
      SetLength(Result.results, result.resultcnt + 1);
      result.results[x].name := mysqlres.FieldValueByName('name');
      result.results[x].realname := mysqlres.FieldValueByName('realname');
      result.results[x].profile := mysqlres.FieldValueByName('profile');
      Inc(result.resultcnt);
      mysqlres.Next;
    end;

  end
  else
    showmessage('Error perkele: ' + APIClient.LastError);
   *)
end;

function SearchLabels(str: string): LabelSearchResults;
var
  //mysqlres: TMysqlResult;
  x: integer;
  executed: boolean;
  query: string;
begin
  result.resultcnt := 0;
  //mysqlres := TMysqlResult.create(APIClient, rtUsed);
  query := 'SELECT * FROM labels WHERE (name LIKE ''%' + str +
    '%'') OR (parentlabel LIKE ''%' + str +
    '%'')  ORDER BY name ASC';
  //mysqlres := APIClient.query(query, true, executed);
  (*if executed then
  begin
    for x := 0 to mysqlres.RowsCount - 1 do
    begin
      SetLength(Result.results, result.resultcnt + 1);
      result.results[x].labelname := mysqlres.FieldValueByName('name');
      result.results[x].profile := mysqlres.FieldValueByName('profile');
      result.results[x].parentlabel := mysqlres.FieldValueByName('parentlabel');
      Inc(result.resultcnt);
      mysqlres.Next;
    end;

  end
  else
    showmessage('Error perkele: ' + APIClient.LastError);
    *)
end;

procedure GetTrackArtists(trackid: integer; var ReleaseData:
  DBRelease);
var
  //mysqlrestemp: TMysqlResult;
  trackindex, x: integer;
  subqexec, executed: boolean;
  query: string;
begin
  trackindex := ReleaseData.TrackCount;
  //mysqlrestemp := TMysqlResult.create(APIClient, rtUsed);
  query := 'SELECT * FROM releases_tracks_artists LEFT JOIN artists ON releases_tracks_artists.artist = artists.id WHERE `track` = '
    + inttostr(trackid);
(*  mysqlrestemp := APIClient.query(query, true, executed);
  if executed then
  begin
    for x := 0 to mysqlrestemp.RowsCount - 1 do
    begin
      SetLength(releasedata.TrackList[trackindex].TrackArtists,
        releasedata.TrackList[trackindex].TrackArtistCount + 1);
      releasedata.TrackList[trackindex].TrackArtists[releasedata.TrackList[trackindex].TrackArtistCount].Name := mysqlrestemp.FieldValueByName('name');
      releasedata.TrackList[trackindex].TrackArtists[releasedata.TrackList[trackindex].TrackArtistCount].Join := mysqlrestemp.FieldValueByName('join');
      releasedata.TrackList[trackindex].TrackArtists[releasedata.TrackList[trackindex].TrackArtistCount].Anv := mysqlrestemp.FieldValueByName('namevariation');
      if
        (artist_index.IndexOf(releasedata.TrackList[trackindex].TrackArtists[releasedata.TrackList[trackindex].TrackArtistCount].Name) = -1)
        and
        (releasedata.TrackList[trackindex].TrackArtists[releasedata.TrackList[trackindex].TrackArtistCount].Name <> '') then
      begin
        artist_index.Add(releasedata.TrackList[trackindex].TrackArtists[releasedata.TrackList[trackindex].TrackArtistCount].Name);
        artist_reference_index.Add(releasedata.TrackList[trackindex].TrackArtists[releasedata.TrackList[trackindex].TrackArtistCount].Name + ', release: ' +
          ReleaseData.JoinedArtists + ' - ' + releasedata.Name);
      end;

      mysqlrestemp.Next;
      inc(releasedata.TrackList[trackindex].TrackArtistCount);
    end;
  end; *)
end;

procedure GetTrackExtraArtists(trackid: integer; var ReleaseData:
  DBRelease);
var
  //mysqlrestemp: TMysqlResult;
  trackindex, x: integer;
  subqexec, executed: boolean;
  query: string;
begin
  trackindex := ReleaseData.TrackCount;
  //mysqlrestemp := TMysqlResult.create(APIClient, rtUsed);
  query := 'SELECT * FROM releases_tracks_extraartists WHERE `track`= ' +
    inttostr(trackid);
  //mysqlrestemp := APIClient.query(query, true, executed);
(*  if executed then
  begin
    for x := 0 to mysqlrestemp.RowsCount - 1 do
    begin
      SetLength(releasedata.TrackList[trackindex].ExtraArtists,
        releasedata.TrackList[trackindex].ExtraArtistCount + 1);
      releasedata.TrackList[trackindex].ExtraArtists[releasedata.TrackList[trackindex].ExtraArtistCount].Name := mysqlrestemp.FieldValueByName('name');
      releasedata.TrackList[trackindex].ExtraArtists[releasedata.TrackList[trackindex].ExtraArtistCount].Role := mysqlrestemp.FieldValueByName('role');
      releasedata.TrackList[trackindex].ExtraArtists[releasedata.TrackList[trackindex].ExtraArtistCount].Anv := mysqlrestemp.FieldValueByName('namevariation');
      mysqlrestemp.Next;
      inc(releasedata.TrackList[trackindex].ExtraArtistCount);
    end;
  end;
  *)
end;

procedure GetReleaseFormats(releaseid: Integer; var release: DBRelease);
var
  //mysqlsub, mysqlrestemp: TMysqlResult;
  x, y: integer;
  subqexec, executed: boolean;
  subquery, query: string;
begin
 // mysqlrestemp := TMysqlResult.create(APIClient, rtUsed);
 // mysqlsub := TMysqlResult.create(APIClient, rtUsed);
  query := 'SELECT * FROM releases_formats WHERE `release` = ' +
    inttostr(releaseid);
 (* mysqlrestemp := APIClient.query(query, true, executed);
  if executed then
  begin
    for x := 0 to mysqlrestemp.RowsCount - 1 do
    begin
      SetLength(release.Formats, release.formatcount + 1);
      release.Formats[release.formatcount].Name :=
        mysqlrestemp.FieldValueByName('name');
      release.Formats[release.formatcount].Qty :=
        StrToInt(mysqlrestemp.FieldValueByName('quantity'));
      //  logger.Lines.Add('Format: '+release.Formats[release.formatcount].Name+', x'+inttostr(release.Formats[release.formatcount].Qty));
      subquery := 'SELECT * FROM releases_formats_descriptions WHERE release_format = '
        +
        mysqlrestemp.FieldValueByName('id');
      mysqlsub := APIClient.query(subquery, true, subqexec);
      for y := 0 to mysqlsub.RowsCount - 1 do
      begin
        SetLength(release.Formats[release.formatcount].Descriptions,
          release.Formats[release.formatcount].DescriptionCount + 1);
        release.Formats[release.formatcount].Descriptions[release.Formats[release.formatcount].DescriptionCount] := mysqlsub.FieldValueByName('description');
        //   logger.Lines.Add('Formatdescription: '+release.Formats[release.formatcount].Descriptions[release.Formats[release.formatcount].DescriptionCount]);
        inc(release.Formats[release.formatcount].DescriptionCount);
        mysqlsub.Next;
      end;
      Inc(release.FormatCount);
      mysqlrestemp.Next;

    end;
  end;
   *)
end;

function GenerateReleaseData(releaseid: Integer): DBRelease;
var
  trackid: integer;
  x: integer;
  subqexec, executed: boolean;
  query: string;
begin
  Application.ProcessMessages;
  //mysqlrestemp := TMysqlResult.create(APIClient, rtUsed);
  query := 'SELECT * FROM releases WHERE id = ' + inttostr(releaseid);
  //mysqlrestemp := APIClient.query(query, true, executed);
  (*if executed then
  begin
    result.Id := strtoint(mysqlrestemp.FieldValueByName('id'));
    result.MasterId := strtoint(mysqlrestemp.FieldValueByName('master_id'));
    result.JoinedArtists := mysqlrestemp.FieldValueByName('joined_artists');
    result.Name := mysqlrestemp.FieldValueByName('title');
    result.ReleaseDate := mysqlrestemp.FieldValueByName('releasedate');
    result.Notes := mysqlrestemp.FieldValueByName('notes');
    result.Notes := StringReplace(result.notes, #10, #13#10, [rfReplaceAll]);
    result.FormatCount := 0;
    GetReleaseFormats(result.id, result);
    query := 'SELECT * FROM releases_artists RIGHT JOIN artists ON releases_artists.artist = artists.id WHERE `release` = '
      + inttostr(releaseid);
    mysqlrestemp := APIClient.query(query, true, subqexec);
    if subqexec then
    begin
      result.ReleaseArtistCount := 0;
      for x := 0 to mysqlrestemp.RowsCount - 1 do
      begin
        SetLength(result.ReleaseArtists, result.ReleaseArtistCount + 1);
        result.ReleaseArtists[Result.ReleaseArtistCount].Name :=
          mysqlrestemp.FieldValueByName('name');
        result.ReleaseArtists[Result.ReleaseArtistCount].Join :=
          mysqlrestemp.FieldValueByName('join');
        result.ReleaseArtists[Result.ReleaseArtistCount].Anv :=
          mysqlrestemp.FieldValueByName('namevariation');
        if
          (artist_index.IndexOf(result.ReleaseArtists[Result.ReleaseArtistCount].Name) = -1)
          and (result.ReleaseArtists[Result.ReleaseArtistCount].Name <> '') then
        begin
          artist_index.Add(result.ReleaseArtists[Result.ReleaseArtistCount].Name);
          artist_reference_index.Add(result.ReleaseArtists[Result.ReleaseArtistCount].Name + ', release: ' +
            Result.JoinedArtists + ' - ' + Result.Name);

        end;
        Inc(result.ReleaseArtistCount);
        mysqlrestemp.Next;
      end;
    end
    else
      logger.Lines.Add('ARTIST HOMO PASKA error: ' + APIClient.LastError);

    query := 'SELECT * FROM releases_images WHERE `release` = '
      + inttostr(releaseid);
    mysqlrestemp := APIClient.query(query, true, subqexec);
    if subqexec then
    begin
      result.ImageCount := 0;
      for x := 0 to mysqlrestemp.RowsCount - 1 do
      begin
        SetLength(result.Images, result.ImageCount + 1);
        result.Images[Result.ImageCount].ImageType :=
          mysqlrestemp.FieldValueByName('type');
        result.Images[Result.ImageCount].ImageURL :=
          mysqlrestemp.FieldValueByName('uri');
        result.Images[Result.ImageCount].ImageURL150 :=
          mysqlrestemp.FieldValueByName('uri150');
        Inc(result.ImageCount);
        mysqlrestemp.Next;
      end;
    end;

    query := 'SELECT * FROM releases_labels WHERE `release` = '
      + inttostr(releaseid);
    mysqlrestemp := APIClient.query(query, true, subqexec);
    if subqexec then
    begin
      result.LabelCount := 0;
      for x := 0 to mysqlrestemp.rowscount - 1 do
      begin
        SetLength(result.Labels, result.LabelCount + 1);
        result.Labels[result.LabelCount].Name :=
          mysqlrestemp.FieldValueByName('name');
        result.Labels[result.LabelCount].catno :=
          mysqlrestemp.FieldValueByName('catno');
        Inc(result.labelcount);
        mysqlrestemp.next;
      end;
    end;

    query := 'SELECT * FROM releases_genres LEFT JOIN genres ON releases_genres.genre = genres.id WHERE `release` = '
      + inttostr(releaseid);
    mysqlrestemp := APIClient.query(query, true, subqexec);
    if subqexec then
    begin
      result.GenreCount := 0;

      for x := 0 to mysqlrestemp.rowscount - 1 do
      begin
        SetLength(result.Genres, result.GenreCount + 1);
        result.Genres[result.GenreCount] :=
          mysqlrestemp.FieldValue(6);
        Inc(result.GenreCount);
        mysqlrestemp.next;
      end;
    end
    else
      SHOWMESSAGE('ERROR: ' + apiclient.LastError);

    query := 'SELECT * FROM releases_styles RIGHT JOIN styles ON releases_styles.style = styles.id WHERE `release` = '
      + inttostr(releaseid);
    mysqlrestemp := APIClient.query(query, true, subqexec);

    if subqexec then
    begin
      result.StyleCount := 0;
      for x := 0 to mysqlrestemp.rowscount - 1 do
      begin
        SetLength(result.Styles, result.StyleCount + 1);
        result.Styles[result.stylecount] :=
          mysqlrestemp.FieldValue(6);
        Inc(result.StyleCount);
        mysqlrestemp.next;
      end;
    end;

    query := 'SELECT * FROM releases_tracks WHERE `release` = '
      + inttostr(releaseid);
    mysqlrestemp := APIClient.query(query, true, subqexec);
    if subqexec then
    begin
      result.TrackCount := 0;

      for x := 0 to mysqlrestemp.RowsCount - 1 do
      begin

        SetLength(result.TrackList, result.TrackCount + 1);
        trackid := strtoint(mysqlrestemp.FieldValueByName('id'));
        Result.TrackList[result.TrackCount].TrackArtistCount := 0;
        Result.TrackList[result.TrackCount].ExtraArtistCount := 0;
        result.TrackList[Result.TrackCount].Position :=
          mysqlrestemp.FieldValueByName('position');
        result.TrackList[Result.TrackCount].Title :=
          mysqlrestemp.FieldValueByName('title');
        result.TrackList[Result.TrackCount].Duration :=
          mysqlrestemp.FieldValueByName('duration');
        if result.TrackList[Result.TrackCount].Duration <> '' then
          result.TrackList[Result.TrackCount].DurationInt :=
            StrToInt(result.TrackList[Result.TrackCount].Duration)
        else
          result.TrackList[Result.TrackCount].Durationint := 0;

        GetTrackArtists(trackid, Result);
        GetTrackExtraArtists(trackid, Result);
        //result.tracklist[result.trackcount].ExtraArtists := GetExtraArtists(trackid, releaseid);
        Inc(result.TrackCount);
        mysqlrestemp.Next;
      end;
    end;

  end;
    *)
end;

function BuildArtistData(name: string): DBArtist;
var
  //mysqlresartist, mysqlrestemp,
 //   mysqlresaliases, mysqlresnamevars, mysqlresgroups: TMysqlResult;
  x: integer;
  subqexec, executed: boolean;
  query: string;
begin
    Application.ProcessMessages;
    result.aliascount := 0;
    result.imagecount := 0;
    result.membercount := 0;
    result.namevarcount := 0;
    result.grpcount := 0;
    result.urlcount := 0;
   // mysqlresartist := TMysqlResult.create(APIClient, rtStored);
    query := 'SELECT * FROM artists WHERE `name` = ' + QuotedStr(name) +
      '';
   // mysqlresartist := APIClient.query(query, true, executed);

    (*if executed then
    begin
      result.id := StrToInt(mysqlresartist.FieldValueByName('id'));
      result.name := mysqlresartist.FieldValueByName('name');
      result.realname := mysqlresartist.FieldValueByName('realname');
      result.profile := mysqlresartist.FieldValueByName('profile');
      result.profile := StringReplace(result.profile, #10, #13#10,
        [rfReplaceAll]);

      query := 'SELECT * FROM artists_urls WHERE `artist` =  ' +
        IntToStr(result.id);
      mysqlrestemp := TMysqlResult.create(APIClient, rtUsed);
      mysqlrestemp := APIClient.query(query, true, subqexec);
      if subqexec then
      begin
        if mysqlrestemp.rowscount > 0 then
        begin

          for x := 0 to mysqlrestemp.RowsCount - 1 do
          begin
            SetLength(Result.urls, result.urlcount + 1);
            result.urls[result.urlcount].id :=
              StrToInt(mysqlrestemp.fieldvaluebyname('id'));
            result.urls[result.urlcount].url :=
              mysqlrestemp.fieldvaluebyname('url');
            Inc(result.urlcount);
            mysqlrestemp.Next;
          end;
        end;
      end;
      //logger.Lines.SaveToFile('log.txt');
      query := 'SELECT * FROM artists_aliases WHERE `artist` =  ' +
        IntToStr(result.id);
      // mysqlrestemp := TMysqlResult.create(APIClient, rtUsed);
      mysqlresaliases := TMysqlResult.create(APIClient, rtUsed);

      mysqlresaliases := APIClient.query(query, true, subqexec);
      if subqexec then
      begin
        if mysqlresaliases.rowscount > 0 then
        begin
          for x := 0 to mysqlresaliases.RowsCount - 1 do
          begin
            SetLength(Result.aliases, result.aliascount + 1);
            result.aliases[result.aliascount].id :=
              StrToInt(mysqlresaliases.fieldvaluebyname('id'));
            result.aliases[result.aliascount].alias :=
              mysqlresaliases.fieldvaluebyname('alias');
            Inc(result.aliascount);
            mysqlresaliases.Next;
          end;
        end;
      end;

      query := 'SELECT * FROM artists_members WHERE `artist` =  ' +
        IntToStr(result.id);
      mysqlrestemp := TMysqlResult.create(APIClient, rtUsed);
      mysqlrestemp := APIClient.query(query, true, subqexec);
      if subqexec then
      begin
        if mysqlrestemp.rowscount > 0 then
        begin
          for x := 0 to mysqlrestemp.RowsCount - 1 do
          begin
            SetLength(Result.members, result.membercount + 1);
            result.members[result.membercount].id :=
              StrToInt(mysqlrestemp.fieldvaluebyname('id'));
            result.members[result.membercount].member :=
              mysqlrestemp.fieldvaluebyname('member');
            Inc(result.membercount);
            mysqlrestemp.Next;
          end;
        end;
      end;
      mysqlrestemp.free;

      query := 'SELECT * FROM artists_namevariations WHERE `artist` =  ' +
        IntToStr(result.id);
      mysqlrestemp := TMysqlResult.create(APIClient, rtUsed);
      mysqlrestemp := APIClient.query(query, true, subqexec);
      if subqexec then
      begin
        if mysqlrestemp.rowscount > 0 then
        begin
          for x := 0 to mysqlrestemp.RowsCount - 1 do
          begin
            SetLength(Result.namevariations, result.namevarcount
              + 1);
            result.namevariations[result.namevarcount].id :=
              StrToInt(mysqlrestemp.fieldvaluebyname('id'));
            result.namevariations[result.namevarcount].namevar :=
              mysqlrestemp.fieldvaluebyname('namevariation');
            Inc(result.namevarcount);
            mysqlrestemp.Next;
          end;
        end;
      end;
      mysqlrestemp.free;

      query := 'SELECT * FROM artists_groups WHERE `artist` =  ' +
        IntToStr(result.id);
      mysqlrestemp := TMysqlResult.create(APIClient, rtUsed);
      mysqlrestemp := APIClient.query(query, true, subqexec);
      if subqexec then
      begin
        if mysqlrestemp.rowscount > 0 then
        begin
          for x := 0 to mysqlrestemp.RowsCount - 1 do
          begin
            SetLength(Result.groups, result.grpcount + 1);
            result.groups[result.grpcount].id :=
              StrToInt(mysqlrestemp.fieldvaluebyname('id'));
            result.groups[result.grpcount].group :=
              mysqlrestemp.fieldvaluebyname('group');
            Inc(result.grpcount);
            mysqlrestemp.Next;
          end;
        end;
      end;
      mysqlrestemp.free;

      query := 'SELECT * FROM artists_images WHERE `artist` =  ' +
        IntToStr(result.id);
      mysqlrestemp := TMysqlResult.create(APIClient, rtUsed);
      mysqlrestemp := APIClient.query(query, true, subqexec);
      if subqexec then
      begin
        if mysqlrestemp.rowscount > 0 then
        begin
          for x := 0 to mysqlrestemp.RowsCount - 1 do
          begin
            SetLength(Result.images, result.imagecount + 1);
            result.images[result.imagecount].id :=
              StrToInt(mysqlrestemp.fieldvaluebyname('id'));
           if mysqlrestemp.fieldvaluebyname('type')='Primary' then
            result.images[result.imagecount].imgtype :=
              0 else
            result.images[result.imagecount].imgtype :=
              1;
            result.images[result.imagecount].width :=
              StrToInt(mysqlrestemp.fieldvaluebyname('width'));
            result.images[result.imagecount].height :=
              StrToInt(mysqlrestemp.fieldvaluebyname('height'));

            result.images[result.imagecount].uri :=
              mysqlrestemp.fieldvaluebyname('uri');
            result.images[result.imagecount].uri150 :=
              mysqlrestemp.fieldvaluebyname('uri150');
            Inc(result.imagecount);
            mysqlrestemp.Next;
          end;
        end;
      end;
      mysqlrestemp.free;
    end;
  except on e: Exception do
    begin
      showmessage('VITTU SAATAANA HOMO PEKRLE PASKA VITTU PERSE ERROR: ' +
        e.Message);
    end;
      *)

end;

function BuildRecordLabelData(name: string): DBRecordLabel;
var
  //mysqlreslabel, mysqlrestemp: TMysqlResult;
  x: integer;
  subqexec, executed: boolean;
  escapedname, query: string;
begin
  result.imagecnt := 0;
  result.releasecnt := 0;
  result.urlcnt := 0;
  SetLength(result.images, 0);
  SetLength(result.urls, 0);
  SetLength(result.releases, 0);
  escapedname := name;
  escapedname := QuotedStr(name);
//  mysqlreslabel := TMysqlResult.create(APIClient, rtUsed);
//  mysqlrestemp := TMysqlResult.create(APIClient, rtUsed);
  query := 'SELECT * FROM labels WHERE name = ''' + escapedname +
    '''';
//  mysqlreslabel := APIClient.query(query, true, executed);
 (* if executed then
  begin
    result.id := StrToInt(mysqlreslabel.FieldValueByName('id'));

    result.name := mysqlreslabel.FieldValueByName('name');
    logger.Lines.Add('Creating database for ' + result.name);
    result.contactinfo := mysqlreslabel.FieldValueByName('contactinfo');
    result.contactinfo := StringReplace(result.contactinfo, #10, #13#10,
      [rfReplaceAll]);
    result.profile := mysqlreslabel.FieldValueByName('profile');
    result.profile := StringReplace(result.profile, #10, #13#10,
      [rfReplaceAll]);
    result.parentlabel := mysqlreslabel.FieldValueByName('parentlabel');
    query := 'SELECT * FROM labels_images WHERE label =  ' +
      IntToStr(result.id);
    logger.Lines.Add('Fetching image info ...');
    mysqlrestemp := APIClient.query(query, true, subqexec);
    if subqexec then
    begin
      for x := 0 to mysqlrestemp.RowsCount - 1 do
      begin
        SetLength(Result.images, result.imagecnt + 1);
        result.images[result.imagecnt].id :=
          StrToInt(mysqlrestemp.fieldvaluebyname('id'));
        result.images[result.imagecnt].imgtype :=
          StrToInt(mysqlrestemp.fieldvaluebyname('type'));
        result.images[result.imagecnt].width :=
          StrToInt(mysqlrestemp.fieldvaluebyname('width'));
        result.images[result.imagecnt].height :=
          StrToInt(mysqlrestemp.fieldvaluebyname('height'));

        result.images[result.imagecnt].uri :=
          mysqlrestemp.fieldvaluebyname('uri');
        result.images[result.imagecnt].uri150 :=
          mysqlrestemp.fieldvaluebyname('uri150');
        logger.Lines.Add('Added image #' + inttostr(x + 1) + ': ' +
          result.images[result.imagecnt].uri);
        Inc(result.imagecnt);
        mysqlrestemp.Next;
      end;
    end;

    query := 'SELECT * FROM labels_urls WHERE label =  ' +
      IntToStr(result.id);
    logger.Lines.Add('Fetching url info ...');
    mysqlrestemp := APIClient.query(query, true, subqexec);
    if subqexec then
    begin
      for x := 0 to mysqlrestemp.RowsCount - 1 do
      begin
        SetLength(Result.urls, result.urlcnt + 1);
        result.urls[result.urlcnt].id :=
          StrToInt(mysqlrestemp.fieldvaluebyname('id'));
        result.urls[result.urlcnt].url :=
          mysqlrestemp.fieldvaluebyname('url');
        logger.Lines.Add('Added url #' + inttostr(x + 1) + ': ' +
          result.urls[result.urlcnt].url);
        Inc(result.urlcnt);
        mysqlrestemp.Next;
      end;
    end;
    logger.lines.Add('Building release index..');
    query := 'SELECT * FROM releases_labels LEFT JOIN releases ON releases_labels.release = releases.id WHERE name = '''
      + Result.name + ''' ORDER BY releases_labels.catno ASC';
    mysqlrestemp := APIClient.query(query, true, subqexec);
    if subqexec then
    begin
      logger.lines.Add('Releases: ' + inttostr(mysqlrestemp.rowscount));
      for x := 0 to mysqlrestemp.RowsCount - 1 do
      begin
        release_progress := 'Processing rel ' + inttostr(x + 1) + ' / ' +
          inttostr(mysqlrestemp.rowscount);
        SetLength(Result.releases, result.releasecnt + 1);
        result.releases[result.releasecnt] :=
          GenerateReleaseData(StrToInt(mysqlrestemp.FieldValueByName('release')));

        Inc(result.releasecnt);
        mysqlrestemp.Next;
      end;
    end;

  end;
  mysqlrestemp.free;
  *)
end;

procedure InitAPI;
begin
//  APIClient := TMysqlClient.create;
//  apiclient.Host := 'localhost';
//  apiclient.User := 'root';
//  apiclient.Password := 'tMsP1980';
 // apiclient.Db := 'discogs';

//  APIClient.connect;

end;

end.

