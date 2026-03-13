unit ScriptingEngine;

interface

uses
  VCL.Dialogs, System.SysUtils,
  GameStructures,
  System.Variants, Countries, HardWareEquipment,
Engine_SQLiteFunctions,  dateutils, predefinedreleases, Game_DiaryActionEngine, DataEditor,
  artistpool_predefined,
  RecordLabels, HelpText,
  System.Classes,
  dwsComp,
  dwscompiler,
  dwsexprs, dwsStringResult,dwsinfo, dwsVCLGUIFunctions,   dwsClassesLibModule;

type
  TScriptEngine = class(TDataModule)
    DelphiWebScriptII1: TDelphiWebScript;
    dws2Unit1: TdwsUnit;
    dws2ClassesLib1: TdwsClassesLib;
    dws2GUIFunctions1: TdwsGUIFunctions;
    procedure dws2Unit1FunctionsGetHelpStringEval(Info: TProgramInfo);
    procedure dws2Unit1FunctionsAddIOConnectorEval(Info: TProgramInfo);
    procedure dws2Unit1FunctionsGetSelectedDeviceNameEval(Info: TProgramInfo);
    procedure dws2Unit1FunctionsRefreshConnectorsEval(Info: TProgramInfo);
    procedure dws2Unit1FunctionsClearConnectorsEval(Info: TProgramInfo);
    procedure dws2Unit1FunctionsGetSelectedCountryNameEval(Info: TProgramInfo);
    procedure dws2Unit1FunctionsAddCityEval(Info: TProgramInfo);
    procedure dws2Unit1FunctionsEditor_RefreshCitiesEval(Info: TProgramInfo);
    procedure dws2Unit1FunctionsSelectCountryEval(Info: TProgramInfo);
    procedure dws2Unit1FunctionsEditor_ClearCityListEval(Info: TProgramInfo);
    procedure dws2Unit1FunctionsEditor_GetRecordLabelCountEval(Info: TProgramInfo);
    procedure dws2Unit1FunctionsGetRecordLabelInfoEval(Info: TProgramInfo);
    procedure dws2Unit1FunctionsDebugMessageEval(Info: TProgramInfo);
    procedure dws2Unit1FunctionsDisplayDebugScreenEval(Info: TProgramInfo);
    procedure dws2Unit1FunctionsScriptEditor_AddCommentEval(Info: TProgramInfo);
    procedure dws2Unit1FunctionsScriptEditor_AddLineEval(Info: TProgramInfo);
    procedure dws2Unit1FunctionsGame_GetRecordLabelCountEval(Info: TProgramInfo);
    procedure dws2Unit1FunctionsGame_GetRecordLabelInfoEval(Info: TProgramInfo);
    procedure dws2Unit1FunctionsEditor_SetRecordLabelInfoEval(Info: TProgramInfo);
    procedure dws2Unit1FunctionsBand_CurrentScriptExecutorEval(Info: TProgramInfo);
    procedure dws2Unit1FunctionsGame_UseSongGeneratorEval(Info: TProgramInfo);
    procedure dws2Unit1FunctionsGame_GenerateDefaultTracknameEval(
      Info: TProgramInfo);
    procedure dws2Unit1FunctionsCurrentAI_GenerateSingleEval(Info: TProgramInfo);
    procedure dws2Unit1FunctionsCurrentAI_GenerateAlbumEval(Info: TProgramInfo);
    procedure dws2Unit1FunctionsNumReleasesOnQueueEval(Info: TProgramInfo);
    procedure dws2Unit1FunctionsGetStaticTextStringEval(Info: TProgramInfo);
    procedure dws2Unit1FunctionsReplaceStringEval(Info: TProgramInfo);
    procedure dws2Unit1FunctionsAddGameWorldNewsEval(Info: TProgramInfo);
    procedure dws2Unit1Variablesgame_date_stringReadVar(
      var Value: Variant);
    procedure dws2Unit1Variablesgame_dateReadVar(info: TProgramInfo;
      var value: Variant);
  private

    { Private declarations }
  public
    function AI_CallGenerateSongNameEvent(filename: string; paramdata: string): string;
    function AI_CallScriptFuncWithParam(functionname: string;
      filename: string; paramname, paramdata: string): string;
    procedure LoadScript(filename: string);
    procedure AI_CallScriptFunc(functionname: string; filename: string);
    { Public declarations }
  end;

