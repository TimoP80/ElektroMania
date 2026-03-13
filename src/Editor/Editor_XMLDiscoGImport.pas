unit Editor_XMLDiscoGImport;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms,
  Vcl.Dialogs, Vcl.StdCtrls, XMLExportData, Vcl.CheckLst;

type
  TDiscoGImport = class(TForm)
    Label1: TLabel;
    CheckListBox1: TCheckListBox;
    Label2: TLabel;
    Memo1: TMemo;
    Button1: TButton;
    Button2: TButton;
    procedure CheckListBox1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DiscoGImport: TDiscoGImport;
 function DGGetArtistName(artists: IXMLartistinfoList): string;
 function DGGetReleaseFormat(format: IXMLFormatInfoList): string;

implementation
uses DataEditor, MainForm;

{$R *.dfm}

function DGGetReleaseFormat(format: IXMLFormatInfoList): string;
var
  x, z, y: integer;
begin
  Result := '';
  for y := 0 to format.Count - 1 do
  begin
    if format.Format[y].Qty > 1 then
      Result := Result + IntToStr(format.Format[y].Qty) + 'x' + format.Format[y].Name
    else
      Result := Result + format.Format[y].Name;

    if format.Format[y].Count > 0 then
    begin
      Result := Result + ', ';
      for z := 0 to format.Format[y].Count - 1 do
      begin

        for x := 0 to format.Format[y].Descriptions[z].Count - 1 do
        begin

          Result := Result + format.format[y].Descriptions[z].Description[x];
          if x < format.format[y].Descriptions[z].Count - 1 then
            Result := Result + ', ';
        end;

      end;

    end;

  end;
end;

function DGGetArtistName(artists: IXMLartistinfoList): string;
var
  t: integer;
begin
  Result := '';
  for t := 0 to artists.Count - 1 do
  begin
    if artists.Artist[t].Anv <> '' then

      Result := Result + artists.Artist[t].Anv
    else
      Result := Result + artists.Artist[t].Name;

    if (artists.Artist[t].join = '') and (t < artists.Count - 1) then
      Result := Result + ',';

    if artists.Artist[t].join <> '' then
      Result := Result + ' ' + artists.Artist[t].Join;

    if t < artists.Count - 1 then
      Result := Result + ' ';

  end;

end;

function ListGenres(genres: IXMLStyleList): string;
var
  t: integer;
begin
  Result := '';
  for t := 0 to genres.Count - 1 do
  begin
    Result := Result + genres.Style[t];
    if t < genres.Count - 1 then
      Result := Result + ', ';
  end;

end;
function StripHTML(S: string): string;
var
  TagBegin, TagEnd, TagLength: integer;
begin
  TagBegin := Pos('<', S);      // search position of first <

  while (TagBegin > 0) do
  begin  // while there is a < in S
    TagEnd := Pos('>', S);              // find the matching >
    TagLength := TagEnd - TagBegin + 1;
    Delete(S, TagBegin, TagLength);     // delete the tag
    TagBegin := Pos('<', S);            // search for next <
  end;

  Result := S;                   // give the result
end;

function GenerateNFO(rel: IXMLReleaseDetails): string;
var
  x: integer;
  title: string;
  temp: TStrings;
begin
  temp := TStringList.Create;

  temp.add('Artist:       ' + DGgetartistname(rel.Artists));
  temp.add('Title:        ' + rel.Title);
  temp.add('Record Label: ' + rel.Labels.Label_[0].Name);
  temp.add('Cat. No:      ' + rel.Labels.Label_[0].Catno);
  if rel.formats.Count > 0 then
  begin
    temp.add('Format:       ' + DGGetReleaseFormat(rel.formats));
  end;

  temp.add('Genre:        ' + listgenres(rel.Styles));
  temp.add('Country:      ' + rel.Country);
  temp.add('Release Date: ' + rel.Released);
  temp.add('');
  temp.add('Release Notes: ');
  temp.add('');
  if rel.notes = '' then
    temp.add('n/a')
  else
    temp.add(striphtml(stringreplace(rel.Notes, #10, #13#10, [rfReplaceAll])));
  temp.add('');
  temp.add('Tracklist:');
  temp.add('');

  for x := 0 to rel.Tracklist.Count - 1 do
  begin

    if rel.Tracklist.Track[x].Position = '' then
    begin
      title := rel.Tracklist.Track[x].Title;
      temp.add(title);
    end else
    begin
      if rel.Tracklist.Track[x].Artists.Count > 0 then
        title := DGGetArtistName(rel.Tracklist.Track[x].Artists) +
          ' - ' + rel.Tracklist.Track[x].Title
      else
        title := rel.Tracklist.Track[x].Title;
      if rel.Tracklist.Track[x].Duration <> '' then
        temp.add(rel.Tracklist.Track[x].Position + '. ' +
          title + ' (' + rel.Tracklist.Track[x].Duration + ')')
      else

        temp.add(rel.Tracklist.Track[x].Position + '. ' + title);
    end;
  end;
  Result := temp.Text;
end;


procedure TDiscoGImport.CheckListBox1Click(Sender: TObject);
begin
Memo1.Lines.Text := GenerateNFO(XMLExporter.Release.Items[CheckListBox1.ItemIndex]);
end;

end.
