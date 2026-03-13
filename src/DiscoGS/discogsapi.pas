(*

DiscoGSApi engine

Initial code generated with ChatGPT,
refinements made in Cursor using Deepseek R1

Nothing here was hand-coded

*)

unit DiscogsAPI;

interface

uses
  System.SysUtils, System.Classes, System.JSON, System.Generics.Collections,
  Winapi.Windows, VCL.Dialogs, System.Net.HttpClient, System.Net.URLClient, IdURI,
  System.StrUtils, System.DateUtils, System.IOUtils;

type

  TDiscogsSearchResult = record
    ID: string;
    Title: string;
    Type_: string;
    URI: string;
    Master_ID: string;
    Master_URL: string;
    Country: string;
    year: string;
    labels: Tarray<string>;
    genres: Tarray<string>;
    formats: Tarray<string>;
    function ToString: string;
  end;

type
  TArtist = record
    ID: Integer;
    name: string;
    resource_url: string;
    thumbnail_url: string;
  end;

  TParentLabelInfo = record
    ID: Integer;
    name: string;
    resource_url: string;
  end;

  TRecordLabel = record
    name: string;
    catno: string;
    resource_url: string;
    thumbnail_url: string;
    profile: string;
    parent_label: TParentLabelInfo;
    contact_info: string;
    urls: TArray<string>;
    data_quality: string;
    date_added: TDateTime;
    date_changed: TDateTime;
  end;

  TVideo = record
    URI: string;
    Title: string;
    description: string;
    duration: Integer;
  end;
  type
  TLabelRelease = record
    ID: Integer;
    Title: string;
    Year: Integer;
    Format: string;
    Catno: string;
    Artist: string;
    ResourceURL: string;
    Thumb: string;
  end;

type
  TDiscogsLabelReleasesResponse = class
  public
    Releases: TList<TLabelRelease>;
    Page: Integer;
    Pages: Integer;
    Items: Integer;
    PerPage: Integer;
    constructor Create;
    destructor Destroy; override;
  end;

  TTrack = record
    position: string;
    Title: string;
    duration: string;
    artists: TArray<TArtist>;
    extraartists: Tarray<TArtist>;
  end;

  TRelease = record
    ID: Integer;
    status: string;
    year: Integer;
    resource_url: string;
    URI: string;
    artists: Tarray<TArtist>;
    artists_sort: string;
    labels: Tarray<TRecordLabel>;
    formats: Tarray<string>;
    community_rating: Double;
    community_count: Integer;
    Title: string;
    Country: string;
    released: string;
    notes: string;
    videos: Tarray<TVideo>;
    genres: Tarray<string>;
    styles: Tarray<string>;
    tracklist: Tarray<TTrack>;
    images: Tarray<string>;
    thumb: string;
  end;

  TReleaseList = TList<TRelease>;
  TDiscogsSearchResultList = TList<TDiscogsSearchResult>;
   type
  TArtistInfo = record
    ID: Integer;
    name: string;
    profile: string;
    realname: string;
    urls: TArray<string>;
    aliases: TArray<string>;
    groups: TArray<string>;
    data_quality: string;
    members: TArray<string>;
    images: TArray<string>;
    resource_url: string;
    date_added: TDateTime;
    date_changed: TDateTime;
  end;
  TDiscogsSearchResponse = class
  public
    Results: TDiscogsSearchResultList;
    Page: Integer;
    Pages: Integer;
    Items: Integer;
    PerPage: Integer;
    constructor Create;
    destructor Destroy; override;
  end;

  { TDiscogsClient
    Main class for interacting with Discogs API
    - Handles authentication
    - Manages HTTP requests
    - Parses JSON responses into Delphi records }
  TDiscogsClient = class
  private
    FHttpClient: THTTPClient;
    FBaseURL: string;
    FAuthHeader: string;
    function ParseSearchResults(const JSON: TJSONObject): TDiscogsSearchResponse;
    function ParseLabelReleases(const JSON: TJSONObject): TDiscogsLabelReleasesResponse;
  public
    { Initializes the client with API credentials
      @param ApiKey Discogs API key
      @param ApiSecret Discogs API secret }
    constructor Create(const ApiKey, ApiSecret: string);
    destructor Destroy; override;

    { Searches the Discogs database
      @param Query Search query string
      @param SearchType Type of search (artist, release, label, etc)
      @param Page Page number for paginated results (default 1)
      @param PerPage Number of items per page (default 50)
      @returns TDiscogsSearchResponse containing results and pagination info }
    function Search(const Query: string; SearchType: string; Page: Integer = 1; PerPage: Integer = 50): TDiscogsSearchResponse;

    { Retrieves full release details
      @param ReleaseID Discogs release ID
      @returns TJSONObject with raw release data }
    function GetRelease(ReleaseID: Integer): TJSONObject;
    
    { Populates TRelease record from JSON data
      @param Release [out] Record to populate
      @param JsonResponse JSON data from GetRelease }
    procedure PopulateReleaseRecord(var Release: TRelease; JsonResponse: TJSONValue);
    { Retrieves artist information
      @param ArtistID Discogs artist ID
      @returns TJSONObject with raw artist data }
    function GetArtist(ArtistID: Integer): TJSONObject;
    { Retrieves label information
      @param LabelID Discogs label ID
      @returns TJSONObject with raw label data }
    function GetLabel(LabelID: Integer): TJSONObject;
    { Downloads image from Discogs
      @param ImageURL Full URL to the image resource
      @returns TMemoryStream containing image data }
    function GetImage(const ImageURL: string): TMemoryStream;
    { Populates TRecordLabel from JSON data
      @param ALabel [out] Label record to populate
      @param JsonResponse JSON data from GetLabel }
    procedure PopulateLabelRecord(var ALabel: TRecordLabel; JsonResponse: TJSONValue);
    { Retrieves paginated list of label releases
      @param LabelID Discogs label ID
      @param Page Page number (default 1)
      @param PerPage Items per page (default 100)
      @returns TDiscogsLabelReleasesResponse with releases and pagination info }
    function GetLabelReleases(LabelID: Integer; Page: Integer = 1; PerPage: Integer = 100): TDiscogsLabelReleasesResponse;
    { Populates TArtistInfo from JSON data
      @param ArtistInfo [out] Record to populate
      @param JsonResponse JSON data from GetArtist }
    procedure PopulateArtistInfo(var ArtistInfo: TArtistInfo; JsonResponse: TJSONValue);
  end;

  { Converts array of artists to comma-separated string
    @param Artists Array of TArtist records
    @returns Comma-separated list of artist names }
  function ArtistsToCommaSeparatedList(const Artists: TArray<TArtist>): string;

  { Saves list of releases to binary file
    @param Releases List of TRelease objects to save
    @param Filename Target file name
    @returns True if successful, False otherwise }
  function SaveReleasesToFile(const Releases: TReleaseList; const Filename: string): Boolean;
  { Loads releases from binary file
    @param Filename File to load from
    @returns TReleaseList with loaded releases, nil on error }
  function LoadReleasesFromFile(const Filename: string): TReleaseList;
  { Adds release to list, creating list if necessary
    @param ReleaseList List to modify
    @param Release Release record to add }
  procedure AddReleaseToList(var ReleaseList: TReleaseList; const Release: TRelease);

  function ExtractFilenameFromURL(const URL: string): string;
   function ArrayToCommaSeparatedList(const Arr: TArray<string>): string;
  function TrackListAsString(const Tracks: TArray<TTrack>): string;
  function LabelsToCommaSeparatedList(const Labels: TArray<TRecordLabel>): string;




  { Adds helper function for members list
    @param Members Array of string members
    @returns Comma-separated list of member names }
  function MembersToCommaSeparatedList(const Members: TArray<string>): string;