var
  ScriptEngine: TScriptEngine;
  currentprog: idwsProgram;
  aicallprogram: idwsProgram;
  prog_exec: IdwsProgramExecution;
 aicall_exec: IDWSProgramExecution;
  scriptdata: TStrings;
  NewRelease: IXMLReleasetype;
  AIScriptBandRef: IXMLbandtype;
  inf: IInfo;

implementation

uses
  MainForm, engine_gameworldsimulator, infoprev;

{$R *.dfm}

function TScriptEngine.AI_CallScriptFuncWithParam(functionname: string;
  filename: string; paramname, paramdata: string): string;
var
  t:  integer;
var
  errorlist: string;
  rs: string;
  Data: variant;
begin
  if not (fileexists(filename)) then
  begin
    debug('ERROR can''t load script ' + filename + ': It doesn''t fucking exist!');
    exit;
  end;
  scriptdata := TStringList.Create;
  scriptdata.LoadFromFile(Filename);
  aicallprogram := delphiwebscriptII1.compile(scriptdata.Text,'');
  if aicallprogram.Msgs.Count > 0 then
  begin
    for t := 0 to aicallprogram.Msgs.Count - 1 do
    begin

      errorlist :=
        errorlist + #13#10 + aicallprogram.msgs[t].Asinfo;
    end;
    ShowMessage(errorlist);
  end;

  //delphiwebscriptII1.
  aicall_exec := aicallprogram.BeginNewExecution;
  try
    Data := paramdata;
    rs := aicall_exec.info.Func[functionname].Call([Data]).Value;
    Result := rs;
  except
    on e: Exception do
    begin
    end;
  end;
  aicall_exec.EndProgram;

  aicall_exec := nil;
  //aicallprogram.EndProgram;
  // currentprog.Stack.Free;
  //aicallprogram.Free;
  aicallprogram := nil;
  scriptdata.Free;
end;

function TScriptEngine.AI_CallGenerateSongNameEvent(filename: string;
  paramdata: string): string;
var
  t:  integer;
var
  errorlist: string;
  rs: string;
  Data: variant;
begin
  if not (fileexists(filename)) then
  begin
    debug('ERROR can''t load script ' + filename + ': It doesn''t fucking exist!');
    exit;
  end;
  scriptdata := TStringList.Create;
  scriptdata.LoadFromFile(Filename);
  currentprog := delphiwebscriptII1.compile(scriptdata.Text);
  if currentprog.Msgs.Count > 0 then
  begin
    for t := 0 to currentprog.Msgs.Count - 1 do
    begin

      errorlist :=
        errorlist + #13#10 + currentprog.msgs[t].Asinfo;
    end;
    ShowMessage(errorlist);
  end;

  //delphiwebscriptII1.
  prog_exec := currentprog.CreateNewExecution;
  prog_exec.BeginProgram;
  try
   // rs := currentprog.info.Func['OnGenerateSongName'].Call([paramdata]).Value;
   // Result := rs;
  except
    on e: Exception do
    begin
      debug('KYRPÄ VITTU ERROR HOMO DID NOT WORK BECAUSE ' + e.Message);
    end;
  end;
 prog_exec.EndProgram;
prog_exec := nil;
   currentprog := nil;
  // currentprog.Stack.Free;
 //currentprog.Free;
  scriptdata.Free;
end;


procedure TScriptEngine.AI_CallScriptFunc(functionname: string; filename: string);
var
  t: integer;
var
  aiscriptdata: TStrings;
  errorlist: string;
