unit GameEngineConfig;

interface

uses
  Vcl.Dialogs, System.Inifiles,
  gamestructures, System.SysUtils,
  System.Classes;

var

  FACTOR_COREFREQ: extended;
  FACTOR_MEMFREQ: extended;
  FACTOR_SHADERFREQ: extended;
  DIVIDE_RESULT: integer;
  CPUDivider: integer;
  GameTest1_Random: integer;
  GameTest2_Random: integer;
  GameTest3_Random: integer;
  GameTest4_Random: integer;
  FSGT1: integer;
  FSGT2: integer;
  FSPhysics: integer;
  FSCombined: integer;

  StartingCash: int64;
  StartYear: integer;
  gamepath: ansistring;
  stationindex: integer;
  lastplayed: ansistring;
  regkey: ansistring;
  reguser: ansistring;
  lastpos: integer;
  consolewindow: boolean;
  musicpath: ansistring;
  skinname: ansistring;
  modpath: ansistring;
  GameCFG: TIniFile;
  npcminimalbudgetflag: boolean;
  simstartdate: TDateTime;
  modellist: Tstringlist;
  firstrun: boolean;
  webserver_imagepath: ansistring;
  editor_last_female_count: integer;
  editor_last_male_count: integer;
  image_width: integer;
  ollamamodel: string;
  musicenabled: boolean;

procedure SetStartYear;
procedure InitConfig;
procedure GetStartYear;
procedure SetStartCash;
procedure GetStartCash;
procedure GetMusicState;
procedure SetMusicState;
procedure GetModPath;
procedure GetGPUValues(name: string);
procedure SetOllamaModel(val: string);
procedure GetOllamaModel;
procedure GetMusicPath;
procedure GetMusicEnabled(var val: boolean);
procedure SetMusicEnabled(val: boolean);
procedure SetFirstRun(Data: boolean);
procedure GetFirstRun;
procedure SaveMusicPath;
procedure GetConsoleWindowVisible(var val: boolean);
procedure SetConsoleWindowVisible(val: boolean);
procedure GetCurrentSkin;
procedure SaveCurrentSkin;
procedure GetHardwareSimulationData;
procedure GetFireStrikeValues(name: string);
procedure GetFireStrikeCPUValues(name: string);
procedure GetWebServerImagePath;
procedure SetWebServerImagePath(val: string);
procedure SetImageWidth;
procedure GetImageWidth;
procedure SetLastFemaleImageCount;
procedure GetLastFemaleImageCount;
procedure SetLastMaleImageCount;
procedure GetLastMaleImageCount;

procedure GetRegUser;
procedure GetRegKey;
procedure SetRegUser(val: string);
procedure SetRegKey(val: string);

implementation

procedure InitConfig;
begin

  GameCFG := TIniFile.Create(extractfiledir(ParamStr(0)) + '\Elektromania.cfg');
end;

procedure GetWebServerImagePath;
begin
  webserver_imagepath := GameCFG.ReadString('Main', 'WebServer_ImagePath', '');
  // webserver_imagepath:=val;
end;


procedure GetRegUser;
begin
  reguser := GameCFG.ReadString('Main', 'RegUser', '');
end;

procedure GetRegKey;
begin
  regkey := GameCFG.ReadString('Main', 'RegKey', '');
end;

procedure SetRegUser(val: string);
begin
  GameCFG.WriteString('Main', 'RegUser', val);
end;

procedure SetRegKey(val: string);
begin
  GameCFG.WriteString('Main', 'RegKey', val);
end;

procedure SetOllamaModel(val: string);
begin
  GameCFG.WriteString('Main', 'OllamaModel', val);

end;

procedure GetOllamaModel;
begin
  ollamamodel := GameCFG.ReadString('Main', 'OllamaModel', '');
end;

procedure SetWebServerImagePath(val: string);
begin
  GameCFG.WriteString('Main', 'WebServer_ImagePath', val);
  webserver_imagepath := val;
end;

procedure SetConsoleWindowVisible(val: boolean);
begin
  GameCFG.WriteBool('Main', 'DebugWindow', val);
  consolewindow := val;
end;

procedure GetFireStrikeCPUValues(name: string);
begin
  CPUDivider := GameCFG.ReadInteger(name, 'FS_CPUDivider', 325);
  FSPhysics := GameCFG.ReadInteger(name, 'FSCPU', 0);
end;

procedure GetFireStrikeValues(name: string);
begin
  FSGT1 := GameCFG.ReadInteger(name, 'FSGT1', 0);
  FSGT2 := GameCFG.ReadInteger(name, 'FSGT2', 0);
  FSCombined := GameCFG.ReadInteger(name, 'FSCombined', 0);
end;

