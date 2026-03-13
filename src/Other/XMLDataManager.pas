unit XMLDataManager;

interface

uses
  XMLDoc, Classes;

type
  TXMLDataManager = class
  private
    FGenreXML: TXMLDocument;
    FCountryXML: TXMLDocument;
    FPredefArtistXML: TXMLDocument;
    FArtistRandomXML: TXMLDocument;
    FSongNamesXML: TXMLDocument;
    FReleaseFormatsXML: TXMLDocument;
    FPredefSongsXML: TXMLDocument;
    FRecordLabelsXML: TXMLDocument;
    FReleasesXML: TXMLDocument;
    FReleaseTemplatesXML: TXMLDocument;
    FEquipmentCategoryXML: TXMLDocument;
    FHardwareXML: TXMLDocument;
    FCompilationNamesXML: TXMLDocument;
    FNameDatabaseXML: TXMLDocument;
    FSoftwareEquipmentXML: TXMLDocument;
    FMusicShopsXML: TXMLDocument;
    FSampleLibrariesXML: TXMLDocument;
    FSaveGameInfoXML: TXMLDocument;
    FGameArtistsXML: TXMLDocument;
    FGameRecordLabelsXML: TXMLDocument;
    FGameReleasesXML: TXMLDocument;
    FGameSongsXML: TXMLDocument;
    FGamePlayerDiaryXML: TXMLDocument;
    FGamePlayerEmailXML: TXMLDocument;
    FGameMusicShopsXML: TXMLDocument;
    FEditorSceneGroupsXML: TXMLDocument;
    FEditorSceneReleasesXML: TXMLDocument;
    FGameSceneGroupsXML: TXMLDocument;
    FGameSceneReleasesXML: TXMLDocument;
    FBlogCommentsXML: TXMLDocument;
    FLiveSetsXML: TXMLDocument;
    FGameLivesetsXML: TXMLDocument;
    FModInfoXML: TXMLDocument;
    FRecordLabelExportXML: TXMLDocument;
    FReleaseSchedulesXML: TXMLDocument;
    FRadioShowsXML: TXMLDocument;
    procedure LoadXMLData(const ADoc: TXMLDocument; const AFileName: string);
  public
    constructor Create;
    destructor Destroy; override;
    procedure LoadAllData(const ABasePath: string);

    property GenreXML: TXMLDocument read FGenreXML;
    property CountryXML: TXMLDocument read FCountryXML;
    property PredefArtistXML: TXMLDocument read FPredefArtistXML;
    property ArtistRandomXML: TXMLDocument read FArtistRandomXML;
    property SongNamesXML: TXMLDocument read FSongNamesXML;
    property ReleaseFormatsXML: TXMLDocument read FReleaseFormatsXML;
    property PredefSongsXML: TXMLDocument read FPredefSongsXML;
    property RecordLabelsXML: TXMLDocument read FRecordLabelsXML;
    property ReleasesXML: TXMLDocument read FReleasesXML;
    property ReleaseTemplatesXML: TXMLDocument read FReleaseTemplatesXML;
    property EquipmentCategoryXML: TXMLDocument read FEquipmentCategoryXML;
    property HardwareXML: TXMLDocument read FHardwareXML;
    property CompilationNamesXML: TXMLDocument read FCompilationNamesXML;
    property NameDatabaseXML: TXMLDocument read FNameDatabaseXML;
    property SoftwareEquipmentXML: TXMLDocument read FSoftwareEquipmentXML;
    property MusicShopsXML: TXMLDocument read FMusicShopsXML;
    property SampleLibrariesXML: TXMLDocument read FSampleLibrariesXML;
    property SaveGameInfoXML: TXMLDocument read FSaveGameInfoXML;
    property GameArtistsXML: TXMLDocument read FGameArtistsXML;
    property GameRecordLabelsXML: TXMLDocument read FGameRecordLabelsXML;
    property GameReleasesXML: TXMLDocument read FGameReleasesXML;
    property GameSongsXML: TXMLDocument read FGameSongsXML;
    property GamePlayerDiaryXML: TXMLDocument read FGamePlayerDiaryXML;
    property GamePlayerEmailXML: TXMLDocument read FGamePlayerEmailXML;
    property GameMusicShopsXML: TXMLDocument read FGameMusicShopsXML;
    property EditorSceneGroupsXML: TXMLDocument read FEditorSceneGroupsXML;
    property EditorSceneReleasesXML: TXMLDocument read FEditorSceneReleasesXML;
    property GameSceneGroupsXML: TXMLDocument read FGameSceneGroupsXML;
    property GameSceneReleasesXML: TXMLDocument read FGameSceneReleasesXML;
    property BlogCommentsXML: TXMLDocument read FBlogCommentsXML;
    property LiveSetsXML: TXMLDocument read FLiveSetsXML;
    property GameLivesetsXML: TXMLDocument read FGameLivesetsXML;
    property ModInfoXML: TXMLDocument read FModInfoXML;
    property RecordLabelExportXML: TXMLDocument read FRecordLabelExportXML;
    property ReleaseSchedulesXML: TXMLDocument read FReleaseSchedulesXML;
    property RadioShowsXML: TXMLDocument read FRadioShowsXML;
  end;

