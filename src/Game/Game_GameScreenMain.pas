unit Game_GameScreenMain;

interface

uses
 spdialogs,  System.Threading, System.DateUtils, GameStructures, artistpool_predefined, Winapi.Windows,
  Winapi.Messages, System.SysUtils,
  strutils_, soundlib, Engine_GameLoadSave,
  PredefinedLivesets, HardwareEquipment, GameEngineConfig, songnames,
  GR32, GR32_Layers, GR32_RangeBars, GR32_LowLevel,
  GR32_System, GR32_Containers, GR32_RepaintOpt, GR32_Resamplers,
  Vcl.Imaging.jpeg, Engine_SQLiteFunctions, MusicSceneDB, Musicstores,
  Editor_GFXHelperFunctions,GPTApiLibrary, PredefinedReleases, gameplayeremail,
  Engine_HardwareCPUFunctions,
  Engine_GameWorldSimulator, Engine.Simulation.Events,
  predefined_songs,
  FileIOFunctions,
  Game_Videobenchmark, Engine_Scenerator, Game_DiaryActionEngine,
  FolderViewer, Engine_FileSystemFunctions, PlayerDiary, RecordLabels, System.Variants,
  System.Classes,     FormFactory,
  Vcl.Graphics, Vcl.Controls, Vcl.Forms,
  Game_MSGDialog, Vcl.Dialogs, SkinCtrls,
  Vcl.StdCtrls, Vcl.Menus, SkinBoxCtrls,
  Vcl.ComCtrls, SkinTabs,  Vcl.ExtCtrls, SkinMenus,
  Vcl.OleCtrls, SHDocVw, Engine_Websitesystem, GR32_Image, Vcl.ExtDlgs, spMessages,
  DynamicSkinForm, spSkinShellCtrls;

const
  DaysOfWeekEng: array [0 .. 6] of string = ('Monday', 'Tuesday', 'Wednesday',
    'Thursday', 'Friday', 'Saturday', 'Sunday');
  MonthsEng: array [0 .. 11] of string = ('January', 'February', 'March',
    'April', 'May', 'June', 'July', 'August', 'September', 'October',
    'November', 'December');
  MonthsEngShort: array [0 .. 11] of string = ('Jan', 'Feb', 'Mar', 'Apr',
    'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec');

type
  TForm33 = class(TForm)
    spSkinMainMenu1: TspSkinMainMenu;
    spSkinMainMenuBar1: TspSkinMainMenuBar;
    File1: TMenuItem;
    SaveGame1: TMenuItem;
    N1: TMenuItem;
    ExittomainMenu1: TMenuItem;
    spSkinGroupBox1: TspSkinGroupBox;
    spSkinStdLabel1: TspSkinStdLabel;
    bandnamelabel: TspSkinLabel;
    spSkinStdLabel2: TspSkinStdLabel;
    currentgenrelabel: TspSkinLabel;
    spSkinStdLabel3: TspSkinStdLabel;
    createaliasbtn: TspSkinButton;
    mainselector: TspSkinPageControl;
    spSkinTabSheet1: TspSkinTabSheet;
    spSkinTabSheet2: TspSkinTabSheet;
    inboxtab: TspSkinTabSheet;
    spSkinTabSheet4: TspSkinTabSheet;
    spSkinTabSheet5: TspSkinTabSheet;
    headlineslist: TspSkinListBox;
    spSkinStdLabel4: TspSkinStdLabel;
    spSkinStdLabel5: TspSkinStdLabel;
    endturnbtn: TspSkinButton;
    spSkinTabSheet6: TspSkinTabSheet;
    spSkinStdLabel6: TspSkinStdLabel;
    currentcashlabel: TspSkinLabel;
    datelabel: TspSkinStdLabel;
    spSkinStdLabel7: TspSkinStdLabel;
    currentfame: TspSkinLabel;
    spSkinStdLabel8: TspSkinStdLabel;
    currentcontract: TspSkinLabel;
    viewcontractbtn: TspSkinButton;
    aliaslist: TspSkinListBox;
    spSkinTabSheet7: TspSkinTabSheet;
    diarydaylist: TspSkinListBox;
    diaryentries: TspSkinMemo;
    contractstatus: TspSkinLabel;
    spSkinTextDialog1: TspSkinTextDialog;
    spSkinGroupBox2: TspSkinGroupBox;
    helptextlabel: TspSkinTextLabel;
    spSkinButton2: TspSkinButton;
    spSkinButton1: TspSkinButton;
    spSkinStdLabel9: TspSkinStdLabel;
    spSkinStdLabel10: TspSkinStdLabel;
    location: TspSkinLabel;
    spSkinStdLabel11: TspSkinStdLabel;
    emaillist: TspSkinListBox;
    delmsgbtn: TspSkinButton;
    songlist: TspSkinListBox;
    spSkinButton4: TspSkinButton;
    spSkinStdLabel15: TspSkinStdLabel;
    songname: TspSkinLabel;
    songgenre: TspSkinLabel;
    spSkinStdLabel16: TspSkinStdLabel;
    spSkinStdLabel17: TspSkinStdLabel;
    songdur: TspSkinLabel;
    spSkinStdLabel18: TspSkinStdLabel;
    songbpm: TspSkinLabel;
    spSkinStdLabel19: TspSkinStdLabel;
    quality: TspSkinLabel;
    spSkinStdLabel20: TspSkinStdLabel;
    status: TspSkinLabel;
    songprogresslbl: TspSkinStdLabel;
    sngprogress: TspSkinGauge;
    spSkinGroupBox3: TspSkinGroupBox;
    spSkinStdLabel22: TspSkinStdLabel;
    sndqual: TspSkinGauge;
    songqual: TspSkinGauge;
    spSkinStdLabel23: TspSkinStdLabel;
    sndvar: TspSkinGauge;
    spSkinStdLabel24: TspSkinStdLabel;
    spSkinStdLabel25: TspSkinStdLabel;
    sndmelodyqual: TspSkinGauge;
    spSkinStdLabel26: TspSkinStdLabel;
    sndorig: TspSkinGauge;
    spSkinStdLabel27: TspSkinStdLabel;
    bandrating: TspSkinLabel;
    spSkinButton5: TspSkinButton;
    spSkinTabSheet8: TspSkinTabSheet;
    spSkinButton6: TspSkinButton;
    genrechoices: TspSkinComboBox;
    unfinishedlist: TspSkinListBox;
    finishsongbtn: TspSkinButton;
    songsinprogr: TspSkinLabel;
    spSkinStdLabel28: TspSkinStdLabel;
    spSkinStdLabel29: TspSkinStdLabel;
    charname: TspSkinLabel;
    spSkinStdLabel30: TspSkinStdLabel;
    chargender: TspSkinLabel;
    charage: TspSkinLabel;
    spSkinStdLabel31: TspSkinStdLabel;
    spSkinButton8: TspSkinButton;
    spSkinStdLabel32: TspSkinStdLabel;
    spSkinStdLabel33: TspSkinStdLabel;
    biotext: TspSkinMemo;
    spSkinScrollBar2: TspSkinScrollBar;
    spSkinGroupBox4: TspSkinGroupBox;
    spSkinStdLabel34: TspSkinStdLabel;
    spSkinStdLabel35: TspSkinStdLabel;
    spSkinStdLabel36: TspSkinStdLabel;
    spSkinStdLabel37: TspSkinStdLabel;
    spSkinStdLabel38: TspSkinStdLabel;
    spSkinStdLabel39: TspSkinStdLabel;
    spSkinStdLabel40: TspSkinStdLabel;
    spSkinStdLabel41: TspSkinStdLabel;
    spSkinStdLabel43: TspSkinStdLabel;
    mixing: TspSkinGauge;
    turntables: TspSkinGauge;
    stagepres: TspSkinGauge;
    playing: TspSkinGauge;
    composing: TspSkinGauge;
    hwskil: TspSkinGauge;
    softwareskil: TspSkinGauge;
    businesskil: TspSkinGauge;
    vocalskil: TspSkinGauge;
    spSkinStdLabel44: TspSkinStdLabel;
    releaselist: TspSkinListBox;
    submitdemobtn: TspSkinButton;
    submitlabelbtn: TspSkinButton;
    createnewrel: TspSkinButton;
    spSkinStdLabel45: TspSkinStdLabel;
    rel_artistname: TspSkinLabel;
    spSkinStdLabel46: TspSkinStdLabel;
    rel_title: TspSkinLabel;
    spSkinStdLabel47: TspSkinStdLabel;
    rel_format: TspSkinLabel;
    spSkinStdLabel48: TspSkinStdLabel;
    rel_reclabel: TspSkinLabel;
    spSkinStdLabel49: TspSkinStdLabel;
    rel_status: TspSkinLabel;
    createnewdemo: TspSkinButton;
    spSkinPopupMenu1: TspSkinPopupMenu;
    Scrapsong1: TMenuItem;
    spSkinStdLabel50: TspSkinStdLabel;
    rel_tracklist: TspSkinListBox;
    editrel: TspSkinButton;
    spSkinInputDialog1: TspSkinInputDialog;
    spSkinOpenPictureDialog1: TspSkinOpenPictureDialog;
    spSkinStdLabel42: TspSkinStdLabel;
    rel_catno: TspSkinLabel;
    Image1: TImage;
    spSkinPanel1: TspSkinPanel;
    spSkinStdLabel51: TspSkinStdLabel;
    cpsold: TspSkinLabel;
    endcontractbtn: TspSkinButton;
    memblist: TspSkinComboBox;
    spSkinStdLabel53: TspSkinStdLabel;
    spSkinButton3: TspSkinButton;
    spSkinStdLabel54: TspSkinStdLabel;
    memberbio: TspSkinMemo;
    spSkinScrollBar4: TspSkinScrollBar;
    spSkinStdLabel55: TspSkinStdLabel;
    memberrating: TspSkinLabel;
    spSkinTabSheet3: TspSkinTabSheet;
    spSkinStdLabel56: TspSkinStdLabel;
    spSkinStdLabel57: TspSkinStdLabel;
    spSkinStdLabel58: TspSkinStdLabel;
    spSkinStdLabel59: TspSkinStdLabel;
    spSkinStdLabel60: TspSkinStdLabel;
    spSkinStdLabel62: TspSkinStdLabel;
    spSkinStdLabel63: TspSkinStdLabel;
    recordbag: TspSkinListBox;
    rbartist: TspSkinLabel;
    rbtitle: TspSkinLabel;
    rbformat: TspSkinLabel;
    rblabel: TspSkinLabel;
    rbtracklist: TspSkinListBox;
    rbcatalog: TspSkinLabel;
    sellrecord: TspSkinButton;
    spSkinStdLabel65: TspSkinStdLabel;
    spSkinStdLabel61: TspSkinStdLabel;
    rbbuydate: TspSkinLabel;
    rbbought: TspSkinLabel;
    spSkinStdLabel64: TspSkinStdLabel;
    spSkinStdLabel66: TspSkinStdLabel;
    rbfilesiz: TspSkinLabel;
    spSkinStdLabel67: TspSkinStdLabel;
    primaryrole: TspSkinLabel;
    spSkinStdLabel68: TspSkinStdLabel;
    secondaryrole: TspSkinLabel;
    delalias: TspSkinButton;
    spSkinStdLabel69: TspSkinStdLabel;
    writtenby: TspSkinLabel;
    spSkinMenuButton1: TspSkinMenuButton;
    labelsmenu: TspSkinPopupMenu;
    spSkinButton9: TspSkinButton;
    spSkinBevel1: TspSkinBevel;
    startoverbtn: TspSkinButton;
    MovetoUnfinished1: TMenuItem;
    spSkinButton7: TspSkinButton;
    spSkinTabSheet9: TspSkinTabSheet;
    spSkinStdLabel21: TspSkinStdLabel;
    artistdblist: TspSkinListBox;
    spSkinStdLabel70: TspSkinStdLabel;
    artistviewergenre: TspSkinLabel;
    artistviewerrecordlabel: TspSkinLabel;
    spSkinStdLabel71: TspSkinStdLabel;
    spSkinStdLabel72: TspSkinStdLabel;
    genrefilter: TspSkinComboBox;
    spSkinButton11: TspSkinButton;
    artistdbnumrel: TspSkinLabel;
    spSkinStdLabel73: TspSkinStdLabel;
    spSkinStdLabel74: TspSkinStdLabel;
    artistdbnumrmx: TspSkinLabel;
    spSkinStdLabel75: TspSkinStdLabel;
    latest_relname: TspSkinTextLabel;
    spSkinTabSheet10: TspSkinTabSheet;
    spSkinStdLabel76: TspSkinStdLabel;
    labeldblist: TspSkinListBox;
    labelGenreFilter: TspSkinComboBox;
    spSkinStdLabel78: TspSkinStdLabel;
    labelgenre: TspSkinLabel;
    filtertoggle: TspSkinCheckRadioBox;
    spSkinStdLabel77: TspSkinStdLabel;
    labelmanagers: TspSkinLabel;
    spSkinStdLabel79: TspSkinStdLabel;
    labellogo: TImage;
    spSkinStdLabel80: TspSkinStdLabel;
    labelartists: TspSkinListBox;
    spSkinButton12: TspSkinButton;
    spSkinStdLabel81: TspSkinStdLabel;
    established: TspSkinLabel;
    spSkinStdLabel82: TspSkinStdLabel;
    numlabelrels: TspSkinLabel;
    Debug1: TMenuItem;
    spSkinStdLabel83: TspSkinStdLabel;
    relfmt: TspSkinLabel;
    spSkinStdLabel84: TspSkinStdLabel;
    condition: TspSkinLabel;
    rbreldesc: TspSkinMemo;
    spSkinScrollBar3: TspSkinScrollBar;
    spSkinStdLabel85: TspSkinStdLabel;
    rel_reldate: TspSkinLabel;
    renamerel: TspSkinButton;
    spSkinButton13: TspSkinButton;
    spSkinStdLabel12: TspSkinStdLabel;
    bndmoney: TspSkinLabel;
    spSkinButton14: TspSkinButton;
    spSkinButton15: TspSkinButton;
    WebBrowser1: TWebBrowser;
    spSkinStdLabel13: TspSkinStdLabel;
    playerhwlist: TspSkinListBox;
    spSkinButton17: TspSkinButton;
    spSkinGroupBox5: TspSkinGroupBox;
    spSkinStdLabel14: TspSkinStdLabel;
    insplevel: TspSkinGauge;
    spSkinButton18: TspSkinButton;
    hwdesc: TspSkinMemo;
    detailstextscroller: TspSkinScrollBar;
    spSkinStdLabel52: TspSkinStdLabel;
    spSkinMenuButton2: TspSkinMenuButton;
    hwmenu: TspSkinPopupMenu;
    MusicGear1: TMenuItem;
    OtherHardware1: TMenuItem;
    Computerpackage1: TMenuItem;
    Processor1: TMenuItem;
    Soundcard1: TMenuItem;
    DJEquipment1: TMenuItem;
    Audiooutputequipment1: TMenuItem;
    spSkinButton16: TspSkinButton;
    spSkinTabSheet11: TspSkinTabSheet;
    financedatalist: TspSkinListView;
    spSkinStdLabel86: TspSkinStdLabel;
    spSkinScrollBar1: TspSkinScrollBar;
    spSkinStdLabel87: TspSkinStdLabel;
    splabelisactive: TspSkinLabel;
    spSkinStdLabel88: TspSkinStdLabel;
    SubLabelsList: TspSkinMemo;
    spSkinStdLabel89: TspSkinStdLabel;
    relmediatypes: TspSkinLabel;
    spSkinStdLabel90: TspSkinStdLabel;
    plrrelinfo: TspSkinMemo;
    spSkinStdLabel91: TspSkinStdLabel;
    spSkinStdLabel92: TspSkinStdLabel;
    parentLabel: TspSkinLabel;
    spSkinButton19: TspSkinButton;
    spSkinScrollBar5: TspSkinScrollBar;
    spSkinButton20: TspSkinButton;
    spSkinStdLabel93: TspSkinStdLabel;
    member_dob: TspSkinLabel;
    spSkinScrollBar6: TspSkinScrollBar;
    spSkinButton21: TspSkinButton;
    spSkinStdLabel94: TspSkinStdLabel;
    labelmoney: TspSkinLabel;
    spSkinButton22: TspSkinButton;
    spSkinButton23: TspSkinButton;
    spSkinStdLabel95: TspSkinStdLabel;
    boughtprice: TspSkinLabel;
    sellvalue: TspSkinLabel;
    spSkinStdLabel96: TspSkinStdLabel;
    spSkinButton10: TspSkinButton;
    spSkinButton24: TspSkinButton;
    scenereldb: TspSkinTabSheet;
    spSkinStdLabel97: TspSkinStdLabel;
    scenegenrefilter: TspSkinComboBox;
    spSkinStdLabel98: TspSkinStdLabel;
    scenerellist: TspSkinListBox;
    spSkinStdLabel99: TspSkinStdLabel;
    nfo: TspSkinMemo;
    spSkinScrollBar7: TspSkinScrollBar;
    spSkinScrollBar8: TspSkinScrollBar;
    spSkinButton25: TspSkinButton;
    spSkinButton26: TspSkinButton;
    spSkinButton27: TspSkinButton;
    spSkinButton28: TspSkinButton;
    spSkinStdLabel100: TspSkinStdLabel;
    GameSceneDataSize: TspSkinStdLabel;
    spSkinButton29: TspSkinButton;
    spSkinStdLabel101: TspSkinStdLabel;
    FolderList: TspSkinListBox;
    actionBTN: TspSkinButton;
    globalconfig: TspSkinButton;
    gearimage: TImage32;
    selectcomputer: TspSkinSelectValueDialog;
    spSkinStdLabel102: TspSkinStdLabel;
    isremix: TspSkinLabel;
    spSkinStdLabel103: TspSkinStdLabel;
    remixtitle: TspSkinLabel;
    spSkinButton30: TspSkinButton;
    spSkinButton31: TspSkinButton;
    spSkinButton32: TspSkinButton;
    SendCOMMITcomandtoSQLiteEngine1: TMenuItem;
    Debuginvalidreleases1: TMenuItem;
    Fixmailedsongstobecompleted1: TMenuItem;
    Fixvittusaatanabugitussongs1: TMenuItem;
    lbl1: TspSkinStdLabel;
    imgCoverImage: TImage32;
    btn1: TspSkinButton;
    btn2: TspSkinButton;
    dlgOpenPicImageChooser_Game: TOpenPictureDialog;
    Checkreleasestockconsistencyfortracingbugswithreleasesales1: TMenuItem;
    btn3: TspSkinButton;
    Createplayercomputer1: TMenuItem;
    computerpage1: TspSkinTabSheet;
    spSkinStdLabel104: TspSkinStdLabel;
    spSkinStdLabel105: TspSkinStdLabel;
    spSkinStdLabel106: TspSkinStdLabel;
    spSkinStdLabel107: TspSkinStdLabel;
    spSkinStdLabel108: TspSkinStdLabel;
    spSkinStdLabel109: TspSkinStdLabel;
    spSkinStdLabel110: TspSkinStdLabel;
    spSkinStdLabel111: TspSkinStdLabel;
    spSkinStdLabel112: TspSkinStdLabel;
    spSkinStdLabel113: TspSkinStdLabel;
    spSkinStdLabel114: TspSkinStdLabel;
    spSkinStdLabel115: TspSkinStdLabel;
    spSkinStdLabel116: TspSkinStdLabel;
    spSkinStdLabel117: TspSkinStdLabel;
    compname: TspSkinLabel;
    cpuname: TspSkinLabel;
    gpuname: TspSkinLabel;
    osname: TspSkinLabel;
    memslots: TspSkinLabel;
    memtype: TspSkinLabel;
    hdspace: TspSkinLabel;
    meminstalled: TspSkinLabel;
    cpumips: TspSkinLabel;
    cpuflops: TspSkinLabel;
    gpuscore: TspSkinLabel;
    cores: TspSkinLabel;
    threads: TspSkinLabel;
    hdslots: TspSkinLabel;
    spSkinStdLabel118: TspSkinStdLabel;
    cpuspeed: TspSkinLabel;
    btnoverclock: TspSkinButton;
    btnupgrade: TspSkinButton;
    messager: TspSkinMessage;
    changegpu: TspSkinButton;
    Displaycard1: TMenuItem;
    lbl2: TspSkinStdLabel;
    members: TspSkinLabel;
    Manuallyaddnewartists1: TMenuItem;
    btn4: TspSkinButton;
    Updatelabelpredefpools1: TMenuItem;
    GenerateLiveSet1: TMenuItem;
    computerpagelivesetspage: TspSkinTabSheet;
    lbl3: TspSkinStdLabel;
    livesetlist: TspSkinListBox;
    spSkinScrollBar9: TspSkinScrollBar;
    lbl4: TspSkinStdLabel;
    MarksongswithreleaseUID1: TMenuItem;
    Generatereleasefromunreleasedtreacks1: TMenuItem;
    Listunreleasedtracksdebug1: TMenuItem;
    livesetinfo: TspSkinMemo;
    MarkradioshowswithID1: TMenuItem;
    Fixincorrectvolumeseries1: TMenuItem;
    UpdateartistdataManual1: TMenuItem;
    spSkinPopupMenu2: TspSkinPopupMenu;
    RegenerateSelectedrelease1: TMenuItem;
    spSkinButton33: TspSkinButton;
    spSkinPopupMenu3: TspSkinPopupMenu;
    Wraparoundptag1: TMenuItem;
    spSkinStdLabel119: TspSkinStdLabel;
    spSkinStdLabel120: TspSkinStdLabel;
    spSkinStdLabel121: TspSkinStdLabel;
    connspeedlist: TspSkinComboBox;
    procedure ExittomainMenu1Click(Sender: TObject);
    procedure spSkinButton1Click(Sender: TObject);
    procedure diarydaylistListBoxClick(Sender: TObject);
    procedure spSkinButton2Click(Sender: TObject);
    procedure spSkinButton4Click(Sender: TObject);
    procedure SaveGame1Click(Sender: TObject);
    procedure songlistListBoxClick(Sender: TObject);
    procedure spSkinButton5Click(Sender: TObject);
    procedure spSkinButton6Click(Sender: TObject);
    procedure songlistListBoxMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: integer);
    procedure unfinishedlistListBoxClick(Sender: TObject);
    procedure unfinishedlistListBoxMouseDown(Sender: TObject;
      Button: TMouseButton; Shift: TShiftState; X, Y: integer);
    procedure endturnbtnClick(Sender: TObject);
    procedure finishsongbtnClick(Sender: TObject);
    procedure biotextKeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure Scrapsong1Click(Sender: TObject);
    procedure createaliasbtnClick(Sender: TObject);
    procedure LaunchMusicShop(Sender: TObject);
    procedure spSkinButton8Click(Sender: TObject);
    procedure endcontractbtnClick(Sender: TObject);
    procedure delmsgbtnClick(Sender: TObject);
    procedure epre(Sender: TObject);
    procedure memblistClick(Sender: TObject);
    procedure spSkinButton3Click(Sender: TObject);
    procedure memberbioKeyUp(Sender: TObject; var Key: word;
      Shift: TShiftState);
    procedure viewcontractbtnClick(Sender: TObject);
    procedure delaliasClick(Sender: TObject);
    procedure recordbagListBoxClick(Sender: TObject);
    procedure spSkinButton9Click(Sender: TObject);
    procedure createnewdemoClick(Sender: TObject);
    procedure startoverbtnClick(Sender: TObject);
    procedure MovetoUnfinished1Click(Sender: TObject);
    procedure spSkinButton7Click(Sender: TObject);
    procedure genrefilterClick(Sender: TObject);
    procedure artistdblistListBoxClick(Sender: TObject);
    procedure spSkinButton11Click(Sender: TObject);
    procedure labelGenreFilterClick(Sender: TObject);
    procedure labeldblistListBoxClick(Sender: TObject);
    procedure spSkinButton12Click(Sender: TObject);
    procedure createnewrelClick(Sender: TObject);
    procedure releaselistListBoxClick(Sender: TObject);
    procedure submitlabelbtnClick(Sender: TObject);
    procedure emaillistListBoxDblClick(Sender: TObject);
    procedure renamerelClick(Sender: TObject);
    procedure spSkinButton13Click(Sender: TObject);
    procedure spSkinButton14Click(Sender: TObject);
    procedure spSkinButton15Click(Sender: TObject);
    procedure playerhwlistListBoxClick(Sender: TObject);
    procedure spSkinButton18Click(Sender: TObject);
    procedure MusicGear1Click(Sender: TObject);
    procedure spSkinButton16Click(Sender: TObject);
    procedure spSkinButton19Click(Sender: TObject);
    procedure spSkinButton20Click(Sender: TObject);
    procedure spSkinButton21Click(Sender: TObject);
    procedure spSkinButton23Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure spSkinButton22Click(Sender: TObject);
    procedure spSkinButton10Click(Sender: TObject);
    procedure spSkinButton24Click(Sender: TObject);
    procedure scenegenrefilterClick(Sender: TObject);
    procedure scenerellistListBoxClick(Sender: TObject);
    procedure spSkinButton25Click(Sender: TObject);
    procedure spSkinButton26Click(Sender: TObject);
    procedure spSkinButton27Click(Sender: TObject);
    procedure spSkinButton28Click(Sender: TObject);
    procedure scenerellistListBoxDblClick(Sender: TObject);
    procedure spSkinButton29Click(Sender: TObject);
    procedure FolderListListBoxClick(Sender: TObject);
    procedure Computerpackage1Click(Sender: TObject);
    procedure spSkinButton30Click(Sender: TObject);
    procedure spSkinButton31Click(Sender: TObject);
    procedure spSkinButton32Click(Sender: TObject);
    procedure SendCOMMITcomandtoSQLiteEngine1Click(Sender: TObject);
    procedure Debuginvalidreleases1Click(Sender: TObject);
    procedure Fixmailedsongstobecompleted1Click(Sender: TObject);
    procedure Fixvittusaatanabugitussongs1Click(Sender: TObject);
    procedure btn1Click(Sender: TObject);
    procedure btn2Click(Sender: TObject);
    procedure DJEquipment1Click(Sender: TObject);
    procedure Checkreleasestockconsistencyfortracingbugswithreleasesales1Click
      (Sender: TObject);
    procedure btn3Click(Sender: TObject);
    procedure Createplayercomputer1Click(Sender: TObject);
    procedure spSkinButton17Click(Sender: TObject);
    procedure Processor1Click(Sender: TObject);
    procedure btnupgradeClick(Sender: TObject);
    procedure Displaycard1Click(Sender: TObject);
    procedure changegpuClick(Sender: TObject);
    procedure btnoverclockClick(Sender: TObject);
    procedure Manuallyaddnewartists1Click(Sender: TObject);
    procedure Updatelabelpredefpools1Click(Sender: TObject);
    procedure GenerateLiveSet1Click(Sender: TObject);
    procedure livesetlistListBoxClick(Sender: TObject);
    procedure ListUnreleasedTracks1Click(Sender: TObject);
    procedure MarksongswithreleaseUID1Click(Sender: TObject);
    procedure Generatereleasefromunreleasedtreacks1Click(Sender: TObject);
    procedure Listunreleasedtracksdebug1Click(Sender: TObject);
    procedure MarkradioshowswithID1Click(Sender: TObject);
    procedure Fixincorrectvolumeseries1Click(Sender: TObject);
    procedure UpdateartistdataManual1Click(Sender: TObject);
    procedure RegenerateSelectedrelease1Click(Sender: TObject);
    procedure spSkinButton33Click(Sender: TObject);
    procedure Wraparoundptag1Click(Sender: TObject);
    procedure connspeedlistClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form33: TForm33;
  selhw: IXMLGearItemType;
  curmember: IXMLArtistType;
  recordbaginternal: TStrings;
  records_ordered: boolean;
  playersonguidlist: TStrings;
  unfinisheduidlist: TStrings;
  records_arrival: TDateTime;
  playeruidrellist: TStrings;
  physicalslist: TStrings;
  lastshop: string;
  mailindexlist: TStrings;
  therel: IXMLReleaseType;
  scenereltemp: IXMLscenereleasetype;
  selhwitem: IXMLHWItemType;
  sel_song: IXMLSongtype;
  sel_band: IXMLBandType;
  sel_label: IXMLRecordLabelType;
  rellistold, rellistrecent: TStrings;
  replymessage: IXMLMessageType;
  sending_reply: boolean;
  themsg: IXMLMessagetype;

