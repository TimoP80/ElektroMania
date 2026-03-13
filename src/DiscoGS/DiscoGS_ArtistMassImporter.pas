unit DiscoGS_ArtistMassImporter;

interface

uses
  Math, strutils_, artistpool_predefined, Windows, Messages, SysUtils,
  Variants, Classes, Graphics, Controls, Forms,
  NameGenerator, GameStructures, Dialogs, StdCtrls, DiscoGSApiOld, DiscoGSResponse,
  DynamicSkinForm, dsaadapter;

type
  TDiscoGSMassImporter = class(TForm)
    dsaSkinAdapter1:  TdsaSkinAdapter;
    Button1:          TButton;
    ArtistList:       TMemo;
    Button2:          TButton;
    ArtistImportList: TListBox;
    Label1:           TLabel;
    Label2:           TLabel;
    Button3:          TButton;
    Label3:           TLabel;
    thelog:           TMemo;
    Button4:          TButton;
    Button5:          TButton;
    procedure Button2Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure Button5Click(Sender: TObject);
    procedure Button4Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  defaultgenre:        string;
  DiscoGSMassImporter: TDiscoGSMassImporter;

procedure Do_Import(artistinfo: ixmlresp);

implementation

{$R *.dfm}

uses mainform, Editor_DiscoGSReleaseImporter, ProgressWindow,
  DataEditor, Editor_DiscoGSSearchResults, Editor_DiscoGSArtistImport,
  SelectCountryCity, genresel;

procedure Do_Import(artistinfo: ixmlresp);
var
  newband: IXMLBandType;
  newartist: IXMLArtistType;
  cnt:  integer;
  x, s: integer;
  yearlist: array of integer;
  yearlistcnt: integer;
  acountry: integer;
  filecount, z, ind, y: integer;
  labelwasnew: boolean;
  artistname: string;
  discogstemp: IXMLResp;
  maingenre, subgenre: string;
begin

  CSel_UpdateCountryList;
  choosecountry.showmodal;
  if choosecountry.modalresult = mrOk then
  begin

    maingenre := returnfirststringfrompath(defaultgenre);
    subgenre  := returnsecondstringfrompath(defaultgenre);
    artistname := ConvertDiscoGSArtistNameString(artistinfo.Artist.Name);
    if GetArtistIndex(artistname) <> -1 then
    begin
      case MessageDlg('Artist ' + artistinfo.artist.Name +
          ' already exists!' + #13 + #10 + '' + #13 + #10 +
          'Overwrite DiscoGS information?', mtInformation, [mbYes, mbNo], 0) of
        mrNo: exit;
      end;
      ind := GetArtistIndex(artistname);
      newband := predefartists.Band[ind];
      newband.Members.Clear;

    end else
      newband := predefartists.Add;

    newband.Name := ConvertDiscoGSArtistNameString(artistinfo.Artist.Name);
    if artistinfo.Artist.profile <> '' then
      newband.BandBiographyText := artistinfo.Artist.Profile
    else
      debug('Profile seems empty, VITTU!');
    newband.BandMainGenre := maingenre;
    newband.BandSubGenre := subgenre;
    newband.BandFixedSubGenre := True;
    newband.VocalistOnlyFlag := False;
    newband.SoloProject  := 0;
    newband.IsPlayerBand := False;
    newband.PreferAliases := False;
    //  newband.BandStartYear :=
    //   StrToInt(inputbox('Start year', 'Enter which year the band "' +
    //    newband.Name + '" was started:', ''));
    debug('Calculating band start year based on release data...');
    for x := 0 to artistinfo.Artist.Releases.Count - 1 do
    begin
      if artistinfo.Artist.Releases.Release[x].year <> -1 then
      begin
        if ValueExistsIntArray(artistinfo.Artist.Releases.Release[x].year,
          yearlist, yearlistcnt) = False then
        begin
          setlength(yearlist, yearlistcnt + 1);
          yearlist[yearlistcnt] := artistinfo.Artist.Releases.Release[x].year;
          Inc(yearlistcnt);
        end;

      end;
    end;

    debug('Result: ' + IntToStr(MinIntValue(yearlist)));
    newband.BandStartYear := MinIntValue(yearlist);
    newband.Cash := 1500 + random(2500);
    newband.ExcludeMainAliasFromWebsite := False;
    newband.UseCustomNames := False;
    // set this for the predefined bands
    newband.BandFame := 0;
    if DiscoGSImportForm.importaliases.Checked = True then
    begin

      for s := 0 to artistinfo.Artist.namevariations.Count - 1 do
      begin

        debug('Importing artist name variation: ' +
          artistinfo.Artist.Namevariations.Name[s]);
        thisalias := newband.Alt_Aliases.Add;
        thisalias.Diff_genre := False;
        thisalias.HideMembersInTitle := False;
        thisalias.AliasIsGroup := False;
        thisalias.Text := ConvertDiscoGSArtistNameString(
          artistinfo.Artist.namevariations.Name[s]);

      end;

      for s := 0 to artistinfo.Artist.Aliases.Count - 1 do
      begin
        debug('Importing artist alias: ' + artistinfo.Artist.Aliases.Name[s]);
        thisalias := newband.Alt_Aliases.Add;
        thisalias.Diff_genre := False;
        thisalias.HideMembersInTitle := False;
        thisalias.AliasIsGroup := False;
        thisalias.Text := ConvertDiscoGSArtistNameString(
          artistinfo.Artist.Aliases.Name[s]);

      end;

    end;

    if artistinfo.Artist.Members.Count > 0 then
    begin

      if (artistinfo.artist.members.Count = 1) then
      begin
        debug('Assuming solo project since 1 member is listed.');
        newband.SoloProject := 1;
      end;

      for s := 0 to artistinfo.artist.Members.Count - 1 do
      begin
        newartist := newband.Members.Add;


        artistname := artistinfo.artist.Members.Name[s];
        newartist  := xmlgenerateartist(newband.BandStartYear,
          chosencountry, chosencity);
        newartist.FirstName := extractword(1, artistname, [' ']);
        newartist.LastName := extractword(2, artistname, [' ']);
        newartist.Gender := DetectGenderFromFirstName(newartist.firstname);
        newartist.Handle := newartist.FirstName;
        newartist.Email := '';
        newartist.City := chosencity;
        newartist.Country := chosencountry;
      end;

    end else
    begin
      newartist := newband.Members.Add;
      if artistinfo.Artist.Realname = '' then
      begin
        artistname := InputBox('Name', 'RealName not found, type it here:', '');
        if artistname = '' then
        begin
          debug('Specified empty realname, generating one');
          newartist.gender := 'male';
          acountry := getcountryindex(chosencountry);

          artistname := Generatefirstname(newartist.gender,
            country.Country[acountry].Countryid) + ' ' + Generatelastname(newartist.gender,
            country.Country[acountry].Lastnamesid);
          debug('Generated name as ' + artistname);

        end;

      end
      else
        artistname := artistinfo.Artist.Realname;
      if (artistinfo.artist.members.Count = 0) then
      begin
        debug('Assuming solo project since no members were listed.');
        newband.SoloProject := 1;
      end;

      newartist := xmlgenerateartist(newband.BandStartYear,
        chosencountry, chosencity);
      newartist.FirstName := extractword(1, artistname, [' ']);
      newartist.LastName := extractword(2, artistname, [' ']);
      newartist.Gender := DetectGenderFromFirstName(newartist.firstname);
      newartist.Handle := newartist.FirstName;
      newartist.Email := '';
      newartist.City := chosencity;
      newartist.Country := chosencountry;
    end;



    DebugNoLN('Updating predefbands list ... ');
    UpdatePreDefBands;
    debug('DONE');

  end;

