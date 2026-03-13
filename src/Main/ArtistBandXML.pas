unit ArtistBandXML;

(*
  Artist and Band XML Parser
  ---------------------------
  
  Parses artist and band data from XML files.
  Uses the data structures defined in ArtistBandData.pas.
  
  Minimal dependencies - only standard Delphi XML units.
*)

interface

uses
  System.SysUtils, System.Classes, Xml.XMLIntf, Xml.XMLDoc, ArtistBandData;

// Main parsing functions
function LoadArtistFromXML(const FileName: string; out Artist: TArtistBandData; 
  ErrorLog: TStringList = nil): Boolean;
function LoadArtistCollectionFromXML(const FileName: string; 
  out Collection: TArtistBandCollection; ErrorLog: TStringList = nil): Boolean;

// Save functions
function SaveArtistToXML(const FileName: string; const Artist: TArtistBandData;
  ErrorLog: TStringList = nil): Boolean;
function SaveArtistCollectionToXML(const FileName: string; 
  const Collection: TArtistBandCollection; ErrorLog: TStringList = nil): Boolean;

// Helper functions
function GetXMLNodeText(Node: IXMLNode; const ChildName: string; 
  const DefaultValue: string = ''): string;
function GetXMLNodeInt(Node: IXMLNode; const ChildName: string; 
  const DefaultValue: Integer = 0): Integer;
function GetXMLNodeBool(Node: IXMLNode; const ChildName: string; 
  const DefaultValue: Boolean = False): Boolean;

implementation

function GetXMLNodeText(Node: IXMLNode; const ChildName: string; 
  const DefaultValue: string = ''): string;
var
  ChildNode: IXMLNode;
begin
  Result := DefaultValue;
  if not Assigned(Node) then Exit;
  
  ChildNode := Node.ChildNodes.FindNode(ChildName);
  if Assigned(ChildNode) then
    Result := ChildNode.Text;
end;

function GetXMLNodeInt(Node: IXMLNode; const ChildName: string; 
  const DefaultValue: Integer = 0): Integer;
var
  TextValue: string;
begin
  TextValue := GetXMLNodeText(Node, ChildName, IntToStr(DefaultValue));
  Result := StrToIntDef(TextValue, DefaultValue);
end;

function GetXMLNodeBool(Node: IXMLNode; const ChildName: string; 
  const DefaultValue: Boolean = False): Boolean;
var
  TextValue: string;
begin
  TextValue := GetXMLNodeText(Node, ChildName, '');
  if TextValue = '' then
    Result := DefaultValue
  else
    Result := SameText(TextValue, 'true') or SameText(TextValue, '1') or 
              SameText(TextValue, 'yes');
end;

function ParseGenres(Node: IXMLNode; out Genres: array of TGenreInfo): Integer;
var
  GenresNode, GenreNode: IXMLNode;
  i: Integer;
begin
  Result := 0;
  if not Assigned(Node) then Exit;
  
  GenresNode := Node.ChildNodes.FindNode('genres');
  if not Assigned(GenresNode) then Exit;
  
  for i := 0 to GenresNode.ChildNodes.Count - 1 do
  begin
    GenreNode := GenresNode.ChildNodes[i];
    if GenreNode.NodeName = 'genre' then
    begin
      if Result < Length(Genres) then
      begin
        Genres[Result].Name := GetXMLNodeText(GenreNode, 'name');
        Genres[Result].SubGenre := GetXMLNodeText(GenreNode, 'subgenre');
        Inc(Result);
      end;
    end;
  end;
end;

function ParseMembers(Node: IXMLNode; out Members: array of TBandMember): Integer;
var
  MembersNode, MemberNode: IXMLNode;
  i: Integer;
