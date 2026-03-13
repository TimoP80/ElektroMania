unit SoundLib;

interface

uses
  VCL.Forms,
  SkinCTRLs, VCL.Controls,
  Classes, VCL.StdCtrls,
  SysUtils,
  FileIOFunctions,
  Windows, MPEGAudio,
  id3v1,
  id3v2,
  BASS_FX,
  JclFileUtils,
  dynamic_bass,
  ACS_Classes,
  FLACFILE,
  GameStructures, NetRadioCFG,
  ACS_Vorbis;

type
  TWordDelims = set of Char;
  PlayListEntry = record
    index:    integer;
    format:   ansistring;
    artist:   ansistring;
    title:    ansistring;
    album:    ansistring;
    filename: ansistring;
    duration: integer;
  end;


var
  sfxstream:      HSTREAM;
  musicstream:    HSTREAM;
  bpmstream:      HSTREAM;
  playlistdata:   array of ^PlayListEntry;
  numplaylistentries: integer;
  sfxfile:        pointer;
  theprogresscaption: Tspskinstdlabel;
  theprogressindicator: TspSkinGauge;
  thestdlabel:    TLabel;
  pluginhandle:   HPLUGIN;
  musicenabled:   boolean;
  VorbisTemp:     TVorbisIn;
  soundfile:      pointer;
  cursngfilename: string;
  system_msg:     TStrings;
  playlist:       TStrings;
  artist, album:  string;
  publisher:      string;
  mpegtemp:       TMPegAudio;
  flactemp:       TFLACfile;
  displayedsoundpath: string;
  trackformat:    string;
  id3tag:         Tid3v2;
  duration:       integer;
  title:          string;
  netradiocfgs:   TNetRadioCFG;

function WordCount(const S: string; const WordDelims: TWordDelims): Integer;
function ExtractWord(N: Integer; const S: string; const WordDelims: TWordDelims): string;
procedure InitSound(handle: HWND);
procedure PlayMusic(soundfilez: string; playlist_index: integer;
  theposition: integer = 0);
procedure QueueMusic;
procedure SystemMSG(str: string);
procedure PlaySound(soundfilez: string; fademusicdown: boolean = False);
procedure InitPlayList(const dir: string; force_rebuild: boolean);
procedure FadeMusicOut;
function GetSoundLength(soundfilez: string): integer;
procedure FadeMusicIn;
procedure ReadMusicFile(filename: string; var playlistdata: PlayListEntry);
procedure SavePlayList;
procedure FadeMusicForSFX;
procedure FadeMusicFromSFX;
procedure DeletePlayListEntry(ind: integer);
function FindPlayListEntry(filename: string): integer;

implementation

uses VCL.Dialogs;

function WordCount(const S: string; const WordDelims: TWordDelims): Integer;
var
  I: Integer;
  InWord: Boolean;
begin
  Result := 0;
  InWord := False;
  for I := 1 to Length(S) do
  begin
    if not (S[I] in WordDelims) then
    begin
      if not InWord then
      begin
        Inc(Result);
        InWord := True;
      end;
    end
    else
    begin
      InWord := False;
    end;
  end;
end;

function ExtractWord(N: Integer; const S: string; const WordDelims: TWordDelims): string;
var
  I, WordStart, WordEnd, Cnt: Integer;
begin
  Result := '';
  if N < 1 then
    Exit;

  Cnt := 0;
  I := 1;
  while I <= Length(S) do
  begin
    // Skip delimiters
    while (I <= Length(S)) and (S[I] in WordDelims) do
      Inc(I);

    if I <= Length(S) then
    begin
      // Found the start of a word
      Inc(Cnt);
      if Cnt = N then
      begin
        WordStart := I;
        // Find the end of the word
        while (I <= Length(S)) and not (S[I] in WordDelims) do
          Inc(I);
        WordEnd := I - 1;
        Result := Copy(S, WordStart, WordEnd - WordStart + 1);
        Exit;
      end;

      // Skip the rest of the word
      while (I <= Length(S)) and not (S[I] in WordDelims) do
        Inc(I);
    end;
  end;
end;

