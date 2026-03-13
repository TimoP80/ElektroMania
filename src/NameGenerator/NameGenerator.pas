unit NameGenerator;

interface

uses
  System.Classes, VCL.Forms, System.SysUtils,
  FileIOFunctions,
  VCL.Dialogs;

type
  namegroup = record
    lang_id:    ansistring;
    gender:     ansistring;
    group_type: ansistring;
    names:      array [0..55000] of ansistring;
    namecnt:    integer;
  end;

var
  namegroups: array [0..80] of ^namegroup;
  namegrpcnt: integer;
  f:          file;

procedure CompileData;
procedure LoadData;
function GenerateFirstName(gender: string; langid: string): string;
function GenerateLastName(gender: string; langid: string): string;
function GenerateRandomName: string;
 function GetRandomLastNameID: string;
 function GetRandomFirstNameID: string;
implementation

uses
  gamestructures, gameengineconfig, infoprev, NameGenDataBase,

function Get_NameGroupIndex(GroupType: string; Gender: string; LangID: string): integer;
var
  t: integer;
begin
  Result := -1;
  for t := 0 to namegrpcnt - 1 do
  begin
    if (grouptype = namegroups[t].group_type) and
      (Gender = namegroups[t].gender) and (LangID = namegroups[t].lang_id) then
    begin
      Result := T;
      exit;
    end;
  end;
end;

(*

  This function is used for generating a first name of with the specified LangID

*)
function GenerateFirstName(gender: string; langid: string): string;
var
  x: integer;
  name_ind: integer;
  num_names: integer;
begin

  x := Get_NameGroupIndex('first_names', gender, langid);
  if x = -1 then
  begin
    Result := 'NAMEGEN ERROR';
    exit;
  end;
  num_names := namegroups[x].namecnt;
  name_ind := random(num_names);
  Result := namegroups[x].names[name_ind];
end;

function GetRandomLastNameID: string;
var
  list: TStrings;
  i: integer;
begin
  list := TStringList.Create;
  for I := 0 to namegrpcnt - 1 do
  begin
    if namegroups[i].group_type = 'last_names' then
      list.add(namegroups[i].lang_id);
  end;

  Result := list[random(list.Count)];
end;

function GetRandomFirstNameID: string;
var
  list: TStrings;
  i: integer;
begin
  list := TStringList.Create;
  for I := 0 to namegrpcnt - 1 do
  begin
    if namegroups[i].group_type = 'first_names' then
      list.add(namegroups[i].lang_id);
  end;

  Result := list[random(list.Count)];
end;

function GenerateLastName(gender: string; langid: string): string;
var
  x: integer;
  name_ind: integer;
  num_names: integer;
begin
  x := Get_NameGroupIndex('last_names', '', langid);
  if x = -1 then
  begin
    Result := 'NAMEGEN ERROR';
    exit;
  end;
  num_names := namegroups[x].namecnt;
  name_ind := random(num_names);
  Result := namegroups[x].names[name_ind];
end;

function GenerateRandomName: string;
var
  langid: string;
  lastnameid: string;
  gender: string;
  u: integer;
begin
  u := random(2);
  if u = 0 then
    gender := 'female'
  else
  if u = 1 then
    gender := 'male';

  langid := getrandomfirstnameid;
  lastnameid := getrandomlastnameid;

  Result := GenerateFirstName(gender, langid) + ' ' + generatelastname('', lastnameid);

end;



procedure LoadData;
var
  s, t: integer;
begin
  if fileexists(gamepath + '\data\Mods\' + modpath + '\textdata\namegen.dat') =
    False then
  begin
    debug('ERROR can''t load name database because it''s missing!');
    namegrpcnt := 0;

    exit;
  end;

  assignfile(f, gamepath + '\data\Mods\' + modpath + '\textdata\namegen.dat');
  reset(f, 1);
  ReadHeader(f, 'ElektroMania - NameGen Data');
  namegrpcnt := 0;
  blockread(f, namegrpcnt, 4);
  for s := 0 to namegrpcnt - 1 do
  begin
    new(namegroups[s]);
    readstring(f, namegroups[s].lang_id);
    readstring(f, namegroups[s].gender);
    readstring(f, namegroups[s].group_type);
    blockread(f, namegroups[s].namecnt, 4);
    for t := 0 to namegroups[s].namecnt - 1 do
    begin
      readstring(f, namegroups[s].names[t]);
    end;
  end;
  closefile(f);

end;

procedure CompileData;
var
  s, t: integer;
begin
  form8.memo1.Lines.add('Compiling name data...');
  assignfile(f, gamepath + '\data\Mods\' + modpath + '\textdata\namegen.dat');
  rewrite(f, 1);
  WriteStringNoLength(f, 'ElektroMania - NameGen Data');
  namegrpcnt := 0;
  for s := 0 to namegen.Count - 1 do
  begin
    application.ProcessMessages;
    //setlength(namegroups, namegrpcnt + 1);
    debug(namegen.Group[s].lang_id + ' ' + namegen.Group[s].gender +
      ' ' + namegen.group[s].type_);
    new(namegroups[namegrpcnt]);
    namegroups[namegrpcnt].lang_id := namegen.Group[s].Lang_id;
    namegroups[namegrpcnt].gender  := namegen.Group[s].Gender;
    namegroups[namegrpcnt].group_type := namegen.Group[s].Type_;
    namegroups[namegrpcnt].namecnt := 0;
    for t := 0 to namegen.group[s].Count - 1 do
    begin
      //setlength(namegroups[s].names, namegroups[s].namecnt + 1);
      namegroups[namegrpcnt].names[t] := namegen.group[s].Data[t];
      Inc(namegroups[namegrpcnt].namecnt);
    end;
    Inc(namegrpcnt);
  end;


  blockwrite(f, namegrpcnt, 4);
  for s := 0 to namegrpcnt - 1 do
  begin
    form8.memo1.Lines.add('Saving grp ' + namegroups[s].lang_id +
      ' ' + namegroups[s].lang_id + ' ' + namegroups[s].gender);
    writestring(f, namegroups[s].lang_id);
    writestring(f, namegroups[s].gender);
    writestring(f, namegroups[s].group_type);
    blockwrite(f, namegroups[s].namecnt, 4);
    for t := 0 to namegroups[s].namecnt - 1 do
    begin
      writestring(f, namegroups[s].names[t]);
    end;
  end;
  // showmessage('Export complete! Filesize: ' + inttostr(filesize(f)));
  form8.memo1.Lines.add('Export complete! Filesize: ' + IntToStr(filesize(f)));
  closefile(f);

end;


end.

