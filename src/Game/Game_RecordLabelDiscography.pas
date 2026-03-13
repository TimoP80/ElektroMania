unit Game_RecordLabelDiscography;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms,
  Engine_WebSiteSystem,Engine_GameWorldSimulator, Engine_FileSystemFunctions, GameEngineConfig,
  artistpool_predefined, gamestructures, recordlabels,
  predefinedreleases,
  Vcl.Dialogs,
  SkinCtrls, SkinBoxCtrls, Vcl.StdCtrls, Vcl.OleCtrls, SHDocVw, dsawebbrowser;

type
  TLabelDiscography = class(TForm)
    spSkinStdLabel1:    TspSkinStdLabel;
    releaselist:        TspSkinListBox;
    spSkinButton1:      TspSkinButton;
    dsaWebBrowser1:     TdsaWebBrowser;
    Label1: TLabel;
    toneselector: TComboBox;
    spSkinButton2: TspSkinButton;
    procedure releaselistListBoxClick(Sender: TObject);
    procedure spSkinButton2Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  LabelDiscography: TLabelDiscography;
  indexlist:        TStrings;

procedure ListReleases;

implementation

uses Game_GameScreenMain, MainFOrm, MusicStores, PredefinedLivesets, Math;

{$R *.dfm}

procedure ListReleases;
var
  y: integer;
var
  title: string;
begin
  labeldiscography.releaselist.Clear;
  indexlist := TStringList.Create;
  for y := 0 to gamereleases.Count - 1 do
  begin
    if (gamereleases.Release[y].RecordLabel = sel_label.Name) and
      (gamereleases.Release[y].ReleaseStatus = 'Released') then
    begin

      title := GetReleaseArtist(gamereleases.Release[y]) + ' - ' +
        gamereleases.Release[y].Title;
      LabelDiscography.releaselist.items.Add(title);
      indexlist.add(IntToStr(y));
    end;

  end;

end;

