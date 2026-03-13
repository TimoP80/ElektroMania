unit Engine_SQLiteFunctions;

interface

uses Winapi.Windows, System.Classes, GameEngineConfig, predefinedReleases,
  predefined_songs, GameStructures, System.SysUtils, Engine_SQLiteWrapper, Game.GlobalData, SimpleSQLite3;



(*
 0  Title
 1  Artist
 2  ReleaseDate
 3  UseAlias
 4  ReleaseAlias
 5  ReleaseUID
 6  ParentUID
 7  DigitalUID
 8  RecordLabel
 9  Genre
 10 ReleaseNumber
 11 IsVA
 12 CDrFlag
 13 Format
 14 FormatSubType
 15 CopiesMade
 16 CopiesAvailable
 17 NumberOfPressings
 18 PressingsDone
 19 ManufactureAmountOverride
 20 ReleaseStatus
 21 LabelHypeText
 22 JointAlias
 23 UseOnlyJointAlias
 24 JointAliasName
 25 CoverFront
 26 CoverBack *)

const
  RelUIDColumn = 5;

procedure GenerateReleasesDatabase;
procedure InitReleasesDatabase;
procedure DeInitReleasesDatabase;
procedure PopulateGameReleases;
procedure AddReleaseToDB(rel: IXMLReleaseType);
procedure AddSingleRelease(const rel: IXMLReleaseType);
procedure UpdateReleaseStatus(rel: IXMLReleaseType);
procedure AddSingleReleaseAsTransaction(const rel: IXMLReleaseType);
procedure AddSong(song: IXMLSongType);
procedure AddLabelNews(recordlabel: string; newsdate: TDateTime; newscaption: string; newsstory: string);

// Global variables removed - now using SQLiteWrapper

  implementation




function sqlite3_bind_str(pStmt: sqlite3_stmt_ptr; idx: Integer; const value: AnsiString): Integer;
begin
  Result := sqlite3_bind_text(pStmt, idx, PAnsiChar(value), -1, nil);
end;

function sqlite3_prepare_v2_wrapper(db: sqlite3_ptr; zSql: PAnsiChar; nByte: Integer; var ppStmt: sqlite3_stmt_ptr): Integer;
var
  tail: PAnsiChar;
begin
  tail := nil;
  Result := sqlite3_prepare_v2(db, zSql, nByte, ppStmt, tail);
end;

function BoolToInt(b: boolean): integer;
begin
  Result := 0;
  if b = False then
    Result := 0
  else
  if b = True then
    Result := 1;
end;

procedure UpdateReleaseStatus(rel: IXMLReleaseType);
var
  sqlQuery: string;
