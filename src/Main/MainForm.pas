unit MainForm;

interface

uses
  GraphicEx,
  Radioshows, Engine_modmanager, Winapi.Windows,
  PredefinedLivesets, Winapi.Messages,

  GamePlayerEmail,
  OllamaLib,
  RegistrationSystem, MusicSceneDB,
  Scenegroups,
  JclFileUtils,
  dynamic_bass,
  engine_filesystemfunctions,
  NameGenerator,
  PlayerDiary,
  Game_DiaryActionEngine,
  SoundLib,
  RecordLabels,
  songnames,
  SampleLibraries,
  equipmentcategories,
  hardwareequipment,
  releaseSchedules,
  helptext,
  System.SysUtils,
  CompilationNames,
  MusicReleaseTypes,
  TextDBMapping,
  SongGeneratorDatabase,
  artistnames_random,
  System.Variants,
  System.Classes,
  ArtistRoles,
  Vcl.Graphics,
  PredefinedReleases,
  SoftwareEquipment,
  GameEngineConfig,
  artistpool_predefined,
  predefined_songs,
  Vcl.Controls,
  Genres,
  Vcl.Forms,
  Vcl.Dialogs,
  Vcl.StdCtrls,
  Vcl.Menus,
  countries,
  Vcl.Imaging.pngimage,
  NameGenDatabase,
  Gamestructures,
  Xml.xmldom,
  MusicStores,
  Game_MSGDialog,
  ReleaseGeneratorStructures,
  Xml.XMLIntf,

  Gpt3GenericDialog, ImageGeneratorApi,
  Xml.XMLDoc,
  Engine_GameWorldSimulator,
  Vcl.ExtCtrls,
  Vcl.Imaging.jpeg,
  JvExControls,
  JvComponent,
  Vcl.OleCtrls,
  SHDocVw, dsawebbrowser, Xml.omnixmldom, XMLDataManager, Xml.Win.msxmldom,
  Game.GlobalData;

type
  TForm1 = class(TForm)
    MainMenu1: TMainMenu;
    spSkinButton1: TButton;
    spSkinButton2: TButton;
    selectmod: TButton;
    spSkinButton4: TButton;
    spSkinButton5: TButton;
    Timer1: TTimer;
    spSkinButton6: TButton;
   // spOpenSkinDialog1: TspOpenSkinDialog;
    spSkinXFormButton1: TButton;
    spSkinButton7: TButton;
    modinstaller: TButton;
    WebBrowser1: TWebBrowser;
    spSkinButton3: TButton;
    RecordLabelExport: TXMLDocument;

    procedure Button1Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure Button4Click(Sender: TObject);
    procedure spSkinButton2Click(Sender: TObject);
    procedure spSkinButton1Click(Sender: TObject);
    procedure spSkinButton5Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure Timer1Timer(Sender: TObject);
    procedure selectmodClick(Sender: TObject);
    procedure spSkinButton4Click(Sender: TObject);
    procedure spSkinButton6Click(Sender: TObject);
    procedure spSkinXFormButton1Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure spSkinButton7Click(Sender: TObject);
    procedure modinstallerClick(Sender: TObject);
    procedure spSkinButton3Click(Sender: TObject);
    procedure spSkinButton8Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

type
  delayedsound = record
    filename: string;
    interval: integer;
  end;

var
  Form1: TForm1;
  delayedsounds: array [0 .. 10] of delayedsound;
  delayedsoundcnt: integer;
  currentsnd: integer;
  

procedure delayedplayback(snd: string; delayms: integer);
procedure playsoundqueue;
procedure LoadEditor;

implementation

uses
  CreateChar, FormFactory, ImageGeneratorDialog,
  Engine_GameLoadSave,
  DataEditor,
  ProgressBar,
  Game_CreateChar,
  Game_CharBio_Gear, DateUtils, Game_LoadScreen, MusicPlayerWindow,
  Game_WaitScreen,
  PreferencesScreen, Game_ModSelector, Game_GameScreenMain;

{$R *.dfm}

procedure TForm1.Button1Click(Sender: TObject);
var
  s, t: integer;
var
  CreateCharForm: TForm2;