function GetReleaseReviews (releaseuid: string): string;
var reviewcount, i: integer;
var reviewtexttemp: string;
begin
result:='';
reviewcount:=0;
  for i := 0 to releasereviewcnt-1 do
    begin
      if releasereviews[i].releaseuid=releaseuid then
      begin
        reviewtexttemp := releasereviews[i].reviewtext;
        reviewtexttemp := StringReplace(reviewtexttemp, #13#10, '<br>',[rfreplaceall]);
        result := result+'<i>'+reviewtexttemp+'</i><br>';
        result := result+'Reviewer: '+releasereviews[i].reviewer+'<br><br>';
        inc(reviewcount);
      end;
    end;
if reviewcount=0 then
result:='No reviews made for this release.';
end;

procedure TLabelDiscography.releaselistListBoxClick(Sender: TObject);
var
  pagetemplate: TStrings;
  pageoutput: TStrings;
  x, y: integer;
  playcount: integer;
  liststring, codecheck: string;
  djsupport, saleshistory: TStrings;
  digirel, therel: IXMLReleaseType;
  storelist: TStrings;
begin
  storelist := TStringList.Create;
  djsupport := TStringlist.Create;
  pagetemplate := TStringList.Create;
  pagetemplate.LoadFromFile(gamepath +
    '\Data\Web\GameLabelDiscoGBrowser\Template\index.html');
  pageoutput := TStringList.Create;
  pageoutput.Text := pagetemplate.Text;
  therel := gamereleases.Release[StrToInt(indexlist[releaselist.ItemIndex])];

  pageoutput.Text := StringReplace(pageoutput.Text, '%ARTIST%',
    getreleaseartist(therel), [rfReplaceAll]);
  if therel.CompilationSeries<>'' then
  pageoutput.Text := StringReplace(pageoutput.Text, '%TITLE%',
    therel.title+' (series: '+therel.CompilationSeries+')', [rfReplaceAll]) else
     pageoutput.Text := StringReplace(pageoutput.Text, '%TITLE%',
    therel.title, [rfReplaceAll]);

  pageoutput.Text := StringReplace(pageoutput.Text, '%REVIEWS%',  getreleasereviews(therel.ReleaseUID), [rfReplaceAll]);

  pageoutput.Text := StringReplace(pageoutput.Text, '%CATALOG%',
    GetCatalogNo(therel, gamerecordlabels), [rfReplaceAll]);
  if DigitalVersionExists(therel.ReleaseUID)  then
  begin
   digirel := GetDigitalVersion(therel.releaseuid);
  pageoutput.Text := StringReplace(pageoutput.Text, '%FORMAT%',
    therel.Format + ' - ' + therel.FormatSubtype+'<br>also available in digital formats ['+GetCatalogNo(digirel, gamerecordlabels)+', '+digirel.RecordLabel+']', [rfReplaceAll]);
  end else
  if therel.parentuid<>'' then
  begin
  digirel := FindReleaseByUID(gamerecordlabels, gamereleases, therel.parentuid);
  if digirel.Format = 'CD' then
  pageoutput.Text := StringReplace(pageoutput.Text, '%FORMAT%',
    therel.Format + ' - ' + therel.FormatSubtype+'<br>also available in CD format ['+GetCatalogNo(digirel, gamerecordlabels)+', '+digirel.RecordLabel+']', [rfReplaceAll]) else
  if digirel.Format = 'Vinyl' then
  pageoutput.Text := StringReplace(pageoutput.Text, '%FORMAT%',
    therel.Format + ' - ' + therel.FormatSubtype+'<br>also available on vinyl ['+GetCatalogNo(digirel, gamerecordlabels)+', '+digirel.RecordLabel+']', [rfReplaceAll]) else



  end else
  pageoutput.Text := StringReplace(pageoutput.Text, '%FORMAT%',
    therel.Format + ' - ' + therel.FormatSubtype, [rfReplaceAll]);


  pageoutput.Text := StringReplace(pageoutput.Text, '%RELDATE%',
    therel.ReleaseDate, [rfReplaceAll]);
  if therel.coverimagefront <> '' then
  begin
    pageoutput.Text := StringReplace(pageoutput.Text, '%COVERIMAGE%',
      '<img style="float: float-left" src="file:///' +
      getimagefromdatabaseasstring('GFX\CoverImages\' + therel.coverimagefront) +
      '"/>', [rfReplaceAll]);
  end else
    pageoutput.Text := StringReplace(pageoutput.Text, '<p>%COVERIMAGE%</p>', '',
      [rfReplaceAll]);

  pageoutput.Text := StringReplace(pageoutput.Text,
    '%RELEASENOTES%', stringreplace(therel.LabelHypeText, #10, '<br>', [rfReplaceAll]),
    [rfReplaceAll]);
  pageoutput.Text := StringReplace(pageoutput.Text,
    '%COPIESSOLD%', IntToStr(therel.CopiesSold), [rfReplaceAll]);
  if (therel.format = 'Digital') then
  begin
    pageoutput.Text := StringReplace(pageoutput.Text,
      'Copies available: %COPIESAVAILABLE% / %COPIESMADE%<br />', '', [rfReplaceAll]);
  end;

  codecheck := therel.ReleaseUID;
  for x := 0 to gamemusicshops.Count - 1 do
  begin
    for y := 0 to gamemusicshops.Store[x].MusicStockList.Count - 1 do
    begin
      if gamemusicshops.Store[x].MusicStockList.ReleaseID[y].Text = codecheck then
      begin
        debug('found at '+gamemusicshops.Store[x].name);
        if therel.format = 'Digital' then

        begin
          storelist.Add(gamemusicshops.Store[x].Name+'<br>');

        end else
        begin
          if gamemusicshops.Store[x].MusicStockList.ReleaseID[y].PhysicalCopies = 0 then
          begin
            if gamemusicshops.Store[x].MusicStockList.ReleaseID[y].NextRestockDate <> '' then
              storelist.Add(gamemusicshops.Store[x].Name + ' - sold out, next batch arrives on ' +
                gamemusicshops.Store[x].MusicStockList.ReleaseID[y].NextRestockDate + '<br>')
            else
              storelist.Add(gamemusicshops.Store[x].Name + ' - sold out<br>');

          end else

            storelist.Add(gamemusicshops.Store[x].Name + ', ' + IntToStr(
           gamemusicshops.Store[x].MusicStockList.ReleaseID[y].PhysicalCopies) +
              ' copies available.<br>');

        end;

      end;

    end;
  end;
playcount:=0;
  for x:=0 to gamelivesets.LiveSet.count-1 do
  begin
    for y:=0 to gamelivesets.LiveSet.Items[x].TrackList.Count-1 do
    begin
      if gamelivesets.LiveSet.Items[x].TrackList.Track[y].ReleaseUID = therel.ReleaseUID then
      begin
       if djsupport.IndexOf(gamelivesets.LiveSet.items[x].Artist)=-1 then
       djsupport.Add(gamelivesets.LiveSet.items[x].Artist);
       Inc(playcount);
      end;

    end;
  end;

  pageoutput.Text := StringReplace(pageoutput.Text,
    '%COPIESMADE%', IntToStr(therel.CopiesMade), [rfReplaceAll]);
  pageoutput.Text := StringReplace(pageoutput.Text,
    '%LISTAVAILABLESTORES%', storelist.Text, [rfReplaceAll]);

  pageoutput.Text := StringReplace(pageoutput.Text,
    '%COPIESAVAILABLE%', IntToStr(therel.CopiesAvailable), [rfReplaceAll]);
    saleshistory :=  TStringList.create;
  saleshistory.Add('Sales history:<br>');
  for x:=0 to therel.FinanceData.Count-1 do
  begin
      saleshistory.Add(therel.FinanceData.Sales[x].Date+': '+inttostr(therel.FinanceData.Sales[x].CountryData[0].Units)+' copies, '+inttostr(therel.FinanceData.Sales[x].CountryData[0].Amount)+'<br>');
  end;
  if saleshistory.count=1 then
  saleshistory.Add('This record has not made any sales lately.<br>');

  if djsupport.count>0 then

  pageoutput.Text := StringReplace(pageoutput.Text, '%DJSUPPORT%', 'DJ''s supporting this release: '+ListTstrings(djsupport)+', Total playcount: '+inttostr(playcount),
    [rfReplaceAll]) else
pageoutput.Text := StringReplace(pageoutput.Text, '%DJSUPPORT%', '',
    [rfReplaceAll]);

  pageoutput.Text := StringReplace(pageoutput.Text, '%GENRE%', therel.Genre,
    [rfReplaceAll]);
  pageoutput.Text := StringReplace(pageoutput.Text, '%SALESHISTORY%', saleshistory.text,
    [rfReplaceAll]);

  pageoutput.Text := StringReplace(pageoutput.Text,
    '%RELEASECREDITS%', HTMLGetReleaseCredits(therel, gameartists,
    gamerecordlabels, gamereleases, gamesongs), [rfReplaceAll]);
  pageoutput.Text := StringReplace(pageoutput.Text, '%GENRE%', therel.Genre,
    [rfReplaceAll]);
 // pageoutput.Text := StringReplace(pageoutput.Text,
 //   '%TRACKLIST%', HTMLGetTrackList(therel, gamesongs), [rfReplaceAll]);
 // pageoutput.Text := ReplaceEntitiesHTML(pageoutput.Text);
  pageoutput.savetofile(gamepath + '\Data\Web\GameLabelDiscoGBrowser\releasetemp.html');

  dsaWebBrowser1.Navigate('File://' + gamepath +
    '\Data\Web\GameLabelDiscoGBrowser\releasetemp.html');

end;

procedure TLabelDiscography.spSkinButton2Click(Sender: TObject);
var reviewtext: string;
therel: IXMLReleaseType;
starttime, freq: int64;
begin
   therel := gamereleases.Release[StrToInt(indexlist[releaselist.ItemIndex])];
debug('Generating review ... ');
 StartOperationTimeMeasurement(starttime, freq);
//   reviewtext := GenerateReview( toneselector.text, therel, generatefirstname());
EndOperationTimeMeasurement(starttime, freq,'Time to generate text:');
   showmessage(reviewtext);

end;

end.