implementation

uses DiscoGstestLoaderMain;

{ TDiscogsSearchResult }

function TrackListAsString(const Tracks: TArray<TTrack>): string;
var
  i: Integer;
  ResultList: string;
begin
  ResultList := '';

  for i := 0 to High(Tracks) do
  begin
    if length(tracks[i].artists)>0 then
    ResultList := ResultList + Tracks[i].position+'. '+artiststocommaseparatedlist(tracks[i].artists)+' - ' +Tracks[i].Title+' ('+Tracks[i].duration+')'+#13#10 else

    ResultList := ResultList + Tracks[i].position+'. '+Tracks[i].Title+' ('+Tracks[i].duration+')'+#13#10;
  end;

  Result := ResultList;
end;

function ArtistsToCommaSeparatedList(const Artists: TArray<TArtist>): string;
var
  i: Integer;
  ResultList: string;
begin
  ResultList := '';

  for i := 0 to High(Artists) do
  begin

    ResultList := ResultList + Artists[i].name;

    if i < High(Artists)-2 then
      ResultList := ResultList + ', ' else
      if i=High(Artists)-1 then
      ResultList := ResultList + ' & ';

  end;

  Result := ResultList;
end;

function LabelsToCommaSeparatedList(const Labels: TArray<TRecordLabel>): string;
var
  i: Integer;
  ResultList: string;
begin
  ResultList := '';

  for i := 0 to High(Labels) do
  begin
    if i > 0 then
      ResultList := ResultList + ', ';
    ResultList := ResultList + Labels[i].name;
  end;

  Result := ResultList;
end;

function ArrayToCommaSeparatedList(const Arr: TArray<string>): string;
var
  i: Integer;
  ResultList: string;
begin
  ResultList := '';

  for i := 0 to High(Arr) do
  begin
    if i > 0 then
      ResultList := ResultList + ', ';
    ResultList := ResultList + Arr[i];
  end;

  Result := ResultList;
end;

function TDiscogsSearchResult.ToString: string;
begin
  Result := Format
    ('ID: %s, Title: %s, Type: %s, URI: %s, MasterID: %s, MasterURL: %s',
    [ID, Title, Type_, URI, Master_ID, Master_URL]);
end;

{ TDiscogsClient }

constructor TDiscogsClient.Create(const ApiKey, ApiSecret: string);
begin
  FHttpClient := THTTPClient.Create;
  FBaseURL := 'https://api.discogs.com/';
  FAuthHeader := Format('Discogs key=%s, secret=%s', [ApiKey, ApiSecret]);
end;

destructor TDiscogsClient.Destroy;
begin
  FHttpClient.Free;
  inherited;
end;

function ParseJSONStringValue(const JsonObj: TJSONObject; const Key: string): string;
var
  JsonValue: TJSONValue;
begin
  Result := '';
  // Safely try to get the value
  if JsonObj.TryGetValue<TJSONValue>(Key, JsonValue) then
  begin
    // Check if it's a string value
    if JsonValue is TJSONString then
      Result := TJSONString(JsonValue).Value

  end;

end;

procedure TDiscogsClient.PopulateReleaseRecord(var Release: TRelease;
  JsonResponse: TJSONValue);
var
  ReleaseObject: TJSONObject;
  ArtistsArray, LabelsArray, FormatsArray, VideosArray, GenresArray,
    StylesArray, TracklistArray, TrackArtistArray, ImagesArray, ExtraArtistsArray: TJSONArray;

  i, j: Integer;
  ArtistObject: TJSONObject;
  LabelObject: TJSONObject;
  TrackObject: TJSONObject;
  VideoObject: TJSONObject;
  ExtraArtistObject: TJSONObject;
