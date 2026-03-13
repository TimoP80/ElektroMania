unit ArtistBandJSON;

(*
  Artist and Band JSON Parser
  ----------------------------
  
  Parses artist and band data from JSON files.
  Uses the data structures defined in ArtistBandData.pas.
  
  Minimal dependencies - only standard Delphi JSON units.
*)

interface

uses
  System.SysUtils, System.Classes, System.JSON, ArtistBandData;

// Main parsing functions
function LoadArtistFromJSON(const FileName: string; out Artist: TArtistBandData; 
  ErrorLog: TStringList = nil): Boolean;
function LoadArtistCollectionFromJSON(const FileName: string; 
  out Collection: TArtistBandCollection; ErrorLog: TStringList = nil): Boolean;

// Parse from JSON string
function ParseArtistFromJSONString(const JSONString: string; 
  out Artist: TArtistBandData; ErrorLog: TStringList = nil): Boolean;

// Save functions
function SaveArtistToJSON(const FileName: string; const Artist: TArtistBandData;
  ErrorLog: TStringList = nil): Boolean;
function SaveArtistCollectionToJSON(const FileName: string; 
  const Collection: TArtistBandCollection; ErrorLog: TStringList = nil): Boolean;

// Convert to JSON string
function ArtistToJSONString(const Artist: TArtistBandData; 
  Formatted: Boolean = True): string;

// Helper functions
function GetJSONString(JSONObj: TJSONObject; const FieldName: string; 
  const DefaultValue: string = ''): string;
function GetJSONInt(JSONObj: TJSONObject; const FieldName: string; 
  const DefaultValue: Integer = 0): Integer;
function GetJSONBool(JSONObj: TJSONObject; const FieldName: string; 
  const DefaultValue: Boolean = False): Boolean;

implementation

function GetJSONString(JSONObj: TJSONObject; const FieldName: string; 
  const DefaultValue: string = ''): string;
var
  JSONValue: TJSONValue;
begin
  Result := DefaultValue;
  if not Assigned(JSONObj) then Exit;
  
  JSONValue := JSONObj.GetValue(FieldName);
  if Assigned(JSONValue) and not (JSONValue is TJSONNull) then
    Result := JSONValue.Value;
end;

function GetJSONInt(JSONObj: TJSONObject; const FieldName: string; 
  const DefaultValue: Integer = 0): Integer;
var
  JSONValue: TJSONValue;
begin
  Result := DefaultValue;
  if not Assigned(JSONObj) then Exit;
  
  JSONValue := JSONObj.GetValue(FieldName);
  if Assigned(JSONValue) and not (JSONValue is TJSONNull) then
    Result := StrToIntDef(JSONValue.Value, DefaultValue);
end;

function GetJSONBool(JSONObj: TJSONObject; const FieldName: string; 
  const DefaultValue: Boolean = False): Boolean;
var
  JSONValue: TJSONValue;
begin
  Result := DefaultValue;
  if not Assigned(JSONObj) then Exit;
  
  JSONValue := JSONObj.GetValue(FieldName);
  if Assigned(JSONValue) and (JSONValue is TJSONBool) then
    Result := TJSONBool(JSONValue).AsBoolean
  else if Assigned(JSONValue) and not (JSONValue is TJSONNull) then
    Result := SameText(JSONValue.Value, 'true') or (JSONValue.Value = '1');
end;

function ParseGenresFromJSON(JSONObj: TJSONObject; out Genres: array of TGenreInfo): Integer;
var
  GenresArray: TJSONArray;
  GenreObj: TJSONObject;
  i: Integer;
begin
  Result := 0;
  if not Assigned(JSONObj) then Exit;
  
  GenresArray := JSONObj.GetValue('genres') as TJSONArray;
  if not Assigned(GenresArray) then Exit;
  
  for i := 0 to GenresArray.Count - 1 do
  begin
    if Result >= Length(Genres) then Break;
    
    GenreObj := GenresArray.Items[i] as TJSONObject;
    if Assigned(GenreObj) then
    begin
      Genres[Result].Name := GetJSONString(GenreObj, 'name');
      Genres[Result].SubGenre := GetJSONString(GenreObj, 'subgenre');
      Inc(Result);
    end;
  end;
end;

function ParseMembersFromJSON(JSONObj: TJSONObject; out Members: array of TBandMember): Integer;
var
  MembersArray: TJSONArray;
  MemberObj: TJSONObject;
  i: Integer;
