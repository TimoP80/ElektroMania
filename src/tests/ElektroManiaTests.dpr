program ElektroManiaTests;

{$IFNDEF TESTINSIGHT}
{$APPTYPE CONSOLE}
{$ENDIF}
{$STRONGLINKTYPES ON}
uses
  System.SysUtils,
  {$IFDEF TESTINSIGHT}
  TestInsight.DUnitX,
  {$ENDIF}
  DUnitX.Loggers.Console,
  DUnitX.Loggers.Xml.NUnit,
  DUnitX.TestFramework,
  TestGameEventManager in 'TestGameEventManager.pas',
  TestMailSystem in 'TestMailSystem.pas',
  countries in '..\Main\countries.pas',
  NameGenerator in '..\NameGenerator\NameGenerator.pas',
  NameGenDatabase in '..\Other\NameGenDatabase.pas',
  FileIOFunctions in '..\Other\FileIOFunctions.pas',
  CompilationNames in '..\Compilation\CompilationNames.pas',
  TextDBMapping in '..\Other\TextDBMapping.pas',
  hardwareequipment in '..\Other\HardwareEquipment.pas',
  SoftwareEquipment in '..\Other\SoftwareEquipment.pas',
  ReleaseGeneratorStructures in '..\Other\ReleaseGeneratorStructures.pas',
  ProgressBar in '..\Other\ProgressBar.pas',
  SampleLibraries in '..\Other\SampleLibraries.pas',
  Engine_FileSystemFunctions in '..\Engine\Engine_FileSystemFunctions.pas',
  vfsengine in '..\Engine\vfsengine.pas',
  md5 in '..\MD5\MD5.pas',
  GameEngineConfig in '..\Game\GameEngineConfig.pas',
  equipmentcategories in '..\Other\EquipmentCategories.pas',
  uHashedStringList in '..\Other\uHashedStringList.pas',
  MusicReleaseTypes in '..\Other\MusicReleaseTypes.pas',
  helptext in '..\Other\HelpText.pas',
  strutils_ in '..\Other\strutils_.pas',
  songnames in '..\SongNames\songnames.pas',
  SongGeneratorDatabase in '..\Other\SongGeneratorDatabase.pas',
  genres in '..\Genres\Genres.pas',
  GameStructures in '..\Game\GameStructures.pas',
  PredefinedReleases in '..\Other\PredefinedReleases.pas',
  PredefinedLivesets in '..\Other\PredefinedLivesets.pas',
  RecordLabels in '..\Other\RecordLabels.pas',
  releaseSchedules in '..\Other\ReleaseSchedules.pas',
  Radioshows in '..\Other\RadioShows.pas',
  OllamaLib in '..\Other\OllamaLib.pas',
  MusicStores in '..\Other\MusicStores.pas',
  MusicSceneDB in '..\Other\MusicSceneDB.pas',
  artistpool_predefined in '..\Artist\artistpool_predefined.pas',
  ArtistRoles in '..\Artist\ArtistRoles.pas',
  artistnames_random in '..\Artist\artistnames_random.pas',
  predefined_songs in '..\Other\predefined_songs.pas',
  GamePlayerEmail in '..\Game\GamePlayerEmail.pas',
  PlayerDiary in '..\Other\PlayerDiary.pas',
  SceneGroups in '..\Other\SceneGroups.pas',
  Engine.Simulation.Events in '..\Engine\Simulation\Engine.Simulation.Events.pas',
  Engine.Simulation.Interfaces in '..\Engine\Simulation\Engine.Simulation.Interfaces.pas',
  Engine.Simulation.Mail in '..\Engine\Simulation\Engine.Simulation.Mail.pas',
  Engine.Simulation.Core in '..\Engine\Simulation\Engine.Simulation.Core.pas',
  Game.GlobalData in '..\Game\Game.GlobalData.pas';

var
  runner : ITestRunner;
  results : IRunResults;
  logger : ITestLogger;
  nunitLogger : ITestLogger;
begin
{$IFDEF TESTINSIGHT}
  TestInsight.DUnitX.RunRegisteredTests;
  exit;
{$ENDIF}
  try
    //Check command line options, will exit if invalid
    if TDUnitX.CheckCommandLine then
      Exit;

    runner := TDUnitX.CreateRunner;
    //Tell the runner to use RTTI to find Fixtures
    runner.UseRTTI := True;
    //tell the runner how we will log things
    //Log to the console window
    logger := TDUnitXConsoleLogger.Create(true);
    runner.AddLogger(logger);
    //Generate an NUnit compatible XML File
    nunitLogger := TDUnitXXMLNUnitFileLogger.Create(TDUnitX.Options.XMLOutputFile);
    runner.AddLogger(nunitLogger);

    //Run tests
    results := runner.Execute;
    if not results.AllPassed then
      System.ExitCode := EXIT_ERRORS;

    {$IFNDEF CI}
    //We don't want this happening when running under CI.
    if TDUnitX.Options.ExitBehavior = TDUnitXExitBehavior.Pause then
    begin
      System.Write('Done.. press <Enter> key to quit.');
      System.Readln;
    end;
    {$ENDIF}
  except
    on E: Exception do
      System.Writeln(E.ClassName, ': ', E.Message);
  end;
end.