var
  XMLManager: TXMLDataManager;

implementation

uses SysUtils;

{ TXMLDataManager }

constructor TXMLDataManager.Create;
begin
  FGenreXML := TXMLDocument.Create(nil);
  FCountryXML := TXMLDocument.Create(nil);
  FPredefArtistXML := TXMLDocument.Create(nil);
  FArtistRandomXML := TXMLDocument.Create(nil);
  FSongNamesXML := TXMLDocument.Create(nil);
  FReleaseFormatsXML := TXMLDocument.Create(nil);
  FPredefSongsXML := TXMLDocument.Create(nil);
  FRecordLabelsXML := TXMLDocument.Create(nil);
  FReleasesXML := TXMLDocument.Create(nil);
  FReleaseTemplatesXML := TXMLDocument.Create(nil);
  FEquipmentCategoryXML := TXMLDocument.Create(nil);
  FHardwareXML := TXMLDocument.Create(nil);
  FCompilationNamesXML := TXMLDocument.Create(nil);
  FNameDatabaseXML := TXMLDocument.Create(nil);
  FSoftwareEquipmentXML := TXMLDocument.Create(nil);
  FMusicShopsXML := TXMLDocument.Create(nil);
  FSampleLibrariesXML := TXMLDocument.Create(nil);
  FSaveGameInfoXML := TXMLDocument.Create(nil);
  FGameArtistsXML := TXMLDocument.Create(nil);
  FGameRecordLabelsXML := TXMLDocument.Create(nil);
  FGameReleasesXML := TXMLDocument.Create(nil);
  FGameSongsXML := TXMLDocument.Create(nil);
  FGamePlayerDiaryXML := TXMLDocument.Create(nil);
  FGamePlayerEmailXML := TXMLDocument.Create(nil);
  FGameMusicShopsXML := TXMLDocument.Create(nil);
  FEditorSceneGroupsXML := TXMLDocument.Create(nil);
  FEditorSceneReleasesXML := TXMLDocument.Create(nil);
  FGameSceneGroupsXML := TXMLDocument.Create(nil);
  FGameSceneReleasesXML := TXMLDocument.Create(nil);
  FBlogCommentsXML := TXMLDocument.Create(nil);
  FLiveSetsXML := TXMLDocument.Create(nil);
  FGameLivesetsXML := TXMLDocument.Create(nil);
  FModInfoXML := TXMLDocument.Create(nil);
  FRecordLabelExportXML := TXMLDocument.Create(nil);
  FReleaseSchedulesXML := TXMLDocument.Create(nil);
  FRadioShowsXML := TXMLDocument.Create(nil);
end;

