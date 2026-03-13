unit Engine_ReleaseScheduler;

interface

uses System.SysUtils, releaseschedules;

function ReleaseScheduleExists(Name: string): boolean;
function GetReleaseSchedule(Name: string): IXMLScheduleType;

implementation

uses mainform;

function GetReleaseSchedule(Name: string): IXMLScheduleType;
var
  u: integer;
begin
  Result := nil;
  for u := 0 to thereleaseschedules.Count - 1 do
  begin
    if thereleaseschedules.Schedule[u].Label_ = Name then
    begin
      Result := thereleaseschedules.Schedule[u];
      exit;
    end;
  end;
end;

function ReleaseScheduleExists(Name: string): boolean;
var
  u: integer;
begin
  Result := False;
  for u := 0 to thereleaseschedules.Count - 1 do
  begin
    if thereleaseschedules.Schedule[u].Label_ = Name then
    begin
      Result := True;
      exit;
    end;
  end;
end;

end.
 