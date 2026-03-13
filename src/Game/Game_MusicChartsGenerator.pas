unit Game_MusicChartsGenerator;

interface

uses Vcl.Dialogs, FileIOFunctions, System.SysUtils, System.Math, PredefinedReleases, GameStructures;

type
  chart_entry_data = record
    artist:         string;
    Release:        string;
    copiessold:     int64;
    lastweeksales:  int64;
    total_score:    integer;
    votes_up:       integer;
    votes_down:     integer;
    position:       integer;
    last_week:      integer;
    weeks_on_chart: integer;
    is_new:         boolean;
    recordlabel:    string;
  end;

type
  chart_data = record
    genre:          string;
    chartpositions: array of chart_entry_data;
    chartposcnt:    integer;
  end;

var
  charts:   array of ^chart_data;
  chartcnt: integer;
  sales:    array of integer;
  salescnt: integer;

procedure AddSalesEntry(Data: integer);
procedure InitSales;
procedure BubbleSort(var A: array of integer);
procedure AddNewChart(genre: string);
procedure UpdateChartEntry(chartindex: integer; artist: string;
  Release: string; copiessold: integer; reclabel: string; votesup: integer;
  votesdown: integer; incrementweeks: boolean; saleslastweek: int64);
procedure ChartEntryBubbleSort(var A: array of chart_entry_data);
function getChartIndex(genre: string): integer;
procedure ClearChart(ind: integer);
procedure SetPositionsAfterSort(var a: array of chart_entry_data);
procedure SaveCharts(filename: string);
function GetReleaseSalesFromWeek(date: string; rel: IXMLReleaseType): int64;
function GetChartEntryDataIndex(chartindex: integer; artist: string;
  Release: string): integer;
procedure DeleteChartPosition(chartindex: integer; posindex: integer);

implementation

uses Xml.XMLIntf;

procedure DeleteChartPosition(chartindex: integer; posindex: integer);
var
  i: integer;
begin
  if posindex = charts[chartindex].chartposcnt - 1 then
  begin
    charts[chartindex].chartposcnt := charts[chartindex].chartposcnt - 1;
    exit;

  end;
  setlength(charts[chartindex].chartpositions, charts[chartindex].chartposcnt + 1);
  for i := posindex to charts[chartindex].chartposcnt - 1 do
    charts[chartindex].chartpositions[i] := charts[chartindex].chartpositions[i + 1];

  charts[chartindex].chartposcnt := charts[chartindex].chartposcnt - 1;

end;


function GetReleaseSalesFromWeek(date: string; rel: IXMLReleaseType): int64;
var
  j, t: integer;

begin
  Result := 0;
  for t := 0 to rel.FinanceData.Count - 1 do
  begin
    if rel.financedata.Sales[t].Date = date then
    begin
      for j := 0 to rel.financedata.Sales[t].Count - 1 do
      begin
        Inc(Result, rel.financedata.sales[t].CountryData[j].amount);
      end;

    end;

  end;

end;


procedure SaveCharts(filename: string);
var
  s, t: integer;
  c: file;
begin
  assignfile(c, filename);
  rewrite(c, 1);
  WriteStringNoLength(c, 'ElektroMania CHARTS Data');
  blockwrite(c, chartcnt, 4);
  for s := 0 to chartcnt - 1 do
  begin
    WriteString(c, charts[s].genre);
    BlockWrite(c, charts[s].chartposcnt, 4);
    for t := 0 to charts[s].chartposcnt - 1 do
    begin
      WriteString(c, charts[s].chartpositions[t].artist);
      WriteString(c, charts[s].chartpositions[t].Release);
      WriteString(c, charts[s].chartpositions[t].recordlabel);
      blockwrite(c, charts[s].chartpositions[t].copiessold, sizeof(int64));
      blockwrite(c, charts[s].chartpositions[t].position, 4);
      blockwrite(c, charts[s].chartpositions[t].total_score, 4);
      blockwrite(c, charts[s].chartpositions[t].votes_up, 4);
      blockwrite(c, charts[s].chartpositions[t].votes_down, 4);
      blockwrite(c, charts[s].chartpositions[t].last_week, 4);
      blockwrite(c, charts[s].chartpositions[t].is_new, 1);
    end;

  end;

  closefile(c);
end;


function getChartIndex(genre: string): integer;
var
  t: integer;
begin
  Result := -1;
  for t := 0 to chartcnt - 1 do
  begin
    if charts[t].genre = genre then
    begin
      Result := t;
      exit;
    end;
  end;
end;

procedure ClearChart(ind: integer);
begin
  charts[ind].chartposcnt := 0;
end;

function GetChartEntryDataIndex(chartindex: integer; artist: string;
  Release: string): integer;
var
  t: integer;
begin
  Result := -1;
  for t := 0 to charts[chartindex].chartposcnt - 1 do
  begin
    if (charts[chartindex].chartpositions[t].artist = artist) and
      (charts[chartindex].chartpositions[t].Release = Release) then
    begin
      Result := t;
      exit;
    end;
  end;
end;

