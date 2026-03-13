unit MinimalVFS;

(*
  Minimal VFS Loader - Standalone version with no external dependencies
  This unit provides basic VFS packfile reading without requiring
  GameStructures, GameEngineConfig, or other complex dependencies.
*)

interface

uses
  Winapi.Windows, System.SysUtils, System.Classes, System.ZLib, System.Math;

type
  // Minimal VFS file entry
  TMinimalVFSEntry = record
    FileName: string;
    FileOffset: Integer;
    Compressed: Boolean;
    CompressedSize: Integer;
    UncompressedSize: Integer;
  end;

  // Minimal VFS header
  TMinimalVFSHeader = record
    PackFileName: string;
    FileHandle: THandle;
    Files: array of TMinimalVFSEntry;
    NumFiles: Integer;
    OffsetToFiles: Integer;  // Offset where file data starts
  end;

// Open a VFS packfile
function OpenVFSPackfile(const FileName: string; out Header: TMinimalVFSHeader; ErrorMsg: TStrings = nil): Boolean;

// Close a VFS packfile
procedure CloseVFSPackfile(var Header: TMinimalVFSHeader);

// Extract a file from VFS to a stream
function ExtractFileToStream(const Header: TMinimalVFSHeader; const FileName: string; Stream: TStream): Boolean;

// Find files matching a pattern
procedure FindFilesInVFS(const Header: TMinimalVFSHeader; const Pattern: string; Results: TStrings);

implementation

const
  VFS_SIGNATURE: array[0..3] of AnsiChar = 'VFSP';
  INVALID_SET_FILE_POINTER = DWORD($FFFFFFFF);

function ReadString(Handle: THandle; out Str: AnsiString): Boolean;
var
  Len: Integer;
  BytesRead: DWORD;
begin
  Result := False;
  if not ReadFile(Handle, Len, SizeOf(Integer), BytesRead, nil) or (BytesRead <> SizeOf(Integer)) then
    Exit;
  SetLength(Str, Len);
  if Len > 0 then
  begin
    if not ReadFile(Handle, Str[1], Len, BytesRead, nil) or (BytesRead <> DWORD(Len)) then
      Exit;
  end;
  Result := True;
end;

function ReadStringWithLength(Handle: THandle; Len: Integer; out Str: AnsiString): Boolean;
var
  BytesRead: DWORD;
begin
  Result := False;
  SetLength(Str, Len);
  if Len > 0 then
  begin
    if not ReadFile(Handle, Str[1], Len, BytesRead, nil) or (BytesRead <> DWORD(Len)) then
      Exit;
  end;
  Result := True;
end;

function OpenVFSPackfile(const FileName: string; out Header: TMinimalVFSHeader; ErrorMsg: TStrings = nil): Boolean;
var
  Sig: array[0..3] of AnsiChar;
  BytesRead: DWORD;
  i: Integer;
  FileNameLen: Integer;
  FileNameAnsi: AnsiString;
  Entry: TMinimalVFSEntry;
  TempByte: Byte;
  TempDateTime: TDateTime;
  MD5Dummy: array[0..15] of Byte;
  Creator, PackDesc, PackName: AnsiString;

  procedure LogError(const Msg: string);
  begin
    if Assigned(ErrorMsg) then
      ErrorMsg.Add('ERROR: ' + Msg);
  end;