begin
  ReleaseObject := JsonResponse as TJSONObject;

  // Parse simple fields using ParseJSONStringValue
  Release.ID := ReleaseObject.GetValue<Integer>('id');
  Release.status := ParseJSONStringValue(ReleaseObject, 'status');
  Release.year := ReleaseObject.GetValue<Integer>('year');
  Release.resource_url := ParseJSONStringValue(ReleaseObject, 'resource_url');
  Release.URI := ParseJSONStringValue(ReleaseObject, 'uri');
  Release.artists_sort := ParseJSONStringValue(ReleaseObject, 'artists_sort');
  Release.Title := ParseJSONStringValue(ReleaseObject, 'title');
  Release.Country := ParseJSONStringValue(ReleaseObject, 'country');
  Release.released := ParseJSONStringValue(ReleaseObject, 'released');
  Release.notes := ParseJSONStringValue(ReleaseObject, 'notes');

  // Parse the community rating and count
  Release.community_rating := ReleaseObject.GetValue<Single>('community.rating.average');
  Release.community_count := ReleaseObject.GetValue<Integer>('community.rating.count');

  // Parse artists
  ArtistsArray := ReleaseObject.GetValue<TJSONArray>('artists');
  SetLength(Release.artists, ArtistsArray.Count);
  for i := 0 to ArtistsArray.Count - 1 do
  begin
    ArtistObject := ArtistsArray.Items[i] as TJSONObject;
    Release.artists[i].ID := ArtistObject.GetValue<Integer>('id');
    Release.artists[i].name := ParseJSONStringValue(ArtistObject, 'name');
    Release.artists[i].resource_url := ParseJSONStringValue(ArtistObject, 'resource_url');
    Release.artists[i].thumbnail_url := ParseJSONStringValue(ArtistObject, 'thumbnail_url');
  end;

  // Parse labels
  LabelsArray := ReleaseObject.GetValue<TJSONArray>('labels');
  SetLength(Release.labels, LabelsArray.Count);
  for i := 0 to LabelsArray.Count - 1 do
  begin
    LabelObject := LabelsArray.Items[i] as TJSONObject;
    Release.labels[i].name := ParseJSONStringValue(LabelObject, 'name');
    Release.labels[i].catno := ParseJSONStringValue(LabelObject, 'catno');
    Release.labels[i].resource_url := ParseJSONStringValue(LabelObject, 'resource_url');
    Release.labels[i].thumbnail_url := ParseJSONStringValue(LabelObject, 'thumbnail_url');
  end;

  // Parse formats
  FormatsArray := ReleaseObject.GetValue<TJSONArray>('formats');
  SetLength(Release.formats, FormatsArray.Count);
  for i := 0 to FormatsArray.Count - 1 do
    Release.formats[i] := ParseJSONStringValue(FormatsArray.Items[i] as TJSONObject, 'text');

  // Parse videos
  VideosArray := ReleaseObject.GetValue<TJSONArray>('videos');
  SetLength(Release.videos, VideosArray.Count);
  for i := 0 to VideosArray.Count - 1 do
  begin
    VideoObject := VideosArray.Items[i] as TJSONObject;
    Release.videos[i].URI := ParseJSONStringValue(VideoObject, 'uri');
    Release.videos[i].Title := ParseJSONStringValue(VideoObject, 'title');
    Release.videos[i].description := ParseJSONStringValue(VideoObject, 'description');
    Release.videos[i].duration := VideoObject.GetValue<Integer>('duration');
  end;

  // Parse genres
  GenresArray := ReleaseObject.GetValue<TJSONArray>('genres');
  SetLength(Release.genres, GenresArray.Count);
  for i := 0 to GenresArray.Count - 1 do
    Release.genres[i] := GenresArray.Items[i].Value;

  // Parse styles
  StylesArray := ReleaseObject.GetValue<TJSONArray>('styles');
  SetLength(Release.styles, StylesArray.Count);
  for i := 0 to StylesArray.Count - 1 do
    Release.styles[i] := StylesArray.Items[i].Value;

  // Parse tracklist
  TracklistArray := ReleaseObject.GetValue<TJSONArray>('tracklist');

  SetLength(Release.tracklist, TracklistArray.Count);
  for i := 0 to TracklistArray.Count - 1 do
  begin
    TrackObject := TracklistArray.Items[i] as TJSONObject;
    Release.tracklist[i].position := ParseJSONStringValue(TrackObject, 'position');
    Release.tracklist[i].Title := ParseJSONStringValue(TrackObject, 'title');
    Release.tracklist[i].duration := ParseJSONStringValue(TrackObject, 'duration');

    // Parse extra artists
    if TrackObject.TryGetValue<TJSONArray>('extraartists', ExtraArtistsArray) then
    begin
      SetLength(Release.tracklist[i].extraartists, ExtraArtistsArray.Count);
      for j := 0 to ExtraArtistsArray.Count - 1 do
      begin
        ExtraArtistObject := ExtraArtistsArray.Items[j] as TJSONObject;
        Release.tracklist[i].extraartists[j].ID := ExtraArtistObject.GetValue<Integer>('id');
        Release.tracklist[i].extraartists[j].name := ParseJSONStringValue(ExtraArtistObject, 'name');
        Release.tracklist[i].extraartists[j].resource_url := ParseJSONStringValue(ExtraArtistObject, 'resource_url');
      end;
    end;

    // Parse artists
    if TrackObject.TryGetValue<TJSONArray>('artists', ArtistsArray) then
    begin
      SetLength(Release.tracklist[i].artists, ArtistsArray.Count);
      for j := 0 to ArtistsArray.Count - 1 do
      begin
        ArtistObject := ArtistsArray.Items[j] as TJSONObject;
        Release.tracklist[i].artists[j].ID := ArtistObject.GetValue<Integer>('id');
        Release.tracklist[i].artists[j].name := ParseJSONStringValue(ArtistObject, 'name');
        Release.tracklist[i].artists[j].resource_url := ParseJSONStringValue(ArtistObject, 'resource_url');
      end;
    end;
  end;

  // Parse images
  ImagesArray := ReleaseObject.GetValue<TJSONArray>('images');
  SetLength(Release.images, ImagesArray.Count);
  for i := 0 to ImagesArray.Count - 1 do
    Release.images[i] := ParseJSONStringValue(ImagesArray.Items[i] as TJSONObject, 'uri');

  // Parse thumbnail
  Release.thumb := ParseJSONStringValue(ReleaseObject, 'thumb');
