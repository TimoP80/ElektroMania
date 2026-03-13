unit Engine_Scenerator;

(*

This unit is dedicated to routines that generate a scene release from
a release in the game. I just thought what would the game be without the
underground warez / music scene.

Stuff done:

- NFO's are able to have ascii graphics inside the generated
  fields

- NFO editor replace mode, easier to add the fields to the NFO

Things to implement / fix in the scene engine:

- Text wrapping for tracklist
  if track name is way too long, then wrap it to the next line after the track number

- Nondestructive replace function, better one than the shitstain that there is now
  Needs to do it character by character

- Groups will add their own notes about the release
  Add as many possible phrases as possible to keep the variety up

- Groups can release stuff that is not out as retail but marked as Unreleased
  If they do so (before release date) it should be marked as promo

- Releases may have random faults. Especially vinyls have a bigger chance of
  something going wrong. As a result, another group should release
  a proper and state why this was done. This could be done by performing a skill
  throw on each track and see if it was successfully ripped. This also requires
  a field that determines a group's skill in creating releases.

- Add digitally mixed releases as CUE + audio (FLAC/MP3/Whatever
  Also make it possible for some groups to mess this up and release as separate tracks
  so another group will proper it

  This should be handled by a function called CheckSceneReleases

  Proper reasons here:

  - CD encoded in 320kbps
  - Mixed CD released as separate tracks
  - Vinyl rip has skips (random injection of that)
  - CD rip has skips (also randomly injected)
  - VBR bitrate is nonstandard
  - WEB encoded as VBR (this scene won't allow it even though the real scene does)

*)

interface

uses
  GameStructures,
  DateUtils, SysUtils, vfsengine,
  JclStrings, engine_filesystemfunctions, JclFileUtils, Recordlabels,
    MusicSceneDB,
  engine_gameworldsimulator, predefined_songs, predefinedreleases,
  GameEngineConfig,
  artistpool_predefined,
  Classes, SceneGroups;

const

  // The group releases a mixed cd as separate tracks
  SC_MIXED_CD_TRACKS_UNMIXED = $1000;

  // The group encodes a web release as VBR
  SC_WEB_RELEASE_ENCODED_AS_VBR = $1001;

  // one or more tracks have skips
  SC_TRACKS_HAVE_SKIPS = $1002;

  // The group uses a non-standard bitrate mode
  SC_NONSTANDARD_VBR_BITRATE = $1003;

  // The group gets the retail date wrong
  SC_RETAIL_STOREDATE_INCORRECT = $1004;

  // The release is not what it advertises to be
  SC_FAKE_RELEASE = $1005;

  // Two very lame ass mistakes!
  // Need to define group skill for these to occur at some point
  SC_VINYL_ENCODED_AS_320 = $1006;
  SC_VINYL_ENCODED_AS_FLAC = $1007;

  // Another rare mistake or idiotic error that may happen
  // The tracks are re-encoded from some low quality versions
  SC_RE_ENCODED_FROM_LOW_QUALITY_SOURCE = $1008;

  // The release does not pass the crc check
  SC_RELEASE_HAS_CRC_ERRORS = $1009;

  // Lame group mistake, release as 128bkps mp3
  SC_RELEASE_ENCODED_MP3_128 = $100A;

function GetFSFile(rel: IXMLSceneReleaseType; Name: string): IXMLFSFileType;
function CreateSceneRelease(src: IXMLReleaseType; grppool:
  IXMLReleaseGroupDBType;
  scenerelpool: IXMLMusicSceneDBType; reclabelpool: IXMLPredefRecordLabelsType;
  reldate: TDateTime; songpool: IXMLPreDefSongsType; ForceGroup: string = '';
  create_proper: boolean = False; proper_source: string = '';
  releasedb: IXMLReleaseDBType = nil): IXMLSceneReleaseType;

function IsReleaseProper(src: IXMLscenereleasetype; releasepool:
  IXMLReleasedbtype;
  labelpool: IXMLPredefRecordLabelstype; var nuke_reason_code: integer):
    boolean;
function NFOReplace(src: string; field, str: string; originalline: string):
  string;
function GetSceneReleaseByName(Name: string;
  scenepool: IXMLMusicSceneDBType): IXMLSceneReleaseType;
function GetSceneReleaseWithReleaseUID(Name: string;
  scenepool: IXMLMusicSceneDBType): IXMLSceneReleaseType;
function ReasonCodeToStringCode(reasoncode: integer): string;
function GetReasonCodeAsString(reasoncode: integer): string;
function SelectRandomGroupForRelease(rel: IXMLReleaseType;
  grppool: IXMLReleaseGroupDBType; losslessonly: boolean = False): string;
function GetProperReasoncode(src: IXMLscenereleasetype;
  releasepool: IXMLReleasedbtype; labelpool: IXMLPredefRecordLabelstype):
    integer;

implementation

uses
  Game_Waitscreen, folderviewer, Dialogs, Masks, Math, XMLIntf;

function ReasonCodeToStringCode(reasoncode: integer): string;
begin
  case reasoncode of
    // The group releases a mixed cd as separate tracks
    SC_MIXED_CD_TRACKS_UNMIXED:
      begin
        Result := 'SC_MIXED_CD_TRACKS_UNMIXED';
      end;
    // The group encodes a web release as VBR
    SC_WEB_RELEASE_ENCODED_AS_VBR:
      begin
        Result := 'SC_WEB_RELEASE_ENCODED_AS_VBR';
      end;

    // one or more tracks have skips
    SC_TRACKS_HAVE_SKIPS:
      begin
        Result := 'SC_TRACKS_HAVE_SKIPS';
      end;

    // The group uses a non-standard bitrate mode
    SC_NONSTANDARD_VBR_BITRATE:
      begin
        Result := 'SC_NONSTANDARD_VBR_BITRATE';
      end;

    // The group gets the retail date wrong
    SC_RETAIL_STOREDATE_INCORRECT:
      begin
        Result := 'SC_RETAIL_STOREDATE_INCORRECT';
      end;

    // The release is not what it advertises to be
    SC_FAKE_RELEASE:
      begin
        Result := 'SC_FAKE_RELEASE';
      end;

    // Two very lame ass mistakes!
    // Need to define group skill for these to occur at some point
    SC_VINYL_ENCODED_AS_320:
      begin
        Result := 'SC_VINYL_ENCODED_AS_320';
      end;
    SC_VINYL_ENCODED_AS_FLAC:
      begin
        Result := 'SC_VINYL_ENCODED_AS_FLAC';
      end;

    // Another rare mistake or idiotic error that may happen
    // The tracks are re-encoded from some low quality versions
    SC_RE_ENCODED_FROM_LOW_QUALITY_SOURCE:
      begin
        Result := 'SC_RE_ENCODED_FROM_LOW_QUALITY_SOURCE';
      end;

    // The release does not pass the crc check
    SC_RELEASE_HAS_CRC_ERRORS:
      begin
        Result := 'SC_RELEASE_HAS_CRC_ERRORS';
      end;
    // NOOBS DERPIN'
    SC_RELEASE_ENCODED_MP3_128:
      begin
        Result := 'SC_RELEASE_ENCODED_MP3_128';
      end;

  end;

end;

function GetReasonCodeAsString(reasoncode: integer): string;
begin

  case reasoncode of
    SC_MIXED_CD_TRACKS_UNMIXED:
      Result := 'Mixed CD encoded as separate tracks';
    SC_WEB_RELEASE_ENCODED_AS_VBR:
      Result := 'Web release encoded as VBR';
    SC_VINYL_ENCODED_AS_320:
      Result := 'Vinyl release encoded as 320kbps';
    SC_VINYL_ENCODED_AS_FLAC:
      Result := 'Vinyl release encoded as FLAC';
    SC_TRACKS_HAVE_SKIPS:
      Result := 'One or more tracks have skips';
    SC_NONSTANDARD_VBR_BITRATE:
      Result := 'Nonstandard VBR bitrate mode (must be 160 or 192)';
    SC_RETAIL_STOREDATE_INCORRECT:
      Result := 'Invalid store date';
    SC_FAKE_RELEASE:
      Result := 'Fake release';
    SC_RE_ENCODED_FROM_LOW_QUALITY_SOURCE:
      Result := 'Re-encoded from a low quality source';
    SC_RELEASE_ENCODED_MP3_128:
      Result := 'MP3 encoded at 128kbps';

  else
    Result := 'Unknown reason';

  end;
end;

function QuickFileSizeQuery(fname: string): integer;
var
  x, ind: integer;
  f: file;
begin
  Result := 0;
  if Pos('UserGFX',fname)<>0 then
  begin
    debug('FIlename: '+fname);
    Debug('full path: '+gamepath+'\Data\Mods\'+modpath+'\'+fname);
    AssignFile(f,gamepath+'\Data\Mods\'+modpath+'\'+fname);
    Reset(f,1);
    Result := filesize(f);
    closefile(f);
    exit;

  end;
  ind := vfs_get_file_index(globalgfx, fname);

  if ind <> -1 then
  begin
    Result := globalgfx.files[ind].size_uncompressed;
  end;
  if ind = -1 then
  begin

    for x := 0 to Modgfxcnt - 1 do
    begin
      debug(modgfx[x].vfsrec.packfilename);
      ind := vfs_get_file_index(modgfx[x].vfsrec, fname);
      if ind <> -1 then
      begin

        Result := modgfx[x].vfsrec.files[ind].size_uncompressed;
        exit;
      end;

    end;

  end;

end;

function GetSceneReleaseWithReleaseUID(Name: string;
  scenepool: IXMLMusicSceneDBType): IXMLSceneReleaseType;
var
  u: integer;
begin
  Result := nil;
  // debug('<< GetSceneReleaseUID: '+name+' >>');
  for u := 0 to scenepool.Count - 1 do
  begin
    if Name = scenepool.SceneRelease[u].ReleaseSrc then
    begin
      //    debug('Result >> '+scenepool.SceneRelease[u].Name);
      Result := scenepool.SceneRelease[u];
      exit;
    end;
  end;
end;

function GetSceneReleaseByName(Name: string;
  scenepool: IXMLMusicSceneDBType): IXMLSceneReleaseType;
var
  u: integer;
begin
  Result := nil;
  for u := 0 to scenepool.Count - 1 do
  begin
    if Name = scenepool.SceneRelease[u].Name then
    begin
      Result := scenepool.SceneRelease[u];
      exit;
    end;
  end;
end;

function GroupGenreMatch(genre: string; grp: IXMLSceneGroupType): boolean;
var
  t: integer;
begin
  Result := False;
  for t := 0 to grp.ReleaseGenres.Count - 1 do
  begin
    if genre = grp.ReleaseGenres.RelGenreData[t] then
    begin
      Result := True;
      exit;
    end;
  end;
end;

function GetGroupByName(Name: string;
  grppool: IXMLReleaseGroupDBType): IXMLSceneGroupType;
var
  t: integer;
begin
  Result := nil;
  for t := 0 to grppool.Count - 1 do
  begin
    if grppool.scenegroup[t].Name = Name then
    begin
      Result := grppool.SceneGroup[t];
      exit;
    end;

  end;

end;

function GroupFormatMatch(fmt: string; grp: IXMLSceneGroupType): boolean;
var
  t: integer;
begin
  Result := False;
  for t := 0 to grp.ReleaseFormats.Count - 1 do
  begin
    if fmt = grp.ReleaseFormats.RelFMT[t] then
    begin
      Result := True;
      exit;
    end;
  end;
end;

function GetLosslessFormat(grp: IXMLSceneGroupType): string;
var
  t: integer;
var
  list: TStrings;
begin
  list := TStringList.Create;
  for T := 0 to grp.releaseformats.Count - 1 do
  begin
    if pos(widestring('FLAC'), grp.ReleaseFormats.RelFMT[t]) <> 0 then
      list.add(grp.ReleaseFormats.RelFMT[t]);
    if pos(widestring('WAV'), grp.ReleaseFormats.RelFMT[t]) <> 0 then
      list.add(grp.ReleaseFormats.RelFMT[t]);
    if pos(widestring('APE'), grp.ReleaseFormats.RelFMT[t]) <> 0 then
      list.add(grp.ReleaseFormats.RelFMT[t]);
  end;
  Result := list[random(list.Count)];
  list.Free;
end;

function IsLosslessGroup(grp: IXMLSceneGroupType): boolean;
var
  t: integer;
begin
  Result := False;
  for T := 0 to grp.releaseformats.Count - 1 do
  begin
    if pos(widestring('FLAC'), grp.ReleaseFormats.RelFMT[t]) <> 0 then
      Result := True;
    if pos(widestring('WAV'), grp.ReleaseFormats.RelFMT[t]) <> 0 then
      Result := True;
    if pos(widestring('APE'), grp.ReleaseFormats.RelFMT[t]) <> 0 then
      Result := True;
  end;
end;

function GetNumGroupsForRelease(rel: IXMLReleaseType;
  grppool: IXMLReleaseGroupDBType): integer;
var
  grplist: TStrings;
  t: integer;
  x: integer;
  format: string;
  genre: string;
begin
  format := rel.Format;
  genre := rel.Genre;
  grplist := TStringList.Create;
  for t := 0 to grppool.Count - 1 do
  begin
    if (GroupGenreMatch(genre, grppool.SceneGroup[t]) = True) and
      (GroupFormatMatch(format, grppool.SceneGroup[t]) = True) then
    begin
      grplist.Add(grppool.SceneGroup[t].Name);
    end;
  end;
  Result := grplist.Count;
  grplist.Free;
end;

//
// Find group that does not release lossless, they should only be released after a proper mp3
//
function SelectRandomGroupForRelease(rel: IXMLReleaseType;
  grppool: IXMLReleaseGroupDBType; losslessonly: boolean = False): string;
var
  grplist: TStrings;
  t: integer;
  x: integer;
  format: string;
  genre: string;
begin
  format := rel.Format;
  genre := rel.Genre;
  grplist := TStringList.Create;
  for t := 0 to grppool.Count - 1 do
  begin
    if losslessonly = True then
    begin
      if (GroupGenreMatch(genre, grppool.SceneGroup[t]) = True) and
        (GroupFormatMatch(format, grppool.SceneGroup[t]) = True) and
        (IsLosslessGroup(grppool.SceneGroup[t]) = True) then
      begin
        grplist.Add(grppool.SceneGroup[t].Name);
      end;
    end
    else
    begin
      if (GroupGenreMatch(genre, grppool.SceneGroup[t]) = True) and
        (GroupFormatMatch(format, grppool.SceneGroup[t]) = True)
      and (IsLosslessGroup(grppool.SceneGroup[t])=false) then
      begin
        grplist.Add(grppool.SceneGroup[t].Name);
      end;
    end;

  end;
  if grplist.Count > 0 then
  begin
    Result := grplist[random(grplist.Count)];
    debug('Selected group ' + Result);
  end
  else
    Result := '';
    grplist.free;
end;

function FileSystem_Add(Name: string; scenerel: IXMLSceneReleaseType):
  IXMLFSFileType;
begin
  Result := scenerel.FileSystem.Add;
  Result.TrackHasSkips := False;
  Result.TrackSkipOffset := -1;
  Result.Name := Name;
end;

function ReplaceTrackChars(input: string): string;
var
  temp: string;
begin
  temp := input;
  temp := stringReplace(temp, ')', '', [rfReplaceAll]);
  temp := stringReplace(temp, ',', '_', [rfReplaceAll]);
  temp := stringReplace(temp, '!', '_', [rfReplaceAll]);
  temp := stringReplace(temp, '(', '_', [rfReplaceAll]);
  temp := stringReplace(temp, ' ', '_', [rfReplaceAll]);
  temp := stringReplace(temp, '''', '', [rfReplaceAll]);
  temp := stringReplace(temp, '/', '_', [rfReplaceAll]);
  temp := stringReplace(temp, '+', 'plus', [rfReplaceAll]);

  temp := stringReplace(temp, '&', 'and', [rfReplaceAll]);
  temp := stringReplace(temp, 'å', 'a', [rfReplaceAll]);
  temp := stringReplace(temp, 'ä', 'a', [rfReplaceAll]);
  temp := stringReplace(temp, 'Ä', 'A', [rfReplaceAll]);
  temp := stringReplace(temp, 'ö', 'o', [rfReplaceAll]);
  temp := stringReplace(temp, 'Ö', 'O', [rfReplaceAll]);
  temp := stringReplace(temp, 'Å', 'a', [rfReplaceAll]);
  Result := temp;
end;

function ReplaceCommonChars(input: string): string;
var
  temp: string;
begin
  temp := input;
  temp := stringReplace(temp, ' / ', '__', [rfReplaceAll]);
  temp := stringReplace(temp, ' ', '_', [rfReplaceAll]);

  temp := stringReplace(temp, '+', 'plus', [rfReplaceAll]);
  temp := stringReplace(temp, ',', '_', [rfReplaceAll]);
  temp := stringReplace(temp, ':', '_', [rfReplaceAll]);

  temp := stringReplace(temp, '!', '_', [rfReplaceAll]);
  temp := stringReplace(temp, '&', 'and', [rfReplaceAll]);
  temp := stringReplace(temp, 'ä', 'a', [rfReplaceAll]);
  temp := stringReplace(temp, 'Ä', 'A', [rfReplaceAll]);
  temp := stringReplace(temp, 'ö', 'o', [rfReplaceAll]);
  temp := stringReplace(temp, 'Ö', 'O', [rfReplaceAll]);
  temp := stringReplace(temp, 'Ä', 'A', [rfReplaceAll]);
  temp := stringReplace(temp, 'Å', 'a', [rfReplaceAll]);
  Result := temp;
end;

function ReleaseExistsByChosenGroup(grpname: string; relsrc: string;
  scenepool: IXMLMusicSceneDBType): boolean;
var
  t: integer;
begin
  Result := False;
  for t := 0 to scenepool.Count - 1 do
  begin
    if (relsrc = scenepool.SceneRelease[t].ReleaseSrc) and
      (grpname = scenepool.SceneRelease[t].ReleaseGroup) then
    begin
      Result := True;
      exit;
    end;

  end;
end;

function CreateCRC: string;
var
  i, rndchecksum: integer;

begin
  Result := '';
  for I := 0 to 3 do
  begin
    rndchecksum := random(256);
    Result := Result + format('%0.2x', [rndchecksum]);
  end;
  Result := lowercase(Result);
end;

function GetFSFile(rel: IXMLSceneReleaseType; Name: string): IXMLFSFileType;
var
  t: integer;
begin
  Result := nil;
  for t := 0 to rel.FileSystem.Count - 1 do
  begin
    if (rel.filesystem.FSFile[t].Name = Name) or
      (MatchesMask(rel.FileSystem.fsfile[t].Name, Name)) then
    begin
      Result := rel.filesystem.FSFile[t];
      exit;
    end;
  end;
end;

function InsertSpaces(src: string; start, stop: integer): string;
var

  t: integer;
begin
  Result := src;
  //  debug('InsertSpaces: ' + src);
  //  debug('start=' + IntToStr(start) + ' stop=' + IntToStr(stop));
  t := start;
  if t <> 0 then
  begin
    while t < stop do
    begin
      Insert(' ', Result, start);
      Inc(t);
    end;
  end;
end;

function DeleteSpaces(src: string; start, stop: integer): string;
var

  t: integer;
begin
  Result := src;
  // debug('DeleteSpaces: ' + src);
  //  debug('start=' + IntToStr(start) + ' stop=' + IntToStr(stop));
  if stop > length(src) then
  begin
    //   debug('stop is out of range! VITTU!');
    stop := length(src);
    //   debug('Not deleting spaces');
    exit;
  end;

  t := start;
  if t <> 0 then
  begin
    while t < stop do
    begin
      Delete(Result, start, 1);
      Inc(t);
    end;
  end;
end;

function EmptySpaceString(start, stop: integer): string;
var
  t: integer;
begin
  Result := '';
  for t := start to stop do
    Result := Result + ' ';
end;

function CountMarkersInLine(s: string): integer;
var
  str: string;
  markersfound: integer;
  markerpairsfound: integer;
  charwalker: integer;
begin
  str := s;
  charwalker := 0;
  markersfound := 0;
  markerpairsfound := 0;
  while charwalker < length(s) do
  begin

    if str[charwalker] = '%' then
      Inc(markersfound);

    if markersfound = 2 then
    begin
      markersfound := 0;
      Inc(markerpairsfound);
    end;

    Inc(charwalker);
  end;

  Result := markerpairsfound;

end;

function CenterString(aStr: string; Len: integer): string;
var
  posStr: integer;
begin
  if Length(aStr) > Len then
    Result := Copy(aStr, 1, Len)
  else
  begin
    posStr := (len - Length(aStr)) div 2;
    Result := Format('%*s', [len, aStr + Format('%-*s', [posStr, ''])]);
  end;
end;

function GenerateList(str: string; Linetemplate: string; RepeatedField: string):
  string;
var
  wrappedtextlines: TStrings;
  lineoutput: string;
  lineinput: string;
  i: integer;
begin
  wrappedtextlines := TStringList.Create;
  wrappedtextlines.Text := str;
  for I := 0 to wrappedtextlines.Count - 1 do
  begin
    lineinput := linetemplate;
    lineoutput := lineinput;

    //    if i > 0 then
    //    begin

    //    end else
    //    begin
    //    wrappedtextlines[i] := Trim(wrappedtextlines[i]);
    //     end;

    lineoutput := nforeplace(lineoutput, repeatedfield, wrappedtextlines[i],
      lineinput);

    if wrappedtextlines[i] <> '' then
      wrappedtextlines[i] := lineoutput;

  end;
  // throw out the last linebreak
  Result := '';
  for i := 0 to wrappedtextlines.Count - 1 do
  begin
    if i < wrappedtextlines.Count - 1 then
      Result := Result + wrappedtextlines[i] + #13#10
    else
      Result := Result + wrappedtextlines[i];
  end;
   wrappedtextlines.Free;
end;

function GenerateWrappedTextCentered(str: string; spacingstring: string;
  Linetemplate: string; RepeatedField: string; linewrapsize: integer = 50;
  centerlinelength: integer = 50): string;
var
  wrappedtextlines: TStrings;
  lineoutput: string;
  lineinput: string;
  i: integer;
begin
  wrappedtextlines := TStringList.Create;
  wrappedtextlines.Text := wraptext(str, #13#10, [',', '.', ' '], linewrapsize);
  for I := 0 to wrappedtextlines.Count - 1 do
  begin
    lineinput := linetemplate;
    lineoutput := lineinput;
    wrappedtextlines[i] := Trim(wrappedtextlines[i]);
    wrappedtextlines[i] := CenterString(wrappedtextlines[i], centerlinelength);
    lineoutput := nforeplace(lineoutput, repeatedfield,
      wrappedtextlines[i], lineinput);

    wrappedtextlines[i] := lineoutput;

  end;
  Result := '';
  for i := 0 to wrappedtextlines.Count - 1 do
  begin
    if i < wrappedtextlines.Count - 1 then
      Result := Result + wrappedtextlines[i] + #13#10
    else
      Result := Result + wrappedtextlines[i];
  end;
 wrappedtextlines.Free;
end;

function GenerateWrappedText(str: string; spacingstring: string;
  Linetemplate: string; RepeatedField: string; linewrapsize: integer = 50):
    string;
var
  wrappedtextlines: TStrings;
  lineoutput: string;
  lineinput: string;
  i: integer;
begin
  wrappedtextlines := TStringList.Create;

  wrappedtextlines.Text := wraptext(str, #13#10, [',', '.', ' '], linewrapsize);
  for I := 0 to wrappedtextlines.Count - 1 do
  begin
    lineinput := linetemplate;
    lineoutput := lineinput;

    //    if i > 0 then
    //    begin

    wrappedtextlines[i] := Trim(wrappedtextlines[i]);

    //    end else
    //    begin
    //    wrappedtextlines[i] := Trim(wrappedtextlines[i]);
    //     end;

    wrappedtextlines[i] := stringreplace(wrappedtextlines[i], '#',
      '''', [rfReplaceAll]);

    lineoutput := nforeplace(lineoutput, repeatedfield, wrappedtextlines[i],
      lineinput);
    debug('lineoutput = ' + lineoutput);

    wrappedtextlines[i] := lineoutput;

  end;
  // throw out the last linebreak
  Result := '';
  for i := 0 to wrappedtextlines.Count - 1 do
  begin
    if i < wrappedtextlines.Count - 1 then
      Result := Result + wrappedtextlines[i] + #13#10
    else
      Result := Result + wrappedtextlines[i];
  end;
 wrappedtextlines.free;
end;

function findlinewithmarker(s: string; strs: TStrings): integer;
var
  t: integer;
begin
  Result := -1;
  for t := 0 to strs.Count - 1 do
  begin
    if pos(s, strs[t]) <> 0 then
    begin
      Result := t;
      exit;
    end;
  end;
end;

function NFOReplaceNoSpacing(src: string; field, str: string): string;
var
  len: integer;
  markers: integer;
begin
  Result := src;
  if pos(field, src) <> 0 then
  begin
    Result := StringReplace(Result, field, str, [rfReplaceAll]);
  end;

end;

function NFOReplace(src: string; field, str: string; originalline: string):
  string;
var
  len: integer;
  originalmarkers: integer;
  markers: integer;
begin

  Result := src;
  if pos('  ', src) = 0 then
  begin
    Result := NFOReplaceNoSpacing(src, field, str);
    exit;
  end;
  if pos(field, src) <> 0 then
  begin
    markers := CountMarkersInLine(src);
    originalmarkers := CountMarkersInLine(originalline);
    if (markers > 0) then
    begin
      //if originalmarkers > 1 then
      //  debug('Caution, multiple markers found!');

      if length(field) > length(str) then
      begin
        //  debug('Field is longer than the string');
        //  debug('Field=' + IntToStr(length(field)) + ', string=' + IntToStr(length(str)));

        // If there are more than 2 markers, do not replace shit with spaces
        if markers >= 2 then
          Result := StringReplace(Result, field, str, [rfReplaceAll])
        else

          Result := StringReplace(Result, field, str +
            EmptySpaceString(1, length(field) - length(str)), []);
        /// debug('Compare: original line length: ' + IntToStr(length(originalline)) +
        //    ' current line length: ' + IntToStr(length(Result)));
        //  debug('Spaces to be inserted == ' + IntToStr(
        //    length(EmptySpaceString(1, length(field) - length(str)))));
      end
      else if length(str) > length(field) then
      begin
        //debug('Field is shorter than the string');
        //debug('Field=' + IntToStr(length(field)) + ', string=' + IntToStr(length(str)));
        if markers >= 2 then
          Result := StringReplace(Result, field, str, [rfReplaceAll])
        else
          Result := StringReplace(Result, field +
            EmptySpaceString(1, length(str) - length(field)), str +
            EmptySpaceString(1, length(str) - length(field)), []);

        if length(EmptySpaceString(1, length(str) - length(field))) >
          length(originalline) then
        begin
          //  debug('VITTU THE STRING SAATANA GOES BEYOND LINE: ' + IntToStr(
          //    length(EmptySpaceString(1, length(str) - length(field)))));
        end;

        //      debug('Space deletion occurs');
        //      debug('Replacing ' + str + ' + length of str ' + IntToStr(length(str)));
        Result := deletespaces(Result, pos(str, Result) + length(str),
          pos(str, Result) + length(str) +
          length(EmptySpaceString(1, length(str) - length(field))));

        //      debug('Compare: original line length: ' + IntToStr(length(originalline)) +
        //        ' current line length: ' + IntToStr(length(Result)));
        if length(originalline) <> length(Result) then
        begin
          debug('ERROR!!! Line lengths do not match, Too much shit was deleted from this line');
          debug('');
          debug('Original: ' + originalline);
          debug('Replaced: ' + Result);

          //   MessageDlg(format('Warning! NFO Generator made a fucking mistake' +
          //     #13 + #10 + '' + #13 + #10 + 'PLEASE NOTE THIS!!!!' + #13 + #10 + '' + #13 + #10 +
          //     'Line length: %d' + #13 + #10 + 'Replaced length: %d' + #13 + #10 + '' + #13 + #10 +
          //     'You do the math.' + #13 + #10 + '' + #13 + #10 + '(This is not supposed to happen)',
          //     [length(originalline), length(Result)]), mtError, [mbOK], 0);
        end;

        //  result:=stringreplace(result,EmptySpaceString(1, length(str) - length(field)),'',[]);

      end;

      markers := CountMarkersInLine(src);
      if markers > 0 then
      begin
        Result := StringReplace(Result, field, str, [rfReplaceAll]);

      end;
    end
    else
      Result := StringReplace(Result, field, str, [rfReplaceAll]);
  end;

end;

function GetMsgGroupFromNotes(id: string;
  scenegrp: IXMLSceneGroupType): IXMLMsgDatatype;
var
  u: integer;
begin
  Result := nil;
  for u := 0 to scenegrp.ReleaseNoteMessages.Count - 1 do
  begin
    if scenegrp.ReleaseNoteMessages.MsgData[u].Id = id then
    begin
      Result := scenegrp.ReleaseNoteMessages.MsgData[u];
      exit;
    end;
  end;
  debug('Could not find msg group ' + id + ' for group ' + scenegrp.Name);
end;

function Random_Msg_From_ID_Notes(id: string; scenegrp: ixmlscenegrouptype):
  string;
var
  ind: integer;
  msggrp: IXmlmsgdatatype;
  msg: string;
begin
  msggrp := GetMsgGroupFromNotes(id, scenegrp);
  if msggrp.Count = 0 then
  begin
    debug('no messages in msg group ' + id + ' for group ' + scenegrp.Name);
    Result := '';
    exit;
  end;
  ind := random(msggrp.Count);
  Result := msggrp.RandomMsg[ind];
  debug('Random_MSG: ' + id + ', returned msgbase: ' + result);
end;

function GenerateProperNotes(rel: IXMLSceneReleaseType;
  scenegrp: IXMLSceneGroupType; grppool: IXMLReleaseGroupDBType;
  scenepool: IXMLMusicSceneDBType; releasepool: IXMLReleaseDBType;
  labelpool: IXMLPredefRecordLabelsType): string;
var
  additionals, msgbase: string;
  skippingtracklist: TStrings;
  origgrp: IXMLSceneGroupType;
  sceneorig: IXMLSceneReleaseType;
  thesrc: IXMLReleaseType;
  z, proper_reason: integer;
begin
  sceneorig := GetSceneReleaseByName(rel.ProperReleaseSource, scenepool);
  origgrp := GetGroupByName(sceneorig.ReleaseGroup, grppool);

  thesrc := FindReleaseByUID(labelpool, releasepool, sceneorig.ReleaseSrc);

  if scenegrp.Name = origgrp.Name then
    additionals := 'SELFGRP'
  else
    additionals := 'NOTSELFGRP';

  proper_reason := getproperreasoncode(sceneorig, releasepool, labelpool);
  debug('Proper reason == $' + inttohex(proper_reason, 8));
  if proper_reason = -1 then
    debug('VITTU SAATANA PERKELE TAMPERE -1');
  case proper_reason of
    SC_NONSTANDARD_VBR_BITRATE:
      begin

        msgbase := Random_Msg_From_ID_Notes('PROPER_NOTES_INVALIDBITRATE_' +
          additionals, scenegrp);
        msgbase := stringreplace(msgbase, '%BITRATE%',
          IntToStr(sceneorig.Bitrate),
          [rfreplaceAll]);

      end;
    SC_WEB_RELEASE_ENCODED_AS_VBR:
      begin
        msgbase := Random_Msg_From_ID_Notes('PROPER_NOTES_WEBASVBR_' +
          additionals, scenegrp);
      end;
    SC_MIXED_CD_TRACKS_UNMIXED:
      begin
        msgbase := Random_Msg_From_ID_Notes('PROPER_NOTES_MIXED_NO_CUE_' +
          additionals, scenegrp);
      end;
    SC_RELEASE_ENCODED_MP3_128:
      begin
        msgbase := Random_Msg_From_ID_Notes('PROPER_NOTES_128KBPS_' +
          additionals, scenegrp);
      end;
    SC_FAKE_RELEASE:
      begin
        msgbase := Random_Msg_From_ID_Notes('PROPER_NOTES_FAKERELEASE_' +
          additionals, scenegrp);
      end;
    SC_TRACKS_HAVE_SKIPS:
      begin
        msgbase := Random_Msg_From_ID_Notes('PROPER_NOTES_TRACKSKIPS_' +
          additionals, scenegrp);
        skippingtracklist := TStringList.Create;
        for z := 0 to sceneorig.FileSystem.Count - 1 do
        begin
          if sceneorig.FileSystem.FSFile[z].TrackHasSkips = true then
          begin
            skippingtracklist.Add(sceneorig.FileSystem.FSFile[z].Name);
          end;
        end;
         msgbase := stringreplace(msgbase, '%SKIPPINGTRACKS%', ListTstrings(skippingtracklist), [rfreplaceAll]);
      skippingtracklist.free;
        end;
    SC_VINYL_ENCODED_AS_320:
      begin
        msgbase := Random_Msg_From_ID_Notes('PROPER_NOTES_VINYL_320_' +
          additionals, scenegrp);
      end;
    SC_VINYL_ENCODED_AS_FLAC:
      begin
        msgbase := Random_Msg_From_ID_Notes('PROPER_NOTES_VINYL_FLAC_' +
          additionals, scenegrp);
      end;

  end;

  msgbase := stringreplace(msgbase, '%SRCGROUP%', origgrp.Name, [rfreplaceAll]);
  msgbase := stringreplace(msgbase, '%SRCGRP%', origgrp.Name, [rfreplaceAll]);
  msgbase := stringreplace(msgbase, '%SRCREL%', sceneorig.Name, [rfreplaceAll]);
  msgbase := stringreplace(msgbase, '%SRCNAME%',
    GetReleaseArtist(thesrc) + ' - ' + thesrc.Title, [rfreplaceAll]);
  if msgbase = '' then
  begin
    debug('No messages for proper notes, exit.');
    Result := '';
    exit;
  end;
  Result := msgbase;
end;

function CreateNFO(scenegrppool: IXMLReleaseGroupDBType; grp:
  IXMLSceneGroupType;
  rel: IXMLSceneReleaseType; src: IXMLReleaseType;
  reclabelpool: IXMLPredefRecordLabelsType; songpool: IXMLPreDefSongsType;
  scenerelpool: IXMLMusicSceneDBType; releasepool: IXMLReleaseDBType): string;
var
  i, labelind, s, t: integer;
  tracklist: TStrings;
  longesttrack, tracklistpos: integer;
  encoder: string;
  greetslist: TStrings;
  grpind: integer;
  relnotesline: integer;
  tracklistline: integer;
  spacingsize: integer;
  disctotal: integer;
  snglength: integer;
  songnamelengths: array of integer;
  songnamelengthsize: integer;
  groupcomments, relnotesspace, tracklstspace: string;
  relnotespos: integer;
  greetscnt: integer;
  templatestrs: TStrings;
  originaltemplate: TStrings;
  tracknumberandname, template: string;
  relnotestemp: string;
  song: IXMLSongType;
  trackname: string;
  tracksplit: TStrings;
  srcreclabel: IXMLRecordLabeltype;
  totaldur, trackcnt: integer;
begin

  templatestrs := TStringList.Create;
  template := grp.NFOTemplate;
  template := StringReplace(template, #10, #13#10, [rfReplaceAll]);
  // Use the original template for checking markers
  originaltemplate := TStringList.Create;
  originaltemplate.Text := template;
  templatestrs.Text := template;
  trackcnt := 0;
  totaldur := 0;
  songnamelengthsize := 0;

  if rel.IsProperRelease = True then
  begin
    if grp.ReleaseNoteMessages.Count > 0 then
    begin
      debug('Generating proper notes');
      groupcomments := 'Proper notes: ' + #13#10 + GenerateProperNotes(rel, grp,
        scenegrppool,
        scenerelpool, releasepool, reclabelpool);
      if groupcomments <> '' then
        debug('result: ' + groupcomments)
      else
        debug('Vittu no string generated, fine');

    end
    else
    begin

    end;
  end;

  for s := 0 to src.Tracklist.Count - 1 do
  begin
    for t := 0 to src.tracklist.Disc[s].Count - 1 do
    begin
      setlength(songnamelengths, songnamelengthsize + 1);
      songnamelengths[songnamelengthsize] :=
        length(src.tracklist.Disc[s].Track[t].Text);
      Inc(songnamelengthsize);
    end;
  end;
  longesttrack := MaxIntValue(songnamelengths);

  tracklist := TStringList.Create;

  // This crap shit nigga must be reworked
  // to work better with the Overwriting nforeplace functions
  for s := 0 to src.Tracklist.Count - 1 do
  begin
    disctotal := 0;
    if src.tracklist.Count > 1 then
    begin
      tracklist.add('CD' + IntToStr(s + 1) + ':');
      tracklist.add('');
    end;

    for t := 0 to src.tracklist.Disc[s].Count - 1 do
    begin
      song := GetSongFromRelease(src, src.tracklist.Disc[s].Track[t], songpool);
      if song <> nil then
      begin

        trackname := src.tracklist.Disc[s].Track[t].Text;

        tracknumberandname :=
          format('%0.2d. %s', [t + 1, trackname]);
        if longesttrack < 37 then

          spacingsize := longesttrack + 12
        else
         if longesttrack=37 then
          spacingsize := longesttrack
     else if longesttrack>37 then
          spacingsize := longesttrack + 6;
       debug('Spacing size: '+inttostr(spacingsize)+', longesttrack: '+inttostr(longesttrack));
        if src.tracklist.Disc[s].Track[t].Durationoverride <> '' then
          snglength := StrToInt(src.tracklist.Disc[s].Track[t].durationoverride)
        else
          snglength := song.Length;

        if length(tracknumberandname) > 37 then
        begin
          tracksplit := TStringList.Create;
          tracknumberandname := WrapText(tracknumberandname, #13#10 + '    ',
            [' '], 37);
          tracksplit.Text := tracknumberandname;
          tracklist.Add(tracknumberandname + EmptySpaceString(
            length(tracksplit[tracksplit.Count - 1]), spacingsize) +
            formatduration(snglength));
          tracksplit.Free;
        end
        else
          tracklist.Add(tracknumberandname + EmptySpaceString(
            length(tracknumberandname), spacingsize) +
              formatduration(snglength));

        Inc(disctotal, snglength);
        Inc(totaldur, snglength);
      end;
      Inc(trackcnt);
    end;

    if (src.tracklist.Count > 1) and (s <= src.tracklist.Count - 1) then
    begin
      tracklist.add('');
      tracklist.add('Total: ' + formatduration(disctotal));
      tracklist.add('');
      disctotal := 0;
    end;

  end;

  for i := 0 to templatestrs.Count - 1 do
  begin
    template := templatestrs[i];
    template := nforeplace(template, '%RIPDATE%', rel.RipDate,
      originaltemplate[i]);
    //  StringReplace(template, '%RIPDATE%', rel.RipDate, [rfReplaceAll]);
    template := nforeplace(template, '%RELDATE%', rel.StoreDate,
      originaltemplate[i]);
    if (src.variousartists = True) and (src.artist = '') then
    begin
      template := nforeplace(template, '%ARTIST%', 'VA', originaltemplate[i]);
      template := nforeplace(template, '%ARTIST_C%',
        CenterString('Various Artists', grp.NFOSettings.CenteringLength),
        originaltemplate[i]);
    end
    else
    begin
      template := nforeplace(template, '%ARTIST%', GetReleaseArtist(src),
        originaltemplate[i]);
      template := nforeplace(template, '%ARTIST_C%',
        CenterString(GetReleaseArtist(src), grp.NFOSettings.CenteringLength),
        originaltemplate[i]);
    end;

    template := nforeplace(template, '%TITLE%', src.title, originaltemplate[i]);

    template := nforeplace(template, '%TITLE_C%',
      CenterString(src.title, grp.NFOSettings.CenteringLength),
        originaltemplate[i]);

    if src.recordlabel = '' then
      template := nforeplace(template, '%LABEL%', 'N/A', originaltemplate[i])
    else

      template := nforeplace(template, '%LABEL%', src.RecordLabel,
        originaltemplate[i]);
    template := nforeplace(template, '%CATALOG%', GetCatalogNo(src,
      reclabelpool),
      originaltemplate[i]);
    template := nforeplace(template, '%MAINGENRE%',
      returnfirststringfrompath(src.Genre), originaltemplate[i]);
    template := nforeplace(template, '%SUBGENRE%',
      returnsecondstringfrompath(src.Genre), originaltemplate[i]);
    template := nforeplace(template, '%GENRE%',
      returnsecondstringfrompath(src.Genre),
      originaltemplate[i]);
    template := nforeplace(template, '%TYPE%', src.FormatSubtype,
      originaltemplate[i]);

    greetscnt := 4 + random(7);
    greetslist := TStringList.Create;

    tracklistline := findlinewithmarker('%TRACKLIST%', templatestrs);

    if tracklistline <> -1 then
      tracklistpos := pos('%TRACKLIST%', templatestrs[tracklistline]);

    if tracklistpos > 1 then
      tracklstspace := emptyspacestring(1, tracklistpos - 1)
    else
      tracklstspace := '';

    relnotesline := findlinewithmarker('%RELEASENOTES%', templatestrs);
    if relnotesline <> -1 then
    begin
      relnotespos := pos('%RELEASENOTES%', templatestrs[relnotesline]);
      if relnotespos > 1 then
        relnotesspace := emptyspacestring(1, relnotespos - 1)
      else
        relnotesspace := '';
    end;

    // find line with centered release notes

    relnotesline := findlinewithmarker('%RELEASENOTES_C%', templatestrs);
    if relnotesline <> -1 then
    begin
      relnotespos := pos('%RELEASENOTES_C%', templatestrs[relnotesline]);
      if relnotespos > 1 then
        relnotesspace := emptyspacestring(1, relnotespos - 1)
      else
        relnotesspace := '';
    end;

    for s := 0 to greetscnt - 1 do
    begin
      grpind := random(scenegrppool.Count);
      if (scenegrppool.SceneGroup[grpind].Name <> grp.Name) and
        (greetslist.IndexOf(scenegrppool.SceneGroup[grpind].Abbreviation) = -1)
          then
        greetslist.Add(scenegrppool.SceneGroup[grpind].Abbreviation);
    end;

    if pos('%TRACKLIST%', template) <> 0 then
    begin
    end;

    if pos(widestring('mp3'), rel.Format) <> 0 then
      encoder := 'LAME 3.97'
    else if pos(widestring('flac'), rel.Format) <> 0 then
      encoder := 'FLAC 1.1.2b'
    else if pos(widestring('wv'), rel.Format) <> 0 then
      encoder := 'WavPack'
    else
      encoder := 'N/A';

    template := nforeplace(template, '%GREETS%',
      ListTstringsOnlyCommas(greetslist),
      originaltemplate[i]);

    template := nforeplace(template, '%GREETS_C%',
      Centerstring(ListTstringsOnlyCommas(greetslist),
        grp.NFOSettings.CenteringLength),
      originaltemplate[i]);

    template := nforeplace(template, '%SRC%', rel.Source, originaltemplate[i]);
    relnotestemp := src.LabelHypeText;

    // add group notes or proper notes

    if src.labelhypetext = '' then
      relnotestemp := ' ';
    relnotestemp := stringreplace(relnotestemp, '''', '#', [rfReplaceAll]);

    // NOTE

    // For wrapped text we just repeat the template for each line
    // That is generated
    // No need for perseily or trickery! WHAT UP!
    if pos('%RELEASENOTES_C%', template) <> 0 then
    begin
      if groupcomments <> '' then
      begin
        if relnotestemp = '' then
          relnotestemp := groupcomments
        else
          relnotestemp := relnotestemp + #13#10+groupcomments;
      end;

      template := StringReplace(template, originaltemplate[i],
        GenerateWrappedTextCentered(relnotestemp, relnotesspace,
        originaltemplate[i], '%RELEASENOTES_C%', grp.NFOSettings.WordWrapWidth,
        grp.NFOSettings.CenteringLength), [rfReplaceAll]);
    end;

    if pos('%RELEASENOTES%', template) <> 0 then
    begin
      if groupcomments <> '' then
      begin
        if relnotestemp = '' then
          relnotestemp := groupcomments
        else
          relnotestemp := relnotestemp + #13#10+groupcomments;
      end;

      template := StringReplace(template, originaltemplate[i],
        GenerateWrappedText(relnotestemp, relnotesspace, originaltemplate[i],
        '%RELEASENOTES%', grp.NFOSettings.WordWrapWidth), [rfReplaceAll]);
      template := stringreplace(template, '#', '''', [rfReplaceAll]);
    end;
    template := nforeplace(template, '%TRACKS%', format('%0.2d', [trackcnt]),
      originaltemplate[i]);
    template := nforeplace(template, '%TOTALLENGTH%', FormatDuration(totaldur),
      originaltemplate[i]);
    template := nforeplace(template, '%TOTALHMS%', FormatDuration(totaldur),
      originaltemplate[i]);
    template := nforeplace(template, '%RELNAME%', rel.Name,
      originaltemplate[i]);

    template := nforeplace(template, '%RELNAME_CENTERED%',
      CenterString(rel.Name, grp.NFOSettings.CenteringLength),
        originaltemplate[i]);
    template := nforeplace(template, '%QUALITY%', rel.Format,
      originaltemplate[i]);
    template := nforeplace(template, '%STR_YEAR%',
      IntToStr(yearof(StrToDate(rel.StoreDate))), originaltemplate[i]);
    template := nforeplace(template, '%YEAR%',
      IntToStr(yearof(StrToDate(rel.RipDate))),
      originaltemplate[i]);
    labelind := GetRecordLabelIndex(src.RecordLabel, reclabelpool);
    if labelind <> -1 then
    begin
      srcreclabel := reclabelpool.RecordLabel[labelind];
      if srcreclabel.labelurl = '' then
        template := nforeplace(template, '%LABELURL%', 'n/a',
          originaltemplate[i]);

      template := nforeplace(template, '%LABELURL%', srcreclabel.LabelURL,
        originaltemplate[i]);
    end
    else
      template := nforeplace(template, '%LABELURL%', 'n/a',
        originaltemplate[i]);

    template := nforeplace(template, '%ENCODER%', encoder, originaltemplate[i]);
    template := nforeplace(template, '%TOTALTIME%', FormatDuration(totaldur),
      originaltemplate[i]);
    template := nforeplace(template, '%SIZE%', FmtFileSize(rel.Totalsize),
      originaltemplate[i]);
    if pos('%TRACKLIST%', template) <> 0 then
    begin
      template := stringreplace(template, originaltemplate[i],
        GenerateList(tracklist.Text, originaltemplate[i], '%TRACKLIST%'), []);

    end;

    templatestrs[i] := template;
  end;

  Result := templatestrs.Text;
  templatestrs.free;
  greetslist.free;
  originaltemplate.Free;
end;

function CreateCUEFileForDisc(srcrel: IXMLReleaseType; disc: IXMLDiscType;
  discnum: integer; cuesrcfile: string; extension: string;
  songpool: IXMLPreDefSongsType): string;
var
  temp: TStrings;
  u: integer;
  thesongtemp: IXMLSongType;
  cueformat: string;
  songlength, globaloffset: integer;
begin
  cueformat := uppercase(extension);
  if extension = 'wav' then
    cueformat := 'WAVE';

  temp := TStringList.Create;
  temp.add('PERFORMER "' + GetReleaseArtist(srcrel) + '"');
  if srcrel.Tracklist.Count > 1 then
    temp.add('TITLE "' + srcrel.Title + ' CD' + IntToStr(discnum) + '"')
  else

    temp.add('TITLE "' + srcrel.Title + '"');
  temp.add('FILE "' + cuesrcfile + '"');
  globaloffset := 0;
  for u := 0 to disc.Count - 1 do
  begin
    thesongtemp := GetSongFromRelease(srcrel, disc.Track[u], songpool);
    if thesongtemp <> nil then
    begin

      (*

        TRACK 01 AUDIO
          TITLE "Pole Position (LapII Anthem)"
          PERFORMER "Noize Suppressor"
          INDEX 01 00:00:00

      *)
      temp.add('  TRACK ' + IntToStr(u + 1) + ' AUDIO');
      temp.add('    TITLE "' + buildtracktitlenoartist(thesongtemp) + '"');
      temp.add('    PERFORMER "' + BuildTrackArtist(thesongtemp) + '"');
      temp.add('    INDEX 01 ' + FormatDuration(globaloffset) + ':00');
      if disc.track[u].Durationoverride <> '' then
        songlength := StrToInt(disc.track[u].Durationoverride)
      else
        songlength := thesongtemp.Length;

      Inc(globaloffset, songlength);
    end;

  end;

  (*

  PERFORMER "<text>"
  TITLE "<text>"
  FILE "<cuesrcfile>" <FORMAT>

  *)
  Result := temp.Text;
end;

// Check for defects

// also need a version of this that can list all defects in the scene release

// later copypaste this to generate proper reason

function IsReleaseProper(src: IXMLscenereleasetype; releasepool:
  IXMLReleasedbtype;
  labelpool: IXMLPredefRecordLabelstype; var nuke_reason_code: integer):
    boolean;
var
  relsrc: ixmlreleasetype;
  u: integer;
begin
  Result := True;
  relsrc := FindReleaseByUID(labelpool, releasepool, src.ReleaseSrc);
  if relsrc <> nil then
  begin
    if src.Flags.EncodedAsVBR = False then
    begin
      if (src.bitrate = 128) then
      begin
        Result := False;
        nuke_Reason_code := SC_RELEASE_ENCODED_MP3_128;
      end;
    end;
    if src.Flags.EncodedAsVBR = True then
    begin
      if (src.bitrate <> 192) then
      begin
        Result := False;
        nuke_Reason_code := SC_NONSTANDARD_VBR_BITRATE;
      end;

    end;

    if relsrc.releasedate <> src.StoreDate then
    begin
      Result := False;
      nuke_Reason_code := SC_RETAIL_STOREDATE_INCORRECT;
    end;

    if (relsrc.Format = 'Digital') and (src.flags.EncodedAsVBR = True) and (relsrc.FormatSubtype <> 'Radio Show') then
    begin
      Result := False;
      nuke_reason_code := SC_WEB_RELEASE_ENCODED_AS_VBR;
    end;

    if (relsrc.Format = 'Vinyl') and (src.Format = 'MP3 320') then
    begin
      Result := False;
      nuke_reason_code := SC_VINYL_ENCODED_AS_320;
    end;

    if (relsrc.Format = 'Vinyl') and (pos(widestring('FLAC'), src.Format) <> 0) then
    begin
      Result := False;
      nuke_reason_code := SC_VINYL_ENCODED_AS_FLAC;
    end;

  end
  else
  begin
    debug('Release source for "'+src.Name+'" not found? "' + src.ReleaseSrc + '"');
    if src.releasesrc = '' then
      debug('Ah! It is null, NAUGHTY NAUGHTY MUTHAFUCKA!')
    else
      debug('I am not quite sure it is happening.');

  end;

  if (src.Flags.SourceMixed = True) and (src.Flags.Mixed = False) then
  begin
    Result := False;
    nuke_reason_code := SC_MIXED_CD_TRACKS_UNMIXED;
  end;

  for U := 0 to src.FileSystem.Count - 1 do
  begin
    if src.FileSystem.FSFile[u].TrackHasSkips = True then
    begin
      // debug('Track ' + src.FileSystem.FSFile[u].Name + ' has skip at ' +
      //   FormatDuration(src.FileSystem.FSFile[u].TrackSkipOffset));
      nuke_reason_code := SC_TRACKS_HAVE_SKIPS;
      Result := False;
    end;
  end;

end;

function GetProperReasoncode(src: IXMLscenereleasetype;
  releasepool: IXMLReleasedbtype; labelpool: IXMLPredefRecordLabelstype):
    integer;
var
  relsrc: ixmlreleasetype;
  u: integer;
  nuke_reason_code: integer;
begin
  Result := -1;
  relsrc := FindReleaseByUID(labelpool, releasepool, src.ReleaseSrc);
  if relsrc <> nil then
  begin
    if src.Flags.EncodedAsVBR = False then
    begin
      if (src.bitrate = 128) then
      begin
        nuke_Reason_code := SC_RELEASE_ENCODED_MP3_128;
      end;
    end;
    if src.Flags.EncodedAsVBR = True then
    begin
      if (src.bitrate <> 192) then
      begin
        nuke_Reason_code := SC_NONSTANDARD_VBR_BITRATE;
      end;

    end;

    if relsrc.releasedate <> src.StoreDate then
    begin
      nuke_Reason_code := SC_RETAIL_STOREDATE_INCORRECT;
    end;

    if (relsrc.Format = 'Digital') and (src.flags.EncodedAsVBR = True) then
    begin
      nuke_reason_code := SC_WEB_RELEASE_ENCODED_AS_VBR;
    end;

    if (relsrc.Format = 'Vinyl') and (src.Format = 'MP3 320') then
    begin
      nuke_reason_code := SC_VINYL_ENCODED_AS_320;
    end;

    if (relsrc.Format = 'Vinyl') and (pos(widestring('FLAC'), src.Format) <> 0) then
    begin
      nuke_reason_code := SC_VINYL_ENCODED_AS_FLAC;
    end;

  end
  else
  begin
    debug('Release source not found? "' + src.ReleaseSrc + '"');
    if src.releasesrc = '' then
      debug('Ah! It is null, NAUGHTY NAUGHTY MUTHAFUCKA!')
    else
      debug('I am not quite sure it is happening.');

  end;

  if (src.Flags.SourceMixed = True) and (src.Flags.Mixed = False) then
  begin
    nuke_reason_code := SC_MIXED_CD_TRACKS_UNMIXED;
  end;

  for U := 0 to src.FileSystem.Count - 1 do
  begin
    if src.FileSystem.FSFile[u].TrackHasSkips = True then
    begin
      nuke_reason_code := SC_TRACKS_HAVE_SKIPS;
    end;
  end;

  Result := nuke_Reason_code;
end;

// chance of mistake is relatively low
// so most of the time these scene releases are just fine

// Scene group skill is from 0-10
// successvalue = groupskill *  256

function DoRandomMistakeThrow(groupskill: integer): boolean;
var
  throwmax: integer;
  throw: integer;
  successbase, successmax, successvalue: integer;
begin
  throwmax := 256;
  case groupskill of
    0:
      begin
        throwmax := 2000;
        successbase := 1000;
        successmax := random(100);
      end;
    1:
      begin
        throwmax := 1900;
        successbase := 1000;
        successmax := random(110);
      end;
    2:
      begin
        throwmax := 1800;
        successbase := 1000;
        successmax := random(120);
      end;
    3:
      begin
        throwmax := 1600;
        successbase := 1000;
        successmax := random(130);
      end;
    4:
      begin
        throwmax := 1500;
        successbase := 1000;
        successmax := random(140);
      end;
    5:
      begin
        throwmax := 1400;
        successbase := 1000;
        successmax := random(150);
      end;
    6:
      begin
        throwmax := 1300;
        successbase := 1000;
        successmax := random(160);
      end;
    7:
      begin
        throwmax := 1200;
        successbase := 1050;
        successmax := random(250);
      end;
    8:
      begin
        throwmax := 1150;
        successbase := 1110;
        successmax := random(25);
      end;
    9:
      begin
        throwmax := 1150;
        successbase := 1137;
        successmax := random(18);
      end;
    10:
      begin
        throwmax := 1159;
        successbase := 1147;
        successmax := random(24);
      end;
  end;

  throw := random(throwmax);
  successvalue := successbase + random(successmax);
//  debug('DoRandomMistakeThrow: skill=' + IntToStr(groupskill) +
//    ', value=' + IntToStr(throw) + ', successvalue=' + IntToStr(successvalue) +
//    ', successbase=' + IntToStr(successbase) + ', succesmax=' +
//      IntToStr(successmax));
  if throw > successvalue then
    Result := False
  else
    Result := True;
  //  if Result = True then
  //   debug('This throw was success, no mistake made')
  // else
  //  if Result = False then
  //    debug('Improper scene activity occurs! Lamers!');

end;

function CreateSceneRelease(src: IXMLReleaseType; grppool:
  IXMLReleaseGroupDBType;
  scenerelpool: IXMLMusicSceneDBType; reclabelpool: IXMLPredefRecordLabelsType;
  reldate: TDateTime; songpool: IXMLPreDefSongsType; ForceGroup: string = '';
  create_proper: boolean = False; proper_source: string = '';
  releasedb: IXMLReleaseDBType = nil): IXMLSceneReleaseType;
var
  grp: string;
  musicrelgrp: IXMLSceneGroupType;
  newscenerel: IXMLSceneReleaseType;
  newfile: IXMLFSFileType;
  nametemp: string;
  leadingzeros: string;
  trackartist, tracktitle, releaseformat: string;
  lossless, titleformat, discplaylistformat: string;
  disclength: integer;
  s, x: integer;
  extension: string;
  tracknum: string;
  sfvlist: TStrings;
  bitrateindex: integer;
  trackname: string;
  disctracklist: TStrings;
  discfilename: string;
  sfvfilename: string;
  m3ufilename: string;
  nfofilename: string;
  // generate a mistake throw, if within a certain range
  // make a mistake on the release :D LOLZ
  mistakethrow: integer;
  cuetext: string;
  cuefile: IXMLFSFileType;
  thedate: string;
  convertdate: TDateTime;
  cuename: string;
  bigcoverback, bigcoverfront: string;
  m3ulist: TStrings;
  avgbitrate, bitrate: integer;
  playlistfile, thefile: IXMLFSFileType;
  song: IXMLSongType;
  crcdata: string;
  cuecheck, mistakeavoided: boolean;
  flagcompressvbr: boolean;
  tracknametemplate: string;
  str_proper, artist, title, trkformat, catalog, additionals, groupid: string;
  year: integer;
  tempdate: TDateTime;

begin

  if ForceGroup <> '' then
  begin
    debug('Forced group ' + ForceGroup);
    grp := ForceGroup;
  end
  else
    grp := SelectRandomGroupForRelease(src, grppool);

  if grp <> '' then
  begin
    catalog := GetCatalogNo(src, reclabelpool);
    catalog := StringReplace(catalog, ' ', '', [rfReplaceALl]);
    if ForceGroup = '' then
    begin
      if ReleaseExistsByChosenGroup(grp, src.ReleaseUID, scenerelpool) then
      begin
        debug('Release exists by chosen group!');
        if GetNumGroupsForRelease(src, grppool) > 1 then
        begin
          while ReleaseExistsByChosenGroup(grp, catalog, scenerelpool) = True do
          begin
            grp := SelectRandomGroupForRelease(src, grppool);
          end;
        end
        else
        begin
        end;

      end;
    end;
    newscenerel := scenerelpool.Add;
    musicrelgrp := GetGroupByName(grp, grppool);
    // init flags so they don't cause trouble

    disctracklist := TStringList.Create;
    newscenerel.Flags.Promo := False;
    newscenerel.Flags.Retail := False;
    newscenerel.Flags.Bootleg := False;
    newscenerel.Flags.Live := False;
    newscenerel.Flags.Mixed := False;
    newscenerel.Flags.SourceMixed := False;
    newscenerel.Flags.EncodedAsVBR := False;
    newscenerel.IsProperRelease := False;

    releaseformat := musicrelgrp.OutputFormats.OutFMT[random(
      musicrelgrp.OutputFormats.Count)];

    // Scene rules : force VBR for vinyl sources
    // also calculate possibility of a mistake here
    if src.format = 'Vinyl' then
    begin
      releaseformat := 'MP3 VBR';
      if create_proper = False then
      begin
        // debug('Making LOSSLESS Check');
        if IsLosslessGroup(musicrelgrp) then
        begin
          //debug('Is lossless group');
          mistakeavoided := DoRandomMistakeThrow(musicrelgrp.GroupSkill);
          if mistakeavoided = False then
          begin
            debug('Encoding lossless vinyl, violates scene rules');
            releaseformat := GetLosslessformat(musicrelgrp);
            debug('Format: ' + releaseformat);
          end;
        end
        else
        begin
          mistakeavoided := DoRandomMistakeThrow(musicrelgrp.GroupSkill);
          if mistakeavoided = False then
          begin
            releaseformat := 'MP3 320';
            debug('Forced to 320kbps vinyl, propering storm occurs!');
          end;
        end;
      end;

    end;
    lossless := '-';
    if pos('MP3', releaseformat) <> 0 then
      extension := 'mp3'
    else if pos('FLAC', releaseformat) <> 0 then
    begin
      lossless := '-LOSSLESS-';
      extension := 'flac';
    end
    else if (releaseformat = 'WAV') then
    begin
      lossless := '-LOSSLESS-';
      extension := 'wav';
    end
    else if pos('APE', releaseformat) <> 0 then
    begin
      lossless := '-LOSSLESS-';
      extension := 'ape';
    end
    else if (releaseformat = 'WAVPACK') then
    begin
      lossless := '-LOSSLESS-';
      extension := 'wv';
    end;

    if src.artist <> '' then
    begin
      if musicrelgrp.IncludeCatalogNo = True then

      begin
        if create_proper = True then
        begin
          if src.FormatSubtype = 'Radio Show' then
          begin
          titleformat :=
            '%ARTIST%-%TITLE%-%ADDITIONALS%-PROPER%LOSSLESS%%GROUPID%';
          discplaylistformat :=
            '%LEADINGZEROS%-%ARTIST%-%TITLE%-%ADDITIONALS%%DISCNUM%-proper%LOSSLESS%%GROUPID%';

          end else
          begin
          titleformat :=
            '%ARTIST%-%TITLE%-%ADDITIONALS%%FORMAT%-%YEAR%-(%CATALOG%)-PROPER%LOSSLESS%%GROUPID%';
          discplaylistformat :=
            '%LEADINGZEROS%-%ARTIST%-%TITLE%-%ADDITIONALS%%DISCNUM%-%YEAR%-(%CATALOG%)-proper%LOSSLESS%%GROUPID%';
          end;
        end
        else
        begin
            if src.FormatSubtype = 'Radio Show' then
          begin
        titleformat :=
            '%ARTIST%-%TITLE%-%ADDITIONALS%%LOSSLESS%%GROUPID%';
          discplaylistformat :=
            '%LEADINGZEROS%-%ARTIST%-%TITLE%-%ADDITIONALS%%DISCNUM%-%LOSSLESS%%GROUPID%';
        end else
        begin

        titleformat :=
            '%ARTIST%-%TITLE%-%ADDITIONALS%%FORMAT%-%YEAR%-(%CATALOG%)%LOSSLESS%%GROUPID%';
          discplaylistformat :=
            '%LEADINGZEROS%-%ARTIST%-%TITLE%-%ADDITIONALS%%DISCNUM%-%YEAR%-(%CATALOG%)%LOSSLESS%%GROUPID%';
        end;

        end;
      end
      else
      begin

        if create_proper = True then
        begin

        if src.FormatSubtype = 'Radio Show' then
          begin
          titleformat :=
            '%ARTIST%-%TITLE%-%ADDITIONALS%-PROPER%LOSSLESS%%GROUPID%';
          discplaylistformat :=
            '%LEADINGZEROS%-%ARTIST%-%TITLE%-%ADDITIONALS%%DISCNUM%-proper%LOSSLESS%%GROUPID%';

          end else
          begin

          titleformat :=
            '%ARTIST%-%TITLE%-%ADDITIONALS%%FORMAT%-PROPER-%YEAR%%LOSSLESS%%GROUPID%';
          discplaylistformat :=
            '%LEADINGZEROS%-%ARTIST%-%TITLE%-%ADDITIONALS%%DISCNUM%-proper-%YEAR%%LOSSLESS%%GROUPID%';
           end;
        end

        else
        begin

                  if src.FormatSubtype = 'Radio Show' then
          begin

          titleformat :=
            '%ARTIST%-%TITLE%-%ADDITIONALS%%LOSSLESS%%GROUPID%';
          discplaylistformat :=
            '%LEADINGZEROS%-%ARTIST%-%TITLE%-%ADDITIONALS%%DISCNUM%-%LOSSLESS%%GROUPID%';
          end
          else
          begin
          titleformat :=
            '%ARTIST%-%TITLE%-%ADDITIONALS%%FORMAT%-%YEAR%%LOSSLESS%%GROUPID%';
          discplaylistformat :=
            '%LEADINGZEROS%-%ARTIST%-%TITLE%-%ADDITIONALS%%DISCNUM%-%YEAR%%LOSSLESS%%GROUPID%';

          end;
        end;

      end;
    end
    else
    begin

      if musicrelgrp.IncludeCatalogNo = True then
      begin

        if create_proper = True then
        begin
          titleformat :=
            'VA-%TITLE%-%ADDITIONALS%%FORMAT%-(%CATALOG%)-PROPER-%YEAR%%LOSSLESS%%GROUPID%';
          discplaylistformat :=
            '%LEADINGZEROS%-VA-%TITLE%-%ADDITIONALS%%DISCNUM%-proper-%YEAR%-(%CATALOG%)%LOSSLESS%%GROUPID%';
        end
        else
        begin
          titleformat :=
            'VA-%TITLE%-%ADDITIONALS%%FORMAT%-(%CATALOG%)-%YEAR%%LOSSLESS%%GROUPID%';
          discplaylistformat :=
            '%LEADINGZEROS%-VA-%TITLE%-%ADDITIONALS%%DISCNUM%-%YEAR%-(%CATALOG%)%LOSSLESS%%GROUPID%';
        end;
      end
      else
      begin
        if create_proper = True then
        begin
          titleformat :=
            'VA-%TITLE%-%ADDITIONALS%%FORMAT%-PROPER-%YEAR%%LOSSLESS%%GROUPID%';
          discplaylistformat :=
            '%LEADINGZEROS%-VA-%TITLE%-%ADDITIONALS%%DISCNUM%-proper-%YEAR%%LOSSLESS%%GROUPID%';
        end
        else
        begin
          titleformat :=
            'VA-%TITLE%-%ADDITIONALS%%FORMAT%-%YEAR%%LOSSLESS%%GROUPID%';
          discplaylistformat :=
            '%LEADINGZEROS%-VA-%TITLE%-%ADDITIONALS%%DISCNUM%-%YEAR%%LOSSLESS%%GROUPID%';
        end;
      end;

    end;
    artist := GetReleaseArtist(src);
    title := src.Title;
    artist := ReplaceCommonChars(artist);
    title := replacecommonchars(title);
    sfvlist := TStringList.Create;
    m3ulist := TStringList.Create;
    newscenerel.ReleaseSrc := src.ReleaseUID;
    newscenerel.StoreDate := src.ReleaseDate;
    tempdate := strtodate(src.ReleaseDate);
    // proper_source is the scene release that was propered, by name
    if create_proper = True then
    begin
      newscenerel.ProperReleaseSource := proper_source;
      newscenerel.IsProperRelease := True;
    end;

    newscenerel.ripdate := DateToStr(reldate);
    if create_proper = True then
      str_proper := 'PROPER'
    else
      str_proper := '';
    year := YearOf(tempdate);
    additionals := '';

    if src.FormatSubtype = 'Radio Show' then
    begin
    convertdate := StrToDate(src.ReleaseDate);
    thedate := FormatDateTime('dd-mm-yyyy',convertdate);
      additionals:='('+src.VenueData+')';
      additionals := additionals+'-'+thedate;
    end;
    if (src.ReleaseStatus = 'Unreleased') and (reldate <> tempdate) then
    begin
      newscenerel.Flags.Promo := True;
      additionals := 'Promo-';
    end
    else if (src.ReleaseStatus = 'Unreleased') and (reldate = tempdate) then
    begin
      newscenerel.Flags.Retail := True;
    end
    else if src.ReleaseStatus = 'Released' then
      newscenerel.Flags.Retail := True;

    groupid := musicrelgrp.Abbreviation;
    leadingzeros := '00';

    if src.format = 'CD' then
    begin
      if src.tracklist.Count > 1 then
      begin
        leadingzeros := '000';
        trkformat := IntToStr(src.tracklist.Count) + 'CD';
      end
      else
        trkformat := 'CD';
      if src.FormatSubtype = 'Single' then
        trkformat := 'CDS'
      else if src.FormatSubtype = 'Maxi' then
        trkformat := 'CDM';
      newscenerel.Source := 'CDDA';
      if (src.CDrFlag = True) and
      (src.formatsubtype<>'Radio Show') then
        trkformat := 'CDR';

    end
    else if src.format = 'Digital' then
    begin
      trkformat := 'WEB';
      newscenerel.Source := 'Web';
           if (src.CDrFlag = True) and
      (src.formatsubtype<>'Radio Show') then
   trkformat := 'CDR';

    end
    else if src.Format = 'Vinyl' then
    begin
      trkformat := 'Vinyl';
      newscenerel.Source := 'Vinyl';
      if src.CDrFlag = True then
        trkformat := 'CDR';

    end;

    newscenerel.Name := titleformat;
    newscenerel.Name := StringReplace(newscenerel.Name, '%ARTIST%',
      artist, [rfReplaceAll]);
    newscenerel.Name := StringReplace(newscenerel.Name, '%LOSSLESS%',
      lossless, [rfReplaceAll]);
    newscenerel.Name := StringReplace(newscenerel.Name, '%TITLE%',
      title, [rfReplaceAll]);
    newscenerel.Name := StringReplace(newscenerel.Name, '%CATALOG%',
      catalog, [rfReplaceAll]);
    newscenerel.Name := StringReplace(newscenerel.Name, '%FORMAT%',
      trkformat, [rfReplaceAll]);
    newscenerel.Name := StringReplace(newscenerel.Name, '%GROUPID%',
      groupid, [rfReplaceAll]);
    newscenerel.Name := StringReplace(newscenerel.Name, '%YEAR%',
      IntToStr(year), [rfReplaceAll]);
    flagcompressvbr := False;
    newscenerel.Name := StringReplace(newscenerel.Name, '%ADDITIONALS%',
      additionals, [rfReplaceAll]);
    newscenerel.Name := StringReplace(newscenerel.Name, '%PROPER%',
      str_proper, [rfReplaceAll]);
    newscenerel.ReleaseGroup := musicrelgrp.Name;
    // newscenerel.Source := src.format;

    // -- encoding mistake possible here

    // Make a very random mistake of encoding a WEB release
    // in VBR

    // Even if the release group does not do 320kbps releases
    // they will usually release WEB stuff as 320
    if (src.Format = 'Digital') and (extension = 'mp3') then
    begin
      if create_proper = False then
      begin
        //debug('Checking if a mistake is made to encode WEB as VBR');
        mistakeavoided := DoRandomMistakeThrow(musicrelgrp.GroupSkill);
        if mistakeavoided = True then
        begin
          if src.FormatSubtype<>'Radio Show' then

          releaseformat := 'MP3 320' else releaseformat := 'MP3 VBR';
        end else
          releaseformat := 'MP3 VBR';
      end
      else if create_proper = True then
      begin
        debug('Propering WEB, force 320');
        releaseformat := 'MP3 320';
      end;

      //debug('[DIGITAL] Release format: ' + releaseformat);
    end;

    if releaseformat = 'MP3 VBR' then
      bitrate := 192
    else if releaseformat = 'MP3 192' then
      bitrate := 192
    else if releaseformat = 'MP3 320' then
      bitrate := 320
    else if releaseformat = 'FLAC HIGH' then
      bitrate := 1107
    else if releaseformat = 'FLAC LOW' then
      bitrate := 890
    else if releaseformat = 'WAVPACK' then
      bitrate := 935
    else if releaseformat = 'WAV' then
      bitrate := 1411
    else if releaseformat = 'APE' then
      bitrate := 770;

    if releaseformat = 'MP3 VBR' then
      flagcompressvbr := True;

    if (pos('MP3', releaseformat) <> 0) and (flagcompressvbr = false) then
    begin
      //debug('Throwing for mistake of incorrect bitrate!');
      if (create_proper = False) and (musicrelgrp.GroupSkill < 5) then
      begin
        mistakeavoided := DoRandomMistakeThrow(musicrelgrp.GroupSkill);
        if mistakeavoided = False then
        begin
          debug('Group is lame! 128kbps shitty crap');
          bitrate := 128;
        end;
      end;

    end;

    if flagcompressvbr = True then

    begin

      if (create_proper = False) and (musicrelgrp.GroupSkill < 5) then
      begin
        // not so common mistake
        mistakeavoided := DoRandomMistakeThrow(9);
        if mistakeavoided = False then
        begin
          // debug('Adding some shit to the bitrate to truly fuck it up');
          bitrate := 32 + random(96);
          //  debug('Wheee! ' + IntToStr(bitrate) + ' is the new one');
        end;
        //  debug('Nope, we are pro sceners, we do it by the book!');
      end;

    end;

    newscenerel.Bitrate := bitrate;

    newscenerel.flags.EncodedAsVBR := flagcompressvbr;
    if flagcompressvbr = True then
      newscenerel.Format := 'VBRkbps / 44.1khz / ' + extension
    else

      newscenerel.Format := IntToStr(bitrate) + 'kbps / 44.1khz ' + extension;

    if src.CoverImageFront <> '' then
    begin
      bigcoverfront := changefileext(src.CoverImageFront, '') +
        '_Large' + extractfileext(src.coverimagefront);
      Debug('Big Cover front: '+bigcoverfront);
      newfile := filesystem_add(leadingzeros + '-' + lowercase(newscenerel.Name)
        +
        '-front.jpg', newscenerel);
      newfile.Contenttype := 'binary';
      if (vfs_file_exists(globalgfx, 'GFX\CoverImages\' + bigcoverfront)) or
        (vfs_mod_file_exists('GFX\CoverImages\' + bigcoverfront))
        or (FileExists(gamepath+'\Data\Mods\'+modpath+'\GFX\CoverImages\'+bigcoverfront)) then
      begin
        debug('Including larger version of ' + src.coverimagefront);

        newfile.ImageSrc := 'GFX\CoverImages\' + bigcoverfront;
      end
      else
      begin
      newfile.ImageSrc := 'GFX\CoverImages\' + src.CoverImageFront;
      Debug('Including regular sized version of cover.');
      end;

      newfile.Size := QuickFileSizeQuery(newfile.imagesrc);

      crcdata := newfile.Name + ' ' + CreateCRC;
      sfvlist.Add(crcdata);

    end;

    if src.CoverImageBack <> '' then
    begin
      bigcoverback := changefileext(src.CoverImageBack, '') +
        '_Large' + extractfileext(src.CoverImageBack);
      newfile := filesystem_add(leadingzeros + '-' + lowercase(newscenerel.Name)
        +
        '-back.jpg', newscenerel);
      newfile.Contenttype := 'binary';
      if (vfs_file_exists(globalgfx, 'GFX\CoverImages\' + bigcoverback)) or
        (vfs_mod_file_exists('GFX\CoverImages\' + bigcoverback)) then
      begin
        debug('Including larger version of ' + src.CoverImageBack);
        newfile.ImageSrc := 'GFX\CoverImages\' + bigcoverback;
      end
      else
        newfile.ImageSrc := 'GFX\CoverImages\' + src.CoverImageBack;
      newfile.Size := QuickFileSizeQuery(newfile.imagesrc);
      crcdata := newfile.Name + ' ' + CreateCRC;
      sfvlist.Add(crcdata);

    end;

    m3ufilename := leadingzeros + '-' + lowercase(newscenerel.Name) + '.m3u';
    newfile := FileSystem_Add(m3ufilename, newscenerel);
    newfile.Contenttype := 'ascii';
    crcdata := newfile.Name + ' ' + CreateCRC;
    sfvfilename := leadingzeros + '-' + lowercase(newscenerel.Name) + '.sfv';
    newfile := FileSystem_Add(sfvfilename, newscenerel);
    newfile.Contenttype := 'ascii';
    crcdata := newfile.Name + ' ' + CreateCRC;
    nfofilename := leadingzeros + '-' + lowercase(newscenerel.Name) + '.nfo';
    newfile := FileSystem_Add(nfofilename, newscenerel);
    newfile.Contenttype := 'ascii';
    crcdata := newfile.Name + ' ' + CreateCRC;
    newscenerel.Totalsize := 0;

    // possibility for mistkae, add ::: mistakechecksucceeded

    if (create_proper = False) then
    begin
      //debug('Determining if group manages to use proper .cue and .mp3 for a mixed CD (#'
      //   + IntToStr(s + 1) + ')');
      cuecheck := DoRandomMistakeThrow(musicrelgrp.GroupSkill);
    end
    else
      cuecheck := True;

    for s := 0 to src.Tracklist.Count - 1 do
    begin
      // each disc needs a playlist
      if src.tracklist.Count > 1 then
      begin

        nametemp := discplaylistformat;
        nametemp := StringReplace(nametemp, '%ARTIST%', artist, [rfReplaceAll]);
        nametemp := StringReplace(nametemp, '%LOSSLESS%', lossless,
          [rfReplaceAll]);
        nametemp := StringReplace(nametemp, '%PROPER%', str_proper,
          [rfReplaceAll]);
        nametemp := StringReplace(nametemp, '%TITLE%', title, [rfReplaceAll]);
        nametemp := StringReplace(nametemp, '%CATALOG%', catalog,
          [rfReplaceAll]);
        nametemp := StringReplace(nametemp, '%FORMAT%', trkformat,
          [rfReplaceAll]);
        nametemp := StringReplace(nametemp, '%GROUPID%', groupid,
          [rfReplaceAll]);
        nametemp := StringReplace(nametemp, '%YEAR%', IntToStr(year),
          [rfReplaceAll]);
        nametemp := StringReplace(nametemp, '%LEADINGZEROS%',
          format('%d00', [s + 1]), [rfReplaceAll]);
        nametemp := StringReplace(nametemp, '%ADDITIONALS%', additionals,
          [rfReplaceAll]);
        nametemp := StringReplace(nametemp, '%DISCNUM%', 'CD' +
          IntToStr(s + 1), [rfReplaceAll]);
        nametemp := lowercase(nametemp);
        discfilename := nametemp + '.m3u';
        disctracklist.Clear;
        newfile := FileSystem_Add(nametemp + '.m3u', newscenerel);
        newfile.contenttype := 'ascii';
        newfile.size := 0;
        debug('m3u == ' + newfile.Name);

      end;

      if (src.Tracklist.Disc[s].CDIsMixed = True) then
        newscenerel.Flags.SourceMixed := True;

      if (src.Tracklist.Disc[s].CDIsMixed = True) and (cuecheck = True) then
      begin
        if src.Tracklist.Count > 1 then
          tracknum := format('%d%0.2d', [s + 1, 1])
        else
          tracknum := format('%0.2d', [1]);

        debug('This CD is mixed! Different behavior occurs!');
        newscenerel.Flags.Mixed := True;
        if (src.variousartists = True) and (src.artist = '') then
          trackartist := 'VA'
        else
          trackartist := GetReleaseArtist(src);
        tracktitle := src.Title;
        trackartist := lowercase(trackartist);
        tracktitle := lowercase(tracktitle);
        trackartist := ReplaceTrackChars(trackartist);
        tracktitle := ReplaceTrackChars(tracktitle);
        if src.Tracklist.Count > 1 then
          tracknametemplate := '%TRACKNUM%-%ARTIST%-%TITLE%-cd%CD%-%GRPID%.%EXT%'
        else

          tracknametemplate := '%TRACKNUM%-%ARTIST%-%TITLE%-%GRPID%.%EXT%';
        cuename := tracknametemplate;
        cuename := stringreplace(cuename, '%TRACKNUM%', tracknum, []);
        cuename := stringreplace(cuename, '%ARTIST%', trackartist, []);
        cuename := stringreplace(cuename, '%GRPID%',
          lowercase(musicrelgrp.Abbreviation), []);

        cuename := stringreplace(cuename, '%TITLE%', tracktitle, []);
        cuename := stringreplace(cuename, '%EXT%', 'cue', []);

        if src.tracklist.Disc[s].Disc_Title<>'' then
        cuename := stringreplace(cuename, '%CD%', IntToStr(s + 1)+'_'+replacetrackchars(LowerCase(src.tracklist.Disc[s].Disc_Title)), []) else
cuename := stringreplace(cuename, '%CD%', IntToStr(s + 1), []);

        cuefile := newscenerel.FileSystem.Add;
        cuefile.Name := cuename;
        cuefile.Contenttype := 'ascii';
        cuefile.trackhasskips := False;
        cuefile.TrackSkipOffset := -1;

        trackname := tracknametemplate;
        trackname := stringreplace(trackname, '%TRACKNUM%', tracknum, []);
        trackname := stringreplace(trackname, '%ARTIST%', trackartist, []);
        trackname := stringreplace(trackname, '%GRPID%',
          lowercase(musicrelgrp.Abbreviation), []);
        trackname := stringreplace(trackname, '%TITLE%', tracktitle, []);
        trackname := stringreplace(trackname, '%EXT%', extension, []);
        if src.tracklist.Disc[s].Disc_Title<>'' then
        trackname := stringreplace(trackname, '%CD%', IntToStr(s + 1)+'_'+replacetrackchars(LowerCase(src.tracklist.Disc[s].Disc_Title)), []) else
trackname := stringreplace(trackname, '%CD%', IntToStr(s + 1), []);
       disclength := 0;
        cuefile.Contents := CreateCUEFileForDisc(src, src.tracklist.disc[s],
          s, trackname, extension, songpool);
        cuefile.Size := length(cuefile.contents);

        for x := 0 to src.Tracklist.Disc[s].Count - 1 do
        begin
          song := GetSongFromRelease(src, src.tracklist.disc[s].track[x],
            songpool);

          if song <> nil then
          begin
            if (src.tracklist.Disc[s].track[x].Durationoverride <> '') then
              Inc(disclength,
                StrToInt(src.tracklist.Disc[s].track[x].Durationoverride))
            else

              Inc(disclength, song.Length);

          end;

        end;

        newfile := filesystem_add(trackname, newscenerel);
        newfile.Contenttype := 'binary';
        if flagcompressvbr = True then
          newfile.Size := CompressVBR(disclength, bitrate, extension, avgbitrate)
        else
          newfile.Size := compresscbr(disclength, bitrate, extension,
            avgbitrate);
        newscenerel.Totalsize := newscenerel.Totalsize + newfile.size;
        if pos(widestring('mp3'), newscenerel.Format) <> 0 then
          newfile.ID3Tag.encoder := 'Lame'
        else if pos(widestring('flac'), newscenerel.Format) <> 0 then
          newfile.ID3Tag.encoder := 'FLAC 1.1.2b'
        else if pos(widestring('wv'), newscenerel.Format) <> 0 then
          newfile.ID3Tag.encoder := 'WavPack'
        else
          newfile.ID3Tag.encoder := '';

        if flagcompressvbr = True then

          newfile.ID3Tag.Bitrate := avgbitrate
        else
          newfile.ID3Tag.Bitrate := bitrate;
        newfile.ID3Tag.Length := disclength;
        newfile.ID3Tag.BPM := IntToStr(song.BPM);
        newfile.ID3Tag.Album := src.Title;
        newfile.ID3Tag.Artist := GetReleaseArtist(src);
        newfile.id3tag.Tracknum := 1;
        newfile.id3tag.Discnum := s + 1;

        newfile.ID3Tag.Year := yearof(strtodatetime(src.ReleaseDate));
        if src.Tracklist.Count > 1 then
          newfile.ID3Tag.Title := src.title + ' CD' + IntToStr(s + 1)
        else

          newfile.ID3Tag.Title := src.title;
        disctracklist.Add(trackname);
        debug('DISCTRACKLIST HOMO ' + disctracklist.Text);
        m3ulist.Add(trackname);
        crcdata := trackname + ' ' + CreateCRC;
        sfvlist.Add(crcdata);

      end
      else
      begin
        for x := 0 to src.Tracklist.Disc[s].Count - 1 do
        begin
          if src.Tracklist.Count > 1 then
            tracknum := format('%d%0.2d', [s + 1, x + 1])
          else
            tracknum := format('%0.2d', [x + 1]);
          if src.VariousArtists = False then
          begin
            trackartist := GetReleaseArtist(src);
            tracktitle := src.Tracklist.Disc[s].Track[x].Text;
          end
          else
          begin
            trackartist :=
              SongExtractArtist(src.Tracklist.Disc[s].Track[x].Text);
            tracktitle := SongExtractTitle(src.Tracklist.Disc[s].Track[x].Text);
            if SongExtractVersion(src.Tracklist.Disc[s].Track[x].Text) <> ''
              then
              tracktitle := tracktitle + ' (' + SongExtractVersion(
                src.Tracklist.Disc[s].Track[x].Text) + ')';
          end;

          trackartist := ReplaceTrackChars(trackartist);
          tracktitle := ReplaceTrackChars(tracktitle);
          trackartist := lowercase(trackartist);
          tracktitle := lowercase(tracktitle);

          tracknametemplate := '%TRACKNUM%-%ARTIST%-%TITLE%-%GRPID%.%EXT%';
          trackname := tracknametemplate;
          trackname := stringreplace(trackname, '%TRACKNUM%', tracknum, []);
          trackname := stringreplace(trackname, '%ARTIST%', trackartist, []);
          trackname := stringreplace(trackname, '%GRPID%',
            lowercase(musicrelgrp.Abbreviation), []);
          trackname := stringreplace(trackname, '%TITLE%', tracktitle, []);
          trackname := stringreplace(trackname, '%EXT%', extension, []);
          disctracklist.Add(trackname);
          song := GetSongFromRelease(src, src.tracklist.disc[s].track[x],
            songpool);
          if song <> nil then
          begin
            newfile := filesystem_add(trackname, newscenerel);

            if (src.tracklist.Disc[s].track[x].Durationoverride <> '') then
            begin

              if flagcompressvbr = True then
                newfile.Size :=
                  CompressVBR(StrToInt(src.tracklist.Disc[s].track[x].Durationoverride),
                  bitrate, extension, avgbitrate)
              else
                newfile.Size :=
                  compresscbr(StrToInt(src.tracklist.Disc[s].track[x].Durationoverride),
                  bitrate, extension, avgbitrate);

            end
            else
            begin
              if flagcompressvbr = True then
                newfile.Size := CompressVBR(song.Length, bitrate, extension,
                  avgbitrate)
              else
                newfile.Size := compresscbr(song.length, bitrate, extension,
                  avgbitrate);
            end;

            crcdata := newfile.Name + ' ' + CreateCRC;
            m3ulist.Add(newfile.Name);
            sfvlist.Add(crcdata);
            //   debug(crcdata);
            newfile.Contenttype := 'binary';
            newscenerel.Totalsize := newscenerel.Totalsize + newfile.size;
            if src.VariousArtists = True then
            begin
              newfile.ID3Tag.Artist :=
                SongExtractArtist(src.Tracklist.Disc[s].Track[x].Text);
              if SongExtractVersion(src.Tracklist.Disc[s].Track[x].Text) <> ''
                then

                newfile.ID3Tag.Title :=
                  songextracttitle(src.Tracklist.Disc[s].Track[x].Text) +
                  ' (' + SongExtractVersion(src.Tracklist.Disc[s].Track[x].Text)
                    + ')'
              else
                newfile.ID3Tag.Title :=
                  songextracttitle(src.Tracklist.Disc[s].Track[x].Text);

            end
            else
            begin
              newfile.ID3Tag.Artist := getreleaseartist(src);
              newfile.ID3Tag.Title := src.Tracklist.Disc[s].Track[x].Text;
            end;

            if src.tracklist.Disc[s].track[x].Durationoverride <> '' then
              newfile.ID3Tag.Length :=
                StrToInt(src.tracklist.Disc[s].track[x].Durationoverride)
            else

              newfile.ID3Tag.Length := song.Length;
            newfile.ID3Tag.Year := song.ComposeYear;
            newfile.ID3Tag.BPM := IntToStr(song.BPM);
            newfile.ID3Tag.Album := src.Title;

            newfile.ID3Tag.Comment := musicrelgrp.GroupComment;
            newfile.ID3Tag.Comment :=
              stringreplace(newfile.ID3Tag.Comment, '%YEAR%', IntToStr(
              yearof(reldate)), []);
            newfile.ID3Tag.encoder := '';

            if pos(widestring('mp3'), newscenerel.Format) <> 0 then
              newfile.ID3Tag.encoder := 'Lame'
            else if pos(widestring('flac'), newscenerel.Format) <> 0 then
              newfile.ID3Tag.encoder := 'FLAC 1.1.2b'
            else if pos(widestring('wv'), newscenerel.Format) <> 0 then
              newfile.ID3Tag.encoder := 'WavPack'
            else
              newfile.ID3Tag.encoder := '';

            if flagcompressvbr = True then

              newfile.ID3Tag.Bitrate := avgbitrate
            else
              newfile.ID3Tag.Bitrate := bitrate;

            newfile.ID3Tag.Tracknum := x;
            newfile.ID3Tag.Discnum := s;
            newfile.ID3Tag.Publisher := src.RecordLabel;
            newfile.ID3Tag.Genre := returnsecondstringfrompath(src.Genre);
            if ((src.Format = 'Vinyl') or (src.Format = 'CD')) and
              (create_proper = False) then
            begin

              // Chance of skips, fixed skill throw
              if src.format = 'Vinyl' then
                mistakeavoided := DoRandomMistakeThrow(9)
              else if src.format = 'CD' then
                mistakeavoided := DoRandomMistakeThrow(10);

              if mistakeavoided = False then
              begin
                // Track skip
                newfile.TrackHasSkips := True;
                newfile.TrackSkipOffset := random(newfile.ID3Tag.Length);
                debug(src.format + ' track ' + newfile.Name +
                  ' has a skip at offset ' +
                    FormatDuration(newfile.TrackSkipOffset));
              end;

            end;

          end;
        end;

      end;
      debug('CD' + IntToStr(s) + ',  building tracklist ' + discfilename);
      playlistfile := GetFSFile(newscenerel, discfilename);
      if playlistfile <> nil then
      begin
        debug('Added playlist: ');
        debug(disctracklist.Text);
        playlistfile.Contents := disctracklist.Text;
        playlistfile.Size := length(disctracklist.Text);
      end;
    end;
    thefile := GetFSFile(newscenerel, sfvfilename);
    if thefile <> nil then
    begin
      thefile.Contents := sfvlist.Text;
      thefile.Size := length(thefile.contents);
    end;
    thefile := GetFSFile(newscenerel, m3ufilename);
    if thefile <> nil then
    begin
      thefile.Contents := m3ulist.Text;
      thefile.Size := length(thefile.contents);
    end;
    thefile := getfsfile(newscenerel, nfofilename);
    if thefile <> nil then
    begin
      thefile.contents := CreateNFO(grppool, musicrelgrp, newscenerel,
        src, reclabelpool, songpool, scenerelpool, releasedb);
      thefile.Size := length(thefile.contents);
    end;
    Result := newscenerel;
    debug('Scene release result: ' + newscenerel.Name);

    form24.logmessage('New Scene Release: ' + newscenerel.Name);
  m3ulist.Free;
  sfvlist.Free;
  disctracklist.free;
  end
  else

  begin
    debug('No suitable group found for this release, aborting...');
  end;

end;

end.

