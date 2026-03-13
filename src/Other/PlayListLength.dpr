program PlayListLength;

{$APPTYPE CONSOLE}

uses
  Soundlib,gamestructures,
  SysUtils;

var
total: int64;
  t: integer;
begin
  InitPlayList(getcurrentdir, False);
  writeln(numplaylistentries, ' entries in playlist.');
  total:=0;
  for t:=0 to numplaylistentries-1 do
begin
writeln('playlist entry: '+playlistdata[t].artist+' - '+playlistdata[t].title,' length: ',formatduration(playlistdata[t].duration));
  inc(total, playlistdata[t].duration);
end;
writeln('Total duration: ',formatduration(total));
  { TODO -oUser -cConsole Main : Insert code here }
end.
