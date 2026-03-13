unit Engine_GameWorldSimulator;

(*
  #############################
  # Engine_GameWorldSimulator #
  #############################

  Game World Simulation functions
  -------------------------------

  This unit is the heart and soul of the game engine, making the world feel alive
  by checking for new artists, labels, releases etc. each time the user chooses to end their day.

  Also here should be some functions to generate new upcoming releases and so forth, possibly even
  completely new artists not defined in the editor.

  Fucking idiotic:
  Artists are NOT fucking tied to one label, they can release anywhere they damn well please
  so nigga please code this in.

  Gameworld Simulation ideas / To-Do List:

  - Responses to remix requests: Generic AND artist specific
  This is handled by AI so each time you send a remix request they can respond in a more
  dynamic manner.

  - Artist busy states to be switched around. So if an artist is busy, they will more likely refuse requests.

*)

interface

uses System.Classes, System.Generics.Collections, MusicStores,
  GamePlayerEmail, GameEngineConfig, NameGenerator,
  Radioshows, System.DateUtils, helptext, System.SysUtils,
  Engine_Filesystemfunctions, strutils_, compilationnames,
  Game_MSGDialog,
  System.Threading, GPTApiLibrary, Engine_SQLiteFunctions,
  Game_DiaryActionEngine, FileIOFunctions,
  GameStructures,
  musicscenedb, scenegroups, predefinedreleases,
  HardwareEquipment, Flavourtextgenerator, artistpool_predefined,
  PredefinedLivesets, recordlabels, predefined_songs;

const

  (*
    None (Regular Message)
    Remix Request
    Send Promo Release
    Collaboration Request
    Remix Submission

  *)

  MESSAGE_CONTEXT_REGULAR = 0;
  MESSAGE_CONTEXT_REQUESTREMIX = 1;
  MESSAGE_CONTEXT_PROMO_RELEASE = 2;
  MESSAGE_CONTEXT_COLLABORATION = 3;
  MESSAGE_CONTEXT_SUBMITREMIX = 4;

  EVENT_TYPE_NEW_RECORDLABEL = 1;
  EVENT_TYPE_NEW_ARTIST = 2;
  EVENT_TYPE_ARTIST_SIGNED = 3;
  EVENT_TYPE_NEW_RELEASE = 4;
  EVENT_TYPE_NEW_HARDWARE = 5;
  EVENT_TYPE_NEW_SOFTWARE = 6;
  EVENT_TYPE_UPCOMING_PARTY_EVENT = 7;
  EVENT_TYPE_RANDOM_NEWS = 8;
  EVENT_TYPE_NEW_MUSICSHOP = 9;
  EVENT_TYPE_MAKE_PLAYER_RELEASE = 10;
  EVENT_TYPE_COMP_NOTIFY = 11;
  EVENT_TYPE_DEMO_RECEIVED = 12;
  EVENT_TYPE_DEMO_EVALUATION = 13;
  EVENT_TYPE_DEMO_REJECT = 14;
  EVENT_TYPE_DEMO_ACCEPT = 15;
  EVENT_TYPE_SCENE_RELEASE = 16;
  EVENT_TYPE_STORE_RESTOCK_RELEASE = 17;
  EVENT_TYPE_STORE_CHECK_STOCKS = 18;
  EVENT_TYPE_WEEKLY_CHARTS = 19;
  EVENT_TYPE_LABEL_SWITCH_TO_DIGITAL = 20;
  EVENT_TYPE_PROCESS_MAIL_SENT_BY_PLAYER = 21;

  // Game world events are news events that are triggered on a certain day

  // For example we could add a new world event that notifies of an upcoming release
  // like 1, 2 or 3 weeks in advance

const
  userreviewtones: array [0 .. 12] of string = ('funny', 'negative', 'positive',
    'sarcastic', 'silly', 'extremely negative', 'extremely positive',
    'moderately negative', 'moderately positive', 'neutral', 'professional',
    'insightful', 'stupid');

const
  reviewtonescount = 13;

type
  TIntArray = array of integer;

type
  digitrack = record
    filename: ansistring;
    filesize: int64;
  end;

type
  TDigiTrackArray = array of digitrack;

const
  // money to player
  DIRECTION_FLAG_CREDIT = 1;
  // money from player
  DIRECTION_FLAG_DEBIT = 2;

type
  HardDrive = record
    model: ansistring;
    capacity: int64;
  end;

type
  memorybank = record
    meminstalled: Boolean;
    model: ansistring;
    memoryamount: int64;
  end;

type
  PlayerComputer = record
    ComputerPackagename: ansistring;
    CPUProto: ansistring;
    CPUSpeed: integer;
    CPUTurboClock: integer;
    GPUProto: ansistring;
    GPUIntf: ansistring;
    memorybanks: array of memorybank;
    memorybankcnt: integer;
    harddrives: array of HardDrive;
    harddrivecnt: integer;
    totalmemory: integer;
    operatingsystem: ansistring;
    OSPlatform: ansistring;
    memorytype: ansistring;
    cpusocket: ansistring;
  end;

type
  releasereview = record
    releaseuid: ansistring;
    releasetitle: string;
    reviewtext: string;
    reviewer: string;
  end;

type
  scenecache = record
    Name: string;
    is_proper_of_rls: Boolean;
    proper_rls_source: string;
    srcUID: string;
  end;

type
  FinancialTransfer = record
    transactiondate: TDateTime;
    description: ansistring;
    amount: extended;
    directionflag: integer;
    transactionsource: ansistring;
  end;

const
  PREGAME_EVENT_ARTISTPREDEFRELEASE = $2000;
  PREGAME_EVENT_LABELPREDEFRELEASE = $2001;
  PREGAME_EVENT_NEWLABEL = $2002;
  PREGAME_EVENT_LABELDEFUNCT = $2003;
  PREGAME_EVENT_CHECKRELEASES = $2004;
  PREGAME_EVENT_PROCESSWORLDEVENTS = $2005;
  PREGAME_EVENT_CHECKSCHEDULES = $2006;
  PREGAME_EVENT_CHECKRADIOSHOWS = $2007;

type
  PreGameEvent = record
    EventDate: TDateTime;
    Event_Type: integer;
    event_string_data: ansistring;
    event_data_type_info: ansistring;
    event_index_data1: integer;
    event_index_data2: integer;
  end;

type
  UserReleaseData = record
    title: string;
    reluid: string;
  end;

type
  ReleaseDBEntry = record
    release_code: ansistring;
    relindexpointer: integer;
    condition: integer;
    nodecay: Boolean;
    boughtdate: TDateTime;
    // Physical copies take a few days to arrive
    // Set a deliver day count for each music shop
    physicalcopyarrivaldate: TDateTime;
    physicalcopyarrived: Boolean;

    digitaltracks: TDigiTrackArray;
    digitrackcnt: integer;
    price: single;
    format: ansistring;
    store: ansistring;

    bitrate: integer;
  end;

type
  RecordCollectionDB = record
    releases: array of ^ReleaseDBEntry;
    owner: string; // Refer to band name for AI record collections
    rec_cnt: integer;
  end;

type
  TFileAttachment = record
    filename: ansistring;
    filesize: int64;
    content_type: ansistring;
    contents: ansistring;
  end;

type
  MailData = record
    triggerdate: TDateTime;
    from: ansistring;
    email: ansistring;
    // Song UID Reference
    songattachment: ansistring;

    // Release UID Reference
    releaseattachment: ansistring;

    fileattachments: array of TFileAttachment;
    fileattachmentcnt: integer;

    message_context: integer;

    mailto: ansistring;
    mailto_email: ansistring;
    subject: ansistring;
    msgtext: ansistring;
    processed: Boolean;
  end;

type
  TGenreSet = TDictionary<string, Boolean>; // Use a dictionary for fast lookup

type
  GameWorldEvent = record
    event_date: TDateTime;
    event_title: ansistring;
    processed: Boolean;
    Visible: Boolean;
    Event_Type: integer;
    index_data: integer;
    event_text: ansistring;
  end;

var
  MailEventData: array of ^MailData;
  Mailcnt: integer;
  PreGameEvents: array of PreGameEvent;
  PreGameEventCount: integer;
  scenecachedata: array of scenecache;
  scenecachesize: integer;
  GameWorldEventData: array of ^GameWorldEvent;
  GameWorldEventDataCNT: integer;
  PlayerTransactions: array of FinancialTransfer;
  PlayerTransactioncnt: integer;
  lastrelease: IXMLReleaseType;
  newscenerel: IXMLSceneReleaseType;
  playerrecordcol: RecordCollectionDB;
  airecordcollections: array of RecordCollectionDB;
  airecordcolcnt: integer;
  PlayerComputerConfig: PlayerComputer;
  msg: IXMLMessageType;
  GenreLookup: TGenreSet;
  genre_release_list: TIntArray;
  genre_rellist_size: integer;
  ownreleases_list: TIntArray;
  ownreleases_list_size: integer;
  // these will be saved later but for now
  // let's not save them just yet, just test the functions
  releasereviews: TArray<releasereview>;
  releasereviewcnt: integer;
  userreleases: array of UserReleaseData;
  userreleasecnt: integer;
  randomreleases: array of UserReleaseData;
  randomreleasecnt: integer;

procedure LoadPlayerComputer(filename: string);
procedure SavePlayerComputer(filename: string);

function TrackExistsInOtherCompilations(const trkname: string; self: integer;
  releasepool: IXMLReleaseDBType): Boolean;
procedure CollectSinglesGlobal(labelind: integer; var storage: TIntArray;
  var storagesize: integer; releasepool: IXMLReleaseDBType;
  recordlabelpool: IXMLPredefRecordLabelsType);
function TrackExistsInRelease(rel: IXMLReleaseType; const trkname: string;
  self: integer): Boolean;
procedure CheckLabelSchedules(date: string; pregamemode: Boolean = False);
function GetPlayCountForTrackRadioshow(uid: string; showid: string): integer;
function GetPlayCountForRelease(uid: string): integer;
function GetPlayCountForTrack(uid: string): integer;
procedure CollectSinglesForRadioshow(genres: IXMLValidGenresType;
  var storage: TIntArray; var storagesize: integer;
  releasepool: IXMLReleaseDBType; recordlabelpool: IXMLPredefRecordLabelsType);

procedure CollectSinglesForMix(genre: string; var storage: TIntArray;
  var storagesize: integer; releasepool: IXMLReleaseDBType;
  recordlabelpool: IXMLPredefRecordLabelsType);

procedure CollectSinglesByArtistRadioShow(artist: IXMLBandtype;
  genres: IXMLValidGenresType; var storage: TIntArray; var storagesize: integer;
  releasepool: IXMLReleaseDBType; recordlabelpool: IXMLPredefRecordLabelsType);

procedure CollectSinglesByArtist(artist: IXMLBandtype; genre: string;
  var storage: TIntArray; var storagesize: integer;
  releasepool: IXMLReleaseDBType; recordlabelpool: IXMLPredefRecordLabelsType);

procedure UpdateLabelPredefs(importedrecordlabel: IXMLRecordLabelType;
  src: IXMLRecordLabelType; startindex: integer);
function CreateDigitalReIssue(src: IXMLReleaseType; reldate: TDateTime;
  artistpool: IXMLPreDefinedArtistsType; releasepool: IXMLReleaseDBType;
  songpool: IXMLPreDefSongsType; labelpool: IXMLPredefRecordLabelsType;
  ReissueLabelname: string; newrelease: Boolean): IXMLReleaseType;
procedure ImportArtist(src: IXMLBandtype; dest: IXMLPreDefinedArtistsType);
procedure ImportNewLabel(src: IXMLRecordLabelType;
  dest: IXMLPredefRecordLabelsType; dateref: string);
function ContractExists(const contract: IXMLContractType;
  const reclabel: IXMLRecordLabelType): Boolean;
function GenerateReview(reviewtype: string; rel: IXMLReleaseType;
  reviewer: string): string;

  procedure LoadReviews (filename: string);
  procedure SaveReviews (filename: string);

  function LoadReleaseReviewsFromFile(const Filename: string): TArray<releasereview>;
procedure SaveReleaseReviewsToFile(const Filename: string; const Reviews: array of releasereview);


  function GetVolumeInSeries(artist: string; seriesname: string;
  refindex: integer): integer;
procedure Progress_Song(thesong: IXMLSongType);
procedure SimulatePlayerSongProgress;
procedure AddGameWorldEvent(event_date: TDateTime; event_title: string;
  Visible: Boolean; Event_Type: integer; index_data: integer;
  event_text: string);
function ListTStrings(strs: TStrings): string;
function GetNewArtistSignedText(contract: IXMLContractType;
  artist: IXMLBandtype; reclabel: IXMLRecordLabelType;
  timeref: TDateTime): string;
procedure SendMailToPlayer(from, email, subject, body: string;
  songattachment: string = '');
procedure CheckDelayedMailEvents(date: TDateTime);
procedure ImportSceneGroup(src: IXMLSceneGroupType;
  dest: IXMLReleaseGroupDBType);
procedure SendDelayedMailToPlayer(date: TDateTime; from: string; email: string;
  subject: string; msg: string; songattachment: string = '');
procedure SimulateMixesAndLivesets(dateref: TDateTime);
procedure ProcessUnreleasedTracksToLabel(dateref: TDateTime);

procedure GenerateUnreleasedTracks(dateref: TDateTime);
function CheckReleaseDistribution(src: IXMLReleaseType;
  dest: IXMLStoreType): Boolean;
procedure CheckAndAddNewArtistsForLabel(src: IXMLRecordLabelType;
  dest: IXMLRecordLabelType; dateref: string);
function ListTStringsNewLine(strs: TStrings): string;
procedure SimulateNewLabelArtists(date: string);
procedure ProcessWorldEventVisibility(date: TDateTime);
function ListTStringsOnlyCommas(strs: TStrings): string;
procedure ReadWorldEventData(fname: string);
procedure WriteWorldEventData(fname: string);
procedure GeneratePreStreetSceneEvent(index: integer; simulationdate: TDateTime;
  reldate: TDateTime);
procedure SimulateNewLabels(date: string);
procedure ReadDelayedMailEvents(fname: string);
procedure WriteDelayedMailEvents(fname: string);
procedure SimulateNewReleases(date: string);
procedure SavePlayerRecordCollection(fname: string);
procedure LoadPlayerRecordCollection(fname: string);
procedure ImportMusicStore(src: IXMLStoreType; dest: IXMLMusicStoresDBType);
function CheckAndStockRelease(src: IXMLReleaseType;
  dest: IXMLStoreType): Boolean;
procedure AddNewArtists(const dateref: string);
procedure PerformSceneSimulation(dateref: TDateTime);
procedure MakeRandomNews(dateoverride: TDateTime = 0);
function GenerateMix(artist: IXMLBandtype; dateref: TDateTime;
  nameoverride: string = ''; typeoverride: string = '';
  venuedataoverride: string = ''; lengthoverride: integer = -1;
  radioshowgenres: Boolean = False;
  radioshowgenredata: IXMLValidGenresType = nil): IXMLLiveSetType;
function SetReleaseDate(originaldate: TDateTime; rel: IXMLReleaseType): string;

procedure AddReleaseToPlayerCollection(release_code: string;
  relindexpointer: integer; condition: integer; nodecay: Boolean;
  boughtdate: TDateTime; price: single; format: string; store: string;
  bitrate: integer; shippingdate: TDateTime = 0);
function GetTrackListAI(rel: IXMLReleaseType): string;
function GetTrackList(rel: IXMLReleaseType): string;
procedure SimulateNewMusicShops(const date: string);
procedure SimulateLabelDeactivation(const date: string);
function IsValidGenreForShow(genre: string;
  genrelist: IXMLValidGenresType): Boolean;
function GetLabelResponseTextForRelease(remixesrequested: Boolean;
  recordlabel: IXMLRecordLabelType; Release: IXMLReleaseType): string;
function GetLabelNotificationTextAboutCompilation
  (recordlabel: IXMLRecordLabelType; Release: IXMLReleaseType): string;
procedure AddMoneyToPlayer(amount: int64; entity: string);
procedure CalculateReleaseSale(date: TDateTime; suppliedreleaseuid: string;
  theshop: IXMLStoreType; thestorerel: IXMLReleaseIDType);

procedure CollectLabelSinglesUnreleasedOnly(labelind: integer; reclabel: string;
  var storage: TIntArray; var storagesize: integer);
procedure GlobalCollectSinglesLabelOnly(labelind: integer; reclabel: string;
  var storage: TIntArray; var storagesize: integer;
  releasepool: IXMLReleaseDBType; recordlabelpool: IXMLPredefRecordLabelsType);
procedure ProcessAIScriptSimulations;
procedure RecordFinancialTransaction(date: TDateTime; desc: string;
  Source: string; direction: integer; amount: extended);
procedure LoadPlayerTransactions(fname: string);
procedure SavePlayerTransactions(fname: string);
procedure RemoveMoneyFromPlayer(amount: int64; entity: string);
procedure CheckRecordLabelPredefinedReleases(date: string);
procedure CheckPredefinedReleases(date: string);
procedure CheckForDigitalReRelease(date: TDateTime);
function DetermineEmailContext(index: integer): string;
procedure BuildPreGameEvents(datelimiter: TDateTime);
procedure InitializePreGameEvents;
function BuildGenreArtistList(genre: string): TStrings;
function GetTrackListString(tracknum: integer;
  trackdata: PredefinedLivesets.IXMLTrackType): string;

function GetReleasesListOld(curdate: TDateTime): TStrings;
function GetReleasesListRecent(curdate: TDateTime): TStrings;

procedure CalculateReleaseSaleRecent(curdate: TDateTime; rellist: TStrings);
procedure CalculateReleaseSaleOld(curdate: TDateTime; rellist: TStrings);
procedure CalculateReleaseSalePlayer(curdate: TDateTime);
procedure CheckStockConsistency(crelease: IXMLReleaseType);
procedure CreatePlayerComputer(computer: IXMLGearItemType);

implementation

uses ScriptingEngine, {infoprev, Game_WaitScreen, Game_GameScreenMain,
  SplashScreen, MainForm,} XMLIntf, System.Math,
  Engine_Websitesystem, Engine_Scenerator, ReleaseSchedules{,
  Editor_Labelpregendiscography}, Game.GlobalData;

(*

  Probability function (stolen from PCGameDev)

  ThrowDice (100, <n%>) below threshold returns true

*)

function ThrowDice(MaxValue, threshold: integer): Boolean;
var
  dice: integer;
begin
  dice := random(MaxValue);
  if dice < threshold then
  begin
    Result := True;
  end
  else
  begin
    Result := False;
  end;

end;

function generatetracklist(therel: IXMLReleaseType): string;
var
  thestrings: TStringlist;
  z, Y: integer;
  thedisc: IXMLDiscType;
begin
  thestrings := TStringlist.Create;

  if therel.Tracklist.Count > 0 then
  begin

    for z := 0 to therel.Tracklist.Count - 1 do
    begin
      thestrings.Add('CD ' + IntToStr(z + 1) + ':');
      thestrings.Add('');
      for Y := 0 to therel.Tracklist.Disc[z].Count - 1 do
      begin
        thestrings.Add(format('%0.2d. %s',
          [Y + 1, therel.Tracklist.Disc[z].Track[Y].text]));
      end;
      thestrings.Add('');
    end;
  end;
  Result := thestrings.text;
end;

function GenerateReview(reviewtype: string; rel: IXMLReleaseType;
  reviewer: string): string;
var
  Lines: TStrings;
begin
  Lines := TStringlist.Create;
  Lines.Add('Generate a ' + reviewtype +
    ' review for a release with the following notes:');
  Lines.Add('');

  Lines.Add('Artist: ' + GetReleaseArtist(rel));
  Lines.Add('Title: ' + rel.title);
  Lines.Add('Genre: ' + returnsecondstringfrompath(rel.genre));
  Lines.Add('Record label: ' + rel.recordlabel);
  Lines.Add('Media type: ' + rel.format + ' / ' + rel.formatsubtype);
  Lines.Add('');
  Lines.Add('Tracklist:');
  Lines.Add('');
  Lines.Add(GetTrackListAI(rel));
  Lines.Add('');
  Lines.Add('Reviewer:' + reviewer);
  Lines.Add('');
  Lines.Add('Review:');
  Result := OllamaResponse.GenerateText(ollamamodel, Lines.text);

end;

function FmtFileSize(Size: int64): string;
begin
  if Size >= $E8D4A51000 then
    Result := format('%0.0f', [Size / $E8D4A51000]) + ' Tb'
  else if Size >= $3B9ACA00 then
    Result := format('%0.0f', [Size / $3B9ACA00]) + ' Gb'

  else if Size >= $F4240 then
    Result := format('%0.0f', [Size / $F4240]) + ' Mb'
  else if Size < 1000 then
    Result := IntToStr(Size) + ' bytes'
  else
    Result := format('%0.0f', [Size / 1000]) + ' Kb';
end;

procedure CreatePlayerComputer(computer: IXMLGearItemType);
var
  findcpu: IXMLGearItemType;
  findmem, findhd: IXMLGearItemType;
  capacitytemp: int64;
  j: integer;
begin
  findcpu := LocateGearItem(computer.ComputerData.ProcessorInstalled);
  PlayerComputerConfig.cpusocket := computer.ComputerData.cpusocket;
  PlayerComputerConfig.OSPlatform :=
    computer.ComputerData.operatingsystem.Platform;
  PlayerComputerConfig.memorytype := computer.ComputerData.memorytype;
  PlayerComputerConfig.ComputerPackagename := computer.Manufacturer + ' ' +
    computer.Name;
  PlayerComputerConfig.CPUProto := computer.ComputerData.ProcessorInstalled;
  PlayerComputerConfig.CPUSpeed := findcpu.ProcessorData.Speed;
  PlayerComputerConfig.CPUTurboClock := findcpu.ProcessorData.TurboClock;
  PlayerComputerConfig.GPUIntf := computer.ComputerData.GPUIntf;
  PlayerComputerConfig.GPUProto := computer.ComputerData.DisplayCard;
  Debug('GPU Interface src = ' + computer.ComputerData.GPUIntf);
  Debug('GPU Interface dest = ' + PlayerComputerConfig.GPUIntf);
  Debug('Creating player computer, CPU="' + PlayerComputerConfig.CPUProto +
    '" @ ' + IntToStr(PlayerComputerConfig.CPUSpeed));
  Debug('GPU = "' + PlayerComputerConfig.GPUProto + '"');
  PlayerComputerConfig.harddrivecnt := 0;
  SetLength(PlayerComputerConfig.harddrives,
    computer.ComputerData.harddrives.Count + 1);
  for j := 0 to computer.ComputerData.harddrives.Count - 1 do
  begin
    PlayerComputerConfig.harddrives[j].model :=
      computer.ComputerData.harddrives.HDChannel[j].text;
    findhd := LocateGearItem(PlayerComputerConfig.harddrives[j].model);
    PlayerComputerConfig.harddrives[j].capacity :=
      findhd.HDData.StorageCapacity;
    capacitytemp := PlayerComputerConfig.harddrives[j].capacity * 1000000000;
    Debug('Added hard drive "' + PlayerComputerConfig.harddrives[j].model +
      '" at capacity ' + FmtFileSize(capacitytemp));
    inc(PlayerComputerConfig.harddrivecnt);
  end;
  SetLength(PlayerComputerConfig.memorybanks,
    computer.ComputerData.memorybanks.Count + 1);
  PlayerComputerConfig.totalmemory := 0;
  PlayerComputerConfig.memorybankcnt := 0;
  for j := 0 to computer.ComputerData.memorybanks.Count - 1 do
  begin
    PlayerComputerConfig.memorybanks[j].meminstalled :=
      StrToBool(computer.ComputerData.memorybanks.Slot[j].Memory_installed);
    PlayerComputerConfig.memorybanks[j].model :=
      computer.ComputerData.memorybanks.Slot[j].text;
    if PlayerComputerConfig.memorybanks[j].meminstalled = True then
    begin
      findmem := LocateGearItem(PlayerComputerConfig.memorybanks[j].model);
      PlayerComputerConfig.memorybanks[j].memoryamount :=
        findmem.MemoryData.ModuleSize;
      Debug('Added memory at slot ' + IntToStr(j + 1) + ', "' +
        PlayerComputerConfig.memorybanks[j].model + '", ' +
        IntToStr(PlayerComputerConfig.memorybanks[j].memoryamount) + ' mb');
      inc(PlayerComputerConfig.totalmemory, PlayerComputerConfig.memorybanks[j]
        .memoryamount);
    end;
    inc(PlayerComputerConfig.memorybankcnt);
  end;

  PlayerComputerConfig.operatingsystem :=
    computer.ComputerData.operatingsystem.text;
  Debug('Installed OS = ' + PlayerComputerConfig.operatingsystem);
end;

procedure SavePlayerComputer(filename: string);
var
  i: integer;
  f: file;
begin
  assignfile(f, filename);
  Rewrite(f, 1);
  WriteString(f, PlayerComputerConfig.ComputerPackagename);
  WriteString(f, PlayerComputerConfig.CPUProto);
  WriteString(f, PlayerComputerConfig.GPUProto);
  WriteString(f, PlayerComputerConfig.GPUIntf);
  WriteString(f, PlayerComputerConfig.operatingsystem);
  WriteString(f, PlayerComputerConfig.OSPlatform);
  WriteString(f, PlayerComputerConfig.memorytype);
  WriteString(f, PlayerComputerConfig.cpusocket);
  BlockWrite(f, PlayerComputerConfig.CPUSpeed, 4);
  BlockWrite(f, PlayerComputerConfig.CPUTurboClock, 4);
  BlockWrite(f, PlayerComputerConfig.totalmemory, 4);
  BlockWrite(f, PlayerComputerConfig.harddrivecnt, 4);
  for i := 0 to PlayerComputerConfig.harddrivecnt - 1 do
  begin
    WriteString(f, PlayerComputerConfig.harddrives[i].model);
    BlockWrite(f, PlayerComputerConfig.harddrives[i].capacity, SizeOf(int64));
  end;
  BlockWrite(f, PlayerComputerConfig.memorybankcnt, 4);
  for i := 0 to PlayerComputerConfig.memorybankcnt - 1 do
  begin
    BlockWrite(f, PlayerComputerConfig.memorybanks[i].meminstalled, 1);
    WriteString(f, PlayerComputerConfig.memorybanks[i].model);
    BlockWrite(f, PlayerComputerConfig.memorybanks[i].memoryamount,
      SizeOf(int64));
  end;

  CloseFile(f);

end;

procedure LoadPlayerComputer(filename: string);
var
  i: integer;
  f: file;
begin
  assignfile(f, filename);
  Reset(f, 1);
  ReadString(f, PlayerComputerConfig.ComputerPackagename);
  ReadString(f, PlayerComputerConfig.CPUProto);
  ReadString(f, PlayerComputerConfig.GPUProto);
  ReadString(f, PlayerComputerConfig.GPUIntf);
  ReadString(f, PlayerComputerConfig.operatingsystem);
  ReadString(f, PlayerComputerConfig.OSPlatform);
  ReadString(f, PlayerComputerConfig.memorytype);
  ReadString(f, PlayerComputerConfig.cpusocket);
  BlockRead(f, PlayerComputerConfig.CPUSpeed, 4);
  BlockRead(f, PlayerComputerConfig.CPUTurboClock, 4);
  BlockRead(f, PlayerComputerConfig.totalmemory, 4);

  BlockRead(f, PlayerComputerConfig.harddrivecnt, 4);
  SetLength(PlayerComputerConfig.harddrives,
    PlayerComputerConfig.harddrivecnt + 1);
  for i := 0 to PlayerComputerConfig.harddrivecnt - 1 do
  begin
    ReadString(f, PlayerComputerConfig.harddrives[i].model);
    BlockRead(f, PlayerComputerConfig.harddrives[i].capacity, SizeOf(int64));
  end;
  BlockRead(f, PlayerComputerConfig.memorybankcnt, 4);
  SetLength(PlayerComputerConfig.memorybanks,
    PlayerComputerConfig.memorybankcnt + 1);
  for i := 0 to PlayerComputerConfig.memorybankcnt - 1 do
  begin
    BlockRead(f, PlayerComputerConfig.memorybanks[i].meminstalled, 1);
    ReadString(f, PlayerComputerConfig.memorybanks[i].model);
    BlockRead(f, PlayerComputerConfig.memorybanks[i].memoryamount,
      SizeOf(int64));
  end;

  CloseFile(f);

end;

procedure SortEvents(var A: array of PreGameEvent);
var
  i, j: integer;
  T: PreGameEvent;
begin
  for i := High(A) downto Low(A) do
    for j := Low(A) to High(A) - 1 do
      if (A[j].EventDate > A[j + 1].EventDate) then
      begin
        // VisualSwap(A[J], A[J + 1], J, J + 1);
        T := A[j];
        A[j] := A[j + 1];
        A[j + 1] := T;
        // if Terminated then Exit;
      end;

end;

function SetReleaseDate(originaldate: TDateTime; rel: IXMLReleaseType): string;
var
  queriedrelids: TStrings;
  query: sqlite3_stmt_ptr;
  thedate: TDateTime;
  // Is there stuff in queue? If not then use the original releasedate
  datefound: Boolean;
  thequery: ansistring;
  e, T: integer;
