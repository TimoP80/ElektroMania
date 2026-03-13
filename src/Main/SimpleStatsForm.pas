unit SimpleStatsForm;

(*
  Simple Statistics Form - Displays game data statistics
  This form shows loaded XML data in a simple, readable format.
*)

interface

uses
  Winapi.Windows, System.SysUtils, System.Classes, System.Math, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.StdCtrls, Vcl.ExtCtrls, SimpleXMLLoader;

type
  TStatsForm = class(TForm)
    PanelTop: TPanel;
    LabelTitle: TLabel;
    MemoStats: TMemo;
    ListBoxReleases: TListBox;
    LabelReleases: TLabel;
    LabelDetails: TLabel;
    MemoDetails: TMemo;
    ButtonClose: TButton;
    procedure FormCreate(Sender: TObject);
    procedure ListBoxReleasesClick(Sender: TObject);
    procedure ButtonCloseClick(Sender: TObject);
  private
    FLabelData: TSimpleLabelData;
  public
    procedure LoadLabelData(const LabelData: TSimpleLabelData);
  end;

var
  StatsForm: TStatsForm;

implementation

{$R *.dfm}

procedure TStatsForm.FormCreate(Sender: TObject);
begin
  // Set up form
  Caption := 'ElektroMania - Game Data Statistics';
  Width := 900;
  Height := 700;
  Position := poScreenCenter;
  Color := clBtnFace;

  // Set up top panel
  PanelTop.Align := alTop;
  PanelTop.Height := 60;
  PanelTop.Color := clNavy;
  PanelTop.BevelOuter := bvNone;

  // Set up title label
  LabelTitle.Parent := PanelTop;
  LabelTitle.Align := alClient;
  LabelTitle.Alignment := taCenter;
  LabelTitle.Font.Size := 16;
  LabelTitle.Font.Color := clWhite;
  LabelTitle.Font.Style := [fsBold];
  LabelTitle.Caption := 'ElektroMania - Game Data Statistics';
  LabelTitle.Layout := tlCenter;

  // Set up statistics memo
  MemoStats.Parent := Self;
  MemoStats.Left := 10;
  MemoStats.Top := 70;
  MemoStats.Width := 300;
  MemoStats.Height := 200;
  MemoStats.ReadOnly := True;
  MemoStats.ScrollBars := ssVertical;
  MemoStats.Font.Name := 'Courier New';
  MemoStats.Font.Size := 9;

  // Set up releases label
  LabelReleases.Parent := Self;
  LabelReleases.Left := 10;
  LabelReleases.Top := 280;
  LabelReleases.Caption := 'Releases:';
  LabelReleases.Font.Style := [fsBold];

  // Set up releases listbox
  ListBoxReleases.Parent := Self;
  ListBoxReleases.Left := 10;
  ListBoxReleases.Top := 300;
  ListBoxReleases.Width := 300;
  ListBoxReleases.Height := 300;
  ListBoxReleases.OnClick := ListBoxReleasesClick;

  // Set up details label
  LabelDetails.Parent := Self;
  LabelDetails.Left := 320;
  LabelDetails.Top := 70;
  LabelDetails.Caption := 'Release Details:';
  LabelDetails.Font.Style := [fsBold];

  // Set up details memo
  MemoDetails.Parent := Self;
  MemoDetails.Left := 320;
  MemoDetails.Top := 90;
  MemoDetails.Width := 550;
  MemoDetails.Height := 510;
  MemoDetails.ReadOnly := True;
  MemoDetails.ScrollBars := ssBoth;
  MemoDetails.Font.Name := 'Courier New';
  MemoDetails.Font.Size := 9;
  MemoDetails.WordWrap := False;

  // Set up close button
  ButtonClose.Parent := Self;
  ButtonClose.Left := 10;
  ButtonClose.Top := 610;
  ButtonClose.Width := 100;
  ButtonClose.Height := 30;
  ButtonClose.Caption := 'Close';
  ButtonClose.OnClick := ButtonCloseClick;
end;

procedure TStatsForm.LoadLabelData(const LabelData: TSimpleLabelData);
var
  Stats: TStringList;
  i: Integer;
begin
  FLabelData := LabelData;

  // Display statistics
  Stats := TStringList.Create;
  try
    GetLabelStatistics(LabelData, Stats);
    MemoStats.Lines.Assign(Stats);
  finally
    Stats.Free;
  end;

  // Populate releases list
  ListBoxReleases.Clear;
  for i := 0 to High(LabelData.Releases) do
  begin
    ListBoxReleases.Items.Add(
      Format('%d. %s - %s',
        [i + 1,
         LabelData.Releases[i].Artists,
         LabelData.Releases[i].Title]));
  end;

  // Select first release if available
  if ListBoxReleases.Count > 0 then
  begin
    ListBoxReleases.ItemIndex := 0;
    ListBoxReleasesClick(nil);
  end;
end;

procedure TStatsForm.ListBoxReleasesClick(Sender: TObject);
var
  Idx: Integer;
  Release: TSimpleRelease;
  i: Integer;
  Details: TStringList;
begin
  Idx := ListBoxReleases.ItemIndex;
  if (Idx < 0) or (Idx > High(FLabelData.Releases)) then
    Exit;

  Release := FLabelData.Releases[Idx];

  Details := TStringList.Create;
  try
    Details.Add('=== Release Details ===');
    Details.Add('');
    Details.Add('ID: ' + Release.ID);
    Details.Add('Title: ' + Release.Title);
    Details.Add('Artists: ' + Release.Artists);
    Details.Add('Country: ' + Release.Country);
    Details.Add('Released: ' + Release.Released);
    Details.Add('Genres: ' + Release.Genres);
    Details.Add('Styles: ' + Release.Styles);
    Details.Add('Track Count: ' + IntToStr(Release.TrackCount));
    Details.Add('');
    Details.Add('=== Tracklist (First 10) ===');
    Details.Add('');

    for i := 0 to Min(9, High(Release.Tracks)) do
    begin
      Details.Add(Format('%s. %s - %s [%s]',
        [Release.Tracks[i].Position,
         Release.Tracks[i].Artist,
         Release.Tracks[i].Title,
         Release.Tracks[i].Duration]));
    end;

    if Release.TrackCount > 10 then
      Details.Add(Format('... and %d more tracks', [Release.TrackCount - 10]));

    MemoDetails.Lines.Assign(Details);
  finally
    Details.Free;
  end;
end;

procedure TStatsForm.ButtonCloseClick(Sender: TObject);
begin
  Close;
end;

end.

