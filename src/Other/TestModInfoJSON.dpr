program TestModInfoJSON;

{$APPTYPE CONSOLE}

uses
  System.SysUtils,
  ModInfoJSON in 'ModInfoJSON.pas';

var
  ModInfo: IModInfoDB;
  JSONPath: string;

begin
  try
    Writeln('Testing ModInfoJSON unit...');
    Writeln;
    
    // Test 1: Load base mod
    Writeln('Test 1: Loading base mod ModInfo.json');
    JSONPath := '..\..\Data\Mods\base\ModInfo.json';
    ModInfo := LoadModInfoDB(JSONPath);
    Writeln('  Title: ', ModInfo.Title);
    Writeln('  Author: ', ModInfo.Author);
    Writeln('  ModPic: ', ModInfo.ModPic);
    Writeln('  Description: ', Copy(ModInfo.Description, 1, 50), '...');
    Writeln('  SUCCESS!');
    Writeln;
    
    // Test 2: Load example mod
    Writeln('Test 2: Loading examplemod ModInfo.json');
    JSONPath := '..\..\Data\Mods\examplemod\ModInfo.json';
    ModInfo := LoadModInfoDB(JSONPath);
    Writeln('  Title: ', ModInfo.Title);
    Writeln('  Author: ', ModInfo.Author);
    Writeln('  ModPic: ', ModInfo.ModPic);
    Writeln('  Description: ', Copy(ModInfo.Description, 1, 50), '...');
    Writeln('  SUCCESS!');
    Writeln;
    
    // Test 3: Create new and save
    Writeln('Test 3: Creating new ModInfo and saving');
    ModInfo := NewModInfoDB;
    ModInfo.Title := 'Test Mod';
    ModInfo.Author := 'Test Author';
    ModInfo.ModPic := 'test.jpg';
    ModInfo.Description := 'This is a test mod created by the JSON conversion system.';
    
    JSONPath := '..\..\Data\Mods\TestMod_temp.json';
    ModInfo.SaveToFile(JSONPath);
    Writeln('  Saved to: ', JSONPath);
    Writeln('  SUCCESS!');
    Writeln;
    
    // Test 4: Reload saved file
    Writeln('Test 4: Reloading saved file');
    ModInfo := LoadModInfoDB(JSONPath);
    Writeln('  Title: ', ModInfo.Title);
    Writeln('  Author: ', ModInfo.Author);
    Writeln('  SUCCESS!');
    Writeln;
    
    Writeln('All tests passed!');
    Writeln('Press Enter to exit...');
    Readln;
    
  except
    on E: Exception do
    begin
      Writeln('ERROR: ', E.ClassName, ': ', E.Message);
      Writeln('Press Enter to exit...');
      Readln;
    end;
  end;
end.

