unit Game_TopChartsViewer;

interface

uses
  System.DateUtils, Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms,
  artistpool_predefined, RecordLabels, Game_MusicChartsGenerator,
  Game_MSGDialog, GameStructures, Vcl.Dialogs,
  Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Mask;

type
  TForm32 = class(TForm)
    spSkinStdLabel1:    TLabel;
    genreList:          TComboBox;
    spSkinListView1:    TListView;
    spSkinButton1:      TButton;
    spSkinButton2:      TButton;
    spSkinXFormButton1: TButton;
    gamedate:           TLabel;
    spSkinStdLabel2:    TLabel;
    spSkinButton3:      TButton;
    spSkinButton4:      TButton;
    spSkinStdLabel3:    TLabel;
    spSkinStdLabel4:    TLabel;
    spSkinStdLabel5:    TLabel;
    spSkinStdLabel6:    TLabel;
    spSkinDateEdit1:    TDateTimePicker;
    spSkinStdLabel7:    TLabel;
    procedure spSkinButton2Click(Sender: TObject);
    procedure spSkinXFormButton1Click(Sender: TObject);
    procedure spSkinButton3Click(Sender: TObject);
    procedure spSkinButton4Click(Sender: TObject);
    procedure spSkinDateEdit1DateChange(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form32:  TForm32;
  newweek: boolean;

procedure UpdateGenreList;

implementation

uses MainForm, PredefinedReleases, Game_WaitScreen;

procedure UpdateGenreList;
var
  j, t: integer;
begin
  for t := 0 to GenreData.Count - 1 do
  begin
    for j := 0 to GenreData.Genre[t].Count - 1 do
    begin
      form32.genreList.Items.add(genredata.genre[t].Subgenre[j].Name);
    end;

  end;

end;


{$R *.dfm}

procedure RefreshList(ind: integer);
var
  item: TListItem;
  t: integer;
  s: extended;
begin
  form32.spSkinListView1.Clear;
  for t := 0 to charts[ind].chartposcnt - 1 do
  begin
    item := form32.spSkinListView1.Items.Add;
    item.Caption := IntToStr(charts[ind].chartpositions[t].position + 1);
    item.SubItems.Add(charts[ind].chartpositions[t].artist);
    item.SubItems.Add(charts[ind].chartpositions[t].Release);
    if charts[ind].chartpositions[t].last_week = -1 then
      item.SubItems.Add('NEW')
    else
    begin
      if charts[ind].chartpositions[t].position =
        charts[ind].chartpositions[t].last_week then
        item.SubItems.Add('-')
      else
      if charts[ind].chartpositions[t].position <
        charts[ind].chartpositions[t].last_week then
        item.SubItems.Add(IntToStr(charts[ind].chartpositions[t].last_week + 1) +
          ' (+' + IntToStr(charts[ind].chartpositions[t].last_week -
          charts[ind].chartpositions[t].position) + ')')
      else
      if charts[ind].chartpositions[t].position >
        charts[ind].chartpositions[t].last_week then
        item.SubItems.Add(IntToStr(charts[ind].chartpositions[t].last_week + 1) +
          ' (-' + IntToStr(charts[ind].chartpositions[t].position -
          charts[ind].chartpositions[t].last_week) + ')');

    end;

    s := charts[ind].chartpositions[t].copiessold;
    item.SubItems.Add(format('%0.0n',
      [s, charts[ind].chartpositions[t].total_score]));
    item.subitems.add(charts[ind].chartpositions[t].recordlabel);
    if charts[ind].chartpositions[t].weeks_on_chart = 0 then
      item.subitems.add('-')
    else
      item.subitems.add(IntToStr(charts[ind].chartpositions[t].weeks_on_chart));

  end;
end;

procedure TForm32.spSkinButton2Click(Sender: TObject);
var
  str: string;
  chartind: integer;
  randomness: integer;
  t: integer;
  votesup, votesdown: integer;
  artist, title: string;
  chartdataind: integer;
  numberof: integer;
  choosetovotedown: integer;
  choosetovoteup: integer;
  sales: int64;
begin
  numberof := 0;
  initsales;
  if getchartindex(genrelist.Text) = -1 then

  begin
    addnewchart(genrelist.Text);
    chartind := chartcnt - 1;
  end
  else
  begin
    chartind := getchartindex(genrelist.Text);
    //    clearchart(chartind);
  end;
  for t := 0 to gamereleases.Count - 1 do
  begin
    if (gamereleases.Release[t].UseAlias = False) then
      artist := gamereleases.Release[t].artist
    else
      artist := gamereleases.Release[t].ReleaseAlias;
    title := gamereleases.Release[t].Title;

    if (returnSecondstringfrompath(gamereleases.Release[t].genre) =
      genreList.Text) and (gamereleases.Release[t].VariousArtists = False) and
      (gamereleases.Release[t].ReleaseStatus = 'Released') and
      (daysbetween(game_date, strtodate(gamereleases.Release[t].ReleaseDate)) < 360) then
    begin

      if newweek = True then
      begin

        choosetovoteup := random(100);
        if choosetovoteup < 2 then
          votesup := random(200)
        else
          votesup := 0;

        choosetovotedown := random(100);

        if choosetovotedown < 4 then
        begin
          votesdown := random(300);

        end else
          votesdown := 0;

      end else
      begin
        votesup := 0;
        votesdown := 0;
      end;

      // MessageDlg('Last week == '+datetostr(game_date - 7), mtWarning, [mbOK], 0);
      sales := GetReleaseSalesFromWeek(datetostr(game_date - 7),
        gamereleases.Release[t]);
      UpdateChartEntry(chartind, artist, title,
        gamereleases.Release[t].CopiesSold,
        gamereleases.Release[t].RecordLabel, votesup, votesdown, newweek, sales);
      Inc(numberof);

    end else
    begin
      chartdataind := GetChartEntryDataIndex(chartind, artist, title);
      if chartdataind <> -1 then
      begin
        DeleteChartPosition(chartind, chartdataind);
      end;

    end;

  end;

  if numberof > 0 then
  begin
    ChartEntryBubbleSort(charts[chartind].chartpositions);
    refreshlist(chartind);
    newweek := False;
  end else
  begin
    Form32.spSkinListView1.Clear;
  end;

end;

procedure TForm32.spSkinXFormButton1Click(Sender: TObject);
var
  i, x, j, t: integer;
var
  numdays:  integer;
  newdatatype: IXMLCountryDataType;
  newsalestype: IXMLSalesType;
  tehcontract: IXMLContractType;
  imported, msgstr: string;
  reldateref: TDateTime;
  curdate:  TDateTime;
  daily, monthly, weekly: Single;
  cdalbumprice, cdsingleprice: Single;
  monthlyworldtotal, weeklyworldtotal, dailyworldtotal: integer;
  monthlyalbumsales, monthlysinglesales: Single;
  f, d, artistind: integer;
  rating_overall, rating_songquality, rating_melody, rating_variation,
  rating_originality, rating_recordquality: integer;
  relartist: IXMLBandType;
  labelind, totalsales: integer;
  daytotal: integer;
  therelease: IXMLReleaseType;
  reldate:  TDateTime;
  daystocalc: integer;

  dailyalbumsales, dailysinglesales: Single;
  twoweeksales, bandmembercut, artistcut, labelcut: Single;
  weeklyalbumsales, weeklysinglesales: Single;
begin
  spSkinButton2.Enabled := False;
  game_date := IncDay(game_date, 7);
  gamedate.Caption := 'Please wait..';
  Form24.DisplayWaitScreen('Simulating sales...', True, True, True);
  Form24.detailsbutton.Caption := 'Close';
  // check for new releases
  for j := 0 to gamereleases.Count - 1 do
  begin
    application.ProcessMessages;
    therelease := gamereleases.Release[j];
    if (therelease.ReleaseStatus = 'Unreleased') and
      (returnsecondstringfrompath(therelease.Genre) = genreList.Text) then
    begin
      if strtodate(therelease.ReleaseDate) <= game_date then
      begin
        therelease.ReleaseStatus := 'Released';
        form24.logmessage('New release! ' + GetReleaseTitle(therelease,
          gamerecordlabels, False));
        therelease.CopiesSold := 0;
      end;
    end;

  end;
  form24.SetMax(gamereleases.Count);
  for j := 0 to GameReleases.Count - 1 do
  begin
    Form24.Updateprogress(j);
    Application.ProcessMessages;
    therelease := GameReleases.Release[j];
    gamedate.Caption := 'Please wait.. ' + IntToStr(j + 1) + ' / ' +
      IntToStr(GameReleases.Count);
    if (therelease.ReleaseStatus = 'Released') and
      (ReturnSecondStringFromPath(therelease.Genre) = genreList.Text) and
      (therelease.VariousArtists = False) then
    begin
      Form24.LogMessage('Calculating sales for ' + GetReleaseTitle(
        therelease, GameRecordLabels, False));
      numdays := DaysBetween(game_date, StrToDate(therelease.releasedate));
      rating_songquality := CalculateReleaseRating_SongQuality(therelease, GameSongs);
      rating_originality := CalculateReleaseRating_Originality(therelease, GameSongs);
      rating_melody := CalculateReleaseRating_MelodyQuality(therelease, GameSongs);
      rating_recordquality :=
        CalculateReleaseRating_RecordQuality(therelease, GameSongs);
      rating_variation := CalculateReleaseRating_Variation(therelease, GameSongs);

      try
        newsalestype := therelease.FinanceData.Add;
        newsalestype.Date := datetostr(game_date);
      except
        on E: Exception do
        begin
         
          Form24.LogMessage('VITTU PASKA SAATAANA PERSE ERROR! could not addd homo SALES perkele because! ');
          Form24.LogMessage('the_release.PASKAVITTU == '+IntToStr(therelease.FinanceData.count));
        end;
      end;

      totalsales := 0;
      for t := 0 to country.Count - 1 do
      begin
        //    Form11.ProgressBar2.Position := t;
        CalculateReleaseSalesPotentialByCountry(GameArtists,
          therelease, Country.Country[t], daily, weekly, monthly, rating_songquality,
          rating_melody, rating_variation, rating_originality,
          rating_recordquality, numdays);
        newdatatype := newsalestype.Add;
        newdatatype.Name := Country.Country[t].Name;
        newdatatype.Amount := Round(weekly);
        Inc(totalsales, Round(weekly));
        // Inc(weektotal, Round(weekly));
        //  Application.ProcessMessages;
      end;

      therelease.CopiesSold := therelease.CopiesSold + totalsales;
      Form24.LogMessage('days since release is ' + IntToStr(numdays) +
        ' it sold ' + IntToStr(totalsales) + ' units this week.');
    end;
  end;
  spSkinButton2.Enabled := True;
  gamedate.Caption := DateToStr(game_date);
  newweek := True;
end;

procedure TForm32.spSkinButton3Click(Sender: TObject);
begin
  SaveCharts(ExtractFileDir(ParamStr(0)) + '\Charts_Test.dat');
end;

procedure TForm32.spSkinButton4Click(Sender: TObject);
var
  t: integer;
begin
  for t := 0 to GameReleases.Count - 1 do
  begin
    GameReleases.Release[t].FinanceData.Clear;
    GameReleases.Release[t].CopiesSold := 0;

  end;

end;

procedure TForm32.spSkinDateEdit1DateChange(Sender: TObject);
begin
  game_date := spSkinDateEdit1.Date;
  gamedate.Caption := DateToStr(game_date);
end;

end.
