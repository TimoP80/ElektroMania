 unit DataEditor;

interface

uses
  Winapi.Windows,
  releaseSchedules,
  modinfo, Engine_RadioShowScheduler, JvBaseDlg,
  JvSelectDirectory, Xml.XMLDoc, Vcl.ExtDlgs, SkinCtrls,
  DiscoGSApiLocal, DbxLoader, Editor_RadioShowSettings, Vcl.ComCtrls, SynEdit,
  Vcl.CheckLst, GR32_Image, GR32, GR32_Layers, GR32_RangeBars, GR32_LowLevel,
  GR32_System, GR32_Containers, GR32_RepaintOpt, GR32_Resamplers,
  GDIPCheCKitem, XMLExportData, Engine_HArdwareCPUFunctions,

  DiscoGSResponse,
  JclShell, PreDefinedLiveSets, System.Masks,
  GPUDefinitions,strutils_,
  DwsSynEditUtils,
  Engine_modmanager, Vcl.clipbrd, Game_DiaryActionEngine,
  gameengineconfig,
  Engine_Scenerator,
  MusicSceneDB,
  Scenegroups, genres,
  vfsengine, CPUDefinitions,
  MusicStores, MusicReleaseTypes,
  System.DateUtils,
  NameGenDataBase,
  textdbmapping,
  CompilationNames,
  softwareequipment,
  hardwareequipment,
  equipmentcategories,
  JclFileUtils,
  JclStrings,
  DataCompiler,
  System.SysUtils,
  songnames,
  Winapi.Messages,
  RecordLabels,
  artistpool_predefined,
  Engine_filesystemfunctions, predefinedreleases,
  predefined_songs,
  Engine_Websitesystem,
  artistnames_random,
  namegenerator,
  countries,
  System.Variants,
  releasegeneratorstructures,
  SampleLibraries,
  System.Classes,
  helptext,
  Vcl.Graphics,
  Vcl.Controls,
  Vcl.Forms,
  Vcl.Dialogs,
  Vcl.StdCtrls,

  Vcl.Menus,

  Vcl.ExtCtrls,
  Xml.xmldom,
  Xml.XMLIntf,
  System.SyncObjs, System.Threading,
  spDialogs, Vcl.Grids,
  Vcl.ValEdit, VCL.XPMan, DynamicSkinForm, dsaadapter, Vcl.ImgList, SynEditHighlighter,
  SynHighlighterPas, SynCompletionProposal, System.ImageList,
  SynEditCodeFolding, Xml.Win.msxmldom;

const
  MAXTEXTLEN = 255;

const
  (*
    All
    Computer Cases
    Computer Packages
    Display Cards
    DJ Equipment
    Hard Disks
    Memory
    Microphones
    Mixers
    Processors
    Synths
  *)
  DISPLAY_FLAGS_ALL = 0;
  DISPLAY_FLAGS_COMPUTERCASES = 1;
  DISPLAY_FLAGS_COMPUTERPACKAGES = 2;
  DISPLAY_FLAGS_DISPLAYCARDS = 3;
  DISPLAY_FLAGS_DJEQUIPMENT = 4;
  DISPLAY_FLAGS_HARDDISKS = 5;
  DISPLAY_FLAGS_MEMORY = 6;
  DISPLAY_FLAGS_MICROPHONES = 7;
  DISPLAY_FLAGS_MIXERS = 8;
  DISPLAY_FLAGS_CPUS = 9;
  DISPLAY_FLAGS_SYNTHS = 10;

type
  TForm3 = class(TForm)
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    TabSheet2: TTabSheet;
    Button1: TButton;
    Button2: TButton;
    Label1: TLabel;
    ListBox1: TListBox;
    Label2: TLabel;
    ListBox2: TListBox;
    GroupBox1: TGroupBox;
    Button3: TButton;
    Button4: TButton;
    Button5: TButton;
    Button6: TButton;
    Label3: TLabel;
    Label4: TLabel;
    genrename: TEdit;
    bpmmin: TEdit;
    bpmmax: TEdit;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    lengthmin: TEdit;
    Label8: TLabel;
    lengthmax: TEdit;
    Label9: TLabel;
    Label10: TLabel;
    popul: TEdit;
    Label11: TLabel;
    popmod: TEdit;
    minlen: TLabel;
    maxlen: TLabel;
    TabSheet3: TTabSheet;
    TabSheet4: TTabSheet;
    TabSheet5: TTabSheet;
    TabSheet6: TTabSheet;
    Label12: TLabel;
    ListBox3: TListBox;
    Button7: TButton;
    Button8: TButton;
    GroupBox2: TGroupBox;
    Label13: TLabel;
    memberlist: TListBox;
    Button9: TButton;
    Button10: TButton;
    Label14: TLabel;
    bandname: TEdit;
    Label15: TLabel;
    altaliases: TListBox;
    Button11: TButton;
    Button12: TButton;
    PopupMenu1: TPopupMenu;
    Editbandmemberdata1: TMenuItem;
    soloproject: TCheckBox;
    Label16: TLabel;
    countrylist: TListBox;
    GroupBox3: TGroupBox;
    citylist: TListBox;
    Button13: TButton;
    Button14: TButton;
    Label17: TLabel;
    cityname: TEdit;
    hasstates: TCheckBox;
    Label18: TLabel;
    countryname: TEdit;
    Label19: TLabel;
    firstnamesid: TComboBox;
    Label20: TLabel;
    lastnamesid: TComboBox;
    Button15: TButton;
    Button16: TButton;
    Label21: TLabel;
    population: TEdit;
    Label22: TLabel;
    shortcode: TEdit;
    stateslabel: TLabel;
    statesel: TComboBox;
    Label23: TLabel;
    cityID: TEdit;
    Label24: TLabel;
    bandstartyear: TEdit;
    Label25: TLabel;
    bandmaingenre: TComboBox;
    Label26: TLabel;
    bandsubgenre: TComboBox;
    CheckBox1: TCheckBox;
    Label27: TLabel;
    starpower: TLabel;
    Label28: TLabel;
    maingenrelist2: TComboBox;
    artistnamelist: TListBox;
    Label29: TLabel;
    GroupBox4: TGroupBox;
    Label30: TLabel;
    Edit1: TEdit;
    Button17: TButton;
    Label31: TLabel;
    ComboBox2: TComboBox;
    CheckBox2: TCheckBox;
    countrylist2: TComboBox;
    CheckBox3: TCheckBox;
    subgenre: TComboBox;
    TabSheet10: TTabSheet;
    Button18: TButton;
    Button19: TButton;
    Button20: TButton;
    Label32: TLabel;
    songnameslist: TListBox;
    Label33: TLabel;
    songnamegenrelist: TComboBox;
    GroupBox5: TGroupBox;
    Label34: TLabel;
    Edit2: TEdit;
    Button21: TButton;
    Button22: TButton;
    Button23: TButton;
    Button24: TButton;
    Label35: TLabel;
    Label36: TLabel;
    Button25: TButton;
    TabSheet11: TTabSheet;
    TabSheet12: TTabSheet;
    Label37: TLabel;
    ListBox4: TListBox;
    Button26: TButton;
    Button27: TButton;
    Label38: TLabel;
    Edit3: TEdit;
    Label39: TLabel;
    Edit4: TEdit;
    Label40: TLabel;
    ListBox5: TListBox;
    Button28: TButton;
    Button29: TButton;
    GroupBox6: TGroupBox;
    Label41: TLabel;
    CheckBox4: TCheckBox;
    Edit5: TEdit;
    Label42: TLabel;
    Edit6: TEdit;
    Label43: TLabel;
    Edit7: TEdit;
    Label45: TLabel;
    Edit9: TEdit;
    songslist: TListBox;
    Button30: TButton;
    Button31: TButton;
    GroupBox7: TGroupBox;
    Label46: TLabel;
    songartist: TComboBox;
    Label47: TLabel;
    songtitle: TEdit;
    isremix: TCheckBox;
    Label48: TLabel;
    versionname: TEdit;
    Label49: TLabel;
    genre: TComboBox;
    Label50: TLabel;
    songbpm: TEdit;
    Label51: TLabel;
    durationprev: TLabel;
    Label53: TLabel;
    Label52: TLabel;
    songrecordqual: TEdit;
    Label54: TLabel;
    vocalist: TComboBox;
    hasvocals: TCheckBox;
    Label55: TLabel;
    remixer: TComboBox;
    songqual: TEdit;
    songlength: TEdit;
    Label56: TLabel;
    composeyear: TEdit;
    alt_aliases: TComboBox;
    songusesalias: TCheckBox;
    Button32: TButton;
    PopupMenu2: TPopupMenu;
    Generateremixesfromthissong1: TMenuItem;
    Button33: TButton;
    Label57: TLabel;
    Button34: TButton;
    Button35: TButton;
    GroupBox8: TGroupBox;
    Label58: TLabel;
    labelname: TEdit;
    Label59: TLabel;
    founded: TEdit;
    TabSheet13: TTabSheet;
    Label60: TLabel;
    managerslist: TListBox;
    Button36: TButton;
    Button37: TButton;
    GroupBox9: TGroupBox;
    Label61: TLabel;
    Label62: TLabel;
    Label63: TLabel;
    cdrelcode: TEdit;
    digitalrelcode: TEdit;
    vinylrelcode: TEdit;
    PageControl2: TPageControl;
    TabSheet15: TTabSheet;
    Label69: TLabel;
    Label70: TLabel;
    Label71: TLabel;
    releasemaingenre: TComboBox;
    releasesubgenre: TComboBox;
    releaseonlyflag: TCheckBox;
    staffsize: TEdit;
    TabSheet16: TTabSheet;
    Label64: TLabel;
    contactinfo: TEdit;
    signedartists: TListBox;
    Label72: TLabel;
    artistname: TComboBox;
    Label73: TLabel;
    Label74: TLabel;
    signedsince: TEdit;
    contractexpires: TEdit;
    Button40: TButton;
    Button41: TButton;
    Button42: TButton;
    Button43: TButton;
    Button44: TButton;
    artistgenre: TLabel;
    cdrelcodeprev: TLabel;
    vinylrelcodeprev: TLabel;
    digitalrelcodeprev: TLabel;
    Label75: TLabel;
    releaseslist: TListBox;
    Button46: TButton;
    Button47: TButton;
    Label76: TLabel;
    relartistlist: TComboBox;
    VAFlag: TCheckBox;
    Label77: TLabel;
    reltitle: TEdit;
    usesublabel: TCheckBox;
    relrecordlabel: TComboBox;
    Label78: TLabel;
    sublabelsel: TComboBox;
    PageControl3: TPageControl;
    TabSheet7: TTabSheet;
    TabSheet8: TTabSheet;
    tracklist: TListBox;
    Button48: TButton;
    Button49: TButton;
    Button50: TButton;
    Label79: TLabel;
    runtimelab: TLabel;
    labelhypetext: TMemo;
    Button51: TButton;
    Label81: TLabel;
    tracknamestring: TEdit;
    dynamictrack: TCheckBox;
    Label82: TLabel;
    trkgenerate: TComboBox;
    TabSheet9: TTabSheet;
    Label83: TLabel;
    reldate: TEdit;
    Label84: TLabel;
    relgenre: TComboBox;
    Label85: TLabel;
    releaseformat: TComboBox;
    Label86: TLabel;
    Label87: TLabel;
    Label88: TLabel;
    disclist: TListBox;
    picktrack: TButton;
    numdiscs: TLabel;
    Button53: TButton;
    Button54: TButton;
    Button55: TButton;
    hascoproducers: TCheckBox;
    selectedtrack: TLabel;
    Button52: TButton;
    tracksrc: TComboBox;
    Label44: TLabel;
    generateparam: TEdit;
    Label80: TLabel;
    relnum: TEdit;
    Button45: TButton;
    artistnamecount: TLabel;
    Label90: TLabel;
    Button56: TButton;
    Label89: TLabel;
    Edit8: TEdit;
    Label91: TLabel;
    maxtracksperside: TLabel;
    CheckBox5: TCheckBox;
    CheckBox6: TCheckBox;
    digitalformatmenu: TPopupMenu;
    Editproperties1: TMenuItem;
    Label92: TLabel;
    maxlength: TLabel;
    digitalformatslabel: TLabel;
    digitalformatlist: TListBox;
    adddigiform: TButton;
    deletedigiform: TButton;
    releasealias: TCheckBox;
    rel_aliases: TComboBox;
    Button59: TButton;
    Button60: TButton;
    Label94: TLabel;
    artistcnt: TLabel;
    Button61: TButton;
    Button62: TButton;
    Button63: TButton;
    Button64: TButton;
    TabSheet17: TTabSheet;
    Button66: TButton;
    Label95: TLabel;
    tplmaingenre: TListBox;
    Label96: TLabel;
    tplsubgenrelist: TListBox;
    Button67: TButton;
    Button68: TButton;
    Button69: TButton;
    Button70: TButton;
    Label97: TLabel;
    tpllist: TListBox;
    Button71: TButton;
    Button72: TButton;
    Label98: TLabel;
    tplreltypeslist: TComboBox;
    GroupBox10: TGroupBox;
    tpldisclist: TListBox;
    Label99: TLabel;
    Label100: TLabel;
    tpltracklist: TListBox;
    Button73: TButton;
    Button74: TButton;
    Button75: TButton;
    Button76: TButton;
    Label101: TLabel;
    tmpdesc: TEdit;
    Label102: TLabel;
    namefmt: TEdit;
    aliasdifgenre: TCheckBox;
    ovrgenre: TComboBox;
    Label103: TLabel;
    TheAliasname: TEdit;
    Button77: TButton;
    songgenerator: TPopupMenu;
    GenerateSongsforthisartist1: TMenuItem;
    Button79: TButton;
    TabSheet18: TTabSheet;
    PageControl4: TPageControl;
    TabSheet19: TTabSheet;
    TabSheet20: TTabSheet;
    TabSheet21: TTabSheet;
    Button85: TButton;
    releaseisCDR: TCheckBox;
    TabSheet22: TTabSheet;
    Image1: TImage;
    Button86: TButton;
    Button87: TButton;
    TabSheet23: TTabSheet;
    Image2: TImage;
    Button88: TButton;
    Button89: TButton;
    OpenPictureDialog1: TOpenPictureDialog;
    Bevel1: TBevel;
    Bevel2: TBevel;
    TabSheet24: TTabSheet;
    Image3: TImage;
    Button90: TButton;
    Button91: TButton;
    TabSheet25: TTabSheet;
    Button65: TButton;
    Button92: TButton;
    Button93: TButton;
    Button58: TButton;
    Label108: TLabel;
    Label109: TLabel;
    Bevel3: TBevel;
    Label110: TLabel;
    featur: TEdit;
    TabSheet26: TTabSheet;
    Label112: TLabel;
    relcoproducers: TListBox;
    Button96: TButton;
    Button97: TButton;
    worldpop: TLabel;
    countrypop: TLabel;
    Button98: TButton;
    Button99: TButton;
    Button100: TButton;
    ext: TEdit;
    Label114: TLabel;
    Label115: TLabel;
    thename: TEdit;
    Button101: TButton;
    Label116: TLabel;
    retailprice: TEdit;
    Button102: TButton;
    Label117: TLabel;
    pricepertrack: TEdit;
    retailsetbutton: TButton;
    Button104: TButton;
    Button105: TButton;
    Button106: TButton;
    Button103: TButton;
    Label118: TLabel;
    textdblist: TListBox;
    TextDBXML: TXMLDocument;
    Button109: TButton;
    Button110: TButton;
    PageControl5: TPageControl;
    TabSheet27: TTabSheet;
    TabSheet28: TTabSheet;
    Label119: TLabel;
    Label120: TLabel;
    Label121: TLabel;
    staticstringlist: TListBox;
    Button107: TButton;
    Button108: TButton;
    sstridname: TEdit;
    sstrtext: TMemo;
    Label122: TLabel;
    Label123: TLabel;
    Label124: TLabel;
    rndstringslist: TListBox;
    Button111: TButton;
    Button112: TButton;
    rndID: TEdit;
    rndstrtext: TMemo;
    Label125: TLabel;
    grpstringslist: TListBox;
    Button113: TButton;
    Button114: TButton;
    Button115: TButton;
    update: TButton;
    TabSheet29: TTabSheet;
    Label104: TLabel;
    Label105: TLabel;
    Label106: TLabel;
    Label107: TLabel;
    maincategorylist: TListBox;
    Button81: TButton;
    Button82: TButton;
    subcategorylist: TListBox;
    scatname: TEdit;
    mcatname: TEdit;
    Button83: TButton;
    Button84: TButton;
    Label126: TLabel;
    mcatID: TEdit;
    scatID: TEdit;
    Label127: TLabel;
    Label128: TLabel;
    hwlist: TListBox;
    Button116: TButton;
    Button117: TButton;
    GroupBox11: TGroupBox;
    Label129: TLabel;
    hwmanufacturer: TComboBox;
    Label130: TLabel;
    hwmodelname: TEdit;
    Label131: TLabel;
    hwbaseprice: TEdit;
    pricedynamic: TCheckBox;
    Label134: TLabel;
    manufacturstart: TEdit;
    dynpricegrp: TGroupBox;
    pricechangelist: TListBox;
    Button118: TButton;
    Button119: TButton;
    Label132: TLabel;
    pricevalue: TEdit;
    Label133: TLabel;
    priceyear: TEdit;
    manufacturend: TEdit;
    Label135: TLabel;
    Label138: TLabel;
    hwcategory: TComboBox;
    Label139: TLabel;
    manufacturlist: TListBox;
    Label140: TLabel;
    Edit12: TEdit;
    Button120: TButton;
    Button121: TButton;
    PageControl6: TPageControl;
    eqdescription: TTabSheet;
    hwdesc: TMemo;
    TabSheet31: TTabSheet;
    Label137: TLabel;
    diaryactionchoose: TComboBox;
    Label141: TLabel;
    txtprev: TLabel;
    TabSheet32: TTabSheet;
    flag_synth: TCheckBox;
    flag_effect: TCheckBox;
    flag_computer: TCheckBox;
    flag_sequencer: TCheckBox;
    flag_workstation: TCheckBox;
    synthesisflags: TGroupBox;
    synthesis_analog: TRadioButton;
    synthesis_digital: TRadioButton;
    synthesis_hybrid: TRadioButton;
    flag_drummachine: TCheckBox;
    flag_sampler: TCheckBox;
    flag_midictrl: TCheckBox;
    flag_midicable: TCheckBox;
    flag_pcisoundcard: TCheckBox;
    flag_usbsoundcard: TCheckBox;
    flag_harddrive: TCheckBox;
    flag_processor: TCheckBox;
    flag_memorymodule: TCheckBox;
    synthesis_none: TRadioButton;
    synthesis_virtual: TRadioButton;
    inputspage: TTabSheet;
    Label136: TLabel;
    attachedhardware: TTabSheet;
    hasinputoutput: TCheckBox;
    hasattached: TCheckBox;
    connectors: TListBox;
    Label142: TLabel;
    Label143: TLabel;
    directiontype: TComboBox;
    interfacetype: TComboBox;
    Button122: TButton;
    Button123: TButton;
    Label144: TLabel;
    input_name: TEdit;
    TabSheet33: TTabSheet;
    flag_djcontrollermidi: TCheckBox;
    flag_vinylturntable: TCheckBox;
    flag_cdturntable: TCheckBox;
    flag_digitalturntable: TCheckBox;
    flag_powersupply: TCheckBox;
    flag_audiocable: TCheckBox;
    flag_xlraudio: TCheckBox;
    flag_mixer: TCheckBox;
    Label145: TLabel;
    attachmentlist: TListBox;
    Label146: TLabel;
    productlist: TComboBox;
    Label147: TLabel;
    IOConnectorList: TComboBox;
    Button124: TButton;
    Button125: TButton;
    Label148: TLabel;
    inputid: TEdit;
    synthdata: TTabSheet;
    flag_haskeyboard: TCheckBox;
    processordata: TTabSheet;
    hddata: TTabSheet;
    memorydata: TTabSheet;
    Label149: TLabel;
    oscList: TListBox;
    Button126: TButton;
    Button127: TButton;
    Label150: TLabel;
    filterlist: TListBox;
    Button128: TButton;
    Button129: TButton;
    Label151: TLabel;
    oscname: TEdit;
    Label152: TLabel;
    osctype: TComboBox;
    Label153: TLabel;
    osccnt: TEdit;
    Label154: TLabel;
    filterdb: TComboBox;
    Label155: TLabel;
    filtertype: TComboBox;
    Label156: TLabel;
    polyphony: TEdit;
    flagmonophonic: TCheckBox;
    Label157: TLabel;
    cpuspeed: TEdit;
    Label158: TLabel;
    numcores: TEdit;
    Label159: TLabel;
    l1data: TEdit;
    Label160: TLabel;
    l1code: TEdit;
    Label161: TLabel;
    l2cache: TEdit;
    Label162: TLabel;
    cpusocket: TComboBox;
    Label163: TLabel;
    cputechlist: TCheckListBox;
    Button131: TButton;
    Label164: TLabel;
    hdcapacity: TEdit;
    Label165: TLabel;
    hdinterface: TComboBox;
    Label166: TLabel;
    seektime: TEdit;
    Label167: TLabel;
    cachesize: TComboBox;
    externalflag: TCheckBox;
    Label168: TLabel;
    rpmvalue: TComboBox;
    Label169: TLabel;
    memsize: TEdit;
    Label170: TLabel;
    ramtype: TComboBox;
    Label171: TLabel;
    Label172: TLabel;
    memspd: TComboBox;
    cl: TComboBox;
    GroupBox12: TGroupBox;
    Label173: TLabel;
    tcl: TEdit;
    Label174: TLabel;
    trcd: TEdit;
    Label175: TLabel;
    trp: TEdit;
    Label176: TLabel;
    tras: TEdit;
    eccflag: TCheckBox;
    Button132: TButton;
    Button133: TButton;
    flag_videocard: TCheckBox;
    flag_speakers: TCheckBox;
    flag_microphone: TCheckBox;
    computerdata: TTabSheet;
    Label177: TLabel;
    cdatacpusocket: TComboBox;
    Label178: TLabel;
    cdatainstalledcpu: TComboBox;
    Label179: TLabel;
    cdataosplatformfilter: TComboBox;
    cdataOS: TComboBox;
    Label180: TLabel;
    gpumodel: TComboBox;
    Label181: TLabel;
    memslotcnt: TEdit;
    Button134: TButton;
    Button135: TButton;
    Label182: TLabel;
    memtype: TComboBox;
    speakerdata: TTabSheet;
    Label183: TLabel;
    freqlo: TEdit;
    Label184: TLabel;
    freqhi: TEdit;
    Label185: TLabel;
    rms: TEdit;
    Label186: TLabel;
    speakertype: TComboBox;
    Label187: TLabel;
    numspeakers: TComboBox;
    subwooferflag: TCheckBox;
    surroundflag: TCheckBox;
    displaycarddata: TTabSheet;
    Label188: TLabel;
    vcgpuintf: TComboBox;
    Label189: TLabel;
    vcchip: TComboBox;
    Label190: TLabel;
    corefreq: TEdit;
    Label191: TLabel;
    membandwidth: TLabel;
    Label193: TLabel;
    pixfillrate: TLabel;
    Label192: TLabel;
    Label194: TLabel;
    texfillrate: TLabel;
    membus: TEdit;
    Label196: TLabel;
    membuswidth: TComboBox;
    Label197: TLabel;
    ROPs: TEdit;
    Label198: TLabel;
    shaders: TEdit;
    dxver: TComboBox;
    Label199: TLabel;
    Label200: TLabel;
    shaderver: TComboBox;
    gpuintf: TComboBox;
    Label201: TLabel;
    TMUs: TEdit;
    Label202: TLabel;
    gpumemtype: TComboBox;
    Button136: TButton;
    Button137: TButton;
    Label195: TLabel;
    Label204: TLabel;
    shaderops: TLabel;
    Label203: TLabel;
    shaderfreq: TEdit;
    Button138: TButton;
    Button139: TButton;
    Button140: TButton;
    TabSheet30: TTabSheet;
    Label205: TLabel;
    cgenrelist: TListBox;
    Button141: TButton;
    Label206: TLabel;
    clabellist: TListBox;
    Label207: TLabel;
    clabelcompilations: TListBox;
    Button142: TButton;
    Button143: TButton;
    Button144: TButton;
    Label208: TLabel;
    Edit13: TEdit;
    Label209: TLabel;
    Edit14: TEdit;
    Button145: TButton;
    forcelabel: TCheckBox;
    forcelabellist: TComboBox;
    fmedia: TCheckBox;
    fmediatype: TComboBox;
    Label210: TLabel;
    softwarelist: TListBox;
    Button146: TButton;
    Button147: TButton;
    TabSheet34: TTabSheet;
    Label211: TLabel;
    namegrplist: TListBox;
    Label212: TLabel;
    namegrpdata: TListBox;
    Label213: TLabel;
    nametext: TEdit;
    Button148: TButton;
    Button149: TButton;
    Button150: TButton;
    Button151: TButton;
    Button152: TButton;
    Label214: TLabel;
    namegender: TComboBox;
    Label215: TLabel;
    nametype: TComboBox;
    namecntr: TLabel;
    Label216: TLabel;
    lang_id: TEdit;
    GroupBox13: TGroupBox;
    Label217: TLabel;
    SoftwareManufact: TComboBox;
    Label218: TLabel;
    ProgramName: TEdit;
    Label219: TLabel;
    SWCategory: TComboBox;
    Label220: TLabel;
    swprice: TEdit;
    Label221: TLabel;
    swplatform: TComboBox;
    swmulticpu: TCheckBox;
    PageControl7: TPageControl;
    TabSheet35: TTabSheet;
    flag_sequencersw: TCheckBox;
    flag_os: TCheckBox;
    flag_waveeditor: TCheckBox;
    flag_tracker: TCheckBox;
    flag_modulartracker: TCheckBox;
    flag_vsteffect: TCheckBox;
    flag_vstinstrument: TCheckBox;
    TabSheet36: TTabSheet;
    TabSheet37: TTabSheet;
    Label222: TLabel;
    Label223: TLabel;
    swdiaryprev: TLabel;
    swdiarylist: TComboBox;
    swdescription: TMemo;
    Label224: TLabel;
    releaseyear: TEdit;
    Label225: TLabel;
    swdiskspace: TEdit;
    Button153: TButton;
    usesongnamegen: TCheckBox;
    sgenlist: TComboBox;
    Label226: TLabel;
    bandcash: TEdit;
    TabSheet38: TTabSheet;
    Label227: TLabel;
    musicshoplist: TListBox;
    Button154: TButton;
    Button155: TButton;
    Label228: TLabel;
    storename: TEdit;
    Label229: TLabel;
    mediatypessale: TCheckListBox;
    allowallgenres: TRadioButton;
    restrictgenres: TRadioButton;
    restrgenr: TListBox;
    availgenr: TListBox;
    Label230: TLabel;
    Label231: TLabel;
    Button156: TButton;
    Button157: TButton;
    artistfilterflag: TCheckBox;
    artistfilter: TComboBox;
    Button158: TButton;
    Label232: TLabel;
    soundlibrarylist: TListBox;
    Button159: TButton;
    Button160: TButton;
    GroupBox14: TGroupBox;
    Label233: TLabel;
    Label234: TLabel;
    Label235: TLabel;
    Label236: TLabel;
    Label238: TLabel;
    Label239: TLabel;
    libmanufacturer: TComboBox;
    libname: TEdit;
    libcategory: TComboBox;
    libprice: TEdit;
    PageControl8: TPageControl;
    TabSheet40: TTabSheet;
    Label240: TLabel;
    Label241: TLabel;
    sldiaryprev: TLabel;
    slibaction: TComboBox;
    TabSheet41: TTabSheet;
    samplelibdesc: TMemo;
    libreleaseyear: TEdit;
    libdiskspace: TEdit;
    TabSheet39: TTabSheet;
    TabSheet42: TTabSheet;
    libflags_loops: TCheckBox;
    libflags_oneshots: TCheckBox;
    libflags_ckits: TCheckBox;
    libflags_multisamples: TCheckBox;
    Label237: TLabel;
    libfolders: TListBox;
    GroupBox15: TGroupBox;
    Label243: TLabel;
    slibformat: TComboBox;
    Label244: TLabel;
    foldbpm: TEdit;
    Label245: TLabel;
    folddesc: TEdit;
    Label246: TLabel;
    foldtype: TComboBox;
    Label247: TLabel;
    foldcnt: TEdit;
    Label248: TLabel;
    fntempl: TEdit;
    Button161: TButton;
    Button162: TButton;
    Label242: TLabel;
    disccnt: TEdit;
    Label249: TLabel;
    foldname: TEdit;
    Label250: TLabel;
    sizeperloop: TEdit;
    Button163: TButton;
    totalsizemb: TLabel;
    Button164: TButton;
    applyvariance: TCheckBox;
    variancetype: TComboBox;
    TabSheet43: TTabSheet;
    Label251: TLabel;
    ad_folderlist: TListBox;
    Button166: TButton;
    Button167: TButton;
    Label252: TLabel;
    ad_filelist: TListBox;
    Button168: TButton;
    Button169: TButton;
    Label253: TLabel;
    adfile_name: TEdit;
    Label254: TLabel;
    adfile_size: TEdit;
    Label255: TLabel;
    adfolder_name: TEdit;
    Button170: TButton;
    Button171: TButton;
    importfolder: TJvSelectDirectory;
    Button172: TButton;
    TabSheet44: TTabSheet;
    Button165: TButton;
    Button173: TButton;
    Button174: TButton;
    Button175: TButton;
    TabSheet45: TTabSheet;
    productimage: TImage;
    Bevel4: TBevel;
    Button176: TButton;
    Button177: TButton;
    synthpage2: TTabSheet;
    Label256: TLabel;
    genresuited: TCheckListBox;
    TabSheet46: TTabSheet;
    Label258: TLabel;
    ListBox8: TListBox;
    Button130: TButton;
    Button178: TButton;
    synthdata2: TTabSheet;
    ROMSize: TEdit;
    Label257: TLabel;
    keybdata: TGroupBox;
    keyscount: TEdit;
    Label259: TLabel;
    keystype: TComboBox;
    velosens: TCheckBox;
    aftertouch: TCheckBox;
    usessamples: TCheckBox;
    Label260: TLabel;
    numLFOs: TEdit;
    GroupBox17: TGroupBox;
    presetmems: TListBox;
    Label261: TLabel;
    presetslots: TEdit;
    Button179: TButton;
    Button180: TButton;
    Label262: TLabel;
    presetstype: TComboBox;
    Label263: TLabel;
    multitimbral: TEdit;
    Label264: TLabel;
    oscpervoice: TEdit;
    Label265: TLabel;
    subosc: TEdit;
    Label266: TLabel;
    relstatus: TComboBox;
    Label267: TLabel;
    labelcash: TEdit;
    cashview: TLabel;
    Button181: TButton;
    TabSheet47: TTabSheet;
    Button184: TButton;
    Button185: TButton;
    Button186: TButton;
    TabSheet48: TTabSheet;
    Label268: TLabel;
    Label269: TLabel;
    songstartind: TEdit;
    songendind: TEdit;
    Button187: TButton;
    OpenDialog1: TOpenDialog;
    PopupMenu3: TPopupMenu;
    ExecuteScript1: TMenuItem;
    Button188: TButton;
    Label270: TLabel;
    reltypeavail: TEdit;
    TabSheet49: TTabSheet;
    Label271: TLabel;
    releaseworldevent: TComboBox;
    Label272: TLabel;
    discontinueworldevent: TComboBox;
    CheckBox7: TCheckBox;
    CheckBox8: TCheckBox;
    Label273: TLabel;
    genreattriblist: TListBox;
    Button189: TButton;
    Button190: TButton;
    Label274: TLabel;
    receiptmsg: TComboBox;
    Label275: TLabel;
    newslettermsg: TComboBox;
    Label276: TLabel;
    shopfounders: TListBox;
    Button191: TButton;
    Button192: TButton;
    Label277: TLabel;
    aboutus: TMemo;
    Label278: TLabel;
    worldeventmsg: TComboBox;
    Label279: TLabel;
    datefounded: TEdit;
    digitformatslist: TListBox;
    digitformatslbl: TLabel;
    availlbl: TLabel;
    digiformatslist: TComboBox;
    add_digifmt: TButton;
    orderisok: TLabel;
    newsisok: TLabel;
    wemsgok: TLabel;
    Button193: TButton;
    Button194: TButton;
    TabSheet50: TTabSheet;
    Label280: TLabel;
    scriptlist: TTreeView;
    scripteditor: TSynEdit;
    SynCompletionProposal1: TSynCompletionProposal;
    SynPasSyn1: TSynPasSyn;
    ImageList1: TImageList;
    Button195: TButton;
    Label281: TLabel;
    foundeddate: TEdit;
    Button196: TButton;
    Button197: TButton;
    Button198: TButton;
    Button199: TButton;
    Button200: TButton;
    TabSheet51: TTabSheet;
    Label282: TLabel;
    demoq: TEdit;
    Label283: TLabel;
    agelimit: TEdit;
    Button201: TButton;
    Label284: TLabel;
    generate: TComboBox;
    versionnamelbl: TLabel;
    rgversionname: TEdit;
    Button202: TButton;
    Button203: TButton;
    Label285: TLabel;
    tpldiscsrc: TComboBox;
    Button204: TButton;
    Button205: TButton;
    Button206: TButton;
    Button207: TButton;
    Label286: TLabel;
    Label287: TLabel;
    tpltracksrc: TComboBox;
    Button208: TButton;
    Button209: TButton;
    Button210: TButton;
    Button211: TButton;
    filternosubgenre: TCheckBox;
    Button212: TButton;
    Label288: TLabel;
    numstrings: TLabel;
    Label113: TLabel;
    relcoproducerslist: TComboBox;
    Label289: TLabel;
    concatenation: TComboBox;
    newaliasflag: TCheckBox;
    newaliasname: TEdit;
    useonlyjointalias: TCheckBox;
    AliasIsGroup: TCheckBox;
    editgrpbutton: TButton;
    grpmembersdisplay: TEdit;
    Label111: TLabel;
    hidegrpmembers: TCheckBox;
    Label290: TLabel;
    searchtext: TEdit;
    vocalistonly: TCheckBox;
    CheckBox9: TCheckBox;
    TabSheet52: TTabSheet;
    Label291: TLabel;
    scenegrouplist: TListBox;
    Button78: TButton;
    Button80: TButton;
    aliaspref: TCheckBox;
    Button94: TButton;
    Button95: TButton;
    Label292: TLabel;
    reclabelstatus: TLabel;
    removecontract: TButton;
    Label299: TLabel;
    compnamescoverimg: TImage;
    Button215: TButton;
    Label300: TLabel;
    volfmt: TEdit;
    preview_back: TButton;
    preview_forward: TButton;
    Label301: TLabel;
    coverimagesavail: TLabel;
    BandScript: TComboBox;
    Label302: TLabel;
    Button216: TButton;
    Button217: TButton;
    TabSheet53: TTabSheet;
    Label304: TLabel;
    Button218: TButton;
    Button219: TButton;
    Button220: TButton;
    Button221: TButton;
    Button222: TButton;
    scenerellist: TListView;
    appendversionparam: TCheckBox;
    Button224: TButton;
    PageControl9: TPageControl;
    TabSheet54: TTabSheet;
    Label293: TLabel;
    Label294: TLabel;
    Label295: TLabel;
    Label296: TLabel;
    Label297: TLabel;
    Label298: TLabel;
    Label303: TLabel;
    scenegroupname: TEdit;
    grpabbr: TEdit;
    grpreleasegenres: TListBox;
    grpavailgenres: TListBox;
    Button213: TButton;
    Button214: TButton;
    infmt: TCheckListBox;
    outfmt: TCheckListBox;
    grpcomment: TMemo;
    TabSheet55: TTabSheet;
    nfotemplatetxt: TMemo;
    Label305: TLabel;
    labelURL: TEdit;
    digitalmix: TCheckBox;
    Button223: TButton;
    Label306: TLabel;
    scenedata: TLabel;
    scenerateall: TButton;
    Button225: TButton;
    Button226: TButton;
    Button227: TButton;
    labelsampler: TCheckBox;
    oneshot: TCheckBox;
    includecatalogno: TCheckBox;
    Button228: TButton;
    forcegenres: TComboBox;
    rlforcegenre: TCheckBox;
    Button229: TButton;
    TabSheet56: TTabSheet;
    Label307: TLabel;
    labeldesc: TMemo;
    Button230: TButton;
    Label308: TLabel;
    Memo2: TMemo;
    TabSheet57: TTabSheet;
    Label309: TLabel;
    livesetlist: TListBox;
    Button231: TButton;
    Button232: TButton;
    Label310: TLabel;
    livesetartist: TComboBox;
    Label311: TLabel;
    livesettype: TComboBox;
    useremixtitlegen: TCheckBox;
    remixtitlesrcid: TComboBox;
    Button234: TButton;
    Button235: TButton;
    Button236: TButton;
    MainMenu2: TMainMenu;
    ools1: TMenuItem;
    Generatescriptcodeforaliases1: TMenuItem;
    Button237: TButton;
    PageControl10: TPageControl;
    TabSheet58: TTabSheet;
    Label312: TLabel;
    folderlist: TListBox;
    Label313: TLabel;
    filelist: TListBox;
    Image321: TImage32;
    TabSheet59: TTabSheet;
    Button238: TButton;
    Label314: TLabel;
    modlist: TListBox;
    UpdateGraphicsDatabase1: TMenuItem;
    TestWebBrowser1: TMenuItem;
    UpdateXMLDatabase1: TMenuItem;
    GroupBox16: TGroupBox;
    Label315: TLabel;
    modname: TEdit;
    Label316: TLabel;
    modauthor: TEdit;
    Button182: TButton;
    Label317: TLabel;
    moddescr: TMemo;
    Button183: TButton;
    Label318: TLabel;
    currentmod: TLabel;
    modpic: TImage32;
    Label319: TLabel;
    Button233: TButton;
    Button239: TButton;
    packmod: TButton;
    UpdateArtistCache1: TMenuItem;
    settracklist: TListBox;
    Label320: TLabel;
    GroupBox18: TGroupBox;
    Label321: TLabel;
    trackname: TEdit;
    trackcdrflag: TCheckBox;
    Label322: TLabel;
    origdur: TEdit;
    Label323: TLabel;
    playpercentage: TEdit;
    Label324: TLabel;
    actualduration: TLabel;
    Label326: TLabel;
    trackreclabel: TEdit;
    Label327: TLabel;
    setBPM: TEdit;
    truelive: TCheckBox;
    Button240: TButton;
    UpdateModGFX1: TMenuItem;
    Label325: TLabel;
    coproducerrole: TComboBox;
    Button241: TButton;
    Label328: TLabel;
    Label329: TLabel;
    mipsresult: TLabel;
    flopsresult: TLabel;
    creatememslots: TButton;
    Label330: TLabel;
    Label331: TLabel;
    Label332: TLabel;
    Label333: TLabel;
    cpuprocessingpower: TLabel;
    gpuprocessingpower: TLabel;
    totaldiskspace: TLabel;
    totalmemory: TLabel;
    Button242: TButton;
    Button243: TButton;
    Label334: TLabel;
    l3cache: TEdit;
    Label335: TLabel;
    numthreads: TEdit;
    Button244: TButton;
    Button246: TButton;
    crossgenreremixes: TCheckBox;
    N1: TMenuItem;
    ImportartistfromDiscoGS1: TMenuItem;
    Button247: TButton;
    Flushpregeneratedreleasepool1: TMenuItem;
    Button248: TButton;
    discismixed: TCheckBox;
    Initpregenreleasepoolfields1: TMenuItem;
    ImageSaveDir: TJvSelectDirectory;
    ImportImagesforselectedartist1: TMenuItem;
    Button249: TButton;
    Label336: TLabel;
    parentlabel: TComboBox;
    TabSheet14: TTabSheet;
    sublabels: TListBox;
    Button38: TButton;
    Button39: TButton;
    cdenabled: TCheckBox;
    vinylenabled: TCheckBox;
    digitalenabled: TCheckBox;
    labelisactive: TCheckBox;
    TabSheet60: TTabSheet;
    Label65: TLabel;
    labeldefunctdate: TEdit;
    Label66: TLabel;
    labeldefunctannouncement: TMemo;
    Label67: TLabel;
    RecordLabelList: TTreeView;
    Label68: TLabel;
    selectaffectedSubLabels: TCheckListBox;
    sublabelinfobox: TGroupBox;
    Label93: TLabel;
    Label337: TLabel;
    Label338: TLabel;
    Label339: TLabel;
    Label340: TLabel;
    sublabelsignedartists: TLabel;
    sublabelname: TLabel;
    sublabelgenre: TLabel;
    sublabelfounded: TLabel;
    sublabelreleasetypes: TLabel;
    Button250: TButton;
    GroupBox19: TGroupBox;
    choosenewlabel: TComboBox;
    terminateremaining: TCheckBox;
    movetonewlabel: TCheckBox;
    ImageList2: TImageList;
    recordlabelmenu: TPopupMenu;
    DiscoGSCheckforsublabels1: TMenuItem;
    Label341: TLabel;
    subparentlabel: TLabel;
    Label342: TLabel;
    DiscoGSName: TEdit;
    DiscoGSGenerateDiscographyreferencedata1: TMenuItem;
    TabSheet61: TTabSheet;
    Label343: TLabel;
    labellaunchmsg: TMemo;
    Label344: TLabel;
    relaunchdate: TEdit;
    Label345: TLabel;
    relaunchmsg: TMemo;
    N2: TMenuItem;
    eststuff1: TMenuItem;
    Getsublabelcount1: TMenuItem;
    Dumppregenreleasepool1: TMenuItem;
    DeactivateLabeltree1: TMenuItem;
    Deleteallsublabels1: TMenuItem;
    Button252: TButton;
    Button253: TButton;
    usesinglerelcode: TCheckBox;
    Label346: TLabel;
    relnumstartsfrom: TEdit;
    Autoassignphotos1: TMenuItem;
    Button254: TButton;
    SetlabeltreegenreQuickeditspecificsublabelslater1: TMenuItem;
    TabSheet62: TTabSheet;
    TabSheet63: TTabSheet;
    Label347: TLabel;
    tracklistheader: TMemo;
    Label348: TLabel;
    cdtotals: TMemo;
    Button255: TButton;
    insertmodestate: TLabel;
    Label349: TLabel;
    maxwrapsize: TEdit;
    Label350: TLabel;
    tracklistline: TMemo;
    Label351: TLabel;
    maxdatalength: TEdit;
    Scenestuff1: TMenuItem;
    DumpNFOmarkers1: TMenuItem;
    Label352: TLabel;
    SkillLevel: TTrackBar;
    skillindicator: TLabel;
    properreasonlist: TListView;
    Button256: TButton;
    Button257: TButton;
    TabSheet64: TTabSheet;
    Button258: TButton;
    selchars: TLabel;
    Label354: TLabel;
    centeredtitlespace: TEdit;
    Label355: TLabel;
    bandwebsiteurl: TEdit;
    Button261: TButton;
    Button262: TButton;
    Button263: TButton;
    Button264: TButton;
    DaysBetweenTest1: TMenuItem;
    subgenreremixes: TCheckBox;
    Button265: TButton;
    Button266: TButton;
    Label356: TLabel;
    pricemod: TEdit;
    Button267: TButton;
    Label357: TLabel;
    maxshiptime: TEdit;
    Label358: TLabel;
    Label359: TLabel;
    shippingcost: TEdit;
    Label360: TLabel;
    venueinfo: TEdit;
    Button268: TButton;
    Button269: TButton;
    Button270: TButton;
    OpenDialog2: TOpenDialog;
    Button271: TButton;
    Label361: TLabel;
    songuid: TLabel;
    Label362: TLabel;
    rlssonguid: TLabel;
    Button272: TButton;
    digitalversionsstart: TEdit;
    digitalrerelease: TCheckBox;
    usesublabelfordigitals: TCheckBox;
    DigitalSublabel: TComboBox;
    movetodigitalreleases: TCheckBox;
    MoveToDigitalDate: TEdit;
    TabSheet65: TTabSheet;
    Label364: TLabel;
    DigitalSwitch_Title: TEdit;
    Label365: TLabel;
    DigitalSwitch_Text: TMemo;
    digifilenaming: TButton;
    AdditionalTools1: TMenuItem;
    Changeproductimagesfromgiftopng1: TMenuItem;
    Clearallrecordlabellogos1: TMenuItem;
    XPManifest1: TXPManifest;
    autogenfilter: TCheckBox;
    Label363: TLabel;
    mintrackcnt: TEdit;
    Label366: TLabel;
    maxtrackcnt: TEdit;
    Label367: TLabel;
    Button273: TButton;
    commentmsglist: TListView;
    Button260: TButton;
    Button274: TButton;
    Button275: TButton;
    Button259: TButton;
    GenerateUIDforallpregenreleases1: TMenuItem;
    exclusivetrks: TCheckBox;
    Label353: TLabel;
    maxexclusives: TEdit;
    Button276: TButton;
    ValidatePregenpool1: TMenuItem;
    Button277: TButton;
    Button278: TButton;
    Button279: TButton;
    Button280: TButton;
    RemoveDBXtagsfromartists1: TMenuItem;
    lbl1: TLabel;
    songwriters: TMemo;
    Label368: TLabel;
    turboclock: TEdit;
    Label369: TLabel;
    gflops: TLabel;
    ocability: TCheckBox;
    btn1: TButton;
    btn2: TButton;
    btn3: TButton;
    dlgOpendbxopener: TOpenDialog;
    lbl2: TLabel;
    lbl3: TLabel;
    cputest1fps: TEdit;
    cputest2fps: TEdit;
    Label370: TLabel;
    Label371: TLabel;
    cputest1minfps: TEdit;
    cputest2minfps: TEdit;
    Button57: TButton;
    chk1: TCheckBox;
    Label372: TLabel;
    hwfilter: TComboBox;
    Importportraits1: TMenuItem;
    Button245: TButton;
    Button251: TButton;
    aibutton_launch: TButton;
    aibutton_relaunch: TButton;
    aibutton_defunct: TButton;
    textgenAI: TButton;
    Button282: TButton;
    UseAIForDescriptions: TCheckBox;
    Importprocessors1: TMenuItem;
    Button283: TButton;
    ImportGPUs1: TMenuItem;
    Label374: TLabel;
    effectivememspeed: TLabel;
    Resetpriceoverridesinartistequipment1: TMenuItem;
    procedure Button2Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure ListBox1Click(Sender: TObject);
    procedure ListBox2Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure Button5Click(Sender: TObject);
    procedure ListBox1MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: integer);
    procedure ListBox2MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: integer);
    procedure genrenameKeyUp(Sender: TObject; var Key: word;
      Shift: TShiftState);
    procedure bpmminKeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure bpmmaxKeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure lengthminKeyUp(Sender: TObject; var Key: word;
      Shift: TShiftState);
    procedure lengthminChange(Sender: TObject);
    procedure lengthmaxChange(Sender: TObject);
    procedure lengthmaxKeyUp(Sender: TObject; var Key: word;
      Shift: TShiftState);
    procedure populKeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure popmodChange(Sender: TObject);
    procedure ListBox3Click(Sender: TObject);
    procedure Editbandmemberdata1Click(Sender: TObject);
    procedure Button8Click(Sender: TObject);
    procedure Button7Click(Sender: TObject);
    procedure Button11Click(Sender: TObject);
    procedure Button12Click(Sender: TObject);
    procedure countrylistClick(Sender: TObject);
    procedure citylistClick(Sender: TObject);
    procedure Button9Click(Sender: TObject);
    procedure Button10Click(Sender: TObject);
    procedure Button15Click(Sender: TObject);
    procedure countrynameKeyUp(Sender: TObject; var Key: word;
      Shift: TShiftState);
    procedure shortcodeKeyUp(Sender: TObject; var Key: word;
      Shift: TShiftState);
    procedure firstnamesidClick(Sender: TObject);
    procedure lastnamesidClick(Sender: TObject);
    procedure citynameKeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure populationKeyUp(Sender: TObject; var Key: word;
      Shift: TShiftState);
    procedure cityIDKeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure stateselClick(Sender: TObject);
    procedure Button13Click(Sender: TObject);
    procedure soloprojectMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: integer);
    procedure bandstartyearKeyUp(Sender: TObject; var Key: word;
      Shift: TShiftState);
    procedure bandmaingenreClick(Sender: TObject);
    procedure Button4Click(Sender: TObject);
    procedure bandsubgenreClick(Sender: TObject);
    procedure CheckBox1Click(Sender: TObject);
    procedure soloprojectClick(Sender: TObject);
    procedure maingenrelist2Click(Sender: TObject);
    procedure CheckBox2Click(Sender: TObject);
    procedure updategpudata;
    procedure CheckBox3Click(Sender: TObject);
    procedure Button17Click(Sender: TObject);
    procedure artistnamelistClick(Sender: TObject);
    procedure Edit1KeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure ComboBox2Click(Sender: TObject);
    procedure CheckBox2MouseUp(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: integer);
    procedure CheckBox3MouseUp(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: integer);
    procedure subgenreClick(Sender: TObject);
    procedure countrylist2Click(Sender: TObject);
    procedure artistnamelistMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: integer);
    procedure Button18Click(Sender: TObject);
    procedure Button20Click(Sender: TObject);
    procedure Button19Click(Sender: TObject);
    procedure Button16Click(Sender: TObject);
    procedure songnamegenrelistClick(Sender: TObject);
    procedure Button24Click(Sender: TObject);
    procedure ListBox4Click(Sender: TObject);
    procedure ListBox5Click(Sender: TObject);
    procedure songnameslistClick(Sender: TObject);
    procedure songslistClick(Sender: TObject);
    procedure Button30Click(Sender: TObject);
    procedure songartistClick(Sender: TObject);
    procedure songtitleKeyUp(Sender: TObject; var Key: word;
      Shift: TShiftState);
    procedure remixerClick(Sender: TObject);
    procedure versionnameKeyUp(Sender: TObject; var Key: word;
      Shift: TShiftState);
    procedure Button32Click(Sender: TObject);
    procedure genreClick(Sender: TObject);
    procedure songbpmKeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure songqualKeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure songlengthKeyUp(Sender: TObject; var Key: word;
      Shift: TShiftState);
    procedure songrecordqualKeyUp(Sender: TObject; var Key: word;
      Shift: TShiftState);
    procedure composeyearKeyUp(Sender: TObject; var Key: word;
      Shift: TShiftState);
    procedure vocalistClick(Sender: TObject);
    procedure hasvocalsClick(Sender: TObject);
    procedure isremixClick(Sender: TObject);
    procedure songusesaliasClick(Sender: TObject);
    procedure alt_aliasesClick(Sender: TObject);
    procedure Generateremixesfromthissong1Click(Sender: TObject);
    procedure Button31Click(Sender: TObject);
    procedure Button33Click(Sender: TObject);
    procedure Button42Click(Sender: TObject);
    procedure Button44Click(Sender: TObject);
    procedure Button25Click(Sender: TObject);
    procedure Button43Click(Sender: TObject);
    procedure Button23Click(Sender: TObject);
    procedure Button22Click(Sender: TObject);
    procedure Button6Click(Sender: TObject);
    procedure releaseonlyflagClick(Sender: TObject);
    procedure signedartistsClick(Sender: TObject);
    procedure Button40Click(Sender: TObject);
    procedure artistnameClick(Sender: TObject);
    procedure signedsinceKeyUp(Sender: TObject; var Key: word;
      Shift: TShiftState);
    procedure contractexpiresKeyUp(Sender: TObject; var Key: word;
      Shift: TShiftState);
    procedure Button41Click(Sender: TObject);
    procedure releasemaingenreClick(Sender: TObject);
    procedure labelnameKeyUp(Sender: TObject; var Key: word;
      Shift: TShiftState);
    procedure foundedKeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure Button36Click(Sender: TObject);
    procedure Button37Click(Sender: TObject);
    procedure Button34Click(Sender: TObject);
    procedure cdrelcodeKeyUp(Sender: TObject; var Key: word;
      Shift: TShiftState);
    procedure vinylrelcodeKeyUp(Sender: TObject; var Key: word;
      Shift: TShiftState);
    procedure digitalrelcodeKeyUp(Sender: TObject; var Key: word;
      Shift: TShiftState);
    procedure releasesubgenreClick(Sender: TObject);
    procedure staffsizeKeyUp(Sender: TObject; var Key: word;
      Shift: TShiftState);
    procedure Button38Click(Sender: TObject);
    procedure Button39Click(Sender: TObject);
    procedure Button55Click(Sender: TObject);
    procedure hascoproducersClick(Sender: TObject);
    procedure Button52Click(Sender: TObject);
    procedure disclistClick(Sender: TObject);
    procedure Button50Click(Sender: TObject);
    procedure tracklistClick(Sender: TObject);
    procedure usesublabelClick(Sender: TObject);
    procedure trkgenerateClick(Sender: TObject);
    procedure dynamictrackClick(Sender: TObject);
    procedure tracknamestringKeyUp(Sender: TObject; var Key: word;
      Shift: TShiftState);
    procedure Button48Click(Sender: TObject);
    procedure Button49Click(Sender: TObject);
    procedure Button46Click(Sender: TObject);
    procedure Button47Click(Sender: TObject);
    procedure relartistlistClick(Sender: TObject);
    procedure reltitleKeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure relrecordlabelClick(Sender: TObject);
    procedure VAFlagClick(Sender: TObject);
    procedure relnumKeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure relgenreClick(Sender: TObject);
    procedure reldateKeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure Button53Click(Sender: TObject);
    procedure Button54Click(Sender: TObject);
    procedure tracksrcClick(Sender: TObject);
    procedure generateparamKeyUp(Sender: TObject; var Key: word;
      Shift: TShiftState);
    procedure Button45Click(Sender: TObject);
    procedure Button26Click(Sender: TObject);
    procedure releaseformatClick(Sender: TObject);
    procedure Button56Click(Sender: TObject);
    procedure Button27Click(Sender: TObject);
    procedure Edit3KeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure Edit4KeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure Button28Click(Sender: TObject);
    procedure Edit5KeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure CheckBox4Click(Sender: TObject);
    procedure Edit6KeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure Edit7KeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure Edit9KeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure Edit8KeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure CheckBox5Click(Sender: TObject);
    procedure CheckBox6Click(Sender: TObject);
    procedure adddigiformClick(Sender: TObject);
    procedure deletedigiformClick(Sender: TObject);
    procedure Editproperties1Click(Sender: TObject);
    procedure digitalformatlistClick(Sender: TObject);
    procedure releasealiasClick(Sender: TObject);
    procedure rel_aliasesClick(Sender: TObject);
    procedure sublabelselClick(Sender: TObject);
    procedure Button59Click(Sender: TObject);
    procedure Button60Click(Sender: TObject);
    procedure Button61Click(Sender: TObject);
    procedure Button62Click(Sender: TObject);
    procedure Button63Click(Sender: TObject);
    procedure Button64Click(Sender: TObject);
    procedure Button14Click(Sender: TObject);
    procedure Button65Click(Sender: TObject);
    procedure Button66Click(Sender: TObject);
    procedure altaliasesClick(Sender: TObject);
    procedure ovrgenreClick(Sender: TObject);
    procedure aliasdifgenreClick(Sender: TObject);
    procedure GenerateSongsforthisartist1Click(Sender: TObject);
    procedure Button79Click(Sender: TObject);
    procedure Button85Click(Sender: TObject);
    procedure labelhypetextKeyUp(Sender: TObject; var Key: word;
      Shift: TShiftState);
    procedure Button87Click(Sender: TObject);
    procedure Button89Click(Sender: TObject);
    procedure Button86Click(Sender: TObject);
    procedure Button88Click(Sender: TObject);
    procedure releaseisCDRClick(Sender: TObject);
    procedure Button93Click(Sender: TObject);
    procedure Button31KeyDown(Sender: TObject; var Key: word;
      Shift: TShiftState);
    procedure Button58Click(Sender: TObject);
    procedure Button90Click(Sender: TObject);
    procedure Button91Click(Sender: TObject);
    procedure featurKeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure picktrackClick(Sender: TObject);
    procedure Button77Click(Sender: TObject);
    procedure Button98Click(Sender: TObject);
    procedure Button99Click(Sender: TObject);
    procedure Button100Click(Sender: TObject);
    procedure Button51Click(Sender: TObject);
    procedure tplmaingenreClick(Sender: TObject);
    procedure Button101Click(Sender: TObject);
    procedure Button102Click(Sender: TObject);
    procedure retailpriceKeyUp(Sender: TObject; var Key: word;
      Shift: TShiftState);
    procedure retailsetbuttonClick(Sender: TObject);
    procedure Button104Click(Sender: TObject);
    procedure Button105Click(Sender: TObject);
    procedure Button106Click(Sender: TObject);
    procedure tplsubgenrelistClick(Sender: TObject);
    procedure Button103Click(Sender: TObject);
    procedure extKeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure thenameKeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure textdblistClick(Sender: TObject);
    procedure staticstringlistClick(Sender: TObject);
    procedure sstridnameKeyUp(Sender: TObject; var Key: word;
      Shift: TShiftState);
    procedure sstrtextKeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure Button115Click(Sender: TObject);
    procedure Button107Click(Sender: TObject);
    procedure Button108Click(Sender: TObject);
    procedure Button111Click(Sender: TObject);
    procedure rndstringslistClick(Sender: TObject);
    procedure grpstringslistClick(Sender: TObject);
    procedure Button113Click(Sender: TObject);
    procedure Button112Click(Sender: TObject);
    procedure updateClick(Sender: TObject);
    procedure Button114Click(Sender: TObject);
    procedure rndIDKeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure maincategorylistClick(Sender: TObject);
    procedure Button81Click(Sender: TObject);
    procedure mcatnameKeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure mcatIDKeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure subcategorylistClick(Sender: TObject);
    procedure Button83Click(Sender: TObject);
    procedure Button84Click(Sender: TObject);
    procedure scatnameKeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure scatIDKeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure pricedynamicClick(Sender: TObject);
    procedure hwlistClick(Sender: TObject);
    procedure diaryactionchooseClick(Sender: TObject);
    procedure hasinputoutputClick(Sender: TObject);
    procedure hasattachedClick(Sender: TObject);
    procedure connectorsClick(Sender: TObject);
    procedure attachmentlistClick(Sender: TObject);
    procedure hwmanufacturerClick(Sender: TObject);
    procedure hwmodelnameKeyUp(Sender: TObject; var Key: word;
      Shift: TShiftState);
    procedure hwcategoryClick(Sender: TObject);
    procedure hwbasepriceKeyUp(Sender: TObject; var Key: word;
      Shift: TShiftState);
    procedure manufacturstartKeyUp(Sender: TObject; var Key: word;
      Shift: TShiftState);
    procedure manufacturendKeyUp(Sender: TObject; var Key: word;
      Shift: TShiftState);
    procedure hwdescKeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure flag_synthClick(Sender: TObject);
    procedure flag_effectClick(Sender: TObject);
    procedure flag_computerClick(Sender: TObject);
    procedure flag_sequencerClick(Sender: TObject);
    procedure flag_workstationClick(Sender: TObject);
    procedure flag_drummachineClick(Sender: TObject);
    procedure flag_samplerClick(Sender: TObject);
    procedure flag_midictrlClick(Sender: TObject);
    procedure flag_midicableClick(Sender: TObject);
    procedure flag_pcisoundcardClick(Sender: TObject);
    procedure flag_usbsoundcardClick(Sender: TObject);
    procedure flag_harddriveClick(Sender: TObject);
    procedure flag_processorClick(Sender: TObject);
    procedure flag_memorymoduleClick(Sender: TObject);
    procedure flag_djcontrollermidiClick(Sender: TObject);
    procedure flag_vinylturntableClick(Sender: TObject);
    procedure flag_cdturntableClick(Sender: TObject);
    procedure flag_digitalturntableClick(Sender: TObject);
    procedure flag_powersupplyClick(Sender: TObject);
    procedure flag_audiocableClick(Sender: TObject);
    procedure flag_xlraudioClick(Sender: TObject);
    procedure flag_mixerClick(Sender: TObject);
    procedure synthesis_noneClick(Sender: TObject);
    procedure synthesis_analogClick(Sender: TObject);
    procedure synthesis_digitalClick(Sender: TObject);
    procedure synthesis_hybridClick(Sender: TObject);
    procedure synthesis_virtualClick(Sender: TObject);
    procedure interfacetypeClick(Sender: TObject);
    procedure directiontypeClick(Sender: TObject);
    procedure input_nameKeyUp(Sender: TObject; var Key: word;
      Shift: TShiftState);
    procedure inputidKeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure Button122Click(Sender: TObject);
    procedure Button123Click(Sender: TObject);
    procedure productlistClick(Sender: TObject);
    procedure IOConnectorListClick(Sender: TObject);
    procedure Button124Click(Sender: TObject);
    procedure Button125Click(Sender: TObject);
    procedure Button116Click(Sender: TObject);
    procedure Button117Click(Sender: TObject);
    procedure pricechangelistClick(Sender: TObject);
    procedure Button118Click(Sender: TObject);
    procedure Button119Click(Sender: TObject);
    procedure priceyearKeyUp(Sender: TObject; var Key: word;
      Shift: TShiftState);
    procedure pricevalueKeyUp(Sender: TObject; var Key: word;
      Shift: TShiftState);
    procedure flag_haskeyboardClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure Button131Click(Sender: TObject);
    procedure Button126Click(Sender: TObject);
    procedure Button127Click(Sender: TObject);
    procedure oscnameKeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure osctypeClick(Sender: TObject);
    procedure osccntKeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure flagmonophonicClick(Sender: TObject);
    procedure oscListClick(Sender: TObject);
    procedure filterlistClick(Sender: TObject);
    procedure Button128Click(Sender: TObject);
    procedure Button129Click(Sender: TObject);
    procedure filterdbClick(Sender: TObject);
    procedure filtertypeClick(Sender: TObject);
    procedure hdcapacityKeyUp(Sender: TObject; var Key: word;
      Shift: TShiftState);
    procedure hdinterfaceClick(Sender: TObject);
    procedure seektimeKeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure cachesizeClick(Sender: TObject);
    procedure externalflagClick(Sender: TObject);
    procedure rpmvalueClick(Sender: TObject);
    procedure cpuspeedKeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure numcoresKeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure l1codeKeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure l1dataKeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure l2cacheKeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure cpusocketClick(Sender: TObject);
    procedure cputechlistClick(Sender: TObject);
    procedure polyphonyKeyUp(Sender: TObject; var Key: word;
      Shift: TShiftState);
    procedure Button132Click(Sender: TObject);
    procedure Button133Click(Sender: TObject);
    procedure cdataosplatformfilterChange(Sender: TObject);
    procedure cdatacpusocketClick(Sender: TObject);
    procedure ramtypeClick(Sender: TObject);
    procedure memspdClick(Sender: TObject);
    procedure clClick(Sender: TObject);
    procedure tclKeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure eccflagClick(Sender: TObject);
    procedure trcdKeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure trpKeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure trasKeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure flag_microphoneClick(Sender: TObject);
    procedure flag_speakersClick(Sender: TObject);
    procedure flag_videocardClick(Sender: TObject);
    procedure vcgpuintfClick(Sender: TObject);
    procedure vcchipClick(Sender: TObject);
    procedure corefreqKeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure membusKeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure membuswidthClick(Sender: TObject);
    procedure ROPsKeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure TMUsKeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure shadersKeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure gpumemtypeClick(Sender: TObject);
    procedure freqhiKeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure rmsKeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure speakertypeClick(Sender: TObject);
    procedure numspeakersClick(Sender: TObject);
    procedure surroundflagClick(Sender: TObject);
    procedure subwooferflagClick(Sender: TObject);
    procedure Button136Click(Sender: TObject);
    procedure cdatainstalledcpuClick(Sender: TObject);
    procedure gpuintfClick(Sender: TObject);
    procedure gpumodelClick(Sender: TObject);
    procedure memslotcntKeyUp(Sender: TObject; var Key: word;
      Shift: TShiftState);
    procedure memtypeClick(Sender: TObject);
    procedure shaderfreqKeyUp(Sender: TObject; var Key: word;
      Shift: TShiftState);
    procedure Button138Click(Sender: TObject);
    procedure Button139Click(Sender: TObject);
    procedure Button140Click(Sender: TObject);
    procedure Button141Click(Sender: TObject);
    procedure Button142Click(Sender: TObject);
    procedure cgenrelistClick(Sender: TObject);
    procedure clabellistClick(Sender: TObject);
    procedure Button143Click(Sender: TObject);
    procedure Edit13KeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure Edit14KeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure clabelcompilationsClick(Sender: TObject);
    procedure Button145Click(Sender: TObject);
    procedure Button152Click(Sender: TObject);
    procedure namegrplistClick(Sender: TObject);
    procedure Button150Click(Sender: TObject);
    procedure namegenderClick(Sender: TObject);
    procedure nametypeClick(Sender: TObject);
    procedure lang_idKeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure Button151Click(Sender: TObject);
    procedure Button148Click(Sender: TObject);
    procedure Button149Click(Sender: TObject);
    procedure cdataosplatformfilterClick(Sender: TObject);
    procedure cdataOSClick(Sender: TObject);
    procedure softwarelistClick(Sender: TObject);
    procedure Button120Click(Sender: TObject);
    procedure Button121Click(Sender: TObject);
    procedure Button146Click(Sender: TObject);
    procedure SWCategoryClick(Sender: TObject);
    procedure SoftwareManufactClick(Sender: TObject);
    procedure swpriceKeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure swplatformClick(Sender: TObject);
    procedure swmulticpuClick(Sender: TObject);
    procedure swdiskspaceKeyUp(Sender: TObject; var Key: word;
      Shift: TShiftState);
    procedure ProgramNameKeyUp(Sender: TObject; var Key: word;
      Shift: TShiftState);
    procedure flag_sequencerswClick(Sender: TObject);
    procedure flag_osClick(Sender: TObject);
    procedure flag_waveeditorClick(Sender: TObject);
    procedure flag_trackerClick(Sender: TObject);
    procedure flag_modulartrackerClick(Sender: TObject);
    procedure flag_vsteffectClick(Sender: TObject);
    procedure flag_vstinstrumentClick(Sender: TObject);
    procedure swdiarylistClick(Sender: TObject);
    procedure swdescriptionKeyUp(Sender: TObject; var Key: word;
      Shift: TShiftState);
    procedure Button153Click(Sender: TObject);
    procedure usesongnamegenClick(Sender: TObject);
    procedure sgenlistClick(Sender: TObject);
    procedure releaseyearKeyUp(Sender: TObject; var Key: word;
      Shift: TShiftState);
    procedure bandcashKeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure artistfilterClick(Sender: TObject);
    procedure artistfilterflagClick(Sender: TObject);
    procedure musicshoplistClick(Sender: TObject);
    procedure soundlibrarylistClick(Sender: TObject);
    procedure slibactionClick(Sender: TObject);
    procedure libmanufacturerClick(Sender: TObject);
    procedure libnameKeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure libcategoryClick(Sender: TObject);
    procedure libpriceKeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure slibformatClick(Sender: TObject);
    procedure libreleaseyearKeyUp(Sender: TObject; var Key: word;
      Shift: TShiftState);
    procedure libdiskspaceKeyUp(Sender: TObject; var Key: word;
      Shift: TShiftState);
    procedure samplelibdescKeyUp(Sender: TObject; var Key: word;
      Shift: TShiftState);
    procedure Button159Click(Sender: TObject);
    procedure Button160Click(Sender: TObject);
    procedure libfoldersClick(Sender: TObject);
    procedure folddescKeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure foldbpmKeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure foldcntKeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure foldtypeClick(Sender: TObject);
    procedure fntemplKeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure foldnameKeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure Button161Click(Sender: TObject);
    procedure Button162Click(Sender: TObject);
    procedure sizeperloopKeyUp(Sender: TObject; var Key: word;
      Shift: TShiftState);
    procedure Button163Click(Sender: TObject);
    procedure libdiskspaceChange(Sender: TObject);
    procedure libflags_loopsClick(Sender: TObject);
    procedure libflags_oneshotsClick(Sender: TObject);
    procedure libflags_multisamplesClick(Sender: TObject);
    procedure Button164Click(Sender: TObject);
    procedure applyvarianceClick(Sender: TObject);
    procedure variancetypeClick(Sender: TObject);
    procedure Button165Click(Sender: TObject);
    procedure ad_folderlistClick(Sender: TObject);
    procedure ad_filelistClick(Sender: TObject);
    procedure adfolder_nameKeyUp(Sender: TObject; var Key: word;
      Shift: TShiftState);
    procedure Button166Click(Sender: TObject);
    procedure Button167Click(Sender: TObject);
    procedure adfile_nameKeyUp(Sender: TObject; var Key: word;
      Shift: TShiftState);
    procedure adfile_sizeKeyUp(Sender: TObject; var Key: word;
      Shift: TShiftState);
    procedure Button168Click(Sender: TObject);
    procedure disccntKeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure Button170Click(Sender: TObject);
    procedure memsizeKeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure Button171Click(Sender: TObject);
    procedure Button172Click(Sender: TObject);
    procedure Button173Click(Sender: TObject);
    procedure Button174Click(Sender: TObject);
    procedure Button175Click(Sender: TObject);
    procedure dxverClick(Sender: TObject);
    procedure shaderverClick(Sender: TObject);
    procedure Button177Click(Sender: TObject);
    procedure Button176Click(Sender: TObject);
    procedure genresuitedClick(Sender: TObject);
    procedure usessamplesClick(Sender: TObject);
    procedure presetmemsClick(Sender: TObject);
    procedure Button179Click(Sender: TObject);
    procedure Button180Click(Sender: TObject);
    procedure presetslotsKeyUp(Sender: TObject; var Key: word;
      Shift: TShiftState);
    procedure presetstypeClick(Sender: TObject);
    procedure ROMSizeKeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure keyscountKeyUp(Sender: TObject; var Key: word;
      Shift: TShiftState);
    procedure keystypeClick(Sender: TObject);
    procedure velosensClick(Sender: TObject);
    procedure aftertouchClick(Sender: TObject);
    procedure numLFOsKeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure multitimbralKeyUp(Sender: TObject; var Key: word;
      Shift: TShiftState);
    procedure suboscKeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure Button158Click(Sender: TObject);
    procedure Button181Click(Sender: TObject);
    procedure labelcashChange(Sender: TObject);
    procedure labelcashKeyUp(Sender: TObject; var Key: word;
      Shift: TShiftState);
    procedure oscpervoiceKeyUp(Sender: TObject; var Key: word;
      Shift: TShiftState);
    procedure relstatusClick(Sender: TObject);
    procedure Button184Click(Sender: TObject);
    procedure Button186Click(Sender: TObject);
    procedure songstartindKeyUp(Sender: TObject; var Key: word;
      Shift: TShiftState);
    procedure songendindKeyUp(Sender: TObject; var Key: word;
      Shift: TShiftState);
    procedure freqloKeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure Button187Click(Sender: TObject);
    procedure ExecuteScript1Click(Sender: TObject);
    procedure Button188Click(Sender: TObject);
    procedure contactinfoKeyUp(Sender: TObject; var Key: word;
      Shift: TShiftState);
    procedure Button189Click(Sender: TObject);
    procedure Button190Click(Sender: TObject);
    procedure Button154Click(Sender: TObject);
    procedure mediatypessaleClick(Sender: TObject);
    procedure storenameKeyUp(Sender: TObject; var Key: word;
      Shift: TShiftState);
    procedure Button191Click(Sender: TObject);
    procedure Button192Click(Sender: TObject);
    procedure datefoundedKeyUp(Sender: TObject; var Key: word;
      Shift: TShiftState);
    procedure Button157Click(Sender: TObject);
    procedure receiptmsgClick(Sender: TObject);
    procedure newslettermsgClick(Sender: TObject);
    procedure worldeventmsgClick(Sender: TObject);
    procedure Button156Click(Sender: TObject);
    procedure aboutusKeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure add_digifmtClick(Sender: TObject);
    procedure Button193Click(Sender: TObject);
    procedure allowallgenresClick(Sender: TObject);
    procedure restrictgenresClick(Sender: TObject);
    procedure Button194Click(Sender: TObject);
    procedure scriptlistClick(Sender: TObject);
    procedure Button196Click(Sender: TObject);
    procedure foundeddateKeyUp(Sender: TObject; var Key: word;
      Shift: TShiftState);
    procedure Button198Click(Sender: TObject);
    procedure Button199Click(Sender: TObject);
    procedure Button200Click(Sender: TObject);
    procedure Button197Click(Sender: TObject);
    procedure Button201Click(Sender: TObject);
    procedure tpllistClick(Sender: TObject);
    procedure tpldisclistClick(Sender: TObject);
    procedure Button203Click(Sender: TObject);
    procedure Button73Click(Sender: TObject);
    procedure Button74Click(Sender: TObject);
    procedure tpltracklistClick(Sender: TObject);
    procedure generateClick(Sender: TObject);
    procedure rgversionnameKeyUp(Sender: TObject; var Key: word;
      Shift: TShiftState);
    procedure tplreltypeslistClick(Sender: TObject);
    procedure namefmtKeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure tmpdescKeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure Button202Click(Sender: TObject);
    procedure Button71Click(Sender: TObject);
    procedure Button72Click(Sender: TObject);
    procedure Button76Click(Sender: TObject);
    procedure Button75Click(Sender: TObject);
    procedure Button205Click(Sender: TObject);
    procedure Button206Click(Sender: TObject);
    procedure Button207Click(Sender: TObject);
    procedure Button204Click(Sender: TObject);
    procedure tpltracksrcClick(Sender: TObject);
    procedure tpldiscsrcClick(Sender: TObject);
    procedure Button208Click(Sender: TObject);
    procedure Button209Click(Sender: TObject);
    procedure filternosubgenreClick(Sender: TObject);
    procedure Button212Click(Sender: TObject);
    procedure Button35Click(Sender: TObject);
    procedure Button97Click(Sender: TObject);
    procedure releaseslistClick(Sender: TObject);
    procedure relcoproducersClick(Sender: TObject);
    procedure newaliasflagClick(Sender: TObject);
    procedure newaliasnameKeyUp(Sender: TObject; var Key: word;
      Shift: TShiftState);
    procedure Button96Click(Sender: TObject);
    procedure concatenationClick(Sender: TObject);
    procedure relcoproducerslistClick(Sender: TObject);
    procedure useonlyjointaliasClick(Sender: TObject);
    procedure TheAliasnameKeyUp(Sender: TObject; var Key: word;
      Shift: TShiftState);
    procedure AliasIsGroupClick(Sender: TObject);
    procedure editgrpbuttonClick(Sender: TObject);
    procedure hidegrpmembersClick(Sender: TObject);
    procedure searchtextKeyUp(Sender: TObject; var Key: word;
      Shift: TShiftState);
    procedure vocalistonlyClick(Sender: TObject);
    procedure aliasprefClick(Sender: TObject);
    procedure Button94Click(Sender: TObject);
    procedure demoqKeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure agelimitKeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure removecontractClick(Sender: TObject);
    procedure Button95Click(Sender: TObject);
    procedure Button215Click(Sender: TObject);
    procedure volfmtKeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure preview_backClick(Sender: TObject);
    procedure preview_forwardClick(Sender: TObject);
    procedure BandScriptClick(Sender: TObject);
    procedure Button216Click(Sender: TObject);
    procedure Button217Click(Sender: TObject);
    procedure scenegrouplistClick(Sender: TObject);
    procedure Button213Click(Sender: TObject);
    procedure Button214Click(Sender: TObject);
    procedure Button78Click(Sender: TObject);
    procedure scenegroupnameKeyUp(Sender: TObject; var Key: word;
      Shift: TShiftState);
    procedure grpabbrKeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure infmtClick(Sender: TObject);
    procedure outfmtClick(Sender: TObject);
    procedure Button220Click(Sender: TObject);
    procedure Button221Click(Sender: TObject);
    procedure grpcommentKeyUp(Sender: TObject; var Key: word;
      Shift: TShiftState);
    procedure Button222Click(Sender: TObject);
    procedure Button224Click(Sender: TObject);
    procedure appendversionparamClick(Sender: TObject);
    procedure CheckBox9Click(Sender: TObject);
    procedure nfotemplatetxtKeyUp(Sender: TObject; var Key: word;
      Shift: TShiftState);
    procedure labelURLKeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure scenerellistDblClick(Sender: TObject);
    procedure Button223Click(Sender: TObject);
    procedure scenerateallClick(Sender: TObject);
    procedure Button225Click(Sender: TObject);
    procedure Button226Click(Sender: TObject);
    procedure Button227Click(Sender: TObject);
    procedure labelsamplerClick(Sender: TObject);
    procedure oneshotClick(Sender: TObject);
    procedure Button228Click(Sender: TObject);
    procedure includecatalognoClick(Sender: TObject);
    procedure Button229Click(Sender: TObject);
    procedure Button230Click(Sender: TObject);
    procedure usesinglerelcodeClick(Sender: TObject);
    procedure Button210Click(Sender: TObject);
    procedure Button211Click(Sender: TObject);
    procedure useremixtitlegenClick(Sender: TObject);
    procedure remixtitlesrcidClick(Sender: TObject);
    procedure Button234Click(Sender: TObject);
    procedure Button235Click(Sender: TObject);
    procedure Button236Click(Sender: TObject);
    procedure Generatescriptcodeforaliases1Click(Sender: TObject);
    procedure Button237Click(Sender: TObject);
    procedure folderlistClick(Sender: TObject);
    procedure filelistClick(Sender: TObject);
    procedure Button238Click(Sender: TObject);
    procedure UpdateGraphicsDatabase1Click(Sender: TObject);
    procedure TestWebBrowser1Click(Sender: TObject);
    procedure UpdateXMLDatabase1Click(Sender: TObject);
    procedure Button182Click(Sender: TObject);
    procedure modlistClick(Sender: TObject);
    procedure Button233Click(Sender: TObject);
    procedure modnameKeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure modauthorKeyUp(Sender: TObject; var Key: word;
      Shift: TShiftState);
    procedure moddescrKeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure Button183Click(Sender: TObject);
    procedure Button239Click(Sender: TObject);
    procedure packmodClick(Sender: TObject);
    procedure UpdateArtistCache1Click(Sender: TObject);
    procedure livesetlistClick(Sender: TObject);
    procedure Button240Click(Sender: TObject);
    procedure modlistDrawItem(Control: TWinControl; Index: integer; Rect: TRect;
      State: TOwnerDrawState);
    procedure UpdateModGFX1Click(Sender: TObject);
    procedure Button241Click(Sender: TObject);
    procedure creatememslotsClick(Sender: TObject);
    procedure Button134Click(Sender: TObject);
    procedure Button242Click(Sender: TObject);
    procedure Button135Click(Sender: TObject);
    procedure Button243Click(Sender: TObject);
    procedure numthreadsKeyUp(Sender: TObject; var Key: word;
      Shift: TShiftState);
    procedure l3cacheKeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure Button246Click(Sender: TObject);
    procedure ImportartistfromDiscoGS1Click(Sender: TObject);
    procedure Button247Click(Sender: TObject);
    procedure Flushpregeneratedreleasepool1Click(Sender: TObject);
    procedure Button248Click(Sender: TObject);
    procedure digitalmixClick(Sender: TObject);
    procedure discismixedClick(Sender: TObject);
    procedure Initpregenreleasepoolfields1Click(Sender: TObject);
    procedure ImportImagesforselectedartist1Click(Sender: TObject);
    procedure labelnameKeyPress(Sender: TObject; var Key: char);
    procedure Button249Click(Sender: TObject);
    procedure cdenabledClick(Sender: TObject);
    procedure vinylenabledClick(Sender: TObject);
    procedure digitalenabledClick(Sender: TObject);
    procedure parentlabelClick(Sender: TObject);
    procedure FillInRecordLabelInfo(Name: string);
    procedure RecordLabelListClick(Sender: TObject);
    procedure labeldefunctdateKeyUp(Sender: TObject; var Key: word;
      Shift: TShiftState);
    procedure labeldefunctannouncementKeyUp(Sender: TObject; var Key: word;
      Shift: TShiftState);
    procedure sublabelsClick(Sender: TObject);
    procedure movetonewlabelClick(Sender: TObject);
    procedure choosenewlabelClick(Sender: TObject);
    procedure terminateremainingClick(Sender: TObject);
    procedure recordlabelmenuPopup(Sender: TObject);
    procedure DiscoGSCheckforsublabels1Click(Sender: TObject);
    procedure labeldescKeyUp(Sender: TObject; var Key: word;
      Shift: TShiftState);
    procedure btn2Click(Sender: TObject);
    procedure labelisactiveClick(Sender: TObject);
    procedure DiscoGSGenerateDiscographyreferencedata1Click(Sender: TObject);
    procedure selectaffectedSubLabelsClick(Sender: TObject);
    procedure Getsublabelcount1Click(Sender: TObject);
    procedure Dumppregenreleasepool1Click(Sender: TObject);
    procedure DeactivateLabeltree1Click(Sender: TObject);
    procedure Deleteallsublabels1Click(Sender: TObject);
    procedure Button252Click(Sender: TObject);
    procedure labellaunchmsgKeyUp(Sender: TObject; var Key: word;
      Shift: TShiftState);
    procedure relaunchmsgKeyUp(Sender: TObject; var Key: word;
      Shift: TShiftState);
    procedure relaunchdateKeyUp(Sender: TObject; var Key: word;
      Shift: TShiftState);
    procedure Button250Click(Sender: TObject);
    procedure Button253Click(Sender: TObject);
    procedure relnumstartsfromKeyUp(Sender: TObject; var Key: word;
      Shift: TShiftState);
    procedure coproducerroleClick(Sender: TObject);
    procedure Autoassignphotos1Click(Sender: TObject);
    procedure Button254Click(Sender: TObject);
    procedure SetlabeltreegenreQuickeditspecificsublabelslater1Click
      (Sender: TObject);
    procedure nfotemplatetxtKeyDown(Sender: TObject; var Key: word;
      Shift: TShiftState);
    procedure nfotemplatetxtKeyPress(Sender: TObject; var Key: char);
    procedure DumpNFOmarkers1Click(Sender: TObject);
    procedure nfotemplatetxtClick(Sender: TObject);
    procedure nfotemplatetxtMouseMove(Sender: TObject; Shift: TShiftState;
      X, Y: integer);
    procedure maxwrapsizeKeyUp(Sender: TObject; var Key: word;
      Shift: TShiftState);
    procedure maxdatalengthKeyUp(Sender: TObject; var Key: word;
      Shift: TShiftState);
    procedure centeredtitlespaceKeyUp(Sender: TObject; var Key: word;
      Shift: TShiftState);
    procedure bandwebsiteurlKeyUp(Sender: TObject; var Key: word;
      Shift: TShiftState);
    procedure Button261Click(Sender: TObject);
    procedure Button262Click(Sender: TObject);
    procedure Button263Click(Sender: TObject);
    procedure Button264Click(Sender: TObject);
    procedure DaysBetweenTest1Click(Sender: TObject);
    procedure Button265Click(Sender: TObject);
    procedure Button266Click(Sender: TObject);
    procedure Button267Click(Sender: TObject);
    procedure pricemodKeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure Button155Click(Sender: TObject);
    procedure maxshiptimeKeyUp(Sender: TObject; var Key: word;
      Shift: TShiftState);
    procedure shippingcostKeyUp(Sender: TObject; var Key: word;
      Shift: TShiftState);
    procedure settracklistClick(Sender: TObject);
    procedure Button268Click(Sender: TObject);
    procedure Button69Click(Sender: TObject);
    procedure Button269Click(Sender: TObject);
    procedure Button270Click(Sender: TObject);
    procedure Button271Click(Sender: TObject);
    procedure Button272Click(Sender: TObject);
    procedure Button195Click(Sender: TObject);
    procedure digitalrereleaseClick(Sender: TObject);
    procedure digitalversionsstartKeyUp(Sender: TObject; var Key: word;
      Shift: TShiftState);
    procedure usesublabelfordigitalsClick(Sender: TObject);
    procedure DigitalSublabelClick(Sender: TObject);
    procedure movetodigitalreleasesClick(Sender: TObject);
    procedure MoveToDigitalDateKeyUp(Sender: TObject; var Key: word;
      Shift: TShiftState);
    procedure DigitalSwitch_TitleKeyUp(Sender: TObject; var Key: word;
      Shift: TShiftState);
    procedure DigitalSwitch_TextKeyUp(Sender: TObject; var Key: word;
      Shift: TShiftState);
    procedure Changeproductimagesfromgiftopng1Click(Sender: TObject);
    procedure Clearallrecordlabellogos1Click(Sender: TObject);
    procedure autogenfilterClick(Sender: TObject);
    procedure mintrackcntKeyUp(Sender: TObject; var Key: word;
      Shift: TShiftState);
    procedure maxtrackcntKeyUp(Sender: TObject; var Key: word;
      Shift: TShiftState);
    procedure SkillLevelChange(Sender: TObject);
    procedure Button80Click(Sender: TObject);
    procedure Button259Click(Sender: TObject);
    procedure GenerateUIDforallpregenreleases1Click(Sender: TObject);
    procedure exclusivetrksClick(Sender: TObject);
    procedure maxexclusivesKeyUp(Sender: TObject; var Key: word;
      Shift: TShiftState);
    procedure Button276Click(Sender: TObject);
    procedure ValidatePregenpool1Click(Sender: TObject);
    procedure Button255Click(Sender: TObject);
    procedure Button258Click(Sender: TObject);
    procedure Button273Click(Sender: TObject);
    procedure properreasonlistClick(Sender: TObject);
    procedure Button275Click(Sender: TObject);
    procedure commentmsglistClick(Sender: TObject);
    procedure Button277Click(Sender: TObject);
    procedure Button278Click(Sender: TObject);
    procedure Button279Click(Sender: TObject);
    procedure Button280Click(Sender: TObject);
    procedure RemoveDBXtagsfromartists1Click(Sender: TObject);
    procedure turboclockKeyUp(Sender: TObject; var Key: word;
      Shift: TShiftState);
    procedure ocabilityClick(Sender: TObject);
    procedure btn1Click(Sender: TObject);
    procedure btn3Click(Sender: TObject);
    procedure cputest1fpsKeyUp(Sender: TObject; var Key: word;
      Shift: TShiftState);
    procedure cputest2fpsKeyUp(Sender: TObject; var Key: word;
      Shift: TShiftState);
    procedure cputest1minfpsKeyUp(Sender: TObject; var Key: word;
      Shift: TShiftState);
    procedure cputest2minfpsKeyUp(Sender: TObject; var Key: word;
      Shift: TShiftState);
    procedure Button57Click(Sender: TObject);
    procedure Button21Click(Sender: TObject);
    procedure hwfilterClick(Sender: TObject);
    procedure Importportraits1Click(Sender: TObject);
    procedure Button245Click(Sender: TObject);
    procedure Button251Click(Sender: TObject);
    procedure aibutton_launchClick(Sender: TObject);
    procedure aibutton_relaunchClick(Sender: TObject);
    procedure aibutton_defunctClick(Sender: TObject);
    procedure textgenAIClick(Sender: TObject);
    procedure Button281Click(Sender: TObject);
    procedure Button282Click(Sender: TObject);
    procedure UseAIForDescriptionsClick(Sender: TObject);
    procedure Importprocessors1Click(Sender: TObject);
    procedure Button283Click(Sender: TObject);
    procedure ImportGPUs1Click(Sender: TObject);
    procedure Resetpriceoverridesinartistequipment1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

type
  ReleaseDates = record
    date: TDateTime;
  end;

var
  releasedatearray: array of ReleaseDates;
  releasedatecount: integer;
  Form3: TForm3;
  thesub: IXMLSubgenretype;
  themodinfo: IXMLModInfoDBType;
  theband: IXMLBandType;
  songindex: integer;
  thecountry: IXMLCountryType;
  theselectedmediatype: IXMLSubtypeType;
  newdigifmt: IXMLFormatType;
  theartist: IXMLArtistType;
  thetrack: IXMLTracktype;
  currentTextDB: IXMLTextDbType;
  thecity: IXMLCityType;
  thegearitem: IXMLGearItemType;
  themedia: IXMLReleaseFormatType;
  thisalias: IXMLAliasType;
  theoscillator: IXMLOscType;
  thefilter: IXMLFilterType;
  therandomgrp: artistnames_random.IXMLNameGroupType;
  thesong: IXMLSongType;
  thegrp: IXMLLabelNamePoolType;
  thecompname: CompilationNames.IXMLCompilationType;
  thecontract: IXMLContractType;
  templatesbuffer: IXMLStructureDBType;
  tplbufrgmain: IXMLMainGenreSectionType;
  tplbufrgsub: IXMLSubGenreSectionType;
  thetemp: IXMLReleaseTemplateType;
  thenamegrp: IXMLGroupType;
  thenameselected: IXMLNameType;
  thisstatictext: IXMLStaticTextType;
  thisrandomtext: IXMLRandomTextType;

  thesoftwareitem: IXMLsoftwareitemtype;
  thedisc: IXMLDiscType;
  thegenre: IXMLGenreType;
  theproducer: IXMLReleaseCoProducerType;
  theseltemplate: IXMLReleaseTemplateType;
  theIoConnector: IXMLConnectorType;
  lookuplist: TStrings;
  theselectedlstrack: PreDefinedLiveSets.IXMLTracktype;
  theliveset: IXMLLiveSetType;
  thergmainsect: IXMLMainGenreSectionType;
  thergsubsect: IXMLSubGenreSectionType;
  thergdisc: IXMLRGDiscType;
  thergtrack: IXMLAddTrackType;
  theattachment: IXMLAttachmentType;
  thebank: IXMLProgramBankType;
  currentdigiformat: IXMLExtensionType;
  thepriceentry: IXMLYearType;
  thesamplelib: IXMLSLibraryItemType;
  photospackfile: vfs_header_rec;
  modpackfile: vfs_header_rec;
  gfxpackfile: vfs_header_rec;
  oldtemplate: IXMLReleaseTemplateType;
  thesamplefolder: IXMLContentType;
  newscenerel: IXMLSceneReleaseType;
  theselectedRGsub: IXMLSubGenreSectionType;
  selectedmusicstore: IXMLStoreType;
  rgtracktemp: IXMLAddTrackType;
  thereltype: IXMLReleaseFormatType;
  therelease: predefinedreleases.IXMLReleaseType;
  theartistname: artistnames_random.IXMLNameType;
  currenttotallength: integer;
  themsggroup: IXMLMsgDataType;
  InsertOn: boolean;
  livesetinternal: TStrings;
  XMLExporter: IXMLDataRoot;
  thesongnamegrp: songnames.IXMLSongNameGroupType;
  therecordlabel: IXMLRecordLabelType;
  theadfolder: IXMLDataFolderType;
  thefile: IXMLFileType;
  preview_volume, preview_max: integer;
  theselectedhwcategory: IXMLMainCategoryType;
  theselectedhwscategory: IXMLSubcategoryType;

procedure UpdatePhotosDatabase;
procedure UpdateSceneGroups;
function FindGearItem(gear: string): integer;
procedure RefreshVFSFolderList;
function DetectGenderFromFirstName(thename: string): string;
procedure updategenres;
procedure ComboBoxSetIndex(lookup: string; combobox: TComboBox);
procedure updatesubgenres;
procedure UpdateGenresAvailable;
procedure UpdateSceneReleases;

procedure UpdateIOConnectors;
procedure updatemaxdisclength;
procedure UpdatePreDefBands;
procedure UpdateArtistAliasesEX(Index: integer; combobox: TComboBox);
procedure refreshBandData;
procedure RefreshRelGenTemplatesMain;
procedure RefreshRelGenTemplatesSub(selected: integer);
procedure updatecountries;
procedure ListMods;
procedure updatecountrylist;
procedure tplUpdateSelectedTrack(disc: integer);
procedure UpdateRelTypeMasterList;
procedure updatepredefsongs;
procedure UpdateAttachmentsIOConnectorList;
procedure UpdateVocalistList;
procedure UpdateRunningTime;
procedure UpdateSongNameGenerators;
procedure updatesublabels;
procedure UpdateParentSelector;
function GetConnectorIndex(id: string): integer;
procedure refreshcompilationnames;
procedure ReleaseRefreshCoProducerList;
procedure UpdateArtists;
procedure UpdateRecordLabels;
procedure UpdateTextDBList;
procedure UpdateGLists;
procedure UpdateBandScriptList;
procedure RefreshReleases;
procedure updaterecordlabellists;
procedure EQDB_UpdateMainCategories;
procedure ListHWEquipment(filter: string = 'All');
function ValueExistsIntArray(Value: integer; a: array of integer;
  cnt: integer): boolean;
procedure UpdateLiveSetTypes;
procedure EQDB_UpdateSubCategories(ind: integer);
procedure EQDB_UpdateHWCategoryChooser;
procedure EQDB_UpdateManufacturerList;
procedure EQDB_UpdateDiaryActionEntries;
procedure UpdateNameDataBase;
procedure SWDB_UpdateMainList;
procedure UpdateSampleLibs;
procedure updateshaderops;
procedure updatememBW;
procedure updatetexturefillrate;
procedure updatepixelfillrate;
procedure UpdateMusicShopList;
procedure updatecities;
procedure UpdateRemixTitleGenerators;
procedure UpdateLiveSets;
procedure RefreshScripts;
procedure ListTextDBData(thedb: IXMLTextDbType; items: TStrings);
procedure UpdateModGFX_Silent;
procedure UpdateProperReasonlist;
procedure UpdateGroupCommentslist;

implementation

uses
  GameStructures,
  MainForm, XMLDataManager,
  EditChar,
  Math,
  MassAddWindow,
  SongGeneratorDatabase,
  ArtistNameImportWindow,
  infoprev,
  SongNameImport,
  game_msgdialog,
  genresel,
  MassImportSongNames,
  ProgressBar,
  Collaborators,
  digitalformateditor,
  RelGenWizard,
  songlist,
  BioEditor,
  ScriptingEngine,
  customtracks,
  ArtistComments,
  TrackImport,
  ContractEditor, FolderViewer, Game_VideoBenchmark, ReleaseViewer,
  Game_WaitScreen, ArtistEquipmentEditor, dwsComp, GroupMembers,
  ChooseRecordLabelWindow, EditorSceneRelViewer, SelectCountryCity,
  Game_WebBrowserWindow, VFSLoadImage,
  ComputerMemorySticksEditor, EditHDChannels, Editor_DiscoGSArtistImport,
  editor_GFXHElperfunctions, Editor_PredefDiscography,
  Editor_DiscoGSSearchResults, ProgressWindow,
  Editor_XMLDiscoGImport,
  Editor_LabelPreGenDiscoGraphy, DiscoGS_ArtistMassImporter,
  Editor_ReleaseSchedule, Editor_MSGGroups, Engine_DebugMessages,
  Editor_CatalogExamples, Editor_ImportPortraits, GPT3GenericDialog;

{$R *.dfm}

procedure UpdateLiveSets;
var
  livesetdisplayname: string;
  t: integer;
begin
  Form3.livesetlist.Clear;
  for t := 0 to predeflivesets.LiveSet.Count - 1 do
  begin
    livesetdisplayname := predeflivesets.LiveSet.items[t].Artist + ' - ' +
      predeflivesets.LiveSet.items[t].Name + ' ' + formatdatetime('mm-dd-yyyy',
      strtodate(predeflivesets.LiveSet.items[t].performdate));
    Form3.livesetlist.items.add(livesetdisplayname);
  end;

end;

procedure UpdateMusicShopList;
var
  t: integer;
begin
  Form3.musicshoplist.Clear;
  for t := 0 to musicshopdata.Count - 1 do
  begin
    Form3.musicshoplist.items.add(musicshopdata.Store[t].Name);
  end;
end;

function GetMainCategoryIndex(s: string): integer;
var
  t: integer;
begin
  Result := -1;
  for t := 0 to theequipmentcategories.MainCategory.Count - 1 do
  begin
    if s = theequipmentcategories.MainCategory[t].Name then
    begin
      Result := t;
      exit;
    end;
  end;

end;

procedure EQDB_FindCompatibleProcessors(socket: string; combobox: TComboBox);
var
  t: integer;
begin
  combobox.Clear;
  for t := 0 to thehardwareequipment.Count - 1 do
  begin
    if (thehardwareequipment.GearItem[t].processordata.socket = socket) and
      (thehardwareequipment.GearItem[t].EquipmentFlags.Processor = True) then
    begin
      combobox.items.add(thehardwareequipment.GearItem[t].Manufacturer + ' ' +
        thehardwareequipment.GearItem[t].Name);
    end;
  end;

end;

procedure EQDB_FindCompatibleDisplayCards(intf: string; combobox: TComboBox);
var
  t: integer;
begin
  combobox.Clear;
  for t := 0 to thehardwareequipment.Count - 1 do
  begin
    if (thehardwareequipment.GearItem[t].displaycarddata.Interface_ = intf) and
      (thehardwareequipment.GearItem[t].EquipmentFlags.DisplayCard = True) then
    begin
      combobox.items.add(thehardwareequipment.GearItem[t].Manufacturer + ' ' +
        thehardwareequipment.GearItem[t].Name);
    end;
  end;

end;

function FindGearItem(gear: string): integer;
var
  t: integer;
begin
  Result := -1;
  for t := 0 to thehardwareequipment.Count - 1 do
  begin
    if thehardwareequipment.GearItem[t].Manufacturer + ' ' +
      thehardwareequipment.GearItem[t].Name = gear then
    begin
      Result := t;
      exit;
    end;

  end;

end;

procedure EQDB_GenericComboboxFilterWithFlags(Flags: IXMLEquipmentFlagsType;
  var combobox: TComboBox);
var
  t: integer;
begin
  combobox.Clear;
  for t := 0 to thehardwareequipment.Count - 1 do
  begin
    if (Flags = thehardwareequipment.GearItem[t].EquipmentFlags) then
    begin
      combobox.items.add(thehardwareequipment.GearItem[t].Manufacturer + ' ' +
        thehardwareequipment.GearItem[t].Name);
    end;
  end;

end;

procedure EQDB_UpdateDiaryActionEntries;
var
  t: integer;
begin
  Form3.swdiarylist.Clear;
  Form3.slibaction.Clear;
  Form3.diaryactionchoose.Clear;
  for t := 0 to gamediaryentries.StaticTextDB.Count - 1 do
  begin
  (*
    if matchesmask(gamediaryentries.StaticTextDB.StaticText[t].id, '*_BOUGHT_*')
    then
    begin
      Form3.slibaction.items.add
        (gamediaryentries.StaticTextDB.StaticText[t].id);
      Form3.diaryactionchoose.items.add
        (gamediaryentries.StaticTextDB.StaticText[t].id);
      Form3.swdiarylist.items.add
        (gamediaryentries.StaticTextDB.StaticText[t].id);
    end;
  *)
  end;

end;

procedure EQDB_UpdateSelectedIOConnector;
begin
  Form3.connectors.items[Form3.connectors.ItemIndex] := theIoConnector.Text +
    ' (' + theIoConnector.Interface_ + ' ' + theIoConnector.Direction + ')';
end;

procedure EQDB_UpdateSelectedAttachment;
var
  ind: integer;
  connector: string;
begin
  ind := GetConnectorIndex(theattachment.Attached_input);
  if ind = -1 then
    connector := 'Not connected'
  else
    connector := thegearitem.IOConnectors.connector[ind].Text;
  Form3.attachmentlist.items[Form3.attachmentlist.ItemIndex] :=
    theattachment.Text + ' (' + connector + ')';
end;

procedure EQDB_UpdateSelectedLibrary;
begin
  Form3.soundlibrarylist.items[Form3.soundlibrarylist.ItemIndex] :=
    thesamplelib.Manufacturer + ' ' + thesamplelib.Name;
end;

procedure EQDB_UpdateSelectedGearItem;
begin
  Form3.hwlist.items[Form3.hwlist.ItemIndex] := thegearitem.Manufacturer + ' ' +
    thegearitem.Name;
end;

procedure UpdateRemixTitleGenerators;
var
  t: integer;
begin
  Form3.remixtitlesrcid.Clear;
  Form3.remixtitlesrcid.items.add('<< NONE >>');
  for t := 0 to remixtitles.StaticTextDB.Count - 1 do
  begin
    Form3.remixtitlesrcid.items.add(remixtitles.StaticTextDB.StaticText[t].id);
  end;
end;

procedure UpdateSongNameGenerators;
var
  t: integer;
begin
  Form3.sgenlist.Clear;
  for t := 0 to songnamegenerators.StaticTextDB.Count - 1 do
  begin
    Form3.sgenlist.items.add(songnamegenerators.StaticTextDB.StaticText[t].id);
  end;
end;

procedure EQDB_UpdateManufacturerList;
var
  t: integer;
begin
  Form3.hwmanufacturer.Clear;
  Form3.manufacturlist.Clear;
  Form3.SoftwareManufact.Clear;
  Form3.libmanufacturer.Clear;

  for t := 0 to theequipmentcategories.hardwaremanufacturers.Count - 1 do
  begin
    Form3.hwmanufacturer.items.add
      (theequipmentcategories.hardwaremanufacturers.Company[t]);
    Form3.manufacturlist.items.add
      (theequipmentcategories.hardwaremanufacturers.Company[t]);
    Form3.libmanufacturer.items.add
      (theequipmentcategories.hardwaremanufacturers.Company[t]);
    Form3.SoftwareManufact.items.add
      (theequipmentcategories.hardwaremanufacturers.Company[t]);
  end;

end;

procedure SWDB_UpdateMainList;
var
  t: integer;
begin
  Form3.softwarelist.Clear;
  for t := 0 to thesoftware.Count - 1 do
  begin
    Form3.softwarelist.items.add(thesoftware.SoftwareItem[t].Manufacturer + ' '
      + thesoftware.SoftwareItem[t].Name);
  end;

end;

procedure EQDB_UpdateHWCategoryChooser;
var
  s, t: integer;
begin
  Form3.hwcategory.Clear;
  Form3.SWCategory.Clear;
  Form3.libcategory.Clear;
  for t := 0 to theequipmentcategories.MainCategory.Count - 1 do
  begin
    for s := 0 to theequipmentcategories.MainCategory[t]
      .Subcategories.Count - 1 do
    begin
      Form3.hwcategory.items.add(theequipmentcategories.MainCategory[t].Name +
        ' / ' + theequipmentcategories.MainCategory[t]
        .Subcategories.Subcategory[s].Text);
      Form3.libcategory.items.add(theequipmentcategories.MainCategory[t].Name +
        ' / ' + theequipmentcategories.MainCategory[t]
        .Subcategories.Subcategory[s].Text);
      Form3.SWCategory.items.add(theequipmentcategories.MainCategory[t].Name +
        ' / ' + theequipmentcategories.MainCategory[t]
        .Subcategories.Subcategory[s].Text);
    end;

  end;

end;

procedure EQDB_UpdateMainCategories;
var
  t: integer;
begin
  Form3.maincategorylist.Clear;

  for t := 0 to theequipmentcategories.MainCategory.Count - 1 do
  begin
    Form3.maincategorylist.items.add
      (theequipmentcategories.MainCategory[t].Name);
  end;
  EQDB_UpdateHWCategoryChooser;
end;

procedure EQDB_UpdateSubCategories(ind: integer);
var
  t: integer;
begin
  Form3.subcategorylist.Clear;
  for t := 0 to theequipmentcategories.MainCategory[ind]
    .Subcategories.Count - 1 do
  begin
    Form3.subcategorylist.items.add(theequipmentcategories.MainCategory[ind]
      .Subcategories.Subcategory[t].Text);
  end;

  EQDB_UpdateHWCategoryChooser;
end;

procedure EQDB_UpdatePriceEntry;
begin
  Form3.pricechangelist.items[Form3.pricechangelist.ItemIndex] :=
    IntToStr(thepriceentry.Value) + ' => ' + thepriceentry.Text;
end;

procedure UpdateRelTypeMasterList;
var
  t, i: integer;
begin
  Form3.ListBox4.Clear;

  for t := 0 to releasetypes.Count - 1 do
  begin
    Form3.ListBox4.items.add(releasetypes.releaseformat[t].DisplayName + ' (' +
      releasetypes.releaseformat[t].InternalType + ')');
  end;
  Form3.releaseformat.Clear;
  Form3.tplreltypeslist.Clear;
  PredefDiscographyEditor.pregenformat.items.Clear;
  for t := 0 to releasetypes.Count - 1 do
    for i := 0 to releasetypes.releaseformat[t].Subtypes.Count - 1 do
    begin
      PredefDiscographyEditor.pregenformat.items.add
        (releasetypes.releaseformat[t].DisplayName + ' / ' +
        releasetypes.releaseformat[t].Subtypes.Subtype[i].Text);
      Form3.releaseformat.items.add(releasetypes.releaseformat[t].DisplayName +
        ' / ' + releasetypes.releaseformat[t].Subtypes.Subtype[i].Text);
      Form3.tplreltypeslist.items.add(releasetypes.releaseformat[t].DisplayName
        + ' / ' + releasetypes.releaseformat[t].Subtypes.Subtype[i].Text);
    end;

end;

procedure AutoAssignPhotoForNullMembers;
var
  ind: integer;
  u: integer;
begin
  for u := 0 to predefartists.Count - 1 do
  begin
    if predefartists.band[u].soloproject = 1 then
    begin
      if predefartists.band[u].Members.Artist[0].MemberPhoto = '' then
      begin
        ind := vfs_get_file_index_with_mask(Photos,
          predefartists.band[u].Name + '*.*');
        if ind <> -1 then
        begin
          debug('Got photo for ' + predefartists.band[u].Name + ': ' +
            Photos.files[ind].filename);
          predefartists.band[u].Members.Artist[0].MemberPhoto :=
            extractfilename(Photos.files[ind].filename);
        end;
      end;

    end;
  end;
end;

procedure UpdatePreDefBands;
var
  genre, subgenre: string;
  listedcnt: integer;
  t: integer;
begin
  Form3.ListBox1.items.BeginUpdate;
  Form3.ListBox3.Clear;

  listedcnt := 0;
  for t := 0 to predefartists.Count - 1 do

  begin
    if (Form3.filternosubgenre.Checked = True) then
    begin

      if (predefartists.band[t].bandmaingenre = '') then
      begin
        Form3.ListBox3.items.add(predefartists.band[t].Name);
        Inc(listedcnt);
      end;

      if (predefartists.band[t].BandFixedSubGenre = False) then
      begin
        if Form3.ListBox3.items.IndexOf(predefartists.band[t].Name) = -1 then
          Form3.ListBox3.items.add(predefartists.band[t].Name);
        Inc(listedcnt);
      end;

    end
    else if (Form3.autogenfilter.Checked = True) then
    begin

      if (predefartists.band[t].BandBiographyText = 'AUTO_GENERATED_ARTIST') or
        (Pos('[Generated by DBX]', predefartists.band[t].BandBiographyText) <> 0)
      then
      begin

        if (Form3.artistfilterflag.Checked = True) then
        begin

          genre := ReturnFirstStringFromPath(Form3.artistfilter.Text);
          subgenre := ReturnSecondStringFromPath(Form3.artistfilter.Text);

          if (genre = predefartists.band[t].bandmaingenre) and
            (subgenre = predefartists.band[t].bandsubgenre) then
          begin
            Form3.ListBox3.items.add(predefartists.band[t].Name);
            Inc(listedcnt);

          end;

        end
        else
        begin
          Form3.ListBox3.items.add(predefartists.band[t].Name);
          Inc(listedcnt);
        end;
      end;

    end
    else if (Form3.artistfilterflag.Checked = True) then
    begin

      genre := ReturnFirstStringFromPath(Form3.artistfilter.Text);
      subgenre := ReturnSecondStringFromPath(Form3.artistfilter.Text);
      if (Form3.searchtext.Text <> '') and
        (genre = predefartists.band[t].bandmaingenre) and
        (subgenre = predefartists.band[t].bandsubgenre) then
      begin
        if Pos(lowercase(Form3.searchtext.Text),
          lowercase(predefartists.band[t].Name)) <> 0 then
        begin
          Form3.ListBox3.items.add(predefartists.band[t].Name);
          Inc(listedcnt);
        end;
      end
      else if (Form3.searchtext.Text = '') and
        (genre = predefartists.band[t].bandmaingenre) and
        (subgenre = predefartists.band[t].bandsubgenre) then
      begin
        Form3.ListBox3.items.add(predefartists.band[t].Name);
        Inc(listedcnt);
      end;
    end
    else

    begin
      if Form3.searchtext.Text <> '' then
      begin
        if Pos(lowercase(Form3.searchtext.Text),
          lowercase(predefartists.band[t].Name)) <> 0 then
        begin
          Form3.ListBox3.items.add(predefartists.band[t].Name);
          Inc(listedcnt);
        end;

      end
      else
      begin
        Form3.ListBox3.items.add(predefartists.band[t].Name);
        Inc(listedcnt);
      end;

    end;
  end;

  Form3.ListBox1.items.EndUpdate;
  Form3.artistcnt.Caption := IntToStr(listedcnt);
end;

procedure updategenres;
var
  s, t: integer;
begin
  Form3.ListBox1.Clear;
  Form3.bandmaingenre.Clear;
  Form3.maingenrelist2.Clear;
  Form3.songnamegenrelist.Clear;
  Form3.genre.Clear;
  form9.ComboBox1.Clear;
  Form3.releasemaingenre.Clear;
  Form3.releasesubgenre.Clear;

  Form3.artistfilter.Clear;
  Form3.ovrgenre.Clear;
  Form3.availgenr.Clear;
  Form3.genresuited.Clear;
  Form3.forcegenres.Clear;
  PredefDiscographyEditor.pregengenre.Clear;
  LabelDiscoGraphyEditor.pregengenre.Clear;
  LabelDiscoGraphyEditor.GenreOverride.Clear;
  LabelDiscoGraphyEditor.GenreOverride.items.add('<< Use release genre >>');
  PredefDiscographyEditor.cbbGenreOverride.Clear;
  PredefDiscographyEditor.cbbGenreOverride.items.add('<< Use release genre >>');

  for t := 0 to GenreData.Count - 1 do
    for s := 0 to GenreData.genre[t].Count - 1 do
    begin
      Form3.genre.items.add(GenreData.genre[t].Name + ' / ' + GenreData.genre[t]
        .subgenre[s].Name);

      PredefDiscographyEditor.pregengenre.items.add(GenreData.genre[t].Name +
        ' / ' + GenreData.genre[t].subgenre[s].Name);
      LabelDiscoGraphyEditor.GenreOverride.items.add(GenreData.genre[t].Name +
        ' / ' + GenreData.genre[t].subgenre[s].Name);
      LabelDiscoGraphyEditor.pregengenre.items.add(GenreData.genre[t].Name +
        ' / ' + GenreData.genre[t].subgenre[s].Name);
      PredefDiscographyEditor.cbbGenreOverride.items.add(GenreData.genre[t].Name
        + ' / ' + GenreData.genre[t].subgenre[s].Name);
      Form3.ovrgenre.items.add(GenreData.genre[t].Name + ' / ' + GenreData.genre
        [t].subgenre[s].Name);
      form9.ComboBox1.items.add(GenreData.genre[t].Name + ' / ' +
        GenreData.genre[t].subgenre[s].Name);
      Form3.relgenre.items.add(GenreData.genre[t].Name + ' / ' + GenreData.genre
        [t].subgenre[s].Name);
      Form3.artistfilter.items.add(GenreData.genre[t].Name + ' / ' +
        GenreData.genre[t].subgenre[s].Name);
      Form3.availgenr.items.add(GenreData.genre[t].Name + ' / ' +
        GenreData.genre[t].subgenre[s].Name);
      Form3.forcegenres.items.add(GenreData.genre[t].Name + ' / ' +
        GenreData.genre[t].subgenre[s].Name);
    end;

  for t := 0 to GenreData.Count - 1 do
  begin
    Form3.ListBox1.items.add(GenreData.genre[t].Name);
    Form3.bandmaingenre.items.add(GenreData.genre[t].Name);
    Form3.maingenrelist2.items.add(GenreData.genre[t].Name);
    Form3.songnamegenrelist.items.add(GenreData.genre[t].Name);
    Form3.releasemaingenre.items.add(GenreData.genre[t].Name);
    Form3.releasesubgenre.items.add(GenreData.genre[t].Name);
    Form3.genresuited.items.add(GenreData.genre[t].Name);
  end;

end;

procedure updatesubgenres;
var
  t: integer;
begin
  if Form3.ListBox1.ItemIndex <> -1 then
  begin
    Form3.ListBox2.Clear;
    for t := 0 to GenreData.genre[Form3.ListBox1.ItemIndex].Count - 1 do
      Form3.ListBox2.items.add(GenreData.genre[Form3.ListBox1.ItemIndex]
        .subgenre[t].Name);
  end;
  if Form3.releasemaingenre.ItemIndex <> -1 then
  begin
    Form3.releasesubgenre.Clear;
    for t := 0 to GenreData.genre[Form3.releasemaingenre.ItemIndex].Count - 1 do
      Form3.releasesubgenre.items.add
        (GenreData.genre[Form3.releasemaingenre.ItemIndex].subgenre[t].Name);

  end;

  if Form3.bandmaingenre.ItemIndex <> -1 then
  begin
    Form3.bandsubgenre.Clear;

    for t := 0 to GenreData.genre[Form3.bandmaingenre.ItemIndex].Count - 1 do
      Form3.bandsubgenre.items.add
        (GenreData.genre[Form3.bandmaingenre.ItemIndex].subgenre[t].Name);
  end;

end;

procedure TForm3.Button2Click(Sender: TObject);
begin
  Form3.hide;
  form1.Show;
end;

function TextDBStringToFileName(thestr: string): string;
var
  t: integer;
begin
  for t := 0 to textdbmappings.Count - 1 do
    if thestr = textdbmappings.MapFile[t].Text then
    begin
      Result := textdbmappings.MapFile[t].Name;
      exit;
    end;
end;

function TextDBFilenameToString(thestr: string): string;
var
  t: integer;
begin
  for t := 0 to textdbmappings.Count - 1 do
    if thestr = textdbmappings.MapFile[t].Name then
    begin
      Result := textdbmappings.MapFile[t].Text;
      exit;
    end;

end;

procedure UpdateTextDBList;
var
  t: integer;
  filelist: TStrings;
begin
  filelist := TStringList.Create;
  Form3.textdblist.Clear;
  advbuildfilelist(gamepath + '\data\mods\' + modpath + '\textdb\*.xml',
    faAnyFile, filelist, amAny, []);
  for t := 0 to filelist.Count - 1 do
    Form3.textdblist.items.add(TextDBFilenameToString(filelist[t]));

end;

procedure TForm3.Button1Click(Sender: TObject);

begin
  application.ProcessMessages;
  SaveEditorData;
  MainForm.gamehelptext := LoadTextDB(gamepath + '\data\Mods\' + modpath +
    '\TextDB\HelpText.xml');

  Form3.hide;
  if uppercase(extractfilename(ParamStr(0))) = 'ELEKTROMANIA.EXE' then
  begin
    debug('running main exe, showing main form');
    form1.Show;
    ShowModWelcomepage;
  end
  else
    debug('not running elektromania.exe, instead just hid the form.');

end;

procedure TForm3.ListBox1Click(Sender: TObject);
begin
  if ListBox1.ItemIndex <> -1 then
    updatesubgenres;
end;

procedure UpdateGenreAttribs;
var
  t: integer;
begin
  Form3.genreattriblist.Clear;
  for t := 0 to thesub.GenreAttributes.Count - 1 do
    Form3.genreattriblist.items.add(thesub.GenreAttributes.Attrib[t]);

end;

procedure TForm3.ListBox2Click(Sender: TObject);

begin
  if ListBox2.ItemIndex <> -1 then
  begin
    thesub := GenreData.genre[ListBox1.ItemIndex].subgenre[ListBox2.ItemIndex];
    genrename.Text := thesub.Name;
    bpmmin.Text := IntToStr(thesub.BPM.Min);
    UpdateGenreAttribs;
    bpmmax.Text := IntToStr(thesub.BPM.max);
    lengthmin.Text := IntToStr(thesub.Length.Min);
    lengthmax.Text := IntToStr(thesub.Length.max);
    popul.Text := thesub.Popularity.Text;
    popmod.Text := IntToStr(thesub.Popularity.Modifier);
  end;

end;

procedure TForm3.Button3Click(Sender: TObject);
var
  newname: string;
  newgenre: genres.IXMLGenreType;
  newartistgrp: artistnames_random.IXMLNameGroupType;
  newsongnamegrp: IXMLSongNameGroupType;
begin
  newname := Inputbox('Name for genre', 'Type name for the new genre', '');
  newgenre := GenreData.add;
  newgenre.Name := newname;
  newartistgrp := artistnames.add;
  newartistgrp.genre := newname;
  newsongnamegrp := thesongnames.add;
  newsongnamegrp.genre := newname;

  updategenres;
end;

procedure TForm3.Button5Click(Sender: TObject);
var
  newname: string;
  newsubgenre: genres.IXMLSubgenretype;
begin
  newname := Inputbox('Name for subgenre',
    'Type name for the new subgenre', '');
  newsubgenre := GenreData.genre[ListBox1.ItemIndex].add;
  newsubgenre.Name := newname;
  newsubgenre.BPM.Min := 125;
  newsubgenre.BPM.max := 125;
  newsubgenre.Length.Min := 240;
  newsubgenre.Length.max := 240;
  newsubgenre.Popularity.Text := '0';
  newsubgenre.Popularity.Modifier := 0;
  updatesubgenres;

end;

procedure TForm3.ListBox1MouseDown(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: integer);
var
  position: TPoint;
begin
  position.X := X;
  position.Y := Y;
  if ListBox1.ItemAtPos(position, True) = -1 then
  begin
    ListBox2.Clear;
    genrename.Text := '';
    bpmmin.Text := '';
    bpmmax.Text := '';
    lengthmin.Text := '';
    lengthmax.Text := '';
    popul.Text := '';
    popmod.Text := '';

    ListBox1.ItemIndex := -1;
  end;

end;

procedure TForm3.ListBox2MouseDown(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: integer);
var
  position: TPoint;
begin
  position.X := X;
  position.Y := Y;
  if ListBox2.ItemAtPos(position, True) = -1 then
  begin
    ListBox2.ItemIndex := -1;

    genrename.Text := '';
    bpmmin.Text := '';
    bpmmax.Text := '';
    lengthmin.Text := '';
    lengthmax.Text := '';
    popul.Text := '';
    popmod.Text := '';
    minlen.Caption := '';
    maxlen.Caption := '';
  end;
end;

procedure TForm3.genrenameKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  thesub.Name := genrename.Text;
  ListBox2.items[ListBox2.ItemIndex] := thesub.Name;
end;

procedure TForm3.bpmminKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  if bpmmin.Text <> '' then
    thesub.BPM.Min := StrToInt(bpmmin.Text);

end;

procedure TForm3.bpmmaxKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  if bpmmax.Text <> '' then
    thesub.BPM.max := StrToInt(bpmmax.Text);

end;

procedure TForm3.lengthminKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  if lengthmin.Text <> '' then
    thesub.Length.Min := StrToInt(lengthmin.Text);

end;

procedure TForm3.lengthminChange(Sender: TObject);
begin
  if lengthmin.Text <> '' then
    minlen.Caption := FormatDuration(StrToInt(lengthmin.Text));
end;

procedure TForm3.lengthmaxChange(Sender: TObject);
begin
  if lengthmax.Text <> '' then
    maxlen.Caption := FormatDuration(StrToInt(lengthmax.Text));

end;

procedure TForm3.lengthmaxKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  if lengthmax.Text <> '' then
    thesub.Length.max := StrToInt(lengthmax.Text);
end;

procedure refreshBandData;
var
  t: integer;
  citycountry: string;
begin
  Form3.altaliases.Clear;
  for t := 0 to theband.alt_aliases.Count - 1 do
    Form3.altaliases.items.add(theband.alt_aliases.Alias[t].Text);
  Form3.memberlist.Clear;
  form16.ListBox1.Clear;
  for t := 0 to theband.Members.Count - 1 do
  begin
    citycountry := theband.Members.Artist[t].City + ', ' +
      theband.Members.Artist[t].Country;
    if theband.Members.Artist[t].MemberWillLeaveBand = 1 then
    begin
      Form3.memberlist.items.add(theband.Members.Artist[t].Handle + '/' +
        theband.Members.Artist[t].FirstName + ' ' + theband.Members.Artist[t]
        .lastname + ' [' + IntToStr(theband.Members.Artist[t].MemberJoinYear) +
        '-' + IntToStr(theband.Members.Artist[t].MemberLeaveYear) + '] (' +
        theband.Members.Artist[t].PrimaryRole + '/' + theband.Members.Artist[t]
        .SecondaryRole + ') (' + citycountry + ')');
      form16.ListBox1.items.add(theband.Members.Artist[t].Handle + '/' +
        theband.Members.Artist[t].FirstName + ' ' + theband.Members.Artist[t]
        .lastname + ' [' + IntToStr(theband.Members.Artist[t].MemberJoinYear) +
        '-' + IntToStr(theband.Members.Artist[t].MemberLeaveYear) + '] (' +
        theband.Members.Artist[t].PrimaryRole + '/' + theband.Members.Artist[t]
        .SecondaryRole + ')');
    end
    else

    begin
      Form3.memberlist.items.add(theband.Members.Artist[t].Handle + '/' +
        theband.Members.Artist[t].FirstName + ' ' + theband.Members.Artist[t]
        .lastname + ' [' + IntToStr(theband.Members.Artist[t].MemberJoinYear) +
        '-present] (' + theband.Members.Artist[t].PrimaryRole + '/' +
        theband.Members.Artist[t].SecondaryRole + ')' + ' (' +
        citycountry + ')');
      form16.ListBox1.items.add(theband.Members.Artist[t].Handle + '/' +
        theband.Members.Artist[t].FirstName + ' ' + theband.Members.Artist[t]
        .lastname + ' [' + IntToStr(theband.Members.Artist[t].MemberJoinYear) +
        '-present] (' + theband.Members.Artist[t].PrimaryRole + '/' +
        theband.Members.Artist[t].SecondaryRole + ')');
    end;
  end;
end;

procedure TForm3.populKeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
begin
  thesub.Popularity.Text := popul.Text;

end;

procedure TForm3.popmodChange(Sender: TObject);
begin
  if ListBox2.ItemIndex <> -1 then
    thesub.Popularity.Modifier := StrToInt(popmod.Text);
end;

procedure TForm3.ListBox3Click(Sender: TObject);
var
  bandscore: integer;
  bandrating: integer;
  curmemb: IXMLArtistType;
  t: integer;
  Index: integer;
  reclabel: integer;
begin
  if ListBox3.ItemIndex = -1 then
    exit;
  index := GetArtistIndex(ListBox3.items[ListBox3.ItemIndex]);
  if index = -1 then
  begin
    debug('FATAL ERROR! Search routine is borked.');
    exit;
  end;

  debug('Artist index ' + IntToStr(index) + ' ' + ListBox3.items
    [ListBox3.ItemIndex]);
  theband := predefartists.band[index];
  bandname.Text := theband.Name;
  bandstartyear.Text := IntToStr(theband.bandstartyear);

  soloproject.Checked := (theband.soloproject = 1);
  altaliases.Clear;
  bandscore := 0;
  aliaspref.Checked := theband.preferaliases;

  vocalistonly.Checked := theband.VocalistOnlyFlag;
  bandmaingenre.ItemIndex := bandmaingenre.items.IndexOf(theband.bandmaingenre);
  CheckBox1.Checked := theband.BandFixedSubGenre;
  bandmaingenreClick(nil);
  if theband.BandFixedSubGenre = True then
    bandsubgenre.ItemIndex := bandsubgenre.items.IndexOf(theband.bandsubgenre);

  if theband.RemixTitleGeneratorID <> '' then
  begin
    useremixtitlegen.Checked := True;
    remixtitlesrcid.ItemIndex := remixtitlesrcid.items.IndexOf
      (theband.RemixTitleGeneratorID);
    remixtitlesrcid.Enabled := True;
  end
  else
  begin
    useremixtitlegen.Checked := False;
    remixtitlesrcid.ItemIndex := 0;
    remixtitlesrcid.Enabled := False;

  end;

  bandcash.Text := IntToStr(theband.cash);
  usesongnamegen.Checked := theband.UseCustomNames;
  sgenlist.ItemIndex := sgenlist.items.IndexOf(theband.SongNameGeneratorID);
  if theband.AIScript = '' then
    BandScript.ItemIndex := 0
  else
  begin
    BandScript.ItemIndex := BandScript.items.IndexOf(theband.AIScript);

  end;
  if theband.Members.Count > 0 then
  begin
    try
      for t := 0 to theband.Members.Count - 1 do
      begin
        curmemb := theband.Members.Artist[t];
        bandscore := bandscore + CalculateRating(curmemb.Turntables,
          curmemb.Playing, curmemb.StagePresence, curmemb.Mixing,
          curmemb.Composing, curmemb.Hardware, curmemb.Software,
          curmemb.business, curmemb.voice);
      end;
      bandrating := bandscore div theband.Members.Count;
    except
      on e: Exception do
      begin
        debug('VITUN VITUT SAATAANA PASAKA ERROR ' + e.Message);
        debug('Homo paska XML');
        debug(theband.xml);
      end;
    end;

    starpower.Caption := IntToStr(bandrating) + '/' + IntToStr(MaxStarPower);
  end
  else
    starpower.Caption := 'No members in band';

  reclabel := GetArtistLabelIndex(theband.Name, predefrecordlabels);
  if reclabel <> -1 then
  begin
    reclabelstatus.Caption := predefrecordlabels.RecordLabel[reclabel].Name;
    removecontract.Enabled := True;
  end
  else
  begin
    reclabelstatus.Caption := 'Unsigned';
    removecontract.Enabled := False;
  end;
  bandwebsiteurl.Text := theband.BandWebsite;
  for t := 0 to theband.alt_aliases.Count - 1 do
    altaliases.items.add(theband.alt_aliases.Alias[t].Text);
  memberlist.Clear;
  refreshBandData;

end;

procedure TForm3.Editbandmemberdata1Click(Sender: TObject);
var
  photogender: string;

begin
  updatelists;
  theartist := theband.Members.Artist[memberlist.ItemIndex];
  editcharform.FirstName.Text := theartist.FirstName;
  editcharform.lastname.Text := theartist.lastname;
  editcharform.birthyear.Text := IntToStr(theartist.birthyear);
  editcharform.dateofbirth.Text := theartist.BirthDate;

  editcharform.Handle.Text := theartist.Handle;
  editcharform.gendersel.ItemIndex := editcharform.gendersel.items.IndexOf
    (theartist.gender);
  editcharform.countrysel.ItemIndex := editcharform.countrysel.items.IndexOf
    (theartist.Country);
  editcharform.countryselClick(nil);
  editcharform.citysel.ItemIndex := editcharform.citysel.items.IndexOf
    (theartist.City);
  editcharform.email.Text := theartist.email;
  editcharform.favgenre.ItemIndex := editcharform.favgenre.items.IndexOf
    (theartist.FavouriteGenre);
  editcharform.PrimaryRole.ItemIndex := editcharform.PrimaryRole.items.IndexOf
    (theartist.PrimaryRole);
  editcharform.SecondaryRole.ItemIndex :=
    editcharform.SecondaryRole.items.IndexOf(theartist.SecondaryRole);
  editcharform.Turntables.position := theartist.Turntables;
  editcharform.Playing.position := theartist.Playing;
  editcharform.stagepres.position := theartist.StagePresence;
  editcharform.Mixing.position := theartist.Mixing;
  editcharform.Composing.position := theartist.Composing;
  editcharform.Hardware.position := theartist.Hardware;
  editcharform.Software.position := theartist.Software;
  editcharform.business.position := theartist.business;
  editcharform.voiceskil.position := theartist.voice;

  if theartist.gender = 'male' then
    photogender := 'Male'
  else
    photogender := 'Female';

  if theartist.MemberPhoto <> '' then
  begin
    LoadImageFromVFS('GFX\Photos\' + photogender + '\' +
      theartist.MemberPhoto, editcharform.Image1.picture);
  end
  else
    editcharform.Image1.picture.Assign(nil);
  editcharform.Edit1.Text := IntToStr(theartist.MemberJoinYear);
  editcharform.CheckBox1.Checked := (theartist.MemberWillLeaveBand = 1);
  if theartist.MemberWillLeaveBand = 1 then

    editcharform.Edit2.Text := IntToStr(theartist.MemberLeaveYear);

  if not Assigned(EditCharForm) then
  begin
    debug('DataEditor: EditCharForm is not assigned. Creating form...');
    Application.CreateForm(TEditCharForm, EditCharForm);
    debug('DataEditor: EditCharForm created.');
  end;
  debug('DataEditor: Showing EditCharForm...');
  editcharform.showmodal;
  debug('DataEditor: EditCharForm closed.');
  if editcharform.ModalResult = mrOk then
  begin

    theartist.FirstName := editcharform.FirstName.Text;
    theartist.lastname := editcharform.lastname.Text;
    theartist.birthyear := StrToInt(editcharform.birthyear.Text);
    theartist.Handle := editcharform.Handle.Text;
    theartist.gender := editcharform.gendersel.Text;
    theartist.Country := editcharform.countrysel.Text;
    theartist.City := editcharform.citysel.Text;
    theartist.email := editcharform.email.Text;
    theartist.FavouriteGenre := editcharform.favgenre.Text;
    theartist.PrimaryRole := editcharform.PrimaryRole.Text;
    theartist.SecondaryRole := editcharform.SecondaryRole.Text;
    theartist.BirthDate := editcharform.dateofbirth.Text;

    theartist.Turntables := editcharform.Turntables.position;
    theartist.Playing := editcharform.Playing.position;
    theartist.StagePresence := editcharform.stagepres.position;
    theartist.Mixing := editcharform.Mixing.position;
    theartist.Composing := editcharform.Composing.position;
    theartist.Hardware := editcharform.Hardware.position;
    theartist.Software := editcharform.Software.position;
    theartist.business := editcharform.business.position;
    theartist.voice := editcharform.voiceskil.position;

    theartist.MemberJoinYear := StrToInt(editcharform.Edit1.Text);
    case editcharform.CheckBox1.Checked of
      False:
        begin
          theartist.MemberWillLeaveBand := 0;
          theartist.MemberLeaveYear := -1;
        end;
      True:
        begin
          theartist.MemberWillLeaveBand := 1;
          theartist.MemberLeaveYear := StrToInt(editcharform.Edit2.Text);
        end;
    end;
    refreshBandData;
  end;

end;

procedure TForm3.Button8Click(Sender: TObject);
var
  oldselection: integer;
begin
  oldselection := ListBox3.ItemIndex;
  predefartists.Delete(GetArtistIndex(ListBox3.items[ListBox3.ItemIndex]));
  UpdatePreDefBands;
  ListBox3.ItemIndex := oldselection;
end;

procedure TForm3.Button7Click(Sender: TObject);
var
  newband: IXMLBandType;
var
  newstr: string;
begin
  newstr := Inputbox('New band', 'Enter name for new band:', '');
  newband := predefartists.add;
  newband.Name := newstr;
  newband.alt_aliases.Clear;
  newband.soloproject := 0;
  newband.cash := 10000;
  newband.IsPlayerBand := False;
  newband.VocalistOnlyFlag := False;
  newband.UseCustomNames := False;
  newband.bandstartyear :=
    StrToInt(Inputbox('Start year',
    'Enter which year the band was started:', ''));
  newband.BandFixedSubGenre := False;
  newband.bandmaingenre := '';
  newband.preferaliases := False;
  newband.Members.Clear;
  UpdateArtistCache(predefartists);
  UpdatePreDefBands;
  UpdateArtists;

end;

procedure updatecountries;
var
  t: integer;
  s: integer;
  worldpop: extended;
begin
  worldpop := 0;
  Form3.countrylist.Clear;
  for t := 0 to Country.Count - 1 do
  begin
    Form3.countrylist.items.add(Country.Country[t].Name + ' (' + Country.Country
      [t].shortcode + ')');
    for s := 0 to Country.Country[t].Count - 1 do
      worldpop := worldpop + Country.Country[t].City[s].population;

  end;
  Form3.worldpop.Caption := format('%0.0n', [worldpop]);
end;

procedure TForm3.Button11Click(Sender: TObject);
var
  str: string;
  thealias: IXMLAliasType;
begin
  str := Inputbox('New alias', 'Enter a new alias for this band:', '');
  thealias := theband.alt_aliases.add;
  thealias.Text := str;
  thealias.Diff_genre := False;
  thealias.AliasIsGroup := False;
  thealias.HideMembersInTitle := False;

  thealias.GenreOverride := '';
  refreshBandData;
end;

procedure TForm3.Button12Click(Sender: TObject);
begin
  theband.alt_aliases.Delete(altaliases.ItemIndex);
  refreshBandData;
end;

procedure updatecities;
var
  population: extended;
  t: integer;
begin
  Form3.citylist.Clear;
  population := 0;
  for t := 0 to thecountry.Count - 1 do
  begin
    Form3.citylist.items.add(thecountry.City[t].Text + ' (Population: ' +
      IntToStr(thecountry.City[t].population) + ')');
    population := population + thecountry.City[t].population;
  end;
  Form3.countrypop.Caption := format('%0.0n', [population]);
end;

procedure TForm3.countrylistClick(Sender: TObject);

begin
  thecountry := Country.Country[countrylist.ItemIndex];
  updatecities;
  hasstates.Checked := (thecountry.Has_states = 1);
  statesel.Visible := (thecountry.Has_states = 1);
  stateslabel.Visible := (thecountry.Has_states = 1);
  countryname.Text := thecountry.Name;
  shortcode.Text := thecountry.shortcode;
  lastnamesid.ItemIndex := lastnamesid.items.IndexOf(thecountry.lastnamesid);
  firstnamesid.ItemIndex := lastnamesid.items.IndexOf(thecountry.Countryid);

end;

procedure TForm3.citylistClick(Sender: TObject);
begin
  thecity := thecountry.City[citylist.ItemIndex];
  cityname.Text := thecity.Text;
  population.Text := IntToStr(thecity.population);
  cityID.Text := thecity.id;
  if thecountry.Has_states = 1 then
    statesel.ItemIndex := statesel.items.IndexOf(thecity.State);

end;

procedure TForm3.Button9Click(Sender: TObject);
begin
  ClearData;
  updatelists;
  editcharform.Edit1.Text := IntToStr(theband.bandstartyear);
  if not Assigned(EditCharForm) then
    Application.CreateForm(TEditCharForm, EditCharForm);
  editcharform.showmodal;
  if editcharform.ModalResult = mrOk then
  begin
    theartist := theband.Members.add;
    theartist.MemberWillLeaveBand := 0;
    theartist.FirstName := editcharform.FirstName.Text;
    theartist.lastname := editcharform.lastname.Text;
    theartist.birthyear := StrToInt(editcharform.birthyear.Text);
    theartist.Handle := editcharform.Handle.Text;
    theartist.gender := editcharform.gendersel.Text;
    theartist.Country := editcharform.countrysel.Text;
    theartist.City := editcharform.citysel.Text;
    theartist.email := editcharform.email.Text;
    theartist.FavouriteGenre := editcharform.favgenre.Text;
    theartist.PrimaryRole := editcharform.PrimaryRole.Text;
    theartist.SecondaryRole := editcharform.SecondaryRole.Text;

    theartist.Turntables := editcharform.Turntables.position;
    theartist.Playing := editcharform.Playing.position;
    theartist.StagePresence := editcharform.stagepres.position;
    theartist.Mixing := editcharform.Mixing.position;
    theartist.Composing := editcharform.Composing.position;
    theartist.Hardware := editcharform.Hardware.position;
    theartist.Software := editcharform.Software.position;
    theartist.business := editcharform.business.position;
    theartist.voice := editcharform.voiceskil.position;
    theartist.MemberJoinYear := StrToInt(editcharform.Edit1.Text);
    case editcharform.CheckBox1.Checked of
      False:
        begin
          theartist.MemberWillLeaveBand := 0;
          theartist.MemberLeaveYear := -1;
        end;
      True:
        begin
          theartist.MemberWillLeaveBand := 1;
          theartist.MemberLeaveYear := StrToInt(editcharform.Edit2.Text);
        end;
    end;
    refreshBandData;
    UpdateVocalistList;

  end;

end;

procedure TForm3.Button10Click(Sender: TObject);
begin
  theband.Members.Delete(memberlist.ItemIndex);
  refreshBandData;
end;

procedure TForm3.Button15Click(Sender: TObject);
var
  thestr: string;
begin
  thecountry := Country.add;
  thestr := Inputbox('Enter name for country',
    'Enter name for the new country:', '');
  thecountry.Name := thestr;
  thecountry.shortcode := '';
  thecountry.lastnamesid := '';
  thecountry.Countryid := '';
  thecountry.Has_states := 0;
  updatecountries;
  updatecountrylist;
end;

procedure TForm3.countrynameKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  thecountry.Name := countryname.Text;
  countrylist.items[countrylist.ItemIndex] := thecountry.Name + ' (' +
    thecountry.shortcode + ')';
end;

procedure TForm3.shortcodeKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  thecountry.shortcode := shortcode.Text;
  countrylist.items[countrylist.ItemIndex] := thecountry.Name + ' (' +
    thecountry.shortcode + ')';

end;

procedure TForm3.firstnamesidClick(Sender: TObject);
begin
  thecountry.Countryid := firstnamesid.Text;
end;

procedure TForm3.lastnamesidClick(Sender: TObject);
begin
  thecountry.lastnamesid := lastnamesid.Text;

end;

procedure TForm3.citynameKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  thecity.Text := cityname.Text;
  citylist.items[citylist.ItemIndex] := thecity.Text + ' (Population: ' +
    IntToStr(thecity.population) + ')';

end;

procedure TForm3.populationKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  if population.Text = '' then
    thecity.population := 0
  else

    thecity.population := StrToInt(population.Text);
  citylist.items[citylist.ItemIndex] := thecity.Text + ' (Population: ' +
    IntToStr(thecity.population) + ')';

end;

procedure TForm3.cityIDKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  thecity.id := cityID.Text;
end;

procedure TForm3.stateselClick(Sender: TObject);
begin
  thecity.State := statesel.Text;
end;

procedure TForm3.Button13Click(Sender: TObject);
var
  Name: string;
begin
  thecity := thecountry.add;
  Name := Inputbox('Enter city name', 'Enter name for the new city:', '');
  thecity.Text := Name;
  thecity.population := 0;
  thecity.id := lowercase(Name);
  thecity.State := '';

  updatecities;

end;

procedure TForm3.soloprojectMouseDown(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: integer);
begin

  case soloproject.Checked of
    False:
      theband.soloproject := 0;
    True:
      theband.soloproject := 1;
  end;
end;

procedure TForm3.bandstartyearKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  theband.bandstartyear := StrToInt(bandstartyear.Text);
end;

procedure TForm3.bandmaingenreClick(Sender: TObject);
begin
  theband.bandmaingenre := bandmaingenre.Text;
  updatesubgenres;
end;

procedure TForm3.Button4Click(Sender: TObject);
begin
  GenreData.Delete(ListBox1.ItemIndex);
  updategenres;
end;

procedure TForm3.bandsubgenreClick(Sender: TObject);
begin
  theband.bandsubgenre := bandsubgenre.Text;

end;

procedure TForm3.CheckBox1Click(Sender: TObject);
begin
  bandsubgenre.Visible := CheckBox1.Checked;
  theband.BandFixedSubGenre := CheckBox1.Checked;

end;

procedure TForm3.soloprojectClick(Sender: TObject);
begin
  case soloproject.Checked of
    False:
      theband.soloproject := 0;
    True:
      theband.soloproject := 1;
  end;

end;

procedure updatelistentry(Index: integer);
var
  restr_string: string;
  cnt: integer;
begin

  restr_string := '';
  cnt := 0;
  if therandomgrp.Name[index].Gender_restriction <> 'none' then
  begin
    restr_string := therandomgrp.Name[index].Gender_restriction;
    Inc(cnt);
  end;

  if therandomgrp.Name[index].Subgenre_restrict = 1 then
  begin
    if cnt > 0 then
      restr_string := restr_string + ', ';
    restr_string := restr_string + therandomgrp.Name[index].subgenre;

  end;
  if therandomgrp.Name[index].Country_restrict = 1 then
  begin
    if cnt > 0 then
      restr_string := restr_string + ', ';
    restr_string := restr_string + therandomgrp.Name[index].Country;
    Inc(cnt);
  end;

  if restr_string <> '' then
    Form3.artistnamelist.items[index] := therandomgrp.Name[index].Text + ' (' +
      restr_string + ')'
  else

    Form3.artistnamelist.items[index] := therandomgrp.Name[index].Text;

end;

procedure updatesongnamelist;
var
  t: integer;
begin
  Form3.songnameslist.Clear;
  for t := 0 to thesongnamegrp.Count - 1 do
    Form3.songnameslist.items.add(thesongnamegrp.Name[t]);
  Form3.Label36.Caption := IntToStr(thesongnamegrp.Count) + ' / ' +
    IntToStr(gamedata_songnames[Form3.songnamegenrelist.ItemIndex].namecnt);
end;

procedure updateartistnamelist;
var
  restr_string: string;
  cnt: integer;
  t: integer;
begin
  Form3.artistnamelist.Clear;
  for t := 0 to therandomgrp.Count - 1 do
  begin
    restr_string := '';
    cnt := 0;
    if therandomgrp.Name[t].Gender_restriction <> 'none' then
    begin
      restr_string := therandomgrp.Name[t].Gender_restriction;
      Inc(cnt);
    end;

    if therandomgrp.Name[t].Subgenre_restrict = 1 then
    begin
      if cnt > 0 then
        restr_string := restr_string + ', ';
      restr_string := restr_string + therandomgrp.Name[t].subgenre;
      Inc(cnt);
    end;
    if therandomgrp.Name[t].Country_restrict = 1 then
    begin
      if cnt > 0 then
        restr_string := restr_string + ', ';
      restr_string := restr_string + therandomgrp.Name[t].Country;
      Inc(cnt);
    end;

    if restr_string <> '' then
      Form3.artistnamelist.items.add(therandomgrp.Name[t].Text + ' (' +
        restr_string + ')')
    else

      Form3.artistnamelist.items.add(therandomgrp.Name[t].Text);
  end;
  Form3.artistnamecount.Caption := IntToStr(therandomgrp.Count);
end;

procedure updateartistnameeditorsubgenres;
var
  t: integer;
begin
  Form3.subgenre.Clear;
  for t := 0 to thegenre.Count - 1 do
    Form3.subgenre.items.add(thegenre.subgenre[t].Name);

end;

procedure updatecountrylist;
var
  t: integer;
begin
  Form3.countrylist2.Clear;
  for t := 0 to Country.Count - 1 do
    Form3.countrylist2.items.add(Country.Country[t].Name);

end;

procedure TForm3.maingenrelist2Click(Sender: TObject);

begin
  Button17.Enabled := True;
  Button18.Enabled := True;
  therandomgrp := artistnames.NameGroup[Form3.maingenrelist2.ItemIndex];
  thegenre := GenreData.genre[Form3.maingenrelist2.ItemIndex];

  updateartistnamelist;
  updateartistnameeditorsubgenres;
  updatecountrylist;
end;

procedure TForm3.CheckBox2Click(Sender: TObject);
begin
  subgenre.Enabled := CheckBox2.Checked;
end;

procedure TForm3.CheckBox3Click(Sender: TObject);
begin
  countrylist2.Enabled := CheckBox3.Checked;
end;

procedure TForm3.Button17Click(Sender: TObject);
var
  Name: artistnames_random.IXMLNameType;
  t: integer;
begin
  mass_add_update_subgenres;
  mass_add_update_countrylist;
  if not Assigned(Form5) then
    Application.CreateForm(TForm5, Form5);
  form5.Memo1.Lines.Clear;
  form5.showmodal;
  if form5.ModalResult = mrOk then
    for t := 0 to form5.Memo1.Lines.Count - 1 do
    begin
      Name := therandomgrp.add;
      Name.Gender_restriction := 'none';
      Name.subgenre := '';
      Name.Country := '';
      Name.Subgenre_restrict := 0;
      Name.Country_restrict := 0;

      if form5.subgenrerestr.ItemIndex > 0 then
      begin
        Name.Subgenre_restrict := 1;
        Name.subgenre := form5.subgenrerestr.Text;
      end;

      if form5.countryrestr.ItemIndex > 0 then
      begin
        Name.Country_restrict := 1;
        Name.Country := form5.countryrestr.Text;
      end;

      if form5.gender.ItemIndex > 0 then
        Name.Gender_restriction := form5.gender.Text;

      Name.Text := form5.Memo1.Lines[t];
    end;

  updateartistnamelist;

end;

procedure TForm3.artistnamelistClick(Sender: TObject);
begin
  if artistnamelist.ItemIndex <> -1 then
  begin

    theartistname := therandomgrp.Name[artistnamelist.ItemIndex];
    Edit1.Text := theartistname.Text;
    ComboBox2.ItemIndex := ComboBox2.items.IndexOf
      (theartistname.Gender_restriction);
    CheckBox2.Checked := (theartistname.Subgenre_restrict = 1);
    CheckBox3.Checked := (theartistname.Country_restrict = 1);
    subgenre.ItemIndex := subgenre.items.IndexOf(theartistname.subgenre);
    countrylist2.ItemIndex := countrylist2.items.IndexOf(theartistname.Country);
  end;

end;

procedure TForm3.Edit1KeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
begin
  theartistname.Text := Edit1.Text;
  updatelistentry(artistnamelist.ItemIndex);

end;

procedure TForm3.hwfilterClick(Sender: TObject);
begin
  ListHWEquipment(hwfilter.Text);
end;

procedure TForm3.ComboBox2Click(Sender: TObject);
begin
  theartistname.Gender_restriction := ComboBox2.Text;
  updatelistentry(artistnamelist.ItemIndex);

end;

procedure TForm3.CheckBox2MouseUp(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: integer);
begin
  if CheckBox2.Checked = False then
    theartistname.Subgenre_restrict := 0
  else
    theartistname.Subgenre_restrict := 1;

end;

procedure TForm3.CheckBox3MouseUp(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: integer);
begin
  if CheckBox3.Checked = False then
    theartistname.Country_restrict := 0
  else
    theartistname.Country_restrict := 1;
end;

procedure TForm3.subgenreClick(Sender: TObject);
begin
  theartistname.subgenre := subgenre.Text;
  updatelistentry(artistnamelist.ItemIndex);

end;

procedure TForm3.countrylist2Click(Sender: TObject);
begin
  theartistname.Country := countrylist2.Text;
  updatelistentry(artistnamelist.ItemIndex);

end;

procedure TForm3.artistnamelistMouseDown(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: integer);
var
  position: TPoint;
begin
  position.X := X;
  position.Y := Y;
  if artistnamelist.ItemAtPos(position, True) = -1 then
  begin
    artistnamelist.ItemIndex := -1;
    CheckBox2.Checked := False;
    CheckBox3.Checked := False;
    subgenre.ItemIndex := -1;
    countrylist2.ItemIndex := -1;
    Edit1.Text := '';
    ComboBox2.ItemIndex := 0;
  end;

end;

procedure TForm3.Button18Click(Sender: TObject);
var
  Name: artistnames_random.IXMLNameType;
  t: integer;
begin
  importer_update_subgenres;
  importer_update_countrylist;
  form6.ComboBox1.Clear;

  for t := 0 to dabase.genre.Count - 1 do
    form6.ComboBox1.items.add(dabase.genre.items[t].DisplayName);
  form6.showmodal;
  if form6.ModalResult = mrOk then
  begin

    for t := 0 to form6.Memo1.Lines.Count - 1 do
    begin
      Name := therandomgrp.add;
      Name.Gender_restriction := 'none';
      Name.subgenre := '';
      Name.Country := '';
      Name.Subgenre_restrict := 0;
      Name.Country_restrict := 0;

      if form6.subgenrerestr.ItemIndex > 0 then
      begin
        Name.Subgenre_restrict := 1;
        Name.subgenre := form6.subgenrerestr.Text;
      end;

      if form6.countryrestr.ItemIndex > 0 then
      begin
        Name.Country_restrict := 1;
        Name.Country := form6.countryrestr.Text;
      end;

      if form6.gender.ItemIndex > 0 then
        Name.Gender_restriction := form6.gender.Text;

      Name.Text := form6.Memo1.Lines[t];
    end;
    updateartistnamelist;
  end;

end;

procedure TForm3.Button20Click(Sender: TObject);
begin
  if artistnamelist.ItemIndex <> -1 then
  begin
    therandomgrp.Delete(artistnamelist.ItemIndex);
    updateartistnamelist;
  end;

end;

procedure TForm3.Button19Click(Sender: TObject);
var
  nameinput: string;
  theartist_name: artistnames_random.IXMLNameType;
begin
  nameinput := Inputbox('Name for new artist', 'Enter new artist name:', '');
  theartist_name := therandomgrp.add;
  theartist_name.Gender_restriction := 'none';
  theartist_name.Subgenre_restrict := 0;
  theartist_name.Country_restrict := 0;
  theartist_name.Text := nameinput;
  updateartistnamelist;
end;

procedure TForm3.Button16Click(Sender: TObject);
begin
  if countrylist.ItemIndex <> -1 then
    Country.Delete(countrylist.ItemIndex);
  updatecountries;
  updatecountrylist;
end;

procedure TForm3.songnamegenrelistClick(Sender: TObject);
begin
  thesongnamegrp := thesongnames.SongNameGroup[songnamegenrelist.ItemIndex];
  updatesongnamelist;
end;

procedure TForm3.Button24Click(Sender: TObject);
var
  t: integer;
begin
  songnameimporter_update_genrelist;
  form7.showmodal;
  if form7.ModalResult = mrOk then
  begin
    for t := 0 to form7.Memo1.Lines.Count - 1 do
      thesongnamegrp.add(form7.Memo1.Lines[t]);
    updatesongnamelist;
  end;

end;

procedure updateSelectedMedia;
var
  t: integer;

  ind: integer;
begin
  Form3.ListBox5.Clear;
  ind := Form3.ListBox4.ItemIndex;
  if ind <> -1 then
    for t := 0 to releasetypes.releaseformat[ind].Subtypes.Count - 1 do
      Form3.ListBox5.items.add(releasetypes.releaseformat[ind]
        .Subtypes.Subtype[t].Text);
  Form3.Edit3.Text := releasetypes.releaseformat[ind].InternalType;
  Form3.Edit4.Text := releasetypes.releaseformat[ind].DisplayName;

end;

procedure UpdateDigitalFormatsList;
var
  t: integer;
begin
  Form3.digitalformatlist.Clear;
  if thereltype.DigitalFormatData.Count > 0 then
    for t := 0 to thereltype.DigitalFormatData.Count - 1 do
      Form3.digitalformatlist.items.add(thereltype.DigitalFormatData.Extension
        [t].Formatdesc + ' (' + thereltype.DigitalFormatData.Extension[t]
        .Name + ')');

end;

procedure TForm3.ListBox4Click(Sender: TObject);
begin
  thereltype := releasetypes.releaseformat[ListBox4.ItemIndex];
  reltypeavail.Text := IntToStr(thereltype.BecomesAvailable);
  UpdateDigitalFormatsList;
  updateSelectedMedia;

  if thereltype.DigitalFormatData.Count > 0 then
  begin
    digitalformatslabel.Show;
    digitalformatlist.Show;
    adddigiform.Show;
    deletedigiform.Show;

  end
  else
  begin
    digitalformatslabel.hide;
    digitalformatlist.hide;
    adddigiform.hide;
    deletedigiform.hide;
  end;
end;

procedure TForm3.ListBox5Click(Sender: TObject);
begin
  theselectedmediatype := releasetypes.releaseformat[ListBox4.ItemIndex]
    .Subtypes[ListBox5.ItemIndex];
  Edit5.Text := theselectedmediatype.Text;
  CheckBox4.Checked := (theselectedmediatype.Compilation = True);
  Edit6.Text := IntToStr(theselectedmediatype.Maxtracksperdisc);
  Edit7.Text := IntToStr(theselectedmediatype.Maxdiscdurationsecs);
  Edit9.Text := IntToStr(theselectedmediatype.Maxdiscs);
  Edit8.Text := IntToStr(theselectedmediatype.sides);
  CheckBox5.Checked := (theselectedmediatype.isvinyl = True);
  CheckBox6.Checked := (theselectedmediatype.Digitalfiles = True);

  if CheckBox5.Checked = True then
    maxtracksperside.Caption :=
      IntToStr(theselectedmediatype.Maxtracksperdisc div 2)
  else
    maxtracksperside.Caption := 'N/A';

end;

procedure TForm3.songnameslistClick(Sender: TObject);
begin
  Edit2.Text := thesongnamegrp.Name[songnameslist.ItemIndex];
end;

procedure updatepredefsongs;
var
  Artist, title: string;
  thesong: IXMLSongType;
  t: integer;
begin
  Form3.songslist.Clear;

  Form3.songslist.items.BeginUpdate;

  for t := 0 to predefsongs.Count - 1 do
  begin
    thesong := predefsongs.Song[t];
    Artist := thesong.Artist;
    Form3.songslist.items.add(Buildtracktitle(thesong) + ' [' +
      FormatDuration(thesong.Length) + ']');
  end;

  Form3.songslist.items.EndUpdate;

end;

procedure updaterecordlabellists;
var
  t: integer;
begin
  Form3.forcelabellist.Clear;
  Form3.relrecordlabel.Clear;
  PredefDiscographyEditor.pregenreclabel.Clear;
  LabelDiscoGraphyEditor.pregenreclabel.Clear;
  Form3.choosenewlabel.Clear;

  for t := 0 to predefrecordlabels.Count - 1 do
  begin
    if predefrecordlabels.RecordLabel[t].parentlabel = '' then
    begin
      Form3.relrecordlabel.items.add(predefrecordlabels.RecordLabel[t].Name);
      Form3.choosenewlabel.items.add(predefrecordlabels.RecordLabel[t].Name);
    end;

    Form3.forcelabellist.items.add(predefrecordlabels.RecordLabel[t].Name);
    LabelDiscoGraphyEditor.pregenreclabel.items.add
      (predefrecordlabels.RecordLabel[t].Name);
    PredefDiscographyEditor.pregenreclabel.items.add
      (predefrecordlabels.RecordLabel[t].Name);
  end;

end;

procedure UpdateArtists;
var
  t: integer;
begin
  Form3.songartist.Clear;
  Form3.remixer.Clear;
  Form3.artistname.Clear;
  form12.ComboBox1.Clear;
  Form3.relartistlist.Clear;
  Form3.relcoproducerslist.Clear;
  Form3.livesetartist.Clear;
  PredefDiscographyEditor.artistnamelist.Clear;
  LabelDiscoGraphyEditor.artistnamelist.Clear;
  LabelDiscoGraphyEditor.genrelartist.Clear;
  Form3.relcoproducerslist.items.BeginUpdate;
  Form3.songartist.items.BeginUpdate;
  Form3.remixer.items.BeginUpdate;
  Form3.livesetartist.items.BeginUpdate;
  Form3.artistname.items.BeginUpdate;
  form12.ComboBox1.items.BeginUpdate;
  Form3.relartistlist.items.BeginUpdate;
  for t := 0 to predefartists.Count - 1 do
  begin
    Form3.songartist.items.add(predefartists.band[t].Name);
    Form3.remixer.items.add(predefartists.band[t].Name);
    Form3.artistname.items.add(predefartists.band[t].Name);
    Form3.relcoproducerslist.items.add(predefartists.band[t].Name);
    form12.ComboBox1.items.add(predefartists.band[t].Name);
    Form3.relartistlist.items.add(predefartists.band[t].Name);
    Form3.livesetartist.items.add(predefartists.band[t].Name);
    PredefDiscographyEditor.artistnamelist.items.add
      (predefartists.band[t].Name);
    LabelDiscoGraphyEditor.artistnamelist.items.add(predefartists.band[t].Name);
    LabelDiscoGraphyEditor.genrelartist.items.add(predefartists.band[t].Name);
  end;
  Form3.livesetartist.items.EndUpdate;
  Form3.songartist.items.EndUpdate;
  Form3.remixer.items.EndUpdate;
  Form3.artistname.items.EndUpdate;
  Form3.relcoproducerslist.items.EndUpdate;
  form12.ComboBox1.items.EndUpdate;
  Form3.relartistlist.items.EndUpdate;

end;

procedure UpdateVocalistList;
var
  s, t: integer;
begin

  Form3.vocalist.items.BeginUpdate;
  Form3.vocalist.Clear;

  for t := 0 to predefartists.Count - 1 do
    for s := 0 to predefartists.band[t].Members.Count - 1 do
      if (predefartists.band[t].Members.Artist[s].PrimaryRole = 'Vocalist') or
        (predefartists.band[t].Members.Artist[s].SecondaryRole = 'Vocalist')
      then
        Form3.vocalist.items.add(predefartists.band[t].Members.Artist[s]
          .FirstName + ' ' + predefartists.band[t].Members.Artist[s].lastname);
  Form3.vocalist.items.EndUpdate;

end;

procedure UpdateArtistAliasesEX(Index: integer; combobox: TComboBox);
var
  t: integer;
begin
  combobox.Clear;
  for t := 0 to predefartists.band[index].alt_aliases.Count - 1 do
    combobox.items.add(predefartists.band[index].alt_aliases.Alias[t].Text);

end;

procedure UpdateArtistAliases(Index: integer);
var
  t: integer;
begin
  Form3.alt_aliases.Clear;
  for t := 0 to predefartists.band[index].alt_aliases.Count - 1 do
    Form3.alt_aliases.items.add(predefartists.band[index]
      .alt_aliases.Alias[t].Text);

end;

procedure TForm3.songslistClick(Sender: TObject);
var
  i: integer;
  str: string;
begin
  if songslist.ItemIndex = -1 then
    exit;

  thesong := predefsongs.Song[songslist.ItemIndex];
  str := Buildtracktitle(thesong);
  selectedtrack.Caption := stringreplace(str, '&', '&&', [rfReplaceAll]);

  hascoproducers.Checked := thesong.SongHasCollaborators;
  isremix.Checked := (thesong.RemixFlag = True);
  hasvocals.Checked := (thesong.hasvocals = True);
  remixer.ItemIndex := remixer.items.IndexOf(thesong.remixer);
  songartist.ItemIndex := songartist.items.IndexOf(thesong.Artist);
  if songartist.ItemIndex <> -1 then
    UpdateArtistAliases(songartist.ItemIndex);
  songusesalias.Checked := thesong.songusesalias;
  songuid.Caption := thesong.songuid;
  alt_aliases.ItemIndex := alt_aliases.items.IndexOf(thesong.SongAlias);
  songtitle.Text := thesong.Name;
  versionname.Text := thesong.versionname;
  genre.ItemIndex := genre.items.IndexOf(thesong.genre + ' / ' +
    thesong.subgenre);
  songbpm.Text := IntToStr(thesong.BPM);
  songlength.Text := IntToStr(thesong.Length);
  songwriters.Lines.Clear;
  for i := 0 to thesong.songwriters.Count - 1 do
  begin
    songwriters.Lines.add(thesong.songwriters.SongWriter[i]);

  end;
  durationprev.Caption := '[ ' + FormatDuration(thesong.Length) + ' ]';

  songqual.Text := IntToStr(thesong.songquality);
  composeyear.Text := IntToStr(thesong.composeyear);
  songrecordqual.Text := IntToStr(thesong.RecordQuality);
  vocalist.ItemIndex := vocalist.items.IndexOf(thesong.TrackVocalist);
end;

procedure TForm3.Button30Click(Sender: TObject);

begin
  thesong := predefsongs.add;
  thesong.Name := '<New Song>';
  thesong.AuthorComments.Clear;
  thesong.hasvocals := False;
  thesong.RemixFlag := False;
  thesong.versionname := '';
  thesong.SongHasCollaborators := False;
  thesong.CoProducers.Clear;
  thesong.songquality := 0;
  thesong.songusesalias := False;
  thesong.SongAlias := '';
  thesong.RecordQuality := 0;
  thesong.genre := '';
  thesong.subgenre := '';
  thesong.BPM := 0;
  thesong.Length := 0;
  thesong.composeyear := 1990;
  updatepredefsongs;
end;

procedure UpdateSongItem;
var
  Artist, title: string;
begin

  Form3.songslist.items[Form3.songslist.ItemIndex] := Buildtracktitle(thesong) +
    ' [' + FormatDuration(thesong.Length) + ']';

end;

procedure TForm3.songartistClick(Sender: TObject);
begin
  thesong.Artist := songartist.Text;
  UpdateSongItem;
  UpdateArtistAliases(songartist.ItemIndex);

end;

procedure TForm3.songtitleKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  thesong.Name := songtitle.Text;

  UpdateSongItem;
end;

procedure TForm3.remixerClick(Sender: TObject);
begin
  thesong.remixer := remixer.Text;
  versionname.Text := remixer.Text + ' Remix';
  thesong.versionname := versionname.Text;
  UpdateSongItem;

end;

procedure TForm3.versionnameKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  thesong.versionname := versionname.Text;
  UpdateSongItem;
end;

function GetVocalistSTRUCT(Name: string; var svocalband: IXMLBandType)
  : IXMLArtistType;
var
  X, t: integer;
begin
  Result := nil;
  for t := 0 to predefartists.Count - 1 do
    for X := 0 to predefartists.band[t].Members.Count - 1 do
      if Name = predefartists.band[t].Members.Artist[X].Handle then
      begin
        Result := predefartists.band[t].Members.Artist[X];
        svocalband := predefartists.band[t];
        exit;
      end;

end;

function GetVocalist(Name: string): string;
var
  X, t: integer;
begin
  Result := '';
  for t := 0 to predefartists.Count - 1 do
    for X := 0 to predefartists.band[t].Members.Count - 1 do
      if Name = predefartists.band[t].Members.Artist[X].Handle then
      begin
        Result := predefartists.band[t].Members.Artist[X].FirstName + ' ' +
          predefartists.band[t].Members.Artist[X].lastname;
        exit;
      end;

end;

procedure TForm3.Button32Click(Sender: TObject);
var
  t, i: integer;
var
  producers_string: string;
  remixer: string;
  svocalist: IXMLArtistType;
  svocalband: IXMLBandType;
  thissongartist: IXMLBandType;
  coproducertemp: IXMLBandType;
  cotempindex, artistindex: integer;
begin

  form8.Caption := 'Song Info Preview';

  currentsong := thesong;
  form8.Memo1.Lines.Clear;

  form8.Memo1.Lines.add(Buildtracktitle(currentsong));

  artistindex := GetArtistIndex(currentsong.Artist);
  thissongartist := predefartists.band[artistindex];
  producers_string := '';
  for t := 0 to predefartists.band[artistindex].Members.Count - 1 do
  begin

    producers_string := producers_string + predefartists.band[artistindex]
      .Members.Artist[t].FirstName[1] + '. ' + predefartists.band[artistindex]
      .Members.Artist[t].lastname;
    if t = predefartists.band[artistindex].Members.Count - 2 then
      producers_string := producers_string + ' & '
    else if t < predefartists.band[artistindex].Members.Count - 2 then
      producers_string := producers_string + ', ';
  end;

  form8.Memo1.Lines.add('');
  form8.Memo1.Lines.add('Written & produced by ' + producers_string);

  if currentsong.SongHasCollaborators = True then
  begin

    producers_string := '';
    for t := 0 to currentsong.CoProducers.Count - 1 do
    begin
      cotempindex := GetArtistIndex(currentsong.CoProducers.Producer[t]);

      coproducertemp := predefartists.band[cotempindex];
      for i := 0 to coproducertemp.Members.Count - 1 do
      begin
        producers_string := producers_string + coproducertemp.Members.Artist[i]
          .FirstName[1] + '. ' + coproducertemp.Members.Artist[i].lastname;
        if i < coproducertemp.Members.Count - 2 then
          producers_string := producers_string + ', ';
        if i = coproducertemp.Members.Count - 2 then
          producers_string := producers_string + ' & ';

      end;

      producers_string := producers_string + ' (' + coproducertemp.Name + ')';

      if t < currentsong.CoProducers.Count - 2 then
        producers_string := producers_string + ', ';

      if t = currentsong.CoProducers.Count - 2 then
        producers_string := producers_string + ' and ';

    end;

    form8.Memo1.Lines.add('Co-produced with ' + producers_string);

  end;

  if currentsong.RemixFlag = True then
  begin

    artistindex := GetArtistIndex(currentsong.remixer);
    producers_string := '';
    for t := 0 to predefartists.band[artistindex].Members.Count - 1 do
    begin

      producers_string := producers_string + predefartists.band[artistindex]
        .Members.Artist[t].FirstName[1] + '. ' + predefartists.band[artistindex]
        .Members.Artist[t].lastname;
      if t = predefartists.band[artistindex].Members.Count - 2 then
        producers_string := producers_string + ' & '
      else if t < predefartists.band[artistindex].Members.Count - 1 then
        producers_string := producers_string + ', ';
    end;

    remixer := producers_string;
    form8.Memo1.Lines.add('Remix and additional production by ' + remixer);

  end;

  if currentsong.hasvocals = True then
  begin
    svocalist := GetVocalistSTRUCT(currentsong.TrackVocalist, svocalband);
    if svocalband.Name <> thissongartist.Name then
      form8.Memo1.Lines.add('Vocals performed by ' +
        GetVocalist(currentsong.TrackVocalist) + ' from ' + svocalband.Name)
    else

      form8.Memo1.Lines.add('Vocals performed by ' +
        GetVocalist(currentsong.TrackVocalist));

  end;

  form8.Memo1.Lines.add('');

  form8.Memo1.Lines.add('Track BPM: ' + IntToStr(currentsong.BPM));
  form8.Memo1.Lines.add('Track duration: ' +
    FormatDuration(currentsong.Length));
  form8.Memo1.Lines.add('Track compose year: ' +
    IntToStr(currentsong.composeyear));

  form8.showmodal;

end;

procedure TForm3.genreClick(Sender: TObject);
var
  genreindex, subindex: integer;
  BPM, thesonglength: integer;
  searchgenre: string;
begin

  searchgenre := genre.Text;
  searchgenre := copy(searchgenre, Pos('/', searchgenre) + 2,
    Length(searchgenre));
  subindex := getsubgenreindex(searchgenre, genreindex);
  Button43.Enabled := True;
  thesong.genre := GenreData.genre[genreindex].Name;
  thesong.subgenre := GenreData.genre[genreindex].subgenre[subindex].Name;
  GenerateSongStatsFromGenre(genreindex, subindex, thesonglength, BPM);
  thesong.Length := thesonglength;
  thesong.BPM := BPM;
  songbpm.Text := IntToStr(BPM);
  songlength.Text := IntToStr(thesonglength);
  durationprev.Caption := '[ ' + FormatDuration(thesong.Length) + ' ]';
  UpdateSongItem;
end;

procedure TForm3.songbpmKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  if songbpm.Text <> '' then
    thesong.BPM := StrToInt(songbpm.Text);

end;

procedure TForm3.songqualKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  if songqual.Text <> '' then
    thesong.songquality := StrToInt(songqual.Text);
end;

procedure TForm3.songlengthKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  if songlength.Text <> '' then
  begin
    thesong.Length := StrToInt(songlength.Text);
    durationprev.Caption := '[ ' + FormatDuration(thesong.Length) + ' ]';
    UpdateSongItem;
  end;

end;

procedure TForm3.songrecordqualKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  if songrecordqual.Text <> '' then
    thesong.RecordQuality := StrToInt(songrecordqual.Text);

end;

procedure TForm3.composeyearKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  if composeyear.Text <> '' then
    thesong.composeyear := StrToInt(composeyear.Text);

end;

procedure TForm3.vocalistClick(Sender: TObject);
begin
  thesong.TrackVocalist := vocalist.Text;
end;

procedure TForm3.hasvocalsClick(Sender: TObject);
begin
  thesong.hasvocals := hasvocals.Checked;
  if thesong.hasvocals = False then
    vocalist.ItemIndex := -1;

end;

procedure TForm3.isremixClick(Sender: TObject);
begin
  thesong.RemixFlag := isremix.Checked;
end;

procedure TForm3.songusesaliasClick(Sender: TObject);
begin
  thesong.songusesalias := songusesalias.Checked;
  UpdateSongItem;
end;

procedure TForm3.alt_aliasesClick(Sender: TObject);
begin
  thesong.SongAlias := alt_aliases.Text;
  UpdateSongItem;
end;

procedure TForm3.Generateremixesfromthissong1Click(Sender: TObject);
var

  Index, h, amounttogenerate: integer;
  newsong, songbase: IXMLSongType;
begin
  songbase := predefsongs.Song[songslist.ItemIndex];
  form8.Show;

  form8.Caption := 'Generator Log';
  amounttogenerate := StrToInt(Inputbox('Enter number of remixes',
    'Numher of remixes to generate', '1'));
  for h := 0 to amounttogenerate - 1 do
  begin
    newsong := predefsongs.add;
    newsong := XMLGenerateRemixFromBaseSong(predefartists, songbase);
    index := predefsongs.Count - 1;
    while songremixexists(newsong, index, predefsongs) do
    begin
      form8.Memo1.Lines.add('REMIX already exists.. New attempt!');

      predefsongs.Delete(index);
      newsong := predefsongs.add;
      newsong := XMLGenerateRemixFromBaseSong(predefartists, songbase);
    end;

  end;

  updatepredefsongs;

end;

procedure TForm3.Button31Click(Sender: TObject);
var
  old: integer;
begin
  old := songslist.ItemIndex;
  predefsongs.Delete(songslist.ItemIndex);
  updatepredefsongs;
  if old = songslist.items.Count then
    songslist.ItemIndex := old - 1
  else
    songslist.ItemIndex := old;
end;

procedure TForm3.Button33Click(Sender: TObject);
var
  newartist: IXMLBandType;
  z, f, genresult: integer;
  numtogenerate: integer;
  year: integer;
begin
  numtogenerate := StrToInt(Inputbox('How many to generate',
    'Amont of artists to generate', '1'));

  year := StrToInt(Inputbox('Which year were these artists established',
    'Start Year', '0'));

  form9.showmodal;
  if form9.ModalResult = mrOk then
  begin

    for f := 0 to numtogenerate - 1 do
    begin
      newartist := predefartists.add;
      newartist := XMLGenerateBand(genresult, form9.ComboBox1.Text,
        predefartists);
      newartist.bandstartyear := year;
      for z := 0 to newartist.Members.Count - 1 do
      begin
        newartist.Members.Artist[z].MemberJoinYear := year;
      end;
      if genresult = -1 then
        predefartists.Delete(predefartists.Count - 1);
    end;
    UpdateArtists;
    UpdatePreDefBands;
  end;

end;

function GetNodeByText(ATree: TTreeView; AValue: string; AVisible: boolean)
  : TTreeNode;
var
  Node: TTreeNode;
begin
  Result := nil;
  if ATree.items.Count = 0 then
    exit;
  Node := ATree.items[0];
  while Node <> nil do
  begin
    if uppercase(Node.Text) = uppercase(AValue) then
    begin
      Result := Node;
      if AVisible then
        Result.MakeVisible;
      Break;
    end;
    Node := Node.GetNext;
  end;
end;

// Jumalauta!

// There's an annoying problem here with the label parsing
// Multiple level nesting may cause some entries located in the beginning
// of the xml data to fail to be added
// because the fucking parent label cannot be found

// SO FIX THIS MUTHAFUCKA

// TODO: Fix annoying bug with multilevel sublabels

procedure UpdateRecordLabels;
var
  treeItem: TTreeNode;
  itemHandle: TTreeNode;
  getLabelItem: TTreeNode;
  itemsmissing: integer;
  Name: string;
  missinglist: TStrings;
  parentlabeledindexlist: TStrings;
  labelindex: integer;
  Y, t: integer;
  starttime64, freq64: int64;
begin
  parentlabeledindexlist := TStringList.Create;
  StartOperationTimeMeasurement(starttime64, freq64);
  itemsmissing := 0;
  missinglist := TStringList.Create;
  // probably have to do this in two passes, first main labels
  // then sublabels on a second pass
  debug('RecordLabelUpdate: Add Parent nodes...');
  Form3.RecordLabelList.items.Clear;
  for t := 0 to predefrecordlabels.Count - 1 do
  begin
    if predefrecordlabels.RecordLabel[t].parentlabel <> '' then
    begin
      parentlabeledindexlist.add(IntToStr(t));
    end;
    if predefrecordlabels.RecordLabel[t].parentlabel = '' then
    begin
      // debug('Root label: add item '+predefrecordlabels.RecordLabel[t].Name+' to list.');
      treeItem := Form3.RecordLabelList.items.add(nil,
        predefrecordlabels.RecordLabel[t].Name);
      treeItem.imageindex := 0;
      treeItem.SelectedIndex := 0;
    end;

  end;

  (* for y := 0 to PreDefRecordLabels.Count - 1 do
    begin
    if predefrecordlabels.RecordLabel[y].ParentLabel <> '' then
    begin
    Name := predefrecordlabels.RecordLabel[y].ParentLabel;
    itemhandle := GetNodeByText(form3.RecordLabelList, Name, False);
    if itemhandle <> nil then
    begin
    treeItem := Form3.recordlabellist.Items.AddChild(itemhandle,
    predefrecordlabels.RecordLabel[y].Name);
    treeitem.imageindex := 1;
    treeitem.SelectedIndex := 1;
    form3.RecordLabelList.AlphaSort(True);
    end else
    begin

    Inc(itemsmissing);
    missinglist.Add(predefrecordlabels.RecordLabel[y].Name);
    end;

    end;
    end; *)
  // here we should do another loop to see if any of these muthafuckas can be found
  // Passs one
  itemsmissing := 0;
  missinglist.Clear;
  debug('RecordLabelUpdate: Add Child nodes...');
  for Y := 0 to parentlabeledindexlist.Count - 1 do
  begin
    // Debug('Processing entry ... '+inttostr(y));
    labelindex := StrToInt(parentlabeledindexlist[Y]);
    if GetNodeByText(Form3.RecordLabelList, predefrecordlabels.RecordLabel
      [labelindex].Name, False) = nil then
    begin
      if predefrecordlabels.RecordLabel[labelindex].parentlabel <> '' then
      begin
        Name := predefrecordlabels.RecordLabel[labelindex].parentlabel;
        itemHandle := GetNodeByText(Form3.RecordLabelList, Name, False);
        if itemHandle <> nil then
        begin
          treeItem := Form3.RecordLabelList.items.AddChild(itemHandle,
            predefrecordlabels.RecordLabel[labelindex].Name);
          // Debug('Add child node: '+predefrecordlabels.RecordLabel[y].Name);
          treeItem.imageindex := 1;
          treeItem.SelectedIndex := 1;
        end
        else
        begin
          debug('Missing label: ' + predefrecordlabels.RecordLabel
            [labelindex].Name);
          Inc(itemsmissing);
          missinglist.add(predefrecordlabels.RecordLabel[labelindex].Name);
        end;

      end;
    end;

  end;

  Form3.RecordLabelList.AlphaSort(True);

  while itemsmissing > 0 do
  begin
    debug('Resolving remaining items...');
    itemsmissing := 0;

    // missinglist.Clear;
    for Y := 0 to missinglist.Count - 1 do
    begin
      application.ProcessMessages;
      debug('Processing entry ... ' + IntToStr(Y));
      if GetNodeByText(Form3.RecordLabelList, missinglist[Y], False) = nil then
      begin
        labelindex := GetRecordLabelIndex(missinglist[Y], predefrecordlabels);
        if predefrecordlabels.RecordLabel[labelindex].parentlabel <> '' then
        begin
          Name := predefrecordlabels.RecordLabel[labelindex].parentlabel;
          itemHandle := GetNodeByText(Form3.RecordLabelList, Name, False);
          if itemHandle <> nil then
          begin
            treeItem := Form3.RecordLabelList.items.AddChild(itemHandle,
              predefrecordlabels.RecordLabel[labelindex].Name);
            treeItem.imageindex := 1;
            treeItem.SelectedIndex := 1;
            debug('Adding: ' + predefrecordlabels.RecordLabel[labelindex].Name);

            Form3.RecordLabelList.AlphaSort(True);
          end
          else
          begin
            debug('VITTU APUA I AM NOT ABLE TO FIND LABEL ' +
              predefrecordlabels.RecordLabel[labelindex].Name +
              ' parent == ' + Name);
            missinglist.add(predefrecordlabels.RecordLabel[labelindex].Name);
            Inc(itemsmissing);
          end;

        end;
      end;

    end;

  end;

  if itemsmissing > 0 then

    MessageDlg('Homo paska vittu!' + #13 + #10 + '' + #13 + #10 +
      'Missing items: ' + IntToStr(itemsmissing) + #13 + #10 + '' + #13 + #10 +
      missinglist.Text + ' -- Should not vittu happen I suppoSE!!',
      mtInformation, [mbOK], 0);

  Form3.RecordLabelList.AlphaSort(True);
  debug(' =============== ');
  EndOperationTimeMeasurement(starttime64, freq64,
    'Record label update time: ');
  debug(' =============== ');

end;

procedure updatesignedartists;
var
  t: integer;
begin
  Form3.signedartists.Clear;
  for t := 0 to therecordlabel.signedartists.Count - 1 do
    Form3.signedartists.items.add(therecordlabel.signedartists.Contract
      [t].Text);

end;

procedure TForm3.FillInRecordLabelInfo(Name: string);
var
  t, i: integer;
  labelind: integer;
  strtemp: TStringList;

begin

  labelind := GetRecordLabelIndex(Name, predefrecordlabels);

  therecordlabel := predefrecordlabels.RecordLabel[labelind];
  UpdateParentSelector;

  labelname.Text := therecordlabel.Name;
  founded.Text := IntToStr(therecordlabel.FoundedYear);
  managerslist.Clear;
  cdenabled.Checked := therecordlabel.ReleaseSettings.Cd;
  vinylenabled.Checked := therecordlabel.ReleaseSettings.Vinyl;
  digitalenabled.Checked := therecordlabel.ReleaseSettings.Digital;
  DigitalSwitch_Title.Text := therecordlabel.LabelDigitalSwitchMSGTitle;
  DigitalSwitch_Text.Text := therecordlabel.LabelDigitalSwitchMSGText;
  UseAIForDescriptions.Checked := therecordlabel.GenerateAIHypeText;

  labeldefunctdate.Text := therecordlabel.labeldefunctdate;
  relnumstartsfrom.Text := IntToStr(therecordlabel.ReleaseNumberStart);
  labeldefunctannouncement.Text :=
    stringreplace(therecordlabel.labeldefunctannouncement, #10, #13#10,
    [rfReplaceAll]);
  updatesublabels;
  if therecordlabel.LabelDefunctSublabelSelection <> '' then
  begin
    debug('Vittu --!');
    for t := 0 to selectaffectedSubLabels.items.Count - 1 do
      selectaffectedSubLabels.Checked[t] := False;

    strtemp := TStringList.Create;
    strtemp.CommaText := therecordlabel.LabelDefunctSublabelSelection;
    for t := 0 to strtemp.Count - 1 do
    begin
      debug('item == ' + strtemp[t]);
      for i := 0 to selectaffectedSubLabels.items.Count - 1 do
      begin
        debug('HOMO ' + selectaffectedSubLabels.items[i] + ' vs ' + strtemp[t]);
        if selectaffectedSubLabels.items[i] = strtemp[t] then
          selectaffectedSubLabels.Checked[i] := True;
      end;
    end;
    debug(strtemp.Text);
  end;

  labellaunchmsg.Text := stringreplace(therecordlabel.LabelLaunchMessage, #10,
    #13#10, [rfReplaceAll]);
  relaunchmsg.Text := stringreplace(therecordlabel.LabelRelaunchMessage, #10,
    #13#10, [rfReplaceAll]);
  relaunchdate.Text := therecordlabel.LabelRelaunchDate;

  labeldesc.Text := stringreplace(therecordlabel.LabelDescription, #10, #13#10,
    [rfReplaceAll]);
  terminateremaining.Checked := therecordlabel.LabelDefunctTerminateRemaining;
  movetonewlabel.Checked := (therecordlabel.LabelDefunctMoveTarget <> '');
  agelimit.Text := IntToStr(therecordlabel.ArtistAgeLimit);
  demoq.Text := IntToStr(therecordlabel.DemoQualityMinimum);
  foundeddate.Text := therecordlabel.foundeddate;

  digitalrerelease.Checked := therecordlabel.ReleaseVinylsDigitally;
  digitalversionsstart.Enabled :=
    (therecordlabel.DigitalReleaseStartDate <> '');
  DigitalSublabel.Enabled := (therecordlabel.DigitalReleaseSublabel <> '');
  if therecordlabel.DigitalReleaseSublabel <> '' then
  begin
    DigitalSublabel.ItemIndex := DigitalSublabel.items.IndexOf
      (therecordlabel.DigitalReleaseSublabel);
    usesublabelfordigitals.Checked := True;
  end
  else
  begin
    usesublabelfordigitals.Checked := False;
    DigitalSublabel.ItemIndex := -1;
  end;

  digitalversionsstart.Text := therecordlabel.DigitalReleaseStartDate;
  movetodigitalreleases.Checked :=
    (therecordlabel.SwitchToDigitalReleases <> '');
  MoveToDigitalDate.Text := therecordlabel.SwitchToDigitalReleases;

  if therecordlabel.LabelDefunctMoveTarget <> '' then
    choosenewlabel.ItemIndex := choosenewlabel.items.IndexOf
      (therecordlabel.LabelDefunctMoveTarget)
  else
    choosenewlabel.ItemIndex := -1;

  for i := 0 to therecordlabel.LabelManagers.Count - 1 do
    managerslist.items.add(therecordlabel.LabelManagers.Person[i]);

  if therecordlabel.parentlabel <> '' then
    parentlabel.ItemIndex := parentlabel.items.IndexOf
      (therecordlabel.parentlabel)
  else
    parentlabel.ItemIndex := 0;

  labelisactive.Checked := therecordlabel.LabelActive;

  releasemaingenre.ItemIndex := releasemaingenre.items.IndexOf
    (therecordlabel.ReleasesMainGenre);
  labelURL.Text := therecordlabel.labelURL;
  usesinglerelcode.Checked := therecordlabel.UseSingleReleaseCode;
 // Button230.Enabled := CheckForWebsite(therecordlabel);
  updatesubgenres;
  releaseonlyflag.Checked := (therecordlabel.ReleasesFixSubGenre = True);
  if (therecordlabel.ReleasesFixSubGenre = True) then
    releasesubgenre.ItemIndex := releasesubgenre.items.IndexOf
      (therecordlabel.ReleasesSubGenre);
  staffsize.Text := IntToStr(therecordlabel.staffsize);
  contactinfo.Text := therecordlabel.Contact;
  updatesignedartists;
  if therecordlabel.LogoImage <> '' then
  begin
    LoadImageFromVFS('GFX\RecordLabelLogos\' + therecordlabel.LogoImage,
      Image3.picture);

  end
  else
    Image3.picture.Assign(nil);
  labelcash.Text := IntToStr(therecordlabel.cash);
  cdrelcode.Text := therecordlabel.Releasecodes.Cd;
  vinylrelcode.Text := therecordlabel.Releasecodes.Vinyl;
  digitalrelcode.Text := therecordlabel.Releasecodes.Digital;
  cdrelcodeprev.Caption := format(therecordlabel.Releasecodes.Cd, [1]);
  vinylrelcodeprev.Caption := format(therecordlabel.Releasecodes.Vinyl, [1]);
  digitalrelcodeprev.Caption :=
    format(therecordlabel.Releasecodes.Digital, [1]);

end;

procedure TForm3.Button42Click(Sender: TObject);
begin
  predefsongs.Clear;
  updatepredefsongs;
end;

procedure TForm3.Button44Click(Sender: TObject);
var
  newsong: IXMLSongType;
  basesong: IXMLSongType;
  i, num: integer;
  choi, X: integer;
begin
  form11.Show;
  form11.descr.Caption := 'Generating songs';
  form11.ProgressBar1.max := num;

  num := StrToInt(Inputbox('num of songs', 'number of songs to generate', '1'));
  for i := 0 to num - 1 do
  begin
    form11.ProgressBar1.position := i;
    choi := random(85);
    if (choi < 4) and (predefsongs.Count > 0) then
    begin
      newsong := predefsongs.add;
      X := random(predefsongs.Count);
      basesong := predefsongs.Song[X];
      newsong := XMLGenerateRemixFromBaseSong(predefartists, basesong);
    end
    else

    begin
      newsong := predefsongs.add;
      newsong := XMLGenerateNewTrack(predefartists, False);
    end;
  end;
  form11.hide;
  updatepredefsongs;

end;

procedure TForm3.Button25Click(Sender: TObject);
begin
  form8.Caption := 'Compile log';
  form8.Show;
  form8.Memo1.Lines.add('Collecting genre data..');
  CompileGenres;
  form8.Memo1.Lines.add('Saving genre data..');
  SaveGenres;
  form8.Memo1.Lines.add('Collecting band + artist data..');
  CompileCharactersAndBands;
  form8.Memo1.Lines.add('Saving band data..');
  saveartists;
  savebands;
  form8.Memo1.Lines.add('Collecting song data..');
  CompileSongs;
  form8.Memo1.Lines.add('Saving song data..');
  SaveSongs;
  form8.Memo1.Lines.add('All done! [Work in progress]');

end;

procedure TForm3.Button43Click(Sender: TObject);
begin
  songtitle.Text := GenerateTrackName(thesong, songindex, predefartists,
    predefsongs);
  thesong.Name := songtitle.Text;
  UpdateSongItem;
end;

procedure TForm3.Button23Click(Sender: TObject);
var
  t: integer;
begin
  form10.Memo1.Clear;
  form10.showmodal;
  if form10.ModalResult = mrOk then
  begin
    for t := 0 to form10.Memo1.Lines.Count - 1 do
      thesongnamegrp.add(form10.Memo1.Lines[t]);
    updatesongnamelist;
  end;

end;

procedure TForm3.Button22Click(Sender: TObject);
var
  old: integer;
begin
  old := songnameslist.ItemIndex;
  thesongnamegrp.Delete(songnameslist.ItemIndex);
  updatesongnamelist;
  if old = songnameslist.items.Count then
    songnameslist.ItemIndex := old - 1
  else
    songnameslist.ItemIndex := old;

end;

procedure TForm3.Button6Click(Sender: TObject);
begin
  GenreData.genre[ListBox1.ItemIndex].Delete(ListBox2.ItemIndex);
  updatesubgenres;
end;

procedure TForm3.releaseonlyflagClick(Sender: TObject);
begin
  therecordlabel.ReleasesFixSubGenre := releaseonlyflag.Checked;
  releasesubgenre.Enabled := releaseonlyflag.Checked;
end;

procedure TForm3.signedartistsClick(Sender: TObject);
var
  artistindex: integer;
  thisartist: IXMLBandType;

begin
  Button106.Enabled := True;

  thecontract := therecordlabel.signedartists.Contract[signedartists.ItemIndex];
  artistindex := GetArtistIndex(thecontract.Text);
  if artistindex <> -1 then
  begin
    thisartist := predefartists.band[artistindex];
    artistgenre.Caption := 'artist genre: ' + thisartist.bandmaingenre;
    if thisartist.BandFixedSubGenre = True then
      artistgenre.Caption := 'artist genre: ' + thisartist.bandmaingenre + ' / '
        + thisartist.bandsubgenre;

  end;

  artistname.ItemIndex := artistname.items.IndexOf(thecontract.Text);
  signedsince.Text := thecontract.Signed_since;
  contractexpires.Text := thecontract.Contract_expire;
end;

procedure TForm3.Button40Click(Sender: TObject);
begin
  thecontract := therecordlabel.signedartists.add;
  thecontract.Text := 'new artist';
  thecontract.Signed_since :=
    datetostr(encodedateday(therecordlabel.FoundedYear, random(363)));
  thecontract.Contract_expire :=
    datetostr(encodedateday(therecordlabel.FoundedYear + 1 + random(12),
    random(363)));
  thecontract.Releaseroyalty_artist := 0.50;
  thecontract.Releaseroyalty_label := 0.50;
  thecontract.Advanceminimum := 150000;
  thecontract.Advancemaximum := 250000;
  thecontract.Livecut_artist := 0.50;
  thecontract.Livecut_label := 0.50;
  thecontract.Release_singles := 10;
  thecontract.Release_albums := 5;

  updatesignedartists;

end;

procedure TForm3.artistnameClick(Sender: TObject);
var
  artistindex: integer;
var
  thisartist: IXMLBandType;
begin

  thecontract.Text := artistname.Text;
  artistindex := GetArtistIndex(thecontract.Text);
  if artistindex <> -1 then
  begin
    thisartist := predefartists.band[artistindex];
    artistgenre.Caption := 'artist genre: ' + thisartist.bandmaingenre;
    if thisartist.BandFixedSubGenre = True then
      artistgenre.Caption := 'artist genre: ' + thisartist.bandmaingenre + ' / '
        + thisartist.bandsubgenre;

  end;
  signedartists.items[signedartists.ItemIndex] := thecontract.Text;
end;

procedure TForm3.signedsinceKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  if signedsince.Text <> '' then
    thecontract.Signed_since := signedsince.Text;
end;

procedure TForm3.contractexpiresKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  if contractexpires.Text <> '' then
    thecontract.Contract_expire := contractexpires.Text;
end;

procedure TForm3.Button41Click(Sender: TObject);
begin
  therecordlabel.signedartists.Delete(signedartists.ItemIndex);
  updatesignedartists;

end;

procedure TForm3.releasemaingenreClick(Sender: TObject);
begin
  therecordlabel.ReleasesMainGenre := releasemaingenre.Text;
  updatesubgenres;

end;

procedure TForm3.labelnameKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
var
  hnd: HTREEITEM;
  oldname: string;
  thetreeitem: TTreeNode;
begin
  oldname := therecordlabel.Name;
  therecordlabel.Name := labelname.Text;
  thetreeitem := GetNodeByText(Form3.RecordLabelList, oldname, False);

  // hnd := GetItemByName(Form3.RecordLabelList.Handle, nil, PChar(therecordlabel.Name));
  // thetreeitem := Form3.RecordLabelList.Items.GetNode(hnd);
  if thetreeitem <> nil then
  begin
    thetreeitem.Text := therecordlabel.Name;
    debug('updating record label hash map..');
    BuildRecordLabelIndexMap(predefrecordlabels);

  end
  else
    debug('JUMA LAUTA IA CAN NOT FUCKING FIND THAT PASKA HOMO!');

end;

procedure TForm3.foundedKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  if founded.Text <> '' then
    therecordlabel.FoundedYear := StrToInt(founded.Text);
end;

procedure TForm3.Button36Click(Sender: TObject);
var
  i: integer;
  theinput: string;
begin
  theinput := Inputbox('enter name', 'Enter name for label manager:', '');
  therecordlabel.LabelManagers.add(theinput);
  managerslist.Clear;
  for i := 0 to therecordlabel.LabelManagers.Count - 1 do
    managerslist.items.add(therecordlabel.LabelManagers.Person[i]);
end;

procedure TForm3.Button37Click(Sender: TObject);
var
  i: integer;
begin

  therecordlabel.LabelManagers.Delete(managerslist.ItemIndex);
  managerslist.Clear;
  for i := 0 to therecordlabel.LabelManagers.Count - 1 do
    managerslist.items.add(therecordlabel.LabelManagers.Person[i]);
end;

procedure TForm3.Button34Click(Sender: TObject);
var
  newlabel: IXMLRecordLabelType;
begin
  newlabel := predefrecordlabels.add;
  newlabel.Name := '<New Record Label>';
  newlabel.FoundedYear := 2000;
  newlabel.LabelManagers.Clear;
  newlabel.Releasecodes.Vinyl := '';
  newlabel.Releasecodes.Cd := '';
  newlabel.Releasecodes.Digital := '';
  newlabel.Contact := '';
  newlabel.cash := 0;
  newlabel.staffsize := 2 + random(15);
  newlabel.signedartists.Clear;
  newlabel.LabelActive := True;
  newlabel.ReleaseSettings.Cd := True;
  newlabel.ReleaseSettings.Vinyl := True;
  newlabel.ReleaseSettings.Digital := True;
  newlabel.LabelDefunctTerminateRemaining := False;

  newlabel.ReleasesFixSubGenre := False;
  newlabel.UseSingleReleaseCode := False;
  newlabel.ArtistAgeLimit := 18 + random(3);
  newlabel.DemoQualityMinimum := 30 + random(60);
  newlabel.ReleaseNumberStart := 0;
  newlabel.ReleaseVinylsDigitally := False;
  // newlabel.DigitalReleaseStartingYear := ;
  UpdateRecordLabels;
  updaterecordlabellists;
  debug('updating record label hash map..');
  BuildRecordLabelIndexMap(predefrecordlabels);

end;

procedure TForm3.cdrelcodeKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  therecordlabel.Releasecodes.Cd := cdrelcode.Text;
  cdrelcodeprev.Caption := format(therecordlabel.Releasecodes.Cd,
    [therecordlabel.ReleaseNumberStart + 1]);

end;

procedure TForm3.vinylrelcodeKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  therecordlabel.Releasecodes.Vinyl := vinylrelcode.Text;

  vinylrelcodeprev.Caption := format(therecordlabel.Releasecodes.Vinyl,
    [therecordlabel.ReleaseNumberStart + 1]);

end;

procedure TForm3.digitalrelcodeKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  therecordlabel.Releasecodes.Digital := digitalrelcode.Text;
  digitalrelcodeprev.Caption := format(therecordlabel.Releasecodes.Digital,
    [therecordlabel.ReleaseNumberStart + 1]);

end;

procedure TForm3.releasesubgenreClick(Sender: TObject);
begin
  therecordlabel.ReleasesSubGenre := releasesubgenre.Text;

end;

procedure TForm3.staffsizeKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  therecordlabel.staffsize := StrToInt(staffsize.Text);
end;

procedure UpdateParentSelector;
var
  i: integer;
begin
  Form3.parentlabel.Clear;
  Form3.parentlabel.items.add('<< No parent label >>');
  for i := 0 to predefrecordlabels.Count - 1 do
  begin
    if predefrecordlabels.RecordLabel[i].Name <> therecordlabel.Name then
      Form3.parentlabel.items.add(predefrecordlabels.RecordLabel[i].Name);
  end;

end;

procedure updatesublabels;
var
  parentlabel: string;

  i: integer;
begin
  Form3.selectaffectedSubLabels.Clear;
  Form3.sublabels.Clear;
  Form3.DigitalSublabel.Clear;

  // for digital release sublabel selection, must use the root label tree
  // how the fuck to get that? LOL
  parentlabel := therecordlabel.parentlabel;

  for i := 0 to predefrecordlabels.Count - 1 do
  begin

    if (parentlabel = '') and
      (predefrecordlabels.RecordLabel[i].parentlabel = therecordlabel.Name) then
    begin
      if Form3.DigitalSublabel.items.IndexOf(predefrecordlabels.RecordLabel[i]
        .Name) = -1 then
        Form3.DigitalSublabel.items.add(predefrecordlabels.RecordLabel[i].Name);
    end;

    if (predefrecordlabels.RecordLabel[i].parentlabel = parentlabel) and
      (parentlabel <> '') then
    begin

      if Form3.DigitalSublabel.items.IndexOf(predefrecordlabels.RecordLabel[i]
        .Name) = -1 then
        Form3.DigitalSublabel.items.add(predefrecordlabels.RecordLabel[i].Name);
    end;

    if (predefrecordlabels.RecordLabel[i].parentlabel <> '') and
      (predefrecordlabels.RecordLabel[i].ReleasesMainGenre + ' / ' +
      predefrecordlabels.RecordLabel[i].ReleasesSubGenre = therecordlabel.
      ReleasesMainGenre + ' / ' + therecordlabel.ReleasesSubGenre) then
    begin

      if Form3.DigitalSublabel.items.IndexOf(predefrecordlabels.RecordLabel[i]
        .Name) = -1 then
        Form3.DigitalSublabel.items.add(predefrecordlabels.RecordLabel[i].Name);
    end;

  end;

  for i := 0 to predefrecordlabels.Count - 1 do
  begin

    if (predefrecordlabels.RecordLabel[i].parentlabel = therecordlabel.Name)
    then
    begin
      Form3.sublabels.items.add(predefrecordlabels.RecordLabel[i].Name);
      Form3.selectaffectedSubLabels.items.add
        (predefrecordlabels.RecordLabel[i].Name);
    end;
  end;
end;

procedure updatereleasesublabels(Name: string);
var
  reclabel: IXMLRecordLabelType;
var
  level: string;
  recordlabelind, X, t: integer;
begin
  level := '';
  Form3.sublabelsel.Clear;
  recordlabelind := GetRecordLabelIndex(Name, predefrecordlabels);
  if recordlabelind <> -1 then
  begin
    reclabel := predefrecordlabels.RecordLabel[recordlabelind];

    for t := 0 to predefrecordlabels.Count - 1 do
    begin
      level := '';
      if predefrecordlabels.RecordLabel[t].parentlabel = Name then
      begin
        Form3.sublabelsel.items.add(predefrecordlabels.RecordLabel[t].Name);
        level := level + '    ';
        for X := 0 to predefrecordlabels.Count - 1 do
        begin
          // check for sublabels
          if predefrecordlabels.RecordLabel[X].parentlabel = predefrecordlabels.
            RecordLabel[t].Name then
          begin
            Form3.sublabelsel.items.add
              (level + predefrecordlabels.RecordLabel[X].Name);

          end;

        end;

      end;

    end;

  end;

end;

procedure TForm3.Button38Click(Sender: TObject);
var
  t, targetind: integer;
  sublabeltarget: IXMLRecordLabelType;
begin

  form45.labelselector.Clear;

  for t := 0 to predefrecordlabels.Count - 1 do
  begin
    if predefrecordlabels.RecordLabel[t].Name <> therecordlabel.Name then
      form45.labelselector.items.add(predefrecordlabels.RecordLabel[t].Name);
  end;

  form45.showmodal;

  targetind := GetRecordLabelIndex(form45.labelselector.Text,
    predefrecordlabels);
  if targetind <> -1 then
  begin
    sublabeltarget := predefrecordlabels.RecordLabel[targetind];
    sublabeltarget.parentlabel := therecordlabel.Name;
  end;

  updatesublabels;
  UpdateRecordLabels;
end;

procedure TForm3.Button39Click(Sender: TObject);
var
  targetind: integer;
  sublabeltarget: IXMLRecordLabelType;
begin
  targetind := GetRecordLabelIndex(sublabels.items[sublabels.ItemIndex],
    predefrecordlabels);
  if targetind <> -1 then
  begin
    sublabeltarget := predefrecordlabels.RecordLabel[targetind];
    sublabeltarget.parentlabel := '';
  end;
  updatesublabels;
  UpdateRecordLabels;

end;

procedure TForm3.Button55Click(Sender: TObject);
var
  str: string;
  t: integer;
begin
  form12.ListBox1.Clear;
  for t := 0 to thesong.CoProducers.Count - 1 do
    form12.ListBox1.items.add(thesong.CoProducers.Producer[t]);

  form12.showmodal;
  UpdateSongItem;
  str := Buildtracktitle(thesong);
  selectedtrack.Caption := stringreplace(str, '&', '&&', [rfReplaceAll]);

end;

procedure TForm3.hascoproducersClick(Sender: TObject);
begin
  thesong.SongHasCollaborators := hascoproducers.Checked;
  UpdateSongItem;
end;

function GetRecordLabelIndex(Name: string): integer;
var
  t: integer;
begin
  Result := -1;
  for t := 0 to predefrecordlabels.Count - 1 do
    if Name = predefrecordlabels.RecordLabel[t].Name then
    begin
      Result := t;
      exit;
    end;

end;

procedure UpdateSelectedRelease;
var
  RecordLabel: IXMLRecordLabelType;
  Artist, releasecode: string;
  f: integer;
  artistmore: string;
  labelindex, t: integer;
begin
  Artist := therelease.Artist;

  if therelease.UseAlias = True then
    Artist := therelease.releasealias;

  if therelease.ReleaseCredits.Count > 0 then
  begin
    artistmore := '';
    for f := 0 to therelease.ReleaseCredits.Count - 1 do
    begin
      if therelease.ReleaseCredits.ReleaseCoProducer[f].concatenation = ',' then
        artistmore := artistmore + therelease.ReleaseCredits.ReleaseCoProducer
          [f].concatenation + ' '
      else
        artistmore := artistmore + ' ' +
          therelease.ReleaseCredits.ReleaseCoProducer[f].concatenation + ' ';
      artistmore := artistmore + therelease.ReleaseCredits.
        ReleaseCoProducer[f].Text;
    end;
    Artist := Artist + artistmore;

    if therelease.JointAlias = True then
    begin
      if therelease.useonlyjointalias = True then
        Artist := therelease.JointAliasName
      else
        Artist := Artist + ' pres. ' + therelease.JointAliasName;

    end;

  end;

  labelindex := GetRecordLabelIndex(therelease.RecordLabel);
  if labelindex <> -1 then
  begin
    RecordLabel := predefrecordlabels.RecordLabel[labelindex];

    if therelease.format = 'CD' then
      releasecode := BuildReleaseCode(RecordLabel, RELEASE_FORMAT_CD,
        therelease.ReleaseNumber, therelease.usesublabel,
        therelease.sublabelname)
    else if therelease.format = 'Vinyl' then
      releasecode := BuildReleaseCode(RecordLabel, RELEASE_FORMAT_VINYL,
        therelease.ReleaseNumber, therelease.usesublabel,
        therelease.sublabelname)
    else if therelease.format = 'Digital' then
      releasecode := BuildReleaseCode(RecordLabel, RELEASE_FORMAT_MP3,
        therelease.ReleaseNumber, therelease.usesublabel,
        therelease.sublabelname);
  end
  else
    releasecode := 'Unnamed';

  if therelease.CDrFlag = True then
    releasecode := 'CDr';
  if (therelease.VariousArtists = True) and (therelease.Artist = '') then
    Form3.releaseslist.items[Form3.releaseslist.ItemIndex] :=
      format('[%s] Various Artists - %s', [releasecode, therelease.title])
  else

    Form3.releaseslist.items[Form3.releaseslist.ItemIndex] :=
      format('[%s] %s - %s', [releasecode, Artist, therelease.title]);

end;

procedure RefreshReleases;
var
  therelease: predefinedreleases.IXMLReleaseType;
  RecordLabel: IXMLRecordLabelType;
  f: integer;
  artistmore: string;

  Artist, releasecode: string;
  labelindex, t: integer;
begin
  Form3.releaseslist.Clear;

  for t := 0 to predefreleases.Count - 1 do
  begin
    therelease := predefreleases.Release[t];
    // showmessage('release XML : '+therelease.xml);
    labelindex := GetRecordLabelIndex(therelease.RecordLabel);
    Artist := therelease.Artist;
    if therelease.UseAlias = True then
      Artist := therelease.releasealias;

    if therelease.ReleaseCredits.Count > 0 then
    begin
      artistmore := '';
      for f := 0 to therelease.ReleaseCredits.Count - 1 do
      begin
        if therelease.ReleaseCredits.ReleaseCoProducer[f].concatenation = ','
        then
          artistmore := artistmore + therelease.ReleaseCredits.ReleaseCoProducer
            [f].concatenation + ' '
        else
          artistmore := artistmore + ' ' +
            therelease.ReleaseCredits.ReleaseCoProducer[f].concatenation + ' ';
        artistmore := artistmore + therelease.ReleaseCredits.
          ReleaseCoProducer[f].Text;
      end;
      Artist := Artist + artistmore;

      if therelease.JointAlias = True then
      begin
        if therelease.useonlyjointalias = True then
          Artist := therelease.JointAliasName
        else
          Artist := Artist + ' pres. ' + therelease.JointAliasName;

      end;

    end;

    if labelindex <> -1 then
    begin
      RecordLabel := predefrecordlabels.RecordLabel[labelindex];

      if therelease.format = 'CD' then
        releasecode := BuildReleaseCode(RecordLabel, RELEASE_FORMAT_CD,
          therelease.ReleaseNumber, therelease.usesublabel,
          therelease.sublabelname)
      else if therelease.format = 'Vinyl' then
        releasecode := BuildReleaseCode(RecordLabel, RELEASE_FORMAT_VINYL,
          therelease.ReleaseNumber, therelease.usesublabel,
          therelease.sublabelname)
      else if therelease.format = 'Digital' then
        releasecode := BuildReleaseCode(RecordLabel, RELEASE_FORMAT_MP3,
          therelease.ReleaseNumber, therelease.usesublabel,
          therelease.sublabelname);
    end
    else
      releasecode := 'Unnamed';
    if therelease.CDrFlag = True then
      releasecode := 'CDr';

    if (therelease.VariousArtists = True) and (therelease.Artist = '') then
      Form3.releaseslist.items.add(format('[%s] Various Artists - %s',
        [releasecode, therelease.title]))
    else

      Form3.releaseslist.items.add(format('[%s] %s - %s', [releasecode, Artist,
        therelease.title]));
  end;

end;

procedure TForm3.Button52Click(Sender: TObject);
begin
  ShowMessage('Title: "' + songextracttitle(Buildtracktitle(thesong)) + '"' +
    #13#10 + 'Artist: "' + songextractartist(Buildtracktitle(thesong)) + '"' +
    #13#10 + 'Version: "' + SongExtractVersion(Buildtracktitle(thesong)) + '"');

end;

procedure UpdateReleaseDiscList(rel: predefinedreleases.IXMLReleaseType);
var
  t: integer;
begin
  Form3.disclist.Clear;
  for t := 0 to rel.tracklist.Count - 1 do
    Form3.disclist.items.add(IntToStr(t + 1));
  Form3.numdiscs.Caption := IntToStr(rel.tracklist.Count) + ' discs';
end;

function ListGetItemTrimmed(str: string; const list: TStrings): integer;
var
  Y: integer;
begin
  Result := -1;
  for Y := 0 to list.Count - 1 do
  begin
    if str = trim(list[Y]) then
    begin
      Result := Y;
      exit;

    end;

  end;

end;

procedure TForm3.releaseslistClick(Sender: TObject);
var
  i: integer;
  thatlabel: string;
  newparentlabel, parentlabel: integer;
begin
  if releaseslist.ItemIndex = -1 then
    exit;

  tracklist.Clear;
  therelease := predefreleases.Release[releaseslist.ItemIndex];
  relartistlist.ItemIndex := relartistlist.items.IndexOf(therelease.Artist);
  if therelease.Artist <> '' then
    UpdateArtistAliasesEX(GetArtistIndex(therelease.Artist, predefartists),
      rel_aliases);
  releasealias.Checked := therelease.UseAlias;
  if releasealias.Checked = True then
    rel_aliases.ItemIndex := rel_aliases.items.IndexOf(therelease.releasealias)
  else
    rel_aliases.ItemIndex := -1;
  songstartind.Text := IntToStr(therelease.SongStartIndex);
  songendind.Text := IntToStr(therelease.SongEndIndex);

  reltitle.Text := therelease.title;
  labelhypetext.Text := therelease.labelhypetext;
  labelhypetext.Text := stringreplace(labelhypetext.Text, #10, #13#10,
    [rfReplaceAll]);
  releaseisCDR.Checked := therelease.CDrFlag;
  if therelease.CDrFlag = True then
  begin
    relrecordlabel.ItemIndex := -1;
    relrecordlabel.Enabled := False;

  end
  else

  begin

    usesublabel.Checked := False;
    relrecordlabel.ItemIndex := relrecordlabel.items.IndexOf
      (therelease.RecordLabel);

    if relrecordlabel.ItemIndex = -1 then
    begin
      for i := 0 to predefrecordlabels.Count - 1 do
      begin
        if (predefrecordlabels.RecordLabel[i].Name = therelease.RecordLabel) and
          (predefrecordlabels.RecordLabel[i].parentlabel <> '') then
        begin
          debug('Found parent label ' + predefrecordlabels.RecordLabel[i]
            .parentlabel);
          parentlabel := GetRecordLabelIndex(predefrecordlabels.RecordLabel[i]
            .parentlabel);
          if predefrecordlabels.RecordLabel[parentlabel].parentlabel = '' then
          begin
            thatlabel := predefrecordlabels.RecordLabel[parentlabel].Name;
            relrecordlabel.ItemIndex := relrecordlabel.items.IndexOf(thatlabel);
            debug('Parent label = ' + thatlabel);
            updatereleasesublabels(thatlabel);
            sublabelsel.ItemIndex := ListGetItemTrimmed(therelease.RecordLabel,
              sublabelsel.items);
          end
          else
          begin
            debug('Parsing through label tree to find main label');
            debug('Now at ' + predefrecordlabels.RecordLabel[parentlabel].Name);
            newparentlabel := parentlabel;
            while predefrecordlabels.RecordLabel[newparentlabel]
              .parentlabel <> '' do
            begin
              debug('parsing at ' + predefrecordlabels.RecordLabel
                [newparentlabel].Name + ' parent=' + thatlabel);
              thatlabel := predefrecordlabels.RecordLabel[newparentlabel]
                .parentlabel;
              newparentlabel := GetRecordLabelIndex(thatlabel);
            end;

            if newparentlabel <> -1 then
            begin
              relrecordlabel.ItemIndex := relrecordlabel.items.IndexOf
                (thatlabel);

              thatlabel := predefrecordlabels.RecordLabel[newparentlabel].Name;
              debug('The parent label is ' + thatlabel);

            end;

          end;
          debug('out of the vittu saatana loop perse');
          usesublabel.Checked := True;
          updatereleasesublabels(thatlabel);
          sublabelsel.ItemIndex := ListGetItemTrimmed(therelease.RecordLabel,
            sublabelsel.items);
          Break;
        end;

      end;

    end;

    relrecordlabel.Enabled := True;
  end;

  useonlyjointalias.Checked := therelease.useonlyjointalias;

  sublabelsel.Enabled := usesublabel.Checked;

  Image1.picture.Assign(nil);
  Image2.picture.Assign(nil);
  retailprice.Text := floattostr(therelease.retailprice);
  if therelease.CoverImageFront <> '' then
    LoadImageFromVFS('GFX\CoverImages\' + therelease.CoverImageFront,
      Image1.picture);

  if therelease.CoverImageBack <> '' then
    LoadImageFromVFS('GFX\CoverImages\' + therelease.CoverImageBack,
      Image2.picture);

  reldate.Text := therelease.ReleaseDate;

  relstatus.ItemIndex := relstatus.items.IndexOf(therelease.ReleaseStatus);
  VAFlag.Checked := therelease.VariousArtists;
  relnum.Text := IntToStr(therelease.ReleaseNumber);
  relgenre.ItemIndex := relgenre.items.IndexOf(therelease.genre);
  releaseformat.ItemIndex := releaseformat.items.IndexOf
    (therelease.format + ' / ' + therelease.FormatSubtype);
  ReleaseRefreshCoProducerList;
  newaliasflag.Checked := therelease.JointAlias;
  newaliasname.Text := therelease.JointAliasName;
  UpdateReleaseDiscList(therelease);
end;

procedure Refreshtracklist(thedisc: IXMLDiscType);
var
  mediasubind, mediaind, srcindex, t: integer;
  duration: string;
  vinylchar: char;
  orderstr: string;
  feat: string;
  tracknum: integer;
  Count: integer;
  mediatype: IXMLReleaseFormatType;
  basesong: IXMLSongType;
begin
  Form3.tracklist.Clear;
  Form3.tracksrc.Clear;
  vinylchar := 'a';
  Count := 0;
  tracknum := 0;
  for t := 0 to thedisc.Count - 1 do
  begin

    orderstr := format('%0.2d', [t + 1]);
    feat := '';
    if thedisc.Track[t].Featuring <> '' then
      feat := BuildCollaboratorString(thedisc.Track[t].Featuring);
    if therelease.format = 'Vinyl' then
    begin
      orderstr := vinylchar + IntToStr(tracknum + 1);
      mediasubind := GetMediaTypeIndex(therelease.format,
        therelease.FormatSubtype, mediaind);
      mediatype := releasetypes.releaseformat[mediaind];
      Inc(tracknum);
      Inc(Count);
      if (Count = mediatype.Subtypes.Subtype[mediasubind].Maxtracksperdisc div 2)
      then
      begin
        tracknum := 0;
        vinylchar := chr(Ord(vinylchar) + 1);
        Count := 0;
      end;

      if (Count >= mediatype.Subtypes.Subtype[mediasubind]
        .Maxtracksperdisc div 2) then
        orderstr := vinylchar + (IntToStr(tracknum + 1));

    end;

    srcindex := FindTrackByUID(thedisc.Track[t].songuid, predefsongs,
      therelease.SongEndIndex, therelease.SongStartIndex);

    if srcindex = -1 then
    begin
      debug('Warning: Fucking stupid piece of shit can''t find this track: ' +
        thedisc.Track[t].Text + ', UID=' + thedisc.Track[t].songuid);

    end;
    if srcindex <> -1 then
    begin
      basesong := predefsongs.Song[srcindex];
      duration := FormatDuration(basesong.Length);

      if thedisc.Track[t].Durationoverride <> '' then
        duration := FormatDuration(StrToInt(thedisc.Track[t].Durationoverride));
      debug('Track ' + IntToStr(t) + ' = ' + thedisc.Track[t].Text);
    end;

    if thedisc.Track[t].dynamictrack = True then
    begin
      debug('IS DYNAMIC');
      Form3.tracklist.items.add(orderstr + ' - (dynamic - ' + thedisc.Track[t]
        .generate + ')');
    end
    else if duration <> '' then
    begin
      debug('IS NON DYNAMIC');

      Form3.tracklist.items.add(orderstr + ' - ' + thedisc.Track[t].Text + ' ['
        + duration + ']');
    end
    else
    begin
      debug('IS NON EXISTENT');

      Form3.tracklist.items.add(orderstr + ' - ' + thedisc.Track[t].Text);

    end;
    Form3.tracksrc.items.add(IntToStr(t + 1));
  end;

end;

procedure updatetracklistitem(thedisc: IXMLDiscType; Index: integer);
var
  X: integer;
  mediasubind, mediaind, srcindex, t: integer;
  duration: string;
  vinylchar: char;
  orderstr: string;
  tracknum: integer;
  Count: integer;
  mediatype: IXMLReleaseFormatType;
  basesong: IXMLSongType;

begin
  vinylchar := 'a';
  tracknum := 0;
  Count := 0;
  orderstr := format('%0.2d', [index + 1]);

  if therelease.format = 'Vinyl' then
  begin
    orderstr := vinylchar + IntToStr(tracknum + 1);
    mediasubind := GetMediaTypeIndex(therelease.format,
      therelease.FormatSubtype, mediaind);
    mediatype := releasetypes.releaseformat[mediaind];
    tracknum := index;
    for t := 0 to index - 1 do
    begin
      Inc(Count);
      Inc(tracknum);
      if (Count = mediatype.Subtypes.Subtype[mediasubind].Maxtracksperdisc div 2)
      then
      begin
        tracknum := 0;
        vinylchar := chr(Ord(vinylchar) + 1);
        orderstr := vinylchar + (IntToStr(tracknum + 1));
        Count := 0;
      end;

      if (Count >= mediatype.Subtypes.Subtype[mediasubind]
        .Maxtracksperdisc div 2) then
        orderstr := vinylchar + (IntToStr(tracknum + 1));
    end;
    orderstr := vinylchar + (IntToStr(tracknum + 1));
  end;

  if thedisc.Track[index].dynamictrack = True then
    Form3.tracklist.items[index] := orderstr + ' - (dynamic - ' + thedisc.Track
      [index].generate + ')'
  else

    Form3.tracklist.items[index] := orderstr + ' - ' + thedisc.Track
      [index].Text;

end;

procedure TForm3.disclistClick(Sender: TObject);
begin
  if disclist.ItemIndex = -1 then
    exit;
  thedisc := therelease.tracklist.disc[disclist.ItemIndex];

  Refreshtracklist(thedisc);

  UpdateRunningTime;
  updatemaxdisclength;
  discismixed.Checked := thedisc.CDIsMixed;

end;

procedure UpdateRunningTime;
var
  feat: string;
  basesong: IXMLSongType;
var
  srcindex, t, totallength: integer;
begin
  thedisc := therelease.tracklist.disc[Form3.disclist.ItemIndex];
  totallength := 0;
  for t := 0 to thedisc.Count - 1 do
  begin

    srcindex := FindTrackByUID(thedisc.Track[t].songuid, predefsongs,
      therelease.SongEndIndex, therelease.SongStartIndex);

    if srcindex <> -1 then
    begin
      basesong := predefsongs.Song[srcindex];
      if thedisc.Track[t].Durationoverride <> '' then

        Inc(totallength, StrToInt(thedisc.Track[t].Durationoverride))
      else
        Inc(totallength, basesong.Length);
    end
    else
    begin
      debug('Not found track! ' + thedisc.Track[t].Text);
    end;

  end;
  Form3.runtimelab.Caption := '[ ' + FormatDurationHourMinSec
    (totallength) + ' ]';
  currenttotallength := totallength;
end;

procedure TForm3.Button50Click(Sender: TObject);
begin
  form8.Show;
  BuildRelease(therelease, predefartists, predefsongs, predefreleases,
    predefrecordlabels);
  Refreshtracklist(therelease.tracklist.disc[disclist.ItemIndex]);
  if disclist.ItemIndex <> -1 then
    UpdateRunningTime;
  updatepredefsongs;
end;

procedure TForm3.tracklistClick(Sender: TObject);

begin
  if tracklist.ItemIndex = -1 then
    exit;

  thetrack := thedisc.Track[tracklist.ItemIndex];
  tracknamestring.Text := thetrack.Text;
  dynamictrack.Checked := thetrack.dynamictrack;
  trkgenerate.ItemIndex := trkgenerate.items.IndexOf(thetrack.generate);
  featur.Text := thetrack.Featuring;
  rlssonguid.Caption := thetrack.songuid;

  tracksrc.ItemIndex := tracksrc.items.IndexOf(IntToStr(thetrack.Sourcetrack));
  generateparam.Text := thetrack.Param;
end;

procedure TForm3.usesublabelClick(Sender: TObject);
begin
  sublabelsel.Enabled := usesublabel.Checked;
  // therelease.UseSubLabel := usesublabel.Checked;
  UpdateSelectedRelease;
end;

procedure TForm3.trkgenerateClick(Sender: TObject);
begin
  thetrack.generate := trkgenerate.Text;
  updatetracklistitem(thedisc, tracklist.ItemIndex);

end;

procedure TForm3.dynamictrackClick(Sender: TObject);
begin
  thetrack.dynamictrack := dynamictrack.Checked;
  updatetracklistitem(thedisc, tracklist.ItemIndex);
end;

procedure TForm3.tracknamestringKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  thetrack.Text := tracknamestring.Text;
  updatetracklistitem(thedisc, tracklist.ItemIndex);
end;

procedure TForm3.Button48Click(Sender: TObject);
begin
  thetrack := thedisc.add;
  thetrack.Text := '';
  thetrack.Order := thedisc.Count;
  thetrack.dynamictrack := False;
  thetrack.generate := 'nothing';
  thetrack.Sourcetrack := 1;
  thetrack.sourcedisc := 1;
  Refreshtracklist(thedisc);
end;

procedure TForm3.Button49Click(Sender: TObject);
begin
  thedisc.Delete(tracklist.ItemIndex);
  Refreshtracklist(thedisc);
end;

procedure TForm3.Button46Click(Sender: TObject);
begin
  therelease := predefreleases.add;
  therelease.title := '<New release>';
  therelease.Artist := '';
  therelease.ReleaseNumber := 1;
  therelease.RecordLabel := '';
  therelease.usesublabel := False;
  therelease.SongStartIndex := 0;
  therelease.SongEndIndex := predefsongs.Count - 1;

  therelease.VariousArtists := False;
  therelease.sublabelname := '';
  therelease.ReleaseDate := datetostr(now);
  therelease.genre := '';
  therelease.CDrFlag := False;
  therelease.JointAlias := False;
  therelease.useonlyjointalias := False;
  therelease.CoverImageFront := '';
  therelease.CoverImageBack := '';
  therelease.compilationvolume := 0;
  therelease.CompilationSeries := '';
  therelease.labelhypetext := '';
  therelease.format := 'CD';
  therelease.UseAlias := False;
  therelease.releasealias := '';
  therelease.retailprice := 9.95;

  therelease.FormatSubtype := 'Single';
  therelease.tracklist.Clear;
  RefreshReleases;
end;

procedure TForm3.Button47Click(Sender: TObject);
begin
  predefreleases.Delete(releaseslist.ItemIndex);
  UpdateReleaseCache(predefrecordlabels, predefreleases);

  RefreshReleases;
end;

procedure TForm3.relartistlistClick(Sender: TObject);
begin
  therelease.Artist := relartistlist.Text;
  UpdateArtistAliasesEX(GetArtistIndex(therelease.Artist, predefartists),
    rel_aliases);
  if artisthascontract(therelease.Artist, predefrecordlabels) then
  begin
    relrecordlabel.ItemIndex := GetArtistLabelIndex(therelease.Artist,
      predefrecordlabels);
    relrecordlabelClick(nil);
  end;

  UpdateSelectedRelease;
end;

procedure TForm3.reltitleKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  therelease.title := reltitle.Text;
  UpdateSelectedRelease;

end;

procedure determinerelease_id;
var
  labelind: integer;
  thislabel: IXMLRecordLabelType;
begin
  labelind := GetRecordLabelIndex(therelease.RecordLabel);

  thislabel := predefrecordlabels.RecordLabel[labelind];
  if therelease.format = 'CD' then

    therelease.ReleaseNumber := findnextrecordlabeltrackid(thislabel,
      RELEASE_FORMAT_CD, predefreleases)
  else if therelease.format = 'Vinyl' then
    therelease.ReleaseNumber := findnextrecordlabeltrackid(thislabel,
      RELEASE_FORMAT_VINYL, predefreleases)
  else if therelease.format = 'Digital' then
    therelease.ReleaseNumber := findnextrecordlabeltrackid(thislabel,
      RELEASE_FORMAT_MP3, predefreleases);
  Form3.relnum.Text := IntToStr(therelease.ReleaseNumber);
end;

procedure TForm3.relrecordlabelClick(Sender: TObject);
begin
  therelease.RecordLabel := relrecordlabel.Text;
  determinerelease_id;
  updatereleasesublabels(therelease.RecordLabel);
  UpdateSelectedRelease;

end;

procedure TForm3.VAFlagClick(Sender: TObject);
begin
  therelease.VariousArtists := VAFlag.Checked;
  relartistlist.Enabled := (VAFlag.Checked = False);
  if therelease.VariousArtists = True then
    relartistlist.Text := '(Various Artists)';
  UpdateSelectedRelease;
end;

procedure TForm3.relnumKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  if relnum.Text <> '' then
    therelease.ReleaseNumber := StrToInt(relnum.Text);
  UpdateSelectedRelease;
end;

procedure TForm3.relgenreClick(Sender: TObject);
begin
  therelease.genre := relgenre.Text;
end;

procedure TForm3.reldateKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  therelease.ReleaseDate := reldate.Text;

end;

procedure TForm3.Button53Click(Sender: TObject);
begin
  thedisc := therelease.tracklist.add;
  thedisc.CDIsMixed := False;
  thedisc.Clear;
  UpdateReleaseDiscList(therelease);
end;

procedure TForm3.Button54Click(Sender: TObject);
begin
  therelease.tracklist.Delete(disclist.ItemIndex);
  UpdateReleaseDiscList(therelease);
end;

procedure TForm3.tracksrcClick(Sender: TObject);
begin
  thetrack.Sourcetrack := StrToInt(tracksrc.Text);
end;

procedure TForm3.generateparamKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  thetrack.Param := generateparam.Text;

end;

procedure TForm3.Button45Click(Sender: TObject);
begin
  therandomgrp.Clear;
  updateartistnamelist;
end;

procedure TForm3.Button26Click(Sender: TObject);
begin
  themedia := releasetypes.add;
  themedia.InternalType := 'new_type';
  themedia.DisplayName := '<New Media Type>';
  themedia.Subtypes.Clear;
  UpdateRelTypeMasterList;

end;

procedure updatemaxdisclength;
var
  mediaindex, subindex: integer;
  main, searchformat: string;
begin

  searchformat := therelease.format + ' / ' + therelease.FormatSubtype;
  main := copy(searchformat, 1, Pos('/', searchformat) - 2);
  searchformat := copy(searchformat, Pos('/', searchformat) + 2,
    Length(searchformat));
  subindex := GetMediaTypeIndex(main, searchformat, mediaindex);
  Form3.maxlength.Caption := '/ [ ' + FormatDurationHourMinSec
    (releasetypes.releaseformat[mediaindex].Subtypes.Subtype[subindex]
    .Maxdiscdurationsecs) + ' ]';
  if currenttotallength > releasetypes.releaseformat[mediaindex]
    .Subtypes.Subtype[subindex].Maxdiscdurationsecs then
    Form3.runtimelab.Font.Color := clRed
  else
    Form3.runtimelab.Font.Color := clBlack;
end;

procedure TForm3.releaseformatClick(Sender: TObject);
var
  mediaindex, subindex: integer;
  main, searchformat: string;
begin

  searchformat := releaseformat.Text;
  main := copy(searchformat, 1, Pos('/', searchformat) - 2);
  searchformat := copy(searchformat, Pos('/', searchformat) + 2,
    Length(searchformat));
  subindex := GetMediaTypeIndex(main, searchformat, mediaindex);
  therelease.format := main;
  therelease.FormatSubtype := searchformat;
  maxlength.Caption := '/ [ ' + FormatDurationHourMinSec
    (releasetypes.releaseformat[mediaindex].Subtypes.Subtype[subindex]
    .Maxdiscdurationsecs) + ' ]';
  pricepertrack.Enabled := (therelease.format = 'Digital');
  retailsetbutton.Enabled := (therelease.format = 'Digital');

  determinerelease_id;
  UpdateSelectedRelease;

end;

procedure TForm3.Button56Click(Sender: TObject);
var
  t: integer;
begin
  case MessageDlg
    ('This will cause all pre-defined artists to be lost! Are you sure you want to continue?',
    mtWarning, [mbYes, mbNo], 0) of
    mrYes:
      begin

        for t := 0 to Form3.ListBox3.items.Count - 1 do
        begin
          debug('Deleting artist ' + Form3.ListBox3.items[t]);
          predefartists.Delete(GetArtistIndex(Form3.ListBox3.items[t]));
        end;

        UpdatePreDefBands;
        UpdateArtists;
      end;
  end;
end;

procedure TForm3.Button27Click(Sender: TObject);
begin
  releasetypes.Delete(ListBox4.ItemIndex);
  UpdateRelTypeMasterList;
end;

procedure TForm3.Edit3KeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
begin
  thereltype.InternalType := Edit3.Text;

  ListBox4.items[ListBox4.ItemIndex] := thereltype.DisplayName + ' (' +
    thereltype.InternalType + ')';

end;

procedure TForm3.Edit4KeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
begin
  thereltype.DisplayName := Edit4.Text;
  ListBox4.items[ListBox4.ItemIndex] := thereltype.DisplayName + ' (' +
    thereltype.InternalType + ')';

end;

procedure TForm3.Button28Click(Sender: TObject);
begin
  theselectedmediatype := thereltype.Subtypes.add;
  theselectedmediatype.Text := '<New type>';
  theselectedmediatype.Digitalfiles := False;
  theselectedmediatype.Compilation := False;
  theselectedmediatype.Maxdiscdurationsecs := 0;
  theselectedmediatype.Maxtracksperdisc := 0;
  theselectedmediatype.sides := 0;
  theselectedmediatype.Maxdiscs := 0;
  theselectedmediatype.isvinyl := False;
  updateSelectedMedia;
end;

procedure TForm3.Edit5KeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
begin
  theselectedmediatype.Text := Edit5.Text;
  ListBox5.items[ListBox5.ItemIndex] := Edit5.Text;
end;

procedure TForm3.CheckBox4Click(Sender: TObject);
begin
  theselectedmediatype.Compilation := CheckBox4.Checked;
end;

procedure TForm3.Edit6KeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
begin
  if Edit6.Text <> '' then
    theselectedmediatype.Maxtracksperdisc := StrToInt(Edit6.Text);
end;

procedure TForm3.Edit7KeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
begin
  if Edit7.Text <> '' then
    theselectedmediatype.Maxdiscdurationsecs := StrToInt(Edit7.Text);

end;

procedure TForm3.Edit9KeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
begin
  if Edit9.Text <> '' then
    theselectedmediatype.Maxdiscs := StrToInt(Edit9.Text);

end;

procedure TForm3.Edit8KeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
begin
  if Edit8.Text <> '' then
    theselectedmediatype.sides := StrToInt(Edit8.Text);

end;

procedure TForm3.CheckBox5Click(Sender: TObject);
begin
  theselectedmediatype.isvinyl := CheckBox5.Checked;
  maxtracksperside.Caption :=
    IntToStr(theselectedmediatype.Maxtracksperdisc div 2);
end;

procedure TForm3.CheckBox6Click(Sender: TObject);
begin
  theselectedmediatype.Digitalfiles := CheckBox6.Checked;
  if CheckBox6.Checked = True then
  begin
    digitalformatslabel.Show;
    digitalformatlist.Show;
    adddigiform.Show;
    deletedigiform.Show;

  end
  else
  begin
    digitalformatslabel.hide;
    digitalformatlist.hide;
    adddigiform.hide;
    deletedigiform.hide;
  end;

end;

procedure TForm3.adddigiformClick(Sender: TObject);
begin
  currentdigiformat := thereltype.DigitalFormatData.add;
  currentdigiformat.Name := 'xxx';
  currentdigiformat.Formatdesc := '<New file format>';
  currentdigiformat.Clear;
  UpdateDigitalFormatsList;
end;

procedure TForm3.deletedigiformClick(Sender: TObject);
begin
  thereltype.DigitalFormatData.Delete(digitalformatlist.ItemIndex);
  UpdateDigitalFormatsList;
end;

procedure TForm3.Editproperties1Click(Sender: TObject);
begin
  UpdateBitrateList;
  form13.showmodal;
end;

procedure TForm3.digitalformatlistClick(Sender: TObject);
begin
  currentdigiformat := thereltype.DigitalFormatData.Extension
    [digitalformatlist.ItemIndex];
  ext.Text := currentdigiformat.Name;
  thename.Text := currentdigiformat.Formatdesc;
end;

procedure TForm3.releasealiasClick(Sender: TObject);
begin
  therelease.UseAlias := releasealias.Checked;

  rel_aliases.Enabled := releasealias.Checked;
  UpdateSelectedRelease;
end;

procedure TForm3.rel_aliasesClick(Sender: TObject);
begin
  therelease.releasealias := rel_aliases.Text;
  UpdateSelectedRelease;

end;

procedure TForm3.sublabelselClick(Sender: TObject);
begin
  sublabelsel.Text := trim(sublabelsel.Text);
  therelease.RecordLabel := trim(sublabelsel.Text);

  UpdateSelectedRelease;
end;

procedure TForm3.Button59Click(Sender: TObject);
begin
  if therelease.genre <> '' then
  begin
    therelease.title := GenerateTrackNameEX(copy(therelease.genre, 1,
      Pos('/', therelease.genre) - 2));
    reltitle.Text := therelease.title;
    UpdateSelectedRelease;
  end;

end;

procedure TForm3.Button60Click(Sender: TObject);
begin
  thesongnamegrp.Clear;
  updatesongnamelist;
end;

procedure TForm3.Button61Click(Sender: TObject);
var
  t: integer;
  hasrecordcontract: boolean;
  canbesigned: boolean;
  artistsunsigned: TStrings;
  filledlabels, emptylabels: TStrings;
  RecordLabel: IXMLRecordLabelType;
  recordlabelind: integer;
  labelswithoutartists, labelswithartists, peoplealreadysigned, peoplesigned,
    peopleunsigned: integer;
  debuglog: TStrings;
  labelname: string;
begin
  debuglog := TStringList.Create;

  artistsunsigned := TStringList.Create;
  artistsunsigned.Clear;
  emptylabels := TStringList.Create;
  emptylabels.Clear;
  filledlabels := TStringList.Create;
  filledlabels.Clear;
  form11.Show;
  debuglog.add('Starting signing process..');
  peoplesigned := 0;
  peopleunsigned := 0;
  form11.ProgressBar1.max := predefartists.Count;
  for t := 0 to predefartists.Count - 1 do
  begin
    application.ProcessMessages;
    form11.ProgressBar1.position := t;
    form11.descr.Caption := 'Processing artist: ' + predefartists.band[t].Name;
    debuglog.add('----------------------------------------------');
    debuglog.add('Artist: ' + predefartists.band[t].Name);
    debuglog.add('Genre: ' + predefartists.band[t].bandmaingenre);
    if predefartists.band[t].BandFixedSubGenre = True then
      debuglog.add('Subgenre: ' + predefartists.band[t].bandsubgenre);

    debuglog.add('----------------------------------------------');
    hasrecordcontract := artisthascontract(predefartists.band[t].Name,
      predefrecordlabels);
    canbesigned := Suitablerecordlabelexists(predefartists.band[t].Name,
      predefartists.band[t].bandmaingenre,
      predefartists.band[t].BandFixedSubGenre = True,
      predefartists.band[t].bandsubgenre, predefrecordlabels);
    if predefartists.band[t].VocalistOnlyFlag = True then
      canbesigned := False;
    debuglog.add('');
    if (canbesigned = True) and (hasrecordcontract = False) then
    begin
      debuglog.add('Possible labels found: ');
      debuglog.add(GetPossibleLabels(predefartists.band[t].Name,
        predefartists.band[t].bandmaingenre,
        predefartists.band[t].BandFixedSubGenre,
        predefartists.band[t].bandsubgenre, predefrecordlabels));
      labelname := chooselabel(predefartists.band[t].Name,
        predefartists.band[t].bandmaingenre,
        predefartists.band[t].BandFixedSubGenre,
        predefartists.band[t].bandsubgenre, predefrecordlabels);
      recordlabelind := GetRecordLabelIndex(labelname);
      debuglog.add('');
      if recordlabelind <> -1 then
      begin
        RecordLabel := predefrecordlabels.RecordLabel[recordlabelind];
        signartist(predefartists.band[t].Name, RecordLabel, predefartists,
          debuglog);
        debuglog.add('');
        Inc(peoplesigned);
      end
      else
        debuglog.add('ERROR! Record label ' + labelname + ' not found!');

    end
    else if hasrecordcontract = True then
    begin
      debuglog.add('Already has contract(s) with ' +
        GetRecordContracts(predefartists.band[t].Name, predefrecordlabels));
      Inc(peoplealreadysigned);
    end
    else
    begin
      if predefartists.band[t].VocalistOnlyFlag = True then
        debuglog.add
          ('This artist is a vocal performer and will work in collaboration with artists (no signing needed)')
      else
        debuglog.add('No suitable labels present.');
      artistsunsigned.add(predefartists.band[t].Name);
      Inc(peopleunsigned);
    end;
    debuglog.add('');
  end;
  debuglog.add('Final stats');
  debuglog.add('------------------');
  debuglog.add(IntToStr(peoplesigned) + ' artist(s) were signed.');
  debuglog.add(IntToStr(peopleunsigned) + ' artist(s) still left unsigned.');
  debuglog.add(IntToStr(peoplealreadysigned) +
    ' artist(s) already previously signed.');
  debuglog.add('');
  debuglog.add('The following artists are still without contracts:');
  debuglog.add('');
  debuglog.add(artistsunsigned.Text);
  debuglog.add('Label standings:');
  debuglog.add('------------------');
  debuglog.add('');
  for t := 0 to predefrecordlabels.Count - 1 do
    if predefrecordlabels.RecordLabel[t].signedartists.Count = 0 then
    begin
      // debuglog.add(predefrecordlabels.RecordLabel[t].Name);
      emptylabels.add(predefrecordlabels.RecordLabel[t].Name);
      Inc(labelswithoutartists);
    end;
  for t := 0 to predefrecordlabels.Count - 1 do
    if predefrecordlabels.RecordLabel[t].signedartists.Count > 0 then
    begin
      // debuglog.add(predefrecordlabels.RecordLabel[t].Name);
      filledlabels.add(predefrecordlabels.RecordLabel[t].Name + ' - ' +
        IntToStr(predefrecordlabels.RecordLabel[t].signedartists.Count) +
        ' artist(s)');
      Inc(labelswithartists);
    end;
  debuglog.add('Labels without artists: ' + IntToStr(labelswithoutartists) +
    ' / ' + IntToStr(predefrecordlabels.Count));
  debuglog.add('');
  debuglog.add(emptylabels.Text);
  debuglog.add('');
  debuglog.add('Labels with artists:    ' + IntToStr(labelswithartists) + ' / '
    + IntToStr(predefrecordlabels.Count));
  debuglog.add('');
  debuglog.add(filledlabels.Text);
  debuglog.add('');
  debuglog.SaveToFile(gamepath + '\data\mods\' + modpath +
    '\XML\ContractsSigning.log');
  UpdateArtists;
  form11.hide;

end;

procedure TForm3.Button62Click(Sender: TObject);
begin
  SaveEditorData;

end;

function GenerateAcronym(srcstring: string): string;
var
  s: TStrings;
var
  d: integer;
begin
  s := TStringList.Create;
  s.Delimiter := ' ';
  s.CommaText := srcstring;
  Result := '';
  for d := 0 to s.Count - 1 do
    Result := Result + s[d][1];

end;

procedure TForm3.Button63Click(Sender: TObject);
begin
  therecordlabel.Releasecodes.Vinyl := GenerateAcronym(therecordlabel.Name) +
    ' %0.3d-LP';
  therecordlabel.Releasecodes.Cd := GenerateAcronym(therecordlabel.Name) +
    ' %0.3d-CD';
  therecordlabel.Releasecodes.Digital := GenerateAcronym(therecordlabel.Name) +
    ' %0.3d-DIGI';
  cdrelcode.Text := therecordlabel.Releasecodes.Cd;
  vinylrelcode.Text := therecordlabel.Releasecodes.Vinyl;
  digitalrelcode.Text := therecordlabel.Releasecodes.Digital;
  cdrelcodeprev.Caption := format(therecordlabel.Releasecodes.Cd, [1]);
  vinylrelcodeprev.Caption := format(therecordlabel.Releasecodes.Vinyl, [1]);
  digitalrelcodeprev.Caption :=
    format(therecordlabel.Releasecodes.Digital, [1]);

end;

procedure TForm3.Button64Click(Sender: TObject);
var
  s: integer;
begin
  form8.Memo1.Lines.Clear;
  form8.Show;
  form8.Memo1.Lines.add('Performing artist cleanup...');
  for s := 0 to predefrecordlabels.Count - 1 do
    if predefrecordlabels.RecordLabel[s].signedartists.Count > 0 then
    begin
      form8.Memo1.Lines.add('Clearing ' +
        IntToStr(predefrecordlabels.RecordLabel[s].signedartists.Count) +
        ' contracts from ' + predefrecordlabels.RecordLabel[s].Name);
      predefrecordlabels.RecordLabel[s].signedartists.Clear;
    end;
  form8.Memo1.Lines.add
    ('All done. You can now re-run the artist signing process to re-locate artists.');

end;

procedure TForm3.Button14Click(Sender: TObject);
begin
  thecountry.Delete(citylist.ItemIndex);
  updatecities;
end;

procedure TForm3.Button65Click(Sender: TObject);
begin
  form14.JvWizard1.ActivePageIndex := 0;
  form14.showmodal;
  if form14.ModalResult = mrOk then
  begin
    RefreshReleases;
    updatepredefsongs;
  end;

end;

procedure TForm3.Button66Click(Sender: TObject);
begin
  thesongnamegrp.Delete(songnameslist.ItemIndex);
  thesongnamegrp.Insert(songnameslist.ItemIndex, Edit2.Text);
  songnameslist.items[songnameslist.ItemIndex] := Edit2.Text;
end;

procedure TForm3.altaliasesClick(Sender: TObject);

begin
  thisalias := theband.alt_aliases.Alias[altaliases.ItemIndex];
  TheAliasname.Text := thisalias.Text;
  AliasIsGroup.Checked := thisalias.AliasIsGroup;
  grpmembersdisplay.Text := thisalias.GroupMembers;
  aliasdifgenre.Checked := thisalias.Diff_genre;
  if thisalias.Diff_genre = True then
    ovrgenre.ItemIndex := ovrgenre.items.IndexOf(thisalias.GenreOverride)
  else
    ovrgenre.ItemIndex := -1;
  hidegrpmembers.Checked := thisalias.HideMembersInTitle;

end;

procedure TForm3.ovrgenreClick(Sender: TObject);
begin
  thisalias.GenreOverride := ovrgenre.Text;
end;

procedure TForm3.aliasdifgenreClick(Sender: TObject);
begin
  thisalias.Diff_genre := aliasdifgenre.Checked;
  ovrgenre.Enabled := thisalias.Diff_genre;

end;

// Biography HTML generation routine
// This is a big one - it generates pretty much everything one needs to know
// about a band!

// Future updates to this code will include:

// -Live performance / DJ Set information

// This code should be moved from the button code to a completely separate function and split to pieces
// for reusing in other parts of the game
{ DONE: Move Biography generator code elsewhere }

procedure TForm3.GenerateSongsforthisartist1Click(Sender: TObject);
var
  newsong: IXMLSongType;
  i, num: integer;
begin
  form11.Show;
  form11.descr.Caption := 'Generating songs';
  form11.ProgressBar1.max := num;

  num := StrToInt(Inputbox('num of songs', 'number of songs to generate', '1'));
  for i := 0 to num - 1 do
  begin
    form11.ProgressBar1.position := i;
    application.ProcessMessages;
    newsong := predefsongs.add;
    newsong := XMLGenerateNewTrack(predefartists, False, '', theband.Name, '',
      '', '', '', '', predefsongs);

  end;
  form11.hide;
  updatepredefsongs;

end;

procedure TForm3.Button79Click(Sender: TObject);
begin
  form16.Memo1.Text := theband.BandBiographyText;
  form16.Memo1.Text := stringreplace(form16.Memo1.Text, #10, '\n',
    [rfReplaceAll]);
  form16.Memo1.Text := stringreplace(form16.Memo1.Text, '\n', #13#10,
    [rfReplaceAll]);
  refreshBandData;
  UpdateAliasList;

  form16.showmodal;
end;

procedure TForm3.Button85Click(Sender: TObject);
var
  thebandind: integer;
  thisband: IXMLBandType;
  t: integer;
begin
  form18.ListBox1.Clear;
  thebandind := GetArtistIndex(thesong.Artist);
  if thebandind <> -1 then
  begin
    refreshcommentlist;
    form18.showmodal;
  end
  else
    MessageDlg('Can''t edit comments!' + #13 + #10 + '' + #13 + #10 + 'Artist '
      + thesong.Artist + ' was not found!', mtError, [mbOK], 0);

end;

procedure TForm3.labelhypetextKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  therelease.labelhypetext := labelhypetext.Text;

end;

procedure TForm3.Button87Click(Sender: TObject);
begin
  Image1.picture.Assign(nil);
  therelease.CoverImageFront := '';
end;

procedure TForm3.Button89Click(Sender: TObject);
begin
  therelease.CoverImageBack := '';
  Image2.picture.Assign(nil);
end;

procedure TForm3.Button86Click(Sender: TObject);
begin
  GFXLoader_ToggleCharacterCheck(False);
  GFXLoader_RestrictFolder('GFX\CoverImages\');
  GFXLoader_RefreshVFSFolderList;
  if therelease.CoverImageFront <> '' then
    GFXLoader_SetCurrentSelection(therelease.CoverImageFront);
  form4.showmodal;
  if form4.ModalResult = mrOk then
  begin
    LoadImageFromVFS(selectedfullname, Image1.picture);
    therelease.CoverImageFront := selectedfilename;
  end;

end;

procedure TForm3.Button88Click(Sender: TObject);
begin
  GFXLoader_ToggleCharacterCheck(False);
  GFXLoader_RestrictFolder('GFX\CoverImages\');
  GFXLoader_RefreshVFSFolderList;
  if therelease.CoverImageFront <> '' then
    GFXLoader_SetCurrentSelection(therelease.CoverImageFront);
  form4.showmodal;
  if form4.ModalResult = mrOk then
  begin
    LoadImageFromVFS(selectedfullname, Image1.picture);
    therelease.CoverImageFront := selectedfilename;
  end;
end;

procedure TForm3.releaseisCDRClick(Sender: TObject);
begin
  therelease.CDrFlag := releaseisCDR.Checked;
  relrecordlabel.Enabled := (therelease.CDrFlag = False);
  UpdateSelectedRelease;
end;

procedure TForm3.Button93Click(Sender: TObject);
var
  thisdisc: IXMLDiscType;
  trak: IXMLTracktype;

  s, f: integer;
  newrelease: predefinedreleases.IXMLReleaseType;
  cur: predefinedreleases.IXMLReleaseType;
begin

  cur := predefreleases.Release[releaseslist.ItemIndex];
  newrelease := predefreleases.Insert(0);

  newrelease.title := cur.title;
  newrelease.Artist := cur.Artist;
  newrelease.ReleaseNumber := cur.ReleaseNumber;
  newrelease.RecordLabel := cur.RecordLabel;
  newrelease.usesublabel := cur.usesublabel;
  newrelease.VariousArtists := cur.VariousArtists;
  newrelease.sublabelname := cur.sublabelname;
  newrelease.ReleaseDate := cur.ReleaseDate;
  newrelease.genre := cur.genre;
  newrelease.labelhypetext := cur.labelhypetext;
  newrelease.format := cur.format;
  newrelease.retailprice := cur.retailprice;
  newrelease.UseAlias := cur.UseAlias;
  newrelease.releasealias := cur.releasealias;
  newrelease.CDrFlag := cur.CDrFlag;
  newrelease.CoverImageFront := cur.CoverImageFront;
  newrelease.CoverImageBack := cur.CoverImageBack;
  newrelease.format := cur.format;
  newrelease.FormatSubtype := cur.FormatSubtype;
  for f := 0 to cur.tracklist.Count - 1 do
  begin

    thisdisc := newrelease.tracklist.add;
    for s := 0 to cur.tracklist.disc[f].Count - 1 do
    begin
      trak := thisdisc.add;
      trak.Order := cur.tracklist.disc[f].Track[s].Order;
      trak.dynamictrack := cur.tracklist.disc[f].Track[s].dynamictrack;
      trak.generate := cur.tracklist.disc[f].Track[s].generate;
      trak.Sourcetrack := cur.tracklist.disc[f].Track[s].Sourcetrack;
      trak.Text := cur.tracklist.disc[f].Track[s].Text;

    end;

  end;

  // MessageDlg('content ' + newrelease.xml+ ' current: '+cur.xml, mtWarning, [mbOK], 0);
  predefreleases.Delete(releaseslist.ItemIndex + 1);
  // MessageDlg('release xml :' + predefreleases.xml, mtWarning, [mbOK], 0);
  RefreshReleases;

end;

procedure TForm3.Button31KeyDown(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  if Key = VK_DELETE then
    Button31Click(nil);

end;

procedure TForm3.Button58Click(Sender: TObject);
var
  t: integer;

  thisrelease: predefinedreleases.IXMLReleaseType;
begin
  form11.Show;

  form11.ProgressBar1.max := predefreleases.Count;
  for t := 0 to predefreleases.Count - 1 do
  begin
    thisrelease := predefreleases.Release[t];
    form11.ProgressBar1.position := t;
    form11.descr.Caption := 'Rebuilding: ' + GetReleaseTitle(thisrelease,
      predefrecordlabels);
    application.ProcessMessages;
    BuildRelease(thisrelease, predefartists, predefsongs, predefreleases,
      predefrecordlabels);
  end;
  form11.hide;

end;

procedure TForm3.Button90Click(Sender: TObject);
begin
  GFXLoader_ToggleCharacterCheck(False);
  GFXLoader_RestrictFolder('GFX\RecordLabelLogos\');
  GFXLoader_RefreshVFSFolderList;
  if therecordlabel.LogoImage <> '' then
    GFXLoader_SetCurrentSelection(therecordlabel.LogoImage);

  form4.showmodal;
  if form4.ModalResult = mrOk then
  begin
    therecordlabel.LogoImage := selectedfilename;
    LoadImageFromVFS(selectedfullname, Image3.picture);
    // image3.picture.loadfromfile(openpicturedialog1.filename);

  end;

  (* openpicturedialog1.InitialDir := '.\data\GFX\RecordLabelLogos';
    if OpenPictureDialog1.Execute then
    begin
    image3.picture.loadfromfile(openpicturedialog1.filename);
    therecordlabel.LogoImage := ExtractFileName(openpicturedialog1.filename);
    end; *)

end;

procedure TForm3.Button91Click(Sender: TObject);
begin
  Image3.picture.Assign(nil);
  therecordlabel.LogoImage := '';
end;

procedure TForm3.featurKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  thetrack.Featuring := featur.Text;
end;

procedure TForm3.picktrackClick(Sender: TObject);
var
  t: integer;
  newtrak: IXMLTracktype;
begin
  UpdateArtistList;
  if therelease.VariousArtists = False then
    form19.artistselector.ItemIndex := form19.artistselector.items.IndexOf
      (therelease.Artist);
  form19.artistselectorClick(nil);
  form19.showmodal;
  if form19.ModalResult = mrOk then
  begin
    thedisc.Clear;

    for t := 0 to form19.selectedtracks.Count - 1 do
    begin
      newtrak := thedisc.add;
      if therelease.VariousArtists = False then
        newtrak.Text := songextracttitle(form19.selectedtracks.items[t])
      else
        newtrak.Text := form19.selectedtracks.items[t];
      newtrak.Order := t + 1;
      newtrak.dynamictrack := False;
      newtrak.Sourcetrack := 1;
    end;
    Refreshtracklist(thedisc);
  end;

end;

procedure TForm3.Button77Click(Sender: TObject);
begin
  createbiography(theband, predefsongs, predefreleases, predefrecordlabels,
    predefartists);

end;

procedure TForm3.Button98Click(Sender: TObject);
begin
  case MessageDlg('Do you really wish to erase this disc?', mtConfirmation,
    [mbYes, mbNo], 0) of
    mrYes:
      begin
        thedisc.Clear;
        Refreshtracklist(thedisc);
      end;

  end;
end;

procedure TForm3.Button99Click(Sender: TObject);
var
  nutrack: IXMLTracktype;
  t: integer;
begin
  form17.Memo1.Clear;
  for t := 0 to thedisc.Count - 1 do
    form17.Memo1.Lines.add(thedisc.Track[t].Text);

  form17.showmodal;
  if form17.ModalResult = mrOk then
  begin
    case MessageDlg('Clear existing tracklist?', mtConfirmation,
      [mbYes, mbNo], 0) of
      mrYes:
        thedisc.Clear;
    end;
    for t := 0 to form17.Memo1.Lines.Count - 1 do
    begin
      nutrack := thedisc.add;
      nutrack.Text := form17.Memo1.Lines[t];
      nutrack.dynamictrack := False;
      nutrack.Order := t + 1;
      nutrack.Featuring := '';
      nutrack.Sourcetrack := 1;
      nutrack.sourcedisc := 1;
      nutrack.ExternalRemixSrcFlag := False;
      nutrack.ExternalRemixSrcTrack := 1;

      nutrack.generate := 'nothing';
      nutrack.Param := '';
    end;

  end;
  Refreshtracklist(thedisc);

end;

procedure TForm3.Button100Click(Sender: TObject);
var
  t: integer;
begin
  for t := 0 to thedisc.Count - 1 do
  begin
    thedisc.Track[t].dynamictrack := True;
    thedisc.Track[t].generate := 'randomtrack';
  end;
  Refreshtracklist(thedisc);
end;

procedure RefreshRelGenTemplatesSub(selected: integer);
var
  t: integer;
begin
  thergmainsect := releasetemplates.MainGenreSection[selected];
  Form3.tplsubgenrelist.Clear;
  for t := 0 to releasetemplates.MainGenreSection[selected].Count - 1 do
    Form3.tplsubgenrelist.items.add(releasetemplates.MainGenreSection[selected]
      .SubGenreSection[t].Name);

end;

procedure RefreshRelGenTemplatesMain;
var
  t: integer;
begin
  Form3.tplmaingenre.Clear;
  for t := 0 to releasetemplates.Count - 1 do
    Form3.tplmaingenre.items.add(releasetemplates.MainGenreSection[t].Name);

end;

procedure TForm3.Button51Click(Sender: TObject);
begin
  MessageDlg('not implemented yet!', mtInformation, [mbOK], 0);
end;

procedure TForm3.tplmaingenreClick(Sender: TObject);
begin
  RefreshRelGenTemplatesSub(tplmaingenre.ItemIndex);
end;

procedure TForm3.Button101Click(Sender: TObject);
var
  daily, monthly, weekly: single;
var
  t: integer;
var
  cdalbumprice, cdsingleprice: single;
  monthlyworldtotal, weeklyworldtotal, dailyworldtotal: integer;
  monthlyalbumsales, monthlysinglesales: single;
  f, d, artistind: integer;
  rating_overall, rating_songquality, rating_melody, rating_variation,
    rating_originality, rating_recordquality: integer;
  relartist: IXMLBandType;
  totalsales: integer;
  daytotal: integer;
  reldate: TDateTime;
  daystocalc: integer;
  newsalestype: IXMLSalesType;
  newdatatype: IXMLCountryDataType;
  dailyalbumsales, dailysinglesales: single;
  twoweeksales, bandmembercut, artistcut, labelcut: single;
  weeklyalbumsales, weeklysinglesales: single;
begin
  form8.Show;

  form8.Memo1.Lines.add('analyzing: ' + GetReleaseTitle(therelease,
    predefrecordlabels));
  form8.Memo1.Lines.add('Calculating release quality...');
  rating_songquality := CalculateReleaseRating_SongQuality(therelease,
    predefsongs);
  form8.Memo1.Lines.add('Song quality: ' + IntToStr(rating_songquality));
  rating_originality := CalculateReleaseRating_Originality(therelease,
    predefsongs);
  form8.Memo1.Lines.add('Originality: ' + IntToStr(rating_originality));
  rating_melody := CalculateReleaseRating_melodyquality(therelease,
    predefsongs);
  form8.Memo1.Lines.add('Melody: ' + IntToStr(rating_melody));
  rating_recordquality := CalculateReleaseRating_RecordQuality(therelease,
    predefsongs);
  form8.Memo1.Lines.add('Record Quality: ' + IntToStr(rating_recordquality));
  rating_variation := CalculateReleaseRating_Variation(therelease, predefsongs);
  form8.Memo1.Lines.add('Variation: ' + IntToStr(rating_recordquality));

  CalculateReleaseSalesPotential(predefartists, therelease, daily, weekly,
    monthly, rating_songquality, rating_melody, rating_variation,
    rating_originality, rating_recordquality);

  cdalbumprice := 19.95;
  cdsingleprice := 4.75;
  dailyalbumsales := dailyworldtotal * cdalbumprice;
  weeklyalbumsales := weeklyworldtotal * cdalbumprice;
  monthlyalbumsales := monthlyworldtotal * cdalbumprice;
  reldate := strtodate(therelease.ReleaseDate);
  daystocalc := DaysBetween(now, reldate);

  form8.Memo1.Lines.add
    ('Now let''s perform a completely hypothetical release sales calculation...');
  form8.Memo1.Lines.add('Calculated time between now and ' +
    datetimetostr(reldate) + ': ' + IntToStr(daystocalc));
  form8.Memo1.Lines.add('Release type is: ' + therelease.format + ' / ' +
    therelease.FormatSubtype);
  twoweeksales := (daystocalc * dailyworldtotal) * therelease.retailprice;
  dailyworldtotal := 0;
  monthlyworldtotal := 0;
  weeklyworldtotal := 0;
  form11.Show;
  form11.ProgressBar1.max := daystocalc;
  form11.progressbar2.max := Country.Count;
  form11.descr.Caption := 'Calculating sales...';
  totalsales := 0;
  while f < daystocalc - 1 do
  begin
    form11.ProgressBar1.position := f;
    form11.descr.Caption := 'Calculating sales... Day ' + IntToStr(f);
    daytotal := 0;
    newsalestype := therelease.FinanceData.add;
    for t := 0 to Country.Count - 1 do

    begin
      // form11.progressbar2.position := t;
      calculatereleasesalespotentialbycountry(predefartists, therelease,
        Country.Country[t], daily, weekly, monthly, rating_songquality,
        rating_melody, rating_variation, rating_originality,
        rating_recordquality, f);
      Inc(totalsales, round(monthly));
      form11.subdescr.Caption := 'Total sales so far: ' + IntToStr(totalsales) +
        ' units - ' + format('%0.2m', [totalsales * therelease.retailprice]);

      Inc(daytotal, round(monthly));
      // application.ProcessMessages;
    end;
    application.ProcessMessages;

    // form8.Memo1.Lines.Add('Units sold on day ' + IntToStr(f) +
    // ': ' + IntToStr(round(daytotal)) + format('>> +%0.2m',
    // [daytotal * therelease.retailprice]));
    Inc(f, 28);
  end;
  form11.hide;
  form8.Memo1.Lines.add('Total sales from ' + IntToStr(daystocalc) + ': ' +
    IntToStr(totalsales));

  twoweeksales := totalsales * therelease.retailprice;
  form8.Memo1.Lines.add(format('%d * %d * %0.2f = %0.2m',
    [daystocalc, totalsales, therelease.retailprice, twoweeksales]));
  form8.Memo1.Lines.add(format('Money made from sales: %0.2m', [twoweeksales]));
  if therelease.CDrFlag = False then
  begin
    form8.Memo1.Lines.add
      ('Assuming that the recording contract royalty rate is 40% for the artist...');

    dividesales(0.075, 1.0 - 0.075, labelcut, artistcut, twoweeksales);
    form8.Memo1.Lines.add
      (format('Artist gets %0.2m (%0.3f%%) and %s gets %0.2m (%0.3f%%)',
      [artistcut, 0.075 * 100, therelease.RecordLabel, labelcut,
      (1.0 - 0.075) * 100]));
    artistind := GetArtistIndex(therelease.Artist);
    if therelease.VariousArtists = True then
      form8.Memo1.Lines.add
        ('Well this is a compilation, where do we stick all this fukin money?')
    else
    begin
      relartist := predefartists.band[artistind];
      bandmembercut := artistcut / relartist.Members.Count;
      form8.Memo1.Lines.add
        (format('Each band member (%d) will get %0.2m of teh loot',
        [relartist.Members.Count, bandmembercut]));
    end;

  end;

end;

procedure TForm3.Button102Click(Sender: TObject);
var
  i: integer;
begin
  for i := 0 to predefreleases.Count - 1 do
    if (predefreleases.Release[i].FormatSubtype = 'Single') or
      (predefreleases.Release[i].FormatSubtype = 'Maxi') then
      predefreleases.Release[i].retailprice := 9.95
    else

      predefreleases.Release[i].retailprice := 19.95;

end;

procedure TForm3.retailpriceKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  if retailprice.Text <> '' then
    therelease.retailprice := strtofloat(retailprice.Text);

end;

procedure TForm3.retailsetbuttonClick(Sender: TObject);
var
  g, t: integer;
var
  trackcnt: integer;
  wholeprice: extended;
begin
  wholeprice := 0;
  trackcnt := 0;
  for t := 0 to therelease.tracklist.Count - 1 do
    for g := 0 to therelease.tracklist.disc[t].Count - 1 do
      Inc(trackcnt);
  wholeprice := trackcnt * strtofloat(pricepertrack.Text);
  retailprice.Text := floattostr(wholeprice);
  therelease.retailprice := wholeprice;
end;

procedure TForm3.Button104Click(Sender: TObject);
begin
  gearlist := theband.gearlist;
  UpdateSampleLibs;
  UpdateHWList;
  UpdateOwnedHWList;
  UpdateSampleLibList;
  form30.showmodal;

end;

procedure TForm3.Button105Click(Sender: TObject);
begin
  case MessageDlg('Are you sure you want to flush the release pool?',
    mtConfirmation, [mbYes, mbNo], 0) of
    mrYes:
      begin
        predefreleases.Clear;
        RefreshReleases;
        UpdateReleaseCache(predefrecordlabels, predefreleases);
      end;
  end;
end;

procedure TForm3.Button106Click(Sender: TObject);
begin
  if therecordlabel.LogoImage <> '' then
  begin
    LoadImageFromVFS('GFX\RecordLabelLogos\' + therecordlabel.LogoImage,
      form20.Image1.picture);
    /// form20.Image1.Picture.LoadFromFile('.\data\GFX\RecordLabelLogos\' +
    // therecordlabel.logoimage)
  end
  else
    form20.Image1.picture.Assign(nil);
  form20.contractstart.Text := thecontract.Signed_since;
  form20.contractend.Text := thecontract.Contract_expire;
  form20.artistpercentage.Text :=
    floattostr(thecontract.Releaseroyalty_artist * 100);
  form20.labelpercentage.Text :=
    floattostr(thecontract.Releaseroyalty_label * 100);
  form20.artistperclive.Text := floattostr(thecontract.Livecut_artist * 100);
  form20.labelperclive.Text := floattostr(thecontract.Livecut_label * 100);
  form20.minassistance.Text := IntToStr(thecontract.Advanceminimum);
  form20.maxassistance.Text := IntToStr(thecontract.Advancemaximum);
  form20.singlereq.Text := IntToStr(thecontract.Release_singles);
  form20.albumreq.Text := IntToStr(thecontract.Release_albums);
  form20.showmodal;
  if form20.ModalResult = mrOk then
  begin
    thecontract.Signed_since := form20.contractstart.Text;
    thecontract.Contract_expire := form20.contractend.Text;
    thecontract.Releaseroyalty_artist :=
      strtofloat(form20.artistpercentage.Text) / 100;
    thecontract.Releaseroyalty_label :=
      strtofloat(form20.labelpercentage.Text) / 100;
    thecontract.Livecut_artist := strtofloat(form20.artistperclive.Text) / 100;
    thecontract.Livecut_label := strtofloat(form20.labelperclive.Text) / 100;
    thecontract.Advanceminimum := StrToInt(form20.minassistance.Text);
    thecontract.Advancemaximum := StrToInt(form20.maxassistance.Text);
    thecontract.Release_singles := StrToInt(form20.singlereq.Text);
    thecontract.Release_albums := StrToInt(form20.albumreq.Text);
    signedsince.Text := thecontract.Signed_since;
    contractexpires.Text := thecontract.Contract_expire;
  end;

end;

procedure UpdateRGSubGenreContents;
var
  t: integer;
begin
  Form3.tpllist.Clear;
  for t := 0 to theselectedRGsub.Count - 1 do
    Form3.tpllist.items.add(theselectedRGsub.ReleaseTemplate[t].Description);

end;

procedure TForm3.tplsubgenrelistClick(Sender: TObject);
begin
  theselectedRGsub := releasetemplates.MainGenreSection
    [Form3.tplmaingenre.ItemIndex].SubGenreSection[tplsubgenrelist.ItemIndex];
  tpldisclist.Clear;
  tpltracklist.Clear;
  UpdateRGSubGenreContents;
end;

function RNDSongNameExists(Name: string; refind: integer;
  var existind: integer): boolean;
var
  t: integer;
begin
  for t := 0 to thesongnamegrp.Count - 1 do
    if (Name = thesongnamegrp.Name[t]) and (refind <> t) then
    begin
      form8.Memo1.Lines.add('Song name ' + Name + ' existed at index: ' +
        IntToStr(t));
      existind := t;
      Result := True;
      exit;
    end;

end;

procedure TForm3.Button103Click(Sender: TObject);
var
  existind, t: integer;
begin
  form8.Show;

  form8.Memo1.Lines.Clear;
  form11.Show;
  form11.ProgressBar1.max := thesongnamegrp.Count;
  t := 0;
  while t < thesongnamegrp.Count - 1 do
  begin
    form11.ProgressBar1.position := t;
    form11.descr.Caption := format('Checking %d: %s',
      [t, thesongnamegrp.Name[t]]);
    form11.subdescr.Caption := 'Song name count: ' +
      IntToStr(thesongnamegrp.Count);
    application.ProcessMessages;
    if (RNDSongNameExists(trim(thesongnamegrp.Name[t]), t, existind)) then
    begin
      form8.Memo1.Lines.add(format('Duplicate: %d vs %d!', [t, existind]));
      thesongnamegrp.Delete(t);
      form11.ProgressBar1.max := thesongnamegrp.Count;
    end;
    Inc(t);
  end;
  updatesongnamelist;
end;

procedure TForm3.extKeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
begin
  currentdigiformat.Name := ext.Text;
  digitalformatlist.items[digitalformatlist.ItemIndex] :=
    currentdigiformat.Formatdesc + ' (' + currentdigiformat.Name + ')';
end;

procedure TForm3.thenameKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  currentdigiformat.Formatdesc := thename.Text;
  digitalformatlist.items[digitalformatlist.ItemIndex] :=
    currentdigiformat.Formatdesc + ' (' + currentdigiformat.Name + ')';

end;

procedure ListCurrentTextDBStrings;
var
  t: integer;
begin
  Form3.staticstringlist.Clear;
  for t := 0 to currentTextDB.StaticTextDB.Count - 1 do
    Form3.staticstringlist.items.add
      (currentTextDB.StaticTextDB.StaticText[t].id);
  Form3.rndstringslist.Clear;
  for t := 0 to currentTextDB.randomtextdb.Count - 1 do
    Form3.rndstringslist.items.add(currentTextDB.randomtextdb.RandomText[t].id);

end;

procedure TForm3.textdblistClick(Sender: TObject);
begin

  TextDBXML.filename := gamepath + '\data\mods\' + modpath + '\TextDB\' +
    TextDBStringToFileName(textdblist.items[textdblist.ItemIndex]);
  currentTextDB := GetTextDB(TextDBXML);
  ListCurrentTextDBStrings;

end;

procedure TForm3.textgenAIClick(Sender: TObject);
begin
  GenericGPTApiDialog.showmodal;
  if GenericGPTApiDialog.ModalResult = mrOk then
  begin
    thisstatictext.Text := GenericGPTApiDialog.ollamaResult.Text;
    sstrtext.Text := thisstatictext.Text;
  end;
end;

procedure TForm3.staticstringlistClick(Sender: TObject);
begin
  thisstatictext := currentTextDB.StaticTextDB.StaticText
    [staticstringlist.ItemIndex];
  sstridname.Text := thisstatictext.id;
  sstrtext.Text := thisstatictext.Text;
  sstrtext.Text := stringreplace(sstrtext.Text, #10, #13#10, [rfReplaceAll]);
end;

procedure TForm3.sstridnameKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  thisstatictext.id := sstridname.Text;
  staticstringlist.items[staticstringlist.ItemIndex] := thisstatictext.id;
end;

procedure TForm3.sstrtextKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  thisstatictext.Text := sstrtext.Text;
end;

procedure TForm3.Button115Click(Sender: TObject);
var
  rndamount, diaryrndold, diaryrndnew: integer;
  amount, diaryold, diarynew: integer;
begin
  diaryold := gamediaryentries.StaticTextDB.Count;
  diaryrndold := gamediaryentries.randomtextdb.Count;

  TextDBXML.SaveToFile;
  songnamegenerators := LoadTextDB(gamepath + '\Data\Mods\' + modpath +
    '\TextDB\SongNameGenerators.xml');
  remixtitles := LoadTextDB(gamepath + '\Data\Mods\' + modpath +
    '\TextDB\RemixTitles.xml');
  gamediaryentries := LoadTextDB(gamepath + '\Data\Mods\' + modpath +
    '\TextDB\PlayerActionDiaryEntries.xml');
  gamehelptext := LoadTextDB(gamepath + '\Data\Mods\' + modpath +
    '\TextDB\HelpText.xml');
  gameworldevents := LoadTextDB(gamepath + '\Data\Mods\' + modpath +
    '\TextDB\WorldEventText.xml');
  gamereleaseflavourtext := LoadTextDB(gamepath + '\Data\Mods\' + modpath +
    '\TextDB\ReleaseFlavourText.xml');
  gametext := LoadTextDB(gamepath + '\Data\Mods\' + modpath +
    '\TextDB\MasterGameText.xml');
  gamemailtext := LoadTextDB(gamepath + '\Data\Mods\' + modpath +
    '\TextDB\EmailText.xml');
  collab_aliases := LoadTextDB(gamepath + '\Data\Mods\' + modpath +
    '\TextDB\JointAliases.xml');
  yeardescriptions := LoadTextDB(gamepath + '\Data\Mods\' + modpath +
    '\TextDB\YearDescriptions.xml');
  gamemixnames := LoadTextDB(gamepath + '\Data\Mods\' + modpath +
    '\TextDB\MixTitles.xml');

  diarynew := gamediaryentries.StaticTextDB.Count;
  diaryrndnew := gamediaryentries.randomtextdb.Count;
  rndamount := diaryrndnew - diaryrndold;
  amount := diarynew - diaryold;

  EQDB_UpdateDiaryActionEntries;
  UpdateSongNameGenerators;

  MessageDlg(TextDBXML.filename + ' saved! Game Diary entries added: static=' +
    IntToStr(amount) + ', random=' + IntToStr(rndamount), mtInformation,
    [mbOK], 0);

end;

procedure TForm3.Button107Click(Sender: TObject);
begin
  thisstatictext := currentTextDB.StaticTextDB.add;
  thisstatictext.id := 'NEW_STRING_ID';
  ListCurrentTextDBStrings;
end;

procedure TForm3.Button108Click(Sender: TObject);
begin
  currentTextDB.StaticTextDB.Delete(staticstringlist.ItemIndex);
  ListCurrentTextDBStrings;

end;

procedure TForm3.Button111Click(Sender: TObject);
begin
  thisrandomtext := currentTextDB.randomtextdb.add;
  thisrandomtext.id := 'NEW_RANDOM_ID';
  ListCurrentTextDBStrings;

end;

procedure UpdateSelectedRandomIDStrings;
var
  t: integer;
begin
  Form3.grpstringslist.items.Clear;
  for t := 0 to thisrandomtext.Count - 1 do
    Form3.grpstringslist.items.add(thisrandomtext.RandomString[t]);
  Form3.numstrings.Caption := IntToStr(thisrandomtext.Count);
end;

procedure TForm3.rndstringslistClick(Sender: TObject);
begin
  thisrandomtext := currentTextDB.randomtextdb.RandomText
    [rndstringslist.ItemIndex];
  rndID.Text := thisrandomtext.id;
  UpdateSelectedRandomIDStrings;
end;

procedure TForm3.grpstringslistClick(Sender: TObject);
begin
  rndstrtext.Text := thisrandomtext.RandomString[grpstringslist.ItemIndex];
end;

procedure TForm3.Button113Click(Sender: TObject);
begin
  thisrandomtext.add('new string');
  UpdateSelectedRandomIDStrings;
end;

procedure TForm3.Button112Click(Sender: TObject);
begin
  currentTextDB.randomtextdb.Delete(rndstringslist.ItemIndex);
  ListCurrentTextDBStrings;
end;

procedure TForm3.updateClick(Sender: TObject);
begin
  thisrandomtext.Delete(grpstringslist.ItemIndex);
  thisrandomtext.Insert(grpstringslist.ItemIndex, rndstrtext.Text);
  grpstringslist.items[grpstringslist.ItemIndex] := rndstrtext.Text;
end;

procedure TForm3.Button114Click(Sender: TObject);
begin
  thisrandomtext.Delete(grpstringslist.ItemIndex);
  UpdateSelectedRandomIDStrings;
end;

procedure TForm3.rndIDKeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
begin
  thisrandomtext.id := rndID.Text;
  rndstringslist.items[rndstringslist.ItemIndex] := rndID.Text;
end;

procedure TForm3.maincategorylistClick(Sender: TObject);
begin
  EQDB_UpdateSubCategories(maincategorylist.ItemIndex);
  theselectedhwcategory := theequipmentcategories.MainCategory
    [maincategorylist.ItemIndex];
  mcatname.Text := theselectedhwcategory.Name;
  mcatID.Text := theselectedhwcategory.id;

end;

procedure TForm3.Button81Click(Sender: TObject);
begin
  theselectedhwcategory := theequipmentcategories.MainCategory.add;
  theselectedhwcategory.Name := 'New Category';
  EQDB_UpdateMainCategories;

end;

procedure TForm3.mcatnameKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  theselectedhwcategory.Name := mcatname.Text;
  maincategorylist.items[maincategorylist.ItemIndex] := mcatname.Text;
end;

procedure TForm3.mcatIDKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  theselectedhwcategory.id := mcatID.Text;
end;

procedure TForm3.subcategorylistClick(Sender: TObject);
begin
  theselectedhwscategory := theselectedhwcategory.Subcategories.Subcategory
    [subcategorylist.ItemIndex];
  scatname.Text := theselectedhwscategory.Text;
  scatID.Text := theselectedhwscategory.id;

end;

procedure TForm3.Button83Click(Sender: TObject);
begin
  theselectedhwscategory := theselectedhwcategory.Subcategories.add;
  theselectedhwscategory.Text := 'New subcategory';
  EQDB_UpdateSubCategories(maincategorylist.ItemIndex);
end;

procedure TForm3.Button84Click(Sender: TObject);
begin
  theselectedhwcategory.Subcategories.Delete(subcategorylist.ItemIndex);
  EQDB_UpdateSubCategories(maincategorylist.ItemIndex);
end;

procedure TForm3.scatnameKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  theselectedhwscategory.Text := scatname.Text;
  subcategorylist.items[subcategorylist.ItemIndex] := scatname.Text;
end;

procedure ListProducts;
var
  t: integer;
begin
  Form3.productlist.Clear;
  for t := 0 to thehardwareequipment.Count - 1 do
  begin
    Form3.productlist.items.add(thehardwareequipment.GearItem[t].Manufacturer +
      ' ' + thehardwareequipment.GearItem[t].Name);
  end;

end;

procedure ListHWEquipment(filter: string = 'All');
var
  t: integer;
begin
  Form3.hwlist.Clear;
  Form3.productlist.Clear;
  for t := 0 to thehardwareequipment.Count - 1 do
  begin
    (*
      All
      Computer Cases
      Computer Packages
      Display Cards
      DJ Equipment
      Hard Disks
      Memory
      Microphones
      Mixers
      Processors
      Synths

    *)

    Form3.productlist.items.add(thehardwareequipment.GearItem[t].Manufacturer +
      ' ' + thehardwareequipment.GearItem[t].Name);

    case Form3.hwfilter.ItemIndex of
      DISPLAY_FLAGS_ALL:
        begin
          Form3.hwlist.items.add(thehardwareequipment.GearItem[t].Manufacturer +
            ' ' + thehardwareequipment.GearItem[t].Name);
        end;
      DISPLAY_FLAGS_COMPUTERCASES:
        begin
          (* not implemented *)
          // if thehardwareequipment.GearItem[t].EquipmentFlags. then

        end;
      DISPLAY_FLAGS_COMPUTERPACKAGES:
        begin
          if thehardwareequipment.GearItem[t].EquipmentFlags.Computer = True
          then
          begin
            Form3.hwlist.items.add(thehardwareequipment.GearItem[t].Manufacturer
              + ' ' + thehardwareequipment.GearItem[t].Name);

          end;
        end;
      DISPLAY_FLAGS_DJEQUIPMENT:
        begin
          if (thehardwareequipment.GearItem[t].EquipmentFlags.DJMidiController =
            True) or (thehardwareequipment.GearItem[t]
            .EquipmentFlags.VinylTurntable = True) or
            (thehardwareequipment.GearItem[t].EquipmentFlags.CDTurntable = True)
            or (thehardwareequipment.GearItem[t]
            .EquipmentFlags.DigitalTurntable = True) then
          begin
            Form3.hwlist.items.add(thehardwareequipment.GearItem[t].Manufacturer
              + ' ' + thehardwareequipment.GearItem[t].Name);
          end;
        end;
      DISPLAY_FLAGS_HARDDISKS:
        begin
          if (thehardwareequipment.GearItem[t].EquipmentFlags.HardDrive = True)
          then
          begin
            Form3.hwlist.items.add(thehardwareequipment.GearItem[t].Manufacturer
              + ' ' + thehardwareequipment.GearItem[t].Name);

          end;
        end;
      DISPLAY_FLAGS_MEMORY:
        begin
          if (thehardwareequipment.GearItem[t].EquipmentFlags.MemoryModule =
            True) then
          begin
            Form3.hwlist.items.add(thehardwareequipment.GearItem[t].Manufacturer
              + ' ' + thehardwareequipment.GearItem[t].Name);

          end;
        end;
      DISPLAY_FLAGS_MICROPHONES:
        begin
          if (thehardwareequipment.GearItem[t].EquipmentFlags.Microphone = True)
          then
          begin
            Form3.hwlist.items.add(thehardwareequipment.GearItem[t].Manufacturer
              + ' ' + thehardwareequipment.GearItem[t].Name);

          end;
        end;
      DISPLAY_FLAGS_MIXERS:
        begin
          if (thehardwareequipment.GearItem[t].EquipmentFlags.Mixer = True) then
          begin
            Form3.hwlist.items.add(thehardwareequipment.GearItem[t].Manufacturer
              + ' ' + thehardwareequipment.GearItem[t].Name);

          end;
        end;
      DISPLAY_FLAGS_DISPLAYCARDS:
        begin
          if (thehardwareequipment.GearItem[t].EquipmentFlags.DisplayCard = True)
          then
          begin
            Form3.hwlist.items.add(thehardwareequipment.GearItem[t].Manufacturer
              + ' ' + thehardwareequipment.GearItem[t].Name);

          end;
        end;
      DISPLAY_FLAGS_SYNTHS:
        begin
          if (thehardwareequipment.GearItem[t].EquipmentFlags.Synth = True) then
          begin
            Form3.hwlist.items.add(thehardwareequipment.GearItem[t].Manufacturer
              + ' ' + thehardwareequipment.GearItem[t].Name);

          end;
        end;
      DISPLAY_FLAGS_CPUS:
        begin
          if (thehardwareequipment.GearItem[t].EquipmentFlags.Processor = True)
          then
          begin
            Form3.hwlist.items.add(thehardwareequipment.GearItem[t].Manufacturer
              + ' ' + thehardwareequipment.GearItem[t].Name);

          end;
        end;
    end;
  end;

end;

procedure TForm3.scatIDKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  theselectedhwscategory.id := scatID.Text;
end;

procedure TForm3.pricedynamicClick(Sender: TObject);
begin
  dynpricegrp.Visible := pricedynamic.Checked;
  thegearitem.Price.DynamicPrice := pricedynamic.Checked;
end;

procedure EQDB_UpdatePriceDynamics(hw: IXMLGearItemType);
var
  t: integer;
begin
  Form3.pricechangelist.Clear;
  for t := 0 to hw.Price.PriceChanges.Count - 1 do
  begin
    Form3.pricechangelist.items.add
      (IntToStr(hw.Price.PriceChanges.year[t].Value) + ' => ' +
      hw.Price.PriceChanges.year[t].Text);
  end;

end;

function GetConnectorIndex(id: string): integer;
var
  t: integer;
begin
  Result := -1;
  for t := 0 to thegearitem.IOConnectors.Count - 1 do
  begin
    if (id = thegearitem.IOConnectors.connector[t].id) or
      (id = thegearitem.IOConnectors.connector[t].Text) then
    begin
      Result := t;
      exit;
    end;

  end;

end;

procedure UpdateAttachments;
var
  connector: string;
  ind, t: integer;
begin
  Form3.attachmentlist.Clear;
  for t := 0 to thegearitem.attachedhardware.Count - 1 do
  begin
    ind := GetConnectorIndex(thegearitem.attachedhardware.Attachment[t]
      .Attached_input);
    if ind <> -1 then
      connector := thegearitem.IOConnectors.connector[ind].Text
    else
      connector := 'Unknown connector';

    Form3.attachmentlist.items.add(thegearitem.attachedhardware.Attachment[t]
      .Text + ' (' + connector + ')');
  end;

end;

procedure UpdateAttachmentsIOConnectorList;
var
  t: integer;
begin
  Form3.IOConnectorList.Clear;
  for t := 0 to thegearitem.IOConnectors.Count - 1 do
  begin
    Form3.IOConnectorList.items.add(thegearitem.IOConnectors.connector[t].Text);
  end;

end;

procedure UpdateIOConnectors;
var
  t: integer;
begin
  Form3.connectors.Clear;
  Form3.IOConnectorList.Clear;
  for t := 0 to thegearitem.IOConnectors.Count - 1 do
  begin
    Form3.connectors.items.add(thegearitem.IOConnectors.connector[t].Text + ' ('
      + thegearitem.IOConnectors.connector[t].Interface_ + ' ' +
      thegearitem.IOConnectors.connector[t].Direction + ')');
    Form3.IOConnectorList.items.add(thegearitem.IOConnectors.connector[t].Text);
  end;

end;

procedure updateoscs;
var
  t: integer;
begin
  Form3.oscList.Clear;
  for t := 0 to thegearitem.synthdata.Oscillators.Count - 1 do
  begin
    Form3.oscList.items.add(thegearitem.synthdata.Oscillators.osc[t].Text + ' ('
      + IntToStr(thegearitem.synthdata.Oscillators.osc[t].Count) + 'x ' +
      thegearitem.synthdata.Oscillators.osc[t].Type_ + ')');
  end;

end;

procedure UpdateOscItem;
begin
  Form3.oscList.items[Form3.oscList.ItemIndex] := theoscillator.Text + ' (' +
    IntToStr(theoscillator.Count) + 'x ' + theoscillator.Type_ + ')';
end;

procedure UpdateProcessorData;
var
  i, t: integer;
  strtemp: TStrings;
begin

  Form3.cpuspeed.Text := IntToStr(thegearitem.processordata.Speed);
  Form3.numcores.Text := IntToStr(thegearitem.processordata.numcores);
  Form3.numthreads.Text := IntToStr(thegearitem.processordata.numthreads);
  Form3.turboclock.Text := IntToStr(thegearitem.processordata.turboclock);
  Form3.l1data.Text := IntToStr(thegearitem.processordata.L1CacheData);
  Form3.l1code.Text := IntToStr(thegearitem.processordata.L1CacheCode);
  Form3.l2cache.Text := IntToStr(thegearitem.processordata.l2cache);
  Form3.l3cache.Text := IntToStr(thegearitem.processordata.l3cache);
  Form3.cputest1fps.Text := IntToStr(thegearitem.processordata.CPUTest1MaxFPS);
  Form3.cputest2fps.Text := IntToStr(thegearitem.processordata.CPUTest2MaxFPS);
  Form3.cputest1minfps.Text :=
    IntToStr(thegearitem.processordata.cputest1minfps);
  Form3.cputest2minfps.Text :=
    IntToStr(thegearitem.processordata.cputest2minfps);

  Form3.ocability.Checked := thegearitem.processordata.Overclockable;
  Form3.cpusocket.ItemIndex := Form3.cpusocket.items.IndexOf
    ('Socket ' + thegearitem.processordata.socket);

  for t := 0 to Form3.cputechlist.items.Count - 1 do
    Form3.cputechlist.Checked[t] := False;

  strtemp := TStringList.Create;
  strtemp.CommaText := thegearitem.processordata.Technologies.Data;
  for t := 0 to strtemp.Count - 1 do
  begin
    // form8.Memo1.Lines.add('item == ' + strtemp[t]);
    for i := 0 to Form3.cputechlist.items.Count - 1 do
    begin
      if Form3.cputechlist.items[i] = strtemp[t] then
        Form3.cputechlist.Checked[i] := True;
    end;
  end;

end;

procedure UpdateHDData;
begin
  Form3.hdcapacity.Text := IntToStr(thegearitem.hddata.StorageCapacity);
  Form3.hdinterface.ItemIndex := Form3.hdinterface.items.IndexOf
    (thegearitem.hddata.Interface_);
  Form3.seektime.Text := floattostr(thegearitem.hddata.seektime);
  Form3.cachesize.ItemIndex := Form3.cachesize.items.IndexOf
    (IntToStr(thegearitem.hddata.cachesize));
  Form3.rpmvalue.ItemIndex := Form3.rpmvalue.items.IndexOf
    (IntToStr(thegearitem.hddata.RPM));
  Form3.externalflag.Checked := thegearitem.hddata.External;
end;

procedure UpdateMemoryData;
begin
  Form3.memsize.Text := IntToStr(thegearitem.memorydata.ModuleSize);
  Form3.memspd.ItemIndex := Form3.memspd.items.IndexOf
    (IntToStr(thegearitem.memorydata.Speed));
  Form3.ramtype.ItemIndex := Form3.ramtype.items.IndexOf
    (thegearitem.memorydata.Type_);

  Form3.cl.ItemIndex := Form3.cl.items.IndexOf
    (thegearitem.memorydata.CASLatency);
  Form3.eccflag.Checked := thegearitem.memorydata.ECC;
  Form3.tcl.Text := IntToStr(thegearitem.memorydata.Latencies.tcl);
  Form3.trcd.Text := IntToStr(thegearitem.memorydata.Latencies.trcd);
  Form3.trp.Text := IntToStr(thegearitem.memorydata.Latencies.trp);
  Form3.tras.Text := IntToStr(thegearitem.memorydata.Latencies.tras);

end;

procedure updatefilteritem;
begin
  Form3.filterlist.items[Form3.filterlist.ItemIndex] := IntToStr(thefilter.Db) +
    'db ' + thefilter.Type_;
end;

procedure updatefilters;
var
  t: integer;
begin
  Form3.filterlist.Clear;
  for t := 0 to thegearitem.synthdata.Filters.Count - 1 do
  begin
    Form3.filterlist.items.add(IntToStr(thegearitem.synthdata.Filters.filter[t]
      .Db) + 'db ' + thegearitem.synthdata.Filters.filter[t].Type_);
  end;

end;

procedure TForm3.updategpudata;
begin
  vcgpuintf.ItemIndex := vcgpuintf.items.IndexOf
    (thegearitem.displaycarddata.Interface_);
  vcchip.ItemIndex := vcchip.items.IndexOf
    (thegearitem.displaycarddata.GraphicsChip);
  corefreq.Text := IntToStr(thegearitem.displaycarddata.GPUFreq);
  membus.Text := IntToStr(thegearitem.displaycarddata.MemoryFreq);
  shaderfreq.Text := IntToStr(thegearitem.displaycarddata.shaderfreq);
  membuswidth.ItemIndex := membuswidth.items.IndexOf
    (IntToStr(thegearitem.displaycarddata.BusWidth));
  gpumemtype.ItemIndex := gpumemtype.items.IndexOf
    (thegearitem.displaycarddata.MemoryType);
  ROPs.Text := IntToStr(thegearitem.displaycarddata.ROPs);
  TMUs.Text := IntToStr(thegearitem.displaycarddata.TMUs);
  shaders.Text := IntToStr(thegearitem.displaycarddata.ShaderProcessors);
  dxver.ItemIndex := dxver.items.IndexOf
    (IntToStr(thegearitem.displaycarddata.DirectXVersion));
  shaderver.ItemIndex := shaderver.items.IndexOf
    (thegearitem.displaycarddata.ShaderModel);
  updateshaderops;
  updatememBW;
  updatetexturefillrate;
  updatepixelfillrate;
end;

procedure UpdateSelectedBank;
begin
  Form3.presetmems.items[Form3.presetmems.ItemIndex] :=
    thegearitem.synthdata.PresetMemory.ProgramBank[Form3.presetmems.ItemIndex]
    .Type_ + ' ' + thegearitem.synthdata.PresetMemory.ProgramBank
    [Form3.presetmems.ItemIndex].Text + ' slots';
end;

procedure UpdatePresetMems;
var
  t: integer;
begin
  Form3.presetmems.Clear;
  for t := 0 to thegearitem.synthdata.PresetMemory.Count - 1 do
  begin
    Form3.presetmems.items.add(thegearitem.synthdata.PresetMemory.ProgramBank[t]
      .Type_ + ' ' + thegearitem.synthdata.PresetMemory.ProgramBank[t].Text +
      ' slots');
  end;
end;

procedure UpdateAdditionalSynthData;
begin
  Form3.usessamples.Checked := thegearitem.synthdata.HasSamples;
  Form3.ROMSize.Text := IntToStr(thegearitem.synthdata.SampleROMSize);
  Form3.numLFOs.Text := IntToStr(thegearitem.synthdata.LFOCount);
  Form3.oscpervoice.Text := IntToStr(thegearitem.synthdata.oscpervoice);
  Form3.multitimbral.Text := IntToStr(thegearitem.synthdata.multitimbral);
  Form3.keyscount.Text := thegearitem.synthdata.Keyboard.Text;
  ComboBoxSetIndex(thegearitem.synthdata.Keyboard.Weighted, Form3.keystype);
  Form3.velosens.Checked := thegearitem.synthdata.velocitysensitive;
  Form3.aftertouch.Checked := thegearitem.synthdata.aftertouch;
  Form3.subosc.Text := IntToStr(thegearitem.synthdata.SubOscillators);
  UpdatePresetMems;
end;

procedure UpdateComputerInfo;
var
  X: integer;
  totalmemory: int64;

  hdcapacityfinal, hdcapacity: int64;
  hdbytes: extended;
  hdtemp, cputemp, gputemp: IXMLGearItemType;
begin
  cputemp := EditorLocateGearItem(thegearitem.computerdata.ProcessorInstalled);
  if cputemp <> nil then
  begin
    Form3.cpuprocessingpower.Caption :=
      format('%0.2f mips', [MeasureCPUSpeedMIPS(cputemp)]);
  end;
  gputemp := EditorLocateGearItem(thegearitem.computerdata.DisplayCard);
  if gputemp <> nil then
  begin
    Form3.gpuprocessingpower.Caption := '~' +
      floattostr
      (roundto(Test_GPU_Performance(thegearitem.computerdata.ProcessorInstalled,
      gputemp), 3)) + ' 3DMarks';
  end;
  totalmemory := GetTotalMemory * 1000000;
  Form3.totalmemory.Caption := FmtFileSizebinary(totalmemory);
  hdcapacity := 0;
  for X := 0 to thegearitem.computerdata.HardDrives.Count - 1 do
  begin
    hdtemp := EditorLocateGearItem
      (thegearitem.computerdata.HardDrives.HDChannel[X].Text);
    if hdtemp <> nil then
      Inc(hdcapacity, hdtemp.hddata.StorageCapacity);
  end;

  hdcapacityfinal := hdcapacity * 1000000000;
  hdbytes := hdcapacityfinal;
  Form3.totaldiskspace.Caption := FmtFileSizebinary(hdcapacityfinal) + ' (' +
    format('%0.0n bytes', [hdbytes]) + ')';

  // hard drives here
end;

procedure TForm3.hwlistClick(Sender: TObject);
var
  i, t: integer;
  strtemp: TStrings;
  newcategory: IXMLMainCategoryType;
  catindex: integer;

  displaycardfilter: IXMLEquipmentFlagsType;
  newsc: IXMLSubcategoryType;
  hwitemindex: integer;
begin
  if hwlist.ItemIndex <> -1 then
  begin
    hwitemindex := FindGearItem(hwlist.items[hwlist.ItemIndex]);
    thegearitem := thehardwareequipment.GearItem[hwitemindex];
    hwcategory.ItemIndex := hwcategory.items.IndexOf
      (thegearitem.Categorization.MainCategory + ' / ' +
      thegearitem.Categorization.Subcategory);

    hasinputoutput.Checked := thegearitem.HasIOConnectors;
    hasattached.Checked := thegearitem.HasAttachedHardware;
    UpdateIOConnectors;
    UpdateAttachments;
    hwmanufacturer.ItemIndex := hwmanufacturer.items.IndexOf
      (thegearitem.Manufacturer);
    hwmodelname.Text := thegearitem.Name;
    hwbaseprice.Text := IntToStr(thegearitem.Price.BasicPrice);
    manufacturstart.Text := IntToStr(thegearitem.ManufacturingStart);
    manufacturend.Text := IntToStr(thegearitem.ManufacturingEnd);
    hwdesc.Text := thegearitem.Description;
    hwdesc.Text := stringreplace(hwdesc.Text, #10, #13#10, [rfReplaceAll]);
    diaryactionchoose.ItemIndex := diaryactionchoose.items.IndexOf
      (thegearitem.PurchaseDiaryAction);
    if thegearitem.productimage <> '' then
      LoadImageFromVFS('GFX\ProductImages\' + thegearitem.productimage,
        productimage.picture)
    else
      productimage.picture.Assign(nil);
    pricedynamic.Checked := thegearitem.Price.DynamicPrice;
    EQDB_UpdatePriceDynamics(thegearitem);
    flag_synth.Checked := thegearitem.EquipmentFlags.Synth;
    flag_effect.Checked := thegearitem.EquipmentFlags.Effect;
    flag_computer.Checked := thegearitem.EquipmentFlags.Computer;
    flag_sequencer.Checked := thegearitem.EquipmentFlags.Sequencer;
    flag_workstation.Checked := thegearitem.EquipmentFlags.Workstation;
    flag_drummachine.Checked := thegearitem.EquipmentFlags.DrumMachine;
    flag_sampler.Checked := thegearitem.EquipmentFlags.Sampler;
    flag_midictrl.Checked := thegearitem.EquipmentFlags.MidiController;
    flag_midicable.Checked := thegearitem.EquipmentFlags.MidiCable;
    flag_pcisoundcard.Checked := thegearitem.EquipmentFlags.PCISoundCard;
    flag_usbsoundcard.Checked := thegearitem.EquipmentFlags.USBSoundCard;
    flag_harddrive.Checked := thegearitem.EquipmentFlags.HardDrive;
    flag_processor.Checked := thegearitem.EquipmentFlags.Processor;
    flag_memorymodule.Checked := thegearitem.EquipmentFlags.MemoryModule;
    flag_djcontrollermidi.Checked :=
      thegearitem.EquipmentFlags.DJMidiController;
    flag_vinylturntable.Checked := thegearitem.EquipmentFlags.VinylTurntable;
    flag_cdturntable.Checked := thegearitem.EquipmentFlags.CDTurntable;
    flag_digitalturntable.Checked :=
      thegearitem.EquipmentFlags.DigitalTurntable;
    flag_powersupply.Checked := thegearitem.EquipmentFlags.PowerSupply;
    flag_audiocable.Checked := thegearitem.EquipmentFlags.StereoAudioCable;
    flag_xlraudio.Checked := thegearitem.EquipmentFlags.XLRAudioCable;
    flag_mixer.Checked := thegearitem.EquipmentFlags.Mixer;
    flag_haskeyboard.Checked := thegearitem.EquipmentFlags.HasKeyboard;
    flag_videocard.Checked := thegearitem.EquipmentFlags.DisplayCard;
    flag_speakers.Checked := thegearitem.EquipmentFlags.Speaker;
    flag_microphone.Checked := thegearitem.EquipmentFlags.Microphone;
    if thegearitem.SynthesisType = 'Analog' then
      synthesis_analog.Checked := True
    else if thegearitem.SynthesisType = 'Digital' then
      synthesis_digital.Checked := True
    else if thegearitem.SynthesisType = 'Virtual' then
      synthesis_virtual.Checked := True
    else if thegearitem.SynthesisType = 'Hybrid' then
      synthesis_hybrid.Checked := True
    else if thegearitem.SynthesisType = 'None' then
      synthesis_none.Checked := True;
    Form3.oscList.Clear;
    Form3.filterlist.Clear;
    if thegearitem.EquipmentFlags.Synth = True then
    begin
      updateoscs;
      updatefilters;
      UpdateAdditionalSynthData;
      for t := 0 to Form3.genresuited.items.Count - 1 do
        Form3.genresuited.Checked[t] := False;

      strtemp := TStringList.Create;
      strtemp.CommaText := thegearitem.synthdata.SuitableGenres;
      if strtemp.Count > 0 then
      begin
        for t := 0 to strtemp.Count - 1 do
        begin
          // form8.Memo1.Lines.add('item == ' + strtemp[t]);
          for i := 0 to Form3.genresuited.items.Count - 1 do
          begin
            if Form3.genresuited.items[i] = strtemp[t] then
              Form3.genresuited.Checked[i] := True;
          end;
        end;
      end;

      polyphony.Text := IntToStr(thegearitem.synthdata.polyphony);
      flagmonophonic.Checked := thegearitem.synthdata.Monophonic;
    end;
    if thegearitem.EquipmentFlags.Processor = True then
    begin
      UpdateProcessorData;
    end;
    if thegearitem.EquipmentFlags.HardDrive = True then
    begin
      UpdateHDData;
    end;
    if thegearitem.EquipmentFlags.MemoryModule = True then
    begin
      UpdateMemoryData;
    end;
    if thegearitem.EquipmentFlags.Computer = True then
    begin
      EQDB_FindCompatibleProcessors(thegearitem.computerdata.cpusocket,
        cdatainstalledcpu);

      cdatacpusocket.ItemIndex := cdatacpusocket.items.IndexOf
        ('Socket ' + thegearitem.computerdata.cpusocket);
      cdatainstalledcpu.ItemIndex := cdatainstalledcpu.items.IndexOf
        (thegearitem.computerdata.ProcessorInstalled);
      cdataosplatformfilter.ItemIndex := cdataosplatformfilter.items.IndexOf
        (thegearitem.computerdata.OperatingSystem.Platform);
      cdataosplatformfilterChange(nil);
      cdataOS.ItemIndex := cdataOS.items.IndexOf
        (thegearitem.computerdata.OperatingSystem.Text);
      gpuintf.ItemIndex := gpuintf.items.IndexOf
        (thegearitem.computerdata.gpuintf);
      EQDB_FindCompatibleDisplayCards(thegearitem.computerdata.gpuintf,
        gpumodel);
      gpumodel.ItemIndex := gpumodel.items.IndexOf
        (thegearitem.computerdata.DisplayCard);
      memslotcnt.Text := IntToStr(thegearitem.computerdata.NumMemorySlots);
      memtype.ItemIndex := memtype.items.IndexOf
        (thegearitem.computerdata.MemoryType);
      if thegearitem.computerdata.MemoryBanks.Count = 0 then
        creatememslots.Enabled := True
      else
        creatememslots.Enabled := False;
      UpdateComputerInfo;
    end;
    if thegearitem.EquipmentFlags.DisplayCard = True then
    begin
      updategpudata;
    end;
    if thegearitem.EquipmentFlags.Speaker = True then

    begin
      freqlo.Text := IntToStr(thegearitem.speakerdata.FrequencyResponse.Low);
      freqhi.Text := IntToStr(thegearitem.speakerdata.FrequencyResponse.high);
      rms.Text := IntToStr(thegearitem.speakerdata.RMSPower);
      speakertype.ItemIndex := speakertype.items.IndexOf
        (thegearitem.speakerdata.speakertype);
      numspeakers.ItemIndex := numspeakers.items.IndexOf
        (thegearitem.speakerdata.numspeakers);
      surroundflag.Checked := thegearitem.speakerdata.Surround;
      subwooferflag.Checked := thegearitem.speakerdata.Subwoofer;
    end;

    txtprev.Caption := diaryactioncreatetext_purchasehardware(thegearitem,
      thegearitem.PurchaseDiaryAction);
  end;

end;

procedure TForm3.diaryactionchooseClick(Sender: TObject);
begin
  thegearitem.PurchaseDiaryAction := diaryactionchoose.Text;
  txtprev.Caption := diaryactioncreatetext_purchasehardware(thegearitem,
    diaryactionchoose.Text);
end;

procedure TForm3.hasinputoutputClick(Sender: TObject);
begin
  thegearitem.HasIOConnectors := hasinputoutput.Checked;
  inputspage.TabVisible := hasinputoutput.Checked;
end;

procedure TForm3.hasattachedClick(Sender: TObject);
begin
  thegearitem.HasAttachedHardware := hasattached.Checked;
  attachedhardware.TabVisible := hasattached.Checked;

end;

procedure TForm3.connectorsClick(Sender: TObject);
begin
  if connectors.ItemIndex <> -1 then
  begin
    theIoConnector := thegearitem.IOConnectors.connector[connectors.ItemIndex];
    interfacetype.ItemIndex := interfacetype.items.IndexOf
      (theIoConnector.Interface_);
    directiontype.ItemIndex := directiontype.items.IndexOf
      (theIoConnector.Direction);
    input_name.Text := theIoConnector.Text;
    inputid.Text := theIoConnector.id;
  end;

end;

procedure TForm3.attachmentlistClick(Sender: TObject);
var
  ind: integer;
  connector: string;
begin
  theattachment := thegearitem.attachedhardware.Attachment
    [attachmentlist.ItemIndex];
  productlist.ItemIndex := productlist.items.IndexOf(theattachment.Text);
  ind := GetConnectorIndex(theattachment.Attached_input);
  if ind = -1 then
    connector := 'Not connected'
  else
    connector := thegearitem.IOConnectors.connector[ind].Text;

  IOConnectorList.ItemIndex := IOConnectorList.items.IndexOf(connector);
end;

procedure TForm3.hwmanufacturerClick(Sender: TObject);
begin
  thegearitem.Manufacturer := hwmanufacturer.Text;
  EQDB_UpdateSelectedGearItem;
  ListProducts;
end;

procedure TForm3.hwmodelnameKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  thegearitem.Name := hwmodelname.Text;
  EQDB_UpdateSelectedGearItem;
  ListProducts;
end;

procedure TForm3.hwcategoryClick(Sender: TObject);
begin
  thegearitem.Categorization.MainCategory :=
    ReturnFirstStringFromPath(hwcategory.Text);
  thegearitem.Categorization.Subcategory := ReturnSecondStringFromPath
    (hwcategory.Text);
  // MessageDlg(format('Category: %s - %s', [thegearitem.Categorization.MainCategory, thegearitem.Categorization.SubCategory]), mtinformation, [mbOK], 0);
  ListProducts;
end;

procedure TForm3.hwbasepriceKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  if hwbaseprice.Text <> '' then
  begin
    thegearitem.Price.BasicPrice := StrToInt(hwbaseprice.Text);
  end;

end;

procedure TForm3.manufacturstartKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  if manufacturstart.Text <> '' then
    thegearitem.ManufacturingStart := StrToInt(manufacturstart.Text);
end;

procedure TForm3.manufacturendKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  if manufacturend.Text <> '' then
    thegearitem.ManufacturingEnd := StrToInt(manufacturend.Text);

end;

procedure TForm3.hwdescKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  thegearitem.Description := hwdesc.Text;
end;

procedure TForm3.flag_synthClick(Sender: TObject);
begin
  thegearitem.EquipmentFlags.Synth := flag_synth.Checked;
  synthdata.TabVisible := thegearitem.EquipmentFlags.Synth;
  synthpage2.TabVisible := thegearitem.EquipmentFlags.Synth;
  synthdata2.TabVisible := thegearitem.EquipmentFlags.Synth;
end;

procedure TForm3.flag_effectClick(Sender: TObject);
begin
  thegearitem.EquipmentFlags.Effect := flag_effect.Checked;
end;

procedure TForm3.flag_computerClick(Sender: TObject);
begin
  thegearitem.EquipmentFlags.Computer := flag_computer.Checked;
  computerdata.TabVisible := flag_computer.Checked;
end;

procedure TForm3.flag_sequencerClick(Sender: TObject);
begin
  thegearitem.EquipmentFlags.Sequencer := flag_sequencer.Checked;
end;

procedure TForm3.flag_workstationClick(Sender: TObject);
begin
  thegearitem.EquipmentFlags.Workstation := flag_workstation.Checked;
end;

procedure TForm3.flag_drummachineClick(Sender: TObject);
begin
  thegearitem.EquipmentFlags.DrumMachine := flag_drummachine.Checked;
end;

procedure TForm3.flag_samplerClick(Sender: TObject);
begin
  thegearitem.EquipmentFlags.Sampler := flag_sampler.Checked;
end;

procedure TForm3.flag_midictrlClick(Sender: TObject);
begin
  thegearitem.EquipmentFlags.MidiController := flag_midictrl.Checked;
end;

procedure TForm3.flag_midicableClick(Sender: TObject);
begin
  thegearitem.EquipmentFlags.MidiCable := flag_midicable.Checked;
end;

procedure TForm3.flag_pcisoundcardClick(Sender: TObject);
begin
  thegearitem.EquipmentFlags.PCISoundCard := flag_pcisoundcard.Checked;
end;

procedure TForm3.flag_usbsoundcardClick(Sender: TObject);
begin
  thegearitem.EquipmentFlags.USBSoundCard := flag_usbsoundcard.Checked;
end;

procedure TForm3.flag_harddriveClick(Sender: TObject);
begin
  thegearitem.EquipmentFlags.HardDrive := flag_harddrive.Checked;
  hddata.TabVisible := flag_harddrive.Checked;
end;

procedure TForm3.flag_processorClick(Sender: TObject);
begin
  thegearitem.EquipmentFlags.Processor := flag_processor.Checked;
  processordata.TabVisible := flag_processor.Checked;
end;

procedure TForm3.flag_memorymoduleClick(Sender: TObject);
begin
  thegearitem.EquipmentFlags.MemoryModule := flag_memorymodule.Checked;
  memorydata.TabVisible := flag_memorymodule.Checked;
end;

procedure TForm3.flag_djcontrollermidiClick(Sender: TObject);
begin
  thegearitem.EquipmentFlags.DJMidiController := flag_djcontrollermidi.Checked;
end;

procedure TForm3.flag_vinylturntableClick(Sender: TObject);
begin
  thegearitem.EquipmentFlags.VinylTurntable := flag_vinylturntable.Checked;
end;

procedure TForm3.flag_cdturntableClick(Sender: TObject);
begin
  thegearitem.EquipmentFlags.CDTurntable := flag_cdturntable.Checked;
end;

procedure TForm3.flag_digitalturntableClick(Sender: TObject);
begin
  thegearitem.EquipmentFlags.DigitalTurntable := flag_digitalturntable.Checked;
end;

procedure TForm3.flag_powersupplyClick(Sender: TObject);
begin
  thegearitem.EquipmentFlags.PowerSupply := flag_powersupply.Checked;
end;

procedure TForm3.flag_audiocableClick(Sender: TObject);
begin
  thegearitem.EquipmentFlags.StereoAudioCable := flag_audiocable.Checked;
end;

procedure TForm3.flag_xlraudioClick(Sender: TObject);
begin
  thegearitem.EquipmentFlags.XLRAudioCable := flag_xlraudio.Checked;
end;

procedure TForm3.flag_mixerClick(Sender: TObject);
begin
  thegearitem.EquipmentFlags.Mixer := flag_mixer.Checked;
end;

procedure TForm3.synthesis_noneClick(Sender: TObject);
begin
  thegearitem.SynthesisType := 'None';
end;

procedure TForm3.synthesis_analogClick(Sender: TObject);
begin
  thegearitem.SynthesisType := 'Analog';
end;

procedure TForm3.synthesis_digitalClick(Sender: TObject);
begin
  thegearitem.SynthesisType := 'Digital';
end;

procedure TForm3.synthesis_hybridClick(Sender: TObject);
begin
  thegearitem.SynthesisType := 'Hybrid';
end;

procedure TForm3.synthesis_virtualClick(Sender: TObject);
begin
  thegearitem.SynthesisType := 'Virtual';
end;

procedure TForm3.interfacetypeClick(Sender: TObject);
begin
  theIoConnector.Interface_ := interfacetype.Text;
  EQDB_UpdateSelectedIOConnector;
  UpdateAttachments;
end;

procedure TForm3.directiontypeClick(Sender: TObject);
begin
  theIoConnector.Direction := directiontype.Text;
  EQDB_UpdateSelectedIOConnector;
  UpdateAttachments;
end;

procedure TForm3.input_nameKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  theIoConnector.Text := input_name.Text;
  EQDB_UpdateSelectedIOConnector;
  UpdateAttachments;
  UpdateAttachmentsIOConnectorList;
end;

procedure TForm3.inputidKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  theIoConnector.id := inputid.Text;
end;

procedure TForm3.Button122Click(Sender: TObject);
begin
  theIoConnector := thegearitem.IOConnectors.add;
  theIoConnector.id := 'new_connector';
  theIoConnector.Text := 'New Connector';
  theIoConnector.Direction := 'In';
  theIoConnector.Interface_ := 'Midi';
  UpdateIOConnectors;
end;

procedure TForm3.Button123Click(Sender: TObject);
begin
  thegearitem.IOConnectors.Delete(connectors.ItemIndex);
  UpdateIOConnectors;
end;

procedure TForm3.productlistClick(Sender: TObject);
begin
  theattachment.Text := productlist.Text;
  EQDB_UpdateSelectedAttachment;
end;

procedure TForm3.IOConnectorListClick(Sender: TObject);
var
  ind: integer;
  connector_id: string;
begin
  ind := GetConnectorIndex(IOConnectorList.Text);
  connector_id := thegearitem.IOConnectors.connector[ind].id;
  theattachment.Attached_input := connector_id;
  EQDB_UpdateSelectedAttachment;

end;

procedure TForm3.Button124Click(Sender: TObject);
begin
  theattachment := thegearitem.attachedhardware.add;
  theattachment.Text := 'new attachment';
  theattachment.Attached_input := '';
  UpdateAttachments;

end;

procedure TForm3.Button125Click(Sender: TObject);
begin
  thegearitem.attachedhardware.Delete(attachmentlist.ItemIndex);
  UpdateAttachments;
end;

procedure TForm3.Button116Click(Sender: TObject);
begin
  thegearitem := thehardwareequipment.add;
  thegearitem.Name := 'New Hardware';
  thegearitem.Price.BasicPrice := 0;
  thegearitem.Price.DynamicPrice := False;
  thegearitem.ManufacturingStart := 0;
  thegearitem.ManufacturingEnd := 0;
  thegearitem.SynthesisType := 'None';
  thegearitem.HasIOConnectors := False;
  thegearitem.EquipmentFlags.HasKeyboard := False;
  thegearitem.HasAttachedHardware := False;
  thegearitem.EquipmentFlags.Synth := False;
  thegearitem.EquipmentFlags.Effect := False;
  thegearitem.EquipmentFlags.Computer := False;
  thegearitem.EquipmentFlags.Sequencer := False;
  thegearitem.EquipmentFlags.Workstation := False;
  thegearitem.EquipmentFlags.DrumMachine := False;
  thegearitem.EquipmentFlags.Sampler := False;
  thegearitem.EquipmentFlags.MidiController := False;
  thegearitem.EquipmentFlags.MidiCable := False;
  thegearitem.EquipmentFlags.PCISoundCard := False;
  thegearitem.EquipmentFlags.USBSoundCard := False;
  thegearitem.EquipmentFlags.HardDrive := False;
  thegearitem.EquipmentFlags.Processor := False;
  thegearitem.EquipmentFlags.MemoryModule := False;
  thegearitem.EquipmentFlags.DJMidiController := False;
  thegearitem.EquipmentFlags.VinylTurntable := False;
  thegearitem.EquipmentFlags.CDTurntable := False;
  thegearitem.EquipmentFlags.DigitalTurntable := False;
  thegearitem.EquipmentFlags.PowerSupply := False;
  thegearitem.EquipmentFlags.StereoAudioCable := False;
  thegearitem.EquipmentFlags.XLRAudioCable := False;
  thegearitem.EquipmentFlags.DisplayCard := False;
  thegearitem.EquipmentFlags.Speaker := False;
  thegearitem.EquipmentFlags.Amplifier := False;
  thegearitem.EquipmentFlags.Microphone := False;

  thegearitem.EquipmentFlags.Mixer := False;
  thegearitem.processordata.Speed := 0;
  thegearitem.processordata.numcores := 0;
  thegearitem.processordata.numthreads := 0;
  thegearitem.processordata.L1CacheCode := 0;
  thegearitem.processordata.L1CacheData := 0;
  thegearitem.processordata.l2cache := 0;
  thegearitem.processordata.l3cache := 0;
  thegearitem.processordata.socket := '';
  thegearitem.processordata.Technologies.Data := '';
  thegearitem.synthdata.Monophonic := False;
  thegearitem.synthdata.polyphony := 16;
  thegearitem.synthdata.Filters.Clear;
  thegearitem.synthdata.Oscillators.Clear;
  thegearitem.synthdata.oscpervoice := 0;
  thegearitem.synthdata.SubOscillators := 0;
  thegearitem.synthdata.LFOCount := 0;
  thegearitem.synthdata.HasSamples := False;
  thegearitem.synthdata.multitimbral := 1;
  thegearitem.synthdata.SampleROMSize := 0;
  thegearitem.synthdata.ExpandedROM := 0;
  thegearitem.synthdata.aftertouch := False;
  thegearitem.synthdata.velocitysensitive := False;

  thegearitem.hddata.StorageCapacity := 0;
  thegearitem.hddata.Interface_ := '';
  thegearitem.hddata.External := False;
  thegearitem.hddata.RPM := 0;
  thegearitem.hddata.cachesize := 2;
  thegearitem.hddata.seektime := 0.0;
  thegearitem.memorydata.ModuleSize := 0;
  thegearitem.memorydata.Type_ := '';
  thegearitem.memorydata.Speed := 0;
  thegearitem.memorydata.ECC := False;
  thegearitem.memorydata.CASLatency := 'CL5';
  thegearitem.memorydata.Latencies.tcl := 0;
  thegearitem.memorydata.Latencies.trcd := 0;
  thegearitem.memorydata.Latencies.trp := 0;
  thegearitem.memorydata.Latencies.tras := 0;
  thegearitem.computerdata.ProcessorInstalled := '';
  thegearitem.computerdata.HardDrives.Clear;
  thegearitem.computerdata.NumMemorySlots := 0;
  thegearitem.computerdata.MemoryBanks.Clear;
  thegearitem.speakerdata.Subwoofer := False;
  thegearitem.speakerdata.Surround := False;
  thegearitem.speakerdata.RMSPower := 0;
  thegearitem.displaycarddata.GPUFreq := 0;
  thegearitem.displaycarddata.MemoryFreq := 0;
  thegearitem.displaycarddata.shaderfreq := 0;
  thegearitem.displaycarddata.ShaderProcessors := -1;
  thegearitem.displaycarddata.BusWidth := -1;
  thegearitem.displaycarddata.ROPs := 0;
  thegearitem.displaycarddata.TMUs := 0;

  thegearitem.displaycarddata.DirectXVersion := 0;

  ListHWEquipment;
end;

procedure TForm3.Button117Click(Sender: TObject);
begin
  thehardwareequipment.Delete(FindGearItem(hwlist.items[hwlist.ItemIndex]));
  ListHWEquipment;
end;

procedure TForm3.pricechangelistClick(Sender: TObject);
begin
  thepriceentry := thegearitem.Price.PriceChanges.year
    [pricechangelist.ItemIndex];
  priceyear.Text := IntToStr(thepriceentry.Value);
  pricevalue.Text := thepriceentry.Text;
end;

procedure TForm3.Button118Click(Sender: TObject);
begin
  thepriceentry := thegearitem.Price.PriceChanges.add;
  thepriceentry.Value := 1990;
  thepriceentry.Text := '0';
  EQDB_UpdatePriceDynamics(thegearitem);
end;

procedure TForm3.Button119Click(Sender: TObject);
begin
  thegearitem.Price.PriceChanges.Delete(pricechangelist.ItemIndex);
  EQDB_UpdatePriceDynamics(thegearitem);
end;

procedure TForm3.priceyearKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  if priceyear.Text <> '' then
    thepriceentry.Value := StrToInt(priceyear.Text);
  EQDB_UpdatePriceEntry;
end;

procedure TForm3.pricevalueKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  thepriceentry.Text := pricevalue.Text;
  EQDB_UpdatePriceEntry;
end;

procedure TForm3.flag_haskeyboardClick(Sender: TObject);
begin
  thegearitem.EquipmentFlags.HasKeyboard := flag_haskeyboard.Checked;
  keybdata.Visible := thegearitem.EquipmentFlags.HasKeyboard;
end;

procedure UpdateGroupContents(f: integer);
var
  t: integer;
begin
  Form3.namegrpdata.Clear;
  Form3.namegrpdata.items.BeginUpdate;
  for t := 0 to namegen.group[f].Count - 1 do
  begin
    Form3.namegrpdata.items.add(namegen.group[f].Data[t]);
  end;
  Form3.namegrpdata.items.EndUpdate;
  Form3.namecntr.Caption := IntToStr(namegen.group[f].Count) +
    ' names in group.';
  Form3.namegender.Text := thenamegrp.gender;
  Form3.nametype.ItemIndex := Form3.nametype.items.IndexOf(thenamegrp.Type_);
  Form3.lang_id.Text := thenamegrp.lang_id;
end;

procedure UpdateNameDataBaseItem;
var
  t: integer;
begin
  t := Form3.namegrplist.ItemIndex;
  if namegen.group[t].gender <> '' then
    Form3.namegrplist.items[Form3.namegrplist.ItemIndex] :=
      namegen.group[t].lang_id + ' (' + namegen.group[t].gender + ', ' +
      namegen.group[t].Type_ + ')'
  else
    Form3.namegrplist.items[Form3.namegrplist.ItemIndex] :=
      namegen.group[t].lang_id + ' (' + namegen.group[t].Type_ + ')';

end;

procedure UpdateNameDataBase;
var
  t: integer;
begin
  Form3.namegrplist.Clear;
  for t := 0 to namegen.Count - 1 do
  begin
    if namegen.group[t].gender <> '' then
      Form3.namegrplist.items.add(namegen.group[t].lang_id + ' (' +
        namegen.group[t].gender + ', ' + namegen.group[t].Type_ + ')')
    else
      Form3.namegrplist.items.add(namegen.group[t].lang_id + ' (' +
        namegen.group[t].Type_ + ')');
  end;

end;

procedure RefreshScripts;
var
  files: TStrings;
  editorscriptsnode: TTreeNode;
  gamescriptsnode: TTreeNode;
  newnode: TTreeNode;
  thedir: string;
  X: integer;
begin
  UpdateBandScriptList;
  files := TStringList.Create;
  thedir := gamepath + '\Data\Mods\' + modpath + '\Scripts\';
  chdir(thedir);

  advbuildfilelist('*.dws', faAnyFile, files, amAny,
    [flRecursive, flFullNames]);
  chdir(gamepath);
  Form3.scriptlist.items.Clear;
  editorscriptsnode := Form3.scriptlist.items.add(nil, 'Editor scripts');
  gamescriptsnode := Form3.scriptlist.items.add(nil, 'Game scripts');
  for X := 0 to files.Count - 1 do
  begin
    debug(files[X]);
    if Pos('Editor\', files[X]) <> 0 then

    begin
      newnode := Form3.scriptlist.items.AddChild(editorscriptsnode,
        extractfilename(files[X]));
    end
    else if Pos('Game\', files[X]) <> 0 then
    begin
      newnode := Form3.scriptlist.items.AddChild(gamescriptsnode,
        ExtractRelativePath(gamepath + '\Data\Scripts\' +
        extractfiledir(files[X]) + '\', files[X]));

    end;
    newnode.imageindex := 1;
    newnode.SelectedIndex := 1;
  end;
  editorscriptsnode.Expand(True);
  gamescriptsnode.Expand(True);
end;

procedure UpdateSceneGroups;
var
  t: integer;
begin
  Form3.scenegrouplist.Clear;
  for t := 0 to predefscenegroups.Count - 1 do
  begin
    Form3.scenegrouplist.items.add(predefscenegroups.SceneGroup[t].Name);
  end;
end;

procedure UpdateSceneReleases;
var
  t: integer;
  temp: double;
  listitem: TListItem;
  scenedata: int64;
begin
  // ThousandSeparator := ' ';
  Form3.scenerellist.Clear;
  scenedata := 0;
  for t := 0 to predefscenereleases.Count - 1 do
  begin
    listitem := Form3.scenerellist.items.add;

    temp := predefscenereleases.SceneRelease[t].totalsize;
    listitem.Caption := IntToStr(t + 1);
    listitem.subitems.add(predefscenereleases.SceneRelease[t].Name);
    listitem.subitems.add(predefscenereleases.SceneRelease[t].ReleaseGroup);
    listitem.subitems.add(format('%0.0n', [temp]));
    listitem.subitems.add(IntToStr(predefscenereleases.SceneRelease[t]
      .FileSystem.Count));
    Inc(scenedata, predefscenereleases.SceneRelease[t].totalsize);
  end;
  Form3.scenedata.Caption := fmtfilesize(scenedata);
end;

procedure TForm3.FormCreate(Sender: TObject);
begin
  livesetinternal := TStringList.Create;
  processordata.TabVisible := False;
  memorydata.TabVisible := False;
  hddata.TabVisible := False;
  synthdata.TabVisible := False;
  synthdata2.TabVisible := False;
  inputspage.TabVisible := False;
  attachedhardware.TabVisible := False;
  computerdata.TabVisible := False;
  speakerdata.TabVisible := False;
  displaycarddata.TabVisible := False;
  PageControl6.ActivePage := eqdescription;
  PageControl6.Refresh;
end;

procedure TForm3.Button131Click(Sender: TObject);
var
  t: integer;
begin
  form11.Show;
  form11.ProgressBar1.max := thehardwareequipment.Count;
  form11.progressbar2.position := 0;
  form11.subdescr.Caption := '';
  form11.subsubdesc.Caption := '';

  for t := 0 to thehardwareequipment.Count - 1 do
  begin
    thegearitem := thehardwareequipment.GearItem[t];
    form11.ProgressBar1.position := t;
    form11.descr.Caption := 'Initializing ' + thegearitem.Name;
    application.ProcessMessages;
    if thegearitem.EquipmentFlags.Processor = True then
    begin
      // thegearitem.ProcessorData.TurboClock :=
      // thegearitem.ProcessorData.Speed;
      thegearitem.processordata.cputest1minfps := 0;
      thegearitem.processordata.cputest2minfps := 0;
      debug('init ' + thegearitem.Name +
        ' with cpudata, overclockability reset');
    end;

    // thegearitem.SynthData.SubOscillators := 0;
    // thegearitem.SynthData.MultiTimbral := 1;
    // thegearitem.SynthData.LFOCount := 1;
    // thegearitem.SynthData.HasSamples := False;
    // thegearitem.SynthData.SampleROMSize := 0;
    // thegearitem.SynthData.ExpandedROM := 0;
    // thegearitem.SynthData.Aftertouch := False;
    // thegearitem.SynthData.VelocitySensitive := False;
    // thegearitem.SynthData.VCOCount := 0;

  end;
  form11.hide;
end;

procedure TForm3.Button126Click(Sender: TObject);
begin
  theoscillator := thegearitem.synthdata.Oscillators.add;
  theoscillator.Type_ := 'analog';
  theoscillator.Count := 1;
  theoscillator.Text := 'New oscillator';
  updateoscs;
end;

procedure TForm3.Button127Click(Sender: TObject);
begin
  thegearitem.synthdata.Oscillators.Delete(oscList.ItemIndex);
  updateoscs;

end;

procedure TForm3.oscnameKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  theoscillator.Text := oscname.Text;
  UpdateOscItem;
end;

procedure TForm3.osctypeClick(Sender: TObject);
begin
  theoscillator.Type_ := osctype.Text;
  UpdateOscItem;
end;

procedure TForm3.osccntKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  if osccnt.Text <> '' then
  begin
    theoscillator.Count := StrToInt(osccnt.Text);
    UpdateOscItem;
  end;

end;

procedure TForm3.flagmonophonicClick(Sender: TObject);
begin
  thegearitem.synthdata.Monophonic := flagmonophonic.Checked;
  polyphony.Enabled := (flagmonophonic.Checked = False);

end;

procedure TForm3.oscListClick(Sender: TObject);
begin
  theoscillator := thegearitem.synthdata.Oscillators.osc[oscList.ItemIndex];
  oscname.Text := theoscillator.Text;
  osctype.ItemIndex := osctype.items.IndexOf(theoscillator.Type_);
  osccnt.Text := IntToStr(theoscillator.Count);
end;

procedure TForm3.filterlistClick(Sender: TObject);
begin
  thefilter := thegearitem.synthdata.Filters.filter[filterlist.ItemIndex];
  filterdb.ItemIndex := filterdb.items.IndexOf(IntToStr(thefilter.Db));
  filtertype.ItemIndex := filtertype.items.IndexOf(thefilter.Type_);
end;

procedure TForm3.Button128Click(Sender: TObject);
begin
  thefilter := thegearitem.synthdata.Filters.add;
  thefilter.Db := 12;
  thefilter.Type_ := 'low pass';
  updatefilters;
end;

procedure TForm3.Button129Click(Sender: TObject);
begin
  thegearitem.synthdata.Filters.Delete(filterlist.ItemIndex);
  updatefilters;
end;

procedure TForm3.filterdbClick(Sender: TObject);
begin
  thefilter.Db := StrToInt(filterdb.Text);
  updatefilteritem;
end;

procedure TForm3.filtertypeClick(Sender: TObject);
begin
  thefilter.Type_ := filtertype.Text;
  updatefilteritem;
end;

procedure TForm3.hdcapacityKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  if hdcapacity.Text <> '' then
    thegearitem.hddata.StorageCapacity := StrToInt(hdcapacity.Text);
end;

procedure TForm3.hdinterfaceClick(Sender: TObject);
begin
  thegearitem.hddata.Interface_ := hdinterface.Text;
end;

procedure TForm3.seektimeKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  if seektime.Text <> '' then
    thegearitem.hddata.seektime := strtofloat(seektime.Text);
end;

procedure TForm3.cachesizeClick(Sender: TObject);
begin
  thegearitem.hddata.cachesize := StrToInt(cachesize.Text);
end;

procedure TForm3.externalflagClick(Sender: TObject);
begin
  thegearitem.hddata.External := externalflag.Checked;
end;

procedure TForm3.rpmvalueClick(Sender: TObject);
begin
  thegearitem.hddata.RPM := StrToInt(rpmvalue.Text);
end;

procedure TForm3.cpuspeedKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  if cpuspeed.Text <> '' then
    thegearitem.processordata.Speed := StrToInt(cpuspeed.Text);
end;

procedure TForm3.numcoresKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  if numcores.Text <> '' then
    thegearitem.processordata.numcores := StrToInt(numcores.Text);
end;

procedure TForm3.l1codeKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  if l1code.Text <> '' then
    thegearitem.processordata.L1CacheCode := StrToInt(l1code.Text);
end;

procedure TForm3.l1dataKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  if l1data.Text <> '' then
    thegearitem.processordata.L1CacheData := StrToInt(l1data.Text);
end;

procedure TForm3.l2cacheKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  if l2cache.Text <> '' then
    thegearitem.processordata.l2cache := StrToInt(l2cache.Text);
end;

procedure TForm3.cpusocketClick(Sender: TObject);
begin
  thegearitem.processordata.socket := cpusocket.Text;
  thegearitem.processordata.socket :=
    stringreplace(thegearitem.processordata.socket, 'Socket ', '', []);
end;

procedure TForm3.cputechlistClick(Sender: TObject);
var
  t: integer;
var
  temp: TStrings;
begin
  thegearitem.processordata.Technologies.Data := '';
  temp := TStringList.Create;
  for t := 0 to cputechlist.items.Count - 1 do
  begin
    if cputechlist.Checked[t] then
      temp.add(cputechlist.items[t]);
  end;
  thegearitem.processordata.Technologies.Data := temp.CommaText;

end;

procedure TForm3.polyphonyKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  if polyphony.Text <> '' then
    thegearitem.synthdata.polyphony := StrToInt(polyphony.Text);

end;

procedure TForm3.Button132Click(Sender: TObject);
begin
  CreateHardwareProductPage(thegearitem);
end;

procedure TForm3.Button133Click(Sender: TObject);
begin
  case MessageDlg('Are you sure you want to delete all equipment data?',
    mtConfirmation, [mbYes, mbNo], 0) of
    mrYes:
      begin
        thehardwareequipment.Clear;
        ListHWEquipment;
      end;
  end;
end;

procedure TForm3.cdataosplatformfilterChange(Sender: TObject);
begin
  if cdataosplatformfilter.Text = 'linux' then
  begin
    begin
      cdataOS.items.Clear;
      cdataOS.items.add('Ubuntu');
      cdataOS.items.add('openSUSE');
      cdataOS.items.add('Redhat');
      cdataOS.items.add('Debian');
      cdataOS.items.add('Gentoo');
      cdataOS.items.add('Slackware');
      cdataOS.items.add('CentOS');
    end;
  end
  else if cdataosplatformfilter.Text = 'win32' then
  begin
    begin
      cdataOS.items.Clear;
      cdataOS.items.add('Windows 95');
      cdataOS.items.add('Windows 98');
      cdataOS.items.add('Windows 98 SE');
      cdataOS.items.add('Windows XP 32-bit');
      cdataOS.items.add('Windows XP SP1 32-bit');
      cdataOS.items.add('Windows XP SP2 32-bit');
      cdataOS.items.add('Windows Vista 32-bit');
      cdataOS.items.add('Windows 7 32-bit');

    end;
  end
  else if cdataosplatformfilter.Text = 'win64' then
  begin
    begin
      cdataOS.items.Clear;
      cdataOS.items.add('Windows XP SP2 64-bit');
      cdataOS.items.add('Windows Vista 64-bit');
      cdataOS.items.add('Windows 7 64-bit');
      cdataOS.items.add('Windows 8 64-bit');
      cdataOS.items.add('Windows 10 64-bit');
      cdataOS.items.add('Windows 11 64-bit');
    end;
  end;

end;

procedure TForm3.cdatacpusocketClick(Sender: TObject);
begin

  thegearitem.computerdata.cpusocket := cdatacpusocket.Text;

  thegearitem.computerdata.cpusocket := stringreplace(cdatacpusocket.Text,
    'Socket ', '', []);
  debug('socket = ' + thegearitem.computerdata.cpusocket);
  EQDB_FindCompatibleProcessors(thegearitem.computerdata.cpusocket,
    cdatainstalledcpu);
end;

procedure TForm3.ramtypeClick(Sender: TObject);
begin
  thegearitem.memorydata.Type_ := ramtype.Text;
end;

procedure TForm3.memspdClick(Sender: TObject);
begin
  thegearitem.memorydata.Speed := StrToInt(memspd.Text);

end;

procedure TForm3.clClick(Sender: TObject);
begin
  thegearitem.memorydata.CASLatency := cl.Text;
end;

procedure TForm3.tclKeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
begin
  if tcl.Text <> '' then
    thegearitem.memorydata.Latencies.tcl := StrToInt(tcl.Text);
end;

procedure TForm3.eccflagClick(Sender: TObject);
begin
  thegearitem.memorydata.ECC := eccflag.Checked;
end;

procedure TForm3.trcdKeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
begin
  if trcd.Text <> '' then
    thegearitem.memorydata.Latencies.trcd := StrToInt(trcd.Text);
end;

procedure TForm3.trpKeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
begin
  if trp.Text <> '' then
  begin
    thegearitem.memorydata.Latencies.trp := StrToInt(trp.Text);
  end;

end;

procedure TForm3.trasKeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
begin
  if tras.Text <> '' then
  begin
    thegearitem.memorydata.Latencies.tras := StrToInt(tras.Text);
  end;

end;

procedure TForm3.flag_microphoneClick(Sender: TObject);
begin
  thegearitem.EquipmentFlags.Microphone := flag_microphone.Checked;
end;

procedure TForm3.flag_speakersClick(Sender: TObject);
begin
  thegearitem.EquipmentFlags.Speaker := flag_speakers.Checked;
  speakerdata.TabVisible := flag_speakers.Checked;
end;

procedure TForm3.flag_videocardClick(Sender: TObject);
begin
  thegearitem.EquipmentFlags.DisplayCard := flag_videocard.Checked;
  displaycarddata.TabVisible := flag_videocard.Checked;
  if flag_videocard.Checked = True then
    updategpudata;
end;

procedure TForm3.vcgpuintfClick(Sender: TObject);
begin
  thegearitem.displaycarddata.Interface_ := vcgpuintf.Text;

end;

procedure TForm3.vcchipClick(Sender: TObject);
begin
  thegearitem.displaycarddata.GraphicsChip := vcchip.Text;
end;
function GDDR6XCalculateMemoryBandwidth(MemoryClockSpeed: Double; MemoryBusWidth: Integer): Double;
begin
  // Memory bandwidth formula for GDDR6X:
  // (MemoryClockSpeed * MemoryBusWidth * 8) / (8 * 1000)
   Result := ((MemoryClockSpeed * MemoryBusWidth) / 8) / 1000;
end;
procedure updatememBW;
begin
if thegearitem.displaycarddata.MemoryType = 'GDDR6X' then
  begin
    form3.effectivememspeed.Caption := inttostr(trunc((thegearitem.displaycarddata.MemoryFreq * 4 * 4) / 1000))+' Gbps';

  Form3.membandwidth.Caption :=
    format('%0.2f',
    [GDDR6XCalculateMemoryBandwidth((thegearitem.displaycarddata.MemoryFreq * 4 * 4), thegearitem.DisplayCardData.BusWidth)]) + ' gb/sec';

  end else
  begin

    form3.effectivememspeed.Caption := inttostr(trunc((thegearitem.displaycarddata.MemoryFreq * 4 * 2) / 1000))+' Gbps';

  Form3.membandwidth.Caption :=
    format('%0.2f',
    [GPUCalculateMemoryBandWidth(thegearitem.displaycarddata.BusWidth,
    thegearitem.displaycarddata.MemoryFreq,
    thegearitem.displaycarddata.MemoryType)]) + ' gb/sec';
    end;

    end;

procedure updateshaderops;
begin
  Form3.shaderops.Caption :=
    format('%0.2f',
    [GPUCalculateShaderOperations(thegearitem.displaycarddata.ShaderProcessors,
    thegearitem.displaycarddata.shaderfreq)]);

  Form3.gflops.Caption := format('%0.2f GFlops', [GetGPUGFLOPS(thegearitem)]);

end;

procedure updatetexturefillrate;
begin
  Form3.texfillrate.Caption :=
    format('%0.2f',
    [GPUCalculateTextureFillrate(thegearitem.displaycarddata.TMUs,
    thegearitem.displaycarddata.GPUFreq)]) + ' MTexels/sec';
end;

procedure updatepixelfillrate;
begin
  Form3.pixfillrate.Caption :=
    format('%0.2f', [GPUCalculatePixelFillrate(thegearitem.displaycarddata.ROPs,
    thegearitem.displaycarddata.GPUFreq)]) + ' MPixels/sec';
end;

procedure TForm3.corefreqKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  if corefreq.Text <> '' then
  begin
    thegearitem.displaycarddata.GPUFreq := StrToInt(corefreq.Text);

    if thegearitem.displaycarddata.ROPs <> 0 then
    begin
      updatepixelfillrate;
    end;
    if thegearitem.displaycarddata.TMUs <> 0 then
      updatetexturefillrate;

  end;

end;

procedure TForm3.membusKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  if membus.Text <> '' then
  begin
    thegearitem.displaycarddata.MemoryFreq := StrToInt(membus.Text);
   if thegearitem.displaycarddata.BusWidth <> 0 then

      updatememBW;

  end;

end;

procedure TForm3.membuswidthClick(Sender: TObject);
begin
  thegearitem.displaycarddata.BusWidth := StrToInt(membuswidth.Text);
  updatememBW;
end;

procedure TForm3.ROPsKeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
begin
  if ROPs.Text <> '' then
  begin
    thegearitem.displaycarddata.ROPs := StrToInt(ROPs.Text);
    // pixfillrate.Caption :=
    // format('%0.2f',
    // [GPUCalculatePixelFillrate(thegearitem.DisplayCardData.rops,
    // thegearitem.DisplayCardData.GPUFreq)]);
    updatepixelfillrate;
  end;

end;

procedure TForm3.TMUsKeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
begin
  if TMUs.Text <> '' then
  begin
    thegearitem.displaycarddata.TMUs := StrToInt(TMUs.Text);
    updatetexturefillrate;
  end;

end;

procedure TForm3.shadersKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  if shaders.Text <> '' then
  begin
    thegearitem.displaycarddata.ShaderProcessors := StrToInt(shaders.Text);
    updateshaderops;
  end;

end;

procedure TForm3.gpumemtypeClick(Sender: TObject);
begin
  thegearitem.displaycarddata.MemoryType := gpumemtype.Text;
  updatememBW;
end;

procedure TForm3.freqhiKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  if freqhi.Text <> '' then
  begin
    thegearitem.speakerdata.FrequencyResponse.high := StrToInt(freqhi.Text);
  end;

end;

procedure TForm3.rmsKeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
begin
  if rms.Text <> '' then
  begin
    thegearitem.speakerdata.RMSPower := StrToInt(rms.Text);
  end;

end;

procedure TForm3.speakertypeClick(Sender: TObject);
begin
  thegearitem.speakerdata.speakertype := speakertype.Text;
end;

procedure TForm3.numspeakersClick(Sender: TObject);
begin
  thegearitem.speakerdata.numspeakers := numspeakers.Text;
end;

procedure TForm3.surroundflagClick(Sender: TObject);
begin
  thegearitem.speakerdata.Surround := surroundflag.Checked;

end;

procedure TForm3.subwooferflagClick(Sender: TObject);
begin
  thegearitem.speakerdata.Subwoofer := subwooferflag.Checked;
end;

procedure TForm3.Button136Click(Sender: TObject);
var
  X, t: integer;
begin
  form8.Show;
  for X := 0 to predefartists.Count - 1 do
  begin

    debug('band -> ' + predefartists.band[X].Name);
    predefartists.band[X].preferaliases := False;

  end;

end;

procedure TForm3.cdatainstalledcpuClick(Sender: TObject);
begin
  thegearitem.computerdata.ProcessorInstalled := cdatainstalledcpu.Text;
  UpdateComputerInfo;
end;

procedure TForm3.gpuintfClick(Sender: TObject);
begin
  thegearitem.computerdata.gpuintf := gpuintf.Text;
  EQDB_FindCompatibleDisplayCards(thegearitem.computerdata.gpuintf, gpumodel);
end;

procedure TForm3.gpumodelClick(Sender: TObject);
begin
  thegearitem.computerdata.DisplayCard := gpumodel.Text;
  UpdateComputerInfo;
end;

procedure TForm3.memslotcntKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  if memslotcnt.Text <> '' then
    thegearitem.computerdata.NumMemorySlots := StrToInt(memslotcnt.Text);

end;

procedure TForm3.memtypeClick(Sender: TObject);
begin
  thegearitem.computerdata.MemoryType := memtype.Text;
end;

procedure TForm3.shaderfreqKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  if shaderfreq.Text <> '' then

  begin
    thegearitem.displaycarddata.shaderfreq := StrToInt(shaderfreq.Text);
    updateshaderops;
  end;

end;

procedure TForm3.Button138Click(Sender: TObject);
var
  flabel: string;
  fmediatp: string;
  lastdate: string;
  forcedlabel: IXMLRecordLabelType;

  cnt, t: integer;
  tempdate, curdate: TDateTime;
  u: integer;
begin
  form8.Show;
  flabel := '';
  fmediatp := '';
  if forcelabel.Checked = True then
  begin
    flabel := forcelabellist.Text;
  end;
  if fmedia.Checked = True then
    fmediatp := fmediatype.Text;

  if flabel <> '' then
  begin
    forcedlabel := FindRecordLabel(flabel, predefrecordlabels);
    curdate := strtodate(forcedlabel.foundeddate);
    curdate := incday(curdate, 1 + random(15));
    for u := 0 to predefreleases.Count - 1 do
    begin
      tempdate := strtodate(predefreleases.Release[u].ReleaseDate);
      if (tempdate > curdate) and
        (predefreleases.Release[u].RecordLabel = forcedlabel.Name) then
      begin
        curdate := tempdate;
        debug('Increased resume date to ' + datetostr(curdate));
      end;

    end;

  end;

  // therelease := predefreleases.Add;
  cnt := StrToInt(Inputbox('Enter count', 'Number of releases to make', '1'));
  for t := 1 to cnt do
  begin
    // debug('Creating releases for day ' + datetostr(curdate));
    if rlforcegenre.Checked = True then
      therelease := DefaultReleaseGenerator_GenerateSingle(predefartists,
        chooselabel('', ReturnFirstStringFromPath(forcegenres.Text), True,
        ReturnSecondStringFromPath(forcegenres.Text), predefrecordlabels),
        fmediatp, '', predefsongs, predefreleases, predefrecordlabels, True,
        datetostr(curdate))
    else
    begin
      therelease := DefaultReleaseGenerator_GenerateSingle(predefartists,
        flabel, fmediatp, '', predefsongs, predefreleases, predefrecordlabels,
        True, datetostr(curdate));
      curdate := incday(curdate, 7 + random(35));
    end;
    debug('Generated ' + GetReleaseTitle(therelease,
      predefrecordlabels, False));

  end;
  updatepredefsongs;
  RefreshReleases;
end;

procedure TForm3.Button139Click(Sender: TObject);
var
  flabel: string;
  fmediatp: string;
  cnt, t: integer;
begin
  form8.Show;
  flabel := '';
  fmediatp := '';
  if forcelabel.Checked = True then
    flabel := forcelabellist.Text;
  if fmedia.Checked = True then
    fmediatp := fmediatype.Text;

  // therelease := predefreleases.Add;
  cnt := StrToInt(Inputbox('Enter count', 'Number of releases to make', '1'));
  for t := 1 to cnt do
  begin
    // therelease := predefreleases.Add;
    therelease := DefaultReleaseGenerator_GenerateMaxi(predefartists, flabel,
      fmediatp, predefsongs, predefreleases, predefrecordlabels);
  end;
  updatepredefsongs;
  RefreshReleases;
end;

procedure refreshcompgrouplabelcompnames(i, j: integer);
var
  t: integer;
begin
  Form3.clabelcompilations.Clear;
  for t := 0 to thecompilationnames.compnamegroup[i].LabelNamePool[j]
    .Count - 1 do
  begin
    Form3.clabelcompilations.items.add(thecompilationnames.compnamegroup[i]
      .LabelNamePool[j].Compilation[t].Text);
  end;
end;

procedure refreshcompgrouplabels(i: integer);
var
  t: integer;
begin
  Form3.clabellist.Clear;
  for t := 0 to thecompilationnames.compnamegroup[i].Count - 1 do
  begin
    Form3.clabellist.items.add(thecompilationnames.compnamegroup[i]
      .LabelNamePool[t].reclabel);
  end;
end;

procedure refreshcompilationnames;
var
  t: integer;
begin
  Form3.cgenrelist.Clear;
  for t := 0 to thecompilationnames.Count - 1 do
  begin
    Form3.cgenrelist.items.add(thecompilationnames.compnamegroup[t].genre);
  end;
end;

procedure TForm3.Button140Click(Sender: TObject);
var
  flabel: string;
  fmediatp: string;
  lastdate: string;
  forcedlabel: IXMLRecordLabelType;

  cnt, t: integer;
  tempdate, curdate: TDateTime;
  u: integer;
begin
  form8.Show;
  flabel := '';
  fmediatp := '';
  if forcelabel.Checked = True then
    flabel := forcelabellist.Text;
  if fmedia.Checked = True then
    fmediatp := fmediatype.Text;

  if flabel <> '' then
  begin
    forcedlabel := FindRecordLabel(flabel, predefrecordlabels);
    curdate := strtodate(forcedlabel.foundeddate);
    curdate := incday(curdate, 1 + random(15));
    for u := 0 to predefreleases.Count - 1 do
    begin
      tempdate := strtodate(predefreleases.Release[u].ReleaseDate);
      if (tempdate > curdate) and
        (predefreleases.Release[u].RecordLabel = forcedlabel.Name) then
      begin
        curdate := tempdate;
        debug('Increased resume date to ' + datetostr(curdate));
      end;

    end;

  end;

  // therelease := predefreleases.Add;
  cnt := StrToInt(Inputbox('Enter count', 'Number of releases to make', '1'));
  for t := 1 to cnt do
  begin
    therelease := DefaultReleaseGenerator_GenerateAlbum(predefartists, flabel,
      fmediatp, '', predefsongs, predefreleases, predefrecordlabels, True, '');
    curdate := incday(curdate, 7 + random(35));
    debug('Generated ' + GetReleaseTitle(therelease,
      predefrecordlabels, False));

  end;
  updatepredefsongs;
  RefreshReleases;
end;

function GetCNamePool(RecordLabel: string): IXMLLabelNamePoolType;
var
  j, t: integer;
begin
  Result := nil;
  for t := 0 to thecompilationnames.Count - 1 do
  begin
    for j := 0 to thecompilationnames.compnamegroup[t].Count - 1 do
    begin
      if thecompilationnames.compnamegroup[t].LabelNamePool[j].reclabel = RecordLabel
      then
      begin
        Result := thecompilationnames.compnamegroup[t].LabelNamePool[j];
        exit;
      end;
    end;
  end;
end;

function GetCNameGroup(genre: string): IXMLCompNameGroupType;
var
  t: integer;
begin
  Result := nil;
  for t := 0 to thecompilationnames.Count - 1 do
  begin
    if genre = thecompilationnames.compnamegroup[t].genre then
    begin
      Result := thecompilationnames.compnamegroup[t];
      exit;
    end;
  end;
end;

procedure TForm3.Button141Click(Sender: TObject);
var
  compnamegrp: IXMLCompNameGroupType;
  i, j: integer;
begin
  // thecompilationnames.Clear;
  for i := 0 to GenreData.Count - 1 do
  begin
    for j := 0 to GenreData.genre[i].Count - 1 do
    begin
      if doescompnamegrpexist(GenreData.genre[i].Name + ' / ' + GenreData.genre
        [i].subgenre[j].Name) = False then
      begin
        debug('Adding ' + GenreData.genre[i].Name + ' / ' + GenreData.genre[i]
          .subgenre[j].Name + ', does not exist!');
        compnamegrp := thecompilationnames.add;
        compnamegrp.genre := GenreData.genre[i].Name + ' / ' + GenreData.genre
          [i].subgenre[j].Name;
      end
      else
      begin
        debug('Skipping ' + GenreData.genre[i].Name + ' / ' + GenreData.genre[i]
          .subgenre[j].Name + ', exists!');
      end;
    end;
  end;
  refreshcompilationnames;
end;

procedure TForm3.Button142Click(Sender: TObject);
var
  t: integer;
  namegrp: IXMLCompNameGroupType;
  namepool: IXMLLabelNamePoolType;
begin
  form8.Show;
  for t := 0 to predefrecordlabels.Count - 1 do
  begin
    namegrp := GetCNameGroup(predefrecordlabels.RecordLabel[t].ReleasesMainGenre
      + ' / ' + predefrecordlabels.RecordLabel[t].ReleasesSubGenre);
    if namegrp <> nil then
    begin

      namepool := GetCNamePool(predefrecordlabels.RecordLabel[t].Name);
      if namepool = nil then
      begin
        namepool := namegrp.add;
        namepool.reclabel := predefrecordlabels.RecordLabel[t].Name;
        debug('Added label: ' + namepool.reclabel);
      end;

    end;
  end;

end;

procedure TForm3.cgenrelistClick(Sender: TObject);
begin
  if cgenrelist.ItemIndex <> -1 then
  begin
    refreshcompgrouplabels(cgenrelist.ItemIndex);
  end;

end;

procedure TForm3.clabellistClick(Sender: TObject);
begin
  if clabellist.ItemIndex <> -1 then
  begin
    thegrp := thecompilationnames.compnamegroup[cgenrelist.ItemIndex]
      .LabelNamePool[clabellist.ItemIndex];
    refreshcompgrouplabelcompnames(cgenrelist.ItemIndex, clabellist.ItemIndex);
  end;

end;

procedure TForm3.Button143Click(Sender: TObject);
begin
  thecompname := thegrp.add;
  thecompname.Vol_format := '%number%';
  thecompname.Labelsamplerflag := False;
  thecompname.Oneshotcomp := False;
  thecompname.Minimum_tracks := 0;
  thecompname.Maximum_tracks := 0;
  thecompname.Allowexclusives := False;
  thecompname.Max_exclusives := -1;

  thecompname.Text := '<New compilation>';
  refreshcompgrouplabelcompnames(cgenrelist.ItemIndex, clabellist.ItemIndex);

end;

procedure TForm3.Edit13KeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  thecompname.Text := Edit13.Text;
  clabelcompilations.items[clabelcompilations.ItemIndex] := Edit13.Text;

end;

procedure TForm3.Edit14KeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  thecompname.Vol_format := Edit14.Text;
end;

procedure TForm3.clabelcompilationsClick(Sender: TObject);
var
  thepattern: string;
  fileind, existtest: integer;
begin
  if clabelcompilations.ItemIndex <> -1 then
  begin
    thecompname := thegrp.Compilation[clabelcompilations.ItemIndex];
    Edit13.Text := thecompname.Text;
    Edit14.Text := thecompname.Vol_format;
    volfmt.Text := thecompname.Cover_filepattern;
    labelsampler.Checked := thecompname.Labelsamplerflag;
    oneshot.Checked := thecompname.Oneshotcomp;
    mintrackcnt.Text := IntToStr(thecompname.Minimum_tracks);
    maxtrackcnt.Text := IntToStr(thecompname.Maximum_tracks);
    exclusivetrks.Checked := thecompname.Allowexclusives;
    maxexclusives.Text := IntToStr(thecompname.Max_exclusives);

    if thecompname.Cover_image <> '' then
    begin
      LoadImageFromVFS('GFX\CoverImages\Compilations\' +
        thecompname.Cover_image, compnamescoverimg.picture);
      // compnamescoverimg.Picture.LoadFromFile(
      // gamepath + '\data\GFX\CoverImages\Compilations\' + thecompname.Cover_image)
    end
    else
      compnamescoverimg.picture.Assign(nil);
    preview_volume := 1;
    preview_max := 0;
    preview_volume := 1;
    existtest := 1;
    if thecompname.Cover_filepattern <> '' then
    begin
      fileind := 0;
      fileind := vfs_get_file_index(globalgfx, 'GFX\CoverImages\Compilations\' +
        format(thecompname.Cover_filepattern, [existtest]));
      if fileind = -1 then
      begin
        debug('for fucks sake, can''t find the first file yo');
        exit;
      end;
      thepattern := thecompname.Cover_filepattern;
      thepattern := stringreplace(thepattern, '%d', '*', [rfReplaceAll]);
     (* while matchesmask(globalgfx.files[fileind].filename,
        'GFX\CoverImages\Compilations\' + thepattern) do
      begin
        debug('matching to : ' + globalgfx.files[fileind].filename);
        Inc(preview_max);
        Inc(existtest);
        Inc(fileind);
      end; *)
      debug('Found ' + IntToStr(preview_max) + ' volume images.');
      preview_back.Enabled := True;
      preview_forward.Enabled := True;
    end
    else
    begin
      debug('Compilation only uses one cover image.');
      preview_back.Enabled := False;
      preview_forward.Enabled := False;
    end;
    coverimagesavail.Caption := IntToStr(preview_max);
  end;

end;

procedure TForm3.Button145Click(Sender: TObject);
var
  flabel: string;
  fmediatp: string;
  cnt, t: integer;
begin
  form8.Show;
  flabel := '';
  fmediatp := '';
  if forcelabel.Checked = True then
    flabel := forcelabellist.Text;
  if fmedia.Checked = True then
    fmediatp := fmediatype.Text;

  // therelease := predefreleases.Add;
  cnt := StrToInt(Inputbox('Enter count', 'Number of releases to make', '1'));
  for t := 1 to cnt do
  begin
    therelease := DefaultReleaseGenerator_GenerateCompilation(predefartists,
      flabel, fmediatp, predefsongs, predefreleases, predefrecordlabels);
  end;
  updatepredefsongs;
  RefreshReleases;
end;

procedure TForm3.Button152Click(Sender: TObject);
begin
  form8.Caption := 'Compile Progress';
  form8.Show;
  CompileData;
  LoadData;
end;

procedure TForm3.namegrplistClick(Sender: TObject);
begin
  thenamegrp := namegen.group[namegrplist.ItemIndex];
  UpdateGroupContents(namegrplist.ItemIndex);
end;

procedure TForm3.Button150Click(Sender: TObject);
begin
  thenamegrp := namegen.add;
  thenamegrp.lang_id := '<New Lang ID>';
  UpdateNameDataBase;
end;

procedure TForm3.namegenderClick(Sender: TObject);
begin
  thenamegrp.gender := namegender.Text;
  UpdateNameDataBaseItem;
end;

procedure TForm3.nametypeClick(Sender: TObject);
begin
  thenamegrp.Type_ := nametype.Text;
  UpdateNameDataBaseItem;
end;

procedure TForm3.lang_idKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  thenamegrp.lang_id := lang_id.Text;
  UpdateNameDataBaseItem;
end;

procedure TForm3.Button151Click(Sender: TObject);
var
  t: integer;
begin
  form10.Memo1.Clear;
  form10.showmodal;
  if form10.ModalResult = mrOk then
  begin
    for t := 0 to form10.Memo1.Lines.Count - 1 do
    begin
      if form10.Memo1.Lines[t] <> '' then
        thenamegrp.add(form10.Memo1.Lines[t]);
    end;
    UpdateGroupContents(namegrplist.ItemIndex);
  end;
end;

procedure TForm3.Button148Click(Sender: TObject);
var
  X: string;
begin
  X := Inputbox('Enter name', 'Enter name to add:', '');

  thenamegrp.add(X);
  UpdateGroupContents(namegrplist.ItemIndex);
end;

procedure TForm3.Button149Click(Sender: TObject);
begin
  thenamegrp.Delete(namegrpdata.ItemIndex);
  UpdateGroupContents(namegrplist.ItemIndex);
end;

procedure TForm3.cdataosplatformfilterClick(Sender: TObject);
begin
  thegearitem.computerdata.OperatingSystem.Platform :=
    cdataosplatformfilter.Text;
end;

procedure TForm3.cdataOSClick(Sender: TObject);
begin
  thegearitem.computerdata.OperatingSystem.Text := cdataOS.Text;
end;

procedure TForm3.softwarelistClick(Sender: TObject);
begin
  thesoftwareitem := thesoftware.SoftwareItem[softwarelist.ItemIndex];
  SoftwareManufact.ItemIndex := SoftwareManufact.items.IndexOf
    (thesoftwareitem.Manufacturer);
  swdiarylist.ItemIndex := swdiarylist.items.IndexOf
    (thesoftwareitem.PurchaseDiaryAction);
  swdiarylistClick(nil);
  ProgramName.Text := thesoftwareitem.Name;
  SWCategory.ItemIndex := SWCategory.items.IndexOf
    (thesoftwareitem.Categorization.MainCategory + ' / ' +
    thesoftwareitem.Categorization.Subcategory);
  swprice.Text := IntToStr(thesoftwareitem.Price);
  swplatform.ItemIndex := swplatform.items.IndexOf(thesoftwareitem.Platform);
  swdiskspace.Text := IntToStr(thesoftwareitem.DiskSpaceRequired);
  swdescription.Text := thesoftwareitem.ProductDescription;
  swdiarylist.ItemIndex := swdiarylist.items.IndexOf
    (thesoftwareitem.PurchaseDiaryAction);
  releaseyear.Text := IntToStr(thesoftwareitem.releaseyear);
  swmulticpu.Checked := thesoftwareitem.MultiThreadingSupport;
  flag_sequencersw.Checked := thesoftwareitem.SoftwareFlags.Sequencer;
  flag_os.Checked := thesoftwareitem.SoftwareFlags.OperatingSystem;
  flag_tracker.Checked := thesoftwareitem.SoftwareFlags.Tracker;
  flag_modulartracker.Checked := thesoftwareitem.SoftwareFlags.ModularTracker;
  flag_waveeditor.Checked := thesoftwareitem.SoftwareFlags.WaveEditor;
  flag_vsteffect.Checked := thesoftwareitem.SoftwareFlags.VSTEffect;
  flag_vstinstrument.Checked := thesoftwareitem.SoftwareFlags.VSTInstrument;
end;

procedure TForm3.Button120Click(Sender: TObject);
var
  str: string;
begin
  str := Inputbox('Input', 'Enter name for new manufacturer', '');
  theequipmentcategories.hardwaremanufacturers.add(str);
  EQDB_UpdateManufacturerList;

end;

procedure TForm3.Button121Click(Sender: TObject);
begin
  theequipmentcategories.hardwaremanufacturers.Delete(manufacturlist.ItemIndex);
  EQDB_UpdateManufacturerList;
end;

procedure TForm3.Button146Click(Sender: TObject);
begin
  thesoftwareitem := thesoftware.add;
  thesoftwareitem.Name := 'New software';
  thesoftwareitem.DiskSpaceRequired := 0;
  thesoftwareitem.MultiThreadingSupport := False;
  thesoftwareitem.Price := 0;
  thesoftwareitem.releaseyear := -1;

  thesoftwareitem.SoftwareFlags.Sequencer := False;
  thesoftwareitem.SoftwareFlags.OperatingSystem := False;
  thesoftwareitem.SoftwareFlags.WaveEditor := False;
  thesoftwareitem.SoftwareFlags.Tracker := False;
  thesoftwareitem.SoftwareFlags.ModularTracker := False;
  thesoftwareitem.SoftwareFlags.VSTEffect := False;
  thesoftwareitem.SoftwareFlags.VSTInstrument := False;
  SWDB_UpdateMainList;
end;

procedure TForm3.SWCategoryClick(Sender: TObject);
begin
  thesoftwareitem.Categorization.MainCategory :=
    ReturnFirstStringFromPath(SWCategory.Text);
  thesoftwareitem.Categorization.Subcategory :=
    ReturnSecondStringFromPath(SWCategory.Text);
end;

procedure UpdateSelectedSoftwareItem;
begin
  Form3.softwarelist.items[Form3.softwarelist.ItemIndex] :=
    thesoftwareitem.Manufacturer + ' ' + thesoftwareitem.Name;
end;

procedure TForm3.SoftwareManufactClick(Sender: TObject);
begin
  thesoftwareitem.Manufacturer := SoftwareManufact.Text;
  UpdateSelectedSoftwareItem;
end;

procedure TForm3.swpriceKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  if swprice.Text <> '' then
    thesoftwareitem.Price := StrToInt(swprice.Text);
end;

procedure TForm3.swplatformClick(Sender: TObject);
begin
  thesoftwareitem.Platform := swplatform.Text;
end;

procedure TForm3.swmulticpuClick(Sender: TObject);
begin
  thesoftwareitem.MultiThreadingSupport := swmulticpu.Checked;
end;

procedure TForm3.swdiskspaceKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  if swdiskspace.Text <> '' then
    thesoftwareitem.DiskSpaceRequired := StrToInt(swdiskspace.Text);
end;

procedure TForm3.ProgramNameKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  thesoftwareitem.Name := ProgramName.Text;
  UpdateSelectedSoftwareItem;
end;

procedure TForm3.flag_sequencerswClick(Sender: TObject);
begin
  thesoftwareitem.SoftwareFlags.Sequencer := flag_sequencersw.Checked;
end;

procedure TForm3.flag_osClick(Sender: TObject);
begin
  thesoftwareitem.SoftwareFlags.OperatingSystem := flag_os.Checked;
end;

procedure TForm3.flag_waveeditorClick(Sender: TObject);
begin
  thesoftwareitem.SoftwareFlags.WaveEditor := flag_waveeditor.Checked;
end;

procedure TForm3.flag_trackerClick(Sender: TObject);
begin
  thesoftwareitem.SoftwareFlags.Tracker := flag_tracker.Checked;
end;

procedure TForm3.flag_modulartrackerClick(Sender: TObject);
begin
  thesoftwareitem.SoftwareFlags.ModularTracker := flag_modulartracker.Checked;
end;

procedure TForm3.flag_vsteffectClick(Sender: TObject);
begin
  thesoftwareitem.SoftwareFlags.VSTEffect := flag_vsteffect.Checked;
end;

procedure TForm3.flag_vstinstrumentClick(Sender: TObject);
begin
  thesoftwareitem.SoftwareFlags.VSTInstrument := flag_vstinstrument.Checked;
end;

procedure TForm3.swdiarylistClick(Sender: TObject);
begin
  thesoftwareitem.PurchaseDiaryAction := swdiarylist.Text;
  swdiaryprev.Caption := diaryactioncreatetext_purchasesoftware(thesoftwareitem,
    swdiarylist.Text);

end;

procedure TForm3.swdescriptionKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  thesoftwareitem.ProductDescription := swdescription.Text;
end;

procedure TForm3.Button153Click(Sender: TObject);
begin
  thenamegrp.Clear;
  UpdateGroupContents(namegrplist.ItemIndex);
end;

procedure TForm3.usesongnamegenClick(Sender: TObject);
begin
  theband.UseCustomNames := usesongnamegen.Checked;
end;

procedure TForm3.sgenlistClick(Sender: TObject);
begin
  theband.SongNameGeneratorID := sgenlist.Text;
end;

procedure TForm3.releaseyearKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  if releaseyear.Text <> '' then
  begin
    thesoftwareitem.releaseyear := StrToInt(releaseyear.Text);
  end;

end;

procedure TForm3.bandcashKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  if bandcash.Text <> '' then
    theband.cash := StrToInt64(bandcash.Text);
end;

procedure TForm3.artistfilterClick(Sender: TObject);
begin
  UpdatePreDefBands;
end;

procedure TForm3.artistfilterflagClick(Sender: TObject);
begin
  artistfilter.Enabled := artistfilterflag.Checked;
  UpdatePreDefBands;
end;

procedure DetermineMediaTypes(input: string);
var
  X, Y: integer;
var
  lst: TStrings;
begin
  lst := TStringList.Create;
  lst.CommaText := input;
  Form3.digitformatslist.Visible := False;
  Form3.digitalformatslabel.Visible := False;
  Form3.availlbl.Visible := False;
  Form3.add_digifmt.Visible := False;
  Form3.digiformatslist.Visible := False;
  Form3.digitformatslbl.Visible := False;

  for X := 0 to Form3.mediatypessale.items.Count - 1 do
  begin
    Form3.mediatypessale.Checked[X] := False;
    for Y := 0 to lst.Count - 1 do
    begin
      if lst[Y] = Form3.mediatypessale.items[X] then
      begin
        // show digital related stuff
        if lst[Y] = 'Digital' then
        begin
          Form3.digitformatslist.Visible := True;
          Form3.digitalformatslabel.Visible := True;
          Form3.availlbl.Visible := True;
          Form3.add_digifmt.Visible := True;
          Form3.digiformatslist.Visible := True;
          Form3.digitformatslbl.Visible := True;

        end;
        Form3.mediatypessale.Checked[X] := True;
      end;
    end;
  end;
end;

procedure UpdateSampleLibs;
var
  t: integer;
begin
  Form3.soundlibrarylist.Clear;
  for t := 0 to samplelibs.Count - 1 do
  begin
    Form3.soundlibrarylist.items.add(samplelibs.SLibraryItem[t].Manufacturer +
      ' ' + samplelibs.SLibraryItem[t].Name);
  end;
end;

procedure refreshfounders;
var
  t: integer;
begin
  Form3.shopfounders.Clear;
  for t := 0 to selectedmusicstore.founders.Count - 1 do
  begin
    Form3.shopfounders.items.add(selectedmusicstore.founders.Person[t]);
  end;

end;

procedure refreshdigiformats;
var
  t: integer;
begin
  Form3.digitformatslist.Clear;
  for t := 0 to selectedmusicstore.DigitalFormats.Count - 1 do
  begin
    Form3.digitformatslist.items.add
      (selectedmusicstore.DigitalFormats.format[t].Text);
  end;

end;

procedure CheckIDS;
begin

  if Form3.worldeventmsg.ItemIndex <> -1 then
    Form3.wemsgok.Caption := 'id=OK'
  else
    Form3.wemsgok.Caption := 'id=ERR';
  if Form3.receiptmsg.ItemIndex <> -1 then
    Form3.orderisok.Caption := 'id=OK'
  else
    Form3.orderisok.Caption := 'id=ERR';
  if Form3.newslettermsg.ItemIndex <> -1 then
    Form3.newsisok.Caption := 'id=OK'
  else
    Form3.newsisok.Caption := 'id=ERR';

end;

procedure UpdateDigiformatsList;
var
  t: integer;
begin
  Form3.digiformatslist.Clear;
  for t := 0 to releasetypes.releaseformat[2].DigitalFormatData.Count - 1 do
  begin
    Form3.digiformatslist.items.add(releasetypes.releaseformat[2]
      .DigitalFormatData.Extension[t].Name);
  end;
end;

procedure TForm3.musicshoplistClick(Sender: TObject);

begin
  if musicshoplist.ItemIndex = -1 then
    exit;
  selectedmusicstore := musicshopdata.Store[musicshoplist.ItemIndex];

  ListTextDBData(gameworldevents, worldeventmsg.items);
  ListTextDBData(gamemailtext, receiptmsg.items);
  ListTextDBData(gamemailtext, newslettermsg.items);

  worldeventmsg.ItemIndex := worldeventmsg.items.IndexOf
    (selectedmusicstore.MSG_Established);
  receiptmsg.ItemIndex := receiptmsg.items.IndexOf
    (selectedmusicstore.MSG_OrderReceipt);
  newslettermsg.ItemIndex := newslettermsg.items.IndexOf
    (selectedmusicstore.MSG_NewsLetter);
  if selectedmusicstore.MSG_Established = '' then
  begin
    debug('NULL!');
    worldeventmsg.ItemIndex := -1;
    worldeventmsg.Text := '';
  end;
  if selectedmusicstore.MSG_OrderReceipt = '' then
  begin
    receiptmsg.ItemIndex := -1;
    receiptmsg.Text := '';
  end;
  if selectedmusicstore.MSG_NewsLetter = '' then
  begin
    newslettermsg.ItemIndex := -1;
    newslettermsg.Text := '';
  end;

  maxshiptime.Text := IntToStr(selectedmusicstore.MaxShippingDays);
  shippingcost.Text := floattostr(selectedmusicstore.PhysicalCopyShippingCost);

  datefounded.Text := selectedmusicstore.Established;
  pricemod.Text := floattostr(selectedmusicstore.PhysicalCopyPriceMod);
  refreshdigiformats;
  refreshfounders;
  UpdateDigiformatsList;
  storename.Text := selectedmusicstore.Name;
  DetermineMediaTypes(selectedmusicstore.mediatype);
  if selectedmusicstore.allowallgenres = False then
    restrictgenres.Checked := True;

  if selectedmusicstore.allowallgenres = True then
    allowallgenres.Checked := True;
  aboutus.Text := stringreplace(selectedmusicstore.aboutus, #10, #13#10,
    [rfReplaceAll]);
  UpdateGLists;
  UpdateGenresAvailable;
  CheckIDS;
end;

procedure ComboBoxSetIndex(lookup: string; combobox: TComboBox);
begin
  combobox.ItemIndex := combobox.items.IndexOf(lookup);
end;

procedure updateselectedfolder;
begin
  Form3.libfolders.items[Form3.libfolders.ItemIndex] := thesamplefolder.Text +
    ' (' + thesamplefolder.Foldername + ')';
end;

procedure UpdateAdditionalFolders;
var
  t: integer;
begin

  Form3.ad_folderlist.Clear;
  for t := 0 to thesamplelib.AdditionalFiles.Count - 1 do
  begin
    Form3.ad_folderlist.items.add
      (thesamplelib.AdditionalFiles.DataFolder[t].Name);
  end;

end;

procedure UpdateFolders;
var
  t: integer;
begin
  Form3.libfolders.Clear;

  for t := 0 to thesamplelib.LibraryContent.Count - 1 do
  begin
    Form3.libfolders.items.add(thesamplelib.LibraryContent.Content[t].Text +
      ' (' + thesamplelib.LibraryContent.Content[t].Foldername + ')');
  end;
end;

procedure TForm3.soundlibrarylistClick(Sender: TObject);
begin
  if soundlibrarylist.ItemIndex = -1 then
    exit;
  thesamplelib := samplelibs.SLibraryItem[soundlibrarylist.ItemIndex];
  libprice.Text := IntToStr(thesamplelib.Price);
  libreleaseyear.Text := IntToStr(thesamplelib.releaseyear);
  libname.Text := thesamplelib.Name;
  libdiskspace.Text := IntToStr(thesamplelib.DiskSpaceRequired);
  ComboBoxSetIndex(thesamplelib.Manufacturer, libmanufacturer);
  ComboBoxSetIndex(thesamplelib.Categorization.MainCategory + ' / ' +
    thesamplelib.Categorization.Subcategory, libcategory);
  ComboBoxSetIndex(thesamplelib.PurchaseDiaryAction, slibaction);
  samplelibdesc.Text := thesamplelib.ProductDescription;
  ComboBoxSetIndex(thesamplelib.DiscFormat, slibformat);
  disccnt.Text := IntToStr(thesamplelib.numdiscs);
  libflags_loops.Checked := thesamplelib.ContentFlags.Loops;
  libflags_oneshots.Checked := thesamplelib.ContentFlags.OneShots;
  libflags_ckits.Checked := thesamplelib.ContentFlags.ConstructionKits;
  libflags_multisamples.Checked := thesamplelib.ContentFlags.Multisamples;
  slibactionClick(nil);
  UpdateFolders;
  UpdateAdditionalFolders;
end;

procedure TForm3.slibactionClick(Sender: TObject);
begin
  thesamplelib.PurchaseDiaryAction := slibaction.Text;
  sldiaryprev.Caption := diaryactioncreatetext_purchasesamplelib(thesamplelib,
    slibaction.Text);
end;

procedure TForm3.libmanufacturerClick(Sender: TObject);
begin
  thesamplelib.Manufacturer := libmanufacturer.Text;
  EQDB_UpdateSelectedLibrary;

end;

procedure TForm3.libnameKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  thesamplelib.Name := libname.Text;
  EQDB_UpdateSelectedLibrary;
end;

procedure TForm3.libcategoryClick(Sender: TObject);
begin
  thesamplelib.Categorization.MainCategory :=
    ReturnFirstStringFromPath(libcategory.Text);
  thesamplelib.Categorization.Subcategory := ReturnSecondStringFromPath
    (libcategory.Text);
end;

procedure TForm3.libpriceKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  if libprice.Text <> '' then
    thesamplelib.Price := StrToInt(libprice.Text);
end;

procedure TForm3.slibformatClick(Sender: TObject);
begin
  thesamplelib.DiscFormat := slibformat.Text;
end;

procedure TForm3.libreleaseyearKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  if libreleaseyear.Text <> '' then
  begin
    thesamplelib.releaseyear := StrToInt(libreleaseyear.Text);
  end;
end;

procedure TForm3.libdiskspaceKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  if libdiskspace.Text <> '' then
    thesamplelib.DiskSpaceRequired := StrToInt64(libdiskspace.Text);

end;

procedure TForm3.samplelibdescKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  thesamplelib.ProductDescription := samplelibdesc.Text;
end;

procedure TForm3.Button159Click(Sender: TObject);
begin
  thesamplelib := samplelibs.add;

  thesamplelib.Name := '<New samplelib>';
  thesamplelib.DiskSpaceRequired := 0;
  thesamplelib.Price := 0;
  thesamplelib.releaseyear := 0;
  thesamplelib.numdiscs := 0;
  thesamplelib.ContentFlags.Loops := False;
  thesamplelib.ContentFlags.OneShots := False;
  thesamplelib.ContentFlags.ConstructionKits := False;
  thesamplelib.ContentFlags.Multisamples := False;
  UpdateSampleLibs;

end;

procedure TForm3.Button160Click(Sender: TObject);
begin
  if soundlibrarylist.ItemIndex <> -1 then
    samplelibs.Delete(soundlibrarylist.ItemIndex);
  UpdateSampleLibs;

end;

procedure TForm3.libfoldersClick(Sender: TObject);
begin
  if libfolders.ItemIndex = -1 then
    exit;
  thesamplefolder := thesamplelib.LibraryContent.Content[libfolders.ItemIndex];
  folddesc.Text := thesamplefolder.Text;
  ComboBoxSetIndex(thesamplefolder.Content_type, foldtype);
  fntempl.Text := thesamplefolder.Filenameformat;
  foldcnt.Text := IntToStr(thesamplefolder.Count);
  sizeperloop.Text := IntToStr(thesamplefolder.sizeperloop);
  foldbpm.Text := IntToStr(thesamplefolder.Loop_bpm);
  foldname.Text := thesamplefolder.Foldername;
  applyvariance.Checked := thesamplefolder.applyvariance;
  ComboBoxSetIndex(thesamplefolder.variancetype, variancetype);
end;

procedure TForm3.folddescKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  thesamplefolder.Text := folddesc.Text;
  updateselectedfolder;
end;

procedure TForm3.foldbpmKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  if foldbpm.Text <> '' then
    thesamplefolder.Loop_bpm := StrToInt(foldbpm.Text);
end;

procedure TForm3.foldcntKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  if foldcnt.Text <> '' then
    thesamplefolder.Count := StrToInt(foldcnt.Text);
end;

procedure TForm3.foldtypeClick(Sender: TObject);
begin
  thesamplefolder.Content_type := foldtype.Text;
end;

procedure TForm3.fntemplKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  thesamplefolder.Filenameformat := fntempl.Text;
end;

procedure TForm3.foldnameKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  thesamplefolder.Foldername := foldname.Text;
  updateselectedfolder;
end;

procedure TForm3.Button161Click(Sender: TObject);
begin
  thesamplefolder := thesamplelib.LibraryContent.add;
  thesamplefolder.Text := 'New folder';
  thesamplefolder.Foldername := 'new_folder';
  thesamplefolder.Count := 0;
  thesamplefolder.sizeperloop := 0;
  thesamplefolder.applyvariance := False;
  thesamplefolder.Loop_bpm := 0;
  UpdateFolders;
end;

procedure TForm3.Button162Click(Sender: TObject);
begin
  thesamplelib.LibraryContent.Delete(libfolders.ItemIndex);
  UpdateFolders;
end;

procedure TForm3.sizeperloopKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  if sizeperloop.Text <> '' then
    thesamplefolder.sizeperloop := StrToInt(sizeperloop.Text);
end;

procedure TForm3.Button163Click(Sender: TObject);
var
  X, t: integer;
var
  currentfolder, total: int64;
begin
  total := 0;

  for t := 0 to thesamplelib.FileSystem.Count - 1 do
  begin
    currentfolder := 0;
    for X := 0 to thesamplelib.FileSystem.folder[t].Count - 1 do
    begin
      currentfolder := int64(currentfolder + thesamplelib.FileSystem.folder[t]
        .File_[X].Size);
    end;

    total := total + currentfolder;
    // showmessage('folder '+inttostr(t)+' size: '+IntToStr(currentfolder));
  end;
  libdiskspace.Text := IntToStr(total);
  thesamplelib.DiskSpaceRequired := StrToInt64(libdiskspace.Text);
end;

procedure TForm3.libdiskspaceChange(Sender: TObject);
begin
  if libdiskspace.Text <> '' then
    totalsizemb.Caption := format('%0.2f mb',
      [StrToInt64(libdiskspace.Text) / 1024768]);
end;

procedure TForm3.libflags_loopsClick(Sender: TObject);
begin
  thesamplelib.ContentFlags.Loops := libflags_loops.Checked;
end;

procedure TForm3.libflags_oneshotsClick(Sender: TObject);
begin
  thesamplelib.ContentFlags.OneShots := libflags_oneshots.Checked;

end;

procedure TForm3.libflags_multisamplesClick(Sender: TObject);
begin
  thesamplelib.ContentFlags.Multisamples := libflags_multisamples.Checked;
end;

procedure TForm3.Button164Click(Sender: TObject);
begin

  refreshfoldercontents;
  form26.showmodal;
  Button163Click(nil);
end;

procedure TForm3.applyvarianceClick(Sender: TObject);
begin
  thesamplefolder.applyvariance := applyvariance.Checked;
  variancetype.Enabled := thesamplefolder.applyvariance;
end;

procedure TForm3.variancetypeClick(Sender: TObject);
begin
  thesamplefolder.variancetype := variancetype.Text;
end;

function GetFolder(Name: string): IXMLContentType;
var
  t: integer;
begin
  Result := nil;
  for t := 0 to thesamplelib.LibraryContent.Count - 1 do
  begin
    if thesamplelib.LibraryContent.Content[t].Foldername = Name then
    begin
      Result := thesamplelib.LibraryContent.Content[t];
      exit;
    end;
  end;
end;

procedure TForm3.Button165Click(Sender: TObject);
var
  selfolder: IXMLContentType;
  seladfolder: IXMLDataFolderType;
  throw, s, g: integer;
  thefolder: IXMLFolderType;
  thefile: IXMLFileType;
  foldersize, Size: int64;
  thefilename: string;
  t: TListItem;
begin
  Size := 0;
  form8.Show;
  form8.Memo1.Clear;
  thesamplelib.FileSystem.Clear;
  // First we build the additional files
  for s := 0 to thesamplelib.AdditionalFiles.Count - 1 do
  begin
    seladfolder := thesamplelib.AdditionalFiles.DataFolder[s];
    thefolder := thesamplelib.FileSystem.add;
    thefolder.Name := seladfolder.Name;
    foldersize := 0;
    for g := 0 to seladfolder.Count - 1 do
    begin
      thefile := thefolder.add;
      thefile.Text := seladfolder.File_[g].Text;
      thefile.Size := seladfolder.File_[g].Size;
      Size := Size + thefile.Size;
      foldersize := foldersize + thefile.Size;
    end;
    debug(format('Folder "' + thefolder.Name + '" size: %s (%d bytes)',
      [fmtfilesize(foldersize), foldersize]));

  end;

  // Then we build the content
  for s := 0 to thesamplelib.LibraryContent.Count - 1 do
  begin
    selfolder := GetFolder(thesamplelib.LibraryContent.Content[s].Foldername);

    thefolder := thesamplelib.FileSystem.add;
    thefolder.Name := selfolder.Foldername;
    foldersize := 0;
    if selfolder <> nil then
    begin
      for g := 0 to selfolder.Count - 1 do
      begin
        thefilename := selfolder.Filenameformat;
        thefilename := stringreplace(thefilename, '%num%',
          format('%0.3d', [g + 1]), [rfReplaceAll]);
        thefilename := stringreplace(thefilename, '%num2d',
          format('%0.2d', [g + 1]), [rfReplaceAll]);
        thefilename := stringreplace(thefilename, '%bpm%',
          IntToStr(selfolder.Loop_bpm), [rfReplaceAll]);
        thefile := thefolder.add;
        thefile.Text := thefilename;
        thefile.Size := selfolder.sizeperloop;

        if selfolder.applyvariance = False then
        begin
          thefile.Size := thefile.Size + random(2048);
        end
        else if selfolder.applyvariance = True then
        begin

          (*

            random_filesizes
            random_filesizes_2
            random_filesizes_3
            multiply_basesize
            small_variance
            medium_variance
            huge_variance

          *)

          if selfolder.variancetype = 'random_filesizes' then
          begin
            thefile.Size := selfolder.sizeperloop + random(1024000);
          end
          else if selfolder.variancetype = 'random_filesizes_2' then
          begin
            thefile.Size := selfolder.sizeperloop + random(273842);
          end
          else if selfolder.variancetype = 'random_filesizes_3' then
          begin
            thefile.Size := selfolder.sizeperloop - random(111842);
          end
          else if selfolder.variancetype = 'tiny_variance' then
          begin
            thefile.Size := selfolder.sizeperloop + random(17842);
          end
          else if selfolder.variancetype = 'small_variance' then
          begin
            thefile.Size := selfolder.sizeperloop + random(71842);
          end
          else if selfolder.variancetype = 'medium_variance' then
          begin
            thefile.Size := selfolder.sizeperloop + random(641842);
          end
          else if selfolder.variancetype = 'medium_variance_2' then
          begin
            thefile.Size := selfolder.sizeperloop + random(981347);
          end
          else if selfolder.variancetype = 'huge_variance' then
          begin
            thefile.Size := selfolder.sizeperloop + random(1841842);
          end
          else if selfolder.variancetype = 'long_vocals' then
          begin
            thefile.Size := selfolder.sizeperloop + random(21241842);
          end
          else if selfolder.variancetype = 'multiply_basesize' then
          begin
            throw := random(80);
            if throw < 40 then
              thefile.Size := selfolder.sizeperloop * 2;

            if throw = 45 then
              thefile.Size := selfolder.sizeperloop * 4;
            thefile.Size := thefile.Size + random(4096);
          end;

        end;
        Size := int64(Size + thefile.Size);
        foldersize := foldersize + thefile.Size;
      end;

    end;
    debug(format('Folder "' + selfolder.Foldername + '" size: %s (%d bytes)',
      [fmtfilesize(foldersize), foldersize]));

  end;
  debug('All done!');
  debug(format('Total filesystem size: %s (%d bytes)',
    [fmtfilesize(Size), Size]));

  Button163Click(nil);
end;

procedure UpdateADFolderContents;
var
  t: integer;
begin
  Form3.ad_filelist.Clear;
  for t := 0 to theadfolder.Count - 1 do
  begin
    Form3.ad_filelist.items.add(theadfolder.File_[t].Text + ' (' +
      IntToStr(theadfolder.File_[t].Size) + ' bytes)');
  end;

end;

procedure TForm3.ad_folderlistClick(Sender: TObject);
begin
  if ad_folderlist.ItemIndex = -1 then
    exit;
  theadfolder := thesamplelib.AdditionalFiles.DataFolder
    [ad_folderlist.ItemIndex];
  UpdateADFolderContents;
  adfolder_name.Text := theadfolder.Name;
end;

procedure TForm3.ad_filelistClick(Sender: TObject);
begin
  if ad_filelist.ItemIndex = -1 then
    exit;
  thefile := theadfolder.File_[ad_filelist.ItemIndex];

  adfile_name.Text := thefile.Text;
  adfile_size.Text := IntToStr(thefile.Size);
end;

procedure TForm3.adfolder_nameKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  theadfolder.Name := adfolder_name.Text;
  ad_folderlist.items[ad_folderlist.ItemIndex] := theadfolder.Name;
end;

procedure TForm3.Button166Click(Sender: TObject);
begin
  theadfolder := thesamplelib.AdditionalFiles.add;
  theadfolder.Name := 'New folder';
  UpdateAdditionalFolders;
end;

procedure TForm3.Button167Click(Sender: TObject);
begin
  thesamplelib.AdditionalFiles.Delete(ad_folderlist.ItemIndex);

  UpdateAdditionalFolders;

end;

procedure TForm3.adfile_nameKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  thefile.Text := adfile_name.Text;
  ad_filelist.items[ad_filelist.ItemIndex] := thefile.Text + ' (' +
    IntToStr(thefile.Size) + ' bytes)';
end;

procedure TForm3.adfile_sizeKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  if adfile_size.Text <> '' then
  begin
    thefile.Size := StrToInt64(adfile_size.Text);
    ad_filelist.items[ad_filelist.ItemIndex] := thefile.Text + ' (' +
      IntToStr(thefile.Size) + ' bytes)';
  end;

end;

procedure TForm3.Button168Click(Sender: TObject);
begin
  thefile := theadfolder.add;
  thefile.Size := 0;
  thefile.Text := 'new file.txt';
  UpdateADFolderContents;
end;

procedure TForm3.disccntKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  thesamplelib.numdiscs := StrToInt(disccnt.Text);
end;

procedure TForm3.Button170Click(Sender: TObject);
begin
  form8.Show;
  CompileSampleLibs;
  SaveSamplelibs;
end;

procedure TForm3.memsizeKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  if memsize.Text <> '' then
    thegearitem.memorydata.ModuleSize := StrToInt(memsize.Text);
end;

function GetDataFolder(Name: string): IXMLDataFolderType;
var
  Y: integer;
begin
  Result := nil;
  for Y := 0 to thesamplelib.AdditionalFiles.Count - 1 do
  begin
    if thesamplelib.AdditionalFiles.DataFolder[Y].Name = Name then
    begin
      Result := thesamplelib.AdditionalFiles.DataFolder[Y];
      exit;
    end;

  end;

end;

procedure TForm3.Button171Click(Sender: TObject);
var
  t: integer;
  dirname: string;
  foldah: IXMLDataFolderType;
  thefile: IXMLFileType;
  folders, files: TStrings;
  searchrec: TSearchrec;
begin
  if importfolder.Execute then
  begin
    files := TStringList.Create;
    folders := TStringList.Create;
    form8.Show;
    thesamplelib.LibraryContent.Clear;
    advbuildfilelist(importfolder.Directory + '\*.*', faAnyFile, files, amAny,
      [flFullNames, flRecursive]);
    for t := 0 to files.Count - 1 do
    begin
      debug('File: ' + files[t]);
      dirname := ExtractRelativePath(importfolder.Directory + '\',
        extractfiledir(files[t]));
      if folders.IndexOf(dirname) = -1 then
      begin
        foldah := thesamplelib.AdditionalFiles.add;
        foldah.Name := dirname;
        // foldah.Count := 0;
        folders.add(dirname);
        debug('added => ' + dirname);
        // foldah.Count := foldah.Count + 1;
      end;
    end;

    // second pass, add files to corresponding folders

    for t := 0 to files.Count - 1 do
    begin
      dirname := ExtractRelativePath(importfolder.Directory + '\',
        extractfiledir(files[t]));
      foldah := GetDataFolder(dirname);
      if foldah <> nil then
      begin
        if IsDirectory(files[t]) = False then
        begin
          thefile := foldah.add;
          thefile.Text := extractfilename(files[t]);
          thefile.Size := FileGetSize(files[t]);
        end;
      end;

    end;

    UpdateFolders;
    UpdateAdditionalFolders;

  end;
  chdir(extractfiledir(ParamStr(0)));

end;

function DetectGenderFromFirstName(thename: string): string;
var
  X, t: integer;
begin
  Result := 'male';
  for X := 0 to namegrpcnt - 1 do
  begin
    for t := 0 to namegroups[X].namecnt - 1 do
    begin
      if (thename = namegroups[X].names[t]) and
        (namegroups[X].group_type = 'first_names') then
      begin
        Result := namegroups[X].gender;
        debug('Detected gender for ' + thename + ' - ' + Result);
        exit;
      end;

    end;

  end;
  debug('could not detect gender for ' + thename + ', defaulting to male');
end;

procedure TForm3.Button172Click(Sender: TObject);
var
  bandnameline, artistsline: string;
var
  newband: IXMLBandType;
  newartist: IXMLArtistType;
  cnt: integer;
  s: integer;
  Y: integer;
  artistname: string;
  maingenre, subgenre: string;
begin

  CSel_UpdateCountryList;
  choosecountry.showmodal;
  if choosecountry.ModalResult = mrOk then
  begin
    form9.showmodal;
    if form9.ModalResult = mrOk then
    begin
      maingenre := ReturnFirstStringFromPath(form9.ComboBox1.Text);
      subgenre := ReturnSecondStringFromPath(form9.ComboBox1.Text);
      form10.Memo1.Clear;
      form10.showmodal;
      if form10.ModalResult = mrOk then
      begin
        for Y := 0 to form10.Memo1.Lines.Count - 1 do
        begin

          bandnameline := extractword(1, form10.Memo1.Lines[Y], [';']);
          artistsline := extractword(2, form10.Memo1.Lines[Y], [';']);

          if GetArtistIndex(bandnameline, predefartists) <> -1 then
          begin
            MessageDlg(format('Skipped artist %s, already found at index %d',
              [bandnameline, GetArtistIndex(bandnameline, predefartists)]),
              mtInformation, [mbOK], 0);
          end
          else
          begin

            newband := predefartists.add;
            newband.Name := bandnameline;
            newband.alt_aliases.Clear;
            newband.soloproject := 0;
            newband.cash := 50000;
            newband.IsPlayerBand := False;
            newband.UseCustomNames := False;
            newband.bandstartyear :=
              StrToInt(Inputbox('Start year', 'Enter which year the band "' +
              newband.Name + '" was started:', ''));
            newband.BandFixedSubGenre := True;
            newband.bandmaingenre := maingenre;
            newband.bandsubgenre := subgenre;
            newband.preferaliases := False;
            newband.VocalistOnlyFlag := False;

            newband.Members.Clear;
            cnt := wordcount(artistsline, [',']);
            if cnt = 0 then
            begin
              debug('AutoGenerating members for ' + bandnameline);
              newartist := newband.Members.add;
              newartist := XMLGenerateArtist(newband.bandstartyear,
                chosencountry, chosencity);
            end
            else
            begin
              for s := 1 to cnt do
              begin
                artistname := extractword(s, artistsline, [',']);
                newartist := newband.Members.add;
                newartist.FirstName := extractword(1, artistname, [' ']);
                newartist.lastname := extractword(2, artistname, [' ']);
                newartist.lastname := stringreplace(newartist.lastname, '_',
                  ' ', [rfReplaceAll]);
                newartist.FavouriteGenre := form9.ComboBox1.Text;
                newartist.birthyear := 1970 + random(13);
                newartist.MemberJoinYear := newband.bandstartyear;
                newartist.gender := DetectGenderFromFirstName
                  (newartist.FirstName);
                newartist.Handle := newartist.FirstName;
                newartist.PrimaryRole := 'DJ';
                newartist.SecondaryRole := 'Producer';
                newartist.MemberWillLeaveBand := 0;
                newartist.BandLeader := 0;
                newartist.Country := chosencountry;
                newartist.City := chosencity;
                newartist.Turntables := 90 + random(10);
                newartist.Playing := 90 + random(10);
                newartist.StagePresence := 90 + random(10);
                newartist.Mixing := 90 + random(10);
                newartist.Composing := 90 + random(10);
                newartist.Hardware := 90 + random(10);
                newartist.Software := 90 + random(10);
                newartist.business := 90 + random(10);
                newartist.voice := 90 + random(10);
              end;
            end;

          end;
        end;
      end;
      UpdatePreDefBands;
      UpdateArtistCache(predefartists);
      UpdateArtists;
    end;

  end;
end;

procedure TForm3.Button173Click(Sender: TObject);
begin
  thesamplelib.FileSystem.Clear;
  Button163Click(nil);
end;

procedure TForm3.Button174Click(Sender: TObject);

begin
//  gfxtest_updatecpulist;
end;

procedure TForm3.Button175Click(Sender: TObject);
var
  copy: IXMLGearItemType;
begin
  if hwlist.ItemIndex <> -1 then
  begin
    copy := thehardwareequipment.add;
    copy.Name := Inputbox('Copy this item as:', 'Copy item', thegearitem.Name);
    copy.Manufacturer := thegearitem.Manufacturer;
    copy.Price.DynamicPrice := False;
    copy.Price.BasicPrice := thegearitem.Price.BasicPrice;
    copy.Description := thegearitem.Description;
    copy.Categorization.MainCategory := thegearitem.Categorization.MainCategory;
    copy.Categorization.Subcategory := thegearitem.Categorization.Subcategory;
    copy.ManufacturingStart := thegearitem.ManufacturingStart;
    copy.ManufacturingEnd := thegearitem.ManufacturingEnd;
    copy.productimage := thegearitem.productimage;
    copy.SynthesisType := thegearitem.SynthesisType;
    copy.HasIOConnectors := thegearitem.HasIOConnectors;
    copy.EquipmentFlags.HasKeyboard := thegearitem.EquipmentFlags.HasKeyboard;
    copy.HasAttachedHardware := thegearitem.HasAttachedHardware;
    copy.EquipmentFlags.Synth := thegearitem.EquipmentFlags.Synth;
    copy.EquipmentFlags.Effect := thegearitem.EquipmentFlags.Effect;
    copy.EquipmentFlags.Computer := thegearitem.EquipmentFlags.Computer;
    copy.EquipmentFlags.Sequencer := thegearitem.EquipmentFlags.Sequencer;
    copy.EquipmentFlags.Workstation := thegearitem.EquipmentFlags.Workstation;
    copy.EquipmentFlags.DrumMachine := thegearitem.EquipmentFlags.DrumMachine;
    copy.EquipmentFlags.Sampler := thegearitem.EquipmentFlags.Sampler;
    copy.EquipmentFlags.MidiController :=
      thegearitem.EquipmentFlags.MidiController;
    copy.EquipmentFlags.MidiCable := thegearitem.EquipmentFlags.MidiCable;
    copy.EquipmentFlags.PCISoundCard := thegearitem.EquipmentFlags.PCISoundCard;
    copy.EquipmentFlags.USBSoundCard := thegearitem.EquipmentFlags.USBSoundCard;
    copy.EquipmentFlags.HardDrive := thegearitem.EquipmentFlags.HardDrive;
    copy.EquipmentFlags.Processor := thegearitem.EquipmentFlags.Processor;
    copy.EquipmentFlags.MemoryModule := thegearitem.EquipmentFlags.MemoryModule;
    copy.EquipmentFlags.DJMidiController :=
      thegearitem.EquipmentFlags.DJMidiController;
    copy.EquipmentFlags.VinylTurntable :=
      thegearitem.EquipmentFlags.VinylTurntable;
    copy.EquipmentFlags.CDTurntable := thegearitem.EquipmentFlags.CDTurntable;
    copy.EquipmentFlags.DigitalTurntable :=
      thegearitem.EquipmentFlags.DigitalTurntable;
    copy.EquipmentFlags.PowerSupply := thegearitem.EquipmentFlags.PowerSupply;
    copy.EquipmentFlags.StereoAudioCable :=
      thegearitem.EquipmentFlags.StereoAudioCable;
    copy.EquipmentFlags.XLRAudioCable :=
      thegearitem.EquipmentFlags.XLRAudioCable;
    copy.EquipmentFlags.Microphone := thegearitem.EquipmentFlags.Microphone;
    copy.EquipmentFlags.Speaker := thegearitem.EquipmentFlags.Speaker;
    copy.EquipmentFlags.Amplifier := thegearitem.EquipmentFlags.Amplifier;
    copy.EquipmentFlags.DisplayCard := thegearitem.EquipmentFlags.DisplayCard;
    copy.EquipmentFlags.Mixer := thegearitem.EquipmentFlags.Mixer;
    if thegearitem.EquipmentFlags.Processor = True then
    begin
      copy.processordata.Speed := thegearitem.processordata.Speed;
      copy.processordata.Overclockable := copy.processordata.Overclockable;

      copy.processordata.turboclock := thegearitem.processordata.turboclock;
      copy.processordata.numcores := thegearitem.processordata.numcores;
      copy.processordata.numthreads := thegearitem.processordata.numthreads;
      copy.processordata.L1CacheCode := thegearitem.processordata.L1CacheCode;
      copy.processordata.L1CacheData := thegearitem.processordata.L1CacheData;
      copy.processordata.l2cache := thegearitem.processordata.l2cache;
      copy.processordata.l3cache := thegearitem.processordata.l3cache;
      copy.processordata.socket := thegearitem.processordata.socket;
      copy.processordata.Technologies.Data :=
        thegearitem.processordata.Technologies.Data;

    end
    else
    begin
      copy.processordata.Speed := 0;
      copy.processordata.numcores := 0;
      copy.processordata.numthreads := 0;
      copy.processordata.L1CacheCode := 0;
      copy.processordata.L1CacheData := 0;
      copy.processordata.l2cache := 0;
      copy.processordata.l3cache := 0;
      copy.processordata.socket := '';
      copy.processordata.Technologies.Data := '';
    end;
    copy.synthdata.Monophonic := False;
    copy.synthdata.polyphony := 16;
    copy.synthdata.Filters.Clear;
    copy.synthdata.Oscillators.Clear;
    if thegearitem.EquipmentFlags.HardDrive = True then
    begin
      copy.hddata.StorageCapacity := thegearitem.hddata.StorageCapacity;
      copy.hddata.Interface_ := thegearitem.hddata.Interface_;
      copy.hddata.External := thegearitem.hddata.External;
      copy.hddata.RPM := thegearitem.hddata.RPM;
      copy.hddata.cachesize := thegearitem.hddata.cachesize;
      copy.hddata.seektime := thegearitem.hddata.seektime;
    end
    else
    begin
      copy.hddata.StorageCapacity := 0;
      copy.hddata.Interface_ := '';
      copy.hddata.External := False;
      copy.hddata.RPM := 0;
      copy.hddata.cachesize := 2;
      copy.hddata.seektime := 0.0;
    end;
    if thegearitem.EquipmentFlags.MemoryModule = True then
    begin
      copy.memorydata.ModuleSize := thegearitem.memorydata.ModuleSize;
      copy.memorydata.Type_ := thegearitem.memorydata.Type_;
      copy.memorydata.Speed := thegearitem.memorydata.Speed;
      copy.memorydata.ECC := thegearitem.memorydata.ECC;
      copy.memorydata.CASLatency := thegearitem.memorydata.CASLatency;
      copy.memorydata.Latencies.tcl := thegearitem.memorydata.Latencies.tcl;
      copy.memorydata.Latencies.trcd := thegearitem.memorydata.Latencies.trcd;
      copy.memorydata.Latencies.trp := thegearitem.memorydata.Latencies.trp;
      copy.memorydata.Latencies.tras := thegearitem.memorydata.Latencies.tras;
    end
    else
    begin
      copy.memorydata.ModuleSize := 0;
      copy.memorydata.Type_ := '';
      copy.memorydata.Speed := 0;
      copy.memorydata.ECC := False;
      copy.memorydata.CASLatency := 'CL5';
      copy.memorydata.Latencies.tcl := 0;
      copy.memorydata.Latencies.trcd := 0;
      copy.memorydata.Latencies.trp := 0;
      copy.memorydata.Latencies.tras := 0;
    end;
    copy.computerdata.ProcessorInstalled := '';
    copy.computerdata.HardDrives.Clear;
    copy.computerdata.NumMemorySlots := 0;
    copy.computerdata.MemoryBanks.Clear;
    copy.speakerdata.Subwoofer := False;
    copy.speakerdata.Surround := False;
    copy.speakerdata.RMSPower := 0;
    if thegearitem.EquipmentFlags.DisplayCard = True then
    begin
      copy.displaycarddata.Interface_ := thegearitem.displaycarddata.Interface_;
      copy.displaycarddata.GPUFreq := thegearitem.displaycarddata.GPUFreq;
      copy.displaycarddata.MemoryFreq := thegearitem.displaycarddata.MemoryFreq;
      copy.displaycarddata.shaderfreq := thegearitem.displaycarddata.shaderfreq;
      copy.displaycarddata.ShaderProcessors :=
        thegearitem.displaycarddata.ShaderProcessors;
      copy.displaycarddata.BusWidth := thegearitem.displaycarddata.BusWidth;
      copy.displaycarddata.ROPs := thegearitem.displaycarddata.ROPs;
      copy.displaycarddata.TMUs := thegearitem.displaycarddata.TMUs;
      copy.displaycarddata.DirectXVersion :=
        thegearitem.displaycarddata.DirectXVersion;
      copy.displaycarddata.ShaderModel :=
        thegearitem.displaycarddata.ShaderModel;
    end
    else
    begin
      copy.displaycarddata.GPUFreq := 0;
      copy.displaycarddata.MemoryFreq := 0;
      copy.displaycarddata.shaderfreq := 0;
      copy.displaycarddata.ShaderProcessors := -1;
      copy.displaycarddata.BusWidth := -1;
      copy.displaycarddata.ROPs := 0;
      copy.displaycarddata.TMUs := 0;
      copy.displaycarddata.DirectXVersion := 0;
      copy.displaycarddata.ShaderModel := '';
    end;

    ListHWEquipment;
  end
  else
  begin
    MessageDlg('No item selected!', mtWarning, [mbOK], 0);
  end;

end;

procedure TForm3.dxverClick(Sender: TObject);
begin
  thegearitem.displaycarddata.DirectXVersion := StrToInt(dxver.Text);
end;

procedure TForm3.shaderverClick(Sender: TObject);
begin
  thegearitem.displaycarddata.ShaderModel := shaderver.Text;
end;

procedure TForm3.Button177Click(Sender: TObject);
begin
  productimage.picture.Assign(nil);
end;

procedure TForm3.Button176Click(Sender: TObject);
begin
  (* <-- OLD CODE!!!
    USING VFS NOW

    openpicturedialog1.InitialDir := '.\data\GFX\ProductImages';
    if OpenPictureDialog1.Execute then
    begin

    productimage.picture.LoadFromFile(openpicturedialog1.filename);
    thegearitem.ProductImage := ExtractFileName(openpicturedialog1.filename);
    end;
  *)
  GFXLoader_ToggleCharacterCheck(False);
  GFXLoader_RestrictFolder('GFX\ProductImages\');
  GFXLoader_RefreshVFSFolderList;
  if thegearitem.productimage <> '' then
    GFXLoader_SetCurrentSelection(thegearitem.productimage);
  form4.showmodal;
  if form4.ModalResult = mrOk then
  begin
    debug('chosen file == ' + selectedfilename);
    LoadImageFromVFS(selectedfullname, productimage.picture);
    thegearitem.productimage := selectedfilename;
  end;

end;

procedure TForm3.genresuitedClick(Sender: TObject);
var
  t: integer;
var
  temp: TStrings;
begin
  thegearitem.synthdata.SuitableGenres := '';
  temp := TStringList.Create;
  for t := 0 to genresuited.items.Count - 1 do
  begin
    if genresuited.Checked[t] then
      temp.add(genresuited.items[t]);
  end;
  thegearitem.synthdata.SuitableGenres := temp.CommaText;

end;

procedure TForm3.usessamplesClick(Sender: TObject);
begin
  thegearitem.synthdata.HasSamples := usessamples.Checked;
  ROMSize.Enabled := usessamples.Checked;
end;

procedure TForm3.presetmemsClick(Sender: TObject);
begin
  if presetmems.ItemIndex = -1 then
    exit;

  thebank := thegearitem.synthdata.PresetMemory.ProgramBank
    [presetmems.ItemIndex];
  presetslots.Text := thebank.Text;
  ComboBoxSetIndex(thebank.Type_, presetstype);

end;

procedure TForm3.Button179Click(Sender: TObject);
begin
  thebank := thegearitem.synthdata.PresetMemory.add;

  thebank.Type_ := 'ROM';
  thebank.Text := '0';
  UpdatePresetMems;
end;

procedure TForm3.Button180Click(Sender: TObject);
begin
  if presetmems.ItemIndex = -1 then
    exit;

  thegearitem.synthdata.PresetMemory.Delete(presetmems.ItemIndex);
end;

procedure TForm3.presetslotsKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  thebank.Text := presetslots.Text;
  UpdateSelectedBank;
end;

procedure TForm3.presetstypeClick(Sender: TObject);
begin
  thebank.Type_ := presetstype.Text;
  UpdateSelectedBank;
end;

procedure TForm3.ROMSizeKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  if ROMSize.Text <> '' then
    thegearitem.synthdata.SampleROMSize := StrToInt(ROMSize.Text);
end;

procedure TForm3.keyscountKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  thegearitem.synthdata.Keyboard.Text := keyscount.Text;
end;

procedure TForm3.keystypeClick(Sender: TObject);
begin
  thegearitem.synthdata.Keyboard.Weighted := keystype.Text;
end;

procedure TForm3.velosensClick(Sender: TObject);
begin
  thegearitem.synthdata.velocitysensitive := velosens.Checked;
end;

procedure TForm3.aftertouchClick(Sender: TObject);
begin
  thegearitem.synthdata.aftertouch := aftertouch.Checked;
end;

procedure TForm3.numLFOsKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  if numLFOs.Text <> '' then
    thegearitem.synthdata.LFOCount := StrToInt(numLFOs.Text);
end;

procedure TForm3.multitimbralKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  if multitimbral.Text <> '' then
    thegearitem.synthdata.multitimbral := StrToInt(multitimbral.Text);
end;

procedure TForm3.suboscKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  if subosc.Text <> '' then
    thegearitem.synthdata.SubOscillators := StrToInt(subosc.Text);
end;

procedure TForm3.Button158Click(Sender: TObject);
begin

  Form28.FillInReleaseDetails(therelease, predefartists, predefsongs,
    predefrecordlabels);
  Form28.showmodal;
end;

procedure TForm3.Button181Click(Sender: TObject);
var
  t: integer;
begin
  for t := 0 to predefrecordlabels.Count - 1 do
  begin
    // PreDefRecordLabels.RecordLabel[t].UseSingleReleaseCode := False;
    // PreDefRecordLabels.RecordLabel[t].ReleaseSettings.Cd := True;
    // PreDefRecordLabels.RecordLabel[t].ReleaseSettings.Vinyl := True;
    // PreDefRecordLabels.RecordLabel[t].ReleaseSettings.Digital := True;
    // PreDefRecordLabels.RecordLabel[t].LabelActive := True;
    predefrecordlabels.RecordLabel[t].GenerateAIHypeText := False;

  end;
end;

procedure TForm3.labelcashChange(Sender: TObject);
var
  Data: extended;
begin
  if labelcash.Text <> '' then
  begin
    Data := strtofloat(labelcash.Text);
    cashview.Caption := format('%0.2m', [Data]);
  end;

end;

procedure TForm3.labelcashKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  if labelcash.Text <> '' then
  begin
    therecordlabel.cash := StrToInt64(labelcash.Text);
  end;

end;

procedure TForm3.oscpervoiceKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  if oscpervoice.Text <> '' then
    thegearitem.synthdata.oscpervoice := StrToInt(oscpervoice.Text);
end;

procedure TForm3.relstatusClick(Sender: TObject);
begin
  therelease.ReleaseStatus := relstatus.Text;
end;

procedure RefreshVFSFolderContents(path: string);
var
  z, t: integer;
begin
  Form3.filelist.Clear;

  for z := 0 to Modgfxcnt - 1 do
  begin
    for t := 0 to Modgfx[z].vfsrec.numfiles - 1 do
    begin
      if extractfilepath(Modgfx[z].vfsrec.files[t].filename) = path then
      begin
        Form3.filelist.items.add
          (extractfilename(Modgfx[z].vfsrec.files[t].filename));
      end;
    end;
  end;

  for t := 0 to globalgfx.numfiles - 1 do
  begin
    if extractfilepath(globalgfx.files[t].filename) = path then
    begin
      Form3.filelist.items.add(extractfilename(globalgfx.files[t].filename));
    end;
  end;

   for t := 0 to Photos.numfiles - 1 do
  begin
    if extractfilepath(photos.files[t].filename) = path then
    begin
      Form3.filelist.items.add(extractfilename(photos.files[t].filename));
    end;
  end;
end;

procedure RefreshVFSFolderList;
var
  z, t: integer;
begin
  Form3.folderlist.Clear;

  for z := 0 to Modgfxcnt - 1 do
  begin
    for t := 0 to Modgfx[z].vfsrec.numfiles - 1 do
    begin
      if Form3.folderlist.items.IndexOf
        (extractfilepath(Modgfx[z].vfsrec.files[t].filename)) = -1 then
      begin
        Form3.folderlist.items.add
          (extractfilepath(Modgfx[z].vfsrec.files[t].filename));
      end;
    end;
  end;

  for t := 0 to photos.numfiles - 1 do
  begin
    if Form3.folderlist.items.IndexOf
      (extractfilepath(Photos.files[t].filename)) = -1 then
    begin
      Form3.folderlist.items.add(extractfilepath(Photos.files[t].filename));
    end;

  end;

  for t := 0 to globalgfx.numfiles - 1 do
  begin
    if Form3.folderlist.items.IndexOf
      (extractfilepath(globalgfx.files[t].filename)) = -1 then
    begin
      Form3.folderlist.items.add(extractfilepath(globalgfx.files[t].filename));
    end;

  end;

end;

procedure TForm3.Button184Click(Sender: TObject);
const
  LowCaseChars = 'abcdefghijklmnopqrstuvwxyz���� _-.!?`''&';
var
  str: string;
  numlocaseletters: integer;
  s, t: integer;
begin
  form8.Show;
  form8.Memo1.Clear;
  for t := 0 to thesongnamegrp.Count - 1 do
  begin
    str := thesongnamegrp.Name[t];
    numlocaseletters := 0;
    for s := 1 to Length(str) do
    begin
      if Pos(str[s], LowCaseChars) > 0 then
      begin
        Inc(numlocaseletters);
      end;
    end;
    if numlocaseletters = Length(str) then
    begin
      // debug('name "' + str + '" is lowercase');
      // thesongnamegrp.Delete(t);
      // thesongnamegrp.Insert(t, NameCase(str));
      // debug('new name == ' + Namecase(str));
      // updatesongnamelist;
    end;

  end;

end;

procedure TForm3.Button186Click(Sender: TObject);
var
  t: integer;
begin
  form10.Memo1.Clear;
  form10.showmodal;
  if form10.ModalResult = mrOk then
  begin
    for t := 0 to form10.Memo1.Lines.Count - 1 do
    begin
      thisrandomtext.add(form10.Memo1.Lines[t]);
    end;
    UpdateSelectedRandomIDStrings;
  end;

end;

procedure TForm3.songstartindKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  if songstartind.Text <> '' then
  begin
    therelease.SongStartIndex := StrToInt(songstartind.Text);
  end;

end;

procedure TForm3.songendindKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  if songendind.Text <> '' then
  begin
    therelease.SongEndIndex := StrToInt(songendind.Text);
  end;

end;

procedure TForm3.freqloKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  if freqlo.Text <> '' then
    thegearitem.speakerdata.FrequencyResponse.Low := StrToInt(freqlo.Text);

end;

procedure TForm3.Button187Click(Sender: TObject);
begin
  if OpenDialog1.Execute then
  begin
    scriptEngine.LoadScript(OpenDialog1.filename);
  end;

end;

procedure TForm3.ExecuteScript1Click(Sender: TObject);
begin
  if OpenDialog1.Execute then
  begin
    scriptEngine.LoadScript(OpenDialog1.filename);
  end;
end;

procedure TForm3.Button188Click(Sender: TObject);
var
  t: integer;
begin
  for t := 0 to Country.Count - 1 do
  begin
    Country.Country[t].Total_population :=
      trunc(getcountrypopulation(Country.Country[t]));
  end;

end;

procedure TForm3.contactinfoKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  therecordlabel.Contact := contactinfo.Text;
end;

procedure TForm3.Button189Click(Sender: TObject);
begin
  thesub.GenreAttributes.add(Inputbox('new genre attribute',
    'enter text for new genre attribute:', ''));
  UpdateGenreAttribs;
end;

procedure UpdateGenresAvailable;
var
  s, t: integer;
begin
  Form3.availgenr.Clear;

  for t := 0 to GenreData.Count - 1 do
  begin
    for s := 0 to GenreData.genre[t].Count - 1 do
    begin
      if Form3.restrgenr.items.IndexOf(GenreData.genre[t].Name + ' / ' +
        GenreData.genre[t].subgenre[s].Name) = -1 then
        Form3.availgenr.items.add(GenreData.genre[t].Name + ' / ' +
          GenreData.genre[t].subgenre[s].Name);
    end;

  end;

end;

procedure UpdateGLists;
var
  t: integer;
begin
  Form3.restrgenr.Clear;

  for t := 0 to selectedmusicstore.AcceptGenres.Count - 1 do
  begin
    Form3.restrgenr.items.add(selectedmusicstore.AcceptGenres.Accept[t]);
  end;

end;

procedure ListTextDBData(thedb: IXMLTextDbType; items: TStrings);
var
  t: integer;
begin
  items.Clear;
  if thedb.StaticTextDB.Count = 0 then
    exit;
  for t := 0 to thedb.StaticTextDB.Count - 1 do
  begin
    items.add(thedb.StaticTextDB.StaticText[t].id);
  end;

end;

procedure TForm3.Button190Click(Sender: TObject);
begin
  thesub.GenreAttributes.Delete(genreattriblist.ItemIndex);
  UpdateGenreAttribs;
end;

procedure TForm3.Button154Click(Sender: TObject);
begin
  selectedmusicstore := musicshopdata.add;
  selectedmusicstore.Name := 'new musicstore';
  selectedmusicstore.allowallgenres := False;
  selectedmusicstore.GenreFixed := False;
  selectedmusicstore.PhysicalCopyPriceMod := 1.0;

  UpdateMusicShopList;

end;

procedure TForm3.mediatypessaleClick(Sender: TObject);
var
  t: integer;
  templist: TStrings;
begin
  templist := TStringList.Create;
  selectedmusicstore.mediatype := '';

  for t := 0 to Form3.mediatypessale.Count - 1 do
  begin
    if mediatypessale.Checked[t] = True then
      templist.add(mediatypessale.items[t]);
  end;
  selectedmusicstore.mediatype := templist.CommaText;
  DetermineMediaTypes(selectedmusicstore.mediatype);
end;

procedure TForm3.storenameKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  selectedmusicstore.Name := storename.Text;
  musicshoplist.items[musicshoplist.ItemIndex] := selectedmusicstore.Name;
end;

procedure TForm3.Button191Click(Sender: TObject);
begin
  selectedmusicstore.founders.add(Inputbox('Enter name',
    'enter name for founder:', ''));
  refreshfounders;

end;

procedure TForm3.Button192Click(Sender: TObject);
begin
  selectedmusicstore.founders.Delete(shopfounders.ItemIndex);
  refreshfounders;
end;

procedure TForm3.datefoundedKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  selectedmusicstore.Established := datefounded.Text;
end;

procedure TForm3.Button157Click(Sender: TObject);
begin
  selectedmusicstore.AcceptGenres.add(availgenr.items[availgenr.ItemIndex]);
  UpdateGLists;
  UpdateGenresAvailable;
end;

procedure TForm3.receiptmsgClick(Sender: TObject);
begin
  selectedmusicstore.MSG_OrderReceipt := receiptmsg.Text;
  CheckIDS;
end;

procedure TForm3.newslettermsgClick(Sender: TObject);
begin
  selectedmusicstore.MSG_NewsLetter := receiptmsg.Text;
  CheckIDS;
end;

procedure TForm3.worldeventmsgClick(Sender: TObject);
begin
  selectedmusicstore.MSG_Established := worldeventmsg.Text;
  CheckIDS;
end;

procedure TForm3.Button156Click(Sender: TObject);
begin
  selectedmusicstore.AcceptGenres.Delete(restrgenr.ItemIndex);
  UpdateGLists;
  UpdateGenresAvailable;

end;

procedure TForm3.aboutusKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  selectedmusicstore.aboutus := aboutus.Text;
end;

procedure TForm3.add_digifmtClick(Sender: TObject);
begin
  newdigifmt := selectedmusicstore.DigitalFormats.add;
  newdigifmt.Text := digiformatslist.Text;
  newdigifmt.pricepertrack :=
    strtofloat(Inputbox('Price per track',
    'Enter price per track for this format:', '1.49'));
  refreshdigiformats;
end;

procedure TForm3.Button193Click(Sender: TObject);
begin
  selectedmusicstore.DigitalFormats.Delete(digitformatslist.ItemIndex);
  refreshdigiformats;
end;

procedure TForm3.allowallgenresClick(Sender: TObject);
begin
  selectedmusicstore.allowallgenres := True;
  selectedmusicstore.GenreFixed := False;

end;

procedure TForm3.restrictgenresClick(Sender: TObject);
begin
  selectedmusicstore.allowallgenres := False;
  selectedmusicstore.GenreFixed := True;

end;

procedure TForm3.Button194Click(Sender: TObject);
var
  sortedlist: TStringList;
var
  t: integer;
begin
  sortedlist := TStringList.Create;
  sortedlist.Sorted := True;

  for t := 0 to thesongnamegrp.Count - 1 do
  begin
    sortedlist.add(thesongnamegrp.Name[t]);
  end;
  thesongnamegrp.Clear;

  for t := 0 to sortedlist.Count - 1 do
  begin
    thesongnamegrp.add(sortedlist[t]);
  end;
  updatesongnamelist;
end;

function GetItems(ind: integer): string;
var
  Y: integer;
var
  str: string;
begin
end;

procedure TForm3.scriptlistClick(Sender: TObject);
var
  loadpath: string;
begin
  if scriptlist.selected = nil then
    exit;
  if scriptlist.selected.level > 0 then
  begin
    if scriptlist.selected.Parent.Text = 'Editor scripts' then
      loadpath := gamepath + '\Data\Mods\' + modpath + '\Scripts\Editor'
    else if scriptlist.selected.Parent.Text = 'Game scripts' then
      loadpath := gamepath + '\Data\Mods\' + modpath + '\Scripts';

    scripteditor.Lines.LoadFromFile(loadpath + '\' + scriptlist.selected.Text);
  end;

end;

procedure TForm3.Button196Click(Sender: TObject);
var
  t: integer;
begin

  for t := 0 to predefrecordlabels.Count - 1 do
  begin
    if (predefrecordlabels.RecordLabel[t].foundeddate = '') or
      (predefrecordlabels.RecordLabel[t].foundeddate = '1.1.2000') then
    begin
      predefrecordlabels.RecordLabel[t].foundeddate :=
        datetostr(encodedateday(predefrecordlabels.RecordLabel[t].FoundedYear,
        1 + random(365)));
      debug('Date assigned to ' + predefrecordlabels.RecordLabel[t].Name + ': '
        + predefrecordlabels.RecordLabel[t].foundeddate);
    end;

  end;

end;

procedure TForm3.foundeddateKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  therecordlabel.foundeddate := foundeddate.Text;
end;

procedure TForm3.Button198Click(Sender: TObject);
var
  tstr: TStrings;
  fname: string;
begin
  tstr := TStringList.Create;
  tstr.Clear;
  tstr.add('// ');
  tstr.add('// New game script from ElektroMania Editor');
  tstr.add('// Code starts from the line below these comments');
  tstr.add('// ');
  fname := Inputbox('Enter name', 'Enter name for the new script', 'new.dws');
  tstr.SaveToFile(gamepath + '\Data\Mods\' + modpath + '\Scripts\Game\'
    + fname);
  RefreshScripts;
end;

procedure TForm3.Button199Click(Sender: TObject);
var
  tstr: TStrings;
  fname: string;
begin
  tstr := TStringList.Create;
  tstr.Clear;
  tstr.add('// ');
  tstr.add('// New editor script from ElektroMania Editor');
  tstr.add('// Code starts from the line below these comments');
  tstr.add('// ');
  fname := Inputbox('Enter name', 'Enter name for the new script', 'new.dws');
  tstr.SaveToFile(gamepath + '\Data\Mods\' + modpath +
    '\Scripts\Editor\' + fname);
  RefreshScripts;
end;

procedure TForm3.Button200Click(Sender: TObject);
var
  loadpath: string;
begin
  if scriptlist.selected = nil then
    exit;
  if scriptlist.selected.level > 0 then
  begin
    if scriptlist.selected.Parent.Text = 'Editor scripts' then
      loadpath := gamepath + '\Data\Mods\' + modpath + '\Scripts\Editor'
    else if scriptlist.selected.Parent.Text = 'Game scripts' then
      loadpath := gamepath + '\Data\Mods\' + modpath + '\Scripts\';

    DeleteFile(loadpath + '\' + scriptlist.selected.Text);
    debug('Script "' + loadpath + '\' + scriptlist.selected.Text +
      '" deleted.');
    RefreshScripts;
  end;

end;

procedure TForm3.Button197Click(Sender: TObject);
var
  loadpath: string;
  olditem: TTreeNode;
begin
  // skip it away now
  if scriptlist.selected = nil then
    exit;
  if scriptlist.selected.level > 0 then
  begin

    if scriptlist.selected.Parent.Text = 'Editor scripts' then
      loadpath := gamepath + '\Data\Mods\' + modpath + '\Scripts\Editor'
    else if scriptlist.selected.Parent.Text = 'Game scripts' then
      loadpath := gamepath + '\Data\Mods\' + modpath + '\Scripts\Game';
    if Pos('Game', scriptlist.selected.Text) <> 0 then
      loadpath := gamepath + '\Data\Mods\' + modpath + '\Scripts\' +
        extractfilepath(scriptlist.selected.Text);

    debug('save to ' + loadpath);
    scripteditor.Lines.SaveToFile(loadpath + '\' +
      extractfilename(scriptlist.selected.Text));
    debug('Script "' + loadpath + '\' + scriptlist.selected.Text + '" saved.');
    olditem.selected := True;
  end;

end;

procedure tplUpdateSelectedTrack(disc: integer);

var
  t: integer;
begin
  Form3.tpltracklist.items[Form3.tpltracklist.ItemIndex] :=
    IntToStr(Form3.tpltracklist.ItemIndex + 1) + ': ' +
    theseltemplate.Tracks.RGDISC[disc].AddTrack
    [Form3.tpltracklist.ItemIndex].generate;

end;

procedure tplUpdateDiscSrcTrackList(disc: integer);
var
  t: integer;
begin
  Form3.tpltracksrc.Clear;
  for t := 0 to theseltemplate.Tracks.RGDISC[disc].Count - 1 do
  begin
    Form3.tpltracksrc.items.add(IntToStr(t));
  end;

end;

procedure tplUpdateDiscTrackList(disc: integer);
var
  t: integer;
begin
  Form3.tpltracklist.Clear;
  Form3.tpltracksrc.Clear;
  for t := 0 to theseltemplate.Tracks.RGDISC[disc].Count - 1 do
  begin
    Form3.tpltracksrc.items.add(IntToStr(t));
    Form3.tpltracklist.items.add(IntToStr(t + 1) + ': ' +
      theseltemplate.Tracks.RGDISC[disc].AddTrack[t].generate);
  end;

end;

procedure tplUpdateDiscList;

var
  t: integer;
begin
  Form3.tpldisclist.Clear;
  Form3.tpldiscsrc.Clear;
  for t := 0 to theseltemplate.Tracks.Count - 1 do
  begin
    Form3.tpldisclist.items.add(IntToStr(t + 1));
    Form3.tpldiscsrc.items.add(IntToStr(t));
  end;

end;

procedure TForm3.Button201Click(Sender: TObject);
begin
  compilesongnames;
  savesongnames;
  BIN_LoadSongNames;
  updatesongnamelist;
end;

procedure TForm3.tpllistClick(Sender: TObject);
begin
  theseltemplate := theselectedRGsub.ReleaseTemplate[tpllist.ItemIndex];
  tplreltypeslist.ItemIndex := tplreltypeslist.items.IndexOf
    (theseltemplate.main + ' / ' + theseltemplate.sub);
  namefmt.Text := theseltemplate.NameString;
  tmpdesc.Text := theseltemplate.Description;
  vocalistonly.Checked := theseltemplate.VocalsOnlyFlag;
  appendversionparam.Checked := theseltemplate.VersionParamAppend;

  tplUpdateDiscList;
  tpltracklist.Clear;
end;

procedure TForm3.tpldisclistClick(Sender: TObject);
begin
  if tpldisclist.ItemIndex = -1 then
    exit;
  thergdisc := theseltemplate.Tracks.RGDISC[tpldisclist.ItemIndex];
  if tpldisclist.ItemIndex <> -1 then
    tplUpdateDiscTrackList(tpldisclist.ItemIndex)
  else
    tpltracklist.Clear;
  digitalmix.Checked := thergdisc.DigitallyMixed;
end;

procedure TForm3.Button203Click(Sender: TObject);
var
  s, t: integer;
var
  temp: string;
begin
  form8.Show;
  form8.Memo1.Clear;
  for t := 0 to thesongnamegrp.Count - 1 do
  begin

    temp := thesongnamegrp.Name[t];
    if temp[1] = ' ' then
    begin
      temp := trim(temp);
      thesongnamegrp.Delete(t);
      thesongnamegrp.Insert(t, temp);
      debug('Trimming ' + temp);
    end
    else if temp[Length(temp)] = ' ' then
    begin
      temp := trim(temp);
      thesongnamegrp.Delete(t);
      thesongnamegrp.Insert(t, temp);
      debug('Trimming ' + temp);
    end;

  end;
  updatesongnamelist;
end;

procedure TForm3.Button73Click(Sender: TObject);
begin
  thergdisc := theseltemplate.Tracks.add;

  tplUpdateDiscList;
end;

procedure TForm3.Button74Click(Sender: TObject);
begin
  thergtrack := thergdisc.add;
  thergtrack.versionname := '';
  thergtrack.generate := '';
  thergtrack.tracksrc := 0;
  thergtrack.Discsrc := 0;

  if tpldisclist.ItemIndex <> -1 then
    tplUpdateDiscTrackList(tpldisclist.ItemIndex)
  else
    tpltracklist.Clear;
end;

procedure TForm3.tpltracklistClick(Sender: TObject);
begin
  if tpltracklist.ItemIndex = -1 then
    exit;

  thergtrack := thergdisc.AddTrack[tpltracklist.ItemIndex];

  generate.ItemIndex := generate.items.IndexOf(thergtrack.generate);
  tpltracksrc.ItemIndex := thergtrack.tracksrc;
  tpldiscsrc.ItemIndex := thergtrack.Discsrc;
  rgversionname.Text := thergtrack.versionname;
end;

procedure TForm3.generateClick(Sender: TObject);
begin
  thergtrack.generate := generate.Text;
  tplUpdateSelectedTrack(tpldisclist.ItemIndex);

end;

procedure TForm3.rgversionnameKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  thergtrack.versionname := rgversionname.Text;
end;

procedure TForm3.tplreltypeslistClick(Sender: TObject);
begin
  theseltemplate.main := ReturnFirstStringFromPath(tplreltypeslist.Text);
  theseltemplate.sub := ReturnSecondStringFromPath(tplreltypeslist.Text);

end;

procedure TForm3.namefmtKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  theseltemplate.NameString := namefmt.Text;

end;

procedure TForm3.tmpdescKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  tpllist.items[tpllist.ItemIndex] := tmpdesc.Text;
  theseltemplate.Description := tmpdesc.Text;
end;

procedure TForm3.Button202Click(Sender: TObject);
var
  X, t: integer;
begin
  releasetemplates.Clear;
  for X := 0 to GenreData.Count - 1 do
  begin
    thergmainsect := releasetemplates.add;
    thergmainsect.Name := GenreData.genre[X].Name;
    for t := 0 to GenreData.genre[X].Count - 1 do
    begin
      thergsubsect := thergmainsect.add;
      thergsubsect.Name := GenreData.genre[X].subgenre[t].Name;
    end;

  end;
  RefreshRelGenTemplatesMain;
end;

procedure TForm3.Button71Click(Sender: TObject);
begin
  theseltemplate := theselectedRGsub.add;
  theseltemplate.Description := '<NEW TEMPLATE>';
  theseltemplate.VocalsOnlyFlag := False;
  theseltemplate.VersionParamAppend := False;
  UpdateRGSubGenreContents;
end;

procedure TForm3.Button72Click(Sender: TObject);
begin
  theselectedRGsub.Delete(tpllist.ItemIndex);
  UpdateRGSubGenreContents;
end;

procedure TForm3.Button76Click(Sender: TObject);
begin
  thergdisc.Delete(tpltracklist.ItemIndex);
  tplUpdateDiscTrackList(tpldisclist.ItemIndex);
end;

procedure TForm3.Button75Click(Sender: TObject);
begin
  theseltemplate.Tracks.Delete(tpldisclist.ItemIndex);
  tplUpdateDiscList;
end;

procedure TForm3.Button205Click(Sender: TObject);
var
  z, X, t: integer;
begin
  templatesbuffer := NewStructureDB;
  tplbufrgmain := templatesbuffer.add;
  tplbufrgsub := tplbufrgmain.add;
  for t := 0 to theselectedRGsub.Count - 1 do
  begin
    thetemp := tplbufrgsub.add;
    thetemp.Description := theselectedRGsub.ReleaseTemplate[t].Description;
    thetemp.main := theselectedRGsub.ReleaseTemplate[t].main;
    thetemp.sub := theselectedRGsub.ReleaseTemplate[t].sub;
    thetemp.VocalsOnlyFlag := False;
    thetemp.NameString := theselectedRGsub.ReleaseTemplate[t].NameString;
    for z := 0 to theselectedRGsub.ReleaseTemplate[t].Tracks.Count - 1 do
    begin
      thergdisc := thetemp.Tracks.add;
      thergdisc.DigitallyMixed := False;
      for X := 0 to theselectedRGsub.ReleaseTemplate[t].Tracks.RGDISC[z]
        .Count - 1 do
      begin
        thergtrack := thergdisc.add;
        thergtrack.versionname := theselectedRGsub.ReleaseTemplate[t]
          .Tracks.RGDISC[z].AddTrack[X].versionname;
        thergtrack.generate := theselectedRGsub.ReleaseTemplate[t].Tracks.RGDISC
          [z].AddTrack[X].generate;
        thergtrack.tracksrc := theselectedRGsub.ReleaseTemplate[t].Tracks.RGDISC
          [z].AddTrack[X].tracksrc;
        thergtrack.Discsrc := theselectedRGsub.ReleaseTemplate[t].Tracks.RGDISC
          [z].AddTrack[X].Discsrc;
      end;
    end;
  end;

end;

procedure TForm3.Button206Click(Sender: TObject);
var
  z, X, t: integer;
begin
  for t := 0 to tplbufrgsub.Count - 1 do
  begin
    thetemp := theselectedRGsub.add;
    thetemp.Description := tplbufrgsub.ReleaseTemplate[t].Description;
    thetemp.main := tplbufrgsub.ReleaseTemplate[t].main;
    thetemp.sub := tplbufrgsub.ReleaseTemplate[t].sub;
    thetemp.NameString := tplbufrgsub.ReleaseTemplate[t].NameString;
    thetemp.VocalsOnlyFlag := False;
    thetemp.VersionParamAppend := False;
    for z := 0 to tplbufrgsub.ReleaseTemplate[t].Tracks.Count - 1 do
    begin
      thergdisc := thetemp.Tracks.add;
      thergdisc.DigitallyMixed := False;
      for X := 0 to tplbufrgsub.ReleaseTemplate[t].Tracks.RGDISC[z].Count - 1 do
      begin
        thergtrack := thergdisc.add;
        thergtrack.versionname := tplbufrgsub.ReleaseTemplate[t].Tracks.RGDISC
          [z].AddTrack[X].versionname;
        thergtrack.generate := tplbufrgsub.ReleaseTemplate[t].Tracks.RGDISC[z]
          .AddTrack[X].generate;
        thergtrack.tracksrc := tplbufrgsub.ReleaseTemplate[t].Tracks.RGDISC[z]
          .AddTrack[X].tracksrc;
        thergtrack.Discsrc := tplbufrgsub.ReleaseTemplate[t].Tracks.RGDISC[z]
          .AddTrack[X].Discsrc;
      end;
    end;
  end;
  UpdateRGSubGenreContents;
end;

procedure TForm3.Button207Click(Sender: TObject);
begin
  theselectedRGsub.Clear;
  UpdateRGSubGenreContents;
end;

procedure TForm3.Button204Click(Sender: TObject);
begin
  theseltemplate := theselectedRGsub.Insert(tpllist.ItemIndex);
  theseltemplate.Description := '<NEW TEMPLATE>';
  UpdateRGSubGenreContents;
end;

procedure TForm3.tpltracksrcClick(Sender: TObject);
begin
  thergtrack.tracksrc := tpltracksrc.ItemIndex;
end;

procedure TForm3.tpldiscsrcClick(Sender: TObject);
begin
  thergtrack.Discsrc := tpldiscsrc.ItemIndex;
  tplUpdateDiscSrcTrackList(tpldiscsrc.ItemIndex);
end;

procedure TForm3.Button208Click(Sender: TObject);
var
  z, X, t: integer;
begin
  for X := 0 to theselectedRGsub.Count - 1 do
  begin

  end;

end;

procedure TForm3.Button209Click(Sender: TObject);
var
  z, t: integer;
begin
  oldtemplate := theseltemplate;

  theseltemplate := theselectedRGsub.add;
  theseltemplate.Description := oldtemplate.Description;
  theseltemplate.main := oldtemplate.main;
  theseltemplate.sub := oldtemplate.sub;
  theseltemplate.NameString := oldtemplate.NameString;
  theseltemplate.VersionParamAppend := oldtemplate.VersionParamAppend;
  theseltemplate.VocalsOnlyFlag := oldtemplate.VocalsOnlyFlag;
  for t := 0 to oldtemplate.Tracks.Count - 1 do
  begin
    thergdisc := theseltemplate.Tracks.add;
    for z := 0 to oldtemplate.Tracks.RGDISC[t].Count - 1 do
    begin
      thergtrack := thergdisc.add;
      thergtrack.versionname := oldtemplate.Tracks.RGDISC[t].AddTrack[z]
        .versionname;
      thergtrack.tracksrc := oldtemplate.Tracks.RGDISC[t].AddTrack[z].tracksrc;
      thergtrack.Discsrc := oldtemplate.Tracks.RGDISC[t].AddTrack[z].Discsrc;
      thergtrack.generate := oldtemplate.Tracks.RGDISC[t].AddTrack[z].generate;

    end;

  end;

  UpdateRGSubGenreContents;
end;

procedure TForm3.filternosubgenreClick(Sender: TObject);
begin
  UpdatePreDefBands;
end;

procedure TForm3.Button212Click(Sender: TObject);
var
  flabel: string;
  refdate: TDateTime;
  fmediatp: string;
  labelind: integer;
  cnt, t: integer;
begin
  form8.Show;
  debug('Creating releases for the artist.. ' + theband.Name);
  flabel := '';
  fmediatp := '';
  labelind := GetArtistLabelIndex(theband.Name, predefrecordlabels);

  if (strtodate(predefrecordlabels.RecordLabel[labelind].foundeddate) >
    encodedateday(theband.bandstartyear, 1)) then
    refdate := encodedateday(predefrecordlabels.RecordLabel[labelind]
      .FoundedYear, 1 + random(255))
  else

    refdate := encodedateday(theband.bandstartyear + random(5),
      1 + random(255));
  if forcelabel.Checked = True then
    flabel := forcelabellist.Text;
  if fmedia.Checked = True then
    fmediatp := fmediatype.Text;

  // therelease := predefreleases.Add;
  cnt := StrToInt(Inputbox('Enter count', 'Number of releases to make', '1'));
  debug('Starting releases from ' + datetimetostr(refdate));
  for t := 1 to cnt do
  begin

    therelease := DefaultReleaseGenerator_GenerateSingle(predefartists, '', '',
      theband.Name, predefsongs, predefreleases, predefrecordlabels, True,
      datetimetostr(refdate));
    refdate := incday(refdate, 1 + random(125));
  end;
  updatepredefsongs;
  RefreshReleases;
  UpdateReleaseCache(predefrecordlabels, predefreleases);
end;

procedure TForm3.Button35Click(Sender: TObject);
var
  i: integer;
  numremoved, Index: integer;
begin

  debug('Removing parent label dependencies...');
  numremoved := 0;
  for i := 0 to predefrecordlabels.Count - 1 do
  begin
    if predefrecordlabels.RecordLabel[i].parentlabel = Form3.RecordLabelList.
      selected.Text then
    begin
      predefrecordlabels.RecordLabel[i].parentlabel := '';
      debug('Removed record label: ' + predefrecordlabels.RecordLabel[i].Name);
      Inc(numremoved);
    end;
  end;

  if numremoved > 0 then
    debug(IntToStr(numremoved) + ' labels orphaned.');

  index := GetRecordLabelIndex(Form3.RecordLabelList.selected.Text);
  predefrecordlabels.Delete(index);
  debug('updating record label hash map..');
  BuildRecordLabelIndexMap(predefrecordlabels);

  UpdateRecordLabels;
  updaterecordlabellists;
end;

procedure ReleaseRefreshCoProducerList;
var
  t: integer;
begin
  Form3.relcoproducers.Clear;
  for t := 0 to therelease.ReleaseCredits.Count - 1 do

  begin
    Form3.relcoproducers.items.add
      (therelease.ReleaseCredits.ReleaseCoProducer[t].Text);
  end;

end;

procedure TForm3.Button97Click(Sender: TObject);
begin
  theproducer := therelease.ReleaseCredits.add;
  theproducer.concatenation := '&';
  theproducer.Text := '<New CoProducer>';
  ReleaseRefreshCoProducerList;
  UpdateSelectedRelease;
end;

procedure TForm3.relcoproducersClick(Sender: TObject);
begin
  theproducer := therelease.ReleaseCredits.ReleaseCoProducer
    [relcoproducers.ItemIndex];
  Form3.relcoproducerslist.ItemIndex := relcoproducerslist.items.IndexOf
    (theproducer.Text);
  Form3.coproducerrole.ItemIndex := coproducerrole.items.IndexOf
    (theproducer.Artistrole);
  Form3.concatenation.ItemIndex := Form3.concatenation.items.IndexOf
    (theproducer.concatenation);

end;

procedure TForm3.newaliasflagClick(Sender: TObject);
begin
  newaliasname.Enabled := newaliasflag.Checked;
  therelease.JointAlias := newaliasflag.Checked;
  UpdateSelectedRelease;
end;

procedure TForm3.newaliasnameKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  therelease.JointAliasName := newaliasname.Text;
  UpdateSelectedRelease;
end;

procedure TForm3.Button96Click(Sender: TObject);
begin
  therelease.ReleaseCredits.Delete(relcoproducers.ItemIndex);
  ReleaseRefreshCoProducerList;
  UpdateSelectedRelease;
end;

procedure TForm3.concatenationClick(Sender: TObject);
begin
  theproducer.concatenation := concatenation.Text;
  UpdateSelectedRelease;
end;

procedure TForm3.relcoproducerslistClick(Sender: TObject);
begin
  theproducer.Text := relcoproducerslist.Text;
  UpdateSelectedRelease;
end;

procedure TForm3.useonlyjointaliasClick(Sender: TObject);
begin
  therelease.useonlyjointalias := useonlyjointalias.Checked;
  UpdateSelectedRelease;
end;

procedure TForm3.TheAliasnameKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  thisalias.Text := TheAliasname.Text;
  if altaliases.ItemIndex <> -1 then
    altaliases.items[altaliases.ItemIndex] := TheAliasname.Text;

end;

procedure TForm3.AliasIsGroupClick(Sender: TObject);
begin
  editgrpbutton.Enabled := AliasIsGroup.Checked;
  thisalias.AliasIsGroup := AliasIsGroup.Checked;
end;

procedure TForm3.editgrpbuttonClick(Sender: TObject);
begin

  thegroup := thisalias.GroupMembers;
  GRPM_UpdateArtistList;
  UpdateItemsFromTheGroup;
  groupmemberseditor.showmodal;
  thisalias.GroupMembers := thegroup;
  grpmembersdisplay.Text := thegroup;
end;

procedure TForm3.hidegrpmembersClick(Sender: TObject);
begin
  thisalias.HideMembersInTitle := hidegrpmembers.Checked;
end;

procedure TForm3.searchtextKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  UpdatePreDefBands;
end;

procedure TForm3.vocalistonlyClick(Sender: TObject);
begin
  theband.VocalistOnlyFlag := vocalistonly.Checked;
end;

procedure TForm3.aliasprefClick(Sender: TObject);
begin
  theband.preferaliases := aliaspref.Checked;
end;

procedure TForm3.Button94Click(Sender: TObject);
var
  u: integer;
var
  X: TStrings;
begin

  X := TStringList.Create;
  for u := 0 to thisrandomtext.Count - 1 do
  begin
    X.add(thisrandomtext.RandomString[u]);

  end;

  X.SaveToFile('RandomStrings_' + thisrandomtext.id);
end;

procedure TForm3.demoqKeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
begin
  if demoq.Text <> '' then
    therecordlabel.DemoQualityMinimum := StrToInt(demoq.Text);
end;

procedure TForm3.agelimitKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  if agelimit.Text <> '' then
    therecordlabel.ArtistAgeLimit := StrToInt(agelimit.Text);
end;

procedure TForm3.aibutton_defunctClick(Sender: TObject);
begin
  GenericGPTApiDialog.prompt.Text :=
    'Generate an announcement for the record label ' + therecordlabel.Name +
    ' going defunct.';
  GenericGPTApiDialog.showmodal;
  if GenericGPTApiDialog.ModalResult = mrOk then
  begin
    therecordlabel.labeldefunctannouncement := GenericGPTApiDialog.ollamaResult.Text;
    labeldefunctannouncement.Text := therecordlabel.labeldefunctannouncement;
  end;
end;

procedure TForm3.aibutton_launchClick(Sender: TObject);
begin
  GenericGPTApiDialog.prompt.Text :=
    'Generate an announcement for the record label ' + therecordlabel.Name +
    ' being launched.';
  GenericGPTApiDialog.showmodal;
  if GenericGPTApiDialog.ModalResult = mrOk then
  begin
    therecordlabel.LabelLaunchMessage := GenericGPTApiDialog.ollamaResult.Text;
    labellaunchmsg.Text := therecordlabel.LabelLaunchMessage;
  end;
end;

procedure TForm3.aibutton_relaunchClick(Sender: TObject);
begin
  GenericGPTApiDialog.prompt.Text :=
    'Generate an announcement for the record label ' + therecordlabel.Name +
    ' being relaunched.';
  GenericGPTApiDialog.showmodal;
  if GenericGPTApiDialog.ModalResult = mrOk then
  begin
    therecordlabel.LabelRelaunchMessage := GenericGPTApiDialog.ollamaResult.Text;
    labellaunchmsg.Text := therecordlabel.LabelRelaunchMessage;
  end;

end;

function GetContractIndex(s: string; thelabel: IXMLRecordLabelType): integer;
var
  z: integer;
begin
  Result := -1;
  for z := 0 to thelabel.signedartists.Count - 1 do
  begin
    if thelabel.signedartists.Contract[z].Text = s then
    begin
      Result := z;
      exit;
    end;
  end;
end;

procedure TForm3.removecontractClick(Sender: TObject);
var
  thelabel: IXMLRecordLabelType;
var
  ind, reclabel: integer;
begin
  ind := GetRecordLabelIndex(reclabelstatus.Caption);
  if ind <> -1 then
  begin
    thelabel := predefrecordlabels.RecordLabel[ind];
    thelabel.signedartists.Delete(GetContractIndex(theband.Name, thelabel));
    reclabel := GetArtistLabelIndex(theband.Name, predefrecordlabels);
    if reclabel <> -1 then
    begin
      reclabelstatus.Caption := predefrecordlabels.RecordLabel[reclabel].Name;
      removecontract.Enabled := True;
    end
    else
    begin
      reclabelstatus.Caption := 'Unsigned';
      removecontract.Enabled := False;
    end;

  end;

end;

procedure UpdateBandScriptList;
var
  t: integer;
  filelist: TStrings;
begin
  Form3.BandScript.Clear;
  Form3.BandScript.items.add('<< NONE >>');
  filelist := TStringList.Create;
  advbuildfilelist(gamepath + '\data\Mods\' + modpath +
    '\Scripts\Game\AIScripts\*.dws', faAnyFile, filelist, amAny, [flRecursive]);
  for t := 0 to filelist.Count - 1 do
  begin
    Form3.BandScript.items.add(filelist[t]);
  end;

end;

procedure TForm3.Button95Click(Sender: TObject);
var
  reclabel: IXMLRecordLabelType;
  reclabelind, t: integer;
begin
  form45.labelselector.Clear;

  for t := 0 to predefrecordlabels.Count - 1 do
  begin
    if predefrecordlabels.RecordLabel[t].ReleasesMainGenre + ' / ' +
      predefrecordlabels.RecordLabel[t].ReleasesSubGenre = theband.bandmaingenre
      + ' / ' + theband.bandsubgenre then
    begin
      form45.labelselector.items.add(predefrecordlabels.RecordLabel[t].Name);
    end;

  end;

  form45.showmodal;

  if form45.ModalResult = mrOk then
  begin
    reclabelind := GetRecordLabelIndex(form45.labelselector.Text);
    reclabel := predefrecordlabels.RecordLabel[reclabelind];

    signartist(theband.Name, reclabel, predefartists, nil);
    if reclabelind <> -1 then
    begin
      reclabelstatus.Caption := predefrecordlabels.RecordLabel
        [reclabelind].Name;
      removecontract.Enabled := True;
    end
    else
    begin
      reclabelstatus.Caption := 'Unsigned';
      removecontract.Enabled := False;
    end;
  end;

end;

procedure TForm3.Button215Click(Sender: TObject);
begin
  (*
    openpicturedialog1.InitialDir := '.\data\GFX\CoverImages\Compilations';
    if OpenPictureDialog1.Execute then
    begin
    compnamescoverimg.picture.loadfromfile(openpicturedialog1.filename);
    thecompname.Cover_image := ExtractFileName(openpicturedialog1.filename);
    thecompname.Cover_filepattern := '';
    end;
  *)
  GFXLoader_ToggleCharacterCheck(False);
  GFXLoader_RestrictFolder('GFX\CoverImages\Compilations\');
  GFXLoader_RefreshVFSFolderList;
  if thecompname.Cover_image <> '' then
    GFXLoader_SetCurrentSelection(thecompname.Cover_image);
  form4.showmodal;
  if form4.ModalResult = mrOk then
  begin
    thecompname.Cover_image := selectedfilename;
    thecompname.Cover_filepattern := '';
    LoadImageFromVFS(selectedfullname, compnamescoverimg.picture);
  end;

end;

procedure TForm3.volfmtKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  thecompname.Cover_filepattern := volfmt.Text;
end;

procedure TForm3.preview_backClick(Sender: TObject);
begin
  debug('preview_volume = ' + IntToStr(preview_volume));
  if preview_volume > 1 then
    Dec(preview_volume)
  else if preview_volume = 1 then
    preview_volume := 1;
  LoadImageFromVFS('GFX\CoverImages\Compilations\' +
    format(thecompname.Cover_filepattern, [preview_volume]),
    compnamescoverimg.picture);
end;

procedure TForm3.preview_forwardClick(Sender: TObject);
begin
  debug('preview_volume = ' + IntToStr(preview_volume));
  if preview_volume < preview_max then
    Inc(preview_volume)
  else if preview_volume = preview_max then
    preview_volume := preview_max;
  LoadImageFromVFS('GFX\CoverImages\Compilations\' +
    format(thecompname.Cover_filepattern, [preview_volume]),
    compnamescoverimg.picture);
end;

procedure TForm3.BandScriptClick(Sender: TObject);
begin
  if BandScript.ItemIndex = 0 then
    theband.AIScript := ''
  else
    theband.AIScript := BandScript.Text;

end;

procedure TForm3.Button216Click(Sender: TObject);
begin
  UpdateBandScriptList;

  if theband.AIScript = '' then
    BandScript.ItemIndex := 0
  else
    BandScript.ItemIndex := BandScript.items.IndexOf(theband.AIScript);

end;

procedure TForm3.Button217Click(Sender: TObject);
var
  outputdata, Data: TStrings;
begin
  Data := TStringList.Create;
  outputdata := TStringList.Create;
  Data.LoadFromFile(gamepath +
    '\data\Mods\base\Scripts\Editor\AIScriptTemplate.dws');
  outputdata.Text := Data.Text;
  outputdata.Text := stringreplace(outputdata.Text, '%BANDNAME%', theband.Name,
    [rfReplaceAll]);
  outputdata.Text := stringreplace(outputdata.Text, '%BANDGENRE%',
    theband.bandmaingenre + ' / ' + theband.bandsubgenre, [rfReplaceAll]);
  outputdata.SaveToFile(gamepath + '\data\Mods\' + modpath +
    '\Scripts\Game\AIScripts\' + stringreplace(theband.Name, ' ', '_',
    [rfReplaceAll]) + '.dws');

  theband.AIScript := stringreplace(theband.Name, ' ', '_', [rfReplaceAll]
    ) + '.dws';
  RefreshScripts;
  if theband.AIScript = '' then
    BandScript.ItemIndex := 0
  else
    BandScript.ItemIndex := BandScript.items.IndexOf(theband.AIScript);
  MessageDlg(format('New script ''%s'' successfully created', [theband.AIScript]
    ), mtInformation, [mbOK], 0);
end;

procedure UpdateSceneGroupGenres;
var
  s, t: integer;
begin
  Form3.grpreleasegenres.Clear;
  for t := 0 to thescenegrp.ReleaseGenres.Count - 1 do
  begin
    Form3.grpreleasegenres.items.add(thescenegrp.ReleaseGenres.RelGenreData[t]);
  end;
  Form3.grpavailgenres.Clear;
  for t := 0 to GenreData.Count - 1 do
  begin
    for s := 0 to GenreData.genre[t].Count - 1 do
    begin
      if Form3.grpreleasegenres.items.IndexOf(GenreData.genre[t].Name + ' / ' +
        GenreData.genre[t].subgenre[s].Name) = -1 then
      begin
        Form3.grpavailgenres.items.add(GenreData.genre[t].Name + ' / ' +
          GenreData.genre[t].subgenre[s].Name);
      end;

    end;

  end;

end;

procedure ListGRPOutputs;
var
  t: integer;
  lstind: integer;
begin
  for t := 0 to Form3.outfmt.items.Count - 1 do

    Form3.outfmt.Checked[t] := False;

  for t := 0 to thescenegrp.OutputFormats.Count - 1 do
  begin
    lstind := Form3.outfmt.items.IndexOf(thescenegrp.OutputFormats.outfmt[t]);
    if lstind <> -1 then
    begin
      Form3.outfmt.Checked[lstind] := True;
    end;

  end;

end;

procedure ListGRPInputs;
var
  t: integer;
  lstind: integer;
begin
  for t := 0 to Form3.infmt.items.Count - 1 do

    Form3.infmt.Checked[t] := False;

  for t := 0 to thescenegrp.ReleaseFormats.Count - 1 do
  begin
    lstind := Form3.infmt.items.IndexOf(thescenegrp.ReleaseFormats.RelFMT[t]);
    if lstind <> -1 then
    begin
      Form3.infmt.Checked[lstind] := True;
    end;

  end;

end;

procedure TForm3.scenegrouplistClick(Sender: TObject);
begin
  if scenegrouplist.ItemIndex <> -1 then
  begin
    thescenegrp := predefscenegroups.SceneGroup[scenegrouplist.ItemIndex];
    scenegroupname.Text := thescenegrp.Name;
    grpabbr.Text := thescenegrp.Abbreviation;
    UpdateSceneGroupGenres;
    grpcomment.Text := thescenegrp.GroupComment;
    ListGRPInputs;
    ListGRPOutputs;
    UpdateProperReasonlist;
    UpdateGroupCommentslist;

    includecatalogno.Checked := thescenegrp.includecatalogno;
    maxwrapsize.Text := IntToStr(thescenegrp.NFOSettings.WordWrapWidth);
    maxdatalength.Text := IntToStr(thescenegrp.NFOSettings.MaxTitleLength);
    centeredtitlespace.Text :=
      IntToStr(thescenegrp.NFOSettings.CenteringLength);
    SkillLevel.position := thescenegrp.GroupSkill;
    nfotemplatetxt.Text := thescenegrp.NFOTemplate;
    nfotemplatetxt.Text := stringreplace(nfotemplatetxt.Text, #10, #13#10,
      [rfReplaceAll]);
  end;

end;

procedure TForm3.Button213Click(Sender: TObject);
begin
  thescenegrp.ReleaseGenres.add(grpavailgenres.items[grpavailgenres.ItemIndex]);
  UpdateSceneGroupGenres;
end;

procedure TForm3.Button214Click(Sender: TObject);
begin
  thescenegrp.ReleaseGenres.Delete(grpreleasegenres.ItemIndex);
  UpdateSceneGroupGenres;
end;

procedure TForm3.Button78Click(Sender: TObject);
begin
  thescenegrp := predefscenegroups.add;

  thescenegrp.Name := '<New group>';
  thescenegrp.NFOSettings.WordWrapWidth := 50;
  thescenegrp.NFOSettings.CenteringLength := 50;
  thescenegrp.NFOSettings.MaxTitleLength := 90;
  thescenegrp.GroupSkill := 5;
  thescenegrp.includecatalogno := False;
  UpdateSceneGroups;
end;

procedure TForm3.scenegroupnameKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  thescenegrp.Name := scenegroupname.Text;
  if scenegrouplist.ItemIndex <> -1 then
    scenegrouplist.items[scenegrouplist.ItemIndex] := thescenegrp.Name;

end;

procedure TForm3.grpabbrKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  thescenegrp.Abbreviation := grpabbr.Text;

end;

procedure TForm3.infmtClick(Sender: TObject);
var
  t: integer;
begin
  thescenegrp.ReleaseFormats.Clear;

  for t := 0 to infmt.items.Count - 1 do
  begin
    if infmt.Checked[t] = True then
      thescenegrp.ReleaseFormats.add(infmt.items[t]);
  end;

end;

procedure TForm3.outfmtClick(Sender: TObject);
var
  t: integer;
begin
  thescenegrp.OutputFormats.Clear;

  for t := 0 to outfmt.items.Count - 1 do
  begin
    if outfmt.Checked[t] = True then
      thescenegrp.OutputFormats.add(outfmt.items[t]);
  end;

end;

procedure TForm3.Button220Click(Sender: TObject);
var
  storedbitrate: integer;
  len: int64;
begin
  len := compressvbr(thesong.Length, 192, 'mp3', storedbitrate);
  MessageDlg(format('Result = %d bytes, bitrate == ' + IntToStr(storedbitrate),
    [len]), mtInformation, [mbOK], 0);
end;

procedure TForm3.Button221Click(Sender: TObject);
begin
  newscenerel := createscenerelease(therelease, predefscenegroups,
    predefscenereleases, predefrecordlabels, game_date, predefsongs);

  if newscenerel <> nil then
    MessageDlg('-- Scenerator Result --' + #13 + #10 + '' + #13 + #10 +
      'This release was done by ' + newscenerel.ReleaseGroup + #13 + #10 + '' +
      #13 + #10 + 'Format: ' + newscenerel.format + #13 + #10 + 'Name: ' +
      newscenerel.Name + #13 + #10 + 'Size: ' +
      fmtfilesize(newscenerel.totalsize) + ' source=' + newscenerel.ReleaseSrc,
      mtInformation, [mbOK], 0)
  else
    MessageDlg('-- Scenerator failed --' + #13 + #10 + '' + #13 + #10 +
      'No suitable groups found! ', mtWarning, [mbOK], 0);
  UpdateSceneReleases;
end;

procedure TForm3.grpcommentKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  thescenegrp.GroupComment := grpcomment.Text;
end;

procedure TForm3.Button222Click(Sender: TObject);
begin
  predefscenereleases.Clear;
  UpdateSceneReleases;
end;

procedure TForm3.Button224Click(Sender: TObject);
var
  Y, s, z, u: integer;
begin
  for s := 0 to releasetemplates.Count - 1 do
  begin
    for z := 0 to releasetemplates.MainGenreSection[s].Count - 1 do
    begin
      for Y := 0 to releasetemplates.MainGenreSection[s].SubGenreSection[z]
        .Count - 1 do
      begin
        for u := 0 to releasetemplates.MainGenreSection[s].SubGenreSection[z]
          .ReleaseTemplate[Y].Tracks.Count - 1 do
        begin
          debug('HOMO INIT ' + releasetemplates.MainGenreSection[s].Name + '->'
            + releasetemplates.MainGenreSection[s].SubGenreSection[z].Name +
            '->' + releasetemplates.MainGenreSection[s].SubGenreSection[z]
            .ReleaseTemplate[Y].Description);

          releasetemplates.MainGenreSection[s].SubGenreSection[z]
            .ReleaseTemplate[Y].Tracks.RGDISC[u].DigitallyMixed := False;
        end;
      end;
    end;

  end;
  debug('Init done.');
end;

procedure TForm3.appendversionparamClick(Sender: TObject);
begin
  theseltemplate.VersionParamAppend := appendversionparam.Checked;
end;

procedure TForm3.CheckBox9Click(Sender: TObject);
begin
  theseltemplate.VocalsOnlyFlag := vocalistonly.Checked;

end;

procedure TForm3.nfotemplatetxtKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  thescenegrp.NFOTemplate := nfotemplatetxt.Text;

end;

procedure TForm3.labelURLKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  therecordlabel.labelURL := labelURL.Text;
end;

procedure TForm3.scenerellistDblClick(Sender: TObject);
begin
  if scenerellist.selected = nil then
    exit;

  newscenerel := predefscenereleases.SceneRelease[scenerellist.selected.Index];
  showreleaseinfo(newscenerel, predefreleases, predefrecordlabels);
  form46.showmodal;

end;

procedure TForm3.Button223Click(Sender: TObject);
var
  t: integer;
begin
  for t := 0 to predefreleases.Count - 1 do
    predefreleases.Release[t].ReleaseStatus := 'Released';

end;

procedure TForm3.scenerateallClick(Sender: TObject);
var
  X, t: integer;
  numversionstocreate: integer;
begin
  debug('Scenerating --- ');
  for t := 0 to predefreleases.Count - 1 do
  begin

    newscenerel := createscenerelease(predefreleases.Release[t],
      predefscenegroups, predefscenereleases, predefrecordlabels,
      incday(strtodate(predefreleases.Release[t].ReleaseDate), random(5)),
      predefsongs);

  end;
  debug('DONE!');
  UpdateSceneReleases;
end;

function ReplaceMailChars(input: string): string;
var
  temp: string;
begin
  temp := input;
  temp := stringreplace(temp, ' / ', '', [rfReplaceAll]);
  temp := stringreplace(temp, ' ', '', [rfReplaceAll]);

  temp := stringreplace(temp, '+', '', [rfReplaceAll]);
  temp := stringreplace(temp, ',', '', [rfReplaceAll]);

  temp := stringreplace(temp, '!', '', [rfReplaceAll]);
  temp := stringreplace(temp, '&', '', [rfReplaceAll]);
  temp := stringreplace(temp, '�', 'a', [rfReplaceAll]);
  temp := stringreplace(temp, '�', 'A', [rfReplaceAll]);
  temp := stringreplace(temp, '�', 'o', [rfReplaceAll]);
  temp := stringreplace(temp, '�', 'O', [rfReplaceAll]);
  temp := stringreplace(temp, '�', 'A', [rfReplaceAll]);
  temp := stringreplace(temp, '�', 'a', [rfReplaceAll]);
  Result := temp;
end;

function ParseStringFromParenthesis(str: string): string;
var
  u: integer;
begin
  u := Pos('(', str) + 1;
  Result := '';
  if u = 0 then
  begin
    Result := '';
    exit;
  end;
  while str[u] <> ')' do
  begin
    Result := Result + str[u];
    Inc(u);
  end;
  // Debug('StringParse "'+str+'" = '+result);

end;

procedure TForm3.Button225Click(Sender: TObject);
var
  test: boolean;
  temp: string;
  homotemp, temp2: string;
  i: integer;
  t, z, X: integer;
begin
  for t := 0 to predefartists.Count - 1 do
  begin
    try

      test := predefartists.band[t].VocalistOnlyFlag;
    except
      on e: Exception do
      begin
        debug('ERROR! Variant cast homo paska for band ' +
          predefartists.band[t].Name);
      end;
    end;

    if (predefartists.band[t].Members.Count <= 1) and
      (predefartists.band[t].soloproject = 0) then
    begin
      debug('Corrected fucking incorrect homo solo project: ' +
        predefartists.band[t].Name);
      predefartists.band[t].soloproject := 1;
    end;
    X := 0;
    while X <= predefartists.band[t].Members.Count - 1 do
    begin
      if Pos('(', predefartists.band[t].Members.Artist[X].lastname) <> 0 then
      begin
        debug('Vittu perkele discogs homo name... fixing: ' + predefartists.band
          [t].Name + ' / ' + predefartists.band[t].Members.Artist[X].FirstName +
          ' ' + predefartists.band[t].Members.Artist[X].lastname);
        if Pos('&', predefartists.band[t].Members.Artist[X].lastname) <> 0 then
        begin
          debug('Found several vitun names.');
          temp2 := predefartists.band[t].Members.Artist[X].lastname;
          for i := 1 to wordcount(temp2, ['&']) do
          begin
            debug('String: ' + IntToStr(i) + ': ' + ParseStringFromParenthesis
              (trim(extractword(i, temp2, ['&']))));
          end;
        end
        else
        begin
          homotemp := predefartists.band[t].Members.Artist[X].lastname;
          // temp := copy(homotemp,pos('(',homotemp)+1, length(homotemp)-1);
          // Debug('Pos ) = '+inttostr());
          /// //Debug('Temp: == '+ParseStringFromParenthesis(homotemp));
          temp := ParseStringFromParenthesis(homotemp);
          predefartists.band[t].Members.Artist[X].FirstName :=
            extractword(1, temp, [' ']);
          predefartists.band[t].Members.Artist[X].lastname :=
            extractword(2, temp, [' ']);
          predefartists.band[t].Members.Artist[X].Handle :=
            predefartists.band[t].Members.Artist[X].FirstName;
        end;

        // predefartists.Band[t].Members.Artist[x].lastname :=ConvertDiscoGSArtistNameString(predefartists.Band[t].Members.Artist[x].lastname );
      end;
      if (predefartists.band[t].Members.Artist[X].FirstName = '') then
      begin
        debug('HOMON VITUN PERSE NULL PASKA NAME! HOMO PASKA FIXING!');
        predefartists.band[t].Members.Artist[X].FirstName := 'HOMO';

        predefartists.band[t].Members.Artist[X].lastname := 'PERSE';
        predefartists.band[t].Members.Artist[X].birthyear := 0;
        predefartists.band[t].Members.Artist[X].Inspiration := 0;
        predefartists.band[t].Members.Artist[X].BandLeader := 0;
        predefartists.band[t].Members.Artist[X].MemberJoinYear := 0;
        predefartists.band[t].Members.Artist[X].Turntables := 0;
        predefartists.band[t].Members.Artist[X].Playing := 0;
        predefartists.band[t].Members.Artist[X].StagePresence := 0;
        predefartists.band[t].Members.Artist[X].Mixing := 0;
        predefartists.band[t].Members.Artist[X].Composing := 0;
        predefartists.band[t].Members.Artist[X].Hardware := 0;
        predefartists.band[t].Members.Artist[X].Software := 0;
        predefartists.band[t].Members.Artist[X].business := 0;
        predefartists.band[t].Members.Artist[X].voice := 0;
        predefartists.band[t].Members.Artist[X].MemberWillLeaveBand := 0;
        predefartists.band[t].Members.Artist[X].MemberLeaveYear := 0;
        // predefartists.Band[t].Members.Delete(x);
      end;

      (* if (predefartists.Band[t].Members.Artist[x].BirthYear) <>
        (yearof(strtodate(predefartists.Band[t].Members.Artist[x].BirthDate)))
        then
        begin
        debug('Saatana Vittu! Birth date and birth year out of sync, changing year to year of birthdate');
        predefartists.Band[t].Members.Artist[x].BirthYear :=
        yearof(strtodate(predefartists.Band[t].Members.Artist[x].BirthDate));
        debug('it is now: ' + IntToStr(
        predefartists.Band[t].Members.Artist[x].BirthYear));
        end; *)

      (* if predefartists.Band[t].Members.Artist[x].MemberJoinYear <
        predefartists.Band[t].BandStartYear then
        begin
        predefartists.Band[t].Members.Artist[x].MemberJoinYear :=
        predefartists.Band[t].BandStartYear;
        debug('Corrected incorrect member join year for ' +
        predefartists.Band[t].Members.Artist[x].FirstName + ' ' +
        predefartists.Band[t].Members.Artist[x].LastName);
        end; *)

      if predefartists.band[t].Members.Artist[X].FavouriteGenre = '' then
      begin
        debug(predefartists.band[t].Members.Artist[X].FirstName + ' ' +
          predefartists.band[t].Members.Artist[X].lastname + ' of ' +
          predefartists.band[t].Name +
          ' has null favourite genre, using band genre');
        predefartists.band[t].Members.Artist[X].FavouriteGenre :=
          predefartists.band[t].bandmaingenre + ' / ' + predefartists.band[t]
          .bandsubgenre;
      end;
      if predefartists.band[t].Members.Artist[X].Country = '' then
      begin
        debug('Null country detected!');
        predefartists.band[t].Members.Artist[X].Country := 'United States';

      end;
      if predefartists.band[t].Members.Artist[X].email = '' then
      begin
        debug(predefartists.band[t].Members.Artist[X].FirstName + ' ' +
          predefartists.band[t].Members.Artist[X].lastname + ' of ' +
          predefartists.band[t].Name + ' has NULL FUCKING EMAIL!');
        predefartists.band[t].Members.Artist[X].email :=
          lowercase(predefartists.band[t].Members.Artist[X].FirstName +
          predefartists.band[t].Members.Artist[X].lastname + '@gmail.com');
        debug('Result: ' + predefartists.band[t].Members.Artist[X].email);

        predefartists.band[t].Members.Artist[X].email :=
          ReplaceMailChars(predefartists.band[t].Members.Artist[X].email);
      end;
      Inc(X);
    end;

  end;
end;

procedure TForm3.Button226Click(Sender: TObject);
var
  t: integer;
begin
  CSel_UpdateCountryList;
  choosecountry.showmodal;
  for t := 0 to theband.Members.Count - 1 do
  begin
    theband.Members.Artist[t].Country := chosencountry;
    theband.Members.Artist[t].City := chosencity;
  end;
  refreshBandData;

end;

procedure TForm3.Button227Click(Sender: TObject);
var
  X, Y, z: integer;
begin
  for X := 0 to thecompilationnames.Count - 1 do
  begin
    for Y := 0 to thecompilationnames.compnamegroup[X].Count - 1 do
    begin
      for z := 0 to thecompilationnames.compnamegroup[X].LabelNamePool[Y]
        .Count - 1 do
      begin
        // thecompilationnames.CompNameGroup[x].LabelNamePool[y].Compilation
        // [z].Minimum_tracks := -1;
        // thecompilationnames.CompNameGroup[x].LabelNamePool[y].Compilation
        // [z].Maximum_tracks := -1;
        thecompilationnames.compnamegroup[X].LabelNamePool[Y].Compilation[z]
          .Allowexclusives := False;
        thecompilationnames.compnamegroup[X].LabelNamePool[Y].Compilation[z]
          .Max_exclusives := 0;

      end;

    end;

  end;

end;

procedure TForm3.labelsamplerClick(Sender: TObject);
begin
  thecompname.Labelsamplerflag := labelsampler.Checked;

end;

procedure TForm3.oneshotClick(Sender: TObject);
begin
  thecompname.Oneshotcomp := oneshot.Checked;
  Edit14.Enabled := (oneshot.Checked = False);
end;

procedure TForm3.Button228Click(Sender: TObject);
var
  t: integer;
begin
  for t := 0 to predefscenegroups.Count - 1 do
  begin
    debug('Setting flags for ' + predefscenegroups.SceneGroup[t].Name);
    predefscenegroups.SceneGroup[t].GroupSkill := 5;

  end;
  debug('>> All Done <<');
end;

procedure TForm3.includecatalognoClick(Sender: TObject);
begin
  thescenegrp.includecatalogno := includecatalogno.Checked;

end;

procedure TForm3.Button229Click(Sender: TObject);
var
  t: integer;
  labelindex: TStringList;
begin
  labelindex := TStringList.Create;
  labelindex.Sorted := True;
  for t := 0 to predefrecordlabels.Count - 1 do
  begin
    if (predefrecordlabels.RecordLabel[t].labelURL <> '') and
      (DirectoryExists(gamepath + '\Data\Web\LabelSites\' +
      predefrecordlabels.RecordLabel[t].labelURL) = False) then
    begin
      // Each label has a website template that contains the following:

      // -Label Information
      // -Artists
      // -Releases
      // -Contact info

      // The website is generated by the in-game web engine
      // when the site is visited
      // so that it is always up to date

      // Also a website tester should be added
      // to the editor

      MkDir(extractfiledir(ParamStr(0)) + '\Data\Web\LabelSites\' +
        predefrecordlabels.RecordLabel[t].labelURL);
      MkDir(extractfiledir(ParamStr(0)) + '\Data\Web\LabelSites\' +
        predefrecordlabels.RecordLabel[t].labelURL + '\Template');
      MkDir(extractfiledir(ParamStr(0)) + '\Data\Web\LabelSites\' +
        predefrecordlabels.RecordLabel[t].labelURL + '\Images');

    end
    else
      debug(predefrecordlabels.RecordLabel[t].Name +
        ' already has template or no website exists');
    labelindex.add(predefrecordlabels.RecordLabel[t].labelURL + ' = ' +
      predefrecordlabels.RecordLabel[t].Name);
  end;
  labelindex.SaveToFile(extractfiledir(ParamStr(0)) +
    '\Data\Web\LabelSites\labelindex.txt');
end;

procedure TForm3.Button230Click(Sender: TObject);
var
  url: string;
  res: boolean;
begin
  Form24.DisplayWaitScreen('Updating web page, please wait...', False,
    False, False);
//  res := GenerateRecordLabelWebsite(therecordlabel, predefrecordlabels,
//    predefartists, predefreleases, predefsongs, game_date);
  Form24.HideWaitScreen;
  if res = True then
  begin
    // form15.Caption := 'Web Browser';
    // form15.Label1.Caption := 'Record Label Website - ' + therecordlabel.Name;
    url := 'file://' + gamepath + '\Data\Web\LabelSites\' +
      therecordlabel.labelURL + '\index.html';
    webbrowserwnd.chrm1.load(url);
    webbrowserwnd.showmodal;
  end
  else
    MessageDlg('This label does not have a website set up yet.', mtInformation,
      [mbOK], 0);

end;

procedure TForm3.usesinglerelcodeClick(Sender: TObject);
begin
  therecordlabel.UseSingleReleaseCode := usesinglerelcode.Checked;
end;

procedure TForm3.Button210Click(Sender: TObject);
var
  tempversionname, tempgenerate, temptext: string;
  tempdiscsrc, temptracksrc: integer;
  oldindex: integer;
begin
  oldindex := tpltracklist.ItemIndex;
  tempversionname := thergdisc.AddTrack[tpltracklist.ItemIndex].versionname;
  tempgenerate := thergdisc.AddTrack[tpltracklist.ItemIndex].generate;
  temptracksrc := thergdisc.AddTrack[tpltracklist.ItemIndex].tracksrc;
  tempdiscsrc := thergdisc.AddTrack[tpltracklist.ItemIndex].Discsrc;
  temptext := thergdisc.AddTrack[tpltracklist.ItemIndex].Text;

  thergdisc.AddTrack[tpltracklist.ItemIndex].versionname :=
    thergdisc.AddTrack[tpltracklist.ItemIndex - 1].versionname;
  thergdisc.AddTrack[tpltracklist.ItemIndex].generate := thergdisc.AddTrack
    [tpltracklist.ItemIndex - 1].generate;
  thergdisc.AddTrack[tpltracklist.ItemIndex].tracksrc := thergdisc.AddTrack
    [tpltracklist.ItemIndex - 1].tracksrc;
  thergdisc.AddTrack[tpltracklist.ItemIndex].Discsrc := thergdisc.AddTrack
    [tpltracklist.ItemIndex - 1].Discsrc;
  thergdisc.AddTrack[tpltracklist.ItemIndex].Text := thergdisc.AddTrack
    [tpltracklist.ItemIndex - 1].Text;
  debug('new rg track disc ' + IntToStr(tpldisclist.ItemIndex) + ' / ' +
    IntToStr(tpltracklist.ItemIndex) + ': ' + thergtrack.generate);

  debug('copy from rg temp disc ' + IntToStr(tpldisclist.ItemIndex) + ' / ' +
    IntToStr(tpltracklist.ItemIndex - 1) + ': ' + tempgenerate);
  thergdisc.AddTrack[tpltracklist.ItemIndex - 1].versionname := tempversionname;
  thergdisc.AddTrack[tpltracklist.ItemIndex - 1].generate := tempgenerate;
  thergdisc.AddTrack[tpltracklist.ItemIndex - 1].tracksrc := temptracksrc;
  thergdisc.AddTrack[tpltracklist.ItemIndex - 1].Discsrc := tempdiscsrc;
  thergdisc.AddTrack[tpltracklist.ItemIndex - 1].Text := temptext;
  tplUpdateDiscTrackList(tpldisclist.ItemIndex);
  tpltracklist.SetFocus;
  tpltracklist.ItemIndex := oldindex - 1;
end;

procedure TForm3.Button211Click(Sender: TObject);
var
  tempversionname, tempgenerate, temptext: string;
  tempdiscsrc, temptracksrc: integer;
  oldindex: integer;
begin
  oldindex := tpltracklist.ItemIndex;
  tempversionname := thergdisc.AddTrack[tpltracklist.ItemIndex].versionname;
  tempgenerate := thergdisc.AddTrack[tpltracklist.ItemIndex].generate;
  temptracksrc := thergdisc.AddTrack[tpltracklist.ItemIndex].tracksrc;
  tempdiscsrc := thergdisc.AddTrack[tpltracklist.ItemIndex].Discsrc;
  temptext := thergdisc.AddTrack[tpltracklist.ItemIndex].Text;

  thergdisc.AddTrack[tpltracklist.ItemIndex].versionname :=
    thergdisc.AddTrack[tpltracklist.ItemIndex + 1].versionname;
  thergdisc.AddTrack[tpltracklist.ItemIndex].generate := thergdisc.AddTrack
    [tpltracklist.ItemIndex + 1].generate;
  thergdisc.AddTrack[tpltracklist.ItemIndex].tracksrc := thergdisc.AddTrack
    [tpltracklist.ItemIndex + 1].tracksrc;
  thergdisc.AddTrack[tpltracklist.ItemIndex].Discsrc := thergdisc.AddTrack
    [tpltracklist.ItemIndex + 1].Discsrc;
  thergdisc.AddTrack[tpltracklist.ItemIndex].Text := thergdisc.AddTrack
    [tpltracklist.ItemIndex + 1].Text;
  debug('new rg track disc ' + IntToStr(tpldisclist.ItemIndex) + ' / ' +
    IntToStr(tpltracklist.ItemIndex) + ': ' + thergtrack.generate);

  debug('copy from rg temp disc ' + IntToStr(tpldisclist.ItemIndex) + ' / ' +
    IntToStr(tpltracklist.ItemIndex + 1) + ': ' + tempgenerate);
  thergdisc.AddTrack[tpltracklist.ItemIndex + 1].versionname := tempversionname;
  thergdisc.AddTrack[tpltracklist.ItemIndex + 1].generate := tempgenerate;
  thergdisc.AddTrack[tpltracklist.ItemIndex + 1].tracksrc := temptracksrc;
  thergdisc.AddTrack[tpltracklist.ItemIndex + 1].Discsrc := tempdiscsrc;
  thergdisc.AddTrack[tpltracklist.ItemIndex + 1].Text := temptext;
  tplUpdateDiscTrackList(tpldisclist.ItemIndex);
  tpltracklist.SetFocus;
  tpltracklist.ItemIndex := oldindex + 1;

end;

procedure TForm3.useremixtitlegenClick(Sender: TObject);
begin
  if useremixtitlegen.Checked = False then
  begin
    remixtitlesrcid.ItemIndex := 0;
    theband.RemixTitleGeneratorID := '';
    remixtitlesrcid.Enabled := False;

  end
  else
    remixtitlesrcid.Enabled := True;

end;

procedure TForm3.remixtitlesrcidClick(Sender: TObject);
begin
  if remixtitlesrcid.ItemIndex > 0 then
    theband.RemixTitleGeneratorID := remixtitlesrcid.Text
  else
    theband.RemixTitleGeneratorID := '';

end;

procedure TForm3.Button234Click(Sender: TObject);
var
  t: integer;
begin
  for t := 0 to predefartists.Count - 1 do
  begin
    if (predefartists.band[t].bandmaingenre = theband.bandmaingenre) and
      (predefartists.band[t].bandsubgenre = theband.bandsubgenre) and
      (theband.Name <> predefartists.band[t].Name) and
      (predefartists.band[t].RemixTitleGeneratorID = '') then
    begin
      debug('Setting ' + theband.RemixTitleGeneratorID + ' for ' +
        predefartists.band[t].Name);
      predefartists.band[t].RemixTitleGeneratorID :=
        theband.RemixTitleGeneratorID;
    end;

  end;

end;

procedure TForm3.Button235Click(Sender: TObject);
var
  X, u: integer;
begin

  for u := 0 to predefartists.Count - 1 do
  begin
    for X := 0 to predefartists.band[u].Members.Count - 1 do
    begin
      predefartists.band[u].Members.Artist[X].email := '';
    end;
  end;

end;

procedure TForm3.Button236Click(Sender: TObject);
var
  numf: integer;
  f: file;
  outputfilename: string;
  X: integer;
begin
  form8.Show;
  for X := 0 to textdblist.items.Count - 1 do
  begin
    TextDBXML.filename := gamepath + '\data\Mods\' + modpath + '\TextDB\' +
      TextDBStringToFileName(textdblist.items[X]);
    currentTextDB := GetTextDB(TextDBXML);
    outputfilename := changefileext(TextDBStringToFileName(textdblist.items[X]),
      '.textdb');

    debug('Compiling ' + textdblist.items[X] + ' to ' + outputfilename);
    CompileTextDB(currentTextDB, gamepath + '\Data\Mods\' + modpath +
      '\BinaryData\' + outputfilename);
  end;
  form8.hide;
  chdir(gamepath + '\Data\Mods\' + modpath);
  Form24.DisplayWaitScreen('Generating archive...', True, True, True);
  createnewpackfile(f, gfxpackfile, 'ElektroManiaEditor',
    'GlobalTextDB.packfile');
  gfxpackfile.packdescription := 'ElektroMania Binary TextDB Database';
  Form24.LogMessage('Adding Binary TextDB data');
  addfileswithwildcard(gfxpackfile, 'BinaryData\*.textdb', numf, False);
  writeheader(f, gfxpackfile);
  chdir(extractfiledir(ParamStr(0)));
  Form24.HideWaitScreen;

end;

procedure TForm3.Generatescriptcodeforaliases1Click(Sender: TObject);
var
  X: integer;
  scriptcode: TStrings;
begin
  scriptcode := TStringList.Create;
  if theband <> nil then
  begin
    for X := 0 to theband.alt_aliases.Count - 1 do
    begin
      if theband.alt_aliases.Alias[X].Diff_genre = True then
      begin
        scriptcode.add('// Genre: ' + theband.alt_aliases.Alias[X]
          .GenreOverride);
      end;

      scriptcode.add('if artistname = ''' + theband.alt_aliases.Alias[X].Text +
        ''' then');
      scriptcode.add('     begin');
      scriptcode.add('     // insert event code here');

      if X < theband.alt_aliases.Count - 1 then
        scriptcode.add('     end else')
      else
        scriptcode.add('     end');

    end;

  end;
  clipboard.AsText := scriptcode.Text;
  MessageDlg('The following code was copied to the clipboard:' + #13 + #10 + ''
    + #13 + #10 + scriptcode.Text, mtInformation, [mbOK], 0);
  scriptcode.Free;
end;

procedure TForm3.Button237Click(Sender: TObject);
var
  flabel: string;
  refdate: TDateTime;
  fmediatp: string;
  labelind: integer;
  cnt, t: integer;
begin
  form8.Show;
  debug('Creating releases for the artist.. ' + theband.Name);
  flabel := '';
  fmediatp := '';
  labelind := GetArtistLabelIndex(theband.Name, predefrecordlabels);

  if (strtodate(predefrecordlabels.RecordLabel[labelind].foundeddate) >
    encodedateday(theband.bandstartyear, 1)) then
    refdate := encodedateday(predefrecordlabels.RecordLabel[labelind]
      .FoundedYear, 1 + random(255))
  else

    refdate := encodedateday(theband.bandstartyear + random(5),
      1 + random(255));
  if forcelabel.Checked = True then
    flabel := forcelabellist.Text;
  if fmedia.Checked = True then
    fmediatp := fmediatype.Text;

  // therelease := predefreleases.Add;
  cnt := StrToInt(Inputbox('Enter count', 'Number of releases to make', '1'));
  debug('Starting releases from ' + datetimetostr(refdate));
  for t := 1 to cnt do
  begin

    therelease := DefaultReleaseGenerator_GenerateAlbum(predefartists, '', '',
      theband.Name, predefsongs, predefreleases, predefrecordlabels, True,
      datetimetostr(refdate));
    refdate := incday(refdate, 1 + random(125));
  end;
  updatepredefsongs;
  RefreshReleases;
  UpdateReleaseCache(predefrecordlabels, predefreleases);
end;

procedure TForm3.folderlistClick(Sender: TObject);
begin
  RefreshVFSFolderContents(folderlist.items[folderlist.ItemIndex]);
end;

procedure TForm3.filelistClick(Sender: TObject);
begin
  vfs_cleanup(globalgfx, gamepath + '\Data\Temp');
 // GetImageFromDatabaseIMG32(folderlist.items[folderlist.ItemIndex] +
 //   filelist.items[filelist.ItemIndex], Image321, Image321);
end;

procedure ListMods;
var
  i: integer;
  dirlist: TStrings;
begin
  chdir(gamepath + '\Data\Mods');
  dirlist := TStringList.Create;
  Form3.modlist.Clear;
  advbuildfilelist('*.', faDirectory, dirlist, amAny, []);
  for i := 0 to dirlist.Count - 1 do
  begin
    if (dirlist[i] <> '.') and (dirlist[i] <> '..') then
      Form3.modlist.items.add(dirlist[i]);
  end;
  chdir(gamepath);
  Form3.currentmod.Caption := 'Data\Mods\' + modpath;
end;

function GetIndexForSongName(grp: IXMLSongNameGroupType; Name: string): integer;
var
  t: integer;
begin
  Result := -1;
  for t := 0 to grp.Count - 1 do
  begin
    if Name = grp.Name[t] then
    begin
      Result := t;
      exit;
    end;
  end;
end;

procedure UpdateModGFX_Silent;
var
  numf: integer;
  f: file;
begin
  // console_output := Form24.detaillog.Lines;
  chdir(gamepath + '\Data\Mods\' + modpath);
  createnewpackfile(f, modpackfile, 'ElektroManiaEditor',
    'gfx_' + modpath + '.packfile');
  modpackfile.packdescription := 'ElektroMania Mod Graphics Database - [' +
    modpath + ']';
  addfileswithwildcard(modpackfile, 'GFX\*.jpeg', numf, True);
  addfileswithwildcard(modpackfile, 'GFX\*.gif', numf, True);
  addfileswithwildcard(modpackfile, 'GFX\*.jpg', numf, True);
  addfileswithwildcard(modpackfile, 'GFX\*.png', numf, True);
  debug('Writing header...');
  writeheader(f, modpackfile);
  chdir(extractfiledir(ParamStr(0)));
  Form24.LogMessage('DeInitGFXLoader()');
  DeInitModGFX;
  Form24.LogMessage('Reloading GFX data..');
  InitModGFX;
  RefreshVFSFolderList;

end;

procedure UpdatePhotosDatabase;
var
  z: file;
  numf: integer;
begin

  chdir(gamepath + '\Data');
  // Make photos their own
  // pack file because I want it to be faster
  createnewpackfile(z, photospackfile, 'ElektroManiaEditor',
    'ArtistPhotosResource.packfile');
  Form24.LogMessage('Adding male photos...');
  addfileswithwildcard(photospackfile, 'GFX\Photos\Male\*.*', numf, False);

  Form24.UpdateProgress(2);
  Form24.LogMessage('Adding female photos...');
  addfileswithwildcard(photospackfile, 'GFX\Photos\Female\*.*', numf, False);
  writeheader(z, photospackfile);
  closevfshandle(z);
  chdir(extractfiledir(ParamStr(0)));
  Form24.LogMessage('DeInitGFXLoader()');
  DeInitGFXLoader;
  DeInitModGFX;
  Form24.LogMessage('Reloading GFX data..');
  InitGFXLoader(gfxpackfile);
  InitModGFX;
  RefreshVFSFolderList;

end;

procedure TForm3.Button238Click(Sender: TObject);
var
  zf, t: integer;
  matchfound: boolean;
  indexes: array of string;
  indexcnt: integer;
  temp: string;
begin
  form8.Show;
  form8.Memo1.Lines.Clear;
  matchfound := False;
  indexcnt := 0;

  for t := 0 to thesongnamegrp.Count - 1 do
  begin
    matchfound := False;
    temp := thesongnamegrp.Name[t];
    (*
    if matchesmask(temp, '* 19??*') then
    begin
      debug('song name ' + temp + ' contains a YEAR 19xx!');
      matchfound := True;
    end;

    if matchesmask(temp, '*--repack*') then
    begin
      debug('song name ' + temp + ' contains a scene note shit "repack"!');
      matchfound := True;
    end;

    if matchesmask(temp, '* ''??*') then
    begin
      debug('song name ' + temp + ' contains a 2 char YEAR!');
      matchfound := True;
    end;

    if matchesmask(temp, '* 20??*') then
    begin
      debug('song name ' + temp + ' contains a YEAR 2xxx!');
      matchfound := True;
    end;

    if Pos('dvd ', lowercase(temp)) <> 0 then
    begin
      debug('song name ' + temp + ' contains keyword DVD!');
      matchfound := True;
    end;
    if Pos('live ', lowercase(temp)) <> 0 then
    begin
      debug('song name ' + temp + ' contains keyword LIVE!');
      matchfound := True;
    end;
    if Pos('part ', lowercase(temp)) <> 0 then
    begin
      debug('song name ' + temp + ' contains keyword PART!');
      matchfound := True;
    end;
    if Pos('chapter ', lowercase(temp)) <> 0 then
    begin
      debug('song name ' + temp + ' contains keyword CHAPTER!');
      matchfound := True;
    end;
    if Pos('dvd', lowercase(temp)) <> 0 then
    begin
      debug('song name ' + temp + ' contains keyword DVD!');
      matchfound := True;
    end;
    if Pos('cd', lowercase(temp)) <> 0 then
    begin
      debug('song name ' + temp + ' contains keyword CD!');
      matchfound := True;
    end;

    if Pos('cd', lowercase(temp)) <> 0 then
    begin
      debug('song name ' + temp + ' contains keyword CD!');
      matchfound := True;
    end;

    if Pos(' ft.', lowercase(temp)) <> 0 then
    begin
      debug('song name ' + temp + ' contains keyword FT!');
      matchfound := True;
    end;
    if Pos(' feat.', lowercase(temp)) <> 0 then
    begin
      debug('song name ' + temp + ' contains keyword FEAT!');
      matchfound := True;
    end;
    if Pos(' vs ', lowercase(temp)) <> 0 then
    begin
      debug('song name ' + temp + ' contains keyword VS!');
      matchfound := True;
    end;
    if Pos(' rmx', lowercase(temp)) <> 0 then
    begin
      debug('song name ' + temp + ' contains keyword RMX!');
      matchfound := True;
    end;
    if Pos(' remix', lowercase(temp)) <> 0 then
    begin
      debug('song name ' + temp + ' contains keyword REMIX!');
      matchfound := True;
    end;
    if Pos(' mix', lowercase(temp)) <> 0 then
    begin
      debug('song name ' + temp + ' contains keyword MIX!');
      matchfound := True;
    end; *)
    if matchfound = True then
    begin
      setlength(indexes, indexcnt + 1);
      indexes[indexcnt] := temp;
      Inc(indexcnt);
    end;

  end;
  if indexcnt > 0 then
  begin

    for t := 0 to indexcnt - 1 do
    begin
      debug('confirm delete of junk entry: ' + indexes[t]);
      if MessageDlg('Delete entry "' + indexes[t] + '"?', mtWarning,
        [mbYes, mbNo], 0) = mrYes then
      begin
        zf := GetIndexForSongName(thesongnamegrp, indexes[t]);
        thesongnamegrp.Delete(zf);
        debug('deleted ' + indexes[t]);
      end;
    end;
    updatesongnamelist;
  end;
end;

procedure TForm3.UpdateGraphicsDatabase1Click(Sender: TObject);
var
  numf: integer;

  z, f: file;
begin
  // console_output := Form24.detaillog.Lines;
  chdir(gamepath + '\Data');
  Form24.DisplayWaitScreen('Generating archive...', True, True, True);
  Form24.SetMax(5);
  createnewpackfile(f, gfxpackfile, 'ElektroManiaEditor', 'GlobalGFX.packfile');
  gfxpackfile.packdescription := 'ElektroMania Global Graphics Database';

  Form24.UpdateProgress(0);
  Form24.LogMessage('Adding product images...');
  addfileswithwildcard(gfxpackfile, 'GFX\ProductImages\*.*', numf, False);
  Form24.UpdateProgress(1);
  Form24.UpdateProgress(3);
  Form24.LogMessage('Adding cover images...');
  addfileswithwildcard(gfxpackfile, 'GFX\CoverImages\*.*', numf, False);
  addfileswithwildcard(gfxpackfile, 'GFX\CoverImages\Compilations\*.*',
    numf, False);
  Form24.UpdateProgress(4);
  Form24.LogMessage('Adding mod title images...');
  addfileswithwildcard(gfxpackfile, 'GFX\ModImages\*.*', numf, False);
  Form24.LogMessage('Adding band logos...');
  addfileswithwildcard(gfxpackfile, 'GFX\BandLogos\*.jpg', numf, False);
  addfileswithwildcard(gfxpackfile, 'GFX\BandLogos\*.jpeg', numf, False);
  addfileswithwildcard(gfxpackfile, 'GFX\BandLogos\*.png', numf, False);
  addfileswithwildcard(gfxpackfile, 'GFX\BandLogos\*.gif', numf, False);
  Form24.LogMessage('Adding record label logos...');
  addfileswithwildcard(gfxpackfile, 'GFX\RecordLabelLogos\*.jpg', numf, False);
  addfileswithwildcard(gfxpackfile, 'GFX\RecordLabelLogos\*.jpeg', numf, False);
  addfileswithwildcard(gfxpackfile, 'GFX\RecordLabelLogos\*.png', numf, False);
  addfileswithwildcard(gfxpackfile, 'GFX\RecordLabelLogos\*.gif', numf, False);
  Form24.LogMessage('Adding misc images...');
  addfileswithwildcard(gfxpackfile, 'GFX\Misc\*.jpg', numf, False);
  addfileswithwildcard(gfxpackfile, 'GFX\Misc\*.png', numf, False);
  Form24.UpdateProgress(5);
  writeheader(f, gfxpackfile);

  closevfshandle(f);

  chdir(gamepath + '\Data');
  // Make photos their own
  // pack file because I want it to be faster
  createnewpackfile(z, photospackfile, 'ElektroManiaEditor',
    'ArtistPhotosResource.packfile');
  Form24.LogMessage('Adding male photos...');
  addfileswithwildcard(photospackfile, 'GFX\Photos\Male\*.*', numf, False);

  Form24.UpdateProgress(2);
  Form24.LogMessage('Adding female photos...');
  addfileswithwildcard(photospackfile, 'GFX\Photos\Female\*.*', numf, False);
  writeheader(z, photospackfile);
  closevfshandle(z);
  chdir(extractfiledir(ParamStr(0)));
  Form24.LogMessage('DeInitGFXLoader()');
  DeInitGFXLoader;
  DeInitModGFX;
  Form24.LogMessage('Reloading GFX data..');
  InitGFXLoader(gfxpackfile);
  InitModGFX;
  RefreshVFSFolderList;
  Form24.HideWaitScreen;
end;

procedure TForm3.TestWebBrowser1Click(Sender: TObject);
begin
  InitBrowser;
  mode := 'predefined';
  debug('Show form');
  webbrowserwnd.showmodal;
end;

procedure TForm3.UpdateXMLDatabase1Click(Sender: TObject);
var
  numf: integer;
  f: file;
begin
  chdir(gamepath + '\Data\Mods\' + modpath);
  Form24.DisplayWaitScreen('Generating archive...', True, True, True);
  createnewpackfile(f, gfxpackfile, 'ElektroManiaEditor', 'GlobalXML.packfile');
  gfxpackfile.packdescription := 'ElektroMania Global XML Database';
  Form24.LogMessage('Adding global XML data');
  addfileswithwildcard(gfxpackfile, 'XML\*.xml', numf, False);
  Form24.LogMessage('Adding global MusicShops data');
  addfileswithwildcard(gfxpackfile, 'MusicShops\*.xml', numf, False);
  Form24.LogMessage('Adding global Equipment data');
  addfileswithwildcard(gfxpackfile, 'Equipment\*.xml', numf, False);
  Form24.LogMessage('Adding global TextDB data');
  addfileswithwildcard(gfxpackfile, 'TextDB\*.xml', numf, False);
  writeheader(f, gfxpackfile);
  chdir(extractfiledir(ParamStr(0)));
  Form24.HideWaitScreen;

end;

procedure TForm3.UseAIForDescriptionsClick(Sender: TObject);
begin
  therecordlabel.GenerateAIHypeText := UseAIForDescriptions.Checked;
end;

procedure CreateFolderWithDescriptiontextfile(Description: string;
  target: string);
var
  X: TStrings;
begin
  X := TStringList.Create;
  X.Text := Description;
  MkDir(target);
  X.SaveToFile(target + '\folder_description.txt');
end;

procedure TForm3.Button182Click(Sender: TObject);
var
  oldpath, newmodname: string;
  numf: integer;
  f: file;
  outputfilename: string;
  X: integer;
begin
  if modpath <> 'base' then
  begin
    MessageDlg('mod path is not "base", so' + #13 + #10 +
      'changing it to base now.', mtWarning, [mbOK], 0);
  end;

  newmodname := Inputbox('Enter name for the new modification',
    'Create new mod', '');
  debug('Creating folders ->');
  MkDir(gamepath + '\Data\Mods\' + newmodname);
  CreateFolderWithDescriptiontextfile('This folder holds all binary data.',
    gamepath + '\Data\Mods\' + newmodname + '\BinaryData');
  CreateFolderWithDescriptiontextfile
    ('This folder is the master folder for scripts used in the game.',
    gamepath + '\Data\Mods\' + newmodname + '\Scripts');
  CreateFolderWithDescriptiontextfile
    ('This is the folder that contains in-game scripts, such as AIScripts, equipment scripts and dialogue files.',
    gamepath + '\Data\Mods\' + newmodname + '\Scripts\Game');
  CreateFolderWithDescriptiontextfile
    ('AI Scripts are used to control the song naming, releasing and other aspects of any given band. In the ElektroMania world, not all bands are controlled by scripts but rather by a generic AI code which can be refined via scripts.',
    gamepath + '\Data\Mods\' + newmodname + '\Scripts\Game\AIScripts');
  CreateFolderWithDescriptiontextfile
    ('Equipment scripts can be used to make certain gear items give special bonuses to tracks the player creates or some other things.',
    gamepath + '\Data\Mods\' + newmodname + '\Scripts\Game\Equipment');
  CreateFolderWithDescriptiontextfile
    ('Dialogues are used for communicating with certain bands. They are used for example when the player wants to contact a band to make a remix for them or vice versa. Various factors affect the outcome of remix requests (such as fame etc)',
    gamepath + '\Data\Mods\' + newmodname + '\Scripts\Game\Dialogue');
  CreateFolderWithDescriptiontextfile
    ('Editor scripts are reserved for use in the ElektroMania editor only',
    gamepath + '\Data\Mods\' + newmodname + '\Scripts\Editor');
  CreateFolderWithDescriptiontextfile
    ('This folder contains miscellaneous files', gamepath + '\Data\Mods\' +
    newmodname + '\Textdata\');
  CreateFolderWithDescriptiontextfile
    ('The XML folder is the heart of an ElektroMania mod. All XML data has an interface in the editor for modifying them.',
    gamepath + '\Data\Mods\' + newmodname + '\XML\');
  CreateFolderWithDescriptiontextfile
    ('The equipment folder contains hardware, software and sample library items defined in xml databases',
    gamepath + '\Data\Mods\' + newmodname + '\Equipment\');
  CreateFolderWithDescriptiontextfile
    ('The Music shops folder contains a single xml file used for defining m�sic shops',
    gamepath + '\Data\Mods\' + newmodname + '\MusicShops\');
  CreateFolderWithDescriptiontextfile('This folder contains all in-game text',
    gamepath + '\Data\Mods\' + newmodname + '\TextDB\');
  CreateFolderWithDescriptiontextfile
    ('The Web folder contains web sites used by the website system. The virtual DNS definition file websiteindex.txt can be edited with WebIndexEditor.',
    gamepath + '\Data\Mods\' + newmodname + '\Web\');
  debug('done!');
  oldpath := modpath;
  modpath := newmodname;

  for X := 0 to textdblist.items.Count - 1 do
  begin
    TextDBXML.filename := gamepath + '\data\mods\base\TextDB\' +
      TextDBStringToFileName(textdblist.items[X]);
    currentTextDB := GetTextDB(TextDBXML);
    outputfilename := TextDBStringToFileName(textdblist.items[X]);

    debug('Saving ' + textdblist.items[X] + ' to ' + outputfilename);
    TextDBXML.SaveToFile(gamepath + '\Data\Mods\' + newmodname + '\TextDB\' +
      outputfilename);
  end;

  SaveEditorDataToNewPath(newmodname);
  MessageDlg('New mod called "' + newmodname + '" has been created' + #13 + #10
    + '' + #13 + #10 + 'The data from the base campaign was copied' + #13 + #10
    + 'to the new mod. This serves as a starting point for the new mod and you can '
    + #13#10 + 'always just clear all data that you don''t need.',
    mtInformation, [mbOK], 0);
  modpath := oldpath;
  themodinfo := NewModInfoDB;
  themodinfo.title := 'New mod';
  themodinfo.Author := 'Unknown Author';
  themodinfo.modpic := '';
  themodinfo.Description := 'Enter description here';
  SaveModInfo(newmodname, themodinfo);
  ListMods;

end;

procedure TForm3.modlistClick(Sender: TObject);
begin
  if modlist.ItemIndex = -1 then
    exit;
  themodinfo := GetModInfo(modlist.items[modlist.ItemIndex]);
  if modlist.items[modlist.ItemIndex] <> 'base' then
  begin
    packmod.Enabled := True;
  end
  else
    packmod.Enabled := False;

  modname.Text := themodinfo.title;
  modauthor.Text := themodinfo.Author;
  moddescr.Text := themodinfo.Description;

  //if themodinfo.modpic <> '' then
  //  GetImageFromDatabaseIMG32('GFX\ModImages\' + themodinfo.modpic,
  //    modpic, modpic)
  //else
   //  modpic.Assign(nil);

end;

procedure TForm3.Button233Click(Sender: TObject);
begin
  GFXLoader_ToggleCharacterCheck(False);
  GFXLoader_RestrictFolder('GFX\ModImages\');
  GFXLoader_RefreshVFSFolderList;
  if themodinfo.modpic <> '' then
  begin
    debug('WTF Modpic is not null it''s "' + themodinfo.modpic + '"');
    GFXLoader_SetCurrentSelection(themodinfo.modpic);
  end;

  form4.showmodal;
  if form4.ModalResult = mrOk then
  begin
    SaveModInfo(modlist.items[modlist.ItemIndex], themodinfo);
  end;

end;

procedure TForm3.modnameKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  themodinfo.title := modname.Text;
  SaveModInfo(modlist.items[modlist.ItemIndex], themodinfo);
end;

procedure TForm3.modauthorKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  themodinfo.Author := modauthor.Text;
  SaveModInfo(modlist.items[modlist.ItemIndex], themodinfo);

end;

procedure TForm3.moddescrKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  themodinfo.Description := moddescr.Text;
  SaveModInfo(modlist.items[modlist.ItemIndex], themodinfo);
end;

procedure TForm3.Button183Click(Sender: TObject);
begin
  modpath := modlist.items[modlist.ItemIndex];
  debug('loading mod data from ' + modpath);
  LoadModData;
  RefreshModData;
  MessageDlg('The mod "' + modpath + '" has been loaded to the editor',
    mtInformation, [mbOK], 0);
end;

procedure TForm3.Button239Click(Sender: TObject);
begin
  if modpath = 'base' then
  begin
    case MessageDlg('Warning!' + #13 + #10 + '' + #13 + #10 +
      'You are about to wipe out the main game' + #13 + #10 +
      'database. This is not a recommended action' + #13 + #10 +
      'and it is strongly advised that you' + #13 + #10 + 'cancel out of this.'
      + #13 + #10 + '' + #13 + #10 + 'Proceed?', mtWarning, [mbYes, mbNo], 0) of

      mrYes:
        begin
          predefrecordlabels.Clear;
          updaterecordlabellists;
          UpdateRecordLabels;
        end;
    end;
  end
  else
  begin
    case MessageDlg('You''re about to wipe out all record labels.' + #13 + #10 +
      '' + #13 + #10 + 'All record labels will be lost forever.' + #13 + #10 +
      '' + #13 + #10 + 'Proceed?', mtWarning, [mbYes, mbNo], 0) of
      mrYes:
        begin
          predefrecordlabels.Clear;
          updaterecordlabellists;
          UpdateRecordLabels;
        end;

    end;
  end;

end;

procedure TForm3.packmodClick(Sender: TObject);
var
  i, numf: integer;
  uncompr, compr: integer;
  f: file;
begin
  // console_output := Form24.detaillog.Lines;
  DeInitModGFX;
  chdir(gamepath + '\Data\Mods\' + modlist.items[modlist.ItemIndex]);
  createnewpackfile(f, modpackfile, 'ElektroManiaEditor',
    gamepath + '\Data\InstallableMods\' + modlist.items[modlist.ItemIndex] +
    '.modpack');
  modpackfile.creator := 'Elektro Mania editor';
  modpackfile.packdescription := 'ElektroMania Mod Package';
  addfileswithwildcard(modpackfile, 'BinaryData\*.*', numf, True);
  addfileswithwildcard(modpackfile, 'Equipment\*.*', numf, True);
  addfileswithwildcard(modpackfile, 'MusicShops\*.*', numf, True);
  addfileswithwildcard(modpackfile, 'Scripts\*.*', numf, True);
  addfileswithwildcard(modpackfile, 'Textdata\*.*', numf, True);
  addfileswithwildcard(modpackfile, 'TextDB\*.*', numf, True);
  addfileswithwildcard(modpackfile, 'Web\*.*', numf, True);
  addfileswithwildcard(modpackfile, 'XML\*.*', numf, True);
  addfileswithwildcard(modpackfile, 'modinfo.xml', numf, False);
  addfileswithwildcard(modpackfile, 'gfx*.packfile', numf, False);
  writeheader(f, modpackfile);
  uncompr := 0;
  compr := 0;
  for i := 0 to modpackfile.numfiles - 1 do
  begin
    Inc(uncompr, modpackfile.files[i].size_uncompressed);
    Inc(compr, modpackfile.files[i].size_compressed);
  end;
  closevfshandle(f);
  chdir(gamepath);
  MessageDlg('Installable mod pack compressed successfully!' + #13 + #10 + '' +
    #13 + #10 + 'Filename: ' + modpackfile.packfilename + #13 + #10 +
    'Compressed size: ' + IntToStr(compr) + #13 + #10 + 'Uncompressed size: ' +
    IntToStr(uncompr), mtInformation, [mbOK], 0);
  InitModGFX;
end;

procedure TForm3.UpdateArtistCache1Click(Sender: TObject);
begin
  UpdateArtistCache(predefartists);
  MessageDlg('Artist cache refreshed with ' + IntToStr(artistcache.Count) +
    ' artists.', mtInformation, [mbOK], 0);
end;

procedure UpdateLiveSetTypes;
var
  X: integer;
begin
  livesetinternal.Clear;
  Form3.livesettype.items.Clear;
  for X := 0 to predeflivesets.LiveSetTypes.Count - 1 do
  begin
    Form3.livesettype.items.add(predeflivesets.LiveSetTypes.LSType[X]
      .DisplayName);
    livesetinternal.add(predeflivesets.LiveSetTypes.LSType[X].Text);
  end;

end;

procedure TForm3.livesetlistClick(Sender: TObject);
var
  t: integer;
begin

  if livesetlist.ItemIndex = -1 then
    exit;
  theliveset := predeflivesets.LiveSet.items[livesetlist.ItemIndex];
  livesetartist.ItemIndex := livesetartist.items.IndexOf(theliveset.Artist);
  livesettype.ItemIndex := livesetinternal.IndexOf(theliveset.Type_);
  setBPM.Text := IntToStr(theliveset.Global_bpm);
  venueinfo.Text := theliveset.VenueData;

  settracklist.Clear;
  for t := 0 to theliveset.tracklist.Count - 1 do
  begin
    if theliveset.tracklist.Track[t].Cdr = True then
      settracklist.items.add(format('%0.2d.', [t + 1]) + ' ' +
        theliveset.tracklist.Track[t].Text + ' [CDr]')
    else

      settracklist.items.add(format('%0.2d.', [t + 1]) + ' ' +
        theliveset.tracklist.Track[t].Text + ' [' + theliveset.tracklist.Track
        [t].RecordLabel + ']');
  end;

end;

procedure TForm3.Button240Click(Sender: TObject);
begin
  ListMods;
end;

procedure TForm3.modlistDrawItem(Control: TWinControl; Index: integer;
  Rect: TRect; State: TOwnerDrawState);
var
  iSize: integer;
begin
  var
    ListBox: TListBox;
  begin
    ListBox := Control as TListBox;
    ListBox.Canvas.FillRect(Rect);

    if ListBox.items[index] = modpath then
      ListBox.Canvas.Font.Style := [fsBold];

    ListBox.Canvas.TextOut(Rect.Left, Rect.Top, ListBox.items[Index]);
  end;

end;

procedure TForm3.UpdateModGFX1Click(Sender: TObject);
var
  numf: integer;
  f: file;
begin
  // console_output := Form24.detaillog.Lines;
  chdir(gamepath + '\Data\Mods\' + modpath);
  Form24.DisplayWaitScreen('Generating archive...', True, True, True);
  Form24.SetMax(5);
  createnewpackfile(f, modpackfile, 'ElektroManiaEditor',
    'gfx_' + modpath + '.packfile');
  modpackfile.packdescription := 'ElektroMania Mod Graphics Database - [' +
    modpath + ']';

  addfileswithwildcard(modpackfile, 'GFX\*.jpeg', numf, True);
  addfileswithwildcard(modpackfile, 'GFX\*.gif', numf, True);
  addfileswithwildcard(modpackfile, 'GFX\*.jpg', numf, True);
  addfileswithwildcard(modpackfile, 'GFX\*.png', numf, True);

  writeheader(f, modpackfile);
  chdir(extractfiledir(ParamStr(0)));
  Form24.LogMessage('DeInitGFXLoader()');
  DeInitModGFX;
  Form24.LogMessage('Reloading GFX data..');
  InitModGFX;
  RefreshVFSFolderList;
  Form24.HideWaitScreen;

end;

procedure TForm3.Button241Click(Sender: TObject);
var
  flops, mips: extended;
begin
  mips := MeasureCPUSpeedMIPS(thegearitem);
  flops := MeasureCPUSpeedFLOPS(thegearitem);
  mipsresult.Caption := format('%0.3f MIPS', [mips]);
  flopsresult.Caption := format('%0.3f MFLOPS', [flops]);

end;

procedure TForm3.creatememslotsClick(Sender: TObject);
var
  t: integer;
var
  slot: IXMLSlotType;
begin
  for t := 0 to thegearitem.computerdata.NumMemorySlots - 1 do
  begin
    slot := thegearitem.computerdata.MemoryBanks.add;
    slot.Memory_installed := 'False';
    slot.num := t;
    slot.Text := 'Free slot';
  end;
  MessageDlg(format('%d memory slots created.',
    [thegearitem.computerdata.NumMemorySlots]), mtInformation, [mbOK], 0);
  creatememslots.Enabled := False;
end;

procedure TForm3.Button134Click(Sender: TObject);
begin
  UpdateMemorySlotOptions;
  RefreshMemorySticks;
  memsloteditor.showmodal;
  UpdateComputerInfo;
end;

procedure TForm3.Button242Click(Sender: TObject);
begin
  thegearitem.computerdata.MemoryBanks.Clear;
  creatememslots.Enabled := True;
end;

procedure TForm3.Button135Click(Sender: TObject);
begin
  UpdateHardDrives;
  hdchannelseditor.showmodal;
  UpdateComputerInfo;
end;

procedure TForm3.Button243Click(Sender: TObject);
var
  t: integer;
var
  memorytemp, hdtemp, gputemp, cputemp: IXMLGearItemType;
var
  cpuprice, gpuprice, hdtotal, memorytotal: extended;
var
  totalprice: extended;
begin
  debug('Generating price based on components,');

  cputemp := EditorLocateGearItem(thegearitem.computerdata.ProcessorInstalled);
  gputemp := EditorLocateGearItem(thegearitem.computerdata.DisplayCard);
  hdtotal := 0;
  for t := 0 to thegearitem.computerdata.HardDrives.Count - 1 do
  begin
    hdtemp := EditorLocateGearItem
      (thegearitem.computerdata.HardDrives.HDChannel[t].Text);
    if hdtemp <> nil then
      hdtotal := hdtotal + hdtemp.Price.BasicPrice;
  end;

  memorytotal := 0;
  for t := 0 to thegearitem.computerdata.MemoryBanks.Count - 1 do
  begin
    if thegearitem.computerdata.MemoryBanks.slot[t].Memory_installed = 'True'
    then
      memorytemp := EditorLocateGearItem
        (thegearitem.computerdata.MemoryBanks.slot[t].Text);
    if memorytemp <> nil then
      memorytotal := memorytotal + memorytemp.Price.BasicPrice;
  end;

  cpuprice := cputemp.Price.BasicPrice;
  gpuprice := gputemp.Price.BasicPrice;

  debug('CPU:                  ' + format('%0.0m', [cpuprice]));
  debug('GPU:                  ' + format('%0.0m', [gpuprice]));
  debug('Hard drives total:    ' + format('%0.0m', [hdtotal]));
  debug('Memory modules total: ' + format('%0.0m', [memorytotal]));

  totalprice := trunc(cpuprice + gpuprice + hdtotal + memorytotal);

  thegearitem.Price.BasicPrice := trunc(totalprice);
  hwbaseprice.Text := IntToStr(thegearitem.Price.BasicPrice);
end;

procedure TForm3.Button245Click(Sender: TObject);
var i: integer;
totalmemory: int64;
begin
  GenericGPTApiDialog.prompt.Text := 'Generate a description for a ' +
    thegearitem.Categorization.Subcategory + ' called ' +
    thegearitem.Manufacturer + ' ' + thegearitem.Name;
  if thegearitem.EquipmentFlags.Processor = True then
  begin
    GenericGPTApiDialog.prompt.Lines.add('Frequency (MHZ): ' +
      IntToStr(thegearitem.processordata.Speed) + ' mHz');
    GenericGPTApiDialog.prompt.Lines.add('Turbo Frequnecy (MHZ): ' +
      IntToStr(thegearitem.processordata.turboclock) + ' mHz');
    GenericGPTApiDialog.prompt.Lines.add('Number of cores: ' +
      IntToStr(thegearitem.processordata.numcores));
    GenericGPTApiDialog.prompt.Lines.add('Number of threads: ' +
      IntToStr(thegearitem.processordata.numthreads));
    GenericGPTApiDialog.prompt.Lines.add('Technologies: ' +
      thegearitem.processordata.Technologies.Data);

  end
  else if thegearitem.EquipmentFlags.DisplayCard = True then
  begin
    GenericGPTApiDialog.prompt.Lines.add
      ('Interface: ' + thegearitem.displaycarddata.Interface_);
    GenericGPTApiDialog.prompt.Lines.add('Graphics chip: ' +
      thegearitem.displaycarddata.GraphicsChip);
    GenericGPTApiDialog.prompt.Lines.add('GPU Core Frequency (MHZ): ' +
      IntToStr(thegearitem.displaycarddata.GPUFreq) + ' mHz');
    GenericGPTApiDialog.prompt.Lines.add('GPU Memory Frequency (MHZ): ' +
      IntToStr(thegearitem.displaycarddata.MemoryFreq) + ' mHz');
    GenericGPTApiDialog.prompt.Lines.add('# of shader processors/cores: ' +
      IntToStr(thegearitem.displaycarddata.ShaderProcessors));
    GenericGPTApiDialog.prompt.Lines.add('Memory bus width: ' +
      IntToStr(thegearitem.displaycarddata.BusWidth) + '-bit');
    GenericGPTApiDialog.prompt.Lines.add('Memory type: ' +
      thegearitem.displaycarddata.MemoryType);
    GenericGPTApiDialog.prompt.Lines.add('Shader model: ' +
      thegearitem.displaycarddata.ShaderModel);
    GenericGPTApiDialog.prompt.Lines.add
      ('ROPs: ' + IntToStr(thegearitem.displaycarddata.ROPs));
    GenericGPTApiDialog.prompt.Lines.add
      ('TMUs: ' + IntToStr(thegearitem.displaycarddata.TMUs));

  end
  else if thegearitem.EquipmentFlags.Computer = True then
  begin
    GenericGPTApiDialog.prompt.Lines.add
      ('CPU: ' + thegearitem.computerdata.ProcessorInstalled);
    GenericGPTApiDialog.prompt.Lines.add
      ('GPU: ' + thegearitem.computerdata.DisplayCard);
    GenericGPTApiDialog.prompt.Lines.add('Operating system: ' +
      thegearitem.computerdata.OperatingSystem.Text);
    GenericGPTApiDialog.prompt.Lines.add('Number of Memory slots: ' +
      IntToStr(thegearitem.computerdata.NumMemorySlots));
    GenericGPTApiDialog.prompt.Lines.add('Total memory: ' +
      FmtFileSize(gettotalmemoryforgear(thegearitem)*1000000));
  end;
  GenericGPTApiDialog.showmodal;
  if GenericGPTApiDialog.ModalResult = mrOk then
  begin
    hwdesc.Text := GenericGPTApiDialog.ollamaResult.Text;
    thegearitem.Description := hwdesc.Text;
  end;

end;

procedure TForm3.numthreadsKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  if numthreads.Text <> '' then
    thegearitem.processordata.numthreads := StrToInt(numthreads.Text);
end;

procedure TForm3.l3cacheKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  if l3cache.Text <> '' then
    thegearitem.processordata.l3cache := StrToInt(l3cache.Text);
end;

procedure TForm3.Button246Click(Sender: TObject);
var
  Y: integer;
begin
  thesongnamegrp.Clear;
  for Y := 0 to gamedata_songnames[Form3.songnamegenrelist.ItemIndex]
    .namecnt - 1 do
  begin
    thesongnamegrp.add(gamedata_songnames[Form3.songnamegenrelist.ItemIndex]
      .names[Y]);
  end;
  updatesongnamelist;
end;

function ValueExistsIntArray(Value: integer; a: array of integer;
  cnt: integer): boolean;
var
  Y: integer;
begin
  Result := False;
  for Y := 0 to cnt do
  begin
    if a[Y] = Value then
    begin
      Result := True;
      exit;
    end;
  end;
end;

procedure TForm3.ImportartistfromDiscoGS1Click(Sender: TObject);
var
  newband: IXMLBandType;
  newartist: IXMLArtistType;
  cnt: integer;
  X, s: integer;
  yearlist: array of integer;
  yearlistcnt: integer;
  filecount, z, ind, Y: integer;
  labelwasnew: boolean;
  foundwithalias: boolean;
  aliasind: integer;
  artistname: string;
  discogstemp: IXMLResp;
  maingenre, subgenre: string;
begin
  DiscoGSImportForm.ImportOptions.Visible := True;

  DiscoGSImportForm.showmodal;
  if DiscoGSImportForm.ModalResult = mrOk then
  begin

    CSel_UpdateCountryList;
    choosecountry.showmodal;
    if choosecountry.ModalResult = mrOk then
    begin
      form9.showmodal;
      if form9.ModalResult = mrOk then
      begin
        maingenre := ReturnFirstStringFromPath(form9.ComboBox1.Text);
        subgenre := ReturnSecondStringFromPath(form9.ComboBox1.Text);
        artistname := ConvertDiscoGSArtistNameString(artistinfo.Artist.Name);
        ind := GetArtistIndex(artistname, predefartists, foundwithalias,
          aliasind);
        if ind <> -1 then
        begin
          case MessageDlg('Artist ' + artistname + ' already exists at index ' +
            IntToStr(ind) + '!' + #13 + #10 + '' + #13 + #10 +
            'Overwrite DiscoGS information?', mtInformation,
            [mbYes, mbNo], 0) of
            mrNo:
              exit;
          end;
          newband := predefartists.band[ind];
          newband.Members.Clear;

        end
        else
          newband := predefartists.add;

        newband.Name := ConvertDiscoGSArtistNameString(artistinfo.Artist.Name);
        if artistinfo.Artist.profile <> '' then
          newband.BandBiographyText := artistinfo.Artist.profile
        else
          debug('Profile seems empty, VITTU!');
        newband.bandmaingenre := maingenre;
        newband.bandsubgenre := subgenre;
        newband.BandFixedSubGenre := True;
        newband.VocalistOnlyFlag := False;
        newband.soloproject := 0;
        newband.IsPlayerBand := False;
        newband.preferaliases := False;
        // newband.BandStartYear :=
        // StrToInt(inputbox('Start year', 'Enter which year the band "' +
        // newband.Name + '" was started:', ''));
        (* debug('Calculating band start year based on release data...');
          for x := 0 to artistinfo.Artist.Releases.Count - 1 do
          begin
          if artistinfo.Artist.Releases.Release[x].year <> -1 then
          begin
          if ValueExistsIntArray(artistinfo.Artist.Releases.Release[x].year,
          yearlist, yearlistcnt) = False then
          begin
          setlength(yearlist, yearlistcnt + 1);
          yearlist[yearlistcnt] :=
          artistinfo.Artist.Releases.Release[x].year;
          Inc(yearlistcnt);
          end;

          end;

          end; *)
        // debug('Result: ' + IntToStr(MinIntValue(yearlist)));
        newband.bandstartyear := 2000;
        newband.cash := 1500 + random(2500);
        newband.ExcludeMainAliasFromWebsite := False;
        newband.UseCustomNames := False;
        // set this for the predefined bands
        newband.BandFame := 0;
        if DiscoGSImportForm.importaliases.Checked = True then
        begin

          for s := 0 to artistinfo.Artist.namevariations.Count - 1 do
          begin

            debug('Importing artist name variation: ' +
              artistinfo.Artist.namevariations.Name[s]);
            thisalias := newband.alt_aliases.add;
            thisalias.Diff_genre := False;
            thisalias.HideMembersInTitle := False;
            thisalias.AliasIsGroup := False;
            thisalias.Text := ConvertDiscoGSArtistNameString
              (artistinfo.Artist.namevariations.Name[s]);

          end;

          for s := 0 to artistinfo.Artist.Aliases.Count - 1 do
          begin
            debug('Importing artist alias: ' +
              artistinfo.Artist.Aliases.Name[s]);
            thisalias := newband.alt_aliases.add;
            thisalias.Diff_genre := False;
            thisalias.HideMembersInTitle := False;
            thisalias.AliasIsGroup := False;
            thisalias.Text := ConvertDiscoGSArtistNameString
              (artistinfo.Artist.Aliases.Name[s]);

          end;

        end;

        if artistinfo.Artist.Members.Count > 0 then
        begin

          if (artistinfo.Artist.Members.Count = 1) then
          begin
            debug('Assuming solo project since 1 member is listed.');
            newband.soloproject := 1;
          end;

          for s := 0 to artistinfo.Artist.Members.Count - 1 do
          begin
            newartist := newband.Members.add;
            artistname := artistinfo.Artist.Members.Name[s];
            newartist := XMLGenerateArtist(newband.bandstartyear, chosencountry,
              chosencity);
            newartist.FirstName := extractword(1, artistname, [' ']);
            newartist.lastname := extractword(2, artistname, [' ']);
            newartist.gender := DetectGenderFromFirstName(newartist.FirstName);
            newartist.Handle := newartist.FirstName;
            newartist.email := '';
            newartist.City := chosencity;
            newartist.Country := chosencountry;
          end;

        end
        else
        begin
          newartist := newband.Members.add;
          if artistinfo.Artist.Realname = '' then
          begin
            artistname := Inputbox('Name',
              'RealName not found, type it here:', '');
          end
          else
            artistname := artistinfo.Artist.Realname;
          if (artistinfo.Artist.Members.Count = 0) then
          begin
            debug('Assuming solo project since no members were listed.');
            newband.soloproject := 1;
          end;

          newartist := XMLGenerateArtist(newband.bandstartyear, chosencountry,
            chosencity);
          newartist.FirstName := extractword(1, artistname, [' ']);
          newartist.lastname := extractword(2, artistname, [' ']);
          newartist.gender := DetectGenderFromFirstName(newartist.FirstName);
          newartist.Handle := newartist.FirstName;
          newartist.email := '';
          newartist.City := chosencity;
          newartist.Country := chosencountry;
        end;

        if DiscoGSImportForm.ImportReleases.Checked = True then
        begin
          debug('importing selected releases....');
          for s := 0 to releaseidlist.Count - 1 do
          begin
            if TCheckItem(DiscoGSImportForm.fancyrellist.items[s]).Checked = True
            then
            begin
              debug('Fetching ' + releaseidlist[s]);
              discogstemp := DiscoGSGetRelease('http://www.discogs.com/release/'
                + releaseidlist[s]);
              debug('importing to artist');
              DiscoGSImportRelease(newband, discogstemp, labelwasnew);
              debug('Done!');
            end;
          end;
        end;

        if DiscoGSImportForm.ImportImages.Checked = True then
        begin
          if ImageSaveDir.Execute then
          begin
            debug('Images will be saved to ' + ImageSaveDir.Directory);
            filecount := 0;
            progfrm.Show;
            for z := 0 to artistinfo.Artist.Images.Count - 1 do
            begin
              if DiscoGSImportForm.JvgCheckListBox1.Checked[z] = cbChecked then
              begin

                debug('grabbing larger image ' +
                  ExtractUrlFileName(artistinfo.Artist.Images.Image[z].Uri));
                HTMLGetImageToDir(artistinfo.Artist.Images.Image[z].Uri,
                  basedir + '\Data\Temp\DiscoGSImageTemp',
                  ExtractUrlFileName(artistinfo.Artist.Images.Image[z].Uri));
                if filecount > 1 then
                  FileCopy(gamepath + '\Data\Temp\DiscoGSImageTemp\' +
                    ExtractUrlFileName(artistinfo.Artist.Images.Image[z].Uri),
                    ImageSaveDir.Directory + '\' + newband.Name + '_' +
                    IntToStr(filecount + 1) +
                    extractfileext(ExtractUrlFileName
                    (artistinfo.Artist.Images.Image[z].Uri)))
                else

                  FileCopy(gamepath + '\Data\Temp\DiscoGSImageTemp\' +
                    ExtractUrlFileName(artistinfo.Artist.Images.Image[z].Uri),
                    ImageSaveDir.Directory + '\' + newband.Name +
                    extractfileext(ExtractUrlFileName
                    (artistinfo.Artist.Images.Image[z].Uri)));
                Inc(filecount);
              end;
            end;
            progfrm.hide;
            if filecount > 0 then
            begin
              UpdatePhotosDatabase;
              AutoAssignPhotoForNullMembers;

            end;

          end;

        end;

        UpdatePreDefBands;
      end;
    end;
  end;

end;

procedure TForm3.ImportGPUs1Click(Sender: TObject);
var
  gpudefs: TGPUDefinitionParser;
var
  Index, i: integer;
  data: TStringlist;
begin
data := TStringlist.Create;
  gpudefs := TGPUDefinitionParser.Create;
   data.LoadFromFile(gamepath + '\Data\Mods\' + modpath +
    '\Scripts\Editor\GPU_ImportScript.scp');
  gpudefs.ParseScript(data.text);
  for i := 0 to Gpudefs.GPUDefinitions.Count - 1 do

  begin
    index := FindGearItem(gpudefs.GPUDefinitions[i].Manufacturer + ' ' +
      gpudefs.GPUDefinitions[i].GPUName);
    if index = -1 then

    begin

      thegearitem := thehardwareequipment.add;
      debug('Adding: ' + gpudefs.GPUDefinitions[i].Manufacturer + ' ' + gpudefs.GPUDefinitions
        [i].GPUName);
      thegearitem.Price.BasicPrice := 0;
      thegearitem.Price.DynamicPrice := False;
      thegearitem.ManufacturingStart := 0;
      thegearitem.Categorization.MainCategory := 'Accessories';
      thegearitem.Categorization.Subcategory := 'Display Card';
      thegearitem.ProcessorData.CPUTest1MinFPS:=0;
      thegearitem.ProcessorData.CPUTest1MaxFPS:=0;
      thegearitem.ProcessorData.CPUTest2MinFPS:=0;
      thegearitem.ProcessorData.CPUTest2MaxFPS:=0;

      thegearitem.ManufacturingEnd := 0;
      thegearitem.SynthesisType := 'None';
      thegearitem.HasIOConnectors := False;
      thegearitem.EquipmentFlags.HasKeyboard := False;
      thegearitem.HasAttachedHardware := False;
      thegearitem.EquipmentFlags.Synth := False;
      thegearitem.EquipmentFlags.Effect := False;
      thegearitem.EquipmentFlags.Computer := False;
      thegearitem.EquipmentFlags.Sequencer := False;
      thegearitem.EquipmentFlags.Workstation := False;
      thegearitem.EquipmentFlags.DrumMachine := False;
      thegearitem.EquipmentFlags.Sampler := False;
      thegearitem.EquipmentFlags.MidiController := False;
      thegearitem.EquipmentFlags.MidiCable := False;
      thegearitem.EquipmentFlags.PCISoundCard := False;
      thegearitem.EquipmentFlags.USBSoundCard := False;
      thegearitem.EquipmentFlags.HardDrive := False;
      thegearitem.EquipmentFlags.Processor := false;
      thegearitem.EquipmentFlags.MemoryModule := False;
      thegearitem.EquipmentFlags.DJMidiController := False;
      thegearitem.EquipmentFlags.VinylTurntable := False;
      thegearitem.EquipmentFlags.CDTurntable := False;
      thegearitem.EquipmentFlags.DigitalTurntable := False;
      thegearitem.EquipmentFlags.PowerSupply := False;
      thegearitem.EquipmentFlags.StereoAudioCable := False;
      thegearitem.EquipmentFlags.XLRAudioCable := False;
      thegearitem.EquipmentFlags.DisplayCard := true;
      thegearitem.EquipmentFlags.Speaker := False;
      thegearitem.EquipmentFlags.Amplifier := False;
      thegearitem.EquipmentFlags.Microphone := False;

      thegearitem.EquipmentFlags.Mixer := False;
      thegearitem.processordata.Speed := 0;
      thegearitem.processordata.numcores := 0;
      thegearitem.processordata.numthreads := 0;
      thegearitem.processordata.L1CacheCode := 0;
      thegearitem.processordata.L1CacheData := 0;
      thegearitem.processordata.l2cache := 0;
      thegearitem.processordata.l3cache := 0;
      thegearitem.processordata.socket := '';
      thegearitem.processordata.Technologies.Data := '';
      thegearitem.synthdata.Monophonic := False;
      thegearitem.synthdata.polyphony := 16;
      thegearitem.synthdata.Filters.Clear;
      thegearitem.synthdata.Oscillators.Clear;
      thegearitem.synthdata.oscpervoice := 0;
      thegearitem.synthdata.SubOscillators := 0;
      thegearitem.synthdata.LFOCount := 0;
      thegearitem.synthdata.HasSamples := False;
      thegearitem.synthdata.multitimbral := 1;
      thegearitem.synthdata.SampleROMSize := 0;
      thegearitem.synthdata.ExpandedROM := 0;
      thegearitem.synthdata.aftertouch := False;
      thegearitem.synthdata.velocitysensitive := False;

      thegearitem.hddata.StorageCapacity := 0;
      thegearitem.hddata.Interface_ := '';
      thegearitem.hddata.External := False;
      thegearitem.hddata.RPM := 0;
      thegearitem.hddata.cachesize := 2;
      thegearitem.hddata.seektime := 0.0;
      thegearitem.memorydata.ModuleSize := 0;
      thegearitem.memorydata.Type_ := '';
      thegearitem.memorydata.Speed := 0;
      thegearitem.memorydata.ECC := False;
      thegearitem.memorydata.CASLatency := 'CL5';
      thegearitem.memorydata.Latencies.tcl := 0;
      thegearitem.memorydata.Latencies.trcd := 0;
      thegearitem.memorydata.Latencies.trp := 0;
      thegearitem.memorydata.Latencies.tras := 0;
      thegearitem.computerdata.ProcessorInstalled := '';
      thegearitem.computerdata.HardDrives.Clear;
      thegearitem.computerdata.NumMemorySlots := 0;
      thegearitem.computerdata.MemoryBanks.Clear;
      thegearitem.speakerdata.Subwoofer := False;
      thegearitem.speakerdata.Surround := False;
      thegearitem.speakerdata.RMSPower := 0;
      thegearitem.displaycarddata.GPUFreq := 0;
      thegearitem.displaycarddata.MemoryFreq := 0;
      thegearitem.displaycarddata.shaderfreq := 0;
      thegearitem.displaycarddata.ShaderProcessors := -1;
      thegearitem.displaycarddata.BusWidth := -1;
      thegearitem.displaycarddata.ROPs := 0;
      thegearitem.displaycarddata.TMUs := 0;

      thegearitem.displaycarddata.DirectXVersion := 0;

      thegearitem.Manufacturer := gpudefs.GPUDefinitions[i].Manufacturer;
      thegearitem.Name := gpudefs.GPUDefinitions[i].GPUName;
      thegearitem.displaycarddata.Interface_ := 'PCI-E';

      thegearitem.displaycarddata.GraphicsChip := gpudefs.GPUDefinitions[i].GraphicsChip;
      thegearitem.displaycarddata.GPUFreq := gpudefs.GPUDefinitions[i].BaseClock;
      thegearitem.displaycarddata.MemoryFreq := gpudefs.GPUDefinitions[i].MemoryClock;
      thegearitem.displaycarddata.ShaderFreq := gpudefs.GPUDefinitions[i].BoostClock;
      thegearitem.displaycarddata.ShaderProcessors := gpudefs.GPUDefinitions[i].ShaderProcessors;
      thegearitem.displaycarddata.TMUs:= gpudefs.GPUDefinitions[i].TMUs;
      thegearitem.displaycarddata.ROPs:= gpudefs.GPUDefinitions[i].ROPs;
      thegearitem.displaycarddata.BusWidth:= gpudefs.GPUDefinitions[i].BusWidth;
      thegearitem.displaycarddata.MemoryType:= gpudefs.GPUDefinitions[i].MemoryType;
      thegearitem.displaycarddata.ShaderModel:= gpudefs.GPUDefinitions[i].ShaderModel;
      thegearitem.displaycarddata.DirectXVersion:= gpudefs.GPUDefinitions[i].DirectX;

    end
    else
    begin
      debug(gpudefs.GPUDefinitions[i].Manufacturer + ' ' + gpudefs.GPUDefinitions[i].GPUName +
        ' skipped, already exists.');

    end;
  end;
   UpdateHWList;
end;

procedure TForm3.Button247Click(Sender: TObject);
begin
  DiscoGListArtistAliases;
  theDiscoG := theband.PredefDiscoGraphy;
  updatediscogmain;
  PredefDiscographyEditor.showmodal;

end;

procedure TForm3.Flushpregeneratedreleasepool1Click(Sender: TObject);
var
  i: integer;
begin
  for i := 0 to predefartists.Count - 1 do
  begin
    if predefartists.band[i].PredefDiscoGraphy.Count > 0 then
    begin
      debug(predefartists.band[i].Name + ' pre-gen pool cleared (count=' +
        IntToStr(predefartists.band[i].PredefDiscoGraphy.Count) + ')');
      predefartists.band[i].PredefDiscoGraphy.Clear;
    end;

  end;

end;

procedure TForm3.Button248Click(Sender: TObject);
begin
  clipboard.AsText := songnameslist.items.Text;

end;

procedure TForm3.digitalmixClick(Sender: TObject);
begin
  thergdisc.DigitallyMixed := digitalmix.Checked;
end;

procedure TForm3.discismixedClick(Sender: TObject);
begin
  thedisc.CDIsMixed := discismixed.Checked;

end;

procedure TForm3.Initpregenreleasepoolfields1Click(Sender: TObject);
var
  i, z, X: integer;
begin
  for i := 0 to predefartists.Count - 1 do
  begin
    if predefartists.band[i].PredefDiscoGraphy.Count > 0 then
    begin
      debug(predefartists.band[i].Name + ' pre-gen pool new field init (count='
        + IntToStr(predefartists.band[i].PredefDiscoGraphy.Count) + ')');
      // predefartists.Band[i].PredefDiscoGraphy.Clear;

      for X := 0 to predefartists.band[i].PredefDiscoGraphy.Count - 1 do
      begin
        predefartists.band[i].PredefDiscoGraphy.GeneratedRelease[X]
          .CDrFlag := False;
        predefartists.band[i].PredefDiscoGraphy.GeneratedRelease[X]
          .IsVA := False;
        for z := 0 to predefartists.band[i].PredefDiscoGraphy.GeneratedRelease
          [X].TracksContainer.Count - 1 do
        begin
          predefartists.band[i].PredefDiscoGraphy.GeneratedRelease[X]
            .TracksContainer.GeneratedDisc[z].CDMixed := False;

        end;
      end;

    end;

  end;

end;

procedure TForm3.ImportImagesforselectedartist1Click(Sender: TObject);
var
  filecount, z: integer;
begin

  DiscoGSImportForm.ImportOptions.Visible := False;

  DiscoGSImportForm.Edit1.Text := theband.Name;
  DiscoGSImportForm.showmodal;
  if DiscoGSImportForm.ModalResult = mrOk then
  begin

    if ImageSaveDir.Execute then
    begin
      debug('Images will be saved to ' + ImageSaveDir.Directory);
      filecount := 0;
      progfrm.Show;
      for z := 0 to artistinfo.Artist.Images.Count - 1 do
      begin
        if DiscoGSImportForm.JvgCheckListBox1.Checked[z] = cbChecked then
        begin

          debug('grabbing larger image ' + ExtractUrlFileName
            (artistinfo.Artist.Images.Image[z].Uri));
          HTMLGetImageToDir(artistinfo.Artist.Images.Image[z].Uri,
            basedir + '\Data\Temp\DiscoGSImageTemp',
            ExtractUrlFileName(artistinfo.Artist.Images.Image[z].Uri));
          if filecount > 1 then
            FileCopy(gamepath + '\Data\Temp\DiscoGSImageTemp\' +
              ExtractUrlFileName(artistinfo.Artist.Images.Image[z].Uri),
              ImageSaveDir.Directory + '\' + theband.Name + '_' +
              IntToStr(filecount + 1) +
              extractfileext(ExtractUrlFileName
              (artistinfo.Artist.Images.Image[z].Uri)))
          else

            FileCopy(gamepath + '\Data\Temp\DiscoGSImageTemp\' +
              ExtractUrlFileName(artistinfo.Artist.Images.Image[z].Uri),
              ImageSaveDir.Directory + '\' + theband.Name +
              extractfileext(ExtractUrlFileName(artistinfo.Artist.Images.Image
              [z].Uri)));
          Inc(filecount);
        end;
      end;
      progfrm.hide;
      if filecount > 0 then
      begin
        UpdatePhotosDatabase;
        AutoAssignPhotoForNullMembers;
      end;

    end;

  end;

end;

procedure ResizePortrait(srcimage: string; var storevalue: WideString;
  Index: integer; gender: string = 'Male'; thewidth: integer = 256);
var
  numfiles, t: integer;
  strday, strmonth, stryear: string;
  daytemp: string;
  day, month, year: integer;
  tempdate: TDateTime;
  SourceImage: TBitMap32;
  DestImage: TBitMap32;
  newheight: integer;
  newfilename: string;
  smallimage: string;
  labelwasnew: boolean;
  options: TResamplingoptions;
  newname, ext: string;
  imagepath: string;
  inputname: string;
begin

  options.Resampler := rsKernel;
  options.Kernel := ksLanczos;
  options.KernelMode := kmDynamic;

  numfiles := 0;

  if gender = 'Male' then
    newname := format('MALEIMG%0.3d', [index])
  else if gender = 'Female' then

    newname := format('FEMIMG%0.3d', [index]);

  newname := stringreplace(newname, ' ', '_', [rfReplaceAll]);
  newname := stringreplace(newname, '/', '_', [rfReplaceAll]);
  newname := stringreplace(newname, '&', 'and', [rfReplaceAll]);
  imagepath := gamepath + '\Data\GFX\Photos\' + gender;
  debug('Performing resize for small image...');
  SourceImage := TBitMap32.Create;
  inputname := srcimage;

  SourceImage.LoadFromFile(inputname);
  DestImage := TBitMap32.Create;
  DestImage.LoadFromFile(inputname);
  ext := '.jpg';
  newfilename := newname + ext;

  debug('Target filename: ' + newfilename);
  newheight := GetProportionalHeight(SourceImage.Height, SourceImage.Width,
    thewidth);
  debug('New height: ' + IntToStr(thewidth) + 'x' + IntToStr(newheight));
  executeresample(DestImage, thewidth, newheight, options);
  SaveBitmap32ToJPEG(DestImage, imagepath + '\' + newfilename);
  storevalue := newfilename;
  smallimage := newfilename;
  SourceImage.Free;
  DestImage.Free;

  // debugnoln('Updating graphics database ... ');
  // updatemodgfx_silent;
  // debug('OK');

  // GetImageFromDatabase('GFX\CoverImages\' + smallimage, Image1.picture);

end;

procedure TForm3.Importportraits1Click(Sender: TObject);
var
  j: integer;
var
  storeval: WideString;
var
  imgcount: integer;
var
  filedata: TStrings;
  tempdata: string;
  pattern: string;
begin
  GetImageWidth;
  GetLastMaleImageCount;
  GetLastFemaleImageCount;
  importportraitsform.start.Text := IntToStr(editor_last_male_count);
  // set the target width because I'm gonna forget to set it anyway
   importportraitsform.targetwidth.Text := '256';
  importportraitsform.showmodal;
  if importportraitsform.ModalResult = mrOk then
  begin
   image_width := strtoint(ImportPortraitsForm.targetwidth.text);
    imgcount := 0;
    filedata := TStringList.Create;
    if importportraitsform.ComboBox1.Text = 'Male' then
      pattern := 'MALEIMG???*.*'
    else if importportraitsform.ComboBox1.Text = 'Female' then
      pattern := 'FEMIMG???*.*';

    imgcount := StrToInt(importportraitsform.start.Text);

    // Commented out for testing the file count detection

    debug('Processing images ... ');
    for j := 0 to importportraitsform.ListBox1.items.Count - 1 do
    begin
      debug('Processing ' + importportraitsform.ListBox1.items[j]);
      ResizePortrait(importportraitsform.ListBox1.items[j], storeval,
        imgcount + 1, importportraitsform.ComboBox1.Text,
        StrToInt(importportraitsform.targetwidth.Text));
      if importportraitsform.ComboBox1.Text = 'Male' then
        Inc(editor_last_male_count);
      if importportraitsform.ComboBox1.Text = 'Female' then
        Inc(editor_last_female_count);

      Inc(imgcount);

    end;
    SetLastFemaleImageCount;
    SetLastMaleImageCount;
    SetImageWidth;
    debug(format('image counts saved, female=%d, male=%d',
      [editor_last_female_count, editor_last_male_count]));
  end;
end;

procedure TForm3.Importprocessors1Click(Sender: TObject);
var
  cpudefs: TCPUDefinitions;
var
  Index, i: integer;
begin
  cpudefs := TCPUDefinitions.Create;
  cpudefs.LoadFromFile(gamepath + '\Data\Mods\' + modpath +
    '\Scripts\Editor\CPU_ImportScript.scp');
  for i := 0 to cpudefs.Entries.Count - 1 do

  begin
    index := FindGearItem(cpudefs.Entries[i].Manufacturer + ' ' +
      cpudefs.Entries[i].CPUName);
    if index = -1 then

    begin

      thegearitem := thehardwareequipment.add;
      debug('Adding: ' + cpudefs.Entries[i].Manufacturer + ' ' + cpudefs.Entries
        [i].CPUName);
      thegearitem.Price.BasicPrice := 0;
      thegearitem.Price.DynamicPrice := False;
      thegearitem.ManufacturingStart := 0;
      thegearitem.Categorization.MainCategory := 'Accessories';
      thegearitem.Categorization.Subcategory := 'Multi-core Processor';
      thegearitem.ProcessorData.CPUTest1MinFPS:=0;
      thegearitem.ProcessorData.CPUTest1MaxFPS:=0;
      thegearitem.ProcessorData.CPUTest2MinFPS:=0;
      thegearitem.ProcessorData.CPUTest2MaxFPS:=0;

      thegearitem.ManufacturingEnd := 0;
      thegearitem.SynthesisType := 'None';
      thegearitem.HasIOConnectors := False;
      thegearitem.EquipmentFlags.HasKeyboard := False;
      thegearitem.HasAttachedHardware := False;
      thegearitem.EquipmentFlags.Synth := False;
      thegearitem.EquipmentFlags.Effect := False;
      thegearitem.EquipmentFlags.Computer := False;
      thegearitem.EquipmentFlags.Sequencer := False;
      thegearitem.EquipmentFlags.Workstation := False;
      thegearitem.EquipmentFlags.DrumMachine := False;
      thegearitem.EquipmentFlags.Sampler := False;
      thegearitem.EquipmentFlags.MidiController := False;
      thegearitem.EquipmentFlags.MidiCable := False;
      thegearitem.EquipmentFlags.PCISoundCard := False;
      thegearitem.EquipmentFlags.USBSoundCard := False;
      thegearitem.EquipmentFlags.HardDrive := False;
      thegearitem.EquipmentFlags.Processor := True;
      thegearitem.EquipmentFlags.MemoryModule := False;
      thegearitem.EquipmentFlags.DJMidiController := False;
      thegearitem.EquipmentFlags.VinylTurntable := False;
      thegearitem.EquipmentFlags.CDTurntable := False;
      thegearitem.EquipmentFlags.DigitalTurntable := False;
      thegearitem.EquipmentFlags.PowerSupply := False;
      thegearitem.EquipmentFlags.StereoAudioCable := False;
      thegearitem.EquipmentFlags.XLRAudioCable := False;
      thegearitem.EquipmentFlags.DisplayCard := False;
      thegearitem.EquipmentFlags.Speaker := False;
      thegearitem.EquipmentFlags.Amplifier := False;
      thegearitem.EquipmentFlags.Microphone := False;

      thegearitem.EquipmentFlags.Mixer := False;
      thegearitem.processordata.Speed := 0;
      thegearitem.processordata.numcores := 0;
      thegearitem.processordata.numthreads := 0;
      thegearitem.processordata.L1CacheCode := 0;
      thegearitem.processordata.L1CacheData := 0;
      thegearitem.processordata.l2cache := 0;
      thegearitem.processordata.l3cache := 0;
      thegearitem.processordata.socket := '';
      thegearitem.processordata.Technologies.Data := '';
      thegearitem.synthdata.Monophonic := False;
      thegearitem.synthdata.polyphony := 16;
      thegearitem.synthdata.Filters.Clear;
      thegearitem.synthdata.Oscillators.Clear;
      thegearitem.synthdata.oscpervoice := 0;
      thegearitem.synthdata.SubOscillators := 0;
      thegearitem.synthdata.LFOCount := 0;
      thegearitem.synthdata.HasSamples := False;
      thegearitem.synthdata.multitimbral := 1;
      thegearitem.synthdata.SampleROMSize := 0;
      thegearitem.synthdata.ExpandedROM := 0;
      thegearitem.synthdata.aftertouch := False;
      thegearitem.synthdata.velocitysensitive := False;

      thegearitem.hddata.StorageCapacity := 0;
      thegearitem.hddata.Interface_ := '';
      thegearitem.hddata.External := False;
      thegearitem.hddata.RPM := 0;
      thegearitem.hddata.cachesize := 2;
      thegearitem.hddata.seektime := 0.0;
      thegearitem.memorydata.ModuleSize := 0;
      thegearitem.memorydata.Type_ := '';
      thegearitem.memorydata.Speed := 0;
      thegearitem.memorydata.ECC := False;
      thegearitem.memorydata.CASLatency := 'CL5';
      thegearitem.memorydata.Latencies.tcl := 0;
      thegearitem.memorydata.Latencies.trcd := 0;
      thegearitem.memorydata.Latencies.trp := 0;
      thegearitem.memorydata.Latencies.tras := 0;
      thegearitem.computerdata.ProcessorInstalled := '';
      thegearitem.computerdata.HardDrives.Clear;
      thegearitem.computerdata.NumMemorySlots := 0;
      thegearitem.computerdata.MemoryBanks.Clear;
      thegearitem.speakerdata.Subwoofer := False;
      thegearitem.speakerdata.Surround := False;
      thegearitem.speakerdata.RMSPower := 0;
      thegearitem.displaycarddata.GPUFreq := 0;
      thegearitem.displaycarddata.MemoryFreq := 0;
      thegearitem.displaycarddata.shaderfreq := 0;
      thegearitem.displaycarddata.ShaderProcessors := -1;
      thegearitem.displaycarddata.BusWidth := -1;
      thegearitem.displaycarddata.ROPs := 0;
      thegearitem.displaycarddata.TMUs := 0;

      thegearitem.displaycarddata.DirectXVersion := 0;

      thegearitem.Manufacturer := cpudefs.Entries[i].Manufacturer;
      thegearitem.Name := cpudefs.Entries[i].CPUName;
      thegearitem.processordata.Speed := cpudefs.Entries[i].Frequency;
      thegearitem.processordata.turboclock := cpudefs.Entries[i].TurboFrequency;
      thegearitem.processordata.numcores := cpudefs.Entries[i].numcores;
      thegearitem.processordata.numthreads := cpudefs.Entries[i].numthreads;
      thegearitem.processordata.L1CacheCode := cpudefs.Entries[i].L1Cache;
      thegearitem.processordata.L1CacheData := cpudefs.Entries[i].L1Cache;
      thegearitem.processordata.l2cache := cpudefs.Entries[i].l2cache;
      thegearitem.processordata.l3cache := cpudefs.Entries[i].l3cache;
      thegearitem.processordata.Overclockable := cpudefs.Entries[i]
        .Overclockable;
      thegearitem.processordata.socket := cpudefs.Entries[i].socket;
      thegearitem.processordata.Technologies.Data := cpudefs.Entries[i]
        .Features;

    end
    else
    begin
      debug(cpudefs.Entries[i].Manufacturer + ' ' + cpudefs.Entries[i].CPUName +
        ' skipped, already exists.');

    end;
  end;
     UpdateHWList;

end;

procedure TForm3.labelnameKeyPress(Sender: TObject; var Key: char);
begin
  if Key = #13 then
  begin
    debug('Enter pressed -- refresh recordlabellist');

    UpdateRecordLabels;
    updaterecordlabellists;
  end;

end;

procedure TForm3.Button249Click(Sender: TObject);
var
  loadpath: string;
begin
  if scriptlist.selected.level > 0 then
  begin
    if scriptlist.selected.Parent.Text = 'Editor scripts' then
      loadpath := gamepath + '\Data\Mods\' + modpath + '\Scripts\Editor'
    else if scriptlist.selected.Parent.Text = 'Game scripts' then
      loadpath := gamepath + '\Data\Mods\' + modpath + '\Scripts';

  end;

  scriptEngine.LoadScript(loadpath + '\' + scriptlist.selected.Text);

end;

procedure TForm3.cdenabledClick(Sender: TObject);
begin
  therecordlabel.ReleaseSettings.Cd := cdenabled.Checked;
  cdrelcode.Enabled := cdenabled.Checked;
  cdrelcodeprev.Visible := cdenabled.Checked;

end;

procedure TForm3.vinylenabledClick(Sender: TObject);
begin
  therecordlabel.ReleaseSettings.Vinyl := vinylenabled.Checked;
  vinylrelcode.Enabled := vinylenabled.Checked;
  vinylrelcodeprev.Enabled := vinylenabled.Checked;
end;

procedure TForm3.digitalenabledClick(Sender: TObject);
begin
  therecordlabel.ReleaseSettings.Digital := digitalenabled.Checked;
  digitalrelcode.Enabled := digitalenabled.Checked;
  digitalrelcodeprev.Enabled := digitalenabled.Checked;
end;

procedure TForm3.parentlabelClick(Sender: TObject);
begin
  therecordlabel.parentlabel := parentlabel.Text;
  if parentlabel.ItemIndex = 0 then
    therecordlabel.parentlabel := '';
  UpdateRecordLabels;
  updaterecordlabellists;
end;

procedure TForm3.RecordLabelListClick(Sender: TObject);
begin
  if RecordLabelList.selected = nil then
    exit;

  debug('Selected item: ' + RecordLabelList.selected.Text);
  FillInRecordLabelInfo(RecordLabelList.selected.Text);
end;

procedure TForm3.labeldefunctdateKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  therecordlabel.labeldefunctdate := labeldefunctdate.Text;

end;

procedure TForm3.labeldefunctannouncementKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  therecordlabel.labeldefunctannouncement := labeldefunctannouncement.Text;

end;

function GetReltypes(settings: IXMLReleaseSettingsType): string;
var
  u: integer;
var
  list: TStrings;
begin
  list := TStringList.Create;
  if settings.Cd = True then
    list.add('CD');
  if settings.Vinyl = True then
    list.add('Vinyl');
  if settings.Digital = True then
    list.add('Digital');
  Result := listtstrings(list);
  Result := stringreplace(Result, '&', '&&', []);
end;

procedure TForm3.sublabelsClick(Sender: TObject);
var
  sublabeltemp: IXMLRecordLabelType;
  u, ind: integer;
  artists: string;
begin
  ind := GetRecordLabelIndex(sublabels.items[sublabels.ItemIndex]);
  if ind <> -1 then
  begin
    sublabeltemp := predefrecordlabels.RecordLabel[ind];
    sublabelname.Caption := sublabeltemp.Name;
    sublabelgenre.Caption := sublabeltemp.ReleasesMainGenre + ' / ' +
      sublabeltemp.ReleasesSubGenre;
    sublabelreleasetypes.Caption := GetReltypes(sublabeltemp.ReleaseSettings);
    sublabelfounded.Caption := sublabeltemp.foundeddate;
    if sublabeltemp.parentlabel <> '' then
    begin
      subparentlabel.Caption := sublabeltemp.parentlabel;
    end
    else
      subparentlabel.Caption := 'None';

    if sublabeltemp.signedartists.Count = 0 then
    begin
      sublabelsignedartists.Caption := 'None';
    end
    else
    begin
      artists := '';
      for u := 0 to sublabeltemp.signedartists.Count - 1 do
      begin
        artists := artists + sublabeltemp.signedartists.Contract[u].Text;
        if u < sublabeltemp.signedartists.Count - 1 then
        begin
          artists := artists + ', ';
        end;

      end;
      sublabelsignedartists.Caption := artists;
    end;

  end;

end;

procedure TForm3.movetonewlabelClick(Sender: TObject);
begin
  choosenewlabel.Visible := movetonewlabel.Checked;
  if movetonewlabel.Checked = False then
  begin
    therecordlabel.LabelDefunctMoveTarget := '';
  end;

  debug('DefunctMoveTarget: ' + therecordlabel.LabelDefunctMoveTarget);
end;

procedure TForm3.choosenewlabelClick(Sender: TObject);
begin
  therecordlabel.LabelDefunctMoveTarget := choosenewlabel.Text;
end;

procedure TForm3.terminateremainingClick(Sender: TObject);
begin
  therecordlabel.LabelDefunctTerminateRemaining := terminateremaining.Checked;
end;

procedure TForm3.recordlabelmenuPopup(Sender: TObject);
begin
  if RecordLabelList.selected <> nil then
  begin
    DiscoGSCheckforsublabels1.Enabled := True;
  end
  else
    DiscoGSCheckforsublabels1.Enabled := False;

end;

procedure DiscoGSImportLabelMain(Name: string);
begin

end;

procedure DiscoGSImportLabel(Name: string);
var
  str: string;
  sublabeldata, sublabelsearchdata, labeldata: IXMLResp;
  Data: IXMLResp;
  info: TStrings;
  z, ind: integer;
  labeltarget: IXMLRecordLabelType;
  thelabel: string;
  thelabelDiscoGS: string;
  theresult: IXMLSearchResultList;
  parentlabelDiscoGSName: string;
  mainlabelind: integer;
  generatednew, oldset, Y, i: integer;
begin

  generatednew := 0;
  oldset := 0;
  info := TStringList.Create;
  str := Name;
  Data := DiscoGSPerformSearch(str, 'all');
  debug('Number of results: ' + IntToStr(Data.searchresults.Count));
  debug('Number of exact results: ' + IntToStr(Data.Exactresults.Count));
  if Data.searchresults.Count = 0 then
  begin
    MessageDlg('Nothing found!', mtInformation, [mbOK], 0);
  end;

  if Data.searchresults.Count > 0 then
    theresult := Data.searchresults;

  if Data.Exactresults.Count > 0 then
  begin
    debug('Over ride with saatanan EXACT PASKA');
    theresult := Data.Exactresults;
  end;

  for i := 0 to theresult.Count - 1 do
  begin
    debug('VITTU CHECKING HOMO ' + theresult.Result[i].title);
    // look for absolutely exact match
    if (theresult.Result[i].Type_ = 'label') and
      (str = theresult.Result[i].title) then
    begin
      // debug('Exact Match! Using this one...');
      info.add('-- Record label info --');

      labeldata := DiscoGSGetLabel(theresult.Result[i].Uri);
      // This is one heck of a nightmare because ... there may be several with the same name, UGH! (1) (2) etc.

      if labeldata.Label_.parentlabel <> '' then
      begin
        parentlabelDiscoGSName := labeldata.Label_.parentlabel;
        thelabel := ConvertDiscoGSArtistNameString
          (labeldata.Label_.parentlabel);
        info.add('Sublabel of ' + labeldata.Label_.parentlabel);
        ind := GetRecordLabelIndex(thelabel);
        if ind = -1 then
        begin
          debug('Creating parent label..');
          generatednew := generatednew + 1;
          labeltarget := GenerateNewLabel(thelabel);
          labeltarget.parentlabel := '';
          // DiscoGSImportLabel(thelabeldiscogs);
        end;

      end;

      if labeldata.Label_.sublabels.Count > 0 then
      begin
        info.add('Sublabels:');
        // debug('sub labels on this label:');
        for z := 0 to labeldata.Label_.sublabels.Count - 1 do
        begin
          // check if label can be autoset
          thelabelDiscoGS := labeldata.Label_.sublabels.Label_[z];
          thelabel := ConvertDiscoGSArtistNameString
            (labeldata.Label_.sublabels.Label_[z]);
          ind := GetRecordLabelIndex(thelabel);
          if ind <> -1 then
          begin
            debug('Label ' + thelabel + ' exists!');

            labeltarget := predefrecordlabels.RecordLabel[ind];
            if labeltarget.parentlabel <> str then
            begin
              if labeltarget.parentlabel = '' then
                debug('Moved from top level to  Target=' + str)
              else

                debug('Moved from wrong label "' + labeltarget.parentlabel +
                  '" Target=' + str);
              labeltarget.parentlabel := ConvertDiscoGSArtistNameString(str);

              // ask if you want to update  label data

            end;

            case MessageDlg('Update existing label ' + labeltarget.Name +
              ' data with' + #13 + #10 +
              'profile and contact info from DiscoGS?', mtConfirmation,
              [mbYes, mbNo], 0) of
              mrYes:
                begin

                  debug('Trying to get label data');
                  sublabelsearchdata := DiscoGSPerformSearch(labeltarget.Name,
                    'labels');
                  for Y := 0 to sublabelsearchdata.searchresults.Count - 1 do
                  begin
                    if sublabelsearchdata.searchresults.Result[Y]
                      .title = labeltarget.Name then
                    begin
                      debug('Grabbing data...  ' + thelabelDiscoGS + ' vs ' +
                        sublabelsearchdata.searchresults.Result[Y].title);
                      sublabeldata :=
                        DiscoGSGetLabel
                        (sublabelsearchdata.searchresults.Result[Y].Uri);
                      debug('Done, applying info');
                      debug('double check: ' + sublabeldata.Label_.Name);
                      if sublabeldata.Label_.profile <> '' then
                        labeltarget.LabelDescription :=
                          sublabeldata.Label_.profile;
                      if sublabeldata.Label_.contactinfo <> '' then
                        labeltarget.LabelDescription :=
                          labeltarget.LabelDescription + #13#10 +
                          'Contact info: ' + #13#10 +
                          sublabeldata.Label_.contactinfo;

                      if sublabeldata.Label_.sublabels.Count > 0 then
                      begin
                        debug('Recursive SUBLABEL Import for existing label OH MY GOOD!!');
                        DiscoGSImportLabel(sublabeldata.Label_.Name);
                      end;

                      Break;
                    end;

                  end;

                end;

            end;

            oldset := oldset + 1;
          end
          else
          begin
            debug('Label did not exist, creating');
            labeltarget := GenerateNewLabel(thelabel);
            labeltarget.parentlabel := ConvertDiscoGSArtistNameString(str);
            debug('Trying to get label data');
            sublabelsearchdata := DiscoGSPerformSearch(thelabelDiscoGS,
              'labels');
            debug('Result==' +
              IntToStr(sublabelsearchdata.searchresults.Count));
            debug('Exact==' + IntToStr(sublabelsearchdata.Exactresults.Count));
            for Y := 0 to sublabelsearchdata.searchresults.Count - 1 do
            begin
              debug('result ' + IntToStr(Y) + ': ' +
                sublabelsearchdata.searchresults.Result[Y].Type_ + ', ' +
                sublabelsearchdata.searchresults.Result[Y].title + ', ' +
                sublabelsearchdata.searchresults.Result[Y].Uri);

              if sublabelsearchdata.searchresults.Result[Y].title = thelabelDiscoGS
              then

              begin
                debug('Grabbing data...  ' + thelabelDiscoGS + ' vs ' +
                  sublabelsearchdata.searchresults.Result[Y].title);
                sublabeldata :=
                  DiscoGSGetLabel
                  (sublabelsearchdata.searchresults.Result[Y].Uri);
                debug('Done, applying info');
                debug('double check: ' + sublabeldata.Label_.Name);
                if sublabeldata.Label_.sublabels.Count > 0 then
                begin
                  debug('Recursive SUBLABEL Import!');
                  DiscoGSImportLabel(sublabeldata.Label_.Name);
                end;

                if sublabeldata.Label_.profile <> '' then
                  labeltarget.LabelDescription := sublabeldata.Label_.profile;
                if sublabeldata.Label_.contactinfo <> '' then
                  labeltarget.LabelDescription := labeltarget.LabelDescription +
                    #13#10 + 'Contact info: ' + #13#10 +
                    sublabeldata.Label_.contactinfo;

                Break;
              end;

            end;

            if sublabelsearchdata.searchresults.Count = 1 then
            begin
            end;

            // labeltarget.LabelDescription := labeltarget.labeldescription+#13#10+
            generatednew := generatednew + 1;
          end;

          info.add(thelabel);
        end;
      end;

      if (labeldata.Label_.parentlabel = '') and
        (labeldata.Label_.sublabels.Count = 0) then
        info.add('No sublabels, no parent label.');
      info.add('');
      if generatednew > 0 then
        info.add(IntToStr(generatednew) + ' new labels created.');
      if oldset > 0 then
        info.add(IntToStr(oldset) + ' old labels moved to parent label ' +
          str + '.');
      info.add('');
      if generatednew > 0 then
        info.add('Remember to manually edit the new labels for correct information.');
      debug('Summary: ' + info.Text);

    end;
  end;

end;

procedure TForm3.DiscoGSCheckforsublabels1Click(Sender: TObject);
var
  searchstr: string;
  mainlabelind: integer;
  labeldata: IXMLResp;
  labeltarget: IXMLRecordLabelType;

begin

  searchresult := DiscoGSPerformSearch(RecordLabelList.selected.Text, 'labels');
  if searchresult.searchresults.Count = 0 then
  begin
    MessageDlg('No results!', mtInformation, [mbOK], 0);
    exit;
  end;

  showresults(searchresult);
  if (searchresults.ModalResult = mrCancel) then
  begin
    debug('canceled!');
    exit;
  end;

  debug('Chosen url == ' + targeturl);
  labeldata := DiscoGSGetLabel(targeturl);
  debug('Got label data! ' + labeldata.Label_.Name);

  mainlabelind := GetRecordLabelIndex
    (ConvertDiscoGSArtistNameString(labeldata.Label_.Name));
  if mainlabelind = -1 then
  begin
    debug('Creating main label!');

    labeltarget := GenerateNewLabel
      (ConvertDiscoGSArtistNameString(labeldata.Label_.Name));
    labeltarget.LabelDescription := labeldata.Label_.profile;
    DiscoGSImportLabel(labeldata.Label_.Name);
    // labeltarget.ParentLabel :=  labeldata.Label_.ParentLabel;
    UpdateRecordLabels;
    updaterecordlabellists;

  end
  else
  begin
    labeltarget := predefrecordlabels.RecordLabel[mainlabelind];
    labeltarget.LabelDescription := labeldata.Label_.profile;
    debug('Updated description');
    DiscoGSImportLabel(labeldata.Label_.Name);

  end;

  // now check what else there be
  // DiscoGSImportLabel(selectedname);

  updaterecordlabellists;
  UpdateRecordLabels;
end;

procedure TForm3.labeldescKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  therecordlabel.LabelDescription := labeldesc.Text;
end;

procedure TForm3.btn2Click(Sender: TObject);
var
  searchstr: string;
  mainlabelind: integer;
  labeldata: IXMLResp;
  labeltarget: IXMLRecordLabelType;
begin
  searchstr := Inputbox('Enter search string', 'request', '');
  if searchstr <> '' then
  begin

    searchresult := DiscoGSPerformSearch(searchstr, 'label');

    if searchresult.searchresults.Count = 0 then
    begin
      MessageDlg('No results!', mtInformation, [mbOK], 0);
      exit;
    end;

    showresults(searchresult);
    if (searchresults.ModalResult = mrCancel) then
    begin
      debug('canceled!');
      exit;
    end;

    debug('Chosen url == ' + targeturl);
    labeldata := DiscoGSGetLabel(targeturl);
    debug('Got label data! ' + labeldata.Label_.Name);
    mainlabelind := GetRecordLabelIndex
      (ConvertDiscoGSArtistNameString(labeldata.Label_.Name));
    if mainlabelind = -1 then
    begin
      debug('Creating main label!');

      labeltarget := GenerateNewLabel
        (ConvertDiscoGSArtistNameString(labeldata.Label_.Name));
      labeltarget.LabelDescription := labeldata.Label_.profile;
      DiscoGSImportLabel(labeldata.Label_.Name);
      // labeltarget.ParentLabel :=  labeldata.Label_.ParentLabel;
      UpdateRecordLabels;
      updaterecordlabellists;

    end
    else
    begin
      labeltarget := predefrecordlabels.RecordLabel[mainlabelind];
      labeltarget.LabelDescription := labeldata.Label_.profile;
      DiscoGSImportLabel(labeldata.Label_.Name);
      debug('Updated description');
    end;

  end;

end;

procedure TForm3.labelisactiveClick(Sender: TObject);
begin
  therecordlabel.LabelActive := labelisactive.Checked;
end;

procedure TForm3.DiscoGSGenerateDiscographyreferencedata1Click(Sender: TObject);
var
  X, Y, z, r: integer;
  labeldata: IXMLResp;
  releasetemp: IXMLResp;
  Text: TStrings;
  outputfilename, searchstr: string;
  formatinfo: XMLExportData.IXMLFormatInfo;
  descriptioninfo: XMLExportData.IXMLFormatDescription;
  imageinfo: XMLExportData.IXMLImageInfo;
  artistinfo: XMLExportData.IXMLArtistInfo;
  trackinfo: XMLExportData.IXMLTrackInfo;
  extraartistinfo: XMLExportData.IXMLArtistInfo;
  recordlabelinfo: XMLExportData.IXMLLabelInfo;
  mainlabelind: integer;
  releasenode: XMLExportData.IXMLReleaseDetails;
begin

  // XML Output here!

  if DiscoGSName.Text <> '' then
    searchresult := DiscoGSPerformSearch(DiscoGSName.Text, 'labels')
  else
    searchresult := DiscoGSPerformSearch(RecordLabelList.selected.Text,
      'labels');
  if searchresult.searchresults.Count = 0 then
  begin
    MessageDlg('No results!', mtInformation, [mbOK], 0);
    exit;
  end;

  showresults(searchresult);
  if (searchresults.ModalResult = mrCancel) then
  begin
    debug('canceled!');
    exit;
  end;

  labeldata := DiscoGSGetLabel(targeturl);
  debug('LabelData  -- Request count == ' + IntToStr(labeldata.Requests));
  XMLExporter := NewDataRoot;
  XMLExporter := GetDataRoot(XMLManager.RecordLabelExportXML);

  Text := TStringList.Create;

  XMLExporter.Release.Clear;

  // searchresult := DiscoGSPerformSearch(searchstr, 'labels');
  XMLExporter.Label_.Name := labeldata.Label_.Name;

  for r := 0 to labeldata.Label_.Releases.Count - 1 do
  begin

    debug('Release: ' + IntToStr(r) + ' / ' +
      IntToStr(labeldata.Label_.Releases.Count) + ', ' +
      labeldata.Label_.Releases.Release[r].Artist + ' - ' +
      labeldata.Label_.Releases.Release[r].title + ', ' +
      labeldata.Label_.Releases.Release[r].Catno);

    releasetemp := DiscoGSGetRelease('http://www.discogs.com/release/' +
      IntToStr(labeldata.Label_.Releases.Release[r].id));
    releasenode := XMLExporter.Release.add;
    releasenode.id := releasetemp.Release.id;
    for z := 0 to releasetemp.Release.Images.Count - 1 do
    begin

      imageinfo := releasenode.Images.add;
      imageinfo.Uri := releasetemp.Release.Images.Image[z].Uri;
      imageinfo.Uri150 := releasetemp.Release.Images.Image[z].Uri150;
      imageinfo.Type_ := releasetemp.Release.Images.Image[z].Type_;
      imageinfo.Height := releasetemp.Release.Images.Image[z].Height;
      imageinfo.Width := releasetemp.Release.Images.Image[z].Width;

    end;
    for z := 0 to releasetemp.Release.artists.Count - 1 do
    begin
      artistinfo := releasenode.artists.add;
      artistinfo.Name := releasetemp.Release.artists.Artist[z].Name;
      artistinfo.Anv := releasetemp.Release.artists.Artist[z].Anv;
      artistinfo.Tracks := releasetemp.Release.artists.Artist[z].Tracks;
      artistinfo.Join := releasetemp.Release.artists.Artist[z].Join;
    end;
    releasenode.title := releasetemp.Release.title;
    for z := 0 to releasetemp.Release.Labels.Count - 1 do
    begin
      recordlabelinfo := releasenode.Labels.add;
      recordlabelinfo.Catno := releasetemp.Release.Labels.Label_[z].Catno;
      recordlabelinfo.Name := releasetemp.Release.Labels.Label_[z].Name;
    end;
    for z := 0 to releasetemp.Release.Extraartists.Count - 1 do
    begin
      extraartistinfo := releasenode.Extraartists.add;
      extraartistinfo.Name := releasetemp.Release.Extraartists.Artist[z].Name;
      extraartistinfo.Anv := releasetemp.Release.Extraartists.Artist[z].Anv;
      extraartistinfo.Role := releasetemp.Release.Extraartists.Artist[z].Role;
      extraartistinfo.Tracks := releasetemp.Release.Extraartists.Artist
        [z].Tracks;
      extraartistinfo.Join := releasetemp.Release.Extraartists.Artist[z].Join;
    end;
    releasenode.Country := releasetemp.Release.Country;
    releasenode.Released := releasetemp.Release.Released;
    releasenode.Notes := releasetemp.Release.Notes;
    for z := 0 to releasetemp.Release.genres.Count - 1 do
      releasenode.genres.add(releasetemp.Release.genres[z]);

    for z := 0 to releasetemp.Release.Styles.Count - 1 do
      releasenode.Styles.add(releasetemp.Release.Styles[z]);

    for z := 0 to releasetemp.Release.Formats.Count - 1 do
    begin
      formatinfo := releasenode.Formats.add;
      formatinfo.Name := releasetemp.Release.Formats.format[z].Name;
      formatinfo.Qty := releasetemp.Release.Formats.format[z].Qty;
      for X := 0 to releasetemp.Release.Formats.format[z].Count - 1 do
      begin
        descriptioninfo := formatinfo.add;
        for Y := 0 to releasetemp.Release.Formats.format[z].Descriptions[X]
          .Count - 1 do
          descriptioninfo.add(releasetemp.Release.Formats.format[z].Descriptions
            [X].Description[Y]);
      end;
    end;

    for z := 0 to releasetemp.Release.tracklist.Count - 1 do
    begin
      trackinfo := releasenode.tracklist.add;
      trackinfo.position := releasetemp.Release.tracklist.Track[z].position;
      for X := 0 to releasetemp.Release.tracklist.Track[z].artists.Count - 1 do
      begin
        artistinfo := trackinfo.artists.add;
        artistinfo.Name := releasetemp.Release.tracklist.Track[z]
          .artists.Artist[X].Name;
        artistinfo.Anv := releasetemp.Release.tracklist.Track[z]
          .artists.Artist[X].Anv;
        artistinfo.Role := releasetemp.Release.tracklist.Track[z]
          .artists.Artist[X].Role;
        artistinfo.Join := releasetemp.Release.tracklist.Track[z]
          .artists.Artist[X].Join;
      end;

      for X := 0 to releasetemp.Release.tracklist.Track[z]
        .Extraartists.Count - 1 do
      begin
        artistinfo := trackinfo.Extraartists.add;
        artistinfo.Name := releasetemp.Release.tracklist.Track[z]
          .Extraartists.Artist[X].Name;
        artistinfo.Anv := releasetemp.Release.tracklist.Track[z]
          .Extraartists.Artist[X].Anv;
        artistinfo.Role := releasetemp.Release.tracklist.Track[z]
          .Extraartists.Artist[X].Role;
        artistinfo.Join := releasetemp.Release.tracklist.Track[z]
          .Extraartists.Artist[X].Join;
      end;
      trackinfo.title := releasetemp.Release.tracklist.Track[z].title;
      trackinfo.duration := releasetemp.Release.tracklist.Track[z].duration;
    end;

  end;

  XMLManager.RecordLabelExportXML.SaveToFile(gamepath + '\DiscoGSData\' +
    labeldata.Label_.Name + '_DataExport.xml');
  debug('Requests now: ' + IntToStr(releasetemp.Requests));
end;

procedure TForm3.selectaffectedSubLabelsClick(Sender: TObject);
var
  t: integer;
  temp: TStrings;
begin
  therecordlabel.LabelDefunctSublabelSelection := '';
  temp := TStringList.Create;
  for t := 0 to selectaffectedSubLabels.items.Count - 1 do
  begin
    if selectaffectedSubLabels.Checked[t] then
      temp.add(selectaffectedSubLabels.items[t]);
  end;
  debug('TEMP = ' + temp.CommaText);
  therecordlabel.LabelDefunctSublabelSelection := temp.CommaText;

end;

procedure TForm3.Getsublabelcount1Click(Sender: TObject);
begin

  debug(IntToStr(getsublabelcount(predefrecordlabels,
    FindRecordLabel(RecordLabelList.selected.Text, predefrecordlabels))) +
    ' sublabels');
end;

procedure TForm3.Dumppregenreleasepool1Click(Sender: TObject);
var
  Count, i: integer;
begin
  Count := 0;
  for i := 0 to predefartists.Count - 1 do
  begin
    if predefartists.band[i].PredefDiscoGraphy.Count > 0 then
    begin
      debug(predefartists.band[i].Name + ' pre-gen pool (count=' +
        IntToStr(predefartists.band[i].PredefDiscoGraphy.Count) + ')');
      /// predefartists.Band[i].PredefDiscoGraphy.Clear;
      Inc(Count, predefartists.band[i].PredefDiscoGraphy.Count);
    end;
  end;

  for i := 0 to predefrecordlabels.Count - 1 do
  begin
    if predefrecordlabels.RecordLabel[i].PredefDiscoGraphy.Count > 0 then
    begin
      debug(predefrecordlabels.RecordLabel[i].Name + ' pre-gen pool (count=' +
        IntToStr(predefrecordlabels.RecordLabel[i]
        .PredefDiscoGraphy.Count) + ')');
      /// predefartists.Band[i].PredefDiscoGraphy.Clear;
      Inc(Count, predefrecordlabels.RecordLabel[i].PredefDiscoGraphy.Count);
    end;

  end;

  debug('Pre-generated release count is: ' + IntToStr(Count));
end;

procedure TForm3.DeactivateLabeltree1Click(Sender: TObject);
var
  thelabel: IXMLRecordLabelType;
begin

  thelabel := FindRecordLabel(RecordLabelList.selected.Text,
    predefrecordlabels);
  thelabel.LabelActive := False;

  SetLabelTreeActiveState(predefrecordlabels, thelabel, False);
end;

procedure TForm3.Deleteallsublabels1Click(Sender: TObject);
var
  thelabel: IXMLRecordLabelType;
begin

  thelabel := FindRecordLabel(RecordLabelList.selected.Text,
    predefrecordlabels);

  DeleteLabelTree(predefrecordlabels, thelabel);
  UpdateRecordLabels;
  updaterecordlabellists;
end;

procedure TForm3.Button252Click(Sender: TObject);
var
  i: integer;
  labelslist: TStrings;
  errorslist: TStrings;
begin
  labelslist := TStringList.Create;
  errorslist := TStringList.Create;
  for i := 0 to predefrecordlabels.Count - 1 do
  begin
    errorslist.Clear;

    therecordlabel := predefrecordlabels.RecordLabel[i];
    if therecordlabel.LabelActive = True then
    begin
      if (therecordlabel.Releasecodes.Vinyl = '') and
        (therecordlabel.Releasecodes.Cd = '') and
        (therecordlabel.Releasecodes.Digital = '') then
      begin
        errorslist.add('Null release codes');

      end;

      if (therecordlabel.ReleasesMainGenre = '') and
        (therecordlabel.ReleasesSubGenre = '') then
      begin

        errorslist.add('No genre');
      end;

      if therecordlabel.LabelManagers.Count = 0 then
        errorslist.add('No label managers');

      if therecordlabel.Contact = '' then
        errorslist.add('Null contact mail');

      if therecordlabel.foundeddate = '1.1.2000' then
      begin

        errorslist.add('Default establishment date');
      end;
      if errorslist.Count > 0 then
      begin
        if therecordlabel.parentlabel <> '' then
          labelslist.add(therecordlabel.Name + ' (Sublabel of ' +
            therecordlabel.parentlabel + '): ')
        else

          labelslist.add(therecordlabel.Name + ': ');

        labelslist.add('');
        labelslist.add(errorslist.Text);
      end;
    end;
  end;
  labelslist.Text := 'Labels having errors: ' + labelslist.Text;

  labelslist.SaveToFile('LabelErrors.txt');
  ShellExecEx('LabelErrors.txt', '', '', SW_SHOW);
end;

procedure TForm3.labellaunchmsgKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  therecordlabel.LabelLaunchMessage := labellaunchmsg.Text;

end;

procedure TForm3.relaunchmsgKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  therecordlabel.LabelRelaunchMessage := relaunchmsg.Text;

end;

procedure TForm3.relaunchdateKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  therecordlabel.LabelRelaunchDate := relaunchdate.Text;

end;

procedure TForm3.Button250Click(Sender: TObject);
var
  X, u: integer;
begin
  for u := 0 to predefartists.Count - 1 do
  begin
    for X := 0 to predefartists.band[u].Members.Count - 1 do
    begin
      if (predefartists.band[u].Members.Artist[X].BirthDate = '') and
        (predefartists.band[u].Members.Artist[X].FirstName <> '') then
      begin
        predefartists.band[u].Members.Artist[X].BirthDate :=
          datetostr(encodedateday(predefartists.band[u].Members.Artist[X]
          .birthyear, 1 + random(365)));
        debug('Birthdate for ' + predefartists.band[u].Members.Artist[X]
          .FirstName + ' ' + predefartists.band[u].Members.Artist[X].lastname +
          ' of ' + predefartists.band[u].Name + ': ' + predefartists.band[u]
          .Members.Artist[X].BirthDate);

      end
      else if (predefartists.band[u].Members.Artist[X].FirstName = '') then
        debug('Skipping invalid homo vitun paska!');

    end;

  end;

end;

procedure TForm3.Button251Click(Sender: TObject);
begin
  GenericGPTApiDialog.showmodal;
  if GenericGPTApiDialog.ModalResult = mrOk then
  begin
    labeldesc.Text := GenericGPTApiDialog.ollamaResult.Text;
    therecordlabel.LabelDescription := labeldesc.Text;
  end;
end;

procedure TForm3.Button253Click(Sender: TObject);
var
  u: integer;
  managername: string;
begin
  for u := 0 to predefrecordlabels.Count - 1 do
  begin
    if predefrecordlabels.RecordLabel[u].LabelManagers.Count = 0 then
    begin
      managername := GenerateRandomname;
      predefrecordlabels.RecordLabel[u].LabelManagers.add(managername);

    end;
    if (predefrecordlabels.RecordLabel[u].Contact = '') and
      (predefrecordlabels.RecordLabel[u].LabelManagers.Count > 0) then
    begin
      predefrecordlabels.RecordLabel[u].Contact :=
        predefrecordlabels.RecordLabel[u].LabelManagers.Person[0] +
        '@gmail.com';
      predefrecordlabels.RecordLabel[u].Contact :=
        lowercase(ReplaceMailChars(predefrecordlabels.RecordLabel[u].Contact));
      debug('contact set to ' + predefrecordlabels.RecordLabel[u].Contact);
    end;

  end;

end;

procedure TForm3.relnumstartsfromKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  if relnumstartsfrom.Text <> '' then
  begin
    therecordlabel.ReleaseNumberStart := StrToInt(relnumstartsfrom.Text);
    digitalrelcodeprev.Caption := format(therecordlabel.Releasecodes.Digital,
      [therecordlabel.ReleaseNumberStart + 1]);
    cdrelcodeprev.Caption := format(therecordlabel.Releasecodes.Cd,
      [therecordlabel.ReleaseNumberStart + 1]);
    vinylrelcodeprev.Caption := format(therecordlabel.Releasecodes.Vinyl,
      [therecordlabel.ReleaseNumberStart + 1]);

  end;

end;

procedure TForm3.coproducerroleClick(Sender: TObject);
begin
  theproducer.Artistrole := coproducerrole.Text;
end;

procedure TForm3.Autoassignphotos1Click(Sender: TObject);
var
  ind: integer;
  u: integer;
begin
  UpdatePhotosDatabase;

  for u := 0 to predefartists.Count - 1 do
  begin
    if predefartists.band[u].soloproject = 1 then
    begin
      ind := vfs_get_file_index_with_mask(Photos,
        predefartists.band[u].Name + '*.*');
      if ind <> -1 then
      begin
        debug('Got photo for ' + predefartists.band[u].Name + ': ' +
          Photos.files[ind].filename);
        predefartists.band[u].Members.Artist[0].MemberPhoto :=
          extractfilename(Photos.files[ind].filename);
      end;

    end;
  end;
end;

procedure TForm3.Button254Click(Sender: TObject);
var
  ind, u: integer;
  relgrp: string;
  grplist: TStringList;
begin
  ///spSkinSelectValueDialog1.SelectValues.Clear;
end;

procedure TForm3.SetlabeltreegenreQuickeditspecificsublabelslater1Click
  (Sender: TObject);
var
  genre: string;
  i: integer;
  thelabel: IXMLRecordLabelType;
begin

  thelabel := FindRecordLabel(RecordLabelList.selected.Text,
    predefrecordlabels);

  if thelabel <> nil then
  begin
    form9.showmodal;
    if form9.ModalResult = mrOk then
    begin
      genre := form9.ComboBox1.Text;
      Setlabeltreegenre(predefrecordlabels, thelabel, genre);

    end;
  end;

end;

procedure TForm3.nfotemplatetxtKeyDown(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  if (Key = VK_INSERT) and (Shift = []) then
  begin
    InsertOn := not InsertOn;
    if InsertOn = True then
      insertmodestate.Caption := '<< OVERWRITE MODE OFF >>'
    else
      insertmodestate.Caption := '<< OVERWRITE MODE ON >>';
  end;
end;

procedure TForm3.nfotemplatetxtKeyPress(Sender: TObject; var Key: char);
begin
  if ((nfotemplatetxt.SelLength = 0) and (not InsertOn)) then
    nfotemplatetxt.SelLength := 1;
end;

procedure TForm3.DumpNFOmarkers1Click(Sender: TObject);
var
  markerlist: TStrings;
begin

end;

procedure TForm3.nfotemplatetxtClick(Sender: TObject);
begin
  selchars.Caption := 'Selected chars: ' + IntToStr(nfotemplatetxt.SelLength);
end;

procedure TForm3.nfotemplatetxtMouseMove(Sender: TObject; Shift: TShiftState;
  X, Y: integer);
begin
  selchars.Caption := 'Selected chars: ' + IntToStr(nfotemplatetxt.SelLength);
end;

procedure TForm3.maxwrapsizeKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  if (StrIsDigit(maxwrapsize.Text) = False) then
  begin
    debug('FUCK YOU! THIS IS NOT VITTU A NUMBER VITTU: ' + maxwrapsize.Text);
    exit;
  end;
  if (maxwrapsize.Text <> '') and (StrIsDigit(maxwrapsize.Text)) then
  begin
    thescenegrp.NFOSettings.WordWrapWidth := StrToInt(maxwrapsize.Text);
  end;
end;

procedure TForm3.maxdatalengthKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  if (StrIsDigit(maxdatalength.Text) = False) then
  begin
    debug('FUCK YOU! THIS IS NOT VITTU A NUMBER VITTU: ' + maxdatalength.Text);
    exit;
  end;
  if (maxdatalength.Text <> '') and (StrIsDigit(maxdatalength.Text)) then
  begin
    thescenegrp.NFOSettings.WordWrapWidth := StrToInt(maxdatalength.Text);
  end;
end;

procedure TForm3.centeredtitlespaceKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  if (StrIsDigit(centeredtitlespace.Text) = False) then
  begin
    debug('FUCK YOU! THIS IS NOT VITTU A NUMBER VITTU: ' +
      centeredtitlespace.Text);
    exit;
  end;
  if (centeredtitlespace.Text <> '') and (StrIsDigit(centeredtitlespace.Text))
  then
  begin
    thescenegrp.NFOSettings.CenteringLength :=
      StrToInt(centeredtitlespace.Text);
  end;
end;

procedure TForm3.bandwebsiteurlKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  theband.BandWebsite := bandwebsiteurl.Text;

end;

procedure TForm3.Button261Click(Sender: TObject);
begin
  thesamplelib.LibraryContent.Clear;
  UpdateFolders;
end;

procedure TForm3.Button262Click(Sender: TObject);
begin
  thesamplelib.AdditionalFiles.Clear;
  UpdateAdditionalFolders;
end;

procedure TForm3.Button263Click(Sender: TObject);
var
  oldname: string;
  i, j: integer;
begin
  oldname := theband.Name;
  theband.Name := bandname.Text;
  ListBox3.items[ListBox3.ItemIndex] := theband.Name;
  UpdateArtistCache(predefartists);
  UpdatePreDefBands;
  ListBox3.ItemIndex := ListBox3.items.IndexOf(theband.Name);

  for i := 0 to predefrecordlabels.Count - 1 do
  begin
    for j := 0 to predefrecordlabels.RecordLabel[i].signedartists.Count - 1 do
    begin
      if predefrecordlabels.RecordLabel[i].signedartists.Contract[j].Text = oldname
      then
      begin
        predefrecordlabels.RecordLabel[i].signedartists.Contract[j].Text :=
          theband.Name;
        debug('updated contract on ' + predefrecordlabels.RecordLabel[i].Name +
          ' -> ' + theband.Name);
      end;
    end;
  end;

  debug('Artist name updated ' + oldname + ' -> ' + theband.Name);
  debug('Refreshing artist selector windows');
  UpdateArtists;
  debug('done');
end;

function GetSongNameIndex(str: string): integer;
var
  Y: integer;
begin
  Result := -1;
  for Y := 0 to thesongnamegrp.Count - 1 do
  begin
    if thesongnamegrp.Name[Y] = str then
    begin
      Result := Y;
      exit;
    end;

  end;

end;

procedure TForm3.Button264Click(Sender: TObject);
var
  sourcelist, deletelist: TStrings;
  ind, X, u: integer;
begin
  sourcelist := TStringList.Create;
  deletelist := TStringList.Create;
  ind := songnamegenrelist.items.IndexOf('Psychedelic');

  for u := 0 to thesongnames.SongNameGroup[ind].Count - 1 do
  begin
    sourcelist.add(thesongnames.SongNameGroup[ind].Name[u]);
  end;

  if (thesongnamegrp.genre = 'Finnish Psytrance') and (ind <> -1) then
  begin
    for X := 0 to thesongnamegrp.Count - 1 do
    begin
      if sourcelist.IndexOf(thesongnamegrp.Name[X]) <> -1 then
      begin
        if deletelist.IndexOf(IntToStr(X)) = -1 then
        begin
          deletelist.add(thesongnamegrp.Name[X]);
          debug('Deleting song name ' + thesongnamegrp.Name[X]);
        end;
        // thesongnamegrp.Delete(x);
      end;
    end;
    for X := 0 to deletelist.Count - 1 do
    begin
      ind := GetSongNameIndex(deletelist[X]);
      if ind <> -1 then
      begin
        thesongnamegrp.Delete(ind);
        debug('DELETE: ' + deletelist[X]);
      end
      else
        debug('INDEX VITTU -1 for ' + deletelist[X]);

    end;

  end
  else
    MessageDlg('suomisaundi not selected or jotain vittu gone wrong.', mtError,
      [mbOK], 0);

  updatesongnamelist;

end;

procedure TForm3.DaysBetweenTest1Click(Sender: TObject);
var
  ANow, AThen: TDateTime;
begin
  AThen := EncodeDate(2006, 11, 30);
  ANow := EncodeDate(2006, 12, 1);
  debug('Daysbetween == ' + IntToStr(DaysBetween(AThen, ANow)));
end;

procedure TForm3.Button265Click(Sender: TObject);
begin
  selectedmusicstore.MSG_Established := '';
  selectedmusicstore.MSG_OrderReceipt := '';
  selectedmusicstore.MSG_NewsLetter := '';
  worldeventmsg.ItemIndex := -1;
  receiptmsg.ItemIndex := -1;
  newslettermsg.ItemIndex := -1;
end;

procedure TForm3.Button266Click(Sender: TObject);
var
  j: integer;
var
  funds: extended;
begin
  for j := 0 to predefrecordlabels.Count - 1 do
  begin
    if predefrecordlabels.RecordLabel[j].cash < 100000 then
    begin
      debug('Reallocating funds for ' + predefrecordlabels.RecordLabel[j].Name);
      predefrecordlabels.RecordLabel[j].cash := random(1000) * 10000;
      funds := predefrecordlabels.RecordLabel[j].cash;
      debug('Total funds now: ' + format('%0.2m', [funds]));
    end;

  end;

end;

procedure TForm3.Button267Click(Sender: TObject);
var
  t: integer;
begin
  // 1.00 means same as defined MSRP
  // less than 1.00 means cheaper and more than 1.00 means more expensive
  for t := 0 to musicshopdata.Count - 1 do
  begin
    musicshopdata.Store[t].PhysicalCopyShippingCost := 0.0;
    musicshopdata.Store[t].MaxShippingDays := 0;

  end;

end;

procedure TForm3.pricemodKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  if pricemod.Text <> '' then
    selectedmusicstore.PhysicalCopyPriceMod := strtofloat(pricemod.Text);

end;

procedure TForm3.Button155Click(Sender: TObject);
begin
  musicshopdata.Delete(musicshoplist.ItemIndex);
  UpdateMusicShopList;
end;

procedure TForm3.maxshiptimeKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  if maxshiptime.Text <> '' then
    selectedmusicstore.MaxShippingDays := StrToInt(maxshiptime.Text);

end;

procedure TForm3.shippingcostKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  if shippingcost.Text <> '' then
    selectedmusicstore.PhysicalCopyShippingCost :=
      strtofloat(shippingcost.Text);

end;

procedure TForm3.settracklistClick(Sender: TObject);
begin;
  theselectedlstrack := theliveset.tracklist.Track[settracklist.ItemIndex];
  trackname.Text := theselectedlstrack.Text;
  trackcdrflag.Checked := theselectedlstrack.Cdr;
  trackreclabel.Text := theselectedlstrack.RecordLabel;
  origdur.Text := IntToStr(theselectedlstrack.Originalduration);
  playpercentage.Text := IntToStr(theselectedlstrack.Playdurationpercentage);
  actualduration.Caption :=
    FormatDuration(trunc((theselectedlstrack.Originalduration) *
    (theselectedlstrack.Playdurationpercentage / 100)));
end;

procedure TForm3.Button268Click(Sender: TObject);
var
  z, u: integer;
  curlabel: IXMLRecordLabelType;
  deletelist: TStrings;
  contrind: integer;
begin
  deletelist := TStringList.Create;
  for z := 0 to predefrecordlabels.Count - 1 do
  begin
    for u := 0 to predefrecordlabels.RecordLabel[z].signedartists.Count - 1 do
    begin
      if GetArtistIndex(predefrecordlabels.RecordLabel[z].signedartists.Contract
        [u].Text) = -1 then
      begin
        debug(predefrecordlabels.RecordLabel[z].Name + ' / ' +
          predefrecordlabels.RecordLabel[z].signedartists.Contract[u].Text +
          ' deleted.');
        deletelist.add(predefrecordlabels.RecordLabel[z].Name + ' / ' +
          predefrecordlabels.RecordLabel[z].signedartists.Contract[u].Text);
      end;
    end;

  end;

  for z := 0 to deletelist.Count - 1 do
  begin
    debug('Deletelist vittusaatana: ' + deletelist[z]);
    curlabel := FindRecordLabel(ReturnFirstStringFromPath(deletelist[z]),
      predefrecordlabels);
    contrind := GetContractIndex(ReturnSecondStringFromPath(deletelist[z]),
      curlabel);
    if contrind <> -1 then
    begin
      debug('IT WAZZZ OK!');
      curlabel.signedartists.Delete(contrind);
    end;

  end;

end;

procedure TForm3.Button69Click(Sender: TObject);
begin
  thergsubsect := thergmainsect.add;
  thergsubsect.Name := 'Frenchcore';

  thergsubsect := thergmainsect.add;
  thergsubsect.Name := 'Industrial';

  RefreshRelGenTemplatesSub(tplmaingenre.ItemIndex);

end;

procedure TForm3.Button269Click(Sender: TObject);
var
  curreleasenum: integer;
var
  z, s: integer;
  bandind, pregenind: integer;
begin
  //sortedpregenrelcnt := 0;
  curreleasenum := 0;

  for z := 0 to therecordlabel.PredefDiscoGraphy.Count - 1 do
  begin

    sortedpregenreleases[sortedpregenrelcnt].built_title :=
      RLGetPregenReleaseArtist(therecordlabel.PredefDiscoGraphy.GeneratedRelease
      [z], therecordlabel.PredefDiscoGraphy.GeneratedRelease[z].ReleaseArtists)
      + ' - ' + therecordlabel.PredefDiscoGraphy.GeneratedRelease[z].title;
    sortedpregenreleases[sortedpregenrelcnt].reldate :=
      strtodate(therecordlabel.PredefDiscoGraphy.GeneratedRelease[z]
      .ReleaseTriggerDate);
    // sortedpregenreleases[sortedpregenrelcnt].bandindex := s;
    // sortedpregenreleases[sortedpregenrelcnt].pregenindex := z;
    Inc(sortedpregenrelcnt);

  end;

  for s := 0 to predefartists.Count - 1 do
  begin
    if predefartists.band[s].PredefDiscoGraphy.Count > 0 then
    begin
      for z := 0 to predefartists.band[s].PredefDiscoGraphy.Count - 1 do
      begin
        if predefartists.band[s].PredefDiscoGraphy.GeneratedRelease[z]
          .RecordLabel = therecordlabel.Name then
        begin
          setlength(sortedpregenreleases, sortedpregenrelcnt + 1);
          sortedpregenreleases[sortedpregenrelcnt].built_title :=
            GetPregenReleaseArtistGlobal
            (predefartists.band[s].PredefDiscoGraphy.GeneratedRelease[z],
            predefartists.band[s].PredefDiscoGraphy.GeneratedRelease[z]
            .ReleaseArtists, predefartists.band[s]) + ' - ' + predefartists.band
            [s].PredefDiscoGraphy.GeneratedRelease[z].title;
          sortedpregenreleases[sortedpregenrelcnt].reldate :=
            strtodate(predefartists.band[s].PredefDiscoGraphy.GeneratedRelease
            [z].ReleaseTriggerDate);
          sortedpregenreleases[sortedpregenrelcnt].bandindex := s;
          sortedpregenreleases[sortedpregenrelcnt].pregenindex := z;
          Inc(sortedpregenrelcnt);
        end;
      end;
    end;
  end;

  PregenReleaseBubbleSortReverse(sortedpregenreleases);
  curreleasenum := 0;
  for s := 0 to sortedpregenrelcnt - 1 do
  begin
    // bandind := sortedpregenreleases[s].bandindex;
    // pregenind := sortedpregenreleases[s].pregenindex;
    debug(sortedpregenreleases[s].built_title);
    if therecordlabel.Releasecodes.Vinyl <> '' then
      debug('Cat. no ... : ' + BuildReleaseCode(therecordlabel,
        RELEASE_FORMAT_VINYL, curreleasenum, False, ''))
    else if therecordlabel.Releasecodes.Digital <> '' then
      debug('Cat. no ... : ' + BuildReleaseCode(therecordlabel,
        RELEASE_FORMAT_MP3, curreleasenum, False, ''));

    debug('Release date: ' + datetostr(sortedpregenreleases[s].reldate));
    debug('');

    Inc(curreleasenum);

  end;

end;

procedure DatesBubbleSort(var a: array of ReleaseDates);
var
  i, j: integer;
  t: ReleaseDates;
begin
  for i := High(a) downto Low(a) do
    for j := Low(a) to High(a) - 1 do
      if (a[j].date > a[j + 1].date) then
      begin
        t := a[j];
        a[j] := a[j + 1];
        a[j + 1] := t;
      end;
end;

procedure TForm3.Button270Click(Sender: TObject);
var
  Y: integer;
begin
  if OpenDialog2.Execute then
  begin

    XMLExporter := LoadDataRoot(OpenDialog2.filename);
    discogimport.CheckListBox1.Clear;

    for Y := 0 to XMLExporter.Release.Count - 1 do
    begin
      discogimport.CheckListBox1.items.add('[' + XMLExporter.Release.items[Y]
        .Labels.Label_[0].Catno + '] ' + dggetartistname
        (XMLExporter.Release.items[Y].artists) + ' - ' +
        XMLExporter.Release.items[Y].title + ', ' +
        dggetreleaseformat(XMLExporter.Release.items[Y].Formats));
    end;

    discogimport.showmodal;
  end;

end;

procedure TForm3.Button271Click(Sender: TObject);
begin
  thelabeldiscog := therecordlabel.PredefDiscoGraphy;
  RL_UpdateDiscoGMain;
  LabelDiscoGraphyEditor.pregenreldate.MinDate :=
    strtodate(therecordlabel.foundeddate);

  LabelDiscoGraphyEditor.showmodal;

end;

procedure TForm3.Button272Click(Sender: TObject);
var
  t: integer;
begin
  for t := 0 to predefartists.Count - 1 do
  begin
    if (predefartists.band[t].bandmaingenre = theband.bandmaingenre) and
      (predefartists.band[t].bandsubgenre = theband.bandsubgenre) and
      (theband.Name <> predefartists.band[t].Name) and
      (predefartists.band[t].AIScript = '') and
      (predefartists.band[t].VocalistOnlyFlag = False) then
    begin
      debug('Setting ' + theband.AIScript + ' for ' +
        predefartists.band[t].Name);
      predefartists.band[t].AIScript := theband.AIScript;
    end;

  end;
end;

procedure TForm3.Button195Click(Sender: TObject);
begin
  DiscoGSMassImporter.showmodal;

end;

procedure TForm3.digitalrereleaseClick(Sender: TObject);
begin
  digitalversionsstart.Enabled := digitalrerelease.Checked;
  if digitalversionsstart.Enabled = False then
  begin
    digitalversionsstart.Text := '<< disabled >>';
    therecordlabel.ReleaseVinylsDigitally := False;
  end
  else
  begin
    digitalversionsstart.Text := '';
    therecordlabel.ReleaseVinylsDigitally := True;
  end;

end;

procedure TForm3.digitalversionsstartKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  therecordlabel.DigitalReleaseStartDate := digitalversionsstart.Text;
end;

procedure TForm3.usesublabelfordigitalsClick(Sender: TObject);
begin
  if usesublabelfordigitals.Checked = False then
    therecordlabel.DigitalReleaseSublabel := '';
  DigitalSublabel.Enabled := usesublabelfordigitals.Checked;

end;

procedure TForm3.DigitalSublabelClick(Sender: TObject);
begin
  therecordlabel.DigitalReleaseSublabel := DigitalSublabel.Text;
end;

procedure TForm3.movetodigitalreleasesClick(Sender: TObject);
begin
  MoveToDigitalDate.Enabled := movetodigitalreleases.Checked;
  if MoveToDigitalDate.Enabled = False then
  begin
    MoveToDigitalDate.Text := '<< disabled >>';
  end
  else
  begin
    MoveToDigitalDate.Text := '';
  end;
end;

procedure TForm3.MoveToDigitalDateKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  therecordlabel.SwitchToDigitalReleases := MoveToDigitalDate.Text;
end;

procedure TForm3.DigitalSwitch_TitleKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  therecordlabel.LabelDigitalSwitchMSGTitle := DigitalSwitch_Title.Text;

end;

procedure TForm3.DigitalSwitch_TextKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  therecordlabel.LabelDigitalSwitchMSGText := DigitalSwitch_Text.Text;

end;

procedure TForm3.Changeproductimagesfromgiftopng1Click(Sender: TObject);
var
  t: integer;
begin
  for t := 0 to thehardwareequipment.Count - 1 do
  begin
    if extractfileext(thehardwareequipment.GearItem[t].productimage) = '.gif'
    then
    begin
      thehardwareequipment.GearItem[t].productimage :=
        changefileext(thehardwareequipment.GearItem[t].productimage, '.png');
      debug('Changed image for ' + thehardwareequipment.GearItem[t].Manufacturer
        + ' ' + thehardwareequipment.GearItem[t].Name + ' => ' +
        thehardwareequipment.GearItem[t].productimage);
    end;

  end;

end;

procedure TForm3.Clearallrecordlabellogos1Click(Sender: TObject);
var
  t: integer;
begin
  for t := 0 to predefrecordlabels.Count - 1 do
  begin
    if extractfileext(predefrecordlabels.RecordLabel[t].LogoImage) = '.gif' then
    begin
      debug(predefrecordlabels.RecordLabel[t].Name + ' cleared');
      predefrecordlabels.RecordLabel[t].LogoImage := '';
    end;

  end;

end;

procedure TForm3.autogenfilterClick(Sender: TObject);
begin
  UpdatePreDefBands;
end;

procedure TForm3.mintrackcntKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  thecompname.Minimum_tracks := StrToInt(mintrackcnt.Text);
end;

procedure TForm3.maxtrackcntKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  thecompname.Maximum_tracks := StrToInt(maxtrackcnt.Text);

end;

procedure TForm3.SkillLevelChange(Sender: TObject);
begin
  skillindicator.Caption := IntToStr(SkillLevel.position);
  thescenegrp.GroupSkill := SkillLevel.position;
end;

procedure TForm3.Button80Click(Sender: TObject);
begin
  predefscenegroups.Delete(scenegrouplist.ItemIndex);
  UpdateSceneGroups;
end;

procedure TForm3.Button259Click(Sender: TObject);
var
  avg: integer;
  Size: integer;
begin
  debug('Testing VBR bitrates ... ');
  Size := compressvbr(360, 128, 'mp3', avg);
  debug('360sec, 128kbps: ' + IntToStr(Size) + ', avg=' + IntToStr(avg)
    + ' kbps');
  Size := compressvbr(360, 160, 'mp3', avg);
  debug('360sec, 160kbps: ' + IntToStr(Size) + ', avg=' + IntToStr(avg)
    + ' kbps');
  Size := compressvbr(360, 192, 'mp3', avg);
  debug('360sec, 192kbps: ' + IntToStr(Size) + ', avg=' + IntToStr(avg)
    + ' kbps');
  Size := compressvbr(360, 224, 'mp3', avg);
  debug('360sec, 224kbps: ' + IntToStr(Size) + ', avg=' + IntToStr(avg)
    + ' kbps');
  Size := compressvbr(360, 256, 'mp3', avg);
  debug('360sec, 256kbps: ' + IntToStr(Size) + ', avg=' + IntToStr(avg)
    + ' kbps');
  Size := compressvbr(360, 320, 'mp3', avg);
  debug('360sec, 320kbps: ' + IntToStr(Size) + ', avg=' + IntToStr(avg)
    + ' kbps');
end;

procedure TForm3.GenerateUIDforallpregenreleases1Click(Sender: TObject);
var
  X, Y: integer;
begin
  for X := 0 to predefartists.Count - 1 do
  begin

    if predefartists.band[X].PredefDiscoGraphy.Count > 0 then
    begin
      debug('Generating UIDs for band "' + predefartists.band[X].Name + '"');
      for Y := 0 to predefartists.band[X].PredefDiscoGraphy.Count - 1 do
      begin
        predefartists.band[X].PredefDiscoGraphy.GeneratedRelease[Y].ReleaseUID
          := GenerateUniqueID;
      end;
    end;

  end;

  for X := 0 to predefrecordlabels.Count - 1 do
  begin
    debug('Generating UIDs for label  "' + predefrecordlabels.RecordLabel[X]
      .Name + '"');
    for Y := 0 to predefrecordlabels.RecordLabel[X]
      .PredefDiscoGraphy.Count - 1 do
    begin
      predefrecordlabels.RecordLabel[X].PredefDiscoGraphy.GeneratedRelease[Y]
        .ReleaseUID := GenerateUniqueID;
    end;
  end;
end;

procedure TForm3.exclusivetrksClick(Sender: TObject);
begin
  thecompname.Allowexclusives := exclusivetrks.Checked;

end;

procedure TForm3.maxexclusivesKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  if maxexclusives.Text <> '' then
  begin
    thecompname.Max_exclusives := StrToInt(maxexclusives.Text);
  end;
end;

procedure TForm3.Button276Click(Sender: TObject);
begin
  InitSchedule(therecordlabel.Name);
  RefreshScheduleArtistSelector;
  RefreshScheduleList;
  RelSchedEditor.reldate.MinDate := strtodate(therecordlabel.foundeddate);
  RelSchedEditor.showmodal;

end;

procedure TForm3.ValidatePregenpool1Click(Sender: TObject);
var
  j, i: integer;
begin
  for i := 0 to predefartists.Count - 1 do
  begin
    if predefartists.band[i].PredefDiscoGraphy.Count > 0 then
    begin
      debug('checking: ' + predefartists.band[i].Name);
      for j := 0 to predefartists.band[i].PredefDiscoGraphy.Count - 1 do
      begin

        if predefartists.band[i].PredefDiscoGraphy.GeneratedRelease[j]
          .CoverFront = '' then
        begin
          debug('No cover! ' + GetPregenReleaseArtistGlobal(predefartists.band
            [i].PredefDiscoGraphy.GeneratedRelease[j],
            predefartists.band[i].PredefDiscoGraphy.GeneratedRelease[j]
            .ReleaseArtists, predefartists.band[i]) + ' - ' + predefartists.band
            [i].PredefDiscoGraphy.GeneratedRelease[j].title);;
        end;

        if predefartists.band[i].PredefDiscoGraphy.GeneratedRelease[j]
          .releaseformat = '' then
        begin
          debug('Null format! ' + GetPregenReleaseArtistGlobal
            (predefartists.band[i].PredefDiscoGraphy.GeneratedRelease[j],
            predefartists.band[i].PredefDiscoGraphy.GeneratedRelease[j]
            .ReleaseArtists, predefartists.band[i]) + ' - ' + predefartists.band
            [i].PredefDiscoGraphy.GeneratedRelease[j].title);
        end;

      end;

    end;

  end;

  for i := 0 to predefrecordlabels.Count - 1 do
  begin
    if predefrecordlabels.RecordLabel[i].PredefDiscoGraphy.Count > 0 then
    begin
      for j := 0 to predefrecordlabels.RecordLabel[i]
        .PredefDiscoGraphy.Count - 1 do
      begin
      end;
    end;
  end;

end;

procedure UpdateGroupCommentslist;
var
  u: integer;
  X: TListItem;
begin
  Form3.commentmsglist.Clear;
  for u := 0 to thescenegrp.ReleaseCommentMessages.Count - 1 do
  begin
    X := Form3.commentmsglist.items.add;
    X.Caption := thescenegrp.ReleaseCommentMessages.MsgData[u].id;
    X.subitems.add(IntToStr(thescenegrp.ReleaseCommentMessages.MsgData
      [u].Count));
  end;
end;

procedure UpdateProperReasonlist;
var
  u: integer;
  X: TListItem;
begin
  Form3.properreasonlist.Clear;
  for u := 0 to thescenegrp.ReleaseNoteMessages.Count - 1 do
  begin
    X := Form3.properreasonlist.items.add;
    X.Caption := thescenegrp.ReleaseNoteMessages.MsgData[u].id;
    X.subitems.add(IntToStr(thescenegrp.ReleaseNoteMessages.MsgData[u].Count));
  end;
end;

procedure TForm3.Button255Click(Sender: TObject);
var
  themsggrp: IXMLMsgDataType;
  i: integer;
  fields: TStrings;
begin
  fields := TStringList.Create;
  fields.LoadFromFile(gamepath + '\Data\Mods\' + modpath +
    '\XML\Proper_Notes_fields.txt');
  thescenegrp.ReleaseNoteMessages.Clear;
  for i := 0 to fields.Count - 1 do
  begin
    themsggrp := thescenegrp.ReleaseNoteMessages.add;
    themsggrp.id := fields[i] + '_SELFGRP';
    themsggrp := thescenegrp.ReleaseNoteMessages.add;
    themsggrp.id := fields[i] + '_NOTSELFGRP';
  end;
  UpdateProperReasonlist;
end;

procedure TForm3.Button258Click(Sender: TObject);
var
  themsggrp: IXMLMsgDataType;
  i: integer;
  fields: TStrings;
begin
  fields := TStringList.Create;
  // fields.LoadFromFile(gamepath + '\Data\Mods\' + modpath +
  // '\XML\release_comments_fields.txt');
  thescenegrp.ReleaseCommentMessages.Clear;
  for i := 0 to thescenegrp.ReleaseGenres.Count - 1 do
  begin
    fields.add(uppercase(stringreplace(thescenegrp.ReleaseGenres.RelGenreData
      [i], ' ', '_', [rfReplaceAll])));
  end;

  for i := 0 to fields.Count - 1 do
  begin
    themsggrp := thescenegrp.ReleaseCommentMessages.add;
    themsggrp.id := fields[i] + '_CD';
    themsggrp := thescenegrp.ReleaseCommentMessages.add;
    themsggrp.id := fields[i] + '_VINYL';
    themsggrp := thescenegrp.ReleaseCommentMessages.add;
    themsggrp.id := fields[i] + '_DIGITAL';
    themsggrp := thescenegrp.ReleaseCommentMessages.add;
    themsggrp.id := fields[i] + '_GENERIC';
  end;
  UpdateGroupCommentslist;

end;

procedure TForm3.Button273Click(Sender: TObject);
begin
  setupeditor(themsggroup);
  msggroupseditor.showmodal;
  if msggroupseditor.ModalResult = mrOk then
  begin
    SetDataFromEditor(themsggroup);
    UpdateProperReasonlist;
  end;
end;

procedure TForm3.properreasonlistClick(Sender: TObject);
begin
  themsggroup := thescenegrp.ReleaseNoteMessages.MsgData
    [properreasonlist.selected.Index];
end;

procedure TForm3.Button275Click(Sender: TObject);
begin
  setupeditor(themsggroup);
  msggroupseditor.showmodal;
  if msggroupseditor.ModalResult = mrOk then
  begin
    SetDataFromEditor(themsggroup);
    UpdateGroupCommentslist;
  end;
end;

procedure TForm3.commentmsglistClick(Sender: TObject);
begin
  themsggroup := thescenegrp.ReleaseCommentMessages.MsgData
    [commentmsglist.selected.Index];

end;

procedure TForm3.Button277Click(Sender: TObject);
var
  str: string;
  themsggrp: IXMLMsgDataType;
begin
  str := Inputbox('Request', 'Enter name for new field', '');
  themsggrp := thescenegrp.ReleaseNoteMessages.add;
  themsggrp.id := str + '_SELFGRP';
  themsggrp := thescenegrp.ReleaseNoteMessages.add;
  themsggrp.id := str + '_NOTSELFGRP';
  UpdateProperReasonlist;

end;

procedure TForm3.Button278Click(Sender: TObject);
begin
  thescenegrp.ReleaseCommentMessages.Clear;
  UpdateGroupCommentslist;

end;

procedure TForm3.Button279Click(Sender: TObject);
begin

  case MessageDlg('Delete this genre group?' + #13 + #10 + '' + #13 + #10 +
    'NOTE: All data will be destroyed.', mtConfirmation, [mbYes, mbNo], 0) of
    mrYes:
      begin
        thecompilationnames.Delete(cgenrelist.ItemIndex);
        refreshcompilationnames;

      end;
  end;

end;

procedure TForm3.Button280Click(Sender: TObject);
begin
  debug('Updating genre selectors');
  updategenres;
  debug('Done.');
end;

procedure TForm3.Button281Click(Sender: TObject);
begin
  GenericGPTApiDialog.showmodal;
  if GenericGPTApiDialog.ModalResult = mrOk then
  begin
    rndstrtext.Text := GenericGPTApiDialog.ollamaResult.Text;

  end;
end;

procedure TForm3.Button282Click(Sender: TObject);
begin
  GenericGPTApiDialog.prompt.Text :=
    'Generate a description for a sound library called ' + thesamplelib.Name;
  GenericGPTApiDialog.showmodal;
  if GenericGPTApiDialog.ModalResult = mrOk then
  begin
    samplelibdesc.Text := GenericGPTApiDialog.ollamaResult.Text;
    thesamplelib.ProductDescription := samplelibdesc.Text;
  end;
end;

procedure TForm3.Button283Click(Sender: TObject);
var data: widestring;
newimage: string;
oldimage: string;

begin



    oldimage := gamepath+'\Data\GFX\ProductImages\'+thegearitem.ProductImage;
    newimage := changefileext(thegearitem.ProductImage,'')+'_256';
Debug('New image name: '+newimage);
ResizeImage(oldimage, data, newimage,false, gamepath+'\Data\GFX\ProductImages');
thegearitem.ProductImage := data;
CheckImage(thegearitem.ProductImage, productimage);

end;

procedure TForm3.RemoveDBXtagsfromartists1Click(Sender: TObject);
var
  z, u: integer;
begin
  for u := 0 to predefartists.Count - 1 do
  begin
    if Pos('[Generated by DBX]', predefartists.band[u].BandBiographyText) <> 0
    then
    begin
      debug('removing DBX tag from ' + predefartists.band[u].Name);
      predefartists.band[u].BandBiographyText :=
        stringreplace(predefartists.band[u].BandBiographyText,
        ' [Generated by DBX]', '', [rfReplaceAll]);
    end;
    for z := 0 to predefartists.band[u].alt_aliases.Count - 1 do
    begin
      if Pos('[Generated by DBX]', predefartists.band[u].alt_aliases.Alias[z]
        .AliasProfile) <> 0 then
      begin
        debug('Removing tag from alias "' + predefartists.band[u]
          .alt_aliases.Alias[z].Text + '"');
        predefartists.band[u].alt_aliases.Alias[z].AliasProfile :=
          stringreplace(predefartists.band[u].alt_aliases.Alias[z].AliasProfile,
          ' [Generated by DBX]', '', [rfReplaceAll]);
      end;

    end;

  end;
end;

procedure TForm3.Resetpriceoverridesinartistequipment1Click(Sender: TObject);
var z,i: integer;
begin
for i := 0 to predefartists.Count-1 do
begin
debug('Processing: '+predefartists.Band[i].Name);
   for z := 0 to predefartists.Band[i].GearList.SoundLibs.Count-1 do
     begin
      predefartists.Band[i].GearList.SoundLibs.LibItem[z].Priceoverride := 0;
      debug('Resetting price override on '+predefartists.Band[i].GearList.SoundLibs.LibItem[z].Manufacturer+' '+predefartists.Band[i].GearList.SoundLibs.LibItem[z].Slibname);
     end;
end;
end;

procedure TForm3.turboclockKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  if turboclock.Text <> '' then
    thegearitem.processordata.turboclock := StrToInt(turboclock.Text);
end;

procedure TForm3.ocabilityClick(Sender: TObject);
begin
  thegearitem.processordata.Overclockable := Form3.ocability.Checked;

end;

procedure TForm3.btn1Click(Sender: TObject);
begin
  updategenreselector;
  initradioshows(theband.Name);
  UpdateShows;
  radioshowsettings.showmodal;
end;

function ConvertcatalogNoToFormatString(str: string): string;
var
  zeros: integer;
  formatreplacer: string;
  numbermode: boolean;
  numbersoff: boolean;
  base: string;
  i: integer;
begin
  zeros := 0;
  base := '';
  formatreplacer := '';
  numbermode := False;
  numbersoff := False;
  for i := 1 to Length(str) do
  begin
    if (CharIsNumber(str[i])) and (numbermode = False) and (numbersoff = False)
    then
    begin

      if str[i] = '0' then
        Inc(zeros);
      formatreplacer := formatreplacer + 'X';
      base := base + 'X';
      numbermode := True;
    end
    else if (CharIsNumber(str[i])) and (numbermode = True) and
      (numbersoff = False) then
    begin

      if str[i] = '0' then
        Inc(zeros);
      formatreplacer := formatreplacer + 'X';
      base := base + 'X';
    end
    else if ((str[i] = ' ') or (str[i] = '_') or (str[i] = '-')) and
      (numbermode = True) then
    begin
      numbermode := False;
      numbersoff := True;
      base := base + str[i];

    end
    else
      base := base + str[i];
  end;

  base := stringreplace(base, formatreplacer,
    '%0.' + IntToStr(Length(formatreplacer)) + 'd', []);

  Result := base;
end;

function ConvertDate(src: string): TDateTime;
var
  daytemp: string;
  strday, strmonth, stryear: string;
  day, month, year: integer;
begin

  daytemp := src;
  strday := extractword(3, daytemp, ['-']);
  strmonth := extractword(2, daytemp, ['-']);

  stryear := extractword(1, daytemp, ['-']);

  if strday = '' then
    strday := '00';
  if strmonth = '' then
    strmonth := '00';

  day := StrToInt(strday);
  if day = 0 then
    day := 1;
  month := StrToInt(strmonth);
  if month = 0 then
    month := 1;
  year := StrToInt(stryear);
  Result := EncodeDate(year, month, day);
end;

procedure TForm3.btn3Click(Sender: TObject);
var
  u: integer;
  newlabel: IXMLRecordLabelType;
  parentlabel1: IXMLRecordLabelType;
  catalog: string;
  i: integer;
  Theformatsettings: TFormatSettings;
begin
  dlgOpendbxopener.InitialDir := gamepath + '\DBX';
  logger := Engine_DebugWND.Memo1;
  if dlgOpendbxopener.Execute then
  begin

    LoadDBX(dlgOpendbxopener.filename);
    debug('Number of labels in file: ' + IntToStr(labelcount));
    form9.showmodal;
    if form9.ModalResult = mrOk then
    begin
      for u := 0 to labelcount - 1 do
      begin
        if Labels[u].parentlabel <> '' then
          debug(Labels[u].Name + ', sublabel of ' + Labels[u].parentlabel + ', '
            + IntToStr(Labels[u].releasecnt) + ' releases.')
        else

          debug(Labels[u].Name + ', ' + IntToStr(Labels[u].releasecnt) +
            ' releases.');
        newlabel := FindRecordLabel(Labels[u].Name, predefrecordlabels);
        if newlabel = nil then

        begin

          newlabel := GenerateNewLabel(Labels[u].Name);
          debug('Generated new label.');
        end
        else
        begin
          debug('Updating existing label info.');
        end;
        newlabel.parentlabel := Labels[u].parentlabel;

        if Labels[u].parentlabel <> '' then
        begin
          parentlabel1 := FindRecordLabel(Labels[u].parentlabel,
            predefrecordlabels);
          if parentlabel1 = nil then
          begin
            debug('Parent label not found! resetting.' + Labels[u].Name);
            newlabel.parentlabel := '';
          end;
        end;

        newlabel.LabelDescription := Labels[u].profile;
        catalogselector.lst1.items.Clear;
        catalogselector.lbl1.Caption := 'Select catalog number format for ' +
          Labels[u].Name + ':';
        releasedatecount := 0;
        // theformatsettings.ShortDateFormat
        for i := 0 to Labels[u].releasecnt - 1 do
        begin
          if Labels[u].Releases[i].ReleaseDate <> '' then
          begin
            setlength(releasedatearray, releasedatecount + 1);
            releasedatearray[releasedatecount].date :=
              ConvertDate(Labels[u].Releases[i].ReleaseDate);
            Inc(releasedatecount);
          end;
          catalog := ConvertcatalogNoToFormatString
            (Labels[u].Releases[i].Labels[0].Catno);
          if catalogselector.lst1.items.IndexOf(catalog) = -1 then
            catalogselector.lst1.items.add(catalog);
        end;
        DatesBubbleSort(releasedatearray);
        if releasedatecount > 0 then
        begin
          debug('First release date: ' + datetostr(releasedatearray[0].date));
          newlabel.FoundedYear := YearOf(releasedatearray[0].date);
          newlabel.foundeddate := datetostr(releasedatearray[0].date);
        end;
        if Labels[u].releasecnt > 0 then
        begin
          catalogselector.showmodal;
          debug('First release CatalogNo: ' + Labels[u].Releases[0].Labels[0]
            .Catno + ' convert attempt: ' + ConvertcatalogNoToFormatString
            (Labels[u].Releases[0].Labels[0].Catno));
          debug('Combobox text: ' + form9.ComboBox1.Text);
          newlabel.Releasecodes.Vinyl := selecteddata;
          newlabel.Releasecodes.Cd := selecteddata;
          newlabel.Releasecodes.Digital := selecteddata;

        end;
        newlabel.ReleasesMainGenre := ReturnFirstStringFromPath
          (form9.ComboBox1.Text);
        newlabel.ReleasesFixSubGenre := True;
        newlabel.ReleasesSubGenre := ReturnSecondStringFromPath
          (form9.ComboBox1.Text);

      end;

      UpdateRecordLabels;
      updaterecordlabellists;
      if newlabel.parentlabel <> '' then
        ShowMessage('New label appears under the label ' +
          newlabel.parentlabel);
    end;

  end;

end;

procedure TForm3.cputest1fpsKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  if cputest1fps.Text <> '' then
    thegearitem.processordata.CPUTest1MaxFPS := StrToInt(cputest1fps.Text);
end;

procedure TForm3.cputest2fpsKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  if cputest2fps.Text <> '' then
    thegearitem.processordata.CPUTest2MaxFPS := StrToInt(cputest2fps.Text);
end;

procedure TForm3.cputest1minfpsKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  if cputest1minfps.Text <> '' then
    thegearitem.processordata.cputest1minfps := StrToInt(cputest1minfps.Text);
end;

procedure TForm3.cputest2minfpsKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  if cputest2minfps.Text <> '' then
    thegearitem.processordata.cputest2minfps := StrToInt(cputest2minfps.Text);

end;

procedure TForm3.Button57Click(Sender: TObject);
var
  cpuscore, gpuscore, combinedscore, totalscore: integer;
var
  cpuindex: integer;
var
  thecpu: IXMLGearItemType;
begin
  cpuindex := FindGearItem('Intel Core i5 4670K');
  if cpuindex <> -1 then
  begin
    thecpu := thehardwareequipment.GearItem[cpuindex];
    Run_FireStrike(thegearitem, thecpu, cpuscore, gpuscore, combinedscore,
      totalscore);
  end;

end;

procedure TForm3.Button21Click(Sender: TObject);
begin
  thesongnamegrp.add('<new song name>');
end;

end.