procedure UpdateMemberList;
procedure UpdateGenreFilter;
procedure game_updateplayerdata;
procedure Game_UpdateSongList;
procedure UpdateImage(artist: IXMLArtistType);
procedure UpdateComputer;
procedure UpdateMusicshopsList;
procedure UpdateLabels(filter: string = '');
procedure RefreshEmailList;
function GetContractIndex(s: string; thelabel: IXMLRecordLabelType): integer;
procedure ListWorldEvents;
procedure RefreshPlayerCollection;
procedure DoReleaseSalesPass(date: TDateTime);
procedure UpdateUserReleases;
procedure UpdateFinancialHistory;
function LocateGearItem(gear: string): IXMLGearItemType;
procedure Update_Livesets;
procedure MarkSongWithUID(song: IXMLSongtype; start: integer;
  var lastrelease: integer);
function CheckSongISReleased(song: IXMLSongtype; start: integer;
  var lastrelease: integer): boolean;
function GetSongRelease(song: IXMLSongtype; start: integer;
  var lastrelease: integer): IXMLReleaseType;

implementation

uses MainForm, XMLIntf, Game_SaveScreen, Game_WaitScreen, XMLDataManager,
  Game_CreateNewSong, Math, Game_ImageSelector, Game_InviteArtist,
  Game_ContractWindow, Game_BuyMusic, Game_CreateRelease,
  Game_LabelDiscography,
  Game_DigitalDownloadProgress, Game_MailViewer, songlist,
  Game_ShowHardwareInfo, Game_BuyHardwareSynths, Game_WebBrowserWindow,
  Game_RecordLabelDiscography, EditorSceneRelViewer, Game_ComposeMessage,
  Game_ShowComputerInfo, Game_CPUOverclock, ProgressBar, RadioShows;

{$R *.dfm}

procedure UpdateFinancialHistory;
var
  t: integer;
  X: TListItem;
begin
  Form33.financedatalist.Items.Clear;
  for t := PlayerTransactioncnt - 1 downto 0 do
  begin
    X := Form33.financedatalist.Items.Add;
    X.Caption := datetostr(playertransactions[t].transactiondate);
    X.subitems.Add(playertransactions[t].description);
    if playertransactions[t].directionflag = DIRECTION_FLAG_CREDIT then
      X.subitems.Add(format('+%0.0m', [playertransactions[t].amount]))
    else
      X.subitems.Add(format('-%0.0m', [playertransactions[t].amount]));
    X.subitems.Add(playertransactions[t].transactionsource);
  end;

end;

procedure RefreshPlayerCollection;
var
  t: integer;
begin
  Form33.recordbag.Clear;
  recordbaginternal.Clear;
  for t := 0 to playerrecordcol.rec_cnt - 1 do
  begin
    temprel := FindReleaseByUID(gamerecordlabels, gamereleases,
      playerrecordcol.releases[t].release_code);
    if temprel <> nil then
    begin
      if (temprel.format <> 'Digital') and
        (playerrecordcol.releases[t].physicalcopyarrived = True) then
      begin
        Form33.recordbag.Items.Add(GetReleaseTitle(temprel,
          gamerecordlabels, True));
        recordbaginternal.Add(IntToStr(t));
      end
      else if (temprel.format = 'Digital') then
      begin
        Form33.recordbag.Items.Add(GetReleaseTitle(temprel,
          gamerecordlabels, True));
        recordbaginternal.Add(IntToStr(t));
      end;

    end;

  end;
end;

procedure TForm33.LaunchMusicShop(Sender: TObject);
var
  i: integer;
  temprel: IXMLReleaseType;
  Name: string;
  relid: IXMLreleaseidtype;
  shippingdate: TDateTime;
begin
  records_ordered := False;
  physicalslist := TStringList.Create;
  Name := TMenuItem(Sender).Caption;
  // DisplayGameMessageAutoSize('Launching music shop for "'+name+'"');
  InitShopData(Name);
  BuyMusicForm.Caption := 'Shopping at Music Store - ' + Name;
  BuyMusicForm.showmodal;
  lastshop := Name;
  if BuyMusicForm.modalresult = mrOk then
  begin
    // add releases to users record collection and charge money
    // later also e-mail receipt
    // set a shipping date for physical items
    // when they arrive, a message will pop up telling that the orders have arrived
    shippingdate := incday(game_date,
      1 + random(selectedmusicshop.MaxShippingDays));
    records_arrival := shippingdate;
    debug('Shipping date for physical copies: ' + datetostr(shippingdate));
    for i := 0 to current_cart.Count - 1 do
    begin
      temprel := FindReleaseByUID(gamerecordlabels, gamereleases,
        returnfirststringfrompath(current_cart[i]));
      if temprel <> nil then
      begin
        if temprel.format <> 'Digital' then
        begin
          // Reduce release stock
          relid := GetStockItemID(returnfirststringfrompath(current_cart[i]));
          if relid <> nil then
            relid.PhysicalCopies := relid.PhysicalCopies - 1;
          temprel.CopiesSold := temprel.CopiesSold + 1;
          // temprel.CopiesAvailable := temprel.CopiesAvailable - 1;
        end;

        if temprel.format = 'Digital' then
        begin
          temprel.CopiesSold := temprel.CopiesSold + 1;
          release_to_download := temprel;
          bitrate :=
            StrToInt(extractword(2, returnsecondstringfrompath(current_cart[i]
            ), [',']));
          trkformat := extractword(1,
            returnsecondstringfrompath(current_cart[i]), [',']);
          Startdownloadprocess;

          form43.Show;
          while downloading = True do
          begin
            application.ProcessMessages;
          end;

        end;

        if temprel.format = 'Digital' then

        begin
          addreleasetoplayercollection(returnfirststringfrompath(current_cart[i]
            ), 0, 100, temprel.format = 'Digital', game_date,
            strtofloat(itemprice[i]),
            extractword(1, returnsecondstringfrompath(current_cart[i]), [',']),
            Name, StrToInt(extractword(2,
            returnsecondstringfrompath(current_cart[i]), [','])));
          playerrecordcol.releases[playerrecordcol.rec_cnt - 1].digitrackcnt :=
            tempdigitrackcnt;
          setlength(playerrecordcol.releases[playerrecordcol.rec_cnt - 1]
            .digitaltracks, tempdigitrackcnt + 1);
          playerrecordcol.releases[playerrecordcol.rec_cnt - 1].digitaltracks :=
            tempdigitracks;
          debug('record collection digitracks: ' +
            IntToStr(playerrecordcol.releases[playerrecordcol.rec_cnt - 1]
            .digitrackcnt));

        end
        else
        begin
          physicalslist.Add(GetReleaseTitle(temprel, gamerecordlabels));
          records_ordered := True;
          addreleasetoplayercollection(returnfirststringfrompath(current_cart[i]
            ), 0, 100, temprel.format = 'Digital', game_date,
            strtofloat(itemprice[i]),
            extractword(1, returnsecondstringfrompath(current_cart[i]), [',']),
            Name, -1, shippingdate);
        end;

      end;

    end;

    if form43.Visible = True then
      form43.hide;

    Playerband.Cash := Playerband.Cash - TRUNC(cost);
    Playerband.Cash := Playerband.Cash - TRUNC(shippingcost);

    recordfinancialtransaction(game_date, 'Music purchases', Name,
      DIRECTION_FLAG_DEBIT, cost);
    recordfinancialtransaction(game_date, 'Shipping costs', Name,
      DIRECTION_FLAG_DEBIT, shippingcost);

    if records_ordered = True then
    begin
      DisplayGameMessage('You have ordered the following physical copies:' +
        #13#10 + physicalslist.Text + #13#10 + 'These will be delivered on ' +
        datetostr(shippingdate));
    end;
    // player cart goes empty, aaiight
    game_updateplayerdata;
    current_cart.Clear;
    itemprice.Clear;
    RefreshPlayerCollection;
  end;
end;

procedure UpdateLabels(filter: string = '');
var
  t: integer;
begin
  Form33.labeldblist.Items.Clear;
  for t := 0 to gamerecordlabels.Count - 1 do
  begin
    if filter <> '' then
    begin
      if gamerecordlabels.RecordLabel[t].ReleasesMainGenre + ' / ' +
        gamerecordlabels.RecordLabel[t].ReleasesSubGenre = filter then
      begin
        Form33.labeldblist.Items.Add(gamerecordlabels.RecordLabel[t].Name);
      end;
    end
    else
      Form33.labeldblist.Items.Add(gamerecordlabels.RecordLabel[t].Name);

  end;

end;

procedure FilterSceneReleasesByGenre;
var
  filter: string;
var
  t: integer;
  rel: IXMLReleaseType;
  scenedata: int64;
begin
  filter := Form33.scenegenrefilter.Text;
  Form33.scenerellist.Items.Clear;
  scenedata := 0;
  for t := 0 to gamescenereleases.Count - 1 do
  begin
    Inc(scenedata, gamescenereleases.SceneRelease[t].Totalsize);
    rel := FindReleaseByUID(gamerecordlabels, gamereleases,
      gamescenereleases.SceneRelease[t].ReleaseSrc);
    if rel = nil then
    begin
      debug('Homo vitun paska unable to find vitun release with uid ' +
        gamescenereleases.SceneRelease[t].ReleaseSrc + ' for scene release ' +
        gamescenereleases.SceneRelease[t].Name);
    end
    else
    begin
      if rel.Genre = filter then
      begin
        Form33.scenerellist.Items.Add(gamescenereleases.SceneRelease[t].Name);
      end;
    end;
  end;
  Form33.GameSceneDataSize.Caption := FmtFileSize(scenedata);
end;

procedure FilterArtistsByGenre;
var
  filter: string;
var
  t: integer;
begin
  filter := Form33.genrefilter.Text;
  Form33.artistdblist.Items.Clear;
  for t := 0 to gameartists.Count - 1 do
  begin
    if gameartists.Band[t].BandMainGenre + ' / ' + gameartists.Band[t]
      .BandSubGenre = filter then
    begin
      Form33.artistdblist.Items.Add(gameartists.Band[t].Name);
    end;

  end;

end;

procedure UpdateGenreFilter;
var
  X, t: integer;
begin
  Form33.genrefilter.Items.Clear;
  Form33.labelGenreFilter.Items.Clear;
  Form33.scenegenrefilter.Items.Clear;
  for t := 0 to genredata.Count - 1 do
  begin

    for X := 0 to genredata.Genre[t].Count - 1 do
    begin
      Form33.scenegenrefilter.Items.Add(genredata.Genre[t].Name + ' / ' +
        genredata.Genre[t].Subgenre[X].Name);
      Form33.genrefilter.Items.Add(genredata.Genre[t].Name + ' / ' +
        genredata.Genre[t].Subgenre[X].Name);
      Form33.labelGenreFilter.Items.Add(genredata.Genre[t].Name + ' / ' +
        genredata.Genre[t].Subgenre[X].Name);
    end;

  end;

end;

procedure UpdateMusicshopsList;
var
  themenuitem: TMenuItem;
  g: integer;
begin
  Form33.labelsmenu.Items.Clear;
  for g := 0 to gamemusicshops.Count - 1 do
  begin
    themenuitem := TMenuItem.Create(Form33.labelsmenu);
    themenuitem.Caption := gamemusicshops.Store[g].Name;
    themenuitem.OnClick := Form33.LaunchMusicShop;
    Form33.labelsmenu.Items.Add(themenuitem);
  end;
end;

function GetEventindex(headlinestr: string): integer;
var
  t: integer;
begin
  Result := -1;
  for t := 0 to GlobalGameEventManager.Events.Count - 1 do
  begin
    if headlinestr = datetostr(GlobalGameEventManager.Events[t].event_date) + ': ' +
      GlobalGameEventManager.Events[t].event_title then
    begin
      Result := t;
      exit;
    end;

  end;

end;

procedure ListWorldEvents;
var
  t: integer;
begin
  Form33.headlineslist.Clear;
  for t := GlobalGameEventManager.Events.Count - 1 downto 0 do
  begin
    if GlobalGameEventManager.Events[t].Visible = True then
    begin
      Form33.headlineslist.Items.Add(datetostr(GlobalGameEventManager.Events[t].event_date)
        + ': ' + GlobalGameEventManager.Events[t].event_title);

    end;

  end;

end;

procedure UpdateAliases;
var
  t: integer;
begin
  Form33.aliaslist.Clear;
  form35.newsongalias.Items.Clear;
  for t := 0 to Playerband.Alt_Aliases.Count - 1 do
  begin
    Form33.aliaslist.Items.Add(Playerband.Alt_Aliases.Alias[t].Text);
    form35.newsongalias.Items.Add(Playerband.Alt_Aliases.Alias[t].Text);
  end;
end;

procedure Game_UpdateSongList;
var
  t: integer;
begin
  Form33.songlist.Clear;
  playersonguidlist.Clear;
  for t := 0 to gamesongs.Count - 1 do
  begin
    // We should show remixes that have been request
    // Maybe mask visibility with setting Status to something like
    // Pending or Awaiting Transfer (via e-mail)
    if (gamesongs.song[t].artist = Playerband.Name) and
      (gamesongs.song[t].status = 'Completed') then
    begin
      Form33.songlist.Items.Add(BuildTrackTitle(gamesongs.song[t]));
      playersonguidlist.Add(gamesongs.song[t].SongUID);

    end
    else
    begin
      if (gamesongs.song[t].artist = Playerband.Name) and
        (gamesongs.song[t].status <> 'Completed') then
      begin
        debug('DISCARDED! ' + BuildTrackTitle(gamesongs.song[t]) + ' STATUS=="'
          + gamesongs.song[t].status + '"');
      end;

    end;

  end;
end;

procedure Game_UpdateSongsInProgressList;
var
  X: integer;
  t: integer;
begin
  Form33.unfinishedlist.Clear;
  unfinisheduidlist.Clear;
  X := 0;
  for t := 0 to gamesongs.Count - 1 do
  begin
    if (gamesongs.song[t].artist = Playerband.Name) and
      (gamesongs.song[t].status = 'Composing') then
    begin
      Form33.unfinishedlist.Items.Add(BuildTrackTitle(gamesongs.song[t]) + ' / '
        + IntToStr(gamesongs.song[t].progress) + '%');
      unfinisheduidlist.Add(gamesongs.song[t].SongUID);

      X := X + 1;
    end;
  end;
  Form33.songsinprogr.Caption := IntToStr(X);
end;

procedure RefreshDiaryList;
var
  t: integer;

begin
  // Reverse order -> LATEST first!
  Form33.diarydaylist.Clear;
  for t := gameplayerdiary.Count - 1 downto 0 do
  begin
    Form33.diarydaylist.Items.Add(gameplayerdiary.Day[t].date + ' / ' +
      IntToStr(gameplayerdiary.Day[t].Count) + ' entries');
  end;

end;

function CheckNewMails(var Count: integer): boolean;
var
  unread: integer;
  t: integer;
begin
  Result := False;
  unread := 0;
  for t := 0 to gameplayermail.Message.Count - 1 do
  begin
    if (gameplayermail.Message.Items[t].IsRead = False) and
      (gameplayermail.Message.Items[t].Folder = 'Inbox') then
      Inc(unread);
  end;

  Count := unread;
  if unread > 0 then
  begin
    Result := True;
    Form33.inboxtab.Caption := 'E-mail (' + IntToStr(unread) + ')';
  end
  else
  begin
    Form33.inboxtab.Caption := 'E-mail';
    Result := False;
  end;

end;

// FOLDERS VITTU JOU!

procedure RefreshEmailList;
var
  unread: integer;
  t: integer;
  inbox, sent, spam: integer;
  Folder: string;