begin
  Result := 0;
  if not Assigned(JSONObj) then Exit;
  
  MembersArray := JSONObj.GetValue('members') as TJSONArray;
  if not Assigned(MembersArray) then Exit;
  
  for i := 0 to MembersArray.Count - 1 do
  begin
    if Result >= Length(Members) then Break;
    
    MemberObj := MembersArray.Items[i] as TJSONObject;
    if Assigned(MemberObj) then
    begin
      Members[Result].Name := GetJSONString(MemberObj, 'name');
      Members[Result].Role := GetJSONString(MemberObj, 'role');
      Members[Result].JoinedYear := GetJSONInt(MemberObj, 'joined_year');
      Members[Result].LeftYear := GetJSONInt(MemberObj, 'left_year', 0);
      Members[Result].IsActive := GetJSONBool(MemberObj, 'is_active', True);
      Inc(Result);
    end;
  end;
end;

function ParseReleasesFromJSON(JSONObj: TJSONObject; out Releases: array of TReleaseRef): Integer;
var
  ReleasesArray: TJSONArray;
  ReleaseObj: TJSONObject;
  i: Integer;
begin
  Result := 0;
  if not Assigned(JSONObj) then Exit;
  
  ReleasesArray := JSONObj.GetValue('releases') as TJSONArray;
  if not Assigned(ReleasesArray) then Exit;
  
  for i := 0 to ReleasesArray.Count - 1 do
  begin
    if Result >= Length(Releases) then Break;
    
    ReleaseObj := ReleasesArray.Items[i] as TJSONObject;
    if Assigned(ReleaseObj) then
    begin
      Releases[Result].ID := GetJSONString(ReleaseObj, 'id');
      Releases[Result].Title := GetJSONString(ReleaseObj, 'title');
      Releases[Result].Year := GetJSONInt(ReleaseObj, 'year');
      Releases[Result].ReleaseType := GetJSONString(ReleaseObj, 'type', 'Album');
      Inc(Result);
    end;
  end;
end;

function ParseAwardsFromJSON(JSONObj: TJSONObject; out Awards: array of TAward): Integer;
var
  AwardsArray: TJSONArray;
  AwardObj: TJSONObject;
  i: Integer;
begin
  Result := 0;
  if not Assigned(JSONObj) then Exit;
  
  AwardsArray := JSONObj.GetValue('awards') as TJSONArray;
  if not Assigned(AwardsArray) then Exit;
  
  for i := 0 to AwardsArray.Count - 1 do
  begin
    if Result >= Length(Awards) then Break;
    
    AwardObj := AwardsArray.Items[i] as TJSONObject;
    if Assigned(AwardObj) then
    begin
      Awards[Result].Name := GetJSONString(AwardObj, 'name');
      Awards[Result].Year := GetJSONInt(AwardObj, 'year');
      Awards[Result].Category := GetJSONString(AwardObj, 'category');
      Awards[Result].Won := GetJSONBool(AwardObj, 'won', False);
      Inc(Result);
    end;
  end;
end;

function ParseSocialMediaFromJSON(JSONObj: TJSONObject; out SocialMedia: TSocialMedia): Boolean;
var
  SocialObj: TJSONObject;
begin
  Result := False;
  if not Assigned(JSONObj) then Exit;
  
  SocialObj := JSONObj.GetValue('social_media') as TJSONObject;
  if not Assigned(SocialObj) then Exit;
  
  SocialMedia.Website := GetJSONString(SocialObj, 'website');
  SocialMedia.Facebook := GetJSONString(SocialObj, 'facebook');
  SocialMedia.Twitter := GetJSONString(SocialObj, 'twitter');
  SocialMedia.Instagram := GetJSONString(SocialObj, 'instagram');
  SocialMedia.YouTube := GetJSONString(SocialObj, 'youtube');
  SocialMedia.SoundCloud := GetJSONString(SocialObj, 'soundcloud');
  SocialMedia.Spotify := GetJSONString(SocialObj, 'spotify');
  
  Result := True;
end;

function ParseArtistFromJSONString(const JSONString: string; 
  out Artist: TArtistBandData; ErrorLog: TStringList = nil): Boolean;
var
  JSONValue: TJSONValue;
  JSONObj: TJSONObject;
