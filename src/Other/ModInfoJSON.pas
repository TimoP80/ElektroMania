unit ModInfoJSON;

{*********************************************************************************}
{                                                                                 }
{                           JSON Data Binding for ModInfo                         }
{                                                                                 }
{  This unit provides JSON-based data access for mod information,                }
{  replacing the XML-based ModInfo.pas unit.                                      }
{                                                                                 }
{  Compatible interface with IXMLModInfoDBType for easy migration.               }
{                                                                                 }
{*********************************************************************************}

interface

uses
  System.SysUtils, System.JSON, System.IOUtils, System.Classes;

type
  { Forward declaration }
  IModInfoDB = interface;

  { IModInfoDB - Interface for mod information data
    Provides read/write access to mod metadata }
  IModInfoDB = interface
    ['{B8A2C4E6-9D1F-4A2B-8E3C-5F7A9B1D3E6F}']
    { Property Accessors }
    function GetTitle: string;
    function GetAuthor: string;
    function GetModPic: string;
    function GetDescription: string;
    procedure SetTitle(const Value: string);
    procedure SetAuthor(const Value: string);
    procedure SetModPic(const Value: string);
    procedure SetDescription(const Value: string);
    
    { Methods & Properties }
    property Title: string read GetTitle write SetTitle;
    property Author: string read GetAuthor write SetAuthor;
    property ModPic: string read GetModPic write SetModPic;
    property Description: string read GetDescription write SetDescription;
    
    { Serialization methods }
    function ToJSON: string;
    procedure SaveToFile(const FileName: string);
  end;

  { TModInfoDB - Implementation class for mod information }
  TModInfoDB = class(TInterfacedObject, IModInfoDB)
  private
    FTitle: string;
    FAuthor: string;
    FModPic: string;
    FDescription: string;
  protected
    { IModInfoDB implementation }
    function GetTitle: string;
    function GetAuthor: string;
    function GetModPic: string;
    function GetDescription: string;
    procedure SetTitle(const Value: string);
    procedure SetAuthor(const Value: string);
    procedure SetModPic(const Value: string);
    procedure SetDescription(const Value: string);
  public
    constructor Create;
    destructor Destroy; override;
    
    { Serialization methods }
    function ToJSON: string;
    procedure SaveToFile(const FileName: string);
    procedure LoadFromJSON(const JSONString: string);
    procedure LoadFromFile(const FileName: string);
  end;

{ Global Functions - Compatible with XML version }
function LoadModInfoDB(const FileName: string): IModInfoDB;
function NewModInfoDB: IModInfoDB;

implementation

{ Global Functions }

/// <summary>
///   Loads mod information from a JSON file
/// </summary>
/// <param name="FileName">Full path to the JSON file</param>
/// <returns>IModInfoDB interface containing the loaded data</returns>
function LoadModInfoDB(const FileName: string): IModInfoDB;
var
  ModInfo: TModInfoDB;
begin
  ModInfo := TModInfoDB.Create;
  try
    ModInfo.LoadFromFile(FileName);
    Result := ModInfo;
  except
    ModInfo.Free;
    raise;
  end;
end;

/// <summary>
///   Creates a new empty mod information object
/// </summary>
/// <returns>IModInfoDB interface with default values</returns>
function NewModInfoDB: IModInfoDB;
begin
  Result := TModInfoDB.Create;
end;

{ TModInfoDB }

constructor TModInfoDB.Create;
begin
  inherited Create;
  FTitle := '';
  FAuthor := '';
  FModPic := '';
  FDescription := '';
end;

destructor TModInfoDB.Destroy;
begin
  inherited;
end;

function TModInfoDB.GetTitle: string;
begin
  Result := FTitle;
end;

procedure TModInfoDB.SetTitle(const Value: string);
begin
  FTitle := Value;
end;

function TModInfoDB.GetAuthor: string;
begin
  Result := FAuthor;
end;

procedure TModInfoDB.SetAuthor(const Value: string);
begin
  FAuthor := Value;
end;

function TModInfoDB.GetModPic: string;
begin
  Result := FModPic;
end;

procedure TModInfoDB.SetModPic(const Value: string);
begin
  FModPic := Value;
end;

function TModInfoDB.GetDescription: string;
begin
  Result := FDescription;
end;

procedure TModInfoDB.SetDescription(const Value: string);
begin
  FDescription := Value;
end;

/// <summary>
///   Converts the mod information to a JSON string
/// </summary>
/// <returns>Formatted JSON string representation</returns>
function TModInfoDB.ToJSON: string;
var
  JSONObj: TJSONObject;
begin
  JSONObj := TJSONObject.Create;
  try
    JSONObj.AddPair('Title', FTitle);
    JSONObj.AddPair('Author', FAuthor);
    JSONObj.AddPair('ModPic', FModPic);
    JSONObj.AddPair('Description', FDescription);
    Result := JSONObj.Format;
  finally
    JSONObj.Free;
  end;
end;

/// <summary>
///   Saves the mod information to a JSON file
/// </summary>
/// <param name="FileName">Full path where the JSON file will be saved</param>
procedure TModInfoDB.SaveToFile(const FileName: string);
var
  JSONString: string;
begin
  JSONString := ToJSON;
  TFile.WriteAllText(FileName, JSONString, TEncoding.UTF8);
end;

/// <summary>
///   Loads mod information from a JSON string
/// </summary>
/// <param name="JSONString">JSON string containing mod information</param>
procedure TModInfoDB.LoadFromJSON(const JSONString: string);
var
  JSONObj: TJSONObject;
  JSONValue: TJSONValue;
begin
  JSONObj := TJSONObject.ParseJSONValue(JSONString) as TJSONObject;
  if not Assigned(JSONObj) then
    raise Exception.Create('Invalid JSON format in mod information');
    
  try
    // Load Title
    if JSONObj.TryGetValue('Title', JSONValue) then
      FTitle := JSONValue.Value
    else
      FTitle := '';
      
    // Load Author
    if JSONObj.TryGetValue('Author', JSONValue) then
      FAuthor := JSONValue.Value
    else
      FAuthor := '';
      
    // Load ModPic
    if JSONObj.TryGetValue('ModPic', JSONValue) then
      FModPic := JSONValue.Value
    else
      FModPic := '';
      
    // Load Description
    if JSONObj.TryGetValue('Description', JSONValue) then
      FDescription := JSONValue.Value
    else
      FDescription := '';
  finally
    JSONObj.Free;
  end;
end;

/// <summary>
///   Loads mod information from a JSON file
/// </summary>
/// <param name="FileName">Full path to the JSON file</param>
procedure TModInfoDB.LoadFromFile(const FileName: string);
var
  JSONString: string;
begin
  if not TFile.Exists(FileName) then
    raise Exception.CreateFmt('Mod info file not found: %s', [FileName]);
    
  JSONString := TFile.ReadAllText(FileName, TEncoding.UTF8);
  LoadFromJSON(JSONString);
end;

end.