begin
  // folder := Form33.FolderList.Items[Form33.FolderList.ItemIndex];
  if Form33.FolderList.ItemIndex = 0 then
    Folder := 'Inbox'
  else if Form33.FolderList.ItemIndex = 1 then
    Folder := 'Sent'
  else if Form33.FolderList.ItemIndex = 2 then
    Folder := 'Spam';
  mailindexlist.Clear;
  unread := 0;
  Form33.emaillist.Clear;
  inbox := 0;
  sent := 0;
  spam := 0;
  for t := 0 to gameplayermail.Message.Count - 1 do
  begin

    if gameplayermail.Message.Items[t].Folder = 'Inbox' then
      Inc(inbox);

    if gameplayermail.Message.Items[t].Folder = 'Sent' then
      Inc(sent);

    if gameplayermail.Message.Items[t].Folder = 'Spam' then
      Inc(spam);

    if (gameplayermail.Message.Items[t].Folder = Folder) then
    begin

      if (gameplayermail.Message.Items[t].IsRead = False) and (Folder = 'Inbox')
      then
        Inc(unread);
      mailindexlist.Add(IntToStr(t));

      if Folder <> 'Sent' then
        Form33.emaillist.Items.Add('From: ' + gameplayermail.Message.Items[t]
          .From.Text + ' <' + gameplayermail.Message.Items[t].From.Email + '> '
          + gameplayermail.Message.Items[t].Subject)
      else
        Form33.emaillist.Items.Add('To: ' + gameplayermail.Message.Items[t]
          .To_.Text + ' <' + gameplayermail.Message.Items[t].To_.Email + '> ' +
          gameplayermail.Message.Items[t].Subject);
    end;
  end;

  Form33.FolderList.Items[0] := 'Inbox (' + IntToStr(inbox) + ')';
  Form33.FolderList.Items[1] := 'Sent (' + IntToStr(sent) + ')';
  Form33.FolderList.Items[2] := 'Spam (' + IntToStr(spam) + ')';

  if unread > 0 then
    Form33.inboxtab.Caption := 'E-mail (' + IntToStr(unread) + ')'
  else
    Form33.inboxtab.Caption := 'E-mail';
end;

procedure UpdateMemberList;
var
  t: integer;
begin
  Form33.memblist.Items.Clear;
  for t := 0 to Playerband.members.Count - 1 do
  begin
    Form33.memblist.Items.Add(Playerband.members.artist[t].FirstName + ' ' +
      Playerband.members.artist[t].LastName);
  end;

end;

procedure UpdateImage(artist: IXMLArtistType);
var
  g: string;
begin
  if artist.MemberPhoto <> '' then
  begin
    Form33.Image1.Picture.Assign(nil);
    if artist.gender = 'female' then
      g := 'Female'
    else if artist.gender = 'male' then
      g := 'Male';
    Form33.Image1.Update;
    LoadImageFromVFS('GFX\Photos\' + g + '\' + artist.MemberPhoto,
      Form33.Image1.Picture);
    Form33.Image1.Repaint;
    application.ProcessMessages;
  end
  else
  begin
    Form33.Image1.Picture.Assign(nil);
  end;
  Form33.spSkinPanel1.Repaint;
end;

procedure UpdateGenreChoiceList;
var
  i, t: integer;
begin
  Form33.genrechoices.Items.Clear;
  form35.newsonggenre.Items.Clear;

  for t := 0 to genredata.Count - 1 do
  begin
    for i := 0 to genredata.Genre[t].Count - 1 do
    begin
      Form33.genrechoices.Items.Add(genredata.Genre[t].Name + ' / ' +
        genredata.Genre[t].Subgenre[i].Name);
      form35.newsonggenre.Items.Add(genredata.Genre[t].Name + ' / ' +
        genredata.Genre[t].Subgenre[i].Name);
    end;
  end;
end;

procedure UpdateMemberData(memb: IXMLArtistType);
var
  t: integer;
  biotemp: string;
begin
  Form33.bandnamelabel.Caption := Playerband.Name;
  if memb.handle <> memb.FirstName then
    Form33.charname.Caption := memb.FirstName + ' "' + memb.handle + '" ' +
      memb.LastName
  else
    Form33.charname.Caption := memb.FirstName + ' ' + memb.LastName;
  Form33.primaryrole.Caption := memb.primaryrole;
  Form33.secondaryrole.Caption := memb.secondaryrole;

  if memb.birthdate <> '' then
    Form33.charage.Caption := IntToStr(CalculateAge(strtodate(memb.birthdate),
      game_date));
  Form33.chargender.Caption := memb.gender;
  biotemp := playerband.BandBiographyText;
  biotemp := StringReplace(biotemp, #10, '\n', [rfReplaceAll]);
   biotemp := StringReplace(biotemp, '\n', #13#10, [rfReplaceAll]);
 (GetFormInstance(TForm33) as TForm33).biotext.Text := biotemp;
  if memb.birthdate = '' then
    Form33.member_dob.Caption := 'Not set (BUG!)'
  else
    Form33.member_dob.Caption := memb.birthdate;
  Form33.mixing.Value := memb.mixing;
  Form33.stagepres.Value := memb.StagePresence;
  Form33.turntables.Value := memb.turntables;
  Form33.playing.Value := memb.playing;
  Form33.composing.Value := memb.composing;
  Form33.hwskil.Value := memb.Hardware;
  Form33.softwareskil.Value := memb.Software;
  Form33.businesskil.Value := memb.Business;
  Form33.vocalskil.Value := memb.Voice;
  Form33.memberbio.Text := memb.ArtistBio;
  t := CalculateRating(memb.turntables, memb.playing, memb.StagePresence,
    memb.mixing, memb.composing, memb.Hardware, memb.Software, memb.Business,
    memb.Voice);
  Form33.memberrating.Caption := genericrating2string(t) + ' (' +
    IntToStr(t) + ')';
  UpdateImage(memb);
end;

procedure RefreshPlayerHardware;
var
  t: integer;
begin
  Form33.playerhwlist.Clear;
  for t := 0 to Playerband.GearList.Hardware.Count - 1 do
  begin
    Form33.playerhwlist.Items.Add(Playerband.GearList.Hardware.HWItem[t].Title);
  end;

end;

procedure game_updateplayerdata;
var
  Cash: extended;
  contr: IXMLContractType;
  rating: integer;
  X: integer;
begin
  Cash := Playerband.Cash;
  UpdateMemberList;
  UpdateMemberData(player);

  Form33.datelabel.Caption :=
    format('%s', [DaysOfWeekEng[DayOfTheWeek(game_date) - 1]]) + ' ' +
    FormatDateTime('dd.mm.yyyy', game_date);

  Form33.location.Caption := player.City + ', ' + player.Country;
  Form33.currentgenrelabel.Caption := Playerband.BandMainGenre + ' / ' +
    Playerband.BandSubGenre;
  Form33.currentcashlabel.Caption := format('%0.0m', [Cash]);
  Form33.currentfame.Caption := 'N/A';
  Form33.insplevel.Value := player.Inspiration;
  rating := 0;

  for X := 0 to Playerband.members.Count - 1 do
  begin
    rating := rating + CalculateRating(Playerband.members.artist[X].turntables,
      Playerband.members.artist[X].playing, Playerband.members.artist[X]
      .StagePresence, Playerband.members.artist[X].mixing,
      Playerband.members.artist[X].composing,
      Playerband.members.artist[X].Hardware,
      Playerband.members.artist[X].Software,
      Playerband.members.artist[X].Business,
      Playerband.members.artist[X].Voice);

  end;
  rating := rating div Playerband.members.Count;
  Form33.bandrating.Caption := genericrating2string(rating) + ' (' +
    IntToStr(rating) + ')';

  if ArtistHasContract(Playerband.Name, gamerecordlabels) = True then
  begin
    Form33.viewcontractbtn.Enabled := True;
    Form33.endcontractbtn.Enabled := True;
    Form33.currentcontract.Caption := GetRecordContracts(Playerband.Name,
      gamerecordlabels);
    contr := GetRecordContractInLabel(Playerband.Name,
      Form33.currentcontract.Caption, gamerecordlabels);
    if strtodate(contr.Signed_since) > game_date then
      Form33.contractstatus.Caption := 'Not effective until ' +
        contr.Signed_since
    else
      Form33.contractstatus.Caption := 'Active';
    Form33.createnewrel.Enabled := True;

  end
  else
  begin
    Form33.currentcontract.Caption := 'None';
    Form33.viewcontractbtn.Enabled := False;
    Form33.endcontractbtn.Enabled := False;
    Form33.contractstatus.Caption := '';
    Form33.createnewrel.Enabled := False;
  end;
  Game_UpdateSongList;
  Game_UpdateSongsInProgressList;
  UpdateGenreChoiceList;
  UpdateUserReleases;
  RefreshDiaryList;
  Update_Livesets;
  RefreshEmailList;
  UpdateAliases;
  RefreshPlayerHardware;
  UpdateFinancialHistory;
end;

procedure TForm33.ExittomainMenu1Click(Sender: TObject);
begin
  Form33.hide;

  DeInitReleasesDatabase;

  form1.Show;
end;

procedure TForm33.spSkinButton1Click(Sender: TObject);
var
  reclabel: IXMLRecordLabelType;
  contract: IXMLContractType;
  labelname: string;
  t, val, reclabelind: integer;
begin
  form38.lblcontractstatus.Visible := True;
  form38.contractstatus.Visible := True;
  // Allow choosing of the label instead of this vitun random paska

  if ArtistHasContract(Playerband.Name, gamerecordlabels) then
  begin
    DisplayGameMessage('Yo, you already have a contract, douchebag!', '');
    exit;
  end;

  selectcomputer.SelectValues.Clear;
  for t := 0 to gamerecordlabels.Count - 1 do
  begin
    if (gamerecordlabels.RecordLabel[t].ReleasesMainGenre + ' / ' +
      gamerecordlabels.RecordLabel[t].ReleasesSubGenre = Playerband.
      BandMainGenre + ' / ' + Playerband.BandSubGenre) then
    begin
      selectcomputer.SelectValues.Add(gamerecordlabels.RecordLabel[t].Name);
    end;
  end;
  if selectcomputer.Execute('Select recordlabel', 'Select recordlabel', val)
  then
  begin
    labelname := selectcomputer.SelectValues[val];

    reclabelind := GetRecordLabelIndex(labelname, gamerecordlabels);
    reclabel := gamerecordlabels.RecordLabel[reclabelind];
    SignArtist(Playerband.Name, reclabel, gameartists, form24.detaillog.Lines,
      datetostr(game_date));
    contract := GetRecordContractInLabel(Playerband.Name, reclabel.Name,
      gamerecordlabels);
    contract.sign_Status_artist := 'Not signed';
    contract.Sign_status_label := 'Not signed';
    setcontractdetails(Playerband, contract, reclabel, True, True);
    form38.showmodal;

    if form38.modalresult = mrOk then
    begin;
      AddEntry_Player_Gets_Signed(reclabel, contract, datetostr(game_date));
      try
        addgameworldevent(game_date + 1, reclabel.Name + ' signs new artist: ' +
          contract.Text, False, EVENT_TYPE_ARTIST_SIGNED, -1,
          GetNewartistsignedtext(contract, Playerband, reclabel,
          incday(game_date, 1)));
        SendDelayedMailtoplayer(strtodate(contract.Signed_since),
          labelname + ' Management', reclabel.Contact,
          reclabel.Name + ' welcomes new artist!',
          'This is a reminder that as of today, your contract is in effect so you can start submitting your releases to us for review so we can decide what to do with them.');
        SendDelayedMailtoplayer(incday(game_date, 1), labelname + ' Management',
          reclabel.Contact, 'Thank you for signing a contract with us',
          'Thanks for your interest in our label. We shall be in contact with you later.');
      except
        on e: Exception do
        begin
          debug('VITTU HOMO PERSE ERROR!');
          debug('Contract perse: ' + contract.Signed_since);
        end;
      end;
      reclabel := nil;
      contract := nil;
      game_updateplayerdata;
    end
    else
    begin
      reclabel.SignedArtists.Delete(GetContractIndex(Playerband.Name,
        reclabel));
      AddEntry_Player_Rejects_Contract(reclabel, contract,
        datetostr(game_date));
      game_updateplayerdata;
      reclabel := nil;
      contract := nil;
    end;
  end;

end;

procedure TForm33.diarydaylistListBoxClick(Sender: TObject);
var
  t: integer;
  theday: IXMLDayType;
begin
  theday := finddiarydate(returnfirststringfrompath(diarydaylist.Items
    [diarydaylist.ItemIndex]));

  diaryentries.Clear;
  for t := 0 to theday.Count - 1 do
  begin
    Form33.diaryentries.Lines.Add(stringreplace(theday.Entry[t], #10, #13#10,
      [rfReplaceAll]));
    Form33.diaryentries.Lines.Add('');
  end;
  theday := nil;
end;

procedure TForm33.spSkinButton2Click(Sender: TObject);
var
  save: integer;
begin
  spSkinTextDialog1.Lines.Clear;
  if spSkinTextDialog1.Execute then
  begin
    add_diary_entry(datetostr(game_date), spSkinTextDialog1.Lines.Text);
    save := diarydaylist.ItemIndex;
    RefreshDiaryList;

    diarydaylist.ItemIndex := save;
    diarydaylistListBoxClick(nil);
  end;

end;

procedure TForm33.spSkinButton4Click(Sender: TObject);
var
  basesong: IXMLSongtype;
  ind, d: integer;
begin
  songcreator_updatehardwarelist;
  form35.newsongname.Text := '';
  form35.newsongusealias.Checked := False;
  form35.newsongalias.Text := '';

  // insert screen for specifying song details here
  form35.newsonggenre.ItemIndex := form35.newsonggenre.Items.IndexOf
    (Playerband.BandMainGenre + ' / ' + Playerband.BandSubGenre);
  form35.newsongattribs.Clear;
  UpdateAttribList;
  UpdateMembrlist;
  ind := form35.songwriters.Items.IndexOf(player.FirstName + ' ' +
    player.LastName);
  form35.songwriters.Checked[ind] := True;

  form35.showmodal;

  // ------------

  if form35.modalresult = mrOk then
  begin
    basesong := gamesongs.Add;

    basesong := XMLGenerateNewTrack(gameartists, False, form35.newsongname.Text,
      Playerband.Name, form35.newsongversion.Text, '', form35.newsonggenre.Text,
      form35.newsongalias.Text, '', gamesongs);
    basesong.DisplayedArtist := basesong.artist;
    basesong.SongUsesAlias := form35.newsongusealias.Checked;
    if basesong.SongUsesAlias = True then
    begin
      basesong.DisplayedArtist := basesong.songalias;
      basesong.songalias := form35.newsongalias.Text;
    end;
    basesong.ComposeYear := yearof(game_date);
    basesong.progress := 0;
    basesong.status := 'Composing';
    basesong.SongQuality := 0;
    basesong.RecordQuality := 0;
    basesong.Variation := 0;
    basesong.VocalQuality := 0;
    basesong.Originality := 0;
    basesong.songwriters.Clear;
    for d := 0 to form35.newsongattribs.Items.Count - 1 do
    begin
      basesong.SongAttributes.Add(form35.newsongattribs.Items[d]);
    end;

    for d := 0 to form35.hwlist.Items.Count - 1 do
    begin
      if form35.hwlist.Checked[d] = True then
        basesong.GearUsed.Add(form35.hwlist.Items[d]);
    end;

    for d := 0 to form35.songwriters.Items.Count - 1 do
    begin
      if form35.songwriters.Checked[d] = True then
        basesong.songwriters.Add(form35.songwriters.Items[d]);
    end;

    basesong.SongUID := GenerateUniqueID;
    debug('new song UID: ' + basesong.SongUID);
    basesong.Melody := 0;
    // length also increases as the song progresses
    basesong.Length := 0;
    game_updateplayerdata;
    UpdateSongCache(gamesongs);
    basesong := nil;
  end;

end;

procedure TForm33.SaveGame1Click(Sender: TObject);
var
  t: integer;
begin
  listslots(form34.spSkinListBox1.Items, XMLManager.savegameinfoXML);
  for t := form34.spSkinListBox1.Items.Count to 10 do
    form34.spSkinListBox1.Items.Add(IntToStr(t + 1) + ' [FREE SLOT]');
  DeInitReleasesDatabase;
  form34.showmodal;
  if form34.modalresult = mrOk then
  begin
    delayedsoundcnt := 0;
    playsound('.\Data\Sound\SFX\Speech_SavingGame.mp3');
    SaveGame(form34.spSkinListBox1.ItemIndex, form34.savename.Text,
      Playerband.Name, player.FirstName + ' ' + player.LastName,
      Playerband.Cash, datetostr(game_date), XMLManager.GameRecordLabelsXML,
      XMLManager.gamereleasesxml, XMLManager.GameSongsXML, XMLManager.GameArtistsXML,
      XMLManager.savegameinfoXML, XMLManager.GamePlayerDiaryXML, XMLManager.GamePlayerEmailXML,
      XMLManager.gamemusicshopsXML, XMLManager.GameSceneReleasesXML,
      XMLManager.GameSceneGroupsXML, XMLManager.GameLivesetsXML);
    delayedplayback('.\Data\Sound\SFX\Speech_GameSaved.mp3', 250);
    playsoundqueue;

  end;

end;

procedure TForm33.songlistListBoxClick(Sender: TObject);
var
  overallquality: integer;
  songwriterlist: string;
  d: integer;
  sind: integer;
begin
  if songlist.ItemIndex = -1 then
    exit;
  sind := FindTrackByUid(playersonguidlist[songlist.ItemIndex], gamesongs,
    gamesongs.Count, 0);
  if sind <> -1 then
  begin

    sel_song := gamesongs.song[sind];
    songname.Caption := sel_song.Name;
    songgenre.Caption := sel_song.Genre + ' / ' + sel_song.Subgenre;
    songdur.Caption := FormatDuration(sel_song.Length);
    songbpm.Caption := IntToStr(sel_song.bpm);
    overallquality := (sel_song.SongQuality + sel_song.Originality +
      sel_song.Melody + sel_song.Variation + sel_song.RecordQuality) div 5;
    quality.Caption := genericrating2string(overallquality) + ' (' +
      IntToStr(overallquality) + ')';
    songqual.Value := sel_song.SongQuality;
    sndqual.Value := sel_song.RecordQuality;
    sndvar.Value := sel_song.Variation;
    if sel_song.RemixFlag = True then
    begin
      isremix.Caption := 'Yes, remixed by ' + sel_song.Remixer;
      remixtitle.Caption := sel_song.VersionName;
    end
    else
    begin
      isremix.Caption := 'No';
    end;

    songwriterlist := '';
    for d := 0 to sel_song.songwriters.Count - 1 do
    begin
      songwriterlist := songwriterlist + sel_song.songwriters.SongWriter[d];
      if d < sel_song.songwriters.Count - 2 then
        songwriterlist := songwriterlist + ', '
      else if d = sel_song.songwriters.Count - 2 then
        songwriterlist := songwriterlist + ' & ';
    end;

    writtenby.Caption := songwriterlist;
    sndmelodyqual.Value := sel_song.Melody;
    sndorig.Value := sel_song.Originality;
    sngprogress.Value := sel_song.progress;
    status.Caption := sel_song.status;

  end;
end;

procedure TForm33.spSkinButton5Click(Sender: TObject);
begin
  CreateBiography(Playerband, gamesongs, gamereleases, gamerecordlabels,
    gameartists);
end;

procedure TForm33.spSkinButton6Click(Sender: TObject);
begin
  Playerband.BandMainGenre := returnfirststringfrompath(genrechoices.Text);
  Playerband.BandSubGenre := returnsecondstringfrompath(genrechoices.Text);

  game_updateplayerdata;
end;

procedure TForm33.songlistListBoxMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: integer);
begin
  if songlist.ItemAtPos(Point(X, Y), True) = -1 then
  begin
    songname.Caption := '';
    songgenre.Caption := '';
    songdur.Caption := '';
    songbpm.Caption := '';
    quality.Caption := '';
    songqual.Value := 0;
    sndqual.Value := 0;
    sndvar.Value := 0;
    sndmelodyqual.Value := 0;
    sndorig.Value := 0;
    songlist.ItemIndex := -1;
    sngprogress.Value := 0;
  end;

end;

procedure TForm33.unfinishedlistListBoxClick(Sender: TObject);
var
  songwriterlist: string;
  overallquality: integer;
  d, sind: integer;
begin
  if unfinishedlist.ItemIndex = -1 then
    exit;
  debug('Song UID == ' + unfinisheduidlist[unfinishedlist.ItemIndex]);
  sind := FindTrackByUid(unfinisheduidlist[unfinishedlist.ItemIndex], gamesongs,
    gamesongs.Count, 0);
  if sind <> -1 then
  begin

    sel_song := gamesongs.song[sind];
    songname.Caption := sel_song.Name;
    songgenre.Caption := sel_song.Genre + ' / ' + sel_song.Subgenre;
    songdur.Caption := '--';
    songbpm.Caption := '--';
    overallquality := (sel_song.SongQuality + sel_song.Originality +
      sel_song.Melody + sel_song.Variation + sel_song.RecordQuality) div 5;
    quality.Caption := genericrating2string(overallquality) + ' (' +
      IntToStr(overallquality) + ')';
    songqual.Value := sel_song.SongQuality;

    songwriterlist := '';
    for d := 0 to sel_song.songwriters.Count - 1 do
    begin
      songwriterlist := songwriterlist + sel_song.songwriters.SongWriter[d];
      if d < sel_song.songwriters.Count - 2 then
        songwriterlist := songwriterlist + ', '
      else if d = sel_song.songwriters.Count - 2 then
        songwriterlist := songwriterlist + ' & ';
    end;

    writtenby.Caption := songwriterlist;

    sndqual.Value := sel_song.RecordQuality;
    sndvar.Value := sel_song.Variation;
    sndmelodyqual.Value := sel_song.Melody;
    sndorig.Value := sel_song.Originality;
    sngprogress.Value := sel_song.progress;
    status.Caption := sel_song.status;
    if sel_song.progress = 100 then
    begin
      finishsongbtn.Enabled := True;
      startoverbtn.Enabled := True;
    end
    else
    begin
      finishsongbtn.Enabled := False;
      startoverbtn.Enabled := True;
    end;

  end;

end;

procedure TForm33.unfinishedlistListBoxMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: integer);
begin
  if unfinishedlist.ItemAtPos(Point(X, Y), True) = -1 then
  begin
    songname.Caption := '';
    songgenre.Caption := '';
    songdur.Caption := '';
    songbpm.Caption := '';
    quality.Caption := '';
    songqual.Value := 0;
    sndqual.Value := 0;
    sndvar.Value := 0;
    sndmelodyqual.Value := 0;
    sndorig.Value := 0;
    unfinishedlist.ItemIndex := -1;
    finishsongbtn.Enabled := False;
  end;

