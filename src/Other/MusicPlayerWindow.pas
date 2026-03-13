
unit MusicPlayerWindow;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  bass_fx, GameStructures, dynamic_bass, soundlib, Dialogs, SkinExCtrls,
  SkinCtrls, StdCtrls,
  netradiocfg, SkinData,
  ExtCtrls, ComCtrls, Mask, SkinBoxCtrls;

type
  TForm31 = class(TForm)
    spSkinStdLabel1: TspSkinStdLabel;
    spSkinStdLabel2: TspSkinStdLabel;
    mustitle:      TspSkinLabel;
    musartist:     TspSkinLabel;
    curtime:       TspSkinLabel;
    spSkinStdLabel3: TspSkinStdLabel;
    length:        TspSkinLabel;
    spSkinStdLabel4: TspSkinStdLabel;
    Timer1:        TTimer;
    spSkinSlider1: TspSkinSlider;
    spSkinButton1: TspSkinButton;
    spSkinListView1: TspSkinListView;
    spSkinScrollBar1: TspSkinScrollBar;
    spSkinStdLabel5: TspSkinStdLabel;
    filepath:      TspSkinLabel;
    spSkinStdLabel6: TspSkinStdLabel;
    album:         TspSkinLabel;
    spSkinStdLabel7: TspSkinStdLabel;
    filenamelabel: TspSkinLabel;
    spSkinButton2: TspSkinButton;
    spSkinStdLabel8: TspSkinStdLabel;
    fileformat:    TspSkinLabel;
    bpmlabel:      TspSkinStdLabel;
    bpm:           TspSkinLabel;
    detectlabel:   TspSkinStdLabel;
    spSkinStdLabel11: TspSkinStdLabel;
    volume:        TspSkinTrackEdit;
    VUTimer:       TTimer;
    spSkinStdLabel12: TspSkinStdLabel;
    spSkinStdLabel13: TspSkinStdLabel;
    leftch:        TspSkinGauge;
    rightch:       TspSkinGauge;
    detectgauge:   TspSkinGauge;
    spSkinButton4: TspSkinButton;
    radioslist:    TspSkinComboBox;
    procedure Timer1Timer(Sender: TObject);
    procedure spSkinSlider1Click(Sender: TObject);
    procedure spSkinButton1Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure spSkinListView1Click(Sender: TObject);
    procedure spSkinButton2Click(Sender: TObject);
    procedure volumeChange(Sender: TObject);
    procedure VUTimerTimer(Sender: TObject);
    procedure spSkinButton3Click(Sender: TObject);
    procedure spSkinSlider1MouseUp(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: integer);
    procedure spSkinSlider1MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: integer);
    procedure spSkinButton4Click(Sender: TObject);
    procedure radioslistClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

const
  STATE_EXPANDED   = 1;
  STATE_CONTRACTED = 2;

var
  Form31:        TForm31;
  volumeclicked: boolean;
  mousisdown:    boolean;
  state:         integer;
  orgBPM:        FLOAT;
  strdata:       string;
  Data:          PChar;
  radiostreamingmode: boolean;

type
  fftdata = array[1..512] of single;

procedure UpdateTrackList;
procedure DecodingBPM(newStream: boolean; startSec, endSec: double);
procedure GetBPM_Callback(handle: DWORD; bpm: FLOAT; user: DWORD); stdcall;
procedure MetaUpdate;
procedure MetaSync(handle: HSYNC; channel, Data, user: DWORD); stdcall;

implementation

uses MainForm, Math;

{$R *.dfm}

procedure MetaUpdate;
var
  p: integer;
  meta: PWideChar;
begin


end;

procedure MetaSync(handle: HSYNC; channel, Data, user: DWORD); stdcall;
begin
  MetaUpdate;

end;

function GetNewBPM(hBPM: DWORD): FLOAT;
begin
  Result := BASS_FX_BPM_Translate(hBPM, BASS_FX_TempoGetRateRatio(bpmstream) *
    100, BASS_FX_BPM_TRAN_PERCENT2);

  // or you could do it this way too :)
  // Result := orgBPM * BASS_FX_TempoGetRateRatio(chan);
end;


procedure GetBPM_Callback(handle: DWORD; bpm: FLOAT; user: DWORD); stdcall;
var
  tmp: DWORD;
begin
  // don't bother to update the BPM view if it's zero
  if (bpm > 0) then
  begin
    tmp := handle;
    form31.bpm.Caption := format('%0.2f', [GetNewBPM(tmp)]);
  end else
    form31.bpm.Caption := 'N/A';
