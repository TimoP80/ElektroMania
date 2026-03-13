program TestArtistParsers;

(*
  Test Program for Artist/Band Data Parsers
  ------------------------------------------
  
  Tests the XML and JSON parsers for artist and band data.
  Loads sample data files and displays the parsed information.
*)

{$APPTYPE CONSOLE}

uses
  System.SysUtils,
  System.Classes,
  System.Math,
  ArtistBandData in 'ArtistBandData.pas',
  ArtistBandXML in 'ArtistBandXML.pas',
  ArtistBandJSON in 'ArtistBandJSON.pas';

var
  Artist: TArtistBandData;
  ErrorLog: TStringList;
  i: Integer;
  GamePath: string;

procedure PrintSeparator;
begin
  WriteLn('================================================================');
end;

procedure PrintArtistInfo(const Artist: TArtistBandData);
var
  i: Integer;
  ActiveMembers, AwardsWon: TArray<TBandMember>;
  Awards: TArray<TAward>;
begin
  PrintSeparator;
  WriteLn('ARTIST/BAND INFORMATION');
  PrintSeparator;
  
  WriteLn('ID: ', Artist.ID);
  WriteLn('Name: ', Artist.Name);
  
  if Artist.RealName <> '' then
    WriteLn('Real Name: ', Artist.RealName);
    
  if Artist.IsBand then
    WriteLn('Type: Band')
  else
    WriteLn('Type: Solo Artist');
    
  WriteLn('Country: ', Artist.Country);
  WriteLn('City: ', Artist.City);
  
  if Artist.FormedYear > 0 then
    WriteLn('Formed: ', Artist.FormedYear);
    
  if not Artist.IsActive then
  begin
    WriteLn('Status: Inactive');
    if Artist.DisbandedYear > 0 then
      WriteLn('Disbanded: ', Artist.DisbandedYear);
  end
  else
    WriteLn('Status: Active');
    
  WriteLn;
  WriteLn('BIOGRAPHY:');
  WriteLn(Artist.Biography);
  WriteLn;
  
  // Genres
  if Artist.GenreCount > 0 then
  begin
    WriteLn('GENRES (', Artist.GenreCount, '):');
    for i := 0 to Artist.GenreCount - 1 do
    begin
      Write('  - ', Artist.Genres[i].Name);
      if Artist.Genres[i].SubGenre <> '' then
        Write(' / ', Artist.Genres[i].SubGenre);
      WriteLn;
    end;
    WriteLn;
  end;
  
  // Members (for bands)
  if Artist.IsBand and (Artist.MemberCount > 0) then
  begin
    WriteLn('BAND MEMBERS (', Artist.MemberCount, '):');
    for i := 0 to Artist.MemberCount - 1 do
    begin
      Write('  - ', Artist.Members[i].Name, ' (', Artist.Members[i].Role, ')');
      if Artist.Members[i].JoinedYear > 0 then
        Write(' - Joined: ', Artist.Members[i].JoinedYear);
      if Artist.Members[i].LeftYear > 0 then
        Write(', Left: ', Artist.Members[i].LeftYear);
      if Artist.Members[i].IsActive then
        Write(' [ACTIVE]')
      else
        Write(' [INACTIVE]');
      WriteLn;
    end;
    WriteLn;
  end;
  
  // Releases
  WriteLn('RELEASES (', Artist.ReleaseCount, '):');
  WriteLn('  Albums: ', Artist.TotalAlbums);
  WriteLn('  Singles: ', Artist.TotalSingles);
  WriteLn('  EPs: ', Artist.TotalEPs);
  WriteLn;
  
  if Artist.ReleaseCount > 0 then
  begin
    WriteLn('  Recent Releases:');
    for i := 0 to Min(9, Artist.ReleaseCount - 1) do
    begin
      WriteLn('    ', Artist.Releases[i].Year, ' - ', 
              Artist.Releases[i].Title, ' (', 
              Artist.Releases[i].ReleaseType, ')');
    end;
    WriteLn;
  end;
  
  // Awards
  if Artist.AwardCount > 0 then
  begin
    Awards := GetAwardsWon(Artist);
    WriteLn('AWARDS WON (', Length(Awards), ' of ', Artist.AwardCount, ' total):');
    for i := 0 to High(Awards) do
    begin
      WriteLn('  ', Awards[i].Year, ' - ', Awards[i].Name, 
              ' (', Awards[i].Category, ')');
    end;
    WriteLn;
  end;
  
  // Social Media
  WriteLn('SOCIAL MEDIA:');
  if Artist.SocialMedia.Website <> '' then
    WriteLn('  Website: ', Artist.SocialMedia.Website);
  if Artist.SocialMedia.Facebook <> '' then
    WriteLn('  Facebook: ', Artist.SocialMedia.Facebook);
  if Artist.SocialMedia.Twitter <> '' then
    WriteLn('  Twitter: ', Artist.SocialMedia.Twitter);
  if Artist.SocialMedia.Instagram <> '' then
    WriteLn('  Instagram: ', Artist.SocialMedia.Instagram);
  if Artist.SocialMedia.Spotify <> '' then
    WriteLn('  Spotify: ', Artist.SocialMedia.Spotify);
  WriteLn;
  
  // Additional Info
  if Artist.RecordLabel <> '' then
    WriteLn('Record Label: ', Artist.RecordLabel);
  if Artist.Manager <> '' then
    WriteLn('Manager: ', Artist.Manager);
  if Artist.BookingAgent <> '' then
    WriteLn('Booking Agent: ', Artist.BookingAgent);
    
  WriteLn;
  WriteLn('Data Source: ', Artist.DataSource);
  
  PrintSeparator;