begin
  CreateCharForm := GetFormInstance(TForm2) as TForm2;
  CreateCharForm.ComboBox1.Clear;
  CreateCharForm.combobox5.Clear;
  for t := 0 to GenreData.Count - 1 do
    for s := 0 to GenreData.Genre[t].Count - 1 do
      CreateCharForm.combobox5.items.add(GenreData.Genre[t].Name + ' / ' +
        GenreData.Genre[t].subgenre[s].Name);
  CreateCharForm.ComboBox3.Clear;
  CreateCharForm.ComboBox4.Clear;
  for t := 0 to Artist_Roles.Count - 1 do
  begin
    CreateCharForm.ComboBox3.items.add(Artist_Roles.Role[t].Name);
    CreateCharForm.ComboBox4.items.add(Artist_Roles.Role[t].Name);
  end;

  for t := 0 to country.Count - 1 do
    CreateCharForm.ComboBox1.items.add(country.country[t].Name);

  CreateCharForm.showmodal;

end;

procedure TForm1.FormCreate(Sender: TObject);
var
  songgroup: IXMLSongNameGroupType;
  namegroup: IXMLNameGroupType;
  i, t: integer;
  templ: TStrings;
  skinitem: TCollectionItem;
  index_of: integer;
  datalist: TStrings;
begin
  datalist := Tstringlist.create;
  // Image2.Picture.LoadFromFile(extractfiledir(paramstr(0))+'\Data\GFX\Misc\mainformback.jpg');
  debug('Form1_CREATE!');
  Getmusicpath;
  GetStartYear;
  GetStartCash;
  GetMusicState;
  //getcurrentskin;
  GetRegUser;
  GetRegKey;
  GetMusicEnabled(musicenabled);
  GetHardwareSimulationData;
  GetOllamaModel;
  OllamaResponse := TOllamaLocalAPI.create('http://localhost:11434');
  debug('Ollama server is alive!');
  debug('Listing models...');
  modellist := Tstringlist.create;
  modellist.text := OllamaResponse.ListLocalModels.text;
  debug('Current model: ' + ollamamodel);
  // GetConsoleWindowVisible(consolewindow);
  // if consolewindow = True then
  // AllocConsole;


  // spSkinData1.SkinIndex := spskindata1.find
  // ThousandSeparator := ',';

  initreleasecache;
  initsongcache;

  //spSkinButton1.Show;

  // Manually maintained file!
  if not directoryexists(gamepath+'\Data\Temp') then
  CreateDir(gamepath+'\Data\Temp');
end;

procedure LoadEditor;
var
  t: integer;
