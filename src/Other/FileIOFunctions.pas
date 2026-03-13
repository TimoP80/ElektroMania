unit FileIOFunctions;

interface

uses
    VCL.Dialogs,
    SysUtils;

procedure WriteStringNoLength(var f: file; Data: ansistring);
procedure WriteString(var f: file; Data: ansistring);
procedure ReadHeader(var f: file; Data: ansistring);
procedure ReadString(var f: file; var Data: ansistring);
procedure ReadStringWithLength(var f: file; len: integer; var Data: ansistring);
procedure WriteStringUnicode(var f: file; Data: String);
procedure ReadStringUnicode(var f: file; var Data: UnicodeString);

implementation

procedure WriteString(var f: file; Data: ansistring);
var
    t, len: integer;
    s: ansichar;
begin
    len := length(Data);
    BlockWrite(f, len, 4);
    for t := 1 to len do
        begin
        s := Data[t];
        BlockWrite(f, s, 1);
        end;
end;

procedure WriteStringUnicode(var f: file; Data: String);
var
    t, len: integer;
    wc: Char;
begin
    len := length(Data);
    BlockWrite(f, len, 4);  // Write length of the string (in characters)
    for t := 1 to len do
    begin
        wc := Data[t];
        BlockWrite(f, wc, SizeOf(Char));  // Write each character as WideChar (2 bytes per character)
    end;
end;

procedure ReadHeader(var f: file; Data: ansistring);
var
    t: integer;
    temp: ansistring;
    len: integer;
var
    s: ansichar;
begin
    temp := '';

    for t := 1 to length(Data) do
        begin
          BlockRead(f, s, 1);
        temp := temp + s;
        end;
    if temp <> Data then
        begin
        showmessage('Warning: Header mismatch! expected="' + Data + '"');
        end;

end;

procedure ReadStringWithLength(var f: file; len: integer; var Data: ansistring);
var
    t: integer;
    s: ansichar;
begin
    Data := '';
    for t := 1 to len do
        begin
        BlockRead(f, s, 1);
        Data := Data + s;
        end;
end;

procedure ReadStringUnicode(var f: file; var Data: UnicodeString);
var
    t, len: integer;
    wc: WideChar;
    chars: array [0..32768] of WideChar;
begin
    Data := '';
    BlockRead(f, len, 4); // Read the string length

    if len > 0 then
    begin
        BlockRead(f, chars, len * SizeOf(WideChar)); // Read the UTF-16 characters
        SetString(Data, chars, len); // Convert to UnicodeString
    end;
end;

// Note: if a string is too long it may cause
// read beyond end of file so adjust this as needed
//
// In worldevents.dat, some strings were too long for the 4096 char buffer

procedure ReadString(var f: file; var Data: ansistring);
var
    t: integer;
    len: integer;

    s: char;
    chars: array [0..32768] of ansichar;
begin
    Data := '';
    BlockRead(f, len, 4);

    chars:='';
        BlockRead(f, chars, len);
    Data := chars;

end;

procedure WriteStringNoLength(var f: file; Data: ansistring);
var
    t, len: integer;
    s: ansichar;
begin
    len := length(Data);
//  BlockWrite(f, len, 4);
    for t := 1 to len do
        begin
        s := Data[t];
        BlockWrite(f, s, 1);
        end;
end;

end.

