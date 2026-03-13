unit MassImportSongNames;

interface

uses
  Windows,
GameEngineConfig, ClipBrd,  GameStructures,
  Messages,
  SysUtils,
XMLEXportData,  Variants,
  Classes,
  Graphics,
  Controls,
  Forms,
  Dialogs,
  StdCtrls, ExtCtrls;

type
  TForm10 = class(TForm)
    Memo1:       TMemo;
    Button1:     TButton;
    Button2:     TButton;
    linecounter: TLabel;
    Button3:     TButton;
    Button4:     TButton;
    Button5:     TButton;
    Button6:     TButton;
    Button7: TButton;
    Bevel1: TBevel;
    procedure Memo1Change(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure Button4Click(Sender: TObject);
    procedure Button5Click(Sender: TObject);
    procedure Button6Click(Sender: TObject);
    procedure Button7Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form10: TForm10;

implementation

uses MainForm, Editor_DiscoGSReleaseImporter, DataEditor, DiscoGSXMLLoader;

{$R *.dfm}

procedure TForm10.Memo1Change(Sender: TObject);
begin
  linecounter.Caption := 'Number of names to be added: ' + IntToStr(memo1.Lines.Count);
end;

procedure TForm10.Button3Click(Sender: TObject);
var
  temp: string;
begin
  temp := memo1.Text;

  //temp := StringReplace(temp,#13#10,'',[rfReplaceAll]);
  temp := StringReplace(temp, #9, ' ', [rfReplaceAll]);
  temp := Stringreplace(temp, ', ', ',', [rfReplaceAll]);
  //temp:=Stringreplace(temp,' ',',',[rfReplaceAll]);
  ShowMessage('Commatext = ' + temp);
  memo1.Lines.commatext := temp;
end;

procedure TForm10.Button4Click(Sender: TObject);
var
  t: integer;
begin
  for t := 0 to memo1.Lines.Count - 1 do
  begin
    application.ProcessMessages;
    if (pos('(', memo1.Lines[t]) <> 0) and (pos(')', memo1.Lines[t]) = 0) then
    begin
      memo1.Lines[t] := songextracttitle('No Artist - ' + memo1.Lines[t] + ')');
    end else

      memo1.Lines[t] := songextracttitle('No Artist - ' + memo1.Lines[t]);
  end;

end;

procedure TForm10.Button5Click(Sender: TObject);
var
  f: integer;
begin
  for F := 0 to memo1.Lines.Count - 1 do
  begin
    if pos(' - ', memo1.Lines[f]) <> 0 then
    begin
      memo1.Lines.Delete(f);
    end;
  end;

end;

procedure TForm10.Button6Click(Sender: TObject);
var
  u: integer;
  trackslist: TStrings;

begin
  trackslist := TStringList.Create;
  discogsreleaseimporter.showmodal;
  for u := 0 to releaseinfo.Release.Tracklist.Count - 1 do
  begin
    trackslist.add(releaseinfo.Release.Tracklist.Track[u].Title);
  end;
  Clipboard.AsText := trackslist.text;
MessageDlg(format('%d track names copied to clipboard',[trackslist.count]), mtInformation, [mbOK], 0);
  end;

procedure TForm10.Button7Click(Sender: TObject);
var
  z,u: integer;
    trackslist: TStrings;
begin

trackslist := TStringList.Create;
InitList;
EditorXMLLoader.ShowModal;
if editorxmlloader.modalresult=mrOk  then
begin
debug('Loading data root from '+selected_xml);

 XMLExporter := LoadDataRoot(gamepath+'\DiscoGSData\'+selected_xml);
debug('Done');
  for z:=0 to XMLExporter.Release.Count-1 do
  begin
    for u:=0 to xmlexporter.Release[z].Tracklist.Count-1 do
    begin
     if trackslist.indexof(xmlexporter.Release[z].Tracklist.Track[u].Title)=-1
       then trackslist.Add(xmlexporter.Release[z].Tracklist.Track[u].Title);
    end;
  end;
  Clipboard.AsText := trackslist.text;
MessageDlg(format('%d track names copied to clipboard',[trackslist.count]), mtInformation, [mbOK], 0);

end;
end;

end.

