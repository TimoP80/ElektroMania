unit dbxIOFunctions;

(*

Generic binary data loading functions

Need speeding up by using character arrays

*)

interface

uses
  Windows, zlibex, VCL.Dialogs,
System.SysUtils;

type
  DynChars = array of char;
  iobuffers = array [0..4096] of char;

 var
  numread, numwritten: integer;
  buffercount, lastbuffer: integer;

procedure WriteStringNoLength(var f: file; Data: string);
procedure WriteString(var f: file; Data: unicodestring; compress: boolean = False);
procedure ReadHeader(var f: file; Data: string);
procedure ReadString(var f: file; var Data: unicodestring);
procedure ReadStringWithLength(var f: file; len: integer; var Data: string);
procedure WriteInt (var f: file; theinteger: integer);
procedure ReadInt (var f: file; var theinteger: integer);



var
  charbuffer: DynChars;

implementation

procedure ReadInt (var f: file; var theinteger: integer);
begin
BlockRead(f, theinteger, 4);
end;

procedure WriteBool (var f: file; thebool: boolean);
begin
BlockWrite(f, thebool, 1);
end;

procedure WriteInt (var f: file; theinteger: integer);
begin
BlockWrite(f, theinteger, 4);
end;

procedure StringToCharArray(str: string; var theoutput: DynChars);
var
  len, s: integer;
begin
  len := length(str);
  for s := 1 to len do
  begin
    theoutput[s-1] := str[s];
  end;
end;

procedure WriteString(var f: file; Data: unicodestring; compress: boolean = False);
var
  compressed: boolean;
  temp: string;
  utf: utf8string;
  t, len: integer;
  s: char;
begin
    compressed := false;
    blockwrite(f, compressed, 1);

    utf := utf8string(data);

      len  := length(utf);
      BlockWrite(f, len, sizeof(len));
      BlockWrite(f, pansichar(utf)^, len);

end;

procedure ReadHeader(var f: file; Data: string);
var
  t: integer;
  temp: string;
  len: integer;
var
  s: char;
begin
  temp := '';

  for t := 1 to length(Data) do
  begin
    BlockRead(f, s, 1);
    temp := temp + s;
  end;
  if temp <> Data then
  begin
    ShowMessage('Warning: Header mismatch! expected="' + Data + '"');
  end;

end;

procedure ReadStringWithLength(var f: file; len: integer; var Data: string);
var
  t: integer;
  s: char;
begin
  Data := '';
  for t := 1 to len do
  begin
    BlockRead(f, s, 1);
    Data := Data + s;
  end;
end;

procedure ReadString(var f: file; var Data: unicodestring);
var
  compressed: boolean;
  t: integer;
  len: integer;
  utf: UTF8String;
  s: char;
begin
  Data := '';
  compressed:=false;
  BlockRead(f, compressed, 1);

  BlockRead(f, len, sizeof(len));
  SetLength(utf, len);
  BlockRead(f, PAnsiChar(utf)^, len);
  Data := utf8decode(utf);

end;

procedure WriteStringNoLength(var f: file; Data: string);
var
  t, len: integer;
  s: char;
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