begin
  if not Assigned(Form3) then
    Application.CreateForm(TForm3, Form3);
  debug('Updating song list...');
  form11.Show;
  application.ProcessMessages;
  form11.progressbar1.Max := 10;
  form11.progressbar1.Position := 0;
  form11.descr.Caption := 'Updating song list...';
  application.ProcessMessages;
  updatepredefsongs;
  UpdateNameDataBase;
  UpdateSongNameGenerators;
  form11.progressbar1.Position := 1;
  debug('Updating artists list...');
  form11.descr.Caption := 'Updating artists list...';
  application.ProcessMessages;
  updateartists;
  form11.progressbar1.Position := 2;
  debug('Updating Record labels...');
  form11.descr.Caption := 'Updating record labels...';
  application.ProcessMessages;
  debug('updating record label hash map..');
  BuildRecordLabelIndexMap(PreDefRecordLabels);
  UpdateRecordLabels;
  form11.progressbar1.Position := 3;
  debug('Updating genres...');
  form11.descr.Caption := 'Updating genres...';
  updategenres;
  application.ProcessMessages;
  form11.progressbar1.Position := 4;
  debug('Updating bands...');
  form11.descr.Caption := 'Updating bands...';
  application.ProcessMessages;
  UpdatePreDefBands;
  form11.progressbar1.Position := 5;
  debug('Updating countries...');
  form11.descr.Caption := 'Updating countries...';
  application.ProcessMessages;
  updatecountries;
  form11.progressbar1.Position := 6;
  debug('Updating releases...');
  form11.descr.Caption := 'Updating releases...';
  application.ProcessMessages;
  refreshreleases;
  form11.progressbar1.Position := 7;

  debug('Updating record label selectors...');
  form11.descr.Caption := 'Updating record label lists...';
  application.ProcessMessages;
  updaterecordlabellists;
  form3.firstnamesid.Clear;
  form3.lastnamesid.Clear;
  UpdateMusicShopList;
  form3.statesel.items.LoadFromFile
    (gamepath + '\Data\Mods\base\textdata\us_states.txt');
  form11.progressbar1.Position := 8;
  debug('Updating release types list...');
  form11.descr.Caption := 'Updating release types list...';
  application.ProcessMessages;
  UpdateRelTypeMasterList;
  debug('Updating text DB list...');
  UpdateTextDBList;
  debug('Updating name generator groups...');
  for t := 0 to namegrpcnt - 1 do
    if form3.firstnamesid.items.IndexOf(namegroups[t].lang_id) = -1 then
      form3.firstnamesid.items.add(namegroups[t].lang_id);
  for t := 0 to namegrpcnt - 1 do
    if form3.lastnamesid.items.IndexOf(namegroups[t].lang_id) = -1 then
      form3.lastnamesid.items.add(namegroups[t].lang_id);
  updatesamplelibs;
  debug('Updating release generator templates...');
  form11.progressbar1.Position := 9;
  form11.descr.Caption := 'Updating release generator templates...';
  application.ProcessMessages;
  debug('Updating Software DB list...');
  SWDB_UpdateMainList;
  RefreshRelGenTemplatesMain;
  form11.progressbar1.Position := 10;
  form11.Hide;
  debug('Updating Equipment DB category list...');
  EQDB_UpdateMainCategories;
  debug('Updating Hardware DB list...');
  listhwequipment;
  EQDB_UpdateManufacturerList;
  EQDB_UpdateDiaryActionEntries;
  Form1.Hide;
  debug('Refreshing compilation names');
  refreshcompilationnames;
  debug('Refreshing vocalist list');
  UpdateVocalistList;
  debug('Refreshing script list');
  RefreshScripts;
  debug('Refreshing scene group db');
  UpdateSceneGroups;
  UpdateSceneReleases;
  UpdateRemixTitleGenerators;
  RefreshVFSFolderList;
  ListMods;
  UpdateLiveSetTypes;
  UpdateLiveSets;
  form3.Show;

end;

procedure TForm1.Button4Click(Sender: TObject);
begin
  Form1.Close;
end;

procedure TForm1.spSkinButton2Click(Sender: TObject);
var
  secs, t: integer;
begin
  for t := 255 downto 0 do
  begin
    application.ProcessMessages;
    //spDynamicSkinForm1.AlphaBlendValue := t;
  end;

  DeInitGFXLoader;
  secs := trunc(BASS_ChannelBytes2Seconds(musicstream,
    BASS_ChannelGetPosition(musicstream, BASS_POS_BYTE)));
  lastpos := secs;
  if Assigned(Form31) then
    stationindex := Form31.radioslist.ItemIndex;

  FadeMusicOut;

  httpsocket.free;
  imgsocket.free;
  Form1.Close;

end;

procedure TForm1.spSkinButton3Click(Sender: TObject);
var
  theregkey: string;
var
  username: string;
begin
  if reguser = '' then
  begin
    username := InputBox('Enter username', 'Enter username: ', '');
    theregkey := GenerateRegistrationKey(username);
    SetRegKey(theregkey);
    SetRegUser(username);
    debug('Reg key = ' + theregkey);
    Clipboard.AsText := theregkey;
  end else
  begin
    showmessage('Already registered to '+reguser+', Key = '+regkey);

  end;

end;

procedure TForm1.spSkinButton1Click(Sender: TObject);
begin
  UpdateSongCache(predefsongs);
  UpdateReleaseCache(PreDefRecordLabels, predefreleases);
  game_date := now;
  updateartistcache(predefartists);
  LoadEditor;
end;

procedure TForm1.spSkinButton5Click(Sender: TObject);
var
  t: integer;
var
  CreateCharForm: TForm22;
  BioForm: TForm25;