end;

procedure GetBPM_Process(chan: DWORD; percent: FLOAT); stdcall;
begin
  // update the progress bar
  form31.detectgauge.Value := round(percent);
end;

procedure DecodingBPM(newStream: boolean; startSec, endSec: double);
var
  errorstr: string;
begin
 

end;

procedure TForm31.Timer1Timer(Sender: TObject);
var
  errorstr: string;
  level: FLOAT;
  bytes: dword;
  secs:  integer;
begin
  if musicenabled = False then
  begin
    Form31.curtime.Caption := '';
    form31.length.Caption := '';
    form31.musartist.Caption := 'NO ARTIST';
    form31.mustitle.Caption := 'MUSIC DISABLED';
    filenamelabel.Caption := '';
    form31.filepath.Caption := '';
    form31.album.Caption := '';
    form31.Caption := 'Track Info - Music disabled';
  end else
  begin
    form31.Caption := 'Track Info - [' + artist + ' - ' + title + ']';
    if BASS_ChannelIsActive(musicstream) = BASS_ACTIVE_STOPPED then
    begin
      if radiostreamingmode=false then
      begin
        QueueMusic;
        Decodingbpm(False, 0, 120);
      end;

    end;

    if BASS_ChannelIsActive(musicstream) = BASS_ACTIVE_PLAYING then
    begin
      form31.spSkinSlider1.MaxValue := BASS_ChannelGetLength(musicstream, BASS_POS_BYTE);
      if radiostreamingmode = False then
      begin
        if mousisdown = False then
          form31.spSkinSlider1.Value :=
            BASS_ChannelGetPosition(musicstream, BASS_POS_BYTE);
        secs := trunc(BASS_ChannelBytes2Seconds(musicstream, BASS_ChannelGetPosition(
          musicstream, BASS_POS_BYTE)));
        bytes := BASS_StreamGetFilePosition(musicstream, BASS_POS_BYTE);

        Form31.curtime.Caption :=
          format('%0.2d:%0.2d (%0d bytes)', [secs div 60, secs mod 60, bytes]);
        form31.length.Caption  :=
          format('%0.2d:%0.2d', [duration div 60, duration mod 60]);
          form31.spSkinSlider1.Enabled:=true;
          form31.spSkinSlider1.Visible:=true;

      end else
      begin
        secs  := trunc(BASS_ChannelBytes2Seconds(musicstream, BASS_ChannelGetPosition(
          musicstream, BASS_POS_BYTE)));
        bytes := BASS_StreamGetFilePosition(musicstream, BASS_POS_BYTE);

        Form31.curtime.Caption :=
          format('%0.2d:%0.2d (%0d bytes)', [secs div 60, secs mod 60, bytes]);
        form31.length.Caption  :=
          format('[N/A]', []);
          form31.spSkinSlider1.Enabled:=false;
          form31.spSkinSlider1.Visible:=false;
      end;
      form31.fileformat.Caption := trackformat;
      form31.musartist.Caption := artist;
      form31.mustitle.Caption := title;
      if pos('http://', cursngfilename) = 0 then
        filenamelabel.Caption := extractfilename(cursngfilename)
      else
        filenamelabel.Caption := cursngfilename;
      form31.filepath.Caption := displayedsoundpath;
      form31.album.Caption := soundlib.album;
    end;
  end;

end;

procedure TForm31.spSkinSlider1Click(Sender: TObject);
var
  pos:  integer;
  secs: integer;
  bytes: dword;
begin
  secs  := trunc(BASS_ChannelBytes2Seconds(musicstream, spskinslider1.Value));
  bytes := BASS_StreamGetFilePosition(musicstream, BASS_POS_BYTE);

  Form31.curtime.Caption :=
    format('%0.2d:%0.2d (%0d bytes)', [secs div 60, secs mod 60, bytes]);
  form31.length.Caption  :=
    format('%0.2d:%0.2d', [duration div 60, duration mod 60]);
end;

procedure UpdateTrackList;
var
  item: TListItem;
  t: integer;
begin
 
end;


procedure TForm31.spSkinButton1Click(Sender: TObject);
var
  t: integer;