end;

procedure TDiscoGSMassImporter.Button2Click(Sender: TObject);
var
  t: integer;
  existedwithalias: boolean;
  artistind, aliasind: integer;
begin
  artistimportlist.Clear;
  for t := 0 to artistlist.Lines.Count - 1 do
  begin
    artistind := GetArtistIndex(artistlist.Lines[t], predefartists,
      existedwithalias, aliasind);
    if artistind <> -1 then
    begin
      debug('Skipping artist: ' + artistlist.Lines[t] + ', because --');
      if existedwithalias = True then
        debug('It is an alias of ' + predefartists.Band[artistind].Name)
      else
        debug('It already exists.');
    end else
      artistimportlist.Items.add(artistlist.Lines[t]);
  end;
  ArtistList.Clear;

end;

procedure TDiscoGSMassImporter.Button3Click(Sender: TObject);
var
  h: integer;
  searchresult: IXMLResp;
  existedwithalias: boolean;
  artistind, aliasind: integer;
begin
  for h := 0 to ArtistImportList.Count - 1 do
  begin
    ArtistImportList.SetFocus;
    artistimportlist.ItemIndex := h;
    // Check every artist before importing to make sure it's not already added

    artistind := GetArtistIndex(artistimportlist.Items[h], predefartists,
      existedwithalias, aliasind);
    if artistind = -1 then
    begin
      searchresult := DiscoGSPerformSearch(artistimportlist.items[h], 'artists');
      ShowResults(searchresult);
      if SearchResults.ModalResult = mrCancel then
      begin
        debug('Mass import process canceled.');
        exit;
      end;
      artistinfo := DiscoGSGetArtist(targeturl);
      thelog.Lines.add('Importing ' + artistinfo.Artist.Name);
      if artistinfo.Artist.Realname <> '' then
        thelog.Lines.add('Realname: ' + artistinfo.Artist.Realname)
      else
        thelog.Lines.add('Realname field not available');

      if artistinfo.Artist.Profile <> '' then
        thelog.Lines.add('Profile: ' + artistinfo.Artist.Profile)
      else
        thelog.Lines.add('Profile field not available');

      if artistinfo.Artist.Members.Count > 0 then
      begin
        thelog.Lines.add('Members:' + ListArtistMembers(artistinfo));
      end;

      Do_Import(artistinfo);
    end else
    begin
      debug('Artist "' + artistimportlist.Items[h] + '" already exists!');
      if existedwithalias = True then
      begin
        debug('Alias of ' + predefartists.Band[artistind].Name);
      end;

    end;

  end;

end;

procedure TDiscoGSMassImporter.Button5Click(Sender: TObject);
begin
  artistimportlist.Clear;
  ArtistList.Clear;
end;

procedure TDiscoGSMassImporter.Button4Click(Sender: TObject);
begin
  form9.ShowModal;
  if form9.modalresult = mrOk then
    defaultgenre := form9.ComboBox1.Text;
end;

end.
