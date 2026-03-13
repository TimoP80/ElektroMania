program TestVFS;

{$APPTYPE CONSOLE}

uses
  System.SysUtils,
  System.Classes,
  Winapi.Windows;

var
  F: THandle;
  Sig: array[0..3] of AnsiChar;
  NumFiles, OffsetToFiles: Integer;
  BytesRead: DWORD;
  Len: Integer;
  Creator, PackDesc, PackName: AnsiString;
  Timestamp: TDateTime;
  
function ReadString(Handle: THandle; out Str: AnsiString): Boolean;
var
  Len: Integer;
  BytesRead: DWORD;
begin
  Result := False;
  if not ReadFile(Handle, Len, SizeOf(Integer), BytesRead, nil) or (BytesRead <> SizeOf(Integer)) then
  begin
    WriteLn('Failed to read string length');
    Exit;
  end;
  WriteLn('String length: ', Len);
  SetLength(Str, Len);
  if Len > 0 then
  begin
    if not ReadFile(Handle, Str[1], Len, BytesRead, nil) or (BytesRead <> DWORD(Len)) then
    begin
      WriteLn('Failed to read string data');
      Exit;
    end;
  end;
  Result := True;
end;

begin
  WriteLn('Testing VFS file structure...');
  WriteLn;
  
  F := CreateFile('..\..\Data\GlobalGFX.packfile', GENERIC_READ, FILE_SHARE_READ,
    nil, OPEN_EXISTING, FILE_ATTRIBUTE_NORMAL, 0);
    
  if F = INVALID_HANDLE_VALUE then
  begin
    WriteLn('ERROR: Cannot open file! Error: ', GetLastError);
    ReadLn;
    Exit;
  end;
  
  try
    // Read signature
    if not ReadFile(F, Sig, 4, BytesRead, nil) or (BytesRead <> 4) then
    begin
      WriteLn('ERROR: Failed to read signature');
      ReadLn;
      Exit;
    end;
    WriteLn('Signature: ', Sig[0], Sig[1], Sig[2], Sig[3]);
    
    // Read number of files
    if not ReadFile(F, NumFiles, SizeOf(Integer), BytesRead, nil) then
    begin
      WriteLn('ERROR: Failed to read number of files');
      ReadLn;
      Exit;
    end;
    WriteLn('Number of files: ', NumFiles);
    
    // Read offset to files
    if not ReadFile(F, OffsetToFiles, SizeOf(Integer), BytesRead, nil) then
    begin
      WriteLn('ERROR: Failed to read offset to files');
      ReadLn;
      Exit;
    end;
    WriteLn('Offset to files: ', OffsetToFiles);
    
    // Read creator
    WriteLn('Reading creator string...');
    if not ReadString(F, Creator) then
    begin
      WriteLn('ERROR: Failed to read creator');
      ReadLn;
      Exit;
    end;
    WriteLn('Creator: ', string(Creator));
    
    // Read pack description
    WriteLn('Reading pack description...');
    if not ReadString(F, PackDesc) then
    begin
      WriteLn('ERROR: Failed to read pack description');
      ReadLn;
      Exit;
    end;
    WriteLn('Pack description: ', string(PackDesc));
    
    // Read pack filename
    WriteLn('Reading pack filename...');
    if not ReadString(F, PackName) then
    begin
      WriteLn('ERROR: Failed to read pack filename');
      ReadLn;
      Exit;
    end;
    WriteLn('Pack filename: ', string(PackName));
    
    // Read timestamp
    if not ReadFile(F, Timestamp, SizeOf(TDateTime), BytesRead, nil) then
    begin
      WriteLn('ERROR: Failed to read timestamp');
      ReadLn;
      Exit;
    end;
    WriteLn('Timestamp: ', DateTimeToStr(Timestamp));
    
    WriteLn;
    WriteLn('SUCCESS! VFS header read correctly.');
    
  finally
    CloseHandle(F);
  end;
  
  WriteLn;
  WriteLn('Press Enter to exit...');
  ReadLn;
end.

