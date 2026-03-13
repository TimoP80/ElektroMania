unit ArtistBandData;

(*
  Artist and Band Data Structures
  --------------------------------
  
  Common data structures for artist and band information
  that can be used with both JSON and XML parsers.
  
  No external dependencies except standard Delphi units.
*)

interface

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  // Genre/Style information
  TGenreInfo = record
    Name: string;
    SubGenre: string;
  end;

  // Social media links
  TSocialMedia = record
    Website: string;
    Facebook: string;
    Twitter: string;
    Instagram: string;
    YouTube: string;
    SoundCloud: string;
    Spotify: string;
  end;

  // Band member information
  TBandMember = record
    Name: string;
    Role: string;              // e.g., "Vocals", "Guitar", "Drums"
    JoinedYear: Integer;
    LeftYear: Integer;         // 0 if still active
    IsActive: Boolean;
  end;

  // Album/Release reference
  TReleaseRef = record
    ID: string;
    Title: string;
    Year: Integer;
    ReleaseType: string;       // "Album", "EP", "Single", "Compilation"
  end;

  // Award information
  TAward = record
    Name: string;
    Year: Integer;
    Category: string;
    Won: Boolean;              // True if won, False if nominated
  end;

  // Artist/Band base data
  TArtistBandData = record
    // Basic Information
    ID: string;
    Name: string;
    RealName: string;          // Real name for solo artists
    IsBand: Boolean;           // True for bands, False for solo artists
    
    // Biography
    Biography: string;
    FormedYear: Integer;       // Year formed/started career
    DisbandedYear: Integer;    // 0 if still active
    IsActive: Boolean;
    
    // Location
    Country: string;
    City: string;
    
    // Genres and Styles
    Genres: array of TGenreInfo;
    GenreCount: Integer;
    
    // Band Members (for bands)
    Members: array of TBandMember;
    MemberCount: Integer;
    
    // Discography
    Releases: array of TReleaseRef;
    ReleaseCount: Integer;
    
    // Awards and Recognition
    Awards: array of TAward;
    AwardCount: Integer;
    
    // Social Media
    SocialMedia: TSocialMedia;
    
    // Additional Info
    RecordLabel: string;
    Manager: string;
    BookingAgent: string;
    
    // Statistics
    TotalAlbums: Integer;
    TotalSingles: Integer;
    TotalEPs: Integer;
    
    // Metadata
    CreatedDate: TDateTime;
    ModifiedDate: TDateTime;
    DataSource: string;        // "XML", "JSON", "Database", etc.
  end;

  // Collection of artists/bands
  TArtistBandCollection = record
    Artists: array of TArtistBandData;
    Count: Integer;
    CollectionName: string;
    Description: string;
  end;

// Helper functions for data manipulation
function CreateEmptyArtist: TArtistBandData;
function CreateEmptyBandMember: TBandMember;
function CreateEmptyGenreInfo: TGenreInfo;
function CreateEmptyReleaseRef: TReleaseRef;
function CreateEmptyAward: TAward;

// Validation functions
function IsValidArtist(const Artist: TArtistBandData): Boolean;
function GetArtistSummary(const Artist: TArtistBandData): string;

// Statistics functions
procedure CalculateStatistics(var Artist: TArtistBandData);
function GetActiveMembers(const Artist: TArtistBandData): TArray<TBandMember>;
function GetAwardsWon(const Artist: TArtistBandData): TArray<TAward>;

implementation

function CreateEmptyArtist: TArtistBandData;
begin
  Result := Default(TArtistBandData);
  Result.IsActive := True;
  Result.IsBand := False;
  Result.GenreCount := 0;
  Result.MemberCount := 0;
  Result.ReleaseCount := 0;
  Result.AwardCount := 0;
  Result.CreatedDate := Now;
  Result.ModifiedDate := Now;
end;

function CreateEmptyBandMember: TBandMember;
begin
  Result := Default(TBandMember);
  Result.IsActive := True;
  Result.LeftYear := 0;
end;

function CreateEmptyGenreInfo: TGenreInfo;
begin
  Result := Default(TGenreInfo);
end;

function CreateEmptyReleaseRef: TReleaseRef;
begin
  Result := Default(TReleaseRef);
end;

function CreateEmptyAward: TAward;
begin
  Result := Default(TAward);
  Result.Won := False;
end;

function IsValidArtist(const Artist: TArtistBandData): Boolean;
begin
  Result := (Artist.Name <> '') and (Artist.ID <> '');
end;

function GetArtistSummary(const Artist: TArtistBandData): string;
var
  TypeStr: string;
begin
  if Artist.IsBand then
    TypeStr := 'Band'
  else
    TypeStr := 'Artist';
    
  Result := Format('%s: %s (%s)', [TypeStr, Artist.Name, Artist.Country]);
  
  if Artist.FormedYear > 0 then
    Result := Result + Format(' - Formed: %d', [Artist.FormedYear]);
    
  if not Artist.IsActive then
  begin
    if Artist.DisbandedYear > 0 then
      Result := Result + Format(' - Disbanded: %d', [Artist.DisbandedYear])
    else
      Result := Result + ' - Inactive';
  end;
  
  Result := Result + Format(' - Releases: %d', [Artist.ReleaseCount]);
end;

procedure CalculateStatistics(var Artist: TArtistBandData);
var
  i: Integer;
begin
  Artist.TotalAlbums := 0;
  Artist.TotalSingles := 0;
  Artist.TotalEPs := 0;
  
  for i := 0 to High(Artist.Releases) do
  begin
    if Artist.Releases[i].ReleaseType = 'Album' then
      Inc(Artist.TotalAlbums)
    else if Artist.Releases[i].ReleaseType = 'Single' then
      Inc(Artist.TotalSingles)
    else if Artist.Releases[i].ReleaseType = 'EP' then
      Inc(Artist.TotalEPs);
  end;
end;

function GetActiveMembers(const Artist: TArtistBandData): TArray<TBandMember>;
var
  i, Count: Integer;
begin
  SetLength(Result, 0);
  Count := 0;
  
  for i := 0 to High(Artist.Members) do
  begin
    if Artist.Members[i].IsActive then
    begin
      SetLength(Result, Count + 1);
      Result[Count] := Artist.Members[i];
      Inc(Count);
    end;
  end;
end;

function GetAwardsWon(const Artist: TArtistBandData): TArray<TAward>;
var
  i, Count: Integer;
begin
  SetLength(Result, 0);
  Count := 0;
  
  for i := 0 to High(Artist.Awards) do
  begin
    if Artist.Awards[i].Won then
    begin
      SetLength(Result, Count + 1);
      Result[Count] := Artist.Awards[i];
      Inc(Count);
    end;
  end;
end;

end.