begin
  // height normal 208

  // height expanded 532

  if state = STATE_EXPANDED then
  begin
    t := 691;
    while t >= 366 do
    begin
      form31.Height := t;
      Dec(t, 8);
      application.ProcessMessages;
    end;
    form31.Height := 366;
    state := STATE_CONTRACTED;
    exit;
  end;


  if state = STATE_CONTRACTED then
  begin
    t := 366;
    while t <= 691 do
    begin
      form31.Height := t;
      Inc(t, 8);
      application.ProcessMessages;
    end;
    form31.Height := 691;
    state := STATE_EXPANDED;
  end;
end;

procedure TForm31.FormCreate(Sender: TObject);
var
  t: integer;
begin


  state := STATE_CONTRACTED;
end;

procedure TForm31.spSkinListView1Click(Sender: TObject);
begin
  if spskinlistview1.selected <> nil then
  begin
    BASS_ChannelStop(musicstream);
    PlayMusic(playlistdata[spskinlistview1.Selected.index].filename,
      spSkinListView1.Selected.index);
    Decodingbpm(False, 0, 120);
    radiostreamingmode := false;

  end;

end;

procedure TForm31.spSkinButton2Click(Sender: TObject);
begin
  BASS_ChannelStop(musicstream);
  queuemusic;
  Decodingbpm(False, 0, 120);
  radiostreamingmode := False;

end;

procedure TForm31.volumeChange(Sender: TObject);
var
  val: FLOAT;
var
  level: FLOAT;
begin
  volumeclicked := True;
  val := volume.Value / 100;

  if BASS_ChannelSetAttribute(musicstream, BASS_ATTRIB_VOL, val) = False then
    ShowMessage('VITTU PASKA ERROR: ' + IntToStr(BASS_ErrorGetCode));

  volumeclicked := False;
  BASS_ChannelGetAttribute(musicstream, BASS_ATTRIB_VOL, level);

end;

procedure TForm31.VUTimerTimer(Sender: TObject);
var
  level, left, right: DWORD;
begin
  if BASS_channelisactive(musicstream) = BASS_ACTIVE_PLAYING then
  begin
    level := BASS_ChannelGetLevel(musicstream);
    left  := LOWORD(level);
    right := HIWORD(level);
    leftch.Value := left;
    application.ProcessMessages;
    rightch.Value := right;
  end;

end;

procedure TForm31.spSkinButton3Click(Sender: TObject);
begin
  (*if form1.spOpenSkinDialog1.Execute then
  begin
    spskindata1.ClearSkin;
    spskindata1.LoadFromCompressedFile(form1.spopenskindialog1.filename);
    spSkinData1.SkinIndex := 0;
  end; *)
end;

procedure TForm31.spSkinSlider1MouseUp(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: integer);
var
  pos: integer;
begin
  BASS_ChannelSetPosition(musicstream, spSkinSlider1.Value, BASS_POS_BYTE);
  pos := BASS_ChannelGetPosition(musicstream, bass_pos_byte);
  DecodingBPM(False, BASS_ChannelBytes2Seconds(musicstream, pos),
    BASS_ChannelBytes2Seconds(musicstream, pos) + 30);
  mousisdown := False;

end;

procedure TForm31.spSkinSlider1MouseDown(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: integer);

begin
  mousisdown := True;

end;

procedure TForm31.spSkinButton4Click(Sender: TObject);
begin
  if BASS_channelisactive(musicstream) = BASS_ACTIVE_PLAYING then
  begin
    //BASS_ChannelStop(musicstream);
    FadeMusicOut;
    BASS_ChannelStop(musicstream);
  end;

end;

procedure TForm31.radioslistClick(Sender: TObject);
var
  p: integer;
  meta: PChar;
begin
 (* if BASS_channelisactive(musicstream) = BASS_ACTIVE_PLAYING then
    BASS_ChannelStop(musicstream);
  artist := 'UNKNOWN';
  title  := 'UNKNOWN';
  //album := 'Streaming Internet Radio';
  trackformat := streamingradios[radioslist.ItemIndex].format;
  cursngfilename := streamingradios[radioslist.ItemIndex].url;
  musicstream := BASS_StreamCreateURL(PansiChar(streamingradios[radioslist.ItemIndex].url),
    0, 0, nil, nil);

  metaupdate;
  BASS_ChannelSetSync(musicstream, BASS_SYNC_META, 0, @MetaSync, 0);
  BASS_ChannelPlay(musicstream, False);
  soundlib.album := streamingradios[radioslist.ItemIndex].Name;

  if BASS_ErrorGetCode <> BASS_OK then
  begin

    ShowMessage('BASS ERROR: ' + IntToStr(bass_errorgetcode));
  end;
  radiostreamingmode := True; *)
end;

end.