begin
  CreateCharForm := GetFormInstance(TForm22) as TForm22;
  SkillPointsTotal := 200;
  SkillPointsLeft := SkillPointsTotal;
  CreateCharForm.mixing.Value := 0;
  CreateCharForm.stagepres.Value := 0;
  CreateCharForm.playing.Value := 0;
  CreateCharForm.hwskil.Value := 0;
  CreateCharForm.softwareskil.Value := 0;
  CreateCharForm.turntables.Value := 0;
  CreateCharForm.vocalskil.Value := 0;
  CreateCharForm.composing.Value := 0;
  CreateCharForm.businesskil.Value := 0;
  CreateCharForm.playerfn.text := '';
  CreateCharForm.playerln.text := '';
  CreateCharForm.playerhnd.text := '';
  CreateCharForm.playercountry.ItemIndex := -1;

  CreateCharForm.playercity.ItemIndex := -1;
  CreateCharForm.Playerbandname.text := '';
  CreateCharForm.skillpointsdisp.Caption := inttostr(SkillPointsTotal);
  CharCreator_UpdateCountries;
  CreateCharForm.startyearchooser.ItemIndex := CreateCharForm.startyearchooser.items.IndexOf
    (inttostr(startyear));
  CC_UpdateGenres;
  updateroles;

  Form1.Hide;
  CreateCharForm.showmodal;
  if CreateCharForm.modalresult = mrCancel then
  begin
    Form1.Show;
    exit;

  end;

  if CreateCharForm.modalresult = mrOk then
  begin
    BioForm := GetFormInstance(TForm25) as TForm25;
    // Show next screen -> Biography
    BioForm.Name.Caption := Player.FirstName + ' ' + Player.LastName;
    BioForm.age.Caption := inttostr(startyear - Player.BirthYear);
    BioForm.bandname.Caption := playerband.Name;
    BioForm.location.Caption := Player.city + ', ' + Player.country;
    BioForm.BirthYear.Caption := inttostr(Player.BirthYear);
    BioForm.gender.Caption := Player.gender;
    startcash := playerband.Cash;
    BioForm.thegenre.Caption := playerband.BandMainGenre + ' / ' +
      playerband.BandSubGenre;
    UpdateCost;
    BioForm.computercost.Caption := '0�';
    BioForm.hwsynthcost.Caption := '0�';
    BioForm.sequencercost.Caption := '0�';
    BioForm.slibcost.Caption := '0�';
    BioForm.selectedhardware.Clear;
    BioForm.selectedsoundlibs.Clear;
    PlayerTransactioncnt := 0;
    Game_EQDB_ListSequencers;
    Game_EQDB_ListSynths;
    Game_EQDB_ListSampleLibs;
    Game_EQDB_ListComputers;
    Game_EQDB_ListMiscGear;
    simstartdate := encodedateday(startyear - 1, 1);
    BioForm.spSkinDateEdit1.Date := simstartdate;
    BioForm.showmodal;
    // After biography -> ???
    game_date := encodedateday(startyear, 1);
    if BioForm.modalresult = mrOk then
    begin

      DisplayGameMessageAutoSize(GetStaticTextString(gametext, 'MSG_GAME_START'));

      CreateCharForm.initializeworld;
      playerband.BandBiographyText := '';
      if BioForm.spskinmemo1.text <> '' then
        playerband.BandBiographyText := BioForm.spskinmemo1.text;

      AddEntry_Player_Enter_Game;
      // SendMailToPlayer('Timo Pitk�nen', 'tpitkane@gmail.com',
      // 'Welcome to ElektroMania!', GetStaticTextString(gametext,
      // 'MSG_MAIL_WELCOMETOGAME'));
      DeInitReleasesDatabase;
      debug('Saving game');
      SaveGame(getslotcount, 'AutoSave_' + inttostr(getslotcount),
        playerband.Name, Player.FirstName + ' ' + Player.LastName,
        playerband.Cash, datetostr(game_date), XMLManager.GameRecordLabelsXML,
        XMLManager.GameReleasesXML, XMLManager.GameSongsXML, XMLManager.GameArtistsXML,
        XMLManager.SaveGameInfoXML, XMLManager.GamePlayerDiaryXML,
        XMLManager.GamePlayerEmailXML, XMLManager.GameMusicShopsXML,
        XMLManager.GameSceneReleasesXML, XMLManager.GameSceneGroupsXML,
        XMLManager.GameLivesetsXML);

      curmember := Player;
      UpdateMusicshopsList;
      UpdateReleaseCache(gamerecordlabels, gamereleases);
      game_updateplayerdata;
      UpdateGenreFilter;
      UpdateSongCache(gamesongs);

      Form1.Hide;
      (GetFormInstance(TForm33) as TForm33).WebBrowser1.Navigate
        (gamepath + '\Data\HTMLPages\Templates\worldnews_viewer\start.html');

      (GetFormInstance(TForm33) as TForm33).Show;
    end;

  end
  else
  begin
    Form1.Show;
  end;