end;

function GetJSONArray(const JsonObj: TJSONObject; const Key: string): TJSONArray;
begin
  Result := nil;
  // Safely check if the key exists and the value is a TJSONArray
  if JsonObj.TryGetValue(Key, Result) and (Result is TJSONArray) then
    Exit(Result);  // Return the valid TJSONArray
  Result := nil; // Return nil if the key does not exist or it's not a TJSONArray
end;

function TDiscogsClient.ParseSearchResults(const JSON: TJSONObject): TDiscogsSearchResponse;
var
  ResultsArray: TJSONArray;
  Item: TJSONValue;
  JSONPair: TJSONPair;
  LabelArray: TJSONArray;
  index: Integer;
  ResultItem: TJSONObject;
  SearchResult: TDiscogsSearchResult;
  FirstResult: TJSONObject;
  JSONValue: TJSONValue;
  GenreArray, FormatArray: TJSONArray;
  j, i: Integer;
  ID, Title, URI, TypeValue: string;
  PaginationObj: TJSONObject;
begin
  Result := TDiscogsSearchResponse.Create;

  if not Assigned(JSON) then
    Exit;

  // Parse pagination information
  PaginationObj := JSON.GetValue<TJSONObject>('pagination');
  if Assigned(PaginationObj) then
  begin
    Result.Page := PaginationObj.GetValue<Integer>('page');
    Result.Pages := PaginationObj.GetValue<Integer>('pages');
    Result.Items := PaginationObj.GetValue<Integer>('items');
    Result.PerPage := PaginationObj.GetValue<Integer>('per_page');
  end;

  ResultsArray := JSON.GetValue<TJSONArray>('results');

  // Check if the array is not empty
  if ResultsArray.Count > 0 then
  begin
    // Loop through each result in the 'results' array
    for i := 0 to ResultsArray.Count - 1 do
    begin
      ResultItem := ResultsArray.Items[i] as TJSONObject;

      // Retrieve the fields
      SearchResult.ID := ResultItem.GetValue<string>('id');
      SearchResult.Title := ResultItem.GetValue<string>('title');
      SearchResult.URI := ResultItem.GetValue<string>('uri');
      SearchResult.Type_ := ResultItem.GetValue<string>('type');

      SearchResult.Master_ID := ResultItem.GetValue<string>('master_id');
      SearchResult.Master_URL := ResultItem.GetValue<string>('master_url');


      GenreArray := GetJSONArray(resultitem,'genre');
      if Assigned(GenreArray) then
      begin
        SetLength(SearchResult.genres, GenreArray.Count);
        for j := 0 to GenreArray.Count - 1 do
          SearchResult.genres[j] := GenreArray.Items[j].Value;
      end;

      // Parse and assign formats (array)
      FormatArray := GetJSONArray(resultitem,'format');
      if Assigned(FormatArray) then
      begin
        SetLength(SearchResult.formats, FormatArray.Count);
        for j := 0 to FormatArray.Count - 1 do
          SearchResult.formats[j] := FormatArray.Items[j].Value;
      end;
       // Parse the "label" field (which is an array)
      LabelArray := GetJSONArray(resultitem,'label');
      // If labels exist, loop through and assign to the labels array
      if Assigned(LabelArray) then
      begin
        SetLength(SearchResult.labels, LabelArray.Count);
        for j := 0 to LabelArray.Count - 1 do
        begin
          SearchResult.labels[j] := LabelArray.Items[j].Value;
        end;
      end;

      // Add the record to the list
      Result.Results.Add(SearchResult);

      // Show the result (or do something else with it, like adding it to a list)
      // ShowMessage('Result ' + IntToStr(I+1) + ':' + sLineBreak +
      // 'ID: ' + Id + sLineBreak +
      // 'Title: ' + Title + sLineBreak +
      // 'URI: ' + Uri + sLineBreak +
      // 'Type: ' + TypeValue);
    end;

  end
  else
    ShowMessage('No results found');

end;

function TDiscogsClient.Search(const Query: string; SearchType: string; Page: Integer = 1; PerPage: Integer = 50): TDiscogsSearchResponse;
var
  URL: string;
  Response: IHTTPResponse;
  JSON: TJSONObject;
  jsondump: TStrings;
begin

  URL := Format('%sdatabase/search?q=%s&type=%s&page=%d&per_page=%d', 
    [FBaseURL, Query, SearchType, Page, PerPage]);
  Response := FHttpClient.Get(URL, nil, [TNameValuePair.Create('Authorization',
    FAuthHeader)]);

  if Response.StatusCode = 200 then
  begin
    JSON := TJSONObject.ParseJSONValue(Response.ContentAsString(TEncoding.UTF8))
      as TJSONObject;
    try
      Result := ParseSearchResults(JSON);
    finally
      JSON.Free;
    end;
  end
  else
    raise Exception.CreateFmt('Error %d: %s',
      [Response.StatusCode, Response.StatusText]);
end;

function TDiscogsClient.GetRelease(ReleaseID: Integer): TJSONObject;
var
  URL: string;
  Response: IHTTPResponse;
  releasedump: TStrings;
begin
  releasedump := TStringlist.Create;
  URL := Format('%sreleases/%d', [FBaseURL, ReleaseID]);
  Response := FHttpClient.Get(URL, nil, [TNameValuePair.Create('Authorization',
    FAuthHeader)]);

  if Response.StatusCode = 200 then
  begin
    releasedump.Text := Response.ContentAsString(TEncoding.UTF8);
    releasedump.SaveToFile('releasedump.json');
    Result := TJSONObject.ParseJSONValue
      (Response.ContentAsString(TEncoding.UTF8)) as TJSONObject
  end
  else
    raise Exception.CreateFmt('Error %d: %s',
      [Response.StatusCode, Response.StatusText]);
  end;