begin
  Result := False;
  Header.PackFileName := FileName;
  Header.NumFiles := 0;
  Header.OffsetToFiles := 0;
  SetLength(Header.Files, 0);

  // Open file
  Header.FileHandle := CreateFile(PChar(FileName), GENERIC_READ, FILE_SHARE_READ,
    nil, OPEN_EXISTING, FILE_ATTRIBUTE_NORMAL, 0);

  if Header.FileHandle = INVALID_HANDLE_VALUE then
  begin
    LogError('Cannot open file: ' + FileName + ' (Error: ' + IntToStr(GetLastError) + ')');
    Exit;
  end;

  try
    // Read and verify signature (4 bytes)
    if not ReadFile(Header.FileHandle, Sig, 4, BytesRead, nil) or (BytesRead <> 4) then
    begin
      LogError('Failed to read signature');
      Exit;
    end;

    if (Sig[0] <> VFS_SIGNATURE[0]) or (Sig[1] <> VFS_SIGNATURE[1]) or
       (Sig[2] <> VFS_SIGNATURE[2]) or (Sig[3] <> VFS_SIGNATURE[3]) then
    begin
      LogError('Invalid signature: ' + Sig[0] + Sig[1] + Sig[2] + Sig[3]);
      Exit;
    end;

    // Read number of files (4 bytes)
    if not ReadFile(Header.FileHandle, Header.NumFiles, SizeOf(Integer), BytesRead, nil) then
    begin
      LogError('Failed to read number of files');
      Exit;
    end;

    // Read offset to files (4 bytes)
    if not ReadFile(Header.FileHandle, Header.OffsetToFiles, SizeOf(Integer), BytesRead, nil) then
    begin
      LogError('Failed to read offset to files');
      Exit;
    end;

    // Read creator string (length-prefixed)
    if not ReadString(Header.FileHandle, Creator) then
    begin
      LogError('Failed to read creator string');
      Exit;
    end;

    // Read pack description string (length-prefixed)
    if not ReadString(Header.FileHandle, PackDesc) then
    begin
      LogError('Failed to read pack description');
      Exit;
    end;

    // Read pack filename string (length-prefixed)
    if not ReadString(Header.FileHandle, PackName) then
    begin
      LogError('Failed to read pack filename');
      Exit;
    end;

    // Read timestamp (TDateTime = 8 bytes)
    if not ReadFile(Header.FileHandle, TempDateTime, SizeOf(TDateTime), BytesRead, nil) then
    begin
      LogError('Failed to read timestamp');
      Exit;
    end;

    // Allocate array
    SetLength(Header.Files, Header.NumFiles);

    // Read MD5 checksums for all files (16 bytes each)
    for i := 0 to Header.NumFiles - 1 do
    begin
      if not ReadFile(Header.FileHandle, MD5Dummy, 16, BytesRead, nil) then
        Exit;
    end;

    // Read file entries
    for i := 0 to Header.NumFiles - 1 do
    begin
      // Read filename length (4 bytes)
      if not ReadFile(Header.FileHandle, FileNameLen, SizeOf(Integer), BytesRead, nil) then
        Exit;

      // Read filename (variable length)
      if not ReadStringWithLength(Header.FileHandle, FileNameLen, FileNameAnsi) then
        Exit;
      Entry.FileName := string(FileNameAnsi);

      // Read file date (TDateTime = 8 bytes)
      if not ReadFile(Header.FileHandle, TempDateTime, SizeOf(TDateTime), BytesRead, nil) then
        Exit;

      // Read file added date (TDateTime = 8 bytes)
      if not ReadFile(Header.FileHandle, TempDateTime, SizeOf(TDateTime), BytesRead, nil) then
        Exit;

      // Read file offset (4 bytes)
      if not ReadFile(Header.FileHandle, Entry.FileOffset, SizeOf(Integer), BytesRead, nil) then
        Exit;

      // Read compressed flag (1 byte)
      if not ReadFile(Header.FileHandle, TempByte, SizeOf(Byte), BytesRead, nil) then
        Exit;
      Entry.Compressed := TempByte <> 0;

      // Read compressed size (4 bytes)
      if not ReadFile(Header.FileHandle, Entry.CompressedSize, SizeOf(Integer), BytesRead, nil) then
        Exit;

      // Read uncompressed size (4 bytes)
      if not ReadFile(Header.FileHandle, Entry.UncompressedSize, SizeOf(Integer), BytesRead, nil) then
        Exit;

      Header.Files[i] := Entry;
    end;

    Result := True;
  except
    CloseHandle(Header.FileHandle);
    Header.FileHandle := INVALID_HANDLE_VALUE;
    Result := False;
  end;
end;

procedure CloseVFSPackfile(var Header: TMinimalVFSHeader);
begin
  if Header.FileHandle <> INVALID_HANDLE_VALUE then
  begin
    CloseHandle(Header.FileHandle);
    Header.FileHandle := INVALID_HANDLE_VALUE;
  end;
  SetLength(Header.Files, 0);
  Header.NumFiles := 0;
end;

function ExtractFileToStream(const Header: TMinimalVFSHeader; const FileName: string; Stream: TStream): Boolean;
var
  i: Integer;
  Entry: TMinimalVFSEntry;
  Found: Boolean;
  CompressedData: TMemoryStream;
  DecompressStream: TDecompressionStream;
  Buffer: array[0..4095] of Byte;
  BytesRead: DWORD;
  TotalRead: Integer;
begin
  Result := False;
  Found := False;

  // Find the file
  for i := 0 to Header.NumFiles - 1 do
  begin
    if SameText(Header.Files[i].FileName, FileName) then
    begin
      Entry := Header.Files[i];
      Found := True;
      Break;
    end;
  end;

  if not Found then
    Exit;

  // Seek to file position (offset is relative to OffsetToFiles)
  if SetFilePointer(Header.FileHandle, Header.OffsetToFiles + Entry.FileOffset, nil, FILE_BEGIN) = INVALID_SET_FILE_POINTER then
    Exit;

  if Entry.Compressed then
  begin
    // Read compressed data
    CompressedData := TMemoryStream.Create;
    try
      TotalRead := 0;
      while TotalRead < Entry.CompressedSize do
      begin
        if not ReadFile(Header.FileHandle, Buffer, Min(SizeOf(Buffer), Entry.CompressedSize - TotalRead), BytesRead, nil) then
          Exit;
        CompressedData.Write(Buffer, BytesRead);
        Inc(TotalRead, BytesRead);
      end;

      // Decompress
      CompressedData.Position := 0;
      DecompressStream := TDecompressionStream.Create(CompressedData);
      try
        Stream.CopyFrom(DecompressStream, Entry.UncompressedSize);
        Result := True;
      finally
        DecompressStream.Free;
      end;
    finally
      CompressedData.Free;
    end;
  end
  else
  begin
    // Read uncompressed data
    TotalRead := 0;
    while TotalRead < Entry.UncompressedSize do
    begin
      if not ReadFile(Header.FileHandle, Buffer, Min(SizeOf(Buffer), Entry.UncompressedSize - TotalRead), BytesRead, nil) then
        Exit;
      Stream.Write(Buffer, BytesRead);
      Inc(TotalRead, BytesRead);
    end;
    Result := True;
  end;
end;

procedure FindFilesInVFS(const Header: TMinimalVFSHeader; const Pattern: string; Results: TStrings);
var
  i: Integer;
  UpperPattern, UpperFileName: string;
begin
  Results.Clear;
  UpperPattern := UpperCase(Pattern);
  
  for i := 0 to Header.NumFiles - 1 do
  begin
    UpperFileName := UpperCase(Header.Files[i].FileName);
    
    // Simple pattern matching - check if pattern is contained in filename
    if Pos(UpperPattern, UpperFileName) > 0 then
      Results.Add(Header.Files[i].FileName);
  end;
end;

end.

