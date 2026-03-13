unit Engine_GameLoadSave;

interface

uses Winapi.Windows, System.Classes, System.UITypes, System.SysUtils, SaveGameInfo, {MainForm,} Gamestructures,
  artistpool_predefined,
  GameEngineConfig, Engine_SQLiteFunctions, musicstores, GamePlayerEmail,
  PredefinedLivesets, PlayerDiary, Xml.xmldoc, predefinedreleases,
  disqlite3api, SceneGRoups, MusicSceneDB, predefined_songs,
  Engine_GameWorldSimulator, JclFileUtils,
  RecordLabels, vfsengine;

var
  gameinfo: IXMLSaveGameInfoDBType;
  savepacker: vfs_header_rec;
  f: file;

function GetSlotInfo(slot: integer;
  savegameinfoxml: TXMLDOcument): IXMLSaveGameInfoDBType;
procedure SaveGame(slot: integer; description: string; charband: string;
  charname: string; charcash: int64; gamedate: string;
  recordlabelxml, releasesxml, songsxml, artistsxml, savegameinfoxml,
  playerdiaryxml, playermailxml, musicstoresxml, sceneDBXML, scenegrpxml, gamelivesetsxml:
    TXMLDocument);

procedure ListSlots(itemstore: TStrings; xmldoc: TXMLDocument);
procedure LoadGame(slot: integer;
  recordlabelxml, releasesxml, songsxml, artistsxml, savegameinfoxml,
  playerdiaryxml, playermailxml, musicstoresxml, sceneDBXML, scenegrpxml,
    gamelivesetsxml: TXMLDocument);
function getslotcount: integer;

implementation
uses {SplashScreen,} Game_MSGDialog, {Game_WaitScreen, infoprev,} Vcl.Dialogs, XMLDataManager, Game.GlobalData;

{$I ..\Other\version.inc}


function GetSlotInfo(slot: integer;
  savegameinfoxml: TXMLDOcument): IXMLSaveGameInfoDBType;
var
  TempPath: string;
