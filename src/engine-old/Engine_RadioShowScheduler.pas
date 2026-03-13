unit Engine_RadioShowScheduler;

interface

uses System.SysUtils, radioshows;

function GetRadioShowList(name: string): IXMLRadioShowListType;
function RadioShowListExists(name: string): boolean;

implementation
uses mainform;

function GetRadioShowList(name: string): IXMLRadioShowListType;
var
  u: integer;
begin
  Result := nil;
  for u := 0 to TheRadioShows.Count - 1 do
  begin
    if TheRadioShows.RadioShowList[u].Artist = name then
    begin
      result := TheRadioShows.RadioShowList[u];
      exit;
    end;
  end;
end;

function RadioShowListExists(name: string): boolean;
var
  u: integer;
begin
  Result := False;
  for u := 0 to TheRadioShows.Count - 1 do
  begin
    if TheRadioShows.RadioShowList[u].Artist = name then
    begin
      result := true;
      exit;
    end;
  end;
end;

end.