function TDiscogsClient.GetArtist(ArtistID: Integer): TJSONObject;
var
  URL: string;
  Response: IHTTPResponse;
begin
  URL := Format('%sartists/%d', [FBaseURL, ArtistID]);
  Response := FHttpClient.Get(URL, nil, [TNameValuePair.Create('Authorization',
    FAuthHeader)]);

  if Response.StatusCode = 200 then
    Result := TJSONObject.ParseJSONValue
      (Response.ContentAsString(TEncoding.UTF8)) as TJSONObject
  else
    raise Exception.CreateFmt('Error %d: %s',
      [Response.StatusCode, Response.StatusText]);
end;

function TDiscogsClient.GetLabel(LabelID: Integer): TJSONObject;
var
  URL: string;
  Response: IHTTPResponse;
begin
  URL := Format('%slabels/%d', [FBaseURL, LabelID]);
  Response := FHttpClient.Get(URL, nil, [TNameValuePair.Create('Authorization',
    FAuthHeader)]);

  if Response.StatusCode = 200 then
    Result := TJSONObject.ParseJSONValue
      (Response.ContentAsString(TEncoding.UTF8)) as TJSONObject
  else
    raise Exception.CreateFmt('Error %d: %s',
      [Response.StatusCode, Response.StatusText]);
end;

function TDiscogsClient.GetImage(const ImageURL: string): TMemoryStream;
var
  Response: IHTTPResponse;
begin
  Result := TMemoryStream.Create;
  try
    Response := FHttpClient.Get(ImageURL, Result, [TNameValuePair.Create('Authorization', FAuthHeader)]);
    if Response.StatusCode = 200 then
      Result.Position := 0 // Reset stream position after download
    else
    begin
      FreeAndNil(Result);
      raise Exception.CreateFmt('Error %d: %s', [Response.StatusCode, Response.StatusText]);
    end;
  except
    Result.Free;
    raise;
  end;
end;

function ExtractFilenameFromURL(const URL: string): string;
var
  URI: TURI;
  PathSegments: TArray<string>;
  i: Integer;
  DocumentPart: string;
begin
  URI := TURI.Create(URL);
  // Split path and get last non-empty segment
  PathSegments := URI.Path.Split(['/']);
  DocumentPart := '';
  
  // Find last non-empty path segment
  for i := High(PathSegments) downto 0 do
  begin
    if PathSegments[i] <> '' then
    begin
      DocumentPart := PathSegments[i];
      Break;
    end;
  end;

  // Remove query parameters and fragments
  i := Pos('?', DocumentPart);
  if i > 0 then
    DocumentPart := Copy(DocumentPart, 1, i - 1);
    
  i := Pos('#', DocumentPart);
  if i > 0 then
    DocumentPart := Copy(DocumentPart, 1, i - 1);

  Result := DocumentPart;
end;

constructor TDiscogsSearchResponse.Create;
begin
  inherited;
  Results := TDiscogsSearchResultList.Create;
end;

destructor TDiscogsSearchResponse.Destroy;
begin
  Results.Free;
  inherited;
end;

procedure TDiscogsClient.PopulateLabelRecord(var ALabel: TRecordLabel; JsonResponse: TJSONValue);
var
  LabelObj: TJSONObject;
  UrlsArray: TJSONArray;
  i: Integer;
  DateStr: string;
  ParentLabelObj: TJSONObject;
begin
  LabelObj := JsonResponse as TJSONObject;

  ALabel.name := ParseJSONStringValue(LabelObj, 'name');
  ALabel.catno := ParseJSONStringValue(LabelObj, 'catno');
  ALabel.resource_url := ParseJSONStringValue(LabelObj, 'resource_url');
  ALabel.thumbnail_url := ParseJSONStringValue(LabelObj, 'thumbnail_url');
  ALabel.profile := ParseJSONStringValue(LabelObj, 'profile');

  // Parse dates
  DateStr := ParseJSONStringValue(LabelObj, 'date_added');
  if DateStr <> '' then
    ALabel.date_added := ISO8601ToDate(DateStr);

  DateStr := ParseJSONStringValue(LabelObj, 'date_changed');
  if DateStr <> '' then
    ALabel.date_changed := ISO8601ToDate(DateStr);

  // Parse URLs array
  UrlsArray := GetJSONArray(LabelObj, 'urls');
  if Assigned(UrlsArray) then
  begin
    SetLength(ALabel.urls, UrlsArray.Count);
    for i := 0 to UrlsArray.Count - 1 do
      ALabel.urls[i] := UrlsArray.Items[i].Value;
  end;

  // Parse parent label
  if LabelObj.TryGetValue<TJSONObject>('parent_label', ParentLabelObj) then
  begin
    ALabel.parent_label.ID := ParentLabelObj.GetValue<Integer>('id');
    ALabel.parent_label.name := ParseJSONStringValue(ParentLabelObj, 'name');
    ALabel.parent_label.resource_url := ParseJSONStringValue(ParentLabelObj, 'resource_url');
  end
  else
  begin
    ALabel.parent_label.ID := 0;
    ALabel.parent_label.name := '';
    ALabel.parent_label.resource_url := '';
  end;
end;

function ISO8601ToDate(const ISOStr: string): TDateTime;
var
  FormatSettings: TFormatSettings;
  DateStr: string;
begin
  FormatSettings := TFormatSettings.Create;
  FormatSettings.DateSeparator := '-';
  FormatSettings.TimeSeparator := ':';
  FormatSettings.ShortDateFormat := 'yyyy-mm-dd';
  FormatSettings.ShortTimeFormat := 'hh:nn:ss';

  DateStr := StringReplace(ISOStr, 'T', ' ', []);
  DateStr := StringReplace(DateStr, 'Z', '', [rfReplaceAll]);
  
  if not TryStrToDateTime(DateStr, Result, FormatSettings) then
    Result := 0;
end;