begin
  aiscriptdata := TStringList.Create;
  if not (fileexists(filename)) then
  begin
    debug('fuck shit! It isn''t there? WTF! Tried to look for "' + filename + '"');
    exit;
  end;
  aiscriptdata.LoadFromFile(Filename);
  currentprog := delphiwebscriptII1.compile(aiscriptdata.Text);
  //delphiwebscriptII1.
  if currentprog.Msgs.Count > 0 then
  begin

    for t := 0 to currentprog.Msgs.Count - 1 do
    begin

      errorlist :=
        errorlist + #13#10 + currentprog.msgs[t].Asinfo;
    end;
    ShowMessage(errorlist);
  end;
  prog_exec := currentprog.BeginNewExecution;
prog_exec.BeginProgram;

 inf := prog_exec.info.Func[functionname].Call;
 prog_exec.EndProgram;
  // currentprog.Stack.Free;
//  currentprog.Free;
  currentprog := nil;

  prog_exec := nil;
  aiscriptdata.Free;
end;

procedure TScriptEngine.LoadScript(filename: string);
var
  t: integer;
var
  errorlist: string;
begin
  if not (fileexists(filename)) then
  begin
    exit;
  end;

  scriptdata := TStringList.Create;
  scriptdata.LoadFromFile(Filename);

  currentprog := delphiwebscriptII1.compile(scriptdata.Text);
  //delphiwebscriptII1.
  currentprog.Execute;

  if currentprog.Msgs.Count > 0 then
  begin

    for t := 0 to currentprog.Msgs.Count - 1 do
    begin

      errorlist :=
        errorlist + #13#10 + currentprog.msgs[t].Asinfo;
    end;
    ShowMessage(errorlist);
  end;
  // currentprog.Stack.Free;
  //urrentprog.Free;

  currentprog := nil;
  scriptdata.Free;
end;


procedure TScriptEngine.dws2Unit1FunctionsGetHelpStringEval(Info: TProgramInfo);
begin
  info.ResultAsString := GetStaticTextString(gamehelptext, info.ValueAsString['lookup_id']);
end;

procedure TScriptEngine.dws2Unit1FunctionsAddIOConnectorEval(Info: TProgramInfo);
var
  device: IXMLGearItemType;
  newconnector: IXMLConnectorType;
  devind: integer;
begin
  devind := FindGearItem(info.valueasstring['Device']);
  if devind <> -1 then
  begin
    device := thehardwareequipment.GearItem[devind];
    newconnector := device.IOConnectors.Add;
    newconnector.Text := Info.valueasstring['Name'];
    newconnector.Id := Info.valueasstring['Id'];
    newconnector.Direction := Info.valueasstring['Direction'];
    newconnector.Interface_ := Info.valueasstring['IntrFace'];

  end;

end;

procedure TScriptEngine.dws2Unit1FunctionsGetSelectedDeviceNameEval(Info: TProgramInfo);
begin
  info.valueasstring['Result'] := thegearitem.Manufacturer + ' ' + thegearitem.Name;
end;

procedure TScriptEngine.dws2Unit1FunctionsRefreshConnectorsEval(Info: TProgramInfo);
begin
  UpdateIOConnectors;
end;

procedure TScriptEngine.dws2Unit1FunctionsClearConnectorsEval(Info: TProgramInfo);
var
  device: IXMLGearItemType;
  newconnector: IXMLConnectorType;
  devind: integer;
begin
  devind := FindGearItem(info.valueasstring['Device']);
  if devind <> -1 then
  begin
    device := thehardwareequipment.GearItem[devind];
    device.IOConnectors.Clear;

  end;

end;

procedure TScriptEngine.dws2Unit1FunctionsGetSelectedCountryNameEval(
  Info: TProgramInfo);
begin
  info.ValueAsString['result'] := thecountry.Name;
end;

procedure TScriptEngine.dws2Unit1FunctionsAddCityEval(Info: TProgramInfo);
var
  id, Name, state: string;
  population: integer;
begin
  id := info.valueasstring['ID'];
  Name := info.valueasstring['Name'];
  population := info.valueasinteger['Population'];
  state := info.valueasstring['State'];

  thecity := thecountry.Add;
  thecity.Id := id;
  thecity.Text := Name;
  thecity.Population := population;
  thecity.State := state;

