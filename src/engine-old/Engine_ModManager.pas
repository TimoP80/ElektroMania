unit Engine_ModManager;

interface

uses
  System.SysUtils, DataCompiler, GameEngineConfig, GameStructures, Xml.xmldoc,
  System.Classes, hardwareequipment,
  softwareequipment,
  releaseschedules, SampleLibraries,
  countries,
  artistnames_random,
  MusicReleaseTypes,
  ArtistROles,
  songnames,
  PredefinedLivesets,
  predefined_songs,
  compilationnames,
  releasegeneratorstructures,
  RecordLabels,
  predefinedReleases,
  EquipmentCategories,
  NameGenDatabase,
  MusicStores,
  SceneGroups,
  MusicSceneDB,
  NameGenerator,
  genres,
  ModInfoJSON,
  ModInfo,
  TextDBMapping,
  HelpText,
  artistpool_predefined;

var
  tempmodinfo: IXMLModInfoDBType;
  tempmodinfoJSON: IModInfoDB;

procedure SaveEditorData;
procedure LoadModData(splashoverride: string = '');
procedure RefreshModData;
procedure SaveEditorDataToNewPath(path: string);
procedure SaveModInfo(modpath: string; modinfo: IXMLModInfoDBType);
function GetModInfo(modpath: string): IXMLModInfoDBType;
procedure ShowModWelcomePage;

implementation

uses XMLDataManager, Game.GlobalData;

// ============================================================================
// STUB IMPLEMENTATIONS FOR EDITOR FUNCTIONS - TODO: Link to actual implementations
// ============================================================================

procedure updatepredefsongs; begin end;
procedure UpdateNameDataBase; begin end;
procedure UpdateSongNameGenerators; begin end;
procedure updateartists; begin end;
procedure UpdateRecordLabels; begin end;
procedure updategenres; begin end;
procedure UpdatePreDefBands; begin end;
procedure updatecountries; begin end;
procedure refreshreleases; begin end;
procedure updaterecordlabellists; begin end;
procedure UpdateMusicShopList; begin end;
procedure UpdateRelTypeMasterList; begin end;
procedure UpdateTextDBList; begin end;
procedure updatesamplelibs; begin end;
procedure SWDB_UpdateMainList; begin end;
procedure RefreshRelGenTemplatesMain; begin end;
procedure EQDB_UpdateMainCategories; begin end;
procedure listhwequipment; begin end;
procedure EQDB_UpdateManufacturerList; begin end;
procedure EQDB_UpdateDiaryActionEntries; begin end;
procedure refreshcompilationnames; begin end;
procedure UpdateVocalistList; begin end;
procedure RefreshScripts; begin end;
procedure UpdateSceneGroups; begin end;
procedure UpdateSceneReleases; begin end;
procedure UpdateRemixTitleGenerators; begin end;
procedure RefreshVFSFolderList; begin end;
procedure UpdateLiveSets; begin end;
procedure ListMods; begin end;

var
  themodinfo: IXMLModInfoDBType;

// ============================================================================
// END OF STUB IMPLEMENTATIONS
// ============================================================================

procedure ShowModWelcomePage;
var
  totalsongnames: extended;
  inactivelabels, activelabels, s: integer;
  subgenrecount: integer;
  templ: TStrings;
  amountflt: extended;