begin
  Result := False;
  Artist := CreateEmptyArtist;
  
  try
    JSONValue := TJSONObject.ParseJSONValue(JSONString);
    if not Assigned(JSONValue) then
    begin
      if Assigned(ErrorLog) then
        ErrorLog.Add('Failed to parse JSON string');
      Exit;
    end;
    
    try
      if not (JSONValue is TJSONObject) then
      begin
        if Assigned(ErrorLog) then
          ErrorLog.Add('JSON root is not an object');
        Exit;
      end;
      
      JSONObj := JSONValue as TJSONObject;
      
      // Parse basic information
      Artist.ID := GetJSONString(JSONObj, 'id');
      Artist.Name := GetJSONString(JSONObj, 'name');
      Artist.RealName := GetJSONString(JSONObj, 'real_name');
      Artist.IsBand := GetJSONBool(JSONObj, 'is_band', False);
      
      // Biography
      Artist.Biography := GetJSONString(JSONObj, 'biography');
      Artist.FormedYear := GetJSONInt(JSONObj, 'formed_year');
      Artist.DisbandedYear := GetJSONInt(JSONObj, 'disbanded_year', 0);
      Artist.IsActive := GetJSONBool(JSONObj, 'is_active', True);
      
      // Location
      Artist.Country := GetJSONString(JSONObj, 'country');
      Artist.City := GetJSONString(JSONObj, 'city');
      
      // Parse genres
      SetLength(Artist.Genres, 50);
      Artist.GenreCount := ParseGenresFromJSON(JSONObj, Artist.Genres);
      SetLength(Artist.Genres, Artist.GenreCount);
      
      // Parse members
      SetLength(Artist.Members, 100);
      Artist.MemberCount := ParseMembersFromJSON(JSONObj, Artist.Members);
      SetLength(Artist.Members, Artist.MemberCount);
      
      // Parse releases
      SetLength(Artist.Releases, 500);
      Artist.ReleaseCount := ParseReleasesFromJSON(JSONObj, Artist.Releases);
      SetLength(Artist.Releases, Artist.ReleaseCount);
      
      // Parse awards
      SetLength(Artist.Awards, 100);
      Artist.AwardCount := ParseAwardsFromJSON(JSONObj, Artist.Awards);
      SetLength(Artist.Awards, Artist.AwardCount);
      
      // Parse social media
      ParseSocialMediaFromJSON(JSONObj, Artist.SocialMedia);
      
      // Additional info
      Artist.RecordLabel := GetJSONString(JSONObj, 'record_label');
      Artist.Manager := GetJSONString(JSONObj, 'manager');
      Artist.BookingAgent := GetJSONString(JSONObj, 'booking_agent');
      
      // Calculate statistics
      CalculateStatistics(Artist);
      
      Artist.DataSource := 'JSON';
      Artist.ModifiedDate := Now;
      
      Result := True;
      
    finally
      JSONValue.Free;
    end;
    
  except
    on E: Exception do
    begin
      if Assigned(ErrorLog) then
        ErrorLog.Add('Error parsing JSON: ' + E.Message);
      Result := False;
    end;
  end;
end;

function LoadArtistFromJSON(const FileName: string; out Artist: TArtistBandData; 
  ErrorLog: TStringList = nil): Boolean;
var
  JSONString: string;
  FileStream: TStringList;
begin
  Result := False;
  Artist := CreateEmptyArtist;
  
  try
    if not FileExists(FileName) then
    begin
      if Assigned(ErrorLog) then
        ErrorLog.Add('File not found: ' + FileName);
      Exit;
    end;
    
    FileStream := TStringList.Create;
    try
      FileStream.LoadFromFile(FileName);
      JSONString := FileStream.Text;
      Result := ParseArtistFromJSONString(JSONString, Artist, ErrorLog);
    finally
      FileStream.Free;
    end;
    
  except
    on E: Exception do
    begin
      if Assigned(ErrorLog) then
        ErrorLog.Add('Error loading JSON file: ' + E.Message);
      Result := False;
    end;
  end;
end;

function LoadArtistCollectionFromJSON(const FileName: string; 
  out Collection: TArtistBandCollection; ErrorLog: TStringList = nil): Boolean;
begin
  // TODO: Implement collection loading
  Result := False;
  Collection.Count := 0;
  SetLength(Collection.Artists, 0);
end;

function ArtistToJSONString(const Artist: TArtistBandData; 
  Formatted: Boolean = True): string;
begin
  // TODO: Implement JSON serialization
  Result := '{}';
end;

function SaveArtistToJSON(const FileName: string; const Artist: TArtistBandData;
  ErrorLog: TStringList = nil): Boolean;
begin
  // TODO: Implement JSON saving
  Result := False;
end;

function SaveArtistCollectionToJSON(const FileName: string; 
  const Collection: TArtistBandCollection; ErrorLog: TStringList = nil): Boolean;
begin
  // TODO: Implement collection saving
  Result := False;
end;

end.