constructor TDiscogsLabelReleasesResponse.Create;
begin
  inherited;
  Releases := TList<TLabelRelease>.Create;
end;

destructor TDiscogsLabelReleasesResponse.Destroy;
begin
  Releases.Free;
  inherited;
end;

function TDiscogsClient.GetLabelReleases(LabelID: Integer; Page: Integer = 1; PerPage: Integer = 100): TDiscogsLabelReleasesResponse;
var
  URL: string;
  Response: IHTTPResponse;
  JSON: TJSONObject;
begin
  URL := Format('%slabels/%d/releases?page=%d&per_page=%d', [FBaseURL, LabelID, Page, PerPage]);
  Response := FHttpClient.Get(URL, nil, [TNameValuePair.Create('Authorization', FAuthHeader)]);

  if Response.StatusCode = 200 then
  begin
    JSON := TJSONObject.ParseJSONValue(Response.ContentAsString(TEncoding.UTF8)) as TJSONObject;
    try
      Result := ParseLabelReleases(JSON);
    finally
      JSON.Free;
    end;
  end
  else
    raise Exception.CreateFmt('Error %d: %s', [Response.StatusCode, Response.StatusText]);
end;

function TDiscogsClient.ParseLabelReleases(const JSON: TJSONObject): TDiscogsLabelReleasesResponse;
var
  ReleasesArray: TJSONArray;
  ReleaseObj: TJSONObject;
  PaginationObj: TJSONObject;
  i: Integer;
  Release: TLabelRelease;
begin
  Result := TDiscogsLabelReleasesResponse.Create;

  // Parse pagination
  PaginationObj := JSON.GetValue<TJSONObject>('pagination');
  if Assigned(PaginationObj) then
  begin
    Result.Page := PaginationObj.GetValue<Integer>('page');
    Result.Pages := PaginationObj.GetValue<Integer>('pages');
    Result.Items := PaginationObj.GetValue<Integer>('items');
    Result.PerPage := PaginationObj.GetValue<Integer>('per_page');
  end;

  // Parse releases
  ReleasesArray := JSON.GetValue<TJSONArray>('releases');
  for i := 0 to ReleasesArray.Count - 1 do
  begin
    ReleaseObj := ReleasesArray.Items[i] as TJSONObject;
    
    Release.ID := ReleaseObj.GetValue<Integer>('id');
    Release.Title := ParseJSONStringValue(ReleaseObj, 'title');
    Release.Year := ReleaseObj.GetValue<Integer>('year');
    Release.Format := ParseJSONStringValue(ReleaseObj, 'format');
    Release.Catno := ParseJSONStringValue(ReleaseObj, 'catno');
    Release.Artist := ParseJSONStringValue(ReleaseObj, 'artist');
    Release.ResourceURL := ParseJSONStringValue(ReleaseObj, 'resource_url');
    Release.Thumb := ParseJSONStringValue(ReleaseObj, 'thumb');

    Result.Releases.Add(Release);
  end;
end;

procedure AddReleaseToList(var ReleaseList: TReleaseList; const Release: TRelease);
begin
  if not Assigned(ReleaseList) then
    ReleaseList := TReleaseList.Create;
  ReleaseList.Add(Release);
end;

function SaveReleasesToFile(const Releases: TReleaseList; const Filename: string): Boolean;
var
  Stream: TFileStream;
  Writer: TWriter;
  i, j: Integer;
begin
  Result := False;
  try
    Stream := TFileStream.Create(Filename, fmCreate);
    try
      Writer := TWriter.Create(Stream, 4096);
      try
        Writer.WriteInteger(Releases.Count);
        for i := 0 to Releases.Count - 1 do
        begin
          Writer.WriteInteger(Releases[i].ID);
          Writer.WriteString(Releases[i].Title);
          Writer.WriteString(Releases[i].status);
          Writer.WriteInteger(Releases[i].year);
          Writer.WriteString(Releases[i].resource_url);
          Writer.WriteString(Releases[i].URI);
          Writer.WriteString(Releases[i].artists_sort);
          Writer.WriteDouble(Releases[i].community_rating);
          Writer.WriteInteger(Releases[i].community_count);
          Writer.WriteString(Releases[i].Country);
          Writer.WriteString(Releases[i].released);
          Writer.WriteString(Releases[i].notes);
          Writer.WriteString(Releases[i].thumb);

          // Write artists array
          Writer.WriteInteger(Length(Releases[i].artists));
          for j := 0 to High(Releases[i].artists) do
          begin
            Writer.WriteInteger(Releases[i].artists[j].ID);
            Writer.WriteString(Releases[i].artists[j].name);
            Writer.WriteString(Releases[i].artists[j].resource_url);
            Writer.WriteString(Releases[i].artists[j].thumbnail_url);
          end;

          // Write labels array
          Writer.WriteInteger(Length(Releases[i].labels));
          for j := 0 to High(Releases[i].labels) do
          begin
            Writer.WriteString(Releases[i].labels[j].name);
            Writer.WriteString(Releases[i].labels[j].catno);
            Writer.WriteString(Releases[i].labels[j].resource_url);
            Writer.WriteString(Releases[i].labels[j].thumbnail_url);
            Writer.WriteString(Releases[i].labels[j].profile);
            Writer.WriteString(Releases[i].labels[j].parent_label.name);
            Writer.WriteString(Releases[i].labels[j].contact_info);
            Writer.WriteString(Releases[i].labels[j].data_quality);
          //  Writer.WriteDate(labels[j].date_added);
          //  Writer.WriteDate(labels[j].date_changed);
            
            // Write label URLs
            Writer.WriteInteger(Length(Releases[i].labels[j].urls));
            for var url in Releases[i].labels[j].urls do
              Writer.WriteString(url);
          end;

          // Write formats array
          Writer.WriteInteger(Length(Releases[i].formats));
          for j := 0 to High(Releases[i].formats) do
            Writer.WriteString(Releases[i].formats[j]);

          // Write videos array
          Writer.WriteInteger(Length(Releases[i].videos));
          for j := 0 to High(Releases[i].videos) do
          begin
            Writer.WriteString(Releases[i].videos[j].URI);
            Writer.WriteString(Releases[i].videos[j].Title);
            Writer.WriteString(Releases[i].videos[j].description);
            Writer.WriteInteger(Releases[i].videos[j].duration);
          end;

          // Write genres array
          Writer.WriteInteger(Length(Releases[i].genres));
          for j := 0 to High(Releases[i].genres) do
            Writer.WriteString(Releases[i].genres[j]);

          // Write styles array
          Writer.WriteInteger(Length(Releases[i].styles));
          for j := 0 to High(Releases[i].styles) do
            Writer.WriteString(Releases[i].styles[j]);

          // Write tracklist
          Writer.WriteInteger(Length(Releases[i].tracklist));
          for j := 0 to High(Releases[i].tracklist) do
          begin
            Writer.WriteString(Releases[i].tracklist[j].position);
            Writer.WriteString(Releases[i].tracklist[j].Title);
            Writer.WriteString(Releases[i].tracklist[j].duration);

            // Write track artists
            Writer.WriteInteger(Length(Releases[i].tracklist[j].artists));
            for var artist in Releases[i].tracklist[j].artists do
            begin
              Writer.WriteInteger(artist.ID);
              Writer.WriteString(artist.name);
              Writer.WriteString(artist.resource_url);
              Writer.WriteString(artist.thumbnail_url);
            end;

            // Write extra artists
            Writer.WriteInteger(Length(Releases[i].tracklist[j].extraartists));
            for var artist in Releases[i].tracklist[j].extraartists do
            begin
              Writer.WriteInteger(artist.ID);
              Writer.WriteString(artist.name);
              Writer.WriteString(artist.resource_url);
              Writer.WriteString(artist.thumbnail_url);
            end;
          end;

          // Write images array
          Writer.WriteInteger(Length(Releases[i].images));
          for j := 0 to High(Releases[i].images) do
            Writer.WriteString(Releases[i].images[j]);
        end;
      finally
        Writer.Free;
      end;
    finally
      Stream.Free;
    end;
    Result := True;
  except
    on E: Exception do
      ShowMessage('Error saving releases: ' + E.Message);
  end;
