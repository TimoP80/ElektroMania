unit DataManager;

interface

uses
  System.SysUtils,
  System.Classes,
  Xml.XMLDoc,
  GameStructures,
  TextDBMapping,         Vcl.Forms,
  EquipmentCategories,
  HardwareEquipment,
  HelpText,
  MusicReleaseTypes,
  ArtistRoles,
  Genres,
  PredefinedReleases,
  predefined_songs,
  PredefinedLivesets,
  RecordLabels,
  SoftwareEquipment,
  CompilationNames,
  ReleaseGeneratorStructures,
  countries,
  artistnames_random,
  ReleaseSchedules,
  RadioShows,
  songnames,
  MusicStores,
  SampleLibraries,
  artistpool_predefined,
  MusicSceneDB,
  SceneGroups;

type
  TDataManager = class
  private
    FEquipmentCategoryXML: TXMLDocument;
    FHardwareXML: TXMLDocument;
    FEditorSceneGroupsXML: TXMLDocument;
    FEditorSceneReleasesXML: TXMLDocument;
    FNamedatabaseXML: TXMLDocument;
    FSampleLibrariesXML: TXMLDocument;
    FPredefArtistXML: TXMLDocument;
    FMusicShopsXML: TXMLDocument;
    FCountryXML: TXMLDocument;
    FArtistRandomXML: TXMLDocument;
    FReleaseSchedulesXML: TXMLDocument;
    FRadioShowsXML: TXMLDocument;
    FSongNamesXML: TXMLDocument;
    FGenreXML: TXMLDocument;
    FReleasesXML: TXMLDocument;
    FPredefSongsXML: TXMLDocument;
    FLiveSetsXML: TXMLDocument;
    FRecordLabelsXML: TXMLDocument;
    FSoftwareEquipmentXML: TXMLDocument;
    FCompilationNamesXML: TXMLDocument;
    FReleaseTemplatesXML: TXMLDocument;
    FReleaseFormatsXML: TXMLDocument;
    class var FInstance: TDataManager;
    constructor Create;
  public
    class function GetInstance: TDataManager;
    destructor Destroy; override;
    procedure LoadInitialData(const AGamePath, AModPath: string);
  end;

implementation

uses  MainForm, SplashScreen, NameGenDatabase, DataCompiler,
  SongGeneratorDatabase, System.Threading;

{ TDataManager }

constructor TDataManager.Create;
begin
  // Initialize all XML documents
  FEquipmentCategoryXML := TXMLDocument.Create(nil);
  FHardwareXML := TXMLDocument.Create(nil);
  FEditorSceneGroupsXML := TXMLDocument.Create(nil);
  FEditorSceneReleasesXML := TXMLDocument.Create(nil);
  FNamedatabaseXML := TXMLDocument.Create(nil);
  FSampleLibrariesXML := TXMLDocument.Create(nil);
  FPredefArtistXML := TXMLDocument.Create(nil);
  FMusicShopsXML := TXMLDocument.Create(nil);
  FCountryXML := TXMLDocument.Create(nil);
  FArtistRandomXML := TXMLDocument.Create(nil);
  FReleaseSchedulesXML := TXMLDocument.Create(nil);
  FRadioShowsXML := TXMLDocument.Create(nil);
  FSongNamesXML := TXMLDocument.Create(nil);
  FGenreXML := TXMLDocument.Create(nil);
  FReleasesXML := TXMLDocument.Create(nil);
  FPredefSongsXML := TXMLDocument.Create(nil);
  FLiveSetsXML := TXMLDocument.Create(nil);
  FRecordLabelsXML := TXMLDocument.Create(nil);
  FSoftwareEquipmentXML := TXMLDocument.Create(nil);
  FCompilationNamesXML := TXMLDocument.Create(nil);
  FReleaseTemplatesXML := TXMLDocument.Create(nil);
  FReleaseFormatsXML := TXMLDocument.Create(nil);
end;

destructor TDataManager.Destroy;
begin
  // Free all XML documents
  FEquipmentCategoryXML.Free;
  FHardwareXML.Free;
  FEditorSceneGroupsXML.Free;
  FEditorSceneReleasesXML.Free;
  FNamedatabaseXML.Free;
  FSampleLibrariesXML.Free;
  FPredefArtistXML.Free;
  FMusicShopsXML.Free;
  FCountryXML.Free;
  FArtistRandomXML.Free;
  FReleaseSchedulesXML.Free;
  FRadioShowsXML.Free;
  FSongNamesXML.Free;
  FGenreXML.Free;
  FReleasesXML.Free;
  FPredefSongsXML.Free;
  FLiveSetsXML.Free;
  FRecordLabelsXML.Free;
  FSoftwareEquipmentXML.Free;
  FCompilationNamesXML.Free;
  FReleaseTemplatesXML.Free;
  FReleaseFormatsXML.Free;
  inherited;