begin
  sqlQuery := 'UPDATE releases SET ReleaseStatus = ''Released'' WHERE ReleaseUID = ''' + rel.ReleaseUID + '''';
  SQLiteWrapper.ExecuteSQL(sqlQuery);
end;

function SongExistsInDB(uid: string): boolean;

var
  sqlQuery: string;
  e: integer;
  query: sqlite3_stmt_ptr;
begin
  Result := False;
  sqlQuery := 'SELECT * FROM songs WHERE SongUID = ' + SQLiteWrapper.QuotedStr(uid);
  SQLiteWrapper.PrepareStatement(query, sqlQuery);
  if assigned(query) then
  begin

    e := SQLiteWrapper.StepQuery(query);
    if e = SQLITE_ROW then
    begin
      repeat
        Result := True;
        debug('Song with UID ' + uid + ' already exists in the database');
        e := SQLiteWrapper.StepQuery(query);
      until (e <> SQLITE_ROW);
    end;
  end;
  SQLiteWrapper.FinalizeStatement(query);

end;




procedure AddLabelNews(recordlabel: string; newsdate: TDateTime; newscaption: string; newsstory: string);
var
  sqlQuery: string;
  news_stmt: sqlite3_stmt_ptr;
begin
  sqlQuery := 'INSERT INTO labelnews (LabelName, StoryDate, StoryTitle, StoryText) VALUES (?, ?, ?, ?)';
  SQLiteWrapper.PrepareStatement(news_stmt, sqlQuery);

  sqlite3_bind_str(news_stmt, 1, recordlabel);
  sqlite3_bind_double(news_stmt, 2, newsdate);
  sqlite3_bind_str(news_stmt, 3, utf8encode(newscaption));
  sqlite3_bind_str(news_stmt, 4, utf8encode(newsstory));
  sqlite3_check(sqlite3_step(news_stmt), SQLiteWrapper.DB);
  sqlite3_check(sqlite3_reset(news_stmt), SQLiteWrapper.DB);
  SQLiteWrapper.FinalizeStatement(news_stmt);

 end;

procedure AddSong(song: IXMLSongType);
var
  songtemp: IXMLSongType;
  sqlQuery: string;
  song_stmt: sqlite3_stmt_ptr;
begin
  if SongExistsInDB(song.SongUID) then
  begin
    debug('Not adding ' + song.songuid);
    exit;
  end;

  sqlQuery := 'INSERT INTO songs (RemixFlag, SongUsesAlias, HasVocals, SongHasCollaborators, SongRemixAlias, ' +
    'Artist, SongUID, SongAlias, VersionName, Genre, DisplayedArtist, SubGenre, Status, ' +
    'Progress, Name, SongLength, BPM, ComposeYear, Remixer, SongQuality, Originality, ' +
    'Melody, Variation, RecordQuality, TrackVocalist) VALUES ' +
    '(?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)';
  SQLiteWrapper.PrepareStatement(song_stmt, sqlQuery);

  sqlite3_bind_int(song_stmt, 1, BoolToInt(song.RemixFlag));
  sqlite3_bind_int(song_stmt, 2, BoolToInt(song.SongUsesAlias));
  sqlite3_bind_int(song_stmt, 3, BoolToInt(song.HasVocals));
  sqlite3_bind_int(song_stmt, 4, BoolToInt(song.SongHasCollaborators));
  sqlite3_bind_str(song_stmt, 5, utf8encode(song.SongRemixAlias));
  sqlite3_bind_str(song_stmt, 6, utf8encode(song.Artist));
  sqlite3_bind_str(song_stmt, 7, song.SongUID);
  sqlite3_bind_str(song_stmt, 8, utf8encode(song.SongAlias));
  sqlite3_bind_str(song_stmt, 9, utf8encode(song.VersionName));
  sqlite3_bind_str(song_stmt, 10, song.Genre);
  sqlite3_bind_str(song_stmt, 11, utf8encode(song.DisplayedArtist));
  sqlite3_bind_str(song_stmt, 12, song.SubGenre);
  sqlite3_bind_str(song_stmt, 13, song.Status);
  sqlite3_bind_int(song_stmt, 14, song.Progress);
  sqlite3_bind_str(song_stmt, 15, utf8encode(song.Name));
  sqlite3_bind_int(song_stmt, 16, song.Length);
  sqlite3_bind_int(song_stmt, 17, song.BPM);
  sqlite3_bind_int(song_stmt, 18, song.ComposeYear);
  sqlite3_bind_str(song_stmt, 19, song.Remixer);
  sqlite3_bind_int(song_stmt, 20, song.SongQuality);
  sqlite3_bind_int(song_stmt, 21, song.Originality);
  //sqlite3_bind_int(song_stmt, 22, song.VocalQuality);
  sqlite3_bind_int(song_stmt, 22, song.Melody);
  sqlite3_bind_int(song_stmt, 23, song.Variation);
  sqlite3_bind_int(song_stmt, 24, song.RecordQuality);
  sqlite3_bind_str(song_stmt, 25, song.trackvocalist);
  sqlite3_check(sqlite3_step(song_stmt), SQLiteWrapper.DB);
  sqlite3_check(sqlite3_reset(song_stmt), SQLiteWrapper.DB);
  SQLiteWrapper.FinalizeStatement(song_stmt);
end;

procedure AddReleaseToDB(rel: IXMLReleaseType);
var
  releasedate: tdatetime;
  resolvedname: ansistring;
  query: ansistring;
  songind, artistind: integer;
  artistaliasind: integer;
  foundwithalias: boolean;
  x, y: integer;
  tracktemp: IXMLTrackType;
  songtemp: IXMLSongType;
  sqlQuery: string;
  rel_stmt, credits_stmt, tracklist_stmt: sqlite3_stmt_ptr;
begin

 (*
 Column reference

 1  Title
 2  Artist
 3  ReleaseDate
 4  UseAlias
 5  ReleaseAlias
 6  ReleaseUID
 7  ParentUID
 8  DigitalUID
 9  RecordLabel
 10 Genre
 11 ReleaseNumber
 12 IsVA
 13 CDrFlag
 14 Format
 15 FormatSubType
 16 CopiesMade
 17 CopiesAvailable
 18 NumberOfPressings
 19 PressingsDone
 20 ManufactureAmountOverride
 21 ReleaseStatus
 22 LabelHypeText
 23 JointAlias
 24 UseOnlyJointAlias
 25 JointAliasName
 26 CoverFront
 27 CoverBack

 *)

 Debug('Adding release: '+getreleasetitle(rel, gamerecordlabels, true));


   sqlQuery := 'INSERT INTO releases ' +
     '(Title, Artist, ReleaseDate, UseAlias, ReleaseAlias, ReleaseUID, ' +
     'ParentUID, DigitalUID, RecordLabel, Genre, ReleaseNumber, IsVA, CDrFlag,' +
     'Format, FormatSubType, CopiesMade, CopiesAvailable, NumberOfPressings, PressingsDone,' +
     'ManufactureAmountOverride, ReleaseStatus,' +
     'LabelHypeText, JointAlias, UseOnlyJointAlias,' +
     'JointAliasName, CoverFront, CoverBack) VALUES ' +
     '(?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)';
   debug('Query releases: '+ sqlQuery);
   sqlite3_check(sqlite3_prepare_v2_wrapper(SQLiteWrapper.DB, pansichar(sqlQuery), -1, rel_stmt), SQLiteWrapper.DB);

   sqlQuery := 'INSERT INTO releasecredits (artistname, artistresolvedname, artistjoin, role, reluid) VALUES (?,?,?,?,?)';
   debug('Query releasecredits: '+ sqlQuery);
   sqlite3_check(sqlite3_prepare_v2_wrapper(SQLiteWrapper.DB, pansichar(sqlQuery), -1, credits_stmt), SQLiteWrapper.DB);

   sqlQuery := 'INSERT INTO tracklists' +
     '(ReleaseUID, DiscNum, TrackNum, DynamicTrack, SongUID, Generate, Featuring, MainArtist, ArtistJoin,' +
     ' Vocalist, RemixerParam, VersionParam, DurationOverride, SourceTrack, SourceDisc, TrackTitle) VALUES ' +
     '(?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)';
   debug('Query tracklists: '+ sqlQuery);
   sqlite3_check(sqlite3_prepare_v2_wrapper(SQLiteWrapper.DB, pansichar(sqlQuery), -1, tracklist_stmt), SQLiteWrapper.DB);
  debug('Binding data ...' );
  sqlite3_bind_str(rel_stmt, 1, utf8encode(rel.Title));
  sqlite3_bind_str(rel_stmt, 2, utf8encode(rel.artist));
  releasedate := strtodate(rel.releasedate);
  sqlite3_bind_double(rel_stmt, 3, releasedate);
  sqlite3_bind_int(rel_stmt, 4, booltoint(rel.usealias));
  sqlite3_bind_str(rel_stmt, 5, utf8encode(rel.releasealias));
  sqlite3_bind_str(rel_stmt, 6, rel.releaseuid);
  sqlite3_bind_str(rel_stmt, 7, rel.parentuid);
  sqlite3_bind_str(rel_stmt, 8, rel.DigitalUID);
  sqlite3_bind_str(rel_stmt, 9, rel.RecordLabel);
  sqlite3_bind_str(rel_stmt, 10, rel.Genre);
  sqlite3_bind_int(rel_stmt, 11, rel.ReleaseNumber);
  sqlite3_bind_int(rel_stmt, 12, booltoint(rel.VariousArtists));
  sqlite3_bind_int(rel_stmt, 13, booltoint(rel.cdrflag));
  sqlite3_bind_str(rel_stmt, 14, rel.format);
  sqlite3_bind_str(rel_stmt, 15, rel.formatsubtype);
  sqlite3_bind_int(rel_stmt, 16, rel.copiesmade);
  sqlite3_bind_int(rel_stmt, 17, rel.copiesavailable);
  sqlite3_bind_int(rel_stmt, 18, rel.NumberOfPressings);
  sqlite3_bind_int(rel_stmt, 19, rel.PressingsDone);

  sqlite3_bind_int(rel_stmt, 20, rel.ManufactureAmountOverride);
  sqlite3_bind_str(rel_stmt, 21, rel.releasestatus);
  sqlite3_bind_str(rel_stmt, 22, utf8encode(rel.labelhypetext));
  sqlite3_bind_int(rel_stmt, 23, booltoint(rel.JointAlias));
  sqlite3_bind_int(rel_stmt, 24, booltoint(rel.UseOnlyJointAlias));
  sqlite3_bind_str(rel_stmt, 25, utf8encode(rel.JointAliasName));
  sqlite3_bind_str(rel_stmt, 26, rel.CoverImageFront);
  sqlite3_bind_str(rel_stmt, 27, rel.CoverImageBack);

  sqlite3_check(sqlite3_step(rel_stmt), SQLiteWrapper.DB);
  sqlite3_check(sqlite3_reset(rel_stmt), SQLiteWrapper.DB);
  debug('Data bind complete ...' );

  if rel.releasecredits.Count > 0 then
  begin
    for x := 0 to rel.ReleaseCredits.Count - 1 do
    begin
      artistind := getartistindex(rel.ReleaseCredits.ReleaseCoProducer[x].Text,
        gameartists, foundwithalias, artistaliasind);
      if foundwithalias = False then
        resolvedname := rel.ReleaseCredits.ReleaseCoProducer[x].Text
      else
      begin
        resolvedname := gameartists.Band[artistind].Name;

      end;

      sqlite3_bind_str(credits_stmt, 1,
        utf8encode(rel.ReleaseCredits.ReleaseCoProducer[x].Text));
      sqlite3_bind_str(credits_stmt, 2, utf8encode(resolvedname));
      sqlite3_bind_str(credits_stmt, 3,
        utf8encode(rel.ReleaseCredits.ReleaseCoProducer[x].Concatenation));
      sqlite3_bind_str(credits_stmt, 4,
        utf8encode(rel.ReleaseCredits.ReleaseCoProducer[x].Artistrole));
      sqlite3_bind_str(credits_stmt, 5, utf8encode(rel.ReleaseUID));
      sqlite3_check(sqlite3_step(credits_stmt), SQLiteWrapper.DB);
      sqlite3_check(sqlite3_reset(credits_stmt), SQLiteWrapper.DB);
    end;
  end;

  for x := 0 to rel.Tracklist.Count - 1 do
  begin

    for y := 0 to rel.tracklist.Disc[x].Count - 1 do
    begin

      tracktemp := rel.tracklist.disc[x].Track[y];
      sqlite3_bind_str(tracklist_stmt, 1, rel.ReleaseUID);
      sqlite3_bind_int(tracklist_stmt, 2, x);
      sqlite3_bind_int(tracklist_stmt, 3, y);
      sqlite3_bind_int(tracklist_stmt, 4, booltoint(tracktemp.Dynamictrack));
      sqlite3_bind_str(tracklist_stmt, 5, tracktemp.SongUID);
      sqlite3_bind_str(tracklist_stmt, 6, tracktemp.Generate);
      sqlite3_bind_str(tracklist_stmt, 7, utf8encode(tracktemp.Featuring));
      sqlite3_bind_str(tracklist_stmt, 8, utf8encode(tracktemp.Mainartist));
      sqlite3_bind_str(tracklist_stmt, 9, utf8encode(tracktemp.Artistjoin));
      sqlite3_bind_str(tracklist_stmt, 10, utf8encode(tracktemp.Vocalist));
      sqlite3_bind_str(tracklist_stmt, 11, utf8encode(tracktemp.Param));
      sqlite3_bind_str(tracklist_stmt, 12, tracktemp.Versionparam);
      sqlite3_bind_str(tracklist_stmt, 13, tracktemp.Durationoverride);
      sqlite3_bind_int(tracklist_stmt, 14, tracktemp.Sourcetrack);
      sqlite3_bind_int(tracklist_stmt, 15, tracktemp.Sourcedisc);
      sqlite3_bind_str(tracklist_stmt, 16, utf8encode(tracktemp.Text));
      sqlite3_check(sqlite3_step(tracklist_stmt), SQLiteWrapper.DB);
      sqlite3_check(sqlite3_reset(tracklist_stmt), SQLiteWrapper.DB);
      songind := FindTrackByUID(tracktemp.SongUID, gamesongs, 0);
      if songind <> -1 then
      begin
        songtemp := gamesongs.Song[songind];
        AddSong(songtemp);
      end;
    end;
  end;

  sqlite3_finalize(tracklist_stmt);
  sqlite3_finalize(credits_stmt);
  sqlite3_finalize(rel_stmt);

end;


procedure AddSingleReleaseAsTransaction(const rel: IXMLReleaseType);
begin
  debug('Adding ' + getreleaseartist(rel) + ' - ' + rel.title + ' (' +
    rel.recordlabel + ') to the database');
  AddReleaseToDB(rel);
end;

procedure AddSingleRelease(const rel: IXMLReleaseType);
var
  sqlQuery: string;
begin
  debug('Adding ' + getreleaseartist(rel) + ' - ' + rel.title + ' (' +
    rel.recordlabel + ') to the database');
  sqlQuery := 'BEGIN TRANSACTION';
  sqlite3_exec_fast(SQLiteWrapper.DB, sqlQuery);
  AddReleaseToDB(rel);
  sqlQuery := 'COMMIT';
  sqlite3_exec_fast(SQLiteWrapper.DB, sqlQuery);
end;

procedure PopulateGameReleases;
var
  x: integer;
  sqlQuery: string;
begin
  debug('Populating DB');
  sqlQuery := 'PRAGMA cache_size=35000';
  sqlite3_exec_fast(SQLiteWrapper.DB, sqlQuery);
  sqlQuery := 'PRAGMA synchronous=OFF';
  sqlite3_exec_fast(SQLiteWrapper.DB, sqlQuery);
  sqlQuery := 'DELETE FROM releasecredits';
  sqlite3_exec_fast(SQLiteWrapper.DB, sqlQuery);
  sqlQuery := 'DELETE FROM releases';
  sqlite3_exec_fast(SQLiteWrapper.DB, sqlQuery);
  sqlQuery := 'DELETE FROM songs';
  sqlite3_exec_fast(SQLiteWrapper.DB, sqlQuery);
  sqlQuery := 'DELETE FROM tracklists';
  sqlite3_exec_fast(SQLiteWrapper.DB, sqlQuery);
  sqlQuery := 'DELETE FROM labelnews';
  sqlite3_exec_fast(SQLiteWrapper.DB, sqlQuery);
  sqlQuery := 'BEGIN TRANSACTION';
  sqlite3_exec_fast(SQLiteWrapper.DB, sqlQuery);
  for x := 0 to gamereleases.Count - 1 do
  begin
    gamereleases.Release[x].ManufactureAmountOverride:=0;
    AddReleaseToDB(gamereleases.Release[x]);
  end;
  debug('Commit');
  sqlQuery := 'COMMIT';
  sqlite3_exec_fast(SQLiteWrapper.DB, sqlQuery);

end;



procedure DeInitReleasesDatabase;
begin
  SQLiteWrapper.Shutdown;
end;

procedure InitReleasesDatabase;
var path: ansistring;
begin
  path := gamepath + '\Data\Mods\' + modpath +
    '\SaveGame\gameworld.db3';
  SQLiteWrapper.Initialize(string(path));
end;

procedure GenerateReleasesDatabase;
var
  sqlQuery: string;
begin
  sqlQuery := 'CREATE TABLE IF NOT EXISTS releases (' +
    'Title TEXT, Artist TEXT, ReleaseDate REAL, ' +
    'UseAlias INT, ReleaseAlias TEXT, ReleaseUID TEXT, ' +
    'ParentUID TEXT, DigitalUID TEXT, RecordLabel TEXT, ' +
    'Genre TEXT, ReleaseNumber INT, IsVA INT, CDrFlag INT,' +
    'Format TEXT, FormatSubType TEXT, CopiesMade INT,' +
    'CopiesAvailable INT, NumberOfPressings INT, PressingsDone INT,' +
    'ManufactureAmountOverride INT, ReleaseStatus TEXT,' +
    'LabelHypeText TEXT, JointAlias INT, UseOnlyJointAlias INT,' +
    'JointAliasName TEXT, CoverFront TEXT, CoverBack TEXT)';
  sqlite3_exec_fast(SQLiteWrapper.DB, sqlQuery);

  // Label news is a table for news items that appear on label sites
  // This news table is updated each time something happens on the label:
  // - label is established
  // - artist gets signed
  // - new release comes out or is coming out (pre-release announcement)
  // - new sublabel is launched

  // This way label news are available always, when creating new websites

  sqlQuery := 'CREATE TABLE IF NOT EXISTS labelnews (LabelName TEXT, StoryDate REAL, StoryTitle TEXT, StoryText TEXT)';
  sqlite3_exec_fast(SQLiteWrapper.DB, sqlQuery);

  sqlQuery := 'CREATE TABLE IF NOT EXISTS songs (RemixFlag INT, SongUsesAlias INT, HasVocals INT, SongHasCollaborators INT, SongRemixAlias TEXT, ' +
    'Artist TEXT, SongUID TEXT, SongAlias TEXT, VersionName TEXT, Genre TEXT, DisplayedArtist TEXT, SubGenre TEXT, Status TEXT, ' +
    'Progress INT, Name TEXT, SongLength INT, BPM INT, ComposeYear INT, Remixer TEXT, SongQuality INT, Originality INT, VocalQuality INT, ' +
    'Melody INT, Variation INT, RecordQuality INT, TrackVocalist INT)';
  sqlite3_exec_fast(SQLiteWrapper.DB, sqlQuery);

  sqlQuery := 'CREATE TABLE IF NOT EXISTS releasecredits (artistname TEXT, artistresolvedname TEXT, artistjoin TEXT, role TEXT, reluid TEXT)';
  sqlite3_exec_fast(SQLiteWrapper.DB, sqlQuery);

  sqlQuery := 'CREATE TABLE IF NOT EXISTS tracklists (' +
    'ReleaseUID TEXT, DiscNum INT, TrackNum INT, ' +
    'DynamicTrack INT, SongUID TEXT, Generate TEXT, ' +
    'Featuring TEXT, MainArtist TEXT, ArtistJoin TEXT, ' +
    'Vocalist TEXT, RemixerParam TEXT, VersionParam TEXT, ' +
    'DurationOverride TEXT, SourceTrack INT, ' +
    'SourceDisc INT, TrackTitle TEXT)';
  sqlite3_exec_fast(SQLiteWrapper.DB, sqlQuery);
end;

end.