end;

function LoadReleasesFromFile(const Filename: string): TReleaseList;
var
  Stream: TFileStream;
  Reader: TReader;
  i, Count, j, k: Integer;
  Release: TRelease;
  Artist: TArtist;
  TheLabel: TRecordLabel;
  Video: TVideo;
  Track: TTrack;
begin
  Result := TReleaseList.Create;
  try
    if not TFile.Exists(Filename) then Exit;

    Stream := TFileStream.Create(Filename, fmOpenRead);
    try
      Reader := TReader.Create(Stream, 4096);
      try
        Count := Reader.ReadInteger;
        debugmsg('Count: '+inttostr(count));
          for i := 0 to Count - 1 do
        begin
          // Read main release fields
          Release.ID := Reader.ReadInteger;
          debugmsg('Loaded ID: '+inttostr(release.id));
          Release.Title := Reader.ReadString;
          debugmsg('Title: '+release.title);
          Release.status := Reader.ReadString;
          debugmsg('Status: '+release.status);
          Release.year := Reader.ReadInteger;
          debugmsg('Year: '+inttostr(release.year));
          Release.resource_url := Reader.ReadString;
          debugmsg('Resource URL: '+release.resource_url);
          Release.URI := Reader.ReadString;
          debugmsg('URI: '+release.URI);
          Release.artists_sort := Reader.ReadString;
          debugmsg('Artists: '+release.artists_sort);
          Release.community_rating := Reader.ReadDouble;
          Release.community_count := Reader.ReadInteger;
          Release.Country := Reader.ReadString;
          Release.released := Reader.ReadString;
          Release.notes := Reader.ReadString;
          Release.thumb := Reader.ReadString;

          // Read artists array
          SetLength(Release.artists, Reader.ReadInteger);
          for j := 0 to High(Release.artists) do
          begin
            Release.artists[j].ID := Reader.ReadInteger;
            Release.artists[j].name := Reader.ReadString;
            Release.artists[j].resource_url := Reader.ReadString;
            Release.artists[j].thumbnail_url := Reader.ReadString;
          end;

          // Read labels array
          SetLength(Release.labels, Reader.ReadInteger);
          for j := 0 to High(Release.labels) do
          begin
         Release.labels[j].name := Reader.ReadString;
              debugmsg('Label: '+release.labels[j].name);
            Release.labels[j].catno := Reader.ReadString;
             debugmsg('CatNo: '+release.labels[j].catno);
             Release.labels[j].resource_url := Reader.ReadString;
            Release.labels[j].thumbnail_url := Reader.ReadString;
            Release.labels[j].profile := Reader.ReadString;
          //  Release.labels[j].parent_label.ID := Reader.ReadInteger;
            Release.labels[j].parent_label.name := Reader.ReadString;
            Release.labels[j].parent_label.resource_url := Reader.ReadString;
            Release.labels[j].data_quality := Reader.ReadString;
         //   Release.labels[j].date_added := Reader.ReadDate;
         //   debugmsg('Date_Added: '+datetostr(release.labels[j].date_added));
          //  Release.labels[j].date_changed := Reader.ReadDate;
          //  debugmsg('Date_Changed: '+datetostr(release.labels[j].date_changed));
         //
            // Read label URLs
            SetLength(Release.labels[j].urls, Reader.ReadInteger);
            for k := 0 to High(Release.labels[j].urls) do
              Release.labels[j].urls[k] := Reader.ReadString;
          end;

          // Read formats array
          SetLength(Release.formats, Reader.ReadInteger);
          for j := 0 to High(Release.formats) do
            Release.formats[j] := Reader.ReadString;

          // Read videos array
          SetLength(Release.videos, Reader.ReadInteger);
          for j := 0 to High(Release.videos) do
          begin
            Release.videos[j].URI := Reader.ReadString;
            Release.videos[j].Title := Reader.ReadString;
            Release.videos[j].description := Reader.ReadString;
            Release.videos[j].duration := Reader.ReadInteger;
          end;

          // Read genres array
          SetLength(Release.genres, Reader.ReadInteger);
          for j := 0 to High(Release.genres) do
            Release.genres[j] := Reader.ReadString;

          // Read styles array
          SetLength(Release.styles, Reader.ReadInteger);
          for j := 0 to High(Release.styles) do
            Release.styles[j] := Reader.ReadString;

          // Read tracklist
          SetLength(Release.tracklist, Reader.ReadInteger);
          for j := 0 to High(Release.tracklist) do
          begin
            Release.tracklist[j].position := Reader.ReadString;
            Release.tracklist[j].Title := Reader.ReadString;
            Release.tracklist[j].duration := Reader.ReadString;

            // Read track artists
            SetLength(Release.tracklist[j].artists, Reader.ReadInteger);
            for k := 0 to High(Release.tracklist[j].artists) do
            begin
              Release.tracklist[j].artists[k].ID := Reader.ReadInteger;
              Release.tracklist[j].artists[k].name := Reader.ReadString;
              Release.tracklist[j].artists[k].resource_url := Reader.ReadString;
              Release.tracklist[j].artists[k].thumbnail_url := Reader.ReadString;
            end;

            // Read extra artists
            SetLength(Release.tracklist[j].extraartists, Reader.ReadInteger);
            for k := 0 to High(Release.tracklist[j].extraartists) do
            begin
              Release.tracklist[j].extraartists[k].ID := Reader.ReadInteger;
              Release.tracklist[j].extraartists[k].name := Reader.ReadString;
              Release.tracklist[j].extraartists[k].resource_url := Reader.ReadString;
              Release.tracklist[j].extraartists[k].thumbnail_url := Reader.ReadString;
            end;
          end;

          // Read images array
          SetLength(Release.images, Reader.ReadInteger);
          for j := 0 to High(Release.images) do
            Release.images[j] := Reader.ReadString;

          Result.Add(Release);
        end;
      finally
        Reader.Free;
      end;
    finally
      Stream.Free;
    end;
  except
    on E: Exception do
    begin
      ShowMessage('Error loading releases: ' + E.Message);
      Result.Free;
      Result := nil;
    end;
  end;
