unit Editor_RadioShowSettings;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, Radioshows, System.Variants, System.Classes, Vcl.Graphics,
  System.DateUtils, Vcl.Controls, Vcl.Forms,
  Vcl.Dialogs, gamestructures, Engine_RadioShowScheduler, Vcl.StdCtrls, Vcl.ComCtrls, JvExMask, JvToolEdit,
  Vcl.ExtCtrls;

type
  TRadioShowSettings = class(TForm)
    lbl1: TLabel;
    lstshows: TListBox;
    btn1: TButton;
    btn2: TButton;
    btn3: TButton;
    lbl2: TLabel;
    lbl3: TLabel;
    mmodesc: TMemo;
    grp1: TGroupBox;
    lbl4: TLabel;
    edtairperiod: TEdit;
    lbl5: TLabel;
    lbl6: TLabel;
    lbl7: TLabel;
    lbl8: TLabel;
    cbbweekday: TComboBox;
    btn4: TButton;
    lblnumshows: TLabel;
    lbl10: TLabel;
    edtname: TEdit;
    lbl9: TLabel;
    edtchannel: TEdit;
    edtdtpfirstep: TJvDateEdit;
    edtdtplastep: TJvDateEdit;
    lbl11: TLabel;
    lstepisodes: TListBox;
    lbl12: TLabel;
    edteptitle: TEdit;
    lbl13: TLabel;
    lbl14: TLabel;
    lbl15: TLabel;
    edtairdate: TJvDateEdit;
    btn5: TButton;
    btn6: TButton;
    edtlength: TEdit;
    lbl16: TLabel;
    edteplength: TEdit;
    edtnumber: TEdit;
    lbl17: TLabel;
    edtuid: TEdit;
    btnGenerate: TButton;
    lbl18: TLabel;
    lstvalidgenres: TListBox;
    lbl19: TLabel;
    lstgenresavail: TListBox;
    btn7: TButton;
    btn8: TButton;
    Button1: TButton;
    procedure lstshowsClick(Sender: TObject);
    procedure btn4Click(Sender: TObject);
    procedure edtdtplastepClick(Sender: TObject);
    procedure edtairperiodKeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edtchannelKeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cbbweekdayClick(Sender: TObject);
    procedure mmodescKeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edtnameKeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edtdtpfirstepChange(Sender: TObject);
    procedure btn1Click(Sender: TObject);
    procedure btn2Click(Sender: TObject);
    procedure edteptitleKeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edteplengthKeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btn5Click(Sender: TObject);
    procedure lstepisodesClick(Sender: TObject);
    procedure edtlengthKeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnGenerateClick(Sender: TObject);
    procedure btn7Click(Sender: TObject);
    procedure btn8Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var

  RadioShowSettings: TRadioShowSettings;
  TheShowDB: IXMLRadioShowListType;
  theshow: IXMLRadioShowType;
  theepisode: IXMLEpisodeType;

procedure InitRadioShows(name: string);
procedure UpdateShows;
procedure UpdateEpisodes;

procedure UpdateGenreselector;

implementation

uses mainform, GPT3GenericDialog, Game.GlobalData;

function IsInValidgenrelist (genre: string): boolean;
var u: integer;
begin;
result:=false;
for u:=0 to theshow.AiringSettings.ValidGenres.Count-1 do
begin
  if genre=theshow.airingsettings.ValidGenres.ValidGenre[u] then
  begin
    result:=true;
    exiT;
  end;
end;
end;


procedure UpdateGenreselector_Valid;
var z,x,y: integer;
begin
radioshowsettings.lstgenresavail.Clear;
 for x:=0 to GenreData.Count-1 do
 begin
   for y:=0 to genredata.Genre[x].Count-1 do
   begin
    if IsInValidgenrelist(GenreData.Genre[x].Name+' / '+GenreData.Genre[x].Subgenre[y].Name)=false then
     radioshowsettings.lstgenresavail.Items.Add(GenreData.Genre[x].Name+' / '+GenreData.Genre[x].Subgenre[y].Name);
   end;
 end;
   RadioShowSettings.lstvalidgenres.Clear;
 for z:=0 to theshow.AiringSettings.ValidGenres.Count-1 do
 begin
   RadioShowSettings.lstvalidgenres.Items.Add(theshow.airingsettings.ValidGenres.ValidGenre[z]);
 end;
