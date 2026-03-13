unit Game_LabelDiscography;

interface

uses
  gamestructures, artistpool_predefined, predefined_songs, recordlabels,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms,
  Vcl.Dialogs, SkinCtrls, Vcl.StdCtrls, SkinBoxCtrls;

type
  TForm42 = class(TForm)
    spSkinMemo1:        TspSkinMemo;
    spSkinScrollBar1:   TspSkinScrollBar;
    spSkinButton1:      TspSkinButton;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form42: TForm42;

procedure CreateDiscographyInfo(reclbl: IXMLRecordLabelType);

implementation

uses mainform;

procedure AddInfo(str: string);
begin
  form42.spSkinMemo1.Lines.Add(str);

end;

procedure CreateDiscographyInfo(reclbl: IXMLRecordLabelType);
var
  x, z, t: integer;
  thesong: IXMLSongtype;
begin
  form42.spSkinMemo1.Clear;
  addinfo('List of releases made by ' + reclbl.Name);
  addinfo('');
  for t := 0 to gamereleases.Count - 1 do
  begin
    if gamereleases.Release[t].RecordLabel = reclbl.Name then
    begin
      AddInfo(getreleasetitle(gamereleases.Release[t], gamerecordlabels, False));
      addinfo('');
      addinfo('Release date: ' + gamereleases.Release[t].ReleaseDate);
      addinfo('Format:       ' + gamereleases.Release[t].Format+ ' / '+gamereleases.Release[t].FormatSubtype);
      addinfo('');
      addinfo(ASCIIGetReleaseCredits(gamereleases.Release[t], gameartists));
      addinfo('');
      for z := 0 to gamereleases.Release[t].Tracklist.Count - 1 do
      begin
        if gamereleases.Release[t].Tracklist.Count > 1 then
        begin
          addinfo('Disc ' + IntToStr(z + 1));
          addinfo('');
        end;
        for x := 0 to gamereleases.Release[t].Tracklist.Disc[z].Count - 1 do
        begin
          thesong := GetSongFromRelease(gamereleases.Release[t],
            gamereleases.Release[t].Tracklist.Disc[z].Track[x], gamesongs);
          addinfo(IntToStr(x + 1) + '. ' + BuildTrackTitle(thesong) +
            ' (' + formatduration(thesong.Length) + ')');
        end;
        addinfo('');
      end;
      addinfo('================================================================');
      addinfo('');

    end;

  end;

end;

{$R *.dfm}

end.
