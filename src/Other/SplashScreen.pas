unit SplashScreen;

interface

uses

  System.Masks, Windows, GameStructures, Messages, SysUtils, Variants, Classes,
Engine_filesystemfunctions,vfsengine, predefinedreleases, VCL.Graphics, VCL.Controls, VCL.Forms,
engine_gameworldsimulator,  VCL.Dialogs, VCL.ExtCtrls, Vcl.StdCtrls;

type
  TEM_Splash = class(TForm)
    Image1:       TImage;
    spSkinLabel1: TLabel;
    Timer1:       TTimer;
    outputlines: TLabel;
    statspanel: TPanel;
    spSkinLabel2: TLabel;
    spSkinLabel3: TLabel;
    spSkinLabel6: TLabel;
    releases: TLabel;
    reclabels: TLabel;
    Timer2:       TTimer;
    spSkinLabel4: TLabel;
    thelastrelease: TLabel;
    procedure FormCreate(Sender: TObject);
    procedure Timer1Timer(Sender: TObject);
    procedure Timer2Timer(Sender: TObject);
  private
    { Private declarations }
  public
    procedure LogMessage(Data: string);
    procedure UpdateCaption(str: string);
procedure DisplayNewWorldInitSplash;
procedure DisplayNewSplash;
    procedure DisplayNewSplashByFilename(str: string);
    procedure SetWaitSplash;
    procedure SetBootSplash;
    procedure SplashMsg(str: string);
    procedure InitializeSkindata;
    { Public declarations }
  end;

var
  EM_Splash: TEM_Splash;
  pattern:   string;
  GlobalGFX: vfs_header_rec;
implementation

uses mainform;

procedure TEM_Splash.SetBootSplash;
begin
  spSkinLabel1.Width := 697;
  spSkinLabel1.Alignment := taCenter;
end;

procedure TEM_Splash.SetWaitSplash;
begin
  spSkinLabel1.Width := 489;
  spSkinLabel1.Alignment := taLeftJustify;
end;

procedure TEM_Splash.InitializeSkindata;
begin

end;

procedure TEM_Splash.LogMessage(Data: string);
begin
  debug(Data);
end;

procedure TEM_Splash.UpdateCaption(str: string);
begin
  spSkinLabel1.Caption := str;
end;


{$R *.dfm}

procedure TEM_Splash.SplashMsg(str: string);
begin
  outputlines.Caption := str;
end;


procedure TEM_Splash.DisplayNewSplashByFilename(str: string);
var
    files: TStrings;
  resultingfile: string;
  i, cnt: integer;
  ind: integer;
begin
  files := TStringList.Create;
  for I := 0 to GlobalGFX.numfiles - 1 do
  begin
  //  debug('globalgfx file: '+globalgfx.files[i].filename+' LOOOK FOR '+str);
    if (MatchesMask(string(globalgfx.files[i].filename),
      'GFX\Misc\'+str+'*.jpg'))
      or (extractfilename(globalgfx.files[i].filename) = str) then
    begin
      files.Add(globalgfx.files[i].filename);
    end;

  end;

  ind := random(files.Count);
  resultingfile := files[ind];


 // resultingfile := 'GFX\Misc\'+str;

  debug('chose splash screen ' + str);
  LoadImageFromVFS(resultingfile, image1.Picture);
  outputlines.Refresh;
end;

procedure TEM_Splash.DisplayNewWorldInitSplash;
var
  files: TStrings;
  resultingfile: string;
  i, cnt: integer;
  ind: integer;
begin
  files := TStringList.Create;
  for I := 0 to GlobalGFX.numfiles - 1 do
  begin

    if MatchesMask(string(globalgfx.files[i].filename),
      'GFX\Misc\WorldInit*.jpg') then
    begin
      files.Add(globalgfx.files[i].filename);
    end;

  end;
  ind := random(files.Count);
  resultingfile := files[ind];

  debug('chose splash screen ' + resultingfile + ' (' + IntToStr(ind) +
    ' / ' + IntToStr(files.Count) + ')');
  LoadImageFromVFS(resultingfile, image1.Picture);
  outputlines.Refresh;
end;


procedure TEM_Splash.DisplayNewSplash;
var
  files: TStrings;
  resultingfile: string;
  i, cnt: integer;
  ind: integer;
begin
  files := TStringList.Create;
  for I := 0 to GlobalGFX.numfiles - 1 do
  begin
if MatchesMask(string(globalgfx.files[i].filename),
  'GFX\Misc\ElektroManiaSplash*.jpg') then
begin
  files.Add(globalgfx.files[i].filename);
end;

  end;
  debug('DisplayNewSplash: Found   ' + IntToStr(files.Count) + ' splash screen images.');
  if files.Count > 0 then
  begin
    ind := random(files.Count);
    resultingfile := files[ind];

    debug('chose splash screen ' + resultingfile + ' (' + IntToStr(ind) +
      ' / ' + IntToStr(files.Count) + ')');
    LoadImageFromVFS(resultingfile, image1.Picture);
    outputlines.Refresh;
  end
  else
  begin
    debug('DisplayNewSplash: No splash screen images found. Cannot display splash screen.');
  end;
end;

procedure TEM_Splash.FormCreate(Sender: TObject);
begin
  debug('TEM_Splash.FormCreate called.');
  randomize;

end;

procedure TEM_Splash.Timer1Timer(Sender: TObject);
begin
debug('Timer triggered');
  timer1.Interval := 5000 + random(15000);
  DisplayNewSplashByFilename(pattern);
  statspanel.Refresh;
  application.processmessages;
end;

procedure TEM_Splash.Timer2Timer(Sender: TObject);
begin
 // reclabels.Caption := IntToStr(gamerecordlabels.Count);
 // artists.Caption  := IntToStr(gameartists.Count);
 // releases.Caption := IntToStr(gamereleases.Count);
//  if lastrelease=nil then
//     thelastrelease.caption:='None'
//  else  thelastrelease.Caption := getreleasetitle(lastrelease, gamerecordlabels);
end;

end.