begin
  Result := 0;
  if not Assigned(Node) then Exit;
  
  MembersNode := Node.ChildNodes.FindNode('members');
  if not Assigned(MembersNode) then Exit;
  
  for i := 0 to MembersNode.ChildNodes.Count - 1 do
  begin
    MemberNode := MembersNode.ChildNodes[i];
    if MemberNode.NodeName = 'member' then
    begin
      if Result < Length(Members) then
      begin
        Members[Result].Name := GetXMLNodeText(MemberNode, 'name');
        Members[Result].Role := GetXMLNodeText(MemberNode, 'role');
        Members[Result].JoinedYear := GetXMLNodeInt(MemberNode, 'joined_year');
        Members[Result].LeftYear := GetXMLNodeInt(MemberNode, 'left_year', 0);
        Members[Result].IsActive := GetXMLNodeBool(MemberNode, 'is_active', True);
        Inc(Result);
      end;
    end;
  end;
end;

function ParseReleases(Node: IXMLNode; out Releases: array of TReleaseRef): Integer;
var
  ReleasesNode, ReleaseNode: IXMLNode;
  i: Integer;
begin
  Result := 0;
  if not Assigned(Node) then Exit;
  
  ReleasesNode := Node.ChildNodes.FindNode('releases');
  if not Assigned(ReleasesNode) then Exit;
  
  for i := 0 to ReleasesNode.ChildNodes.Count - 1 do
  begin
    ReleaseNode := ReleasesNode.ChildNodes[i];
    if ReleaseNode.NodeName = 'release' then
    begin
      if Result < Length(Releases) then
      begin
        Releases[Result].ID := GetXMLNodeText(ReleaseNode, 'id');
        Releases[Result].Title := GetXMLNodeText(ReleaseNode, 'title');
        Releases[Result].Year := GetXMLNodeInt(ReleaseNode, 'year');
        Releases[Result].ReleaseType := GetXMLNodeText(ReleaseNode, 'type', 'Album');
        Inc(Result);
      end;
    end;
  end;
end;

function ParseAwards(Node: IXMLNode; out Awards: array of TAward): Integer;
var
  AwardsNode, AwardNode: IXMLNode;
  i: Integer;
begin
  Result := 0;
  if not Assigned(Node) then Exit;
  
  AwardsNode := Node.ChildNodes.FindNode('awards');
  if not Assigned(AwardsNode) then Exit;
  
  for i := 0 to AwardsNode.ChildNodes.Count - 1 do
  begin
    AwardNode := AwardsNode.ChildNodes[i];
    if AwardNode.NodeName = 'award' then
    begin
      if Result < Length(Awards) then
      begin
        Awards[Result].Name := GetXMLNodeText(AwardNode, 'name');
        Awards[Result].Year := GetXMLNodeInt(AwardNode, 'year');
        Awards[Result].Category := GetXMLNodeText(AwardNode, 'category');
        Awards[Result].Won := GetXMLNodeBool(AwardNode, 'won', False);
        Inc(Result);
      end;
    end;
  end;
end;

function ParseSocialMedia(Node: IXMLNode; out SocialMedia: TSocialMedia): Boolean;
var
  SocialNode: IXMLNode;
begin
  Result := False;
  if not Assigned(Node) then Exit;
  
  SocialNode := Node.ChildNodes.FindNode('social_media');
  if not Assigned(SocialNode) then Exit;
  
  SocialMedia.Website := GetXMLNodeText(SocialNode, 'website');
  SocialMedia.Facebook := GetXMLNodeText(SocialNode, 'facebook');
  SocialMedia.Twitter := GetXMLNodeText(SocialNode, 'twitter');
  SocialMedia.Instagram := GetXMLNodeText(SocialNode, 'instagram');
  SocialMedia.YouTube := GetXMLNodeText(SocialNode, 'youtube');
  SocialMedia.SoundCloud := GetXMLNodeText(SocialNode, 'soundcloud');
  SocialMedia.Spotify := GetXMLNodeText(SocialNode, 'spotify');
  
  Result := True;
end;

function LoadArtistFromXML(const FileName: string; out Artist: TArtistBandData; 
  ErrorLog: TStringList = nil): Boolean;
