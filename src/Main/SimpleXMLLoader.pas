unit SimpleXMLLoader;

(*
  Simple XML Data Loader - Standalone version with minimal dependencies
  This unit provides basic XML parsing for DiscoGS data files
  without requiring complex game structures.
*)

interface

uses
  System.SysUtils, System.Classes, System.Math, Xml.XMLIntf, Xml.XMLDoc;

type
  // Simple track record
  TSimpleTrack = record
    Position: string;
    Title: string;
    Artist: string;
    Duration: string;
  end;

  // Simple release record
  TSimpleRelease = record
    ID: string;
    Title: string;
    Artists: string;
    Country: string;
    Released: string;
    Genres: string;
    Styles: string;
    TrackCount: Integer;
    Tracks: array of TSimpleTrack;
  end;

  // Simple label data
  TSimpleLabelData = record
    LabelName: string;
    ReleaseCount: Integer;
    Releases: array of TSimpleRelease;
  end;

// Load DiscoGS XML file and extract basic data
function LoadDiscoGSXML(const FileName: string; out LabelData: TSimpleLabelData; ErrorMsg: TStrings = nil): Boolean;

// Get statistics from label data
procedure GetLabelStatistics(const LabelData: TSimpleLabelData; Stats: TStrings);

implementation

procedure LogError(const Msg: string; ErrorMsg: TStrings);
begin
  if Assigned(ErrorMsg) then
    ErrorMsg.Add('ERROR: ' + Msg);
end;

function LoadDiscoGSXML(const FileName: string; out LabelData: TSimpleLabelData; ErrorMsg: TStrings = nil): Boolean;
var
  XMLDoc: IXMLDocument;
  RootNode, LabelNode, ReleaseNode, TrackListNode, TrackNode: IXMLNode;
  ArtistsNode, ArtistNode, GenresNode, GenreNode, StylesNode, StyleNode: IXMLNode;
  i, j, k: Integer;
  Release: TSimpleRelease;
  Track: TSimpleTrack;
  ArtistsList, GenresList, StylesList: TStringList;
begin
  Result := False;
  
  try
    // Check if file exists
    if not FileExists(FileName) then
    begin
      LogError('File not found: ' + FileName, ErrorMsg);
      Exit;
    end;

    // Create XML document
    XMLDoc := TXMLDocument.Create(nil);
    try
      XMLDoc.LoadFromFile(FileName);
      XMLDoc.Active := True;

      // Get root node
      RootNode := XMLDoc.DocumentElement;
      if not Assigned(RootNode) then
      begin
        LogError('No root node found in XML', ErrorMsg);
        Exit;
      end;

      // Get label name
      LabelNode := RootNode.ChildNodes.FindNode('label');
      if Assigned(LabelNode) then
      begin
        if Assigned(LabelNode.ChildNodes.FindNode('name')) then
          LabelData.LabelName := LabelNode.ChildNodes['name'].Text
        else
          LabelData.LabelName := 'Unknown Label';
      end
      else
        LabelData.LabelName := 'Unknown Label';

      // Count releases
      LabelData.ReleaseCount := 0;
      for i := 0 to RootNode.ChildNodes.Count - 1 do
      begin
        if RootNode.ChildNodes[i].NodeName = 'release' then
          Inc(LabelData.ReleaseCount);
      end;

      // Allocate releases array
      SetLength(LabelData.Releases, LabelData.ReleaseCount);

      // Parse releases
      j := 0;
      for i := 0 to RootNode.ChildNodes.Count - 1 do
      begin
        ReleaseNode := RootNode.ChildNodes[i];
        if ReleaseNode.NodeName <> 'release' then
          Continue;

        Release := Default(TSimpleRelease);

        // Get release ID
        if ReleaseNode.HasAttribute('id') then
          Release.ID := ReleaseNode.Attributes['id']
        else
          Release.ID := 'Unknown';

        // Get title
        if Assigned(ReleaseNode.ChildNodes.FindNode('title')) then
          Release.Title := ReleaseNode.ChildNodes['title'].Text
        else
          Release.Title := 'Unknown Title';

        // Get artists
        ArtistsList := TStringList.Create;
        try
          ArtistsNode := ReleaseNode.ChildNodes.FindNode('artists');
          if Assigned(ArtistsNode) then
          begin
            for k := 0 to ArtistsNode.ChildNodes.Count - 1 do
            begin
              ArtistNode := ArtistsNode.ChildNodes[k];
              if ArtistNode.NodeName = 'artist' then
              begin
                if Assigned(ArtistNode.ChildNodes.FindNode('name')) then
                  ArtistsList.Add(ArtistNode.ChildNodes['name'].Text);
              end;
            end;
          end;
          Release.Artists := ArtistsList.CommaText;
        finally
          ArtistsList.Free;
        end;

        // Get country
        if Assigned(ReleaseNode.ChildNodes.FindNode('country')) then
          Release.Country := ReleaseNode.ChildNodes['country'].Text
        else
          Release.Country := 'Unknown';

        // Get release date
        if Assigned(ReleaseNode.ChildNodes.FindNode('released')) then
          Release.Released := ReleaseNode.ChildNodes['released'].Text
        else
          Release.Released := 'Unknown';

        // Get genres
        GenresList := TStringList.Create;
        try
          GenresNode := ReleaseNode.ChildNodes.FindNode('genres');
          if Assigned(GenresNode) then
          begin
            for k := 0 to GenresNode.ChildNodes.Count - 1 do
            begin
              GenreNode := GenresNode.ChildNodes[k];
              if GenreNode.NodeName = 'genre' then
                GenresList.Add(GenreNode.Text);
            end;
          end;
          Release.Genres := GenresList.CommaText;
        finally
          GenresList.Free;
        end;

        // Get styles
        StylesList := TStringList.Create;
        try
          StylesNode := ReleaseNode.ChildNodes.FindNode('styles');
          if Assigned(StylesNode) then
          begin
            for k := 0 to StylesNode.ChildNodes.Count - 1 do
            begin
              StyleNode := StylesNode.ChildNodes[k];
              if StyleNode.NodeName = 'style' then
                StylesList.Add(StyleNode.Text);
            end;
          end;
          Release.Styles := StylesList.CommaText;
        finally
          StylesList.Free;
        end;

        // Get track count
        Release.TrackCount := 0;
        TrackListNode := ReleaseNode.ChildNodes.FindNode('tracklist');
        if Assigned(TrackListNode) then
        begin
          Release.TrackCount := TrackListNode.ChildNodes.Count;
          SetLength(Release.Tracks, Release.TrackCount);

          // Parse tracks (limit to first 10 for simplicity)
          for k := 0 to Min(9, TrackListNode.ChildNodes.Count - 1) do
          begin
            TrackNode := TrackListNode.ChildNodes[k];
            if TrackNode.NodeName = 'track' then
            begin
              Track := Default(TSimpleTrack);

              if Assigned(TrackNode.ChildNodes.FindNode('position')) then
                Track.Position := TrackNode.ChildNodes['position'].Text;

              if Assigned(TrackNode.ChildNodes.FindNode('title')) then
                Track.Title := TrackNode.ChildNodes['title'].Text;

              // Get track artists
              ArtistsList := TStringList.Create;
              try
                ArtistsNode := TrackNode.ChildNodes.FindNode('artists');
                if Assigned(ArtistsNode) then
                begin
                  for j := 0 to ArtistsNode.ChildNodes.Count - 1 do
                  begin
                    ArtistNode := ArtistsNode.ChildNodes[j];
                    if ArtistNode.NodeName = 'artist' then
                    begin
                      if Assigned(ArtistNode.ChildNodes.FindNode('name')) then
                        ArtistsList.Add(ArtistNode.ChildNodes['name'].Text);
                    end;
                  end;
                end;
                Track.Artist := ArtistsList.CommaText;
              finally
                ArtistsList.Free;
              end;

              if Assigned(TrackNode.ChildNodes.FindNode('duration')) then
                Track.Duration := TrackNode.ChildNodes['duration'].Text;

              Release.Tracks[k] := Track;
            end;
          end;
        end;

        LabelData.Releases[j] := Release;
        Inc(j);
      end;

      Result := True;

    finally
      XMLDoc := nil;
    end;

  except
    on E: Exception do
    begin
      LogError('Exception loading XML: ' + E.Message, ErrorMsg);
      Result := False;
    end;
  end;
