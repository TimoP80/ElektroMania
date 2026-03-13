(*
  ElektroMania
  ------------

  A Music Business Simulation game, from artist's point of view.

  So far only the editor is almost done, the actual game development begins after editor functions are
  perfected to the max.

*)

// JCL_DEBUG_EXPERT_GENERATEJDBG ON
// JCL_DEBUG_EXPERT_INSERTJDBG ON
// JCL_DEBUG_EXPERT_DELETEMAPFILE ON
program ElektroMania;

uses
  Vcl.Dialogs,
  Vcl.Forms,
  Winapi.Windows,
  Xml.XMLDoc,
  System.SysUtils,
  Vcl.StdCtrls,
  {$IFDEF DEBUG}
  discogsapi,
  {$ENDIF }
  netradiocfg,
  System.UIConsts,
  dynamic_bass,
  System.Threading,
  System.classes,
  DataManager in 'DataManager.pas',
  MainForm in 'MainForm.pas' {Form1},
  GameStructures in 'GameStructures.pas',
  NameGenDatabase in 'NameGenDatabase.pas',
  countries in 'countries.pas',
  DataEditor in 'DataEditor.pas' {Form3},
  Genres in 'Genres.pas',
  SoundLib in 'SoundLib.pas',
  ArtistRoles in 'ArtistRoles.pas',
  EditChar in 'EditChar.pas' {EditCharForm},
  NameGenerator in 'NameGenerator.pas',
  FileIOFunctions in 'FileIOFunctions.pas',
  artistnames_random in 'artistnames_random.pas',
  MassAddWindow in 'MassAddWindow.pas' {Form5},
  SongGeneratorDatabase in 'SongGeneratorDatabase.pas',
  ArtistNameImportWindow in 'ArtistNameImportWindow.pas' {Form6},
  songnames in 'songnames.pas',
  SongNameImport in 'SongNameImport.pas' {Form7},
  MusicReleaseTypes in 'MusicReleaseTypes.pas',
  infoprev in 'infoprev.pas' {Form8},
  genresel in 'genresel.pas' {Form9},
  DataCompiler in 'DataCompiler.pas',
  MassImportSongNames in 'MassImportSongNames.pas' {Form10},
  ProgressBar in 'ProgressBar.pas' {Form11},
  PredefinedReleases in 'PredefinedReleases.pas',
  Collaborators in 'Collaborators.pas' {Form12},
  digitalformateditor in 'digitalformateditor.pas' {Form13},
  RelGenWizard in 'RelGenWizard.pas' {Form14},
  ReleaseGeneratorStructures in 'ReleaseGeneratorStructures.pas',
  Game_WebBrowserWindow in 'Game_WebBrowserWindow.pas' {WebBrowserwnd},
  BioEditor in 'BioEditor.pas' {Form16},
  customtracks in 'customtracks.pas' {Form17},
  ArtistComments in 'ArtistComments.pas' {Form18},
  predefined_songs in 'predefined_songs.pas',
  TrackImport in 'TrackImport.pas' {Form19},
  ContractEditor in 'ContractEditor.pas' {Form20},
  OpenPortrait in 'OpenPortrait.pas' {Form21},
  Game_CreateChar in 'Game_CreateChar.pas' {Form22},
  HelpText in 'HelpText.pas',
  TextDBMapping in 'TextDBMapping.pas',
  EquipmentCategories in 'EquipmentCategories.pas',
  HardwareEquipment in 'HardwareEquipment.pas',
  Game_DiaryActionEngine in 'Game_DiaryActionEngine.pas',
  Game_MSGDialog in 'Game_MSGDialog.pas' {Form23},
  Game_WaitScreen in 'Game_WaitScreen.pas' {Form24},
  FlavourTextGenerator in 'FlavourTextGenerator.pas',
  SoftwareEquipment in 'SoftwareEquipment.pas',
  GameEngineConfig in 'GameEngineConfig.pas',
  Game_CharBio_Gear in 'Game_CharBio_Gear.pas' {Form25},
  MusicStores in 'MusicStores.pas',
  SampleLibraries in 'SampleLibraries.pas',
  FolderViewer in 'FolderViewer.pas' {Form26},
  Game_ShowHardwareInfo in 'Game_ShowHardwareInfo.pas' {HardwareViewer},
  Game_BiographyGenerator in 'Game_BiographyGenerator.pas',
  Game_Videobenchmark in 'Game_Videobenchmark.pas' {Form27},
  ReleaseViewer in 'ReleaseViewer.pas' {Form28},
  Engine_GameLoadSave in 'Engine_GameLoadSave.pas',
  SaveGameInfo in 'SaveGameInfo.pas',
  Game_LoadScreen in 'Game_LoadScreen.pas' {Form29},
  Engine_FileSystemFunctions in 'Engine_FileSystemFunctions.pas',
  ArtistEquipmentEditor in 'ArtistEquipmentEditor.pas' {Form30},
  artistpool_predefined in 'artistpool_predefined.pas',
  MusicPlayerWindow in 'MusicPlayerWindow.pas' {Form31},
  Game_MusicChartsGenerator in 'Game_MusicChartsGenerator.pas',
  Engine_GameWorldSimulator in 'Engine_GameWorldSimulator.pas',
  PlayerDiary in 'PlayerDiary.pas',
  Game_SaveScreen in 'Game_SaveScreen.pas' {Form34},
  Game_CreateNewSong in 'Game_CreateNewSong.pas' {Form35},
  Game_ImageSelector in 'Game_ImageSelector.pas' {Form36},
  GamePlayerEmail in 'GamePlayerEmail.pas',
  Game_InviteArtist in 'Game_InviteArtist.pas' {Form37},
  Game_ContractWindow in 'Game_ContractWindow.pas' {Form38},
  PreferencesScreen in 'PreferencesScreen.pas' {Form39},
  Game_BuyMusic in 'Game_BuyMusic.pas' {Form40},
  Engine_Scenerator in 'Engine_Scenerator.pas',
  MusicSceneDB in 'MusicSceneDB.pas',
  GameDialogueEngine in 'GameDialogueEngine.pas',
  Game_CreateRelease in 'Game_CreateRelease.pas' {Form41},
  GroupMembers in 'GroupMembers.pas' {GroupMembersEditor},
  Game_LabelDiscography in 'Game_LabelDiscography.pas' {Form42},
  Game_DigitalDownloadProgress in 'Game_DigitalDownloadProgress.pas' {Form43},
  Game_MailViewer in 'Game_MailViewer.pas' {Form44},
  ChooseRecordLabelWindow in 'ChooseRecordLabelWindow.pas' {Form45},
  SceneGroups in 'SceneGroups.pas',
  EditorSceneRelViewer in 'EditorSceneRelViewer.pas' {Form46},
  SelectCountryCity in 'SelectCountryCity.pas' {choosecountry},
  PredefinedLivesets in 'PredefinedLivesets.pas',
  songlist in 'songlist.pas' {Form15},
  BlogPosts in 'BlogPosts.pas',
  BlogUsers in 'BlogUsers.pas',
  SplashScreen in 'SplashScreen.pas' {EM_Splash},
  VFSLoadImage in 'VFSLoadImage.pas' {Form4},
  Engine_ModManager in 'Engine_ModManager.pas',
  ModInfo in 'ModInfo.pas',
  Game_ModSelector in 'Game_ModSelector.pas' {ModSelector},
  Game_BuyHardwareSynths in 'Game_BuyHardwareSynths.pas' {BuyNewGear},
  Engine_HardwareCPUFunctions in 'Engine_HardwareCPUFunctions.pas',
  ComputerMemorySticksEditor in 'ComputerMemorySticksEditor.pas' {MemSlotEditor},
  EditHDChannels in 'EditHDChannels.pas' {HDChannelsEditor},
  Editor_DiscoGSArtistImport in 'Editor_DiscoGSArtistImport.pas' {DiscoGSImportForm},
  ProgressWindow in 'ProgressWindow.pas' {ProgFRM},
  Editor_PredefDiscography in 'Editor_PredefDiscography.pas' {PredefDiscographyEditor},
  Editor_DiscoGSReleaseImporter in 'Editor_DiscoGSReleaseImporter.pas' {DiscoGSReleaseImporter},
  Editor_DiscoGSSearchResults in 'Editor_DiscoGSSearchResults.pas' {SearchResults},
  Game_RecordLabelDiscography in 'Game_RecordLabelDiscography.pas' {LabelDiscography},
  XMLExportData in 'XMLExportData.pas',
  Editor_XMLDiscoGImport in 'Editor_XMLDiscoGImport.pas' {DiscoGImport},
  Editor_LabelPreGenDiscoGraphy in 'Editor_LabelPreGenDiscoGraphy.pas' {LabelDiscoGraphyEditor},
  DiscoGSXMLLoader in 'DiscoGSXMLLoader.pas' {EditorXMLLoader},
  DiscoGS_ArtistMassImporter in 'DiscoGS_ArtistMassImporter.pas' {DiscoGSMassImporter},
  Game_ComposeMessage in 'Game_ComposeMessage.pas' {GameComposeMessageForm},
  Game_ShowComputerInfo in 'Game_ShowComputerInfo.pas' {ComputerViewer},
  GR32_PNGFunctions in 'GR32_PNGFunctions.pas',
  Engine_SQLiteFunctions in 'Engine_SQLiteFunctions.pas',
  Engine_DebugMessages in 'Engine_DebugMessages.pas' {Engine_DebugWND},
  CompilationNames in 'CompilationNames.pas',
  DiscoGSResponse in 'DiscoGSResponse.pas',
  ReleaseSchedules in 'ReleaseSchedules.pas',
  Editor_ReleaseSchedule in 'Editor_ReleaseSchedule.pas' {RelSchedEditor},
  Engine_ReleaseScheduler in 'Engine_ReleaseScheduler.pas',
  Editor_GFXHelperFunctions in 'Editor_GFXHelperFunctions.pas',
  vfsengine in 'vfsengine.pas',
  Editor_MSGGroups in 'Editor_MSGGroups.pas' {MSGGroupsEditor},
  DBXLoader in 'DBXLoader.pas' {frmDBX},
  uHashedStringList in 'uHashedStringList.pas',
  Game_CPUOverclock in 'Game_CPUOverclock.pas' {OCInterface},
  RadioShows in 'RadioShows.pas',
  Editor_RadioShowSettings in 'Editor_RadioShowSettings.pas' {RadioShowSettings},
  Engine_RadioShowScheduler in 'Engine_RadioShowScheduler.pas',
  DiscoGSApiLocal in 'DiscoGSApiLocal.pas',
  Editor_CatalogExamples in 'Editor_CatalogExamples.pas' {catalogselector},
  Engine_Exceptions in 'Engine_Exceptions.pas' {ExceptionDialog},
  Editor_ImportPortraits in 'Editor_ImportPortraits.pas' {ImportPortraitsForm},
  GPT3GenericDialog in 'GPT3GenericDialog.pas' {GenericGPTApiDialog},
  RecordLabels in 'RecordLabels.pas',
  CPUDefinitions in 'CPUDefinitions.pas',
  GPUDefinitions in 'GPUDefinitions.pas',
  DiscoGSNewInporter in 'DiscoGSNewInporter.pas' {DiscoGSNewImporter},
  XMLDataManager in 'XMLDataManager.pas',
  ScriptingEngine in 'ScriptingEngine.pas' {ScriptEngine: TDataModule};