function FindPlayListEntry(filename: string): integer;
var
  t: integer;
begin
  Result := -1;
  for t := 0 to numplaylistentries - 1 do
  begin
    if string(filename) = string(playlistdata[t].filename) then
    begin
      Result := t;
      exit;
    end;

  end;

end;

procedure DeletePlayListEntry(ind: integer);
var
  t: integer;
begin
  if (ind < 0) or (ind >= numplaylistentries) then
    exit;

  // Free the memory for the item being removed.
  Dispose(playlistdata[ind]);

  // Shift the pointers down.
  for t := ind to numplaylistentries - 2 do
  begin
    playlistdata[t] := playlistdata[t + 1];
  end;

  // Decrement the count and resize the array.
  numplaylistentries := numplaylistentries - 1;
  SetLength(playlistdata, numplaylistentries);
end;

procedure LoadPlayList;
var
  i: integer;
var
  tehpos: integer;
  x: file;
begin
  assignfile(x, extractfiledir(ParamStr(0)) + '\playlist.dat');
  reset(x, 1);
  ReadHeader(x, 'ElektroMania Playlist Data');
  blockread(x, numplaylistentries, 4);
  setlength(playlistdata, numplaylistentries);
  for i := 0 to numplaylistentries - 1 do
  begin
    new(playlistdata[i]);
    blockread(x, playlistdata[i].index, 4);
    readstring(x, playlistdata[i].artist);
    readstring(x, playlistdata[i].title);
    readstring(x, playlistdata[i].album);
    readstring(x, playlistdata[i].format);
    readstring(x, playlistdata[i].filename);
    while pos(#0, string(playlistdata[i].artist)) <> 0 do
    begin
      tehpos := pos(#0, string(playlistdata[i].artist));
      Delete(playlistdata[i].artist, tehpos, 1);
    end;
    playlistdata[i].title := AnsiString(StringReplace(string(playlistdata[i].title), #0,
      '', [rfReplaceAll]));


    blockread(x, playlistdata[i].duration, 4);
    playlist.Add(string(playlistdata[i].filename));
  end;
  closefile(x);
end;

procedure SavePlayList;
var
  i: integer;
var
  x: file;
begin
  assignfile(x, extractfiledir(ParamStr(0)) + '\playlist.dat');
  rewrite(x, 1);
  WriteStringNoLength(x, 'ElektroMania Playlist Data');
  blockwrite(x, numplaylistentries, 4);

  for i := 0 to numplaylistentries - 1 do
  begin
    application.ProcessMessages;
    blockwrite(x, playlistdata[i].index, 4);
    writestring(x, playlistdata[i].artist);
    writestring(x, playlistdata[i].title);
    writestring(x, playlistdata[i].album);
    writestring(x, playlistdata[i].format);
    writestring(x, playlistdata[i].filename);
    blockwrite(x, playlistdata[i].duration, 4);
  end;
  closefile(x);
end;

procedure SystemMSG(str: string);
begin
  debug(str);
  if system_msg <> nil then
    system_msg.Add(str);
end;

function GetSoundLength(soundfilez: string): integer;
var
length: integer;
 secs: double;
begin

  if musicenabled = False then
    exit;

  (*
  QWORD len=BASS_ChannelGetLength(channel, BASS_POS_BYTE); // the length in bytes
 double time=BASS_ChannelBytes2Seconds(channel, len); // the length in seconds

  *)


  sfxfile := PAnsiChar(soundfilez);

  sfxstream := BASS_StreamCreateFile(False, sfxfile, 0, 0, BASS_UNICODE);

  length:=BASS_ChannelGetLength(sfxstream, BASS_POS_BYTE);
  secs := BASS_ChannelBytes2Seconds(sfxstream, length);
  debug('length of : '+soundfilez+' = '+inttostr(trunc(secs))+' seconds');
  result:=trunc(secs) * 1000;

end;


procedure PlaySound(soundfilez: string; fademusicdown: boolean = False);
begin

  if musicenabled = False then
    exit;


  sfxfile := PAnsiChar(soundfilez);

  sfxstream := BASS_StreamCreateFile(False, sfxfile, 0, 0, 0 or BASS_UNICODE);
  SystemMsg('Playing sound ' + soundfilez);

  if sfxstream <> 0 then
  begin


    BASS_ChannelPlay(sfxstream, False);
    BASS_ChannelSetAttribute(sfxstream, BASS_ATTRIB_VOL, 0.67);



  end
  else
  begin
    systemmsg('Error playing sound errorcode! ' + IntToStr(BASS_ErrorGetCode));
  end;
end;

procedure PlayMusic(soundfilez: string; playlist_index: integer;
  theposition: integer = 0);
begin

  soundfile := PAnsiChar(soundfilez);
  cursngfilename := soundfilez;
  musicstream := BASS_StreamCreateFile(False, soundfile, 0, 0, 0 or BASS_UNICODE);
  bpmstream := BASS_StreamCreateFile(False, soundfile, 0, 0, BASS_STREAM_DECODE or BASS_UNICODE);
  //musicstream := BASS_FX_TempoCreate(musicstream, BASS_SAMPLE_LOOP Or BASS_FX_FREESOURCE);

  artist := string(playlistdata[playlist_index].artist);
  title  := string(playlistdata[playlist_index].title);
  trackformat := string(playlistdata[playlist_index].format);
  album  := string(playlistdata[playlist_index].album);
  displayedsoundpath := extractfiledir(soundfilez);
  artist := stringreplace(artist, #0, '', [rfReplaceAll]);
  title  := stringreplace(title, #0, '', [rfReplaceAll]);

  SystemMsg('Playing tune ' + artist + ' - ' + title + ' (' +
    extractfilename(soundfilez) + ')');

  if musicstream <> 0 then
  begin
    duration := trunc(BASS_ChannelBytes2Seconds(musicstream,
      BASS_ChannelGetLength(musicstream, BASS_POS_BYTE)));
    // BASS_FX_BPM_CallbackSet(bpmstream, @GetBPM_Callback, 5, 0, 0, 0);

    BASS_ChannelPlay(musicstream, False);
    if theposition > 0 then
      BASS_ChannelSetPosition(musicstream, BASS_ChannelSeconds2Bytes(
        musicstream, theposition), BASS_POS_BYTE);


    BASS_ChannelSetAttribute(musicstream, BASS_ATTRIB_VOL, 0.60);
  end
  else
  begin
    duration := 0;
    systemmsg('Error playing music file! ' + IntToStr(BASS_ErrorGetCode));
  end;
end;

procedure ReadMusicFile(filename: string; var playlistdata: PlayListEntry);
var
  LArtist, LTitle, LAlbum, LTrackFormat: string;
  LDuration: integer;
  LMpegTemp: TMPEGaudio;
  LFlacTemp: TFLACfile;
  LVorbisTemp: TVorbisIn;
  LId3tag: Tid3v2;
  FileExt: string;
begin
  LArtist := 'Unknown Artist';
  LTitle  := 'Unknown Title';
  LAlbum := '';
  LTrackFormat := '';
  LDuration := 0;

  FileExt := LowerCase(ExtractFileExt(filename));

  if FileExt = '.flac' then
  begin
    LFlacTemp := TFLACfile.Create;
    try
      LFlacTemp.ReadFromFile(filename);
      LArtist := string(LFlacTemp.Artist);
      LTrackFormat := IntToStr(LFlacTemp.SampleRate) + 'hz ' +
                      IntToStr(LFlacTemp.BitsPerSample) + 'bit ' +
                      IntToStr(LFlacTemp.Bitrate) + 'kbps ' +
                      string(LFlacTemp.ChannelMode);
      LTitle := string(LFlacTemp.Title);
      LDuration := trunc(LFlacTemp.duration);
      LAlbum := string(LFlacTemp.Album);
    finally
      LFlacTemp.Free;
    end;
  end
  else if FileExt = '.ogg' then
  begin
    LVorbisTemp := TVorbisIn.Create(nil);
    try
      LVorbisTemp.FileName := filename;
      LArtist := LVorbisTemp.Comments.Values['ARTIST'];
      LTitle  := LVorbisTemp.comments.Values['TITLE'];
      LDuration := LVorbisTemp.Time;
      LAlbum  := LVorbisTemp.Comments.values['ALBUM'];
      LTrackFormat := IntToStr(LVorbisTemp.SampleRate) + 'hz ' +
                      IntToStr(LVorbisTemp.NominalBitrate) + 'kbps';
    finally
      LVorbisTemp.Free;
    end;
  end
  else if FileExt = '.mp3' then
  begin
    LMpegTemp := nil;
    LId3tag := nil;
    try
      LMpegTemp := TMPEGaudio.Create;
      LId3tag := TID3v2.Create;
      LMpegTemp.ReadFromFile(filename);
      LId3tag.ReadFromFile(filename);
      LArtist := LId3tag.Artist;
      LTitle  := LId3tag.Title;
      LAlbum  := LId3tag.Album;

      LDuration := trunc(LMpegTemp.Duration);
      if LMpegTemp.VBR.Found then
        LTrackFormat := IntToStr(LMpegTemp.SampleRate) + 'hz ' +
                        IntToStr(LMpegTemp.BitRate) + 'kbps VBR ' +
                        LMpegTemp.ChannelMode
      else
        LTrackFormat := IntToStr(LMpegTemp.SampleRate) + 'hz ' +
                        IntToStr(LMpegTemp.BitRate) + 'kbps ' +
                        LMpegTemp.ChannelMode;

      if (LArtist = '') and (LTitle = '') then
      begin
        LArtist := LMpegTemp.ID3v1.Artist;
        LTitle  := LMpegTemp.ID3v1.Title;
        LAlbum  := LMpegTemp.ID3v1.Album;
      end;
    finally
      if Assigned(LMpegTemp) then
        LMpegTemp.Free;
      if Assigned(LId3tag) then
        LId3tag.Free;
    end;
  end;

  playlistdata.index  := numplaylistentries;
  playlistdata.artist := AnsiString(LArtist);
  playlistdata.album  := AnsiString(LAlbum);
  playlistdata.title  := AnsiString(LTitle);
  playlistdata.format := AnsiString(LTrackFormat);
  playlistdata.filename := AnsiString(filename);
  playlistdata.duration := LDuration;
end;


procedure InitPlayList(const dir: string; force_rebuild: boolean);
var
  i, j: integer;
  curdir: string;
  actualfound, numfilesfoundbefore, numfilesfoundafter: integer;
  pathcnt: integer;
  FileMasks: TStringList;
begin
  application.ProcessMessages;
  playlist := TStringList.Create;
  FileMasks := TStringList.Create;
  try
    FileMasks.Add('*.mp3');
    FileMasks.Add('*.ogg');
    FileMasks.Add('*.flac');

    SystemMsg('Initializing playlist - forced_rebuild=' + BoolToStr(force_rebuild, True));
    if (not FileExists('.\playlist.dat')) or (force_rebuild) then
    begin
      pathcnt := WordCount(dir, [';']);
      for i := 1 to pathcnt do
      begin
        curdir := Trim(Extractword(i, dir, [';']));
        if curdir = '' then continue;

        if Assigned(thestdlabel) then
        begin
          thestdlabel.Caption := 'Processing path ' + curdir;
          application.ProcessMessages;
        end;

        numfilesfoundbefore := playlist.Count;

        for j := 0 to FileMasks.Count - 1 do
        begin
          SystemMsg('Searching for ' + FileMasks[j] + ' files in ' + curdir);
          AdvBuildFileList(curdir + '\' + FileMasks[j], faAnyFile, playlist, amAny, [flRecursive, flFullNames]);
        end;

        numfilesfoundafter := playlist.Count;
        actualfound := numfilesfoundafter - numfilesfoundbefore;
        systemmsg('Files found in this dir ' + IntToStr(actualfound));

        if Assigned(thestdlabel) then
        begin
          thestdlabel.Caption := 'Processing path ' + curdir + ', files found: ' + IntToStr(actualfound);
          application.ProcessMessages;
        end;
      end;

      numplaylistentries := playlist.Count;
      setlength(playlistdata, playlist.Count);
      SystemMsg('playlist size: ' + IntToStr(playlist.Count));
      if Assigned(theprogressindicator) then
        theprogressindicator.MaxValue := playlist.Count;

      for i := 0 to playlist.Count - 1 do
      begin
        if Assigned(theprogressindicator) then
          theprogressindicator.Value := i;

        if Assigned(theprogresscaption) then
          theprogresscaption.Caption := format('Initializing playlist %d / %d', [i + 1, playlist.Count]);
        if Assigned(thestdlabel) then
          thestdlabel.Caption := format('Initializing playlist %d / %d', [i + 1, playlist.Count]);

        new(playlistdata[i]);
        ReadMusicFile(playlist[i], playlistdata[i]^);

        application.ProcessMessages;
      end;

      if Assigned(thestdlabel) then
        thestdlabel.Caption := 'Saving playlist..';

      SavePLaylist;

      if Assigned(thestdlabel) then
        thestdlabel.Caption := 'All done';
    end
    else
    begin
      LoadPlayList;
    end;
  finally
    FileMasks.Free;
  end;
end;


procedure FadeMusicForSFX;
begin
  BASS_ChannelSlideAttribute(musicstream, BASS_ATTRIB_VOL, 0.15, 400);
  while bass_channelissliding(musicstream, BASS_ATTRIB_VOL) = True do
  begin
    application.ProcessMessages;
  end;

end;

procedure FadeMusicFromSFX;
begin
  BASS_ChannelSetAttribute(musicstream, BASS_ATTRIB_VOL, 0.15);
  BASS_ChannelSlideAttribute(musicstream, BASS_ATTRIB_VOL, 1.0, 400);

  while bass_channelissliding(musicstream, BASS_ATTRIB_VOL) = True do
  begin
    application.ProcessMessages;
  end;

end;

procedure FadeMusicIn;

begin
  BASS_ChannelSetAttribute(musicstream, BASS_ATTRIB_VOL, 0);
  BASS_ChannelSlideAttribute(musicstream, BASS_ATTRIB_VOL, 1.0, 2000);

  while bass_channelissliding(musicstream, BASS_ATTRIB_VOL) = True do
  begin
    application.ProcessMessages;
  end;

end;

procedure FadeMusicOut;

begin
if musicenabled=false then exit;

  BASS_ChannelSlideAttribute(musicstream, BASS_ATTRIB_VOL, 0.0, 2000);
  while bass_channelissliding(musicstream, BASS_ATTRIB_VOL) = True do
  begin
    application.ProcessMessages;
  end;

end;

procedure QueueMusic;
var
  x: integer;
  f: TStrings;
begin
  if playlist.Count > 0 then
  begin
    x := random(playlist.Count);
    PlayMusic(playlist[x], x);

  end;

end;

procedure InitSound(handle: HWND);
var
  major, minor: integer;
  plugininfo: PBASS_PLUGININFO;

  t: integer;
  bass_info: BASS_DEVICEINFO;
begin
  if Load_BASSDLL(extractfiledir(ParamStr(0)) + '\bass.dll') = True then
  begin
    Major := Hiword(BASS_GetVersion);
    Minor := Loword(BASS_GetVersion);
    SystemMsg(format('Bass Version: %s', [BASSVERSIONTEXT]));
    BASS_GetDeviceInfo(1, bass_info);

    if BASS_Init(-1, 44100, 0, handle, nil) = True then
    begin
      SystemMsg(' ... Init successful!');
    end
    else
    begin
      SystemMsg(' ... Init failed! Error code: ' + IntToStr(BASS_ErrorGetCode));

    end;
    pluginhandle := BASS_PluginLoad(PAnsiChar(extractfiledir(ParamStr(0)) + '\bassflac.dll'), 0);
    plugininfo := Bass_plugingetinfo(pluginhandle);
    if plugininfo <> nil then
    begin
      SystemMSG('Flac Plugin loaded, supports:');
      for t := 0 to plugininfo.formatc - 1 do
      begin
        systemmsg('name: ' + string(plugininfo.formats[t].Name));
        systemmsg('extensions: ' + string(plugininfo.formats[t].exts));

      end;

    end;

  end;
end;


end.