end;

procedure UpdateGenreselector;
var x,y: integer;
begin
radioshowsettings.lstgenresavail.Clear;
 for x:=0 to GenreData.Count-1 do
 begin
   for y:=0 to genredata.Genre[x].Count-1 do
   begin
     radioshowsettings.lstgenresavail.Items.Add(GenreData.Genre[x].Name+' / '+GenreData.Genre[x].Subgenre[y].Name);
   end;
 end;
end;

procedure UpdateSelectedEpisode;
begin
  if theepisode.title <> '' then
    RadioShowSettings.lstepisodes.items[
    RadioShowSettings.lstepisodes.ItemIndex]:= 'Episode '+
        Format('%0.3d',[theepisode.Num+1])  + ': ' +
        theepisode.Title +' ('+theepisode.text+')'
  else
    RadioShowSettings.lstepisodes.items[
    RadioShowSettings.lstepisodes.ItemIndex]:='Episode ' +

        Format('%0.3d',[theepisode.Num+1])+' ('+theepisode.text+')';

end;

procedure UpdateEpisodes;
var
  u: integer;
begin
  radioshowsettings.lstepisodes.Clear;
  for u := 0 to theshow.AiringSettings.AiringList.Count - 1 do
  begin
    if theshow.AiringSettings.AiringList.Episode[u].Title <> '' then
      RadioShowSettings.lstepisodes.Items.Add('Episode ' +
        Format('%0.3d',[theshow.AiringSettings.AiringList.Episode[u].Num+1])  + ': ' +
        theshow.AiringSettings.AiringList.Episode[u].Title+' ('+theshow.AiringSettings.AiringList.Episode[u].text+')')
    else
      RadioShowSettings.lstepisodes.Items.Add('Episode ' +
        Format('%0.3d',[theshow.AiringSettings.AiringList.Episode[u].Num+1])+' ('+theshow.AiringSettings.AiringList.Episode[u].text+')');
  end;
end;

procedure UpdateShows;
var
  u: integer;
begin
  RadioShowSettings.lstshows.clear;
  for u := 0 to TheShowDB.Count - 1 do
  begin
    RadioShowSettings.lstshows.Items.add(TheShowDB.RadioShow[u].ShowName);
  end;
end;

procedure InitRadioShows(name: string);
begin
  if radioshowlistexists(name) then
  begin
    TheShowDB := GetRadioShowList(name);
  end
  else
  begin
    Debug('Added new radioshowlist for ' + name);
    theshowdb := TheRadioShows.Add;
    theshowdb.Artist := name;
  end;
end;

{$R *.dfm}

procedure TRadioShowSettings.lstshowsClick(Sender: TObject);
begin
  if lstshows.ItemIndex = -1 then
    exit;

  theshow := theshowdb.RadioShow[lstshows.itemindex];
  edtname.Text := theshow.ShowName;
  mmodesc.Text := theshow.Description;
  edtdtpfirstep.Date := StrToDate(theshow.AiringSettings.FirstShow);
  edtdtplastep.Date := StrToDate(theshow.AiringSettings.LastShow);
  edtairperiod.text := IntToStr(theshow.AiringSettings.AiringPeriod);
  edteplength.Text := IntToStr(theshow.AiringSettings.EpisodeLength);
  cbbweekday.ItemIndex :=
    cbbweekday.items.IndexOf(theshow.AiringSettings.Weekday);
  UpdateEpisodes;
  edtuid.Text := theshow.UniqueID;
  UpdateGenreselector_Valid;
  edtchannel.Text := theshow.AiringSettings.Channel;
end;

procedure TRadioShowSettings.btn4Click(Sender: TObject);
var
  starttime: TDateTime;
  endtime: TDateTime;
  curtime: TDateTime;
  theep: IXMLEpisodeType;
  numeps: integer;
begin
  theshow.airingsettings.AiringList.Clear;

  starttime := strtodate(theshow.AiringSettings.FirstShow);
  endtime := strtodate(theshow.AiringSettings.LastShow);
  curtime := starttime;
  numeps := 0;
  while (curtime <= endtime) do
  begin
    Debug('Episode ' + format('%0.3d', [numeps + 1]) + ' airs on ' +
      datetostr(curtime));
    theep := theshow.AiringSettings.AiringList.Add;
    theep.Num := numeps;
    theep.Text := DateToStr(curtime);
    theep.Lengthoverride:=-1;
    
   curtime := incday(curtime, theshow.AiringSettings.AiringPeriod);
    Inc(numeps);
  end;
  lblnumshows.caption := inttostr(numeps);
  UpdateEpisodes;