end;

procedure TScriptEngine.dws2Unit1FunctionsEditor_RefreshCitiesEval(Info: TProgramInfo);
begin
  updatecities;
end;


procedure TScriptEngine.dws2Unit1FunctionsSelectCountryEval(Info: TProgramInfo);
begin
  Form3.countrylist.ItemIndex := Form3.countrylist.items.indexof(info.valueasstring['Name']);
  if form3.countrylist.ItemIndex = -1 then
    info.ValueAsBoolean['result'] := False
  else
  begin
    Form3.countrylistClick(nil);
    info.ValueAsBoolean['result'] := True;
  end;

end;

procedure TScriptEngine.dws2Unit1FunctionsEditor_ClearCityListEval(Info: TProgramInfo);
begin
  thecountry.Clear;
  updatecities;
end;

procedure TScriptEngine.dws2Unit1FunctionsEditor_GetRecordLabelCountEval(
  Info: TProgramInfo);
begin
  info.valueasinteger['result'] := predefrecordlabels.Count;
end;

procedure TScriptEngine.dws2Unit1FunctionsGetRecordLabelInfoEval(Info: TProgramInfo);
var
  thereclabel: IXMLRecordLabelType;
begin
  thereclabel := PreDefRecordLabels.RecordLabel[info.valueasinteger['Index']];
  Info.Vars['Result'].Member['Name'].Value := thereclabel.Name;
  Info.Vars['Result'].Member['LogoImage'].Value := thereclabel.LogoImage;
  Info.Vars['Result'].Member['EstablishedYear'].Value := thereclabel.FoundedYear;
  Info.Vars['Result'].Member['FoundedDate'].Value := thereclabel.FoundedDate;
  Info.Vars['Result'].Member['Cash'].Value := thereclabel.Cash;
  Info.Vars['Result'].Member['SignedArtistCount'].Value :=
    thereclabel.SignedArtists.Count;
  Info.Vars['Result'].Member['Contact'].Value := thereclabel.Contact;
  Info.Vars['Result'].Member['DemoQualityMinimum'].Value :=
    thereclabel.DemoQualityMinimum;
  Info.Vars['Result'].Member['ArtistAgeLimit'].Value := thereclabel.ArtistAgeLimit;
  Info.Vars['Result'].Member['LabelURL'].Value := thereclabel.LabelURL;
  Info.Vars['Result'].Member['ReleasesMainGenre'].Value := thereclabel.ReleasesMainGenre;
  Info.Vars['Result'].Member['ReleasesSubGenre'].Value := thereclabel.ReleasesSubGenre;
end;

procedure TScriptEngine.dws2Unit1FunctionsDebugMessageEval(Info: TProgramInfo);
begin
  debug(info.valueasstring['str']);
end;

procedure TScriptEngine.dws2Unit1FunctionsDisplayDebugScreenEval(Info: TProgramInfo);
begin
  form8.Show;
end;

procedure TScriptEngine.dws2Unit1FunctionsScriptEditor_AddCommentEval(
  Info: TProgramInfo);
begin
  form3.scripteditor.Lines.add('// ' + info.valueasstring['str']);
end;

procedure TScriptEngine.dws2Unit1FunctionsScriptEditor_AddLineEval(Info: TProgramInfo);
begin
  form3.scripteditor.Lines.add(info.valueasstring['str']);
end;

procedure TScriptEngine.dws2Unit1FunctionsGame_GetRecordLabelCountEval(
  Info: TProgramInfo);
begin
  info.valueasinteger['result'] := gamerecordlabels.Count;
end;

procedure TScriptEngine.dws2Unit1FunctionsGame_GetRecordLabelInfoEval(
  Info: TProgramInfo);
var
  thereclabel: IXMLRecordLabelType;