begin
  debug('Generating welcome page...');
  {
  amountflt := LINES_OF_CODE_INT;

  templ := TStringList.Create;

  templ.LoadFromFile(gamepath + '\Data\Mods\' + modpath +
    '\Web\Welcome\Template\index.html');
  templ.Text := StringReplace(templ.Text, '%codelines%', LINES_OF_CODE, [rfReplaceAll]);
  templ.Text := StringReplace(templ.Text, '%remaining%',
    format('%0.0n', [150000 - amountflt]), [rfReplaceAll]);

  totalsongnames := 0.0;
  for s := 0 to thesongnames.Count - 1 do
  begin
    totalsongnames := totalsongnames + thesongnames.SongNameGroup[s].Count;
  end;
  activelabels := 0;
  inactivelabels := 0;
  for s := 0 to PreDefRecordLabels.Count - 1 do
  begin
    if predefrecordlabels.RecordLabel[s].LabelActive = True then
      Inc(activelabels)
    else
      Inc(inactivelabels);

  end;
  templ.Text := StringReplace(templ.Text, '%ARTISTCOUNT%',
    IntToStr(predefartists.Count), [rfReplaceAll]);
  templ.Text := StringReplace(templ.Text, '%LABELCOUNT%',
    IntToStr(PreDefRecordLabels.Count), [rfReplaceAll]);
  templ.Text := StringReplace(templ.Text, '%ACTIVELABELS%',
    IntToStr(activelabels), [rfReplaceAll]);
  templ.Text := StringReplace(templ.Text, '%INACTIVELABELS%',
    IntToStr(inactivelabels), [rfReplaceAll]);

  subgenrecount:=0;
  for s:=0 to GenreData.count-1 do
  inc(subgenrecount, genredata.Genre[s].Count);
  templ.Text := StringReplace(templ.Text, '%SUBGENRECOUNT%',
    IntToStr(subgenrecount), [rfReplaceAll]);

  templ.Text := StringReplace(templ.Text, '%GENRECOUNT%',
    IntToStr(GenreData.Count), [rfReplaceAll]);
  templ.Text := StringReplace(templ.Text, '%SONGNAMECOUNT%',
    format('%0.0n', [totalsongnames]), [rfReplaceAll]);

  templ.SaveToFile(gamepath + '\Data\Mods\' + modpath + '\Web\Welcome\index.html');
  form1.WebBrowser1.Navigate('File://' + gamepath +
    '\Data\Mods\' + modpath + '\Web\Welcome\index.html');
  }
  debug('All done!');

end;

/// <summary>
///   Saves mod information to JSON format (preferred) or XML format (legacy)
/// </summary>
/// <param name="modpath">Relative path to the mod folder</param>
/// <param name="modinfo">Mod information to save</param>
procedure SaveModInfo(modpath: string; modinfo: IXMLModInfoDBType);
var
  JSONModInfo: IModInfoDB;
  JSONPath: string;
begin
  // Save to JSON format (new preferred format)
  JSONPath := gamepath + '\Data\Mods\' + modpath + '\ModInfo.json';
  JSONModInfo := ModInfoJSON.NewModInfoDB;
  JSONModInfo.Title := modinfo.Title;
  JSONModInfo.Author := modinfo.Author;
  JSONModInfo.ModPic := modinfo.ModPic;
  JSONModInfo.Description := modinfo.Description;
  JSONModInfo.SaveToFile(JSONPath);

  // Also save to XML for backward compatibility
  tempmodinfo := NewModInfoDB;
  tempmodinfo := GetModInfoDB(XMLManager.ModInfoXML);
  tempmodinfo.Title := modinfo.Title;
  tempmodinfo.Author := modinfo.Author;
  tempmodinfo.ModPic := modinfo.ModPic;
  tempmodinfo.Description := modinfo.Description;
  XMLManager.ModInfoXML.SaveToFile(gamepath + '\Data\Mods\' + modpath + '\ModInfo.xml');
end;

/// <summary>
///   Loads mod information from JSON format (preferred) or XML format (fallback)
/// </summary>
/// <param name="modpath">Relative path to the mod folder</param>
/// <returns>Mod information interface</returns>
function GetModInfo(modpath: string): IXMLModInfoDBType;
var
  JSONPath, XMLPath: string;
  JSONModInfo: IModInfoDB;
begin
  JSONPath := gamepath + '\Data\Mods\' + modpath + '\ModInfo.json';
  XMLPath := gamepath + '\Data\Mods\' + modpath + '\ModInfo.xml';

  // Try to load from JSON first (new format)
  if FileExists(JSONPath) then
  begin
    try
      JSONModInfo := ModInfoJSON.LoadModInfoDB(JSONPath);

      // Convert JSON data to XML interface for compatibility
      tempmodinfo := NewModInfoDB;
      tempmodinfo.Title := JSONModInfo.Title;
      tempmodinfo.Author := JSONModInfo.Author;
      tempmodinfo.ModPic := JSONModInfo.ModPic;
      tempmodinfo.Description := JSONModInfo.Description;
      Result := tempmodinfo;
      Exit;
    except
      on E: Exception do
        debug('Error loading JSON ModInfo, falling back to XML: ' + E.Message);
    end;
  end;

  // Fallback to XML format (legacy)
  if FileExists(XMLPath) then
  begin
    XMLManager.ModInfoXML.FileName := XMLPath;
    tempmodinfo := GetModInfoDB(XMLManager.ModInfoXML);
    Result := tempmodinfo;
  end
  else
    raise Exception.CreateFmt('ModInfo file not found for mod: %s', [modpath]);
end;

procedure RefreshModData;
var
  t: integer;
begin
  {
  application.ProcessMessages;
  form11.progressbar1.Max := 10;
  form11.progressbar1.Position := 0;
  form11.descr.Caption := 'Updating song list...';
  application.ProcessMessages;
  }
  updatepredefsongs;
  UpdateNameDataBase;
  UpdateSongNameGenerators;
  {
  form11.progressbar1.Position := 1;
  form11.descr.Caption := 'Updating artists list...';
  application.ProcessMessages;
  }
  updateartists;
  {
  form11.progressbar1.Position := 2;
  form11.descr.Caption := 'Updating record labels...';
  application.ProcessMessages;
  }
  UpdateRecordLabels;
  {
  form11.progressbar1.Position := 3;
  form11.descr.Caption := 'Updating genres...';
  }
  updategenres;
  // application.ProcessMessages;
  {
  form11.progressbar1.Position := 4;
  form11.descr.Caption := 'Updating bands...';
  application.ProcessMessages;
  }
  UpdatePreDefBands;
  {
  form11.progressbar1.Position := 5;
  form11.descr.Caption := 'Updating countries...';
  application.ProcessMessages;
  }
  updatecountries;
  {
  form11.progressbar1.Position := 6;
  form11.descr.Caption := 'Updating releases...';
  application.ProcessMessages;
  }
  refreshreleases;
  {
  form11.progressbar1.Position := 7;
  form11.descr.Caption := 'Updating record label lists...';
  application.ProcessMessages;
  }
  updaterecordlabellists;
  // form3.firstnamesid.Clear;
  // form3.lastnamesid.Clear;
  UpdateMusicShopList;
  // form3.statesel.Items.LoadFromFile(gamepath + '\Data\Mods\base\textdata\us_states.txt');
  {
  form11.progressbar1.Position := 8;
  form11.descr.Caption := 'Updating release types list...';
  application.ProcessMessages;
  }
  UpdateRelTypeMasterList;
  UpdateTextDBList;
  {
  for t := 0 to namegrpcnt - 1 do
    if Form3.firstnamesid.Items.IndexOf(namegroups[t].lang_id) = -1 then
      Form3.firstnamesid.Items.Add(namegroups[t].lang_id);
  for t := 0 to namegrpcnt - 1 do
    if Form3.lastnamesid.Items.IndexOf(namegroups[t].lang_id) = -1 then
      Form3.lastnamesid.Items.Add(namegroups[t].lang_id);
  }
  updatesamplelibs;
  {
  form11.progressbar1.Position := 9;
  form11.descr.Caption := 'Updating release generator templates...';
  application.ProcessMessages;
  }
  SWDB_UpdateMainList;
  RefreshRelGenTemplatesMain;
  {
  form11.progressbar1.Position := 10;
  form11.Hide;
  }
  EQDB_UpdateMainCategories;
  listhwequipment;
  EQDB_UpdateManufacturerList;
  EQDB_UpdateDiaryActionEntries;
  // form1.hide;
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
  UpdateLiveSets;
  ListMods;
  debug('refresh done');
end;

procedure SaveEditorDataToNewPath(path: string);
begin
  {
  em_splash.SetBootSplash;
  em_splash.DisplayNewSplash;
  em_splash.Caption := 'Creating copy of "base" to ' + path;
  em_splash.Show;

  em_splash.updatecaption('Compiling name database');
  }
  CompileData;
  // em_splash.updatecaption('Compiling song names');
  SaveSongNames;
  Debug('Saving editor data...');
  // em_splash.updatecaption('Saving genres');
  XMLManager.GenreXML.SaveToFile(gamepath + '\Data\Mods\' + path + '\XML\' +
    extractfilename(XMLManager.GenreXML.FileName));
  // em_splash.updatecaption('Saving artists');
  XMLManager.PredefArtistXML.SaveToFile(gamepath + '\Data\Mods\' + path +
    '\XML\' + extractfilename(XMLManager.PredefArtistXML.FileName));
  // em_splash.updatecaption('Saving countries');
  XMLManager.CountryXML.SaveToFile(gamepath + '\Data\Mods\' + path +
    '\XML\' + extractfilename(XMLManager.CountryXML.FileName));
  // em_splash.updatecaption('Saving random artist names');
  XMLManager.ArtistRandomXML.SaveToFile(gamepath + '\Data\Mods\' + path +
    '\XML\' + extractfilename(XMLManager.ArtistRandomXML.FileName));
  // em_splash.updatecaption('Saving song names');
  XMLManager.SongNamesXML.SaveToFile(gamepath + '\Data\Mods\' + path +
    '\XML\' + extractfilename(XMLManager.SongNamesXML.FileName));
  // em_splash.updatecaption('Saving predefined songs');
  XMLManager.PredefSongsXML.SaveToFile(gamepath + '\Data\Mods\' + path +
    '\XML\' + extractfilename(XMLManager.PredefSongsXML.FileName));
  // em_splash.updatecaption('Saving recordlabels');
  XMLManager.RecordLabelsXML.SaveToFile(gamepath + '\Data\Mods\' + path +
    '\XML\' + extractfilename(XMLManager.RecordLabelsXML.FileName));
  // em_splash.updatecaption('Saving releases');
  XMLManager.ReleasesXML.SaveToFile(gamepath + '\Data\Mods\' + path +
    '\XML\' + extractfilename(XMLManager.ReleasesXML.FileName));
  // em_splash.updatecaption('Saving release formats');
  XMLManager.ReleaseFormatsXML.SaveToFile(gamepath + '\Data\Mods\' +
    path + '\XML\' + extractfilename(XMLManager.ReleaseFormatsXML.FileName));
  // em_splash.updatecaption('Saving equipment categories');
  XMLManager.EquipmentCategoryXML.SaveToFile(gamepath + '\Data\Mods\' +
    path + '\Equipment\' + extractfilename(XMLManager.EquipmentCategoryXML.FileName));

  // em_splash.updatecaption('Saving release schedules data');
  XMLManager.ReleaseSchedulesXML.savetofile(gamepath + '\Data\Mods\' +
    path + '\XML\' + extractfilename(XMLManager.ReleaseSchedulesXML.FileName));

  // em_splash.updatecaption('Saving hardware items');
  XMLManager.HardwareXML.SaveToFile(gamepath + '\Data\Mods\' + path +
    '\Equipment\' + extractfilename(XMLManager.HardwareXML.FileName));
  // em_splash.updatecaption('Saving compilation names');
  XMLManager.CompilationNamesXML.SaveToFile(gamepath + '\Data\Mods\' +
    path + '\XML\' + extractfilename(XMLManager.CompilationNamesXML.FileName));
  // em_splash.updatecaption('Saving XML name database');
  XMLManager.NameDatabaseXML.SaveToFile(gamepath + '\Data\Mods\' + path +
    '\XML\' + extractfilename(XMLManager.NameDatabaseXML.FileName));
  // em_splash.updatecaption('Saving software items');
  XMLManager.SoftwareEquipmentXML.savetofile(gamepath + '\Data\Mods\' +
    path + '\Equipment\' + extractfilename(XMLManager.SoftwareEquipmentXML.FileName));
  // em_splash.updatecaption('Saving sample libraries');
  XMLManager.SampleLibrariesXML.savetofile(gamepath + '\Data\Mods\' +
    path + '\Equipment\' + extractfilename(XMLManager.SampleLibrariesXML.FileName));
  // em_splash.updatecaption('Saving music shops');
  XMLManager.MusicShopsXML.savetofile(gamepath + '\Data\Mods\' + path +
    '\MusicShops\' + extractfilename(XMLManager.MusicShopsXML.FileName));
  // em_splash.updatecaption('Saving scene groups');
  XMLManager.EditorSceneGroupsXML.SaveToFile(gamepath + '\Data\Mods\' +
    path + '\XML\' + extractfilename(XMLManager.EditorSceneGroupsXML.FileName));
  // em_splash.updatecaption('Saving scene releases');
  XMLManager.EditorSceneReleasesXML.SaveToFile(gamepath + '\Data\Mods\' +
    path + '\XML\' + extractfilename(XMLManager.EditorSceneReleasesXML.FileName));
  // em_splash.updatecaption('Saving release templates');
  XMLManager.ReleaseTemplatesXML.SaveToFile(gamepath + '\Data\Mods\' +
    path + '\XML\' + extractfilename(XMLManager.ReleaseTemplatesXML.FileName));
  // em_splash.updatecaption('Saving live sets');
  XMLManager.LiveSetsXML.SaveToFile(gamepath + '\Data\Mods\' + path +
    '\XML\' + extractfilename(XMLManager.LiveSetsXML.FileName));
  // em_splash.Hide;
  // em_splash.Caption := 'Loading';

  Debug('All done.');
end;

procedure SaveEditorData;
begin
  {
  em_splash.SetBootSplash;
  em_splash.DisplayNewSplash;
  em_splash.Show;
  }
  themodinfo := GetModInfo(modpath);
  // em_splash.Caption := 'Saving data for "' + themodinfo.Title + '"';

  Debug('Saving editor data...');
  // em_splash.updatecaption('Saving genres');
  XMLManager.GenreXML.SaveToFile;
  // em_splash.updatecaption('Saving artists');
  XMLManager.PredefArtistXML.SaveToFile;
  // em_splash.updatecaption('Saving countries');
  XMLManager.CountryXML.SaveToFile;
  // em_splash.updatecaption('Saving random artist names');
  XMLManager.ArtistRandomXML.SaveToFile;
  // em_splash.updatecaption('Saving song names');
  XMLManager.SongNamesXML.SaveToFile;
  // em_splash.updatecaption('Saving predefined songs');
  XMLManager.PredefSongsXML.SaveToFile;
  // em_splash.updatecaption('Saving recordlabels');
  XMLManager.RecordLabelsXML.SaveToFile;
  // em_splash.updatecaption('Saving releases');
  XMLManager.ReleasesXML.SaveToFile;


  // em_splash.updatecaption('Saving release formats');
  XMLManager.ReleaseFormatsXML.SaveToFile;
  // em_splash.updatecaption('Saving equipment categories');
  XMLManager.EquipmentCategoryXML.SaveToFile;
  // em_splash.updatecaption('Saving hardware items');
  XMLManager.HardwareXML.SaveToFile;
  // em_splash.updatecaption('Saving compilation names');
  XMLManager.CompilationNamesXML.SaveToFile;
  // em_splash.updatecaption('Saving release schedules data');
  XMLManager.ReleaseSchedulesXML.savetofile;
  // em_splash.updatecaption('Saving radio shows');
  XMLManager.RadioShowsXML.savetofile;

  // em_splash.updatecaption('Saving XML name database');
  XMLManager.NameDatabaseXML.SaveToFile;
  // em_splash.updatecaption('Saving software items');
  XMLManager.SoftwareEquipmentXML.savetofile;
  // em_splash.updatecaption('Saving sample libraries');
  XMLManager.SampleLibrariesXML.savetofile;
  // em_splash.updatecaption('Saving music shops');
  XMLManager.MusicShopsXML.savetofile;
  // em_splash.updatecaption('Saving scene groups');
  XMLManager.EditorSceneGroupsXML.SaveToFile;
  // em_splash.updatecaption('Saving scene releases');
  XMLManager.EditorSceneReleasesXML.SaveToFile;
  // em_splash.updatecaption('Saving release templates');
  XMLManager.ReleaseTemplatesXML.SaveToFile;
  // em_splash.updatecaption('Saving live sets');
  XMLManager.LiveSetsXML.SaveToFile;
  // em_splash.Hide;
  // em_splash.Caption := 'Loading';

  Debug('All done.');
end;



// NOTE!

 // Change the mod path prior to calling this function
 // it only uses the currently stored value of the modpath variable
procedure LoadModData(splashoverride: string = '');
begin
  {
  EM_Splash.SetBootSplash;
  if splashoverride <> '' then
    EM_Splash.DisplayNewSplashByFilename(splashoverride)
  else
    EM_Splash.DisplayNewSplash;
  EM_Splash.Show;
  }
  themodinfo := GetModInfo(modpath);
  {
  if modpath = 'base' then
    EM_Splash.Caption := 'Loading main campaign data'
  else
    EM_Splash.Caption := 'Loading mod "' + themodinfo.Title + '"';
  EM_Splash.updatecaption('Loading XML data');
  // Text DB Mappings are same for all mods so they are loaded from the base mod
  EM_Splash.updatecaption('Loading XML data - Text Database Mappings');
  }
  textdbmappings := LoadTextDBMapping(gamepath +
    '\Data\Mods\base\XML\TextDBMapping.xml');
  debug('loaded textdbmappings');
  // EM_Splash.updatecaption('Loading XML data - Equipment Categories');
  //Loadxmlfromdatabase('Equipment\EquipmentCategories.xml',XMLManager.EquipmentCategoryXML);

  XMLManager.EquipmentCategoryXML.FileName :=
    gamepath + '\Data\Mods\' + modpath + '\Equipment\EquipmentCategories.xml';
  theequipmentcategories := GetEquipmentCategoryDB(XMLManager.EquipmentCategoryXML);
  debug('loaded equipment_categories');

  // EM_Splash.updatecaption('Loading XML data - Hardware');
  XMLManager.HardwareXML.FileName :=
    gamepath + '\Data\Mods\' + modpath + '\Equipment\HardwareEquipment.xml';
  thehardwareequipment := GetEquipmentDB(XMLManager.HardwareXML);
  debug('loaded hardware');
  // EM_Splash.updatecaption('Loading XML data - Game Help Text');
  gamehelptext := LoadTextDB(gamepath + '\Data\Mods\' + modpath +
    '\TextDB\HelpText.xml');
  debug('loaded help text');

  // EM_Splash.updatecaption('Loading XML data - E-mail Text Data');
  gamemailtext := LoadTextDB(gamepath + '\Data\Mods\' + modpath +
    '\TextDB\EmailText.xml');
  debug('loaded e-mail text');

  // EM_Splash.updatecaption('Loading XML data - World Event Text');
  gameworldevents := LoadTextDB(gamepath + '\Data\Mods\' + modpath +
    '\TextDB\WorldEventText.xml');
  debug('loaded world event text');

  // EM_Splash.updatecaption('Loading XML data - Biography text data');
  biographyrandomtext :=
    LoadTextDB(gamepath + '\Data\Mods\' + modpath + '\TextDB\BiographyRandomText.xml');
  debug('loaded biography random text');
  // EM_Splash.updatecaption('Loading XML data - Master Game Text');
  gametext := LoadTextDB(gamepath + '\Data\Mods\' + modpath +
    '\TextDB\MasterGameText.xml');
  debug('loaded master game text');
  // EM_Splash.updatecaption('Loading XML data - Song Name Generators');
  songnamegenerators :=
    LoadTextDB(gamepath + '\Data\Mods\' + modpath + '\TextDB\SongNameGenerators.xml');
  debug('loaded song name generators');

  // EM_Splash.updatecaption('Loading XML data - Artist remix titles');
  remixtitles := LoadTextDB(gamepath + '\Data\Mods\' + modpath +
    '\TextDB\RemixTitles.xml');
  debug('loaded remix titles');

  // EM_Splash.updatecaption('Loading XML data - Diary Entries');
  gamediaryentries := LoadTextDB(gamepath + '\Data\Mods\' + modpath +
    '\TextDB\PlayerActionDiaryEntries.xml');
  debug('loaded diaryentries');

  // EM_Splash.updatecaption('Loading XML data - Year descriptions');
  yeardescriptions := LoadTextDB(gamepath + '\Data\Mods\' + modpath +
    '\TextDB\YearDescriptions.xml');
  debug('loaded year descriptions');

  // EM_Splash.updatecaption('Loading XML data - Collaboration Aliases');
  collab_aliases := LoadTextDB(gamepath + '\Data\Mods\' + modpath +
    '\TextDB\JointAliases.xml');
  debug('loaded joint_aliases');

  // EM_Splash.updatecaption('Loading Scene XML data - ReleaseDB + Scenegroups');
  XMLManager.EditorSceneGroupsXML.FileName :=
    gamepath + '\Data\Mods\' + modpath + '\XML\SceneGroups.xml';
  predefscenegroups := GetReleaseGroupDB(XMLManager.EditorSceneGroupsXML);
  XMLManager.EditorSceneReleasesXML.FileName :=
    gamepath + '\Data\Mods\' + modpath + '\XML\MusicSceneDB.xml';
  predefscenereleases := GetMusicSceneDB(XMLManager.EditorSceneReleasesXML);
  // EM_Splash.updatecaption('Loading XML data - Release Flavour Text');
  gamereleaseflavourtext :=
    LoadTextDB(gamepath + '\Data\Mods\' + modpath + '\TextDB\ReleaseFlavourText.xml');
  debug('loaded rel_flavour_text');
  // EM_Splash.updatecaption('Loading XML data - Name Generator Database');
  debug('loading namegendatabase... just a sec');
  XMLManager.NameDatabaseXML.FileName :=
    gamepath + '\Data\Mods\' + modpath + '\XML\NameGenDataBase.xml';
  debug('name generator loaded...');
  namegen := GetNameDatabase(XMLManager.NameDatabaseXML);
  // EM_Splash.updatecaption('Loading XML data - Sample libraries');
  debug('loading sample libraries... just a sec');
  XMLManager.SampleLibrariesXML.FileName :=
    gamepath + '\Data\Mods\' + modpath + '\Equipment\SampleLibraries.xml';
  samplelibs := GetSampleLibraryDB(XMLManager.SampleLibrariesXML);
  debug('loaded sample libraries...');
  //CompileData;
  debug('loading binary name generator data...');
  LoadData;
  debug('done.');
  // EM_Splash.updatecaption('Loading XML data - Predefined Artist pool');
  debug('loading artist pool... just a sec');
  XMLManager.PredefArtistXML.FileName :=
    gamepath + '\Data\Mods\' + modpath + '\XML\artistpool_predefined.xml';
  debug('artist pool loaded.');
  predefartists := GetPreDefinedArtists(XMLManager.PredefArtistXML);

  debug('loading release schedules database...');
      XMLManager.ReleaseSchedulesXML.FileName :=
        gamepath + '\Data\Mods\' + modpath + '\XML\ReleaseSchedules.xml';
      thereleaseschedules := Getreleasescheduledb(XMLManager.ReleaseSchedulesXML);
      debug('release schedule loaded...');

  debug('loading music stores...');
  // EM_Splash.updatecaption('Loading XML data - Music Stores');
  XMLManager.MusicShopsXML.filename :=
    gamepath + '\Data\Mods\' + modpath + '\MusicShops\MusicStores.xml';
  musicshopdata := GetMusicStoresDB(XMLManager.MusicShopsXML);
  debug('music stores loaded.');
  // EM_Splash.updatecaption('Loading XML data - Countries');
  debug('loading countries...');
  XMLManager.CountryXML.filename :=
    gamepath + '\Data\Mods\' + modpath + '\XML\countries.xml';
  country := GetCountries(XMLManager.CountryXML);
  debug('countries loaded.');
  // EM_Splash.updatecaption('Loading XML data - Random Artist Names');
  debug('loading random artist names...');
  XMLManager.ArtistRandomXML.FileName :=
    gamepath + '\Data\Mods\' + modpath + '\XML\artistnames_random.xml';
  artistnames := GetRandomArtistNames(XMLManager.ArtistRandomXML);
  debug('artist names loaded...');
  // EM_Splash.updatecaption('Loading XML data - Random Song Names');
  debug('loading random song names...');
  XMLManager.SongNamesXML.FileName :=
    gamepath + '\Data\Mods\' + modpath + '\XML\songnames.xml';
  thesongnames := GetSongNames(XMLManager.SongNamesXML);
  debug('song names loaded...');
  // EM_Splash.updatecaption('Loading XML data - Genre settings');
  XMLManager.GenreXML.filename := gamepath + '\Data\Mods\' + modpath + '\XML\Genres.xml';
  genredata := GetGenrelist(XMLManager.GenreXML);
  // EM_Splash.updatecaption('Loading XML data - Release List');
  XMLManager.ReleasesXML.filename :=
    gamepath + '\Data\Mods\' + modpath + '\XML\PredefinedReleases.xml';
  predefreleases := GetReleaseDB(XMLManager.ReleasesXML);
  // EM_Splash.updatecaption('Loading XML data - Song List');
  XMLManager.PredefSongsXML.filename :=
    gamepath + '\Data\Mods\' + modpath + '\XML\predefined_songs.xml';
  predefsongs := GetPredefSongs(XMLManager.PredefSongsXML);
  // EM_Splash.updatecaption('Loading XML data - Predefined Livesets');
  XMLManager.LiveSetsXML.filename :=
    gamepath + '\Data\Mods\' + modpath + '\XML\predefinedLiveSets.xml';
  predeflivesets := GetlivesetdB(XMLManager.LiveSetsXML);
  // EM_Splash.updatecaption('Loading XML data - Record Labels');
  XMLManager.RecordLabelsXML.filename :=
    gamepath + '\Data\Mods\' + modpath + '\XML\RecordLabels.xml';
  PreDefRecordLabels := GetPredefRecordLabels(XMLManager.RecordLabelsXML);
  // EM_Splash.updatecaption('Loading XML data - Software');
  XMLManager.SoftwareEquipmentXML.FileName :=
    gamepath + '\Data\Mods\' + modpath + '\Equipment\SoftwareEquipment.xml';
  thesoftware := GetSoftwareDB(XMLManager.SoftwareEquipmentXML);

  // EM_Splash.updatecaption('Loading XML data - Compilation Names');
  XMLManager.CompilationNamesXML.filename :=
    gamepath + '\Data\Mods\' + modpath + '\XML\CompilationNames.xml';
  thecompilationnames := GetCompilationNames(XMLManager.CompilationNamesXML);
  // EM_Splash.updatecaption('Loading XML data - Release Generator Structures');
  XMLManager.ReleaseTemplatesXML.FileName :=
    gamepath + '\Data\Mods\' + modpath + '\XML\ReleaseGeneratorStructures.xml';
  releasetemplates := GetStructureDB(XMLManager.ReleaseTemplatesXML);

  // EM_Splash.updatecaption('Loading XML data - Release Types');
  XMLManager.ReleaseFormatsXML.FileName :=
    gamepath + '\Data\Mods\' + modpath + '\XML\MusicReleaseTypes.xml';
  releasetypes := GetReleaseFormats(XMLManager.ReleaseFormatsXML);
  // EM_Splash.updatecaption('Loading XML data - Artist Roles');
  Artist_Roles := LoadArtistRoleList(gamepath + '\Data\Mods\base\XML\ArtistRoles.xml');
  // EM_Splash.updatecaption('Loading Binary data - song names');
  BIN_loadsongnames;
  UpdateArtistCache(predefartists);
  // EM_Splash.hide;
  // EM_Splash.Caption := 'Loading';

end;

end.
