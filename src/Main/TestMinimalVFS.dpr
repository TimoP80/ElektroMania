program TestMinimalVFS;

{$APPTYPE CONSOLE}

uses
  System.SysUtils,
  System.Classes,
  System.Math,
  MinimalVFS in 'MinimalVFS.pas';

var
  Header: TMinimalVFSHeader;
  ErrorLog: TStringList;
  i: Integer;
  
begin
  WriteLn('Testing MinimalVFS...');
  WriteLn;
  
  ErrorLog := TStringList.Create;
  try
    if OpenVFSPackfile('..\..\Data\GlobalGFX.packfile', Header, ErrorLog) then
    begin
      WriteLn('SUCCESS! VFS opened.');
      WriteLn('Number of files: ', Header.NumFiles);
      WriteLn('Offset to files: ', Header.OffsetToFiles);
      WriteLn;
      WriteLn('First 10 files:');
      for i := 0 to Min(9, Header.NumFiles - 1) do
      begin
        WriteLn('  ', i + 1, '. ', Header.Files[i].FileName, 
                ' (', Header.Files[i].UncompressedSize, ' bytes, ',
                'compressed: ', Header.Files[i].Compressed, ')');
      end;
      CloseVFSPackfile(Header);
    end
    else
    begin
      WriteLn('FAILED to open VFS!');
      WriteLn;
      WriteLn('Error messages:');
      for i := 0 to ErrorLog.Count - 1 do
        WriteLn('  ', ErrorLog[i]);
    end;
  finally
    ErrorLog.Free;
  end;
  
  WriteLn;
  WriteLn('Press Enter to exit...');
  ReadLn;
end.