begin
  thereclabel := GameRecordLabels.RecordLabel[info.valueasinteger['Index']];
  Info.Vars['Result'].Member['Name'].Value := thereclabel.Name;
  Info.Vars['Result'].Member['LogoImage'].Value := thereclabel.LogoImage;
  Info.Vars['Result'].Member['EstablishedYear'].Value := thereclabel.FoundedYear;
  Info.Vars['Result'].Member['FoundedDate'].Value := thereclabel.FoundedDate;
  Info.Vars['Result'].Member['Cash'].Value := thereclabel.Cash;
  Info.Vars['Result'].Member['Contact'].Value := thereclabel.Contact;
  Info.Vars['Result'].Member['LabelURL'].Value := thereclabel.LabelURL;
  Info.Vars['Result'].Member['DemoQualityMinimum'].Value :=
    thereclabel.DemoQualityMinimum;
  Info.Vars['Result'].Member['ArtistAgeLimit'].Value := thereclabel.ArtistAgeLimit;
  Info.Vars['Result'].Member['ReleasesMainGenre'].Value := thereclabel.ReleasesMainGenre;
  Info.Vars['Result'].Member['ReleasesSubGenre'].Value := thereclabel.ReleasesSubGenre;

end;

procedure TScriptEngine.dws2Unit1FunctionsEditor_SetRecordLabelInfoEval(
  Info: TProgramInfo);
var
  thereclabel: IXMLRecordLabelType;
begin
  thereclabel := PreDefRecordLabels.RecordLabel[info.valueasinteger['Index']];
  thereclabel.Name := Info.Vars['Data'].Member['Name'].Value;
  thereclabel.LogoImage := Info.Vars['Data'].Member['LogoImage'].Value;
  thereclabel.FoundedYear := Info.Vars['Data'].Member['EstablishedYear'].Value;
  thereclabel.FoundedDate := Info.Vars['Data'].Member['FoundedDate'].Value;
  thereclabel.Cash := Info.Vars['Data'].Member['Cash'].Value;
  thereclabel.Contact := Info.Vars['Data'].Member['Contact'].Value;
  thereclabel.LabelURL := Info.Vars['Data'].Member['LabelURL'].Value;
  thereclabel.DemoQualityMinimum := Info.Vars['Data'].Member['DemoQualityMinimum'].Value;
  thereclabel.ArtistAgeLimit := Info.Vars['Data'].Member['ArtistAgeLimit'].Value;
  thereclabel.ReleasesMainGenre := Info.Vars['Data'].Member['ReleasesMainGenre'].Value;
  thereclabel.ReleasesSubGenre := Info.Vars['Data'].Member['ReleasesSubGenre'].Value;
end;

procedure TScriptEngine.dws2Unit1FunctionsBand_CurrentScriptExecutorEval(
  Info: TProgramInfo);
var
  reclabel: integer;
begin
  Info.Vars['Result'].Member['Name'].Value := AIScriptBandRef.Name;

  reclabel := GetArtistLabelIndex(AIScriptBandRef.Name, PreDefRecordLabels);
  if reclabel = -1 then
    reclabel := GetArtistLabelIndex(AIScriptBandRef.Name, gamerecordlabels);
  if reclabel = -1 then
    Info.Vars['Result'].Member['is_signed'].Value := False
  else
    Info.Vars['Result'].Member['is_signed'].Value := True;

  Info.Vars['Result'].Member['genre'].Value :=
    AIScriptBandRef.BandMainGenre + ' / ' + AIScriptBandRef.BandSubGenre;

end;

procedure TScriptEngine.dws2Unit1FunctionsGame_UseSongGeneratorEval(
  Info: TProgramInfo);
begin
  debug('calling songname gen!');
  info.valueasstring['Result'] := SongGenerator_GenerateSongName(info.valueasstring['id']);
  debug('result = ' + info.valueasstring['result']);
end;

procedure TScriptEngine.dws2Unit1FunctionsGame_GenerateDefaultTracknameEval(
  Info: TProgramInfo);
begin
  debug('calling default songname gen!');
  info.valueasstring['result'] := generatetracknameex(info.valueasstring['genre']);
  debug('result = ' + info.valueasstring['result']);
end;

procedure TScriptEngine.dws2Unit1FunctionsCurrentAI_GenerateSingleEval(
  Info: TProgramInfo);