begin
  Debug('Determining next usable release date for release ' +
    GetReleaseArtist(rel) + ' - ' + rel.title);
  queriedrelids := TStringlist.Create;
  SetLength(sortedreleases, 1);
  sortedrelcnt := 0;
  (*
    OPTIMIZE!

  *)

  thequery := 'SELECT * FROM releases WHERE RecordLabel = ' +
    quotedstr(rel.recordlabel, '''') + ' ORDER BY ReleaseDate DESC LIMIT 1';

  Debug('Sending query: ' + thequery);

  datefound := False;

  sqlite3_check(sqlite3_prepare_v2(DB, PansiChar(thequery), -1, @query,
    nil), DB);
  if assigned(query) then
  begin

    e := sqlite3_step(query);
    if e = SQLITE_ROW then
    begin
      repeat
        datefound := True;
        thedate := sqlite3_column_double(query, 2);
        Debug('Latest release date = ' + datetostr(thedate));
        e := sqlite3_step(query);
      until (e <> SQLITE_ROW);
    end;
  end;
  sqlite3_finalize(query);
  if (datefound = True) and (originaldate <= thedate) then
  begin
    Result := datetostr(thedate);
    Result := datetostr(incday(strtodate(Result), 2 + random(6)));
    Debug('Date equal or less than, Pushing release date back to ' + Result);
  end
  else
  begin
    Debug('Kept original release date of ' + datetostr(originaldate));
    Result := datetostr(originaldate);
  end;
  queriedrelids.Free;
end;

procedure InitializePreGameEvents;
begin
  SetLength(PreGameEvents, 0);
  PreGameEventCount := 0;

end;

procedure LoadReviews (filename: string);
var i: integer;
f: file;
begin
if filename='' then
begin
  debug('passed null string as parameter, not loading');
  exit;
end;
debug('Loading reviews from '+filename);
assignfile(f, filename);
reset(f, 1);
blockread(f, releasereviewcnt, 4);
setlength(releasereviews, releasereviewcnt+1);
for i := 0 to releasereviewcnt-1 do
  begin
    ReadString(f, releasereviews[i].releaseuid);
    ReadStringUnicode(f, releasereviews[i].releasetitle);
    ReadStringUnicode(f, releasereviews[i].reviewtext);
    ReadStringUnicode(f, releasereviews[i].reviewer);
  end;
closefile(f);
end;

procedure SaveReviews (filename: string);
var i: integer;
f: file;
begin
assignfile(f, filename);
rewrite(f, 1);
blockwrite(f, releasereviewcnt, 4);
for i := 0 to releasereviewcnt-1 do
  begin
    WriteString(f, releasereviews[i].releaseuid);
    WriteStringUnicode(f, releasereviews[i].releasetitle);
    WriteStringUnicode(f, releasereviews[i].reviewtext);
    WriteStringUnicode(f, releasereviews[i].reviewer);
  end;
closefile(f);
end;

function PreGameEventExists(date: TDateTime; eventtype: integer): Boolean;
var
  u: integer;
begin
  Result := False;
  for u := 0 to PreGameEventCount - 1 do
  begin
    if (date = PreGameEvents[u].EventDate) and
      (eventtype = PreGameEvents[u].Event_Type) then
    begin
      Result := True;
      exit;
    end;
  end;

end;

procedure AddNewPreGameEvent(const eventdata: PreGameEvent);
begin
  SetLength(PreGameEvents, PreGameEventCount + 1);
  if eventdata.Event_Type = PREGAME_EVENT_CHECKRELEASES then
  begin
    if PreGameEventExists(eventdata.EventDate, eventdata.Event_Type) then
    begin
      Debug('Event type PREGAME_EVENT_CHECKRELEASES for ' +
        datetostr(eventdata.EventDate) + ' already exists!');
    end
    else
    begin
      PreGameEvents[PreGameEventCount] := eventdata;
      inc(PreGameEventCount);

    end;

  end
  else
  begin
    PreGameEvents[PreGameEventCount] := eventdata;
    inc(PreGameEventCount);
  end;
end;

procedure BuildPreGameEvents(datelimiter: TDateTime);
var
  i, z, x: integer;
  triggerdatetemp: TDateTime;
  d, m, Y: integer;
  event_temp: PreGameEvent;
begin
  Debug('Building list of pre-game events...');

  for i := 0 to TheRadioShows.Count - 1 do
  begin
    for z := 0 to TheRadioShows.RadioShowList[i].Count - 1 do
    begin
      for x := 0 to TheRadioShows.RadioShowList[i].RadioShow[z]
        .AiringSettings.AiringList.Count - 1 do
      begin
        triggerdatetemp := strtodate(TheRadioShows.RadioShowList[i].RadioShow[z]
          .AiringSettings.AiringList.Episode[x].text);
        if triggerdatetemp < datelimiter then
        begin

          event_temp.EventDate :=
            strtodate(TheRadioShows.RadioShowList[i].RadioShow[z]
            .AiringSettings.AiringList.Episode[x].text);
          event_temp.Event_Type := PREGAME_EVENT_CHECKRADIOSHOWS;
          event_temp.event_string_data := '';
          event_temp.event_data_type_info := 'Check radio shows';
          event_temp.event_index_data1 := -1;
          event_temp.event_index_data2 := -1;
          AddNewPreGameEvent(event_temp);
        end;
      end;

    end;
  end;

  for i := 0 to thereleaseschedules.Count - 1 do
  begin
    for z := 0 to thereleaseschedules.Schedule[i].Count - 1 do
    begin
      triggerdatetemp := strtodate(thereleaseschedules.Schedule[i]
        .GenRelease[z].date);
      if triggerdatetemp < datelimiter then
      begin

        event_temp.EventDate :=
          strtodate(thereleaseschedules.Schedule[i].GenRelease[z].date);
        event_temp.Event_Type := PREGAME_EVENT_CHECKSCHEDULES;
        event_temp.event_string_data := '';
        event_temp.event_data_type_info := 'Check release schedules';
        event_temp.event_index_data1 := -1;
        event_temp.event_index_data2 := -1;
        AddNewPreGameEvent(event_temp);
      end;

    end;
  end;

  for i := 0 to gameartists.Count - 1 do
  begin
    if gameartists.band[i].predefdiscography.Count > 0 then
    begin
      for z := 0 to gameartists.band[i].predefdiscography.Count - 1 do
      begin
        triggerdatetemp :=
          strtodate(gameartists.band[i].predefdiscography.GeneratedRelease[z]
          .ReleaseTriggerDate);
        if triggerdatetemp < datelimiter then

        begin
          triggerdatetemp := triggerdatetemp - 1;
          event_temp.EventDate := triggerdatetemp;
          event_temp.Event_Type := PREGAME_EVENT_ARTISTPREDEFRELEASE;
          event_temp.event_string_data := gameartists.band[i].Name;
          event_temp.event_data_type_info := 'Artist predef release';
          event_temp.event_index_data1 := i;
          event_temp.event_index_data2 := z;
          AddNewPreGameEvent(event_temp);

          event_temp.EventDate := triggerdatetemp + 1;
          event_temp.Event_Type := PREGAME_EVENT_CHECKRELEASES;
          event_temp.event_string_data := '';
          event_temp.event_data_type_info := 'Check releases';
          event_temp.event_index_data1 := -1;
          event_temp.event_index_data2 := -1;
          AddNewPreGameEvent(event_temp);

        end;
      end;
    end;
  end;

  for i := 0 to gamerecordlabels.Count - 1 do
  begin

    if gamerecordlabels.recordlabel[i].LabelDefunctDate <> '' then
    begin
      triggerdatetemp := strtodate(gamerecordlabels.recordlabel[i]
        .LabelDefunctDate);
      if triggerdatetemp < datelimiter then
      begin
        event_temp.EventDate := triggerdatetemp;
        event_temp.Event_Type := PREGAME_EVENT_LABELDEFUNCT;
        event_temp.event_string_data := gamerecordlabels.recordlabel[i].Name;
        event_temp.event_data_type_info := 'Label goes defunct';
        event_temp.event_index_data1 := i;
        event_temp.event_index_data2 := -1;
        AddNewPreGameEvent(event_temp);
      end;
    end;

    if gamerecordlabels.recordlabel[i].predefdiscography.Count > 0 then
    begin
      for z := 0 to gamerecordlabels.recordlabel[i]
        .predefdiscography.Count - 1 do
      begin
        triggerdatetemp :=
          strtodate(gamerecordlabels.recordlabel[i]
          .predefdiscography.GeneratedRelease[z].ReleaseTriggerDate);
        if triggerdatetemp < datelimiter then

        begin
          triggerdatetemp := triggerdatetemp - 1;
          event_temp.EventDate := triggerdatetemp;
          event_temp.Event_Type := PREGAME_EVENT_LABELPREDEFRELEASE;
          event_temp.event_string_data := gamerecordlabels.recordlabel[i].Name;
          event_temp.event_data_type_info := 'Label predef release';
          event_temp.event_index_data1 := i;
          event_temp.event_index_data2 := z;
          AddNewPreGameEvent(event_temp);
          event_temp.EventDate := triggerdatetemp + 1;
          event_temp.Event_Type := PREGAME_EVENT_CHECKRELEASES;
          event_temp.event_string_data := '';
          event_temp.event_data_type_info := 'Check releases';
          event_temp.event_index_data1 := -1;
          event_temp.event_index_data2 := -1;
          AddNewPreGameEvent(event_temp);

        end;
      end;
    end;
  end;

  SortEvents(PreGameEvents);
  Debug('Chronology:');
  for z := 0 to PreGameEventCount - 1 do
  begin
    event_temp := PreGameEvents[z];
    Debug(datetostr(event_temp.EventDate) + ' ' +
      event_temp.event_data_type_info + ', ' + event_temp.event_string_data);
  end;

end;

function CreateDigitalReIssue(src: IXMLReleaseType; reldate: TDateTime;
  artistpool: IXMLPreDefinedArtistsType; releasepool: IXMLReleaseDBType;
  songpool: IXMLPreDefSongsType; labelpool: IXMLPredefRecordLabelsType;
  ReissueLabelname: string; newrelease: Boolean): IXMLReleaseType;
var
  x, Y: integer;
  thetrack: predefinedreleases.IXMLTrackType;
  thedisc: predefinedreleases.IXMLDiscType;
  reclabel: IXMLRecordLabelType;
  thecredit: IXMLReleaseCoProducerType;
begin
  Debug('CreateDigitalVersion ->');
  Debug('Source = ' + GetReleaseTitle(src, labelpool, False));
  Result := releasepool.Add;
  Result.VariousArtists := src.VariousArtists;
  Result.artist := src.artist;
  Result.CompilationVolume := src.CompilationVolume;

  if ReissueLabelname = '' then
    reclabel := FindRecordLabel(src.recordlabel, labelpool)
  else
    reclabel := FindRecordLabel(ReissueLabelname, labelpool);

  Debug('Gonna be released on ' + reclabel.Name);

  Result.RetailPrice := src.RetailPrice;
  Result.UseSubLabel := src.UseSubLabel;
  Result.UseAlias := src.UseAlias;
  Result.title := src.title;
  Result.CDrFlag := src.CDrFlag;

  Result.recordlabel := reclabel.Name;
  Result.format := 'Digital';
  Result.formatsubtype := src.formatsubtype;
  // digital, no physical copies
  Result.CopiesMade := -1;
  Result.CopiesAvailable := -1;
  Result.NumberOfPressings := -1;
  Result.PressingsDone := -1;
  Result.ManufactureAmountOverride := -1;
  // ?? HMM
  Result.ReleaseNumber := GetReleaseID(Result, releasepool, labelpool);
  Result.ReleaseDate := datetostr(reldate);
  Result.genre := src.genre;
  Result.DemoStatus := '';
  Result.DemoTarget := '';
  Result.IsDemo := False;
  Result.CompilationSeries := src.CompilationSeries;
  Result.ReleaseStatus := 'Unreleased';
  Result.CopiesSold := 0;
  Result.ReleaseAlias := src.ReleaseAlias;
  if newrelease = False then
  begin
    if src.LabelHypeText <> '' then
      Result.LabelHypeText := src.LabelHypeText + #13#10 + #13#10 +
        'This is a digital re-release of ' + GetCatalogNo(src, labelpool) +
        ', originally released on ' + src.ReleaseDate + ' by ' + src.recordlabel
    else
      Result.LabelHypeText := 'This is a digital re-release of ' +
        GetCatalogNo(src, labelpool) + ', originally released on ' +
        src.ReleaseDate + ' by ' + src.recordlabel;
  end
  else
    Result.LabelHypeText := src.LabelHypeText;
  Result.JointAlias := src.JointAlias;
  Result.UseOnlyJointAlias := src.UseOnlyJointAlias;
  Result.JointAliasName := src.JointAliasName;
  Result.CoverImageFront := src.CoverImageFront;
  Result.CoverImageBack := src.CoverImageBack;

  Result.parentuid := src.releaseuid;

  if src.ReleaseCredits.Count > 0 then
  begin
    for x := 0 to src.ReleaseCredits.Count - 1 do
    begin
      thecredit := Result.ReleaseCredits.Add;
      thecredit.Concatenation := src.ReleaseCredits.ReleaseCoProducer[x]
        .Concatenation;
      thecredit.Artistrole := src.ReleaseCredits.ReleaseCoProducer[x]
        .Artistrole;
      thecredit.text := src.ReleaseCredits.ReleaseCoProducer[x].text;
    end;
  end;
  thedisc := Result.Tracklist.Add;
  thedisc.CDIsMixed := False;
  for x := 0 to src.Tracklist.Count - 1 do
  begin
    for Y := 0 to src.Tracklist.Disc[x].Count - 1 do
    begin
      Debug('Add track: ' + IntToStr(x + 1) + '-' + IntToStr(Y + 1) + ' ...');
      thetrack := thedisc.Add;
      thetrack.Dynamictrack := src.Tracklist.Disc[x].Track[Y].Dynamictrack;
      thetrack.ExternalRemixSrcFlag := src.Tracklist.Disc[x].Track[Y]
        .ExternalRemixSrcFlag;
      thetrack.AliasParam := src.Tracklist.Disc[x].Track[Y].AliasParam;
      thetrack.ExternalRemixSrcTrack := 0;
      thetrack.Order := thedisc.Count;
      Debug('Track order: ' + IntToStr(thetrack.Order));
      thetrack.SongUID := src.Tracklist.Disc[x].Track[Y].SongUID;
      thetrack.Generate := src.Tracklist.Disc[x].Track[Y].Generate;
      thetrack.Featuring := src.Tracklist.Disc[x].Track[Y].Featuring;
      thetrack.Mainartist := src.Tracklist.Disc[x].Track[Y].Mainartist;
      thetrack.Artistjoin := src.Tracklist.Disc[x].Track[Y].Artistjoin;
      thetrack.Vocalist := src.Tracklist.Disc[x].Track[Y].Vocalist;
      thetrack.Param := src.Tracklist.Disc[x].Track[Y].Param;
      thetrack.Versionparam := src.Tracklist.Disc[x].Track[Y].Versionparam;
      thetrack.Durationoverride := src.Tracklist.Disc[x].Track[Y]
        .Durationoverride;
      thetrack.Sourcetrack := src.Tracklist.Disc[x].Track[Y].Sourcetrack;
      thetrack.Sourcedisc := src.Tracklist.Disc[x].Track[Y].Sourcedisc;
      thetrack.text := src.Tracklist.Disc[x].Track[Y].text;
    end;
  end;
  BuildRelease(Result, artistpool, songpool, releasepool, labelpool);
  // two way link
  src.DigitalUID := Result.releaseuid;
  Debug('Parent UID = ' + Result.parentuid);
  Debug('This UID = ' + Result.releaseuid);

end;

procedure InitAIRecordCollections;
var
  u: integer;
begin

  for u := 0 to gameartists.Count - 1 do
  begin
    if gameartists.band[u].IsPlayerBand = False then
    begin
      SetLength(airecordcollections, airecordcolcnt + 1);
      airecordcollections[airecordcolcnt].rec_cnt := 0;
      airecordcollections[airecordcolcnt].owner := gameartists.band[u].Name;
      inc(airecordcolcnt);
    end;
  end;

end;

procedure LoadPlayerTransactions(fname: string);
var
  T: integer;
  f: file;
begin
  assignfile(f, fname);
  Reset(f, 1);
  Readheader(f, 'PlayerTransActions v1.0');
  BlockRead(f, PlayerTransactioncnt, 4);
  SetLength(PlayerTransactions, PlayerTransactioncnt + 1);
  for T := 0 to PlayerTransactioncnt - 1 do
  begin
    BlockRead(f, PlayerTransactions[T].transactiondate, SizeOf(TDateTime));
    BlockRead(f, PlayerTransactions[T].amount, SizeOf(extended));
    BlockRead(f, PlayerTransactions[T].directionflag, 4);
    ReadString(f, PlayerTransactions[T].description);
    ReadString(f, PlayerTransactions[T].transactionsource);
  end;
  CloseFile(f);
end;

procedure SavePlayerTransactions(fname: string);
var
  T: integer;
  f: file;
begin
  assignfile(f, fname);
  Rewrite(f, 1);
  WriteStringNoLength(f, 'PlayerTransActions v1.0');
  BlockWrite(f, PlayerTransactioncnt, 4);
  for T := 0 to PlayerTransactioncnt - 1 do
  begin
    BlockWrite(f, PlayerTransactions[T].transactiondate, SizeOf(TDateTime));
    BlockWrite(f, PlayerTransactions[T].amount, SizeOf(extended));
    BlockWrite(f, PlayerTransactions[T].directionflag, 4);
    WriteString(f, PlayerTransactions[T].description);
    WriteString(f, PlayerTransactions[T].transactionsource);
  end;
  CloseFile(f);
end;

procedure RecordFinancialTransaction(date: TDateTime; desc: string;
  Source: string; direction: integer; amount: extended);
begin
  SetLength(PlayerTransactions, PlayerTransactioncnt + 1);
  PlayerTransactions[PlayerTransactioncnt].transactiondate := date;
  PlayerTransactions[PlayerTransactioncnt].description := desc;
  PlayerTransactions[PlayerTransactioncnt].amount := amount;
  PlayerTransactions[PlayerTransactioncnt].directionflag := direction;
  PlayerTransactions[PlayerTransactioncnt].transactionsource := Source;
  inc(PlayerTransactioncnt);
end;

procedure RemoveMoneyFromPlayer(amount: int64; entity: string);
var
  temp: extended;
begin
  temp := amount;
  Playerband.Cash := Playerband.Cash + amount;
  Debug(Playerband.Name + ' transfers ' + format('%0.2m', [temp]) +
    ' of cash to ' + entity);
  RecordFinancialTransaction(game_date, 'Money transfer', entity,
    DIRECTION_FLAG_DEBIT, amount);
end;

procedure GeneratePreStreetSceneEvent(index: integer; simulationdate: TDateTime;
  reldate: TDateTime);
var
  promoscenedate: TDateTime;
  daysbetweendates: integer;
  promochoice: integer;
begin

  promochoice := random(150);
  Debug('reldate: ' + datetostr(reldate) + ', curdate ' +
    datetostr(simulationdate));
  if reldate > simulationdate then
  begin
    if promochoice <= 9 then
    begin
      daysbetweendates := daysbetween(reldate, simulationdate);
      Debug('Days between: ' + IntToStr(daysbetweendates));
      promoscenedate := incday(simulationdate, 1 + random(daysbetweendates));
      Debug('Creating a pre-release scene promo on ' +
        datetostr(promoscenedate));
      AddGameWorldEvent(promoscenedate, '', False, EVENT_TYPE_SCENE_RELEASE,
        index, '');

    end
    else
      Debug('No promo this time, scene release will be made on the street date');

  end;

end;

procedure AddMoneyToPlayer(amount: int64; entity: string);
var
  temp: extended;
begin
  temp := amount;
  Playerband.Cash := Playerband.Cash + amount;
  Debug(Playerband.Name + ' receives ' + format('%0.2m', [temp]) +
    ' of cash from ' + entity);
  RecordFinancialTransaction(game_date, 'Money transfer', entity,
    DIRECTION_FLAG_CREDIT, amount);
end;

procedure ProcessAIScriptSimulations;
var
  T: integer;
  scriptlist: TStrings;
  numcalls: integer;
  nameind: integer;
  artistind: integer;
begin
  // ai simulations  are disabled in game init due to out of memory errors
  // these can be run in the actual game though
  scriptlist := TStringlist.Create;
  for T := 0 to gameartists.Count - 1 do
  begin
    if gameartists.band[T].AIScript <> '' then
    begin
      scriptlist.Add(gameartists.band[T].Name);
    end;
  end;

  numcalls := 1 + random(5);

  for T := 0 to numcalls - 1 do
  begin
    nameind := random(scriptlist.Count);
    Debug('Chose script of : ' + scriptlist[nameind] + ' to call');
    artistind := getartistindex(scriptlist[nameind], gameartists);
    if artistind = -1 then
    begin
      Debug('MITÄ VITTUA NOT FOUND!');
      exit;
    end;

    AIScriptBandRef := gameartists.band[artistind];
    ScriptEngine.AI_CallScriptFunc('OnGameWorldSimulate',
      gamepath + '\Data\Mods\' + modpath + '\Scripts\Game\AIScripts\' +
      gameartists.band[artistind].AIScript);
  end;


  // debug('AI Simulations are disabled in the Rio 10.3 version of Elektromania.');

end;

procedure LoadPlayerRecordCollection(fname: string);
var
  x, T: integer;
  f: file;
  therel: IXMLReleaseType;
begin
  assignfile(f, fname);
  Reset(f, 1);
  Readheader(f, 'PlayerRecordDB v1.0');
  BlockRead(f, playerrecordcol.rec_cnt, 4);
  SetLength(playerrecordcol.releases, playerrecordcol.rec_cnt);
  for T := 0 to playerrecordcol.rec_cnt - 1 do
  begin
    new(playerrecordcol.releases[T]);
    playerrecordcol.releases[T].digitrackcnt := 0;
    ReadString(f, playerrecordcol.releases[T].release_code);
    Debug('release: ' + IntToStr(T) + ', UID=' + playerrecordcol.releases[T]
      .release_code);
    ReadString(f, playerrecordcol.releases[T].store);
    BlockRead(f, playerrecordcol.releases[T].relindexpointer, 4);
    BlockRead(f, playerrecordcol.releases[T].condition, 4);
    BlockRead(f, playerrecordcol.releases[T].nodecay, 1);
    BlockRead(f, playerrecordcol.releases[T].boughtdate, SizeOf(TDateTime));
    BlockRead(f, playerrecordcol.releases[T].physicalcopyarrivaldate,
      SizeOf(TDateTime));
    BlockRead(f, playerrecordcol.releases[T].physicalcopyarrived, 1);
    BlockRead(f, playerrecordcol.releases[T].price, SizeOf(single));
    ReadString(f, playerrecordcol.releases[T].format);
    therel := FindReleaseByUID(gamerecordlabels, gamereleases,
      playerrecordcol.releases[T].release_code);
    if therel <> nil then
    begin
      Debug('Release: ' + GetReleaseTitle(therel, gamerecordlabels, True));
      if therel.format = 'Digital' then
      begin
        BlockRead(f, playerrecordcol.releases[T].digitrackcnt, 4);
        SetLength(playerrecordcol.releases[T].digitaltracks,
          playerrecordcol.releases[T].digitrackcnt + 1);

        if playerrecordcol.releases[T].digitrackcnt > 0 then
        begin
          for x := 0 to playerrecordcol.releases[T].digitrackcnt - 1 do
          begin
            Debug('load track ' + IntToStr(x) + ' from release ' + therel.artist
              + ' - ' + therel.title);
            ReadString(f, playerrecordcol.releases[T].digitaltracks[x]
              .filename);
            BlockRead(f, playerrecordcol.releases[T].digitaltracks[x].filesize,
              SizeOf(int64));
          end;
        end;

      end;
    end;
    BlockRead(f, playerrecordcol.releases[T].bitrate, 4);
  end;
  CloseFile(f);
end;

procedure SavePlayerRecordCollection(fname: string);
var
  x, T: integer;
  f: file;
  therel: IXMLReleaseType;
begin
  assignfile(f, fname);
  Rewrite(f, 1);
  WriteStringNoLength(f, 'PlayerRecordDB v1.0');
  BlockWrite(f, playerrecordcol.rec_cnt, 4);
  for T := 0 to playerrecordcol.rec_cnt - 1 do
  begin
    WriteString(f, playerrecordcol.releases[T].release_code);
    WriteString(f, playerrecordcol.releases[T].store);
    BlockWrite(f, playerrecordcol.releases[T].relindexpointer, 4);
    BlockWrite(f, playerrecordcol.releases[T].condition, 4);
    BlockWrite(f, playerrecordcol.releases[T].nodecay, 1);
    BlockWrite(f, playerrecordcol.releases[T].boughtdate, SizeOf(TDateTime));
    BlockWrite(f, playerrecordcol.releases[T].physicalcopyarrivaldate,
      SizeOf(TDateTime));
    BlockWrite(f, playerrecordcol.releases[T].physicalcopyarrived, 1);
    BlockWrite(f, playerrecordcol.releases[T].price, SizeOf(single));
    WriteString(f, playerrecordcol.releases[T].format);
    therel := FindReleaseByUID(gamerecordlabels, gamereleases,
      playerrecordcol.releases[T].release_code);
    if therel <> nil then
    begin
      if therel.format = 'Digital' then
      begin

        BlockWrite(f, playerrecordcol.releases[T].digitrackcnt, 4);
        if playerrecordcol.releases[T].digitrackcnt > 0 then
        begin
          for x := 0 to playerrecordcol.releases[T].digitrackcnt - 1 do
          begin
            Debug('save track ' + IntToStr(x) + ' from release ' + therel.artist
              + ' - ' + therel.title);
            WriteString(f, playerrecordcol.releases[T].digitaltracks[x]
              .filename);
            BlockWrite(f, playerrecordcol.releases[T].digitaltracks[x].filesize,
              SizeOf(int64));
          end;
        end;

      end;
    end;

    BlockWrite(f, playerrecordcol.releases[T].bitrate, 4);

  end;
  CloseFile(f);
end;

function IsValidStoreMedium(srcmedium: string; srcshop: IXMLStoreType): Boolean;
var
  i: integer;
  srcmediumtypes: TStrings;
begin
  srcmediumtypes := TStringlist.Create;
  srcmediumtypes.CommaText := srcshop.MediaType;
  Result := False;

  for i := 0 to srcmediumtypes.Count - 1 do
  begin
    if srcmediumtypes[i] = srcmedium then
    begin
      Result := True;
      exit;
    end;
  end;
  srcmediumtypes.Free;
end;

function IsValidStoreGenre(srcgenre: string; srcshop: IXMLStoreType): Boolean;
var
  T: integer;
begin
  Result := False;
  for T := 0 to srcshop.AcceptGenres.Count - 1 do
  begin
    if srcgenre = srcshop.AcceptGenres.Accept[T] then
    begin
      Result := True;
      exit;
    end;
  end;
end;

function CheckReleaseDistribution(src: IXMLReleaseType;
  dest: IXMLStoreType): Boolean;
begin
  Result := False;

  if src.CDrFlag = True then
  begin
    Result := False;
    exit;
  end;

  if IsValidStoreMedium(src.format, dest) = False then
  begin
    Result := False;
    exit;
  end;
  if dest.AllowAllGenres = True then
  begin
    Result := True;

  end
  else
  begin
    if IsValidStoreGenre(src.genre, dest) then
    begin
      Result := True;
    end;
  end;

end;

function CheckPlayerContractStatus_Fulfilled: Boolean;
var
  T: integer;
  contractenddate: TDateTime;
  albumsrelcount, singlesrelcount, numsingles, numalbums: integer;
  z, labelind: integer;
begin
  Result := False;
  labelind := GetArtistLabelIndex(Playerband.Name, gamerecordlabels);
  if labelind <> -1 then
  begin
    z := GetContractIndex(Playerband.Name, gamerecordlabels.recordlabel
      [labelind]);
    if z <> -1 then
    begin
      numsingles := gamerecordlabels.recordlabel[labelind]
        .SignedArtists.contract[z].Release_singles;
      numalbums := gamerecordlabels.recordlabel[labelind].SignedArtists.contract
        [z].Release_albums;
      albumsrelcount := BandGetAlbumCount(Playerband, gamereleases);
      singlesrelcount := BandGetSinglesCount(Playerband, gamereleases);

      if (singlesrelcount >= numsingles) and (albumsrelcount >= numalbums) then
      begin
        Debug('Contract status: Fulfilled conditions - singles done ' +
          IntToStr(singlesrelcount) + ' / ' + IntToStr(numsingles) +
          ', albums done ' + IntToStr(albumsrelcount) + ' / ' +
          IntToStr(numalbums));
        Result := True;
      end;

    end;

  end;

end;

(*
  This function stocks the releases to the music shops if it matches
  the criteria
*)

function CheckAndStockRelease(src: IXMLReleaseType;
  dest: IXMLStoreType): Boolean;
var
  relid: IXMLReleaseIDType;
  relind: integer;
  copiesordered: integer;
  batchorderdate: TDateTime;
begin
  Result := False;
  if src.ReleaseStatus = 'Released' then
  begin
    if IsValidStoreMedium(src.format, dest) = False then
    begin
      // debug('release ' + src.title + ' is not valid for the shop ' + dest.Name);
      Result := False;
      exit;
    end;
    if dest.AllowAllGenres = True then
    begin
      Result := True;
      Debug('Release ' + src.title + ' added to ' + dest.Name);

    end
    else
    begin
      if IsValidStoreGenre(src.genre, dest) then
      begin
        Result := True;
        Debug('release ' + src.title + ' added to ' + dest.Name);

      end;
    end;
  end;

  if Result = True then
  begin

    if src.format <> 'Digital' then
    begin

      if src.CopiesAvailable > 0 then
      begin
        relid := dest.MusicStockList.Add;
        relid.text := src.releaseuid;
        relid.PhysicalCopyPrice := src.RetailPrice * dest.PhysicalCopyPriceMod;
        if src.CopiesAvailable <= 1000 then
        begin
          Debug('Less than 1000 copies (' + IntToStr(src.CopiesAvailable) +
            ') available, snatching a portion of them.');
          // 10 copies minimum
          if src.CopiesAvailable < 10 then
            copiesordered := src.CopiesAvailable
          else
            copiesordered := 1 + (random((src.CopiesAvailable - 1))) div 2;

        end
        else
          copiesordered := 1 + random((src.CopiesAvailable - 1) div 2);

        relid.PhysicalCopies := copiesordered;

        auxdebug('Ordered ' + IntToStr(copiesordered) + ' copies of release ' +
          GetReleaseTitle(src, gamerecordlabels, True));
        if copiesordered >= src.CopiesAvailable then
        begin
          auxdebug('Copies ordered more than available, truncating order amount to available copies to avoid shitstorm.');
          copiesordered := src.CopiesAvailable;
        end
        else
          src.CopiesAvailable := src.CopiesAvailable - copiesordered;

        auxdebug('Copies left after stocking: ' + IntToStr(src.CopiesAvailable)
          + ' / ' + IntToStr(src.CopiesMade));
      end
      else
      begin
        if relid = nil then
        begin
          relid := dest.MusicStockList.Add;
          relid.text := src.releaseuid;
          relid.PhysicalCopies := 0;
          relid.PhysicalCopyPrice := src.RetailPrice *
            dest.PhysicalCopyPriceMod;
        end;

        Debug('Release is out of stock! Ordering another batch...');
        batchorderdate := incday(game_date, 10 + random(14));
        Debug('Batch order on ' + datetostr(batchorderdate) + ' (' +
          IntToStr(daysbetween(game_date, batchorderdate)) + ' days)');
        Debug('Find release ' + relid.text);
        try
          relind := findreleaseindexbyuid(gamerecordlabels, gamereleases,
            relid.text);
          if relind = -1 then
          begin
            Debug('Could not find release! RELEASE CACHE WAS NOT UPDATED APPARENTLY!!');
          end;
        except
          on e: Exception do
          begin
            Debug('VITTU! ' + e.Message);
          end;
        end;
        if (src.NumberOfPressings >= src.PressingsDone) then
        begin
          Debug('Pressings left: ' + IntToStr(src.PressingsDone) + ' / ' +
            IntToStr(src.NumberOfPressings));
          relid.NextRestockDate := datetostr(batchorderdate);
          AddGameWorldEvent(batchorderdate, '', False,
            EVENT_TYPE_STORE_RESTOCK_RELEASE, relind, '');
        end
        else
        begin
          Debug('Oops cannot order because the pressing limit has been reached!');
          relid.NextRestockDate := '';
        end;

      end;
      // Debug('Consistency check ()');
      // CheckStockConsistency(src);

    end
    else
    begin
      relid := dest.MusicStockList.Add;
      relid.PhysicalCopyPrice := -1;
      relid.PhysicalCopies := -1;
      relid.text := src.releaseuid;
    end;

  end;

end;

// Separate function for AI record collection

procedure AddReleaseToAICollection(var collection: RecordCollectionDB;
  release_code: string; relindexpointer: integer; condition: integer;
  nodecay: Boolean; boughtdate: TDateTime; price: single; format: string;
  store: string; bitrate: integer; shippingdate: TDateTime = 0);
var
  reltemp: IXMLReleaseType;
begin
  reltemp := FindReleaseByUID(gamerecordlabels, gamereleases, release_code);

  if collection.rec_cnt = 0 then
  begin

    Debug('Initializing "' + collection.owner +
      '" record collection with REL_UID: "' + release_code + '"');

    Debug(' --- ');
    Debug(GetReleaseTitle(reltemp, gamerecordlabels, False));
    Debug(' --- ');
  end;

  SetLength(collection.releases, collection.rec_cnt + 1);
  new(collection.releases[collection.rec_cnt]);
  collection.releases[collection.rec_cnt].release_code := release_code;
  collection.releases[collection.rec_cnt].relindexpointer := relindexpointer;
  collection.releases[collection.rec_cnt].condition := condition;
  collection.releases[collection.rec_cnt].nodecay := nodecay;
  collection.releases[collection.rec_cnt].boughtdate := boughtdate;
  collection.releases[collection.rec_cnt].price := price;
  collection.releases[collection.rec_cnt].format := format;
  collection.releases[collection.rec_cnt].store := store;
  collection.releases[collection.rec_cnt].bitrate := bitrate;
  collection.releases[collection.rec_cnt].physicalcopyarrivaldate :=
    shippingdate;
  collection.releases[collection.rec_cnt].physicalcopyarrived := False;
  inc(collection.rec_cnt);
end;

procedure AddReleaseToPlayerCollection(release_code: string;
  relindexpointer: integer; condition: integer; nodecay: Boolean;
  boughtdate: TDateTime; price: single; format: string; store: string;
  bitrate: integer; shippingdate: TDateTime = 0);
var
  reltemp: IXMLReleaseType;
begin
  reltemp := FindReleaseByUID(gamerecordlabels, gamereleases, release_code);

  if playerrecordcol.rec_cnt = 0 then
  begin

    Debug('Initializing player record collection with REL_UID: "' +
      release_code + '"');

    Debug(' --- ');
    Debug(GetReleaseTitle(reltemp, gamerecordlabels, False));
    Debug(' --- ');
  end;

  SetLength(playerrecordcol.releases, playerrecordcol.rec_cnt + 1);
  new(playerrecordcol.releases[playerrecordcol.rec_cnt]);
  playerrecordcol.releases[playerrecordcol.rec_cnt].release_code :=
    release_code;
  playerrecordcol.releases[playerrecordcol.rec_cnt].relindexpointer :=
    relindexpointer;
  playerrecordcol.releases[playerrecordcol.rec_cnt].condition := condition;
  playerrecordcol.releases[playerrecordcol.rec_cnt].nodecay := nodecay;
  playerrecordcol.releases[playerrecordcol.rec_cnt].boughtdate := boughtdate;
  playerrecordcol.releases[playerrecordcol.rec_cnt].price := price;
  playerrecordcol.releases[playerrecordcol.rec_cnt].format := format;
  playerrecordcol.releases[playerrecordcol.rec_cnt].store := store;
  playerrecordcol.releases[playerrecordcol.rec_cnt].bitrate := bitrate;
  playerrecordcol.releases[playerrecordcol.rec_cnt].physicalcopyarrivaldate :=
    shippingdate;
  playerrecordcol.releases[playerrecordcol.rec_cnt].physicalcopyarrived
    := False;
  inc(playerrecordcol.rec_cnt);
end;

procedure ReadDelayedMailEvents(fname: string);
var
  T: integer;
  f: file;
begin
  assignfile(f, fname);
  Reset(f, 1);
  Readheader(f, 'WorldSentMailEventTABLE v1.0');
  BlockRead(f, Mailcnt, 4);
  for T := 0 to Mailcnt - 1 do
  begin
    SetLength(MailEventData, T + 1);
    new(MailEventData[T]);

    BlockRead(f, MailEventData[T].triggerdate, SizeOf(TDateTime));
    BlockRead(f, MailEventData[T].processed, 1);
    ReadString(f, MailEventData[T].from);
    ReadString(f, MailEventData[T].email);

    ReadString(f, MailEventData[T].mailto);
    ReadString(f, MailEventData[T].mailto_email);

    ReadString(f, MailEventData[T].songattachment);
    ReadString(f, MailEventData[T].releaseattachment);

    ReadString(f, MailEventData[T].subject);
    ReadString(f, MailEventData[T].msgtext);
  end;
  CloseFile(f);
end;

procedure WriteDelayedMailEvents(fname: string);
var
  T: integer;
  f: file;
begin
  assignfile(f, fname);
  Rewrite(f, 1);
  WriteStringNoLength(f, 'WorldSentMailEventTABLE v1.0');
  BlockWrite(f, Mailcnt, 4);
  for T := 0 to Mailcnt - 1 do
  begin
    BlockWrite(f, MailEventData[T].triggerdate, SizeOf(TDateTime));
    BlockWrite(f, MailEventData[T].processed, 1);
    WriteString(f, MailEventData[T].from);
    WriteString(f, MailEventData[T].email);

    WriteString(f, MailEventData[T].mailto);
    WriteString(f, MailEventData[T].mailto_email);

    WriteString(f, MailEventData[T].songattachment);
    WriteString(f, MailEventData[T].releaseattachment);

    WriteString(f, MailEventData[T].subject);
    WriteString(f, MailEventData[T].msgtext);
  end;
  CloseFile(f);
end;

procedure ReadWorldEventData(fname: string);
var
  s: integer;
  f: file;
begin
  assignfile(f, fname);
  Reset(f, 1);
  GameWorldEventDataCNT := 0;
  Readheader(f, 'WorldEventDATAFILE v1.0');
  BlockRead(f, GameWorldEventDataCNT, 4);

  for s := 0 to GameWorldEventDataCNT - 1 do
  begin
    SetLength(GameWorldEventData, s + 1);
    new(GameWorldEventData[s]);
    ReadString(f, GameWorldEventData[s].event_title);
    ReadString(f, GameWorldEventData[s].event_text);

    BlockRead(f, GameWorldEventData[s].processed, 1);
    BlockRead(f, GameWorldEventData[s].Visible, 1);
    BlockRead(f, GameWorldEventData[s].Event_Type, 4);
    BlockRead(f, GameWorldEventData[s].index_data, 4);
    BlockRead(f, GameWorldEventData[s].event_date, SizeOf(TDateTime));
  end;
  CloseFile(f);
end;

procedure WriteWorldEventData(fname: string);
var
  s: integer;
  f: file;
begin
  assignfile(f, fname);
  Rewrite(f, 1);
  WriteStringNoLength(f, 'WorldEventDATAFILE v1.0');
  BlockWrite(f, GameWorldEventDataCNT, 4);
  for s := 0 to GameWorldEventDataCNT - 1 do
  begin
    WriteString(f, GameWorldEventData[s].event_title);
    WriteString(f, GameWorldEventData[s].event_text);
    BlockWrite(f, GameWorldEventData[s].processed, 1);
    BlockWrite(f, GameWorldEventData[s].Visible, 1);
    BlockWrite(f, GameWorldEventData[s].Event_Type, 4);
    BlockWrite(f, GameWorldEventData[s].index_data, 4);
    BlockWrite(f, GameWorldEventData[s].event_date, SizeOf(TDateTime));
  end;
  CloseFile(f);
end;

function GetReleaseDetailsText(remixesrequested: Boolean;
  recordlabel: IXMLRecordLabelType; Release: IXMLReleaseType): string;
var
  temp: string;
  z, trackcnt, x: integer;
  labelmanagerslist: string;
  remixcnt: integer;
  remixers: TStrings;
  media: string;
  thelabelmanagers: TStrings;
  stores: TStrings;
begin
  thelabelmanagers := TStringlist.Create;
  stores := TStringlist.Create;
  for x := 0 to gamemusicshops.Count - 1 do
  begin
    if CheckReleaseDistribution(Release, gamemusicshops.store[x]) = True then
      stores.Add(gamemusicshops.store[x].Name);
  end;

  for x := 0 to recordlabel.LabelManagers.Count - 1 do
  begin
    thelabelmanagers.Add(recordlabel.LabelManagers.Person[x]);
  end;
  remixers := TStringlist.Create;
  labelmanagerslist := ListTStrings(thelabelmanagers);
  if Release.format = 'Digital' then
    media := 'DIGITAL'
  else if Release.format = 'Vinyl' then

    media := 'VINYL'
  else if Release.format = 'CD' then

    media := 'CD';

  if remixesrequested = True then
    temp := GetStaticTextString(gamemailtext,
      'LABELMAIL_FINAL_RELEASE_DETAILS_REMIXES_' + media)
  else

    temp := GetStaticTextString(gamemailtext,
      'LABELMAIL_FINAL_RELEASE_DETAILS_NO_REMIXES_' + media);

  if remixesrequested = True then
  begin
    remixcnt := 0;
    for x := 0 to Release.Tracklist.Count - 1 do
    begin
      for z := 0 to Release.Tracklist.Disc[x].Count - 1 do
      begin
        if Release.Tracklist.Disc[x].Track[z].Param <> '' then
        begin
          if remixers.IndexOf(Release.Tracklist.Disc[x].Track[z].Param) = -1
          then
            remixers.Add(Release.Tracklist.Disc[x].Track[z].Param);
          inc(remixcnt);
        end;
      end;
    end;

  end;
  for x := 0 to Release.Tracklist.Count - 1 do
  begin
    for z := 0 to Release.Tracklist.Disc[x].Count - 1 do
    begin
      inc(trackcnt);
    end;
  end;

  if remixcnt = 1 then
    temp := StringReplace(temp, '%REMIXES%', 'a remix', [rfReplaceAll])
  else if remixcnt > 1 then
    temp := StringReplace(temp, '%REMIXES%', 'remixes', [rfReplaceAll]);

  temp := StringReplace(temp, '%STOCKSHOPS%', ListTStringsNewLine(stores),
    [rfReplaceAll]);

  temp := StringReplace(temp, '%PLAYERNAME%', player.FirstName, [rfReplaceAll]);
  temp := StringReplace(temp, '%RELEASETITLEFULL%',
    GetReleaseTitle(Release, gamerecordlabels, False), [rfReplaceAll]);
  temp := StringReplace(temp, '%LABELMANAGERS%', labelmanagerslist,
    [rfReplaceAll]);
  temp := StringReplace(temp, '%RELEASENAME%', GetReleaseArtist(Release) + ' - '
    + Release.title, [rfReplaceAll]);

  temp := StringReplace(temp, '%PRESSEDCOUNT%', IntToStr(Release.CopiesMade),
    [rfReplaceAll]);
  temp := StringReplace(temp, '%REPCOUNT%', IntToStr(Release.NumberOfPressings),
    [rfReplaceAll]);
  temp := StringReplace(temp, '%NUMTRACKS%', IntToStr(trackcnt),
    [rfReplaceAll]);
  temp := StringReplace(temp, '%FORMAT%', Release.format + ' - ' +
    Release.formatsubtype, [rfReplaceAll]);
  temp := StringReplace(temp, '%TRACKLIST%', GetTrackList(Release),
    [rfReplaceAll]);
  temp := StringReplace(temp, '%CATNO%', GetCatalogNo(Release,
    gamerecordlabels), [rfReplaceAll]);

  temp := StringReplace(temp, '%GENRE%', Release.genre, [rfReplaceAll]);
  temp := StringReplace(temp, '%RELEASEDATE%', Release.ReleaseDate,
    [rfReplaceAll]);
  if remixesrequested = True then
    temp := StringReplace(temp, '%REMIXERLIST%', ListTStrings(remixers),
      [rfReplaceAll]);
  temp := ReplaceRandomTextGeneric(temp, gamemailtext);
  Result := temp;
  thelabelmanagers.Free;
  stores.Free;
  remixers.Free;
end;

function GetLabelNotificationTextAboutCompilation
  (recordlabel: IXMLRecordLabelType; Release: IXMLReleaseType): string;
var
  temp: string;
  z, x, labelind: integer;
  labelname: string;
  playertracklist: TStrings;
  tempsong: IXMLSongType;
  thelabelmanagers: TStrings;
begin
  playertracklist := TStringlist.Create;
  labelind := GetArtistLabelIndex(Playerband.Name, gamerecordlabels);
  if labelind <> -1 then
  begin
    labelname := gamerecordlabels.recordlabel[labelind].Name;
  end;

  if labelname = recordlabel.Name then
    temp := GetStaticTextString(gamemailtext,
      'LABELMAIL_COMPILATION_APPEARANCE_OWNLABEL')
  else
    temp := GetStaticTextString(gamemailtext,
      'LABELMAIL_COMPILATION_APPEARANCE_FOREIGNLABEL');

  thelabelmanagers := TStringlist.Create;

  for x := 0 to recordlabel.LabelManagers.Count - 1 do
  begin
    thelabelmanagers.Add(recordlabel.LabelManagers.Person[x]);
  end;
  // scan through tracklist
  playertracklist := TStringlist.Create;
  for z := 0 to Release.Tracklist.Count - 1 do
  begin
    for x := 0 to Release.Tracklist.Disc[z].Count - 1 do
    begin
      tempsong := GetSongFromRelease(Release, Release.Tracklist.Disc[z].Track
        [x], gamesongs);
      if tempsong.artist = Playerband.Name then
      begin
        playertracklist.Add(Release.Tracklist.Disc[z].Track[x].text);
      end;
    end;
  end;

  temp := ReplaceRandomTextGeneric(temp, gamemailtext);

  temp := StringReplace(temp, '%PLAYERNAME%', player.FirstName, [rfReplaceAll]);
  temp := StringReplace(temp, '%COMPILATIONNAME%', Release.title,
    [rfReplaceAll]);
  temp := StringReplace(temp, '%RECORDLABEL%', recordlabel.Name,
    [rfReplaceAll]);
  temp := StringReplace(temp, '%TRACKSLIST%', playertracklist.text,
    [rfReplaceAll]);
  temp := StringReplace(temp, '%ONEMANAGER%', thelabelmanagers[0],
    [rfReplaceAll]);
  temp := StringReplace(temp, '%RELEASEDATE%', Release.ReleaseDate,
    [rfReplaceAll]);
  Result := temp;
  playertracklist.Free;
end;

function GetLabelResponseTextForRelease(remixesrequested: Boolean;
  recordlabel: IXMLRecordLabelType; Release: IXMLReleaseType): string;
var
  temp: string;
  z, trackcnt, x: integer;
  labelmanagerslist: string;
  remixers: TStrings;
  thelabelmanagers: TStrings;
begin
  thelabelmanagers := TStringlist.Create;
  remixers := TStringlist.Create;

  for x := 0 to recordlabel.LabelManagers.Count - 1 do
  begin
    thelabelmanagers.Add(recordlabel.LabelManagers.Person[x]);
  end;

  labelmanagerslist := ListTStrings(thelabelmanagers);

  if remixesrequested = True then
    temp := GetStaticTextString(gamemailtext,
      'LABELMAIL_RESPONSE_SUBMITTED_REMIXES_REQUESTED')
  else

    temp := GetStaticTextString(gamemailtext,
      'LABELMAIL_RESPONSE_SUBMITTED_NO_REMIXES');
  trackcnt := 0;
  temp := ReplaceRandomTextGeneric(temp, gamemailtext);

  temp := StringReplace(temp, '%PLAYERNAME%', player.FirstName, [rfReplaceAll]);

  temp := StringReplace(temp, '%LABELMANAGERS%', labelmanagerslist,
    [rfReplaceAll]);
  temp := StringReplace(temp, '%RELEASENAME%', GetReleaseArtist(Release) + ' - '
    + Release.title, [rfReplaceAll]);
  Result := temp;
end;

procedure CheckForDigitalReRelease(date: TDateTime);
var
  ReReleaseLabelsList: TStrings;
  VinylCDUIDList: TStrings;
  h: integer;
  labelname, labelchosen: string;
  labeldata: IXMLRecordLabelType;
  reldata: IXMLReleaseType;
  relind: integer;
  ReleaseDate: TDateTime;
  digirel: IXMLReleaseType;
  choosetodoit: integer;
begin

  choosetodoit := random(1450);
  // Don't do it too often so that the digital re-releases
  // will appear gradually
  Debug('Choosetodoit: ' + IntToStr(choosetodoit) + ' / 1450');
  if choosetodoit < 1400 then
    exit;

  Debug('CheckForDigitalReRelease() ---');
  ReReleaseLabelsList := TStringlist.Create;
  VinylCDUIDList := TStringlist.Create;
  for h := 0 to gamerecordlabels.Count - 1 do
  begin
    if gamerecordlabels.recordlabel[h].ReleaseVinylsDigitally = True then
    begin
      if (date >= strtodate(gamerecordlabels.recordlabel[h]
        .DigitalReleaseStartDate)) then
      begin
        ReReleaseLabelsList.Add(gamerecordlabels.recordlabel[h].Name);
      end;
    end;
  end;
  Debug(IntToStr(ReReleaseLabelsList.Count) + ' labels to pick from.');
  if ReReleaseLabelsList.Count = 0 then
  begin
    Debug('No labels to choose from -- EXIT()');
    exit;
  end;
  labelchosen := ReReleaseLabelsList[random(ReReleaseLabelsList.Count)];

  Debug('Chose label: ' + labelchosen);
  Debug('Parsing through discography to get potential releases for WEB');
  for h := 0 to gamereleases.Count - 1 do
  begin
    if (gamereleases.Release[h].recordlabel = labelchosen) and
      ((gamereleases.Release[h].format = 'CD') or
      (gamereleases.Release[h].format = 'Vinyl')) and
      (gamereleases.Release[h].parentuid = '') then
    begin
      if (gamereleases.Release[h].DigitalUID = '') then
        VinylCDUIDList.Add(gamereleases.Release[h].releaseuid);
    end;

  end;
  if VinylCDUIDList.Count = 0 then
  begin
    Debug('No digital re-releases left to do! EXIT()');
    exit;
  end;

  Debug(IntToStr(VinylCDUIDList.Count) + ' releases found for re-release.');
  relind := random(VinylCDUIDList.Count);
  Debug('Chose release with UID: ' + VinylCDUIDList[relind]);
  reldata := FindReleaseByUID(gamerecordlabels, gamereleases,
    VinylCDUIDList[relind]);
  if reldata <> nil then
  begin
    ReleaseDate := incday(date, 5 + random(14));

    labeldata := FindRecordLabel(reldata.recordlabel, gamerecordlabels);
    if labeldata <> nil then
    begin
      labelname := labeldata.DigitalReleaseSublabel;
      if labelname = '' then
        Debug('Self re-release')
      else
        Debug('Re-releasing on ' + labelname);

      digirel := CreateDigitalReIssue(reldata, ReleaseDate, gameartists,
        gamereleases, gamesongs, gamerecordlabels, labelname, False);

      digirel.ReleaseDate := SetReleaseDate(ReleaseDate, digirel);
      Debug('Releasedate: ' + digirel.ReleaseDate);

      AddSingleReleaseAsTransaction(digirel);
    end;

  end;
  Debug('Digital Re-Release routine() DONE');
  ReReleaseLabelsList.Free;
  VinylCDUIDList.Free;
end;

(*

  Reworking this funcion for better player release sales
  and also generating sales on all releases equally instead of discriminating them
  like crazy

*)

procedure GenerateUnreleasedTracks(dateref: TDateTime);
var
  thesong: IXMLSongType;
  artind, z, x, u: integer;
  artist: IXMLBandtype;
  artistlist: TStrings;
  aliasind: integer;
  foundwithalias: Boolean;
  choice: integer;
  Count: integer;
begin

  artistlist := TStringlist.Create;
  for u := 0 to gameartists.Count - 1 do
  begin
    if (gameartists.band[u].BandMainGenre = Playerband.BandMainGenre) and
      (gameartists.band[u].BandSubGenre = Playerband.BandSubGenre) and
      (gameartists[u].Name <> Playerband.Name) then
      artistlist.Add(gameartists[u].Name);
  end;
  u := random(artistlist.Count);
  x := getartistindex(artistlist[u], gameartists, foundwithalias, aliasind);
  artist := gameartists.band[x];
  choice := random(5500);
  if choice < 430 then
  begin
    Count := 4 + random(6);
    for z := 0 to Count - 1 do
    begin
      thesong := gamesongs.Add;
      thesong := XMLGenerateNewTrack(gameartists, False, '', artist.Name, '',
        '', '', '', '', gamesongs, dateref);
      thesong.composeyear := YearOf(dateref);
      // debug('Generated unreleased song: '+BuildTrackTitle(thesong));
      form24.logmessage(artist.Name + ': Generated unreleased song "' +
        BuildTrackTitle(thesong) + '"');
    end;
    UpdateSongCache(gamesongs);
  end;
  artistlist.Free;
end;

procedure CheckStockConsistency(crelease: IXMLReleaseType);
var
  z, x: integer;
  copiestotal, copy_match, CopiesSold, copiesavail, copiescounted: integer;
begin

  if crelease.format <> 'Digital' then
  begin
    copiestotal := crelease.CopiesMade;
    CopiesSold := crelease.CopiesSold;
    copiesavail := crelease.CopiesAvailable;
    copiescounted := 0;
    for z := 0 to gamemusicshops.Count - 1 do
    begin
      for x := 0 to gamemusicshops.store[z].MusicStockList.Count - 1 do
      begin
        if gamemusicshops.store[z].MusicStockList.ReleaseID[x].text = crelease.releaseuid
        then
        begin
          copiescounted := copiescounted + gamemusicshops.store[z]
            .MusicStockList.ReleaseID[x].PhysicalCopies;
        end;
      end;
    end;
    copy_match := CopiesSold + copiescounted + copiesavail;
    auxdebug('CheckStockConsistency: ' + GetReleaseTitle(crelease,
      gamerecordlabels, False) + ':');
    if copy_match <> copiestotal then
    begin
      auxdebug('Inconsistent statistics! Numbers not adding up...');
      auxdebug('---------------------------------------');
      auxdebug('CopiesTotal:       ' + IntToStr(copiestotal));
      auxdebug('Counted from data: ' + IntToStr(copy_match));
      auxdebug('CopiesSold:        ' + IntToStr(CopiesSold));
      auxdebug('CopiesAvailable:   ' + IntToStr(copiesavail));
      auxdebug('CopiesCounted:     ' + IntToStr(copiescounted));
      auxdebug('---------------------------------------');
    end
    else if copy_match = copiestotal then
    begin
      auxdebug('Stock data OK');
      auxdebug('CopiesTotal:       ' + IntToStr(copiestotal));
      auxdebug('Counted from data: ' + IntToStr(copy_match));
    end;
  end;

end;

(*

  Function optimized with ChatGPT,
  it can be tricky to do optimizations for such big functions
  as sometimes the AI gets confused and starts spewing Python nonsense
  or some other programming language


*)

procedure CalculateReleaseSale(date: TDateTime; suppliedreleaseuid: string;
  theshop: IXMLStoreType; thestorerel: IXMLReleaseIDType);
var
  ratingData: TReleaseRating;
  potentialBuyers, totalSales, totalPrice: extended;
  labelCut, artistCut: single;
  therelease: IXMLReleaseType;
  formatIndex, trackCount, labelIndex, artistIndex: integer;
  distributedCash, priceMultiplier: extended;
  releaseStockAvailable, isDigital: Boolean;
  storeSales: IXMLSalesType;
  globalsales: IXMLCountryDataType;
  recordlabel: IXMLRecordLabelType;
  artistContract: IXMLContractType;
  artistAliasFound: Boolean;
  aliasIndex: integer;

  function CalculatePotentialBuyers(rating: integer): extended;
  begin
    case rating of
      95 .. 100:
        Result := 1 + random(14000);
      90 .. 94:
        Result := 1 + random(12500);
      80 .. 89:
        Result := 1 + random(8250);
      70 .. 79:
        Result := 1 + random(4550);
      50 .. 69:
        Result := 1 + random(2250);
      40 .. 49:
        Result := 1 + random(1150);
      30 .. 39:
        Result := 1 + random(750);
      20 .. 29:
        Result := 1 + random(470);
      10 .. 19:
        Result := 1 + random(250);
      1 .. 9:
        Result := 1 + random(100);
    else
      Result := 0;
    end;
  end;

  function CalculateTotalPrice: extended;
  var
    Y, x: integer;
  begin
    if isDigital then
    begin
      if theshop.DigitalFormats.Count > 0 then
      begin
        formatIndex := random(theshop.DigitalFormats.Count);
        priceMultiplier := theshop.DigitalFormats.format[formatIndex]
          .Pricepertrack;
        trackCount := 0;
        for Y := 0 to therelease.Tracklist.Count - 1 do
          for x := 0 to therelease.Tracklist.Disc[Y].Count - 1 do
            inc(trackCount);
        Result := priceMultiplier * trackCount;
      end
      else
        Result := 0;
    end
    else
      Result := thestorerel.PhysicalCopyPrice;
  end;

  procedure ProcessPhysicalSales;
  var
    restockDate: TDateTime;
    releaseIndex: integer;
  begin
    if thestorerel.PhysicalCopies >= Trunc(potentialBuyers) then
    begin
      thestorerel.PhysicalCopies := thestorerel.PhysicalCopies -
        Trunc(potentialBuyers);
      // Dec(thestorerel.PhysicalCopies, Trunc(potentialBuyers));
    end
    else
    begin
      potentialBuyers := thestorerel.PhysicalCopies;
      thestorerel.PhysicalCopies := 0;
      releaseIndex := findreleaseindexbyuid(gamerecordlabels, gamereleases,
        thestorerel.text);
      restockDate := incday(date, 7 + random(14));
      thestorerel.NextRestockDate := datetostr(restockDate);
      AddGameWorldEvent(restockDate, '', False,
        EVENT_TYPE_STORE_RESTOCK_RELEASE, releaseIndex, '');
    end;
  end;

  procedure DistributeRevenue;
  begin
    totalSales := potentialBuyers * totalPrice;
    storeSales := therelease.FinanceData.Add;
    storeSales.date := datetostr(date);
    globalsales := storeSales.Add;
    globalsales.Name := theshop.Name;
    globalsales.amount := Round(totalSales);
    globalsales.Units := Round(potentialBuyers);

    distributedCash := totalSales;
    labelIndex := GetRecordLabelIndex(therelease.recordlabel, gamerecordlabels);
    artistIndex := getartistindex(therelease.artist, gameartists,
      artistAliasFound, aliasIndex);
    recordlabel := gamerecordlabels[labelIndex];

    artistContract := FasterGetRecordContractInLabel(therelease.artist,
      recordlabel, gamerecordlabels);
    if assigned(artistContract) and (artistIndex <> -1) then
    begin
      DivideSales(artistContract.ReleaseRoyalty_Artist,
        artistContract.ReleaseRoyalty_Label, labelCut, artistCut, totalSales);
      recordlabel.Cash := recordlabel.Cash + Trunc(labelCut);
      gameartists.band[artistIndex].Cash := gameartists.band[artistIndex].Cash +
        Trunc(artistCut);
      if therelease.artist = Playerband.Name then
        RecordFinancialTransaction(date,
          'Sales: ' + GetReleaseArtist(therelease) + ' - ' + therelease.title +
          ' (' + theshop.Name + ')', therelease.recordlabel,
          DIRECTION_FLAG_CREDIT, artistCut);
    end
    else if artistIndex <> -1 then
    begin
      DivideSales(0.50, 0.50, labelCut, artistCut, totalSales);
      recordlabel.Cash := recordlabel.Cash + Trunc(labelCut);
      gameartists.band[artistIndex].Cash := gameartists.band[artistIndex].Cash +
        Trunc(artistCut);
    end
    else
    begin
      recordlabel.Cash := recordlabel.Cash + Trunc(totalSales);
    end;
  end;

begin
  therelease := FindReleaseByUID(gamerecordlabels, gamereleases,
    suppliedreleaseuid);
  Debug('Calculating release sales for : ' + GetReleaseTitle(therelease,
    gamerecordlabels, True));
  if not assigned(therelease) or therelease.CDrFlag then
    exit;

  QuickCalculateRatings(gamesongs, therelease, ratingData);
  isDigital := therelease.format = 'Digital';

  if isDigital then
    potentialBuyers := CalculatePotentialBuyers(ratingData.rating_overall)
  else
    potentialBuyers := thestorerel.PhysicalCopies;

  if potentialBuyers > 0 then
  begin
    totalPrice := CalculateTotalPrice;

    if isDigital then
    begin
      if totalPrice > 0 then
        DistributeRevenue;
    end
    else
    begin
      ProcessPhysicalSales;
      if potentialBuyers > 0 then
        DistributeRevenue;
    end;

    therelease.CopiesSold := therelease.CopiesSold + Trunc(potentialBuyers);
  end;
end;

(* procedure CalculateReleaseSale(date: TDateTime; suppliedreleaseuid: string;
  theshop: IXMLStoreType; thestorerel: IXMLReleaseIDType);
  var
  rating_overall, rating_songquality, rating_melody, rating_variation: integer;
  therelease: IXMLReleaseType;
  worldpopulation: extended;
  relindex: integer;
  labelind, artistind, daysbetweenrelease: integer;
  batchorderdate: TDateTime;
  genreind, genresubind: integer;
  daily, monthly, weekly: single;
  labelcut, artistcut: single;
  therecordlabel: IXMLRecordLabelType;
  rating_originality, rating_recordquality: integer;
  tehcontract: IXMLContractType;
  formatind, trackcnt: integer;
  floatmod, floatmod2: extended;
  popfloat, multiplier: extended;
  pricemulti, popularitydivider: extended;
  thesales: IXMLSalesType;
  salesdone: boolean;
  globalsales: IXMLCountryDataType;
  sales, totalprice: extended;
  oldbuyers, potentialbuyers: extended;
  distributedcash: extended;
  foundwithalias: boolean;
  aliasind: integer;
  ratingdata: TReleaseRating;
  bandrating: integer;
  y, x, z, t: integer;
  begin

  // theshop := gamemusicshops.Store[random(gamemusicshops.Count)];
  // if theshop.musicstocklist.Count = 0 then
  //  begin
  //   exit;
  // end;

  //  thestorerel := theshop.MusicStockList.ReleaseID[random(
  //    theshop.MusicStockList.Count)];

  therelease := FindReleaseByUID(gamerecordlabels, gamereleases,
  suppliedreleaseuid);
  // form24.LogMessage('Processing sales for ' + getreleasetitle(therelease, gamerecordlabels));
  if (therelease <> nil) and (therelease.CDrFlag = False) then
  begin
  QuickCalculateRatings(gamesongs, therelease, ratingdata);

  if therelease.format <> 'Digital' then
  begin
  potentialbuyers :=
  random(thestorerel.PhysicalCopies);
  if thestorerel.PhysicalCopies = 1 then
  begin
  potentialbuyers := 1;
  //  Debug('Selling the last copy in stock.');

  end;
  end
  else
  begin
  // Digital copies are difficult because
  // you can't use the physical copy amount
  // joten vedetään lukuja hatusta
  if ratingdata.rating_overall >= 95 then
  potentialbuyers := 1 + random(4000)
  else if (ratingdata.rating_overall > 90) and (ratingdata.rating_overall <
  95) then
  potentialbuyers := 1 + random(2500)
  else if (ratingdata.rating_overall <= 90) and (ratingdata.rating_overall >
  80) then
  potentialbuyers := 1 + random(1250)
  else if (ratingdata.rating_overall <= 80) and (ratingdata.rating_overall >
  70) then
  potentialbuyers := 1 + random(550)
  else if (ratingdata.rating_overall <= 70) and (ratingdata.rating_overall >
  50) then
  potentialbuyers := 1 + random(250)
  else if (ratingdata.rating_overall <= 50) and (ratingdata.rating_overall >
  40) then
  potentialbuyers := 1 + random(150)
  else if (ratingdata.rating_overall <= 40) and (ratingdata.rating_overall >
  30) then
  potentialbuyers := 1 + random(75)
  else if (ratingdata.rating_overall <= 30) and (ratingdata.rating_overall >
  20) then
  potentialbuyers := 1 + random(47)
  else if (ratingdata.rating_overall <= 20) and (ratingdata.rating_overall >
  10) then
  potentialbuyers := 1 + random(25)
  else if (ratingdata.rating_overall <= 10) and (ratingdata.rating_overall >
  0) then
  potentialbuyers := 1 + random(18);
  // Debug('A Hole in the sales calculation vittuperse system: The rating "'
  //   + inttostr(ratingdata.rating_overall) + '" is not covered!');

  //floatmod := random(100) / 25;
  oldbuyers := potentialbuyers;
  // debug('OldBuyers: ' + IntToStr(trunc(oldbuyers)));
  // potentialbuyers := floatmod * potentialbuyers;
  // debug('PotentialBuyers: ' + IntToStr(trunc(potentialbuyers)));
  end;

  //   debug('PotentialBuyers: ' + IntToStr(trunc(potentialbuyers)));
  // randomly set file format that was bought
  if therelease.format = 'Digital' then
  begin
  if (theshop.DigitalFormats.Count > 0) then
  begin
  formatind := random(theshop.DigitalFormats.Count);
  pricemulti := theshop.DigitalFormats.Format[formatind].Pricepertrack;
  trackcnt := 0;
  for y := 0 to therelease.Tracklist.Count - 1 do
  begin
  for x := 0 to therelease.Tracklist.Disc[y].Count - 1 do
  begin
  trackcnt := trackcnt + 1;
  end;
  end;
  totalprice := pricemulti * trackcnt;
  end
  else
  begin
  potentialbuyers := 0;
  exit;
  end;

  end
  else
  begin
  totalprice := thestorerel.PhysicalCopyPrice;
  end;

  if trunc(potentialbuyers) > 0 then
  begin
  // debug(GetReleaseTitle(therelease, gamerecordlabels, True) +
  //   ' sold ' + floattostr(potentialbuyers) + ' copies this week.');

  if therelease.format <> 'Digital' then
  begin
  salesdone := false;
  //  Debug('Sold ' + inttostr(trunc(potentialbuyers)) +
  //    ' copies of this record.');
  if (thestorerel.NextRestockDate = '') and (thestorerel.PhysicalCopies >=
  potentialbuyers) then
  begin

  thestorerel.PhysicalCopies :=
  thestorerel.PhysicalCopies - trunc(potentialbuyers);
  //    Debug('SALESCALC - Physicalcopies reduced by ' +
  //      inttostr(Trunc(potentialbuyers)) + ', now - ' +
  //      inttostr(thestorerel.PhysicalCopies) + ' left');
  salesdone := true;
  if thestorerel.PhysicalCopies <= 0 then
  begin
  //      debug('PERKELE TOTAL WENT VITTU PERSEELLEEN SAATANA');
  //      debug('copies = ' + IntToStr(thestorerel.PhysicalCopies));
  end;

  end
  else
  begin
  //   debug('Unable to sell copies since this store is out of stock.');
  //   debug('New batch arrives on: ' + thestorerel.NextRestockDate);
  potentialbuyers := 0.0;
  end;

  if (thestorerel.PhysicalCopies <= 0) and
  (thestorerel.NextRestockDate = '') then
  begin
  thestorerel.PhysicalCopies := 0;
  //  debug('Completely sold out this release, order new batch...');
  // potentialbuyers := 0.0;
  relindex := findreleaseindexbyuid(gamerecordlabels,
  gamereleases, thestorerel.Text);
  batchorderdate := incday(date, 7 + random(14));
  thestorerel.NextRestockDate :=
  datetostr(batchorderdate);
  if therelease.CopiesAvailable > 0 then
  begin
  //  debug('New batch arrives on ' + datetostr(batchorderdate) +
  //    ', ' + IntToStr(daysbetween(date, batchorderdate)));
  addgameworldevent(batchorderdate, '', False,
  EVENT_TYPE_STORE_CHECK_STOCKS,
  relindex, '');
  end
  else
  begin
  // debug('No copies available, record label needs to issue a new pressing batch.');

  if therelease.NumberOfPressings > therelease.PressingsDone then
  begin

  addgameworldevent(batchorderdate, '', False,
  EVENT_TYPE_STORE_RESTOCK_RELEASE,
  relindex, '');
  end
  else
  begin
  //   debug('Used up all pressings! SHIT! LOL!');
  thestorerel.NextRestockDate := '';
  end;

  end;

  end
  else if (thestorerel.PhysicalCopies <= trunc(potentialbuyers)) and
  (thestorerel.NextRestockDate = '') and
  (therelease.pressingsdone <= therelease.numberofpressings) and
  (salesdone = false) then
  begin
  //  debug('Less than sold copies (' + IntToStr(trunc(potentialbuyers)) +
  //    ' vs ' + IntToStr(thestorerel.PhysicalCopies) +
  //    ') available, selling out of stock and ordering new batch.');
  //   debug('Pressings status: ' + IntToStr(therelease.pressingsdone) +
  //     ' / ' + IntToStr(therelease.NumberOfPressings));
  potentialbuyers :=
  thestorerel.PhysicalCopies;
  thestorerel.PhysicalCopies := 0;
  // AuxDebug('SALESCALC -- PhysicalCopies reset to 0');
  relindex := findreleaseindexbyuid(gamerecordlabels,
  gamereleases, thestorerel.Text);
  if (therelease.CopiesAvailable > 0) then
  begin
  batchorderdate := incday(date, 7 + random(14));
  thestorerel.NextRestockDate :=
  datetostr(batchorderdate);
  //  debug('New batch arrives on ' + datetostr(batchorderdate) +
  //   ', ' + IntToStr(daysbetween(date, batchorderdate)));
  if (therelease.pressingsdone = therelease.numberofpressings) and
  (therelease.copiesavailable = 0) then
  begin
  // debug('Cannot order any more pressings because this is all done now.');
  thestorerel.NextRestockDate := '';
  end
  else

  addgameworldevent(batchorderdate, '', False,
  EVENT_TYPE_STORE_CHECK_STOCKS,
  relindex, '');
  end
  else
  begin

  //   debug('NumPressings: ' + IntToStr(therelease.NumberOfPressings) +
  //     ' / NumDone: ' + IntToStr(therelease.PressingsDone));
  if therelease.PressingsDone < therelease.NumberOfPressings then
  begin

  batchorderdate := incday(date, 1 + random(2));
  thestorerel.NextRestockDate :=
  datetostr(batchorderdate);
  //  debug('Restock occurs on ' + datetostr(batchorderdate) +
  //    ', ' + IntToStr(daysbetween(date, batchorderdate)));
  addgameworldevent(batchorderdate, '', False,
  EVENT_TYPE_STORE_RESTOCK_RELEASE,
  relindex, '');

  end;

  //thestorerel.NextRestockDate := '';
  end;

  end;

  end;

  AuxDebug('SALES_CALC -- Copies sold: ' + inttostr(Trunc(potentialbuyers)));
  therelease.CopiesSold := therelease.CopiesSold + trunc(potentialbuyers);
  //   CheckStockConsistency(therelease);
  //
  end;
  if potentialbuyers > 0.0 then
  begin
  thesales := therelease.FinanceData.Add;
  thesales.Date := datetostr(date);
  globalsales := thesales.Add;
  globalsales.Name := theshop.Name;
  sales := totalprice * round(potentialbuyers);
  // debug('Sales amount: ' + format('%0.2m', [sales]));

  globalsales.Amount := round(sales);
  globalsales.Units := Round(potentialbuyers);

  distributedcash := distributedcash + sales;

  labelind := GetRecordLabelIndex(therelease.RecordLabel, gamerecordlabels);

  artistind := getartistindex(therelease.Artist, gameartists,foundwithalias,aliasind);

  therecordlabel := gamerecordlabels[labelind];

  tehcontract := FasterGetRecordContractInLabel(therelease.Artist,
  therecordlabel, gamerecordlabels);

  if (tehcontract <> nil) and (artistind <> -1) and (sales > 0) then
  begin
  DivideSales(tehcontract.Releaseroyalty_artist,
  tehcontract.Releaseroyalty_label, labelcut, artistcut,
  sales);
  therecordlabel.Cash := therecordlabel.cash + trunc(labelcut);
  gameartists.band[artistind].Cash :=
  gameartists.band[artistind].Cash + trunc(artistcut);
  if therelease.artist = playerband.Name then
  begin
  //   debug('Player got cash! -- ' + format('%0.0m', [artistcut]));
  recordfinancialtransaction(game_date,
  'Sales: ' + GetReleaseartist(therelease) + ' - ' + therelease.title
  +
  ' (' + theshop.Name + ')',
  therelease.recordlabel,
  DIRECTION_FLAG_CREDIT, artistcut);
  end;

  end
  else
  begin
  if sales > 0 then
  begin
  // debug('Guest release');

  if artistind <> -1 then
  begin
  DivideSales(0.50,
  0.50, labelcut, artistcut,
  sales);
  therecordlabel.Cash := therecordlabel.cash + trunc(labelcut);
  gameartists.band[artistind].Cash :=
  gameartists.band[artistind].Cash + trunc(artistcut);
  //debug('50-50 split: ');
  //debug(therecordlabel.Name + ' gets ' + format('%0.0m', [labelcut]));
  //debug(gameartists.band[artistind].Name + ' gets ' +
  //  format('%0.0m', [artistcut]));

  if therelease.artist = playerband.Name then
  begin
  debug('Player got cash! -- ' + format('%0.0m', [artistcut]));
  recordfinancialtransaction(game_date,
  'Record sales from ' + theshop.Name,
  therelease.recordlabel,
  DIRECTION_FLAG_CREDIT, artistcut);
  end;

  end
  else
  begin
  debug('Record label ' + therecordlabel.Name + ' takes all cash ' +
  format('%0.0m', [sales]) + ' on release "' +
  getreleaseartist(therelease) + ' - ' + therelease.title + '"');
  therecordlabel.Cash := therecordlabel.cash + trunc(sales);
  end;

  end;
  end;
  end;
  //debug('copies sold: '+inttostr(therelease.copiessold));
  //  debug('money amount - '+inttostr(round(potentialbuyers))+' * '+format('%0.2m',[totalprice])+': '+format('%0.2m',[sales]));

  end
  else
  debug('Release UID "' + suppliedreleaseuid + '" was not found!');

  end; *)

function GetReleasesListOld(curdate: TDateTime): TStrings;
var
  releaseuidlist: TStrings;
  shopind, x, z, u: integer;
  daysbetweenrel: integer;
begin
  Result := TStringlist.Create;
  for u := 0 to gamereleases.Count - 1 do
  begin
    daysbetweenrel := daysbetween(curdate,
      strtodate(gamereleases.Release[u].ReleaseDate));
    if (daysbetweenrel > 240) and
      (gamereleases.Release[u].artist <> Playerband.Name) and
      (gamereleases.Release[u].ReleaseStatus = 'Released') and
      (gamereleases.Release[u].CDrFlag = False) then
    begin
      Result.Add(gamereleases.Release[u].releaseuid);
    end;
  end;

  // Select random shop to calculate sales on
  (*

    for x := 0 to gamemusicshops.count - 1 do
    begin
    for z := 0 to gamemusicshops.Store[x].MusicStockList.Count - 1 do
    begin
    if gamemusicshops.Store[x].MusicStockList.ReleaseID[z].text = selecteduid
    then
    begin
    Debug('Sales on ' + gamemusicshops.Store[x].Name);
    CalculateReleaseSale(curdate, selecteduid, gamemusicshops.Store[x],
    gamemusicshops.Store[x].MusicStockList.releaseid[z]);
    end;
    end;
    end;
  *)
end;

// Recent releases

function GetReleasesListRecent(curdate: TDateTime): TStrings;
var
  releaseuidlist: TStrings;
  shopind, x, z, u: integer;
  daysbetweenrel: integer;
begin
  Result := TStringlist.Create;
  for u := 0 to gamereleases.Count - 1 do
  begin
    daysbetweenrel := daysbetween(curdate,
      strtodate(gamereleases.Release[u].ReleaseDate));
    if (daysbetweenrel <= 240) and
      (gamereleases.Release[u].artist <> Playerband.Name) and
      (gamereleases.Release[u].ReleaseStatus = 'Released') and
      (gamereleases.Release[u].CDrFlag = False) then
    begin
      Result.Add(gamereleases.Release[u].releaseuid);
    end;
  end;

  // Select random shop to calculate sales on
  (*

    for x := 0 to gamemusicshops.count - 1 do
    begin
    for z := 0 to gamemusicshops.Store[x].MusicStockList.Count - 1 do
    begin
    if gamemusicshops.Store[x].MusicStockList.ReleaseID[z].text = selecteduid
    then
    begin
    Debug('Sales on ' + gamemusicshops.Store[x].Name);
    CalculateReleaseSale(curdate, selecteduid, gamemusicshops.Store[x],
    gamemusicshops.Store[x].MusicStockList.releaseid[z]);
    end;
    end;
    end;
  *)
end;

procedure CalculateReleaseSaleRecent(curdate: TDateTime; rellist: TStrings);
var
  shopind, x, z, u: integer;
  daysbetweenrel: integer;
  selecteduid: string;
  shoplist: TStrings;
  therel: IXMLReleaseType;
  shopforcalc: string;
  perffreq64, perfstarttime64: int64;
begin

  selecteduid := rellist[random(rellist.Count)];
  shoplist := TStringlist.Create;
  for x := 0 to gamemusicshops.Count - 1 do
  begin
    for z := 0 to gamemusicshops.store[x].MusicStockList.Count - 1 do
    begin
      if gamemusicshops.store[x].MusicStockList.ReleaseID[z].text = selecteduid
      then
      begin
        shoplist.Add(gamemusicshops.store[x].Name);
        // Debug('Sales on ' + gamemusicshops.Store[x].Name);
        // CalculateReleaseSale(curdate, selecteduid, gamemusicshops.Store[x],
        // gamemusicshops.Store[x].MusicStockList.releaseid[z]);
      end;
    end;
  end;

  if shoplist.Count = 0 then
  begin
    therel := FindReleaseByUID(gamerecordlabels, gamereleases, selecteduid);

    exit;
  end;
  shopind := random(shoplist.Count);
  shopforcalc := shoplist[shopind];
  for x := 0 to gamemusicshops.Count - 1 do
  begin
    if gamemusicshops.store[x].Name = shopforcalc then
    begin
      for z := 0 to gamemusicshops.store[x].MusicStockList.Count - 1 do
      begin
        if gamemusicshops.store[x].MusicStockList.ReleaseID[z].text = selecteduid
        then
        begin
          CalculateReleaseSale(curdate, selecteduid, gamemusicshops.store[x],
            gamemusicshops.store[x].MusicStockList.ReleaseID[z]);
          exit;
        end;
      end;
    end;
  end;
  shoplist.Free;
end;

// Older releases

procedure CalculateReleaseSaleOld(curdate: TDateTime; rellist: TStrings);
var
  x, z, u: integer;
  shopind, daysbetweenrel: integer;
  selecteduid: string;

  therel: IXMLReleaseType;
  shopforcalc: string;
  shoplist: TStrings;
begin

  selecteduid := rellist[random(rellist.Count)];
  shoplist := TStringlist.Create;
  for x := 0 to gamemusicshops.Count - 1 do
  begin
    for z := 0 to gamemusicshops.store[x].MusicStockList.Count - 1 do
    begin
      if gamemusicshops.store[x].MusicStockList.ReleaseID[z].text = selecteduid
      then
      begin
        shoplist.Add(gamemusicshops.store[x].Name);
        // Debug('Sales on ' + gamemusicshops.Store[x].Name);
        // CalculateReleaseSale(curdate, selecteduid, gamemusicshops.Store[x],
        // gamemusicshops.Store[x].MusicStockList.releaseid[z]);
      end;
    end;
  end;
  if shoplist.Count = 0 then
  begin
    therel := FindReleaseByUID(gamerecordlabels, gamereleases, selecteduid);
    exit;
  end;

  shopind := random(shoplist.Count);
  shopforcalc := shoplist[shopind];
  for x := 0 to gamemusicshops.Count - 1 do
  begin
    if gamemusicshops.store[x].Name = shopforcalc then
    begin
      for z := 0 to gamemusicshops.store[x].MusicStockList.Count - 1 do
      begin
        if gamemusicshops.store[x].MusicStockList.ReleaseID[z].text = selecteduid
        then
        begin
          CalculateReleaseSale(curdate, selecteduid, gamemusicshops.store[x],
            gamemusicshops.store[x].MusicStockList.ReleaseID[z]);
          exit;
        end;
      end;
    end;
  end;
  shoplist.Free;
end;

// Player releases

procedure CalculateReleaseSalePlayer(curdate: TDateTime);
var
  x, z, u: integer;
  shopind, daysbetweenrel: integer;
  selecteduid: string;
  releaseuidlist: TStrings;
  ind: integer;
  sales_throw: integer;
  sales_hit: integer;
  shopforcalc: string;
  shoplist: TStrings;
  relname: string;
  temprel: IXMLReleaseType;
begin
  shoplist := TStringlist.Create;
  releaseuidlist := TStringlist.Create;
  for u := 0 to gamereleases.Count - 1 do
  begin
    // DaysBetween := DaysBetween(curdate, strtodate(gamereleases.release[u].releasedate));
    if (gamereleases.Release[u].artist = Playerband.Name) and
      (gamereleases.Release[u].ReleaseStatus = 'Released') then
    begin
      temprel := gamereleases.Release[u];
      relname := GetReleaseTitle(temprel, gamerecordlabels, True);
      releaseuidlist.Add(gamereleases.Release[u].releaseuid);
    end;
  end;
  if releaseuidlist.Count = 0 then
    exit;
  ind := random(releaseuidlist.Count);
  selecteduid := releaseuidlist[ind];
  temprel := FindReleaseByUID(gamerecordlabels, gamereleases, selecteduid);
  relname := GetReleaseTitle(temprel, gamerecordlabels, True);
  for x := 0 to gamemusicshops.Count - 1 do
  begin
    for z := 0 to gamemusicshops.store[x].MusicStockList.Count - 1 do
    begin
      if gamemusicshops.store[x].MusicStockList.ReleaseID[z].text = selecteduid
      then
      begin
        shoplist.Add(gamemusicshops.store[x].Name);
        // Debug('Sales on ' + gamemusicshops.Store[x].Name);
        // CalculateReleaseSale(curdate, selecteduid, gamemusicshops.Store[x],
        // gamemusicshops.Store[x].MusicStockList.releaseid[z]);
      end;
    end;
  end;
  shopind := random(shoplist.Count);
  shopforcalc := shoplist[shopind];
  for x := 0 to gamemusicshops.Count - 1 do
  begin
    if gamemusicshops.store[x].Name = shopforcalc then
    begin
      for z := 0 to gamemusicshops.store[x].MusicStockList.Count - 1 do
      begin
        if gamemusicshops.store[x].MusicStockList.ReleaseID[z].text = selecteduid
        then
        begin
          sales_throw := random(100);
          sales_hit := random(100);
          if sales_throw > sales_hit then
          begin

            CalculateReleaseSale(curdate, selecteduid, gamemusicshops.store[x],
              gamemusicshops.store[x].MusicStockList.ReleaseID[z]);
            exit;
          end
          else
          begin
            // no sales
          end;

        end;
      end;
    end;
  end;

end;

// This function is becoming obsolete because release sales will be calculated globally
// by going through the music shop catalogues

// This will also include the player so there's no need to do it this way

(*
  procedure CalculateUserReleaseSales(date: TDateTime);
  var
  rating_overall, rating_songquality, rating_melody, rating_variation: integer;
  therelease: IXMLReleaseType;
  worldpopulation: extended;
  labelind, artistind, daysbetweenrelease: integer;
  daily, monthly, weekly: single;
  labelcut, artistcut: single;
  therecordlabel: IXMLRecordLabelType;
  rating_originality, rating_recordquality: integer;
  tehcontract: IXMLContractType;
  t: integer;
  begin
  worldpopulation := GetWorldPopulation;
  for t := 0 to gamereleases.Count - 1 do
  begin

  if (gamereleases.Release[t].Artist = playerband.Name) and
  (gamereleases.Release[t].ReleaseStatus = 'Released') then
  begin
  therelease := gamereleases.Release[t];
  debug('Calculating sales for ' + getreleasetitle(therelease,
  gamerecordlabels, True));
  rating_songquality := CalculateReleaseRating_SongQuality(therelease,
  gamesongs);

  rating_originality := CalculateReleaseRating_Originality(therelease,
  gamesongs);
  rating_melody := CalculateReleaseRating_melodyquality(therelease, gamesongs);
  rating_recordquality :=
  CalculateReleaseRating_RecordQuality(therelease, gamesongs);
  rating_variation := CalculateReleaseRating_Variation(therelease, gamesongs);

  daysbetweenrelease := DaysBetween(date, strtodate(therelease.releasedate));
  calculatereleasesalesglobal(gameartists,
  worldpopulation, therelease, daily, weekly, monthly, rating_songquality,
  rating_melody, rating_variation, rating_originality,
  rating_recordquality, daysbetweenrelease);
  //      Inc(weektotal, round(weekly));
  therelease.CopiesSold := therelease.copiessold + round(weekly);
  labelind  := GetRecordLabelIndex(therelease.RecordLabel, gamerecordlabels);
  artistind := getartistindex(therelease.Artist, gameartists);
  therecordlabel := gamerecordlabels[labelind];
  tehcontract := GetRecordContractInLabel(therelease.Artist,
  therelease.recordlabel, gamerecordlabels);
  debug('Artist: ' + therelease.artist);
  if (tehcontract <> nil) and (artistind <> -1) then
  begin
  DivideSales(tehcontract.Releaseroyalty_artist,
  tehcontract.Releaseroyalty_label, labelcut, artistcut,
  weekly * therelease.RetailPrice);
  therecordlabel.Cash := therecordlabel.cash + trunc(labelcut);
  AddMoneyToPlayer(trunc(artistcut), therecordlabel.Name);
  debug(format('Artist gets %0.2m (%0.2f%%)',
  [artistcut, tehcontract.releaseroyalty_artist * 100]));
  debug(format('Label gets %0.2m (%0.2f%%)',
  [labelcut, tehcontract.Releaseroyalty_label * 100]));
  end;

  end;

  end;

  end; *)

function GetEmailDataFromAddressbook(Name: string; mail: string)
  : IXMLAddressType;
var
  x: integer;
begin
  Result := nil;
  for x := 0 to gameplayermail.AddressBookDB.Count - 1 do
  begin
    if (gameplayermail.AddressBookDB.Address[x].Displayname = Name) and
      (gameplayermail.AddressBookDB.Address[x].EmailTarget = mail) then
    begin
      Result := gameplayermail.AddressBookDB.Address[x];
      exit;
    end;

  end;

end;

procedure ProcessWorldEventVisibility(date: TDateTime);
var
  z, x, T: integer;
  remixcnt, rel_index: integer;
  mailrespdate: TDateTime;
  mailtemp: IXMLMessageType;
  addrtemp: IXMLAddressType;
  relindex: integer;
  songind: integer;
  remixes: Boolean;
  remixresult: Boolean;
  catalogcheck: string;
  mailtexttemp: string;
  basesong, remix: IXMLSongType;
  therel: IXMLReleaseType;
  newdate: TDateTime;
  copiesordered: integer;
  reclabelind: integer;
  digirel: IXMLReleaseType;
  reclabel: IXMLRecordLabelType;
  songattachment: string;
begin
  for T := 0 to GameWorldEventDataCNT - 1 do
  begin
    if (GameWorldEventData[T].Visible = False) and
      (date = GameWorldEventData[T].event_date) and
      (GameWorldEventData[T].processed = False) then
    begin
      // event is triggered here
      case GameWorldEventData[T].Event_Type of
        EVENT_TYPE_COMP_NOTIFY:
          begin
            rel_index := GameWorldEventData[T].index_data;
            therel := gamereleases.Release[rel_index];
            Debug('notify about release: ' + GetReleaseTitle(therel,
              gamerecordlabels, True));
            mailrespdate := incday(date, 1 + random(2));
            Debug('notified on ' + datetostr(mailrespdate));
            reclabelind := GetRecordLabelIndex(therel.recordlabel,
              gamerecordlabels);
            reclabel := gamerecordlabels.recordlabel[reclabelind];
            SendDelayedMailToPlayer(mailrespdate, reclabel.Name,
              reclabel.Contact, 'Compilation appearance: ' + therel.title,
              GetLabelNotificationTextAboutCompilation(reclabel, therel));
            mailrespdate := incday(date, 1 + random(1));
            GameWorldEventData[T].processed := True;
          end;
        EVENT_TYPE_PROCESS_MAIL_SENT_BY_PLAYER:
          begin
            mailtemp := gameplayermail.Message
              [GameWorldEventData[T].index_data];
            Debug('Checking mail ... Subject="' + mailtemp.subject + '"');
            Debug('Mail directed to ' + mailtemp.To_.text + ' <' +
              mailtemp.To_.email + '>');
            // Find who this address belongs to
            Debug('Mail context type: ' +
              mailtemp.PlayerMailContextData.MailType);
            addrtemp := GetEmailDataFromAddressbook(mailtemp.To_.text,
              mailtemp.To_.email);
            if addrtemp <> nil then
            begin
              Debug('Got address data ... ');
              Debug('attachment_type: ' + addrtemp.AttachmentCategory);
              Debug('attachment_data: ' + addrtemp.PersonAttachedTo);

              if mailtemp.PlayerMailContextData.MailType = 'MESSAGE_CONTEXT_REGULAR'
              then
              begin
                Debug('Generic e-mail, generating AI reply for it.');
                newdate := date;
                newdate := incday(newdate, 1 + random(2));
                mailtexttemp := OllamaResponse.GenerateText(ollamamodel,
                  'Create a reply to the following e-mail, the e-mail comes from '
                  + mailtemp.from.text + ' <' + mailtemp.from.email +
                  '>, the recipient of the e-mail is ' + mailtemp.To_.text +
                  ' <' + mailtemp.To_.email + '>: ' + mailtemp.MessageBody);

                mailtexttemp := mailtexttemp + #13#10#13#10 + mailtemp.from.text
                  + ' wrote: ' + #13#10 + mailtemp.MessageBody;
                SendDelayedMailToPlayer(newdate, mailtemp.To_.text,
                  mailtemp.To_.email, 'RE: ' + mailtemp.subject,
                  mailtexttemp, '');
                Debug('Reply sent, arrives: ' + datetimetostr(newdate));

              end;
              if mailtemp.PlayerMailContextData.MailType = 'MESSAGE_CONTEXT_REQUESTREMIX'
              then
              begin
                Debug('Remix requested ... ');
                remixresult := ThrowDice(100, 90);
                if remixresult = True then
                begin
                  Debug('Generating remix');
                  songind :=
                    FindTrackByUID(mailtemp.PlayerMailContextData.SongUID,
                    gamesongs, 0);
                  if songind <> -1 then
                  begin

                    basesong := gamesongs.Song[songind];
                    (*
                      function XMLGenerateRemixFromBaseSong(artistgrp: IXMLPredefinedArtistsType;
                      base: IXMLSongtype; titleoverride: string = ''; songpool: IXMLPredefSongsType = nil;
                      dateref: TDateTime = 0; recordlabelpool: IXMLPredefRecordLabelsType = nil):

                    *)
                    remix := gamesongs.Add;
                    remix := XMLGenerateRemixFromBaseSong(gameartists, basesong,
                      '@REMIXER@ Remix', gamesongs, game_date, gamerecordlabels,
                      addrtemp.PersonAttachedTo);
                    remix.DisplayedArtist := basesong.DisplayedArtist;

                    Debug('Remix generated, result = ' +
                      BuildTrackTitle(remix));

                    (*
                      Before the player receives the remix, it must be sent via e-mail
                      so set status to "Mailed" and when the mail arrives, bada bim!
                    *)
                    remix.Status := 'Mailed';
                    newdate := date;
                    newdate := incday(newdate, 1 + random(2));
                    mailtexttemp := OllamaResponse.GenerateText(ollamamodel,
                      'Create a reply to the following e-mail, accepting the remix request and detailing what they have done for the remix, the e-mail comes from '
                      + mailtemp.from.text + ' <' + mailtemp.from.email +
                      '>, the recipient of the e-mail is ' + mailtemp.To_.text +
                      ' <' + mailtemp.To_.email + '>: ' + mailtemp.MessageBody);

                    mailtexttemp := mailtexttemp + #13#10#13#10 +
                      mailtemp.from.text + ' wrote: ' + #13#10 +
                      mailtemp.MessageBody;
                    songattachment := BuildTrackTitle(remix);
                    SendDelayedMailToPlayer(newdate, mailtemp.To_.text,
                      mailtemp.To_.email, 'RE: ' + mailtemp.subject,
                      mailtexttemp, songattachment);
                    basesong := nil;
                    remix := nil;
                    // send e-mail with approve text
                    Debug('Reply sent, arrives: ' + datetimetostr(newdate));
                  end;

                end
                else
                begin
                  Debug('Remixer declined!');
                  newdate := date;
                  newdate := incday(newdate, 1 + random(2));
                  mailtexttemp := OllamaResponse.GenerateText(ollamamodel,
                    'Create a reply to the following e-mail, declining the remix request and providing a reason why they could not do the remix, the e-mail comes from '
                    + mailtemp.from.text + ' <' + mailtemp.from.email +
                    '>, the recipient of the e-mail is ' + mailtemp.To_.text +
                    ' <' + mailtemp.To_.email + '>: ' +
                    mailtemp.MessageBody) + #13#10;
                  mailtexttemp := mailtemp.from.text + ' wrote: ' + #13#10 +
                    mailtemp.MessageBody;
                  SendDelayedMailToPlayer(newdate, mailtemp.To_.text,
                    mailtemp.To_.email, 'RE: ' + mailtemp.subject,
                    mailtexttemp);
                  // send e-mail with decline text
                  Debug('Reply sent, arrives: ' + datetimetostr(newdate));
                end;
              end;

            end;

            GameWorldEventData[T].processed := True;
          end;

        EVENT_TYPE_SCENE_RELEASE:
          begin
            rel_index := GameWorldEventData[T].index_data;
            therel := gamereleases.Release[rel_index];
            if GetSceneReleaseWithReleaseUID(therel.releaseuid,
              gamescenereleases) <> nil then
            begin
              Debug('Scene release already found! Skipping this shit');
            end
            else
            begin
              Debug('Creating scene release of ' + GetReleaseTitle(therel,
                gamerecordlabels, False) + ', Street date: ' +
                therel.ReleaseDate + ', current: ' +
                datetostr(GameWorldEventData[T].event_date));
              newscenerel := CreateSceneRelease(therel, gamescenegroups,
                gamescenereleases, gamerecordlabels,
                GameWorldEventData[T].event_date, gamesongs, '', False, '',
                gamereleases);
            end;

            GameWorldEventData[T].processed := True;
          end;
        // This event is called from several places
        // 1: Initial stocking at shops
        // 2: When sales are calculated and copies have been sold out

        EVENT_TYPE_STORE_RESTOCK_RELEASE:
          begin

            relindex := GameWorldEventData[T].index_data;
            if relindex = -1 then
            begin
              Debug('EVENT_TYPE_STORE_RESTOCK_RELEASE: Invalid relindex (-1)!');
              exit;
            end;

            Debug('Creating another pressing of ' +
              GetReleaseTitle(gamereleases.Release[relindex],
              gamerecordlabels, True));
            therel := gamereleases.Release[relindex];
            Manufacturereleasecopies(therel, gamerecordlabels, gamesongs);
            // after this, send world event message to restock shops that are out of stock
            // Check stocks of release [relindex]
            AddGameWorldEvent(incday(game_date, 2), '', False,
              EVENT_TYPE_STORE_CHECK_STOCKS, relindex, '');
            GameWorldEventData[T].processed := True;
          end;
        // Must make sure in the editor that the label has a release code for
        // digital stuff, otherwise they appear as null
        EVENT_TYPE_LABEL_SWITCH_TO_DIGITAL:
          begin
            reclabel := gamerecordlabels.recordlabel
              [GameWorldEventData[T].index_data];
            reclabel.ReleaseSettings.Cd := False;
            reclabel.ReleaseSettings.Vinyl := False;
            reclabel.ReleaseSettings.Digital := True;
            Debug(reclabel.Name + ' starts releasing digitally!');
            GameWorldEventData[T].processed := True;
          end;
        EVENT_TYPE_STORE_CHECK_STOCKS:
          begin
            therel := gamereleases.Release[GameWorldEventData[T].index_data];
            Debug(GetReleaseTitle(therel, gamerecordlabels) +
              ': ordering more copies...');
            catalogcheck := therel.releaseuid;
            for x := 0 to gamemusicshops.Count - 1 do
            begin
              for z := 0 to gamemusicshops.store[x].MusicStockList.Count - 1 do
              begin
                if gamemusicshops.store[x].MusicStockList.ReleaseID[z].text = catalogcheck
                then
                begin
                  if gamemusicshops.store[x].MusicStockList.ReleaseID[z]
                    .PhysicalCopies < 20 then
                  begin
                    Debug('Store: ' + gamemusicshops.store[x].Name);
                    Debug('Available copies from manufacturer: ' +
                      IntToStr(therel.CopiesAvailable));
                    Debug('still in the store: ' +
                      IntToStr(gamemusicshops.store[x].MusicStockList.ReleaseID
                      [z].PhysicalCopies));
                    if therel.CopiesAvailable <= 1000 then

                      copiesordered := therel.CopiesAvailable
                    else

                      copiesordered := 1000 +
                        random((therel.CopiesAvailable) div 10);

                    gamemusicshops.store[x].MusicStockList.ReleaseID[z]
                      .PhysicalCopies := gamemusicshops.store[x]
                      .MusicStockList.ReleaseID[z].PhysicalCopies +
                      copiesordered;
                    Debug('Ordered ' + IntToStr(gamemusicshops.store[x]
                      .MusicStockList.ReleaseID[z].PhysicalCopies) +
                      ' copies of release ' + GetReleaseTitle(therel,
                      gamerecordlabels, True));

                    therel.CopiesAvailable := therel.CopiesAvailable -
                      copiesordered;
                    if therel.CopiesAvailable <= 0 then
                    begin
                      Debug('Record manufacturer out of stock!');
                      Debug('New order will come when required.');
                      therel.CopiesAvailable := 0;
                    end;
                    gamemusicshops.store[x].MusicStockList.ReleaseID[z]
                      .NextRestockDate := '';
                  end;
                end;

              end;

            end;

            GameWorldEventData[T].processed := True;
          end;
        EVENT_TYPE_DEMO_RECEIVED:
          begin

          end;
        EVENT_TYPE_DEMO_EVALUATION:
          begin

          end;
        EVENT_TYPE_DEMO_ACCEPT:
          begin

          end;
        EVENT_TYPE_DEMO_REJECT:
          begin

          end;
        EVENT_TYPE_MAKE_PLAYER_RELEASE:
          begin
            Debug('Generating final player release');
            rel_index := GameWorldEventData[T].index_data;
            therel := gamereleases.Release[rel_index];
            Debug('user release is: ' + GetReleaseTitle(therel,
              gamerecordlabels, True));

            remixes := False;
            remixcnt := 0;
            for x := 0 to therel.Tracklist.Count - 1 do
            begin
              for z := 0 to therel.Tracklist.Disc[x].Count - 1 do
              begin
                if therel.Tracklist.Disc[x].Track[z].Dynamictrack = True then
                begin
                  inc(remixcnt);
                end;
              end;
            end;
            if remixcnt > 0 then
              remixes := True;

            therel.CompilationVolume := -1;
            therel.ReleaseDate := datetostr(incday(date, 1 + random(7)));
            SetReleaseDate(strtodate(therel.ReleaseDate), therel);
            therel.ReleaseStatus := 'Unreleased';
            GameWorldEventData[T].Visible := False;
            mailrespdate := incday(date, 1 + random(2));
            reclabelind := GetRecordLabelIndex(therel.recordlabel,
              gamerecordlabels);
            reclabel := gamerecordlabels.recordlabel[reclabelind];
            BuildRelease(therel, gameartists, gamesongs, gamereleases,
              gamerecordlabels);

            AddSingleReleaseAsTransaction(therel);

            Debug('mail about release should come on ' +
              datetostr(mailrespdate));
            SendDelayedMailToPlayer(mailrespdate, reclabel.Name,
              reclabel.Contact, 'Release details - ' + GetReleaseTitle(therel,
              gamerecordlabels), GetReleaseDetailsText(remixes,
              reclabel, therel));

            UpdateUserReleases;
            GameWorldEventData[T].processed := True;
          end;
      end;

      if (GameWorldEventData[T].Event_Type <> EVENT_TYPE_MAKE_PLAYER_RELEASE)
        and (GameWorldEventData[T].Event_Type <> EVENT_TYPE_COMP_NOTIFY) and
        (GameWorldEventData[T].Event_Type <> EVENT_TYPE_SCENE_RELEASE) and
        (GameWorldEventData[T].Event_Type <> EVENT_TYPE_STORE_RESTOCK_RELEASE)
        and (GameWorldEventData[T].Event_Type <> EVENT_TYPE_STORE_CHECK_STOCKS)
        and (GameWorldEventData[T].Event_Type <>
        EVENT_TYPE_PROCESS_MAIL_SENT_BY_PLAYER) and
        (GameWorldEventData[T].Event_Type <> EVENT_TYPE_WEEKLY_CHARTS) then
        GameWorldEventData[T].Visible := True;
    end;
  end;
end;

function EventTypeToString(worldevent: integer): string;

begin
  Result := 'UNKNOWN_TYPE (' + IntToStr(worldevent) + ')';
  case worldevent of
    EVENT_TYPE_NEW_RECORDLABEL:
      Result := 'EVENT_TYPE_NEW_RECORDLABEL';
    EVENT_TYPE_NEW_ARTIST:
      Result := 'EVENT_TYPE_NEW_ARTIST';
    EVENT_TYPE_NEW_RELEASE:
      Result := 'EVENT_TYPE_NEW_RELEASE';
    EVENT_TYPE_NEW_HARDWARE:
      Result := 'EVENT_TYPE_NEW_HARDWARE';
    EVENT_TYPE_NEW_SOFTWARE:
      Result := 'EVENT_TYPE_NEW_SOFTWARE';
    EVENT_TYPE_NEW_MUSICSHOP:
      Result := 'EVENT_TYPE_NEW_MUSICSHOP';
    EVENT_TYPE_ARTIST_SIGNED:
      Result := 'EVENT_TYPE_ARTIST_SIGNED';
    EVENT_TYPE_UPCOMING_PARTY_EVENT:
      Result := 'EVENT_TYPE_UPCOMING_PARTY_EVENT';
    EVENT_TYPE_RANDOM_NEWS:
      Result := 'EVENT_TYPE_RANDOM_NEWS';
    EVENT_TYPE_MAKE_PLAYER_RELEASE:
      Result := 'EVENT_TYPE_MAKE_PLAYER_RELEASE';
    EVENT_TYPE_COMP_NOTIFY:
      Result := 'EVENT_TYPE_COMP_NOTIFY';
    EVENT_TYPE_DEMO_RECEIVED:
      Result := 'EVENT_TYPE_DEMO_RECEIVED';
    EVENT_TYPE_DEMO_EVALUATION:
      Result := 'EVENT_TYPE_DEMO_EVALUATION';
    EVENT_TYPE_DEMO_REJECT:
      Result := 'EVENT_TYPE_DEMO_REJECT';
    EVENT_TYPE_DEMO_ACCEPT:
      Result := 'EVENT_TYPE_DEMO_ACCEPT';
    EVENT_TYPE_SCENE_RELEASE:
      Result := 'EVENT_TYPE_SCENE_RELEASE';
    EVENT_TYPE_STORE_RESTOCK_RELEASE:
      Result := 'EVENT_TYPE_STORE_RESTOCK_RELEASE';
    EVENT_TYPE_STORE_CHECK_STOCKS:
      Result := 'EVENT_TYPE_CHECK_STOCKS';
    EVENT_TYPE_WEEKLY_CHARTS:
      Result := 'EVENT_TYPE_WEEKLY_CHARTS';
  end;

end;

procedure AddGameWorldEvent(event_date: TDateTime; event_title: string;
  Visible: Boolean; Event_Type: integer; index_data: integer;
  event_text: string);
begin
  Debug('AddGameWorldEvent: event_date=' + datetimetostr(event_date) +
    ', event_title="' + event_title + '", event_type=' +
    EventTypeToString(Event_Type) + ', index_data=' + IntToStr(index_data));
  em_splash.SplashMsg(event_title);
  SetLength(GameWorldEventData, GameWorldEventDataCNT + 1);
  new(GameWorldEventData[GameWorldEventDataCNT]);
  GameWorldEventData[GameWorldEventDataCNT].event_date := event_date;
  GameWorldEventData[GameWorldEventDataCNT].event_title := event_title;
  GameWorldEventData[GameWorldEventDataCNT].index_data := index_data;

  GameWorldEventData[GameWorldEventDataCNT].Event_Type := Event_Type;
  GameWorldEventData[GameWorldEventDataCNT].event_text := event_text;
  GameWorldEventData[GameWorldEventDataCNT].Visible := Visible;
  GameWorldEventData[GameWorldEventDataCNT].processed := False;
  inc(GameWorldEventDataCNT);
end;

function DetermineEmailContext(index: integer): string;
begin
  case index of
    MESSAGE_CONTEXT_REGULAR:

      begin
        Result := 'MESSAGE_CONTEXT_REGULAR';

      end;
    MESSAGE_CONTEXT_REQUESTREMIX:

      begin
        Result := 'MESSAGE_CONTEXT_REQUESTREMIX';

      end;
    MESSAGE_CONTEXT_PROMO_RELEASE:

      begin
        Result := 'MESSAGE_CONTEXT_PROMO_RELEASE';

      end;
    MESSAGE_CONTEXT_COLLABORATION:

      begin
        Result := 'MESSAGE_CONTEXT_COLLABORATION';

      end;
    MESSAGE_CONTEXT_SUBMITREMIX:
      begin
        Result := 'MESSAGE_CONTEXT_SUBMITREMIX';
      end;
  end;

end;

procedure SendMailToPlayer(from, email, subject, body: string;
  songattachment: string = '');
begin
  msg := gameplayermail.Message.Add;
  msg.from.text := from;
  msg.from.email := email;
  msg.To_.email := player.email;
  msg.To_.text := player.FirstName + ' ' + player.lastname;
  msg.folder := 'Inbox';

  msg.SongAttachment := songattachment;
  msg.subject := subject;
  msg.MessageBody := body;
  msg.SendDate := datetostr(game_date);
  msg.IsRead := False;
  RefreshEmailList;
end;

procedure CheckDelayedMailEvents(date: TDateTime);
var
  T: integer;
begin
  for T := 0 to Mailcnt - 1 do
  begin
    if (MailEventData[T].processed = False) and
      (date = MailEventData[T].triggerdate) then
    begin
      // Use advanced function if attachments are found!!
      SendMailToPlayer(MailEventData[T].from, MailEventData[T].email,
        MailEventData[T].subject, MailEventData[T].msgtext,
        MailEventData[T].songattachment);
      MailEventData[T].processed := True;
    end;
  end;
end;

// Also add SendAdvancedMail for sending a mail
// with attachment and context data

procedure SendDelayedMailToPlayer(date: TDateTime; from: string; email: string;
  subject: string; msg: string; songattachment: string = '');
begin
  SetLength(MailEventData, Mailcnt + 1);
  new(MailEventData[Mailcnt]);
  MailEventData[Mailcnt].triggerdate := date;
  MailEventData[Mailcnt].from := from;

  MailEventData[Mailcnt].email := email;
  MailEventData[Mailcnt].songattachment := songattachment;

  MailEventData[Mailcnt].message_context := MESSAGE_CONTEXT_REGULAR;
  MailEventData[Mailcnt].mailto := player.FirstName + ' ' + player.lastname;
  MailEventData[Mailcnt].mailto_email := player.email;

  MailEventData[Mailcnt].subject := subject;
  MailEventData[Mailcnt].msgtext := msg;
  MailEventData[Mailcnt].processed := False;
  inc(Mailcnt);
end;

procedure Progress_Song(thesong: IXMLSongType);
var
  divisor: integer;
  expdivisor: integer;
  recorddivisor: integer;
  recorddivisor2: integer;
  inspirationbonus: integer;
  exp_points: integer;
  recordexppointshw, recordexppoints: integer;
  added_to_variation, added_to_melody, added_to_originality,
    added_to_recordquality, added_to_songquality: integer;
begin

  (*

    This needs tweaking so that it will correspond
    to the player skill

  *)

  expdivisor := 450 div CalculateRating(player.Turntables, player.Playing,
    player.StagePresence, player.Mixing, player.Composing, player.Hardware,
    player.Software, player.Business, player.voice);
  divisor := 120 div player.Composing;
  recorddivisor := 190 div player.Software;
  recorddivisor2 := 190 div player.Hardware;
  Debug('EXPDivisor = ' + IntToStr(expdivisor));
  Debug('Divisor = ' + IntToStr(divisor));
  Debug('RecordQualityDivisor = ' + IntToStr(recorddivisor));
  Debug('RecordQualityDivisor2 = ' + IntToStr(recorddivisor2));
  Debug('Max value to add: ' + IntToStr(player.Composing div divisor));
  added_to_recordquality := 1 + random(player.Software div recorddivisor);
  added_to_songquality := 1 + random(player.Composing div divisor);
  added_to_variation := 1 + random(player.Composing div divisor);
  added_to_melody := 1 + random(player.Composing div divisor);
  added_to_originality := 1 + random(player.Composing div divisor);
  Debug('Added to recordquality: ' + IntToStr(added_to_recordquality));
  Debug('Added to songquality:   ' + IntToStr(added_to_songquality));
  Debug('Added to variationy:    ' + IntToStr(added_to_variation));
  Debug('Added to melody:        ' + IntToStr(added_to_melody));
  Debug('Added to originality:   ' + IntToStr(added_to_originality));
  if player.Inspiration > 0 then
    inspirationbonus := 1 + random(player.Inspiration)
  else
    inspirationbonus := 0;

  exp_points := random(player.Composing div expdivisor);
  thesong.RecordQuality := thesong.RecordQuality + inspirationbonus +
    added_to_recordquality;
  recordexppoints := random(player.Composing div expdivisor);
  recordexppointshw := random(player.Composing div expdivisor);
  thesong.SongQuality := thesong.SongQuality + inspirationbonus +
    added_to_songquality;

  thesong.Variation := thesong.Variation + inspirationbonus +
    added_to_variation;
  thesong.Melody := thesong.Melody + inspirationbonus + added_to_melody;
  thesong.Originality := thesong.Originality + inspirationbonus +
    added_to_originality;
  thesong.Length := thesong.Length + random(60);
  if inspirationbonus > 0 then
  begin
    player.Inspiration := player.Inspiration - inspirationbonus;
    if player.Inspiration <= 0 then
      player.Inspiration := 0;
  end;

  if thesong.Variation > 100 then
    thesong.Variation := 100;
  if thesong.Melody > 100 then
    thesong.Melody := 100;
  if thesong.Originality > 100 then
    thesong.Originality := 100;
  if thesong.SongQuality > 100 then
    thesong.SongQuality := 100;
  if thesong.RecordQuality > 100 then
    thesong.RecordQuality := 100;

  Debug('Player song progress: ' + BuildTrackTitle(thesong));
  Debug('Song Quality: +' + IntToStr(added_to_songquality));
  Debug('Song Audio Quality: +' + IntToStr(added_to_recordquality));
  Debug('Song Variation: +' + IntToStr(added_to_variation));
  Debug('Song Originality: +' + IntToStr(added_to_originality));
  Debug('Song Melody: +' + IntToStr(added_to_melody));
  Debug('');
  Debug('EXP GAIN:');
  Debug('+' + IntToStr(exp_points) + ' composing');
  Debug('+' + IntToStr(recordexppoints) + ' hardware');
  Debug('+' + IntToStr(recordexppointshw) + ' software');
  if exp_points > 0 then
  begin
    player.Composing := player.Composing + exp_points;
    player.Hardware := player.Hardware + recordexppoints;
    player.Software := player.Software + recordexppointshw;
    if player.Composing > 100 then
    begin
      Debug('composing Skill overflow!');
      player.Composing := 100;
    end;

    if player.Hardware > 100 then
    begin
      Debug('hardware Skill overflow!');
      player.Hardware := 100;
    end;

    if player.Software > 100 then
    begin
      Debug('Software Skill overflow!');
      player.Software := 100;
    end;

    Debug('player composing skill now: ' + IntToStr(player.Composing));
    Debug('player hardware skill now: ' + IntToStr(player.Hardware));
    Debug('player software skill now: ' + IntToStr(player.Software));
  end;

  thesong.progress := thesong.progress + (100 div 4);
end;

procedure SimulatePlayerSongProgress;
var
  T: integer;
begin
  for T := 0 to gamesongs.Count - 1 do
  begin
    if (gamesongs.Song[T].artist = Playerband.Name) and
      (gamesongs.Song[T].Status = 'Composing') and
      (gamesongs.Song[T].progress < 100) then
    begin
      Progress_Song(gamesongs.Song[T]);
      if gamesongs.Song[T].progress > 100 then
        gamesongs.Song[T].progress := 100;

    end;

  end;

end;

function GetLabelDefunctText(src: IXMLRecordLabelType): string;
var
  T: integer;
  lst: TStrings;
  labelartists: TStrings;
  is_sublabel: string;
  has_sublabels: Boolean;
  str: string;
begin

  if src.LabelDefunctAnnouncement <> '' then
    str := src.LabelDefunctAnnouncement;

  Result := str;
end;

function GetNewLabelText(src: IXMLRecordLabelType): string;
var
  T: integer;
  lst: TStrings;
  labelartists: TStrings;
  is_sublabel: string;
  has_sublabels: Boolean;
  str: string;
begin

  if src.LabelLaunchMessage <> '' then
    str := src.LabelLaunchMessage
  else
  begin

    if src.SignedArtists.Count = 0 then
      str := GetStaticTextString(gameworldevents,
        'WE_NEW_RECORDLABEL_NO_ROSTER')
    else
      str := GetStaticTextString(gameworldevents,
        'WE_NEW_RECORDLABEL_HAS_ROSTER');
    str := ReplaceRandomTextGeneric(str, gameworldevents);

    str := StringReplace(str, '%LABELNAME%', src.Name, [rfReplaceAll]);
    str := StringReplace(str, '%CONTACTMAIL%', src.Contact, [rfReplaceAll]);
    if src.ReleasesFixSubGenre = False then
      str := StringReplace(str, '%GENRE%', lowercase(src.ReleasesMainGenre),
        [rfReplaceAll])
    else
      str := StringReplace(str, '%GENRE%', lowercase(src.ReleasesSubGenre),
        [rfReplaceAll]);
    labelartists := TStringlist.Create;
    for T := 0 to src.SignedArtists.Count - 1 do
    begin
      labelartists.Add(src.SignedArtists.contract[T].text);
    end;
    str := StringReplace(str, '%LABELARTISTS%', ListTStrings(labelartists),
      [rfReplaceAll]);

    lst := TStringlist.Create;
    for T := 0 to src.LabelManagers.Count - 1 do
    begin
      lst.Add(src.LabelManagers.Person[T]);
    end;
    str := StringReplace(str, '%LABELMANAGERS%', ListTStrings(lst),
      [rfReplaceAll]);

  end;

  labelartists.Free;
  lst.Free;
  Result := str;
end;

procedure ImportMusicStore(src: IXMLStoreType; dest: IXMLMusicStoresDBType);
var
  s, i: integer;
  digifmt: IXMLFormatType;
  newstore: IXMLStoreType;
begin
  newstore := dest.Add;
  newstore.Name := src.Name;
  newstore.MediaType := src.MediaType;
  newstore.AllowAllGenres := src.AllowAllGenres;
  newstore.GenreFixed := src.GenreFixed;
  newstore.Established := src.Established;
  newstore.MSG_Established := src.MSG_Established;
  newstore.MSG_OrderReceipt := src.MSG_OrderReceipt;
  newstore.MSG_NewsLetter := src.MSG_NewsLetter;
  newstore.PhysicalCopyPriceMod := src.PhysicalCopyPriceMod;
  newstore.MaxShippingDays := src.MaxShippingDays;
  newstore.PhysicalCopyShippingCost := src.PhysicalCopyShippingCost;
  newstore.AboutUs := src.AboutUs;
  for s := 0 to src.DigitalFormats.Count - 1 do
  begin
    digifmt := newstore.DigitalFormats.Add;
    digifmt.text := src.DigitalFormats.format[s].text;
    digifmt.Pricepertrack := src.DigitalFormats.format[s].Pricepertrack;
  end;

  for i := 0 to src.Founders.Count - 1 do
    newstore.Founders.Add(src.Founders.Person[i]);

  for i := 0 to src.AcceptGenres.Count - 1 do
    newstore.AcceptGenres.Add(src.AcceptGenres.Accept[i]);

end;

procedure ImportArtist(src: IXMLBandtype; dest: IXMLPreDefinedArtistsType);
var
  importedband: IXMLBandtype;
  importedalias: IXMLAliasType;
  importedgearhw: IXMLHWItemType;
  importedgearsw: IXMLSWItemType;
  importedgearslib: IXMLLibItemType;
  importedmember: IXMLArtistType;
  importeddisc: artistpool_predefined.IXMLGeneratedDiscType;
  importedtrack: artistpool_predefined.IXMLGeneratedTrackType;
  importedrelease: artistpool_predefined.IXMLGeneratedReleaseType;
  importedartistentry: artistpool_predefined.IXMLReleaseArtistEntryType;
  gearconnection: IXMLInputOverrideType;
  x, Y, i, j: integer;
begin
  importedband := dest.Add;

  importedband.Name := src.Name;

  Debug('Importing artist ' + importedband.Name);
  importedband.BandStartYear := src.BandStartYear;
  if npcminimalbudgetflag = True then
    importedband.Cash := 50 + random(500)
  else
    importedband.Cash := src.Cash;
  importedband.BandBiographyText := src.BandBiographyText;
  importedband.SongNameGeneratorID := src.SongNameGeneratorID;
  importedband.UseCustomNames := src.UseCustomNames;
  importedband.RemixTitleGeneratorID := src.RemixTitleGeneratorID;
  importedband.IsPlayerBand := src.IsPlayerBand;
  importedband.BandFixedSubGenre := src.BandFixedSubGenre;
  importedband.BandMainGenre := src.BandMainGenre;
  importedband.BandSubGenre := src.BandSubGenre;
  importedband.AIScript := src.AIScript;
  importedband.BandWebsite := src.BandWebsite;
  importedband.VocalistOnlyFlag := src.VocalistOnlyFlag;
  importedband.PreferAliases := src.PreferAliases;

  for j := 0 to src.GearList.Software.Count - 1 do
  begin
    importedgearsw := importedband.GearList.Software.Add;
    importedgearsw.Priceoverride := src.GearList.Software.SWItem[j]
      .Priceoverride;
    importedgearsw.text := src.GearList.Software.SWItem[j].text;
  end;

  for j := 0 to src.GearList.SoundLibs.Count - 1 do
  begin
    importedgearslib := importedband.GearList.SoundLibs.Add;
    // let's not use the price override because it causes errors
    importedgearslib.Priceoverride := 0;
    importedgearslib.text := importedband.GearList.SoundLibs.LibItem[j].text;
  end;

  for j := 0 to src.GearList.Hardware.Count - 1 do
  begin
    importedgearhw := importedband.GearList.Hardware.Add;
    importedgearhw.Priceoverride := src.GearList.Hardware.HWItem[j]
      .Priceoverride;
    importedgearhw.Proto := src.GearList.Hardware.HWItem[j].Proto;
    importedgearhw.title := src.GearList.Hardware.HWItem[j].title;

    // if debuglogger <> nil then
    // debuglogger.add('Imported ' + importedband.Name + ' hardware "' +
    // importedgearhw.title + '"');
    for i := 0 to src.GearList.Hardware.HWItem[j].Connections.Count - 1 do
    begin
      gearconnection := importedgearhw.Connections.Add;
      gearconnection.Source_port := src.GearList.Hardware.HWItem[j]
        .Connections.InputOverride[i].Source_port;
      gearconnection.Connect_device := src.GearList.Hardware.HWItem[j]
        .Connections.InputOverride[i].Connect_device;
      gearconnection.Connect_port := src.GearList.Hardware.HWItem[j]
        .Connections.InputOverride[i].Connect_port;
    end;

  end;

  for j := 0 to src.Alt_Aliases.Count - 1 do
  begin
    importedalias := importedband.Alt_Aliases.Add;
    importedalias.GroupMembers := src.Alt_Aliases.Alias[j].GroupMembers;
    importedalias.HideMembersInTitle := src.Alt_Aliases.Alias[j]
      .HideMembersInTitle;
    importedalias.AliasIsGroup := src.Alt_Aliases.Alias[j].AliasIsGroup;
    importedalias.GroupMemberLoopback := src.Alt_Aliases.Alias[j]
      .GroupMemberLoopback;
    importedalias.Diff_genre := src.Alt_Aliases.Alias[j].Diff_genre;
    importedalias.Genreoverride := src.Alt_Aliases.Alias[j].Genreoverride;
    importedalias.AliasProfile := src.Alt_Aliases.Alias[j].AliasProfile;
    importedalias.text := src.Alt_Aliases.Alias[j].text;
  end;

  if src.predefdiscography.Count > 0 then
  begin
    for j := 0 to src.predefdiscography.Count - 1 do
    begin
      importedrelease := importedband.predefdiscography.Add;
      importedrelease.title := src.predefdiscography.GeneratedRelease[j].title;
      importedrelease.triggered := False;

      importedrelease.ReleaseAlias := src.predefdiscography.GeneratedRelease[j]
        .ReleaseAlias;
      importedrelease.UseAlias := src.predefdiscography.GeneratedRelease
        [j].UseAlias;
      importedrelease.IsVA := src.predefdiscography.GeneratedRelease[j].IsVA;
      importedrelease.IsTrueVA := src.predefdiscography.GeneratedRelease
        [j].IsTrueVA;

      importedrelease.releaseuid := src.predefdiscography.GeneratedRelease[j]
        .releaseuid;
      importedrelease.ReleaseParentUID := src.predefdiscography.GeneratedRelease
        [j].ReleaseParentUID;

      importedrelease.NumPressings := src.predefdiscography.GeneratedRelease[j]
        .NumPressings;
      importedrelease.PressingLimit := src.predefdiscography.GeneratedRelease[j]
        .PressingLimit;

      importedrelease.recordlabel := src.predefdiscography.GeneratedRelease[j]
        .recordlabel;
      importedrelease.ReleaseTriggerDate :=
        src.predefdiscography.GeneratedRelease[j].ReleaseTriggerDate;
      importedrelease.ReleaseFormat := src.predefdiscography.GeneratedRelease[j]
        .ReleaseFormat;
      importedrelease.ReleaseGenre := src.predefdiscography.GeneratedRelease[j]
        .ReleaseGenre;
      importedrelease.CoverFront := src.predefdiscography.GeneratedRelease[j]
        .CoverFront;
      importedrelease.CoverBack := src.predefdiscography.GeneratedRelease[j]
        .CoverBack;

      importedrelease.ReleaseNotes := src.predefdiscography.GeneratedRelease[j]
        .ReleaseNotes;
      importedrelease.CDrFlag := src.predefdiscography.GeneratedRelease
        [j].CDrFlag;
      if src.predefdiscography.GeneratedRelease[j].ReleaseArtists.Count > 0 then
      begin
        for x := 0 to src.predefdiscography.GeneratedRelease[j]
          .ReleaseArtists.Count - 1 do
        begin
          importedartistentry := importedrelease.ReleaseArtists.Add;
          importedartistentry.Join := src.predefdiscography.GeneratedRelease[j]
            .ReleaseArtists.ReleaseArtistData[x].Join;
          importedartistentry.text := src.predefdiscography.GeneratedRelease[j]
            .ReleaseArtists.ReleaseArtistData[x].text;
        end;
      end;

      for x := 0 to src.predefdiscography.GeneratedRelease[j]
        .TracksContainer.Count - 1 do
      begin
        importeddisc := importedrelease.TracksContainer.Add;
        importeddisc.CDMixed := src.predefdiscography.GeneratedRelease[j]
          .TracksContainer.GeneratedDisc[x].CDMixed;
        for Y := 0 to src.predefdiscography.GeneratedRelease[j]
          .TracksContainer.GeneratedDisc[x].GeneratedTrack.Count - 1 do
        begin
          importedtrack := importeddisc.GeneratedTrack.Add;
          importedtrack.Len := src.predefdiscography.GeneratedRelease[j]
            .TracksContainer.GeneratedDisc[x].GeneratedTrack.Items[Y].Len;
          importedtrack.text := src.predefdiscography.GeneratedRelease[j]
            .TracksContainer.GeneratedDisc[x].GeneratedTrack.Items[Y].text;
          importedtrack.Featuring := src.predefdiscography.GeneratedRelease[j]
            .TracksContainer.GeneratedDisc[x].GeneratedTrack.Items[Y].Featuring;
          importedtrack.Artistjoin := src.predefdiscography.GeneratedRelease[j]
            .TracksContainer.GeneratedDisc[x].GeneratedTrack.Items[Y]
            .Artistjoin;
          importedtrack.artist := src.predefdiscography.GeneratedRelease[j]
            .TracksContainer.GeneratedDisc[x].GeneratedTrack.Items[Y].artist;
          importedtrack.Remixer := src.predefdiscography.GeneratedRelease[j]
            .TracksContainer.GeneratedDisc[x].GeneratedTrack.Items[Y].Remixer;
        end;

      end;
      // debug('Scripted release "' + importedrelease.Title +
      // '" to be released on ' + importedrelease.RecordLabel +
      // ' (trigger date: ' + importedrelease.ReleaseTriggerDate +
      // ') imported for band ' + importedband.Name);
    end;

  end;

  for j := 0 to src.Members.Count - 1 do
  begin
    importedmember := importedband.Members.Add;
    importedmember.Inspiration := 0;
    importedmember.FirstName := src.Members.artist[j].FirstName;
    importedmember.lastname := src.Members.artist[j].lastname;
    importedmember.BirthYear := src.Members.artist[j].BirthYear;
    importedmember.BirthDate := src.Members.artist[j].BirthDate;
    importedmember.ArtistBio := src.Members.artist[j].ArtistBio;
    // importedmember.BandLeader := predefartists.Band[i].Members.Artist[j].BandLeader;
    importedmember.MemberPhoto := src.Members.artist[j].MemberPhoto;
    importedmember.MemberJoinYear := src.Members.artist[j].MemberJoinYear;
    importedmember.MemberWillLeaveBand := src.Members.artist[j]
      .MemberWillLeaveBand;
    if importedmember.MemberWillLeaveBand = 1 then
      importedmember.MemberLeaveYear := src.Members.artist[j].MemberLeaveYear;
    importedmember.Handle := src.Members.artist[j].Handle;
    importedmember.Gender := src.Members.artist[j].Gender;
    importedmember.Country := src.Members.artist[j].Country;
    importedmember.City := src.Members.artist[j].City;
    importedmember.email := src.Members.artist[j].email;
    importedmember.FavouriteGenre := src.Members.artist[j].FavouriteGenre;
    importedmember.PrimaryRole := src.Members.artist[j].PrimaryRole;
    importedmember.SecondaryRole := src.Members.artist[j].SecondaryRole;
    importedmember.Turntables := src.Members.artist[j].Turntables;
    importedmember.Playing := src.Members.artist[j].Playing;
    importedmember.StagePresence := src.Members.artist[j].StagePresence;
    importedmember.Mixing := src.Members.artist[j].Mixing;
    importedmember.Composing := src.Members.artist[j].Composing;
    importedmember.Hardware := src.Members.artist[j].Hardware;
    importedmember.Software := src.Members.artist[j].Software;
    importedmember.Business := src.Members.artist[j].Business;
    importedmember.voice := src.Members.artist[j].voice;
  end;

end;

function GetTrackListAI(rel: IXMLReleaseType): string;
var
  tracks: TStrings;
  dur: integer;
  Song: IXMLSongType;
  z, s: integer;
  str: string;
begin
  tracks := TStringlist.Create;
  for s := 0 to rel.Tracklist.Count - 1 do
  begin
    if rel.Tracklist.Count > 1 then
      tracks.Add(format('Disc %0.2d:', [s + 1]));
    for z := 0 to rel.Tracklist.Disc[s].Count - 1 do
    begin
      if rel.Tracklist.Disc[s].Track[z].Dynamictrack = False then
      begin
        dur := GetSongDuration(rel, rel.Tracklist.Disc[s].Track[z], gamesongs);
        if rel.VariousArtists = True then
        begin
          Song := GetSongFromRelease(rel, rel.Tracklist.Disc[s].Track[z],
            gamesongs);

          if Song <> nil then
          begin
            tracks.Add(format('%0.2d. %s (%s) ', [z + 1, BuildTrackTitle(Song),
              formatduration(dur)]));
            if Song.Remixer <> '' then
              tracks.Add('Remix by ' + Song.Remixer);
          end;
        end
        else
        begin
          Song := GetSongFromRelease(rel, rel.Tracklist.Disc[s].Track[z],
            gamesongs);

          tracks.Add(format('%0.2d. %s (%s) ',
            [z + 1, BuildTrackTitleNoArtist(Song), formatduration(dur)]));
          if Song.Remixer <> '' then
            tracks.Add('Remix by ' + Song.Remixer);

        end;

      end
      else
      begin
        tracks.Add(format('%0.2d. TBA', [z + 1]));
      end;

    end;
    if rel.Tracklist.Count > 1 then
      tracks.Add('');
  end;

  Result := tracks.text;
  tracks.Free;
end;

function GetTrackList(rel: IXMLReleaseType): string;
var
  tracks: TStrings;
  dur: integer;
  Song: IXMLSongType;
  z, s: integer;
  str: string;
begin
  tracks := TStringlist.Create;
  for s := 0 to rel.Tracklist.Count - 1 do
  begin
    if rel.Tracklist.Count > 1 then
      tracks.Add(format('Disc %0.2d:', [s + 1]));
    for z := 0 to rel.Tracklist.Disc[s].Count - 1 do
    begin
      if rel.Tracklist.Disc[s].Track[z].Dynamictrack = False then
      begin
        dur := GetSongDuration(rel, rel.Tracklist.Disc[s].Track[z], gamesongs);
        if rel.VariousArtists = True then
        begin
          Song := GetSongFromRelease(rel, rel.Tracklist.Disc[s].Track[z],
            gamesongs);

          if Song <> nil then
          begin
            tracks.Add(format('%0.2d. %s (%s) ', [z + 1, BuildTrackTitle(Song),
              formatduration(dur)]));
          end;
        end
        else
          tracks.Add(format('%0.2d. %s (%s) ',
            [z + 1, rel.Tracklist.Disc[s].Track[z].text, formatduration(dur)]));

      end
      else
      begin
        tracks.Add(format('%0.2d. TBA', [z + 1]));
      end;

    end;
    if rel.Tracklist.Count > 1 then
      tracks.Add('');
  end;

  Result := tracks.text;
  tracks.Free;
end;

function GetNewReleaseText(rel: IXMLReleaseType;
  reclabel: IXMLRecordLabelType): string;
var
  tracks: TStrings;
  dur: integer;
  Song: IXMLSongType;
  z, s: integer;
  str: string;
begin
  if (rel.formatsubtype = 'Single') or (rel.formatsubtype = 'Maxi') then
  begin
    if rel.format = 'Vinyl' then
      str := GetStaticTextString(gameworldevents,
        'WE_BAND_RELEASE_SINGLE_12INCH')
    else if rel.format = 'CD' then
      str := GetStaticTextString(gameworldevents, 'WE_BAND_RELEASE_SINGLE_CD')
    else if rel.format = 'Digital' then
      str := GetStaticTextString(gameworldevents,
        'WE_BAND_RELEASE_SINGLE_DIGITAL');
  end
  else if (rel.formatsubtype = 'Album') then
  begin
    if rel.format = 'CD' then
      str := GetStaticTextString(gameworldevents, 'WE_BAND_RELEASE_ALBUM_CD')
    else if rel.format = 'Digital' then
      str := GetStaticTextString(gameworldevents,
        'WE_BAND_RELEASE_ALBUM_DIGITAL');
  end
  else if (rel.formatsubtype = 'Compilation') then
  begin
    if rel.format = 'CD' then
      str := GetStaticTextString(gameworldevents,
        'WE_LABEL_RELEASE_COMPILATION_CD')
    else if rel.format = 'Digital' then
      str := GetStaticTextString(gameworldevents,
        'WE_LABEL_RELEASE_COMPILATION_DIGITAL');

  end;

  str := ReplaceRandomTextGeneric(str, gameworldevents);
  str := StringReplace(str, #10, #13#10, [rfReplaceAll]);
  if rel.CoverImageFront <> '' then
    str := StringReplace(str, '%COVER%',
      '<img src=' + getimagefromdatabaseasstring('GFX\CoverImages\' +
      rel.CoverImageFront) + '">', [rfReplaceAll])
  else
    str := StringReplace(str, '%COVER%', '', [rfReplaceAll]);

  str := StringReplace(str, '%RELNAME%', rel.title, [rfReplaceAll]);
  str := StringReplace(str, '%LABEL%', rel.recordlabel, [rfReplaceAll]);
  if rel.format <> 'Digital' then
    str := StringReplace(str, '%RETPRICE%', format('%0.0m', [rel.RetailPrice]),
      [rfReplaceAll]);

  str := StringReplace(str, '%ARTIST%', GetReleaseArtist(rel), [rfReplaceAll]);
  if rel.LabelHypeText = '' then
    str := StringReplace(str, '%DESCRIPTION%',
      '<i>No description of this release supplied.</i>', [rfReplaceAll])
  else

    str := StringReplace(str, '%DESCRIPTION%', '<i>' + rel.LabelHypeText +
      '</i>', [rfReplaceAll]);
  tracks := TStringlist.Create;
  tracks.Add('<blockquote>' + rel.LabelHypeText + '</blockquote>');

  str := StringReplace(str, '%TRACKLIST%', htmlgettracklist(rel, gamesongs),
    [rfReplaceAll]);
  tracks.Free;
  Result := str;
end;

function ListTStringsNewLine(strs: TStrings): string;
var
  T: integer;
begin
  Result := '';
  for T := 0 to strs.Count - 1 do
  begin
    Result := Result + strs[T];
    if T < strs.Count - 1 then
      Result := Result + #13#10;

  end;

end;

function ListTStringsOnlyCommas(strs: TStrings): string;
var
  T: integer;
begin
  Result := '';
  for T := 0 to strs.Count - 1 do
  begin
    Result := Result + strs[T];
    if T < strs.Count - 1 then
      Result := Result + ', ';

  end;

end;

function ListTStrings(strs: TStrings): string;
var
  T: integer;
begin
  Result := '';
  for T := 0 to strs.Count - 1 do
  begin
    Result := Result + strs[T];
    if T < strs.Count - 2 then
      Result := Result + ', '
    else if T = strs.Count - 2 then
      Result := Result + ' and ';

  end;

end;

function GetNewArtistSignedText(contract: IXMLContractType;
  artist: IXMLBandtype; reclabel: IXMLRecordLabelType;
  timeref: TDateTime): string;
var
  str: string;
  memberlist: TStrings;
  artistlst: TStrings;
  artistcountry: string;
  f: integer;
begin
  try
    artistcountry := artist.Members.artist[0].Country;
    memberlist := TStringlist.Create;
    artistlst := TStringlist.Create;
    for f := 0 to reclabel.SignedArtists.Count - 1 do
    begin
      if reclabel.SignedArtists.contract[f].text <> artist.Name then
        artistlst.Add(reclabel.SignedArtists.contract[f].text);
    end;

    for f := 0 to artist.Members.Count - 1 do
    begin
      if artist.Members.artist[f].Handle <> artist.Members.artist[f].FirstName
      then
        memberlist.Add(artist.Members.artist[f].FirstName + ' "' +
          artist.Members.artist[f].Handle + '" ' + artist.Members.artist[f]
          .lastname + ' (age ' +
          IntToStr(calculateage(strtodate(artist.Members.artist[f].BirthDate),
          timeref)) + ', born in ' + artist.Members.artist[f].BirthDate + ')')
      else

        memberlist.Add(artist.Members.artist[f].FirstName + ' ' +
          artist.Members.artist[f].lastname + ' (age ' +
          IntToStr(calculateage(strtodate(artist.Members.artist[f].BirthDate),
          timeref)) + ', born in ' + artist.Members.artist[f].BirthDate + ')');

    end;

    if reclabel.SignedArtists.Count = 1 then
      str := GetStaticTextString(gameworldevents,
        'WE_BAND_SIGN_DEAL_FIRSTARTIST')
    else
      str := GetStaticTextString(gameworldevents, 'WE_BAND_SIGN_DEAL');
    str := ReplaceRandomTextGeneric(str, gameworldevents);
    str := ReplaceStringTextParam(str, 'ARTISTCNT',
      IntToStr(reclabel.SignedArtists.Count));
    str := ReplaceStringTextParam(str, 'ARTISTLIST', ListTStrings(artistlst));

    str := StringReplace(str, '%MEMBERLIST%', ListTStrings(memberlist),
      [rfReplaceAll]);
    str := StringReplace(str, '%BANDNAME%', artist.Name, [rfReplaceAll]);
    if artist.BandFixedSubGenre = False then
      str := StringReplace(str, '%GENRE%', artist.BandMainGenre, [rfReplaceAll])
    else
      str := StringReplace(str, '%GENRE%', artist.BandSubGenre, [rfReplaceAll]);

    str := StringReplace(str, '%COUNTRY%', artistcountry, [rfReplaceAll]);

    str := StringReplace(str, '%THEIR_UC%', getartistpronounuc2(artist),
      [rfReplaceAll]);
    str := StringReplace(str, '%THEYREUC%', getartistpronounuc3(artist),
      [rfReplaceAll]);
    str := StringReplace(str, '%THEIR%', getartistpronoun(artist),
      [rfReplaceAll]);

    str := StringReplace(str, '%CONTRACTSTART%', contract.Signed_since,
      [rfReplaceAll]);
    str := StringReplace(str, '%CONTRACTEND%', contract.Contract_expire,
      [rfReplaceAll]);

    str := StringReplace(str, '%SINGLESREL%',
      IntToStr(contract.Release_singles), [rfReplaceAll]);
    str := StringReplace(str, '%ALBUMSREL%', IntToStr(contract.Release_albums),
      [rfReplaceAll]);
    str := StringReplace(str, '%DURATION%',
      IntToStr(yearsbetween(strtodate(contract.Contract_expire),
      strtodate(contract.Signed_since))), [rfReplaceAll]);
    str := StringReplace(str, '%RECORDLABEL%', reclabel.Name, [rfReplaceAll]);

    Result := str;
    memberlist.Free;
    artistlst.Free;
  except
    on e: Exception do
    begin
      Debug('VITTU SAAATANA HOMO PERSE PASKA PERKELE ERROR');
      Debug('Tried to vittu do shit and:');
      Debug(e.Message);
      Debug('Vittu saatana variables homo perse:');
      Debug('-------------------');
      Debug('contract start: ' + contract.Signed_since);
      Debug('contract end: ' + contract.Contract_expire);
      Debug('-------------------');
      Debug('Että sillee saatana!');

    end;
  end;

end;

procedure AddNewArtists(const dateref: string);
var
  datecomp: TDateTime;
  aliasind: integer;
  foundwithalias: Boolean;
  compyear: integer;
  z: integer;
  exists: integer;
begin
  datecomp := strtodatetime(dateref);
  compyear := YearOf(datecomp);
  if (dayof(datecomp) = 1) and (MonthOf(datecomp) = 1) then
  begin
    Debug('Start of the year, bringing in new peepz');
  end
  else
  begin
    exit;
  end;

  for z := 0 to predefartists.Count - 1 do
  begin
    if predefartists.band[z].BandStartYear = compyear then
    begin
      Debug('start year for ' + predefartists.band[z].Name + ' = ' +
        IntToStr(predefartists.band[z].BandStartYear));
      exists := getartistindex(predefartists.band[z].Name, gameartists,
        foundwithalias, aliasind);
      if exists = -1 then
      begin
        ImportArtist(predefartists.band[z], gameartists);
        form24.logmessage('Entering the game world this year: ' +
          predefartists.band[z].Name);
      end
      else
        Debug('already exists  at index: ' + IntToStr(exists))
    end;

  end;
  UpdateArtistCache(gameartists);
end;

procedure CheckAndAddNewArtistsForLabel(src: IXMLRecordLabelType;
  dest: IXMLRecordLabelType; dateref: string);
var
  srcband: IXMLBandtype;
  srcind: integer;
  newcontract: IXMLContractType;
  T: integer;
begin
  // debug('add signed artists for '+dest.name+' from predef pool');
  for T := 0 to src.SignedArtists.Count - 1 do
  begin
    // form24.LogMessage(src.SignedArtists.Contract[t].Text + ' -->');
    if (strtodate(src.SignedArtists.contract[T].Signed_since) <=
      strtodate(dateref)) and (ContractExists(src.SignedArtists.contract[T],
      dest) = False) and (dest.LabelActive = True) then
    begin
      Debug('Active record label: ' + src.Name + ', destination: ' + dest.Name);
      Debug('Adding: ' + src.SignedArtists.contract[T].text);
      newcontract := dest.SignedArtists.Add;
      newcontract.text := src.SignedArtists.contract[T].text;
      newcontract.Signed_since := src.SignedArtists.contract[T].Signed_since;
      newcontract.Contract_expire := src.SignedArtists.contract[T]
        .Contract_expire;
      newcontract.Release_singles := src.SignedArtists.contract[T]
        .Release_singles;

      newcontract.Release_albums := src.SignedArtists.contract[T]
        .Release_albums;
      newcontract.ReleaseRoyalty_Artist :=

        src.SignedArtists.contract[T].ReleaseRoyalty_Artist;
      newcontract.ReleaseRoyalty_Label := src.SignedArtists.contract[T]
        .ReleaseRoyalty_Label;
      newcontract.Advanceminimum := src.SignedArtists.contract[T]
        .Advanceminimum;
      newcontract.Advancemaximum := src.SignedArtists.contract[T]
        .Advancemaximum;
      srcind := getartistindex(newcontract.text, gameartists);
      if srcind <> -1 then
      begin
        Debug('SRC IND = ' + IntToStr(srcind));

        Debug('ATTEMPTING TO PERKELE CONVERT ' + dateref + ' to a date');
        AddGameWorldEvent(strtodate(dateref), dest.Name + ' signs new artist: '
          + newcontract.text, True, EVENT_TYPE_ARTIST_SIGNED, -1,
          GetNewArtistSignedText(newcontract, gameartists.band[srcind], dest,
          strtodate(dateref)));

      end
      else
      begin
        if srcind = -1 then
        begin
          Debug('SRC IND = -1');
          srcind := getartistindex(newcontract.text, predefartists);

          if srcind <> -1 then
          begin
            Debug('ATTEMPTING TO PERKELE CONVERT ' + dateref + ' to a date');

            ImportArtist(predefartists.band[srcind], gameartists);
            AddGameWorldEvent(strtodate(dateref),
              dest.Name + ' signs new artist: ' + newcontract.text, True,
              EVENT_TYPE_ARTIST_SIGNED, -1, GetNewArtistSignedText(newcontract,
              predefartists.band[srcind], dest, strtodate(dateref)));
          end;
        end;
      end;

    end;

  end;

end;

function ContractExists(const contract: IXMLContractType;
  const reclabel: IXMLRecordLabelType): Boolean;
var
  T: integer;
begin
  Result := False;
  for T := 0 to reclabel.SignedArtists.Count - 1 do
  begin
    if contract.text = reclabel.SignedArtists.contract[T].text then
    begin
      Result := True;
      exit;
    end;
  end;
end;

function GetUnsignedArtists: string;
var
  T: integer;

begin
  Result := '';
  for T := 0 to gameartists.Count - 1 do
  begin
    if ArtistHasContract(gameartists.band[T].Name, gamerecordlabels) = False
    then
      Result := Result + gameartists.band[T].Name + ' (' + gameartists.band[T]
        .BandMainGenre + ' / ' + gameartists.band[T].BandSubGenre + ')'#13#10;
  end;

end;

procedure ImportSceneGroup(src: IXMLSceneGroupType;
  dest: IXMLReleaseGroupDBType);
var
  newmsg: IXMLMsgDataType;
  importedgroup: IXMLSceneGroupType;
var
  i, T: integer;
begin
  importedgroup := dest.Add;

  importedgroup.Name := src.Name;
  importedgroup.Abbreviation := src.Abbreviation;
  importedgroup.IncludeCatalogNo := src.IncludeCatalogNo;
  importedgroup.GroupComment := src.GroupComment;
  importedgroup.GroupSkill := src.GroupSkill;
  importedgroup.NFOSettings.WordWrapWidth := src.NFOSettings.WordWrapWidth;
  importedgroup.NFOSettings.CenteringLength := src.NFOSettings.CenteringLength;
  importedgroup.NFOSettings.MaxTitleLength := src.NFOSettings.MaxTitleLength;

  importedgroup.NFOTemplate := src.NFOTemplate;

  importedgroup.NFOTemplate := src.NFOTemplate;

  if src.ReleaseCommentMessages.Count > 0 then
  begin
    for T := 0 to src.ReleaseCommentMessages.Count - 1 do
    begin
      newmsg := importedgroup.ReleaseCommentMessages.Add;
      newmsg.Id := src.ReleaseCommentMessages.MsgData[T].Id;
      Debug('Import releasecomments ID: ' + newmsg.Id);
      for i := 0 to src.ReleaseCommentMessages.MsgData[T].Count - 1 do
        newmsg.Add(src.ReleaseCommentMessages.MsgData[T].RandomMsg[i]);
    end;
    Debug('Resulting count: ' +
      IntToStr(importedgroup.ReleaseCommentMessages.Count));
  end;

  if src.ReleaseNoteMessages.Count > 0 then
  begin

    for T := 0 to src.ReleaseNoteMessages.Count - 1 do
    begin
      newmsg := importedgroup.ReleaseNoteMessages.Add;
      newmsg.Id := src.ReleaseNoteMessages.MsgData[T].Id;
      Debug('Import releasenotes ID: ' + newmsg.Id);
      for i := 0 to src.ReleaseNoteMessages.MsgData[T].Count - 1 do
        newmsg.Add(src.ReleaseNoteMessages.MsgData[T].RandomMsg[i]);
    end;
    Debug('Resulting count: ' +
      IntToStr(importedgroup.ReleaseNoteMessages.Count));
  end;

  for T := 0 to src.ReleaseGenres.Count - 1 do
    importedgroup.ReleaseGenres.Add(src.ReleaseGenres.RelGenreData[T]);

  for T := 0 to src.OutputFormats.Count - 1 do
    importedgroup.OutputFormats.Add(src.OutputFormats.OutFMT[T]);

  for T := 0 to src.ReleaseFormats.Count - 1 do
    importedgroup.ReleaseFormats.Add(src.ReleaseFormats.RelFMT[T]);

end;

function TrackExistsInMix(Name: string; mix: IXMLLiveSetType): Boolean;
var
  u: integer;
begin
  Result := False;
  for u := 0 to mix.Tracklist.Count - 1 do
  begin
    if name = mix.Tracklist.Track[u].text then
    begin
      Result := True;
      exit;
    end;
  end;
end;

function MixNameExists(self: integer; Name: string): Boolean;
var
  x: integer;
begin
  Result := False;
  if name = '' then
    exit;

  for x := 0 to gamelivesets.LiveSet.Count - 1 do
  begin
    if (gamelivesets.LiveSet.Items[x].Name = name) and (x <> self) then
    begin
      Result := True;
      exit;

    end;
  end;
end;

function GetPlayCountForRelease(uid: string): integer;
var
  z, u: integer;
begin
  Result := 0;
  for u := 0 to gamelivesets.LiveSet.Count - 1 do
  begin
    for z := 0 to gamelivesets.LiveSet.Items[u].Tracklist.Count - 1 do
    begin
      if uid = gamelivesets.LiveSet.Items[u].Tracklist.Track[z].releaseuid then
      begin
        inc(Result);
      end;
    end;
  end;
end;

function GetPlayCountForTrackRadioshow(uid: string; showid: string): integer;
var
  z, u: integer;
begin
  Result := 0;
  for u := 0 to gamelivesets.LiveSet.Count - 1 do
  begin
    if showid = gamelivesets.LiveSet.Items[u].RadioShowID then
    begin
      for z := 0 to gamelivesets.LiveSet.Items[u].Tracklist.Count - 1 do
      begin
        if uid = gamelivesets.LiveSet.Items[u].Tracklist.Track[z].SongUID then
        begin
          inc(Result);
        end;
      end;
    end;

  end;
end;

function GetPlayCountForTrack(uid: string): integer;
var
  z, u: integer;
begin
  Result := 0;
  for u := 0 to gamelivesets.LiveSet.Count - 1 do
  begin
    for z := 0 to gamelivesets.LiveSet.Items[u].Tracklist.Count - 1 do
    begin
      if uid = gamelivesets.LiveSet.Items[u].Tracklist.Track[z].SongUID then
      begin
        inc(Result);
      end;
    end;
  end;
end;

function GetVolumeInSeries(artist: string; seriesname: string;
  refindex: integer): integer;
var
  i: integer;
begin
  Debug('GetVolumeInSeries(' + artist + ',' + seriesname + ')');
  Result := 0;
  for i := 0 to gamereleases.Count - 1 do
  begin
    if (gamereleases.Release[i].CompilationSeries = seriesname) and
      (artist = gamereleases.Release[i].artist) and (i <> refindex) then
    begin
      // Debug('INC! at index:'+inttostr(i)+', '+getreleasetitle(gamereleases[i], gamerecordlabels, false));
      inc(Result);
    end;
  end;
  Debug('Result: ' + IntToStr(Result));
end;

function CreateReleaseFromUnreleasedTracks(artist: IXMLBandtype;
  dateref: TDateTime): IXMLReleaseType;
var
  h: integer;
  thelabel: IXMLRecordLabelType;
  pickedsong: string;
  pickedsongind: integer;
  Disc: IXMLDiscType;
  trak: predefinedreleases.IXMLTrackType;
  getsong: IXMLSongType;
  songind: integer;
  maxduration: integer;
  isitreleased: Boolean;
  start: integer;
  lastrelease: integer;
  totalduration: integer;
  unreleasedtrackslist: TStrings;
begin
  unreleasedtrackslist := TStringlist.Create;
  start := 0;
  for h := 0 to gamesongs.Count - 1 do
  begin
    if (gamesongs.Song[h].releaseuid = '') and
      (gamesongs.Song[h].artist = artist.Name) then
    begin
      isitreleased := CheckSongISReleased(gamesongs.Song[h], start,
        lastrelease);
      start := lastrelease;
      if isitreleased = True then
      begin
        Debug('HUIJAUS PERKELE ' + BuildTrackTitle(gamesongs.Song[h]) +
          ' is already released.');
      end
      else
        unreleasedtrackslist.Add(gamesongs.Song[h].SongUID);
    end;
  end;

  if unreleasedtrackslist.Count = 0 then
  begin
    unreleasedtrackslist.Free;
    exit;
  end;
  Result := gamereleases.Add;
  Result.artist := artist.Name;

  thelabel := GetArtistLabelXML(artist.Name, gamerecordlabels);
  if thelabel = nil then
  begin
    (*
      function ChooseLabelXML(artist: string; genre: string; fixsubgenre: boolean;
      subgenre: string; recordlabelpool: IXMLPreDefRecordlabelsType): IXMLRecordLabelType;
    *)
    thelabel := ChooseLabelXML(artist.Name, artist.BandMainGenre,
      artist.BandFixedSubGenre, artist.BandSubGenre, gamerecordlabels);
    Debug('Chosen label = ' + thelabel.Name);
  end;

  if thelabel.ReleaseSettings.Cd = True then
  begin
    maxduration := 45 * 60;
    Result.format := 'CD'
  end
  else if thelabel.ReleaseSettings.Vinyl = True then
  begin
    maxduration := 45 * 60;
    Result.format := 'Vinyl'
  end
  else if thelabel.ReleaseSettings.Digital = True then
  begin
    Result.format := 'Digital';
    maxduration := 79 * 60;
  end;

  Result.formatsubtype := 'Single';

  totalduration := 0;
  Disc := Result.Tracklist.Add;
  Disc.CDIsMixed := False;
  while totalduration < maxduration do
  begin
    pickedsongind := random(unreleasedtrackslist.Count);
    pickedsong := unreleasedtrackslist[pickedsongind];

    songind := FindTrackByUID(pickedsong, gamesongs, 0);
    if songind <> -1 then
    begin
      trak := Disc.Add;
      trak.SongUID := gamesongs.Song[songind].SongUID;
      if gamesongs.Song[songind].VersionName <> '' then
        trak.text := gamesongs.Song[songind].Name + ' (' + gamesongs.Song
          [songind].VersionName + ')'
      else

        trak.text := gamesongs.Song[songind].Name;
      trak.Dynamictrack := False;
      trak.ExternalRemixSrcFlag := False;
      trak.Sourcetrack := 0;
      trak.Sourcedisc := 0;
      trak.ExternalRemixSrcTrack := 0;
      trak.Order := Disc.Count;

      inc(totalduration, gamesongs.Song[songind].Length);
      Debug('Added track: ' + BuildTrackTitle(gamesongs.Song[songind]) +
        ' tracks left in list: ' + IntToStr(unreleasedtrackslist.Count));
      unreleasedtrackslist.Delete(pickedsongind);
      if unreleasedtrackslist.Count = 0 then
        break;

    end;
    // delete song from list after picking so it cannot be picked again,
    // hopefully this works without errors
  end;
  Result.UseAlias := False;
  Result.recordlabel := thelabel.Name;
  Result.VariousArtists := False;
  Result.SongStartIndex := 0;
  Result.SongEndIndex := 0;
  Result.NumberOfPressings := 1;
  Result.ManufactureAmountOverride := -1;
  Result.CDrFlag := False;
  Result.genre := artist.BandMainGenre + ' / ' + artist.BandSubGenre;
  Result.CompilationSeries := 'Unreleased Tracks';
  Result.CompilationVolume := GetVolumeInSeries(artist.Name,
    'Unreleased Tracks', gamereleases.Count - 1);
  Result.title := 'Unreleased Tracks Volume ' +
    IntToStr(Result.CompilationVolume + 1);
  // result.title := GenerateTrackNameEX;
  // result.Title := GenerateReleaseName(Result, gamereleases.Count - 1,
  // gameartists, gamereleases, gamesongs);
  Result.IsDemo := False;
  Result.ReleaseStatus := 'Unreleased';
  Result.ReleaseNumber := GetReleaseID(Result, gamereleases, gamerecordlabels);
  Result.ReleaseDate := SetReleaseDate(incday(dateref, 2 + random(5)), Result);
  Result.UseSubLabel := False;
  Result.JointAlias := False;
  Result.UseOnlyJointAlias := False;

  BuildRelease(Result, gameartists, gamesongs, gamereleases, gamerecordlabels);
  UpdateReleaseCache(gamerecordlabels, gamereleases);
  UpdateSongCache(gamesongs);
  AddReleaseToDB(Result);
  unreleasedtrackslist.Free;
end;

procedure ProcessUnreleasedTracksToLabel(dateref: TDateTime);
var
  listofartists: TStrings;
  i: integer;
  artiststr: string;
  newrel: IXMLReleaseType;
  artist: IXMLBandtype;
  choice: integer;
  foundwithalias: Boolean;
  aliasind: integer;
  IndexOf, artistind: integer;
begin
  choice := random(500);

  if choice < 15 then
  begin
    listofartists := TStringlist.Create;
    for i := 0 to gamesongs.Count - 1 do
    begin
      if (gamesongs.Song[i].releaseuid = '') and
        (gamesongs.Song[i].artist <> Playerband.Name) then
      begin
        if listofartists.IndexOf(gamesongs.Song[i].artist) = -1 then
        begin
          listofartists.Add(gamesongs.Song[i].artist);
        end;
      end;
    end;
    if listofartists.Count = 0 then
    begin

      listofartists.Free;
      exit;

    end;
    Debug(IntToStr(listofartists.Count) + ' artists in list. picking one..');
    artistind := random(listofartists.Count);
    artiststr := listofartists[artistind];
    IndexOf := getartistindex(artiststr, gameartists, foundwithalias, aliasind);
    if IndexOf <> -1 then
    begin
      artist := gameartists.band[IndexOf];
      Debug('Chose: ' + artist.Name);
      newrel := CreateReleaseFromUnreleasedTracks(artist, dateref);
    end;
    listofartists.Free;
  end;

end;

function HTMLGetTrackListString(tracknum: integer;
  trackdata: PredefinedLivesets.IXMLTrackType): string;
var
  tracktext: string;
  extrainfo: string;
begin
  if trackdata.extrainfo <> '' then
  begin
    extrainfo := '[<b>' + trackdata.extrainfo + '</b>]';
  end;

  tracktext := trackdata.text;

  if trackdata.Cdr = True then
    Result := format('%0.2d', [tracknum + 1]) + '. ' + tracktext + ' [CDr] ' +
      extrainfo
  else
    Result := format('%0.2d', [tracknum + 1]) + '. ' + tracktext + ' [' +
      trackdata.recordlabel + ']' + extrainfo;

end;

function GetTrackListString(tracknum: integer;
  trackdata: PredefinedLivesets.IXMLTrackType): string;
var
  tracktext: string;
  extrainfo: string;
begin
  if trackdata.extrainfo <> '' then
  begin
    extrainfo := '[' + trackdata.extrainfo + ']';
  end;

  tracktext := trackdata.text;

  if trackdata.Cdr = True then
    Result := format('%0.2d', [tracknum + 1]) + '. ' + tracktext + ' [CDr] ' +
      extrainfo
  else

    Result := format('%0.2d', [tracknum + 1]) + '. ' + tracktext + ' [' +
      trackdata.recordlabel + ']' + extrainfo;

end;

function GenerateMix(artist: IXMLBandtype; dateref: TDateTime;
  nameoverride: string = ''; typeoverride: string = '';
  venuedataoverride: string = ''; lengthoverride: integer = -1;
  radioshowgenres: Boolean = False;
  radioshowgenredata: IXMLValidGenresType = nil): IXMLLiveSetType;
var
  numtrackstoplay, Y: integer;
  first_track_bpm: integer;
  genre: string;
  actualduration: integer;
  Disc, Track: integer;
  therel: IXMLReleaseType;
  lookup: string;
  Song: IXMLSongType;
  newdisc: IXMLDiscType;
  newtrack: predefinedreleases.IXMLTrackType;
  mixrel: IXMLReleaseType;
  trk: PredefinedLivesets.IXMLTrackType;
  last, choose: integer;
  unreltrackind: integer;
  target_length: integer;
  j, shufflecount: integer;
  threshold: integer;
  relnum: integer;
  isreleased: Boolean;
  newsong: IXMLSongType;
  unreltracks: TStrings;
  pitchpercentage: extended;
begin
  Debug('GenerateMix() -- ' + artist.Name);
  genre := artist.BandMainGenre + ' / ' + artist.BandSubGenre;
  if radioshowgenres = True then
  begin
    Debug('Genre count: ' + IntToStr(radioshowgenredata.Count));

    CollectSinglesForRadioshow(radioshowgenredata, genre_release_list,
      genre_rellist_size, gamereleases, gamerecordlabels)
  end
  else

    CollectSinglesForMix(genre, genre_release_list, genre_rellist_size,
      gamereleases, gamerecordlabels);
  Debug('CollectSinglesForMix Result: ' + IntToStr(genre_rellist_size) +
    ' releases.');
  if genre_rellist_size = 0 then
  begin
    Debug('Exit! No releases found.');
  end;
  unreltracks := TStringlist.Create;
  for Y := 0 to gamesongs.Count - 1 do
  begin
    if (gamesongs.Song[Y].releaseuid = '') and
      (gamesongs.Song[Y].genre + ' / ' + gamesongs.Song[Y].SubGenre = genre)
    then
    begin
      unreltracks.Add(gamesongs.Song[Y].SongUID);

      // debug('Unreltrack: '+buildtracktitle(newsong));
    end;
  end;
  // Debug('Unreltracks: '+inttostr(unreltracks.count));

  if radioshowgenres = True then
  begin
    CollectSinglesByArtistRadioShow(artist, radioshowgenredata,
      ownreleases_list, ownreleases_list_size, gamereleases, gamerecordlabels);

  end
  else
    CollectSinglesByArtist(artist, genre, ownreleases_list,
      ownreleases_list_size, gamereleases, gamerecordlabels);

  Debug('number of releases available for playing: ' +
    IntToStr(genre_rellist_size));

  if genre_rellist_size < 8 then
  begin
    Debug('Not enough releases to play!');
    exit;
  end;

  mixrel := gamereleases.Add;
  Result := gamelivesets.LiveSet.Add;
  Result.artist := artist.Name;
  // Add some random livesets names
  if nameoverride = '' then
  begin
    if randomtextstringexists(gamemixnames,
      'MIX_NAMES_' + uppercase(artist.Name)) then
      Result.Name := GetRandomTextString(gamemixnames,
        'MIX_NAMES_' + uppercase(artist.Name))
    else if randomtextstringexists(gamemixnames,
      'MIX_NAMES_' + uppercase(artist.BandSubGenre)) then
      Result.Name := GetRandomTextString(gamemixnames,
        'MIX_NAMES_' + uppercase(artist.BandSubGenre))
    else if randomtextstringexists(gamemixnames,
      'MIX_NAMES_' + uppercase(artist.BandMainGenre)) then
      Result.Name := GetRandomTextString(gamemixnames,
        'MIX_NAMES_' + uppercase(artist.BandMainGenre))
    else
      Result.Name := GetRandomTextString(gamemixnames, 'MIX_NAMES_GENERIC');

    while MixNameExists(gamelivesets.LiveSet.Count - 1, Result.Name) and
      (Result.Name <> '') do
    begin
      Debug('DO WHILE, mix name exists?');
      if randomtextstringexists(gamemixnames,
        'MIX_NAMES_' + uppercase(artist.Name)) then
        Result.Name := GetRandomTextString(gamemixnames,
          'MIX_NAMES_' + uppercase(artist.Name))
      else if randomtextstringexists(gamemixnames,
        'MIX_NAMES_' + uppercase(artist.BandSubGenre)) then
        Result.Name := GetRandomTextString(gamemixnames,
          'MIX_NAMES_' + uppercase(artist.BandSubGenre))
      else if randomtextstringexists(gamemixnames,
        'MIX_NAMES_' + uppercase(artist.BandMainGenre)) then
        Result.Name := GetRandomTextString(gamemixnames,
          'MIX_NAMES_' + uppercase(artist.BandMainGenre))
      else
        Result.Name := GetRandomTextString(gamemixnames, 'MIX_NAMES_GENERIC');
    end;
  end
  else
    Result.Name := nameoverride;

  mixrel.title := Result.Name;
  mixrel.artist := Result.artist;
  mixrel.CDrFlag := True;
  mixrel.RetailPrice := 0.0;
  mixrel.recordlabel := '';
  mixrel.format := 'Digital';
  if typeoverride = 'radio_show' then
    mixrel.formatsubtype := 'Radio Show'
  else
    mixrel.formatsubtype := 'Mix';

  mixrel.CopiesMade := -1;
  mixrel.CopiesAvailable := -1;
  mixrel.NumberOfPressings := -1;
  // mixrel.VariousArtists := true;
  mixrel.releaseuid := GenerateUniqueID;
  mixrel.ReleaseDate := datetostr(dateref);
  mixrel.ReleaseStatus := 'Released';
  mixrel.JointAlias := False;
  mixrel.UseOnlyJointAlias := False;
  mixrel.UseSubLabel := False;
  mixrel.VariousArtists := True;
  mixrel.UseAlias := False;
  mixrel.ReleaseNumber := 0;
  mixrel.genre := genre;

  mixrel.ManufactureAmountOverride := -1;
  Debug(artist.Name + ' - ' + Result.Name);
  if typeoverride <> '' then
    Result.Type_ := typeoverride
  else

    Result.Type_ := 'studio_mix';
  Result.PerformDate := datetostr(dateref);
  if venuedataoverride <> '' then
    Result.VenueData := venuedataoverride
  else

    Result.VenueData := 'Home Studio';

  mixrel.VenueData := Result.VenueData;
  numtrackstoplay := 9 + random(12);
  Result.Total_length := 0;
  newdisc := mixrel.Tracklist.Add;
  newdisc.CDIsMixed := True;
  newdisc.Disc_Title := 'Mixed by ' + artist.Name;
  if lengthoverride <> -1 then
    target_length := 60 * lengthoverride
  else
    target_length := 60 * (60 * (1 + random(3)));

  // Adjust target length:
  target_length := target_length - (60 * random(3));

  while ((Result.Total_length) < target_length) do
  begin
    trk := Result.Tracklist.Add;
    newtrack := newdisc.Add;
    choose := random(80);
    threshold := 1 + random(4);
    shufflecount := 1 + random(12);
    for j := 0 to shufflecount - 1 do
    begin
      application.processmessages;
      if (choose > 20) and (choose < 21) and (unreltracks.Count > 0) then
      begin
        Debug('Picked unreleased song!');
        Track := random(unreltracks.Count);
        unreltrackind := FindTrackByUID(unreltracks[Track], gamesongs,
          gamesongs.Count);
        if unreltrackind <> -1 then
        begin
          Song := gamesongs.Song[unreltrackind];
          isreleased := CheckSongISReleased(Song, 0, last);
          if isreleased = True then
          begin
            Debug('SONG IS VITU RELEASED SAATANA');
            therel := getsongrelease(Song, 0, last);
            Debug('track: ' + BuildTrackTitle(Song));
            Debug('release: ' + GetReleaseTitle(therel,
              gamerecordlabels, False));
          end
          else
          begin
            therel := nil;
            Debug('release set to NIL');
            Debug('Track = ' + BuildTrackTitle(Song));
          end;

        end;
      end
      else if (choose < threshold) and (ownreleases_list_size > 2) then
      begin
        relnum := random(ownreleases_list_size);
        therel := gamereleases.Release[ownreleases_list[relnum]];
        Disc := random(therel.Tracklist.Count);
        Track := random(therel.Tracklist.Disc[Disc].Count);

        Song := GetSongFromRelease(therel, therel.Tracklist.Disc[Disc].Track
          [Track], gamesongs);
      end
      else
      begin
        relnum := random(genre_rellist_size);
        therel := gamereleases.Release[genre_release_list[relnum]];
        Disc := random(therel.Tracklist.Count);
        Track := random(therel.Tracklist.Disc[Disc].Count);
        Song := GetSongFromRelease(therel, therel.Tracklist.Disc[Disc].Track
          [Track], gamesongs);
      end;
    end;

    while (TrackExistsInMix(BuildTrackTitle(Song), Result)) or
      (Song.VersionName = 'Radio Mix') or (Song.VersionName = 'Radio Edit') or
      (Song.VersionName = 'Acappella') or (Song.VersionName = 'Acapella') or
      (Song.VersionName = 'Accapella') or
      (pos(widestring('Intro'), Song.Name) <> 0) do
    begin
      Debug('song existed or had shit: ' + Song.VersionName);
      choose := random(40);
      threshold := 1 + random(4);

      if (choose < threshold) and (ownreleases_list_size > 2) then
      begin
        relnum := random(ownreleases_list_size);
        therel := gamereleases.Release[ownreleases_list[relnum]];
        Disc := random(therel.Tracklist.Count);
        Track := random(therel.Tracklist.Disc[Disc].Count);
        Debug('Repicked self release: ' + GetReleaseTitle(therel,
          gamerecordlabels, False));
      end
      else
      begin
        relnum := random(genre_rellist_size);
        therel := gamereleases.Release[genre_release_list[relnum]];
        Disc := random(therel.Tracklist.Count);
        Track := random(therel.Tracklist.Disc[Disc].Count);
        Debug('Repicked general release: ' + GetReleaseTitle(therel,
          gamerecordlabels, False));
      end;
      Song := GetSongFromRelease(therel, therel.Tracklist.Disc[Disc].Track
        [Track], gamesongs);

    end;

    trk.Originalduration := Song.Length;
    trk.Playdurationpercentage := 60 + random(18);
    if therel <> nil then
    begin
      if strtodate(therel.ReleaseDate) > dateref then
      begin
        Debug('Upcoming release played! ' + datetostr(dateref) + ' vs ' +
          therel.ReleaseDate);
        trk.extrainfo := 'Upcoming release (' + therel.ReleaseDate + ')';
      end;
      trk.Cdr := False;
      trk.recordlabel := therel.recordlabel;
      trk.releaseuid := therel.releaseuid;
    end
    else
    begin
      Debug('The Release was NIL, CDR FLAG ENABLED.');
      if Song.releaseuid <> '' then
      begin
        Debug('BUT SONG HAS RELEASE UID "' + Song.releaseuid + '" WTF MAB!');
      end;
      trk.Cdr := True;
      trk.extrainfo := 'Artist promo track';

      trk.recordlabel := '';
      trk.releaseuid := '';
    end;
    // These are used for tracking DJ support on releases

    trk.SongUID := Song.SongUID;
    trk.text := BuildTrackTitle(Song);
    Debug('Track: ' + trk.text + ' CDR=' + booltostr(trk.Cdr, True));

    trk.Originalbpm := Song.BPM;

    actualduration := Trunc(trk.Originalduration *
      (trk.Playdurationpercentage / 100));

    newtrack.ExternalRemixSrcFlag := True;
    // newtrack.ExternalRemixSrcRelease := therel.ReleaseUID;

    newtrack.Dynamictrack := False;
    newtrack.SongUID := Song.SongUID;
    newtrack.text := BuildTrackTitle(Song);
    newtrack.Durationoverride := IntToStr(actualduration);
    newtrack.Sourcetrack := 0;
    newtrack.Sourcedisc := 0;
    Result.Total_length := Result.Total_length + actualduration;

  end;
  Result.Global_bpm := Result.Tracklist.Track[0].Originalbpm;

  BuildRelease(mixrel, gameartists, gamesongs, gamereleases, gamerecordlabels);
  UpdateReleaseCache(gamerecordlabels, gamereleases);
  AddGameWorldEvent(incday(strtodate(mixrel.ReleaseDate), 1), '', False,
    EVENT_TYPE_SCENE_RELEASE, gamereleases.Count - 1, '');

  unreltracks.Free;
end;

procedure SimulateMixesAndLivesets(dateref: TDateTime);
var
  eplen, choice: integer;
  artind, z, x, u: integer;
  artist: IXMLBandtype;
  artistlist: TStrings;
  themix: IXMLLiveSetType;
begin
  // check radio schedule

  for x := 0 to TheRadioShows.Count - 1 do
  begin
    for u := 0 to TheRadioShows.RadioShowList[x].Count - 1 do
    begin
      for z := 0 to TheRadioShows.RadioShowList[x].RadioShow[u]
        .AiringSettings.AiringList.Count - 1 do
      begin
        if (dateref = strtodate(TheRadioShows.RadioShowList[x].RadioShow[u]
          .AiringSettings.AiringList.Episode[z].text)) then
        begin
          Debug('Episode match! ' + TheRadioShows.RadioShowList[x].artist +
            ' - ' + TheRadioShows.RadioShowList[x].RadioShow[u].ShowName +
            ', episode ' + IntToStr(z));
          artind := getartistindex(TheRadioShows.RadioShowList[x].artist,
            gameartists);
          artist := gameartists.band[artind];
          if TheRadioShows.RadioShowList[x].RadioShow[u]
            .AiringSettings.AiringList.Episode[z].lengthoverride <> -1 then
            eplen := TheRadioShows.RadioShowList[x].RadioShow[u]
              .AiringSettings.AiringList.Episode[z].lengthoverride
          else
            eplen := TheRadioShows.RadioShowList[x].RadioShow[u]
              .AiringSettings.EpisodeLength;
          if TheRadioShows.RadioShowList[x].RadioShow[u]
            .AiringSettings.AiringList.Episode[z].title <> '' then
          begin
            themix := GenerateMix(artist, dateref,
              format('%s %0.3d: %s',
              [TheRadioShows.RadioShowList[x].RadioShow[u].ShowName, z + 1,
              TheRadioShows.RadioShowList[x].RadioShow[u]
              .AiringSettings.AiringList.Episode[z].title]), 'radio_show',
              TheRadioShows.RadioShowList[x].RadioShow[u]
              .AiringSettings.Channel, eplen, True,
              TheRadioShows.RadioShowList[x].RadioShow[u]
              .AiringSettings.ValidGenres);
          end
          else

            themix := GenerateMix(artist, dateref,
              format('%s %0.3d', [TheRadioShows.RadioShowList[x].RadioShow[u]
              .ShowName, z + 1]), 'radio_show',
              TheRadioShows.RadioShowList[x].RadioShow[u]
              .AiringSettings.Channel, eplen, True,
              TheRadioShows.RadioShowList[x].RadioShow[u]
              .AiringSettings.ValidGenres);

          themix.RadioShowID := TheRadioShows.RadioShowList[x].RadioShow
            [u].UniqueID;

        end;
      end;
    end;
  end;

  choice := random(11500);
  if choice < 20 then
  begin
    Debug('Liveset generating...');
    artistlist := TStringlist.Create;
    for u := 0 to gameartists.Count - 1 do
    begin
      if (gameartists.band[u].BandMainGenre = Playerband.BandMainGenre) and
        (gameartists.band[u].BandSubGenre = Playerband.BandSubGenre) then
        artistlist.Add(gameartists[u].Name);
    end;
    u := random(artistlist.Count);
    x := getartistindex(artistlist[u]);
    artist := gameartists.band[x];
    themix := GenerateMix(artist, game_date);
    Debug('The Mix == ' + themix.artist + ' - ' + themix.Name);
  end;
end;

procedure UpdateLabelPredefs(importedrecordlabel: IXMLRecordLabelType;
  src: IXMLRecordLabelType; startindex: integer);
var
  j, x, Y: integer;
  importedtrack: recordlabels.IXMLGeneratedTrackType;
  importedartistentry: recordlabels.IXMLReleaseArtistEntryType;
  importeddisc: recordlabels.IXMLGeneratedDiscType;
  importedrelease: recordlabels.IXMLGeneratedReleaseType;
begin

  for j := startindex to src.predefdiscography.Count - 1 do
  begin
    importedrelease := importedrecordlabel.predefdiscography.Add;
    importedrelease.artist := src.predefdiscography.GeneratedRelease[j].artist;
    importedrelease.title := src.predefdiscography.GeneratedRelease[j].title;

    importedrelease.releaseuid := src.predefdiscography.GeneratedRelease[j]
      .releaseuid;
    importedrelease.ReleaseParentUID := src.predefdiscography.GeneratedRelease
      [j].ReleaseParentUID;
    importedrelease.ReleaseAlias := src.predefdiscography.GeneratedRelease[j]
      .ReleaseAlias;
    importedrelease.UseAlias := src.predefdiscography.GeneratedRelease
      [j].UseAlias;

    importedrelease.IsVA := src.predefdiscography.GeneratedRelease[j].IsVA;
    importedrelease.IsTrueVA := src.predefdiscography.GeneratedRelease
      [j].IsTrueVA;
    importedrelease.triggered := False;

    importedrelease.NumPressings := src.predefdiscography.GeneratedRelease[j]
      .NumPressings;
    importedrelease.PressingLimit := src.predefdiscography.GeneratedRelease[j]
      .PressingLimit;

    importedrelease.recordlabel := src.predefdiscography.GeneratedRelease[j]
      .recordlabel;
    importedrelease.ReleaseTriggerDate := src.predefdiscography.GeneratedRelease
      [j].ReleaseTriggerDate;
    importedrelease.ReleaseFormat := src.predefdiscography.GeneratedRelease[j]
      .ReleaseFormat;
    importedrelease.ReleaseGenre := src.predefdiscography.GeneratedRelease[j]
      .ReleaseGenre;
    importedrelease.CoverFront := src.predefdiscography.GeneratedRelease[j]
      .CoverFront;
    importedrelease.CoverBack := src.predefdiscography.GeneratedRelease[j]
      .CoverBack;

    importedrelease.ReleaseNotes := src.predefdiscography.GeneratedRelease[j]
      .ReleaseNotes;
    importedrelease.CDrFlag := src.predefdiscography.GeneratedRelease
      [j].CDrFlag;

    if src.predefdiscography.GeneratedRelease[j].ReleaseArtists.Count > 0 then
    begin
      for x := 0 to src.predefdiscography.GeneratedRelease[j]
        .ReleaseArtists.Count - 1 do
      begin
        importedartistentry := importedrelease.ReleaseArtists.Add;
        importedartistentry.Join := src.predefdiscography.GeneratedRelease[j]
          .ReleaseArtists.ReleaseArtistData[x].Join;
        importedartistentry.text := src.predefdiscography.GeneratedRelease[j]
          .ReleaseArtists.ReleaseArtistData[x].text;
      end;
    end;

    Debug('Importing new release: ' + RLGetPregenReleaseArtist(importedrelease,
      importedrelease.ReleaseArtists) + ' - ' + importedrelease.title + ' (' +
      importedrelease.ReleaseTriggerDate + ')');

    for x := 0 to src.predefdiscography.GeneratedRelease[j]
      .TracksContainer.Count - 1 do
    begin
      importeddisc := importedrelease.TracksContainer.Add;
      importeddisc.CDMixed := src.predefdiscography.GeneratedRelease[j]
        .TracksContainer.GeneratedDisc[x].CDMixed;
      for Y := 0 to src.predefdiscography.GeneratedRelease[j]
        .TracksContainer.GeneratedDisc[x].GeneratedTrack.Count - 1 do
      begin
        importedtrack := importeddisc.GeneratedTrack.Add;
        importedtrack.Len := src.predefdiscography.GeneratedRelease[j]
          .TracksContainer.GeneratedDisc[x].GeneratedTrack.Items[Y].Len;
        importedtrack.text := src.predefdiscography.GeneratedRelease[j]
          .TracksContainer.GeneratedDisc[x].GeneratedTrack.Items[Y].text;
        importedtrack.Featuring := src.predefdiscography.GeneratedRelease[j]
          .TracksContainer.GeneratedDisc[x].GeneratedTrack.Items[Y].Featuring;
        importedtrack.Artistjoin := src.predefdiscography.GeneratedRelease[j]
          .TracksContainer.GeneratedDisc[x].GeneratedTrack.Items[Y].Artistjoin;
        importedtrack.artist := src.predefdiscography.GeneratedRelease[j]
          .TracksContainer.GeneratedDisc[x].GeneratedTrack.Items[Y].artist;
        importedtrack.Remixer := src.predefdiscography.GeneratedRelease[j]
          .TracksContainer.GeneratedDisc[x].GeneratedTrack.Items[Y].Remixer;
      end;

    end;
    // debug('Scripted release "' + importedrelease.Title +
    // '" to be released on ' + importedrelease.RecordLabel +
    // ' (trigger date: ' + importedrelease.ReleaseTriggerDate +
    // ') imported for label ' + importedrecordlabel.Name);
  end;

end;

procedure ImportNewLabel(src: IXMLRecordLabelType;
  dest: IXMLPredefRecordLabelsType; dateref: string);
var
  newcontract: IXMLContractType;
  importedrecordlabel: IXMLRecordLabelType;
  importedtrack: recordlabels.IXMLGeneratedTrackType;
  importeddisc: recordlabels.IXMLGeneratedDiscType;
  importedrelease: recordlabels.IXMLGeneratedReleaseType;
  importedartistentry: recordlabels.IXMLReleaseArtistEntryType;
  x, Y, j: integer;
begin

  importedrecordlabel := dest.Add;
  importedrecordlabel.Name := src.Name;
  importedrecordlabel.FoundedYear := src.FoundedYear;
  importedrecordlabel.FoundedDate := src.FoundedDate;

  importedrecordlabel.GenerateAIHypeText := src.GenerateAIHypeText;
  // debug('Added record label "' + importedrecordlabel.Name + '"');

  for j := 0 to src.LabelManagers.Count - 1 do
    importedrecordlabel.LabelManagers.Add(src.LabelManagers.Person[j]);

  importedrecordlabel.Releasecodes.Vinyl := src.Releasecodes.Vinyl;
  importedrecordlabel.Releasecodes.Cd := src.Releasecodes.Cd;
  importedrecordlabel.Releasecodes.Digital := src.Releasecodes.Digital;
  importedrecordlabel.UseSingleReleaseCode := src.UseSingleReleaseCode;
  importedrecordlabel.Contact := src.Contact;
  importedrecordlabel.LabelURL := src.LabelURL;
  importedrecordlabel.Staffsize := src.Staffsize;
  importedrecordlabel.ParentLabel := src.ParentLabel;

  importedrecordlabel.ReleaseSettings.Cd := src.ReleaseSettings.Cd;
  importedrecordlabel.ReleaseSettings.Vinyl := src.ReleaseSettings.Vinyl;
  importedrecordlabel.ReleaseSettings.Digital := src.ReleaseSettings.Digital;

  importedrecordlabel.ReleaseNumberStart := src.ReleaseNumberStart;

  importedrecordlabel.LabelLaunchMessage := src.LabelLaunchMessage;
  importedrecordlabel.LabelRelaunchDate := src.LabelRelaunchDate;
  importedrecordlabel.LabelRelaunchMessage := src.LabelRelaunchMessage;
  importedrecordlabel.LabelLaunchMessage := src.LabelLaunchMessage;
  importedrecordlabel.ReleaseNumberStart := src.ReleaseNumberStart;

  importedrecordlabel.LabelDescription := src.LabelDescription;

  importedrecordlabel.LabelDefunctDate := src.LabelDefunctDate;
  importedrecordlabel.LabelActive := src.LabelActive;
  importedrecordlabel.LabelDefunctAnnouncement := src.LabelDefunctAnnouncement;
  importedrecordlabel.LabelDefunctAction := src.LabelDefunctAction;
  importedrecordlabel.LabelDefunctSublabelSelection :=
    src.LabelDefunctSublabelSelection;
  importedrecordlabel.LabelDefunctMoveTarget := src.LabelDefunctMoveTarget;
  importedrecordlabel.LabelDefunctTerminateRemaining :=
    src.LabelDefunctTerminateRemaining;

  importedrecordlabel.LabelDigitalSwitchMSGTitle :=
    src.LabelDigitalSwitchMSGTitle;
  importedrecordlabel.LabelDigitalSwitchMSGText :=
    src.LabelDigitalSwitchMSGText;

  importedrecordlabel.SwitchToDigitalReleases := src.SwitchToDigitalReleases;
  importedrecordlabel.ReleaseVinylsDigitally := src.ReleaseVinylsDigitally;
  importedrecordlabel.DigitalReleaseSublabel := src.DigitalReleaseSublabel;
  importedrecordlabel.DigitalReleaseStartDate := src.DigitalReleaseStartDate;

  importedrecordlabel.LogoImage := src.LogoImage;
  importedrecordlabel.Cash := src.Cash;
  importedrecordlabel.ReleasesMainGenre := src.ReleasesMainGenre;
  importedrecordlabel.ReleasesFixSubGenre := src.ReleasesFixSubGenre;
  importedrecordlabel.ReleasesSubGenre := src.ReleasesSubGenre;

  if src.predefdiscography.Count > 0 then
  begin
    for j := 0 to src.predefdiscography.Count - 1 do
    begin
      importedrelease := importedrecordlabel.predefdiscography.Add;
      importedrelease.artist := src.predefdiscography.GeneratedRelease
        [j].artist;
      importedrelease.title := src.predefdiscography.GeneratedRelease[j].title;

      importedrelease.releaseuid := src.predefdiscography.GeneratedRelease[j]
        .releaseuid;
      importedrelease.ReleaseParentUID := src.predefdiscography.GeneratedRelease
        [j].ReleaseParentUID;

      importedrelease.ReleaseAlias := src.predefdiscography.GeneratedRelease[j]
        .ReleaseAlias;
      importedrelease.UseAlias := src.predefdiscography.GeneratedRelease
        [j].UseAlias;
      importedrelease.IsVA := src.predefdiscography.GeneratedRelease[j].IsVA;
      importedrelease.IsTrueVA := src.predefdiscography.GeneratedRelease
        [j].IsTrueVA;
      importedrelease.triggered := False;

      importedrelease.NumPressings := src.predefdiscography.GeneratedRelease[j]
        .NumPressings;
      importedrelease.PressingLimit := src.predefdiscography.GeneratedRelease[j]
        .PressingLimit;

      importedrelease.recordlabel := src.predefdiscography.GeneratedRelease[j]
        .recordlabel;
      importedrelease.ReleaseTriggerDate :=
        src.predefdiscography.GeneratedRelease[j].ReleaseTriggerDate;
      importedrelease.ReleaseFormat := src.predefdiscography.GeneratedRelease[j]
        .ReleaseFormat;
      importedrelease.ReleaseGenre := src.predefdiscography.GeneratedRelease[j]
        .ReleaseGenre;
      importedrelease.CoverFront := src.predefdiscography.GeneratedRelease[j]
        .CoverFront;
      importedrelease.CoverBack := src.predefdiscography.GeneratedRelease[j]
        .CoverBack;

      importedrelease.ReleaseNotes := src.predefdiscography.GeneratedRelease[j]
        .ReleaseNotes;
      importedrelease.CDrFlag := src.predefdiscography.GeneratedRelease
        [j].CDrFlag;

      if src.predefdiscography.GeneratedRelease[j].ReleaseArtists.Count > 0 then
      begin
        for x := 0 to src.predefdiscography.GeneratedRelease[j]
          .ReleaseArtists.Count - 1 do
        begin
          importedartistentry := importedrelease.ReleaseArtists.Add;
          importedartistentry.Join := src.predefdiscography.GeneratedRelease[j]
            .ReleaseArtists.ReleaseArtistData[x].Join;
          importedartistentry.text := src.predefdiscography.GeneratedRelease[j]
            .ReleaseArtists.ReleaseArtistData[x].text;
        end;
      end;
      for x := 0 to src.predefdiscography.GeneratedRelease[j]
        .TracksContainer.Count - 1 do
      begin
        importeddisc := importedrelease.TracksContainer.Add;
        importeddisc.CDMixed := src.predefdiscography.GeneratedRelease[j]
          .TracksContainer.GeneratedDisc[x].CDMixed;
        for Y := 0 to src.predefdiscography.GeneratedRelease[j]
          .TracksContainer.GeneratedDisc[x].GeneratedTrack.Count - 1 do
        begin
          importedtrack := importeddisc.GeneratedTrack.Add;
          importedtrack.Len := src.predefdiscography.GeneratedRelease[j]
            .TracksContainer.GeneratedDisc[x].GeneratedTrack.Items[Y].Len;
          importedtrack.text := src.predefdiscography.GeneratedRelease[j]
            .TracksContainer.GeneratedDisc[x].GeneratedTrack.Items[Y].text;
          importedtrack.Featuring := src.predefdiscography.GeneratedRelease[j]
            .TracksContainer.GeneratedDisc[x].GeneratedTrack.Items[Y].Featuring;
          importedtrack.Artistjoin := src.predefdiscography.GeneratedRelease[j]
            .TracksContainer.GeneratedDisc[x].GeneratedTrack.Items[Y]
            .Artistjoin;
          importedtrack.artist := src.predefdiscography.GeneratedRelease[j]
            .TracksContainer.GeneratedDisc[x].GeneratedTrack.Items[Y].artist;
          importedtrack.Remixer := src.predefdiscography.GeneratedRelease[j]
            .TracksContainer.GeneratedDisc[x].GeneratedTrack.Items[Y].Remixer;
        end;

      end;
      // debug('Scripted release "' + importedrelease.Title +
      // '" to be released on ' + importedrelease.RecordLabel +
      // ' (trigger date: ' + importedrelease.ReleaseTriggerDate +
      // ') imported for label ' + importedrecordlabel.Name);
    end;

  end;

  for j := 0 to src.SignedArtists.Count - 1 do
  begin
    if (strtodate(src.SignedArtists.contract[j].Signed_since) <=
      strtodate(dateref)) and (ContractExists(src.SignedArtists.contract[j],
      importedrecordlabel) = False) then
    begin
      newcontract := importedrecordlabel.SignedArtists.Add;
      newcontract.Signed_since := src.SignedArtists.contract[j].Signed_since;
      newcontract.Contract_expire := src.SignedArtists.contract[j]
        .Contract_expire;
      newcontract.text := src.SignedArtists.contract[j].text;
      newcontract.Advanceminimum := src.SignedArtists.contract[j]
        .Advanceminimum;
      newcontract.Advancemaximum := src.SignedArtists.contract[j]
        .Advancemaximum;

      newcontract.Livecut_artist := src.SignedArtists.contract[j]
        .Livecut_artist;

      newcontract.Livecut_label := src.SignedArtists.contract[j].Livecut_label;

      newcontract.ReleaseRoyalty_Artist := src.SignedArtists.contract[j]
        .ReleaseRoyalty_Artist;
      newcontract.ReleaseRoyalty_Label := src.SignedArtists.contract[j]
        .ReleaseRoyalty_Label;

      newcontract.Release_singles := src.SignedArtists.contract[j]
        .Release_singles;
      newcontract.Release_albums := src.SignedArtists.contract[j]
        .Release_albums;
      // form24.LogMessage('Added contract "' + newcontract.Text + '"');
      // debug('Added contract "' + newcontract.Text + '"');

    end;
  end;

end;

function GetMusicStoreIndex(Name: string): integer;
var
  T: integer;
begin
  Result := -1;
  for T := 0 to gamemusicshops.Count - 1 do
  begin
    if Name = gamemusicshops.store[T].Name then
    begin
      Result := T;
      exit;
    end;
  end;
end;

procedure AddNewMusicShop(store: IXMLStoreType);
begin
  ImportMusicStore(store, gamemusicshops);
  UpdateMusicshopsList;

end;

procedure CheckLabelSchedules(date: string; pregamemode: Boolean = False);
var
  u, labelind, Y, z, i: integer;
  reldate: TDateTime;
  ParentLabel: IXMLRecordLabelType;
  relcredit: IXMLReleaseCoProducerType;
  artistname: string;
  stock: Boolean;
  genreartists, labellist: TStrings;
  event_temp: PreGameEvent;
  thenewrel: IXMLReleaseType;
begin
  for i := 0 to thereleaseschedules.Count - 1 do
  begin

    // Add "Triggered" flag to prevent duplicates
    Debug('Checking: ' + thereleaseschedules.Schedule[i].Label_);
    for z := 0 to thereleaseschedules.Schedule[i].Count - 1 do
    begin
      if (date = thereleaseschedules.Schedule[i].GenRelease[z].date) and
        (thereleaseschedules.Schedule[i].GenRelease[z].IsTriggered = False) then
      begin
        Debug('DATE MATCH! ' + date);
        Debug('Generate: ' + thereleaseschedules.Schedule[i].GenRelease
          [z].Rlstype);
        if thereleaseschedules.Schedule[i].GenRelease[z].nameoverride <> '' then
          Debug('name: ' + thereleaseschedules.Schedule[i].GenRelease[z]
            .nameoverride);

        if thereleaseschedules.Schedule[i].GenRelease[z].Rlstype = 'Single' then
        begin
          reldate := strtodate(thereleaseschedules.Schedule[i]
            .GenRelease[z].date);
          if (thereleaseschedules.Schedule[i].GenRelease[z].ReleaseDateMinDays
            <> -1) and (thereleaseschedules.Schedule[i].GenRelease[z]
            .ReleaseDateMaxDays <> -1) then
          begin
            reldate := incday(reldate, thereleaseschedules.Schedule[i]
              .GenRelease[z].ReleaseDateMinDays +
              random(thereleaseschedules.Schedule[i].GenRelease[z]
              .ReleaseDateMaxDays - thereleaseschedules.Schedule[i].GenRelease
              [z].ReleaseDateMinDays));
          end
          else

            reldate := incday(reldate, 2 + random(6));

          labelind := GetRecordLabelIndex(thereleaseschedules.Schedule[i]
            .Label_, gamerecordlabels);
          if gamerecordlabels.recordlabel[labelind].SignedArtists.Count = 0 then
          begin
            Debug('Generating random guest release (not enough signed artists on label)');
            Debug('No signed artists!');
            if gamerecordlabels.recordlabel[labelind].ParentLabel <> '' then
            begin
              Debug('Sublabel of ' + gamerecordlabels.recordlabel[labelind]
                .ParentLabel + ' trying parent label artists first');
              ParentLabel :=
                FindRecordLabel(gamerecordlabels.recordlabel[labelind]
                .ParentLabel, gamerecordlabels);
              if ParentLabel.SignedArtists.Count > 0 then
              begin
                Debug('has ' + IntToStr(ParentLabel.SignedArtists.Count) +
                  ' artists.');
                artistname := ParentLabel.SignedArtists.contract
                  [random(ParentLabel.SignedArtists.Count)].text;
              end
              else
              begin
                Debug('Picking random shit');
                Debug('build list ..');
                genreartists := BuildGenreArtistList
                  (gamerecordlabels.recordlabel[labelind].ReleasesMainGenre +
                  ' / ' + gamerecordlabels.recordlabel[labelind]
                  .ReleasesSubGenre);
                Debug('done');
                Debug(IntToStr(genreartists.Count) + ' artists in genre ' +
                  gamerecordlabels.recordlabel[labelind].ReleasesMainGenre +
                  ' / ' + gamerecordlabels.recordlabel[labelind]
                  .ReleasesSubGenre);
                if genreartists.Count > 0 then
                begin
                  artistname := genreartists[random(genreartists.Count)];
                  Debug('Artist = ' + artistname);
                end;

              end;

            end
            else
            begin

              genreartists := BuildGenreArtistList
                (gamerecordlabels.recordlabel[labelind].ReleasesMainGenre +
                ' / ' + gamerecordlabels.recordlabel[labelind]
                .ReleasesSubGenre);
              Debug(IntToStr(genreartists.Count) + ' artists in genre ' +
                gamerecordlabels.recordlabel[labelind].ReleasesMainGenre + ' / '
                + gamerecordlabels.recordlabel[labelind].ReleasesSubGenre);
              if genreartists.Count > 0 then
              begin
                artistname := genreartists[random(genreartists.Count)];
                Debug('Artist = ' + artistname);
              end;
            end;

          end;
          Debug('Release date set to: ' + datetostr(reldate));

          thenewrel := DefaultReleaseGenerator_GenerateSingle(gameartists,
            thereleaseschedules.Schedule[i].Label_,
            thereleaseschedules.Schedule[i].GenRelease[z].Formatoverride,
            artistname, gamesongs, gamereleases, gamerecordlabels, True,
            datetostr(reldate));
          thenewrel.ReleaseStatus := 'Unreleased';

          if thenewrel <> nil then
          begin

            if pregamemode = True then
            begin
              // This old code is potentially bad because it messes up the order
              // of the built event list, thus missing some events at the end of the list
              //
              // So let's just release the record immediately and stock it
              //
              // event_temp.EventDate := reldate;
              // event_temp.Event_Type := PREGAME_EVENT_CHECKRELEASES;
              // event_temp.event_string_data := '';
              // event_temp.event_data_type_info := 'Check releases';
              // event_temp.event_index_data1 := -1;
              // event_temp.event_index_data2 := -1;
              // AddNewPreGameEvent(event_temp);
              // SortEvents(pregameevents);
              thenewrel.ReleaseStatus := 'Released';

              for Y := 0 to gamemusicshops.Count - 1 do
              begin
                stock := CheckAndStockRelease(thenewrel,
                  gamemusicshops.store[Y]);
              end;

            end;
            thereleaseschedules.Schedule[i].GenRelease[z].IsTriggered := True;

            AddSingleReleaseAsTransaction(thenewrel);
          end;

        end
        else if thereleaseschedules.Schedule[i].GenRelease[z].Rlstype = 'Album'
        then
        begin
          reldate := strtodate(thereleaseschedules.Schedule[i]
            .GenRelease[z].date);
          if (thereleaseschedules.Schedule[i].GenRelease[z].ReleaseDateMinDays
            <> -1) and (thereleaseschedules.Schedule[i].GenRelease[z]
            .ReleaseDateMaxDays <> -1) then
          begin
            reldate := incday(reldate, thereleaseschedules.Schedule[i]
              .GenRelease[z].ReleaseDateMinDays +
              random(thereleaseschedules.Schedule[i].GenRelease[z]
              .ReleaseDateMaxDays - thereleaseschedules.Schedule[i].GenRelease
              [z].ReleaseDateMinDays));
          end
          else
            reldate := incday(reldate, 2 + random(6));
          thenewrel := DefaultReleaseGenerator_GenerateAlbum(gameartists,
            thereleaseschedules.Schedule[i].Label_, '', '', gamesongs,
            gamereleases, gamerecordlabels, True, datetostr(reldate));

          if thereleaseschedules.Schedule[i].GenRelease[z].CoverImageFront <> ''
          then
          begin
            Debug('Including cover image - ' + thenewrel.CoverImageFront);
            thenewrel.CoverImageFront := thereleaseschedules.Schedule[i]
              .GenRelease[z].CoverImageFront;
          end;

          thenewrel.ReleaseStatus := 'Unreleased';
          if thenewrel <> nil then
          begin

            if pregamemode = True then
            begin
              (* event_temp.EventDate := reldate;
                event_temp.Event_Type := PREGAME_EVENT_CHECKRELEASES;
                event_temp.event_string_data := '';
                event_temp.event_data_type_info := 'Check releases';
                event_temp.event_index_data1 := -1;
                event_temp.event_index_data2 := -1;
                AddNewPreGameEvent(event_temp);
                SortEvents(pregameevents); *)

              thenewrel.ReleaseStatus := 'Released';

              for Y := 0 to gamemusicshops.Count - 1 do
              begin
                stock := CheckAndStockRelease(thenewrel,
                  gamemusicshops.store[Y]);
              end;

            end;

            thereleaseschedules.Schedule[i].GenRelease[z].IsTriggered := True;
            AddSingleReleaseAsTransaction(thenewrel);
          end;

        end
        else if thereleaseschedules.Schedule[i].GenRelease[z].Rlstype = 'Compilation'
        then
        begin
          reldate := strtodate(thereleaseschedules.Schedule[i]
            .GenRelease[z].date);
          if (thereleaseschedules.Schedule[i].GenRelease[z].ReleaseDateMinDays
            <> -1) and (thereleaseschedules.Schedule[i].GenRelease[z]
            .ReleaseDateMaxDays <> -1) then
          begin
            reldate := incday(reldate, thereleaseschedules.Schedule[i]
              .GenRelease[z].ReleaseDateMinDays +
              random(thereleaseschedules.Schedule[i].GenRelease[z]
              .ReleaseDateMaxDays - thereleaseschedules.Schedule[i].GenRelease
              [z].ReleaseDateMinDays));
          end
          else
            reldate := incday(reldate, 2 + random(6));

          thenewrel := DefaultReleaseGenerator_GenerateCompilation(gameartists,
            thereleaseschedules.Schedule[i].Label_, '', gamesongs, gamereleases,
            gamerecordlabels, True, datetostr(reldate),
            thereleaseschedules.Schedule[i].GenRelease[z].nameoverride,
            thereleaseschedules.Schedule[i].GenRelease[z].Mintracks,
            thereleaseschedules.Schedule[i].GenRelease[z].Maxtracks,
            thereleaseschedules.Schedule[i].GenRelease[z].Max_exclusives,
            thereleaseschedules.Schedule[i].GenRelease[z].Labelsamplerflag,
            thereleaseschedules.Schedule[i].GenRelease[z].Promoonlyflag,
            thereleaseschedules.Schedule[i].GenRelease[z].Formatoverride,
            thereleaseschedules.Schedule[i].GenRelease[z].Disccount,
            thereleaseschedules.Schedule[i].GenRelease[z]
            .Generatemixedcompilation);

          if thereleaseschedules.Schedule[i].GenRelease[z].DiscInfo.Count > 0
          then
          begin
            for u := 0 to thenewrel.Tracklist.Count - 1 do
            begin
              thenewrel.Tracklist.Disc[u].Disc_Title :=
                thereleaseschedules.Schedule[i].GenRelease[z]
                .DiscInfo.InfoEntry[u].text;
            end;

            for u := 0 to thereleaseschedules.Schedule[i].GenRelease[z]
              .DiscInfo.Count - 1 do
            begin
              relcredit := thenewrel.ReleaseCredits.Add;
              relcredit.Artistrole := 'DJ Mix';
              relcredit.text := thereleaseschedules.Schedule[i].GenRelease[z]
                .DiscInfo.InfoEntry[u].band;
            end;

          end;

          if thereleaseschedules.Schedule[i].GenRelease[z].CoverImageFront <> ''
          then
          begin
            Debug('Including cover image - ' + thenewrel.CoverImageFront);
            thenewrel.CoverImageFront := thereleaseschedules.Schedule[i]
              .GenRelease[z].CoverImageFront;
          end;

          if thenewrel <> nil then
          begin

            if pregamemode = True then
            begin
              (* event_temp.EventDate := reldate;
                event_temp.Event_Type := PREGAME_EVENT_CHECKRELEASES;
                event_temp.event_string_data := '';
                event_temp.event_data_type_info := 'Check releases';
                event_temp.event_index_data1 := -1;
                event_temp.event_index_data2 := -1;
                AddNewPreGameEvent(event_temp);
                SortEvents(pregameevents); *)

              thenewrel.ReleaseStatus := 'Released';

              for Y := 0 to gamemusicshops.Count - 1 do
              begin
                stock := CheckAndStockRelease(thenewrel,
                  gamemusicshops.store[Y]);
              end;

            end;

            if thereleaseschedules.Schedule[i].GenRelease[z].HypeText <> '' then
              thenewrel.LabelHypeText := thereleaseschedules.Schedule[i]
                .GenRelease[z].HypeText;

            thenewrel.ReleaseStatus := 'Unreleased';

            thereleaseschedules.Schedule[i].GenRelease[z].IsTriggered := True;
          end
          else
            Debug('VITTU SAATANA PERKELE RELEASE WAS VITTU NULL!');
        end;
      end;
    end;
  end;
  genreartists.Free;
  labellist.Free;
end;

procedure CheckPredefinedReleases(date: string);
var
  i: integer;
  x: integer;
  releasename: string;
  labelind: integer;
  indextodelete: array of integer;
  artisttodeletefrom: array of integer;
  randomdaysbetween, entrycount: integer;
  triggerdate: TDateTime;
  curdate: TDateTime;
begin
  entrycount := 0;
  randomdaysbetween := random(25);

  (*

    NOTE

    No need to delete this shit because we set
    the 'Triggered' flag to True

    for i := 0 to gameartists.Count - 1 do
    begin
    if gameartists.band[i].PredefDiscoGraphy.Count > 0 then
    begin

    for x := 0 to gameartists.band[i].PredefDiscoGraphy.Count - 1 do
    begin

    triggerdate := strtodate(
    gameartists.band[i].PredefDiscoGraphy.GeneratedRelease[x].ReleaseTriggerDate);
    curdate := strtodate(date);
    if (curdate > triggerdate) then
    begin
    debug('Pruning old predefined release ' +
    gameartists.band[i].PredefDiscoGraphy.GeneratedRelease[x].Title +
    ' from ' + gameartists.Band[i].Name);
    debug('Date was ' + datetostr(triggerdate));
    debug('And this date is ' + datetostr(curdate));
    setlength(indextodelete, entrycount + 1);
    setlength(artisttodeletefrom, entrycount + 1);
    indextodelete[entrycount] := x;
    artisttodeletefrom[entrycount] := i;
    Inc(entrycount);
    end;
    end;
    end;
    end;

    if entrycount > 0 then
    begin
    debug('Committing XML changes');

    for I := 0 to entrycount - 1 do
    begin
    debug('Delete ' + gameartists.band[artisttodeletefrom[i]].Name +
    ' release ' + gameartists.band[artisttodeletefrom[i]].PredefDiscoGraphy.GeneratedRelease[indextodelete[i]].Title);
    gameartists.band[artisttodeletefrom[i]].PredefDiscoGraphy.Delete(indextodelete[i]);
    end;

    end;

  *)

  for i := 0 to gameartists.Count - 1 do
  begin
    if gameartists.band[i].predefdiscography.Count > 0 then
    begin

      for x := 0 to gameartists.band[i].predefdiscography.Count - 1 do
      begin

        labelind := GetRecordLabelIndex
          (gameartists.band[i].predefdiscography.GeneratedRelease[x]
          .recordlabel, gamerecordlabels);
        if labelind <> -1 then
        begin
          // debug('Label exists!');
        end
        else
        begin
          // debug('Label does not exist??');
          randomdaysbetween := 1;
        end;

        triggerdate :=
          strtodate(gameartists.band[i].predefdiscography.GeneratedRelease[x]
          .ReleaseTriggerDate);
        curdate := strtodate(date);

        // debug('Days between dates: '+inttostr(daysbetween(curdate,triggerdate)));
        // debug('Current release name: '+releasename);
        // VITTU PERKELE DONT DO IT SEVERAL TIMES YOU HOMO!
        if ((daysbetween(curdate, triggerdate) <= randomdaysbetween) and
          (curdate <= triggerdate)) and
          (gameartists.band[i].predefdiscography.GeneratedRelease[x]
          .triggered = False) then
        begin
          Debug('Triggering release of ' + gameartists.band[i]
            .predefdiscography.GeneratedRelease[x].title + ' on ' +
            gameartists.band[i].predefdiscography.GeneratedRelease[x]
            .recordlabel);
          Debug('Current date: ' + datetostr(curdate) + ' trigger date ' +
            datetostr(triggerdate));
          Debug('Days between: ' + IntToStr(daysbetween(curdate, triggerdate)));
          // if FindReleaseByBuiltName(gamerecordlabels, gamereleases, )
          newrelease := generatepredefinedrelease(gameartists.band[i],
            gameartists.band[i].predefdiscography.GeneratedRelease[x],
            gamereleases, gameartists, gamesongs, gamerecordlabels);
          releasename := GetCatalogNo(newrelease, gamerecordlabels);
          newrelease.ReleaseStatus := 'Unreleased';
          gameartists.band[i].predefdiscography.GeneratedRelease[x]
            .triggered := True;
          UpdateReleaseCache(gamerecordlabels, gamereleases);

        end;
      end;

    end;

  end;

end;

procedure CheckRecordLabelPredefinedReleases(date: string);
var
  i: integer;
  x: integer;
  releasename: string;
  indextodelete: array of integer;
  artisttodeletefrom: array of integer;
  randomdaysbetween, entrycount: integer;
  triggerdate: TDateTime;
  curdate: TDateTime;
begin
  (* entrycount := 0;
    for i := 0 to gamerecordlabels.Count - 1 do
    begin
    if gamerecordlabels.recordlabel[i].PredefDiscoGraphy.Count > 0 then
    begin

    for x := 0 to gamerecordlabels.recordlabel[i].PredefDiscoGraphy.Count - 1 do
    begin

    triggerdate := strtodate(
    gamerecordlabels.recordlabel[i].PredefDiscoGraphy.GeneratedRelease[
    x].ReleaseTriggerDate);
    curdate := strtodate(date);
    if (curdate > triggerdate) then
    begin
    debug('Pruning old predefined release ' +
    gamerecordlabels.recordlabel[i].PredefDiscoGraphy.GeneratedRelease[x].Title +
    ' from ' + gamerecordlabels.recordlabel[i].Name);
    debug('Date was ' + datetostr(triggerdate));
    debug('And this date is ' + datetostr(curdate));
    setlength(indextodelete, entrycount + 1);
    setlength(artisttodeletefrom, entrycount + 1);
    indextodelete[entrycount] := x;
    artisttodeletefrom[entrycount] := i;
    Inc(entrycount);
    end;
    end;
    end;
    end;

    if entrycount > 0 then
    begin
    debug('Committing XML changes');

    for I := 0 to entrycount - 1 do
    begin
    debug('Delete ' + gamerecordlabels.recordlabel[artisttodeletefrom[i]].Name +
    ' release ' + gamerecordlabels.recordlabel[artisttodeletefrom[i]].PredefDiscoGraphy.GeneratedRelease[indextodelete[i]].Title);
    gamerecordlabels.recordlabel[artisttodeletefrom[i]].PredefDiscoGraphy.Delete(
    indextodelete[i]);
    end;

    end;
  *)
  randomdaysbetween := random(25);

  for i := 0 to gamerecordlabels.Count - 1 do
  begin
    if gamerecordlabels.recordlabel[i].predefdiscography.Count > 0 then
    begin

      for x := 0 to gamerecordlabels.recordlabel[i]
        .predefdiscography.Count - 1 do
      begin
        triggerdate := strtodate(gamerecordlabels.recordlabel[i]
          .predefdiscography.GeneratedRelease[x].ReleaseTriggerDate);
        curdate := strtodate(date);

        // debug('Days between dates: '+inttostr(daysbetween(curdate,triggerdate)));
        // debug('Current release name: '+releasename);
        // VITTU PERKELE DONT DO IT SEVERAL TIMES YOU HOMO!
        if ((daysbetween(curdate, triggerdate) <= randomdaysbetween) and
          (curdate <= triggerdate) and
          (gamerecordlabels.recordlabel[i].predefdiscography.GeneratedRelease[x]
          .triggered = False)) then
        begin
          Debug('Triggering release of ' + gamerecordlabels.recordlabel[i]
            .predefdiscography.GeneratedRelease[x].title + ' on ' +
            gamerecordlabels.recordlabel[i].predefdiscography.GeneratedRelease
            [x].recordlabel);
          Debug('Current date: ' + datetostr(curdate) + ' trigger date ' +
            datetostr(triggerdate));
          Debug('Days between: ' + IntToStr(daysbetween(curdate, triggerdate)));

          newrelease := LabelGeneratePredefinedRelease
            (gamerecordlabels.recordlabel[i].predefdiscography.GeneratedRelease
            [x], gamereleases, gameartists, gamesongs, gamerecordlabels);
          releasename := GetCatalogNo(newrelease, gamerecordlabels);
          newrelease.ReleaseStatus := 'Unreleased';
          UpdateReleaseCache(gamerecordlabels, gamereleases);
          gamerecordlabels.recordlabel[i].predefdiscography.GeneratedRelease[x]
            .triggered := True;
        end;
      end;

    end;

  end;

end;

procedure SimulateNewMusicShops(const date: string);
var
  mshopind: integer;
  T: integer;
  topic: string;
  text: string;
begin
  for T := 0 to musicshopdata.Count - 1 do
  begin
    mshopind := GetMusicStoreIndex(musicshopdata.store[T].Name);
    if (mshopind = -1) and
      (strtodate(date) >= strtodate(musicshopdata.store[T].Established)) then
    begin

      Debug('Music store ' + musicshopdata.store[T].Name +
        ' does not exist yet');
      if (musicshopdata.store[T].MSG_Established = '') then
      begin
        Debug('Using default music store message');
        topic := 'Music store ' + musicshopdata.store[T].Name + ' opened.';
        text := 'A new music store called ' + musicshopdata.store[T].Name +
          ' has been opened. ';
        if musicshopdata.store[T].AboutUs <> '' then
          text := text + '<br><p>' + musicshopdata.store[T].AboutUs + '</p>';
      end
      else
      begin
        Debug('MUSIC STORE HAS VITTU ESTABLISHED PERSE HOMO PASKA !!! ');
        Debug('MSG ID == ' + musicshopdata.store[T].MSG_Established);
        topic := GetStaticTextString(gameworldevents,
          musicshopdata.store[T].MSG_Established + '_TOPIC');
        text := GetStaticTextString(gameworldevents,
          musicshopdata.store[T].MSG_Established);
      end;
      AddGameWorldEvent(strtodate(date), topic, True,

        EVENT_TYPE_NEW_MUSICSHOP, -1, text);
      AddNewMusicShop(musicshopdata.store[T]);
    end;

  end;

end;

procedure SimulateNewLabelArtists(date: string);
var
  recindex, T, j: integer;
begin
  for T := 0 to gamerecordlabels.Count - 1 do
  begin
    // Find the corresponding record label in the global label pool
    // if found, then check for new artists
    recindex := GetRecordLabelIndexPredefined(gamerecordlabels.recordlabel[T]
      .Name, predefrecordlabels);
    if recindex <> -1 then
    begin
      CheckAndAddNewArtistsForLabel(predefrecordlabels.recordlabel[recindex],
        gamerecordlabels.recordlabel[T], date);
    end;

  end;

end;

// Opposite of simulatenewlabels

procedure SimulateLabelDeactivation(const date: string);
var
  subcount, z, T: integer;
  labelpreservelist: TStrings;
  fullsublabellist: TStrings;
  labeltemp: IXMLRecordLabelType;
  labelstr: string;
begin
  for T := 0 to gamerecordlabels.Count - 1 do
  begin
    if gamerecordlabels.recordlabel[T].LabelDefunctDate <> '' then
    begin
      if (strtodate(date) = strtodate(gamerecordlabels.recordlabel[T]
        .LabelDefunctDate)) then
      begin
        Debug('Label ' + gamerecordlabels.recordlabel[T].Name +
          ' ends operation.');
        subcount := GetSubLabelCount(gamerecordlabels,
          gamerecordlabels.recordlabel[T]);

        if subcount > 0 then
        begin
          fullsublabellist := TStringlist.Create;
          for z := 0 to gamerecordlabels.Count - 1 do
          begin
            if gamerecordlabels.recordlabel[z].ParentLabel = gamerecordlabels.
              recordlabel[T].Name then
            begin
              fullsublabellist.Add(gamerecordlabels.recordlabel[z].Name);
            end;
          end;

          Debug('Sublabels: ' + fullsublabellist.text);

        end;

        labelstr := gamerecordlabels.recordlabel[T].Name + ' goes defunct.';
        if gamerecordlabels.recordlabel[T].ParentLabel <> '' then
          labelstr := 'Sub label of ' + gamerecordlabels.recordlabel[T]
            .ParentLabel + ', ' + gamerecordlabels.recordlabel[T].Name +
            ' goes defunct.';
        Debug('Defunct settings:');
        Debug('Action:             ' + gamerecordlabels.recordlabel[T]
          .LabelDefunctAction);
        if (gamerecordlabels.recordlabel[T].LabelDefunctMoveTarget <> '') then
          Debug('MoveTarget:         ' + gamerecordlabels.recordlabel[T]
            .LabelDefunctMoveTarget);
        Debug('TerminateRemaining: ' + booltostr(gamerecordlabels.recordlabel[T]
          .LabelDefunctTerminateRemaining, True));
        if (gamerecordlabels.recordlabel[T].LabelDefunctSublabelSelection <> '')
        then
          Debug('Preserve sublabels: ' + gamerecordlabels.recordlabel[T]
            .LabelDefunctSublabelSelection);
        if (gamerecordlabels.recordlabel[T].LabelDefunctMoveTarget <> '') then
        begin
          labelpreservelist := TStringlist.Create;
          labelpreservelist.CommaText := gamerecordlabels.recordlabel[T]
            .LabelDefunctSublabelSelection;
          if gamerecordlabels.recordlabel[T].LabelDefunctTerminateRemaining = False
          then
          begin

            for z := 0 to fullsublabellist.Count - 1 do
            begin
              labeltemp := FindRecordLabel(fullsublabellist[z],
                gamerecordlabels);
              labeltemp.LabelActive := True;
              Debug('Moving sublabel ' + labeltemp.Name);
              labeltemp.ParentLabel := gamerecordlabels.recordlabel[T]
                .LabelDefunctMoveTarget;
            end;

          end;

          if labelpreservelist.Count > 0 then
          begin
            for z := 0 to labelpreservelist.Count - 1 do
            begin
              Debug('Moving sublabel ' + labelpreservelist[z]);
              labeltemp := FindRecordLabel(labelpreservelist[z],
                gamerecordlabels);
              labeltemp.LabelActive := True;
              labeltemp.ParentLabel := gamerecordlabels.recordlabel[T]
                .LabelDefunctMoveTarget;
              fullsublabellist.Delete
                (fullsublabellist.IndexOf(labelpreservelist[z]));
            end;

            Debug('Remaining labels: ' + IntToStr(fullsublabellist.Count));
            for z := 0 to fullsublabellist.Count - 1 do
            begin
              Debug('Deactivating ' + fullsublabellist[z]);
              labeltemp := FindRecordLabel(fullsublabellist[z],
                gamerecordlabels);
              labeltemp.LabelActive := False;
            end;

          end;

        end;

        if (gamerecordlabels.recordlabel[T].SignedArtists.Count > 0) then
        begin
          Debug('Removing contracts: ' + IntToStr(gamerecordlabels.recordlabel
            [T].SignedArtists.Count) + ' laid off');
          // check if player was here
          // -- blablabla --

          gamerecordlabels.recordlabel[T].SignedArtists.Clear;
        end;

        gamerecordlabels.recordlabel[T].LabelActive := False;
        AddGameWorldEvent(strtodate(date), labelstr, True,
          EVENT_TYPE_NEW_RECORDLABEL, -1,
          GetLabelDefunctText(gamerecordlabels.recordlabel[T]));
        labelpreservelist.Free;
        fullsublabellist.Free;
      end;
    end;
  end;

end;

procedure SimulateNewLabels(date: string);
var
  T: integer;
  simulatetask: ITask;
  newlabelstr: string;
begin
  Debug('Simulate New Labels background task!');

  for T := 0 to predefrecordlabels.Count - 1 do
  begin
    if (strtodate(date) = strtodate(predefrecordlabels.recordlabel[T]
      .FoundedDate)) and
      (GetRecordLabelIndex(predefrecordlabels.recordlabel[T].Name,
      gamerecordlabels) = -1) then
    begin
      Debug('Match! day=' + date + ' + founded=' +
        predefrecordlabels.recordlabel[T].FoundedDate);

      ImportNewLabel(predefrecordlabels.recordlabel[T], gamerecordlabels, date);
      newlabelstr := 'New record label established: ' +
        predefrecordlabels.recordlabel[T].Name;
      if predefrecordlabels.recordlabel[T].ParentLabel <> '' then
        newlabelstr := predefrecordlabels.recordlabel[T].ParentLabel +
          ' launches new sublabel: ' + predefrecordlabels.recordlabel[T].Name;

      AddGameWorldEvent(strtodate(date), newlabelstr, True,
        EVENT_TYPE_NEW_RECORDLABEL, -1,
        GetNewLabelText(gamerecordlabels.recordlabel
        [gamerecordlabels.Count - 1]));
      BuildRecordLabelIndexMap(gamerecordlabels);

    end;

  end;

end;

procedure SimulateNewArtists(date: string);
begin
  Debug('Simulate new artists - currently nothing happens.');
end;

procedure SimulateNewReleases(date: string);
var
  labellist: TStrings;
  z, ind, T: integer;
  stock: Boolean;
  title: string;
  simulate_task: ITask;
  rlabelname: string;
  reclabel: IXMLRecordLabelType;
  strbody, strtopic: string;
begin
  Debug('Simulation new releases running');
  for T := 0 to gamereleases.Count - 1 do
  begin
    if gamereleases.Release[T].ReleaseDate = '' then
    begin
      DisplayGameMessageAutoSize
        ('perkeele homo saatana vittu NULL RELEASE DATA JUMALAUTA! ' +
        gamereleases.Release[T].title + ' by ' + gamereleases.Release
        [T].artist);
    end;

    if ((gamereleases.Release[T].ReleaseStatus = 'Unreleased') and
      (strtodate(date) = strtodate(gamereleases.Release[T].ReleaseDate)) and
      (gamereleases.Release[T].CDrFlag = False)) then
    begin
      ind := GetRecordLabelIndex(gamereleases.Release[T].recordlabel,
        gamerecordlabels);
      if ind <> -1 then
      begin
        form24.logmessage('Released: ' + GetReleaseTitle(gamereleases.Release
          [T], gamerecordlabels, False));

        lastrelease := gamereleases.Release[T];
        reclabel := gamerecordlabels.recordlabel[ind];
        gamereleases.Release[T].ReleaseStatus := 'Released';

        Debug('Release number: ' + IntToStr(gamereleases.Release[T]
          .ReleaseNumber));
        Debug('Potentially next: ' +
          IntToStr(GetReleaseID(gamereleases.Release[T], gamereleases,
          gamerecordlabels)));
        updatereleasestatus(gamereleases.Release[T]);
        if gamereleases.Release[T].UseSubLabel = True then
          rlabelname := gamereleases.Release[T].SubLabelName
        else
          rlabelname := gamereleases.Release[T].recordlabel;

        title := GetReleaseArtist(gamereleases.Release[T]) + ' - ' +
          gamereleases.Release[T].title;

        if gamereleases.Release[T].VariousArtists = True then
          title := 'VA - ' + gamereleases.Release[T].title;

        strtopic := rlabelname + ' releases ' + title + ' (' +
          lowercase(gamereleases.Release[T].format) + ')';
        // 'New ' + gamereleases.Release[t].Format +
        // ' release from ' + rlabelname + ': ' + title;

        for z := 0 to gamemusicshops.Count - 1 do
        begin
          stock := CheckAndStockRelease(gamereleases.Release[T],
            gamemusicshops.store[z]);
        end;

        // Scene release
        // newscenerel := CreateSceneRelease(gamereleases.Release[t],
        // gamescenegroups, gamescenereleases, gamerecordlabels,
        // incday(strtodate(gamereleases.Release[t].ReleaseDate), random(5)), gamesongs);

        AddGameWorldEvent(incday(strtodate(gamereleases.Release[T].ReleaseDate),
          random(7)), '', False, EVENT_TYPE_SCENE_RELEASE, T, '');

        strbody := GetNewReleaseText(gamereleases.Release[T], reclabel);

        AddGameWorldEvent(strtodate(gamereleases.Release[T].ReleaseDate),
          strtopic, True, EVENT_TYPE_NEW_RELEASE, T, strbody);
      end;

    end;

  end;

end;

function TrackExistsInOtherCompilations(const trkname: string; self: integer;
  releasepool: IXMLReleaseDBType): Boolean;
var
  x, z, T: integer;
  rel: IXMLReleaseType;
  thexml: TStrings;
  reltracks: TStrings;
begin
  thexml := TStringlist.Create;
  reltracks := TStringlist.Create;
  for x := 0 to releasepool.Count - 1 do
  begin
    try
      if (releasepool.Release[x].VariousArtists = True) and (x <> self) then
      begin
        rel := releasepool.Release[x];
        for T := 0 to rel.Tracklist.Count - 1 do
        begin
          for z := 0 to rel.Tracklist.Disc[T].Count - 1 do
          begin
            reltracks.Add(rel.Tracklist.Disc[T].Track[z].text);
          end;

        end;
      end;

    except
      on e: Exception do
      begin
        ShowMessage
          ('Error while going through releases! faulting release index=' +
          IntToStr(x) + #13#10 + e.Message);
        thexml.text := gamereleases.Release[x].XML;
        thexml.savetofile('XMLERRORDUMP_' + gamereleases.Release[x].title
          + '.xml');
        thexml.Free;
        exit;
      end;
    end;

  end;
  Result := reltracks.IndexOf(trkname) <> -1;
  reltracks.Free;
end;

procedure CollectSinglesGlobal(labelind: integer; var storage: TIntArray;
  var storagesize: integer; releasepool: IXMLReleaseDBType;
  recordlabelpool: IXMLPredefRecordLabelsType);
var
  z: integer;
begin
  storagesize := 0;
  for z := 0 to releasepool.Count - 1 do
  begin
    // Collect stuff from all labels of the given genre
    if (releasepool.Release[z].genre = recordlabelpool.recordlabel[labelind]
      .ReleasesMainGenre + ' / ' + recordlabelpool.recordlabel[labelind]
      .ReleasesSubGenre) and ((releasepool.Release[z].formatsubtype = 'Single')
      or (releasepool.Release[z].formatsubtype = 'Maxi') or
      (releasepool.Release[z].formatsubtype = 'Album')) and
      ((releasepool.Release[z].ReleaseStatus = 'Released') or
      (releasepool.Release[z].ReleaseStatus = 'Unreleased')) then
    begin
      SetLength(storage, storagesize + 1);
      genre_release_list[storagesize] := z;
      inc(storagesize);
    end;
  end;

end;

procedure CollectSinglesByArtistRadioShow(artist: IXMLBandtype;
  genres: IXMLValidGenresType; var storage: TIntArray; var storagesize: integer;
  releasepool: IXMLReleaseDBType; recordlabelpool: IXMLPredefRecordLabelsType);
var
  z: integer;
begin
  storagesize := 0;
  for z := 0 to releasepool.Count - 1 do
  begin
    // Collect stuff from all labels of the given genre
    if (IsValidGenreForShow(releasepool.Release[z].genre, genres)) and
      ((releasepool.Release[z].artist = artist.Name) or
      (ArtistAppearsOnRelease(artist, releasepool.Release[z], gamesongs))) and
      ((releasepool.Release[z].formatsubtype = 'Single') or
      (releasepool.Release[z].formatsubtype = 'EP') or
      (releasepool.Release[z].formatsubtype = 'Maxi') or
      (releasepool.Release[z].formatsubtype = 'Album')) and
      ((releasepool.Release[z].ReleaseStatus = 'Released') or
      (releasepool.Release[z].ReleaseStatus = 'Unreleased')) then
    begin
      SetLength(storage, storagesize + 1);
      storage[storagesize] := z;
      // Debug('Added to self list: ' + GetReleaseTitle(releasepool.Release[z],
      // recordlabelpool, false));

      inc(storagesize);
    end;
  end;
  Debug('Self singles list size: ' + IntToStr(storagesize));
end;

procedure CollectSinglesByArtist(artist: IXMLBandtype; genre: string;
  var storage: TIntArray; var storagesize: integer;
  releasepool: IXMLReleaseDBType; recordlabelpool: IXMLPredefRecordLabelsType);
var
  z: integer;
begin
  storagesize := 0;
  for z := 0 to releasepool.Count - 1 do
  begin
    // Collect stuff from all labels of the given genre
    if (releasepool.Release[z].genre = genre) and
      ((releasepool.Release[z].artist = artist.Name) or
      (ArtistAppearsOnRelease(artist, releasepool.Release[z], gamesongs))) and
      ((releasepool.Release[z].formatsubtype = 'Single') or
      (releasepool.Release[z].formatsubtype = 'EP') or
      (releasepool.Release[z].formatsubtype = 'Maxi') or
      (releasepool.Release[z].formatsubtype = 'Album')) and
      ((releasepool.Release[z].ReleaseStatus = 'Released') or
      (releasepool.Release[z].ReleaseStatus = 'Unreleased')) then
    begin
      SetLength(storage, storagesize + 1);
      storage[storagesize] := z;
      // Debug('Added to self list: ' + GetReleaseTitle(releasepool.Release[z],
      // recordlabelpool, false));

      inc(storagesize);
    end;
  end;
  Debug('Self singles list size: ' + IntToStr(storagesize));
end;

function IsValidGenreForShow(genre: string;
  genrelist: IXMLValidGenresType): Boolean;
var
  j: integer;
begin
  Result := False;
  for j := 0 to genrelist.Count - 1 do
  begin
    if genre = genrelist.ValidGenre[j] then
    begin
      Result := True;
      exit;
    end;
  end;
end;

procedure CollectSinglesForRadioshow(genres: IXMLValidGenresType;
  var storage: TIntArray; var storagesize: integer;
  releasepool: IXMLReleaseDBType; recordlabelpool: IXMLPredefRecordLabelsType);
var
  z: integer;
begin
  storagesize := 0;
  for z := 0 to releasepool.Count - 1 do
  begin
    // Collect stuff from all labels of the given genre
    if (IsValidGenreForShow(releasepool.Release[z].genre, genres)) and
      ((releasepool.Release[z].formatsubtype = 'Single') or
      (releasepool.Release[z].formatsubtype = 'Maxi') or
      (releasepool.Release[z].formatsubtype = 'EP') or
      (releasepool.Release[z].formatsubtype = 'Album') or
      (releasepool.Release[z].formatsubtype = 'Compilation')) and
      ((releasepool.Release[z].ReleaseStatus = 'Released') or
      (releasepool.Release[z].ReleaseStatus = 'Unreleased')) then
    begin
      SetLength(storage, storagesize + 1);
      storage[storagesize] := z;
      // debug('Added '+getreleasetitle(releasepool.Release[z], gamerecordlabels, false)+' to list.');
      inc(storagesize);
    end;
  end;
end;

procedure CollectSinglesForMix(genre: string; var storage: TIntArray;
  var storagesize: integer; releasepool: IXMLReleaseDBType;
  recordlabelpool: IXMLPredefRecordLabelsType);
var
  z: integer;
begin
  storagesize := 0;

  for z := 0 to releasepool.Count - 1 do
  begin
    // Collect stuff from all labels of the given genre
    if (releasepool.Release[z].genre = genre) and
      ((releasepool.Release[z].formatsubtype = 'Single') or
      (releasepool.Release[z].formatsubtype = 'Maxi') or
      (releasepool.Release[z].formatsubtype = 'EP') or
      (releasepool.Release[z].formatsubtype = 'Album')) and
      ((releasepool.Release[z].ReleaseStatus = 'Released') or
      (releasepool.Release[z].ReleaseStatus = 'Unreleased')) and
      (GetPlayCountForRelease(releasepool.Release[z].releaseuid) < 15) then
    begin
      SetLength(storage, storagesize + 1);
      storage[storagesize] := z;
      inc(storagesize);
    end;
  end;

end;

procedure GlobalCollectSinglesLabelOnly(labelind: integer; reclabel: string;
  var storage: TIntArray; var storagesize: integer;
  releasepool: IXMLReleaseDBType; recordlabelpool: IXMLPredefRecordLabelsType);
var
  z: integer;
begin
  storagesize := 0;
  for z := 0 to releasepool.Count - 1 do
  begin
    // Collect stuff from all labels of the given genre
    if (releasepool.Release[z].recordlabel = reclabel) and
      (releasepool.Release[z].genre = recordlabelpool.recordlabel[labelind]
      .ReleasesMainGenre + ' / ' + recordlabelpool.recordlabel[labelind]
      .ReleasesSubGenre) and ((releasepool.Release[z].formatsubtype = 'Single')
      or (releasepool.Release[z].formatsubtype = 'Maxi') or
      (releasepool.Release[z].formatsubtype = 'Album')) and
      ((releasepool.Release[z].ReleaseStatus = 'Released') or
      (releasepool.Release[z].ReleaseStatus = 'Unreleased')) then
    begin

      SetLength(storage, storagesize + 1);
      genre_release_list[storagesize] := z;
      inc(storagesize);
    end;
  end;

end;

procedure CollectLabelSinglesUnreleasedOnly(labelind: integer; reclabel: string;
  var storage: TIntArray; var storagesize: integer);
var
  z: integer;
begin
  storagesize := 0;
  for z := 0 to gamereleases.Count - 1 do
  begin

    // Collect stuff only from label's own releases,
    // will probably take a while until compilations start cropping up
    if (gamereleases.Release[z].recordlabel = reclabel) and
      (gamereleases.Release[z].genre = gamerecordlabels.recordlabel[labelind]
      .ReleasesMainGenre + ' / ' + gamerecordlabels.recordlabel[labelind]
      .ReleasesSubGenre) and ((gamereleases.Release[z].formatsubtype = 'Single')
      or (gamereleases.Release[z].formatsubtype = 'Album') or
      (gamereleases.Release[z].formatsubtype = 'Maxi')) and
      ((gamereleases.Release[z].ReleaseStatus = 'Unreleased')) then
    begin
      SetLength(storage, storagesize + 1);
      genre_release_list[storagesize] := z;
      inc(storagesize);
    end;
  end;
end;

procedure CollectSinglesLabelOnly(labelind: integer; reclabel: string;
  var storage: TIntArray; var storagesize: integer);
var
  z: integer;
begin
  storagesize := 0;
  for z := 0 to gamereleases.Count - 1 do
  begin

    // Collect stuff only from label's own releases,
    // will probably take a while until compilations start cropping up
    if (gamereleases.Release[z].recordlabel = reclabel) and
      (gamereleases.Release[z].genre = gamerecordlabels.recordlabel[labelind]
      .ReleasesMainGenre + ' / ' + gamerecordlabels.recordlabel[labelind]
      .ReleasesSubGenre) and ((gamereleases.Release[z].formatsubtype = 'Single')
      or (gamereleases.Release[z].formatsubtype = 'Maxi')) and
      ((gamereleases.Release[z].ReleaseStatus = 'Released') or
      (gamereleases.Release[z].ReleaseStatus = 'Unreleased')) then
    begin
      SetLength(storage, storagesize + 1);
      genre_release_list[storagesize] := z;
      inc(storagesize);
    end;
  end;
end;

function BuildGenreArtistList(genre: string): TStrings;
var
  i: integer;
begin
  try
    Result := TStringlist.Create;
    for i := 0 to gameartists.Count - 1 do
    begin
      if (gameartists.band[i].IsPlayerBand = False) and
        (gameartists.band[i].BandMainGenre + ' / ' + gameartists.band[i]
        .BandSubGenre = genre) and (gameartists.band[i].VocalistOnlyFlag = False)
      then
      begin
        Result.Add(gameartists.band[i].Name);
      end;
    end;
  except
    on e: Exception do
    begin
      Debug('ERROR WITH GAMEARTISTS');
      Debug(e.Message);
      Debug('');
      Debug('XML DUMP:');
      Debug(gameartists.band[i].XML);
    end;
  end;

end;

function GetMediaTypeRestriction(thelabel: IXMLRecordLabelType): string;

begin
  Result := '';

  if (thelabel.ReleaseSettings.Cd = True) and
    (thelabel.ReleaseSettings.Vinyl = False) and
    (thelabel.ReleaseSettings.Digital = False) then
  begin
    Result := 'CD';
  end
  else if (thelabel.ReleaseSettings.Cd = False) and
    (thelabel.ReleaseSettings.Vinyl = True) and
    (thelabel.ReleaseSettings.Digital = False) then
  begin
    Result := 'Vinyl';

  end
  else if (thelabel.ReleaseSettings.Cd = False) and
    (thelabel.ReleaseSettings.Vinyl = False) and
    (thelabel.ReleaseSettings.Digital = True) then
  begin
    Result := 'Digital';
  end;

end;

function TrackExistsInRelease(rel: IXMLReleaseType; const trkname: string;
  self: integer): Boolean;
var
  z, T: integer;
  reltracks: TStrings;
begin
  reltracks := TStringlist.Create;
  for T := 0 to rel.Tracklist.Count - 1 do
  begin
    for z := 0 to rel.Tracklist.Disc[T].Count - 1 do
    begin
      reltracks.Add(rel.Tracklist.Disc[T].Track[z].text);
    end;
  end;
  Result := reltracks.IndexOf(trkname) <> -1;
  reltracks.Free;
end;

function ProperRlsExistsInSceneCache(Name: string): Boolean;
var
  u: integer;
begin
  Result := False;
  for u := 0 to scenecachesize - 1 do
  begin
    if (scenecachedata[u].proper_rls_source = Name) then
    begin
      Result := True;
      exit;
    end;
  end;
end;

function RlsExistsInSceneCache(uid: string): Boolean;
var
  u: integer;
begin
  Result := False;
  for u := 0 to scenecachesize - 1 do
  begin
    if scenecachedata[u].srcUID = uid then
    begin
      Result := True;
      exit;
    end;
  end;
end;

procedure PerformSceneSimulation(dateref: TDateTime);
var
  reason_code, i: integer;
  no_scenerelease_list: TStrings;
  nonproperlist: TStrings;
  numloops, rel_index: integer;
  scenerel: IXMLSceneReleaseType;
  rel_data: IXMLReleaseType;
  scene_to_proper: string;
  uid_to_release: string;
  simulation_task: ITask;
  type_choice, action_perform_throw: integer;
begin

  no_scenerelease_list := TStringlist.Create;
  nonproperlist := TStringlist.Create;
  scenecachesize := 0;
  for i := 0 to gamescenereleases.Count - 1 do
  begin
    SetLength(scenecachedata, scenecachesize + 1);
    scenecachedata[i].Name := gamescenereleases.SceneRelease[i].Name;
    scenecachedata[i].srcUID := gamescenereleases.SceneRelease[i].ReleaseSrc;
    if gamescenereleases.SceneRelease[i].IsProperRelease = True then
    begin
      scenecachedata[i].is_proper_of_rls := True;
      scenecachedata[i].proper_rls_source := gamescenereleases.SceneRelease[i]
        .ProperReleaseSource;
    end;
    inc(scenecachesize);
  end;

  for i := 0 to gamereleases.Count - 1 do
  begin
    if (RlsExistsInSceneCache(gamereleases.Release[i].releaseuid) = False) and
      ((gamereleases.Release[i].ReleaseStatus = 'Released') or
      (gamereleases.Release[i].ReleaseStatus = 'Unreleased')) then
      no_scenerelease_list.Add(gamereleases.Release[i].releaseuid);
    // if gamereleases.Release[i].releasestatus = 'Released' then
    // no_scenerelease_list.Add(gamereleases.Release[i].ReleaseUID);
  end;
  Debug('Non scenes found ' + IntToStr(no_scenerelease_list.Count));
  // debug(IntToStr(no_Scenerelease_list.Count) + ' releases found with no scenerelease');
  for i := 0 to gamescenereleases.Count - 1 do
  begin
    if (IsReleaseProper(gamescenereleases.SceneRelease[i], gamereleases,
      gamerecordlabels, reason_code) = False) and
      (ProperRlsExistsInSceneCache(gamescenereleases.SceneRelease[i].Name)
      = False) then
      nonproperlist.Add(gamescenereleases.SceneRelease[i].Name);

  end;
  Debug(IntToStr(nonproperlist.Count) +
    ' releases with faults and not propered found.');
  if (nonproperlist.Count > 0) or (no_scenerelease_list.Count > 0) then
  begin
    type_choice := random(2);
    action_perform_throw := random(60);
    if action_perform_throw > 50 then
    begin
      Debug('Action not performed this time.');
    end
    else
    begin

      case type_choice of
        0:
          begin
            if no_scenerelease_list.Count > 0 then
            begin

              Debug('Choosing to release a non-scened release');
              Debug('looping through until found a non-scener');
              uid_to_release := no_scenerelease_list
                [random(no_scenerelease_list.Count)];
              rel_data := FindReleaseByUID(gamerecordlabels, gamereleases,
                uid_to_release);
              scenerel := GetSceneReleaseWithReleaseUID(uid_to_release,
                gamescenereleases);
              numloops := 0;

              if scenerel = nil then
              begin
                rel_index := findreleaseindexbyuid(gamerecordlabels,
                  gamereleases, uid_to_release);
                if rel_data <> nil then
                begin
                  Debug('Chosen to release << ' + GetReleaseTitle(rel_data,
                    gamerecordlabels, False) + ' >> as scene.');
                  newscenerel := CreateSceneRelease(rel_data, gamescenegroups,
                    gamescenereleases, gamerecordlabels, dateref, gamesongs, '',
                    False, '', gamereleases);
                end;
              end
              else
              begin
                Debug('Scene release of <' + GetReleaseTitle(rel_data,
                  gamerecordlabels, False) + '> already existed: ' +
                  scenerel.Name);
              end;
            end;

          end;
        1:
          begin
            if nonproperlist.Count > 0 then
            begin

              Debug('Choosing to proper an invalid release');
              scene_to_proper := nonproperlist[random(nonproperlist.Count)];
              scenerel := GetSceneReleaseByName(scene_to_proper,
                gamescenereleases);

              if IsReleaseProper(scenerel, gamereleases, gamerecordlabels,
                reason_code) = False then
              begin
                rel_data := FindReleaseByUID(gamerecordlabels, gamereleases,
                  scenerel.ReleaseSrc);
                if rel_data <> nil then
                begin
                  Debug('Chosen to release proper of << ' +
                    scene_to_proper + ' >>');
                  Debug('Reason for proper: ' + GetReasonCodeAsString
                    (reason_code) + '($' + inttohex(reason_code, 8) + ')');
                  newscenerel := CreateSceneRelease(rel_data, gamescenegroups,
                    gamescenereleases, gamerecordlabels, dateref, gamesongs, '',
                    True, scene_to_proper, gamereleases);
                end;
              end
              else
              begin
                Debug('release is already proper.');
              end;
            end;

          end;
      end;
    end;
  end;
  no_scenerelease_list.Free;
  nonproperlist.Free;

end;


function ChooseRandomArtistFromGenre(genre: string): string;
var artists: array of string;
artistcnt: integer;
i: integer;
begin
artistcnt:=0;
 for i := 0 to gamereleases.Count-1 do
   begin
     if gameartists.band[i].BandSubGenre = genre then
     begin
     SetLength(artists, artistcnt+1);

       artists[artistcnt] := gameartists.Band[i].Name;
       inc(artistcnt);
     end;
   end;
result := artists[random(artistcnt)];
end;
procedure UpdateRandomReleaseData (artist: string);
var
  i: integer;
begin
  randomreleasecnt := 0;
  for i := 0 to gamereleases.Count - 1 do
  begin
    if gamereleases.Release[i].artist = artist then
    begin
      SetLength(randomreleases, randomreleasecnt + 1);
      randomreleases[randomreleasecnt].title :=
        GetReleaseTitle(gamereleases.Release[i], gamerecordlabels, True);
      Debug('Added ' + randomreleases[randomreleasecnt].title +
        ' to artist "'+artist+'" release list.');
      randomreleases[randomreleasecnt].reluid := gamereleases.Release[i].releaseuid;
      inc(randomreleasecnt);

    end;
  end;
end;

procedure UpdateUserReleaseData;
var
  i: integer;
begin
  userreleasecnt := 0;
  for i := 0 to gamereleases.Count - 1 do
  begin
    if gamereleases.Release[i].artist = Playerband.Name then
    begin
      SetLength(userreleases, userreleasecnt + 1);
      userreleases[userreleasecnt].title :=
        GetReleaseTitle(gamereleases.Release[i], gamerecordlabels, True);
      Debug('Added ' + userreleases[userreleasecnt].title +
        ' to user release list.');
      userreleases[userreleasecnt].reluid := gamereleases.Release[i].releaseuid;
      inc(userreleasecnt);

    end;
  end;
end;


function LoadReleaseReviewsFromFile(const Filename: string): TArray<releasereview>;
var
  FileStream: TFileStream;
  Count, i: Integer;
  Review: releasereview;
  Reviews: TArray<releasereview>;
begin
  FileStream := TFileStream.Create(Filename, fmOpenRead);
  try
    FileStream.Read(Count, SizeOf(Count)); // Read number of records
    SetLength(Reviews, Count);
    for i := 0 to Count - 1 do
    begin
      SetLength(Review.releaseuid, FileStream.Size);
      FileStream.Read(Review.releaseuid[1], Length(Review.releaseuid));
      SetLength(Review.releasetitle, FileStream.Size);
      FileStream.Read(Review.releasetitle[1], Length(Review.releasetitle));
      SetLength(Review.reviewtext, FileStream.Size);
      FileStream.Read(Review.reviewtext[1], Length(Review.reviewtext));
      SetLength(Review.reviewer, FileStream.Size);
      FileStream.Read(Review.reviewer[1], Length(Review.reviewer));
      Reviews[i] := Review;
    end;
    Result := Reviews;
  finally
    FileStream.Free;
  end;
end;

procedure SaveReleaseReviewsToFile(const Filename: string; const Reviews: array of releasereview);
var
  FileStream: TFileStream;
  Count, i: Integer;
  Review: releasereview;
begin
  FileStream := TFileStream.Create(Filename, fmCreate);
  try
    Count := Length(Reviews);
    FileStream.Write(Count, SizeOf(Count)); // Save number of records
    for i := 0 to Count - 1 do
    begin
      Review := Reviews[i];
      FileStream.Write(Review.releaseuid[1], Length(Review.releaseuid));
      FileStream.Write(Review.releasetitle[1], Length(Review.releasetitle));
      FileStream.Write(Review.reviewtext[1], Length(Review.reviewtext));
      FileStream.Write(Review.reviewer[1], Length(Review.reviewer));
    end;
  finally
    FileStream.Free;
  end;
end;



procedure AddReleaseReview(reluid: string; reltitle: string; reviewer: string;
  reviewtext: string);
begin
  SetLength(releasereviews, releasereviewcnt + 1);
  releasereviews[releasereviewcnt].releaseuid := reluid;
  releasereviews[releasereviewcnt].releasetitle := reltitle;
  releasereviews[releasereviewcnt].reviewer := reviewer;
  releasereviews[releasereviewcnt].reviewtext := reviewtext;
  inc(releasereviewcnt);
end;

function listbandmembers_ai (band: IXMLBandType): string;
var i: integer;
begin
  result:='';
 for i := 0 to band.Members.Count-1 do
   begin
     result:=result+band.Members.Artist[i].FirstName+' '+band.Members.Artist[i].LastName+' (gender: '+band.Members.Artist[i].Gender+', city: '+band.Members.Artist[i].City+', '+band.Members.Artist[i].Country+')';
     if i<band.members.Count-1 then
     result:=result+', ';
   end;
end;
procedure MakeRandomNews(dateoverride: TDateTime = 0);
var
  choice: integer;
  simulationdate: TDateTime;
  thedate: TDateTime;
  headline: string;
  randomnewstext: string;
  chosenartist: string;
  theartistperforming: IXMLBandType;
  artistperformingindex: integer;
  genreartists: TStrings;
  labelind: integer;
  chosenrelease: IXMLReleaseType;
  digirel: IXMLReleaseType;
  reviewtone: string;
  reviewer: string;
  chosenrelind: integer;
  compname: IXMLCompilationType;
  playertracksappear: Boolean;
  genrerelcount: integer;
  trackind: integer;
  promoscenedate: TDateTime;
  chosensong: IXMLSongType;
  promochoice: integer;
  failures: integer;
  inactivelabelslist: array of integer;
  inactivelabellistsize: integer;
  inactlabelind: integer;
  newdisc: IXMLDiscType;
  newtrack: IXMLTrackType;
  newrel: IXMLReleaseType;
  Y, x, z, chance: integer;
  amountofpasses, i: integer;
  cnt, trackcnt: integer;
  artistname, forcemedia: string;
  discind, disccnt: integer;
  T, newstype: integer;
  starttime, freq: int64;
  userrelindex: integer;
  numreleases: integer;
  reviewtext: string;
  reviewergender: string;
  mix_event: string;
  tracklist: TStrings;
  randomizegender: integer;
  generatedmix: IXMLLiveSetType;
  userrelease: IXMLReleaseType;
begin
  if dateoverride <> 0 then
    simulationdate := dateoverride
  else
    simulationdate := game_date;

  chance := random(1000);
  choice := random(1000);
  if choice < chance then
  begin
    newstype := random(900);
    Debug('Generating news on this pass -- choice=' + IntToStr(choice) +
      ' vs chance=' + IntToStr(chance) + ', newstype = ' + IntToStr(newstype));
    case newstype of
      0 .. 3:
        // 0 - 15: choose completely random label
        begin

          cnt := 0;
          for T := 0 to gamereleases.Count - 1 do
          begin
            if gamereleases.Release[T].ReleaseStatus = 'Unreleased' then
            begin
              inc(cnt);
            end;
          end;
          if cnt < 25 then
          begin
            labelind := random(gamerecordlabels.Count);

            // choose a label that hasn't released anything for a while

            Debug('index = ' + IntToStr(labelind) + ' Chosen label: ' +
              gamerecordlabels.recordlabel[labelind].Name);

            if (gamerecordlabels.recordlabel[labelind].Releasecodes.Vinyl = '')
              and (gamerecordlabels.recordlabel[labelind].Releasecodes.Cd = '')
              and (gamerecordlabels.recordlabel[labelind]
              .Releasecodes.Digital = '') then
            begin
              Debug('Label choice: ' + gamerecordlabels.recordlabel
                [labelind].Name);
              Debug('FUCK! Cannot use recordlabel with null release codes, aborting...');
              exit;
            end;

            if gamerecordlabels.recordlabel[labelind].SignedArtists.Count >= 5
            then
            begin
              thedate := incday(simulationdate, 7 + random(14));

              forcemedia := GetMediaTypeRestriction
                (gamerecordlabels.recordlabel[labelind]);
              newrel := DefaultReleaseGenerator_GenerateSingle(gameartists,
                gamerecordlabels.recordlabel[labelind].Name, forcemedia, '',
                gamesongs, gamereleases, gamerecordlabels, True,
                datetostr(thedate));

              newrel.ReleaseDate := SetReleaseDate(thedate, newrel);

              if thedate = simulationdate then
                newrel.ReleaseStatus := 'Released'
              else
                newrel.ReleaseStatus := 'Unreleased';
              (*
                AddGameWorldEvent(simulationdate, 'Upcoming single release: ' +
                newrel.Artist + ' - ' + newrel.Title, True, EVENT_TYPE_RANDOM_NEWS, -1,
                gamerecordlabels.RecordLabel[labelind].Name +
                ' will release a new single from ' + newrel.artist +
                ' in ' + datetostr(thedate) + ' which is in about ' +
                IntToStr(daysbetween(thedate, simulationdate)) + ' days.');
              *)
            end
            else
            begin
              Debug('Generating random guest release (not enough signed artists on label)');
              genreartists := BuildGenreArtistList
                (gamerecordlabels.recordlabel[labelind].ReleasesMainGenre +
                ' / ' + gamerecordlabels.recordlabel[labelind]
                .ReleasesSubGenre);
              Debug(IntToStr(genreartists.Count) + ' artists in genre ' +
                gamerecordlabels.recordlabel[labelind].ReleasesMainGenre + ' / '
                + gamerecordlabels.recordlabel[labelind].ReleasesSubGenre);
              if genreartists.Count > 0 then
              begin

                thedate := incday(simulationdate, 7 + random(15));
                artistname := genreartists[random(genreartists.Count)];
                Debug('Artist = ' + artistname);
                forcemedia := GetMediaTypeRestriction
                  (gamerecordlabels.recordlabel[labelind]);

                newrel := DefaultReleaseGenerator_GenerateSingle(gameartists,
                  gamerecordlabels.recordlabel[labelind].Name, forcemedia,
                  artistname, gamesongs, gamereleases, gamerecordlabels, True,
                  datetostr(thedate));
                newrel.ReleaseDate := SetReleaseDate(thedate, newrel);

                GeneratePreStreetSceneEvent(gamereleases.Count - 1,
                  simulationdate, thedate);

                if thedate = simulationdate then
                  newrel.ReleaseStatus := 'Released'
                else
                  newrel.ReleaseStatus := 'Unreleased';

              end
              else
                Debug('Vittu there is no artists');

            end;
          end
          else
          begin
            Debug('Too much stuff coming up [' + IntToStr(cnt) +
              '] waiting for them to be released.');
          end;
        end;
      16 .. 29:
        // 16 - 29: choose random label from any genre (must be active)
        begin

          // check queue
          cnt := 0;
          for T := 0 to gamereleases.Count - 1 do
          begin
            if gamereleases.Release[T].ReleaseStatus = 'Unreleased' then
            begin
              inc(cnt);
            end;
          end;
          if cnt < 25 then
          begin
            Debug('Building list of player genre labels...');
            inactivelabellistsize := 0;
            for z := 0 to gamerecordlabels.Count - 1 do
            begin
              numreleases := 0;
              // less than 5 releases -> more likely to get chosen
              if (gamerecordlabels.recordlabel[z].LabelActive = True) then
              begin
                // debug(gamerecordlabels.RecordLabel[z].name+' got chosen for releases');
                SetLength(inactivelabelslist, inactivelabellistsize + 1);
                inactivelabelslist[inactivelabellistsize] := z;
                inc(inactivelabellistsize);
              end;

            end;
            inactlabelind := random(inactivelabellistsize);
            labelind := inactivelabelslist[inactlabelind];
            // choose a label that hasn't released anything for a while
            Debug('num active labels : ' + IntToStr(inactivelabellistsize));
            Debug('index = ' + IntToStr(labelind) + ' Chosen label: ' +
              gamerecordlabels.recordlabel[labelind].Name);

            if gamerecordlabels.recordlabel[labelind].SignedArtists.Count >= 5
            then
            begin
              Debug('Release generating!');
              thedate := incday(simulationdate, 7 + random(15));

              forcemedia := GetMediaTypeRestriction
                (gamerecordlabels.recordlabel[labelind]);

              newrel := DefaultReleaseGenerator_GenerateSingle(gameartists,
                gamerecordlabels.recordlabel[labelind].Name, forcemedia, '',
                gamesongs, gamereleases, gamerecordlabels, True,
                datetostr(thedate));
              newrel.ReleaseDate := SetReleaseDate(thedate, newrel);

              GeneratePreStreetSceneEvent(gamereleases.Count - 1,
                simulationdate, thedate);

              if thedate = simulationdate then
                newrel.ReleaseStatus := 'Released'
              else
                newrel.ReleaseStatus := 'Unreleased';

              AddSingleReleaseAsTransaction(newrel);

              Debug('Release generate out!');
              (*
                AddGameWorldEvent(simulationdate, 'Upcoming single release: ' +
                newrel.Artist + ' - ' + newrel.Title, True, EVENT_TYPE_RANDOM_NEWS, -1,
                gamerecordlabels.RecordLabel[labelind].Name +
                ' will release a new single from ' + newrel.artist +
                ' in ' + datetostr(thedate) + ' which is in about ' +
                IntToStr(daysbetween(thedate, simulationdate)) + ' days.');
              *)
            end
            else
            begin
              Debug('Label does not seem to have enough signed artists.');
              Debug('Generating random guest release');
              genreartists := BuildGenreArtistList
                (gamerecordlabels.recordlabel[labelind].ReleasesMainGenre +
                ' / ' + gamerecordlabels.recordlabel[labelind]
                .ReleasesSubGenre);
              if genreartists.Count > 0 then
              begin

                thedate := incday(simulationdate, 1 + random(15));
                artistname := genreartists[random(genreartists.Count)];
                Debug('Artist = ' + artistname);
                forcemedia := GetMediaTypeRestriction
                  (gamerecordlabels.recordlabel[labelind]);

                newrel := DefaultReleaseGenerator_GenerateSingle(gameartists,
                  gamerecordlabels.recordlabel[labelind].Name, forcemedia,
                  artistname, gamesongs, gamereleases, gamerecordlabels, True,
                  datetostr(thedate));

                newrel.ReleaseDate := SetReleaseDate(thedate, newrel);

                GeneratePreStreetSceneEvent(gamereleases.Count - 1,
                  simulationdate, thedate);

                if thedate = simulationdate then
                  newrel.ReleaseStatus := 'Released'
                else
                  newrel.ReleaseStatus := 'Unreleased';

              end
              else
                Debug('Vittu there is no artists');

            end;
          end
          else
          begin
            Debug('Too much stuff coming up [' + IntToStr(cnt) +
              '] waiting for them to be released.');
          end;
        end;
      // Generate random news via AI
     210 .. 240:
      begin
       debug('Generating random news, headline first:');
       chosenartist :=  ChooseRandomArtistFromGenre(playerband.BandSubGenre);
       artistperformingindex := GetArtistIndex(chosenartist, gameartists);
       if artistperformingindex<>-1 then
       begin
      tracklist :=TStringlist.Create;
      theartistperforming := gameartists.Band[artistperformingindex];
       mix_event := GetRandomTextString(gametext,'RANDOM_EVENT_'+playerband.bandsubgenre);
       generatedmix := GenerateMix(theartistperforming, game_date, 'Live @ '+mix_event+' '+datetostr(game_date),'',mix_event);
       for i  := 0 to generatedmix.TrackList.Count-1 do
         begin
           tracklist.Add(GetTrackListString(i, generatedmix.TrackList.Track[i]));
         end;
       debug('Chosen artist: '+chosenartist);
       headline := OllamaResponse.GenerateText(ollamamodel, 'Generate a headline about artist '+chosenartist+' dj set at a recent '+lowercase(playerband.BandSubGenre)+' party called '+mix_event+'. ');
       debug('Headline: '+headline);
       headline := StringReplace(headline, '"','',[rfReplaceAll]);
       debug('Generating text..');

       randomnewstext := ollamaresponse.GenerateText(ollamamodel, 'Generate a news article about artist '+chosenartist+' dj set at a recent '+lowercase(playerband.BandSubGenre)+' party called '+mix_event+'. The date is '+datetostr(game_date)+'. '+chosenartist+' consists of '+listbandmembers_ai(theartistperforming)+#13#10+'Tracklist:'+#13#10#13#10+tracklist.text);
       debug('Adding gameworld event');

       AddGameWorldEvent(game_date, headline, true, EVENT_TYPE_RANDOM_NEWS, -1, randomnewstext);
       tracklist.Free;
       end;

      end;
      // Generate review of random release
      180 .. 200:
      begin
       debug('Generating random release review');
         chosenartist := ChooseRandomArtistFromGenre(PlayerBand.BandSubGenre);
         debug('Chosen artist: '+chosenartist);
          UpdateRandomReleaseData(chosenartist);
          if randomreleasecnt>0 then
          begin
          userrelindex := random(randomreleasecnt);
          Debug('Chosen release for review: ' + randomreleases[userrelindex].title);
          userrelease := FindReleaseByUID(gamerecordlabels, gamereleases,
            randomreleases[userrelindex].reluid);

          StartOperationTimeMeasurement(starttime, freq);
          // change this to randomly selected tone later, let's just test this funny one first
          reviewtone := userreviewtones[random(reviewtonescount)];
          randomizegender:=random(2);
          if randomizegender = 0 then
           reviewergender := 'male' else
          if randomizegender = 1 then
           reviewergender := 'female';

          reviewer := GenerateRandomName;

          reviewtext := GenerateReview(reviewtone, userrelease, reviewer);

          AddReleaseReview(userrelease.releaseuid, GetReleaseTitle(userrelease,
            gamerecordlabels, True), reviewer, reviewtext);
          EndOperationTimeMeasurement(starttime, freq,
            'Time to generate text:');
           end else
           begin
             debug('No releases for '+chosenartist);
           end;
      end;
      // Generate review of user release
      100 .. 110:
        begin
          UpdateUserReleaseData;
          userrelindex := random(userreleasecnt);
          Debug('Chosen release for review: ' + userreleases
            [userrelindex].title);
          userrelease := FindReleaseByUID(gamerecordlabels, gamereleases,
            userreleases[userrelindex].reluid);

          StartOperationTimeMeasurement(starttime, freq);


          reviewtone := userreviewtones[random(reviewtonescount)];
          randomizegender:=random(2);
          if randomizegender = 0 then
           reviewergender := 'male' else
          if randomizegender = 1 then
           reviewergender := 'female';

          reviewer := GenerateRandomName;

          reviewtext := GenerateReview(reviewtone, userrelease, reviewer);

          AddReleaseReview(userrelease.releaseuid, GetReleaseTitle(userrelease,
            gamerecordlabels, True), reviewer, reviewtext);
          EndOperationTimeMeasurement(starttime, freq,
            'Time to generate text:');
        end;

      // Global compilations
      36 .. 42, 400 .. 415:
        begin

          // labelind := random(gamerecordlabels.Count);
          Debug('Compilation VITTU JOU!');
          inactivelabellistsize := 0;
          for z := 0 to gamerecordlabels.Count - 1 do
          begin
            numreleases := 0;

            if (gamerecordlabels.recordlabel[z].LabelActive = True) then
            begin
              // debug(gamerecordlabels.RecordLabel[z].name+' got chosen for releases');
              SetLength(inactivelabelslist, inactivelabellistsize + 1);
              inactivelabelslist[inactivelabellistsize] := z;
              inc(inactivelabellistsize);
            end;

          end;
          inactlabelind := random(inactivelabellistsize);
          labelind := inactivelabelslist[inactlabelind];
          Debug('Labelname: ' + gamerecordlabels.recordlabel[labelind].Name);
          if (gamerecordlabels.recordlabel[labelind].Releasecodes.Vinyl = '')
            and (gamerecordlabels.recordlabel[labelind].Releasecodes.Cd = '')
            and (gamerecordlabels.recordlabel[labelind]
            .Releasecodes.Digital = '') then
          begin
            Debug('Label choice: ' + gamerecordlabels.recordlabel
              [labelind].Name);
            Debug('FUCK! Cannot use recordlabel with null release codes, aborting...');
            exit;
          end;
          thedate := incday(game_date, 3 + random(8));
          newrel := DefaultReleaseGenerator_GenerateCompilation(gameartists,
            gamerecordlabels.recordlabel[labelind].Name, '', gamesongs,
            gamereleases, gamerecordlabels, True, datetostr(thedate));

        end;
      // local label singles only
      151:
        begin
          cnt := 0;
          for T := 0 to gamereleases.Count - 1 do
          begin
            if gamereleases.Release[T].ReleaseStatus = 'Unreleased' then
            begin
              inc(cnt);
            end;
          end;
          if cnt < 10 then
          begin
            labelind := random(gamerecordlabels.Count);
            Debug('Chosen label: ' + gamerecordlabels.recordlabel
              [labelind].Name);
            if (gamerecordlabels.recordlabel[labelind].Releasecodes.Vinyl = '')
              and (gamerecordlabels.recordlabel[labelind].Releasecodes.Cd = '')
              and (gamerecordlabels.recordlabel[labelind]
              .Releasecodes.Digital = '') then
            begin
              Debug('FUCK! Cannot use recordlabel with null release codes, aborting...');
              exit;
            end;

            if (gamerecordlabels.recordlabel[labelind].SignedArtists.Count > 1)
            then
            begin
              thedate := incday(simulationdate, random(25));
              forcemedia := GetMediaTypeRestriction
                (gamerecordlabels.recordlabel[labelind]);
              newrel := DefaultReleaseGenerator_GenerateAlbum(gameartists,
                gamerecordlabels.recordlabel[labelind].Name, forcemedia, '',
                gamesongs, gamereleases, gamerecordlabels, True,
                datetostr(thedate));
              if newrel = nil then
                exit;
              if thedate = simulationdate then
                newrel.ReleaseStatus := 'Released'
              else
              begin
                newrel.ReleaseStatus := 'Unreleased';

                GeneratePreStreetSceneEvent(gamereleases.Count - 1,
                  simulationdate, thedate);

                (*
                  AddGameWorldEvent(simulationdate, 'Upcoming album release: ' +
                  newrel.Artist + ' - ' + newrel.Title, True, EVENT_TYPE_RANDOM_NEWS, -1,
                  gamerecordlabels.RecordLabel[labelind].Name +
                  ' will release a new album from ' + newrel.artist +
                  ' in ' + datetostr(thedate) + ' which is in about ' +
                  IntToStr(daysbetween(thedate, simulationdate)) + ' days.');
                *)
              end;
              UpdateReleaseCache(gamerecordlabels, gamereleases);
            end;
          end
          else
            Debug('cancel album release --- too much in queue ' +
              IntToStr(cnt));
        end;

    end;

  end
  else
  begin

    // debug('Not generating news on this pass');
  end;

end;

procedure SimulateNewHardware(date: string);
begin
end;

end.