procedure UpdateChartEntry(chartindex: integer; artist: string;
  Release: string; copiessold: integer; reclabel: string; votesup: integer;
  votesdown: integer; incrementweeks: boolean; saleslastweek: int64);
var
  position: integer;
  newentry: boolean;
  lastweek: integer;
begin

  if GetChartEntryDataIndex(chartindex, artist, Release) = -1 then
  begin
    position := charts[chartindex].chartposcnt;
    newentry := True;
  end else
  begin
    newentry := False;
    position := GetChartEntryDataIndex(chartindex, artist, Release);
  end;



  if newentry = True then
  begin
    setlength(charts[chartindex].chartpositions, charts[chartindex].chartposcnt + 1);

  end;

  charts[chartindex].chartpositions[position].copiessold :=
    copiessold;
  charts[chartindex].chartpositions[position].artist  := artist;
  charts[chartindex].chartpositions[position].Release := Release;
  charts[chartindex].chartpositions[position].recordlabel := reclabel;
  // entry level score
  if charts[chartindex].chartpositions[position].total_score = 0 then
  begin
    charts[chartindex].chartpositions[position].total_score :=
      charts[chartindex].chartpositions[position].copiessold div 100;
  end;

  if newentry = True then
  begin
    charts[chartindex].chartpositions[position].votes_up := 0;
    charts[chartindex].chartpositions[position].votes_down := 0;
  end else
  begin

    charts[chartindex].chartpositions[position].total_score :=
      (charts[chartindex].chartpositions[position].copiessold div 100);


    charts[chartindex].chartpositions[position].votes_up := votesup;
    charts[chartindex].chartpositions[position].votes_down := votesdown;

    if charts[chartindex].chartpositions[position].votes_up <
      charts[chartindex].chartpositions[position].votes_down then
    begin
      if charts[chartindex].chartpositions[position].total_score > 100 then
      begin
        charts[chartindex].chartpositions[position].total_score :=
          charts[chartindex].chartpositions[position].total_score -
          charts[chartindex].chartpositions[position].votes_down;
      end;

    end else
    if charts[chartindex].chartpositions[position].votes_up >
      charts[chartindex].chartpositions[position].votes_down then
      charts[chartindex].chartpositions[position].total_score :=
        charts[chartindex].chartpositions[position].total_score +
        (charts[chartindex].chartpositions[position].votes_up -
        charts[chartindex].chartpositions[position].votes_down);

    if charts[chartindex].chartpositions[position].total_score < 0 then
      charts[chartindex].chartpositions[position].total_score := 0;
  end;



  if newentry = True then
    charts[chartindex].chartpositions[position].weeks_on_chart := 0
  else
  begin
    if incrementweeks = True then
      Inc(charts[chartindex].chartpositions[position].weeks_on_chart, 1);
  end;

  // charts[chartindex].chartpositions[position].position := -1;
  if newentry = False then
  begin

    lastweek := charts[chartindex].chartpositions[position].position;
    charts[chartindex].chartpositions[position].last_week := lastweek;

  end else
    charts[chartindex].chartpositions[position].last_week := -1;
  if newentry = True then
    charts[chartindex].chartpositions[position].is_new := True
  else
    charts[chartindex].chartpositions[position].is_new := False;

  charts[chartindex].chartpositions[position].lastweeksales := saleslastweek;

  if newentry = True then
    Inc(charts[chartindex].chartposcnt);
end;

procedure AddNewChart(genre: string);
begin
  setlength(charts, chartcnt + 1);
  new(charts[chartcnt]);
  charts[chartcnt].genre := genre;
  charts[chartcnt].chartposcnt := 0;
  Inc(chartcnt);
end;


procedure AddSalesEntry(Data: integer);
begin
  setlength(sales, salescnt + 1);
  sales[salescnt] := Data;
  Inc(salescnt);
end;

procedure InitSales;
begin
  salescnt := 0;
end;

procedure SetPositionsAfterSort(var a: array of chart_entry_data);
var
  i: integer;
begin
  for I := 0 to high(a) do
  begin
    a[i].position := i;
  end;

end;

procedure ChartEntryBubbleSort(var A: array of chart_entry_data);
var
  I, J: integer;
  T: Chart_entry_data;
begin
  for I := High(A) downto Low(A) do
    for J := Low(A) to High(A) - 1 do
      if (A[J].copiessold < A[J + 1].copiessold) then
      begin
        //   VisualSwap(A[J], A[J + 1], J, J + 1);
        T := A[J];
        A[J] := A[J + 1];
        A[J + 1] := T;
        //   if Terminated then Exit;
      end;
  SetPositionsAfterSort(a);
end;

procedure BubbleSort(var A: array of integer);
var
  I, J, T: integer;
begin
  for I := High(A) downto Low(A) do
    for J := Low(A) to High(A) - 1 do
      if A[J] < A[J + 1] then
      begin
        //   VisualSwap(A[J], A[J + 1], J, J + 1);
        T := A[J];
        A[J] := A[J + 1];
        A[J + 1] := T;
        //   if Terminated then Exit;
      end;
end;

begin

  chartcnt := 0;
end.