end;

procedure TDiscogsClient.PopulateArtistInfo(var ArtistInfo: TArtistInfo; JsonResponse: TJSONValue);
var
  ArtistObj: TJSONObject;
  UrlsArray, AliasesArray, GroupsArray, MembersArray, ImagesArray: TJSONArray;
  i: Integer;
  DateStr: string;
begin
  ArtistObj := JsonResponse as TJSONObject;

  ArtistInfo.ID := ArtistObj.GetValue<Integer>('id');
  ArtistInfo.name := ParseJSONStringValue(ArtistObj, 'name');
  ArtistInfo.profile := ParseJSONStringValue(ArtistObj, 'profile');
  ArtistInfo.realname := ParseJSONStringValue(ArtistObj, 'realname');
  ArtistInfo.resource_url := ParseJSONStringValue(ArtistObj, 'resource_url');
  ArtistInfo.data_quality := ParseJSONStringValue(ArtistObj, 'data_quality');

  // Parse dates
  DateStr := ParseJSONStringValue(ArtistObj, 'date_added');
  if DateStr <> '' then
    ArtistInfo.date_added := ISO8601ToDate(DateStr);
    
  DateStr := ParseJSONStringValue(ArtistObj, 'date_changed');
  if DateStr <> '' then
    ArtistInfo.date_changed := ISO8601ToDate(DateStr);

  // Parse URLs
  UrlsArray := GetJSONArray(ArtistObj, 'urls');
  if Assigned(UrlsArray) then
  begin
    SetLength(ArtistInfo.urls, UrlsArray.Count);
    for i := 0 to UrlsArray.Count - 1 do
      ArtistInfo.urls[i] := UrlsArray.Items[i].Value;
  end;

  // Parse aliases
  AliasesArray := GetJSONArray(ArtistObj, 'aliases');
  if Assigned(AliasesArray) then
  begin
    SetLength(ArtistInfo.aliases, AliasesArray.Count);
    for i := 0 to AliasesArray.Count - 1 do
      ArtistInfo.aliases[i] := ParseJSONStringValue(AliasesArray.Items[i] as TJSONObject, 'name');
  end;

  // Parse groups
  GroupsArray := GetJSONArray(ArtistObj, 'groups');
  if Assigned(GroupsArray) then
  begin
    SetLength(ArtistInfo.groups, GroupsArray.Count);
    for i := 0 to GroupsArray.Count - 1 do
      ArtistInfo.groups[i] := ParseJSONStringValue(GroupsArray.Items[i] as TJSONObject, 'name');
  end;

  // Parse members
  MembersArray := GetJSONArray(ArtistObj, 'members');
  if Assigned(MembersArray) then
  begin
    SetLength(ArtistInfo.members, MembersArray.Count);
    for i := 0 to MembersArray.Count - 1 do
      ArtistInfo.members[i] := ParseJSONStringValue(MembersArray.Items[i] as TJSONObject, 'name');
  end;

  // Parse images
  ImagesArray := GetJSONArray(ArtistObj, 'images');
  if Assigned(ImagesArray) then
  begin
    SetLength(ArtistInfo.images, ImagesArray.Count);
    for i := 0 to ImagesArray.Count - 1 do
      ArtistInfo.images[i] := ParseJSONStringValue(ImagesArray.Items[i] as TJSONObject, 'uri');
  end;
end;

function MembersToCommaSeparatedList(const Members: TArray<string>): string;
begin
  Result := ArrayToCommaSeparatedList(Members);
end;

end.