begin
  Result := nil;
  chdir(string(gamepath + '\data\mods\' + modpath + '\SaveGame'));
  TempPath := GetCurrentDir + '\Temp\';

  if ForceDirectories(TempPath) then
  begin
    openvfspackfile(f, savepacker, format('Slot%0.2d.sav', [slot]));
    open_from_vfs(f, savepacker, 'SaveGameInfo.xml', False, TempPath);
    if fileexists(TempPath + 'SaveGameInfo.xml') then
      savegameinfoxml.LoadFromFile(TempPath + 'SaveGameInfo.xml')
    else
      ShowMessage('can''t find file ' + TempPath + 'SaveGameInfo.xml from ' +
        getcurrentdir);
    Result := GetSaveGameInfoDB(savegameinfoxml);
    vfs_cleanup(savepacker);
    closevfshandle(f);
    DeleteFile(TempPath + 'SaveGameInfo.xml');

    RemoveDir(TempPath);
  end
  else
  begin
    MessageDlg('Failed to create temp directory for opening save file!',
      mtError, [mbOK], 0);
  end;

  chdir(string(gamepath));
end;

procedure ListSlots(itemstore: TStrings; xmldoc: TXMLDocument);

var
  t: TStrings;
  info: IXMLSaveGameInfoDBType;
  x: integer;
begin
  t := TStringList.Create;
  advbuildfilelist(string(gamepath + '\data\mods\' + modpath + '\SaveGame\Slot*.sav'),
    faAnyFile, t, amAny);
  itemstore.Clear;
  for x := 0 to t.Count - 1 do
  begin
    info := GetSlotInfo(x, xmldoc);
    if info <> nil then
    begin
      itemstore.Add(format('Slot %0.2d - %s', [x, info.GameDescription]));
    end;
  end;
  t.Free;
end;

function getslotcount: integer;

var
  t: TStrings;
begin
  t := TStringList.Create;
  advbuildfilelist(string(gamepath + '\data\mods\' + modpath + '\SaveGame\Slot*.sav'),
    faAnyFile, t, amAny);
  Result := t.Count;
  t.Free;
end;

function IsFileInUse(FileName: TFileName): boolean;
var
  HFileRes: HFILE;
begin
  Result := False;
  if not FileExists(FileName) then
    Exit;
  HFileRes := CreateFile(PChar(FileName), GENERIC_READ or GENERIC_WRITE,
    0, nil, OPEN_EXISTING, FILE_ATTRIBUTE_NORMAL, 0);
  Result := (HFileRes = INVALID_HANDLE_VALUE);
  if not Result then
    CloseHandle(HFileRes);
end;

procedure SaveGame(slot: integer; description: string; charband: string;
  charname: string; charcash: int64; gamedate: string;
  recordlabelxml, releasesxml, songsxml, artistsxml, savegameinfoxml,
  playerdiaryxml, playermailxml, musicstoresxml, sceneDBXML, scenegrpxml, gamelivesetsxml:
    TXMLDocument);
begin

  // EM_Splash.Show;
  // EM_Splash.DisplayNewSplash;
  //Form24.DisplayWaitScreen('Saving game (' + description + ')', True, False, False);
  chdir(string(gamepath + '\data\mods\' + modpath + '\SaveGame'));
  gameinfo := NewSaveGameInfoDB;
  gameinfo := GetSaveGameInfoDB(XMLManager.SaveGameInfoXML);
  gameinfo.Version := SAVEGAME_VERSION;
  gameinfo.GameDescription := description;
  gameinfo.CharacterName := charname;
  gameinfo.CharacterBand := charband;
  gameinfo.GameDate := gamedate;
  gameinfo.Cash := charcash;
  gameinfo.GameSavedDate := datetimetostr(now);
  // console_output := Form8.Memo1.Lines; // Commented out for test compatibility
  // em_splash.UpdateCaption('Saving data...');
  RecordLabelXML.SaveToFile('GameRecordLabels.xml');
  SongsXML.SaveToFile('GameSongs.xml');
  ReleasesXML.SaveToFile('GameReleases.xml');
  ArtistsXML.SaveToFile('GameArtists.xml');
  savegameinfoXML.SaveToFile('SaveGameInfo.xml');
  playerdiaryxml.savetofile('GamePlayerDiary.xml');
  playermailxml.savetofile('GamePlayerEmail.xml');
  musicstoresxml.savetofile('GameMusicStores.xml');
  sceneDBXML.SaveToFile('GameSceneReleases.xml');
  scenegrpxml.SaveToFile('GameSceneGroups.xml');
  gamelivesetsxml.SaveToFile('GameLivesets.xml');
  if Assigned(GameDebugLog) then
    GameDebugLog.SaveToFile('GameDebugLog.txt');
  WriteWorldEventData('WorldEvents.dat');
  WriteDelayedMailEvents('MailEvents.dat');
  saveplayerrecordcollection('PlayerRecordsDB.dat');
  SavePlayerTransactions('FinancialHistory.dat');
  saveplayercomputer('PlayerComputer.dat');
  SaveReviews('ReleaseReviews.dat');
  // em_splash.UpdateCaption('Compressing data...');
  createnewpackfile(f, savepacker, 'ElektroManiaGame', format('Slot%0.2d.sav',
    [slot]));
  add_file_to_vfs(savepacker, 'GameRecordLabels.xml');
  add_file_to_vfs(savepacker, 'GameSongs.xml');
  add_file_to_vfs(savepacker, 'GameReleases.xml');
  add_file_to_vfs(savepacker, 'GameArtists.xml');
  add_file_to_vfs(savepacker, 'SaveGameInfo.xml');
  add_file_to_vfs(savepacker, 'GamePlayerDiary.xml');
  add_file_to_vfs(savepacker, 'GamePlayerEmail.xml');
  add_file_to_vfs(savepacker, 'GameMusicStores.xml');
  add_file_to_vfs(savepacker, 'WorldEvents.dat');
  if FileExists('GameDebugLog.txt') then
    add_file_to_vfs(savepacker, 'GameDebugLog.txt');
  add_file_to_vfs(savepacker, 'MailEvents.dat');
  add_file_to_vfs(savepacker, 'PlayerRecordsDB.dat');
  add_file_to_vfs(savepacker, 'GameSceneReleases.xml');
  add_file_to_vfs(savepacker, 'GameSceneGroups.xml');
  add_file_to_vfs(savepacker, 'FinancialHistory.dat');
  add_file_to_vfs(savepacker, 'PlayerComputer.dat');
  add_file_to_vfs(savepacker, 'GameLivesets.xml');
  add_file_to_vfs(savepacker, 'ReleaseReviews.dat');
  add_file_to_vfs(savepacker, 'GameWorld.db3');

  // em_splash.UpdateCaption('Cleaning up temporary files...');
  savepacker.packdescription := AnsiString(description);
  writeheader(f, savepacker);
  closevfshandle(f);
  DeleteFile('GameRecordLabels.xml');
  DeleteFile('GameSongs.xml');
  DeleteFile('GameReleases.xml');
  DeleteFile('GameArtists.xml');
  DeleteFile('GamePlayerDiary.xml');
  DeleteFile('GamePlayerEmail.xml');
  DeleteFile('GameMusicStores.xml');
  DeleteFile('SaveGameInfo.xml');
  DeleteFile('WorldEvents.dat');
  if FileExists('GameDebugLog.txt') then
    DeleteFile('GameDebugLog.txt');
  DeleteFile('MailEvents.dat');
  DeleteFile('PlayerRecordsDB.dat');
  DeleteFile('GameSceneReleases.xml');
  DeleteFile('GameSceneGroups.xml');
  DeleteFile('FinancialHistory.dat');
  DeleteFile('GameLivesets.xml');
  DeleteFile('PlayerComputer.dat');
  if fileexists('ReleaseReviews.dat') then
      DeleteFile('ReleaseReviews.dat');

  // em_splash.UpdateCaption('Game saved!');
  // em_splash.hide;
  chdir(extractfiledir(ParamStr(0)));
  InitReleasesDatabase;

end;

procedure LoadGame(slot: integer;
  recordlabelxml, releasesxml, songsxml, artistsxml, savegameinfoxml,
  playerdiaryxml, playermailxml, musicstoresxml, sceneDBXML, scenegrpxml,
    gamelivesetsxml: TXMLDocument);
var
  playerind: integer;
  gameinfo: IXMLSaveGameInfoDBType;
begin
  if Assigned(GameDebugLog) then
    FreeAndNil(GameDebugLog);
  debug('Loading save game ... ');

  chdir(string(gamepath + '\data\mods\' + modpath + '\SaveGame'));
  // EM_Splash.Show;
  // EM_Splash.DisplayNewSplash;

  //  console_output := Form24.detaillog.Lines;
  if (CreateDir('Temp')) or (directoryexists('Temp')) then
  begin
    // EM_Splash.UpdateCaption('Decompressing data');
    openvfspackfile(f, savepacker, format('Slot%0.2d.sav', [slot]));
    debug('Open: SaveGameInfo');
    open_from_vfs(f, savepacker, 'SaveGameInfo.xml', True, 'Temp');
    debug('Open: GameRecordLabels');
    open_from_vfs(f, savepacker, 'GameRecordLabels.xml', True, 'Temp');
    debug('Open: GameSongs');
    open_from_vfs(f, savepacker, 'GameSongs.xml', True, 'Temp');
    debug('Open: GameReleases');
    open_from_vfs(f, savepacker, 'GameReleases.xml', True, 'Temp');
    debug('Open: GameArtists');
    open_from_vfs(f, savepacker, 'GameArtists.xml', True, 'Temp');
    debug('Open: GamePlayerDiary');
    open_from_vfs(f, savepacker, 'GamePlayerDiary.xml', True, 'Temp');
    debug('Open: GamePlayerEmail');
    open_from_vfs(f, savepacker, 'GamePlayerEmail.xml', True, 'Temp');
    debug('Open: GameMusicStores');
    open_from_vfs(f, savepacker, 'GameMusicStores.xml', True, 'Temp');
    debug('Open: WorldEvents');
    open_from_vfs(f, savepacker, 'WorldEvents.dat', True, 'Temp');
    debug('Open: MailEvents');
    open_from_vfs(f, savepacker, 'MailEvents.dat', True, 'Temp');
    debug('Open: PlayerRecordsDB');
    open_from_vfs(f, savepacker, 'PlayerRecordsDB.dat', True, 'Temp');
    debug('Open: SceneReleases');
    open_from_vfs(f, savepacker, 'GameSceneReleases.xml', True, 'Temp');
    debug('Open: SceneGroups');
    open_from_vfs(f, savepacker, 'GameSceneGroups.xml', True, 'Temp');
    if vfs_file_exists(savepacker, 'GameDebugLog.txt') then
    begin
      debug('Open: GameDebugLog.txt');
      open_from_vfs(f, savepacker, 'GameDebugLog.txt', True, 'Temp');
    end;
    if vfs_file_exists(savepacker, 'ReleaseReviews.dat') then
    begin
      debug('Open: ReleaseReviews');
      open_from_vfs(f, savepacker, 'ReleaseReviews.dat', True, 'Temp');
    end;

    if vfs_file_exists(savepacker, 'GameLivesets.xml') then
    begin
      debug('Open: GameLivesets');
      open_from_vfs(f, savepacker, 'GameLivesets.xml', True, 'Temp');
    end;
    if vfs_file_exists(savepacker, 'playercomputer.dat') then
    begin
      debug('Open: Player Computer');
      open_from_vfs(f, savepacker, 'playercomputer.dat', True, 'Temp');
    end;

    debug('Open: FinancialHistory');
    open_from_vfs(f, savepacker, 'FinancialHistory.dat', True, 'Temp');
    if vfs_file_exists(savepacker, 'GameWorld.db3') then
    begin
      debug('Extracting gameworld database from savegame');
      if fileexists('gameworld.db3') then
      begin
        if DeleteFile('Gameworld.db3') = true then
          debug('Successfully removed existing database.')
        else
          debug('Was not able to vittu delete old database.');
      end;
      open_from_vfs(f, savepacker, 'GameWorld.db3', True, 'Temp');
      if FileCopy('Temp\GameWorld.db3', 'GameWorld.db3',true) = true then
        debug('Successfully copied to the savegame dir')
      else
        debug('Error copying db');

    end
    else
      debug('Gameworld DB not found in savegame');

    open_from_vfs(f, savepacker, 'FinancialHistory.dat', True, 'Temp');

    if fileexists('Temp\SaveGameInfo.xml') then
    begin
      // EM_Splash.UpdateCaption('Loading decompressed data');
      debug('Loading unpacked XML data');
      // form24.updateprogress(0);
      //XMLManager.SaveGameInfoXML.LoadFromFile('Temp\SaveGameInfo.xml');
      gamelivesets := NewLiveSetDB;
      gameartists := NewPreDefinedArtists;
      gamerecordlabels := NewPredefRecordLabels;


      gamesongs := NewPredefsongs;
      gamelivesets := GetLiveSetDB(gamelivesetsxml);
      gamereleases := newreleasedb;
      gameinfo := NewSaveGameInfoDB;
      gameplayerdiary := NewPlayerDiaryDB;
      gameplayermail := newplayermessagedB;
      gamemusicshops := NewMusicStoresDB;
      gamescenegroups := NewReleaseGroupDB;
      gamescenereleases := NewMusicSceneDB;
      if fileexists('Temp\GameLivesets.xml') then
      begin
        gamelivesetsxml.loadfromfile('Temp\GameLivesets.xml');
       gamelivesets := GetLiveSetDB(gamelivesetsxml);
        end;

      if fileexists('Temp\PlayerComputer.dat') then
      begin
        debug('-- PlayerComputer.dat');
        Loadplayercomputer('Temp\PlayerComputer.dat');
      end;
      debug('-- SaveGameInfo.xml');
      savegameinfoXML.LoadFromFile('Temp\SaveGameInfo.xml');
      gameinfo := GetSaveGameInfoDB(savegameinfoxml);
      debug('-- GameRecordLabels.xml');
      RecordLabelXML.LoadFromFile('Temp\GameRecordLabels.xml');
      gamerecordlabels := GetPredefRecordLabels(RecordLabelXML);

       debug('Building record label index map ... ');
  buildrecordlabelindexmap(gamerecordlabels);
  buildrecordlabelindexmappredefined(predefrecordlabels);
  debug('Done!');
      debug('-- GameSongs.xml');
      SongsXML.LoadFromFile('Temp\GameSongs.xml');
      gamesongs := GetPreDefSongs(SongsXML);
      UIDIndexMap := builduidindexmap(gamesongs);
      debug('-- GameArtists.xml');
      ArtistsXML.LoadFromFile('Temp\GameArtists.xml');
      gameartists := GetPreDefinedArtists(artistsxml);
      debug('-- GameReleases.xml');
      ReleasesXML.LoadFromFile('Temp\GameReleases.xml');
      gamereleases := GetReleaseDB(ReleasesXML);
     debug('-- GamePlayerDiary.xml');
      playerdiaryxml.LoadFromFile('Temp\GamePlayerDiary.xml');
      gameplayerdiary := GetPlayerDiaryDB(playerdiaryxml);

      debug('-- GamePlayerEmail.xml');
      playermailxml.LoadFromFile('Temp\GamePlayerEmail.xml');
      gameplayermail := GetPlayerMessageDB(playermailxml);
      debug('-- GameMusicStores.xml');
      musicstoresxml.LoadFromFile('Temp\GameMusicStores.xml');
      gamemusicshops := GetMusicStoresDB(musicstoresxml);

      if FileExists('Temp\GameDebugLog.txt') then
      begin
        GameDebugLog := TStringList.Create;
        GameDebugLog.LoadFromFile('Temp\GameDebugLog.txt');
      end
      else
      begin
        GameDebugLog := TStringList.Create;
      end;

      debug('-- WorldEvents.dat');
      ReadWorldEventData('Temp\WorldEvents.dat');
      debug('-- MailEvents.dat');
      ReadDelayedMailEvents('Temp\MailEvents.dat');
      debug('-- FinancialHistory.dat');
      LoadPlayerTransactions('Temp\FinancialHistory.dat');
      UpdateReleaseCache(gamerecordlabels, gamereleases);
      UpdateArtistCache(gameartists);
      UpdateSongCache(gamesongs);
      debug('-- PlayerRecordsDB.dat');
      LoadPlayerRecordCollection('Temp\PlayerRecordsDB.dat');
      debug('-- GameSceneGroups.xml');
      scenegrpxml.LoadFromFile('Temp\GameSceneGroups.xml');
      gamescenegroups := GetReleaseGroupDB(scenegrpxml);

      if fileexists('Temp\ReleaseReviews.dat') then
      begin
      debug('-- ReleaseReviews.dat');
    LoadReviews('Temp\ReleaseReviews.dat');

      end;

      debug('-- GameSceneReleases.xml');
      sceneDBXML.LoadFromFile('Temp\GameSceneReleases.xml');

      if fileexists('GameWorld.db3') = True then
      begin

        debug('GameWorld database found, binding the SQLite engine to it');
        InitReleasesDatabase;
      end
      else if fileexists('GameWorld.db3') = False then
      begin
        debug('Creating releases SQLite database for website engine');
        InitReleasesDatabase;
        GenerateReleasesDatabase;
        populategamereleases;
        sqlite3_sleep(250);
        // Statement finalization now handled inside AddReleaseToDB
        debug('Done ...');
      end;
      gamescenereleases := GetMusicSceneDB(sceneDBXML);
      UpdateArtistCache(gameartists);
      playerind := GetArtistIndex(gameinfo.CharacterBand, gameartists);
      debug('Done!');

      if playerind <> -1 then
      begin
        SetPlayerBand(gameartists.Band[playerind],'');
        playerband.UseCustomNames := False;

        SetPlayer(gameartists.Band[playerind].Members.Artist[0],'');
        debug('Playerband: ' + playerband.Name);
        debug('Player: ' + player.firstname + ' ' + player.LastName);

      end;

      game_date := strtodate(gameinfo.GameDate);
      vfs_cleanup(savepacker);
      // EM_Splash.UpdateCaption('Cleaning up temporary files');
      DeleteFile('Temp\SaveGameInfo.xml');
      DeleteFile('Temp\GameReleases.xml');
      DeleteFile('Temp\GameArtists.xml');
      DeleteFile('Temp\GameSongs.xml');
      DeleteFile('Temp\GameRecordLabels.xml');
      DeleteFile('Temp\GamePlayerDiary.xml');
      DeleteFile('Temp\GamePlayerEmail.xml');
      DeleteFile('Temp\GameMusicStores.xml');
      if FileExists('Temp\GameDebugLog.txt') then
        DeleteFile('Temp\GameDebugLog.txt');
      DeleteFile('Temp\WorldEvents.dat');
      DeleteFile('Temp\MailEvents.dat');
      DeleteFile('Temp\PlayerRecordsDB.dat');
      DeleteFile('Temp\GameSceneReleases.xml');
      DeleteFile('Temp\GameSceneGroups.xml');
      DeleteFile('Temp\FinancialHistory.dat');
      if fileexists('Temp\ReleaseReviews.dat') then
      DeleteFile('Temp\ReleaseReviews.dat');
      if fileexists('Temp\GameLivesets.xml') then
      DeleteFile('Temp\GameLivesets.xml');
      DeleteFile('Temp\PlayerComputer.dat');
      if fileexists('Temp\Gameworld.db3') then
        DeleteFile('Temp\Gameworld.db3');
      RemoveDir('Temp');
      closevfshandle(f);
      // EM_Splash.UpdateCaption('Cleaning up temporary files');
      // em_splash.hide;
    end;

  end
  else
  begin
    MessageDlg('Failed to create temp directory for opening save file!',
      mtError, [mbOK], 0);
  end;
  chdir(extractfiledir(ParamStr(0)));

end;

end.