end;

class function TDataManager.GetInstance: TDataManager;
begin
  if not Assigned(FInstance) then
    FInstance := TDataManager.Create;
  Result := FInstance;
end;

procedure TDataManager.LoadInitialData(const AGamePath, AModPath: string);
begin
  debug('--- TDataManager.LoadInitialData ENTER ---');
  debug('Mod path: ' + AModPath);
  textdbmappings := LoadTextDBMapping(AGamePath + '\Data\Mods\' +
    AModPath + '\XML\TextDBMapping.xml');
  //TThread.Synchronize(nil, procedure
  //  begin
  //    SplashForm.UpdateCaption('Loading XML data - Equipment Categories');
  //  end);
  FEquipmentCategoryXML.FileName :=
    AGamePath + '\Data\Mods\' + AModPath +
      '\Equipment\EquipmentCategories.xml';
  theequipmentcategories :=
    GetEquipmentCategoryDB(FEquipmentCategoryXML);

  //TThread.Synchronize(nil, procedure
  //  begin
  //    SplashForm.UpdateCaption('Loading XML data - Hardware');
  //  end);
  FHardwareXML.FileName :=
    AGamePath + '\Data\Mods\' + AModPath +
      '\Equipment\HardwareEquipment.xml';
  thehardwareequipment := GetEquipmentDB(FHardwareXML);

  //TThread.Synchronize(nil, procedure
  //  begin
  //    SplashForm.UpdateCaption('Loading XML data - Liveset/Mix Names');
  //  end);
  gamemixnames := LoadTextDB(AGamePath + '\Data\Mods\' + AModPath +
    '\TextDB\MixTitles.xml');

  //TThread.Synchronize(nil, procedure
  //  begin
  //    SplashForm.UpdateCaption('Loading XML data - Game Help Text');
  //  end);
  gamehelptext := LoadTextDB(AGamePath + '\Data\Mods\' + AModPath +
    '\TextDB\HelpText.xml');

  //TThread.Synchronize(nil, procedure
  //  begin
  //    SplashForm.UpdateCaption('Loading XML data - E-mail Text Data');
  //  end);
  gamemailtext := LoadTextDB(AGamePath + '\Data\Mods\' + AModPath +
    '\TextDB\EmailText.xml');

  //TThread.Synchronize(nil, procedure
  //  begin
  //    SplashForm.UpdateCaption('Loading XML data - World Event Text');
  //  end);
  gameworldevents := LoadTextDB(AGamePath + '\Data\Mods\' +
    AModPath + '\TextDB\WorldEventText.xml');

  //TThread.Synchronize(nil, procedure
  //  begin
  //    SplashForm.UpdateCaption('Loading XML data - Biography text data');
  //  end);
  biographyrandomtext :=
    LoadTextDB(AGamePath + '\Data\Mods\' + AModPath +
    '\TextDB\BiographyRandomText.xml');
  //TThread.Synchronize(nil, procedure
  //  begin
  //    SplashForm.UpdateCaption('Loading XML data - Master Game Text');
  //  end);
  gametext := LoadTextDB(AGamePath + '\Data\Mods\' + AModPath +
    '\TextDB\MasterGameText.xml');
  //TThread.Synchronize(nil, procedure
  //  begin
  //    SplashForm.UpdateCaption('Loading XML data - Song Name Generators');
  //  end);
  songnamegenerators :=
    LoadTextDB(AGamePath + '\Data\Mods\' + AModPath +
    '\TextDB\SongNameGenerators.xml');

  //TThread.Synchronize(nil, procedure
  //  begin
  //    SplashForm.UpdateCaption('Loading XML data - Artist remix titles');
  //  end);
  remixtitles := LoadTextDB(AGamePath + '\Data\Mods\' + AModPath +
    '\TextDB\RemixTitles.xml');

  //TThread.Synchronize(nil, procedure
  //  begin
  //    SplashForm.UpdateCaption('Loading XML data - Diary Entries');
  //  end);
  gamediaryentries := LoadTextDB(AGamePath + '\Data\Mods\' +
    AModPath + '\TextDB\PlayerActionDiaryEntries.xml');

  //TThread.Synchronize(nil, procedure
  //  begin
  //    SplashForm.UpdateCaption('Loading XML data - Year descriptions');
  //  end);
  yeardescriptions := LoadTextDB(AGamePath + '\Data\Mods\' +
    AModPath + '\TextDB\YearDescriptions.xml');

  //TThread.Synchronize(nil, procedure
  //  begin
  //    SplashForm.UpdateCaption('Loading XML data - Collaboration Aliases');
  //  end);
  collab_aliases := LoadTextDB(AGamePath + '\Data\Mods\' + AModPath +
    '\TextDB\JointAliases.xml');

  //TThread.Synchronize(nil, procedure
  //  begin
  //    SplashForm.UpdateCaption('Loading Scene XML data - ReleaseDB + Scenegroups');
  //  end);
  FEditorSceneGroupsXML.FileName :=
    AGamePath + '\Data\Mods\' + AModPath + '\XML\SceneGroups.xml';
  predefscenegroups := GetReleaseGroupDB(FEditorSceneGroupsXML);
  FEditorSceneReleasesXML.FileName :=
    AGamePath + '\Data\Mods\' + AModPath + '\XML\MusicSceneDB.xml';
  predefscenereleases := GetMusicSceneDB(FEditorSceneReleasesXML);

  //TThread.Synchronize(nil, procedure
  //  begin
  //    SplashForm.UpdateCaption('Loading XML data - Release Flavour Text');
  //  end);
  gamereleaseflavourtext :=
    LoadTextDB(AGamePath + '\Data\Mods\' + AModPath +
    '\TextDB\ReleaseFlavourText.xml');
  //TThread.Synchronize(nil, procedure
  //  begin
  //    SplashForm.UpdateCaption('Loading XML data - Name Generator Database');
  //  end);
  debug('loading namegendatabase... just a sec');
  FNamedatabaseXML.FileName :=
    AGamePath + '\Data\Mods\' + AModPath + '\XML\NameGenDataBase.xml';
  namegen := GetNameDatabase(FNamedatabaseXML);
  //TThread.Synchronize(nil, procedure
  //  begin
  //    SplashForm.UpdateCaption('Loading XML data - Sample libraries');
  //  end);
  debug('loading sample libraries... just a sec');
  FSampleLibrariesXML.FileName :=
    AGamePath + '\Data\Mods\' + AModPath + '\Equipment\SampleLibraries.xml';
  samplelibs := GetSampleLibraryDB(FSampleLibrariesXML);
  //CompileData;
  debug('loading binary name generator data...');
 // LoadData;
  //TThread.Synchronize(nil, procedure
  //  begin
  //    SplashForm.UpdateCaption('Loading XML data - Importable song data');
  //  end);
  dabase := LoadSongDatabase(AGamePath + '\Data\Mods\' + AModPath +
    '\XML\SongGeneratorDatabase.xml');
  //TThread.Synchronize(nil, procedure
  //  begin
  //    SplashForm.UpdateCaption('Loading XML data - Predefined Artist pool');
  //  end);
  debug('loading artist pool... just a sec');
  FPredefArtistXML.FileName :=
    AGamePath + '\Data\Mods\' + AModPath + '\XML\artistpool_predefined.xml';
  predefartists := GetPreDefinedArtists(FPredefArtistXML);
  debug('loading music stores...');
  //TThread.Synchronize(nil, procedure
  //  begin
  //    SplashForm.UpdateCaption('Loading XML data - Music Stores');
  //  end);
  FMusicShopsXML.filename :=
    AGamePath + '\Data\Mods\' + AModPath + '\MusicShops\MusicStores.xml';
  musicshopdata := GetMusicStoresDB(FMusicShopsXML);

  //TThread.Synchronize(nil, procedure
  //  begin
  //    SplashForm.UpdateCaption('Loading XML data - Countries');
  //  end);
  debug('loading countries...');
  FCountryXML.filename :=
    AGamePath + '\Data\Mods\' + AModPath + '\XML\countries.xml';
  debug('GetCountries()');
  country := GetCountries(FCountryXML);

  //TThread.Synchronize(nil, procedure
  //  begin
  //    SplashForm.UpdateCaption('Loading XML data - Random Artist Names');
  //  end);
  debug('loading random artist names...');
  FArtistRandomXML.FileName :=
    AGamePath + '\Data\Mods\' + AModPath + '\XML\artistnames_random.xml';
  debug('GetRandomArtistNames()');
  artistnames := GetRandomArtistNames(FArtistRandomXML);
  //TThread.Synchronize(nil, procedure
  //  begin
  //    SplashForm.UpdateCaption('Loading XML data - Random Song Names');
  //  end);

  debug('loading release schedules database...');
  FReleaseSchedulesXML.FileName :=
    AGamePath + '\Data\Mods\' + AModPath + '\XML\ReleaseSchedules.xml';
  thereleaseschedules := Getreleasescheduledb(FReleaseSchedulesXML);

  debug('loading radio shows database...');
  FRadioShowsXML.FileName :=
    AGamePath + '\Data\Mods\' + AModPath + '\XML\RadioShows.xml';
  theradioshows := Getradioshowdb(FRadioShowsXML);

  debug('loading random song names...');
  FSongNamesXML.FileName :=
    AGamePath + '\Data\Mods\' + AModPath + '\XML\songnames.xml';
  thesongnames := GetSongNames(FSongNamesXML);

  //TThread.Synchronize(nil, procedure
  //  begin
  //    SplashForm.UpdateCaption('Loading XML data - Genre settings');
  //  end);
  FGenreXML.filename :=
    AGamePath + '\Data\Mods\' + AModPath + '\XML\Genres.xml';
  genredata := GetGenrelist(FGenreXML);
  //TThread.Synchronize(nil, procedure
  //  begin
  //    SplashForm.UpdateCaption('Loading XML data - Release List');
  //  end);
  FReleasesXML.filename :=
    AGamePath + '\Data\Mods\' + AModPath + '\XML\PredefinedReleases.xml';
  predefreleases := GetReleaseDB(FReleasesXML);
  //TThread.Synchronize(nil, procedure
  //  begin
  //    SplashForm.UpdateCaption('Loading XML data - Song List');
  //  end);
  FPredefSongsXML.filename :=
    AGamePath + '\Data\Mods\' + AModPath + '\XML\predefined_songs.xml';
  predefsongs := GetPredefSongs(FPredefSongsXML);
  //TThread.Synchronize(nil, procedure
  //  begin
  //    SplashForm.UpdateCaption('Loading XML data - Predefined Livesets');
  //  end);
  FLiveSetsXML.filename :=
    AGamePath + '\Data\Mods\' + AModPath + '\XML\predefinedLiveSets.xml';
  predeflivesets := GetlivesetdB(FLiveSetsXML);
  //TThread.Synchronize(nil, procedure
  //  begin
  //    SplashForm.UpdateCaption('Loading XML data - Record Labels');
  //  end);
  FRecordLabelsXML.filename :=
    AGamePath + '\Data\Mods\' + AModPath + '\XML\RecordLabels.xml';
  PreDefRecordLabels := GetPredefRecordLabels(FRecordLabelsXML);
  //TThread.Synchronize(nil, procedure
  //  begin
  //    SplashForm.UpdateCaption('Loading XML data - Software');
  //  end);
  FSoftwareEquipmentXML.FileName :=
    AGamePath + '\Data\Mods\' + AModPath +
      '\Equipment\SoftwareEquipment.xml';
  thesoftware := GetSoftwareDB(FSoftwareEquipmentXML);

  //TThread.Synchronize(nil, procedure
  //  begin
  //    SplashForm.UpdateCaption('Loading XML data - Compilation Names');
  //  end);
  FCompilationNamesXML.filename :=
    AGamePath + '\Data\Mods\' + AModPath + '\XML\CompilationNames.xml';
  thecompilationnames := GetCompilationNames(FCompilationNamesXML);
  //TThread.Synchronize(nil, procedure
  //  begin
  //    SplashForm.UpdateCaption('Loading XML data - Release Generator Structures');
  //  end);
  FReleaseTemplatesXML.FileName :=
    AGamePath + ansistring('\Data\Mods\') + AModPath +
      ansistring('\XML\ReleaseGeneratorStructures.xml');
  releasetemplates := GetStructureDB(FReleaseTemplatesXML);

  //TThread.Synchronize(nil, procedure
  //  begin
  //    SplashForm.UpdateCaption('Loading XML data - Release Types');
  //  end);
  FReleaseFormatsXML.FileName :=
    AGamePath + '\Data\Mods\' + AModPath + '\XML\MusicReleaseTypes.xml';
  releasetypes := GetReleaseFormats(FReleaseFormatsXML);
  //TThread.Synchronize(nil, procedure
  //  begin
  //    SplashForm.UpdateCaption('Loading XML data - Artist Roles');
  //  end);
  Artist_Roles := LoadArtistRoleList(AGamePath + '\Data\Mods\' +
    AModPath + '\XML\ArtistRoles.xml');
  //TThread.Synchronize(nil, procedure
  //  begin
  //    SplashForm.UpdateCaption('Loading Binary data - song names');
  //  end);
  BIN_loadsongnames;
  debug('--- TDataManager.LoadInitialData EXIT ---');
end;

initialization
  TDataManager.FInstance := nil;

finalization
  if Assigned(TDataManager.FInstance) then
    TDataManager.FInstance.Free;

end.