unit Engine_GameWorldSimulator;

interface

uses Classes, System.Generics.Collections, MusicStores,
  GamePlayerEmail, GameEngineConfig, NameGenerator,
  Radioshows, dateutils, helptext, SysUtils,
  Engine_Filesystemfunctions, strutils_, compilationnames,
  System.threading, GPTApiLibrary, Engine_SQLiteFunctions,
  Game_DiaryActionEngine, FileIOFunctions,
  GameStructures,
  musicscenedb, scenegroups, predefinedreleases,
  HardwareEquipment, Flavourtextgenerator, artistpool_predefined,
  Engine.Simulation.Mail, Engine.Simulation.Events, Engine.Simulation.Core;

procedure SendMailToPlayer(from, email, subject, body: string; songattachment: string = '');
procedure CheckDelayedMailEvents(date: TDateTime);
procedure SendDelayedMailToPlayer(date: TDateTime; from: string; email: string; subject: string; msg: string; songattachment: string = '');
procedure AddGameWorldEvent(date: TDateTime; title: string; visible: boolean; event_type: integer; index_data: integer; text: string = '');
procedure ProcessWorldEventVisibility(date: TDateTime);


(*
  #############################
  # Engine_GameWorldSimulator #
  #############################

  Game World Simulation functions
  -------------------------------

  This unit is the heart and soul of the game engine, making the world feel alive
  by checking for new artists, labels, releases etc. each time the user chooses to end their day.

  Also here should be some functions to generate new upcoming releases and so forth, possibly even
  completely new artists not defined in the editor.

  Fucking idiotic:
  Artists are NOT fucking tied to one label, they can release anywhere they damn well please
  so nigga please code this in.

  Gameworld Simulation ideas / To-Do List:

  - Responses to remix requests: Generic AND artist specific
  This is handled by AI so each time you send a remix request they can respond in a more
  dynamic manner.

    MESSAGE_CONTEXT_REGULAR:

      begin
        Result := 'MESSAGE_CONTEXT_REGULAR';

      end;
    MESSAGE_CONTEXT_REQUESTREMIX:

      begin
        Result := 'MESSAGE_CONTEXT_REQUESTREMIX';

      end;
    MESSAGE_CONTEXT_PROMO_RELEASE:

      begin
        Result := 'MESSAGE_CONTEXT_PROMO_RELEASE';

      end;
    MESSAGE_CONTEXT_COLLABORATION:

      begin
        Result := 'MESSAGE_CONTEXT_COLLABORATION';

      end;
    MESSAGE_CONTEXT_SUBMITREMIX:
      begin
        Result := 'MESSAGE_CONTEXT_SUBMITREMIX';
      end;
  end;

end;

implementation

uses Game_MSGDialog;

procedure AddGameWorldEvent(date: TDateTime; title: string; visible: boolean; event_type: integer; index_data: integer; text: string = '');
begin
  GlobalGameEventManager.AddGameWorldEvent(date, title, visible, event_type, index_data, text);
end;

procedure ProcessWorldEventVisibility(date: TDateTime);
begin
  GlobalGameEventManager.ProcessWorldEventVisibility(date);
end;

procedure SendMailToPlayer(from, email, subject, body: string;
  songattachment: string = '');
begin
  GlobalMailSystem.SendMailToPlayer(from, email, subject, body, songattachment);
end;

procedure CheckDelayedMailEvents(date: TDateTime);
begin
  GlobalMailSystem.CheckDelayedMailEvents(date);
end;

// Also add SendAdvancedMail for sending a mail
// with attachment and context data

procedure SendDelayedMailToPlayer(date: TDateTime; from: string; email: string;
  subject: string; msg: string; songattachment: string = '');
begin
  GlobalMailSystem.SendDelayedMailToPlayer(date, from, email, subject, msg, songattachment);
end;

procedure Progress_Song(thesong: IXMLSongType);
var
  divisor: integer;
  expdivisor: integer;
  recorddivisor: integer;
  recorddivisor2: integer;
  inspirationbonus: integer;
  exp_points: integer;
  recordexppointshw, recordexppoints: integer;
  added_to_variation, added_to_melody, added_to_originality,
    added_to_recordquality, added_to_songquality: integer;
begin

  (*

    This needs tweaking so that it will correspond
    to the player skill

  *)

  expdivisor := 450 div CalculateRating(player.Turntables, player.Playing,
    player.StagePresence, player.Mixing, player.Composing, player.Hardware,
    player.Software, player.Business, player.voice);
  divisor := 120 div player.Composing;
  recorddivisor := 190 div player.Software;
  recorddivisor2 := 190 div player.Hardware;
  Debug('EXPDivisor = ' + IntToStr(expdivisor));
  Debug('Divisor = ' + IntToStr(divisor));
  Debug('RecordQualityDivisor = ' + IntToStr(recorddivisor));
  Debug('RecordQualityDivisor2 = ' + IntToStr(recorddivisor2));
  Debug('Max value to add: ' + IntToStr(player.Composing div divisor));
  added_to_recordquality := 1 + random(player.Software div recorddivisor);
  added_to_songquality := 1 + random(player.Composing div divisor);
  added_to_variation := 1 + random(player.Composing div divisor);
  added_to_melody := 1 + random(player.Composing div divisor);
  added_to_originality := 1 + random(player.Composing div divisor);
  Debug('Added to recordquality: ' + IntToStr(added_to_recordquality));
  Debug('Added to songquality:   ' + IntToStr(added_to_songquality));
  Debug('Added to variationy:    ' + IntToStr(added_to_variation));
  Debug('Added to melody:        ' + IntToStr(added_to_melody));
  Debug('Added to originality:   ' + IntToStr(added_to_originality));
  if player.Inspiration > 0 then
    inspirationbonus := 1 + random(player.Inspiration)
  else
    inspirationbonus := 0;

  exp_points := random(player.Composing div expdivisor);
  thesong.RecordQuality := thesong.RecordQuality + inspirationbonus +
    added_to_recordquality;
  recordexppoints := random(player.Composing div expdivisor);
  recordexppointshw := random(player.Composing div expdivisor);
  thesong.SongQuality := thesong.SongQuality + inspirationbonus +
    added_to_songquality;

  thesong.Variation := thesong.Variation + inspirationbonus +
    added_to_variation;
  thesong.Melody := thesong.Melody + inspirationbonus + added_to_melody;
  thesong.Originality := thesong.Originality + inspirationbonus +
    added_to_originality;
  thesong.Length := thesong.Length + random(60);
  if inspirationbonus > 0 then
  begin
    player.Inspiration := player.Inspiration - inspirationbonus;
    if player.Inspiration <= 0 then
      player.Inspiration := 0;
  end;

  if thesong.Variation > 100 then
    thesong.Variation := 100;
  if thesong.Melody > 100 then
    thesong.Melody := 100;
  if thesong.Originality > 100 then
    thesong.Originality := 100;
  if thesong.SongQuality > 100 then
    thesong.SongQuality := 100;
  if thesong.RecordQuality > 100 then
    thesong.RecordQuality := 100;

  Debug('Player song progress: ' + BuildTrackTitle(thesong));
  Debug('Song Quality: +' + IntToStr(added_to_songquality));
  Debug('Song Audio Quality: +' + IntToStr(added_to_recordquality));
  Debug('Song Variation: +' + IntToStr(added_to_variation));
  Debug('Song Originality: +' + IntToStr(added_to_originality));
  Debug('Song Melody: +' + IntToStr(added_to_melody));
  Debug('');
  Debug('EXP GAIN:');
  Debug('+' + IntToStr(exp_points) + ' composing');
  Debug('+' + IntToStr(recordexppoints) + ' hardware');
  Debug('+' + IntToStr(recordexppointshw) + ' software');
  if exp_points > 0 then
  begin
    player.Composing := player.Composing + exp_points;
    player.Hardware := player.Hardware + recordexppoints;
    player.Software := player.Software + recordexppointshw;
    if player.Composing > 100 then
    begin
      Debug('composing Skill overflow!');
      player.Composing := 100;
    end;

    if player.Hardware > 100 then
    begin
      Debug('hardware Skill overflow!');
      player.Hardware := 100;
    end;

    if player.Software > 100 then
    begin
      Debug('Software Skill overflow!');
      player.Software := 100;
    end;

    Debug('player composing skill now: ' + IntToStr(player.Composing));
    Debug('player hardware skill now: ' + IntToStr(player.Hardware));
    Debug('player software skill now: ' + IntToStr(player.Software));
  end;

  thesong.progress := thesong.progress + (100 div 4);
end;

procedure SimulatePlayerSongProgress;
var
  T: integer;
begin
  for T := 0 to gamesongs.Count - 1 do
  begin
    if (gamesongs.Song[T].artist = Playerband.Name) and
      (gamesongs.Song[T].Status = 'Composing') and
      (gamesongs.Song[T].progress < 100) then
    begin
      Progress_Song(gamesongs.Song[T]);
      if gamesongs.Song[T].progress > 100 then
        gamesongs.Song[T].progress := 100;

    end;

  end;

end;

function GetLabelDefunctText(src: IXMLRecordLabelType): string;
var
  T: integer;
  lst: TStrings;
  labelartists: TStrings;
  is_sublabel: string;
  has_sublabels: Boolean;
  str: string;
begin

  if src.LabelDefunctAnnouncement <> '' then
    str := src.LabelDefunctAnnouncement;

  Result := str;
end;

function GetNewLabelText(src: IXMLRecordLabelType): string;
var
  T: integer;
  lst: TStrings;
  labelartists: TStrings;
  is_sublabel: string;
  has_sublabels: Boolean;
  str: string;
begin

  if src.LabelLaunchMessage <> '' then
    str := src.LabelLaunchMessage
  else
  begin

    if src.SignedArtists.Count = 0 then
      str := GetStaticTextString(gameworldevents,
        'WE_NEW_RECORDLABEL_NO_ROSTER')
    else
      str := GetStaticTextString(gameworldevents,
        'WE_NEW_RECORDLABEL_HAS_ROSTER');
    str := ReplaceRandomTextGeneric(str, gameworldevents);

    str := StringReplace(str, '%LABELNAME%', src.Name, [rfReplaceAll]);
    str := StringReplace(str, '%CONTACTMAIL%', src.Contact, [rfReplaceAll]);
    if src.ReleasesFixSubGenre = False then
      str := StringReplace(str, '%GENRE%', lowercase(src.ReleasesMainGenre),
        [rfReplaceAll])
    else
      str := StringReplace(str, '%GENRE%', lowercase(src.ReleasesSubGenre),
        [rfReplaceAll]);
    labelartists := TStringlist.Create;
    for T := 0 to src.SignedArtists.Count - 1 do
    begin
      labelartists.Add(src.SignedArtists.contract[T].text);
    end;
    str := StringReplace(str, '%LABELARTISTS%', ListTStrings(labelartists),
      [rfReplaceAll]);

    lst := TStringlist.Create;
    for T := 0 to src.LabelManagers.Count - 1 do
    begin
      lst.Add(src.LabelManagers.Person[T]);
    end;
    str := StringReplace(str, '%LABELMANAGERS%', ListTStrings(lst),
      [rfReplaceAll]);

  end;

  labelartists.Free;
  lst.Free;
  Result := str;
end;

procedure ImportMusicStore(src: IXMLStoreType; dest: IXMLMusicStoresDBType);
var
  s, i: integer;
  digifmt: IXMLFormatType;
  newstore: IXMLStoreType;
begin
  newstore := dest.Add;
  newstore.Name := src.Name;
  newstore.MediaType := src.MediaType;
  newstore.AllowAllGenres := src.AllowAllGenres;
  newstore.GenreFixed := src.GenreFixed;
  newstore.Established := src.Established;
  newstore.MSG_Established := src.MSG_Established;
  newstore.MSG_OrderReceipt := src.MSG_OrderReceipt;
  newstore.MSG_NewsLetter := src.MSG_NewsLetter;
  newstore.PhysicalCopyPriceMod := src.PhysicalCopyPriceMod;
  newstore.MaxShippingDays := src.MaxShippingDays;
  newstore.PhysicalCopyShippingCost := src.PhysicalCopyShippingCost;
  newstore.AboutUs := src.AboutUs;
  for s := 0 to src.DigitalFormats.Count - 1 do
  begin
    digifmt := newstore.DigitalFormats.Add;
    digifmt.text := src.DigitalFormats.format[s].text;
    digifmt.Pricepertrack := src.DigitalFormats.format[s].Pricepertrack;
  end;

  for i := 0 to src.Founders.Count - 1 do
    newstore.Founders.Add(src.Founders.Person[i]);

  for i := 0 to src.AcceptGenres.Count - 1 do
    newstore.AcceptGenres.Add(src.AcceptGenres.Accept[i]);

end;

procedure ImportArtist(src: IXMLBandtype; dest: IXMLPreDefinedArtistsType);
var
  importedband: IXMLBandtype;
  importedalias: IXMLAliasType;
  importedgearhw: IXMLHWItemType;
  importedgearsw: IXMLSWItemType;
  importedgearslib: IXMLLibItemType;
  importedmember: IXMLArtistType;
  importeddisc: artistpool_predefined.IXMLGeneratedDiscType;
  importedtrack: artistpool_predefined.IXMLGeneratedTrackType;
  importedrelease: artistpool_predefined.IXMLGeneratedReleaseType;
  importedartistentry: artistpool_predefined.IXMLReleaseArtistEntryType;
  gearconnection: IXMLInputOverrideType;
  x, Y, i, j: integer;
begin
  importedband := dest.Add;

  importedband.Name := src.Name;

  Debug('Importing artist ' + importedband.Name);
  importedband.BandStartYear := src.BandStartYear;
  if npcminimalbudgetflag = True then
    importedband.Cash := 50 + random(500)
  else
    importedband.Cash := src.Cash;
  importedband.BandBiographyText := src.BandBiographyText;
  importedband.SongNameGeneratorID := src.SongNameGeneratorID;
  importedband.UseCustomNames := src.UseCustomNames;
  importedband.RemixTitleGeneratorID := src.RemixTitleGeneratorID;
  importedband.IsPlayerBand := src.IsPlayerBand;
  importedband.BandFixedSubGenre := src.BandFixedSubGenre;
  importedband.BandMainGenre := src.BandMainGenre;
  importedband.BandSubGenre := src.BandSubGenre;
  importedband.AIScript := src.AIScript;
  importedband.BandWebsite := src.BandWebsite;
  importedband.VocalistOnlyFlag := src.VocalistOnlyFlag;
  importedband.PreferAliases := src.PreferAliases;

  for j := 0 to src.GearList.Software.Count - 1 do
  begin
    importedgearsw := importedband.GearList.Software.Add;
    importedgearsw.Priceoverride := src.GearList.Software.SWItem[j]
      .Priceoverride;
    importedgearsw.text := src.GearList.Software.SWItem[j].text;
  end;

  for j := 0 to src.GearList.SoundLibs.Count - 1 do
  begin
    importedgearslib := importedband.GearList.SoundLibs.Add;
    // let's not use the price override because it causes errors
    importedgearslib.Priceoverride := 0;
    importedgearslib.text := importedband.GearList.SoundLibs.LibItem[j].text;
  end;

  for j := 0 to src.GearList.Hardware.Count - 1 do
  begin
    importedgearhw := importedband.GearList.Hardware.Add;
    importedgearhw.Priceoverride := src.GearList.Hardware.HWItem[j]
      .Priceoverride;
    importedgearhw.Proto := src.GearList.Hardware.HWItem[j].Proto;
    importedgearhw.title := src.GearList.Hardware.HWItem[j].title;

    // if debuglogger <> nil then
    // debuglogger.add('Imported ' + importedband.Name + ' hardware "' +
    // importedgearhw.title + '"');
    for i := 0 to src.GearList.Hardware.HWItem[j].Connections.Count - 1 do
    begin
      gearconnection := importedgearhw.Connections.Add;
      gearconnection.Source_port := src.GearList.Hardware.HWItem[j]
        .Connections.InputOverride[i].Source_port;
      gearconnection.Connect_device := src.GearList.Hardware.HWItem[j]
        .Connections.InputOverride[i].Connect_device;
      gearconnection.Connect_port := src.GearList.Hardware.HWItem[j]
        .Connections.InputOverride[i].Connect_port;
    end;

  end;

  for j := 0 to src.Alt_Aliases.Count - 1 do
  begin
    importedalias := importedband.Alt_Aliases.Add;
    importedalias.GroupMembers := src.Alt_Aliases.Alias[j].GroupMembers;
    importedalias.HideMembersInTitle := src.Alt_Aliases.Alias[j]
      .HideMembersInTitle;
    importedalias.AliasIsGroup := src.Alt_Aliases.Alias[j].AliasIsGroup;
    importedalias.GroupMemberLoopback := src.Alt_Aliases.Alias[j]
      .GroupMemberLoopback;
    importedalias.Diff_genre := src.Alt_Aliases.Alias[j].Diff_genre;
    importedalias.Genreoverride := src.Alt_Aliases.Alias[j].Genreoverride;
    importedalias.AliasProfile := src.Alt_Aliases.Alias[j].AliasProfile;
    importedalias.text := src.Alt_Aliases.Alias[j].text;
  end;

  if src.predefdiscography.Count > 0 then
  begin
    for j := 0 to src.predefdiscography.Count - 1 do
    begin
      importedrelease := importedband.predefdiscography.Add;
      importedrelease.title := src.predefdiscography.GeneratedRelease[j].title;
      importedrelease.triggered := False;

      importedrelease.ReleaseAlias := src.predefdiscography.GeneratedRelease[j]
        .ReleaseAlias;
      importedrelease.UseAlias := src.predefdiscography.GeneratedRelease
        [j].UseAlias;
      importedrelease.IsVA := src.predefdiscography.GeneratedRelease[j].IsVA;
      importedrelease.IsTrueVA := src.predefdiscography.GeneratedRelease
        [j].IsTrueVA;

      importedrelease.releaseuid := src.predefdiscography.GeneratedRelease[j]
        .releaseuid;
      importedrelease.ReleaseParentUID := src.predefdiscography.GeneratedRelease
        [j].ReleaseParentUID;

      importedrelease.NumPressings := src.predefdiscography.GeneratedRelease[j]
        .NumPressings;
      importedrelease.PressingLimit := src.predefdiscography.GeneratedRelease[j]
        .PressingLimit;

      importedrelease.recordlabel := src.predefdiscography.GeneratedRelease[j]
        .recordlabel;
      importedrelease.ReleaseTriggerDate :=
        src.predefdiscography.GeneratedRelease[j].ReleaseTriggerDate;
      importedrelease.ReleaseFormat := src.predefdiscography.GeneratedRelease[j]
        .ReleaseFormat;
      importedrelease.ReleaseGenre := src.predefdiscography.GeneratedRelease[j]
        .ReleaseGenre;
      importedrelease.CoverFront := src.predefdiscography.GeneratedRelease[j]
        .CoverFront;
      importedrelease.CoverBack := src.predefdiscography.GeneratedRelease[j]
        .CoverBack;

      importedrelease.ReleaseNotes := src.predefdiscography.GeneratedRelease[j]
        .ReleaseNotes;
      importedrelease.CDrFlag := src.predefdiscography.GeneratedRelease
        [j].CDrFlag;
      if src.predefdiscography.GeneratedRelease[j].ReleaseArtists.Count > 0 then
      begin
        for x := 0 to src.predefdiscography.GeneratedRelease[j]
          .ReleaseArtists.Count - 1 do
        begin
          importedartistentry := importedrelease.ReleaseArtists.Add;
          importedartistentry.Join := src.predefdiscography.GeneratedRelease[j]
            .ReleaseArtists.ReleaseArtistData[x].Join;
          importedartistentry.text := src.predefdiscography.GeneratedRelease[j]
            .ReleaseArtists.ReleaseArtistData[x].text;
        end;
      end;

      for x := 0 to src.predefdiscography.GeneratedRelease[j]
        .TracksContainer.Count - 1 do
      begin
        importeddisc := importedrelease.TracksContainer.Add;
        importeddisc.CDMixed := src.predefdiscography.GeneratedRelease[j]
          .TracksContainer.GeneratedDisc[x].CDMixed;
        for Y := 0 to src.predefdiscography.GeneratedRelease[j]
          .TracksContainer.GeneratedDisc[x].GeneratedTrack.Count - 1 do
        begin
          importedtrack := importeddisc.GeneratedTrack.Add;
          importedtrack.Len := src.predefdiscography.GeneratedRelease[j]
            .TracksContainer.GeneratedDisc[x].GeneratedTrack.Items[Y].Len;
          importedtrack.text := src.predefdiscography.GeneratedRelease[j]
            .TracksContainer.GeneratedDisc[x].GeneratedTrack.Items[Y].text;
          importedtrack.Featuring := src.predefdiscography.GeneratedRelease[j]
            .TracksContainer.GeneratedDisc[x].GeneratedTrack.Items[Y].Featuring;
          importedtrack.Artistjoin := src.predefdiscography.GeneratedRelease[j]
            .TracksContainer.GeneratedDisc[x].GeneratedTrack.Items[Y]
            .Artistjoin;
          importedtrack.artist := src.predefdiscography.GeneratedRelease[j]
            .TracksContainer.GeneratedDisc[x].GeneratedTrack.Items[Y].artist;
          importedtrack.Remixer := src.predefdiscography.GeneratedRelease[j]
            .TracksContainer.GeneratedDisc[x].GeneratedTrack.Items[Y].Remixer;
        end;

      end;
      // debug('Scripted release "' + importedrelease.Title +
      // '" to be released on ' + importedrelease.RecordLabel +
      // ' (trigger date: ' + importedrelease.ReleaseTriggerDate +
      // ') imported for band ' + importedband.Name);
    end;

  end;

  for j := 0 to src.Members.Count - 1 do
  begin
    importedmember := importedband.Members.Add;
    importedmember.Inspiration := 0;
    importedmember.FirstName := src.Members.artist[j].FirstName;
    importedmember.lastname := src.Members.artist[j].lastname;
    importedmember.BirthYear := src.Members.artist[j].BirthYear;
    importedmember.BirthDate := src.Members.artist[j].BirthDate;
    importedmember.ArtistBio := src.Members.artist[j].ArtistBio;
    // importedmember.BandLeader := predefartists.Band[i].Members.Artist[j].BandLeader;
    importedmember.MemberPhoto := src.Members.artist[j].MemberPhoto;
    importedmember.MemberJoinYear := src.Members.artist[j].MemberJoinYear;
    importedmember.MemberWillLeaveBand := src.Members.artist[j]
      .MemberWillLeaveBand;
    if importedmember.MemberWillLeaveBand = 1 then
      importedmember.MemberLeaveYear := src.Members.artist[j].MemberLeaveYear;
    importedmember.Handle := src.Members.artist[j].Handle;
    importedmember.Gender := src.Members.artist[j].Gender;
    importedmember.Country := src.Members.artist[j].Country;
    importedmember.City := src.Members.artist[j].City;
    importedmember.email := src.Members.artist[j].email;
    importedmember.FavouriteGenre := src.Members.artist[j].FavouriteGenre;
    importedmember.PrimaryRole := src.Members.artist[j].PrimaryRole;
    importedmember.SecondaryRole := src.Members.artist[j].SecondaryRole;
    importedmember.Turntables := src.Members.artist[j].Turntables;
    importedmember.Playing := src.Members.artist[j].Playing;
    importedmember.StagePresence := src.Members.artist[j].StagePresence;
    importedmember.Mixing := src.Members.artist[j].Mixing;
    importedmember.Composing := src.Members.artist[j].Composing;
    importedmember.Hardware := src.Members.artist[j].Hardware;
    importedmember.Software := src.Members.artist[j].Software;
    importedmember.Business := src.Members.artist[j].Business;
    importedmember.voice := src.Members.artist[j].voice;
  end;

end;

function GetTrackListAI(rel: IXMLReleaseType): string;
var
  tracks: TStrings;
  dur: integer;
  Song: IXMLSongType;
  z, s: integer;
  str: string;
begin
  tracks := TStringlist.Create;
  for s := 0 to rel.Tracklist.Count - 1 do
  begin
    if rel.Tracklist.Count > 1 then
      tracks.Add(format('Disc %0.2d:', [s + 1]));
    for z := 0 to rel.Tracklist.Disc[s].Count - 1 do
    begin
      if rel.Tracklist.Disc[s].Track[z].Dynamictrack = False then
      begin
        dur := GetSongDuration(rel, rel.Tracklist.Disc[s].Track[z], gamesongs);
        if rel.VariousArtists = True then
        begin
          Song := GetSongFromRelease(rel, rel.Tracklist.Disc[s].Track[z],
            gamesongs);

          if Song <> nil then
          begin
            tracks.Add(format('%0.2d. %s (%s) ', [z + 1, BuildTrackTitle(Song),
              formatduration(dur)]));
            if Song.Remixer <> '' then
              tracks.Add('Remix by ' + Song.Remixer);
          end;
        end
        else
        begin
          Song := GetSongFromRelease(rel, rel.Tracklist.Disc[s].Track[z],
            gamesongs);

          tracks.Add(format('%0.2d. %s (%s) ',
            [z + 1, BuildTrackTitleNoArtist(Song), formatduration(dur)]));
          if Song.Remixer <> '' then
            tracks.Add('Remix by ' + Song.Remixer);

        end;

      end
      else
      begin
        tracks.Add(format('%0.2d. TBA', [z + 1]));
      end;

    end;
    if rel.Tracklist.Count > 1 then
      tracks.Add('');
  end;

  Result := tracks.text;
  tracks.Free;
end;

function GetTrackList(rel: IXMLReleaseType): string;
var
  tracks: TStrings;
  dur: integer;
  Song: IXMLSongType;
  z, s: integer;
  str: string;
begin
  tracks := TStringlist.Create;
  for s := 0 to rel.Tracklist.Count - 1 do
  begin
    if rel.Tracklist.Count > 1 then
      tracks.Add(format('Disc %0.2d:', [s + 1]));
    for z := 0 to rel.Tracklist.Disc[s].Count - 1 do
    begin
      if rel.Tracklist.Disc[s].Track[z].Dynamictrack = False then
      begin
        dur := GetSongDuration(rel, rel.Tracklist.Disc[s].Track[z], gamesongs);
        if rel.VariousArtists = True then
        begin
          Song := GetSongFromRelease(rel, rel.Tracklist.Disc[s].Track[z],
            gamesongs);

          if Song <> nil then
          begin
            tracks.Add(format('%0.2d. %s (%s) ', [z + 1, BuildTrackTitle(Song),
              formatduration(dur)]));
          end;
        end
        else
          tracks.Add(format('%0.2d. %s (%s) ',
            [z + 1, rel.Tracklist.Disc[s].Track[z].text, formatduration(dur)]));

      end
      else
      begin
        tracks.Add(format('%0.2d. TBA', [z + 1]));
      end;

    end;
    if rel.Tracklist.Count > 1 then
      tracks.Add('');
  end;

  Result := tracks.text;
  tracks.Free;
end;

function GetNewReleaseText(rel: IXMLReleaseType;
  reclabel: IXMLRecordLabelType): string;
var
  tracks: TStrings;
  dur: integer;
  Song: IXMLSongType;
  z, s: integer;
  str: string;
begin
  if (rel.formatsubtype = 'Single') or (rel.formatsubtype = 'Maxi') then
  begin
    if rel.format = 'Vinyl' then
      str := GetStaticTextString(gameworldevents,
        'WE_BAND_RELEASE_SINGLE_12INCH')
    else if rel.format = 'CD' then
      str := GetStaticTextString(gameworldevents, 'WE_BAND_RELEASE_SINGLE_CD')
    else if rel.format = 'Digital' then
      str := GetStaticTextString(gameworldevents,
        'WE_BAND_RELEASE_SINGLE_DIGITAL');
  end
  else if (rel.formatsubtype = 'Album') then
  begin
    if rel.format = 'CD' then
      str := GetStaticTextString(gameworldevents, 'WE_BAND_RELEASE_ALBUM_CD')
    else if rel.format = 'Digital' then
      str := GetStaticTextString(gameworldevents,
        'WE_BAND_RELEASE_ALBUM_DIGITAL');
  end
  else if (rel.formatsubtype = 'Compilation') then
  begin
    if rel.format = 'CD' then
      str := GetStaticTextString(gameworldevents,
        'WE_LABEL_RELEASE_COMPILATION_CD')
    else if rel.format = 'Digital' then
      str := GetStaticTextString(gameworldevents,
        'WE_LABEL_RELEASE_COMPILATION_DIGITAL');

  end;

  str := ReplaceRandomTextGeneric(str, gameworldevents);
  str := StringReplace(str, #10, #13#10, [rfReplaceAll]);
  if rel.CoverImageFront <> '' then
    str := StringReplace(str, '%COVER%',
      '<img src=' + getimagefromdatabaseasstring('GFX\CoverImages\' +
      rel.CoverImageFront) + '">', [rfReplaceAll])
  else
    str := StringReplace(str, '%COVER%', '', [rfReplaceAll]);

  str := StringReplace(str, '%RELNAME%', rel.title, [rfReplaceAll]);
  str := StringReplace(str, '%LABEL%', rel.recordlabel, [rfReplaceAll]);
  if rel.format <> 'Digital' then
    str := StringReplace(str, '%RETPRICE%', format('%0.0m', [rel.RetailPrice]),
      [rfReplaceAll]);

  str := StringReplace(str, '%ARTIST%', GetReleaseArtist(rel), [rfReplaceAll]);
  if rel.LabelHypeText = '' then
    str := StringReplace(str, '%DESCRIPTION%',
      '<i>No description of this release supplied.</i>', [rfReplaceAll])
  else

    str := StringReplace(str, '%DESCRIPTION%', '<i>' + rel.LabelHypeText +
      '</i>', [rfReplaceAll]);
  tracks := TStringlist.Create;
  tracks.Add('<blockquote>' + rel.LabelHypeText + '</blockquote>');

  str := StringReplace(str, '%TRACKLIST%', htmlgettracklist(rel, gamesongs),
    [rfReplaceAll]);
  tracks.Free;
  Result := str;
end;

function ListTStringsNewLine(strs: TStrings): string;
var
  T: integer;
begin
  Result := '';
  for T := 0 to strs.Count - 1 do
  begin
    Result := Result + strs[T];
    if T < strs.Count - 1 then
      Result := Result + #13#10;

  end;

end;

function ListTStringsOnlyCommas(strs: TStrings): string;
var
  T: integer;
begin
  Result := '';
  for T := 0 to strs.Count - 1 do
  begin
    Result := Result + strs[T];
    if T < strs.Count - 1 then
      Result := Result + ', ';

  end;

end;

function ListTStrings(strs: TStrings): string;
var
  T: integer;
begin
  Result := '';
  for T := 0 to strs.Count - 1 do
  begin
    Result := Result + strs[T];
    if T < strs.Count - 2 then
      Result := Result + ', '
    else if T = strs.Count - 2 then
      Result := Result + ' and ';

  end;

end;

function GetNewArtistSignedText(contract: IXMLContractType;
  artist: IXMLBandtype; reclabel: IXMLRecordLabelType;
  timeref: TDateTime): string;
var
  str: string;
  memberlist: TStrings;
  artistlst: TStrings;
  artistcountry: string;
  f: integer;
begin
  try
    artistcountry := artist.Members.artist[0].Country;
    memberlist := TStringlist.Create;
    artistlst := TStringlist.Create;
    for f := 0 to reclabel.SignedArtists.Count - 1 do
    begin
      if reclabel.SignedArtists.contract[f].text <> artist.Name then
        artistlst.Add(reclabel.SignedArtists.contract[f].text);
    end;

    for f := 0 to artist.Members.Count - 1 do
    begin
      if artist.Members.artist[f].Handle <> artist.Members.artist[f].FirstName
      then
        memberlist.Add(artist.Members.artist[f].FirstName + ' "' +
          artist.Members.artist[f].Handle + '" ' + artist.Members.artist[f]
          .lastname + ' (age ' +
          IntToStr(calculateage(strtodate(artist.Members.artist[f].BirthDate),
          timeref)) + ', born in ' + artist.Members.artist[f].BirthDate + ')')
      else

        memberlist.Add(artist.Members.artist[f].FirstName + ' ' +
          artist.Members.artist[f].lastname + ' (age ' +
          IntToStr(calculateage(strtodate(artist.Members.artist[f].BirthDate),
          timeref)) + ', born in ' + artist.Members.artist[f].BirthDate + ')');

    end;

    if reclabel.SignedArtists.Count = 1 then
      str := GetStaticTextString(gameworldevents,
        'WE_BAND_SIGN_DEAL_FIRSTARTIST')
    else
      str := GetStaticTextString(gameworldevents, 'WE_BAND_SIGN_DEAL');
    str := ReplaceRandomTextGeneric(str, gameworldevents);
    str := ReplaceStringTextParam(str, 'ARTISTCNT',
      IntToStr(reclabel.SignedArtists.Count));
    str := ReplaceStringTextParam(str, 'ARTISTLIST', ListTStrings(artistlst));

    str := StringReplace(str, '%MEMBERLIST%', ListTStrings(memberlist),
      [rfReplaceAll]);
    str := StringReplace(str, '%BANDNAME%', artist.Name, [rfReplaceAll]);
    if artist.BandFixedSubGenre = False then
      str := StringReplace(str, '%GENRE%', artist.BandMainGenre, [rfReplaceAll])
    else
      str := StringReplace(str, '%GENRE%', artist.BandSubGenre, [rfReplaceAll]);

    str := StringReplace(str, '%COUNTRY%', artistcountry, [rfReplaceAll]);

    str := StringReplace(str, '%THEIR_UC%', getartistpronounuc2(artist),
      [rfReplaceAll]);
    str := StringReplace(str, '%THEYREUC%', getartistpronounuc3(artist),
      [rfReplaceAll]);
    str := StringReplace(str, '%THEIR%', getartistpronoun(artist),
      [rfReplaceAll]);

    str := StringReplace(str, '%CONTRACTSTART%', contract.Signed_since,
      [rfReplaceAll]);
    str := StringReplace(str, '%CONTRACTEND%', contract.Contract_expire,
      [rfReplaceAll]);

    str := StringReplace(str, '%SINGLESREL%',
      IntToStr(contract.Release_singles), [rfReplaceAll]);
    str := StringReplace(str, '%ALBUMSREL%', IntToStr(contract.Release_albums),
      [rfReplaceAll]);
    str := StringReplace(str, '%DURATION%',
      IntToStr(yearsbetween(strtodate(contract.Contract_expire),
      strtodate(contract.Signed_since))), [rfReplaceAll]);
    str := StringReplace(str, '%RECORDLABEL%', reclabel.Name, [rfReplaceAll]);

    Result := str;
    memberlist.Free;
    artistlst.Free;
  except
    on e: Exception do
    begin
      Debug('VITTU SAAATANA HOMO PERSE PASKA PERKELE ERROR');
      Debug('Tried to vittu do shit and:');
      Debug(e.Message);
      Debug('Vittu saatana variables homo perse:');
      Debug('-------------------');
      Debug('contract start: ' + contract.Signed_since);
      Debug('contract end: ' + contract.Contract_expire);
      Debug('-------------------');
      Debug('Että sillee saatana!');

    end;
  end;

end;

procedure AddNewArtists(const dateref: string);
var
  datecomp: TDateTime;
  aliasind: integer;
  foundwithalias: Boolean;
  compyear: integer;
  z: integer;
  exists: integer;
begin
  datecomp := strtodatetime(dateref);
  compyear := YearOf(datecomp);
  if (dayof(datecomp) = 1) and (MonthOf(datecomp) = 1) then
  begin
    Debug('Start of the year, bringing in new peepz');
  end
  else
  begin
    exit;
  end;

  for z := 0 to predefartists.Count - 1 do
  begin
    if predefartists.band[z].BandStartYear = compyear then
    begin
      Debug('start year for ' + predefartists.band[z].Name + ' = ' +
        IntToStr(predefartists.band[z].BandStartYear));
      exists := getartistindex(predefartists.band[z].Name, gameartists,
        foundwithalias, aliasind);
      if exists = -1 then
      begin
        ImportArtist(predefartists.band[z], gameartists);
        form24.logmessage('Entering the game world this year: ' +
          predefartists.band[z].Name);
      end
      else
        Debug('already exists  at index: ' + IntToStr(exists))
    end;

  end;
  UpdateArtistCache(gameartists);
end;

procedure CheckAndAddNewArtistsForLabel(src: IXMLRecordLabelType;
  dest: IXMLRecordLabelType; dateref: string);
var
  srcband: IXMLBandtype;
  srcind: integer;
  newcontract: IXMLContractType;
  T: integer;
begin
  // debug('add signed artists for '+dest.name+' from predef pool');
  for T := 0 to src.SignedArtists.Count - 1 do
  begin
    // form24.LogMessage(src.SignedArtists.Contract[t].Text + ' -->');
    if (strtodate(src.SignedArtists.contract[T].Signed_since) <=
      strtodate(dateref)) and (ContractExists(src.SignedArtists.contract[T],
      dest) = False) and (dest.LabelActive = True) then
    begin
      Debug('Active record label: ' + src.Name + ', destination: ' + dest.Name);
      Debug('Adding: ' + src.SignedArtists.contract[T].text);
      newcontract := dest.SignedArtists.Add;
      newcontract.text := src.SignedArtists.contract[T].text;
      newcontract.Signed_since := src.SignedArtists.contract[T].Signed_since;
      newcontract.Contract_expire := src.SignedArtists.contract[T]
        .Contract_expire;
      newcontract.Release_singles := src.SignedArtists.contract[T]
        .Release_singles;

      newcontract.Release_albums := src.SignedArtists.contract[T]
        .Release_albums;
      newcontract.ReleaseRoyalty_Artist :=

        src.SignedArtists.contract[T].ReleaseRoyalty_Artist;
      newcontract.ReleaseRoyalty_Label := src.SignedArtists.contract[T]
        .ReleaseRoyalty_Label;
      newcontract.Advanceminimum := src.SignedArtists.contract[T]
        .Advanceminimum;
      newcontract.Advancemaximum := src.SignedArtists.contract[T]
        .Advancemaximum;
      srcind := getartistindex(newcontract.text, gameartists);
      if srcind <> -1 then
      begin
        Debug('SRC IND = ' + IntToStr(srcind));

        Debug('ATTEMPTING TO PERKELE CONVERT ' + dateref + ' to a date');
        AddGameWorldEvent(strtodate(dateref), dest.Name + ' signs new artist: '
          + newcontract.text, True, EVENT_TYPE_ARTIST_SIGNED, -1,
          GetNewArtistSignedText(newcontract, gameartists.band[srcind], dest,
          strtodate(dateref)));

      end
      else
      begin
        if srcind = -1 then
        begin
          Debug('SRC IND = -1');
          srcind := getartistindex(newcontract.text, predefartists);

          if srcind <> -1 then
          begin
            Debug('ATTEMPTING TO PERKELE CONVERT ' + dateref + ' to a date');

            ImportArtist(predefartists.band[srcind], gameartists);
            AddGameWorldEvent(strtodate(dateref),
              dest.Name + ' signs new artist: ' + newcontract.text, True,
              EVENT_TYPE_ARTIST_SIGNED, -1, GetNewArtistSignedText(newcontract,
              predefartists.band[srcind], dest, strtodate(dateref)));
          end;
        end;
      end;

    end;

  end;

end;

function ContractExists(const contract: IXMLContractType;
  const reclabel: IXMLRecordLabelType): Boolean;
var
  T: integer;
begin
  Result := False;
  for T := 0 to reclabel.SignedArtists.Count - 1 do
  begin
    if contract.text = reclabel.SignedArtists.contract[T].text then
    begin
      Result := True;
      exit;
    end;
  end;
end;

function GetUnsignedArtists: string;
var
  T: integer;

begin
  Result := '';
  for T := 0 to gameartists.Count - 1 do
  begin
    if ArtistHasContract(gameartists.band[T].Name, gamerecordlabels) = False
    then
      Result := Result + gameartists.band[T].Name + ' (' + gameartists.band[T]
        .BandMainGenre + ' / ' + gameartists.band[T].BandSubGenre + ')'#13#10;
  end;

end;

procedure ImportSceneGroup(src: IXMLSceneGroupType;
  dest: IXMLReleaseGroupDBType);
var
  newmsg: IXMLMsgDataType;
  importedgroup: IXMLSceneGroupType;
var
  i, T: integer;
begin
  importedgroup := dest.Add;

  importedgroup.Name := src.Name;
  importedgroup.Abbreviation := src.Abbreviation;
  importedgroup.IncludeCatalogNo := src.IncludeCatalogNo;
  importedgroup.GroupComment := src.GroupComment;
  importedgroup.GroupSkill := src.GroupSkill;
  importedgroup.NFOSettings.WordWrapWidth := src.NFOSettings.WordWrapWidth;
  importedgroup.NFOSettings.CenteringLength := src.NFOSettings.CenteringLength;
  importedgroup.NFOSettings.MaxTitleLength := src.NFOSettings.MaxTitleLength;

  importedgroup.NFOTemplate := src.NFOTemplate;

  importedgroup.NFOTemplate := src.NFOTemplate;

  if src.ReleaseCommentMessages.Count > 0 then
  begin
    for T := 0 to src.ReleaseCommentMessages.Count - 1 do
    begin
      newmsg := importedgroup.ReleaseCommentMessages.Add;
      newmsg.Id := src.ReleaseCommentMessages.MsgData[T].Id;
      Debug('Import releasecomments ID: ' + newmsg.Id);
      for i := 0 to src.ReleaseCommentMessages.MsgData[T].Count - 1 do
        newmsg.Add(src.ReleaseCommentMessages.MsgData[T].RandomMsg[i]);
    end;
    Debug('Resulting count: ' +
      IntToStr(importedgroup.ReleaseCommentMessages.Count));
  end;

  if src.ReleaseNoteMessages.Count > 0 then
  begin

    for T := 0 to src.ReleaseNoteMessages.Count - 1 do
    begin
      newmsg := importedgroup.ReleaseNoteMessages.Add;
      newmsg.Id := src.ReleaseNoteMessages.MsgData[T].Id;
      Debug('Import releasenotes ID: ' + newmsg.Id);
      for i := 0 to src.ReleaseNoteMessages.MsgData[T].Count - 1 do
        newmsg.Add(src.ReleaseNoteMessages.MsgData[T].RandomMsg[i]);
    end;
    Debug('Resulting count: ' +
      IntToStr(importedgroup.ReleaseNoteMessages.Count));
  end;

  for T := 0 to src.ReleaseGenres.Count - 1 do
    importedgroup.ReleaseGenres.Add(src.ReleaseGenres.RelGenreData[T]);

  for T := 0 to src.OutputFormats.Count - 1 do
    importedgroup.OutputFormats.Add(src.OutputFormats.OutFMT[T]);

  for T := 0 to src.ReleaseFormats.Count - 1 do
    importedgroup.ReleaseFormats.Add(src.ReleaseFormats.RelFMT[T]);

end;

function TrackExistsInMix(Name: string; mix: IXMLLiveSetType): Boolean;
var
  u: integer;
begin
  Result := False;
  for u := 0 to mix.Tracklist.Count - 1 do
  begin
    if name = mix.Tracklist.Track[u].text then
    begin
      Result := True;
      exit;
    end;
  end;
end;

function MixNameExists(self: integer; Name: string): Boolean;
var
  x: integer;
begin
  Result := False;
  if name = '' then
    exit;

  for x := 0 to gamelivesets.LiveSet.Count - 1 do
  begin
    if (gamelivesets.LiveSet.Items[x].Name = name) and (x <> self) then
    begin
      Result := True;
      exit;

    end;
  end;
end;

function GetPlayCountForRelease(uid: string): integer;
var
  z, u: integer;
begin
  Result := 0;
  for u := 0 to gamelivesets.LiveSet.Count - 1 do
  begin
    for z := 0 to gamelivesets.LiveSet.Items[u].Tracklist.Count - 1 do
    begin
      if uid = gamelivesets.LiveSet.Items[u].Tracklist.Track[z].releaseuid then
      begin
        inc(Result);
      end;
    end;
  end;
end;

function GetPlayCountForTrackRadioshow(uid: string; showid: string): integer;
var
  z, u: integer;
begin
  Result := 0;
  for u := 0 to gamelivesets.LiveSet.Count - 1 do
  begin
    if showid = gamelivesets.LiveSet.Items[u].RadioShowID then
    begin
      for z := 0 to gamelivesets.LiveSet.Items[u].Tracklist.Count - 1 do
      begin
        if uid = gamelivesets.LiveSet.Items[u].Tracklist.Track[z].SongUID then
        begin
          inc(Result);
        end;
      end;
    end;

  end;
end;

function GetPlayCountForTrack(uid: string): integer;
var
  z, u: integer;
begin
  Result := 0;
  for u := 0 to gamelivesets.LiveSet.Count - 1 do
  begin
    for z := 0 to gamelivesets.LiveSet.Items[u].Tracklist.Count - 1 do
    begin
      if uid = gamelivesets.LiveSet.Items[u].Tracklist.Track[z].SongUID then
      begin
        inc(Result);
      end;
    end;
  end;
end;

function GetVolumeInSeries(artist: string; seriesname: string;
  refindex: integer): integer;
var
  i: integer;
begin
  Debug('GetVolumeInSeries(' + artist + ',' + seriesname + ')');
  Result := 0;
  for i := 0 to gamereleases.Count - 1 do
  begin
    if (gamereleases.Release[i].CompilationSeries = seriesname) and
      (artist = gamereleases.Release[i].artist) and (i <> refindex) then
    begin
      // Debug('INC! at index:'+inttostr(i)+', '+getreleasetitle(gamereleases[i], gamerecordlabels, false));
      inc(Result);
    end;
  end;
  Debug('Result: ' + IntToStr(Result));
end;

function CreateReleaseFromUnreleasedTracks(artist: IXMLBandtype;
  dateref: TDateTime): IXMLReleaseType;
var
  h: integer;
  thelabel: IXMLRecordLabelType;
  pickedsong: string;
  pickedsongind: integer;
  Disc: IXMLDiscType;
  trak: predefinedreleases.IXMLTrackType;
  getsong: IXMLSongType;
  songind: integer;
  maxduration: integer;
  isitreleased: Boolean;
  start: integer;
  lastrelease: integer;
  totalduration: integer;
  unreleasedtrackslist: TStrings;
begin
  unreleasedtrackslist := TStringlist.Create;
  start := 0;
  for h := 0 to gamesongs.Count - 1 do
  begin
    if (gamesongs.Song[h].releaseuid = '') and
      (gamesongs.Song[h].artist = artist.Name) then
    begin
      isitreleased := CheckSongISReleased(gamesongs.Song[h], start,
        lastrelease);
      start := lastrelease;
      if isitreleased = True then
      begin
        Debug('HUIJAUS PERKELE ' + BuildTrackTitle(gamesongs.Song[h]) +
          ' is already released.');
      end
      else
        unreleasedtrackslist.Add(gamesongs.Song[h].SongUID);
    end;
  end;

  if unreleasedtrackslist.Count = 0 then
  begin
    unreleasedtrackslist.Free;
    exit;
  end;
  Result := gamereleases.Add;
  Result.artist := artist.Name;

  thelabel := GetArtistLabelXML(artist.Name, gamerecordlabels);
  if thelabel = nil then
  begin
    (*
      function ChooseLabelXML(artist: string; genre: string; fixsubgenre: boolean;
      subgenre: string; recordlabelpool: IXMLPreDefRecordlabelsType): IXMLRecordLabelType;
    *)
    thelabel := ChooseLabelXML(artist.Name, artist.BandMainGenre,
      artist.BandFixedSubGenre, artist.BandSubGenre, gamerecordlabels);
    Debug('Chosen label = ' + thelabel.Name);
  end;

  if thelabel.ReleaseSettings.Cd = True then
  begin
    maxduration := 45 * 60;
    Result.format := 'CD'
  end
  else if thelabel.ReleaseSettings.Vinyl = True then
  begin
    maxduration := 45 * 60;
    Result.format := 'Vinyl'
  end
  else if thelabel.ReleaseSettings.Digital = True then
  begin
    Result.format := 'Digital';
    maxduration := 79 * 60;
  end;

  Result.formatsubtype := 'Single';

  totalduration := 0;
  Disc := Result.Tracklist.Add;
  Disc.CDIsMixed := False;
  while totalduration < maxduration do
  begin
    pickedsongind := random(unreleasedtrackslist.Count);
    pickedsong := unreleasedtrackslist[pickedsongind];

    songind := FindTrackByUID(pickedsong, gamesongs, 0);
    if songind <> -1 then
    begin
      trak := Disc.Add;
      trak.SongUID := gamesongs.Song[songind].SongUID;
      if gamesongs.Song[songind].VersionName <> '' then
        trak.text := gamesongs.Song[songind].Name + ' (' + gamesongs.Song
          [songind].VersionName + ')'
      else

        trak.text := gamesongs.Song[songind].Name;
      trak.Dynamictrack := False;
      trak.ExternalRemixSrcFlag := False;
      trak.Sourcetrack := 0;
      trak.Sourcedisc := 0;
      trak.ExternalRemixSrcTrack := 0;
      trak.Order := Disc.Count;

      inc(totalduration, gamesongs.Song[songind].Length);
      Debug('Added track: ' + BuildTrackTitle(gamesongs.Song[songind]) +
        ' tracks left in list: ' + IntToStr(unreleasedtrackslist.Count));
      unreleasedtrackslist.Delete(pickedsongind);
      if unreleasedtrackslist.Count = 0 then
        break;

    end;
    // delete song from list after picking so it cannot be picked again,
    // hopefully this works without errors
  end;
  Result.UseAlias := False;
  Result.recordlabel := thelabel.Name;
  Result.VariousArtists := False;
  Result.SongStartIndex := 0;
  Result.SongEndIndex := 0;
  Result.NumberOfPressings := 1;
  Result.ManufactureAmountOverride := -1;
  Result.CDrFlag := False;
  Result.genre := artist.BandMainGenre + ' / ' + artist.BandSubGenre;
  Result.CompilationSeries := 'Unreleased Tracks';
  Result.CompilationVolume := GetVolumeInSeries(artist.Name,
    'Unreleased Tracks', gamereleases.Count - 1);
  Result.title := 'Unreleased Tracks Volume ' +
    IntToStr(Result.CompilationVolume + 1);
  // result.title := GenerateTrackNameEX;
  // result.Title := GenerateReleaseName(Result, gamereleases.Count - 1,
  // gameartists, gamereleases, gamesongs);
  Result.IsDemo := False;
  Result.ReleaseStatus := 'Unreleased';
  Result.ReleaseNumber := GetReleaseID(Result, gamereleases, gamerecordlabels);
  Result.ReleaseDate := SetReleaseDate(incday(dateref, 2 + random(5)), Result);
  Result.UseSubLabel := False;
  Result.JointAlias := False;
  Result.UseOnlyJointAlias := False;

  BuildRelease(Result, gameartists, gamesongs, gamereleases, gamerecordlabels);
  UpdateReleaseCache(gamerecordlabels, gamereleases);
  UpdateSongCache(gamesongs);
  AddReleaseToDB(Result);
  unreleasedtrackslist.Free;
end;

procedure ProcessUnreleasedTracksToLabel(dateref: TDateTime);
var
  listofartists: TStrings;
  i: integer;
  artiststr: string;
  newrel: IXMLReleaseType;
  artist: IXMLBandtype;
  choice: integer;
  foundwithalias: Boolean;
  aliasind: integer;
  IndexOf, artistind: integer;
begin
  choice := random(500);

  if choice < 15 then
  begin
    listofartists := TStringlist.Create;
    for i := 0 to gamesongs.Count - 1 do
    begin
      if (gamesongs.Song[i].releaseuid = '') and
        (gamesongs.Song[i].artist <> Playerband.Name) then
      begin
        if listofartists.IndexOf(gamesongs.Song[i].artist) = -1 then
        begin
          listofartists.Add(gamesongs.Song[i].artist);
        end;
      end;
    end;
    if listofartists.Count = 0 then
    begin

      listofartists.Free;
      exit;

    end;
    Debug(IntToStr(listofartists.Count) + ' artists in list. picking one..');
    artistind := random(listofartists.Count);
    artiststr := listofartists[artistind];
    IndexOf := getartistindex(artiststr, gameartists, foundwithalias, aliasind);
    if IndexOf <> -1 then
    begin
      artist := gameartists.band[IndexOf];
      Debug('Chose: ' + artist.Name);
      newrel := CreateReleaseFromUnreleasedTracks(artist, dateref);
    end;
    listofartists.Free;
  end;

end;

function HTMLGetTrackListString(tracknum: integer;
  trackdata: PredefinedLivesets.IXMLTrackType): string;
var
  tracktext: string;
  extrainfo: string;
begin
  if trackdata.extrainfo <> '' then
  begin
    extrainfo := '[<b>' + trackdata.extrainfo + '</b>]';
  end;

  tracktext := trackdata.text;

  if trackdata.Cdr = True then
    Result := format('%0.2d', [tracknum + 1]) + '. ' + tracktext + ' [CDr] ' +
      extrainfo
  else
    Result := format('%0.2d', [tracknum + 1]) + '. ' + tracktext + ' [' +
      trackdata.recordlabel + ']' + extrainfo;

end;

function GetTrackListString(tracknum: integer;
  trackdata: PredefinedLivesets.IXMLTrackType): string;
var
  tracktext: string;
  extrainfo: string;
begin
  if trackdata.extrainfo <> '' then
  begin
    extrainfo := '[' + trackdata.extrainfo + ']';
  end;

  tracktext := trackdata.text;

  if trackdata.Cdr = True then
    Result := format('%0.2d', [tracknum + 1]) + '. ' + tracktext + ' [CDr] ' +
      extrainfo
  else

    Result := format('%0.2d', [tracknum + 1]) + '. ' + tracktext + ' [' +
      trackdata.recordlabel + ']' + extrainfo;

end;

function GenerateMix(artist: IXMLBandtype; dateref: TDateTime;
  nameoverride: string = ''; typeoverride: string = '';
  venuedataoverride: string = ''; lengthoverride: integer = -1;
  radioshowgenres: Boolean = False;
  radioshowgenredata: IXMLValidGenresType = nil): IXMLLiveSetType;
var
  numtrackstoplay, Y: integer;
  first_track_bpm: integer;
  genre: string;
  actualduration: integer;
  Disc, Track: integer;
  therel: IXMLReleaseType;
  lookup: string;
  Song: IXMLSongType;
  newdisc: IXMLDiscType;
  newtrack: predefinedreleases.IXMLTrackType;
  mixrel: IXMLReleaseType;
  trk: PredefinedLivesets.IXMLTrackType;
  last, choose: integer;
  unreltrackind: integer;
  target_length: integer;
  j, shufflecount: integer;
  threshold: integer;
  relnum: integer;
  isreleased: Boolean;
  newsong: IXMLSongType;
  unreltracks: TStrings;
  pitchpercentage: extended;
begin
  Debug('GenerateMix() -- ' + artist.Name);
  genre := artist.BandMainGenre + ' / ' + artist.BandSubGenre;
  if radioshowgenres = True then
  begin
    Debug('Genre count: ' + IntToStr(radioshowgenredata.Count));

    CollectSinglesForRadioshow(radioshowgenredata, genre_release_list,
      genre_rellist_size, gamereleases, gamerecordlabels)
  end
  else

    CollectSinglesForMix(genre, genre_release_list, genre_rellist_size,
      gamereleases, gamerecordlabels);
  Debug('CollectSinglesForMix Result: ' + IntToStr(genre_rellist_size) +
    ' releases.');
  if genre_rellist_size = 0 then
  begin
    Debug('Exit! No releases found.');
  end;
  unreltracks := TStringlist.Create;
  for Y := 0 to gamesongs.Count - 1 do
  begin
    if (gamesongs.Song[Y].releaseuid = '') and
      (gamesongs.Song[Y].genre + ' / ' + gamesongs.Song[Y].SubGenre = genre)
    then
    begin
      unreltracks.Add(gamesongs.Song[Y].SongUID);

      // debug('Unreltrack: '+buildtracktitle(newsong));
    end;
  end;
  // Debug('Unreltracks: '+inttostr(unreltracks.count));

  if radioshowgenres = True then
  begin
    CollectSinglesByArtistRadioShow(artist, radioshowgenredata,
      ownreleases_list, ownreleases_list_size, gamereleases, gamerecordlabels);

  end
  else
    CollectSinglesByArtist(artist, genre, ownreleases_list,
      ownreleases_list_size, gamereleases, gamerecordlabels);

  Debug('number of releases available for playing: ' +
    IntToStr(genre_rellist_size));

  if genre_rellist_size < 8 then
  begin
    Debug('Not enough releases to play!');
    exit;
  end;

  mixrel := gamereleases.Add;
  Result := gamelivesets.LiveSet.Add;
  Result.artist := artist.Name;
  // Add some random livesets names
  if nameoverride = '' then
  begin
    if randomtextstringexists(gamemixnames,
      'MIX_NAMES_' + uppercase(artist.Name)) then
      Result.Name := GetRandomTextString(gamemixnames,
        'MIX_NAMES_' + uppercase(artist.Name))
    else if randomtextstringexists(gamemixnames,
      'MIX_NAMES_' + uppercase(artist.BandSubGenre)) then
      Result.Name := GetRandomTextString(gamemixnames,
        'MIX_NAMES_' + uppercase(artist.BandSubGenre))
    else if randomtextstringexists(gamemixnames,
      'MIX_NAMES_' + uppercase(artist.BandMainGenre)) then
      Result.Name := GetRandomTextString(gamemixnames,
        'MIX_NAMES_' + uppercase(artist.BandMainGenre))
    else
      Result.Name := GetRandomTextString(gamemixnames, 'MIX_NAMES_GENERIC');

    while MixNameExists(gamelivesets.LiveSet.Count - 1, Result.Name) and
      (Result.Name <> '') do
    begin
      Debug('DO WHILE, mix name exists?');
      if randomtextstringexists(gamemixnames,
        'MIX_NAMES_' + uppercase(artist.Name)) then
        Result.Name := GetRandomTextString(gamemixnames,
          'MIX_NAMES_' + uppercase(artist.Name))
      else if randomtextstringexists(gamemixnames,
        'MIX_NAMES_' + uppercase(artist.BandSubGenre)) then
        Result.Name := GetRandomTextString(gamemixnames,
          'MIX_NAMES_' + uppercase(artist.BandSubGenre))
      else if randomtextstringexists(gamemixnames,
        'MIX_NAMES_' + uppercase(artist.BandMainGenre)) then
        Result.Name := GetRandomTextString(gamemixnames,
          'MIX_NAMES_' + uppercase(artist.BandMainGenre))
      else
        Result.Name := GetRandomTextString(gamemixnames, 'MIX_NAMES_GENERIC');
    end;
  end
  else
    Result.Name := nameoverride;

  mixrel.title := Result.Name;
  mixrel.artist := Result.artist;
  mixrel.CDrFlag := True;
  mixrel.RetailPrice := 0.0;
  mixrel.recordlabel := '';
  mixrel.format := 'Digital';
  if typeoverride = 'radio_show' then
    mixrel.formatsubtype := 'Radio Show'
  else
    mixrel.formatsubtype := 'Mix';

  mixrel.CopiesMade := -1;
  mixrel.CopiesAvailable := -1;
  mixrel.NumberOfPressings := -1;
  // mixrel.VariousArtists := true;
  mixrel.releaseuid := GenerateUniqueID;
  mixrel.ReleaseDate := datetostr(dateref);
  mixrel.ReleaseStatus := 'Released';
  mixrel.JointAlias := False;
  mixrel.UseOnlyJointAlias := False;
  mixrel.UseSubLabel := False;
  mixrel.VariousArtists := True;
  mixrel.UseAlias := False;
  mixrel.ReleaseNumber := 0;
  mixrel.genre := genre;

  mixrel.ManufactureAmountOverride := -1;
  Debug(artist.Name + ' - ' + Result.Name);
  if typeoverride <> '' then
    Result.Type_ := typeoverride
  else

    Result.Type_ := 'studio_mix';
  Result.PerformDate := datetostr(dateref);
  if venuedataoverride <> '' then
    Result.VenueData := venuedataoverride
  else

    Result.VenueData := 'Home Studio';

  mixrel.VenueData := Result.VenueData;
  numtrackstoplay := 9 + random(12);
  Result.Total_length := 0;
  newdisc := mixrel.Tracklist.Add;
  newdisc.CDIsMixed := True;
  newdisc.Disc_Title := 'Mixed by ' + artist.Name;
  if lengthoverride <> -1 then
    target_length := 60 * lengthoverride
  else
    target_length := 60 * (60 * (1 + random(3)));

  // Adjust target length:
  target_length := target_length - (60 * random(3));

  while ((Result.Total_length) < target_length) do
  begin
    trk := Result.Tracklist.Add;
    newtrack := newdisc.Add;
          gamesongs.Count);
        if unreltrackind <> -1 then
        begin
          Song := gamesongs.Song[unreltrackind];
          isreleased := CheckSongISReleased(Song, 0, last);
          if isreleased = True then
          begin
            Debug('SONG IS VITU RELEASED SAATANA');
            therel := getsongrelease(Song, 0, last);
            Debug('track: ' + BuildTrackTitle(Song));
            Debug('release: ' + GetReleaseTitle(therel,
              gamerecordlabels, False));
          end
          else
          begin
            therel := nil;
            Debug('release set to NIL');
            Debug('Track = ' + BuildTrackTitle(Song));
          end;

        end;
      end
      else if (choose < threshold) and (ownreleases_list_size > 2) then
      begin
        relnum := random(ownreleases_list_size);
        therel := gamereleases.Release[ownreleases_list[relnum]];
        Disc := random(therel.Tracklist.Count);
        Track := random(therel.Tracklist.Disc[Disc].Count);

        Song := GetSongFromRelease(therel, therel.Tracklist.Disc[Disc].Track
          [Track], gamesongs);
      end
      else
      begin
        relnum := random(genre_rellist_size);
        therel := gamereleases.Release[genre_release_list[relnum]];
        Disc := random(therel.Tracklist.Count);
        Track := random(therel.Tracklist.Disc[Disc].Count);
        Song := GetSongFromRelease(therel, therel.Tracklist.Disc[Disc].Track
          [Track], gamesongs);
      end;
    end;

    while (TrackExistsInMix(BuildTrackTitle(Song), Result)) or
      (Song.VersionName = 'Radio Mix') or (Song.VersionName = 'Radio Edit') or
      (Song.VersionName = 'Acappella') or (Song.VersionName = 'Acapella') or
      (Song.VersionName = 'Accapella') or
      (pos(widestring('Intro'), Song.Name) <> 0) do
    begin
      Debug('song existed or had shit: ' + Song.VersionName);
      choose := random(40);
      threshold := 1 + random(4);

      if (choose < threshold) and (ownreleases_list_size > 2) then
      begin
        relnum := random(ownreleases_list_size);
        therel := gamereleases.Release[ownreleases_list[relnum]];
        Disc := random(therel.Tracklist.Count);
        Track := random(therel.Tracklist.Disc[Disc].Count);
        Debug('Repicked self release: ' + GetReleaseTitle(therel,
          gamerecordlabels, False));
      end
      else
      begin
        relnum := random(genre_rellist_size);
        therel := gamereleases.Release[genre_release_list[relnum]];
        Disc := random(therel.Tracklist.Count);
        Track := random(therel.Tracklist.Disc[Disc].Count);
        Debug('Repicked general release: ' + GetReleaseTitle(therel,
          gamerecordlabels, False));
      end;
      Song := GetSongFromRelease(therel, therel.Tracklist.Disc[Disc].Track
        [Track], gamesongs);

    end;

    trk.Originalduration := Song.Length;
    trk.Playdurationpercentage := 60 + random(18);
    if therel <> nil then
    begin
      if strtodate(therel.ReleaseDate) > dateref then
      begin
        Debug('Upcoming release played! ' + datetostr(dateref) + ' vs ' +
          therel.ReleaseDate);
        trk.extrainfo := 'Upcoming release (' + therel.ReleaseDate + ')';
      end;
      trk.Cdr := False;
      trk.recordlabel := therel.recordlabel;
      trk.releaseuid := therel.releaseuid;
    end
    else
    begin
      Debug('The Release was NIL, CDR FLAG ENABLED.');
      if Song.releaseuid <> '' then
      begin
        Debug('BUT SONG HAS RELEASE UID "' + Song.releaseuid + '" WTF MAB!');
      end;
      trk.Cdr := True;
      trk.extrainfo := 'Artist promo track';

      trk.recordlabel := '';
      trk.releaseuid := '';
    end;
    // These are used for tracking DJ support on releases

    trk.SongUID := Song.SongUID;
    trk.text := BuildTrackTitle(Song);
    Debug('Track: ' + trk.text + ' CDR=' + booltostr(trk.Cdr, True));

    trk.Originalbpm := Song.BPM;

    actualduration := Trunc(trk.Originalduration *
      (trk.Playdurationpercentage / 100));

    newtrack.ExternalRemixSrcFlag := True;
    // newtrack.ExternalRemixSrcRelease := therel.ReleaseUID;

    newtrack.Dynamictrack := False;
    newtrack.SongUID := Song.SongUID;
    newtrack.text := BuildTrackTitle(Song);
    newtrack.Durationoverride := IntToStr(actualduration);
    newtrack.Sourcetrack := 0;
    newtrack.Sourcedisc := 0;
    Result.Total_length := Result.Total_length + actualduration;

  end;
  Result.Global_bpm := Result.Tracklist.Track[0].Originalbpm;

  BuildRelease(mixrel, gameartists, gamesongs, gamereleases, gamerecordlabels);
  UpdateReleaseCache(gamerecordlabels, gamereleases);
  AddGameWorldEvent(incday(strtodate(mixrel.ReleaseDate), 1), '', False,
    EVENT_TYPE_SCENE_RELEASE, gamereleases.Count - 1, '');

  unreltracks.Free;
end;

procedure SimulateMixesAndLivesets(dateref: TDateTime);
var
  eplen, choice: integer;
  artind, z, x, u: integer;
  artist: IXMLBandtype;
  artistlist: TStrings;
  themix: IXMLLiveSetType;
begin
  // check radio schedule

  for x := 0 to TheRadioShows.Count - 1 do
  begin
    for u := 0 to TheRadioShows.RadioShowList[x].Count - 1 do
    begin
      for z := 0 to TheRadioShows.RadioShowList[x].RadioShow[u]
        .AiringSettings.AiringList.Count - 1 do
      begin
        if (dateref = strtodate(TheRadioShows.RadioShowList[x].RadioShow[u]
          .AiringSettings.AiringList.Episode[z].text)) then
        begin
          Debug('Episode match! ' + TheRadioShows.RadioShowList[x].artist +
            ' - ' + TheRadioShows.RadioShowList[x].RadioShow[u].ShowName +
            ', episode ' + IntToStr(z));
          artind := getartistindex(TheRadioShows.RadioShowList[x].artist,
            gameartists);
          artist := gameartists.band[artind];
          if TheRadioShows.RadioShowList[x].RadioShow[u]
            .AiringSettings.AiringList.Episode[z].lengthoverride <> -1 then
            eplen := TheRadioShows.RadioShowList[x].RadioShow[u]
              .AiringSettings.AiringList.Episode[z].lengthoverride
          else
            eplen := TheRadioShows.RadioShowList[x].RadioShow[u]
              .AiringSettings.EpisodeLength;
          if TheRadioShows.RadioShowList[x].RadioShow[u]
            .AiringSettings.AiringList.Episode[z].title <> '' then
          begin
            themix := GenerateMix(artist, dateref,
              format('%s %0.3d: %s',
              [TheRadioShows.RadioShowList[x].RadioShow[u].ShowName, z + 1,
              TheRadioShows.RadioShowList[x].RadioShow[u]
              .AiringSettings.AiringList.Episode[z].title]), 'radio_show',
              TheRadioShows.RadioShowList[x].RadioShow[u]
              .AiringSettings.Channel, eplen, True,
              TheRadioShows.RadioShowList[x].RadioShow[u]
              .AiringSettings.ValidGenres);
          end
          else

            themix := GenerateMix(artist, dateref,
              format('%s %0.3d', [TheRadioShows.RadioShowList[x].RadioShow[u]
              .ShowName, z + 1]), 'radio_show',
              TheRadioShows.RadioShowList[x].RadioShow[u]
              .AiringSettings.Channel, eplen, True,
              TheRadioShows.RadioShowList[x].RadioShow[u]
              .AiringSettings.ValidGenres);

          themix.RadioShowID := TheRadioShows.RadioShowList[x].RadioShow
            [u].UniqueID;

        end;
      end;
    end;
  end;

  choice := random(11500);
  if choice < 20 then
  begin
    Debug('Liveset generating...');
    artistlist := TStringlist.Create;
    for u := 0 to gameartists.Count - 1 do
    begin
      if (gameartists.band[u].BandMainGenre = Playerband.BandMainGenre) and
        (gameartists.band[u].BandSubGenre = Playerband.BandSubGenre) then
        artistlist.Add(gameartists[u].Name);
    end;
    u := random(artistlist.Count);
    x := getartistindex(artistlist[u]);
    artist := gameartists.band[x];
    themix := GenerateMix(artist, game_date);
    Debug('The Mix == ' + themix.artist + ' - ' + themix.Name);
  end;
end;

procedure UpdateLabelPredefs(importedrecordlabel: IXMLRecordLabelType;
  src: IXMLRecordLabelType; startindex: integer);
var
  j, x, Y: integer;
  importedtrack: recordlabels.IXMLGeneratedTrackType;
  importedartistentry: recordlabels.IXMLReleaseArtistEntryType;
  importeddisc: recordlabels.IXMLGeneratedDiscType;
  importedrelease: recordlabels.IXMLGeneratedReleaseType;
begin

  for j := startindex to src.predefdiscography.Count - 1 do
  begin
    importedrelease := importedrecordlabel.predefdiscography.Add;
    importedrelease.artist := src.predefdiscography.GeneratedRelease[j].artist;
    importedrelease.title := src.predefdiscography.GeneratedRelease[j].title;

    importedrelease.releaseuid := src.predefdiscography.GeneratedRelease[j]
      .releaseuid;
    importedrelease.ReleaseParentUID := src.predefdiscography.GeneratedRelease
      [j].ReleaseParentUID;
    importedrelease.ReleaseAlias := src.predefdiscography.GeneratedRelease[j]
      .ReleaseAlias;
    importedrelease.UseAlias := src.predefdiscography.GeneratedRelease
      [j].UseAlias;

    importedrelease.IsVA := src.predefdiscography.GeneratedRelease[j].IsVA;
    importedrelease.IsTrueVA := src.predefdiscography.GeneratedRelease
      [j].IsTrueVA;
    importedrelease.triggered := False;

    importedrelease.NumPressings := src.predefdiscography.GeneratedRelease[j]
      .NumPressings;
    importedrelease.PressingLimit := src.predefdiscography.GeneratedRelease[j]
      .PressingLimit;

    importedrelease.recordlabel := src.predefdiscography.GeneratedRelease[j]
      .recordlabel;
    importedrelease.ReleaseTriggerDate := src.predefdiscography.GeneratedRelease
      [j].ReleaseTriggerDate;
    importedrelease.ReleaseFormat := src.predefdiscography.GeneratedRelease[j]
      .ReleaseFormat;
    importedrelease.ReleaseGenre := src.predefdiscography.GeneratedRelease[j]
      .ReleaseGenre;
    importedrelease.CoverFront := src.predefdiscography.GeneratedRelease[j]
      .CoverFront;
    importedrelease.CoverBack := src.predefdiscography.GeneratedRelease[j]
      .CoverBack;

    importedrelease.ReleaseNotes := src.predefdiscography.GeneratedRelease[j]
      .ReleaseNotes;
    importedrelease.CDrFlag := src.predefdiscography.GeneratedRelease
      [j].CDrFlag;

    if src.predefdiscography.GeneratedRelease[j].ReleaseArtists.Count > 0 then
    begin
      for x := 0 to src.predefdiscography.GeneratedRelease[j]
        .ReleaseArtists.Count - 1 do
      begin
        importedartistentry := importedrelease.ReleaseArtists.Add;
        importedartistentry.Join := src.predefdiscography.GeneratedRelease[j]
          .ReleaseArtists.ReleaseArtistData[x].Join;
        importedartistentry.text := src.predefdiscography.GeneratedRelease[j]
          .ReleaseArtists.ReleaseArtistData[x].text;
      end;
    end;

    Debug('Importing new release: ' + RLGetPregenReleaseArtist(importedrelease,
      importedrelease.ReleaseArtists) + ' - ' + importedrelease.title + ' (' +
      importedrelease.ReleaseTriggerDate + ')');

    for x := 0 to src.predefdiscography.GeneratedRelease[j]
      .TracksContainer.Count - 1 do
    begin
      importeddisc := importedrelease.TracksContainer.Add;
      importeddisc.CDMixed := src.predefdiscography.GeneratedRelease[j]
        .TracksContainer.GeneratedDisc[x].CDMixed;
      for Y := 0 to src.predefdiscography.GeneratedRelease[j]
        .TracksContainer.GeneratedDisc[x].GeneratedTrack.Count - 1 do
      begin
        importedtrack := importeddisc.GeneratedTrack.Add;
        importedtrack.Len := src.predefdiscography.GeneratedRelease[j]
          .TracksContainer.GeneratedDisc[x].GeneratedTrack.Items[Y].Len;
        importedtrack.text := src.predefdiscography.GeneratedRelease[j]
          .TracksContainer.GeneratedDisc[x].GeneratedTrack.Items[Y].text;
        importedtrack.Featuring := src.predefdiscography.GeneratedRelease[j]
          .TracksContainer.GeneratedDisc[x].GeneratedTrack.Items[Y].Featuring;
        importedtrack.Artistjoin := src.predefdiscography.GeneratedRelease[j]
          .TracksContainer.GeneratedDisc[x].GeneratedTrack.Items[Y].Artistjoin;
        importedtrack.artist := src.predefdiscography.GeneratedRelease[j]
          .TracksContainer.GeneratedDisc[x].GeneratedTrack.Items[Y].artist;
        importedtrack.Remixer := src.predefdiscography.GeneratedRelease[j]
          .TracksContainer.GeneratedDisc[x].GeneratedTrack.Items[Y].Remixer;
      end;

    end;
    // debug('Scripted release "' + importedrelease.Title +
    // '" to be released on ' + importedrelease.RecordLabel +
    // ' (trigger date: ' + importedrelease.ReleaseTriggerDate +
    // ') imported for label ' + importedrecordlabel.Name);
  end;

end;

procedure ImportNewLabel(src: IXMLRecordLabelType;
  dest: IXMLPredefRecordLabelsType; dateref: string);
var
  newcontract: IXMLContractType;
  importedrecordlabel: IXMLRecordLabelType;
  importedtrack: recordlabels.IXMLGeneratedTrackType;
  importeddisc: recordlabels.IXMLGeneratedDiscType;
  importedrelease: recordlabels.IXMLGeneratedReleaseType;
  importedartistentry: recordlabels.IXMLReleaseArtistEntryType;
  x, Y, j: integer;
begin

  importedrecordlabel := dest.Add;
  importedrecordlabel.Name := src.Name;
  importedrecordlabel.FoundedYear := src.FoundedYear;
  importedrecordlabel.FoundedDate := src.FoundedDate;

  importedrecordlabel.GenerateAIHypeText := src.GenerateAIHypeText;
  // debug('Added record label "' + importedrecordlabel.Name + '"');

  for j := 0 to src.LabelManagers.Count - 1 do
    importedrecordlabel.LabelManagers.Add(src.LabelManagers.Person[j]);

  importedrecordlabel.Releasecodes.Vinyl := src.Releasecodes.Vinyl;
  importedrecordlabel.Releasecodes.Cd := src.Releasecodes.Cd;
  importedrecordlabel.Releasecodes.Digital := src.Releasecodes.Digital;
  importedrecordlabel.UseSingleReleaseCode := src.UseSingleReleaseCode;
  importedrecordlabel.Contact := src.Contact;
  importedrecordlabel.LabelURL := src.LabelURL;
  importedrecordlabel.Staffsize := src.Staffsize;
  importedrecordlabel.ParentLabel := src.ParentLabel;

  importedrecordlabel.ReleaseSettings.Cd := src.ReleaseSettings.Cd;
  importedrecordlabel.ReleaseSettings.Vinyl := src.ReleaseSettings.Vinyl;
  importedrecordlabel.ReleaseSettings.Digital := src.ReleaseSettings.Digital;

  importedrecordlabel.ReleaseNumberStart := src.ReleaseNumberStart;

  importedrecordlabel.LabelLaunchMessage := src.LabelLaunchMessage;
  importedrecordlabel.LabelRelaunchDate := src.LabelRelaunchDate;
  importedrecordlabel.LabelRelaunchMessage := src.LabelRelaunchMessage;
  importedrecordlabel.LabelLaunchMessage := src.LabelLaunchMessage;
  importedrecordlabel.ReleaseNumberStart := src.ReleaseNumberStart;

  importedrecordlabel.LabelDescription := src.LabelDescription;

  importedrecordlabel.LabelDefunctDate := src.LabelDefunctDate;
  importedrecordlabel.LabelActive := src.LabelActive;
  importedrecordlabel.LabelDefunctAnnouncement := src.LabelDefunctAnnouncement;
  importedrecordlabel.LabelDefunctAction := src.LabelDefunctAction;
  importedrecordlabel.LabelDefunctSublabelSelection :=
    src.LabelDefunctSublabelSelection;
  importedrecordlabel.LabelDefunctMoveTarget := src.LabelDefunctMoveTarget;
  importedrecordlabel.LabelDefunctTerminateRemaining :=
    src.LabelDefunctTerminateRemaining;

  importedrecordlabel.LabelDigitalSwitchMSGTitle :=
    src.LabelDigitalSwitchMSGTitle;
  importedrecordlabel.LabelDigitalSwitchMSGText :=
    src.LabelDigitalSwitchMSGText;

  importedrecordlabel.SwitchToDigitalReleases := src.SwitchToDigitalReleases;
  importedrecordlabel.ReleaseVinylsDigitally := src.ReleaseVinylsDigitally;
  importedrecordlabel.DigitalReleaseSublabel := src.DigitalReleaseSublabel;
  importedrecordlabel.DigitalReleaseStartDate := src.DigitalReleaseStartDate;

  importedrecordlabel.LogoImage := src.LogoImage;
  importedrecordlabel.Cash := src.Cash;
  importedrecordlabel.ReleasesMainGenre := src.ReleasesMainGenre;
  importedrecordlabel.ReleasesFixSubGenre := src.ReleasesFixSubGenre;
  importedrecordlabel.ReleasesSubGenre := src.ReleasesSubGenre;

  if src.predefdiscography.Count > 0 then
  begin
    for j := 0 to src.predefdiscography.Count - 1 do
    begin
      importedrelease := importedrecordlabel.predefdiscography.Add;
      importedrelease.artist := src.predefdiscography.GeneratedRelease
        [j].artist;
      importedrelease.title := src.predefdiscography.GeneratedRelease[j].title;

      importedrelease.releaseuid := src.predefdiscography.GeneratedRelease[j]
        .releaseuid;
      importedrelease.ReleaseParentUID := src.predefdiscography.GeneratedRelease
        [j].ReleaseParentUID;

      importedrelease.ReleaseAlias := src.predefdiscography.GeneratedRelease[j]
        .ReleaseAlias;
      importedrelease.UseAlias := src.predefdiscography.GeneratedRelease
        [j].UseAlias;
      importedrelease.IsVA := src.predefdiscography.GeneratedRelease[j].IsVA;
      importedrelease.IsTrueVA := src.predefdiscography.GeneratedRelease
        [j].IsTrueVA;
      importedrelease.triggered := False;

      importedrelease.NumPressings := src.predefdiscography.GeneratedRelease[j]
        .NumPressings;
      importedrelease.PressingLimit := src.predefdiscography.GeneratedRelease[j]
        .PressingLimit;

      importedrelease.recordlabel := src.predefdiscography.GeneratedRelease[j]
        .recordlabel;
      importedrelease.ReleaseTriggerDate :=
        src.predefdiscography.GeneratedRelease[j].ReleaseTriggerDate;
      importedrelease.ReleaseFormat := src.predefdiscography.GeneratedRelease[j]
        .ReleaseFormat;
      importedrelease.ReleaseGenre := src.predefdiscography.GeneratedRelease[j]
        .ReleaseGenre;
      importedrelease.CoverFront := src.predefdiscography.GeneratedRelease[j]
        .CoverFront;
      importedrelease.CoverBack := src.predefdiscography.GeneratedRelease[j]
        .CoverBack;

      importedrelease.ReleaseNotes := src.predefdiscography.GeneratedRelease[j]
        .ReleaseNotes;
      importedrelease.CDrFlag := src.predefdiscography.GeneratedRelease
        [j].CDrFlag;

      if src.predefdiscography.GeneratedRelease[j].ReleaseArtists.Count > 0 then
      begin
        for x := 0 to src.predefdiscography.GeneratedRelease[j]
          .ReleaseArtists.Count - 1 do
        begin
          importedartistentry := importedrelease.ReleaseArtists.Add;
          importedartistentry.Join := src.predefdiscography.GeneratedRelease[j]
            .ReleaseArtists.ReleaseArtistData[x].Join;
          importedartistentry.text := src.predefdiscography.GeneratedRelease[j]
            .ReleaseArtists.ReleaseArtistData[x].text;
        end;
      end;
      for x := 0 to src.predefdiscography.GeneratedRelease[j]
        .TracksContainer.Count - 1 do
      begin
        importeddisc := importedrelease.TracksContainer.Add;
        importeddisc.CDMixed := src.predefdiscography.GeneratedRelease[j]
          .TracksContainer.GeneratedDisc[x].CDMixed;
        for Y := 0 to src.predefdiscography.GeneratedRelease[j]
          .TracksContainer.GeneratedDisc[x].GeneratedTrack.Count - 1 do
        begin
          importedtrack := importeddisc.GeneratedTrack.Add;
          importedtrack.Len := src.predefdiscography.GeneratedRelease[j]
            .TracksContainer.GeneratedDisc[x].GeneratedTrack.Items[Y].Len;
          importedtrack.text := src.predefdiscography.GeneratedRelease[j]
            .TracksContainer.GeneratedDisc[x].GeneratedTrack.Items[Y].text;
          importedtrack.Featuring := src.predefdiscography.GeneratedRelease[j]
            .TracksContainer.GeneratedDisc[x].GeneratedTrack.Items[Y].Featuring;
          importedtrack.Artistjoin := src.predefdiscography.GeneratedRelease[j]
            .TracksContainer.GeneratedDisc[x].GeneratedTrack.Items[Y]
            .Artistjoin;
          importedtrack.artist := src.predefdiscography.GeneratedRelease[j]
            .TracksContainer.GeneratedDisc[x].GeneratedTrack.Items[Y].artist;
          importedtrack.Remixer := src.predefdiscography.GeneratedRelease[j]
            .TracksContainer.GeneratedDisc[x].GeneratedTrack.Items[Y].Remixer;
        end;

      end;
      // debug('Scripted release "' + importedrelease.Title +
      // '" to be released on ' + importedrelease.RecordLabel +
      // ' (trigger date: ' + importedrelease.ReleaseTriggerDate +
      // ') imported for label ' + importedrecordlabel.Name);
    end;

  end;

  for j := 0 to src.SignedArtists.Count - 1 do
  begin
    if (strtodate(src.SignedArtists.contract[j].Signed_since) <=
      strtodate(dateref)) and (ContractExists(src.SignedArtists.contract[j],
      importedrecordlabel) = False) then
    begin
      newcontract := importedrecordlabel.SignedArtists.Add;
      newcontract.Signed_since := src.SignedArtists.contract[j].Signed_since;
      newcontract.Contract_expire := src.SignedArtists.contract[j]
        .Contract_expire;
      newcontract.text := src.SignedArtists.contract[j].text;
      newcontract.Advanceminimum := src.SignedArtists.contract[j]
        .Advanceminimum;
      newcontract.Advancemaximum := src.SignedArtists.contract[j]
        .Advancemaximum;

      newcontract.Livecut_artist := src.SignedArtists.contract[j]
        .Livecut_artist;

      newcontract.Livecut_label := src.SignedArtists.contract[j].Livecut_label;

      newcontract.ReleaseRoyalty_Artist := src.SignedArtists.contract[j]
        .ReleaseRoyalty_Artist;
      newcontract.ReleaseRoyalty_Label := src.SignedArtists.contract[j]
        .ReleaseRoyalty_Label;

      newcontract.Release_singles := src.SignedArtists.contract[j]
        .Release_singles;
      newcontract.Release_albums := src.SignedArtists.contract[j]
        .Release_albums;
      // form24.LogMessage('Added contract "' + newcontract.Text + '"');
      // debug('Added contract "' + newcontract.Text + '"');

    end;
  end;

end;

function GetMusicStoreIndex(Name: string): integer;
var
  T: integer;
begin
  Result := -1;
  for T := 0 to gamemusicshops.Count - 1 do
  begin
    if Name = gamemusicshops.store[T].Name then
    begin
      Result := T;
      exit;
    end;
  end;
end;

procedure AddNewMusicShop(store: IXMLStoreType);
begin
  ImportMusicStore(store, gamemusicshops);
  UpdateMusicshopsList;

end;

procedure CheckLabelSchedules(date: string; pregamemode: Boolean = False);
var
  u, labelind, Y, z, i: integer;
  reldate: TDateTime;
  ParentLabel: IXMLRecordLabelType;
  relcredit: IXMLReleaseCoProducerType;
  artistname: string;
  stock: Boolean;
  genreartists, labellist: TStrings;
  event_temp: PreGameEvent;
  thenewrel: IXMLReleaseType;
begin
  for i := 0 to thereleaseschedules.Count - 1 do
  begin

    // Add "Triggered" flag to prevent duplicates
    Debug('Checking: ' + thereleaseschedules.Schedule[i].Label_);
    for z := 0 to thereleaseschedules.Schedule[i].Count - 1 do
    begin
      if (date = thereleaseschedules.Schedule[i].GenRelease[z].date) and
        (thereleaseschedules.Schedule[i].GenRelease[z].IsTriggered = False) then
      begin
        Debug('DATE MATCH! ' + date);
        Debug('Generate: ' + thereleaseschedules.Schedule[i].GenRelease
          [z].Rlstype);
        if thereleaseschedules.Schedule[i].GenRelease[z].nameoverride <> '' then
          Debug('name: ' + thereleaseschedules.Schedule[i].GenRelease[z]
            .nameoverride);

        if thereleaseschedules.Schedule[i].GenRelease[z].Rlstype = 'Single' then
        begin
          reldate := strtodate(thereleaseschedules.Schedule[i]
            .GenRelease[z].date);
          if (thereleaseschedules.Schedule[i].GenRelease[z].ReleaseDateMinDays
            <> -1) and (thereleaseschedules.Schedule[i].GenRelease[z]
            .ReleaseDateMaxDays <> -1) then
          begin
            reldate := incday(reldate, thereleaseschedules.Schedule[i]
              .GenRelease[z].ReleaseDateMinDays +
              random(thereleaseschedules.Schedule[i].GenRelease[z]
              .ReleaseDateMaxDays - thereleaseschedules.Schedule[i].GenRelease
              [z].ReleaseDateMinDays));
          end
          else

            reldate := incday(reldate, 2 + random(6));

          labelind := GetRecordLabelIndex(thereleaseschedules.Schedule[i]
            .Label_, gamerecordlabels);
          if gamerecordlabels.recordlabel[labelind].SignedArtists.Count = 0 then
          begin
            Debug('Generating random guest release (not enough signed artists on label)');
            Debug('No signed artists!');
            if gamerecordlabels.recordlabel[labelind].ParentLabel <> '' then
            begin
              Debug('Sublabel of ' + gamerecordlabels.recordlabel[labelind]
                .ParentLabel + ' trying parent label artists first');
              ParentLabel :=
                FindRecordLabel(gamerecordlabels.recordlabel[labelind]
                .ParentLabel, gamerecordlabels);
              if ParentLabel.SignedArtists.Count > 0 then
              begin
                Debug('has ' + IntToStr(ParentLabel.SignedArtists.Count) +
                  ' artists.');
                artistname := ParentLabel.SignedArtists.contract
                  [random(ParentLabel.SignedArtists.Count)].text;
              end
              else
              begin
                Debug('Picking random shit');
                Debug('build list ..');
                genreartists := BuildGenreArtistList
                  (gamerecordlabels.recordlabel[labelind].ReleasesMainGenre +
                  ' / ' + gamerecordlabels.recordlabel[labelind]
                  .ReleasesSubGenre);
                Debug('done');
                Debug(IntToStr(genreartists.Count) + ' artists in genre ' +
                  gamerecordlabels.recordlabel[labelind].ReleasesMainGenre +
                  ' / ' + gamerecordlabels.recordlabel[labelind]
                  .ReleasesSubGenre);
                if genreartists.Count > 0 then
                begin
                  artistname := genreartists[random(genreartists.Count)];
                  Debug('Artist = ' + artistname);
                end;

              end;

            end
            else
            begin

              genreartists := BuildGenreArtistList
                (gamerecordlabels.recordlabel[labelind].ReleasesMainGenre +
                ' / ' + gamerecordlabels.recordlabel[labelind]
                .ReleasesSubGenre);
              Debug(IntToStr(genreartists.Count) + ' artists in genre ' +
                gamerecordlabels.recordlabel[labelind].ReleasesMainGenre + ' / '
                + gamerecordlabels.recordlabel[labelind].ReleasesSubGenre);
              if genreartists.Count > 0 then
              begin
                artistname := genreartists[random(genreartists.Count)];
                Debug('Artist = ' + artistname);
              end;
            end;

          end;
          Debug('Release date set to: ' + datetostr(reldate));

          thenewrel := DefaultReleaseGenerator_GenerateSingle(gameartists,
            thereleaseschedules.Schedule[i].Label_,
            thereleaseschedules.Schedule[i].GenRelease[z].Formatoverride,
            artistname, gamesongs, gamereleases, gamerecordlabels, True,
            datetostr(reldate));
          thenewrel.ReleaseStatus := 'Unreleased';

          if thenewrel <> nil then
          begin

            if pregamemode = True then
            begin
              // This old code is potentially bad because it messes up the order
              // of the built event list, thus missing some events at the end of the list
              //
              // So let's just release the record immediately and stock it
              //
              // event_temp.EventDate := reldate;
              // event_temp.Event_Type := PREGAME_EVENT_CHECKRELEASES;
              // event_temp.event_string_data := '';
              // event_temp.event_data_type_info := 'Check releases';
              // event_temp.event_index_data1 := -1;
              // event_temp.event_index_data2 := -1;
              // AddNewPreGameEvent(event_temp);
              // SortEvents(pregameevents);
              thenewrel.ReleaseStatus := 'Released';

              for Y := 0 to gamemusicshops.Count - 1 do
              begin
                stock := CheckAndStockRelease(thenewrel,
                  gamemusicshops.store[Y]);
              end;

            end;
            thereleaseschedules.Schedule[i].GenRelease[z].IsTriggered := True;

            AddSingleReleaseAsTransaction(thenewrel);
          end;

        end
        else if thereleaseschedules.Schedule[i].GenRelease[z].Rlstype = 'Album'
        then
        begin
          reldate := strtodate(thereleaseschedules.Schedule[i]
            .GenRelease[z].date);
          if (thereleaseschedules.Schedule[i].GenRelease[z].ReleaseDateMinDays
            <> -1) and (thereleaseschedules.Schedule[i].GenRelease[z]
            .ReleaseDateMaxDays <> -1) then
          begin
            reldate := incday(reldate, thereleaseschedules.Schedule[i]
              .GenRelease[z].ReleaseDateMinDays +
              random(thereleaseschedules.Schedule[i].GenRelease[z]
              .ReleaseDateMaxDays - thereleaseschedules.Schedule[i].GenRelease
              [z].ReleaseDateMinDays));
          end
          else
            reldate := incday(reldate, 2 + random(6));
          thenewrel := DefaultReleaseGenerator_GenerateAlbum(gameartists,
            thereleaseschedules.Schedule[i].Label_, '', '', gamesongs,
            gamereleases, gamerecordlabels, True, datetostr(reldate));

          if thereleaseschedules.Schedule[i].GenRelease[z].CoverImageFront <> ''
          then
          begin
            Debug('Including cover image - ' + thenewrel.CoverImageFront);
            thenewrel.CoverImageFront := thereleaseschedules.Schedule[i]
              .GenRelease[z].CoverImageFront;
          end;

          thenewrel.ReleaseStatus := 'Unreleased';
          if thenewrel <> nil then
          begin

            if pregamemode = True then
            begin
              (* event_temp.EventDate := reldate;
                event_temp.Event_Type := PREGAME_EVENT_CHECKRELEASES;
                event_temp.event_string_data := '';
                event_temp.event_data_type_info := 'Check releases';
                event_temp.event_index_data1 := -1;
                event_temp.event_index_data2 := -1;
                AddNewPreGameEvent(event_temp);
                SortEvents(pregameevents); *)

              thenewrel.ReleaseStatus := 'Released';

              for Y := 0 to gamemusicshops.Count - 1 do
              begin
                stock := CheckAndStockRelease(thenewrel,
                  gamemusicshops.store[Y]);
              end;

            end;

            thereleaseschedules.Schedule[i].GenRelease[z].IsTriggered := True;
            AddSingleReleaseAsTransaction(thenewrel);
          end;

        end
        else if thereleaseschedules.Schedule[i].GenRelease[z].Rlstype = 'Compilation'
        then
        begin
          reldate := strtodate(thereleaseschedules.Schedule[i]
            .GenRelease[z].date);
          if (thereleaseschedules.Schedule[i].GenRelease[z].ReleaseDateMinDays
            <> -1) and (thereleaseschedules.Schedule[i].GenRelease[z]
            .ReleaseDateMaxDays <> -1) then
          begin
            reldate := incday(reldate, thereleaseschedules.Schedule[i]
              .GenRelease[z].ReleaseDateMinDays +
              random(thereleaseschedules.Schedule[i].GenRelease[z]
              .ReleaseDateMaxDays - thereleaseschedules.Schedule[i].GenRelease
              [z].ReleaseDateMinDays));
          end
          else
            reldate := incday(reldate, 2 + random(6));

          thenewrel := DefaultReleaseGenerator_GenerateCompilation(gameartists,
            thereleaseschedules.Schedule[i].Label_, '', gamesongs, gamereleases,
            gamerecordlabels, True, datetostr(reldate),
            thereleaseschedules.Schedule[i].GenRelease[z].nameoverride,
            thereleaseschedules.Schedule[i].GenRelease[z].Mintracks,
            thereleaseschedules.Schedule[i].GenRelease[z].Maxtracks,
            thereleaseschedules.Schedule[i].GenRelease[z].Max_exclusives,
            thereleaseschedules.Schedule[i].GenRelease[z].Labelsamplerflag,
            thereleaseschedules.Schedule[i].GenRelease[z].Promoonlyflag,
            thereleaseschedules.Schedule[i].GenRelease[z].Formatoverride,
            thereleaseschedules.Schedule[i].GenRelease[z].Disccount,
            thereleaseschedules.Schedule[i].GenRelease[z]
            .Generatemixedcompilation);

          if thereleaseschedules.Schedule[i].GenRelease[z].DiscInfo.Count > 0
          then
          begin
            for u := 0 to thenewrel.Tracklist.Count - 1 do
            begin
              thenewrel.Tracklist.Disc[u].Disc_Title :=
                thereleaseschedules.Schedule[i].GenRelease[z]
                .DiscInfo.InfoEntry[u].text;
            end;

            for u := 0 to thereleaseschedules.Schedule[i].GenRelease[z]
              .DiscInfo.Count - 1 do
            begin
              relcredit := thenewrel.ReleaseCredits.Add;
              relcredit.Artistrole := 'DJ Mix';
              relcredit.text := thereleaseschedules.Schedule[i].GenRelease[z]
                .DiscInfo.InfoEntry[u].band;
            end;

          end;

          if thereleaseschedules.Schedule[i].GenRelease[z].CoverImageFront <> ''
          then
          begin
            Debug('Including cover image - ' + thenewrel.CoverImageFront);
            thenewrel.CoverImageFront := thereleaseschedules.Schedule[i]
              .GenRelease[z].CoverImageFront;
          end;

          if thenewrel <> nil then
          begin

            if pregamemode = True then
            begin
              (* event_temp.EventDate := reldate;
                event_temp.Event_Type := PREGAME_EVENT_CHECKRELEASES;
                event_temp.event_string_data := '';
                event_temp.event_data_type_info := 'Check releases';
                event_temp.event_index_data1 := -1;
                event_temp.event_index_data2 := -1;
                AddNewPreGameEvent(event_temp);
                SortEvents(pregameevents); *)

              thenewrel.ReleaseStatus := 'Released';

              for Y := 0 to gamemusicshops.Count - 1 do
              begin
                stock := CheckAndStockRelease(thenewrel,
                  gamemusicshops.store[Y]);
              end;

            end;

            if thereleaseschedules.Schedule[i].GenRelease[z].HypeText <> '' then
              thenewrel.LabelHypeText := thereleaseschedules.Schedule[i]
                .GenRelease[z].HypeText;

            thenewrel.ReleaseStatus := 'Unreleased';

            thereleaseschedules.Schedule[i].GenRelease[z].IsTriggered := True;
          end
          else
            Debug('VITTU SAATANA PERKELE RELEASE WAS VITTU NULL!');
        end;
      end;
    end;
  end;
  genreartists.Free;
  labellist.Free;
end;

procedure CheckPredefinedReleases(date: string);
var
  i: integer;
  x: integer;
  releasename: string;
  labelind: integer;
  indextodelete: array of integer;
  artisttodeletefrom: array of integer;
  randomdaysbetween, entrycount: integer;
  triggerdate: TDateTime;
  curdate: TDateTime;
begin
  entrycount := 0;
  randomdaysbetween := random(25);

  (*

    NOTE

    No need to delete this shit because we set
    the 'Triggered' flag to True

    for i := 0 to gameartists.Count - 1 do
    begin
    if gameartists.band[i].PredefDiscoGraphy.Count > 0 then
    begin

    for x := 0 to gameartists.band[i].PredefDiscoGraphy.Count - 1 do
    begin

    triggerdate := strtodate(
    gameartists.band[i].PredefDiscoGraphy.GeneratedRelease[x].ReleaseTriggerDate);
    curdate := strtodate(date);
    if (curdate > triggerdate) then
    begin
    debug('Pruning old predefined release ' +
    gameartists.band[i].PredefDiscoGraphy.GeneratedRelease[x].Title +
    ' from ' + gameartists.Band[i].Name);
    debug('Date was ' + datetostr(triggerdate));
    debug('And this date is ' + datetostr(curdate));
    setlength(indextodelete, entrycount + 1);
    setlength(artisttodeletefrom, entrycount + 1);
    indextodelete[entrycount] := x;
    artisttodeletefrom[entrycount] := i;
    Inc(entrycount);
    end;
    end;
    end;
    end;

    if entrycount > 0 then
    begin
    debug('Committing XML changes');

    for I := 0 to entrycount - 1 do
    begin
    debug('Delete ' + gameartists.band[artisttodeletefrom[i]].Name +
    ' release ' + gameartists.band[artisttodeletefrom[i]].PredefDiscoGraphy.GeneratedRelease[indextodelete[i]].Title);
    gameartists.band[artisttodeletefrom[i]].PredefDiscoGraphy.Delete(indextodelete[i]);
    end;

    end;

  *)

  for i := 0 to gameartists.Count - 1 do
  begin
    if gameartists.band[i].predefdiscography.Count > 0 then
    begin

      for x := 0 to gameartists.band[i].predefdiscography.Count - 1 do
      begin

        labelind := GetRecordLabelIndex
          (gameartists.band[i].predefdiscography.GeneratedRelease[x]
          .recordlabel, gamerecordlabels);
        if labelind <> -1 then
        begin
          // debug('Label exists!');
        end
        else
        begin
          // debug('Label does not exist??');
          randomdaysbetween := 1;
        end;

        triggerdate :=
          strtodate(gameartists.band[i].predefdiscography.GeneratedRelease[x]
          .ReleaseTriggerDate);
        curdate := strtodate(date);

        // debug('Days between dates: '+inttostr(daysbetween(curdate,triggerdate)));
        // debug('Current release name: '+releasename);
        // VITTU PERKELE DONT DO IT SEVERAL TIMES YOU HOMO!
        if ((daysbetween(curdate, triggerdate) <= randomdaysbetween) and
          (curdate <= triggerdate)) and
          (gameartists.band[i].predefdiscography.GeneratedRelease[x]
          .triggered = False) then
        begin
          Debug('Triggering release of ' + gameartists.band[i]
            .predefdiscography.GeneratedRelease[x].title + ' on ' +
            gameartists.band[i].predefdiscography.GeneratedRelease[x]
            .recordlabel);
          Debug('Current date: ' + datetostr(curdate) + ' trigger date ' +
            datetostr(triggerdate));
          Debug('Days between: ' + IntToStr(daysbetween(curdate, triggerdate)));
          // if FindReleaseByBuiltName(gamerecordlabels, gamereleases, )
          newrelease := generatepredefinedrelease(gameartists.band[i],
            gameartists.band[i].predefdiscography.GeneratedRelease[x],
            gamereleases, gameartists, gamesongs, gamerecordlabels);
          releasename := GetCatalogNo(newrelease, gamerecordlabels);
          newrelease.ReleaseStatus := 'Unreleased';
          gameartists.band[i].predefdiscography.GeneratedRelease[x]
            .triggered := True;
          UpdateReleaseCache(gamerecordlabels, gamereleases);

        end;
      end;

    end;

  end;

end;

procedure CheckRecordLabelPredefinedReleases(date: string);
var
  i: integer;
  x: integer;
  releasename: string;
  indextodelete: array of integer;
  artisttodeletefrom: array of integer;
  randomdaysbetween, entrycount: integer;
  triggerdate: TDateTime;
  curdate: TDateTime;
begin
  (* entrycount := 0;
    for i := 0 to gamerecordlabels.Count - 1 do
    begin
    if gamerecordlabels.recordlabel[i].PredefDiscoGraphy.Count > 0 then
    begin

    for x := 0 to gamerecordlabels.recordlabel[i].PredefDiscoGraphy.Count - 1 do
    begin

    triggerdate := strtodate(
    gamerecordlabels.recordlabel[i].PredefDiscoGraphy.GeneratedRelease[
    x].ReleaseTriggerDate);
    curdate := strtodate(date);
    if (curdate > triggerdate) then
    begin
    debug('Pruning old predefined release ' +
    gamerecordlabels.recordlabel[i].PredefDiscoGraphy.GeneratedRelease[x].Title +
    ' from ' + gamerecordlabels.recordlabel[i].Name);
    debug('Date was ' + datetostr(triggerdate));
    debug('And this date is ' + datetostr(curdate));
    setlength(indextodelete, entrycount + 1);
    setlength(artisttodeletefrom, entrycount + 1);
    indextodelete[entrycount] := x;
    artisttodeletefrom[entrycount] := i;
    Inc(entrycount);
    end;
    end;
    end;
    end;

    if entrycount > 0 then
    begin
    debug('Committing XML changes');

    for I := 0 to entrycount - 1 do
    begin
    debug('Delete ' + gamerecordlabels.recordlabel[artisttodeletefrom[i]].Name +
    ' release ' + gamerecordlabels.recordlabel[artisttodeletefrom[i]].PredefDiscoGraphy.GeneratedRelease[indextodelete[i]].Title);
    gamerecordlabels.recordlabel[artisttodeletefrom[i]].PredefDiscoGraphy.Delete(
    indextodelete[i]);
    end;

    end;
  *)
  randomdaysbetween := random(25);

  for i := 0 to gamerecordlabels.Count - 1 do
  begin
    if gamerecordlabels.recordlabel[i].predefdiscography.Count > 0 then
    begin

      for x := 0 to gamerecordlabels.recordlabel[i]
        .predefdiscography.Count - 1 do
      begin
        triggerdate := strtodate(gamerecordlabels.recordlabel[i]
          .predefdiscography.GeneratedRelease[x].ReleaseTriggerDate);
        curdate := strtodate(date);

        // debug('Days between dates: '+inttostr(daysbetween(curdate,triggerdate)));
        // debug('Current release name: '+releasename);
        // VITTU PERKELE DONT DO IT SEVERAL TIMES YOU HOMO!
        if ((daysbetween(curdate, triggerdate) <= randomdaysbetween) and
          (curdate <= triggerdate) and
          (gamerecordlabels.recordlabel[i].predefdiscography.GeneratedRelease[x]
          .triggered = False)) then
        begin
          Debug('Triggering release of ' + gamerecordlabels.recordlabel[i]
            .predefdiscography.GeneratedRelease[x].title + ' on ' +
            gamerecordlabels.recordlabel[i].predefdiscography.GeneratedRelease
            [x].recordlabel);
          Debug('Current date: ' + datetostr(curdate) + ' trigger date ' +
            datetostr(triggerdate));
          Debug('Days between: ' + IntToStr(daysbetween(curdate, triggerdate)));

          newrelease := LabelGeneratePredefinedRelease
            (gamerecordlabels.recordlabel[i].predefdiscography.GeneratedRelease
            [x], gamereleases, gameartists, gamesongs, gamerecordlabels);
          releasename := GetCatalogNo(newrelease, gamerecordlabels);
          newrelease.ReleaseStatus := 'Unreleased';
          UpdateReleaseCache(gamerecordlabels, gamereleases);
          gamerecordlabels.recordlabel[i].predefdiscography.GeneratedRelease[x]
            .triggered := True;
        end;
      end;

    end;

  end;

end;

procedure SimulateNewMusicShops(const date: string);
var
  mshopind: integer;
  T: integer;
  topic: string;
  text: string;
begin
  for T := 0 to musicshopdata.Count - 1 do
  begin
    mshopind := GetMusicStoreIndex(musicshopdata.store[T].Name);
    if (mshopind = -1) and
      (strtodate(date) >= strtodate(musicshopdata.store[T].Established)) then
    begin

      Debug('Music store ' + musicshopdata.store[T].Name +
        ' does not exist yet');
      if (musicshopdata.store[T].MSG_Established = '') then
      begin
        Debug('Using default music store message');
        topic := 'Music store ' + musicshopdata.store[T].Name + ' opened.';
        text := 'A new music store called ' + musicshopdata.store[T].Name +
          ' has been opened. ';
        if musicshopdata.store[T].AboutUs <> '' then
          text := text + '<br><p>' + musicshopdata.store[T].AboutUs + '</p>';
      end
      else
      begin
        Debug('MUSIC STORE HAS VITTU ESTABLISHED PERSE HOMO PASKA !!! ');
        Debug('MSG ID == ' + musicshopdata.store[T].MSG_Established);
        topic := GetStaticTextString(gameworldevents,
          musicshopdata.store[T].MSG_Established + '_TOPIC');
        text := GetStaticTextString(gameworldevents,
          musicshopdata.store[T].MSG_Established);
      end;
      AddGameWorldEvent(strtodate(date), topic, True,

        EVENT_TYPE_NEW_MUSICSHOP, -1, text);
      AddNewMusicShop(musicshopdata.store[T]);
    end;

  end;

end;

procedure SimulateNewLabelArtists(date: string);
var
  recindex, T, j: integer;
begin
  for T := 0 to gamerecordlabels.Count - 1 do
  begin
    // Find the corresponding record label in the global label pool
    // if found, then check for new artists
    recindex := GetRecordLabelIndexPredefined(gamerecordlabels.recordlabel[T]
      .Name, predefrecordlabels);
    if recindex <> -1 then
    begin
      CheckAndAddNewArtistsForLabel(predefrecordlabels.recordlabel[recindex],
        gamerecordlabels.recordlabel[T], date);
    end;

  end;

end;

// Opposite of simulatenewlabels

procedure SimulateLabelDeactivation(const date: string);
var
  subcount, z, T: integer;
  labelpreservelist: TStrings;
  fullsublabellist: TStrings;
  labeltemp: IXMLRecordLabelType;
  labelstr: string;
begin
  for T := 0 to gamerecordlabels.Count - 1 do
  begin
    if gamerecordlabels.recordlabel[T].LabelDefunctDate <> '' then
    begin
      if (strtodate(date) = strtodate(gamerecordlabels.recordlabel[T]
        .LabelDefunctDate)) then
      begin
        Debug('Label ' + gamerecordlabels.recordlabel[T].Name +
          ' ends operation.');
        subcount := GetSubLabelCount(gamerecordlabels,
          gamerecordlabels.recordlabel[T]);

        if subcount > 0 then
        begin
          fullsublabellist := TStringlist.Create;
          for z := 0 to gamerecordlabels.Count - 1 do
          begin
            if gamerecordlabels.recordlabel[z].ParentLabel = gamerecordlabels.
              recordlabel[T].Name then
            begin
              fullsublabellist.Add(gamerecordlabels.recordlabel[z].Name);
            end;
          end;

          Debug('Sublabels: ' + fullsublabellist.text);

        end;

        labelstr := gamerecordlabels.recordlabel[T].Name + ' goes defunct.';
        if gamerecordlabels.recordlabel[T].ParentLabel <> '' then
          labelstr := 'Sub label of ' + gamerecordlabels.recordlabel[T]
            .ParentLabel + ', ' + gamerecordlabels.recordlabel[T].Name +
            ' goes defunct.';
        Debug('Defunct settings:');
        Debug('Action:             ' + gamerecordlabels.recordlabel[T]
          .LabelDefunctAction);
        if (gamerecordlabels.recordlabel[T].LabelDefunctMoveTarget <> '') then
          Debug('MoveTarget:         ' + gamerecordlabels.recordlabel[T]
            .LabelDefunctMoveTarget);
        Debug('TerminateRemaining: ' + booltostr(gamerecordlabels.recordlabel[T]
          .LabelDefunctTerminateRemaining, True));
        if (gamerecordlabels.recordlabel[T].LabelDefunctSublabelSelection <> '')
        then
          Debug('Preserve sublabels: ' + gamerecordlabels.recordlabel[T]
            .LabelDefunctSublabelSelection);
        if (gamerecordlabels.recordlabel[T].LabelDefunctMoveTarget <> '') then
        begin
          labelpreservelist := TStringlist.Create;
          labelpreservelist.CommaText := gamerecordlabels.recordlabel[T]
            .LabelDefunctSublabelSelection;
          if gamerecordlabels.recordlabel[T].LabelDefunctTerminateRemaining = False
          then
          begin

            for z := 0 to fullsublabellist.Count - 1 do
            begin
              labeltemp := FindRecordLabel(fullsublabellist[z],
                gamerecordlabels);
              labeltemp.LabelActive := True;
              Debug('Moving sublabel ' + labeltemp.Name);
              labeltemp.ParentLabel := gamerecordlabels.recordlabel[T]
                .LabelDefunctMoveTarget;
            end;

          end;

          if labelpreservelist.Count > 0 then
          begin
            for z := 0 to labelpreservelist.Count - 1 do
            begin
              Debug('Moving sublabel ' + labelpreservelist[z]);
              labeltemp := FindRecordLabel(labelpreservelist[z],
                gamerecordlabels);
              labeltemp.LabelActive := True;
              labeltemp.ParentLabel := gamerecordlabels.recordlabel[T]
                .LabelDefunctMoveTarget;
              fullsublabellist.Delete
                (fullsublabellist.IndexOf(labelpreservelist[z]));
            end;

            Debug('Remaining labels: ' + IntToStr(fullsublabellist.Count));
            for z := 0 to fullsublabellist.Count - 1 do
            begin
              Debug('Deactivating ' + fullsublabellist[z]);
              labeltemp := FindRecordLabel(fullsublabellist[z],
                gamerecordlabels);
              labeltemp.LabelActive := False;
            end;

          end;

        end;

        if (gamerecordlabels.recordlabel[T].SignedArtists.Count > 0) then
        begin
          Debug('Removing contracts: ' + IntToStr(gamerecordlabels.recordlabel
            [T].SignedArtists.Count) + ' laid off');
          // check if player was here
          // -- blablabla --

          gamerecordlabels.recordlabel[T].SignedArtists.Clear;
        end;

        gamerecordlabels.recordlabel[T].LabelActive := False;
        AddGameWorldEvent(strtodate(date), labelstr, True,
          EVENT_TYPE_NEW_RECORDLABEL, -1,
          GetLabelDefunctText(gamerecordlabels.recordlabel[T]));
        labelpreservelist.Free;
        fullsublabellist.Free;
      end;
    end;
  end;

end;

procedure SimulateNewLabels(date: string);
var
  T: integer;
  simulatetask: ITask;
  newlabelstr: string;
begin
  Debug('Simulate New Labels background task!');

  for T := 0 to predefrecordlabels.Count - 1 do
  begin
    if (strtodate(date) = strtodate(predefrecordlabels.recordlabel[T]
      .FoundedDate)) and
      (GetRecordLabelIndex(predefrecordlabels.recordlabel[T].Name,
      gamerecordlabels) = -1) then
    begin
      Debug('Match! day=' + date + ' + founded=' +
        predefrecordlabels.recordlabel[T].FoundedDate);

      ImportNewLabel(predefrecordlabels.recordlabel[T], gamerecordlabels, date);
      newlabelstr := 'New record label established: ' +
        predefrecordlabels.recordlabel[T].Name;
      if predefrecordlabels.recordlabel[T].ParentLabel <> '' then
        newlabelstr := predefrecordlabels.recordlabel[T].ParentLabel +
          ' launches new sublabel: ' + predefrecordlabels.recordlabel[T].Name;

      AddGameWorldEvent(strtodate(date), newlabelstr, True,
        EVENT_TYPE_NEW_RECORDLABEL, -1,
        GetNewLabelText(gamerecordlabels.recordlabel
        [gamerecordlabels.Count - 1]));
      BuildRecordLabelIndexMap(gamerecordlabels);

    end;

  end;

end;

procedure SimulateNewArtists(date: string);
begin
  Debug('Simulate new artists - currently nothing happens.');
end;

procedure SimulateNewReleases(date: string);
var
  labellist: TStrings;
  z, ind, T: integer;
  stock: Boolean;
  title: string;
  simulate_task: ITask;
  rlabelname: string;
  reclabel: IXMLRecordLabelType;
  strbody, strtopic: string;
begin
  Debug('Simulation new releases running');
  for T := 0 to gamereleases.Count - 1 do
  begin
    if gamereleases.Release[T].ReleaseDate = '' then
    begin
      DisplayGameMessageAutoSize
        ('perkeele homo saatana vittu NULL RELEASE DATA JUMALAUTA! ' +
        gamereleases.Release[T].title + ' by ' + gamereleases.Release
        [T].artist);
    end;

    if ((gamereleases.Release[T].ReleaseStatus = 'Unreleased') and
      (strtodate(date) = strtodate(gamereleases.Release[T].ReleaseDate)) and
      (gamereleases.Release[T].CDrFlag = False)) then
    begin
      ind := GetRecordLabelIndex(gamereleases.Release[T].recordlabel,
        gamerecordlabels);
      if ind <> -1 then
      begin
        form24.logmessage('Released: ' + GetReleaseTitle(gamereleases.Release
          [T], gamerecordlabels, False));

        lastrelease := gamereleases.Release[T];
        reclabel := gamerecordlabels.recordlabel[ind];
        gamereleases.Release[T].ReleaseStatus := 'Released';

        Debug('Release number: ' + IntToStr(gamereleases.Release[T]
          .ReleaseNumber));
        Debug('Potentially next: ' +
          IntToStr(GetReleaseID(gamereleases.Release[T], gamereleases,
          gamerecordlabels)));
        updatereleasestatus(gamereleases.Release[T]);
        if gamereleases.Release[T].UseSubLabel = True then
          rlabelname := gamereleases.Release[T].SubLabelName
        else
          rlabelname := gamereleases.Release[T].recordlabel;

        title := GetReleaseArtist(gamereleases.Release[T]) + ' - ' +
          gamereleases.Release[T].title;

        if gamereleases.Release[T].VariousArtists = True then
          title := 'VA - ' + gamereleases.Release[T].title;

        strtopic := rlabelname + ' releases ' + title + ' (' +
          lowercase(gamereleases.Release[T].format) + ')';
        // 'New ' + gamereleases.Release[t].Format +
        // ' release from ' + rlabelname + ': ' + title;

        for z := 0 to gamemusicshops.Count - 1 do
        begin
          stock := CheckAndStockRelease(gamereleases.Release[T],
            gamemusicshops.store[z]);
        end;

        // Scene release
        // newscenerel := CreateSceneRelease(gamereleases.Release[t],
        // gamescenegroups, gamescenereleases, gamerecordlabels,
        // incday(strtodate(gamereleases.Release[t].ReleaseDate), random(5)), gamesongs);

        AddGameWorldEvent(incday(strtodate(gamereleases.Release[T].ReleaseDate),
          random(7)), '', False, EVENT_TYPE_SCENE_RELEASE, T, '');

        strbody := GetNewReleaseText(gamereleases.Release[T], reclabel);

        AddGameWorldEvent(strtodate(gamereleases.Release[T].ReleaseDate),
          strtopic, True, EVENT_TYPE_NEW_RELEASE, T, strbody);
      end;

    end;

  end;

end;

function TrackExistsInOtherCompilations(const trkname: string; self: integer;
  releasepool: IXMLReleaseDBType): Boolean;
var
  x, z, T: integer;
  rel: IXMLReleaseType;
  thexml: TStrings;
  reltracks: TStrings;
begin
  thexml := TStringlist.Create;
  reltracks := TStringlist.Create;
  for x := 0 to releasepool.Count - 1 do
  begin
    try
      if (releasepool.Release[x].VariousArtists = True) and (x <> self) then
      begin
        rel := releasepool.Release[x];
        for T := 0 to rel.Tracklist.Count - 1 do
        begin
          for z := 0 to rel.Tracklist.Disc[T].Count - 1 do
          begin
            reltracks.Add(rel.Tracklist.Disc[T].Track[z].text);
          end;

        end;
      end;

    except
      on e: Exception do
      begin
        ShowMessage
          ('Error while going through releases! faulting release index=' +
          IntToStr(x) + #13#10 + e.Message);
        thexml.text := gamereleases.Release[x].XML;
        thexml.savetofile('XMLERRORDUMP_' + gamereleases.Release[x].title
          + '.xml');
        thexml.Free;
        exit;
      end;
    end;

  end;
  Result := reltracks.IndexOf(trkname) <> -1;
  reltracks.Free;
end;

procedure CollectSinglesGlobal(labelind: integer; var storage: TIntArray;
  var storagesize: integer; releasepool: IXMLReleaseDBType;
  recordlabelpool: IXMLPredefRecordLabelsType);
var
  z: integer;
begin
  storagesize := 0;
  for z := 0 to releasepool.Count - 1 do
  begin
    // Collect stuff from all labels of the given genre
    if (releasepool.Release[z].genre = recordlabelpool.recordlabel[labelind]
      .ReleasesMainGenre + ' / ' + recordlabelpool.recordlabel[labelind]
      .ReleasesSubGenre) and ((releasepool.Release[z].formatsubtype = 'Single')
      or (releasepool.Release[z].formatsubtype = 'Maxi') or
      (releasepool.Release[z].formatsubtype = 'Album')) and
      ((releasepool.Release[z].ReleaseStatus = 'Released') or
      (releasepool.Release[z].ReleaseStatus = 'Unreleased')) then
    begin
      SetLength(storage, storagesize + 1);
      genre_release_list[storagesize] := z;
      inc(storagesize);
    end;
  end;

end;

procedure CollectSinglesByArtistRadioShow(artist: IXMLBandtype;
  genres: IXMLValidGenresType; var storage: TIntArray; var storagesize: integer;
  releasepool: IXMLReleaseDBType; recordlabelpool: IXMLPredefRecordLabelsType);
var
  z: integer;
begin
  storagesize := 0;
  for z := 0 to releasepool.Count - 1 do
  begin
    // Collect stuff from all labels of the given genre
    if (IsValidGenreForShow(releasepool.Release[z].genre, genres)) and
      ((releasepool.Release[z].artist = artist.Name) or
      (ArtistAppearsOnRelease(artist, releasepool.Release[z], gamesongs))) and
      ((releasepool.Release[z].formatsubtype = 'Single') or
      (releasepool.Release[z].formatsubtype = 'EP') or
      (releasepool.Release[z].formatsubtype = 'Maxi') or
      (releasepool.Release[z].formatsubtype = 'Album')) and
      ((releasepool.Release[z].ReleaseStatus = 'Released') or
      (releasepool.Release[z].ReleaseStatus = 'Unreleased')) then
    begin
      SetLength(storage, storagesize + 1);
      storage[storagesize] := z;
      // Debug('Added to self list: ' + GetReleaseTitle(releasepool.Release[z],
      // recordlabelpool, false));

      inc(storagesize);
    end;
  end;
  Debug('Self singles list size: ' + IntToStr(storagesize));
end;

procedure CollectSinglesByArtist(artist: IXMLBandtype; genre: string;
  var storage: TIntArray; var storagesize: integer;
  releasepool: IXMLReleaseDBType; recordlabelpool: IXMLPredefRecordLabelsType);
var
  z: integer;
begin
  storagesize := 0;
  for z := 0 to releasepool.Count - 1 do
  begin
    // Collect stuff from all labels of the given genre
    if (releasepool.Release[z].genre = genre) and
      ((releasepool.Release[z].artist = artist.Name) or
      (ArtistAppearsOnRelease(artist, releasepool.Release[z], gamesongs))) and
      ((releasepool.Release[z].formatsubtype = 'Single') or
      (releasepool.Release[z].formatsubtype = 'EP') or
      (releasepool.Release[z].formatsubtype = 'Maxi') or
      (releasepool.Release[z].formatsubtype = 'Album')) and
      ((releasepool.Release[z].ReleaseStatus = 'Released') or
      (releasepool.Release[z].ReleaseStatus = 'Unreleased')) then
    begin
      SetLength(storage, storagesize + 1);
      storage[storagesize] := z;
      // Debug('Added to self list: ' + GetReleaseTitle(releasepool.Release[z],
      // recordlabelpool, false));

      inc(storagesize);
    end;
  end;
  Debug('Self singles list size: ' + IntToStr(storagesize));
end;

function IsValidGenreForShow(genre: string;
  genrelist: IXMLValidGenresType): Boolean;
var
  j: integer;
begin
  Result := False;
  for j := 0 to genrelist.Count - 1 do
  begin
    if genre = genrelist.ValidGenre[j] then
    begin
      Result := True;
      exit;
    end;
  end;
end;

procedure CollectSinglesForRadioshow(genres: IXMLValidGenresType;
  var storage: TIntArray; var storagesize: integer;
  releasepool: IXMLReleaseDBType; recordlabelpool: IXMLPredefRecordLabelsType);
var
  z: integer;
begin
  storagesize := 0;
  for z := 0 to releasepool.Count - 1 do
  begin
    // Collect stuff from all labels of the given genre
    if (IsValidGenreForShow(releasepool.Release[z].genre, genres)) and
      ((releasepool.Release[z].formatsubtype = 'Single') or
      (releasepool.Release[z].formatsubtype = 'Maxi') or
      (releasepool.Release[z].formatsubtype = 'EP') or
      (releasepool.Release[z].formatsubtype = 'Album') or
      (releasepool.Release[z].formatsubtype = 'Compilation')) and
      ((releasepool.Release[z].ReleaseStatus = 'Released') or
      (releasepool.Release[z].ReleaseStatus = 'Unreleased')) then
    begin
      SetLength(storage, storagesize + 1);
      storage[storagesize] := z;
      // debug('Added '+getreleasetitle(releasepool.Release[z], gamerecordlabels, false)+' to list.');
      inc(storagesize);
    end;
  end;
end;

procedure CollectSinglesForMix(genre: string; var storage: TIntArray;
  var storagesize: integer; releasepool: IXMLReleaseDBType;
  recordlabelpool: IXMLPredefRecordLabelsType);
var
  z: integer;
begin
  storagesize := 0;

  for z := 0 to releasepool.Count - 1 do
  begin
    // Collect stuff from all labels of the given genre
    if (releasepool.Release[z].genre = genre) and
      ((releasepool.Release[z].formatsubtype = 'Single') or
      (releasepool.Release[z].formatsubtype = 'Maxi') or
      (releasepool.Release[z].formatsubtype = 'EP') or
      (releasepool.Release[z].formatsubtype = 'Album')) and
      ((releasepool.Release[z].ReleaseStatus = 'Released') or
      (releasepool.Release[z].ReleaseStatus = 'Unreleased')) and
      (GetPlayCountForRelease(releasepool.Release[z].releaseuid) < 15) then
    begin
      SetLength(storage, storagesize + 1);
      storage[storagesize] := z;
      inc(storagesize);
    end;
  end;

end;

procedure GlobalCollectSinglesLabelOnly(labelind: integer; reclabel: string;
  var storage: TIntArray; var storagesize: integer;
  releasepool: IXMLReleaseDBType; recordlabelpool: IXMLPredefRecordLabelsType);
var
  z: integer;
begin
  storagesize := 0;
  for z := 0 to releasepool.Count - 1 do
  begin
    // Collect stuff from all labels of the given genre
    if (releasepool.Release[z].recordlabel = reclabel) and
      (releasepool.Release[z].genre = recordlabelpool.recordlabel[labelind]
      .ReleasesMainGenre + ' / ' + recordlabelpool.recordlabel[labelind]
      .ReleasesSubGenre) and ((releasepool.Release[z].formatsubtype = 'Single')
      or (releasepool.Release[z].formatsubtype = 'Maxi') or
      (releasepool.Release[z].formatsubtype = 'Album')) and
      ((releasepool.Release[z].ReleaseStatus = 'Released') or
      (releasepool.Release[z].ReleaseStatus = 'Unreleased')) then
    begin

      SetLength(storage, storagesize + 1);
      genre_release_list[storagesize] := z;
      inc(storagesize);
    end;
  end;

end;

procedure CollectLabelSinglesUnreleasedOnly(labelind: integer; reclabel: string;
  var storage: TIntArray; var storagesize: integer);
var
  z: integer;
begin
  storagesize := 0;
  for z := 0 to gamereleases.Count - 1 do
  begin

    // Collect stuff only from label's own releases,
    // will probably take a while until compilations start cropping up
    if (gamereleases.Release[z].recordlabel = reclabel) and
      (gamereleases.Release[z].genre = gamerecordlabels.recordlabel[labelind]
      .ReleasesMainGenre + ' / ' + gamerecordlabels.recordlabel[labelind]
      .ReleasesSubGenre) and ((gamereleases.Release[z].formatsubtype = 'Single')
      or (gamereleases.Release[z].formatsubtype = 'Album') or
      (gamereleases.Release[z].formatsubtype = 'Maxi')) and
      ((gamereleases.Release[z].ReleaseStatus = 'Unreleased')) then
    begin
      SetLength(storage, storagesize + 1);
      genre_release_list[storagesize] := z;
      inc(storagesize);
    end;
  end;
end;

procedure CollectSinglesLabelOnly(labelind: integer; reclabel: string;
  var storage: TIntArray; var storagesize: integer);
var
  z: integer;
begin
  storagesize := 0;
  for z := 0 to gamereleases.Count - 1 do
  begin

    // Collect stuff only from label's own releases,
    // will probably take a while until compilations start cropping up
    if (gamereleases.Release[z].recordlabel = reclabel) and
      (gamereleases.Release[z].genre = gamerecordlabels.recordlabel[labelind]
      .ReleasesMainGenre + ' / ' + gamerecordlabels.recordlabel[labelind]
      .ReleasesSubGenre) and ((gamereleases.Release[z].formatsubtype = 'Single')
      or (gamereleases.Release[z].formatsubtype = 'Maxi')) and
      ((gamereleases.Release[z].ReleaseStatus = 'Released') or
      (gamereleases.Release[z].ReleaseStatus = 'Unreleased')) then
    begin
      SetLength(storage, storagesize + 1);
      genre_release_list[storagesize] := z;
      inc(storagesize);
    end;
  end;
end;

function BuildGenreArtistList(genre: string): TStrings;
var
  i: integer;
begin
  try
    Result := TStringlist.Create;
    for i := 0 to gameartists.Count - 1 do
    begin
      if (gameartists.band[i].IsPlayerBand = False) and
        (gameartists.band[i].BandMainGenre + ' / ' + gameartists.band[i]
        .BandSubGenre = genre) and (gameartists.band[i].VocalistOnlyFlag = False)
      then
      begin
        Result.Add(gameartists.band[i].Name);
      end;
    end;
  except
    on e: Exception do
    begin
      Debug('ERROR WITH GAMEARTISTS');
      Debug(e.Message);
      Debug('');
      Debug('XML DUMP:');
      Debug(gameartists.band[i].XML);
    end;
  end;

end;

function GetMediaTypeRestriction(thelabel: IXMLRecordLabelType): string;

begin
  Result := '';

  if (thelabel.ReleaseSettings.Cd = True) and
    (thelabel.ReleaseSettings.Vinyl = False) and
    (thelabel.ReleaseSettings.Digital = False) then
  begin
    Result := 'CD';
  end
  else if (thelabel.ReleaseSettings.Cd = False) and
    (thelabel.ReleaseSettings.Vinyl = True) and
    (thelabel.ReleaseSettings.Digital = False) then
  begin
    Result := 'Vinyl';

  end
  else if (thelabel.ReleaseSettings.Cd = False) and
    (thelabel.ReleaseSettings.Vinyl = False) and
    (thelabel.ReleaseSettings.Digital = True) then
  begin
    Result := 'Digital';
  end;

end;

function TrackExistsInRelease(rel: IXMLReleaseType; const trkname: string;
  self: integer): Boolean;
var
  z, T: integer;
  reltracks: TStrings;
begin
  reltracks := TStringlist.Create;
  for T := 0 to rel.Tracklist.Count - 1 do
  begin
    for z := 0 to rel.Tracklist.Disc[T].Count - 1 do
    begin
      reltracks.Add(rel.Tracklist.Disc[T].Track[z].text);
    end;
  end;
  Result := reltracks.IndexOf(trkname) <> -1;
  reltracks.Free;
end;

function ProperRlsExistsInSceneCache(Name: string): Boolean;
var
  u: integer;
begin
  Result := False;
  for u := 0 to scenecachesize - 1 do
  begin
    if (scenecachedata[u].proper_rls_source = Name) then
    begin
      Result := True;
      exit;
    end;
  end;
end;

function RlsExistsInSceneCache(uid: string): Boolean;
var
  u: integer;
begin
  Result := False;
  for u := 0 to scenecachesize - 1 do
  begin
    if scenecachedata[u].srcUID = uid then
    begin
      Result := True;
      exit;
    end;
  end;
end;

procedure PerformSceneSimulation(dateref: TDateTime);
var
  reason_code, i: integer;
  no_scenerelease_list: TStrings;
  nonproperlist: TStrings;
  numloops, rel_index: integer;
  scenerel: IXMLSceneReleaseType;
  rel_data: IXMLReleaseType;
  scene_to_proper: string;
  uid_to_release: string;
  simulation_task: ITask;
  type_choice, action_perform_throw: integer;
begin

  no_scenerelease_list := TStringlist.Create;
  nonproperlist := TStringlist.Create;
  scenecachesize := 0;
  for i := 0 to gamescenereleases.Count - 1 do
  begin
    SetLength(scenecachedata, scenecachesize + 1);
    scenecachedata[i].Name := gamescenereleases.SceneRelease[i].Name;
    scenecachedata[i].srcUID := gamescenereleases.SceneRelease[i].ReleaseSrc;
    if gamescenereleases.SceneRelease[i].IsProperRelease = True then
    begin
      scenecachedata[i].is_proper_of_rls := True;
      scenecachedata[i].proper_rls_source := gamescenereleases.SceneRelease[i]
        .ProperReleaseSource;
    end;
    inc(scenecachesize);
  end;

  for i := 0 to gamereleases.Count - 1 do
  begin
    if (RlsExistsInSceneCache(gamereleases.Release[i].releaseuid) = False) and
      ((gamereleases.Release[i].ReleaseStatus = 'Released') or
      (gamereleases.Release[i].ReleaseStatus = 'Unreleased')) then
      no_scenerelease_list.Add(gamereleases.Release[i].releaseuid);
    // if gamereleases.Release[i].releasestatus = 'Released' then
    // no_scenerelease_list.Add(gamereleases.Release[i].ReleaseUID);
  end;
  Debug('Non scenes found ' + IntToStr(no_scenerelease_list.Count));
  // debug(IntToStr(no_Scenerelease_list.Count) + ' releases found with no scenerelease');
  for i := 0 to gamescenereleases.Count - 1 do
  begin
    if (IsReleaseProper(gamescenereleases.SceneRelease[i], gamereleases,
      gamerecordlabels, reason_code) = False) and
      (ProperRlsExistsInSceneCache(gamescenereleases.SceneRelease[i].Name)
      = False) then
      nonproperlist.Add(gamescenereleases.SceneRelease[i].Name);

  end;
  Debug(IntToStr(nonproperlist.Count) +
    ' releases with faults and not propered found.');
  if (nonproperlist.Count > 0) or (no_scenerelease_list.Count > 0) then
  begin
    type_choice := random(2);
    action_perform_throw := random(60);
    if action_perform_throw > 50 then
    begin
      Debug('Action not performed this time.');
    end
    else
    begin

      case type_choice of
        0:
          begin
            if no_scenerelease_list.Count > 0 then
            begin

              Debug('Choosing to release a non-scened release');
              Debug('looping through until found a non-scener');
              uid_to_release := no_scenerelease_list
                [random(no_scenerelease_list.Count)];
              rel_data := FindReleaseByUID(gamerecordlabels, gamereleases,
                uid_to_release);
              scenerel := GetSceneReleaseWithReleaseUID(uid_to_release,
                gamescenereleases);
              numloops := 0;

              if scenerel = nil then
              begin
                rel_index := findreleaseindexbyuid(gamerecordlabels,
                  gamereleases, uid_to_release);
                if rel_data <> nil then
                begin
                  Debug('Chosen to release << ' + GetReleaseTitle(rel_data,
                    gamerecordlabels, False) + ' >> as scene.');
                  newscenerel := CreateSceneRelease(rel_data, gamescenegroups,
                    gamescenereleases, gamerecordlabels, dateref, gamesongs, '',
                    False, '', gamereleases);
                end;
              end
              else
              begin
                Debug('Scene release of <' + GetReleaseTitle(rel_data,
                  gamerecordlabels, False) + '> already existed: ' +
                  scenerel.Name);
              end;
            end;

          end;
        1:
          begin
            if nonproperlist.Count > 0 then
            begin

              Debug('Choosing to proper an invalid release');
              scene_to_proper := nonproperlist[random(nonproperlist.Count)];
              scenerel := GetSceneReleaseByName(scene_to_proper,
                gamescenereleases);

              if IsReleaseProper(scenerel, gamereleases, gamerecordlabels,
                reason_code) = False then
              begin
                rel_data := FindReleaseByUID(gamerecordlabels, gamereleases,
                  scenerel.ReleaseSrc);
                if rel_data <> nil then
                begin
                  Debug('Chosen to release proper of << ' +
                    scene_to_proper + ' >>');
                  Debug('Reason for proper: ' + GetReasonCodeAsString
                    (reason_code) + '($' + inttohex(reason_code, 8) + ')');
                  newscenerel := CreateSceneRelease(rel_data, gamescenegroups,
                    gamescenereleases, gamerecordlabels, dateref, gamesongs, '',
                    True, scene_to_proper, gamereleases);
                end;
              end
              else
              begin
                Debug('release is already proper.');
              end;
            end;

          end;
      end;
    end;
  end;
  no_scenerelease_list.Free;
  nonproperlist.Free;

end;


function ChooseRandomArtistFromGenre(genre: string): string;
var artists: array of string;
artistcnt: integer;
i: integer;
begin
artistcnt:=0;
 for i := 0 to gamereleases.Count-1 do
   begin
     if gameartists.band[i].BandSubGenre = genre then
     begin
     SetLength(artists, artistcnt+1);

       artists[artistcnt] := gameartists.Band[i].Name;
       inc(artistcnt);
     end;
   end;
result := artists[random(artistcnt)];
end;
procedure UpdateRandomReleaseData (artist: string);
var
  i: integer;
begin
  randomreleasecnt := 0;
  for i := 0 to gamereleases.Count - 1 do
  begin
    if gamereleases.Release[i].artist = artist then
    begin
      SetLength(randomreleases, randomreleasecnt + 1);
      randomreleases[randomreleasecnt].title :=
        GetReleaseTitle(gamereleases.Release[i], gamerecordlabels, True);
      Debug('Added ' + randomreleases[randomreleasecnt].title +
        ' to artist "'+artist+'" release list.');
      randomreleases[randomreleasecnt].reluid := gamereleases.Release[i].releaseuid;
      inc(randomreleasecnt);

    end;
  end;
end;

procedure UpdateUserReleaseData;
var
  i: integer;
begin
  userreleasecnt := 0;
  for i := 0 to gamereleases.Count - 1 do
  begin
    if gamereleases.Release[i].artist = Playerband.Name then
    begin
      SetLength(userreleases, userreleasecnt + 1);
      userreleases[userreleasecnt].title :=
        GetReleaseTitle(gamereleases.Release[i], gamerecordlabels, True);
      Debug('Added ' + userreleases[userreleasecnt].title +
        ' to user release list.');
      userreleases[userreleasecnt].reluid := gamereleases.Release[i].releaseuid;
      inc(userreleasecnt);

    end;
  end;
end;


function LoadReleaseReviewsFromFile(const Filename: string): TArray<releasereview>;
var
  FileStream: TFileStream;
  Count, i: Integer;
  Review: releasereview;
  Reviews: TArray<releasereview>;
begin
  FileStream := TFileStream.Create(Filename, fmOpenRead);
  try
    FileStream.Read(Count, SizeOf(Count)); // Read number of records
    SetLength(Reviews, Count);
    for i := 0 to Count - 1 do
    begin
      SetLength(Review.releaseuid, FileStream.Size);
      FileStream.Read(Review.releaseuid[1], Length(Review.releaseuid));
      SetLength(Review.releasetitle, FileStream.Size);
      FileStream.Read(Review.releasetitle[1], Length(Review.releasetitle));
      SetLength(Review.reviewtext, FileStream.Size);
      FileStream.Read(Review.reviewtext[1], Length(Review.reviewtext));
      SetLength(Review.reviewer, FileStream.Size);
      FileStream.Read(Review.reviewer[1], Length(Review.reviewer));
      Reviews[i] := Review;
    end;
    Result := Reviews;
  finally
    FileStream.Free;
  end;
end;

procedure SaveReleaseReviewsToFile(const Filename: string; const Reviews: array of releasereview);
var
  FileStream: TFileStream;
  Count, i: Integer;
  Review: releasereview;
begin
  FileStream := TFileStream.Create(Filename, fmCreate);
  try
    Count := Length(Reviews);
    FileStream.Write(Count, SizeOf(Count)); // Save number of records
    for i := 0 to Count - 1 do
    begin
      Review := Reviews[i];
      FileStream.Write(Review.releaseuid[1], Length(Review.releaseuid));
      FileStream.Write(Review.releasetitle[1], Length(Review.releasetitle));
      FileStream.Write(Review.reviewtext[1], Length(Review.reviewtext));
      FileStream.Write(Review.reviewer[1], Length(Review.reviewer));
    end;
  finally
    FileStream.Free;
  end;
end;



procedure AddReleaseReview(reluid: string; reltitle: string; reviewer: string;
  reviewtext: string);
begin
  SetLength(releasereviews, releasereviewcnt + 1);
  releasereviews[releasereviewcnt].releaseuid := reluid;
  releasereviews[releasereviewcnt].releasetitle := reltitle;
  releasereviews[releasereviewcnt].reviewer := reviewer;
  releasereviews[releasereviewcnt].reviewtext := reviewtext;
  inc(releasereviewcnt);
end;

function listbandmembers_ai (band: IXMLBandType): string;
var i: integer;
begin
  result:='';
 for i := 0 to band.Members.Count-1 do
   begin
     result:=result+band.Members.Artist[i].FirstName+' '+band.Members.Artist[i].LastName+' (gender: '+band.Members.Artist[i].Gender+', city: '+band.Members.Artist[i].City+', '+band.Members.Artist[i].Country+')';
     if i<band.members.Count-1 then
     result:=result+', ';
   end;
end;
procedure MakeRandomNews(dateoverride: TDateTime = 0);
var
  choice: integer;
  simulationdate: TDateTime;
  thedate: TDateTime;
  headline: string;
  randomnewstext: string;
  chosenartist: string;
  theartistperforming: IXMLBandType;
  artistperformingindex: integer;
  genreartists: TStrings;
  labelind: integer;
  chosenrelease: IXMLReleaseType;
  digirel: IXMLReleaseType;
  reviewtone: string;
  reviewer: string;
  chosenrelind: integer;
  compname: IXMLCompilationType;
  playertracksappear: Boolean;
  genrerelcount: integer;
  trackind: integer;
  promoscenedate: TDateTime;
  chosensong: IXMLSongType;
  promochoice: integer;
  failures: integer;
  inactivelabelslist: array of integer;
  inactivelabellistsize: integer;
  inactlabelind: integer;
  newdisc: IXMLDiscType;
  newtrack: IXMLTrackType;
  newrel: IXMLReleaseType;
  Y, x, z, chance: integer;
  amountofpasses, i: integer;
  cnt, trackcnt: integer;
  artistname, forcemedia: string;
  discind, disccnt: integer;
  T, newstype: integer;
  starttime, freq: int64;
  userrelindex: integer;
  numreleases: integer;
  reviewtext: string;
  reviewergender: string;
  mix_event: string;
  tracklist: TStrings;
  randomizegender: integer;
  generatedmix: IXMLLiveSetType;
  userrelease: IXMLReleaseType;
begin
  if dateoverride <> 0 then
    simulationdate := dateoverride
  else
    simulationdate := game_date;

  chance := random(1000);
  choice := random(1000);
  if choice < chance then
  begin
    newstype := random(900);
    Debug('Generating news on this pass -- choice=' + IntToStr(choice) +
      ' vs chance=' + IntToStr(chance) + ', newstype = ' + IntToStr(newstype));
    case newstype of
      0 .. 3:
        // 0 - 15: choose completely random label
        begin

          cnt := 0;
          for T := 0 to gamereleases.Count - 1 do
          begin
            if gamereleases.Release[T].ReleaseStatus = 'Unreleased' then
            begin
              inc(cnt);
            end;
          end;
          if cnt < 25 then
          begin
            labelind := random(gamerecordlabels.Count);

            // choose a label that hasn't released anything for a while

            Debug('index = ' + IntToStr(labelind) + ' Chosen label: ' +
              gamerecordlabels.recordlabel[labelind].Name);

            if (gamerecordlabels.recordlabel[labelind].Releasecodes.Vinyl = '')
              and (gamerecordlabels.recordlabel[labelind].Releasecodes.Cd = '')
              and (gamerecordlabels.recordlabel[labelind]
              .Releasecodes.Digital = '') then
            begin
              Debug('Label choice: ' + gamerecordlabels.recordlabel
                [labelind].Name);
              Debug('FUCK! Cannot use recordlabel with null release codes, aborting...');
              exit;
            end;

            if gamerecordlabels.recordlabel[labelind].SignedArtists.Count >= 5
            then
            begin
              thedate := incday(simulationdate, 7 + random(14));

              forcemedia := GetMediaTypeRestriction
                (gamerecordlabels.recordlabel[labelind]);
              newrel := DefaultReleaseGenerator_GenerateSingle(gameartists,
                gamerecordlabels.recordlabel[labelind].Name, forcemedia, '',
                gamesongs, gamereleases, gamerecordlabels, True,
                datetostr(thedate));

              newrel.ReleaseDate := SetReleaseDate(thedate, newrel);

              if thedate = simulationdate then
                newrel.ReleaseStatus := 'Released'
              else
                newrel.ReleaseStatus := 'Unreleased';
              (*
                AddGameWorldEvent(simulationdate, 'Upcoming single release: ' +
                newrel.Artist + ' - ' + newrel.Title, True, EVENT_TYPE_RANDOM_NEWS, -1,
                gamerecordlabels.RecordLabel[labelind].Name +
                ' will release a new single from ' + newrel.artist +
                ' in ' + datetostr(thedate) + ' which is in about ' +
                IntToStr(daysbetween(thedate, simulationdate)) + ' days.');
              *)
            end
            else
            begin
              Debug('Generating random guest release (not enough signed artists on label)');
              genreartists := BuildGenreArtistList
                (gamerecordlabels.recordlabel[labelind].ReleasesMainGenre +
                ' / ' + gamerecordlabels.recordlabel[labelind]
                .ReleasesSubGenre);
              Debug(IntToStr(genreartists.Count) + ' artists in genre ' +
                gamerecordlabels.recordlabel[labelind].ReleasesMainGenre + ' / '
                + gamerecordlabels.recordlabel[labelind].ReleasesSubGenre);
              if genreartists.Count > 0 then
              begin

                thedate := incday(simulationdate, 7 + random(15));
                artistname := genreartists[random(genreartists.Count)];
                Debug('Artist = ' + artistname);
                forcemedia := GetMediaTypeRestriction
                  (gamerecordlabels.recordlabel[labelind]);

                newrel := DefaultReleaseGenerator_GenerateSingle(gameartists,
                  gamerecordlabels.recordlabel[labelind].Name, forcemedia,
                  artistname, gamesongs, gamereleases, gamerecordlabels, True,
                  datetostr(thedate));
                newrel.ReleaseDate := SetReleaseDate(thedate, newrel);

                GeneratePreStreetSceneEvent(gamereleases.Count - 1,
                  simulationdate, thedate);

                if thedate = simulationdate then
                  newrel.ReleaseStatus := 'Released'
                else
                  newrel.ReleaseStatus := 'Unreleased';
              end
              else
                Debug('Vittu there is no artists');

            end;
          end
          else
          begin
            Debug('Too much stuff coming up [' + IntToStr(cnt) +
              '] waiting for them to be released.');
          end;
        end;
      16 .. 29:
        // 16 - 29: choose random label from any genre (must be active)
        begin

          // check queue
          cnt := 0;
          for T := 0 to gamereleases.Count - 1 do
          begin
            if gamereleases.Release[T].ReleaseStatus = 'Unreleased' then
            begin
              inc(cnt);
            end;
          end;
          if cnt < 25 then
          begin
            Debug('Building list of player genre labels...');
            inactivelabellistsize := 0;
            for z := 0 to gamerecordlabels.Count - 1 do
            begin
              numreleases := 0;
              // less than 5 releases -> more likely to get chosen
              if (gamerecordlabels.recordlabel[z].LabelActive = True) then
              begin
                // debug(gamerecordlabels.RecordLabel[z].name+' got chosen for releases');
                SetLength(inactivelabelslist, inactivelabellistsize + 1);
                inactivelabelslist[inactivelabellistsize] := z;
                inc(inactivelabellistsize);
              end;

            end;
            inactlabelind := random(inactivelabellistsize);
            labelind := inactivelabelslist[inactlabelind];
            // choose a label that hasn't released anything for a while
            Debug('num active labels : ' + IntToStr(inactivelabellistsize));
            Debug('index = ' + IntToStr(labelind) + ' Chosen label: ' +
              gamerecordlabels.recordlabel[labelind].Name);

            if gamerecordlabels.recordlabel[labelind].SignedArtists.Count >= 5
            then
            begin
              Debug('Release generating!');
              thedate := incday(simulationdate, 7 + random(15));

              forcemedia := GetMediaTypeRestriction
                (gamerecordlabels.recordlabel[labelind]);

              newrel := DefaultReleaseGenerator_GenerateSingle(gameartists,
                gamerecordlabels.recordlabel[labelind].Name, forcemedia, '',
                gamesongs, gamereleases, gamerecordlabels, True,
                datetostr(thedate));
              newrel.ReleaseDate := SetReleaseDate(thedate, newrel);

              GeneratePreStreetSceneEvent(gamereleases.Count - 1,
                simulationdate, thedate);

              if thedate = simulationdate then
                newrel.ReleaseStatus := 'Released'
              else
                newrel.ReleaseStatus := 'Unreleased';

              AddSingleReleaseAsTransaction(newrel);

              Debug('Release generate out!');
              (*
                AddGameWorldEvent(simulationdate, 'Upcoming single release: ' +
                newrel.Artist + ' - ' + newrel.Title, True, EVENT_TYPE_RANDOM_NEWS, -1,
                gamerecordlabels.RecordLabel[labelind].Name +
                ' will release a new single from ' + newrel.artist +
                ' in ' + datetostr(thedate) + ' which is in about ' +
                IntToStr(daysbetween(thedate, simulationdate)) + ' days.');
              *)
            end
            else
            begin
              Debug('Label does not seem to have enough signed artists.');
              Debug('Generating random guest release');
              genreartists := BuildGenreArtistList
                (gamerecordlabels.recordlabel[labelind].ReleasesMainGenre +
                ' / ' + gamerecordlabels.recordlabel[labelind]
                .ReleasesSubGenre);
              if genreartists.Count > 0 then
              begin

                thedate := incday(simulationdate, 1 + random(15));
                artistname := genreartists[random(genreartists.Count)];
                Debug('Artist = ' + artistname);
                forcemedia := GetMediaTypeRestriction
                  (gamerecordlabels.recordlabel[labelind]);

                newrel := DefaultReleaseGenerator_GenerateSingle(gameartists,
                  gamerecordlabels.recordlabel[labelind].Name, forcemedia,
                  artistname, gamesongs, gamereleases, gamerecordlabels, True,
                  datetostr(thedate));

                newrel.ReleaseDate := SetReleaseDate(thedate, newrel);

                GeneratePreStreetSceneEvent(gamereleases.Count - 1,
                  simulationdate, thedate);

                if thedate = simulationdate then
                  newrel.ReleaseStatus := 'Released'
                else
                  newrel.ReleaseStatus := 'Unreleased';

              end
              else
                Debug('Vittu there is no artists');

            end;
          end
          else
          begin
            Debug('Too much stuff coming up [' + IntToStr(cnt) +
              '] waiting for them to be released.');
          end;
        end;
      // Generate random news via AI
     210 .. 240:
      begin
       debug('Generating random news, headline first:');
       chosenartist :=  ChooseRandomArtistFromGenre(playerband.BandSubGenre);
       artistperformingindex := GetArtistIndex(chosenartist, gameartists);
       if artistperformingindex<>-1 then
       begin
      tracklist :=TStringlist.Create;
      theartistperforming := gameartists.Band[artistperformingindex];
       mix_event := GetRandomTextString(gametext,'RANDOM_EVENT_'+playerband.bandsubgenre);
       generatedmix := GenerateMix(theartistperforming, game_date, 'Live @ '+mix_event+' '+datetostr(game_date),'',mix_event);
       for i  := 0 to generatedmix.TrackList.Count-1 do
         begin
           tracklist.Add(GetTrackListString(i, generatedmix.TrackList.Track[i]));
         end;
       debug('Chosen artist: '+chosenartist);
       headline := OllamaResponse.GenerateText(ollamamodel, 'Generate a headline about artist '+chosenartist+' dj set at a recent '+lowercase(playerband.BandSubGenre)+' party called '+mix_event+'. ');
       debug('Headline: '+headline);
       headline := StringReplace(headline, '"','',[rfReplaceAll]);
       debug('Generating text..');

       randomnewstext := ollamaresponse.GenerateText(ollamamodel, 'Generate a news article about artist '+chosenartist+' dj set at a recent '+lowercase(playerband.BandSubGenre)+' party called '+mix_event+'. The date is '+datetostr(game_date)+'. '+chosenartist+' consists of '+listbandmembers_ai(theartistperforming)+#13#10+'Tracklist:'+#13#10#13#10+tracklist.text);
       debug('Adding gameworld event');

       AddGameWorldEvent(game_date, headline, true, EVENT_TYPE_RANDOM_NEWS, -1, randomnewstext);
       tracklist.Free;
       end;

      end;
      // Generate review of random release
      180 .. 200:
      begin
       debug('Generating random release review');
         chosenartist := ChooseRandomArtistFromGenre(PlayerBand.BandSubGenre);
         debug('Chosen artist: '+chosenartist);
          UpdateRandomReleaseData(chosenartist);
          if randomreleasecnt>0 then
          begin
          userrelindex := random(randomreleasecnt);
          Debug('Chosen release for review: ' + randomreleases[userrelindex].title);
          userrelease := FindReleaseByUID(gamerecordlabels, gamereleases,
            randomreleases[userrelindex].reluid);

          StartOperationTimeMeasurement(starttime, freq);
          // change this to randomly selected tone later, let's just test this funny one first
          reviewtone := userreviewtones[random(reviewtonescount)];
          randomizegender:=random(2);
          if randomizegender = 0 then
           reviewergender := 'male' else
          if randomizegender = 1 then
           reviewergender := 'female';

          reviewer := GenerateRandomName;

          reviewtext := GenerateReview(reviewtone, userrelease, reviewer);

          AddReleaseReview(userrelease.releaseuid, GetReleaseTitle(userrelease,
            gamerecordlabels, True), reviewer, reviewtext);
          EndOperationTimeMeasurement(starttime, freq,
            'Time to generate text:');
           end else
           begin
             debug('No releases for '+chosenartist);
           end;
      end;
      // Generate review of user release
      100 .. 110:
        begin
          UpdateUserReleaseData;
          userrelindex := random(userreleasecnt);
          Debug('Chosen release for review: ' + userreleases
            [userrelindex].title);
          userrelease := FindReleaseByUID(gamerecordlabels, gamereleases,
            userreleases[userrelindex].reluid);

          StartOperationTimeMeasurement(starttime, freq);


          reviewtone := userreviewtones[random(reviewtonescount)];
          randomizegender:=random(2);
          if randomizegender = 0 then
           reviewergender := 'male' else
          if randomizegender = 1 then
           reviewergender := 'female';

          reviewer := GenerateRandomName;

          reviewtext := GenerateReview(reviewtone, userrelease, reviewer);

          AddReleaseReview(userrelease.releaseuid, GetReleaseTitle(userrelease,
            gamerecordlabels, True), reviewer, reviewtext);
          EndOperationTimeMeasurement(starttime, freq,
            'Time to generate text:');
        end;

      // Global compilations
      36 .. 42, 400 .. 415:
        begin

          // labelind := random(gamerecordlabels.Count);
          Debug('Compilation VITTU JOU!');
          inactivelabellistsize := 0;
          for z := 0 to gamerecordlabels.Count - 1 do
          begin
            numreleases := 0;

            if (gamerecordlabels.recordlabel[z].LabelActive = True) then
            begin
              // debug(gamerecordlabels.RecordLabel[z].name+' got chosen for releases');
              SetLength(inactivelabelslist, inactivelabellistsize + 1);
              inactivelabelslist[inactivelabellistsize] := z;
              inc(inactivelabellistsize);
            end;

          end;
          inactlabelind := random(inactivelabellistsize);
          labelind := inactivelabelslist[inactlabelind];
          Debug('Labelname: ' + gamerecordlabels.recordlabel[labelind].Name);
          if (gamerecordlabels.recordlabel[labelind].Releasecodes.Vinyl = '')
            and (gamerecordlabels.recordlabel[labelind].Releasecodes.Cd = '')
            and (gamerecordlabels.recordlabel[labelind]
            .Releasecodes.Digital = '') then
          begin
            Debug('Label choice: ' + gamerecordlabels.recordlabel
              [labelind].Name);
            Debug('FUCK! Cannot use recordlabel with null release codes, aborting...');
            exit;
          end;
          thedate := incday(game_date, 3 + random(8));
          newrel := DefaultReleaseGenerator_GenerateCompilation(gameartists,
            gamerecordlabels.recordlabel[labelind].Name, '', gamesongs,
            gamereleases, gamerecordlabels, True, datetostr(thedate));

        end;
      // local label singles only
      151:
        begin
          cnt := 0;
          for T := 0 to gamereleases.Count - 1 do
          begin
            if gamereleases.Release[T].ReleaseStatus = 'Unreleased' then
            begin
              inc(cnt);
            end;
          end;
          if cnt < 10 then
          begin
            labelind := random(gamerecordlabels.Count);
            Debug('Chosen label: ' + gamerecordlabels.recordlabel
              [labelind].Name);
            if (gamerecordlabels.recordlabel[labelind].Releasecodes.Vinyl = '')
              and (gamerecordlabels.recordlabel[labelind].Releasecodes.Cd = '')
              and (gamerecordlabels.recordlabel[labelind]
              .Releasecodes.Digital = '') then
            begin
              Debug('FUCK! Cannot use recordlabel with null release codes, aborting...');
              exit;
            end;

            if (gamerecordlabels.recordlabel[labelind].SignedArtists.Count > 1)
            then
            begin
              thedate := incday(simulationdate, random(25));
              forcemedia := GetMediaTypeRestriction
                (gamerecordlabels.recordlabel[labelind]);
              newrel := DefaultReleaseGenerator_GenerateAlbum(gameartists,
                gamerecordlabels.recordlabel[labelind].Name, forcemedia, '',
                gamesongs, gamereleases, gamerecordlabels, True,
                datetostr(thedate));
              if newrel = nil then
                exit;
              if thedate = simulationdate then
                newrel.ReleaseStatus := 'Released'
              else
              begin
                newrel.ReleaseStatus := 'Unreleased';

                GeneratePreStreetSceneEvent(gamereleases.Count - 1,
                  simulationdate, thedate);

                (*
                  AddGameWorldEvent(simulationdate, 'Upcoming album release: ' +
                  newrel.Artist + ' - ' + newrel.Title, True, EVENT_TYPE_RANDOM_NEWS, -1,
                  gamerecordlabels.RecordLabel[labelind].Name +
                  ' will release a new album from ' + newrel.artist +
                  ' in ' + datetostr(thedate) + ' which is in about ' +
                  IntToStr(daysbetween(thedate, simulationdate)) + ' days.');
                *)
              end;
              UpdateReleaseCache(gamerecordlabels, gamereleases);
            end;
          end
          else
            Debug('cancel album release --- too much in queue ' +
              IntToStr(cnt));
        end;

    end;

  end
  else
  begin

    // debug('Not generating news on this pass');
  end;

end;

procedure SimulateNewHardware(date: string);
begin
end;

initialization
  GlobalSimulationEngine.RegisterSystem(GlobalMailSystem);
  GlobalSimulationEngine.RegisterSystem(GlobalGameEventManager);

end.