end;

procedure TForm1.FormShow(Sender: TObject);
begin
  Timer1.Enabled := True;

  Form1.SetFocus;
end;

procedure TForm1.Timer1Timer(Sender: TObject);
begin
  if JustLoadedTheGame = True then
  begin
    DisplayGameMessageNonModal(GetStaticTextString(gametext, 'MSG_WELCOME'),
      'Welcome to ElektroMania');
    // form24.displaywaitscreen('debug stuff',true,true,true);
    // system_msg := form24.detaillog.lines;
    JustLoadedTheGame := False;
    // timer1.Enabled := False;
  end;
  if delayedsoundplay = True then
  begin
    systemmsg('playback(' + inttostr(currentsnd) + ') : interval=' +
      inttostr(delayedsounds[currentsnd].interval) + ' ms');
    if (currentsnd <= delayedsoundcnt - 1) then
    begin
      systemmsg('Triggered queue (' + inttostr(currentsnd) + '): ' +
        delayedsounds[currentsnd].filename);
      PlaySound(delayedsounds[currentsnd].filename, True);
      // Add a small overhead - for autodetectede length
      Timer1.interval := delayedsounds[currentsnd].interval + 500;
      Inc(currentsnd);
    end
    else
    begin
      systemmsg('last queue: ' + delayedsounds[currentsnd].filename);
      systemmsg('end of queue.');
      Timer1.Enabled := False;
      delayedsoundplay := False;
      FadeMusicFromSFX;
    end;

  end;

end;

procedure TForm1.selectmodClick(Sender: TObject);
var
  ModSelectorForm: TModSelector;
begin
  ModSelectorForm := GetFormInstance(TModSelector) as TModSelector;
  ModViewer_ListMods;
  ModSelectorForm.showmodal;
  if ModSelectorForm.modalresult = mrOk then

  begin
    modpath := chosenmod;
    LoadModData;
    ShowModWelcomePage;
  end;

end;

procedure playsoundqueue;
begin
  delayedsoundplay := True;
  Form1.Timer1.Enabled := True;
  Form1.Timer1.interval := delayedsounds[0].interval;
  currentsnd := 0;
end;

procedure delayedplayback(snd: string; delayms: integer);
begin
  delayedsounds[delayedsoundcnt].filename := snd;
  delayedsounds[delayedsoundcnt].interval := delayms;

  if delayms = -1 then
  begin
    delayedsounds[delayedsoundcnt].interval := getsoundlength(snd);

  end;

  systemmsg('Delay queue: ' + snd + ' ' +
    inttostr(delayedsounds[delayedsoundcnt].interval));
  Inc(delayedsoundcnt);
end;

procedure TForm1.spSkinButton4Click(Sender: TObject);
var
  songlist, releaselist: string;
var
  t: integer;
var
  LoadScreenForm: TForm29;
begin
  LoadScreenForm := GetFormInstance(TForm29) as TForm29;
  Mailcnt := 0;
  ListSlots(LoadScreenForm.spskinlistbox1.items, XMLManager.SaveGameInfoXML);
  LoadScreenForm.showmodal;
  if LoadScreenForm.modalresult = mrOk then
  begin
    PlaySound('.\Data\Sound\SFX\Speech_LoadingSavedGame.mp3', False);
    LoadGame(LoadScreenForm.spskinlistbox1.ItemIndex, XMLManager.GameRecordLabelsXML,
      XMLManager.GameReleasesXML, XMLManager.GameSongsXML, XMLManager.GameArtistsXML,
      XMLManager.SaveGameInfoXML, XMLManager.GamePlayerDiaryXML, XMLManager.GamePlayerEmailXML,
      XMLManager.GameMusicShopsXML, XMLManager.GameSceneReleasesXML,
      XMLManager.GameSceneGroupsXML, XMLManager.GameLivesetsXML);
    SwitchToRegularText;

    delayedsoundcnt := 0;
    // Form24.DisplayWaitScreen('debugging',true,true,true);
    // system_msg := form24.detaillog.lines;
    delayedplayback('.\Data\Sound\SFX\Speech_GameLoaded.mp3', 250);
    UpdateSongCache(gamesongs);

    playsoundqueue;
    // UpdateGenreList;
    game_updateplayerdata;

    // curmember := player;
    Game_UpdateSongList;
    UpdateMusicshopsList;
    ListWorldEvents;
    UpdateReleaseCache(gamerecordlabels, gamereleases);
    UpdateComputer;
    RefreshPlayerCollection;
    UpdateGenreFilter;
    updatelabels('');

    updateimage(Player);
    curmember := Player;
    (GetFormInstance(TForm33) as TForm33).WebBrowser1.Navigate
      (gamepath + '\Data\HTMLPages\Templates\worldnews_viewer\start.html');

    Form1.Hide;
    (GetFormInstance(TForm33) as TForm33).Show;
    // form32.gamedate.Caption := datetostr(game_date);
    // form32.showmodal;
  end;

