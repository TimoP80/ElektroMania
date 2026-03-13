unit CPUDefinitions;

interface

uses
  System.SysUtils,GameStructures, System.Classes, System.Strutils, System.Generics.Collections;

type
  TCPUExtry = class
  public
    Manufacturer: string;
    CPUName: string;
    NumCores: Integer;
    NumThreads: Integer;
    Frequency: Integer;
    TurboFrequency: Integer;
    L1Cache: Integer;
    L2Cache: Integer;
    L3Cache: Integer;
    Features: string;
    Overclockable: boolean;
    Socket: string;
  end;

  TCPUExtryList = class(TObjectList<TCPUExtry>)
  public
    function FindByCPUName(const ACPUName: string): TCPUExtry;
  end;

  TCPUDefinitions = class
  private
    FEntries: TCPUExtryList;
    procedure ParseScript(const AScript: string);
  public
    constructor Create;
    destructor Destroy; override;
    procedure LoadFromString(const AScript: string);
    procedure LoadFromFile(const AFileName: string);
    property Entries: TCPUExtryList read FEntries;
  end;

implementation

{ TCPUExtryList }

function TCPUExtryList.FindByCPUName(const ACPUName: string): TCPUExtry;
var
  Entry: TCPUExtry;
begin
  Result := nil;
  for Entry in Self do
  begin
    if SameText(Entry.CPUName, ACPUName) then
    begin
      Result := Entry;
      Break;
    end;
  end;
end;

{ TCPUDefinitions }

constructor TCPUDefinitions.Create;
begin
  inherited;
  FEntries := TCPUExtryList.Create(True);
end;

destructor TCPUDefinitions.Destroy;
begin
  FEntries.Free;
  inherited;
end;

procedure TCPUDefinitions.LoadFromString(const AScript: string);
begin
  FEntries.Clear;
  ParseScript(AScript);
end;

procedure TCPUDefinitions.LoadFromFile(const AFileName: string);
var
  Script: TStringList;
begin
  Script := TStringList.Create;
  try
    Script.LoadFromFile(AFileName);
    LoadFromString(Script.Text);
  finally
    Script.Free;
  end;
end;
procedure TCPUDefinitions.ParseScript(const AScript: string);
var
  Lines: TStringList;
  i: Integer;
  Line: string;
  Entry: TCPUExtry;
  Key, Value: string;
  StartPos, EndPos: Integer;
begin
  Lines := TStringList.Create;
  try
    Lines.Text := AScript;

    i := 0;
    while i < Lines.Count do
    begin
      Line := Trim(Lines[i]);

      if Line.StartsWith('Entry (Manufacturer="') then
      begin
        Entry := TCPUExtry.Create;
        try
          // Extract Manufacturer
          StartPos := Pos('Manufacturer="', Line) + Length('Manufacturer="');
          EndPos := PosEx('"', Line, StartPos);
          Entry.Manufacturer := Copy(Line, StartPos, EndPos - StartPos);

          // Extract CPUName
          StartPos := Pos('CPUName="', Line) + Length('CPUName="');
          EndPos := PosEx('"', Line, StartPos);
          Entry.CPUName := Copy(Line, StartPos, EndPos - StartPos);

          Inc(i);
          while (i < Lines.Count) and (not Lines[i].Trim.StartsWith('}')) do
          begin
            Line := Lines[i].Trim;

            if Line.StartsWith('NumCores =') then
            begin
              StartPos := Pos('=', Line) + 1;
              Value := Trim(Copy(Line, StartPos, Pos(';', Line) - StartPos)); // Trim semicolon
              Entry.NumCores := StrToIntDef(Value, 0);
            end
            else if Line.StartsWith('NumThreads =') then
            begin
              StartPos := Pos('=', Line) + 1;
              Value := Trim(Copy(Line, StartPos, Pos(';', Line) - StartPos)); // Trim semicolon
              Entry.NumThreads := StrToIntDef(Value, 0);
            end
             else if Line.StartsWith('Overclockable =') then
            begin
              StartPos := Pos('=', Line) + 1;
              Value := Trim(Copy(Line, StartPos, Pos(';', Line) - StartPos)); // Trim semicolon
              Entry.Overclockable := strtobool(value);
            end
            else if Line.StartsWith('Frequency =') then
            begin
              StartPos := Pos('=', Line) + 1;
              Value := Trim(Copy(Line, StartPos, Pos(';', Line) - StartPos)); // Trim semicolon
              Entry.Frequency := StrToIntDef(Value, 0);
            end
            else if Line.StartsWith('TurboFrequency =') then
            begin
              StartPos := Pos('=', Line) + 1;
              Value := Trim(Copy(Line, StartPos, Pos(';', Line) - StartPos)); // Trim semicolon
              Entry.TurboFrequency := StrToIntDef(Value, 0);
            end
            else if Line.StartsWith('L1Cache =') then
            begin
              StartPos := Pos('=', Line) + 1;
              Value := Trim(Copy(Line, StartPos, Pos(';', Line) - StartPos)); // Trim semicolon
              Entry.L1Cache := StrToIntDef(Value, 0);
            end
            else if Line.StartsWith('L2Cache =') then
            begin
              StartPos := Pos('=', Line) + 1;
              Value := Trim(Copy(Line, StartPos, Pos(';', Line) - StartPos)); // Trim semicolon
              Entry.L2Cache := StrToIntDef(Value, 0);
            end
            else if Line.StartsWith('L3Cache =') then
            begin
              StartPos := Pos('=', Line) + 1;
              Value := Trim(Copy(Line, StartPos, Pos(';', Line) - StartPos)); // Trim semicolon
              Entry.L3Cache := StrToIntDef(Value, 0);
            end
            else if Line.StartsWith('Features =') then
            begin
              StartPos := Pos('"', Line) + 1;
              EndPos := PosEx('"', Line, StartPos);
              Entry.Features := Copy(Line, StartPos, EndPos - StartPos);
            end
            else if Line.StartsWith('Socket =') then
            begin
              StartPos := Pos('"', Line) + 1;
              EndPos := PosEx('"', Line, StartPos);
              Entry.Socket := Copy(Line, StartPos, EndPos - StartPos);
            end;

            Inc(i);
          end;

          FEntries.Add(Entry);
        except
          Entry.Free;
          raise;
        end;
      end;

      Inc(i);
    end;
  finally
    Lines.Free;
  end;
end;

end.