var
  XMLDoc: IXMLDocument;
  RootNode, ArtistNode: IXMLNode;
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
    
    XMLDoc := TXMLDocument.Create(nil);
    try
      XMLDoc.LoadFromFile(FileName);
      XMLDoc.Active := True;
      
      RootNode := XMLDoc.DocumentElement;
      if not Assigned(RootNode) then
      begin
        if Assigned(ErrorLog) then
          ErrorLog.Add('No root element found');
        Exit;
      end;
      
      // Check if root is artist or if we need to find artist node
      if RootNode.NodeName = 'artist' then
        ArtistNode := RootNode
      else
        ArtistNode := RootNode.ChildNodes.FindNode('artist');
        
      if not Assigned(ArtistNode) then
      begin
        if Assigned(ErrorLog) then
          ErrorLog.Add('No artist node found');
        Exit;
      end;
      
      // Parse basic information
      Artist.ID := GetXMLNodeText(ArtistNode, 'id');
      Artist.Name := GetXMLNodeText(ArtistNode, 'name');
      Artist.RealName := GetXMLNodeText(ArtistNode, 'real_name');
      Artist.IsBand := GetXMLNodeBool(ArtistNode, 'is_band', False);
      
      // Biography
      Artist.Biography := GetXMLNodeText(ArtistNode, 'biography');
      Artist.FormedYear := GetXMLNodeInt(ArtistNode, 'formed_year');
      Artist.DisbandedYear := GetXMLNodeInt(ArtistNode, 'disbanded_year', 0);
      Artist.IsActive := GetXMLNodeBool(ArtistNode, 'is_active', True);
      
      // Location
      Artist.Country := GetXMLNodeText(ArtistNode, 'country');
      Artist.City := GetXMLNodeText(ArtistNode, 'city');
      
      // Parse genres
      SetLength(Artist.Genres, 50);
      Artist.GenreCount := ParseGenres(ArtistNode, Artist.Genres);
      SetLength(Artist.Genres, Artist.GenreCount);
      
      // Parse members
      SetLength(Artist.Members, 100);
      Artist.MemberCount := ParseMembers(ArtistNode, Artist.Members);
      SetLength(Artist.Members, Artist.MemberCount);
      
      // Parse releases
      SetLength(Artist.Releases, 500);
      Artist.ReleaseCount := ParseReleases(ArtistNode, Artist.Releases);
      SetLength(Artist.Releases, Artist.ReleaseCount);
      
      // Parse awards
      SetLength(Artist.Awards, 100);
      Artist.AwardCount := ParseAwards(ArtistNode, Artist.Awards);
      SetLength(Artist.Awards, Artist.AwardCount);
      
      // Parse social media
      ParseSocialMedia(ArtistNode, Artist.SocialMedia);
      
      // Additional info
      Artist.RecordLabel := GetXMLNodeText(ArtistNode, 'record_label');
      Artist.Manager := GetXMLNodeText(ArtistNode, 'manager');
      Artist.BookingAgent := GetXMLNodeText(ArtistNode, 'booking_agent');
      
      // Calculate statistics
      CalculateStatistics(Artist);
      
      Artist.DataSource := 'XML';
      Artist.ModifiedDate := Now;
      
      Result := True;
      
    finally
      XMLDoc := nil;
    end;
    
  except
    on E: Exception do
    begin
      if Assigned(ErrorLog) then
        ErrorLog.Add('Error loading XML: ' + E.Message);
      Result := False;
    end;
  end;
end;

function LoadArtistCollectionFromXML(const FileName: string; 
  out Collection: TArtistBandCollection; ErrorLog: TStringList = nil): Boolean;
begin
  // TODO: Implement collection loading
  Result := False;
  Collection.Count := 0;
  SetLength(Collection.Artists, 0);
end;

function SaveArtistToXML(const FileName: string; const Artist: TArtistBandData;
  ErrorLog: TStringList = nil): Boolean;
begin
  // TODO: Implement XML saving
  Result := False;
end;

function SaveArtistCollectionToXML(const FileName: string; 
  const Collection: TArtistBandCollection; ErrorLog: TStringList = nil): Boolean;
begin
  // TODO: Implement collection saving
  Result := False;
end;

end.

