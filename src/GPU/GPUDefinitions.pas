unit GPUDefinitions;

interface

uses
  System.SysUtils, System.StrUtils, System.Classes, System.Generics.Collections;

type
  TGPUDefinition = record
    Manufacturer: string;
    GPUName: string;
    GraphicsChip: string;
    ShaderProcessors: Integer;
    TMUs: Integer;
    ROPs: Integer;
    BaseClock: Integer;
    BoostClock: Integer;
    MemoryClock: Integer;
    MemorySize: Integer;
    MemoryType: string;
    BusWidth: Integer;
    DirectX: Integer;
    ShaderModel: string;
  end;

  TGPUDefinitionList = TList<TGPUDefinition>;

  TGPUDefinitionParser = class
  private
    FGPUDefinitions: TGPUDefinitionList;
    function ExtractValue(const ALine, AKey: string; IsQuoted: Boolean = False): string;
    function ParseEntry(const ALines: TStrings; var AIndex: Integer): TGPUDefinition;
  public
    constructor Create;
    destructor Destroy; override;
    procedure ParseScript(const AScript: string);
    property GPUDefinitions: TGPUDefinitionList read FGPUDefinitions;
  end;

implementation

constructor TGPUDefinitionParser.Create;
begin
  inherited;
  FGPUDefinitions := TGPUDefinitionList.Create;
end;

destructor TGPUDefinitionParser.Destroy;
begin
  FGPUDefinitions.Free;
  inherited;
end;

function TGPUDefinitionParser.ExtractValue(const ALine, AKey: string; IsQuoted: Boolean = False): string;
var
  StartPos, EndPos: Integer;
  KeyPos: Integer;
begin
  KeyPos := Pos(AKey + '=', ALine); // Look for the key followed by '='
  if KeyPos > 0 then
  begin
    StartPos := KeyPos + Length(AKey) + 1; // Skip the key and '='
    if IsQuoted then
    begin
      StartPos := StartPos + 1; // Skip the opening quote
      EndPos := PosEx('"', ALine, StartPos); // Find the closing quote
    end
    else
    begin
      EndPos := PosEx(';', ALine, StartPos); // Find the semicolon
    end;
    Result := Copy(ALine, StartPos, EndPos - StartPos).Trim;
  end
  else
    Result := '';
end;

function TGPUDefinitionParser.ParseEntry(const ALines: TStrings; var AIndex: Integer): TGPUDefinition;
var
  Line: string;
begin
  while AIndex < ALines.Count do
  begin
    Line := ALines[AIndex].Trim;

    if Line.StartsWith('Entry') then
    begin
      Result.Manufacturer := ExtractValue(Line, 'Manufacturer', True);
      Result.GPUName := ExtractValue(Line, 'GPUName', True);
    end
    else if Line.StartsWith('GraphicsChip=') then
      Result.GraphicsChip := ExtractValue(Line, 'GraphicsChip', true)
    else if Line.StartsWith('ShaderProcessors=') then
      Result.ShaderProcessors := StrToInt(ExtractValue(Line, 'ShaderProcessors'))
    else if Line.StartsWith('TMUs=') then
      Result.TMUs := StrToInt(ExtractValue(Line, 'TMUs'))
    else if Line.StartsWith('ROPs=') then
      Result.ROPs := StrToInt(ExtractValue(Line, 'ROPs'))
    else if Line.StartsWith('BaseClock=') then
      Result.BaseClock := StrToInt(ExtractValue(Line, 'BaseClock'))
    else if Line.StartsWith('BoostClock=') then
      Result.BoostClock := StrToInt(ExtractValue(Line, 'BoostClock'))
    else if Line.StartsWith('MemoryClock=') then
      Result.MemoryClock := StrToInt(ExtractValue(Line, 'MemoryClock'))
    else if Line.StartsWith('MemorySize=') then
      Result.MemorySize := StrToInt(ExtractValue(Line, 'MemorySize'))
    else if Line.StartsWith('MemoryType=') then
      Result.MemoryType := ExtractValue(Line, 'MemoryType', True)
    else if Line.StartsWith('BusWidth=') then
      Result.BusWidth := StrToInt(ExtractValue(Line, 'BusWidth'))
    else if Line.StartsWith('DirectX=') then
      Result.DirectX := StrToInt(ExtractValue(Line, 'DirectX'))
    else if Line.StartsWith('ShaderModel=') then
      Result.ShaderModel := ExtractValue(Line, 'ShaderModel', True)
    else if Line = '},' then
    begin
      Inc(AIndex);
      Exit;
    end;

    Inc(AIndex);
  end;
end;

procedure TGPUDefinitionParser.ParseScript(const AScript: string);
var
  Lines: TStringList;
  I: Integer;
begin
  Lines := TStringList.Create;
  try
    Lines.Text := AScript;
    I := 0;
    while I < Lines.Count do
    begin
      if Lines[I].Trim.StartsWith('Entry') then
        FGPUDefinitions.Add(ParseEntry(Lines, I))
      else
        Inc(I);
    end;
  finally
    Lines.Free;
  end;
end;

end.
