(*
  ElektroMania - Simple Bare Bones Version
  -----------------------------------------
  
  A minimal version that loads VFS data and displays a splash screen.
  
*)

program ElektroMania_Simple;

uses
  Vcl.Forms,
  Vcl.Dialogs,
  Winapi.Windows,
  System.SysUtils,
  System.Classes,
  GameStructures in '..\Game\GameStructures.pas',
  GameEngineConfig in '..\Game\GameEngineConfig.pas',
  vfsengine in '..\Engine\vfsengine.pas',
  Engine_FileSystemFunctions in '..\Engine\Engine_FileSystemFunctions.pas',
  SplashScreen in '..\Other\SplashScreen.pas' {EM_Splash};

{$R *.res}

var
  GlobalGFX: vfs_header_rec;
  gamepath: string;

begin
  // Initialize logging
  InitLog('ElektroMania_Simple.log');
  debug('-- ElektroMania Simple Start --');
  
  // Set floating point control word
  Set8087CW($133F);
  FormatSettings.DecimalSeparator := '.';
  
  // Initialize VCL application
  Application.Initialize;
  Application.Title := 'ElektroMania - Simple';
  
  // Get game path
  gamepath := extractfiledir(ParamStr(0));
  debug('Game path: ' + gamepath);
  
  // Create temp directory if it doesn't exist
  if not directoryexists(gamepath + '\Data\Temp') then
  begin
    debug('Creating temp folders...');
    mkdir(gamepath + '\Data\Temp');
    debug('Temp folder created.');
  end;
  
  // Initialize configuration
  debug('-- InitConfig --');
  InitConfig;
  
  // Initialize GFX loader and load VFS packfiles
  debug('-- Loading VFS packfiles --');
  try
    initgfxloader(GlobalGFX);
    debug('VFS packfiles loaded successfully.');
  except
    on E: Exception do
    begin
      debug('ERROR loading VFS: ' + E.Message);
      ShowMessage('Failed to load VFS packfiles: ' + E.Message);
      Exit;
    end;
  end;
  
  // Create and show splash screen
  debug('-- Creating Splash Screen --');
  with TEM_Splash.Create(nil) do
  try
    // Display a random splash screen from VFS
    DisplayNewSplash;
    Application.ProcessMessages;
    
    // Show the splash screen
    Show;
    Application.ProcessMessages;
    
    // Update caption
    UpdateCaption('ElektroMania - Simple Version');
    Application.ProcessMessages;
    
    // Keep splash screen visible for a few seconds
    debug('Splash screen displayed. Waiting...');
    Sleep(5000);
    
    // Update caption to show we're done
    UpdateCaption('Initialization complete!');
    Application.ProcessMessages;
    Sleep(2000);
    
  finally
    Free;
  end;
  
  debug('-- ElektroMania Simple End --');
  
  // Cleanup
  DeInitGFXLoader;
  
  ShowMessage('ElektroMania Simple - Initialization Complete!' + #13#10 + 
              'VFS data loaded and splash screen displayed successfully.');
end.

