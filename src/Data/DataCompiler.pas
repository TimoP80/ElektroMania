unit DataCompiler;

interface

uses
  System.SysUtils,
  GameEngineConfig, helptext, FileIOFunctions,
  GameStructures;

type
  randomstringdata = record
    id:         ansistring;
    thestrings: array of ansistring;
    stringcnt:  integer;
  end;


  staticstringdata = record
    id:   ansistring;
    Text: ansistring;
  end;

type
  TextDBBin = record
    filename:        ansistring;
    staticstrings:   array of staticstringdata;
    staticstringcnt: integer;
    randomstrings:   array of randomstringdata;
    randomstringcnt: integer;
  end;

var
  binarytextdbtemp: TextDBBin;

procedure CompileTextDB(src: IXMLTextDBType; dest: string);
procedure CompileGenres;
procedure SaveGenres;
procedure CompileCharactersAndBands;
procedure SaveArtists;
procedure SaveBands;
procedure CompileSongs;
function GetGameDataArtistIndex(g: string): integer;
procedure SaveSongs;
procedure CompileSampleLibs;
procedure SaveSamplelibs;
procedure CompileSongNames;
procedure SaveSongNames;
procedure BIN_LoadSongNames;

implementation

uses
  MainForm,
  Xml.XMLIntf,
  Genres,
  infoprev,
  artistpool_predefined,
  System.DateUtils,
  predefined_songs,
  Vcl.Dialogs, SampleLibraries;

procedure CompileTextDB(src: IXMLTextDBType; dest: string);
var
  len, currndcnt, rndcnt, staticcnt, x, t: integer;
  f: file;
begin
  assignfile(f, dest);
  rewrite(f, 1);
  WriteStringNoLength(f, 'Elektromania Binary Data - TextDB');
  WriteString(f, src.Version);
  WriteString(f, extractfilename(dest));
  WriteString(f, changefileext(extractfilename(dest), '.xml'));

  staticcnt := src.StaticTextDB.Count;
  rndcnt := src.RandomTextDB.Count;
  blockwrite(f, staticcnt, 4);
  blockwrite(f, rndcnt, 4);
  for x := 0 to staticcnt - 1 do
  begin
    writestring(f, src.StaticTextDB.StaticText[x].Id);
    writestring(f, src.StaticTextDB.StaticText[x].Text);
  end;

  for x := 0 to rndcnt - 1 do
  begin
    currndcnt := src.RandomTextDB.RandomText[x].Count;
    writestring(f, src.RandomTextDB.RandomText[x].Id);
    blockwrite(f, currndcnt, 4);
    for t := 0 to currndcnt - 1 do
    begin
      len := length(src.randomtextdb.randomtext[x].RandomString[t]);
      blockwrite(f, len, 4);
    end;

    for t := 0 to currndcnt - 1 do
    begin
      WriteStringNoLength(f, src.RandomTextDB.RandomText[x].RandomString[t]);
      WriteStringNoLength(f, ' ');
    end;

  end;
  closefile(f);
end;


procedure CompileSongNames;
var
  x, i: integer;
begin
  gamedata_songnamecnt := 0;
  setlength(GameData_Songnames, thesongnames.Count + 1);
  for x := 0 to thesongnames.Count - 1 do
  begin
    new(gamedata_songnames[x]);
    gamedata_songnames[x].genre := thesongnames.SongNameGroup[x].Genre;
    gamedata_songnames[x].namecnt := 0;
    for i := 0 to thesongnames.songnamegroup[x].Count - 1 do
    begin
      setlength(gamedata_songnames[x].names, i + 1);
      gamedata_songnames[x].names[i] := thesongnames.songnamegroup[x].Name[i];
      Inc(gamedata_songnames[x].namecnt);
    end;
    Inc(gamedata_songnamecnt);
  end;
end;


procedure BIN_LoadSongNames;
var
  f: file;
  h, i: integer;
