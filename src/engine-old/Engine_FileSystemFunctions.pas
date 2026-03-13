unit Engine_FileSystemFunctions;

interface

uses
  System.Classes, Vcl.Imaging.JPEG, Vcl.Graphics, Vcl.ExtCtrls, Vcl.Controls,
  Vcl.Imaging.pngimage, System.SysUtils, vfsengine, Xml.XMLDoc;

type
  filesystem_gfx_rec = record
    handle: file;
    vfsrec: vfs_header_rec;
  end;


var
  GlobalEquipment: vfs_header_rec;
  GlobalGFX:       vfs_header_rec;
  Photos:          vfs_header_rec;
  ModGFX:          array of filesystem_gfx_rec;
  Modgfxcnt:       integer;
  GlobalXML:       vfs_header_rec;
  photosh, modgfxh, gfxh, xmlh, eqh: file;
  //alphamap:        TBitmap32;

procedure InitGFXLoader(var SplashGFX: vfs_header_rec);
procedure DeInitGFXLoader;
procedure GetImageFromDatabase(filename: string; src: TPicture);
function GetImageFromDatabaseAsString(filename: string): string;
procedure DeInitXMLLoader;
procedure InitXMLLoader;
procedure LoadXMLFromDatabase(filename: string; var xmldoc: TXMLDocument);
procedure GetImageFromDatabaseIMG32(filename: string; src: TPicture;
  srcImage: TImage); overload;
procedure InitModGFX;
procedure DeInitModGFX;
function GetImageFromDatabaseToWebServer(filename: string): string;
function get_vfs_mod_file(const filename: string;
  var entry_storage: vfs_file_entry): boolean;
function vfs_mod_file_exists(const filename: string): boolean;
procedure LoadImageFromVFS(const filename: string; dest: TPicture);

implementation

uses GameEngineConfig, gamestructures;

procedure DeInitModGFX;
var
  g: integer;
begin
  for g := 0 to Modgfxcnt - 1 do
  begin
    vfs_cleanup(ModGFX[g].vfsrec, gamepath + '\data\Temp');
    closevfshandle(modgfx[g].handle);
  end;
end;

function get_vfs_mod_file(const filename: string;
  var entry_storage: vfs_file_entry): boolean;
var
  z, t: integer;

begin
  Result := False;
  for z := 0 to Modgfxcnt - 1 do
  begin
    for t := 0 to modgfx[z].vfsrec.numfiles - 1 do
    begin
      if lowercase(filename) = lowercase(modgfx[z].vfsrec.files[t].filename) then
      begin
        Result := True;
        entry_storage := modgfx[z].vfsrec.files[t]^;
        exit;
      end;
    end;
  end;

end;

function vfs_mod_file_exists(const filename: string): boolean;
var
  z, t: integer;