end;

procedure DoReleaseSalesPass(date: TDateTime);
var
  i, z, relstocalc: integer;
  sales_this_time: integer;
  taskresult: boolean;

begin
  debug('----(Release Sales pass)----');

  rellistrecent := getreleaseslistrecent(date);

  if rellistrecent.Count > 0 then
  begin
    debug('rel list size: ' + IntToStr(rellistrecent.Count));
    relstocalc := random(70);
    for i := 0 to relstocalc do
    begin
      CalculateReleaseSaleRecent(date, rellistrecent)
    end;
    debug('Sales calc done');
  end;

  rellistold := getreleaseslistold(date);
  if rellistold.Count > 0 then
  begin
    relstocalc := 1 + random(65);
    for i := 0 to relstocalc do
    begin
      CalculateReleaseSaleOld(date, rellistold);
    end;

  end;

  TThread.Synchronize(nil, procedure
    begin
      form24.UpdateCaption('Release sales calculation (player)');
    end);

  CalculateReleaseSalePlayer(date);
  // taskresult := ;
  debug('----(END OF RELEASE SALES)----');
  rellistold.free;
  rellistrecent.free;
end;

procedure PerformSimulationPass(numdays: integer);
var
  Y, z, i, passcount: integer;
  simulation_task: ITask;
  Count: integer;