var
  x, y, trackcnt: integer;
  genrelabels: TStrings;
  reldate:  TDateTime;
  digirel:  IXMLReleaseType;
  labelind: integer;
  labelresult: string;
begin

  debug('Called -- GenerateSingle, game_date = ' + datetostr(game_Date));
  reldate := IncDay(game_date, info.valueasinteger['numdays']);

  if ArtistHasContract(aiscriptbandref.Name, gamerecordlabels) then
    newrelease := DefaultReleaseGenerator_GenerateSingle(gameartists,
      '', '', AIScriptBandRef.Name, gamesongs, gamereleases, gamerecordlabels,
      True, datetostr(reldate))
  else
  begin
    debug('Artist has no contract, doing random label!');
    genrelabels := TStringList.Create;


    for x := 0 to gamerecordlabels.Count - 1 do
    begin
      if (gamerecordlabels.RecordLabel[x].ReleasesMainGenre =
        AIScriptBandRef.BandMainGenre) and
        (gamerecordlabels.RecordLabel[x].ReleasesSubGenre =
        AIScriptBandRef.BandSubGenre) and
        (gamerecordlabels.RecordLabel[x].LabelActive = True) then
      begin
        genrelabels.add(gamerecordlabels.RecordLabel[x].Name);
      end;

    end;
    labelresult := genrelabels[random(genrelabels.Count)];
    debug('Creating release for ' + labelresult);
    newrelease := DefaultReleaseGenerator_GenerateSingle(gameartists,
      labelresult, '', AIScriptBandRef.Name, gamesongs, gamereleases,
      gamerecordlabels, True, datetimetostr(reldate));

  end;

  newrelease.ReleaseStatus := 'Unreleased';

  GeneratePreStreetSceneEvent(gamereleases.Count - 1, game_date, reldate);
  info.Vars['Result'].Member['ReleaseName'].Value :=
    GetReleaseArtist(NewRelease) + ' - ' + newrelease.Title;
  info.Vars['Result'].Member['RecordLabel'].Value := NewRelease.RecordLabel;
  info.Vars['Result'].Member['ReleaseDate'].Value := NewRelease.ReleaseDate;

  trackcnt := 0;
  for x := 0 to newrelease.Tracklist.Count - 1 do
  begin
    for y := 0 to newrelease.Tracklist.Disc[x].Count - 1 do
      Inc(trackcnt);
  end;

  info.Vars['Result'].Member['NumTracks'].Value := trackcnt;
  info.Vars['Result'].Member['ReleaseIndex'].Value := gamereleases.Count - 1;
  labelind := getrecordlabelindex(newrelease.RecordLabel, gamerecordlabels);
  SetReleaseDate(strtodate(newrelease.releasedate), newrelease);


end;

procedure TScriptEngine.dws2Unit1FunctionsCurrentAI_GenerateAlbumEval(
  Info: TProgramInfo);
var
  x, y, trackcnt: integer;
  genrelabels: TStrings;
  reldate: TDateTime;
  labelresult: string;
begin
  // A bunch of CDr's might be generated due to this having
  // no check for contract -- FIX IT YO!

  debug('Called -- GenerateAlbum, game_date = ' + datetostr(game_Date));
  reldate := IncDay(game_date, info.valueasinteger['numdays']);

  if ArtistHasContract(aiscriptbandref.Name, gamerecordlabels) then
  begin

    newrelease := DefaultReleaseGenerator_GenerateAlbum(gameartists,
      '', '', AIScriptBandRef.Name, gamesongs, gamereleases, gamerecordlabels,
      True, datetimetostr(reldate));
  end else
  begin

    debug('Artist has no contract, doing random label!');
    genrelabels := TStringList.Create;


    for x := 0 to gamerecordlabels.Count - 1 do
    begin
      if (gamerecordlabels.RecordLabel[x].ReleasesMainGenre =
        AIScriptBandRef.BandMainGenre) and
        (gamerecordlabels.RecordLabel[x].ReleasesSubGenre =
        AIScriptBandRef.BandSubGenre) and
        (gamerecordlabels.RecordLabel[x].LabelActive = True) then
      begin
        genrelabels.add(gamerecordlabels.RecordLabel[x].Name);
      end;

    end;
    labelresult := genrelabels[random(genrelabels.Count)];
    debug('Creating release for ' + labelresult);

    newrelease := DefaultReleaseGenerator_GenerateAlbum(gameartists,
      labelresult, '', AIScriptBandRef.Name, gamesongs, gamereleases,
      gamerecordlabels, True, datetimetostr(incday(game_date, info.valueasinteger['numdays'])));

  end;



   newrelease.ReleaseStatus := 'Unreleased';
   SetReleaseDate(strtodate(newrelease.releasedate), newrelease);