begin
  Result := False;
  for z := 0 to Modgfxcnt - 1 do
  begin
    for t := 0 to modgfx[z].vfsrec.numfiles - 1 do
    begin
      if lowercase(filename) = lowercase(modgfx[z].vfsrec.files[t].filename) then
      begin
        Result := True;
        exit;
      end;
    end;
  end;

  if (Result=false) and (FileExists(gamepath+'\Data\Mods\'+filename)) then
  begin
    Debug('Local file exists in '+gamepath+'\Data\Mods\'+filename);
    result:=True;
    Exit;
  end;

end;


procedure DeInitGFXLoader;
var
  g: integer;
begin
  closevfshandle(photosh);
  closevfshandle(gfxh);
  vfs_cleanup(GlobalGFX, gamepath + '\data\Temp');
  vfs_cleanup(Photos, gamepath + '\data\Temp');
end;

procedure DeInitXMLLoader;
begin
  closevfshandle(xmlh);
  vfs_cleanup(GlobalXML, gamepath + '\data\Temp');
end;

procedure LoadXMLFromDatabase(filename: string; var xmldoc: TXMLDocument);
var
  Stream: TMemoryStream;
begin
  Stream := TMemoryStream.Create;
  try
    open_from_vfs_to_stream(xmlh, GlobalXML, filename, Stream);
    Stream.Position := 0;
    xmldoc.LoadFromStream(Stream);
  finally
    Stream.Free;
  end;
end;

procedure InitXMLLoader;
begin
  if fileexists(gamepath + '\Data\GlobalXML.packfile') then
    openvfspackfile(xmlh, GlobalXML, gamepath + '\Data\GlobalXML.packfile');
end;

procedure InitModGFX;
var
  t: integer;
  i: integer;
  dirlist: TStrings;
  // Parse through mod folders and load all mod gfx to the filesystem
begin
  modgfxcnt := 0;
  debug('Init GFX()');
  chdir(gamepath + '\Data\Mods');
  dirlist := TStringList.Create;
  //advbuildfilelist('*.', faDirectory, dirlist, amAny, []);
  for I := 0 to dirlist.Count - 1 do
  begin
    if (dirlist[i] <> '.') and (dirlist[i] <> '..') then
    begin
      if fileexists(gamepath + '\Data\Mods\' + dirlist[i] + '\gfx_' +
        dirlist[i] + '.packfile') then
      begin
        setlength(ModGFX, Modgfxcnt + 1);
        openvfspackfile(ModGFX[modgfxcnt].handle, ModGFX[modgfxcnt].vfsrec,
          gamepath + '\Data\Mods\' + dirlist[i] + '\gfx_' + dirlist[i] + '.packfile');
        Inc(modgfxcnt);
      end;

    end;

  end;
  chdir(gamepath);
  dirlist.Free;
end;

procedure InitGFXLoader(var SplashGFX: vfs_header_rec);
begin
  debug('GFX INIT!');
  if fileexists(gamepath + '\Data\ArtistPhotosResource.packfile') then
  begin
    openvfspackfile(photosh, Photos, gamepath + '\Data\ArtistPhotosResource.packfile');
  end;

  if fileexists(gamepath + '\Data\GlobalGFX.packfile') then
  begin
    openvfspackfile(gfxh, globalgfx, gamepath + '\Data\GlobalGFX.packfile');
    SplashGFX := GlobalGFX;
  end
  else
    debug('PROBLEM! Cannot find GlobalGFX??? ' + getcurrentdir);

end;

function GetImageFromDatabaseToWebServer(filename: string): string;
var
  z, fileindex: integer;
begin
  debug('GetImage ' + filename);
  // check if cached:
  Result := '';
  if fileexists(webserver_imagepath+'\' +
    extractfilename(filename)) = False then
  begin

    for z := 0 to modgfxcnt - 1 do
    begin
      fileindex := vfs_get_file_index(ModGFX[z].vfsrec, filename);
      if fileindex <> -1 then
      begin
        open_from_vfs(ModGFX[z].handle, modgfx[z].vfsrec, filename, True,
          webserver_imagepath+'\');
        break;
      end;
    end;

    if fileindex = -1 then
    begin
      fileindex := vfs_get_file_index(photos, filename);
      if fileindex <> -1 then
      begin
        open_from_vfs(photosh, Photos, filename, True, webserver_imagepath+'\');
      end;

    end;


    if fileindex = -1 then
    begin

      fileindex := vfs_get_file_index(GlobalGFX, filename);
      if fileindex <> -1 then
      begin
        open_from_vfs(gfxh, globalgfx, filename, True, webserver_imagepath+'\');

      end;

    end;
    if fileindex <> -1 then
      Result := 'http://localhost/Images/' + extractfilename(filename)
    else
    begin
      debug('vfs_engine_error: unable to locate file ' + filename);
      Result := 'ERROR';
    end;
  end
  else
  begin
    Result := 'http://localhost/Images/' + extractfilename(filename);
  end;




  // debug('result=' + Result);
end;



function GetImageFromDatabaseAsString(filename: string): string;
var
  z, fileindex: integer;
begin
  //debug('GetImage ' + filename);
  // check if cached:
  Result := '';
  if fileexists(gamepath + '\data\Temp\' + extractfilename(filename)) = False then
  begin

    for z := 0 to modgfxcnt - 1 do
    begin
      fileindex := vfs_get_file_index(ModGFX[z].vfsrec, filename);
      if fileindex <> -1 then
      begin
        open_from_vfs(ModGFX[z].handle, modgfx[z].vfsrec, filename, True,
          gamepath + '\data\Temp\');
        break;
      end;
    end;

    if fileindex = -1 then
    begin
      fileindex := vfs_get_file_index(photos, filename);

      if fileindex <> -1 then
      begin
        open_from_vfs(photosh, Photos, filename, True, gamepath + '\data\Temp\');
      end;

    end;


    if fileindex = -1 then
    begin

      fileindex := vfs_get_file_index(GlobalGFX, filename);
      if fileindex <> -1 then
      begin
        open_from_vfs(gfxh, globalgfx, filename, True, gamepath + '\data\Temp\');

      end else
      if FileExists(gamepath+'\Data\Mods\'+modpath+'\'+filename) then
      begin
        Debug('Found local file!');
        Result:=gamepath+'\Data\Mods\'+modpath+'\'+filename;
        exit;
      end else
      debug('vfs_engine_error: unable to locate file ' + filename);

    end;
    if fileindex <> -1 then
      Result := gamepath + '\data\Temp\' + extractfilename(filename)
    else
      Result := 'ERROR';
  end
  else
  begin
    Result := gamepath + '\data\Temp\' + extractfilename(filename);
  end;




  // debug('result=' + Result);
end;



procedure GetImageFromDatabaseIMG32(filename: string; src: TPicture;
  srcImage: TImage); overload;
var
  alphamapused, filewasfound: boolean;
  z, fileindex: integer;
begin
if (fileexists(gamepath + '\data\Temp\' + extractfilename(filename)) = false)  then
begin
  filewasfound := False;
  debug('GetImage32 ' + filename);
  for z := 0 to modgfxcnt - 1 do
  begin
    //  debug('Trying ' + modgfx[z].vfsrec.packfilename);
    fileindex := vfs_get_file_index(ModGFX[z].vfsrec, filename);
    if fileindex <> -1 then
    begin
      open_from_vfs(ModGFX[z].handle, modgfx[z].vfsrec, filename, True,
        gamepath + '\data\Temp\');
      //   debug('Found ' + extractfilename(filename) + ' from ' + modgfx[z].vfsrec.packfilename);
      filewasfound := True;
      break;
    end;

  end;

  if filewasfound = False then
  begin
    //  debug('Trying ' + GlobalGFX.packfilename);
    fileindex := vfs_get_file_index(GlobalGFX, filename);
    if fileindex <> -1 then
      open_from_vfs(gfxh, globalgfx, filename, True, gamepath + '\data\Temp\');

    if fileindex = -1 then
    begin
      //  debug('Trying ' + Photos.packfilename);
      fileindex := vfs_get_file_index(Photos, filename);
      if fileindex <> -1 then
      begin
        open_from_vfs(photosh, Photos, filename, True, gamepath + '\data\Temp\');
      end;

    end;



    if fileindex = -1 then

      debug('vfs_engine_error: unable to locate file ' + filename +
        ' fileindex returned ' + IntToStr(fileindex));

  end;
end;
end;

procedure GetImageFromDatabase(filename: string; src: TPicture);
var
  z, fileindex: integer;
begin
  debug('GetImage ' + filename);
  fileindex := -1;
  for z := 0 to modgfxcnt - 1 do
  begin
    // debug('Trying ' + modgfx[z].vfsrec.packfilename);
    fileindex := vfs_get_file_index(ModGFX[z].vfsrec, filename);
    if fileindex <> -1 then
    begin
      open_from_vfs(ModGFX[z].handle, modgfx[z].vfsrec, filename, True,
        gamepath + '\data\Temp\');
      break;
    end;

  end;

  if fileindex = -1 then
  begin

    fileindex := vfs_get_file_index(Photos, filename);
    if fileindex <> -1 then
      open_from_vfs(photosh, Photos, filename, True, gamepath + '\data\Temp\');

    if fileindex = -1 then
    begin
      fileindex := vfs_get_file_index(GlobalGFX, filename);
      if fileindex <> -1 then
        open_from_vfs(gfxh, globalgfx, filename, True, gamepath + '\data\Temp\')
      else
        debug('VITTU ERROR PASKA');
    end;

  end;
  //debug('file index = ' + IntToStr(fileindex));
  // debug('out of loop');
  //  open_from_vfs(gfxh, globalgfx, filename, True, gamepath + '\data\Temp\');
  if fileexists(gamepath + '\data\Temp\' + extractfilename(filename)) then
    src.LoadFromFile(gamepath + '\data\Temp\' + extractfilename(filename))
  else
  if fileexists(gamepath + '\data\Mods\'+modpath+'\'+filename) then
  begin
    Debug('GetImage -- Filesystem Local data '+gamepath + '\data\Mods\'+modpath+'\'+filename);
    src.LoadFromFile(gamepath + '\data\Mods\'+modpath+'\'+filename);


  end else

  begin
    src.Assign(nil);
    debug('ERROR: Invalid file link "' + filename + '"');
  end;
end;




procedure LoadImageFromVFS(const filename: string; dest: TPicture);
var
  z, fileindex: integer;
  stream: TMemoryStream;
  found: boolean;
begin
  found := false;
  stream := TMemoryStream.Create;
  try
    // Search in ModGFX packfiles first
    for z := 0 to modgfxcnt - 1 do
    begin
      fileindex := vfs_get_file_index(ModGFX[z].vfsrec, filename);
      if fileindex <> -1 then
      begin
        open_from_vfs_to_stream(ModGFX[z].handle, modgfx[z].vfsrec, filename,
          stream);
        found := true;
        break;
      end;
    end;

    // If not found, search in Photos packfile
    if not found then
    begin
      fileindex := vfs_get_file_index(Photos, filename);
      if fileindex <> -1 then
      begin
        open_from_vfs_to_stream(photosh, Photos, filename, stream);
        found := true;
      end;
    end;

    // If still not found, search in GlobalGFX packfile
    if not found then
    begin
      fileindex := vfs_get_file_index(GlobalGFX, filename);
      if fileindex <> -1 then
        open_from_vfs_to_stream(gfxh, globalgfx, filename, stream);
    end;

    // Load the image from the stream if the file was found
    if stream.Size > 0 then
    begin
      stream.Position := 0;
      dest.LoadFromStream(stream);
    end
    else
    begin
      dest.Assign(nil);
      debug('ERROR: Invalid file link "' + filename + '"');
    end;
  finally
    stream.Free;
  end;
end;

end.