end;

procedure TForm1.spSkinButton6Click(Sender: TObject);
begin

  /// spskindata1.ClearSkin;

 

end;

procedure TForm1.spSkinXFormButton1Click(Sender: TObject);
var
  PreferencesForm: TForm39;
begin
  PreferencesForm := GetFormInstance(TForm39) as TForm39;
  PreferencesForm.enablemusic.Checked := musicenabled;
  PreferencesForm.showdebugwnd.Checked := consolewindow;
  PreferencesForm.startyear.text := inttostr(startyear);
  PreferencesForm.startcashfld.text := inttostr(StartingCash);
  debug('recheck model list: ' + modellist.text);
  PreferencesForm.spskincombobox1.items.text := modellist.text;
  GetOllamaModel;
  PreferencesForm.spskincombobox1.ItemIndex := PreferencesForm.spskincombobox1.items.IndexOf
    (ollamamodel);
  PreferencesForm.showmodal;
  if PreferencesForm.modalresult = mrOk then
  begin

    musicenabled := PreferencesForm.enablemusic.Checked;
    consolewindow := PreferencesForm.showdebugwnd.Checked;
    ollamamodel := PreferencesForm.spskincombobox1.text;
    SetOllamaModel(PreferencesForm.spskincombobox1.text);
    SetMusicEnabled(musicenabled);
    SetConsoleWindowVisible(consolewindow);

    if musicenabled = False then
    begin
      if BASS_ChannelIsActive(musicstream) = BASS_ACTIVE_PLAYING then
      begin
        FadeMusicOut;
        BASS_ChannelStop(musicstream);
      end;
    end;

  end;

end;

procedure TForm1.FormClose(Sender: TObject; var Action: TCloseAction);
var
  lst: TStrings;
var
  l: integer;
begin
  lst := Tstringlist.create;
  AdvBuildFileList(gamepath + '\Data\temp\*.*', faanyfile, lst, amAny,
    [flFullNames, flRecursive]);
  if lst.Count > 0 then
  begin
    for l := 0 to lst.Count - 1 do
    begin
      if (extractfilename(lst[l]) <> '.') and (extractfilename(lst[l]) <> '..')
      then
      begin

        debug('TempCleanUp: ' + extractfilename(lst[l]));
        DeleteFile(lst[l]);
      end;
    end;
  end;
  removedir(gamepath + '\Data\DiscoGSImageTemp');
  removedir(gamepath + '\Data\Temp');
  lastplayed := cursngfilename;
  SetMusicState;
  playlist.free;
  debug('Quitting ElektroMania...');

end;

procedure TForm1.spSkinButton7Click(Sender: TObject);
begin
  SwitchToImageBox;
  SetLogoImage('GFX\Misc\logo2.jpg');
  DisplayGameMessageNonModal(GetStaticTextString(gametext, 'MSG_CREDITS'),
    'ElektroMania Credits');
end;

procedure TForm1.modinstallerClick(Sender: TObject);
begin
  DisplayGameMessageAutoSize
    ('Unfortunately this feature is not implemented yet.');
end;

procedure TForm1.spSkinButton8Click(Sender: TObject);
begin
  //ShowImageGeneratorDialog;
end;

procedure ShowImageGeneratorDialog;
var
  ImageGeneratorDialog: TImageGeneratorDialogForm;
begin
  ImageGeneratorDialog := TImageGeneratorDialogForm.Create(nil);
  try
    ImageGeneratorDialog.ShowModal;
  finally
    ImageGeneratorDialog.Free;
  end;
end;

end.