end;

procedure TScriptEngine.dws2Unit1FunctionsNumReleasesOnQueueEval(Info: TProgramInfo);
var
  cnt, t: integer;
begin
  debug('AI :: GetNumReleaseOnQueue()');
  cnt := 0;
  // Not counting CDr releases
  // as they are not shown anywhere
  // but they may have been sent to DJs
  // for promo mix stuff
  for t := 0 to gamereleases.Count - 1 do
  begin
    if (gamereleases.Release[t].Artist = AIScriptBandRef.Name) and
      (gamereleases.Release[t].ReleaseStatus = 'Unreleased') and
      (gamereleases.Release[t].CDrFlag = False) then
    begin
      Inc(cnt);
    end;

  end;
  debug(aiscriptbandref.Name + ' has ' + IntToStr(cnt) + ' releases on queue.');
  info.valueasinteger['result'] := cnt;

end;

procedure TScriptEngine.dws2Unit1FunctionsGetStaticTextStringEval(Info: TProgramInfo);
var
  text_id: string;
  dbname:  string;
  textstr: string;
begin
  text_id := info.valueasstring['text_id'];
  dbname  := info.ValueAsString['textdb_name'];
  if dbname = 'game_text' then
  begin
    textstr := GetStaticTextString(gametext, text_id);
    textstr := ReplaceRandomTextGeneric(textstr, gametext);
  end else
  if dbname = 'game_worldevents' then
  begin
    textstr := GetStaticTextString(gameworldevents, text_id);
    textstr := ReplaceRandomTextGeneric(textstr, gameworldevents);
  end else
  if dbname = 'game_mailtext' then
  begin
    textstr := GetStaticTextString(gamemailtext, text_id);
    textstr := ReplaceRandomTextGeneric(textstr, gamemailtext);
  end;

  info.valueasstring['Result'] := textstr;
end;

procedure TScriptEngine.dws2Unit1FunctionsReplaceStringEval(Info: TProgramInfo);
var
  stringsrc: string;
  find, replace: string;
begin
  stringsrc := info.valueasstring['stringsrc'];
  find := info.valueasstring['find'];
  replace := info.valueasstring['replace'];
  stringsrc := StringReplace(stringsrc, find, replace, [rfReplaceAll]);
  info.valueasstring['Result'] := stringsrc;
end;

procedure TScriptEngine.dws2Unit1FunctionsAddGameWorldNewsEval(Info: TProgramInfo);
var
  eventdate: TDateTime;
  title: string;
  Text:  string;
begin
  eventdate := strtodate(info.valueasstring['TriggerDate']);
 // eventdate := incday(eventdate, -2);
  //debug('Triggering the event 2 days before release -- ' + datetostr(eventdate));
  title := info.valueasstring['Title'];
  Text  := info.valueasstring['StoryText'];
  addgameworldevent(eventdate, title, False, EVENT_TYPE_RANDOM_NEWS, -1, Text);
end;

procedure TScriptEngine.dws2Unit1Variablesgame_dateReadVar(info: TProgramInfo;
  var value: Variant);
begin
debug('Game date is being read!');
debug('Returning: '+datetostr(game_date));
value := DateToStr(game_date);
end;

procedure TScriptEngine.dws2Unit1Variablesgame_date_stringReadVar(
  var Value: Variant);
begin
 Value := DateToStr(game_date);
end;

end.

