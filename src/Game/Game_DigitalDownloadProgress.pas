unit Game_DigitalDownloadProgress;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms,
  folderviewer, gamestructures, recordlabels, artistpool_predefined, predefinedreleases,
  Engine_GameWorldSimulator, predefined_songs, musicreleasetypes, Vcl.Dialogs,
  Vcl.ExtCtrls, SkinCtrls, Vcl.StdCtrls;

type
  TForm43 = class(TForm)
    spSkinStdLabel1: TspSkinStdLabel;
    downloadrel: TspSkinLabel;
    spSkinStdLabel2: TspSkinStdLabel;
    downloadfile: TspSkinLabel;
    spSkinStdLabel3: TspSkinStdLabel;
    downloaded: TspSkinStdLabel;
    overallprogress: TspSkinGauge;
    spSkinStdLabel5: TspSkinStdLabel;
    spSkinStdLabel6: TspSkinStdLabel;
    fileprogress: TspSkinGauge;
    Timer1: TTimer;
    spSkinStdLabel7: TspSkinStdLabel;
    filesize: TspSkinStdLabel;
    Timer2: TTimer;
    spSkinStdLabel4: TspSkinStdLabel;
    spd: TspSkinStdLabel;
    procedure Timer1Timer(Sender: TObject);
    procedure Timer2Timer(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  tempdigitracks:   tdigitrackarray;
  tempdigitrackcnt: integer;
  Form43:           TForm43;
  bitrate:          integer;
  cursong:          IXMLSongType;
  disc, track:      integer;
  secondspassed:    integer;
  dl_bytes:         int64;
  totalbytes:       int64;
  trkformat:        string;
  downloading:      boolean;
  curfilesize:      int64;
  release_to_download: IXMLReleaseType;
  netspeed: integer;
procedure StartDownloadProcess;

implementation

uses mainform;

procedure AddDigitrack(Name: string; size: int64);
begin
  SetLength(tempdigitracks, tempdigitrackcnt + 1);
  tempdigitracks[tempdigitrackcnt].filename := Name;
  tempdigitracks[tempdigitrackcnt].filesize := size;
  Inc(tempdigitrackcnt);
end;

procedure StartDownloadProcess;
var
  dlfilename: string;
  thebitrate: integer;
  filesizefloat: extended;
begin
  secondspassed := 0;
  disc  := 0;
  track := 0;
  totalbytes := 0;
  downloading := True;
  tempdigitrackcnt := 0;
  form43.downloadrel.Caption :=
    GetReleaseTitle(release_to_download, gamerecordlabels, False);
  cursong := getsongfromrelease(release_to_download,
    release_to_download.Tracklist.Disc[disc].Track[track], gamesongs);
  dl_Bytes := 0;
  if release_to_download.Tracklist.Count > 1 then
    dlfilename := format('%d-%0.2d. ', [disc+1, track+1]) + BuildTrackTitle(cursong) +
      '.' + trkformat
  else
    dlfilename := format('%0.2d. ', [track+1]) + BuildTrackTitle(cursong) +
      '.' + trkformat;
  form43.overallprogress.MaxValue := release_to_download.Tracklist.Disc[disc].Count - 1;
  curfilesize := CompressCBR(cursong.length, bitrate, trkformat,thebitrate);
  form43.downloadfile.Caption := dlfilename;
  AddDigiTrack(dlfilename, curfilesize);
  form43.fileprogress.MaxValue := curfilesize;
  form43.fileprogress.Value := 0;
  form43.overallprogress.Value := 0;
  debug('Filesize: '+inttostr(curfilesize));
  filesizefloat := curfilesize;
  form43.filesize.Caption := format('%d bytes', [curfilesize]);
  Form43.Timer1.Enabled := True;
  Form43.Timer2.Enabled := True;

end;

{$R *.dfm}

procedure TForm43.Timer1Timer(Sender: TObject);
var
  storedbitrate,  filechunksize: integer;
  filesizefloat: extended;
  dlfilename: string;
begin

  if secondspassed > 0 then
    spd.Caption := fmtfilesize(dl_bytes div secondspassed) + '/s';
  if (disc < release_to_download.Tracklist.Count) then
  begin
    form43.overallprogress.Value := track;
    if (track < release_to_download.Tracklist.Disc[disc].Count) then
    begin

      if form43.fileprogress.Value < curfilesize then
      begin
        filechunksize := (netspeed * (25 + random(160)));
        filechunksize := filechunksize div 8;
        downloaded.Caption := IntToStr(form43.fileprogress.Value) + ' bytes';
        form43.fileprogress.Value := form43.fileprogress.Value + filechunksize;
        Inc(totalbytes, filechunksize);
        Inc(dl_bytes, filechunksize);

      end else
      begin
        if (track + 1 < release_to_download.Tracklist.Disc[disc].Count) then
        begin
          Inc(track);
          cursong := getsongfromrelease(release_to_download,
            release_to_download.Tracklist.Disc[disc].Track[track], gamesongs);

          if release_to_download.Tracklist.Count > 1 then
            dlfilename := format('%d-%0.2d. ', [disc+1, track+1]) +
              BuildTrackTitle(cursong) + '.' + trkformat
          else
            dlfilename := format('%0.2d. ', [track+1]) + BuildTrackTitle(cursong) +
              '.' + trkformat;

          form43.downloadfile.Caption := dlfilename;
          form43.overallprogress.MaxValue :=
            release_to_download.Tracklist.Disc[disc].Count - 1;
          curfilesize := compresscbr(cursong.Length, bitrate, trkformat,storedbitrate);
          AddDigitrack(dlfilename, curfilesize);
          form43.fileprogress.MaxValue := curfilesize;
          form43.fileprogress.Value := 0;


          form43.filesize.Caption := format('%d bytes', [curfilesize]);
        end
        else
        begin
          debug('Release download complete, total amount downloaded: ' +
            fmtfilesize(totalbytes));
          debug('last Track: ' + IntToStr(track + 1) + ' / ' +
            IntToStr(release_to_download.Tracklist.Disc[disc].Count));
          downloading := False;
          form43.Timer1.Enabled := False;
          Form43.Timer2.Enabled := False;
        end;

      end;

    end;
  end;

end;

procedure TForm43.Timer2Timer(Sender: TObject);
begin
  Inc(secondspassed);

end;

end.