end;

begin
  try
    GamePath := ExtractFilePath(ParamStr(0));
    if Pos('src\Main', GamePath) > 0 then
      GamePath := ExtractFilePath(ExcludeTrailingPathDelimiter(
                  ExtractFilePath(ExcludeTrailingPathDelimiter(GamePath))));
    
    WriteLn('ElektroMania - Artist/Band Data Parser Test');
    WriteLn('Game Path: ', GamePath);
    WriteLn;
    
    ErrorLog := TStringList.Create;
    try
      // Test 1: Load Armin van Buuren from XML
      WriteLn('TEST 1: Loading Armin van Buuren from XML...');
      WriteLn;
      
      if LoadArtistFromXML(GamePath + 'ArtistData\Armin_van_Buuren.xml', Artist, ErrorLog) then
      begin
        WriteLn('SUCCESS: XML loaded successfully');
        PrintArtistInfo(Artist);
      end
      else
      begin
        WriteLn('ERROR: Failed to load XML');
        for i := 0 to ErrorLog.Count - 1 do
          WriteLn('  ', ErrorLog[i]);
      end;
      
      WriteLn;
      WriteLn('Press ENTER to continue...');
      ReadLn;
      
      // Test 2: Load Armin van Buuren from JSON
      ErrorLog.Clear;
      WriteLn('TEST 2: Loading Armin van Buuren from JSON...');
      WriteLn;
      
      if LoadArtistFromJSON(GamePath + 'ArtistData\Armin_van_Buuren.json', Artist, ErrorLog) then
      begin
        WriteLn('SUCCESS: JSON loaded successfully');
        PrintArtistInfo(Artist);
      end
      else
      begin
        WriteLn('ERROR: Failed to load JSON');
        for i := 0 to ErrorLog.Count - 1 do
          WriteLn('  ', ErrorLog[i]);
      end;
      
      WriteLn;
      WriteLn('Press ENTER to continue...');
      ReadLn;
      
      // Test 3: Load Daft Punk from XML
      ErrorLog.Clear;
      WriteLn('TEST 3: Loading Daft Punk from XML...');
      WriteLn;
      
      if LoadArtistFromXML(GamePath + 'ArtistData\Daft_Punk.xml', Artist, ErrorLog) then
      begin
        WriteLn('SUCCESS: XML loaded successfully');
        PrintArtistInfo(Artist);
      end
      else
      begin
        WriteLn('ERROR: Failed to load XML');
        for i := 0 to ErrorLog.Count - 1 do
          WriteLn('  ', ErrorLog[i]);
      end;
      
      WriteLn;
      WriteLn('Press ENTER to continue...');
      ReadLn;
      
      // Test 4: Load Daft Punk from JSON
      ErrorLog.Clear;
      WriteLn('TEST 4: Loading Daft Punk from JSON...');
      WriteLn;
      
      if LoadArtistFromJSON(GamePath + 'ArtistData\Daft_Punk.json', Artist, ErrorLog) then
      begin
        WriteLn('SUCCESS: JSON loaded successfully');
        PrintArtistInfo(Artist);
      end
      else
      begin
        WriteLn('ERROR: Failed to load JSON');
        for i := 0 to ErrorLog.Count - 1 do
          WriteLn('  ', ErrorLog[i]);
      end;
      
    finally
      ErrorLog.Free;
    end;
    
    WriteLn;
    WriteLn('All tests completed!');
    WriteLn('Press ENTER to exit...');
    ReadLn;
    
  except
    on E: Exception do
    begin
      WriteLn('EXCEPTION: ', E.ClassName, ': ', E.Message);
      ReadLn;
    end;
  end;
end.