end;

procedure TRadioShowSettings.edtdtplastepClick(Sender: TObject);
begin
  theshow.AiringSettings.LastShow := DateToStr(edtdtplastep.Date);

end;

procedure TRadioShowSettings.edtairperiodKeyUp(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if edtairperiod.Text <> '' then
  begin
    theshow.AiringSettings.AiringPeriod := strtoint(edtairperiod.text);
  end;
end;

procedure TRadioShowSettings.edtchannelKeyUp(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  theshow.AiringSettings.Channel := edtchannel.Text;
end;

procedure TRadioShowSettings.cbbweekdayClick(Sender: TObject);
begin
  theshow.AiringSettings.Weekday := cbbweekday.Text;
end;

procedure TRadioShowSettings.mmodescKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  theshow.Description := mmodesc.text;
end;

procedure TRadioShowSettings.edtnameKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  theshow.ShowName := edtname.Text;
  lstshows.items[lstshows.ItemIndex] := edtname.text;
end;

procedure TRadioShowSettings.edtdtpfirstepChange(Sender: TObject);
begin
  theshow.AiringSettings.FirstShow := DateToStr(edtdtpfirstep.Date);
end;

procedure TRadioShowSettings.btn1Click(Sender: TObject);
begin
  theshow := TheShowDB.Add;
  theshow.ShowName := '<< New radioshow >>';
  theshow.AiringSettings.AiringPeriod := 0;
  theshow.AiringSettings.FirstShow := DateToStr(now);
  theshow.AiringSettings.LastShow := DateToStr(now);
  theshow.AiringSettings.EpisodeLength := 60;
  UpdateShows;
end;

procedure TRadioShowSettings.btn2Click(Sender: TObject);
begin
  TheShowDB.Delete(lstshows.itemindex);
  UpdateShows;
end;

procedure TRadioShowSettings.edteptitleKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
theepisode.Title:=edteptitle.Text;
  UpdateSelectedEpisode;

end;

procedure TRadioShowSettings.edteplengthKeyUp(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin

  if edteplength.text <> '' then
    theshow.AiringSettings.EpisodeLength := StrToInt(edteplength.text);

end;

procedure TRadioShowSettings.btn5Click(Sender: TObject);
begin
  theepisode := theshow.AiringSettings.AiringList.Add;
  theepisode.Num := theshow.AiringSettings.airinglist.count;
  UpdateEpisodes;
end;

procedure TRadioShowSettings.lstepisodesClick(Sender: TObject);
begin
  if lstepisodes.ItemIndex = -1 then
    exit;

  theepisode :=
    theshow.AiringSettings.AiringList.Episode[lstepisodes.itemindex];
  edteptitle.text := theepisode.Title;
  edtairdate.Date := StrToDate(theepisode.text);
  edtnumber.Text := IntToStr(theepisode.Num);
   edtlength.Text := IntToStr(theepisode.Lengthoverride);
  end;

procedure TRadioShowSettings.edtlengthKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
if edtlength.text <>'' then
theepisode.Lengthoverride := strtoint(edtlength.text);
end;

procedure TRadioShowSettings.btnGenerateClick(Sender: TObject);
begin
theshow.UniqueID :=GenerateUniqueID;
edtuid.text := theshow.UniqueID;
end;

procedure TRadioShowSettings.Button1Click(Sender: TObject);
begin
genericgptapidialog.showmodal;
if genericgptapidialog.ModalResult=mrOk then
begin
  mmodesc.Text := genericgptapidialog.ollamaresult.Text;
  theshow.Description := mmodesc.Text;
end;

end;

procedure TRadioShowSettings.btn7Click(Sender: TObject);
begin
theshow.AiringSettings.ValidGenres.Add(lstgenresavail.Items[lstgenresavail.itemindex]);
UpdateGenreselector_Valid;
end;

procedure TRadioShowSettings.btn8Click(Sender: TObject);
begin
theshow.AiringSettings.ValidGenres.delete(lstvalidgenres.itemindex);
UpdateGenreselector_Valid;

end;

end.

