unit Editor_DiscoGSReleaseImporter;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, DiscoGSResponse,
  GameStructures, System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms,
  GameEngineConfig, Vcl.Dialogs, Vcl.StdCtrls, DynamicSkinForm, dsaadapter, JvgListBox,
    Vcl.ExtCtrls,
  Vcl.CheckLst;

type
  TDiscoGSReleaseImporter = class(TForm)
    Label1: TLabel;
    Edit1: TEdit;
    Button1: TButton;
    Memo1: TMemo;
    Button2: TButton;
    Button3: TButton;
    dsaSkinAdapter1: TdsaSkinAdapter;
    Label3: TLabel;
    Label4: TLabel;
    Image1: TImage;
    CheckListBox1: TCheckListBox;
    procedure FormCreate(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure CheckListBox1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DiscoGSReleaseImporter: TDiscoGSReleaseImporter;
  releaseinfo: IXMLResp;
  dataloaded: boolean;
  searchresult: ixmlresp;
implementation
uses MainForm, ProgressWindow, Editor_DiscoGSSearchResults;
{$R *.dfm}

procedure TDiscoGSReleaseImporter.FormCreate(Sender: TObject);
begin
  basedir := extractfiledir(ParamStr(0));
  apikey := 'ab573b8f3f';

end;

procedure TDiscoGSReleaseImporter.Button1Click(Sender: TObject);
var
  i: integer;
begin

  if pos('http://', edit1.text) <> 0 then
  begin
    edit1.text := GenerateProperReleaseURL(edit1.text);
    targeturl := edit1.text;
    releaseinfo := DiscoGSGetRelease(targeturl);

  end
  else

  begin
    searchresult := DiscoGSPerformSearch(edit1.Text, 'release');

    memo1.Lines.add('Searched for ' + edit1.Text + ', returned: ');
    memo1.Lines.add(IntToStr(searchresult.Searchresults.Count) +
      ' search result(s).');
    memo1.Lines.add(IntToStr(searchresult.Exactresults.Count) +
      ' exact result(s).');
    // Open window here

    // checkselection and BAM GO!

    ShowResults(searchresult);

    if (SearchResults.ModalResult = mrCancel) then
    begin
      exit;
    end;

    releaseinfo := DiscoGSGetRelease(targeturl);
  end;

  memo1.Lines.add('Stats: ' + releaseinfo.Stat);
  dataloaded := True;

  checklistbox1.Clear;
  if releaseinfo.Release.Images.Count > 0 then
  begin
    progfrm.Show;
    for i := 0 to releaseinfo.release.Images.Count - 1 do
    begin
      debug('getting image ' + releaseinfo.release.Images.Image[i].Uri +
        ', type=' + releaseinfo.release.Images.Image[i].Type_);
      HTMLGetImageToDir(releaseinfo.release.Images.Image[i].Uri150,
        basedir + '\Data\Temp\DiscoGSImageTemp', extracturlfilename(
        releaseinfo.release.Images.Image[i].Uri150));

      CheckListBox1.Items.Add(extracturlfilename(
        releaseinfo.release.Images.Image[i].Uri));
    end;
    progfrm.hide;

    for i := 0 to releaseinfo.release.Images.Count - 1 do
    begin
      if releaseinfo.release.Images.Image[i].Type_ = 'primary' then
        CheckListBox1.Checked[i] := True;
    end;

  end;

  Memo1.Lines.Text := GenerateNFO(releaseinfo);
end;

procedure TDiscoGSReleaseImporter.Button2Click(Sender: TObject);
begin
  if dataloaded = False then
    button1click(nil);
end;

procedure TDiscoGSReleaseImporter.CheckListBox1Click(Sender: TObject);
begin
  if fileexists(gamepath + '\Data\Temp\DiscoGSImageTemp\' +
    checklistbox1.Items[checklistbox1.ItemIndex]) then
    Image1.Picture.LoadFromFile(gamepath + '\Data\Temp\DiscoGSImageTemp\' +
      checklistbox1.Items[checklistbox1.ItemIndex])
  else
  begin
    HTMLGetImageToDir(releaseinfo.release.Images.Image[checklistbox1.ItemIndex].Uri,
      basedir + '\Data\Temp\DiscoGSImageTemp', extracturlfilename(
      releaseinfo.release.Images.Image[checklistbox1.ItemIndex].Uri));
    Image1.Picture.LoadFromFile(gamepath + '\Data\Temp\DiscoGSImageTemp\' +
      checklistbox1.Items[checklistbox1.ItemIndex]);
  end;

end;

end.