{$R *.res}

var
  trackindex: integer;
  perffreq64, perfstarttime64: int64;
  DataLoadingTask: ITask;
begin
  InitLog;
  debug('-- Start program --');
  Set8087CW($133F);
  FormatSettings.DecimalSeparator := '.';
  Application.Initialize;
  debug('-- InitLog --');
  if directoryexists(extractfiledir(ParamStr(0)) + '\Data\Temp') = False then
  begin
    debug('Creating temp folders..');
    mkdir(extractfiledir(ParamStr(0)) + '\Data\Temp');
    mkdir(extractfiledir(ParamStr(0)) + '\Data\Temp\DiscoGSImageTemp');
    debug('done');
  end;
  debug('-- InitConfig --');
  InitConfig;

  getmodpath;
  initgfxloader(GlobalGFX);
  initmodgfx;

  debug('-- Splash Screen --');
  with TEM_Splash.Create(nil) do
    try
      begin

        startoperationtimemeasurement(perfstarttime64, perffreq64);

        DisplayNewSplash;
        application.ProcessMessages;
        Show;
        application.ProcessMessages;

        if directoryexists(extractfiledir(ParamStr(0)) + '\Data\Temp') = False
          then
        begin
          createdir(extractfiledir(ParamStr(0)) + '\Data\Temp');
        end;

        Application.Title := 'ElektroMania';
        UpdateCaption('Initializing main form');

 UpdateCaption('INIT API');
 Initapi;
        GetConsolewindowvisible(consolewindow);
        if consolewindow = true then
          Engine_DebugWND := TEngine_DebugWND.Create(nil);

        updatecaption('Loading XML data');
        TDataManager.GetInstance.LoadInitialData(gamepath, modpath);

        debug('-- Form1 Create --');
        Application.CreateForm(TForm1, Form1);
  debug('-- Other forms will be created on demand --');

        UpdateCaption('Initializing sound system');
        InitSound(form1.Handle);
        InitPlayList(MusicPath, False);

        if musicenabled = True then
        begin
          if radiostreamingmode = True then
          begin
          end
          else
          begin
            trackindex := findplaylistentry(lastplayed);
            if trackindex = -1 then
              queuemusic
            else
              playmusic(lastplayed, trackindex, lastpos);
          end;
        end;

        updatetracklist;

        debug('Init record label index map...');
        InitializeRecordLabelIndexMap;

        form1.timer1.Enabled := True;
        if musicenabled = True then
        begin
          Application.CreateForm(TForm31, Form31);
          Form31.Show;
        end;

        getfirstrun;
        Decodingbpm(False, 0, 120);
      end;

    finally
      // Data loading is now handled synchronously before form creation,
      // so we wait for it inside the main try block.
      system_msg := nil;
      Free;
    end;
 // debug('discogs socket user agent == ' + httpsocket.request.UserAgent);


  debug('Startup finished --- ');

  endoperationtimemeasurement(perfstarttime64, perffreq64, ' => Boot time: ');
  debug('---------------------');
  // loadmoddata;
  ShowModWelcomepage;
  form1.Show;

  if firstrun = True then
  begin
    justloadedthegame := True;
    delayedplayback('.\Data\Sound\SFX\Speech_WelcomeToElektroMania.mp3', -1);
    delayedplayback('.\Data\Sound\SFX\Speech_Version.mp3', -1);
    delayedplayback('.\Data\Sound\SFX\Speech_BetaIntro1.mp3', -1);
    delayedplayback('.\Data\Sound\SFX\Speech_BetaIntro2.mp3', -1);
    delayedplayback('.\Data\Sound\SFX\Speech_BetaIntro3.mp3', -1);
    playsoundqueue;
    FadeMusicForSFX;

    setfirstrun(False);
  end;

  Application.Run;

  Engine_DebugWND.Free;
  debug('-- Stop program --');
end.

