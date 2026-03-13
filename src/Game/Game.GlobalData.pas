unit Game.GlobalData;

interface

uses
  Xml.XMLIntf, PredefinedReleases, RecordLabels, MusicStores, MusicSceneDB,
  artistpool_predefined, predefined_songs, GamePlayerEmail, PlayerDiary,
  CompilationNames, songnames, ReleaseGeneratorStructures,
  NameGenDatabase, PredefinedLivesets, countries, Genres,
  ArtistRoles, SongGeneratorDatabase, TextDBMapping, equipmentcategories,
  Scenegroups, artistnames_random, releaseSchedules, Radioshows,
  hardwareequipment, helptext, MusicReleaseTypes,
  GameEngineConfig, samplelibraries;

var
  game_date: TDateTime;
  Player: IXMLArtistType;
  PlayerBand: IXMLBandType;
  
  // XML Data Interfaces
  // XML Data Interfaces
  namegen: IXMLNameDataBaseType;

type
  TGameData = class(TInterfacedObject, IGameData)
  public
    function GetGameDate: TDateTime;
    function GetReleases: IXMLReleaseDBType;
    function GetRecordLabels: IXMLPreDefRecordLabelsType;
    function GetSongs: IXMLPreDefSongsType;
    function GetArtists: IXMLPreDefinedArtistsType;
    function GetPlayerMail: IXMLPlayerMessageDBType;
    function GetMusicShops: IXMLMusicStoresDBType;
    function GetSceneReleases: IXMLMusicSceneDBType;
    function GetSceneGroups: IXMLReleaseGroupDBType;
    function GetPlayer: IXMLArtistType;
  end;

var
  predefartists: IXMLPreDefinedArtistsType;
  predeflivesets: IXMLLiveSetDBType;
  country: IXMLCountriesType;
  GenreData: IXMLGenrelistType;
  Artist_Roles: IXMLArtistRoleListType;
  dabase: IXMLSongDataBaseType;
  textdbmappings: IXMLTextDBMappingType;
  theequipmentcategories: IXMLEquipmentCategoryDBType;
  thehardwareequipment: IXMLEquipmentDBType;
  thescenegrp: IXMLSceneGroupType;
  gamemixnames: IXMLTextDBType;
  gamehelptext: IXMLTextDBType;
  gamediaryentries: IXMLTextDBType;
  gameworldevents: IXMLTextDBType;
  songnamegenerators: IXMLTextDBType;
  gamereleaseflavourtext: IXMLTextDBType;
  biographyrandomtext: IXMLTextDBType;
  gamemailtext: IXMLTextDBType;
  remixtitles: IXMLTextDBType;
  gametext: IXMLTextDBType;
  collab_aliases: IXMLTextDBType;
  yeardescriptions: IXMLTextDBType;
  musicshopdata: IXMLMusicStoresDBType;
  thereleaseschedules: IXMLReleaseScheduleDBType;
  artistnames: IXMLRandomArtistNamesType;
  TheRadioShows: IXMLRadioShowDBType;
  gameartists: IXMLPreDefinedArtistsType;
  gamerecordlabels: IXMLPreDefRecordLabelsType;
  gamesongs: IXMLPreDefSongsType;
  gamereleases: IXMLReleaseDBType;
  gameplayerdiary: IXMLPlayerDiaryDBType;
  gameplayermail: IXMLPlayerMessageDBType;
  gamemusicshops: IXMLMusicStoresDBType;
  predefscenegroups: IXMLReleaseGroupDBType;
  predefscenereleases: IXMLMusicSceneDBType;
  gamescenegroups: IXMLReleaseGroupDBType;
  gamescenereleases: IXMLMusicSceneDBType;
  gamelivesets: IXMLLiveSetDBType;
  thecompilationnames: CompilationNames.IXMLCompilationNamesType;
  thesongnames: songnames.IXMLSongNamesType;
  samplelibs: IXMLSampleLibraryDBType;
  predefsongs: IXMLPreDefSongsType;
  PreDefRecordLabels: IXMLPreDefRecordLabelsType;
  predefreleases: PredefinedReleases.IXMLReleaseDBType;
  // thesoftware: IXMLSoftwareDBType;
  releasetypes: IXMLReleaseFormatsType;
  releasetemplates: IXMLStructureDBType;
  
  // Other globals
  JustLoadedTheGame: boolean;
  OllamaResponse: TOllamaLocalAPI;

  
implementation

{ TGameData }

function TGameData.GetArtists: IXMLPreDefinedArtistsType;
begin
  Result := gameartists; // gameartists is a global var in this unit
end;

function TGameData.GetGameDate: TDateTime;
begin
  Result := game_date;
end;

function TGameData.GetMusicShops: IXMLMusicStoresDBType;
begin
  Result := gamemusicshops;
end;

function TGameData.GetPlayer: IXMLArtistType;
begin
  Result := Player;
end;

function TGameData.GetPlayerMail: IXMLPlayerMessageDBType;
begin
  Result := gameplayermail;
end;

function TGameData.GetRecordLabels: IXMLPreDefRecordLabelsType;
begin
  Result := gamerecordlabels;
end;

function TGameData.GetReleases: IXMLReleaseDBType;
begin
  Result := gamereleases;
end;

function TGameData.GetSceneGroups: IXMLReleaseGroupDBType;
begin
  Result := gamescenegroups;
end;

function TGameData.GetSceneReleases: IXMLMusicSceneDBType;
begin
  Result := gamescenereleases;
end;

function TGameData.GetSongs: IXMLPreDefSongsType;
begin
  Result := gamesongs;
end;

procedure SetPlayer(const APlayer: IXMLArtistType; const ACaller: string);
begin
  Player := APlayer;
  // Debug(Format('Global Player object set by %s', [ACaller]));
end;

procedure SetPlayerBand(const APlayerBand: IXMLBandType; const ACaller: string);
begin
  PlayerBand := APlayerBand;
  // Debug(Format('Global PlayerBand object set by %s', [ACaller]));
end;

end.