end;

procedure GetLabelStatistics(const LabelData: TSimpleLabelData; Stats: TStrings);
var
  i, TotalTracks: Integer;
  GenreList, StyleList, CountryList: TStringList;
begin
  if not Assigned(Stats) then
    Exit;

  Stats.Clear;
  Stats.Add('=== Label Statistics ===');
  Stats.Add('');
  Stats.Add('Label Name: ' + LabelData.LabelName);
  Stats.Add('Total Releases: ' + IntToStr(LabelData.ReleaseCount));
  Stats.Add('');

  // Count total tracks
  TotalTracks := 0;
  for i := 0 to High(LabelData.Releases) do
    TotalTracks := TotalTracks + LabelData.Releases[i].TrackCount;
  Stats.Add('Total Tracks: ' + IntToStr(TotalTracks));
  Stats.Add('');

  // Collect unique genres
  GenreList := TStringList.Create;
  StyleList := TStringList.Create;
  CountryList := TStringList.Create;
  try
    GenreList.Duplicates := dupIgnore;
    GenreList.Sorted := True;
    StyleList.Duplicates := dupIgnore;
    StyleList.Sorted := True;
    CountryList.Duplicates := dupIgnore;
    CountryList.Sorted := True;

    for i := 0 to High(LabelData.Releases) do
    begin
      if LabelData.Releases[i].Genres <> '' then
        GenreList.CommaText := GenreList.CommaText + ',' + LabelData.Releases[i].Genres;
      if LabelData.Releases[i].Styles <> '' then
        StyleList.CommaText := StyleList.CommaText + ',' + LabelData.Releases[i].Styles;
      if LabelData.Releases[i].Country <> '' then
        CountryList.Add(LabelData.Releases[i].Country);
    end;

    Stats.Add('Unique Genres: ' + IntToStr(GenreList.Count));
    Stats.Add('Unique Styles: ' + IntToStr(StyleList.Count));
    Stats.Add('Countries: ' + IntToStr(CountryList.Count));

  finally
    GenreList.Free;
    StyleList.Free;
    CountryList.Free;
  end;
end;

end.

