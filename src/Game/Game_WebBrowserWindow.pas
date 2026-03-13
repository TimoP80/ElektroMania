unit Game_WebBrowserWindow;

interface

uses
  Engine_WebSiteSystem, Winapi.Windows, Winapi.Messages, System.SysUtils, SkinData,
  strutils_,  GameEngineConfig, System.Variants, System.Classes, Vcl.Graphics,
  ConfigScript, Vcl.Controls, Vcl.Forms,
  mshtml, Winapi.ActiveX, Vcl.Dialogs, Vcl.OleCtrls, SHDocVw, Vcl.StdCtrls, SkinCtrls, SkinMenus,
  GameStructures, Vcl.Mask,  SkinBoxCtrls, ImgList, Vcl.ExtCtrls,
  sppngimagelist, Vcl.Menus, ceflib, cefvcl, System.ImageList, DynamicSkinForm;

type
  TWebBrowserwnd = class(TForm)
    spSkinStdLabel1: TspSkinStdLabel;
    targetURL: TspSkinEdit;
    spSkinButton2: TspSkinButton;
    spSkinToolBar1: TspSkinToolBar;
    spSkinSpeedButton1: TspSkinSpeedButton;
    spSkinSpeedButton2: TspSkinSpeedButton;
    spSkinSpeedButton3: TspSkinSpeedButton;
    spPngImageList1: TspPngImageList;
    spSkinSpeedButton4: TspSkinSpeedButton;
    spSkinBevel1: TspSkinBevel;
    spSkinData1: TspSkinData;
    spCompressedStoredSkin1: TspCompressedStoredSkin;
    spSkinStatusBar1: TspSkinStatusBar;
    spSkinStatusPanel1: TspSkinStatusPanel;
    spSkinMainMenu1: TspSkinMainMenu;
    File1:  TMenuItem;
    Help1:  TMenuItem;
    About1: TMenuItem;
    Close1: TMenuItem;
    spSkinMainMenuBar1: TspSkinMainMenuBar;
    chrm1: TChromium;

    procedure spSkinButton2Click(Sender: TObject);
    procedure targetURLKeyPress(Sender: TObject; var Key: char);
    procedure spSkinSpeedButton1Click(Sender: TObject);
    procedure spSkinSpeedButton2Click(Sender: TObject);
    procedure spSkinSpeedButton3Click(Sender: TObject);
    procedure spSkinSpeedButton4Click(Sender: TObject);
    procedure WebBrowser21StatusTextChange(ASender: TObject;
      const Text: WideString);
    procedure WebBrowser1DownloadBegin(Sender: TObject);
    procedure WebBrowser1DownloadComplete(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure Close1Click(Sender: TObject);
    procedure chrm1StatusMessage(Sender: TObject;
      const browser: ICefBrowser; const value: ustring);
    procedure chrm1AddressChange(Sender: TObject;
      const browser: ICefBrowser; const frame: ICefFrame;
      const url: ustring);
    procedure chrm1ConsoleMessage(Sender: TObject;
      const browser: ICefBrowser; const message, source: ustring;
      line: Integer; out Result: Boolean);
    procedure chrm1ResourceRedirect(Sender: TObject;
      const browser: ICefBrowser; const frame: ICefFrame;
      const oldUrl: ustring; var newUrl: ustring);
    procedure chrm1TitleChange(Sender: TObject; const browser: ICefBrowser;
      const title: ustring);
  private
    FOleInPlaceActiveObject: IOleInPlaceActiveObject;
    { Private declarations }
  public
    procedure SetSkinData(skin: TspSkinData);
    { Public declarations }
  end;

var
  WebBrowserwnd: TWebBrowserwnd;
  // Game or editor

  datasource: string;
  mode:       string;
  redirectedurl: string;
  redirected: boolean;
  baseurl:    string;
  basepath:   string;

procedure InitBrowser;

implementation

uses mainform;

{$R *.dfm}


function HexToInt(HexStr: string): int64;
var
  RetVar: int64;
  i: byte;
begin
  HexStr := UpperCase(HexStr);
  if HexStr[length(HexStr)] = 'H' then
    Delete(HexStr, length(HexStr), 1);
  RetVar := 0;

  for i := 1 to length(HexStr) do
  begin
    RetVar := RetVar shl 4;
    if HexStr[i] in ['0'..'9'] then
      RetVar := RetVar + (byte(HexStr[i]) - 48)
    else
    if HexStr[i] in ['A'..'F'] then
      RetVar := RetVar + (byte(HexStr[i]) - 55)
    else
    begin
      Retvar := 0;
      break;
    end;
  end;

  Result := RetVar;
end;

procedure TWebBrowserwnd.SetSkinData(skin: TspSkinData);

begin


end;

procedure TWebBrowserwnd.spSkinButton2Click(Sender: TObject);
begin
  if pos('http://', targeturl.Text) = 0 then
    targeturl.Text := 'http://' + targeturl.Text;


  chrm1.Load(targetURL.text);
 // WebBrowser1.Navigate(targetURL.Text);
end;

procedure TWebBrowserwnd.targetURLKeyPress(Sender: TObject; var Key: char);
begin
  if key = #13 then
    spSkinButton2click(nil);

end;

procedure InitBrowser;
begin
  //InitWebsiteIndex;
  Debug('Generate start page...');
  //GenerateStartPage;
  Debug('open web browser default page..');
  baseurl := 'http://www.theopenwebdirectory.com';
  webbrowserwnd.targetURL.Text := 'http://www.theopenwebdirectory.com';
  webbrowserwnd.chrm1.Load('file://' + gamepath +
    '\Data\Web\StartPage\index.html');

end;

procedure TWebBrowserwnd.spSkinSpeedButton1Click(Sender: TObject);
begin

 // GenerateStartPage;
  baseurl := 'http://www.theopenwebdirectory.com';
  targetURL.Text := 'http://www.theopenwebdirectory.com';
  chrm1.Load('file://' + gamepath + '\Data\Web\StartPage\index.html');
end;

function PostDataToString(const PostData: olevariant): string;
var
  V: olevariant;
begin
  V := variant(TVarData(PostData).VPointer^);
  if VarType(V) = (varArray + varByte) then
    Result := PChar(TVarData(V).vArray.Data)
  else
    Result := '';
end;

procedure TWebBrowserwnd.spSkinSpeedButton2Click(Sender: TObject);
begin
  chrm1.browser.GoBack;

end;

procedure TWebBrowserwnd.spSkinSpeedButton3Click(Sender: TObject);
begin
 chrm1.Browser.goforward;

end;

function FileNameFromUrl(Url: string): string;
var
  i: integer;
begin
  Result := '';
  i := Length(Url);
  repeat
    Result := Url[i] + Result;
    Dec(i);
  until (url[i] = '/') or (i = 0);
end;

procedure TWebBrowserwnd.spSkinSpeedButton4Click(Sender: TObject);
begin

  if pos('http://', targeturl.Text) = 0 then
    targeturl.Text := 'http://' + targeturl.Text;
  targeturl.Text := STringReplace(targeturl.Text, filenamefromurl(
    (targeturl.Text)), '', []);
  chrm1.load(targetURL.Text);

end;

(*

var
  maskedurl: string;
begin
  // We have to make sure that the url doesn't look like it comes from a local drive
  if pos('/', Text) = 0 then
  begin
    spSkinStatusPanel1.Caption := Text;
    exit;
  end;

  maskedurl := Text;

  if pos('http://', maskedurl) = 0 then
  begin

    maskedurl := Text;
    maskedurl := Stringreplace(maskedurl, '/', '\', [rfReplaceAll]);
    maskedurl := ExtractFileName(maskedurl);

    maskedurl := baseurl + '/' + maskedurl;

  end else
  begin
    if pos('localhost', maskedurl) <> 0 then
    begin
      if pos('.',maskedurl)=0 then
      maskedurl := baseurl+'/' else

      maskedurl := baseurl + '/' + filenamefromurl(Text);

    end;

  end;


  spSkinStatusPanel1.Caption := maskedurl;


*)

procedure TWebBrowserwnd.WebBrowser21StatusTextChange(ASender: TObject;
  const Text: WideString);
begin
end;

(*
    webbrowserwnd.Caption := 'Elektromania :: Web Browser - [' + Text + ']';
*)
function UrlDecode(const EncodedStr: string): string;
var
  I: integer;
begin
  Result := '';
  if Length(EncodedStr) > 0 then
  begin
    I := 1;
    while I <= Length(EncodedStr) do
    begin
      if EncodedStr[I] = '%' then
      begin
        Result := Result + Chr(
          HexToInt(EncodedStr[I + 1] + EncodedStr[I + 2]));
        I := Succ(Succ(I));
      end
      else if EncodedStr[I] = '+' then
        Result := Result + ' '
      else
        Result := Result + EncodedStr[I];

      I := Succ(I);
    end;
  end;
end;

(*

var
  path: string;
  theurl: string;
  str:  string;
  thepostdata: variant;
  postparams: TStrings;
  contenttype: string;
  i, paramcnt: integer;
  dnserror: boolean;
begin
  debug('clicked link ' + url + ' MODE == ' + mode);
  if headers <> '' then
  begin
    // process form data
    str := postdatatostring(postdata);
    postparams := TStringList.Create;
    str := UrlDecode(str);

    paramcnt := wordcount(str, ['&']);
    for I := 1 to paramcnt do
    begin
      postparams.Add(extractword(i, str, ['&']));

    end;
    debug('Forwarding post parameters to the site');
    debug(postparams.Text);
    SendFormDataToAddress(postparams, baseurl, mode);
  end;

  dnserror := False;

  if pos('localhost',url)<>0 then
  begin

    if pos('.',url)=0 then
targetURL.Text := baseurl + '/' else
    targetURL.Text := baseurl + '/' + FileNameFromUrl(url);
  debug('Setting vittu homo paska to '+targeturl.text);
  end;

  if pos('http://', url) = 0 then
  begin
    debug('local navigation link');
    if fileexists(url) = False then
    begin
      generate404error(baseurl + '/' + extractfilename(url), 'File not found');
      WebBrowser1.Navigate('file://' + gamepath + '\Data\Web\StartPage\error.html');

    end;
  end;

  // To add localhost support
  // we must not vittu perseill� with the link perkele

  if (pos('http://', url) <> 0) and (pos('localhost', url) = 0) then
  begin
    cancel := True;
    debug('Attempts to open external site, let''s cancel it');
    debug('resolving url to local path ..');
    spSkinStatusPanel1.Caption := 'Connecting to host ' + url;
    path := FindURL(url, theurl, mode);
    if (pos('.', url) = 0) and (pos('localhost', url) = 0) then
    begin
      generate404error(targeturl.Text, 'Invalid remote address');
      WebBrowser1.Navigate('file://' + gamepath + '\Data\Web\StartPage\error.html');
      dnserror := True;

    end else

    if path <> 'error' then
    begin
      baseurl := theurl;

      if pos('localhost', path) <> 0 then
      begin
        debug('Path from web server!');
        WebBrowser1.Navigate(path);
        debug('PATH = ' + path);
        debug('theURL = ' + theurl);
        targetURL.Text := baseurl + '/' + FileNameFromUrl(url);
        exit;
      end else
      begin
        if fileexists(path) = False then
        begin
          generate404error(baseurl, 'File not found');
          WebBrowser1.Navigate('file://' + gamepath + '\Data\Web\StartPage\error.html');

        end else
          WebBrowser1.Navigate('file://' + path);
      end;

    end else
    begin
      baseurl := targeturl.Text;
      generate404error(url, 'Unable to resolve the remote address');
      WebBrowser1.Navigate('file://' + gamepath + '\Data\Web\StartPage\error.html');
      dnserror := True;
    end;
  end;


  if (pos('.html', url) <> 0) and (dnserror = False) then
    targetURL.Text := baseurl + '/' + extractfilename(url);


*)

procedure TWebBrowserwnd.WebBrowser1DownloadBegin(Sender: TObject);
begin

  debug('Download begin');
end;

procedure TWebBrowserwnd.WebBrowser1DownloadComplete(Sender: TObject);
begin
  debug('Download complete');
end;

procedure TWebBrowserwnd.FormCreate(Sender: TObject);
begin
  //Application.OnMessage := MsgHandler;

end;

procedure TWebBrowserwnd.Close1Click(Sender: TObject);
begin
  modalresult := mrOk;
end;

procedure TWebBrowserwnd.chrm1StatusMessage(Sender: TObject;
  const browser: ICefBrowser; const value: ustring);
var
  maskedurl: string;
begin
  // We have to make sure that the url doesn't look like it comes from a local drive
  if pos('/', value) = 0 then
  begin
    spSkinStatusPanel1.Caption := value;
    exit;
  end;

  maskedurl := value;

  if pos('http://', maskedurl) = 0 then
  begin

    maskedurl := value;
    maskedurl := Stringreplace(maskedurl, '/', '\', [rfReplaceAll]);
    maskedurl := ExtractFileName(maskedurl);

    maskedurl := baseurl + '/' + maskedurl;

  end else
  begin
    if pos('localhost', maskedurl) <> 0 then
    begin
      if pos('.',maskedurl)=0 then
      maskedurl := baseurl+'/' else

      maskedurl := baseurl + '/' + filenamefromurl(value);

    end;

  end;


  spSkinStatusPanel1.Caption := maskedurl;


end;

procedure TWebBrowserwnd.chrm1AddressChange(Sender: TObject;
  const browser: ICefBrowser; const frame: ICefFrame; const url: ustring);


var
  path: string;
  theurl: string;
  str:  string;
  finaladdress: string;
  thepostdata: variant;
  postparams: TStrings;
  contenttype: string;
  i, paramcnt: integer;
  dnserror: boolean;
begin

  if redirected=true then
  begin
    redirected:=false;
    finaladdress:=redirectedurl
  end else
  finaladdress:=url;
  dnserror := False;

  if pos('localhost',finaladdress)<>0 then
  begin

    if pos('.',finaladdress)=0 then
targetURL.Text := baseurl + '/' else
    targetURL.Text := baseurl + '/' + FileNameFromUrl(finaladdress);

  end;

  if pos('http', finaladdress) = 0 then
  begin
    debug('local navigation link');
    if fileexists(finaladdress) = False then
    begin
    //  generate404error(baseurl + '/' + extractfilename(url), 'File not found');
    //   chrm1.load('file://' + gamepath + '\Data\Web\StartPage\error.html');
    //
    end;
  end;

  // To add localhost support
  // we must not vittu perseill� with the link perkele

  if (pos('http', finaladdress) <> 0) and (pos('localhost', finaladdress) = 0) then
  begin
    //cancel := True;
    chrm1.Browser.StopLoad;
    debug('Attempts to open external site, let''s cancel it');
    debug('resolving url to local path ..');
    spSkinStatusPanel1.Caption := 'Connecting to host ' + url;
    //path := FindURL(finaladdress, theurl, mode);
    if (pos('.', url) = 0) and (pos('localhost', finaladdress) = 0) then
    begin
   //   generate404error(targeturl.Text, 'Invalid remote address');
   //  chrm1.load('file://' + gamepath + '\Data\Web\StartPage\error.html');
   //   dnserror := True;

    end else

    if path <> 'error' then
    begin
      baseurl := theurl;

      if pos('localhost', path) <> 0 then
      begin
        debug('Path from web server!');
        chrm1.load(path);
        debug('PATH = ' + path);
        debug('theURL = ' + theurl);
        targetURL.Text := baseurl + '/' + FileNameFromUrl(finaladdress);
        exit;
      end else
      begin
        if fileexists(path) = False then
        begin
        //  generate404error(baseurl, 'Folder '+path+' not found');
          chrm1.load('file://' + gamepath + '\Data\Web\StartPage\error.html');

        end else
          chrm1.load('file://' + path);
      end;

    end else
    begin
      baseurl := targeturl.Text;
    //  generate404error(url, 'Unable to resolve the remote address');
      chrm1.load('file://' + gamepath + '\Data\Web\StartPage\error.html');
      dnserror := True;
    end;
  end;


  if (pos('.html', url) <> 0) and (dnserror = False) then
  begin
    targetURL.Text := baseurl + '/' + FileNameFromUrl(finaladdress);
   debug('Target URL: '+baseurl);
   end;

      

end;

procedure TWebBrowserwnd.chrm1ConsoleMessage(Sender: TObject;
  const browser: ICefBrowser; const message, source: ustring;
  line: Integer; out Result: Boolean);
begin
Debug('CONSOLEMESSAGE: '+message);
end;

procedure TWebBrowserwnd.chrm1ResourceRedirect(Sender: TObject;
  const browser: ICefBrowser; const frame: ICefFrame;
  const oldUrl: ustring; var newUrl: ustring);

begin
if redirected=true then
begin
  Debug('Already redirected, not redirecting again.');
end;

if redirected=False then
begin
debug('Resource redirect: '+oldurl+' -> '+newurl);
redirectedurl:=oldUrl;
redirected:=true;

end;

end;

procedure TWebBrowserwnd.chrm1TitleChange(Sender: TObject;
  const browser: ICefBrowser; const title: ustring);
begin
   webbrowserwnd.Caption := 'Elektromania :: Web Browser - [' + title+ ']';

end;

initialization
  OleInitialize(nil);

finalization
  OleUninitialize;

end.

