unit Editor_DiscoGSArtistImport;

interface

uses
  strutils_, Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms,
  Editor_GFXHelperFunctions,GameEngineConfig, JclFileUtils, JclStrings, RecordLabels, gamestructures,
  artistpool_predefined, DiscoGSResponse,
 DiscoGSApiLocal, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Menus, Vcl.CheckLst, JvExForms,
  JvBaseThumbnail, JvThumbViews, Vcl.ExtCtrls, JvgListBox, DynamicSkinForm,
  dsaadapter, GDIPPictureContainer, GDIPCheckItem, CustomItemsContainer, AdvPolyList,
  GDIPHTMLItem, GDIPSectionItem, GDIPImageSectionItem, GDIPHeaderItem,
  GDIPCustomItem, GDIPTextItem, GDIPImageTextItem, GDIPImageItem,
  AdvPolyBox;

type
  TDiscoGSImportForm = class(TForm)
    Label1:          TLabel;
    Edit1:           TEdit;
    Button1:         TButton;
    Memo1:           TMemo;
    Button2:         TButton;
    Button3:         TButton;
    Label2:          TLabel;
    PopupMenu1:      TPopupMenu;
    Selectall1:      TMenuItem;
    Selectnone1:     TMenuItem;
    ImportOptions:   TGroupBox;
    ImportMainData:  TCheckBox;
    ImportAliases:   TCheckBox;
    ImportReleases:  TCheckBox;
    ImportImages:    TCheckBox;
    Label3:          TLabel;
    JvgCheckListBox1: TJvgCheckListBox;
    Label4:          TLabel;
    Image1:          TImage;
    dsaSkinAdapter1: TdsaSkinAdapter;
    searchmode:      TComboBox;
    fancyrellist:    TAdvPolyList;
    GDIPPictureContainer1: TGDIPPictureContainer;
    CoverImages: TGDIPPictureContainer;
    procedure FormCreate(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Selectall1Click(Sender: TObject);
    procedure Selectnone1Click(Sender: TObject);
    procedure JvgCheckListBox1Click(Sender: TObject);
    procedure fancyrellistClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DiscoGSImportForm: TDiscoGSImportForm;
  artistinfo:        IXMLResp;
  labelinfo:         IXMLResp;
  newlabel:          IXMLRecordLabelType;
  thelabeldiscog:    recordlabels.IXMLPredefDiscoGraphyType;
  thediscog:         artistpool_predefined.IXMLPredefDiscoGraphyType;
  searchresult:      IXMLResp;
  releasedata:       IXMLResp;
  thegendisc:        artistpool_predefined.IXMLGeneratedDiscType;
  thegentrack:       artistpool_predefined.IXMLGeneratedTrackType;
  thegenrelease:     artistpool_predefined.IXMLGeneratedReleaseType;
  artistimport: ArtistSearchResults;
  l_thegendisc:    RecordLAbels.IXMLGeneratedDiscType;
  l_thegentrack:   RecordLabels.IXMLGeneratedTrackType;
  l_thegenrelease: RecordLabels.IXMLGeneratedReleaseType;


  releaseidlist: TStringList;

procedure DiscoGSImportRelease(artist: IXMLbandtype; releaseinfo: IXMLResp;
  var labelwasnew: boolean; const missingartists: TStrings = nil);

procedure Label_DiscoGSImportRelease(recordlabel: IXMLRecordLabeltype;
  releaseinfo: IXMLResp; var labelwasnew: boolean; const missingartists: TStrings = nil);


implementation

uses MainForm, Editor_DiscoGSReleaseImporter, ProgressWindow,
  DataEditor, Editor_LabelPreGenDiscography, Editor_DiscoGSSearchResults,
  GDIPGraphicItem;

{$R *.dfm}

procedure DiscoGSImportRelease(artist: IXMLbandtype; releaseinfo: IXMLResp;
  var labelwasnew: boolean; const missingartists: TStrings = nil);
var
  u, z, t: integer;
  x: integer;
  disclist: TStrings;
  discnum: integer;
  strday, strmonth, stryear: string;
  rlstype, daytemp: string;
  length, day, month, year: integer;
  artistentry: IXMLReleaseArtistEntryType;
  disctemp, artistind: integer;
  disccount: integer;
  aliasfound: boolean;
  bpm: integer;
  trackpos: string;
  aliasind: integer;
  genre, subgenre: integer;
  nametoadd: string;
  nameresult, globalremixcredit: string;
  tempdate: TDateTime;
begin
  disclist  := TStringList.Create;
  thediscog := artist.PredefDiscoGraphy;
  dataloaded := False;


  if releaseinfo.Release.Extraartists.Count > 0 then
  begin
    globalremixcredit := '';
    for t := 0 to releaseinfo.Release.Extraartists.Count - 1 do
    begin
      debug('Extra artist: ' + releaseinfo.Release.Extraartists.Artist[t].Name +
        ', ' + releaseinfo.Release.Extraartists.Artist[t].Role);
      if releaseinfo.Release.Extraartists.Artist[t].Role = 'Remix' then
      begin
        globalremixcredit := globalremixcredit + ConvertDiscoGSArtistNameString(
          releaseinfo.Release.Extraartists.Artist[t].Name);
      end;
    end;

  end;


  debug('Importing release: ' + GetArtistName(releaseinfo.Release.Artists) +
    ' - ' + releaseinfo.Release.Title);

  thegenrelease := theDiscoG.Add;
  thegenrelease.UseAlias := False;
  thegenrelease.isva := False;
  thegenrelease.istrueva := False;

  if releaseinfo.Release.Artists.Count > 0 then
  begin
    for t := 0 to releaseinfo.Release.artists.Count - 1 do
    begin
      artistentry := thegenrelease.ReleaseArtists.Add;
      if releaseinfo.Release.artists.Artist[t].anv <> '' then
        nameresult := releaseinfo.Release.artists.Artist[t].anv
      else

        nameresult := releaseinfo.Release.artists.Artist[t].Name;

      artistentry.Text := ConvertDiscoGSArtistNameString(nameresult);
      artistentry.join := releaseinfo.Release.artists.Artist[t].Join;
      artistind := getartistindex(artistentry.Text, predefartists, aliasfound, aliasind);
      if artistind = -1 then
      begin
        debug('ARTIST VITTU SAATANA ' + nameresult + ' vs ' +
          artistentry.Text + ' not vitun found homo');
        if releaseinfo.Release.artists.Artist[t].Name = artist.Name then
        begin
          Debug('NO EIK� VITTU!! EIKS SE HOMO PASKA MUKA L�YD� T�T� ARTISTIA, ONKO SE IHAN VITUN PASKA!');
          debug('jos se on vittu anv nii homo vittu jou');
        end;

        // use discogs name
        if artistentry.Text <> releaseinfo.Release.artists.Artist[t].Name then
          nametoadd := nameresult
        else

          nametoadd := artistentry.Text;
        if missingartists.IndexOf(nametoadd) = -1 then
          missingartists.add(nametoadd);
      end else
        debug('Artist ' + artistentry.Text + ' OK!');

    end;

  end;

  // releaseinfo.release.

  thegenrelease.NumPressings  := -1;
  thegenrelease.PressingLimit := -1;

  thegenrelease.ReleaseGenre := artist.BandMainGenre + ' / ' + artist.BandSubGenre;
  thegenrelease.Title := releaseinfo.Release.Title;
  thegenrelease.RecordLabel :=
    ConvertDiscoGSArtistNameString(releaseinfo.Release.Labels.Label_[0].Name);

  if releaseinfo.Release.Notes <> '' then
  begin
    thegenrelease.ReleaseNotes := releaseinfo.Release.Notes;
    thegenrelease.releasenotes :=
      stringreplace(thegenrelease.releasenotes, #10, #13#10, [rfReplaceAll]);
  end;

  daytemp := releaseinfo.Release.Released;
  strday  := extractword(3, daytemp, ['-']);
  strmonth := extractword(2, daytemp, ['-']);

  stryear := extractword(1, daytemp, ['-']);

  if strday = '' then
    strday := '00';
  if strmonth = '' then
    strmonth := '00';

  day := StrToInt(strday);
  if day = 0 then
    day := 1;
  month := StrToInt(strmonth);
  if month = 0 then
    month := 1;

  if stryear = '' then
  begin
    debug('OKAY WHAT THE  FUCK YEEAR IS ALSO NULL THIS IS FUCKING IDIOTIC!');
  end else
    year := StrToInt(stryear);

  tempdate := EncodeDate(year, month, day);


  if releaseinfo.Release.Formats.Format[0].Name = 'CDr' then
  begin
    debug('CDr flag is set');
    thegenrelease.CDrFlag := True;
  end else
    thegenrelease.CDrFlag := False;

  if releaseinfo.Release.Formats.Format[0].Name = 'CD' then
  begin

    if releaseinfo.Release.Tracklist.Count > 6 then
      rlstype := 'Album'
    else
      rlstype := 'Single';

    thegenrelease.ReleaseFormat :=
      'CD / ' + rlstype;
  end else
  if releaseinfo.Release.Formats.Format[0].Name = 'File' then
  begin
    if releaseinfo.Release.Tracklist.Count > 6 then
      rlstype := 'Album'
    else
      rlstype := 'Single';

    thegenrelease.ReleaseFormat := 'Digital / ' + rlstype;
  end else
  if releaseinfo.Release.Formats.Format[0].Name = 'Vinyl' then
  begin
    thegenrelease.ReleaseFormat := 'Vinyl / Single';
  end;
  thegenrelease.ReleaseTriggerDate := datetimetostr(tempdate);
  debug('Record label: ' + thegenrelease.recordlabel);

  // Add here possibility to auto-create label,
  // applying the genre to it
  if GetRecordLabelIndex(thegenrelease.recordlabel, predefrecordlabels) = -1 then
  begin
    debug('Warning: This label is not in the database!');
    debug('Automatically generating new label');
    newlabel := PreDefRecordLabels.Add;
    newlabel.Name := thegenrelease.recordlabel;
    newlabel.FoundedYear := 2000;
    newlabel.FoundedDate := '1.1.2000';
    newlabel.DemoQualityMinimum := 90;
    newlabel.ArtistAgeLimit := 18;
    newlabel.Staffsize := 2;
    newlabel.Cash := 0;
    newlabel.LabelDescription :=
      '// Missing label generated by the DiscoGS Import function';
    newlabel.ReleaseSettings.Cd := True;
    newlabel.ReleaseSettings.Vinyl := True;
    newlabel.ReleaseSettings.Digital := True;
    newlabel.LabelActive := True;
    newlabel.LabelDefunctTerminateRemaining := False;
    newlabel.UseSingleReleaseCode := False;
    newlabel.ReleasesMainGenre := ReturnFirstStringFromPath(thegenrelease.ReleaseGenre);
    newlabel.ReleasesFixSubGenre := True;
    newlabel.ReleasesSubGenre := ReturnSecondStringFromPath(thegenrelease.ReleaseGenre);
    newlabel.ReleaseNumberStart := 0;
    labelwasnew := True;
    debug('Generated label ' + newlabel.Name + ' with genre ' +
      thegenrelease.ReleaseGenre);
  end else
    labelwasnew := False;

  debug('reldate: ' + thegenrelease.ReleaseTriggerDate);

  debug('Checking number of discs...');
  disccount := 0;
  for t := 0 to releaseinfo.Release.Tracklist.Count - 1 do
  begin
    if pos('-', releaseinfo.Release.Tracklist.Track[t].Position) <> 0 then
    begin
      if StrIsAlpha(extractword(1, releaseinfo.Release.Tracklist.Track[t].Position,
        ['-'])) = True then
      begin
        debug('HAISTA VITTU! IT IS ALPHABETIC HOMO PERSE!');
      end else
      begin

        discnum := StrToInt(extractword(1,
          releaseinfo.Release.Tracklist.Track[t].Position, ['-']));
        if disclist.indexof(IntToStr(discnum)) = -1 then
        begin
          disclist.Add(IntToStr(discnum));
          Inc(disccount);
        end;
      end;

    end;

  end;
  if disclist.Count = 0 then
  begin
    debug('Looks like this is on a single disc');
    disccount := 1;
  end else
    disccount := disclist.Count;



  debug('NumDiscs: ' + IntToStr(disccount));
  for x := 0 to disccount - 1 do
  begin

    thegendisc := thegenrelease.TracksContainer.Add;
    thegendisc.CDMixed := False;
    // NOTE Need to add code to detect multiple discs
    for t := 0 to releaseinfo.Release.Tracklist.Count - 1 do
    begin

      debug('Tracklist: ' + releaseinfo.Release.tracklist.track[t].Position +
        ' -- ' + releaseinfo.Release.tracklist.track[t].Title);
      trackpos := releaseinfo.Release.Tracklist.Track[t].Position;
      if pos('-', releaseinfo.Release.Tracklist.Track[t].Position) <> 0 then
      begin
        disctemp := StrToInt(extractword(1, trackpos, ['-']));
        trackpos := extractword(2, trackpos, ['-']);
        ;
      end else
        disctemp := 1;

      if ((StrIsDigit(trackpos)) or (StrIsAlphaNum(trackpos))) and
        (x + 1 = disctemp) then
      begin
        thegentrack := thegendisc.GeneratedTrack.Add;
        thegentrack.ArtistJoin := '';
        if releaseinfo.Release.tracklist.Track[t].Artists.Count > 0 then
        begin
          debug('Artists: ' + ConvertDiscoGSArtistName(
            releaseinfo.Release.tracklist.Track[t].Artists));
          thegentrack.Text := ConvertDiscoGSArtistName(
            releaseinfo.Release.tracklist.Track[t].Artists) + ' - ' +
            releaseinfo.Release.Tracklist.Track[t].Title;
          if releaseinfo.Release.tracklist.Track[t].Artists.Artist[0].Name <>
            artist.Name then
          begin
            debug('Setting artist override to first artist of this track');
            if releaseinfo.Release.tracklist.Track[t].Artists.Artist[
              0].anv <> '' then
            begin
              thegentrack.Artist :=
                ConvertDiscoGSArtistNameString(
                releaseinfo.Release.tracklist.Track[t].Artists.Artist[0].Anv);
              debug('Using vittu ANV homo ' + Thegentrack.artist);
            end else

              thegentrack.Artist :=
                ConvertDiscoGSArtistNameString(
                releaseinfo.Release.tracklist.Track[t].Artists.Artist[0].Name);
            debug('Double checking artist');
            artistind := GetArtistIndex(thegentrack.Artist, predefartists,
              aliasfound, aliasind);
            if artistind = -1 then
            begin
              debug('Artist ' + thegentrack.Artist + ' does not exist!');

              if missingartists <> nil then
              begin
                if missingartists.indexof(thegentrack.Artist) = -1 then
                  missingartists.add(thegentrack.Artist);
              end;

            end else
            begin
              debug('Artist ' + thegentrack.Artist + ' = ' +
                predefartists.Band[artistind].Name);
            end;

            if releaseinfo.Release.tracklist.Track[t].Artists.Count > 1 then
            begin
              thegentrack.ArtistJoin :=
                thegentrack.ArtistJoin +
                releaseinfo.Release.tracklist.Track[t].Artists.Artist[0].Join;

              if releaseinfo.Release.tracklist.Track[t].Artists.Count > 2 then
                thegentrack.ArtistJoin :=
                  thegentrack.ArtistJoin + ',';

            end;

          end;

          if releaseinfo.Release.tracklist.Track[t].Artists.Count > 1 then
          begin

            thegentrack.Featuring := '';
            for u := 1 to releaseinfo.Release.tracklist.Track[t].Artists.Count - 1 do
            begin
              artistind := getartistindex(ConvertDiscoGSArtistNameString(
                releaseinfo.Release.tracklist.Track[t].Artists.Artist[u].Name),
                predefartists, aliasfound, aliasind);
              if artistind <> -1 then
                debug('Artist found: ');
              if artistind = -1 then
              begin
                debug('Warning: Collaborating artist ' +
                  ConvertDiscoGSArtistNameString(
                  releaseinfo.Release.tracklist.Track[t].Artists.Artist[u].Name) +
                  ' was not found in the artist database.');

                if missingartists <> nil then
                begin
                  if missingartists.indexof(ConvertDiscoGSArtistNameString(
                    releaseinfo.Release.tracklist.Track[t].Artists.Artist[u].Name)) =
                    -1 then
                    missingartists.add(ConvertDiscoGSArtistNameString(
                      releaseinfo.Release.tracklist.Track[t].Artists.Artist[u].Name));
                end;

              end else
              begin
                if aliasfound = True then
                  debug('Name ' + ConvertDiscoGSArtistNameString(
                    releaseinfo.Release.tracklist.Track[t].Artists.Artist[u].Name) +
                    ' is OK, alias of ' + predefartists.Band[artistind].Name)
                else
                  debug('Name ' + ConvertDiscoGSArtistNameString(
                    releaseinfo.Release.tracklist.Track[t].Artists.Artist[u].Name) +
                    ' is OK');

              end;

              thegentrack.Featuring  :=
                thegentrack.featuring + ConvertDiscoGSArtistNameString(
                releaseinfo.Release.tracklist.Track[t].Artists.Artist[u].Name);
              thegentrack.ArtistJoin :=
                thegentrack.ArtistJoin +
                releaseinfo.Release.tracklist.Track[t].Artists.Artist[u].Join;

              debug('artist: ' + thegentrack.Artist + ' JOIN = ' +
                thegentrack.ArtistJoin + ' Featuring=' + thegentrack.Featuring);
              if u < releaseinfo.Release.tracklist.Track[t].Artists.Count - 2 then
              begin
                thegentrack.Featuring  := thegentrack.Featuring + ',';
                thegentrack.ArtistJoin := thegentrack.ArtistJoin + ',';
              end;

            end;
          end;
          thegenrelease.isva := True;
        end else
        begin
          thegenrelease.isva := False;

          thegentrack.Text := releaseinfo.Release.Tracklist.Track[t].Title;
        end;

        if globalremixcredit <> '' then
        begin
          debug('Track ' + IntToStr(t + 1) + ' is a remix, validating artist!');
          thegentrack.Remixer :=
            globalremixcredit;
          if getartistindex(thegentrack.remixer) = -1 then
            debug('Remix Artist not found, WARNING!')
          else
            debug('Remix Artist successfully located');
        end;

        for z := 0 to releaseinfo.Release.Tracklist.Track[t].Extraartists.Count - 1 do
        begin
          if pos(widestring('Remix'), releaseinfo.Release.Tracklist.Track[
            t].Extraartists.Artist[z].Role) <> 0 then
          begin
            debug('Track ' + IntToStr(t + 1) + ' is a remix, validating artist!');
            thegentrack.Remixer :=
              ConvertDiscoGSArtistNameString(
              releaseinfo.Release.Tracklist.Track[t].Extraartists.Artist[z].Name);
            if getartistindex(thegentrack.remixer, predefartists,
              aliasfound, aliasind) = -1 then
            begin

              if missingartists <> nil then
              begin
                debug('ARTIST VITTYU ' +
                  releaseinfo.Release.Tracklist.Track[t].Extraartists.Artist[z].Name +
                  ' not vitun found homo');

                if missingartists.indexof(ConvertDiscoGSArtistNameString(
                  releaseinfo.Release.tracklist.Track[t].ExtraArtists.Artist[
                  z].Name)) = -1 then
                  missingartists.add(ConvertDiscoGSArtistNameString(
                    releaseinfo.Release.Tracklist.Track[t].Extraartists.Artist[z].Name));
              end;

              debug('Remix Artist not found, WARNING!');
            end else
              debug('Remix Artist successfully located');
          end;

        end;

        if releaseinfo.Release.Tracklist.Track[t].duration <> '' then
        begin
          thegentrack.Len := tracklengthfromstringtosecs(
            releaseinfo.Release.Tracklist.Track[t].duration);
        end else
        begin
          //GenerateSongStatsFromGenre();
          subgenre := GetSubGenreIndex(artist.BandSubGenre, genre);
          GenerateSongStatsFromGenre(genre, subgenre, length, bpm);
          thegentrack.len := length;
          debug('GENERATED LENGTH!');
        end;

        debug('Track: ' + thegentrack.Text + ' length == ' +
          formatduration(thegentrack.len));
      end;

    end;
  end;

end;

procedure TDiscoGSImportForm.FormCreate(Sender: TObject);
begin
  basedir := extractfiledir(ParamStr(0));
  apikey  := 'ab573b8f3f';

end;


procedure Label_DiscoGSImportRelease(recordlabel: IXMLRecordLabeltype;
  releaseinfo: IXMLResp; var labelwasnew: boolean; const missingartists: TStrings = nil);
var
  u, z, t: integer;
  x: integer;
  disclist: TStrings;
  discnum: integer;
  newname, strday, strmonth, stryear: string;
  rlstype, daytemp: string;
  length, day, month, year: integer;
  artistentry: recordlabels.IXMLReleaseArtistEntryType;
  disctemp, artistind: integer;
  disccount: integer;
  aliasfound: boolean;
  coverdata: widestring;
  saved: string;
  bpm: integer;
  trackpos: string;
  aliasind: integer;
  genre, subgenre: integer;
  src,nametoadd: string;
  nameresult, globalremixcredit: string;
  tempdate: TDateTime;
begin
  disclist := TStringList.Create;
  thelabeldiscog := recordlabel.PredefDiscoGraphy;
  dataloaded := False;



  if releaseinfo.Release.Extraartists.Count > 0 then
  begin
    globalremixcredit := '';
    for t := 0 to releaseinfo.Release.Extraartists.Count - 1 do
    begin
      debug('Extra artist: ' + releaseinfo.Release.Extraartists.Artist[t].Name +
        ', ' + releaseinfo.Release.Extraartists.Artist[t].Role);
      if releaseinfo.Release.Extraartists.Artist[t].Role = 'Remix' then
      begin
        globalremixcredit := globalremixcredit + ConvertDiscoGSArtistNameString(
          releaseinfo.Release.Extraartists.Artist[t].Name);
      end;
    end;

  end;


  debug('Importing release: ' + GetArtistName(releaseinfo.Release.Artists) +
    ' - ' + releaseinfo.Release.Title);

  l_thegenrelease := thelabelDiscoG.Add;
  l_thegenrelease.UseAlias := False;
  l_thegenrelease.isva := False;
  l_thegenrelease.istrueva := False;

  if releaseinfo.Release.Artists.Count > 0 then
  begin
    l_thegenrelease.Artist := ConvertDiscoGSArtistNameString(
      releaseinfo.Release.artists.Artist[0].Name);
    // Check that shit
    artistind := GetArtistIndex(l_thegenrelease.artist, predefartists,
      aliasfound, aliasind);
    if aliasfound = True then
    begin
      debug('Found with alias');
      l_thegenrelease.Artist := predefartists.Band[artistind].Name;
      l_thegenrelease.UseAlias := True;
      l_thegenrelease.ReleaseAlias :=
        predefartists.Band[artistind].Alt_Aliases[aliasind].Text;
    end;

    if l_thegenrelease.artist = 'Various' then

    begin
      debug('This is vittu a compilation jumalauta!');
      l_thegenrelease.artist := '';
      l_thegenrelease.IsTrueVA := True;

    end;


    for t := 0 to releaseinfo.Release.artists.Count - 1 do
    begin
      artistentry := l_thegenrelease.ReleaseArtists.Add;
      if releaseinfo.Release.artists.Artist[t].anv <> '' then
        nameresult := releaseinfo.Release.artists.Artist[t].anv
      else

        nameresult := releaseinfo.Release.artists.Artist[t].Name;

      artistentry.Text := ConvertDiscoGSArtistNameString(nameresult);
      artistentry.join := releaseinfo.Release.artists.Artist[t].Join;
      artistind := getartistindex(artistentry.Text, predefartists, aliasfound, aliasind);
      if artistind = -1 then
      begin
        debug('ARTIST VITTU SAATANA ' + nameresult + ' vs ' +
          artistentry.Text + ' not vitun found homo');

        // use discogs name
        if artistentry.Text <> releaseinfo.Release.artists.Artist[t].Name then
          nametoadd := nameresult
        else

          nametoadd := artistentry.Text;
        AutoGenerateArtist(nametoadd, recordlabel.ReleasesMainGenre +
          ' / ' + recordlabel.ReleasesSubGenre);
        debug('Artist generated!');
      end else
        debug('Artist ' + artistentry.Text + ' OK!');

    end;

  end;

  // releaseinfo.release.

  l_thegenrelease.NumPressings  := -1;
  l_thegenrelease.PressingLimit := -1;

  l_thegenrelease.ReleaseGenre :=
    recordlabel.ReleasesMainGenre + ' / ' + recordlabel.ReleasesSubGenre;
  l_thegenrelease.Title := releaseinfo.Release.Title;
  l_thegenrelease.RecordLabel :=
    ConvertDiscoGSArtistNameString(releaseinfo.Release.Labels.Label_[0].Name);

  if releaseinfo.Release.Notes <> '' then
  begin
    l_thegenrelease.ReleaseNotes := releaseinfo.Release.Notes;
    l_thegenrelease.releasenotes :=
      stringreplace(l_thegenrelease.releasenotes, #10, #13#10, [rfReplaceAll]);
  end;

  daytemp := releaseinfo.Release.Released;
  strday  := extractword(3, daytemp, ['-']);
  strmonth := extractword(2, daytemp, ['-']);

  stryear := extractword(1, daytemp, ['-']);

  if strday = '' then
    strday := '00';
  if strmonth = '' then
    strmonth := '00';

  day := StrToInt(strday);
  if day = 0 then
    day := 1;
  month := StrToInt(strmonth);
  if month = 0 then
    month := 1;


  if stryear = '' then
  begin
    debug('OKAY WHAT THE  FUCK YEEAR IS ALSO NULL THIS IS FUCKING IDIOTIC!');
    Debug('droping a default homo paska');
    day:=1;
    month:=1;
    year:=2000;
  end else
    year := StrToInt(stryear);

  tempdate := EncodeDate(year, month, day);


  if releaseinfo.Release.Formats.Format[0].Name = 'CDr' then
  begin
    debug('CDr flag is set');
    l_thegenrelease.CDrFlag := True;
  end else
    l_thegenrelease.CDrFlag := False;

  if releaseinfo.Release.Formats.Format[0].Name = 'CD' then
  begin

    if releaseinfo.Release.Tracklist.Count > 6 then
      rlstype := 'Album'
    else
      rlstype := 'Single';

    l_thegenrelease.ReleaseFormat :=
      'CD / ' + rlstype;
  end else
  if releaseinfo.Release.Formats.Format[0].Name = 'File' then
  begin
    if releaseinfo.Release.Tracklist.Count > 6 then
      rlstype := 'Album'
    else
      rlstype := 'Single';
   if l_thegenrelease.IsTrueVA = true then
   rlstype := 'Compilation';
    l_thegenrelease.ReleaseFormat := 'Digital / ' + rlstype;
  end else
  if releaseinfo.Release.Formats.Format[0].Name = 'Vinyl' then
  begin
    if l_thegenrelease.IsVA=true then
    l_thegenrelease.ReleaseFormat := 'Vinyl / Compilation' else

    l_thegenrelease.ReleaseFormat := 'Vinyl / Single';
  end;
  l_thegenrelease.ReleaseTriggerDate := datetimetostr(tempdate);
  debug('Record label: ' + l_thegenrelease.recordlabel);

  labelwasnew := False;

  debug('reldate: ' + l_thegenrelease.ReleaseTriggerDate);

  debug('Checking number of discs...');
  disccount := 0;
  for t := 0 to releaseinfo.Release.Tracklist.Count - 1 do
  begin
    if pos('-', releaseinfo.Release.Tracklist.Track[t].Position) <> 0 then
    begin
      if StrIsAlpha(extractword(1, releaseinfo.Release.Tracklist.Track[t].Position,
        ['-'])) = True then
      begin
        debug('HAISTA VITTU! IT IS ALPHABETIC HOMO PERSE!');
      end else
      begin

        discnum := StrToInt(extractword(1,
          releaseinfo.Release.Tracklist.Track[t].Position, ['-']));
        if disclist.indexof(IntToStr(discnum)) = -1 then
        begin
          disclist.Add(IntToStr(discnum));
          Inc(disccount);
        end;
      end;

    end;

  end;
  if disclist.Count = 0 then
  begin
    debug('Looks like this is on a single disc');
    disccount := 1;
  end else
    disccount := disclist.Count;



  debug('NumDiscs: ' + IntToStr(disccount));
  for x := 0 to disccount - 1 do
  begin

    l_thegendisc := l_thegenrelease.TracksContainer.Add;
    l_thegendisc.CDMixed := False;
    // NOTE Need to add code to detect multiple discs
    for t := 0 to releaseinfo.Release.Tracklist.Count - 1 do
    begin

      debug('Tracklist: ' + releaseinfo.Release.tracklist.track[t].Position +
        ' -- ' + releaseinfo.Release.tracklist.track[t].Title);
      trackpos := releaseinfo.Release.Tracklist.Track[t].Position;
      if (pos('-', releaseinfo.Release.Tracklist.Track[t].Position) <> 0) and
        (extractword(1, trackpos, ['-']) <> 'DVD') then
      begin

        disctemp := StrToInt(extractword(1, trackpos, ['-']));
        trackpos := extractword(2, trackpos, ['-']);
        ;

      end else
        disctemp := 1;

      if ((StrIsDigit(trackpos)) or (StrIsAlphaNum(trackpos))) and
        (x + 1 = disctemp) then
      begin
        l_thegentrack := l_thegendisc.GeneratedTrack.Add;
        l_thegentrack.ArtistJoin := '';
        if releaseinfo.Release.tracklist.Track[t].Artists.Count > 0 then
        begin
          debug('Artists: ' + ConvertDiscoGSArtistName(
            releaseinfo.Release.tracklist.Track[t].Artists));
          l_thegentrack.Text :=
            ConvertDiscoGSArtistName(releaseinfo.Release.tracklist.Track[t].Artists) +
            ' - ' + releaseinfo.Release.Tracklist.Track[t].Title;

          debug('Setting artist override to first artist of this track');
          if releaseinfo.Release.tracklist.Track[t].Artists.Artist[0].anv <> '' then
          begin
            l_thegentrack.Artist :=
              ConvertDiscoGSArtistNameString(
              releaseinfo.Release.tracklist.Track[t].Artists.Artist[0].Anv);
            debug('Using vittu ANV homo ' + l_Thegentrack.artist);
          end else

            l_thegentrack.Artist :=
              ConvertDiscoGSArtistNameString(
              releaseinfo.Release.tracklist.Track[t].Artists.Artist[0].Name);
          debug('Double checking artist');
          artistind := GetArtistIndex(l_thegentrack.Artist, predefartists,
            aliasfound, aliasind);
          if artistind = -1 then
          begin
            debug('Artist ' + l_thegentrack.Artist + ' does not exist!');

            AutoGenerateArtist(l_thegentrack.Artist,
              recordlabel.ReleasesMainGenre + ' / ' + recordlabel.ReleasesSubGenre);

          end else
          begin
            debug('Artist ' + l_thegentrack.Artist + ' = ' +
              predefartists.Band[artistind].Name + ', found');
          end;

          if releaseinfo.Release.tracklist.Track[t].Artists.Count > 1 then
          begin
            l_thegentrack.ArtistJoin :=
              l_thegentrack.ArtistJoin +
              releaseinfo.Release.tracklist.Track[t].Artists.Artist[0].Join;


              (*
                releaseinfo.Release.tracklist.Track[t].Artists.Count
              *)
          end;


          if releaseinfo.Release.tracklist.Track[t].Artists.Count > 1 then
          begin

            l_thegentrack.Featuring := '';
            for u := 1 to releaseinfo.Release.tracklist.Track[t].Artists.Count - 1 do
            begin
              artistind := getartistindex(ConvertDiscoGSArtistNameString(
                releaseinfo.Release.tracklist.Track[t].Artists.Artist[u].Name),
                predefartists, aliasfound, aliasind);
              if artistind <> -1 then
                debug('Artist found: ');
              if artistind = -1 then
              begin
                debug('Warning: Collaborating artist ' +
                  ConvertDiscoGSArtistNameString(
                  releaseinfo.Release.tracklist.Track[t].Artists.Artist[u].Name) +
                  ' was not found in the artist database.');

                AutoGenerateArtist(ConvertDiscoGSArtistNameString(
                  releaseinfo.Release.tracklist.Track[t].Artists.Artist[u].Name),
                  recordlabel.ReleasesMainGenre + ' / ' + recordlabel.ReleasesSubGenre);

              end else
              begin
                if aliasfound = True then
                  debug('Name ' + ConvertDiscoGSArtistNameString(
                    releaseinfo.Release.tracklist.Track[t].Artists.Artist[u].Name) +
                    ' is OK, alias of ' + predefartists.Band[artistind].Name)
                else
                  debug('Name ' + ConvertDiscoGSArtistNameString(
                    releaseinfo.Release.tracklist.Track[t].Artists.Artist[u].Name) +
                    ' is OK');

              end;


              l_thegentrack.Featuring  :=
                l_thegentrack.featuring + ConvertDiscoGSArtistNameString(
                releaseinfo.Release.tracklist.Track[t].Artists.Artist[u].Name);
            if u<releaseinfo.Release.tracklist.Track[t].Artists.Count-2 then
            begin
              l_thegentrack.ArtistJoin :=
                l_thegentrack.ArtistJoin +
                releaseinfo.Release.tracklist.Track[t].Artists.Artist[u].Join;
             end;

              debug('artist: ' + l_thegentrack.Artist + ' JOIN = ' +
                l_thegentrack.ArtistJoin + ' Featuring=' + l_thegentrack.Featuring+', original join = "'+ releaseinfo.Release.tracklist.Track[t].Artists.Artist[u].Join+'"');

              if u < releaseinfo.Release.tracklist.Track[t].Artists.Count - 1 then
              begin
                l_thegentrack.Featuring  := l_thegentrack.Featuring + ',';
              end;

              if u < releaseinfo.Release.tracklist.Track[t].Artists.Count - 2 then
              begin
              debug('ADDING A VITUN PILKKU TO THE ARTIST VITUN JOIN u='+inttostr(u)+', COUNT='+inttostr(releaseinfo.Release.tracklist.Track[t].Artists.Count-1));
                l_thegentrack.ArtistJoin := l_thegentrack.ArtistJoin + ',';
              end;

            end;
          end;
          l_thegenrelease.isva := True;
        end else
        begin
          l_thegenrelease.isva := False;

          l_thegentrack.Text := releaseinfo.Release.Tracklist.Track[t].Title;
        end;

        if globalremixcredit <> '' then
        begin
          debug('Track ' + IntToStr(t + 1) + ' is a remix, validating artist!');
          l_thegentrack.Remixer :=
            globalremixcredit;
          if getartistindex(l_thegentrack.remixer) = -1 then
          begin
            debug('Remix Artist not found, WARNING!');
            AutoGenerateArtist(l_thegentrack.Remixer, recordlabel.ReleasesMainGenre +
              ' / ' + recordlabel.ReleasesSubGenre);
          end else
            debug('Remix Artist successfully located');
        end;

        for z := 0 to releaseinfo.Release.Tracklist.Track[t].Extraartists.Count - 1 do
        begin
          if pos(widestring('Remix'), releaseinfo.Release.Tracklist.Track[
            t].Extraartists.Artist[z].Role) <> 0 then
          begin
            debug('Track ' + IntToStr(t + 1) + ' is a remix, validating artist!');
            l_thegentrack.Remixer :=
              ConvertDiscoGSArtistNameString(
              releaseinfo.Release.Tracklist.Track[t].Extraartists.Artist[z].Name);
            if getartistindex(l_thegentrack.remixer, predefartists,
              aliasfound, aliasind) = -1 then
            begin

              debug('ARTIST VITTYU ' +
                releaseinfo.Release.Tracklist.Track[t].Extraartists.Artist[z].Name +
                ' not vitun found homo');

              AutoGenerateArtist(ConvertDiscoGSArtistNameString(
                releaseinfo.Release.Tracklist.Track[t].Extraartists.Artist[z].Name),
                recordlabel.ReleasesMainGenre + ' / ' + recordlabel.ReleasesSubGenre);

            end else
              debug('Remix Artist successfully located');
          end;

        end;

        if (releaseinfo.Release.Tracklist.Track[t].duration <> '')
        and (releaseinfo.Release.Tracklist.Track[t].duration <> '0')  then
        begin
          l_thegentrack.Len :=
            tracklengthfromstringtosecs(releaseinfo.Release.Tracklist.Track
            [t].duration);
        if l_thegentrack.Len=0 then
        begin
          subgenre := GetSubGenreIndex(recordlabel.ReleasesSubGenre, genre);
          GenerateSongStatsFromGenre(genre, subgenre, length, bpm);
          l_thegentrack.len := length;
          debug('GENERATED LENGTH: '+formatduration(l_thegentrack.len)+'!');

        end;
        end else
        begin
          //GenerateSongStatsFromGenre();
          subgenre := GetSubGenreIndex(recordlabel.ReleasesSubGenre, genre);
          GenerateSongStatsFromGenre(genre, subgenre, length, bpm);
          l_thegentrack.len := length;
          debug('GENERATED LENGTH!');
        end;

        debug('Track: ' + l_thegentrack.Text + ' length == ' +
          formatduration(l_thegentrack.len));
      end;

    end;
  end;


 (*  Cover image downloading disabled for now because DiscoGS has made their interface much
     more difficult to access PERKELE

 for t:=0 to releaseinfo.Release.Images.Count-1 do
  begin
    Debug('cover image: '+releaseinfo.Release.Images.Image[t].Uri+', type = '+releaseinfo.Release.Images.Image[t].Type_);
    if releaseinfo.Release.Images.Image[t].Type_='primary' then
    begin
      src := releaseinfo.Release.Images.Image[t].Uri;
      Debug('Found primary cover image, importing automatically.');
    end else
    begin
      Debug('Breaking out, using this image..');
      src := releaseinfo.Release.Images.Image[t].Uri;
      Break;
    end;
  end; *)
  if src<>'' then
  begin
   newname := format('%s - %0.3d %s - %s', [therecordlabel.Name, thelabeldiscog.Count, RLGetPregenReleaseArtist(l_thegenrelease,
      l_thegenrelease.ReleaseArtists),
      l_thegenrelease.Title]);

  newname := StringReplace(newname, ' ', '_', [rfReplaceAll]);
  newname := StringReplace(newname, '/', '_', [rfReplaceAll]);
  newname := StringReplace(newname, ':', '', [rfReplaceAll]);
  newname := StringReplace(newname, '\', '', [rfReplaceAll]);
  newname := StringReplace(newname, '&', 'and', [rfReplaceAll]);
  saved := ExtractUrlFileName(src);
  HTMLGetImageToDir(src, gamepath+'\Data\Temp\', saved);

  ResizeImage(gamepath+'\Data\Temp\'+saved, coverdata, newname);
  l_thegenrelease.coverfront := coverdata;
  end;
  end;



procedure ListArtistStuff(typefilter: string; Caption: string);
var
  i: integer;
begin
  DiscoGSImportForm.memo1.Lines.add(Caption + ':');
  DiscoGSImportForm.memo1.Lines.add('');

  for i := 0 to artistinfo.Artist.Releases.Count - 1 do
  begin

    if artistinfo.Artist.Releases.Release[i].Role = typefilter then
    begin

      if artistinfo.Artist.Releases.Release[i].year = -1 then
        DiscoGSImportForm.memo1.Lines.add(artistinfo.Artist.Releases.Release[i].Title +
          ', ' + artistinfo.Artist.Releases.Release[i].Format + ', ' +
          artistinfo.Artist.Releases.Release[i].Label_)
      else

        DiscoGSImportForm.memo1.Lines.add(artistinfo.Artist.Releases.Release[i].Title +
          ', ' + artistinfo.Artist.Releases.Release[i].Format + ', ' +
          artistinfo.Artist.Releases.Release[i].Label_ + ' (' + IntToStr(
          artistinfo.Artist.Releases.Release[i].year) + ')');

    end;
  end;
  DiscoGSImportForm.memo1.Lines.add('');
end;

procedure TDiscoGSImportForm.Button1Click(Sender: TObject);
var
  i: integer;
  lst: TStrings;
  l: integer;
  p: TPictureItem;
  typeslist: TStrings;
  artist: DBArtist;
  CheckItem: TCheckItem;
begin
  // SEARCH HERE FIRST
  memo1.Lines.Clear;
  artistimport :=SearchArtists(Edit1.text);

  searchresult := ConvertResultsToResp(artistimport);

  if searchresult = nil then
  begin
    debug('Homo paska error!!!');
    MessageDlg('Vittu saatana perkele tampere!', mtError, [mbOK], 0);
    exit;
  end;
  memo1.Lines.add('Searched for ' + edit1.Text + ', returned: ');
  memo1.Lines.add(IntToStr(searchresult.Searchresults.Count) + ' search result(s).');
  memo1.Lines.add(IntToStr(searchresult.Exactresults.Count) + ' exact result(s).');
  // Open window here

  // checkselection and BAM GO!

  ShowResults(searchresult);

  if (SearchResults.ModalResult = mrCancel) then
  begin
    exit;
  end;

  // NOW GO ON AND KIKKAROI

  lst := TStringList.Create;
  AdvBuildFileList(gamepath + '\Data\temp\DiscoGSImageTemp\*.*', faAnyFile,
    lst, amAny, [flFullNames]);
  if lst.Count > 0 then
  begin
    for l := 0 to lst.Count - 1 do
    begin
      if (extractfilename(lst[l]) <> '.') and (extractfilename(lst[l]) <> '..') then
      begin

        Debug('TempCleanUp: ' + extractfilename(lst[l]));
        DeleteFile(lst[l]);
      end;
    end;
  end;


  fancyrellist.ClearItems;
  releaseidlist := TStringList.Create;

  if searchmode.Text = 'label' then
  begin
    labelinfo := DiscoGSGetLabel(targeturl);
    memo1.Lines.add('Loaded label: ' + labelinfo.Label_.Name);
    memo1.Lines.add('Profile: ' + labelinfo.Label_.Profile);
    if labelinfo.Label_.ParentLabel <> '' then
      memo1.Lines.add('Parent label: ' + labelinfo.Label_.ParentLabel);
    for i := 0 to labelinfo.Label_.Releases.Count - 1 do
     begin

      CheckItem := TCheckItem(fancyrellist.AddItem(TCheckItem));
      CheckItem.height:= 32;
      CheckItem.Caption := labelinfo.Label_.Releases.Release[i].Artist + ' - ' +
        labelinfo.Label_.Releases.Release[i].Title + ', ' +
        labelinfo.Label_.Releases.Release[i].Catno + ',' +
        labelinfo.Label_.Releases.Release[i].Format;
      CheckItem.caption := Stringreplace(CheckItem.caption, '&','&&',[rfReplaceAll]);
      releaseidlist.Add(IntToStr(labelinfo.label_.Releases.Release[i].Id));
     end;
    (*for i:=0 to fancyrellist.ItemCount-1 do
    begin
     (* if labelinfo.Label_.Releases.Release[i].Thumb <> '' then
      begin
        if (fileexists(basedir + '\Data\Temp\DiscoGSImageTemp\'+extracturlfilename(
          labelinfo.Label_.Releases.Release[i].Thumb)) = false) then
        HTMLGetImageToDir(labelinfo.Label_.Releases.Release[i].Thumb,
          basedir + '\Data\Temp\DiscoGSImageTemp', extracturlfilename(
          labelinfo.Label_.Releases.Release[i].Thumb));
        p := GDIPPictureContainer1.Items.Add;
        p.Picture.LoadFromfile(basedir + '\Data\Temp\DiscoGSImageTemp\' +
          extracturlfilename(labelinfo.Label_.Releases.Release[i].Thumb));
        p.Name  := extracturlfilename(labelinfo.Label_.Releases.Release[i].Thumb);
        TCheckItem(fancyrellist.Items[i]).ImageName := p.name;
        TCheckItem(fancyrellist.Items[i]).GraphicEnabled := True;
        TCheckItem(fancyrellist.Items[i]).GraphicPosition := gpLeft;
        TCheckItem(fancyrellist.Items[i]).ImageHeight := 48;
        TCheckItem(fancyrellist.Items[i]).ImageWidth := 48;
      end;

    end;  *)

  end else
  if searchmode.Text = 'artist' then
  begin
    artist :=BuildArtistData(selected);
    artistinfo := ConvertArtistToResp(artist);
    memo1.Lines.add('Loaded artist: ' + artistinfo.Artist.Name);
    if artistinfo.Artist.Members.Count > 0 then
    begin

      memo1.Lines.add('Members: ' + ListArtistMembers(artistinfo));
    end;

    if artistinfo.Artist.Realname <> '' then
      memo1.Lines.add('Real Name: ' + artistinfo.artist.realname)
    else
      memo1.Lines.add('No real name info present');

    memo1.Lines.add('Release listing count: ' +
      IntToStr(artistinfo.Artist.Releases.Count));
    jvgchecklistbox1.Clear;
    if artistinfo.artist.Images.Count > 0 then
    begin
      progfrm.Show;
      for i := 0 to artistinfo.artist.Images.Count - 1 do
      begin
        memo1.Lines.add('getting image ' + artistinfo.artist.Images.Image[i].Uri +
          ', type=' + artistinfo.artist.Images.Image[i].Type_);
        HTMLGetImageToDir(artistinfo.artist.Images.Image[i].Uri150,
          basedir + '\Data\Temp\DiscoGSImageTemp', extracturlfilename(
          artistinfo.artist.Images.Image[i].Uri150));
        JvgCheckListBox1.Items.Add(extracturlfilename(
          artistinfo.artist.Images.Image[i].Uri));
      end;
      progfrm.hide;
    end;

    if artistinfo.artist.profile <> '' then
    begin
      memo1.Lines.add('Description:');
      memo1.Lines.add(artistinfo.artist.profile);
    end else
      memo1.Lines.add(
        'No profile for this artist. May not be present or it is not included in the xml response. Manual paste of profile is required.');

    if artistinfo.Artist.Aliases.Count > 0 then
    begin
      memo1.Lines.add('');
      memo1.Lines.add('Aliases:');
      memo1.Lines.add('');
      memo1.Lines.add(ListArtistAliases(artistinfo));
    end;

    if artistinfo.Artist.Namevariations.Count > 0 then
    begin
      memo1.Lines.add('');
      memo1.Lines.add('Name Variations:');
      memo1.Lines.add('');
      memo1.Lines.add(ListArtistAnv(artistinfo));
    end;


    memo1.Lines.add('');
  (*
    memo1.Lines.add('Discography:');
    typeslist := TStringList.Create;

    memo1.Lines.add('');
    for i := 0 to artistinfo.Artist.Releases.Count - 1 do
    begin
      if typeslist.indexof(artistinfo.Artist.Releases.Release[i].Role) = -1 then
        typeslist.add(artistinfo.Artist.Releases.Release[i].Role);
      if artistinfo.Artist.Releases.Release[i].Role = 'Main' then
      begin

         if artistinfo.Artist.Releases.Release[i].Thumb <> '' then
      begin
        HTMLGetImageToDir(artistinfo.Artist.Releases.Release[i].Thumb,
          basedir + '\Data\Temp\DiscoGSImageTemp', extracturlfilename(
          labelinfo.Label_.Releases.Release[i].Thumb));
        p := GDIPPictureContainer1.Items.Add;
        p.Picture.LoadFromfile(basedir + '\Data\Temp\DiscoGSImageTemp\' +
          extracturlfilename(artistinfo.Artist.Releases.Release[i].Thumb));
        p.Name  := extracturlfilename(artistinfo.Artist.Releases.Release[i].Thumb);

      end;

      CheckItem := TCheckItem(fancyrellist.AddItem(TCheckItem));
      CheckItem.Caption := artistinfo.Artist.Releases.Release[i].Artist + ' - ' +
        artistinfo.Artist.Releases.Release[i].Title + ', ' +
        artistinfo.Artist.Releases.Release[i].Catno + ', ' +
        artistinfo.Artist.Releases.Release[i].format;

      if labelinfo.Label_.Releases.Release[i].Thumb <> '' then
      begin
        CheckItem.GraphicEnabled := True;
        CheckItem.GraphicPosition := gpLeft;
        CheckItem.ImageHeight := 48;
        CheckItem.ImageWidth := 48;
        CheckItem.ImageName := p.Name;
      end;
      releaseidlist.Add(IntToStr(labelinfo.label_.Releases.Release[i].Id));


        releaseidlist.Add(IntToStr(artistinfo.Artist.Releases.Release[i].Id));

      end;

    end; *)
    (*
    for i := 0 to typeslist.Count - 1 do
    begin
      debug('List type: ' + typeslist[i]);
      if typeslist[i] = 'Main' then
        ListArtistStuff('Main', 'Releases')
      else
      if typeslist[i] = 'DJ Mix' then
        ListArtistStuff('DJ Mix', 'DJ Mixes')
      else
      if typeslist[i] = 'Appearance' then
        ListArtistStuff('Appearance', 'Appears On')
      else
      if typeslist[i] = 'TrackAppearance' then
        ListArtistStuff('TrackAppearance', 'Tracks Appear On')
      else
        ListArtistStuff(typeslist[i], typeslist[i]);
    end;  *)
  end;

end;

procedure TDiscoGSImportForm.Selectall1Click(Sender: TObject);
var
  u: integer;
begin
  for u := 0 to fancyrellist.ItemCount - 1 do
  begin
    TCheckItem(fancyrellist.Items[u]).Checked := true;
  end;
end;

procedure TDiscoGSImportForm.Selectnone1Click(Sender: TObject);
var
  u: integer;
begin
  for u := 0 to fancyrellist.ItemCount - 1 do
  begin
    TCheckItem(fancyrellist.Items[u]).Checked := false;
  end;
end;

procedure TDiscoGSImportForm.JvgCheckListBox1Click(Sender: TObject);
begin
  if fileexists(gamepath + '\Data\Temp\DiscoGSImageTemp\' +
    jvgchecklistbox1.Items[jvgchecklistbox1.ItemIndex]) then
    Image1.Picture.LoadFromFile(gamepath + '\Data\Temp\DiscoGSImageTemp\' +
      jvgchecklistbox1.Items[jvgchecklistbox1.ItemIndex])
  else
  begin
    HTMLGetImageToDir(artistinfo.artist.Images.Image[jvgchecklistbox1.ItemIndex].Uri,
      basedir + '\Data\Temp\DiscoGSImageTemp', extracturlfilename(
      artistinfo.artist.Images.Image[jvgchecklistbox1.ItemIndex].Uri));
    Image1.Picture.LoadFromFile(gamepath + '\Data\Temp\DiscoGSImageTemp\' +
      jvgchecklistbox1.Items[jvgchecklistbox1.ItemIndex]);
  end;

end;

procedure TDiscoGSImportForm.fancyrellistClick(Sender: TObject);
var image: string;
var img: TPictureItem;
y: integer;
begin
  releaseinfo := DiscoGSGetRelease('http://api.discogs.com/release/' +
   releaseidlist[fancyrellist.SelectedDragDropItem.Index]+'?f=xml');
  Memo1.Lines.Text := GenerateNFO(releaseinfo);


end;

end.