begin

  TThread.Synchronize(nil, procedure
    begin
      form24.detailsbutton.Caption := 'Close';
      application.ProcessMessages;
    end);

  for Y := 0 to numdays - 1 do
  begin

    debug('Pass ' + IntToStr(Y));

    // Move all code to a PerformSimulationPass function which allows to specify how many days to simulate

    // Temporary!!!! Ending day just simulates stuff but later should be added a little screen to
    // choose how many days to skip etc skippdai

    game_date := incday(game_date, 1);
    TThread.Synchronize(nil, procedure
      begin
        form24.LogMessage('Processing: ' + datetostr(game_date) + ' DayOfTheWeek: '
          + IntToStr(DayOfWeek(game_date)) + ' WEEK #' +
          IntToStr(WeekOf(game_date)));
      end);

    TThread.Synchronize(nil, procedure
      begin
        form24.UpdateCaption('Simulating: Song progress...');
      end);
    simulatenewlabels(datetostr(game_date));
    SimulatePlayerSongProgress;
    CheckPredefinedReleases(datetostr(game_date));
    SimulateMixesAndLivesets(game_date);
    processunreleasedtrackstolabel(game_date);
    CheckLabelSchedules(datetostr(game_date));

    CheckRecordLabelPredefinedReleases(datetostr(game_date));

    TThread.Synchronize(nil, procedure
      begin
        form24.UpdateCaption('Simulating: New releases...');
      end);
    SimulateNewReleases(datetostr(game_date));
    generateunreleasedtracks(game_date);
    ProcessAIScriptSimulations;
    TThread.Synchronize(nil, procedure
      begin
        form24.UpdateCaption('Simulating: New artists...');
      end);
    simulatenewlabelartists(datetostr(game_date));
    addnewartists(datetostr(game_date));
    TThread.Synchronize(nil, procedure
      begin
        form24.UpdateCaption('Simulating: New music shops...');
      end);
    simulatenewmusicshops(datetostr(game_date));
    PerformSceneSimulation(game_date);

    // Release sales should be random each day
    // select a random shop and a random release
    // and pump up the release sales

    if DaysOfWeekEng[DayOfTheWeek(game_date) - 1] = 'Sunday' then
    begin
      // Debug('Sunday, adding event for weekly charts!');
      // AddGameWorldEvent(IncDay(game_date), '', False, EVENT_TYPE_WEEKLY_CHARTS,
      // -1, '');
      // debug('It''s monday -> let''s calculate some sales');
      // calculateuserreleasesales(game_date);
      // form24.updatecaption('Simulating: Release sales (World)');
      // CalculateAllReleaseSales(game_date);
    end;
    debug('ReleaseSalesPass');
    DoReleaseSalesPass(game_date);
    passcount := 1 + random(15);
    TThread.Synchronize(nil, procedure
      begin
        form24.SetMax(passcount);
        form24.UpdateProgress(0);
      end);
    for i := 0 to passcount - 1 do
    begin
      debug('MakeRandomNews(' + IntToStr(i + 1) + ' / ' +
        IntToStr(passcount) + ')');

      TThread.Synchronize(nil, procedure
        begin
          form24.UpdateCaption('Simulating: Miscellaneous activity (' +
            IntToStr(passcount) + ' passes)');
        end);
      makerandomnews;
    end;

    CheckForDigitalReRelease(game_date);

    TThread.Synchronize(nil, procedure
      begin
        form24.UpdateCaption('Simulating: Checking e-mail...');
      end);
    checkdelayedmailevents(game_date);
    TThread.Synchronize(nil, procedure
      begin
        form24.UpdateCaption('Simulating: World events...');
      end);
    ProcessWorldEventVisibility(game_date);

    // if DayOfWeek(game_date) = 1

    TThread.Synchronize(nil, procedure
      begin
        form24.UpdateCaption('Simulating: Done!');
      end);

    ListWorldEvents;
    game_updateplayerdata;
  end;

  if (records_ordered = True) and (game_date = records_arrival) then
  begin
    debug('Records ordered!');
    if physicalslist = nil then
    begin
      debug('Vittu saatana physicals list is nil!');
    end;
    DisplayGameMessage('Your music order from ' + lastshop +
      ' has arrived. Records bought: ' + #13#10 + physicalslist.Text);
    for z := 0 to playerrecordcol.rec_cnt - 1 do
    begin
      if playerrecordcol.releases[z].physicalcopyarrivaldate <> 0 then
      begin
        debug('Physical copy: ' + playerrecordcol.releases[z].release_code +
          ', ' + playerrecordcol.releases[z].format);
        playerrecordcol.releases[z].physicalcopyarrived := True;
      end;

    end;
    RefreshPlayerCollection;
    records_ordered := False;
    records_arrival := 0;
    physicalslist.Clear;
  end;

  if CheckNewMails(Count) = True then
  begin
    playsound(extractfiledir(ParamStr(0)) +
      '\Data\Sound\sfx\Speech_YouHave.mp3');
    delayedsoundcnt := 0;
    delayedplayback(extractfiledir(ParamStr(0)) + '\Data\Sound\SFX\' +
      IntToStr(Count) + '.mp3', 500);

    if Count = 1 then
      delayedplayback(extractfiledir(ParamStr(0)) +
        '\Data\Sound\SFX\Speech_NewMessage.mp3', 800)
    else
      delayedplayback(extractfiledir(ParamStr(0)) +
        '\Data\Sound\SFX\Speech_NewMessages.mp3', 800);
    playsoundqueue;
    form24.detailsbutton.Caption := 'Show details';
    DisplayGameMessageAutoSize('You have ' + IntToStr(Count) +
      ' new message(s).');
  end;

end;

procedure RunSimulationTask(numdays: integer);
begin
  TTask.Run(
    procedure
    begin
      TThread.Synchronize(nil,
        procedure
        begin
          form24.DisplayWaitScreen('Simulating...', True, True, True);
        end);
     // sqlite3_exec_fast(DB, 'BEGIN TRANSACTION');
     // PerformSimulationPass(numdays);
    //  sqlite3_exec_fast(DB, 'COMMIT');
      TThread.Synchronize(nil,
        procedure
        begin
          form24.HideWaitScreen;
        end);
    end);
end;

procedure TForm33.endturnbtnClick(Sender: TObject);
begin
  RunSimulationTask(1);
end;

procedure TForm33.finishsongbtnClick(Sender: TObject);
var
  len, bpm: integer;
  Genre, Subgenre: integer;
begin
  Genre := GetGenreIndex(sel_song.Genre);
  Subgenre := GetSubGenreIndex(sel_song.Subgenre, Genre);

  GenerateSongStatsFromGenre(Genre, Subgenre, len, bpm);
  sel_song.bpm := bpm;
  sel_song.Length := len;

  sel_song.status := 'Completed';
  game_updateplayerdata;
  finishsongbtn.Enabled := False;
end;

procedure TForm33.biotextKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  Playerband.BandBiographyText := biotext.Text;
end;

procedure TForm33.Scrapsong1Click(Sender: TObject);
var
  t: integer;
begin
  if songlist.ItemIndex = -1 then
    exit;
  t := FindTrackByUid(playersonguidlist[songlist.ItemIndex], gamesongs,
    gamesongs.Count - 1);
  if t <> -1 then
  begin
    gamesongs.song[t].status := 'Deleted';
    gamesongs.song[t].progress := 0;
    Game_UpdateSongList;
  end
  else
    helptextlabel.Lines.Text := 'ERROR! CAN NOT FIND "' + songlist.Items
      [songlist.ItemIndex] + '"';

end;

procedure TForm33.createaliasbtnClick(Sender: TObject);
var
  new_alias: IXMLAliasType;
begin
  new_alias := Playerband.Alt_Aliases.Add;
  new_alias.Diff_genre := False;
  new_alias.Text := spSkinInputDialog1.InputBox('New Alias',
    'Enter a name for new alias:', '');
  game_updateplayerdata;
end;

procedure TForm33.spSkinButton8Click(Sender: TObject);
begin
  form24.DisplayWaitScreen('Loading images', False, False, False);

  path := 'GFX\Photos\' + curmember.gender;
  if curmember.gender = 'male' then
    BuildList(photolist, path + '\MALEIMG*.jpg')
  else if curmember.gender = 'female' then
    BuildList(photolist, path + '\FEMIMG*.jpg');
  application.ProcessMessages;
  ListImages(photolist, True);
  form24.HideWaitScreen;
  form36.showmodal;
  if form36.modalresult = mrOk then
  begin
    curmember.MemberPhoto := form36.chosenimage.Caption;
    UpdateImage(curmember);
  end;
end;

function GetContractIndex(s: string; thelabel: IXMLRecordLabelType): integer;
var
  z: integer;
begin
  Result := -1;
  for z := 0 to thelabel.SignedArtists.Count - 1 do
  begin
    if thelabel.SignedArtists.contract[z].Text = s then
    begin
      Result := z;
      exit;
    end;
  end;
end;

procedure TForm33.endcontractbtnClick(Sender: TObject);
var
  ind: integer;
  thelabel: IXMLRecordLabelType;
begin
  ind := GetRecordLabelIndex(currentcontract.Caption, gamerecordlabels);
  if ind <> -1 then
  begin
    thelabel := gamerecordlabels.RecordLabel[ind];
    thelabel.SignedArtists.Delete(GetContractIndex(Playerband.Name, thelabel));
    game_updateplayerdata;
  end;

end;

procedure TForm33.delmsgbtnClick(Sender: TObject);
begin
  gameplayermail.Message.Delete(emaillist.ItemIndex);
  RefreshEmailList;
end;

procedure TForm33.epre(Sender: TObject);
var
  s: integer;
  temp: string;
  Lines: TStrings;
begin
  if headlineslist.ItemIndex = -1 then
  begin
    helptextlabel.Lines.Text := 'vittu homo index -1!';
    exit;
  end;
  s := GetEventindex(headlineslist.Items[headlineslist.ItemIndex]);
  if s <> -1 then
  begin
    Lines := TStringList.Create;
    Lines.LoadFromFile(gamepath +
      '\Data\HTMLPages\Templates\worldnews_viewer\template\index.html');
    temp := GlobalGameEventManager.Events[s].event_text;
    temp := stringreplace(temp, '<br />', '', [rfReplaceAll]);
    temp := stringreplace(temp, #13#10, '<br>', [rfReplaceAll]);
    temp := stringreplace(temp, '�', '&euro;', [rfReplaceAll]);

    Lines.Text := stringreplace(Lines.Text, '%postdate%',
      format('%d %s %d', [dayof(GlobalGameEventManager.Events[s].event_date),
      MonthsEng[monthof(GlobalGameEventManager.Events[s].event_date) - 1],
      yearof(GlobalGameEventManager.Events[s].event_date)]), [rfReplaceAll]);
    Lines.Text := stringreplace(Lines.Text, '%newspost%',
      GlobalGameEventManager.Events[s].event_title, [rfReplaceAll]);
    Lines.Text := stringreplace(Lines.Text, '%storypost%', temp,
      [rfReplaceAll]);
    Lines.Text := stringreplace(Lines.Text, '�', '&auml;', [rfReplaceAll]);
    Lines.Text := stringreplace(Lines.Text, '�', '&ouml;', [rfReplaceAll]);
    Lines.Text := stringreplace(Lines.Text, '�', '&aring;', [rfReplaceAll]);
    Lines.Text := stringreplace(Lines.Text, '�', '&Aring;', [rfReplaceAll]);
    Lines.Text := stringreplace(Lines.Text, '�', '&Auml;', [rfReplaceAll]);
    Lines.Text := stringreplace(Lines.Text, '�', '&Ouml;', [rfReplaceAll]);
    Lines.Text := stringreplace(Lines.Text, '�', '&Uuml;', [rfReplaceAll]);
    Lines.Text := stringreplace(Lines.Text, '�', '&uuml;', [rfReplaceAll]);
    Lines.savetofile(gamepath +
      '\Data\HTMLPages\Templates\worldnews_viewer\NewsPost.html');
    WebBrowser1.Navigate(gamepath +
      '\Data\HTMLPages\Templates\worldnews_viewer\NewsPost.html');
    // newsitemdetails.Clear;
    // newsitemdetails.Lines.add(GlobalGameEventManager.Events[s].event_text);
    Lines.free;
  end;

end;

procedure TForm33.memblistClick(Sender: TObject);
begin

  curmember := Playerband.members.artist[memblist.ItemIndex];
  UpdateMemberData(curmember);
  UpdateImage(curmember);
end;

procedure TForm33.spSkinButton3Click(Sender: TObject);
var
  s: IXMLArtistType;
begin
  UpdateUnsignedBands;
  form37.showmodal;
  if form37.modalresult = mrOk then
  begin
    s := Playerband.members.Add;
    s.FirstName := selmember.FirstName;
    s.LastName := selmember.LastName;
    s.BirthYear := selmember.BirthYear;
    s.ArtistBio := selmember.ArtistBio;
    s.MemberPhoto := selmember.MemberPhoto;
    s.MemberJoinYear := selmember.MemberJoinYear;
    s.handle := selmember.handle;
    s.gender := selmember.gender;
    s.Country := selmember.Country;
    s.City := selmember.City;
    s.Email := selmember.Email;
    s.FavouriteGenre := selmember.FavouriteGenre;
    s.primaryrole := selmember.primaryrole;
    s.secondaryrole := selmember.secondaryrole;
    s.turntables := selmember.turntables;
    s.playing := selmember.playing;
    s.StagePresence := selmember.StagePresence;
    s.Hardware := selmember.Hardware;
    s.Software := selmember.Software;
    s.composing := selmember.composing;
    s.mixing := selmember.mixing;
    s.Voice := selmember.Voice;
    s.Business := selmember.Business;
    game_updateplayerdata;
    UpdateMemberList;
  end;

end;

procedure TForm33.memberbioKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  curmember.ArtistBio := memberbio.Text;
end;

procedure TForm33.viewcontractbtnClick(Sender: TObject);
var
  ind: integer;
  reclabel: IXMLRecordLabelType;
  contract: IXMLContractType;
begin
  contract := GetRecordContractInLabel(Playerband.Name, currentcontract.Caption,
    gamerecordlabels);
  ind := GetRecordLabelIndex(currentcontract.Caption, gamerecordlabels);
  if ind <> -1 then
  begin
    reclabel := gamerecordlabels.RecordLabel[ind];
    setcontractdetails(Playerband, contract, reclabel, True, False);
    form38.contractstatus.Visible := True;
    form38.lblcontractstatus.Visible := True;
    form38.showmodal;
  end
  else
  begin
    DisplayGameMessageAutoSize
      ('Error: can''t find the record label. THIS IS NOT SUPPOSED TO HAPPEN! REPORT BUG PLZ');
  end;

end;

procedure TForm33.Wraparoundptag1Click(Sender: TObject);
begin
biotext.SelText :=  '<p>'+biotext.SelText+'</p>';
end;

procedure TForm33.delaliasClick(Sender: TObject);
begin
  Playerband.Alt_Aliases.Delete(aliaslist.ItemIndex);
  UpdateAliases;
end;

function GetNumCopiesInStores(uid: string): integer;
var
  X, Y: integer;
begin

  Result := 0;
  for X := 0 to gamemusicshops.Count - 1 do
  begin
    for Y := 0 to gamemusicshops.Store[X].MusicStockList.Count - 1 do
    begin
      if gamemusicshops.Store[X].MusicStockList.ReleaseID[Y].Text = uid then
      begin
        Inc(Result, gamemusicshops.Store[X].MusicStockList.ReleaseID[Y]
          .PhysicalCopies);
      end;
    end;

  end;
end;

procedure TForm33.recordbagListBoxClick(Sender: TObject);
var
  bitrate, s, g: integer;
  sng: IXMLSongtype;
  totalfilesize: int64;
  sellprice: single;
  // count copies from stores
  totalcopies: integer;
  recordbagindex: integer;
begin
  if recordbag.ItemIndex <> -1 then
  begin
    recordbagindex := StrToInt(recordbaginternal[recordbag.ItemIndex]);
    therel := FindReleaseByUID(gamerecordlabels, gamereleases,
      playerrecordcol.releases[recordbagindex].release_code);
    if therel <> nil then
    begin
      if therel.usealias = True then
        rbartist.Caption := therel.ReleaseAlias + ' (' + therel.artist + ')'
      else
        rbartist.Caption := therel.artist;
      if therel.VariousArtists = True then
        rbartist.Caption := 'Various Artists';
      rbtitle.Caption := therel.Title;
      rbformat.Caption := therel.format + ' - ' + therel.FormatSubtype;
      rbreldesc.Text := therel.LabelHypeText;
      rbreldesc.Text := stringreplace(rbreldesc.Text, #10, #13#10,
        [rfReplaceAll]);
      boughtprice.Caption :=
        floattostr(playerrecordcol.releases[recordbagindex].price);
      rbcatalog.Caption := GetCatalogNo(therel, gamerecordlabels);
      rbbuydate.Caption := datetostr(playerrecordcol.releases[recordbagindex]
        .boughtdate);
      if therel.UseSubLabel = True then
        rblabel.Caption := therel.SubLabelName
      else

        rblabel.Caption := therel.RecordLabel;
      boughtprice.Caption :=
        format('%0.2m', [playerrecordcol.releases[recordbagindex].price]);
      rbbought.Caption := playerrecordcol.releases[recordbagindex].Store;
      if therel.format <> 'Digital' then
      begin
        sellrecord.Enabled := True;
        if therel.format = 'CD' then
          relfmt.Caption := 'CD Audio'
        else if therel.format = 'Vinyl' then
          relfmt.Caption := 'Analog audio';
        rbfilesiz.Caption := 'N/A (Not a digital release)';
        condition.Caption := IntToStr(playerrecordcol.releases[recordbagindex]
          .condition);
      end
      else
      begin
        totalfilesize := 0;
        sellrecord.Enabled := False;
        for s := 0 to therel.Tracklist.Count - 1 do
          for g := 0 to therel.Tracklist.Disc[s].Count - 1 do
          begin
            sng := GetSongFromRelease(therel, therel.Tracklist.Disc[s].Track[g],
              gamesongs);
            totalfilesize := totalfilesize + compresscbr(sng.Length,
              playerrecordcol.releases[recordbagindex].bitrate,
              playerrecordcol.releases[recordbagindex].format, bitrate);
          end;

        relfmt.Caption := IntToStr(playerrecordcol.releases[recordbagindex]
          .bitrate) + 'kbps ' + playerrecordcol.releases[recordbagindex].format;
        rbfilesiz.Caption := FmtFileSize(totalfilesize);
        condition.Caption := '--';
      end;

      if therel.format <> 'Digital' then
      begin
        debug('Estimating sell value...');
        debug('Available copies:   ' + IntToStr(therel.CopiesAvailable));
        debug('Total copies made:  ' + IntToStr(therel.CopiesMade));
        totalcopies := GetNumCopiesInStores(therel.releaseuid);
        debug('Copies in stores:   ' + IntToStr(totalcopies));
        debug('Copies sold:        ' + IntToStr(therel.CopiesSold));
        totalcopies := totalcopies + therel.CopiesAvailable;
        debug('Copies in total:    ' + IntToStr(totalcopies));
        sellprice := playerrecordcol.releases[recordbagindex].price;
        if (totalcopies < 50000) and (totalcopies >= 10000) then
        begin
          sellprice := sellprice * 0.50;
        end
        else if (totalcopies < 10000) and (totalcopies >= 5000) then
        begin
          sellprice := sellprice * 0.80;
        end
        else if (totalcopies < 5000) and (totalcopies >= 2500) then
        begin
          sellprice := sellprice * 1.35;
        end
        else if (totalcopies < 2500) and (totalcopies >= 1000) then
        begin
          sellprice := sellprice * 1.45;
        end
        else if (totalcopies < 1000) and (totalcopies >= 500) then
        begin
          sellprice := sellprice * 1.75;
        end
        else if (totalcopies < 500) and (totalcopies >= 250) then
        begin
          sellprice := sellprice * 2.00;
        end
        else if (totalcopies < 250) and (totalcopies >= 100) then
        begin
          sellprice := sellprice * 2.50;
        end
        else if (totalcopies < 100) and (totalcopies >= 50) then
        begin
          sellprice := sellprice * 4.50;
        end
        else if (totalcopies < 50) and (totalcopies >= 25) then
        begin
          sellprice := sellprice * 7.50;
        end
        else if (totalcopies < 25) and (totalcopies >= 10) then
        begin
          sellprice := sellprice * 15.00;
        end
        else if (totalcopies < 10) and (totalcopies > 0) then
        begin
          sellprice := sellprice * 250.00;
        end
        else if (totalcopies <= 0) then
        begin
          sellprice := sellprice * 1000.00;
        end;

        sellvalue.Caption := format('%0.2m', [sellprice]);
      end;

      //rbtracklist.Items.Text := PlainTextTrackList(therel, gamesongs);
    end;
  end;

end;

function Findnamegroup(Genre: string): IXMLSongnamegrouptype;
var
  t: integer;
begin
  for t := 0 to thesongnames.Count - 1 do
  begin
    if Genre = thesongnames.SongNameGroup[t].Genre then
    begin
      Result := thesongnames.SongNameGroup[t];
      exit;
    end;

  end;

end;

procedure TForm33.spSkinButton9Click(Sender: TObject);
var
  snggroup: IXMLSongnamegrouptype;
  detlist: string;
  curgenreused: integer;
  totalnames, used, z, f, t: integer;
begin
  form24.DisplayWaitScreen('Calculating stats... ', True, True, True);
  totalnames := 0;
  detlist := '';
  for z := 0 to GameData_Songnamecnt - 1 do
  begin
    form24.SetMax(GameData_Songnames[z].namecnt);
    curgenreused := 0;
    for f := 0 to GameData_Songnames[z].namecnt - 1 do
    begin
      form24.UpdateProgress(f);

      form24.UpdateCaption('Genre ' + GameData_Songnames[z].Genre + ' ' +
        IntToStr(f) + ' / ' + IntToStr(GameData_Songnames[z].namecnt));
      if SongNameExistsex(GameData_Songnames[z].names[f], gamesongs) then
      begin
        Inc(curgenreused);
        Inc(used);
      end;
      application.ProcessMessages;
      Inc(totalnames);
    end;
    detlist := detlist + GameData_Songnames[z].Genre + ': ' +
      IntToStr(curgenreused) + '/' +
      IntToStr(GameData_Songnames[z].namecnt) + #13#10;
    form24.LogMessage('genre ' + GameData_Songnames[z].Genre + ' has ' +
      IntToStr(curgenreused) + '/' + IntToStr(GameData_Songnames[z].namecnt) +
      ' song names in use.');

  end;

  switchtoregulartext;
  form24.HideWaitScreen;
  DisplayGameMessage('Game debug stats: ' + #13#10 + ' song names used ' +
    IntToStr(used) + ' out of ' + IntToStr(totalnames) + #13#10#13#10 +
    'detailed list' + #13#10 + detlist);
end;

procedure TForm33.connspeedlistClick(Sender: TObject);
begin
(*
  1Mbit
2Mbit
4Mbit
8Mbit
24Mbit
100Mbit
1000Mbit
10000Mbit

*)
case connspeedlist.itemindex of
  0:
  begin
   netspeed := 1024;
  end;
  1:
  begin
   netspeed := 2048;

  end;
  2:
  begin
       netspeed := 4096;

  end;
  3:
  begin
    netspeed := 8192;

  end;
  4:
  begin
     netspeed := 24000;

  end;
  5:
  begin
     netspeed := 100000;

  end;
  6:
  begin
     netspeed := 1000000;

  end;
  7:
  begin
     netspeed := 10000000;

  end;

end;
end;

procedure TForm33.createnewdemoClick(Sender: TObject);
var
  newdata, z, X, labelind: integer;
  reldate: TDateTime;
  thenewdisc: IXMLDiscType;
  remix_max, playerskill, remixcnt: integer;
  thenewtrack: IXMLTrackType;
  newrel: IXMLReleaseType;
begin
  InitSongList;
  UpdateRecordLabels;
  RL_UpdateAliases;
  RL_UpdateAvailSongs;
  form41.spSkinTextLabel1.Visible := True;

  form41.spSkinTextLabel1.Lines.Text := GetStaticTextString(gamehelptext,
    'HELP_TEXT_NEWRELEASE_UNSIGNED');
  // form41.spSkinTextLabel1.Lines.Text := StringReplace(form41.spSkinTextLabel1.Lines.Text, #10,'\n',[rfReplaceAll]);
  // form41.spSkinTextLabel1.Lines.Text := StringReplace(form41.spSkinTextLabel1.Lines.Text, '\n',#13+#10,[rfReplaceAll]);
  form41.Flagforremixing1.Enabled := False;
  form41.showmodal;
  if form41.modalresult = mrOk then
  begin
    (*
      copy & paste the code from Create New Release!
    *)

    newrel := gamereleases.Add;
    newrel.CDrFlag := True;
    newrel.usealias := form41.usealias.Checked;
    if newrel.usealias = True then
      newrel.ReleaseAlias := form41.aliaslist.Text;

    newrel.artist := Playerband.Name;
    newrel.Title := form41.releasename.Text;

    labelind := GetRecordLabelIndex(form41.reclabellst.Text, gamerecordlabels);
    newrel.demotarget := gamerecordlabels.RecordLabel[labelind].Name;

    newrel.format := returnfirststringfrompath(form41.spSkinRadioGroup1.Items
      [form41.spSkinRadioGroup1.ItemIndex]);
    newrel.FormatSubtype := returnsecondstringfrompath
      (form41.spSkinRadioGroup1.Items[form41.spSkinRadioGroup1.ItemIndex]);
    newrel.VariousArtists := False;
    newrel.JointAlias := False;
    newrel.Genre := Playerband.BandMainGenre + ' / ' + Playerband.BandSubGenre;
    newrel.UseOnlyJointAlias := False;
    newrel.UseSubLabel := False;
    newrel.SongStartIndex := 0;
    newrel.SongEndIndex := gamesongs.Count;
    newrel.CopiesSold := 0;
    newrel.RetailPrice := 0;
    newrel.LabelHypeText := form41.relinfotext.Text;

    // newrel.ReleaseNumber := GetReleaseID(newrel, gamereleases,
    // gamerecordlabels);
    newrel.ReleaseStatus := 'Waiting For Label';
    reldate := incday(game_date, 2 + random(6));
    newrel.ReleaseDate := datetostr(reldate);
    newrel.IsDemo := True;
    thenewdisc := newrel.Tracklist.Add;

    for X := 0 to form41.releasesongs.Items.Count - 1 do
    begin
      thenewtrack := thenewdisc.Add;
      thenewtrack.Dynamictrack := False;
      thenewtrack.Sourcetrack := 1;
      thenewtrack.Sourcedisc := 1;
      thenewtrack.ExternalRemixSrcFlag := False;
      thenewtrack.SongUID := releasesonglist[X];
      thenewtrack.Text := returnfirststringfrompath
        (form41.releasesongs.Items[X]);
      debug('Track: ' + IntToStr(X) + ' = ' + thenewtrack.Text);
    end;
    newrel.releaseuid := GenerateUniqueID;
    UpdateReleaseCache(gamerecordlabels, gamereleases);
    UpdateUserReleases;
  end;

end;

procedure TForm33.startoverbtnClick(Sender: TObject);
begin
  sel_song.progress := 0;
  Game_UpdateSongList;
  Game_UpdateSongsInProgressList;
end;

procedure TForm33.MovetoUnfinished1Click(Sender: TObject);
var
  t: integer;
begin
  t := FindTrackByUid(playersonguidlist[songlist.ItemIndex], gamesongs,
    gamesongs.Count - 1);
  if t <> -1 then
  begin
    gamesongs.song[t].status := 'Composing';
    gamesongs.song[t].progress := 0;
    gamesongs.song[t].Originality := 0;
    gamesongs.song[t].SongQuality := 0;
    gamesongs.song[t].RecordQuality := 0;
    gamesongs.song[t].Variation := 0;
    gamesongs.song[t].VocalQuality := 0;
    gamesongs.song[t].Melody := 0;

    Game_UpdateSongList;
    Game_UpdateSongsInProgressList;
  end
  else
    helptextlabel.Lines.Text := 'ERROR! CAN NOT FIND "' + songlist.Items
      [songlist.ItemIndex] + '"';

end;

procedure TForm33.spSkinButton7Click(Sender: TObject);
var
  z, t: integer;
  cnt: integer;
  stock: boolean;
begin
  cnt := 0;
  for t := 0 to gamereleases.Count - 1 do
  begin
    if gamereleases.Release[t].ReleaseStatus = '' then
    begin
      debugimmediate('Release ' + IntToStr(t) + ': ' +
        GetReleaseTitle(gamereleases.Release[t], gamerecordlabels, False) +
        ' has null release status!');
    end;

    if gamereleases.Release[t].ReleaseStatus = 'Unreleased' then
    begin
      debugimmediate('Release ' + IntToStr(t) + ': ' +
        GetReleaseTitle(gamereleases.Release[t], gamerecordlabels, False) +
        ' to be released on ' + gamereleases.Release[t].ReleaseDate);
      if (strtodate(gamereleases.Release[t].ReleaseDate) < game_date) and
        (gamereleases.Release[t].FormatSubtype <> 'Mix') then
      begin
        debug('THIS WAS SUPPOSED TO BE RELEASED ALREADY! WTF?');
        debug('Releasing now and stocking...');
        gamereleases.Release[t].ReleaseStatus := 'Released';
        UpdateReleasestatus(gamereleases.release[t]);
        for z := 0 to gamemusicshops.Count - 1 do
        begin
          stock := CheckAndStockRelease(gamereleases.Release[t],
            gamemusicshops.Store[z]);
        end;
      end;

      Inc(cnt);
    end;

  end;
  debugimmediate(IntToStr(cnt) + ' releases upcoming.');
end;

procedure TForm33.genrefilterClick(Sender: TObject);
begin
  FilterArtistsByGenre;
end;

procedure TForm33.artistdblistListBoxClick(Sender: TObject);
var
  X, z, labelind, indX: integer;
  is_remix: boolean;
  themembers: TStrings;
  is_coproducer_or_orig: boolean;
  bandcashfloat: extended;
  last_good_rel_index, numrmx, numrel: integer;
  latest_rel: IXMLReleaseType;
begin

  indX := GetArtistIndex(artistdblist.Items[artistdblist.ItemIndex],
    gameartists);
  if indX = -1 then
  begin
    debug('Somethings FUCKED JUMALAUTA!');
    UpdateArtistCache(gameartists);
    indX := GetArtistIndex(artistdblist.Items[artistdblist.ItemIndex],
      gameartists);
    if indX <> -1 then
      debug('That did it')
    else
      debug('Stll fuckd!');
  end;

  if indX <> -1 then

  begin
    last_good_rel_index := -1;
    numrel := 0;
    artistdbnumrel.Caption := '--';
    artistdbnumrmx.Caption := '--';
    numrmx := 0;
    themembers := TStringList.Create;
    sel_band := gameartists.Band[indX];

    for X := 0 to sel_band.members.Count - 1 do
    begin
      themembers.Add(sel_band.members.artist[X].FirstName + ' ' +
        sel_band.members.artist[X].LastName);
    end;
    members.Caption := ListTStrings(themembers);
    is_remix := False;
    is_coproducer_or_orig := False;
    artistviewergenre.Caption := sel_band.BandMainGenre + ' / ' +
      sel_band.BandSubGenre;
    labelind := GetArtistLabelIndex(sel_band.Name, gamerecordlabels);
    bandcashfloat := sel_band.Cash;
    bndmoney.Caption := format('%0.2m', [bandcashfloat]);
    if labelind <> -1 then
      artistviewerrecordlabel.Caption := gamerecordlabels.RecordLabel
        [labelind].Name
    else
      artistviewerrecordlabel.Caption := 'Unsigned';

    for z := 0 to gamereleases.Count - 1 do
    begin

      if (ArtistAppearsOnRelease(sel_band, gamereleases.Release[z], gamesongs))
      then
      begin
        is_remix := True;
        is_coproducer_or_orig := False;
        last_good_rel_index := z;
        Inc(numrmx);
      end;

      if (ArtistIsCoproducerOnRelease(sel_band, gamereleases.Release[z],
        gamesongs)) or (gamereleases.Release[z].artist = sel_band.Name) then
      begin
        is_coproducer_or_orig := True;
        is_remix := False;
        last_good_rel_index := z;
        Inc(numrel);
      end;

    end;

    if last_good_rel_index <> -1 then
    begin
      latest_rel := gamereleases.Release[last_good_rel_index];
      latest_relname.Lines.Text := GetReleaseTitle(latest_rel,
        gamerecordlabels, False);
      if is_remix = True then
        latest_relname.Lines.Text := latest_relname.Lines.Text + #13#10 +
          getartistremixonrelease(sel_band, latest_rel, gamesongs);

      if is_coproducer_or_orig = True then
        latest_relname.Lines.Text := latest_relname.Lines.Text + #13#10 +
          GetArtistTrackOnRelease(sel_band, latest_rel, gamesongs);

      if latest_rel.ReleaseStatus = 'Unreleased' then
        latest_relname.Lines.Text := latest_relname.Lines.Text + #13#10 +
          '[Upcoming Release] ' + latest_rel.ReleaseDate;

    end
    else
      latest_relname.Lines.Text := 'None';
    artistdbnumrel.Caption := IntToStr(numrel);
    artistdbnumrmx.Caption := IntToStr(numrmx);

    // artistviewerrecordlabel.Caption :=
  end;

end;

procedure TForm33.spSkinButton11Click(Sender: TObject);
begin
  CreateBiography(sel_band, gamesongs, gamereleases, gamerecordlabels,
    gameartists);
end;

procedure TForm33.labelGenreFilterClick(Sender: TObject);
begin
  if filtertoggle.Checked then
    UpdateLabels(labelGenreFilter.Text)
  else
    UpdateLabels('');

end;

procedure TForm33.labeldblistListBoxClick(Sender: TObject);
var
  media, sublabellist: TStrings;
  moneyfloat: extended;
  labelrels, t, X, labelind: integer;
begin
  media := TStringList.Create;
  sublabellist := TStringList.Create;
  labelind := GetRecordLabelIndex(labeldblist.Items[labeldblist.ItemIndex],
    gamerecordlabels);
  if labelind <> -1 then
  begin
    sel_label := gamerecordlabels.RecordLabel[labelind];
    labelgenre.Caption := sel_label.ReleasesMainGenre + ' / ' +
      sel_label.ReleasesSubGenre;
    established.Caption := sel_label.FoundedDate;
    numlabelrels.Caption := '--';
    labelrels := 0;
    for X := 0 to gamereleases.Count - 1 do
    begin
      if gamereleases.Release[X].RecordLabel = sel_label.Name then
        Inc(labelrels);
    end;
    labelartists.Clear;
    for X := 0 to sel_label.SignedArtists.Count - 1 do
    begin
      labelartists.Items.Add(sel_label.SignedArtists.contract[X].Text + ' (' +
        sel_label.SignedArtists.contract[X].Signed_since + ')');
    end;
    if sel_label.LabelActive = True then
      splabelisactive.Caption := 'Active'
    else
    begin
      if (sel_label.LabelActive = False) and (sel_label.LabelDefunctDate <> '')
        and (game_date >= strtodate(sel_label.LabelDefunctDate)) then
        splabelisactive.Caption := 'Defunct as of ' + sel_label.LabelDefunctDate
      else
        splabelisactive.Caption := 'Inactive';

    end;
    numlabelrels.Caption := IntToStr(labelrels);
    moneyfloat := sel_label.Cash;
    labelmoney.Caption := format('%0.2m', [moneyfloat]);
    labelmanagers.Caption := '';

    for t := 0 to gamerecordlabels.Count - 1 do
    begin
      if gamerecordlabels.RecordLabel[t].parentLabel = sel_label.Name then

      begin
        sublabellist.Add(gamerecordlabels.RecordLabel[t].Name);
      end;

    end;
    media.Clear;
    if sel_label.ReleaseSettings.Cd = True then
      media.Add('CD');
    if (sel_label.ReleaseSettings.Digital = True) and (yearof(game_date) >= 2004)
    then
      media.Add('digital');
    if sel_label.ReleaseSettings.Vinyl = True then
      media.Add('vinyl');

    SubLabelsList.Text := listtstringsonlycommas(sublabellist);
    if sel_label.parentLabel = '' then
      parentLabel.Caption := 'None'
    else
      parentLabel.Caption := sel_label.parentLabel;

    relmediatypes.Caption := listtstringsonlycommas(media);
    for t := 0 to sel_label.labelmanagers.Count - 1 do
    begin
      labelmanagers.Caption := labelmanagers.Caption +
        sel_label.labelmanagers.Person[t];
      if t < sel_label.labelmanagers.Count - 1 then
        labelmanagers.Caption := labelmanagers.Caption + ', ';
    end;

    if sel_label.LogoImage <> '' then
      LoadImageFromVFS('GFX\RecordLabelLogos\' + sel_label.LogoImage,
        labellogo.Picture)
    else
      labellogo.Picture.Assign(nil);
  end;

end;

procedure TForm33.spSkinButton12Click(Sender: TObject);
var
  res: boolean;
begin
  //res := GenerateRecordLabelWebsite(sel_label, gamerecordlabels, gameartists,
  //  gamereleases, gamesongs, game_date);

  if res = True then
  begin
    form15.Caption := 'Web Browser';
    form15.Label1.Caption := 'Record Label Website - ' + sel_label.Name;
    form15.WebBrowser21.Navigate('file://' + gamepath + '\Data\Web\LabelSites\'
      + sel_label.LabelURL + '\index.html');
    form15.showmodal;
  end;

end;

function GetTrackIndexOnDisc(Data: string; Disc: IXMLDiscType): integer;
var
  t: integer;
begin
  Result := -1;
  for t := 0 to Disc.Count - 1 do
  begin
    if Disc.Track[t].Text = Data then
    begin
      Result := t;
      exit;
    end;
  end;

end;

procedure TForm33.createnewrelClick(Sender: TObject);
var
  newdata, z, X, labelind: integer;
  reldate: TDateTime;
  thenewdisc: IXMLDiscType;
  remix_max, playerskill, remixcnt: integer;
  thenewtrack: IXMLTrackType;
  songind: integer;
  songtemp: IXMLSongtype;
  newrel: IXMLReleaseType;
  labeldata: IXMLRecordLabelType;
begin
  InitSongList;
  UpdateRecordLabels;
  RL_UpdateAliases;
  form41.remixrequestlist.Caption := '';
  RL_UpdateAvailSongs;
  labelind := GetArtistLabelIndex(Playerband.Name, gamerecordlabels);
  form41.spSkinTextLabel1.Visible := True;
  form41.spSkinTextLabel1.Lines.Text := GetStaticTextString(gamehelptext,
    'HELP_TEXT_NEWRELEASE_SIGNED');
  // form41.spSkinTextLabel1.Lines.Text := StringReplace(form41.spSkinTextLabel1.Lines.Text, #10,'\n',[rfReplaceAll]);
  // form41.spSkinTextLabel1.Lines.Text := StringReplace(form41.spSkinTextLabel1.Lines.Text, '\n',#13+#10,[rfReplaceAll]);
  form41.spSkinTextLabel1.Lines.Text :=
    stringreplace(form41.spSkinTextLabel1.Lines.Text, '%RECORDLABEL%',
    gamerecordlabels.RecordLabel[labelind].Name, []);
  form41.relgenre.Caption := Playerband.BandMainGenre + ' / ' +
    Playerband.BandSubGenre;
  form41.relsubmitlabel.Caption := gamerecordlabels.RecordLabel[labelind].Name;
  GetLabelReleaseTypes(gamerecordlabels.RecordLabel[labelind]);
  form41.Flagforremixing1.Enabled := True;

  form41.showmodal;
  if form41.modalresult = mrOk then
  begin
    newrel := gamereleases.Add;
    newrel.CDrFlag := True;
    newrel.usealias := form41.usealias.Checked;
    if newrel.usealias = True then
      newrel.ReleaseAlias := form41.aliaslist.Text;
    newrel.NumberOfPressings := -1;
    newrel.ManufactureAmountOverride := -1;

    newrel.artist := Playerband.Name;
    newrel.Title := form41.releasename.Text;
    newrel.RecordLabel := gamerecordlabels.RecordLabel[labelind].Name;
    if form41.userecordlabel.Checked = True then
    begin
      debug('Different label used instead!');
      labelind := GetRecordLabelIndex(form41.reclabellst.Text,
        gamerecordlabels);
      newrel.RecordLabel := gamerecordlabels.RecordLabel[labelind].Name;
    end;

    labeldata := FindRecordLabel(newrel.RecordLabel, gamerecordlabels);
    newrel.format := returnfirststringfrompath(form41.spSkinRadioGroup1.Items
      [form41.spSkinRadioGroup1.ItemIndex]);
    newrel.FormatSubtype := returnsecondstringfrompath
      (form41.spSkinRadioGroup1.Items[form41.spSkinRadioGroup1.ItemIndex]);
    newrel.VariousArtists := False;
    newrel.JointAlias := False;
    newrel.Genre := Playerband.BandMainGenre + ' / ' + Playerband.BandSubGenre;
    newrel.UseOnlyJointAlias := False;
    newrel.UseSubLabel := False;
    newrel.CDrFlag := False;
    newrel.SongStartIndex := 0;
    newrel.SongEndIndex := gamesongs.Count;
    newrel.CopiesSold := 0;
    newrel.RetailPrice := 9.95;
    newrel.LabelHypeText := form41.relinfotext.Text;

    newrel.ReleaseNumber := GetReleaseID(newrel, gamereleases,
      gamerecordlabels);
    newrel.ReleaseStatus := 'Waiting For Label';
    reldate := incday(game_date, 2 + random(6));
    newrel.ReleaseDate := datetostr(reldate);
    newrel.IsDemo := False;
    thenewdisc := newrel.Tracklist.Add;
    thenewdisc.CDIsMixed := False;
    for X := 0 to form41.releasesongs.Items.Count - 1 do
    begin
      thenewtrack := thenewdisc.Add;
      thenewtrack.Dynamictrack := False;
      thenewtrack.Sourcetrack := 1;
      thenewtrack.Sourcedisc := 1;
      thenewtrack.ExternalRemixSrcFlag := False;
      thenewtrack.ExternalRemixSrcTrack := -1;
      thenewtrack.Text := returnfirststringfrompath
        (form41.releasesongs.Items[X]);
      thenewtrack.SongUID := releasesonglist[X];
      songind := FindTrackByUid(thenewtrack.SongUID, gamesongs, 0);
      // For user selected remixes, must
      // add the remixerparam so that it shows up
      // in release credits properly
      if songind <> -1 then
      begin
        songtemp := gamesongs.song[songind];
        if songtemp.RemixFlag = True then
          thenewtrack.Param := songtemp.Remixer;
      end;

      debug('Track: ' + IntToStr(X) + ' = ' + thenewtrack.Text + ', UID=' +
        thenewtrack.SongUID);
    end;
    if remixrequestslist.Count > 0 then
    begin
      debug('Processing remix requests');
      for X := 0 to remixrequestslist.Count - 1 do
      begin
        playerskill := CalculateRating(player.turntables, player.playing,
          player.StagePresence, player.mixing, player.composing,
          player.Hardware, player.Software, player.Business, player.Voice);

        if (playerskill >= 0) and (playerskill < 20) then
          remix_max := 1
        else if (playerskill >= 20) and (playerskill < 40) then
          remix_max := 2
        else if (playerskill >= 40) and (playerskill < 60) then
          remix_max := 3
        else if (playerskill >= 60) and (playerskill < 80) then
          remix_max := 4
        else if (playerskill >= 80) and (playerskill < 100) then
          remix_max := 5
        else
          remix_max := 6;
        debug('maximum remixes ' + Playerband.Name + ' can get is ' +
          IntToStr(remix_max));

        remixcnt := 1 + random(remix_max);
        debug('Chosen remix count=' + IntToStr(remixcnt));
        for z := 0 to remixcnt - 1 do
        begin
          if remixrequestslist[X] = '0' then
          begin

            thenewtrack := thenewdisc.insert
              (StrToInt(remixrequestslist[X]) + 1);
          end
          else
            thenewtrack := thenewdisc.Add;

          thenewtrack.Dynamictrack := True;
          thenewtrack.generate := 'remix';
          thenewtrack.Sourcetrack :=
            GetTrackIndexOnDisc
            (returnfirststringfrompath(form41.releasesongs.Items
            [StrToInt(remixrequestslist[X])]), thenewdisc) + 1;
          thenewtrack.Sourcedisc := 1;
          debug('remix ' + IntToStr(z) + ': src=' +
            IntToStr(thenewtrack.Sourcetrack));
        end;
      end;
    end;
    // don't build the release yet
    // BuildRelease(newrel, gameartists, gamesongs, gamereleases);

    newrel.releaseuid := GenerateUniqueID;
    UpdateReleaseCache(gamerecordlabels, gamereleases);
    UpdateUserReleases;
  end;
end;

procedure UpdateUserReleases;
var
  t: integer;
begin
  Form33.releaselist.Clear;
  playeruidrellist.Clear;
  for t := 0 to gamereleases.Count - 1 do
  begin
    if (gamereleases.Release[t].RecordLabel = '') and
      (gamereleases.Release[t].Title = '') then
    begin
      debug('Warning ! WTF WTF Null release found!!!!!');
    end;

    if (gamereleases.Release[t].artist = Playerband.Name) and
      (gamereleases.Release[t].ReleaseStatus <> 'Submitted To Record Label') and
      (gamereleases.Release[t].ParentUID = '') then
    begin
      playeruidrellist.Add(gamereleases.Release[t].releaseuid);
      Form33.releaselist.Items.Add(GetReleaseTitle(gamereleases.Release[t],
        gamerecordlabels, False));
    end;

  end;

end;

procedure TForm33.releaselistListBoxClick(Sender: TObject);
var
  ind: integer;
  parentrel: IXMLReleaseType;
begin
  ind := releaselist.ItemIndex;
  if ind <> -1 then
  begin
    renamerel.Enabled := True;
    temprel := FindReleaseByUID(gamerecordlabels, gamereleases,
      playeruidrellist[ind]);
    if temprel <> nil then
    begin
      debug('Release UID == ' + temprel.releaseuid);
      if temprel.ParentUID <> '' then
      begin
        debug('PARENT UID == ' + temprel.ParentUID);
        parentrel := FindReleaseByUID(gamerecordlabels, gamereleases,
          temprel.ParentUID);
        if parentrel <> nil then
        begin
          debug('Parent release is : ' + GetReleaseTitle(parentrel,
            gamerecordlabels, False));
        end
        else
          debug('Parent release is nonexistent!!! WHAT THE VITUN FUK?');

      end;
      plrrelinfo.Text := temprel.LabelHypeText;
      plrrelinfo.Text := Stringreplace(plrrelinfo.Text, #10,'\n',[rfreplaceall]);
      plrrelinfo.Text := Stringreplace(plrrelinfo.Text, '\n',#13#10,[rfreplaceall]);
      rel_artistname.Caption := GetReleaseArtist(temprel);
      rel_title.Caption := temprel.Title;
      rel_reclabel.Caption := temprel.RecordLabel;
      CheckImage32(temprel.CoverImageFront, imgCoverImage);

      rel_format.Caption := temprel.format + ' / ' + temprel.FormatSubtype;
      if temprel.CDrFlag = True then
        rel_reclabel.Caption := 'None';

      if temprel.IsDemo = True then
        rel_reclabel.Caption := 'Demo submission (' + temprel.demotarget + ')';

      rel_status.Caption := temprel.ReleaseStatus;
      if (temprel.ReleaseStatus <> 'Waiting For Label') and
        (temprel.ReleaseStatus <> 'Submitted To Record Label') then
      begin
        submitlabelbtn.Enabled := False;
        rel_reldate.Caption := temprel.ReleaseDate;
        rel_catno.Caption := GetCatalogNo(temprel, gamerecordlabels);
      end
      else if (temprel.ReleaseStatus = 'Waiting For Label') or
        (temprel.ReleaseStatus = 'Submitted To Record Label') then
      begin
        submitlabelbtn.Enabled := True;
        if temprel.IsDemo = True then
          rel_reldate.Caption := 'Demo, no release date'
        else
          rel_reldate.Caption := temprel.ReleaseDate + ' (Estimated)';
        rel_catno.Caption := 'Not assigned';
      end;
      cpsold.Caption := IntToStr(temprel.CopiesSold);
      rel_tracklist.Items.Text := GetTrackList(temprel);

    end;

  end
  else
    renamerel.Enabled := False;

end;

procedure TForm33.submitlabelbtnClick(Sender: TObject);
var
  relind: integer;
  mailrespdate: TDateTime;
  responsedate: TDateTime;
  reclabel: IXMLRecordLabelType;
  reclabelind: integer;
  z, t: integer;
  remixcnt: integer;
  remixes: boolean;
begin

  if temprel <> nil then
  begin
    relind := FindReleaseIndexByUID(gamerecordlabels, gamereleases,
      playeruidrellist[releaselist.ItemIndex]);

    reclabelind := GetRecordLabelIndex(temprel.RecordLabel, gamerecordlabels);
    reclabel := gamerecordlabels.RecordLabel[reclabelind];

    temprel.ReleaseStatus := 'Submitted To Record Label';
    // temprel.ReleaseStatus := '';
    mailrespdate := incday(game_date, 2);
    debug('mail response date will be ' + datetostr(mailrespdate));
    remixes := False;
    remixcnt := 0;
    for t := 0 to temprel.Tracklist.Count - 1 do
    begin
      for z := 0 to temprel.Tracklist.Disc[t].Count - 1 do
      begin
        if temprel.Tracklist.Disc[t].Track[z].Dynamictrack = True then
        begin
          Inc(remixcnt);
        end;
      end;
    end;
    if remixcnt > 0 then
      remixes := True;

    debug(IntToStr(remixcnt) + ' remixes requested');
    if remixes = True then
      responsedate := incday(game_date, 3 + random(8))
    else
      responsedate := incday(game_date, 3 + random(2));

    debug('response date will be ' + datetostr(responsedate));

    SendDelayedMailtoplayer(mailrespdate, reclabel.Name, reclabel.Contact,
      'Release submission "' + temprel.Title + '"',
      getlabelresponsetextforrelease(remixes, reclabel, temprel));

    addgameworldevent(responsedate, '', False, EVENT_TYPE_MAKE_PLAYER_RELEASE,
      relind, '');
    UpdateUserReleases;
    DisplayGameMessageAutoSize('You have submitted your release "' +
      temprel.Title + '" to ' + temprel.RecordLabel + #13#10 +
      'The release will not show in your release list until the label has finalized its details.');
  end;

end;

procedure TForm33.emaillistListBoxDblClick(Sender: TObject);

var
  cnt, prev: integer;
  index: integer;
begin
  if emaillist.ItemIndex = -1 then
    exit;
  index := StrToInt(mailindexlist[emaillist.ItemIndex]);
  themsg := gameplayermail.Message[index];
  form44.datesent.Caption := themsg.SendDate;
  form44.emailfrom.Caption := themsg.From.Text + ' <' + themsg.From.Email + '>';
  form44.emailto.Caption := themsg.To_.Text + ' <' + themsg.To_.Email + '>';

  form44.emailsubj.Caption := themsg.Subject;
  form44.emailmsg.Text := themsg.MessageBody;
  if themsg.SongAttachment='' then
  form44.songattachment.Caption := 'No attached songs.' else

  form44.songattachment.Caption := themsg.SongAttachment;

  form44.emailmsg.Text := stringreplace(form44.emailmsg.Text, #13, '',
    [rfReplaceAll]);
  form44.emailmsg.Text := stringreplace(form44.emailmsg.Text, #10, '\n',
    [rfReplaceAll]);
  form44.emailmsg.Text := stringreplace(form44.emailmsg.Text, '\n', #13#10,
    [rfReplaceAll]);

  themsg.IsRead := True;
  CheckNewMails(cnt);
  form44.Show;
end;

procedure TForm33.renamerelClick(Sender: TObject);
begin
  temprel.Title := spSkinInputDialog1.InputBox('Rename Release',
    'Enter new release name:', '');
  UpdateReleaseCache(gamerecordlabels, gamereleases);
  UpdateUserReleases;
end;

procedure TForm33.spSkinButton13Click(Sender: TObject);
var
  t: integer;
begin
  for t := 0 to gamereleases.Count - 1 do
  begin
    if gamereleases.Release[t].artist <> Playerband.Name then
    begin
      debug('Init sales on ' + GetReleaseTitle(gamereleases.Release[t],
        gamerecordlabels, True));
      gamereleases.Release[t].CopiesSold := 0;
    end;

  end;
end;

procedure TForm33.spSkinButton14Click(Sender: TObject);
begin
  player.mixing := 100;
  player.turntables := 100;
  player.playing := 100;
  player.StagePresence := 100;
  player.composing := 100;
  player.Hardware := 100;
  player.Software := 100;
  player.Business := 100;
  player.Voice := 100;
  game_updateplayerdata;
end;

procedure TForm33.spSkinButton15Click(Sender: TObject);
var
  thelabel: IXMLRecordLabelType;
var
  ind: integer;
var
  t: integer;
begin
  for t := 0 to gamerecordlabels.Count - 1 do
  begin
    ind := GetRecordLabelIndex(gamerecordlabels.RecordLabel[t].Name,
      PreDefRecordLabels);
    if ind <> -1 then
    begin
      thelabel := PreDefRecordLabels.RecordLabel[ind];
      debug('Found ' + gamerecordlabels.RecordLabel[t].Name +
        ' in predefined data, import URL =>');
      gamerecordlabels.RecordLabel[t].LabelURL := thelabel.LabelURL;
      debug('URL == ' + gamerecordlabels.RecordLabel[t].LabelURL);
    end;

  end;

end;

function LocateGearItem(gear: string): IXMLGearItemType;
var
  t: integer;
begin
  Result := nil;
  for t := 0 to thehardwareequipment.Count - 1 do
  begin
    if thehardwareequipment.GearItem[t].Manufacturer + ' ' +
      thehardwareequipment.GearItem[t].Name = gear then
    begin
      Result := thehardwareequipment.GearItem[t];
      exit;
    end;
  end;
end;

procedure TForm33.playerhwlistListBoxClick(Sender: TObject);
var
  itemname: string;
begin
  itemname := playerhwlist.Items[playerhwlist.ItemIndex];
  selhwitem := Playerband.GearList.Hardware.HWItem[playerhwlist.ItemIndex];
  selhw := LocateGearItem(selhwitem.Proto);
  if selhw <> nil then
  begin
      gearimage.Bitmap.Assign(nil);
    hwdesc.Text := selhw.description;
    hwdesc.Text := stringreplace(hwdesc.Text, #10, #13#10, [rfReplaceAll]);
    actionBTN.Visible := True;
    if selhw.EquipmentFlags.Computer = True then
    begin
      actionBTN.Caption := 'Configure';
    end
    else if (selhw.EquipmentFlags.VinylTurntable = True) or
      (selhw.EquipmentFlags.CDTurntable = True) or
      (selhw.EquipmentFlags.DigitalTurntable = True) then
    begin
      actionBTN.Caption := 'Set Deck Name';
    end
    else
      actionBTN.Visible := False;

  end;

end;

procedure TForm33.spSkinButton18Click(Sender: TObject);
var
  deck: string;
var
  val: integer;
begin

  // Show synth info
  if selhw.EquipmentFlags.Synth = True then
  begin
    ShowHardwareInfo(selhw);
    hardwareviewer.showmodal;
  end
  else if selhw.EquipmentFlags.Computer = True then
  begin
    computerviewer.FillInData(selhw);

    computerviewer.showmodal;
  end
  else if (selhw.EquipmentFlags.VinylTurntable = True) or
    (selhw.EquipmentFlags.CDTurntable = True) or
    (selhw.EquipmentFlags.DigitalTurntable = True) then
  begin
    selectcomputer.SelectValues.Clear;
    selectcomputer.SelectValues.Add('Deck A');
    selectcomputer.SelectValues.Add('Deck B');
    if selectcomputer.Execute('Choose deck for item', 'Choose deck', val) then
    begin
      deck := selectcomputer.SelectValues[val];
      selhwitem.Title := selhwitem.Proto + ' ' + deck;
    end;
    RefreshPlayerHardware;
  end;

end;

procedure TForm33.MusicGear1Click(Sender: TObject);
var
  t: integer;
  thehwitem: IXMLHWItemType;
  thehw: IXMLGearItemType;
begin

  synthcart.Clear;
  UpdateSynthCart;
  if Playerband.Cash < 300 then
    buynewgear.notenoughmoney.Visible := True
  else
    buynewgear.notenoughmoney.Visible := False;

  UpdateHWItems;
  buynewgear.showmodal;
  if buynewgear.modalresult = mrOk then
  begin
    Playerband.Cash := Playerband.Cash - totalcost;
    for t := 0 to synthcart.Count - 1 do
    begin
      thehw := LocateGearItem(synthcart[t]);
      if thehw <> nil then
      begin
        thehwitem := Playerband.GearList.Hardware.Add;
        thehwitem.Proto := thehw.Manufacturer + ' ' + thehw.Name;
        thehwitem.Title := thehwitem.Proto;
        recordfinancialtransaction(game_date, 'Hardware Purchase: ' +
          thehwitem.Title, 'Online Hardware Store', DIRECTION_FLAG_DEBIT,
          thehw.price.BasicPrice);

      end;

    end;
    game_updateplayerdata;
  end;

end;

procedure TForm33.spSkinButton16Click(Sender: TObject);
var
  amount: int64;
begin
  amount := StrToInt(spSkinInputDialog1.InputBox('Add money',
    'How much to add?', '1000'));
  Playerband.Cash := Playerband.Cash + amount;
  recordfinancialtransaction(game_date, 'Developer money cheat',
    'Elektromania DevConsole', DIRECTION_FLAG_CREDIT, amount);
  game_updateplayerdata;

end;

procedure TForm33.spSkinButton19Click(Sender: TObject);
begin
  InitBrowser;
  mode := 'game';
  WebBrowserwnd.showmodal;
end;

procedure TForm33.spSkinButton20Click(Sender: TObject);
var
  i, j: integer;
var
  date: TDateTime;
begin
  for i := 0 to gameartists.Count - 1 do
  begin
    for j := 0 to gameartists.Band[i].members.Count - 1 do
    begin
      if gameartists.Band[i].members.artist[j].birthdate = '' then
      begin
        date := EncodeDateDay(gameartists.Band[i].members.artist[j].BirthYear,
          1 + random(255));
        debug('Set birth date for "' + gameartists.Band[i].members.artist[j]
          .FirstName + ' ' + gameartists.Band[i].members.artist[j].LastName +
          '": ' + datetostr(date));
        gameartists.Band[i].members.artist[j].birthdate := datetostr(date);
      end;
    end;
  end;
end;

procedure TForm33.spSkinButton21Click(Sender: TObject);
begin

  ListReleases;
  labeldiscography.showmodal;
end;

procedure TForm33.spSkinButton23Click(Sender: TObject);
var
  amount: integer;
begin
  amount := StrToInt(spSkinInputDialog1.InputBox('Donate money',
    'How much money to send', '1000'));
  Playerband.Cash := Playerband.Cash - amount;
  sel_label.Cash := sel_label.Cash + amount;
  recordfinancialtransaction(game_date, 'Donation from ' + player.FirstName +
    ' ' + player.LastName, sel_label.Name, DIRECTION_FLAG_DEBIT, amount);
  game_updateplayerdata;

end;

function ListBySeparator(sep: string; Data: TStrings): string;
var
  u: integer;
begin
  for u := 0 to Data.Count - 1 do
  begin
    Result := Result + Data[u];
    if u < Data.Count - 1 then
      Result := Result + ' ' + sep + ' ';
  end;
end;

procedure UpdateComputer;
var
  X, cpuind, gpuind: integer;
  hdcapacity: int64;
  hdbytes, hdcapacityfinal: int64;
  hddata: TStrings;
  g: integer;
  hwtemp: IXMLGearItemType;
  numcpus: integer;
  numgpus: integer;
  hdtemp, cpu, gpu: IXMLGearItemType;
begin
  numcpus := 0;

  for g := 0 to Playerband.GearList.Hardware.Count - 1 do
  begin
    hwtemp := LocateGearItem(Playerband.GearList.Hardware.HWItem[g].Proto);
    if hwtemp <> nil then
    begin
      if hwtemp.EquipmentFlags.Processor = True then
        Inc(numcpus);
    end;
  end;
  numgpus := 0;
  for g := 0 to Playerband.GearList.Hardware.Count - 1 do
  begin
    hwtemp := LocateGearItem(Playerband.GearList.Hardware.HWItem[g].Proto);
    if hwtemp <> nil then
    begin
      if hwtemp.EquipmentFlags.DisplayCard = True then
        Inc(numgpus);
    end;
  end;

  if numgpus > 0 then
    Form33.changegpu.Enabled := True
  else
    Form33.changegpu.Enabled := False;

  if numcpus > 0 then
    Form33.btnupgrade.Enabled := True
  else
    Form33.btnupgrade.Enabled := False;
  if PlayerComputerConfig.CPUProto = '' then
    exit;
  cpu := GetGearItem(PlayerComputerConfig.CPUProto);
  gpu := GetGearItem(PlayerComputerConfig.GPUProto);
  Form33.compname.Caption := PlayerComputerConfig.ComputerPackagename;
  Form33.cores.Caption := IntToStr(cpu.ProcessorData.NumCores);
  Form33.threads.Caption := IntToStr(cpu.ProcessorData.NumThreads);
  if cpu.ProcessorData.Overclockable = True then
    Form33.btnoverclock.Enabled := True
  else
    Form33.btnoverclock.Enabled := False;

  Form33.cpuname.Caption := cpu.Manufacturer + ' ' + cpu.Name + ' (Socket ' +
    PlayerComputerConfig.CPUSocket + ')';
  Form33.cpuspeed.Caption := format('%d / %d mhz',
    [PlayerComputerConfig.cpuspeed, PlayerComputerConfig.CPUTurboClock]);
  Form33.gpuname.Caption := gpu.Manufacturer + ' ' + gpu.Name + ' (' +
    gpu.DisplayCardData.Interface_ + ')';
  Form33.osname.Caption := PlayerComputerConfig.operatingsystem + ' (' +
    PlayerComputerConfig.OsPlatform + ')';
  Form33.cpumips.Caption := format('%0.0f MIPS',
    [MeasureCPUSpeedMIPS(cpu, PlayerComputerConfig.cpuspeed,
    PlayerComputerConfig.CPUTurboClock)]);
  Form33.cpuflops.Caption := format('%0.0f MFLOPS',
    [MeasureCPUSpeedFLOPS(cpu, PlayerComputerConfig.cpuspeed,
    PlayerComputerConfig.CPUTurboClock)]);
  Form33.memslots.Caption := IntToStr(PlayerComputerConfig.memorybankcnt);
  Form33.memtype.Caption := PlayerComputerConfig.MemoryType;
  Form33.meminstalled.Caption :=
    IntToStr(PlayerComputerConfig.totalmemory) + ' MB';
  Form33.gpuscore.Caption := format('%0.0f GFLOPS', [getgpugflops(gpu)]);

  hdcapacity := 0;
  hddata := TStringList.Create;
  for X := 0 to PlayerComputerConfig.harddrivecnt - 1 do
  begin
    hdtemp := GetGearItem(PlayerComputerConfig.harddrives[X].model);
    if hdtemp <> nil then
    begin
      hddata.Add(IntToStr(hdtemp.hddata.StorageCapacity) + 'gb');
      Inc(hdcapacity, hdtemp.hddata.StorageCapacity);
    end;

  end;
  Form33.hdslots.Caption := IntToStr(PlayerComputerConfig.harddrivecnt) +
    ' hard drives installed. ' + ListBySeparator('/', hddata);
  hdcapacityfinal := hdcapacity * 1000000000;
  hdbytes := hdcapacityfinal;
  Form33.hdspace.Caption := FmtFileSize(hdbytes);

end;

procedure Update_Livesets;
var
  i: integer;
begin
  Form33.livesetlist.Clear;
  for i := 0 to gamelivesets.LiveSet.Count - 1 do
  begin
    Form33.livesetlist.Items.Add(gamelivesets.LiveSet.Items[i].artist + ' - ' +
      gamelivesets.LiveSet.Items[i].Name);
  end;
end;

procedure TForm33.FormCreate(Sender: TObject);
begin
  mailindexlist := TStringList.Create;
  playeruidrellist := TStringList.Create;
  playersonguidlist := TStringList.Create;
  recordbaginternal := TStringList.Create;
  unfinisheduidlist := TStringList.Create;
end;

procedure TForm33.spSkinButton22Click(Sender: TObject);
var
  u: integer;
begin
  for u := 0 to GlobalGameEventManager.Events.Count - 1 do
  begin
    if GlobalGameEventManager.Events[u].event_type = EVENT_TYPE_MAKE_PLAYER_RELEASE then
    begin
      debug('Make player release ' + IntToStr(GlobalGameEventManager.Events[u].index_data)
        + ' on ' + datetostr(GlobalGameEventManager.Events[u].event_date));
      if GlobalGameEventManager.Events[u].event_date < game_date then
        GlobalGameEventManager.Events[u].event_date := incday(game_date, 1);

    end;

  end;

end;

procedure TForm33.spSkinButton10Click(Sender: TObject);
var
  z, Y: integer;
  reltemp: IXMLReleaseType;
  res: boolean;
begin
  for z := 0 to gamemusicshops.Count - 1 do
  begin
    for Y := 0 to gamemusicshops.Store[z].MusicStockList.Count - 1 do
    begin
      reltemp := FindReleaseByUID(gamerecordlabels, gamereleases,
        gamemusicshops.Store[z].MusicStockList.ReleaseID[Y].Text);
      if reltemp <> nil then
      begin
        // Restore stock
        if reltemp.CopiesMade = 0 then
          debug('WHAT THE VITUN FUCK ZERO COPIES MADE OF !!!!! ' +
            GetReleaseTitle(reltemp, gamerecordlabels, True));
        reltemp.CopiesAvailable := reltemp.CopiesMade;
      end;
    end;

    gamemusicshops.Store[z].MusicStockList.Clear;

    for Y := 0 to gamereleases.Count - 1 do
    begin
      res := CheckAndStockRelease(gamereleases.Release[Y],
        gamemusicshops.Store[z]);
    end;

  end;

end;

procedure TForm33.spSkinButton24Click(Sender: TObject);
var
  Y, z, u: integer;
  lastdeleteindex: integer;
begin
  lastdeleteindex := -1;
  for u := 0 to gamereleases.Count - 1 do
  begin
    if (gamereleases.Release[u].RecordLabel = '') and
      (gamereleases.Release[u].CDrFlag = False) then
    begin

      lastdeleteindex := u;
    end;

    for Y := 0 to gamereleases.Release[u].Tracklist.Count - 1 do
    begin
      for z := 0 to gamereleases.Release[u].Tracklist.Disc[Y].Count - 1 do
      begin
        if (gamereleases.Release[u].Tracklist.Disc[Y].Track[z].SongUID = '')
        then
        begin
          debug('vittu saatana perkele homo paska SongUID is NULL !!!');
          debug('release==' + GetReleaseTitle(gamereleases.Release[u],
            gamerecordlabels));
          debug('index = ' + IntToStr(u));
          lastdeleteindex := u;
        end;

      end;
    end;
  end;

  for u := 0 to gamesongs.Count - 1 do
  begin
    if gamesongs.song[u].SongUID = '' then
    begin
      debug('NULL VITUN UID PERSE SAATANA HOMO!');
      gamesongs.song[u].SongUID := GenerateUniqueID;
      debug('Generated uid for ' + BuildTrackTitle(gamesongs.song[u]) + ': ' +
        gamesongs.song[u].SongUID);
    end;

  end;

  if lastdeleteindex <> -1 then
  begin
    debug('Deleting invalid shit');
    gamereleases.Delete(lastdeleteindex);
    UpdateReleaseCache(gamerecordlabels, gamereleases);
  end;

end;

procedure TForm33.scenegenrefilterClick(Sender: TObject);
begin
  FilterSceneReleasesByGenre;
end;

procedure TForm33.scenerellistListBoxClick(Sender: TObject);
var
  thenfo: IXMLFSFileType;
begin
  if scenerellist.ItemIndex = -1 then
    exit;

  debug('Looking for scene release "' + scenerellist.Items
    [scenerellist.ItemIndex] + '" ... ');
  scenereltemp := GetSceneReleaseByName
    (scenerellist.Items[scenerellist.ItemIndex], gamescenereleases);
  if scenereltemp <> nil then
  begin
    debug('FOUND!');
    thenfo := GetFSFile(scenereltemp, '*.nfo');
    nfo.Text := thenfo.Contents;
    nfo.Text := stringreplace(nfo.Text, #10, #13#10, [rfReplaceAll]);
  end
  else
    debug('NOT FOUND???');

end;

procedure TForm33.spSkinButton25Click(Sender: TObject);
var
  inspirationgain: integer;
  Track: IXMLSongtype;
  cdind: integer;
  trackind: integer;
  trackrating: TReleaseRating;

  ratingdata: TReleaseRating;
begin
  if therel = nil then
    exit;

  quickcalculateratings(gamesongs, therel, ratingdata);
  debug('Release rating: ' + IntToStr(ratingdata.rating_overall));
  // NOTE: Replace this with random messages
  cdind := random(therel.Tracklist.Count);
  trackind := random(therel.Tracklist.Disc[cdind].Count);
  Track := GetSongFromRelease(therel, therel.Tracklist.Disc[cdind].Track
    [trackind], gamesongs);

  trackrating.rating_melody := Track.Melody;
  trackrating.rating_songquality := Track.SongQuality;
  trackrating.rating_recordquality := Track.RecordQuality;
  trackrating.rating_variation := Track.Variation;
  trackrating.rating_originality := Track.Originality;
  trackrating.rating_overall :=
    (trackrating.rating_melody + trackrating.rating_songquality +
    trackrating.rating_variation + trackrating.rating_originality +
    trackrating.rating_recordquality) div 5;
  inspirationgain := random(trackrating.rating_overall) div 8;
  debug('Song rating: ' + IntToStr(trackrating.rating_overall));
  debug('Chosen track: ' + BuildTrackTitle(Track));

  if inspirationgain > 0 then
  begin
    DisplayGameMessage('You listen to the track ' + BuildTrackTitle(Track) +
      ' and gain +' + IntToStr(inspirationgain) + ' inspiration', 'Message');
    player.Inspiration := player.Inspiration + inspirationgain;
    if player.Inspiration >= 100 then
      player.Inspiration := 100;
  end
  else
    DisplayGameMessage('You listened to the track ' + BuildTrackTitle(Track) +
      ' but it didn''t spark any inspiration', 'Message');

  game_updateplayerdata;

end;

procedure TForm33.spSkinButton26Click(Sender: TObject);
begin
  RunSimulationTask(7);
end;

procedure TForm33.spSkinButton27Click(Sender: TObject);
begin
  RunSimulationTask(30);
end;

procedure TForm33.spSkinButton28Click(Sender: TObject);
var
  gameworld, predef: integer;
begin
  for gameworld := 0 to gameartists.Count - 1 do
  begin
    predef := GetArtistIndex(gameartists.Band[gameworld].Name, predefartists);
    if predef <> -1 then
    begin
      if predefartists.Band[predef].AIScript <> '' then
      begin
        debug('Updating ai script for ' + gameartists.Band[gameworld].Name);
        gameartists.Band[gameworld].AIScript := predefartists.Band
          [predef].AIScript;
      end;
    end;
  end;
end;

procedure TForm33.scenerellistListBoxDblClick(Sender: TObject);
begin
  scenereltemp := GetSceneReleaseByName
    (scenerellist.Items[scenerellist.ItemIndex], gamescenereleases);
  showreleaseinfo(scenereltemp, gamereleases, gamerecordlabels);
  form46.showmodal;

end;

procedure TForm33.spSkinButton29Click(Sender: TObject);
var
  msg: IXMLMessagetype;
  process_date: TDateTime;
begin
  gamecomposemessageform.UpdateSongSelector;
  gamecomposemessageform.UpdateReleaseSelector;
  gamecomposemessageform.UpdateAddressBook;
  gamecomposemessageform.showmodal;
  if gamecomposemessageform.modalresult = mrOk then
  begin
    // Need something to process the mail that was sent
    // keyword h�ss�kk� perseen kikkare tms
    msg := gameplayermail.Message.Add;
    msg.Folder := 'Sent';
    msg.From.Email := player.Email;
    msg.From.Text := player.FirstName + ' ' + player.LastName;
    msg.To_.Email := gamecomposemessageform.msgto_email.Text;
    msg.To_.Text := gamecomposemessageform.msgto_name.Text;
    msg.Subject := gamecomposemessageform.mailsubject.Text;
    msg.MessageBody := gamecomposemessageform.msgtext.Text;
    msg.IsRead := True;
    msg.SendDate := datetostr(game_date);

    msg.PlayerMailContextData.MailType :=
      determineemailcontext(gamecomposemessageform.context.ItemIndex);
    if gamecomposemessageform.remixrequestlist.ItemIndex <> -1 then
      msg.PlayerMailContextData.SongUID :=
        SongUIDList[gamecomposemessageform.remixrequestlist.ItemIndex];

    debug('======================================================');
    debug('                  E-Mail message sent');
    debug('======================================================');
    debug('From:                   ' + msg.From.Text + ' <' +
      msg.From.Email + '>');
    debug('To:                     ' + msg.To_.Text + ' <' +
      msg.To_.Email + '>');
    debug('Subject:                ' + msg.Subject);
    debug('');
    debug('Message context:        ' + msg.PlayerMailContextData.MailType);
    if msg.PlayerMailContextData.SongUID <> '' then
      debug('UID Data:               ' + msg.PlayerMailContextData.SongUID);

    // if msg.PlayerMailContextData.SongUID <> '' then
    // msg.PlayerMailContextData.MailType
    process_date := game_date;
    // cannot reply on the same day LOL
    process_date := incday(game_date, 1 + random(4));
    debug('Message index:          ' + IntToStr(gameplayermail.Message.Count));
    debug('Recipient replies on :  ' + datetostr(process_date));
    debug('======================================================');
    addgameworldevent(process_date, '', False,
      EVENT_TYPE_PROCESS_MAIL_SENT_BY_PLAYER,
      gameplayermail.Message.Count - 1, '');
    // msg.SongAttachment :=
    RefreshEmailList;
  end;
end;

procedure TForm33.FolderListListBoxClick(Sender: TObject);
begin
  RefreshEmailList;
end;

procedure TForm33.Computerpackage1Click(Sender: TObject);
var
  thehwitem: IXMLHWItemType;
  thehw: IXMLGearItemType;
  val, t: integer;
begin
  // quick buy temporarily
  selectcomputer.SelectValues.Clear;
  for t := 0 to thehardwareequipment.Count - 1 do
  begin
    if thehardwareequipment.GearItem[t].EquipmentFlags.Computer = True then
    begin
      selectcomputer.SelectValues.Add(thehardwareequipment.GearItem[t]
        .Manufacturer + ' ' + thehardwareequipment.GearItem[t].Name);
    end;
  end;
  if selectcomputer.Execute('Select computer', 'Select computer', val) then
  begin
    debug('Buying gear...');
    thehwitem := Playerband.GearList.Hardware.Add;
    thehwitem.Proto := selectcomputer.SelectValues[val];
    thehw := GetGearItem(thehwitem.Proto);
    thehwitem.Title := thehwitem.Proto;
    Playerband.Cash := Playerband.Cash - thehw.price.BasicPrice;
    recordfinancialtransaction(game_date, 'Computer purchase: ' +
      thehwitem.Title, 'Online Hardware Store', DIRECTION_FLAG_DEBIT,
      thehw.price.BasicPrice);
  end;
  game_updateplayerdata;
end;

procedure TForm33.spSkinButton30Click(Sender: TObject);
var
  u: integer;
begin
  for u := 0 to gamereleases.Count - 1 do
  begin
    if GetSceneReleaseWithReleaseUID(gamereleases.Release[u].releaseuid,
      gamescenereleases) = nil then
    begin
      debug('Release #' + IntToStr(u + 1) + ': ' +
        GetReleaseArtist(gamereleases.Release[u]) + ' - ' + gamereleases.Release
        [u].Title + ' has no scene release');
    end;
  end;

end;

procedure TForm33.spSkinButton31Click(Sender: TObject);
begin
  populategamereleases;
end;

procedure TForm33.spSkinButton32Click(Sender: TObject);
var
  nuke_reason: integer;
  u: integer;
begin
  for u := 0 to gamescenereleases.Count - 1 do
  begin
    if IsReleaseProper(gamescenereleases[u], gamereleases, gamerecordlabels,
      nuke_reason) = False then
    begin
      debug('Release #' + IntToStr(u + 1) + ': ' + gamescenereleases[u].Name +
        ' is not proper: ' + GetReasonCodeAsString(nuke_reason));
    end;
  end;

end;

function WrapTextInParagraphs(const Text: string): string;
var
  Paragraphs: TArray<string>;
  i: Integer;
  ResultText: string;
begin
  // Split the input text into paragraphs based on newline characters
  Paragraphs := Text.Split([#13#10, #10]);
  ResultText := '';

  // Loop through each paragraph and wrap it in <p> tags
  for i := 0 to High(Paragraphs) do
  begin
    // Trim leading and trailing spaces for clean output
    if Paragraphs[i].Trim <> '' then
      ResultText := ResultText + '<p>' + Paragraphs[i].Trim + '</p>' + sLineBreak+sLineBreak;
  end;

  // Return the result with wrapped paragraphs
  Result := ResultText;
end;

function ListBandMembers(theband: ixmlbandtype): string;
var
  u: integer;
var
  bandlist: TStrings;
begin
  bandlist := TStringlist.Create;
  for u := 0 to theband.Members.Count - 1 do
  begin
    bandlist.Add(theband.Members[u].FirstName + ' ' + theband.Members[u].LastName + ' (born ' + theband.Members[u].BirthDate + ')');
  end;
  result := ListTstrings(bandlist);
end;
procedure TForm33.spSkinButton33Click(Sender: TObject);
var promptdata: TStrings;
i: integer;
bioresult : string;
numrels: integer;
perffreq64, perfstarttime64: int64;
begin
promptdata := TStringlist.Create;

promptdata.Add
    ('Generate a biography text for an artist using the following notes:');
promptdata.Add('');
promptdata.Add('Name: ' + playerband.Name);
promptdata.Add('Members: ' + ListBandMembers(playerband));
promptdata.Add('Genre: ' + playerband.BandMainGenre + ', '
    + playerband.BandSubGenre);
promptdata.Add('');
promptdata.Add('Discography:');
numrels:=0;
// fill in discography here
 for i := 0 to gamereleases.Count-1 do
   begin
     if gamereleases[i].Artist = playerband.name then
     begin
       promptdata.Add(GetReleaseTitle(gamereleases[i], gamerecordlabels, true)+' Format: '+gamereleases[i].formatsubtype);
       promptdata.Add('Tracklist: ');
       promptdata.Add('');
       promptdata.Add(GetTrackListAI(gamereleases[i]));
      promptdata.Add('');
       inc(numrels);
    end;
   end;
   if numrels=0 then
promptdata.Add(playerband.name+' has not released anything yet.');

promptdata.Add('');
debug('Generating biography...');

    startoperationtimemeasurement(perfstarttime64, perffreq64);

 bioresult := ollamaresponse.generatetext(ollamamodel, promptdata.text);

  endoperationtimemeasurement(perfstarttime64, perffreq64, 'Biography generation time: ');

 playerband.BandBiographyText:=wraptextinparagraphs(bioresult);
 (*
bioresult := '<p>'+bioresult;
// Automatic wrapped around <p> tags, ugly hack but it works!
 bioresult := StringReplace(bioresult, #13, '', [rfReplaceAll]);
bioresult := StringReplace(bioresult, #10, '\n', [rfReplaceAll]);
bioresult := StringReplace(bioresult, '\n', '</p>'+#13#10+'<p>', [rfReplaceAll]);
bioresult := StringReplace(bioresult, '<p></p>', '', [rfReplaceAll]);
bioresult:=bioresult+'</p>';*)

 biotext.Lines.Text := playerband.bandbiographytext;
 playerband.BandBiographyText := biotext.lines.Text;
 debug('Done!');

 end;

procedure TForm33.SendCOMMITcomandtoSQLiteEngine1Click(Sender: TObject);
begin
 // sqlite3_exec_fast(DB, 'COMMIT');
 // debug('COMMIT!');
end;

procedure TForm33.Debuginvalidreleases1Click(Sender: TObject);
var
  u: integer;
begin
  for u := 0 to gamereleases.Count - 1 do
  begin
    if gamereleases.Release[u].format = '' then
    begin
      debug('Invalid format for ' + GetReleaseTitle(gamereleases.Release[u],
        gamerecordlabels, False));
    end;

  end;

end;

procedure TForm33.Fixmailedsongstobecompleted1Click(Sender: TObject);
var
  u: integer;
begin
  for u := 0 to gamesongs.Count - 1 do
  begin
    if gamesongs.song[u].status = 'Mailed' then
    begin
      debug('Song ' + gamesongs.song[u].Name + ' set to Completed.');
      gamesongs.song[u].status := 'Completed';
    end;
  end;
end;

procedure TForm33.Fixvittusaatanabugitussongs1Click(Sender: TObject);
var
  u: integer;
begin
  for u := 0 to gamereleases.Count - 1 do
  begin
    if gamereleases.Release[u].FormatSubtype = '' then
    begin
      debug('Fixed perkele null release format for ' +
        GetReleaseTitle(gamereleases.Release[u], gamerecordlabels, False));
      gamereleases.Release[u].FormatSubtype := 'Single';
      gamereleases.Release[u].format := 'Digital';

    end;
    if gamereleases.Release[u].VariousArtists = True then
    begin
      if (gamereleases.Release[u].artist = '') and
        (gamereleases.Release[u].FormatSubtype <> 'Compilation') then
      begin
        debug('Fixed vittu saatana bugitus release: ' +
          GetReleaseTitle(gamereleases.Release[u], gamerecordlabels, False));

        gamereleases.Release[u].FormatSubtype := 'Compilation';
      end;
    end;
  end;

end;

procedure TForm33.btn1Click(Sender: TObject);
var
  Data: widestring;
  targetname: string;
begin
  if dlgOpenPicImageChooser_Game.Execute then
  begin
    targetname := InputBox('Target name',
      'Enter target filename for the cover', '');
    targetname := 'UserGFX\' + targetname;
    ResizeImage(dlgOpenPicImageChooser_Game.filename, Data, targetname);
    temprel.CoverImageFront := Data;
    CheckImage32(temprel.CoverImageFront, imgCoverImage);
  end;
end;

procedure TForm33.btn2Click(Sender: TObject);
begin
  temprel.CoverImageFront := '';
  CheckImage32(temprel.CoverImageFront, imgCoverImage);
end;

procedure TForm33.DJEquipment1Click(Sender: TObject);
var
  thehwitem: IXMLHWItemType;
  thehw: IXMLGearItemType;
  val, t: integer;
begin
  // quick buy temporarily
  selectcomputer.SelectValues.Clear;
  for t := 0 to thehardwareequipment.Count - 1 do
  begin
    if (thehardwareequipment.GearItem[t].EquipmentFlags.VinylTurntable = True)
      or (thehardwareequipment.GearItem[t].EquipmentFlags.CDTurntable = True) or
      (thehardwareequipment.GearItem[t].EquipmentFlags.DigitalTurntable = True)
      or (thehardwareequipment.GearItem[t].EquipmentFlags.DJMidiController =
      True) then
    begin
      selectcomputer.SelectValues.Add(thehardwareequipment.GearItem[t]
        .Manufacturer + ' ' + thehardwareequipment.GearItem[t].Name);
    end;
  end;
  if selectcomputer.Execute('Select dj gear t� buy', 'Select gear', val) then
  begin
    debug('Buying gear...');
    thehwitem := Playerband.GearList.Hardware.Add;
    thehwitem.Proto := selectcomputer.SelectValues[val];
    thehw := GetGearItem(thehwitem.Proto);
    thehwitem.Title := thehwitem.Proto;
    Playerband.Cash := Playerband.Cash - thehw.price.BasicPrice;
    recordfinancialtransaction(game_date, 'DJ Equipment purchase: ' +
      thehwitem.Title, 'Online Hardware Store', DIRECTION_FLAG_DEBIT,
      thehw.price.BasicPrice);
  end;
  game_updateplayerdata;
end;

procedure TForm33.
  Checkreleasestockconsistencyfortracingbugswithreleasesales1Click
  (Sender: TObject);
var
  X, u: integer;
  z: integer;
  CopiesSold: integer;
  copiesavail: integer;
  copiesTotal: integer;
  copiescounted: integer;
  rels_ok, rels_errors: integer;
  copy_match: integer;
begin
  rels_ok := 0;
  rels_errors := 0;
  for u := 0 to gamereleases.Count - 1 do
  begin
    if gamereleases.Release[u].format <> 'Digital' then
    begin
      copiesTotal := gamereleases.Release[u].CopiesMade;
      CopiesSold := gamereleases.Release[u].CopiesSold;
      copiesavail := gamereleases.Release[u].CopiesAvailable;
      copiescounted := 0;
      for z := 0 to gamemusicshops.Count - 1 do
      begin
        for X := 0 to gamemusicshops.Store[z].MusicStockList.Count - 1 do
        begin
          if gamemusicshops.Store[z].MusicStockList.ReleaseID[X]
            .Text = gamereleases.Release[u].releaseuid then
          begin
            copiescounted := copiescounted + gamemusicshops.Store[z]
              .MusicStockList.ReleaseID[X].PhysicalCopies;
          end;
        end;
      end;
      copy_match := CopiesSold + copiescounted + copiesavail;
      if copy_match <> copiesTotal then
      begin
        debug(GetReleaseTitle(gamereleases.Release[u], gamerecordlabels,
          False) + ':');
        debug('Inconsistent statistics! Numberes not adding up...');
        debug(IntToStr(copiesTotal) + ' copies were made but only ' +
          IntToStr(copy_match) + ' counted');
        Inc(rels_errors);
      end
      else if copy_match = copiesTotal then
      begin
        Inc(rels_ok);
      end;
      // debug('Copies total:               '+inttostr(copiestotal));
      // debug('Copies in record shops:     '+inttostr(copiescounted));
      // debug('Copies at label:            '+inttostr(copiesavail));
      // debug('Copies sold:                '+inttostr(copiessold));
      // debug('Total (counter+label+sold): '+inttostr(copiessold + copiescounted+copiesavail));
      // debug('----------------------');
      application.ProcessMessages;
    end;
  end;
  debug('Totals: errors = ' + IntToStr(rels_errors) + ', ok = ' +
    IntToStr(rels_ok));
end;

procedure TForm33.btn3Click(Sender: TObject);
var
  days: integer;
  dateinput: string;
  dateconv: TDateTime;
begin

  dateinput := InputBox('Enter date', 'Enter date to sim to:', '');
  dateconv := strtodate(dateinput);
  days := DaysBetween(dateconv, game_date);
  RunSimulationTask(days);
end;

procedure TForm33.Createplayercomputer1Click(Sender: TObject);
var
  Y: integer;
var
  thegear: IXMLGearItemType;
begin
  for Y := 0 to Playerband.GearList.Hardware.Count - 1 do
  begin
    thegear := LocateGearItem(Playerband.GearList.Hardware.HWItem[Y].Proto);
    if thegear.EquipmentFlags.Computer = True then
    begin
      CreatePlayerComputer(thegear);
      UpdateComputer;
      Playerband.GearList.Hardware.Delete(Y);
      break;
    end;
  end;
  game_updateplayerdata;
end;

procedure TForm33.spSkinButton17Click(Sender: TObject);
var
  u: integer;
  hw: IXMLGearItemType;
begin
  u := Form33.playerhwlist.ItemIndex;
  hw := LocateGearItem(Playerband.GearList.Hardware.HWItem[u].Proto);
  Playerband.Cash := Playerband.Cash + hw.price.BasicPrice;
  recordfinancialtransaction(game_date, 'Hardware sold: ' + hw.Manufacturer +
    ' ' + hw.Name, player.FirstName + ' ' + player.LastName,
    DIRECTION_FLAG_CREDIT, hw.price.BasicPrice);
  Playerband.GearList.Hardware.Delete(u);

  messager.MessageDlg(hw.Manufacturer + ' ' + hw.Name + ' sold for ' +
    IntToStr(hw.price.BasicPrice) + '�', mtInformation, [mbOK], 0);
  game_updateplayerdata;

end;

procedure TForm33.Processor1Click(Sender: TObject);
var
  thehwitem: IXMLHWItemType;
  thehw: IXMLGearItemType;
  val, t: integer;
begin
  // quick buy temporarily
  selectcomputer.SelectValues.Clear;
  for t := 0 to thehardwareequipment.Count - 1 do
  begin
    if (thehardwareequipment.GearItem[t].EquipmentFlags.Processor = True) and
      (thehardwareequipment.GearItem[t].ProcessorData.Socket =
      PlayerComputerConfig.CPUSocket) then
    begin
      selectcomputer.SelectValues.Add(thehardwareequipment.GearItem[t]
        .Manufacturer + ' ' + thehardwareequipment.GearItem[t].Name);
    end;
  end;
  if selectcomputer.Execute('Select cpu', 'Select cpu', val) then
  begin
    debug('Buying gear...');
    thehwitem := Playerband.GearList.Hardware.Add;
    thehwitem.Proto := selectcomputer.SelectValues[val];
    thehw := GetGearItem(thehwitem.Proto);
    thehwitem.Title := thehwitem.Proto;
    Playerband.Cash := Playerband.Cash - thehw.price.BasicPrice;
    recordfinancialtransaction(game_date, 'Processor purchase: ' +
      thehwitem.Title, 'Online Hardware Store', DIRECTION_FLAG_DEBIT,
      thehw.price.BasicPrice);
  end;
  game_updateplayerdata;
  UpdateComputer;
end;

procedure TForm33.btnupgradeClick(Sender: TObject);
var
  u: integer;
  hwitemtemp: IXMLHWItemType;
  hwtemp: IXMLGearItemType;
  itemind: integer;
  val: integer;
begin
  selectcomputer.SelectValues.Clear;
  for u := 0 to Playerband.GearList.Hardware.Count - 1 do
  begin
    hwtemp := LocateGearItem(Playerband.GearList.Hardware.HWItem[u].Proto);
    // check compatible socket
    if (hwtemp.EquipmentFlags.Processor = True) and
      (hwtemp.ProcessorData.Socket = PlayerComputerConfig.CPUSocket) then
    begin
      selectcomputer.SelectValues.Add(Playerband.GearList.Hardware.HWItem
        [u].Proto);
    end;
  end;

  if selectcomputer.Execute('Select cpu', 'Select cpu', val) then
  begin
    hwitemtemp := Playerband.GearList.Hardware.Add;
    hwitemtemp.Proto := PlayerComputerConfig.CPUProto;
    hwitemtemp.Title := PlayerComputerConfig.CPUProto;
    // remove new cpu
    for u := 0 to Playerband.GearList.Hardware.Count - 1 do
    begin
      if (Playerband.GearList.Hardware.HWItem[u].Proto = selectcomputer.
        SelectValues[val]) then
      begin
        itemind := u;
        break;
      end;
    end;
    debug('processor index = ' + IntToStr(itemind));
    Playerband.GearList.Hardware.Delete(itemind);
    PlayerComputerConfig.CPUProto := selectcomputer.SelectValues[val];;
    hwtemp := LocateGearItem(PlayerComputerConfig.CPUProto);
    PlayerComputerConfig.cpuspeed := hwtemp.ProcessorData.Speed;
    PlayerComputerConfig.CPUTurboClock := hwtemp.ProcessorData.TurboClock;
    messager.MessageDlg('You have successfully replaced your cpu with ' +
      PlayerComputerConfig.CPUProto, mtInformation, [mbOK], 0);
    // spSkinTextDialog1.Execute;
    UpdateComputer;
    game_updateplayerdata;

  end;
end;

procedure TForm33.Displaycard1Click(Sender: TObject);
var
  thehwitem: IXMLHWItemType;
  thehw: IXMLGearItemType;
  val, t: integer;
begin
  // quick buy temporarily
  if PlayerComputerConfig.GPUIntf = '' then
    debug('VITTU NULL GPU INTF')
  else
    debug('GPUINTF = ' + PlayerComputerConfig.GPUIntf);
  selectcomputer.SelectValues.Clear;
  for t := 0 to thehardwareequipment.Count - 1 do
  begin
    if (thehardwareequipment.GearItem[t].EquipmentFlags.DisplayCard = True) and
      (thehardwareequipment.GearItem[t].DisplayCardData.Interface_ =
      PlayerComputerConfig.GPUIntf) then
    begin
      selectcomputer.SelectValues.Add(thehardwareequipment.GearItem[t]
        .Manufacturer + ' ' + thehardwareequipment.GearItem[t].Name);
    end;
  end;
  if selectcomputer.Execute('Select gpu', 'Select gpu', val) then
  begin
    debug('Buying gear...');
    thehwitem := Playerband.GearList.Hardware.Add;
    thehwitem.Proto := selectcomputer.SelectValues[val];
    thehw := GetGearItem(thehwitem.Proto);
    thehwitem.Title := thehwitem.Proto;
    Playerband.Cash := Playerband.Cash - thehw.price.BasicPrice;
    recordfinancialtransaction(game_date, 'GPU purchase: ' + thehwitem.Title,
      'Online Hardware Store', DIRECTION_FLAG_DEBIT, thehw.price.BasicPrice);
  end;
  game_updateplayerdata;
  UpdateComputer;

end;

procedure TForm33.changegpuClick(Sender: TObject);
var
  u: integer;
  hwitemtemp: IXMLHWItemType;
  hwtemp: IXMLGearItemType;
  itemind: integer;
  val: integer;
begin
  selectcomputer.SelectValues.Clear;
  for u := 0 to Playerband.GearList.Hardware.Count - 1 do
  begin
    hwtemp := LocateGearItem(Playerband.GearList.Hardware.HWItem[u].Proto);
    if (hwtemp.EquipmentFlags.DisplayCard = True) and
      (hwtemp.DisplayCardData.Interface_ = PlayerComputerConfig.GPUIntf) then
    begin
      selectcomputer.SelectValues.Add(Playerband.GearList.Hardware.HWItem
        [u].Proto);
    end;
  end;

  if selectcomputer.Execute('Select gpu', 'Select gpu', val) then
  begin
    hwitemtemp := Playerband.GearList.Hardware.Add;
    hwitemtemp.Proto := PlayerComputerConfig.GPUProto;
    hwitemtemp.Title := PlayerComputerConfig.GPUProto;
    // remove new cpu
    for u := 0 to Playerband.GearList.Hardware.Count - 1 do
    begin
      if (Playerband.GearList.Hardware.HWItem[u].Proto = selectcomputer.
        SelectValues[val]) then
      begin
        itemind := u;
        break;
      end;
    end;
    debug('gpu index = ' + IntToStr(itemind));
    Playerband.GearList.Hardware.Delete(itemind);
    PlayerComputerConfig.GPUProto := selectcomputer.SelectValues[val];;
    hwtemp := LocateGearItem(PlayerComputerConfig.GPUProto);
    messager.MessageDlg('You have successfully replaced your gpu with ' +
      PlayerComputerConfig.GPUProto, mtInformation, [mbOK], 0);
    // spSkinTextDialog1.Execute;
    UpdateComputer;
    game_updateplayerdata;

  end;

end;

procedure TForm33.btnoverclockClick(Sender: TObject);
var
  cpu: IXMLGearItemType;
begin
  cpu := GetGearItem(PlayerComputerConfig.CPUProto);
  ocinterface.spSkinSlider1.MinValue := cpu.ProcessorData.TurboClock;
  ocinterface.spSkinSlider1.MaxValue := cpu.ProcessorData.TurboClock + 1500;
  ocinterface.spSkinSlider1.Value := cpu.ProcessorData.TurboClock;
  ocinterface.showmodal;
  if ocinterface.modalresult = mrOk then
  begin
    PlayerComputerConfig.CPUTurboClock := ocinterface.spSkinSlider1.Value;
    UpdateComputer;
  end;

end;

procedure TForm33.Manuallyaddnewartists1Click(Sender: TObject);
var
  year: string;
begin
  year := InputBox('enter year', 'enter the year', '');
  addnewartists('1.1.' + year);
end;

procedure TForm33.Updatelabelpredefpools1Click(Sender: TObject);
var
  i, j: integer;
  findlabel: IXMLRecordLabelType;
begin
  for i := 0 to gamerecordlabels.Count - 1 do
  begin
    findlabel := FindRecordLabel(gamerecordlabels.RecordLabel[i].Name,
      PreDefRecordLabels);
    if findlabel <> nil then
    begin
      if gamerecordlabels.RecordLabel[i].PredefDiscoGraphy.Count <>
        findlabel.PredefDiscoGraphy.Count then
      begin
        debug('Found new releases on "' + gamerecordlabels.RecordLabel[i]
          .Name + '"');
        Updatelabelpredefs(gamerecordlabels.RecordLabel[i], findlabel,
          gamerecordlabels.RecordLabel[i].PredefDiscoGraphy.Count);

      end;
    end;
  end;
end;

procedure TForm33.GenerateLiveSet1Click(Sender: TObject);
var
  u: integer;
var
  artist: IXMLBandType;
var
  themix: Ixmllivesettype;
begin
  u := random(gameartists.Count);
  artist := gameartists.Band[u];
  themix := generatemix(artist, game_date);
  Update_Livesets;
end;

procedure TForm33.livesetlistListBoxClick(Sender: TObject);
var
  theset: Ixmllivesettype;
var
  z: integer;
begin
  theset := gamelivesets.LiveSet.Items[livesetlist.ItemIndex];
  livesetinfo.Clear;

  livesetinfo.Lines.Add(theset.artist + ' - ' + theset.Name);
  livesetinfo.Lines.Add('');
  livesetinfo.Lines.Add('BPM: ' + IntToStr(theset.Global_bpm));
  livesetinfo.Lines.Add('Length: ' + FormatDurationHourMinSec
    (theset.Total_length));
  if theset.Type_ = 'radio_show' then
  begin
    livesetinfo.Lines.Add('Aired: ' + theset.PerformDate + ' @ ' +
      theset.VenueData);
  end
  else if theset.Type_ = 'studio_mix' then
    livesetinfo.Lines.Add('Recorded: ' + theset.PerformDate);

  livesetinfo.Lines.Add('');
  livesetinfo.Lines.Add('Tracklist: ');
  livesetinfo.Lines.Add('');
  for z := 0 to theset.Tracklist.Count - 1 do
  begin
    livesetinfo.Lines.Add(GetTrackListString(z, theset.Tracklist.Track[z]));
  end;
end;

procedure TForm33.ListUnreleasedTracks1Click(Sender: TObject);
var
  X, Y, z, unrel, u: integer;
  unreleaseds, tracks: TStrings;
  perffreq64, perfstarttime64: int64;
begin

end;

function GetSongRelease(song: IXMLSongtype; start: integer;
  var lastrelease: integer): IXMLReleaseType;
var
  X, Y, u: integer;
begin
  Result := nil;
  for u := start to gamereleases.Count - 1 do
  begin
    for X := 0 to gamereleases.Release[u].Tracklist.Count - 1 do
    begin
      for Y := 0 to gamereleases.Release[u].Tracklist.Disc[X].Count - 1 do
      begin
        if (song.SongUID = gamereleases.Release[u].Tracklist.Disc[X].Track[Y]
          .SongUID) and (gamereleases.Release[u].FormatSubtype <> 'Mix') and
          (gamereleases.Release[u].FormatSubtype <> 'Radio Show') then
        begin
          Result := gamereleases.Release[u];
          lastrelease := u;
          exit;
        end;
      end;
    end;
  end;
end;

function CheckSongISReleased(song: IXMLSongtype; start: integer;
  var lastrelease: integer): boolean;
var
  X, Y, u: integer;
begin
  Result := False;
  for u := start to gamereleases.Count - 1 do
  begin
    for X := 0 to gamereleases.Release[u].Tracklist.Count - 1 do
    begin
      for Y := 0 to gamereleases.Release[u].Tracklist.Disc[X].Count - 1 do
      begin
        if (song.SongUID = gamereleases.Release[u].Tracklist.Disc[X].Track[Y]
          .SongUID) and (gamereleases.Release[u].FormatSubtype <> 'Mix') and
          (gamereleases.Release[u].FormatSubtype <> 'Radio Show') then
        begin
          Result := True;
          lastrelease := u;
          exit;
        end;
      end;
    end;
  end;
end;

procedure MarkSongWithUID(song: IXMLSongtype; start: integer;
  var lastrelease: integer);
var
  X, Y, u: integer;
begin
  form11.ProgressBar2.Max := gamereleases.Count - 1;

  for u := start to gamereleases.Count - 1 do
  begin
    form11.ProgressBar2.Position := u;
    for X := 0 to gamereleases.Release[u].Tracklist.Count - 1 do
    begin
      for Y := 0 to gamereleases.Release[u].Tracklist.Disc[X].Count - 1 do
      begin
        if (song.SongUID = gamereleases.Release[u].Tracklist.Disc[X].Track[Y]
          .SongUID) and (gamereleases.Release[u].FormatSubtype <> 'Mix') and
          (gamereleases.Release[u].FormatSubtype <> 'Radio Show') and
          (song.releaseuid = '') then
        begin
          debug('Marked: ' + BuildTrackTitle(song));
          song.releaseuid := gamereleases.Release[u].releaseuid;
          lastrelease := u;
          exit;
        end
        else if (song.SongUID = gamereleases.Release[u].Tracklist.Disc[X].Track
          [Y].SongUID) and (gamereleases.Release[u].FormatSubtype <> 'Mix') and
          (gamereleases.Release[u].FormatSubtype <> 'Radio Show') and
          (song.releaseuid <> '') then
        begin
          lastrelease := u;
          exit;
        end;
      end;
    end;
  end;
end;

procedure TForm33.MarksongswithreleaseUID1Click(Sender: TObject);
var
  u: integer;
var
  start: integer;
  lastrelease: integer;
  chek: boolean;
  unrelcnt, cnt: integer;
begin
  form11.Show;
  form11.Timer1.Enabled := True;
  form11.ProgressBar1.Max := gamesongs.Count;
  form11.subsubdesc.Caption := '';

  cnt := 0;
  start := 0;
  for u := 0 to gamesongs.Count - 1 do
  begin
    application.ProcessMessages;
    form11.ProgressBar1.Position := u;
    form11.descr.Caption := BuildTrackTitle(gamesongs.song[u]);
    chek := CheckSongISReleased(gamesongs.song[u], start, lastrelease);
    MarkSongWithUID(gamesongs.song[u], start, lastrelease);
    if gamesongs.song[u].releaseuid <> '' then
      Inc(cnt)
    else
      Inc(unrelcnt);
    if (gamesongs.song[u].releaseuid = '') and (chek = True) then
    begin
      debug('Song is released despite UID... ' +
        BuildTrackTitle(gamesongs.song[u]));
    end;
    start := lastrelease;
  end;
  form11.hide;
  debug(IntToStr(cnt) + ' songs marked, ' + IntToStr(unrelcnt) +
    ' songs not marked.');
end;

procedure TForm33.Generatereleasefromunreleasedtreacks1Click(Sender: TObject);
begin
  processunreleasedtrackstolabel(game_date);
end;

procedure TForm33.Listunreleasedtracksdebug1Click(Sender: TObject);
var
  X, Y, z, unrel, u: integer;
  unreleaseds, tracks: TStrings;
  perffreq64, perfstarttime64: int64;
begin
  StartOperationTimeMeasurement(perfstarttime64, perffreq64);
  unrel := 0;
  for X := 0 to gamesongs.Count - 1 do
  begin
    if gamesongs.song[X].releaseuid = '' then
      Inc(unrel);
  end;

  EndOperationTimeMeasurement(perfstarttime64, perffreq64,
    IntToStr(unrel) + ' unreleased tracks');
end;

procedure TForm33.MarkradioshowswithID1Click(Sender: TObject);
var
  i, z, j: integer;

begin
  for i := 0 to TheRadioShows.Count - 1 do
  begin
    for z := 0 to TheRadioShows.RadioShowList[i].Count - 1 do
    begin
      for j := 0 to gamelivesets.LiveSet.Count - 1 do
      begin
        if Pos(TheRadioShows.RadioShowList[i].RadioShow[z].ShowName,
          gamelivesets.LiveSet.Items[j].Name) <> 0 then
        begin
          gamelivesets.LiveSet.Items[j].RadioShowID :=
            TheRadioShows.RadioShowList[i].RadioShow[z].UniqueID;
          debug('Marked: ' + gamelivesets.LiveSet.Items[j].Name + ' with ' +
            TheRadioShows.RadioShowList[i].RadioShow[z].UniqueID);
        end;
      end;

    end;

  end;
end;

procedure TForm33.Fixincorrectvolumeseries1Click(Sender: TObject);
var
  X, i: integer;
  artist: string;
  volume: integer;
begin
  form11.Show;
  form11.Timer1.Enabled := True;
  form11.ProgressBar1.Max := gameartists.Count;
  form11.ProgressBar2.Max := gamereleases.Count;
  form11.subsubdesc.Caption := '';

  for X := 0 to gameartists.Count - 1 do
  begin
    volume := 0;
    if (gameartists.Band[X].BandMainGenre = Playerband.BandMainGenre) and
      (gameartists.Band[X].BandSubGenre = Playerband.BandSubGenre) then
    begin

      for i := 0 to gamereleases.Count - 1 do
      begin
        application.ProcessMessages;
        form11.ProgressBar1.Position := X;
        form11.ProgressBar2.Position := i;

        if (gamereleases.Release[i].CompilationSeries = 'Unreleased Tracks') and
          (gamereleases.Release[i].artist = gameartists.Band[X].Name) then
        begin
          gamereleases.Release[i].CompilationVolume := volume;
          gamereleases.Release[i].Title := 'Unreleased Tracks Volume ' +
            IntToStr(gamereleases.Release[i].CompilationVolume + 1);
          debug(GetReleaseTitle(gamereleases.Release[i],
            gamerecordlabels, False));
          Inc(volume);
        end;
      end;
    end;
  end;

  form11.hide;
end;

procedure TForm33.UpdateartistdataManual1Click(Sender: TObject);
var
  artistind: integer;
  i: integer;
  artistindsrc: integer;
  foundwithalias, foundwithaliassrc: boolean;
  z, aliasind, aliasindsrc: integer;
  Name: string;
  newalias: IXMLAliasType;
begin
  name := InputBox('Enter name', 'Enter name', '');
  artistindsrc := GetArtistIndex(name, predefartists, foundwithaliassrc,
    aliasindsrc);
  artistind := GetArtistIndex(name, gameartists, foundwithalias, aliasind);

  if gameartists.Band[artistind].Alt_Aliases.Count <> predefartists.Band
    [artistindsrc].Alt_Aliases.Count then
  begin
    debug('Updating aliases... ');
    gameartists.Band[artistind].Alt_Aliases.Clear;
    for z := 0 to predefartists.Band[artistindsrc].Alt_Aliases.Count - 1 do
    begin
      newalias := gameartists.Band[artistind].Alt_Aliases.Add;
      newalias.Text := predefartists.Band[artistindsrc]
        .Alt_Aliases.Alias[z].Text;
      newalias.Diff_genre := predefartists.Band[artistindsrc].Alt_Aliases.Alias
        [z].Diff_genre;
      newalias.AliasIsGroup := predefartists.Band[artistindsrc]
        .Alt_Aliases.Alias[z].AliasIsGroup;
      newalias.HideMembersInTitle := predefartists.Band[artistindsrc]
        .Alt_Aliases.Alias[z].HideMembersInTitle;
      newalias.AliasProfile := predefartists.Band[artistindsrc]
        .Alt_Aliases.Alias[z].AliasProfile;
      newalias.GroupMemberLoopback := predefartists.Band[artistindsrc]
        .Alt_Aliases.Alias[z].GroupMemberLoopback;
      debug('Re-adding: ' + newalias.Text);

    end;
  end
end;

procedure TForm33.RegenerateSelectedrelease1Click(Sender: TObject);
var
  scenetemp: IXMLscenereleasetype;
var
  Release: IXMLReleaseType;
begin
  Release := FindReleaseByUID(gamerecordlabels, gamereleases,
    scenereltemp.ReleaseSrc);

  scenetemp := CreateSceneRelease(Release, gamescenegroups, gamescenereleases,
    gamerecordlabels, strtodate(Release.ReleaseDate), gamesongs);
end;

end.