procedure GetGPUValues(name: string);
begin
  GameTest1_Random := GameCFG.ReadInteger(name, 'GameTest1_Random', 21500);
  GameTest2_Random := GameCFG.ReadInteger(name, 'GameTest2_Random', 12500);
  GameTest3_Random := GameCFG.ReadInteger(name, 'GameTest3_Random', 10500);
  GameTest4_Random := GameCFG.ReadInteger(name, 'GameTest4_Random', 11500);
end;

procedure GetHardwareSimulationData;
begin
  FACTOR_COREFREQ := GameCFG.ReadFloat('HardwareSimulation',
    'Weight_GPUCore', 0.0);
  FACTOR_MEMFREQ := GameCFG.ReadFloat('HardwareSimulation',
    'Weight_GPUMem', 0.0);
  FACTOR_SHADERFREQ := GameCFG.ReadFloat('HardwareSimulation',
    'Weight_GPUShader', 0.0);
  DIVIDE_RESULT := GameCFG.ReadInteger('HardwareSimulation', 'DivideResult', 9);

end;

procedure GetConsoleWindowVisible(var val: boolean);
begin
  val := GameCFG.ReadBool('Main', 'DebugWindow', True);
end;

procedure GetMusicEnabled(var val: boolean);
begin
  val := GameCFG.ReadBool('Main', 'MusicEnabled', True);
end;

procedure SetMusicEnabled(val: boolean);
begin
  GameCFG.WriteBool('Main', 'MusicEnabled', val);
  musicenabled := val;
end;

procedure SetFirstRun(Data: boolean);
begin
  GameCFG.WriteBool('Main', 'FirstRun', Data);
  firstrun := Data;
end;

procedure SetMusicState;
begin
    GameCFG.WriteInteger('MusicPlayerState', 'StationIndex', -1);
  GameCFG.WriteString('MusicPlayerState', 'LastTrack', lastplayed);
  GameCFG.WriteInteger('MusicPlayerState', 'LastTrackPosition', lastpos);
end;

procedure GetMusicState;
begin
  stationindex := GameCFG.ReadInteger('MusicPlayerState', 'StationIndex', -1);
  lastplayed := GameCFG.ReadString('MusicPlayerState', 'LastTrack', '');
  lastpos := GameCFG.ReadInteger('MusicPlayerState', 'LastTrackPosition', 0);
end;

procedure GetFirstRun;
begin
  firstrun := GameCFG.ReadBool('Main', 'FirstRun', False);
end;

procedure SetStartCash;
begin
  GameCFG.WriteInteger('Main', 'StartingCash', StartingCash);
end;

procedure GetStartCash;
begin
  StartingCash := GameCFG.ReadInteger('Main', 'StartingCash', 10000);
end;

procedure SetImageWidth;
begin
  GameCFG.WriteInteger('Editor Settings', 'Portrait_Import_Width', image_width);
end;

procedure GetImageWidth;
begin
  image_width := GameCFG.ReadInteger('Editor Settings',
    'Portrait_Import_Width', 0);
end;

procedure SetLastFemaleImageCount;
begin
  GameCFG.WriteInteger('Editor Settings', 'Portrait_Import_Female_Last_Count',
    editor_last_female_count);
end;

procedure GetLastFemaleImageCount;
begin
  editor_last_female_count := GameCFG.ReadInteger('Editor Settings',
    'Portrait_Import_Female_Last_Count', 0);
end;

procedure SetLastMaleImageCount;
begin
  GameCFG.WriteInteger('Editor Settings', 'Portrait_Import_Male_Last_Count',
    editor_last_male_count);
end;

procedure GetLastMaleImageCount;
begin
  editor_last_male_count := GameCFG.ReadInteger('Editor Settings',
    'Portrait_Import_Male_Last_Count', 0);
end;

procedure SetStartYear;
begin
  GameCFG.WriteInteger('Main', 'GameStartYear', StartYear);
end;

procedure SaveModPath;
begin
  GameCFG.WriteString('Main', 'CurrentMod', modpath);
end;

procedure GetModPath;
begin
  modpath := GameCFG.ReadString('Main', 'CurrentMod', 'base');
end;

procedure SaveCurrentSkin;
begin
  GameCFG.WriteString('Main', 'DefaultSkin', skinname);
end;

procedure GetCurrentSkin;
begin
  skinname := GameCFG.ReadString('Main', 'DefaultSkin', '');
end;

procedure SaveMusicPath;
begin
  GameCFG.WriteString('Main', 'Music Path', musicpath);
end;

procedure GetMusicPath;
begin
  musicpath := GameCFG.ReadString('Main', 'Music Path', '');
end;

procedure GetStartYear;
begin
  StartYear := GameCFG.ReadInteger('Main', 'GameStartYear', 1995);
end;

begin
  gamepath := extractfiledir(ParamStr(0));
   FormatSettings.DecimalSeparator:='.';
end.