destructor TXMLDataManager.Destroy;
begin
  FGenreXML.Free;
  FCountryXML.Free;
  FPredefArtistXML.Free;
  FArtistRandomXML.Free;
  FSongNamesXML.Free;
  FReleaseFormatsXML.Free;
  FPredefSongsXML.Free;
  FRecordLabelsXML.Free;
  FReleasesXML.Free;
  FReleaseTemplatesXML.Free;
  FEquipmentCategoryXML.Free;
  FHardwareXML.Free;
  FCompilationNamesXML.Free;
  FNameDatabaseXML.Free;
  FSoftwareEquipmentXML.Free;
  FMusicShopsXML.Free;
  FSampleLibrariesXML.Free;
  FSaveGameInfoXML.Free;
  FGameArtistsXML.Free;
  FGameRecordLabelsXML.Free;
  FGameReleasesXML.Free;
  FGameSongsXML.Free;
  FGamePlayerDiaryXML.Free;
  FGamePlayerEmailXML.Free;
  FGameMusicShopsXML.Free;
  FEditorSceneGroupsXML.Free;
  FEditorSceneReleasesXML.Free;
  FGameSceneGroupsXML.Free;
  FGameSceneReleasesXML.Free;
  FBlogCommentsXML.Free;
  FLiveSetsXML.Free;
  FGameLivesetsXML.Free;
  FModInfoXML.Free;
  FRecordLabelExportXML.Free;
  FReleaseSchedulesXML.Free;
  FRadioShowsXML.Free;
  inherited;
end;

procedure TXMLDataManager.LoadAllData(const ABasePath: string);
begin
  LoadXMLData(FGenreXML, ABasePath + 'genres.xml');
  LoadXMLData(FCountryXML, ABasePath + 'countries.xml');
  LoadXMLData(FPredefArtistXML, ABasePath + 'predef_artists.xml');
  LoadXMLData(FArtistRandomXML, ABasePath + 'artistnames_random.xml');
  LoadXMLData(FSongNamesXML, ABasePath + 'songnames.xml');
  LoadXMLData(FReleaseFormatsXML, ABasePath + 'releaseformats.xml');
  LoadXMLData(FPredefSongsXML, ABasePath + 'predef_songs.xml');
  LoadXMLData(FRecordLabelsXML, ABasePath + 'recordlabels.xml');
  LoadXMLData(FReleasesXML, ABasePath + 'releases.xml');
  LoadXMLData(FReleaseTemplatesXML, ABasePath + 'releasetemplates.xml');
  LoadXMLData(FEquipmentCategoryXML, ABasePath + 'equipmentcategories.xml');
  LoadXMLData(FHardwareXML, ABasePath + 'hardware.xml');
  LoadXMLData(FCompilationNamesXML, ABasePath + 'compilationnames.xml');
  LoadXMLData(FNameDatabaseXML, ABasePath + 'namedatabase.xml');
  LoadXMLData(FSoftwareEquipmentXML, ABasePath + 'software.xml');
  LoadXMLData(FMusicShopsXML, ABasePath + 'musicshops.xml');
  LoadXMLData(FSampleLibrariesXML, ABasePath + 'samplelibraries.xml');
  LoadXMLData(FEditorSceneGroupsXML, ABasePath + 'scenegroups.xml');
  LoadXMLData(FEditorSceneReleasesXML, ABasePath + 'scenereleases.xml');
  LoadXMLData(FLiveSetsXML, ABasePath + 'livesets.xml');
  LoadXMLData(FReleaseSchedulesXML, ABasePath + 'releaseschedules.xml');
  LoadXMLData(FRadioShowsXML, ABasePath + 'radioshows.xml');
end;

procedure TXMLDataManager.LoadXMLData(const ADoc: TXMLDocument; const AFileName: string);
begin
  if FileExists(AFileName) then
  begin
    ADoc.LoadFromFile(AFileName);
    ADoc.Active := True;
  end;
end;

initialization
  XMLManager := TXMLDataManager.Create;

finalization
  XMLManager.Free;

end.