begin
  GameData_Songnamecnt := 0;
  assignfile(f, gamepath + '\data\Mods\' + modpath + '\BinaryData\GameData_SongNames.dat');
  reset(f, 1);
  readheader(f, 'ElektroMania - BINARY_DATA_SONGNAMES');
  blockread(f, GameData_Songnamecnt, 4);
  setlength(gamedata_songnames, gamedata_songnamecnt);
  for h := 0 to gamedata_songnamecnt - 1 do
  begin
    new(gamedata_songnames[h]);
    Readstring(f, gamedata_songnames[h].genre);
    blockread(f, gamedata_songnames[h].namecnt, 4);

    for i := 0 to gamedata_songnames[h].namecnt - 1 do
    begin
      setlength(gamedata_songnames[h].namelengths, i + 1);
      blockread(f, gamedata_songnames[h].namelengths[i], 4);

    end;


    for i := 0 to gamedata_songnames[h].namecnt - 1 do
    begin
      setlength(gamedata_songnames[h].names, i + 1);
      ReadStringWithLength(f, gamedata_songnames[h].namelengths[i],
        gamedata_songnames[h].names[i]);
      readheader(f, ' ');
    end;

  end;
  closefile(f);
end;

procedure SaveSongNames;
var
  f: file;
  thelength, h, i: integer;
begin
  assignfile(f, gamepath + '\data\Mods\' + modpath + '\BinaryData\GameData_SongNames.dat');
  rewrite(f, 1);
  WriteStringNoLength(f, 'ElektroMania - BINARY_DATA_SONGNAMES');
  blockwrite(f, GameData_Songnamecnt, 4);
  for h := 0 to gamedata_songnamecnt - 1 do
  begin
    writestring(f, gamedata_songnames[h].genre);
    blockwrite(f, gamedata_songnames[h].namecnt, 4);
    for i := 0 to gamedata_songnames[h].namecnt - 1 do
    begin
      thelength := length(gamedata_songnames[h].names[i]);
      blockwrite(f, thelength, 4);
    end;

    for i := 0 to gamedata_songnames[h].namecnt - 1 do
    begin
      WriteStringNoLength(f, gamedata_songnames[h].names[i]);
      WriteStringNolength(f, ' ');
    end;

  end;



  closefile(f);
end;


procedure CompileSampleLibs;
var
  x, i, t: integer;
begin
  GameData_SampleLibCount := 0;
  for X := 0 to samplelibs.Count - 1 do
  begin
    debug('Compiling: ' + samplelibs.SLibraryItem[x].Manufacturer +
      ' ' + samplelibs.SLibraryItem[x].Name);
    setlength(GameData_SampleLibraries, GameData_SampleLibCount + 1);
    new(GameData_Samplelibraries[x]);
    GameData_SampleLibraries[x].Name  := samplelibs.SLibraryItem[x].Name;
    GameData_SampleLibraries[x].manufacturer := samplelibs.SLibraryItem[x].Manufacturer;
    GameData_SampleLibraries[x].diskspacerequired :=
      samplelibs.SLibraryItem[x].DiskSpaceRequired;
    GameData_SampleLibraries[x].price := samplelibs.SLibraryItem[x].Price;
    GameData_SampleLibraries[x].releaseyear := samplelibs.SLibraryItem[x].ReleaseYear;
    GameData_SampleLibraries[x].discformat := samplelibs.SLibraryItem[x].DiscFormat;
    GameData_SampleLibraries[x].numdiscs := samplelibs.SLibraryItem[x].NumDiscs;
    GameData_SampleLibraries[x].main_category :=
      samplelibs.SLibraryItem[x].Categorization.MainCategory;
    GameData_SampleLibraries[x].sub_category :=
      samplelibs.SLibraryItem[x].Categorization.SubCategory;
    GameData_SampleLibraries[x].flags_loops :=
      samplelibs.SLibraryItem[x].ContentFlags.Loops;
    GameData_SampleLibraries[x].flags_constructionkits :=
      samplelibs.SLibraryItem[x].ContentFlags.ConstructionKits;
    GameData_SampleLibraries[x].flags_oneshots :=
      samplelibs.SLibraryItem[x].ContentFlags.OneShots;
    GameData_SampleLibraries[x].flags_multisamples :=
      samplelibs.SLibraryItem[x].ContentFlags.Multisamples;
    GameData_SampleLibraries[x].filesystem_foldercnt := 0;
    for I := 0 to samplelibs.SLibraryItem[x].FileSystem.Count - 1 do
    begin
      setlength(GameData_SampleLibraries[x].filesystem,
        GameData_SampleLibraries[x].filesystem_foldercnt + 1);
      new(GameData_SampleLibraries[x].filesystem[i]);
      GameData_SampleLibraries[x].filesystem[i].Name :=
        samplelibs.SLibraryItem[x].FileSystem.Folder[i].Name;
      gamedata_samplelibraries[x].filesystem[i].filecnt := 0;
      for t := 0 to samplelibs.SLibraryItem[x].FileSystem.Folder[i].Count - 1 do
      begin
        setlength(gamedata_samplelibraries[x].filesystem[i].files,
          gamedata_samplelibraries[x].filesystem[i].filecnt + 1);
        new(gamedata_samplelibraries[x].filesystem[i].files[t]);
        gamedata_samplelibraries[x].filesystem[i].files[t].Name :=
          samplelibs.SLibraryItem[x].FileSystem.Folder[i].File_[t].Text;
        gamedata_samplelibraries[x].filesystem[i].files[t].size :=
          samplelibs.SLibraryItem[x].FileSystem.Folder[i].File_[t].Size;
        Inc(gamedata_samplelibraries[x].filesystem[i].filecnt);
      end;
      Inc(GameData_SampleLibraries[x].filesystem_foldercnt);
    end;
    Inc(GameData_SampleLibCount);
  end;

end;

procedure CompileSongs;
var
  x, t: integer;
begin
  GameData_SongCount := 0;
  for t := 0 to predefsongs.Count - 1 do
  begin
    setlength(gamedata_songs, GameData_SongCount + 1);
    new(GameData_Songs[t]);
    GameData_Songs[t].track_built_name := BuildTrackTitle(predefsongs.Song[t]);
    form8.memo1.Lines.add('Collect traxx - ' + GameData_Songs[t].track_built_name);
    GameData_Songs[t].artist := GetArtistIndex(predefsongs.Song[t].Artist);
    //   form8.memo1.lines.add('Artist index: ' + inttostr(GameData_Songs[t].artist));
    GameData_Songs[t].Name := predefsongs.Song[t].Name;
    GameData_Songs[t].has_vocals := predefsongs.Song[t].HasVocals;

    GameData_Songs[t].vocalist :=
      getgamedataartistindex(predefsongs.Song[t].TrackVocalist);
    //   form8.memo1.lines.add('Vocalist: ' + inttostr(GameData_Songs[t].vocalist));
    GameData_Songs[t].remixflag := predefsongs.Song[t].RemixFlag;
    GameData_Songs[t].remixer := getartistindex(predefsongs.Song[t].remixer);
    GameData_Songs[t].hascollaborators := predefsongs.Song[t].SongHasCollaborators;
    GameData_Songs[t].collabcnt := 0;
    if GameData_Songs[t].hascollaborators = True then
    begin
      for x := 0 to predefsongs.Song[t].CoProducers.Count - 1 do
      begin
        setlength(GameData_Songs[t].collaborators,
          GameData_Songs[t].collabcnt + 1);
        GameData_Songs[t].collaborators[x] :=
          getartistindex(predefsongs.Song[t].CoProducers.Producer[x]);
        Inc(GameData_Songs[t].collabcnt);
      end;
    end;

    //   form8.memo1.lines.add('Remixer index: ' + inttostr(GameData_Songs[t].remixer));
    GameData_Songs[t].versionname := predefsongs.Song[t].VersionName;
    GameData_Songs[t].genre := GetGenreIndex(predefsongs.Song[t].Genre);
    GameData_Songs[t].subgenre :=
      GetSubGenreIndex(predefsongs.Song[t].SubGenre, GameData_Songs[t].genre);
    GameData_Songs[t].BPM := predefsongs.Song[t].BPM;
    GameData_Songs[t].songlength := predefsongs.Song[t].Length;
    GameData_Songs[t].songquality := predefsongs.Song[t].SongQuality;
    GameData_Songs[t].recordquality := predefsongs.Song[t].RecordQuality;
    Inc(GameData_SongCount);
  end;

end;

function GetGameDataArtistIndex(g: string): integer;
var
  t: integer;
begin
  Result := -1;
  for t := 0 to GameData_Artistcount - 1 do
  begin
    if (GameData_Artists[t].Firstname + ' ' + GameData_Artists[t].lastname = g) or
      (GameData_Artists[t].handle = g) then
    begin
      //    form8.memo1.lines.add('searching: ' + g);
      Result := t;
      exit;
    end;

  end;
end;

procedure SaveSamplelibs;
var
  f: file;
  h, i, j: integer;
begin
  assignfile(f, gamepath + '\data\mods\' + modpath + '\BinaryData\GameData_SampleLibs.dat');
  rewrite(f, 1);
  WriteStringNoLength(f, 'ElektroMania - BINARY_DATA_SAMPLELIBS');
  blockwrite(f, GameData_SampleLibCount, 4);
  for H := 0 to gamedata_samplelibcount - 1 do
  begin
    writestring(f, gamedata_samplelibraries[h].Name);
    writestring(f, gamedata_samplelibraries[h].manufacturer);
    writestring(f, gamedata_samplelibraries[h].discformat);
    writestring(f, gamedata_samplelibraries[h].main_category);
    writestring(f, gamedata_samplelibraries[h].sub_category);
    blockwrite(f, gamedata_samplelibraries[h].diskspacerequired, sizeof(int64));
    blockwrite(f, gamedata_samplelibraries[h].price, 4);
    blockwrite(f, gamedata_samplelibraries[h].releaseyear, 4);
    blockwrite(f, gamedata_samplelibraries[h].numdiscs, 4);
    blockwrite(f, gamedata_samplelibraries[h].flags_loops, 1);
    blockwrite(f, gamedata_samplelibraries[h].flags_oneshots, 1);
    blockwrite(f, gamedata_samplelibraries[h].flags_constructionkits, 1);
    blockwrite(f, gamedata_samplelibraries[h].flags_multisamples, 1);
    blockwrite(f, gamedata_samplelibraries[h].filesystem_foldercnt, 4);
    for I := 0 to gamedata_samplelibraries[h].filesystem_foldercnt - 1 do
    begin
      writestring(f, gamedata_samplelibraries[h].filesystem[i].Name);
      blockwrite(f, gamedata_samplelibraries[h].filesystem[i].filecnt, 4);
      for j := 0 to gamedata_samplelibraries[h].filesystem[i].filecnt - 1 do
      begin
        writestring(f, gamedata_samplelibraries[h].filesystem[i].files[j].Name);
        blockwrite(f, gamedata_samplelibraries[h].filesystem[i].files[j].size, 4);
      end;

    end;

  end;
  closefile(f);
end;

procedure SaveSongs;
var
  f: file;
var
  i, j: integer;
begin
  assignfile(f, '.\data\BinaryData\GameData_Songs.dat');
  rewrite(f, 1);
  WriteStringNoLength(f, 'ElektroMania - BINARY_DATA_SONGS');
  blockwrite(f, GameData_SongCount, 4);
  for I := 0 to GameData_SongCount - 1 do
  begin
    WriteString(f, GameData_Songs[i].Name);
    WriteString(f, GameData_Songs[i].track_built_name);
    WriteString(f, GameData_Songs[i].versionname);
    blockwrite(f, gamedata_songs[i].hascollaborators, 1);
    if gamedata_songs[i].hascollaborators = True then
    begin
      blockwrite(f, gamedata_songs[i].collabcnt, 4);
      for j := 0 to gamedata_songs[i].collabcnt - 1 do
      begin
        blockwrite(f, gamedata_songs[i].collaborators[j], 4);
      end;
    end;

    blockwrite(f, gamedata_songs[i].vocal_quality, 4);
    blockwrite(f, gamedata_songs[i].remixflag, 1);
    blockwrite(f, gamedata_songs[i].artist, 4);
    blockwrite(f, gamedata_songs[i].genre, 4);
    blockwrite(f, gamedata_songs[i].subgenre, 4);
    blockwrite(f, gamedata_songs[i].has_vocals, 1);
    blockwrite(f, gamedata_songs[i].vocalist, 4);
    blockwrite(f, gamedata_songs[i].BPM, 4);
    blockwrite(f, gamedata_songs[i].songlength, 4);
    blockwrite(f, gamedata_songs[i].songquality, 4);
    blockwrite(f, gamedata_songs[i].recordquality, 4);

  end;
  closefile(f);
end;

procedure SaveBands;
var
  f: file;
var
  i, j: integer;
begin
  assignfile(f, '.\data\BinaryData\GameData_Bands.dat');
  rewrite(f, 1);
  WriteStringNoLength(f, 'ElektroMania - BINARY_DATA_BANDS');
  BlockWrite(f, GameData_BandCount, 4);
  for i := 0 to GameData_BandCount - 1 do
  begin
    WriteString(f, gamedata_bands[i].Name);
    WriteString(f, gamedata_bands[i].biography);
    blockwrite(f, gamedata_bands[i].StartYear, 4);
    blockwrite(f, gamedata_bands[i].maingenre, 4);
    blockwrite(f, gamedata_bands[i].fixsubgenre, 1);
    blockwrite(f, gamedata_bands[i].subgenre, 4);
    blockwrite(f, gamedata_bands[i].soloproject, 1);
    blockwrite(f, gamedata_bands[i].membercnt, 1);
    //   form8.Memo1.Lines.add('Write start year: ' + inttostr(gamedata_bands[i].StartYear));
    //   form8.Memo1.Lines.add('Write main genre: ' + inttostr(gamedata_bands[i].maingenre));
    //    form8.Memo1.Lines.add('Write subgenre: ' + inttostr(gamedata_bands[i].subgenre));
    ///    form8.Memo1.Lines.add('Write alias count: ' + inttostr(gamedata_bands[i].aliascount));
    //    form8.Memo1.Lines.add('Write membercount: ' + inttostr(gamedata_bands[i].membercnt));
    for j := 0 to gamedata_bands[i].membercnt - 1 do
    begin
      //     form8.Memo1.Lines.add('Write member[' + inttostr(j) + ']: ' + inttostr(gamedata_bands[i].members[j]));
      blockwrite(f, gamedata_bands[i].members[j], 4);
    end;

  end;
  CloseFile(f);

end;

procedure SaveArtists;
var
  f: file;
var
  i, j: integer;
begin
  assignfile(f, '.\data\BinaryData\GameData_Artists.dat');
  rewrite(f, 1);
  WriteStringNoLength(f, 'ElektroMania - BINARY_DATA_ARTISTS');
  BlockWrite(f, GameData_Artistcount, 4);
  for i := 0 to GameData_Artistcount - 1 do
  begin
    writestring(f, gamedata_artists[i].Firstname);
    writestring(f, gamedata_artists[i].lastname);
    writestring(f, gamedata_artists[i].gender);
    writestring(f, gamedata_artists[i].handle);
    writestring(f, gamedata_artists[i].country);
    writestring(f, gamedata_artists[i].city);
    writestring(f, gamedata_artists[i].email);
    writestring(f, gamedata_artists[i].primaryrole);
    writestring(f, gamedata_artists[i].secondaryrole);
    writestring(f, gamedata_artists[i].favouritegenre);
    writestring(f, gamedata_artists[i].biographytext);
    writestring(f, gamedata_artists[i].photo);
    BlockWrite(f, gamedata_artists[i].age, 4);
    BlockWrite(f, gamedata_artists[i].birthyear, 4);
    BlockWrite(f, gamedata_artists[i].birthdate, sizeof(tdatetime));
    BlockWrite(f, gamedata_artists[i].bandjoindate, sizeof(tdatetime));
    BlockWrite(f, gamedata_artists[i].bandleavedate, sizeof(tdatetime));
    BlockWrite(f, gamedata_artists[i].will_leave_band, 1);
    BlockWrite(f, gamedata_artists[i].isbandleader, 1);
    BlockWrite(f, gamedata_artists[i].turntables, 4);
    BlockWrite(f, gamedata_artists[i].playing, 4);
    BlockWrite(f, gamedata_artists[i].stagepresence, 4);
    BlockWrite(f, gamedata_artists[i].mixing, 4);
    BlockWrite(f, gamedata_artists[i].composing, 4);
    BlockWrite(f, gamedata_artists[i].hardware, 4);
    BlockWrite(f, gamedata_artists[i].software, 4);
    BlockWrite(f, gamedata_artists[i].business, 4);
  end;
  closefile(f);

end;


procedure CompileCharactersAndBands;
var
  i: integer;
  j: integer;
begin
  gamedata_bandcount := 0;
  GameData_Artistcount := 0;
  for I := 0 to predefartists.Count - 1 do
  begin
    for j := 0 to predefartists.Band[i].Members.Count - 1 do
    begin
      setlength(GameData_Artists, GameData_Artistcount + 1);
      new(GameData_Artists[GameData_Artistcount]);
      GameData_Artists[GameData_Artistcount].Firstname :=
        predefartists.Band[i].Members.Artist[j].FirstName;
      GameData_Artists[GameData_Artistcount].lastname :=
        predefartists.Band[i].Members.Artist[j].LastName;
      GameData_Artists[GameData_Artistcount].birthyear :=
        predefartists.Band[i].Members.Artist[j].BirthYear;
      GameData_Artists[GameData_Artistcount].birthdate :=
        EncodeDateDay(GameData_Artists[GameData_Artistcount].birthyear, 1 + Random(361));
      GameData_Artists[GameData_Artistcount].age  :=
        CalculateAge(GameData_Artists[GameData_Artistcount].birthdate, now);
      GameData_Artists[GameData_Artistcount].gender :=
        predefartists.Band[i].Members.Artist[j].gender;
      GameData_Artists[GameData_Artistcount].country :=
        predefartists.Band[i].Members.Artist[j].country;
      GameData_Artists[GameData_Artistcount].photo :=
        predefartists.Band[i].Members.Artist[j].MemberPhoto;
      GameData_Artists[GameData_Artistcount].biographytext :=
        predefartists.Band[i].Members.Artist[j].ArtistBio;
      GameData_Artists[GameData_Artistcount].city :=
        predefartists.Band[i].Members.Artist[j].city;
      GameData_Artists[GameData_Artistcount].email :=
        predefartists.Band[i].Members.Artist[j].email;
      GameData_Artists[GameData_Artistcount].bandjoindate :=
        EncodeDateDay(predefartists.Band[i].Members.Artist[j].MemberJoinYear,
        1 + Random(361));
      GameData_Artists[GameData_Artistcount].will_leave_band :=
        (predefartists.Band[i].Members.Artist[j].MemberWillLeaveBand = 1);
      if GameData_Artists[GameData_Artistcount].will_leave_band = True then
      begin
        GameData_Artists[GameData_Artistcount].bandleavedate :=
          EncodeDateDay(predefartists.Band[i].Members.Artist[j].MemberLeaveYear,
          1 + Random(361));
        form8.memo1.Lines.add(GameData_Artists[GameData_Artistcount].Firstname +
          ' ' + GameData_Artists[GameData_Artistcount].lastname +
          ' will leave band in ' + datetimetostr(
          GameData_Artists[GameData_Artistcount].bandleavedate));
      end;
      // predefartists.Band[i].Members.Artist[j].  predefartists.Band[i].Members.Artist[j].
      GameData_Artists[GameData_Artistcount].primaryrole :=
        predefartists.Band[i].Members.Artist[j].PrimaryRole;
      GameData_Artists[GameData_Artistcount].secondaryrole :=
        predefartists.Band[i].Members.Artist[j].SecondaryRole;
      GameData_Artists[GameData_Artistcount].favouritegenre :=
        predefartists.Band[i].Members.Artist[j].FavouriteGenre;
      GameData_Artists[GameData_Artistcount].turntables :=
        predefartists.Band[i].Members.Artist[j].Turntables;
      GameData_Artists[GameData_Artistcount].playing :=
        predefartists.Band[i].Members.Artist[j].Playing;
      GameData_Artists[GameData_Artistcount].stagepresence :=
        predefartists.Band[i].Members.Artist[j].StagePresence;
      GameData_Artists[GameData_Artistcount].mixing  :=
        predefartists.Band[i].Members.Artist[j].Mixing;
      GameData_Artists[GameData_Artistcount].composing :=
        predefartists.Band[i].Members.Artist[j].Composing;
      GameData_Artists[GameData_Artistcount].hardware :=
        predefartists.Band[i].Members.Artist[j].Hardware;
      GameData_Artists[GameData_Artistcount].software :=
        predefartists.Band[i].Members.Artist[j].Software;

      Inc(gamedata_artistcount);

    end;
    setlength(gamedata_bands, gamedata_bandcount + 1);
    new(GameData_Bands[GameData_BandCount]);
    GameData_Bands[GameData_BandCount].Name := predefartists.Band[i].Name;
    GameData_Bands[GameData_BandCount].membercnt := 0;
    GameData_Bands[GameData_BandCount].StartYear :=
      predefartists.Band[i].BandStartYear;
    GameData_Bands[GameData_BandCount].aliascount := 0;
    if predefartists.Band[i].Alt_Aliases.Count > 0 then
    begin

      setlength(GameData_Bands[GameData_BandCount].aliases,
        predefartists.Band[i].Alt_Aliases.Count);
      for j := 0 to predefartists.Band[i].Alt_Aliases.Count - 1 do
      begin
        GameData_Bands[GameData_BandCount].aliases[j] :=
          predefartists.Band[i].Alt_Aliases.Alias[j].Text;
        Inc(GameData_Bands[GameData_BandCount].aliascount);
      end;

    end;

    GameData_Bands[GameData_BandCount].biography :=
      predefartists.Band[i].BandBiographyText;
    GameData_Bands[GameData_BandCount].maingenre :=
      getgenreindex(predefartists.Band[i].BandMainGenre);
    GameData_Bands[GameData_BandCount].fixsubgenre :=
      predefartists.Band[i].BandFixedSubGenre;
    if GameData_Bands[GameData_BandCount].fixsubgenre = True then
    begin
      GameData_Bands[GameData_BandCount].subgenre :=
        GetSubGenreIndex(predefartists.band[i].BandSubGenre,
        GameData_Bands[GameData_BandCount].maingenre);
    end
    else
    begin
      GameData_Bands[GameData_BandCount].subgenre := -1;
    end;
    GameData_Bands[GameData_BandCount].soloproject :=
      (predefartists.band[i].SoloProject = 1);
    for j := 0 to predefartists.Band[i].Members.Count - 1 do
    begin
      setlength(GameData_Bands[GameData_BandCount].members,
        GameData_Bands[GameData_BandCount].membercnt + 1);
      GameData_Bands[GameData_BandCount].members[
        GameData_Bands[GameData_BandCount].membercnt] :=
        GetGameDataArtistIndex(predefartists.Band[i].Members.Artist[j].FirstName +
        ' ' + predefartists.Band[i].Members.Artist[j].LastName);
      Inc(GameData_Bands[GameData_BandCount].membercnt);
    end;

    Inc(GameData_BandCount);
  end;

end;

procedure SaveGenres;
var
  i, j: integer;
  f: file;
begin
  assignfile(f, '.\data\BinaryData\GameData_Genres.dat');
  rewrite(f, 1);
  WriteStringNoLength(f, 'ElektroMania - BINARY_DATA_GENRES');
  blockwrite(f, GameData_GenreCount, 4);
  for i := 0 to gamedata_genrecount - 1 do
  begin
    WriteString(f, gamedata_genres[i].Name);
    blockwrite(f, gamedata_genres[i].subgenrecnt, 4);
    for j := 0 to gamedata_genres[i].subgenrecnt - 1 do
    begin
      writestring(f, gamedata_genres[i].subgenres[j].Name);
      blockwrite(f, gamedata_genres[i].subgenres[j].bpm_min, 4);
      blockwrite(f, gamedata_genres[i].subgenres[j].bpm_max, 4);
      blockwrite(f, gamedata_genres[i].subgenres[j].length_min, 4);
      blockwrite(f, gamedata_genres[i].subgenres[j].length_max, 4);
      blockwrite(f, gamedata_genres[i].subgenres[j].popularity, 4);
      blockwrite(f, gamedata_genres[i].subgenres[j].pop_mod, 4);
    end;

  end;
  closefile(f);

end;

procedure CompileGenres;
var
  x, i: integer;
begin
  GameData_GenreCount := 0;
  setlength(gamedata_genres, genredata.Count);
  for i := 0 to GenreData.Count - 1 do
  begin
    new(GameData_Genres[i]);
    gamedata_genres[i].Name := genredata.Genre[i].Name;
    GameData_Genres[i].subgenrecnt := 0;
    for x := 0 to genredata.Genre[i].Count - 1 do
    begin
      new(GameData_Genres[i].subgenres[x]);
      GameData_Genres[i].subgenres[x].Name := genredata.Genre[i].Subgenre[x].Name;
      GameData_Genres[i].subgenres[x].bpm_min :=
        genredata.Genre[i].Subgenre[x].BPM.Min;
      GameData_Genres[i].subgenres[x].bpm_max :=
        genredata.Genre[i].Subgenre[x].BPM.Max;
      GameData_Genres[i].subgenres[x].length_min :=
        genredata.Genre[i].Subgenre[x].Length.Min;
      GameData_Genres[i].subgenres[x].length_max :=
        genredata.Genre[i].Subgenre[x].Length.Max;
      GameData_Genres[i].subgenres[x].popularity :=
        StrToInt(genredata.Genre[i].Subgenre[x].Popularity.Text);
      GameData_Genres[i].subgenres[x].pop_mod :=
        genredata.Genre[i].Subgenre[x].Popularity.Modifier;
      Inc(GameData_Genres[i].subgenrecnt);
    end;
    Inc(GameData_GenreCount);
  end;

end;

end.

