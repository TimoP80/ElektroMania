program RebuildWebSiteIndex;

{$APPTYPE CONSOLE}

{$R *.res}

uses
  ConfigScript,
  System.SysUtils;

begin
  try
    { TODO -oUser -cConsole Main : Insert code here }
  except
    on E: Exception do
      Writeln(E.ClassName, ': ', E.Message);
  end;
end.
